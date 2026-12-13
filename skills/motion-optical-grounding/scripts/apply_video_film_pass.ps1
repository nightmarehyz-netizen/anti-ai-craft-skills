<#
.SYNOPSIS
  Applies the unified video film-substrate optical pass (3-layer soft-focus blend: Darken + Overlay + Linear Light,
  slight saturation pull-back, lifted filmic black floor, subtle chromatic aberration, light vignette,
  and TEMPORAL dynamic grain) to weld AI imagery and code motion graphics into one physical medium.

.EXAMPLE
  .\apply_video_film_pass.ps1 -InputPath .\render_raw.mp4 -OutputPath .\render_final.mp4
  .\apply_video_film_pass.ps1 -InputPath .\render_raw.mp4 -OutputPath .\render_final.mp4 -TargetFps 24 -Grain 4
#>
param(
    [Parameter(Mandatory = $true)][string]$InputPath,
    [Parameter(Mandatory = $true)][string]$OutputPath,
    [double]$BlurSigma = 14.0,
    [double]$DarkenOpacity = 0.28,
    [double]$OverlayOpacity = 0.20,
    [double]$LinearLightOpacity = 0.06,
    [double]$Saturation = 0.92,
    [double]$BlackLift = 0.03,
    [int]$Grain = 4,
    [int]$ChromaShiftPx = 1,
    [int]$TargetFps = 0,
    [int]$Crf = 17
)

$ErrorActionPreference = "Stop"

$blackLiftStr = $BlackLift.ToString("0.###", [System.Globalization.CultureInfo]::InvariantCulture)
$satStr = $Saturation.ToString("0.###", [System.Globalization.CultureInfo]::InvariantCulture)
$sigmaStr = $BlurSigma.ToString("0.###", [System.Globalization.CultureInfo]::InvariantCulture)
$darkenStr = $DarkenOpacity.ToString("0.###", [System.Globalization.CultureInfo]::InvariantCulture)
$overlayStr = $OverlayOpacity.ToString("0.###", [System.Globalization.CultureInfo]::InvariantCulture)
$lightStr = $LinearLightOpacity.ToString("0.###", [System.Globalization.CultureInfo]::InvariantCulture)

$fpsStage = if ($TargetFps -gt 0) { "fps=${TargetFps}," } else { "" }
$caStage = if ($ChromaShiftPx -gt 0) { ",rgbashift=rh=${ChromaShiftPx}:bh=-${ChromaShiftPx}:edge=smear" } else { "" }

# Temporal dynamic grain MUST include 't' flag (allf=t+u) so grain moves organically every frame
$filter = @(
    "[0:v]${fpsStage}format=rgba,eq=saturation=${satStr},curves=all='0/${blackLiftStr} 1/1'${caStage},split=4[base][b1][b2][b3];",
    "[b1]gblur=sigma=${sigmaStr}[blur1];",
    "[b2]gblur=sigma=${sigmaStr}[blur2];",
    "[b3]gblur=sigma=${sigmaStr}[blur3];",
    "[base][blur1]blend=all_mode=darken:all_opacity=${darkenStr}[s1];",
    "[s1][blur2]blend=all_mode=overlay:all_opacity=${overlayStr}[s2];",
    "[s2][blur3]blend=all_mode=linearlight:all_opacity=${lightStr},vignette=PI/7,noise=alls=${Grain}:allf=t+u,format=yuv420p[vout]"
) -join ""

ffmpeg -y -hide_banner -loglevel error `
    -i $InputPath `
    -filter_complex $filter `
    -map "[vout]" -map "0:a?" `
    -c:v libx264 -preset medium -crf $Crf -pix_fmt yuv420p `
    -c:a copy `
    -movflags +faststart `
    $OutputPath

if ($LASTEXITCODE -ne 0) {
    throw "FFmpeg video film pass failed with exit code $LASTEXITCODE"
}
Write-Output "Unified film-pass video written to: $OutputPath"

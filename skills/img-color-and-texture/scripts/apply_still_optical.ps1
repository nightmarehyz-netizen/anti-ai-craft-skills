<#
.SYNOPSIS
  Applies the 4-step Procreate-inspired soft-focus optical pass (Darken + Overlay + Hard/Linear Light + optional fine grain)
  to a static AI-generated image using FFmpeg to eliminate harsh digital/plastic edges.

.EXAMPLE
  .\apply_still_optical.ps1 -InputPath .\raw_keyart.png -OutputPath .\polished_keyart.png
  .\apply_still_optical.ps1 -InputPath .\raw_keyart.png -OutputPath .\polished_keyart.png -Grain 0  # when video post-pass adds dynamic grain
#>
param(
    [Parameter(Mandatory = $true)][string]$InputPath,
    [Parameter(Mandatory = $true)][string]$OutputPath,
    [double]$BlurSigma = 12.0,
    [double]$DarkenOpacity = 0.42,
    [double]$OverlayOpacity = 0.25,
    [double]$LightOpacity = 0.08,
    [double]$Saturation = 0.92,
    [int]$Grain = 5
)

$ErrorActionPreference = "Stop"

$noiseStage = if ($Grain -gt 0) { ",noise=alls=${Grain}:allf=u" } else { "" }

# Uses gblur + 3-pass blend (darken, overlay, linearlight) + slight saturation restraint + optional fine grain
$filter = @(
    "[0:v]format=rgba,eq=saturation=${Saturation},split=4[base][b1][b2][b3];",
    "[b1]gblur=sigma=${BlurSigma}[blur1];",
    "[b2]gblur=sigma=${BlurSigma}[blur2];",
    "[b3]gblur=sigma=${BlurSigma}[blur3];",
    "[base][blur1]blend=all_mode=darken:all_opacity=${DarkenOpacity}[s1];",
    "[s1][blur2]blend=all_mode=overlay:all_opacity=${OverlayOpacity}[s2];",
    "[s2][blur3]blend=all_mode=linearlight:all_opacity=${LightOpacity}${noiseStage}[out]"
) -join ""

ffmpeg -y -hide_banner -loglevel error -i $InputPath -filter_complex $filter -map "[out]" -frames:v 1 $OutputPath
if ($LASTEXITCODE -ne 0) {
    throw "FFmpeg still optical pass failed with exit code $LASTEXITCODE"
}
Write-Output "Polished still written to: $OutputPath"

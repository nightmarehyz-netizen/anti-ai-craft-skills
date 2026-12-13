---
name: motion-optical-grounding
description: >-
  Use when compositing AI-generated images with code-rendered typography/SVG/Canvas,
  styling depth-of-field and ambient lighting, or running the final unified film-substrate
  optical pass (3-layer soft focus + temporal dynamic grain + lifted blacks + subtle
  chromatic aberration) on HyperFrames or Remotion video renders.
---

# Motion Optical Grounding（光学寄生合成与成片统一底片损耗）

## 核心原则

把生图和代码动效放在一起，最大的 AI 破绽是**“像素艺术底图 + 锐利真空矢量 = 廉价 PPT 贴纸感”**。
消灭贴纸感靠两道锁：
1. **合成期——光学寄生**：让代码画出的文字、线条、阴影主动“吃”进底图的光源、色温与景深里；
2. **成片期——统一底片焊死**：把生图 + 代码合成完毕的整条视频，统一过一道物理光学损耗（Procreate 4 步视频移植版 + 时域动态颗粒），让像素和代码长在同一块胶片/纸张上。

## 1. 反模式黑名单（严禁触犯）

- **禁止“屏幕贴纸式”硬线条**：严禁在背景虚焦或有明确光影的场景上，用 100% 锐利、不吃环境色、无模糊的硬矢量线直接糊在最顶层。
- **禁止使用静态噪点图片贴图**：视频里贴一张不动的高斯噪点 PNG 会像“镜头蒙了一层脏玻璃”，**必须使用随帧变化的时域动态颗粒**（如 FFmpeg `noise=alls=4:allf=t+u` 或 8–12fps 确定性重绘颗粒）。
- **禁止纯黑投影与死黑暗部**：阴影严禁 `rgba(0,0,0,...)`，必须用 `style-tokens.json` 的 `shadow_subtone`。
- **遵守 HyperFrames 渲染红线**：在 HyperFrames 项目中，**切勿对 `<video>`/`<img>` 实拍/生成素材套 CSS `filter` 做调色或颗粒**——素材级处理走 `npx hyperframes media-treatment`，整片统一物理底片则在渲染出 MP4 后走本 Skill 的 FFmpeg 后处理脚本。

## 2. 三项执行规范

### 规范 A：光学寄生法则（代码层吃进底图空间）
所有代码生成的文字、图形、边框、手绘纹理，必须读取 `style-tokens.json` 并满足 4 条寄生条件：
1. **景深匹配（DOF Grounding）**：
   - `bg_far` 层上的代码元素必须施加与底图一致的模糊度（`blur_px`，通常 `4–10px`）与较慢视差（`0.25–0.45x`）；
   - `mid_hero` 焦点层保持清晰（`blur = 0`、`parallax = 1.0x`）；
   - `fg_overlay` 前景虚焦线条/遮挡必须给轻微高斯模糊或运动模糊（`3–8px`）与较快视差（`1.25–1.5x`）。
2. **环境光染色（Ambient Tinting）**：
   - 位于暖光区的代码线条、高光边、局部装饰必须染为 `lighting.warm_zone_tint`；
   - 位于冷光区的元素必须染为 `lighting.cool_zone_tint`；严禁全屏统一死白描边。
3. **混合模式透纹理（Blend Integration）**：
   - 浅色纸面/亮底上的文字与图形：使用 `mix-blend-mode: multiply`（不透明度 `0.88–0.96`），让底图纸纹自然穿透文字墨迹；
   - 深色/暗调底图上的高亮线条与光效：使用 `screen` / `overlay` / `soft-light` / `color-dodge`（低不透明度）或模仿 PS `划分` 混合感，严禁 100% 实色糊死。
4. **环境色投影**：投影偏移方向与 `key_light_direction` 严格相反，颜色使用 `shadow_subtone` 叠加低透明度。

### 规范 B：3 图层景深呼吸法（Hero 镜头与变焦镜头范式）
对于需要强烈层次感的核心焦点或变焦镜头（如从前景物件拉焦到背景主体），将代码/透明 PNG 视觉叠层拆为 **3 层**：
1. **Layer 1（焦点几何塑形层）**：仅勾勒当前对焦主体的清晰轮廓与局部细节纹理；
2. **Layer 2（空间虚焦透视线层）**：独立图层放置符合画面透视的前/后景线条，施加高斯模糊或方向运动模糊；
3. **Layer 3（呼吸光影层）**：单独叠加一层环境光效或暗部藏色层，在时间线上按声画节奏拉**不透明度关键帧**（如随开关门、鼓点、变焦做 `0 -> 0.65 -> 0.25` 呼吸感变化）。

### 规范 C：成片统一物理底片（Procreate 4 步视频移植版）
代码视频导出为无损/高质量母版 MP4 后，**统一对整条视频**过一遍轻度物理退化，把生图素材与代码矢量“焊死”在同一个光学介质中。

**视频专用克制参数（比静图更收敛，避免糊画面）**：
- **模糊半径**：1080p 下 `sigma = 10–18`
- **三层柔焦混合**：
  - `Darken`（边缘微渗吃硬边）：**`0.20–0.35`**（暗景取低值防发脏）
  - `Overlay`（电影黑柔 / 奥顿柔光）：**`0.15–0.25`**
  - `Linear Light`（高光微光溢散 Halation）：**`0.05–0.08`**
- **反糖水与黑位抬升**：整体饱和度 `0.90–0.94`，暗部黑位轻抬 `0.02–0.04`（胶片微灰黑，不死黑）
- **时域动态胶片颗粒**：`noise=alls=4:allf=t+u`（强度 `3–6`，**必须带 `t` 标志**保证逐帧动态）
- **光学微瑕疵**：边缘 `0.5–1px` 极轻色散（`rgbashift`）+ 极轻暗角（`vignette`）

> 直接运行同目录脚本 [apply_video_film_pass.ps1](./scripts/apply_video_film_pass.ps1) 完成一键成片底片处理，参数默认读取 `style-tokens.json` 的 `optical_film_pass` 区间。

## 3. 交付前自检门禁

- [ ] 抽查合成帧时，代码文字与生图底图之间是否已消除“锐利矢量浮在艺术底图上”的割裂感？
- [ ] 前景/中景/背景上的代码装饰是否分别对应了不同的模糊度、视差与环境光染色？
- [ ] 成片导出是否已过统一底片流程，且确认颗粒是**逐帧动态变化**而非静止贴图？
- [ ] 暗部细节是否清晰可见、未出现死黑压糊，高光是否柔和未刺眼过曝？

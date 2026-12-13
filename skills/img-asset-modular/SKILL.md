---
name: img-asset-modular
description: >-
  Use when generating or organizing modular visual assets (separated foreground/midground/background
  layers, multi-state characters, isolated props, and transparent PNG texture overlays)
  from image models so code motion graphics (HyperFrames/Remotion) or video pipelines can
  animate them with parallax, depth-of-field, and narrative grounding.
---

# Image Asset Modularization（模块化生图资产拆件与空间透视规范）

## 核心原则

代码动效最容易做出“廉价整图缩放 PPT 感”，根源是**把一整张画死的图片硬塞进时间轴里推拉**。
真正高级的 AI + 代码动效，必须模仿动画美术管线，把生图拆成**可独立驱动、带清晰景深层级与空间透视契约的模块化资产包**。

## 1. 反模式黑名单

- **禁止“单张整图走天下”**：核心镜头严禁只生成一张包含人物+道具+背景的死图拿去缩放。
- **禁止破坏场景大透视与主光源**：对场景资产加风格化笔触时，严禁把原有的灭点透视线和主光源方向涂乱——场景必须能充当可靠的“三维空间参考”。
- **禁止生成无背景逻辑的“塑料假人/悬浮道具”**：任何重要角色或核心物件在生图前必须先补齐片外物理前史。

## 2. 四项执行规范

### 规范 A：主体先写“片外物理逻辑”（Form / Texture / Color 三维落地）
在生成任何反复出现的核心主体（人物、产品、标志性器物）之前，强制先写 3 句片外事实（哪怕视频里不直接演出来，也决定它的视觉真实度）：
1. **Form（形体/体态/剪影）**：它的轮廓、结构比例与使用状态（例：常年穿戴的宽松防雨大衣与工装靴、带有岁月磕碰棱角的金属外壳）；
2. **Texture（表面磨损与肌理）**：环境如何侵蚀了它的表面（例：海风与酒精造成的粗糙浮肿手部、纸面压痕与油墨边缘）；
3. **Color（状态差异与色温）**：不同剧情/信息状态下如何用极克制的色彩细节做区分（例：状态 A 偏暖红焦躁，状态 B 偏冷绿克制）。

### 规范 B：资产拆件清单（按动效驱动需求切分）
所有需要代码动效驱动的场景，按需拆解为以下 5 类独立文件并写入 `ASSET_MANIFEST.json`：

| 资产前缀 | 类型 | 用途与透明度要求 |
| :--- | :--- | :--- |
| `bg_*` | 远景空间底图 | 不透明，承载主光源、大透视和空气氛围；若用于 AI 生视频需显式标注“仅空间参考，不作首帧锁定” |
| `mid_*` | 中景主舞台/主体 | 透明底 PNG（已抠图去白边），作为清晰对焦平面（`blur = 0`） |
| `fg_*` | 前景遮挡/虚焦框 | 透明底 PNG，用于构建真实前后遮挡与快速视差（`parallax > 1.2`） |
| `part_*` / `prop_*` | 独立状态/局部/道具 | 角色拆分为状态变体（`head_stateA/B`、`body`、`hand_closeup`）与关键道具（水杯、仪器、卡片），便于代码独立位移动画 |
| `tex_*` | 透明肌理/光影叠层 | 透明底 PNG（线条、光束、螺旋风纹、脏迹），供代码按关键帧、混合模式和局部景深叠放 |

### 规范 C：场景的“假破坏”红线
对场景底图（`bg_*`）做风格化加工时，严格遵守**“保大骨架、破小秩序”**：
- **不可动**：地平线、建筑/室内主透视线、主光源入射方向、冷暖大格局；
- **可加工（假破坏）**：在墙面/地面局部叠加轻微泥水污渍、极克制的越界几何线条、顺光源方向扫出的薄光束肌理，强化视觉锚点与生活气息。

### 规范 D：输出 `ASSET_MANIFEST.json`
资产落盘后，在项目资产目录生成清单一览表，供 `motion-layout-anti-slop` 与 `motion-optical-grounding` 自动装配：

```json
{
  "scene_id": "scene_01",
  "perspective_horizon_pct": 52,
  "key_light_from": "top-left",
  "assets": [
    {
      "id": "bg_harbor",
      "path": "assets/scene_01/bg_harbor.png",
      "plane": "bg_far",
      "alpha": false,
      "role": "space_reference_and_backdrop"
    },
    {
      "id": "mid_subject",
      "path": "assets/scene_01/mid_subject.png",
      "plane": "mid_hero",
      "alpha": true,
      "role": "primary_focal_anchor"
    },
    {
      "id": "tex_light_beam",
      "path": "assets/scene_01/tex_light_beam.png",
      "plane": "fg_overlay",
      "alpha": true,
      "blend_mode": "screen",
      "role": "ambient_light_accent"
    }
  ]
}
```

## 3. 交付前自检门禁

- [ ] 核心镜头至少拆分为 `bg_far` + `mid_hero`（及以上）的独立图层，无“整张死图硬缩放”；
- [ ] 所有透明底 PNG 边缘已检查无粗糙白边/绿边残留；
- [ ] 场景的透视灭点与主光方向与 `style-tokens.json` 完全一致；
- [ ] `ASSET_MANIFEST.json` 路径均使用项目相对路径（如 `assets/...`，无前导 `/`），兼容 HyperFrames 与 Remotion 打包规范。

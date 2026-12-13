---
name: img-style-lock
description: >-
  Use when anchoring the visual style, physical medium, art direction, moodboard,
  or prompt lexicon of a video project with image-generation models (Midjourney,
  Nano Banana, FLUX, Seedream, etc.) before producing scenes or code motion graphics.
  Eliminates generic AI plastic CG aesthetics and outputs a binding STYLE_LOCK.md contract.
---

# Image Style Lock（生图定风与物理介质锚定）

## 核心原则

生图模型在你的工作流里**不是“自由发挥的画师”，而是“物理介质与视觉世界观的收敛器”**。
AI 味的头号来源是**抽象审美词触发的概率均值回归**（写实塑料 CG、油腻 HDR、完美磨皮、赛博霓虹）。本 Skill 通过“物理媒介替代 + 风格收敛 + 反模式黑名单”把画风死锁在单一物理世界内。

## 1. 反模式黑名单（严禁写入 Prompt 与风格文档）

在任何生图提示词、风格说明或需求拆解中，**绝对禁止**出现以下触发均值俗套的词：

- **禁止抽象审美形容词**：`高级感`、`电影感 (cinematic)`、`有质感`、`精美`、`唯美`、`大片感`、`震撼`、`ultra detailed`、`masterpiece`、`8k`、`hyperrealistic`、`photorealistic`、`unreal engine 5`、`trending on artstation`。
- **禁止写实塑料 CG 路线**：除非项目明确要求实拍摄影，否则禁止用“类 3A 游戏 CG / 写实 3D 渲染”作为风格目标——当前视频与动效体系下，偏写实的表面极易暴露“AI 假人/塑料光滑感”，必须优先选择**带明确物理介质痕的风格化路线**（三渲二、赛璐璐手绘、版画、胶片实拍、纸质拼贴等）。
- **禁止空泛色彩词**：禁止写 `neon`、`cyberpunk glow`、`vibrant colorful`、`teal and orange`。

> 遇到抽象审美意图时，必须查阅 [medium-lexicon.md](./references/medium-lexicon.md) 将其翻译为具体的**物理载体、光学特性与工艺瑕疵**。

## 2. 执行步骤（4 步收敛法）

### Step 1：先立世界观物理锚点，再出图
不要让生图模型决定“画面应该长什么样”。先用 3–5 条纯物理事实定义故事/视频的现实锚点：
1. **地理/时代/环境物理特征**（例：北欧海港阴冷潮湿的木质与铁锈、1970 年代东德印刷厂油墨、实验室示波器荧光屏）；
2. **唯一主物理媒介（Primary Medium）**：从 [medium-lexicon.md](./references/medium-lexicon.md) 中**只选 1 种主媒介 + 至多 1 种辅助工艺**（例如：`赛璐璐动画底片 + 轻微 Risograph 错版网点`，或 `16mm 柯达胶片颗粒 + 暗房轻柔焦`）；
3. **可控瑕疵宣言（Controlled Imperfection）**：明确规定画面里必须保留的 2–3 种物理不完美（如：纸张纤维、笔触停顿、边缘微渗墨、轻微色散、局部构图破格）。

### Step 2：同源情绪板收敛（Moodboard Lock）
参考专业美术视觉开发中的 **同源情绪板约束法**（如 Midjourney Moodboard 塞入大量同源视觉参考并绑定 `--p` 编码，或在其他模型中固定 3–6 张强同源 Style Reference）：
- 禁止用“东拼西凑的参考图”（一张赛博朋克 + 一张水彩 + 一张 3D 渲染）喂给模型；
- 所有参考图必须满足**同媒介、同光比、同色温倾向**；
- 一旦锁定核心定调图（Key Art，建议 2–3 张：1 张远景环境气氛 + 1 张近景主体材质 + 1 张局部细节），全片后续生图全部强制锚定这组定调图。

### Step 3：弱光种子图策略（为二次风格化与代码合成留余地）
如果生图将用于下游手绘重绘、纹理叠加或代码动效合成：
- 优先生成**基本平面或弱光源、仅有清晰基础体积感**的“种子图”（类似刚渲染完未打强油腻高光的白模底子）；
- 严禁让生图模型一次拉满强对比度、炫光和过曝高光——强硬高光会锁死后续色彩过渡和代码层的光学寄生空间。

### Step 4：输出硬契约 `STYLE_LOCK.md`
本阶段结束时，必须在项目目录写入 `STYLE_LOCK.md`，包含以下固定字段（供 `img-color-and-texture` 与 `motion-*` 下游消费）：

```markdown
# STYLE_LOCK
- Primary Medium: <唯一物理媒介，如 16mm matte print / stylized painterly cel-shading>
- Surface Imperfections: <2-3 项必须保留的物理介质瑕疵>
- Light & Atmosphere Logic: <主光方向、软硬度、环境氛围>
- Banned Tropes: <本项目明确封杀的视觉套路清单>
- Reference Anchors: <定调图路径列表或 MJ Moodboard / sref 参数>
- Prompt Prefix (Fixed): <全片生图统一前置风格词，零抽象形容词>
- Negative Prompt (Fixed): <全片生图统一负面词>
```

## 3. 交付前自检门禁

- [ ] `STYLE_LOCK.md` 与所有生图 Prompt 中 **0 次**出现黑名单里的抽象审美词；
- [ ] 全片只锁定了 **1 套**主物理媒介，没有多种媒介互相打架；
- [ ] 定调图放大至 100% 时可见明确的物理表面质感，无塑料磨皮高光；
- [ ] 下游已明确需要进入 `img-color-and-texture` 抽取 `style-tokens.json`。

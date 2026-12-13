---
name: motion-layout-anti-slop
description: >-
  Use when designing scene layouts, typography, visual hierarchy, color styling, and
  component geometry for code-driven motion graphics (HyperFrames, Remotion, HTML/SVG/CSS).
  Eliminates generic AI SaaS dashboard aesthetics by enforcing style-tokens.json,
  80/20 focal restraint, asymmetric grids, and controlled local "假破坏" imperfections.
---

# Motion Layout Anti-Slop（代码动效反模板构图与局部“假破坏”）

## 核心原则

代码动效最容易一眼露馅的“AI 味”，是代码大模型在无约束下默认吐出的 **SaaS 仪表盘均值模板**（居中卡片墙、大圆角、玻璃拟态、紫蓝渐变、四角落塞满角标）。
人类高级动态平面设计的底层法则是：**骨架极度克制严谨（80/20 偏心与留白），局部刻意制造受控“假破坏”**。

## 1. 反模式黑名单（触发任意一条即判定不合格）

- **禁止 SaaS 卡片墙模板**：严禁无故使用“深色背景 + 居中 3 列圆角卡片 + `backdrop-filter: blur()` 玻璃拟态 + 发光描边 + 默认 `Inter` 均匀字号”。
- **禁止硬编码算法死色**：代码里严禁出现未经 `style-tokens.json` 授权的 `#000000`、`#FFFFFF`、Tailwind 默认高饱和蓝/紫/青渐变（如 `from-purple-500 to-cyan-400`）。
- **禁止“生怕画面空”的满铺装饰**：严禁在画面四个角落同时堆放无功能 HUD 框、随机漂浮发光粒子、旋转光环或凑数小标签。
- **禁止全画面平均对齐与平均字号**：标题、副标题、标注、数字之间若缺乏明显比例落差，立刻呈现廉价 PPT 感。

## 2. 四项执行规范

### 规范 A：强制消费 `style-tokens.json`（没收代码自由配色权）
1. 在编写任何场景 HTML/CSS/TSX 前，先读取项目根目录的 `style-tokens.json` 并映射为 CSS Custom Properties（HyperFrames 映射至 `:root` + `var(--...)`，Remotion 导出为只读 `TOKENS` 常量）；
2. 画面面积配色严格服从 **70 / 25 / 5 比例**：
   - `surface_base_70` 占画面主底色；
   - `structure_mid_25` 承载图形、次级块面与辅助信息；
   - `accent_focal_5` 全镜仅允许出现在 **1 个核心锚点**（关键词、关键数据点或主线高亮），面积严控在 5% 以内；
3. 冷暖同时出现时必须使用 `bridge_transition` 缓冲，所有投影与暗部必须使用 `shadow_subtone` 而非纯黑。

### 规范 B：克制的偏心（80/20 单一焦点与强制留白）
1. **单镜单锚点**：每个分镜只允许存在 **1 个视觉主角**（一句核心金句 / 一组关键数据 / 一个主体资产），其余 80% 画面作为低对比呼吸空间退后；
2. **强制负空间占比**：非实拍满屏分镜中，主动留白/低频背景区域必须达到 **`>= 35%–50%`**；
3. **非对称编辑网格**：优先采用 `2:5`、`3:7` 或左下/左上偏心锚点构图，少用“绝对水平垂直居中”；同时保持核心内容在 `90%` 动作安全区、主字幕/关键文字在 `80%` 标题安全区内；
4. **极端比例对比（Scale Contrast）**：
   - 主视觉/大字号与次级说明/索引标签字号比至少 **`>= 3.5:1`**（海报级冲击镜头可拉至 `5:1` 以上）；
   - 数据/编号/时间戳使用等宽或 `font-variant-numeric: tabular-nums` 形成精密编辑感。

### 规范 C：大骨架严谨 + 局部“假破坏”（Controlled Imperfection）
为了打破代码矢量的冰冷秩序感，在主网格和大透视绝对严谨的前提下，允许按 `style-tokens.json` 的 `imperfections.allowed_fake_breaks` 引入 **1–2 处局部假破坏**（严禁泛滥）：
- **微越界几何线**：1px–2px 引导线或手绘感外框刻意超出容器边界 `8–24px`（HyperFrames 中按契约标注 `data-layout-allow-overflow`）；
- **有机微倾角**：次级便签、剪报、印章或索引块可给 `±0.6°–1.8°` 确定性微偏角（切忌用运行时随机值）；
- **破格裁剪**：允许主体插画/特写边缘干净裁切出画框，制造摄影取景感而非“缩在框里的素材”。

### 规范 D：文字与图形的物理介质感
- 优先为图形描边使用非绝对均匀的视觉层次（例如主线 `2px` 配 `0.75px` 极细辅助刻度线，或 SVG `feDisplacementMap` 极低幅度 `scale=1.2–2.2` 模拟手绘/油墨边缘微抖动）；
- 禁用未经调校的默认 `box-shadow: 0 10px 30px rgba(0,0,0,0.3)`；改用方向匹配 `key_light_direction`、色值来自 `shadow_subtone` 的低扩散偏移投影或硬切印刷叠影。

## 3. 交付前自检门禁（抽帧视觉审查必查）

- [ ] 画面里是否能用一根手指在 0.5 秒内指认出**唯一的视觉焦点**？
- [ ] 全文件搜索 `#000` / `#000000` / `#fff` / `#ffffff` / `backdrop-filter` 是否为 **0 处**未授权使用？
- [ ] 留白与低对比区域是否足够（无满铺焦虑与四角挂件堆砌）？
- [ ] 是否严格遵守了所在框架的布局契约（HyperFrames 安全区与 `data-layout-allow-overflow` / Remotion 绝对坐标稳定）？

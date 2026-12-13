---
name: motion-rhythm-and-timing
description: >-
  Use when programming animation timelines, easing curves, frame-rate quantization,
  scene durations, and cuts in HyperFrames (GSAP) or Remotion (React). Replaces
  robotic ease-in-out gliding and uniform pacing with Newtonian damping, deterministic
  8-12fps stepped texture jitter (抽帧顿挫感), local-motion stillness, and uneven beat rhythm.
---

# Motion Rhythm & Timing（力学惯性、双帧率抽帧与非均匀节拍）

## 核心原则

代码动效暴露“机器算出来的”头号破绽，不是画得丑，而是**时间维度上过于平滑和均匀**：千篇一律的 `ease-in-out`、匀速飘浮、等间隔排队出场、60fps 无模糊塑料丝滑。
去 AI 味的时间法则只有三句话：**主运动要有质量与阻尼、肌理层要敢抽帧造顿挫、剪辑节奏要密疏顿炸不平均。**

## 1. 反模式黑名单（严禁写入动效代码）

- **禁止全篇默认缓动**：严禁默认写 `ease: "power1.inOut"`、`ease-in-out` 或 `linear`（仅匀速机械扫描线/视差底图微漂移例外）。
- **禁止均匀排队 PPT 出场**：严禁所有元素按固定 `stagger: 0.2` 全部从下往上 `y: +30 -> 0, opacity: 0 -> 1` 飘入。
- **禁止满屏同时蠕动**：严禁背景、标题、图标、装饰线、粒子在同一秒内全部处于运动状态。
- **禁止均等镜头时长**：严禁整片每个分镜都是呆板的 `3.0s / 3.0s / 3.0s / 3.0s`。
- **禁止破坏确定性渲染**：严禁使用 `Date.now()`、未设种子的 `Math.random()`、`setInterval` 或 GSAP `repeat: -1`——所有抽帧和微抖动必须是**纯时间/帧号函数**（完全兼容 HyperFrames 逐帧 seek 与 Remotion 并行帧渲染）。

## 2. 四项执行规范

### 规范 A：力学惯性与非对称缓动白名单
真实物体有重量，**起步爆发干脆、刹车收尾有长阻尼**（或干脆硬切）：

| 动作意图 | HyperFrames (GSAP) 推荐 | Remotion 推荐 |
| :--- | :--- | :--- |
| 主体爆发入场 + 长阻尼落定 | `ease: "expo.out"` 或 `"power4.out"`（`0.45–0.75s`） | `spring({ frame, fps, config: { stiffness: 220, damping: 20, mass: 0.9 } })` |
| 带重量感的微过冲落位 | `ease: "back.out(1.25)"`（严禁超过 `1.7` 变卡通弹跳） | `spring({ frame, fps, config: { stiffness: 260, damping: 14, mass: 1.0 } })` |
| 干脆退场 / 收束 | `ease: "power3.in"`（`0.2–0.35s`）或 **0 帧硬切** | `Easing.bezier(0.55, 0, 1, 0.45)` 或 **0 帧硬切** |
| 镜头微推进 / 呼吸感 | 极克制微动（整镜缩放 `1.00 -> 1.035`，禁用夸张拉镜头） | `interpolate(frame, [0, dur], [1, 1.035])` |

### 规范 B：局部动、大部静（20/80 运动预算）
- 任意时间点，画面中最多只有 **1 个主焦点区块（<= 20% 视觉权重）**在执行明显位移/形变；
- 其余 80% 画面保持静止或极低速视差，依靠**动静对比**制造导演级视线引导。

### 规范 C：双帧率混排——代码级“动画抽帧顿挫感”
代码动效可以精准复刻《爱死机》/《蜘蛛侠纵横宇宙》式的手工抽帧质感：
1. **视频基底帧率**：叙事/风格化短片优先用 **`24fps`** 输出（HyperFrames 若按 30fps 交付，对风格化层做 3 帧量化即得 `10fps` 顿挫感）；
2. **双帧率策略**：
   - **主位移/相机视差**：走完整基底帧率（24fps/30fps）配强阻尼曲线，保证可读性；
   - **手绘线条、描边抖动、纸纹位移、螺旋风纹、半调网点、装饰图形**：强制量化为 **`8–12fps` 抽帧步进**，瞬间杀死塑料丝滑感。
3. **确定性实现范式（零随机、可逐帧复现）**：

```js
// HyperFrames (GSAP) — 确定性 8fps 纹理抽帧步进（按 clip 时长计算总步数）
const clipDur = 3.0; // seconds
const stepFps = 8;
const totalSteps = Math.max(1, Math.round(clipDur * stepFps));
tl.to("#tex-hand-stroke", {
  x: 3,
  y: -2,
  rotation: 0.8,
  duration: clipDur,
  ease: `steps(${totalSteps})`,
}, 0);
```

```ts
// Remotion (React/TS) — 确定性 8fps 量化帧号 + 纯函数哈希抖动
const STEP_FPS = 8;
const stepIndex = Math.floor((frame / fps) * STEP_FPS);
const hash = (n: number, seed: number) => {
  const x = Math.sin(n * 127.1 + seed * 311.7) * 43758.5453;
  return x - Math.floor(x);
};
const jitterX = (hash(stepIndex, 1) - 0.5) * 4; // [-2px, +2px]
const jitterRot = (hash(stepIndex, 2) - 0.5) * 1.4; // [-0.7deg, +0.7deg]
```

### 规范 D：非均匀节拍（密—疏—顿—炸）与瞬态视觉切割
1. **长短镜头交替**：用节奏对比制造呼吸——例如连续 `2–3` 个 **`0.5s–0.9s`** 紧凑快切后，紧跟一个 **`1.8s–3.2s`** 的安静定格（Hold），让核心信息彻底沉淀；
2. **敢用 0 帧硬切（Hard Cut）**：场景切换默认优先 **0 帧硬切**，而不是每次都套交叉溶解（Crossfade）或滑屏转场；
3. **0.28 秒视觉切割器（Transient Breaker）**：在重大章节转折或情绪突变前，可插入一个持续 **`0.20s–0.30s`（24fps 下 5–7 帧）** 的高对比手绘多色线条/反色网格闪切，专门用于打破上一幕的构图秩序，再硬切进下一幕。

## 3. 交付前自检门禁

- [ ] 全项目是否已清零无脑 `ease-in-out` 和全员同速匀速上浮？
- [ ] 是否存在至少 1 层采用 **8–12fps 确定性抽帧**的肌理/笔触/微抖动元素（且不含 `Math.random()` / `Date.now()` / `repeat: -1`）？
- [ ] 相邻 3 个镜头的时长是否存在明显长短反差（而非均等切片），且关键画面留足了静止阅读 Hold？
- [ ] 任意时刻是否做到“局部动、大部静”，无满屏同时乱飞？

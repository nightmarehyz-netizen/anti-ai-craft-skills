# Anti-AI Craft — Meta-Principle & Skill Router

This repository governs **image-anchored, code-driven motion graphics** (HyperFrames & Remotion) to eliminate generic AI visual/motion/audio slop.

## Meta-Principle (Non-Negotiable)

- **Never use abstract aesthetic adjectives** (`高级感`, `电影感`, `有质感`, `大片感`, `cinematic`, `ultra detailed`, `不要有 AI 味`) as prompts or design specifications — they trigger mean-regression clichés in models.
- Every visual, motion, and audio decision MUST be expressed as **Negative Blacklists + Quantitative Physical Parameters + Explicit Controlled Imperfections**.

## Two-Domain × 7-Skill Pipeline Router

Load **only** the granular skill(s) required for the current production stage:

| Domain | Stage | Skill | Binding Output |
| :--- | :--- | :--- | :--- |
| **Image (生图定调)** | 1. 媒介与画风锁定 | `img-style-lock` | `STYLE_LOCK.md` |
| **Image (生图定调)** | 2. 反算法色彩、肌理与 Token 抽取 | `img-color-and-texture` | `style-tokens.json` |
| **Image (生图定调)** | 3. 分层资产拆件与空间透视 | `img-asset-modular` | `ASSET_MANIFEST.json` |
| **Motion (代码动效)** | 4. 反模板构图与局部“假破坏” | `motion-layout-anti-slop` | Scene Layout (consumes `style-tokens.json`) |
| **Motion (代码动效)** | 5. 力学惯性、双帧率抽帧与非均匀节拍 | `motion-rhythm-and-timing` | Deterministic Timeline (HyperFrames / Remotion) |
| **Motion (代码动效)** | 6. 光学寄生合成与成片统一底片 | `motion-optical-grounding` | Grounded Composite + Final Film Pass MP4 |
| **Motion (代码动效)** | 7. 反数字真空与音画物理耦合 | `motion-audio-coupling` | `BEATS.json` + Room Tone + Restrained Foley Mix |

## Hard Cross-Stage Redlines

1. **No raw `#000000` / `#FFFFFF`** — always consume lifted tones, `bridge_transition`, and `shadow_subtone` from `style-tokens.json`.
2. **No SaaS card-wall defaults** — enforce 80/20 single focal anchor and `>= 35%` negative space.
3. **No global `ease-in-out` or non-deterministic randomness** — never use `Date.now()`, unseeded `Math.random()`, or `repeat: -1`.
4. **No static noise PNG overlays on video** — film grain MUST be temporal/dynamic (`allf=t+u` in FFmpeg or deterministic stepped grain).
5. **No digital audio vacuum** — every video > 5s carries a continuous `-34` to `-38 dB` Room Tone bed.

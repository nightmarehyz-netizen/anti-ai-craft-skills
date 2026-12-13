# anti-ai-craft-skills

面向 **「生图模型定风格 + 代码做动效（HyperFrames / Remotion）」** 工作流的去 AI 味细分 Skill 套件。

核心设计遵循**元原理**：**禁止用“高级感 / 电影感 / 有质感”这类抽象审美词指挥 AI**，而是通过 **反模式黑名单 + 结构化资产契约 + 可量化物理参数 + 可控瑕疵**，把生图模型与代码动效焊死在同一个物理与叙事世界里。

---

## 整体架构：2 大板块 × 7 份细分 Skill

```mermaid
flowchart LR
    subgraph IMG["板块一：生图与视觉定调（Image）"]
        S1["img-style-lock\n物理媒介锁定"] -->|"STYLE_LOCK.md"| S2["img-color-and-texture\n反算法色域与肌理"]
        S2 -->|"style-tokens.json"| S3["img-asset-modular\n模块化拆件与透视"]
    end

    subgraph MOT["板块二：代码动效与后期统一（Motion）"]
        M1["motion-layout-anti-slop\n反模板构图与假破坏"]
        M2["motion-rhythm-and-timing\n力学惯性与双帧率抽帧"]
        M3["motion-optical-grounding\n光学寄生与统一底片"]
        M4["motion-audio-coupling\n反真空与音画耦合"]
        M1 --> M2 --> M3
        M4 -.->|"BEATS.json 驱动时间轴"| M2
        M4 --> M3
    end

    S2 -.->|"色板与光学契约"| M1
    S3 -->|"ASSET_MANIFEST.json"| M1
```

### 板块一：生图板块（`skills/img-*`）

| Skill | 职责定位 | 关键产物 / 工具 |
| :--- | :--- | :--- |
| [`img-style-lock`](./skills/img-style-lock/SKILL.md) | 封杀抽象审美词与写实塑料 CG，以物理媒介词 + 同源情绪板收敛风格 | `STYLE_LOCK.md` + [物理媒介转译词典](./skills/img-style-lock/references/medium-lexicon.md) |
| [`img-color-and-texture`](./skills/img-color-and-texture/SKILL.md) | 70/25/5 受限色板、过渡色、暗部藏色、明暗交界线肌理、静图 4 步柔焦颗粒 | `style-tokens.json`（[Schema](./skills/img-color-and-texture/references/token-schema.json)）+ [`apply_still_optical.ps1`](./skills/img-color-and-texture/scripts/apply_still_optical.ps1) |
| [`img-asset-modular`](./skills/img-asset-modular/SKILL.md) | 角色状态/道具/前中后景/透明纹理 PNG 拆件、保大透视+局部假破坏、片外逻辑 | `ASSET_MANIFEST.json` |

### 板块二：动效板块（`skills/motion-*`）

| Skill | 职责定位 | 关键产物 / 工具 |
| :--- | :--- | :--- |
| [`motion-layout-anti-slop`](./skills/motion-layout-anti-slop/SKILL.md) | 封杀 SaaS 卡片模板、强制消费 `style-tokens.json`、80/20 单一焦点、非对称与局部假破坏 | 场景排版与组件结构 |
| [`motion-rhythm-and-timing`](./skills/motion-rhythm-and-timing/SKILL.md) | 封杀全篇 `ease-in-out`、力学爆发阻尼、局部动大部静、确定性 `8–12fps` 抽帧步进、0.28s 视觉切割 | HyperFrames (GSAP) / Remotion 确定性时间轴 |
| [`motion-optical-grounding`](./skills/motion-optical-grounding/SKILL.md) | 景深/视差/环境光染色/混合模式光学寄生、3 图层呼吸法、成片统一 4 步柔焦 + 时域动态颗粒 | [`apply_video_film_pass.ps1`](./skills/motion-optical-grounding/scripts/apply_video_film_pass.ps1) |
| [`motion-audio-coupling`](./skills/motion-audio-coupling/SKILL.md) | 贯穿 `-35dB` Room Tone 反真空、语音重音驱动时间轴、克制 Foley 微拟音、混音指标 | `BEATS.json` + 混音规范 |

---

## 使用方式

### 方式一：单项目隔离测试（推荐先这样测，不污染全局）

将需要的 Skill（或全部 7 份）复制到目标视频项目的 `.agents/skills/` 中即可仅在该项目生效：

```powershell
# 示例：将全部 7 份 Skill 和总路由规则拷贝到单个测试项目
$target = "D:\remotion-neo\你的测试项目"
New-Item -ItemType Directory -Force -Path "$target\.agents\skills", "$target\.agents\rules" | Out-Null
Copy-Item -Recurse -Force ".\skills\*" "$target\.agents\skills\"
Copy-Item -Force ".\rules\AGENTS.md" "$target\.agents\rules\anti-ai-craft.md"
```

也可以只挑某几个阶段测试（例如只拷 `img-color-and-texture` + `motion-optical-grounding` 到 `.agents/skills/`）。

### 方式二：验证满意后升级为全局插件（一键开关）

确认规则在测试项目中效果稳定后，将本仓库整包放入 Antigravity 全局插件目录即可作为插件统一开关：

```powershell
git clone https://github.com/nightmarehyz-netizen/anti-ai-craft-skills.git "$env:USERPROFILE\.gemini\config\plugins\anti-ai-craft"
```

---

## 附带光学后处理脚本（基于 FFmpeg）

1. **静图 4 步柔焦颗粒退化**（Procreate 变暗 + 叠加 + 线性光 + 杂色自动化复刻）：
   ```powershell
   .\skills\img-color-and-texture\scripts\apply_still_optical.ps1 -InputPath .\raw.png -OutputPath .\polished.png
   ```
2. **成片统一物理底片焊死**（3 层视频克制柔焦 + 抬黑位 + 轻微色散暗角 + **时域动态胶片颗粒**）：
   ```powershell
   .\skills\motion-optical-grounding\scripts\apply_video_film_pass.ps1 -InputPath .\render_raw.mp4 -OutputPath .\render_final.mp4 -TargetFps 24
   ```

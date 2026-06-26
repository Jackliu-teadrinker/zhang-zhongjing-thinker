<div align="center">

# 张仲景 · 思维操作系统

**把张仲景(东汉,约 150-219 AD)的《伤寒杂病论》蒸馏成可运行、可教学的 Agent Skill。**

Claude Code / Codex / OpenClaw / Hermes Agent Skill。装进 agent 后,可以用张仲景的六经辨证框架
审视症状、方证、诊疗次序问题,然后调用 nihaisha-tcm 等资料检索 skill 拿到具体方证、课次、板书证据。

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/Jackliu-teadrinker/zhang-zhongjing-thinker?style=flat)](https://github.com/Jackliu-teadrinker/zhang-zhongjing-thinker/stargazers)
[![Skill](https://img.shields.io/badge/Agent-Skill-orange.svg)](./SKILL.md)
[![TCM](https://img.shields.io/badge/TCM-%E5%BC%A0%E4%BB%B2%E6%99%AF-green.svg)](./references/research/01-writings.md)
[![Course](https://img.shields.io/badge/course-multi--module-blue.svg)](./SKILL.md)

**English** → [docs/README.en.md](./docs/README.en.md)

</div>

---

> ⚠️ **医疗边界**:本项目用于张仲景课程学习、思维框架训练和中医理论整理,**不用于医疗诊断、个体化治疗、处方、剂量或针灸操作**。
> 涉及附子类、四逆汤辈、大承气汤/急下存阴、抵当汤、大陷胸汤、癌症/肿瘤、孕产、儿童、胸痛、意识改变、
> 严重脱水或其他急危重症时,**应立即咨询合格医生或急诊处理**。

---

## 能做什么

- **六经传变定位**:用「太阳→阳明→少阳→太阴→少阴→厥阴」六段时空轨道看一个新症状
- **方证对应检索**:按症状组合 → 方剂方向(有是证,用是方;无是证,不用是方)
- **表里先后缓急仲裁**:遇到复杂证候(表里同病、新旧同病、合病并病),按决策树决定先治哪一层
- **阴阳自和判断**:任何治疗手段都只是手段,终极目标是让人体回到「阴阳自和」状态
- **中虚为明 / 司外揣内**:诊断的认识论 — 不被病名、患者主诉、既往诊断框住
- **脏腑气化 / 物理医学**:中医的物理模型 — 温度、压力、速度、时间是基本变量
- **8 条决策启发式**:每条都配伤寒论原文 + 误用风险

## 适合哪些场景

| 场景 | 适合程度 | 说明 |
| --- | --- | --- |
| 学习张仲景《伤寒论》/《金匮要略》 | 很适合 | 从六经、方证、辨证三轴进入课程 |
| 复习某一课 / 整理学习笔记 | 很适合 | 与 nihaisha-tcm 配套使用,思维框架 + 资料检索 |
| 用白话提问中医辨证 | 很适合 | 走 zhang-zhongjing-thinker 思维框架,再跳 nihaisha-tcm 资料 |
| 想看方证对比 / 反直觉案例 | 很适合 | SKILL.md H1-H8 给出 8 个反直觉案例 |
| 真实病情用药决策 | **不适合** | 本 skill 不提供个人诊断、处方、剂量或自我用药建议 |

## 蒸馏方法

本项目是对张仲景原典(《伤寒杂病论》398 条 113 方 + 金匮 25 篇)的**思维操作系统蒸馏**,而非方剂清单堆砌。

具体过程:
1. **本地材料**:`nihaisha-tcm` skill 中已蒸馏的倪海厦张仲景原典解读(仲景心法 6 课、伤寒论 15 课、
   金匮要略 21 课、临床案例 48 课、扶阳论坛 5 课,共 100+ 小时),已内嵌张仲景原文条文与后世解读
   (成无己、柯琴、尤在泾一线)的对话
2. **结构化抽取**:从中提炼 6 个 mental model + 8 条 decision heuristic + 完整的表达 DNA + 反模式
3. **可追溯**:每个 mental model 都标注 evidence 来源(本地文件 + 条文),每个 heuristic 都配
   伤寒论具体条文和误用风险
4. **诚实边界**:未做的工作(成无己/柯琴/尤在泾/胡希恕等后世解读的原文逐字校验)透明标注

详细蒸馏笔记见 `references/research/01-writings.md`。

## 安装

### 方式一:让 AI 自己装

把下面这段 prompt 丢给你的 AI 助手:

```text
帮我安装 zhang-zhongjing-thinker skill:
https://github.com/Jackliu-teadrinker/zhang-zhongjing-thinker
```

agent 可以 clone 仓库,再把目录安装到对应的 skills 目录。

### 方式二:手动安装

```bash
git clone https://github.com/Jackliu-teadrinker/zhang-zhongjing-thinker.git
cd zhang-zhongjing-thinker
bash install_as_skill.sh --target hermes    # Hermes Agent
# 或
bash install_as_skill.sh --target codex     # Codex
bash install_as_skill.sh --target claude    # Claude Code
bash install_as_skill.sh --target openclaw  # OpenClaw
```

脚本会把 skill 装到:

- **Hermes**: `~/.hermes/skills/zhang-zhongjing-thinker/`
- **Codex**: `~/.codex/skills/zhang-zhongjing-thinker/`
- **Claude Code**: `~/.claude/skills/zhang-zhongjing-thinker/`
- **OpenClaw**: `~/skills/zhang-zhongjing-thinker/`

装完后重启对应 agent,让 skill 元数据重新加载。

## 与 nihaisha-tcm 配合使用(推荐)

`zhang-zhongjing-thinker` 是「思维框架校准层」,`nihaisha-tcm` 是「课程资料检索层」。
两个 skill 平级、互补,推荐同时安装:

```
[用户问] "感冒怕冷无汗,该用麻黄汤还是桂枝汤?"

[zhang-zhongjing-thinker 思维层]
  - M1 六经定位 → 太阳病
  - H5 尺脉津液 → 先查
  - M2 方证对应 → 汗出是关键分水岭
  - H2 表证未解 → 此时可汗,不可下
  ↓ 锁定方向

[nihaisha-tcm 资料层]
  - formula-patterns.md 桂枝汤/麻黄汤行
  - beginner-questions.md L31-32
  - 截图证据:search_screenshots.py 麻黄汤 太阳伤寒
  ↓

[输出] 先给"思维框架扫描"(zhongjing),再给"具体方证 + 课次 + 截图"(nihaisha)
```

详细配合方案见 `SKILL.md` §「与 nihaisha skill 的配合使用」。

## 核心心智模型(6 个)

| # | 模型 | 一句话 |
|---|---|---|
| M1 | **六经传变** | 病是六段时空轨道(太阳→阳明→少阳→太阴→少阴→厥阴),不是静态"症" |
| M2 | **方证对应** | 有是证,用是方;无是证,不用是方 — 症状组合越精确,方剂选择越确定 |
| M3 | **表里先后缓急** | 治法优先级仲裁 — 不是"什么病用什么药"的并列句,而是优先级的树 |
| M4 | **阴阳自和 / 阳化气阴成形** | 治疗目标是让人体回到"阴阳自和"状态,不是消灭症状 |
| M5 | **中虚为明 / 司外揣内** | 医者放空成"空杯",从外在体征推断内在脏腑气化 |
| M6 | **脏腑气化 / 二次蒸馏** | 中医是物理医学,以温度、压力、速度、时间为基本变量 |

完整说明见 [`SKILL.md`](./SKILL.md)。

## 决策启发式(8 条)

| # | 启发式 | 条文 |
|---|---|---|
| H1 | 三阳合病/并病 → 看哪一经主症最突出,定哪一经为主 | 99/172/219 条 |
| H2 | 表证未解 → 严禁攻下/吐法 → 否则表邪内陷 | 44/67 条 |
| H3 | 表里同病,里已虚寒 → 急当救里,后解表 | 91 条 |
| H4 | 汗/吐/下后变证 → 审"病机",不可原方续进 | 16 条 |
| H5 | 发汗前必查"尺脉"+ 津液状态 → 否则禁汗 | 49/50/83-89 条 |
| H6 | 寒热真假 / 真寒假热 → 看小便颜色、脉象、渴饮 | 317/350 条 |
| H7 | 中病即止 → 攻下/发汗/利水都不可过剂 | 208/253 条 + 十枣汤 |
| H8 | 阴证/三阴病 → 重视"胃气"和"阳气",不可强攻 | 273/323/332 条 |

## 反直觉案例(常见错误路线)

1. **合病下利** — 不走桂枝/小柴胡/承气,直取少阳热利(黄芩汤)
2. **误汗伤津** — 发汗前必查尺脉与津液状态(否则成"坏病")
3. **强攻阴证** — 脉微细、但欲寐时禁承气/抵当(走四逆辈)
4. **真寒假热 vs 真热假寒** — 看小便、看脉、看渴饮,不要被面赤/身热迷惑
5. **主表漏收** — 主表没查到方剂时,退路查 ebooks-scan-essence.md
6. **中病即止** — 攻下/发汗/利水都不可过剂,见好就收

完整案例库见 [`SKILL.md`](./SKILL.md) §「反直觉案例库」。

## 文件结构

```
zhang-zhongjing-thinker/
├── README.md                              # 本文件(中英双语入口)
├── LICENSE                                # MIT
├── install_as_skill.sh                    # 安装脚本(支持 hermes/codex/claude/openclaw)
├── SKILL.md                               # 主 Skill 文档(给 agent 加载)
├── .gitignore
├── docs/
│   └── README.en.md                       # 英文 README
└── references/
    └── research/
        └── 01-writings.md                 # 蒸馏笔记(305 行,含 6 model + 8 heuristic + DNA + 反模式)
```

## 版权与用途说明

本项目仅作个人学习、思维框架训练与技术交流使用,不作商业用途。项目中涉及的课程名称、引文、整理与
相关资料版权归原权利人所有;如有侵权或不适宜公开的内容,请联系删除。

本项目不附带任何倪海厦课程截图或音频;如需使用,请访问 [nihaisha-tcm](https://github.com/JuneYaooo/nihaixa-tcm) 仓库。

## 致谢与社区

感谢以下项目和社区:

- **[nihaisha-tcm](https://github.com/JuneYaooo/nihaixa-tcm)** — 提供倪海厦 100+ 小时张仲景原典解读蒸馏材料,本 skill 的 evidence 来源
- **[Datawhale 社区](https://github.com/datawhalechina)** 与 **[LINUX DO — 中文开发者社区](https://linux.do/)** — 对开源学习、技术交流和知识共创氛围的长期推动
- **[Hermes Agent](https://hermes-agent.nousresearch.com/)** — Self-improving Agent 框架
- **[lineage-skill](https://github.com/JuneYaooo/lineage-skill)** — 课程蒸馏方法来源

## 交流社群

欢迎扫码加入微信交流群,交流张仲景思维框架学习、中医理论整理、Agent Skills 使用、资料检索与学习笔记
共建等相关内容。

本群仅用于非商业的学习交流与技术讨论,不提供个人诊断、处方、剂量或自我用药建议。

<p align="center">
  <img src="./docs/wechat_public_code.jpg" alt="zhang-zhongjing-thinker 微信交流群二维码" width="260">
</p>

---

# Zhang Zhongjing · Thinking Operating System (English)

**Distill Zhang Zhongjing's (Eastern Han, c. 150-219 AD) Shang Han Za Bing Lun into a runnable, teachable Agent Skill.**

Claude Code / Codex / OpenClaw / Hermes Agent Skill. Once installed, your agent can use Zhang Zhongjing's
six-channel pattern identification framework to analyze symptoms, formulas, and diagnostic priorities —
then call `nihaisha-tcm` (or other retrieval skills) to fetch concrete formula evidence, lesson references,
and screenshot board evidence.

> ⚠️ **Medical Disclaimer**: This project is for course study, framework training, and theoretical
> organization of Zhang Zhongjing's work. **Not for medical diagnosis, individualized treatment,
> prescriptions, dosage, or acupuncture operations.**
>
> For urgent, severe, pregnancy-related, pediatric, medication-interaction, cancer/tumor, or any
> acute clinical situation, **consult a licensed clinician or emergency department immediately**.

## What it does

- **Six-channel pattern identification**: frame a new symptom using the six-stage spatiotemporal track
  (Taiyang → Yangming → Shaoyang → Taiyin → Shaoyin → Jueyin)
- **Formula-pattern correspondence**: symptoms → formula direction (`有是证,用是方;无是证,不用是方`)
- **Exterior/interior sequencing & priority arbitration**: decision tree for complex patterns
  (combined exterior-interior, new-old disease, combined channel diseases)
- **Yin-Yang self-harmony**: every therapeutic method is a means; the goal is restoring the body's
  self-regulation
- **Empty-cup diagnostics / inference from the exterior**: don't be trapped by disease names or patient
  narratives
- **Zangfu qi transformation / physical medicine**: TCM as physics — temperature, pressure, speed,
  time as fundamental variables

## Install

### Option 1: Let your AI install it

Give your AI assistant this prompt:

```text
Install zhang-zhongjing-thinker skill:
https://github.com/Jackliu-teadrinker/zhang-zhongjing-thinker
```

### Option 2: Manual install

```bash
git clone https://github.com/Jackliu-teadrinker/zhang-zhongjing-thinker.git
cd zhang-zhongjing-thinker
bash install_as_skill.sh --target hermes    # Hermes Agent
# or
bash install_as_skill.sh --target codex
bash install_as_skill.sh --target claude
bash install_as_skill.sh --target openclaw
```

The script will install the skill to:

- **Hermes**: `~/.hermes/skills/zhang-zhongjing-thinker/`
- **Codex**: `~/.codex/skills/zhang-zhongjing-thinker/`
- **Claude Code**: `~/.claude/skills/zhang-zhongjing-thinker/`
- **OpenClaw**: `~/skills/zhang-zhongjing-thinker/`

## License

MIT — see [`LICENSE`](./LICENSE).

## Acknowledgments

- [nihaisha-tcm](https://github.com/JuneYaooo/nihaixa-tcm) — Ni Haisha's 100+ hours of Zhang Zhongjing
  classical interpretation distillation (the evidence foundation for this skill)
- [Datawhale](https://github.com/datawhalechina) and [LINUX DO](https://linux.do/) — open learning
  community
- [Hermes Agent](https://hermes-agent.nousresearch.com/) — self-improving agent framework
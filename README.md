# DreamHelper ✨

> **有想法，说不清，也能做出来。**
> 一个通用 AI Agent Skill，专门帮**不擅长组织表达、不会写 Prompt/PRD、不懂代码术语**的人，把脑海里零散模糊的想法，一步步变成真正能打开、能点、能用、能分享的成品。

[English Documentation](./README.en.md)

---

## 为什么做 DreamHelper？

很多人脑子里都有很棒的小点子——想做个顺手的记账页、给家里老人用的提醒工具、整理每天乱七八糟文件的帮手、或者“像 XX 软件但更简单一点”的专属工具。

但一打开 Codex、Claude Code、Antigravity、Cursor 这类 AI 编程工具，常常卡在三堵墙上：

1. **说不出口**：只说一两句大白话，AI 要么瞎猜乱写一大堆，要么反手甩出 8 个专业问题让人直接劝退。
2. **听不懂黑话**：被问“选 React 还是 Vue？用 SQLite 还是 localStorage？端口冲突了自己跑一下 `npm run dev`”，瞬间懵圈。
3. **改不到点上**：看到界面只觉得“感觉怪怪的 / 不太顺手 / 太乱了”，说不出专业修改词，AI 只会反问“请具体说明”。

**DreamHelper 把“怎么沟通”和“怎么做技术”全部扛下来，你只需要做选择题、看真实画面、凭感觉说大白话。**

---

## 效果对比：普通模式 vs DreamHelper

| 场景 | 普通 AI 编程助手 | 开启 DreamHelper 后 |
| :--- | :--- | :--- |
| **你只说了一句模糊的话**<br>「我想做个帮我坚持每天喝水和运动的，别太复杂」 | 立刻甩出 7 个技术/产品问题（认证、数据库、UI 框架、移动端适配方案……），或者直接建一个 40 个文件的重型工程。 | 先用 1 句话复述核心想法让你觉得“懂我”；再给 **2 个带默认推荐的选择题**（直接回 `1 1` 或「你定」）；确认 10 秒简明蓝图后，几分钟给出**干净好看、点开即用的第一版**。 |
| **你说出了模糊反馈**<br>「打开看了，感觉怪怪的，有点乱」 | 回复：「请具体描述哪些元素布局或交互不符合您的预期。」 | **绝不反问“请具体说明”**。主动诊断并给出选项：「我猜最接近下面哪条？① 按钮和卡片太挤了 ② 配色太冷 ③ 每次记录要点太多下？选数字就行。」 |
| **运行遇到报错** | 把 50 行红色英文报错堆栈甩到屏幕上让你自己查。 | **静默先排查、装依赖、换端口、自测修好**；只有真需要你操作（如填密钥/点系统授权）时，才给大白话 1-2-3 步骤。 |
| **代码写完之后** | 丢下一句「已完成，请运行 `npm run dev`」就结束了。 | 帮你**自测跑通**，给 1 步打开方式；满意后还能帮做**双击一键启动器 / 打包分享给朋友 / 维护 `DREAM.md` 进度卡**，下次换任意 AI 都能无缝续做。 |

---

## 核心 5 步陪跑流程

```text
0. 接住灵感        → 哪怕只发几个字、一段语音碎碎念、一张截图或“像XX但更简单”，先听懂人话
1. 选择题定画面    → 最多 1–2 轮、每轮 1–3 个带「推荐项」的大白话选择题 → 10 秒蓝图确认
2. 技术全托管构建  → 默默选最稳最轻的方案（能单文件双击就绝不搭重型服务器）+ 好看默认 UI + 自带示例数据 + 静默自修报错
3. 边看边改循环    → 先给你看真东西 → 凭感觉提大白话意见 → 安全微调不破坏旧功能
4. 最后一公里交付  → 全流程自测 → 一键本地使用 / 发给朋友上线 / 写好 DREAM.md 下次无缝继续
```

---

## 跨平台安装指南（通用 Agent Skills 标准）

DreamHelper 严格遵循 [Agent Skills 开放标准 (`agentskills.io`)](https://agentskills.io/)，零平台专属字段，**一套 Skill 通用于 Codex、Claude Code、Antigravity、Cursor、Gemini CLI、OpenCode 等所有主流编码 Agent**。

### 方式一：使用 `npx skills` 从 GitHub 一键安装（最省事）

```bash
# 安装到当前项目
npx skills add congge114/dreamhelper

# 全局安装（所有项目都能用）
npx skills add congge114/dreamhelper -g
```

### 方式二：克隆仓库 + 本地一键自动安装脚本（免找隐藏文件夹）

运行下面命令，脚本会自动检测你电脑上的 Codex、Claude Code、Antigravity、Cursor、Gemini CLI 等并完成安装：

```bash
git clone https://github.com/congge114/dreamhelper.git
cd dreamhelper

# macOS / Linux
bash scripts/install.sh

# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

> 支持 `--dry-run`（先预览安装路径）、`--all`（装进所有主流工具目录）或 `--project <文件夹>`（仅装到指定项目）。

### 方式三：手动复制到对应 Agent 的 Skills 目录

将本仓库中的 **`skills/dreamhelper/`** 整个文件夹，复制到你使用的工具对应目录即可：

| AI 工具 | 项目级路径（仅当前项目生效） | 全局路径（所有项目生效） |
| :--- | :--- | :--- |
| **通用标准（多工具共享）** | `.agents/skills/dreamhelper/` | `~/.agents/skills/dreamhelper/` |
| **OpenAI Codex (Codex CLI)** | `.agents/skills/dreamhelper/` 或 `.codex/skills/dreamhelper/` | `~/.codex/skills/dreamhelper/` |
| **Claude Code** | `.claude/skills/dreamhelper/` | `~/.claude/skills/dreamhelper/` |
| **Antigravity** | `.agents/skills/dreamhelper/` | `~/.gemini/config/skills/dreamhelper/` |
| **Cursor** | `.cursor/skills/dreamhelper/` 或 `.agents/skills/dreamhelper/` | `~/.cursor/skills/dreamhelper/` |
| **Gemini CLI** | `.gemini/skills/dreamhelper/` | `~/.gemini/skills/dreamhelper/` |

> **小提示**：如果你的电脑上同时用 Codex、Claude Code 和 Antigravity，可以把实体放在 `~/.agents/skills/dreamhelper/`，再通过软链接共享给其他目录，改一次全平台生效。

---

## 怎么开始用？（不知道怎么开口就直接复制）

安装完成后，打开任意一个空文件夹或已有项目：
- **自动触发**：直接像和朋友聊天一样说你的想法就行（哪怕有语音错别字、说得很乱也没关系）。
- **显式唤醒**：在 Codex 中可输入 `$dreamhelper`，在 Claude Code / Antigravity / Cursor 中可输入 `/dreamhelper` 或直接提一句「用 dreamhelper」。

**开场白直接抄：**

- 「用 dreamhelper，我想做个记录每天开销的小东西，越简单越好，我说不太清楚你问我吧」
- 「帮我实现一个想法：我每天要整理几十份发票/截图好烦，想弄个顺手的工具」
- 「我想做一个像 XX 软件那样的小工具，但只要里面最核心的那个功能，别的都不要」
- 「我发你一张草图/截图，帮我做成真的能点能用的」
- 「之前让 AI 做了一半现在乱了跑不起来，用 dreamhelper 帮我看看现在啥情况、接着做完」

### 进阶：给家人/朋友配置「免唤醒专属文件夹」

如果你在帮完全不懂电脑指令的家人或朋友配环境，可以在他们的工作文件夹里新建一个 `AGENTS.md`（Claude Code 可同时放一份 `CLAUDE.md`），写入下面 3 行，以后他们打开文件夹**连 `dreamhelper` 都不用提**，第一句话就自动进入陪跑模式：

```markdown
# Workspace Rules
默认启用 `dreamhelper` skill 全流程陪跑：全程使用母语大白话与带推荐项的选择题沟通，技术选型与报错修复由你自动托管完成，每次改动前静默做好备份存档。
```

---

## 仓库结构

采用 **Progressive Disclosure（渐进式按需加载）** 架构：主文件 `SKILL.md` 精炼高信噪比，具体深度手册按阶段自动读取，不浪费上下文 Token。

```text
dreamhelper/
├── README.md                                  # 中文说明与安装指南
├── README.en.md                               # English README
├── LICENSE                                    # MIT License
├── scripts/
│   ├── install.sh                             # macOS / Linux 一键自动检测安装脚本
│   └── install.ps1                            # Windows PowerShell 一键安装脚本
└── skills/
    └── dreamhelper/                           # 可直接分发的纯标准 Skill 包
        ├── SKILL.md                           # 核心原则 + 5 阶段陪跑总控
        └── references/
            ├── questioning-playbook.md        # 碎碎念/同音错字解码、选择题模板、模糊反馈翻译表
            ├── tech-autopilot.md              # 轻量化选型、100%母语界面与审美防呆、弹窗安抚与静默自修
            ├── mvp-and-iteration.md           # MVP 切片、后悔药存档、烂尾项目急救、DREAM.md 记忆卡
            ├── delivery-checklist.md          # 自测清单、手机/微信分享方案、双击启动器与交付
            └── dialogue-examples.md           # 中英文完整端到端真实对话范例
```

---

## License

[MIT](./LICENSE) — 欢迎自由使用、修改和分享，让更多有想法的人不再被“不会表达”和“不懂代码”挡在门外。

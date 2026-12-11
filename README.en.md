# DreamHelper ✨

> **Have an idea you can't quite put into words? Let's build it anyway.**
> A universal Agent Skill that helps people who struggle with articulating requirements, writing prompts/PRDs, or navigating technical jargon turn rough, messy ideas into real, working software — end to end.

[中文文档](./README.md)

---

## Why DreamHelper?

Plenty of people have great ideas — a simple personal tracker, a medicine reminder for a parent, a tool to tame messy spreadsheets, or *"something like App X, just way simpler."*

Yet when they open Codex, Claude Code, Antigravity, or Cursor, three walls usually stop them cold:

1. **Blank-page paralysis**: Give a short, messy prompt and the agent either builds the wrong over-engineered monster or throws back an 8-question PM/engineering interrogation.
2. **Jargon overload**: Being asked *"React or Vue? SQLite or localStorage? Fix the port conflict and run `npm run dev`"* shuts down non-technical makers immediately.
3. **Vague-feedback dead end**: Looking at a draft and feeling *"something feels off"* or *"too cluttered"* leads normal agents to reply *"Please be more specific."*

**DreamHelper carries both the communication burden and the technical burden**, so you only make quick multiple-choice picks, react to something real on screen, and talk in plain everyday words.

---

## Before vs After

| Moment | Default Coding Agent | With DreamHelper |
| :--- | :--- | :--- |
| **You send a rough 1-liner**<br>*"I wanna make something simple to help me drink water and exercise daily"* | Fires back 7 abstract questions about auth, database schema, and frameworks — or scaffolds a 40-file boilerplate app. | Warmly echoes the core wish so you feel understood; asks **1–2 easy multiple-choice questions** with `(Recommended)` defaults (`1 1` or *"you pick"*); confirms a 10-second plain blueprint and ships a **clean, clickable v1 fast**. |
| **You give fuzzy feedback**<br>*"Hmm, something feels weird and messy"* | Replies: *"Could you clarify which layout elements or interactions you'd like changed?"* | **Never asks "be more specific."** Diagnoses the likely causes and offers quick picks (*"Closest to: 1. Too crowded 2. Colors feel harsh 3. Too many clicks to log an entry?"*). |
| **Something breaks while running** | Dumps a 50-line stack trace into chat. | **Silently debugs, installs missing packages, picks a free port, and re-tests** before showing anything. Escalates only when genuine human input (like an API key) is needed — with a 1-2-3 plain guide. |
| **Code is written** | Stops at *"Done! Run `npm run dev`."* | Self-verifies every core flow, gives a 1-step way to view it, and helps finish the last mile: **1-click local launcher, easy sharing/hosting, or a `DREAM.md` continuity card** so any agent can pick up next time. |

---

## The 5-Stage End-to-End Flow

```text
0. Catch the Spark      → Accepts 5 vague words, a rambling voice transcript, an analogy, or a sketch
1. Shape the Picture    → Max 1–2 tiny rounds of multiple-choice questions → 10-second plain blueprint
2. Silent Autopilot     → Picks the lightest reliable stack (often a single double-click HTML app) + polished UI + sample data + silent self-healing
3. Look & Tweak Loop    → Show a working v1 fast → translate casual reactions → safe incremental tweaks
4. Last-Mile Delivery   → Self-test → 1-click daily use / share online / plain DREAM.md handoff
```

---

## Universal Installation (Agent Skills Open Standard)

DreamHelper follows the open [Agent Skills specification (`agentskills.io`)](https://agentskills.io/) with zero vendor-locked extensions. **One skill package works across Codex, Claude Code, Antigravity, Cursor, Gemini CLI, OpenCode, and more.**

### Option 1: One-Command Install from GitHub via `npx skills` (Recommended)

```bash
# Install into the current project
npx skills add congge114/dreamhelper

# Install globally for all projects
npx skills add congge114/dreamhelper -g
```

### Option 2: Clone + One-Step Local Auto-Installer (No Hidden-Folder Hunting)

Run one command to auto-detect and install DreamHelper across your installed coding agents (Codex, Claude Code, Antigravity, Cursor, Gemini CLI, plus universal `~/.agents/skills`):

```bash
git clone https://github.com/congge114/dreamhelper.git
cd dreamhelper

# macOS / Linux
bash scripts/install.sh

# Windows (PowerShell)
powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1
```

> Supports `--dry-run`, `--all`, and `--project <folder>`.

### Option 3: Copy Directly Into Your Agent's Skills Directory

Copy the **`skills/dreamhelper/`** folder from this repository into the matching directory for your coding agent:

| Coding Agent | Project-Level Path | Global (User-Level) Path |
| :--- | :--- | :--- |
| **Universal Open Standard** | `.agents/skills/dreamhelper/` | `~/.agents/skills/dreamhelper/` |
| **OpenAI Codex (Codex CLI)** | `.agents/skills/dreamhelper/` or `.codex/skills/dreamhelper/` | `~/.codex/skills/dreamhelper/` |
| **Claude Code** | `.claude/skills/dreamhelper/` | `~/.claude/skills/dreamhelper/` |
| **Antigravity** | `.agents/skills/dreamhelper/` | `~/.gemini/config/skills/dreamhelper/` |
| **Cursor** | `.cursor/skills/dreamhelper/` or `.agents/skills/dreamhelper/` | `~/.cursor/skills/dreamhelper/` |
| **Gemini CLI** | `.gemini/skills/dreamhelper/` | `~/.gemini/skills/dreamhelper/` |

---

## Starter Prompts (Just Copy, Paste, and Talk Naturally)

Once installed, open any empty folder or existing project:
- **Auto-trigger**: Just describe your wish or daily frustration in plain words (typos and voice transcripts are totally fine).
- **Explicit shortcut**: Type `$dreamhelper` in Codex, `/dreamhelper` in Claude Code / Antigravity / Cursor, or simply say *"use dreamhelper"*.

- *"Use dreamhelper — I have a rough idea for tracking my daily spending, hard to explain, just ask me simple questions."*
- *"Help me build an idea: sorting 50 invoices/screenshots every week drives me crazy."*
- *"I want something like [App Name], except way simpler with only the main part."*
- *"Here's a quick sketch/screenshot — help me turn it into something real I can click."*
- *"Another AI half-built this folder and now it's messy. Use dreamhelper to tell me what's here and finish it with me."*

### Bonus: Set Up an "Always-On Folder" for Family or Friends

Setting up an AI workspace for a parent, student, or non-technical friend? Drop a 3-line `AGENTS.md` (and `CLAUDE.md` for Claude Code) into their folder so they never even have to remember the word `dreamhelper`:

```markdown
# Workspace Rules
Always activate the `dreamhelper` skill workflow by default: speak in plain everyday language with 1-3 multiple-choice questions, silently handle all technical choices, backups, and bug fixes, and ship a clickable version fast.
```

---

## Repository Structure

Built with **Progressive Disclosure** so `SKILL.md` stays crisp and lightweight while deeper playbooks load only when needed:

```text
dreamhelper/
├── README.md                                  # Chinese README & install guide
├── README.en.md                               # English README & install guide
├── LICENSE                                    # MIT License
├── scripts/
│   ├── install.sh                             # macOS / Linux 1-step auto-installer
│   └── install.ps1                            # Windows PowerShell 1-step auto-installer
└── skills/
    └── dreamhelper/                           # Portable Agent Skill package
        ├── SKILL.md                           # Core rules + 5-stage workflow
        └── references/
            ├── questioning-playbook.md        # Messy-input decoding, choice cards, vague feedback translator
            ├── tech-autopilot.md              # Lightest-stack defaults, 100% localized UI, popup calmness & self-healing
            ├── mvp-and-iteration.md           # Fast v1 slicing, undo checkpoints, broken-project rescue, DREAM.md
            ├── delivery-checklist.md          # Pre-delivery verification, mobile/LAN/web sharing, 1-click launchers
            └── dialogue-examples.md           # Full end-to-end Chinese & English playthroughs
```

---

## License

[MIT](./LICENSE) — free to use, adapt, and share so anyone with an idea can bring it to life.

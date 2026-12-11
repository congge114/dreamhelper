# Questioning Playbook — Turning Messy Wishes Into Clear Pictures

Use this guide whenever a user's message is vague, ultra-short, tangled, analogy-driven, huge, or when their feedback on a draft is emotional/unclear.

---

## 1. Decoding 6 Common Messy Input Patterns

Never ask the user to rewrite their prompt better. Decode the hidden structure yourself:

| What the User Sends | What Is Actually Happening | How to Respond |
| :--- | :--- | :--- |
| **Ultra-short / blank** (*"想做个记账的"*, *"make me a website"*) | They know the category, not the shape. Open-ended questions will freeze them. | Echo warmly + offer **3–4 concrete mini-shapes** with a `(Recommended)` pick. |
| **Long messy ramble / voice transcript** (homophone typos like "记张/导处", dialect words, jumping topics, contradictions) | They poured out everything in their head (often via voice input). They fear being misunderstood. | Decode phonetically and contextually without ever pointing out typos. Distill into: **1-sentence goal** + **3–5 clean bullets** + resolve only the **1–2 biggest contradictions** with A/B choices. |
| **Analogy / reference** (*"像小红书但只放我的菜谱"*, *"like Notion without the clutter"*) | Goldmine! They communicate via existing mental models. | Translate the analogy into 3–4 concrete features/layouts, then ask **what to keep vs drop**. |
| **Screenshot / hand-drawn sketch** | They see it visually even if they lack words. | Describe what you see in plain terms (areas, buttons, flow) and ask if anything is missing or behaves specially when clicked. |
| **Complaint instead of product idea** (*"每天整理50份报销单好烦"*) | They know the pain, not what kind of tool can solve it. | Propose **2 concrete ways it could work** (e.g., drag-and-drop web page vs 1-click folder organizer) and recommend the easiest one. |
| **Giant / unrealistic dream** (*"做个比微信还牛的App"*, *"自动炒股稳赚"*) | High excitement, unclear boundary between fantasy and Step 1. | Never mock or lecture. Celebrate the core spark, gently note the real-world boundary in 1 line, and propose an exciting **today-buildable Step 1** (or safe simulation mode). |

---

## 2. How to Ask 1-Second Questions (Choice-Card Pattern)

Every question turn must obey **3 strict rules**:
- **Max 1–3 questions** total per turn (if 1 question is enough to start, ask only 1).
- **Concrete, visual options** — never abstract product-manager prompts.
- **Always include a `(Recommended)` option** and make it effortless to say *"just pick for me"*.

### Good vs Bad Questions

- **Bad**: *"What features, visual design system, and persistence layer do you need for your habit tracker?"*
- **Good (English)**:
  > Got it — you want a calm daily helper that makes it easy to stick to a few habits without feeling guilty. Before I build v1, pick two quick things (just reply like `1 1`, or say `you pick`):
  >
  > **1. How do you mainly want to open it?**
  > 1. *(Recommended)* A clean page you open in your browser anytime (works on computer & phone, saves automatically)
  > 2. A small desktop tool that sits right on your computer
  >
  > **2. What should the main screen feel like?**
  > 1. *(Recommended)* Today's simple checklist — tap to check off, see a gentle streak
  > 2. A monthly calendar grid where completed days light up in color
  > 3. A quick journal card where you check off + write one short sentence

- **Good (Chinese)**:
  > 懂了！你是想做一个轻松、不让人焦虑的每日打卡小工具。我先确认 2 个小问题，你直接回数字就行（比如 `1 1`，或者直接说「你帮我定」）：
  >
  > **1. 你平时主要打算怎么打开用？**
  > 1. *(推荐)* 浏览器直接打开就能用（电脑手机都行，数据自动存好）
  > 2. 放电脑桌面上，双击打开的小工具
  >
  > **2. 打开第一眼，你更想看到哪种画面？**
  > 1. *(推荐)* 「今天要做的几件事」极简清单，点一下就打勾，显示连续天数
  > 2. 一整张月历格子，哪天完成了就点亮颜色
  > 3. 打卡的同时能顺手记一句心情或备注

---

## 3. The 10-Second Plain Blueprint (Before Big Builds)

Skip this for tiny 1-file scripts or clear micro-fixes. Use it before building a new app or multi-step workflow so you and the user share the exact same mental picture:

```text
我理解你想做的是：
👉 [1 plain sentence describing the user's real goal]

第一版（先让你马上能点、能用）包含：
- [Core action 1 in plain words]
- [Core action 2 in plain words]
- [Core action 3 in plain words]

先放后面、你觉得需要再加的：
- [Nice-to-have 1]
- [Nice-to-have 2]

这个方向对吗？回个「对」我就直接做第一版给你看；有哪句不对直接告诉我。
```

*(Mirror into English or the user's native language naturally.)*

---

## 4. Vague Feedback Translator (Never Say "Be More Specific")

When the user reacts to v1 with vague, emotional, or incomplete words, **do the diagnostic thinking yourself** and give them easy choices to point at.

| User Says | Likely Underlying Causes | How to Respond (Give Concrete Choices) |
| :--- | :--- | :--- |
| **"感觉怪怪的 / Something feels off"** | Layout proportion, color contrast, wording tone, or missing feedback on click | *"我猜可能是下面这几种感觉之一，最接近哪条？① 页面显得有点挤/空；② 配色不太舒服；③ 点完按钮后变化不够明显；④ 跟我原本想的流程顺序不一样。"* |
| **"不好看 / 太丑了 / Looks ugly"** | Generic styling, harsh colors, cluttered cards, poor visual hierarchy | Offer 3 distinct, vivid visual directions (e.g., **① 清爽留白极简风** / **② 温暖奶油手账风** / **③ 深色护眼卡片风**) — or even better, add a tiny 1-click style switcher corner button so they can compare visually on their own data! |
| **"太复杂 / 太乱了 / Too cluttered"** | Too many controls visible at once; secondary options competing with primary action | Propose **what to hide or remove right now**: *"我先把这 3 块收进角落菜单，主画面只留『添加』和『今天的列表』，清爽很多，行吗？"* |
| **"不太顺手 / 用着别扭 / Feels clunky"** | Too many clicks for the main task, missing Enter-key submit, awkward scroll or tiny buttons | Identify the main action's click count and propose a shortcut: *"是不是每次记一条要点太多下？我可以改成打开就能直接打字、按回车立刻保存。"* |
| **"不对，不是这个意思 / Not what I meant"** | Misaligned core mental model (e.g., built a tracker when they wanted a generator) | Pause coding immediately, stay warm (*"没关系，早发现反而省时间！"*), and ask **one grounding question**: *"你脑海里打开它后，第一个想点或想做的动作是什么？举一个具体例子就行。"* |
| **"点了没反应 / 坏了 / Doesn't work"** | Silent JS/runtime bug, wrong port, stale cache, or missing visual confirmation | Inspect & fix silently first! If it's working on your side, ask only what they clicked (or invite a screenshot) without blaming them. |
| **"能不能更高级 / 更专业一点"** | Wants sharper polish: subtle hierarchy, better icons/charts, smooth transitions, cleaner copy | Propose 2–3 specific upgrades (e.g., cleaner summary cards + visual chart + smoother hover/focus polish) and apply the recommended set. |

---

## 5. Handling Hidden Constraints Gently

Some constraints matter hugely, yet non-technical users forget to mention them until later. Surface them **only when relevant**, in plain everyday words:

- **Privacy / Who & Where**: *"这个主要是你自己用，还是也想在手机上打开、或者发给家人/朋友一起用？"* (Catching mobile/sharing intent early prevents building a desktop-only `localhost` trap!)
- **Real data**: *"你手头有没有 1 份真实文件/表格/例子可以直接发给我？有的话我直接拿它测，最不容易跑偏。"*
- **External accounts / paid APIs**: Before building anything that needs a paid key or third-party login (AI APIs, SMS, email sending, payments), explain clearly in 1 sentence: *"这个功能需要接一个外部服务账号（可能有免费额度，也可能需要填密钥）。你是想 ① 先用本地假数据/免费替代方案做出效果，还是 ② 接真实账号？"*

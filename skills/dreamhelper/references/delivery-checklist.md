# Last-Mile Delivery & Verification Checklist

Code sitting in a folder is not a finished dream. Close the last mile so the user can actually open, trust, keep, and share what they built — without needing a developer nearby.

---

## 1. Pre-Delivery Self-Verification (Run Silently Before Finishing)

Verify every applicable item yourself before declaring done:

- [ ] **Fresh-start test**: Runs cleanly from scratch without relying on leftover memory state or manual setup steps.
- [ ] **Core flow check**: Every visible button, form, filter, export, and primary user action actually works end-to-end.
- [ ] **Realistic & messy inputs**: Handles empty input, long text, Chinese/emoji/special characters, and rapid double-clicks gracefully.
- [ ] **Data persistence**: Refreshing the page or restarting the tool keeps the user's data intact (and backup/export works if included).
- [ ] **Empty & sample states**: Sample data can be cleared cleanly, and the empty state tells the user gently what to do next.
- [ ] **Window & screen sanity**: No broken overlaps or clipped buttons on smaller/narrow screens (44px+ tap targets if mobile/elder-focused).
- [ ] **100% localized UI copy**: Zero stray English labels (`Submit`, `Delete`, `Invalid`), raw timestamps, `NaN`, or `undefined` in a non-English user's product.
- [ ] **Zero silent errors**: Console/logs are clean; no leftover debug text or broken placeholder links.
- [ ] **Privacy & safety**: No hardcoded API keys, passwords, or private personal paths left in shareable files.

---

## 2. Offer 3 Plain Finishing Paths

When the user says *"好用了 / 满意了 / looks great!"*, ask how they want to wrap up (using 1-click choices):

### Path 1: Keep Using It Easily on This Computer
- **Single-file HTML app**: Tell them the exact file location and remind them they can bookmark it in their browser or drag it to Desktop/Favorites for 1-click access anytime.
- **Local app/script**: Create a friendly 1-click launcher tailored to their OS:
  - **macOS**: A `start.command` (chmod `+x`) that starts the app cleanly and opens the browser automatically.
  - **Windows**: A `start.bat` that starts the app cleanly and opens the browser automatically.
  - **Linux**: A `start.sh` (chmod `+x`).
- Add a tiny plain-language guide (`HOW_TO_USE.md` or `怎么用.md` matching their language) explaining in < 15 lines: how to open it, where their data is saved, and how to back it up.

### Path 2: Use on My Phone or Share With Family / Friends
Non-technical users are often confused why `http://localhost:...` won't open on their phone or in WeChat/WhatsApp. Explain the right path in 1 plain sentence and handle the setup yourself:
- **Test on your own phone right now (same home/office Wi-Fi)**: Bind the preview server to LAN (`0.0.0.0`) only when requested, give them the exact `http://192.168.x.x:...` link (or render a scannable QR code), and note it works while the computer is awake on the same Wi-Fi.
- **Zero-account direct file share** (for single-file HTML tools): They can send the `.html` file directly via computer chat/email — double-clicking opens it offline anywhere.
- **Permanent web link anyone can tap on mobile / WeChat** (for static web apps): Prepare the clean static build folder (`dist/` or `index.html`) yourself, then guide them step-by-step through the easiest free host (e.g., drag-and-drop folder on Netlify Drop / Cloudflare Pages, or GitHub Pages / Vercel).
- **Safety reminder before sharing**: Briefly remind them where data is stored (e.g., each person's own phone browser vs shared) and ensure zero personal API keys or private demo entries are bundled inside!

### Path 3: Save & Continue Another Day
- Update `DREAM.md` with what works right now, their visual/interaction preferences, and parked future ideas.
- Tell them simply: *"进度和你的偏好我都记在 `DREAM.md` 里了。下次不管用哪个 AI 工具打开这个文件夹，直接说『继续做我的项目』就能接着往下改，不用重新解释。"*

---

## 3. Warm Closing Handoff Format

End with a brief, empowering summary (4–6 lines max):
1. **What you now have** (1 warm sentence celebrating what they created).
2. **How to open / use it anytime** (1 clear step).
3. **Where your data lives** (1 reassuring sentence, e.g., saved locally in your browser + how to back up).
4. **How to keep evolving it** (remind them they can come back anytime and just say what they want tweaked).

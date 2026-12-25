# Antigravity Global Skills Master Bundle (12 GitHub Repos + Project Skills Council)
# حزمة المهارات العالمية الشاملة لـ Antigravity (12 مستودع GitHub + مجلس المهارات الاستشاري)

---

## 🇬🇧 English Quick-Start Guide

### What's Inside This Portable Archive (`skills for antigravity.zip`)?
All **12 requested GitHub skill repositories** + the **13th global orchestrator (`project-skills-council`)**, cleaned of `.git` history and binary bloat, validated under Antigravity's 24 KB `SKILL.md` limit, and ready for instant offline & online use on your **Local PC**:

1. **`agent-reach`** — `Panniantong/Agent-Reach` (Reddit, YouTube transcripts, X/Twitter, LinkedIn, GitHub, Xiaohongshu, Bilibili read-only extraction)
2. **`ui-ux-pro-max`** — `nextlevelbuilder/ui-ux-pro-max-skill` (Searchable offline Python engine + CSV databases: 80 UI styles, 194 palettes, 74 font pairings, 141 UX/WCAG rules, RTL support, 23 stacks + 6 sub-skills)
3. **`impeccable`** — `pbakaus/impeccable` (40+ frontend craft, anti-slop polish, UX critique, WCAG audit, typography, layout rhythm, motion & i18n playbooks)
4. **`marketing-skills`** — `coreyhaines31/marketingskills` (50+ specialist playbooks: Copywriting, CRO, AI-SEO / `llms.txt` / JSON-LD Schema, Positioning, Pricing & simulated `marketing-council`)
5. **`n8n-skills`** — `czlonkowski/n8n-skills` + Official `n8n-io/skills` (29 combined production n8n workflow, expression, JS/Python Code, AI Agent & error-handling skills)
6. **`n8n-mcp`** — `czlonkowski/n8n-mcp` (MCP tool router, 4,213-node offline validation workflow & live n8n instance CRUD guide)
7. **`anthropic-skills`** — `anthropics/skills` (19 official skills: `frontend-design`, `mcp-builder`, `skill-creator`, `webapp-testing`, `docx`, `pdf`, `pptx`, `xlsx`, `claude-api`, etc.)
8. **`openai-skills`** — `openai/skills` (44 curated & system skills: `security-best-practices`, `security-threat-model`, Figma design-to-code suite, Playwright, Vercel/Cloudflare/Netlify/Render deploy, `gh-fix-ci`, etc.)
9. **`openclaw-skills`** — `win4r/OpenClaw-Skill` + `openclaw/agent-skills` (51 OpenClaw multi-channel gateway manuals + 10 engineering skills like `autoreview`, `behavior-validator`, `handoff`)
10. **`mempalace`** — `MemPalace/mempalace` (Persistent long-term agent memory palace, `mempalace-recall`, shared-brain coordination + native Antigravity MCP & hooks)
11. **`agency-agents`** — `msitarzewski/agency-agents` (140+ specialist AI agency personas across 19 divisions: Engineering, Design, QA Reality Checker, Security, Strategy, Marketing, XR)
12. **`threejs-skills`** — `CloudAI-X/threejs-skills` (18 source-verified Three.js, React Three Fiber, GLSL Shaders, PBR Materials, Post-Processing, glTF Asset Pipeline & WebXR skills)
13. **`project-skills-council`** — Proactive global orchestrator that evaluates and activates the right skills above at the start of every new project!

---

### 1-Click Local PC Installation

#### On Windows (PowerShell)
1. Extract `skills for antigravity.zip` anywhere on your PC.
2. Open **PowerShell** in the extracted folder and run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install-windows.ps1 -EnableAlwaysOnRule
   ```
   *(Installs all 13 skills globally into `%USERPROFILE%\.gemini\config\skills\` and `%USERPROFILE%\.gemini\antigravity\skills\`, and adds an always-on global council rule to `%USERPROFILE%\.gemini\config\GEMINI.md`. Omit `-EnableAlwaysOnRule` if you only want on-demand skill discovery.)*
   - To also install into a specific project repo's `.agents\skills\` folder:
     ```powershell
     powershell -ExecutionPolicy Bypass -File .\install-windows.ps1 -WorkspacePath "C:\path\to\your\project"
     ```

#### On macOS / Linux (Terminal)
1. Extract `skills for antigravity.zip` and run:
   ```bash
   unzip "skills for antigravity.zip" -d antigravity-skills && cd antigravity-skills
   ./install-mac-linux.sh --enable-rule
   ```
   *(Installs all 13 skills into `~/.gemini/config/skills/` and `~/.gemini/antigravity/skills/`.)*
   - Optional project-level copy: `./install-mac-linux.sh --workspace /path/to/your/project`

---

### Optional Runtime & MCP Prerequisites (Only for Live External Tools)

10 of the 13 skills work **100% offline immediately** with zero external servers (`ui-ux-pro-max` only uses standard Python 3 for `scripts/search.py`). For the 3 skills that optionally connect to live MCP servers or CLIs:

1. **`n8n-mcp`** (Node.js 20+):
   - Merge `mcp_config.example.json` into `~/.gemini/config/mcp_config.json` (or `%USERPROFILE%\.gemini\config\mcp_config.json`).
   - Works **offline without API keys** for searching 4,213 n8n nodes and running `validate_workflow`!
   - Add `N8N_API_URL` and `N8N_API_KEY` (and optional `N8N_MCP_ACCESS_TOKEN` on n8n 2.2+) to create/edit/test live n8n workflows.
2. **`mempalace`** (Python 3.10+):
   - Install CLI: `uv tool install mempalace` (or `pip install mempalace`), then initialize once with `mempalace init`.
   - Enable the `"mempalace"` block in `~/.gemini/config/mcp_config.json` (`"command": "mempalace-mcp"`).
3. **`agent-reach`**:
   - **Important Security Note**: Do **NOT** run `pip install agent-reach` (the PyPI package with that name is an unrelated project!).
   - Either connect to the official hosted MCP at `https://agent-reach.ai`, OR install the official CLI from GitHub Releases:
     ```bash
     uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip
     agent-reach setup
     ```

---

## 🇪🇬 دليل التشغيل السريع باللغة العربية (Arabic Quick-Start)

### ماذا تحتوي هذه الحزمة (`skills for antigravity.zip`)؟
تضم هذه الحزمة المحمولة **جميع مستودعات المهارات الـ 12 المطلوبة من GitHub** بالإضافة إلى المهارة رقم 13 **`project-skills-council` (مجلس المهارات الاستشاري)**، منظّفة بالكامل من ملفات `.git` والملفات الثنائية الثقيلة، ومُجهزة للعمل فوراً على جهازك الشخصي (**Windows / macOS / Linux**) داخل **Google Antigravity** في كل مشاريعك القادمة تلقائياً!

### خطوات التثبيت بضغطة واحدة على جهازك المحلي (Local PC)

#### ١. على نظام ويندوز (Windows PowerShell)
١. قم بفك ضغط ملف `skills for antigravity.zip` في أي مجلد على جهازك.
٢. افتح نافذة **PowerShell** داخل المجلد وشغّل الأمر التالي:
```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1 -EnableAlwaysOnRule
```
- سيقوم السكربت بنسخ جميع المهارات الـ 13 تلقائياً إلى المسار العالمي الرسمي لـ Antigravity:
  - `%USERPROFILE%\.gemini\config\skills\`
  - `%USERPROFILE%\.gemini\antigravity\skills\`
- كما يضيف خيار `-EnableAlwaysOnRule` قاعدة عامة في `%USERPROFILE%\.gemini\config\GEMINI.md` تجعل المساعد يستشير مجلس المهارات تلقائياً مع بداية أي مشروع جديد!
- إذا أردت نسخ المهارات أيضاً داخل مشروع معين (`.agents\skills\`):
```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1 -WorkspacePath "C:\path\to\project"
```

#### ٢. على نظام ماك أو لينكس (macOS / Linux)
```bash
unzip "skills for antigravity.zip" -d antigravity-skills && cd antigravity-skills
./install-mac-linux.sh --enable-rule
```

### كيفية الاستخدام في أي مشروع جديد
- افتح محادثة جديدة في **Antigravity**؛ ستظهر جميع المهارات الـ 13 تلقائياً في النظام العالمي!
- يمكنك استدعاء المنسّق العام بكتابة `/project-skills-council` في بداية أي مشروع، أو استدعاء أي مهارة مباشرة مثل `/ui-ux-pro-max` أو `/impeccable` أو `/marketing-skills` أو `/n8n-skills` أو `/threejs-skills` أو `/agency-agents`، كما سيقوم Antigravity بتفعيل المهارات المناسبة تلقائياً حسب وصف مهمتك.
- **ملاحظة لإعدادات MCP الاختيارية (`n8n-mcp` و `mempalace` و `agent-reach`)**:
  - راجع ملف `mcp_config.example.json` المرفق لدمجه في `~/.gemini/config/mcp_config.json`.
  - بالنسبة لأداة **`agent-reach`**: لا تقم بتثبيتها عبر `pip install agent-reach` من PyPI (لأنها حزمة مختلفة تماماً)، بل استخدم الإصدار الرسمي عبر `uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip` أو الخدمة السحابية الرسمية `https://agent-reach.ai`.
  - راجع ملف `ALL_SKILLS_MASTER.md` للفهرس الكامل لجميع المهارات الـ 13 وروابطها الأصلية.

# Antigravity Global Skills Master Bundle (16 Specialist Router Skills + Project Skills Council = 17 Skills)
# حزمة المهارات العالمية الشاملة لـ Antigravity (16 مهارة متخصصة + مجلس المهارات الاستشاري = 17 مهارة)

---

## 🇬🇧 English Quick-Start Guide

### What's Inside This Bundle (17 Global Skills)?
All **16 specialist domain/repository router skills** + the **17th global orchestrator (`project-skills-council`)**, cleaned of `.git` history and heavy binaries, with upstream `LICENSE` files preserved, validated under Antigravity's 24 KB `SKILL.md` limit, and ready for instant use on **Windows / macOS / Linux**:

1. **`agent-reach`** — `Panniantong/Agent-Reach` (Reddit, YouTube transcripts, X/Twitter, LinkedIn, GitHub, Xiaohongshu, Bilibili read-only extraction)
2. **`ui-ux-pro-max`** — `nextlevelbuilder/ui-ux-pro-max-skill` (Searchable offline Python engine + CSV databases: 80 UI styles, 194 palettes, 74 font pairings, 141 UX/WCAG rules, RTL support, 23 stacks + 6 sub-skills)
3. **`impeccable`** — `pbakaus/impeccable` (40+ frontend craft, anti-slop polish, UX critique, WCAG audit, typography, layout rhythm, motion & i18n playbooks)
4. **`marketing-skills`** — `coreyhaines31/marketingskills` (53 specialist playbooks: Copywriting, CRO, AI-SEO / `llms.txt` / JSON-LD Schema, Positioning, Pricing & simulated `marketing-council`)
5. **`n8n-skills`** — `czlonkowski/n8n-skills` + Official `n8n-io/skills` (30 combined production n8n workflow, expression, JS/Python Code, AI Agent & error-handling skills)
6. **`n8n-mcp`** — `czlonkowski/n8n-mcp` (MCP tool router, 4,213-node offline validation workflow & live n8n instance CRUD guide)
7. **`anthropic-skills`** — `anthropics/skills` (19 official skills: `frontend-design`, `mcp-builder`, `skill-creator`, `webapp-testing`, `docx`, `pdf`, `pptx`, `xlsx`, `claude-api`, etc.)
8. **`openai-skills`** — `openai/skills` (44 curated & system skills: `security-best-practices`, `security-threat-model`, Figma design-to-code suite, Playwright, Vercel/Cloudflare/Netlify/Render deploy, `gh-fix-ci`, etc.)
9. **`openclaw-skills`** — `win4r/OpenClaw-Skill` + `openclaw/agent-skills` (51 OpenClaw multi-channel gateway manuals + 10 engineering skills like `autoreview`, `behavior-validator`, `handoff`)
10. **`mempalace`** — `MemPalace/mempalace` (Persistent long-term agent memory palace, `mempalace-recall`, shared-brain coordination + native Antigravity MCP & hooks)
11. **`agency-agents`** — `msitarzewski/agency-agents` (272 specialist AI agency personas across 19 divisions: Engineering, Design, QA Reality Checker, Security, Strategy, Marketing, XR)
12. **`threejs-skills`** — `CloudAI-X/threejs-skills` (18 source-verified Three.js, React Three Fiber, GLSL Shaders, PBR Materials, Post-Processing, glTF Asset Pipeline & WebXR skills)
13. **`mobile`** — **111 sub-skills** covering Android (`android/skills`, 46), Flutter (`flutter/skills`, 10), Dart (`dart-lang/skills`, 15), Expo (`expo/skills`, 25), React Native (`callstackincubator/agent-skills`, 12), SwiftUI (`twostraws/SwiftUI-Agent-Skill`, 1), App Store Preflight (`truongduy2611/app-store-preflight-skills`, 1), plus Fastlane release automation & Windows cloud iOS build guide (`Expo EAS`, Codemagic, GitHub Actions macOS runners)
14. **`web-saas`** — **62 sub-skills** covering React/Next.js/Vercel (`vercel-labs/agent-skills`, 8; `deploy-to-vercel` deduplicated to `openai-skills`), Supabase (`supabase/agent-skills`, 2), Firebase (`firebase/agent-skills`, 15), Cloudflare (`cloudflare/skills`, 25), Stripe (`stripe/ai`, 11), plus an official-docs **Egypt Payments (`Paymob` & `FawryPay`)** sub-skill (`better-auth/skills` linked externally due to missing upstream license)
15. **`video`** — **38 sub-skills** covering HyperFrames (`heygen-com/hyperframes`, 10), Agents Video Editing Skills (`iamaanahmad/agents-video-editing-skills`, 26, incl. MIT Remotion/FFmpeg/Motion Canvas/Manim), **Egyptian Arabic Voiceover** (`edge-tts` with `ar-EG-SalmaNeural` & `ar-EG-ShakirNeural` + unofficial disclaimer & Azure/OpenAI/ElevenLabs fallbacks), and **Arabic RTL Synced Captions** (`remotion-dev/skills` linked externally due to missing upstream license)
16. **`engineering-quality`** — **118 sub-skills** covering Addy Osmani's engineering workflow (`addyosmani/agent-skills`, 26) and Trail of Bits security/static-analysis/fuzzing suite (`trailofbits/skills`, 92; CC-BY-SA-4.0), plus external plugin documentation for `obra/superpowers` (`agy plugin install https://github.com/obra/superpowers`)
17. **`project-skills-council`** — Proactive global orchestrator that evaluates and activates the right skills above at the start of every new project!

---

### 1-Click Local PC Installation

> **Safe Install by Default**: Both installers copy into `~/.gemini/config/skills/` by default and **automatically back up any existing skill folder** to `<target-parent>/skills-backups/<timestamp>/<skill-name>` before replacing it. Legacy `~/.gemini/antigravity/skills/` mirroring is now opt-in.

#### On Windows (PowerShell)
1. Clone or extract this repository anywhere on your PC.
2. Open **PowerShell** in the folder and run:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\install-windows.ps1 -EnableAlwaysOnRule
   ```
   - Installs all **17 skills** into `%USERPROFILE%\.gemini\config\skills\` (backing up existing skill folders first) and adds an always-on council policy to `%USERPROFILE%\.gemini\config\GEMINI.md` (omit `-EnableAlwaysOnRule` for on-demand discovery only).
   - Optional legacy mirror (`%USERPROFILE%\.gemini\antigravity\skills\`): add `-IncludeLegacy`.
   - Optional project-level copy (`<project>\.agents\skills\`): add `-WorkspacePath "C:\path\to\your\project"`.

#### On macOS / Linux (Terminal)
```bash
./install-mac-linux.sh --enable-rule
```
- Installs all **17 skills** into `~/.gemini/config/skills/` (backing up existing skill folders first).
- Optional legacy mirror (`~/.gemini/antigravity/skills/`): add `--include-legacy`.
- Optional project-level copy (`<project>/.agents/skills/`): add `--workspace /path/to/your/project`.

---

### Optional Runtime & MCP Prerequisites (`mcp_config.example.json` — 11 Servers)

Most skills work **100% offline immediately** with zero external servers (`ui-ux-pro-max` uses standard Python 3 only). Merge only the MCP servers you need from `mcp_config.example.json` into `~/.gemini/config/mcp_config.json` (or `%USERPROFILE%\.gemini\config\mcp_config.json`) and replace all `REPLACE_WITH_...` placeholders:

1. **`n8n-mcp`** (Node.js 20+): `npx -y n8n-mcp` — works offline for 4,213 n8n nodes & validation; add `N8N_API_URL` and `N8N_API_KEY` for live CRUD.
2. **`mempalace`** (Python 3.10+): `uv tool install mempalace` then `mempalace init`; uses `mempalace-mcp`.
3. **`context7`**: `npx -y @upstash/context7-mcp --api-key REPLACE_WITH_YOUR_CONTEXT7_API_KEY` (up-to-date library docs; API key optional).
4. **`playwright`**: `npx -y @playwright/mcp@latest` (Node.js 20+; browser automation).
5. **`chrome-devtools`**: `npx -y chrome-devtools-mcp@latest` (Chrome stable + Node LTS; DevTools inspection & performance).
6. **`mobile-mcp`**: `npx -y @mobilenext/mobile-mcp@latest` (Android Platform Tools / Xcode CLI tools; mobile device automation).
7. **`maestro`**: `maestro mcp` (**prerequisite**: Java 17+ & Maestro CLI via `curl -fsSL "https://get.maestro.mobile.dev" | bash`).
8. **`github`**: Streamable HTTP `https://api.githubcopilot.com/mcp/` with `Authorization: Bearer REPLACE_WITH_YOUR_GITHUB_PAT` (or omit `headers` for OAuth).
9. **`supabase`**: Streamable HTTP `https://mcp.supabase.com/mcp?project_ref=REPLACE_WITH_YOUR_SUPABASE_PROJECT_REF&read_only=true` (**read-only by default**; OAuth 2.1 browser login).
10. **`sentry`**: Streamable HTTP `https://mcp.sentry.dev/mcp` (OAuth 2.1 browser login).
11. **`xcodebuildmcp`**: `npx -y mobilebuildmcp@latest mcp` (**macOS 14.5+ & Xcode 16+ ONLY** — upstream `getsentry/XcodeBuildMCP` was renamed to `MobileBuildMCP` / npm `mobilebuildmcp`; remove this entry on Windows/Linux).

#### Optional External CLI / Plugin Notes
- **`agent-reach`**: Do **NOT** run `pip install agent-reach` (unrelated PyPI package!). Use hosted MCP `https://agent-reach.ai` or `uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip`.
- **`obra/superpowers`** (not bundled; install via Antigravity plugin CLI): `agy plugin install https://github.com/obra/superpowers`.

---

## 🇪🇬 دليل التشغيل السريع باللغة العربية (Arabic Quick-Start)

### ماذا تحتوي هذه الحزمة (17 مهارة عالمية)؟
تضم الحزمة **16 مهارة متخصصة (Router Skills)** تغطي التصميم والتسويق والأتمتة وتطبيقات الموبايل والويب والـ SaaS والفيديو العربي وجودة وهندسة البرمجيات، بالإضافة إلى المهارة رقم 17 **`project-skills-council` (مجلس المهارات الاستشاري)**، منظّفة من `.git` والملفات الثقيلة ومع ملفات `LICENSE` الأصلية، ومجهزة للعمل فوراً على **Windows / macOS / Linux**:

- **المهارات الـ 12 الأساسية**: `agent-reach`، `ui-ux-pro-max`، `impeccable`، `marketing-skills`، `n8n-skills`، `n8n-mcp`، `anthropic-skills`، `openai-skills`، `openclaw-skills`، `mempalace`، `agency-agents`، `threejs-skills`.
- **المهارات الـ 4 الجديدة**:
  - **`mobile`** (111 مهارة فرعية): Android و Flutter و Dart و Expo و React Native و SwiftUI وفحص App Store، مع دليل النشر بـ `fastlane` وخيارات بناء iOS السحابية لمستخدمي Windows (مثل Expo EAS Build).
  - **`web-saas`** (62 مهارة فرعية): Vercel/React و Supabase و Firebase و Cloudflare و Stripe، مع مهارة مخصصة لمدفوعات مصر (**Paymob** و **FawryPay**) من وثائقهما الرسمية (وربط `better-auth/skills` خارجياً لعدم وجود ترخيص).
  - **`video`** (38 مهارة فرعية): HyperFrames و Agents Video Editing Skills (بما يشمل Remotion و FFmpeg) + دليل التعليق الصوتي عبر `edge-tts` بأصوات المصرية `ar-EG-SalmaNeural` و `ar-EG-ShakirNeural` (مع التنبيه أنه غير رسمي والبدائل الرسمية) + دليل الترجمة العربية RTL المتزامنة (وربط `remotion-dev/skills` خارجياً لعدم وجود ترخيص).
  - **`engineering-quality`** (118 مهارة فرعية): Addy Osmani (TDD/المراجعة/الأداء) و Trail of Bits (الأمان والتحليل الساكن والـ Fuzzing) + توثيق تثبيت `obra/superpowers` عبر `agy plugin install https://github.com/obra/superpowers`.
- **المنسّق العام**: **`project-skills-council`** يختار ويفعّل المهارات المناسبة من الـ 16 تلقائياً في بداية كل مشروع.

### خطوات التثبيت الآمن بضغطة واحدة

> **حماية تلقائية**: يثبّت السكربت المهارات افتراضياً في `~/.gemini/config/skills/` فقط، ويأخذ **نسخة احتياطية تلقائية** لأي مجلد مهارة موجود مسبقاً داخل `skills-backups/<timestamp>/` قبل استبداله. المسار القديم `~/.gemini/antigravity/skills/` أصبح اختيارياً.

#### ١. على نظام ويندوز (Windows PowerShell)
```powershell
powershell -ExecutionPolicy Bypass -File .\install-windows.ps1 -EnableAlwaysOnRule
```
- لإضافة النسخ إلى المسار القديم أيضاً: أضف `-IncludeLegacy`.
- لإضافة النسخ داخل مشروع معين (`.agents\skills\`): أضف `-WorkspacePath "C:\path\to\project"`.

#### ٢. على نظام ماك أو لينكس (macOS / Linux)
```bash
./install-mac-linux.sh --enable-rule
```
- لإضافة النسخ إلى المسار القديم أيضاً: أضف `--include-legacy`.
- لإضافة النسخ داخل مشروع معين: أضف `--workspace /path/to/project`.

### كيفية الاستخدام وإعدادات MCP
- افتح محادثة جديدة في **Google Antigravity** واكتب `/project-skills-council` أو أي مهارة مباشرة مثل `/mobile` أو `/web-saas` أو `/video` أو `/engineering-quality`.
- لربط سيرفرات MCP الـ 11 الاختيارية (`n8n-mcp`، `mempalace`، `context7`، `playwright`، `chrome-devtools`، `mobile-mcp`، `maestro`، `github`، `supabase` بوضع القراءة فقط افتراضياً، `sentry`، و `xcodebuildmcp` لـ macOS فقط)، انسخ ما تحتاجه من ملف `mcp_config.example.json` إلى `~/.gemini/config/mcp_config.json` واستبدل قيم `REPLACE_WITH_...`.
- راجع ملف `ALL_SKILLS_MASTER.md` للفهرس الكامل لجميع المهارات الـ 17 والتراخيص والروابط الأصلية.

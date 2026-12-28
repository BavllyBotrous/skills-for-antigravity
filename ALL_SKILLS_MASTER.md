# ALL SKILLS MASTER REFERENCE — Global Antigravity Toolkit (17 Skills)

This portable master bundle contains **16 specialist domain/repository router skills** cleanly packaged for **Google Antigravity** (plus Claude Code / Cursor / Codex compatible `SKILL.md` format), together with the **17th global orchestrator skill (`project-skills-council`)** so every project you start automatically consults the right specialist capabilities.

## Complete Installed Skills Matrix

| # | Skill Name (`/<name>`) | Upstream GitHub Repository | License | Packaged Contents (`skills/<name>/`) | Runtime / MCP Prerequisites |
|---|---|---|---|---|---|
| 1 | `agent-reach` | https://github.com/Panniantong/Agent-Reach | MIT (`LICENSE`) | Authentic `SKILL_en.md` + `SKILL_zh.md`, channel table, `capabilities.md`, `sessions.md`, `maintenance.md`, `install.md`, `troubleshooting.md` | Optional: Hosted MCP at `https://agent-reach.ai` OR local CLI via `uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip` (never `pip install agent-reach` from PyPI) |
| 2 | `ui-ux-pro-max` | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | MIT (`LICENSE`) | Authentic `SKILL.md` + offline `scripts/search.py` + full CSV design intelligence DB (`data/*.csv`: 80 styles, 194 palettes, 74 font pairings, 141 UX rules, RTL support, 23 stacks) + `quick-reference.md`, `pro-rules.md` + 6 sibling sub-skills | Python 3.x stdlib only (zero pip dependencies; works 100% offline) |
| 3 | `impeccable` | https://github.com/pbakaus/impeccable | Apache-2.0 (`LICENSE`) | Authentic `SKILL.md` + all 40+ playbooks under `reference/` (`craft-floor.md`, `critique.md`, `audit.md`, `polish.md`, `typeset.md`, `colorize.md`, `layout.md`, `animate.md`, `harden.md`, `clarify.md`, `distill.md`, etc.) + `scripts/` | Playbooks work offline; optional `npx impeccable` CLI uses Node.js 20+ |
| 4 | `marketing-skills` | https://github.com/coreyhaines31/marketingskills | MIT (`LICENSE`) | Master router `SKILL.md` + 53 upstream marketing sub-skills & advisor dossiers under `references/<skill>/SKILL.md` | None (100% pure Markdown; works offline) |
| 5 | `n8n-skills` | https://github.com/czlonkowski/n8n-skills + https://github.com/n8n-io/skills | MIT + Apache-2.0 (`LICENSE-czlonkowski-n8n-skills`, `LICENSE-n8n-io-skills`) | Unified router `SKILL.md` + 15 `czlonkowski/n8n-skills` playbooks + 15 official `n8n-io/skills` playbooks under `references/` | None for workflow authoring/review; pairs with `n8n-mcp` for live validation & deployment |
| 6 | `n8n-mcp` | https://github.com/czlonkowski/n8n-mcp | MIT (`LICENSE`) | Antigravity `mcp_config.json` wiring + authentic `using-n8n-mcp-skills` router + `n8n-mcp-tools-expert` & 15 bundled `data/skills/*` references + `OFFICIAL_MCP_SETUP.md` | Node.js 20+ (`npx -y n8n-mcp`) for local stdio MCP (offline node search & validation; set `N8N_API_URL` + `N8N_API_KEY` for live CRUD) |
| 7 | `anthropic-skills` | https://github.com/anthropics/skills | Per-skill `LICENSE.txt` + `THIRD_PARTY_NOTICES.md` | Master router `SKILL.md` + 19 official Anthropic skills & helper scripts (`frontend-design`, `mcp-builder`, `webapp-testing`, `docx`, `pdf`, `pptx`, `xlsx`, `skill-creator`, `claude-api`, etc.) | Markdown guides work offline; document/testing scripts optionally use Python or Playwright |
| 8 | `openai-skills` | https://github.com/openai/skills | Per-skill `LICENSE.txt` | Master router `SKILL.md` + 39 curated skills (`references/curated/*`) + 5 system skills (`references/system/*`) | Core playbooks work offline; external integrations (Figma, Vercel, Cloudflare, Sentry, etc.) require respective CLI/API credentials |
| 9 | `openclaw-skills` | https://github.com/win4r/OpenClaw-Skill + https://github.com/openclaw/agent-skills | MIT (`LICENSE-openclaw-agent-skills`); `win4r/OpenClaw-Skill` has no upstream LICENSE file | Unified `SKILL.md` + 51 `win4r/OpenClaw-Skill` gateway manuals (`references/gateway/*`) + 10 `openclaw/agent-skills` playbooks (`autoreview`, `behavior-validator`, `handoff`, etc.) | Engineering skills work offline; Gateway ops require local `openclaw` CLI if self-hosting |
| 10 | `mempalace` | https://github.com/MemPalace/mempalace | MIT (`LICENSE`) | Authentic `mempalace` + `mempalace-recall` + `mempalace-task` + `mempalace-logstream` skills + official Antigravity `mcp_config.json`, `hooks.json`, and `scripts/antigravity-hooks/` | Python 3.10+ & `uv tool install mempalace` + `mempalace-mcp` in `~/.gemini/config/mcp_config.json` |
| 11 | `agency-agents` | https://github.com/msitarzewski/agency-agents | MIT (`LICENSE`) | Master division router `SKILL.md` + 272 specialist agent playbooks across 19 divisions under `references/<division>/*.md` + `examples/` | None (100% pure Markdown; works offline) |
| 12 | `threejs-skills` | https://github.com/CloudAI-X/threejs-skills | MIT (`LICENSE`) | Master router `SKILL.md` + 18 verified Three.js domain skills under `references/threejs-*/SKILL.md` | None for guidance/code generation; projects use `three` / `@react-three/fiber` via npm |
| 13 | `mobile` | `android/skills`, `flutter/skills`, `dart-lang/skills`, `expo/skills`, `callstackincubator/agent-skills`, `twostraws/SwiftUI-Agent-Skill`, `truongduy2611/app-store-preflight-skills` + `fastlane/fastlane` (guide only) | Apache-2.0, BSD-3-Clause, MIT (per-source `LICENSE` in `references/*/LICENSE`) | Master router `SKILL.md` + **111 sub-skills**: Android (46), Flutter (10), Dart (15), Expo (25), Callstack React Native (12), SwiftUI Pro (1), App Store Preflight (1), plus `release-and-ios-cloud` (Fastlane release automation & Windows cloud iOS builds via Expo EAS / Codemagic / GitHub Actions) | Playbooks work offline; optional MCPs: `mobile-mcp`, `maestro`, `xcodebuildmcp` (macOS only) |
| 14 | `web-saas` | `vercel-labs/agent-skills`, `supabase/agent-skills`, `firebase/agent-skills`, `cloudflare/skills`, `stripe/ai` + Egypt Payments (`Paymob` & `FawryPay`); links `better-auth/skills` externally | MIT, Apache-2.0 (per-source `LICENSE` in `references/*/LICENSE`; `better-auth/skills` skipped/linked due to no license) | Master router `SKILL.md` + **62 sub-skills**: Vercel Labs (8; `deploy-to-vercel` deduplicated to `openai-skills`), Supabase (2), Firebase (15), Cloudflare (25), Stripe (11), plus new `egypt-payments` sub-skill from verified Paymob & FawryPay official docs | Playbooks work offline; optional MCPs: `context7`, `playwright`, `chrome-devtools`, `supabase` (read-only default), `sentry`, `github` |
| 15 | `video` | `heygen-com/hyperframes`, `iamaanahmad/agents-video-editing-skills` + `rany2/edge-tts` (guide only); links `remotion-dev/skills` externally | Apache-2.0, MIT (per-source `LICENSE` in `references/*/LICENSE`; `remotion-dev/skills` skipped/linked due to no license) | Master router `SKILL.md` + **38 sub-skills**: HyperFrames (10), Agents Video Editing Skills (26, incl. MIT Remotion/FFmpeg/Motion Canvas/Manim), `edge-tts-voiceover` (Egyptian Arabic `ar-EG-SalmaNeural` & `ar-EG-ShakirNeural`, unofficial warning & production fallbacks), and `arabic-rtl-captions` (synced RTL bidi & Arabic font shaping) | Playbooks work offline; rendering/TTS optionally use FFmpeg, Node.js (Remotion/HyperFrames), or `edge-tts` / Azure AI Speech |
| 16 | `engineering-quality` | `addyosmani/agent-skills`, `trailofbits/skills`; links `obra/superpowers` externally (`agy plugin install`) | MIT (`addyosmani`), CC-BY-SA-4.0 (`trailofbits`) in `references/*/LICENSE` | Master router `SKILL.md` + **118 sub-skills**: Addy Osmani engineering workflows (26) + Trail of Bits security, static analysis, fuzzing, differential review & smart-contract auditing (92 across 41 plugins). `obra/superpowers` NOT copied (documented via `agy plugin install https://github.com/obra/superpowers`) | Playbooks work offline; optional tools: Semgrep, CodeQL, GitHub MCP, Sentry MCP |
| 17 | `project-skills-council` | Custom Global Orchestrator (synthesizing all 16 specialist skills) | Bundle custom | Proactive 16-seat capability matrix, project-archetype routing protocol, progressive-disclosure rules, and cross-council quality gates | None (orchestrates all 16 installed global skills automatically) |

---

## How Every New Project Should Consult These Skills

1. **Global Discovery (Automatic)**:
   Once installed into `~/.gemini/config/skills/` (macOS/Linux) or `%USERPROFILE%\.gemini\config\skills\` (Windows), Antigravity discovers all **17 skills** globally across every workspace on your PC.
2. **Start Any New Project with `/project-skills-council` (or Automatic Semantic Activation)**:
   - Type `/project-skills-council` at project kickoff — or simply describe your task naturally (Antigravity reads every skill's frontmatter `description` and activates matching skills automatically).
   - You can also invoke any specialist directly as a slash command:
     - `/mobile` -> Android, iOS/SwiftUI, Flutter, Dart, React Native, Expo, App Store Preflight, Fastlane & Windows cloud iOS builds
     - `/web-saas` -> React/Next.js/Vercel, Supabase, Firebase, Cloudflare Workers/Agents, Stripe & Egypt Payments (Paymob + FawryPay)
     - `/video` -> HyperFrames, Remotion/FFmpeg, Egyptian Arabic voiceover (`edge-tts` + fallbacks) & synced Arabic RTL captions
     - `/engineering-quality` -> Spec/TDD engineering, code review, debugging, Semgrep/CodeQL static analysis, fuzzing & security hardening
     - `/ui-ux-pro-max` + `/impeccable` + `/marketing-skills` -> Full UI/UX, Design System, WCAG AA, RTL, CRO, Copywriting & Technical SEO/AEO
     - `/n8n-skills` + `/n8n-mcp` -> Production n8n workflow architecture, expressions, Code nodes & MCP validation/deployment
     - `/threejs-skills` -> Verified Three.js, React Three Fiber, GLSL Shaders, glTF pipelines & 60fps WebGL/WebXR
     - `/anthropic-skills` + `/openai-skills` -> MCP server engineering, Word/PDF/PPTX/XLSX generation, Figma-to-code, Playwright testing, Security & Threat Modeling, Cloud deploys
     - `/agent-reach` -> Read-only deep content extraction across Reddit, YouTube transcripts, X/Twitter, LinkedIn, GitHub & more
     - `/openclaw-skills` -> Self-hosted multi-channel AI agent gateway ops + `autoreview`, `behavior-validator`, `handoff`
     - `/mempalace` -> Long-term memory palace & search-before-answer recall across sessions
     - `/agency-agents` -> 19 specialist divisions of deliverable-focused expert AI personas
3. **Offline Design Intelligence Search (`ui-ux-pro-max`)**:
   Run offline queries anytime with Python 3 (zero dependencies):
   ```bash
   python3 ~/.gemini/config/skills/ui-ux-pro-max/scripts/search.py "SaaS software agency dark teal" --design-system --rtl
   ```

## Optional Global Rule Snippet (`~/.gemini/config/GEMINI.md`)

If you want Antigravity to **unconditionally** run the Project Skills Council on Turn 1 of every new project without even typing `/project-skills-council`, append this block to `~/.gemini/config/GEMINI.md` (or `%USERPROFILE%\.gemini\config\GEMINI.md` on Windows):

```markdown
<!-- project-skills-council-rule -->
## Global Skills Council Policy
At the start of any new project, website/SaaS build, mobile app (Android/iOS/Flutter/React Native/Expo), narrated video production, UI/UX task, marketing/CRO/SEO/AEO task, automation workflow, 3D experience, or security/architecture task, proactively consult `project-skills-council` and activate the matching installed global skills.
<!-- /project-skills-council-rule -->
```

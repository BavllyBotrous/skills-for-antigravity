# ALL SKILLS MASTER REFERENCE — Global Antigravity Toolkit (13 Skills)

This portable master bundle contains **all 12 requested upstream GitHub skill repositories** cleanly packaged for **Google Antigravity** (plus Claude Code / Cursor / Codex compatible `SKILL.md` format), together with the **13th global orchestrator skill (`project-skills-council`)** so every project you start automatically consults the right specialist capabilities.

## Complete Installed Skills Matrix

| # | Skill Name (`/<name>`) | Upstream GitHub Repository | Packaged Contents (`skills/<name>/`) | Runtime / MCP Prerequisites |
|---|---|---|---|---|
| 1 | `agent-reach` | https://github.com/Panniantong/Agent-Reach | Authentic `SKILL_en.md` + `SKILL_zh.md`, channel table, `capabilities.md`, `sessions.md`, `maintenance.md`, `install.md`, `troubleshooting.md` | Optional: Hosted MCP at `https://agent-reach.ai` OR local CLI via `uv tool install https://github.com/Panniantong/Agent-Reach/releases/latest/download/agent-reach.zip` (never `pip install agent-reach` from PyPI) |
| 2 | `ui-ux-pro-max` | https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | Authentic `SKILL.md` + offline `scripts/search.py` + full CSV design intelligence DB (`data/*.csv`: 80 styles, 194 palettes, 74 font pairings, 141 UX rules, RTL support, 23 stacks) + `quick-reference.md`, `pro-rules.md` + 6 sibling sub-skills (`design-system`, `ui-styling`, `brand`, `design`, `banner-design`, `slides`) | Python 3.x stdlib only (zero pip dependencies; works 100% offline) |
| 3 | `impeccable` | https://github.com/pbakaus/impeccable | Authentic `.agent/skills/impeccable/SKILL.md` + all 40+ playbooks under `reference/` (`craft-floor.md`, `critique.md`, `audit.md`, `polish.md`, `typeset.md`, `colorize.md`, `layout.md`, `animate.md`, `harden.md`, `clarify.md`, `distill.md`, etc.) + `scripts/` launcher | Playbooks work out-of-the-box offline; optional `npx impeccable` CLI uses Node.js 20+ |
| 4 | `marketing-skills` | https://github.com/coreyhaines31/marketingskills | Master router `SKILL.md` + all 53 upstream marketing sub-skills & advisor dossiers under `references/<skill>/SKILL.md` (`copywriting`, `cro`, `ai-seo`, `seo-audit`, `schema`, `marketing-council`, `marketing-psychology`, `pricing`, etc.) | None (100% pure Markdown frameworks; works offline) |
| 5 | `n8n-skills` | https://github.com/czlonkowski/n8n-skills (+ https://github.com/n8n-io/skills) | Unified router `SKILL.md` + all 15 `czlonkowski/n8n-skills` playbooks + all 15 official `n8n-io/skills` playbooks under `references/` | None for workflow authoring/review; pairs seamlessly with `n8n-mcp` for live validation & deployment |
| 6 | `n8n-mcp` | https://github.com/czlonkowski/n8n-mcp | Antigravity `mcp_config.json` wiring + authentic `using-n8n-mcp-skills` router + `n8n-mcp-tools-expert` & all 15 bundled `data/skills/*` references + `OFFICIAL_MCP_SETUP.md` | Node.js 20+ (`npx -y n8n-mcp`) for local stdio MCP (works offline with zero keys for 4,213 nodes & validation; set `N8N_API_URL` + `N8N_API_KEY` for live instance CRUD, or connect hosted `https://api.n8n-mcp.com/mcp`) |
| 7 | `anthropic-skills` | https://github.com/anthropics/skills | Master router `SKILL.md` + all 19 official Anthropic skills & helper scripts (`frontend-design`, `mcp-builder`, `webapp-testing`, `docx`, `pdf`, `pptx`, `xlsx`, `skill-creator`, `claude-api`, etc.; binary font blobs stripped for lean portability) | Markdown guides work out-of-the-box; document/testing scripts optionally use Python (`pypdf`, `reportlab`, `openpyxl`, `python-docx`, `python-pptx`) or Playwright |
| 8 | `openai-skills` | https://github.com/openai/skills | Master router `SKILL.md` + 39 curated skills (`references/curated/*`) + 5 system skills (`references/system/*`) and helper scripts | Core security/goal/CLI/architecture playbooks work offline; external integrations (Figma, Vercel, Cloudflare, Linear, Notion, Sentry, OpenAI) require respective CLI/API credentials when invoked |
| 9 | `openclaw-skills` | https://github.com/win4r/OpenClaw-Skill + https://github.com/openclaw/agent-skills | Unified `SKILL.md` + all 51 `win4r/OpenClaw-Skill` gateway manuals (`references/gateway/*`) + all 10 `openclaw/agent-skills` playbooks (`autoreview`, `behavior-validator`, `handoff`, `team-handoff`, `readme-standard`, etc.) | Engineering skills (`autoreview`, `handoff`, `readme-standard`, etc.) work immediately; Gateway management commands require local `openclaw` CLI if self-hosting OpenClaw |
| 10 | `mempalace` | https://github.com/MemPalace/mempalace | Authentic `mempalace` + `mempalace-recall` + `mempalace-task` + `mempalace-logstream` skills, shared-brain & recall protocols, plus official Antigravity `mcp_config.json`, `hooks.json`, and `scripts/antigravity-hooks/` | Python 3.10+ & `uv tool install mempalace` (or `pip install mempalace`) + `mempalace-mcp` entry in `~/.gemini/config/mcp_config.json` |
| 11 | `agency-agents` | https://github.com/msitarzewski/agency-agents | Master division router `SKILL.md` + all 272 specialist agent playbooks across 19 divisions under `references/<division>/*.md` + workflow `examples/` | None (100% pure Markdown specialist personas & deliverable rubrics; works offline) |
| 12 | `threejs-skills` | https://github.com/CloudAI-X/threejs-skills | Master router `SKILL.md` + all 18 verified Three.js domain skills under `references/threejs-*/SKILL.md` (fundamentals, shaders, R3F, postprocessing, performance, asset-pipeline, physics, webxr, etc.) | None for guidance/code generation; projects use `three` / `@react-three/fiber` / `@gltf-transform/cli` via npm |
| 13 | `project-skills-council` | Custom Global Orchestrator (synthesizing all 12 installed repositories) | Proactive 12-seat capability matrix, project-archetype routing protocol, progressive-disclosure rules, and cross-council quality gates | None (orchestrates all 12 installed global skills automatically) |

---

## How Every New Project Should Consult These Skills

1. **Global Discovery (Automatic)**:
   Once installed into `~/.gemini/config/skills/` (macOS/Linux) or `%USERPROFILE%\.gemini\config\skills\` (Windows), Antigravity discovers all 13 skills globally across every workspace on your PC.
2. **Start Any New Project with `/project-skills-council` (or Automatic Semantic Activation)**:
   - Type `/project-skills-council` at project kickoff — or simply describe your task naturally (Antigravity reads every skill's frontmatter `description` and activates matching skills automatically).
   - You can also invoke any specialist directly as a slash command:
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

If you want Antigravity to **unconditionally** run the Project Skills Council on Turn 1 of every new project without even typing `/project-skills-council`, append this 4-line block to `~/.gemini/config/GEMINI.md` (or `%USERPROFILE%\.gemini\config\GEMINI.md` on Windows):

```markdown
## Global Skills Council Policy
At the start of any new project, UI/UX task, website audit, marketing/CRO/SEO/AEO task, automation workflow, 3D experience, or architecture task, proactively consult the `project-skills-council` skill and load the matching specialist skills (`ui-ux-pro-max`, `impeccable`, `marketing-skills`, `agent-reach`, `n8n-skills`, `n8n-mcp`, `anthropic-skills`, `openai-skills`, `openclaw-skills`, `mempalace`, `agency-agents`, `threejs-skills`).
```

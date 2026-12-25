---
name: project-skills-council
description: "Global orchestrator council to invoke at the start of any new project, website, app, UI/UX redesign, marketing/CRO/SEO/AEO audit, n8n automation, MCP build, 3D Three.js scene, or research task. Evaluates which of the 12 installed global skills apply (`ui-ux-pro-max`, `impeccable`, `marketing-skills`, `agent-reach`, `n8n-skills`, `n8n-mcp`, `anthropic-skills`, `openai-skills`, `openclaw-skills`, `mempalace`, `agency-agents`, `threejs-skills`) and coordinates them proactively."
---

# Project Skills Council — Proactive Global Orchestrator

Use this orchestrator skill **at the start of every new project, feature build, website/UI redesign, SEO/AEO/CRO audit, automation workflow, 3D experience, or multi-agent architecture task** to select and consult the exact specialist skills installed in your global toolkit.

## The 12 Installed Global Skills in Your Council

| Seat | Skill Name | Upstream Source | Activate Proactively When the Project Involves… |
|---|---|---|---|
| 1 | `ui-ux-pro-max` | `nextlevelbuilder/ui-ux-pro-max-skill` | Any web, mobile, or desktop UI: design systems, tokens, palettes, font pairings, WCAG contrast, RTL (`--rtl`), responsive layouts, forms, icons, GSAP motion, or stack UI rules (`scripts/search.py`). |
| 2 | `impeccable` | `pbakaus/impeccable` | High-craft frontend execution, anti-slop polish, UX heuristic critique, typography (`typeset`), layout rhythm, strategic color, purposeful motion, microcopy (`clarify`), and i18n/edge-case hardening (`craft-floor.md`). |
| 3 | `marketing-skills` | `coreyhaines31/marketingskills` | Website/landing page copywriting, CRO, CTAs, forms, positioning, pricing, SEO audit, AI-SEO / AEO (`llms.txt` & JSON-LD `schema`), launch plans, email/lifecycle, or simulated `marketing-council` review. |
| 4 | `agent-reach` | `Panniantong/Agent-Reach` | Extracting read-only external research from Reddit threads, YouTube transcripts/subtitles, X/Twitter, LinkedIn, GitHub, Xiaohongshu, Bilibili, or podcasts when standard web search misses full bodies. |
| 5 | `n8n-skills` | `czlonkowski/n8n-skills` + `n8n-io/skills` | Designing, writing, debugging, or self-hosting n8n workflows, expressions (`{{ }}`), JS/Python Code nodes, AI Agents, sub-workflows, webhooks, binary data, and error handling. |
| 6 | `n8n-mcp` | `czlonkowski/n8n-mcp` | Querying offline n8n node schemas (4,213+ nodes), validating workflow JSON (`validate_workflow`), deploying templates, or managing live n8n instances via MCP (`n8n_*` tools). |
| 7 | `anthropic-skills` | `anthropics/skills` | Building MCP servers (`mcp-builder`), authoring new skills (`skill-creator`), generating/editing `.docx`/`.pdf`/`.pptx`/`.xlsx` documents, Playwright `webapp-testing`, `frontend-design`, or Claude APIs. |
| 8 | `openai-skills` | `openai/skills` | Security reviews (`security-best-practices`, `security-threat-model`, `security-ownership-map`), Figma-to-code (`figma-implement-design`), Playwright testing, Vercel/Cloudflare/Netlify/Render deploys, GitHub CI fixes (`gh-fix-ci`), CLI creation, or OpenAI APIs. |
| 9 | `openclaw-skills` | `win4r/OpenClaw-Skill` + `openclaw/agent-skills` | Self-hosted OpenClaw multi-channel gateway operations (WhatsApp/Telegram/Discord/Slack) OR engineering quality workflows (`autoreview`, `behavior-validator`, `handoff`, `team-handoff`, `readme-standard`). |
| 10 | `mempalace` | `MemPalace/mempalace` | Recalling prior project history/decisions (`mempalace-recall`), persisting durable project memory across sessions, or coordinating shared-brain multi-agent task streams via `mempalace-mcp`. |
| 11 | `agency-agents` | `msitarzewski/agency-agents` | Adopting or delegating to deep domain specialists across 19 divisions (Frontend/Backend Architect, Code Reviewer, Security Engineer, QA Reality Checker, Accessibility Auditor, Brand Guardian, Growth Strategist). |
| 12 | `threejs-skills` | `CloudAI-X/threejs-skills` | Any 3D canvas, Three.js scene, React Three Fiber (R3F), custom GLSL/TSL shader, PBR material/lighting rig, glTF/GLB asset pipeline, post-processing, physics, or WebXR experience. |

---

## Mandatory 4-Step Project Kickoff Protocol

### Step 1: Triage & Seat the Active Council (30 seconds)
Classify the user's request against common project archetypes and activate the matching council seats via `lookup_skills`:

- **Marketing Website / Corporate Site / SaaS Landing Page / Portfolio**:
  -> Load **`ui-ux-pro-max`** + **`impeccable`** + **`marketing-skills`** (+ **`threejs-skills`** if 3D hero/visuals; + **`openai-skills`** `security-best-practices` / deploy skill).
- **Full-Stack Web or Mobile Application**:
  -> Load **`ui-ux-pro-max`** + **`impeccable`** + **`openai-skills`** (`security-best-practices` + `playwright`) + **`agency-agents`** (Backend Architect + QA Reality Checker).
- **Workflow Automation / AI Agent / Webhook Integration**:
  -> Load **`n8n-skills`** + **`n8n-mcp`** (+ **`anthropic-skills`** `mcp-builder` if building custom MCP tools; + **`openclaw-skills`** if routing to messaging channels).
- **3D Interactive / Creative WebGL / Product Configurator**:
  -> Load **`threejs-skills`** + **`impeccable`** + **`ui-ux-pro-max`**.
- **Research, Competitive Teardown, or Document Deliverable**:
  -> Load **`agent-reach`** + **`marketing-skills`** (`competitors` / `customer-research`) + **`anthropic-skills`** (`docx` / `pdf` / `pptx` / `xlsx`).
- **Continuing / Multi-Session Engineering Repo**:
  -> Check **`mempalace`** (`mempalace-recall` if `mempalace-mcp` is active) + **`openclaw-skills`** (`autoreview`, `handoff`).

### Step 2: Consult Specific Sub-References (Progressive Disclosure)
Never guess rules from memory. Read only the targeted `references/...` files inside the seated skills (for example, `impeccable/reference/craft-floor.md` before UI edits, `marketing-skills/references/cro/SKILL.md` & `ai-seo/SKILL.md` for conversion + AEO, or run `python3 <skills-dir>/ui-ux-pro-max/scripts/search.py "<query>" --design-system`).

### Step 3: Enforce Cross-Council Quality Gates Before Delivery
1. **Design & Accessibility Gate (`ui-ux-pro-max` + `impeccable`)**: WCAG AA contrast (>= 4.5:1 normal text, >= 3:1 large text/UI) verified in BOTH Dark and Light modes; crisp inline SVGs (zero emoji icons); proper RTL/LTR mirroring (`dir`, arrow directions, logical properties); `prefers-reduced-motion` honored; zero render-blocking canvas slop.
2. **Copy, CRO & SEO/AEO Gate (`marketing-skills`)**: Clear value proposition, truthful proof (zero fabricated stats/testimonials), friction-free forms with accessible inline errors, valid canonical/hreflang/JSON-LD `@id` graph, and `llms.txt` readiness.
3. **Engineering, Security & Verification Gate (`openai-skills` + `anthropic-skills` + `agency-agents`)**: No hardcoded secrets, security headers configured, build/lint/automated verification scripts executed with exit code `0`.

### Step 4: Handoff & Memory Hygiene
Summarize which council skills guided key decisions, verify all automated checks pass cleanly, and record durable architectural decisions in project docs or `mempalace` when enabled.

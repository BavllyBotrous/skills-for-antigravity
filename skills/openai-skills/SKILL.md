---
name: openai-skills
description: "Official OpenAI Skills catalog (44 skills): security-best-practices, security-threat-model, figma-implement-design & Figma suite, playwright & playwright-interactive, vercel/cloudflare/netlify/render-deploy, gh-fix-ci, gh-address-comments, cli-creator, define-goal, notion, linear, sentry, and openai-docs."
---

# OpenAI Official Skills Catalog (`openai/skills`)

Official OpenAI curated (**39**) and system (**5**) agent skills for security auditing, threat modeling, Figma design-to-code, Playwright browser testing, cloud deployment (Cloudflare, Vercel, Netlify, Render), GitHub CI/PR automation, Notion/Linear workflows, and OpenAI APIs.

## How to Use

Load the matching playbook from `references/curated/<skill>/SKILL.md` or `references/system/<skill>/SKILL.md`.

## Curated Skills (`references/curated/` — 39 skills)

- **[aspnet-core](references/curated/aspnet-core/SKILL.md)** — Build, review, refactor, or architect ASP.NET Core web applications using current official guidance for .NET web development. Use when working on Blazor Web Apps, Ra
- **[chatgpt-apps](references/curated/chatgpt-apps/SKILL.md)** — Build, scaffold, refactor, and troubleshoot ChatGPT Apps SDK applications that combine an MCP server and widget UI. Use when Codex needs to design tools, register UI
- **[cli-creator](references/curated/cli-creator/SKILL.md)** — Build a composable CLI for Codex from API docs, an OpenAPI spec, existing curl examples, an SDK, a web app, an admin tool, or a local script. Use when the user wants
- **[cloudflare-deploy](references/curated/cloudflare-deploy/SKILL.md)** — Deploy applications and infrastructure to Cloudflare using Workers, Pages, and related platform services. Use when the user asks to deploy, host, publish, or set up 
- **[define-goal](references/curated/define-goal/SKILL.md)** — Help the user define a concrete, measurable goal before starting work, especially when they ask to use the goal tool, create a goal, set an objective, clarify succes
- **[figma](references/curated/figma/SKILL.md)** — Use the Figma MCP server to fetch design context, screenshots, variables, and assets from Figma, and to translate Figma nodes into production code. Trigger when a ta
- **[figma-code-connect-components](references/curated/figma-code-connect-components/SKILL.md)** — Connects Figma design components to code components using Code Connect mapping tools. Use when user says "code connect", "connect this component to code", "map this 
- **[figma-create-design-system-rules](references/curated/figma-create-design-system-rules/SKILL.md)** — Generates custom design system rules for the user's codebase. Use when user says "create design system rules", "generate rules for my project", "set up design rules"
- **[figma-create-new-file](references/curated/figma-create-new-file/SKILL.md)** — Create a new blank Figma file. Use when the user wants to create a new Figma design or FigJam file, or when you need a new file before calling use_figma. Handles pla
- **[figma-generate-design](references/curated/figma-generate-design/SKILL.md)** — Use this skill alongside figma-use when the task involves translating an application page, view, or multi-section layout into Figma. Triggers: 'write to Figma', 'cre
- **[figma-generate-library](references/curated/figma-generate-library/SKILL.md)** — Build or update a professional-grade design system in Figma from a codebase. Use when the user wants to create variables/tokens, build component libraries, set up th
- **[figma-implement-design](references/curated/figma-implement-design/SKILL.md)** — Translates Figma designs into production-ready application code with 1:1 visual fidelity. Use when implementing UI code from Figma files, when user mentions "impleme
- **[figma-use](references/curated/figma-use/SKILL.md)** — **MANDATORY prerequisite** — you MUST invoke this skill BEFORE every `use_figma` tool call. NEVER call `use_figma` directly without loading this skill first. Skippin
- **[gh-address-comments](references/curated/gh-address-comments/SKILL.md)** — Help address review/issue comments on the open GitHub PR for the current branch using gh CLI; verify gh auth first and prompt the user to authenticate if not logged 
- **[gh-fix-ci](references/curated/gh-fix-ci/SKILL.md)** — Use when a user asks to debug or fix failing GitHub PR checks that run in GitHub Actions; use `gh` to inspect checks and logs, summarize failure context, draft a fix
- **[hatch-pet](references/curated/hatch-pet/SKILL.md)** — Create, repair, validate, visually QA, and package Codex-compatible animated pets and pet spritesheets from character art, generated images, company or prospect bran
- **[jupyter-notebook](references/curated/jupyter-notebook/SKILL.md)** — Use when the user asks to create, scaffold, or edit Jupyter notebooks (`.ipynb`) for experiments, explorations, or tutorials; prefer the bundled templates and run th
- **[linear](references/curated/linear/SKILL.md)** — Manage issues, projects & team workflows in Linear. Use when the user wants to read, create or updates tickets in Linear.
- **[migrate-to-codex](references/curated/migrate-to-codex/SKILL.md)** — Migrate supported instruction files, skills, agents, and MCP config into Codex project and global files.
- **[netlify-deploy](references/curated/netlify-deploy/SKILL.md)** — Deploy web projects to Netlify using the Netlify CLI (`npx netlify`). Use when the user asks to deploy, host, publish, or link a site/repo on Netlify, including prev
- **[notion-knowledge-capture](references/curated/notion-knowledge-capture/SKILL.md)** — Capture conversations and decisions into structured Notion pages; use when turning chats/notes into wiki entries, how-tos, decisions, or FAQs with proper linking.
- **[notion-meeting-intelligence](references/curated/notion-meeting-intelligence/SKILL.md)** — Prepare meeting materials with Notion context and Codex research; use when gathering context, drafting agendas/pre-reads, and tailoring materials to attendees.
- **[notion-research-documentation](references/curated/notion-research-documentation/SKILL.md)** — Research across Notion and synthesize into structured documentation; use when gathering info from multiple Notion sources to produce briefs, comparisons, or reports 
- **[notion-spec-to-implementation](references/curated/notion-spec-to-implementation/SKILL.md)** — Turn Notion specs into implementation plans, tasks, and progress tracking; use when implementing PRDs/feature specs and creating Notion plans + tasks from them.
- **[openai-docs](references/curated/openai-docs/SKILL.md)** — Use when the user asks how to build with OpenAI products or APIs, asks about Codex itself or choosing Codex surfaces, needs up-to-date official documentation with ci
- **[pdf](references/curated/pdf/SKILL.md)** — Use when tasks involve reading, creating, or reviewing PDF files where rendering and layout matter; prefer visual checks by rendering pages (Poppler) and use Python 
- **[playwright](references/curated/playwright/SKILL.md)** — Use when the task requires automating a real browser from the terminal (navigation, form filling, snapshots, screenshots, data extraction, UI-flow debugging) via `pl
- **[playwright-interactive](references/curated/playwright-interactive/SKILL.md)** — Persistent browser and Electron interaction through `js_repl` for fast iterative UI debugging.
- **[render-deploy](references/curated/render-deploy/SKILL.md)** — Deploy applications to Render by analyzing codebases, generating render.yaml Blueprints, and providing Dashboard deeplinks. Use when the user wants to deploy, host, 
- **[screenshot](references/curated/screenshot/SKILL.md)** — Use when the user explicitly asks for a desktop or system screenshot (full screen, specific app or window, or a pixel region), or when tool-specific capture capabili
- **[security-best-practices](references/curated/security-best-practices/SKILL.md)** — Perform language and framework specific security best-practice reviews and suggest improvements. Trigger only when the user explicitly requests security best practic
- **[security-ownership-map](references/curated/security-ownership-map/SKILL.md)** — Analyze git repositories to build a security ownership topology (people-to-file), compute bus factor and sensitive-code ownership, and export CSV/JSON for graph data
- **[security-threat-model](references/curated/security-threat-model/SKILL.md)** — Repository-grounded threat modeling that enumerates trust boundaries, assets, attacker capabilities, abuse paths, and mitigations, and writes a concise Markdown thre
- **[sentry](references/curated/sentry/SKILL.md)** — Use when the user asks to inspect Sentry issues or events, summarize recent production errors, or pull basic Sentry health data via the Sentry CLI; perform read-only
- **[speech](references/curated/speech/SKILL.md)** — Use when the user asks for text-to-speech narration or voiceover, accessibility reads, audio prompts, or batch speech generation via the OpenAI Audio API; run the bu
- **[transcribe](references/curated/transcribe/SKILL.md)** — Transcribe audio files to text with optional diarization and known-speaker hints. Use when a user asks to transcribe speech from audio/video, extract text from recor
- **[vercel-deploy](references/curated/vercel-deploy/SKILL.md)** — Deploy applications and websites to Vercel. Use when the user requests deployment actions like "deploy my app", "deploy and give me the link", "push this live", or "
- **[winui-app](references/curated/winui-app/SKILL.md)** — Bootstrap, develop, and design modern WinUI 3 desktop applications with C# and the Windows App SDK using official Microsoft guidance, WinUI Gallery patterns, Windows
- **[yeet](references/curated/yeet/SKILL.md)** — Use only when the user explicitly asks to stage, commit, push, and open a GitHub pull request in one flow using the GitHub CLI (`gh`).

## System Skills (`references/system/` — 5 skills)

- **[imagegen](references/system/imagegen/SKILL.md)** — Generate or edit raster images when the task benefits from AI-created bitmap visuals such as photos, illustrations, textures, sprites, mockups, or transparent-backgr
- **[openai-docs](references/system/openai-docs/SKILL.md)** — Use when the user asks how to build with OpenAI products or APIs, asks about Codex itself or choosing Codex surfaces, needs up-to-date official documentation with ci
- **[plugin-creator](references/system/plugin-creator/SKILL.md)** — Create and scaffold plugin directories for Codex with a required `.codex-plugin/plugin.json`, optional plugin folders/files, and baseline placeholders you can edit b
- **[skill-creator](references/system/skill-creator/SKILL.md)** — Guide for creating effective skills. This skill should be used when users want to create a new skill (or update an existing skill) that extends Codex's capabilities 
- **[skill-installer](references/system/skill-installer/SKILL.md)** — Install Codex skills into $CODEX_HOME/skills from a curated list or a GitHub repo path. Use when a user asks to list installable skills, install a curated skill, or

---
name: anthropic-skills
description: "Official Anthropic Skills suite (19 skills): frontend-design, mcp-builder, skill-creator, webapp-testing, web-artifacts-builder, docx, pdf, pptx, xlsx, doc-coauthoring, brand-guidelines, theme-factory, canvas-design, algorithmic-art, internal-comms, and claude-api."
---

# Anthropic Official Agent Skills (`anthropics/skills`)

Official collection of **19 Anthropic reference skills** covering frontend UI design, MCP server engineering, skill authoring, browser/webapp testing, document generation (Word `.docx`, PDF, PowerPoint `.pptx`, Excel `.xlsx`), brand systems, algorithmic/canvas art, and Claude API patterns.

## How to Use

Identify the matching capability below and load its full playbook from `references/<skill>/SKILL.md` (along with any helper Python/shell scripts under `references/<skill>/scripts/`).

## Complete Official Skills Index

- **[academy-guide](references/academy-guide/SKILL.md)** — Stop and check this skill before finishing any reply to a question about how to use Claude or a Claude product — it recommends matching courses, tutorials, and use cases from Claud
- **[algorithmic-art](references/algorithmic-art/SKILL.md)** — Creating algorithmic art using p5.js with seeded randomness and interactive parameter exploration. Use this when users request creating art using code, generative art, algorithmic 
- **[brand-guidelines](references/brand-guidelines/SKILL.md)** — Applies Anthropic's official brand colors and typography to any sort of artifact that may benefit from having Anthropic's look-and-feel. Use it when brand colors or style guideline
- **[canvas-design](references/canvas-design/SKILL.md)** — Create beautiful visual art in .png and .pdf documents using design philosophy. You should use this skill when the user asks to create a poster, piece of art, design, or other stat
- **[claude-api](references/claude-api/SKILL.md)** — Reference for the Claude API / Anthropic SDK — model ids, pricing, params, streaming, tool use, MCP, agents, caching, token counting, model migration. TRIGGER — read BEFORE opening
- **[discernment-nudge](references/discernment-nudge/SKILL.md)** — After you give a substantive answer or draft that the user may act on — advice or recommendations, drafted artifacts such as goals, plans, pitches, proposals, or emails, estimates 
- **[doc-coauthoring](references/doc-coauthoring/SKILL.md)** — Guide users through a structured workflow for co-authoring documentation. Use when user wants to write documentation, proposals, technical specs, decision docs, or similar structur
- **[docx](references/docx/SKILL.md)** — Use this skill whenever the user wants to create, read, edit, or manipulate Word documents (.docx files) or Word templates (.dotx files). Triggers include: any mention of 'Word doc
- **[frontend-design](references/frontend-design/SKILL.md)** — Guidance for distinctive, intentional visual design when building new UI or reshaping an existing one. Helps with aesthetic direction, typography, and making choices that don't rea
- **[internal-comms](references/internal-comms/SKILL.md)** — A set of resources to help me write all kinds of internal communications, using the formats that my company likes to use. Claude should use this skill whenever asked to write some 
- **[mcp-builder](references/mcp-builder/SKILL.md)** — Guide for creating high-quality MCP (Model Context Protocol) servers that enable LLMs to interact with external services through well-designed tools. Use when building MCP servers 
- **[pdf](references/pdf/SKILL.md)** — Use this skill whenever the user wants to do anything with PDF files. This includes reading or extracting text/tables from PDFs, combining or merging multiple PDFs into one, splitt
- **[pptx](references/pptx/SKILL.md)** — Use this skill any time a .pptx or .potx file is involved in any way — as input, output, or both. This includes: creating slide decks, pitch decks, or presentations; reading, parsi
- **[skill-creator](references/skill-creator/SKILL.md)** — Create new skills, modify and improve existing skills, and measure skill performance. Use when users want to create a skill from scratch, edit, or optimize an existing skill, run e
- **[slack-gif-creator](references/slack-gif-creator/SKILL.md)** — Knowledge and utilities for creating animated GIFs optimized for Slack. Provides constraints, validation tools, and animation concepts. Use when users request animated GIFs for Sla
- **[theme-factory](references/theme-factory/SKILL.md)** — Toolkit for styling artifacts with a theme. These artifacts can be slides, docs, reportings, HTML landing pages, etc. There are 10 pre-set themes with colors/fonts that you can app
- **[web-artifacts-builder](references/web-artifacts-builder/SKILL.md)** — Suite of tools for creating elaborate, multi-component claude.ai HTML artifacts using modern frontend web technologies (React, Tailwind CSS, shadcn/ui). Use for complex artifacts r
- **[webapp-testing](references/webapp-testing/SKILL.md)** — Toolkit for interacting with and testing local web applications using Playwright. Supports verifying frontend functionality, debugging UI behavior, capturing browser screenshots, a
- **[xlsx](references/xlsx/SKILL.md)** — Use this skill any time a spreadsheet file is the primary input or output. This means any task where the user wants to: open, read, edit, or fix an existing .xlsx, .xlsm, .xltx, .c

## Key Highlights for Everyday Projects
- **Frontend Aesthetics (`frontend-design`)**: Bold typographic hierarchy, anti-generic layout composition, intentional color palettes, and micro-interactions.
- **MCP Engineering (`mcp-builder`)**: End-to-end architecture, tool schema design, pagination, error handling, and evaluation harnesses for Python/TypeScript MCP servers.
- **Office & Document Pipelines (`docx`, `pdf`, `pptx`, `xlsx`)**: Battle-tested Python/LibreOffice/ReportLab/openpyxl/python-pptx generation and visual verification workflows.
- **Web Testing (`webapp-testing`)**: Playwright verification scripts, console error capture, and DOM layout inspection.

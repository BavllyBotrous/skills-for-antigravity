---
name: n8n-skills
description: "Design, build, configure, validate, debug, and self-host n8n workflows, expressions, JavaScript/Python Code nodes, AI Agents, sub-workflows, binary data, credentials, and error handling (15 czlonkowski + 15 official n8n-io skills)."
---

# n8n Workflow Engineering Skills (`czlonkowski/n8n-skills` + Official `n8n-io/skills`)

Unified n8n workflow engineering skill combining **both** community production playbooks (`czlonkowski/n8n-skills`) and **official n8n skills** (`n8n-io/skills`).

## Core Production Non-Negotiables

1. **Native Nodes First, Code Last**: Prefer dedicated service nodes -> native data transform nodes (`IF`, `Switch`, `Filter`, `Edit Fields`, `Summarize`, `Aggregate`, `Split Out`, `Merge`, `Compare Datasets`, `Remove Duplicates`) -> short `{{ }}` expressions -> `Code` node only when native nodes cannot express the logic (document `Why Code:`).
2. **Live Schema Over Memory**: Always check node schemas (`get_node`) before setting parameters; n8n `typeVersion` fields evolve across releases.
3. **Validate AND Inspect Connections**: Run `validate_workflow` before activating and inspect `connections` + Merge `numberInputs` + fallible error branches. Remember `{{ }}` JS errors can evaluate to `null` silently.
4. **Zero Hardcoded Secrets**: Always use n8n Credentials (`HTTP Request` predefined/generic auth when no native node exists) — never place tokens or API keys in `Set` / `Code` text fields.

## Part A — Production Specialist Playbooks (`czlonkowski/n8n-skills` — 15 skills)

- **[n8n-agents](references/czlonkowski/n8n-agents/SKILL.md)** — Design n8n AI agents the right way. Use when building or editing any @n8n/n8n-nodes-langchain.* AI node — an AI Agent, LLM chain, Text Classifier, or Information Extracto
- **[n8n-binary-and-data](references/czlonkowski/n8n-binary-and-data/SKILL.md)** — Handle files and binary data in n8n correctly. Use when working with files, images, PDFs, attachments, uploads or downloads, base64, vision/multimodal input, or when an A
- **[n8n-code-javascript](references/czlonkowski/n8n-code-javascript/SKILL.md)** — Write, review, or debug JavaScript in an n8n Code node. Use when a Code node is already in the workflow (editing it, fixing an error, choosing its mode, making it faster)
- **[n8n-code-python](references/czlonkowski/n8n-code-python/SKILL.md)** — Write Python in n8n Code nodes (native Python, `language` pythonNative, n8n ≥ 2.0 incl. 3.x). Use when the user explicitly wants Python in a Code node, when migrating old
- **[n8n-code-tool](references/czlonkowski/n8n-code-tool/SKILL.md)** — Write JavaScript or Python for the n8n Custom Code Tool (@n8n/n8n-nodes-langchain.toolCode) — the AI-agent-callable tool, NOT the workflow Code node. Use when building a 
- **[n8n-error-handling](references/czlonkowski/n8n-error-handling/SKILL.md)** — Wire n8n error handling so failures are loud, structured, and recoverable. Use when building any webhook/API workflow, a scheduled or unattended workflow, or any path whe
- **[n8n-expression-syntax](references/czlonkowski/n8n-expression-syntax/SKILL.md)** — Validate n8n expression syntax and fix common errors. Use when writing n8n expressions, using {{}} syntax, accessing $json/$node variables, troubleshooting expression err
- **[n8n-mcp-tools-expert](references/czlonkowski/n8n-mcp-tools-expert/SKILL.md)** — Expert guide for using n8n-mcp MCP tools effectively. Use when searching for nodes, validating configurations, accessing templates, managing workflows, organizing workflo
- **[n8n-multi-instance](references/czlonkowski/n8n-multi-instance/SKILL.md)** — Use when an n8n-mcp account targets more than one n8n instance — i.e. the `n8n_instances` tool is available, the user mentions multiple n8n instances or environments (pro
- **[n8n-node-configuration](references/czlonkowski/n8n-node-configuration/SKILL.md)** — Operation-aware node configuration guidance. Use when configuring nodes, understanding property dependencies, determining required fields, choosing between get_node detai
- **[n8n-self-hosting](references/czlonkowski/n8n-self-hosting/SKILL.md)** — Deploy a production self-hosted n8n 3.x end-to-end to a fresh Linux VM over SSH — Docker Compose behind Caddy with automatic HTTPS and external task runners. Use whenever
- **[n8n-subworkflows](references/czlonkowski/n8n-subworkflows/SKILL.md)** — Build reusable, composable n8n sub-workflows. Use when extracting shared logic, building anything multi-step or reused across workflows, or any workflow over ~10 nodes — 
- **[n8n-validation-expert](references/czlonkowski/n8n-validation-expert/SKILL.md)** — Interpret validation errors and guide fixing them. Use when encountering validation errors, validation warnings, false positives, operator structure issues, or need help 
- **[n8n-workflow-patterns](references/czlonkowski/n8n-workflow-patterns/SKILL.md)** — Proven workflow architectural patterns from real n8n workflows. Use when building new workflows, designing workflow structure, choosing workflow patterns, planning workfl
- **[using-n8n-mcp-skills](references/czlonkowski/using-n8n-mcp-skills/SKILL.md)** — Use when building, editing, validating, testing, or debugging an n8n workflow through the n8n-mcp MCP server — designing a flow, configuring a node, writing an expression

## Part B — Official n8n Skills (`n8n-io/skills` — 15 skills)

- **[n8n-agents-official](references/official/n8n-agents-official/SKILL.md)** — Use when the user wants an agent, assistant, or bot in n8n, or is building, editing, testing, publishing, or debugging a first-class n8n Agent. Covers choosing an Agent v
- **[n8n-ai-nodes-official](references/official/n8n-ai-nodes-official/SKILL.md)** — Use when building or editing AI inside an n8n workflow: the AI Agent node, Text Classifier, Information Extractor, Sentiment Analysis, Summarization Chain, Basic LLM Chai
- **[n8n-binary-and-data-official](references/official/n8n-binary-and-data-official/SKILL.md)** — Use when handling files, images, attachments, or binary data in n8n, OR when an AI agent needs to take a user-uploaded file as tool input or return a generated file. For 
- **[n8n-code-nodes-official](references/official/n8n-code-nodes-official/SKILL.md)** — Use when the user reaches for a Code node, mentions writing JavaScript or Python in n8n, or any custom logic comes up in workflow design. Triggers on "Code node", "Code",
- **[n8n-credentials-and-security-official](references/official/n8n-credentials-and-security-official/SKILL.md)** — Use when handling any auth, API keys, tokens, OAuth, bearer tokens, basic auth, or secret values in n8n workflows. Triggers on "API key", "token", "bearer", "OAuth", "sec
- **[n8n-data-tables-official](references/official/n8n-data-tables-official/SKILL.md)** — Use when working with n8n's built-in Data Tables, designing schemas, inserting/updating/upserting rows, deduping, or querying. Triggers on "Data Table", "data table", `n8
- **[n8n-debugging-official](references/official/n8n-debugging-official/SKILL.md)** — Use when an n8n workflow isn't working, errors appear, results don't match what was expected, or the user says "this isn't working." Triggers on errors, unexpected output
- **[n8n-error-handling-official](references/official/n8n-error-handling-official/SKILL.md)** — Use when building any webhook-triggered workflow, scheduled/production-bound workflow, wiring a per-node error output, or any workflow where silent failure would drop use
- **[n8n-expressions-official](references/official/n8n-expressions-official/SKILL.md)** — Use when writing or reviewing n8n expressions (`{{...}}` syntax), `$json` / `$node` references, Luxon date code, or expression errors. Triggers on `{{}}`, `$json`, `$node
- **[n8n-extending-mcp-official](references/official/n8n-extending-mcp-official/SKILL.md)** — Use when you want to expose an n8n workflow as a tool the coding agent can call. Two cases. (1) Wrap n8n API capabilities the MCP doesn''t natively expose: folder deletio
- **[n8n-loops-official](references/official/n8n-loops-official/SKILL.md)** — Use when working with multi-item data, batches, paginated APIs, rate-limited APIs, fan-out across multiple branches, anything that needs to "do this for each", or any tim
- **[n8n-node-configuration-official](references/official/n8n-node-configuration-official/SKILL.md)** — Use when configuring any n8n node: HTTP, webhooks, database, comms (Slack/Gmail/Discord), AI, triggers, Merge, anything. Triggers on any node-builder call (`node(...)`, `
- **[n8n-subworkflows-official](references/official/n8n-subworkflows-official/SKILL.md)** — Use when building anything multi-step, anything that looks repeatable, anything the user mentions reusing, or any workflow with more than ~10 nodes. Triggers on "reuse", 
- **[n8n-workflow-lifecycle-official](references/official/n8n-workflow-lifecycle-official/SKILL.md)** — Use when starting, designing, organizing, finishing, or shipping an n8n workflow. Covers visual layout (sticky notes), descriptions that capture the *why*, node names, va
- **[using-n8n-skills-official](references/official/using-n8n-skills-official/SKILL.md)** — Use when working with n8n workflows in any capacity. The always-on protocol for the n8n-skills plugin, loaded by the SessionStart hook every session. Routes to the right 

> **Tip**: Pair this skill with `n8n-mcp` when connected to an n8n MCP server (`npx -y n8n-mcp` or n8n 2.2+ built-in `/mcp-server/http`).

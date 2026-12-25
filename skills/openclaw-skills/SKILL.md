---
name: openclaw-skills
description: "Install, configure, secure, and troubleshoot OpenClaw multi-channel AI agent gateways (WhatsApp, Telegram, Discord, Slack, iMessage, multi-agent routing, ClawHub) AND run OpenClaw engineering skills (agent-transcript, autoreview, beam, behavior-validator, crabbox, handoff, proof-video, readme-standard, session-viewer, team-handoff)."
---

# OpenClaw Gateway & Engineering Agent Skills (`win4r/OpenClaw-Skill` + `openclaw/agent-skills`)

Unified OpenClaw skill combining:
1. **OpenClaw Gateway Administration & Multi-Channel Operations** (`win4r/OpenClaw-Skill` — 51 deep reference guides under `references/gateway/`).
2. **OpenClaw Engineering Workflow Skills** (`openclaw/agent-skills` — 10 reusable agent verification, code review, handoff, and documentation skills under `references/agent-skills/`).

## Part 1 — Engineering Workflow Skills (`openclaw/agent-skills` — 10 skills)

- **[agent-transcript](references/agent-skills/agent-transcript/SKILL.md)** — Requested GitHub PR/issue agent transcripts: redact, trim, preview, and insert safely.
- **[autoreview](references/agent-skills/autoreview/SKILL.md)** — Structured code review when explicitly requested, preferring OpenAI/Codex before Claude.
- **[beam](references/agent-skills/beam/SKILL.md)** — Share a redacted coding session or hand its logical conversation to an authenticated OpenClaw Gateway.
- **[behavior-validator](references/agent-skills/behavior-validator/SKILL.md)** — Source-blind user behavior validation against a prewritten contract for apps, CLIs, APIs, and generated artifacts.
- **[crabbox](references/agent-skills/crabbox/SKILL.md)** — Crabbox/Testbox remote proof: portable provider routing, untrusted isolation, Linux/macOS/Windows/WSL2, live E2E, diagnostics, cleanup.
- **[handoff](references/agent-skills/handoff/SKILL.md)** — Clipboard-ready handoff prompt for another agent to investigate or continue a task.
- **[proof-video](references/agent-skills/proof-video/SKILL.md)** — Annotate measured screenshots and render captioned PR videos from web or native captures.
- **[readme-standard](references/agent-skills/readme-standard/SKILL.md)** — House README standard: structure, badge row, tone, per-archetype templates, and verification gates for steipete/openclaw repos.
- **[session-viewer](references/agent-skills/session-viewer/SKILL.md)** — Render Codex, Claude Code, OpenClaw, or Pi session JSONL transcripts as a searchable, shareable single-file HTML viewer.
- **[team-handoff](references/agent-skills/team-handoff/SKILL.md)** — Hand local work to a shared OpenClaw Gateway: start a worktree session there as yourself in one request, seeded with a handoff, and get the session URL back.

## Part 2 — OpenClaw Multi-Channel Gateway (`win4r/OpenClaw-Skill`)

OpenClaw routes AI agents across WhatsApp, Telegram, Discord, Slack, iMessage, Signal, and 15+ channels simultaneously (`~/.openclaw/openclaw.json`, default loopback gateway `127.0.0.1:18789`).

- **Full Gateway Runbook & 51 Reference Tables**: [references/gateway/OPENCLAW_GATEWAY_SKILL.md](references/gateway/OPENCLAW_GATEWAY_SKILL.md)
- **High-Frequency Gateway References**:
  - Installation & Upgrades: [references/gateway/install.md](references/gateway/install.md)
  - Channels & Troubleshooting: [references/gateway/channels.md](references/gateway/channels.md), [references/gateway/channel_troubleshooting.md](references/gateway/channel_troubleshooting.md)
  - Model Providers & Failover: [references/gateway/providers.md](references/gateway/providers.md), [references/gateway/model_failover.md](references/gateway/model_failover.md)
  - Multi-Agent Routing & Subagents: [references/gateway/multi_agent.md](references/gateway/multi_agent.md), [references/gateway/subagents.md](references/gateway/subagents.md)
  - Security, Sandboxing & Secrets: [references/gateway/security.md](references/gateway/security.md), [references/gateway/sandboxing.md](references/gateway/sandboxing.md), [references/gateway/secrets.md](references/gateway/secrets.md)
  - Gateway Operations & Config Schema: [references/gateway/gateway_ops.md](references/gateway/gateway_ops.md), [references/gateway/config_reference.md](references/gateway/config_reference.md)

### Diagnostic Command Ladder
```bash
openclaw status                    # Quick overview
openclaw gateway status --deep     # Daemon & RPC probe
openclaw doctor                    # Config/service diagnostics (--fix for safe autofixes)
openclaw channels status --probe   # Per-channel health check
openclaw security audit            # Security posture audit
openclaw logs --follow             # Live gateway logs
```

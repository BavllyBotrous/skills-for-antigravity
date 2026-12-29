---
name: engineering-quality
description: "Software engineering quality, TDD, specs, code review, debugging, Docker & Compose, fuzzing, static analysis (CodeQL/Semgrep), crypto & smart-contract auditing (26 Addy Osmani + 92 Trail of Bits + 11 Docker skills + Superpowers plugin guide)."
---

# Engineering Quality, Docker & Security Skills (`addyosmani/agent-skills` + `trailofbits/skills` + `docker/skills`)

Unified router combining **Addy Osmani's Agent Skills** (**26** lifecycle playbooks, MIT), **Trail of Bits Skills** (**92** security, fuzzing, static analysis, and review playbooks across 41 plugins, CC-BY-SA-4.0), and **Docker Official Skills** (**11** Dockerfile, Compose, Sandbox, and Agent playbooks, Apache-2.0), plus install instructions for **Superpowers** (`obra/superpowers`, native plugin) — **129 bundled sub-skills**.

## How to Use

Load the matching `SKILL.md` from `references/addyosmani/<skill>/SKILL.md`, `references/trailofbits/<plugin>/skills/<skill>/SKILL.md`, or `references/docker/<skill>/SKILL.md`. Start with **Part A** for general engineering discipline, **Part B** for security/fuzzing/static-analysis/deep review, **Part C** for Docker/Compose/Sandboxes, or install **Part D** (`obra/superpowers`) as an Antigravity plugin.

## Part A — Engineering Workflow (`addyosmani/agent-skills` — 26 skills, MIT)

### Spec, Planning & Discovery
- **[idea-refine](references/addyosmani/idea-refine/SKILL.md)** — Refine raw ideas into sharp concepts.
- **[interview-me](references/addyosmani/interview-me/SKILL.md)** — Extract true requirements one question at a time.
- **[spec-driven-development](references/addyosmani/spec-driven-development/SKILL.md)** — Write concrete specs before coding.
- **[constraint-driven-development](references/addyosmani/constraint-driven-development/SKILL.md)** — Set a written quality contract agents must uphold.
- **[source-driven-development](references/addyosmani/source-driven-development/SKILL.md)** — Ground decisions in official docs, not memory.
- **[planning-and-task-breakdown](references/addyosmani/planning-and-task-breakdown/SKILL.md)** — Break specs into ordered tasks.
- **[context-engineering](references/addyosmani/context-engineering/SKILL.md)** — Optimize agent context setup and recovery.
- **[using-agent-skills](references/addyosmani/using-agent-skills/SKILL.md)** — Select the right engineering skill for a task.

### Implementation, Testing & Review
- **[incremental-implementation](references/addyosmani/incremental-implementation/SKILL.md)** — Deliver changes in thin, verifiable slices.
- **[test-driven-development](references/addyosmani/test-driven-development/SKILL.md)** — Red-green-refactor TDD loop.
- **[code-review-and-quality](references/addyosmani/code-review-and-quality/SKILL.md)** — Multi-axis pre-merge code review.
- **[code-simplification](references/addyosmani/code-simplification/SKILL.md)** — Refactor for clarity without changing behavior.
- **[doubt-driven-development](references/addyosmani/doubt-driven-development/SKILL.md)** — Fresh-context adversarial review of decisions.
- **[debugging-and-error-recovery](references/addyosmani/debugging-and-error-recovery/SKILL.md)** — Systematic root-cause debugging.
- **[browser-testing-with-devtools](references/addyosmani/browser-testing-with-devtools/SKILL.md)** — Real-browser testing via Chrome DevTools MCP.

### Architecture, Frontend, Security & Shipping
- **[api-and-interface-design](references/addyosmani/api-and-interface-design/SKILL.md)** — Stable public APIs and module boundaries.
- **[frontend-ui-engineering](references/addyosmani/frontend-ui-engineering/SKILL.md)** — Production accessible, responsive UIs.
- **[accessibility-engineering](references/addyosmani/accessibility-engineering/SKILL.md)** — WCAG 2.2 AA audit and remediation.
- **[performance-optimization](references/addyosmani/performance-optimization/SKILL.md)** — Frontend, backend, and query optimization.
- **[security-and-hardening](references/addyosmani/security-and-hardening/SKILL.md)** — Harden inputs, auth, and code paths.
- **[observability-and-instrumentation](references/addyosmani/observability-and-instrumentation/SKILL.md)** — Logging, metrics, tracing, alerting.
- **[documentation-and-adrs](references/addyosmani/documentation-and-adrs/SKILL.md)** — ADRs, docs, and doc-drift detection.
- **[deprecation-and-migration](references/addyosmani/deprecation-and-migration/SKILL.md)** — Safe deprecations and migrations.
- **[git-workflow-and-versioning](references/addyosmani/git-workflow-and-versioning/SKILL.md)** — Branching, commits, conflict resolution.
- **[ci-cd-and-automation](references/addyosmani/ci-cd-and-automation/SKILL.md)** — Build, test, and deploy CI/CD pipelines.
- **[shipping-and-launch](references/addyosmani/shipping-and-launch/SKILL.md)** — Production readiness and launch checklists.

## Part B — Security, Fuzzing & Deep Quality (`trailofbits/skills` — 92 skills, CC-BY-SA-4.0)

### Code Review, Language Standards & Improvement Loops
- **[c-review](references/trailofbits/c-review/skills/c-review/SKILL.md)** — C/C++ memory, overflow, and concurrency review.
- **[rust-review](references/trailofbits/rust-review/skills/rust-review/SKILL.md)** — Rust `unsafe`, memory, and concurrency review.
- **[modern-cpp](references/trailofbits/modern-cpp/skills/modern-cpp/SKILL.md)** — Modern C++20/23/26 idioms.
- **[modern-python](references/trailofbits/modern-python/skills/modern-python/SKILL.md)** — Modern Python with `uv`, `ruff`, `ty`.
- **[differential-review](references/trailofbits/differential-review/skills/differential-review/SKILL.md)** — Security diff review with git blame.
- **[sharp-edges](references/trailofbits/sharp-edges/skills/sharp-edges/SKILL.md)** — Error-prone APIs and footgun designs.
- **[dimensional-analysis](references/trailofbits/dimensional-analysis/skills/dimensional-analysis/SKILL.md)** — Unit and decimal-scaling bug audit.
- **[spec-to-code-compliance](references/trailofbits/spec-to-code-compliance/skills/spec-to-code-compliance/SKILL.md)** — Spec vs. implementation compliance.
- **[code-improver](references/trailofbits/code-improver/skills/code-improver/SKILL.md)** — Autonomous module review-and-fix loop.
- **[pr-improver](references/trailofbits/code-improver/skills/pr-improver/SKILL.md)** — Autonomous branch PR review-and-fix loop.
- **[skill-improver](references/trailofbits/code-improver/skills/skill-improver/SKILL.md)** — Autonomous skill review-and-fix loop.
- **[second-opinion](references/trailofbits/second-opinion/skills/second-opinion/SKILL.md)** — Independent diff review from another agent.
- **[review-walkthrough](references/trailofbits/review-walkthrough/skills/review-walkthrough/SKILL.md)** — Interactive HTML code-change walkthrough.

### Static Analysis, Variant Hunting & Triage
- **[codeql](references/trailofbits/static-analysis/skills/codeql/SKILL.md)** — CodeQL interprocedural taint scans.
- **[semgrep](references/trailofbits/static-analysis/skills/semgrep/SKILL.md)** — Language-aware Semgrep security scans.
- **[sarif-parsing](references/trailofbits/static-analysis/skills/sarif-parsing/SKILL.md)** — Parse SARIF outputs from scanners.
- **[semgrep-rule-creator](references/trailofbits/semgrep-rule-creator/skills/semgrep-rule-creator/SKILL.md)** — Author custom Semgrep rules.
- **[semgrep-rule-variant-creator](references/trailofbits/semgrep-rule-variant-creator/skills/semgrep-rule-variant-creator/SKILL.md)** — Port Semgrep rules across languages.
- **[variant-analysis](references/trailofbits/variant-analysis/skills/variant-analysis/SKILL.md)** — Hunt variants of a known root-cause bug.
- **[fp-check](references/trailofbits/fp-check/skills/fp-check/SKILL.md)** — Verify findings and eliminate false positives.
- **[cvss-scoring](references/trailofbits/cvss-scoring/skills/cvss-scoring/SKILL.md)** — Compute CVSS v4.0 vectors.
- **[vulnerability-triage-brocards](references/trailofbits/vulnerability-triage-brocards/skills/vulnerability-triage-brocards/SKILL.md)** — Triage CVEs and bug bounties.

### Testing, Fuzzing, Sanitizers & Mutation
- **[property-based-testing](references/trailofbits/property-based-testing/skills/property-based-testing/SKILL.md)** — Hypothesis, fast-check, proptest, Echidna.
- **[mutation-testing](references/trailofbits/mutation-testing/skills/mutation-testing/SKILL.md)** — Mutation campaigns (`mewt`/`muton`).
- **[address-sanitizer](references/trailofbits/testing-handbook-skills/skills/address-sanitizer/SKILL.md)** — ASan memory-error testing.
- **[aflpp](references/trailofbits/testing-handbook-skills/skills/aflpp/SKILL.md)** — Multi-core C/C++ fuzzing with AFL++.
- **[atheris](references/trailofbits/testing-handbook-skills/skills/atheris/SKILL.md)** — Coverage-guided Python fuzzing.
- **[cargo-fuzz](references/trailofbits/testing-handbook-skills/skills/cargo-fuzz/SKILL.md)** — Rust fuzzing with `cargo-fuzz`.
- **[libafl](references/trailofbits/testing-handbook-skills/skills/libafl/SKILL.md)** — Modular Rust fuzzers with LibAFL.
- **[libfuzzer](references/trailofbits/testing-handbook-skills/skills/libfuzzer/SKILL.md)** — LLVM libFuzzer for C/C++.
- **[ossfuzz](references/trailofbits/testing-handbook-skills/skills/ossfuzz/SKILL.md)** — OSS-Fuzz integration and local runs.
- **[ruzzy](references/trailofbits/testing-handbook-skills/skills/ruzzy/SKILL.md)** — Coverage-guided Ruby fuzzing.
- **[harness-writing](references/trailofbits/testing-handbook-skills/skills/harness-writing/SKILL.md)** — C/C++ and Rust fuzzing harnesses.
- **[fuzzing-dictionary](references/trailofbits/testing-handbook-skills/skills/fuzzing-dictionary/SKILL.md)** — Token/magic-byte fuzzing dictionaries.
- **[fuzzing-obstacles](references/trailofbits/testing-handbook-skills/skills/fuzzing-obstacles/SKILL.md)** — Bypass checksums/magic-value barriers.
- **[coverage-analysis](references/trailofbits/testing-handbook-skills/skills/coverage-analysis/SKILL.md)** — `llvm-cov` / `lcov` fuzzing coverage.
- **[constant-time-testing](references/trailofbits/testing-handbook-skills/skills/constant-time-testing/SKILL.md)** — `dudect` timing side-channel testing.
- **[wycheproof](references/trailofbits/testing-handbook-skills/skills/wycheproof/SKILL.md)** — Project Wycheproof crypto test vectors.

### Bug Patching & Regression Hunting
- **[patching-bugs](references/trailofbits/patching-bugs/skills/patching-bugs/SKILL.md)** — End-to-end bug patch and proof workflow.
- **[reproduce-bug](references/trailofbits/patching-bugs/skills/reproduce-bug/SKILL.md)** — Reproduce runtime/compiler bugs.
- **[validate-bug](references/trailofbits/patching-bugs/skills/validate-bug/SKILL.md)** — Rerun and judge bug PoCs before patching.
- **[implement-patch](references/trailofbits/patching-bugs/skills/implement-patch/SKILL.md)** — Invariant fix, variant search, tests.
- **[prove-patch](references/trailofbits/patching-bugs/skills/prove-patch/SKILL.md)** — Three-arm security patch proof.
- **[post-patch-validation](references/trailofbits/post-patch-validation/skills/post-patch-validation/SKILL.md)** — Baseline-vs-patched exploit verification.
- **[regression-hunt](references/trailofbits/regression-hunt/skills/regression-hunt/SKILL.md)** — PR/commit regression campaign coordinator.
- **[prepare-regression](references/trailofbits/regression-hunt/skills/prepare-regression/SKILL.md)** — Pin before/after sources and context.
- **[hunt-regressions](references/trailofbits/regression-hunt/skills/hunt-regressions/SKILL.md)** — Find regression candidates from changes.
- **[reproduce-regression](references/trailofbits/regression-hunt/skills/reproduce-regression/SKILL.md)** — Live before/after PoC reproduction.
- **[replay-regression](references/trailofbits/regression-hunt/skills/replay-regression/SKILL.md)** — Independent PoC replay on fresh builds.
- **[adjudicate-regression](references/trailofbits/regression-hunt/skills/adjudicate-regression/SKILL.md)** — Confirm regression vs. exclusion.
- **[report-regressions](references/trailofbits/regression-hunt/skills/report-regressions/SKILL.md)** — Evidence-linked regression report.

### Security, Crypto, Supply Chain & Formal Auditing
- **[audit-context-building](references/trailofbits/audit-context-building/skills/audit-context-building/SKILL.md)** — Map assumptions/guarantees pre-audit.
- **[agentic-actions-auditor](references/trailofbits/agentic-actions-auditor/skills/agentic-actions-auditor/SKILL.md)** — Audit AI-agent GitHub Actions workflows.
- **[supply-chain-risk-auditor](references/trailofbits/supply-chain-risk-auditor/skills/supply-chain-risk-auditor/SKILL.md)** — Dependency advisory & supply-chain audit.
- **[constant-time-analysis](references/trailofbits/constant-time-analysis/skills/constant-time-analysis/SKILL.md)** — Detect crypto timing side channels.
- **[zeroize-audit](references/trailofbits/zeroize-audit/skills/zeroize-audit/SKILL.md)** — Detect missing/elided secret zeroization.
- **[burpsuite-project-parser](references/trailofbits/burpsuite-project-parser/skills/burpsuite-project-parser/SKILL.md)** — Query `.burp` files from CLI.
- **[firebase-apk-scanner](references/trailofbits/firebase-apk-scanner/skills/firebase-apk-scanner/SKILL.md)** — Scan Android APKs for Firebase flaws.
- **[dwarf-expert](references/trailofbits/dwarf-expert/skills/dwarf-expert/SKILL.md)** — Inspect DWARF debug info in binaries.
- **[yara-rule-authoring](references/trailofbits/yara-authoring/skills/yara-rule-authoring/SKILL.md)** — Author YARA-X malware rules.
- **[writing-lean-proofs](references/trailofbits/writing-lean-proofs/skills/writing-lean-proofs/SKILL.md)** — Structured Lean 4 / Mathlib proofs.

### Trailmark Code-Graph Security Analysis (15 skills)
- **[trailmark](references/trailofbits/trailmark/skills/trailmark/SKILL.md)** — Multi-language source/binary code graphs.
- **[trailmark-summary](references/trailofbits/trailmark/skills/trailmark-summary/SKILL.md)** — Languages, entry points, dependencies.
- **[trailmark-structural](references/trailofbits/trailmark/skills/trailmark-structural/SKILL.md)** — Hotspots, taint, and blast radius.
- **[trailmark-review-gate](references/trailofbits/trailmark/skills/trailmark-review-gate/SKILL.md)** — Structural PR/branch/release gate.
- **[trailmark-finding-triage](references/trailofbits/trailmark/skills/trailmark-finding-triage/SKILL.md)** — Graph-assisted finding triage.
- **[trailmark-variant-neighborhood](references/trailofbits/trailmark/skills/trailmark-variant-neighborhood/SKILL.md)** — Graph neighborhood variant expansion.
- **[audit-augmentation](references/trailofbits/trailmark/skills/audit-augmentation/SKILL.md)** — Augment graphs with SARIF/weAudit.
- **[taint-trace](references/trailofbits/trailmark/skills/taint-trace/SKILL.md)** — Graph-guided taint source/sink repair.
- **[slicing-code-context](references/trailofbits/trailmark/skills/slicing-code-context/SKILL.md)** — Bounded graph-informed code slices.
- **[graph-evolution](references/trailofbits/trailmark/skills/graph-evolution/SKILL.md)** — Compare code graphs across commits.
- **[diagramming-code](references/trailofbits/trailmark/skills/diagramming-code/SKILL.md)** — Mermaid call/class/dependency graphs.
- **[crypto-protocol-diagram](references/trailofbits/trailmark/skills/crypto-protocol-diagram/SKILL.md)** — Crypto protocol sequence diagrams.
- **[mermaid-to-proverif](references/trailofbits/trailmark/skills/mermaid-to-proverif/SKILL.md)** — Translate Mermaid diagrams to ProVerif `.pv`.
- **[genotoxic](references/trailofbits/trailmark/skills/genotoxic/SKILL.md)** — Graph-informed mutation testing triage.
- **[vector-forge](references/trailofbits/trailmark/skills/vector-forge/SKILL.md)** — Mutation-driven crypto test vectors.

### Smart Contract Security (12 skills)
- **[entry-point-analyzer](references/trailofbits/entry-point-analyzer/skills/entry-point-analyzer/SKILL.md)** — Map state-changing contract entry points.
- **[audit-prep-assistant](references/trailofbits/building-secure-contracts/skills/audit-prep-assistant/SKILL.md)** — Audit-prep checklist and static scans.
- **[code-maturity-assessor](references/trailofbits/building-secure-contracts/skills/code-maturity-assessor/SKILL.md)** — 9-category maturity assessment.
- **[guidelines-advisor](references/trailofbits/building-secure-contracts/skills/guidelines-advisor/SKILL.md)** — Best-practices advisor and spec gen.
- **[secure-workflow-guide](references/trailofbits/building-secure-contracts/skills/secure-workflow-guide/SKILL.md)** — 5-step workflow (Slither, upgradeability).
- **[token-integration-analyzer](references/trailofbits/building-secure-contracts/skills/token-integration-analyzer/SKILL.md)** — Token integration checklist audit.
- **[algorand-vulnerability-scanner](references/trailofbits/building-secure-contracts/skills/algorand-vulnerability-scanner/SKILL.md)** — Algorand (11 checks).
- **[cairo-vulnerability-scanner](references/trailofbits/building-secure-contracts/skills/cairo-vulnerability-scanner/SKILL.md)** — Cairo/StarkNet (6 checks).
- **[cosmos-vulnerability-scanner](references/trailofbits/building-secure-contracts/skills/cosmos-vulnerability-scanner/SKILL.md)** — Cosmos SDK/CosmWasm checks.
- **[solana-vulnerability-scanner](references/trailofbits/building-secure-contracts/skills/solana-vulnerability-scanner/SKILL.md)** — Solana CPI/PDA/signer checks.
- **[substrate-vulnerability-scanner](references/trailofbits/building-secure-contracts/skills/substrate-vulnerability-scanner/SKILL.md)** — Substrate/Polkadot (7 checks).
- **[ton-vulnerability-scanner](references/trailofbits/building-secure-contracts/skills/ton-vulnerability-scanner/SKILL.md)** — TON contract (3 checks).

### Dev Environment & GitHub Hygiene
- **[devcontainer-setup](references/trailofbits/devcontainer-setup/skills/devcontainer-setup/SKILL.md)** — Devcontainers for Python/Node/Rust/Go.
- **[open-sourcing](references/trailofbits/open-sourcing/skills/open-sourcing/SKILL.md)** — Prepare repos for public open-source release.
- **[gh-cli](references/trailofbits/gh-cli/skills/gh-cli/SKILL.md)** — Authenticated `gh` CLI workflows over raw fetch.
- **[github-triage](references/trailofbits/github-triage/skills/github-triage/SKILL.md)** — Triage open GitHub issues and PRs.

## Part C — Docker, Compose, Sandboxes & Agents (`docker/skills` — 11 skills, Apache-2.0)

- **[docker-project-foundations](references/docker/docker-project-foundations/SKILL.md)** — Initialize and Dockerize projects cleanly.
- **[docker-build-strategies](references/docker/docker-build-strategies/SKILL.md)** — Multi-stage Dockerfiles, caching, image optimization.
- **[docker-compose-patterns](references/docker/docker-compose-patterns/SKILL.md)** — Author, modify, and debug Docker Compose stacks.
- **[docker-destructive-guardrails](references/docker/docker-destructive-guardrails/SKILL.md)** — Confirmation guardrails before destructive Docker commands.
- **[docker-docs](references/docker/docker-docs/SKILL.md)** — Answer Docker questions from current official docs.
- **[docker-agent-config](references/docker/docker-agent-config/SKILL.md)** — Author `agent.yaml` configs for Docker Agent.
- **[docker-agent-run](references/docker/docker-agent-run/SKILL.md)** — Run Docker Agents with safety/approval modes.
- **[docker-agent-deploy](references/docker/docker-agent-deploy/SKILL.md)** — Expose Docker Agents via MCP, HTTP, A2A, ACP.
- **[docker-sandboxes-kits](references/docker/docker-sandboxes-kits/SKILL.md)** — Docker Sandboxes (`sbx`) kits and custom templates.
- **[docker-sandboxes-lifecycle](references/docker/docker-sandboxes-lifecycle/SKILL.md)** — Create, attach, list, stop, and remove sandboxes.
- **[docker-sandboxes-network-credentials](references/docker/docker-sandboxes-network-credentials/SKILL.md)** — Configure sandbox egress and credential isolation.

## Part D — Superpowers Methodology (`obra/superpowers` — Install Separately, NOT Bundled)

[obra/superpowers](https://github.com/obra/superpowers) (MIT License) is a complete software development methodology by Jesse Vincent / Prime Radiant that ships as a native Antigravity plugin (`using-superpowers` bootstrap). It is **not** copied here; install or update it directly:

```bash
agy plugin install https://github.com/obra/superpowers
```

**Provides:** `brainstorming`, `writing-plans`, `using-git-worktrees`, `subagent-driven-development`, `executing-plans`, `dispatching-parallel-agents`, `test-driven-development` (strict RED-GREEN-REFACTOR), `systematic-debugging` (4-phase root-cause tracing), `verification-before-completion`, `diagnosing-superpowers`, `requesting-code-review`, `receiving-code-review`, `finishing-a-development-branch`, `writing-skills`, and `using-superpowers`.

## Licensing & Attribution

- **Addy Osmani Agent Skills** (`references/addyosmani/`): MIT License ([LICENSE](references/addyosmani/LICENSE)) — https://github.com/addyosmani/agent-skills
- **Trail of Bits Skills** (`references/trailofbits/`): CC-BY-SA-4.0 ([LICENSE](references/trailofbits/LICENSE)) — https://github.com/trailofbits/skills (adaptations must be shared under CC-BY-SA-4.0 with attribution).
- **Docker Skills** (`references/docker/`): Apache-2.0 ([LICENSE](references/docker/LICENSE)) — https://github.com/docker/skills
- **Superpowers**: Not bundled; MIT License — https://github.com/obra/superpowers

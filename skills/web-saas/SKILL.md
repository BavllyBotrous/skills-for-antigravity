---
name: web-saas
description: "Full-stack Web & SaaS engineering router (68 sub-skills): Vercel/React/Next.js performance & UI audits, Supabase & Postgres best practices, Firebase (Auth, Firestore, App Hosting, Data Connect, Security Rules), Cloudflare (Workers, Durable Objects, Agents SDK, Turnstile, Next.js on CF), Stripe & Metronome billing, Egypt Payments (Paymob & FawryPay), browser-use automation (5 skills; x402 excluded), shadcn/ui components, plus external link to Better Auth."
---

# Web & SaaS Engineering Skills Router

Unified full-stack Web & SaaS engineering catalog combining **67 official upstream skills** (Vercel Labs, Supabase, Firebase, Cloudflare, Stripe, Browser Use, shadcn/ui) plus **1 Egypt Payments playbook** (Paymob & FawryPay) — **68 bundled sub-skills**.

## How to Use

Load the matching playbook from `references/<provider>/<skill>/SKILL.md` based on the task domain:
- **React / Next.js / Vercel optimization & UI audits** -> Part A (`references/vercel-labs/`). For standard Vercel preview/production deployments, use the bundled **[vercel-deploy](../openai-skills/references/curated/vercel-deploy/SKILL.md)** skill.
- **Postgres & Supabase (Auth, RLS, Edge Functions, Realtime, Storage)** -> Part B (`references/supabase/`).
- **Firebase (Auth, Firestore, Security Rules, App Hosting, Data Connect, SSR, Crashlytics, Analytics)** -> Part C (`references/firebase/`).
- **Cloudflare (Workers, Durable Objects, Agents SDK, Wrangler/`cf`, Turnstile, Email, Next.js/Frameworks on CF)** -> Part D (`references/cloudflare/`). For general Cloudflare deployment workflows, also see **[cloudflare-deploy](../openai-skills/references/curated/cloudflare-deploy/SKILL.md)**.
- **Global Payments, Subscriptions, Connect & Usage Billing (Stripe & Metronome)** -> Part E (`references/stripe/`).
- **Egypt Local Payments (Paymob Intention API / HMAC-SHA512 & FawryPay Express/Server APIs / SHA-256)** -> Part F (`references/egypt-payments/`).
- **Browser Automation & Web QA (`browser-use`)** -> Part G (`references/browser-use/`). **NEVER use the user's real Chrome profile or logged-in sessions without asking first.**
- **shadcn/ui Components & Design Systems** -> Part H (`references/shadcn/`).
- **Authentication (Better Auth)** -> See External Reference (not bundled due to missing upstream license).

---

## Part A — Vercel Labs & React Engineering (`vercel-labs/agent-skills` — 8 skills, MIT)

License & attribution: [references/vercel-labs/LICENSE](references/vercel-labs/LICENSE). *(Note: `deploy-to-vercel` is deduplicated in favor of [vercel-deploy](../openai-skills/references/curated/vercel-deploy/SKILL.md).)*

- **[composition-patterns](references/vercel-labs/composition-patterns/SKILL.md)** — React composition patterns that scale when refactoring complex component APIs.
- **[react-best-practices](references/vercel-labs/react-best-practices/SKILL.md)** — React and Next.js performance optimization guidelines from Vercel Engineering.
- **[react-native-skills](references/vercel-labs/react-native-skills/SKILL.md)** — React Native and Expo best practices for building performant mobile apps.
- **[react-view-transitions](references/vercel-labs/react-view-transitions/SKILL.md)** — Implement smooth animations using React's View Transition API (`<ViewTransition>`, `addTransitionType`).
- **[vercel-cli-with-tokens](references/vercel-labs/vercel-cli-with-tokens/SKILL.md)** — Deploy and manage Vercel projects using token-based CLI authentication (CI/non-interactive).
- **[vercel-optimize](references/vercel-labs/vercel-optimize/SKILL.md)** — Audit Vercel cost and performance on deployed Next.js, SvelteKit, Nuxt, and Astro projects.
- **[web-design-guidelines](references/vercel-labs/web-design-guidelines/SKILL.md)** — Review UI code for Web Interface Guidelines, accessibility, and UX compliance.
- **[writing-guidelines](references/vercel-labs/writing-guidelines/SKILL.md)** — Review technical documentation and prose for Writing Guidelines compliance.

---

## Part B — Supabase & Postgres (`supabase/agent-skills` — 2 skills, MIT)

License & attribution: [references/supabase/LICENSE](references/supabase/LICENSE).

- **[supabase](references/supabase/supabase/SKILL.md)** — Use for any Supabase task: Database, Auth, RLS, Edge Functions, Realtime, Storage, Vectors, Cron, and Queues.
- **[supabase-postgres-best-practices](references/supabase/supabase-postgres-best-practices/SKILL.md)** — Postgres indexing, query tuning, schema design, and concurrency best practices for Postgres anywhere.

---

## Part C — Firebase (`firebase/agent-skills` — 15 skills, Apache-2.0)

License & attribution: [references/firebase/LICENSE](references/firebase/LICENSE).

- **[extension-to-functions-codebase](references/firebase/extension-to-functions-codebase/SKILL.md)** — Convert an installed Firebase Extension into a standalone Cloud Functions codebase or npm package.
- **[firebase-ai-logic-basics](references/firebase/firebase-ai-logic-basics/SKILL.md)** — Integrate Firebase AI Logic to call Gemini models from Web, Flutter, Android, and iOS apps.
- **[firebase-analytics](references/firebase/firebase-analytics/SKILL.md)** — Set up Google Analytics for Firebase (GA4F), SDK initialization, screen tracking, and event logging.
- **[firebase-app-hosting-basics](references/firebase/firebase-app-hosting-basics/SKILL.md)** — Deploy and manage SSR full-stack web apps (Next.js, Angular) on Firebase App Hosting.
- **[firebase-auth-basics](references/firebase/firebase-auth-basics/SKILL.md)** — Set up Firebase Authentication for user sign-in, session management, and secure access.
- **[firebase-basics](references/firebase/firebase-basics/SKILL.md)** — Foundational Firebase CLI setup, login (`--no-localhost`), and project initialization.
- **[firebase-crashlytics](references/firebase/firebase-crashlytics/SKILL.md)** — Provision and configure Firebase Crashlytics on Android, iOS, and Web.
- **[firebase-data-connect-basics](references/firebase/firebase-data-connect-basics/SKILL.md)** — Build and deploy Firebase Data Connect (SQL Connect) PostgreSQL backends securely.
- **[firebase-firestore](references/firebase/firebase-firestore/SKILL.md)** — Data modeling, querying, indexes, and configuration for Cloud Firestore.
- **[firebase-hosting-basics](references/firebase/firebase-hosting-basics/SKILL.md)** — Deploy classic Firebase Hosting for static sites, SPAs, and microservices.
- **[firebase-remote-config-basics](references/firebase/firebase-remote-config-basics/SKILL.md)** — Manage Firebase Remote Config templates, feature flags, and loading strategies.
- **[firebase-security-rules-auditor](references/firebase/firebase-security-rules-auditor/SKILL.md)** — Audit Firestore and Cloud Storage security rules for privilege escalation and bypasses.
- **[firebase-ssr](references/firebase/firebase-ssr/SKILL.md)** — Use the Firebase JS SDK safely in SSR with per-request isolation and client hydration.
- **[firestore-rules-creation](references/firebase/firestore-rules-creation/SKILL.md)** — Design, author, and harden production Cloud Firestore Security Rules (`firestore.rules`).
- **[xcode-project-setup](references/firebase/xcode-project-setup/SKILL.md)** — Safely modify Xcode `.pbxproj` files to add Swift Packages and link files for iOS apps.

---

## Part D — Cloudflare (`cloudflare/skills` — 25 skills, Apache-2.0)

License & attribution: [references/cloudflare/LICENSE](references/cloudflare/LICENSE).

- **[agents-sdk](references/cloudflare/agents-sdk/SKILL.md)** — Build, debug, or review Cloudflare Agents SDK applications (`agents` package).
- **[artifacts](references/cloudflare/artifacts/SKILL.md)** — Use Cloudflare Artifacts Git-compatible versioned storage from Workers, REST API, or Git clients.
- **[basin](references/cloudflare/basin/SKILL.md)** — Build and troubleshoot Cloudflare Basin analytics workflows (Pipelines, Catalog, Basin SQL, R2 Iceberg).
- **[cf-cli](references/cloudflare/cf-cli/SKILL.md)** — Use Cloudflare's official `cf` CLI (1.0 GA) for new and existing Cloudflare projects.
- **[cloudflare](references/cloudflare/cloudflare/SKILL.md)** — Discover and choose Cloudflare products for apps, APIs, AI agents, storage, networking, and security.
- **[cloudflare-app-bootstrap](references/cloudflare/cloudflare-app-bootstrap/SKILL.md)** — Bootstrap a Cloudflare Workers app to a working local request with bindings, secrets, and data.
- **[cloudflare-email-service](references/cloudflare/cloudflare-email-service/SKILL.md)** — Implement or troubleshoot Cloudflare Email Sending and Email Routing.
- **[cloudflare-one](references/cloudflare/cloudflare-one/SKILL.md)** — Design, configure, and troubleshoot Cloudflare One Zero Trust and SASE deployments.
- **[cloudflare-one-migrations](references/cloudflare/cloudflare-one-migrations/SKILL.md)** — Assess and plan migrations from existing VPN, SWG, or SASE platforms to Cloudflare One.
- **[durable-objects](references/cloudflare/durable-objects/SKILL.md)** — Build, debug, or review Cloudflare Durable Objects for persistent state and coordination.
- **[flagship](references/cloudflare/flagship/SKILL.md)** — Use Cloudflare Flagship feature flags from Workers, OpenFeature SDKs, or Wrangler.
- **[frameworks-on-cloudflare](references/cloudflare/frameworks-on-cloudflare/SKILL.md)** — Build, migrate, and deploy Astro, SvelteKit, React Router, and other frameworks on Workers.
- **[gateway-workers](references/cloudflare/gateway-workers/SKILL.md)** — Build and debug Cloudflare Workers invoked by Gateway HTTP Forward policies.
- **[k2](references/cloudflare/k2/SKILL.md)** — Build and troubleshoot Cloudflare K2 / K2 Streams durable logs.
- **[nextjs-on-cloudflare](references/cloudflare/nextjs-on-cloudflare/SKILL.md)** — Build, migrate, and deploy Next.js apps on Cloudflare Workers.
- **[programmable-flow-protection](references/cloudflare/programmable-flow-protection/SKILL.md)** — Write, verify, and deploy Cloudflare Programmable Flow Protection (eBPF/UDP) programs.
- **[sandbox-migrate-to-next](references/cloudflare/sandbox-migrate-to-next/SKILL.md)** — Migrate Cloudflare Sandbox apps from stable `@cloudflare/sandbox` to `@cloudflare/sandbox@next`.
- **[sandbox-next](references/cloudflare/sandbox-next/SKILL.md)** — Build or maintain Cloudflare Sandbox apps on `@cloudflare/sandbox@next` (SDK 1.0 preview).
- **[sandbox-stable](references/cloudflare/sandbox-stable/SKILL.md)** — Build or maintain Cloudflare Sandbox apps on stable `@cloudflare/sandbox`.
- **[turnstile-spin](references/cloudflare/turnstile-spin/SKILL.md)** — Set up, repair, or migrate Cloudflare Turnstile bot verification (frontend + server Siteverify).
- **[web-perf](references/cloudflare/web-perf/SKILL.md)** — Audit and optimize website loading, Core Web Vitals, and Lighthouse performance scores.
- **[workers-best-practices](references/cloudflare/workers-best-practices/SKILL.md)** — Production best practices for writing, reviewing, and configuring Cloudflare Workers.
- **[workers-development](references/cloudflare/workers-development/SKILL.md)** — Run, inspect, and debug Workers locally with `cf dev`, `wrangler dev`, or Cloudflare Vite plugin.
- **[workers-profiling](references/cloudflare/workers-profiling/SKILL.md)** — Profile and debug CPU and memory allocation in deployed Workers and Durable Objects.
- **[wrangler](references/cloudflare/wrangler/SKILL.md)** — Run or troubleshoot Wrangler CLI commands in projects using `wrangler.jsonc`/`wrangler.toml`.

---

## Part E — Stripe & Metronome Billing (`stripe/ai` — 11 skills, MIT)

License & attribution: [references/stripe/LICENSE](references/stripe/LICENSE).

- **[connect-recommend](references/stripe/connect-recommend/SKILL.md)** — Recommend Stripe Connect configuration, charge patterns, and Dashboard setup.
- **[connect-required-verification-information](references/stripe/connect-required-verification-information/SKILL.md)** — Determine KYC, onboarding, and verification requirements for Stripe Connect accounts.
- **[metronome](references/stripe/metronome/SKILL.md)** — Guide Metronome usage-based billing: event ingestion, billable metrics, and rate cards.
- **[stripe-apps](references/stripe/stripe-apps/SKILL.md)** — Build, modify, or review Stripe Apps and Dashboard UI extensions.
- **[stripe-best-practices](references/stripe/stripe-best-practices/SKILL.md)** — Stripe integration best practices across sandboxes, API design, webhooks, and checkout.
- **[stripe-bfcm-dashboard](references/stripe/stripe-bfcm-dashboard/SKILL.md)** — Build a BFCM payments, customers, and recurring revenue dashboard via Stripe MCP.
- **[stripe-directory](references/stripe/stripe-directory/SKILL.md)** — Identify external providers/merchants and resolve how to engage or pay them.
- **[stripe-docs](references/stripe/stripe-docs/SKILL.md)** — Search and look up official Stripe documentation and API reference.
- **[stripe-implementation-planner](references/stripe/stripe-implementation-planner/SKILL.md)** — Plan Stripe product selection and integration architecture for new or expanding setups.
- **[stripe-pay](references/stripe/stripe-pay/SKILL.md)** — Send funds or transfer money to another Stripe business or Stripe Profile handle.
- **[stripe-projects](references/stripe/stripe-projects/SKILL.md)** — Provision infrastructure or third-party services through Stripe MCP or Stripe CLI.

---

## Part F — Egypt Local Payments (`egypt-payments` — 1 skill, Official-Docs Verified)

- **[egypt-payments](references/egypt-payments/SKILL.md)** — Integrate **Paymob** (Intention API, Unified Checkout, Pixel, Mobile Wallets, Kiosk, BNPL, HMAC-SHA512 callbacks) and **FawryPay** (Express Checkout, Server-Side Charge API, 3DS Card, myFawry, PayAtFawry reference numbers, SHA-256 signatures, Server Notification V2 & Get Payment Status V2).

---

## Part G — Browser Automation & Web QA (`browser-use/browser-use` — 5 skills, MIT)

License & attribution: [references/browser-use/LICENSE](references/browser-use/LICENSE). *(Skills only; `x402` excluded.)*

> **Mandatory Privacy & Billing Guardrails (`browser-use`)**
> 1. **Never use the user's real Chrome profile or logged-in sessions without asking first.** Always default to an isolated browser session.
> 2. **`cloud` and `remote-browser` are optional paid external services** — use them **only** if the user explicitly asks.

- **[browser-use](references/browser-use/browser-use/SKILL.md)** — Direct browser control via CDP for automation, scraping, testing, screenshots, and web interaction.
- **[open-source](references/browser-use/open-source/SKILL.md)** — Open-source `browser-use` Python library for local autonomous browser agents.
- **[qa](references/browser-use/qa/SKILL.md)** — QA-test a website or web app and return a 1–5 evidence-backed quality score (`references/browser-use-v2.md`, `references/methodology.md`).
- **[cloud](references/browser-use/cloud/SKILL.md)** *(optional: paid external service, use only if explicitly asked)* — Browser Use Cloud hosted API/SDK (V4) stealth cloud browsers and hosted agent runs.
- **[remote-browser](references/browser-use/remote-browser/SKILL.md)** *(optional: paid external service, use only if explicitly asked)* — Control an isolated Browser Use Cloud browser from a sandboxed machine via CLI.

---

## Part H — shadcn/ui Components (`shadcn-ui/ui` — 1 skill, MIT)

License & attribution: [references/shadcn/LICENSE.md](references/shadcn/LICENSE.md).

- **[shadcn](references/shadcn/shadcn/SKILL.md)** — Manage shadcn/ui components and projects: CLI, registries, styling, composition, forms, icons, Base vs. Radix rules, MCP, and design-system workflows (`rules/`, `cli.md`, `customization.md`, `design-system.md`, `mcp.md`, `registry.md`).

---

## External Reference (Not Bundled)

- **Better Auth Skills** — https://github.com/better-auth/skills *(Not copied into this repository because the upstream repository has no `LICENSE` file or license declaration; refer to it directly for Better Auth `create-auth`, `best-practices`, `emailAndPassword`, `organization`, `twoFactor`, and `security` guidance.)*

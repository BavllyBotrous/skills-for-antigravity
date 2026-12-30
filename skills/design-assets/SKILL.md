---
name: design-assets
description: "Web design assets, HTML slide decks, and UI motion router (3 bundled skills): favicons/PWA icons/Open Graph images (web-asset-generator), zero-dependency animated HTML presentations & PPTX conversion (frontend-slides), and UI animation choreography/springs/gestures/curve fitting (ui-animation)."
---

# Design Assets, Slides & UI Motion Router (`design-assets`)

Unified router combining **3 bundled sub-skills** for web brand assets, interactive HTML slide decks, and production UI motion craft:
- **Web Asset Generator** (`alonw0/web-asset-generator`, MIT — **1 skill**)
- **Frontend Slides** (`zarazhangrui/frontend-slides`, MIT — **1 skill**)
- **UI Animation** (`mblode/agent-skills`, `ui-animation` only, MIT — **1 skill**)

## Quick Routing

| Task | Load Sub-Skill |
| :--- | :--- |
| Favicons (`favicon.ico`, PNGs), PWA app icons, Open Graph / Twitter social cards, HTML meta tags | **[web-asset-generator](references/web-asset-generator/SKILL.md)** |
| Zero-dependency animated HTML presentations, visual style presets, PPT/PPTX-to-web conversion | **[frontend-slides](references/frontend-slides/SKILL.md)** |
| UI motion choreography, springs, gestures, scroll effects, clip-path/SVG motion, curve fitting & reviews | **[ui-animation](references/ui-animation/SKILL.md)** |

---

## Part A — Web Asset Generator (`alonw0/web-asset-generator` — 1 skill, MIT)

License & attribution: [LICENSE](references/web-asset-generator/LICENSE). *(Demo video `demo.mp4` excluded; skill, specifications, and Python helper scripts retained.)*

- **[web-asset-generator](references/web-asset-generator/SKILL.md)** — Generate favicons, PWA app icons, and Open Graph / social media meta images from logos, text, or emojis, with validation (`references/specifications.md`, `scripts/`).

---

## Part B — Frontend Slides (`zarazhangrui/frontend-slides` — 1 skill, MIT)

License & attribution: [LICENSE](references/frontend-slides/LICENSE).

> **Mandatory Deployment Guardrail (`frontend-slides/scripts/deploy.sh`)**
> - `references/frontend-slides/scripts/deploy.sh` publishes slides to a **public Vercel URL** and **may install the Vercel CLI globally** (`npm install -g vercel`).
> - **NEVER run `deploy.sh` without the user's explicit approval, and NEVER run it for private or confidential content.**

- **[frontend-slides](references/frontend-slides/SKILL.md)** — Create zero-dependency, animation-rich 16:9 HTML presentations from scratch or by converting PowerPoint (`.ppt`/`.pptx`) files, with `STYLE_PRESETS.md`, `animation-patterns.md`, `viewport-base.css`, 34 `bold-template-pack/` themes, and export/deploy scripts.

---

## Part C — UI Animation (`mblode/agent-skills`, `ui-animation` only — 1 skill, MIT)

License & attribution: [LICENSE.md](references/ui-animation/LICENSE.md). *(Only `skills/ui-animation/` is bundled from `mblode/agent-skills`.)*

- **[ui-animation](references/ui-animation/SKILL.md)** — Build, review, and measure UI motion: springs, gestures, scroll animations, choreography, clip-path & SVG animation, interface SFX, performance deep-dives, and frame-extraction / curve-fitting scripts (`references/`, `scripts/`).

---

## Licensing & Attribution

- **web-asset-generator** (`https://github.com/alonw0/web-asset-generator`): MIT License ([LICENSE](references/web-asset-generator/LICENSE)).
- **frontend-slides** (`https://github.com/zarazhangrui/frontend-slides`): MIT License ([LICENSE](references/frontend-slides/LICENSE)).
- **mblode/agent-skills (`ui-animation`)** (`https://github.com/mblode/agent-skills`): MIT License ([LICENSE.md](references/ui-animation/LICENSE.md)).

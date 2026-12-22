# Free Frontend Libraries — Licence and Stack Guide

This repository is about free **APIs**. The projects below are **frontend
libraries and component registries, not APIs**, so they are documented here
only to prevent category confusion when choosing what to add to a website.
Nothing on this page is a claim that ToolJet Hub uses these libraries in
production; check each project's own licence before reuse, because free and
paid tiers often sit side by side.

Checked 2026-12-22.

## Licence table

| Project | What it is | Free part | Paid / proprietary part — do not copy | Stack needed | Fits WordPress / plain HTML? |
|---|---|---|---|---|---|
| [anime.js](https://github.com/juliangarnier/anime) | Vanilla JavaScript animation engine for CSS, SVG, DOM and JS objects | MIT licence, free | None known | Plain JS; no build step required | Yes — the only direct fit on this list |
| [Motion](https://github.com/motiondivision/motion) (Motion.dev) | Animation library, strongest with React; also Vue and plain JS | Core library MIT, free | Motion+ is a paid add-on | React for the full experience | Possible in plain JS, but it overlaps anime.js — pick one engine per surface, never both |
| [KokonutUI](https://github.com/kokonut-labs/kokonutui) | Copy-paste UI components, strongest for AI-chat interfaces | Free registry components MIT | **Kokonut Pro is paid and is not MIT — never copy Pro components** | React + Tailwind + shadcn | No — pattern reference only unless the site is rebuilt in React |
| [Bklit UI](https://github.com/bklit/bklit-ui) | Animated React chart components via a shadcn registry | Chart components MIT | **Bklit Studio is proprietary — do not copy Studio** | React + Tailwind + shadcn | No — chart-pattern reference only |
| Manus.ai | Paid autonomous AI agent service (SaaS) | Limited free-tier credits only | Paid plans; no free API to embed | Hosted service, nothing to install | No — benchmark/competitor reference only, never give it accounts, secrets or customer data |

## Rules that follow from the table

1. **One animation engine per surface.** anime.js for vanilla/WordPress
   pages, Motion for a React app, plain CSS for simple hover/fade effects.
   Loading two engines for the same job wastes bytes and invites conflicts.
2. **Free tier is not the whole product.** Kokonut Pro, Bklit Studio and
   Motion+ are paid/proprietary. Copying from a paid tier because the free
   tier is MIT is a licence violation.
3. **A paid agent SaaS is not a free API.** Manus.ai-style services are
   useful benchmarks for workflow ideas (task breakdown, deliverable-first
   output), written up in your own words. They do not belong in a free-API
   registry and must never receive credentials or customer data.
4. **Animation must not hurt the page.** Pin the library version, animate
   `transform`/`opacity` only, reserve space so nothing shifts (no CLS),
   and respect `prefers-reduced-motion`.
5. **Verify before reuse.** Licences and pricing change. Re-check the
   upstream repository and pricing page on the day you adopt anything here,
   the same way this repo verifies free APIs — see
   [api-registry.md](api-registry.md) and [rejected-apis.md](rejected-apis.md).

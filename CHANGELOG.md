# Changelog

## 2026-12-22
- Added `docs/free-frontend-libraries.md`: licence/stack table for anime.js, Motion, KokonutUI, Bklit UI and Manus.ai, clearly labelled as libraries/registries or paid SaaS — not free APIs — with MIT vs paid Pro/Studio/Motion+ boundaries. Linked from README; verification script now checks it.

## 0.1.0 — 2026-12-16
Initial free release. Core registry locked from production use on ToolJet Hub (tooljethub.com, 200 free calculators):

- Currency FX: Currency-api (primary) + Frankfurter (fallback), 6-hour server-side cache.
- Gold/silver: Goldprice.dev (primary) + KmalServico (fallback, free status **UNVERIFIED** and labelled as such), 1-hour cache.
- Pakistan rates (gold, USD/PKR, petrol): CROZAX, user-entered value as final fallback.
- Rules: one API + one fallback per type, server-side fetch + transient cache, no keys in code, API failure → user-entered value, honest source/timestamp badge, never invent rates.
- Rejected categories documented: crypto/weather/news, social OAuth, geocoding/IP lookup (privacy), session-cookie proxy APIs.
- Agent skills: `api-verification`, `fallback-caching`. Key-free cache-first example. Verification script with secret scan.

## 2026-12-16
Issue templates (bug/feature/config) and SVG social-preview/demo assets added.

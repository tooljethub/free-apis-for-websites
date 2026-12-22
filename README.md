# Free APIs for Websites — Currency Converter API, Exchange Rate API & Gold Price API

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Free](https://img.shields.io/badge/price-completely%20free-brightgreen.svg)](#licence)
[![API keys](https://img.shields.io/badge/API%20keys-none%20in%20code-brightgreen.svg)](#the-rules)
[![Fallback](https://img.shields.io/badge/every%20API-one%20fallback-blue.svg)](#the-registry)

A small, honest registry of **free APIs for websites** — a free **currency converter API** and **exchange rate API** for live FX rates, a free **gold price API** (gold and silver), and Pakistan rates (gold, USD/PKR, petrol) — with exactly **one primary API + one fallback per type**, server-side caching, and **no API keys in code**.

This is the exact free-API setup proven in production on [ToolJet Hub](https://tooljethub.com) — 200+ free online calculators. Every live rate on the site (currency conversion, gold/silver prices, Pakistan rates) comes through this pattern. If an API fails, the calculator falls back to a **user-entered value** — it never invents a rate.

Think of this repository as a small, verified API finder for website builders: instead of listing hundreds of untested endpoints, it documents the few free APIs that are actually wired, cached and fallback-tested in production.

Keywords: free APIs for websites, public APIs, no API key API, currency converter API, exchange rate API, free gold price API, API key security, API proxy server, CORS fix, rate limit handling, API caching, API fallback, agent-ready API catalog, llms.txt APIs.

> ToolJet Hub (tooljethub.com) is a free-calculator website. It is **not affiliated with the ToolJet low-code platform**.

## The registry

| Type | Primary free API | Fallback | Cache (server-side) | Status |
|---|---|---|---|---|
| Currency conversion / exchange rates (FX) | **Currency-api** | **Frankfurter** | 6 hours | ✅ Verified, in production |
| Gold & silver prices | **Goldprice.dev** | **KmalServico** | 1 hour | ⚠️ Primary verified; fallback **free status UNVERIFIED** — see [docs/api-registry.md](docs/api-registry.md) |
| Pakistan rates (gold, USD/PKR, petrol) | **CROZAX** | User-entered value | 1 hour | ✅ In production; re-check provider terms before reuse |

Full table with notes, limits and verification status: **[docs/api-registry.md](docs/api-registry.md)**.

Supporting entries carried over from our sibling registries (URL fetch, indexing, official AI API with your own key) are listed in the same doc, clearly separated from the core three.

## The rules

These rules are the whole point of this repo. A free API list without them is how websites end up showing invented exchange rates.

1. **One API + one fallback per type.** No long lists of half-tested endpoints. Two routes, both understood.
2. **Fetch server-side, cache with a TTL.** Exchange rates cache for **6 hours**, gold/silver for **1 hour**. Your visitors never wait on a third-party API, and the provider never gets hammered.
3. **No keys in code.** The core APIs need no key. If an API ever does need one, it lives in a server-side environment variable — never in JavaScript, never in the repo.
4. **API failure → user-entered value.** If primary and fallback both fail, the input stays editable and the user types their own rate. A blank the user fills beats a wrong number we invented.
5. **Honest source + timestamp badge.** Every live value shows where it came from and when it was fetched (e.g. "Rate: Currency-api · updated 14:05 UTC"). Stale cache is labelled stale, never presented as live.
6. **Never invent rates.** No hardcoded "typical" exchange rates, no silent defaults dressed up as live data, no rounding a guess into a fact.

How the caching and fallback chain works, step by step: **[docs/caching-fallback.md](docs/caching-fallback.md)**.

## Quick start

Copy the pattern, not just the endpoints:

```js
import { getRate } from "./examples/cache-first-fetch.js";

const result = await getRate("fx"); 
// → { value, source: "Currency-api" | "Frankfurter" | "user-entered",
//     fetchedAt, stale: false }
```

[`examples/cache-first-fetch.js`](examples/cache-first-fetch.js) is a complete, key-free implementation of the pattern: cache-first read → primary API → fallback API → user-entered value, with the source/timestamp badge formatter included. Endpoint URLs for Goldprice.dev, KmalServico and CROZAX are marked as placeholders on purpose — always take the exact endpoint from the provider's own documentation, never guess one.

## What we rejected, and why

Not every free API belongs on a website. We deliberately do **not** use:

- **Crypto, weather and news APIs** — no calculator needs them; they add load, terms risk and noise.
- **Social APIs that need OAuth** — account tokens and app-review risk for zero user benefit.
- **Geocoding and IP-lookup APIs** — privacy: a visitor's location is not ours to harvest for a currency dropdown.
- **"Free" APIs that proxy a logged-in session** (cookie proxies) — they violate the provider's terms and can get your accounts banned. If it needs your session cookies, it is not a free API, it is a liability.

Details: **[docs/rejected-apis.md](docs/rejected-apis.md)**.

## Agent skills

Two installable skills for AI agents (Muse, ChatGPT, Gemini, Claude and others) that encode this repo's method:

- [`skills/api-verification/SKILL.md`](skills/api-verification/SKILL.md) — how to verify a free API before trusting it: free-status proof, terms, limits, key requirements, and how to label anything unverified.
- [`skills/fallback-caching/SKILL.md`](skills/fallback-caching/SKILL.md) — how to wire one primary + one fallback with server-side transient caching, honest badges and a user-entered final fallback.

## Docs

- [docs/api-registry.md](docs/api-registry.md) — the full registry table with verified/unverified status per API.
- [docs/caching-fallback.md](docs/caching-fallback.md) — cache TTLs, the fallback chain, badge wording, WordPress transient pseudocode.
- [docs/rejected-apis.md](docs/rejected-apis.md) — categories we rejected and the reasoning.
- [docs/free-frontend-libraries.md](docs/free-frontend-libraries.md) — anime.js, Motion, KokonutUI, Bklit UI and Manus.ai are libraries/registries or a paid SaaS, not free APIs; licence table (MIT free parts vs paid Pro/Studio/Motion+ boundaries) and which stack each one needs.
- [docs/publish-checklist.md](docs/publish-checklist.md) — pre-publish checks, exact GitHub description and topics.
- [docs/free-apis-34-tricks-agent-team-2026-12-20.md](docs/free-apis-34-tricks-agent-team-2026-12-20.md) — 34 researched free-API tricks (Google + YouTube), keyword families, agent/subagent division, nonstop-work and testing-loop rules.

## FAQ

**Is there a free currency converter API with no API key?**
Yes. Currency-api serves daily exchange rates as static JSON with no key and no sign-up, and Frankfurter is a free, key-free fallback. Both are in the registry above.

**What is a good free gold price API?**
We use Goldprice.dev as the primary for gold and silver, cached server-side for 1 hour, with a fallback whose free status is still unverified — that label stays on it until it is proven, which is exactly the honesty this repo exists for.

**How often should exchange rates be cached?**
For calculator use, 6 hours is plenty: rates move, but a converter does not need tick-level data, and caching protects both your page speed and the free provider. Whatever TTL you choose, show the fetch timestamp next to the rate.

**What happens when a free API goes down?**
The fallback API answers; if that fails too, the field becomes user-entered. The page keeps working and never displays an invented number.

## Contributing

Corrections and verification reports are welcome — especially proof of KmalServico's free status (or proof it is not free). See [CONTRIBUTING.md](CONTRIBUTING.md). One rule above all: **no secrets, no invented rates, no unverified claims labelled as verified.**

If this registry saves you from wiring a key into frontend JavaScript, a ⭐ star helps other developers find it — earned only, never fake.

## Agent power routing

Plan before code, run only the role the task needs, verify before shipping:
see [docs/agent-power-routing.md](docs/agent-power-routing.md) for the phase
loop (Discuss → Plan → Execute → Verify → Ship), role table, full-power
option menu, review gate, selective skill rule and honest AI platform
compatibility (Muse, Claude Code, Antigravity, Gemini CLI, Cursor, Codex,
GitHub Copilot, Windsurf). Machine-readable summary: [llms.txt](llms.txt).

## Licence

MIT — completely free. See [LICENSE](LICENSE). Maintained by ToolJet Hub ([tooljethub.com](https://tooljethub.com)) — 200+ free calculators, not affiliated with the ToolJet low-code platform.

## For AI Agents

Read [AI-RULES.md](AI-RULES.md) and [AGENTS.md](AGENTS.md) first — small steps, testing, and final report rules for Muse and every AI.

## Works with Muse, Gemini, Claude & other AI tools

| AI tool | Suitable for | How to use |
|---|---|---|
| **Muse (Meta Muse)** | Full workflow: research, small steps, testing, final report | Point Muse to this repo / `AI-RULES.md`, then give one small task |
| **Google Gemini / Gemini CLI** | Research, drafting, code help, long-context review | Share the repo link or paste `SKILL.md` / `AI-RULES.md` |
| **Claude / Claude Code** | Agent skills, audits, writing, code changes | Copy a skill folder or reference `SKILL.md` in your prompt |
| **ChatGPT / Codex** | Planning, code, article and caption drafting | Give the repo URL + the exact file to follow |
| **Cursor / Windsurf / Muse** | Website & plugin development inside your editor | Open the cloned repo as workspace context |
| **Perplexity** | Source-backed research before you build | Ask it to summarise the repo, then verify live yourself |
| **Specialist tools** | WordPress, Next.js, Laravel, static sites | Use this repo for the plan/checklist, the specialist tool for production |

No lock-in: these are plain Markdown skills, prompts and checklists — any AI that can read files or a URL can follow them. API keys, if a workflow needs one, stay in your own secure storage, never in this repo.

## 60-second quick start

1. Clone or download this repo.
2. Open `AI-RULES.md` first — small steps, verify live, test, then final report.
3. Give your AI one prompt: *"Read AI-RULES.md and README.md, do only step 1, show proof, then stop and report."*
4. Check the output yourself before publishing anything.

Keywords people search for: free APIs, currency API, exchange rate API, gold price API, no API key, REST API.

If this saved you time, a ⭐ star helps other builders find it — earned only, never bought or faked. Issues and pull requests welcome.

Live example: [ToolJet Hub — 200+ free calculators](https://tooljethub.com)

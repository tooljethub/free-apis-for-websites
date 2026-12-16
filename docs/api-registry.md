# Free API Registry — verified and unverified, labelled honestly

The locked registry behind [ToolJet Hub](https://tooljethub.com) (200 free calculators; not affiliated with the ToolJet low-code platform). One primary API + one fallback per type, fetched server-side, cached, no keys in code. If both routes fail, the value becomes **user-entered** — never invented.

**Status meanings**

- **Verified** — free status, limits and key requirements confirmed from the provider's own documentation and proven in production use.
- **UNVERIFIED** — in the registry as a candidate/fallback, but free status not yet proven from the provider's own docs. Anything labelled UNVERIFIED must not be described as "free" anywhere until the proof exists.
- **In production** — running live on tooljethub.com today. Production use does not by itself prove free status for *your* use; always re-check the provider's current terms before adopting an entry.

## Core registry

| # | Type | Role | API | Key required | Cache TTL | Status |
|---|---|---|---|---|---|---|
| 1 | Currency conversion / exchange rates (FX) | Primary | **Currency-api** | No | 6 hours | ✅ Verified — free, key-free, in production |
| 2 | Currency conversion / exchange rates (FX) | Fallback | **Frankfurter** | No | 6 hours | ✅ Verified — free, key-free, in production |
| 3 | Gold & silver prices | Primary | **Goldprice.dev** | Per provider docs | 1 hour | ✅ Verified as adopted primary, in production |
| 4 | Gold & silver prices | Fallback | **KmalServico** | Unknown | 1 hour | ⚠️ **UNVERIFIED** — free status not proven; do not call it free |
| 5 | Pakistan rates: gold, USD/PKR, petrol | Primary | **CROZAX** | Per provider docs | 1 hour | ✅ In production; re-check terms before reuse |
| 6 | Pakistan rates | Fallback | **User-entered value** | — | — | ✅ Always available; the honest final fallback |

### Notes per entry

**Currency-api (FX primary).** Serves daily exchange rates as static JSON over public CDNs — no sign-up, no API key, nothing to leak. Ideal for a currency converter: fetch server-side, cache 6 hours, show the fetch timestamp. Take the exact endpoint from the project's own documentation; do not guess URL shapes.

**Frankfurter (FX fallback).** Free, key-free exchange-rate API based on central-bank reference rates. Different source from the primary, which is the point of a fallback: one provider's outage or format change does not take your converter down.

**Goldprice.dev (gold/silver primary).** Live gold and silver prices for the gold/silver calculators, cached server-side for 1 hour. Daily-moving metal prices are always shown with source + timestamp; the field stays editable so a user with a local jeweller's rate can override.

**KmalServico (gold/silver fallback) — ⚠️ UNVERIFIED.** Listed as the fallback candidate, but its free status has **not** been verified from the provider's own pricing/terms. Until that proof exists: label it UNVERIFIED everywhere, do not describe it as a free API, and treat the user-entered value as the real final fallback. Verification reports (either way) are the most wanted contribution — see [../CONTRIBUTING.md](../CONTRIBUTING.md).

**CROZAX (Pakistan rates).** Pakistan-specific gold rate, USD/PKR and petrol prices — data global APIs do not carry well. Cached 1 hour, source + timestamp shown, user-entered fallback. Re-check the provider's current terms before adopting it on your own site.

## Supporting entries (from our sibling registries)

Kept consistent with the registries in our `free-calculator-widgets` and `seo-aeo-geo-agent-skills` repos. These support the website around the calculators; they are not part of the core rate registry.

| Type | Primary | Fallback | Status |
|---|---|---|---|
| URL fetch / link preview | Microlink | Direct fetch | Listed in sibling registries |
| Search indexing | IndexNow | Search Console / Bing Webmaster manual submission | Listed in sibling registries |
| AI features | Official Gemini API (your own key, server-side only) | Honest local fallback message | Key never in code or frontend; session-cookie proxy "free AI" APIs are rejected — see [rejected-apis.md](rejected-apis.md) |

## Registry rules (apply to every entry)

1. **One API + one fallback per type.** A third route replaces an existing one; it never just gets appended.
2. **Server-side fetch + transient cache.** FX 6 hours, gold/silver and Pakistan rates 1 hour. Browsers never call the provider directly.
3. **No keys in code.** Key-free preferred; if a key is unavoidable it lives in a server-side environment variable.
4. **Failure → user-entered value.** Both routes down means an editable field and an honest message, not a made-up number.
5. **Source + timestamp badge** on every live value; stale cache labelled stale.
6. **Never invent rates**, limits or uptime figures. Unproven = labelled UNVERIFIED.
7. **Status flips are changelog events.** Verified → removed, or UNVERIFIED → verified, both get a dated [../CHANGELOG.md](../CHANGELOG.md) entry with the evidence link.

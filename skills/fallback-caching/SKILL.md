---
name: fallback-caching
description: Wire one primary free API + one fallback with server-side transient caching, honest source/timestamp badges and a user-entered final fallback. Use when integrating live rates (currency, gold/silver, regional prices) into a website or calculator.
---

# Fallback & Caching

## Trigger

Use this skill when a website needs live external data (exchange rates, metal prices, regional rates) from free APIs, or when an existing integration calls a provider on every page view, hides its source, or breaks when the provider does.

## Principle

The visitor never waits on a third party, the provider never gets hammered, and the page never shows an invented number. Cache first, primary second, fallback third, user-entered last — with the source and timestamp always visible.

## Steps

1. **Pick the pair.** Exactly one primary + one fallback per data type, from a verified registry (see the `api-verification` skill). Different providers, so one outage cannot take both.
2. **Set the TTL by data type.** Currency FX: **6 hours**. Gold/silver: **1 hour**. Regional rates (e.g. Pakistan gold/USD-PKR/petrol): **1 hour**. Reference data does not need tick-level freshness.
3. **Fetch server-side only.** Browser reads your cached value. Keys, if any, live in server-side environment variables — never in code or frontend JavaScript.
4. **Cache value + metadata together.** `{ value, source, fetchedAt }` in a transient store (WordPress transient, Redis, file, memory map). Also keep a longer-lived "last known" copy for stale serving.
5. **Walk the chain on expiry:** fresh cache → primary API → fallback API → stale cache **labelled stale** → user-entered value. Treat parse errors and absurd values (zero, negative, non-numeric) as fetch failures and continue down the chain.
6. **Show the badge.** Every live value displays source + fetch time ("Rate: Currency-api · updated 14:05 UTC"). Fallback and stale states are named, not hidden. User-entered state says so.
7. **Keep the field editable.** Even with a live value, the user can override with their own rate (local jeweller, bank rate). Live data assists; it does not lock.
8. **Avoid stampedes.** On an expired cache, one request fetches while others get stale — visitor traffic must never multiply into provider traffic.

## Guardrails

- Never invent a rate: no hardcoded "typical" defaults presented as live, no silent substitution.
- Never present stale cache as live; the stale label is mandatory.
- No keys in code; run a secret scan (file + line only) before every push.
- An UNVERIFIED fallback does not count as the safety net — the user-entered value does.

## Verification

- [ ] Primary blocked → fallback answers, badge names the fallback.
- [ ] Both blocked, stale cache present → stale served and labelled stale.
- [ ] Both blocked, no cache → user-entered field with honest message, no invented default.
- [ ] Cache TTLs correct per type (FX 6h, metals/regional 1h); repeat visits do not re-fetch.
- [ ] Badge shows source + timestamp in every state.

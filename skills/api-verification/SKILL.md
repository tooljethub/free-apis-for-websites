---
name: api-verification
description: Verify a free API before trusting it on a website — prove free status from the provider's own docs, check limits and key requirements, label anything unproven UNVERIFIED, and reject privacy/account-risk categories. Use when adding, replacing or re-checking an entry in a free-API registry.
---

# API Verification

## Trigger

Use this skill whenever a free API is proposed for a website, an existing registry entry needs re-checking, or someone claims an API is "free" and wants it wired in.

## Principle

"Free" is a claim that needs evidence, not a vibe. An API is verified-free only when the provider's own documentation proves it. Everything else is labelled **UNVERIFIED** and never marketed as free.

## Steps

1. **Need first.** Name the exact user task that needs this data. No task → no API, however free. (Crypto/weather/news died at this step for a calculator site.)
2. **Find the provider's own proof.** Pricing page, terms, or official docs stating: free tier exists, its limits (requests/day, rate limits, attribution), and whether an API key or sign-up is required. Blog posts and listicles are not proof.
3. **Check the integration shape.** Can it be fetched server-side and cached? Does the documented usage put a key in frontend code? Key-in-frontend = reject that pattern; server-side + environment variable or nothing.
4. **Check the risk categories.** Reject outright: social APIs needing OAuth tokens, geocoding/IP-lookup (visitor privacy), and any "free" API that proxies a logged-in session with account cookies (terms violation, ban risk).
5. **Assign a status, honestly.**
   - **Verified** — provider-doc proof of free status + limits + key requirements, dated.
   - **UNVERIFIED** — candidate/fallback only; free status unproven. Label it everywhere it appears; the user-entered value stays the real final fallback.
   - **Rejected** — record the category and reasoning so it is not re-proposed monthly.
6. **One primary + one fallback per type.** A new verified API replaces an existing route; it never becomes a third route.
7. **Record it.** Registry table row (type, role, key required, cache TTL, status), evidence link, and a dated changelog entry. Status flips are changelog events too.
8. **Re-verify quarterly.** Free tiers shrink and terms change. A terms change is a registry change.

## Guardrails

- Never invent rates, limits, uptime or "typical" values for an API.
- Never describe an UNVERIFIED API as free — in docs, UI copy, or marketing.
- Never guess an endpoint URL; take it from the provider's own documentation.
- No keys in code, docs, issues or screenshots — environment variables, server-side only.
- Production use on one site does not prove free status for another; re-check terms per adoption.

## Verification

- [ ] Provider-doc evidence link recorded with date.
- [ ] Status label matches the evidence (verified vs UNVERIFIED vs rejected).
- [ ] Registry still has exactly one primary + one fallback for the type.
- [ ] Changelog entry written; secret scan clean.

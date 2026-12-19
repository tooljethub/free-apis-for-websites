# Free APIs for Websites — 34 Tricks, Keywords and Agent Team Rules (2026-12-20)

Owner-approved addition (2026-12-20): all 34 researched tricks below are locked
into this repository — Google research 1–18, YouTube research 19–34 — together
with the keyword set and the same agent/subagent, nonstop-work, testing-loop
and user-language rules already locked in the sibling repositories
(seo-aeo-geo-agent-skills, seo-aeo-geo-article-repository,
ai-video-clips-automation, wordpress-seo-agent-plugin,
social-media-post-automation). Nothing here overrides the core honesty rules
of this repo: one primary API + one fallback per type, server-side caching,
no API keys in code, API failure → user-entered value, never invent a rate.

## Google research — tricks 1–18

1. **"No / Yes / Yes" filter first** — when scanning any free API list, filter
   Auth = No, HTTPS = Yes, CORS = Yes before reading anything else. That one
   filter removes most dead ends for a public website widget.
2. **7-question vetting checklist before choosing** — Is it really free for
   commercial use? What is the rate limit and its shape? Is a key required,
   and can it stay server-side? Is HTTPS enforced? Is CORS open (if called
   from the browser)? What is the licence/attribution duty? What happens on
   failure — and what is our fallback?
3. **"Free" does not mean commercial-free** — always read the provider terms.
   A free tier can ban commercial use, ads on the page, or redistribution of
   the data. Terms first, integration second.
4. **Hidden licence duties: caching + attribution** — some providers require
   or forbid caching, and many require a visible credit line. Record both
   duties in the registry entry, not in someone's memory.
5. **Real stability signals** — a deprecation policy, a changelog and a status
   page say more than any "99.9% uptime" badge. No changelog and no status
   page means treat the API as fragile and keep the fallback warm.
6. **Test failure behaviour yourself** — send a bad request and an over-limit
   burst: a healthy API answers a clean 404 and a 429 with `Retry-After`.
   HTML error pages, hangs or silent wrong data disqualify it.
7. **Big API lists rot** — endpoints die quietly. Run a weekly health check
   and stamp every registry entry with a last-checked date; an entry without
   a recent date is unverified, whatever it once was.
8. **A free key multiplies quota** — registering for a free key often raises
   limits several-fold versus anonymous calls. Worth it when the key can live
   server-side only.
9. **An API key cannot hide in frontend code** — anything shipped to the
   browser is public. The only real fix is a server-side proxy; a leaked key
   is rotated immediately, never "obfuscated".
10. **Publishable key vs secret key** — if a provider offers a publishable
    (restricted) key, lock it by origin/domain and scope; the secret key
    never leaves the server.
11. **Check CORS on day one, not at launch** — if the browser must call the
    API directly, verify the CORS headers before building the widget around
    it. No CORS means proxy from the start.
12. **Read the shape of the rate limit, not just the number** — per-second,
    per-minute, per-day and per-IP limits behave very differently under real
    traffic. Design cache TTLs against the tightest window.
13. **Caching keeps the free quota alive** — server-side cache with a TTL,
    `ETag`/conditional requests and stale-while-revalidate where supported.
    Visitors never wait on a third party and the provider never gets hammered.
14. **Timeout + retry + circuit breaker + graceful fallback** — every call has
    a short timeout, limited retries with backoff, a breaker after repeated
    failures, and a graceful end state (fallback API, then user-entered
    value — never an invented number).
15. **Every API behind its own adapter module** — one small module per
    provider with a shared interface, so swapping primary/fallback is a
    config change, and a backup provider is always ready.
16. **Data freshness is separate from response speed** — show "last updated"
    next to every live value. A fast answer with old data, labelled honestly,
    beats a slow answer pretending to be live.
17. **Agent-ready catalog** — publish the registry in machine-readable form
    (JSON, OpenAPI where it fits, llms.txt) so AI agents can discover the
    verified APIs, their limits and their fallbacks without guessing.
18. **HTTPS, least-scope tokens, validate every response** — never call an
    HTTP endpoint from an HTTPS page, give tokens the smallest scope, and
    validate/sanitize response shape before it touches the page.

## YouTube research — tricks 19–34

19. **How to read public-apis style lists** — read the three answers first
    (auth, HTTPS, CORS), then licence and limits. The list is a starting
    point, never proof.
20. **"Top websites to get free APIs" list videos** — useful for discovery
    only; price, limits and licence are always verified on the provider's own
    site before anything is added here.
21. **Fetch tutorials: check `res.ok`** — `fetch` does not reject on HTTP
    errors; without an explicit `res.ok` check, a 429 body gets rendered as
    data. Every example in this repo checks it.
22. **Project-based widget tutorials** — they often paste a key into frontend
    JavaScript. Copy the widget idea, fix the key handling with a proxy.
23. **CORS demystified** — Postman/curl working proves nothing about the
    browser; CORS is enforced by the browser only. Test in a real browser.
24. **CORS cannot be fixed from the frontend** — the allow header must come
    from the server. No header, no direct browser call: proxy it.
25. **Expose-Headers** — rate-limit headers reach JavaScript only when the
    server lists them in `Access-Control-Expose-Headers`; otherwise read
    limits from the docs and cache conservatively.
26. **"API key is NOT a secret" (in the browser)** — `.env` files and
    obfuscation do not protect a shipped key. Backend proxy is the answer.
27. **Production proxy pattern** — a small backend-for-frontend (BFF) that
    holds the key, rate-limits its own callers, caches responses and returns
    only the fields the widget needs.
28. **Rate-limiting visual guides** — token bucket thinking: steady refill,
    burst allowance, and honour `429 + Retry-After` instead of retrying
    blindly.
29. **Design rate limiting + caching + versioning together** — pin the API
    version, cache against the limit shape, and plan the upgrade path before
    the provider deprecates v1.
30. **Debounce search inputs** — ~300 ms debounce plus `AbortController` to
    cancel stale requests; quota is saved and the UI stops flickering.
31. **Four UI states, always** — loading, empty, error and skeleton. A widget
    with only a success state is unfinished.
32. **Postman discipline** — environments for base URLs/keys, saved tests for
    status/shape, and a Collection Runner pass as the weekly health check.
33. **Free LLM API router fallbacks** — routing across free LLM tiers can work,
    but "billions of free tokens" claims are marketing, not a guarantee.
    Official APIs with the user's own key stay the rule here; cookie/session
    proxies are rejected outright (account-ban risk).
34. **Serverless proxy deploys** — least-privilege function, exact CORS origin
    (never `*` with credentials), key in the platform's secret store, and
    its own rate limit so the proxy itself cannot be abused.

## Keywords (use naturally, never stuffed)

Keyword families for this repository's README, docs and registry entries —
one primary keyword per page/doc, woven into headings and first paragraphs
only where truthful:

- **Core:** free APIs for websites, free API list, public APIs, no API key
  API, free API no sign up, API finder, verified free APIs
- **Registry types:** currency converter API, exchange rate API, free gold
  price API, silver price API, live exchange rates API, Pakistan gold rate API
- **Safe integration:** API key security, hide API key, API proxy server,
  CORS fix, rate limit handling, API caching, API fallback, circuit breaker,
  stale-while-revalidate, ETag caching
- **Vetting:** free API terms, commercial use API licence, API attribution,
  API health check, API uptime, deprecation policy, last checked
- **Agent-ready:** agent-ready API catalog, llms.txt APIs, OpenAPI catalog,
  APIs for AI agents, MCP-ready registry

Stuffing is banned: a keyword appears because the sentence needs it, and the
honesty labels (verified / unverified / last-checked) always win over SEO.

## Agent + subagent division (locked)

Work in this repository is divided by role. Each main agent splits its work
into small parts, and **every part gets its own subagent** — as many
subagents as there are parts. One writer at a time on any shared file.

| Main agent (role) | Owns | Example subagent parts |
|---|---|---|
| Coordinator | Sequence, counts, final report | Plan parts → assign → collect verified results |
| Research | Google first, then YouTube, provider docs | One subagent per API/trick source |
| Vetting | Terms, licence, limits, CORS, failure tests | One subagent per candidate API |
| Integration | Adapter module, proxy, cache, fallback | One subagent per API type |
| SEO/AEO/GEO | Keywords, headings, registry wording | One subagent per doc/page |
| Professional testing | Independent point-by-point checks | One subagent per checklist area |

## Nonstop until complete (locked)

- Work does not stop before it is complete. Small parts, quality first —
  speed never compromises quality, and a local file is never called
  "live/fixed" before push + read-back verification.
- On a limit or block: report immediately where it stopped (proven cause
  only, never invented), keep the other parts moving, and auto-resume from
  verified state after reset without being asked. Never stop silently.
- Owner-caught mistakes go into the rules **and** the testing checklist the
  same day.

## Testing loop + final report (locked)

1. When the work looks complete, run one full point-by-point test: every
   trick/rule above checked against the actual files and live state
   (desktop + mobile where a page is involved, numbers/links/design checked,
   secret scan before any push, pushed result read back from GitHub).
2. Anything incomplete → fix → check again → check again. The loop repeats
   until everything passes; while it runs, keep telling the owner that
   re-testing is in progress.
3. The final report is given **only when the work is complete and testing
   passes**: what was missing, what was changed, what was broken, what was
   fixed, exact counts, and done / live-verified / still-owed kept separate.
4. Reporting language: the owner's own language (for Shahaab: Roman Urdu,
   addressed as "aap"); public repository text stays English-only.

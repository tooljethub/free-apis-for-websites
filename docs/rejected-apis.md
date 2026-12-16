# Rejected APIs — what we deliberately do not use, and why

A registry is defined as much by its exclusions as its entries. These categories were considered for [ToolJet Hub](https://tooljethub.com) (200 free calculators) and rejected. The reasoning generalises to most content/tool websites.

## Crypto, weather and news APIs — rejected: no user need

None of our calculators needs a coin price, a forecast or a headline. Every API you add is load time, a terms document, a rate limit and a future outage. If a tool does not need the data to answer the user's question, the API does not get wired in — however free it is. "Free" is not the same as "costless".

## Social APIs requiring OAuth — rejected: account risk, zero benefit

Facebook/Instagram/X-style APIs need app review, user tokens and ongoing permission maintenance, and they put real accounts in the blast radius of every bug. For a calculator website the benefit is zero and the risk is account-level. Sharing is done with plain share links, which need no API, no token and no review.

## Geocoding and IP-lookup APIs — rejected: privacy

Auto-detecting a visitor's country/currency from their IP sounds convenient and is a privacy cost dressed as a feature: you are processing location data you do not need. Our currency tools use a **searchable country selector the user controls** — the user tells us their currency; we do not infer it from their network. Rule: never collect data a dropdown can ask for.

## Session-cookie proxy "free" APIs — rejected: terms violation, ban risk

Some projects offer a "free API" for a paid AI or data service by proxying requests through a logged-in browser session using your account cookies. That is not a free API; it is a terms-of-service violation with your account as collateral. The accounts it endangers are usually the important ones (admin, email, hosting, video channel). If a service has an official API, use it with your own key, server-side. If it does not, the answer is no.

## Key-in-frontend APIs — rejected as an integration pattern

Any API whose only documented usage is "paste your key into this JavaScript" is rejected in that form, whatever the API itself. A key in frontend code is a published key. Either the call moves server-side behind a cache (key in an environment variable), or the API does not ship.

## "Free tier" bait with no published limits — rejected until proven

If the provider's own site does not clearly state the free tier, its limits and its key requirements, the API cannot be labelled verified-free. It may sit in the registry as a fallback candidate labelled **UNVERIFIED** (see KmalServico in [api-registry.md](api-registry.md)) — but unverified never gets marketed as free, and the user-entered value remains the real final fallback.

## The test every candidate must pass

1. Does a real user task need this data? (If not — stop.)
2. Is the free status proven from the provider's own docs, with limits?
3. Can it be fetched server-side and cached, with no key in code?
4. Is there exactly one fallback, and a user-entered final state?
5. Does it avoid collecting visitor data we do not need?
6. Would using it risk any account we depend on?

Six yeses, or it joins this page instead of the registry.

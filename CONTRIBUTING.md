# Contributing

Welcome! This repo is completely free (MIT) and built in the open. It is a registry, not a directory — every entry is one we would run in production, so the bar for adding an API is proof, not enthusiasm.

## How to contribute

1. Open an issue first for registry changes (new API, status change, removal); small doc fixes can go straight to PR.
2. **Verification evidence is required.** To mark an API "verified free", link the provider's own pricing/terms page showing the free tier, its limits, and whether a key is required. Screenshots with dates help. No evidence = it stays labelled **UNVERIFIED**.
3. One primary + one fallback per type. Proposing a third route means proposing which existing route it replaces, and why.
4. No secrets ever — no API keys, tokens or credentials in code, docs, issues or PRs. Run `tests/verify.sh` (includes the secret scan) before pushing.
5. No invented rates, limits or uptime claims. If you did not measure it or read it in the provider's own docs, label it unverified.
6. Own material only, or MIT/Apache with credit + licence retained. No copied docs or code from providers.
7. Update `CHANGELOG.md` with every registry change, including status flips (unverified → verified or verified → removed).

## Especially wanted

- Proof of **KmalServico's** free status (official pricing/terms), or proof it is paid — either result improves the registry.
- A verified-free gold/silver fallback to replace it if it turns out not to be free.
- Dated reports of any core API changing its terms, limits or endpoints.

## Not wanted

Crypto/weather/news APIs, social OAuth integrations, geocoding/IP-lookup services, and any "free" API that works by proxying a logged-in session — see [docs/rejected-apis.md](docs/rejected-apis.md) for why. PRs adding these will be closed with a link to that doc.

Be kind. Maintainer: Shahaab Yaqoob, ToolJet Hub (tooljethub.com) — not affiliated with the ToolJet low-code platform.

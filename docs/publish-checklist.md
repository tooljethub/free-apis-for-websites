# Publish Checklist — free-apis-for-websites

Local-first: this repo is built and verified locally before any remote exists. Publish only when every box below is checked. (Maintainer note: creating the GitHub remote and pushing is a separate, explicitly approved step — this checklist prepares for it, it does not perform it.)

## Exact GitHub settings

**Repository name:** `free-apis-for-websites`

**Description (paste verbatim):**

```
Free APIs for websites: currency converter & exchange rate API, gold price API and Pakistan rates — one verified API + one fallback per type, server-side caching, no keys in code. Proven on ToolJet Hub's 200 free calculators.
```

**Website:** `https://tooljethub.com`

**Topics (exactly these 10):**

1. `free-apis`
2. `currency-converter-api`
3. `exchange-rate-api`
4. `gold-price-api`
5. `currency-api`
6. `api-fallback`
7. `server-side-caching`
8. `javascript`
9. `wordpress`
10. `calculators`

## Pre-publish checks

- [ ] `bash tests/verify.sh` passes (required files, registry labels, keywords, secret scan).
- [ ] Secret scan clean — file + line report only, no values printed, nothing to rotate.
- [ ] README renders correctly: badges, registry table, FAQ, licence link.
- [ ] KmalServico labelled **UNVERIFIED** in README, registry and changelog — never called free.
- [ ] No invented rates, limits or uptime claims anywhere in the repo.
- [ ] Endpoint placeholders in `examples/` still marked as placeholders (exact endpoints come from provider docs, never guessed).
- [ ] MIT LICENSE present, copyright ToolJet Hub.
- [ ] CHANGELOG has a dated entry for this release.
- [ ] "Not affiliated with the ToolJet low-code platform" note present in README.
- [ ] Description + 10 topics above pasted exactly; website field set to tooljethub.com.
- [ ] No fake stars/forks/reviews, no paid backlinks, no star-exchange — popularity is earned (see sibling repo `seo-aeo-geo-agent-skills`, docs/popularity-discoverability.md).

## After publish

- [ ] Link the repo from tooljethub.com (footer/about) and from the sibling repos' free-API docs, so the registries point at each other.
- [ ] Announce once per platform (GitHub link in the post); no spam, no duplicate posts.
- [ ] Watch issues for KmalServico verification evidence; flip its status only with provider-doc proof + changelog entry.
- [ ] Re-verify each core API's terms quarterly; a terms change is a registry change.

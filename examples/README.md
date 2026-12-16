# Examples

## cache-first-fetch.js

Key-free implementation of this repo's whole pattern:

1. **Fresh cache** (FX 6 hours, gold/silver and Pakistan rates 1 hour) → serve with source/timestamp badge.
2. **Primary API** (Currency-api / Goldprice.dev / CROZAX) → cache and serve.
3. **Fallback API** (Frankfurter; KmalServico labelled UNVERIFIED) → cache and serve, badge names the fallback.
4. **Stale cache** → served only when labelled stale.
5. **User-entered value** → editable field, honest message. A rate is never invented.

Notes:

- Run it **server-side** (Node or your backend) so one fetch serves every visitor; swap the in-memory `Map` for your transient store (WordPress transient, Redis, file). WordPress pseudocode: [../docs/caching-fallback.md](../docs/caching-fallback.md).
- FX endpoints are the providers' public key-free routes — confirm against provider docs before use. Gold/Pakistan URLs are marked placeholders: take exact endpoints from the provider's own documentation, never guess.
- No API keys in code. If a provider ever requires one, read it from a server-side environment variable.

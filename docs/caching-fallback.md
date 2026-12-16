# Caching & Fallback — how a free API stays fast, honest and alive

Free APIs are a gift with two failure modes: they go down, and they get rate-limited by people who call them on every page view. This pattern — proven on [ToolJet Hub](https://tooljethub.com)'s 200 free calculators — avoids both.

## The chain

```
visitor → your server → fresh cache? ──yes──→ serve cached value + badge
                            │ no
                            ▼
                       primary API ──ok──→ cache it (TTL) → serve + badge
                            │ fail
                            ▼
                      fallback API ──ok──→ cache it (TTL) → serve + badge
                            │ fail
                            ▼
                 stale cache exists? ──yes──→ serve it, labelled STALE
                            │ no
                            ▼
                 user-entered value (editable field, honest message)
```

Never skip the last step, and never replace it with a hardcoded "typical" rate. An invented exchange rate is worse than no rate: the user trusts it.

## Cache TTLs

| Data type | TTL | Why |
|---|---|---|
| Currency exchange rates (FX) | **6 hours** | Reference rates update daily; a converter does not need tick data. |
| Gold & silver prices | **1 hour** | Metals move intraday; an hour keeps the price credible without hammering the provider. |
| Pakistan rates (gold, USD/PKR, petrol) | **1 hour** | Same reasoning; petrol changes rarely but gold does not wait. |

Rules that go with the TTLs:

- **Server-side only.** The browser reads your cached value, never the provider. One fetch serves every visitor until the TTL expires.
- **Transient cache.** Use whatever your stack gives you — WordPress transients, Redis, a file, an in-memory map. The value is disposable by design.
- **Cache the metadata with the value:** source name and fetch timestamp travel together, always.
- **Stale is a label, not a secret.** If both APIs fail and you serve expired cache, the badge says so: "Last known rate · Currency-api · 09:12 UTC (stale — live fetch failed)". 
- **No cache stampede.** If many requests arrive on an expired cache, let one fetch and serve stale to the rest, or accept a brief duplicate fetch — but never let visitor traffic multiply into provider traffic.

## The badge

Every live value carries its provenance, in plain sight:

```
Rate: Currency-api · updated 14:05 UTC
Gold: Goldprice.dev · updated 14:02 UTC
Rate: entered by you (live fetch unavailable)
```

Three honest states — primary, fallback/stale, user-entered — and the user can always tell which one they are looking at. The fallback source is named too ("Rate: Frankfurter · updated …"), because a fallback that hides is just a second primary with worse monitoring.

## No keys in code

The core registry is key-free. If you adopt an API that needs a key:

- Store it in a **server-side environment variable**, read at runtime.
- Never in frontend JavaScript, never in the repo, never in a screenshot.
- Run a secret scan before every push (see `../tests/verify.sh` — it reports file + line only, never the value).

## WordPress transient pseudocode

ToolJet Hub is WordPress; this is the shape of the production pattern (pseudocode — adapt names, keep the chain):

```php
function tj_get_rate($type) {                 // $type: 'fx' | 'gold' | 'pk'
    $ttl   = ($type === 'fx') ? 6 * HOUR_IN_SECONDS : HOUR_IN_SECONDS;
    $cache = get_transient("tj_rate_{$type}");
    if ($cache !== false) return $cache;      // fresh cache + badge data

    foreach (providers_for($type) as $provider) {   // [primary, fallback]
        $result = fetch_server_side($provider);     // key from env var if any
        if ($result !== null) {
            $entry = [
                'value'     => $result,
                'source'    => $provider->name,
                'fetchedAt' => time(),
                'stale'     => false,
            ];
            set_transient("tj_rate_{$type}", $entry, $ttl);
            set_transient("tj_rate_{$type}_last", $entry, DAY_IN_SECONDS);
            return $entry;
        }
    }

    $last = get_transient("tj_rate_{$type}_last");
    if ($last !== false) { $last['stale'] = true; return $last; }

    return ['value' => null, 'source' => 'user-entered',
            'fetchedAt' => null, 'stale' => false];  // editable field
}
```

The JavaScript version of the same chain, runnable and key-free, is in [`../examples/cache-first-fetch.js`](../examples/cache-first-fetch.js).

## Failure checklist

- [ ] Primary down → fallback answers, badge names the fallback.
- [ ] Both down, stale cache exists → stale served **and labelled stale**.
- [ ] Both down, no cache → user-entered field, honest message, no invented default.
- [ ] Provider changes response shape → parse failure treated as fetch failure (same chain), never a crash or a zero.
- [ ] Rate value is zero/negative/absurd → rejected as invalid, chain continues. A "successful" fetch of nonsense is a failure.

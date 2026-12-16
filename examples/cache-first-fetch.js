// Cache-first fetch with one primary API + one fallback + user-entered value.
// The pattern proven on ToolJet Hub (tooljethub.com) — 200 free calculators.
// No API keys anywhere in this file: the core registry is key-free, and if a
// provider ever needs a key it belongs in a server-side environment variable.
//
// Chain: fresh cache -> primary -> fallback -> stale cache (labelled)
//        -> user-entered value. A rate is NEVER invented.

const HOUR = 60 * 60 * 1000;

// Registry: one primary + one fallback per type.
// FX endpoints are the providers' public, key-free routes — always confirm
// the exact endpoint against the provider's own documentation before use.
// Gold/Pakistan endpoints are PLACEHOLDERS on purpose: take the real endpoint
// from the provider's docs, never guess one.
const REGISTRY = {
  fx: {
    ttl: 6 * HOUR, // exchange rates: 6-hour server-side cache
    providers: [
      {
        name: "Currency-api",
        url: "https://cdn.jsdelivr.net/npm/@fawazahmed0/currency-api@latest/v1/currencies/usd.json",
        parse: (json) => json?.usd?.pkr, // example pair: USD -> PKR
      },
      {
        name: "Frankfurter",
        url: "https://api.frankfurter.app/latest?from=USD&to=PKR",
        parse: (json) => json?.rates?.PKR,
      },
    ],
  },
  gold: {
    ttl: 1 * HOUR, // gold/silver: 1-hour server-side cache
    providers: [
      {
        name: "Goldprice.dev",
        url: "https://<goldprice-dev-endpoint-from-provider-docs>",
        parse: (json) => json?.price,
      },
      {
        // Free status UNVERIFIED — do not describe as free, and treat the
        // user-entered value as the real final fallback until proven.
        name: "KmalServico (UNVERIFIED)",
        url: "https://<kmals-servico-endpoint-from-provider-docs>",
        parse: (json) => json?.price,
      },
    ],
  },
  pk: {
    ttl: 1 * HOUR, // Pakistan gold / USD-PKR / petrol: 1-hour cache
    providers: [
      {
        name: "CROZAX",
        url: "https://<crozax-endpoint-from-provider-docs>",
        parse: (json) => json?.usdPkr,
      },
      // No second provider: final fallback is the user-entered value.
    ],
  },
};

// Transient cache. In production use your stack's store (WordPress transient,
// Redis, file). Shape: { value, source, fetchedAt } — metadata travels with
// the value, always.
const cache = new Map(); // type -> entry (fresh until TTL)
const lastKnown = new Map(); // type -> entry (for labelled stale serving)

function isSaneRate(value) {
  return typeof value === "number" && Number.isFinite(value) && value > 0;
}

async function fetchProvider(provider) {
  const res = await fetch(provider.url, { headers: { accept: "application/json" } });
  if (!res.ok) throw new Error(`${provider.name}: HTTP ${res.status}`);
  const value = provider.parse(await res.json());
  if (!isSaneRate(value)) throw new Error(`${provider.name}: invalid value`);
  return value;
}

/**
 * Get a live rate through the cache-first chain.
 * Returns { value, source, fetchedAt, stale }.
 * value === null means: show an editable user-entered field.
 */
export async function getRate(type) {
  const config = REGISTRY[type];
  if (!config) throw new Error(`Unknown rate type: ${type}`);

  const cached = cache.get(type);
  if (cached && Date.now() - cached.fetchedAt < config.ttl) {
    return { ...cached, stale: false };
  }

  for (const provider of config.providers) {
    try {
      const value = await fetchProvider(provider);
      const entry = { value, source: provider.name, fetchedAt: Date.now() };
      cache.set(type, entry);
      lastKnown.set(type, entry);
      return { ...entry, stale: false };
    } catch {
      // Primary failed -> try fallback. Parse errors and absurd values
      // count as failures too (see isSaneRate).
    }
  }

  const stale = lastKnown.get(type);
  if (stale) return { ...stale, stale: true }; // labelled, never hidden

  // Both routes down, nothing cached: user-entered value. Never invent one.
  return { value: null, source: "user-entered", fetchedAt: null, stale: false };
}

/** Honest source + timestamp badge for every state. */
export function badge(result, label = "Rate") {
  if (result.value === null) {
    return `${label}: entered by you (live fetch unavailable)`;
  }
  const time = new Date(result.fetchedAt).toISOString().slice(11, 16);
  const staleNote = result.stale ? " (stale — live fetch failed)" : "";
  return `${label}: ${result.source} · updated ${time} UTC${staleNote}`;
}

// Usage:
//   const result = await getRate("fx");
//   input.value = result.value ?? "";        // editable either way
//   badgeEl.textContent = badge(result);     // provenance always visible

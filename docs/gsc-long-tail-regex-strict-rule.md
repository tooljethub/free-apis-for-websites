# Strict rule: Google Search Console long-tail keyword mining (SEO / AEO / GEO)

Status: **STRICT / mandatory** in every website check, daily audit-and-fix run, article refresh and tool-page optimisation. Added 2026-12-19 after reviewing a public Facebook Reel by Moeen Seo (https://www.facebook.com/reel/1087565150818752/); the method below is written in our own words, with safety guardrails added. No ranking, traffic or income result is guaranteed — Google decides indexing and ranking; this rule only makes sure real Google demand data is never ignored.

## Why this works (the benefit)
Google Search Console (GSC) already shows the exact queries Google matched to our pages. Long-tail queries (4+ words) reveal specific user intent we may already be close to ranking for. Improving the page Google already associates with that query is usually faster and safer than guessing new keywords, because relevance and some authority already exist. The same phrasing also feeds AEO (direct answers / FAQs people actually ask) and GEO (clear, citable, entity-rich answers AI engines can quote).

## Mandatory steps — every daily audit
1. Open GSC -> Performance -> Search results (last 28 days; compare previous period when available).
2. Add filter -> Query -> Custom (regex) and apply this pattern to surface queries of 4 or more words:

   `^([^ ]+ ){3,}[^ ]+$`

3. Export/record: query, clicks, impressions, CTR, average position, and the landing page (Pages tab / query+page view).
4. Prioritise opportunities: meaningful impressions, average position roughly 4-20 (close to page 1 / top spots), low CTR for that position, and clear match to an existing page's intent. Also flag high-impression low-click queries for title/meta testing.
5. For each selected query, improve the **existing** relevant page only:
   - Title tag and H1: include the natural phrasing only if it fits honestly and stays within length limits; never stuff or duplicate another page's primary keyword.
   - Introduction / quick answer: answer the exact long-tail question directly in the first lines (AEO).
   - One relevant H2 (and FAQ only if genuinely useful): use the user's natural wording; FAQ schema must match visible FAQ text exactly.
   - Body: add the missing sub-topic, worked example or clarification the query implies; internal-link from related pages with natural anchor text.
   - GEO: clear definitions, verified numbers, named entities, sources where claims need them, author/updated signals kept truthful.
6. One primary keyword = one page. If two pages compete for the same query (cannibalisation), consolidate signals on the stronger/intended page instead of optimising both.
7. Log baseline (date, query, page, impressions, CTR, position, exact change) and re-measure after 7-10 days; keep, refine or revert based on data. Never change many variables on the same page at once when testing CTR.
8. Report in the daily audit: queries found, opportunities selected, pages changed, baseline numbers, and what is owed. If GSC is inaccessible or quota-blocked, say so plainly and mark this step **unverified** — never invent queries or numbers.

## Hard guardrails
- Never keyword-stuff title/H1/H2/intro; text must read like a professional human wrote it for users first.
- Never create thin duplicate pages just to chase a long-tail variant.
- Never copy competitor titles/text; break ranking phrases apart and weave naturally only where truthful.
- Numbers on the page must agree everywhere (defaults = worked example = FAQ); never invent rates, volumes or results.
- Backup before edits, one writer on shared files, purge cache, verify live (title/H1/schema/FAQ visible match) before reporting done.
- Apply in small batches (top safe opportunities first) so impact is measurable and reversible.

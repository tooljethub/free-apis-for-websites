# Strict Rule — Search Console Filters, Competitor Gap & Easy-Rank Opportunities

Mandatory in every website check, every daily audit-and-fix run, and before writing any new article. Own-words method; no copied text. Ranking/traffic/income is never guaranteed — this rule ensures real demand data is never ignored.

## 1. Search Console filters to use (every run)
Path: Performance -> Search results. Set date range 3 months (compare previous period), then 16 months for new-article research. One Query regex filter at a time; combine with Page/Country/Device filters.

| Bucket | Query Custom (regex) | Use |
|---|---|---|
| Long-tail | `^([^ ]+ ){3,}[^ ]+$` | 4+ word queries Google already gives us |
| Questions (AEO) | `^(how|what|why|when|where|which|who|can|does|do|is|are|should)\b` | Direct-answer / FAQ opportunities |
| Comparison (GEO/buyer intent) | `\b(vs|versus|compare|compared|comparing|comparison|alternatives?|competitors?|instead of|replacements?|better than|difference between|switch from|switching from|similar to|cheaper than)\b` | Comparison sections/pages, honest pros/cons |
| Commercial | `\b(best|top|free|cheap|price|pricing|cost|buy|near me|online)\b` | Money-intent pages/articles |
| Problem / error | `\b(error|not working|fix|problem|issue|failed|wrong)\b` | Troubleshooting content users urgently need |
| How-to / tutorial | `\b(how to|guide|tutorial|steps?|example|formula)\b` | Worked-example articles/videos |
| Brand | contains brand name | Brand health; separate from non-brand growth |
| Non-brand | does-not-contain brand name | Real discovery growth measure |

Also always check: Page filter (which page Google matched), Country, Device (mobile vs desktop CTR gap), Search appearance, and Pages tab for cannibalisation (same query, 2+ own pages).

## 2. Prioritisation (easy-rank scoring)
Score each query/page: impressions high + position 4-20 (striking distance) + CTR below expected for position + intent matches an existing page = fix first. Position 21-50 with growing impressions = content depth/internal-link gap. High impressions + near-zero clicks = title/meta/intent mismatch. Falling clicks vs previous period = decay/refresh candidate. New queries appearing = emerging topic, act early.

## 3. Competitor gap analysis (mandatory before new articles)
1. List 3-5 real ranking competitors for the topic (from live SERP, not memory).
2. Build a gap matrix: topics/queries they rank for that we do not; pages they have that we lack; content depth, worked examples, tables, FAQ, schema, internal links, author/E-E-A-T signals, freshness, page speed/mobile, backlink-worthy assets (tool, data, template).
3. Find the easy gap: competitor page is thin/outdated/generic, query is long-tail/question/comparison, we already have impressions or a related tool/page, and we can add genuinely better value (real example, calculator, table, direct answer). That gap becomes the article/page brief — never copy competitor text, structure phrases, or titles whole; break ranking phrases up and use naturally in own title/tags/description.
4. One primary keyword = one page. If we already rank with the wrong page (homepage/old post), strengthen or create the dedicated page and internally link; fix cannibalisation instead of adding duplicates.

## 4. New article rule
No new article without: GSC filter evidence (or keyword research if no GSC data), competitor gap matrix, search intent, unique value angle, internal links to/from related tools/pages, FAQ from real questions, visible-content-matched schema, author/date, CTA. Article repository strict loop still applies: Write -> Test -> Fix -> Human-Written Check -> Deliver.

## 5. Beneficial tricks checklist (apply what is missing)
- Title/meta CTR test on high-impression low-CTR pages; log baseline, re-measure 7-10 days, keep/refine/revert.
- Direct AEO answer in first 2-3 sentences; question H2s; citable GEO facts, entities, numbers with sources.
- Internal links: orphan-page fix, hub-and-spoke clusters, descriptive anchors (no exact-match stuffing).
- Refresh decaying pages before writing new ones; merge/prune thin duplicates; redirect only with evidence.
- Index coverage check: discovered/crawled-not-indexed, canonical, sitemap freshness; request indexing sparingly within quota.
- Schema = visible content only; no fake ratings/offers/reviewer.
- Mobile + Core Web Vitals check on money pages; image alt/compression; no broken links/overlap.
- Comparison/alternative pages with honest side-by-side tables where buyer intent exists.
- Video + article + tool on same topic linked together (embed, description link, article link).
- Unlinked mentions / broken-link / resource-page outreach; never paid/spam links.

## 6. Reporting
Every run reports: filters used, queries found/selected, competitor gaps found, pages/articles changed, baseline logged, re-measure date, owed items. If GSC access/quota blocks a step, report unverified — never invent queries, volumes, or positions.

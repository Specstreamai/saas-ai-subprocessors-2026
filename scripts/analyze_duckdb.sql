-- Run from the repository root:  duckdb < scripts/analyze_duckdb.sql
-- Every query reads the CSVs in data/ directly. No setup, no import step.

-- 1. AI model vendors ranked by the number of companies that name them.
SELECT rank, vendor, companies, share_of_companies_pct
FROM read_csv_auto('data/ai_subprocessor_rankings.csv')
ORDER BY rank
LIMIT 15;

-- 2. Anthropic against OpenAI, head to head.
SELECT vendor, companies, share_of_companies_pct, added_last_30d, removed_last_30d
FROM read_csv_auto('data/ai_subprocessor_rankings.csv')
WHERE vendor IN ('Anthropic', 'OpenAI');

-- 3. Where AI vendors rank among all 500 most named vendors.
SELECT r.rank, r.vendor, r.category, r.companies
FROM read_csv_auto('data/vendor_rankings_top500.csv') AS r
WHERE r.category = 'ai-models'
ORDER BY r.rank;

-- 4. The vendor categories that dominate the stack.
SELECT coalesce(nullif(category, ''), 'other') AS category,
       count(*) AS vendors_in_top500,
       sum(companies) AS company_vendor_pairs
FROM read_csv_auto('data/vendor_rankings_top500.csv')
GROUP BY 1
ORDER BY company_vendor_pairs DESC;

-- 5. In the 1,000 row sample: which AI vendor each company names, with its source page.
SELECT s.company, s.company_domain, s.vendor, s.service, s.source_url
FROM read_csv_auto('data/company_subprocessor_sample_1000.csv') AS s
JOIN read_csv_auto('data/ai_subprocessor_rankings.csv') AS a USING (vendor)
ORDER BY a.rank, s.company
LIMIT 25;

-- 6. Where the sampled companies say their data is processed.
SELECT processed_in, count(*) AS rows
FROM read_csv_auto('data/company_subprocessor_sample_1000.csv')
WHERE processed_in <> ''
GROUP BY 1
ORDER BY rows DESC
LIMIT 15;

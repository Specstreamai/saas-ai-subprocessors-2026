# SaaS and AI sub-processors 2026: Anthropic passes OpenAI

> **November 29, 2026 snapshot:** **Anthropic leads OpenAI in disclosed SaaS production adoption (1,942 vs 1,832 across 6,807 trust centers, 74,008 edges)** with more than 4x the net 30-day additions (+31 vs +7) and 1,096 dual-stack companies.
> - Live count on [specstream.ai/subprocessors](https://specstream.ai/subprocessors), read December 1, 2026: 6,744 trust centers. 1,946 name Anthropic and 1,836 name OpenAI. The lists were read between November 11 and December 1, 2026.
> - Full empirical report: [State of SaaS AI infrastructure 2026](https://specstream.ai/blog/state-of-saas-ai-infrastructure-2026-subprocessor-report)
> - Live AI-adopting companies dataset: [specstream.ai/data/ai-adoption](https://specstream.ai/data/ai-adoption) | [specstream.ai/data/subprocessors](https://specstream.ai/data/subprocessors)
> - Weekly competitor churn alerts: [specstream.ai/subprocessor-monitor](https://specstream.ai/subprocessor-monitor)


**1,942 companies name Anthropic as a sub-processor. 1,832 name OpenAI.**

We read the published sub-processor lists and trust centers of 6,807 SaaS and AI companies, between November 11 and November 29, 2026: 74,008 company and vendor pairs across 13,567 named vendors. Each pair comes from the company's own page, and each row in this repository links to that page.

![Anthropic passes OpenAI in disclosed SaaS AI sub-processors](charts/ai-subprocessor-adoption-2026.svg)

| AI vendor | Companies that name it | Share of all 6,807 companies |
| --- | ---: | ---: |
| **Anthropic** | **1,942** | **28.5%** |
| **OpenAI** | **1,832** | **26.9%** |
| Both Anthropic and OpenAI | 1,096 | 16.1% |
| Anthropic or OpenAI | 2,678 | 39.3% |
| OpenRouter | 338 | 5.0% |
| ElevenLabs | 318 | 4.7% |
| xAI | 191 | 2.8% |
| Mistral AI | 184 | 2.7% |
| Google Gemini (named as its own vendor) | 170 | 2.5% |

Anthropic also grew faster in the last 30 days: **44 companies added it and 13 removed it**, against 13 added and 6 removed for OpenAI.

Most companies reach models through a cloud they already use, so the cloud model services show up inside the vendor or service line rather than as their own vendor:

| Model service named in the vendor or service line | Companies |
| --- | ---: |
| Google Gemini | 686 |
| Google Vertex AI | 218 |
| AWS Bedrock | 173 |
| Azure OpenAI | 103 |

Anthropic and OpenAI now rank fifth and sixth among every vendor SaaS companies name, behind only the infrastructure every product runs on:

| Rank | Vendor | Companies |
| ---: | --- | ---: |
| 1 | Amazon Web Services | 2,919 |
| 2 | Stripe | 2,876 |
| 3 | Google | 2,445 |
| 4 | Cloudflare | 2,084 |
| **5** | **Anthropic** | **1,942** |
| **6** | **OpenAI** | **1,832** |
| 7 | Sentry | 1,492 |
| 8 | Vercel | 1,255 |
| 9 | Resend | 1,246 |
| 10 | Google Cloud | 1,097 |

## Get the data

| What | Where |
| --- | --- |
| The files in this repository | [`data/`](data) |
| The live directory: every trust center and vendor, searchable | [specstream.ai/subprocessors](https://specstream.ai/subprocessors) |
| The same data as a searchable file set | [specstream.ai/data/subprocessors](https://specstream.ai/data/subprocessors) |
| Weekly add and drop feed for any vendor or competitor set, $299 to $1,500 a month | [specstream.ai/subprocessor-monitor](https://specstream.ai/subprocessor-monitor) |
| The full dataset on Kaggle | [kaggle.com/datasets/specstream/saas-ai-subprocessors-trust-centers-2026](https://www.kaggle.com/datasets/specstream/saas-ai-subprocessors-trust-centers-2026) |
| The full dataset on Hugging Face | [huggingface.co/datasets/SpecStreamAI/saas-ai-subprocessors-2026](https://huggingface.co/datasets/SpecStreamAI/saas-ai-subprocessors-2026) |
| The exploratory data analysis notebook on Kaggle | [kaggle.com/code/specstream/anthropic-vs-openai-saas-subprocessors-2026-eda](https://www.kaggle.com/code/specstream/anthropic-vs-openai-saas-subprocessors-2026-eda) |
| Our other datasets on Hugging Face and Kaggle | [huggingface.co/SpecStreamAI](https://huggingface.co/SpecStreamAI) and [kaggle.com/specstream/datasets](https://www.kaggle.com/specstream/datasets) |
| Build your own dataset like this one from the live web | [SpecStream Search and Extract API, $1 per 1,000 searches, $2 free credit](https://specstream.ai/signup?utm_source=github_subprocessors) |

## Files

| File | Rows | Columns |
| --- | ---: | --- |
| [`data/ai_subprocessor_rankings.csv`](data/ai_subprocessor_rankings.csv) | 35 | `rank`, `vendor`, `companies`, `share_of_companies_pct`, `added_last_30d`, `removed_last_30d`, `directory_url` |
| [`data/vendor_rankings_top500.csv`](data/vendor_rankings_top500.csv) | 500 | `rank`, `vendor`, `category`, `companies`, `share_of_companies_pct`, `directory_url` |
| [`data/company_subprocessor_sample_1000.csv`](data/company_subprocessor_sample_1000.csv) | 1,000 | `company`, `company_domain`, `vendor`, `vendor_as_printed`, `service`, `processed_in`, `first_seen`, `last_seen`, `source_url` |

The sample holds one current pair from each of 1,000 companies, drawn at random with a fixed seed, with AI vendors weighted up so the headline can be checked row by row. Every `source_url` is on the company's own domain.

## Analyze it

With the DuckDB command line, from the repository root:

```bash
duckdb < scripts/analyze_duckdb.sql
```

```sql
SELECT vendor, companies, share_of_companies_pct, added_last_30d, removed_last_30d
FROM read_csv_auto('data/ai_subprocessor_rankings.csv')
WHERE vendor IN ('Anthropic', 'OpenAI');
```

```
┌───────────┬───────────┬────────────────────────┬────────────────┬──────────────────┐
│  vendor   │ companies │ share_of_companies_pct │ added_last_30d │ removed_last_30d │
│  varchar  │   int64   │         double         │     int64      │      int64       │
├───────────┼───────────┼────────────────────────┼────────────────┼──────────────────┤
│ Anthropic │      1942 │                  28.53 │             44 │               13 │
│ OpenAI    │      1832 │                  26.91 │             13 │                6 │
└───────────┴───────────┴────────────────────────┴────────────────┴──────────────────┘
```

From Python:

```bash
pip install duckdb
python3 scripts/analyze.py
```

```python
import duckdb

duckdb.sql("""
    SELECT s.company, s.vendor, s.service, s.source_url
    FROM read_csv_auto('data/company_subprocessor_sample_1000.csv') s
    JOIN read_csv_auto('data/ai_subprocessor_rankings.csv') a USING (vendor)
    ORDER BY a.rank, s.company
""").show()
```

## Method

* **Source.** Each company's own published sub-processor list or trust center, the page GDPR Article 28 asks a processor to keep for its customers. We read 6,807 of them between November 11 and November 29, 2026.
* **Counting.** A company counts once per vendor, however many rows its page gives that vendor. Only vendors the page lists today count. Vendors that leave a page stay in the history and drop out of the counts.
* **Names.** Legal names and spellings of one vendor ("Anthropic, PBC", "Anthropic PBC", "Anthropic (Claude)", "Claude") are joined into one vendor. The column `vendor_as_printed` keeps the name exactly as the page prints it.
* **Model services.** The second table counts companies whose vendor or service line, as printed, names the service (for example "Amazon Web Services: language models via Amazon Bedrock").
* **Clean rows.** The files hold no email addresses, no phone numbers and no contact lines, and table headers or cookie banner text read as vendor names are removed.
* **Changes.** `added_last_30d` and `removed_last_30d` come from the weekly diffs of the same pages.

## Cite

> SpecStream (2026). SaaS and AI sub-processors 2026: 6,807 company trust centers, 74,008 sub-processor pairs. https://github.com/Specstreamai/saas-ai-subprocessors-2026

## Related data and plans

* Vendor due diligence: [DORA Register of Information template](https://specstream.ai/dora-register-of-information-template), [EU AI Act vendor inventory](https://specstream.ai/eu-ai-act-vendor-inventory) and the [Subprocessor Monitor](https://specstream.ai/subprocessor-monitor)
* Open samples with DOIs: [SaaS AI subprocessors and trust center graph 2026](https://zenodo.org/records/24809746) and [SaaS tech churn and vendor switching signals 2026](https://zenodo.org/records/24810779)
* API reference, quickstarts and the MCP server: [specstream.ai/docs](https://specstream.ai/docs)
* Every request ready to run in Postman: [SpecStream API collection](https://www.postman.com/specstream-9463290/specstream/collection/b1o0cmn/specstream-api)
* Ready datasets searched in plain words: [dataset finder](https://specstream.ai/tools/dataset-finder)
* Current offers: [specstream.ai/deals](https://specstream.ai/deals)
* Monthly plans: Starter $49, Growth $199 and Scale $499, each fee paid back as API credit; Enterprise from $2,500 a month. Every new account starts with $2 of credit, no card: [specstream.ai/pricing](https://specstream.ai/pricing)

## License

The data is licensed under [CC BY 4.0](LICENSE): use it for anything, with credit to SpecStream and a link to this repository. The scripts are MIT licensed ([LICENSE-CODE](LICENSE-CODE)).

## Full Empirical Report & Companion Research (December 2026)

- **Full Report:** [State of SaaS AI infrastructure 2026: Anthropic leads OpenAI (1,942 vs 1,832) across 6,807 trust centers](https://specstream.ai/blog/state-of-saas-ai-infrastructure-2026-subprocessor-report)
- **Live Searchable Directory:** [specstream.ai/data/subprocessors](https://specstream.ai/data/subprocessors)
- **Weekly Change Monitor:** [specstream.ai/subprocessor-monitor](https://specstream.ai/subprocessor-monitor)
- **Hugging Face Papers & Artifacts:** [SpecStreamAI/web-infrastructure-papers-2026](https://huggingface.co/datasets/SpecStreamAI/web-infrastructure-papers-2026)
- **Benchmark Raw Traces (#1 across 15 public search and extraction boards):** [SpecStreamAI/benchmark-results](https://huggingface.co/datasets/SpecStreamAI/benchmark-results)

## EU DORA Concentration & Hyperscaler Lock-In

![Cloud concentration and multi-model stacks across 6,807 trust centers](charts/hyperscaler-concentration-dora-2026.svg)


Across all 74,008 subprocessor edges in the November 29, 2026 snapshot:
- **Top 10 vendors** hold **25.93%** of all disclosed edges (19,188 / 74,008)
- **Top 50 vendors** hold **49.90%** of all disclosed edges (36,932 / 74,008)
- **Top 100 vendors** hold **58.07%** of all disclosed edges (42,980 / 74,008)
- **Single-hyperscaler dependency:** Of 3,634 companies naming AWS, Google Cloud, or Microsoft Azure, **2,849 (78.4%)** depend on a single cloud provider (2,137 rely solely on AWS), 663 (18.2%) name two, and only 122 (3.4%) name all three.

## Press and custom slices

Journalists, analysts, and researchers who want custom slices (by vendor, category, dual-stack overlap, or weekly churn) can write to Tarek Etman at `tarek@specstream.ai`. All CSVs in `data/` and SVG charts in `charts/` are CC BY 4.0.

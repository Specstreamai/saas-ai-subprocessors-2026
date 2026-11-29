"""The same analysis from Python, with DuckDB as the SQL engine.

    pip install duckdb
    python3 scripts/analyze.py
"""

from pathlib import Path

import duckdb

DATA = Path(__file__).resolve().parent.parent / "data"
AI = str(DATA / "ai_subprocessor_rankings.csv")
TOP = str(DATA / "vendor_rankings_top500.csv")
SAMPLE = str(DATA / "company_subprocessor_sample_1000.csv")


def show(title: str, sql: str, *params: str) -> None:
    print(f"\n{title}")
    duckdb.sql(sql, params=list(params)).show(max_width=140)


show(
    "AI model vendors by companies that name them",
    "SELECT rank, vendor, companies, share_of_companies_pct FROM read_csv_auto(?) ORDER BY rank LIMIT 10",
    AI,
)
show(
    "Anthropic against OpenAI",
    "SELECT vendor, companies, share_of_companies_pct FROM read_csv_auto(?) WHERE vendor IN ('Anthropic', 'OpenAI')",
    AI,
)
show(
    "Top 10 vendors overall",
    "SELECT rank, vendor, category, companies FROM read_csv_auto(?) ORDER BY rank LIMIT 10",
    TOP,
)
show(
    "Sample rows that name an AI vendor, with the page they came from",
    """SELECT s.company, s.vendor, s.service, s.source_url
       FROM read_csv_auto(?) s JOIN read_csv_auto(?) a USING (vendor)
       ORDER BY a.rank, s.company LIMIT 10""",
    SAMPLE,
    AI,
)

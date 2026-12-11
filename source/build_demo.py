"""Generate synthetic records, check the SQL logic locally and build the static demo."""
import csv
import json
import sqlite3
from datetime import date, timedelta
from pathlib import Path

ROOT = Path(__file__).resolve().parent
OUT = ROOT / "public"
KEY = ("report_date", "platform", "campaign_id")
METRICS = ("impressions", "clicks", "conversions", "spend_cents", "revenue_cents")
RAW = KEY + METRICS + ("loaded_at", "load_id")
REFERENCE = KEY + ("spend_cents", "conversions")
PLATFORMS = ("Google Ads", "Meta Ads", "TikTok Ads")
RETRIES = {(2, 0, 0), (7, 1, 0), (11, 2, 0)}
CORRECTIONS = {(4, 0, 1), (9, 2, 1)}


def fixtures():
    raw, reference = [], []
    for day in range(14):
        report_date = str(date(2026, 11, 1) + timedelta(days=day))
        for channel, platform in enumerate(PLATFORMS):
            for segment in range(2):
                # IDs can overlap between platforms, so platform is part of the key.
                campaign = f"CAM-{segment + 1:02d}"
                key = (report_date, platform, campaign)
                impressions = 3400 + 230 * day + 560 * channel + 180 * (day % 3) + 260 * segment
                clicks = 91 + 7 * day + 20 * channel + 9 * segment
                conversions = 4 + (day + channel) % 8 + 2 * channel
                spend = 6500 + 370 * day + 900 * channel + 850 * (day % 4) + 385 * segment
                revenue = conversions * (4100 - 520 * channel)
                row = key + (impressions, clicks, conversions, spend, revenue)
                load_id = ((day * len(PLATFORMS) + channel) * 2 + segment) * 2 + 1
                case = day, channel, segment
                initial = key + (impressions, clicks, conversions - 1, spend - 1200, revenue) if case in CORRECTIONS else row
                raw.append(initial + (f"{report_date} 23:45:00", load_id))
                if case in RETRIES or case in CORRECTIONS:
                    raw.append(row + (f"{report_date} 23:50:00", load_id + 1))
                reference.append(key + (spend, conversions))
    return raw, reference


def write_csv(path, columns, rows):
    with path.open("w", newline="", encoding="utf-8") as output:
        writer = csv.writer(output)
        writer.writerow(columns)
        writer.writerows(rows)


def bigquery_literal(column, value):
    if isinstance(value, int):
        return str(value)
    quoted = "'" + value.replace("'", "''") + "'"
    prefix = {"report_date": "DATE ", "loaded_at": "TIMESTAMP "}.get(column, "")
    return prefix + quoted


def create_table_sql(name, columns, rows):
    types = {"report_date": "DATE", "platform": "STRING", "campaign_id": "STRING",
             "loaded_at": "TIMESTAMP"}
    schema = ", ".join(f"{column} {types.get(column, 'INT64')}" for column in columns)
    values = ",\n".join(
        "  (" + ", ".join(bigquery_literal(column, value) for column, value in zip(columns, row)) + ")"
        for row in rows
    )
    return f"CREATE TEMP TABLE {name} ({schema});\nINSERT INTO {name} VALUES\n{values};\n"


def sqlite_table(db, name, columns, rows):
    schema = ", ".join(
        f"{column} " + ("TEXT" if column in KEY + ("loaded_at",) else "INTEGER")
        for column in columns
    )
    db.execute(f"CREATE TABLE {name} ({schema})")
    placeholders = ", ".join("?" for _ in columns)
    db.executemany(f"INSERT INTO {name} VALUES ({placeholders})", rows)


COMPARISON_SQL = """
SELECT r.report_date, r.platform, SUM(r.spend_cents) AS raw_spend,
       MAX(p.export_spend) AS export_spend, COUNT(*) - MAX(p.source_rows) AS extra_rows
FROM raw_campaigns r
JOIN (
  SELECT report_date, platform, SUM(spend_cents) AS export_spend,
         COUNT(*) AS source_rows
  FROM platform_totals
  GROUP BY report_date, platform
) p USING (report_date, platform)
GROUP BY r.report_date, r.platform
ORDER BY r.report_date, r.platform;
"""

INVESTIGATION_SQL = """
WITH history AS (
  SELECT report_date, platform, campaign_id,
         COUNT(*) AS load_count, SUM(spend_cents) AS raw_spend_cents,
         MIN(spend_cents) AS min_spend, MAX(spend_cents) AS max_spend,
         MIN(conversions) AS min_conversions, MAX(conversions) AS max_conversions
  FROM raw_campaigns
  GROUP BY report_date, platform, campaign_id
)
SELECT q.*, h.load_count, h.raw_spend_cents,
       h.raw_spend_cents - q.export_spend_cents AS raw_gap_cents,
       CASE
         WHEN q.status != 'match' THEN 'reconciliation failed'
         WHEN h.load_count = 1 THEN 'single load'
         WHEN h.min_spend != h.max_spend
           OR h.min_conversions != h.max_conversions THEN 'corrected snapshot'
         ELSE 'retry duplicate'
       END AS load_event
FROM campaign_qa q
LEFT JOIN history h USING (report_date, platform, campaign_id)
ORDER BY report_date, platform, campaign_id;
"""

def build():
    OUT.mkdir(exist_ok=True)
    raw, reference = fixtures()
    write_csv(OUT / "raw_campaigns.csv", RAW, raw)
    write_csv(OUT / "platform_totals.csv", REFERENCE, reference)
    pipeline = (ROOT / "pipeline.sql").read_text(encoding="utf-8")
    report = (ROOT / "report.sql").read_text(encoding="utf-8")
    checks = (ROOT / "checks.sql").read_text(encoding="utf-8")
    setup = create_table_sql("raw_campaigns", RAW, raw)
    setup += create_table_sql("platform_totals", REFERENCE, reference)
    (OUT / "bigquery-demo.sql").write_text(
        "-- Campaign Reporting QA | Synthetic USD data | Run as one GoogleSQL script.\n"
        + setup + "\n" + pipeline
        + "\n" + checks + "\n" + report + COMPARISON_SQL + "\n" + INVESTIGATION_SQL,
        encoding="utf-8"
    )
    with sqlite3.connect(":memory:") as db:
        db.row_factory = sqlite3.Row
        db.create_function("SAFE_DIVIDE", 2, lambda numerator, denominator:
                           numerator / denominator if denominator else None)
        sqlite_table(db, "raw_campaigns", RAW, raw)
        sqlite_table(db, "platform_totals", REFERENCE, reference)
        db.executescript(pipeline.replace("UNION DISTINCT", "UNION"))
        clean = [dict(row) for row in db.execute(report)]
        comparison = [dict(row) for row in db.execute(COMPARISON_SQL)]
        audit = [dict(row) for row in db.execute(INVESTIGATION_SQL)]
        assert len(audit) == 84 and all(row["status"] == "match" for row in audit)
        assert len(raw) == 89 and len(clean) == len(comparison) == 42
        assert sum(row["extra_rows"] for row in comparison) == 5
        assert sum(row["load_event"] == "retry duplicate" for row in audit) == 3
        assert sum(row["load_event"] == "corrected snapshot" for row in audit) == 2
        assert all(a["spend_cents"] == b["export_spend"] for a, b in zip(clean, comparison))
        assert all(0 < row["conversions"] <= row["clicks"] <= row["impressions"] for row in clean)
        # Confirm the checks would flag wrong totals and missing rows.
        db.execute("INSERT INTO platform_totals VALUES (?, ?, ?, ?, ?)",
                   ("2026-11-30", "Synthetic", "MISSING", 100, 1))
        db.execute("UPDATE platform_totals SET spend_cents = spend_cents + 1 WHERE report_date = ?",
                   ("2026-11-01",))
        db.execute("DELETE FROM platform_totals WHERE report_date = ? AND campaign_id = ?",
                   ("2026-11-02", "CAM-01"))
        db.execute("DROP TABLE campaign_qa")
        db.execute("DROP TABLE campaign_daily")
        db.executescript(pipeline.replace("UNION DISTINCT", "UNION"))
        bad = {row["status"] for row in db.execute(INVESTIGATION_SQL)}
        assert {"mismatch", "missing in warehouse", "missing in export"} <= bad
    template = (ROOT / "dashboard.html").read_text(encoding="utf-8")
    payload = json.dumps({"clean": clean, "comparison": comparison, "audit": audit}, separators=(",", ":"))
    (OUT / "index.html").write_text(template.replace("__PORTFOLIO_DATA__", payload), encoding="utf-8")
    gap = sum(row["raw_spend"] - row["export_spend"] for row in comparison)
    print(f"{len(audit)} reconciled campaign-days, 3 retries, 2 corrections, ${gap / 100:.2f} raw overcount.")


if __name__ == "__main__":
    build()

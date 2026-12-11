# Campaign Reporting QA

An English-language portfolio demo for a reporting and dashboard role. All records are synthetic and contain no employer or client data. The demo was built with Codex assistance and is intended for hands-on practice before interview use.

## Open the dashboard

Open the [published dashboard](https://nicolasmendoza343.github.io/portfolio-campaign-reporting/) or open `index.html` locally. It works offline. Filter by platform or date, compare raw warehouse spend with the reference export, and review the campaign-level investigation. The table distinguishes exact retries from revised snapshots. The clean KPIs use the latest complete snapshot per campaign, platform and day.

## Reproduce the case

1. From the repository root, run `python source/build_demo.py` with Python 3.10 or later. It creates both CSV inputs, rebuilds the dashboard, and runs local checks.
2. To run in BigQuery, open `bigquery-demo.sql` and execute it as one GoogleSQL script in a project you can use. It creates temporary tables only. The script displays the clean dashboard extract, the spend comparison and the reconciliation status.
3. To build the same report in Looker Studio, export the first result as CSV, import it, and use `report_date` for the trend and `platform` as a filter. Sum the additive columns before calculating CPA, CTR or ROAS. The HTML preview uses the same aggregation rules.

The included results were verified locally using SQLite for the query logic and Python for the fixtures, assertions and HTML rendering. The supplied GoogleSQL script is ready for a BigQuery run. No BigQuery job or Looker Studio report was deployed for this demo.

## The issue

The grain is one campaign per platform and date. Campaign IDs repeat across platforms, so omitting the platform would join unrelated campaigns. The mock feeds share a day boundary, USD currency, and conversion definitions. Each warehouse row is a complete daily snapshot. Three exact retries add the same version twice. Two corrected snapshots replace earlier versions that had lower spend and conversion counts. The fix keeps the latest load per key, then checks cleaned spend and conversions against the reference export. Local fault-injection checks validate both directions of missing keys and a totals mismatch.

## How to explain it in an interview

Open the dashboard, switch to **Raw warehouse**, and compare the line items from one affected day with the reference export. Switch back to **Clean warehouse** and explain why the business key consists of platform, campaign ID and date. Point to the gap, then explain what should happen if a reconciliation check fails.

Practice wording in simple English:

> In my portfolio demo, I compared warehouse spend with a synthetic platform export. Some records were exact retries and others were corrections to an earlier load. I kept the latest snapshot for each campaign, platform and day, then compared spend and conversions with the export. After the fix, both matched.

Describe this as a synthetic demo when asked. If the form asks for a situation you personally investigated, use the demo after running it and checking the results yourself, or use a real example you can describe without client details.

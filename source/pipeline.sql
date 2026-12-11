-- GoogleSQL. Run after defining the temporary input tables.
CREATE TEMP TABLE campaign_daily AS
WITH ranked AS (
  SELECT *,
    ROW_NUMBER() OVER (
      PARTITION BY report_date, platform, campaign_id
      ORDER BY loaded_at DESC, load_id DESC
    ) AS load_rank
  FROM raw_campaigns
)
SELECT report_date, platform, campaign_id, impressions, clicks,
       conversions, spend_cents, revenue_cents
FROM ranked
WHERE load_rank = 1;

CREATE TEMP TABLE campaign_qa AS
WITH keys AS (
  SELECT report_date, platform, campaign_id FROM campaign_daily
  UNION DISTINCT
  SELECT report_date, platform, campaign_id FROM platform_totals
)
SELECT k.report_date, k.platform, k.campaign_id,
       c.spend_cents AS warehouse_spend_cents,
       p.spend_cents AS export_spend_cents,
       c.spend_cents - p.spend_cents AS spend_gap_cents,
       c.conversions - p.conversions AS conversion_gap,
       CASE
         WHEN c.campaign_id IS NULL THEN 'missing in warehouse'
         WHEN p.campaign_id IS NULL THEN 'missing in export'
         WHEN c.spend_cents != p.spend_cents
           OR c.conversions != p.conversions THEN 'mismatch'
         ELSE 'match'
       END AS status
FROM keys k
LEFT JOIN campaign_daily c USING (report_date, platform, campaign_id)
LEFT JOIN platform_totals p USING (report_date, platform, campaign_id);

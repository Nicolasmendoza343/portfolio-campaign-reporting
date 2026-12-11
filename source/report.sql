-- Select this result for the dashboard extract.
SELECT report_date, platform,
       SUM(impressions) AS impressions,
       SUM(clicks) AS clicks,
       SUM(conversions) AS conversions,
       SUM(spend_cents) AS spend_cents,
       SUM(revenue_cents) AS revenue_cents,
       SAFE_DIVIDE(SUM(clicks), SUM(impressions)) AS ctr,
       SAFE_DIVIDE(SUM(spend_cents), SUM(conversions)) / 100 AS cpa_usd,
       SAFE_DIVIDE(SUM(revenue_cents), SUM(spend_cents)) AS roas
FROM campaign_daily
GROUP BY report_date, platform
ORDER BY report_date, platform;

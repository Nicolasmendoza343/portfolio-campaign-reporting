-- BigQuery assertions. A failed check stops the script before reporting.
ASSERT (
  SELECT COUNT(*) = 0 FROM campaign_qa WHERE status != 'match'
) AS 'Every campaign-day must match the source spend and conversion counts';

ASSERT (
  SELECT COUNT(*) = 0 FROM campaign_daily
  WHERE spend_cents < 0 OR clicks < 0 OR clicks > impressions
    OR conversions < 0 OR conversions > clicks
) AS 'Campaign counts and costs must be within the expected ranges';

ASSERT (
  SELECT COUNT(*) = 0
  FROM (
    SELECT report_date, platform, campaign_id
    FROM campaign_daily
    GROUP BY report_date, platform, campaign_id
    HAVING COUNT(*) != 1
  )
) AS 'Exactly one warehouse row per campaign, platform and date';

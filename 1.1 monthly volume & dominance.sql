WITH monthly_counts AS (
  SELECT 
    published_month,
    FORMAT_TIMESTAMP('%B', published_timestamp) AS month_name,
    COUNT(*) AS article_count
  FROM `air_pollution_coverage.cleaned_data`
  GROUP BY 1, 2
),
averages AS (
  SELECT 
    AVG(article_count) AS avg_other_months
  FROM monthly_counts
  WHERE published_month != 8 -- Exclude August to find the true baseline average
)
SELECT 
  m.month_name,
  m.article_count,
  ROUND(m.article_count / a.avg_other_months, 2) AS times_higher_than_baseline_avg
FROM monthly_counts m
CROSS JOIN averages a
ORDER BY m.published_month ASC;
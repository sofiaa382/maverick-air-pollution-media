SELECT
  CASE 
    WHEN total_interactions = 0 THEN '0 interactions'
    WHEN total_interactions BETWEEN 1 AND 10 THEN '1 - 10'
    WHEN total_interactions BETWEEN 11 AND 100 THEN '11 - 100'
    WHEN total_interactions BETWEEN 101 AND 1000 THEN '101 - 1,000'
    ELSE '> 1,000 interactions'
  END AS engagement_tier,
  COUNT(*) AS article_count,
  ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER(), 1) AS percentage
FROM `air_pollution_coverage.cleaned_data`
GROUP BY 1
ORDER BY 
  CASE engagement_tier
    WHEN '0 interactions' THEN 1
    WHEN '1 - 10' THEN 2
    WHEN '11 - 100' THEN 3
    WHEN '101 - 1,000' THEN 4
    ELSE 5
  END;
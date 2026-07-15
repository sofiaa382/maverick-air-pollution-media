SELECT 
  website,
  COUNT(*) AS article_volume,
  ROUND(AVG(total_interactions), 1) AS avg_engagement_per_article,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS volume_rank,
  RANK() OVER (ORDER BY AVG(total_interactions) DESC) AS efficiency_rank
FROM `air_pollution_coverage.cleaned_data`
GROUP BY 1
HAVING article_volume >= 20
ORDER BY avg_engagement_per_article DESC
LIMIT 5;

SELECT 
  website,
  COUNT(*) AS article_volume
FROM `air_pollution_coverage.cleaned_data`
GROUP BY 1
HAVING article_volume >= 20
ORDER BY article_volume DESC
LIMIT 5;

SELECT 
  website,
  COUNT(*) AS article_volume,
  ROUND(AVG(total_interactions), 1) AS avg_engagement_per_article
FROM `air_pollution_coverage.cleaned_data`
GROUP BY 1
HAVING article_volume >= 20
ORDER BY avg_engagement_per_article DESC
LIMIT 5;

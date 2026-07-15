SELECT 
  published_date,
  COUNT(*) AS daily_article_count
FROM `air_pollution_coverage.cleaned_data`
WHERE published_month = 8
GROUP BY 1
ORDER BY 1 ASC;
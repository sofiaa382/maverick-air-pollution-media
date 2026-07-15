SELECT 
  published_date,
  headline,
  website,
  total_interactions
FROM `air_pollution_coverage.cleaned_data`
WHERE published_date BETWEEN '2023-08-11' AND '2023-08-14'
ORDER BY total_interactions DESC
LIMIT 15;

SELECT 
  published_date,
  headline,
  website,
  total_interactions
FROM `air_pollution_coverage.cleaned_data`
WHERE published_month = 9
ORDER BY total_interactions DESC
LIMIT 15;
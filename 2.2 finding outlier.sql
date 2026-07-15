SELECT 
  published_date,
  headline, 
  website, 
  total_interactions,
  facebook_total,
  twitter_influencer_shares
FROM `air_pollution_coverage.cleaned_data`
ORDER BY total_interactions DESC
LIMIT 1;
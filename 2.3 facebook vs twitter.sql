SELECT 
  website,
  SUM(facebook_total) AS total_facebook_engagement,
  SUM(twitter_influencer_shares) AS total_twitter_influencer_shares,
  COUNT(*) AS total_articles_published
FROM `air_pollution_coverage.cleaned_data`
GROUP BY 1
HAVING total_articles_published >= 5
ORDER BY total_facebook_engagement DESC;
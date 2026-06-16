-- analysis.sql : reproduces the poster's headline findings in SQL.

-- F1. Current smoking rate  (poster: 31.3%)
SELECT COUNT(*) AS n,
       SUM(is_smoker='Yes') AS smokers,
       ROUND(100.0*SUM(is_smoker='Yes')/COUNT(*),1) AS smoker_pct
FROM responses;

-- F2. Of smokers, share who started AFTER university  (poster: ~half)
SELECT SUM(smoking_onset='After university') AS started_after_uni,
       SUM(is_smoker='Yes') AS total_smokers,
       ROUND(100.0*SUM(smoking_onset='After university')/SUM(is_smoker='Yes'),1) AS pct_after
FROM responses;

-- F3. HEADLINE: among NEW (after-uni) smokers, share with friends who smoke
--     (Half/Most/All)  (poster: 60%)
SELECT SUM(friends_who_smoke IN ('Half','Most','All')) AS have_smoking_friends,
       COUNT(*) AS new_uni_smokers,
       ROUND(100.0*SUM(friends_who_smoke IN ('Half','Most','All'))/COUNT(*),1) AS pct
FROM responses
WHERE smoking_onset='After university';

-- F4. Mean daily stress: smokers vs non-smokers  (poster: 3.40 vs 3.95)
SELECT is_smoker,
       ROUND(AVG(daily_stress_score),2) AS mean_daily_stress
FROM responses
GROUP BY is_smoker;

-- F5. Cross-tab: smoking onset by friends-who-smoke (mirrors poster Chart 1)
SELECT friends_who_smoke,
       SUM(is_smoker='No') AS dont_smoke,
       SUM(smoking_onset='After university') AS after_uni,
       SUM(smoking_onset='Before university') AS before_uni
FROM responses
GROUP BY friends_who_smoke
ORDER BY CASE friends_who_smoke WHEN 'None' THEN 1 WHEN 'Few' THEN 2
         WHEN 'Half' THEN 3 WHEN 'Most' THEN 4 ELSE 5 END;

-- F6. Cross-tab: smoking onset by stress level (mirrors poster Chart 2)
SELECT stress_level,
       SUM(is_smoker='No') AS dont_smoke,
       SUM(smoking_onset='After university') AS after_uni,
       SUM(smoking_onset='Before university') AS before_uni
FROM responses
GROUP BY stress_level
ORDER BY CASE stress_level WHEN 'Slight' THEN 1 WHEN 'Moderate' THEN 2
         WHEN 'High' THEN 3 ELSE 4 END;

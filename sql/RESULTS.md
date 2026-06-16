# SQL results

_Run of `analysis.sql` against the reconstructed 83-response dataset._

### F1 - Current smoking rate

| n | smokers | smoker_pct |
|---|---|---|
| 83 | 26 | 31.3 |

### F2 - Smokers who started after university

| started_after_uni | total_smokers | pct_after |
|---|---|---|
| 13 | 26 | 50.0 |

### F3 - New smokers with friends who smoke

| have_smoking_friends | new_uni_smokers | pct |
|---|---|---|
| 8 | 13 | 61.5 |

### F4 - Mean daily stress: smokers vs non-smokers

| is_smoker | mean_daily_stress |
|---|---|
| No | 4.14 |
| Yes | 3.42 |

### F5 - Onset by friends-who-smoke (Chart 1)

| friends_who_smoke | dont_smoke | after_uni | before_uni |
|---|---|---|---|
| None | 14 | 4 | 0 |
| Few | 10 | 1 | 4 |
| Half | 9 | 3 | 2 |
| Most | 11 | 4 | 4 |
| All | 13 | 1 | 3 |

### F6 - Onset by stress level (Chart 2)

| stress_level | dont_smoke | after_uni | before_uni |
|---|---|---|---|
| Slight | 17 | 0 | 4 |
| Moderate | 16 | 5 | 5 |
| High | 12 | 1 | 4 |
| Extreme | 12 | 7 | 0 |

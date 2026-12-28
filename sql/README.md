# SQL Analysis - Campus Smoking-Behaviour Survey

SQL companion to the research poster **"The Influence of Campus Life on Students'
Smoking Behavior"** (Constructor University, 2025-26). It reproduces the poster's
headline findings from data reconstructed from the poster's totals, using SQL.

> **Data note:** `data/survey_responses.csv` is an 83-row dataset **reconstructed
> from the poster's published aggregates** so the queries reproduce the reported
> figures. Replace it with the raw Google Forms export (same columns) to regenerate
> exact per-cell counts.

## What the SQL shows (see `RESULTS.md`)
- **31.3%** of the sample are current smokers
- **~half** of smokers started **after** starting university
- **~60%** of new (after-university) smokers have friends who smoke
- Non-smokers report **higher** mean daily stress than smokers (the poster's
  counter-intuitive finding: stress is not the driver)
- Cross-tabs of smoking onset by friends-who-smoke and by stress level
  (the two poster charts, regenerated in SQL)

## Run it (free, no install beyond SQLite)
```bash
sqlite3 survey.db < schema.sql
sqlite3 survey.db <<'SQL'
.mode csv
.import --skip 1 data/survey_responses.csv responses
SQL
sqlite3 survey.db < analysis.sql
```
Or open the included pre-built `survey.db` in DB Browser for SQLite.

## Skills demonstrated
Conditional aggregation, `GROUP BY`, cross-tabulation, filtering, and translating a
published quantitative study into reproducible SQL queries.

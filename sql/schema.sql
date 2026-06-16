-- schema.sql : campus smoking-behaviour survey (companion to the poster)
DROP TABLE IF EXISTS responses;
CREATE TABLE responses (
    respondent_id     INTEGER PRIMARY KEY,
    is_smoker         TEXT,   -- Yes / No
    smoking_onset     TEXT,   -- Before university / After university / N/A
    friends_who_smoke TEXT,   -- None / Few / Half / Most / All
    stress_level      TEXT,   -- Slight / Moderate / High / Extreme
    daily_stress_score INTEGER -- 1..5
);

# Resume Bullets — Wildlife Conservation Analytics Project

---

## For Data Analyst Resume

### Project Title (use one of these):
- **Wildlife Conservation Analytics | Python · SQL · Power BI**
- **Kanha National Park — Population & Threat Analysis | Python · Pandas · SQL**

---

### ATS-Optimized Bullet Points

**Cleaning & Engineering**
- Cleaned and standardized 2 datasets (60 sightings + 20 poaching incidents) using Python and Pandas — fixed date types, normalized categorical columns, and engineered `season` and `month` features for time-series analysis
- Applied `.str.strip().str.title()` normalization on 6 categorical columns and mapped ordinal severity labels (Low/Medium/High/Critical) to numeric scores for quantitative aggregation

**Analysis & Insights**
- Performed zone-wise wildlife activity analysis identifying Zone A as the highest poaching hotspot with 9 incidents and avg severity score of 3.2/4.0, leading to a recommendation for increased night patrols
- Analyzed 8-month Bengal Tiger sighting trend revealing a 2-month injured animal recovery period (Jan–Feb 2023), with full health recovery confirmed by March through sequential sighting records
- Conducted seasonal sighting analysis across Winter, Summer, and Monsoon — identified Summer as peak activity season (32 sightings, +60% vs Monsoon) driven by waterhole congregation behavior
- Discovered Bengal Tiger accounts for 55% of all poaching incidents with 5 Critical-severity cases — directly informing forest department resource allocation decisions
- Built poaching vs sightings correlation scatter plot revealing Zone D wolf population declining despite low poaching — flagged as monitoring gap for further investigation

**SQL**
- Wrote 10 SQL queries covering species sighting trends, zone threat levels, seasonal poaching patterns, arrest effectiveness by incident type, and injured animal tracking using GROUP BY, CASE WHEN, subqueries, and LEFT JOIN
- Designed zone threat classification query using CASE WHEN with poaching thresholds — categorized 4 zones into High / Medium / Low risk tiers for operational planning

**Visualization & Reporting**
- Built 7 charts using Matplotlib and Seaborn — including heatmap (zone × species), dual-axis bar+line (severity vs arrest rate), scatter with trend line (poaching vs sightings), and annotated time-series
- Delivered a final conservation summary report with 5 data-driven recommendations for ranger deployment, camera trap placement, and cross-border coordination on elephant ivory poaching

---

## 30-Second Project Pitch (for interviews)

> "I built a wildlife conservation analytics project for a national park scenario. I had two datasets — ranger sightings and poaching incidents — both with data quality issues like wrong date types and inconsistent text. After cleaning, I did 7 analyses: species trends, zone activity, seasonal patterns, tiger population trend, poaching hotspots, and a cross-analysis of where poaching and sightings overlap. The key insight was that Zone A had 9 poaching incidents with 5 critical cases — all targeting Bengal Tigers — and I recommended increased night patrols there. I also tracked an injured tiger across sightings and confirmed it recovered within 13 days. Everything was backed by SQL queries and 7 charts in Matplotlib."

---

## Metrics to cite in interviews

| Metric | Value |
|---|---|
| Dataset size | 60 sightings + 20 poaching incidents |
| Time period | Jan–Aug 2023 (8 months) |
| Species covered | 5 (Tiger, Elephant, Wolf, Bear, Deer) |
| Zones analyzed | 4 |
| Charts produced | 7 |
| SQL queries | 10 |
| Arrest rate | 45% overall (rangers) |
| Top finding | Tiger = 55% of all poaching targets |
| Seasonal insight | Summer sightings 60% higher than Monsoon |

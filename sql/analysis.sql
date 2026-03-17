-- ============================================================
-- Wildlife Conservation SQL Analysis
-- Kanha National Park | Jan – Aug 2023
-- Compatible with: SQLite, PostgreSQL, MySQL
-- ============================================================
-- HOW TO USE:
--   1. Load sightings_clean.csv  → table: sightings
--   2. Load poaching_clean.csv   → table: poaching
--   3. Run queries one by one
-- ============================================================


-- ── Q1: How many times was each species sighted? ─────────────
-- INSIGHT: Shows which species are thriving vs potentially declining
SELECT
    species,
    COUNT(*)            AS total_sightings,
    SUM(count)          AS total_animals_counted,
    ROUND(AVG(count),1) AS avg_group_size
FROM sightings
GROUP BY species
ORDER BY total_sightings DESC;


-- ── Q2: Which zone has the most wildlife activity? ───────────
-- INSIGHT: Helps prioritize conservation resources per zone
SELECT
    zone,
    COUNT(*)        AS total_sightings,
    COUNT(DISTINCT species) AS species_diversity,
    SUM(count)      AS total_animals
FROM sightings
GROUP BY zone
ORDER BY total_sightings DESC;


-- ── Q3: How do sightings change across seasons? ──────────────
-- INSIGHT: Summer peaks — animals at waterholes. Monsoon dips — vegetation blocks visibility.
SELECT
    season,
    COUNT(*)   AS sightings,
    SUM(count) AS animals_counted
FROM sightings
GROUP BY season
ORDER BY
    CASE season
        WHEN 'Winter'  THEN 1
        WHEN 'Summer'  THEN 2
        WHEN 'Monsoon' THEN 3
    END;


-- ── Q4: Monthly tiger sighting trend ─────────────────────────
-- INSIGHT: Track population trend over time — is it growing or declining?
SELECT
    month_year,
    COUNT(*)  AS tiger_sightings,
    SUM(CASE WHEN health = 'Injured' THEN 1 ELSE 0 END) AS injured_count
FROM sightings
WHERE species = 'Bengal Tiger'
GROUP BY month_year
ORDER BY month_year;


-- ── Q5: Which zone has the most poaching incidents? ──────────
-- INSIGHT: Zone A (Tiger Core) is the highest risk zone
SELECT
    zone,
    COUNT(*)                                   AS total_incidents,
    ROUND(AVG(severity_score), 2)              AS avg_severity,
    SUM(CASE WHEN severity = 'Critical' THEN 1 ELSE 0 END) AS critical_count,
    SUM(CASE WHEN arrested = 'Yes'      THEN 1 ELSE 0 END) AS arrests_made,
    ROUND(
        SUM(CASE WHEN arrested = 'Yes' THEN 1.0 ELSE 0 END) /
        COUNT(*) * 100, 1
    )                                          AS arrest_rate_pct
FROM poaching
GROUP BY zone
ORDER BY total_incidents DESC;


-- ── Q6: Which species is most targeted by poachers? ──────────
-- INSIGHT: Tiger = 55% of all incidents; Elephant targeted for ivory
SELECT
    species_targeted,
    COUNT(*)                                   AS incidents,
    ROUND(AVG(severity_score), 2)              AS avg_severity,
    SUM(CASE WHEN severity = 'Critical' THEN 1 ELSE 0 END) AS critical_cases,
    ROUND(COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM poaching), 1)    AS pct_of_all_incidents
FROM poaching
GROUP BY species_targeted
ORDER BY incidents DESC;


-- ── Q7: How does poaching change season by season? ───────────
-- INSIGHT: See if poaching peaks coincide with low ranger visibility (Monsoon)
SELECT
    season,
    COUNT(*)                                   AS incidents,
    SUM(CASE WHEN severity = 'Critical' THEN 1 ELSE 0 END) AS critical_count,
    SUM(CASE WHEN arrested = 'Yes'      THEN 1 ELSE 0 END) AS arrests
FROM poaching
GROUP BY season
ORDER BY
    CASE season
        WHEN 'Winter'  THEN 1
        WHEN 'Summer'  THEN 2
        WHEN 'Monsoon' THEN 3
    END;


-- ── Q8: Zone comparison — sightings vs poaching ──────────────
-- INSIGHT: Zones with high poaching + declining sightings = urgent action needed
SELECT
    s.zone,
    s.sighting_count,
    COALESCE(p.incident_count, 0) AS poaching_incidents,
    CASE
        WHEN COALESCE(p.incident_count, 0) >= 5 THEN 'HIGH RISK'
        WHEN COALESCE(p.incident_count, 0) >= 3 THEN 'MEDIUM RISK'
        ELSE 'LOW RISK'
    END AS threat_level
FROM
    (SELECT zone, COUNT(*) AS sighting_count FROM sightings GROUP BY zone) s
LEFT JOIN
    (SELECT zone, COUNT(*) AS incident_count FROM poaching GROUP BY zone) p
    ON s.zone = p.zone
ORDER BY poaching_incidents DESC;


-- ── Q9: Arrest effectiveness by incident type ────────────────
-- INSIGHT: Are rangers better at catching snare trappers or active poachers?
SELECT
    type,
    COUNT(*)  AS total,
    SUM(CASE WHEN arrested = 'Yes' THEN 1 ELSE 0 END) AS arrests,
    ROUND(
        SUM(CASE WHEN arrested = 'Yes' THEN 1.0 ELSE 0 END) /
        COUNT(*) * 100, 1
    ) AS arrest_rate_pct
FROM poaching
GROUP BY type
ORDER BY arrest_rate_pct DESC;


-- ── Q10: Injured animal sightings ─────────────────────────────
-- INSIGHT: Track which species are being found injured (signals snare traps)
SELECT
    species,
    COUNT(*) AS injured_sightings,
    MIN(date) AS first_seen_injured,
    MAX(date) AS last_seen_injured
FROM sightings
WHERE health = 'Injured'
GROUP BY species
ORDER BY injured_sightings DESC;

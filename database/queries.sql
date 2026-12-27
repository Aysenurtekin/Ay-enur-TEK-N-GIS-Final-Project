-- GMT352 Solar PV Site Suitability Project
-- Five SQL queries for database analysis

-- Query 1: List highly suitable candidate sites
SELECT site_id, site_name, suitability_index, suitability_class
FROM candidate_sites
WHERE suitability_class = 'High'
ORDER BY suitability_index DESC;

-- Query 2: Calculate average score for each criterion
SELECT c.criterion_name, AVG(r.score) AS average_score
FROM analysis_results r
JOIN suitability_criteria c
ON r.criterion_id = c.criterion_id
GROUP BY c.criterion_name;

-- Query 3: Calculate weighted suitability score for each site
SELECT
    s.site_id,
    s.site_name,
    ROUND(SUM(r.score * c.weight), 2) AS weighted_score
FROM candidate_sites s
JOIN analysis_results r ON s.site_id = r.site_id
JOIN suitability_criteria c ON r.criterion_id = c.criterion_id
GROUP BY s.site_id, s.site_name
ORDER BY weighted_score DESC
LIMIT 10;

-- Query 4: Count candidate sites by suitability class
SELECT suitability_class, COUNT(*) AS site_count
FROM candidate_sites
GROUP BY suitability_class
ORDER BY site_count DESC;

-- Query 5: List land cover classes and their suitability scores
SELECT class_code, class_name, suitability_score
FROM land_cover
ORDER BY suitability_score DESC;

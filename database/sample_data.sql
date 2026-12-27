-- GMT352 Solar PV Site Suitability Project
-- Sample dataset: 200 artificial candidate sites
-- These records are synthetic and are created for database demonstration.

-- 1. Study area
INSERT INTO study_area (area_name, province, country)
VALUES ('Karaman Study Area', 'Karaman', 'Türkiye');

-- 2. Suitability criteria
INSERT INTO suitability_criteria
(criterion_name, description, weight)
VALUES
('Slope', 'Terrain slope suitability derived from DEM data.', 0.35),
('Land Cover', 'Land cover suitability based on ESA WorldCover classes.', 0.30),
('Global Horizontal Irradiation', 'Solar radiation suitability based on GHI data.', 0.35);

-- 3. Land cover classes
INSERT INTO land_cover
(class_code, class_name, suitability_score)
VALUES
(10, 'Tree Cover', 1),
(20, 'Shrubland', 4),
(30, 'Grassland', 4),
(40, 'Cropland', 2),
(50, 'Built-up', 0),
(60, 'Bare or Sparse Vegetation', 5),
(80, 'Permanent Water Bodies', 0),
(90, 'Herbaceous Wetland', 0);

-- 4. Generate 200 artificial candidate sites
INSERT INTO candidate_sites
(site_name, suitability_index, suitability_class)
SELECT
    'Synthetic Site ' || n,
    ROUND((1 + ((n * 37) % 301) / 100.0)::numeric, 2),
    CASE
        WHEN (1 + ((n * 37) % 301) / 100.0) >= 3.5
            THEN 'High'
        WHEN (1 + ((n * 37) % 301) / 100.0) >= 2.5
            THEN 'Moderate'
        WHEN (1 + ((n * 37) % 301) / 100.0) >= 1.5
            THEN 'Low'
        ELSE 'Very Low'
    END
FROM generate_series(1, 200) AS n;

-- 5. Generate criterion-based analysis results
INSERT INTO analysis_results
(site_id, criterion_id, score)
SELECT
    s.site_id,
    c.criterion_id,
    ((s.site_id * c.criterion_id) % 4) + 1
FROM candidate_sites s
CROSS JOIN suitability_criteria c;

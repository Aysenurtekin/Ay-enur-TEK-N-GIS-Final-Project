-- GMT352 Solar PV Site Suitability Project
-- Database schema using PostGIS

CREATE EXTENSION IF NOT EXISTS postgis;

CREATE TABLE study_area (
    area_id SERIAL PRIMARY KEY,
    area_name VARCHAR(100) NOT NULL,
    province VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    geom GEOMETRY(MultiPolygon, 32636)
);

CREATE TABLE suitability_criteria (
    criterion_id SERIAL PRIMARY KEY,
    criterion_name VARCHAR(100) NOT NULL,
    description TEXT,
    weight NUMERIC(4,2)
);

CREATE TABLE land_cover (
    land_cover_id SERIAL PRIMARY KEY,
    class_code INTEGER NOT NULL,
    class_name VARCHAR(100) NOT NULL,
    suitability_score INTEGER CHECK (suitability_score BETWEEN 0 AND 5)
);

CREATE TABLE candidate_sites (
    site_id SERIAL PRIMARY KEY,
    site_name VARCHAR(100) NOT NULL,
    suitability_index NUMERIC(4,2),
    suitability_class VARCHAR(50),
    geom GEOMETRY(Polygon, 32636)
);

CREATE TABLE analysis_results (
    result_id SERIAL PRIMARY KEY,
    site_id INTEGER REFERENCES candidate_sites(site_id),
    criterion_id INTEGER REFERENCES suitability_criteria(criterion_id),
    score NUMERIC(4,2),
    analysis_date DATE DEFAULT CURRENT_DATE
);

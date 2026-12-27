# Entity Relationship Diagram (ERD)

This diagram represents the five entities in the PostgreSQL/PostGIS database developed for the Solar PV Site Suitability Analysis project.

```mermaid
erDiagram
    STUDY_AREA {
        int area_id PK
        varchar area_name
        varchar province
        varchar country
        geometry geom
    }

    SUITABILITY_CRITERIA {
        int criterion_id PK
        varchar criterion_name
        text description
        numeric weight
    }

    LAND_COVER {
        int land_cover_id PK
        int class_code
        varchar class_name
        int suitability_score
    }

    CANDIDATE_SITES {
        int site_id PK
        varchar site_name
        numeric suitability_index
        varchar suitability_class
        geometry geom
    }

    ANALYSIS_RESULTS {
        int result_id PK
        int site_id FK
        int criterion_id FK
        numeric score
        date analysis_date
    }

    CANDIDATE_SITES ||--o{ ANALYSIS_RESULTS : has
    SUITABILITY_CRITERIA ||--o{ ANALYSIS_RESULTS : evaluates

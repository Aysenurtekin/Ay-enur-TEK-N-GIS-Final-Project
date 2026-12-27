# Sequence Diagram

This diagram illustrates the workflow of the Solar PV Site Suitability Analysis system, from spatial data preparation to the presentation of analysis results.

```mermaid
sequenceDiagram
    actor Analyst as GIS Analyst
    participant QGIS
    participant PostGIS
    participant DecisionMaker as Decision Maker

    Analyst->>QGIS: Load DEM, GHI and land cover data
    QGIS->>QGIS: Reproject and prepare spatial layers
    Analyst->>QGIS: Perform suitability analysis
    QGIS->>QGIS: Reclassify and combine criteria
    QGIS-->>Analyst: Generate suitability map

    Analyst->>PostGIS: Store study area and candidate sites
    PostGIS-->>Analyst: Confirm database records

    Analyst->>PostGIS: Execute SQL queries
    PostGIS-->>Analyst: Return analysis results

    Analyst->>DecisionMaker: Present suitability map and results
    DecisionMaker-->>Analyst: Review candidate sites

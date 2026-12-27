
# UML Class Diagram – Solar PV Site Suitability Analysis

This diagram represents the main classes, attributes and operations of the proposed Solar PV Site Suitability Analysis system.

```mermaid
classDiagram

class StudyArea {
    +int area_id
    +string area_name
    +string province
    +string country
    +geometry geom
    +loadBoundary()
    +displayStudyArea()
}

class SuitabilityCriteria {
    +int criterion_id
    +string criterion_name
    +string description
    +numeric weight
    +defineWeight()
    +updateCriteria()
}

class LandCover {
    +int land_cover_id
    +int class_code
    +string class_name
    +int suitability_score
    +assignScore()
    +getLandCoverClass()
}

class CandidateSites {
    +int site_id
    +string site_name
    +numeric suitability_index
    +string suitability_class
    +geometry geom
    +calculateSuitability()
    +classifySite()
}

class AnalysisResults {
    +int result_id
    +int site_id
    +int criterion_id
    +numeric score
    +date analysis_date
    +storeResult()
    +retrieveResults()
}

CandidateSites "1" --> "0..*" AnalysisResults : has
SuitabilityCriteria "1" --> "0..*" AnalysisResults : evaluates
```

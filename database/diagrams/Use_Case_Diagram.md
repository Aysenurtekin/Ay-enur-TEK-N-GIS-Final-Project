# Use Case Diagram

This diagram illustrates the main interactions between the users and the Solar PV Site Suitability Analysis system.

```mermaid
flowchart LR
    Analyst([GIS Analyst])
    Admin([Database Administrator])
    DecisionMaker([Decision Maker])

    subgraph System["Solar PV Site Suitability Analysis System"]
        UC1([Prepare spatial data])
        UC2([Perform suitability analysis])
        UC3([Visualize suitability map])
        UC4([Manage spatial database])
        UC5([Run SQL queries])
        UC6([Review suitable candidate sites])
        UC7([View analysis results])
    end

    Analyst --> UC1
    Analyst --> UC2
    Analyst --> UC3
    Admin --> UC4
    Admin --> UC5
    DecisionMaker --> UC6
    DecisionMaker --> UC7

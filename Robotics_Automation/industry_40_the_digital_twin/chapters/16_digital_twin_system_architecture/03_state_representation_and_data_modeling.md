## State Representation and Data Modeling


### Overview

State representation and data modeling define how a Digital Twin's internal model of its physical counterpart is structured, typed, and related to other twins in a broader asset hierarchy. This is distinct from the storage layer (which technology persists the data) and the synchronization loops (how the data gets updated) — data modeling concerns the **schema and semantics** of the twin state itself: what properties exist, how they are typed, how they relate to other entities, and how that structure is expressed in a machine-readable, ideally interoperable format.

### Why Data Modeling Is a First-Class Architectural Concern

**Key Points**

- An inconsistent or ad-hoc data model across twins of the same asset type prevents aggregation, comparison, and reuse of analytics models across a fleet.
- A well-designed data model separates static configuration properties from dynamic operational properties, and distinguishes measured properties from derived/computed properties.
- Interoperability with other systems (ERP, MES, external partner systems) depends on adherence to a standardized or well-documented schema rather than a proprietary internal structure.

[Inference] Poor data modeling discipline early in a twin program is commonly cited as a source of technical debt that compounds significantly as the number of twin instances and analytics models grows — a schema inconsistency affecting ten pump twins is a minor annoyance, but the same inconsistency across ten thousand twins can require substantial remediation effort, though the specific cost scaling is deployment-dependent.

### Core State Categories

A twin's state is typically decomposed into distinct categories, each with different update frequency and modeling requirements:

```mermaid
flowchart TD
    A[Twin State] --> B[Identity Properties]
    A --> C[Static Configuration Properties]
    A --> D[Dynamic Operational Properties]
    A --> E[Derived/Computed Properties]
    A --> F[Relationship Properties]
```

| State Category | Description | Update Frequency | Example |
| --- | --- | --- | --- |
| Identity | Unique identifiers binding the twin to a specific physical instance | Immutable (set once) | Serial number, asset tag |
| Static configuration | Properties that rarely change | Low (manual/scheduled) | Model number, installed capacity, firmware version |
| Dynamic operational | Live telemetry reflecting current physical state | High (seconds/real-time) | Temperature, RPM, pressure |
| Derived/computed | Values calculated from operational data via models | Variable (matches model cadence) | RUL estimate, health score, OEE |
| Relationship | Links to other twins in the hierarchy | Low to moderate | Parent asset, upstream/downstream connections, component composition |

### Identity and Asset Hierarchy Modeling

**Key Points**

- Every twin instance requires a globally unique identifier that persists across the asset's lifecycle, independent of any specific software system's internal ID scheme.
- Asset hierarchy modeling (how components relate to assets, assets to systems, systems to processes) should follow a consistent, ideally standardized structure such as **ISA-95** (enterprise-control system integration standard, defining a hierarchical model of enterprise, site, area, work center, and equipment).
- The hierarchy model must support both "part-of" composition relationships (component is part of asset) and "connected-to" topological relationships (asset A feeds into asset B).

```mermaid
flowchart TD
    A[Enterprise] --> B[Site]
    B --> C[Area]
    C --> D[Work Center / Production Line]
    D --> E[Equipment / Asset]
    E --> F[Component]
```

### Standardized Data Modeling Frameworks

**Key Points**

- Adopting a standardized schema (rather than a fully proprietary internal model) is the primary mechanism for achieving interoperability across platforms, vendors, and organizational boundaries.
- **Asset Administration Shell (AAS)**, defined within the RAMI 4.0 reference architecture, provides a standardized structure for describing an asset's properties, capabilities, and sub-models in a machine-readable format.
- **Digital Twin Definition Language (DTDL)** is a JSON-LD-based modeling language used by some cloud IoT platforms to define twin schemas (interfaces, properties, telemetry, relationships, commands).

An AAS-based model organizes an asset's digital representation into **submodels** — logical groupings of related properties (e.g., a "technical data" submodel, an "operational data" submodel, a "documentation" submodel) — each independently extensible without requiring changes to the others.

```mermaid
flowchart LR
    A[Asset Administration Shell] --> B[Submodel: Technical Data]
    A --> C[Submodel: Operational Data]
    A --> D[Submodel: Documentation]
    A --> E[Submodel: Maintenance History]
```

A DTDL-style interface definition for a twin type typically declares properties, telemetry, and relationships in a structured format:

```plaintext
{
  "@id": "dtmi:example:Pump;1",
  "@type": "Interface",
  "contents": [
    { "@type": "Property", "name": "modelNumber", "schema": "string" },
    { "@type": "Telemetry", "name": "vibration", "schema": "double" },
    { "@type": "Relationship", "name": "feedsInto", "target": "dtmi:example:Tank;1" }
  ]
}
```

[Unverified] Exact syntax and available property/schema types vary across specific platform implementations of DTDL-style modeling languages, so this example illustrates the general structural pattern rather than a guaranteed-valid schema for any particular product version.

### Data Typing and Units of Measure

**Key Points**

- Every numeric property should carry an explicit unit of measure in its schema definition, not merely in documentation — ambiguity here is a frequent source of integration errors when twins from different vendors or teams are combined.
- Categorical/enumerated properties (equipment status, fault codes) should be modeled against a controlled vocabulary rather than free-text strings, to support reliable downstream querying and aggregation.
- Time-series properties should explicitly model their sampling characteristics (nominal sample rate, allowed staleness) as schema metadata, not left implicit.

**Example**: A temperature property modeled simply as `temperature: float` is ambiguous (Celsius? Fahrenheit? Kelvin?) and has caused real integration failures in reported industrial data exchange scenarios; a more robust schema explicitly declares `temperature: { value: float, unit: "degC" }`.

### Relationship Modeling

Relationships between twins form a graph structure, and the correct relationship type must be modeled distinctly since composition and topology relationships support different query patterns:

| Relationship Type | Description | Example Query Enabled |
| --- | --- | --- |
| Composition ("part-of") | Component is structurally part of a larger asset | "What is the aggregated health score of all components in this asset?" |
| Topology ("connected-to") | Asset is physically/logically connected to another in a process flow | "If this pump fails, which downstream assets are affected?" |
| Reference ("associated-with") | Non-structural association (e.g., asset associated with a maintenance work order) | "What open work orders exist for this asset?" |

```mermaid
flowchart TD
    A[Pump Asset Twin] -->|part-of| B[Production Line System Twin]
    A -->|connected-to| C[Downstream Tank Asset Twin]
    A -->|associated-with| D[Work Order #4471]
    E[Bearing Component Twin] -->|part-of| A
```

### Versioning and Schema Evolution

**Key Points**

- Twin schemas evolve over time as new sensors are added, new derived properties are computed, or organizational data requirements change — the data model must support this evolution without breaking existing consumers.
- Common strategies include additive-only schema changes (never removing or renaming existing fields, only adding new ones), explicit schema version tagging per twin instance, and a deprecation period for fields being phased out.
- Breaking schema changes without versioning discipline are a common cause of silent failures in downstream analytics pipelines that assume a fixed schema shape.

```mermaid
flowchart LR
    A[Schema v1] -->|Additive change: new field| B[Schema v2, backward compatible]
    B -->|Additive change: new field| C[Schema v3, backward compatible]
    C -.deprecation period.-> D[Field removed in Schema v4]
```

### Twin Graph Query Patterns

Once identity, state categories, and relationships are modeled consistently, the twin data model supports graph-style queries spanning multiple twin instances — a capability that is architecturally impossible without consistent identity and relationship modeling:

$$\text{Query: } \{ t \in \text{Twins} : \text{healthScore}(t) < 0.5 \land \text{partOf}(t, \text{ProductionLine\_A}) \}$$

This expresses "find all twins with health score below 0.5 that are part of Production Line A" — a query pattern commonly used to drive fleet-wide maintenance prioritization dashboards.

### Data Modeling Checklist

```mermaid
flowchart TD
    A[Define identity scheme: globally unique, immutable] --> B[Separate static config from dynamic operational properties]
    B --> C[Adopt standardized schema framework where feasible: AAS/DTDL]
    C --> D[Explicit units of measure on all numeric properties]
    D --> E[Model composition vs. topology vs. reference relationships distinctly]
    E --> F[Establish schema versioning/evolution policy]
```

**Related Topics**

- Asset Administration Shell (AAS) submodel specification details
- Digital Twin Definition Language (DTDL) interface authoring
- ISA-95 enterprise-control system hierarchy standard
- Graph database technologies for twin relationship modeling
- Schema versioning strategies and backward compatibility patterns
- Controlled vocabularies and ontology design for industrial equipment states
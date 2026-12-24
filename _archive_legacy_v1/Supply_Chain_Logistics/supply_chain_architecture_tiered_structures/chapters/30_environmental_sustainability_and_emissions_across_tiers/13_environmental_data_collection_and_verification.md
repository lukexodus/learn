## Environmental Data Collection and Verification


### Conceptual Foundations

Environmental data collection and verification is the discipline of gathering, validating, and assuring the accuracy of emissions and resource-use data across a supply chain, so that it can support regulatory disclosure, science-based target tracking, and network optimization decisions. It is the measurement infrastructure that makes carbon-constrained network design — as formalized via the emission factor method — actually trustworthy rather than aspirational.

Two failure modes motivate this as a distinct discipline separate from emissions calculation itself:

1. **Data collection gaps**: multi-tier supply chains, particularly beyond Tier 1, frequently lack primary activity data (actual fuel consumption, actual distances, actual load factors), forcing reliance on industry-average proxies that can misstate true performance by wide margins.
2. **Verification gaps**: even where data exists, without independent assurance it is vulnerable to double-counting, boundary errors, and selective reporting — a concern regulators have increasingly targeted through mandatory third-party assurance requirements.

**Key Points**

- Data quality exists on a spectrum from primary (supplier-specific, metered) to secondary (industry-average, spend-based) data, and the calculation methodology must be matched to the data quality tier actually available.
- Verification is distinct from calculation: a perfectly calculated emissions figure built on unverifiable inputs still fails assurance.
- Scope 3 data collection is structurally harder than Scope 1/2 because it requires data from entities outside the reporting company's direct operational control.

### Data Quality Hierarchy

The GHG Protocol and derivative frameworks distinguish activity data by specificity, generally organized into three tiers:

```mermaid
flowchart TD
    A["Primary/Supplier-Specific Data (svg_diagram)"] -->|Highest quality, highest cost to collect| D[Emissions Calculation]
    B["Modeled/Hybrid Data"] -->|Partial primary + industry averages| D
    C["Secondary/Spend-Based Data"] -->|Lowest quality, lowest cost, always available| D
    D --> E[Reported Emissions Figure]
    E --> F{Data Quality Score}
```

**Primary (Tier 1) data**: actual, supplier- or shipment-specific measurements — metered fuel consumption, telematics-derived distance and load data, direct utility billing. This is the gold standard referenced by GLEC/ISO 14083 as "primary data" and is required for high-confidence, decision-grade emissions figures used in network optimization.

**Modeled/hybrid (Tier 2) data**: combines known activity data (e.g., actual shipment weight and distance) with secondary emission factors (industry-average gCO2e/tonne-km for the mode/vehicle class) when the counterparty's actual fuel consumption is unavailable. This is the most common real-world case for shippers using third-party carriers, per the standard activity-based emission factor method.

**Secondary/spend-based (Tier 3) data**: derives emissions from financial spend using an economic input-output emission factor (e.g., kgCO2e per dollar spent in a given industry sector), used only when no activity data exists at all. This method is directionally useful for materiality screening but is explicitly discouraged by GHG Protocol guidance for target-setting or optimization, since it cannot detect supplier-level performance differences — two suppliers with identical spend receive identical emissions estimates regardless of actual efficiency.

**Example**

A shipper receiving three data types for the same lane:

- Tier 1: carrier telematics report 850 liters of diesel consumed for a specific 1,200 km haul → direct fuel-based calculation
- Tier 2: shipment weight (18 tonnes) and distance (1,200 km) known, multiplied by an industry-average road freight emission factor
- Tier 3: only the $3,400 freight invoice is known, multiplied by a transportation-sector spend-based factor

These three methods applied to the same physical shipment can produce meaningfully different emissions estimates, illustrating why data quality tier must be disclosed alongside the figure itself, not just the figure — a requirement embedded in most modern reporting frameworks' data quality indicators.

### Collection Architecture Across Supply Chain Tiers

**Multi-Tier Data Flow**

```mermaid
flowchart LR
    subgraph Tier2["Tier 2 Suppliers (svg_diagram)"]
        T2A[Raw material processors]
    end
    subgraph Tier1["Tier 1 Suppliers"]
        T1A[Component/parts manufacturers]
    end
    subgraph Focal["Focal Company"]
        FC[Reporting Entity]
    end
    subgraph Downstream["Downstream"]
        D1[Distributors]
        D2[End Customers/Use Phase]
    end
    T2A -->|Cascading data request| T1A
    T1A -->|Supplier questionnaire / PCF exchange| FC
    FC -->|Sold product emissions data| D1
    D1 --> D2
    FC -.->|Data quality degrades with tier distance| T2A
```

Data collection difficulty increases with tier distance from the focal (reporting) company, since contractual leverage, direct relationships, and system integration typically diminish beyond Tier 1. This is the structural reason most companies report high-confidence Scope 1/2 and Tier-1-adjacent Scope 3 data, but rely on modeled or spend-based estimates for deeper-tier categories.

**Standard Collection Mechanisms**

- **Supplier questionnaires and surveys**: standardized templates (e.g., CDP Supply Chain questionnaire) requesting activity data, energy mix, and calculated emissions directly from suppliers.
- **Product Carbon Footprint (PCF) data exchange networks**: interoperable data-sharing standards (e.g., the WBCSD Partnership for Carbon Transparency's Pathfinder Framework) allowing suppliers to transmit primary, product-level carbon data directly into a buyer's systems in a standardized schema, reducing manual questionnaire overhead.
- **Telematics and IoT integration**: GPS, fuel-flow sensors, and onboard diagnostics feeding actual distance, route, and fuel consumption data directly from transportation assets — the primary mechanism for Tier 1 data in owned/leased fleets.
- **Utility and energy billing integration**: automated ingestion of electricity/gas billing data for Scope 2 facility emissions, often the most mature and highest-confidence data stream because it is metered by a regulated third party.
- **ERP/TMS system integration**: pulling shipment-level weight, origin-destination, and mode data directly from Transportation Management Systems (TMS) and Enterprise Resource Planning (ERP) systems as the activity-data backbone for Tier 2 calculations.

### Verification and Assurance Frameworks

Verification is the independent confirmation that reported emissions data is accurate, complete, and free of material misstatement. It operates as a distinct process layer on top of collection and calculation.

**Assurance Levels**

Per ISO 14064-3 (the standard specifically governing GHG assertion validation and verification) and the assurance requirements embedded in frameworks like CSRD, two standard assurance levels exist:

1. **Limited assurance**: the verifier concludes that "nothing has come to our attention" suggesting material misstatement — a lower-rigor, lower-cost review based primarily on analytical procedures and inquiry.
2. **Reasonable assurance**: the verifier positively concludes the data is free from material misstatement — equivalent in rigor to a financial statement audit, involving substantive testing of underlying source data.

Many disclosure regimes (including CSRD's phased approach) start with a limited-assurance requirement and are designed to escalate to reasonable assurance over time, mirroring the maturation path financial reporting assurance historically followed.

**Verification Workflow**

```mermaid
flowchart TD
    A["Raw Activity Data Collection (svg_diagram)"] --> B[Internal Data Quality Checks]
    B --> C{Boundary and Scope Review}
    C --> D[Emissions Calculation Applied]
    D --> E["Third-Party Verifier Engagement"]
    E --> F{Sampling and Source Testing}
    F -->|Discrepancy found| G[Restatement / Correction]
    F -->|No material issues| H[Verification Statement Issued]
    G --> D
    H --> I[Public Disclosure]
```

**Common Verification Checks**

- **Boundary completeness**: confirming all required Scope 1/2/3 categories are included and consistently defined year-over-year (a common audit finding is inconsistent organizational or operational boundary application across reporting periods).
- **Double-counting detection**: particularly critical in Scope 3, where the same physical emission (e.g., a carrier's fuel burn) can be claimed by both the shipper (as Scope 3 Category 4/9) and the carrier (as their own Scope 1) — verification confirms this is disclosed as an accounting artifact rather than treated as an error, per GHG Protocol guidance that Scope 3 inherently permits such overlap across reporting entities.
- **Emission factor sourcing**: confirming factors used are current, appropriately regionalized, and sourced from recognized databases (e.g., DEFRA, EPA, ecoinvent, or GLEC-aligned factor sets) rather than outdated or mismatched values.
- **Recalculation testing**: independently reproducing a sample of the reported emissions figures from underlying activity data to confirm calculation methodology was correctly applied.

### Digital Infrastructure for Data Collection

**Reference Architecture**

A standard environmental data collection pipeline for a logistics-heavy organization typically layers as follows:

```mermaid
flowchart TD
    subgraph Sources["Data Sources (svg_diagram)"]
        S1[TMS/ERP shipment records]
        S2[Telematics/IoT fleet data]
        S3[Supplier questionnaire responses]
        S4[Utility billing feeds]
        S5[PCF data exchange network]
    end
    subgraph Ingestion["Ingestion & Normalization Layer"]
        I1[Data validation rules]
        I2[Unit/currency normalization]
        I3[Duplicate detection]
    end
    subgraph Calculation["Calculation Engine"]
        C1[Emission factor database]
        C2[Activity-based calculation]
        C3[Data quality scoring]
    end
    subgraph Output["Reporting & Assurance Layer"]
        O1[Internal dashboards]
        O2[Regulatory disclosure export]
        O3[Third-party verifier data room]
    end
    Sources --> Ingestion
    Ingestion --> Calculation
    Calculation --> Output
```

**Design Considerations**

- **Data lineage/audit trail**: every reported figure must be traceable back to its source activity data and applied emission factor, since verifiers require this traceability during reasonable-assurance engagements.
- **Version control on emission factor databases**: emission factors are periodically updated (e.g., annual DEFRA conversion factor releases); calculation engines must record which factor-set version was applied to a given reporting period to allow retroactive reproducibility.
- **API-based supplier data intake**: reduces reliance on manual spreadsheet-based questionnaires, which are a common source of transcription error and are increasingly viewed as insufficient for reasonable-assurance-grade reporting at scale.

### Common Data Quality Failure Modes

**Key Points**

- **Survivorship/response bias in supplier surveys**: suppliers with better environmental performance are more likely to respond to voluntary data requests, skewing aggregated averages optimistically if non-responders are backfilled with poor default assumptions — or pessimistically if backfilled with generic high-emission industry averages.
- **Unit and boundary mismatches**: conflating short tons, metric tonnes, and long tons, or well-to-tank vs. well-to-wheel fuel accounting boundaries, are frequent sources of material misstatement caught during verification.
- **Temporal misalignment**: activity data collected on a different reporting period than the emission factor's reference year, particularly problematic for regions with rapidly changing grid carbon intensity (Scope 2 location-based vs. market-based accounting).
- **Double-counting across organizational boundaries**: as noted above, structurally expected in Scope 3 but must be clearly flagged rather than silently reconciled away.

[Inference]: The specific assurance-level phase-in timelines, mandatory verifier accreditation requirements, and materiality thresholds referenced above vary significantly by jurisdiction and reporting framework and are subject to ongoing regulatory revision; current requirements should be verified against the issuing standard-setter's latest published guidance.

### Related Topics

- GHG Protocol Scope 3 Category 4/9 Calculation Methodologies
- Product Carbon Footprint (PCF) Data Exchange Standards (Pathfinder Framework)
- ISO 14064-3 Verification and Validation Requirements
- Emission Factor Database Governance and Versioning
- Supplier Engagement Strategies for Deep-Tier Data Collection
- Spend-Based vs. Activity-Based Emissions Calculation Trade-offs
- CSRD/ESRS E1 Mandatory Assurance Phase-In Requirements
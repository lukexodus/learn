## Data-Driven Validation from Fleet Operations


### Definition and Purpose

Data-driven validation from fleet operations is the practice of continuously collecting, aggregating, and analyzing operational data from a deployed fleet of vehicles or robots in production or extended field use, in order to generate statistically robust validation evidence at a scale and duration that no pre-deployment test campaign — however extensive — can practically match. Where Field Trial Planning and Execution validates a system before or during limited deployment authorization, fleet-based validation continues the validation process throughout the operational life of a deployed system, using genuine, large-scale, real-world exposure to confirm sustained safety and performance, detect regressions across software/hardware revisions, and surface previously unidentified edge cases that feed back into the Edge Case and Long-Tail Scenario Identification process.

$$\text{Pre-Deployment V\&V (MIL/SIL/PIL/HIL/VIL/Field Trial)} \rightarrow \text{Deployment Decision} \rightarrow \text{Fleet Operations} \rightarrow \text{Continuous Data-Driven Validation}$$

This activity represents a shift from a discrete, bounded verification campaign to an ongoing validation capability: with a large deployed fleet, statistically meaningful exposure to rare conditions can accumulate over weeks or months of normal operation at a scale that would require an impractically large and costly dedicated field trial to replicate deliberately.

### Position Relative to Pre-Deployment V&V

| Aspect | Pre-Deployment Field Trial | Fleet-Based Validation |
| --- | --- | --- |
| Exposure source | Dedicated trial vehicles/robots, planned routes/tasks | Full production fleet, organic operational use |
| Duration | Bounded campaign (weeks to months) | Continuous, ongoing throughout deployment |
| Scenario control | Actively planned/targeted exposure | Passive observation of organic exposure, supplemented by targeted queries |
| Primary purpose | Authorize initial/expanded deployment | Confirm sustained safety, detect regressions, discover residual edge cases |
| Statistical power | Limited by trial scale and cost | Potentially very large, given fleet size and duration |

### Fleet Data Architecture

```mermaid
flowchart LR
    subgraph FLEET["Deployed Fleet (svg_diagram)"]
        V1["Vehicle/Robot 1"]
        V2["Vehicle/Robot 2"]
        VN["Vehicle/Robot N"]
    end
    subgraph EDGE["Onboard Processing (svg_diagram)"]
        FILTER["Event/Trigger Detection<br/>(anomaly, disengagement, near-miss)"]
        SUMMARY["Summary Statistics Generation"]
    end
    subgraph BACKEND["Fleet Data Backend (svg_diagram)"]
        INGEST["Data Ingestion Pipeline"]
        WAREHOUSE["Fleet Data Warehouse"]
        MINING["Automated Scenario Mining"]
    end
    subgraph ANALYSIS["Validation Analysis (svg_diagram)"]
        METRICS["Safety/Performance Metric Tracking"]
        REGRESS["Cross-Version Regression Comparison"]
        EDGECASE["Edge Case Extraction"]
    end

    V1 --> FILTER
    V2 --> FILTER
    VN --> FILTER
    FILTER --> SUMMARY
    SUMMARY -->|"selective full-data upload"| INGEST
    INGEST --> WAREHOUSE
    WAREHOUSE --> MINING
    MINING --> METRICS
    MINING --> REGRESS
    MINING --> EDGECASE
    EDGECASE -.->|"feeds back"| SCENLIB["Scenario Library / Regression Suite"]
```

#### Onboard Filtering and Selective Upload

Given the impracticality of continuously transmitting or storing full-fidelity raw sensor data from an entire fleet, onboard processing typically performs trigger-based filtering — detecting anomalies, disengagements, near-misses, or statistically unusual conditions locally — and selectively uploads full-detail data only for flagged events, while transmitting lightweight summary statistics (aggregate counts, distributions, health indicators) continuously from all vehicles/robots regardless of trigger status.

#### Fleet Data Warehouse and Scenario Mining

Aggregated fleet data is organized to support both targeted queries (e.g., "find all instances of a specific ODD combination") and automated mining techniques (clustering, anomaly detection, novelty detection) that surface statistically unusual or previously uncatalogued scenario patterns without requiring an analyst to know in advance what to search for.

### Key Validation Activities Enabled by Fleet Data

#### Statistical Safety Metric Tracking

Continuously updated exposure-based metrics (disengagements per distance/hour, near-miss rate, fault occurrence rate) provide an ongoing, increasingly statistically confident estimate of the system's actual safety performance, refining the confidence bounds established during pre-deployment field trials as exposure accumulates:

$$\hat{\lambda} = \frac{\text{observed events}}{\text{total fleet exposure}}$$

with confidence intervals narrowing as total fleet exposure $\sum n_i$ across all vehicles/robots grows — illustrating why fleet-scale exposure can achieve statistical confidence levels for rare-event rates that a single dedicated trial phase typically cannot reach within a comparable timeframe.

#### Cross-Version Regression Detection

When a new software or hardware revision is deployed to a subset of the fleet (or fleet-wide), fleet data enables direct comparison of safety and performance metrics between revisions under matched real-world operating conditions, providing an ongoing regression-detection capability beyond what pre-deployment regression suites (SIL/HIL) can offer, since it reflects genuine field exposure rather than only the scenario library's coverage.

#### Long-Tail and Edge Case Discovery

Automated scenario mining across a large, diverse fleet's accumulated data is one of the most effective sources of novel edge-case discovery, since the combined exposure of many units across many operating contexts covers a far broader slice of the long-tail distribution than any single trial fleet or test campaign could achieve — directly feeding the Edge Case and Long-Tail Scenario Identification process described in this chapter.

#### Operational Design Domain (ODD) Coverage Verification

Fleet data allows ongoing verification of actual accumulated exposure against the intended ODD coverage targets established during field trial planning, revealing whether real-world usage patterns are concentrating in expected areas or drifting toward untested ODD regions requiring additional validation attention.

#### Component and Hardware Health Trending

Aggregated fleet telemetry on component-level diagnostic indicators (sensor drift trends, actuator response degradation, battery capacity fade) supports population-level reliability and maintenance validation, complementing the accelerated bench-level Environmental and Endurance Stress Testing conducted pre-deployment with genuine in-service wear data across a large unit population.

### Example: Fleet Validation Dashboard Metrics (Conceptual)

| Metric | Current Period | Trend vs. Previous Period |
| --- | --- | --- |
| Disengagements per 1,000 km | 0.42 | Down 12% |
| Near-miss events (flagged) | 8 | Stable |
| ODD coverage: night-time urban | 92% of target | On track |
| Software version A vs. B comparison | Version B: 18% lower fault-flag rate | Version B favored |
| Newly mined candidate edge cases | 14 | Routed to triage |

### Feedback Loop into Pre-Deployment V&V

Fleet-discovered edge cases and safety-metric findings are routed back through the same structured process described for field trial findings and post-incident investigation: newly identified scenarios are risk-prioritized, converted into parameterized scenario specifications, and added to the appropriate MIL/SIL/PIL/HIL or VIL/RIL regression suite, ensuring that lessons learned from full-scale operational exposure become permanent, repeatable verification coverage for all future software/hardware revisions rather than remaining isolated field observations.

### Advantages

- Achieves statistical exposure volumes and diversity far exceeding what a dedicated, bounded field trial campaign can practically or economically provide.
- Enables continuous, ongoing safety and performance monitoring throughout a deployed system's operational life, rather than validation confidence frozen at the point of initial deployment authorization.
- Provides direct, real-world evidence for cross-version regression detection under genuinely matched operating conditions.
- Serves as a highly effective source of novel long-tail edge case discovery, given the scale and diversity of accumulated exposure across an entire fleet.

### Limitations

- Fleet data collection, transmission, storage, and analysis infrastructure represents substantial ongoing engineering and operational cost, scaling with fleet size and data fidelity requirements.
- Onboard filtering/trigger-based selective upload inherently risks missing events that do not match anticipated trigger criteria — a limitation directly analogous to the general challenge of identifying genuinely novel, previously unanticipated scenarios.
- Fleet exposure patterns reflect actual usage, which may not evenly or representatively cover the full intended operational design domain, requiring explicit coverage tracking rather than assuming fleet-scale volume automatically implies comprehensive coverage.
- Privacy, data governance, and regulatory considerations around fleet operational data collection and retention vary substantially by jurisdiction and deployment context. [Unverified] Specific data governance obligations should be confirmed against the applicable jurisdiction and organizational policy for any given program.
- Statistical confidence gains from fleet-scale exposure, while substantial, are not unlimited; extremely rare failure modes may still require exposure volumes beyond what even a large fleet accumulates within a relevant analysis window. [Inference] This is a direct consequence of the same exposure-versus-confidence relationship that governs pre-deployment field trial sizing, simply applied at larger scale rather than eliminated by it.

### Related Standards and Practices

- **ISO 21448 (SOTIF):** Frames ongoing operational monitoring and validation as part of managing residual unknown/unsafe scenario risk throughout a system's operational life, directly relevant to fleet-based validation practice.
- **ISO 26262:** Field monitoring and continuous safety performance data feed into the ongoing safety case maintenance and post-production monitoring obligations of functional safety management.
- **ISO 10218 / ISO/TS 15066:** Inform fleet-based validation practice for deployed collaborative robot populations, particularly regarding aggregated human-robot interaction safety event trending.
- **Regulatory post-deployment monitoring frameworks (jurisdiction-specific):** Many jurisdictions impose specific ongoing safety data collection, reporting, or incident disclosure requirements for deployed automated vehicle and robot fleets; these vary substantially by region. [Unverified] Specific regulatory obligations should be confirmed against the applicable jurisdiction for any given program.

**Next Steps**

- Edge Case and Long-Tail Scenario Identification
- Post-Incident Investigation and Root Cause Analysis
- Field Trial Planning and Execution
- Statistical Reliability Demonstration and Confidence Interval Methods
- Telemetry, Data Logging, and Instrumentation
- Safety-of-the-Intended-Functionality (SOTIF, ISO 21448) Validation
- Requirements Traceability Across MIL/SIL/PIL/HIL/Field Test Stages
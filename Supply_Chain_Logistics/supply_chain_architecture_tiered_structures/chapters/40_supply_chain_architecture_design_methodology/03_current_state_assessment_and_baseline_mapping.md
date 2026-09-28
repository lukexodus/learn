## Current State Assessment and Baseline Mapping


### Conceptual Foundation

Current state assessment and baseline mapping is the disciplined process of documenting an organization's existing supply chain structure, performance, and constraints with sufficient rigor and fidelity to serve as a defensible reference point for future-state design and gap analysis. This activity constitutes the Current-State (As-Is) Architecture Documentation phase of the Architecture Development Life Cycle, and its outputs directly determine the credibility of every downstream comparison — a future-state architecture cannot be meaningfully shown to improve cost, resilience, or service level unless the current-state baseline against which it is compared is itself accurate, complete, and methodologically sound.

A foundational discipline distinguishes this activity from casual process documentation: baseline mapping must produce **data-grounded, quantified** representations (actual flow volumes, actual lead times, actual costs) rather than relying solely on stakeholder-described process narratives, which frequently diverge from actual operational behavior — a well-documented phenomenon in operations analysis sometimes described as the gap between "work as imagined" and "work as done."

### Key Points

- Current-state mapping operates across at least three complementary dimensions simultaneously: **structural/topological** (what nodes and connections exist), **flow/quantitative** (volumes, lead times, costs moving through that structure), and **performance** (how well the current structure is actually meeting service, cost, and resilience objectives).
- **Multi-tier visibility** is a well-documented, near-universal limitation: most organizations have high-confidence data on direct (Tier 1) suppliers and facilities but materially degraded visibility into Tier 2 and beyond, requiring explicit acknowledgment of confidence levels rather than treating inferred or estimated deeper-tier data as equivalent in reliability to directly observed Tier 1 data.
- Baseline mapping should explicitly document **data provenance and confidence** for each element of the current-state model (directly observed from system-of-record data, self-reported by a supplier, inferred/estimated via a proxy method), since downstream gap analysis and future-state evaluation should weight or caveat conclusions accordingly.
- The current-state model serves multiple simultaneous purposes: it is the baseline for future-state comparison, the primary source of the **constraint register** feeding requirements elicitation, and frequently the initial network/topology representation loaded into a digital twin's topology layer.

### Structural and Topological Mapping

**Facility and Node Inventory**

A comprehensive inventory of physical nodes — manufacturing plants, distribution centers, cross-dock facilities, and (to the extent visible) supplier facilities across tiers — documenting for each: location, capacity, ownership/lease status, certifications held, and current utilization.

**Tier 1 Supplier Mapping**

Direct suppliers are typically the most reliably documented tier, sourced from procurement system-of-record data (ERP, supplier master data), including: contracted volumes, contract terms and expiration dates, exclusivity provisions, and historical performance data (on-time delivery, quality/defect rates).

**Multi-Tier (Tier 2+) Mapping**

Deeper-tier visibility typically requires a combination of methods, each with different reliability characteristics:

- **Direct supplier disclosure requests**: asking Tier 1 suppliers to disclose their own supplier base — reliable when obtained but frequently incomplete due to confidentiality concerns or the Tier 1 supplier's own limited visibility into their supply base.
- **Third-party supply chain mapping services and trade data**: customs records, bill-of-lading data, and commercial supply chain visibility platforms that can infer likely relationships from trade flow data, generally offering broader but lower-certainty coverage than direct disclosure.
- **Inferential methods**: the GNN-based link prediction techniques covered elsewhere in this chapter, and Leontief input-output-based indirect exposure estimation, both serve as structured methods for estimating likely Tier 2+ dependencies and exposure when direct data is unavailable — explicitly flagged as inferred rather than confirmed in the resulting current-state model.

**Transportation and Logistics Network Mapping**

Documentation of transportation lanes, modes (ocean, air, rail, truck), carriers, transit times (including variability, not just point estimates), and capacity constraints at key infrastructure chokepoints (ports, border crossings, rail hubs).

```mermaid
flowchart TD
    A[Current State Assessment] --> B[Structural/Topological Mapping]
    A --> C[Flow and Volume Quantification]
    A --> D[Performance Baseline Measurement]
    B --> B1[Facility and node inventory]
    B --> B2[Tier 1 supplier mapping from ERP/procurement systems]
    B --> B3[Tier 2 plus mapping: disclosure requests, trade data, inferential methods]
    B --> B4[Transportation and logistics network mapping]
    C --> C1[Material flow volumes by lane and SKU]
    C --> C2[Lead time distributions, not just point estimates]
    C --> C3[Cost structure: landed cost decomposition]
    D --> D1[Service level: fill rate, OTIF performance]
    D --> D2[Historical resilience: past disruption response performance]
    D --> D3[Financial baseline: cost-to-serve, working capital position]
    B1 --> E[Data Provenance and Confidence Tagging]
    B2 --> E
    B3 --> E
    C1 --> E
    E --> F[Consolidated Current-State Architecture Model]
    F --> G[Constraint Register: feeds Requirements Elicitation]
    F --> H[Baseline Performance: feeds Future-State comparison]
    F --> I[Network Topology: feeds Digital Twin topology layer]
```

### Flow and Volume Quantification

**Material Flow Analysis**

Quantifying actual material and product flow volumes across the mapped network — by SKU, by lane, by time period — typically sourced from ERP transaction data, warehouse management system records, and transportation management system shipment data. This flow data should be reconciled across systems where possible, since discrepancies between, for example, ERP-recorded shipments and TMS-recorded shipments are a common indicator of underlying data quality issues that should be resolved (or at minimum documented) before being used as an evaluation baseline.

**Lead Time and Variability Characterization**

Baseline mapping should capture lead time **distributions**, not merely average or planned lead times — the variability and tail behavior of lead times (e.g., 95th percentile transit time on a given lane, historical frequency and duration of delays) is often more decision-relevant for resilience-focused future-state design than the mean, since it is variability and tail risk, not average performance, that drives safety stock requirements and disruption exposure.

**Cost Structure Decomposition**

A detailed **landed cost decomposition** — separating unit purchase cost, inbound freight, duties/tariffs, inventory carrying cost, and any accessorial/handling charges — provides the granularity needed for future-state candidates to be fairly compared on genuinely comparable cost bases, since a future-state option that appears cheaper on unit purchase price alone may not be cheaper on fully landed cost once freight and duty structure differences are accounted for.

### Performance Baseline Measurement

**Service Level Baseline**

Historical fill rate, on-time-in-full (OTIF) delivery performance, and order cycle time, ideally segmented by customer tier, product category, and region, since aggregate averages can mask significant variation that matters for future-state design (e.g., a network that performs well on aggregate service level but poorly for a specific high-value customer segment).

**Resilience and Risk Baseline**

Documentation of historical disruption events and the network's actual response performance (time-to-recovery, financial impact, service level degradation during the event) provides an empirical grounding for resilience objectives, and can be used to calibrate or validate the assumptions underlying Bayesian network risk propagation models or cascading failure simulations applied later in the future-state evaluation phase.

**Financial and Working Capital Baseline**

Current cost-to-serve by channel/segment, inventory position and associated carrying cost, and working capital metrics (cash conversion cycle components attributable to supply chain structure) establish the financial baseline against which future-state business cases (developed during gap analysis and migration planning) will be measured.

### Data Quality and Confidence Assessment Framework

A structured approach to tagging current-state data by confidence level supports appropriately calibrated downstream use:

| Confidence Tier | Data Characteristics | Example | Appropriate Downstream Use |
| --- | --- | --- | --- |
| High (Verified) | Direct system-of-record data, reconciled across sources | Tier 1 supplier contracted volumes from ERP | Direct input to quantitative models without caveat |
| Medium (Reported) | Self-reported by a third party, not independently verified | Tier 2 supplier disclosure via Tier 1 questionnaire | Usable with documented caveat; consider sensitivity analysis |
| Low (Inferred) | Estimated via proxy/inferential method | Tier 3 exposure via Leontief I-O or GNN link prediction | Directional/prioritization use only; flag explicitly as estimated in all outputs |

[Inference] The specific thresholds separating these confidence tiers, and the appropriate downstream weighting of each, are organization- and context-specific design choices rather than a universally standardized framework, though the underlying principle of explicit confidence tagging is broadly applicable practice in data-intensive assessment work.

### Methodology and Tooling Approaches

**Data Collection Approaches**

- **System-of-record extraction**: automated data pulls from ERP, WMS, TMS, and procurement systems, generally the highest-confidence and most scalable data source where system data quality is adequate.
- **Structured stakeholder interviews**: to capture context, constraints, and tacit knowledge not present in system data (informal workarounds, undocumented dependencies, known data quality issues within specific systems).
- **Site visits and process observation**: direct observation of physical facility operations, particularly valuable for validating that documented processes match actual practice and for identifying physical constraints not evident from system data alone (e.g., actual usable warehouse capacity versus nominal rated capacity).
- **Third-party data augmentation**: trade data, credit rating/financial health data on key suppliers, and commercial supply chain visibility platforms to supplement internal data, particularly for deeper-tier visibility gaps.

**Baseline Model Consolidation**

The various data streams above are consolidated into a unified current-state architecture model, typically represented as: a network/graph structure (nodes, edges, capacities) suitable for loading into simulation or digital twin topology layers; a set of quantified flow, cost, and lead time tables; and a documented performance baseline against the KPIs established during requirements elicitation, together with the constraint register that becomes a direct input to that elicitation process.

### Comparison to Related Activities

| Aspect | Current-State Baseline Mapping | Requirements Elicitation | Digital Twin State Synchronization |
| --- | --- | --- | --- |
| Primary purpose | Document existing structure and performance | Define desired objectives/constraints | Maintain continuously current live state |
| Temporal nature | Point-in-time snapshot (with historical performance window) | Point-in-time (with periodic revisiting) | Continuous/real-time |
| Data provenance emphasis | High (explicit confidence tagging) | Moderate (stakeholder-sourced) | High (automated ingestion pipelines) |
| Primary output | Baseline architecture model and constraint register | Objectives, constraints, verifiable requirements | Live, queryable network state |

### Practical Considerations and Limitations

- **Multi-tier data incompleteness as an inherent, not merely temporary, limitation**: even well-resourced baseline mapping efforts typically cannot achieve complete Tier 2+ visibility, and this limitation should be explicitly carried forward into future-state evaluation (e.g., acknowledging that a projected resilience improvement estimate carries additional uncertainty to the extent it depends on inferred rather than verified deeper-tier structure) rather than implicitly assumed away.
- **Point-in-time snapshot risk**: because baseline mapping typically produces a point-in-time (or short-window) snapshot, seasonal or cyclical variation in flow volumes, lead times, and performance can be under- or over-represented if the assessment window is not deliberately chosen to capture a representative period (e.g., a baseline captured only during a low-demand season may understate peak-period capacity constraints relevant to future-state design).
- **System data quality and reconciliation effort**: discrepancies between different systems of record (ERP, WMS, TMS) recording ostensibly the same transactions are common in practice, and the reconciliation effort required to produce a trustworthy consolidated baseline is frequently underestimated in project planning, representing a common source of schedule slippage in current-state assessment efforts. [Unverified: the magnitude of this effort is highly organization- and system-landscape-specific and does not generalize to a fixed estimate.]
- **Stakeholder availability and organizational fatigue**: structured interviews and site visits require meaningful time investment from operational stakeholders who also have ongoing operational responsibilities; balancing assessment thoroughness against the practical burden placed on the organization being assessed is a genuine trade-off that typically requires explicit scoping decisions (which facilities/suppliers warrant deep assessment versus lighter-touch data-only review) rather than uniform depth across the entire scope.

### Related Topics

- Architecture Development Life Cycle (the overall process this activity initiates)
- Design Objectives, Constraints, and Requirements Elicitation (parallel and downstream activity sharing data sources)
- Graph Neural Networks and Link Prediction for Supply Networks (inferential method for Tier 2+ visibility gaps)
- Leontief Input-Output Models for Indirect Exposure Estimation (inferential method for sector/region-level exposure)
- Digital Twin Modeling and Scenario Engines (consumer of the current-state topology and flow data)
- Data governance and master data management for supply chain systems
- Multi-tier supply chain visibility platforms and trade data analytics
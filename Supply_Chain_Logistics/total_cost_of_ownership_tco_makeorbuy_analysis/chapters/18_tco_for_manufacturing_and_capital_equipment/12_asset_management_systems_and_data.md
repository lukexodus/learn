## Asset Management Systems and Data

<syllabot_broad_topic/>

### Overview

Asset Management Systems and Data encompasses the software platforms, data structures, and information practices used to track equipment throughout its lifecycle — from acquisition through operation, maintenance, and disposal. These systems generate the empirical cost and performance data that underpins every other analysis in this chapter: Total Cost of Ownership (TCO) modeling, Overall Equipment Effectiveness (OEE) tracking, and Retrofit, Upgrade, and Modernization Economics decisions all depend on accurate, accessible asset data rather than estimated or assumed figures.

### Core System Categories

**Key Points**

- **Computerized Maintenance Management System (CMMS)**: tracks work orders, preventive maintenance schedules, parts inventory, and maintenance labor/cost history at the asset level.
- **Enterprise Asset Management (EAM)**: a broader platform than CMMS, typically integrating maintenance management with financial asset tracking, depreciation schedules, and capital planning across the full asset lifecycle.
- **Manufacturing Execution System (MES)**: captures real-time production data — cycle times, downtime events, scrap/rework counts — feeding directly into OEE calculation.
- **SCADA/Historian Systems**: collect and archive time-series process and equipment sensor data (temperatures, pressures, vibration, power draw) at high frequency for trend and reliability analysis.
- **Fixed Asset Register**: the financial/accounting system of record tracking acquisition cost, depreciation method, book value, and disposal status for capital assets.
- **Condition Monitoring Platforms**: specialized systems for vibration analysis, thermography, oil analysis, or other predictive maintenance sensing, often feeding alerts into the CMMS/EAM.

### Data Architecture for Asset Cost Tracking

```mermaid
flowchart TD
    A[Asset Register: Acquisition Cost, Depreciation Schedule] --> F[Unified Asset Cost Record]
    B[CMMS: Work Orders, PM Schedule, Parts Cost] --> F
    C[MES: Cycle Time, Downtime Events, Scrap and Rework] --> F
    D[SCADA/Historian: Sensor Data, Energy Consumption] --> F
    E[Condition Monitoring: Vibration, Thermography, Oil Analysis] --> F
    F --> G[TCO Calculation]
    F --> H[OEE Calculation]
    F --> I[Retrofit vs Replace Analysis]
    F --> J[Capital Equipment Selection Benchmarking]
```

Each source system captures a different cost or performance dimension established elsewhere in this chapter: the asset register provides the depreciation and cost-of-capital inputs from Machine and Equipment Ownership Costs; the CMMS provides the maintenance and downtime cost history feeding Changeover and Downtime Costs; the MES provides the run-time, cycle-time, and scrap data feeding Overall Equipment Effectiveness and Cost Impact and Scrap, Rework, and Yield Losses; and the historian provides the actual energy consumption data feeding Energy and Utility Consumption Costs.

### Asset Hierarchy and Data Structure

A functional asset hierarchy is the structural foundation that allows cost and performance data to be aggregated and compared meaningfully:

$$Facility \rightarrow Production\ Line \rightarrow Work\ Cell \rightarrow Equipment \rightarrow Component/Subsystem$$

This hierarchy enables cost roll-up at any level — for example, aggregating maintenance cost across all equipment in a work cell to compare against a line-level throughput or OEE figure, or isolating cost at the individual component level (a specific spindle or drive) to identify chronic reliability problems within an otherwise well-performing machine.

**Key Points**

- **Asset Tagging Standard**: consistent naming/numbering conventions (e.g., ISA-95-aligned equipment hierarchy) are necessary for data from different systems (CMMS, MES, historian) to be joined and cross-referenced reliably.
- **Bill of Materials (BOM) / Parts Hierarchy**: links spare parts inventory to specific components, supporting both maintenance planning and spend analysis at the parts level.
- **Meter/Sensor Point Mapping**: associates specific sensor tags in the historian with the asset and component they measure, required for automated energy or condition-based cost attribution.

### Key Performance Indicators Derived from Asset Data

$$MTBF = \frac{Total\ Operating\ Time}{Number\ of\ Failures} \qquad MTTR = \frac{Total\ Repair\ Time}{Number\ of\ Failures}$$

These reliability metrics, introduced in Changeover and Downtime Costs, are only as accurate as the underlying work-order data quality in the CMMS — inconsistent failure-code classification or incomplete downtime logging directly degrades the reliability of downstream cost and maintenance-strategy decisions.

$$Maintenance\ Cost\ Ratio = \frac{Annual\ Maintenance\ Cost}{Replacement\ Asset\ Value}$$

[Unverified] This ratio is sometimes used as a screening heuristic to flag assets where maintenance spend is disproportionately high relative to the asset's replacement value, which may signal a candidate for the Retrofit, Upgrade, and Modernization Economics evaluation; specific threshold values for flagging vary by industry and asset class and should not be applied as a universal rule.

### Predictive Maintenance Data Requirements

Condition-based and predictive maintenance strategies, referenced in Changeover and Downtime Costs as an alternative to reactive or fixed-interval preventive maintenance, depend on sustained, structured data collection:

**Key Points**

- **Baseline Establishment**: sufficient historical sensor data under known-good operating conditions to define normal ranges before anomaly detection is meaningful.
- **Failure Mode Correlation**: linking historical failure events (from CMMS work orders) back to preceding sensor trends (from the historian/condition monitoring system) to validate which signals actually predict which failure modes.
- **Sampling Frequency and Retention**: sensor polling rate and historical data retention period must match the time constants of the failure modes being monitored — a slow-developing bearing wear pattern requires different data granularity than a sudden electrical fault.
- **Data Quality and Sensor Calibration**: uncalibrated or drifting sensors introduce false positives/negatives into predictive models, undermining the maintenance-cost-avoidance case they are meant to support.

### Data Integration Architecture Pattern

A common integration pattern connects operational technology (OT) systems (MES, SCADA, condition monitoring) with information technology (IT) systems (EAM, ERP, financial asset register) through a middleware or historian layer:

```mermaid
flowchart LR
    subgraph OT Layer
    A[PLC/SCADA]
    B[MES]
    C[Condition Monitoring]
    end
    subgraph Integration Layer
    D[Historian / Data Historian]
    E[Asset Hierarchy Mapping]
    end
    subgraph IT Layer
    F[EAM/CMMS]
    G[ERP Financial System]
    end
    A --> D
    B --> D
    C --> D
    D --> E
    E --> F
    E --> G
    F --> H[TCO and Retrofit Decision Support]
    G --> H
```

[Inference] Organizations without mature OT/IT integration commonly rely on manual data reconciliation between maintenance, production, and financial systems for TCO analysis, which is workable for periodic capital decisions but introduces latency and data quality risk for ongoing OEE monitoring or predictive maintenance use cases that depend on near-real-time data flow.

### Asset Data's Role Across the TCO Decision Chain

**Key Points**

- Accurate historical cost data from the asset register and CMMS is the primary input for the Life-Cycle Cost projections used in Capital Equipment Selection Analysis, since projecting future costs for new equipment typically starts from actual costs observed on comparable existing assets.
- MES-derived cycle time, downtime, and scrap data is the direct input to OEE calculation in Overall Equipment Effectiveness and Cost Impact; without this data captured at sufficient granularity, OEE must be estimated rather than measured, reducing confidence in resulting cost-impact figures.
- The Retrofit, Upgrade, and Modernization Economics decision depends on asset-specific maintenance cost trend data to distinguish a chronically underperforming asset warranting intervention from one with a temporary or isolated cost spike.

### Common Pitfalls

**Key Points**

- Operating CMMS, MES, and financial asset systems as disconnected silos with inconsistent asset identifiers, preventing reliable cost roll-up or cross-system analysis.
- Allowing work-order data entry quality to degrade (vague failure descriptions, inconsistent downtime coding), which silently erodes the accuracy of MTBF/MTTR and downstream cost calculations without an obvious symptom until a major decision relies on the data.
- Deploying condition monitoring sensors without first establishing a validated baseline and failure-mode correlation, resulting in either alert fatigue from false positives or missed failures from an uncalibrated model.
- Treating asset data collection as solely a maintenance department concern rather than a shared input to capital planning, production, and finance decisions, which tends to under-resource data quality relative to its actual decision-support value.

**Related Topics**

- Overall Equipment Effectiveness and Cost Impact
- Changeover and Downtime Costs
- Machine and Equipment Ownership Costs
- Retrofit, Upgrade, and Modernization Economics
- Capital Equipment Selection Analysis
- Predictive and Preventive Maintenance Cost Modeling
- Reliability-Centered Maintenance (RCM)
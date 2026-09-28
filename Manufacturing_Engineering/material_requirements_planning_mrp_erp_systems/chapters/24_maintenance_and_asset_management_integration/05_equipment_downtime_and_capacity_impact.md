## Equipment Downtime and Capacity Impact

### Overview

Equipment Downtime and Capacity Impact analysis quantifies how maintenance events — planned and unplanned — erode available production capacity, and establishes the data feedback loop connecting shop-floor equipment reliability to MRP/APS capacity planning accuracy. Where maintenance work order management addresses *how* maintenance is executed, this topic addresses *how downtime is measured, classified, and propagated* into planning systems so that capacity plans reflect realistic asset availability rather than theoretical nameplate capacity.

### Core Concepts

**Downtime**

Any period an asset is unavailable for production, categorized broadly as planned (scheduled maintenance, changeovers) or unplanned (breakdowns, unplanned stops).

**Availability**

The proportion of scheduled production time an asset is actually capable of running, typically the first component of Overall Equipment Effectiveness (OEE).

$$Availability = \frac{Operating\ Time}{Planned\ Production\ Time}$$

**Overall Equipment Effectiveness (OEE)**

A composite metric combining Availability, Performance (speed loss), and Quality (defect loss), widely used to benchmark equipment effectiveness against a theoretical maximum.

$$OEE = Availability \times Performance \times Quality$$

**Theoretical vs. Demonstrated Capacity**

Theoretical capacity assumes 100% uptime at rated speed; demonstrated (or effective) capacity incorporates historical downtime and performance loss, and is the figure that should drive realistic MRP/capacity planning, not nameplate specifications.

**Downtime Reason Coding**

A structured taxonomy (often standardized enterprise-wide) used to classify every downtime event, enabling Pareto analysis of the largest capacity-loss contributors.

### Downtime Classification Hierarchy

```mermaid
flowchart TD
    A[Total Calendar Time] --> B[Scheduled Downtime]
    A --> C[Planned Production Time]
    B --> B1[Non-working shifts, holidays]
    C --> D[Planned Downtime]
    C --> E[Operating Time]
    D --> D1[Preventive Maintenance]
    D --> D2[Changeovers / Setup]
    D --> D3[Planned Calibration]
    E --> F[Unplanned Downtime]
    E --> G[Net Operating Time]
    F --> F1[Equipment Breakdown]
    F --> F2[Material Shortage Stop]
    F --> F3[Quality Hold Stop]
    F --> F4[Operator/Labor Unavailability]
    G --> H[Fully Productive Time]
    G --> I[Performance Loss]
    H --> J[Good Output]
    H --> K[Quality Loss / Scrap]
```

### Data Capture Architecture

```mermaid
flowchart LR
    A[Machine PLC/SCADA Signal] --> B[Downtime Event Auto-Detected]
    C[Operator Manual Entry] --> D[Downtime Reason Code Assigned]
    B --> D
    D --> E[MES / Downtime Tracking System]
    E --> F[Equipment History - EAM/CMMS]
    E --> G[Capacity Planning Engine / APS]
    E --> H[OEE Dashboard / Reporting]
    G --> I[Adjusted Available Capacity for MRP/Scheduling]
    F --> J[Reliability Analysis / MTBF-MTTR Trending]
```

### Integration with MRP and Capacity Planning

- **Rough-Cut Capacity Planning (RCCP)** — Uses historical downtime-adjusted availability percentages rather than theoretical machine hours when validating whether a master production schedule is feasible
- **Capacity Requirements Planning (CRP)** — Detailed capacity checks at the work center level should subtract both planned maintenance windows (published from the EAM/CMMS schedule) and a statistically-derived unplanned downtime allowance from gross available hours
- **Finite Scheduling / APS** — Advanced Planning and Scheduling systems that ingest real-time or near-real-time downtime status can dynamically re-sequence production orders around an unplanned breakdown, rather than relying on static capacity assumptions
- **Safety Time/Buffer Calculation** — Downtime variability (not just average downtime) informs how much schedule buffer is built into due-date promising; highly variable unplanned downtime justifies larger buffers than stable, predictable planned maintenance

$$Available\ Capacity_{net} = Calendar\ Time - Scheduled\ Downtime - Planned\ Maintenance - E[Unplanned\ Downtime]$$

### Downtime Cost Quantification

Downtime cost extends beyond lost production time and typically includes:

| Cost Component | Description |
| --- | --- |
| Lost Throughput | Contribution margin on units not produced during downtime |
| Labor Cost | Idle labor still paid during stoppage |
| Expedited Repair | Overtime, emergency parts freight, contractor premiums |
| Schedule Recovery | Cost of overtime/expediting to recover missed due dates |
| Quality Impact | Scrap/rework from restart transients (e.g., process not yet stabilized) |
| Downstream Impact | Starved or blocked downstream/upstream work centers in a constrained line |

[Inference] Precise downtime cost figures are highly context-dependent (industry, margin structure, bottleneck position) and are not presented here as fixed benchmarks.

### Example: Capacity Plan Adjustment from Downtime History

A work center has a theoretical capacity of 20 hours/day (2 shifts). Twelve months of downtime history show:

| Category | Hours/Day (avg) |
| --- | --- |
| Theoretical Available | 20.0 |
| Planned Maintenance | 1.2 |
| Changeover | 1.5 |
| Unplanned Breakdown (mean) | 1.8 |
| **Net Available for Scheduling** | **15.5** |

Rather than scheduling production orders against the theoretical 20 hours, the capacity planning engine uses 15.5 hours as the realistic constraint, with unplanned breakdown modeled as a distribution (not just a mean) to size appropriate schedule buffers for orders routed through this work center, since it is identified as a bottleneck.

### Bottleneck Sensitivity

Downtime impact is disproportionately significant at constrained (bottleneck) resources under Theory of Constraints logic — an hour lost at a non-bottleneck work center with excess capacity may have zero impact on overall throughput, while the same hour lost at the system bottleneck directly reduces total plant output.

$$\Delta Throughput_{system} \approx \Delta Downtime_{bottleneck} \times Throughput\ Rate_{bottleneck}$$

This is why reliability investment (PM/PdM prioritization) is frequently concentrated on identified bottleneck or constraint resources rather than applied uniformly across all equipment.

### Key Points

- Capacity plans built on theoretical/nameplate capacity rather than downtime-adjusted demonstrated capacity are a common root cause of chronic schedule slippage and expediting
- Downtime reason coding must be granular and consistently applied to support meaningful Pareto analysis; overly generic codes (e.g., "other") undermine root-cause improvement efforts
- Planned downtime (visible in advance from EAM/CMMS schedules) should be explicitly blocked in the capacity plan rather than absorbed as generic buffer
- Unplanned downtime is better modeled as a statistical distribution (informing buffer sizing) than as a single average when calculating realistic promise dates
- Bottleneck-resource downtime carries disproportionate throughput impact and should be prioritized in reliability investment decisions

### Related Topics

- Overall Equipment Effectiveness (OEE) Measurement and Loss Analysis
- Theory of Constraints and Bottleneck Management
- Rough-Cut Capacity Planning (RCCP) vs. Capacity Requirements Planning (CRP)
- Advanced Planning and Scheduling (APS) Finite Scheduling
- Reliability Centered Maintenance (RCM) and MTBF/MTTR Analysis
- Downtime Reason Code Taxonomy Design
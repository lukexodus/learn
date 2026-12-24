## Dashboards and Executive Reporting


### Overview

Dashboards and Executive Reporting are the presentation layer of a Total Cost of Ownership (TCO) and Make-or-Buy analytical program. Whereas the underlying models produce detailed cost breakdowns, sensitivity analyses, and scenario comparisons, dashboards and executive reports translate that analytical output into a form that decision-makers can act on quickly. The design objective is fundamentally different from the modeling layer: models optimize for analytical completeness and traceability, while dashboards optimize for decision speed, clarity, and appropriate level of abstraction for the audience.

### Purpose in the TCO/Make-or-Buy Workflow

- **Decision support at the point of commitment**: Dashboards surface the comparative TCO of Make vs. Buy alternatives at the moment a sourcing decision or contract renewal is being made.
- **Ongoing monitoring**: Post-decision, dashboards track actual cost performance against the TCO model's projections, enabling variance detection.
- **Governance visibility**: Executive reporting provides the oversight committee or steering board with a periodic (monthly/quarterly) view of outsourcing portfolio health without requiring them to interact with the underlying model.
- **Escalation triggers**: Well-designed dashboards flag when a metric crosses a threshold (e.g., actual cost exceeds modeled cost by more than a defined tolerance), prompting a review cycle such as a contract renewal or rebid assessment.

### Audience-Layered Design Principle

A single analytical model typically feeds multiple reporting layers, each with a different level of abstraction:

| Layer | Audience | Content Focus | Typical Refresh Cadence |
| --- | --- | --- | --- |
| Operational Dashboard | Analysts, Category Managers | Full cost breakdown, line-item variance, supplier-level detail | Daily/Weekly |
| Management Dashboard | Procurement/Finance Directors | Aggregated TCO by category, trend lines, exception flags | Weekly/Monthly |
| Executive Report | C-suite, Steering Committee | Portfolio-level summary, strategic recommendations, key risks | Monthly/Quarterly |
| Board Report | Board of Directors | Highest-level financial impact, major decisions requiring approval | Quarterly/Annual |

**Key Points**

- Each layer should be derivable from the same underlying data model; maintaining separate, disconnected reporting pipelines per audience is a common source of reconciliation errors and conflicting numbers.
- The executive layer should never present a number that cannot be traced back to the operational layer's supporting detail — traceability is what preserves the credibility of the TCO figures under executive scrutiny.

### Core Metrics Typically Displayed

A TCO/Make-or-Buy dashboard commonly organizes metrics into these categories:

**Cost Metrics**

- Total TCO (actual vs. modeled/budgeted), by category and in aggregate
- Cost variance ($\Delta = C_{actual} - C_{modeled}$), expressed both in absolute currency and as a percentage
- Cost trend over time (rolling 12-month view is standard)
- Make vs. Buy cost differential per active decision

**Performance Metrics**

- Supplier SLA compliance rate
- Quality/defect metrics tied to outsourced vs. insourced comparisons
- Cycle time or throughput, where relevant to the sourcing decision

**Risk Metrics**

- Supplier concentration (e.g., percentage of category spend with a single supplier)
- Contracts approaching renewal/rebid decision points within the next 6–18 months
- Open risk register items tied to sourcing decisions

**Portfolio Metrics**

- Number and value of active Make vs. Buy decisions by status (under review, decided, in transition)
- Aggregate savings or cost avoidance attributed to sourcing decisions over a period

### Example Executive Summary Layout

**Example**

A quarterly executive TCO report for an outsourced IT infrastructure portfolio might be structured as:

1. **Headline**: "Total outsourced IT TCO for Q3: $4.2M, 3% under budget, driven by favorable cloud hosting renegotiation."
2. **Portfolio Status**: 12 active contracts; 2 flagged for renewal review within 6 months; 1 insourcing study in progress.
3. **Variance Highlight**: Managed security services contract running 11% over modeled TCO due to unplanned incident response hours — flagged for review.
4. **Risk Callout**: Single supplier represents 34% of total outsourced IT spend — concentration risk noted, diversification study recommended.
5. **Recommendation**: Proceed with rebid for the data center colocation contract given 9% projected savings identified in preliminary market benchmarking.

This structure follows the standard executive reporting convention: headline finding first, supporting detail second, and action items last — the inverse of how the underlying analysis was actually built up.

### Dashboard Architecture Pattern

A typical technical architecture for a TCO/Make-or-Buy dashboard separates the data layer, semantic/modeling layer, and presentation layer:

```mermaid
flowchart LR
    A[Source Systems:<br/>ERP, Procurement, Contracts] --> B[Data Integration/ETL Layer]
    B --> C[Cost Data Warehouse]
    C --> D[TCO Semantic Model:<br/>Cost Categories, Allocations, Formulas]
    D --> E[Operational Dashboard]
    D --> F[Management Dashboard]
    D --> G[Executive Report Generator]
    E --> H[Analysts/Category Managers]
    F --> I[Procurement/Finance Directors]
    G --> J[Executive/Board Reporting]
    D --> K[Variance & Threshold Engine]
    K --> L[Automated Alerts/Escalation]
```

**Data Layer Considerations**

- TCO inputs typically originate from disparate systems: ERP (actual spend), procurement systems (contract terms), HR systems (internal labor cost for Make scenarios), and manually maintained risk registers.
- A common pitfall is building the executive dashboard directly against transactional source systems rather than a curated semantic layer, which produces inconsistent category definitions across reports over time.

**Semantic/Modeling Layer Considerations**

- This layer encodes the TCO cost taxonomy (acquisition, operating, maintenance, risk, transition, disposal costs) as a consistent set of business definitions and calculation logic, ensuring that "Total Operating Cost" means the same thing whether viewed in the operational dashboard or the executive report.
- Allocation rules for shared/overhead costs should be defined once in this layer, not recalculated ad hoc for each report.

### Visualization Selection Guidance

Choosing the right visualization type for a given TCO metric affects how quickly an executive audience can extract the intended insight:

| Metric Type | Recommended Visualization | Rationale |
| --- | --- | --- |
| TCO composition (cost category breakdown) | Stacked bar or waterfall chart | Shows both total and component contribution |
| Actual vs. Modeled trend over time | Line chart with variance band | Highlights drift from plan |
| Make vs. Buy comparison | Side-by-side bar chart | Direct visual comparison of two discrete options |
| Supplier concentration | Treemap or pie chart (limited categories) | Shows relative share at a glance |
| Contract renewal timeline | Gantt-style timeline | Shows upcoming decision points chronologically |
| Risk exposure | Heat map (probability × impact) | Standard risk visualization convention |

**Key Points**

- Executive audiences generally respond better to a small number of well-chosen visuals (3–5 per report) than to dense multi-panel dashboards; cognitive load management is itself a design constraint.
- Waterfall charts are particularly effective for TCO because they visually decompose a single total figure into its constituent cost drivers, which mirrors how the underlying analytical model is structured.

### Governance and Update Cadence

- **Data freshness requirements** should be explicitly defined per layer — an executive report reflecting month-old actuals is generally acceptable, whereas an operational dashboard used for active contract management should reflect near-real-time or daily data.
- **Version control on the underlying model** matters: when the TCO model's assumptions or formulas are updated (e.g., a revised discount rate or a new risk weighting), historical dashboard figures should either be clearly marked as reflecting the prior model version or restated, to avoid presenting executives with an unexplained discontinuity in the trend line.
- **Exception-based reporting** is a common pattern to reduce report fatigue: rather than listing every contract every period, the executive report surfaces only items that have breached a defined variance threshold or are approaching a decision gate, with the full portfolio available on request or in an appendix.

### Common Pitfalls

- **Metric proliferation**: Adding new metrics to the executive dashboard indefinitely without retiring old ones, resulting in a report that no longer fits an executive's available review time.
- **Inconsistent definitions across reports**: The same term (e.g., "Total Cost") calculated differently in different dashboards due to divergent allocation rules, undermining trust in the numbers.
- **Vanity metrics**: Including metrics that look favorable but don't drive decisions (e.g., raw spend volume without context) at the expense of decision-relevant variance and risk metrics.
- **Static, manually-assembled executive decks**: Building the executive report as a manually curated slide deck disconnected from the live data model, which introduces lag, transcription errors, and reconciliation burden as the reporting cycle repeats.
- **Overloading a single dashboard for all audiences**: Attempting to serve analysts and executives with the same view, resulting in either excessive detail for executives or insufficient depth for analysts.

**Related Topics**

- TCO Cost Taxonomy and Allocation Methodologies
- Variance Analysis and Threshold-Based Alerting
- Data Warehouse Design for Procurement and Spend Analytics
- Supplier Scorecards and Performance Dashboards
- Contract Renewal, Rebid, and Insourcing Reviews
- Risk Heat Mapping in Sourcing Decisions
- Business Intelligence Tool Selection for Procurement Analytics
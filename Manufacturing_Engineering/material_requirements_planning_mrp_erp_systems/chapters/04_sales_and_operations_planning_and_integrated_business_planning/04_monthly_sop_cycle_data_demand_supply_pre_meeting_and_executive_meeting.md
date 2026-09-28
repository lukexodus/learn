## Monthly S&OP Cycle: Data, Demand, Supply, Pre-Meeting, and Executive Meeting


### Overview

The Monthly S&OP Cycle is the standard five-step process (originally codified by Richard Ling and popularized further by Thomas Wallace and Oliver Wight) that structures cross-functional planning into a repeatable, monthly rhythm. Each step builds on the output of the prior one, culminating in an executive-approved, single set of numbers that drives the business for the coming 18–24 month rolling horizon. The steps are sequential within a calendar month and typically anchored to month-end close for data integrity.

```mermaid
flowchart LR
    A[Step 1: Data Gathering / Product Review] --> B[Step 2: Demand Planning]
    B --> C[Step 3: Supply Planning]
    C --> D[Step 4: Pre-SOP Meeting / Reconciliation]
    D --> E[Step 5: Executive SOP Meeting]
    E -->|Approved Plan feeds next cycle| A
```

### Step 1: Data Gathering and Product/Portfolio Review

**Key Points**

- Occurs in the first 1–3 working days after month-end close.
- Collects actual sales, shipments, production output, inventory levels, and backlog data from the ERP/transactional systems.
- Reconciles the prior month's approved plan against actuals to compute forecast error and plan adherence metrics (e.g., MAPE, bias, fill rate).
- Includes a **Product Review** sub-step (in some frameworks, "Step 0" or integrated here) covering new product introductions (NPI), phase-outs, and portfolio changes that will affect the forecast baseline.
- Data quality gates are critical: garbage-in at this stage propagates through all downstream steps.

**Example** — Typical data reconciliation table:

| Metric | Prior Month Plan | Actual | Variance | Variance % |
| --- | --- | --- | --- | --- |
| Family A Volume (units) | 12,000 | 11,400 | -600 | -5.0% |
| Family B Volume (units) | 8,500 | 9,100 | +600 | +7.1% |
| Total Revenue ($) | 2,050,000 | 2,010,500 | -39,500 | -1.9% |

### Step 2: Demand Planning

**Key Points**

- Statistical forecasts are generated at the product family level (see aggregation methods), then adjusted with market intelligence, promotional plans, and sales input.
- Culminates in a **Consensus Demand Review**, where Sales, Marketing, and Demand Planning agree on a single unconstrained demand forecast — deliberately unconstrained by supply capability at this stage to surface true market opportunity.
- Forecast Value Added (FVA) analysis is often applied here to determine whether manual overrides to the statistical baseline are actually improving accuracy.
- Output: an agreed, documented demand plan by product family and time bucket (typically monthly buckets for months 1–3, extending to quarterly beyond).

$$FVA = MAPE_{naive} - MAPE_{override}$$

A positive FVA indicates the manual/statistical process is adding value over a naive forecast; a negative FVA indicates the override is degrading accuracy.

### Step 3: Supply Planning

**Key Points**

- Supply/Operations Planning takes the unconstrained demand plan and tests it against available capacity, materials, and logistics constraints using Rough-Cut Capacity Planning (RCCP).
- Identifies gaps: where demand exceeds capacity (requiring overtime, subcontracting, or inventory build) or where capacity exceeds demand (requiring cost/utilization decisions).
- Produces one or more **supply scenarios** with associated costs, risks, and service-level trade-offs — this is where the plan becomes "constrained" and options for balancing are generated for the Pre-SOP step.
- Inventory and backlog strategies (build-ahead, allocation rules) are proposed here, not decided — decisions on unresolved gaps are escalated.

**Example** — Capacity gap analysis:

| Product Family | Demand (std hrs) | Available Capacity (std hrs) | Gap | Proposed Resolution |
| --- | --- | --- | --- | --- |
| Family A | 4,200 | 3,800 | -400 | Add weekend overtime shift |
| Family B | 2,900 | 3,200 | +300 | Absorb; no action needed |

### Step 4: Pre-SOP Meeting (Pre-Meeting / Reconciliation)

**Key Points**

- A cross-functional working-level meeting (Demand, Supply, Finance, Product Management) that reconciles the demand and supply plans into a single set of recommendations.
- Identifies and resolves as many gaps as possible at this level; unresolved gaps, major risks, and decisions requiring trade-offs (cost vs. service vs. inventory) are escalated with clear options and financial implications to the Executive Meeting.
- Translates the volumetric/units plan into financial terms (revenue, margin, working capital impact) — a defining feature that distinguishes Integrated Business Planning from classic S&OP, since IBP requires full financial reconciliation at this stage, not just at the executive level.
- Produces a formal agenda and pre-read package for the executive meeting, including scenario comparisons.

```mermaid
flowchart TD
    A[Unconstrained Demand Plan] --> C{Pre-SOP Reconciliation}
    B[Constrained Supply Scenarios] --> C
    C --> D[Resolved Gaps: Finalized Recommendations]
    C --> E[Unresolved Gaps: Escalated Decisions]
    D --> F[Executive SOP Meeting Package]
    E --> F
```

### Step 5: Executive S&OP Meeting

**Key Points**

- Chaired by the General Manager/CEO or business unit leader; attended by functional VPs (Sales, Marketing, Supply Chain, Finance, Product).
- Reviews escalated decisions and scenario trade-offs from the Pre-SOP meeting — this meeting should focus on *decisions*, not data review, if prior steps were executed well.
- Approves the single, unified operating plan: the "one set of numbers" used across Sales, Finance, and Operations for the coming month(s).
- Reviews strategic/portfolio issues, major risks (supply disruptions, customer concentration), and performance against prior commitments.
- The approved output becomes the constraint/target baseline for the following month's cycle (feeding back into Step 1), and formally updates the financial forecast used in Sales & Financial Planning integration.

**Conclusion**

The five-step cycle functions as a closed-loop management system: each month re-validates assumptions against actuals, escalates only genuine decisions to executives, and ensures Sales, Operations, and Finance operate from a single reconciled plan rather than disconnected functional forecasts. The rigor and cadence discipline — not any single analytical technique — is what differentiates a mature S&OP/IBP process from ad hoc cross-functional coordination.

### Related Topics

- Rough-Cut Capacity Planning (RCCP) Methodology
- Forecast Value Added (FVA) Analysis
- Integrated Business Planning vs. Classic S&OP: Financial Integration
- Scenario Planning and What-If Analysis in IBP
- Demand-Supply Balancing and Gap Resolution Strategies
- Product Family Definition and Aggregation
- S&OP Maturity Models (Wallace/Stahl Framework)
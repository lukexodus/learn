## Project Costing and Revenue Recognition


### Overview

Project Costing and Revenue Recognition governs how ERP systems accumulate cost against project structures (typically WBS elements and networks) and how that cost and associated contract value are translated into recognized revenue over the life of an Engineer-to-Order (ETO) or project-based engagement. Unlike make-to-stock environments where revenue recognizes at shipment/invoice, ETO projects often span multiple fiscal periods, requiring recognition methods that reflect progress rather than discrete transaction events.

### Project Costing Fundamentals

#### Cost Object Hierarchy

In project-based ERP, costs post against a hierarchy of cost-collecting objects:



```
Project (top-level cost object)
  └─ WBS Element (cost/revenue collector, budget carrier)
       └─ Network Activity (scheduling + cost driver)
            └─ Cost postings: labor, material, overhead, external services
```

Every actual cost transaction — goods issue, time confirmation, vendor invoice, internal activity allocation — is account-assigned to a WBS element (directly) or a network activity (which rolls up to its assigned WBS element).

#### Cost Categories

| Category | Description | Example |
| --- | --- | --- |
| Direct Material | Materials issued/consumed against the project | Steel plate for custom frame |
| Direct Labor | Confirmed labor hours × internal activity rate | Machinist hours on Network Activity C |
| External Services | Subcontracted work, purchased services | Third-party welding certification |
| Overhead | Allocated indirect costs via costing sheets/overhead rates | Factory overhead % applied to direct labor |
| Other Direct Costs | Travel, freight, permits specific to the project | Site commissioning travel |

#### Planned vs. Actual Costing

- **Cost Planning**: Budgets are set at the WBS element level, often derived bottom-up from network activity resource plans (planned labor hours × rate, planned material costs from BOM, planned external service estimates) or top-down from a sales quotation.
- **Budget vs. Plan**: In many ERP systems (e.g., SAP PS), "Plan" is the detailed bottom-up estimate; "Budget" is the approved, often top-down-adjusted authorization to spend, with availability control (AVAC) preventing postings that exceed budget tolerance.
- **Actual Costing**: Real transactions post against WBS/network as work is executed, drawn from goods movements, time sheets, and AP invoices.
- **Commitments**: Open purchase orders and reservations represent *committed but not yet actual* cost — critical for accurate cost-to-complete visibility, since actuals alone understate exposure.

$$\text{Estimate at Completion (EAC)} = \text{Actual Cost to Date} + \text{Estimate to Complete (ETC)}$$

#### Overhead Allocation

Overheads are typically applied via **costing sheets** (percentage-based, e.g., % of direct labor or material) or **activity-based allocation** (rate per hour of a specific cost center's activity type). This ensures indirect costs (facility, supervision, utilities) are absorbed into project cost without direct tracing.

**Example**

A project WBS element accumulates $120,000 direct material and $45,000 direct labor. A 15% material overhead and 60% labor overhead apply:

- Material overhead: $120{,}000 \times 0.15 = 18{,}000$
- Labor overhead: $45{,}000 \times 0.60 = 27{,}000$
- Total project cost: $120{,}000 + 45{,}000 + 18{,}000 + 27{,}000 = 210{,}000$

### Revenue Recognition Methods

#### 1. Percentage of Completion (POC)

Revenue is recognized in proportion to work completed, regardless of billing timing. This is the dominant method for long-duration ETO/construction-type contracts under both ASC 606 (US GAAP) and IFRS 15, provided the contract meets "over time" recognition criteria (e.g., the customer controls the asset as it's created, or the work has no alternative use and there's an enforceable right to payment).

**Cost-to-Cost POC** (most common in ERP):

$$\text{\% Complete} = \frac{\text{Actual Cost to Date}}{\text{Estimate at Completion (EAC)}}$$



$$\text{Revenue Recognized to Date} = \text{\% Complete} \times \text{Total Contract Value}$$

**Example**

| Metric | Value |
| --- | --- |
| Total Contract Value | $1,000,000 |
| Actual Cost to Date | $300,000 |
| Estimated Cost at Completion | $750,000 |
| % Complete | $300{,}000 / 750{,}000 = 40\%$ |
| Revenue Recognized to Date | $1{,}000{,}000 \times 0.40 = 400{,}000$ |
| Gross Margin Recognized | $400{,}000 - 300{,}000 = 100{,}000$ |

If actual billings to date were only $350,000, the system posts an **Unbilled Receivable** (Cost and Estimated Earnings in Excess of Billings) of $50,000. If billings exceeded recognized revenue, the system posts a **Billings in Excess of Costs** (deferred revenue) liability.

#### 2. Milestone-Based Recognition

Revenue recognizes when predefined, contractually significant milestones are achieved and accepted — common where POC's cost-based estimate is unreliable or the contract explicitly ties payment/recognition to deliverables.



```
Milestone 1: Design Approval        — 20% of contract value
Milestone 2: Material Procured      — 15%
Milestone 3: Fabrication Complete   — 30%
Milestone 4: Site Installation      — 25%
Milestone 5: Commissioning Sign-off — 10%
```

Each milestone is typically modeled as a **billing milestone** on the WBS element or a **sales order billing plan** line, with a status (planned/reached/invoiced) that triggers revenue posting and/or invoice generation upon confirmation.

#### 3. Completed Contract Method

Revenue and cost are recognized only when the project is fully complete. Rare under current standards (ASC 606/IFRS 15 favor over-time recognition when criteria are met), generally reserved for short-duration projects or contracts where reliable progress estimation isn't possible. [Inference] Its use has narrowed significantly since the shift to ASC 606/IFRS 15 relative to older standards (e.g., prior ASC 605), though exact applicability depends on contract-specific judgment outside the ERP's scope.

#### 4. Units-of-Delivery Method

For projects delivering multiple identical or near-identical units (e.g., a batch of custom machines under one contract), revenue recognizes per unit shipped/accepted, using a per-unit portion of total contract value.

### ERP Mechanics: Results Analysis / Revenue Recognition Run

Most ERP systems (SAP PS/CO "Results Analysis," Oracle Project Billing, Dynamics 365 Project Operations) execute a **periodic revenue recognition batch process** that:

1. Reads actual costs, commitments, planned costs, and billing data per WBS element/project.
2. Calculates % complete (cost-to-cost, or a manually entered/milestone-driven override).
3. Determines recognized revenue and matches it against billed amounts.
4. Posts the delta to Unbilled AR or Deferred Revenue (Billings in Excess) accounts.
5. Optionally recognizes **reserves for anticipated losses** (Loss Recognition) immediately if EAC exceeds contract value — required under both cost-to-cost POC conventions and accounting standards (a loss is recognized in full in the period identified, not spread over remaining completion).

```mermaid
flowchart TD
    A[Actual Costs Posted<br/>to WBS Element] --> B[Periodic RA/Revenue<br/>Recognition Run]
    C[Planned Cost / EAC] --> B
    D[Billing Plan / Invoices] --> B
    B --> E{EAC > Contract Value?}
    E -->|Yes| F[Recognize Full<br/>Loss Immediately]
    E -->|No| G[Calculate % Complete<br/>Cost-to-Cost]
    G --> H[Post Recognized Revenue]
    H --> I{Recognized > Billed?}
    I -->|Yes| J[Unbilled Receivable]
    I -->|No| K[Billings in Excess<br/>Deferred Revenue]
```

#### Results Analysis Categories (illustrative, SAP-style terminology)

| Category | Meaning |
| --- | --- |
| WIP (Work in Process) | Capitalized cost not yet expensed, pending recognition |
| Reserves for Unrealized Costs | Costs incurred but revenue not yet earned proportionally |
| Reserves for Imminent Loss | Full anticipated loss on the contract, booked immediately |
| Calculated Revenue | System-computed revenue based on % complete |
| Cost of Sales | Portion of cost matched to recognized revenue |

### Change Order Impact

ETO projects routinely undergo **scope changes** (engineering change orders, customer-requested modifications). Each approved change order typically:

- Updates the contract value (and WBS/network budget)
- Updates the EAC (revised cost estimate)
- Is evaluated for **cumulative catch-up adjustment**: since % complete = cost-to-date / EAC, a revised EAC changes the % complete retroactively, requiring a one-time revenue adjustment in the period of change (not a restatement of prior periods) — this is standard cost-to-cost POC treatment under ASC 606/IFRS 15.

**Example**

Using the earlier example, suppose a change order at 40% complete increases contract value to $1,100,000 and EAC to $800,000:

- New % complete: $300{,}000 / 800{,}000 = 37.5\%$
- New revenue recognized to date: $1{,}100{,}000 \times 0.375 = 412{,}500$
- Catch-up adjustment this period: $412{,}500 - 400{,}000 = 12{,}500$ (additional revenue recognized in the current period to true up)

### Variance and Profitability Analysis

- **Cost Variance (CV)**: $CV = EV - AC$ (Earned Value minus Actual Cost); negative indicates over budget.
- **At-completion variance**: $\text{Budget at Completion} - EAC$; negative signals a forecasted loss requiring reserve.
- Project profitability reports typically compare Planned Margin (at contract signing) vs. Current Margin (with change orders and re-forecasts) vs. Actual Margin (post-completion), giving management visibility into margin erosion trends across the project lifecycle.

### Key Points

- WBS elements/networks are simultaneously the **cost collection** and **revenue recognition** unit — this dual role is what distinguishes project accounting from standard order-based costing.
- Cost-to-cost POC ties revenue recognition directly to the accuracy of the EAC — poor cost forecasting distorts recognized revenue, not just budget variance reporting.
- Loss recognition is asymmetric: the system fully recognizes anticipated losses immediately upon detection, but earns profit only progressively as work completes.
- Unbilled receivables and deferred revenue are **derived balance sheet postings**, not manually entered — they fall out of the gap between the revenue recognition calculation and actual billing plan execution.
- Change orders require careful EAC and contract value maintenance, since they directly drive catch-up revenue adjustments.

**Conclusion**

Project Costing and Revenue Recognition connect the operational reality of an ETO project — costs accumulating against WBS/network structures as engineering, procurement, and fabrication proceed — to the financial reality required by accounting standards: revenue that reflects genuine progress rather than arbitrary billing events. The cost-to-cost POC calculation, periodic results-analysis runs, and disciplined change-order/EAC maintenance together ensure that project financials stay both compliant and operationally meaningful throughout a project's multi-period lifecycle.

**Related Topics**

- Results Analysis Configuration and Valuation Methods (SAP CO-PA/PS)
- ASC 606 / IFRS 15 Five-Step Revenue Recognition Model
- Earned Value Management (EVM) Metrics: CPI, SPI, TCPI
- Availability Control (AVAC) and Budget Enforcement
- Change Order Management in Engineer-to-Order Projects
- Project Settlement and Asset Capitalization (Capital Projects)
- Multi-Currency and Multi-GAAP Project Accounting
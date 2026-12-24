## Monitoring In House Cost Performance

### Definition and Purpose

Monitoring in-house cost performance is the ongoing discipline of tracking, analyzing, and reporting the actual cost of an insourced function against the projections established in the original make-or-buy business case, throughout steady-state operation. Where ramp-up planning and dual sourcing management govern the transition period, cost performance monitoring is the permanent operating discipline that follows — confirming, quarter after quarter and year after year, that the insourcing decision continues to deliver the economic outcome it was approved to achieve.

Within Total Cost of Ownership (TCO) analysis, this discipline closes the loop on the original make-or-buy decision. A TCO model is a forecast made at a point in time under a specific set of assumptions; monitoring actual cost performance is what confirms, refutes, or refines those assumptions over the life of the insourced operation, and provides the evidence base for future make-or-buy decisions — including whether to continue insourcing, invest further, or reconsider outsourcing.

### Relationship to Make-or-Buy Analysis

$$Variance_t = TCO_{actual,t} - TCO_{projected,t}$$

Cost performance monitoring makes this variance visible and actionable on an ongoing basis, rather than allowing it to accumulate silently until a periodic strategic review reveals a large, hard-to-explain gap between projection and reality. It also generates the empirical cost data needed to make future make-or-buy decisions with greater confidence, since actual internal cost performance is a far more reliable input than the estimates used in the original business case.

### The Cost Performance Monitoring Framework

```mermaid
flowchart TD
    A[Baseline and Target Definition] --> B[Cost Data Collection]
    B --> C[Cost Allocation and Attribution]
    C --> D[Variance Analysis]
    D --> E[Root Cause Investigation]
    E --> F[Corrective Action or Model Recalibration]
    F --> G[Periodic Reporting to Governance]
    G --> H[Benchmark Comparison]
    H --> A
```

#### 1. Baseline and Target Definition

Establishes the specific cost metrics, target values, and time horizons against which actual performance will be tracked, typically derived directly from the original make-or-buy business case's TCO model, broken into trackable components (fixed cost, variable cost, quality/COPQ, overhead) rather than monitored only as a single aggregate figure.

#### 2. Cost Data Collection

Gathers actual cost data across all relevant categories: direct labor (fully loaded, consistent with the loaded-cost methodology used in the original business case), materials/supplies, equipment depreciation and maintenance, facility costs (rent/utilities/allocated overhead), and quality-related costs (rework, scrap, defect remediation). Data typically draws from the organization's general ledger/ERP system, time-tracking systems, and quality management system records.

#### 3. Cost Allocation and Attribution

Because insourced functions typically share organizational infrastructure (finance, HR, IT, facilities) with other business units, accurately attributing shared/overhead costs to the specific insourced function requires a defined allocation methodology — commonly activity-based costing (allocating overhead based on actual resource consumption drivers) or a simpler allocation basis (e.g., headcount or square footage proportion), chosen based on the materiality of overhead relative to direct costs and the practicality of more granular tracking.

$$C_{allocated} = C_{overhead,pool} \times \frac{Driver_{function}}{Driver_{total}}$$

Inconsistent or overly simplified allocation methodology is a common source of misleading cost performance data, since it can either understate the function's true fully loaded cost (if overhead is under-allocated) or overstate it (if allocation drivers don't reflect actual resource consumption).

#### 4. Variance Analysis

Compares actual cost performance against the baseline targets across each tracked component, typically distinguishing:

| Variance Type | Description |
| --- | --- |
| Volume variance | Cost difference attributable to actual volume differing from forecasted volume |
| Rate variance | Cost difference attributable to actual per-unit cost (labor rate, material cost) differing from planned rate |
| Efficiency variance | Cost difference attributable to actual productivity/process efficiency differing from planned efficiency |
| Mix variance | Cost difference attributable to a different mix of product/service types than originally planned |

This decomposition, standard in cost accounting practice, allows variance to be attributed to a specific, actionable cause rather than left as an undifferentiated total gap between actual and planned cost.

$$Total Variance = Volume Variance + Rate Variance + Efficiency Variance + Mix Variance$$

#### 5. Root Cause Investigation

For material variances (positive or negative, exceeding a defined materiality threshold), root cause investigation determines whether the driver is a one-time/transient factor (e.g., an equipment failure, an unusual demand spike) or a structural, ongoing factor (e.g., a persistently higher-than-planned learning curve, sustained input cost inflation) — since the appropriate response differs materially between the two.

#### 6. Corrective Action or Model Recalibration

Where root cause investigation identifies an addressable operational issue, corrective action is initiated (e.g., process improvement per the lean operations discipline, additional training, staffing adjustment via the scaling and utilization management discipline). Where the root cause reflects a structural change in underlying assumptions (e.g., a permanently higher input cost, a durable shift in demand pattern), the TCO model itself should be recalibrated to reflect the new reality, rather than continuing to measure performance against an outdated baseline.

#### 7. Periodic Reporting to Governance

Cost performance is typically reported through a structured cadence to relevant stakeholders — operational managers (frequent, granular reporting), functional/business unit leadership (periodic summary reporting), and executive sponsors or the original approval body for the make-or-buy decision (periodic strategic review, often aligned to the business case's original payback/ROI timeline commitments).

#### 8. Benchmark Comparison

Beyond internal target comparison, mature cost performance monitoring incorporates external benchmarking — comparing the insourced function's actual unit cost against current market rates for the equivalent outsourced service, which serves two purposes: validating that the original make decision remains sound on an ongoing basis (not just against the original static business case), and providing an objective reference point if the make-or-buy decision is ever revisited.

$$TCO_{make,current} \text{ vs. } TCO_{buy,current market rate}$$

This comparison should use *current* market pricing rather than the pricing available at the time of the original decision, since vendor market pricing evolves over time and a make decision that was correct when made may no longer hold if market outsourcing rates have shifted materially.

### Key Cost Performance Metrics

| Metric | Formula/Purpose |
| --- | --- |
| Unit cost trend | $\frac{Total Cost_t}{Volume_t}$ tracked over time; should trend toward and stabilize at target |
| Fixed cost absorption | Actual fixed cost per unit vs. planned, sensitive to utilization (see scaling and utilization management) |
| Cost of quality (COPQ) trend | Prevention + appraisal + internal failure + external failure costs, tracked over time |
| Budget variance | $\frac{Actual - Budget}{Budget}$, tracked by cost category |
| Make-vs-buy cost ratio | $\frac{TCO_{make,current}}{TCO_{buy,current market}}$, tracked periodically as an ongoing decision validation check |

### Governance Cadence for Cost Performance Review

| Forum | Participants | Frequency | Focus |
| --- | --- | --- | --- |
| Operational cost review | Function manager, finance business partner | Monthly | Granular variance analysis, near-term corrective action |
| Functional leadership review | Business unit/functional leadership | Quarterly | Trend analysis, resource allocation decisions |
| Executive/sponsor review | Original business case sponsors, finance leadership | Annually or per business case commitment schedule | Validation against original ROI/payback commitments, strategic continuation decision |

### Example

A company insourced a payroll processing function two years ago based on a business case projecting a steady-state cost of $14/employee/month, versus a prior outsourced cost of $19/employee/month, with a projected 18-month payback on a $1.2M implementation investment.

**Ongoing cost performance monitoring reveals**:

- Year 1 actual cost averaged $16.50/employee/month — above target but explained by an extended ramp-up period (consistent with modeled learning curve assumptions) and one-time transition costs still amortizing.
- Year 2 actual cost stabilizes at $13.20/employee/month — below the original $14 target, driven by a favorable efficiency variance (process improvements identified through ongoing lean/continuous improvement work) partially offset by an unfavorable rate variance (a benefits cost increase affecting fully loaded labor cost).
- Cost allocation review identifies that IT infrastructure overhead allocated to the payroll function had been using an outdated headcount-based allocation driver that overstated the function's true overhead burden; recalibrating to an activity-based allocation reduces the function's reported cost by $0.40/employee/month, revealing the function was performing slightly better than previously reported.
- Benchmark comparison against current market outsourced payroll pricing (which has itself declined somewhat due to broader market competition) confirms the make decision remains favorable: current market outsourced rate is approximately $17.50/employee/month against the function's current $12.80/employee/month actual cost.

$$Payback_{actual} \approx Payback_{planned} + 3 months$$

The modest payback extension, fully explained by the documented ramp-up variance, does not undermine confidence in the original decision — and the benchmark comparison confirms the insourcing decision remains economically sound on an ongoing basis, not merely as a one-time historical judgment.

### Common Pitfalls

- **Monitoring only against the original static business case** without periodically recalibrating for structural changes in cost drivers (input cost inflation, demand pattern shifts), leading to persistently "unfavorable" variance reports that actually reflect an outdated baseline rather than true underperformance.
- **Inconsistent or overly simplistic overhead allocation**, producing cost performance data that misrepresents the function's true fully loaded cost and undermines confidence in the monitoring process itself.
- **No variance decomposition**, reporting only a total actual-vs-target gap without distinguishing volume, rate, efficiency, and mix drivers, making the variance difficult to act upon.
- **Infrequent or purely annual reporting**, missing the opportunity for timely corrective action on emerging unfavorable trends before they compound into a significant cumulative gap.
- **No external benchmark comparison**, monitoring only against the original internal projection without periodically validating that the make decision remains favorable against current market outsourcing rates.
- **Treating favorable variance uncritically**, failing to investigate whether better-than-target performance reflects genuine efficiency gains or a measurement/allocation error (as in the overhead example above), either of which requires different follow-up action.

**Related Topics**

- Scaling and Utilization Management
- Process Design and Lean Operations
- Quality Systems and Certification (Cost of Quality)
- Ramp-Up Planning and Learning Curve Management
- Activity-Based Costing and Overhead Allocation
- Total Cost of Ownership Model Recalibration
- Make-or-Buy Decision Reversal and Periodic Re-Evaluation
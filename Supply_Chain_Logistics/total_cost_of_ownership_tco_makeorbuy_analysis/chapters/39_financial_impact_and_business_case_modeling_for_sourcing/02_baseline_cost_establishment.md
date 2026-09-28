## Baseline Cost Establishment


### Definition and Scope

Baseline cost establishment is the process of quantifying the full current-state cost of performing a function internally before any make-or-buy comparison is undertaken. It serves as the reference point against which every alternative option (outsourcing, hybrid sourcing, or process redesign) is measured. A business case's financial credibility depends heavily on baseline accuracy: an incomplete or inflated baseline will bias the entire comparison, often making outsourcing appear more favorable than it actually is, while an artificially deflated baseline can conceal genuine savings opportunities.

Scope typically includes:

- Direct cost capture (labor, materials, licenses)
- Indirect and allocated cost capture (overhead, shared services, facilities)
- Hidden and opportunity costs frequently omitted from departmental budgets
- Normalization across time periods and cost categories for comparability

### Why Baseline Accuracy Is a Distinct Discipline

Unlike a simple budget review, baseline cost establishment must reconstruct the *fully loaded* cost of a function, which frequently diverges from what appears in a single departmental line item. Three structural issues make this difficult:

- **Cost fragmentation**: The true cost of a function is often distributed across multiple budget lines, cost centers, or even multiple departments (e.g., an internal IT help desk's cost includes not only help desk staff salaries, but also a share of facilities, a share of the shared telephony platform, and management overhead charged elsewhere).
- **Sunk versus avoidable cost confusion**: Baseline models must distinguish costs that will continue regardless of the sourcing decision (e.g., a building lease with years remaining) from costs that would actually be eliminated or redirected if the function were outsourced.
- **Absence of true unit costing**: Many internal functions have never been costed on a per-unit basis (e.g., cost per invoice processed, cost per support ticket resolved), making direct comparison to a vendor's per-unit pricing structure difficult without first deriving an equivalent internal unit cost.

**Key Points**

- A baseline that only reflects the direct departmental budget, without capturing allocated overhead and hidden costs, will understate the true cost of the make option and bias the comparison toward buy.
- Distinguishing avoidable from sunk cost is essential: including a cost in the baseline that will not actually be eliminated by outsourcing overstates the savings potential of the buy option.

### Baseline Construction Framework

```mermaid
flowchart TD
    A[Define Function Scope and Boundaries] --> B[Identify Direct Costs]
    B --> C[Identify Allocated/Overhead Costs]
    C --> D[Identify Hidden and Opportunity Costs]
    D --> E[Classify Each Cost as Avoidable or Sunk]
    E --> F[Normalize to Common Time Period and Unit Basis]
    F --> G[Validate Against Independent Financial Records]
    G --> H[Finalized Baseline Cost Model]
```

### Cost Category Breakdown

| Cost Category | Examples | Common Capture Failure |
| --- | --- | --- |
| Direct labor | Salaries, benefits, payroll taxes for staff performing the function | Excluding benefits/payroll tax loading, using base salary only |
| Direct materials/licenses | Software licenses, consumables, equipment specific to the function | Licenses shared across functions not allocated proportionally |
| Allocated overhead | Facilities, utilities, shared IT infrastructure, management layers | Overhead allocation methodology inconsistent or outdated |
| Hidden costs | Training time, quality rework, informal cross-department support | Rarely tracked in any ledger; requires interview-based discovery |
| Opportunity costs | Value of capacity freed if staff redeployed to higher-value work | Frequently omitted entirely because it does not appear in any financial statement |
| One-time/sunk costs | Prior capital investment in equipment or systems already in place | Incorrectly included as an ongoing avoidable cost when it is not |

### Example: Establishing the Baseline for an Internal Payroll Function

An organization considers outsourcing its payroll processing function and must first establish its true current-state cost.

**Direct costs identified**

- 3 FTE payroll specialists: fully loaded salary and benefits
- Payroll software license fee (allocated proportionally if the license also supports other HR functions)

**Allocated overhead identified**

- Proportional share of HR department management overhead
- Proportional share of office space and IT support based on headcount

**Hidden costs discovered through process interviews**

- Approximately 15% of a payroll specialist's time spent on ad hoc reconciliation rework due to an upstream data quality issue in the time-tracking system — a cost not visible in any budget line but directly attributable to the function's current-state inefficiency
- Periodic overtime during year-end tax filing season, inconsistently captured in the annual budget average

**Sunk cost correctly excluded from avoidable savings**

- The payroll software's multi-year license was pre-paid and is non-refundable; while it appears as a sunk cost during the remaining contract term, it should not be counted as an ongoing cost avoided by outsourcing until the license term naturally expires

[Inference] The 15% rework time discovered through interviews is a common pattern in baseline studies: process inefficiencies embedded in the current state are often invisible in standard budget reporting and only surface through direct process observation or staff interviews, meaning a baseline built purely from financial system exports frequently understates true current-state cost. The specific 15% figure here is illustrative, not a benchmarked industry average.

### Unit Cost Derivation

To enable comparison against vendor per-unit pricing, the baseline should be converted to a per-unit cost basis wherever the function has a countable output:

$$C_{unit} = \frac{C_{total,\ avoidable}}{V}$$

Where $C_{unit}$ is the derived cost per unit, $C_{total,\ avoidable}$ is the total avoidable (non-sunk) annual cost of the function, and $V$ is the annual volume of units processed (e.g., invoices, payroll runs, support tickets).

This unit cost then becomes directly comparable to a vendor's quoted per-unit price, which is the format in which most outsourcing bids are structured.

### Baseline Validation Techniques

- **Independent reconciliation**: Cross-checking the constructed baseline against general ledger data and departmental budget actuals to confirm no major cost category was omitted or double-counted.
- **Time-and-motion or activity-based costing**: For functions with significant hidden or shared-time costs, direct observation or time-tracking studies can more accurately allocate labor cost to the specific function under review than budget estimates alone.
- **Peer/historical benchmarking**: Comparing the derived unit cost against prior-year trends or, where available, published industry benchmarks, primarily as a sanity check rather than a substitute for the organization's own bottom-up cost build.

**Key Points**

- Validation against independent financial records is not optional: an unvalidated baseline is a common point of challenge when a business case is later reviewed by finance or audit functions.
- Activity-based costing is particularly valuable when a function's staff split their time across multiple activities, since a simple headcount-times-salary calculation will misattribute cost in such cases.

### Illustration: Baseline Cost Iceberg (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="30" text-anchor="middle" font-size="16" font-weight="bold">Baseline Cost Iceberg (svg_diagram)</text>
<line x1="40" y1="150" x2="600" y2="150" stroke="#1155cc" stroke-width="2" stroke-dasharray="6,4" />
<text x="560" y="140" font-size="11" fill="#1155cc">Visible in Budget</text>
<polygon points="320,60 420,150 220,150" fill="#cfe2f3" stroke="#1155cc" />
<text x="320" y="120" text-anchor="middle" font-size="12">Direct Labor</text>
<text x="320" y="135" text-anchor="middle" font-size="12">&amp; Licenses</text>
<polygon points="320,150 480,340 160,340" fill="#f4cccc" stroke="#990000" />
<text x="320" y="220" text-anchor="middle" font-size="12">Allocated Overhead</text>
<text x="320" y="260" text-anchor="middle" font-size="12">Hidden Rework Costs</text>
<text x="320" y="300" text-anchor="middle" font-size="12">Opportunity Costs</text>
<text x="560" y="300" font-size="11" fill="#990000">Hidden from Budget</text>
</svg>

### Common Pitfalls

- Building the baseline solely from a single department's budget, missing costs allocated or incurred in adjacent departments (facilities, shared IT, management)
- Failing to distinguish avoidable costs from sunk costs, overstating the apparent savings of outsourcing
- Omitting hidden costs such as rework, informal support, or seasonal overtime because they do not appear as distinct budget line items
- Using a stale or outdated overhead allocation methodology that no longer reflects actual current-state resource consumption
- Skipping independent validation against general ledger data, leaving the baseline vulnerable to challenge during business case review

**Related Topics**

- Activity-Based Costing Methodology
- Overhead Allocation Models in Shared Services Environments
- Sunk Cost Fallacy in Sourcing Decision-Making
- Unit Cost Benchmarking Against Vendor Pricing Structures
- Opportunity Cost Quantification for Redeployed Capacity
- Data Quality Issues as a Hidden Driver of Process Cost
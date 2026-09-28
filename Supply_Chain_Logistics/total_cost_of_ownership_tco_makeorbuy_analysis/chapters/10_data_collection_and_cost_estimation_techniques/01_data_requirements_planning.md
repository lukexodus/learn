## Data Requirements Planning

### Definition and Purpose

Data requirements planning is the upfront process of identifying, specifying, and organizing exactly what data a Total Cost of Ownership (TCO) model will need before data collection begins. It sits at the transition point between defining the model's structure and actually populating it with values: the cost element list establishes *what categories* of cost are in scope, and model architecture establishes *how* those categories are calculated and organized, but neither specifies *what data, at what granularity, from what source, is required to populate each cost element*. Data requirements planning closes this gap, converting a structural cost element list into a concrete, actionable data collection plan.

Skipping this planning step typically results in one of two failure modes: analysts collect data reactively and inefficiently, discovering gaps only when a formula requires an input that was never sourced, or analysts over-collect low-value data while under-collecting the specific high-impact data points that materially affect the final comparison.

### Core Planning Questions

For every cost element on the cost element list, data requirements planning answers a consistent set of questions before any data collection activity begins:

| Question | Purpose |
| --- | --- |
| What specific data point is needed? | Defines the exact metric, not just the cost category (e.g., "annual kWh consumption per unit," not just "energy cost") |
| At what granularity? | Determines whether aggregate, category-level, or line-item-level detail is required |
| Over what time period? | Determines whether a single point-in-time value or a time series is needed |
| From what source? | Identifies where the data will come from (internal system, vendor quote, external benchmark, expert estimate) |
| Who owns retrieval? | Assigns accountability for actually obtaining the data |
| What is the required confidence level? | Determines how much validation or cross-checking the data point warrants, consistent with the sensitivity and materiality considerations applied later in the model |
| By when is it needed? | Sequences collection against the overall model-build timeline |

**Key Points**

- Data requirements should be derived directly from the cost element list rather than developed independently — every cost element should map to at least one explicit data requirement, and every data requirement should map back to a specific cost element.
- Planning should distinguish data that is genuinely necessary from data that would merely be "nice to have," using the same materiality logic applied when scoping the cost element list itself.
- The specificity of the data requirement matters: a vague requirement like "get maintenance costs" produces inconsistent, hard-to-validate results compared to a precise requirement like "annual scheduled preventive maintenance labor hours and parts cost, by asset, for the trailing 24 months."

### Data Requirements Matrix

A structured data requirements matrix is the standard planning artifact, typically built as a direct extension of the cost element register established during cost element list construction:

| Cost Element | Specific Data Point | Granularity | Time Period | Source | Owner | Confidence Needed | Due Date |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Direct labor (make scenario) | Fully loaded hourly labor rate by role | Per role/skill level | Current + 5-yr projection | HR compensation planning | HR Business Partner | High | Week 2 |
| Vendor unit price (buy scenario) | Quoted unit price with volume tiers | Per unit, by volume band | Contract term (3 yr) | Vendor RFP response | Procurement Lead | High | Week 1 |
| Equipment maintenance | Historical scheduled + unscheduled maintenance cost | Per asset, per year | Trailing 3 years | CMMS (maintenance system) | Maintenance Manager | Medium | Week 3 |
| Energy consumption | kWh usage and unit energy cost | Per production line | Trailing 12 months | Facilities/utility billing | Facilities Manager | Medium | Week 3 |
| Contract escalation clause | Annual price escalation percentage | Contract-level | Full contract term | Vendor contract document | Procurement Lead | High | Week 1 |

### Data Source Categorization

Understanding the nature of each data source informs both the collection method and the confidence level that should be recorded in the eventual assumption register.

| Source Category | Description | Typical Confidence | Collection Method |
| --- | --- | --- | --- |
| Internal transactional systems | ERP, CMMS, HRIS, procurement systems with recorded actuals | High (if data quality is good) | Direct system query/export |
| Contractual documents | Signed vendor contracts, leases, SLAs | High | Document review |
| Vendor-provided quotes/RFP responses | Pricing and terms provided by external vendors during a sourcing process | Medium-high (subject to vendor incentive to appear favorable) | Direct request, RFP process |
| External benchmarks/industry data | Published industry cost studies, indices | Medium | Literature/database search |
| Expert judgment/interviews | Subject matter expert estimates absent hard data | Low-medium | Structured interview or elicitation session |
| Historical organizational analogues | Costs from a comparable past project or decision | Medium | Internal records review |

### Data Requirements Planning Process

```mermaid
flowchart TD
    A[Completed Cost Element List] --> B[For Each Cost Element: Define Specific Data Point Needed]
    B --> C[Determine Required Granularity and Time Period]
    C --> D[Identify Candidate Data Source]
    D --> E{Source Internally Available?}
    E -->|Yes| F[Assign Internal Data Owner for Retrieval]
    E -->|No| G{External Source Exists - Vendor, Benchmark?}
    G -->|Yes| H[Assign Owner to Request/Retrieve External Data]
    G -->|No| I[Flag as Expert-Judgment-Required Data Point]
    F --> J[Set Required Confidence Level Based on Materiality]
    H --> J
    I --> J
    J --> K[Sequence Collection Timeline]
    K --> L[Consolidated Data Requirements Matrix]
    L --> M[Proceed to Data Collection Execution]
```

**Example**

In planning data requirements for a make-or-buy analysis of a customer support function, the analyst would work through the cost element list systematically:

- For the "make" alternative's direct labor element, the specific data point needed is not simply "labor cost" but "fully loaded hourly cost per support tier (Tier 1/2/3), current and projected for the analysis horizon," sourced from HR compensation planning, owned by the HR business partner, needed at high confidence since labor is typically the dominant cost driver in a services function
- For the "buy" alternative's vendor pricing element, the specific data point needed is "per-ticket or per-agent pricing with volume tiers, plus any minimum commitment or overage terms," sourced from the vendor's RFP response, owned by procurement, needed at high confidence, and explicitly cross-referenced against the escalation clause data point to avoid the common normalization pitfall of taking a headline quote at face value
- For transition/switching costs (often a hidden cost identified during cost element list construction), the specific data point needed is "estimated agent training hours and knowledge transfer cost," which may not exist as a hard internal record and would be flagged for expert judgment/interview collection with an explicitly lower confidence rating

### Prioritizing Data Collection Effort

Not all data requirements warrant equal collection rigor. Data requirements planning should incorporate an early, provisional materiality assessment — later refined through formal sensitivity analysis — to allocate collection effort efficiently:

| Priority Tier | Characteristic | Collection Approach |
| --- | --- | --- |
| High priority | Large cost elements, or elements suspected to be highly sensitive to the final ranking | Rigorous sourcing, multiple corroborating sources where feasible, high confidence required |
| Medium priority | Moderate cost elements with limited expected influence on ranking | Single reliable source sufficient, standard confidence |
| Low priority | Small cost elements near the materiality threshold | Reasonable estimate or proxy acceptable; disproportionate collection effort not justified |

[Inference] Because the true sensitivity of the model to a given cost element is not fully known until at least a preliminary model is built, this early prioritization is necessarily provisional; data requirements planning should therefore anticipate the likely need for a follow-up collection pass once initial sensitivity analysis identifies which assumptions actually matter most, rather than assuming the first-pass priority assessment will be final.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Vague data requirements not tied to a specific metric | Inconsistent or unusable data collected, requiring rework |
| No assigned owner for retrieval | Data collection stalls or falls through organizational gaps |
| Treating all data requirements as equal priority | Time wasted on precise collection of immaterial cost elements while material ones remain under-sourced |
| Failing to identify the source category upfront | Confidence levels are assigned arbitrarily later rather than reflecting the actual nature of the source |
| No planned timeline/sequencing | Data collection becomes a bottleneck discovered only when the model-build deadline is imminent |
| Not distinguishing "buy"-side data needs (vendor-provided, potentially favorably framed) from "make"-side data needs (internal, typically more granular) | Risks the asymmetric scrutiny bias, where internal data is collected more rigorously than external vendor data |

### Relationship to Downstream Stages

The completed data requirements matrix feeds directly into the subsequent data collection execution effort and ultimately populates the assumption register established during model construction — each data point collected should carry forward its source, confidence level, and owner information directly into that register, preserving the traceability needed for later model validation, audit trails, and reproducibility, rather than requiring this information to be reconstructed after the fact.

**Next Steps**

- Building the Cost Element List
- Documenting Assumptions
- Cost Estimation Techniques
- Direct vs. Indirect Cost Allocation Methods
- Sensitivity Analysis and Scenario Modeling
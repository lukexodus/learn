## Relevant Cost Analysis for Make or Buy


### Overview

Relevant Cost Analysis for Make or Buy establishes the foundational quantitative discipline for the Quantitative Cost Analysis chapter: identifying which costs should actually influence a Make-or-Buy decision, and — equally important — which costs should be explicitly excluded despite their apparent salience. The core principle borrowed from managerial accounting is that only costs which will differ between the make and buy alternatives, and which represent future cash flows, are relevant to the decision. Costs that remain identical under both alternatives, or that have already been incurred regardless of which option is chosen, carry no decision-relevant information and should not sway the comparison, however prominently they appear on existing financial statements.

This framework underlies every subsequent quantitative technique in this chapter (activity-based costing, sensitivity analysis, breakeven modeling, and NPV/discounted cash flow comparison) because each of those techniques only produces a valid comparison if it has first been fed the correct set of relevant costs as inputs.

### Key Points

- **Relevance is defined by differential impact**, not by size or accounting prominence — a cost is relevant only if its value changes depending on which alternative (make or buy) is chosen.
- **Sunk costs are never relevant** — costs already incurred and unrecoverable regardless of the current decision (e.g., past development spend on an existing internal system) should be excluded entirely from the make-or-buy comparison, even though they often anchor decision-makers' intuitions.
- **Opportunity costs are relevant even though they involve no direct cash outflow** — the forgone value of the next-best alternative use of a resource (e.g., capacity, staff time, facility space) committed to the "make" option must be included as a cost of that option.
- **Avoidable costs versus unavoidable costs** distinguish which portion of current internal cost structure would actually disappear if the activity were outsourced — allocated overhead that would persist regardless (e.g., a shared facility lease unaffected by this one activity's sourcing) is not relevant, while overhead that would genuinely be eliminated (e.g., a dedicated team's headcount) is relevant.
- **Full absorption costing figures from financial statements are frequently misleading inputs** for Make-or-Buy analysis, since they typically include allocated fixed and sunk costs that do not represent the true differential cost of the activity.

### The Relevance Test

A structured decision test for classifying any given cost:

$$\text{Cost is Relevant} \iff (\text{Cost differs between Make and Buy}) \land (\text{Cost is a future cost, not yet incurred})$$

Both conditions must hold. A cost that will occur under both alternatives at the same value fails the first condition (differential impact) and is irrelevant regardless of its magnitude. A cost that has already been incurred fails the second condition (future-ness) and is irrelevant regardless of how large or recently paid, since no decision made today can change a cost already sunk.

| Cost Type | Relevant? | Rationale |
| --- | --- | --- |
| Sunk development cost of existing internal system | No | Already incurred; unaffected by current decision |
| Direct variable cost of vendor per-unit pricing | Yes | Differs entirely between options (zero under make, nonzero under buy) |
| Avoidable internal labor cost (staff who would be reassigned or let go if outsourced) | Yes | Differs between options; disappears under buy |
| Unavoidable allocated corporate overhead | No | Persists identically regardless of this decision |
| Opportunity cost of internal capacity used for "make" | Yes | Represents forgone value of the next-best use of that capacity |
| Historical cost of equipment already owned and with no alternative use | No (except disposal/salvage value) | Sunk; only current salvage value or avoidable disposal cost is relevant |
| Future incremental maintenance cost under "make" | Yes | Differs from the "buy" alternative's absence of this cost |
| Depreciation on equipment retained regardless of decision | Generally No | Non-cash allocation of a sunk cost; only relevant if equipment could be sold/repurposed (opportunity cost of that alternative use) |

### Categories of Cost in Make-or-Buy Analysis

1. **Sunk costs** — historical costs already incurred and unrecoverable; excluded from the analysis entirely regardless of magnitude.
2. **Avoidable (differential) costs** — costs that would cease to exist under one alternative but not the other; these form the core of the relevant cost comparison.
3. **Unavoidable costs** — costs that persist under both alternatives (e.g., shared infrastructure, general corporate overhead unaffected by this specific decision); excluded from the comparison since they do not differentiate the options.
4. **Opportunity costs** — the value of the best forgone alternative use of a resource committed to one option; included as an implicit cost even though no direct cash changes hands.
5. **Incremental future costs** — new costs that would only be incurred under one specific alternative (e.g., a one-time migration cost only relevant to the "buy" transition, or new equipment purchase only relevant to "make").

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Relevant Cost Filtering for Make-or-Buy (svg_diagram)</text>
<rect x="40" y="60" width="520" height="60" rx="6" fill="#f0f0f0" stroke="#666" />
<text x="300" y="95" font-size="13" text-anchor="middle">All Costs Associated with the Activity</text>
<line x1="300" y1="120" x2="300" y2="150" stroke="#333" stroke-width="1.5" />
<polygon points="300,150 293,138 307,138" fill="#333" />
<rect x="40" y="155" width="240" height="60" rx="6" fill="#ffe6e6" stroke="#c0392b" />
<text x="160" y="180" font-size="12" font-weight="bold" text-anchor="middle">Sunk Costs</text>
<text x="160" y="198" font-size="10" text-anchor="middle">EXCLUDED (unrecoverable)</text>
<rect x="320" y="155" width="240" height="60" rx="6" fill="#ffe6e6" stroke="#c0392b" />
<text x="440" y="180" font-size="12" font-weight="bold" text-anchor="middle">Unavoidable Costs</text>
<text x="440" y="198" font-size="10" text-anchor="middle">EXCLUDED (persist regardless)</text>
<line x1="300" y1="120" x2="150" y2="255" stroke="#333" stroke-width="1.5" />
<line x1="300" y1="120" x2="450" y2="255" stroke="#333" stroke-width="1.5" />
<rect x="80" y="260" width="200" height="60" rx="6" fill="#e6ffe9" stroke="#1a7f37" />
<text x="180" y="285" font-size="12" font-weight="bold" text-anchor="middle">Avoidable/Differential</text>
<text x="180" y="303" font-size="10" text-anchor="middle">INCLUDED</text>
<rect x="330" y="260" width="200" height="60" rx="6" fill="#e6ffe9" stroke="#1a7f37" />
<text x="430" y="285" font-size="12" font-weight="bold" text-anchor="middle">Opportunity Costs</text>
<text x="430" y="303" font-size="10" text-anchor="middle">INCLUDED</text>
<line x1="180" y1="320" x2="300" y2="360" stroke="#333" stroke-width="1.5" />
<line x1="430" y1="320" x2="300" y2="360" stroke="#333" stroke-width="1.5" />
<rect x="180" y="365" width="240" height="30" rx="6" fill="#eaf2ff" stroke="#2c5f9e" />
<text x="300" y="385" font-size="12" font-weight="bold" text-anchor="middle">Relevant Cost Comparison</text>
</svg>

### Worked Numerical Example

Consider a hypothetical internal team currently performing an activity, being compared against a vendor quote:

**Current internal delivery (per year):**

- Fully allocated cost per financial statements: $450,000 (includes $120,000 of allocated general corporate overhead that would persist regardless of this decision, and $30,000 of depreciation on equipment already fully sunk with no resale value or alternative use)
- Avoidable direct labor and consumables if discontinued: $280,000
- Opportunity cost of freed capacity (staff redeployed to a project currently worth $40,000/year in unmet internal demand): $40,000

**Vendor quote (buy option, per year):** $310,000, plus a one-time transition cost of $15,000 in the first year.

**Incorrect (naive) comparison using fully allocated cost:**

$$\$450,000 \text{ (internal)} \text{ vs. } \$310,000 \text{ (vendor)} \Rightarrow \text{Buy appears to save } \$140,000/\text{year}$$

**Correct relevant cost comparison:**

$$\text{Relevant Make Cost} = \$280,000 \text{ (avoidable)} + \$40,000 \text{ (opportunity cost)} = \$320,000$$



$$\text{Relevant Buy Cost (Year 1)} = \$310,000 + \$15,000 = \$325,000$$



$$\text{Relevant Buy Cost (Year 2 onward)} = \$310,000$$

Once sunk depreciation and unavoidable allocated overhead are correctly excluded, and opportunity cost is correctly included, the true first-year comparison shows the buy option costing marginally more ($325,000 vs. $320,000), and only becoming favorable from year two onward ($310,000 vs. $320,000) — a materially different and more accurate conclusion than the naive $140,000 apparent savings suggested by unadjusted financial statement figures.

### Worked Example: Government Document Management System

Applying relevant cost principles to a records/workflow platform's sourcing decisions for a local government unit:

- **Existing legacy paper-records digitization effort**: Any sunk cost already spent on a prior, partially completed digitization initiative (staff time, scanning equipment already purchased) is irrelevant to the current decision of whether to continue that effort internally or switch to an outsourced digitization vendor for remaining records — only the cost to complete the remaining work under each alternative should be compared, not the cost already spent.
- **Existing on-premises server hardware**: If already purchased and with no viable resale market or alternative internal use, its historical purchase cost is sunk and irrelevant to a cloud migration decision; only the ongoing avoidable costs of continued on-premises operation (power, maintenance contracts, staff time) versus the vendor's cloud pricing are relevant, unless the hardware has genuine resale or redeployment value, in which case that forgone value becomes a relevant opportunity cost of continuing to use it.
- **Existing internal development team's salaries**: If the workflow engine team's salaries would continue to be paid regardless (e.g., staff would be redeployed to other LGU IT priorities rather than let go if this specific system were outsourced), then this labor cost is unavoidable with respect to this specific decision and should be excluded from the differential comparison — though the opportunity cost of what those staff would otherwise have been doing remains relevant.
- **Compliance mapping to records-retention law**: A one-time future cost to build automated compliance logic (whether performed internally or via a consultant) is a genuinely incremental future cost relevant to the comparison, while any past legal research already completed and paid for regardless of the chosen implementation path is sunk and irrelevant.

### Common Pitfalls

- **Anchoring on fully allocated accounting cost figures** — using financial statement costs directly without stripping out sunk and unavoidable components, systematically biasing the comparison in whichever direction the allocation methodology happens to favor.
- **Ignoring opportunity cost entirely because it involves no cash outflow** — treating only cash costs as relevant, which understates the true cost of the "make" option whenever internal capacity has a genuine alternative use.
- **Sunk cost fallacy in reverse** — refusing to outsource an activity specifically because significant money was already spent building internal capability, even though that spend is irrecoverable regardless of the current decision and should not influence it.
- **Misclassifying avoidable costs as unavoidable** — assuming allocated overhead or shared costs cannot be reduced, when a sufficiently significant sourcing change might in fact allow genuine reduction in shared infrastructure, staff, or facility costs that should then be treated as avoidable.

### Mermaid Diagram: Relevant Cost Classification Flow

```mermaid
flowchart TD
    A[Identify All Costs Associated with Activity] --> B{Cost Already Incurred?}
    B -- Yes --> C[Sunk Cost: Exclude from Analysis]
    B -- No --> D{Does Cost Differ Between Make and Buy?}
    D -- No --> E[Unavoidable Cost: Exclude from Analysis]
    D -- Yes --> F{Involves Direct Cash Outflow?}
    F -- Yes --> G[Avoidable/Differential Cost: Include]
    F -- No --> H{Represents Forgone Value of Alternative Use?}
    H -- Yes --> I[Opportunity Cost: Include]
    H -- No --> E
    G --> J[Compile Relevant Cost Comparison]
    I --> J
```

### Conclusion

Relevant Cost Analysis provides the essential filtering discipline that must precede any quantitative Make-or-Buy technique: sunk costs are excluded regardless of size, unavoidable costs are excluded regardless of accounting prominence, and opportunity costs are included even without direct cash outflow. Financial statement figures, built on full absorption costing conventions, are frequently poor direct inputs to this analysis and must be decomposed into their sunk, avoidable, unavoidable, and opportunity-cost components before a valid comparison can be constructed. Every subsequent quantitative technique in this chapter — activity-based costing, sensitivity analysis, and discounted cash flow comparison — depends on this relevant cost foundation being correctly established first.

**Related Topics**

- Alignment with Corporate Strategy (Preceding Chapter)
- Activity-Based Costing for Make-or-Buy Analysis
- Opportunity Cost Quantification Techniques
- Sunk Cost Fallacy in Managerial Decision-Making
- Discounted Cash Flow and Net Present Value Comparison for Sourcing Decisions
- Full Absorption Costing versus Marginal/Differential Costing
## The Cost Per Unit Fallacy in Production Decisions

### Definition

The Cost Per Unit Fallacy is the reasoning error of treating a fully-allocated, average unit cost — a figure derived from spreading fixed and shared costs across an assumed production volume — as if it were a fixed, objective, per-unit economic truth that remains constant regardless of the decision being made. In reality, unit cost under absorption costing is a mathematical artifact of the allocation base and volume assumption used to compute it, not a stable measure of what an additional or one-fewer unit actually costs the organization.

### Why the Fallacy Occurs

Unit cost figures are typically built as:

$$\text{Unit Cost} = \text{Direct Materials} + \text{Direct Labor} + \text{Variable Overhead} + \frac{\text{Fixed Overhead}}{\text{Budgeted Volume}}$$

The last term — allocated fixed overhead — is only valid at the specific budgeted volume used to calculate it. Managers routinely apply this single number across a wide range of decisions (make-or-buy, product mix, pricing, discontinuation, overtime approval) where the underlying volume, mix, or capacity utilization differs from the original budgeting assumption. Because the allocation is presented as a per-unit dollar figure, it *looks* like a variable cost that scales linearly — when in fact a large portion of it is fixed and will not disappear if that one unit is not produced, nor will it stay the same if volume shifts substantially.

### Illustrative Example

A factory has:

- Fixed manufacturing overhead: $300,000/year
- Budgeted volume: 30,000 units
- Variable cost per unit: $40

$$\text{Fixed OH per unit} = \frac{\$300{,}000}{30{,}000} = \$10$$



$$\text{Fully Absorbed Unit Cost} = \$40 + \$10 = \$50$$

**Fallacious reasoning:** "Each unit costs $50 to make, so if a customer offers $45/unit for a special order of 2,000 units, we should reject it — we'd lose $5 per unit."

**Correct reasoning:** If the 2,000 units use existing idle capacity (no new fixed costs triggered, no constraint resource exceeded), the true incremental cost per unit is just the $40 variable cost. Accepting the order yields:

$$T = \$45 - \$40 = \$5 \text{ per unit} \times 2{,}000 = \$10{,}000 \text{ additional Throughput}$$

The $10 of fixed overhead was never truly $10 per unit — it is $300,000 regardless of whether this order is accepted, so it is irrelevant to the accept/reject decision. Rejecting the order actually forfeits $10,000 in Throughput that would have flowed straight to profit, because none of the underlying fixed costs actually decrease when volume drops.

### Where the Fallacy Commonly Leads Decisions Astray

**1. Special order / discount pricing decisions.** Rejecting profitable-at-the-margin orders because the offered price is below "full cost," even though the order would use otherwise idle capacity and only variable/incremental costs are truly relevant.

**2. Make-or-buy decisions.** Comparing a supplier's quote to the fully-absorbed internal unit cost (which includes fixed overhead that persists whether or not the part is outsourced) rather than to the internal variable/avoidable cost — leading to outsourcing decisions that shrink internal Throughput without actually reducing Operating Expense.

**3. Product discontinuation decisions.** Dropping a product line because its "fully costed" margin looks thin or negative, when the product may still be contributing positive Throughput that covers a portion of common fixed overhead; discontinuing it can leave that fixed overhead unabsorbed and reduce total company profit.

**4. Product-mix decisions under a constraint.** Prioritizing products with the best cost-per-unit margin instead of the best Throughput per unit of the binding constraint resource ($T/CU$), a distinction the Theory of Constraints treats as the single most consequential error in production planning.

**5. Capacity investment and overtime decisions.** Approving or denying overtime, extra shifts, or automation based on whether the resulting output "costs less per unit," when the real question is whether the added output increases Throughput through the actual system constraint.

### Diagram — How Volume Assumptions Distort "Unit Cost"

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="Helvetica, Arial, sans-serif">
<title>Fully Absorbed Unit Cost Changes with Volume Assumption (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="25" font-size="15" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Same Fixed Overhead, Different "Unit Cost" (svg_diagram)</text>
<line x1="90" y1="270" x2="580" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="90" y1="270" x2="90" y2="60" stroke="#333" stroke-width="1.5" />
<text x="335" y="300" font-size="12" text-anchor="middle" fill="#333">Assumed Production Volume</text>
<text x="35" y="165" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 35 165)">Reported Unit Cost ($)</text>

<rect x="130" y="90" width="60" height="180" fill="#aa3333" />
<text x="160" y="285" font-size="11" text-anchor="middle" fill="#333">15,000 u</text>
<text x="160" y="80" font-size="11" text-anchor="middle" fill="#333">$60</text>
<rect x="250" y="150" width="60" height="120" fill="#cc6666" />
<text x="280" y="285" font-size="11" text-anchor="middle" fill="#333">30,000 u</text>
<text x="280" y="140" font-size="11" text-anchor="middle" fill="#333">$50</text>
<rect x="370" y="190" width="60" height="80" fill="#dd9999" />
<text x="400" y="285" font-size="11" text-anchor="middle" fill="#333">60,000 u</text>
<text x="400" y="180" font-size="11" text-anchor="middle" fill="#333">$45</text>
<rect x="490" y="220" width="60" height="50" fill="#eecccc" />
<text x="520" y="285" font-size="11" text-anchor="middle" fill="#333">120,000 u</text>
<text x="520" y="210" font-size="11" text-anchor="middle" fill="#333">$42.50</text>

<text x="335" y="45" font-size="10" text-anchor="middle" fill="#666">Same $300,000 fixed overhead pool in every bar — only the volume assumption changes</text>

</svg>

### The Throughput Accounting Correction

Throughput Accounting replaces the unit-cost question with three decision-relevant figures that do not depend on an arbitrary volume assumption:

$$T = \text{Sales Price} - \text{Totally Variable Cost (TVC)}$$



$$NP = T - OE$$



$$ROI = \frac{NP}{I}$$

Where $T$ is Throughput, $OE$ is total Operating Expense (treated as a lump sum, not allocated per unit), $NP$ is Net Profit, $I$ is Investment/Inventory, and $TVC$ includes only costs that genuinely vary with each additional unit (typically raw materials and any truly per-unit variable cost — direct labor is often treated as fixed in modern TOC practice since it is rarely truly variable in the short run). [Inference: whether direct labor should be treated as fully variable or fixed depends on the specific labor contract and workforce flexibility of the organization in question.]

Because $OE$ is never divided by volume, product-mix and order-acceptance decisions are evaluated on whether they increase $T$ relative to the constraint they consume — not on whether they look profitable under an allocation that will change the moment volume assumptions change.

### Decision Framework Comparison

| Decision Type | Absorption-Cost-Based (Fallacious) Test | Throughput-Based (Corrected) Test |
| --- | --- | --- |
| Special order | Price ≥ Full absorbed unit cost? | Price ≥ Totally Variable Cost, and does it fit within available (non-constraint) capacity? |
| Make-or-buy | Supplier price vs. fully absorbed internal cost | Supplier price vs. internal TVC, adjusted for constraint impact |
| Drop a product | Is fully-allocated margin negative? | Is Throughput ($T$) positive, and how does dropping it affect OE and constraint capacity? |
| Product mix | Highest gross margin % or lowest unit cost | Highest $T$ per unit of constraint time ($T/CU$) |

### Common Pitfalls

- Believing that if "unit cost" is $50, producing one fewer unit saves $50 in cash outflow; in reality it typically saves only the truly variable portion, since fixed overhead persists.
- Comparing unit costs calculated at different assumed volumes (e.g., this year's budget vs. last year's actual) as if they were directly comparable like-for-like figures.
- Ranking products by gross margin percentage under absorption costing without checking consumption of the system's binding constraint, which can lead to a product mix that maximizes reported margin while minimizing actual system Throughput.
- Assuming allocated fixed overhead is "avoidable" in the short term when evaluating discontinuation or outsourcing, when much of it (rent, salaried supervision, depreciation) continues regardless of the decision. [Inference: the exact avoidability of any specific overhead line item requires a case-by-case review of the underlying cost structure and contractual obligations.]

### Related Topics

- Full absorption costing and overhead allocation
- Throughput ($T$), Investment/Inventory ($I$), and Operating Expense ($OE$) definitions
- Throughput per constraint unit ($T/CU$) and optimal product mix under a bottleneck
- Relevant costing and incremental (differential) analysis
- The Theory of Constraints Five Focusing Steps
- Make-or-buy decision analysis under capacity constraints
- Contribution margin analysis versus Throughput analysis
## Target Costing and Value Engineering


### Prerequisites

Each prerequisite below is needed for the sections that follow. If one is unfamiliar, learn it first, because the later material builds directly on it.

| Prerequisite | Why it is needed first |
| --- | --- |
| **Cost structure (direct material, direct labor, overhead, margin)** | Target costing decomposes a selling price into these elements, and value engineering attacks them one by one. |
| **Margin vs markup** | Target costing is *margin-based* (profit as a share of price), while traditional cost-plus pricing is *markup-based* (profit as a share of cost). |
| **Bill of materials (BOM) and product architecture** | Cost targets are allocated to components and subassemblies, so you must know how the product is built. |
| **Time value of money, payback and net present value (NPV)** | Value engineering ideas usually cost money up front and save money later, so they must be evaluated over time. |
| **Tiered supply chain structure** | A product-level cost target becomes a purchase-price target for Tier-1 suppliers, which in turn becomes a target for Tier-2, and so on. |
| **Supplier payment terms and working capital** | Cost-down pressure and payment terms combine to determine whether a supplier stays solvent. |
| **Basic probability (expected value)** | Not every engineering idea succeeds, so savings must be risk-adjusted. |

**Quick refreshers:**

- **Selling price:** what the customer or next buyer in the chain pays per unit.
- **Margin:** profit as a share of price. **Markup:** profit as a share of cost.
- **Function:** what a product or part *does*, expressed as a verb and a noun (for example, "transmit torque").
- **Non-recurring engineering (NRE) and tooling:** one-time costs (design work, molds, dies, fixtures) incurred before volume production.
- **Open-book costing:** an arrangement in which a supplier shares structured cost information with a buyer so price and cost can be examined together.
- **Reverse factoring:** a financing technique in which a funder pays a supplier's buyer-approved invoice early, at a rate anchored to the buyer's credit.

$$\text{Markup} = \frac{\text{Price} - \text{Cost}}{\text{Cost}}, \qquad \text{Margin} = \frac{\text{Price} - \text{Cost}}{\text{Price}}$$



---

### The Core Problem: A Concrete Story

**Example**

A manufacturer is designing a professional-grade cordless drill. Market research shows that distributors will pay about **500** per unit, and above that, volume collapses to competitors. The company requires a **20% margin**.

1. The first design is costed at **450** per unit.
2. Under traditional cost-plus thinking, the company adds a 25% markup (which is a 20% margin on the resulting price): $450 \times 1.25 = 562.50$.
3. That price is 12.5% above what the market will pay. Cost-plus pricing starts from the company's cost and implicitly assumes the customer will accept the result.

Target costing reverses the logic:

1. Start from what the market will pay: **500**.
2. Subtract the required profit (20% of 500 = 100).
3. The result, **400**, is the most the product may cost. The design team must find 50 per unit of cost reduction (about 11.1% of the current estimate), or the product should not launch as designed.

Roughly 60 to 80% of that cost is purchased material and components. The cost reduction therefore cannot be achieved by the manufacturer alone. It must be shared with Tier-1 suppliers and often their own suppliers, and it must be achieved without destroying the financial health of those suppliers.

**Key Points**

- **Target costing** is a market-driven discipline: price minus required profit equals allowable cost.
- **Value engineering (VE)** is the structured method for closing the gap between current cost and allowable cost by improving the ratio of function to cost, not by simply cutting cost.
- Both are most powerful during **design**, when most cost is still changeable. [Unverified] Commonly cited industry rules of thumb say that a large majority (often quoted as 70 to 80%) of a product's lifecycle cost is committed during design, but the exact share varies by product and is not independently verified here.
- In supply chain terms, a product-level cost target cascades into supplier price targets, which links this topic directly to supplier margins, tooling finance and liquidity.

---

### Part 1: Target Costing

#### Definition

**Target costing** is a structured process for determining the cost at which a proposed product, with specified functionality and quality, must be produced to earn the required profit at the price the market will bear. It is commonly traced to Japanese manufacturers, notably Toyota, and is widely used in automotive, electronics and machinery industries.

#### Price-Led vs Cost-Plus Logic

| Dimension | Cost-plus pricing | Target costing |
| --- | --- | --- |
| Starting point | Estimated cost | Market price |
| Formula | $P = C \times (1 + k)$ | $TC = P - \pi$ |
| Direction of causality | Cost determines price | Price determines allowable cost |
| Profit | Result of the markup | A required input |
| When applied | After design | Before and during design |
| Who is involved | Mostly finance and sales | Cross-functional: marketing, engineering, procurement, finance, suppliers |
| Response to a gap | Raise the price | Redesign, re-source, or cancel |

#### Core Formulas

Let $P_{market}$ be the target selling price, $m$ the required margin on price and $\pi_{target}$ the target profit per unit.

$$\pi_{target} = m \times P_{market}$$



$$TC_{allowable} = P_{market} - \pi_{target} = P_{market}(1 - m)$$

The cost gap between the current design estimate $C_{est}$ and the allowable cost:

$$G = C_{est} - TC_{allowable}$$

Gap as a share of the current estimate:

$$g = \frac{G}{C_{est}}$$

Gap closure after improvement actions, where $G_0$ is the initial gap and $G_1$ the remaining gap:

$$\text{Closure} = \frac{G_0 - G_1}{G_0}$$

#### Allowable Cost vs Target Cost

| Term | Meaning |
| --- | --- |
| **Allowable cost** | The market-derived figure: price minus required profit. It may be unreachable with current technology. |
| **Drifting cost** | The cost the current design would deliver without intervention (the current estimate). |
| **Target cost** | The figure management actually commits to, usually between the allowable cost and the drifting cost, with a stretch goal toward allowable cost. |

**Example**

With price 500, allowable cost 400 and a drifting cost of 450, management may set a target cost of 410 for design release and a stretch objective of 400 by the end of the first production year.

#### Worked Example 1: Target Cost and Gap

**Example**

- Target selling price $P_{market} = 500$
- Required margin $m = 20\%$
- Current design estimate $C_{est} = 450$

$$\pi_{target} = 0.20 \times 500 = 100$$



$$TC_{allowable} = 500 - 100 = 400$$



$$G = 450 - 400 = 50, \qquad g = \frac{50}{450} \approx 11.1\%$$

Compare with cost-plus pricing at a 25% markup:

$$P_{cost-plus} = 450 \times 1.25 = 562.50, \qquad \frac{562.50}{500} - 1 = 12.5\%\ \text{above market}$$

**Output:** The product cannot meet its profit requirement at market price without 50 per unit of cost reduction. Figures are illustrative.

(svg_diagram) rendering of the cost gap follows:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="100%" role="img" aria-label="Target Cost Gap Bridge (svg_diagram)">
<title>Target Cost Gap Bridge (svg_diagram)</title>
<rect x="0" y="0" width="760" height="350" fill="#FFFFFF" stroke="#CCCCCC" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Target Cost Gap Bridge (svg_diagram)</text>
<line x1="20" y1="300" x2="740" y2="300" stroke="#333333" stroke-width="2" />
<line x1="20" y1="100" x2="740" y2="100" stroke="#B8860B" stroke-width="1" stroke-dasharray="6,4" />
<rect x="30" y="50" width="80" height="250" fill="#E8F0FE" stroke="#3B5BA9" stroke-width="2" />
<text x="70" y="44" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">500</text>
<text x="70" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Target price</text>
<rect x="150" y="250" width="80" height="50" fill="#E3F6E8" stroke="#2E7D4F" stroke-width="2" />
<text x="190" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">100</text>
<text x="190" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Target profit</text>
<text x="190" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(20% of price)</text>
<rect x="270" y="100" width="80" height="200" fill="#FFF4D6" stroke="#B8860B" stroke-width="2" />
<text x="310" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">400</text>
<text x="310" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Allowable cost</text>
<rect x="390" y="75" width="80" height="225" fill="#FDE8E8" stroke="#B22222" stroke-width="2" />
<text x="430" y="69" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">450</text>
<text x="430" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Estimated cost</text>
<rect x="510" y="275" width="80" height="25" fill="#FDE8E8" stroke="#B22222" stroke-width="2" />
<text x="550" y="269" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">50</text>
<text x="550" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cost gap</text>
<rect x="630" y="98.5" width="80" height="201.5" fill="#E3F6E8" stroke="#2E7D4F" stroke-width="2" />
<text x="670" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">403</text>
<text x="670" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cost after VE</text>
<text x="745" y="96" text-anchor="end" font-family="Arial, sans-serif" font-size="10" fill="#111111">dashed line = allowable cost</text>
</svg>

#### Target Costing Process

```mermaid
flowchart TD
    A[Market research and positioning] --> B[Target selling price]
    B --> C[Subtract target profit]
    C --> D[Allowable cost]
    D --> E[Estimate current design cost]
    E --> F{Estimated cost above allowable}
    F -- No --> G[Release target and proceed to detailed design]
    F -- Yes --> H[Function analysis and cost allocation]
    H --> I[Value engineering and supplier collaboration]
    I --> J[Re-estimate cost]
    J --> F
    G --> K[Production release]
    K --> L[Kaizen costing against annual cost-down targets]
```

---

### Setting the Target Price and Target Profit

#### Target Price

| Method | Description | Trade-off |
| --- | --- | --- |
| **Competitive benchmarking** | Price relative to comparable competitor products, adjusted for feature differences | Fast; relies on good competitor data |
| **Customer value assessment** | Estimate what customers will pay for each feature (surveys, conjoint analysis) | Reflects willingness to pay; needs research effort |
| **Channel back-calculation** | Start from the retail price and subtract distributor and retailer margins and taxes | Reveals the true price the manufacturer receives |
| **Volume-price curves** | Estimate demand at several prices and choose the best profit point | Needs credible demand estimates |

Channel back-calculation example: retail price 750, retailer margin 30% of retail price, distributor margin 15% of its selling price.

$$\text{Retailer buys at } 750 \times (1 - 0.30) = 525$$



$$\text{Distributor buys at } 525 \times (1 - 0.15) = 446.25$$

**Output:** The manufacturer receives 446.25, not 750. Target costing must start from the price the manufacturer actually realizes.

#### Target Profit

Margin targets can be set as a fixed percentage or derived from a required return on invested capital $K$ over annual volume $Q$:

$$\pi_{target} = \frac{r_{req} \times K}{Q}$$

**Example**

Invested capital $K = 25{,}000{,}000$, required return $r_{req} = 16\%$, annual volume $Q = 40{,}000$:

$$\pi_{target} = \frac{0.16 \times 25{,}000{,}000}{40{,}000} = \frac{4{,}000{,}000}{40{,}000} = 100$$

**Output:** A profit of 100 per unit, which is the 20% margin on a price of 500 used in the running example. The required return and capital figures are illustrative assumptions.

---

### Cost Estimation and Cost Tables

A cost target is only useful if the current cost can be estimated reliably before the product exists.

| Method | How it works | Typical use |
| --- | --- | --- |
| **Analogous estimating** | Scale from a similar past product | Concept stage |
| **Parametric estimating** | Cost = f(weight, size, material, process, volume) using fitted relationships | Early design |
| **Bottom-up (BOM roll-up)** | Sum of part costs, assembly labor and overhead | Detailed design |
| **Should-cost modeling** | Estimate what an efficient supplier would charge from process, material and labor assumptions | Supplier negotiation, validating quotes |
| **Cost tables** | Maintained databases of cost by material, process, size and volume, used by designers to compare options | Design-stage trade-offs |
| **Supplier quotes** | Request for quotation with cost breakdown | Late design, sourcing |

[Inference] Estimates early in design carry wide uncertainty, so many teams track the estimate as a range and refine it as the BOM matures. Practices vary by company and industry.

#### Learning Curve Effect

Unit cost typically falls as cumulative volume grows. With a learning rate $LR$ (for example 90%, meaning cost falls 10% each time cumulative volume doubles), the cost of the $n$-th unit is

$$C_n = C_1 \times n^{b}, \qquad b = \log_2(LR)$$

**Example**

A 90% learning curve with first-unit cost $C_1 = 100$:

| Cumulative unit | Cost |
| --- | --- |
| 1 | 100.0 |
| 2 | 90.0 |
| 4 | 81.0 |
| 8 | 72.9 |

```python
import math

def learning_cost(c1, n, rate):
    b = math.log(rate, 2)
    return c1 * n ** b

for n in (1, 2, 4, 8):
    print(n, round(learning_cost(100, n, 0.90), 2))
```

**Output**



```
1 100.0
2 90.0
4 81.0
8 72.9
```

The learning rate depends on the process and is an assumption that should be validated against actual data. Behavior varies by industry and product.

---

### Functional Analysis and Cost Allocation

A total cost target must be broken down so that engineers know where to find savings. A common approach allocates the allowable cost across **functions** in proportion to their importance to the customer.

#### Function Importance

| Method | Description |
| --- | --- |
| **Pairwise comparison** | Compare each function against every other and count which wins |
| **Weighted scoring** | Team scores functions by importance, normalized to 100% |
| **Customer survey or conjoint analysis** | Derive importance from customer choices |
| **Competitor teardown** | Compare cost per function with competitor products |

#### Value Index

$$VI_j = \frac{\text{Importance share}_j}{\text{Cost share}_j}$$

- $VI_j < 1$: the function consumes more cost than its importance justifies (a candidate for savings).
- $VI_j > 1$: the function receives less cost than its importance suggests (possible under-investment, risk to quality or reliability).
- $VI_j \approx 1$: balanced.

Target cost allocation, where $w_j$ is the importance share of function $j$:

$$TC_j = TC_{allowable} \times w_j$$

#### Worked Example 2: Function Cost Allocation

**Example**

| Function | Importance | Current cost | Cost share | Value index | Target cost | Change |
| --- | --- | --- | --- | --- | --- | --- |
| Provide rotation (motion) | 40% | 190 | 42.2% | 0.947 | 160 | −30 |
| Protect internals (housing) | 20% | 110 | 24.4% | 0.818 | 80 | −30 |
| Control speed and torque | 25% | 90 | 20.0% | 1.250 | 100 | +10 |
| Appeal to user (ergonomics, finish) | 15% | 60 | 13.3% | 1.125 | 60 | 0 |
| **Total** | 100% | **450** | 100% |  | **400** | **−50** |

```python
def allowable_cost(price, margin):
    return price * (1 - margin)

functions = {  # name: (importance_pct, current_cost)
    "Motion":     (40, 190),
    "Housing":    (20, 110),
    "Control":    (25, 90),
    "Aesthetics": (15, 60),
}

price, margin = 500, 0.20
allowable = allowable_cost(price, margin)
current = sum(c for _, c in functions.values())
print(f"allowable={allowable:.0f} current={current} gap={current - allowable:.0f}")

for name, (imp, cost) in functions.items():
    cost_share = cost / current
    value_index = (imp / 100) / cost_share
    target = allowable * imp / 100
    print(f"{name:<11} VI={value_index:.3f} target={target:.0f} change={target - cost:+.0f}")
```

**Output**



```
allowable=400 current=450 gap=50
Motion      VI=0.947 target=160 change=-30
Housing     VI=0.818 target=80 change=-30
Control     VI=1.250 target=100 change=+10
Aesthetics  VI=1.125 target=60 change=+0
```

**Interpretation:** Motion and housing carry the savings burden. Control is under-funded relative to its importance, so the allocation allows a cost *increase* of 10 there. Many teams instead hold control flat and look for extra savings elsewhere, especially if reliability is at stake. The importance weights are judgmental, so the allocation is a starting point for discussion and not a verdict.

---

### Part 2: Value Engineering

#### Definition

**Value engineering (VE)** is a systematic, multidisciplinary method for improving the **value** of a product or process by analyzing its functions and finding lower-cost ways to deliver them reliably. It is applied during design. The same method applied to an existing product is usually called **value analysis (VA)**. The method is generally attributed to Lawrence Miles, who developed it at General Electric in the 1940s.

$$V = \frac{F}{C}$$

where $F$ is the function (performance, quality, reliability as the customer values them) and $C$ is the cost to deliver it.

**Key Points**

- VE is **not** simple cost cutting. Cutting cost while reducing needed function lowers value.
- VE asks **"What is this for, and what is the cheapest reliable way to do it?"** instead of **"How can we make this part cheaper?"**
- A good VE outcome keeps or improves function while lowering cost, or removes function nobody values.

#### Five Ways to Raise Value

| Strategy | Function | Cost | Example |
| --- | --- | --- | --- |
| 1 | Same | Lower | Die-cast housing replaces a machined one |
| 2 | Higher | Same | Better grip geometry at the same material cost |
| 3 | Higher | Lower | Part-count reduction that also improves reliability |
| 4 | Much higher | Slightly higher | Sealed switch that cuts warranty claims |
| 5 | Slightly lower (excess function) | Much lower | Relax cosmetic finish on hidden surfaces |

#### The VE Job Plan

```mermaid
flowchart LR
    A[Information phase] --> B[Function analysis]
    B --> C[Creative phase]
    C --> D[Evaluation phase]
    D --> E[Development phase]
    E --> F[Presentation and approval]
    F --> G[Implementation and tracking]
```

| Phase | Activity | Output |
| --- | --- | --- |
| **Information** | Collect cost, design, volume, customer and supplier data | Baseline cost model and constraints |
| **Function analysis** | Define functions in verb-noun form, classify as basic or secondary, link cost to functions | Function-cost matrix, value indices |
| **Creative** | Generate alternatives without judging them (brainstorming, analogies, supplier input) | Long list of ideas |
| **Evaluation** | Screen ideas on feasibility, risk, cost and schedule impact | Shortlist |
| **Development** | Prototype, test, estimate cost and savings in detail, validate with suppliers | Proposals with business cases |
| **Presentation** | Present recommendations to decision-makers | Approved and rejected proposals |
| **Implementation** | Change drawings, qualify parts, update contracts, track realized savings | Realized savings report |

Phase names vary slightly between published standards, but the sequence is broadly consistent.

#### Function Analysis in Practice

Functions are written as a verb and a noun to avoid jumping to solutions.

| Component | Poor description | Function (verb-noun) | Basic or secondary |
| --- | --- | --- | --- |
| Housing | "Plastic shell" | Protect internals | Basic |
| Gearbox | "Three-stage planetary gear" | Transmit torque | Basic |
| Rubber overmold | "Soft grip" | Reduce vibration, improve grip | Secondary |
| Decorative trim | "Chrome ring" | Convey quality | Secondary |

A **FAST (Function Analysis System Technique) diagram** arranges functions in a how-why logic: moving left to right answers "how?" and right to left answers "why?". It exposes functions that do not support a basic function, which are candidates for elimination.

#### VE Technique Catalogue

| Technique | Description | Typical saving source |
| --- | --- | --- |
| **Material substitution** | Replace a material with a cheaper one meeting the same requirements | Material cost |
| **Process change** | Casting or molding instead of machining; stamping instead of welding | Conversion cost |
| **Part consolidation** | Combine several parts into one | Assembly time, inventory, tooling |
| **Standardization** | Use common fasteners, connectors and components across products | Volume leverage, inventory |
| **Tolerance and specification review** | Relax tolerances and finishes that exceed functional need | Scrap, machining time |
| **Design for manufacture and assembly (DFMA)** | Simplify parts and assembly operations | Labor, quality cost |
| **Make-or-buy review** | Move work to the most efficient producer | Total landed cost |
| **Supplier early involvement** | Use the supplier's process knowledge during design | Design-to-process fit |
| **Packaging and logistics redesign** | Reduce size, weight, handling | Freight and storage |
| **Software and electronics integration** | Replace hardware with software functions | Bill of materials |

#### DFMA Design Efficiency

A widely used assembly-efficiency index compares the theoretical minimum part count $N_{min}$ with the actual assembly time $t_{ma}$ in seconds, using an ideal time of 3 seconds per part:

$$E_{ma} = \frac{3 \times N_{min}}{t_{ma}}$$

**Example**

A motion subassembly has a theoretical minimum of 9 parts. The initial design has 14 parts and takes 140 seconds to assemble. After part consolidation it uses 9 parts and takes 90 seconds.

$$E_{before} = \frac{3 \times 9}{140} \approx 0.193 \; (19.3\%), \qquad E_{after} = \frac{3 \times 9}{90} = 0.30 \; (30\%)$$

**Output:** Assembly efficiency rises from about 19% to 30%, and the saving shows up as lower labor, fewer purchased parts and less inventory. Time estimates are illustrative.

---

### Evaluating VE Proposals

#### Metrics

Annual saving from a per-unit saving $s$ at annual volume $Q$:

$$S = s \times Q$$

Payback, where $I$ is the one-time cost (design, tooling, testing, qualification):

$$\text{Payback (years)} = \frac{I}{S}$$

Break-even volume:

$$Q^{*} = \frac{I}{s}$$

NPV over $n$ years at discount rate $r$, assuming savings arrive at the end of each year and $I$ is spent at time zero:

$$NPV = -I + \sum_{t=1}^{n} \frac{S}{(1+r)^t}$$

Risk-adjusted expected saving, where $p_i$ is the probability that idea $i$ succeeds:

$$E[s] = \sum_i p_i \, s_i$$

#### Hard Savings, Soft Savings and Cost Avoidance

| Category | Definition | Treatment |
| --- | --- | --- |
| **Hard savings** | Reduction in actual price or cost versus a baseline, visible in purchase prices or standard costs | Count in the target gap |
| **Soft savings** | Efficiency gains that do not change a ledger line directly (for example, engineering hours freed) | Report separately |
| **Cost avoidance** | Increase that would have occurred without the action | Report separately; easily overstated |

[Inference] Mixing these categories is a common reason that reported VE savings fail to show up in the profit and loss statement. The extent varies by organization.

#### Worked Example 3: Four VE Ideas

**Example**

Annual volume 40,000 units, a four-year product life, discount rate 10%.

| Idea | Unit saving | One-time cost | Annual saving | Payback (months) |
| --- | --- | --- | --- | --- |
| 1. Die-cast housing | 18 | 300,000 | 720,000 | 5.0 |
| 2. Fastener standardization | 4 | 20,000 | 160,000 | 1.5 |
| 3. Motion part-count reduction | 17 | 180,000 | 680,000 | 3.2 |
| 4. Shaft material grade change | 8 | 50,000 | 320,000 | 1.9 |
| **Total** | **47** | **550,000** | **1,880,000** |  |

```python
def npv_savings(annual_saving, one_time, years, rate):
    pv = sum(annual_saving / (1 + rate) ** t for t in range(1, years + 1))
    return pv - one_time

ideas = [  # name, unit_saving, one_time_cost
    ("Die-cast housing",           18, 300_000),
    ("Fastener standardization",    4,  20_000),
    ("Motion part-count reduction", 17, 180_000),
    ("Shaft material grade change", 8,  50_000),
]
volume, years, rate = 40_000, 4, 0.10
total_unit = 0
for name, s, one in ideas:
    annual = s * volume
    payback_m = one / annual * 12
    npv = npv_savings(annual, one, years, rate)
    total_unit += s
    print(f"{name:<28} annual={annual:>9,} payback={payback_m:4.1f} mo  NPV={npv:>10,.0f}")
print("unit saving", total_unit, "new cost", 450 - total_unit)
```

**Output**



```
Die-cast housing             annual=  720,000 payback= 5.0 mo  NPV= 1,982,303
Fastener standardization     annual=  160,000 payback= 1.5 mo  NPV=   487,178
Motion part-count reduction  annual=  680,000 payback= 3.2 mo  NPV= 1,975,509
Shaft material grade change  annual=  320,000 payback= 1.9 mo  NPV=   964,357
unit saving 47 new cost 403
```

**Result against the target:**

$$C_{after} = 450 - 47 = 403, \qquad G_1 = 403 - 400 = 3, \qquad \text{Closure} = \frac{50 - 3}{50} = 94\%$$



$$\text{Profit} = 500 - 403 = 97, \qquad \text{Margin} = \frac{97}{500} = 19.4\%$$

Break-even volume for the die-cast housing idea:

$$Q^{*} = \frac{300{,}000}{18} \approx 16{,}667 \text{ units}$$

If the product sells below about 16,700 units over its life, the die-cast idea does not recover its tooling.

#### Risk-Adjusted View

Engineering ideas may fail validation, so a team should not plan on full savings from every idea.

| Idea | Unit saving | Assumed probability | Expected saving |
| --- | --- | --- | --- |
| 1. Die-cast housing | 18 | 90% | 16.2 |
| 2. Fastener standardization | 4 | 100% | 4.0 |
| 3. Motion part-count reduction | 17 | 80% | 13.6 |
| 4. Shaft material grade change | 8 | 70% | 5.6 |
| **Total** | 47 |  | **39.4** |

$$E[C_{after}] = 450 - 39.4 = 410.6, \qquad E[G_1] = 410.6 - 400 = 10.6$$

**Output:** On a risk-adjusted basis, about 10.6 of the gap remains open. This is why many teams generate an idea pipeline larger than the nominal gap. Probabilities are illustrative assumptions and should be calibrated against the organization's own history of validated ideas.

---

### Extending Target Costing Through the Supply Chain

#### Why Suppliers Are Central

Purchased content is often the largest part of a product's cost. A product cost target is therefore only credible if suppliers accept derived targets and take part in the redesign.

| Mechanism | Description |
| --- | --- |
| **Cost target cascade** | The product-level allowable cost is allocated to components, and each component's target becomes the Tier-1 supplier's target price. The Tier-1 supplier derives its allowable cost and passes a target to Tier-2. |
| **Early supplier involvement (ESI)** | Selected suppliers join design before specifications freeze, so process knowledge shapes the design. |
| **Supplier-initiated VE** | Suppliers propose changes and share the savings under a gain-share clause. |
| **Open-book costing** | Suppliers share cost breakdowns so targets reflect real cost structures and joint savings can be identified. |
| **Cost tables and should-cost models** | The buyer uses shared models to discuss realistic prices. |
| **Annual cost-down roadmaps** | Long-term agreements set price-reduction paths tied to supplier cost-reduction plans. |

#### Cost Target Cascade

If the buyer's target purchase price for an assembly is $P$, a supplier with margin $m$ has allowable cost

$$TC_{supplier} = P(1 - m)$$

and if a share $b$ of that cost is bought from the next tier, that tier's target price is

$$P_{next} = TC_{supplier} \times b$$

**Example**

The housing assembly has an OEM target purchase price of 80. The Tier-1 supplier needs a 12% margin and buys 45% of its cost from a Tier-2 supplier, which needs a 10% margin.

```python
def cascade(oem_target_price, tiers):
    """tiers: list of (name, margin, purchased_share_of_cost)"""
    price = oem_target_price
    for name, margin, bought in tiers:
        allowable = price * (1 - margin)
        print(f"{name}: target price {price:.2f}, allowable cost {allowable:.2f}")
        price = allowable * bought   # target price handed to next tier

cascade(80, [("Tier-1", 0.12, 0.45), ("Tier-2", 0.10, 0.50)])
```

**Output**



```
Tier-1: target price 80.00, allowable cost 70.40
Tier-2: target price 31.68, allowable cost 28.51
```

#### Sequence View

```mermaid
sequenceDiagram
    autonumber
    participant O as OEM
    participant T1 as Tier-1 Supplier
    participant T2 as Tier-2 Supplier
    O->>T1: Share function specification and target purchase price
    T1->>T2: Derive and share component target price
    T1->>O: Provide open-book cost breakdown
    T2->>T1: Provide cost breakdown and design constraints
    O->>T1: Joint VE workshop with function-cost analysis
    T1->>T2: Include sub-tier in redesign discussion
    Note over O,T2: Agree target prices, tooling terms and gain-share rules
    O->>T1: Release design and purchase order
    T1->>T2: Flow down component order and cost-down roadmap
    O->>T1: Periodic cost-down and VE tracking review
```

#### Margin Squeeze Mathematics

A uniform price reduction hits a supplier's margin much harder than it appears.

**Example**

The Tier-2 supplier sells at 31.68 with allowable cost 28.512, so its margin is 10%. The OEM cuts its target price by 5%, and the Tier-1 supplier passes the cut down proportionally.

$$P_{new} = 31.68 \times 0.95 = 30.096$$

If the Tier-2 supplier's cost does not change:

$$\text{Profit} = 30.096 - 28.512 = 1.584, \qquad \text{Margin} = \frac{1.584}{30.096} \approx 5.26\%$$

**Output:** A 5% price cut roughly halves the Tier-2 supplier's margin. To restore a 10% margin, it must cut cost by 5% (to 27.0864). The Tier-2 supplier typically has the weakest balance sheet in the chain. [Inference] Cascaded targets that ignore this effect tend to produce supplier distress, quality shortcuts or exits, though the outcome depends on each supplier's cost flexibility and contract protections.

#### Gain-Share on Supplier-Initiated VE

A **value engineering change proposal (VECP)** is a supplier's proposal to change a specification or process to cut cost. A common approach shares the net savings after the supplier's implementation cost.

$$\text{Net} = S_{gross} - I_{impl}, \qquad \text{Buyer share} = (1 - s_{sup}) \times \text{Net}, \qquad \text{Supplier share} = s_{sup} \times \text{Net}$$

where $s_{sup}$ is the supplier's share of net savings.

**Example**

The Tier-2 supplier proposes a change that saves 1.20 per unit on a part sold in volume 200,000 per year. Implementation cost is 60,000, shared 50/50 after the supplier recovers its cost.

$$S_{gross} = 1.20 \times 200{,}000 = 240{,}000, \qquad \text{Net} = 240{,}000 - 60{,}000 = 180{,}000$$



$$\text{Buyer} = 0.5 \times 180{,}000 = 90{,}000, \qquad \text{Supplier net gain} = 0.5 \times 180{,}000 = 90{,}000$$

**Output:** Both sides gain 90,000 in the first year. Gain-share keeps suppliers motivated to propose ideas that would otherwise reduce their own price. Sharing ratios and treatment of later years vary by contract and, for public-sector contracts, by regulation, so verify the applicable rules.

---

### Financial Architecture Linkages

| Linkage | Explanation |
| --- | --- |
| **Tooling finance** | VE ideas often need tooling that someone must fund. Options include supplier-funded tooling amortized into the piece price, buyer-paid tooling, progress payments, or leasing. Each changes who bears financing cost and tooling-loss risk. |
| **Supplier liquidity** | Price-down targets reduce supplier cash margin. If payment terms also lengthen, the supplier faces a double squeeze. |
| **Supply chain finance** | Early-payment programs ease timing problems but do not replace margin (see the worked comparison below). |
| **Supplier financial health** | Aggressive cost cascades reduce margins at the weakest tier. Monitoring supplier margin, liquidity and leverage helps detect when targets exceed what the supplier can sustain. |
| **Working capital** | Part consolidation and standardization reduce inventory and SKU counts, which can release working capital for both buyer and supplier. |
| **Volume commitments** | Cost-down roadmaps are more credible when paired with volume commitments that let suppliers justify tooling and capacity investment. |
| **Accounting** | Development and tooling costs may be capitalized or expensed depending on the reporting framework and ownership of the tooling. Revenue recognition for tooling reimbursement depends on contract terms. Confirm with auditors. |
| **Budgeting and forecasting** | Planned VE savings should enter the budget only when risk-adjusted. Unrealized savings otherwise appear as margin shortfalls. |

#### Financing the Tooling

A supplier funds 300,000 of tooling at 9% and recovers it through the piece price over 4 years at 40,000 units per year. The level annual payment is an annuity:

$$A = I \times \frac{r}{1 - (1 + r)^{-n}}$$



$$A = 300{,}000 \times \frac{0.09}{1 - 1.09^{-4}} \approx 300{,}000 \times 0.30867 \approx 92{,}601$$



$$\text{Per unit} = \frac{92{,}601}{40{,}000} \approx 2.315$$

Interest-free amortization would be $\frac{300{,}000}{160{,}000} = 1.875$ per unit.

**Output:** Financing adds about 0.44 per unit (roughly 23% on the tooling charge). If the buyer pays for tooling up front, the supplier avoids this charge, and the buyer should compare its own cost of capital with the supplier's. The 9% rate is illustrative.

#### Why Liquidity Tools Do Not Replace Margin

**Example**

The Tier-2 supplier has annual volume 200,000 units at 31.68, so annual revenue is 6,336,000. Two things happen:

1. A 5% price cut costs it $1.584 \times 200{,}000 = 316{,}800$ per year.
2. It joins an early-payment program that accelerates payment by 60 days, lowering its financing rate from 11% to 6% (basis 360):

$$\text{Saving} = 6{,}336{,}000 \times (0.11 - 0.06) \times \frac{60}{360} = 52{,}800$$

**Output:** The financing saving of 52,800 offsets only about one sixth of the 316,800 price cut. Early payment helps liquidity and financing cost but does not fix a structural margin shortfall. Rates and volumes are illustrative.

---

### Kaizen Costing: After Launch

**Kaizen costing** continues cost reduction during production through annual cost-down targets. Target costing governs design, and kaizen costing governs the product's life after release.

With an annual reduction rate $k$ applied to a starting cost $C_0$:

$$C_t = C_0 (1 - k)^t$$

**Example**

Price starts at 500 and falls 3% per year through market pressure. Cost starts at 403 (after VE) and is reduced by 3% per year.

```python
price, cost = 500.0, 403.0
for year in (1, 2, 3):
    price *= 0.97
    cost *= 0.97
    print(year, round(price, 2), round(cost, 2), round(price - cost, 2),
          f"{(price - cost) / price:.1%}")
```

**Output**



```
1 485.0 390.91 94.09 19.4%
2 470.45 379.18 91.27 19.4%
3 456.34 367.81 88.53 19.4%
```

**Interpretation:** Matching cost reduction to price erosion keeps the margin percentage constant at 19.4%, but absolute profit per unit still falls (97.00 to 88.53). If cost falls more slowly than price, margin erodes. The 3% rates are illustrative. [Unverified] Annual cost-down targets in long-term supply agreements are common in some industries, but typical percentages vary widely and are not independently verified here.

---

### Technical Architecture

#### Components

| Layer | Component | Function |
| --- | --- | --- |
| **Product data** | Product lifecycle management (PLM) system, BOM, specifications | Source of structure, functions and revisions |
| **Market data** | Pricing and competitor database, volume forecasts | Target price and volume inputs |
| **Cost models** | Parametric models, cost tables, should-cost tools, quote repository | Cost estimates and benchmarks |
| **Target management** | Target cost register by product, function, component and supplier | Allocations, gap tracking, status |
| **Idea management** | VE idea register with owner, savings, probability, one-time cost, status | Pipeline and risk-adjusted view |
| **Supplier collaboration** | Portal for quotes, cost breakdowns and VE proposals | Open-book exchange and workflow |
| **Financial models** | NPV, payback, tooling amortization, gain-share calculators | Business cases |
| **Workflow and approval** | Design review gates, change control, sign-off | Governance |
| **Reporting** | Gap closure, savings realization, margin tracking | Management visibility |
| **Audit trail** | Version history of targets, assumptions and approvals | Compliance and dispute resolution |

#### Minimal VE Idea Register Schema

| Field | Purpose |
| --- | --- |
| Idea ID, title, owner | Identification |
| Linked function and component | Traceability to the function-cost matrix |
| Unit saving, annual volume | Savings calculation |
| One-time cost (NRE, tooling, testing) | Investment |
| Probability of success | Risk adjustment |
| Savings category (hard, soft, avoidance) | Correct reporting |
| Status (proposed, evaluated, approved, implemented, realized, rejected) | Pipeline control |
| Quality and compliance impact | Risk screening |
| Supplier involved and gain-share terms | Commercial treatment |
| Realized saving and date | Closing the loop |

---

### Legal, Contractual and Quality Considerations

Enforceability and requirements vary by jurisdiction and contract. This is general information, not legal advice.

| Topic | Consideration |
| --- | --- |
| **Intellectual property** | Contracts should state who owns design improvements and VE ideas, particularly when a supplier proposes a change using its own know-how. |
| **Confidentiality of cost data** | Open-book data is commercially sensitive. Limit scope, restrict internal access and protect it from use against the supplier in unrelated negotiations. |
| **Competition law** | Sharing cost information among competing suppliers, or using common cost tables in ways that coordinate prices, can raise antitrust concerns. Use aggregated data and legal review. |
| **Gain-share terms** | Define baseline cost, treatment of implementation cost, sharing ratio, duration of sharing and treatment of collateral savings. |
| **Change control and re-qualification** | A cost-driven design or material change needs testing and approval. In regulated or safety-critical products it may require re-certification. Industries such as automotive use formal production part approval processes. |
| **Warranty and liability** | Specify who bears warranty and recall costs if a VE change causes failures. |
| **Tooling ownership** | State who owns tooling, where it is located, and the buyer's rights to move it if the supplier fails. |
| **Price-reduction clauses** | Long-term agreements with fixed annual price-downs should address raw material changes, volume shortfalls and scope changes. |
| **Fairness and unfair-terms rules** | Some jurisdictions restrict one-sided price-reduction terms imposed on small suppliers. Check local law. |
| **Public-sector rules** | Public buyers may have specific VE clauses, savings-sharing formulas and audit requirements that differ from commercial practice. |

---

### Risk Analysis

| Risk | Description | Typical mitigation |
| --- | --- | --- |
| **Unrealistic target price** | Market price assumption is wrong, so all downstream targets are wrong | Validate with multiple sources, update at gates |
| **Cost-cutting that destroys function** | Savings reduce quality, reliability or customer-valued features | Function analysis, customer validation, testing |
| **Hidden cost transfer** | Savings in one place raise costs elsewhere (service, warranty, logistics) | Total cost of ownership view, cross-functional review |
| **Supplier margin squeeze** | Cascaded price-downs push suppliers below sustainable margins | Open-book review, gain-share, volume commitments, financial monitoring |
| **Over-optimistic savings** | Planned savings not realized | Risk-adjusted pipeline, realization tracking |
| **Late VE** | Ideas surface after design freeze, when changes are costly | Run VE at concept and early design |
| **Tooling funding gap** | Supplier cannot finance VE tooling | Buyer-funded tooling, progress payments, supply chain finance |
| **Gaming and sandbagging** | Suppliers inflate initial quotes to harvest "savings" later | Should-cost models, benchmarking, open book |
| **Quality and compliance failure after change** | Cost-driven change causes defects or regulatory non-compliance | Change control, re-qualification, staged rollout |
| **Over-reliance on single metric** | Teams chase unit cost and ignore lifecycle cost | Balanced scorecard including quality and delivery |
| **Intellectual property dispute** | Disagreement over ownership of a supplier-originated idea | Contract terms agreed before the work |
| **Disclosure and competition risk** | Cost data shared improperly | Legal review, aggregation, access controls |

---

### Implementation Roadmap

1. **Define scope and governance.** Name owners across marketing, engineering, procurement and finance, and set decision gates.
2. **Establish the price and profit basis.** Agree on how target prices and required margins are determined.
3. **Build cost estimation capability.** Create parametric models, cost tables and a should-cost process.
4. **Set up function analysis.** Train teams to write functions in verb-noun form, weight them and compute value indices.
5. **Allocate targets.** Break product-level allowable cost down to functions, components and suppliers.
6. **Engage suppliers early.** Select ESI partners, agree open-book rules and gain-share terms.
7. **Run VE workshops.** Follow the job plan, record ideas in a register and risk-adjust savings.
8. **Decide funding and terms.** Settle tooling funding, payment terms and volume commitments for approved ideas.
9. **Release and track.** Compare realized cost with target at each gate and after launch.
10. **Run kaizen costing.** Set annual cost-down targets and review supplier health.
11. **Review and recalibrate.** Update cost tables, learning rates and probability estimates using actual outcomes.

#### Key Performance Indicators

| KPI | Meaning |
| --- | --- |
| **Cost gap at each gate** | Estimated cost minus allowable cost over time |
| **Gap closure rate** | Share of the initial gap closed by the end of design |
| **Target attainment** | Realized production cost relative to target cost |
| **Value index distribution** | Spread of functions above and below 1.0 |
| **VE pipeline coverage** | Expected savings divided by the gap |
| **Idea hit rate** | Share of ideas that pass validation |
| **Realized vs planned savings** | Savings visible in actual cost versus plan |
| **Payback and NPV by idea** | Financial return of VE investments |
| **Supplier-originated share** | Share of savings from supplier proposals |
| **Supplier margin range** | Distribution of supplier margins relative to a sustainable level |
| **Time to target** | Time from concept to achieving target cost |
| **Post-launch quality and warranty cost** | Check that cost reduction did not damage quality |

---

### Best Practices and Common Pitfalls

**Best practices**

- Start from the **market price** and the **required profit**, and treat the resulting allowable cost as a design constraint.
- Apply VE **early**, when design changes are cheap.
- Analyze **functions**, not parts, and validate that proposed changes preserve what the customer values.
- Build a **pipeline larger than the gap**, and risk-adjust expected savings.
- Involve **suppliers** early and use open-book discussions backed by confidentiality terms.
- Pair cost targets with **gain-share** and, where appropriate, **volume commitments**, so suppliers can justify investment.
- Decide **who funds tooling** explicitly and compare the buyer's and supplier's cost of capital.
- Check the **supplier's margin** after each cascade step, not only the buyer's.
- Report **hard savings** separately from soft savings and cost avoidance.
- Continue with **kaizen costing** after launch.

**Common pitfalls**

- Treating target costing as a price-squeeze exercise on suppliers rather than a joint design effort.
- Cutting cost without function analysis, which lowers value.
- Starting VE after design freeze, when savings are small and change costs are high.
- Setting uniform percentage price-downs across all suppliers regardless of cost structure.
- Counting planned savings as realized savings in budgets.
- Ignoring tooling and qualification costs in business cases.
- Using unit cost as the only measure and overlooking warranty, logistics and quality effects.
- Letting open-book data leak into unrelated negotiations, which erodes supplier trust.
- Ignoring supplier financial health until a quality or delivery failure appears.
- Failing to update targets when the market price changes.

---

### Checkpoint

Verify understanding before advancing. Answers follow.

1. **A product will sell for 800 with a required 25% margin. What is the allowable cost, and what is the gap if the current estimate is 660?**

   *Answer:* Allowable cost is $800 \times 0.75 = 600$. The gap is $660 - 600 = 60$.
2. **A function has an importance share of 30% and a cost share of 40%. What is its value index, and what does it suggest?**

   *Answer:* $VI = \frac{0.30}{0.40} = 0.75$. The function consumes more cost than its importance justifies, so it is a candidate for value engineering.
3. **A VE idea saves 6 per unit on 25,000 units per year and needs a one-time cost of 90,000. What are the payback and the break-even volume?**

   *Answer:* Annual saving is $6 \times 25{,}000 = 150{,}000$. Payback is $\frac{90{,}000}{150{,}000} = 0.6$ years (7.2 months). Break-even volume is $\frac{90{,}000}{6} = 15{,}000$ units.
4. **An idea saves 10 per unit if it succeeds, and the probability of success is 60%. What is the expected saving?**

   *Answer:* $0.6 \times 10 = 6$ per unit.
5. **With an 85% learning curve and a first-unit cost of 200 hours, what is the cost of the fourth unit?**

   *Answer:* Two doublings (1 to 2 to 4), so $200 \times 0.85^2 = 200 \times 0.7225 = 144.5$ hours.
6. **An OEM sets a target purchase price of 120 for an assembly. The Tier-1 supplier needs a 10% margin and buys 50% of its cost from Tier-2. What is Tier-2's target price?**

   *Answer:* Tier-1 allowable cost is $120 \times 0.90 = 108$. Tier-2's target price is $108 \times 0.50 = 54$.
7. **A VECP generates gross savings of 300,000 with an implementation cost of 60,000, and net savings are shared 50/50. How much does each side gain?**

   *Answer:* Net savings are $300{,}000 - 60{,}000 = 240{,}000$. Each side gains 120,000.
8. **A Tier-2 supplier sells at 40 with a 10% margin (cost 36). The price is cut by 5% and its cost does not change. What is its new margin?**

   *Answer:* New price is $40 \times 0.95 = 38$. Profit is $38 - 36 = 2$. Margin is $\frac{2}{38} \approx 5.26\%$, roughly half the original.
9. **Why does an early-payment financing program not fix a price-cut-driven margin problem?**

   *Answer:* Early payment lowers financing cost and improves liquidity timing, but it does not raise the supplier's price or lower its production cost. The financing saving is usually much smaller than a structural price reduction.
10. **If you struggled with question 3, which prerequisite should you revisit?**

    *Answer:* Time value of money, payback and net present value.

---

**Conclusion**

Target costing turns the question of pricing around: the market sets the price, the company's required profit sets the allowable cost, and the design and sourcing effort must close the gap. Value engineering supplies the method for closing it by analyzing functions, allocating cost by importance, and finding lower-cost ways to deliver what customers value. In a tiered supply chain, the cost target cascades into supplier price targets, so its success depends on supplier involvement, honest cost data, fair gain-sharing, and attention to supplier margins, tooling funding and liquidity. Programs work best when they start early in design, risk-adjust expected savings, protect function and quality, and continue through kaizen costing after launch, so that cost reduction strengthens the whole chain instead of shifting stress to its weakest tier.

**Related Topics**

- Should-cost modeling and cost tables
- Design for manufacture and assembly (DFMA)
- Cost plus, index-linked and open book pricing
- Early supplier involvement and collaborative product development
- Total cost of ownership analysis
- Kaizen costing and continuous improvement
- Supplier financial health monitoring
- Tooling finance, ownership and amortization
- Gain-share and pain-share contract design
- Reverse factoring and supply chain finance
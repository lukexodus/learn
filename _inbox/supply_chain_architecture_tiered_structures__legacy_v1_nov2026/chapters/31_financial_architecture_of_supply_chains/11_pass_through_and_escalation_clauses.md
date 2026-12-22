## Pass Through and Escalation Clauses


### Overview

A **pass-through clause** is a contract provision that transfers a defined cost change (a raw material price move, freight cost, tariff, or fee) from the seller to the buyer, usually at or near the amount actually incurred. An **escalation clause** (also called a price adjustment clause, indexation clause, or economic price adjustment) revises a base price over time according to a formula tied to an index or to cost components. A **de-escalation** provision applies the same logic downward when costs fall.

Both are tools of **risk allocation**: they decide which party bears input cost volatility between the date a price is agreed and the date goods are delivered and paid for.

A **tiered supply chain** is a network in which an OEM (original equipment manufacturer, the brand owner or final assembler) buys from Tier-1 suppliers (module or system makers). Tier-1 suppliers buy from Tier-2 suppliers (component and material processors), and Tier-2 suppliers buy from Tier-3 suppliers (raw material producers). Each tier sells under its own contract. A cost shock therefore travels toward the OEM only where each contract contains a mechanism that carries it. Where one link is fixed-price or has a weaker clause than the link upstream of it, the shock stops there and is absorbed by that tier.

> Legal enforceability, accounting treatment, and regulatory treatment of these clauses vary by jurisdiction, contract form, and facts. Verify with legal, accounting, and competition-law advisors.

| Term | Meaning | Typical form |
| --- | --- | --- |
| Pass-through | Transfers an actual or defined cost 1:1 (sometimes plus a fee) | Freight, tariff, or raw material resale at cost |
| Escalation (price adjustment) | Reprices according to a formula over the contract term | Index-linked formula |
| De-escalation | Downward adjustment when the index or cost falls | Symmetric formula |
| Surcharge or adder | Separate invoice line instead of a changed base price | Alloy, fuel, or energy surcharge |
| Open-book cost pass-through | Price follows audited actual costs | Cost-plus or target-cost contracts |
| Reopener | Triggers renegotiation without a fixed formula | Trigger-based clause |
| Currency adjustment clause | Reprices when an exchange rate leaves a defined range | Corridor or index formula |

### Purpose in the Financial Architecture

Escalation and pass-through clauses sit between pricing and treasury. They define how much input risk remains with each firm, and therefore how much remains to be hedged or financed.

1. **Margin protection.** Suppliers with a high input cost share can lose most of their operating profit from a modest price move if the contract is fixed-price.
2. **Supplier solvency and continuity.** A supplier pushed toward distress by unrecovered cost increases becomes a supply disruption for every tier above it.
3. **Price discipline.** A published index with a transparent formula limits ad hoc renegotiation and reduces the incentive to build large risk premiums into base prices.
4. **Financing access.** Predictable margins and receivables support credit availability for suppliers.
5. **Buyer budget control.** Indexation makes cost changes explicit and auditable, but it exposes the buyer to price movements it would not bear under a fixed price.

The trade-off is that full pass-through weakens the supplier's incentive to manage its own purchasing and reduces the buyer's price certainty. Clause design chooses the balance.

### Risk Transmission Across Tiers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 470" width="960" height="470" role="img" aria-label="Cascading Pass-Through Across Tiers (svg_diagram)">
<title>Cascading Pass-Through Across Tiers (svg_diagram)</title>
<rect width="960" height="470" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Cascading Pass-Through Across Tiers (svg_diagram)</text>
<rect x="330" y="50" width="300" height="46" rx="8" fill="#fdf6e3" stroke="#b58900" />
<text x="480" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Public index</text>
<text x="480" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(exchange benchmark, price assessment, or PPI)</text>
<line x1="480" y1="96" x2="120" y2="168" stroke="#b58900" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrGold)" />
<line x1="480" y1="96" x2="360" y2="168" stroke="#b58900" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrGold)" />
<line x1="480" y1="96" x2="600" y2="168" stroke="#b58900" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrGold)" />
<line x1="480" y1="96" x2="840" y2="168" stroke="#b58900" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrGold)" />
<rect x="30" y="170" width="180" height="80" rx="8" fill="#f4f6f8" stroke="#333333" />
<text x="120" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier-3</text>
<text x="120" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Raw material producer</text>
<text x="120" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Input cost shock</text>
<rect x="270" y="170" width="180" height="80" rx="8" fill="#f4f6f8" stroke="#333333" />
<text x="360" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier-2</text>
<text x="360" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Processor / component</text>
<text x="360" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buys A, sells under B</text>
<rect x="510" y="170" width="180" height="80" rx="8" fill="#f4f6f8" stroke="#333333" />
<text x="600" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier-1</text>
<text x="600" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Module / system supplier</text>
<text x="600" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buys B, sells under C</text>
<rect x="750" y="170" width="180" height="80" rx="8" fill="#f4f6f8" stroke="#333333" />
<text x="840" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">OEM</text>
<text x="840" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Brand owner / assembler</text>
<text x="840" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buys under C</text>
<line x1="210" y1="210" x2="268" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="450" y1="210" x2="508" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#arrDark)" />
<line x1="690" y1="210" x2="748" y2="210" stroke="#333333" stroke-width="2" marker-end="url(#arrDark)" />
<text x="239" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">adjust</text>
<text x="479" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">adjust</text>
<text x="719" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">adjust</text>
<line x1="240" y1="214" x2="240" y2="290" stroke="#888888" stroke-width="1" />
<line x1="480" y1="214" x2="480" y2="290" stroke="#888888" stroke-width="1" />
<line x1="720" y1="214" x2="720" y2="290" stroke="#888888" stroke-width="1" />
<rect x="135" y="290" width="210" height="74" rx="8" fill="#eef6ee" stroke="#2e7d32" />
<text x="240" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Clause A</text>
<text x="240" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-3 sells to Tier-2</text>
<text x="240" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lag 1 month</text>
<text x="240" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">No band, no cap</text>
<rect x="375" y="290" width="210" height="74" rx="8" fill="#eef6ee" stroke="#2e7d32" />
<text x="480" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Clause B</text>
<text x="480" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-2 sells to Tier-1</text>
<text x="480" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lag 1 month</text>
<text x="480" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3% band, no cap</text>
<rect x="615" y="290" width="210" height="74" rx="8" fill="#eef6ee" stroke="#2e7d32" />
<text x="720" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Clause C</text>
<text x="720" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 sells to OEM</text>
<text x="720" y="341" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lag 2 months</text>
<text x="720" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">3% band, cap at +10%</text>
<rect x="30" y="385" width="900" height="48" rx="8" fill="#fdecea" stroke="#c0392b" />
<text x="480" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">When prices rise, Tier-2 absorbs the band mismatch between Clause A and Clause B.</text>
<text x="480" y="423" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier-1 absorbs the extra month of lag and any increase beyond the cap between Clause B and Clause C.</text>
<text x="480" y="455" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#333333">Dashed line: direct index reference (parallel). Solid arrow: price adjustment passed to the next tier (cascading).</text>
</svg>

The tier that absorbs a cost shock is the one whose sales clause is weaker than its purchase clause. Mismatches in index, lag, threshold, cap, or currency between adjacent contracts create an unhedged residual in the middle of the chain.

### Clause Taxonomy

| Clause type | Trigger | Mechanism | Typical use |
| --- | --- | --- | --- |
| Index-linked formula | Index movement versus a base value | Price recalculated by formula each period | Metals, resins, energy-intensive goods |
| Open-book cost pass-through | Actual cost documented by the seller | Price follows audited cost, often plus a fee | Directed-buy materials, freight, new technologies |
| Surcharge or adder | Index crosses a table value | Separate invoice line | Alloy surcharges, fuel surcharges |
| Currency adjustment | Rate leaves a corridor around a reference | Reprice by the rate ratio | Cross-border supply with cost and invoice currency mismatch |
| Labor and general inflation | Wage or CPI index change | Weighted component in the formula | Long-term agreements and service contracts |
| Tariff, duty, or change-in-law pass-through | A defined measure changes landed cost | Documented cost change passed 1:1 or shared | Import-heavy supply chains |
| Threshold or trigger | Change exceeds a percentage | Adjust only beyond the band, or rebase | Contracts wanting fewer small adjustments |
| Reopener | Objective event (index move, cost spike) | Parties must renegotiate in good faith | Where no reliable index exists |
| Annual price-down plus escalator | Calendar | Net change equals escalation minus productivity give-back | Multi-year automotive and industrial programs |

### Anatomy of an Escalation Clause

| Element | Purpose | Drafting considerations |
| --- | --- | --- |
| Scope | Which parts, materials, and plants the clause covers | Avoid ambiguity at part-number and revision level |
| Base price and base date | Anchors the formula | State the base index value explicitly |
| Indexed share (weight) | Portion of price that moves with the index | Derive from the bill of materials (BOM, the structured list of materials and quantities per unit) and cost structure |
| Fixed (non-adjustable) portion | Labor, overhead, and margin that do not move | Keeps some risk with the supplier |
| Index definition | Which published series is used | Publisher, series, unit, grade, location, and which value (first published or revised) |
| Reference window | Period over which the index is averaged | Monthly or quarterly averages reduce spot noise |
| Lag | Delay between the reference window and the price application period | Align with the supplier's purchase and inventory cycle |
| Threshold (band) | Minimum movement before adjustment | Excess-only versus full-change after trigger |
| Sharing ratio | Share of the adjustment the buyer bears | 100% means full pass-through |
| Cap and floor | Limits on the adjustment | Floors protect the buyer on the way down |
| Symmetry | Whether decreases pass through | Asymmetric clauses invite disputes |
| Rebasing rule | Whether the base resets after an adjustment | Prevents repeated adjustments on the same movement |
| Currency and unit conversion | How index units convert to the invoice currency and unit | Name the exchange-rate source and timing |
| Notice and evidence | How adjustments are communicated | Calculation sheet and index evidence with each notice |
| Audit rights | Buyer verification of supplier inputs | Particularly for open-book mechanisms |
| Fallback | What happens if the index is discontinued or materially changed | Successor index and expert determination |
| Interaction with other terms | Volume commitments, price-downs, minimum orders, hardship | State whether the clause is the exclusive remedy for input cost changes |

### Mathematical Foundations

**Multi-component index formula.** With a fixed share $a$ and indexed shares $w_k$ for $K$ components:

$$P_t = P_0\left[a + \sum_{k=1}^{K} w_k \frac{I_{k,t}}{I_{k,0}}\right],\qquad a + \sum_{k=1}^{K} w_k = 1$$

Here $P_0$ is the base price, $I_{k,0}$ the base value of index $k$, and $I_{k,t}$ its value in the reference period. Construction and engineering standard forms use this weighted structure with a non-adjustable coefficient, because a non-adjustable portion keeps some cost risk with the supplier.

**Single-index form and change form:**

$$P_t = P_0\left[(1-w) + w\frac{I_t}{I_0}\right],\qquad \Delta P_t = P_0\,w\left(\frac{I_t}{I_0}-1\right)$$

**Deriving the weight from the BOM.** For material $k$ with net content $m_k$ per unit, a scrap or yield allowance $\ell_k$, and base unit price $p_{k,0}$:

$$w_k = \frac{m_k\,(1+\ell_k)\,p_{k,0}}{P_0}$$

**Example**: for a part with base price 50 (USD) containing 2.0 kg of copper at 9.50 USD per kg with no scrap allowance, $w = \frac{2.0 \times 9.50}{50} = 0.38$.

**Reference window and lag.** For an $n$-period averaging window ending $L$ periods before the application period:

$$\bar I_t = \frac{1}{n}\sum_{j=0}^{n-1} I_{t-L-j}$$

The effective average delay of the window is:

$$L_{\text{eff}} = L + \frac{n-1}{2}$$

**Threshold with sharing (excess-only variant).** Let $r_t = \bar I_t/I_0 - 1$, with threshold $\theta$ and sharing ratio $\lambda$ (the share of the adjustment borne by the buyer, $0 < \lambda \le 1$):

$$\Delta P_t = P_0\,w\,\lambda\,\operatorname{sgn}(r_t)\,\max\!\left(\lvert r_t\rvert-\theta,\,0\right)$$

In a **full-change trigger** variant, the adjustment is $P_0\,w\,\lambda\,r_t$ when $\lvert r_t\rvert > \theta$ and zero otherwise, usually with rebasing ($I_0 \leftarrow \bar I_t$) after each adjustment.

**Cap and floor.** With maximum permitted increase $C$ and maximum permitted decrease $F$ (both in price units):

$$\Delta P_t^{\text{final}} = \min\!\left(\max\!\left(\Delta P_t,\,-F\right),\,C\right)$$

**Currency-linked component.** Let $S_t$ be the price, in the invoice currency, of one unit of the cost currency, and $w_{fx}$ the share of price whose cost sits in that currency:

$$P_t = P_0\left[(1-w_{fx}) + w_{fx}\frac{S_t}{S_0}\right]$$

When a commodity index is quoted in USD but the contract is invoiced in EUR, with $E_t$ denoting USD per EUR, the index converted to EUR is $I_t/E_t$, and the formula uses the ratio $\dfrac{I_t/E_t}{I_0/E_0}$. The clause should specify the rate source and the fixing date for $E_t$.

**Multi-year programs with price-downs.** With escalation $e_y$ and productivity give-back $\delta$ in year $y$:

$$P_{y+1} = P_y\,(1+e_y-\delta)$$

**Residual margin impact.** Let $s_c$ be the supplier's true input cost share of price, $w$ the indexed share, and $x$ the fractional input price change. If the index tracks the supplier's cost perfectly and there is no lag, the change in operating margin (percentage points of revenue) is approximately:

$$\Delta m \approx -(s_c - w)\,x$$

Full protection requires $w \ge s_c$. A fixed-price contract is the case $w = 0$.

**Lag mismatch under a steady ramp.** If the index rises by a fraction $g$ of its base value per period, the per-unit shortfall per period is approximately:

$$\text{gap} \approx -P_0\,w\,g\,L_{\text{eff}}$$

**Example**: with $P_0 = 50$, $w = 0.38$, $g = 1\%$ per month, and $L_{\text{eff}} = 2$ months, the gap is $50 \times 0.38 \times 0.01 \times 2 = 0.38$ per unit per month. At 100,000 units per month, the supplier is short about $38,000 each month until the ramp stops. In a falling market the sign reverses and the lag benefits the supplier.

**Recovery ratio (monitoring KPI)** over a review period with quantities $Q_t$ and actual input cost changes $\Delta C_t$ per unit:

$$RR = \frac{\sum_t \Delta P_t\,Q_t}{\sum_t \Delta C_t\,Q_t}$$

A value near 1.0 indicates the clause recovered the cost change. Values below 1.0 indicate under-recovery, and values above 1.0 indicate over-recovery.

### Index Selection and Basis Risk

| Index family | Examples | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Exchange benchmark | LME contract prices, CME Group (including COMEX) settlements | Transparent, daily, hard to manipulate | May exclude regional premiums and processing costs |
| Price reporting agency assessment | Platts, Argus, Fastmarkets, CRU, ICIS | Cover physical grades and regions | Licensing cost, methodology changes |
| Government statistical index | BLS Producer Price Index, national statistics offices | Public and stable | Publication lag, revisions, coarse aggregation |
| Fuel price series | Weekly diesel price series, bunker price assessments | Standard in freight | Regional variation |
| Wage and inflation index | Employment cost index, CPI, sector wage indices | Suits labor-heavy cost bases | Weak link to actual plant wages |
| Currency reference rate | Central bank reference rates, benchmark closing fixes | Neutral and published | Fixing time and holiday conventions |
| Custom basket | Weighted blend matching the BOM | Close to actual cost structure | Complexity and maintenance |
| Supplier's own prices or invoices | Open-book audit | Accurate to actual cost | Audit burden, weak efficiency incentive |

**Basis risk** is the difference between the index and the supplier's actual cost. Common causes are regional premiums, grade differences, fabrication or conversion charges, and cash versus futures timing. Mitigations are:

- Add the premium or conversion fee as its own indexed or fixed component.
- Use a custom basket that mirrors the supplier's purchase mix.
- Back-test the index against the supplier's historical purchase prices (see the back-testing steps below).
- Specify a successor index and an expert-determination process.

**Key Points**

- Specify whether the first-published or the revised index value is used, because some statistical series are revised after publication.
- State the unit conversion (for example, USD per tonne to EUR per kg) and the exchange-rate source in the clause.
- Avoid indexing to a series the supplier can influence.

### Commodity and Cost-Category Mechanisms

The following are examples of common structures. Actual practice varies by industry, region, and negotiation.

| Category | Common reference | Typical structure | Notes |
| --- | --- | --- | --- |
| Copper products | Exchange copper price | Indexed copper price plus a fixed fabrication or conversion charge | Content weight must reflect actual copper mass |
| Aluminum products | Exchange aluminum price plus a regional premium | Index plus premium plus conversion | The premium can move independently of the exchange price |
| Steel | Published steel indices or mill base price | Base price plus alloy and scrap surcharges | Surcharges reference input prices such as nickel and chromium for stainless grades |
| Plastics and resins | Price reporting agency resin assessments | Monthly negotiated or index-linked, often with feedstock linkage | Contract cycles are often monthly or quarterly |
| Energy | Natural gas or power price indices | Energy component in a multi-index formula | Material for energy-intensive processes |
| Freight and logistics | Diesel price series, bunker price assessments | Fuel surcharge tables or adjustment factors | Table breakpoints should be explicit |
| Agricultural inputs | Futures settlement plus basis | Futures-linked with a negotiated basis | Basis varies by location and grade |
| Labor | Wage or employment cost index | Weighted labor component | Common in multi-year agreements |
| Tariffs and duties | Documented customs duty paid | Pass-through at documented cost, with or without fee | Refund and sunset terms matter |

**Tariff and duty pass-through specifics.** Clauses typically define the specific measure covered, the importer of record, the customs classification basis, the evidence required (customs entries and invoices), any mitigation obligation on the seller, the sharing ratio, and whether refunds or reductions are credited back to the buyer.

### Risk Allocation Design Levers

| Design variable | Effect on supplier | Effect on buyer |
| --- | --- | --- |
| Higher indexed share $w$ | Lower margin volatility | Higher cost volatility |
| Longer lag | More timing mismatch in a trending market | Smoother price changes |
| Wider threshold band | Bears more small movements | Fewer adjustments and less administration |
| Sharing ratio below 100% | Bears part of every adjustment | Bears only part of every adjustment |
| Cap on increases | Exposed above the cap | Budget protected above the cap |
| Floor on decreases | Retains benefit below the floor | Gives up benefit below the floor |
| Rebasing after adjustment | Avoids stale base | Avoids repeated adjustment on the same movement |
| Fixed-price window | Carries full input risk during the window | Gains certainty |
| Symmetry | Fair downward adjustment expected | Receives benefit of declines |

A cap on the recoverable price is economically similar to the supplier having sold a call-type protection to the buyer: the supplier keeps the exposure above the cap. [Inference: this is an analogy for risk analysis, not a statement about legal characterization.]

### Selecting a Mechanism

```mermaid
flowchart TD
    A["Is the input cost a large, volatile share of price?"] -->|"No"| B["Fixed price with periodic review"]
    A -->|"Yes"| C["Is there a transparent, representative public index?"]
    C -->|"Yes"| D["Index-linked formula with lag, band, and cap"]
    C -->|"No"| E["Can the supplier's actual cost be audited?"]
    E -->|"Yes"| F["Open-book cost pass-through with fee"]
    E -->|"No"| G["Reopener clause with objective triggers"]
    D --> H["Back-test, align upstream and downstream clauses, then hedge residual exposure"]
    F --> H
    G --> H
```

### Calculation Workflow

```mermaid
flowchart TD
    A["Index published for reference period"] --> B["Average over averaging window"]
    B --> C["Apply lag to determine effective period"]
    C --> D["Compute change versus base index: r"]
    D --> E{"Absolute r above threshold?"}
    E -->|"No"| F["No adjustment, price unchanged"]
    E -->|"Yes"| G["Take change beyond threshold, or full change per clause"]
    G --> H["Multiply by indexed share w and sharing ratio"]
    H --> I{"Cap or floor reached?"}
    I -->|"Yes"| J["Limit adjustment to cap or floor"]
    I -->|"No"| K["Use computed adjustment"]
    J --> L["Issue price notice with calculation and index evidence"]
    K --> L
    F --> L
    L --> M["Buyer verification and audit window"]
    M --> N["Apply new price to invoices in application period"]
```

### Tiered Architecture of Pass-Through

#### Cascading versus direct index reference

| Architecture | Description | Advantages | Disadvantages |
| --- | --- | --- | --- |
| Cascading (chained) | Each tier adjusts its price based on changes in its own input prices from the tier below | Simple to describe, mirrors cost flow | Each clause adds its own lag and band, so delays and mismatches can accumulate [Inference: depends on drafting]; the buyer has limited visibility |
| Direct (parallel) reference | Each tier's contract references the same underlying commodity index with content weights | No accumulation of lag, transparent, consistent across tiers | Requires content data (BOM weights) and cooperation across tiers |
| Directed buy and resale | The OEM or Tier-1 buys the commodity under its own contract and resells it to the supplier at the index or actual cost | Supplier carries no price risk on that input | Buyer takes credit and inventory exposure; contract complexity |

A **directed buy** (also called resale or consigned material) is an arrangement in which a buyer purchases a material itself and supplies or resells it to its supplier so that the supplier's price exposure on that input is removed.

#### Alignment scenarios

| Scenario | Upstream clause (what the tier pays) | Downstream clause (what the tier charges) | Result |
| --- | --- | --- | --- |
| Back-to-back | Index X, 1-month lag, 3% band | Same | Residual limited to basis |
| Longer downstream lag | 1-month lag | 3-month lag | The middle tier finances the gap in rising markets and gains in falling markets |
| Downstream cap | No cap | Cap on increases | The middle tier absorbs cost above the cap |
| Downstream fixed price | Index-linked | Fixed for 12 months | The middle tier holds the full commodity exposure and typically needs a hedge |
| Different indices | Exchange copper price | Statistical copper wire index | Basis risk between the two series |
| Currency mismatch | Cost in USD | Revenue in EUR with no currency clause | Exchange-rate exposure |
| Larger upstream band | Wide band | Narrow band | The middle tier may over-recover small moves, which a buyer may challenge |

**Design principles for multi-tier alignment:**

1. Match the index, averaging window, lag, band, cap, and currency treatment between adjacent contracts wherever possible.
2. Use content weights derived from the BOM so that each tier's indexed share reflects the commodity it actually uses.
3. Where the OEM lacks sub-tier visibility, require Tier-1 suppliers to flow down equivalent clauses to their own suppliers and to document it.
4. Keep the contractual chain consistent with privity: a tier can generally pass through only what its own contract with the next tier permits.
5. Treat the weakest link as the point where supply risk concentrates, and consider sponsored hedging or directed-buy support there.

### Worked Example

**Scenario.** A Tier-2 supplier sells a component to a Tier-1 customer at a base price of 50 USD per unit. Each unit contains 2.0 kg of copper. The base copper index is 9,500 USD per tonne, giving an indexed share $w = 0.38$. The contract adjusts the price monthly based on the prior month's average index (one-month lag). Volume is 100,000 units per month. The supplier buys copper at the same-month average price and carries no hedge. The example compares three structures:

1. A fixed price.
2. A linear index clause with a one-month lag.
3. The same clause with a 3% excess-only threshold (changes within the band are not passed through; beyond it, only the excess is).

**Example**

```python
BASE_PRICE = 50.00      # USD per unit at the base date
BASE_INDEX = 9_500      # USD per tonne
W = 0.38                # indexed share: (2.0 kg x 9.50 USD/kg) / 50.00 USD
BAND = 0.03             # 3% threshold, excess-only
CU_KG = 2.0             # copper content per unit (kg)
UNITS = 100_000         # units per month

# Index value used for pricing each month = prior-month average (one-month lag)
priced_on = [9_500, 9_880, 10_450, 10_925, 10_260, 9_215]
# Supplier buys copper at the same-month average
bought_at = [9_880, 10_450, 10_925, 10_260, 9_215, 9_310]

def linear_change(idx):
    r = round(idx / BASE_INDEX - 1, 6)
    return BASE_PRICE * W * r

def band_change(idx):
    r = round(idx / BASE_INDEX - 1, 6)
    if abs(r) <= BAND:
        return 0.0
    excess = abs(r) - BAND
    return BASE_PRICE * W * (excess if r > 0 else -excess)

gap = {"fixed": 0.0, "linear": 0.0, "band": 0.0}
print("Month | Index used | Cost chg | Linear chg | Band chg")
for m, (p_idx, c_idx) in enumerate(zip(priced_on, bought_at), start=1):
    cost = CU_KG * (c_idx - BASE_INDEX) / 1000
    lin = linear_change(p_idx)
    bnd = band_change(p_idx)
    gap["fixed"] += (0.0 - cost) * UNITS
    gap["linear"] += (lin - cost) * UNITS
    gap["band"] += (bnd - cost) * UNITS
    print(f"{m} | {p_idx:,} | {cost:+.2f} | {lin:+.2f} | {bnd:+.2f}")

print("Six-month recovery gap (price change minus cost change, USD):")
print(f"Fixed price: {gap['fixed']:+,.0f}")
print(f"Linear index, 1-month lag: {gap['linear']:+,.0f}")
print(f"Index with 3% band, 1-month lag: {gap['band']:+,.0f}")
```

**Output**



```
Month | Index used | Cost chg | Linear chg | Band chg
1 | 9,500 | +0.76 | +0.00 | +0.00
2 | 9,880 | +1.90 | +0.76 | +0.19
3 | 10,450 | +2.85 | +1.90 | +1.33
4 | 10,925 | +1.52 | +2.85 | +2.28
5 | 10,260 | -0.57 | +1.52 | +0.95
6 | 9,215 | -0.38 | -0.57 | +0.00
Six-month recovery gap (price change minus cost change, USD):
Fixed price: -608,000
Linear index, 1-month lag: +38,000
Index with 3% band, 1-month lag: -133,000
```

**Interpretation**

- **Fixed price**: the supplier absorbs the full copper cost increase. The six-month shortfall of $608,000 is about 2.0\% of the $30,000,000 base-price revenue (600,000 units at $50), which is a large share of a typical single-digit operating margin. The cumulative shortfall peaks at about $703,000 in month 4.
- **Linear index with lag**: the lag creates shortfalls while prices rise (cumulative peak shortfall about $285,000 in month 3) and surpluses while they fall. Over this path the gaps net to a small surplus of $38,000. The result depends on the price path, so a different path can yield a different net result.
- **Index with a 3% band**: the supplier absorbs the first 3% of each movement. The six-month net gap is -$133,000 and the cumulative peak shortfall is about $399,000 in month 3.
- **Buyer view**: the buyer pays $646,000 more than the base price under the linear clause and $475,000 more under the band clause, but it also receives a supplier with more stable margins.
- **Residual management**: the lag mismatch can be reduced by matching the supplier's purchase timing to the clause (for example, an average-price swap, a derivative that pays the difference between a fixed price and the average of an index over a period, aligned to the clause's averaging window). Band exposure can be accepted or covered with options.

### Contract Drafting Illustration

The following is an illustrative skeleton, not legal advice. Adapt it to the governing law and commercial context.

```text
Price Adjustment

(a) Base Price. The Base Price for Part [X] is [USD 50.00] per unit, established
    at the Base Index Value of [USD 9,500] per tonne.

(b) Index. "Index" means the monthly average of [named benchmark, grade, and
    unit] as published by [publisher]. The first-published value applies unless
    the publisher corrects an error within [30] days.

(c) Adjustment Date and Lag. The price applicable in month t is calculated on
    the Index monthly average for month t-1.

(d) Formula. Adjusted Price = Base Price x [1 + w x Adjusted Change], where
    w = [0.38] and Adjusted Change is the percentage change of the Index
    from the Base Index Value in excess of [3]%, positive or negative.
    Any adjustment is limited to a maximum increase of [10]% of the Base Price.

(e) Rebasing. After each adjustment the Base Index Value resets to the
    Index value used in that adjustment.

(f) Notice. The Seller delivers a calculation statement and Index evidence
    at least [5] business days before the adjusted price applies. The Buyer
    may verify the calculation within [30] days.

(g) Discontinuation. If the Index is discontinued or materially changed,
    the parties adopt the successor index designated by the publisher or,
    failing that, an index determined by an independent expert.

(h) Exclusivity. This Section is the sole mechanism for adjusting the price
    for changes in the cost of [material] during the term.
```

### Legal and Commercial Considerations

- **Clarity of formula.** Courts and arbitrators generally enforce a clear, objective formula more readily than vague adjustment language. Define the index, units, dates, rounding, and conversion rules precisely.
- **Unilateral price changes.** A right for one party to change prices at its discretion is treated differently from a formula-based adjustment in many jurisdictions and may be restricted by good faith, fairness, or consumer-protection doctrines. Formula-based clauses with notice and evidence reduce this risk.
- **Hardship and impracticability doctrines.** Some legal systems provide statutory or doctrinal relief for fundamental changes in circumstances, such as hardship or imprévision concepts and frustration or impracticability doctrines. An escalation clause can define the exclusive remedy for input cost changes, and whether that displaces default remedies depends on the law and the drafting.
- **Change in law and tariffs.** Define which measures qualify, the evidence required, the sharing ratio, mitigation duties, and whether refunds are credited back.
- **Public contracts.** In US federal procurement, for example, fixed-price contracts with economic price adjustment are a recognized contract type, with adjustments based on established prices, actual costs of labor or material, or cost indexes. Confirm which rules apply to a specific contract.
- **Competition law.** Surcharges and index methodologies agreed or coordinated among competing suppliers can raise competition-law concerns. Using independent public indices and avoiding exchange of competitively sensitive information is standard practice. Seek legal advice.
- **Insolvency and set-off.** Disputed adjustment claims and true-up invoices can become contested in insolvency or set-off scenarios. Define true-up timing and documentation.
- **Dispute resolution.** Expert determination for index calculation disputes can be faster than full arbitration or litigation.

### Accounting and Finance Treatment

| Topic | Typical consideration | Notes |
| --- | --- | --- |
| Revenue recognition | Index-linked price adjustments are generally assessed as variable consideration under IFRS 15 and ASC 606 | Where the variability relates to a specific distinct good or period, it may be allocated to that good or period; treatment depends on facts |
| Embedded derivatives | Pricing indexed to the underlying commodity actually delivered is commonly treated as closely related; indexing to an unrelated commodity or an unusual currency may require bifurcation analysis | Own-use and normal purchase and sale exemptions may apply; verify with accountants |
| Hedge accounting | A formula that expressly references a commodity index can establish a contractually specified risk component of a non-financial item, which can be designated in hedge accounting under IFRS 9 and ASC 815 | Documentation at inception is required |
| Cost accounting | Purchase price variances against standard cost, inventory valuation, and budget variance | Standard cost resets should reflect clause mechanics |
| Working capital | Lag and true-up invoicing affect receivables, payables, and cash conversion | Quantify the lag financing cost |
| Disclosure | Indexed pricing can affect variability disclosures and concentration risk | Varies by reporting framework |

### Linking Clauses to Hedging and Financing

After the clause is designed, the remaining exposure is what treasury must manage. For the supplier this typically includes:

1. **Lag exposure**: the delay between the supplier's purchase price and the clause reference window. Hedge with average-price swaps or forwards aligned to the clause's averaging window.
2. **Band exposure**: the bounded amount absorbed within the threshold. Accept it, or hedge with options if material.
3. **Cap exposure**: the price risk above the maximum permitted adjustment. Hedge with purchased call options or fixed-price forward contracts.
4. **Basis exposure**: differences between the index and actual purchase cost. Manage via index selection and proxy hedging.
5. **Currency exposure**: where the index currency, cost currency, and invoice currency differ. Hedge with forwards or options, or add a currency adjustment component.
6. **Volume exposure**: indexed volumes are forecasts. Hedge the firm portion and use options for the uncertain portion.

For the buyer, indexed pricing converts a supplier price risk into the buyer's own commodity exposure, which can then be budgeted, hedged, or shared under a pass-through-aware sourcing strategy. Indexed clauses also help the supply chain's financing: stable supplier margins and transparent price formulas make receivables more predictable for lenders and supply chain finance programs.

### Implementation and Back-Testing

1. **Map cost structure.** Decompose the part into material, energy, labor, and overhead using the BOM and supplier cost breakdown.
2. **Select indices.** Choose series representative of the actual cost, with documented publication schedules.
3. **Set weights.** Compute $w_k$ from content, scrap allowance, and base prices.
4. **Set mechanics.** Choose the reference window, lag, band, sharing ratio, cap, and floor.
5. **Back-test.** Apply the formula to historical index data and the supplier's actual purchase prices. Measure the recovery ratio, peak cumulative shortfall, and months with the largest gap. Test under rising, falling, and volatile regimes.
6. **Stress test.** Apply defined shocks (for example, a 20% commodity increase over six months) to see where the clause fails.
7. **Align the chain.** Compare the clause with upstream and downstream contracts and close mismatches.
8. **Configure systems.** Implement the formula in the contract management, pricing, or ERP system with source data feeds.
9. **Monitor and recalibrate.** Review weights against actual cost structure at least annually, and trigger a review if the recovery ratio drifts.

### Governance and Controls

- **Ownership**: procurement owns the commercial terms, finance validates calculations and accounting, legal reviews drafting, and treasury manages residual exposure.
- **Data controls**: automate index capture and archive evidence (screenshots or files) for each adjustment.
- **Calculation controls**: peer review of formulas, version control of clause parameters, and reconciliation of invoiced price to calculated price.
- **Double-counting checks**: verify that a surcharge is not applied on top of a base price already indexed to the same commodity.
- **Dispute log**: track adjustment disputes and root causes to improve clause drafting.
- **KPIs**: recovery ratio, lag days, share of spend under indexed clauses, number of adjustment errors, purchase price variance, and open disputes.

### Common Pitfalls and Mitigations

| Pitfall | Why it matters | Mitigation |
| --- | --- | --- |
| Weight does not match cost share | Systematic under- or over-recovery | Recompute $w_k$ from the BOM and revisit annually |
| Index not representative | Basis risk drives disputes | Back-test and add premium or conversion components |
| Hidden lag accumulation across tiers | Middle tier finances the gap | Align windows and lags, or use direct index reference |
| Asymmetric clauses | Supplier keeps increases, buyer does not receive decreases | Draft symmetric formulas, or state the asymmetry and its price |
| Missing fallback index | Disputes if the index is discontinued | Name a successor index and an expert-determination process |
| Currency ambiguity | Rate source, fixing time, and conversion direction dispute | Specify rate source, timing, and quotation convention |
| Double counting | Surcharge plus indexed base price | Separate scopes explicitly |
| Unhedged cap and band exposure | Supplier margin shock beyond the cap | Treat caps as a short-option position and hedge or price it |
| Stale base | Repeated adjustments for the same movement | Define rebasing |
| No audit evidence | Buyer rejects adjustment | Require index evidence and calculation statements |
| Supplier viability ignored | A strong buyer clause can destabilize a weak supplier | Assess supplier financial health, and consider sponsored hedging or directed buy |
| Competition-law exposure | Coordinated surcharges across competitors | Use independent public indices and legal review |

**Key Points**

- Pass-through and escalation clauses determine how much input cost and currency risk remains with each tier, and therefore how much remains to hedge or finance.
- Index selection, weight, lag, threshold, sharing ratio, and cap are the main levers, and each shifts risk between supplier and buyer.
- A weight below the true input cost share leaves the supplier exposed, and any lag, band, or cap leaves a residual exposure that treasury should quantify.
- In multi-tier chains, the tier with the weakest sales clause relative to its purchase clause absorbs the shock, so aligning adjacent clauses protects chain continuity.
- Back-testing against historical data and the supplier's actual purchase prices is the most practical way to validate a clause before signing.
- Legal enforceability, accounting treatment, and regulatory treatment vary, so drafting and treatment should be reviewed by qualified advisors.

**Conclusion**

Pass-through and escalation clauses translate input market volatility into contractual price movements and decide which tier carries the residual. Effective clauses rest on a documented cost structure, a representative and transparent index, explicit mechanics (weight, lag, threshold, cap, rebasing), and alignment with the contracts above and below in the chain. They are most robust when back-tested, monitored through a recovery-ratio KPI, and paired with a hedging and financing plan for the residual exposure that the clause leaves behind.

**Related Topics**

- Commodity and currency risk hedging for residual exposures
- Index design and basis risk analysis
- Cost-plus, target-cost, and open-book contracting
- Directed-buy and resale structures
- Sponsored hedging and supplier financial support programs
- Supply chain finance and dynamic discounting
- Tariff and customs duty cost allocation
- Back-testing and stress testing of price formulas
- Variable consideration and embedded derivative accounting
- Supplier financial health monitoring
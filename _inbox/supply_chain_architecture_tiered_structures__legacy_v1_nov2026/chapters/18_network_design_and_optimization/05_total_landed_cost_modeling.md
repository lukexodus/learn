## Total Landed Cost Modeling

### Introduction and Scope

Total landed cost (TLC) is the full cost of getting a product from its point of origin to the point where it is used or sold. It includes the purchase price, every logistics, trade, and handling charge along the way, and the cost of holding inventory and absorbing quality and risk effects. A quoted unit price is only one part of it. A low-price supplier in a distant country can be the most expensive option once freight, duties, longer lead times, higher safety stock, and defect handling are counted.

In network design, TLC supplies the cost coefficients for sourcing, facility, and lane decisions. In tiered supply chains it also gives a common basis for comparing suppliers, origins, and routing options across Tier-N sources.

**Key Points**

- Compare options on landed cost, not on price, and normalize all quotes to the same delivery basis first.
- TLC mixes visible costs (freight, duty), semi-visible costs (inventory carrying), and hidden costs (quality, disruption, compliance).
- Duties, freight rates, and lead-time variability often dominate the ranking. Sensitivity and breakeven analysis matter as much as the base-case number.
- Accounting landed cost (inventory valuation) is narrower than economic TLC, which also includes holding, quality, and risk costs.

### Cost Component Taxonomy

| Category | Component | Typical driver |
| --- | --- | --- |
| Visible | Purchase price, packaging | Supplier quote, Incoterm basis |
| Visible | Origin charges (inland haulage, export clearance, terminal handling, documentation) | Per shipment or per container |
| Visible | Main carriage freight | Mode, lane, weight or volume, container utilization |
| Visible | Cargo insurance | Percentage of insured value |
| Visible | Duties and trade-remedy duties | Tariff classification, origin, customs value |
| Visible | Customs brokerage, port and destination charges, inland delivery | Per shipment, per container, or ad valorem |
| Semi-visible | Cycle stock, safety stock, pipeline (in-transit) inventory carrying cost | Lot size, lead time, variability, holding rate |
| Semi-visible | Working-capital effect of payment terms | Days financed, capital rate |
| Semi-visible | Warehousing and handling | Storage days, handling per unit |
| Hidden | Quality, rework, returns, scrap | Defect rate, cost of poor quality |
| Hidden | Expediting and premium freight, demurrage and detention | Delay frequency, port congestion |
| Hidden | Tooling, qualification, audits, supplier management | One-time and annual fixed costs |
| Hidden | Currency exposure, disruption risk, carbon cost | Volatility, probability, loss size, internal carbon price |

Value-added tax or GST is usually recoverable input tax, so it normally affects cash flow rather than TLC. Treatment varies by jurisdiction, so confirm it with tax advisors.

### Mathematical Formulation

The per-unit total landed cost is the sum of its components:

$$\text{TLC}_u = P + C_{\text{orig}} + C_{\text{frt}} + C_{\text{ins}} + C_{\text{duty}} + C_{\text{fees}} + C_{\text{dest}} + C_{\text{inv}} + C_{\text{qual}} + C_{\text{fix}} + C_{\text{risk}}$$

Annual TLC is $D \cdot \text{TLC}_u$ for annual demand $D$, provided all components are expressed per unit.

**Freight per unit.** For container shipments, divide the container rate by the units that fit:

$$C_{\text{frt}} = \frac{R_{\text{cont}}}{n}, \qquad n = \min\!\left(\left\lfloor \frac{\phi\, V_{\text{cont}}}{v_{\text{unit}}} \right\rfloor,\; \left\lfloor \frac{W_{\text{max}}}{w_{\text{unit}}} \right\rfloor\right)$$

Here $\phi$ is the usable-volume fraction, $V_{\text{cont}}$ the container volume, $v_{\text{unit}}$ the packed unit volume, $W_{\text{max}}$ the container weight limit, and $w_{\text{unit}}$ the packed unit weight. Air freight is charged on chargeable weight, the larger of actual weight and volumetric weight. A common volumetric divisor is 6,000 cm³ per kg, but carriers and modes differ.

**Insurance.** $C_{\text{ins}} = \iota \cdot V_{\text{ins}}$, where $\iota$ is the premium rate and $V_{\text{ins}}$ the insured value. Under Incoterms 2020, a seller-arranged policy covers at least 110% of the contract price.

**Duty.** For an ad valorem duty, $C_{\text{duty}} = r \cdot V_{\text{customs}}$. Specific duties (an amount per unit or kilogram) and additional duties add terms to the sum. The customs value basis varies by country. Some jurisdictions, such as the United States, use the transaction value excluding international freight and insurance (a FOB-type basis). Others, such as the European Union, include transport and insurance to the border (a CIF-type basis). Verify the basis with a customs broker.

**Inventory carrying cost.** With $h$ the annual holding rate (capital, storage, insurance, obsolescence), $V$ the unit value, $Q$ the shipment lot size, and $D$ annual demand, the per-unit costs are:

$$C_{\text{cycle}} = \frac{h\,V\,(Q/2)}{D}, \qquad C_{\text{safety}} = \frac{h\,V\,SS}{D}, \qquad C_{\text{pipe}} = \frac{c_{\text{cap}}\,V_{\text{own}}\,L_{\text{transit}}}{365}$$

Safety stock for a cycle service level with normal quantile $z$, mean daily demand $\bar{d}$, daily demand standard deviation $\sigma_d$, mean lead time $L$, and lead-time standard deviation $\sigma_L$ (both in days) is

$$SS = z\sqrt{L\,\sigma_d^2 + \bar{d}^{\,2}\sigma_L^2}$$

Pipeline stock is capital tied up in transit, valued at the amount the buyer owns during transit and charged only at the capital rate $c_{\text{cap}}$. Annual holding rates are commonly cited in the range of about 15–30%, but the right rate depends on the company's cost of capital and storage costs.

**Quality, one-time, and risk costs.**

$$C_{\text{qual}} = \delta\,(P + c_{\text{poor}}), \qquad C_{\text{fix}} = \frac{F}{T\cdot D}, \qquad C_{\text{risk}} = \frac{\sum_k p_k\,\ell_k}{D}$$

Here $\delta$ is the defect rate, $c_{\text{poor}}$ the handling and return cost per defect, $F$ a one-time cost (tooling, qualification) amortized over $T$ years, $p_k$ the annual probability of disruption event $k$, and $\ell_k$ its loss.

### Incoterms and Cost/Risk Transfer

Supplier quotes are not comparable until they are normalized to a common delivery basis. The Incoterms 2020 rules define where cost and risk pass from seller to buyer:

| Rule | Modes | Buyer's model must add from here |
| --- | --- | --- |
| EXW | Any | Origin pickup, export clearance, main freight, insurance, import, destination |
| FCA | Any | Main carriage onward; seller handles export clearance |
| FAS | Sea only | Loading, main freight, insurance, import, destination |
| FOB | Sea only | Main freight, insurance, import, destination |
| CFR | Sea only | Insurance, import clearance and duty, destination charges |
| CIF | Sea only | Import clearance and duty, destination charges (seller insures at minimum cover) |
| CPT | Any | Insurance, import clearance and duty, post-arrival costs (risk passes at first carrier) |
| CIP | Any | Import clearance and duty, post-arrival costs (seller insures with broader cover) |
| DAP | Any | Unloading, import clearance, duty |
| DPU | Any | Import clearance and duty (seller delivers and unloads) |
| DDP | Any | Little beyond the price; the seller's duty and freight are embedded in it |

A DDP price already contains freight and duty, so adding them again double-counts. An EXW price omits nearly everything, so omitting them understates TLC. Price and cost components must therefore be tagged with the Incoterm under which they were quoted.

### Duties, Taxes, and Trade Compliance

- **Classification.** Duty depends on the Harmonized System (HS) code assigned to the product. A wrong code gives a wrong duty rate and compliance risk.
- **Origin and preferences.** Free trade agreements can lower or eliminate duty, but only if the product meets the rules of origin and the paperwork is in order. Model preference eligibility as a condition, not an assumption.
- **Trade remedies and additional duties.** Anti-dumping, countervailing, and other special duties can apply on top of the standard rate.
- **Valuation and relief.** Valuation methods, duty drawback (refunds on re-exports), bonded warehouses, and free trade zones change the timing or amount of duty.
- **Fees.** Customs processing fees, port fees, and brokerage vary by country and are often ad valorem with minimums and maximums. Confirm current schedules.
- **Volatility.** Tariff and trade-remedy regimes change frequently. Store rates as effective-dated, versioned parameters with scenario overrides, and treat any rate in an example as illustrative.

### Inventory and Working-Capital Effects

Distance and variability raise inventory in three ways:

1. **Cycle stock** grows with shipment lot size. Long, expensive lanes favor large lots.
2. **Safety stock** grows with lead time $L$ and, more sharply, with lead-time variability $\sigma_L$, because $\sigma_L$ enters through $\bar{d}^{\,2}\sigma_L^2$.
3. **Pipeline stock** is capital tied up in transit and grows with transit days.

Payment terms matter as well. Paying at shipment for a 30-day ocean trip finances the goods for the whole transit, while paying 45 days after receipt turns the supplier into a source of financing. Model the net days financed times the capital rate as an additional cost or credit.

### Model Architecture for Tiered Supply Chains

A TLC engine takes a scenario defined by SKU, origin, lane, mode, destination, Incoterm, and period, and returns itemized costs.

```mermaid
flowchart TD
    A["Define scope: SKU, origin, lane, mode, destination"] --> B["Normalize quotes to common Incoterm basis"]
    B --> C["Compute transport and handling cost per unit"]
    C --> D["Classify goods and apply duties and fees"]
    D --> E["Add inventory and working-capital costs"]
    E --> F["Add quality, one-time, and risk costs"]
    F --> G["Total landed cost per unit and per year"]
    G --> H["Run scenarios and breakeven analysis"]
    H --> I{"Ranking stable across scenarios?"}
    I -->|"Yes"| J["Feed costs into network optimization model"]
    I -->|"No"| K["Revisit assumptions or hedge exposure"]
    K --> B
```

**Multi-tier cost roll-up.** When a product is assembled from components sourced through several tiers, landed cost accumulates node by node. The landed cost of product $p$ at node $n$ is

$$\text{TLC}_{p,n} = \sum_{k}\beta_{kp}\,\text{TLC}_{k,n} + C^{\text{conv}}_{p,n}$$

where $\beta_{kp}$ is the quantity of component $k$ per unit of $p$, $\text{TLC}_{k,n}$ is the landed cost of that component delivered to node $n$, and $C^{\text{conv}}_{p,n}$ is the conversion cost. Several tier-specific points follow:

- Components that cross borders more than once can incur duty at each crossing, unless drawback or bonded processing applies.
- Country of origin for the finished good depends on where substantial transformation occurs, so Tier-2 sourcing choices can change duty on the final product.
- Intercompany transfer prices affect customs value and must be consistent between the tax, customs, and cost models.
- Visibility into Tier-2 and Tier-3 costs is often partial. Document which costs are quoted, estimated, or assumed, and flag low-confidence inputs.

**Link to network optimization.** In a network design model with continuous flow variables and binary open/close decisions, TLC provides the arc and node cost coefficients. Costs linear in flow (freight per unit, ad valorem duty) become per-unit arc costs. Costs fixed per facility or lane become fixed charges on binary variables. Costs that are nonlinear in the decision (safety stock rises with the square root of variance) are usually pre-computed per lane or piecewise-linearized. [Inference] The accuracy of this approximation depends on how much flow volumes change across candidate designs.

### Worked Example

A buyer needs 120,000 units per year and compares three sources: offshore, nearshore, and onshore. All figures are illustrative currency units. Mean daily demand is $120000/365 = 328.8$ units, $\sigma_d = 66$ units per day, $z = 1.645$ (95% cycle service level), the annual holding rate on on-hand stock is 20%, the capital rate for in-transit stock is 10%, handling per defect is 0.50, and one-time costs are amortized over 3 years. Customs value is assumed equal to the invoice price.

| Input | Offshore | Nearshore | Onshore |
| --- | --- | --- | --- |
| Unit price | 8.00 | 8.90 | 9.60 |
| Origin charges | 0.10 | 0.05 | 0.00 |
| Freight | 0.55 | 0.30 | 0.12 |
| Insurance (% of price) | 0.3% | 0.2% | 0.1% |
| Duty rate | 7.5% | 0% | 0% |
| Brokerage and port fees | 0.12 | 0.05 | 0.00 |
| Destination delivery | 0.15 | 0.05 | 0.00 |
| Lead time (mean, std dev, days) | 40, 6 | 12, 2 | 5, 1 |
| Transit days | 32 | 5 | 2 |
| Shipment lot size | 10,000 | 4,000 | 2,000 |
| Defect rate | 2.0% | 1.0% | 0.5% |
| One-time cost | 90,000 | 60,000 | 0 |

**Example**

```python
import math, copy

D = 120_000; d = D / 365; sigma_d = 66; z = 1.645
h_total, h_cap, quality_handling, years = 0.20, 0.10, 0.50, 3

base = {
 "Offshore":  dict(P=8.00, origin=0.10, freight=0.55, ins=0.003, duty=0.075, fees=0.12, dest=0.15,
                   L=40, sigL=6, transit=32, Q=10_000, defect=0.02,  onetime=90_000),
 "Nearshore": dict(P=8.90, origin=0.05, freight=0.30, ins=0.002, duty=0.0,   fees=0.05, dest=0.05,
                   L=12, sigL=2, transit=5,  Q=4_000,  defect=0.01,  onetime=60_000),
 "Onshore":   dict(P=9.60, origin=0.0,  freight=0.12, ins=0.001, duty=0.0,   fees=0.0,  dest=0.0,
                   L=5,  sigL=1, transit=2,  Q=2_000,  defect=0.005, onetime=0),
}

def tlc(o):
    ins = o["ins"] * o["P"]
    duty = o["duty"] * o["P"]                      # customs value = invoice price
    direct = o["P"] + o["origin"] + o["freight"] + ins + duty + o["fees"] + o["dest"]
    SS = z * math.sqrt(o["L"] * sigma_d**2 + d**2 * o["sigL"]**2)
    cycle  = h_total * direct * (o["Q"] / 2) / D
    safety = h_total * direct * SS / D
    pipe   = h_cap * (o["P"] + o["origin"]) * o["transit"] / 365
    qual   = o["defect"] * (o["P"] + quality_handling)
    tool   = o["onetime"] / years / D
    return dict(direct=direct, SS=SS, cycle=cycle, safety=safety, pipe=pipe,
                qual=qual, tool=tool,
                total=direct + cycle + safety + pipe + qual + tool)

res = {k: tlc(v) for k, v in base.items()}

def scenario(change):
    out = {}
    for k, v in base.items():
        o = copy.deepcopy(v); change(k, o); out[k] = tlc(o)["total"]
    return out

def bisect(fn, lo, hi, n=200):
    for _ in range(n):
        mid = (lo + hi) / 2
        lo, hi = (lo, mid) if fn(lo) * fn(mid) <= 0 else (mid, hi)
    return (lo + hi) / 2

gap = lambda mod: tlc({**base["Offshore"], **mod})["total"] - res["Nearshore"]["total"]
duty_breakeven = bisect(lambda r: gap({"duty": r}), -0.5, 1.0)
```

**Output**

Per-unit landed cost build-up (components may not sum exactly because of rounding):

| Component | Offshore | Nearshore | Onshore |
| --- | --- | --- | --- |
| Purchase price | 8.000 | 8.900 | 9.600 |
| Origin charges | 0.100 | 0.050 | 0.000 |
| Freight | 0.550 | 0.300 | 0.120 |
| Insurance | 0.024 | 0.018 | 0.010 |
| Duty | 0.600 | 0.000 | 0.000 |
| Fees and destination delivery | 0.270 | 0.100 | 0.000 |
| **Direct landed cost** | **9.544** | **9.368** | **9.730** |
| Cycle stock carrying | 0.080 | 0.031 | 0.016 |
| Safety stock carrying | 0.053 | 0.018 | 0.010 |
| Pipeline carrying | 0.071 | 0.012 | 0.005 |
| Quality cost | 0.170 | 0.094 | 0.051 |
| Tooling and qualification | 0.250 | 0.167 | 0.000 |
| **Total landed cost** | **10.167** | **9.690** | **9.811** |
| Safety stock (units) | 3,317 | 1,145 | 593 |
| Annual TLC (currency units) | 1,220,077 | 1,162,780 | 1,177,343 |
| TLC as multiple of price | 1.271 | 1.089 | 1.022 |

The offshore source has the lowest price but the highest landed cost. The nearshore source is cheapest overall, saving about 57,300 per year against offshore and about 14,600 against onshore.

(svg_diagram) below shows the cost added on top of purchase price.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" font-family="Arial, Helvetica, sans-serif">
<rect width="640" height="420" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Landed Cost Build-Up Above Purchase Price (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="80" y1="314" x2="460" y2="314" />
<line x1="80" y1="258" x2="460" y2="258" />
<line x1="80" y1="202" x2="460" y2="202" />
<line x1="80" y1="146" x2="460" y2="146" />
<line x1="80" y1="90" x2="460" y2="90" />
</g>
<line x1="80" y1="370" x2="460" y2="370" stroke="#444444" stroke-width="1.5" />
<line x1="80" y1="370" x2="80" y2="90" stroke="#444444" stroke-width="1.5" />
<g font-size="11" fill="#444444" text-anchor="end">
<text x="72" y="374">0.0</text>
<text x="72" y="318">0.5</text>
<text x="72" y="262">1.0</text>
<text x="72" y="206">1.5</text>
<text x="72" y="150">2.0</text>
<text x="72" y="94">2.5</text>
</g>
<text x="18" y="230" text-anchor="middle" font-size="12" fill="#444444" transform="rotate(-90 18 230)">Cost above purchase price (per unit)</text>
<g>
<rect x="110" y="264.3" width="80" height="105.7" fill="#6baed6" />
<rect x="110" y="197.1" width="80" height="67.2" fill="#e6550d" />
<rect x="110" y="174.3" width="80" height="22.8" fill="#74c476" />
<rect x="110" y="127.3" width="80" height="47.0" fill="#9e9ac8" />
<rect x="230" y="317.6" width="80" height="52.4" fill="#6baed6" />
<rect x="230" y="310.7" width="80" height="6.9" fill="#74c476" />
<rect x="230" y="281.5" width="80" height="29.2" fill="#9e9ac8" />
<rect x="350" y="355.5" width="80" height="14.5" fill="#6baed6" />
<rect x="350" y="352.0" width="80" height="3.5" fill="#74c476" />
<rect x="350" y="346.3" width="80" height="5.7" fill="#9e9ac8" />
</g>
<g font-size="12" font-weight="bold" fill="#222222" text-anchor="middle">
<text x="150" y="120">+2.17</text>
<text x="270" y="275">+0.79</text>
<text x="390" y="340">+0.21</text>
</g>
<g font-size="12" font-weight="bold" fill="#222222" text-anchor="middle">
<text x="150" y="388">Offshore</text>
<text x="270" y="388">Nearshore</text>
<text x="390" y="388">Onshore</text>
</g>
<g font-size="10" fill="#555555" text-anchor="middle">
<text x="150" y="402">price 8.00, TLC 10.17</text>
<text x="270" y="402">price 8.90, TLC 9.69</text>
<text x="390" y="402">price 9.60, TLC 9.81</text>
</g>
<rect x="470" y="96" width="12" height="12" fill="#6baed6" />
<text x="488" y="106" font-size="11" fill="#222222">Logistics and fees</text>
<rect x="470" y="120" width="12" height="12" fill="#e6550d" />
<text x="488" y="130" font-size="11" fill="#222222">Duty</text>
<rect x="470" y="144" width="12" height="12" fill="#74c476" />
<text x="488" y="154" font-size="11" fill="#222222">Inventory carrying</text>
<rect x="470" y="168" width="12" height="12" fill="#9e9ac8" />
<text x="488" y="178" font-size="11" fill="#222222">Quality and tooling</text>
<text x="470" y="214" font-size="10" fill="#555555">Price ranks Offshore first;</text>
<text x="470" y="228" font-size="10" fill="#555555">TLC ranks Nearshore first.</text>
</svg>

**Scenario and breakeven results** (per-unit TLC):

| Scenario | Offshore | Nearshore | Onshore | Lowest cost |
| --- | --- | --- | --- | --- |
| Base case | 10.167 | 9.690 | 9.811 | Nearshore |
| Offshore freight × 2.5 | 11.004 | 9.690 | 9.811 | Nearshore |
| Freight × 2.5 on all lanes | 11.004 | 10.142 | 9.992 | Onshore |
| Offshore duty at 25% | 11.587 | 9.690 | 9.811 | Nearshore |
| Offshore duty at 0% | 9.559 | 9.690 | 9.811 | Offshore |
| Offshore lead-time std dev doubled | 10.218 | 9.690 | 9.811 | Nearshore |

- The offshore option ties with nearshore at a duty rate of about 1.6%, with all other inputs unchanged. Removing the duty entirely makes offshore cheapest, so duty is the decisive input in this example.
- Offshore freight would need to fall from 0.55 to about 0.08 per unit to tie at the 7.5% duty rate, which makes freight an unrealistic lever here.
- A broad freight increase (× 2.5 on every lane) flips the ranking to onshore, because onshore has the smallest freight and inventory exposure.
- The onshore-versus-nearshore gap is only about 0.12 per unit (roughly 1.3%). [Inference] A gap that small may be within the uncertainty of the inputs, so confirm with ranges before committing.

### Data Sources and Governance

- **Prices and terms:** supplier quotes with Incoterm, currency, validity date, and payment terms.
- **Freight:** contract rates, spot benchmarks, carrier tariffs, and 3PL invoices, including surcharges.
- **Duties:** official tariff schedules by HS code and origin, with effective dates, validated by a customs broker.
- **Inventory parameters:** demand variability from sales history, lead-time variability from actual receipts, holding rate from finance.
- **Quality and risk:** supplier scorecards, claims history, disruption records.
- **Variance analysis:** compare modeled TLC against actual invoices and ERP landed-cost postings each period, and recalibrate inputs that drift.
- **Accounting versus economics:** inventory accounting standards typically capitalize purchase price, non-recoverable import duties and taxes, transport, and handling. They exclude holding, quality, and risk costs, which economic TLC includes. Keep both views and label which one a number represents.

### Common Pitfalls

| Pitfall | Consequence and remedy |
| --- | --- |
| Comparing quotes on different Incoterms | Systematic bias; normalize to a common basis |
| Double-counting freight or duty embedded in DDP/CIF prices | Overstated cost; tag price components |
| Using list tariff rates without checking origin and classification | Wrong duty; validate HS code and preference eligibility |
| Ignoring lead-time variability | Understated safety stock; use $\sigma_L$ from actual data |
| Averaging freight over varying container utilization | Misstated unit freight; model units per container |
| Treating one-time costs as zero | Understated cost for new sources; amortize over a realistic horizon |
| Static rates in a volatile environment | Stale decisions; use effective-dated parameters and scenarios |
| Reporting a single point estimate | False precision; report ranges and breakevens |
| Omitting risk and compliance cost | Biased toward fragile or high-risk sources; include expected loss where it can be estimated |

**Conclusion**

Total landed cost modeling replaces price comparison with a full cost build-up: price, logistics, trade, inventory, quality, and risk, all on a common delivery basis. In the example, the lowest-price source had the highest landed cost, and duty and lead-time effects, not freight, decided the ranking. The most useful outputs are the ranking together with its breakeven points and scenario behavior. Feed validated per-unit and fixed costs into the network optimization model, and refresh them as rates, lead times, and volumes change.

**Related Topics**

- Incoterms selection and risk allocation
- Harmonized System classification, rules of origin, and free trade agreements
- Customs valuation, duty drawback, and bonded or free-trade-zone strategies
- Safety stock and service-level optimization
- Freight rate benchmarking and container utilization modeling
- Supplier risk scoring and expected disruption cost
- Scenario analysis, Monte Carlo simulation, and tornado diagrams
- Network design optimization with landed-cost arc coefficients
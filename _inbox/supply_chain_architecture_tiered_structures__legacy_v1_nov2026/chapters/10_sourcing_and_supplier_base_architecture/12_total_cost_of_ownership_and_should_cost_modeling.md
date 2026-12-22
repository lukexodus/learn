## Total Cost of Ownership and Should Cost Modeling


### Overview

**Total Cost of Ownership (TCO)** is a structured estimate of all costs a buyer incurs to acquire, use, and dispose of a good or service over its relevant lifecycle, from the first inquiry to end-of-life. It exists because the purchase price is only one visible part of what a sourcing decision costs. Logistics, inventory, quality failures, administration, risk, financing, and disposal can outweigh a small price advantage.

**Should Cost Modeling** (also called cost breakdown analysis, clean-sheet costing, or bottom-up costing) is a method for estimating what a product or service *ought* to cost, given its design, materials, manufacturing process, labor, overhead, and a reasonable margin. It is built from first principles, independent of the supplier's quote.

The two methods answer different questions:

| Question | Method |
| --- | --- |
| "What does it really cost us to buy and use this from supplier X rather than supplier Y?" | TCO |
| "What should this part cost the supplier to make, and therefore what price is fair?" | Should Cost |
| "Where is the gap between a quote and a fair price, and what drives it?" | Should Cost, compared against the quote |
| "How do alternative sourcing configurations compare, including risk and location?" | TCO, using should-cost outputs as inputs |

Used together, should-cost modeling informs the *price* element of TCO and strengthens negotiation, while TCO places that price in the context of the complete cost of supply.

### Context: Tiered Supply Structures

In a **tiered supply structure**, **Tier-1** suppliers sell directly to the buying organization (the OEM or brand owner), **Tier-2** suppliers sell to Tier-1 firms, and **Tier-3 and deeper** tiers provide raw materials and basic processing. Cost modeling interacts with tiers in several ways:

- **The Tier-1 price embeds lower-tier costs.** A Tier-1 quote contains the cost of Tier-2 and Tier-3 inputs plus the Tier-1 supplier's own value added and margin. Should-cost models therefore decompose a Tier-1 price into material (often purchased from lower tiers), conversion, overhead, and margin.
- **Raw-material indexation reaches down the chain.** Commodity-driven inputs (steel, aluminum, resin, copper, rare earths) are typically bought at the lowest tiers. A buyer with a should-cost model can verify whether a Tier-1 price adjustment reflects genuine commodity movement.
- **Directed (nominated) buying.** Where an OEM nominates a Tier-2 supplier for a Tier-1, should-cost analysis at the Tier-2 level lets the OEM negotiate the sub-tier price once and flow it through, avoiding stacked margins.
- **Margin stacking.** Each tier adds overhead and profit. Should-cost modeling quantifies the cumulative markup, which can inform decisions about whether to buy a sub-component directly, to consign it to a Tier-1 supplier, or to insource.
- **Visibility limits.** The buyer rarely has contractual access to Tier-2 and Tier-3 cost data, so should-cost estimates at those levels depend on public data, benchmarks, and supplier disclosures, with larger uncertainty.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Total Cost of Ownership (TCO) | Full lifecycle cost of acquiring, using, and disposing of a purchase |
| Acquisition cost | Costs incurred before and at purchase: price, qualification, tooling, logistics, duties |
| Ownership (usage) cost | Costs during use: inventory, quality, maintenance, energy, training, administration |
| Post-ownership (end-of-life) cost | Disposal, recycling, decommissioning, and residual value |
| Landed cost | Price plus transport, insurance, duties, taxes, and handling to deliver to a defined location |
| Total Landed Cost (TLC) | A subset of TCO covering only costs to get goods to the buyer's dock |
| Should Cost | A bottom-up estimate of fair cost based on how the item is made |
| Clean-sheet costing | Should cost built from scratch for a defined best-practice process, ignoring the supplier's actual setup |
| Cost breakdown (cost transparency) | Supplier-provided detail of material, labor, overhead, and margin |
| Fact-based negotiation | Using cost models to structure negotiation around cost drivers rather than price positions |
| Direct material | Raw materials and purchased components that become part of the product |
| Direct labor | Labor applied directly to making the product |
| Manufacturing overhead | Indirect production costs: equipment depreciation, energy, tooling wear, supervision, facility |
| SG&A | Selling, general, and administrative expenses |
| Cost driver | A variable that causes cost to change (weight, cycle time, scrap rate, wage rate) |
| Learning curve (experience curve) | The decline in unit cost as cumulative volume doubles |
| Cost index / indexation | A formula linking price to a published input-cost index |
| Net Present Value (NPV) | Value today of future cash flows discounted at a chosen rate |
| Price Variance | Difference between a quote and a benchmark or should-cost value |
| Open-book costing | Contractual arrangement in which a supplier discloses actual cost data to the buyer |

### Part A: Total Cost of Ownership

#### Purpose and Decision Contexts

TCO is used for:

1. **Supplier and location selection** (domestic versus offshore, one supplier versus several).
2. **Make-versus-buy and insource-versus-outsource** decisions.
3. **Capital equipment and long-life purchases**, where operating and maintenance cost dominate.
4. **Evaluating bids** where the lowest price may not be the lowest cost.
5. **Incentive and contract design**, such as pricing with shared savings.
6. **Strategic sourcing business cases**, where savings must be defended against hidden costs.

#### The TCO Cost Structure

TCO elements are commonly grouped into the lifecycle stages below. The exact set depends on the category and the decision.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 420" width="980" height="420" role="img">
<title>TCO Cost Structure Iceberg (svg_diagram)</title>
<rect x="0" y="0" width="980" height="420" rx="8" fill="#ffffff" stroke="#cbd5e1" />
<text x="490" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">TCO Cost Structure Iceberg (svg_diagram)</text>
<rect x="30" y="50" width="920" height="2" fill="#475569" />
<text x="40" y="45" font-family="Arial, sans-serif" font-size="11" fill="#475569">Visible in the quote</text>
<polygon points="330,60 530,60 560,130 300,130" fill="#1d4ed8" stroke="#1e3a8a" />
<text x="430" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff">Purchase price</text>
<rect x="30" y="140" width="920" height="2" fill="#475569" />
<text x="40" y="155" font-family="Arial, sans-serif" font-size="11" fill="#475569">Hidden beneath the surface</text>
<polygon points="260,150 600,150 700,250 160,250" fill="#60a5fa" stroke="#1e3a8a" />
<text x="430" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Logistics, duties, insurance</text>
<text x="430" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Inventory holding, cost of quality</text>
<text x="430" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Administration, tooling, qualification</text>
<polygon points="160,256 700,256 820,380 60,380" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="430" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Risk cost, supplier-management effort, financing cost</text>
<text x="430" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Change and engineering cost, compliance and ESG cost</text>
<text x="430" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Maintenance, energy, downtime (for durable goods)</text>
<text x="430" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">Disposal, recycling, residual value</text>
<text x="490" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#334155">Relative proportions vary widely by category; diagram is conceptual only.</text>
</svg>

| Stage | Cost elements |
| --- | --- |
| Pre-purchase | Market research, supplier search and qualification, audits, sample testing, sourcing event cost |
| Acquisition | Unit price, tooling and setup, packaging, freight, insurance, customs duties, tariffs, taxes (where not recoverable), brokerage, port and handling fees |
| Inventory and supply chain | Pipeline inventory, safety stock, warehousing, obsolescence, shrinkage, financing cost of working capital |
| Quality | Incoming inspection, rework, scrap, returns, warranty, field failures, recall exposure |
| Operations and usage | Installation, training, energy, consumables, maintenance, spare parts, downtime |
| Administration | Order processing, invoice handling, supplier management, communication, travel, dispute resolution |
| Risk | Expected disruption cost, currency exposure, price volatility, compliance and reputational risk |
| Change and development | Engineering changes, design adaptation, supplier development investment |
| End of life | Disposal, recycling, decommissioning, take-back obligations, minus residual value |

**Key Points**

- Not every element applies to every decision. A TCO model should include the elements that **differ materially between alternatives** and that can be estimated credibly.
- Costs that are identical across options can be omitted from a comparative TCO, because they do not change the ranking.
- Intangible factors (relationship quality, innovation) are usually scored separately in a multi-criteria model rather than forced into dollar figures.

#### General Formula

For a per-unit comparison:

$$TCO_{unit} = P + L + D + H + Q + A + T + K + F - V$$

where:

- $P$ = purchase price
- $L$ = logistics (freight, insurance, handling)
- $D$ = duties, tariffs, and non-recoverable taxes
- $H$ = inventory holding cost (pipeline and safety stock)
- $Q$ = cost of quality (inspection, rework, scrap, warranty)
- $A$ = administration and transaction cost
- $T$ = tooling, setup, and qualification cost amortized per unit
- $K$ = expected risk cost (probability-weighted)
- $F$ = financing cost (payment terms effect)
- $V$ = value offsets (rebates, residual value, early-payment discounts)

For lifecycle decisions with cash flows across time, use discounted cash flow:

$$TCO_{NPV} = C_0 + \sum_{t=1}^{T} \frac{C_t}{(1+r)^t} - \frac{R_T}{(1+r)^T}$$

where $C_0$ is the initial cost, $C_t$ is the operating and maintenance cost in year $t$, $R_T$ is the residual value at the end of life, and $r$ is the discount rate.

#### Estimating Key Elements

**Inventory holding cost.** Holding cost per unit-year is typically unit value times a holding rate $h$ (capital cost, storage, insurance, obsolescence, handling). Pipeline inventory equals daily demand times transit lead time. Safety stock against demand and lead-time variability is:

$$SS = z\sqrt{LT\,\sigma_d^2 + d^2\sigma_{LT}^2}$$

where $z$ is the service-level factor, $LT$ is mean lead time, $\sigma_d$ is demand standard deviation per day, $d$ is mean daily demand, and $\sigma_{LT}$ is the standard deviation of lead time.

**Cost of quality.** Quality cost can be estimated from defect rates:

$$Q = f_{def} \times (c_{insp} + c_{rework} + c_{return} + c_{warranty})$$

where $f_{def}$ is the defect fraction and the cost terms are per-defect costs. A prevention-appraisal-failure view (the classic cost of quality model) is also common.

**Financing cost of payment terms.** Longer payment terms reduce working-capital cost. The annual cost of capital applied to the payable days is:

$$F = P \times r_w \times \frac{\text{payment days}}{365}$$

where $r_w$ is the buyer's working-capital rate. A longer payment term yields a lower $F$ (or a financing benefit).

**Currency exposure.** For foreign-currency pricing, the expected cost includes exchange-rate volatility and hedging cost. A simple risk-adjusted view adds a hedge cost or a buffer based on historical volatility.

**Expected risk cost.**

$$K = \sum_i p_i \times L_i$$

where $p_i$ is the annual probability of risk event $i$ (supplier failure, port disruption, geopolitical event) and $L_i$ is the loss if it occurs. These probabilities are usually judgment-based, and this is the least reliable element of a TCO, so it is normally varied in sensitivity analysis.

#### Worked Example: Domestic versus Offshore Supplier

**Setup (illustrative, 100,000 units per year):**

| Parameter | Domestic supplier | Offshore supplier |
| --- | --- | --- |
| Unit price | $12.40 | $9.60 |
| Freight and insurance per unit | $0.30 | $0.85 |
| Duties and fees per unit | $0.00 | $0.58 |
| Mean lead time | 5 days | 45 days |
| Lead-time std. dev. | 0.5 days | 8 days |
| Defect rate | 0.5% | 2.0% |
| Cost per defect (all-in) | $40 | $55 |
| Daily demand $d$ | 274 units | 274 units |
| Daily demand std. dev. $\sigma_d$ | 55 | 55 |
| Holding rate | 20% per year | 20% per year |
| Admin cost per order, orders per year | $80, 52 | $150, 12 |
| Tooling amortized per unit | $0.05 | $0.18 |
| Expected risk cost per unit | $0.10 | $0.40 |

**Step 1: Safety stock and pipeline inventory** ($z = 1.65$).

Domestic: $SS = 1.65\sqrt{5(55)^2 + 274^2 (0.5)^2} = 1.65\sqrt{15{,}125 + 18{,}769} \approx 1.65 \times 184.1 \approx 304$ units. Pipeline $= 274 \times 5 = 1{,}370$ units. Total inventory $\approx 1{,}674$ units.

Offshore: $SS = 1.65\sqrt{45(55)^2 + 274^2(8)^2} = 1.65\sqrt{136{,}125 + 4{,}805{,}000} \approx 1.65 \times 2{,}223 \approx 3{,}668$ units. Pipeline $= 274 \times 45 = 12{,}330$ units. Total inventory $\approx 15{,}998$ units.

**Step 2: Inventory holding cost per unit.**

Annual holding cost per unit-year $= \text{unit price} \times 0.20$.

Domestic: $1{,}674 \times 12.40 \times 0.20 = \$4{,}152$ per year, or about $0.04 per unit on 100,000 units.

Offshore: $15{,}998 \times 9.60 \times 0.20 = \$30{,}716$ per year, or about $0.31 per unit.

**Step 3: Cost of quality per unit.**

Domestic: $0.005 \times 40 = \$0.20$. Offshore: $0.02 \times 55 = \$1.10$.

**Step 4: Administration per unit.**

Domestic: $(80 \times 52) / 100{,}000 = \$0.04$. Offshore: $(150 \times 12) / 100{,}000 = \$0.02$.

**Step 5: Aggregate TCO per unit.**

| Cost element | Domestic | Offshore |
| --- | --- | --- |
| Purchase price | $12.40 | $9.60 |
| Freight and insurance | $0.30 | $0.85 |
| Duties and fees | $0.00 | $0.58 |
| Inventory holding | $0.04 | $0.31 |
| Cost of quality | $0.20 | $1.10 |
| Administration | $0.04 | $0.02 |
| Tooling (amortized) | $0.05 | $0.18 |
| Expected risk cost | $0.10 | $0.40 |
| **TCO per unit** | **$13.13** | **$13.04** |

**Output**

The offshore option has a 22.6% lower unit price but only about a 0.7% lower TCO. The advantage of $0.09 per unit (about $9,000 per year at this volume) is small enough to be overturned by modest changes in defect rate, freight, or risk cost. The decision therefore depends on sensitivity analysis and strategic factors, and the unit-price comparison alone would have been misleading. Numbers are illustrative.

#### Python Implementation

```python
import math

def safety_stock(z, lt, sigma_d, d, sigma_lt):
    return z * math.sqrt(lt * sigma_d**2 + (d**2) * sigma_lt**2)

def tco_per_unit(s, volume, z=1.65, hold_rate=0.20):
    ss = safety_stock(z, s["lt"], s["sigma_d"], s["d"], s["sigma_lt"])
    pipeline = s["d"] * s["lt"]
    holding = (ss + pipeline) * s["price"] * hold_rate / volume
    quality = s["defect_rate"] * s["cost_per_defect"]
    admin = s["order_cost"] * s["orders"] / volume
    parts = {
        "price": s["price"],
        "freight": s["freight"],
        "duties": s["duties"],
        "holding": holding,
        "quality": quality,
        "admin": admin,
        "tooling": s["tooling"],
        "risk": s["risk"],
    }
    return parts, sum(parts.values())

VOLUME = 100_000
suppliers = {
    "Domestic": dict(price=12.40, freight=0.30, duties=0.00, lt=5, sigma_lt=0.5,
                     defect_rate=0.005, cost_per_defect=40, d=274, sigma_d=55,
                     order_cost=80, orders=52, tooling=0.05, risk=0.10),
    "Offshore": dict(price=9.60, freight=0.85, duties=0.58, lt=45, sigma_lt=8,
                     defect_rate=0.02, cost_per_defect=55, d=274, sigma_d=55,
                     order_cost=150, orders=12, tooling=0.18, risk=0.40),
}

for name, s in suppliers.items():
    parts, total = tco_per_unit(s, VOLUME)
    detail = ", ".join(f"{k}={v:.2f}" for k, v in parts.items())
    print(f"{name:<9} TCO=${total:.2f}  ({detail})")
```

**Output**

```text
Domestic  TCO=$13.13  (price=12.40, freight=0.30, duties=0.00, holding=0.04, quality=0.20, admin=0.04, tooling=0.05, risk=0.10)
Offshore  TCO=$13.04  (price=9.60, freight=0.85, duties=0.58, holding=0.31, quality=1.10, admin=0.02, tooling=0.18, risk=0.40)
```

#### Sensitivity Analysis

TCO results should be tested against uncertain inputs. A tornado-style table shows which assumptions flip the decision.

| Variable changed (offshore) | Change | Offshore TCO | Offshore vs domestic ($13.13) |
| --- | --- | --- | --- |
| Base case | None | $13.04 | -$0.09 (offshore cheaper) |
| Defect rate | 2.0% to 3.0% | $13.59 | +$0.46 (domestic cheaper) |
| Freight | +30% | $13.30 | +$0.17 (domestic cheaper) |
| Risk cost | doubled | $13.44 | +$0.31 (domestic cheaper) |
| Lead-time std. dev. | 8 to 4 days | about $12.97 | -$0.16 (offshore cheaper) |
| Offshore price | -$0.40 | $12.64 | -$0.49 (offshore cheaper) |

**Output**

The ranking is fragile: a one-point change in the offshore defect rate, or a 30% freight increase, reverses the conclusion. This finding is itself useful, since it tells the buyer which uncertainties to investigate before committing.

A **break-even analysis** can find the price at which two options have equal TCO:

$$P^*_{B} = P_B - \left(TCO_B - TCO_A\right)$$

Using the example, the offshore price would need to fall by only $0.09 to match the domestic TCO at the base case if all other terms hold, which also reveals how little room the offshore option has.

#### TCO for Capital Equipment and Long-Life Assets

For equipment, operating costs dominate. A lifecycle cost view uses NPV:

**Example:** Two machines each produce the same output over a 10-year life, with a 9% discount rate.

| Item | Machine X | Machine Y |
| --- | --- | --- |
| Purchase and installation | $500,000 | $650,000 |
| Annual energy | $60,000 | $38,000 |
| Annual maintenance | $40,000 | $28,000 |
| Annual downtime cost | $30,000 | $15,000 |
| Residual value (year 10) | $40,000 | $60,000 |

Annual operating cost: X = $130,000; Y = $81,000.

The 10-year annuity factor at 9% is $\frac{1 - 1.09^{-10}}{0.09} \approx 6.4177$. The residual discount factor is $1.09^{-10} \approx 0.4224$.

$$TCO_X = 500{,}000 + 130{,}000 \times 6.4177 - 40{,}000 \times 0.4224 \approx 500{,}000 + 834{,}301 - 16{,}896 = \$1{,}317{,}405$$



$$TCO_Y = 650{,}000 + 81{,}000 \times 6.4177 - 60{,}000 \times 0.4224 \approx 650{,}000 + 519{,}834 - 25{,}344 = \$1{,}144{,}490$$

**Output**

Machine Y costs $150,000 more to buy but has a lifecycle cost about $172,900 lower. The apparent cheaper purchase (Machine X) is the more expensive ownership choice under these assumptions.

#### TCO Model Architecture

```mermaid
flowchart TD
    A[Define decision and alternatives] --> B[Select cost elements that differ materially]
    B --> C[Collect data: quotes, ERP, logistics, quality, risk]
    C --> D[Normalize: units, currency, time basis, volume]
    D --> E[Compute TCO per alternative]
    E --> F[Sensitivity and scenario analysis]
    F --> G{Ranking stable?}
    G -- No --> H[Refine key uncertain inputs]
    H --> C
    G -- Yes --> I[Combine with qualitative criteria]
    I --> J[Decision and documentation]
    J --> K[Track actual costs and update model]
```

### Part B: Should Cost Modeling

#### Purpose

Should-cost modeling gives the buyer an independent view of fair cost and price. Typical uses:

1. **Negotiation preparation:** to identify which cost lines in a quote are inflated, and to support discussion with evidence.
2. **Quote validation:** to flag outliers when only one supplier is available or competition is weak.
3. **Design-to-cost:** to show engineers how design choices (material, tolerances, geometry) drive cost.
4. **Make-versus-buy:** to estimate internal production cost against outside price.
5. **New supplier or new technology assessment:** where historical price data does not exist.
6. **Indexation and contract mechanisms:** to build cost-based price formulas.

#### Should-Cost Structure

A should-cost model decomposes price into elements:

$$\text{Price} = M + C + O + S + G + \Pi + X$$

where $M$ = material cost (including scrap), $C$ = conversion cost (labor and machine), $O$ = manufacturing overhead not already in conversion, $S$ = SG&A, $G$ = tooling and amortized capital, $\Pi$ = profit margin, and $X$ = logistics, packaging, and other terms.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 360" width="960" height="360" role="img">
<title>Should-Cost Price Build-Up (svg_diagram)</title>
<rect x="0" y="0" width="960" height="360" rx="8" fill="#ffffff" stroke="#cbd5e1" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#0f172a">Should-Cost Price Build-Up (svg_diagram)</text>
<rect x="40" y="70" width="140" height="220" fill="#1d4ed8" stroke="#1e3a8a" />
<text x="110" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Material</text>
<text x="110" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">incl. scrap</text>
<rect x="190" y="130" width="130" height="160" fill="#3b82f6" stroke="#1e3a8a" />
<text x="255" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Conversion</text>
<text x="255" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#ffffff">labor + machine</text>
<rect x="330" y="190" width="110" height="100" fill="#60a5fa" stroke="#1e3a8a" />
<text x="385" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Overhead</text>
<rect x="450" y="225" width="100" height="65" fill="#93c5fd" stroke="#1e3a8a" />
<text x="500" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Tooling</text>
<rect x="560" y="235" width="90" height="55" fill="#bfdbfe" stroke="#1e3a8a" />
<text x="605" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">SG&amp;A</text>
<rect x="660" y="245" width="90" height="45" fill="#dbeafe" stroke="#1e3a8a" />
<text x="705" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Profit</text>
<rect x="760" y="250" width="100" height="40" fill="#e0e7ff" stroke="#1e3a8a" />
<text x="810" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#0f172a">Logistics</text>
<line x1="40" y1="300" x2="860" y2="300" stroke="#475569" />
<text x="450" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#334155">Bars show how each element contributes to the total price; proportions are conceptual, not data.</text>
<text x="450" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#334155">Stacked tiers: each tier adds its own overhead and margin on top of the costs it purchases.</text>
</svg>

#### Building the Model: Step by Step

1. **Define scope and specification.** Gather drawings, bill of materials, tolerances, material grades, finishes, annual volume, and delivery terms.
2. **Decompose into the manufacturing process.** Map each step (for example, cut, forge, machine, heat treat, plate, inspect, pack).
3. **Estimate material cost.** Compute material weight, apply yield and scrap factors, and use a current commodity price or index.
4. **Estimate conversion cost.** For each process step, determine cycle time, machine rate (per hour), labor content, and efficiency.
5. **Add overhead, tooling, and capital.** Use industry-appropriate overhead rates and amortize tooling over expected volume.
6. **Add SG&A and profit.** Use benchmark ranges for the industry and supplier size.
7. **Add logistics and packaging** according to the specified delivery terms.
8. **Validate.** Compare with market quotes, supplier cost breakdowns, and published benchmarks. Calibrate where the model deviates.
9. **Document assumptions** and keep the model versioned.

#### Key Calculations

**Material cost.**

$$M = \frac{W_{net}}{\eta_{yield}} \times p_m - W_{scrap\_recovery} \times p_{s}$$

where $W_{net}$ is the finished part weight, $\eta_{yield}$ is the material yield (finished weight divided by input weight), $p_m$ is material price per unit weight, and the second term credits recoverable scrap at scrap price $p_s$.

**Machine-hour rate.** A machine's hourly cost combines depreciation, financing, energy, maintenance, floor space, and tooling:

$$R_{machine} = \frac{\dfrac{I - S}{N} + \dfrac{(I+S)}{2} \cdot i + E + Mt + F}{H_{eff}}$$

where $I$ is the machine investment, $S$ is salvage value, $N$ is depreciation life in years, $i$ is the interest or cost-of-capital rate, $E$ is annual energy cost, $Mt$ is annual maintenance cost, $F$ is annual floor-space cost, and $H_{eff}$ is effective productive hours per year (after utilization losses).

**Conversion cost per part.**

$$C = \sum_{k} \left( \frac{t_k}{\eta_k} \left( R_{machine,k} + n_k R_{labor} \right) + \frac{t_{setup,k}}{Q_{batch}} \left( R_{machine,k} + n_k R_{labor} \right) \right)$$

where $t_k$ is cycle time of operation $k$, $\eta_k$ is its efficiency, $n_k$ is operators per machine, $R_{labor}$ is the fully-burdened labor rate, $t_{setup,k}$ is setup time, and $Q_{batch}$ is batch size.

**Tooling amortization per part.**

$$G = \frac{I_{tool}}{V_{life}}$$

where $I_{tool}$ is tooling cost and $V_{life}$ is the expected lifetime volume (adjusted for tool life).

#### Worked Example: Machined Aluminum Bracket

**Inputs (illustrative):**

| Parameter | Value |
| --- | --- |
| Finished part weight | 0.42 kg |
| Material yield (bar stock to finished part) | 0.60 |
| Aluminum price | $3.20 per kg |
| Scrap recovery | 0.28 kg at $1.10 per kg |
| Machine rate (CNC machining center) | $52 per hour |
| Operators per machine | 0.5 |
| Burdened labor rate | $24 per hour |
| Cycle time | 4.5 minutes (efficiency 90%) |
| Setup time | 90 minutes per batch of 500 |
| Secondary operations (deburr, anodize), per part | $0.85 |
| Tooling (fixtures), amortized | $0.06 per part |
| Overhead not in machine rate | 8% of conversion |
| SG&A | 7% of manufacturing cost |
| Profit margin | 9% of cost |
| Packaging and freight to buyer | $0.55 per part |

**Step 1: Material.**

Input weight $= 0.42 / 0.60 = 0.70$ kg. Gross material cost $= 0.70 \times 3.20 = \$2.24$. Scrap credit $= 0.28 \times 1.10 = \$0.31$. Net material $M = \$1.93$.

**Step 2: Conversion.**

Effective cycle time $= 4.5 / 0.90 = 5.0$ min $= 0.0833$ h. Hourly cost of machine plus labor $= 52 + 0.5 \times 24 = \$64$. Run cost $= 0.0833 \times 64 = \$5.33$.

Setup cost per part $= (90/60) \times 64 / 500 = 1.5 \times 64 / 500 = \$0.192$.

Machining conversion $= 5.33 + 0.19 = \$5.52$. Add secondary operations: $5.52 + 0.85 = \$6.37$.

**Step 3: Overhead and tooling.**

Overhead $= 0.08 \times 6.37 = \$0.51$. Tooling $= \$0.06$.

**Step 4: Manufacturing cost.**

$$1.93 + 6.37 + 0.51 + 0.06 = \$8.87$$

**Step 5: SG&A and profit.**

SG&A $= 0.07 \times 8.87 = \$0.62$. Cost before profit $= 8.87 + 0.62 = \$9.49$. Profit $= 0.09 \times 9.49 = \$0.85$. Price ex-logistics $= \$10.34$. Add packaging and freight: $10.34 + 0.55 = \$10.89$.

**Should-cost build-up:**

| Element | Value | Share of price |
| --- | --- | --- |
| Net material | $1.93 | 17.7% |
| Conversion (machining) | $5.52 | 50.7% |
| Secondary operations | $0.85 | 7.8% |
| Overhead | $0.51 | 4.7% |
| Tooling | $0.06 | 0.6% |
| SG&A | $0.62 | 5.7% |
| Profit | $0.85 | 7.8% |
| Packaging and freight | $0.55 | 5.1% |
| **Should-cost price** | **$10.89** | **100%** |

**Step 6: Compare with a quote.**

Suppose the supplier quotes $13.20.

$$\text{Gap} = 13.20 - 10.89 = \$2.31 \quad (21.2\% \text{ above should-cost})$$

**Output**

The model shows conversion dominates the cost, so the productive negotiation topics are cycle time, machine rate, and efficiency, rather than material price. The gap of $2.31 might be explained by a higher machine rate, lower efficiency, a different process route, a smaller batch, higher margin, or specification items the model omitted. The model gives a basis for a fact-based discussion, not a conclusion that the supplier is overcharging. The model must be reconciled against supplier cost data before being used as a hard target.

#### Python Implementation

```python
def should_cost(p):
    input_wt = p["net_wt"] / p["yield"]
    material = input_wt * p["mat_price"] - p["scrap_wt"] * p["scrap_price"]

    hourly = p["machine_rate"] + p["operators"] * p["labor_rate"]
    run = (p["cycle_min"] / p["efficiency"]) / 60 * hourly
    setup = (p["setup_min"] / 60) * hourly / p["batch"]
    conversion = run + setup + p["secondary"]

    overhead = p["overhead_pct"] * conversion
    mfg = material + conversion + overhead + p["tooling"]
    sga = p["sga_pct"] * mfg
    profit = p["profit_pct"] * (mfg + sga)
    price = mfg + sga + profit + p["logistics"]
    return dict(material=material, conversion=conversion, overhead=overhead,
                tooling=p["tooling"], sga=sga, profit=profit,
                logistics=p["logistics"], price=price)

part = dict(net_wt=0.42, **{"yield": 0.60}, mat_price=3.20, scrap_wt=0.28,
            scrap_price=1.10, machine_rate=52, operators=0.5, labor_rate=24,
            cycle_min=4.5, efficiency=0.90, setup_min=90, batch=500,
            secondary=0.85, overhead_pct=0.08, tooling=0.06, sga_pct=0.07,
            profit_pct=0.09, logistics=0.55)

result = should_cost(part)
for k, v in result.items():
    print(f"{k:<11} ${v:6.2f}")
quote = 13.20
print(f"quote gap   ${quote - result['price']:6.2f} ({(quote/result['price']-1)*100:.1f}% above)")
```

**Output**

```text
material    $  1.93
conversion  $  6.37
overhead    $  0.51
tooling     $  0.06
sga         $  0.62
profit      $  0.85
logistics   $  0.55
price       $ 10.89
quote gap   $  2.31 (21.2% above)
```

Note that the script reports conversion including secondary operations ($6.37), which matches the build-up above where machining conversion ($5.52) and secondary operations ($0.85) are shown separately.

#### Sensitivity of Should Cost to Drivers

| Driver | Change | Price impact |
| --- | --- | --- |
| Aluminum price | +20% ($3.84/kg) | about +$0.46 (before margin effects) |
| Cycle time | 4.5 to 3.8 min | about -$0.82 |
| Machine rate | $52 to $60/h | about +$0.56 |
| Batch size | 500 to 1,000 | about -$0.10 |
| Yield | 0.60 to 0.70 | about -$0.28 on gross material |

These approximate impacts illustrate that process time and machine rate typically dominate for machined parts, and material dominates for high-material-content commodities.

#### Learning Curves and Volume Effects

Unit cost often declines with cumulative volume. The standard (Wright) learning curve:

$$C_n = C_1 \cdot n^{b}, \qquad b = \frac{\ln(\text{LR})}{\ln 2}$$

where $C_n$ is the cost of the $n$-th unit, $C_1$ is the first-unit cost, and LR is the learning rate (for example, 0.90 means unit cost falls 10% for each doubling of cumulative volume). With $LR = 0.90$, $b = \ln(0.90)/\ln(2) \approx -0.152$.

**Example:** If $C_1 = 100$, cost at $n = 8$ (three doublings) is $100 \times 0.90^3 = 72.9$.

Learning rates vary substantially by industry and process, and the assumption should be based on evidence rather than a generic default. [Inference] Learning effects generally weaken as processes mature and volumes become large.

#### Cost Indexation

Where price follows input commodities, a cost-based formula can adjust price transparently:

$$P_t = P_0\left[(1 - \sum_j \omega_j) + \sum_j \omega_j \frac{I_{j,t}}{I_{j,0}}\right]$$

where $P_0$ is the base price, $\omega_j$ is the weight of cost component $j$ (such as aluminum, energy, labor index) in the price, and $I_{j,t}$ and $I_{j,0}$ are the index values at time $t$ and at the base date.

**Example:** Base price $10.89. Aluminum weight 18%, energy weight 6%, labor weight 40%, fixed 36%. Aluminum index rises 12%, energy index rises 8%, labor index rises 3%.

$$P_t = 10.89\left[0.36 + 0.18(1.12) + 0.06(1.08) + 0.40(1.03)\right] = 10.89[0.36 + 0.2016 + 0.0648 + 0.412] = 10.89 \times 1.0384 \approx \$11.31$$

**Output**

The formula supports a price increase of about 3.8% to $11.31, grounded in published indices rather than supplier assertion. Component weights come from the should-cost build-up, which is a practical link between the two methods.

#### Data Sources for Should-Cost Models

| Data type | Examples of sources |
| --- | --- |
| Material prices | Commodity exchanges, published indices, mill price lists, distributor quotes |
| Labor rates | National statistics, regional wage surveys, collective agreements |
| Machine rates | Equipment cost databases, vendor data, internal plant data, industry benchmarks |
| Overhead, SG&A, margin | Public financial statements of comparable firms, industry reports |
| Energy | Utility tariffs, national energy statistics |
| Process parameters | Engineering estimates, time studies, vendor process data, handbooks |
| Logistics | Carrier quotes, freight indices |
| Supplier-specific costs | Open-book disclosures, cost breakdown templates |

Commercial should-cost software and cost-engineering consultancies exist, often with proprietary databases of process and regional cost data. [Verify current vendors and capabilities before selection.]

#### Approaches to Should-Costing

| Approach | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Bottom-up (clean-sheet) | Build from design, process, and rates | Most detailed and defensible | Time-consuming, needs engineering data |
| Parametric (top-down) | Use regression on weight, size, features to estimate cost | Fast, good for early design | Less accurate for novel items |
| Analogous | Scale from the cost of a similar known item | Quick sanity check | Depends on similarity quality |
| Supplier cost breakdown | Supplier discloses cost structure | Reflects actual practice | May be selective, needs verification |
| Reverse engineering (teardown) | Disassemble competitor or existing products to cost components | Useful for complex assemblies | Resource-intensive |
| Benchmarking | Compare against market quotes and peer prices | Reflects the market | Does not explain drivers |

A **parametric model** example: $C = a + b\,W + c\,A + d\,N_{feat}$, where $W$ is weight, $A$ is surface area, $N_{feat}$ is the number of features, and coefficients are fitted from historical data. Confidence ranges should accompany the estimates.

### Combining TCO and Should Cost

```mermaid
flowchart LR
    SC[Should-cost model: material, conversion, margin] --> P[Target price and cost-driver insights]
    Q[Supplier quotes and cost breakdowns] --> GAP[Gap analysis]
    P --> GAP
    GAP --> NEG[Fact-based negotiation]
    NEG --> PR[Negotiated price P]
    PR --> TCO[TCO model: logistics, inventory, quality, risk, admin]
    DATA[Operational and risk data] --> TCO
    TCO --> DEC[Sourcing decision and contract design]
    DEC --> TRK[Track actual cost versus model]
    TRK --> SC
    TRK --> TCO
```

| Stage | Role of should cost | Role of TCO |
| --- | --- | --- |
| Category planning | Identify cost drivers and savings levers | Define relevant cost elements |
| RFQ evaluation | Validate quotes, find outliers | Compare bids on total cost, not price |
| Negotiation | Provide fact-based cost lines to discuss | Show the cost of terms (payment, delivery frequency, packaging) |
| Contract | Build indexation formulas and cost-reduction roadmaps | Specify service levels and risk allocation reflecting cost |
| Supplier management | Track cost drivers over time | Monitor actual TCO and trigger resourcing |

### Application in Tiered Structures

- **Margin-stacking analysis.** Build should-cost for the Tier-1 module and for each major Tier-2 component. If a Tier-1 supplier marks up a Tier-2 purchase by a high percentage, consider direct nomination, a shared-cost arrangement, or a cap on pass-through margin.
- **Material pass-through.** Where raw materials dominate, should-cost at the Tier-3 level verifies that commodity price changes are passed through accurately and not inflated across tiers.
- **Open-book arrangements.** For strategic Tier-1 suppliers, contracts may require open-book access to key cost elements, with confidentiality rules and independent audit rights.
- **TCO across tiers.** A Tier-1 supplier's resilience depends on Tier-2 and Tier-3 stability, so risk cost in TCO should include sub-tier concentration and single-source exposure.
- **Cascading cost targets.** Design-to-cost targets can be allocated down the tiers, with each tier allowed a defined cost and margin, supported by shared cost models.

**Example (stacked margin):** A sub-component costs a Tier-2 supplier $4.00 to produce. At 10\% margin the Tier-2 price is $4.44 (using margin on price: $4.00 / 0.90$). The Tier-1 supplier adds a 12% handling and margin markup: $4.44 \times 1.12 = \$4.97$. If the OEM nominated and contracted the Tier-2 supplier directly with a consignment arrangement and a smaller Tier-1 handling fee of 3\%, the cost falls to $4.44 \times 1.03 = \$4.57$, a saving of about $0.40 per unit (8%), before accounting for the OEM's added administration and risk. Illustrative numbers only.

### Governance, Process, and Data Architecture

| Role | Responsibility |
| --- | --- |
| Category manager | Owns the TCO model and negotiation strategy |
| Cost engineer | Builds and maintains should-cost models and process libraries |
| Design and engineering | Provide specifications, validate process assumptions, apply design-to-cost |
| Finance | Validates rates, discount rates, and savings tracking |
| Logistics | Supplies freight, lead-time, and duty data |
| Quality | Supplies defect and warranty data |
| Risk and compliance | Provides risk cost inputs and regulatory costs |
| Legal | Reviews open-book, audit, and confidentiality terms |

Good practice:

- **Standardize templates** so models are comparable across categories and over time.
- **Version-control assumptions** and keep an audit trail for savings claims.
- **Define the savings baseline** clearly (prior price, should-cost, or market) so that reported savings are credible.
- **Separate hard savings (price) from cost avoidance** and from TCO benefits that do not appear as lower invoices.
- **Calibrate** models against actuals after each sourcing event.
- **Protect supplier data** shared in cost transparency exercises, and avoid using one supplier's confidential data to negotiate with another.
- **Competition-law awareness:** sharing cost information among competing suppliers or using it in ways that facilitate coordination can raise legal issues, so legal review is advisable.

Typical data architecture (varies by organization):

```mermaid
flowchart TD
    ERP[ERP: price, volume, receipts] --> DW[Procurement data warehouse]
    LOG[Logistics and TMS data] --> DW
    QMS[Quality system: defects, claims] --> DW
    MKT[Market indices and commodity feeds] --> DW
    RSK[Risk and ESG feeds] --> DW
    DW --> TCOM[TCO engine]
    DW --> SCM[Should-cost engine with process library]
    SCM --> TCOM
    TCOM --> SRC[Sourcing and negotiation tools]
    SCM --> SRC
    SRC --> ASL[Awards and contract records]
    ASL --> TRK[Realized cost tracking]
    TRK --> DW
```

**Example: TCO model configuration record**

```yaml
tco_model:
  id: TCO-2026-0142
  category: machined-components
  decision: domestic-vs-offshore
  volume_per_year: 100000
  currency: USD
  fx_assumption: {pair: USD/CNY, rate: 7.20, source: treasury-forecast}
  holding_rate: 0.20
  service_level_z: 1.65
  elements: [price, freight, duties, holding, quality, admin, tooling, risk]
  alternatives:
    - {supplier: SUP-004217, location: domestic}
    - {supplier: SUP-009311, location: offshore}
  sensitivity: [defect_rate, freight, risk_cost, lead_time_sd, price]
  owner: category-manager-machining
  version: 3
  approved_by: sourcing-committee
```

### Metrics for TCO and Should-Cost Programs

| Metric | Definition | Purpose |
| --- | --- | --- |
| Share of spend with TCO or should-cost analysis | Analyzed spend divided by addressable spend | Coverage |
| Quote-to-should-cost gap | (Quote - should cost) / should cost | Negotiation opportunity |
| Realized savings versus modeled | Actual price or TCO change versus plan | Model accuracy and value |
| Model accuracy | Mean absolute percentage error of should cost versus final negotiated price | Calibration quality |
| TCO variance | Actual TCO versus forecast TCO after award | Forecast reliability |
| Cost-of-quality share | Quality cost as a share of TCO | Hidden-cost visibility |
| Open-book participation | Share of strategic suppliers providing cost breakdowns | Transparency |
| Cycle time | Days to build a should-cost for a new part | Efficiency |
| Design-to-cost savings | Cost reduction realized through design changes | Engineering impact |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating TCO as a precise number | False confidence in uncertain inputs | Show ranges, run sensitivity analysis |
| Including costs identical across options | Added complexity with no decision value | Include only differentiating costs |
| Ignoring risk and variability costs | Underestimates the cost of long or fragile supply chains | Model lead-time variance and expected disruption cost |
| Double counting | Overstated costs, such as including a cost both in price and in overhead | Define the model boundary and map each cost once |
| Using stale or generic data | Misleading should-cost values | Refresh rates and indices, document sources |
| Using should cost as the only truth | Disputes with suppliers whose processes differ legitimately | Reconcile against the supplier's actual process and cost data |
| Overly aggressive price targets | Supplier distress, quality shortcuts, relationship damage | Respect fair margin, link targets to joint cost-reduction plans |
| Ignoring volume and learning effects | Wrong cost basis for ramp-up and mature volumes | Model cost at the volumes the contract will actually see |
| Neglecting currency and index movements | Surprises after award | Include indexation, hedge assumptions, and scenario analysis |
| Misaligned discount rate | Distorted lifecycle comparison | Use a consistent, finance-approved rate |
| Model not updated after award | Loss of learning and credibility | Track actuals and recalibrate |
| Revealing confidential supplier data | Legal and trust damage | Data-handling rules, access controls |

### Emerging Practices

- **Automated and AI-assisted costing.** Tools that estimate part cost from CAD geometry and material choice by recognizing features and routing. [Inference] Speed benefits are plausible, but accuracy depends on process libraries and requires validation against actual quotes.
- **Should-cost for services and software.** Frameworks that build cost from labor categories, utilization, and overhead, which are harder than manufacturing because outputs are less standardized.
- **Carbon-inclusive TCO.** Adding the cost of emissions (internal carbon price, carbon border adjustments, or expected regulation) to the model. [Inference] The approach is growing, but rates and regulations vary by region and are subject to change.
- **Dynamic TCO.** Models linked to live data feeds (freight rates, tariffs, commodity prices, lead-time performance) that update recommendations as conditions change.
- **Tariff and trade-policy scenarios.** Scenario planning for changes in duties and trade restrictions, which can shift offshore versus nearshore comparisons quickly.
- **Digital twins of supply networks.** Simulation of flows and disruptions to estimate the risk cost term. [Inference] Value depends on model fidelity.
- **Supplier-facing cost transparency platforms.** Shared portals where suppliers submit structured cost breakdowns for validation.

**Key Points**

- TCO captures all costs that differ between alternatives, including logistics, inventory, quality, administration, risk, and end-of-life costs, so decisions are not driven by price alone.
- Should-cost modeling estimates what an item ought to cost from material, conversion, overhead, margin, and logistics, giving an independent basis for negotiation and design decisions.
- The two methods are complementary: should-cost sharpens the price input, and TCO places the price in the context of total supply cost and risk.
- Sensitivity and scenario analysis are essential because several inputs (defect rate, risk cost, freight, lead-time variability) are uncertain and can reverse a ranking.
- In tiered structures, should-cost models expose margin stacking and commodity pass-through, and TCO should account for sub-tier risk.
- Models must be calibrated against actual quotes and outcomes, with documented assumptions and clear baselines for savings.
- Numerical values, rates, and thresholds in this material are illustrative, and real models need current data from the relevant industry, region, and contract. Behavior of specific software tools varies by vendor and version.

**Conclusion**

Total Cost of Ownership and Should Cost Modeling replace price-based buying with evidence-based cost understanding. TCO reveals the full economic consequences of a sourcing choice across logistics, inventory, quality, risk, and lifecycle. Should-cost modeling reveals what drives a supplier's price and where fair value lies. Used together within a tiered supply structure, they support fact-based negotiation, informed make-versus-buy and location decisions, transparent contract mechanisms, and continuous improvement. Their value depends on disciplined scoping, credible data, rigorous sensitivity analysis, and ongoing calibration against real outcomes.

**Related Topics**

- Cost of Quality and Cost of Poor Quality Analysis
- Design-to-Cost and Value Engineering
- Make-versus-Buy and Insourcing Analysis
- Price Indexation and Commodity Risk Management
- Open-Book Costing and Cost Transparency Agreements
- Learning Curves and Experience Curve Pricing
- Negotiation Strategy and Fact-Based Negotiation
- Total Landed Cost and Trade Compliance
- Supplier Risk Quantification and Expected Loss Modeling
- Spend Analysis and Savings Tracking
- Carbon Accounting and Carbon-Inclusive Sourcing Decisions
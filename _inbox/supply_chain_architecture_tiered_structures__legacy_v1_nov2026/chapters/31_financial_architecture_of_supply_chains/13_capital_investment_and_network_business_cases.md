## Capital Investment and Network Business Cases


### Overview

**Capital investment** in a supply chain is the commitment of long-lived financial resources to physical, digital, or contractual assets that change the structure, capacity, cost, or resilience of a multi-tier network. Examples include distribution centers (DCs), plants, automation, tooling, fleets, and supplier development programs.

A **network business case** is a structured, quantified argument, expressed in incremental cash flows and risk, that a proposed change to the network creates more value than the alternatives, including doing nothing. A network consists of nodes (suppliers, plants, warehouses, ports), flows (material, information, cash), and ownership boundaries across tiers.

**Key Points**

- Supply chain capital decisions are lumpy, long-lived, partly irreversible, and interdependent across facilities, lanes, and trading partners.
- A sound business case compares alternatives against a dynamic "do-nothing" baseline, not a frozen status quo.
- Network value comes from total system cost (facilities, transport, inventory, duties, risk), not from any single cost line.
- In multi-tier networks, who funds an asset, who owns it, and who bears volume and termination risk are financial design choices that change both cost and resilience.
- Net present value (NPV) is the primary decision metric. Internal rate of return (IRR), payback, and return on invested capital (ROIC) are supporting views.
- Uncertainty must be modeled explicitly through scenarios, sensitivities, simulation, and flexibility (real options), not buried in a single discount-rate premium.

### Why Supply Chain Capital Decisions Differ

| Characteristic | Implication for the business case |
| --- | --- |
| Lumpiness | Capacity is added in large steps, so utilization is low early and constrained later |
| Long asset life (5–40 years) | Terminal value, obsolescence, and lease expiries matter |
| Partial irreversibility | Sunk costs create option value in waiting or phasing |
| Interdependence | A DC decision changes transport, inventory, and supplier flows, so evaluate the system, not the node |
| Multi-party ownership | Benefits and costs fall on different legal entities and tiers |
| Demand and cost volatility | Fuel, labor, tariffs, FX, and demand shocks change the economics |
| Long lead times | Decisions are made years before the cash flows they affect |

### Taxonomy of Capital Investments

| Category | Examples | Typical life | Primary value driver | Primary risk |
| --- | --- | --- | --- | --- |
| Network footprint | New or consolidated DCs, cross-docks, plants | 15–40 yrs | Cost-to-serve, service level | Demand shift, lease/lock-in |
| Automation and equipment | AS/RS, sortation, AMRs, packaging lines | 7–15 yrs | Labor productivity, throughput | Utilization, technology obsolescence |
| Tooling and dedicated assets | Molds, dies, fixtures | 3–7 yrs (program-tied) | Enables supply of a specific part | Program volume, termination |
| Transportation assets | Fleets, containers, rail cars | 5–20 yrs | Control, utilization | Cyclical rates, residual value |
| Information systems | WMS, TMS, planning, visibility platforms | 5–10 yrs | Decision quality, labor, inventory | Adoption, integration overrun |
| Supplier development | Qualification, capacity co-investment, dual sourcing | 3–10 yrs | Resilience, cost, quality | Supplier viability, hold-up |
| Working capital | Strategic inventory, buffer stock | Ongoing | Service, resilience | Obsolescence, capital cost |
| Sustainability retrofits | Electrification, energy efficiency | 10–25 yrs | Energy cost, compliance, brand | Policy change, technology |

### Financial Architecture Across Tiers

#### Tier Roles and Capital Characteristics

| Tier | Role | Typical capital assets | Financing position |
| --- | --- | --- | --- |
| OEM / brand owner | Design, final assembly, demand-facing | DCs, assembly plants, platforms, often tooling | Generally the lowest cost of capital and widest access |
| Tier 1 | Direct supplier of systems or modules | Plants, dedicated lines, tooling, engineering | Moderate; concentration risk on a few customers |
| Tier 2 | Component supplier to Tier 1 | Machinery, tooling, process capability | Commonly higher cost and tighter credit [Inference: varies by firm, sector, and country] |
| Tier 3 / raw materials | Commodity and material inputs | Mining, smelting, chemical, agricultural assets | Capital-intensive, cyclical, price-volatile |

```mermaid
flowchart LR
    CUST["Customers"] -->|"Revenue"| OEM["OEM / Brand owner"]
    OEM -->|"Piece price, tooling funding, volume commitments"| T1["Tier 1 suppliers"]
    T1 -->|"Piece price, payment terms"| T2["Tier 2 suppliers"]
    T2 -->|"Piece price, payment terms"| T3["Tier 3 / raw materials"]
    OEM -.->|"Advance payments, supply chain finance"| T1
    OEM -.->|"Anchor-credit financing programs"| T2
    CAP["Banks and capital markets"] -->|"Lowest-cost capital"| OEM
    CAP -->|"Higher-cost capital"| T1
    CAP -->|"Highest-cost or constrained capital"| T2
    CAP -->|"Cyclical, project-specific capital"| T3
```

#### Who Should Fund an Asset

Three principles guide the allocation of capital across tiers:

1. **Cost of capital:** Total system cost falls when the party with the lowest risk-adjusted cost of capital funds the asset.
2. **Risk bearing:** The party best able to forecast and control the driver (volume, utilization, technology) should bear that risk.
3. **Control and hold-up:** The **hold-up problem** arises when a supplier makes a relationship-specific investment (for example, tooling usable only for one buyer's part) and the buyer can later renegotiate price because the cost is sunk. Anticipating this, suppliers underinvest. Mitigations include long-term contracts, buyer-owned tooling, termination buy-out schedules, and minimum volume commitments.

#### Contract Instruments That Allocate Capital Risk

| Instrument | Mechanism | Who bears the main risk |
| --- | --- | --- |
| Piece-price amortization | Capital recovered per unit over contract volume | Supplier (volume shortfall) |
| Minimum volume / take-or-pay | Buyer pays for shortfall below a threshold | Buyer (volume) |
| Buyer-owned tooling | Buyer funds and owns the asset | Buyer (asset); reduces hold-up and eases re-sourcing |
| Capacity reservation fee | Buyer pays to hold capacity | Buyer (utilization) |
| Termination buy-out schedule | Unamortized balance paid on early termination | Buyer (early exit) |
| Open-book / cost-plus | Costs and margin are transparent | Buyer (cost drift) |
| Gain-share / pain-share | Savings or overruns split | Shared |
| Advance payment / supply chain finance | Buyer's credit supports supplier liquidity | Buyer (credit exposure) |

#### Example: Tooling Amortization and Funding Arbitrage

Assume tooling of $2.0M, a 5-year program, and annual volume $Q = 500{,}000$ units. The **capital recovery factor** (CRF) converts a one-time investment into an equivalent annual charge:

$$CRF=\frac{r(1+r)^n}{(1+r)^n-1}$$

The amortized piece price is:

$$p = c_v + \frac{I\cdot CRF}{Q}$$

where $c_v$ is the variable cost per unit and $I$ is the investment.

**Part A: Amortization at a blended 10% rate.**

- $CRF = 0.2638$, so the annual capital charge is $527,595.
- Per unit: $527,595 / 500,000 ≈ **$1.06 per unit**.

**Part B: Volume shortfall.** If actual volume is 300,000 units (40% below plan), the supplier recovers only about $316,600 per year. The annual shortfall is about $211,000, and its present value over 5 years at 10% is about **$0.80M**, or 40% of the tooling investment. This is the exposure a minimum-volume clause or buy-out schedule transfers back to the buyer.

**Part C: Funding arbitrage.** Compare a supplier with a 14% cost of capital against an OEM at 8%:

- Supplier-funded: $CRF_{14\%,5} = 0.2913$, giving $582,568 per year, or about $1.165 per unit.
- OEM-funded: $CRF_{8\%,5} = 0.2505$, giving $500,912 per year, or about $1.002 per unit.
- The system saves roughly **$0.16 per unit** (about $82,000 per year).

This ignores tax, ownership transfer, counterparty risk, and the fact that part of the supplier's higher rate reflects real risk that does not disappear when the funder changes. Treat it as an upper bound on the financing benefit.

### Anatomy of a Network Business Case

| Section | Content |
| --- | --- |
| Strategic rationale | Trigger (growth, cost, risk, regulation, service), link to network strategy |
| Scope and boundaries | Nodes, lanes, products, geographies, tiers, legal entities included |
| Baseline ("do nothing") | Projected costs with volume growth, wage inflation, lease expiries, capacity ceilings |
| Alternatives | Build, lease, outsource, expand, phase, consolidate, dual-source, defer |
| Assumptions register | Volumes, rates, wages, FX, tariffs, ramp curves, with owners and sources |
| Cost estimate | Capex, opex, one-time costs, dual running, contingency |
| Benefit quantification | Hard savings, working-capital release, revenue protection, cost avoidance (separated) |
| Financial evaluation | NPV, IRR, payback, PI, ROIC, EVA, funding need and cash profile |
| Risk analysis | Sensitivity, scenarios, simulation, option value, resilience effects |
| Implementation plan | Milestones, dependencies, change management, transition risk |
| Governance | Approval gates, KPIs, benefit owners, post-investment review |

```mermaid
flowchart TD
    A["Strategic trigger<br/>growth, cost, risk, regulation"] --> B["Define scope and do-nothing baseline"]
    B --> C["Generate alternatives"]
    C --> D["Network modeling and cost-to-serve analysis"]
    D --> E["Estimate capex, opex, and one-time costs"]
    E --> F["Financial evaluation<br/>NPV, IRR, payback, ROIC"]
    F --> G["Risk analysis<br/>sensitivity, scenarios, simulation"]
    G --> H{"Meets hurdle and<br/>strategic criteria?"}
    H -- "Yes" --> I["Stage-gate approval and funding"]
    H -- "No" --> J["Re-scope, re-phase, or reject"]
    J --> C
    I --> K["Execution and cost control"]
    K --> L["Benefit tracking and post-investment review"]
    L --> M["Update baseline and assumptions library"]
```

### Cost Models for Network Evaluation

#### Total Landed Cost

$$TLC = P + F + D + H + I_c + R$$

where $P$ is purchase price, $F$ is freight and insurance, $D$ is duties and taxes, $H$ is handling and warehousing, $I_c$ is inventory carrying cost (cycle, safety, and pipeline stock), and $R$ is a risk or quality cost allowance.

**Inventory carrying cost** is typically expressed as an annual rate $h$ applied to inventory value. Commonly cited ranges are roughly 15–30% [Unverified: varies widely by firm, industry, and interest-rate environment]. It combines cost of capital, storage, handling, obsolescence, shrinkage, and insurance.

**Example: offshore versus nearshore sourcing (illustrative, per unit)**

| Component | Offshore | Nearshore |
| --- | --- | --- |
| Piece price (FOB) | $8.00 | $9.10 |
| Freight and insurance | $0.70 | $0.25 |
| Duty (assumed 7.5% vs 0%) | $0.60 | $0.00 |
| Inventory carrying (20% annual; 75 vs 20 days of lane-attributable stock) | $0.38 | $0.10 |
| **Total landed cost** | **$9.68** | **$9.45** |

Nearshoring saves about $0.23 per unit. At 1.0M units per year, that is about $0.23M per year. If supplier qualification and tooling transfer cost $1.2M one time, simple payback is about 5.2 years. The cost case alone is thin, so the decision typically turns on resilience, lead-time flexibility, and tariff exposure. Duty rates and trade-agreement eligibility are assumptions that must be verified for the specific product and lane.

#### Inventory Pooling

When several locations with independent, identically distributed demand are consolidated, safety stock scales with the standard deviation of pooled demand. For $n$ locations with per-location demand standard deviation $\sigma$ and pairwise correlation $\rho$:

$$\sigma_{pooled}=\sigma\sqrt{n+n(n-1)\rho}$$

For independent demand ($\rho=0$), safety stock after pooling relative to separate stocking is:

$$\frac{SS_{pooled}}{SS_{separate}}=\frac{1}{\sqrt{n}}$$

Consolidating 4 DCs into 1 therefore reduces safety stock by about 50% at the same service level and lead time. Positive correlation shrinks this benefit, and longer outbound distances increase transport cost and delivery time.

#### The Trade-Off Structure

Moving from many nodes to few typically:

- reduces facility fixed cost and safety stock (economies of scale and pooling),
- increases outbound transport cost and customer lead time,
- raises exposure to single-site disruption,
- may increase inbound consolidation benefits.

The cost-minimizing node count is where the marginal savings on facilities and inventory equal the marginal rise in transport and service penalty.

#### Facility Location Optimization

A standard capacitated fixed-charge model selects open sites $y_j$ and assigns demand flows $x_{ij}$:

$$\min \sum_{j} f_j y_j + \sum_{i}\sum_{j} c_{ij} d_i x_{ij}$$

subject to:

$$\sum_{j} x_{ij}=1\ \ \forall i,\qquad x_{ij}\le y_j\ \ \forall i,j,\qquad \sum_{i} d_i x_{ij}\le K_j y_j\ \ \forall j,\qquad y_j\in\{0,1\},\ x_{ij}\ge 0$$

Here $f_j$ is the annualized fixed cost of site $j$, $c_{ij}$ is the unit cost to serve customer zone $i$ from $j$, $d_i$ is demand, and $K_j$ is capacity. Extensions add service-time constraints, inventory terms, multi-echelon flows, duties, and multiple periods. Solver results depend on data quality, model formulation, and solver version, so validate against the current network cost baseline.

### Capital Budgeting Techniques

#### Incremental After-Tax Cash Flow

Cash flows are measured incrementally against the baseline:

$$FCF_t=(R_t-C_t-D_t)(1-T)+D_t-\Delta NWC_t-CapEx_t$$

where $R_t - C_t$ is incremental operating benefit (savings or margin), $D_t$ is depreciation, $T$ is the tax rate, $\Delta NWC_t$ is the change in net working capital, and $CapEx_t$ is capital expenditure. Include one-time costs (relocation, severance, dual running, system migration, training) and exclude sunk costs.

#### Core Metrics

**Net present value:**

$$NPV=\sum_{t=0}^{n}\frac{CF_t}{(1+r)^t}$$

Accept if $NPV>0$ at the appropriate risk-adjusted rate $r$.

**Internal rate of return** is the rate that sets NPV to zero:

$$\sum_{t=0}^{n}\frac{CF_t}{(1+IRR)^t}=0$$

IRR can be ambiguous with non-conventional cash flows (multiple sign changes) and ranks mutually exclusive projects poorly when scale or timing differ. **Modified IRR** assumes a stated reinvestment rate $r_{re}$ and financing rate $r_{fin}$:

$$MIRR=\left(\frac{FV_{inflows}(r_{re})}{PV_{outflows}(r_{fin})}\right)^{1/n}-1$$

**Profitability index:**

$$PI=\frac{PV(\text{inflows})}{PV(\text{outflows})}$$

PI is useful for ranking under a capital budget.

**Payback and discounted payback** measure liquidity and recovery time. They ignore cash flows after the cutoff and (for simple payback) the time value of money, so use them as screens, not as decision rules.

**Equivalent annual cost** compares options with unequal lives:

$$EAC=\frac{PV(\text{costs})}{A_{n,r}},\qquad A_{n,r}=\frac{1-(1+r)^{-n}}{r}$$

**Return on invested capital and economic value added:**

$$ROIC=\frac{NOPAT}{\text{Invested Capital}},\qquad EVA=NOPAT-WACC\times\text{Invested Capital}$$

#### Discount Rate

The weighted average cost of capital (WACC) and CAPM cost of equity are:

$$WACC=\frac{E}{V}r_e+\frac{D}{V}r_d(1-T),\qquad r_e=r_f+\beta(r_m-r_f)$$

Practice varies for project risk. Some firms add premiums for country, technology, or execution risk, while others keep the corporate WACC and model risk in the cash flows through scenarios. Premium-based adjustment is widely used but debated because it compounds risk over time regardless of when the risk occurs. Whichever approach is used, apply it consistently across alternatives.

#### Terminal Value

For assets that outlive the explicit forecast, use salvage value, a lease-expiry cutoff, or a perpetuity:

$$TV_n=\frac{FCF_{n+1}}{r-g}=\frac{FCF_n(1+g)}{r-g}$$

with $g<r$. Terminal value is often a large share of NPV and should be reported separately and stress-tested. Conservative practice limits the horizon to the asset's economic life or contract term.

#### Consistency Rules

- Use nominal cash flows with a nominal rate, or real cash flows with a real rate. Never mix them.
- Value flows in the currency whose risk they bear, and convert using forward or expected rates rather than spot alone.
- Treat financing effects through the discount rate, not by deducting interest in cash flows (otherwise they are counted twice).
- Exclude sunk costs and allocated overhead that does not change with the decision.

### Worked Example: Regional DC Consolidation

**Scenario.** A company consolidates three legacy DCs into one automated regional DC. Amounts are in USD millions and illustrative.

| Input | Value |
| --- | --- |
| Capex at $t=0$ | 40.0 |
| Depreciation | Straight-line over 10 years (4.0 per year), no salvage |
| Pre-tax operating savings | Year 1: 6.0, Year 2: 10.0, Years 3–10: 12.0 (ramp) |
| Tax rate | 25% |
| WACC | 9% |
| Horizon | 10 years |

**After-tax cash flows**

| Year | Savings | Depreciation | Taxable benefit | Tax (25%) | NOPAT | After-tax cash flow |
| --- | --- | --- | --- | --- | --- | --- |
| 0 |  |  |  |  |  | −40.0 |
| 1 | 6.0 | 4.0 | 2.0 | 0.5 | 1.5 | 5.5 |
| 2 | 10.0 | 4.0 | 6.0 | 1.5 | 4.5 | 8.5 |
| 3–10 (each) | 12.0 | 4.0 | 8.0 | 2.0 | 6.0 | 10.0 |

Each cash flow equals NOPAT plus depreciation. The present value of inflows is 5.05 (Year 1) + 7.15 (Year 2) + 46.59 (Years 3–10) = **58.79**.

**Results**

| Metric | Value |
| --- | --- |
| NPV at 9% | **18.79** |
| IRR | **≈ 18.0%** |
| Profitability index | 1.47 |
| Simple payback | 4.6 years |
| Discounted payback | 6.1 years |

**NPV profile**

| Discount rate | NPV |
| --- | --- |
| 0% | 54.00 |
| 5% | 31.57 |
| 9% | 18.79 |
| 12% | 11.29 |
| 15% | 5.14 |
| 18% | 0.05 |
| 20% | −2.87 |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="640" height="420" role="img" aria-labelledby="npvTitle">
<title id="npvTitle">NPV profile of the regional DC consolidation (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="currentColor">NPV Profile: Regional DC Consolidation (svg_diagram)</text>
<line x1="60" y1="365" x2="580" y2="365" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="50" x2="60" y2="365" stroke="currentColor" stroke-width="1.5" />
<line x1="60" y1="320" x2="580" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="5,4" opacity="0.6" />
<text x="52" y="54" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">60</text>
<text x="52" y="144" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">40</text>
<text x="52" y="234" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">20</text>
<text x="52" y="324" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0</text>
<text x="52" y="369" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">-10</text>
<line x1="60" y1="365" x2="60" y2="371" stroke="currentColor" />
<line x1="185" y1="365" x2="185" y2="371" stroke="currentColor" />
<line x1="310" y1="365" x2="310" y2="371" stroke="currentColor" />
<line x1="435" y1="365" x2="435" y2="371" stroke="currentColor" />
<line x1="560" y1="365" x2="560" y2="371" stroke="currentColor" />
<text x="60" y="386" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">0%</text>
<text x="185" y="386" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">5%</text>
<text x="310" y="386" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">10%</text>
<text x="435" y="386" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">15%</text>
<text x="560" y="386" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">20%</text>
<text x="320" y="408" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Discount rate</text>
<text x="16" y="210" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor" transform="rotate(-90 16 210)">NPV (USD millions)</text>
<polyline points="60,77 185,178 285,235 360,269 435,297 510,320 560,333" fill="none" stroke="#2f7fd1" stroke-width="3" />
<line x1="285" y1="235" x2="285" y2="320" stroke="currentColor" stroke-width="1" stroke-dasharray="3,3" opacity="0.7" />
<circle cx="285" cy="235" r="5" fill="#2f7fd1" />
<circle cx="510" cy="320" r="5" fill="#d1542f" />
<text x="294" y="222" font-family="sans-serif" font-size="12" fill="currentColor">WACC 9%: NPV = 18.79</text>
<text x="518" y="304" font-family="sans-serif" font-size="12" fill="currentColor">IRR ≈ 18.0%</text>
</svg>

**Sensitivity analysis (one-at-a-time, NPV in USD millions)**

| Case | NPV |
| --- | --- |
| Base case | 18.79 |
| Savings 20% lower | 8.31 |
| Capex 25% higher (50.0; depreciation and tax shield adjusted) | 10.39 |
| WACC 12% | 11.29 |
| WACC 15% | 5.14 |
| Savings 20% lower **and** capex 25% higher | ≈ −0.08 (about break-even) |
| Break-even savings multiplier | 0.64 (savings may fall about 36%) |
| Break-even capex | ≈ 62.4 (about 56% overrun) |

Each driver alone leaves a comfortable margin. Combined adverse movements nearly eliminate it. This is why joint-scenario testing matters.

**Example (Python implementation)**

```python
import numpy as np

def npv(rate, cfs):
    return sum(cf / (1 + rate) ** t for t, cf in enumerate(cfs))

def irr(cfs, lo=0.0, hi=1.0, tol=1e-9):
    f_lo, f_hi = npv(lo, cfs), npv(hi, cfs)
    if f_lo * f_hi > 0:
        raise ValueError("No sign change in bracket; widen lo/hi.")
    while hi - lo > tol:
        mid = (lo + hi) / 2
        f_mid = npv(mid, cfs)
        if f_lo * f_mid <= 0:
            hi = mid
        else:
            lo, f_lo = mid, f_mid
    return (lo + hi) / 2

def payback(cfs):
    cum = 0.0
    for t, cf in enumerate(cfs):
        prev = cum
        cum += cf
        if t > 0 and cum >= 0:
            return (t - 1) + (-prev / cf)
    return None

capex, tax, life, wacc = 40.0, 0.25, 10, 0.09
pre_tax_savings = [6.0, 10.0] + [12.0] * 8
dep = capex / life

after_tax = [s * (1 - tax) + tax * dep for s in pre_tax_savings]
cfs = [-capex] + after_tax
disc = [cf / (1 + wacc) ** t for t, cf in enumerate(cfs)]

print(f"NPV @ {wacc:.0%}: {npv(wacc, cfs):.2f}")
print(f"IRR: {irr(cfs):.1%}")
print(f"Payback (yrs): {payback(cfs):.2f}")
print(f"Discounted payback (yrs): {payback(disc):.2f}")
print(f"PI: {npv(wacc, [0] + after_tax) / capex:.2f}")
```

**Output**



```
NPV @ 9%: 18.79
IRR: 18.0%
Payback (yrs): 4.60
Discounted payback (yrs): 6.10
PI: 1.47
```

Printed values are rounded. Formatting and numerical behavior may vary slightly with Python and library versions.

### Capacity Investment Under Demand Uncertainty

#### Critical Ratio

When capacity must be set before demand is known, a newsvendor-style rule balances the cost of too little capacity (underage cost $c_u$, such as lost contribution margin per unit) against too much (overage cost $c_o$, such as idle capacity cost per unit):

$$F(Q^*)=\frac{c_u}{c_u+c_o}$$

where $F$ is the cumulative distribution of demand. With $c_u=\$30$ and $c_o=\$10$, the critical ratio is 0.75, so capacity is built to the 75th percentile of demand. If demand is Normal with mean 100,000 and standard deviation 20,000 units, then $z_{0.75}=0.6745$ and $Q^*\approx 113{,}500$ units.

#### Phasing and Real Options

Irreversible investments under uncertainty have **option value**: flexibility to defer, expand, switch, or abandon. A decision tree makes this visible. PVs below are at the decision date, probabilities are subjective, and amounts are in USD millions.

|  | Option A: build full capacity now | Option B: build phase 1, expand later only if demand is high |
| --- | --- | --- |
| Upfront capex | 35 | 20 |
| High demand (p = 0.40) | Benefits PV 70, NPV **35** | Phase-1 benefits 45, plus expansion benefit 25 less expansion cost 16, less capex 20, NPV **34** |
| Low demand (p = 0.60) | Benefits PV 30, NPV **−5** | Benefits 28, no expansion, NPV **8** |
| Expected NPV | 0.4(35) + 0.6(−5) = **11.0** | 0.4(34) + 0.6(8) = **18.4** |

Option B has higher total nominal capex (20 + 16 = 36 versus 35) yet a higher expected NPV, because the expansion is triggered only when demand justifies it. The difference of about 7.4 approximates the value of flexibility. A fuller treatment uses binomial lattices or simulation with risk-neutral valuation, where the risk-neutral probability is $p=\frac{(1+r_f)-d}{u-d}$ for up/down factors $u$ and $d$. Whether risk-neutral valuation is appropriate for non-traded operational uncertainties is debated, so decision trees with explicit subjective probabilities are the more common practical tool.

### Risk Analysis and Estimate Quality

#### Layers of Risk Analysis

1. **Sensitivity (tornado):** Vary each driver individually across a plausible range and rank by NPV swing.
2. **Break-even analysis:** Find the driver value at which NPV equals zero (as in the DC example).
3. **Scenario analysis:** Define coherent states (for example, high tariffs with weak demand) and evaluate the full cash-flow set under each.
4. **Monte Carlo simulation:** Sample distributions for uncertain drivers to produce an NPV distribution (mean, percentiles, probability of loss).
5. **Real options:** Value phasing, deferral, and switching flexibility.

**Example (Monte Carlo simulation of the DC case)**

```python
import numpy as np

rng = np.random.default_rng(42)
N = 20_000
years = np.arange(1, 11)
base_savings = np.array([6, 10] + [12] * 8, dtype=float)
tax = 0.25

savings_mult = rng.triangular(0.6, 1.0, 1.15, N)        # realized vs planned savings
capex = 40.0 * rng.lognormal(mean=0.0, sigma=0.15, size=N)  # cost uncertainty
wacc = rng.normal(0.09, 0.01, N)                         # discount-rate uncertainty

dep = capex / 10
cf = base_savings[None, :] * savings_mult[:, None] * (1 - tax) + tax * dep[:, None]
df = (1 + wacc[:, None]) ** (-years[None, :])
npv = (cf * df).sum(axis=1) - capex

print(f"Mean NPV: {npv.mean():.2f}")
print(f"P10 / P50 / P90: {np.percentile(npv, [10, 50, 90]).round(2)}")
print(f"Probability NPV < 0: {(npv < 0).mean():.1%}")
```

The printed statistics depend on the chosen distributions, the random seed, and the library version, so they should be treated as outputs of the assumptions rather than forecasts. Distributions should reflect correlation between drivers (for example, cost overruns and delayed ramp often move together).

#### Capital Cost Estimate Classes

Estimate maturity affects how much contingency is appropriate. The commonly cited AACE International classification gives typical accuracy ranges, which vary by industry and source:

| Class | Project definition | Typical low range | Typical high range |
| --- | --- | --- | --- |
| 5 | Concept screening | −20% to −50% | +30% to +100% |
| 4 | Feasibility study | −15% to −30% | +20% to +50% |
| 3 | Budget authorization | −10% to −20% | +10% to +30% |
| 2 | Control | −5% to −15% | +5% to +20% |
| 1 | Definitive / check estimate | −3% to −10% | +3% to +15% |

#### Optimism Bias

Capital projects are prone to the planning fallacy: underestimated cost, overestimated benefit, and optimistic ramp-up. **Reference class forecasting** counters this by adjusting estimates using the outcomes of comparable past projects, and **post-investment reviews** feed those outcomes back into the assumptions library.

### Working Capital and Cash Conversion

$$CCC = DIO + DSO - DPO$$

where $DIO=\frac{\text{Inventory}}{COGS}\times 365$, DSO is days sales outstanding, and DPO is days payable outstanding. Network changes alter all three. Consolidated DCs reduce inventory days, nearshoring shortens pipeline stock, and payment terms or supply chain finance change DPO.

**Treatment in the business case**

- A permanent inventory reduction produces a one-time cash release. If the business case also credits the full carrying-cost rate on that inventory, the capital-cost component is counted twice, once as the cash release and once inside the carrying rate. Credit only the non-capital components (storage, handling, obsolescence, insurance) on an ongoing basis when the cash release is included.
- Include working-capital build during ramp-up, such as pipeline inventory when a new lane opens.
- When extending payables via supply chain finance, test whether the cost simply shifts to a financially weaker supplier tier.

### Resilience and Risk-Mitigation Cases

Resilience investments avoid losses that occur rarely but severely. The expected-value framing is:

$$E[\text{avoided loss}]=\sum_k p_k\,L_k\,e_k$$

where $p_k$ is the annual probability of disruption scenario $k$, $L_k$ is the loss if unmitigated, and $e_k$ is the mitigation effectiveness. Compare it with the annualized cost $I\cdot CRF + C_{opex}$.

**Example: qualifying a second source (illustrative)**

- One-time qualification and tooling cost: $1.5M. Annual running cost of dual sourcing: $0.3M. Horizon 10 years at 9%.
- Scenario: 5% annual chance of an 8-week outage of the sole source, with unmitigated contribution loss of $20M. The second source avoids 70% of that loss.
- Expected avoided loss: $0.05 \times 20 \times 0.70 = $0.70$M per year.
- Annualized cost: $1.5M / 6.4177 + $0.3M ≈ $0.53M per year.
- Net expected benefit ≈ **$0.17M per year**, which is positive but thin.

Expected value understates the case when the loss threatens solvency, customer relationships, or regulatory standing, because those losses are nonlinear. It overstates the case when probabilities are guessed optimistically. Complement the expected-value view with time-to-recover and time-to-survive analysis, risk-appetite thresholds, and insurance cost comparisons. Probabilities for rare events are highly uncertain, so present ranges.

### Financing Structures and Accounting Treatment

| Structure | Description | Effect on balance sheet and cash |
| --- | --- | --- |
| Own and build | Company funds and owns the asset | Capex up front, assets and depreciation on balance sheet |
| Lease (operating or finance) | Right to use an asset for a term | Under current IFRS 16 and ASC 842, most leases recognize a right-of-use asset and liability, with differences in expense pattern; verify current standards with the finance team |
| Build-to-suit / developer-financed | Developer builds, company leases | Low upfront cash, long-term lease commitment |
| Sale-leaseback | Sell owned asset and lease it back | Releases cash, adds lease obligation, loses residual value |
| Third-party logistics (3PL) / contract logistics | Provider supplies facilities and labor | Converts fixed to variable cost, with provider margin and contract-term lock-in |
| Equipment-as-a-service / robotics-as-a-service | Pay-per-use automation | Low upfront cost, higher lifetime cost possible, vendor dependence |
| Supply chain finance (reverse factoring) | Suppliers sell receivables against the buyer's credit | Cheaper supplier funding, buyer exposure if programs are withdrawn |
| Advance payments / vendor financing | Buyer or seller finances the other side | Shifts credit and performance risk |

Compare structures on a total-cost-of-capital basis. Asset-light structures reduce capital employed but can raise total cost and reduce control, so test them against both ROIC and strategic flexibility.

### Taxes, Incentives, and Currency

- **Tax:** Depreciation schedules, effective tax rates by node, and transfer pricing between legal entities change after-tax network economics. Jurisdictional rules, including minimum-tax regimes, change over time, so verify with tax advisors.
- **Incentives:** Grants, tax credits, free-trade-zone benefits, and duty-drawback schemes can materially change the case. They are conditional (on employment, location, or timing) and policy-dependent. Model them as scenarios and include clawback risk.
- **Currency:** Costs and revenues across the network may be in different currencies. Evaluate in a consistent functional currency, apply expected forward rates, and test local-cost inflation against FX movement. Natural hedges (local sourcing for local sales) reduce exposure.
- **Tariffs and trade policy:** Treat duty rates as scenario variables with explicit probabilities, not constants.

### Sustainability and Regulatory Drivers

- Use an **internal carbon price** as a scenario input where emissions costs are plausible, and test the case with and without it.
- Quantify energy savings, avoided regulatory cost, and customer requirements separately from cost savings so they can be audited.
- Retrofit decisions interact with asset life: electrification of a short-lived asset may not pay back within its remaining life.

### Portfolio Prioritization and Capital Rationing

When projects compete for a finite budget $B$, choose the set that maximizes total NPV:

$$\max \sum_{k} NPV_k\, z_k \quad \text{s.t.}\quad \sum_{k} I_k z_k \le B,\quad z_k\in\{0,1\}$$

Rank by profitability index as a first pass, then solve the knapsack exactly for interdependent sets. Add constraints for mutual exclusivity, prerequisites (for example, a WMS upgrade before automation), and multi-year budgets. Portfolio synergies and cannibalization must be modeled at the portfolio level, since summing standalone cases overstates value.

### Governance, Stage Gates, and Benefit Realization

| Gate | Purpose | Typical decision |
| --- | --- | --- |
| G0 Idea | Strategic fit screen | Proceed to study |
| G1 Concept | Alternatives and rough economics | Fund feasibility |
| G2 Feasibility | Class 4 estimate, validated baseline | Fund detailed design |
| G3 Approval (final investment decision) | Class 3 or better estimate, full business case | Authorize capital |
| G4 Execution control | Cost, schedule, scope tracking | Release funding tranches |
| G5 Post-investment review | Compare actual versus case | Capture lessons, adjust assumptions |

**Benefit realization**

- Assign a named owner to every benefit line and embed it in budgets, so savings flow to the P&L rather than disappearing.
- Separate hard savings (headcount, rent, freight rates) from soft benefits (productivity, avoided cost) and from revenue protection.
- Track benefits against a frozen baseline with agreed measurement rules.
- Run post-investment audits at defined intervals (for example, 12 and 36 months).

### Common Pitfalls

- Comparing against a static baseline when the do-nothing option would itself degrade through volume growth, wage inflation, or lease expiry.
- Counting the same savings in multiple initiatives.
- Omitting one-time costs, dual-running periods, and productivity dips during transition.
- Assuming immediate full benefits instead of a realistic ramp.
- Mixing nominal and real values, or currencies.
- Double counting working-capital release and carrying-cost capital charges.
- Using a single-point forecast with no downside testing.
- Ignoring the financial health and capacity of Tier 2 and Tier 3 suppliers when designing the network.
- Ignoring exit and termination costs and contract lock-ins.
- Optimizing a network on today's tariffs, fuel prices, or wages without scenarios.
- Treating "strategic" as a substitute for quantification, rather than as a labeled, argued component.

### Business Case Checklist

| Item | Question to answer |
| --- | --- |
| Problem statement | What decision is being made and why now? |
| Baseline | Is the do-nothing case dynamic and agreed with finance? |
| Alternatives | Were phasing, leasing, outsourcing, and deferral evaluated? |
| Cash flows | Are they incremental, after tax, with working capital and one-time costs? |
| Discount rate | Is it consistent with the risk and the currency? |
| Estimate class | What is the accuracy range and contingency? |
| Sensitivities | Which drivers swing NPV most, and where is break-even? |
| Scenarios | Are adverse combinations tested? |
| Tier implications | Who funds and owns assets, and who bears volume and termination risk? |
| Financing | Is the chosen structure compared on total cost of capital? |
| Resilience | What is the effect on disruption exposure and recovery time? |
| Governance | Who owns each benefit, and when is the post-investment review? |

**Conclusion**

Capital investment decisions in supply chain networks combine corporate finance with network design. A credible business case builds incremental after-tax cash flows against a dynamic baseline, evaluates total system cost across facilities, transport, inventory, duties, and risk, and applies NPV with transparent assumptions. In multi-tier structures, the allocation of funding, ownership, and risk across tiers through contracts and financing instruments is itself a value lever. Uncertainty is handled through sensitivity, scenario, simulation, and flexibility rather than a single point estimate, and governance with benefit tracking closes the loop so that future cases reflect realized outcomes.

**Related Topics**

- Total cost of ownership and landed cost modeling
- Network design optimization and cost-to-serve analytics
- Supply chain finance, reverse factoring, and dynamic discounting
- Real options valuation for operational flexibility
- Contract design: take-or-pay, tooling ownership, and gain-share agreements
- Resilience metrics: time-to-recover and time-to-survive
- Working capital optimization and the cash conversion cycle
- Capital project governance and stage-gate frameworks
- Lease accounting and asset-light operating models
- Tariff, FX, and carbon-price scenario modeling
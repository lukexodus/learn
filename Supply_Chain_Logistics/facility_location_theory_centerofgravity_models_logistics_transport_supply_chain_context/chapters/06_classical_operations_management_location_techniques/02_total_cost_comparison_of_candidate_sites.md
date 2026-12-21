## Total Cost Comparison of Candidate Sites

Total cost comparison evaluates each candidate site by adding every cost element that depends on location (capital, fixed operating cost, production, transportation, duties, taxes, inventory, and risk) into one comparable figure per site, usually expressed per year or per unit. Sites that look cheap on one dimension, such as low wages or low rent, can be expensive once freight, tariffs, pipeline inventory, and disruption risk are included. The comparison is a quantitative screening and ranking tool, and it normally follows mandatory-requirement screening and precedes (or is combined with) qualitative evaluation.

### Purpose and Scope

**What it answers:** Which candidate site has the lowest all-in cost of serving a defined demand, over a defined horizon, to a defined service level?

**Where it fits:** It is applied to a short list of sites that already pass must-have criteria such as zoning, utilities availability, and permitted use. Its output is a ranked list of annual or lifecycle costs, a per-unit cost, and an understanding of which cost drivers decide the ranking.

**What it does not do:** It does not capture strategic value, labor quality, expansion options, or community and regulatory acceptance unless those are converted into cost estimates or evaluated in a separate qualitative step.

### Principles of a Valid Comparison

1. **Same demand basis.** Every site is costed for the same volume, product mix, and geographic demand pattern.
2. **Same service level.** Delivery time, order fill rate, and capacity must be equivalent. A cheaper site that serves customers more slowly is not a like-for-like alternative unless the service gap is priced.
3. **Same time basis.** All costs are expressed per year, per unit, or as present value over the same horizon.
4. **Same price basis and currency.** Use one currency and a consistent treatment of inflation (either all real or all nominal).
5. **Same scope.** Every cost category is estimated for every site, even if the figure is zero.
6. **Relevant costs only for ranking.** Costs that are identical across all sites do not change the ranking and may be omitted from a differential comparison. They should still be included when the output is used for budgeting or per-unit cost.
7. **No double counting.** A cost represented in one category (for example, an insurance premium) should not also appear in another (for example, an expected-loss estimate for the same hazard).

### Cost Taxonomy

| Category | Typical elements | Behavior | Common data sources |
| --- | --- | --- | --- |
| Upfront capital and one-time | Land, building or construction, fit-out, equipment, relocation, permits, recruitment and training, start-up inefficiency, less grants | One-time, annualized or discounted | Broker quotes, contractor estimates, vendor quotes |
| Fixed operating | Rent or occupancy, maintenance, insurance, security, fixed utilities, salaried management | Fixed per year | Lease terms, facility benchmarks |
| Variable production | Direct labor, materials, energy per unit, packaging, variable overhead | Scales with volume | Wage surveys, bills of materials, utility tariffs |
| Transportation | Inbound freight, outbound freight, drayage, accessorials, expedited shipments | Mostly variable | Carrier quotes, rate tariffs, historical transport data |
| Duties and compliance | Tariffs, customs fees, compliance and brokerage costs | Variable per unit or per shipment | Tariff schedules, customs brokers |
| Taxes and incentives | Property and income taxes, abatements, credits, grants, free-trade-zone benefits | Fixed or variable depending on structure | Tax advisors, local economic development agencies |
| Inventory and working capital | Pipeline inventory, safety stock, additional warehousing | Partly variable, partly fixed | Inventory policy models, finance |
| Risk and contingency | Hazard exposure, currency, political, supply disruption, expected loss | Expected annual cost | Hazard maps, insurance quotes, scenario analysis |
| Exit and residual | Lease break, decommissioning, resale or residual land value | One-time, often at end of horizon | Real estate advisors |

### Mathematical Framework

**Annualized total cost** for candidate site $j$:

$$TC_j = (I_j - G_j)\,\mathrm{CRF}(r,n) + F_j + X_j + (v_j + \delta_j)\,Q + T^{in}_j + T^{out}_j + H_j + R_j$$

where:

- $I_j$ is the gross upfront investment and $G_j$ is upfront grants or incentives.
- $\mathrm{CRF}(r,n)$ is the **capital recovery factor**, which converts a present amount into an equal annual amount over $n$ years at discount rate $r$:

$$\mathrm{CRF}(r,n) = \frac{r(1+r)^n}{(1+r)^n - 1}$$

- $F_j$ is annual fixed operating cost and $X_j$ is annual local taxes net of incentives (negative if incentives exceed taxes).
- $v_j$ is variable production cost per unit, $\delta_j$ is duty per unit, and $Q$ is annual volume.
- $T^{in}_j$ and $T^{out}_j$ are annual inbound and outbound transportation costs.
- $H_j$ is annual location-driven inventory carrying cost.
- $R_j$ is expected annual risk cost.

**Transportation cost.** For outbound flows to demand zones $k$ with annual demand $d_k$:

$$T^{out}_j = \sum_k c_{jk}\, d_k, \qquad c_{jk} = a + b\,\theta\, d^{E}_{jk}$$

where $c_{jk}$ is the rate per unit, $a$ is the distance-independent charge, $b$ is the rate per unit of distance, $\theta$ is a road circuity factor that converts straight-line distance $d^{E}_{jk}$ to road distance, and the same structure applies to inbound flows. Actual carrier rates often have minimum charges, mode differences, and tapering with distance, so quotes or historical lane data are preferred over a single formula whenever available.

**Inventory cost.** Longer transit adds pipeline inventory and typically more safety stock:

$$H_j = h\,P\,\frac{L_j}{365}\,Q + SS_j$$

where $h$ is the annual inventory carrying rate, $P$ is unit value, $L_j$ is average transit days, and $SS_j$ is the additional safety-stock carrying cost attributable to the site's lead time and variability.

**Expected risk cost.** For risk events $e$ with annual probability $p_{je}$ and loss $\ell_{je}$:

$$R_j = \sum_e p_{je}\,\ell_{je}$$

**Present-value and equivalent annual cost.** For a horizon of $n$ years with annual recurring cost $A_{jt}$ in year $t$:

$$PVC_j = (I_j - G_j) + \sum_{t=1}^{n} \frac{A_{jt}}{(1+r)^t}, \qquad EAC_j = PVC_j \cdot \mathrm{CRF}(r,n)$$

For constant recurring cost, $EAC_j$ equals the annualized total cost $TC_j$ above. Equivalent annual cost also allows fair comparison when sites have different useful lives.

**After-tax recurring cost.** With income tax rate $\tau$ and depreciation $D_{jt}$ on capital, a simplified after-tax cost stream is:

$$A_{jt} = (1-\tau)\,C_{jt} - \tau\,D_{jt}$$

where $C_{jt}$ is deductible operating cost in year $t$. Rules for depreciation and incentives vary by jurisdiction and should be confirmed with a tax advisor.

**Per-unit cost and decision rule:**

$$c_j = \frac{TC_j}{Q}, \qquad j^* = \arg\min_{j \in \mathcal{F}} TC_j$$

where $\mathcal{F}$ is the set of feasible sites that satisfy capacity and mandatory requirements.

### Comparison Workflow

```mermaid
flowchart TD
    A["Define short list, demand basis, service level, horizon"] --> B["Build common cost template for all sites"]
    B --> C["Estimate capital and one-time costs net of grants"]
    C --> D["Estimate fixed operating costs and taxes"]
    D --> E["Estimate variable production, freight, and duties"]
    E --> F["Estimate inventory and risk costs"]
    F --> G["Annualize or discount to a common basis"]
    G --> H["Rank sites and compute per-unit cost"]
    H --> I["Run scenario, sensitivity, and break-even analysis"]
    I --> J{"Ranking robust?"}
    J -->|"Yes"| K["Apply qualitative and strategic review"]
    J -->|"No"| L["Refine estimates for key drivers"]
    L --> I
    K --> M["Recommend site and document assumptions"]
```

### Annualized Versus Multi-Year NPV Comparison

| Aspect | Annualized (equivalent annual cost) | Multi-year NPV |
| --- | --- | --- |
| Best used when | Annual costs are roughly stable and horizons are similar | Costs grow or change by year, ramp-up is phased, incentives or tax shields have specific timing |
| Inputs | Steady-state annual figures | Year-by-year cash flows |
| Effort | Lower | Higher |
| Main risk | Hides timing effects | Sensitive to discount rate and long-range forecasts |
| Equivalence | For constant recurring costs, EAC equals annualized total cost | Convert to EAC to compare unequal lives |

### Worked Scenario

**Example**

A manufacturer needs a plant supplying 100,000 units per year. Three candidate sites remain on the short list. All figures are illustrative.

- **S1:** urban site in an existing building near the main market (high occupancy and labor cost, short transit).
- **S2:** new building in a suburban industrial park (balanced cost profile).
- **S3:** low-cost remote or offshore region (lowest production cost, long transit, import duty, higher disruption risk, upfront grant).

Common assumptions: discount rate 8%, horizon 10 years, so $\mathrm{CRF}(0.08,10) = 0.14903$. Unit value is 90 USD and the inventory carrying rate is 20% per year.

| Input | S1 | S2 | S3 |
| --- | --- | --- | --- |
| Gross upfront investment (USD) | 5,000,000 | 8,000,000 | 12,000,000 |
| Upfront grant (USD) | 0 | 0 | 1,500,000 |
| Fixed operating cost (USD/yr) | 1,100,000 | 900,000 | 1,000,000 |
| Local taxes net of incentives (USD/yr) | 180,000 | 90,000 | −60,000 |
| Production variable cost (USD/unit) | 51.00 | 46.00 | 33.00 |
| Inbound freight (USD/unit) | 3.00 | 3.50 | 5.50 |
| Outbound freight (USD/unit) | 4.00 | 5.50 | 9.50 |
| Duty (USD/unit) | 0.00 | 0.00 | 2.00 |
| Average transit (days) | 2 | 5 | 28 |
| Extra safety-stock carrying cost (USD/yr) | 20,000 | 45,000 | 150,000 |
| Expected annual risk cost (USD/yr) | 60,000 | 40,000 | 250,000 |

#### Step 1: Annualize capital

For S3: $(12{,}000{,}000 - 1{,}500{,}000) \times 0.14903 \approx 1{,}564{,}810$ per year. S1 and S2 follow the same calculation.

#### Step 2: Compute pipeline inventory

For S3: $0.20 \times 90 \times 28 / 365 \approx 1.381$ USD per unit, or about 138,082 per year at 100,000 units.

#### Step 3: Assemble the annual cost

| Component (USD/yr) | S1 | S2 | S3 |
| --- | --- | --- | --- |
| Annualized capital | 745,147 | 1,192,236 | 1,564,810 |
| Fixed operating | 1,100,000 | 900,000 | 1,000,000 |
| Net local taxes | 180,000 | 90,000 | −60,000 |
| Production variable | 5,100,000 | 4,600,000 | 3,300,000 |
| Inbound freight | 300,000 | 350,000 | 550,000 |
| Outbound freight | 400,000 | 550,000 | 950,000 |
| Duties | 0 | 0 | 200,000 |
| Pipeline inventory | 9,863 | 24,658 | 138,082 |
| Safety stock | 20,000 | 45,000 | 150,000 |
| Expected risk cost | 60,000 | 40,000 | 250,000 |
| **Total annual cost** | **7,915,010** | **7,791,893** | **8,042,892** |
| **Cost per unit** | **79.15** | **77.92** | **80.43** |
| Premium over lowest | 123,117 (1.58%) | lowest | 250,998 (3.22%) |

Component figures are rounded, so a column may differ from its total by 1 USD.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-label="Annual cost composition by candidate site (svg_diagram)">
<title>Annual Cost Composition by Candidate Site (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Annual Cost Composition by Candidate Site (svg_diagram)</text>
<text x="122" y="95" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="end" fill="#111827">Site S1</text>
<text x="122" y="155" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="end" fill="#111827">Site S2</text>
<text x="122" y="215" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="end" fill="#111827">Site S3</text>
<rect x="130" y="70" width="47.7" height="40" fill="#2563eb" />
<rect x="177.7" y="70" width="81.9" height="40" fill="#7c3aed" />
<rect x="259.6" y="70" width="326.4" height="40" fill="#059669" />
<rect x="586" y="70" width="44.8" height="40" fill="#d97706" />
<rect x="630.8" y="70" width="1.9" height="40" fill="#0891b2" />
<rect x="632.7" y="70" width="3.8" height="40" fill="#6b7280" />
<text x="644" y="95" font-family="Arial, sans-serif" font-size="12" fill="#111827">7.92M</text>
<rect x="130" y="130" width="76.3" height="40" fill="#2563eb" />
<rect x="206.3" y="130" width="63.4" height="40" fill="#7c3aed" />
<rect x="269.7" y="130" width="294.4" height="40" fill="#059669" />
<rect x="564.1" y="130" width="57.6" height="40" fill="#d97706" />
<rect x="621.7" y="130" width="4.5" height="40" fill="#0891b2" />
<rect x="626.2" y="130" width="2.6" height="40" fill="#6b7280" />
<text x="637" y="155" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">7.79M (lowest)</text>
<rect x="130" y="190" width="100.1" height="40" fill="#2563eb" />
<rect x="230.1" y="190" width="60.2" height="40" fill="#7c3aed" />
<rect x="290.3" y="190" width="211.2" height="40" fill="#059669" />
<rect x="501.5" y="190" width="96" height="40" fill="#d97706" />
<rect x="597.5" y="190" width="12.8" height="40" fill="#dc2626" />
<rect x="610.3" y="190" width="18.4" height="40" fill="#0891b2" />
<rect x="628.7" y="190" width="16" height="40" fill="#6b7280" />
<text x="653" y="215" font-family="Arial, sans-serif" font-size="12" fill="#111827">8.04M</text>
<line x1="130" y1="250" x2="642" y2="250" stroke="#111827" stroke-width="1.2" />
<line x1="130" y1="250" x2="130" y2="255" stroke="#111827" />
<line x1="258" y1="250" x2="258" y2="255" stroke="#111827" />
<line x1="386" y1="250" x2="386" y2="255" stroke="#111827" />
<line x1="514" y1="250" x2="514" y2="255" stroke="#111827" />
<line x1="642" y1="250" x2="642" y2="255" stroke="#111827" />
<text x="130" y="270" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">0</text>
<text x="258" y="270" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">2M</text>
<text x="386" y="270" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">4M</text>
<text x="514" y="270" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">6M</text>
<text x="642" y="270" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">8M</text>
<text x="386" y="292" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Annual total cost (USD per year)</text>
<rect x="30" y="320" width="12" height="12" fill="#2563eb" />
<text x="48" y="330" font-family="Arial, sans-serif" font-size="11" fill="#374151">Annualized capital</text>
<rect x="180" y="320" width="12" height="12" fill="#7c3aed" />
<text x="198" y="330" font-family="Arial, sans-serif" font-size="11" fill="#374151">Fixed operating + net taxes</text>
<rect x="380" y="320" width="12" height="12" fill="#059669" />
<text x="398" y="330" font-family="Arial, sans-serif" font-size="11" fill="#374151">Production variable</text>
<rect x="520" y="320" width="12" height="12" fill="#d97706" />
<text x="538" y="330" font-family="Arial, sans-serif" font-size="11" fill="#374151">Inbound + outbound freight</text>
<rect x="30" y="348" width="12" height="12" fill="#dc2626" />
<text x="48" y="358" font-family="Arial, sans-serif" font-size="11" fill="#374151">Duties</text>
<rect x="180" y="348" width="12" height="12" fill="#0891b2" />
<text x="198" y="358" font-family="Arial, sans-serif" font-size="11" fill="#374151">Inventory (pipeline + safety stock)</text>
<rect x="420" y="348" width="12" height="12" fill="#6b7280" />
<text x="438" y="358" font-family="Arial, sans-serif" font-size="11" fill="#374151">Expected risk cost</text>
</svg>

#### Step 4: Interpret

- **Production cost alone** favors S3 (33 versus 46 and 51 USD per unit). **Landed variable cost** (production plus freight and duty) also favors S3 at 50 USD per unit versus 55 for S2 and 58 for S1.
- **Total cost** reverses the result. S3 carries the highest annualized capital, the largest inventory and risk costs, and a heavy freight burden, so it ends up about 3.2% above S2. S2 is the lowest-cost site at about 7.79 million USD per year, or 77.92 USD per unit.
- S3's lower variable cost still matters. It makes S3 increasingly attractive as volume grows, as the break-even analysis below shows.

### Sensitivity, Scenario, and Break-Even Analysis

A ranking based on point estimates is only as reliable as the inputs behind it. Three complementary checks are standard.

**1. Scenario analysis.** Each scenario changes one or more drivers and recomputes all sites (annual total cost in USD):

| Scenario | S1 | S2 | S3 | Lowest |
| --- | --- | --- | --- | --- |
| Base | 7,915,010 | 7,791,893 | 8,042,892 | S2 |
| Freight +20% | 8,055,010 | 7,971,893 | 8,342,892 | S2 |
| Tariff removed | 7,915,010 | 7,791,893 | 7,842,892 | S2 |
| Production cost +20% | 8,935,010 | 8,711,893 | 8,702,892 | S3 |
| Risk cost ×2 | 7,975,010 | 7,831,893 | 8,292,892 | S2 |
| Discount rate 12% | 8,054,784 | 8,015,531 | 8,336,416 | S2 |
| Tariff removed and risk ×0.5 | 7,885,010 | 7,771,893 | 7,717,892 | S3 |

S2 is the lowest-cost site under most single-factor changes. S3 becomes the lowest only under a uniform 20% rise in production costs (because S2's larger production base is penalized more) or when the tariff is removed and risk is halved together.

**2. One-at-a-time sensitivity (tornado view).** The table shows the premium of S3 over S2 (S3 minus S2, USD per year) when a single driver is moved while others stay at base values. A negative value means S3 would be cheaper. Each driver is applied uniformly to all sites.

| Driver | Low case | Premium at low | High case | Premium at high |
| --- | --- | --- | --- | --- |
| Production cost | −20% | +510,998 | +20% | −9,002 |
| Freight rates | −20% | +130,998 | +20% | +370,998 |
| Tariff | −20% | +210,998 | +20% | +290,998 |
| Expected risk cost | −20% | +208,998 | +20% | +292,998 |
| Annual volume | 80,000 | +328,313 | 120,000 | +173,683 |
| Discount rate | 6% | +218,095 | 10% | +285,288 |

The base premium is +250,998. Production cost and annual volume have the widest swings, so they deserve the most careful estimation.

**3. Break-even values.** S3 would tie S2 if its production cost fell from 33.00 to about 30.49 USD per unit, a reduction of about 2.51 USD per unit (250,998 divided by 100,000 units).

**4. Volume crossovers.** Cost-volume (break-even) analysis models each site as a straight line $TC_j(Q) = F_j + v_j Q$, where $F_j$ collects all volume-independent annual costs and $v_j$ all per-unit costs. Two sites cost the same at the crossover volume $Q_{ij} = (F_j - F_i)/(v_i - v_j)$. Using the figures in this example, the volume-independent components give $F$ of about 2.11 million (S1), 2.27 million (S2), and 2.90 million (S3) USD per year, and the per-unit components give $v$ of about 58.10, 55.25, and 51.38 USD. The crossovers are:

| Pair | Crossover volume (units/yr) |
| --- | --- |
| S1 and S2 | about 56,832 |
| S2 and S3 | about 164,929 |
| S1 and S3 | about 119,036 |

S1 is cheapest below about 56,800 units per year, S2 between about 56,800 and 164,900, and S3 above about 164,900. The S1–S3 crossover is not a decision point because S2 is cheaper than both at that volume. The recommendation therefore depends on how confident the volume forecast is. If demand is expected to grow well beyond 165,000 units, S3's cost structure becomes attractive, particularly if the tariff or risk cost can be reduced.

### Python Implementation

```python
from dataclasses import dataclass

@dataclass
class Site:
    name: str
    capital: float        # gross upfront investment (USD)
    grant: float          # upfront grants or incentives (USD)
    fixed_opex: float     # annual fixed operating cost (USD/yr)
    prod_var: float       # production variable cost (USD/unit)
    inbound: float        # inbound freight (USD/unit)
    outbound: float       # outbound freight (USD/unit)
    duty: float           # tariffs and duties (USD/unit)
    transit_days: float   # average days in transit to demand
    safety_stock: float   # extra safety-stock carrying cost (USD/yr)
    net_tax: float        # local taxes net of incentives (USD/yr)
    risk: float           # expected annual risk cost (USD/yr)

SITES = [
    Site("S1", 5_000_000, 0, 1_100_000, 51.0, 3.0, 4.0, 0.0, 2, 20_000, 180_000, 60_000),
    Site("S2", 8_000_000, 0, 900_000, 46.0, 3.5, 5.5, 0.0, 5, 45_000, 90_000, 40_000),
    Site("S3", 12_000_000, 1_500_000, 1_000_000, 33.0, 5.5, 9.5, 2.0, 28, 150_000, -60_000, 250_000),
]

UNIT_VALUE, CARRY_RATE = 90.0, 0.20

def crf(r, n):
    return r * (1 + r) ** n / ((1 + r) ** n - 1)

def annual_cost(s, q=100_000, r=0.08, n=10, prod=1.0, freight=1.0, duty=1.0, risk=1.0):
    parts = {
        "capital":  (s.capital - s.grant) * crf(r, n),
        "fixed+tax": s.fixed_opex + s.net_tax,
        "production": s.prod_var * prod * q,
        "freight":  (s.inbound + s.outbound) * freight * q,
        "duties":   s.duty * duty * q,
        "inventory": CARRY_RATE * UNIT_VALUE * s.transit_days / 365 * q + s.safety_stock,
        "risk":     s.risk * risk,
    }
    return parts, sum(parts.values())

print("Base case (Q = 100,000 units/yr, 8%, 10 years)")
totals = {}
for s in SITES:
    parts, tot = annual_cost(s)
    totals[s.name] = tot
    print(f"  {s.name}: total = {tot:>10,.0f}   per unit = {tot / 100_000:6.2f}")
best = min(totals, key=totals.get)
print("  Lowest total cost:", best)
for name, tot in totals.items():
    print(f"  {name} premium over {best}: {tot - totals[best]:>9,.0f} ({tot / totals[best] - 1:.2%})")

print("\nNaive production-cost-only view (USD/unit):",
      {s.name: s.prod_var for s in SITES})
print("Landed variable cost incl. freight and duties (USD/unit):",
      {s.name: s.prod_var + s.inbound + s.outbound + s.duty for s in SITES})

# Present-value cross-check: equivalent annual cost = PV of costs x CRF
print("\nPV cross-check (EAC should equal annual total):")
for s in SITES:
    parts, tot = annual_cost(s)
    recurring = tot - parts["capital"]
    pv = (s.capital - s.grant) + recurring * (1 - 1.08 ** -10) / 0.08
    print(f"  {s.name}: PV = {pv:>11,.0f}   EAC = {pv * crf(0.08, 10):>10,.0f}")

# Scenario analysis
scenarios = {
    "Base": {},
    "Freight +20%": {"freight": 1.2},
    "Tariff removed": {"duty": 0.0},
    "Production cost +20%": {"prod": 1.2},
    "Risk cost x2": {"risk": 2.0},
    "Discount rate 12%": {"r": 0.12},
    "Tariff removed + risk x0.5": {"duty": 0.0, "risk": 0.5},
}
print("\nScenario analysis (annual total cost, USD):")
for label, kw in scenarios.items():
    t = {s.name: annual_cost(s, **kw)[1] for s in SITES}
    print(f"  {label:28s} S1={t['S1']:>10,.0f}  S2={t['S2']:>10,.0f}  "
          f"S3={t['S3']:>10,.0f}  winner={min(t, key=t.get)}")

# Break-even production cost for S3 to tie S2, and cost-volume crossovers
gap = totals["S3"] - totals["S2"]
print(f"\nS3 production cost needed to tie S2: {33.0 - gap / 100_000:.2f} USD/unit")

def fixed_and_variable(s, r=0.08, n=10):
    parts, _ = annual_cost(s, q=1)
    F = parts["capital"] + parts["fixed+tax"] + s.safety_stock + parts["risk"]
    v = parts["production"] + parts["freight"] + parts["duties"] + (parts["inventory"] - s.safety_stock)
    return F, v

fv = {s.name: fixed_and_variable(s) for s in SITES}
def crossover(a, b):
    (F1, v1), (F2, v2) = fv[a], fv[b]
    return (F2 - F1) / (v1 - v2)
print("Crossover volumes (units/yr):",
      {p: round(crossover(*p.split('-'))) for p in ("S1-S2", "S2-S3", "S1-S3")})
```

**Output**

```text
Base case (Q = 100,000 units/yr, 8%, 10 years)
  S1: total =  7,915,010   per unit =  79.15
  S2: total =  7,791,893   per unit =  77.92
  S3: total =  8,042,892   per unit =  80.43
  Lowest total cost: S2
  S1 premium over S2:   123,117 (1.58%)
  S2 premium over S2:         0 (0.00%)
  S3 premium over S2:   250,998 (3.22%)

Naive production-cost-only view (USD/unit): {'S1': 51.0, 'S2': 46.0, 'S3': 33.0}
Landed variable cost incl. freight and duties (USD/unit): {'S1': 58.0, 'S2': 55.0, 'S3': 50.0}

PV cross-check (EAC should equal annual total):
  S1: PV =  53,110,364   EAC =  7,915,010
  S2: PV =  52,284,239   EAC =  7,791,893
  S3: PV =  53,968,459   EAC =  8,042,892

Scenario analysis (annual total cost, USD):
  Base                         S1= 7,915,010  S2= 7,791,893  S3= 8,042,892  winner=S2
  Freight +20%                 S1= 8,055,010  S2= 7,971,893  S3= 8,342,892  winner=S2
  Tariff removed               S1= 7,915,010  S2= 7,791,893  S3= 7,842,892  winner=S2
  Production cost +20%         S1= 8,935,010  S2= 8,711,893  S3= 8,702,892  winner=S3
  Risk cost x2                 S1= 7,975,010  S2= 7,831,893  S3= 8,292,892  winner=S2
  Discount rate 12%            S1= 8,054,784  S2= 8,015,531  S3= 8,336,416  winner=S2
  Tariff removed + risk x0.5   S1= 7,885,010  S2= 7,771,893  S3= 7,717,892  winner=S3

S3 production cost needed to tie S2: 30.49 USD/unit
Crossover volumes (units/yr): {'S1-S2': 56832, 'S2-S3': 164929, 'S1-S3': 119036}
```

Printed values may differ in the last digit across Python versions and platforms because of floating-point rounding.

### Integrating Qualitative and Risk Considerations

Total cost provides an economic ranking but not a complete decision.

- **Use cost as one criterion in a broader evaluation.** When sites are close in cost, as S1 and S2 are here (about 1.6% apart), factors such as workforce quality, expansion potential, labor relations, customer proximity, and regulatory climate can reasonably decide the outcome. Differences smaller than the uncertainty in the estimates should be treated as ties.
- **Avoid double counting risk.** If an expected loss is already included in the cost model, the same hazard should not also receive a penalty in a separate scoring step. Conversely, risks that cannot be priced reliably can be handled in the qualitative review.
- **Treat unquantified strategic value separately.** Options for future expansion, access to a talent cluster, or supply base proximity may justify a premium. State the premium explicitly so decision makers can judge it.
- **Test financing and incentive structures.** A grant, tax holiday, or subsidized loan can change the ranking, so check conditions, clawback provisions, and timing.

### Data Sources and Estimation Practices

- **Capital and occupancy:** broker quotes, contractor estimates, and equipment vendor quotes, with contingency allowances noted explicitly.
- **Labor and production:** local wage surveys, benefit and payroll tax rates, productivity and learning-curve assumptions.
- **Transportation:** carrier bids, historical shipment data by lane, mode-specific rates, fuel surcharges, and accessorials.
- **Duties and compliance:** tariff schedules and classification rulings, trade agreement eligibility, and customs broker input.
- **Taxes and incentives:** tax advisors and economic development agencies, with conditions such as job-creation commitments.
- **Inventory:** inventory policy models using each site's lead time and lead time variability.
- **Risk:** hazard maps, insurance quotes, and structured scenario judgment, ideally with ranges rather than single numbers.

Where estimates are uncertain, use ranges or three-point (low, base, high) values and propagate them through the scenario or simulation analysis. Monte Carlo simulation of cost drivers can estimate the probability that each site is the cheapest, though results depend on the assumed distributions.

### Common Pitfalls

1. **Comparing only labor or rent.** A single attractive cost line can hide larger penalties elsewhere.
2. **Omitting freight, duties, or inventory.** These costs often reverse the ranking of low-cost production regions.
3. **Mixing time bases.** Upfront capital must be annualized or discounted before being added to annual operating costs.
4. **Ignoring grants and incentives.** Equally wrong is treating incentives as certain without checking conditions and timing.
5. **Inconsistent scope.** One site's estimate includes training or relocation while another's does not.
6. **Using different inflation or currency assumptions across sites.** Convert to one currency and one price basis.
7. **Treating risk as zero.** Excluding expected disruption cost favors higher-risk sites.
8. **Over-trusting a single point estimate.** A 1–3% gap is usually inside the margin of error. Sensitivity analysis is needed before a ranking is presented.
9. **Ignoring capacity and feasibility.** A site must be able to physically handle the planned volume before cost is compared.
10. **Using stale data.** Freight rates, tariffs, and energy prices change, so record the date and source of each input.

### Practical Guidelines

- Build one standard cost template and populate it for every site, even when an entry is zero.
- State the demand basis, horizon, discount rate, and price basis at the top of the analysis.
- Show cost per unit alongside total annual cost so results are comparable across volume assumptions.
- Cross-check the annualized result against a present-value calculation.
- Present scenario, tornado, and crossover results with the base ranking so reviewers see how fragile or robust it is.
- Label every estimate as quoted, benchmarked, or judgmental.
- Refresh the model when major inputs change, and keep the assumptions log with the recommendation.

**Key Points**

- Total cost comparison adds all location-dependent cost elements (capital, fixed operating, production, transport, duties, taxes and incentives, inventory, and risk) on a common basis.
- Capital must be annualized with the capital recovery factor, or all costs must be discounted to present value. For constant recurring costs, the two methods give the same ranking.
- A site with the lowest production or labor cost is not necessarily the lowest-cost site once freight, tariffs, pipeline and safety-stock inventory, and expected risk are included.
- Scenario analysis, one-at-a-time sensitivity, break-even values, and volume crossovers show how robust a ranking is and which inputs deserve better estimates.
- Differences within the uncertainty of the estimates should be treated as ties and resolved with qualitative and strategic criteria.
- A transparent assumptions log is as important as the arithmetic.

**Conclusion**

Total cost comparison of candidate sites turns a set of dissimilar cost advantages and penalties into a single, defensible economic ranking. Its value comes less from the final number than from the discipline of using a common scope and time basis, exposing hidden costs such as freight, tariffs, inventory, and risk, and testing how the ranking changes when assumptions move. Combined with sensitivity analysis and a qualitative review, it supports a site recommendation that decision makers can understand and challenge.

**Related Topics**

- Cost-volume (break-even) analysis and crossover volumes
- Capital recovery factor, net present value, and equivalent annual cost
- Total landed cost and total cost of ownership modeling
- Transportation rate structures and lane-based freight costing
- Inventory effects of lead time: pipeline stock and safety stock
- Tariffs, duties, free-trade zones, and incentive modeling
- Expected-loss and scenario-based risk costing
- Monte Carlo simulation of site cost uncertainty
- Weighted-factor scoring and qualitative site evaluation
- Minimax regret and robust decision criteria for site selection
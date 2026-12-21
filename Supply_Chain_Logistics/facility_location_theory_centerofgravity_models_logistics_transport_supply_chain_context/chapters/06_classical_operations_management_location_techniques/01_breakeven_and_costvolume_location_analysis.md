## Break-Even and Cost-Volume Location Analysis

Break-even and cost-volume location analysis compares candidate sites by expressing each site's annual total cost as a function of production or throughput volume. Because sites differ in fixed costs (land, buildings, equipment, leases, salaried staff) and variable costs (labor, materials, freight, utilities, duties), the cheapest site depends on how much volume the facility will actually handle. The technique finds the volume ranges in which each site is economically preferred and the **crossover (indifference) volumes** where the preferred site changes. It is a classical, quantitative screening tool. It is typically applied to a short list of candidate sites that already satisfy mandatory requirements, before qualitative and risk factors are weighed.

### Core Concepts

**Fixed costs ($F_j$):** annual costs at site $j$ that do not vary with volume within the relevant range. Examples are land or lease payments, property tax, insurance, annualized building and equipment capital, and salaried management.

**Variable costs ($v_j$):** cost per unit at site $j$ that scales with volume. Examples are direct labor, materials, utilities usage, inbound and outbound freight per unit, and per-unit duties.

**Total cost function** for site $j$ at annual volume $Q$:

$$TC_j(Q) = F_j + v_j\,Q$$

**Contribution margin:** price minus variable cost per unit, $CM_j = p - v_j$. It is the amount each unit contributes toward covering fixed cost and then profit.

**Break-even volume** for site $j$ is the volume at which revenue equals total cost:

$$Q^{BE}_j = \frac{F_j}{p - v_j}, \qquad p > v_j$$

**Crossover (indifference) volume** between sites $i$ and $j$ is the volume at which their total costs are equal:

$$F_i + v_i\,Q_{ij} = F_j + v_j\,Q_{ij} \;\;\Rightarrow\;\; Q_{ij} = \frac{F_j - F_i}{v_i - v_j}$$

A positive crossover exists only if the site with the higher fixed cost has the lower variable cost. If one site has both higher fixed cost and higher variable cost, it is **dominated** and is never the cheapest at any volume.

**Lower envelope** of the cost lines:

$$TC^*(Q) = \min_{j} \; TC_j(Q)$$

The envelope is piecewise linear and concave. Each segment is a volume range in which one site is optimal, and each kink is a crossover volume.

**Operating leverage** is the degree to which profit responds to a change in volume. Sites with high fixed cost and low variable cost have high leverage: they gain more per extra unit when volume is high and lose more when volume is low.

$$DOL_j(Q) = \frac{(p - v_j)\,Q}{(p - v_j)\,Q - F_j}$$

**Margin of safety** is the proportional distance of forecast volume above break-even:

$$MoS_j = \frac{Q - Q^{BE}_j}{Q}$$

### Graphical View

Plotting each site's total cost line against volume gives an immediate picture of which site is cheapest where. The thick gray trace is the lower envelope.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Total cost lines and lower envelope by annual volume (svg_diagram)">
<title>Total Cost Lines and Lower Envelope by Annual Volume (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" stroke="#d1d5db" />
<text x="380" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" text-anchor="middle" fill="#111827">Total Cost Lines and Lower Envelope by Annual Volume (svg_diagram)</text>
<rect x="80" y="50" width="200" height="280" fill="#2563eb" opacity="0.07" />
<rect x="280" y="50" width="200" height="280" fill="#d97706" opacity="0.07" />
<rect x="480" y="50" width="200" height="280" fill="#059669" opacity="0.07" />
<line x1="80" y1="250" x2="680" y2="250" stroke="#e5e7eb" />
<line x1="80" y1="170" x2="680" y2="170" stroke="#e5e7eb" />
<line x1="80" y1="90" x2="680" y2="90" stroke="#e5e7eb" />
<line x1="80" y1="330" x2="680" y2="330" stroke="#111827" stroke-width="1.5" />
<line x1="80" y1="50" x2="80" y2="330" stroke="#111827" stroke-width="1.5" />
<text x="74" y="334" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">0</text>
<text x="74" y="254" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">200k</text>
<text x="74" y="174" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">400k</text>
<text x="74" y="94" font-family="Arial, sans-serif" font-size="11" text-anchor="end" fill="#374151">600k</text>
<text x="80" y="348" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">0</text>
<text x="280" y="348" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">10,000</text>
<text x="480" y="348" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">20,000</text>
<text x="680" y="348" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#374151">30,000</text>
<text x="380" y="372" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827">Annual volume Q (units per year)</text>
<text x="22" y="190" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#111827" transform="rotate(-90 22 190)">Total annual cost (USD)</text>
<polyline points="80,290 280,210 480,170 680,146" fill="none" stroke="#111827" stroke-opacity="0.18" stroke-width="10" stroke-linejoin="round" />
<line x1="80" y1="290" x2="680" y2="50" stroke="#2563eb" stroke-width="2" />
<line x1="80" y1="250" x2="680" y2="130" stroke="#d97706" stroke-width="2" />
<line x1="80" y1="218" x2="680" y2="146" stroke="#059669" stroke-width="2" />
<text x="686" y="54" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2563eb">Site A</text>
<text x="686" y="127" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#d97706">Site B</text>
<text x="686" y="152" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#059669">Site C</text>
<line x1="280" y1="210" x2="280" y2="330" stroke="#6b7280" stroke-dasharray="4,3" />
<line x1="480" y1="170" x2="480" y2="330" stroke="#6b7280" stroke-dasharray="4,3" />
<circle cx="280" cy="210" r="4" fill="#111827" />
<circle cx="480" cy="170" r="4" fill="#111827" />
<text x="284" y="200" font-family="Arial, sans-serif" font-size="11" fill="#111827">Q(A,B) = 10,000</text>
<text x="484" y="160" font-family="Arial, sans-serif" font-size="11" fill="#111827">Q(B,C) = 20,000</text>
<text x="180" y="318" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1e3a8a">A is cheapest</text>
<text x="380" y="318" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#92400e">B is cheapest</text>
<text x="580" y="318" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#065f46">C is cheapest</text>
</svg>

### Analysis Procedure

```mermaid
flowchart TD
    A["Define short list of feasible sites and planning horizon"] --> B["Estimate annual fixed cost F_j per site"]
    B --> C["Estimate variable cost per unit v_j per site, including freight and duties"]
    C --> D["Annualize capital and adjust for incentives and taxes"]
    D --> E["Remove dominated sites"]
    E --> F["Compute crossover volumes and lower envelope"]
    F --> G["Compare forecast volume to optimal ranges"]
    G --> H{"Forecast near a crossover?"}
    H -->|"No"| I["Economic ranking is robust"]
    H -->|"Yes"| J["Run sensitivity and scenario analysis"]
    J --> K["Apply capacity, risk, and qualitative factors"]
    I --> K
    K --> L["Select site or phased option"]
```

### Building the Cost Inputs

**Fixed cost items.** Land purchase or lease, building construction or rent, equipment, property taxes, insurance, fixed utilities, security, and salaried staff. Capital outlays must be converted to an annual equivalent so they are comparable to annual operating costs. The **capital recovery factor** converts a present investment $P$ into an equal annual amount over $n$ years at discount rate $i$:

$$A = P \cdot \frac{i(1+i)^n}{(1+i)^n - 1}$$

For example, an investment of 2,000,000 over 15 years at 8% has a factor of about 0.11683, giving an annual equivalent of about 233,659.

**Variable cost items.** Direct labor, raw materials, energy tied to output, packaging, inbound freight from suppliers, outbound freight to customers, per-unit duties, and variable handling charges. Location strongly affects labor rates, freight, and duties, so $v_j$ should be a **landed** per-unit figure:

$$v_j = v^{prod}_j + t^{in}_j + t^{out}_j + \delta_j$$

where $v^{prod}_j$ is production variable cost, $t^{in}_j$ and $t^{out}_j$ are inbound and outbound transport cost per unit, and $\delta_j$ is per-unit duty or tariff.

**Incentives.** Tax abatements and grants reduce $F_j$ or $v_j$ depending on how they are structured (for example, a property tax abatement lowers fixed cost, while a per-employee wage subsidy lowers variable cost). Model each incentive in the category where it actually acts.

### Worked Scenario

**Example**

Three sites are being compared for a plant. Annual fixed costs and variable costs per unit are:

| Site | Fixed cost (USD/yr) | Variable cost (USD/unit) |
| --- | --- | --- |
| A | 100,000 | 20 |
| B | 200,000 | 10 |
| C | 280,000 | 6 |

**Step 1: Crossover volumes.**

$$Q_{AB} = \frac{200{,}000 - 100{,}000}{20 - 10} = 10{,}000$$



$$Q_{BC} = \frac{280{,}000 - 200{,}000}{10 - 6} = 20{,}000$$



$$Q_{AC} = \frac{280{,}000 - 100{,}000}{20 - 6} \approx 12{,}857$$

**Step 2: Optimal ranges.** Site A is cheapest below 10,000 units per year, B between 10,000 and 20,000, and C above 20,000. The A–C crossover at about 12,857 lies inside B's range and does not matter, because B beats both A and C there.

**Step 3: Verify with total costs at selected volumes.**

| Volume Q | TC of A | TC of B | TC of C | Cheapest |
| --- | --- | --- | --- | --- |
| 5,000 | 200,000 | 250,000 | 310,000 | A |
| 15,000 | 400,000 | 350,000 | 370,000 | B |
| 30,000 | 700,000 | 500,000 | 460,000 | C |

**Step 4: Profit view.** With a selling price of 40 per unit and forecast volume 15,000:

| Site | Contribution margin | Break-even volume | Profit at 15,000 | Operating leverage | Margin of safety |
| --- | --- | --- | --- | --- | --- |
| A | 20 | 5,000 | 200,000 | 1.50 | 66.7% |
| B | 30 | 6,667 | 250,000 | 1.80 | 55.6% |
| C | 34 | 8,235 | 230,000 | 2.22 | 45.1% |

Site B is most profitable at the base forecast, but C carries the highest operating leverage and the thinnest margin of safety. A shortfall in volume hurts C most, and a surge benefits it most.

**Step 5: Sensitivity of crossovers.** The crossover is a ratio of the fixed-cost difference to the variable-cost difference, so small variable-cost changes can move it substantially. If B's variable cost rises by 10% from 10 to 11:

$$Q_{AB} = \frac{100{,}000}{20 - 11} \approx 11{,}111, \qquad Q_{BC} = \frac{80{,}000}{11 - 6} = 16{,}000$$

B's optimal range shrinks from 10,000–20,000 to about 11,111–16,000. Local sensitivity of a crossover $Q^* = \Delta F / \Delta v$ is:

$$\frac{\partial Q^*}{\partial \Delta F} = \frac{1}{\Delta v}, \qquad \frac{\partial Q^*}{\partial \Delta v} = -\frac{\Delta F}{(\Delta v)^2} = -\frac{Q^*}{\Delta v}$$

When $\Delta v$ is small, the crossover becomes very sensitive to errors in either cost estimate.

**Step 6: Demand scenarios.** Suppose volume may be 8,000 (probability 0.3), 15,000 (0.5), or 28,000 (0.2). The expected volume is 15,500. Because total cost is linear in $Q$, expected cost equals $F_j + v_j\,E[Q]$ for a risk-neutral decision maker.

| Site | Expected cost | Regret at 8,000 | Regret at 15,000 | Regret at 28,000 | Maximum regret |
| --- | --- | --- | --- | --- | --- |
| A | 410,000 | 0 | 50,000 | 212,000 | 212,000 |
| B | 355,000 | 20,000 | 0 | 32,000 | 32,000 |
| C | 373,000 | 68,000 | 20,000 | 0 | 68,000 |

Here regret is a site's cost minus the cost of the best site in that scenario. B is best on both expected cost and minimax regret, which makes it the robust choice in this example.

### Handling Many Sites: Dominance and the Envelope

With more than three sites, two kinds of sites can be removed before comparing:

1. **Pairwise dominated sites:** another site has lower or equal fixed cost and lower variable cost, so the dominated site is never cheapest.
2. **Sites above the envelope:** a site can have lower fixed cost than one site and lower variable cost than another, yet never be the minimum. It lies above the envelope formed by the other two.

In the code below, site D (fixed cost 250,000, variable cost 12) is dominated by B, and site E (180,000, 15) is above the A–B segment. At Q = 10,000, E costs 330,000 versus 300,000 for either A or B.

### Python Implementation

```python
import math

# Site data: name -> (annual fixed cost in USD, variable cost in USD per unit)
sites = {
    "A": (100_000, 20.0),
    "B": (200_000, 10.0),
    "C": (280_000, 6.0),
    "D": (250_000, 12.0),   # dominated by B (higher F and higher v)
    "E": (180_000, 15.0),   # not dominated pairwise, but above the envelope
}

def total_cost(site, q):
    F, v = sites[site]
    return F + v * q

def crossover(F1, v1, F2, v2):
    """Volume at which TC1 = TC2 (valid when it falls at Q > 0)."""
    return (F2 - F1) / (v1 - v2)

def lower_envelope(sites):
    """Return (optimal ranges, removed sites) for linear cost lines."""
    ordered = sorted(sites.items(), key=lambda kv: (kv[1][0], kv[1][1]))
    removed, kept, best_v = [], [], math.inf
    for name, (F, v) in ordered:              # step 1: drop pairwise-dominated sites
        if v < best_v:
            kept.append((name, F, v))
            best_v = v
        else:
            removed.append(name)
    hull = []
    for name, F, v in kept:                   # step 2: drop sites above the envelope
        while len(hull) >= 2:
            _, F1, v1 = hull[-2]
            n2, F2, v2 = hull[-1]
            if crossover(F1, v1, F, v) <= crossover(F1, v1, F2, v2):
                removed.append(n2)
                hull.pop()
            else:
                break
        hull.append((name, F, v))
    ranges, start = [], 0.0
    for i, (name, F, v) in enumerate(hull):
        end = (crossover(F, v, hull[i + 1][1], hull[i + 1][2])
               if i + 1 < len(hull) else math.inf)
        ranges.append((name, start, end))
        start = end
    return ranges, sorted(removed)

ranges, removed = lower_envelope(sites)
print("Optimal volume ranges (units/year):")
for name, lo, hi in ranges:
    hi_txt = "infinity" if math.isinf(hi) else f"{hi:,.0f}"
    print(f"  Site {name}: {lo:,.0f} <= Q < {hi_txt}")
print("Removed from envelope:", removed)

# Annualizing capital cost with the capital recovery factor
def crf(i, n):
    return i * (1 + i) ** n / ((1 + i) ** n - 1)

print(f"\nCRF(8%, 15 yr) = {crf(0.08, 15):.5f}; "
      f"annualized 2,000,000 = {2_000_000 * crf(0.08, 15):,.0f}")

# Profit-based view
price, q = 40.0, 15_000
print("\nProfit view at Q = 15,000, price = 40:")
for name in "ABC":
    F, v = sites[name]
    cm = price - v
    q_be = F / cm
    profit = cm * q - F
    print(f"  {name}: CM={cm:.0f}  BE={q_be:,.0f}  profit={profit:,.0f}  "
          f"DOL={cm * q / profit:.2f}  margin of safety={(q - q_be) / q:.1%}")

# Scenario analysis
scenarios = {"Low": (8_000, 0.3), "Base": (15_000, 0.5), "High": (28_000, 0.2)}
exp_q = sum(vol * p for vol, p in scenarios.values())
best = {s: min(total_cost(n, vol) for n in "ABC") for s, (vol, _) in scenarios.items()}
print(f"\nExpected volume = {exp_q:,.0f}")
for name in "ABC":
    regrets = {s: total_cost(name, vol) - best[s] for s, (vol, _) in scenarios.items()}
    print(f"  {name}: E[cost]={total_cost(name, exp_q):,.0f}  "
          f"max regret={max(regrets.values()):,.0f}")
```

**Output**

```text
Optimal volume ranges (units/year):
  Site A: 0 <= Q < 10,000
  Site B: 10,000 <= Q < 20,000
  Site C: 20,000 <= Q < infinity
Removed from envelope: ['D', 'E']

CRF(8%, 15 yr) = 0.11683; annualized 2,000,000 = 233,659

Profit view at Q = 15,000, price = 40:
  A: CM=20  BE=5,000  profit=200,000  DOL=1.50  margin of safety=66.7%
  B: CM=30  BE=6,667  profit=250,000  DOL=1.80  margin of safety=55.6%
  C: CM=34  BE=8,235  profit=230,000  DOL=2.22  margin of safety=45.1%

Expected volume = 15,500
  A: E[cost]=410,000  max regret=212,000
  B: E[cost]=355,000  max regret=32,000
  C: E[cost]=373,000  max regret=68,000
```

Floating-point formatting and rounding may differ slightly across Python versions and platforms.

### Extensions to the Basic Model

**Site-specific revenue.** If price or realized revenue differs by location (for example, because of market proximity or local pricing), use profit lines $\pi_j(Q) = (p_j - v_j)Q - F_j$. The crossover between profit lines is:

$$Q_{ij}^{\pi} = \frac{F_j - F_i}{(p_j - v_j) - (p_i - v_i)}$$

When revenue per unit is identical across sites, maximizing profit and minimizing cost give the same ranking.

**Capacity limits.** Each site has a maximum annual capacity $K_j$. Restrict the comparison to sites with $K_j \ge Q$. A site that is cheapest on paper but cannot handle the forecast volume is infeasible, so the envelope must be computed over the feasible sites at each volume.

**Step fixed costs.** Fixed cost often rises in increments as capacity is added (another line, shift structure, or building module). Model it as $F_j(Q) = F^0_j + \lceil Q / k_j \rceil F^{step}_j$, producing a stepped cost curve. Break-even and crossover points then have to be found piece by piece, and a site may have several disjoint ranges where it is optimal.

**Nonlinear variable costs.** Volume discounts, learning curves, and overtime premiums make $v_j$ vary with $Q$. Approximate with piecewise-linear segments and apply the same logic within each segment.

**Multiple products.** Use a weighted-average variable cost and contribution margin based on the expected product mix. If the mix shifts by location, the analysis should be repeated by scenario.

**Time value and taxes.** For multi-year decisions, convert cost streams to net present value or equivalent annual cost. After-tax analysis should treat depreciation tax shields, local tax rates, and incentives explicitly, since they may differ by site.

**Currency and tariffs.** For international comparisons, convert costs at a stated exchange rate and test sensitivity to it. Tariffs act on variable cost per unit, and free-trade-zone status may remove them.

**Combination with other methods.** Cost-volume analysis ranks the economics of a short list. Center-of-gravity or network models can generate or refine candidate locations, and weighted-factor scoring can then bring in factors that are hard to quantify, such as workforce quality, community acceptance, and political risk.

### Assumptions and Limitations

- Costs are linear within the relevant range, and fixed costs are constant across volume.
- Price, product mix, and technology are assumed stable.
- Volume is assumed known or at least well bounded. In practice the forecast is the weakest input.
- Cost estimates for each site are assumed comparable in scope and quality. Mixing a detailed estimate for one site with a rough estimate for another biases the comparison.
- The model is static and single-period unless explicitly extended.
- Qualitative and risk factors (labor relations, disruption exposure, regulatory change, expansion options) are outside the basic calculation.
- Results depend on the accuracy of transport cost assumptions, which in real networks are rarely perfectly linear in distance or volume. Behavior will vary by carrier contract, lane, and mode.

### Common Pitfalls

1. **Omitting freight and duties from variable cost.** This favors low-cost production sites that are far from markets.
2. **Mixing annual and one-time costs.** Capital outlays must be annualized or all costs must be placed on a present-value basis.
3. **Ignoring capacity.** A crossover analysis that suggests a small site for a large volume is meaningless if the site cannot physically handle that volume.
4. **Treating the forecast as certain.** A volume near a crossover makes the economic ranking fragile, so scenario testing is needed.
5. **Misplacing incentives.** Treating a per-employee subsidy as a fixed-cost reduction (or the reverse) shifts crossover volumes.
6. **Inconsistent cost scope across sites.** Include the same categories for every site, such as relocation, training, and ramp-up costs.
7. **Stopping at the cheapest line.** The lowest-cost site at the forecast volume may be a poor choice if its operating leverage or hazard exposure is unacceptable.

### Practical Guidelines

- Compile fixed and variable cost categories with a standard template so every site is evaluated with the same scope.
- Remove dominated and above-envelope sites first, then compute ranges for the survivors.
- Express the recommendation as a volume range with a margin of safety, not only as a single winner.
- Test crossovers against realistic variations in the main cost drivers (wages, freight rates, exchange rates, lease terms).
- Use scenario analysis, expected cost, and minimax regret when volume is uncertain.
- Treat the result as one input to a broader decision that includes qualitative and risk criteria.
- Document data sources and dates so the analysis can be refreshed when inputs change.

**Key Points**

- Each site's annual total cost is modeled as $TC_j(Q) = F_j + v_j Q$, and the cheapest site depends on volume.
- The crossover volume between two sites is $Q_{ij} = (F_j - F_i)/(v_i - v_j)$, and it exists only when the higher-fixed-cost site has the lower variable cost.
- The lower envelope of the cost lines gives the optimal volume range for each site. Dominated sites and sites above the envelope can be removed.
- Break-even volume, contribution margin, operating leverage, and margin of safety describe how a site responds to volume risk.
- Variable cost must be a landed figure that includes freight and duties, and capital must be annualized.
- Crossover volumes can be very sensitive to small variable-cost differences, so sensitivity and scenario analysis (including minimax regret) are necessary.
- The method ranks economics only, so capacity, risk, and qualitative factors must be added before a final decision.

**Conclusion**

Break-even and cost-volume location analysis is a transparent, low-data technique for comparing candidate sites under different volume levels. By turning site costs into lines and finding where they cross, planners learn not just which site is cheapest at the forecast volume but also how far the forecast can move before the answer changes. Used with careful cost scoping, sensitivity testing, and a follow-up review of qualitative and risk factors, it provides a defensible economic basis for narrowing a short list of sites.

**Related Topics**

- Operating leverage and capacity-flexibility trade-offs
- Total landed cost and total cost of ownership modeling
- Capital recovery factor, net present value, and equivalent annual cost
- Step-fixed cost and piecewise-linear cost modeling
- Minimax regret and expected-value decision criteria
- Sensitivity and scenario analysis for location decisions
- Locational break-even with site-specific pricing
- Factor rating and weighted scoring of qualitative site factors
- Center-of-gravity and transportation-cost minimization methods
- Tax, tariff, and incentive modeling in international site comparison
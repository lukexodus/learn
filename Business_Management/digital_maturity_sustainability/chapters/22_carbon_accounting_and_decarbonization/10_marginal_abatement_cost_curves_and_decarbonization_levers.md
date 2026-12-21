## Marginal Abatement Cost Curves and Decarbonization Levers


### Overview

A **Marginal Abatement Cost Curve (MACC)** is a ranked, graphical model that shows the set of available emissions-reduction measures ("levers") for an organization, sector, or economy. Each measure is represented as a bar whose **width** is its abatement potential (e.g., t $\text{CO}_2\text{e}$ avoided per year) and whose **height** is its marginal abatement cost (e.g., currency per t $\text{CO}_2\text{e}$ avoided). Bars are sorted from lowest to highest cost, so the cumulative width read along the horizontal axis shows how much total abatement is achievable at or below a given cost per tonne.

A **decarbonization lever** is a discrete action that reduces greenhouse gas (GHG) emissions, such as an energy efficiency retrofit, a switch to renewable electricity, fuel switching, process electrification, or supply-chain engagement. MACCs help translate a long list of levers into an investment-ordered roadmap.

**Key Points**

- A MACC ranks levers by cost-effectiveness, not by total impact or strategic importance.
- Negative-cost levers (those that pay back over their lifetime) appear below the zero line and are often called "no-regret" measures.
- The curve is a static snapshot under stated assumptions (discount rate, energy prices, technology cost, baseline). Changing any assumption can reorder the bars.
- MACCs complement, rather than replace, absolute emissions targets, carbon budgets, and the intensity metrics used to track performance.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Baseline (reference case)** | Projected emissions without additional abatement action; all abatement is measured against it |
| **Abatement potential** | Emissions avoided by a lever relative to the baseline, per year or cumulatively |
| **Marginal abatement cost (MAC)** | Cost per tonne of $\text{CO}_2\text{e}$ avoided by the lever, usually on a levelized, lifetime basis |
| **Additionality** | Whether the reduction would occur anyway without the lever; non-additional reductions should not be counted |
| **Interaction effects** | Overlap between levers (e.g., efficiency measures shrink the benefit of later renewable procurement) |
| **Discount rate** | Rate used to convert future costs and savings to present value; strongly affects ranking |
| **Technical vs. economic potential** | Technical potential is what is physically feasible; economic potential is what is cost-effective under assumptions |

---

### Mathematics of a MACC

#### Marginal Abatement Cost of a Lever

The levelized MAC of lever $j$ is typically computed as the annualized net cost divided by annual abatement:

$$MAC_j = \frac{\left( C_{cap,j} \times CRF \right) + C_{op,j} - S_{j}}{A_j}$$

where:

- $C_{cap,j}$ is the up-front capital cost,
- $CRF$ is the capital recovery factor,
- $C_{op,j}$ is the annual operating cost increase,
- $S_j$ is the annual savings (e.g., avoided energy purchases),
- $A_j$ is the annual abatement in t $\text{CO}_2\text{e}$.

The **capital recovery factor** annualizes a capital cost over lifetime $n$ years at discount rate $r$:

$$CRF = \frac{r(1+r)^n}{(1+r)^n - 1}$$

#### Net Present Value Formulation

An equivalent formulation uses lifetime net cost and lifetime abatement:

$$MAC_j = \frac{NPV(\text{costs}_j) - NPV(\text{savings}_j)}{\sum_{t=1}^{n} A_{j,t}}$$

Some practitioners discount abatement as well (a "levelized cost of abated carbon" approach). The choice should be stated, because it changes the numbers.

#### Cumulative Abatement and Ranking

After computing $MAC_j$ and $A_j$ for every lever, sort levers ascending by $MAC_j$. The cumulative abatement up to lever $k$ is:

$$A_{cum,k} = \sum_{j=1}^{k} A_j$$

The curve is a step function: each lever $j$ occupies the horizontal interval $[A_{cum,j-1},\, A_{cum,j}]$ at height $MAC_j$.

#### Total Cost of a Target

The total net annual cost of reaching a given abatement level is the area under the curve up to that point:

$$C_{total}(k) = \sum_{j=1}^{k} MAC_j \times A_j$$

Negative-cost bars contribute negative area (net savings).

**Example**

An organization evaluates four levers with a discount rate $r = 8\%$.

| Lever | Capex | Life (yrs) | Annual opex change | Annual savings | Abatement (t/yr) |
| --- | --- | --- | --- | --- | --- |
| LED retrofit | 60,000 | 10 | 0 | 14,000 | 120 |
| HVAC optimization | 90,000 | 12 | 2,000 | 12,000 | 150 |
| On-site solar PV | 400,000 | 25 | 6,000 | 38,000 | 300 |
| Electric fleet conversion | 500,000 | 8 | 10,000 | 45,000 | 220 |

Compute $CRF$ for each:

- LED: $CRF_{10} = \dfrac{0.08 \times 1.08^{10}}{1.08^{10} - 1} \approx 0.1490$
- HVAC: $CRF_{12} \approx 0.1327$
- Solar: $CRF_{25} \approx 0.0937$
- Fleet: $CRF_{8} \approx 0.1740$

Annualized capital cost and MAC:

- LED: $60{,}000 \times 0.1490 = 8{,}940$; net $= 8{,}940 + 0 - 14{,}000 = -5{,}060$; $MAC = -5{,}060/120 \approx -42.2$ per t
- HVAC: $90{,}000 \times 0.1327 = 11{,}943$; net $= 11{,}943 + 2{,}000 - 12{,}000 = 1{,}943$; $MAC \approx 13.0$ per t
- Solar: $400{,}000 \times 0.0937 = 37{,}480$; net $= 37{,}480 + 6{,}000 - 38{,}000 = 5{,}480$; $MAC \approx 18.3$ per t
- Fleet: $500{,}000 \times 0.1740 = 87{,}000$; net $= 87{,}000 + 10{,}000 - 45{,}000 = 52{,}000$; $MAC \approx 236.4$ per t

**Output**

| Rank | Lever | MAC (currency/t) | Abatement (t/yr) | Cumulative (t/yr) |
| --- | --- | --- | --- | --- |
| 1 | LED retrofit | -42.2 | 120 | 120 |
| 2 | HVAC optimization | 13.0 | 150 | 270 |
| 3 | On-site solar PV | 18.3 | 300 | 570 |
| 4 | Electric fleet conversion | 236.4 | 220 | 790 |

(All figures are illustrative; values are rounded and depend on the assumptions stated.)

---

### Visual: Example MACC

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" font-family="sans-serif">
<title>Marginal Abatement Cost Curve Example (svg_diagram)</title>
<rect x="0" y="0" width="700" height="400" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Marginal Abatement Cost Curve (svg_diagram)</text>
<line x1="70" y1="60" x2="70" y2="340" stroke="#444" stroke-width="2" />
<line x1="70" y1="270" x2="660" y2="270" stroke="#444" stroke-width="2" />
<text x="25" y="190" text-anchor="middle" font-size="12" fill="#444" transform="rotate(-90 25 190)">Cost (currency per tCO2e)</text>
<text x="365" y="372" text-anchor="middle" font-size="12" fill="#444">Cumulative abatement (tCO2e per year)</text>
<text x="62" y="274" text-anchor="end" font-size="11" fill="#444">0</text>
<text x="62" y="70" text-anchor="end" font-size="11" fill="#444">240</text>
<text x="62" y="320" text-anchor="end" font-size="11" fill="#444">-50</text>
<rect x="70" y="270" width="91" height="50" fill="#27ae60" stroke="#1e8449" />
<rect x="161" y="257" width="114" height="13" fill="#f1c40f" stroke="#b7950b" />
<rect x="275" y="253" width="228" height="17" fill="#e67e22" stroke="#a04000" />
<rect x="503" y="70" width="167" height="200" fill="#c0392b" stroke="#78281f" />
<text x="115" y="300" text-anchor="middle" font-size="11" fill="#fff">LED</text>
<text x="218" y="248" text-anchor="middle" font-size="11" fill="#444">HVAC</text>
<text x="389" y="246" text-anchor="middle" font-size="11" fill="#444">Solar PV</text>
<text x="586" y="175" text-anchor="middle" font-size="11" fill="#fff">EV fleet</text>
<text x="365" y="345" text-anchor="middle" font-size="11" fill="#666">Illustrative: bar width = abatement potential; bar height = marginal cost; bars sorted ascending.</text>
</svg>

---

### Constructing a MACC: Workflow

```mermaid
flowchart TD
    A[Define scope, boundary, and target year] --> B[Establish baseline emissions and business-as-usual projection]
    B --> C[Build long list of decarbonization levers]
    C --> D[Estimate abatement potential per lever vs. baseline]
    D --> E[Estimate capex, opex, savings, lifetime for each lever]
    E --> F[Select discount rate, price assumptions, and cost basis]
    F --> G[Compute levelized MAC per lever]
    G --> H[Adjust for interactions and double counting]
    H --> I[Sort ascending by MAC and plot curve]
    I --> J[Overlay carbon price, budget, and target gap]
    J --> K[Sensitivity and scenario analysis]
    K --> L[Prioritize roadmap: sequencing, funding, risk]
    L --> M[Monitor, verify, and refresh periodically]
    M --> B
```

---

### Decarbonization Levers

Levers are commonly grouped by the mechanism through which they reduce emissions. The following taxonomy is applicable across organizations, with the relevant subset depending on sector.

#### 1. Demand Reduction and Efficiency

Reduce energy or material consumption per unit of service.

- Building envelope upgrades, insulation, and smart controls
- LED lighting and high-efficiency HVAC
- Variable-speed drives and motor replacement
- Waste heat recovery
- Process optimization and lean operations
- Digital efficiency: server consolidation, virtualization, right-sizing cloud workloads, storage tiering, and data deduplication

Efficiency levers frequently have negative or low MAC and should typically be sequenced first because they reduce the size of the later supply-side investments.

#### 2. Electrification

Replace fossil-fuel combustion with electricity, which achieves deep reductions when paired with a low-carbon grid.

- Heat pumps replacing gas boilers
- Electric vehicles and charging infrastructure
- Electric process heat and induction furnaces
- Electric forklifts and equipment

#### 3. Low-Carbon Energy Supply

Decarbonize the supply of electricity and heat.

- On-site renewables (solar PV, small wind, solar thermal)
- Power purchase agreements (physical or virtual)
- Renewable energy certificates and green tariffs (quality and additionality vary)
- Battery storage and demand response to increase renewable utilization

#### 4. Fuel and Feedstock Switching

Substitute lower-carbon fuels in applications that are hard to electrify.

- Sustainable biofuels and biomethane
- Green hydrogen and derivatives (e.g., ammonia)
- Alternative raw materials (e.g., clinker substitutes in cement)

#### 5. Process and Technology Change

- Carbon capture, utilization, and storage (CCUS) for point sources
- Low-carbon steel routes, such as hydrogen-based direct reduction
- Methane leak detection and repair
- Refrigerant substitution to lower-GWP alternatives

#### 6. Nature-Based and Engineered Removals

- Afforestation, reforestation, and soil carbon programs
- Direct air capture and bioenergy with carbon capture and storage (BECCS)

Removals are generally treated as complementary to, not substitutes for, deep emissions reductions; permanence, measurement, and additionality are material concerns.

#### 7. Value Chain and Behavioral Levers (Scope 3)

- Supplier engagement and procurement standards
- Low-carbon product design and circular economy practices
- Logistics optimization and modal shifts
- Business travel policies, remote-work arrangements
- Employee commuting programs

#### 8. Governance and Financial Levers

- Internal carbon pricing
- Green capex budgeting and sustainability-linked financing
- Emissions-linked incentive structures

**Key Points**

| Lever Category | Typical MAC Range [Inference] | Primary Scope Affected | Maturity |
| --- | --- | --- | --- |
| Efficiency | Negative to low | 1, 2 | Mature |
| Electrification | Low to moderate | 1 (shifts to 2) | Mature to emerging |
| Renewable supply | Low to moderate | 2 | Mature |
| Fuel switching | Moderate to high | 1 | Emerging |
| CCUS / hydrogen routes | High | 1 | Early |
| Removals | Moderate to very high | Net | Early |
| Scope 3 engagement | Highly variable | 3 | Varies |

(Cost ranges vary strongly by region, year, and project, so the labels above are qualitative and should be replaced with project-specific estimates.)

---

### Decarbonization Levers in a Digital Context

For an organization operating digital services or document management systems, relevant levers include:

| Lever | Mechanism | Typical Considerations |
| --- | --- | --- |
| Hardware consolidation and virtualization | Fewer physical servers, higher utilization | Often net-negative cost |
| Cloud region selection | Host workloads in lower-carbon-intensity grids | Latency, data residency, and regulatory constraints |
| Carbon-aware scheduling | Shift deferrable batch jobs to low-carbon grid periods | Requires grid intensity data; SLA tradeoffs |
| Data lifecycle management | Archive or delete redundant and obsolete data | Retention rules and legal holds |
| Efficient code and queries | Reduce compute per operation | Engineering effort vs. savings |
| Extended hardware lifespan | Defer embodied-carbon-intensive refresh | Security support and performance limits |
| Paperless workflows | Replace physical document handling | Compare avoided paper and transport emissions with added IT energy; rebound effects possible |

**Example: Carbon-Aware Batch Scheduling**

A nightly indexing job consumes 40 kWh per run, 365 runs per year. Running at an average-grid time gives 0.55 kg/kWh; shifting to a lower-intensity window gives 0.45 kg/kWh.

$$A = 40 \times 365 \times (0.55 - 0.45) = 1{,}460 \text{ kg} = 1.46 \text{ t CO}_2\text{e per year}$$

If implementation costs 1,500 as a one-time engineering effort annualized over 5 years at 8% ($CRF \approx 0.2505$):

$$MAC = \frac{1{,}500 \times 0.2505}{1.46} \approx 257 \text{ per t}$$

This lever has small absolute impact and relatively high marginal cost under these assumptions, illustrating that "cheap to implement" does not always mean "cost-effective per tonne." (Illustrative values; actual grid intensities vary with location and time.)

---

### Handling Interactions and Sequencing

Levers are not independent. Applying them in the wrong order, or summing their standalone potentials, overstates total abatement.

**Example: Efficiency and Renewables Interaction**

Baseline electricity consumption is 1,000 MWh at 0.5 t/MWh, giving 500 t.

- Efficiency cuts consumption by 20%, so abatement $= 0.20 \times 1{,}000 \times 0.5 = 100$ t.
- Switching to 100% renewable supply, evaluated standalone, would abate 500 t.

Summing standalone potentials gives 600 t, which exceeds the 500 t baseline. Applied sequentially, renewables only need to cover the remaining 800 MWh:

$$A_{renewables|efficiency} = 800 \times 0.5 = 400 \text{ t}$$

Total sequential abatement $= 100 + 400 = 500$ t, which correctly matches the baseline.

**Key Points**

- Always apply an explicit ordering (typically efficiency, then electrification, then supply decarbonization) and recompute downstream abatement.
- Recompute the MAC of later levers because their abatement denominators change while their costs may not.
- Flag mutually exclusive options (e.g., two alternative heating technologies for the same asset) so only one enters the curve.

---

### Using a MACC for Decision-Making

#### Overlay with Carbon Price

If an internal or external carbon price $P_c$ applies, levers with $MAC_j < P_c$ are economically attractive on a carbon-cost basis:

$$\text{Net benefit}_j = (P_c - MAC_j) \times A_j$$

**Example**: With $P_c = 50$ per t, the LED lever ($MAC = -42.2$, $A = 120$) yields $(50 + 42.2) \times 120 = 11{,}064$ per year; HVAC ($13.0$, $150$) yields $(50 - 13.0) \times 150 = 5{,}550$; solar ($18.3$, $300$) yields $(50 - 18.3) \times 300 = 9{,}510$; and the fleet lever ($236.4$) is negative at $(50 - 236.4) \times 220 = -41{,}008$, so it would not pass on cost alone at that price.

#### Gap-to-Target Analysis

Compare cumulative abatement against the required reduction:

$$\text{Gap} = E_{baseline} - E_{target} - A_{cum}$$

A positive gap means the identified levers are insufficient and additional measures, longer time horizons, or removals are needed.

#### Prioritization Beyond Cost

Cost per tonne alone does not determine priority. Complementary criteria include:

- Capital availability and payback constraints
- Technical and execution risk
- Co-benefits (air quality, resilience, operating cost stability)
- Regulatory compliance drivers
- Lock-in risk (investments in transitional assets that delay deeper change)
- Stakeholder and workforce impacts

---

### Implementation: Building a MACC in Code

**Example**

```python
from dataclasses import dataclass

@dataclass
class Lever:
    name: str
    capex: float
    life: int
    opex_change: float   # annual increase in operating cost
    savings: float       # annual savings
    abatement: float     # tCO2e per year

def crf(r: float, n: int) -> float:
    return r * (1 + r) ** n / ((1 + r) ** n - 1)

def mac(l: Lever, r: float) -> float:
    annual_net = l.capex * crf(r, l.life) + l.opex_change - l.savings
    return annual_net / l.abatement

levers = [
    Lever("LED retrofit",       60_000, 10,  0,      14_000, 120),
    Lever("HVAC optimization",  90_000, 12,  2_000,  12_000, 150),
    Lever("On-site solar PV",  400_000, 25,  6_000,  38_000, 300),
    Lever("Electric fleet",    500_000,  8, 10_000,  45_000, 220),
]

r = 0.08
rows = sorted(((l.name, mac(l, r), l.abatement) for l in levers), key=lambda x: x[1])

cum = 0.0
print(f"{'Lever':<22}{'MAC':>10}{'Abate':>10}{'Cumul':>10}")
for name, m, a in rows:
    cum += a
    print(f"{name:<22}{m:>10.1f}{a:>10.0f}{cum:>10.0f}")

carbon_price = 50.0
selected = [(n, m, a) for n, m, a in rows if m < carbon_price]
print(f"\nLevers below carbon price {carbon_price}: {[n for n, _, _ in selected]}")
print(f"Abatement achieved: {sum(a for _, _, a in selected):.0f} t/yr")
```

**Output**

```text
Lever                        MAC     Abate     Cumul
LED retrofit               -42.2       120       120
HVAC optimization           13.0       150       270
On-site solar PV            18.3       300       570
Electric fleet             236.4       220       790

Levers below carbon price 50.0: ['LED retrofit', 'HVAC optimization', 'On-site solar PV']
Abatement achieved: 570 t/yr
```

(Rounding of intermediate values may cause small differences in the final decimal across environments.)

**Plotting the curve (optional)**

```python
import matplotlib.pyplot as plt

fig, ax = plt.subplots(figsize=(8, 4.5))
x = 0.0
for name, m, a in rows:
    ax.bar(x, m, width=a, align="edge", edgecolor="black")
    ax.text(x + a / 2, m, name, ha="center", va="bottom" if m >= 0 else "top", fontsize=8)
    x += a
ax.axhline(0, color="black", linewidth=1)
ax.axhline(carbon_price, color="red", linestyle="--", label="Carbon price")
ax.set_xlabel("Cumulative abatement (tCO2e/yr)")
ax.set_ylabel("Marginal abatement cost (currency/tCO2e)")
ax.legend()
plt.tight_layout()
plt.show()
```

---

### Sensitivity and Uncertainty Analysis

MACC rankings can shift materially when inputs change, so sensitivity testing is part of sound practice.

**Key Variables to Test**

- Discount rate (e.g., 4%, 8%, 12%)
- Energy and fuel price trajectories
- Technology capex learning curves
- Grid emission factor trajectory (decarbonizing grids reduce the abatement of electrification and efficiency over time)
- Lever lifetime and performance degradation
- Carbon price scenarios

**Example: Grid Decarbonization Effect**

An efficiency lever saves 1,000 MWh/yr. With a grid factor of 0.55 t/MWh, annual abatement is 550 t; if the grid improves to 0.30 t/MWh, abatement is 300 t. With unchanged costs, the MAC rises by a factor of $550/300 \approx 1.83$ (for a positive-cost lever). Static curves that ignore this dynamic can overstate lifetime abatement of electricity-saving measures.

**Methods**

- One-at-a-time sensitivity (tornado charts)
- Scenario analysis (e.g., high-price vs. low-price futures)
- Monte Carlo simulation using probability distributions on inputs, reporting P10/P50/P90 abatement and cost

---

### Limitations and Criticisms

**Key Points**

- **Static snapshot**: A standard MACC does not capture dynamic effects such as learning-by-doing, infrastructure build-out, or changes in relative prices over time.
- **Sensitivity to assumptions**: Discount rate and baseline selection can reorder levers or flip the sign of a MAC.
- **Hidden non-financial barriers**: Negative-cost options may remain unadopted due to split incentives, capital rationing, information gaps, or organizational inertia; "no-regret" is not "no-barrier".
- **Aggregation and interaction**: Summing independent bars can mislead unless interactions are modeled.
- **Neglected co-benefits and risks**: Standard MACCs seldom monetize health, resilience, or reputational factors.
- **Lumpiness and indivisibility**: Large projects (e.g., a new plant) cannot be implemented partially, which the smooth bar representation can hide.
- **Cost definition variation**: Private (firm-level) versus social (societal) cost perspectives yield different curves; the perspective should be explicit.
- **Baseline dependence**: A pessimistic baseline inflates abatement potential; an optimistic one understates it.
- **Behavioral realism**: Rebound effects (e.g., efficiency savings partly offset by increased usage) may reduce realized abatement.

Because of these limitations, MACC results are generally best treated as a structured screening and communication tool, with detailed engineering and financial analysis performed for shortlisted levers.

---

### Relationship to Other Carbon Performance Tools

| Tool | Relationship to MACC |
| --- | --- |
| **GHG inventory (Scopes 1-3)** | Supplies the baseline against which abatement is measured |
| **Emissions intensity metrics** | Track whether implemented levers improve efficiency over time |
| **Science-based targets / pathways** | Define the required abatement magnitude the MACC must cover |
| **Internal carbon price** | Provides the cost threshold for lever selection |
| **Roadmaps and transition plans** | Convert the prioritized MACC into time-phased investment and delivery plans |
| **Marginal vs. average cost metrics** | MACC uses per-lever marginal cost; average cost of a package is total net cost divided by total abatement |

**Example: Average vs. Marginal Cost**

For the first three levers in the example: total annual net cost $= -5{,}060 + 1{,}943 + 5{,}480 = 2{,}363$; total abatement $= 570$ t; the average cost is $2{,}363/570 \approx 4.1$ per t, while the marginal cost of the last lever included is $18.3$ per t. Average cost is lower because the negative-cost lever offsets part of the cost of the others.

---

### Best Practices

- State the baseline, boundary, scope coverage, target year, discount rate, currency basis, and price year alongside the curve.
- Use consistent emission factors and GWP sets across all levers.
- Model interactions explicitly and apply a documented lever ordering.
- Distinguish between technical, economic, and realistically implementable potential.
- Separate abatement from offsets and removals.
- Run sensitivity analysis and publish ranges where uncertainty is material.
- Verify assumptions with engineering estimates and vendor quotes for shortlisted measures.
- Refresh the curve periodically as prices, technology, and grid factors change.
- Present the MACC alongside non-cost criteria so decisions reflect risk, feasibility, and co-benefits.

---

### Common Mistakes

- Summing standalone abatement potentials without correcting for overlap.
- Ignoring grid decarbonization when valuing electricity-saving measures over long lifetimes.
- Mixing real and nominal prices or inconsistent discount rates between levers.
- Treating negative-cost levers as automatically implementable.
- Counting avoided emissions or offsets as abatement within the organization's inventory.
- Using a single-year abatement figure for levers with ramp-up or degradation.
- Presenting a MACC without disclosing the baseline and cost perspective.

---

### Conclusion

Marginal abatement cost curves provide a transparent, quantitative way to rank decarbonization levers by cost-effectiveness and to visualize how much abatement is achievable at what price. Their value depends on disciplined construction: a credible baseline, consistent cost methodology, explicit treatment of interactions, and sensitivity analysis. Used alongside emissions inventories, intensity metrics, carbon pricing, and target pathways, a MACC becomes the quantitative backbone of a prioritized and financeable decarbonization roadmap, while its static nature and hidden assumptions mean it should inform rather than dictate investment decisions.

**Related Topics**

- Baseline setting and business-as-usual emissions projections
- Internal carbon pricing mechanisms
- Net present value, levelized cost, and discount rate selection
- Science Based Targets initiative (SBTi) pathways and target validation
- Scenario analysis and Monte Carlo simulation for climate planning
- Renewable energy procurement (PPAs, RECs, green tariffs)
- Electrification and heat pump economics
- Green software engineering and carbon-aware computing
- Transition plans and decarbonization roadmaps
- Scope 3 supplier engagement strategies
- Carbon removal quality criteria (permanence, additionality, durability)
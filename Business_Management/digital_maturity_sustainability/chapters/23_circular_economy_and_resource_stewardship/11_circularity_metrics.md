## Circularity Metrics


### Overview

**Circularity metrics** are quantitative indicators that describe how far an economy, sector, organization, or product keeps materials and products in use at high value, and how much it depends on virgin (primary) resource extraction. They answer questions such as: what share of material input is secondary, how much is lost at end of life, how long and how intensively products are used, and how much value is retained.

No single metric captures circularity. Circular strategies work at different levels of the waste hierarchy (refuse, reduce, reuse, repair, remanufacture, recycle, recover), and a metric that rewards one strategy can penalize or ignore another. A usable measurement system combines several indicators across levels (macro, meso, micro), across stages (inputs, use, outputs, outcomes), and across dimensions (mass, value, time, impact).

In digital maturity and sustainability, circularity measurement is a data problem. Reliable indicators need material flow data, product composition data, traceability, and auditable calculation pipelines, so that reported circularity matches physical reality.

**Key Points**

- Circularity metrics measure **how** resources flow, whereas sustainability metrics (carbon, water, biodiversity) measure **impact**. A higher circularity score does not guarantee lower environmental impact, so the two should be read together.
- **Mass-based metrics** are simple and comparable, but treat a tonne of sand and a tonne of cobalt as equal. **Value-based and impact-weighted metrics** address this but need more assumptions.
- **Input-side indicators** (recycled content, virgin dependence) and **output-side indicators** (recovery, retention) can disagree. A complete view needs both.
- **Slowing the loop** (longer life, higher utilization, reuse) is not captured by recycling-rate indicators. Product-level indicators such as the Material Circularity Indicator include a utility factor for this reason.
- **Definitions drive results.** Where recycling is measured (collected, input to the plant, or output after losses), how exports are treated, and what is excluded can change a reported rate substantially.
- Macro indicators can move for reasons unrelated to circular strategy. A fall in total material consumption raises a recycled-input share even if recycling volumes are unchanged.
- Good indicator practice requires a clear boundary, stated formulas, versioned data, uncertainty ranges, and independent verification where claims are public.

### Terminology

| Term | Definition |
| --- | --- |
| Circularity indicator / metric | Quantitative measure of one or more aspects of circular resource use |
| Domestic Material Consumption (DMC) | Domestic extraction plus physical imports minus physical exports of materials |
| Circular material use rate (CMUR) | Share of recycled material fed back into the economy in overall material use, defined from DMC and circular use |
| Circular use of materials | Waste recycled in domestic recovery plants, adjusted for imports and exports of waste destined for recovery |
| Material footprint (raw material consumption) | Materials extracted worldwide to satisfy a region's final demand, including those embodied in trade |
| Material productivity / resource productivity | Economic output per unit of material consumed (for example GDP per unit DMC) |
| Recycled content | Share of a product's or input stream's mass that comes from secondary (pre- or post-consumer) material |
| Recyclability | Technical and practical capacity of a product or material to be recycled at scale, given collection, sorting, and processing |
| Recycling rate (input-based / output-based) | Share of waste sent to recycling versus share actually recovered as secondary material after losses |
| End-of-life recycling input rate (EoL-RIR) | Share of material input to production that comes from post-consumer (old) scrap |
| Closure degree | Share of total material input that is secondary |
| Material Circularity Indicator (MCI) | Product- or company-level score from 0 (fully linear) to 1 (fully circular), developed by the Ellen MacArthur Foundation and Granta Design |
| Utility factor | Ratio of a product's lifetime and functional intensity of use to an industry average, used in the MCI |
| Circular Footprint Formula (CFF) | Life cycle assessment allocation formula in the EU Product Environmental Footprint method that distributes burdens and credits of recycled content and recycling at end of life |
| Circular revenue share | Share of revenue from circular products and services (for example reuse, remanufacture, product-as-a-service) |
| Value retention | Share of a product's original economic or functional value preserved through reuse, repair, or remanufacture |
| Decoupling (relative / absolute) | Material use growing more slowly than economic output (relative), or falling while output grows (absolute) |
| Rebound effect | Increase in consumption triggered by efficiency or cost savings, which offsets part of the expected resource saving |
| Digital Product Passport (DPP) | Structured, machine-readable product data (composition, recycled content, repairability) available across the value chain |

### Levels, Dimensions, and Stages of Measurement

```mermaid
flowchart TD
    A[Measurement purpose: policy, investment, operations, disclosure, design] --> B{Level}
    B --> C[Macro: country, region, global]
    B --> D[Meso: sector, city, industrial park, supply chain]
    B --> E[Micro: company, site, product, component]
    C --> F[Stage: inputs, use, outputs, outcomes]
    D --> F
    E --> F
    F --> G[Dimension: mass, value, time, impact, system health]
    G --> H[Select indicator set, define boundary and formulas]
    H --> I[Collect and verify data, quantify uncertainty]
    I --> J[Report, interpret, act]
    J --> A
```

**Measurement stages**

| Stage | Question | Example indicators |
| --- | --- | --- |
| Inputs | How much of what we use is virgin, renewable, secondary, or reused? | Recycled content, virgin material intensity, renewable share, reused component share |
| Use phase | How long and how intensively are products used? | Lifetime, utilization rate, number of use cycles, repair rate |
| Outputs / end of life | What happens to products and materials when use ends? | Collection rate, reuse and remanufacture rate, output-based recycling rate, landfill share |
| Outcomes | Did circular actions deliver benefits? | Avoided virgin extraction, avoided emissions, value retained, jobs, cost savings |
| System health | Is the whole system moving toward circularity without shifting burdens? | Absolute material footprint, decoupling, dissipative losses, hazardous content in cycles |

**Dimensions.** Mass (tonnes), value (currency), time (years of service), function (service units delivered), and impact (greenhouse gases, water, land, toxicity). Mass is easiest to measure. Value and impact dimensions are better for prioritizing action.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 340" role="img" aria-label="Circularity metrics mapped to stages of the material loop">
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Metrics Along the Material Loop (svg_diagram)</text>
<rect x="20" y="60" width="180" height="150" rx="8" fill="#e8dcc8" stroke="#8a6d3b" />
<text x="110" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Inputs</text>
<text x="110" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Recycled content</text>
<text x="110" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Virgin intensity</text>
<text x="110" y="159" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Reused components</text>
<text x="110" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Closure degree</text>
<rect x="240" y="60" width="180" height="150" rx="8" fill="#d8ecd4" stroke="#3b7a3b" />
<text x="330" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Use phase</text>
<text x="330" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Lifetime extension</text>
<text x="330" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Utilization rate</text>
<text x="330" y="159" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Repair and reuse cycles</text>
<text x="330" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Circular revenue share</text>
<rect x="460" y="60" width="180" height="150" rx="8" fill="#dbe7f5" stroke="#3a62a0" />
<text x="550" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">End of life</text>
<text x="550" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Collection rate</text>
<text x="550" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Output-based recycling</text>
<text x="550" y="159" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Reuse / remanufacture rate</text>
<text x="550" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Landfill and loss share</text>
<rect x="680" y="60" width="160" height="150" rx="8" fill="#f2d6d6" stroke="#a03a3a" />
<text x="760" y="85" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111">Outcomes</text>
<text x="760" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Avoided extraction</text>
<text x="760" y="137" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Avoided emissions</text>
<text x="760" y="159" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Value retained</text>
<text x="760" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Absolute footprint</text>
<line x1="200" y1="135" x2="238" y2="135" stroke="#444" stroke-width="2" marker-end="url(#arrc)" />
<line x1="420" y1="135" x2="458" y2="135" stroke="#444" stroke-width="2" marker-end="url(#arrc)" />
<line x1="640" y1="135" x2="678" y2="135" stroke="#444" stroke-width="2" marker-end="url(#arrc)" />
<path d="M 550 212 L 550 250 L 110 250 L 110 212" fill="none" stroke="#3a62a0" stroke-width="2" marker-end="url(#arrc)" />
<text x="330" y="244" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#3a62a0">Secondary material returns to inputs</text>
<rect x="20" y="275" width="820" height="50" rx="8" fill="#f4f4f4" stroke="#888" />
<text x="430" y="296" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Cross-cutting: data quality, boundary definition, uncertainty, verification, rebound and burden-shifting checks</text>
<text x="430" y="314" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Read input-side and output-side indicators together with impact indicators</text>
</svg>

### Macro-Level Indicators

**Domestic Material Consumption and material productivity**

$$DMC = DE + IM - EX$$



$$MP = \frac{GDP}{DMC}$$

where $DE$ is domestic extraction, $IM$ physical imports, $EX$ physical exports, and $MP$ material productivity. DMC counts the mass of materials as they cross borders and does not include raw materials embodied in traded goods, so it can understate the footprint of import-dependent economies.

**Material footprint (raw material consumption).** Computed with environmentally extended multi-regional input-output models, it attributes global extraction to final demand and so captures embodied trade:

$$MF = \mathbf{f}^{\top}(\mathbf{I}-\mathbf{A})^{-1}\mathbf{y}$$

where $\mathbf{f}$ is the vector of material extraction per unit output, $\mathbf{A}$ the technical coefficient matrix, and $\mathbf{y}$ final demand.

**Circular material use rate (CMUR).** This is the main EU circularity indicator for material use:

$$CMUR = \frac{U}{DMC + U}$$

where $U$ is the circular use of materials.

- Eurostat defines the circular use of materials as the amount of waste recycled in domestic recovery plants, minus imported waste destined for recovery, plus exported waste destined for recovery abroad. The overall material use is DMC plus circular use. A higher value means more secondary materials substitute for primary raw materials. [nomics](https://db.nomics.world/Eurostat/cei_srm030)
- In 2024, 12.2% of materials used in the EU came from recycled materials, a rise of 0.1 percentage points on 2023 and the highest figure recorded. The rate was highest in the Netherlands, Belgium, and Italy, and lowest in Romania, Finland, Ireland, and Portugal. [europa](https://circulareconomy.europa.eu/platform/fr/node/9397)[europa](https://circulareconomy.europa.eu/platform/fr/node/9397)
- By material type, the rate was highest for metal ores, followed by non-metallic minerals, biomass, and fossil energy materials and carriers. The 2020 Circular Economy Action Plan aims to double the EU rate by 2030. [europa](https://circulareconomy.europa.eu/platform/fr/node/9397)[europa](https://circulareconomy.europa.eu/platform/fr/node/9397)
- The 2024 increase was reported as driven by a fall in DMC rather than by a rise in recycling, which illustrates that the ratio can move because of the denominator. A Eurostat spokesperson attributed the rise to a 1% relative decrease in DMC. [packaginginsights](https://www.packaginginsights.com/news/eu-circularity-rate-2024.html)

**Global Circularity Metric.** The Circularity Gap Report from Circle Economy is a separate global indicator: the share of secondary materials in all materials entering the economy.

- The 2025 report put it at 6.9%, down from 7.2% in the 2024 report. The first report in the series described the world economy as 9.1% circular. [deloitte](https://www.deloitte.com/mt/en/issues/climate/global-circularity-gap.html)[circularity-gap](https://circularity-gap.world/updates-collection/the-circularity-gap-report-our-world-is-only-9-circular)
- The 2026 edition adds a Value Gap lens: the Circularity Metric is measured in tonnes, whereas the Value Gap measures in euros the value lost to the linear economy. The initial estimate is 25.4 trillion euros per year, equivalent to 31% of global GDP. Treat this as an initial, method-dependent estimate [Unverified: assumptions and definitions are specific to the report]. [circularity-gap](https://circle-economy.prod.circularity-gap.world/cgr/cgr-global)[deloitte](https://www.deloitte.com/mt/en/issues/climate/global-circularity-gap.html)

The CMUR and the Global Circularity Metric use different system boundaries, material classifications, and data sources, so their values are not directly comparable.

**Other macro indicators commonly monitored (EU-style monitoring frameworks):** resource productivity, waste generation per capita, municipal waste recycling rate, recycling rate of overall waste and of specific streams (packaging, e-waste, bio-waste), trade in recyclable raw materials, self-sufficiency for raw materials, private investment and gross value added in circular sectors, and employment in the circular economy. Check the current indicator list in the official monitoring framework [Unverified: indicator set is revised periodically].

### Meso- and Micro-Level Indicators

#### Input-side indicators

**Recycled content.** For a product or input stream with secondary mass $M_{sec}$ and total mass $M_{tot}$:

$$RC = \frac{M_{sec}}{M_{tot}}$$

Distinguish **pre-consumer** (manufacturing scrap, which may have been reused within the same process anyway) from **post-consumer** (material recovered after use). Many standards exclude internally reused process scrap, and counting it inflates the indicator.

**Closure degree and virgin dependence.** With primary input $M_p$ and secondary input $M_s$:

$$\text{Closure} = \frac{M_s}{M_p + M_s}, \qquad \text{Virgin dependence} = \frac{M_p}{M_p + M_s}$$

**Renewable and bio-based share.** Share of input from renewable sources, which should be reported alongside evidence of sustainable sourcing, because renewable does not mean low impact.

#### Use-phase indicators

**Lifetime extension ratio and utilization.**

$$LER = \frac{L}{L_{ref}}, \qquad \text{Utilization} = \frac{t_{active}}{t_{available}}$$

where $L$ is the actual lifetime and $L_{ref}$ a reference (industry average or baseline). Service-based indicators relate impact to function, for example mass per 1,000 service hours.

**Repair and reuse indicators.** Share of units repaired, number of use cycles per unit, repairability scores (some jurisdictions publish scoring methods for specific product groups), and spare parts availability periods.

#### Output-side indicators

**Collection rate.** Share of products or waste actually collected for treatment:

$$\eta_c = \frac{M_{collected}}{M_{generated}}$$

**Input-based versus output-based recycling rate.**

$$RR_{in} = \frac{M_{to\ recycling}}{M_{generated}}, \qquad RR_{out} = \frac{M_{recovered\ as\ material}}{M_{generated}}$$

The output-based version accounts for sorting rejects, contamination, and process losses, so $RR_{out} \le RR_{in}$. When a regulation or report states a "recycling rate", check which one it uses.

**Effective recycling rate (chain view).**

$$RR_{eff} = \eta_c \cdot (1-\kappa) \cdot \eta_s \cdot \eta_p$$

with contamination share $\kappa$, sorting yield $\eta_s$, and process yield $\eta_p$. Losses compound, so a high rate at one stage can be hidden by weak performance at another.

**End-of-life recycling input rate.**

$$\text{EoL-RIR} = \frac{\text{old scrap used as input}}{\text{total input}}$$

**Recyclability.** A product-level estimate of the share of mass that can be recycled in practice. It is more reliable when it includes real-world collection, sorting, and processing performance, not only laboratory feasibility:

$$\text{Recyclability} = \sum_{i} f_i \cdot \eta_{c,i} \cdot \eta_{s,i} \cdot \eta_{p,i}$$

where $f_i$ is the mass fraction of material $i$ and the $\eta$ terms are its stage yields at scale.

**Reuse and remanufacture rate.** Share of end-of-life products or components that return to use without material reprocessing:

$$\text{Reuse rate} = \frac{\text{units reused or remanufactured}}{\text{units reaching end of use}}$$

**Retention (circular outflow) share.** Share of end-of-life mass retained at its highest feasible value route:

$$\text{Retention} = \frac{M_{reuse} + M_{reman} + M_{recovered\ material}}{M_{end\ of\ life}}$$

**Loss and dissipation share.** Mass landfilled, incinerated without material recovery, or dispersed (dissipative use). It is the complement used to find hotspots.

#### Material Circularity Indicator (MCI)

The MCI scores a product or company on a 0 to 1 scale. In its simplified product-level form, for product mass $M$:

$$V = M(1-F_R-F_U)$$



$$W_0 = M(1-C_R-C_C-C_U)$$



$$W_F = \frac{M\,F_R\,(1-E_F)}{E_F}, \qquad W_C = M(1-E_C)\,C_R$$



$$W = W_0 + \frac{W_F + W_C}{2}$$



$$LFI = \frac{V + W}{2M + \frac{W_F - W_C}{2}}, \qquad MCI = \max\left(0,\; 1 - LFI \cdot \frac{0.9}{X}\right)$$

where $V$ is virgin feedstock, $W$ unrecoverable waste, $F_R$ the recycled feedstock fraction, $F_U$ the reused feedstock fraction, $C_R$, $C_C$, $C_U$ the fractions collected for recycling, cascading, and reuse, $E_F$ and $E_C$ the efficiencies of the recycling processes for feedstock and for end-of-life material, $LFI$ the Linear Flow Index, and $X$ the utility factor. Verify against the current published methodology before external reporting.

**Strengths:** captures input, output, and lifetime in one score, and is widely recognised. **Limitations:** mass-based, does not weigh impacts or value, depends on the assumed utility baseline, and can reward recycling content without considering whether recycling is practicable at scale.

#### Value and financial indicators

- **Circular revenue share:** revenue from circular offerings divided by total revenue.
- **Circular investment share:** capital expenditure supporting circular activities divided by total capital expenditure.
- **Value retention:** residual value of products after reuse, repair, or remanufacture divided by original value.
- **Cost avoided:** avoided purchasing, disposal, and compliance costs due to circular measures.
- **Value gap:** monetary value lost to linear practices, as in the Circularity Gap approach.

Value indicators depend on classification rules (what counts as a circular product or service) and need transparent criteria to avoid inflation.

#### Impact-linked indicators

- **Avoided virgin extraction** $=$ secondary material actually substituting for virgin material, adjusted by a substitution ratio $s$: $A = s \cdot M_{secondary}$.
- **Avoided emissions** from circular practices versus a defined baseline, computed through life cycle assessment.
- **Absolute material footprint** and **absolute emissions**, to test whether improved circularity ratios coincide with a lower total burden.

### Allocation and Life Cycle Assessment Linkage

Whether recycled content and recycling at end of life are credited to the product that uses recycled content or to the product that supplies recyclable material is an **allocation** decision that can change results substantially. Common approaches:

| Approach | Logic | Typical effect |
| --- | --- | --- |
| Cut-off (recycled content) | Burdens of primary production stay with the first product, and the user of recycled material takes it burden-free | Rewards use of recycled content, gives no credit for recyclability |
| End-of-life recycling (avoided burden) | Credit for recyclable material at end of life | Rewards recyclability, gives no credit for recycled content |
| Mixed / 50:50 | Shares burdens and credits between supplier and user | Balanced but depends on a chosen factor |
| Circular Footprint Formula (EU PEF) | Combines recycled content, recycling at end of life, allocation factor, and quality ratios | Standardized method with parameter choices |

The material part of the Circular Footprint Formula, in simplified form, per unit of material:

$$CFF_{mat} = (1-R_1)E_V + R_1\left[A\,E_{rec} + (1-A)\,E_V\frac{Q_{S,in}}{Q_P}\right] + (1-A)\,R_2\left[E_{rec,EoL} - E^{*}_V\frac{Q_{S,out}}{Q_P}\right]$$

where $R_1$ is the recycled content, $R_2$ the end-of-life recycling output rate, $A$ the allocation factor (balancing supply and demand of recycled material), $E_V$ the emissions of virgin material production, $E_{rec}$ the emissions of recycling the input material, $E_{rec,EoL}$ the emissions of end-of-life recycling, $E^{*}_V$ the emissions avoided by displaced virgin material, and $Q_{S,in}/Q_P$, $Q_{S,out}/Q_P$ quality ratios of secondary to primary material. The full formula also contains energy recovery and disposal terms, and parameter values are published by the relevant authority. Always cite the version used.

### Reporting Frameworks and Standards

| Framework | Role | Notes |
| --- | --- | --- |
| ISO 59004, ISO 59010, ISO 59020 | Circular economy vocabulary and principles, business model guidance, and measuring and assessing circularity | ISO 59020 provides an approach for measurement and assessment at organization, product, and system level, and does not prescribe one score |
| WBCSD Circular Transition Indicators (CTI) | Company-level, cross-sector circularity measurement | Focuses on closing, optimizing, and valuing the loop, with mass-based inflow and outflow indicators and an optional impact lens [Unverified: current version and details] |
| Ellen MacArthur Foundation Circulytics and MCI | Company-level assessment and product-level indicator | Circulytics combines enablers and outcomes, and the MCI is the product-level score |
| Global Circularity Protocol for Business | Business-oriented protocol aligned with global circularity measurement | Check current governance and scope [Unverified] |
| GRI 301 (materials) and GRI 306 (waste) | Sustainability reporting disclosures | Cover material use, recycled input, waste generation, diversion, and disposal |
| European Sustainability Reporting Standards, ESRS E5 | EU corporate reporting on resource use and circular economy | The ESRS set has been under simplification, so confirm the current text and applicability [Unverified] |
| EU Product Environmental Footprint (PEF) and Circular Footprint Formula | Life cycle method with circularity allocation | Used in product category rules |
| EU circular economy monitoring framework | Macro indicators for policy tracking | Indicator list is revised periodically |
| Product Circularity Data Sheet (PCDS) and similar | Standardized product-level circularity data exchange | Supports comparison across products |
| Digital Product Passport (EU Ecodesign for Sustainable Products Regulation, (EU) 2024/1781) | Product data carrier, enabling product-level circularity indicators | Obligations phased in by product group through delegated acts |

### Practical Examples

**Example: Material Circularity Indicator for four product designs**

```python
def mci(M, F_R, F_U, C_R, C_C, C_U, E_F, E_C, X):
    V  = M * (1 - F_R - F_U)
    W0 = M * (1 - C_R - C_C - C_U)
    WF = M * F_R * (1 - E_F) / E_F
    WC = M * (1 - E_C) * C_R
    W  = W0 + (WF + WC) / 2
    LFI = (V + W) / (2 * M + (WF - WC) / 2)
    return max(0.0, 1 - LFI * 0.9 / X)

designs = {
    "Linear baseline":         dict(M=1, F_R=0.00, F_U=0.0, C_R=0.1, C_C=0, C_U=0.0, E_F=0.5, E_C=0.5, X=1.0),
    "Recycled content":        dict(M=1, F_R=0.30, F_U=0.0, C_R=0.6, C_C=0, C_U=0.0, E_F=0.9, E_C=0.9, X=1.0),
    "Recycled + longer life":  dict(M=1, F_R=0.30, F_U=0.0, C_R=0.6, C_C=0, C_U=0.0, E_F=0.9, E_C=0.9, X=2.0),
    "Reuse-oriented design":   dict(M=1, F_R=0.20, F_U=0.3, C_R=0.5, C_C=0, C_U=0.4, E_F=0.9, E_C=0.9, X=1.5),
}

for name, p in designs.items():
    print(f"{name:24s} MCI = {mci(**p):.3f}")
```

**Output**



```
Linear baseline          MCI = 0.123
Recycled content         MCI = 0.481
Recycled + longer life   MCI = 0.740
Reuse-oriented design    MCI = 0.808
```

Doubling the utility factor (twice the lifetime or intensity of use) lifts the score from 0.481 to 0.740 without changing recycled content or collection. This shows why use-phase measures matter: a recycling-only indicator would show no difference between the second and third designs. All inputs are illustrative.

**Example: Sensitivity of a circular material use rate to numerator and denominator**

```python
DMC, U = 5000.0, 700.0       # illustrative units (million tonnes)

def cmur(u, dmc):
    return u / (dmc + u)

cases = {
    "Baseline":       (U,        DMC),
    "Recycling +10%": (U * 1.10, DMC),
    "DMC -10%":       (U,        DMC * 0.90),
    "Both":           (U * 1.10, DMC * 0.90),
}
for name, (u, d) in cases.items():
    print(f"{name:22s} CMUR = {cmur(u, d):5.1%}")

target = 0.232
needed_U = target * DMC / (1 - target)
print(f"\nU needed for {target:.1%} at constant DMC: {needed_U:.1f} (x{needed_U / U:.2f} baseline)")
```

**Output**



```
Baseline               CMUR = 12.3%
Recycling +10%         CMUR = 13.3%
DMC -10%               CMUR = 13.5%
Both                   CMUR = 14.6%
U needed for 23.2% at constant DMC: 1510.4 (x2.16 baseline)
```

A 10% fall in material consumption raises the rate more than a 10% rise in recycling does, with no additional recycling. For this reason, the rate should be read alongside the absolute material footprint and the recycled tonnage. The calculation also shows that doubling the rate, as policy targets aim to do, requires more than doubling circular use when consumption stays constant. The numbers are illustrative.

**Example: Allocation sensitivity with the Circular Footprint Formula**

```python
E_V, E_rec, E_rec_eol, E_V_star = 10.0, 3.0, 2.0, 10.0   # kg CO2e per kg (illustrative)
R1, R2 = 0.30, 0.60
Qin_over_Qp, Qout_over_Qp = 1.0, 0.8

def cff_material(A):
    t1 = (1 - R1) * E_V
    t2 = R1 * (A * E_rec + (1 - A) * E_V * Qin_over_Qp)
    t3 = (1 - A) * R2 * (E_rec_eol - E_V_star * Qout_over_Qp)
    return t1 + t2 + t3

for A in (0.2, 0.5, 0.8):
    print(f"A = {A:.1f}  net = {cff_material(A):.2f} kg CO2e per kg")
```

**Output**



```
A = 0.2  net = 6.70 kg CO2e per kg
A = 0.5  net = 7.15 kg CO2e per kg
A = 0.8  net = 7.60 kg CO2e per kg
```

The same physical product system yields different footprints depending on the allocation factor, which determines how much credit goes to recycled content versus recyclability. Any comparison of circular claims must therefore state the allocation method and parameters. The factor values here are illustrative, not the published parameters.

**Example: Company material ledger converted into circularity indicators**

```python
inflow = {"virgin": 700.0, "recycled": 250.0, "reused": 50.0}                       # tonnes
eol    = {"reuse": 90.0, "reman": 60.0, "to_recycling": 480.0,
          "energy": 120.0, "landfill": 150.0}                                      # tonnes at end of life
recycling_yield = 0.75

total_in = sum(inflow.values())
total_eol = sum(eol.values())
recovered = eol["to_recycling"] * recycling_yield

metrics = {
    "Circular input share":           (inflow["recycled"] + inflow["reused"]) / total_in,
    "Virgin dependence":              inflow["virgin"] / total_in,
    "Input-based reuse+recycling":    (eol["reuse"] + eol["reman"] + eol["to_recycling"]) / total_eol,
    "Output-based retention":         (eol["reuse"] + eol["reman"] + recovered) / total_eol,
    "Landfill share":                 eol["landfill"] / total_eol,
}
for k, v in metrics.items():
    print(f"{k}: {v:.1%}")
```

**Output**



```
Circular input share: 30.0%
Virgin dependence: 70.0%
Input-based reuse+recycling: 70.0%
Output-based retention: 56.7%
Landfill share: 16.7%
```

The input-based rate suggests 70% of end-of-life mass is handled circularly, but after process losses only 56.7% is retained as reused, remanufactured, or recovered material. Reporting both avoids overstating performance.

**Example: Composite index ranking sensitivity to weights**

```python
X = {"recycled": 0.60, "lifetime": 0.30, "recovery": 0.50}   # normalized scores (0-1)
Y = {"recycled": 0.40, "lifetime": 0.70, "recovery": 0.44}

weight_sets = {
    "emphasis on recycled content": (0.5, 0.25, 0.25),
    "emphasis on lifetime":         (0.2, 0.50, 0.30),
    "equal weights":                (1/3, 1/3, 1/3),
}

def score(s, w):
    return w[0]*s["recycled"] + w[1]*s["lifetime"] + w[2]*s["recovery"]

for label, w in weight_sets.items():
    sx, sy = score(X, w), score(Y, w)
    leader = "X" if sx > sy else "Y"
    print(f"{label:30s} X={sx:.3f}  Y={sy:.3f}  leader={leader}")
```

**Output**



```
emphasis on recycled content   X=0.500  Y=0.485  leader=X
emphasis on lifetime           X=0.420  Y=0.562  leader=Y
equal weights                  X=0.467  Y=0.513  leader=Y
```

The ranking flips with the weights, although the underlying data do not change. Composite scores should publish their weights, justify them, and show sensitivity. Where trade-offs should not be compensated (for example, a high recycled content must not offset a hazardous-substance problem), use non-compensatory methods such as geometric aggregation or threshold rules.

### Composite Indices and Normalization

When several indicators are combined into a single score, the usual steps are normalization, weighting, and aggregation.

**Min-max normalization** of indicator $x_i$ with bounds $x_{min}$ and $x_{max}$ (or targets):

$$\tilde{x}_i = \frac{x_i - x_{min}}{x_{max} - x_{min}}$$

**Weighted arithmetic aggregation** (allows full compensation between indicators):

$$I_{arith} = \sum_i w_i \tilde{x}_i, \qquad \sum_i w_i = 1$$

**Weighted geometric aggregation** (partly non-compensatory, penalizes a very low indicator):

$$I_{geo} = \prod_i \tilde{x}_i^{\,w_i}$$

Good practice: justify weights (expert elicitation, stakeholder processes, or equal weights as a stated default), test alternative weights and normalizations, check correlation among indicators to avoid double counting, and publish the underlying indicator values alongside the composite.

### Uncertainty and Data Quality

- **Sources of uncertainty:** measurement error, estimated rather than weighed flows, classification inconsistencies, lifetime assumptions, product composition variability, and allocation choices.
- **Quantification:** propagate input uncertainty with analytical error propagation for simple ratios or with Monte Carlo simulation for nonlinear indicators such as the MCI.
- **First-order propagation** for a ratio indicator $R = N/D$ with independent errors:

$$\left(\frac{\sigma_R}{R}\right)^2 \approx \left(\frac{\sigma_N}{N}\right)^2 + \left(\frac{\sigma_D}{D}\right)^2$$

The approximation degrades when relative errors are large [Inference: Monte Carlo is typically preferred in that case].

- **Data quality scoring:** rate each datum on reliability, completeness, temporal, geographic, and technological representativeness (a pedigree-style approach) and carry ratings through to the reported result.
- **Reporting:** give ranges, distinguish measured from estimated values, and state the data year and version.

### Digital Infrastructure for Measurement

- **Material ledger:** a structured record of material and component inflows, stocks, and outflows by type, source, and destination, fed by procurement, ERP, inventory, weighbridge, and waste manifest data.
- **Bill of materials and composition data:** link product records to material composition, recycled content, hazardous substances, and disassembly information, using supplier declarations and, where available, Digital Product Passports.
- **Traceability and chain of custody:** unique identifiers and documented handovers allow verification of recycled content and end-of-life routes. Mass-balance accounting is permitted under some schemes and contested under others, so the claim type must be stated.
- **Material flow analysis tools:** stock-and-flow models turn ledger data into indicators and forecasts, and they identify where losses occur.
- **IoT and sensing:** weighing, sorting analytics, and condition monitoring supply operational data for utilization, repair, and recovery indicators.
- **Calculation pipelines:** treat indicator calculations as versioned code with tests, so that results are reproducible and changes to formulas or factors are traceable.
- **Master data and taxonomies:** consistent material, waste, and product classifications (for example waste codes and trade codes) allow aggregation and benchmarking.
- **Disclosure and assurance:** machine-readable tagging of sustainability reports, audit trails from source data to published indicators, and independent verification where claims are public.
- **Data governance:** commercial confidentiality of composition data, data-sharing agreements, access control, and data protection compliance where personal data is involved.

### Choosing and Combining Metrics

```mermaid
flowchart TD
    A[What decision will the metric inform?] --> B{Scope}
    B -- Policy or national --> C[CMUR, material footprint, resource productivity, recycling rates by stream]
    B -- Sector or supply chain --> D[Closure degree, EoL-RIR, flow-based MFA indicators, circular value indicators]
    B -- Company --> E[Recycled inflow, retention, circular revenue, CTI or Circulytics-style set]
    B -- Product --> F[Recycled content, recyclability, MCI, lifetime and utilization, DPP data]
    C --> G[Add impact lens: absolute footprint and emissions]
    D --> G
    E --> G
    F --> G
    G --> H[Check: boundary, allocation, data quality, rebound, burden shifting]
    H --> I[Set targets with baseline, owner, and review cycle]
```

**Selection criteria for a good indicator**

| Criterion | Question |
| --- | --- |
| Relevance | Does it reflect the circular strategy and the decision at hand? |
| Validity | Does it measure what it claims, at the stage where performance is determined? |
| Comparability | Are boundary, units, and formulas consistent across time and entities? |
| Verifiability | Can the data be audited? |
| Resistance to gaming | Can the score be improved without real change (for example by changing the denominator or counting internal scrap)? |
| Granularity | Is it sensitive enough to detect change, and does it allow drill-down by material or product? |
| Cost of data | Is the data collection effort proportionate to the value of the indicator? |
| Link to outcomes | Does improving the indicator reduce extraction, emissions, or other burdens? |

**Recommended minimum set for an organization** (adapt to context): a circular input share, a retention or output-based recovery rate, a lifetime or utilization measure for key products, a loss and landfill share, a revenue or investment share for circular offerings, and an absolute material footprint with a greenhouse gas indicator for context.

### Targets and Governance of Metrics

- **Baseline and boundary:** fix a baseline year, restate it when methods change, and document inclusions and exclusions.
- **Targets by indicator type:** pair relative targets (recycled content share) with absolute targets (virgin material tonnage, emissions), so that growth does not hide progress or lack of it.
- **Ownership:** assign accountable owners for data, calculation, and performance.
- **Review cycle:** update indicators, factors, and boundaries on a defined schedule, and record changes.
- **Assurance:** internal control checks plus external verification for public claims.
- **Incentives:** avoid linking incentives to an indicator that can be improved without real change, and review the metric after targets are set.

### Common Pitfalls

- **Treating one metric as circularity:** a high recycling rate can coexist with high virgin consumption and short product life.
- **Denominator effects:** ratio indicators such as the CMUR can rise when total consumption falls, which may reflect economic conditions rather than circular strategy.
- **Input-based recycling rates:** counting material sent to recycling instead of material recovered inflates results.
- **Counting internal process scrap as recycled content:** inflates recycled input shares and gives no credit to real recovery.
- **Mixing mass and value:** a mass-weighted rate can be dominated by low-value bulk materials and hide the status of scarce, high-impact materials.
- **Allocation opacity:** results that cannot be compared because the allocation method and parameters are not stated.
- **Ignoring quality:** downcycled material counted as equal to material that substitutes for virgin at the same quality.
- **Ignoring impact:** circular practices with large transport, energy, or chemical burdens can increase total impacts. Pair circularity indicators with life cycle assessment.
- **Rebound effects:** cheaper secondary materials or lower product costs can raise consumption. Track absolute footprints.
- **Composite score opacity:** unexplained weights and normalization.
- **Boundary shifting:** moving activities outside the reporting boundary improves the score without changing reality.
- **Static baselines and outdated factors:** product mixes, technologies, and electricity grids change.
- **Data gaps filled by estimates without disclosure:** report estimation shares and uncertainty.
- **Greenwashing risk:** public circularity claims need defined scope, verifiable data, and alignment with applicable green-claims and consumer-protection rules.

### Implementation Checklist

1. Define the **decision** the metrics inform and the audience (policy, investors, operations, customers).
2. Set the **boundary**: organizational scope, product scope, geography, time period, and materials covered.
3. Build the **material ledger** and product composition data, and identify estimated versus measured values.
4. Choose a **balanced indicator set** covering inputs, use, outputs, and outcomes, with at least one impact indicator.
5. Document **formulas, allocation rules, and data sources**, and version them.
6. Calculate **uncertainty ranges** and run sensitivity analysis on key assumptions (lifetimes, yields, allocation factors, weights).
7. Compare **input-based and output-based** indicators, and explain differences.
8. Validate results by **mass-balance reconciliation** and independent data where available.
9. Set **targets** with baselines, owners, and review dates, and pair relative with absolute targets.
10. **Report** with method notes, limitations, and assurance level, and monitor regulatory and standard updates.

**Conclusion**

Circularity metrics translate the principle of keeping resources in use into numbers that can guide policy, investment, and design. Macro indicators such as the circular material use rate and the global circularity metric show whether economies are substituting secondary for primary materials, and they also show how slowly this has progressed: the EU rate reached a record 12.2% in 2024 against a policy ambition of doubling it by 2030, while the global metric has been reported as declining to 6.9%. Meso and micro indicators (recycled content, retention, utilization, the Material Circularity Indicator, circular revenue, and value-based measures) show where an organization or product stands and where to intervene. No single indicator is sufficient. Credible measurement uses several indicators across stages, reads input-side and output-side results together, states allocation and boundary choices, reports uncertainty, and links circularity to absolute impacts so that burden shifting and rebound are visible. Digital maturity, in the form of material ledgers, product-level composition data, traceable calculation pipelines, and verifiable records, determines whether reported circularity reflects physical reality.

**Related Topics**

- Material Flow Analysis and dynamic stock modelling
- Life Cycle Assessment and the Circular Footprint Formula
- ISO 59020 circularity measurement and assessment
- WBCSD Circular Transition Indicators and Circulytics
- Digital Product Passports and product-level circularity data
- Recycling rate definitions and output-based measurement
- Composite indices, normalization, and weighting methods
- Circular economy reporting under sustainability disclosure standards
- Decoupling, rebound effects, and absolute resource targets
- Circular business model performance indicators
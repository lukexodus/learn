## Emissions Intensity and Carbon Performance Metrics


### Overview

An **emissions intensity** metric expresses greenhouse gas (GHG) emissions relative to a unit of activity, output, or economic value. Where an absolute emissions figure answers "how much total GHG did we emit?", an intensity figure answers "how efficiently do we generate each unit of output?". **Carbon performance metrics** are the broader family of indicators (intensity ratios, absolute targets, alignment scores, temperature ratings, and trajectory comparisons) used to judge whether an organization, product, portfolio, or sector is decarbonizing at a pace consistent with climate goals.

The foundation is the GHG Protocol's emissions classification (Scope 1, 2, and 3), with all emissions normalized to carbon dioxide equivalent ($\text{CO}_2\text{e}$) using Global Warming Potentials (GWPs). A **GWP** converts the warming effect of a gas into the equivalent mass of $\text{CO}_2$ over a fixed horizon (commonly 100 years, with the specific GWP values depending on the IPCC Assessment Report adopted).

**Key Points**

- Intensity metrics normalize emissions, enabling comparison across organizations of different sizes and tracking efficiency through growth.
- Intensity can fall while absolute emissions rise; both must be reported to avoid misleading conclusions.
- Denominator choice determines what the metric means and how comparable it is.
- Performance metrics extend beyond ratios to include pathway alignment, temperature scoring, and benchmark-relative measures.

---

### Foundations: Absolute vs. Intensity

**Absolute emissions** are the total mass of GHG released in a period:

$$E_{abs} = \sum_{i} \left( A_i \times EF_i \right)$$

where $A_i$ is the activity data (e.g., kWh of electricity, liters of diesel) and $EF_i$ is the emission factor (e.g., kg $\text{CO}_2\text{e}$ per kWh) for source $i$.

**Emissions intensity** divides absolute emissions by a normalizing denominator $D$:

$$I = \frac{E_{abs}}{D}$$

**Example**

A municipal government emits 12,000 t $\text{CO}_2\text{e}$ in Year 1 serving 60,000 residents, and 12,600 t $\text{CO}_2\text{e}$ in Year 2 serving 70,000 residents.

$$I_1 = \frac{12{,}000}{60{,}000} = 0.200 \text{ t CO}_2\text{e per resident}$$



$$I_2 = \frac{12{,}600}{70{,}000} = 0.180 \text{ t CO}_2\text{e per resident}$$

Intensity fell by 10% while absolute emissions rose by 5%. This is the classic "decoupling without absolute reduction" pattern.

**Key Points**

| Aspect | Absolute | Intensity |
| --- | --- | --- |
| Measures | Total environmental load | Efficiency per unit |
| Aligned with | Science-based, budget-based targets | Growth-adjusted targets |
| Risk | Penalizes growth | Can mask rising total emissions |
| Best for | Cumulative budget accountability | Benchmarking and operational efficiency |

---

### Emissions Scopes as Numerators

Intensity metrics can use different numerators depending on the boundary chosen.

- **Scope 1**: Direct emissions from owned or controlled sources (boilers, fleet vehicles, process emissions).
- **Scope 2**: Indirect emissions from purchased electricity, steam, heating, and cooling. Reported using two methods: **location-based** (grid-average emission factors) and **market-based** (contractual instruments such as renewable energy certificates or power purchase agreements).
- **Scope 3**: All other indirect value-chain emissions across 15 categories (purchased goods, business travel, use of sold products, investments, etc.).

A common combined numerator is Scope 1 + Scope 2 (market- or location-based, which must be stated). Scope 3 inclusion substantially changes the figure, so the boundary must always be disclosed.

---

### Types of Denominators

The denominator defines the metric's meaning. Selecting a denominator should follow relevance to the organization's core activity.

| Denominator Type | Example Metric | Typical Use |
| --- | --- | --- |
| **Economic** | t $\text{CO}_2\text{e}$ / million currency revenue | Cross-sector benchmarking, investor reporting |
| **Physical output** | kg $\text{CO}_2\text{e}$ / tonne of cement | Heavy industry, manufacturing |
| **Energy** | g $\text{CO}_2\text{e}$ / kWh generated | Utilities, power sector |
| **Service/functional unit** | g $\text{CO}_2\text{e}$ / passenger-km | Transport, logistics |
| **Spatial** | kg $\text{CO}_2\text{e}$ / m² floor area / year | Buildings, real estate, public facilities |
| **Per capita / headcount** | t $\text{CO}_2\text{e}$ / FTE or / resident | Offices, municipalities, countries |
| **Digital activity** | g $\text{CO}_2\text{e}$ / transaction, / GB, / document processed | Software, data centers, digital services |

**Key Points**

- **Economic intensity** (per revenue) is influenced by price changes and inflation, so a firm can appear to improve simply by raising prices. Using inflation-adjusted or constant-currency revenue reduces (but does not eliminate) this distortion.
- **Physical intensity** is more stable and comparable within a sector but is meaningless across sectors.
- **Per-capita** metrics are intuitive but ignore differences in economic structure and climate.

---

### Common Corporate Intensity Metrics

#### Revenue-Based Intensity

$$I_{rev} = \frac{E_{S1+S2}}{\text{Revenue (millions)}}$$

Used widely in disclosure frameworks and investor analysis. It allows comparison across companies in different sectors but is sensitive to currency, pricing, and revenue mix.

#### Weighted Average Carbon Intensity (WACI)

WACI is a portfolio-level metric (promoted by the TCFD) that weights each holding's revenue-based intensity by its portfolio weight:

$$WACI = \sum_{i=1}^{n} w_i \times \frac{E_i}{R_i}$$

where $w_i$ is the weight of holding $i$ in the portfolio, $E_i$ is its emissions, and $R_i$ is its revenue.

**Example**

| Holding | Weight $w_i$ | Emissions $E_i$ (t) | Revenue $R_i$ (M) | Intensity $E_i/R_i$ | Contribution |
| --- | --- | --- | --- | --- | --- |
| A | 0.50 | 100,000 | 500 | 200 | 100.0 |
| B | 0.30 | 20,000 | 400 | 50 | 15.0 |
| C | 0.20 | 5,000 | 250 | 20 | 4.0 |

$$WACI = 100.0 + 15.0 + 4.0 = 119.0 \text{ t CO}_2\text{e / M revenue}$$

#### Carbon Footprint (Financed Emissions Basis)

Portfolio carbon footprint attributes a share of each investee's emissions to the investor based on ownership:

$$\text{Footprint} = \frac{\sum_{i} \left( \dfrac{V_i}{EV_i} \times E_i \right)}{\text{Portfolio value}}$$

where $V_i$ is the investor's holding value and $EV_i$ is the investee's enterprise value (including cash, where the methodology specifies it). Methodologies vary (e.g., PCAF vs. other frameworks), so the attribution factor definition should be stated.

#### Product Carbon Intensity

For a product, intensity is taken over the life cycle (cradle-to-gate or cradle-to-grave), per functional unit:

$$I_{product} = \frac{\sum E_{lifecycle}}{\text{functional unit}}$$



---

### Intensity Metrics for Digital Operations

Within a digital maturity context, intensity metrics apply directly to ICT and software services.

**Common digital intensity indicators**

- **Data center energy efficiency**: Power Usage Effectiveness (PUE).

$$PUE = \frac{E_{facility}}{E_{IT}}$$

A PUE of 1.0 is the theoretical minimum; real values are higher. PUE measures energy overhead, not carbon, and must be combined with grid emission factors for a carbon view.

- **Carbon Usage Effectiveness (CUE)**:

$$CUE = \frac{\text{Total CO}_2\text{e from facility energy}}{E_{IT}}$$

- **Per-transaction or per-document carbon intensity**:

$$I_{txn} = \frac{E_{kWh} \times EF_{grid}}{N_{transactions}}$$

**Example: Document Management System**

A document management system consumes 18,000 kWh/year across servers and storage, hosted on a grid with an emission factor of 0.55 kg $\text{CO}_2\text{e}$/kWh, and processes 450,000 document operations per year.

$$E = 18{,}000 \times 0.55 = 9{,}900 \text{ kg CO}_2\text{e}$$



$$I_{txn} = \frac{9{,}900}{450{,}000} = 0.022 \text{ kg CO}_2\text{e per operation} = 22 \text{ g}$$

If digitization drives operations up to 600,000 while efficiency work reduces consumption to 17,000 kWh, then:

$$I_{txn,new} = \frac{17{,}000 \times 0.55}{600{,}000} \approx 0.0156 \text{ kg} = 15.6 \text{ g}$$

Intensity falls about 29% even though throughput grew by a third. (Figures are illustrative; the emission factor is an assumed value, and real factors vary by country, year, and source.)

---

### Carbon Performance Metrics Beyond Ratios

#### Year-over-Year and Base-Year Change

$$\Delta I (\%) = \frac{I_t - I_{base}}{I_{base}} \times 100$$

A **base year** is the reference period against which progress is measured. Base-year **recalculation** policies adjust the baseline for structural changes (acquisitions, divestments, methodology changes) so comparisons remain like-for-like.

#### Compound Annual Reduction Rate

$$CARR = 1 - \left( \frac{I_{end}}{I_{start}} \right)^{1/n}$$

where $n$ is the number of years. This expresses the steady annual reduction rate needed to move from $I_{start}$ to $I_{end}$.

**Example**: To halve intensity over 10 years:

$$CARR = 1 - (0.5)^{1/10} \approx 0.067 \;(6.7\% \text{ per year})$$

#### Sectoral Decarbonization Approach (SDA)

SDA is a method used in science-based target setting for homogeneous sectors. It converges a company's intensity toward a sector-wide intensity target for a future year, with the company's allocation depending on its market share and starting intensity. Companies with higher starting intensity must reduce faster to converge.

#### Absolute Contraction Approach (ACA)

ACA applies a uniform annual linear reduction to absolute emissions. Under a well-below-2°C-aligned ambition, the required rate is commonly cited as around 2.5% per year, and under 1.5°C-aligned ambition around 4.2% per year (relative to base-year absolute emissions). Exact current rates depend on the specific version of the target-setting guidance, so the latest methodology should be checked [Unverified for current guidance versions].

#### Implied Temperature Rise (ITR)

Temperature alignment scores translate a company's or portfolio's projected emissions trajectory into an implied global temperature outcome by comparing it with a carbon budget. Results differ by provider because of differing assumptions about scope coverage, budget allocation, and extrapolation of targets, so values are not directly comparable across methodologies.

#### Carbon Budget Alignment

$$\text{Budget share} = \frac{\sum_{t=t_0}^{T} E_t}{B_{alloc}}$$

where $B_{alloc}$ is the portion of a global carbon budget allocated to the entity. A ratio above 1 indicates overshoot.

---

### Intensity Calculation Workflow

```mermaid
flowchart TD
    A[Define organizational boundary] --> B[Define operational boundary: Scope 1, 2, 3]
    B --> C[Collect activity data]
    C --> D[Select emission factors and GWP set]
    D --> E[Calculate absolute emissions in tCO2e]
    E --> F[Select relevant denominator]
    F --> G[Compute intensity ratio]
    G --> H[Compare vs. base year, peers, and targets]
    H --> I{Intensity AND absolute trend aligned?}
    I -->|Yes| J[Report progress]
    I -->|No| K[Investigate drivers and adjust strategy]
    K --> C
```

---

### Visual: Intensity vs. Absolute Divergence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif">
<title>Intensity vs. Absolute Emissions Divergence (svg_diagram)</title>
<rect x="0" y="0" width="640" height="360" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Intensity vs. Absolute Emissions (svg_diagram)</text>
<line x1="70" y1="300" x2="590" y2="300" stroke="#444" stroke-width="2" />
<line x1="70" y1="50" x2="70" y2="300" stroke="#444" stroke-width="2" />
<text x="330" y="335" text-anchor="middle" font-size="12" fill="#444">Year</text>
<text x="25" y="175" text-anchor="middle" font-size="12" fill="#444" transform="rotate(-90 25 175)">Index (Year 1 = 100)</text>
<polyline points="100,200 220,185 340,165 460,140 560,115" fill="none" stroke="#c0392b" stroke-width="3" />
<polyline points="100,200 220,215 340,230 460,245 560,255" fill="none" stroke="#27ae60" stroke-width="3" />
<polyline points="100,200 220,170 340,125 460,85 560,60" fill="none" stroke="#2980b9" stroke-width="3" stroke-dasharray="6,4" />
<circle cx="560" cy="115" r="4" fill="#c0392b" />
<circle cx="560" cy="255" r="4" fill="#27ae60" />
<circle cx="560" cy="60" r="4" fill="#2980b9" />
<text x="400" y="78" font-size="12" fill="#2980b9">Output / activity (growing)</text>
<text x="380" y="118" font-size="12" fill="#c0392b">Absolute emissions (rising)</text>
<text x="380" y="272" font-size="12" fill="#27ae60">Emissions intensity (falling)</text>
<text x="320" y="352" text-anchor="middle" font-size="11" fill="#666">Illustrative: output grows faster than emissions, so intensity falls while absolute emissions rise.</text>
</svg>

---

### Normalization Pitfalls and Data Quality

**Key Points**

- **Denominator volatility**: Revenue or output swings (e.g., recession, price shocks) can move intensity without any real change in operations.
- **Methodology consistency**: Changing emission factor databases, GWP sets, or boundary definitions between periods breaks comparability. Disclose and recalculate.
- **Scope 2 dual reporting**: Reporting only market-based figures can understate location-based grid impact and vice versa; the GHG Protocol requires disclosing both.
- **Scope 3 estimation uncertainty**: Spend-based methods (using economic emission factors) are coarse and can obscure real reductions, while supplier-specific data is more accurate but harder to obtain.
- **Outsourcing effects**: Shifting emissions-heavy activities to suppliers lowers Scope 1 and 2 intensity but may increase Scope 3 without any net benefit.
- **Offsets and removals**: Intensity based on gross emissions is generally preferred; reporting net figures should clearly separate gross emissions from removals and offsets.
- **Greenwashing risk**: Selecting favorable denominators or boundaries without disclosure can produce misleadingly good-looking intensity figures.

---

### Benchmarking and Target Setting

#### Choosing Appropriate Targets

| Target Type | Description | Strength | Weakness |
| --- | --- | --- | --- |
| Absolute | Reduce total tCO2e by X% by year Y | Aligns with carbon budgets | Constrains growth |
| Intensity | Reduce tCO2e per unit by X% by year Y | Accommodates growth | Allows absolute increase |
| Net-zero | Reduce to residual level, neutralize remainder | Long-term alignment | Depends on credible removals |

#### Target Intensity Calculation Example

A facility has a base intensity of 80 kg $\text{CO}_2\text{e}$/m²/year and sets a 40% reduction target:

$$I_{target} = 80 \times (1 - 0.40) = 48 \text{ kg CO}_2\text{e/m}^2\text{/year}$$

If floor area is expected to grow from 20,000 m² to 28,000 m², the absolute emissions implied by the target are:

$$E_{target} = 48 \times 28{,}000 = 1{,}344{,}000 \text{ kg} = 1{,}344 \text{ t}$$

compared to base absolute emissions of $80 \times 20{,}000 = 1{,}600$ t. Absolute emissions fall by 16% despite 40% area growth.

---

### Implementation: Computing Intensity Metrics in Code

**Example**

```python
from dataclasses import dataclass

@dataclass
class EmissionRecord:
    period: str
    scope1_t: float      # tCO2e
    scope2_t: float      # tCO2e (state location- or market-based)
    denominator: float   # e.g., revenue in millions, floor area, transactions
    denominator_unit: str

def intensity(rec: EmissionRecord, include_scope3: float = 0.0) -> float:
    total = rec.scope1_t + rec.scope2_t + include_scope3
    if rec.denominator <= 0:
        raise ValueError("Denominator must be positive")
    return total / rec.denominator

def carr(i_start: float, i_end: float, years: int) -> float:
    """Compound annual reduction rate."""
    return 1 - (i_end / i_start) ** (1 / years)

def waci(holdings):
    """holdings: list of (weight, emissions_t, revenue_millions)"""
    return sum(w * (e / r) for w, e, r in holdings)

base = EmissionRecord("2022", 1200.0, 3400.0, 85.0, "M PHP revenue")
curr = EmissionRecord("2025", 1050.0, 2900.0, 102.0, "M PHP revenue")

i_base = intensity(base)
i_curr = intensity(curr)

print(f"Base intensity:    {i_base:.2f} tCO2e / {base.denominator_unit}")
print(f"Current intensity: {i_curr:.2f} tCO2e / {curr.denominator_unit}")
print(f"Change:            {(i_curr - i_base) / i_base * 100:.1f}%")
print(f"Realized CARR:     {carr(i_base, i_curr, 3) * 100:.2f}% per year")
print(f"WACI example:      {waci([(0.5, 100000, 500), (0.3, 20000, 400), (0.2, 5000, 250)]):.1f}")
```

**Output**

```text
Base intensity:    54.12 tCO2e / M PHP revenue
Current intensity: 38.73 tCO2e / M PHP revenue
Change:            -28.4%
Realized CARR:     10.29% per year
WACI example:      119.0
```

Verification of the first value: $(1200 + 3400) / 85 = 54.12$; second: $(1050 + 2900) / 102 = 38.73$; the CARR follows from $1 - (38.73/54.12)^{1/3} \approx 0.1029$. (Behavior of floating-point rounding may vary slightly by environment.)

---

### Reporting Frameworks and Standards

| Framework/Standard | Relevance to Intensity and Performance Metrics |
| --- | --- |
| **GHG Protocol** (Corporate Standard, Scope 2 Guidance, Scope 3 Standard) | Defines scopes, boundaries, and accounting principles underpinning all numerators |
| **ISO 14064-1 / ISO 14067** | Organization-level GHG quantification and product carbon footprint |
| **TCFD / ISSB IFRS S2** | Requires climate-related metrics, including GHG emissions and, where relevant, intensity and cross-industry metrics |
| **CDP** | Questionnaire collecting intensity figures by chosen denominator |
| **GRI 305** | Includes a GHG emissions intensity disclosure |
| **SBTi** | Target validation using ACA and SDA pathways |
| **PCAF** | Financed emissions accounting for financial institutions |
| **ESRS E1 (CSRD)** | Includes GHG intensity per net revenue disclosure |

Specific disclosure requirements and thresholds change over time and differ by jurisdiction, so the currently applicable text of each standard should be consulted [Unverified for current regulatory status].

---

### Interpreting Results: A Decision Framework

**Key Points**

1. **Check both axes**: Evaluate intensity and absolute trends together; divergence signals growth-driven or efficiency-driven change.
2. **Decompose the change**: Attribute intensity movement to numerator effects (energy mix, efficiency, process change) versus denominator effects (revenue growth, output change).
3. **Use a decomposition identity** (a simple two-factor form):

$$\Delta E = \underbrace{\left( I_1 - I_0 \right) D_0}_{\text{efficiency effect}} + \underbrace{I_0 \left( D_1 - D_0 \right)}_{\text{activity effect}} + \underbrace{\left( I_1 - I_0 \right)\left( D_1 - D_0 \right)}_{\text{interaction}}$$

**Example**: With $I_0 = 0.20$, $D_0 = 60{,}000$, $I_1 = 0.18$, $D_1 = 70{,}000$:

- Efficiency effect: $(0.18 - 0.20) \times 60{,}000 = -1{,}200$ t
- Activity effect: $0.20 \times (70{,}000 - 60{,}000) = +2{,}000$ t
- Interaction: $(-0.02)(10{,}000) = -200$ t
- Total: $-1{,}200 + 2{,}000 - 200 = +600$ t, which matches the observed change ($12{,}600 - 12{,}000$).

4. **Compare against credible references**: Peer medians, sector pathways, or science-based trajectories.
5. **Account for uncertainty**: Report ranges where Scope 3 or estimated data dominate.

---

### Best Practices

- State the boundary, scope coverage, GWP set, and Scope 2 method alongside every intensity figure.
- Pair intensity targets with an absolute emissions view to avoid growth masking.
- Choose denominators tied to the organization's core activity and keep them stable across reporting periods.
- Use inflation-adjusted or constant-currency denominators for economic intensity when pricing volatility is high.
- Establish and document a base-year recalculation policy.
- Where possible, use supplier-specific or activity-based data over spend-based estimates for material Scope 3 categories.
- Obtain independent assurance (limited or reasonable) for publicly disclosed metrics.
- Separate gross emissions, avoided emissions, removals, and offsets in reporting.

---

### Common Mistakes

- Comparing intensities computed with different denominators or boundaries.
- Reporting an improving intensity while ignoring rising absolute emissions.
- Mixing location-based and market-based Scope 2 values between periods.
- Treating avoided emissions (e.g., "emissions saved by customers") as reductions in the organization's inventory.
- Ignoring base-year recalculation after mergers, divestments, or methodology changes.
- Using a single global emission factor when regional factors are materially different.

---

### Conclusion

Emissions intensity and carbon performance metrics convert raw GHG inventories into decision-useful indicators of efficiency, trajectory, and alignment. Intensity ratios reveal operational efficiency and enable benchmarking, while absolute metrics, pathway approaches such as SDA and ACA, and alignment measures such as temperature scoring indicate whether decarbonization is sufficient. Robust practice requires transparent boundaries, consistent denominators, dual reporting where mandated, and joint interpretation of intensity and absolute trends.

**Related Topics**

- GHG Protocol Scope 1, 2, and 3 accounting boundaries
- Emission factors and Global Warming Potentials
- Science Based Targets initiative (SBTi) methodologies
- Scope 3 category screening and data collection
- Product life cycle assessment and carbon footprinting
- Green software engineering and software carbon intensity
- Data center efficiency (PUE, CUE, WUE)
- Financed emissions and portfolio alignment
- Carbon offsetting, removals, and net-zero claims
- Climate-related disclosure (ISSB IFRS S2, ESRS E1, TCFD)
## Global Warming Potential and Carbon Dioxide Equivalents

### Overview

Greenhouse gases (GHGs) differ in how strongly they absorb infrared radiation and in how long they persist in the atmosphere. A tonne of methane (CH₄) and a tonne of carbon dioxide (CO₂) do not warm the climate equally, and they do not do so over the same period. **Global Warming Potential (GWP)** is the standard index for comparing them. **Carbon dioxide equivalent (CO₂e)** is the common unit that results when every gas is multiplied by its GWP and summed. It underpins national inventories, corporate carbon accounting, product footprints, and digital-sustainability metrics such as data center and software emissions.

**Key Points**

- GWP compares the cumulative radiative forcing caused by a one-off (pulse) emission of a gas with that of the same mass of CO₂, over a fixed time horizon.
- CO₂e = Σ (mass of gas × GWP of gas). It is a unit of accounting convenience, not a physical quantity of CO₂.
- The result depends on the **time horizon** (20, 100, or 500 years) and on the **IPCC Assessment Report (AR)** from which the GWP values come.
- Official reporting mostly uses the 100-year GWP (GWP-100).

### Physical Foundations

**Radiative forcing (RF)** is the change in net energy flux at the top of the atmosphere (W m⁻²) caused by a perturbation, such as an added GHG, after stratospheric temperatures have adjusted. Three gas properties determine its contribution to GWP:

- **Radiative efficiency ($A_i$):** forcing per unit mass in the atmosphere (W m⁻² kg⁻¹). It depends on the gas's absorption bands and on how much they overlap with existing absorbers.
- **Atmospheric lifetime / perturbation lifetime ($\tau_i$):** how long a pulse persists. Gases such as CH₄ and HFC-32 decay in years to a decade or so. N₂O persists for about a century. SF₆ and CF₄ persist for thousands of years or more.
- **Indirect effects:** some gases change the abundance of other forcing agents. For example, CH₄ oxidation affects tropospheric ozone, stratospheric water vapor, and, for fossil CH₄, adds CO₂.

CO₂ is the reference gas because it is the largest anthropogenic forcing agent, and because it does not decay with a single lifetime. Part of a CO₂ pulse is absorbed by the ocean and land within decades, while a fraction remains airborne for millennia.

### Mathematical Definition

The **Absolute Global Warming Potential (AGWP)** is the time-integrated forcing from a 1 kg pulse of gas $i$ over horizon $H$:

$$AGWP_i(H) = \int_0^H RF_i(t)\,dt = A_i \int_0^H f_i(t)\,dt$$

where $f_i(t)$ is the fraction of the pulse remaining at time $t$. The GWP is the ratio to CO₂:

$$GWP_i(H) = \frac{AGWP_i(H)}{AGWP_{CO_2}(H)}$$

**Single-exponential gases** (CH₄, N₂O, most halocarbons) decay as $f_i(t) = e^{-t/\tau_i}$, so:

$$AGWP_i(H) = A_i\,\tau_i\left(1 - e^{-H/\tau_i}\right)$$

**CO₂** uses a multi-exponential impulse response from a carbon-cycle model:

$$f_{CO_2}(t) = a_0 + \sum_{j=1}^{3} a_j\,e^{-t/\tau_j}$$



$$AGWP_{CO_2}(H) = A_{CO_2}\left[a_0 H + \sum_{j=1}^{3} a_j \tau_j\left(1 - e^{-H/\tau_j}\right)\right]$$

The coefficients commonly used (from the IPCC AR5 carbon-cycle response, Bern-type model) are $a_0 = 0.2173$, $a_1 = 0.2240$, $a_2 = 0.2824$, $a_3 = 0.2763$, with $\tau_1 = 394.4$, $\tau_2 = 36.54$, $\tau_3 = 4.304$ years. Later assessments update some inputs, so values may differ by report.

The integral of $f_{CO_2}$ grows with $H$ (using these coefficients, roughly 14.2 years at $H=20$, 52.4 years at $H=100$, and 183.6 years at $H=500$). A short-lived gas's integral saturates at about $\tau_i$ once $H \gg \tau_i$. Therefore **GWP of short-lived gases falls as the horizon lengthens**, while GWP of very long-lived gases (SF₆, PFCs) can rise.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 385" width="640" height="385" role="img">
<rect width="640" height="385" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Pulse Emission and Time-Integrated Forcing (svg_diagram)</text>
<line x1="60" y1="60" x2="60" y2="310" stroke="#333333" stroke-width="2" />
<line x1="60" y1="310" x2="600" y2="310" stroke="#333333" stroke-width="2" />
<path d="M60,170 C110,195 160,225 260,245 C320,255 360,260 400,262 L400,310 L60,310 Z" fill="#1f77b4" fill-opacity="0.30" stroke="none" />
<path d="M60,80 C100,200 150,300 240,308 L400,309 L400,310 L60,310 Z" fill="#d62728" fill-opacity="0.35" stroke="none" />
<path d="M60,170 C110,195 160,225 260,245 C320,255 360,260 400,262 L600,280" fill="none" stroke="#1f77b4" stroke-width="3" />
<path d="M60,80 C100,200 150,300 240,308 L600,309" fill="none" stroke="#d62728" stroke-width="3" />
<line x1="400" y1="62" x2="400" y2="310" stroke="#555555" stroke-width="2" stroke-dasharray="6,5" />
<text x="400" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Time horizon H</text>
<text x="330" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">GWP(H) = shaded area of gas / shaded area of CO2</text>
<text x="330" y="337" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Time since emission (years)</text>
<text x="22" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111" transform="rotate(-90 22 185)">Forcing per kg emitted</text>
<rect x="440" y="80" width="14" height="14" fill="#d62728" fill-opacity="0.6" />
<text x="462" y="92" font-family="Arial, sans-serif" font-size="13" fill="#111111">Short-lived gas (high efficiency)</text>
<rect x="440" y="104" width="14" height="14" fill="#1f77b4" fill-opacity="0.6" />
<text x="462" y="116" font-family="Arial, sans-serif" font-size="13" fill="#111111">CO2 (slow, multi-timescale decay)</text>
</svg>

### Worked Calculation: Numerical GWP for a Hypothetical Gas

The example below uses a **hypothetical** gas (not a real species) with relative per-kg radiative efficiency $A_i/A_{CO_2} = 100$ and lifetime $\tau_i = 12$ years. It shows how the horizon changes GWP.

$$GWP_i(H) = \frac{A_i}{A_{CO_2}} \cdot \frac{\tau_i\left(1 - e^{-H/\tau_i}\right)}{a_0 H + \sum_j a_j \tau_j\left(1 - e^{-H/\tau_j}\right)}$$

**Example**

```python
import math

# CO2 impulse-response coefficients (IPCC AR5 WG1 Ch. 8 supplementary material)
A0 = 0.2173
A = [0.2240, 0.2824, 0.2763]
TAU = [394.4, 36.54, 4.304]

def co2_integral(H: float) -> float:
    """Integral of the CO2 impulse response from 0 to H (units: years)."""
    return A0 * H + sum(a * t * (1 - math.exp(-H / t)) for a, t in zip(A, TAU))

def exp_integral(tau: float, H: float) -> float:
    """Integral of a single-exponential decay from 0 to H (units: years)."""
    return tau * (1 - math.exp(-H / tau))

def gwp(rel_efficiency: float, tau: float, H: float) -> float:
    return rel_efficiency * exp_integral(tau, H) / co2_integral(H)

for H in (20, 100, 500):
    print(H, round(co2_integral(H), 1), round(gwp(100, 12, H), 1))
```

**Output**

```text
20 14.2 68.3
100 52.4 22.9
500 183.6 6.5
```

The columns are horizon $H$ (years), the integrated CO₂ response (years), and the GWP of the hypothetical gas. The GWP falls from about 68 to about 7 as $H$ lengthens, because the gas decays quickly while the CO₂ integral keeps growing. Exact figures may differ slightly with the coefficient set and numerical precision used.

### Time Horizons

| Horizon | Typical use | Emphasis |
| --- | --- | --- |
| GWP-20 | Near-term warming analysis, short-lived climate pollutant (SLCP) mitigation studies | Strongly weights short-lived gases such as CH₄ |
| GWP-100 | Default in inventories, regulation, corporate and product accounting | Balanced, but a convention rather than a physical optimum |
| GWP-500 | Long-term, legacy-effect analysis | Weights persistent gases (SF₆, PFCs) and discounts short-lived ones |

The choice of 100 years is a policy convention. Disclosing the horizon alongside any CO₂e figure is good practice. Many organizations report GWP-100 as the primary figure and GWP-20 as a sensitivity case for methane-heavy activities.

### Assessment Report Values

GWP values change between IPCC assessments as radiative efficiencies, lifetimes, the CO₂ response, and the treatment of indirect effects are updated. AR6 (2021) is the most recent completed Working Group I assessment [Unverified: check for newer IPCC publications before finalizing a reporting methodology]. Verify any value against the source table of the report you cite before using it in formal reporting.

**AR6 GWP by time horizon**

| Gas | Lifetime (years, approx.) | GWP-20 | GWP-100 | GWP-500 |
| --- | --- | --- | --- | --- |
| CO₂ | n/a (reference) | 1 | 1 | 1 |
| CH₄ (fossil) | 11.8 | 82.5 | 29.8 | 10.0 |
| CH₄ (non-fossil) | 11.8 | 80.8 | 27.0 | 7.3 |
| N₂O | 109 | 273 | 273 | 130 |
| HFC-134a | 14 | 4,140 | 1,526 | 436 |
| SF₆ | 3,200 | 18,300 | 25,200 | 34,100 |
| CF₄ (PFC-14) | 50,000 | 5,300 | 7,380 | 10,600 |

**GWP-100 across assessment reports**

| Gas | SAR (1995) | AR4 (2007) | AR5 (2013) | AR6 (2021) |
| --- | --- | --- | --- | --- |
| CH₄ | 21 | 25 | 28 (34 with carbon-climate feedback) | 29.8 fossil / 27.0 non-fossil |
| N₂O | 310 | 298 | 265 (298 with feedback) | 273 |
| HFC-134a | 1,300 | 1,430 | 1,300 | 1,526 |
| SF₆ | 23,900 | 22,800 | 23,500 | 25,200 |
| CF₄ | 6,500 | 7,390 | 6,630 | 7,380 |
| NF₃ | n/a | 17,200 | 16,100 | 17,400 |

**Notes on the values**

- **Fossil vs non-fossil methane:** AR6 distinguishes them because oxidation of fossil CH₄ releases additional fossil CO₂, which biogenic CH₄ does not add to the net carbon stock in the same way.
- **Carbon-climate feedback:** AR5 published values both with and without feedbacks. UNFCCC reporting under the Paris Agreement's transparency framework uses the AR5 100-year values without feedback (CH₄ = 28, N₂O = 265), though Parties may additionally report other metrics.
- **Uncertainty:** the IPCC attaches ranges, such as roughly ±11 on the AR6 100-year methane value. CO₂e results therefore carry uncertainty beyond measurement error in activity data.
- **Blends:** the GWP of a refrigerant blend is the mass-weighted sum of its components. For example, R-410A (50% HFC-32 / 50% HFC-125 by mass) under AR5 is $0.5 \times 677 + 0.5 \times 3170 = 1923.5$.

### Carbon Dioxide Equivalents (CO₂e)

The CO₂e of an emission inventory is:

$$E_{CO_2e} = \sum_{i} m_i \cdot GWP_i(H)$$

where $m_i$ is the mass of gas $i$ emitted. Units are typically kg, t, or Mt CO₂e.

**Distinguishing related terms**

- **GWP-weighted CO₂e (emission-based):** the metric above, used in inventories and carbon footprints.
- **CO₂-equivalent concentration:** the CO₂ concentration that would produce the same radiative forcing as a mixture of gases. This is a climate-science quantity, not an accounting one, and the two should not be interchanged.
- **Carbon vs CO₂ mass:** 1 t of carbon (C) corresponds to $44.01/12.01 \approx 3.664$ t CO₂. "tC" and "tCO₂e" must not be confused.

**The Kyoto basket** comprises seven GHGs: CO₂, CH₄, N₂O, hydrofluorocarbons (HFCs), perfluorocarbons (PFCs), SF₆, and NF₃. Ozone-depleting substances such as CFCs have large GWPs but are controlled under the Montreal Protocol and are generally excluded from Kyoto-basket totals.

```mermaid
flowchart TD
    A["Activity data: fuel, electricity, refrigerant, process"] --> B["Emission factors by gas: CO2, CH4, N2O, HFCs, SF6"]
    B --> C["Mass emitted per gas"]
    D["Select GWP set: AR version and time horizon"] --> E["Multiply mass by GWP"]
    C --> E
    E --> F["Sum across gases"]
    F --> G["Total tCO2e"]
    G --> H["Disclose method, GWP source, horizon"]
```

**Example**

A facility emits 1,200 t CO₂, 10 t fossil CH₄, 2 t N₂O, 0.05 t HFC-134a, and 0.001 t SF₆ in a year. The code applies AR6 GWP-100 values.

```python
GWP100_AR6 = {
    "CO2": 1.0,
    "CH4_fossil": 29.8,
    "N2O": 273.0,
    "HFC-134a": 1526.0,
    "SF6": 25200.0,
}

inventory_t = {
    "CO2": 1200.0,
    "CH4_fossil": 10.0,
    "N2O": 2.0,
    "HFC-134a": 0.05,
    "SF6": 0.001,
}

def to_co2e(inventory, gwp_table):
    return {gas: mass * gwp_table[gas] for gas, mass in inventory.items()}

co2e = to_co2e(inventory_t, GWP100_AR6)
total = sum(co2e.values())
for gas, val in co2e.items():
    print(f"{gas:10s} {val:8.1f} tCO2e  {100 * val / total:5.1f}%")
print(f"{'TOTAL':10s} {total:8.1f} tCO2e")
```

**Output**

```text
CO2          1200.0 tCO2e   55.9%
CH4_fossil    298.0 tCO2e   13.9%
N2O           546.0 tCO2e   25.4%
HFC-134a       76.3 tCO2e    3.6%
SF6            25.2 tCO2e    1.2%
TOTAL        2145.5 tCO2e
```

Although non-CO₂ gases are only about 0.07% of the physical mass emitted (13 kg per tonne of CO₂ roughly), they contribute about 44% of the CO₂e total. This shows why gas-level reporting matters.

**Horizon sensitivity for CH₄ + N₂O only (AR6):** GWP-100 gives $10 \times 29.8 + 2 \times 273 = 844$ tCO₂e. GWP-20 gives $10 \times 82.5 + 2 \times 273 = 1371$ tCO₂e, about 62% higher, driven entirely by methane.

### Alternative and Complementary Metrics

| Metric | What it measures | Notes |
| --- | --- | --- |
| **GTP (Global Temperature change Potential)** | Temperature change at a chosen future year per unit pulse emission, relative to CO₂ | Captures the climate response (ocean heat uptake) rather than cumulative forcing; sensitive to climate-model assumptions |
| **GWP*** | Treats a change in the emission *rate* of short-lived gases as equivalent to a one-off CO₂ pulse | Intended to reflect warming from flow versus stock pollutants; debated, and not used in official inventory reporting |
| **GWP_bio** | Adjusts GWP for biogenic carbon with rotation periods | Applied in bioenergy and forestry assessments |
| **Cost-effective metrics** | Equivalence based on economic or policy targets | Mainly research and policy-analysis use |

The simplest form of GWP* (Allen et al., 2018) is:

$$E^*_{CO_2\text{-}we}(t) = GWP_H \cdot H \cdot \frac{E(t) - E(t-\Delta t)}{\Delta t}$$

with $E$ the annual emission of the short-lived gas and $\Delta t$ commonly 20 years. A later refinement (Cain et al., 2019; Smith et al., 2021) adds a stock term:

$$E^*(t) = GWP_H\left[r\,H\,\frac{E(t) - E(t-\Delta t)}{\Delta t} + s\,E(t)\right]$$

with $r + s = 1$ (commonly $r = 0.75$, $s = 0.25$). Under GWP*, constant methane emissions yield little or no additional warming-equivalent, while a rise or cut is weighted much more heavily than under GWP-100.

### Standards and Reporting Frameworks

- **IPCC Guidelines for National GHG Inventories:** define the methods by which countries estimate gas-level emissions, which are then converted to CO₂e.
- **UNFCCC / Paris Agreement transparency framework:** Parties report using AR5 100-year GWPs, and may supplement them with other metrics.
- **GHG Protocol (Corporate Standard, Product Standard, Scope 2 and Scope 3 Standards):** require reporting of the Kyoto-basket gases in CO₂e, recommend GWP-100 from the most recent IPCC assessment, and ask for disclosure of the source used. The Corporate Standard also asks organizations to report gases separately where practicable.
- **ISO 14064-1 (organizations), ISO 14067 (products):** specify quantification and reporting of GHG emissions in CO₂e with documented GWP sources.
- **ISSB IFRS S2 and similar disclosure regimes:** call for GHG emissions in CO₂e using GWP values from the latest IPCC assessment available at the reporting date, with a 100-year horizon. Confirm the current text of any framework when preparing a disclosure, since requirements and effective dates change.
- **Green Software Foundation's Software Carbon Intensity (SCI):** expresses software emissions per functional unit in gCO₂e:

$$SCI = \frac{(E \times I) + M}{R}$$

where $E$ is energy consumed (kWh), $I$ is grid carbon intensity (gCO₂e/kWh), $M$ is embodied emissions apportioned to the workload, and $R$ is the functional unit (for example, per user or per API call).

### Application to Digital Sustainability

Digital infrastructure emissions involve several gases, not just CO₂:

- **Electricity use** (servers, networks, end-user devices): mainly CO₂, with small CH₄ and N₂O contributions from fuel combustion embedded in grid emission factors.
- **Cooling systems:** HFC refrigerant leakage in data center chillers and air conditioning, often with GWPs in the thousands.
- **Electrical switchgear and gas-insulated equipment:** SF₆ leakage, with a GWP-100 above 20,000.
- **Backup generators:** diesel combustion (CO₂, CH₄, N₂O).
- **Embodied emissions:** semiconductor manufacturing uses fluorinated gases (PFCs, NF₃, SF₆, HFCs), which are significant per unit of product.

**Design patterns for carbon accounting systems**

1. **Store gas-level mass, not just CO₂e.** Keeping the native mass of each gas lets a reporting pipeline recompute totals when the GWP set changes (for example, moving from AR5 to AR6) without losing the underlying data.
2. **Version the GWP library.** Record the gas, AR version, time horizon, fossil/non-fossil flag, effective date, and source for each GWP value.
3. **Check emission-factor provenance.** Published emission factors (such as kg CO₂e/kWh) already have a GWP set baked in. Mixing factors built on different AR versions silently produces inconsistent totals.
4. **Apply recalculation policy.** When a GWP set is updated, decide whether to restate base-year and prior-year figures so trends stay comparable. Disclose the choice.
5. **Report the horizon and metric with every figure.** A CO₂e number with no stated GWP source is not reproducible.

An illustrative record structure:

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class GwpValue:
    gas: str              # e.g. "CH4_fossil"
    report: str           # e.g. "AR6"
    horizon_years: int    # 20, 100, or 500
    value: float
    includes_cc_feedback: bool
    source_table: str     # citation for audit trail

def convert(mass_t: float, gwp: GwpValue) -> float:
    """Convert a gas mass in tonnes to tCO2e using a versioned GWP entry."""
    return mass_t * gwp.value
```

### Limitations and Common Pitfalls

**Conceptual limitations**

- GWP is based on a **pulse** emission, whereas real emissions are continuous. This matters most for short-lived gases, where a sustained constant emission behaves differently from a pulse, which is the motivation for GWP*.
- The 100-year horizon is a convention. It does not match climate targets framed around peak temperature or near-term warming, and it understates the near-term contribution of short-lived gases.
- GWP measures cumulative forcing and not temperature response, so it does not directly indicate peak warming or the timing of impacts.
- Species such as aerosols, black carbon, NOₓ, and aviation contrails have regionally variable and uncertain effects, and are not well described by a single global GWP.
- Equivalence in CO₂e does not mean equivalent impacts. Short-lived gases cause their warming soon after emission and then largely disappear, while CO₂ persists, so the two are not interchangeable in mitigation planning.

**Practical pitfalls**

- Mixing GWP sets from different assessment reports in one inventory.
- Comparing figures reported with different time horizons.
- Confusing tC with tCO₂ (a factor of about 3.664).
- Ignoring refrigerant and process-gas emissions because they are small in mass.
- Treating a CO₂e total as a single indicator for decisions where the gas mix matters, such as methane abatement versus CO₂ removal.
- Using cited GWP values without checking that the value matches the intended fossil or biogenic classification.

Calculated values and numeric outputs in this reference depend on the coefficient set, assessment report, and rounding used, so results may vary between tools and methodologies.

**Conclusion**

GWP converts the different warming effects of GHGs into a single comparable unit by integrating pulse-emission forcing over a chosen horizon and normalizing to CO₂. CO₂e then makes multi-gas inventories additive and reportable. Both depend on the AR version and time horizon, so every CO₂e figure should be accompanied by its GWP source and horizon, and carbon accounting systems should store gas-level data so results can be recomputed and audited.

**Related Topics**

- Radiative forcing and climate sensitivity
- Global Temperature change Potential (GTP) and GWP* in detail
- Kyoto-basket gases and the Montreal Protocol
- GHG Protocol Scope 1, 2, and 3 accounting
- Emission factor databases and lifecycle assessment
- Software Carbon Intensity (SCI) and data center carbon accounting
- Biogenic carbon accounting and carbon removal metrics
- Uncertainty quantification in carbon footprints
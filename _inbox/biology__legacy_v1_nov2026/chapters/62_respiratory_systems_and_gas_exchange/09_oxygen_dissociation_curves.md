## Oxygen Dissociation Curves

### Overview

An **oxygen dissociation curve** (also called the oxyhemoglobin dissociation curve, ODC) plots the fraction of hemoglobin binding sites occupied by oxygen against the partial pressure of oxygen ($P_{O_2}$). In human blood it is **sigmoidal**, and that shape explains how blood can load oxygen at the lungs and release it in the tissues.

- **X-axis:** $P_{O_2}$ in mmHg (or kPa; $1\ \text{kPa} \approx 7.5\ \text{mmHg}$).
- **Y-axis:** hemoglobin oxygen saturation ($S_{O_2}$, %), or less often oxygen content (mL $O_2$/dL blood).
- **Reference condition:** adult human blood at pH 7.40, $P_{CO_2}$ 40 mmHg, 37 °C, with normal 2,3-bisphosphoglycerate (2,3-BPG).

Saturation is defined as:

$$S_{O_2} = \frac{[HbO_2]}{[Hb] + [HbO_2]}$$

### Molecular Basis of the Sigmoid Shape

#### Hemoglobin Structure

Adult hemoglobin (HbA) is a heterotetramer, $\alpha_2\beta_2$. Each subunit carries one heme group with a ferrous ($Fe^{2+}$) iron that reversibly binds one $O_2$ molecule, so one tetramer binds up to four $O_2$ molecules.

#### Cooperativity and the T/R Transition

Hemoglobin exists in two broad quaternary conformations:

| State | Name | $O_2$ affinity | Stabilized by |
| --- | --- | --- | --- |
| **T** | Tense (deoxy) | Low | Salt bridges, 2,3-BPG, $H^+$, $CO_2$ (carbamate) |
| **R** | Relaxed (oxy) | High (about 150-300 times higher than T, model-dependent) | Bound $O_2$ |

Oxygen binding to the first subunits destabilizes the T state. In the stereochemical mechanism usually attributed to Perutz, oxygenation pulls the heme iron into the porphyrin plane. This drags the proximal histidine (F8) and shifts the F helix, breaking salt bridges and rotating one $\alpha\beta$ dimer relative to the other by roughly 15°. The molecule moves toward the R state, so later $O_2$ molecules bind more readily. This positive **cooperativity** produces the sigmoid curve.

```mermaid
flowchart LR
    T["T state (tense): low O2 affinity"] <-->|"O2 binding favors R"| R["R state (relaxed): high O2 affinity"]
    E1["Increased H+"] -->|"stabilizes"| T
    E2["Increased CO2 (carbamate)"] -->|"stabilizes"| T
    E3["Increased 2,3-BPG"] -->|"stabilizes"| T
    E4["Increased temperature"] -->|"favors"| T
    E5["Decreased H+, CO2, 2,3-BPG, temperature"] -->|"favors"| R
```

### Mathematical Descriptions

#### Hill Equation

The Hill equation is the simplest quantitative description of cooperative binding:

$$Y = \frac{P^{n}}{P_{50}^{n} + P^{n}}$$

where $Y$ is fractional saturation, $P$ is $P_{O_2}$, $P_{50}$ is the $P_{O_2}$ at 50% saturation, and $n$ (the **Hill coefficient**) measures cooperativity.

- Human adult Hb: $n \approx 2.7$ over the mid-range of the curve.
- Myoglobin: $n = 1$ (no cooperativity, hyperbolic curve).
- Theoretical maximum for a tetramer: $n = 4$ (all-or-none binding).

The linearized **Hill plot** is:

$$\log\frac{Y}{1-Y} = n \log P - n \log P_{50}$$

Plotting $\log\frac{Y}{1-Y}$ against $\log P$ gives a slope of $n$ at the midpoint and an x-intercept of $\log P_{50}$. The real Hill plot is S-shaped. Its low-saturation and high-saturation asymptotes each have a slope of 1, corresponding to the affinities of the T and R states.

#### Adair Equation

The Adair equation models four sequential binding steps with association constants $K_1$ to $K_4$:

$$Y = \frac{K_1P + 2K_1K_2P^2 + 3K_1K_2K_3P^3 + 4K_1K_2K_3K_4P^4}{4\left(1 + K_1P + K_1K_2P^2 + K_1K_2K_3P^3 + K_1K_2K_3K_4P^4\right)}$$

#### Monod-Wyman-Changeux (MWC) Model

The MWC concerted model describes hemoglobin as an equilibrium between T and R states:

$$Y = \frac{\alpha(1+\alpha)^{n-1} + Lc\alpha(1+c\alpha)^{n-1}}{(1+\alpha)^n + L(1+c\alpha)^n}$$

with $\alpha = P/K_R$, $c = K_R/K_T$, $L = [T_0]/[R_0]$ (the allosteric constant), and $n = 4$ binding sites.

#### Severinghaus Empirical Equation

For clinical calculation, the Severinghaus approximation fits the standard human curve closely:

$$S_{O_2} = \left(\frac{23400}{P^3 + 150P} + 1\right)^{-1}$$

At $P = 26.8$ mmHg it gives about 49.9%, at 40 mmHg about 74.9%, and at 100 mmHg about 97.7%. This agrees with standard physiological values better than a single-$n$ Hill fit at the extremes.

### Anatomy of the Curve

(svg_diagram) shown below illustrates the standard curve, a right-shifted curve, and a left-shifted curve.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 400" width="620" height="400" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="620" height="400" fill="#ffffff" />
<text x="310" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Oxygen–Hemoglobin Dissociation Curves (svg_diagram)</text>

<g stroke="#dddddd" stroke-width="1">
<line x1="60" y1="40" x2="560" y2="40" />
<line x1="60" y1="115" x2="560" y2="115" />
<line x1="60" y1="190" x2="560" y2="190" />
<line x1="60" y1="265" x2="560" y2="265" />
</g>

<g stroke="#222222" stroke-width="1.5">
<line x1="60" y1="340" x2="560" y2="340" />
<line x1="60" y1="40" x2="60" y2="340" />
</g>

<g font-size="11" fill="#333333" text-anchor="end">
<text x="54" y="344">0</text>
<text x="54" y="269">25</text>
<text x="54" y="194">50</text>
<text x="54" y="119">75</text>
<text x="54" y="44">100</text>
</g>

<g font-size="11" fill="#333333" text-anchor="middle">
<text x="60" y="358">0</text>
<text x="131.4" y="358">20</text>
<text x="202.9" y="358">40</text>
<text x="274.3" y="358">60</text>
<text x="345.7" y="358">80</text>
<text x="417.1" y="358">100</text>
<text x="488.6" y="358">120</text>
<text x="560" y="358">140</text>
</g>
<text x="310" y="382" text-anchor="middle" font-size="12" fill="#222222">PO2 (mmHg)</text>
<text x="18" y="190" text-anchor="middle" font-size="12" fill="#222222" transform="rotate(-90 18 190)">Hemoglobin saturation (%)</text>

<g stroke="#888888" stroke-width="1" stroke-dasharray="4,3">
<line x1="60" y1="190" x2="155.7" y2="190" />
<line x1="155.7" y1="190" x2="155.7" y2="340" />
</g>

<polyline fill="none" stroke="#2ca02c" stroke-width="2.5" points="60,340 95.7,300.1 131.4,190 167.1,115.3 202.9,79.9 238.6,63.4 274.3,54.7 310,49.9 345.7,46.9 417.1,43.9 488.6,42.4 560,41.5" />

<polyline fill="none" stroke="#d62728" stroke-width="2.5" points="60,340 95.7,330.7 131.4,289 167.1,226.3 202.9,168.7 238.6,127.6 274.3,100.3 310,82.6 345.7,71.2 417.1,58 488.6,51.1 560,47.5" />

<polyline fill="none" stroke="#1f77b4" stroke-width="3" points="60,340 77.9,336.7 95.7,320.5 113.6,288.1 131.4,246.4 149.3,204.1 167.1,167.5 185,138.1 202.9,115.9 238.6,87.1 274.3,70.6 310,61 345.7,55 417.1,48.4 488.6,45.1 560,43.3" />

<circle cx="417.1" cy="47.5" r="5" fill="#ff7f0e" stroke="#222222" />
<circle cx="202.9" cy="115" r="5" fill="#9467bd" stroke="#222222" />
<circle cx="155.7" cy="190" r="5" fill="#222222" />

<rect x="335" y="195" width="222" height="128" fill="#ffffff" stroke="#999999" />
<g font-size="11" fill="#222222">
<line x1="343" y1="212" x2="373" y2="212" stroke="#1f77b4" stroke-width="3" />
<text x="380" y="216">Normal (P50 = 26.8 mmHg)</text>
<line x1="343" y1="230" x2="373" y2="230" stroke="#d62728" stroke-width="2.5" />
<text x="380" y="234">Right shift (P50 = 36 mmHg)</text>
<line x1="343" y1="248" x2="373" y2="248" stroke="#2ca02c" stroke-width="2.5" />
<text x="380" y="252">Left shift (P50 = 20 mmHg)</text>
<circle cx="358" cy="270" r="5" fill="#ff7f0e" stroke="#222222" />
<text x="380" y="274">Arterial: PO2 100, about 97%</text>
<circle cx="358" cy="288" r="5" fill="#9467bd" stroke="#222222" />
<text x="380" y="292">Mixed venous: PO2 40, about 75%</text>
<circle cx="358" cy="306" r="5" fill="#222222" />
<text x="380" y="310">P50 point: 50% saturation</text>
</g>
</svg>

The right- and left-shifted curves are Hill-model illustrations with $n = 2.7$. They show the direction and relative size of shifts, not measured clinical data.

#### Functional Regions

| Region | Approx. $P_{O_2}$ | Approx. $S_{O_2}$ | Physiological meaning |
| --- | --- | --- | --- |
| **Plateau** (flat upper part) | 60-100+ mmHg | 90-98% | Loading is protected: alveolar $P_{O_2}$ can fall substantially with little loss of saturation |
| **Steep part** | 20-40 mmHg | about 30-75% | Small $P_{O_2}$ drops in tissue release large amounts of $O_2$ |
| **$P_{50}$** | about 26.8 mmHg | 50% | Standard index of hemoglobin $O_2$ affinity |
| **Low end** | <20 mmHg | <30% | Reserve released in metabolically extreme tissue (e.g., working muscle) |

#### Reference Points (Standard Human Curve)

| $P_{O_2}$ (mmHg) | $S_{O_2}$ (%) | Context |
| --- | --- | --- |
| 100 | about 97-98 | Normal arterial blood |
| 60 | about 90 | Clinical threshold of respiratory failure ("60-90 rule") |
| 40 | about 75 | Normal mixed venous blood |
| 26.8 | 50 | $P_{50}$ |
| 20 | about 32 | Heavily working tissue |

#### Why the Sigmoid Shape Is Useful

- **Loading:** across the plateau, blood leaving the lung is almost fully saturated even at high altitude or with mild lung disease.
- **Unloading:** at rest, tissues extract about 25% of arterial $O_2$ content (venous saturation about 75%), which leaves a large **venous reserve**.
- **Reserve on demand:** during exercise, tissue $P_{O_2}$ falls, and temperature and acidity rise and shift the curve right, so extraction can rise to 70-80% or more.

### Oxygen Content and Delivery

Hemoglobin saturation is not the same as oxygen content. Content depends on hemoglobin concentration, saturation, and a small dissolved fraction.

$$C_{O_2} = \left(1.34 \times [Hb] \times S_{O_2}\right) + \left(0.003 \times P_{O_2}\right)\quad \left(\text{mL } O_2/\text{dL}\right)$$

- **1.34 mL/g** (Hüfner constant): clinical value for the $O_2$ carried per gram of hemoglobin. The theoretical stoichiometric maximum is about 1.39 mL/g, and published clinical constants range from about 1.34 to 1.39 depending on the source and the dyshemoglobin content.
- **0.003 mL/dL/mmHg:** solubility of $O_2$ in plasma, so dissolved $O_2$ is linear in $P_{O_2}$.
- $[Hb]$ is in g/dL and $S_{O_2}$ is a fraction.

Oxygen delivery to tissues is:

$$DO_2 = CO \times C_{aO_2} \times 10\quad \left(\text{mL/min, with } CO \text{ in L/min}\right)$$

Typical resting values are $CO \approx 5$ L/min and $C_{aO_2} \approx 20$ mL/dL, giving $DO_2 \approx 1000$ mL/min. The factor of 10 converts dL to L.

### Factors That Shift the Curve

A **right shift** raises $P_{50}$ (lower affinity, easier unloading). A **left shift** lowers $P_{50}$ (higher affinity, harder unloading, easier loading). Shifts move the position of the curve but do not change the maximal saturation or the oxygen-carrying capacity.

#### Summary Table

| Factor | Right shift (↑$P_{50}$) | Left shift (↓$P_{50}$) |
| --- | --- | --- |
| pH | Acidosis (↓pH) | Alkalosis (↑pH) |
| $P_{CO_2}$ | Hypercapnia | Hypocapnia |
| Temperature | Fever, exercise | Hypothermia |
| 2,3-BPG | Increased (chronic hypoxia, anemia, altitude) | Decreased (stored blood, severe acidosis over time) |
| Hemoglobin type | HbS, some low-affinity variants | HbF, some high-affinity variants |
| Ligands | n/a | Carbon monoxide (carboxyhemoglobin), methemoglobin |

A common mnemonic for a right shift is "CADET, face right": **C**O₂, **A**cid, **D**PG (2,3-BPG), **E**xercise, **T**emperature.

```mermaid
flowchart TD
    A["Metabolically active tissue"] --> B["Higher CO2, H+, temperature"]
    A --> C["Chronic hypoxia raises 2,3-BPG"]
    B --> D["Curve shifts RIGHT (higher P50)"]
    C --> D
    D --> E["Lower Hb affinity"]
    E --> F["More O2 unloaded at a given tissue PO2"]
    G["Lung capillary: lower CO2 and H+"] --> H["Curve shifts LEFT (lower P50)"]
    H --> I["Higher Hb affinity"]
    I --> J["Improved O2 loading in the lung"]
```

#### The Bohr Effect

The **Bohr effect** is the decrease in hemoglobin $O_2$ affinity caused by lower pH or higher $P_{CO_2}$. It has two mechanisms:

1. **Proton effect:** protonation of specific residues, notably the C-terminal His146 of the β chains, favors salt-bridge formation (with Asp94) that stabilizes the T state.
2. **Direct $CO_2$ effect:** $CO_2$ forms carbamate on the N-terminal amino groups of the globin chains, which also stabilizes T and releases $H^+$.

The quantitative Bohr coefficient for whole blood is approximately:

$$\frac{\Delta \log_{10} P_{50}}{\Delta pH} \approx -0.48$$

Its physiological value is that tissue capillaries (high $CO_2$, low pH) promote $O_2$ release, while pulmonary capillaries (lower $CO_2$ as it is exhaled, higher pH) promote $O_2$ loading.

#### The Haldane Effect (Complement of the Bohr Effect)

The **Haldane effect** is the increase in blood's capacity to carry $CO_2$ when hemoglobin is deoxygenated. Deoxy-Hb (T state) binds $H^+$ and forms carbamate more readily. This promotes $CO_2$ uptake in tissues and $CO_2$ release in the lungs, and it is thermodynamically coupled to the Bohr effect.

#### 2,3-Bisphosphoglycerate (2,3-BPG)

- Produced in red blood cells by the Rapoport-Luebering shunt of glycolysis (bisphosphoglycerate mutase), and degraded by a phosphatase.
- Binds in the central cavity of **deoxyhemoglobin** between the two β chains (contacts include β His2, Lys82, His143) and stabilizes the T state.
- Without 2,3-BPG ("stripped" hemoglobin) the $P_{50}$ falls to roughly 12-14 mmHg.
- Levels rise over hours to days in chronic hypoxia (altitude, chronic lung disease, anemia) and fall during storage of banked red cells, so the curve shifts left in stored blood until 2,3-BPG regenerates after transfusion.

#### Temperature

Higher temperature lowers affinity. An approximate empirical coefficient is $\Delta\log_{10}P_{50}/\Delta T \approx 0.024$ per °C. This facilitates $O_2$ release in warm, working muscle, while hypothermia left-shifts the curve and can impair unloading.

### Hemoglobin Variants and Dyshemoglobins

#### Myoglobin

Myoglobin is a monomeric heme protein in muscle. Its $P_{50}$ is about 2-3 mmHg and its curve is **hyperbolic** ($n = 1$):

$$Y = \frac{P}{P_{50} + P}$$

It holds $O_2$ at the low $P_{O_2}$ values where hemoglobin has already released most of its $O_2$, so it acts as a muscle store and a facilitator of intracellular $O_2$ diffusion.

#### Fetal Hemoglobin (HbF, $\alpha_2\gamma_2$)

HbF has a higher $O_2$ affinity than HbA (whole-blood $P_{50}$ about 19-21 mmHg). The γ chain has serine rather than histidine at position 143, so it binds 2,3-BPG less strongly. The left-shifted fetal curve favors net $O_2$ transfer from maternal to fetal blood across the placenta. The **double Bohr effect** reinforces this: acidification of maternal blood and alkalinization of fetal blood at the placenta each move their respective curves in a direction that favors transfer.

#### Carbon Monoxide (Carboxyhemoglobin, COHb)

- CO binds heme iron with an affinity about 200-250 times that of $O_2$.
- It reduces the number of sites available for $O_2$ (lower capacity) **and** shifts the remaining sites toward the R state, producing a **left shift** with a more hyperbolic shape. Unloading therefore becomes harder at the same capacity.
- $P_{aO_2}$ stays normal, because dissolved $O_2$ is unaffected.

#### Methemoglobin (MetHb)

Methemoglobin contains ferric ($Fe^{3+}$) iron, which cannot bind $O_2$. As with CO, the remaining ferrous sites are left-shifted, so loss of capacity is compounded by impaired unloading.

#### Sickle Hemoglobin (HbS) and Other Variants

- HbS (β6 Glu→Val) typically has a right-shifted curve ($P_{50}$ roughly 30-35 mmHg, varying with HbS fraction and 2,3-BPG). Deoxy-HbS polymerizes, causing sickling.
- Therapeutic strategies that left-shift the curve to reduce deoxy-HbS polymerization have been tried. One example, voxelotor, was withdrawn from the market in 2024 after safety and benefit concerns arose.
- Naturally occurring high-affinity variants cause a left shift and can produce erythrocytosis. Low-affinity variants can cause a right shift and apparent anemia with adequate tissue oxygenation.

### Comparative and Adaptive Physiology

| Organism / protein | Feature |
| --- | --- |
| Diving mammals | High myoglobin concentration in muscle for large intracellular $O_2$ stores |
| Camelids (llama, alpaca) | High-affinity Hb that supports loading at altitude |
| Bar-headed goose | Hb with increased affinity and respiratory adaptations for very high-altitude flight |
| Small mammals (e.g., mouse) | Higher $P_{50}$ (lower affinity) associated with high metabolic rate (values vary by species and conditions) |
| Fish | Many teleost Hbs show the **Root effect**: acidification reduces both affinity and maximum $O_2$ binding capacity, supporting $O_2$ secretion into the swim bladder and eye |
| Invertebrates | Hemocyanin (copper-based) and erythrocruorins with their own cooperativity and curve shapes |

In humans, ascent to high altitude causes hyperventilation. The resulting respiratory alkalosis shifts the curve **left**, which aids loading at low $P_{O_2}$. Over hours to days, rising 2,3-BPG shifts it back **right**. At extreme altitude, the alkalosis can dominate and favor loading. Which effect predominates depends on the altitude and acclimatization.

### Clinical and Laboratory Relevance

- **Pulse oximetry:** $S_{pO_2}$ estimates $S_{O_2}$ using two wavelengths and is displayed on the sigmoid curve's relationship to $P_{aO_2}$. Because of the plateau, a drop in $P_{aO_2}$ from 100 to 70 mmHg changes $S_{O_2}$ only a few percent, so saturation is insensitive to hypoxemia at high $P_{aO_2}$ and very sensitive at low values.
- **Limitations:** conventional two-wavelength oximeters can misread COHb as oxyhemoglobin and MetHb as roughly 85%, and pulse oximeters may overestimate saturation in people with darker skin pigmentation. Co-oximetry with multi-wavelength measurement on blood gas samples avoids these errors.
- **Measured vs. calculated saturation:** blood gas analyzers may calculate $S_{O_2}$ from $P_{O_2}$ using a standard curve, which is wrong when the curve is shifted or dyshemoglobins are present.
- **$P_{50}$ measurement:** performed by tonometry or a dedicated analyzer (e.g., optical methods with controlled gas mixtures), and reported at standard (pH 7.40, $P_{CO_2}$ 40 mmHg, 37 °C) or actual in-vivo conditions.
- **Transfusion:** stored red cells with depleted 2,3-BPG have transiently higher affinity until 2,3-BPG partially regenerates.
- **Anemia:** a lower hemoglobin concentration reduces $C_{aO_2}$ even though $P_{aO_2}$, $S_{O_2}$, and the curve itself can be normal.

### Worked Examples

#### Oxygen Content, Arterial vs. Venous

Given $[Hb] = 15$ g/dL, arterial $S_{O_2} = 0.975$ at $P_{aO_2} = 100$ mmHg, and venous $S_{O_2} = 0.75$ at $P_{vO_2} = 40$ mmHg:

$$C_{aO_2} = 1.34 \times 15 \times 0.975 + 0.003 \times 100 = 19.6 + 0.3 \approx 19.9\ \text{mL/dL}$$



$$C_{vO_2} = 1.34 \times 15 \times 0.75 + 0.003 \times 40 = 15.1 + 0.12 \approx 15.2\ \text{mL/dL}$$

The arteriovenous difference is about 4.7 mL/dL, an extraction ratio of about 24%.

#### Anemia

If $[Hb]$ falls to 7.5 g/dL with the same saturation and $P_{aO_2}$:

$$C_{aO_2} = 1.34 \times 7.5 \times 0.975 + 0.3 \approx 10.1\ \text{mL/dL}$$

Content halves while saturation and $P_{aO_2}$ are unchanged.

#### Carbon Monoxide Poisoning (Conceptual)

With total hemoglobin of 15 g/dL and 40% COHb, 9 g/dL remains functional. If its saturation is about 97%:

$$C_{aO_2} \approx 1.34 \times 9 \times 0.97 + 0.3 \approx 12.0\ \text{mL/dL}$$

$P_{aO_2}$ is normal, but content is far lower. The left shift also impairs release, so tissue hypoxia is worse than the content figure alone suggests.

#### Python: Hill Curve and Oxygen Content

**Example**

```python
import numpy as np

def hill_saturation(po2, p50=26.8, n=2.7):
    """Fractional Hb saturation from the Hill equation."""
    po2 = np.asarray(po2, dtype=float)
    return po2**n / (p50**n + po2**n)

def o2_content(hb_g_dl, sao2, pao2, hufner=1.34):
    """Oxygen content in mL O2 per dL blood."""
    return hufner * hb_g_dl * sao2 + 0.003 * pao2

print(f"{'PO2 (mmHg)':>10}   {'SaO2 (%)':>8}   {'CaO2 (mL/dL)':>12}")
for po2 in (27, 40, 60, 100):
    s = float(hill_saturation(po2))
    c = o2_content(15.0, s, po2)
    print(f"{po2:>10}   {s*100:>8.1f}   {c:>12.2f}")
```

**Output**



```
PO2 (mmHg)   SaO2 (%)   CaO2 (mL/dL)
        27       50.5          10.23
        40       74.7          15.13
        60       89.8          18.23
       100       97.2          19.84
```

The Hill model gives slightly lower saturation at high $P_{O_2}$ than the Severinghaus approximation (97.2% vs. about 97.7% at 100 mmHg). Exact values depend on the equation, constants, and conditions used.

#### Python: Shifting the Curve with pH and Temperature

**Example**

```python
def p50_adjusted(ph=7.40, temp_c=37.0, p50_std=26.8,
                 bohr=-0.48, temp_coeff=0.024):
    """Approximate P50 under altered pH and temperature.
    Coefficients are approximate empirical values and vary by dataset."""
    log_shift = bohr * (ph - 7.40) + temp_coeff * (temp_c - 37.0)
    return p50_std * 10**log_shift

scenarios = [
    ("Normal (pH 7.40, 37 C)", 7.40, 37.0),
    ("Acidosis (pH 7.20, 37 C)", 7.20, 37.0),
    ("Alkalosis (pH 7.60, 37 C)", 7.60, 37.0),
    ("Fever (pH 7.40, 39 C)", 7.40, 39.0),
    ("Acidosis + fever (pH 7.20, 39 C)", 7.20, 39.0),
]

print(f"{'Scenario':<34}{'P50 (mmHg)':>10}{'SaO2 at PO2 40 (%)':>20}")
for name, ph, t in scenarios:
    p50 = p50_adjusted(ph, t)
    sat = float(hill_saturation(40, p50=p50)) * 100
    print(f"{name:<34}{p50:>10.1f}{sat:>20.1f}")
```

**Output**



```
Scenario                          P50 (mmHg)  SaO2 at PO2 40 (%)
Normal (pH 7.40, 37 C)                  26.8                74.7
Acidosis (pH 7.20, 37 C)                33.4                61.9
Alkalosis (pH 7.60, 37 C)               21.5                84.3
Fever (pH 7.40, 39 C)                   29.9                68.6
Acidosis + fever (pH 7.20, 39 C)        37.3                54.6
```

Results are model-based approximations, and real blood behavior varies with individual hemoglobin, 2,3-BPG, and measurement conditions.

#### Python: Plotting the Curves

**Example**

```python
import numpy as np
import matplotlib.pyplot as plt

po2 = np.linspace(0, 140, 400)
curves = {"Normal (P50 26.8)": 26.8, "Right shift (P50 36)": 36.0, "Left shift (P50 20)": 20.0}

for label, p50 in curves.items():
    plt.plot(po2, hill_saturation(po2, p50=p50) * 100, label=label)

plt.xlabel("PO2 (mmHg)")
plt.ylabel("Hemoglobin saturation (%)")
plt.axhline(50, linestyle="--", linewidth=0.8)
plt.legend()
plt.show()
```

### Common Pitfalls

- **Shift vs. capacity:** a shift changes affinity ($P_{50}$), not maximal $O_2$-carrying capacity. Anemia or COHb change capacity or content.
- **Right shift is not simply "better":** it favors unloading but reduces loading. At extreme altitude a left shift can be advantageous for loading.
- **Saturation vs. content vs. partial pressure:** $S_{O_2}$, $C_{O_2}$, and $P_{O_2}$ answer different questions. Normal $P_{aO_2}$ and $S_{O_2}$ with a low $[Hb]$ still means low delivery.
- **Hill $n$ is an empirical fit:** the Hill coefficient is not the number of binding sites and varies depending on the saturation range fitted.
- **Standard vs. actual $P_{50}$:** a standard-condition $P_{50}$ can differ markedly from the in-vivo value when pH, $P_{CO_2}$, temperature, or 2,3-BPG differ.

**Key Points**

- The sigmoid curve arises from cooperative $O_2$ binding as hemoglobin shifts from the T state to the R state.
- The plateau protects $O_2$ loading in the lung. The steep region enables large $O_2$ release in tissues for small $P_{O_2}$ drops.
- $P_{50}$ (about 26.8 mmHg in normal adult blood) quantifies affinity. A higher $P_{50}$ means a right shift, a lower $P_{50}$ a left shift.
- The Bohr effect, $CO_2$, temperature, and 2,3-BPG right-shift the curve. HbF, alkalosis, hypothermia, and carbon monoxide left-shift it.
- Oxygen content equals bound $O_2$ (depends on $[Hb]$ and $S_{O_2}$) plus a small dissolved term.
- Myoglobin has a hyperbolic curve with a very low $P_{50}$, suited to storage and low-$P_{O_2}$ delivery.

**Conclusion**

The oxygen dissociation curve links hemoglobin's molecular allostery to whole-body oxygen transport. Its sigmoid shape lets blood load oxygen under a wide range of alveolar conditions and unload it where metabolic demand is highest. Shifts of the curve, caused by metabolic state, hemoglobin variants, and toxic ligands, tune this balance. Interpreting the curve correctly requires distinguishing affinity ($P_{50}$), capacity ($[Hb]$), and saturation, and recognizing when measurements such as pulse oximetry or calculated saturation can mislead.

**Related Topics**

- Hemoglobin structure, allostery, and the MWC/Adair models
- Bohr and Haldane effects in $CO_2$ transport
- Carbon dioxide transport and the carbon dioxide dissociation curve
- 2,3-BPG metabolism and the Rapoport-Luebering shunt
- Fetal and placental gas exchange
- Hypoxia, altitude acclimatization, and erythropoiesis
- Dyshemoglobinemias (carboxyhemoglobin, methemoglobin) and co-oximetry
- Pulse oximetry principles and measurement limitations
- Oxygen delivery, extraction, and tissue oxygenation (DO₂/VO₂)
- Comparative respiratory pigments (myoglobin, hemocyanin, erythrocruorin)
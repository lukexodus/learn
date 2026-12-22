## Gas Exchange Principles


### Overview

Gas exchange is the movement of respiratory gases, mainly oxygen ($O_2$) and carbon dioxide ($CO_2$), between an organism and its environment, and between the blood (or body fluids) and the cells. Because most organisms rely on aerobic metabolism, they must take up $O_2$ for oxidative phosphorylation and release $CO_2$, which is produced by the citric acid cycle and related reactions.

Every gas exchange system, from a bacterial cell membrane to a mammalian lung or an insect tracheal network, is governed by the same physical laws. The elements of respiration can be separated into four steps:

1. **Ventilation (convection):** bulk movement of air or water to the exchange surface.
2. **Diffusion across the respiratory membrane:** passive movement of gas down a partial pressure gradient.
3. **Transport (perfusion):** carriage of gases in blood or hemolymph by convection, often assisted by respiratory pigments.
4. **Tissue exchange and cellular respiration:** diffusion into cells and use in mitochondria.

The values in this reference are typical for a resting adult human at sea level unless stated otherwise. Actual values vary with age, fitness, health, altitude and measurement method.

### Physical Foundations

#### Composition of Air and Dalton's Law

Dry atmospheric air is approximately 78.1% nitrogen, 20.95% oxygen, 0.93% argon and about 0.04% carbon dioxide. **Dalton's law of partial pressures** states that in a gas mixture each gas exerts a pressure as if it alone occupied the volume, and total pressure is the sum of the partial pressures:

$$P_{total} = \sum P_i, \qquad P_{gas} = F_{gas} \times P_{total}$$

where $P_{gas}$ is the partial pressure of a gas and $F_{gas}$ is its fractional concentration.

**Example: Oxygen at sea level and at altitude**

At sea level, barometric pressure $P_B = 760$ mmHg and $F_{O_2} = 0.2095$:

$$P_{O_2} \approx 0.21 \times 760 \approx 159\ \text{mmHg (dry air)}$$

By the time air is humidified in the airways at body temperature, water vapor pressure ($P_{H_2O} = 47$ mmHg at 37 °C) must be subtracted:

$$P_{IO_2} = F_{IO_2} \times (P_B - P_{H_2O}) = 0.21 \times (760 - 47) \approx 150\ \text{mmHg}$$

At the summit of Mount Everest, $P_B$ is roughly 253 mmHg (approximate):

$$P_{IO_2} = 0.21 \times (253 - 47) \approx 43\ \text{mmHg}$$

The fraction of oxygen is unchanged, but its partial pressure is less than a third of the sea-level value. It is the partial pressure, not the percentage, that determines the diffusion gradient.

#### Henry's Law and Solubility

**Henry's law** states that the concentration of a gas dissolved in a liquid at equilibrium is proportional to its partial pressure:

$$C_{dissolved} = \alpha \times P_{gas}$$

where $\alpha$ is the solubility coefficient. For blood at 37 °C, $\alpha_{O_2} \approx 0.003$ mL $O_2$ per dL blood per mmHg. The solubility of $CO_2$ is roughly 20 to 25 times that of $O_2$.

At an arterial $P_{O_2}$ of 100 mmHg, dissolved $O_2$ is only:

$$0.003 \times 100 = 0.3\ \text{mL}\ O_2/\text{dL}$$

This is far too small to meet metabolic demand (a resting human consumes about 250 mL $O_2$ per minute), which is why hemoglobin and other respiratory pigments evolved.

#### Fick's Law of Diffusion

Passive diffusion of a gas across a membrane is described by Fick's law:

$$\dot{V}_{gas} = \frac{D \cdot A \cdot (P_1 - P_2)}{T}$$

where $\dot{V}_{gas}$ is the rate of gas transfer, $D$ is the diffusion coefficient of the gas, $A$ is the exchange surface area, $P_1 - P_2$ is the partial pressure difference across the barrier and $T$ is barrier thickness.

The diffusion coefficient depends on the gas and the medium. Combining Graham's law (diffusion rate is inversely proportional to the square root of molecular weight) with solubility:

$$D \propto \frac{\alpha}{\sqrt{MW}}$$

**Example: Why $CO_2$ diffuses faster than $O_2$ across tissue**

With a solubility ratio of about 24 and molecular weights of 44 ($CO_2$) and 32 ($O_2$):

$$\frac{D_{CO_2}}{D_{O_2}} \approx 24 \times \sqrt{\frac{32}{44}} \approx 24 \times 0.853 \approx 20$$

So $CO_2$ diffuses about 20 times faster than $O_2$ through the same membrane. This is why a very small partial pressure gradient of $CO_2$ (about 6 mmHg between mixed venous blood and alveolar gas) suffices, and why diffusion impairment affects oxygen long before carbon dioxide.

**Key Points**

- Gas exchange surfaces maximize $A$, minimize $T$ and maintain a large $\Delta P$.
- The human alveolar–capillary barrier is extremely thin (approximately 0.2 to 0.6 µm) with a surface area on the order of 50 to 100 m² (approximate range).
- Diffusion is efficient only over short distances (the time to diffuse scales with distance squared), which explains why large animals require circulatory systems.

#### Diffusing Capacity

Clinical and physiological analysis often combines $D$, $A$ and $T$ into a single measured quantity, the **diffusing capacity of the lung** ($D_L$):

$$D_L = \frac{\dot{V}_{gas}}{P_A - P_c}$$

where $P_A$ is alveolar partial pressure and $P_c$ is mean capillary partial pressure. Carbon monoxide is used for testing ($D_{LCO}$) because it binds hemoglobin so tightly that capillary $P_{CO}$ stays near zero, making uptake limited by diffusion.

#### Diffusion-Limited vs Perfusion-Limited Exchange

| Gas | Behavior | Explanation |
| --- | --- | --- |
| Nitrous oxide ($N_2O$) | Perfusion-limited | Does not bind blood; equilibrates with alveolar gas almost immediately; uptake depends on blood flow |
| Oxygen (healthy lung, rest) | Perfusion-limited | Equilibrates within roughly one-third of the capillary transit time; uptake depends on blood flow |
| Oxygen (fibrosis, exercise at altitude) | Can become diffusion-limited | Thicker membrane or shorter transit time prevents full equilibration |
| Carbon monoxide | Diffusion-limited | Binds hemoglobin so avidly that blood partial pressure barely rises along the capillary |

A red blood cell spends about 0.75 s in a pulmonary capillary at rest, and oxygen normally equilibrates in about 0.25 s, leaving a reserve. During heavy exercise transit time can fall to roughly 0.25 s (approximate), which remains sufficient in healthy lungs at sea level.

### The Oxygen Cascade

Oxygen partial pressure falls stepwise from the atmosphere to the mitochondrion, each step reflecting a physical or physiological process.

| Compartment | Approximate $P_{O_2}$ (mmHg) | Reason for change |
| --- | --- | --- |
| Dry inspired air | 159 | Atmospheric composition |
| Humidified tracheal air | 149–150 | Dilution by water vapor |
| Alveolar gas | ~100 | Continuous $O_2$ uptake and $CO_2$ addition |
| Systemic arterial blood | ~95–100 | Small alveolar–arterial difference from slight $\dot{V}/\dot{Q}$ mismatch and anatomical shunts |
| Mixed venous blood | ~40 | After tissue extraction |
| Cytosol and mitochondria | Low and variable | Consumption; exact values depend on tissue and method |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 380" width="600" height="380" role="img" aria-labelledby="t3">

<title id="t3">Oxygen Partial Pressure Cascade (svg_diagram)</title>

<rect x="0" y="0" width="600" height="380" fill="`#ffffff`" />

<text x="300" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Oxygen Partial Pressure Cascade (svg_diagram)</text>

<line x1="38" y1="50" x2="38" y2="300" stroke="#333" stroke-width="1.5" />

<line x1="38" y1="300" x2="560" y2="300" stroke="#333" stroke-width="1.5" />

<text x="32" y="304" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333">0</text>

<text x="32" y="234" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333">50</text>

<text x="32" y="164" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333">100</text>

<text x="32" y="94" text-anchor="end" font-family="sans-serif" font-size="11" fill="#333">150</text>

<text x="14" y="180" font-family="sans-serif" font-size="11" fill="#333" transform="rotate(-90 14 180)" text-anchor="middle">PO2 (mmHg)</text>

<rect x="55" y="78" width="80" height="222" fill="`#bbdefb`" stroke="`#1565c0`" />

<text x="95" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">159</text>

<text x="95" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Dry</text>

<text x="95" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">inspired air</text>

<rect x="155" y="92" width="80" height="208" fill="`#b3e5fc`" stroke="`#0277bd`" />

<text x="195" y="86" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">149</text>

<text x="195" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Humidified</text>

<text x="195" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">tracheal air</text>

<rect x="255" y="160" width="80" height="140" fill="`#c8e6c9`" stroke="`#2e7d32`" />

<text x="295" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">~100</text>

<text x="295" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Alveolar</text>

<text x="295" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">gas</text>

<rect x="355" y="167" width="80" height="133" fill="`#ffcdd2`" stroke="`#c62828`" />

<text x="395" y="161" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">~95</text>

<text x="395" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Arterial</text>

<text x="395" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">blood</text>

<rect x="455" y="244" width="80" height="56" fill="`#d1c4e9`" stroke="`#4527a0`" />

<text x="495" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">~40</text>

<text x="495" y="320" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">Mixed venous</text>

<text x="495" y="334" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">blood</text>

<text x="300" y="362" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Approximate sea-level values for a resting adult; actual values vary.</text>

</svg>

```mermaid
flowchart LR
    A["Atmosphere PO2 about 159 mmHg"] --> B["Conducting airways: humidification"]
    B --> C["Alveolar gas PO2 about 100 mmHg"]
    C --> D["Diffusion across alveolar-capillary membrane"]
    D --> E["Plasma then red blood cell: binding to hemoglobin"]
    E --> F["Convective transport in arterial blood"]
    F --> G["Capillary beds: unloading driven by lower tissue PO2"]
    G --> H["Interstitium and cell cytosol"]
    H --> I["Mitochondria: cytochrome c oxidase uses O2"]
```

### Ventilation

#### Tidal Ventilation and Dead Space

In mammals, air moves in and out of a closed-ended lung (**tidal ventilation**), so each breath mixes with gas that remains in the lungs. Not all inhaled gas reaches exchange surfaces: the volume occupying conducting airways (the **anatomical dead space**, $V_D$, about 150 mL in adults, roughly 2 mL/kg) does not participate in exchange.

- **Tidal volume** ($V_T$): volume per breath.
- **Minute ventilation:** $\dot{V}_E = V_T \times f$, where $f$ is respiratory frequency.
- **Alveolar ventilation:** $\dot{V}_A = (V_T - V_D) \times f$.

**Example**

| Pattern | $V_T$ (mL) | $f$ (breaths/min) | $\dot{V}_E$ (mL/min) | $\dot{V}_A$ (mL/min) |
| --- | --- | --- | --- | --- |
| Normal | 500 | 12 | 6000 | $(500-150) \times 12 = 4200$ |
| Rapid, shallow | 250 | 24 | 6000 | $(250-150) \times 24 = 2400$ |

Both patterns move the same total air, but shallow breathing delivers far less fresh gas to the alveoli, because a larger share of each breath is wasted in dead space.

#### Alveolar Gas Equations

Alveolar $P_{CO_2}$ is set by the balance between $CO_2$ production and alveolar ventilation:

$$P_{ACO_2} \propto \frac{\dot{V}_{CO_2}}{\dot{V}_A}$$

where $\dot{V}_{CO_2}$ is the rate of $CO_2$ production. Doubling alveolar ventilation roughly halves $P_{CO_2}$ at constant metabolism. Because $CO_2$ equilibrates so readily, arterial $P_{CO_2}$ is a reliable indicator of alveolar ventilation adequacy.

Alveolar $P_{O_2}$ is estimated with the **alveolar gas equation**:

$$P_{AO_2} = F_{IO_2}(P_B - P_{H_2O}) - \frac{P_{aCO_2}}{R}$$

where $R$ is the respiratory exchange ratio ($\dot{V}_{CO_2}/\dot{V}_{O_2}$, typically about 0.8 on a mixed diet).

**Example**

With $F_{IO_2} = 0.21$, $P_B = 760$ mmHg, $P_{H_2O} = 47$ mmHg, $P_{aCO_2} = 40$ mmHg and $R = 0.8$:

$$P_{AO_2} = 0.21 \times 713 - \frac{40}{0.8} = 149.7 - 50 = 99.7 \approx 100\ \text{mmHg}$$

If hypoventilation raises $P_{aCO_2}$ to 80 mmHg:

$$P_{AO_2} = 149.7 - \frac{80}{0.8} = 49.7 \approx 50\ \text{mmHg}$$

Hypoventilation therefore causes hypoxemia and hypercapnia together.

#### Alveolar–Arterial Gradient

The difference $P_{AO_2} - P_{aO_2}$ (the **A–a gradient**) is normally small (about 5 to 15 mmHg in young adults at room air, rising with age). An increased A–a gradient signals a problem within the lung (ventilation–perfusion mismatch, shunt or diffusion limitation), whereas pure hypoventilation produces hypoxemia with a normal gradient.

### Perfusion and Ventilation–Perfusion Matching

Efficient gas exchange requires that fresh gas and blood arrive at the same alveolar-capillary units in proportion. The **ventilation–perfusion ratio** is:

$$\frac{\dot{V}}{\dot{Q}} = \frac{\text{alveolar ventilation}}{\text{pulmonary blood flow}}$$

For the whole human lung it is about $4\ \text{L/min} \div 5\ \text{L/min} \approx 0.8$.

| $\dot{V}/\dot{Q}$ | Condition | Effect |
| --- | --- | --- |
| 0 | Shunt (perfusion without ventilation) | Blood leaves unchanged; hypoxemia poorly corrected by supplemental $O_2$ |
| Low | Underventilated units | Hypoxemia, mild hypercapnia |
| ~0.8 | Matched | Efficient exchange |
| High | Overventilated or underperfused units | Wasted ventilation |
| Infinity | Dead space (ventilation without perfusion) | No exchange, for example in a pulmonary embolus |

Regional differences exist because of gravity: in an upright person, both ventilation and perfusion are greater at the lung base than the apex, but perfusion varies more steeply, so $\dot{V}/\dot{Q}$ is higher at the apex (about 3) and lower at the base (about 0.6), approximate values.

#### Matching Mechanisms

- **Hypoxic pulmonary vasoconstriction:** low alveolar $P_{O_2}$ constricts nearby pulmonary arterioles, diverting blood toward better-ventilated regions. (This is the opposite of most systemic vessels, which dilate in hypoxia.)
- **Local bronchiolar responses:** low airway $P_{CO_2}$ tends to constrict bronchioles, reducing ventilation to underperfused regions.

#### Shunt

The fraction of cardiac output that bypasses ventilated alveoli is estimated with the **shunt equation**:

$$\frac{\dot{Q}_s}{\dot{Q}_t} = \frac{C_{c'O_2} - C_{aO_2}}{C_{c'O_2} - C_{\bar{v}O_2}}$$

where $C_{c'O_2}$ is end-capillary $O_2$ content, $C_{aO_2}$ is arterial content and $C_{\bar{v}O_2}$ is mixed venous content.

#### Causes of Low Arterial Oxygen

| Cause | A–a gradient | Corrected by supplemental $O_2$? |
| --- | --- | --- |
| Low inspired $P_{O_2}$ (altitude) | Normal | Yes |
| Hypoventilation | Normal | Yes |
| Diffusion limitation | Increased | Yes |
| $\dot{V}/\dot{Q}$ mismatch | Increased | Yes (mostly) |
| Right-to-left shunt | Increased | Poorly |

### Oxygen Transport

#### Hemoglobin Structure and Cooperativity

Adult hemoglobin (HbA) is a tetramer of two α and two β globin chains, each holding a heme group with a central iron (Fe²⁺) that reversibly binds one $O_2$ molecule. Binding is **cooperative**: oxygenation of one subunit shifts the tetramer from the low-affinity tense (T) state toward the high-affinity relaxed (R) state, increasing the affinity of remaining sites. This produces the sigmoidal **oxygen–hemoglobin dissociation curve**.

It is commonly modeled with the Hill equation:

$$S_{O_2} = \frac{P_{O_2}^{\,n}}{P_{50}^{\,n} + P_{O_2}^{\,n}}$$

where $S_{O_2}$ is fractional saturation, $P_{50}$ is the $P_{O_2}$ at half-saturation (about 26–27 mmHg for adult human blood at pH 7.4, 37 °C) and $n$ is the Hill coefficient (about 2.7 for human hemoglobin; the Hill equation is an empirical approximation).

**Example: Saturation at selected partial pressures** ($P_{50} = 26.8$ mmHg, $n = 2.7$)

| $P_{O_2}$ (mmHg) | Saturation (approx.) | Physiological meaning |
| --- | --- | --- |
| 20 | 31% | Strongly working muscle capillaries |
| 26.8 | 50% | $P_{50}$ by definition |
| 40 | 75% | Mixed venous blood at rest |
| 60 | 90% | Start of the curve's flat portion |
| 100 | 97% | Normal arterial blood |

The flat upper portion provides a safety margin: arterial saturation stays high despite moderate falls in alveolar $P_{O_2}$ (as at moderate altitude). The steep lower portion lets tissues unload large amounts of $O_2$ with small falls in $P_{O_2}$.

```python
import math

def hill_saturation(po2, p50=26.8, n=2.7):
    """Fractional hemoglobin O2 saturation from the Hill equation."""
    return po2**n / (p50**n + po2**n)

def alveolar_po2(fio2=0.21, pb=760.0, ph2o=47.0, paco2=40.0, r=0.8):
    """Alveolar PO2 from the alveolar gas equation (mmHg)."""
    return fio2 * (pb - ph2o) - paco2 / r

def o2_content(hb_g_dl, sat, po2):
    """Blood O2 content in mL O2 per dL (1.34 mL O2 per g Hb)."""
    return 1.34 * hb_g_dl * sat + 0.003 * po2

for p in (20, 26.8, 40, 60, 100):
    print(p, round(hill_saturation(p) * 100, 1))

print(round(alveolar_po2(), 1))
print(round(o2_content(15, hill_saturation(100), 100), 1))
```

Expected results are consistent with the table above: saturations of about 31, 50, 75, 90 and 97%, alveolar $P_{O_2}$ of about 99.7 mmHg and arterial content of about 19.8 mL $O_2$/dL (exact printed digits depend on rounding and the parameters used).

#### Oxygen Content

Total blood oxygen content combines hemoglobin-bound and dissolved fractions:

$$C_{O_2} = 1.34 \times [Hb] \times S_{O_2} + 0.003 \times P_{O_2}$$

where $C_{O_2}$ is in mL $O_2$/dL, $[Hb]$ in g/dL and the constant 1.34 is mL $O_2$ bound per g fully saturated hemoglobin (theoretical maximum; measured values are slightly lower, about 1.31 to 1.39 depending on the method).

**Example**

For $[Hb] = 15$ g/dL:

- Arterial ($S_{O_2} = 0.97$, $P_{O_2} = 100$ mmHg): $C_{aO_2} = 1.34 \times 15 \times 0.97 + 0.3 \approx 19.8$ mL/dL
- Mixed venous ($S_{O_2} = 0.75$, $P_{O_2} = 40$ mmHg): $C_{\bar{v}O_2} = 1.34 \times 15 \times 0.75 + 0.12 \approx 15.2$ mL/dL

The arteriovenous difference is about 4.6 mL/dL, so roughly 23% of delivered oxygen is extracted at rest. With cardiac output $\dot{Q} = 5$ L/min (50 dL/min), the **Fick principle** gives oxygen consumption:

$$\dot{V}_{O_2} = \dot{Q} \times (C_{aO_2} - C_{\bar{v}O_2}) \approx 50 \times 4.6 \approx 230\ \text{mL/min}$$

This is close to the resting value of about 250 mL/min.

#### Factors Shifting the Dissociation Curve

| Shift | Cause | Effect on $P_{50}$ | Physiological significance |
| --- | --- | --- | --- |
| Right (lower affinity) | Higher $P_{CO_2}$, lower pH (**Bohr effect**), higher temperature, higher 2,3-bisphosphoglycerate (2,3-BPG) | Increases | Promotes unloading in active, acidic, warm tissues |
| Left (higher affinity) | Lower $P_{CO_2}$, higher pH, lower temperature, lower 2,3-BPG, fetal hemoglobin, carbon monoxide, methemoglobin | Decreases | Favors loading (lungs, fetus) |

**Example: Bohr effect**

If acidic, warm exercising muscle raises $P_{50}$ from 26.8 to about 37 mmHg, saturation at $P_{O_2} = 40$ mmHg falls from about 75% to about 55%, releasing substantially more oxygen at the same partial pressure. (The 37 mmHg value is illustrative.)

2,3-BPG is a glycolytic intermediate produced in red cells; it binds deoxyhemoglobin and stabilizes the T state. Chronic hypoxia (altitude, anemia, lung disease) raises 2,3-BPG, shifting the curve right.

#### Other Oxygen-Binding Proteins

| Pigment | Features |
| --- | --- |
| Myoglobin | Monomer in muscle; hyperbolic curve with very low $P_{50}$ (about 2–3 mmHg), stores oxygen and facilitates intracellular diffusion; abundant in diving mammals |
| Fetal hemoglobin (HbF, $\alpha_2\gamma_2$) | Binds 2,3-BPG less strongly, giving higher affinity (lower $P_{50}$) so oxygen transfers from maternal to fetal blood across the placenta |
| Hemocyanin | Copper-based pigment in many molluscs and arthropods, dissolved in hemolymph (blue when oxygenated) |
| Hemerythrin | Iron-based, non-heme pigment in some marine invertebrates |
| Chlorocruorin | Heme-containing extracellular pigment in some polychaete annelids |

#### Carbon Monoxide and Dyshemoglobins

Carbon monoxide binds hemoglobin with an affinity roughly 200 to 250 times that of oxygen (approximate), forming carboxyhemoglobin. This reduces oxygen-carrying capacity and left-shifts the curve for the remaining sites, impairing unloading. Standard pulse oximetry can overestimate true oxygen saturation in carbon monoxide poisoning because it cannot distinguish carboxyhemoglobin from oxyhemoglobin. Methemoglobin (iron in the Fe³⁺ state) cannot bind oxygen.

### Carbon Dioxide Transport

Carbon dioxide leaves tissue cells and is carried in blood in three forms (approximate proportions in venous blood):

| Form | Share | Mechanism |
| --- | --- | --- |
| Bicarbonate ($HCO_3^-$) | ~70% | Formed in red cells by carbonic anhydrase, then exported |
| Carbamino compounds | ~20–23% | $CO_2$ reversibly bound to amino groups of hemoglobin and other proteins |
| Dissolved $CO_2$ | ~7–10% | Henry's law |

The key reaction is:

$$CO_2 + H_2O \rightleftharpoons H_2CO_3 \rightleftharpoons H^+ + HCO_3^-$$

Within red blood cells, carbonic anhydrase accelerates the first step. $H^+$ is buffered by hemoglobin (deoxyhemoglobin is a better buffer than oxyhemoglobin), while $HCO_3^-$ exits via the band 3 anion exchanger in exchange for $Cl^-$ (the **chloride shift**). In the lungs the reactions reverse and $CO_2$ diffuses into alveoli.

The **Haldane effect** is the increase in blood $CO_2$ carrying capacity when hemoglobin is deoxygenated (deoxyhemoglobin binds more $H^+$ and forms carbamino compounds more readily). It complements the Bohr effect, linking oxygen and carbon dioxide transport so that loading of one assists unloading of the other.

The relationship between $CO_2$, bicarbonate and pH is described by the Henderson–Hasselbalch equation:

$$pH = 6.1 + \log\frac{[HCO_3^-]}{0.03 \times P_{CO_2}}$$

**Example**

With $[HCO_3^-] = 24$ mmol/L and $P_{CO_2} = 40$ mmHg:

$$pH = 6.1 + \log\frac{24}{0.03 \times 40} = 6.1 + \log 20 = 6.1 + 1.30 = 7.40$$

Hypoventilation raising $P_{CO_2}$ lowers pH (respiratory acidosis), and hyperventilation lowering $P_{CO_2}$ raises pH (respiratory alkalosis).

```mermaid
flowchart TD
    A["Tissue cell produces CO2"] --> B["CO2 diffuses into capillary blood"]
    B --> C["Dissolved CO2 in plasma about 7 to 10 percent"]
    B --> D["Enters red blood cell"]
    D --> E["Carbonic anhydrase: CO2 + H2O to H2CO3"]
    E --> F["H2CO3 dissociates to H+ and HCO3-"]
    F --> G["HCO3- exported via band 3 in exchange for Cl-"]
    F --> H["H+ buffered by deoxyhemoglobin"]
    D --> I["Carbamino-hemoglobin about 20 percent"]
    G --> J["Venous blood carries CO2 to lungs"]
    H --> J
    I --> J
    C --> J
    J --> K["In lungs reactions reverse: CO2 diffuses to alveoli and is exhaled"]
```

### Tissue Gas Exchange

At systemic capillaries, tissue $P_{O_2}$ is lower than capillary $P_{O_2}$ and tissue $P_{CO_2}$ is higher, so the gradients are reversed relative to the lung. Oxygen unloading is enhanced by local conditions (lower pH, higher $P_{CO_2}$, higher temperature) and by capillary density: dense capillary networks shorten diffusion distance. The **Krogh cylinder** model treats each capillary as supplying a cylinder of tissue, with the maximum supportable radius set by tissue $O_2$ consumption and the capillary–cell partial-pressure difference.

Tissues regulate flow to match demand (active hyperemia, metabolic vasodilation), changing capillary recruitment and transit time. Extraction varies widely: the myocardium extracts around 70 to 80% of delivered oxygen even at rest, so increased demand must be met by increased flow, while the kidney extracts a low fraction.

### Design Constraints Across Organisms

The same physical principles produce very different anatomies depending on the medium and body size.

#### Air vs Water

| Property | Air | Water (fresh, ~15 °C) |
| --- | --- | --- |
| $O_2$ content | ~209 mL/L | ~7 mL/L or less, decreasing with temperature and salinity |
| Diffusion coefficient for $O_2$ | Reference | About 10⁴ times lower (approximate) |
| Density and viscosity | Low | Roughly 800 times denser and 50 times more viscous (approximate) |

Aquatic breathers therefore need a lot of ventilation per unit of oxygen extracted, often with specialized pumping and very efficient exchangers.

#### Comparative Exchange Surfaces

| System | Organisms | Principle |
| --- | --- | --- |
| Body surface (cutaneous) | Small or flat animals, sponges, cnidarians, flatworms, many annelids, amphibians (partly) | Short diffusion distances; limited by size and need to stay moist |
| Gills | Fish, many aquatic invertebrates | Folded filaments and lamellae maximize $A$; unidirectional water flow |
| Tracheal system | Insects and some other arthropods | Air-filled tubes deliver gas almost directly to cells; diffusion plus active ventilation; fluid-filled tracheole tips; spiracles regulate water loss |
| Book lungs | Many spiders and scorpions | Stacked internal plates exposed to air within a chamber |
| Tidal lungs | Amphibians, reptiles, mammals | Saccular or alveolar surface; bidirectional airflow |
| Flow-through lungs with air sacs | Birds | Unidirectional airflow through parabronchi, cross-current blood arrangement |
| Stomata and intercellular air spaces | Land plants | Diffusion of $CO_2$ into and $O_2$ and water vapor out of leaves; controlled by guard cells |

#### Countercurrent Exchange in Fish Gills

Water flows over gill lamellae in the direction opposite to blood flow within the lamellae. Blood leaving the gill therefore meets the freshest water, while blood entering meets the most depleted water, maintaining a favorable $\Delta P$ along the entire lamella. Countercurrent exchange can extract a very large fraction (often 80% or more, estimates vary by species and conditions) of the dissolved $O_2$, whereas a concurrent arrangement would be limited to about 50% as the two streams approach equilibrium.

#### Bird Lungs

Birds ventilate rigid, parabronchial lungs with a system of air sacs acting as bellows. Air moves in a one-way direction through the exchange tissue during both inhalation and exhalation, and blood flows across the air capillaries at roughly right angles (**cross-current**). This arrangement supports high oxygen extraction and contributes to birds' tolerance of high altitude (for example, bar-headed geese crossing the Himalayas, aided also by hemoglobin and cardiovascular adaptations).

#### Scaling and Size Limits

Surface area scales with the square of linear dimensions while metabolic demand scales roughly with volume (or mass to a power near 0.75 across many animals). Large animals therefore require invaginated, folded exchange surfaces and circulatory transport. Diffusion alone supports only small or thin bodies, or those with low metabolic rates. Insect body size has been proposed to be limited in part by tracheal diffusion constraints, and variation in atmospheric oxygen has been hypothesized to influence maximum size in some groups. [Inference] The strength of this effect remains debated.

### Control of Ventilation and Gas Homeostasis

Ventilation is adjusted by feedback to hold arterial $P_{CO_2}$ and $P_{O_2}$ near set points:

- **Central chemoreceptors** in the medulla respond to changes in brain interstitial and cerebrospinal fluid pH driven by $P_{CO_2}$ and are the major drive under normal conditions.
- **Peripheral chemoreceptors** (carotid and aortic bodies) respond mainly to low $P_{O_2}$, and also to high $P_{CO_2}$ and low pH.
- A rise in $P_{aCO_2}$ of a few mmHg can double ventilation, whereas arterial $P_{O_2}$ must fall substantially (to about 60 mmHg or below) before it strongly stimulates breathing.

Adaptations to altitude include increased ventilation, increased erythropoiesis (raised hemoglobin concentration), altered 2,3-BPG and changes in vascular regulation. Their time course and magnitude differ between acclimatization (short-term, within an individual) and genetic adaptation (such as in Tibetan and Andean highland populations, which show different strategies).

### Quantitative Summary of Key Relationships

| Concept | Equation |
| --- | --- |
| Dalton's law | $P_{gas} = F_{gas} \times P_{total}$ |
| Henry's law | $C = \alpha P$ |
| Fick's law | $\dot{V}_{gas} = D A \Delta P / T$ |
| Minute ventilation | $\dot{V}_E = V_T f$ |
| Alveolar ventilation | $\dot{V}_A = (V_T - V_D) f$ |
| Alveolar gas equation | $P_{AO_2} = F_{IO_2}(P_B - P_{H_2O}) - P_{aCO_2}/R$ |
| Oxygen content | $C_{O_2} = 1.34 [Hb] S_{O_2} + 0.003 P_{O_2}$ |
| Fick principle | $\dot{V}_{O_2} = \dot{Q}(C_{aO_2} - C_{\bar{v}O_2})$ |
| Hill equation | $S = P^n/(P_{50}^n + P^n)$ |
| Henderson–Hasselbalch | $pH = 6.1 + \log([HCO_3^-]/(0.03 P_{CO_2}))$ |

### Common Misconceptions

- **"Gas moves because of concentration alone."** The driving force across a membrane or between phases is the difference in partial pressure (more precisely, chemical potential or fugacity), and the same concentration in two phases can mean different partial pressures.
- **"Breathing faster always improves oxygenation."** Rapid shallow breaths mostly ventilate dead space, so alveolar ventilation may fall.
- **"Most oxygen is carried dissolved in plasma."** About 98 to 99% of oxygen in normal arterial blood is bound to hemoglobin.
- **"$CO_2$ is carried only as dissolved gas."** Most is transported as bicarbonate.
- **"Supplemental oxygen fixes any hypoxemia."** Large right-to-left shunts respond poorly because blood passing unventilated alveoli cannot pick up extra oxygen, and fully saturated blood from ventilated regions cannot carry much additional oxygen.

**Key Points**

- Gas exchange is passive diffusion down partial pressure gradients, governed by Fick's law, with solubility and molecular weight determining relative rates.
- Maintaining gradients requires continuous convection: ventilation on the external side and perfusion on the internal side.
- Efficient exchange depends on matching ventilation to perfusion ($\dot{V}/\dot{Q}$ near 0.8 in humans), and failures (shunt, dead space, mismatch, diffusion impairment, hypoventilation) can be distinguished by the A–a gradient and the response to supplemental oxygen.
- Hemoglobin's cooperative, allosterically regulated binding greatly increases oxygen capacity and allows loading in lungs and unloading in tissues; Bohr and Haldane effects couple $O_2$ and $CO_2$ transport.
- Anatomical diversity (gills, tracheae, bird lungs, mammalian alveoli) reflects different solutions to the same physical constraints, shaped by medium, size and metabolic rate.

**Conclusion**

Gas exchange principles unify physical chemistry (partial pressures, solubility, diffusion), fluid mechanics (ventilation and perfusion), protein biochemistry (cooperative binding by hemoglobin) and comparative anatomy. Understanding how each step creates or limits the oxygen and carbon dioxide gradients explains normal respiratory physiology, the causes and signs of respiratory failure, and the diversity of respiratory structures across animals. Numerical values presented here are typical teaching values and vary among individuals, species and conditions.

**Related Topics**

- Mammalian lung anatomy and mechanics of breathing
- Control of breathing and chemoreceptor reflexes
- Hemoglobin structure, allostery and hemoglobinopathies
- Acid–base balance and buffering
- High-altitude and diving physiology
- Comparative respiratory systems (fish gills, avian lungs, insect tracheae)
- Respiratory pathophysiology (obstructive, restrictive and vascular lung disease)
- Cellular respiration and oxygen sensing (HIF pathway)
- Pulmonary function testing and arterial blood gas interpretation
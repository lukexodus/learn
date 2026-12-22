## Carbon Dioxide Transport

### Overview

Cellular respiration continuously produces carbon dioxide ($CO_2$). For a resting adult, $CO_2$ output is about 200 mL/min at a respiratory quotient near 0.8. Blood carries this $CO_2$ from tissues to the lungs in three chemical forms:

1. **Physically dissolved $CO_2$**
2. **Carbamino compounds**, formed by $CO_2$ reacting reversibly with amino groups of proteins (mainly hemoglobin)
3. **Bicarbonate ($HCO_3^-$)**, formed by hydration of $CO_2$ and the dominant form by far

Because $CO_2$ is far more soluble than $O_2$, the partial-pressure gradients driving its exchange are small (about 6 mmHg between mixed venous and arterial blood), yet the blood content change is large. Transport is tightly coupled to acid-base balance. Handling $CO_2$ also depends on the oxygenation state of hemoglobin, through the Haldane effect.

**Terms used below**

- **Carbonic anhydrase (CA):** a zinc metalloenzyme that catalyzes the reversible hydration of $CO_2$. It speeds the reaction by several orders of magnitude over the uncatalyzed rate.
- **Hemoglobin T and R states:** hemoglobin (Hb) alternates between a low-$O_2$-affinity tense (T, deoxy) conformation and a high-affinity relaxed (R, oxy) conformation.
- **Bohr effect:** lower pH or higher $P_{CO_2}$ decreases the $O_2$ affinity of hemoglobin.
- **Haldane effect:** deoxygenated hemoglobin binds more $CO_2$ (as carbamate) and more $H^+$ than oxygenated hemoglobin does.
- **Band 3 (AE1, SLC4A1):** the red-cell membrane anion exchanger that swaps $HCO_3^-$ for $Cl^-$.

### Typical Resting Values

| Parameter | Arterial blood | Mixed venous blood |
| --- | --- | --- |
| $P_{CO_2}$ (mmHg) | 40 | 46 |
| pH | 7.40 | about 7.37 |
| Plasma $[HCO_3^-]$ (mmol/L) | about 24 | about 26 |
| Dissolved $CO_2$ in plasma (mmol/L) | about 1.2 | about 1.4 |
| Whole-blood total $CO_2$ content | about 48 mL/dL (about 21.6 mmol/L) | about 52 mL/dL (about 23.4 mmol/L) |
| $Hb$ $O_2$ saturation | about 97% | about 75% |

Values vary by source, individual, and measurement conditions. Whole-blood content is lower than plasma total $CO_2$ because red cells contain less bicarbonate than plasma. The arteriovenous difference of about 4 mL/dL is what the lungs must remove.

### Forms of CO₂ in Blood

| Form | Share of arterial total content (approx.) | Share of arteriovenous difference (approx.) | Mechanism |
| --- | --- | --- | --- |
| Dissolved $CO_2$ | 5-6% | 5-10% | Henry's law solubility |
| Carbamino compounds | 4-5% | 20-30% | Reversible bond to amino groups |
| Bicarbonate | about 90% | 60-70% | Hydration by CA, then export from red cell |

Published percentages differ among references, so these are ranges. The key point is that bicarbonate dominates the total content, and carbamino compounds contribute disproportionately to the **exchanged** fraction because their formation depends on the oxygenation state of hemoglobin.

#### Dissolved CO₂

Dissolved $CO_2$ follows Henry's law:

$$[CO_2]_{dissolved} = \alpha \cdot P_{CO_2}$$

with $\alpha \approx 0.03$ mmol/L per mmHg in plasma at 37 °C. At $P_{CO_2} = 40$ mmHg this gives about 1.2 mmol/L, or about 2.7 mL/dL (using 22.26 mL per mmol).

$CO_2$ is roughly 20-25 times more soluble than $O_2$ in plasma. Diffusion rate in tissue scales with solubility divided by the square root of molecular weight (Graham's law), so the relative diffusivity of $CO_2$ is about 20 times that of $O_2$. For this reason $CO_2$ equilibrates across the alveolar-capillary barrier within a fraction of the capillary transit time, even with a small gradient.

Some studies implicate aquaporin-1 and Rh proteins in $CO_2$ movement across the red-cell membrane, but the physiological significance is debated [Unverified].

#### Carbamino Compounds

Unprotonated amino groups react reversibly with $CO_2$ to form carbamate:

$$R{-}NH_2 + CO_2 \rightleftharpoons R{-}NH{-}COO^- + H^+$$

- Most carbamate forms on the N-terminal amino groups of the $\alpha$ and $\beta$ globin chains of hemoglobin. Plasma proteins contribute only a small amount.
- Deoxyhemoglobin (T state) forms carbamate more readily than oxyhemoglobin. This is one component of the Haldane effect.
- The reaction releases $H^+$, so carbamate formation also contributes to buffering.
- The $\beta$-chain N-terminal region overlaps the binding region for 2,3-bisphosphoglycerate (2,3-BPG, a red-cell metabolite that stabilizes the T state), so the two ligands compete to some extent.

#### Bicarbonate

Bicarbonate formation proceeds through carbonic acid:

$$CO_2 + H_2O \rightleftharpoons H_2CO_3 \rightleftharpoons H^+ + HCO_3^-$$

The uncatalyzed hydration is slow compared with capillary transit time (about 0.75 s at rest). **Carbonic anhydrase II** inside red cells makes it effectively instantaneous. Plasma has little CA activity, but **CA IV** is anchored on the luminal surface of pulmonary capillary endothelium and helps dehydrate plasma bicarbonate in the lung. Acetazolamide, a CA inhibitor, impairs these steps.

**Sequence in tissue capillaries**

1. $CO_2$ diffuses from tissue into plasma and then into red cells.
2. CA II converts $CO_2$ and water to $H^+$ and $HCO_3^-$.
3. $H^+$ is buffered by deoxyhemoglobin, whose histidine residues (notably $\beta$ His146 and other imidazole groups) bind protons. Red-cell hemoglobin is the major non-bicarbonate buffer of blood.
4. $HCO_3^-$ exits the red cell down its concentration gradient through Band 3 in exchange for $Cl^-$. This is the **chloride shift** (Hamburger shift).
5. Osmotically active solutes accumulate inside the cell, so water enters and venous red cells are slightly larger. This is the **water shift**, and it contributes to venous hematocrit being slightly higher than arterial.

In the lungs every step reverses: $HCO_3^-$ re-enters red cells, combines with $H^+$ released from oxygenating hemoglobin, and CA II converts it to $CO_2$, which diffuses into alveolar gas.

(svg_diagram) The diagram below summarizes the red-cell reactions in tissue and lung capillaries.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="760" height="430" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">CO₂ Handling in the Red Blood Cell (svg_diagram)</text>

<rect x="20" y="40" width="350" height="375" rx="8" fill="#f7fafc" stroke="#999999" />
<text x="195" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Systemic tissue capillary: CO₂ loading</text>
<rect x="85" y="72" width="220" height="34" rx="6" fill="#fff4d6" stroke="#b58900" />
<text x="195" y="93" text-anchor="middle" font-size="11" fill="#222222">Tissue: CO₂ produced (PCO₂ ≈ 46 mmHg)</text>
<line x1="195" y1="106" x2="195" y2="158" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="205" y="136" font-size="10" fill="#333333">CO₂ diffuses in</text>
<ellipse cx="195" cy="255" rx="125" ry="95" fill="#fde8e8" stroke="#b03030" stroke-width="2" />
<g font-size="11" fill="#222222" text-anchor="middle">
<text x="195" y="205">CO₂ + H₂O ⇌ H⁺ + HCO₃⁻</text>
<text x="195" y="222">(carbonic anhydrase, CA II)</text>
<text x="195" y="243">H⁺ + HbO₂ → HHb + O₂</text>
<text x="195" y="262">CO₂ + Hb–NH₂ ⇌ Hb–NHCOO⁻ + H⁺</text>
<text x="195" y="285">HCO₃⁻ out / Cl⁻ in (Band 3)</text>
<text x="195" y="304">H⁺ buffered by deoxyhemoglobin</text>
<text x="195" y="323">O₂ released to tissue</text>
</g>
<line x1="195" y1="352" x2="195" y2="382" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="205" y="372" font-size="10" fill="#333333">HCO₃⁻ to plasma</text>
<text x="195" y="402" text-anchor="middle" font-size="11" fill="#222222">Plasma carries most CO₂ as HCO₃⁻</text>

<rect x="390" y="40" width="350" height="375" rx="8" fill="#f7fafc" stroke="#999999" />
<text x="565" y="62" text-anchor="middle" font-size="13" font-weight="bold" fill="#222222">Pulmonary capillary: CO₂ unloading</text>
<rect x="455" y="72" width="220" height="34" rx="6" fill="#e3f1fb" stroke="#1f77b4" />
<text x="565" y="93" text-anchor="middle" font-size="11" fill="#222222">Alveolar gas (PCO₂ ≈ 40 mmHg)</text>
<line x1="565" y1="158" x2="565" y2="106" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="575" y="136" font-size="10" fill="#333333">CO₂ diffuses out</text>
<ellipse cx="565" cy="255" rx="125" ry="95" fill="#fde8e8" stroke="#b03030" stroke-width="2" />
<g font-size="11" fill="#222222" text-anchor="middle">
<text x="565" y="205">H⁺ + HCO₃⁻ → CO₂ + H₂O</text>
<text x="565" y="222">(carbonic anhydrase, CA II)</text>
<text x="565" y="243">HHb + O₂ → HbO₂ + H⁺</text>
<text x="565" y="262">Hb–NHCOO⁻ + H⁺ → CO₂ + Hb–NH₂</text>
<text x="565" y="285">HCO₃⁻ in / Cl⁻ out (Band 3)</text>
<text x="565" y="304">H⁺ supplied by Hb oxygenation</text>
<text x="565" y="323">O₂ loaded from alveolus</text>
</g>
<line x1="565" y1="382" x2="565" y2="352" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="575" y="372" font-size="10" fill="#333333">HCO₃⁻ from plasma</text>
<text x="565" y="402" text-anchor="middle" font-size="11" fill="#222222">Reverse of the tissue reactions</text>
</svg>

```mermaid
flowchart TD
    A["Cellular respiration produces CO2"] --> B["CO2 diffuses into plasma and red cell"]
    B --> C["Dissolved CO2 (about 5-10% of exchange)"]
    B --> D["Carbamino-Hb (about 20-30% of exchange)"]
    B --> E["Carbonic anhydrase II: CO2 + H2O to H+ + HCO3-"]
    E --> F["H+ buffered by deoxyhemoglobin"]
    E --> G["HCO3- leaves via Band 3 in exchange for Cl-"]
    G --> H["Plasma HCO3- (about 60-70% of exchange)"]
    C --> I["Venous blood travels to lungs"]
    D --> I
    H --> I
    I --> J["Lungs: oxygenation of Hb releases H+ and carbamate CO2"]
    J --> K["HCO3- re-enters red cell and is dehydrated to CO2"]
    K --> L["CO2 diffuses into alveolar gas and is exhaled"]
```

### Henderson-Hasselbalch Relationship

The bicarbonate system links $CO_2$ transport to blood pH. Treating the hydration and ionization steps together, with $H_2CO_3$ being a tiny fraction of dissolved $CO_2$, gives:

$$pH = pK_a' + \log_{10}\frac{[HCO_3^-]}{\alpha \cdot P_{CO_2}}$$

with an apparent $pK_a'$ of about 6.1 and $\alpha = 0.03$ mmol/L per mmHg. For arterial blood:

$$pH = 6.1 + \log_{10}\frac{24}{0.03 \times 40} = 6.1 + \log_{10}(20) \approx 7.40$$

This is an **open buffer system**. The lungs control $P_{CO_2}$ and the kidneys control $[HCO_3^-]$, so the ratio (and thus pH) can be held despite continual $CO_2$ production.

**Isohydric transport:** adding about 4 mL/dL of $CO_2$ to venous blood lowers pH only by about 0.03 units (7.40 to about 7.37). Hemoglobin buffering is what keeps this change small.

### Buffering and the Haldane Effect

#### Haldane Effect

Deoxygenation changes hemoglobin's acid-base behavior. Deoxyhemoglobin (T state) is a weaker acid, so it binds more $H^+$ and forms more carbamate than oxyhemoglobin at the same $P_{CO_2}$. Consequences:

- **In tissues:** hemoglobin unloads $O_2$, takes up $H^+$ and carbamate $CO_2$, and so favors formation and storage of $HCO_3^-$ and carbamate. Blood can take up more $CO_2$ for a given $P_{CO_2}$ rise.
- **In the lungs:** hemoglobin binds $O_2$, releases $H^+$ and carbamate $CO_2$, and so favors regeneration of free $CO_2$ from $HCO_3^-$.

Classical analyses attribute roughly half of the $CO_2$ released in the lung to the Haldane effect, with the remainder due to the $P_{CO_2}$ change itself. The Haldane coefficient (moles of $H^+$ bound per mole of $O_2$ released) is approximately 0.7 at physiological pH, but the value varies with conditions.

#### Linkage with the Bohr Effect

The Bohr and Haldane effects are two views of one thermodynamic linkage: protons and $CO_2$ bind more strongly to T-state hemoglobin, and $O_2$ binds more strongly to R-state hemoglobin.

| Effect | What changes | Direction | Functional result |
| --- | --- | --- | --- |
| Bohr | $O_2$ affinity | Falls as $P_{CO_2}$ rises or pH falls | Easier $O_2$ unloading in active tissue |
| Haldane | $CO_2$ and $H^+$ binding capacity | Rises as hemoglobin loses $O_2$ | Easier $CO_2$ loading in tissue and release in lung |

#### Buffering Systems in Blood

- **Bicarbonate:** the main extracellular buffer, effective because the lungs regulate $CO_2$.
- **Hemoglobin and other proteins:** the main **non-bicarbonate** buffers, effective for $CO_2$ loading because they buffer $H^+$ without consuming $HCO_3^-$.
- **Phosphate:** a minor buffer in blood but important in urine and intracellular fluid.

### The CO₂ Dissociation Curve

The $CO_2$ dissociation curve plots total blood $CO_2$ content against $P_{CO_2}$. It differs from the $O_2$ curve in two ways:

- It is **nearly linear** over the physiological range rather than sigmoidal, because bicarbonate and dissolved $CO_2$ keep increasing and there is no saturable binding site limiting the response.
- It is **steeper** than the $O_2$ curve in the physiological range, so a small $P_{CO_2}$ change corresponds to a large content change.

Two curves exist, one for oxygenated and one for deoxygenated blood, separated by the Haldane effect. The physiological operating line runs between the arterial point (a) and the mixed venous point (v) and lies partly across both curves, because blood loses $O_2$ as it gains $CO_2$.

(svg_diagram) The plot below is a schematic of the two curves with the operating points.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 420" width="620" height="420" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="620" height="420" fill="#ffffff" />
<text x="310" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">CO₂ Dissociation Curves, Schematic (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="70" y1="40" x2="550" y2="40" />
<line x1="70" y1="115" x2="550" y2="115" />
<line x1="70" y1="190" x2="550" y2="190" />
<line x1="70" y1="265" x2="550" y2="265" />
</g>
<g stroke="#222222" stroke-width="1.5">
<line x1="70" y1="340" x2="550" y2="340" />
<line x1="70" y1="40" x2="70" y2="340" />
</g>
<g font-size="11" fill="#333333" text-anchor="end">
<text x="64" y="344">30</text>
<text x="64" y="269">40</text>
<text x="64" y="194">50</text>
<text x="64" y="119">60</text>
<text x="64" y="44">70</text>
</g>
<g font-size="11" fill="#333333" text-anchor="middle">
<text x="70" y="358">20</text>
<text x="150" y="358">30</text>
<text x="230" y="358">40</text>
<text x="310" y="358">50</text>
<text x="390" y="358">60</text>
<text x="470" y="358">70</text>
<text x="550" y="358">80</text>
</g>
<text x="310" y="380" text-anchor="middle" font-size="12" fill="#222222">PCO₂ (mmHg)</text>
<text x="18" y="190" text-anchor="middle" font-size="12" fill="#222222" transform="rotate(-90 18 190)">CO₂ content (mL/dL blood)</text>
<text x="310" y="402" text-anchor="middle" font-size="10" fill="#555555">Axes truncated; curves are schematic approximations, not measured data</text>
<polyline fill="none" stroke="#d62728" stroke-width="2.5" points="70,265 150,208.75 230,167.5 310,137.5 390,111.25 470,88.75 550,70" />
<polyline fill="none" stroke="#1f77b4" stroke-width="2.5" points="70,302.5 150,250 230,205 310,171.25 390,145 470,122.5 550,103.75" />
<line x1="230" y1="205" x2="278" y2="175" stroke="#333333" stroke-width="1.5" stroke-dasharray="4,3" />
<circle cx="230" cy="205" r="5" fill="#ff7f0e" stroke="#222222" />
<circle cx="278" cy="175" r="5" fill="#9467bd" stroke="#222222" />
<text x="238" y="220" font-size="11" fill="#222222">a</text>
<text x="288" y="172" font-size="11" fill="#222222">v</text>
<rect x="335" y="235" width="205" height="90" fill="#ffffff" stroke="#999999" />
<g font-size="11" fill="#222222">
<line x1="343" y1="252" x2="373" y2="252" stroke="#d62728" stroke-width="2.5" />
<text x="380" y="256">Deoxygenated blood</text>
<line x1="343" y1="270" x2="373" y2="270" stroke="#1f77b4" stroke-width="2.5" />
<text x="380" y="274">Oxygenated blood</text>
<circle cx="358" cy="288" r="5" fill="#ff7f0e" stroke="#222222" />
<text x="380" y="292">Arterial point (a)</text>
<circle cx="358" cy="306" r="5" fill="#9467bd" stroke="#222222" />
<text x="380" y="310">Mixed venous point (v)</text>
</g>
</svg>

### Quantitative Relationships

#### Fick Principle for CO₂ Elimination

$$\dot{V}_{CO_2} = \dot{Q} \times \left(C_{\bar{v}CO_2} - C_{aCO_2}\right)$$

where $\dot{Q}$ is cardiac output and $C$ denotes total blood $CO_2$ content. With $\dot{Q} = 5$ L/min and a difference of 4 mL/dL (40 mL/L), $\dot{V}_{CO_2} = 200$ mL/min.

#### Respiratory Quotient

$$R = \frac{\dot{V}_{CO_2}}{\dot{V}_{O_2}}$$

$R$ is about 1.0 for carbohydrate oxidation, about 0.7 for fat, and about 0.8 for a mixed diet. With $\dot{V}_{O_2} = 250$ mL/min and $\dot{V}_{CO_2} = 200$ mL/min, $R = 0.8$.

#### Alveolar Ventilation Equation

$$P_{ACO_2} = \frac{0.863 \times \dot{V}_{CO_2}}{\dot{V}_A}$$

Here $\dot{V}_{CO_2}$ is in mL/min (STPD), $\dot{V}_A$ is alveolar ventilation in L/min (BTPS), and 0.863 is a unit-conversion constant. This is a hyperbolic relationship: halving alveolar ventilation roughly doubles alveolar and arterial $P_{CO_2}$ at constant $CO_2$ production.

#### Worked Example: Dissolved vs. Total Content

Arterial plasma at $P_{CO_2} = 40$ mmHg and $[HCO_3^-] = 24$ mmol/L:

$$\text{Dissolved } CO_2 = 0.03 \times 40 = 1.2\ \text{mmol/L}$$



$$\text{Plasma total } CO_2 \approx 24 + 1.2 = 25.2\ \text{mmol/L (carbamate in plasma is small)}$$

Whole-blood total $CO_2$ is lower (about 21.6 mmol/L) because red cells contain less bicarbonate, so plasma values should not be used directly as whole-blood content.

**Example**

```python
import math

ALPHA = 0.03   # CO2 solubility, mmol/L per mmHg (approx., plasma at 37 C)
PKA = 6.1      # apparent pK of the CO2/HCO3- system in plasma

def blood_ph(hco3_mmol_l, pco2_mmhg):
    """Henderson-Hasselbalch pH from [HCO3-] and PCO2."""
    return PKA + math.log10(hco3_mmol_l / (ALPHA * pco2_mmhg))

scenarios = [
    ("Normal arterial blood",             24.0, 40.0),
    ("Acute hypoventilation",             28.0, 80.0),
    ("Acute hyperventilation",            21.0, 25.0),
    ("Metabolic acidosis, uncompensated", 12.0, 40.0),
    ("Metabolic acidosis, compensated",   12.0, 26.0),
]

print(f"{'Scenario':<38}{'HCO3-':>7}{'PCO2':>7}{'pH':>7}")
for name, hco3, pco2 in scenarios:
    print(f"{name:<38}{hco3:>7.1f}{pco2:>7.1f}{blood_ph(hco3, pco2):>7.2f}")
```

**Output**



```
Scenario                                HCO3-   PCO2     pH
Normal arterial blood                    24.0   40.0   7.40
Acute hypoventilation                    28.0   80.0   7.17
Acute hyperventilation                   21.0   25.0   7.55
Metabolic acidosis, uncompensated        12.0   40.0   7.10
Metabolic acidosis, compensated          12.0   26.0   7.29
```

The $[HCO_3^-]$ values in the acute respiratory rows use common clinical rules of thumb for acute buffering and are illustrative. The compensated metabolic acidosis row uses the Winter's formula estimate ($P_{CO_2} \approx 1.5 \times [HCO_3^-] + 8$). Real patient values vary.

**Example**

```python
def vco2_fick(cardiac_output_l_min, cvco2_ml_dl, caco2_ml_dl):
    """CO2 elimination (mL/min) from the Fick principle."""
    return cardiac_output_l_min * (cvco2_ml_dl - caco2_ml_dl) * 10

def alveolar_pco2(vco2_ml_min, va_l_min):
    """Alveolar ventilation equation (VA in L/min BTPS, VCO2 in mL/min STPD)."""
    return 0.863 * vco2_ml_min / va_l_min

vco2 = vco2_fick(5.0, 52.0, 48.0)
vo2 = 250.0
print(f"VCO2 = {vco2:.0f} mL/min; R = {vco2 / vo2:.2f}")
print(f"{'VA (L/min)':>10}{'PACO2 (mmHg)':>16}")
for va in (2.15, 4.30, 8.60):
    print(f"{va:>10.2f}{alveolar_pco2(vco2, va):>16.1f}")
```

**Output**



```
VCO2 = 200 mL/min; R = 0.80
VA (L/min)    PACO2 (mmHg)
      2.15            80.3
      4.30            40.1
      8.60            20.1
```

Halving ventilation from 4.30 to 2.15 L/min doubles $P_{ACO_2}$, and doubling it halves $P_{ACO_2}$, at constant $CO_2$ production.

### Gas Exchange Context: Tissue and Lung

| Feature | Systemic capillary (tissue) | Pulmonary capillary (lung) |
| --- | --- | --- |
| $CO_2$ movement | Tissue to blood | Blood to alveolus |
| $P_{CO_2}$ gradient | About 46 mmHg tissue vs. 40 mmHg arterial inflow (approx.) | About 46 mmHg venous inflow vs. 40 mmHg alveolar |
| Hb state | Deoxygenating (T favored) | Oxygenating (R favored) |
| CA II reaction direction | Hydration ($CO_2 \to HCO_3^-$) | Dehydration ($HCO_3^- \to CO_2$) |
| Band 3 direction | $HCO_3^-$ out, $Cl^-$ in | $HCO_3^-$ in, $Cl^-$ out |
| Carbamate | Formed | Released |
| Red-cell volume | Slightly larger (water shift) | Returns toward arterial size |

Gradients are approximate and vary with metabolic rate, blood flow, and ventilation-perfusion matching.

### Clinical and Laboratory Relevance

- **Hypercapnia and hypocapnia:** elevated $P_{aCO_2}$ (hypoventilation) lowers pH (respiratory acidosis). Low $P_{aCO_2}$ (hyperventilation) raises pH (respiratory alkalosis). Renal and buffering responses change $[HCO_3^-]$ over hours to days.
- **Arterial blood gas interpretation:** $P_{aCO_2}$ is the respiratory component and $[HCO_3^-]$ is the metabolic component of the Henderson-Hasselbalch relationship.
- **"Total $CO_2$" on a chemistry panel:** reports bicarbonate plus dissolved $CO_2$ and carbonic acid from venous blood, so it is essentially a bicarbonate estimate. Reference ranges vary by laboratory.
- **Capnography:** end-tidal $P_{CO_2}$ normally approximates $P_{aCO_2}$ within a few mmHg (typically 35-45 mmHg). A widened gradient reflects increased dead space or ventilation-perfusion mismatch.
- **Carbonic anhydrase inhibitors:** acetazolamide reduces CA activity, causing mild metabolic acidosis (renal bicarbonate loss) and a slight rise in tissue $P_{CO_2}$. It is used for altitude sickness and glaucoma, among other uses.
- **Ventilation-perfusion mismatch and shunt:** $CO_2$ elimination is more sensitive to total ventilation than to some $O_2$ exchange problems, because the nearly linear $CO_2$ curve lets hyperventilating well-ventilated lung units compensate, whereas the flat part of the $O_2$ curve does not allow extra saturation. This is a standard physiological argument, though its extent varies by disease.
- **Permissive hypercapnia:** during lung-protective mechanical ventilation, clinicians may accept elevated $P_{aCO_2}$ to limit ventilator-induced lung injury, with pH monitored.
- **Exercise:** $CO_2$ output rises sharply with metabolic rate. $P_{aCO_2}$ is largely maintained by increased ventilation until heavy exercise, when lactic acidosis drives further ventilatory stimulation.

### Comparative Physiology

| Group | Notable feature |
| --- | --- |
| Mammals | Bicarbonate-dominant transport using red-cell CA II and Band 3 exchange, as described above |
| Fish (water breathers) | $CO_2$ is highly soluble in water, so gill excretion is easy. Red cells have CA and an anion exchanger. Many teleosts lack plasma-accessible CA at the gill, so bicarbonate dehydration relies on red-cell entry |
| Birds | High-performance respiratory systems with bicarbonate-based transport; at altitude hyperventilation lowers $P_{CO_2}$, which can reduce cerebral blood flow |
| Insects | Tracheal systems deliver gas directly to tissue, so blood plays a minor role in $CO_2$ transport |

Details vary widely among species and should be verified for any specific organism.

### Common Pitfalls

- **Content vs. partial pressure:** $P_{CO_2}$ measures free dissolved $CO_2$ only. Total $CO_2$ content is dominated by bicarbonate.
- **Plasma vs. whole blood:** plasma total $CO_2$ is higher than whole-blood content. Use consistent units (mmol/L vs. mL/dL) when comparing.
- **Bicarbonate formation happens in the red cell:** plasma has little CA activity, so most hydration occurs after $CO_2$ enters the red cell.
- **Neglecting the Haldane effect:** assuming a single $CO_2$ dissociation curve underestimates $CO_2$ exchange. The oxygenated and deoxygenated curves differ.
- **Equating carbamate with bicarbonate:** carbamate is a minor fraction of total content but a much larger fraction of the arteriovenous change.
- **Ignoring the linkage between $CO_2$ and $O_2$ transport:** the Bohr and Haldane effects mean changes in one gas alter the handling of the other.
- **Confusing the $pK_a'$ with true carbonic acid dissociation:** 6.1 is an apparent constant that lumps hydration and ionization.

**Key Points**

- $CO_2$ travels in blood as dissolved gas (about 5-10% of exchange), carbamino compounds (about 20-30%), and bicarbonate (about 60-70%).
- Carbonic anhydrase II in red cells catalyzes $CO_2 + H_2O \rightleftharpoons H^+ + HCO_3^-$. Band 3 exports $HCO_3^-$ in exchange for $Cl^-$ (chloride shift).
- Deoxyhemoglobin buffers $H^+$ and forms more carbamate (Haldane effect), keeping venous pH only about 0.03 units lower than arterial pH.
- The $CO_2$ dissociation curve is nearly linear in the physiological range, with separate curves for oxygenated and deoxygenated blood.
- The Henderson-Hasselbalch relationship ties pH to $[HCO_3^-]$ and $P_{CO_2}$, and ventilation controls $P_{CO_2}$ through the alveolar ventilation equation.
- The Bohr and Haldane effects are reciprocal expressions of hemoglobin's coupling of $O_2$, $H^+$, and $CO_2$ binding.

**Conclusion**

Carbon dioxide transport combines physical solubility, reversible protein chemistry, and enzyme-catalyzed acid-base reactions into a system that moves roughly 200 mL of $CO_2$ per minute with only small changes in blood pH. The red cell is central: carbonic anhydrase, Band 3, and hemoglobin together convert $CO_2$ into bicarbonate in tissues and reverse the process in the lungs. Hemoglobin's oxygenation state tunes the system through the Haldane effect. Understanding these mechanisms is essential for interpreting blood gases, ventilation, and acid-base disorders.

**Related Topics**

- Oxygen dissociation curve and the Bohr effect
- Hemoglobin allostery and 2,3-BPG
- Acid-base physiology and arterial blood gas interpretation
- Renal handling of bicarbonate and metabolic compensation
- Control of breathing and chemoreceptors
- Ventilation-perfusion relationships and dead space
- Carbonic anhydrase isoforms and inhibitors
- Capnography and end-tidal $CO_2$ monitoring
- Band 3 (AE1) structure and red-cell membrane transport
- Comparative respiratory physiology of aquatic and terrestrial animals
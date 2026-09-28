## Gas Transport in Blood


### Overview

Gas transport in blood describes how oxygen and carbon dioxide are carried between the pulmonary gas exchange surface and peripheral tissues. Both gases are transported by a combination of physical dissolution in plasma and chemical carriage by hemoglobin, though the relative contribution of each mechanism differs substantially between the two gases due to their differing solubility and chemical reactivity in blood. This item refers to hemoglobin structure and the oxygen-hemoglobin dissociation curve introduced under Blood Composition and Hematopoiesis, and extends that foundation to quantitative transport and carbon dioxide carriage.

### Oxygen Transport — Two Forms

$$CaO_2 = (Hb \times 1.34 \times SaO_2) + (0.003 \times PaO_2)$$

where $CaO_2$ is total arterial oxygen content (mL O₂/dL blood), $Hb$ is hemoglobin concentration (g/dL), $1.34$ is the oxygen-carrying capacity of fully saturated hemoglobin (mL O₂/g Hb), $SaO_2$ is hemoglobin oxygen saturation (fraction), $PaO_2$ is the partial pressure of dissolved oxygen (mmHg), and $0.003$ is the solubility coefficient of oxygen in plasma (mL O₂/dL/mmHg).

**Key Points**

- The vast majority of blood oxygen content is carried bound to hemoglobin (the first term); dissolved oxygen (the second term) contributes only a small fraction under normal conditions, since oxygen has low solubility in aqueous plasma
- This equation demonstrates why hemoglobin concentration (anemia) has a much larger effect on total oxygen-carrying capacity than changes in $PaO_2$ alone, and why increasing inspired oxygen fraction has limited benefit once hemoglobin is already nearly fully saturated — additional gains come almost entirely from the small dissolved-oxygen term
- Hyperbaric oxygen therapy exploits this dissolved-oxygen term specifically: at very high ambient oxygen pressures, dissolved oxygen alone can become sufficient to meet tissue metabolic demand even in the absence of adequate functional hemoglobin

```mermaid
flowchart TD
    O2["Total Blood O2 Content"] --> Bound["Hemoglobin-bound O2<br/>(~98-99% of total)"]
    O2 --> Dissolved["Dissolved O2 in plasma<br/>(~1-2% of total)"]
    Bound --> Hb["Determined by: [Hb] × saturation"]
    Dissolved --> Henry["Determined by: PaO2 × solubility coefficient"]
```

### The Oxygen-Hemoglobin Dissociation Curve — Factors Shifting the Curve

Building on the sigmoidal binding curve and cooperative binding mechanism established previously, several physiological factors modulate hemoglobin's oxygen affinity, shifting the curve rightward (decreased affinity, favoring O₂ unloading) or leftward (increased affinity, favoring O₂ loading):

| Factor | Rightward Shift (↓ affinity) | Leftward Shift (↑ affinity) |
| --- | --- | --- |
| $PCO_2$ | Increased | Decreased |
| pH (Bohr effect) | Decreased (acidosis) | Increased (alkalosis) |
| Temperature | Increased | Decreased |
| 2,3-BPG | Increased | Decreased |

**Key Points**

- A rightward shift is physiologically advantageous in actively metabolizing tissue (high $CO_2$, low pH, high temperature — all products of active metabolism), promoting oxygen release precisely where and when it is most needed
- Fetal hemoglobin (HbF) has intrinsically higher oxygen affinity than adult hemoglobin (HbA), attributable to reduced 2,3-BPG binding affinity of the γ-globin chains that replace β-globin chains in HbF — this left-shifted curve facilitates oxygen transfer from maternal to fetal circulation across the placenta, where fetal blood must extract oxygen from maternal blood that has already released some oxygen to maternal tissues

### Carbon Monoxide and Hemoglobin Affinity

Carbon monoxide binds hemoglobin with a substantially higher affinity than oxygen (commonly cited as on the order of 200-fold greater, though [Inference — cited affinity ratios vary somewhat across sources depending on measurement conditions] this precise multiplier varies across sources). CO binding produces two compounding effects: it directly reduces the number of hemoglobin binding sites available for oxygen, and it additionally shifts the oxygen-hemoglobin curve leftward, impairing oxygen unloading at the tissues even from the hemoglobin molecules that remain unbound by CO — a combination that makes carbon monoxide poisoning dangerous even at carboxyhemoglobin levels that might seem numerically modest.

### Carbon Dioxide Transport — Three Forms

```mermaid
flowchart TD
    CO2["Total CO2 Transported from Tissues"] --> Bicarb["Bicarbonate (HCO3-)<br/>(~70% of total)"]
    CO2 --> Carbamino["Carbaminohemoglobin<br/>(~20-23% of total)"]
    CO2 --> DissolvedCO2["Dissolved CO2<br/>(~7-10% of total)"]
```

| Form | Approximate % of Total CO₂ Transport | Mechanism |
| --- | --- | --- |
| Bicarbonate ($HCO_3^-$) | ~70% | CO₂ + H₂O → H₂CO₃ → H⁺ + HCO₃⁻ (catalyzed by carbonic anhydrase, predominantly within erythrocytes) |
| Carbaminohemoglobin | ~20–23% | CO₂ binds directly to amino groups on the globin chain (not the heme iron, so this does not compete with O₂ binding at the same site) |
| Dissolved CO₂ | ~7–10% | Physically dissolved in plasma (CO₂ is considerably more soluble in plasma than O₂, so this fraction, while still a minority, is proportionally larger than dissolved O₂'s contribution to total O₂ transport) |

### The Chloride Shift (Hamburger Shift)

**Key Points**

- Carbonic anhydrase within erythrocytes rapidly catalyzes the hydration of CO₂ to carbonic acid, which dissociates into $H^+$ and $HCO_3^-$
- $HCO_3^-$ is exported out of the erythrocyte into plasma via a membrane antiporter, in exchange for $Cl^-$ entering the erythrocyte — maintaining electrical neutrality across the red cell membrane
- This exchange, termed the chloride shift, is why plasma chloride concentration is slightly higher in venous blood than arterial blood, reflecting increased $HCO_3^-$ export (and $Cl^-$ import) as CO₂ loading increases in the tissue capillaries
- The reverse process occurs in the pulmonary capillaries, where CO₂ is released to be exhaled, $HCO_3^-$ re-enters the erythrocyte, and $Cl^-$ exits

```mermaid
flowchart LR
    Tissue["Tissue Capillary"] --> CO2Enter["CO2 diffuses into RBC"]
    CO2Enter --> CA["Carbonic anhydrase:<br/>CO2 + H2O → H2CO3 → H+ + HCO3-"]
    CA --> Export["HCO3- exported to plasma"]
    Export --> ClIn["Cl- enters RBC (chloride shift)"]
    CA --> Hplus["H+ buffered by hemoglobin"]
```

### The Haldane Effect

**Key Points**

- Deoxygenated hemoglobin has a higher affinity for carbon dioxide and for hydrogen ions than oxygenated hemoglobin — the reciprocal relationship to the Bohr effect (where $CO_2$/$H^+$ reduce hemoglobin's affinity for $O_2$)
- As hemoglobin releases oxygen in peripheral tissue capillaries, its increased affinity for $CO_2$ and $H^+$ (via the Haldane effect) enhances the blood's capacity to pick up and buffer $CO_2$ at precisely the location where $CO_2$ production is highest
- Conversely, as hemoglobin binds oxygen in the pulmonary capillaries, its reduced affinity for $CO_2$/$H^+$ promotes $CO_2$ release, facilitating exhalation
- [Inference — a well-established complementary relationship in respiratory physiology] The Bohr and Haldane effects together form a reciprocal, mutually reinforcing system: oxygen loading facilitates $CO_2$ unloading (Haldane, at the lungs) while $CO_2$ loading facilitates $O_2$ unloading (Bohr, at the tissues) — each gas's binding behavior is tuned to support the other's exchange at the appropriate anatomical location

### Hemoglobin as a Buffer

Hemoglobin is a major blood buffer for hydrogen ions generated from carbonic acid dissociation, particularly important because it allows substantial $CO_2$ transport as bicarbonate without producing a correspondingly large drop in blood pH — deoxyhemoglobin's imidazole groups (histidine residues) accept protons more readily than oxyhemoglobin's, directly linking hemoglobin's oxygenation state to its buffering capacity and connecting acid-base physiology directly to gas transport function.

### Integrated View — Gas Exchange at Tissue vs. Lung

| Location | O₂ Behavior | CO₂ Behavior | Governing Effects |
| --- | --- | --- | --- |
| Peripheral tissue capillaries | O₂ released from hemoglobin (high metabolic $CO_2$/$H^+$/temperature favor unloading) | CO₂ loaded onto/into blood (deoxyhemoglobin favors CO₂/H⁺ binding) | Bohr effect (favors O₂ release), Haldane effect (favors CO₂ uptake) |
| Pulmonary capillaries | O₂ loaded onto hemoglobin (low $CO_2$, higher pH favor binding) | CO₂ released from blood (oxyhemoglobin favors CO₂/H⁺ release) | Bohr effect (favors O₂ uptake), Haldane effect (favors CO₂ release) |

Behavioral variation in gas transport efficiency can occur with altered hemoglobin concentration, abnormal hemoglobin variants, or acid-base disturbance, and the magnitude of Bohr/Haldane shifts observed can differ with the specific physiological or pathological context rather than following a single fixed numeric relationship.

### SVG: Carbon Dioxide Transport Forms and the Chloride Shift (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400">
<rect width="720" height="400" fill="#ffffff" />
<text x="360" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">CO2 Transport and the Chloride Shift (svg_diagram)</text>

<rect x="40" y="60" width="220" height="300" rx="10" fill="#eff6ff" stroke="#1a5fb4" stroke-width="1.5" />
<text x="150" y="85" font-size="12" font-weight="bold" text-anchor="middle" fill="#1a5fb4">Plasma</text>
<text x="150" y="115" font-size="10" text-anchor="middle" fill="#333">Dissolved CO2 (~7-10%)</text>
<text x="150" y="145" font-size="10" text-anchor="middle" fill="#333">HCO3- (exported)</text>

<rect x="320" y="60" width="360" height="300" rx="10" fill="#fef2f2" stroke="#c01c28" stroke-width="1.5" />
<text x="500" y="85" font-size="12" font-weight="bold" text-anchor="middle" fill="#c01c28">Erythrocyte</text>

<text x="500" y="120" font-size="11" text-anchor="middle" fill="#333">CO2 + H2O</text>

<text x="500" y="140" font-size="9" text-anchor="middle" fill="#666">(carbonic anhydrase)</text>

<line x1="500" y1="150" x2="500" y2="170" stroke="#333" stroke-width="1.5" />

<text x="500" y="185" font-size="11" text-anchor="middle" fill="#333">H2CO3</text>

<line x1="500" y1="195" x2="500" y2="215" stroke="#333" stroke-width="1.5" />

<text x="450" y="230" font-size="11" text-anchor="middle" fill="#333">H+</text>

<text x="550" y="230" font-size="11" text-anchor="middle" fill="#333">HCO3-</text>

<text x="450" y="250" font-size="9" text-anchor="middle" fill="#666">buffered</text>

<text x="450" y="262" font-size="9" text-anchor="middle" fill="#666">by Hb</text>

<text x="500" y="290" font-size="10" text-anchor="middle" fill="#333">Carbaminohemoglobin (~20-23%)</text>


<line x1="550" y1="240" x2="280" y2="140" stroke="#2ec27e" stroke-width="2" />
<polygon points="280,140 292,138 288,150" fill="#2ec27e" />
<text x="380" y="175" font-size="9" fill="#2ec27e" font-weight="bold">HCO3- out</text>
<line x1="280" y1="200" x2="550" y2="260" stroke="#e5a50a" stroke-width="2" />
<polygon points="550,260 538,258 542,270" fill="#e5a50a" />
<text x="360" y="220" font-size="9" fill="#e5a50a" font-weight="bold">Cl- in (chloride shift)</text>
</svg>

### Related Topics

- Blood Composition and Hematopoiesis
- Ventilation Mechanics
- Control of Ventilation and Chemoreceptor Function
- Acid-Base Physiology and Buffer Systems
- Carbon Monoxide Poisoning and Hypoxia Classification
- Fetal Circulation and Placental Gas Exchange
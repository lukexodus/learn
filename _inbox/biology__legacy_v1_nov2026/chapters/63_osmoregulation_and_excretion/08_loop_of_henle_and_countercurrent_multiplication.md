## Loop of Henle and Countercurrent Multiplication


### Overview

The **loop of Henle** is the hairpin-shaped segment of the mammalian nephron that connects the proximal tubule to the distal convoluted tubule. Its principal role is to generate and maintain a **corticomedullary osmotic gradient** in the renal interstitium. This gradient allows the collecting duct, under the control of antidiuretic hormone (ADH, vasopressin), to produce urine that is more concentrated than plasma.

The mechanism that builds the gradient is **countercurrent multiplication**: a small, local osmotic difference (the **single effect**) produced by active transport is amplified along the length of the loop because the tubular fluid flows in opposite directions in two closely apposed limbs. A second structure, the **vasa recta**, acts as a **countercurrent exchanger** that preserves the gradient. A third contributor, **urea recycling**, adds substantially to the osmolarity of the inner medulla.

$$\text{Countercurrent multiplication} = \text{single effect} \times \text{countercurrent flow geometry}$$

Values in this reference (osmolarities, fractions, lengths, flow rates) are representative adult human figures and vary with species, hydration state, diet, hormonal state, and disease. Models of the concentrating mechanism are an active research area, and some aspects of the inner medullary mechanism remain unresolved (see the section on open questions).

```mermaid
flowchart TD
    A["Proximal tubule fluid: isosmotic, about 300 mOsm/L"] --> B["Thin descending limb: water leaves, fluid concentrates"]
    B --> C["Hairpin turn: fluid up to about 1200 mOsm/L in long loops"]
    C --> D["Thin ascending limb: passive NaCl exit"]
    D --> E["Thick ascending limb: active NaCl reabsorption, no water"]
    E --> F["Fluid leaving loop: hypotonic, about 100 mOsm/L"]
    E -.->|"Single effect raises interstitial osmolarity"| G["Medullary interstitial gradient: 300 to 1200 mOsm/L"]
    G -.->|"Draws water from descending limb and collecting duct"| B
```

### Anatomical Basis

#### Nephron Types and Loop Length

| Feature | Cortical (short-looped) nephrons | Juxtamedullary (long-looped) nephrons |
| --- | --- | --- |
| Fraction of human nephrons | About 85 to 90% | About 10 to 15% |
| Loop depth | Turns in the outer medulla | Extends into the inner medulla, sometimes to the papillary tip |
| Thin ascending limb | Absent (thin descending limb connects directly to the thick ascending limb) | Present in the inner medulla |
| Efferent arteriole supplies | Peritubular capillaries | Vasa recta |
| Role in concentration | Contribute through outer medullary single effect | Generate the steepest part of the gradient |

#### Medullary Zones

| Zone | Contents | Notable features |
| --- | --- | --- |
| **Outer stripe of outer medulla** | Proximal straight tubules, thick ascending limbs, collecting ducts | High oxygen consumption; vascular bundles |
| **Inner stripe of outer medulla** | Thin descending limbs (short and long loops), thick ascending limbs, collecting ducts | Vascular bundles prominent |
| **Inner medulla** | Long-looped thin limbs, inner medullary collecting ducts, vasa recta | Gradient reaches maximum; no thick ascending limb |

Descending and ascending vasa recta form tight **vascular bundles** in the outer medulla. Thin descending limbs of short-looped nephrons lie within these bundles, while long-looped descending limbs lie in the interbundle region, a spatial arrangement that influences solute and water exchange. In the inner medulla the arrangement becomes more diffuse.

### Segment Properties of the Loop

| Segment | Epithelium | Water permeability | Solute transport | Key proteins |
| --- | --- | --- | --- | --- |
| **Thin descending limb (tDL)** | Simple squamous, few mitochondria | High (in short-looped nephrons and the upper part of long loops) | Passive; some urea entry | Aquaporin-1 (AQP1), UT-A2 (urea) |
| **Thin ascending limb (tAL)** | Simple squamous | Very low | Passive NaCl exit; urea entry | CLC-K1 (chloride channel), UT-A2 |
| **Thick ascending limb (TAL)** | Cuboidal, abundant mitochondria | Essentially impermeable | Active NaCl reabsorption | NKCC2, ROMK, ClC-Kb/barttin, basolateral $\mathrm{Na^+/K^+}$-ATPase, claudin-16/19 |

**Species and nephron differences.** In rats, the lower portion of the thin descending limb of long loops has low water permeability, as it lacks AQP1 in that region. Reports indicate that human long-looped thin descending limbs differ from the rodent pattern, and human data are limited. [Inference] Rodent-derived segment properties should not be assumed to apply unchanged to humans.

### The Thick Ascending Limb: The Single Effect

The **single effect** is the horizontal osmotic difference between tubular fluid and interstitium created at any level of the loop. In the classical model it arises from active NaCl reabsorption in the water-impermeable thick ascending limb.

#### Cellular Transport

```mermaid
flowchart LR
    subgraph Lumen
        L1["Na+, K+, 2Cl-"]
        L2["K+ (recycled)"]
    end
    subgraph TAL cell
        C1["NKCC2: electroneutral uptake"]
        C2["ROMK: K+ back to lumen"]
        C3["Na+/K+-ATPase (basolateral)"]
        C4["ClC-Kb / barttin: Cl- exit"]
    end
    subgraph Interstitium
        I1["Na+ out, Cl- out"]
        I2["Paracellular Na+, Ca2+, Mg2+"]
    end
    L1 --> C1
    C2 --> L2
    C1 --> C3
    C3 --> I1
    C1 --> C4
    C4 --> I1
    L2 -.->|"Lumen-positive potential about +10 mV"| I2
```

1. **NKCC2** on the apical membrane takes up $\mathrm{Na^+}$, $\mathrm{K^+}$, and $2\mathrm{Cl^-}$ using the inward $\mathrm{Na^+}$ gradient set by the basolateral pump.
2. **ROMK** channels recycle $\mathrm{K^+}$ to the lumen. Luminal $\mathrm{K^+}$ is scarce relative to the stoichiometric need of NKCC2, so recycling sustains the cotransporter and also generates a **lumen-positive transepithelial potential** (about +10 mV).
3. The basolateral **$\mathrm{Na^+/K^+}$-ATPase** extrudes $\mathrm{Na^+}$; **ClC-Kb** with its subunit **barttin** carries $\mathrm{Cl^-}$ out across the basolateral membrane.
4. The lumen-positive potential drives **paracellular** reabsorption of $\mathrm{Na^+}$, $\mathrm{Ca^{2+}}$, and $\mathrm{Mg^{2+}}$ via claudin-16 and claudin-19 (and claudin-10b for $\mathrm{Na^+}$).

The thick ascending limb reabsorbs about 25% of the filtered $\mathrm{Na^+}$ load. Roughly half of this transport is transcellular and half is passive paracellular, so the paracellular pathway improves the energetic efficiency of the segment (more $\mathrm{Na^+}$ moved per ATP hydrolyzed).

#### Regulation of the Thick Ascending Limb

| Regulator | Effect on TAL | Consequence |
| --- | --- | --- |
| ADH ($\mathrm{V_2}$ receptor) | Increases NKCC2 activity | Augments the single effect during antidiuresis |
| Calcium-sensing receptor (CaSR) | Inhibits NKCC2 and ROMK | Calciuresis and reduced concentrating ability during hypercalcemia |
| Prostaglandin $\mathrm{E_2}$ | Inhibits NaCl transport | Reduces gradient; lowers concentrating ability |
| Nitric oxide | Inhibits transport | Natriuresis |
| Aldosterone, angiotensin II | Increase transport | Sodium retention |
| Parathyroid hormone | Increases $\mathrm{Ca^{2+}}$ reabsorption | Calcium retention |
| Tamm-Horsfall protein (uromodulin) | Produced by TAL cells; modulates NKCC2 and ROMK | Contributes to salt handling and defense against urinary infection and stones |

### Countercurrent Multiplication: Step-by-Step Model

The classical model is explained using an idealized three-compartment geometry: a **descending limb** (water-permeable), an **ascending limb** (water-impermeable, with active NaCl transport), and an **interstitium**.

**Step 0 (initial condition).** All compartments are isosmotic at about 300 mOsm/L.

**Step 1 (single effect).** The ascending limb pumps NaCl into the interstitium until a horizontal gradient of about 200 mOsm/L develops (ascending-limb fluid about 200 mOsm/L, interstitium about 400 mOsm/L at that level).

**Step 2 (equilibration).** Water leaves the descending limb osmotically until its fluid equilibrates with the interstitium (about 400 mOsm/L at that level).

**Step 3 (flow).** New isosmotic fluid (300 mOsm/L) enters the descending limb, pushing more concentrated fluid around the bend and into the ascending limb.

**Step 4 (repeat).** The ascending limb again pumps NaCl out at each level, and the descending limb equilibrates again. Because fluid from the bottom of the loop is concentrated before it ascends, the more concentrated fluid in the ascending limb allows the pump to reach a still higher interstitial concentration at each higher level, and the effect compounds.

After many cycles at steady state, a **vertical gradient** develops. Interstitial osmolarity rises from about 300 mOsm/L at the corticomedullary junction to about 1200 mOsm/L at the papillary tip in humans, even though the horizontal difference at any level remains about 200 mOsm/L.

$$\frac{d\,\Pi_{\mathrm{int}}}{dz} \propto \frac{\text{Single effect} \cdot \text{(flow-dependent factor)}}{\text{loop length scale}}$$

This is a conceptual scaling relation, not a quantitative law; quantitative treatments require coupled transport and flow equations along the tubule.

#### Numerical Illustration of Multiplication

| Level (top to bottom) | Interstitium (mOsm/L) | Descending limb (mOsm/L) | Ascending limb (mOsm/L) |
| --- | --- | --- | --- |
| Corticomedullary junction | 300 | 300 | 100 |
| Upper medulla | 500 | 500 | 300 |
| Mid medulla | 700 | 700 | 500 |
| Lower medulla | 900 | 900 | 700 |
| Papillary tip | 1200 | 1200 | 1000 |

The horizontal difference between interstitium and ascending limb is about 200 mOsm/L at each level, while the vertical difference reaches about 900 mOsm/L. (The ascending limb at the tip is shown with a smaller drop for simplicity of the illustration; values are illustrative.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 460" width="760" height="460" font-family="Arial, sans-serif" font-size="12">
<rect width="760" height="460" fill="#ffffff" stroke="#999999" />
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Countercurrent Multiplication in the Loop of Henle (svg_diagram)</text>
<rect x="250" y="60" width="260" height="320" fill="#fff3e0" stroke="#e65100" />
<text x="380" y="78" text-anchor="middle" font-size="11" fill="#111111">Medullary interstitium</text>
<rect x="270" y="90" width="70" height="250" fill="#bbdefb" stroke="#1565c0" />
<text x="305" y="106" text-anchor="middle" font-size="11" fill="#111111">Descending</text>
<text x="305" y="120" text-anchor="middle" font-size="11" fill="#111111">limb</text>
<text x="305" y="136" text-anchor="middle" font-size="10" fill="#111111">(water out)</text>
<rect x="420" y="90" width="70" height="250" fill="#c8e6c9" stroke="#2e7d32" />
<text x="455" y="106" text-anchor="middle" font-size="11" fill="#111111">Ascending</text>
<text x="455" y="120" text-anchor="middle" font-size="11" fill="#111111">limb</text>
<text x="455" y="136" text-anchor="middle" font-size="10" fill="#111111">(NaCl out)</text>
<path d="M270 340 Q305 400 380 400 Q455 400 490 340" fill="none" stroke="#555555" stroke-width="2" />
<text x="380" y="420" text-anchor="middle" font-size="11" fill="#111111">Hairpin turn</text>
<line x1="305" y1="70" x2="305" y2="88" stroke="#333333" stroke-width="2" marker-end="url(#arrHenle)" />
<text x="305" y="62" text-anchor="middle" font-size="10" fill="#111111">300 in</text>
<line x1="455" y1="88" x2="455" y2="70" stroke="#333333" stroke-width="2" marker-end="url(#arrHenle)" />
<text x="455" y="62" text-anchor="middle" font-size="10" fill="#111111">100 out</text>
<line x1="345" y1="180" x2="372" y2="180" stroke="#1565c0" stroke-width="2" marker-end="url(#arrHenle)" />
<text x="360" y="172" text-anchor="middle" font-size="10" fill="#111111">H2O</text>
<line x1="415" y1="240" x2="388" y2="240" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrHenle)" />
<text x="400" y="232" text-anchor="middle" font-size="10" fill="#111111">NaCl</text>
<line x1="345" y1="290" x2="372" y2="290" stroke="#1565c0" stroke-width="2" marker-end="url(#arrHenle)" />
<line x1="415" y1="310" x2="388" y2="310" stroke="#2e7d32" stroke-width="2" marker-end="url(#arrHenle)" />
<text x="150" y="110" text-anchor="middle" font-size="11" fill="#111111">300 mOsm/L</text>
<text x="150" y="180" text-anchor="middle" font-size="11" fill="#111111">500</text>
<text x="150" y="250" text-anchor="middle" font-size="11" fill="#111111">800</text>
<text x="150" y="330" text-anchor="middle" font-size="11" fill="#111111">1200 mOsm/L</text>
<line x1="150" y1="115" x2="150" y2="315" stroke="#c62828" stroke-width="3" marker-end="url(#arrHenle)" />
<text x="150" y="360" text-anchor="middle" font-size="11" fill="#111111">Interstitial gradient</text>
<text x="150" y="376" text-anchor="middle" font-size="11" fill="#111111">increases with depth</text>
<text x="380" y="445" text-anchor="middle" font-size="11" fill="#111111">Single effect (about 200 mOsm/L horizontal) is multiplied into a vertical gradient (about 900 mOsm/L).</text>
</svg>

### Role of the Descending Limb

In the classical model the thin descending limb equilibrates passively with the interstitium by water efflux through AQP1, and little solute moves in either direction. Consequences:

- Tubular fluid osmolarity rises progressively, reaching its maximum at the loop bend.
- Fluid reaching the hairpin turn has the same osmolarity as the deepest interstitium.
- Concentration of the tubular fluid by water removal also raises the luminal NaCl and urea concentrations, setting up a favorable gradient for passive NaCl exit in the ascending limb.

The **water-permeable descending limb** and **water-impermeable ascending limb** asymmetry is essential to the classical model. If the ascending limb were water-permeable, no dilution of luminal fluid would occur, and the multiplier could not work.

### Role of Urea

Urea contributes substantially to the osmolarity of the inner medulla (about half of its osmoles in antidiuresis in many descriptions). The inner medullary collecting duct (IMCD) is urea-permeable under ADH through **UT-A1** and **UT-A3**.

```mermaid
flowchart TD
    A["Cortical and outer medullary collecting duct: water-reabsorbing, urea-impermeable"] --> B["Urea concentrates in tubular fluid"]
    B --> C["IMCD: ADH increases UT-A1 and UT-A3 permeability"]
    C --> D["Urea enters inner medullary interstitium"]
    D --> E["Raises inner medullary osmolarity"]
    D --> F["Urea enters thin descending and thin ascending limbs via UT-A2"]
    F --> G["Carried in loop to distal nephron"]
    G --> A
```

Urea recycling operates as follows:

1. Water reabsorption in the (urea-impermeable) cortical and outer medullary collecting ducts concentrates luminal urea.
2. In the IMCD, urea diffuses out through ADH-regulated transporters into the inner medullary interstitium.
3. Interstitial urea enters the thin limbs (UT-A2) and returns to the loop fluid, and the cycle recirculates urea within the medulla instead of excreting it.
4. Urea in the interstitium balances the luminal urea of the collecting duct, so the luminal NaCl contribution to osmolarity can be matched with interstitial NaCl while the interstitium holds a high urea concentration.

**Protein intake and concentrating ability.** Dietary protein raises urea generation, and low protein intake reduces urea recycling and maximal concentrating capacity. [Inference] The size of this effect varies among individuals.

### Passive Models and Unresolved Questions

The classical single-effect explanation works for the **outer medulla**, where the thick ascending limb actively transports NaCl. The **inner medulla** has no thick ascending limb, and measurements indicate that the thin ascending limb does not appear to transport NaCl actively. A major question has been how the inner medullary gradient is generated.

| Model | Core idea | Status |
| --- | --- | --- |
| **Classical active-transport multiplier** (Kuhn and Ryffel, Hargitay; Kokko and Rector; Stephenson) | Single effect from active NaCl transport in the ascending limb | Well supported for the outer medulla |
| **Passive model** (Kokko and Rector; Stephenson, 1972) | Urea in the collecting duct drives NaCl-rich fluid; passive NaCl exit from the thin ascending limb creates the single effect | Elegant, but requires conditions (for example, a urea-impermeable thin limb and permeability profiles) that are not clearly supported by measured permeabilities |
| **Mathematical and computational models** (including models by Layton, Knepper, and others) | Detailed tubular, vascular, and interstitial transport with measured permeabilities | Predict some inner medullary concentrating but do not fully account for the observed gradient |
| **Interstitial nodal spaces and peristaltic pelvic contraction** | Papillary pelvic contractions and structural features may contribute (proposed mechanisms) | [Speculation] Not established as a primary mechanism |
| **Lactate and other solute contributions** | Anaerobic glycolysis in the inner medulla may contribute osmolytes | [Unverified] Quantitative role in humans is unclear |

[Inference] A full, quantitatively accepted explanation for inner medullary gradient generation is not settled in the literature, and recent modeling work emphasizes anatomical three-dimensional organization and the roles of urea and the vasa recta.

### Countercurrent Exchange: The Vasa Recta

The medullary interstitial gradient would dissipate if blood supply to the medulla carried away solute at the rate of ordinary capillary flow. The **vasa recta** solve this with a hairpin geometry.

```mermaid
flowchart TD
    A["Descending vasa recta: enter medulla at about 300 mOsm/L"] --> B["Water leaves, NaCl and urea enter by diffusion as blood descends"]
    B --> C["Blood at tip approaches interstitial osmolarity"]
    C --> D["Ascending vasa recta: fenestrated, water enters, solutes diffuse out"]
    D --> E["Blood leaves medulla slightly hypertonic: about 325 mOsm/L"]
    E --> F["Net removal of reabsorbed water and solute without gradient washout"]
```

**Mechanism.**

- Descending vasa recta (continuous endothelium, AQP1, UT-B) gain solute and lose water as they descend into a more concentrated interstitium.
- Ascending vasa recta (fenestrated endothelium) lose solute and regain water as they ascend into a less concentrated interstitium.
- Solute is thus trapped near the tip (the vessel hairpin recirculates it), whereas reabsorbed water is carried away. The net flow out of the medulla slightly exceeds inflow because it carries the water absorbed from the loops and collecting ducts.
- Blood leaving the medulla is only slightly hypertonic to plasma, so little solute is lost.
- A low medullary blood flow (about 1 to 2% of renal blood flow to the inner medulla, about 5 to 10% to the outer medulla) minimizes washout, and an increase in flow reduces concentrating ability (**medullary washout**).

**Key Points**

- The vasa recta do **not** create the gradient. They preserve it.
- Medullary blood flow also delivers oxygen, but the outer medulla operates close to hypoxia because of the high oxygen consumption of thick ascending limbs and low flow, which makes it vulnerable to ischemic injury.

### Integration with the Collecting Duct and ADH

The loop of Henle delivers hypotonic fluid (about 100 mOsm/L) to the distal nephron. The collecting duct then decides the final urine osmolarity using ADH.

| Condition | ADH | Collecting duct water permeability | Interstitial gradient used | Final urine |
| --- | --- | --- | --- | --- |
| Water diuresis | Low | Low (few apical AQP2) | Not equilibrated | Dilute, about 50 to 100 mOsm/L; large volume (up to about 15 to 20 L/day or more) |
| Antidiuresis | High | High (apical AQP2 inserted) | Equilibrates with interstitium | Concentrated, up to about 1200 mOsm/L (humans); about 0.5 L/day minimum obligatory volume |

**ADH mechanism.** ADH binds the $\mathrm{V_2}$ receptor on the basolateral membrane of principal cells, activates $\mathrm{G_s}$, adenylyl cyclase, and protein kinase A, which phosphorylates AQP2 and drives apical vesicle insertion. Long-term ADH action also increases AQP2 gene expression, and ADH raises IMCD urea permeability and TAL NKCC2 activity.

#### Obligatory Water Loss

The minimum urine volume is set by the solute load that must be excreted and the maximal urine osmolarity:

$$V_{\min} = \frac{\text{Osmolar excretion rate}}{U_{\mathrm{osm,max}}}$$

**Example (illustrative values)**

An adult excretes about 600 mOsm/day of solute. With $U_{\mathrm{osm,max}} = 1200\ \mathrm{mOsm/L}$:

$$V_{\min} = \frac{600}{1200} = 0.5\ \mathrm{L/day}$$

Drinking seawater (about 1000 mOsm/L of dissolved solute, mostly NaCl) forces excretion of a large salt load but cannot be concentrated beyond about 1200 mOsm/L, which means more water is needed to excrete the salt than the seawater supplies. This is why humans cannot rehydrate with seawater.

### Free Water Clearance and Quantitative Analysis

**Osmolar clearance** and **free water clearance** quantify how much water the kidney adds to or removes from the body relative to solute:

$$C_{\mathrm{osm}} = \frac{U_{\mathrm{osm}} \cdot V}{P_{\mathrm{osm}}}$$



$$C_{\mathrm{H_2O}} = V - C_{\mathrm{osm}}$$

$C_{\mathrm{H_2O}} > 0$ indicates excretion of solute-free water (dilute urine). $C_{\mathrm{H_2O}} < 0$ (often written $T^c_{\mathrm{H_2O}}$, the **tubular reabsorption of solute-free water**, when positive) indicates water conservation.

$$T^c_{\mathrm{H_2O}} = C_{\mathrm{osm}} - V$$

#### Worked Example

```python
def osmolar_clearance(u_osm: float, v: float, p_osm: float) -> float:
    """Osmolar clearance in mL/min: U_osm (mOsm/L) x V (mL/min) / P_osm (mOsm/L)."""
    return u_osm * v / p_osm

def free_water_clearance(u_osm: float, v: float, p_osm: float) -> float:
    return v - osmolar_clearance(u_osm, v, p_osm)

def min_urine_volume_l_per_day(solute_mosm_per_day: float, u_osm_max: float) -> float:
    return solute_mosm_per_day / u_osm_max

def thick_limb_dilution(entering_osm: float, single_effect: float) -> float:
    """Tubular fluid osmolarity at the top of the ascending limb in a simple 1D model."""
    return max(entering_osm - single_effect, 0)

p_osm = 290.0

# Water diuresis
v1, u1 = 10.0, 100.0
cosm1 = osmolar_clearance(u1, v1, p_osm)
cfw1 = free_water_clearance(u1, v1, p_osm)

# Antidiuresis
v2, u2 = 0.5, 1000.0
cosm2 = osmolar_clearance(u2, v2, p_osm)
cfw2 = free_water_clearance(u2, v2, p_osm)

print(f"Water diuresis:  Cosm = {cosm1:.2f} mL/min, CH2O = {cfw1:.2f} mL/min")
print(f"Antidiuresis:    Cosm = {cosm2:.2f} mL/min, CH2O = {cfw2:.2f} mL/min")
print(f"Minimum urine volume: {min_urine_volume_l_per_day(600, 1200):.2f} L/day")
print(f"Fluid leaving ascending limb at the top: {thick_limb_dilution(300, 200):.0f} mOsm/L")
```

**Output**



```
Water diuresis:  Cosm = 3.45 mL/min, CH2O = 6.55 mL/min
Antidiuresis:    Cosm = 1.72 mL/min, CH2O = -1.22 mL/min
Minimum urine volume: 0.50 L/day
Fluid leaving ascending limb at the top: 100 mOsm/L
```

In water diuresis the kidney excretes 6.55 mL/min of solute-free water. In antidiuresis $C_{\mathrm{H_2O}}$ is negative, meaning the kidney retains solute-free water (here $T^c_{\mathrm{H_2O}} = 1.22$ mL/min).

### Diuretics and the Loop of Henle

| Drug | Target | Effect on gradient | Clinical outcome |
| --- | --- | --- | --- |
| **Loop diuretics** (furosemide, bumetanide, torsemide) | NKCC2 (luminal side) | Abolish single effect; impair both dilution and concentration | Strong natriuresis and diuresis; $\mathrm{K^+}$, $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$ loss |
| **Osmotic diuretics** (mannitol) | Filtered, poorly reabsorbed solute | Reduces water reabsorption in proximal tubule and descending limb; washout of gradient | Increased water and solute excretion |
| **Thiazides** | NCC (DCT) | Impair dilution but not the medullary gradient | Mild impairment of dilution; hyponatremia risk |
| **Vaptans** (tolvaptan) | $\mathrm{V_2}$ receptor | Gradient intact but collecting duct impermeable to water | Aquaresis |
| **Lithium** | Collecting duct (reduces AQP2 expression) | Impairs concentration in the collecting duct | Nephrogenic diabetes insipidus |

Loop diuretics reach their target by proximal tubular secretion through organic anion transporters (OAT1/OAT3), and they act from the luminal side of NKCC2.

### Clinical and Pathophysiological Correlates

| Condition | Defect | Features |
| --- | --- | --- |
| **Bartter syndrome** | NKCC2, ROMK, ClC-Kb, barttin, or CaSR gain-of-function (varied types) | Salt wasting, hypokalemic metabolic alkalosis, hypercalciuria, impaired concentrating ability |
| **Medullary washout** | Chronic high flow (diuretics, high-volume diuresis, lack of urea) | Reduced concentrating ability |
| **Medullary sponge or cystic disease** | Structural medullary damage | Impaired concentrating ability |
| **Sickle cell disease and trait** | Medullary hypoxia and hyperosmolarity promote sickling | Hyposthenuria, papillary necrosis |
| **Chronic kidney disease** | Loss of nephrons | Fixed urine osmolality near plasma (isosthenuria), polyuria and nocturia |
| **Analgesic nephropathy** | Papillary damage | Concentrating defects, papillary necrosis |
| **Nephrogenic diabetes insipidus** | $\mathrm{V_2}$ receptor or AQP2 mutation; lithium; hypercalcemia; hypokalemia | Dilute polyuria despite ADH |
| **Central diabetes insipidus** | ADH deficiency | Dilute polyuria, responsive to desmopressin |
| **Protein malnutrition** | Reduced urea | Lower maximal concentrating ability |
| **Acute tubular necrosis** | Outer medullary ischemic injury (TAL and proximal straight tubule) | Loss of concentrating and diluting ability |

### Comparative Physiology

| Animal | Medullary adaptation | Maximal urine osmolarity (approximate, reported ranges) |
| --- | --- | --- |
| Humans | Moderate medulla; mix of short and long loops | About 1200 mOsm/L |
| Rat | Relatively long papilla | About 2500 to 3000 mOsm/L |
| Desert rodents (kangaroo rat, gerbil, *Psammomys*) | Thick medulla, very long loops, high relative medullary thickness | About 5000 to 6000 mOsm/L or more (values vary by source and species) |
| Beaver and other aquatic mammals | Short medulla, mostly short loops | About 500 to 600 mOsm/L |
| Birds | Mixture of reptilian-type (loopless) and mammalian-type (looped) nephrons | Up to about 2 to 2.5 times plasma osmolarity (roughly 600 to 900 mOsm/L, varies by species); uric acid reduces water need |

Concentrating ability correlates with the **relative medullary thickness (RMT)**, the ratio of medullary thickness to kidney size. [Inference] Longer loops and a thicker medulla allow a longer axial gradient, but the correlation is not the whole story, because vascular architecture, urea handling, and transporter expression also matter.

### Experimental Methods

| Method | What it provides | Typical application |
| --- | --- | --- |
| Micropuncture and microperfusion of isolated tubules | Permeability coefficients, transport rates by segment | Measuring AQP1, urea, and NaCl permeabilities |
| Tissue slicing and osmolality or chemical analysis | Axial gradient of NaCl and urea | Describing papillary composition |
| Knockout mouse models (AQP1, AQP2, UT-A, NKCC2, CLC-K1) | Role of each protein | Concentrating defects in specific knockouts |
| Immunolocalization and in situ hybridization | Segment-specific transporter location | Structural mapping |
| Mathematical modeling | Test of hypotheses with measured permeabilities | Evaluating mechanisms of the inner medullary gradient |
| Free-water clearance and urine osmolality tests | Whole-organism concentrating ability | Water deprivation test, desmopressin response |

### Common Misconceptions

- **"The loop of Henle concentrates urine."** The loop generates the gradient and delivers hypotonic fluid to the distal nephron. The collecting duct, under ADH, concentrates the urine by water reabsorption.
- **"The ascending limb is where water is reabsorbed."** The thick ascending limb is essentially water-impermeable, so it dilutes tubular fluid while transporting NaCl.
- **"Countercurrent multiplication needs very large osmotic differences at each level."** Only a modest horizontal difference of about 200 mOsm/L is required, and the countercurrent flow multiplies it into a large vertical gradient.
- **"The vasa recta generate the gradient."** They preserve it through countercurrent exchange.
- **"Long loops always mean more active transport."** The thick ascending limb is in the outer medulla, and long loops extend through the inner medulla, where the active thick limb is absent.
- **"The mechanism is fully explained by the classical model."** The outer medulla is well explained, but the inner medullary mechanism is still debated.
- **"Urea is a waste product only."** In the medulla, urea recycling makes a substantial contribution to the osmotic gradient and to concentrating ability.

**Key Points**

- The loop of Henle creates a corticomedullary osmotic gradient (about 300 to 1200 mOsm/L in humans) through countercurrent multiplication.
- The single effect arises from active NaCl reabsorption in the water-impermeable thick ascending limb through NKCC2, ROMK, and the basolateral $\mathrm{Na^+/K^+}$-ATPase.
- Asymmetric permeabilities (water-permeable descending limb, water-impermeable ascending limb) are essential to the mechanism.
- Fluid leaving the loop is hypotonic (about 100 mOsm/L), and the collecting duct under ADH determines the final urine osmolarity.
- Urea recycling, regulated by ADH-sensitive UT-A transporters, contributes about half of the inner medullary osmolarity in antidiuresis.
- Vasa recta function as a countercurrent exchanger, preserving the gradient; increased medullary blood flow causes washout.
- Loop diuretics inhibit NKCC2 and abolish both dilution and concentration; inherited defects of TAL transporters cause Bartter syndrome.
- The inner medullary mechanism is incompletely resolved, and modern models stress three-dimensional anatomy and urea handling.

**Conclusion**

The loop of Henle is the engine of the mammalian urine-concentrating mechanism. A modest horizontal osmotic difference produced by active NaCl reabsorption in the thick ascending limb is multiplied by countercurrent flow into a steep vertical gradient, which the vasa recta preserve and urea recycling reinforces. This gradient provides the osmotic driving force that lets the ADH-regulated collecting duct reclaim water and excrete urine up to about four times as concentrated as plasma in humans, an essential adaptation for life on land.

**Related Topics**

- Antidiuretic hormone and aquaporin regulation
- Collecting duct function and urea transport
- Vasa recta and medullary blood flow
- Diuretic pharmacology
- Inherited tubulopathies (Bartter, Gitelman syndromes)
- Comparative renal physiology and desert mammal adaptations
- Mathematical modeling of the renal medulla
- Disorders of water balance (diabetes insipidus, SIADH)
- Medullary hypoxia and acute kidney injury
## Nephron Function


### Overview

The **nephron** is the functional unit of the mammalian kidney. It converts a plasma ultrafiltrate into urine through three coordinated processes: **glomerular filtration**, **tubular reabsorption**, and **tubular secretion**. A fourth process, **excretion**, is the net result of the first three.

$$\text{Excretion rate} = \text{Filtration} - \text{Reabsorption} + \text{Secretion}$$

Each tubular segment (proximal tubule, loop of Henle, distal convoluted tubule, connecting tubule, and collecting duct) has a distinct complement of transporters, channels, and hormone receptors. Together they regulate extracellular fluid volume, osmolarity, electrolyte composition, acid-base balance, and the excretion of nitrogenous wastes and xenobiotics.

A nephron is built from the following sequence of segments. The **renal corpuscle** (glomerulus plus Bowman's capsule) filters plasma. The **proximal tubule** reabsorbs the bulk of filtered solute and water. The **loop of Henle** generates the medullary osmotic gradient. The **distal convoluted tubule** and **connecting tubule** fine-tune electrolyte handling. The **collecting duct**, which is embryologically separate but functionally integrated, performs hormone-regulated final adjustments of water, $\mathrm{Na^+}$, $\mathrm{K^+}$, and acid-base balance.

Values in this reference (flow rates, fractions, concentrations) are representative adult human figures and vary with species, diet, hydration, hormonal state, and disease.

```mermaid
flowchart TD
    BL["Blood in afferent arteriole"] --> GF["Glomerular filtration: about 180 L/day"]
    GF --> PT["Proximal tubule: about 65% of Na+ and water reabsorbed"]
    PT --> LH["Loop of Henle: gradient generation, about 25% of Na+"]
    LH --> DT["Distal tubule: about 5% of Na+, Ca2+ regulation"]
    DT --> CD["Collecting duct: hormone-regulated water, Na+, K+, H+"]
    CD --> UR["Urine: about 1 to 2 L/day"]
    PT -.->|"Secretion of organic anions and cations"| UR
    CD -.->|"K+ and H+ secretion"| UR
```

### Glomerular Filtration

#### The Filtration Process

Blood enters the glomerulus through the afferent arteriole. Hydrostatic pressure forces water and small solutes across the three-layer **glomerular filtration barrier** (fenestrated endothelium, glomerular basement membrane, and podocyte slit diaphragm) into Bowman's space. Blood cells and most plasma proteins are retained. The barrier is size-selective (molecules larger than about 70 kDa are largely excluded) and charge-selective (the negatively charged glycocalyx and basement membrane restrict anionic macromolecules such as albumin).

The filtrate has essentially the same composition as plasma for freely filtered small solutes (glucose, amino acids, urea, electrolytes) but contains almost no protein.

#### Starling Forces and GFR

The net ultrafiltration pressure is:

$$P_{\mathrm{UF}} = P_{\mathrm{GC}} - P_{\mathrm{BS}} - \pi_{\mathrm{GC}}$$

where $P_{\mathrm{GC}}$ is glomerular capillary hydrostatic pressure, $P_{\mathrm{BS}}$ is Bowman's space hydrostatic pressure, and $\pi_{\mathrm{GC}}$ is glomerular capillary oncotic pressure. The glomerular filtration rate is:

$$\mathrm{GFR} = K_f \cdot P_{\mathrm{UF}}$$

where $K_f$ is the ultrafiltration coefficient (hydraulic conductivity multiplied by surface area). Typical adult human GFR is about 125 mL/min (about 180 L/day), which is roughly 60 times the total plasma volume filtered each day.

The **filtration fraction** is the portion of renal plasma flow that is filtered:

$$\mathrm{FF} = \frac{\mathrm{GFR}}{\mathrm{RPF}}$$

With a GFR of about 125 mL/min and a renal plasma flow (RPF) of about 625 mL/min, FF is about 0.20.

#### Regulation of GFR

| Mechanism | Stimulus | Effector | Effect on GFR |
| --- | --- | --- | --- |
| **Myogenic response** | Increased arterial pressure stretches afferent arteriole | Afferent arteriolar smooth muscle constricts | Buffers GFR against pressure changes |
| **Tubuloglomerular feedback (TGF)** | Increased NaCl delivery to the macula densa | Adenosine-mediated afferent arteriole constriction | Stabilizes single-nephron GFR |
| **Angiotensin II** | Low perfusion, RAAS activation | Preferential efferent arteriole constriction | Maintains GFR when perfusion falls |
| **Sympathetic activity** | Hemorrhage, stress | Afferent arteriole constriction ($\alpha_1$) | Decreases GFR |
| **Prostaglandins ($\mathrm{PGE_2}$, $\mathrm{PGI_2}$)** | Hypovolemia, angiotensin II | Afferent arteriole dilation | Preserves GFR |
| **Atrial natriuretic peptide (ANP)** | Atrial stretch | Afferent dilation, efferent constriction, increased $K_f$ | Increases GFR |

Together, the myogenic response and TGF produce **autoregulation**, which keeps renal blood flow and GFR relatively constant over a mean arterial pressure range of roughly 80 to 180 mmHg.

**Key Points**

- NSAIDs inhibit prostaglandin synthesis and can reduce GFR in volume-depleted patients who rely on prostaglandin-mediated afferent dilation.
- ACE inhibitors and angiotensin receptor blockers reduce angiotensin II action on the efferent arteriole and can lower GFR when renal perfusion is compromised.

### Tubular Transport Principles

#### Pathways

Solutes and water move between the tubular lumen and the peritubular capillaries by two routes:

- **Transcellular**: across the apical membrane, through the cytoplasm, and across the basolateral membrane.
- **Paracellular**: between cells through tight junctions. Paracellular permeability varies by segment, and **claudin** proteins determine ion selectivity (for example, claudin-2 in the proximal tubule gives cation and water permeability, whereas claudin-16 and claudin-19 in the thick ascending limb support $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$ reabsorption).

#### Transport Mechanisms

| Mechanism | Energy source | Example in the nephron |
| --- | --- | --- |
| Primary active transport | ATP hydrolysis | Basolateral $\mathrm{Na^+/K^+}$-ATPase; apical $\mathrm{H^+}$-ATPase in intercalated cells |
| Secondary active transport | Na$^+$ gradient (set by the Na$^+$/K$^+$-ATPase) | SGLT2 (glucose), NHE3, NKCC2, NCC |
| Facilitated diffusion | Concentration gradient | GLUT2 (basolateral glucose exit) |
| Channels | Electrochemical gradient | ENaC, ROMK, aquaporins |
| Endocytosis | ATP-dependent vesicular transport | Protein uptake via megalin-cubilin in the proximal tubule |

The basolateral $\mathrm{Na^+/K^+}$-ATPase keeps intracellular $\mathrm{Na^+}$ low, creating the inward $\mathrm{Na^+}$ gradient that drives most apical secondary transporters. This makes sodium reabsorption the central organizing process of nephron function.

#### Transport Maximum and Renal Threshold

Carrier-mediated transport saturates. The **transport maximum** ($T_m$) is the highest rate at which a substance can be reabsorbed. For glucose:

$$\text{Excretion} = \text{Filtered load} - T_m \quad (\text{when filtered load} > T_m)$$

The filtered load of glucose is $\mathrm{GFR} \times P_{\mathrm{glucose}}$. When plasma glucose exceeds the **renal threshold** (about 180 mg/dL, or about 10 mmol/L, in many adults), glucose appears in the urine. The threshold is lower than the average $T_m$ in effect because individual nephrons have different transport capacities ("splay").

**Example (illustrative values)**

With GFR = 125 mL/min, plasma glucose = 400 mg/dL (4 mg/mL), and $T_m$ = 375 mg/min:

$$\text{Filtered load} = 125 \times 4 = 500\ \mathrm{mg/min}$$



$$\text{Excretion} \approx 500 - 375 = 125\ \mathrm{mg/min}$$

This is a simplified calculation that ignores splay, so real excretion begins at lower plasma concentrations and rises gradually.

### Proximal Tubule

The proximal tubule reabsorbs the largest share of filtered material, and it does so **isosmotically**: water follows solute so that tubular fluid osmolarity stays close to that of plasma.

#### Reabsorption Summary

| Substance | Approximate fraction of filtered load reabsorbed | Principal mechanism |
| --- | --- | --- |
| $\mathrm{Na^+}$ and water | About 65% | Apical NHE3 and SGLT/amino acid cotransporters; basolateral $\mathrm{Na^+/K^+}$-ATPase; water via aquaporin-1 and paracellular routes |
| $\mathrm{HCO_3^-}$ | About 80 to 90% | $\mathrm{H^+}$ secretion by NHE3, carbonic anhydrase (luminal and intracellular), basolateral $\mathrm{Na^+/3HCO_3^-}$ cotransport |
| Glucose | About 100% (normoglycemia) | SGLT2 (early, high capacity, low affinity), SGLT1 (late, low capacity, high affinity); GLUT2 and GLUT1 basolateral |
| Amino acids | About 100% | Na$^+$-coupled apical transporters |
| $\mathrm{Cl^-}$ | About 60 to 65% | Paracellular (later segments, driven by a lumen-positive potential) and transcellular exchange |
| $\mathrm{K^+}$ | About 65 to 70% | Largely paracellular, following water |
| Urea | About 50% | Passive, following water |
| Phosphate | About 80 to 85% | NaPi-IIa and IIc, regulated by parathyroid hormone (PTH) and FGF23 |
| Low-molecular-weight proteins | Nearly all | Receptor-mediated endocytosis (megalin, cubilin), lysosomal degradation |

#### Bicarbonate Reabsorption

```mermaid
flowchart LR
    subgraph Lumen
        L1["Filtered HCO3-"] --> L2["H2CO3"]
        L2 --> L3["CO2 + H2O (luminal carbonic anhydrase IV)"]
    end
    subgraph Cell
        C1["CO2 + H2O (carbonic anhydrase II)"] --> C2["H+ + HCO3-"]
    end
    subgraph Blood
        B1["HCO3- returned to blood"]
    end
    L3 -->|"CO2 diffuses in"| C1
    C2 -->|"H+ out via NHE3 in exchange for Na+"| L1
    C2 -->|"HCO3- out via NBCe1"| B1
```

The net effect is that one filtered $\mathrm{HCO_3^-}$ is returned to blood for each $\mathrm{H^+}$ secreted. The proximal tubule therefore conserves bicarbonate but, for the filtered load, does not generate new bicarbonate.

#### Secretion

The proximal tubule secretes many organic compounds:

- **Organic anions** (for example, para-aminohippurate or PAH, penicillins, urate, diuretics) through OAT1 and OAT3 (basolateral uptake) and MRP2/MRP4 and others (apical efflux).
- **Organic cations** (for example, creatinine partly, cimetidine, metformin, tetraethylammonium) through OCT2 (basolateral uptake) and MATE1/MATE2-K (apical efflux).
- **Efflux pumps** such as P-glycoprotein, which handle many drugs.

Because PAH is almost completely cleared in a single pass through the kidney, its clearance approximates **effective renal plasma flow**.

#### Handling of Proteins and Peptides

Small proteins and peptides that pass the filter are endocytosed through **megalin** and **cubilin**, then degraded in lysosomes. Defective proximal tubule endocytosis produces **low-molecular-weight (tubular) proteinuria**.

**Key Points**

- The proximal tubule is isosmotic, so the tubular fluid-to-plasma osmolarity ratio stays near 1.0.
- The tubular fluid-to-plasma inulin concentration ratio ($\mathrm{TF/P_{inulin}}$) rises along the tubule as water is removed; at the end of the proximal tubule it is about 3, meaning about two-thirds of filtered water has been reabsorbed.
- Fanconi syndrome is the generalized failure of proximal reabsorption (glucosuria, aminoaciduria, phosphaturia, bicarbonate wasting).

### Loop of Henle

The loop of Henle creates the medullary osmotic gradient and permits dilution and concentration of urine.

| Segment | Water permeability | Solute transport | Effect on tubular fluid |
| --- | --- | --- | --- |
| Thin descending limb | High (aquaporin-1) | Little active transport; some urea entry | Water leaves; fluid becomes hypertonic |
| Thin ascending limb | Very low | Passive NaCl exit (CLC-K1) | Fluid becomes less concentrated |
| Thick ascending limb | Essentially impermeable | Active NaCl reabsorption via NKCC2 | Fluid becomes hypotonic (about 100 to 150 mOsm/L at its end) |

#### Thick Ascending Limb Cell Transport

- NKCC2 on the apical membrane transports $\mathrm{Na^+}$, $\mathrm{K^+}$, and $2\mathrm{Cl^-}$ into the cell.
- ROMK channels recycle $\mathrm{K^+}$ back to the lumen, which keeps NKCC2 supplied with $\mathrm{K^+}$ and generates a **lumen-positive transepithelial potential** (about +10 mV).
- The lumen-positive potential drives **paracellular reabsorption** of $\mathrm{Na^+}$, $\mathrm{Ca^{2+}}$, and $\mathrm{Mg^{2+}}$ through claudin-16/19 pathways. The thick ascending limb reabsorbs about 25% of filtered $\mathrm{Na^+}$.
- Basolateral $\mathrm{Na^+/K^+}$-ATPase, ClC-Kb, and barttin complete the transcellular path.
- The **calcium-sensing receptor (CaSR)** on the basolateral membrane inhibits NKCC2 and ROMK activity when plasma calcium is high, promoting calcium excretion.

#### Countercurrent Multiplication

The "single effect" is the active transport of NaCl out of the water-impermeable thick ascending limb, which raises interstitial osmolarity by about 200 mOsm/L at any horizontal level relative to the tubular fluid. Countercurrent flow multiplies this local difference into a longitudinal gradient of about 300 mOsm/L at the corticomedullary junction to about 1200 mOsm/L at the papillary tip in humans.

```mermaid
flowchart TD
    A["Isotonic fluid enters descending limb: 300 mOsm/L"] --> B["Descending limb: water exits into hypertonic interstitium"]
    B --> C["Fluid reaches tip: up to 1200 mOsm/L"]
    C --> D["Ascending limb: NaCl pumped out without water"]
    D --> E["Interstitium becomes hypertonic; fluid leaving loop is hypotonic: about 100 mOsm/L"]
    E --> F["Hypertonic interstitium drives water out of descending limb and collecting duct"]
    F --> B
```

**Roles of other components**

- **Urea recycling**: ADH increases urea permeability of the inner medullary collecting duct (UT-A1, UT-A3). Urea enters the interstitium, contributes about half of the inner medullary osmolarity, and re-enters the thin limbs (via UT-A2), cycling within the medulla.
- **Vasa recta**: hairpin capillaries that act as a **countercurrent exchanger**, removing reabsorbed water and solute while preserving the gradient. Their low blood flow prevents washout.

**Key Points**

- Loop diuretics (furosemide, bumetanide) block NKCC2, abolishing the single effect and thus both dilution and concentration. They are strong natriuretics and also increase $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$ excretion.
- Mutations in NKCC2, ROMK, ClC-Kb, or barttin cause **Bartter syndrome** (salt wasting, hypokalemic metabolic alkalosis).

### Distal Convoluted Tubule and Connecting Tubule

#### Distal Convoluted Tubule (DCT)

- Water-impermeable and a continuation of the diluting segment.
- **NCC** ($\mathrm{Na^+/Cl^-}$ cotransporter) reabsorbs about 5 to 7% of filtered $\mathrm{Na^+}$. It is inhibited by **thiazide diuretics**.
- **$\mathrm{Ca^{2+}}$ reabsorption** occurs through apical TRPV5 channels, intracellular calbindin-D28k, and basolateral $\mathrm{Na^+/Ca^{2+}}$ exchanger (NCX1) and PMCA. PTH stimulates this route, and thiazides increase calcium reabsorption indirectly.
- **$\mathrm{Mg^{2+}}$ reabsorption** occurs through TRPM6/TRPM7.
- Mutations in NCC cause **Gitelman syndrome** (hypokalemia, hypomagnesemia, hypocalciuria). The WNK-SPAK/OSR1 kinase cascade regulates NCC activity, and mutations in WNK1/WNK4 cause familial hyperkalemic hypertension (Gordon syndrome).

#### Connecting Tubule (CNT) and Early Collecting Duct

- **ENaC** reabsorbs $\mathrm{Na^+}$ and is stimulated by aldosterone. It is blocked by amiloride and triamterene.
- $\mathrm{K^+}$ is secreted through ROMK and BK channels, driven by the lumen-negative potential generated by $\mathrm{Na^+}$ entry.
- The CNT contributes to $\mathrm{Ca^{2+}}$ reabsorption through TRPV5.

### Collecting Duct

The collecting duct determines the final composition and volume of urine. Its two principal cell types perform different tasks.

#### Principal Cells: $\mathrm{Na^+}$, $\mathrm{K^+}$, and Water

| Process | Mechanism | Regulator |
| --- | --- | --- |
| $\mathrm{Na^+}$ reabsorption | Apical ENaC; basolateral $\mathrm{Na^+/K^+}$-ATPase | Aldosterone (via mineralocorticoid receptor, SGK1) |
| $\mathrm{K^+}$ secretion | Apical ROMK and BK channels | Aldosterone, plasma $\mathrm{K^+}$, flow rate |
| Water reabsorption | Apical **aquaporin-2**; basolateral AQP3 and AQP4 | **ADH (vasopressin)** via $\mathrm{V_2}$ receptors |

#### ADH Signaling

```mermaid
flowchart TD
    A["High plasma osmolality or low blood volume"] --> B["Posterior pituitary releases ADH"]
    B --> C["ADH binds V2 receptor (basolateral, principal cell)"]
    C --> D["Gs protein activates adenylyl cyclase"]
    D --> E["cAMP rises; protein kinase A activated"]
    E --> F["AQP2 phosphorylated; vesicles fuse with apical membrane"]
    F --> G["Water permeability rises"]
    G --> H["Water moves into hypertonic interstitium: concentrated urine"]
```

Without ADH, the collecting duct is nearly impermeable to water, and urine can be as dilute as about 50 mOsm/L, with volumes up to roughly 15 to 20 L/day or more. With maximal ADH, urine reaches about 1200 mOsm/L in humans, and the daily obligatory volume falls to about 0.5 L.

#### Intercalated Cells: Acid-Base Balance

| Cell type | Apical transporters | Basolateral transporters | Net action |
| --- | --- | --- | --- |
| **Type A** | $\mathrm{H^+}$-ATPase, $\mathrm{H^+/K^+}$-ATPase | $\mathrm{Cl^-/HCO_3^-}$ exchanger (AE1) | Secretes $\mathrm{H^+}$, adds new $\mathrm{HCO_3^-}$ to blood |
| **Type B** | Pendrin ($\mathrm{Cl^-/HCO_3^-}$ exchanger) | $\mathrm{H^+}$-ATPase | Secretes $\mathrm{HCO_3^-}$ in alkalosis |

Secreted $\mathrm{H^+}$ is buffered in the lumen by phosphate ($\mathrm{HPO_4^{2-}}$, titratable acid) and by ammonia ($\mathrm{NH_3}$, forming $\mathrm{NH_4^+}$).

#### Medullary Collecting Duct: Urea

Vasopressin raises UT-A1 and UT-A3 activity in the inner medullary collecting duct, increasing urea entry into the medullary interstitium.

**Key Points**

- Aldosterone increases $\mathrm{Na^+}$ reabsorption and $\mathrm{K^+}$ and $\mathrm{H^+}$ secretion; excess aldosterone causes hypertension, hypokalemia, and metabolic alkalosis.
- Nephrogenic diabetes insipidus results from collecting duct resistance to ADH (for example, $V_2$ receptor or AQP2 mutations, lithium toxicity).
- Central diabetes insipidus reflects ADH deficiency.
- Potassium-sparing diuretics are ENaC blockers (amiloride, triamterene) or mineralocorticoid receptor antagonists (spironolactone, eplerenone).

### Dilution and Concentration of Urine

| Condition | ADH | Collecting duct water permeability | Urine osmolality | Urine volume |
| --- | --- | --- | --- | --- |
| Water diuresis (water load) | Low | Low | About 50 to 100 mOsm/L | Large |
| Antidiuresis (dehydration) | High | High | Up to about 1200 mOsm/L | Small |

#### Free Water Clearance

The **osmolar clearance** and **free water clearance** quantify the water handling:

$$C_{\mathrm{osm}} = \frac{U_{\mathrm{osm}} \cdot V}{P_{\mathrm{osm}}}$$



$$C_{\mathrm{H_2O}} = V - C_{\mathrm{osm}}$$

A positive $C_{\mathrm{H_2O}}$ indicates excretion of water in excess of solute (dilute urine); a negative value indicates water conservation (concentrated urine).

**Example (illustrative values)**

During water diuresis: $V = 10\ \mathrm{mL/min}$, $U_{\mathrm{osm}} = 100\ \mathrm{mOsm/L}$, and $P_{\mathrm{osm}} = 290\ \mathrm{mOsm/L}$.

$$C_{\mathrm{osm}} = \frac{100 \times 10}{290} = 3.45\ \mathrm{mL/min}$$



$$C_{\mathrm{H_2O}} = 10 - 3.45 = 6.55\ \mathrm{mL/min}$$

The positive value shows net loss of solute-free water.

### Renal Clearance

**Clearance** is the volume of plasma that is completely cleared of a substance per unit time:

$$C_x = \frac{U_x \cdot V}{P_x}$$

| Marker | Handling | What its clearance estimates |
| --- | --- | --- |
| **Inulin** | Freely filtered; neither reabsorbed nor secreted | GFR (reference standard) |
| **Creatinine** | Freely filtered; small amount secreted | GFR (slightly overestimates; used clinically) |
| **PAH** | Filtered and almost fully secreted | Effective renal plasma flow (about 600 to 650 mL/min) |
| **Glucose** (normoglycemia) | Filtered and fully reabsorbed | About 0 |
| **Urea** | Filtered, partly reabsorbed | Less than GFR |

The comparison of $C_x$ with GFR indicates net handling:

- $C_x < \mathrm{GFR}$: net reabsorption.
- $C_x = \mathrm{GFR}$: filtration only.
- $C_x > \mathrm{GFR}$: net secretion.

Clinically, GFR is commonly estimated from serum creatinine (or cystatin C) using equations such as CKD-EPI. [Inference] Equation performance varies across populations and clinical contexts.

#### Worked Example

```python
def clearance(u_conc: float, flow_ml_min: float, p_conc: float) -> float:
    """Clearance in mL/min."""
    return u_conc * flow_ml_min / p_conc

def filtered_load(gfr: float, p_conc: float) -> float:
    return gfr * p_conc

def fractional_excretion(u: float, v: float, gfr: float, p: float) -> float:
    return (u * v) / (gfr * p)

# Inulin: U = 30 mg/mL, V = 2 mL/min, P = 0.5 mg/mL
gfr = clearance(30, 2, 0.5)

# Glucose at normal plasma levels: urine essentially glucose-free
glucose_c = clearance(0, 2, 1.0)

# Urea: U = 10 mg/mL, V = 2 mL/min, P = 0.2 mg/mL
urea_c = clearance(10, 2, 0.2)

# Potassium: P = 4 mmol/L, U = 60 mmol/L, V = 2 mL/min, GFR = 120
fek = fractional_excretion(60, 2, 120, 4)

print(f"GFR (inulin clearance): {gfr:.0f} mL/min")
print(f"Glucose clearance: {glucose_c:.0f} mL/min")
print(f"Urea clearance: {urea_c:.0f} mL/min")
print(f"Fractional excretion of K+: {fek * 100:.1f}%")
```

**Output**



```
GFR (inulin clearance): 120 mL/min
Glucose clearance: 0 mL/min
Urea clearance: 100 mL/min
Fractional excretion of K+: 25.0%
```

Urea clearance (100 mL/min) is below the GFR (120 mL/min), indicating net reabsorption. The fractional excretion of $\mathrm{K^+}$ of 25% in this illustration is high, since in typical conditions most filtered potassium is reabsorbed upstream and the final excretion depends on collecting duct secretion; the example values are chosen for demonstration.

### Segment-by-Segment Summary

| Segment | Major reabsorption | Major secretion | Key transporters | Hormonal regulation | Drug targets |
| --- | --- | --- | --- | --- | --- |
| Proximal tubule | About 65% of $\mathrm{Na^+}$ and water; all glucose and amino acids; most $\mathrm{HCO_3^-}$ | Organic anions and cations, $\mathrm{H^+}$ | NHE3, SGLT2, SGLT1, AQP1, OATs, OCTs | Angiotensin II, PTH (phosphate), dopamine | SGLT2 inhibitors, carbonic anhydrase inhibitors (acetazolamide) |
| Thin descending limb | Water | Urea (entry) | AQP1, UT-A2 | None significant | None |
| Thin ascending limb | NaCl (passive) | None | CLC-K1 | None | None |
| Thick ascending limb | About 25% of $\mathrm{Na^+}$; $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$ | None significant | NKCC2, ROMK, claudins | CaSR, ADH (increases NKCC2 activity) | Loop diuretics |
| DCT | About 5 to 7% of $\mathrm{Na^+}$; $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$ | None significant | NCC, TRPV5, TRPM6 | PTH, aldosterone | Thiazides |
| CNT and collecting duct | About 3% of $\mathrm{Na^+}$ (variable); water; urea | $\mathrm{K^+}$, $\mathrm{H^+}$ | ENaC, ROMK, AQP2, H$^+$-ATPase | Aldosterone, ADH, ANP | Amiloride, spironolactone, vaptans |

### Integrated Regulation

#### Renin-Angiotensin-Aldosterone System (RAAS)

```mermaid
flowchart TD
    A["Low renal perfusion, low macula densa NaCl, sympathetic activity"] --> B["Juxtaglomerular cells release renin"]
    B --> C["Angiotensinogen to angiotensin I"]
    C --> D["ACE converts to angiotensin II"]
    D --> E1["Vasoconstriction; efferent arteriole constriction"]
    D --> E2["Stimulates proximal tubule Na+ reabsorption"]
    D --> E3["Adrenal cortex releases aldosterone"]
    D --> E4["Stimulates thirst and ADH release"]
    E3 --> F["ENaC activity rises; Na+ retention, K+ excretion"]
    F --> G["Blood volume and pressure restored"]
```

#### Natriuretic Systems

**Atrial natriuretic peptide (ANP)** and brain natriuretic peptide (BNP) are released in response to cardiac stretch. They dilate the afferent arteriole, raise $K_f$, inhibit renin and aldosterone release, and reduce collecting duct $\mathrm{Na^+}$ reabsorption, promoting natriuresis and diuresis.

#### Parathyroid Hormone and Vitamin D

PTH inhibits proximal phosphate reabsorption (phosphaturia), stimulates distal $\mathrm{Ca^{2+}}$ reabsorption, and stimulates $1\alpha$-hydroxylase in the proximal tubule to produce calcitriol (active vitamin D).

#### Hormonal Summary

| Hormone | Source | Main nephron targets | Net effect |
| --- | --- | --- | --- |
| ADH | Posterior pituitary | Collecting duct principal cells (AQP2, UT-A1) | Water retention, concentrated urine |
| Aldosterone | Adrenal zona glomerulosa | CNT and collecting duct ($\mathrm{Na^+}$, $\mathrm{K^+}$, $\mathrm{H^+}$) | Na$^+$ retention, K$^+$ excretion |
| Angiotensin II | Plasma (RAAS) | Proximal tubule, arterioles | Na$^+$ retention, GFR maintenance |
| ANP/BNP | Cardiac myocytes | Afferent arteriole, collecting duct | Natriuresis and diuresis |
| PTH | Parathyroid glands | Proximal tubule, TAL, DCT | Phosphaturia, Ca$^{2+}$ retention, calcitriol synthesis |
| FGF23 | Bone | Proximal tubule | Phosphaturia, lower calcitriol |
| Dopamine | Proximal tubule cells | Proximal tubule | Natriuresis |

### Acid-Base Regulation by the Nephron

The kidney regulates plasma pH by (1) reabsorbing filtered $\mathrm{HCO_3^-}$ and (2) generating new $\mathrm{HCO_3^-}$ by excreting acid.

- **Titratable acid**: secreted $\mathrm{H^+}$ buffered by filtered phosphate ($\mathrm{HPO_4^{2-} + H^+ \rightarrow H_2PO_4^-}$).
- **Ammonium excretion**: proximal tubule cells metabolize glutamine to $\mathrm{NH_4^+}$ and $\mathrm{HCO_3^-}$. $\mathrm{NH_4^+}$ is secreted (via NHE3 substituting $\mathrm{NH_4^+}$ for $\mathrm{H^+}$), concentrated in the medullary interstitium (reabsorbed by the thick ascending limb through NKCC2), and secreted into the collecting duct (as $\mathrm{NH_3}$ diffusion and $\mathrm{H^+}$ trapping, with Rhesus glycoproteins Rhbg and Rhcg). Ammonium production rises substantially in chronic acidosis, and this is the major adaptive route for acid excretion.

$$\text{Net acid excretion} = U_{\mathrm{NH_4^+}} V + U_{\mathrm{TA}} V - U_{\mathrm{HCO_3^-}} V$$

### Potassium Handling

| Segment | Process | Fraction of filtered $\mathrm{K^+}$ |
| --- | --- | --- |
| Proximal tubule | Reabsorption (largely paracellular) | About 65% |
| Thick ascending limb | Reabsorption through NKCC2 and paracellular routes | About 25% |
| Distal nephron | Variable secretion by principal cells and reabsorption by intercalated cells | Determines final excretion (typically about 10 to 15% of filtered load) |

Potassium secretion in the distal nephron increases with high plasma $\mathrm{K^+}$, aldosterone, high distal flow rate (for example during loop or thiazide diuretic use), and alkalosis. This explains why diuretics acting upstream of the collecting duct often cause hypokalemia.

### Nitrogenous Waste: Urea Handling

- Urea is freely filtered. About 50% is reabsorbed in the proximal tubule passively.
- Urea is secreted into the thin limbs from the interstitium via UT-A2, and reabsorbed in the inner medullary collecting duct under ADH control (UT-A1, UT-A3). This recycling raises inner medullary osmolarity.
- Excretion is about 40 to 60% of filtered load, depending on urine flow (higher at high flows).

### Experimental Methods

| Method | Measures | Application |
| --- | --- | --- |
| Clearance studies | GFR, RPF, transport rates | Whole-kidney function |
| Micropuncture | Fluid sampling from individual tubule segments | Segmental reabsorption, $\mathrm{TF/P}$ ratios |
| Microperfusion | Transport in isolated perfused tubules | Transporter kinetics, hormone effects |
| Patch clamp | Single-channel and whole-cell currents | ENaC, ROMK characterization |
| Knockout and knock-in models | Gene function | Transporter physiology (for example, AQP2, NCC) |
| Single-cell RNA sequencing | Segment- and cell-type-specific expression | Transporter distribution and disease mechanisms |

### Common Misconceptions

- **"The loop of Henle reabsorbs the most sodium."** The proximal tubule reabsorbs about 65%, and the thick ascending limb about 25%.
- **"Aquaporins in the loop make the loop concentrate urine directly."** The loop generates the gradient; ADH-regulated water reabsorption in the collecting duct concentrates the urine.
- **"The proximal tubule makes urine more concentrated."** It reabsorbs isosmotically, so osmolarity stays near plasma.
- **"Glucose is excreted whenever plasma glucose rises above normal."** Glucose appears in urine only when the filtered load exceeds the reabsorptive capacity, typically at plasma glucose above about 180 mg/dL.
- **"Diuretics act on all nephron segments equally."** Each class targets a specific transporter in one segment, and efficacy relates to the fraction of sodium reabsorbed there (loop diuretics are the most potent).
- **"Secretion only removes toxic compounds."** Secretion also regulates $\mathrm{K^+}$ and $\mathrm{H^+}$ balance.

**Key Points**

- Excretion of any substance equals filtration minus reabsorption plus secretion.
- The proximal tubule reabsorbs about 65% of filtered $\mathrm{Na^+}$ and water, all glucose and amino acids, and most bicarbonate, in an isosmotic manner.
- The loop of Henle (thick ascending limb) creates the medullary gradient through active NaCl reabsorption in a water-impermeable segment.
- The collecting duct sets final urine concentration through ADH-regulated aquaporin-2 insertion.
- Aldosterone and ADH regulate the distal nephron; RAAS, ANP, and PTH integrate renal handling with whole-body demand.
- Clearance measurements allow inference of filtration, reabsorption, and secretion without directly sampling tubular fluid.
- Segment-specific transporters are the targets of major diuretic classes and the sites of many inherited tubulopathies.

**Conclusion**

Nephron function emerges from the sequential, segment-specific actions of filtration, reabsorption, and secretion, all driven by the basolateral $\mathrm{Na^+/K^+}$-ATPase and organized by a specialized vascular and tubular architecture. This design lets the kidney process roughly 180 L of filtrate per day while excreting only about 1 to 2 L of urine with precisely adjusted volume, osmolarity, electrolytes, and pH.

**Related Topics**

- Mammalian kidney anatomy
- Countercurrent multiplication and the medullary gradient
- Antidiuretic hormone and aquaporin regulation
- Renin-angiotensin-aldosterone system
- Renal handling of calcium, magnesium, and phosphate
- Renal acid-base regulation and ammonium excretion
- Diuretic pharmacology
- Inherited tubulopathies (Bartter, Gitelman, Liddle syndromes)
- Chronic kidney disease and GFR estimation
## Filtration, Reabsorption and Secretion


### Overview

Urine formation in the mammalian nephron results from three sequential and partly overlapping processes:

1. **Glomerular filtration**: bulk movement of protein-free plasma ultrafiltrate from the glomerular capillaries into Bowman's space.
2. **Tubular reabsorption**: movement of water and solutes from the tubular lumen back into the peritubular capillary blood.
3. **Tubular secretion**: movement of solutes from the peritubular capillary blood (or the tubular cell interior) into the tubular lumen.

The net excretion of any substance $x$ is:

$$E_x = F_x - R_x + S_x$$

where $E_x$ is the excretion rate, $F_x$ is the filtered load, $R_x$ is the reabsorption rate, and $S_x$ is the secretion rate (all in mass per unit time). The filtered load is the product of the glomerular filtration rate (GFR) and the plasma concentration of freely filtered substance:

$$F_x = \mathrm{GFR} \cdot P_x$$

and the excretion rate is the product of urine concentration and urine flow:

$$E_x = U_x \cdot V$$

Values in this reference (flows, fractions, concentrations, pressures) are representative healthy adult human figures and vary with species, age, diet, hydration, hormonal state, and disease.

```mermaid
flowchart LR
    A["Afferent arteriole: plasma enters glomerulus"] --> B["Filtration: about 125 mL/min"]
    B --> C["Tubular fluid in nephron"]
    A --> D["Efferent arteriole to peritubular capillaries"]
    C -->|"Reabsorption: lumen to blood"| D
    D -->|"Secretion: blood to lumen"| C
    C --> E["Excreted urine: about 1 mL/min"]
```

### Order-of-Magnitude Daily Budget

| Quantity | Approximate value per day |
| --- | --- |
| Plasma filtered | About 180 L |
| Water reabsorbed | About 178.5 L (more than 99%) |
| Urine excreted | About 1 to 2 L |
| Filtered $\mathrm{Na^+}$ | About 25,000 mmol (about 600 g) |
| Excreted $\mathrm{Na^+}$ | About 100 to 200 mmol (varies with intake) |
| Filtered glucose | About 180 g |
| Excreted glucose | About 0 g (normoglycemia) |
| Filtered $\mathrm{HCO_3^-}$ | About 4,300 mmol |
| Excreted $\mathrm{HCO_3^-}$ | Nearly 0 mmol |

The very large filtered loads mean small fractional errors in reabsorption would produce large losses. For example, a 1% decrease in fractional water reabsorption would raise urine output by roughly 1.8 L/day.

### Part 1: Glomerular Filtration

#### The Filtration Barrier

Plasma passes through three layers in series on its way into Bowman's space:

| Layer | Key features | Selectivity contribution |
| --- | --- | --- |
| **Fenestrated endothelium** | Pores about 70 to 100 nm; negatively charged glycocalyx | Excludes cells; contributes charge selectivity |
| **Glomerular basement membrane (GBM)** | About 300 to 350 nm thick; type IV collagen ($\alpha3\alpha4\alpha5$), laminin-521, nidogen, heparan sulfate proteoglycans | Size and charge selectivity |
| **Podocyte slit diaphragm** | Slits about 30 to 40 nm wide; nephrin, NEPH1, podocin, CD2AP | Final size barrier |

Filtration is therefore **size-selective** and **charge-selective**. Neutral molecules with effective radius below about 1.8 nm (for example inulin, about 5 kDa, and glucose) are freely filtered. Filterability falls as radius increases and approaches zero near 4.2 nm. Polyanions of the same size filter less readily than neutral molecules or polycations because of electrostatic repulsion. Albumin (about 66 kDa, effective radius about 3.6 nm, net negative charge) is filtered only in very small amounts.

The **sieving coefficient** quantifies filterability:

$$\theta_x = \frac{C_{x,\mathrm{Bowman}}}{P_x}$$

with $\theta = 1$ for freely filtered solutes (water, ions, glucose, urea, creatinine, inulin) and $\theta$ approaching 0 for large proteins.

#### Starling Forces

Net ultrafiltration pressure across the glomerular capillary wall is:

$$P_{\mathrm{UF}} = P_{\mathrm{GC}} - P_{\mathrm{BS}} - \pi_{\mathrm{GC}}$$

and the filtration rate is:

$$\mathrm{SNGFR} = K_f \cdot P_{\mathrm{UF}}, \qquad \mathrm{GFR} = K_f \cdot P_{\mathrm{UF}} \ (\text{whole kidney})$$

| Force | Typical value | Direction |
| --- | --- | --- |
| $P_{\mathrm{GC}}$ (glomerular capillary hydrostatic pressure) | About 55 mmHg | Favors filtration |
| $P_{\mathrm{BS}}$ (Bowman's space hydrostatic pressure) | About 15 mmHg | Opposes |
| $\pi_{\mathrm{GC}}$ (glomerular capillary oncotic pressure) | About 25 to 35 mmHg, rising along the capillary | Opposes |
| $\pi_{\mathrm{BS}}$ (Bowman's space oncotic pressure) | About 0 | Negligible |

The glomerular capillary is unusual because $P_{\mathrm{GC}}$ stays nearly constant along its length (because the afferent-to-efferent resistance arrangement keeps pressure high), while $\pi_{\mathrm{GC}}$ rises as protein-free fluid is removed. In some species $P_{\mathrm{UF}}$ falls to zero before the end of the capillary (**filtration pressure equilibrium**), and in that case GFR is plasma-flow-limited rather than pressure-limited. The mean $\pi_{\mathrm{GC}}$ can be estimated from the plasma protein concentration entering the capillary and the filtration fraction.

**Example (illustrative values)**

With $P_{\mathrm{GC}} = 55$ mmHg, $P_{\mathrm{BS}} = 15$ mmHg, mean $\pi_{\mathrm{GC}} = 30$ mmHg, and whole-kidney $K_f \approx 12.5$ mL/min/mmHg:

$$P_{\mathrm{UF}} = 55 - 15 - 30 = 10\ \mathrm{mmHg}$$



$$\mathrm{GFR} = 12.5 \times 10 = 125\ \mathrm{mL/min}$$

#### Filtration Fraction

$$\mathrm{FF} = \frac{\mathrm{GFR}}{\mathrm{RPF}}$$

With RPF about 625 mL/min (renal blood flow about 1100 mL/min at hematocrit about 0.45), FF is about 0.20. Efferent arteriolar constriction raises FF and $P_{\mathrm{GC}}$ but also raises downstream peritubular oncotic pressure, a coupling that matters for reabsorption (see below).

#### Determinants and Regulation of GFR

| Change | Effect on $P_{\mathrm{GC}}$ | Effect on GFR |
| --- | --- | --- |
| Afferent arteriole constriction | Decreases | Decreases |
| Afferent arteriole dilation | Increases | Increases |
| Efferent arteriole constriction (mild to moderate) | Increases | Increases (RPF falls, FF rises) |
| Ureteral obstruction | $P_{\mathrm{BS}}$ increases | Decreases |
| Hypoproteinemia | $\pi_{\mathrm{GC}}$ decreases | Increases |
| Reduced $K_f$ (mesangial contraction, glomerular disease) | Not directly affected | Decreases |

Autoregulation (the myogenic response and tubuloglomerular feedback) keeps renal blood flow and GFR relatively stable at mean arterial pressures of about 80 to 180 mmHg. Angiotensin II, sympathetic nerves, atrial natriuretic peptide, and prostaglandins modulate afferent and efferent tone.

**Key Points**

- GFR is determined by Starling forces and by $K_f$; clinical measurement of GFR uses clearance of markers that are filtered but not handled by tubules.
- Proteinuria arises from damage to the charge or size barrier (for example, nephrin, podocin, or type IV collagen defects).
- The filtrate is protein-free but otherwise has plasma composition (with a small Gibbs-Donnan correction for charged ions).

### Part 2: Tubular Reabsorption

#### Transport Routes

```mermaid
flowchart TD
    L["Tubular lumen"] --> TC["Transcellular route: apical membrane, cytoplasm, basolateral membrane"]
    L --> PC["Paracellular route: tight junction between cells"]
    TC --> I["Interstitium"]
    PC --> I
    I --> PCAP["Peritubular capillary (Starling forces favor uptake)"]
```

- **Transcellular route**: requires apical and basolateral transporters. Active transport (the basolateral $\mathrm{Na^+/K^+}$-ATPase) establishes the gradients.
- **Paracellular route**: passive movement through tight junctions. Selectivity depends on the **claudin** isoforms present (claudin-2 is a cation- and water-permeable pore in the proximal tubule; claudin-16 and claudin-19 form a $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$ pathway in the thick ascending limb; claudin-4 and claudin-8 are tightening in the distal nephron).

The last step, uptake into the **peritubular capillary**, is governed by Starling forces: low hydrostatic pressure (after the efferent arteriole) and high oncotic pressure (because the filtration fraction concentrates plasma proteins) favor net uptake.

$$J_{\mathrm{uptake}} = K_{\mathrm{pc}}\left[(\pi_{\mathrm{pc}} - P_{\mathrm{pc}}) - (\pi_{\mathrm{int}} - P_{\mathrm{int}})\right]$$

**Glomerulotubular balance** describes the property that proximal reabsorption rises and falls with GFR so that a constant fraction (about 65%) of the filtered load is reabsorbed. Peritubular oncotic and hydrostatic forces, and luminal flow-dependent effects on transport, contribute. Volume expansion decreases peritubular oncotic pressure and raises hydrostatic pressure, reducing proximal reabsorption and promoting natriuresis.

#### Mechanisms of Reabsorption

| Mechanism | Energy | Example |
| --- | --- | --- |
| Primary active transport | ATP hydrolysis | $\mathrm{Na^+/K^+}$-ATPase; apical $\mathrm{H^+}$-ATPase; $\mathrm{H^+/K^+}$-ATPase |
| Secondary active transport (co-transport) | $\mathrm{Na^+}$ gradient | SGLT2, SGLT1, amino acid transporters, NKCC2, NCC |
| Secondary active transport (exchange) | $\mathrm{Na^+}$ or other gradient | NHE3 ($\mathrm{Na^+/H^+}$), pendrin, AE1 |
| Passive diffusion (solvent drag) | Electrochemical or osmotic gradient | Water, urea, $\mathrm{Cl^-}$, $\mathrm{K^+}$ following water |
| Channel-mediated | Electrochemical gradient | ENaC, ROMK, aquaporins, CLC-K |
| Receptor-mediated endocytosis | ATP-dependent | Megalin and cubilin for filtered proteins |

Sodium reabsorption is the central organizing process. The basolateral $\mathrm{Na^+/K^+}$-ATPase maintains low intracellular $\mathrm{Na^+}$, which powers apical co-transporters, and water follows by osmosis.

#### Tubular Maximum and Renal Threshold

Carrier-mediated reabsorption saturates at a **transport maximum**, $T_m$. When the filtered load exceeds $T_m$, the excess is excreted:

$$E_x = F_x - T_m \quad (F_x > T_m)$$

For glucose in healthy adults, $T_m$ is roughly 375 mg/min (about 2 mmol/min). The **renal threshold** is the plasma concentration at which a substance first appears in urine (about 180 mg/dL, or 10 mmol/L, for glucose). The threshold is below the value predicted from the average $T_m$ because nephrons differ in capacity and the transition is gradual, a phenomenon called **splay**.

**Example (illustrative values)**

Plasma glucose rises to 400 mg/dL (4 mg/mL) with GFR = 125 mL/min:

$$F_{\mathrm{glu}} = 125 \times 4 = 500\ \mathrm{mg/min}$$



$$E_{\mathrm{glu}} \approx 500 - 375 = 125\ \mathrm{mg/min}$$

This ignores splay, so actual excretion starts earlier and rises more gradually.

#### Gradient-Time-Limited Transport

Not every substance shows a $T_m$. Passively handled solutes (for example $\mathrm{Cl^-}$ in later segments and urea) are **gradient-time-limited**: their reabsorption depends on electrochemical gradient and transit time, so rates increase with concentration and decrease with fast tubular flow.

### Reabsorption by Segment

#### Proximal Tubule

The proximal tubule reabsorbs the bulk of filtered substances, and it does so **isosmotically** (tubular fluid osmolarity remains close to plasma).

| Substance | Fraction reabsorbed (approx.) | Main mechanism |
| --- | --- | --- |
| Water | About 65% | Aquaporin-1 (transcellular), paracellular routes, following solute |
| $\mathrm{Na^+}$ | About 65% | NHE3, SGLT, Na$^+$-amino acid carriers; basolateral $\mathrm{Na^+/K^+}$-ATPase |
| Glucose | About 100% | SGLT2 (S1, S2), SGLT1 (S3); basolateral GLUT2, GLUT1 |
| Amino acids | About 100% | Na$^+$-coupled carriers |
| $\mathrm{HCO_3^-}$ | About 80 to 90% | $\mathrm{H^+}$ secretion (NHE3), carbonic anhydrase IV (luminal) and II (cytosolic), basolateral NBCe1 |
| $\mathrm{Cl^-}$ | About 60 to 65% | Paracellular (driven by a lumen-positive potential in late segments); $\mathrm{Cl^-}$/base exchange |
| $\mathrm{K^+}$ | About 65 to 70% | Largely paracellular, solvent drag |
| Phosphate | About 80 to 85% | NaPi-IIa/IIc, regulated by PTH and FGF23 |
| Urea | About 50% | Passive, follows water |
| Small proteins and peptides | Nearly 100% | Megalin-cubilin endocytosis, lysosomal degradation |

Along the early proximal tubule, $\mathrm{Na^+}$ is reabsorbed with glucose, amino acids, and $\mathrm{HCO_3^-}$, leaving a luminal fluid enriched in $\mathrm{Cl^-}$. In the later proximal tubule, the rising luminal $\mathrm{Cl^-}$ concentration drives paracellular and transcellular $\mathrm{Cl^-}$ reabsorption, and a lumen-positive potential favors paracellular $\mathrm{Na^+}$ movement.

The **tubular fluid-to-plasma inulin ratio** reflects water removal:

$$\frac{\mathrm{TF}}{P_{\mathrm{inulin}}} = \frac{\mathrm{GFR}}{\text{Tubular flow at that point}}$$

At the end of the proximal tubule $\mathrm{TF/P_{inulin}} \approx 3$, so about two-thirds of filtered water has been reabsorbed. The fraction of filtered water remaining at any point is $1/(\mathrm{TF/P})_{\mathrm{inulin}}$.

#### Loop of Henle

| Segment | Water permeability | Principal reabsorptive process |
| --- | --- | --- |
| Thin descending limb | High (AQP1) | Water leaves passively into hypertonic interstitium |
| Thin ascending limb | Very low | Passive NaCl efflux (CLC-K1) |
| Thick ascending limb | Essentially impermeable | Active NaCl via NKCC2 (about 25% of filtered $\mathrm{Na^+}$); paracellular $\mathrm{Ca^{2+}}$, $\mathrm{Mg^{2+}}$, $\mathrm{Na^+}$ via lumen-positive potential |

Transport in the water-impermeable thick ascending limb produces the "single effect" that, through countercurrent multiplication, builds the medullary osmotic gradient from about 300 mOsm/L at the corticomedullary junction to about 1200 mOsm/L at the papillary tip. Fluid leaving the loop is hypotonic (about 100 mOsm/L).

#### Distal Convoluted Tubule and Connecting Tubule

- **NCC** (thiazide-sensitive $\mathrm{Na^+/Cl^-}$ cotransporter) reabsorbs about 5 to 7% of filtered $\mathrm{Na^+}$.
- **$\mathrm{Ca^{2+}}$** is reabsorbed transcellularly via TRPV5, calbindin-D28k, NCX1, and PMCA; PTH increases this route.
- **$\mathrm{Mg^{2+}}$** is reabsorbed via TRPM6/TRPM7.
- **ENaC** in the connecting tubule reabsorbs $\mathrm{Na^+}$ and is aldosterone-regulated.

#### Collecting Duct

| Cell type | Reabsorptive function |
| --- | --- |
| Principal cell | $\mathrm{Na^+}$ via ENaC; water via apical AQP2 (ADH-regulated) and basolateral AQP3/AQP4 |
| Type A intercalated cell | $\mathrm{HCO_3^-}$ and $\mathrm{K^+}$ (via $\mathrm{H^+/K^+}$-ATPase) |
| Inner medullary collecting duct | Urea via UT-A1 and UT-A3 (ADH-stimulated) |

The collecting duct reabsorbs about 3% of the filtered $\mathrm{Na^+}$ and a variable (ADH-dependent) fraction of the remaining water. Without ADH, the duct is nearly water-impermeable, and the urine can be as dilute as about 50 mOsm/L. With maximal ADH the urine can reach about 1200 mOsm/L.

### Part 3: Tubular Secretion

Secretion adds solutes to the filtrate beyond what filtration delivers. Its main purposes are rapid clearance of substances that are protein-bound (and therefore poorly filtered), fine regulation of $\mathrm{K^+}$ and $\mathrm{H^+}$, and removal of xenobiotics.

#### Organic Anion and Cation Secretion in the Proximal Tubule

```mermaid
flowchart LR
    subgraph Blood
        A1["Organic anion (e.g., PAH, penicillin)"]
        C1["Organic cation (e.g., cimetidine, metformin)"]
    end
    subgraph Proximal tubule cell
        A2["OAT1 / OAT3: exchange with alpha-ketoglutarate"]
        C2["OCT2: uptake driven by membrane potential"]
    end
    subgraph Lumen
        A3["MRP2 / MRP4 / OAT4 efflux"]
        C3["MATE1 / MATE2-K: exchange with H+"]
    end
    A1 --> A2 --> A3
    C1 --> C2 --> C3
```

| Class | Examples | Basolateral uptake | Apical efflux |
| --- | --- | --- | --- |
| Organic anions | PAH, urate, penicillins, loop diuretics, thiazides, NSAIDs | OAT1, OAT3 (exchange for $\alpha$-ketoglutarate; the $\alpha$-ketoglutarate gradient is maintained by $\mathrm{Na^+}$-dicarboxylate co-transport) | MRP2, MRP4, OAT4, NPT1 |
| Organic cations | Creatinine (partly), cimetidine, metformin, quinidine, dopamine | OCT2 (potential-driven) | MATE1, MATE2-K ($\mathrm{H^+}$ exchange), OCTN |
| Large lipophilic compounds | Digoxin, many drugs | Various | P-glycoprotein (MDR1) |

Because the transporters are saturable and shared, **competition** between substrates occurs. Probenecid inhibits OAT1/OAT3, which raises penicillin plasma levels; cimetidine and trimethoprim inhibit organic cation secretion and raise plasma creatinine without reducing true GFR. Secretory capacity is also subject to a $T_m$.

#### Potassium Secretion in the Distal Nephron

The principal cell secretes $\mathrm{K^+}$ through apical **ROMK** and **BK** (flow-activated) channels, driven by the basolateral $\mathrm{Na^+/K^+}$-ATPase (which loads the cell with $\mathrm{K^+}$) and by the **lumen-negative transepithelial potential** created by electrogenic ENaC-mediated $\mathrm{Na^+}$ entry.

| Factor | Effect on $\mathrm{K^+}$ secretion | Mechanism |
| --- | --- | --- |
| High plasma $\mathrm{K^+}$ | Increases | Direct stimulation of basolateral pump; aldosterone release |
| Aldosterone | Increases | Increases ENaC, ROMK, and pump activity |
| High distal flow rate | Increases | Keeps luminal $\mathrm{K^+}$ low; activates BK channels |
| Alkalosis | Increases | Higher intracellular pH favors ROMK activity |
| Acidosis | Decreases (acute) | Inhibits ROMK and pump |
| ENaC blockers (amiloride) | Decreases | Reduce lumen-negative potential |

This explains why loop and thiazide diuretics, which increase delivery of $\mathrm{Na^+}$ and fluid to the collecting duct, tend to cause hypokalemia.

#### Hydrogen Ion Secretion and Acid-Base Handling

- **Proximal tubule**: NHE3 secretes $\mathrm{H^+}$, enabling $\mathrm{HCO_3^-}$ reabsorption.
- **Type A intercalated cells**: apical $\mathrm{H^+}$-ATPase and $\mathrm{H^+/K^+}$-ATPase secrete $\mathrm{H^+}$ against steep gradients (urine pH can fall to about 4.5), and basolateral AE1 returns $\mathrm{HCO_3^-}$ to blood.
- **Type B intercalated cells**: apical pendrin secretes $\mathrm{HCO_3^-}$ during alkalosis.

Secreted $\mathrm{H^+}$ is excreted as **titratable acid** (for example $\mathrm{H_2PO_4^-}$, from $\mathrm{HPO_4^{2-}}$ buffering) or as **ammonium** ($\mathrm{NH_4^+}$, formed from glutamine metabolism in proximal cells). Ammonium excretion is the major adaptive response to chronic acid loads.

$$\text{Net acid excretion} = U_{\mathrm{NH_4^+}} V + U_{\mathrm{TA}} V - U_{\mathrm{HCO_3^-}} V$$

#### Urea and Ammonia

- **Urea** is secreted into the thin descending limb from the medullary interstitium (UT-A2), as part of urea recycling.
- **Ammonia** is produced in proximal cells, secreted as $\mathrm{NH_4^+}$ via NHE3, reabsorbed in the thick ascending limb through NKCC2 (substituting for $\mathrm{K^+}$), concentrated in the medullary interstitium, and secreted into the collecting duct by Rhbg and Rhcg transport plus $\mathrm{H^+}$ trapping.

### Comparing Handling Patterns: Clearance Analysis

**Clearance** is the plasma volume completely cleared of a substance per unit time:

$$C_x = \frac{U_x \cdot V}{P_x}$$

Comparison with GFR (the clearance of inulin) reveals net handling.

| Relationship | Interpretation | Examples |
| --- | --- | --- |
| $C_x = \mathrm{GFR}$ | Filtered only | Inulin |
| $C_x < \mathrm{GFR}$ | Net reabsorption | Urea, sodium, glucose (normally $C = 0$) |
| $C_x > \mathrm{GFR}$ | Net secretion | PAH, some drugs, $\mathrm{K^+}$ at high secretion |

```mermaid
flowchart TD
    A["Compare excretion to filtered load"] --> B{"E = F ?"}
    B -->|"Yes"| C["Filtered only (inulin)"]
    B -->|"E < F"| D["Net reabsorption (Na+, glucose, urea, water)"]
    B -->|"E > F"| E["Net secretion (PAH, organic anions and cations)"]
```

| Marker | Handling | Interpretation of clearance |
| --- | --- | --- |
| Inulin | Freely filtered, neither reabsorbed nor secreted | GFR (gold standard) |
| Creatinine | Freely filtered, small proximal secretion | Slightly exceeds GFR (about 10 to 20% in healthy adults) |
| Cystatin C | Filtered, reabsorbed and catabolized in proximal tubule | Used to estimate GFR from plasma levels |
| PAH | Filtered and nearly completely secreted at low concentrations | Effective renal plasma flow (about 600 to 650 mL/min) |
| Glucose | Filtered and fully reabsorbed at normal levels | About 0 mL/min |

**Fractional excretion** expresses what fraction of the filtered load appears in urine:

$$\mathrm{FE}_x = \frac{U_x \cdot V}{\mathrm{GFR} \cdot P_x} = \frac{C_x}{\mathrm{GFR}} = \frac{U_x / P_x}{U_{\mathrm{cr}} / P_{\mathrm{cr}}}$$

The last form uses creatinine as the GFR marker, so no timed urine collection is required.

### Worked Example: Segmental and Whole-Nephron Analysis

```python
def clearance(u: float, v: float, p: float) -> float:
    """Clearance (mL/min): U (conc.) x V (mL/min) / P (conc., same units as U)."""
    return u * v / p

def filtered_load(gfr: float, p: float) -> float:
    return gfr * p

def fractional_excretion(u: float, v: float, gfr: float, p: float) -> float:
    return (u * v) / (gfr * p)

def tf_p_to_fraction_remaining(tf_p_inulin: float) -> float:
    """Fraction of filtered water remaining at a tubular point."""
    return 1.0 / tf_p_inulin

# Inulin: U = 30 mg/mL, V = 2 mL/min, P = 0.5 mg/mL
gfr = clearance(30, 2, 0.5)

# Sodium: P = 140 mmol/L, U = 100 mmol/L, V = 1 mL/min
na_filtered = filtered_load(gfr, 140)          # umol/min (mL/min x mmol/L)
na_excreted = 100 * 1                          # umol/min
fe_na = fractional_excretion(100, 1, gfr, 140)

# PAH: P = 0.01 mg/mL, U = 6.5 mg/mL, V = 1 mL/min (low plasma conc., assumed near-complete extraction)
erpf = clearance(6.5, 1, 0.01)

# Water remaining at end of proximal tubule when TF/P inulin = 3
frac_water = tf_p_to_fraction_remaining(3.0)

# Glucose above renal threshold: P = 4 mg/mL, Tm = 375 mg/min
glu_filtered = filtered_load(gfr, 4)           # GFR here is 120 mL/min, so F = 480 mg/min
glu_excreted = max(glu_filtered - 375, 0)

print(f"GFR (inulin clearance): {gfr:.0f} mL/min")
print(f"Na+ filtered: {na_filtered:.0f} umol/min; excreted: {na_excreted:.0f} umol/min")
print(f"Fractional Na+ excretion: {fe_na * 100:.2f}%")
print(f"Effective renal plasma flow (PAH): {erpf:.0f} mL/min")
print(f"Filtered water remaining at end of proximal tubule: {frac_water * 100:.0f}%")
print(f"Glucose filtered: {glu_filtered:.0f} mg/min; excreted: {glu_excreted:.0f} mg/min")
```

**Output**



```
GFR (inulin clearance): 120 mL/min
Na+ filtered: 16800 umol/min; excreted: 100 umol/min
Fractional Na+ excretion: 0.60%
Effective renal plasma flow (PAH): 650 mL/min
Filtered water remaining at end of proximal tubule: 33%
Glucose filtered: 480 mg/min; excreted: 105 mg/min
```

The sodium result shows that about 99.4% of the filtered load is reabsorbed. The PAH result approximates effective renal plasma flow because PAH is both filtered and secreted. The glucose result is a simplified illustration that ignores splay.

### Hormonal and Neural Control of Reabsorption and Secretion

| Regulator | Site of action | Effect |
| --- | --- | --- |
| **Angiotensin II** | Proximal tubule (NHE3), arterioles, adrenal | Increases $\mathrm{Na^+}$ and $\mathrm{HCO_3^-}$ reabsorption; stimulates aldosterone |
| **Aldosterone** | Connecting tubule and collecting duct principal cells | Increases ENaC, ROMK, and pump activity; $\mathrm{Na^+}$ retention, $\mathrm{K^+}$ and $\mathrm{H^+}$ excretion |
| **ADH (vasopressin)** | Collecting duct ($\mathrm{V_2}$ receptor), thick ascending limb | Inserts AQP2; raises UT-A1 permeability; increases NKCC2 activity |
| **ANP and BNP** | Collecting duct, arterioles | Inhibit ENaC; promote natriuresis and diuresis |
| **PTH** | Proximal tubule, thick ascending limb, DCT | Decreases phosphate reabsorption; increases $\mathrm{Ca^{2+}}$ reabsorption |
| **FGF23** | Proximal tubule | Decreases phosphate reabsorption |
| **Sympathetic nerves** | Proximal tubule, juxtaglomerular cells | Increase $\mathrm{Na^+}$ reabsorption; stimulate renin |
| **Dopamine** | Proximal tubule | Inhibits NHE3 and $\mathrm{Na^+/K^+}$-ATPase; natriuresis |
| **Insulin** | Proximal and distal tubule | Promotes $\mathrm{Na^+}$ retention |

### Pharmacological Correlates

| Drug class | Target | Segment | Main effect |
| --- | --- | --- | --- |
| Carbonic anhydrase inhibitors (acetazolamide) | Carbonic anhydrase | Proximal tubule | $\mathrm{HCO_3^-}$ diuresis |
| SGLT2 inhibitors (empagliflozin, dapagliflozin) | SGLT2 | Proximal tubule | Glucosuria, mild natriuresis |
| Loop diuretics (furosemide, bumetanide) | NKCC2 | Thick ascending limb | Strong natriuresis, increased $\mathrm{Ca^{2+}}$ and $\mathrm{Mg^{2+}}$ loss; reach lumen by OAT-mediated proximal secretion |
| Thiazides | NCC | DCT | Moderate natriuresis, decreased $\mathrm{Ca^{2+}}$ excretion |
| ENaC blockers (amiloride, triamterene) | ENaC | CNT and collecting duct | $\mathrm{K^+}$-sparing diuresis |
| Mineralocorticoid antagonists (spironolactone, eplerenone) | Mineralocorticoid receptor | Collecting duct | $\mathrm{K^+}$-sparing diuresis |
| Vaptans (tolvaptan) | $\mathrm{V_2}$ receptor | Collecting duct | Aquaresis (free water excretion) |
| Probenecid | OAT1/OAT3 | Proximal tubule | Reduces organic anion secretion |

Loop and thiazide diuretics need to be secreted into the proximal tubule lumen by organic anion transporters in order to reach their luminal target, a clear example of how secretion is required for drug action.

### Clinical and Pathophysiological Correlates

| Condition | Defective process | Features |
| --- | --- | --- |
| Nephrotic syndrome | Filtration barrier (podocyte, GBM) | Heavy proteinuria, edema, hypoalbuminemia |
| Alport syndrome | Type IV collagen ($\alpha3\alpha4\alpha5$) | Hematuria, progressive renal failure, hearing loss |
| Renal glucosuria | SGLT2 mutation (*SLC5A2*) | Glucosuria at normal plasma glucose |
| Diabetes mellitus (uncontrolled) | Filtered load exceeds $T_m$ | Glucosuria, osmotic diuresis |
| Fanconi syndrome | Generalized proximal reabsorption defect | Glucosuria, aminoaciduria, phosphaturia, bicarbonate wasting |
| Bartter syndrome | NKCC2, ROMK, ClC-Kb, or barttin | Salt wasting, hypokalemic alkalosis |
| Gitelman syndrome | NCC | Hypokalemia, hypomagnesemia, hypocalciuria |
| Liddle syndrome | Overactive ENaC | Hypertension, hypokalemia |
| Nephrogenic diabetes insipidus | $\mathrm{V_2}$ receptor or AQP2 | Dilute polyuria despite high ADH |
| Renal tubular acidosis (distal, type 1) | Intercalated cell $\mathrm{H^+}$ secretion | Non-anion-gap acidosis, high urine pH |
| Gout and uric acid disorders | URAT1 and other urate transporters | Hyperuricemia or uricosuria |

### Common Misconceptions

- **"Filtration, reabsorption, and secretion happen in separate, strictly sequential compartments."** They overlap spatially. For example, secretion of organic anions and reabsorption of sodium occur in the same proximal tubule cells at the same time.
- **"Secretion only removes toxins."** It also adjusts $\mathrm{K^+}$ and $\mathrm{H^+}$ balance, and delivers diuretics to their targets.
- **"Glucose appears in urine as soon as plasma glucose exceeds the normal fasting value."** Glucosuria begins only when the filtered load exceeds the reabsorptive capacity, at about 180 mg/dL plasma glucose in many adults.
- **"Reabsorption is entirely active."** Much of water, $\mathrm{Cl^-}$, urea, and $\mathrm{K^+}$ reabsorption is passive, though it ultimately depends on the energy invested in $\mathrm{Na^+}$ transport.
- **"The creatinine clearance equals the GFR."** Creatinine is partly secreted by the proximal tubule, so its clearance slightly overestimates GFR.
- **"Isosmotic reabsorption in the proximal tubule means no concentration change."** Osmolarity stays near plasma, but concentrations of individual solutes change greatly (glucose and amino acids fall to near zero, while $\mathrm{TF/P_{inulin}}$ rises to about 3).

**Key Points**

- Excretion equals filtration minus reabsorption plus secretion, so each substance has a characteristic net handling pattern.
- The glomerular filtration barrier is both size- and charge-selective, and GFR is the product of $K_f$ and net ultrafiltration pressure, governed by Starling forces.
- Reabsorption is driven primarily by the basolateral $\mathrm{Na^+/K^+}$-ATPase, with secondary active transport, channels, and passive paracellular movement doing the rest.
- Carrier-mediated transport is saturable (transport maximum, renal threshold, splay), whereas gradient-time-limited transport scales with concentration and flow.
- Secretion in the proximal tubule clears organic anions and cations (OAT, OCT, MRP, MATE, P-glycoprotein), and secretion in the distal nephron regulates $\mathrm{K^+}$ and $\mathrm{H^+}$.
- Clearance and fractional excretion allow inference of net tubular handling without sampling tubular fluid.
- Segment-specific transporters are the targets of the major diuretic classes and are mutated in many inherited tubulopathies.

**Conclusion**

Filtration, reabsorption, and secretion together determine what the kidney retains and what it excretes. Ultrafiltration provides an unselective starting pool of about 180 L/day, the tubules reclaim more than 99% of the water and nearly all valuable solutes through energy-dependent and gradient-driven mechanisms, and secretion adds substances that are poorly filtered or that need precise adjustment. The balance of these three processes, regulated by hormones, neural input, and local feedback, sets the volume, osmolarity, electrolyte composition, and pH of the urine and thereby of the body fluids.

**Related Topics**

- Glomerular filtration barrier and podocyte biology
- Countercurrent multiplication and the medullary gradient
- Renal handling of sodium, potassium, calcium, magnesium, and phosphate
- Renal acid-base regulation and ammonium excretion
- Antidiuretic hormone and aquaporin regulation
- Renin-angiotensin-aldosterone system
- Renal drug handling and transporter-mediated drug interactions
- Diuretic pharmacology
- GFR estimation and clinical assessment of kidney function
- Inherited tubulopathies
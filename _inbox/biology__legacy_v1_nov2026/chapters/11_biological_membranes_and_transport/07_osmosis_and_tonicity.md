## Osmosis and Tonicity


### Overview

**Osmosis** is the net movement of water across a selectively permeable membrane from a region of higher water chemical potential (lower effective solute concentration) to a region of lower water chemical potential (higher effective solute concentration). It is a passive process: it requires no metabolic energy, and the driving force is the difference in water chemical potential across the membrane.

**Tonicity** is the effect of an extracellular solution on the volume of a cell at steady state. It is determined only by **effective osmoles**, meaning solutes that cannot cross the cell membrane (or cross it very slowly). Tonicity is therefore a property of a solution *relative to a specific cell type*, whereas **osmolarity** and **osmolality** are colligative properties of a solution that count all dissolved particles regardless of membrane permeability.

Because biological membranes are only partially permeable, and because water also crosses them through aquaporins, osmosis governs cell volume, turgor in plants and bacteria, renal concentration of urine, fluid exchange across capillaries, and the design of intravenous fluids and culture media.

**Key Points**

- Osmosis is the diffusion of water across a semipermeable membrane, driven by differences in water potential.
- Osmolarity counts all solute particles, while tonicity counts only membrane-impermeant (effective) solutes and predicts cell volume change.
- Animal cells swell in hypotonic solutions and shrink in hypertonic solutions. Walled cells (plants, fungi, bacteria) develop turgor pressure instead of bursting.
- A solution can be isosmotic yet hypotonic (for example, isosmotic urea for red blood cells).
- Cells regulate volume through ion transport, organic osmolyte accumulation, and aquaporin control.

---

### Thermodynamic Basis

#### Chemical Potential of Water

The chemical potential of water in solution is:

$$\mu_w = \mu_w^0 + RT\ln a_w + V_w P$$

where $a_w$ is the activity of water, $V_w$ is the partial molar volume of water (about 18 cm³/mol), and $P$ is the hydrostatic pressure. In dilute solutions, $a_w \approx x_w$, the mole fraction of water. Adding solute lowers $x_w$ and therefore lowers $\mu_w$. At equilibrium across a membrane permeable only to water, $\mu_w$ is equal on both sides, so a pressure difference develops to compensate for the activity difference.

#### Osmotic Pressure

The **osmotic pressure** $\Pi$ is the hydrostatic pressure that must be applied to the solution side to stop net water inflow across a membrane that is permeable only to water. For dilute ideal solutions, the **van 't Hoff equation** applies:

$$\Pi = i\,C\,RT$$

where $i$ is the van 't Hoff factor (particles per formula unit, ideal case), $C$ is molar concentration, $R = 0.08206\ \text{L·atm/(mol·K)}$, and $T$ is absolute temperature. For a mixture of solutes:

$$\Pi = RT\sum_j \phi_j\, i_j\, C_j$$

where $\phi_j$ is the **osmotic coefficient** accounting for non-ideal behavior (for example, $\phi \approx 0.93$ for NaCl at physiological concentration).

**Example: Osmotic pressure of 0.9% NaCl at 37 °C**

0.9% (w/v) NaCl is 9 g/L, and with a molar mass of 58.44 g/mol the concentration is about 0.154 M. Treating NaCl as fully dissociated ($i = 2$) and ideal:

$$\Pi = (2)(0.154\ \text{mol/L})(0.08206\ \text{L·atm/(mol·K)})(310\ \text{K}) \approx 7.8\ \text{atm}$$

This corresponds to roughly 5900 mmHg. Using the osmotic coefficient $\phi \approx 0.93$ lowers the value to about 7.3 atm. For comparison, typical mammalian plasma osmolality is about 275–295 mOsm/kg, equivalent to roughly 7 atm.

#### Osmolarity vs Osmolality

| Quantity | Definition | Units | Notes |
| --- | --- | --- | --- |
| Osmolarity | Osmoles of solute per liter of solution | Osm/L | Depends on temperature, since volume changes |
| Osmolality | Osmoles of solute per kilogram of solvent | Osm/kg | Independent of temperature, preferred in clinical measurement |
| Osmole | Moles of osmotically active particles | Osm | $\text{Osm} = i \times \text{mol}$ |

For dilute aqueous solutions, osmolarity and osmolality are numerically close.

#### Water Potential in Plants

Plant physiologists use **water potential** $\Psi_w$ (units of pressure, MPa):

$$\Psi_w = \Psi_s + \Psi_p + \Psi_g + \Psi_m$$

where $\Psi_s$ is the **solute (osmotic) potential** (always $\le 0$, equal to $-\Pi$), $\Psi_p$ is the **pressure potential** (turgor, positive in turgid cells), $\Psi_g$ is the gravitational component (important for tall trees), and $\Psi_m$ is the matric potential (important in soils and dry seeds). Water moves from higher (less negative) to lower (more negative) $\Psi_w$. Pure water at atmospheric pressure has $\Psi_w = 0$.

For a plant cell at full turgor, $\Psi_w = 0$ and $\Psi_p = -\Psi_s$. At **incipient plasmolysis** (the point at which the protoplast just begins to pull away from the wall), $\Psi_p = 0$ and $\Psi_w = \Psi_s$.

---

### Osmosis Across Membranes

#### Water Pathways

Water crosses membranes through two routes:

1. **Simple diffusion through the lipid bilayer.** Measurable but relatively slow, with an activation energy of roughly 10–15 kcal/mol.
2. **Aquaporins (AQPs).** Channel proteins that conduct water in single file at about $10^9$ molecules per second per monomer, with an activation energy of about 4–5 kcal/mol. Representative isoforms include AQP1 (red cells, proximal tubule), AQP2 (renal collecting duct, vasopressin regulated), AQP4 (astrocyte endfeet), and plant plasma membrane intrinsic proteins (PIPs) and tonoplast intrinsic proteins (TIPs). Orthodox aquaporins exclude protons and ions, while aquaglyceroporins (such as AQP3 and AQP7) also conduct glycerol and urea.

#### Quantitative Description of Water Flux

The volume flux of water across a membrane is described by the **Starling–Kedem–Katchalsky** relation:

$$J_v = L_p\left(\Delta P - \sigma\,\Delta\Pi\right)$$

where $J_v$ is volume flux per unit area, $L_p$ is the **hydraulic conductivity** (also called filtration coefficient), $\Delta P$ is the hydrostatic pressure difference, $\Delta\Pi$ is the osmotic pressure difference, and $\sigma$ is the **reflection coefficient**.

| $\sigma$ value | Meaning |
| --- | --- |
| 1 | Solute is completely reflected (impermeant), producing its full osmotic effect |
| Between 0 and 1 | Solute partially permeates, producing a reduced effective osmotic pressure |
| 0 | Solute crosses as easily as water, producing no sustained osmotic effect |

The **osmotic water permeability coefficient** $P_f$ (cm/s) is defined by the volume flow across area $A$ in response to a concentration difference of osmoles $\Delta C_{osm}$:

$$\frac{dV}{dt} = P_f\,A\,V_w\,\Delta C_{osm}$$

The relation between $P_f$ and $L_p$ is:

$$L_p = \frac{P_f\,V_w}{RT}$$

The **diffusive permeability** $P_d$ is measured with isotopic water (such as $\text{D}_2\text{O}$ or tritiated water) and reflects single-file exchange. The ratio $P_f/P_d$ is approximately 1 for the lipid bilayer and exceeds 1 for single-file aquaporin pores, with values often reported near the number of water molecules in the single-file region (about 12–13 for AQP1 in some analyses) [Inference: depends on the model and measurement].

#### Why Water Moves: A Mechanistic View

Two descriptions are used and both are consistent with thermodynamics:

- **Water-potential view.** Water moves down its chemical potential gradient. Adding solute reduces $a_w$, so water enters the compartment with more solute.
- **Pressure view.** The solute cannot cross the membrane, so it effectively produces a momentum exchange with the membrane and a pressure drop in the solution adjacent to the membrane, drawing water in. The osmotic pressure is the compensating force required to prevent this flow.

Osmosis is not driven by solutes "attracting" water in the sense of a specific attraction. The effect is entropic and colligative: it depends on the number of particles, not on their chemical identity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Osmosis Across a Semipermeable Membrane (svg_diagram)</title>
<text x="360" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="currentColor">Osmosis Across a Semipermeable Membrane (svg_diagram)</text>
<text x="160" y="48" font-size="12" text-anchor="middle" fill="currentColor">Initial state</text>
<text x="540" y="48" font-size="12" text-anchor="middle" fill="currentColor">Equilibrium</text>
<rect x="60" y="70" width="200" height="190" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="160" y1="70" x2="160" y2="260" stroke="#7b5ea7" stroke-width="4" stroke-dasharray="8,4" />
<rect x="62" y="130" width="96" height="128" fill="#cfe3f7" />
<rect x="162" y="130" width="96" height="128" fill="#a9cdf0" />
<g fill="#c62828"><circle cx="190" cy="170" r="5" /><circle cx="220" cy="200" r="5" /><circle cx="200" cy="230" r="5" /><circle cx="235" cy="165" r="5" /><circle cx="245" cy="225" r="5" /><circle cx="180" cy="205" r="5" /></g>
<text x="110" y="280" font-size="11" text-anchor="middle" fill="currentColor">Water (low solute)</text>
<text x="210" y="280" font-size="11" text-anchor="middle" fill="currentColor">High solute</text>
<path d="M130 100 L195 100" stroke="#1565c0" stroke-width="3" fill="none" />
<polyline points="185,92 197,100 185,108" stroke="#1565c0" stroke-width="3" fill="none" />
<text x="165" y="92" font-size="11" text-anchor="middle" fill="currentColor">Net water flow</text>
<rect x="440" y="70" width="200" height="190" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="540" y1="70" x2="540" y2="260" stroke="#7b5ea7" stroke-width="4" stroke-dasharray="8,4" />
<rect x="442" y="165" width="96" height="93" fill="#cfe3f7" />
<rect x="542" y="100" width="96" height="158" fill="#a9cdf0" />
<g fill="#c62828"><circle cx="570" cy="150" r="5" /><circle cx="600" cy="190" r="5" /><circle cx="580" cy="230" r="5" /><circle cx="620" cy="160" r="5" /><circle cx="625" cy="225" r="5" /><circle cx="565" cy="195" r="5" /></g>
<line x1="642" y1="100" x2="642" y2="165" stroke="currentColor" stroke-width="1.5" />
<text x="665" y="136" font-size="11" fill="currentColor">Height difference</text>
<text x="665" y="150" font-size="11" fill="currentColor">balances Π</text>
<text x="360" y="325" font-size="11" text-anchor="middle" fill="currentColor">Water moves toward the compartment with higher solute concentration until hydrostatic pressure offsets osmotic pressure (svg_diagram)</text>
</svg>

---

### Tonicity

#### Definitions

Tonicity describes the **steady-state volume response** of a cell to an external solution.

| Term | Definition | Cell response (animal cell, no wall) |
| --- | --- | --- |
| **Isotonic** | Effective osmolarity equals that of the cytoplasm | No net volume change |
| **Hypotonic** | Lower effective osmolarity than the cytoplasm | Net water entry, swelling, possible lysis |
| **Hypertonic** | Higher effective osmolarity than the cytoplasm | Net water loss, shrinkage (crenation in red cells) |

Terms for osmolarity are separate and describe only total solute concentration: **isosmotic**, **hyperosmotic**, and **hypoosmotic**.

#### Effective vs Ineffective Osmoles

An **effective osmole** is a solute that does not cross the membrane freely (for example, $\text{Na}^+$ and $\text{Cl}^-$ extracellular to most cells, glucose in cells lacking uptake, mannitol, sucrose). An **ineffective osmole** crosses readily and equilibrates, so it produces only a transient volume change (for example, urea and ethanol for most cell types, glycerol for cells with aquaglyceroporins).

The effective osmotic pressure is:

$$\Pi_{eff} = RT\sum_j \sigma_j\, i_j\, C_j$$

Tonicity depends on $\sigma_j$ for each solute and the specific cell type.

**Example: Isosmotic but hypotonic**

Human red blood cells are bathed in 300 mM urea. The solution is approximately isosmotic with plasma (about 300 mOsm/L), but urea crosses the red cell membrane rapidly through urea transporters (UT-B) and the bilayer. Initially, water may leave the cell transiently, then urea enters, followed by water, and the cells swell and lyse. The solution is therefore **hypotonic** despite being isosmotic. By contrast, 300 mM mannitol (impermeant) is isotonic.

#### Summary Table of Common Solutions

| Solution | Approx. osmolarity (mOsm/L) | Tonicity to RBCs | Notes |
| --- | --- | --- | --- |
| 0.9% NaCl (normal saline) | ~308 | Isotonic | Contains $\text{Na}^+$ and $\text{Cl}^-$, both effectively impermeant over relevant timescales |
| 5% dextrose in water (D5W) | ~278 | Initially isotonic, becomes functionally hypotonic in vivo | Glucose is metabolized, leaving free water |
| 0.45% NaCl (half-normal saline) | ~154 | Hypotonic | Used for free water replacement with sodium |
| 3% NaCl | ~1026 | Hypertonic | Used for symptomatic hyponatremia |
| Lactated Ringer's | ~273 | Approximately isotonic | Contains $\text{Na}^+$, $\text{K}^+$, $\text{Ca}^{2+}$, lactate |
| Distilled water | ~0 | Strongly hypotonic | Causes hemolysis if injected |
| 300 mM urea | ~300 | Hypotonic to RBCs | Isosmotic, but permeant |
| 300 mM mannitol | ~300 | Isotonic to RBCs | Impermeant |

Values are approximate and vary by formulation. Clinical decisions must be based on current standards and patient context.

---

### Cell Responses to Tonicity

```mermaid
flowchart TD
    A["Cell placed in solution"] --> B{"Effective osmolarity outside vs inside"}
    B -->|"Equal (isotonic)"| C["No net water movement; volume constant"]
    B -->|"Lower outside (hypotonic)"| D["Water enters; cell swells"]
    B -->|"Higher outside (hypertonic)"| E["Water leaves; cell shrinks"]
    D --> D1{"Cell wall present?"}
    D1 -->|"No (animal cell)"| D2["Swelling; regulatory volume decrease or lysis"]
    D1 -->|"Yes (plant, fungus, bacterium)"| D3["Turgor builds until water potential equilibrates"]
    E --> E1{"Cell wall present?"}
    E1 -->|"No"| E2["Crenation; regulatory volume increase"]
    E1 -->|"Yes"| E3["Plasmolysis: membrane retracts from wall"]
```

#### Animal Cells

- **Hypotonic exposure.** Water enters, the cell swells, and the membrane may stretch to a critical limit. Red blood cells hemolyze when the volume increases by roughly 50–70% (human erythrocytes lyse in about 0.4–0.45% NaCl, with the exact value depending on the cell population and conditions, as measured in an **osmotic fragility test**).
- **Hypertonic exposure.** Water leaves, producing shrinkage. Red cells become spiky (**crenated**, forming echinocytes). Nucleated cells shrink and may undergo apoptosis if the stress is severe and prolonged.

The behavior of a cell near equilibrium can be approximated by the **Boyle–van 't Hoff relation**, in which the cell behaves as an ideal osmometer:

$$\frac{V}{V_0} = \frac{\Pi_0}{\Pi} (1 - b) + b$$

where $V_0$ is the isotonic cell volume, $\Pi_0$ is the isotonic osmotic pressure, $\Pi$ is the external osmotic pressure, and $b$ is the **osmotically inactive fraction** of the volume (typically about 0.2–0.3 for many animal cells, representing solids and bound water). A plot of $V/V_0$ against $\Pi_0/\Pi$ is linear with slope $(1 - b)$ and intercept $b$.

**Example: Boyle–van 't Hoff calculation**

A cell has $b = 0.25$ and is moved from an isotonic solution (300 mOsm) to a 600 mOsm solution at equilibrium:

$$\frac{V}{V_0} = \frac{300}{600}(1 - 0.25) + 0.25 = 0.5(0.75) + 0.25 = 0.625$$

The cell shrinks to about 62.5% of its original volume. In a 150 mOsm solution:

$$\frac{V}{V_0} = \frac{300}{150}(0.75) + 0.25 = 1.75$$

The cell would swell to 175% of its original volume at equilibrium, which exceeds the lytic limit of many cells, so lysis would occur before equilibrium is reached.

#### Plant Cells, Fungi, and Bacteria

Walled cells resist expansion. In a hypotonic environment, water entry raises **turgor pressure** $\Psi_p$ until the cell's water potential equals that of the surroundings. Turgor drives cell expansion, stomatal movements, and tissue rigidity (a wilting plant has lost turgor). In a hypertonic environment, the protoplast shrinks and separates from the wall in **plasmolysis**. Typical turgor values are 0.3–1 MPa in plant cells and about 0.3 MPa (3 atm) in *E. coli*, rising to larger values (up to about 2 MPa) in some Gram-positive bacteria [Inference: values depend on species and growth conditions].

**Example: Water potential of a plant cell**

A cell has $\Psi_s = -0.8$ MPa and $\Psi_p = 0.5$ MPa. Its water potential is:

$$\Psi_w = \Psi_s + \Psi_p = -0.8 + 0.5 = -0.3\ \text{MPa}$$

If placed in a solution with $\Psi_w = -0.5$ MPa, the cell water potential is higher (less negative), so water leaves the cell until $\Psi_w$ values equalize, which reduces turgor. If placed in pure water ($\Psi_w = 0$), water enters until $\Psi_p = 0.8$ MPa and the cell is fully turgid.

#### Protists and Freshwater Organisms

Freshwater protists such as *Paramecium* live in strongly hypotonic media. Water continuously enters, and **contractile vacuoles** collect and expel the excess water in an energy-dependent cycle. Marine invertebrates are largely **osmoconformers**, whereas many freshwater fish and euryhaline species are **osmoregulators** that use gill and kidney transport to maintain internal osmolality.

---

### Cell Volume Regulation

Animal cells actively counter volume changes using ion transporters and organic osmolytes.

```mermaid
flowchart LR
    A["Hypotonic swelling"] --> B["Regulatory volume decrease (RVD)"]
    B --> B1["Open K+ and Cl- channels (VRAC, KCa, K2P)"]
    B --> B2["K+/Cl- cotransport (KCC) activation"]
    B --> B3["Release of taurine and other organic osmolytes"]
    B1 --> C["Net KCl and water loss; volume restored"]
    B2 --> C
    B3 --> C
    D["Hypertonic shrinkage"] --> E["Regulatory volume increase (RVI)"]
    E --> E1["Na+/K+/2Cl- cotransporter (NKCC) activation"]
    E --> E2["Na+/H+ exchanger and Cl-/HCO3- exchanger"]
    E --> E3["Uptake or synthesis of organic osmolytes"]
    E1 --> F["Net NaCl and water gain; volume restored"]
    E2 --> F
    E3 --> F
```

| Response | Timescale | Mechanisms |
| --- | --- | --- |
| Rapid water equilibration | Seconds | Aquaporins and bilayer diffusion |
| Regulatory volume decrease (RVD) | Minutes | Volume-regulated anion channels (VRAC, composed of LRRC8 proteins), $\text{K}^+$ channels, KCC, release of taurine |
| Regulatory volume increase (RVI) | Minutes | NKCC1, $\text{Na}^+/\text{H}^+$ exchanger, $\text{Cl}^-/\text{HCO}_3^-$ exchanger |
| Long-term adaptation | Hours to days | Accumulation or loss of **compatible organic osmolytes**, regulated expression of transporters |

**Compatible (organic) osmolytes** are small molecules that raise intracellular osmolality without disturbing protein function. Examples include **sorbitol**, **myo-inositol**, **betaine**, **taurine**, and **glycerophosphocholine** in mammalian renal medullary cells, **trehalose** and glycerol in yeast, **proline** in plants and bacteria, and **trimethylamine N-oxide (TMAO)** in marine elasmobranchs and deep-sea animals. Urea, a **perturbing osmolyte**, destabilizes proteins at high concentration, and TMAO counteracts that effect in sharks and rays.

**The Na⁺/K⁺-ATPase and the pump–leak model.** Animal cells contain impermeant intracellular organic anions (proteins, nucleic acids, metabolites) that create a **Donnan effect** tending to draw in permeant ions and water. The $\text{Na}^+/\text{K}^+$-ATPase continuously extrudes 3 $\text{Na}^+$ in exchange for 2 $\text{K}^+$, rendering $\text{Na}^+$ effectively impermeant and preventing swelling. Inhibiting the pump (for example with ouabain) or depleting ATP causes cells to swell. The **pump–leak model** captures this steady state.

---

### Osmosis in Physiology

#### Kidney and Water Balance

The kidney concentrates urine using the **countercurrent multiplier** in the loop of Henle and the **urea recycling** system, producing a corticomedullary osmotic gradient from about 300 mOsm/kg in the cortex to about 1200 mOsm/kg at the tip of the medulla in humans. **Antidiuretic hormone (ADH, vasopressin)** binds the V2 receptor on collecting duct principal cells, raises cAMP, activates PKA, and drives insertion of AQP2 into the apical membrane. Water then leaves the tubule lumen osmotically into the hypertonic medullary interstitium, concentrating the urine. AQP3 and AQP4 on the basolateral membrane carry the water out of the cell.

- **Nephrogenic diabetes insipidus** results from defective V2 receptor or AQP2 function, causing dilute polyuria.
- **SIADH** (syndrome of inappropriate ADH secretion) causes excessive water retention and hyponatremia.

#### Capillary Fluid Exchange (Starling Forces)

Fluid exchange across capillary walls follows:

$$J_v = K_f\left[\left(P_c - P_i\right) - \sigma\left(\pi_c - \pi_i\right)\right]$$

where $P_c$ and $P_i$ are capillary and interstitial hydrostatic pressures, and $\pi_c$ and $\pi_i$ are the corresponding **oncotic** (colloid osmotic) pressures, generated mainly by plasma proteins (especially albumin). Oncotic pressure of plasma is about 25–28 mmHg. Edema results when hydrostatic pressure is raised (heart failure, venous obstruction) or oncotic pressure is lowered (hypoalbuminemia in liver disease or nephrotic syndrome).

#### Blood Osmolality and Clinical Tonicity

Plasma osmolality is approximately calculated as:

$$\text{Osm}_{calc} \approx 2\,[\text{Na}^+] + \frac{[\text{glucose}]}{18} + \frac{[\text{BUN}]}{2.8}$$

with $[\text{Na}^+]$ in mmol/L and glucose and blood urea nitrogen (BUN) in mg/dL. The **effective osmolality (tonicity)** excludes urea, which is a permeant osmole for most cells:

$$\text{Osm}_{eff} \approx 2\,[\text{Na}^+] + \frac{[\text{glucose}]}{18}$$

**Example: Calculation**

A patient has $[\text{Na}^+] = 140$ mmol/L, glucose = 90 mg/dL, and BUN = 14 mg/dL:

$$\text{Osm}_{calc} = 280 + 5 + 5 = 290\ \text{mOsm/kg}$$



$$\text{Osm}_{eff} = 280 + 5 = 285\ \text{mOsm/kg}$$

The difference between measured and calculated osmolality is the **osmolal gap**, which can reveal unmeasured osmoles such as ethanol, methanol, and ethylene glycol.

- **Hyponatremia** is a decrease in serum $\text{Na}^+$ and is typically a state of relative water excess. If corrected too rapidly, it may cause osmotic demyelination syndrome, as brain cells that have lost organic osmolytes cannot readjust quickly.
- **Hypernatremia** reflects water deficit and leads to cellular dehydration. Rapid correction can cause cerebral edema.
- **Hyperglycemia** raises effective osmolality, drawing water out of cells and causing a dilutional fall in measured serum sodium.

#### Plants

- **Root water uptake** follows water potential gradients from soil to root to xylem. Roots lower their $\Psi_s$ by accumulating solutes, and the **Casparian strip** forces water to cross membranes at the endodermis.
- **Guard cells** open stomata by accumulating $\text{K}^+$ and malate, lowering $\Psi_s$, drawing in water, and increasing turgor.
- **Cell expansion** requires turgor above the wall's yield threshold, described by the **Lockhart equation**:

$$\frac{1}{V}\frac{dV}{dt} = m\left(\Psi_p - Y\right)$$

where $m$ is the wall extensibility and $Y$ is the yield threshold (growth occurs only when $\Psi_p > Y$).

- **Drought and salinity** lower soil water potential, and plants respond by osmotic adjustment, accumulating proline, glycine betaine, and sugars, and by closing stomata through abscisic acid signaling.

#### Bacteria

Bacteria experience hypoosmotic shock when moved from high to low osmolarity. Mechanosensitive channels **MscL** (large) and **MscS** (small) open under membrane tension to release solutes and prevent lysis. In hyperosmotic environments, bacteria accumulate compatible solutes such as proline, glycine betaine, and ectoine through transporters like ProP and ProU.

---

### Measuring Osmotic Properties

| Technique | Principle | Typical use |
| --- | --- | --- |
| Freezing point depression osmometry | $\Delta T_f = K_f\, m_{osm}$ with $K_f = 1.86\ \text{°C·kg/mol}$ for water | Clinical osmolality of serum and urine |
| Vapor pressure osmometry | Dew point depression of a droplet | Small volumes, tissue and culture samples |
| Membrane osmometry | Direct measurement of $\Pi$ across a semipermeable membrane | Macromolecular solutions |
| Stopped-flow light scattering | Vesicle or cell shrinkage upon osmotic jump changes scattering | Determining $P_f$ of aquaporins and bilayers |
| Osmotic fragility test | Fraction of red cell hemolysis at graded NaCl concentrations | Hereditary spherocytosis and thalassemia diagnostics |
| Plasmolysis method | Observe incipient plasmolysis in a series of sucrose solutions | Estimating plant $\Psi_s$ |
| Pressure chamber (Scholander bomb) and pressure probe | Direct measurement of xylem water potential and cell turgor | Plant water relations |
| Microscopy-based volume tracking | Calcein quenching, cell sizing, quantitative phase imaging | Cell volume regulation |

**Freezing point depression** for an aqueous solution:

$$\Delta T_f = 1.86\,\text{°C·kg/mol} \times \text{osmolality}$$

A solution with 300 mOsm/kg freezes at approximately −0.558 °C.

**Example: Estimating $P_f$ from stopped-flow data**

A vesicle shrinks exponentially after an osmotic jump of $\Delta C_{osm}$ with rate constant $k$. For a spherical vesicle of radius $r$ (surface-to-volume ratio $3/r$), the initial permeability is:

$$P_f = \frac{k\,r}{3\,V_w\,C_{osm,out}}$$

where $C_{osm,out}$ is the final external osmolarity after the jump (assuming the ratio of initial to final osmolarity is modest, a simplification). The accuracy depends on the vesicle model.

---

### Worked Examples

**Example: Predicting red cell behavior**

Human red cells ($b \approx 0.3$ assumed) are placed in solutions of different composition. All solutions are about 300 mOsm/L.

| Solution | Effective osmoles | Predicted behavior |
| --- | --- | --- |
| 150 mM NaCl | Na⁺, Cl⁻ | Isotonic, stable volume |
| 300 mM mannitol | Mannitol | Isotonic, stable volume |
| 300 mM urea | None effectively | Hypotonic, swelling and hemolysis |
| 150 mM glycerol + 75 mM NaCl | Only NaCl effective (about 150 mOsm effective) | Hypotonic, swelling |
| 300 mM glucose with GLUT1 and cell metabolism | Glucose is permeant over time | Initially approximately isotonic, trends hypotonic if glucose is taken in and metabolized |

**Example: Fraction of cells lysed**

Red cells lyse over a distribution of critical volumes. At 0.45% NaCl (about 77 mM, or about 154 mOsm), the relative osmotic pressure is about 0.5 of isotonic. Using the Boyle–van 't Hoff relation with $b = 0.3$:

$$\frac{V}{V_0} = \frac{1}{0.5}(0.7) + 0.3 = 1.7$$

This predicted volume of 170% exceeds the typical lytic limit (about 150–170% for human erythrocytes), consistent with the observation that a substantial fraction of cells hemolyze near this concentration. Exact values vary among populations and measurement protocols.

**Example: Osmotic pressure of a protein solution**

For macromolecules, the osmotic pressure is expressed by a virial expansion:

$$\frac{\Pi}{RT} = \frac{c}{M} + A_2 c^2 + \cdots$$

where $c$ is mass concentration, $M$ is the molar mass, and $A_2$ is the second virial coefficient. For a 70 g/L albumin solution ($M = 66{,}500$ g/mol) ignoring the virial term:

$$\frac{c}{M} = \frac{70}{66{,}500} = 1.05\times10^{-3}\ \text{mol/L}$$



$$\Pi \approx (1.05\times10^{-3})(0.08206)(310) \approx 0.0267\ \text{atm} \approx 20\ \text{mmHg}$$

The measured oncotic pressure of plasma (about 25–28 mmHg) is higher because of nonideal behavior and the Gibbs–Donnan effect of the charged protein, which retains extra counterions.

**Example: Python calculations**

```python
import math

R_ATM = 0.08206   # L atm / (mol K)
T = 310.15        # K
MMHG_PER_ATM = 760.0

def osmotic_pressure_atm(conc_M, i=1.0, phi=1.0, temp=T):
    return phi * i * conc_M * R_ATM * temp

def boyle_van_hoff(pi_iso, pi_ext, b):
    """Equilibrium relative volume V/V0 of an ideal osmometer."""
    return (pi_iso / pi_ext) * (1 - b) + b

def plasma_osm(na_mmol_L, glucose_mg_dL, bun_mg_dL):
    return 2 * na_mmol_L + glucose_mg_dL / 18.0 + bun_mg_dL / 2.8

def effective_osm(na_mmol_L, glucose_mg_dL):
    return 2 * na_mmol_L + glucose_mg_dL / 18.0

def freezing_point(osmolality_osm_kg):
    return -1.86 * osmolality_osm_kg

def water_potential(psi_s, psi_p):
    return psi_s + psi_p

nacl_M = 9.0 / 58.44
p_atm = osmotic_pressure_atm(nacl_M, i=2, phi=0.93)
print(f"0.9% NaCl osmotic pressure = {p_atm:.2f} atm ({p_atm * MMHG_PER_ATM:.0f} mmHg)")

print(f"V/V0 at 600 mOsm (b=0.25) = {boyle_van_hoff(300, 600, 0.25):.3f}")
print(f"V/V0 at 150 mOsm (b=0.25) = {boyle_van_hoff(300, 150, 0.25):.3f}")

print(f"Calculated osmolality = {plasma_osm(140, 90, 14):.1f} mOsm/kg")
print(f"Effective osmolality  = {effective_osm(140, 90):.1f} mOsm/kg")
print(f"Freezing point of 0.300 Osm/kg = {freezing_point(0.300):.3f} C")
print(f"Plant cell water potential = {water_potential(-0.8, 0.5):.2f} MPa")
```

**Output**

```plaintext
0.9% NaCl osmotic pressure = 7.26 atm (5516 mmHg)
V/V0 at 600 mOsm (b=0.25) = 0.625
V/V0 at 150 mOsm (b=0.25) = 1.750
Calculated osmolality = 290.0 mOsm/kg
Effective osmolality  = 285.0 mOsm/kg
Freezing point of 0.300 Osm/kg = -0.558 C
Plant cell water potential = -0.30 MPa
```

Values are rounded. The osmotic pressure differs from the earlier hand calculation (7.8 atm) because the script includes the osmotic coefficient $\phi = 0.93$.

---

### Clinical and Applied Relevance

| Context | Osmotic or tonicity principle |
| --- | --- |
| Intravenous fluids | Choice of isotonic, hypotonic, or hypertonic fluids to correct volume and sodium disturbances |
| Oral rehydration solution | Sodium–glucose cotransport (SGLT1) accelerates water absorption, with formulations of reduced osmolarity (about 245 mOsm/L in WHO recommendation) |
| Cerebral edema | Mannitol and hypertonic saline are used to draw water from brain tissue |
| Hemolytic disorders | Osmotic fragility testing aids diagnosis of hereditary spherocytosis |
| Dialysis | Osmotic and diffusive gradients drive solute and water removal, and rapid urea removal can produce disequilibrium syndrome |
| Laxatives | Poorly absorbed osmotic agents (polyethylene glycol, magnesium salts, lactulose) retain water in the intestinal lumen |
| Ophthalmology | Hypertonic saline eye drops draw water from corneal edema |
| Transplant preservation | Impermeant solutes (raffinose, lactobionate) in preservation solutions limit cell swelling during cold storage |
| Cryopreservation | Cryoprotectants such as DMSO and glycerol must be added and removed carefully to avoid osmotic damage |
| Food preservation | High salt or sugar concentrations create hypertonic environments that inhibit microbial growth |
| Agriculture | Soil salinity reduces water uptake and crop yield |
| Pharmaceutical formulation | Parenteral and ophthalmic products are adjusted to physiological tonicity |
| Cell culture | Media osmolality is typically held near 280–320 mOsm/kg for mammalian cells |

---

### Common Misconceptions

- **"Isosmotic means isotonic."** Tonicity depends on membrane permeability of the solutes. Isosmotic urea is hypotonic to red cells.
- **"Water moves toward higher water concentration."** Water moves toward lower water chemical potential, which corresponds to the side with more effective solute.
- **"Osmosis requires energy."** It is passive. Cells use energy to maintain the ion gradients that set effective osmolarity, not to move water directly.
- **"Cells always burst in hypotonic solution."** Walled cells do not, and many animal cells regulate their volume through RVD before lysis occurs.
- **"Osmotic pressure is a pressure that exists inside the solution."** It is the pressure that would need to be applied to stop net flow, and it is a potential rather than an actual pressure in an unrestrained system.
- **"Solute identity determines osmotic effect."** To a first approximation, only the number of particles matters (colligative property), modified by non-ideal behavior and permeability.
- **"Plasmolysis and crenation are the same."** Plasmolysis is detachment of the protoplast from the cell wall in walled cells, whereas crenation is spiky shrinkage of wall-less cells such as erythrocytes.
- **"Water crosses membranes only through aquaporins."** Water also permeates the bilayer directly, though more slowly.

---

**Key Points**

- Osmosis is passive water movement down its chemical potential gradient, quantified by $\Pi = iCRT$ for dilute solutions and by $J_v = L_p(\Delta P - \sigma\Delta\Pi)$ for flux across real membranes.
- Tonicity depends only on effective (impermeant) osmoles and predicts the steady-state volume response of a particular cell type, whereas osmolarity counts all solutes.
- Animal cells swell or shrink according to the Boyle–van 't Hoff relation, and regulate volume through RVD, RVI, organic osmolytes, and the $\text{Na}^+/\text{K}^+$-ATPase.
- Walled cells develop turgor in hypotonic media and undergo plasmolysis in hypertonic media, with plant water relations described by $\Psi_w = \Psi_s + \Psi_p$.
- Osmotic principles underlie renal concentration, capillary fluid exchange, clinical fluid therapy, plant growth, and bacterial stress responses.

**Conclusion**

Osmosis and tonicity connect the physical chemistry of solutions to cell biology and physiology. The same thermodynamic driving force, a difference in water chemical potential across a selectively permeable membrane, explains why a red cell swells in dilute saline, why a plant stands upright, why the kidney can concentrate urine, and why intravenous fluids must be chosen carefully. Distinguishing total osmolarity from tonicity, and understanding the roles of reflection coefficients, aquaporins, volume-regulatory transport, and compatible osmolytes, allows quantitative prediction of cell behavior and rational design of experimental and clinical solutions.

**Related Topics**

- Aquaporins and water channels
- Selective permeability and the solubility–diffusion model
- Simple and facilitated diffusion
- Cell volume regulation and volume-sensitive channels (VRAC, LRRC8)
- Plant water relations, turgor, and stomatal regulation
- Renal physiology: countercurrent multiplication and ADH signaling
- Starling forces and capillary fluid exchange
- Gibbs–Donnan equilibrium and membrane potential
- Compatible solutes and osmoadaptation in microbes
- Intravenous fluid therapy and sodium disorders
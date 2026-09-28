## Passive Diffusion and Permeability

### Overview

Passive diffusion is the movement of molecules across a biological membrane down their electrochemical gradient without the direct expenditure of cellular metabolic energy (ATP). Membrane permeability describes the ease with which a given solute can cross the lipid bilayer, and is governed principally by the physicochemical properties of both the solute and the membrane itself. Together, these concepts form the foundation for understanding how cells exchange gases, nutrients, ions, and waste products with their environment in the absence of dedicated transport machinery.

### Thermodynamic Basis of Passive Diffusion

Passive diffusion is driven entirely by the **electrochemical gradient**, which combines two components:

1. **Chemical (concentration) gradient**: The difference in solute concentration between the two sides of the membrane; net movement occurs from high to low concentration, increasing entropy.
2. **Electrical gradient**: For charged solutes, the membrane potential also exerts a force on ion movement, independent of the concentration gradient.

The combined driving force is quantified by the change in **electrochemical potential**:

$$\Delta G = RT \ln\left(\frac{C_{in}}{C_{out}}\right) + zF\Delta V$$

where:

- $\Delta G$ = free energy change per mole of solute transported
- $R$ = gas constant
- $T$ = absolute temperature
- $C_{in}$, $C_{out}$ = solute concentrations inside and outside the cell
- $z$ = charge of the ion
- $F$ = Faraday constant
- $\Delta V$ = membrane potential (voltage difference, inside relative to outside)

**Key Points**

- For uncharged solutes, only the concentration term matters ($z = 0$), simplifying the equation to $\Delta G = RT \ln(C_{in}/C_{out})$.
- Passive diffusion always proceeds in the direction of decreasing $\Delta G$ (i.e., $\Delta G < 0$ for the direction of net flux), consistent with the second law of thermodynamics; this contrasts with active transport, which requires energy input to move solutes against their electrochemical gradient ($\Delta G > 0$).

### Fick's Law of Diffusion

The rate of simple diffusion across a membrane is described by **Fick's first law**, adapted for membrane permeability:

$$J = P \cdot A \cdot (C_{out} - C_{in})$$

where:

- $J$ = net flux (amount of solute crossing per unit time)
- $P$ = permeability coefficient of the membrane for that solute
- $A$ = membrane surface area
- $C_{out} - C_{in}$ = concentration gradient across the membrane

The **permeability coefficient** $P$ itself can be further decomposed as:

$$P = \frac{D \cdot K}{d}$$

where:

- $D$ = diffusion coefficient of the solute within the membrane
- $K$ = partition coefficient (a measure of the solute's relative solubility in lipid versus water)
- $d$ = membrane thickness

**Key Points**

- Permeability is directly proportional to how well a solute partitions into the lipid phase (higher $K$ = more lipid-soluble = higher permeability) and inversely proportional to membrane thickness.
- Because $P$ incorporates the partition coefficient, permeability is fundamentally a property of the solute-membrane pair, not the membrane alone.

### The Meyer-Overton Correlation

A historically foundational observation, the **Meyer-Overton rule**, demonstrates a strong empirical correlation between a solute's **oil/water partition coefficient** and its membrane permeability: more lipophilic (hydrophobic) molecules generally diffuse across membranes more readily, confirming that simple diffusion proceeds by direct partitioning into and movement through the hydrophobic lipid core rather than through aqueous channels.

### Factors Governing Permeability

#### 1. Molecular Size

Smaller molecules generally diffuse more readily through the lipid bilayer, as they encounter less steric resistance while partitioning into and moving through the hydrophobic core.

#### 2. Lipid Solubility (Hydrophobicity)

The single most important determinant of passive membrane permeability:

- **Hydrophobic/nonpolar molecules** (e.g., O₂, CO₂, N₂, steroid hormones, fat-soluble vitamins) readily dissolve in and cross the lipid bilayer, exhibiting the highest permeability coefficients.
- **Small polar uncharged molecules** (e.g., water, urea, glycerol, ethanol) cross at intermediate rates; notably, water's permeability, while appreciable via simple diffusion, is substantially enhanced in many cell types by dedicated **aquaporin** channels.
- **Large polar uncharged molecules** (e.g., glucose) cross very slowly via simple diffusion and generally require facilitated transport for physiologically relevant rates.
- **Ions** (e.g., Na⁺, K⁺, Ca²⁺, Cl⁻), despite their small size, exhibit extremely low permeability via simple diffusion because their charge creates a substantial energetic barrier to entering the low-dielectric hydrophobic membrane interior (the Born energy penalty for stripping the hydration shell).

#### 3. Charge

Charged solutes face a large energetic barrier when partitioning into the hydrophobic bilayer core, since doing so requires (partial) loss of their stabilizing hydration shell without compensating hydrogen-bonding within the membrane interior. This makes simple diffusion of ions across an unmodified lipid bilayer negligibly slow under physiological conditions, necessitating specialized channels and transporters.

#### 4. Membrane Composition

- **Cholesterol content**: Generally decreases permeability to small polar molecules by increasing lipid packing order (particularly above $T_m$), reducing the transient formation of "packing defects" that facilitate solute passage.
- **Acyl chain saturation and length**: More saturated, longer acyl chains increase packing order and decrease permeability; unsaturated, shorter chains increase fluidity and permeability.
- **Temperature**: Increased temperature raises membrane fluidity (increasing transient free volume and defect formation) and thus generally increases permeability for most solutes.

### Relative Permeability Comparison Table

| Solute Category | Examples | Relative Permeability | Primary Crossing Mechanism |
| --- | --- | --- | --- |
| Small nonpolar/hydrophobic | O₂, CO₂, N₂, steroid hormones | Very high | Simple diffusion |
| Small polar uncharged | H₂O, ethanol, urea, glycerol | Moderate | Simple diffusion (water also via aquaporins) |
| Large polar uncharged | Glucose, sucrose, amino acids | Very low | Facilitated diffusion (carrier-mediated) |
| Ions | Na⁺, K⁺, Ca²⁺, Cl⁻, H⁺ | Extremely low (via lipid alone) | Ion channels/transporters |

### Diagram: Relative Permeability Across the Bilayer

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="20" y="20" font-size="14" font-weight="bold" fill="#222">Relative Membrane Permeability by Solute Type (svg_diagram)</text>

<rect x="150" y="60" width="30" height="200" fill="#a0c4ff" opacity="0.6" />
<text x="130" y="55" font-size="10" fill="#555">Lipid Bilayer</text>


<text x="20" y="90" font-size="11" fill="#222">O2, CO2 (nonpolar)</text>

<line x1="140" y1="100" x2="560" y2="100" stroke="`#06d6a0`" stroke-width="4" />

<polygon points="560,94 580,100 560,106" fill="`#06d6a0`" />

<text x="590" y="104" font-size="10" fill="`#06d6a0`">fast</text>



<text x="20" y="140" font-size="11" fill="#222">H2O (small polar)</text>

<line x1="140" y1="150" x2="450" y2="150" stroke="`#ffd166`" stroke-width="4" />

<polygon points="450,144 470,150 450,156" fill="`#ffd166`" />

<text x="480" y="154" font-size="10" fill="`#ffd166`">moderate</text>



<text x="20" y="190" font-size="11" fill="#222">Glucose (large polar)</text>

<line x1="140" y1="200" x2="220" y2="200" stroke="`#e63946`" stroke-width="4" />

<polygon points="220,194 235,200 220,206" fill="`#e63946`" />

<text x="245" y="204" font-size="10" fill="`#e63946`">very slow</text>



<text x="20" y="240" font-size="11" fill="#222">Na+, K+ (ions)</text>

<line x1="140" y1="250" x2="170" y2="250" stroke="`#8338ec`" stroke-width="4" />

<text x="185" y="254" font-size="10" fill="`#8338ec`">negligible</text>

</svg>

### Diffusion Rate Kinetics and Time Course

For simple diffusion, the rate of approach to equilibrium (concentration equalization across the membrane) follows first-order kinetics in most experimental contexts:

$$\frac{dC_{in}}{dt} = \frac{PA}{V}(C_{out} - C_{in})$$

where $V$ is the compartment volume. Integrating this relationship shows that the concentration difference decays exponentially over time, with equilibration proceeding without a discrete saturation point—a defining kinetic distinction from carrier-mediated (facilitated) transport, which exhibits saturation kinetics (Michaelis-Menten-like behavior) at high substrate concentrations due to a finite number of transporter binding sites.

```mermaid
flowchart LR
    A["Simple Diffusion"] --> B["Rate proportional to<br/>concentration gradient"]
    B --> C["No saturation at high<br/>solute concentration"]
    C --> D["Linear rate vs. concentration<br/>relationship"]

    E["Facilitated Diffusion<br/>(carrier-mediated)"] --> F["Rate depends on<br/>transporter availability"]
    F --> G["Saturates at high<br/>solute concentration"]
    G --> H["Michaelis-Menten-like<br/>rate vs. concentration curve"]
```

### Osmosis: A Special Case of Passive Diffusion

**Osmosis** is the net passive diffusion of water across a semipermeable membrane, driven by differences in solute concentration (and thus water concentration) between two compartments, described quantitatively by the **van't Hoff equation** for osmotic pressure:

$$\pi = iCRT$$

where $\pi$ is osmotic pressure, $i$ is the van't Hoff factor (number of particles the solute dissociates into), $C$ is molar concentration, $R$ is the gas constant, and $T$ is absolute temperature.

- Water moves from a region of lower solute concentration (higher water concentration) to higher solute concentration (lower water concentration), tending to equalize osmotic pressure across the membrane.
- Cells regulate **tonicity** relationships (isotonic, hypotonic, hypertonic environments) to prevent damaging volume changes (lysis in hypotonic solutions, crenation/shrinkage in hypertonic solutions).
- While water can cross via simple diffusion through the lipid bilayer directly, **aquaporin channels** substantially increase the rate of osmotic water flux in tissues with high water permeability requirements (e.g., renal collecting duct, red blood cells).

### Gas Exchange as a Physiological Example of Passive Diffusion

**Example**

Pulmonary gas exchange exemplifies passive diffusion governed by partial pressure gradients rather than simple concentration gradients, following a form of Fick's law adapted for gases:

$$V_{gas} = \frac{A \cdot D \cdot (P_1 - P_2)}{T}$$

where $V_{gas}$ is the diffusion rate, $A$ is the surface area of the alveolar-capillary membrane, $D$ is the diffusion constant of the gas (proportional to its solubility and inversely related to the square root of its molecular weight, per Graham's law considerations), $P_1 - P_2$ is the partial pressure gradient, and $T$ is membrane thickness. Oxygen diffuses from alveolar air (high $P_{O_2}$) into pulmonary capillary blood (low $P_{O_2}$), while carbon dioxide diffuses in the opposite direction, both driven entirely by passive diffusion down their respective partial pressure gradients across the thin alveolar-capillary membrane, without requiring any transport proteins or energy expenditure.

### Experimental Measurement of Permeability

- **Radiolabeled or fluorescent tracer flux assays**: Measure the rate of solute movement across liposomal or cellular membranes using isotopically or fluorescently labeled solutes, allowing direct calculation of permeability coefficients.
- **Osmotic swelling/shrinking assays**: Monitor cell or liposome volume changes (via light scattering or microscopy) in response to osmotic gradients to infer water and solute permeability.
- **Stopped-flow spectrophotometry**: Rapidly mixes cells or vesicles with a solution of differing osmolarity/solute concentration and measures the kinetics of volume change or fluorescence change on a millisecond timescale, commonly used to characterize aquaporin-mediated water permeability.
- **Black lipid membrane (BLM) conductance measurements**: Used specifically to measure ion permeability/conductance when studying ionophores or channel-forming molecules in defined lipid compositions (see model membranes topic).

### Clinical and Physiological Relevance

- **General anesthetic potency**: The Meyer-Overton correlation historically linked anesthetic potency to lipid solubility, though modern pharmacology recognizes this largely reflects the lipophilicity required for anesthetics to access and interact with specific membrane protein targets (e.g., GABA_A receptors, ion channels) rather than purely nonspecific membrane fluidization. [Inference: the relative contribution of direct lipid bilayer perturbation versus specific protein-binding effects for particular anesthetic agents remains an area of ongoing pharmacological research.]
- **Blood-brain barrier drug permeability**: Drug candidates intended to act on the central nervous system must possess sufficient lipophilicity (often assessed via calculated logP values) to passively cross the tightly-junctioned, low-permeability endothelium of the blood-brain barrier, a key consideration in pharmaceutical design.
- **Nephrogenic diabetes insipidus**: Illustrates the physiological importance of augmenting passive water permeability, as defects in aquaporin-2 trafficking or function impair the kidney's ability to concentrate urine, despite the collecting duct membrane retaining some baseline passive water permeability via simple diffusion.
- **Edema and osmotic disorders**: Disruptions in osmotic balance (e.g., due to hypoalbuminemia reducing plasma oncotic pressure) can cause pathological fluid shifts governed by the same passive diffusion and osmosis principles operating at the capillary membrane level.

**Conclusion**

Passive diffusion and membrane permeability together describe the fundamental, energy-independent movement of solutes across biological membranes down their electrochemical gradients, governed principally by lipid solubility, molecular size, and charge. Fick's law and the Meyer-Overton correlation provide the quantitative and empirical frameworks for predicting relative permeability across diverse solute classes, from highly permeant nonpolar gases to essentially impermeant ions. These principles establish the physiological baseline against which the necessity of specialized transport mechanisms—facilitated diffusion, ion channels, and active transport—for physiologically relevant flux of polar and charged solutes can be understood.

**Related Topics**

- Facilitated diffusion and carrier-mediated transport kinetics
- Aquaporin structure and water channel selectivity
- Active transport mechanisms (primary and secondary)
- Membrane potential and the Nernst/Goldman equations
- Osmosis, tonicity, and cell volume regulation
- Fick's laws of diffusion in physiological contexts
- Blood-brain barrier permeability and drug design (logP, lipophilicity)
- Alveolar-capillary gas exchange physiology
- Ion channel gating and selectivity filters
- General anesthetic mechanisms and the Meyer-Overton rule
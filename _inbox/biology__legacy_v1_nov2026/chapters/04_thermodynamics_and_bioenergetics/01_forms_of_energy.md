## Forms of Energy


### Overview

**Energy** is the capacity of a system to do work or to transfer heat. It is a conserved, state-dependent quantity that appears in many interconvertible forms. In biology, energy governs every process that maintains the living state: ion pumping, biosynthesis, muscle contraction, nerve conduction, photosynthesis, and thermoregulation. Cells do not create energy. They capture it from the environment (light or chemical fuels), convert it among forms, and use it to drive otherwise unfavorable processes, eventually releasing it as heat.

The SI unit of energy is the **joule (J)**. In biochemistry, the **kilojoule per mole (kJ/mol)** and the older **kilocalorie per mole (kcal/mol)** are common, with the conversion:

$$1\ \text{kcal} = 4.184\ \text{kJ}$$

Nutritional "Calories" (capital C) equal kilocalories.

**Key Points**

- Energy exists as kinetic energy (energy of motion) and potential energy (stored energy due to position, structure, or composition).
- Biologically important forms include chemical, radiant (light), thermal, electrical, mechanical, osmotic/concentration-gradient, and electrochemical energy.
- Energy can be converted between forms but is neither created nor destroyed (First Law of Thermodynamics).
- Every conversion is less than 100% efficient; some energy is dispersed as heat, increasing entropy (Second Law of Thermodynamics).
- Cells use coupled reactions and energy carriers such as ATP, NADH, NADPH, FADH₂, and ion gradients to move energy between processes.

### Classification of Energy

```mermaid
flowchart TD
    A["Energy"] --> B["Kinetic energy: energy of motion"]
    A --> C["Potential energy: stored energy"]
    B --> B1["Thermal: random molecular motion"]
    B --> B2["Mechanical: organized motion"]
    B --> B3["Radiant: photons and electromagnetic waves"]
    B --> B4["Electrical: moving charge"]
    C --> C1["Chemical: bond energy and molecular structure"]
    C --> C2["Gradient: concentration and charge separation"]
    C --> C3["Elastic: deformed structures"]
    C --> C4["Gravitational: position in a field"]
    C2 --> D["Electrochemical gradient: proton-motive force"]
```

### Kinetic Energy

**Kinetic energy** is the energy associated with motion. For a body of mass $m$ moving at speed $v$:

$$KE = \frac{1}{2}mv^2$$

#### Thermal Energy

Thermal energy is the kinetic energy of random molecular translation, rotation, and vibration. **Temperature** is a measure of the average kinetic energy of molecules, while **heat** ($q$) is thermal energy transferred between systems because of a temperature difference.

For a single molecule in an ideal gas at absolute temperature $T$, the average translational kinetic energy is:

$$\langle KE \rangle = \frac{3}{2}k_BT$$

where $k_B = 1.381 \times 10^{-23}\ \text{J/K}$ is the Boltzmann constant. The molar equivalent uses the gas constant $R = 8.314\ \text{J/(mol·K)}$.

**Biological relevance**

- At physiological temperature (310 K, 37 °C), the thermal energy scale is:

$$RT = (8.314\ \text{J/(mol·K)})(310\ \text{K}) \approx 2.58\ \text{kJ/mol}$$

- This is the energy scale of random thermal fluctuations that drive molecular collisions, diffusion, protein conformational changes, and the breaking of weak non-covalent interactions.
- Endotherms (birds, mammals) convert a large fraction of metabolic energy to heat to maintain body temperature, whereas ectotherms rely mainly on environmental heat.
- Brown adipose tissue uses uncoupling protein 1 (UCP1) to dissipate the proton gradient as heat rather than ATP, a mechanism called non-shivering thermogenesis.

**Specific heat of water**

Water has a high specific heat capacity of about $4.184\ \text{J/(g·°C)}$, which buffers cells and organisms against temperature swings. This arises from extensive hydrogen bonding.

#### Mechanical (Motional) Energy

Mechanical energy is the energy of organized, directional motion.

- **Molecular motors:** Myosin walking on actin filaments, kinesin and dynein stepping along microtubules, and the F₀ rotor of ATP synthase convert chemical energy into directed movement.
- **Muscle contraction:** The sliding filament mechanism uses ATP hydrolysis to power cross-bridge cycling.
- **Cytoplasmic streaming, flagellar rotation, and ciliary beating** are further examples. Bacterial flagellar motors are powered by ion flow (typically protons or sodium ions) rather than directly by ATP.
- **Fluid flow:** Blood circulation and xylem transport involve bulk flow driven by pressure differences.

#### Radiant (Electromagnetic) Energy

Radiant energy is carried by photons. The energy of a single photon depends on its frequency $\nu$ or wavelength $\lambda$:

$$E = h\nu = \frac{hc}{\lambda}$$

where $h = 6.626 \times 10^{-34}\ \text{J·s}$ is Planck's constant and $c = 2.998 \times 10^{8}\ \text{m/s}$ is the speed of light.

For a mole of photons (an einstein):

$$E_{mol} = \frac{N_A hc}{\lambda}$$

**Example: Energy of Red Light Used in Photosynthesis**

Chlorophyll *a* absorbs strongly near 680 nm (the P680 reaction center of Photosystem II).

$$E = \frac{(6.626 \times 10^{-34}\ \text{J·s})(2.998 \times 10^{8}\ \text{m/s})}{680 \times 10^{-9}\ \text{m}} \approx 2.92 \times 10^{-19}\ \text{J per photon}$$



$$E_{mol} = (2.92 \times 10^{-19}\ \text{J})(6.022 \times 10^{23}\ \text{mol}^{-1}) \approx 1.76 \times 10^{5}\ \text{J/mol} \approx 176\ \text{kJ/mol}$$

**Output**

One mole of 680 nm photons carries roughly 176 kJ of energy, which is several times larger than the free energy released by hydrolyzing one mole of ATP under standard conditions (about 30.5 kJ/mol), explaining how a single photon can power the charge separation that begins the light reactions.

**Biologically relevant regions of the spectrum**

| Region | Approximate wavelength | Biological role |
| --- | --- | --- |
| Ultraviolet (UV-C/B) | 100-315 nm | Damages DNA (pyrimidine dimers); drives vitamin D synthesis in skin (UV-B) |
| Visible | 400-700 nm | Photosynthetically active radiation; vision (rhodopsin absorbs near 500 nm) |
| Far-red / near-infrared | 700-1000 nm | Used by some photosynthetic bacteria (bacteriochlorophylls); phytochrome signaling |
| Infrared | above 1000 nm | Sensed as heat; used by pit vipers' pit organs |

Visible-light photons have enough energy to excite electrons in conjugated pigment systems without breaking covalent bonds, making them ideal for biological harvesting. Higher-energy ultraviolet photons can break covalent bonds and are therefore damaging.

#### Electrical Energy

Electrical energy arises from the movement or separation of charged particles. In biology, charge carriers are ions and electrons.

- **Nerve impulses:** Action potentials propagate by sequential opening of voltage-gated Na⁺ and K⁺ channels.
- **Electron transport chains:** Electrons flow through membrane protein complexes in mitochondria, chloroplasts, and bacterial membranes.
- **Bioelectric organs:** Electric eels (*Electrophorus*) stack thousands of electrocytes to produce high voltages.

The electrical work to move a charge $q$ across a potential difference $\Delta\psi$ is:

$$w = q\Delta\psi$$

For a mole of monovalent ions, using the Faraday constant $F = 96{,}485\ \text{C/mol}$:

$$w = zF\Delta\psi$$

where $z$ is the ionic charge.

### Potential Energy

**Potential energy** is stored energy that has the capacity to be released and converted to kinetic energy or work.

#### Chemical Energy

Chemical energy is stored in the arrangement of atoms and electrons within molecules: in covalent bonds, in electron configurations, and in non-covalent interactions. It is the dominant form of energy storage in biology.

**Sources of chemical energy in cells**

- **Reduced carbon compounds:** Glucose, fatty acids, and amino acids have many C–H bonds and electrons at high potential energy. Oxidation releases that energy stepwise.
- **High-energy phosphate compounds:** ATP, GTP, creatine phosphate, phosphoenolpyruvate, and 1,3-bisphosphoglycerate.
- **Thioesters:** Acetyl-CoA and succinyl-CoA.
- **Reduced electron carriers:** NADH, NADPH, and FADH₂.

**Approximate energy yields**

| Fuel | Approximate energy density | Notes |
| --- | --- | --- |
| Carbohydrate | ~17 kJ/g (4 kcal/g) | Rapidly accessible, water-soluble |
| Protein | ~17 kJ/g (4 kcal/g) | Usually used for structure and function first |
| Fat (triacylglycerol) | ~37-39 kJ/g (9 kcal/g) | Highly reduced; stored anhydrously, so very compact |
| Ethanol | ~29 kJ/g (7 kcal/g) | Metabolized mainly in the liver |

Values are commonly cited approximations, and exact figures vary with the source and the specific compound.

**Why fat stores more energy than carbohydrate**

Fatty acid carbon atoms are more reduced (more C–H bonds, fewer C–O bonds) than carbohydrate carbons, so complete oxidation transfers more electrons to oxygen. Storage as hydrophobic triacylglycerol also avoids the extra water mass associated with glycogen hydration.

#### The "High-Energy" Bond Concept

The term "high-energy bond" in biochemistry is a conventional label for bonds whose hydrolysis releases a large amount of free energy (typically more negative than about −25 to −30 kJ/mol). The energy is not stored in the bond itself. Instead, the large free-energy change reflects the stability of the products compared with the reactant, resulting from:

- Relief of electrostatic repulsion between adjacent negative charges (ATP phosphoanhydride bonds).
- Greater resonance stabilization of products (for example inorganic phosphate).
- Greater solvation of the products.
- Tautomerization of the product (for example phosphoenolpyruvate to pyruvate).

**Standard free energy of hydrolysis of common phosphate compounds** (approximate, pH 7)

| Compound | $\Delta G^{\circ\prime}$ (kJ/mol) |
| --- | --- |
| Phosphoenolpyruvate | −61.9 |
| 1,3-Bisphosphoglycerate | −49.4 |
| Creatine phosphate | −43.1 |
| ATP → ADP + P$_i$ | −30.5 |
| Glucose 6-phosphate | −13.8 |
| Glycerol 3-phosphate | −9.2 |

In cells, the actual free energy change of ATP hydrolysis is substantially more negative (roughly −50 to −65 kJ/mol) because ATP, ADP, and P$_i$ concentrations are held far from equilibrium and because $Mg^{2+}$ is bound. Reported values depend on cell type and conditions.

#### Concentration-Gradient (Osmotic) Energy

When a solute is unevenly distributed across a membrane, the system holds potential energy because solutes tend to diffuse toward equilibrium. The free energy to move one mole of an uncharged solute from concentration $c_1$ to $c_2$ is:

$$\Delta G = RT\ln\frac{c_2}{c_1}$$

**Example: Glucose Transport Against a Tenfold Gradient**

Moving glucose into a cell at 310 K from 1 mM outside to 10 mM inside:

$$\Delta G = (8.314\ \text{J/(mol·K)})(310\ \text{K})\ln\frac{10}{1} \approx 5.93\ \text{kJ/mol}$$

**Output**

Concentrating glucose tenfold costs about +5.9 kJ/mol, a modest input that is supplied in many cells by Na⁺-coupled symporters (SGLT) using the sodium gradient.

#### Electrochemical Gradient Energy

For charged species, both concentration and electrical potential contribute. The **electrochemical potential** change for moving an ion of charge $z$ across a membrane is:

$$\Delta G = RT\ln\frac{[X]_{in}}{[X]_{out}} + zF\Delta\psi$$

This is the energy source for many membrane processes:

- **Sodium-potassium gradient:** The Na⁺/K⁺-ATPase maintains a high extracellular Na⁺ and high intracellular K⁺, which supplies energy for secondary active transport and electrical signaling.
- **Proton-motive force (PMF):** In mitochondria, chloroplasts, and bacteria, electron transport pumps protons across a membrane. The PMF has a chemical component ($\Delta pH$) and an electrical component ($\Delta\psi$):

$$\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta pH$$

At 310 K the factor $\frac{2.303RT}{F}$ is about 61.5 mV per pH unit. Typical values in respiring mitochondria are a membrane potential of around 150-180 mV (negative inside) and a pH difference of around 0.5-1 unit, though the numbers vary among preparations and conditions.

**Example: Free Energy Stored in a Mitochondrial Proton Gradient**

Take $\Delta\psi = 0.16\ \text{V}$ and $\Delta pH = 0.75$ (matrix more alkaline) at 310 K, and consider moving one mole of protons back into the matrix.

$$\Delta G = -F\Delta p = -F\left(\Delta\psi + 61.5\ \text{mV} \times \Delta pH\right)$$

The pH contribution is $0.0615\ \text{V} \times 0.75 \approx 0.046\ \text{V}$, so $\Delta p \approx 0.16 + 0.046 = 0.206\ \text{V}$.

$$\Delta G \approx -(96{,}485\ \text{C/mol})(0.206\ \text{V}) \approx -19.9\ \text{kJ/mol}$$

**Output**

About 20 kJ of free energy is released per mole of protons flowing back into the matrix. Since ATP synthesis requires roughly 50-65 kJ/mol under cellular conditions, ATP synthase must pass about 3 or more protons per ATP formed. Commonly cited stoichiometries are around 2.7-4 H⁺ per ATP including the phosphate carrier, with the exact ratio depending on the c-ring size of the organism.

#### Redox (Electron) Potential Energy

Electrons in reduced molecules have high potential energy. The free energy change of an electron transfer is related to the difference in standard reduction potentials:

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$$

where $n$ is the number of electrons transferred and $\Delta E^{\circ\prime} = E^{\circ\prime}_{acceptor} - E^{\circ\prime}_{donor}$.

**Example: Oxidation of NADH by Oxygen**

- Half-reaction $NAD^+ + H^+ + 2e^- \rightarrow NADH$: $E^{\circ\prime} = -0.320\ \text{V}$
- Half-reaction $\frac{1}{2}O_2 + 2H^+ + 2e^- \rightarrow H_2O$: $E^{\circ\prime} = +0.816\ \text{V}$

$$\Delta E^{\circ\prime} = 0.816 - (-0.320) = 1.136\ \text{V}$$



$$\Delta G^{\circ\prime} = -(2)(96{,}485\ \text{C/mol})(1.136\ \text{V}) \approx -219\ \text{kJ/mol}$$

**Output**

Complete oxidation of one mole of NADH by O₂ releases about 219 kJ, in line with the commonly cited value of about 220 kJ/mol. The electron transport chain breaks this large drop into small steps so that the energy can be captured in the proton gradient rather than lost as heat.

#### Elastic Potential Energy

Energy can be stored by deforming a structure. Examples:

- **Titin and elastin** in muscle and arterial walls store energy when stretched and release it on recoil.
- **Tendons** such as the Achilles tendon store and return elastic energy during running.
- **Tension in the cytoskeleton** and in DNA supercoiling (torsional strain stored in negatively supercoiled DNA assists strand separation).
- **Protein conformational strain**, as in the "spring-loaded" influenza hemagglutinin that refolds during membrane fusion.

#### Gravitational Potential Energy

$$PE = mgh$$

Gravitational potential energy is usually negligible at the cellular scale but relevant at the organismal scale: water transport in tall trees (transpiration-cohesion mechanism must overcome gravity), blood pressure regulation in tall animals such as giraffes, and sedimentation of cells and organelles in centrifugation.

### Energy Transformations in Living Systems

```mermaid
flowchart LR
    L["Radiant energy: sunlight"] -->|"Photosynthesis"| C1["Chemical energy: glucose"]
    C1 -->|"Glycolysis and oxidative phosphorylation"| G["Electrochemical gradient: proton-motive force"]
    G -->|"ATP synthase"| A["Chemical energy: ATP"]
    A -->|"Myosin ATPase"| M["Mechanical energy: muscle contraction"]
    A -->|"Na/K-ATPase"| E["Electrical and gradient energy: membrane potential"]
    A -->|"Biosynthesis"| B["Chemical energy: macromolecules"]
    M --> H["Thermal energy: heat"]
    E --> H
    B --> H
```

#### Key Transduction Examples

| Process | Input form | Output form | Mediators |
| --- | --- | --- | --- |
| Photosynthesis (light reactions) | Radiant | Chemical (ATP, NADPH) and electrochemical (ΔpH) | Chlorophyll, photosystems, ATP synthase |
| Calvin cycle | Chemical (ATP, NADPH) | Chemical (carbohydrate) | Rubisco, other enzymes |
| Cellular respiration | Chemical (glucose) | Chemical (ATP), electrochemical, heat | Dehydrogenases, electron transport chain |
| Muscle contraction | Chemical (ATP) | Mechanical, heat | Actin, myosin |
| Nerve conduction | Electrochemical gradient | Electrical signal | Voltage-gated channels |
| Bioluminescence | Chemical | Radiant (light) | Luciferin, luciferase |
| Vision | Radiant | Electrical (neural signal) | Rhodopsin, transducin cascade |
| Thermogenesis | Electrochemical or chemical | Thermal | UCP1, futile cycles |

#### Efficiency of Energy Conversion

Efficiency is the fraction of input energy captured as useful output:

$$\eta = \frac{E_{useful}}{E_{input}} \times 100\%$$

**Example: Efficiency of Aerobic Glucose Oxidation**

Complete oxidation of glucose has a standard free energy change of about −2870 kJ/mol. If the cell produces roughly 30 ATP (a widely cited modern estimate, with older textbooks using 36-38), and each ATP stores about 50 kJ/mol under cellular conditions:

$$\eta = \frac{(30)(50\ \text{kJ/mol})}{2870\ \text{kJ/mol}} \times 100\% \approx 52\%$$

**Output**

Roughly 40-55% of the free energy in glucose is captured in ATP depending on the assumptions, with the rest dissipated as heat. This compares favorably with most engineered engines, which typically achieve below 40% efficiency. The ATP yield per glucose varies with the shuttle systems used and the P/O ratios, so the exact figure depends on the cell type.

**Photosynthetic efficiency** is considerably lower in practice. Theoretical maxima for conversion of sunlight to biomass are often cited at roughly 4.6% for C3 plants and 6% for C4 plants, and typical measured field values are lower, around 1% or less over a growing season. The values differ across crops, climates, and methods of calculation.

### Energy Carriers and Currency

Cells couple energy-releasing (exergonic) and energy-requiring (endergonic) reactions through a small set of shared intermediates.

| Carrier | Form of energy carried | Typical role |
| --- | --- | --- |
| ATP | Phosphoryl-transfer potential | Universal energy currency |
| GTP | Phosphoryl-transfer potential | Protein synthesis, signal transduction |
| NADH | Electrons (reducing power) at high potential | Catabolic electron carrier delivering to respiration |
| NADPH | Electrons (reducing power) | Anabolic reductions, antioxidant defense |
| FADH₂ | Electrons | Electron input at Complex II of the ETC |
| Acetyl-CoA, succinyl-CoA | Thioester energy | Acyl-group transfer |
| Ion gradients (H⁺, Na⁺) | Electrochemical energy | Transport, ATP synthesis, flagellar rotation |
| Creatine phosphate | Phosphoryl-transfer potential | Rapid ATP buffering in muscle |

**ATP turnover**

A resting adult human hydrolyzes and regenerates roughly their own body weight in ATP each day (on the order of 40-60 kg), even though the body holds only tens of grams of ATP at any moment, which shows how rapidly the ATP/ADP pool is recycled. These are approximate textbook estimates.

### Thermodynamic Principles Governing Energy Forms

#### First Law: Conservation of Energy

$$\Delta U = q + w$$

where $\Delta U$ is the change in internal energy of the system, $q$ is heat absorbed by the system, and $w$ is work done on the system. Sign conventions vary between textbooks, so verify which convention a source uses.

**Enthalpy** ($H = U + PV$) is typically used for biological reactions occurring at constant pressure, so that $\Delta H \approx q_p$. Because volume changes in aqueous biochemical reactions are small, $\Delta H \approx \Delta U$ in most cases.

#### Second Law: Entropy

The entropy of an isolated system never decreases. For a system in contact with surroundings:

$$\Delta S_{universe} = \Delta S_{system} + \Delta S_{surroundings} \geq 0$$

Living organisms maintain low internal entropy by exporting entropy (as heat and as simple, high-entropy waste molecules such as CO₂ and H₂O) to their surroundings, so they do not violate the second law. They are **open systems** held far from equilibrium by continuous energy flow.

#### Gibbs Free Energy

Free energy combines the two laws to predict spontaneity at constant temperature and pressure:

$$\Delta G = \Delta H - T\Delta S$$

- $\Delta G < 0$: exergonic and spontaneous.
- $\Delta G > 0$: endergonic and requires energy input.
- $\Delta G = 0$: equilibrium.

For a reaction $A + B \rightleftharpoons C + D$, the relationship to concentrations is:

$$\Delta G = \Delta G^{\circ} + RT\ln\frac{[C][D]}{[A][B]}$$

and at equilibrium:

$$\Delta G^{\circ} = -RT\ln K_{eq}$$

**Example: Coupled Reactions**

Glucose phosphorylation is unfavorable on its own, but is driven by coupling to ATP hydrolysis.

- Glucose + P$_i$ → Glucose 6-phosphate + H₂O: $\Delta G^{\circ\prime} = +13.8$ kJ/mol
- ATP + H₂O → ADP + P$_i$: $\Delta G^{\circ\prime} = -30.5$ kJ/mol

$$\text{Glucose} + ATP \rightarrow \text{Glucose 6-phosphate} + ADP$$



$$\Delta G^{\circ\prime}_{net} = +13.8 + (-30.5) = -16.7\ \text{kJ/mol}$$

**Output**

The net reaction is exergonic, which is why hexokinase and glucokinase can effectively trap glucose inside the cell as glucose 6-phosphate.

### Worked Problems

#### Problem 1: Photon Energy

*Calculate the energy per mole of photons for blue light at 450 nm.*

$$E_{mol} = \frac{N_A hc}{\lambda} = \frac{(6.022 \times 10^{23})(6.626 \times 10^{-34})(2.998 \times 10^{8})}{450 \times 10^{-9}} \approx 2.66 \times 10^{5}\ \text{J/mol}$$

About 266 kJ/mol, higher than the 176 kJ/mol at 680 nm, because shorter wavelengths carry more energy per photon.

#### Problem 2: Free Energy of a Concentration Gradient

*Calculate the free energy needed to pump Ca²⁺ (uncharged-solute approximation, ignoring membrane potential) from a cytosolic concentration of 100 nM to an extracellular concentration of 1 mM at 310 K.*

$$\Delta G = RT\ln\frac{c_{out}}{c_{in}} = (8.314)(310)\ln\frac{1\times10^{-3}}{1\times10^{-7}} = (2577)\ln(10^{4}) \approx 2577 \times 9.21 \approx 23.7\ \text{kJ/mol}$$

A real calculation for Ca²⁺ also adds the electrical term $zF\Delta\psi$, which further increases the cost because the cell interior is negative and calcium is divalent.

#### Problem 3: Electron Transfer Energetics

*Succinate oxidation to fumarate by FAD has a small $\Delta E^{\circ\prime}$ of about +0.01 V when coupled to FAD/FADH₂ ($E^{\circ\prime} \approx -0.04$ V for the succinate dehydrogenase flavin couple versus about $+0.03$ V for fumarate/succinate). Estimate whether this reaction could drive proton pumping directly.*

With only about 0.01-0.07 V available, $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$ is on the order of a few kJ/mol (for $n=2$ and $\Delta E = 0.01$ V, about −1.9 kJ/mol), far too little to pump protons. This is why Complex II does not pump protons, whereas Complexes I, III, and IV, which span much larger potential drops, do. Values are approximate and vary with the redox couple and conditions.

#### Problem 4: Identify the Energy Form

| Scenario | Dominant energy form |
| --- | --- |
| A glucose molecule in a cell | Chemical (potential) |
| A phosphorylated creatine in muscle | Chemical (phosphoryl-transfer potential) |
| An action potential traveling down an axon | Electrical (and ionic gradient) |
| A cheetah sprinting | Mechanical (kinetic), with heat |
| A firefly flash | Radiant, derived from chemical energy |
| Water rising in a redwood xylem | Gravitational potential, driven by evaporation (thermal energy and water potential) |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| ATP "stores" energy in its phosphate bonds like a battery | Energy is released because products are more stable than reactants; the bond breakage itself requires energy input |
| Energy is "used up" by cells | Energy is conserved; it is converted to heat and other forms, not destroyed |
| Living things violate the Second Law of Thermodynamics | Organisms are open systems that increase the total entropy of the universe |
| Heat and temperature are the same | Heat is energy transferred; temperature measures average molecular kinetic energy |
| Enzymes supply energy to reactions | Enzymes lower activation energy; they do not change $\Delta G$ of the overall reaction |
| Food calories are the same as physics calories | A nutritional Calorie equals 1000 small calories (1 kcal) |
| A negative $\Delta G^{\circ\prime}$ means a reaction is fast | $\Delta G$ describes thermodynamic favorability, not rate |

### Conclusion

Energy in biological systems occurs as kinetic forms (thermal, mechanical, radiant, electrical) and potential forms (chemical, gradient, electrochemical, redox, elastic, gravitational). Cells capture radiant or chemical energy, store it in molecular structures and ion gradients, and shuttle it through carriers such as ATP and NADH to power work. Every transformation obeys conservation of energy and ends with some energy dispersed as heat. Quantitative tools such as the photon energy equation, $\Delta G = RT\ln(c_2/c_1)$, $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$, and the Gibbs free energy relationship let one predict which processes are energetically feasible and how efficiently energy is used.

**Related Topics**

- First and Second Laws of Thermodynamics
- Gibbs free energy, enthalpy, and entropy
- Exergonic and endergonic reactions and reaction coupling
- ATP structure, hydrolysis, and the ATP cycle
- Redox reactions and electron carriers
- Chemiosmosis and the proton-motive force
- Photosynthesis: light reactions and energy capture
- Cellular respiration and oxidative phosphorylation
- Enzyme catalysis and activation energy
- Membrane potential and active transport
- Metabolic rate and thermoregulation
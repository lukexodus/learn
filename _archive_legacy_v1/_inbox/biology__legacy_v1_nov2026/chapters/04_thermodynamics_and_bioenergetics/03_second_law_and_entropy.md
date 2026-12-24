## Second Law and Entropy


### Overview

The Second Law of Thermodynamics sets the direction of spontaneous change in physical, chemical, and biological systems. **Entropy** ($S$) is the state function that quantifies this directionality. It can be read as a measure of how many microscopic arrangements (microstates) are consistent with a system's macroscopic state, or of how widely energy is dispersed among those arrangements.

In biology the Second Law explains why proteins fold, why lipids self-assemble into membranes, why diffusion and osmosis occur, and why cells must continually consume free energy to stay organized. It also resolves the apparent paradox that living organisms are highly ordered: organisms are open systems that maintain local order by exporting entropy to their surroundings.

**Key Points**

- The entropy of an isolated system never decreases. For any real (irreversible) process, the total entropy of system plus surroundings increases.
- Entropy has three complementary definitions: thermodynamic (heat divided by temperature), statistical (the logarithm of the number of microstates), and informational (missing information about the microstate).
- At constant temperature and pressure, the Second Law reduces to the criterion $\Delta G \le 0$, where $G$ is the Gibbs free energy.
- Living organisms are open, non-equilibrium systems. They maintain low internal entropy by importing low-entropy energy (sunlight, reduced fuels) and exporting high-entropy heat and waste.
- Many central biological phenomena are entropy-driven, including the hydrophobic effect, membrane and micelle assembly, counterion release on DNA binding, and the assembly of some viral capsids.
- At molecular scales, the Second Law holds statistically. Individual molecules show fluctuations, including transient apparent "violations," and fluctuation theorems quantify them.

### Thermodynamic Foundations

The following terms are needed to state the Second Law precisely.

- **System and surroundings:** The system is the part of the universe under study (a cell, a protein solution, a reaction mixture). Everything else is the surroundings. An *isolated* system exchanges neither matter nor energy, a *closed* system exchanges energy only, and an *open* system exchanges both. Organisms and cells are open systems.
- **First Law:** Energy is conserved. For a closed system, $\Delta U = q + w$, where $U$ is internal energy, $q$ is heat absorbed by the system, and $w$ is work done on the system. The First Law says nothing about which direction a process runs.
- **Enthalpy:** $H = U + PV$. At constant pressure, $\Delta H$ equals the heat exchanged, $q_P$.
- **Gibbs free energy:** $G = H - TS$. At constant temperature $T$ and pressure $P$, $\Delta G = \Delta H - T\Delta S$ is the energy available to do non-expansion (useful) work.
- **State function:** A quantity (like $S$, $H$, $G$) that depends only on the current state of the system and not on the path taken.

### Statements of the Second Law

The Second Law has several equivalent formulations.

| Formulation | Statement |
| --- | --- |
| Clausius | Heat does not flow spontaneously from a colder body to a hotter body. |
| Kelvin–Planck | No cyclic process can convert heat from a single reservoir entirely into work. |
| Entropy form | For an isolated system, $\Delta S \ge 0$. Equality holds only for reversible processes. |
| Universe form | $\Delta S_{univ} = \Delta S_{sys} + \Delta S_{surr} \ge 0$ for any process. |

#### Heat engines and the isothermal cell

The maximum efficiency of a heat engine operating between a hot reservoir at $T_h$ and a cold reservoir at $T_c$ (the Carnot limit) is:

$$\eta_{max} = 1 - \frac{T_c}{T_h}$$

A cell, however, is essentially isothermal. Temperature differences across a single cell are negligible, so $T_h \approx T_c$ and the Carnot efficiency approaches zero. Cells therefore cannot function as heat engines. They are **isothermal chemical engines** that extract work from *chemical free energy*: concentration gradients, electrochemical gradients, and reactions with negative $\Delta G$. The heat they release is a by-product that carries entropy out of the cell.

### Entropy: Three Complementary Definitions

#### Thermodynamic (Clausius) definition

For a reversible heat exchange $\delta q_{rev}$ at absolute temperature $T$:

$$dS = \frac{\delta q_{rev}}{T}$$

For any real process, the Clausius inequality gives:

$$dS \ge \frac{\delta q}{T}$$

Entropy is expressed in J/(mol·K) or J/K. The same heat produces a larger entropy change at lower temperature, which is why dispersing a given amount of heat into a cold environment generates more entropy than into a hot one.

#### Statistical (Boltzmann–Gibbs) definition

If a macrostate can be realized in $W$ equally probable microstates:

$$S = k_B \ln W$$

where $k_B = 1.380649\times10^{-23}$ J/K. The molar gas constant is $R = N_A k_B \approx 8.314$ J/(mol·K). When microstates have unequal probabilities $p_i$, the Gibbs formula applies:

$$S = -k_B \sum_i p_i \ln p_i$$

For a system in thermal equilibrium at temperature $T$, the probabilities follow the Boltzmann distribution:

$$p_i = \frac{e^{-E_i/k_BT}}{Z}, \qquad Z = \sum_i e^{-E_i/k_BT}$$

where $Z$ is the partition function. The Helmholtz free energy and entropy follow from it:

$$F = -k_BT\ln Z, \qquad S = -\left(\frac{\partial F}{\partial T}\right)_V$$

#### Informational (Shannon) definition

The Shannon information entropy, in bits, is $H = -\sum_i p_i \log_2 p_i$. It is related to thermodynamic entropy by:

$$S = k_B \ln 2 \cdot H$$

Entropy can therefore be read as the information needed to specify the exact microstate, given only the macrostate.

#### The Third Law and reference values

The Third Law states that the entropy of a perfect crystal approaches zero as $T \to 0$ K. This allows *absolute* molar entropies to be tabulated. Representative values at 25 °C (approximate):

| Substance | $S^\circ$ J/(mol·K) |
| --- | --- |
| Ice (near 0 °C) | ~41 |
| Liquid water | ~70 |
| Water vapor | ~189 |
| Glucose (solid) | ~212 |
| $O_2$ (gas) | ~205 |
| $CO_2$ (gas) | ~214 |

Entropy increases with phase "freedom" (solid < liquid < gas), with molecular complexity, and with temperature. Ice also retains a small *residual entropy* because hydrogen-bond orientations are not unique at 0 K. Pauling's estimate is $R\ln(3/2)\approx 3.37$ J/(mol·K).

### Entropy Change Calculations

| Process | Entropy change |
| --- | --- |
| Isothermal expansion of ideal gas | $\Delta S = nR\ln(V_2/V_1)$ |
| Heating at constant pressure (constant $C_P$) | $\Delta S = C_P\ln(T_2/T_1)$ |
| Phase transition at $T_{trans}$ | $\Delta S = \Delta H_{trans}/T_{trans}$ |
| Ideal mixing | $\Delta S_{mix} = -nR\sum_i x_i\ln x_i$ |
| Solute moved from concentration $c_1$ to $c_2$ (ideal, uncharged) | $\Delta S = -R\ln(c_2/c_1)$ per mole |
| Chemical reaction | $\Delta S^\circ = \sum S^\circ_{products} - \sum S^\circ_{reactants}$ |
| Two-state unfolding at melting temperature $T_m$ | $\Delta S_m = \Delta H_m/T_m$ |
| Temperature dependence with heat capacity change $\Delta C_P$ | $\Delta S(T) = \Delta S(T_0) + \Delta C_P\ln(T/T_0)$ |

For example, ice melting at 273.15 K with $\Delta H_{fus}\approx 6.01$ kJ/mol gives $\Delta S = 6010/273.15 \approx 22.0$ J/(mol·K), a gain in entropy as the ordered lattice becomes a liquid.

### Universe-Level Accounting and Free Energy

A biochemical reaction in a cell exchanges heat with its surroundings. At constant $T$ and $P$, the heat absorbed by the surroundings equals $-\Delta H_{sys}$, so:

$$\Delta S_{surr} = -\frac{\Delta H_{sys}}{T}$$

Substituting into the universe form of the Second Law:

$$\Delta S_{univ} = \Delta S_{sys} - \frac{\Delta H_{sys}}{T}$$

Multiplying by $-T$ gives the Gibbs free energy change:

$$-T\Delta S_{univ} = \Delta H_{sys} - T\Delta S_{sys} = \Delta G$$

The criterion $\Delta S_{univ} \ge 0$ is thus equivalent to $\Delta G \le 0$ for the system alone. Free energy is the Second Law expressed in terms of system properties only.

Related relationships connect $\Delta G$ to composition and equilibrium:

$$\Delta G = \Delta G^\circ + RT\ln Q, \qquad \Delta G^\circ = -RT\ln K$$



$$\ln K = -\frac{\Delta H^\circ}{RT} + \frac{\Delta S^\circ}{R}$$

The last equation is the van't Hoff relation. It lets $\Delta H^\circ$ and $\Delta S^\circ$ be estimated from how the equilibrium constant varies with temperature.

```mermaid
flowchart TD
    A["Process at constant T and P"] --> B["Determine ΔH_sys and ΔS_sys"]
    B --> C["Surroundings: ΔS_surr = -ΔH_sys / T"]
    C --> D["ΔS_univ = ΔS_sys + ΔS_surr"]
    D --> E{"Sign of ΔS_univ"}
    E -->|"Greater than 0"| F["Spontaneous: ΔG < 0 (exergonic)"]
    E -->|"Equal to 0"| G["Equilibrium: ΔG = 0"]
    E -->|"Less than 0"| H["Non-spontaneous: ΔG > 0 (endergonic), requires coupling to an exergonic process"]
```

#### Sign combinations of enthalpy and entropy

| $\Delta H$ | $\Delta S_{sys}$ | Spontaneity | Biological illustration |
| --- | --- | --- | --- |
| Negative | Positive | Spontaneous at all temperatures | Oxidation of glucose to $CO_2$ and $H_2O$ |
| Positive | Positive | Spontaneous at high $T$ (entropy-driven) | Hydrophobic association at moderate temperature; DNA melting; thermal protein unfolding |
| Negative | Negative | Spontaneous at low $T$ (enthalpy-driven) | Protein folding driven by packing and hydrogen bonding; DNA hybridization |
| Positive | Negative | Non-spontaneous at all temperatures | Reverse of the first case; needs external free-energy input |

For the two mixed cases, the crossover temperature (where $\Delta G = 0$) is $T = \Delta H/\Delta S$, assuming $\Delta H$ and $\Delta S$ are temperature-independent. Real biomolecular processes often have non-zero $\Delta C_P$, so both quantities vary with temperature.

### Open Systems, Living Matter, and Entropy Export

#### Entropy balance of an open system

For an open system, the entropy change is split into an exchange term and an internal production term (Prigogine's formulation):

$$\frac{dS}{dt} = \frac{d_eS}{dt} + \frac{d_iS}{dt}$$

- $d_iS/dt \ge 0$ is the entropy *produced* by irreversible processes inside the system (metabolism, diffusion, friction, chemical reactions). The Second Law requires this term to be non-negative.
- $d_eS/dt$ is the entropy *exchanged* with the surroundings through heat and matter flow. It can be positive or negative.

A living organism in a steady state has $dS/dt \approx 0$, so:

$$\frac{d_eS}{dt} = -\frac{d_iS}{dt} \le 0$$

The organism exports entropy at a rate equal to its internal entropy production. Order is not created from nothing. It is maintained by a continuous flux of low-entropy energy in and high-entropy energy (heat) and waste out. Schrödinger described this in 1944 by saying organisms "feed on negative entropy."

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" aria-labelledby="svgtitle">
<title id="svgtitle">Entropy Flow Through a Living System (svg_diagram)</title>
<rect width="760" height="400" fill="#ffffff" />
<text x="380" y="30" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Entropy Flow Through a Living System (svg_diagram)</text>
<rect x="20" y="80" width="190" height="150" rx="8" fill="#fff3cd" stroke="#b8860b" stroke-width="2" />
<text x="115" y="108" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Energy source</text>
<text x="115" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Sunlight (photons from</text>
<text x="115" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">a ~5800 K source) or</text>
<text x="115" y="172" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">reduced organic fuel</text>
<text x="115" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" font-style="italic" fill="#111111">LOW entropy per unit energy</text>
<rect x="290" y="70" width="180" height="170" rx="8" fill="#d4edda" stroke="#2e7d32" stroke-width="2" />
<text x="380" y="98" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Organism / Cell</text>
<text x="380" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Maintains ordered structure</text>
<text x="380" y="148" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Steady state: dS/dt = 0</text>
<text x="380" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Internal production</text>
<text x="380" y="188" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">d_iS/dt is at least 0</text>
<text x="380" y="216" text-anchor="middle" font-family="sans-serif" font-size="12" font-style="italic" fill="#111111">Local order is maintained</text>
<rect x="550" y="80" width="190" height="150" rx="8" fill="#f8d7da" stroke="#a94442" stroke-width="2" />
<text x="645" y="108" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Environment</text>
<text x="645" y="136" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Heat (~300 K), CO2, H2O,</text>
<text x="645" y="154" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">and other waste molecules</text>
<text x="645" y="204" text-anchor="middle" font-family="sans-serif" font-size="12" font-style="italic" fill="#111111">HIGH entropy per unit energy</text>
<line x1="212" y1="160" x2="288" y2="160" stroke="#333333" stroke-width="2.5" marker-end="url(#arrowhead)" />
<text x="250" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">low S in</text>
<line x1="472" y1="160" x2="548" y2="160" stroke="#333333" stroke-width="2.5" marker-end="url(#arrowhead)" />
<text x="510" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">high S out</text>
<rect x="60" y="280" width="640" height="95" rx="8" fill="#e7f1ff" stroke="#1f5fa8" stroke-width="2" />
<text x="380" y="308" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Entropy balance: dS/dt = d_eS/dt + d_iS/dt</text>
<text x="380" y="332" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">d_iS/dt is always at least 0; d_eS/dt can be negative (entropy export)</text>
<text x="380" y="355" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Total entropy (organism + environment) still increases</text>
</svg>

#### Earth's entropy budget

Earth absorbs sunlight, which is radiation characteristic of a source near 5800 K. It re-emits roughly the same total energy as infrared radiation characteristic of an effective temperature near 255 K. Because energy is conserved but the photon temperature drops, each absorbed solar photon is re-emitted as on the order of twenty lower-energy infrared photons. The outgoing radiation carries far more entropy than the incoming radiation. Photosynthesis and the biosphere draw on this entropy difference to build and maintain order.

#### Non-equilibrium thermodynamics

- **Entropy production rate:** In irreversible processes, $\sigma = \sum_k J_k X_k \ge 0$, the sum of products of fluxes $J_k$ (flows of matter, charge, or heat) and conjugate thermodynamic forces $X_k$ (gradients of chemical potential, voltage, temperature).
- **Linear regime:** Near equilibrium, fluxes are linear in forces, $J_i = \sum_k L_{ik}X_k$, with Onsager reciprocity $L_{ik} = L_{ki}$. In this regime Prigogine's theorem states that a stationary state has *minimum* entropy production for the imposed constraints.
- **Far from equilibrium:** Dissipative structures (convection cells, oscillating chemical reactions such as the Belousov–Zhabotinsky reaction) can self-organize while producing entropy. Reaction–diffusion mechanisms of the Turing type are widely proposed as models of biological pattern formation [Inference: they are models, and their direct role in specific developmental patterns is established only for some systems].
- **Extremal principles:** Principles such as "maximum entropy production" have been proposed for non-equilibrium steady states, but their general validity is debated [Speculation].

### Entropy-Driven Biomolecular Processes

Because $\Delta G = \Delta H - T\Delta S$, the entropy of the *system and its solvent* matters for every biomolecular process. Many events involve opposing entropy changes whose balance sets the outcome.

#### The hydrophobic effect

When a nonpolar molecule (or nonpolar side chain) is placed in water, nearby water molecules must reorganize their hydrogen-bond network around it. This reduces the entropy of the water, a classical interpretation known as "iceberg" or clathrate-like ordering. When nonpolar groups cluster together, they bury nonpolar surface area and release some of this constrained water into the bulk, which *increases* the solvent's entropy.

Key quantitative and conceptual points:

- Transferring a hydrocarbon from a nonpolar liquid to water is unfavorable at room temperature mainly because of a negative entropy change, while $\Delta H$ is small.
- The unfavorable free energy of transfer scales approximately with the nonpolar surface area exposed, on the order of 20–30 cal/(mol·Å²) (roughly 80–125 J/(mol·Å²)). Values depend on the model system and method.
- Hydrophobic hydration has a large positive heat capacity change $\Delta C_P$. This makes $\Delta H$ and $\Delta S$ strongly temperature-dependent. Hydrophobic association is typically entropy-driven at low-to-moderate temperatures and becomes more enthalpy-driven at higher temperatures.
- For protein unfolding, the entropies per gram of various globular proteins converge near ~385 K (approximately 112 °C), consistent with the idea that hydrophobic hydration entropy vanishes at that temperature.
- The literal "iceberg" picture is a simplification. Modern treatments emphasize that the behavior of water depends on solute size: small solutes are accommodated by reorganizing hydrogen bonds, while large surfaces force water to lose hydrogen bonds at the interface (a dewetting-like effect).

#### Protein folding

Folding of a polypeptide into its native structure involves several entropy terms:

- **Chain conformational entropy ($\Delta S_{conf}$):** Strongly negative. The unfolded chain samples an enormous number of conformations, and the folded state samples very few.
- **Solvent entropy ($\Delta S_{solv}$):** Positive, because burial of nonpolar side chains releases ordered water (hydrophobic effect).
- **Enthalpy:** Packing interactions (van der Waals), hydrogen bonds, and electrostatics contribute a favorable $\Delta H$, partly offset by the cost of desolvating polar groups.

The net stability is small. Many small globular proteins have a folding free energy of roughly 20–65 kJ/mol (about 5–15 kcal/mol) at 25 °C, the difference of large opposing terms (values vary widely among proteins and conditions). Because of this marginal stability, proteins can unfold with modest changes in temperature, pH, or denaturants, and many proteins unfold at *low* temperature as well (cold denaturation), a consequence of large $\Delta C_P$.

**Levinthal's paradox** points out that a chain cannot find its native state by random search. A 100-residue chain with only 3 states per residue has $3^{100}\approx 5\times10^{47}$ conformations. The resolution is the *folding funnel* picture: the energy landscape is biased toward the native state, so conformational entropy is lost progressively as the chain descends the funnel rather than being sampled randomly.

#### Ligand binding and enthalpy–entropy compensation

When a ligand binds a protein:

- Both molecules lose translational and rotational entropy (they become one rigid-body complex). Estimates for the cost of this "cratic" or rigid-body entropy loss are on the order of tens of J/(mol·K) at a 1 M standard state, with considerable variation between estimates.
- Side chains and ligand rotors lose some conformational freedom.
- Water and ions released from binding surfaces gain entropy.

Isothermal titration calorimetry (ITC) measures $\Delta H$ and $K$ directly, from which $\Delta G$ and $T\Delta S$ follow. A frequently observed pattern is **enthalpy–entropy compensation**: modifications that improve binding enthalpy are accompanied by an entropy penalty, so $\Delta G$ changes less than either term. The generality and physical origin of compensation remain debated, because correlated experimental errors between $\Delta H$ and $T\Delta S$ can mimic it.

#### Nucleic acids and counterion release

DNA is a polyelectrolyte surrounded by condensed counterions (such as $Na^+$, $Mg^{2+}$). When a cationic protein binds DNA, counterions are released into the bulk solution. The entropy gain of released ions is a major favorable contribution to binding, which is why binding affinity of many DNA-binding proteins depends strongly on salt concentration (higher salt reduces the entropy benefit and weakens binding). Duplex formation also involves a loss of strand entropy balanced by enthalpic base-stacking and hydrogen-bonding contributions.

#### Self-assembly

- **Micelles and bilayers:** Amphiphilic lipids aggregate because burial of hydrocarbon tails releases water. The process is largely entropy-driven, and the critical micelle concentration is a direct consequence of the balance between this gain and the loss of lipid translational and conformational freedom. Order at the supramolecular level increases while total entropy (including water) also increases.
- **Viral capsid and cytoskeletal assembly:** Assembly of tobacco mosaic virus coat protein and polymerization of actin or tubulin are classic examples of endothermic, entropy-driven assembly, with water and ion release providing the entropy gain. Polymerization is therefore favored at higher temperature in some of these systems.
- **Macromolecular crowding:** In a crowded cytoplasm, excluded-volume effects increase the entropy of the whole mixture when macromolecules associate (the volume available to other crowders grows), favoring compact and associated states.

#### Diffusion and osmosis

Diffusion of solute down a concentration gradient, and the flow of water across a semipermeable membrane toward higher solute concentration, are both entropy-driven. The osmotic pressure of a dilute solution, $\Pi = cRT$ (van't Hoff equation), is the pressure required to offset the entropic tendency of solvent to dilute the solute.

### Entropy and Metabolism

#### Glucose oxidation as an entropy-producing process

Consider the oxidation:

$$C_6H_{12}O_6 + 6\,O_2 \rightarrow 6\,CO_2 + 6\,H_2O$$

One complex molecule plus six oxygen molecules (7 molecules) become twelve small molecules, and solid glucose becomes gaseous $CO_2$ plus liquid water. Using standard tabulated values for glucose(s), $O_2$(g), $CO_2$(g), and $H_2O$(l) at 25 °C (approximate):

- $\Delta H^\circ \approx -2803$ kJ/mol
- $\Delta S^\circ_{sys} = [6(213.8)+6(69.9)] - [212.1+6(205.1)] \approx +259$ J/(mol·K)
- $\Delta G^\circ = \Delta H^\circ - T\Delta S^\circ \approx -2803 - 77 \approx -2880$ kJ/mol

The surroundings absorb the released heat: $\Delta S_{surr} = 2{,}803{,}000/298.15 \approx +9{,}401$ J/(mol·K). The total is $\Delta S_{univ}\approx +9{,}660$ J/(mol·K). The entropy increase of the *surroundings* (heat dispersal) is roughly 36 times larger than the entropy increase of the reacting system, so heat release is the dominant entropy contribution for strongly exothermic metabolism. Exact values depend on the physical states and reference conditions chosen (for dissolved glucose at pH 7, the biochemical standard value is near −2870 kJ/mol).

#### ATP and coupling

ATP hydrolysis, $ATP + H_2O \rightarrow ADP + P_i$, has a standard biochemical free energy of about −30.5 kJ/mol. In cells, because ATP, ADP, and $P_i$ concentrations are held far from equilibrium, the actual $\Delta G$ is typically more negative, roughly −50 to −65 kJ/mol (values vary by cell type, pH, and $Mg^{2+}$ concentration). An endergonic reaction ($\Delta G_1 > 0$) can be driven when coupled to ATP hydrolysis if the sum is negative:

$$\Delta G_{total} = \Delta G_1 + \Delta G_{ATP} < 0$$

In terms of the Second Law, the coupled process produces a net increase in universe entropy. The entropy decrease associated with, for example, synthesizing a polymer is paid for by the entropy increase from hydrolysis and heat release.

#### Energy conversion efficiency

Metabolic efficiency can be estimated as the fraction of glucose free energy captured in ATP. Using roughly 30 ATP per glucose in aerobic respiration (estimates range from about 28 to 32), the captured free energy is about 30 × 30.5 ≈ 915 kJ using standard values (~32% of 2870 kJ), or approximately 50–60% if the *in vivo* free energy of ATP is used. The remainder is dissipated as heat, as required by the Second Law. Across ecosystems, energy transfer between trophic levels is often cited as roughly 10% (typical range ~5–20%), with the rest dissipated as heat.

#### Concentration gradients

The free energy to transport one mole of an uncharged solute from concentration $c_1$ to $c_2$ is:

$$\Delta G = RT\ln\frac{c_2}{c_1}$$

For an ion of charge $z$ crossing a membrane with potential difference $\Delta\psi$:

$$\Delta G = RT\ln\frac{c_2}{c_1} + zF\Delta\psi$$

where $F$ is the Faraday constant (about 96,485 C/mol). The first term is the *entropic* cost of concentrating the solute and the second is the electrical work.

### Molecular-Scale Thermodynamics

#### Thermal energy and fluctuations

At 25 °C, $k_BT \approx 4.1\times10^{-21}$ J, or about 4.1 pN·nm, or about 2.5 kJ/mol. Molecular machines operate at energy scales of only a few $k_BT$ per step, so thermal fluctuations are comparable to the work being done. The Second Law applies to ensembles. For a single molecule, trajectories with *negative* entropy production occur with a probability that decays exponentially with the magnitude of the entropy decrease.

#### Fluctuation theorems

- **Crooks fluctuation theorem:** Relates the probability of a forward trajectory with work $W$ to that of the time-reversed trajectory.
- **Jarzynski equality:** $\langle e^{-W/k_BT}\rangle = e^{-\Delta F/k_BT}$. It allows equilibrium free energy differences to be computed from repeated non-equilibrium measurements, for example single-molecule pulling experiments on RNA hairpins or proteins with optical tweezers or atomic force microscopy.

These results show the Second Law as a statistical statement, recovered exactly when averaging over many trajectories.

#### Information and the Landauer limit

Erasing one bit of information in a system at temperature $T$ must dissipate at least:

$$Q_{min} = k_BT\ln 2$$

At 37 °C (310.15 K) this is about $2.97\times10^{-21}$ J per bit. This result resolves the Maxwell's demon paradox, since the demon's memory must eventually be erased. It also provides a thermodynamic lower bound for biological information processing, such as copying DNA or sensing the environment.

#### Kinetic proofreading

Equilibrium discrimination between a correct and an incorrect substrate is limited by the free energy difference between them. Hopfield (1974) and Ninio (1975) showed that irreversible, energy-consuming proofreading steps can reduce error rates well below the equilibrium limit. Biological examples include aminoacyl-tRNA selection on the ribosome, aminoacylation, and DNA replication. The price of accuracy is entropy production: higher fidelity requires additional dissipation (for example GTP or ATP hydrolysis).

### Worked Examples

Numerical values below are approximate and depend on temperature, pH, ionic strength, and reference states.

**Example**

The script computes several quantities discussed in this topic: the thermodynamics of concentrating a solute, a toy conformational entropy estimate, the Landauer limit, entropy production by a resting human, and an illustrative two-state folding calculation.

```python
import math

R  = 8.314462618      # J/(mol K)
kB = 1.380649e-23     # J/K

def dG_transport(c_in, c_out, T=310.15):
    """Free energy (J/mol) to move an uncharged solute from c_out to c_in."""
    return R * T * math.log(c_in / c_out)

def dS_transport(c_in, c_out):
    """Entropy change (J/(mol K)) of the solute for the same transfer."""
    return -R * math.log(c_in / c_out)

def conformational_entropy(n_res, states_per_res):
    """Toy Boltzmann estimate in J/(mol K) per mole of chains."""
    return n_res * R * math.log(states_per_res)

def landauer(T=310.15):
    """Minimum heat (J) dissipated to erase one bit."""
    return kB * T * math.log(2)

def entropy_production(power_w, T_hot, T_cold):
    """Entropy production rate (W/K) for heat flow power_w from T_hot to T_cold."""
    return power_w * (1.0 / T_cold - 1.0 / T_hot)

def folding_thermo(dH, dS, T):
    """Two-state illustration with temperature-independent dH and dS."""
    dG = dH - T * dS
    Tm = dH / dS
    return dG, Tm

print(f"Transport 1 mM -> 100 mM at 310.15 K: dG = {dG_transport(100e-3, 1e-3)/1000:.2f} kJ/mol")
print(f"  solute dS = {dS_transport(100e-3, 1e-3):.1f} J/(mol K)")
S_toy = conformational_entropy(100, 3)
print(f"Toy chain (100 residues, 3 states each): S = {S_toy:.1f} J/(mol K)")
print(f"  T*S at 298.15 K = {298.15 * S_toy / 1000:.0f} kJ/mol")
print(f"Landauer limit at 310.15 K: {landauer():.2e} J per bit")
sigma = entropy_production(100.0, 310.15, 293.15)
print(f"Body entropy production: {sigma:.4f} W/K ({sigma * 86400:.0f} J/K per day)")
dG, Tm = folding_thermo(-250e3, -720.0, 298.15)
print(f"Illustrative folding: dG = {dG/1000:.1f} kJ/mol, Tm = {Tm - 273.15:.1f} C")
```

**Output**

```plaintext
Transport 1 mM -> 100 mM at 310.15 K: dG = 11.88 kJ/mol
  solute dS = -38.3 J/(mol K)
Toy chain (100 residues, 3 states each): S = 913.4 J/(mol K)
  T*S at 298.15 K = 272 kJ/mol
Landauer limit at 310.15 K: 2.97e-21 J per bit
Body entropy production: 0.0187 W/K (1616 J/K per day)
Illustrative folding: dG = -35.3 kJ/mol, Tm = 74.1 C
```

Interpretation of the results:

- **Concentrating a solute 100-fold** costs about 11.9 kJ/mol and decreases the solute's entropy by about 38 J/(mol·K). A hydrolysis of ATP at an in-cell free energy of about −50 kJ/mol could, in the ideal uncharged case with 1:1 stoichiometry, support a concentration ratio of up to roughly $e^{50000/RT}\approx10^{8}$.
- **The toy conformational entropy** ($T S\approx272$ kJ/mol) is far larger than typical folding stabilities of 20–65 kJ/mol. This shows that large entropy losses must be balanced by large enthalpic and solvent-entropy gains. The 3-states-per-residue model is a simplification: steric constraints reduce the real number of accessible conformations.
- **Body entropy production:** A resting human releases about 100 W (about 8.6 MJ/day, close to 2000 kcal/day). Treating this as heat flowing from 310.15 K to a 293.15 K room yields about 0.019 W/K, or about 1.6 kJ/K per day. This simplified model ignores matter exchange.
- **The illustrative folding values** ($\Delta H=-250$ kJ/mol, $\Delta S=-0.72$ kJ/(mol·K)) are hypothetical. They show an enthalpy-driven stable fold that melts at the temperature where $\Delta G=0$, $T=\Delta H/\Delta S\approx 347$ K, neglecting $\Delta C_P$.

### Common Misconceptions

- **"Entropy is disorder."** This is an imperfect shorthand. Entropy counts accessible microstates and energy dispersal. Systems can become more *ordered* in appearance while entropy increases, for example oil and water demixing (water gains entropy) or lipid bilayer formation.
- **"Life violates the Second Law."** The Second Law applies to the total entropy of system plus surroundings. Organisms are open systems, and the total entropy of organism plus environment always increases.
- **"Spontaneous means fast."** $\Delta G < 0$ describes thermodynamic favorability only. Rates depend on activation barriers, which enzymes lower without altering $\Delta G$.
- **"Negative $\Delta S_{sys}$ means a process cannot occur."** A process with $\Delta S_{sys} < 0$ is allowed if $\Delta S_{surr}$ compensates, equivalently if $\Delta G < 0$ (as with protein folding).
- **"Cells use heat to do work."** Cells are isothermal and use chemical free energy. Heat is a by-product that carries entropy out.

### Practice Problems

1. A reaction has $\Delta H = +30$ kJ/mol and $\Delta S = +100$ J/(mol·K). Above what temperature is it spontaneous?
2. Explain in terms of entropy why two nonpolar side chains associate in water even though no strong attractive bond forms between them.
3. A protein folds with $\Delta H = -300$ kJ/mol and $\Delta S = -0.9$ kJ/(mol·K). Compute $\Delta G$ at 310 K and the temperature at which the protein is half unfolded (ignore $\Delta C_P$).
4. Show that the Second Law $\Delta S_{univ}\ge 0$ is equivalent to $\Delta G \le 0$ at constant $T$ and $P$.
5. A cell is highly ordered and maintains a steady state. Where does the entropy go?

**Answers**

1. $T = \Delta H/\Delta S = 30{,}000/100 = 300$ K. The reaction is spontaneous above 300 K (about 27 °C).
2. Nonpolar surfaces force water into ordered, low-entropy arrangements. Association buries these surfaces and releases water into the bulk, so total entropy (system plus solvent) increases and $\Delta G$ is negative.
3. $\Delta G = -300 - (310)(-0.9) = -300 + 279 = -21$ kJ/mol. $T_m = \Delta H/\Delta S = 300/0.9 \approx 333$ K, about 60 °C.
4. At constant $T$ and $P$, $\Delta S_{surr} = -\Delta H_{sys}/T$, so $\Delta S_{univ} = \Delta S_{sys} - \Delta H_{sys}/T = -\Delta G/T$. Hence $\Delta S_{univ}\ge0 \iff \Delta G\le0$.
5. The cell exports entropy as heat and as waste molecules (mainly $CO_2$, $H_2O$, and other small products) to the surroundings, at a rate equal to its internal entropy production.

**Conclusion**

The Second Law of Thermodynamics states that the total entropy of a system and its surroundings always increases for irreversible processes. Entropy can be defined thermodynamically ($dS = \delta q_{rev}/T$), statistically ($S = k_B\ln W$), or informationally. At constant temperature and pressure it is equivalent to the free-energy criterion $\Delta G \le 0$. In biology this accounts for the hydrophobic effect, protein folding, membrane assembly, diffusion, and the necessity of continuous energy input. Living organisms sustain local order as open, non-equilibrium systems by importing low-entropy energy and exporting entropy to their surroundings. At the molecular scale the law is statistical, and fluctuation theorems, the Landauer principle, and kinetic proofreading quantify its consequences for molecular machines and biological information.

**Related Topics**

- Gibbs free energy, chemical potential, and equilibrium constants
- Enthalpy–entropy compensation and isothermal titration calorimetry
- Statistical mechanics of biomolecules and partition functions
- Protein folding landscapes, Levinthal's paradox, and cold denaturation
- Hydrophobic effect and water structure
- ATP hydrolysis, energy coupling, and phosphoryl-transfer potential
- Membrane potential, electrochemical gradients, and active transport
- Non-equilibrium thermodynamics, Onsager relations, and dissipative structures
- Fluctuation theorems and single-molecule force spectroscopy
- Information thermodynamics, the Landauer principle, and kinetic proofreading
- Ecological energetics and trophic efficiency
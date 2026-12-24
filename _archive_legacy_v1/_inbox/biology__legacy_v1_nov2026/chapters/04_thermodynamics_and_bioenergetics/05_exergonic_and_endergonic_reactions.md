## Exergonic and Endergonic Reactions

### Overview and Definitions

Chemical and biochemical processes are classified by the sign of the Gibbs free energy change ($\Delta G$), the thermodynamic quantity that predicts whether a process can proceed spontaneously at constant temperature and pressure.

| Term | Sign of ΔG | Free energy | Spontaneity (as written) | Typical biological role |
| --- | --- | --- | --- | --- |
| Exergonic | $\Delta G < 0$ | Released (system loses usable energy) | Thermodynamically favorable | Catabolism, ATP hydrolysis, ion flow down a gradient |
| Endergonic | $\Delta G > 0$ | Required (input of energy needed) | Not favorable without coupling | Anabolism, active transport, muscle contraction |
| At equilibrium | $\Delta G = 0$ | No net change | No net flux | Near-equilibrium metabolic steps |

"Spontaneous" in thermodynamics means energetically permitted. It says nothing about rate. A reaction can be strongly exergonic yet extremely slow without a catalyst.

### Thermodynamic Foundations

**Gibbs free energy** ($G$) is the portion of a system's energy available to do non-expansion work at constant temperature and pressure. For a process at constant $T$ and $P$:

$$\Delta G = \Delta H - T\Delta S$$

where $\Delta H$ is the enthalpy change (heat exchanged), $T$ is absolute temperature in kelvin, and $\Delta S$ is the entropy change of the system.

The sign of $\Delta G$ connects directly to the Second Law of Thermodynamics, which requires total entropy of system plus surroundings to increase for a spontaneous process:

$$\Delta S_{universe} = -\frac{\Delta G}{T}$$

A negative $\Delta G$ therefore corresponds to a positive $\Delta S_{universe}$. The maximum non-expansion work obtainable from a process is $w_{max} = -\Delta G$. Living cells are open systems that continuously exchange matter and energy with their surroundings, so they maintain a steady state far from equilibrium instead of reaching $\Delta G = 0$.

### Standard Versus Actual Free-Energy Change

Three related quantities are used, and confusing them is a frequent source of error.

| Quantity | Conditions | Meaning |
| --- | --- | --- |
| $\Delta G^{\circ}$ | All species at 1 M (gases at 1 atm), 25 °C, pH 0 ($[H^+] = 1$ M) | Chemistry-standard state |
| $\Delta G^{\circ\prime}$ | As above, but pH 7.0, $[H_2O] = 55.5$ M folded into the constant, usually with defined $Mg^{2+}$ | Biochemical standard state |
| $\Delta G$ | Actual concentrations in the cell or test tube | Determines the real direction of net flux |

The relationships among them are:

$$\Delta G = \Delta G^{\circ\prime} + RT \ln Q$$



$$\Delta G^{\circ\prime} = -RT \ln K'_{eq}$$



$$\Delta G = RT \ln \frac{Q}{K'_{eq}}$$

Here $R = 8.314\ \text{J mol}^{-1}\text{K}^{-1}$, $T$ is absolute temperature (310 K for 37 °C, giving $RT \approx 2.58$ kJ/mol), $Q$ is the mass-action ratio (reaction quotient) for the actual concentrations, and $K'_{eq}$ is the equilibrium constant under biochemical standard conditions.

The third equation gives the most useful intuition. If $Q < K'_{eq}$, the reaction is exergonic in the forward direction. If $Q > K'_{eq}$, the reverse direction is exergonic. If $Q = K'_{eq}$, the reaction is at equilibrium.

### Exergonic Reactions

An exergonic reaction releases free energy because the products have lower free energy than the reactants.

**Characteristics**

- $\Delta G < 0$ and $K'_{eq} > 1$ under standard conditions.
- The released free energy can be harvested by coupling to endergonic processes, dissipated as heat, or both.
- They proceed to equilibrium given sufficient time and a suitable catalyst.

**Biological examples**

- Hydrolysis of ATP to ADP and inorganic phosphate (Pi).
- Complete oxidation of glucose by cellular respiration.
- Hydrolysis of phosphoenolpyruvate (PEP), thioesters such as acetyl-CoA, and phosphocreatine.
- Dissipation of the proton gradient through ATP synthase (the downhill proton movement is exergonic).
- Exothermic combustion-like catabolic steps, such as the fatty-acid $\beta$-oxidation cycle overall.

### Endergonic Reactions

An endergonic reaction requires a net input of free energy because the products have higher free energy than the reactants.

**Characteristics**

- $\Delta G > 0$ and $K'_{eq} < 1$ under standard conditions.
- It will not proceed to a significant extent in the forward direction by itself.
- It can proceed if coupled to an exergonic reaction, or if actual concentrations make $Q$ small enough that $\Delta G < 0$.

**Biological examples**

- Biosynthesis of macromolecules (proteins, nucleic acids, polysaccharides, lipids).
- Phosphorylation of glucose by inorganic phosphate.
- Synthesis of glutamine from glutamate and ammonium.
- Active transport of ions against concentration gradients.
- Photosynthetic carbon fixation overall (driven by light energy).
- Mechanical work such as muscle contraction and flagellar rotation.

### Free-Energy Profiles and Activation Energy

The free-energy profile plots free energy against reaction progress. The overall $\Delta G$ is the difference between the product and reactant levels, while the activation energy ($E_a$) is the barrier between the reactants and the transition state. The two are independent quantities: $\Delta G$ is a state function, whereas $E_a$ is a kinetic property of the specific pathway.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="800" height="360" role="img" font-family="sans-serif" font-size="13">
<title>Free-energy profiles of exergonic and endergonic reactions (svg_diagram)</title>
<text x="400" y="18" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Free-energy profiles of exergonic and endergonic reactions (svg_diagram)</text>
<text x="190" y="42" text-anchor="middle" font-weight="bold" fill="currentColor">Exergonic: ΔG &lt; 0</text>
<text x="597" y="42" text-anchor="middle" font-weight="bold" fill="currentColor">Endergonic: ΔG &gt; 0</text>
<g transform="translate(0,50)" fill="none" stroke="currentColor">
<path d="M30,20 L30,270 L345,270" stroke-width="1.5" />
<text transform="rotate(-90 14 145)" x="14" y="145" text-anchor="middle" fill="currentColor" stroke="none">Free energy (G)</text>
<text x="187" y="292" text-anchor="middle" fill="currentColor" stroke="none">Reaction progress</text>
<path d="M60,100 L120,100 C150,100 160,40 190,40 C220,40 230,200 260,200 L320,200" stroke-width="3" />
<path d="M120,100 L340,100" stroke-width="1" stroke-dasharray="4 4" />
<path d="M320,200 L340,200" stroke-width="1" stroke-dasharray="4 4" />
<line x1="330" y1="102" x2="330" y2="198" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="190" y1="100" x2="190" y2="44" stroke-width="1.5" marker-end="url(#arr)" />
<text x="198" y="78" fill="currentColor" stroke="none">Ea</text>
<text x="190" y="30" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">Transition state</text>
<text x="90" y="88" text-anchor="middle" fill="currentColor" stroke="none">Reactants</text>
<text x="290" y="222" text-anchor="middle" fill="currentColor" stroke="none">Products</text>
<text x="338" y="154" fill="currentColor" stroke="none">ΔG &lt; 0</text>
<path d="M430,20 L430,270 L765,270" stroke-width="1.5" />
<text transform="rotate(-90 414 145)" x="414" y="145" text-anchor="middle" fill="currentColor" stroke="none">Free energy (G)</text>
<text x="597" y="292" text-anchor="middle" fill="currentColor" stroke="none">Reaction progress</text>
<path d="M460,200 L520,200 C550,200 560,40 590,40 C620,40 630,100 660,100 L720,100" stroke-width="3" />
<path d="M520,200 L740,200" stroke-width="1" stroke-dasharray="4 4" />
<path d="M720,100 L740,100" stroke-width="1" stroke-dasharray="4 4" />
<line x1="730" y1="198" x2="730" y2="102" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="590" y1="198" x2="590" y2="44" stroke-width="1.5" marker-end="url(#arr)" />
<text x="598" y="130" fill="currentColor" stroke="none">Ea</text>
<text x="590" y="30" text-anchor="middle" font-size="11" fill="currentColor" stroke="none">Transition state</text>
<text x="490" y="222" text-anchor="middle" fill="currentColor" stroke="none">Reactants</text>
<text x="690" y="88" text-anchor="middle" fill="currentColor" stroke="none">Products</text>
<text x="738" y="154" fill="currentColor" stroke="none">ΔG &gt; 0</text>
</g>
</svg>

**Key observations from the profiles**

- Both reactions must cross an activation barrier, so even the exergonic reaction does not occur instantly.
- Enzymes lower $E_a$ by stabilizing the transition state. They do not change $\Delta G$ or $K'_{eq}$, so they accelerate the approach to equilibrium without altering its position.
- The endergonic reaction has a larger effective barrier in the forward direction ($E_a$ plus $\Delta G$ is the barrier for the reverse reaction measured from the product level; the reverse direction here is the exergonic one).

### Relationship to Exothermic and Endothermic Processes

Exergonic and endergonic describe free energy, whereas exothermic and endothermic describe enthalpy (heat). They are related through $\Delta G = \Delta H - T\Delta S$ but are not interchangeable.

| $\Delta H$ | $\Delta S$ | Resulting $\Delta G$ | Biological illustration |
| --- | --- | --- | --- |
| Negative | Positive | Negative at all temperatures (always exergonic) | Oxidation of fuel molecules with release of small products such as $CO_2$ |
| Positive | Negative | Positive at all temperatures (always endergonic) | Highly ordered polymer assembly with heat input and entropy loss |
| Negative | Negative | Exergonic only at lower $T$ ($T < \Delta H/\Delta S$) | Many association and folding processes |
| Positive | Positive | Exergonic only at higher $T$ ($T > \Delta H/\Delta S$) | Thermal protein unfolding and DNA strand separation above the melting temperature |

The hydrophobic effect, which helps drive protein folding and membrane assembly, is often largely entropy-driven near physiological temperature: ordered water released from nonpolar surfaces increases solvent entropy even when $\Delta H$ is small. The relative contributions are system- and temperature-dependent.

### Equilibrium Constants and ΔG°′

Because $\Delta G^{\circ\prime} = -RT \ln K'_{eq}$, the equilibrium position changes exponentially with $\Delta G^{\circ\prime}$. At 310 K, each change of about 5.9 kJ/mol ($2.303\,RT$) shifts $K'_{eq}$ by a factor of 10.

| $\Delta G^{\circ\prime}$ (kJ/mol) | Approximate $K'_{eq}$ at 310 K | Interpretation |
| --- | --- | --- |
| −30 | $1.1 \times 10^{5}$ | Strongly favors products |
| −20 | $2.3 \times 10^{3}$ | Strongly favors products |
| −10 | 48 | Favors products |
| −5 | 7.0 | Modestly favors products |
| 0 | 1 | Equal at standard conditions |
| +5 | 0.14 | Modestly favors reactants |
| +10 | $2.1 \times 10^{-2}$ | Favors reactants |
| +20 | $4.3 \times 10^{-4}$ | Strongly favors reactants |
| +30 | $8.8 \times 10^{-6}$ | Strongly favors reactants |

An endergonic reaction under standard conditions is not forbidden. It simply has $K'_{eq} < 1$, and its actual direction depends on $Q$.

### Free-Energy Changes in Biologically Relevant Reactions

Representative $\Delta G^{\circ\prime}$ values (pH 7, approximately 25 °C, 1 M standard states):

| Reaction | $\Delta G^{\circ\prime}$ (kJ/mol) | Classification |
| --- | --- | --- |
| Phosphoenolpyruvate + $H_2O$ → pyruvate + Pi | −61.9 | Exergonic |
| 1,3-Bisphosphoglycerate + $H_2O$ → 3-phosphoglycerate + Pi | −49.3 | Exergonic |
| ATP + $H_2O$ → AMP + PPi | −45.6 | Exergonic |
| Phosphocreatine + $H_2O$ → creatine + Pi | −43.1 | Exergonic |
| Acetyl-CoA + $H_2O$ → acetate + CoA | −31.4 | Exergonic |
| ATP + $H_2O$ → ADP + Pi | −30.5 | Exergonic |
| Pyrophosphate (PPi) + $H_2O$ → 2 Pi | −19.2 | Exergonic |
| Glucose-6-phosphate + $H_2O$ → glucose + Pi | −13.8 | Exergonic |
| Glucose-1-phosphate → glucose-6-phosphate | −7.3 | Exergonic |
| Dihydroxyacetone phosphate → glyceraldehyde-3-phosphate | +7.5 | Endergonic |
| Glucose + Pi → glucose-6-phosphate + $H_2O$ | +13.8 | Endergonic |
| Glutamate + $NH_4^+$ → glutamine + $H_2O$ | +14.2 | Endergonic |
| Malate + $NAD^+$ → oxaloacetate + NADH + $H^+$ | +29.7 | Endergonic |
| Glucose + 6 $O_2$ → 6 $CO_2$ + 6 $H_2O$ | about −2870 | Strongly exergonic |
| 6 $CO_2$ + 6 $H_2O$ → glucose + 6 $O_2$ | about +2870 | Strongly endergonic (light-driven in photosynthesis) |

Tabulated values differ slightly between sources because they depend on pH, $Mg^{2+}$ concentration, ionic strength, and temperature. Treat them as approximate reference values.

### Why ATP Hydrolysis Is Strongly Exergonic

ATP is often described as having a "high-energy bond." This phrase is misleading, because breaking any bond requires energy input. The large negative $\Delta G$ arises from the overall difference in stability between ATP and its hydrolysis products:

1. **Electrostatic repulsion relief.** At pH 7, ATP carries about four negative charges clustered in the triphosphate chain, and hydrolysis separates them.
2. **Resonance stabilization.** Inorganic phosphate (Pi) has more resonance forms than the terminal phosphate in ATP, stabilizing the product.
3. **Ionization.** The released products ADP and Pi are more extensively ionized at pH 7, which favors the products.
4. **Solvation.** The products are better stabilized by water, and the increase in the number of independent solute particles raises entropy.

The $\Delta G^{\circ\prime}$ of about −30.5 kJ/mol corresponds to $K'_{eq} \approx 1.4 \times 10^{5}$ M at 310 K, so ATP hydrolysis strongly favors products at equilibrium.

### Energy Coupling

An endergonic reaction can proceed when it is coupled to an exergonic reaction so that the net free-energy change is negative. Free-energy changes of coupled reactions are additive:

$$\Delta G_{net} = \Delta G_{1} + \Delta G_{2}$$

For this to work, the two reactions must share a common intermediate or be mechanistically linked, for example through a phosphorylated enzyme or substrate. Simply running ATP hydrolysis alongside an unrelated reaction in the same compartment does not transfer energy; it would only release heat.

**Coupling strategies in cells**

- **Shared intermediate (group transfer).** ATP transfers a phosphoryl group to a substrate, activating it. Example: hexokinase converts glucose to glucose-6-phosphate.
- **Pathway "pull."** An unfavorable step is followed by a highly exergonic step that consumes its product and keeps $Q$ low. Example: malate dehydrogenase followed by citrate synthase.
- **Conformational coupling.** ATP binding, hydrolysis, and product release drive protein shape changes. Examples: myosin, $Na^+/K^+$-ATPase, molecular chaperones.
- **Ion-gradient coupling.** Exergonic ion flow drives endergonic transport (secondary active transport) or synthesis (ATP synthase).
- **Redox coupling.** Exergonic electron transfer from NADH and $FADH_2$ to $O_2$ drives proton pumping, building the proton-motive force.

```mermaid
flowchart LR
    ATP["ATP + H2O<br/>ΔG°' = -30.5 kJ/mol"] -->|"hydrolysis (exergonic)"| ADP["ADP + Pi"]
    GLC["Glucose + Pi<br/>ΔG°' = +13.8 kJ/mol"] -->|"phosphorylation (endergonic)"| G6P["Glucose-6-phosphate + H2O"]
    ATP -. "phosphoryl group transferred by hexokinase" .-> G6P
    NET["Net: Glucose + ATP -> Glucose-6-phosphate + ADP<br/>ΔG°' = -16.7 kJ/mol"]
    G6P --> NET
    ADP --> NET
```

### Concentration Effects and the Role of the Mass-Action Ratio

A reaction with a positive $\Delta G^{\circ\prime}$ can still run forward in the cell if the actual $Q$ is low enough that $\Delta G < 0$.

**Example: Malate dehydrogenase**

For malate + $NAD^+$ → oxaloacetate + NADH + $H^+$ with $\Delta G^{\circ\prime} = +29.7$ kJ/mol at 310 K, the forward reaction becomes exergonic only if:

$$Q < e^{-\Delta G^{\circ\prime}/RT} = e^{-29.7/2.58} \approx 1 \times 10^{-5}$$

In the mitochondrial matrix, oxaloacetate is rapidly consumed by citrate synthase (a strongly exergonic step, $\Delta G^{\circ\prime} \approx -32$ kJ/mol), which keeps oxaloacetate concentration very low and helps maintain this condition. Exact intracellular concentrations vary by tissue and metabolic state.

### Worked Examples

**Example 1: Equilibrium constant from ΔG°′**

For ATP hydrolysis with $\Delta G^{\circ\prime} = -30.5$ kJ/mol at 310 K:

$$K'_{eq} = e^{-\Delta G^{\circ\prime}/RT} = e^{30.5/2.58} \approx 1.4 \times 10^{5}$$

**Example 2: Actual ΔG of ATP hydrolysis at representative cellular concentrations**

Assume $[ATP] = 5$ mM, $[ADP] = 0.5$ mM, $[P_i] = 5$ mM. These are illustrative values; actual concentrations vary with cell type and metabolic state.

$$Q = \frac{[ADP][P_i]}{[ATP]} = \frac{(0.5 \times 10^{-3})(5 \times 10^{-3})}{5 \times 10^{-3}} = 5 \times 10^{-4}\ \text{M}$$



$$\Delta G = -30.5 + (2.58)\ln(5 \times 10^{-4}) \approx -30.5 - 19.6 \approx -50.1\ \text{kJ/mol}$$

The actual free-energy release in the cell is substantially larger in magnitude than the standard value, because cells keep $Q$ about nine orders of magnitude below $K'_{eq}$ for ATP hydrolysis. Values of roughly −50 to −65 kJ/mol are commonly cited for cells.

**Example 3: Coupling hexokinase chemistry**

$$\text{Glucose} + P_i \rightarrow \text{Glucose-6-phosphate} + H_2O \qquad \Delta G^{\circ\prime} = +13.8\ \text{kJ/mol}$$



$$\text{ATP} + H_2O \rightarrow \text{ADP} + P_i \qquad \Delta G^{\circ\prime} = -30.5\ \text{kJ/mol}$$



$$\text{Glucose} + \text{ATP} \rightarrow \text{Glucose-6-phosphate} + \text{ADP} \qquad \Delta G^{\circ\prime} = -16.7\ \text{kJ/mol}$$

The net reaction has $K'_{eq} \approx 650$, so phosphorylation of glucose becomes strongly favorable. Mechanistically, hexokinase transfers the phosphoryl group directly from ATP to glucose; the two-step breakdown is a thermodynamic accounting device, not a literal two-reaction sequence.

### Computational Illustration

The following Python script reproduces the calculations above.

```python
import math

R = 8.314e-3      # kJ mol^-1 K^-1
T = 310.15        # K (37 °C)
RT = R * T

def keq_from_dg0(dg0):
    """Equilibrium constant from standard transformed free energy (kJ/mol)."""
    return math.exp(-dg0 / RT)

def dg_actual(dg0, q):
    """Actual free-energy change for a given mass-action ratio Q."""
    return dg0 + RT * math.log(q)

def classify(dg):
    if dg < 0:
        return "exergonic (favorable as written)"
    if dg > 0:
        return "endergonic (unfavorable as written)"
    return "at equilibrium"

# 1. K'eq for ATP hydrolysis
print(f"K'eq (ATP hydrolysis): {keq_from_dg0(-30.5):.3g}")

# 2. Actual dG at illustrative cellular concentrations (molar)
q = (0.5e-3 * 5e-3) / 5e-3
dg = dg_actual(-30.5, q)
print(f"Q = {q:.1e}; dG = {dg:.1f} kJ/mol -> {classify(dg)}")

# 3. Coupled reactions: glucose phosphorylation driven by ATP hydrolysis
dg_total = 13.8 + (-30.5)
print(f"Net dG0' = {dg_total:.1f} kJ/mol; K'eq = {keq_from_dg0(dg_total):.3g}")
print(classify(dg_total))
```

**Output**

```text
K'eq (ATP hydrolysis): 1.37e+05
Q = 5.0e-04; dG = -50.1 kJ/mol -> exergonic (favorable as written)
Net dG0' = -16.7 kJ/mol; K'eq = 650
exergonic (favorable as written)
```

Numerical output may differ slightly in the last digit depending on the constants and temperature used.

### Metabolic Context

**Catabolism and anabolism.** Catabolic pathways (glycolysis, the citric acid cycle, $\beta$-oxidation, oxidative phosphorylation) are overall exergonic and conserve energy as ATP and reduced coenzymes. Anabolic pathways (gluconeogenesis, fatty-acid synthesis, protein and nucleic-acid synthesis) are overall endergonic and are driven by ATP, NADPH, and other energy-rich donors.

**Overall versus individual steps.** A pathway can contain endergonic steps provided the overall $\Delta G$ is negative and the unfavorable steps are pulled by downstream reactions. In glycolysis, the overall standard change for glucose conversion to two pyruvate (with ATP and NADH formation) is about −85 kJ/mol, even though steps such as triose phosphate isomerization ($\Delta G^{\circ\prime} \approx +7.5$ kJ/mol) are endergonic under standard conditions.

**Near-equilibrium versus regulated steps.** Many pathway steps operate close to equilibrium in vivo (actual $\Delta G \approx 0$) and respond rapidly to substrate and product concentrations. A few steps remain far from equilibrium with large negative actual $\Delta G$, such as those catalyzed by hexokinase, phosphofructokinase-1, and pyruvate kinase. These make good regulatory targets because they set the direction and rate of flux.

**Photosynthesis and respiration.** Photosynthesis uses absorbed light energy to drive the endergonic synthesis of glucose from $CO_2$ and $H_2O$. Cellular respiration reverses the net chemistry in an exergonic, stepwise, enzyme-controlled oxidation that captures a portion of the released energy as ATP. Because ATP synthesis is incomplete in efficiency, a substantial fraction of the free energy is dissipated as heat.

### Thermodynamics Versus Kinetics

- $\Delta G$ determines whether and how far a reaction can proceed. It does not determine speed.
- ATP hydrolysis is highly exergonic yet ATP is kinetically stable in aqueous solution for useful periods, because the activation barrier is high. Enzymes such as ATPases catalyze hydrolysis only when coupled to useful work.
- Catalysts, including enzymes, change $E_a$ but not $\Delta G$, $\Delta G^{\circ\prime}$, or $K'_{eq}$.
- An enzyme that accelerates an exergonic forward reaction accelerates the reverse reaction by the same factor, preserving the equilibrium ratio.

### Common Misconceptions

- **"Exergonic means fast."** Exergonic only means thermodynamically favorable. Rate depends on activation energy and catalysis.
- **"Endergonic reactions never happen."** They occur routinely when coupled to exergonic processes or when concentrations make actual $\Delta G$ negative.
- **"$\Delta G^{\circ\prime}$ tells the direction in a cell."** The direction is set by actual $\Delta G$, which depends on $Q$.
- **"Exergonic equals exothermic."** An exergonic reaction can be endothermic if the entropy term dominates ($\Delta H > 0$ but $T\Delta S > \Delta H$).
- **"ATP stores energy in a high-energy bond like a spring."** The energy release reflects the net stability change of the whole reaction, including charge repulsion, resonance, ionization, and solvation.
- **"Enzymes make unfavorable reactions favorable."** Enzymes speed reactions that are already thermodynamically permitted; they do not change $\Delta G$.

**Key Points**

- Exergonic reactions have $\Delta G < 0$ and release free energy; endergonic reactions have $\Delta G > 0$ and require free-energy input.
- $\Delta G = \Delta H - T\Delta S$, and $\Delta G = \Delta G^{\circ\prime} + RT\ln Q = RT\ln(Q/K'_{eq})$.
- $\Delta G^{\circ\prime}$ gives the standard-state tendency; actual $\Delta G$ determines net direction in a cell.
- Each 5.9 kJ/mol change in $\Delta G^{\circ\prime}$ alters $K'_{eq}$ by about tenfold at 310 K.
- Free-energy changes of coupled reactions are additive, which lets exergonic ATP hydrolysis drive endergonic biosynthesis and transport through shared intermediates or conformational linkage.
- Maintaining ATP, ADP, and Pi far from equilibrium makes the actual free-energy yield of ATP hydrolysis (about −50 kJ/mol or more negative) larger than the standard value.
- Thermodynamics fixes direction and extent; kinetics, controlled by activation energy and enzymes, fixes rate.
- Reported thermodynamic values vary with pH, temperature, ionic strength, and $Mg^{2+}$ concentration, and cellular concentrations vary by cell type and metabolic state.

**Conclusion**

Classifying reactions as exergonic or endergonic provides the thermodynamic framework for understanding how cells obtain, store, and spend energy. Cells survive by keeping metabolite concentrations far from equilibrium and by coupling exergonic reactions to endergonic ones through shared intermediates, group transfer, ion gradients, and conformational changes. Evaluating a biochemical process correctly requires separating standard values from actual free-energy changes and separating thermodynamic favorability from kinetic accessibility.

**Related Topics**

- Gibbs free energy, enthalpy, and entropy in biological systems
- Standard transformed free-energy changes and the biochemical standard state
- ATP structure, hydrolysis, and the ATP/ADP cycle
- Phosphoryl-transfer potential and high-energy compounds
- Redox reactions, reduction potentials, and $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$
- Energy coupling in membrane transport and the proton-motive force
- Enzyme catalysis, transition-state theory, and activation energy
- Regulation of metabolic flux and near-equilibrium versus non-equilibrium reactions
- Open systems, steady state, and non-equilibrium thermodynamics of living cells
- Thermodynamics of protein folding and macromolecular assembly
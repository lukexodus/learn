## Thermodynamics and Free Energy


### Overview

Thermodynamics is the study of energy transformations. In biology, thermodynamic principles explain why chemical reactions occur, whether they release or require energy, and how cells harness energy to maintain organization, growth, and function despite the universe's overall tendency toward disorder.

### The Laws of Thermodynamics

**First Law of Thermodynamics (Conservation of Energy)**

Energy cannot be created or destroyed, only transformed from one form to another or transferred between a system and its surroundings.

$$\Delta U = Q - W$$

where $\Delta U$ is the change in internal energy, $Q$ is heat added to the system, and $W$ is work done by the system. In biological contexts, this means the chemical energy in food is converted into other forms — kinetic energy, heat, or the chemical energy stored in ATP — without net loss.

**Second Law of Thermodynamics (Entropy)**

Every energy transfer or transformation increases the total entropy (disorder) of the universe. No energy conversion is 100% efficient; some energy is always dissipated as heat.

$$\Delta S_{universe} = \Delta S_{system} + \Delta S_{surroundings} > 0 \text{ (for spontaneous processes)}$$

**Key Points**

- Living organisms maintain low internal entropy (high order) by increasing the entropy of their surroundings, consistent with the second law
- Heat released during metabolism represents entropy exported to the environment
- Biological order is a local, temporary decrease in entropy funded by continuous energy input

### Gibbs Free Energy

**Gibbs free energy ($G$)** is the thermodynamic quantity most relevant to biology because it predicts whether a reaction will occur spontaneously under constant temperature and pressure — conditions approximating a cell's environment.

$$\Delta G = \Delta H - T\Delta S$$

- $\Delta H$: change in enthalpy (total heat content/bond energy)
- $T$: absolute temperature (Kelvin)
- $\Delta S$: change in entropy
- $\Delta G$: change in free energy — the energy available to do work

**Key Points**

- $\Delta G < 0$: reaction is **exergonic** (spontaneous, releases free energy)
- $\Delta G > 0$: reaction is **endergonic** (non-spontaneous, requires free energy input)
- $\Delta G = 0$: system is at **equilibrium**, no net free energy change

### Exergonic and Endergonic Reactions in Metabolism

**Exergonic reactions** release free energy and proceed spontaneously (though not necessarily quickly — spontaneity refers to thermodynamic favorability, not reaction rate). Catabolic pathways such as cellular respiration are exergonic overall.

**Example**

The complete oxidation of glucose is highly exergonic:

$$\text{C}_6\text{H}_{12}\text{O}_6 + 6\text{O}_2 \rightarrow 6\text{CO}_2 + 6\text{H}_2\text{O} \quad \Delta G^{\circ\prime} = -2870 \text{ kJ/mol}$$

**Endergonic reactions** require an input of free energy and do not proceed spontaneously. Anabolic pathways, such as protein synthesis or photosynthesis's carbon-fixation steps, are endergonic.

**Example**

$$6\text{CO}_2 + 6\text{H}_2\text{O} + \text{light energy} \rightarrow \text{C}_6\text{H}_{12}\text{O}_6 + 6\text{O}_2 \quad \Delta G^{\circ\prime} = +2870 \text{ kJ/mol}$$

### Energy Coupling and ATP

Cells drive unfavorable (endergonic) reactions by coupling them to favorable (exergonic) reactions — most commonly ATP hydrolysis.

$$\text{ATP} + \text{H}_2\text{O} \rightarrow \text{ADP} + \text{P}_i \quad \Delta G^{\circ\prime} \approx -30.5 \text{ kJ/mol}$$

When ATP hydrolysis is coupled to an endergonic reaction, the combined $\Delta G$ of the two reactions can become negative overall, allowing the process to proceed. This is typically achieved via **phosphorylation**, where the released phosphate group is transferred to a substrate, raising its free energy and priming it for further reaction.

```mermaid
flowchart LR
    A[ATP hydrolysis: exergonic, ΔG negative] -- energy coupling --> B[Endergonic reaction: ΔG positive]
    B --> C[Net coupled ΔG: negative, spontaneous]
```

**Key Points**

- ATP acts as the primary energy currency, shuttling free energy from exergonic to endergonic reactions
- The high negative $\Delta G$ of ATP hydrolysis stems from electrostatic repulsion relief between adjacent phosphate groups and increased resonance stabilization of products
- Cells maintain ATP/ADP ratios far from equilibrium, which increases the actual $\Delta G$ of hydrolysis beyond the standard value

### Standard vs. Actual Free Energy Change

The standard free energy change ($\Delta G^{\circ\prime}$) is measured under defined standard conditions (1 M concentrations, pH 7, 25°C), but actual cellular conditions differ. The actual free energy change ($\Delta G$) accounts for real, non-standard concentrations of reactants and products:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

where $R$ is the gas constant, $T$ is temperature in Kelvin, and $Q$ is the reaction quotient (ratio of product to reactant concentrations). This explains why some reactions with a positive $\Delta G^{\circ\prime}$ can still proceed spontaneously in the cell if reactant concentrations are kept high and product concentrations low relative to standard conditions.

### Activation Energy and Reaction Kinetics

Thermodynamics determines whether a reaction is favorable, but **activation energy ($E_A$)** — the energy barrier that must be overcome for a reaction to proceed — determines its rate. A reaction may be highly exergonic yet occur negligibly slowly without a catalyst.

**Key Points**

- Enzymes lower activation energy without altering $\Delta G$ or the equilibrium position of a reaction
- Lowering $E_A$ increases reaction rate by increasing the proportion of molecules with sufficient energy to reach the transition state
- Thermodynamic favorability ($\Delta G$) and kinetic feasibility ($E_A$) are independent properties of a reaction

### Diagram: Free Energy Profile of Catalyzed vs. Uncatalyzed Reactions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="22" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Reaction Free Energy Profile (svg_diagram)</text>
<line x1="60" y1="260" x2="600" y2="260" stroke="#333" stroke-width="2" />
<line x1="60" y1="260" x2="60" y2="40" stroke="#333" stroke-width="2" />
<text x="20" y="150" font-size="12" font-family="sans-serif" transform="rotate(-90 20,150)">Free Energy (G)</text>
<text x="330" y="285" font-size="12" text-anchor="middle" font-family="sans-serif">Reaction Progress</text>
<path d="M 80,200 Q 200,60 320,110" fill="none" stroke="#c62828" stroke-width="2.5" />
<text x="200" y="55" font-size="11" fill="#c62828" font-family="sans-serif">Uncatalyzed Ea</text>
<path d="M 80,200 Q 200,140 320,110" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<text x="200" y="165" font-size="11" fill="#2e7d32" font-family="sans-serif">Catalyzed Ea</text>
<line x1="320" y1="110" x2="560" y2="230" stroke="#1565c0" stroke-width="2.5" />
<text x="90" y="195" font-size="11" font-family="sans-serif">Reactants</text>
<text x="500" y="225" font-size="11" font-family="sans-serif">Products</text>
<line x1="80" y1="200" x2="560" y2="200" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<line x1="560" y1="200" x2="560" y2="230" stroke="#888" stroke-width="1" stroke-dasharray="4,4" />
<text x="600" y="220" font-size="11" font-family="sans-serif">ΔG</text>
</svg>

### Entropy and Biological Order

Living systems appear to defy the second law by building highly ordered structures (cells, tissues, organisms), but this is reconciled by recognizing that organisms are **open systems** that continuously exchange matter and energy with their surroundings. Metabolic heat released to the environment, along with the increased disorder of consumed nutrients being broken into simpler waste products, ensures net universal entropy still increases.

### Common Misconceptions

- **Misconception**: A negative $\Delta G$ means a reaction happens quickly. **Reality**: $\Delta G$ predicts spontaneity, not rate; kinetics (activation energy, catalysts) determines speed.
- **Misconception**: Enzymes change the $\Delta G$ of a reaction. **Reality**: Enzymes only lower activation energy; they do not alter the free energy difference between reactants and products, nor shift equilibrium.
- **Misconception**: Endergonic reactions cannot occur in cells. **Reality**: They routinely occur when coupled to exergonic reactions like ATP hydrolysis, making the net coupled process exergonic.

**Related Topics**

- Enzyme Structure and Catalysis
- ATP Structure and the Energy Currency of the Cell
- Oxidation and Reduction
- Cellular Respiration Pathways
- Chemical Equilibrium
- Metabolic Pathway Regulation
- Entropy in Biological Systems
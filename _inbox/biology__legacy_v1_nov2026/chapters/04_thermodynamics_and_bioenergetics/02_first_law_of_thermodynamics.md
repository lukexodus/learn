## First Law of Thermodynamics


### Overview

The **First Law of Thermodynamics** is the statement of **conservation of energy** applied to thermodynamic systems: energy can be transformed from one form to another and transferred between a system and its surroundings, but it can be neither created nor destroyed. The total energy of an isolated system is constant.

In biology, the First Law is the accounting rule behind every energetic process. When a cell oxidizes glucose, when a muscle contracts, when a leaf captures light, or when a mammal maintains body temperature, the energy entering the system must equal the energy stored, converted to work, and released as heat. The First Law does not say which processes occur spontaneously or in which direction they proceed. That question is answered by the Second Law of Thermodynamics (entropy) and by Gibbs free energy. The First Law only guarantees that the books balance.

**Key Points**

- Energy is conserved: $\Delta U_{universe} = 0$.
- The internal energy $U$ of a system is a **state function**, depending only on the current state and not on the path taken. Heat ($q$) and work ($w$) are **path functions**.
- The change in internal energy equals heat absorbed plus work done on the system: $\Delta U = q + w$ (IUPAC sign convention).
- At constant pressure, the heat exchanged equals the **enthalpy** change: $\Delta H = q_p$.
- Biological systems are **open systems** exchanging matter and energy with surroundings, so energy accounting must include both flows.
- The First Law underlies calorimetry, metabolic rate measurement, Hess's law, and the energy balance of organisms and ecosystems.

### Thermodynamic Vocabulary

| Term | Definition | Biological example |
| --- | --- | --- |
| System | The portion of the universe under study | A cell, a mitochondrion, an organism, a test tube reaction |
| Surroundings | Everything outside the system | The extracellular fluid, the environment |
| Boundary | The interface between system and surroundings | The plasma membrane, skin |
| Isolated system | Exchanges neither matter nor energy | A sealed, insulated bomb calorimeter (idealized) |
| Closed system | Exchanges energy but not matter | A sealed vial in a water bath |
| Open system | Exchanges both matter and energy | All living cells and organisms |
| State function | Property depending only on the current state | $U$, $H$, $S$, $G$, $T$, $P$, $V$ |
| Path function | Quantity depending on how the change occurs | Heat $q$, work $w$ |
| Isothermal process | Constant temperature | Reactions in a homeothermic animal's tissues (approximately) |
| Isobaric process | Constant pressure | Most biochemical reactions at atmospheric pressure |
| Adiabatic process | No heat exchange | Rapid processes in a well-insulated system |

```mermaid
flowchart TD
    A["Types of thermodynamic systems"] --> B["Isolated: no matter or energy exchange"]
    A --> C["Closed: energy exchange only"]
    A --> D["Open: matter and energy exchange"]
    D --> E["Living cells and organisms"]
    D --> F["Ecosystems"]
    C --> G["Sealed reaction vessel in a water bath"]
    B --> H["Idealized insulated sealed calorimeter"]
```

### Statement and Mathematical Formulation

#### Differential and Integrated Forms

For a closed system, the First Law is:

$$\Delta U = q + w$$

or in differential form:

$$dU = \delta q + \delta w$$

The symbol $\delta$ (rather than $d$) signals that $q$ and $w$ are **inexact differentials**, meaning they depend on the path. Only $dU$ is an exact differential.

#### Sign Convention

Textbooks use two conventions, so always check which one a source adopts.

| Convention | Equation | Work done **by** the system is... |
| --- | --- | --- |
| IUPAC (used here) | $\Delta U = q + w$ | Negative ($w < 0$) |
| Older physics/engineering | $\Delta U = q - w$ | Positive ($w > 0$) |

Under the IUPAC convention:

- $q > 0$: heat flows **into** the system (endothermic).
- $q < 0$: heat flows **out of** the system (exothermic).
- $w > 0$: work is done **on** the system.
- $w < 0$: work is done **by** the system.

#### Isolated Systems and the Universe

For an isolated system, $q = 0$ and $w = 0$, therefore:

$$\Delta U = 0$$

Taking the system plus its surroundings as the universe:

$$\Delta U_{system} + \Delta U_{surroundings} = 0$$

Any energy lost by a living organism must appear in the surroundings, for example as heat radiated to air or as chemical energy in excreted waste.

### Internal Energy

**Internal energy** ($U$) is the total of all kinetic and potential energies of the particles within a system, excluding the energy of the system as a whole due to bulk motion or position in an external field.

Components of $U$ in a biochemical system include:

- **Translational, rotational, and vibrational kinetic energy** of molecules.
- **Chemical bond energy** in covalent bonds.
- **Non-covalent interaction energy**: hydrogen bonds, ionic interactions, van der Waals forces, hydrophobic effects.
- **Electronic energy** of atoms and molecules.
- **Nuclear energy** (constant in ordinary chemical and biological processes).

Absolute values of $U$ cannot be measured, so only **changes** $\Delta U$ are meaningful and reported.

#### Why $U$ Is a State Function

Because $U$ depends only on the state of the system, the change $\Delta U$ between two states is the same regardless of the path. This has a powerful consequence for metabolism: the total energy released by oxidizing glucose to $CO_2$ and $H_2O$ is the same whether the oxidation occurs by rapid combustion in a flame or by the stepwise reactions of glycolysis, the citric acid cycle, and the electron transport chain. The **distribution** of that energy between heat and captured chemical energy (ATP) differs, but the total does not.

### Heat and Work

#### Heat ($q$)

Heat is energy transferred because of a **temperature difference**. It flows spontaneously from hot to cold. Mechanisms include conduction, convection, radiation, and evaporation.

For a substance of mass $m$ and specific heat capacity $c$:

$$q = mc\Delta T$$

For water, $c \approx 4.184\ \text{J/(g·°C)}$.

#### Work ($w$)

Work is energy transferred by a means other than a temperature difference, by organized motion or force. Biologically relevant types:

| Type of work | Expression | Biological example |
| --- | --- | --- |
| Pressure-volume (expansion) work | $w = -P_{ext}\Delta V$ | Gas exchange; gas release in aqueous reactions (usually small) |
| Mechanical work | $w = F \cdot d$ | Muscle contraction, motor protein stepping |
| Electrical work | $w = zF\Delta\psi$ (per mole) | Moving ions across a membrane potential |
| Chemical (concentration) work | $w = RT\ln(c_2/c_1)$ (per mole) | Active transport of solutes against a gradient |
| Osmotic work | Related to $\Pi V$ | Water movement against an osmotic gradient |

Here $F = 96{,}485\ \text{C/mol}$ is the Faraday constant, $R = 8.314\ \text{J/(mol·K)}$, and $z$ is ionic charge.

#### Pressure-Volume Work

For a gas expanding against constant external pressure:

$$w = -P_{ext}\Delta V$$

The negative sign reflects that expansion means the system does work on the surroundings.

**Example: Work from CO₂ Production**

Complete oxidation of glucose produces 6 mol of $CO_2$ and consumes 6 mol of $O_2$, so the net change in gas moles is zero:

$$C_6H_{12}O_6 + 6O_2 \rightarrow 6CO_2 + 6H_2O$$

**Output**

Since $\Delta n_{gas} = 0$, $\Delta V \approx 0$ and $w_{PV} \approx 0$. Therefore, for glucose oxidation, $\Delta U \approx \Delta H$, and the heat measured in a bomb calorimeter reflects the enthalpy change almost exactly.

```mermaid
flowchart LR
    S["System: internal energy U"] -->|"q > 0: heat in"| S
    S -->|"q < 0: heat out"| SUR["Surroundings"]
    SUR -->|"w > 0: work done on system"| S
    S -->|"w < 0: work done by system"| SUR
```

### Enthalpy

Most biochemical reactions occur at essentially constant pressure (atmospheric), so a second state function, **enthalpy** ($H$), is convenient:

$$H = U + PV$$

At constant pressure:

$$\Delta H = \Delta U + P\Delta V$$

Substituting $\Delta U = q_p + w$ with $w = -P\Delta V$ (only PV work):

$$\Delta H = q_p$$

**Key interpretation:** the enthalpy change equals the heat absorbed or released at constant pressure.

| Sign of $\Delta H$ | Classification | Meaning |
| --- | --- | --- |
| $\Delta H < 0$ | Exothermic | Heat released to surroundings |
| $\Delta H > 0$ | Endothermic | Heat absorbed from surroundings |

#### Relationship Between $\Delta H$ and $\Delta U$

$$\Delta H = \Delta U + \Delta n_{gas}RT$$

For reactions in aqueous solution where gases are neither produced nor consumed in significant quantities, $\Delta n_{gas} \approx 0$ and $\Delta H \approx \Delta U$. This is the reason biochemists often use the two interchangeably, although the equivalence is an approximation.

**Example: Difference Between $\Delta H$ and $\Delta U$**

For a reaction producing 1 mol of gas at 310 K:

$$\Delta n_{gas}RT = (1)(8.314\ \text{J/(mol·K)})(310\ \text{K}) \approx 2.58\ \text{kJ/mol}$$

**Output**

The correction is about 2.6 kJ/mol, small compared to typical reaction enthalpies (hundreds of kJ/mol for combustion), but not necessarily negligible for small-enthalpy reactions.

### Hess's Law

Because $H$ is a state function, the total enthalpy change of a multi-step process equals the sum of the enthalpy changes of the individual steps, independent of path. This is **Hess's law**, a direct consequence of the First Law.

**Example: Using Hess's Law with Standard Enthalpies of Formation**

$$\Delta H^{\circ}_{rxn} = \sum n\,\Delta H^{\circ}_{f}(\text{products}) - \sum n\,\Delta H^{\circ}_{f}(\text{reactants})$$

For glucose oxidation, approximate standard enthalpies of formation are:

| Species | $\Delta H^{\circ}_f$ (kJ/mol) |
| --- | --- |
| $C_6H_{12}O_6(s)$ | about −1273 |
| $O_2(g)$ | 0 |
| $CO_2(g)$ | −393.5 |
| $H_2O(l)$ | −285.8 |

$$\Delta H^{\circ}_{rxn} = [6(-393.5) + 6(-285.8)] - [(-1273) + 6(0)]$$



$$\Delta H^{\circ}_{rxn} = (-2361 - 1714.8) - (-1273) \approx -2803\ \text{kJ/mol}$$

**Output**

The combustion of one mole of glucose releases about 2800 kJ of heat. Tabulated values are commonly quoted as about −2803 kJ/mol, with minor variation depending on the source and on the physical state of the glucose. Whether this energy is released in one step (burning) or in 30 or more enzymatic steps (metabolism), the total enthalpy change is the same.

```mermaid
flowchart TD
    A["Glucose + 6 O2"] -->|"Direct combustion: single step"| Z["6 CO2 + 6 H2O"]
    A -->|"Glycolysis"| B["Pyruvate"]
    B -->|"Citric acid cycle"| C["CO2 + reduced carriers NADH and FADH2"]
    C -->|"Electron transport chain"| Z
    Z --> N["Same total enthalpy change along either path"]
```

### Calorimetry

The First Law is the basis of calorimetric measurement of energy content.

#### Bomb Calorimetry (Constant Volume)

A sample is combusted in a sealed, rigid steel vessel (the "bomb") immersed in water. Since $\Delta V = 0$, there is no PV work, so $q_V = \Delta U$.

$$q_{rxn} = -C_{cal}\Delta T$$

where $C_{cal}$ is the heat capacity of the calorimeter assembly (determined using a standard such as benzoic acid) and $\Delta T$ is the observed temperature rise.

**Example: Energy Content of a Food Sample**

A 1.00 g sample of a carbohydrate is burned in a bomb calorimeter with $C_{cal} = 10.0\ \text{kJ/°C}$. The temperature rises by 1.70 °C.

$$q_{rxn} = -(10.0\ \text{kJ/°C})(1.70\ \text{°C}) = -17.0\ \text{kJ}$$

**Output**

The sample releases 17.0 kJ per gram (about 4.06 kcal/g), consistent with the commonly cited value of about 4 kcal/g for carbohydrate. Food energy labels use the Atwater system, which uses average metabolizable values rather than raw bomb-calorimeter energy, because humans do not fully digest or absorb all components.

#### Direct and Indirect Calorimetry in Organisms

| Method | Principle | Application |
| --- | --- | --- |
| Direct calorimetry | Measures heat given off by an organism in an insulated chamber | Whole-animal or human metabolic heat production |
| Indirect calorimetry | Measures $O_2$ consumption and $CO_2$ production to infer energy expenditure | Clinical nutrition, exercise physiology, comparative physiology |

Indirect calorimetry is valid because the energy released per liter of $O_2$ consumed is fairly constant across fuels, at about 20 kJ per liter of $O_2$ (roughly 4.7-5.0 kcal per liter depending on the fuel mixture).

**Respiratory quotient (RQ):**

$$RQ = \frac{\dot{V}_{CO_2}}{\dot{V}_{O_2}}$$

| Fuel oxidized | Approximate RQ |
| --- | --- |
| Carbohydrate | 1.0 |
| Protein | about 0.8 |
| Fat | about 0.7 |
| Mixed diet | about 0.8-0.85 |

**Example: RQ for Glucose and Palmitate**

$$C_6H_{12}O_6 + 6O_2 \rightarrow 6CO_2 + 6H_2O \quad RQ = \frac{6}{6} = 1.0$$



$$C_{16}H_{32}O_2 + 23O_2 \rightarrow 16CO_2 + 16H_2O \quad RQ = \frac{16}{23} \approx 0.70$$

**Output**

The RQ reveals which fuel a tissue is predominantly oxidizing. Values are approximate and affected by processes such as lipogenesis and gluconeogenesis, which can push RQ above 1.0 or below 0.7.

### Energy Balance in Organisms

The First Law applied to a whole organism gives the energy balance equation:

$$\Delta E_{stored} = E_{intake} - E_{expenditure}$$

where energy expenditure comprises heat produced and external work performed:

$$E_{expenditure} = Q_{heat} + W_{external}$$

#### Components of Human Energy Expenditure

| Component | Description | Approximate share of total |
| --- | --- | --- |
| Basal (resting) metabolic rate | Energy for maintaining vital functions at rest | 60-70% |
| Thermic effect of food | Energy cost of digesting, absorbing, and processing nutrients | about 10% |
| Activity energy expenditure | Voluntary exercise and non-exercise activity | 15-30%, highly variable |

These percentages are approximate and vary substantially with age, body composition, and lifestyle.

**Example: Energy Balance**

An adult takes in 10,000 kJ per day in food and expends 10,500 kJ per day.

$$\Delta E_{stored} = 10{,}000 - 10{,}500 = -500\ \text{kJ/day}$$

**Output**

The body must draw on stored energy (glycogen, then fat) to cover the deficit of 500 kJ per day. At roughly 37 kJ per gram of fat, that corresponds to about 13.5 g of fat per day, or about 0.4 kg per month. This is a simplified estimate, because real weight change also involves water, lean mass, and adaptive changes in metabolic rate, so actual outcomes vary.

#### Mechanical Efficiency of Muscle

Muscle converts chemical energy into mechanical work with an efficiency of roughly 20-25% in typical human exercise, with the remainder released as heat:

$$\eta = \frac{W_{external}}{E_{metabolic}}$$

**Example**

A cyclist performs 200 kJ of external work while expending 1000 kJ of metabolic energy.

$$\eta = \frac{200}{1000} = 20\%$$

The remaining 800 kJ is dissipated as heat, which explains the need for thermoregulation (sweating, vasodilation) during exercise. By the First Law, the 800 kJ cannot vanish, and it must be accounted for in the heat load.

### Energy Transformations Across Biological Scales

```mermaid
flowchart LR
    S["Solar radiation"] -->|"Photosynthesis"| G["Chemical energy in glucose"]
    G -->|"Cellular respiration"| ATP["Chemical energy in ATP"]
    ATP -->|"Muscle contraction"| W["Mechanical work"]
    ATP -->|"Ion pumping"| IG["Electrochemical gradients"]
    ATP -->|"Biosynthesis"| B["Chemical energy in macromolecules"]
    W --> H["Heat to surroundings"]
    IG --> H
    B --> H
    G --> H
    ATP --> H
```

The total energy entering the diagram as sunlight equals the energy leaving as heat plus any net chemical energy accumulated in biomass. No step creates or destroys energy.

#### Examples Across Biology

| Process | Energy in | Energy out (useful) | Energy out (heat) |
| --- | --- | --- | --- |
| Photosynthesis | Light | Chemical energy in carbohydrate | Heat dissipation, fluorescence |
| Aerobic respiration | Chemical energy in glucose | ATP (roughly 40-55% of free energy), proton gradient | Remainder as heat |
| Muscle contraction | ATP | Mechanical work (about 20-25%) | About 75-80% |
| Bioluminescence | Chemical (luciferin oxidation) | Light | Small heat fraction |
| Nerve conduction | ATP-maintained ion gradients | Electrical signal | Heat from pump activity |
| Brown fat thermogenesis | Proton-motive force | Heat (nearly 100%) | Not applicable |

### First Law and Chemical Reactions in Cells

#### Heat of Reaction Versus Free Energy Captured

The First Law ensures that the **total** energy change of a reaction ($\Delta H$) is accounted for. However, it does not tell us how much can be harnessed as useful work. That fraction is determined by the Gibbs free energy change:

$$\Delta G = \Delta H - T\Delta S$$

For metabolism, the First Law supplies $\Delta H$, while the Second Law introduces $T\Delta S$ to determine the usable portion. A reaction can be exothermic ($\Delta H < 0$) yet non-spontaneous if $\Delta S$ is sufficiently unfavorable, and an endothermic reaction can be spontaneous if $\Delta S$ is sufficiently favorable.

**Example: Hydrolysis of ATP**

Approximate standard values at pH 7:

- $\Delta G^{\circ\prime} \approx -30.5\ \text{kJ/mol}$
- $\Delta H^{\circ\prime}$ is smaller in magnitude (roughly −20 to −30 kJ/mol, depending on conditions such as $Mg^{2+}$ and ionic strength)

Because the exact value of $\Delta H$ for ATP hydrolysis depends on buffer, ionic strength, and $Mg^{2+}$ concentration [Inference: reported values vary between studies], it is a reminder that thermodynamic parameters for biochemical reactions must be quoted with their conditions.

#### Energy Coupling Obeys the First Law

When an exergonic reaction drives an endergonic one, the energy accounting must balance. For the phosphorylation of glucose:

$$\text{Glucose} + P_i \rightarrow \text{Glucose 6-phosphate} + H_2O \quad \Delta G^{\circ\prime} = +13.8\ \text{kJ/mol}$$



$$ATP + H_2O \rightarrow ADP + P_i \quad \Delta G^{\circ\prime} = -30.5\ \text{kJ/mol}$$



$$\text{Net: Glucose} + ATP \rightarrow \text{Glucose 6-phosphate} + ADP \quad \Delta G^{\circ\prime} = -16.7\ \text{kJ/mol}$$

The 16.7 kJ/mol difference is not lost from the universe. It is dispersed to the surroundings (largely as heat and as increased entropy).

### Worked Problems

#### Problem 1: Applying $\Delta U = q + w$

*A system absorbs 500 J of heat and does 200 J of work on its surroundings. What is $\Delta U$?*

Under the IUPAC convention, $q = +500\ \text{J}$ and $w = -200\ \text{J}$:

$$\Delta U = q + w = 500 + (-200) = +300\ \text{J}$$

The internal energy of the system increases by 300 J.

#### Problem 2: Isolated System

*A reaction occurs in a perfectly insulated, rigid container. What is $\Delta U$?*

The container is insulated ($q = 0$) and rigid ($\Delta V = 0$, so $w_{PV} = 0$). Therefore $\Delta U = 0$. The energy only changes form, for example chemical potential energy converts to thermal energy, which raises the temperature of the contents.

#### Problem 3: Heat Released by Glucose in a Cell

*A cell oxidizes 0.001 mol of glucose completely. Using $\Delta H \approx -2803\ \text{kJ/mol}$, estimate the total energy released, and the maximum ATP that could be formed if 50 kJ/mol is captured per ATP and efficiency is about 50%.*

$$E_{total} = (0.001\ \text{mol})(2803\ \text{kJ/mol}) = 2.803\ \text{kJ}$$

Energy captured at 50% efficiency:

$$E_{captured} = 0.50 \times 2.803 = 1.40\ \text{kJ}$$

Moles of ATP:

$$n_{ATP} = \frac{1.40\ \text{kJ}}{50\ \text{kJ/mol}} \approx 0.028\ \text{mol}$$

This corresponds to about 28 ATP per glucose, consistent with commonly cited yields of roughly 30 ATP per glucose. The remaining ~1.40 kJ is released as heat.

#### Problem 4: Temperature Rise from Metabolic Heat

*A 70 kg person produces 10,000 kJ of heat in a day and loses none to the surroundings. Estimate the temperature rise, assuming the body has the specific heat of water.*

$$\Delta T = \frac{q}{mc} = \frac{10{,}000{,}000\ \text{J}}{(70{,}000\ \text{g})(4.184\ \text{J/(g·°C)})} \approx 34\ \text{°C}$$

**Output**

An uncontrolled rise of about 34 °C would be fatal. The body avoids this through heat loss by radiation, convection, conduction, and evaporation of sweat. The calculation illustrates that the First Law demands a continuous outflow of heat to hold body temperature steady. The true specific heat of the body is somewhat lower than that of water (about 3.5 J/(g·°C) is commonly used), so the real figure would be higher.

#### Problem 5: Change in Internal Energy at Constant Volume

*A bomb calorimeter reaction releases 25.0 kJ of heat. What is $\Delta U$?*

At constant volume, $w = 0$, so:

$$\Delta U = q_V = -25.0\ \text{kJ}$$

### Computational Example

A short Python script can compute reaction enthalpy using Hess's law and an energy-balance estimate.

**Example**

```python
# First Law utilities for biochemical calculations

R = 8.314  # J/(mol K)

# Standard enthalpies of formation (kJ/mol), approximate literature values
dHf = {
    "glucose": -1273.0,
    "O2": 0.0,
    "CO2": -393.5,
    "H2O_l": -285.8,
}

def reaction_enthalpy(reactants, products):
    """Return Hess's-law reaction enthalpy in kJ/mol.
    reactants and products are dicts of {species: stoichiometric coefficient}."""
    h_prod = sum(n * dHf[s] for s, n in products.items())
    h_react = sum(n * dHf[s] for s, n in reactants.items())
    return h_prod - h_react

def delta_U_from_delta_H(dH_kJ, dn_gas, T=298.15):
    """Convert enthalpy change to internal energy change: dU = dH - dn_gas*R*T."""
    return dH_kJ - dn_gas * R * T / 1000.0

dH = reaction_enthalpy(
    reactants={"glucose": 1, "O2": 6},
    products={"CO2": 6, "H2O_l": 6},
)
dU = delta_U_from_delta_H(dH, dn_gas=0)  # 6 CO2 produced, 6 O2 consumed

print(f"Delta H = {dH:.1f} kJ/mol")
print(f"Delta U = {dU:.1f} kJ/mol")

# Energy balance example
intake_kJ = 10000
expenditure_kJ = 10500
net = intake_kJ - expenditure_kJ
fat_energy_density = 37.0  # kJ/g, approximate
print(f"Net energy balance = {net} kJ/day")
print(f"Equivalent fat change = {net / fat_energy_density:.1f} g/day")
```

**Output**

```plaintext
Delta H = -2803.0 kJ/mol
Delta U = -2803.0 kJ/mol
Net energy balance = -500 kJ/day
Equivalent fat change = -13.5 g/day
```

The values depend on the tabulated enthalpies chosen, and different sources give slightly different figures.

### Limitations of the First Law

The First Law is necessary but not sufficient for describing biological processes.

| What the First Law tells us | What it does not tell us |
| --- | --- |
| Total energy is conserved | Whether a process will occur spontaneously |
| Heat plus work accounts for the change in internal energy | The direction of a process |
| The sum of energy in all forms is constant | How much energy is available to do useful work |
| Energy can interconvert between forms | The efficiency limit of any conversion |

For example, the First Law would not forbid a cup of warm water spontaneously cooling while a pan of ice gains heat from it, nor the reverse (spontaneous heat flow from cold to hot) because both conserve energy. The Second Law is what rules out the reverse process. Likewise, the First Law cannot explain why an exothermic reaction may fail to proceed.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Organisms "make" energy | Organisms transform energy from food or light. They do not create it. |
| Energy is "used up" by cells | Energy is conserved. It is converted to heat and dispersed, not destroyed. |
| Heat and internal energy are the same | Heat is energy in transit due to a temperature difference. Internal energy is a property of the system. |
| Heat and work are state functions | Both depend on path. Only $U$ and $H$ (and other state functions) are path-independent. |
| $\Delta U = \Delta H$ always | This holds approximately when gas moles do not change. In general, $\Delta H = \Delta U + \Delta n_{gas}RT$. |
| Exothermic reactions are always spontaneous | Spontaneity depends on $\Delta G$, which also involves entropy. |
| The First Law is violated when an organism grows and becomes more ordered | Energy is conserved during growth. The organism takes in energy and exports heat, so there is no violation of either the First or Second Law. |
| Food Calories are different from physics calories | One nutritional Calorie equals 1 kcal, or 4.184 kJ. |

### Conclusion

The First Law of Thermodynamics establishes that energy is conserved, with the internal energy change of a system equal to the heat and work exchanged with its surroundings ($\Delta U = q + w$). For biochemical systems at constant pressure, the enthalpy change $\Delta H = q_p$ is the practical measure of heat exchange, and Hess's law follows because $H$ is a state function. The law supports the quantitative tools of calorimetry, energy balance, and respiratory quotient analysis, and it ensures that every joule entering an organism as light or food is accounted for in stored chemical energy, work, or heat. Because the First Law cannot determine direction or usable energy, it is always combined with the Second Law through Gibbs free energy to predict whether and how biological processes proceed.

**Related Topics**

- Second Law of Thermodynamics and entropy
- Gibbs free energy and spontaneity
- Enthalpy, entropy, and free energy relationships in metabolism
- Exergonic and endergonic reactions and reaction coupling
- ATP hydrolysis and energy coupling
- Standard states and standard free energy changes
- Calorimetry and respiratory quotient
- Metabolic rate and thermoregulation
- Open systems, steady state, and non-equilibrium thermodynamics
- Energy flow through ecosystems
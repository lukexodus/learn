## Gibbs Free Energy


### Overview

**Gibbs free energy** ($G$) is the thermodynamic potential that predicts the direction and extent of spontaneous change in a system held at constant temperature and pressure. These are the conditions under which nearly all biochemical reactions in cells and in laboratory solutions occur. It combines the two driving tendencies of nature: the tendency of systems to lower their energy content (enthalpy, $H$) and the tendency to maximize the number of accessible microstates (entropy, $S$).

In biology, Gibbs free energy governs whether a reaction proceeds, how far it proceeds, how much useful work can be extracted from it, and how endergonic processes (such as biosynthesis, active transport, and muscle contraction) can be driven by coupling to exergonic ones (such as ATP hydrolysis and the oxidation of glucose). It also underlies the equilibrium constant, the redox potential, the membrane potential, protein folding stability, and ligand-binding affinity.

**Key Points**

- $G = H - TS$, and at constant $T$ and $P$ the change is $\Delta G = \Delta H - T\Delta S$.
- $\Delta G < 0$ indicates a spontaneous (exergonic) process, $\Delta G = 0$ indicates equilibrium, and $\Delta G > 0$ indicates a non-spontaneous (endergonic) process in the direction written.
- $\Delta G$ depends on the actual concentrations of reactants and products: $\Delta G = \Delta G^\circ + RT\ln Q$. The standard value $\Delta G^\circ$ alone does not determine direction in a cell.
- $\Delta G^\circ = -RT\ln K_{eq}$ links free energy to the equilibrium constant.
- $\Delta G$ is the maximum non-expansion (useful) work obtainable from a process at constant $T$ and $P$: $-\Delta G = w_{max,\,non\text{-}PV}$.
- $\Delta G$ is a state function and is additive for sequential or coupled reactions.
- $\Delta G$ says nothing about reaction rate. Enzymes change kinetics, not thermodynamics.
- Biochemists use the transformed standard $\Delta G^{\circ\prime}$ (pH 7, 25 °C, 1 M for all species except $H^+$ and often water).

### Thermodynamic Foundations

The following concepts are required for a precise definition of $G$.

- **Enthalpy ($H$):** $H = U + PV$, where $U$ is internal energy. At constant pressure, $\Delta H$ equals the heat exchanged with the surroundings, $q_P$. Negative $\Delta H$ means heat is released (exothermic).
- **Entropy ($S$):** A state function that quantifies the dispersal of energy among microstates, $S = k_B\ln W$ in the statistical definition. The Second Law requires $\Delta S_{univ} \ge 0$ for any real process.
- **Constant $T$ and $P$:** Cells are essentially isothermal, and their aqueous environments are at fixed pressure (about 1 atm), so $G$ is the natural potential for biology. Helmholtz free energy $F = U - TS$ is used instead at constant $T$ and volume.

#### Definition and derivation from the Second Law

The Gibbs free energy is defined as:

$$G = H - TS = U + PV - TS$$

At constant $T$ and $P$, the change is:

$$\Delta G = \Delta H - T\Delta S$$

The connection to the Second Law follows from entropy accounting. The heat absorbed by the surroundings is $-\Delta H_{sys}$ at constant pressure, so $\Delta S_{surr} = -\Delta H_{sys}/T$. Then:

$$\Delta S_{univ} = \Delta S_{sys} - \frac{\Delta H_{sys}}{T} = -\frac{\Delta G}{T}$$

Therefore $\Delta S_{univ} \ge 0$ is equivalent to $\Delta G \le 0$. Free energy is the Second Law expressed using only properties of the system.

#### Differential form and chemical potential

The total differential of $G$ for a system that can exchange matter is:

$$dG = -S\,dT + V\,dP + \sum_i \mu_i\,dn_i$$

where $\mu_i = \left(\partial G/\partial n_i\right)_{T,P,n_{j\ne i}}$ is the **chemical potential** of species $i$, the free energy per mole contributed by adding that species. At constant $T$ and $P$, matter flows (and reactions proceed) in the direction that lowers total $G$, until the chemical potentials balance. Useful derivative relations are:

$$\left(\frac{\partial G}{\partial T}\right)_P = -S, \qquad \left(\frac{\partial G}{\partial P}\right)_T = V$$

The Gibbs–Helmholtz equation relates the temperature dependence of $\Delta G$ to $\Delta H$:

$$\left(\frac{\partial(\Delta G/T)}{\partial T}\right)_P = -\frac{\Delta H}{T^2}$$

### Spontaneity Criteria and the Enthalpy–Entropy Balance

| $\Delta G$ | Term used | Meaning |
| --- | --- | --- |
| Negative | Exergonic | Process is thermodynamically favorable as written. Net free energy is released. |
| Zero | Equilibrium | No net change. Forward and reverse driving forces are equal. |
| Positive | Endergonic | Process is unfavorable as written. It requires free-energy input, usually by coupling. |

Note that *exergonic/endergonic* refer to free energy, whereas *exothermic/endothermic* refer to enthalpy. The two sets of terms are not interchangeable.

| $\Delta H$ | $\Delta S$ | Result | Biological illustration |
| --- | --- | --- | --- |
| Negative | Positive | $\Delta G < 0$ at all temperatures | Oxidation of glucose to $CO_2$ and $H_2O$ |
| Positive | Positive | $\Delta G < 0$ at high $T$ only (entropy-driven) | Hydrophobic association, DNA melting |
| Negative | Negative | $\Delta G < 0$ at low $T$ only (enthalpy-driven) | Protein folding, DNA hybridization |
| Positive | Negative | $\Delta G > 0$ at all temperatures | Reverse of the first case |

For the mixed cases, the crossover temperature is $T = \Delta H/\Delta S$, assuming $\Delta H$ and $\Delta S$ do not vary with temperature. When the heat capacity change $\Delta C_P$ is non-zero (typical for processes that change nonpolar surface exposure in water), the temperature dependences are:

$$\Delta H(T) = \Delta H(T_0) + \Delta C_P\,(T - T_0)$$



$$\Delta S(T) = \Delta S(T_0) + \Delta C_P\ln\frac{T}{T_0}$$



$$\Delta G(T) = \Delta H(T_0)\left(1 - \frac{T}{T_0}\right) + \Delta C_P\left(T - T_0 - T\ln\frac{T}{T_0}\right) + \frac{T}{T_0}\Delta G(T_0)$$

This is the modified Gibbs–Helmholtz equation used to analyze protein stability curves. Because of non-zero $\Delta C_P$, $\Delta G$ for unfolding can pass through zero at *two* temperatures, giving both heat and cold denaturation.

### Standard States and Biochemical Conventions

#### Standard free energy change

$\Delta G^\circ$ is the free energy change when all reactants and products are in their standard states and are converted completely. Chemists define the standard state as 1 M (or 1 bar for gases) and often pH 0, which is unsuitable for biology.

#### Biochemical standard state

Biochemists use the transformed standard free energy, written $\Delta G^{\circ\prime}$ (or $\Delta G^{\circ\prime}$ at 25 °C):

- Temperature of 25 °C (298.15 K); many physiological applications adjust to 37 °C (310.15 K).
- pH 7.0, so $[H^+] = 10^{-7}$ M is taken as the standard concentration and is absorbed into $\Delta G^{\circ\prime}$.
- All other solutes at 1 M.
- Water treated as having unit activity, so $[H_2O]$ is omitted from $K'$ even in reactions where it is consumed or produced.
- Often, $Mg^{2+}$ concentration is also specified (for ATP, typically 1 mM free $Mg^{2+}$ in many tabulations).

For a reaction that consumes or releases protons, the conversion between the chemical standard and the biochemical standard is:

$$\Delta G^{\circ\prime} = \Delta G^\circ + \nu_{H^+}\,RT\ln(10^{-7})$$

where $\nu_{H^+}$ is the net stoichiometric coefficient of $H^+$ as a product (positive) or reactant (negative). Because $RT\ln(10^{-7}) \approx -40.0$ kJ/mol at 25 °C, a reaction that releases a proton becomes more favorable in the biochemical standard state.

### Free Energy and Composition

#### Reaction quotient

For the general reaction $aA + bB \rightleftharpoons cC + dD$:

$$Q = \frac{[C]^c[D]^d}{[A]^a[B]^b}$$



$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

At 25 °C, $RT = 2.479$ kJ/mol, and at 37 °C, $RT = 2.579$ kJ/mol. Using base-10 logarithms:

$$\Delta G = \Delta G^{\circ\prime} + 2.303\,RT\log_{10}Q$$

#### Equilibrium constant

At equilibrium $\Delta G = 0$ and $Q = K_{eq}$, so:

$$\Delta G^{\circ\prime} = -RT\ln K'_{eq}$$



$$K'_{eq} = e^{-\Delta G^{\circ\prime}/RT}$$

The following table shows how $\Delta G^{\circ\prime}$ maps to $K'_{eq}$ at 25 °C. Each change of 5.7 kJ/mol corresponds to a factor of 10 in $K'_{eq}$.

| $\Delta G^{\circ\prime}$ (kJ/mol) | $K'_{eq}$ (approx.) |
| --- | --- |
| −34.2 | $10^{6}$ |
| −17.1 | $10^{3}$ |
| −5.7 | 10 |
| 0 | 1 |
| +5.7 | 0.1 |
| +17.1 | $10^{-3}$ |
| +34.2 | $10^{-6}$ |

A critical consequence is that $\Delta G^{\circ\prime}$ and $\Delta G$ can have opposite signs. A reaction with positive $\Delta G^{\circ\prime}$ can still proceed forward in a cell if the reaction quotient $Q$ is kept sufficiently low by continuous removal of products.

#### Temperature dependence of the equilibrium constant

Substituting $\Delta G^\circ = \Delta H^\circ - T\Delta S^\circ$ gives the van't Hoff equation:

$$\ln K = -\frac{\Delta H^\circ}{RT} + \frac{\Delta S^\circ}{R}$$

A plot of $\ln K$ against $1/T$ is linear (when $\Delta C_P \approx 0$) with slope $-\Delta H^\circ/R$ and intercept $\Delta S^\circ/R$. This is a standard method for estimating enthalpy and entropy changes from equilibrium data.

```mermaid
flowchart TD
    A["Reaction: aA + bB <-> cC + dD"] --> B["Look up or measure ΔG°' (pH 7, 25 °C, 1 M)"]
    B --> C["Measure actual concentrations in the cell or solution"]
    C --> D["Compute Q = [C]^c [D]^d / ([A]^a [B]^b)"]
    D --> E["ΔG = ΔG°' + RT ln Q"]
    E --> F{"Sign of ΔG"}
    F -->|"ΔG < 0"| G["Net forward reaction (exergonic)"]
    F -->|"ΔG = 0"| H["Equilibrium: Q = K'eq"]
    F -->|"ΔG > 0"| I["Net reverse reaction (endergonic as written)"]
    I --> J["Forward direction needs coupling to an exergonic reaction"]
```

### Free Energy and Work

The decrease in Gibbs free energy equals the maximum non-expansion work that can be extracted from a process at constant $T$ and $P$:

$$w_{max} = -\Delta G$$

Real processes yield less work because of irreversibility, with the lost portion dissipated as heat and increasing the entropy of the surroundings. The thermodynamic efficiency of an energy-conversion step is the work actually obtained divided by $-\Delta G$.

Forms of work in biology and their free-energy expressions include:

| Type of work | Free energy expression | Example |
| --- | --- | --- |
| Chemical | $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$ | Biosynthesis driven by ATP |
| Concentration (osmotic) | $\Delta G = RT\ln(c_2/c_1)$ per mole of uncharged solute | Accumulation of a nutrient |
| Electrochemical (ion transport) | $\Delta G = RT\ln(c_2/c_1) + zF\Delta\psi$ | $Na^+/K^+$-ATPase, uptake of $Ca^{2+}$ |
| Electrical (redox) | $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$ | Mitochondrial electron transport |
| Mechanical | $\Delta G = F_{force}\cdot d$ (work per step) | Kinesin, myosin, ribosome translocation |

For ion transport, $z$ is the charge of the ion, $F$ is the Faraday constant (96,485 C/mol, or 96.485 kJ/(V·mol)), and $\Delta\psi$ is the electric potential difference across the membrane. The sign convention requires care: $\Delta G$ is computed for moving the ion *into* the compartment designated as "2" with potential difference $\Delta\psi = \psi_2 - \psi_1$.

#### Redox reactions and the Nernst equation

For an oxidation–reduction reaction in which $n$ moles of electrons are transferred:

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}, \qquad \Delta E^{\circ\prime} = E^{\circ\prime}_{acceptor} - E^{\circ\prime}_{donor}$$

Under non-standard conditions:

$$\Delta E = \Delta E^{\circ\prime} - \frac{RT}{nF}\ln Q$$

Electrons flow spontaneously from a half-reaction with a more negative reduction potential (the donor) to one with a more positive potential (the acceptor). Representative standard reduction potentials at pH 7 (approximate) are: $NAD^+/NADH$ ≈ −0.32 V, ubiquinone/ubiquinol ≈ +0.04 V, cytochrome $c$ (Fe³⁺/Fe²⁺) ≈ +0.25 V, and $\tfrac12 O_2/H_2O$ ≈ +0.82 V. Transfer of two electrons from NADH to $O_2$ across $\Delta E^{\circ\prime}\approx 1.14$ V gives:

$$\Delta G^{\circ\prime} = -2(96.485)(1.14) \approx -220\ \text{kJ/mol}$$

The Nernst equation for the equilibrium potential of a single ion across a membrane is:

$$E_{ion} = \frac{RT}{zF}\ln\frac{[ion]_{out}}{[ion]_{in}}$$

#### Proton-motive force

Chemiosmotic coupling stores free energy in a transmembrane proton gradient. The free energy to move one mole of protons across a membrane is expressed using the proton-motive force $\Delta p$:

$$\Delta G = -F\,\Delta p, \qquad \Delta p = \Delta\psi - \frac{2.303\,RT}{F}\Delta pH$$

At 25 °C, $2.303\,RT/F \approx 59$ mV per pH unit. With $\Delta\psi$ about 150–180 mV (matrix negative) and a $\Delta pH$ of about 0.5–1 in mitochondria, $\Delta p$ is typically on the order of 180–220 mV (values vary by tissue and conditions), giving roughly 17–21 kJ per mole of protons moved.

### Coupled Reactions

#### Additivity

Because $G$ is a state function, free-energy changes for sequential reactions that share a common intermediate add:

$$\Delta G_{total} = \Delta G_1 + \Delta G_2$$

An endergonic reaction ($\Delta G_1 > 0$) can proceed if it is coupled to an exergonic reaction such that the *sum* is negative. The equilibrium constants multiply: $K_{total} = K_1K_2$.

#### Example: glucose phosphorylation

| Reaction | $\Delta G^{\circ\prime}$ (kJ/mol) |
| --- | --- |
| Glucose + $P_i$ → glucose-6-phosphate + $H_2O$ | +13.8 |
| ATP + $H_2O$ → ADP + $P_i$ | −30.5 |
| **Sum:** Glucose + ATP → glucose-6-phosphate + ADP | **−16.7** |

Direct phosphorylation by inorganic phosphate is unfavorable. Coupling it to ATP hydrolysis through a common intermediate (the phosphoryl group, transferred by hexokinase) makes the overall process strongly favorable. Importantly, coupling is *mechanistic*: the enzyme provides a pathway (such as a phosphoryl-enzyme intermediate or a coupled conformational change) that physically links the two reactions. Hydrolyzing ATP in solution next to an unrelated endergonic reaction does not drive it.

#### Group transfer potentials

The standard free energy of hydrolysis ranks compounds by their tendency to transfer a phosphoryl group. Representative values (approximate, pH 7, kJ/mol):

| Compound | $\Delta G^{\circ\prime}$ of hydrolysis |
| --- | --- |
| Phosphoenolpyruvate | −61.9 |
| 1,3-Bisphosphoglycerate | −49.4 |
| Phosphocreatine | −43.0 |
| ATP (→ ADP + $P_i$) | −30.5 |
| Glucose-1-phosphate | −20.9 |
| Glucose-6-phosphate | −13.8 |

A compound can phosphorylate another compound lower on the list. ATP occupies an intermediate position, which lets it serve as a universal shuttle between high-energy donors and low-energy acceptors.

#### Why ATP hydrolysis is highly exergonic

Several contributions have been invoked [the relative weight of each factor depends on conditions and the model used]:

- Relief of electrostatic repulsion between the negatively charged phosphates of ATP.
- Greater resonance stabilization of the products $ADP$ and $P_i$ compared with ATP.
- Favorable solvation (hydration) of the products.
- Entropy increase from converting one molecule into two.
- Ionization of the product phosphate at pH 7 releasing a proton into a low-$[H^+]$ medium.

The phrase "high-energy bond" is a convention. The free energy comes from the difference between reactants and products overall, not from energy stored in a single bond.

#### Actual free energy of ATP hydrolysis in cells

Writing the reaction quotient:

$$\Delta G_{ATP} = \Delta G^{\circ\prime} + RT\ln\frac{[ADP][P_i]}{[ATP]}$$

In a typical cell, the ratio $[ATP]/[ADP]$ is maintained at 5–10 or higher, and $[ADP]$ and $[P_i]$ are in the millimolar range or below. Therefore, the actual free energy is much more negative than the standard value, roughly −50 to −65 kJ/mol (the range varies with cell type, pH, ionic strength, and free $Mg^{2+}$). Maintaining $[ATP]/[ADP]$ far from the equilibrium ratio is itself a use of free energy. It is a store of "thermodynamic push" that can drive about 10⁸-fold concentration gradients (for a 1:1 stoichiometry, ideal uncharged solute) before reaching equilibrium.

The adenylate energy charge is a related regulatory index:

$$EC = \frac{[ATP] + \tfrac12[ADP]}{[ATP] + [ADP] + [AMP]}$$

Healthy cells maintain $EC$ at about 0.8–0.95.

### Free Energy in Metabolic Pathways

#### Equilibrium versus steady state

Living cells are open systems in a non-equilibrium steady state. If all reactions in a pathway were at equilibrium, no net flux would occur. Reactions with $\Delta G$ near zero are "near-equilibrium" reactions and respond readily to changes in substrate or product levels, so their direction can reverse. Reactions with large negative $\Delta G$ (typically −15 to −30 kJ/mol or more in vivo) are "far from equilibrium" and are generally irreversible and enzymatically regulated. Examples in glycolysis are hexokinase, phosphofructokinase-1, and pyruvate kinase. This explains why gluconeogenesis bypasses those steps with different enzymes.

#### Pulling a reaction forward

A reaction with a small positive $\Delta G^{\circ\prime}$ can proceed in the forward direction if the following step quickly removes its product. In glycolysis, the aldolase reaction has $\Delta G^{\circ\prime}\approx +23.8$ kJ/mol but runs forward in cells because triose phosphates are consumed rapidly, keeping $Q$ very small, so the actual $\Delta G$ is near zero or slightly negative.

#### Energy yield of aerobic respiration

Complete oxidation of glucose:

$$C_6H_{12}O_6 + 6\,O_2 \rightarrow 6\,CO_2 + 6\,H_2O$$

has $\Delta G^{\circ\prime}\approx -2870$ kJ/mol. With roughly 30 ATP per glucose (estimates range from about 28 to 32), the captured free energy at standard ATP values is about $30\times30.5\approx915$ kJ (≈32%). Using the in vivo ATP free energy (roughly −50 to −60 kJ/mol), the efficiency is about 50–60%. The remainder is dissipated as heat.

### Biomolecular Applications

#### Protein folding and stability

For a two-state transition $N \rightleftharpoons U$:

$$K_U = \frac{[U]}{[N]}, \qquad \Delta G_{unfold} = -RT\ln K_U$$

The stability at 25 °C of small globular proteins is typically 20–65 kJ/mol (5–15 kcal/mol). This small net value results from large opposing terms: conformational entropy loss on folding (−$T\Delta S_{chain}$, very unfavorable) offset by favorable solvent entropy from the hydrophobic effect and favorable enthalpy from packing and hydrogen bonding.

- The midpoint of thermal denaturation, $T_m$, is where $\Delta G = 0$ and $K_U = 1$. With a two-state model and constant $\Delta H_m$, $\Delta S_m = \Delta H_m/T_m$.
- In chemical denaturation, $\Delta G$ is frequently extrapolated linearly to zero denaturant using the linear extrapolation model:

$$\Delta G_{unfold}([D]) = \Delta G_{unfold}(H_2O) - m[D]$$

where $[D]$ is denaturant concentration (urea or guanidinium chloride) and $m$ reflects the change in solvent-accessible surface area on unfolding. The linear extrapolation is an empirical model, and its accuracy depends on the protein.

- Mutations are evaluated by $\Delta\Delta G = \Delta G_{mutant} - \Delta G_{wild\text{-}type}$.

#### Ligand and substrate binding

For $P + L \rightleftharpoons PL$ with dissociation constant $K_d = [P][L]/[PL]$:

$$\Delta G^\circ_{bind} = RT\ln\frac{K_d}{c^\circ}$$

where $c^\circ = 1$ M is the standard concentration. At 25 °C, a $K_d$ of 1 nM corresponds to about −51 kJ/mol, and 1 µM to about −34 kJ/mol. Isothermal titration calorimetry (ITC) measures $\Delta H$ and $K_d$ directly in a single experiment and derives $\Delta G$ and $T\Delta S$ from them:

$$\Delta G = -RT\ln K_a = \Delta H - T\Delta S$$

The common observation of **enthalpy–entropy compensation** (more favorable $\Delta H$ accompanied by less favorable $-T\Delta S$) means that substantial engineering of $\Delta H$ may produce little net change in $\Delta G$. The physical generality of compensation is debated, because experimental errors in $\Delta H$ and $T\Delta S$ are correlated and can create an apparent compensation.

#### Enzymes

Enzymes do not alter $\Delta G$ or $K_{eq}$ of a reaction. They lower the free energy of activation, $\Delta G^\ddagger$, by stabilizing the transition state. According to transition-state theory:

$$k = \frac{k_BT}{h}\,e^{-\Delta G^\ddagger/RT}$$

where $h$ is Planck's constant. A reduction of $\Delta G^\ddagger$ by 5.7 kJ/mol increases the rate about tenfold at 25 °C. Enzymes accelerate the forward and reverse directions equally, leaving the ratio (the equilibrium constant) unchanged.

#### Nucleic acids

The stability of DNA and RNA duplexes is predicted with nearest-neighbor models, in which $\Delta G^\circ_{37}$ is the sum of stacking contributions for each adjacent base-pair step plus initiation and terminal terms. Melting temperature depends on strand concentration and salt: $T_m = \Delta H^\circ/(\Delta S^\circ + R\ln(C_T/4))$ for non-self-complementary duplexes, where $C_T$ is total strand concentration. RNA secondary-structure prediction algorithms (such as dynamic-programming minimum-free-energy folding) rely on these parameters.

#### Membranes and transport

- **Passive diffusion:** Solute moves down its concentration gradient with $\Delta G = RT\ln(c_{in}/c_{out}) < 0$ for uncharged solutes moving from higher to lower concentration.
- **Primary active transport:** A pump such as the $Na^+/K^+$-ATPase uses ATP hydrolysis to move ions against their electrochemical gradients. Roughly 3 $Na^+$ out and 2 $K^+$ in per ATP.
- **Secondary active transport:** Co-transporters such as the sodium–glucose symporter use the downhill free energy of $Na^+$ movement to drive uphill glucose uptake.

### Worked Examples

Numerical results are approximate and depend on assumed temperature, pH, ionic strength, and reference states.

**Example**

The script below implements several relationships from this topic: converting between $\Delta G^{\circ\prime}$ and $K'_{eq}$, computing the actual $\Delta G$ from concentrations, computing the free energy of an ion gradient, and evaluating a protein stability curve with non-zero $\Delta C_P$.

```python
import math

R  = 8.314462618e-3   # kJ/(mol K)
F  = 96.485           # kJ/(V mol)

def K_from_dG0(dG0, T=298.15):
    return math.exp(-dG0 / (R * T))

def dG0_from_K(K, T=298.15):
    return -R * T * math.log(K)

def dG_actual(dG0, Q, T=310.15):
    return dG0 + R * T * math.log(Q)

def dG_ion(c_in, c_out, z, dpsi_V, T=310.15):
    """Free energy (kJ/mol) to move an ion from outside to inside.
    dpsi_V = psi_in - psi_out in volts."""
    return R * T * math.log(c_in / c_out) + z * F * dpsi_V

def dG_stability(T, dH0, T0, dG0, dCp):
    """Modified Gibbs-Helmholtz equation (kJ/mol); dCp in kJ/(mol K)."""
    return (dH0 * (1 - T / T0)
            + dCp * (T - T0 - T * math.log(T / T0))
            + (T / T0) * dG0)

# 1. Equilibrium constant for dG0' = -30.5 kJ/mol (ATP hydrolysis)
print(f"K for dG0' = -30.5 kJ/mol: {K_from_dG0(-30.5):.3e}")

# 2. Actual dG for ATP hydrolysis at 37 C
ATP, ADP, Pi = 5e-3, 0.5e-3, 5e-3
Q = (ADP * Pi) / ATP
print(f"Q = {Q:.2e}; actual dG = {dG_actual(-30.5, Q):.1f} kJ/mol")

# 3. Aldolase step: dG0' = +23.8 kJ/mol, but low product ratio
Q_ald = 1e-4
print(f"Aldolase actual dG with Q = 1e-4: {dG_actual(23.8, Q_ald):.1f} kJ/mol")

# 4. Moving Na+ into a cell (10 mM in, 145 mM out, membrane -70 mV)
print(f"Na+ influx dG: {dG_ion(10e-3, 145e-3, +1, -0.070):.1f} kJ/mol")

# 5. Protein stability curve with dCp (illustrative values)
dH0, T0, dG0, dCp = 200.0, 298.15, 30.0, 6.0   # kJ/mol, K, kJ/mol, kJ/(mol K)
for T in (273.15, 298.15, 323.15, 343.15, 353.15):
    print(f"T = {T - 273.15:5.1f} C: dG_unfold = {dG_stability(T, dH0, T0, dG0, dCp):6.1f} kJ/mol")
```

**Output**

```plaintext
K for dG0' = -30.5 kJ/mol: 2.223e+05
Q = 5.00e-04; actual dG = -50.7 kJ/mol
Aldolase actual dG with Q = 1e-4: 0.2 kJ/mol
Na+ influx dG: -13.8 kJ/mol
T =   0.0 C: dG_unfold =   21.5 kJ/mol
T =  25.0 C: dG_unfold =   30.0 kJ/mol
T =  50.0 C: dG_unfold =   18.2 kJ/mol
T =  70.0 C: dG_unfold =    2.4 kJ/mol
T =  80.0 C: dG_unfold =   -7.4 kJ/mol
```

Interpretation of the results:

- **ATP hydrolysis** has $K'_{eq}\approx 2.2\times10^{5}$ at standard conditions. At the stated physiological concentrations the actual free energy is about −51 kJ/mol, considerably more negative than the standard value because the cell keeps $Q$ far below $K'_{eq}$.
- **The aldolase step** has an unfavorable standard free energy (+23.8 kJ/mol), but a low reaction quotient brings the actual $\Delta G$ to about zero. The reaction can then proceed forward with only a small push, illustrating how product removal pulls near-equilibrium steps.
- **Sodium influx** is strongly downhill (−13.8 kJ/mol) because both the concentration gradient and the negative membrane potential favor entry. This stored free energy is what secondary active transporters harvest.
- **The stability curve** with $\Delta C_P > 0$ (an illustrative value) is parabolic in temperature: maximum stability near 25 °C and decreasing at both higher and lower temperatures. Within this temperature range, $\Delta G$ crosses zero near 71 °C (heat denaturation). Cold denaturation would require crossing zero at a low temperature, which occurs well below 0 °C for these parameters. [Inference: the specific cold-denaturation temperature for this hypothetical protein is not calculated here and depends on the parameters.]

### Common Misconceptions

- **"A negative $\Delta G$ means the reaction is fast."** $\Delta G$ is a thermodynamic quantity and describes only direction and extent. Rates are determined by activation free energy.
- **"A positive $\Delta G^{\circ\prime}$ means a reaction cannot occur."** The actual $\Delta G$ depends on concentrations through $Q$. Many reactions with positive $\Delta G^{\circ\prime}$ proceed in cells because their products are removed rapidly.
- **"ATP stores energy in its phosphate bonds."** Bond breaking always requires energy. The large negative $\Delta G$ of hydrolysis arises from the stability of the products relative to ATP (charge repulsion relief, resonance, solvation, entropy).
- **"Enzymes change $\Delta G$ of a reaction."** Enzymes change only $\Delta G^\ddagger$ and thus the rate. $\Delta G$, $K_{eq}$, and the position of equilibrium are unchanged.
- **"Exergonic is the same as exothermic."** Exergonic refers to $\Delta G<0$. A reaction can be endothermic ($\Delta H>0$) and still exergonic if $T\Delta S$ is large enough.
- **"Equilibrium is the goal of living systems."** Cells in equilibrium are dead. Organisms maintain a non-equilibrium steady state through continuous free-energy input.
- **Sign convention errors.** $\Delta G$ values refer to the reaction as written. Reversing a reaction reverses the sign, and multiplying the stoichiometry multiplies $\Delta G$ (but not the sign).

### Practice Problems

1. A reaction has $\Delta H = -20$ kJ/mol and $\Delta S = -80$ J/(mol·K). Calculate $\Delta G$ at 298 K and find the temperature above which it becomes non-spontaneous.
2. The reaction $A \rightleftharpoons B$ has $\Delta G^{\circ\prime} = +7.5$ kJ/mol at 25 °C. Calculate $K'_{eq}$. What ratio $[B]/[A]$ is needed for $\Delta G = 0$, and what ratio gives $\Delta G = -5.7$ kJ/mol?
3. Fumarate hydration to malate has $\Delta G^{\circ\prime}\approx -3.8$ kJ/mol. If $[malate]/[fumarate] = 5$ at 37 °C, compute the actual $\Delta G$ and state the net direction.
4. Calculate the free energy to accumulate an uncharged nutrient from 10 µM outside to 10 mM inside at 37 °C. How many ATP (with in vivo $\Delta G = -55$ kJ/mol, 1:1 stoichiometry) are needed at minimum per molecule transported?
5. For the redox reaction $NADH + \tfrac12O_2 + H^+ \rightarrow NAD^+ + H_2O$, with $E^{\circ\prime}(NAD^+/NADH)=-0.32$ V and $E^{\circ\prime}(\tfrac12O_2/H_2O)=+0.82$ V, calculate $\Delta G^{\circ\prime}$ for the transfer of 2 electrons.
6. Explain why an enzyme that doubles the rate of the forward reaction also doubles the rate of the reverse reaction, and why the equilibrium constant is unchanged.

**Answers**

1. $\Delta G = -20{,}000 - (298)(-80) = -20{,}000 + 23{,}840 = +3.84$ kJ/mol. This is already positive at 298 K. The crossover temperature is $T=\Delta H/\Delta S = 20{,}000/80 = 250$ K, so the reaction is spontaneous only below 250 K (−23 °C).
2. $K'_{eq} = e^{-7.5/2.479}\approx 0.049$. For $\Delta G=0$, $[B]/[A] = K'_{eq}\approx 0.049$. For $\Delta G = -5.7$ kJ/mol, $RT\ln Q = -13.2$ kJ/mol, so $Q = e^{-13.2/2.479}\approx 4.9\times10^{-3}$ (a ratio of roughly 0.005).
3. $\Delta G = -3.8 + (2.579)\ln 5 = -3.8 + 4.15 \approx +0.35$ kJ/mol. This is slightly positive, so the net reaction is slightly in the reverse direction (malate to fumarate), and the system is near equilibrium.
4. $\Delta G = RT\ln(10^{-2}/10^{-5}) = 2.579\times\ln(1000) = 2.579\times6.908\approx 17.8$ kJ/mol. At −55 kJ/mol per ATP, at least $17.8/55\approx 0.32$ ATP per molecule is needed (so an ATP could, in principle, power about three transport events if perfectly coupled; real stoichiometries are integers and less than ideal).
5. $\Delta E^{\circ\prime} = 0.82 - (-0.32) = 1.14$ V, and $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime} = -2(96.485)(1.14) \approx -220$ kJ/mol.
6. An enzyme lowers the activation free energy barrier by stabilizing the transition state, which is shared by the forward and reverse reactions. Both rate constants increase by the same factor, so $K_{eq} = k_f/k_r$ is unchanged. Enzymes cannot alter $\Delta G$.

**Conclusion**

Gibbs free energy, $G = H - TS$, is the central quantity for predicting spontaneity in constant-temperature, constant-pressure systems such as cells. A process is spontaneous when $\Delta G<0$, is at equilibrium when $\Delta G=0$, and requires coupling when $\Delta G>0$. The actual $\Delta G$ depends on both the standard value and the reaction quotient, $\Delta G=\Delta G^{\circ\prime}+RT\ln Q$, and is connected to the equilibrium constant, the redox potential, ion gradients, and binding affinities. Cells use ATP hydrolysis and other highly exergonic processes to drive endergonic reactions through mechanistic coupling, and they hold ATP/ADP ratios and metabolite concentrations far from equilibrium in order to maintain flux. Because $\Delta G$ describes thermodynamics only, enzymes regulate rates without changing it.

**Related Topics**

- Second Law, entropy, and non-equilibrium thermodynamics
- Enthalpy, heat capacity, and calorimetry (DSC and ITC)
- Chemical potential, activity, and non-ideal solutions
- Standard reduction potentials and the electron transport chain
- Chemiosmosis, proton-motive force, and ATP synthase
- ATP hydrolysis, phosphoryl-transfer potential, and energy charge
- Enzyme kinetics, transition-state theory, and catalysis
- Metabolic control analysis and thermodynamic constraints on pathways
- Protein stability, folding landscapes, and heat and cold denaturation
- Nucleic acid thermodynamics and nearest-neighbor models
- Membrane transport energetics and the Nernst and Goldman equations
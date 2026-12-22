## Chemical Reactions and Equilibrium


### Overview

A **chemical reaction** is a process in which bonds between atoms are broken and formed, converting **reactants** into **products**. In living systems, thousands of coupled reactions make up **metabolism**. Whether a reaction proceeds, how fast it proceeds, and where it settles are governed by three distinct concepts:

- **Stoichiometry:** the quantitative relationships among reactants and products.
- **Kinetics:** the rate at which a reaction approaches its final state.
- **Thermodynamics and equilibrium:** the direction of spontaneous change and the composition at which no further net change occurs.

Biological systems are typically **open systems** held far from equilibrium by continuous input of matter and energy. Understanding equilibrium is nevertheless essential, because it defines the direction in which each reaction is driven, how much energy a reaction can release or require, and how cells use coupling, enzymes, and concentration control to run otherwise unfavorable processes.

**Key Points**

- Chemical reactions conserve mass and charge; atoms are rearranged, not created or destroyed.
- Kinetics (how fast) and thermodynamics (how far, and in which direction) are independent properties of a reaction.
- A reaction at **chemical equilibrium** has equal forward and reverse rates, not equal concentrations.
- Living cells are in a **steady state**, not equilibrium; a cell at equilibrium with its surroundings is dead.
- Enzymes accelerate the approach to equilibrium but never change the equilibrium position.

---

### Types of Chemical Reactions in Biology

| Reaction type | General form | Biological example |
| --- | --- | --- |
| Synthesis (anabolic, dehydration) | $A + B \rightarrow AB$ | Formation of a peptide bond between amino acids, releasing water |
| Decomposition (catabolic, hydrolysis) | $AB \rightarrow A + B$ | Hydrolysis of ATP to ADP and inorganic phosphate |
| Oxidation–reduction (redox) | $A_{red} + B_{ox} \rightarrow A_{ox} + B_{red}$ | Oxidation of NADH in the electron transport chain |
| Exchange / group transfer | $AB + C \rightarrow AC + B$ | Kinase transfer of a phosphate group from ATP to a protein |
| Isomerization | $A \rightarrow A'$ | Glucose-6-phosphate to fructose-6-phosphate |
| Condensation and cleavage | Joining or splitting with removal or addition of a small molecule | Fatty acid synthesis, aldolase cleavage of fructose-1,6-bisphosphate |
| Acid–base (proton transfer) | $HA + B \rightleftharpoons A^- + BH^+$ | Ionization of amino acid side chains |

#### Redox reactions

An **oxidation** is a loss of electrons (or hydrogen atoms, or gain of oxygen), and a **reduction** is a gain of electrons. The two always occur together. In cells, electrons are commonly carried by **NAD⁺/NADH**, **NADP⁺/NADPH**, and **FAD/FADH₂**.

$$NAD^+ + 2e^- + H^+ \rightleftharpoons NADH$$

#### Reversible and irreversible reactions

Most reactions are in principle reversible, indicated by $\rightleftharpoons$. In practice, a reaction with a very large equilibrium constant, or one coupled to a strongly favorable process, behaves as effectively irreversible under cellular conditions.

---

### Stoichiometry and the Mole Concept

A **balanced equation** shows the ratio in which species react. For aerobic oxidation of glucose:

$$C_6H_{12}O_6 + 6\,O_2 \rightarrow 6\,CO_2 + 6\,H_2O$$

One mole of glucose consumes six moles of oxygen. The **mole** is $6.022 \times 10^{23}$ entities. Concentration is expressed as **molarity** ($M$, mol/L), and the amount of a substance is related to its mass by molar mass:

$$n = \frac{m}{M_r}$$

**Example**

How many moles are in 18.0 g of glucose ($M_r = 180.16$ g/mol)?

$$n = \frac{18.0\ \text{g}}{180.16\ \text{g/mol}} \approx 0.100\ \text{mol}$$

Oxidizing this amount fully would consume about 0.600 mol of $O_2$ and produce about 0.600 mol of $CO_2$.

---

### Reaction Rates and Kinetics

#### Rate laws

The **rate** of a reaction is the change in concentration of a reactant or product per unit time. For the reaction $aA + bB \rightarrow \text{products}$, the empirical **rate law** is:

$$v = k[A]^m[B]^n$$

where $k$ is the **rate constant**, and $m$ and $n$ are **reaction orders** determined experimentally (they do not generally equal the stoichiometric coefficients). The overall order is $m + n$.

| Order | Rate law | Integrated form | Half-life |
| --- | --- | --- | --- |
| Zero | $v = k$ | $[A] = [A]_0 - kt$ | $t_{1/2} = \dfrac{[A]_0}{2k}$ |
| First | $v = k[A]$ | $\ln[A] = \ln[A]_0 - kt$ | $t_{1/2} = \dfrac{\ln 2}{k}$ |
| Second | $v = k[A]^2$ | $\dfrac{1}{[A]} = \dfrac{1}{[A]_0} + kt$ | $t_{1/2} = \dfrac{1}{k[A]_0}$ |

**Example**

Radioactive decay and many drug-clearance processes follow first-order kinetics. If a compound has $k = 0.0693\ \text{h}^{-1}$:

$$t_{1/2} = \frac{0.693}{0.0693\ \text{h}^{-1}} = 10\ \text{h}$$

After 30 hours (three half-lives), $(1/2)^3 = 12.5\%$ remains.

#### Collision theory and the transition state

For a reaction to occur, molecules must collide with sufficient energy and a suitable orientation. The minimum energy required is the **activation energy** ($E_a$). At the top of the energy barrier lies the **transition state**, a transient, high-energy arrangement of atoms that is neither reactant nor product.

#### The Arrhenius equation

$$k = A\,e^{-E_a/RT}$$

where $A$ is the pre-exponential (frequency) factor, $R = 8.314\ \text{J mol}^{-1}\text{K}^{-1}$, and $T$ is absolute temperature. Raising temperature or lowering $E_a$ increases $k$. As a rough rule, many reactions near room temperature roughly double to triple in rate for each 10 °C rise, though this is only an approximation and varies with $E_a$.

#### Factors affecting reaction rate

- **Concentration** of reactants (more collisions)
- **Temperature** (greater fraction of molecules exceed $E_a$)
- **Catalysts** (lower $E_a$)
- **Surface area or physical state** (for heterogeneous reactions)
- **Medium effects** such as pH, solvent, and ionic strength

#### Catalysis and enzymes

A **catalyst** increases the rate of a reaction without being consumed. It provides an alternative pathway with a lower activation energy and speeds up the forward and reverse reactions equally. **Enzymes** are biological catalysts, mostly proteins, whose active sites stabilize the transition state through proximity and orientation effects, acid–base catalysis, covalent catalysis, strain, and metal-ion catalysis.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="100%" role="img" aria-label="Reaction energy profile with and without catalyst">
<title>Reaction Energy Profile (svg_diagram)</title>
<text x="280" y="22" text-anchor="middle" font-size="14" font-family="sans-serif" fill="currentColor">Reaction Energy Profile (svg_diagram)</text>

<line x1="70" y1="290" x2="520" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="290" x2="70" y2="40" stroke="currentColor" stroke-width="1.5" />
<text x="295" y="318" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor">Reaction progress</text>
<text x="22" y="165" text-anchor="middle" font-size="12" font-family="sans-serif" fill="currentColor" transform="rotate(-90 22 165)">Free energy (G)</text>

<path d="M 70 200 C 120 200, 150 200, 190 150 C 220 70, 250 60, 280 60 C 310 60, 340 70, 370 150 C 410 230, 440 240, 510 240" fill="none" stroke="#d9534f" stroke-width="2.5" />

<path d="M 70 200 C 120 200, 150 200, 190 170 C 220 130, 250 115, 280 115 C 310 115, 340 130, 370 175 C 410 230, 440 240, 510 240" fill="none" stroke="#4a90d9" stroke-width="2.5" stroke-dasharray="6 4" />

<text x="78" y="190" font-size="11" font-family="sans-serif" fill="currentColor">Reactants</text>
<text x="440" y="262" font-size="11" font-family="sans-serif" fill="currentColor">Products</text>
<text x="285" y="52" font-size="11" font-family="sans-serif" fill="currentColor">Transition state (uncatalyzed)</text>
<text x="285" y="108" font-size="11" font-family="sans-serif" fill="currentColor">Transition state (catalyzed)</text>

<line x1="150" y1="200" x2="150" y2="62" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<text x="108" y="135" font-size="11" font-family="sans-serif" fill="currentColor">Ea</text>

<line x1="490" y1="200" x2="490" y2="240" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="200" x2="490" y2="200" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" opacity="0.6" />
<text x="496" y="224" font-size="11" font-family="sans-serif" fill="currentColor">ΔG</text>

<line x1="340" y1="285" x2="365" y2="285" stroke="#d9534f" stroke-width="2.5" />
<text x="370" y="289" font-size="10" font-family="sans-serif" fill="currentColor">Uncatalyzed</text>
<line x1="430" y1="285" x2="455" y2="285" stroke="#4a90d9" stroke-width="2.5" stroke-dasharray="6 4" />
<text x="460" y="289" font-size="10" font-family="sans-serif" fill="currentColor">Catalyzed</text>
</svg>

**Key Points**

- The catalyst lowers the barrier, but the free-energy difference between reactants and products ($\Delta G$) is unchanged.
- Rate and equilibrium are separate questions: a thermodynamically favorable reaction can be extremely slow without a catalyst.

---

### Chemical Equilibrium

#### Dynamic equilibrium

For a reversible reaction:

$$aA + bB \rightleftharpoons cC + dD$$

the forward rate decreases as reactants are consumed, while the reverse rate increases as products accumulate. **Equilibrium** is reached when the two rates are equal. Macroscopic concentrations then remain constant, although molecules continue to interconvert, which is why it is called a *dynamic* equilibrium.

```mermaid
flowchart LR
    A["Start: only reactants"] --> B["Forward rate high, reverse rate near zero"]
    B --> C["Reactants consumed, products accumulate"]
    C --> D["Forward rate decreases, reverse rate increases"]
    D --> E["Equilibrium: forward rate equals reverse rate"]
    E --> F["Net concentrations constant"]
```

#### The equilibrium constant

At equilibrium, the **law of mass action** gives:

$$K_{eq} = \frac{[C]^c[D]^d}{[A]^a[B]^b}$$

Concentrations are those at equilibrium (strictly, activities relative to a standard state). Pure solids, pure liquids, and the solvent (when in large excess, such as water in dilute aqueous solution) are omitted from the expression.

| Value of $K_{eq}$ | Meaning |
| --- | --- |
| $K_{eq} \gg 1$ | Products strongly favored at equilibrium |
| $K_{eq} \approx 1$ | Appreciable amounts of both reactants and products |
| $K_{eq} \ll 1$ | Reactants strongly favored at equilibrium |

The constant depends on **temperature** but not on initial concentrations, pressure changes, or the presence of a catalyst. Using kinetic constants, it also equals the ratio of rate constants for the forward and reverse steps:

$$K_{eq} = \frac{k_{forward}}{k_{reverse}}$$

#### Manipulating equilibrium constants

- **Reversing** a reaction inverts the constant: $K' = 1/K$.
- **Multiplying** coefficients by $n$ raises it to a power: $K' = K^n$.
- **Adding** reactions multiplies their constants: $K_{net} = K_1 \times K_2$.

The last rule is the mathematical basis for coupling reactions in metabolism.

#### Reaction quotient

The **reaction quotient** $Q$ has the same form as $K_{eq}$ but uses the *current* concentrations, whether or not the system is at equilibrium:

$$Q = \frac{[C]^c[D]^d}{[A]^a[B]^b}$$

| Comparison | Direction of net reaction |
| --- | --- |
| $Q < K_{eq}$ | Proceeds forward (toward products) |
| $Q = K_{eq}$ | At equilibrium; no net change |
| $Q > K_{eq}$ | Proceeds in reverse (toward reactants) |

**Example**

For the isomerization glucose-6-phosphate (G6P) $\rightleftharpoons$ fructose-6-phosphate (F6P), $K_{eq} \approx 0.5$ at physiological temperature (approximate value). Suppose a cell has $[G6P] = 0.20$ mM and $[F6P] = 0.06$ mM.

$$Q = \frac{[F6P]}{[G6P]} = \frac{0.06}{0.20} = 0.30$$

Since $Q = 0.30 < K_{eq} = 0.5$, the net reaction proceeds forward, converting G6P to F6P until the ratio reaches about 0.5.

#### Worked ICE-table calculation

**Example**

For $A \rightleftharpoons B$ with $K_{eq} = 4.0$, starting with $[A]_0 = 1.0$ M and $[B]_0 = 0$, find equilibrium concentrations.

|  | $[A]$ | $[B]$ |
| --- | --- | --- |
| Initial | 1.0 | 0 |
| Change | $-x$ | $+x$ |
| Equilibrium | $1.0 - x$ | $x$ |

$$K_{eq} = \frac{x}{1.0 - x} = 4.0 \;\Rightarrow\; x = 0.80$$

Equilibrium concentrations: $[A] = 0.20$ M and $[B] = 0.80$ M. The same result is reached regardless of whether the system starts from pure A, pure B, or a mixture with the same total concentration.

#### Equilibrium in gas-phase and aqueous systems

For gas-phase reactions, an equilibrium constant can be written in terms of partial pressures ($K_p$). The two forms are related by:

$$K_p = K_c\,(RT)^{\Delta n_{gas}}$$

where $\Delta n_{gas}$ is the change in moles of gas across the reaction. The biologically relevant gas equilibria include oxygen and carbon dioxide binding and exchange.

---

### Le Chatelier's Principle

**Le Chatelier's principle** states that when a system at equilibrium is disturbed, it shifts in the direction that partially counteracts the disturbance, until a new equilibrium is established.

| Disturbance | Shift |
| --- | --- |
| Increase reactant concentration | Toward products |
| Increase product concentration | Toward reactants |
| Remove a product | Toward products |
| Increase pressure (gas-phase, $\Delta n \ne 0$) | Toward fewer moles of gas |
| Increase temperature | Toward the endothermic direction; $K_{eq}$ changes |
| Add a catalyst | No shift; equilibrium reached faster |

Only a change in **temperature** alters the numerical value of $K_{eq}$. Changes in concentration or pressure change the position (the composition) but not the constant.

**Example**

*Hemoglobin and oxygen:* the binding equilibrium $Hb + O_2 \rightleftharpoons HbO_2$ shifts toward oxygen release in tissues where $P_{O_2}$ is low (removal of reactant favors dissociation) and toward oxygen loading in the lungs where $P_{O_2}$ is high.

**Example**

*Metabolic pull:* in a pathway $A \rightleftharpoons B \rightarrow C$, if the second step rapidly removes B, the first step is pulled forward even if its standalone $K_{eq}$ is unfavorable. Many unfavorable reactions in glycolysis proceed because a subsequent step consumes the product.

The van 't Hoff equation expresses the temperature dependence of the constant:

$$\ln\frac{K_2}{K_1} = -\frac{\Delta H^\circ}{R}\left(\frac{1}{T_2} - \frac{1}{T_1}\right)$$

For an endothermic reaction ($\Delta H^\circ > 0$), $K_{eq}$ increases with temperature. For an exothermic reaction, it decreases.

---

### Thermodynamics of Reactions

#### Enthalpy, entropy, and free energy

- **Enthalpy** ($\Delta H$): heat exchanged at constant pressure. Negative means exothermic (heat released).
- **Entropy** ($\Delta S$): change in the dispersal of energy and the number of accessible microstates. The second law states that the total entropy of the universe increases in any spontaneous process.
- **Gibbs free energy** ($\Delta G$): the energy available to do work at constant temperature and pressure.

$$\Delta G = \Delta H - T\Delta S$$

| $\Delta G$ | Process |
| --- | --- |
| $< 0$ | **Exergonic**; spontaneous in the forward direction |
| $= 0$ | At equilibrium |
| $> 0$ | **Endergonic**; non-spontaneous as written (the reverse is spontaneous) |

"Spontaneous" refers only to thermodynamic direction and says nothing about speed.

#### Standard free energy and its relation to $K_{eq}$

The **standard free energy change** $\Delta G^\circ$ applies when all reactants and products are at standard conditions (1 M, 1 atm, 25 °C). The relationship to the equilibrium constant is:

$$\Delta G^\circ = -RT\ln K_{eq}$$

At 25 °C, this is equivalent to $\Delta G^\circ \approx -5.7\ \log_{10}K_{eq}$ kJ/mol, so each tenfold change in $K_{eq}$ corresponds to about 5.7 kJ/mol.

| $K_{eq}$ | $\Delta G^\circ$ (kJ/mol, 25 °C, approx.) |
| --- | --- |
| $10^{-3}$ | +17 |
| $10^{-1}$ | +5.7 |
| 1 | 0 |
| $10$ | −5.7 |
| $10^{3}$ | −17 |
| $10^{6}$ | −34 |

#### Actual free energy under real conditions

The real driving force depends on the current concentrations through $Q$:

$$\Delta G = \Delta G^\circ + RT\ln Q$$

At equilibrium $\Delta G = 0$ and $Q = K_{eq}$, which recovers $\Delta G^\circ = -RT\ln K_{eq}$.

**Example**

For G6P $\rightleftharpoons$ F6P, $K_{eq} \approx 0.5$ so $\Delta G^\circ = -RT\ln(0.5)$. With $R = 8.314\times10^{-3}$ kJ mol⁻¹K⁻¹ and $T = 310$ K:

$$\Delta G^\circ = -(8.314\times10^{-3})(310)\ln(0.5) \approx +1.8\ \text{kJ/mol}$$

With $Q = 0.30$:

$$\Delta G = 1.8 + (8.314\times10^{-3})(310)\ln(0.30) \approx 1.8 - 3.1 = -1.3\ \text{kJ/mol}$$

Even though $\Delta G^\circ$ is slightly positive, $\Delta G$ is negative at these cellular concentrations, so the reaction runs forward. This illustrates why **cellular concentrations matter more than standard values** in predicting direction.

#### The biochemical standard state

Biochemists commonly use $\Delta G^{\circ\prime}$, defined at pH 7.0 (with $[H^+]$ set to $10^{-7}$ M, and water activity taken as 1, and often with 1 mM $Mg^{2+}$ for reactions involving ATP). Values are usually tabulated at 25 °C or 37 °C. Reported numbers vary between sources.

#### Standard reduction potential and free energy for redox reactions

$$\Delta G^{\circ\prime} = -nF\,\Delta E^{\circ\prime}$$

where $n$ is the number of electrons transferred, $F = 96.485$ kJ V⁻¹mol⁻¹ (Faraday constant), and $\Delta E^{\circ\prime} = E^{\circ\prime}_{acceptor} - E^{\circ\prime}_{donor}$. A positive $\Delta E^{\circ\prime}$ corresponds to a negative $\Delta G^{\circ\prime}$ (spontaneous electron flow from donor to acceptor).

**Example**

Transfer of two electrons from NADH ($E^{\circ\prime} \approx -0.32$ V) to oxygen ($E^{\circ\prime} \approx +0.82$ V):

$$\Delta E^{\circ\prime} = 0.82 - (-0.32) = 1.14\ \text{V}$$



$$\Delta G^{\circ\prime} = -(2)(96.485)(1.14) \approx -220\ \text{kJ/mol}$$

This large release powers the electron transport chain and proton-motive force.

---

### Energy Coupling in Metabolism

#### ATP as an energy currency

ATP hydrolysis is strongly exergonic:

$$ATP + H_2O \rightleftharpoons ADP + P_i \qquad \Delta G^{\circ\prime} \approx -30.5\ \text{kJ/mol}$$

Under actual cellular conditions, with ATP maintained far above its equilibrium ratio to ADP and $P_i$, the effective $\Delta G$ is considerably more negative, commonly cited in the range of about −50 to −60 kJ/mol (approximate and cell-type dependent).

The large negative free energy arises from factors including relief of electrostatic repulsion among the phosphate groups, greater resonance stabilization of the products, and favorable solvation of the products.

#### Coupled reactions

Because free-energy changes and equilibrium constants for sequential reactions combine, an endergonic reaction can be driven by pairing it with a sufficiently exergonic one through a **common intermediate**.

$$\text{Glucose} + P_i \rightarrow \text{G6P} + H_2O \qquad \Delta G^{\circ\prime} = +13.8\ \text{kJ/mol}$$



$$ATP + H_2O \rightarrow ADP + P_i \qquad \Delta G^{\circ\prime} = -30.5\ \text{kJ/mol}$$



$$\text{Glucose} + ATP \rightarrow \text{G6P} + ADP \qquad \Delta G^{\circ\prime} = -16.7\ \text{kJ/mol}$$

The net reaction (catalyzed by hexokinase) is exergonic and effectively irreversible, whereas direct phosphorylation by inorganic phosphate would not proceed.

```mermaid
flowchart LR
    A["Glucose + Pi"] -- "Endergonic: +13.8 kJ/mol" --> B["Glucose-6-phosphate"]
    C["ATP + H2O"] -- "Exergonic: -30.5 kJ/mol" --> D["ADP + Pi"]
    A -. "Coupled by hexokinase" .- C
    E["Net: Glucose + ATP"] -- "Exergonic: -16.7 kJ/mol" --> F["G6P + ADP"]
```

#### Additivity of free energy

$$\Delta G^{\circ\prime}_{net} = \sum \Delta G^{\circ\prime}_i \qquad K_{net} = \prod K_i$$

This explains why a series of reactions can go to completion if the overall $\Delta G$ is negative, even when individual steps have positive $\Delta G^{\circ\prime}$.

---

### Equilibrium vs. Steady State in Living Systems

A closed system moves toward equilibrium, where $\Delta G = 0$ and no net work can be done. Cells instead are **open systems** that:

- Continuously import nutrients and export wastes.
- Maintain ATP/ADP, NADH/NAD⁺, and ion ratios far from equilibrium.
- Keep most metabolic reactions at a **steady state**, where concentrations are roughly constant because the rate of supply equals the rate of consumption.

**Mass-action ratio** and **disequilibrium ratio** are useful diagnostics. If $Q/K_{eq}$ for a reaction is close to 1, the reaction is **near-equilibrium** (typically freely reversible, with the enzyme in excess). If $Q/K_{eq}$ is far below 1, the reaction is **displaced from equilibrium**, which usually marks a **regulatory, rate-limiting step** such as phosphofructokinase-1 in glycolysis.

| Property | Equilibrium | Steady state |
| --- | --- | --- |
| System type | Closed or isolated | Open |
| Net flux | Zero | Nonzero, constant |
| $\Delta G$ | 0 | Negative (for each forward-driven step) |
| Energy input required | No | Yes |
| Capacity for work | None | Yes |

---

### Enzyme Kinetics and Equilibrium

Enzymes accelerate both forward and reverse reactions and therefore preserve $K_{eq}$. The kinetic constants of an enzyme-catalyzed reversible reaction are linked by the **Haldane relationship**:

$$K_{eq} = \frac{V_{max,f}\,K_{m,r}}{V_{max,r}\,K_{m,f}}$$

This relationship constrains how an enzyme's kinetic parameters can be tuned in each direction.

#### Michaelis–Menten kinetics

For a single-substrate reaction $E + S \rightleftharpoons ES \rightarrow E + P$, under steady-state assumptions:

$$v = \frac{V_{max}[S]}{K_m + [S]}$$

- $V_{max} = k_{cat}[E]_T$ is the maximum rate at saturating substrate.
- $K_m$ is the substrate concentration at which $v = V_{max}/2$.
- $k_{cat}/K_m$ is the **specificity constant**, a measure of catalytic efficiency (diffusion-limited upper bound roughly $10^8$–$10^9\ \text{M}^{-1}\text{s}^{-1}$).

**Example**

If $V_{max} = 100\ \mu\text{M/s}$ and $K_m = 2\ \text{mM}$, then at $[S] = 2$ mM:

$$v = \frac{100 \times 2}{2 + 2} = 50\ \mu\text{M/s}$$

#### Regulation that moves the reaction rate

Cells regulate flux, not equilibrium constants, by controlling enzyme amount (gene expression and degradation), enzyme activity (allosteric regulation, covalent modification), and substrate availability.

```python
import math

R = 8.314e-3  # kJ/(mol*K)

def delta_g_prime(dg0, q, temp_k=310.0):
    """Actual free energy change from standard free energy and reaction quotient."""
    return dg0 + R * temp_k * math.log(q)

def keq_from_dg0(dg0, temp_k=298.15):
    """Equilibrium constant from standard free energy (kJ/mol)."""
    return math.exp(-dg0 / (R * temp_k))

def equilibrium_conc(keq, a0, b0=0.0):
    """Equilibrium concentrations for A <=> B given Keq and initial concentrations."""
    total = a0 + b0
    b_eq = keq * total / (1 + keq)
    return total - b_eq, b_eq

# G6P <=> F6P
dg0 = 1.8
print(f"Keq at 25 C from dG0' = {dg0}: {keq_from_dg0(dg0):.2f}")
print(f"dG at Q=0.30 (37 C):  {delta_g_prime(dg0, 0.30):.2f} kJ/mol")
print(f"dG at Q=1.00 (37 C):  {delta_g_prime(dg0, 1.00):.2f} kJ/mol")

a_eq, b_eq = equilibrium_conc(4.0, 1.0)
print(f"A <=> B (Keq=4): [A]={a_eq:.2f} M, [B]={b_eq:.2f} M")
```

**Output**

```text
Keq at 25 C from dG0' = 1.8: 0.48
dG at Q=0.30 (37 C):  -1.30 kJ/mol
dG at Q=1.00 (37 C):  1.80 kJ/mol
A <=> B (Keq=4): [A]=0.20 M, [B]=0.80 M
```

---

### Important Equilibria in Biological Chemistry

| Equilibrium | Expression | Biological significance |
| --- | --- | --- |
| Water ionization | $K_w = [H^+][OH^-]$ | Defines pH scale |
| Weak acid dissociation | $K_a = \dfrac{[H^+][A^-]}{[HA]}$ | Buffers, amino acid ionization |
| Ligand binding | $K_d = \dfrac{[P][L]}{[PL]}$ | Receptor–ligand and antibody–antigen interactions |
| Oxygen binding | $Hb + O_2 \rightleftharpoons HbO_2$ | Oxygen transport |
| Carbon dioxide hydration | $CO_2 + H_2O \rightleftharpoons H^+ + HCO_3^-$ | Blood pH regulation |
| Solubility (dissolution) | $K_{sp}$ | Mineralization of bone and shell |
| Protein folding | $N \rightleftharpoons U$ | Native vs. unfolded state stability |
| Nucleic acid hybridization | Duplex $\rightleftharpoons$ two single strands | DNA melting, PCR |

#### Dissociation constant

For $P + L \rightleftharpoons PL$:

$$K_d = \frac{[P][L]}{[PL]}$$

A smaller $K_d$ means tighter binding. The fraction of protein bound is:

$$\theta = \frac{[L]}{K_d + [L]}$$

At $[L] = K_d$, half of the protein sites are occupied.

#### Membrane transport equilibria

For an uncharged solute, passive diffusion proceeds until concentrations are equal across a membrane. For an ion, equilibrium is determined by both the concentration gradient and the electrical potential, described by the **Nernst equation**:

$$E_{ion} = \frac{RT}{zF}\ln\frac{[ion]_{out}}{[ion]_{in}}$$

**Example**

For K⁺ with $[K^+]_{out} = 5$ mM and $[K^+]_{in} = 140$ mM at 37 °C, $z = +1$:

$$E_K = \frac{(8.314)(310)}{(1)(96485)}\ln\frac{5}{140} \approx 0.0267 \times (-3.33) \approx -0.089\ \text{V}$$

This is about −89 mV, close to the resting membrane potential of many cells (typical values vary by cell type).

---

### Common Misconceptions and Pitfalls

- **"Equilibrium means equal concentrations."** It means equal forward and reverse rates; the concentrations are set by $K_{eq}$.
- **"A catalyst shifts the equilibrium."** It only speeds the approach; $K_{eq}$ is unchanged.
- **"A negative $\Delta G^\circ$ means the reaction is fast."** $\Delta G$ gives direction, not rate.
- **"$\Delta G^\circ$ determines direction in the cell."** Direction depends on the actual $\Delta G$, which includes $RT\ln Q$.
- **"High-energy bonds store energy that is released when broken."** Bond breaking requires energy; the free energy released in ATP hydrolysis arises from the overall stability of the products and the cellular concentrations.
- **"Cells are at equilibrium."** Cells are in a dynamic steady state; equilibrium corresponds to death.
- **"Reaction order equals the stoichiometric coefficient."** Orders are determined experimentally and match coefficients only for elementary steps.

---

### Practice Problems

**Example**

1. A reaction has $\Delta G^\circ = -17.1$ kJ/mol at 25 °C. Estimate $K_{eq}$.


   $$K_{eq} = e^{-\Delta G^\circ/RT} = e^{17.1/2.479} \approx e^{6.9} \approx 1.0 \times 10^3$$
2. If $Q = 100$ and $K_{eq} = 10$, in which direction does the reaction proceed?
   $Q > K_{eq}$, so the reaction proceeds in the reverse direction (toward reactants).
3. A catalyst lowers the activation energy of a forward reaction from 80 to 50 kJ/mol. How does it affect the reverse reaction and $K_{eq}$?
   The reverse activation energy is lowered by the same 30 kJ/mol, so both rates increase. $K_{eq}$ is unchanged.
4. For $A \rightleftharpoons B$ with $K_{eq} = 9$, what fraction of a total of 1.0 M is B at equilibrium?
   $[B] = 9/(1+9) = 0.90$ M, so 90%.
5. A reaction with $\Delta G^{\circ\prime} = +20$ kJ/mol is coupled to ATP hydrolysis ($\Delta G^{\circ\prime} = -30.5$ kJ/mol). Is the coupled reaction favorable under standard conditions?
   $\Delta G^{\circ\prime}_{net} = +20 - 30.5 = -10.5$ kJ/mol, so it is favorable.

---

**Conclusion**

Chemical reactions in living organisms obey the same principles as reactions in a test tube: mass and charge are conserved, rates follow kinetic laws, and the composition at equilibrium is set by the equilibrium constant, which is directly related to the standard free energy change. What distinguishes life is that cells do not settle at equilibrium. Instead, they maintain reactions in a controlled steady state by supplying energy, coupling unfavorable reactions to favorable ones such as ATP hydrolysis, and using enzymes to make thermodynamically allowed reactions occur at useful speeds. Distinguishing between rate and direction, between $\Delta G^\circ$ and actual $\Delta G$, and between equilibrium and steady state is essential for interpreting metabolic pathways.

**Related Topics**

- Enzyme structure, mechanism, and inhibition
- Michaelis–Menten kinetics and Lineweaver–Burk analysis
- Allosteric regulation and cooperativity
- ATP, NAD⁺, and other energy carriers
- Glycolysis and flux control
- Cellular respiration and the electron transport chain
- Chemiosmosis and proton-motive force
- Thermodynamics of protein folding
- Ligand binding and Scatchard analysis
- Membrane potential and the Goldman equation
- Metabolic control analysis
- Photosynthesis and light-driven redox reactions
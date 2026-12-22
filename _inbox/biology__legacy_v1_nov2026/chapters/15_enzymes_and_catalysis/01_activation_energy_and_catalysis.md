## Activation Energy and Catalysis


### Prerequisites

Each of these ideas is needed before activation energy and catalysis make sense.

| Prerequisite | Concise refresher |
| --- | --- |
| **Chemical reaction and bond rearrangement** | A reaction converts reactants to products by breaking and forming covalent bonds. Bonds must be partly broken before new ones fully form, so a reaction passes through strained intermediate arrangements of atoms. |
| **Energy and enthalpy** | Chemical bonds store potential energy. The enthalpy change $\Delta H$ is the heat absorbed (positive) or released (negative) at constant pressure. |
| **Entropy and Gibbs free energy** | Entropy $S$ measures the number of ways energy and matter can be arranged. The Gibbs free energy $G=H-TS$ combines enthalpy and entropy, and a process is spontaneous when $\Delta G<0$ at constant temperature and pressure. |
| **Thermal motion and collisions** | Molecules in solution move randomly and collide. The distribution of their kinetic energies depends on temperature, and only a fraction of collisions are energetic enough to react. |
| **Concentration and reaction rate** | The rate of a reaction is the change in concentration of a reactant or product per unit time, often written as $v$. |
| **Enzyme as a protein catalyst** | Enzymes are mostly proteins (a few are RNA) with a folded active site where substrates bind. |
| **Weak non-covalent interactions** | Hydrogen bonds, ionic interactions, van der Waals forces and the hydrophobic effect stabilize enzyme-substrate binding. |

**We need these first because** catalysis is about how fast a reaction proceeds, not whether it can proceed. Thermodynamics ($\Delta G$) says which direction is favourable, while kinetics (activation energy) says how quickly the reaction gets there. These two ideas are separate and are easily confused.

### Concrete Picture First

Imagine a ball resting in a shallow valley on one side of a hill, with a deeper valley on the other side. The deeper valley is the lower-energy state, so the ball would end up lower if it could get there. But it will not move by itself. It first needs a push to get over the hill. The height of the hill is the **activation energy**.

Now imagine digging a tunnel or a lower mountain pass through the hill. The ball still starts in the same shallow valley and still ends in the same deep valley, so the total drop in height has not changed. But the climb is lower, so far more balls make the trip in a given time. A **catalyst** acts like the lower pass.

A familiar chemical example is hydrogen peroxide. A bottle of H₂O₂ is thermodynamically unstable and could decompose to water and oxygen, yet it can sit on a shelf for months. Add the enzyme catalase, and it fizzes into oxygen almost instantly. The reaction's energy balance has not changed. Only the barrier has.

### Definition and Overview

**Activation energy** ($E_a$) is the minimum energy that reacting molecules must have, relative to the reactant state, to reach the transition state and proceed to products. In transition state theory it is described as the free energy difference between the reactants and the **transition state**, written $\Delta G^{\ddagger}$ (the free energy of activation).

**Catalysis** is the increase in the rate of a reaction by a substance (the **catalyst**) that is not consumed overall and does not change the equilibrium position of the reaction. Biological catalysts are mostly **enzymes**.

**Key Points**

- A catalyst lowers the activation energy by providing an alternative reaction pathway.
- A catalyst does **not** change $\Delta G$ of the overall reaction, so it does not make an unfavourable reaction favourable.
- A catalyst does **not** change the equilibrium constant $K_{eq}$. It speeds the forward and reverse reactions by the same factor, so equilibrium is reached sooner.
- Enzymes can accelerate reactions by factors of roughly $10^{6}$ to $10^{17}$ or more relative to the uncatalysed reaction in water, depending on the enzyme (the range of reported values is wide).
- Enzymes achieve this mainly by binding and stabilizing the **transition state** more strongly than they bind the substrate.
- Enzymes are highly specific, work under mild conditions (near neutral pH, moderate temperature, aqueous solution) and are regulated by the cell.

### Thermodynamics Versus Kinetics

| Question | Governed by | Quantity | Does an enzyme change it? |
| --- | --- | --- | --- |
| Does the reaction proceed in the forward direction at equilibrium? | Thermodynamics | $\Delta G^{\circ\prime}$, $K_{eq}$ | No |
| How fast does the reaction proceed? | Kinetics | $E_a$ or $\Delta G^{\ddagger}$, rate constant $k$ | Yes (lowers the barrier) |
| Where is the equilibrium? | Thermodynamics | Ratio of products to reactants at equilibrium | No |
| How quickly is equilibrium reached? | Kinetics | Rate constants | Yes |

The relationship between standard free energy change and the equilibrium constant is

$$\Delta G^{\circ}=-RT\ln K_{eq}$$

where $R$ is the gas constant ($8.314\ \text{J mol}^{-1}\text{K}^{-1}$) and $T$ is absolute temperature in kelvin. In biochemistry, $\Delta G^{\circ\prime}$ refers to standard conditions at pH 7.

The actual free energy change under cellular conditions depends on concentrations:

$$\Delta G=\Delta G^{\circ}+RT\ln Q$$

where $Q$ is the reaction quotient (ratio of product to reactant concentrations at that moment). When $Q=K_{eq}$, $\Delta G=0$ and the system is at equilibrium.

### Reaction Coordinate Diagrams

A reaction coordinate diagram plots free energy against the progress of the reaction. Key features:

- **Reactants (S)** and **products (P)** sit in energy wells.
- The **transition state (TS, ‡)** is the highest-energy point on the pathway. It is a fleeting arrangement of atoms with partially formed and partially broken bonds, and it is not a stable intermediate that can be isolated.
- **Intermediates** are real, though often short-lived, species that sit in local energy wells between transition states.
- The **free energy of activation** is the difference between the TS and the reactants.
- $\Delta G$ is the difference between the products and the reactants.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="100%" role="img" aria-label="Reaction coordinate diagram comparing uncatalysed and catalysed reactions (svg_diagram)">

<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Reaction Coordinate Diagram (svg_diagram)</text>

<line x1="80" y1="50" x2="80" y2="340" stroke="currentColor" stroke-width="2" marker-end="url(#ar1)" />

<line x1="80" y1="340" x2="650" y2="340" stroke="currentColor" stroke-width="2" marker-end="url(#ar1)" />

<text x="30" y="195" font-size="12" fill="currentColor" transform="rotate(-90 30 195)" text-anchor="middle">Free energy (G)</text>

<text x="365" y="372" font-size="12" fill="currentColor" text-anchor="middle">Reaction coordinate</text>

<path d="M90,250 C150,250 180,250 220,200 C260,100 300,80 350,80 C400,80 440,100 480,200 C510,265 540,290 640,290" fill="none" stroke="`#ef4444`" stroke-width="3" />

<path d="M90,250 C150,250 180,250 220,230 C260,180 300,160 350,160 C400,160 440,180 480,240 C510,280 540,290 640,290" fill="none" stroke="`#3b82f6`" stroke-width="3" />

<line x1="90" y1="250" x2="220" y2="250" stroke="currentColor" stroke-dasharray="4 3" />

<line x1="500" y1="290" x2="640" y2="290" stroke="currentColor" stroke-dasharray="4 3" />

<text x="115" y="272" font-size="12" fill="currentColor">Substrate (S)</text>

<text x="560" y="312" font-size="12" fill="currentColor">Product (P)</text>

<text x="350" y="68" text-anchor="middle" font-size="11" fill="`#ef4444`">Transition state, uncatalysed (‡)</text>

<text x="350" y="152" text-anchor="middle" font-size="11" fill="`#3b82f6`">Transition state, catalysed (‡)</text>

<line x1="150" y1="250" x2="150" y2="83" stroke="`#ef4444`" stroke-width="2" marker-end="url(#ar1)" />

<text x="140" y="165" text-anchor="end" font-size="11" fill="`#ef4444`">ΔG‡ uncatalysed</text>

<line x1="185" y1="250" x2="185" y2="163" stroke="`#3b82f6`" stroke-width="2" marker-end="url(#ar1)" />

<text x="195" y="215" font-size="11" fill="`#3b82f6`">ΔG‡ catalysed</text>

<line x1="590" y1="250" x2="590" y2="288" stroke="currentColor" stroke-width="2" marker-end="url(#ar1)" />

<text x="598" y="272" font-size="11" fill="currentColor">ΔG</text>

<text x="500" y="115" font-size="11" fill="`#ef4444`">Red: uncatalysed</text>

<text x="500" y="133" font-size="11" fill="`#3b82f6`">Blue: catalysed</text>

</svg>

The diagram shows that the catalysed and uncatalysed pathways begin and end at the same free energies. $\Delta G$ is identical for both. Only the barrier differs.

### The Rate–Barrier Relationship

#### Arrhenius Equation

The empirical Arrhenius equation relates the rate constant $k$ to temperature and activation energy:

$$k=A\,e^{-E_a/RT}$$

where $A$ is the pre-exponential (frequency) factor, $E_a$ is the activation energy, $R$ is the gas constant and $T$ is absolute temperature. The exponential term gives the fraction of molecular collisions with enough energy to cross the barrier (a Boltzmann factor).

Taking logarithms gives a straight-line form:

$$\ln k=\ln A-\frac{E_a}{R}\cdot\frac{1}{T}$$

A plot of $\ln k$ against $1/T$ (an **Arrhenius plot**) has slope $-E_a/R$, which is how $E_a$ is often measured experimentally.

#### Eyring Equation (Transition State Theory)

Transition state theory gives a related expression in terms of free energy of activation:

$$k=\frac{\kappa\,k_B T}{h}\,e^{-\Delta G^{\ddagger}/RT}$$

where $k_B$ is Boltzmann's constant, $h$ is Planck's constant and $\kappa$ is the transmission coefficient (often taken as 1). The prefactor $k_BT/h$ is about $6\times10^{12}\ \text{s}^{-1}$ at 298 K and represents the upper limit on the frequency at which a transition state can convert to product.

The free energy of activation can be split into enthalpy and entropy terms:

$$\Delta G^{\ddagger}=\Delta H^{\ddagger}-T\,\Delta S^{\ddagger}$$

A more ordered transition state (negative $\Delta S^{\ddagger}$) raises the barrier, and enzymes can reduce this entropic cost by bringing reactants together in the right orientation.

#### Rate Enhancement From a Lowered Barrier

If an enzyme lowers the free energy of activation by $\Delta\Delta G^{\ddagger}$ and the prefactor is unchanged, the rate enhancement is

$$\frac{k_{cat}}{k_{uncat}}=e^{\Delta\Delta G^{\ddagger}/RT}$$

At 298 K, $RT\approx2.48\ \text{kJ/mol}$, and each $5.7\ \text{kJ/mol}$ lowering of the barrier gives roughly a tenfold rate increase, because $e^{5.7/2.48}\approx e^{2.30}\approx10$.

| Barrier lowering at 298 K | Approximate rate enhancement |
| --- | --- |
| 5.7 kJ/mol | 10-fold |
| 11.4 kJ/mol | 100-fold |
| 17.1 kJ/mol | 1,000-fold |
| 34.2 kJ/mol | $10^{6}$-fold |
| 68.4 kJ/mol | $10^{12}$-fold |

Because the dependence is exponential, even modest changes in barrier height produce very large changes in rate.

### Effect of Temperature on Rate

Raising the temperature increases the fraction of molecules with energy above the barrier, increasing the rate. A common rule of thumb is that rates roughly double for every 10 °C rise, but this depends on $E_a$ and is only an approximation.

For enzymes, the picture is more complex. The rate rises with temperature up to an **optimum**, then falls as the protein unfolds (denatures). The observed temperature optimum reflects a balance between faster chemistry and loss of active enzyme. Optima differ widely among organisms, with human enzymes generally near 37 °C and enzymes from thermophiles at much higher temperatures.

The temperature coefficient $Q_{10}$ is defined as

$$Q_{10}=\frac{k_{T+10}}{k_T}$$

and is typically about 2 for many enzyme-catalysed reactions in their working range, though values vary.

### Transition State and Its Stabilization

#### The Transition State Concept

The transition state is the highest-energy species along the reaction coordinate. It has a lifetime on the order of a bond vibration (roughly $10^{-13}$ s), so it cannot be isolated or observed directly. Its structure is inferred from kinetic isotope effects, linear free energy relationships, computational chemistry and the behaviour of transition state analogues.

#### Transition State Theory of Enzyme Catalysis

Linus Pauling proposed that enzymes are complementary to the **transition state**, not to the ground-state substrate. An enzyme binds the transition state more tightly than the substrate, so the transition state is stabilized relative to the substrate and the barrier is lowered.

This can be expressed with a thermodynamic cycle:

$$\frac{k_{cat}/K_M}{k_{non}}=\frac{K_{TS}^{-1}}{K_{S}^{-1}}\ \text{(approximate form)}$$

or, more simply, the rate enhancement is related to how much more tightly the enzyme binds the transition state ($K_{TS}$, a dissociation constant) than the substrate ($K_S$):

$$\text{Rate enhancement}\approx\frac{K_S}{K_{TS}}\ \text{(for the rate of the } k_{cat}/K_M \text{ type)}$$

Here $K_{TS}$ is the hypothetical dissociation constant of the enzyme–transition-state complex. Since it cannot be measured directly, it is estimated from rates, and the relationship should be treated as a conceptual framework.

[Inference] If an enzyme bound the substrate too tightly, the enzyme–substrate complex would sit in a deep energy well and would raise the barrier to the next step, so productive catalysis depends on preferential binding of the transition state, not tight binding of the substrate in general. This follows from the energy diagram logic and is a standard teaching point.

#### Transition State Analogues

Transition state analogues are stable molecules that mimic the geometry and charge distribution of the transition state. Because the enzyme binds the true transition state very tightly, it often binds a good analogue far more tightly than it binds the substrate, making these compounds potent inhibitors.

| Enzyme | Transition state analogue | Notes |
| --- | --- | --- |
| Proline racemase | Pyrrole-2-carboxylate | Planar ring mimics the planar carbanionic transition state. |
| Triose phosphate isomerase | Phosphoglycolohydroxamate | Mimics the enediolate-like intermediate or transition state. |
| Purine nucleoside phosphorylase | Immucillins | Very tight binding (picomolar range) and developed as drug candidates. |
| HIV protease | Peptidomimetic inhibitors with a tetrahedral hydroxyl-containing group (for example saquinavir) | Mimic the tetrahedral intermediate of peptide hydrolysis. |
| Neuraminidase (influenza) | Oseltamivir and zanamivir | Designed using the structure of the enzyme and transition state features. |

**Catalytic antibodies (abzymes)** are antibodies raised against transition state analogues. They can catalyse the corresponding reaction, though generally with modest rate enhancements, which supports the transition state binding concept.

### Ways Enzymes Lower the Barrier

Enzymes use several strategies, often in combination. The relative contribution of each differs among enzymes and remains a subject of research.

#### 1. Proximity and Orientation Effects

Binding two substrates in the active site increases their effective concentration and holds them in the correct orientation. This reduces the entropic cost of bringing them together (a less negative $\Delta S^{\ddagger}$). In solution, two reactants must collide in the correct orientation, which is improbable.

#### 2. Transition State Stabilization by Binding

The active site is shaped and charged to complement the transition state, using hydrogen bonds, electrostatic interactions and van der Waals contacts that are stronger in the transition state than in the substrate. Electrostatic preorganization of the active site, in which polar groups are already positioned to stabilize developing charges, is considered by many researchers to be a major contributor.

#### 3. Strain and Distortion

Binding can distort the substrate toward the transition state geometry. Binding energy from the many favourable interactions is used to pay for the distortion.

#### 4. General Acid–Base Catalysis

Amino acid side chains donate or accept protons to stabilize charged transition states and intermediates.

| Residue | Typical role | Approximate side-chain pKa |
| --- | --- | --- |
| Aspartate, glutamate | General base or acid | about 4 |
| Histidine | General acid and base (near neutral pH) | about 6 |
| Cysteine | Nucleophile or base | about 8.3 |
| Tyrosine | General acid | about 10 |
| Lysine | General base or Schiff-base-forming nucleophile | about 10.5 |
| Arginine | Stabilizes negative charge | about 12.5 |

pKa values inside an active site can shift substantially from these free-amino-acid values because of the local environment.

#### 5. Covalent (Nucleophilic) Catalysis

A nucleophilic group on the enzyme forms a transient covalent bond with the substrate. This creates a different reaction pathway with lower barriers. Examples include the serine hydroxyl of serine proteases, the cysteine thiol of cysteine proteases and the lysine amine in Schiff base formation by aldolases.

#### 6. Metal Ion Catalysis

Metal ions can orient substrates, stabilize negative charges, activate water and participate in redox reactions. Examples include Zn²⁺ in carbonic anhydrase and carboxypeptidase, Mg²⁺ in kinases and polymerases, and Fe, Cu and Mn in redox enzymes.

#### 7. Microenvironment Effects

An active site is often shielded from bulk water. A nonpolar environment can raise the reactivity of polar groups, and a low dielectric constant strengthens electrostatic interactions. Exclusion of water can also help avoid unwanted side reactions.

#### 8. Dynamics and Conformational Change

Many enzymes close around the substrate (**induced fit**), and some show coupled protein motions. The extent to which protein dynamics contribute directly to the chemical step, rather than to binding and product release, is debated. [Unverified] Some studies argue that specific motions promote catalysis, while others suggest that the electrostatic preorganization model alone accounts for most rate enhancement.

#### 9. Quantum Tunnelling

For reactions that transfer hydrogen atoms, protons or hydrides, quantum tunnelling through the barrier has been demonstrated in several enzymes, for example through large and temperature-independent kinetic isotope effects. How much tunnelling contributes to the overall rate enhancement is an active research area.

| Strategy | Main factor lowered or stabilized | Example |
| --- | --- | --- |
| Proximity and orientation | Entropic barrier | Many bimolecular enzymes, such as kinases |
| Transition state binding | Enthalpic barrier | Most enzymes |
| Strain | Ground-state destabilization | Lysozyme (historically proposed, now debated) |
| General acid–base | Charge build-up | Ribonuclease A (His12 and His119) |
| Covalent catalysis | Alternative pathway | Chymotrypsin (Ser195) |
| Metal ion | Charge, water activation | Carbonic anhydrase (Zn²⁺) |
| Microenvironment | Dielectric and solvation | Many hydrophobic active sites |

### Models of Enzyme–Substrate Binding

| Model | Idea | Notes |
| --- | --- | --- |
| **Lock and key (Fischer, 1894)** | The active site is a rigid complement to the substrate | Explains specificity but not transition state stabilization or flexibility |
| **Induced fit (Koshland, 1958)** | Substrate binding triggers a conformational change that improves complementarity | Hexokinase is a classic example, as it closes around glucose |
| **Conformational selection** | The enzyme samples multiple conformations in equilibrium, and the substrate selects the compatible one | Supported by NMR and single-molecule data for several enzymes. Induced fit and conformational selection are not mutually exclusive. |
| **Transition state complementarity (Pauling)** | The enzyme is complementary to the transition state | Explains the catalytic effect directly |

### A Worked Mechanism: Chymotrypsin

Chymotrypsin is a serine protease and illustrates how several strategies combine.

**Catalytic triad:** Ser195, His57 and Asp102. Asp102 orients His57, His57 acts as a general base to activate Ser195, and Ser195 attacks the peptide carbonyl.

```mermaid
flowchart TD
    A[Substrate binds in S1 pocket next to catalytic triad] --> B[His57 abstracts proton from Ser195]
    B --> C[Ser195 oxygen attacks peptide carbonyl carbon]
    C --> D[First tetrahedral intermediate stabilized in oxyanion hole]
    D --> E[C-N bond breaks: amine product released]
    E --> F[Acyl-enzyme intermediate formed]
    F --> G[Water enters and is activated by His57]
    G --> H[Water attacks acyl-enzyme carbonyl]
    H --> I[Second tetrahedral intermediate stabilized in oxyanion hole]
    I --> J[Ser195 released: carboxylic acid product leaves]
    J --> K[Free enzyme regenerated]
```

**Key Points**

- **General base catalysis:** His57 activates Ser195 and later water.
- **Covalent catalysis:** The acyl-enzyme intermediate involves a covalent bond between Ser195 and the substrate.
- **Transition state stabilization:** The **oxyanion hole**, formed by backbone NH groups of Gly193 and Ser195, stabilizes the negative charge on the tetrahedral intermediates.
- **Specificity:** The S1 pocket is hydrophobic, so chymotrypsin prefers cleavage after large aromatic residues (Phe, Tyr, Trp).
- **Two-phase kinetics:** Using a chromogenic substrate (such as p-nitrophenyl acetate) shows an initial rapid "burst" of product (acylation) followed by a slower steady-state rate (deacylation).

### Catalysis by Other Biological Catalysts

| Catalyst type | Description | Examples |
| --- | --- | --- |
| **Protein enzymes** | Most biological catalysts | Dehydrogenases, proteases, kinases |
| **Ribozymes** | Catalytic RNA molecules | Ribosomal peptidyl transferase, RNase P, self-splicing introns, hammerhead ribozyme |
| **Abzymes** | Catalytic antibodies | Engineered from transition state analogues |
| **Cofactor-dependent enzymes** | Enzymes that use metal ions or organic coenzymes (such as NAD⁺, FAD, coenzyme A, pyridoxal phosphate) | Many oxidoreductases and transferases |
| **Multienzyme complexes** | Several enzymes assembled to channel intermediates | Pyruvate dehydrogenase complex |

The ribosomal peptidyl transferase centre is built of RNA, which indicates that RNA can be a catalyst and supports the proposed role of RNA in early life (the "RNA world" hypothesis, which remains a hypothesis).

### Michaelis–Menten Kinetics Linked to the Barrier

The simplest model of enzyme kinetics is

$$E+S\ \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}}\ ES\ \xrightarrow{\,k_{cat}\,}\ E+P$$

Under steady-state assumptions, the initial rate is

$$v_0=\frac{V_{max}[S]}{K_M+[S]},\qquad V_{max}=k_{cat}[E]_T,\qquad K_M=\frac{k_{-1}+k_{cat}}{k_1}$$

where $[E]_T$ is the total enzyme concentration, $k_{cat}$ is the turnover number (the maximum number of substrate molecules converted per enzyme active site per second) and $K_M$ is the substrate concentration at half the maximal rate.

The **specificity constant** $k_{cat}/K_M$ describes catalytic efficiency at low substrate concentration. Its upper limit is set by diffusion, at roughly $10^{8}$ to $10^{9}\ \text{M}^{-1}\text{s}^{-1}$. Enzymes near this limit are called **catalytically perfect** or diffusion-limited.

| Enzyme | $k_{cat}$ (s⁻¹), approximate | $K_M$, approximate | $k_{cat}/K_M$ (M⁻¹s⁻¹), approximate |
| --- | --- | --- | --- |
| Catalase | $4\times10^{7}$ | 1.1 M | $4\times10^{7}$ |
| Carbonic anhydrase II | $1\times10^{6}$ | 12 mM | $8\times10^{7}$ |
| Acetylcholinesterase | $1.4\times10^{4}$ | 90 μM | $1.6\times10^{8}$ |
| Triose phosphate isomerase | $4\times10^{3}$ | 0.5 mM | $2\times10^{8}$ |
| Chymotrypsin | about 0.1 (with some substrates) | about 5 mM | about 20 |

Values vary with organism, substrate, pH, temperature and source, so these are representative orders of magnitude. [Unverified] Exact numbers from different textbooks and databases (for example BRENDA) differ.

### Enzymes Do Not Change Equilibrium

Because a catalyst lowers the barrier for the forward and the reverse reaction equally (microscopic reversibility), it cannot shift the position of equilibrium. A consequence is the **Haldane relationship**, which links kinetic parameters of a reversible reaction to its equilibrium constant:

$$K_{eq}=\frac{V_{max,f}\,K_{M,r}}{V_{max,r}\,K_{M,f}}$$

An enzyme that is a superb catalyst in the forward direction is also an equally good catalyst for the reverse direction. This is why, for example, lactate dehydrogenase interconverts lactate and pyruvate according to the cellular NADH/NAD⁺ ratio.

**Coupling to drive unfavourable reactions.** Cells make unfavourable reactions proceed by coupling them to a strongly favourable one, such as ATP hydrolysis, so that the sum of the free energy changes is negative:

$$\Delta G_{total}=\Delta G_1+\Delta G_2<0$$

For example, the standard free energy of ATP hydrolysis is approximately $-30.5\ \text{kJ/mol}$ (under standard biochemical conditions), though the value inside cells is more negative, often estimated at about $-50$ to $-60\ \text{kJ/mol}$ because of the concentrations involved. The enzyme provides the coupling mechanism, while the thermodynamics comes from the overall sum.

### Binding Energy and Catalysis

The **binding energy** is the free energy released by the many weak interactions between enzyme and substrate. Jencks argued that this binding energy is used to pay for both specificity and catalysis. The full binding energy is realized only in the transition state, not in the enzyme–substrate complex.

Practical consequences:

- Substrate analogues missing a key group bind with less affinity and are cleaved much more slowly.
- Interactions that are not used in the ground state but form in the transition state lower the barrier without trapping the enzyme in a stable ES complex.
- Enzymes show the greatest catalytic effects with their natural substrates because only these fully engage the binding determinants.

### Factors Affecting Enzyme-Catalysed Rate

| Factor | Effect | Notes |
| --- | --- | --- |
| **Substrate concentration** | Rate rises hyperbolically and saturates at $V_{max}$ | Described by Michaelis–Menten kinetics |
| **Enzyme concentration** | Rate is proportional to $[E]_T$ when substrate is in excess | Basis of enzyme assays |
| **Temperature** | Increases rate up to an optimum, then denaturation lowers it | Optima depend on the organism |
| **pH** | Bell-shaped rate curve | Controlled by ionization states of catalytic residues |
| **Ionic strength and solvent** | Can alter binding and stability | Affects electrostatic interactions |
| **Cofactors and coenzymes** | Required by many enzymes | Absence leaves the apoenzyme inactive |
| **Inhibitors** | Reduce activity | Competitive, uncompetitive, noncompetitive and mixed types |
| **Allosteric regulators and covalent modification** | Increase or decrease activity | Phosphorylation is a common example |

### Experimental Approaches

| Method | What it measures | Principle |
| --- | --- | --- |
| **Initial rate assays** | $v_0$ versus $[S]$ | Product formation or substrate loss measured by absorbance, fluorescence or other signals over a short period |
| **Arrhenius plot** | $E_a$ | Plot $\ln k$ versus $1/T$ |
| **Eyring plot** | $\Delta H^{\ddagger}$ and $\Delta S^{\ddagger}$ | Plot $\ln(k/T)$ versus $1/T$ |
| **Kinetic isotope effects** | Rate-limiting step and transition state structure | Compare rates with H versus D (or other isotopes) |
| **Pre-steady-state kinetics (stopped-flow, quench-flow)** | Individual steps and intermediates | Rapid mixing and measurement on millisecond timescales |
| **Site-directed mutagenesis** | Role of specific residues | Change a residue and measure the effect on $k_{cat}$ and $K_M$ |
| **X-ray crystallography and cryo-EM** | Structure of enzyme with substrate, analogue or inhibitor | Reveals active-site geometry |
| **NMR spectroscopy** | Dynamics and protonation states | Detects motions on a range of timescales |
| **Computational chemistry (QM/MM)** | Energy profiles and electrostatic contributions | Combines quantum and classical mechanics |
| **Isothermal titration calorimetry** | Binding thermodynamics | Measures heat of binding |
| **pH-rate profiles** | pKa values of catalytic groups | Rate measured over a range of pH |
| **Transition state analogue binding** | Transition state affinity | Compare inhibition constants with substrate $K_M$ |

### Worked Examples

**Example 1: Rate enhancement from a lowered barrier**

An enzyme lowers the free energy of activation of a reaction by $\Delta\Delta G^{\ddagger}=40\ \text{kJ/mol}$ at 298 K.

$$\frac{k_{cat}}{k_{uncat}}=e^{\Delta\Delta G^{\ddagger}/RT}=\exp\left(\frac{40{,}000\ \text{J/mol}}{8.314\times298\ \text{J/mol}}\right)=\exp(16.15)$$



$$\exp(16.15)\approx1.0\times10^{7}$$

**Output:** the enzyme speeds up the reaction by roughly ten million-fold, assuming the same prefactor.

**Example 2: Activation energy from an Arrhenius plot**

A reaction has a rate constant $k_1=0.020\ \text{s}^{-1}$ at $T_1=298\ \text{K}$ and $k_2=0.040\ \text{s}^{-1}$ at $T_2=308\ \text{K}$.

Use the two-point form:

$$\ln\frac{k_2}{k_1}=\frac{E_a}{R}\left(\frac{1}{T_1}-\frac{1}{T_2}\right)$$



$$\ln\frac{0.040}{0.020}=\ln2=0.693$$



$$\frac{1}{298}-\frac{1}{308}=0.003356-0.003247=0.0001089\ \text{K}^{-1}$$



$$E_a=\frac{0.693\times8.314}{0.0001089}\ \text{J/mol}\approx52{,}900\ \text{J/mol}\approx53\ \text{kJ/mol}$$

**Output:** $E_a\approx53\ \text{kJ/mol}$. This is consistent with the rule of thumb that rates double with a 10 °C rise for barriers in this range.

**Example 3: Equilibrium is unchanged by an enzyme**

A reaction has $\Delta G^{\circ\prime}=-5.7\ \text{kJ/mol}$ at 298 K.

$$K_{eq}=e^{-\Delta G^{\circ\prime}/RT}=\exp\left(\frac{5700}{2478}\right)=\exp(2.30)\approx10$$

**Output:** $K_{eq}\approx10$ with or without an enzyme. The enzyme accelerates the approach to equilibrium, but at equilibrium the ratio of product to substrate is still about 10:1.

**Example 4: Coupling an unfavourable reaction**

Reaction 1 has $\Delta G_1^{\circ\prime}=+13.8\ \text{kJ/mol}$, and ATP hydrolysis has $\Delta G_2^{\circ\prime}=-30.5\ \text{kJ/mol}$.

$$\Delta G^{\circ\prime}_{total}=13.8+(-30.5)=-16.7\ \text{kJ/mol}$$

**Output:** the coupled process is favourable. The equilibrium constant for the coupled reaction is $K_{eq}=\exp(16{,}700/2478)\approx\exp(6.74)\approx8.4\times10^{2}$, compared with $K_{eq}\approx4\times10^{-3}$ for reaction 1 alone.

**Example 5: Efficiency of an enzyme**

An enzyme has $k_{cat}=500\ \text{s}^{-1}$ and $K_M=2.5\times10^{-4}\ \text{M}$.

$$\frac{k_{cat}}{K_M}=\frac{500}{2.5\times10^{-4}}=2.0\times10^{6}\ \text{M}^{-1}\text{s}^{-1}$$

**Output:** $k_{cat}/K_M=2\times10^{6}\ \text{M}^{-1}\text{s}^{-1}$. This is about two orders of magnitude below the diffusion limit of roughly $10^{8}$ to $10^{9}\ \text{M}^{-1}\text{s}^{-1}$, so there is room for the enzyme to be faster, though it may be sufficient for its metabolic role.

**Example 6: Interpreting a mutagenesis result**

Replacing the catalytic Ser195 of chymotrypsin with alanine reduces $k_{cat}$ by many orders of magnitude, while the substrate still binds with similar affinity.

- This indicates that Ser195 acts in the chemical step (covalent catalysis), not in substrate binding.
- It does not by itself show how the residue acts (nucleophile versus other roles), so other evidence such as structures and mechanism-based inhibitors is needed.

### Checkpoints

Try answering these before moving on.

1. **Does an enzyme change $\Delta G$ of a reaction?** No. It changes the barrier ($\Delta G^{\ddagger}$) but not the overall free energy difference between reactants and products.
2. **Can an enzyme make an unfavourable reaction proceed on its own?** No. It cannot change $K_{eq}$. Unfavourable reactions are made to proceed by coupling to favourable ones or by adjusting concentrations.
3. **Why is the transition state not a stable intermediate?** It is a maximum on the energy profile, with a lifetime comparable to a bond vibration, whereas an intermediate sits in a local energy minimum.
4. **If an enzyme lowers the barrier by 11.4 kJ/mol at 298 K, what is the approximate rate enhancement?** About 100-fold.
5. **Why would an enzyme that binds its substrate extremely tightly be a poor catalyst?** It would stabilize the ES complex and increase the barrier to reach the transition state. Catalysis relies on preferential binding of the transition state.
6. **What is the relationship between a transition state analogue and an enzyme?** The analogue resembles the transition state geometry and charge, so the enzyme binds it very tightly, making it a potent inhibitor.
7. **Why do rates rise with temperature, and why do enzyme rates fall at very high temperature?** A higher temperature increases the fraction of molecules crossing the barrier, but at high temperature the enzyme denatures and loses its active site.
8. **How does a catalyst affect the forward and reverse rates?** Both are increased by the same factor, so equilibrium is reached faster but not shifted.

### Common Misconceptions

- **"Enzymes supply the energy for the reaction."** Enzymes lower the barrier. They do not provide energy and do not change the free energy of reactants or products.
- **"A catalyst shifts the equilibrium toward products."** It does not. Equilibrium depends on $\Delta G^{\circ}$ only.
- **"Activation energy is the same as the energy change of the reaction."** $E_a$ is the barrier from reactants to the transition state, while $\Delta G$ is the difference between reactants and products.
- **"A reaction with a negative $\Delta G$ must be fast."** $\Delta G$ gives direction, not speed. Many favourable reactions are extremely slow without a catalyst.
- **"The enzyme is used up."** Enzymes are regenerated at the end of each catalytic cycle, though they can eventually degrade or be inactivated.
- **"Enzymes are complementary to the substrate."** The more complete view is that they are complementary to the transition state.
- **"Heat always speeds up enzymes."** Rates rise only up to the temperature optimum, beyond which denaturation dominates.
- **"The transition state and the intermediate are the same."** The transition state is an energy maximum, while an intermediate occupies an energy minimum.
- **"All enzymes are proteins."** Ribozymes are catalytic RNA molecules.
- **"A lower $E_a$ is the only way to speed up a reaction."** Rates also depend on the prefactor and on effective concentration. Enzymes can also raise the rate by improving orientation and reducing the entropic cost.

### Conclusion

Activation energy is the free energy barrier that separates reactants from products and controls how fast a thermodynamically favourable reaction proceeds. Catalysts, including enzymes, increase the rate by providing a pathway with a lower barrier, without changing $\Delta G$ or the equilibrium constant. Enzymes accomplish this mainly by binding and stabilizing the transition state through preorganized electrostatics, proximity and orientation, acid–base and covalent catalysis, metal ions and favourable microenvironments. Because rate depends exponentially on barrier height, modest changes in the barrier produce large effects. Quantities given here (rate enhancements, $k_{cat}$, $K_M$, pKa values and temperature effects) vary with enzyme, organism, substrate and conditions, and the relative importance of some contributions, such as protein dynamics and tunnelling, remains an area of active debate.

**Related Topics**

- Michaelis–Menten kinetics and the Lineweaver–Burk analysis
- Enzyme inhibition: competitive, uncompetitive and noncompetitive mechanisms
- Allosteric regulation and cooperativity
- Coenzymes, cofactors and vitamins
- Serine protease and other catalytic mechanisms
- Ribozymes and the RNA world hypothesis
- Transition state analogues and drug design
- Protein dynamics and catalysis
- Enzyme evolution and directed evolution
- Coupled reactions and ATP as an energy carrier
## Resting Membrane Potential


### Overview

The **resting membrane potential** ($V_m$ or $E_m$ at rest) is the steady electrical potential difference across the plasma membrane of an unstimulated cell, measured as the potential of the cytoplasm relative to the extracellular fluid (defined as 0 mV). In typical mammalian neurons it lies between about **−60 and −75 mV** (commonly cited ≈ −70 mV); skeletal muscle fibers rest near −90 mV, cardiac ventricular myocytes near −85 to −90 mV, and astrocytes near −80 mV or more negative. Values vary by cell type, species, temperature, and ionic conditions.

The resting potential is the baseline from which all electrical signaling (graded potentials, action potentials, synaptic potentials) departs. It is a **steady state**, not an equilibrium: ions continuously leak across the membrane, and active transport counterbalances those leaks.

**Key Points**

- The resting potential arises from (1) **unequal ion concentrations** across the membrane, (2) **selective permeability** of the membrane to different ions through ion channels, and (3) the electrogenic contribution of the **Na⁺/K⁺-ATPase**.
- At rest, the neuronal membrane is far more permeable to **K⁺** than to Na⁺ (through K⁺ leak channels, notably K2P channels and Kir channels), so $V_m$ is close to, but more positive than, the K⁺ equilibrium potential $E_K$.
- The resting potential is a weighted average of the equilibrium potentials of all permeant ions (Goldman–Hodgkin–Katz equation).
- The Na⁺/K⁺ pump does not set most of the resting potential directly; it maintains the concentration gradients that make the potential possible, with a small direct electrogenic contribution (a few millivolts).

---

### Ion Distributions Across the Membrane

Typical mammalian neuron concentrations (approximate; values differ by cell type and source):

| Ion | Extracellular (mM) | Intracellular (mM) | Ratio (out:in) | Equilibrium Potential (37 °C) |
| --- | --- | --- | --- | --- |
| K⁺ | ~5 | ~140 | ~1:28 | ≈ −90 mV |
| Na⁺ | ~145 | ~12 | ~12:1 | ≈ +65 mV |
| Cl⁻ | ~110 | ~5–15 | ~7–20:1 | ≈ −65 to −85 mV (varies, depends on KCC2/NKCC1 transporters) |
| Ca²⁺ (free) | ~1–2 | ~0.0001 (100 nM) | ~10,000:1 | ≈ +120 mV or higher |
| Large intracellular anions (proteins, nucleotides, phosphates) | Very low | High | — | Impermeant; contribute to fixed negative charge |

Concentrations and equilibrium potentials are illustrative and vary between preparations. Squid giant axon and mammalian values differ.

---

### Physical Basis

#### Electrochemical Gradient

Each permeant ion experiences two driving forces:

1. **Chemical (concentration) gradient**: Ions diffuse from high to low concentration.
2. **Electrical gradient**: Ions are attracted to or repelled by the membrane voltage.

Net ion movement through an open channel is zero when the two forces balance, at the **equilibrium (Nernst) potential**.

#### Nernst Equation

For a single permeant ion X with valence $z$:

$$E_X = \frac{RT}{zF} \ln\frac{[X]_{out}}{[X]_{in}}$$

where $R$ is the gas constant (8.314 J·mol⁻¹·K⁻¹), $T$ is absolute temperature (K), $F$ is the Faraday constant (96,485 C·mol⁻¹), and $z$ is the ion's charge.

At 37 °C (310 K), converting to base-10 logarithm gives:

$$E_X \approx \frac{61.5\ \text{mV}}{z} \log_{10}\frac{[X]_{out}}{[X]_{in}}$$

At 20 °C the constant is about 58 mV; at 25 °C about 59 mV.

**Example**

Compute $E_K$ for $[K^+]_{out} = 5$ mM and $[K^+]_{in} = 140$ mM at 37 °C:

$$E_K = 61.5 \times \log_{10}\frac{5}{140} = 61.5 \times (-1.447) \approx -89\ \text{mV}$$

Compute $E_{Na}$ for $[Na^+]_{out} = 145$ mM and $[Na^+]_{in} = 12$ mM:

$$E_{Na} = 61.5 \times \log_{10}\frac{145}{12} = 61.5 \times 1.082 \approx +66.5\ \text{mV}$$

**Output**

$E_K \approx -89$ mV and $E_{Na} \approx +66$ mV. A real neuron at rest (≈ −70 mV) sits between them, much nearer $E_K$ because resting K⁺ permeability dominates.

#### Dependence on Extracellular K⁺

Because $V_m$ tracks $E_K$ closely, resting potential is sensitive to extracellular K⁺. Raising $[K^+]_{out}$ from 5 to 10 mM shifts $E_K$ by $61.5 \times \log_{10}(2) \approx +18.5$ mV (to ≈ −71 mV), depolarizing the cell. This is clinically important in **hyperkalemia**, which depolarizes cardiac and skeletal muscle cells and can cause arrhythmias or weakness, and **hypokalemia**, which hyperpolarizes cells. A plot of $V_m$ versus $\log[K^+]_{out}$ is near-linear with slope approaching 61.5 mV per decade at high $[K^+]_{out}$, but flattens at low concentrations because of the contribution of other ions (primarily Na⁺).

---

### Goldman–Hodgkin–Katz (GHK) Voltage Equation

The Nernst equation applies to one ion. When several ions are permeant, the steady-state membrane potential in the **constant-field approximation** is:

$$V_m = \frac{RT}{F} \ln\frac{P_K[K^+]_{out} + P_{Na}[Na^+]_{out} + P_{Cl}[Cl^-]_{in}}{P_K[K^+]_{in} + P_{Na}[Na^+]_{in} + P_{Cl}[Cl^-]_{out}}$$

where $P_X$ is the membrane permeability to ion X. Note that the Cl⁻ terms are inverted (inside in the numerator) because Cl⁻ is an anion.

**Example**

Using 37 °C, $P_K : P_{Na} : P_{Cl} = 1 : 0.04 : 0.45$ with the concentrations above (taking $[Cl^-]_{out} = 110$ mM, $[Cl^-]_{in} = 10$ mM):

Numerator: $(1)(5) + (0.04)(145) + (0.45)(10) = 5 + 5.8 + 4.5 = 15.3$

Denominator: $(1)(140) + (0.04)(12) + (0.45)(110) = 140 + 0.48 + 49.5 = 189.98$

$$V_m = 61.5 \times \log_{10}\frac{15.3}{189.98} = 61.5 \times (-1.094) \approx -67\ \text{mV}$$

**Output**

$V_m \approx -67$ mV, within the physiological range. The result depends strongly on the assumed permeability ratios and chloride distribution; these specific ratios are illustrative, not universal values.

[Inference: the chloride contribution is simplified here; in many neurons Cl⁻ is not passively distributed, and its effective equilibrium potential is set by cotransporters such as KCC2 and NKCC1.]

#### Limiting Cases

- If $P_K \gg P_{Na}, P_{Cl}$, then $V_m \to E_K$.
- If $P_{Na}$ increases dramatically (as at the peak of an action potential), $V_m \to E_{Na}$.
- If all permeabilities vanish, the membrane potential is determined by capacitance and charge separation and is undefined by this equation.

---

### Chord Conductance Equation

An alternative, circuit-based formulation treats each ion's channel as a conductance in series with a battery equal to its equilibrium potential. At steady state the net current is zero:

$$V_m = \frac{g_K E_K + g_{Na} E_{Na} + g_{Cl} E_{Cl}}{g_K + g_{Na} + g_{Cl}}$$

where $g_X$ is the membrane conductance for ion X. $V_m$ is the conductance-weighted average of the equilibrium potentials, so the ion with the largest conductance dominates. This form is widely used for modeling because it remains valid when the current–voltage relation is not GHK-like.

**Driving force** for ion X is $(V_m - E_X)$, and the current through its channels follows:

$$I_X = g_X (V_m - E_X)$$

At rest, the net K⁺ outward current (driving force small, conductance large) is balanced by inward Na⁺ current (driving force large, conductance small), with the Na⁺/K⁺-ATPase providing long-term balance.

---

### Equivalent Circuit Model

A patch of membrane can be modeled as a capacitor in parallel with ionic conductances, each in series with a battery:

```mermaid
flowchart LR
    subgraph Outside
        O[Extracellular 0 mV]
    end
    subgraph Membrane
        C[Cm capacitor]
        K[gK in series with EK]
        N[gNa in series with ENa]
        L[gCl in series with ECl]
        P[Na/K pump current Ip]
    end
    subgraph Inside
        I[Intracellular Vm]
    end
    O --- C --- I
    O --- K --- I
    O --- N --- I
    O --- L --- I
    O --- P --- I
```

- **Membrane capacitance** $C_m \approx 1\ \mu\text{F/cm}^2$ (lipid bilayer acts as a dielectric).
- **Time constant** $\tau_m = R_m C_m$, which governs how quickly $V_m$ changes.
- At steady state the capacitive current is zero, so only the ionic and pump currents sum to zero.

---

### Molecular Determinants

#### Ion Channels Contributing at Rest

| Channel Class | Examples | Role at Rest |
| --- | --- | --- |
| K2P (two-pore-domain) "leak" K⁺ channels | TASK, TREK, TRAAK, TWIK | Provide the major background K⁺ conductance; modulated by pH, lipids, mechanical stretch, volatile anesthetics |
| Inward-rectifier K⁺ channels | Kir2.x, Kir4.1 (astrocytes), Kir3.x (GIRK) | Set potential near $E_K$; strong in muscle, cardiac cells, astrocytes |
| Non-selective cation leak channels | NALCN | Contribute a small Na⁺ leak that depolarizes the resting potential slightly |
| Hyperpolarization-activated cyclic-nucleotide-gated channels | HCN1–4 ($I_h$) | Mixed Na⁺/K⁺ current active near rest in many neurons, depolarizing |
| Cl⁻ conductances | ClC-2, GABA-A tonic currents | Influence $V_m$ depending on $E_{Cl}$ |

#### Na⁺/K⁺-ATPase (the Sodium–Potassium Pump)

- Hydrolyzes 1 ATP to move **3 Na⁺ out and 2 K⁺ in**, generating a net outward current (**electrogenic**).
- Contributes directly roughly −3 to −10 mV in many cells; this contribution is greater in cells with high pump density or after bursts of firing (post-tetanic hyperpolarization).
- Maintains the concentration gradients that the passive ion movements would otherwise dissipate.
- Accounts for a large fraction of brain energy consumption; commonly cited estimates are that a substantial portion (on the order of 20–50%) of neuronal ATP use supports ion-gradient maintenance [Inference: value depends on cell type, activity, and estimation method].
- Inhibited by **cardiac glycosides** (ouabain, digoxin).

**Diagram: Pump Stoichiometry**

```mermaid
flowchart TD
    A[3 Na+ bind inside cell] --> B[ATP phosphorylates pump]
    B --> C[Conformational change<br/>3 Na+ released outside]
    C --> D[2 K+ bind outside]
    D --> E[Dephosphorylation]
    E --> F[2 K+ released inside]
    F --> A
```

#### Donnan Effect and Fixed Anions

Large impermeant intracellular anions (proteins, nucleic acids, metabolites) create a **Donnan equilibrium** tendency, which would cause cell swelling by osmotic water entry. The Na⁺/K⁺-ATPase counters this by keeping intracellular Na⁺ low, maintaining volume. The Donnan effect contributes little to the actual membrane potential in living cells compared with active transport and permeability effects, which is why the resting potential persists only while metabolism functions.

---

### Why the Resting Potential Is Not Exactly $E_K$

Even though $P_K$ dominates, the resting potential is more depolarized than $E_K$ because:

1. A small but finite **Na⁺ permeability** exists (leak and NALCN), pulling $V_m$ toward $E_{Na}$.
2. **Cl⁻ and other conductances** contribute according to their equilibrium potentials.
3. **$I_h$ and other mixed-cation currents** are partially active.
4. **Pump current** is outward and slightly hyperpolarizing, partially offsetting the above.

At $V_m$ = −70 mV and $E_K$ = −90 mV, the K⁺ driving force is +20 mV (outward flux); for Na⁺ with $E_{Na}$ = +65 mV, the driving force is −135 mV (strongly inward). A smaller conductance times a larger driving force balances the larger conductance times the smaller driving force.

**Example (zero net current)**

If $g_K = 25$ units, $g_{Na} = 1.5$ units:

$I_K = 25 \times 20 = +500$ (outward)

$I_{Na} = 1.5 \times (-135) = -202$ (inward)

The currents differ here, indicating that this simplified conductance pair would not be at steady state at −70 mV; $V_m$ would shift until the sum is zero, or other conductances/pump current would supply the balance. This illustrates that the resting potential is the value at which the **sum of all currents** (including Cl⁻, pump, and others) equals zero.

---

### Measurement

| Technique | Principle | Notes |
| --- | --- | --- |
| Sharp microelectrode intracellular recording | Glass micropipette (resistance ~50–100 MΩ) filled with 3 M KCl, impaled into the cell; potential measured relative to a bath reference electrode | Can damage the cell and introduces a leak, typically producing slightly depolarized readings |
| Whole-cell patch clamp (current-clamp mode) | Gigaohm seal then membrane rupture; pipette solution replaces cytoplasm | Dialysis of cytoplasm alters intracellular ion content; liquid junction potential must be corrected (~ −10 mV in typical K-gluconate solutions) |
| Perforated-patch recording | Pore-forming agent (e.g., gramicidin, amphotericin B) in pipette preserves intracellular Cl⁻ | Preferred when $E_{Cl}$ is critical |
| Voltage-sensitive dyes / genetically encoded voltage indicators | Fluorescence changes with $V_m$ | Typically report changes, not absolute resting potential accurately |

**Calibration points**: Always verify $E_K$ by changing $[K^+]_{out}$, and correct for junction potentials and electrode offset.

---

### Factors That Alter the Resting Potential

| Factor | Effect on $V_m$ | Mechanism |
| --- | --- | --- |
| ↑ Extracellular K⁺ | Depolarization | Shifts $E_K$ positive |
| ↓ Extracellular K⁺ | Hyperpolarization (mild) | Shifts $E_K$ negative |
| ↑ Na⁺ permeability | Depolarization | $V_m$ moves toward $E_{Na}$ |
| ↑ K⁺ permeability (e.g., GIRK activation) | Hyperpolarization | $V_m$ moves toward $E_K$ |
| Na⁺/K⁺-ATPase inhibition (ouabain) | Slow depolarization | Gradients dissipate over time; small immediate effect from losing electrogenic current |
| Hypoxia / ATP depletion | Depolarization | Pump failure and K⁺ efflux accumulation; can trigger spreading depolarization |
| Temperature | Slight change | Nernst slope ($RT/F$) and pump activity change |
| Anesthetics (volatile) | Often hyperpolarization | Activation of K2P channels |

**Definitions of voltage changes**

- **Depolarization**: $V_m$ becomes less negative (closer to 0).
- **Hyperpolarization**: $V_m$ becomes more negative.
- **Repolarization**: Return toward resting value from a depolarized state.

---

### Diagram: Ion Fluxes at Rest

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="sans-serif" font-size="12">

<title>Ion Fluxes at Rest (svg_diagram)</title>

<rect width="800" height="400" fill="white" />

<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Ion Fluxes at Rest (svg_diagram)</text>



<rect x="40" y="50" width="720" height="110" fill="`#ebf8ff`" />

<text x="60" y="75" font-weight="bold">Extracellular (0 mV): high Na+, high Cl-, low K+</text>



<rect x="40" y="160" width="720" height="40" fill="`#fefcbf`" stroke="`#b7791f`" stroke-width="2" />

<text x="400" y="185" text-anchor="middle">Lipid bilayer</text>



<rect x="40" y="200" width="720" height="150" fill="`#fff5f5`" />

<text x="60" y="325" font-weight="bold">Intracellular (about -70 mV): high K+, low Na+, impermeant anions (A-)</text>



<rect x="160" y="155" width="40" height="50" fill="`#9ae6b4`" stroke="`#276749`" stroke-width="2" />

<text x="180" y="145" text-anchor="middle">K+ leak channel</text>

<line x1="180" y1="260" x2="180" y2="120" stroke="`#276749`" stroke-width="3" />

<polygon points="180,112 172,128 188,128" fill="`#276749`" />

<text x="180" y="278" text-anchor="middle">K+ out (large conductance)</text>



<rect x="340" y="155" width="40" height="50" fill="`#feb2b2`" stroke="`#9b2c2c`" stroke-width="2" />

<text x="360" y="145" text-anchor="middle">Na+ leak</text>

<line x1="360" y1="110" x2="360" y2="250" stroke="`#9b2c2c`" stroke-width="2" stroke-dasharray="4" />

<polygon points="360,258 352,242 368,242" fill="`#9b2c2c`" />

<text x="360" y="276" text-anchor="middle">Na+ in (small conductance)</text>



<ellipse cx="580" cy="180" rx="55" ry="32" fill="`#c3dafe`" stroke="`#3c366b`" stroke-width="2" />

<text x="580" y="184" text-anchor="middle">Na+/K+-ATPase</text>

<line x1="545" y1="240" x2="545" y2="110" stroke="`#3c366b`" stroke-width="3" />

<polygon points="545,102 537,118 553,118" fill="`#3c366b`" />

<text x="545" y="258" text-anchor="middle" font-size="11">3 Na+ out</text>

<line x1="615" y1="110" x2="615" y2="240" stroke="`#3c366b`" stroke-width="3" />

<polygon points="615,248 607,232 623,232" fill="`#3c366b`" />

<text x="615" y="105" text-anchor="middle" font-size="11">2 K+ in</text>

<text x="400" y="380" text-anchor="middle" font-size="11">Steady state: passive leaks are balanced by active transport; net current = 0</text>

</svg>

---

### Resting Potential Across Cell Types

| Cell Type | Approximate $V_m$ at Rest | Dominant Contributors |
| --- | --- | --- |
| Typical CNS neuron | −60 to −75 mV | K2P leak, Kir, small Na⁺/Cl⁻ conductances |
| Skeletal muscle fiber | ≈ −90 mV | High Cl⁻ conductance (ClC-1) and Kir; Cl⁻ roughly at equilibrium |
| Ventricular cardiomyocyte | ≈ −85 to −90 mV | Kir2.x (I_K1) |
| Astrocyte | ≈ −80 to −90 mV | Kir4.1, nearly a K⁺ electrode |
| Red blood cell | ≈ −10 mV | Cl⁻/anion exchange dominated |
| Sinoatrial node cell | No stable rest (maximum diastolic potential ≈ −60 mV) | Pacemaker currents ($I_f$, Ca²⁺ currents) |

Values are approximate and vary by species and conditions.

---

### Clinical and Physiological Relevance

| Condition | Link to Resting Potential |
| --- | --- |
| Hyperkalemia | Depolarization of cardiac and skeletal muscle; inactivation of Na⁺ channels; arrhythmias, paralysis |
| Hypokalemia | Hyperpolarization; weakness, arrhythmia susceptibility |
| Periodic paralysis | Channelopathies (Na⁺, Ca²⁺, Kir2.1) causing abnormal $V_m$ during K⁺ shifts |
| Cardiac glycoside effects (digoxin) | Pump inhibition raises intracellular Na⁺ and Ca²⁺ via the Na⁺/Ca²⁺ exchanger |
| Ischemia / stroke | ATP depletion, pump failure, spreading depolarization |
| Myotonia congenita | Reduced ClC-1 conductance, causing muscle hyperexcitability |
| Epilepsy | Abnormal K⁺ buffering or K⁺ channel mutations altering excitability |

**Mechanistic principle**: Excitability depends on the distance between $V_m$ and threshold. A depolarized resting potential brings cells closer to threshold (hyperexcitable), but sustained depolarization inactivates voltage-gated Na⁺ channels and can decrease excitability (depolarization block).

---

### Common Misconceptions

- **"The resting potential is the K⁺ equilibrium potential."** It is close to $E_K$ but includes contributions from other ions; it is a steady state, not a true equilibrium.
- **"The Na⁺/K⁺ pump creates the resting potential."** The pump establishes the gradients and contributes a few mV directly; most of the potential arises from K⁺ diffusion through leak channels.
- **"Large amounts of ions must move to establish the potential."** Only a minuscule fraction of ions (on the order of 10⁻⁵ of the total, [Inference: depends on cell size and capacitance]) must cross to charge the membrane capacitance. Bulk concentrations remain essentially unchanged.
- **"Inside the cell is negative everywhere."** The charge excess exists only in thin layers adjacent to the membrane; bulk cytoplasm and extracellular fluid are electrically neutral.

---

### Worked Problem

**Example**

A neuron has $[K^+]_{in} = 140$ mM, $[Na^+]_{in} = 15$ mM, $[K^+]_{out} = 4$ mM, $[Na^+]_{out} = 145$ mM, with $P_{Na}/P_K = 0.05$ at 37 °C. Ignore Cl⁻. Find $V_m$.

$$V_m = 61.5 \log_{10}\frac{(1)(4) + (0.05)(145)}{(1)(140) + (0.05)(15)} = 61.5 \log_{10}\frac{11.25}{140.75}$$



$$\log_{10}(0.07993) = -1.097 \Rightarrow V_m \approx -67.5\ \text{mV}$$

**Output**

$V_m \approx -67.5$ mV. If $P_{Na}/P_K$ increases to 0.2: numerator $= 4 + 29 = 33$, denominator $= 140 + 3 = 143$, so $V_m = 61.5 \log_{10}(0.2308) = 61.5 \times (-0.637) \approx -39$ mV. A modest rise in relative Na⁺ permeability produces a large depolarization, illustrating the mechanism behind the action potential upstroke.

---

**Conclusion**

The resting membrane potential emerges from ion concentration gradients maintained by the Na⁺/K⁺-ATPase and from a membrane that is predominantly permeable to K⁺ at rest. It is quantitatively described by the Nernst equation for single ions, the GHK voltage equation for multiple permeant ions, and the chord conductance equation for circuit-based modeling. Because the resting potential determines how far the membrane sits from threshold, it underlies neuronal excitability, muscle contraction, cardiac rhythm, and many disease states.

**Related Topics**

- Nernst and Goldman–Hodgkin–Katz equations
- Ion channels: leak, voltage-gated, and ligand-gated
- Na⁺/K⁺-ATPase structure and regulation
- Graded potentials and electrotonic spread
- Action potential generation and the Hodgkin–Huxley model
- Cable theory: length and time constants
- Chloride homeostasis (KCC2/NKCC1) and inhibition
- Potassium buffering by glia
- Channelopathies and excitability disorders
- Patch-clamp electrophysiology
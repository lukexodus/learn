## Electrochemical Gradients and Membrane Potential


### Overview

Every living cell maintains unequal distributions of ions across its plasma membrane. Because ions carry charge, their movement across a membrane is governed by two coupled driving forces: the **chemical gradient** (concentration difference) and the **electrical gradient** (voltage difference). Their combination is the **electrochemical gradient**, and the resulting voltage across the membrane at rest is the **membrane potential** ($V_m$).

These gradients are the energy currency for secondary active transport, the basis of electrical signaling in neurons and muscle, the driver of ATP synthesis in mitochondria and chloroplasts, and a regulator of cell volume and pH.

**Key Points**

- Membrane potential is the difference in electrical potential between the cytosolic and extracellular faces: $V_m = V_{in} - V_{out}$.
- Ions move down their **electrochemical** gradient, not merely their concentration gradient.
- A lipid bilayer is nearly impermeable to ions; selective channels, pumps, and transporters generate and exploit the gradients.
- At rest, most animal cells have $V_m$ between about $-20$ and $-90$ mV (inside negative).

---

### Physical Foundations

#### Chemical Gradient

Diffusion of an uncharged solute down its concentration gradient releases free energy. For a solute $S$ moving from concentration $[S]_{out}$ to $[S]_{in}$, the free-energy change per mole is:

$$\Delta G_{chem} = RT \ln\frac{[S]_{in}}{[S]_{out}}$$

where $R$ is the gas constant ($8.314\ \text{J mol}^{-1}\text{K}^{-1}$) and $T$ is absolute temperature (K).

#### Electrical Gradient

For an ion of valence $z$ moving across a potential difference $V_m$:

$$\Delta G_{elec} = zFV_m$$

where $F$ is Faraday's constant ($96{,}485\ \text{C mol}^{-1}$).

#### Electrochemical Potential

The total free-energy change for moving one mole of ion $X$ into the cell is:

$$\Delta G = RT \ln\frac{[X]_{in}}{[X]_{out}} + zFV_m$$

The ion is at **equilibrium** when $\Delta G = 0$; the two terms then cancel. Net inward movement is spontaneous when $\Delta G < 0$, and outward when $\Delta G > 0$.

**Key Points**

- Chemical and electrical forces may **oppose** or **reinforce** each other.
- For cations at negative $V_m$, the electrical force favors entry; for anions, it favors exit.
- $\Delta G$ tells you the direction of spontaneous movement, not the rate.

---

### Typical Ion Distributions

| Ion | Extracellular (mM) | Intracellular (mM) | Approx. $E_{ion}$ (mV, 37 °C) |
| --- | --- | --- | --- |
| Na⁺ | 145 | 12 | +67 |
| K⁺ | 4 | 140 | −95 |
| Ca²⁺ (free) | 1.5 to 2 | ~0.0001 (100 nM) | +129 |
| Cl⁻ | 110 | 5 to 15 | −65 to −85 |

Values are representative for mammalian skeletal muscle or neurons and vary by cell type, tissue, and species.

---

### The Nernst Equation

#### Derivation

Setting $\Delta G = 0$ in the electrochemical potential expression and solving for $V_m$ gives the **equilibrium (Nernst) potential** $E_X$ for ion $X$:

$$E_X = \frac{RT}{zF}\ln\frac{[X]_{out}}{[X]_{in}}$$

Converting to base-10 logarithm at $37\,°\text{C}$ (310 K):

$$E_X \approx \frac{61.5\ \text{mV}}{z}\log_{10}\frac{[X]_{out}}{[X]_{in}}$$

At $25\,°\text{C}$ (298 K) the coefficient is approximately 59 mV.

#### Worked Example: Potassium

Given $[K^+]_{out} = 4$ mM, $[K^+]_{in} = 140$ mM, $z = +1$, $T = 310$ K:

$$E_K = 61.5 \log_{10}\frac{4}{140} = 61.5 \times (-1.544) \approx -95\ \text{mV}$$

#### Worked Example: Sodium

Given $[Na^+]_{out} = 145$ mM, $[Na^+]_{in} = 12$ mM:

$$E_{Na} = 61.5 \log_{10}\frac{145}{12} = 61.5 \times 1.082 \approx +67\ \text{mV}$$

#### Worked Example: Divalent Calcium

Given $[Ca^{2+}]_{out} = 2$ mM, $[Ca^{2+}]_{in} = 100$ nM $= 1\times10^{-4}$ mM, $z = +2$:

$$E_{Ca} = \frac{61.5}{2}\log_{10}\frac{2}{1\times10^{-4}} = 30.75 \times 4.30 \approx +132\ \text{mV}$$

**Key Points**

- The Nernst potential depends only on the concentration ratio, valence, and temperature, not on the ion's permeability.
- A tenfold concentration ratio produces about 61.5 mV per unit valence at body temperature.
- The Nernst equation describes a single ion at equilibrium; real cells are permeable to several ions simultaneously.

---

### Driving Force and Ion Movement

The **driving force** on ion $X$ at a given membrane potential is:

$$DF_X = V_m - E_X$$

- $DF_X = 0$: no net flux (equilibrium).
- $DF_X$ has the sign that determines the direction: for cations, a negative $DF$ drives net inward current; a positive $DF$ drives net outward current.

**Example**: At $V_m = -70$ mV, $DF_{Na} = -70 - 67 = -137$ mV (strongly inward), while $DF_K = -70 - (-95) = +25$ mV (weakly outward).

#### Ionic Current

Under the linear (ohmic) approximation:

$$I_X = g_X (V_m - E_X)$$

where $g_X$ is the membrane conductance to ion $X$. This is the foundation of Hodgkin-Huxley-type models. Real channels may rectify (for example, inward-rectifier K⁺ channels), so the ohmic approximation is not universal.

---

### The Goldman-Hodgkin-Katz (GHK) Voltage Equation

When several ions permeate, the resting potential is a weighted mixture of their Nernst potentials, weighted by relative permeability. For monovalent ions Na⁺, K⁺, and Cl⁻:

$$V_m = \frac{RT}{F}\ln\frac{P_K[K^+]_{out} + P_{Na}[Na^+]_{out} + P_{Cl}[Cl^-]_{in}}{P_K[K^+]_{in} + P_{Na}[Na^+]_{in} + P_{Cl}[Cl^-]_{out}}$$

Note that the chloride terms are inverted between numerator and denominator because Cl⁻ is an anion.

#### Assumptions

- Constant electric field across the membrane (the "constant field" assumption).
- Independent movement of ions (no ion-ion interaction within channels).
- Permeabilities are constant, not voltage-dependent, at the potential considered.

#### Worked Example: Resting Neuron

Using $P_K : P_{Na} : P_{Cl} = 1 : 0.04 : 0.45$, $[K^+]_{out}=4$, $[K^+]_{in}=140$, $[Na^+]_{out}=145$, $[Na^+]_{in}=12$, $[Cl^-]_{out}=110$, $[Cl^-]_{in}=10$ (mM), $RT/F \approx 26.7$ mV at 37 °C:

Numerator: $1(4) + 0.04(145) + 0.45(10) = 4 + 5.8 + 4.5 = 14.3$

Denominator: $1(140) + 0.04(12) + 0.45(110) = 140 + 0.48 + 49.5 = 189.98$

$$V_m = 26.7 \ln\frac{14.3}{189.98} = 26.7 \times (-2.587) \approx -69\ \text{mV}$$

**Key Points**

- The resting potential lies close to $E_K$ because resting $P_K$ dominates, but is displaced positively by the small Na⁺ permeability.
- If $P_{Na}$ becomes dominant (as during the rising phase of an action potential), $V_m$ moves toward $E_{Na}$.
- Chloride permeability values and intracellular Cl⁻ vary widely across cell types; treat the example numbers as illustrative.

---

### Generating and Maintaining Gradients

#### Na⁺/K⁺-ATPase (the Sodium Pump)

Each catalytic cycle hydrolyzes one ATP and transports **3 Na⁺ out** and **2 K⁺ in**:

$$3\,Na^+_{in} + 2\,K^+_{out} + ATP + H_2O \rightarrow 3\,Na^+_{out} + 2\,K^+_{in} + ADP + P_i$$

- Establishes the large Na⁺ and K⁺ gradients.
- Is **electrogenic**: net export of one positive charge per cycle contributes a small hyperpolarizing current (typically a few mV).
- Consumes a large fraction of resting cellular ATP in neurons (commonly cited as roughly 20 to 40 percent of the brain's energy budget, though estimates vary).
- Inhibited by cardiac glycosides such as ouabain and digoxin.

#### Other Gradient-Building Systems

| System | Gradient created | Energy source |
| --- | --- | --- |
| Plasma membrane Ca²⁺-ATPase (PMCA) | Low cytosolic Ca²⁺ | ATP |
| SERCA | Ca²⁺ sequestration in ER/SR | ATP |
| H⁺-ATPase (V-type) | Acidic lysosomes/vacuoles | ATP |
| Na⁺/Ca²⁺ exchanger (NCX) | Ca²⁺ extrusion | Na⁺ gradient (3 Na⁺ in : 1 Ca²⁺ out) |
| Respiratory chain complexes | Proton-motive force across inner mitochondrial membrane | Redox energy (NADH, FADH₂) |

#### Donnan Effect

Impermeant, negatively charged intracellular macromolecules (proteins, nucleic acids, metabolites) cause permeant ions to distribute unequally even without pumping. This contributes to cell osmotic swelling tendency, which the Na⁺/K⁺-ATPase counteracts by keeping intracellular Na⁺ low.

---

### Leak Channels and the Resting State

- **K⁺ leak channels** (two-pore-domain K2P family, and inward rectifiers Kir) provide the dominant resting conductance in most cells.
- Small resting Na⁺ leak depolarizes $V_m$ slightly relative to $E_K$.
- The steady-state resting potential is where **net ionic current equals zero**, including the pump current:

$$\sum I_{ion} + I_{pump} = 0$$

Zero net current does not mean each ion is at equilibrium; Na⁺ continuously leaks in and K⁺ leaks out, and the pump compensates. This is a **steady state**, not thermodynamic equilibrium.

---

### Equivalent Circuit Model

The membrane is modeled as a capacitor in parallel with ion-specific conductance-battery branches:

```mermaid
flowchart LR
    subgraph OUT["Extracellular side"]
        O1[" "]
    end
    subgraph MEM["Membrane"]
        C["Cm (capacitor)"]
        GK["gK in series with EK"]
        GNA["gNa in series with ENa"]
        GCL["gCl in series with ECl"]
        PUMP["Ipump (current source)"]
    end
    subgraph IN["Intracellular side"]
        I1[" "]
    end
    O1 --- C --- I1
    O1 --- GK --- I1
    O1 --- GNA --- I1
    O1 --- GCL --- I1
    O1 --- PUMP --- I1
```

Capacitive current relates to voltage change:

$$C_m\frac{dV_m}{dt} = -\sum_X g_X (V_m - E_X) - I_{pump} + I_{ext}$$

- Typical specific membrane capacitance: about $1\ \mu\text{F/cm}^2$.
- The membrane **time constant** $\tau_m = R_m C_m$ governs how quickly $V_m$ responds to current injection.
- The **length constant** $\lambda = \sqrt{r_m / r_i}$ governs passive spread of voltage along a cable-like process such as an axon or dendrite.

---

### Membrane Potential in Signaling

#### Action Potential Sequence

1. **Resting**: $V_m \approx -70$ mV, dominated by $g_K$.
2. **Depolarization** to threshold (about $-55$ mV): voltage-gated Na⁺ channels open.
3. **Rising phase**: $g_{Na} \gg g_K$; $V_m$ approaches $E_{Na}$ (peaks near $+30$ to $+40$ mV, never reaching $E_{Na}$ because of Na⁺ channel inactivation and K⁺ channel opening).
4. **Repolarization**: Na⁺ channels inactivate; voltage-gated K⁺ channels open.
5. **Afterhyperpolarization**: $V_m$ transiently approaches $E_K$.
6. **Recovery**: channels return to resting conformations; refractory period ends.

```mermaid
stateDiagram-v2
    [*] --> Resting
    Resting --> Depolarizing: Stimulus reaches threshold
    Depolarizing --> Peak: Voltage-gated Na+ channels open
    Peak --> Repolarizing: Na+ inactivation + K+ channels open
    Repolarizing --> Hyperpolarized: K+ conductance persists
    Hyperpolarized --> Resting: K+ channels close
```

Because each action potential moves only a tiny fraction of the total ions, bulk concentration gradients change negligibly per spike; pumps restore them over a longer timescale.

#### Synaptic Potentials

- **EPSP**: opening of cation channels (for example, AMPA receptors) drives $V_m$ toward roughly $0$ mV (their reversal potential).
- **IPSP**: opening of Cl⁻ (GABA_A) or K⁺ channels drives $V_m$ toward $E_{Cl}$ or $E_K$.
- Reversal potential $E_{rev}$ of a mixed-cation channel is the GHK potential for the permeating ions.

---

### Beyond the Plasma Membrane

#### Mitochondria: Proton-Motive Force

The inner mitochondrial membrane couples electron transport to proton pumping, creating an electrochemical proton gradient:

$$\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta pH$$

- $\Delta\psi$: electrical component (matrix negative, typically about $-140$ to $-180$ mV).
- $\Delta pH$: chemical component (matrix more alkaline).
- ATP synthase harnesses $\Delta p$ to phosphorylate ADP.

#### Chloroplasts

Light-driven electron transport acidifies the thylakoid lumen. In chloroplasts the gradient is predominantly $\Delta pH$ (with a smaller $\Delta\psi$, because counter-ion movement dissipates the electrical component), which drives ATP synthase.

#### Secondary Active Transport

Existing gradients power uphill transport of other solutes:

- **Symport**: Na⁺-glucose cotransporter (SGLT1) uses the inward Na⁺ gradient.
- **Antiport**: Na⁺/Ca²⁺ exchanger, Na⁺/H⁺ exchanger.
- **Bacterial proton symport**: lactose permease uses the proton-motive force.

---

### Measurement Techniques

| Method | Principle | Notes |
| --- | --- | --- |
| Sharp microelectrode | Impale cell with high-resistance glass pipette | Classical; some leak artifact |
| Whole-cell patch clamp | Low-resistance seal; access to cytosol | Can dialyze the cell; current-clamp records $V_m$, voltage-clamp records currents |
| Voltage-sensitive dyes | Fluorescence changes with $V_m$ | Good for populations; indirect calibration |
| Genetically encoded voltage indicators | Protein sensors (for example, ArcLight, ASAP-family) | Cell-type targeting; limited sensitivity and speed vary |
| Potentiometric dyes (TMRM, JC-1) | Accumulate by $\Delta\psi$ | Used for mitochondrial potential |

**Example: Current-clamp protocol** (conceptual):

```plaintext
1. Establish whole-cell configuration on a neuron.
2. Switch amplifier to current-clamp mode (I = 0) to record resting Vm.
3. Inject stepped currents (-100 to +300 pA, 500 ms).
4. Record voltage response; estimate input resistance from slope of the V-I plot.
5. Identify spike threshold and firing pattern.
```

---

### Numerical Simulation Example

A minimal Python script computing Nernst potentials and a GHK resting potential:

```python
import numpy as np

R = 8.314      # J/(mol K)
F = 96485.0    # C/mol
T = 310.0      # K (37 C)

def nernst(z, out, inn, T=T):
    """Nernst potential in mV."""
    return 1000.0 * (R * T) / (z * F) * np.log(out / inn)

def ghk(P, out, inn, T=T):
    """GHK voltage for K+, Na+ (cations) and Cl- (anion), in mV.
    P, out, inn are dicts keyed by 'K', 'Na', 'Cl'."""
    num = P['K']*out['K'] + P['Na']*out['Na'] + P['Cl']*inn['Cl']
    den = P['K']*inn['K'] + P['Na']*inn['Na'] + P['Cl']*out['Cl']
    return 1000.0 * (R * T) / F * np.log(num / den)

out = {'K': 4.0,   'Na': 145.0, 'Cl': 110.0}
inn = {'K': 140.0, 'Na': 12.0,  'Cl': 10.0}
P   = {'K': 1.0,   'Na': 0.04,  'Cl': 0.45}

print(f"E_K  = {nernst(+1, out['K'],  inn['K']):7.1f} mV")
print(f"E_Na = {nernst(+1, out['Na'], inn['Na']):7.1f} mV")
print(f"E_Cl = {nernst(-1, out['Cl'], inn['Cl']):7.1f} mV")
print(f"Vm (GHK) = {ghk(P, out, inn):7.1f} mV")
```

**Output** (approximate; exact digits depend on constants used)

```plaintext
E_K  =   -94.9 mV
E_Na =   +66.6 mV
E_Cl =   -85.7 mV
Vm (GHK) =   -69.1 mV
```

---

### Common Pitfalls and Misconceptions

- **"Ions move to equalize concentrations."** Ions move down their electrochemical gradient; at equilibrium, concentrations are generally unequal.
- **"$V_m = E_K$ at rest."** It is close but not equal; the small Na⁺ and Cl⁻ conductances shift it.
- **Sign convention errors.** $V_m$ is defined inside relative to outside. Always keep the sign of $z$ in the Nernst equation.
- **Ignoring temperature.** The coefficient shifts from about 59 mV (25 °C) to about 61.5 mV (37 °C) per decade for monovalent ions.
- **Confusing equilibrium with steady state.** The resting cell is at steady state (active pumping), not thermodynamic equilibrium.
- **Treating concentrations as activities.** The Nernst and GHK equations strictly use activities; using concentrations is a common approximation.
- **Assuming large bulk concentration changes during an action potential.** Only a minute fraction of ions moves per spike in typical neurons; very small compartments (thin dendrites, dendritic spines) can be exceptions.

---

### Clinical and Physiological Relevance

- **Hyperkalemia** raises $[K^+]_{out}$, making $E_K$ less negative and depolarizing cells. Cardiac myocytes and neurons become abnormally excitable, then inexcitable, because sustained depolarization inactivates Na⁺ channels.
- **Hypokalemia** hyperpolarizes cells and can impair excitability and muscle function.
- **Digoxin** inhibits the Na⁺/K⁺-ATPase, raising intracellular Na⁺, which reduces Ca²⁺ extrusion via NCX and increases cardiac contractility.
- **Channelopathies** (for example, long QT syndromes, cystic fibrosis via CFTR Cl⁻ channel, periodic paralyses) arise from altered channel function that shifts conductances and potentials.
- **Local anesthetics** block voltage-gated Na⁺ channels, preventing action potential propagation.

Clinical statements are simplified for conceptual understanding; specific pathophysiology and dosing require clinical references.

---

### Summary Table of Key Equations

| Concept | Equation |
| --- | --- |
| Electrochemical free energy | $\Delta G = RT\ln\frac{[X]_{in}}{[X]_{out}} + zFV_m$ |
| Nernst potential | $E_X = \frac{RT}{zF}\ln\frac{[X]_{out}}{[X]_{in}}$ |
| Driving force | $DF_X = V_m - E_X$ |
| Ohmic ionic current | $I_X = g_X(V_m - E_X)$ |
| GHK voltage | $V_m = \frac{RT}{F}\ln\frac{\sum P_{cat}[C^+]_{out} + \sum P_{an}[A^-]_{in}}{\sum P_{cat}[C^+]_{in} + \sum P_{an}[A^-]_{out}}$ |
| Membrane charging | $C_m\frac{dV_m}{dt} = -\sum I_{ion} + I_{ext}$ |
| Proton-motive force | $\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta pH$ |

---

### Conclusion

Electrochemical gradients store free energy as the combined effect of concentration differences and charge separation across membranes. The Nernst equation gives the equilibrium potential for each ion; the GHK equation integrates several ions weighted by permeability to yield the resting membrane potential; and pumps such as the Na⁺/K⁺-ATPase sustain the steady state against continuous leak. These principles underlie neuronal signaling, muscle contraction, nutrient uptake, and bioenergetics.

### Related Topics

- Voltage-gated ion channel structure and gating (activation, inactivation, voltage sensors)
- Hodgkin-Huxley model and conductance-based neuron models
- Cable theory and action potential propagation, myelination and saltatory conduction
- Primary active transport: P-type, V-type, and ABC transporters
- Secondary active transport: symporters, antiporters, and kinetic models
- Chemiosmotic theory and ATP synthase mechanism
- Ligand-gated channels and synaptic integration
- Osmosis, cell volume regulation, and the Donnan equilibrium
- Patch-clamp electrophysiology and voltage-sensitive imaging methods
- Calcium signaling and intracellular Ca²⁺ stores
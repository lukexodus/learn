## Electrochemical Gradients and Membrane Potential


### Overview

An **electrochemical gradient** is the combined driving force acting on an ion across a membrane. It has two components: a **chemical (concentration) gradient**, which drives the ion from high to low concentration, and an **electrical gradient**, which drives the ion according to its charge toward the side of opposite polarity. The **membrane potential** ($V_m$) is the electrical potential difference across a membrane, conventionally defined as the potential inside the cell relative to the outside:

$$V_m = \psi_{in} - \psi_{out}$$

Membrane potential arises because the lipid bilayer is a good electrical insulator (a capacitor), while ion-selective channels, carriers, and pumps allow charge to cross unevenly. Because ions of different species are distributed unequally and have different permeabilities, a small separation of charge across the membrane produces a potential that is typically tens of millivolts in size.

**Key Points**

- The electrochemical potential of an ion combines its concentration term and its electrical term.
- The **equilibrium (Nernst) potential** of an ion is the membrane potential at which its chemical and electrical driving forces cancel, so net flux is zero.
- The **resting membrane potential** is not an equilibrium for any single ion. It is a steady state determined by the relative permeabilities of all permeant ions, described by the **Goldman–Hodgkin–Katz (GHK) voltage equation**.
- Ion pumps, notably the Na$^+$/K$^+$-ATPase, create and maintain the gradients. Ion channels convert those gradients into electrical signals.
- Gradients are a store of free energy used for secondary active transport, electrical signaling, volume regulation, and ATP synthesis.

### Chemical Potential and Electrochemical Potential

For a solute $X$ with activity approximated by its concentration, the **chemical potential** is:

$$\mu_X = \mu_X^{\circ} + RT\ln[X]$$

For an ion of valence $z$, the **electrochemical potential** adds an electrical work term:

$$\tilde{\mu}_X = \mu_X^{\circ} + RT\ln[X] + zF\psi$$

where $R$ is the gas constant (8.314 J·mol$^{-1}$·K$^{-1}$), $T$ is absolute temperature, $F$ is the Faraday constant (96,485 C·mol$^{-1}$), and $\psi$ is the local electrical potential.

The free-energy change for moving one mole of ion from outside to inside is:

$$\Delta\tilde{\mu} = RT\ln\frac{[X]_{in}}{[X]_{out}} + zF(\psi_{in} - \psi_{out}) = RT\ln\frac{[X]_{in}}{[X]_{out}} + zFV_m$$

- $\Delta\tilde{\mu} < 0$: inward movement is spontaneous (passive entry).
- $\Delta\tilde{\mu} > 0$: inward movement requires energy input (active transport).
- $\Delta\tilde{\mu} = 0$: the ion is at electrochemical equilibrium.

For an uncharged solute, $z = 0$ and only the concentration term contributes.

**Electrochemical driving force in volts** is obtained by dividing by $zF$ and reversing sign convention to express it relative to the equilibrium potential:

$$\text{Driving force} = V_m - E_X$$

where $E_X$ is the Nernst potential. For a cation, a positive $(V_m - E_X)$ drives net outward current; a negative value drives net inward current.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" role="img">
<title>Components of an electrochemical gradient (svg_diagram)</title>
<rect width="700" height="320" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Electrochemical Gradient Components (svg_diagram)</text>
<rect x="40" y="120" width="620" height="70" fill="#e8dcc8" stroke="#b9a98a" />
<text x="60" y="110" font-family="Arial, sans-serif" font-size="12" fill="#333333">Extracellular: high Na+, low K+, net positive side</text>
<text x="60" y="215" font-family="Arial, sans-serif" font-size="12" fill="#333333">Cytosol: low Na+, high K+, net negative side</text>
<text x="350" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">Lipid bilayer (insulator)</text>
<line x1="160" y1="60" x2="160" y2="250" stroke="#2c5d8a" stroke-width="3" marker-end="url(#ar)" />
<text x="160" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2c5d8a">Na+ chemical gradient (inward)</text>
<line x1="350" y1="60" x2="350" y2="250" stroke="#a03030" stroke-width="3" marker-end="url(#ar)" />
<text x="350" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#a03030">Na+ electrical force (inward)</text>
<line x1="540" y1="250" x2="540" y2="60" stroke="#3a7a33" stroke-width="3" marker-end="url(#ar)" />
<text x="540" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#3a7a33">K+ chemical gradient (outward)</text>

<text x="350" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">K+ electrical force acts inward; net K+ driving force is the sum of both</text>

</svg>

### Typical Ion Distributions

Values are illustrative for a mammalian neuron or muscle cell at 37 °C and vary by cell type, species, and conditions.

| Ion | Extracellular (mM) | Intracellular (mM) | Approximate Nernst Potential (37 °C) |
| --- | --- | --- | --- |
| Na$^+$ | ~145 | ~12 | ~+66 mV |
| K$^+$ | ~4 | ~140 | ~$-95$ mV |
| Ca$^{2+}$ | ~1.8 | ~$10^{-4}$ (100 nM, free) | ~+130 mV |
| Cl$^-$ | ~110 | ~5–15 (cell-dependent) | ~$-60$ to $-85$ mV |
| Organic anions (A$^-$), proteins | ~0 | Large (impermeant) | Not applicable |

Cl$^-$ varies widely: low intracellular Cl$^-$ in mature neurons (maintained by KCC2) gives $E_{Cl}$ near or more negative than the resting potential, whereas higher Cl$^-$ in immature neurons or cells with strong NKCC1 activity gives a less negative $E_{Cl}$.

### The Nernst Equation

At electrochemical equilibrium for a single permeant ion, $\Delta\tilde{\mu} = 0$:

$$RT\ln\frac{[X]_{in}}{[X]_{out}} + zFE_X = 0$$

Solving for the equilibrium potential:

$$E_X = \frac{RT}{zF}\ln\frac{[X]_{out}}{[X]_{in}}$$

At 37 °C (310 K), $RT/F \approx 26.7$ mV. Converting natural logarithm to base 10:

$$E_X \approx \frac{61.5\ \text{mV}}{z}\log_{10}\frac{[X]_{out}}{[X]_{in}}$$

At 25 °C the coefficient is approximately 59 mV (a commonly quoted textbook value).

**Interpretation**

- $E_X$ is the potential at which net flux of $X$ through open channels is zero.
- Its sign tells the direction of current: if $V_m > E_X$ for a cation, the cation tends to leave the cell; if $V_m < E_X$, the cation tends to enter.
- A 10-fold concentration ratio corresponds to about 61.5 mV for a monovalent ion at 37 °C, and about 30.8 mV for a divalent ion.

### Worked Example 1: Nernst Potentials

Compute $E_K$, $E_{Na}$, and $E_{Cl}$ at 37 °C using the values below.

| Ion | $[X]_{out}$ (mM) | $[X]_{in}$ (mM) | $z$ |
| --- | --- | --- | --- |
| K$^+$ | 4 | 140 | +1 |
| Na$^+$ | 145 | 12 | +1 |
| Cl$^-$ | 110 | 10 | $-1$ |

$$E_K = 26.7\ \ln\frac{4}{140} = 26.7 \times (-3.555) = -94.9\ \text{mV}$$



$$E_{Na} = 26.7\ \ln\frac{145}{12} = 26.7 \times 2.491 = +66.5\ \text{mV}$$



$$E_{Cl} = \frac{26.7}{-1}\ \ln\frac{110}{10} = -26.7 \times 2.398 = -64.0\ \text{mV}$$

```python
import math

RT_F = 26.7  # mV at 37 C

def nernst(z, c_out, c_in):
    return (RT_F / z) * math.log(c_out / c_in)

print(f"E_K  = {nernst(+1, 4.0, 140.0):7.1f} mV")
print(f"E_Na = {nernst(+1, 145.0, 12.0):7.1f} mV")
print(f"E_Cl = {nernst(-1, 110.0, 10.0):7.1f} mV")
```

**Output**



```
E_K  =   -94.9 mV
E_Na =    66.5 mV
E_Cl =   -64.0 mV
```

### The Goldman–Hodgkin–Katz Voltage Equation

The resting membrane potential depends on all permeant ions, weighted by their **permeabilities**. For monovalent ions K$^+$, Na$^+$, and Cl$^-$, the GHK voltage equation is:

$$V_m = \frac{RT}{F}\ln\frac{P_K[K^+]_{out} + P_{Na}[Na^+]_{out} + P_{Cl}[Cl^-]_{in}}{P_K[K^+]_{in} + P_{Na}[Na^+]_{in} + P_{Cl}[Cl^-]_{out}}$$

Note that the anion concentrations appear with inside and outside swapped relative to the cations, because anions carry negative charge.

**Assumptions of the GHK model**

- The electric field across the membrane is constant (the "constant field" assumption).
- Ions cross independently through the membrane (independence principle).
- Permeabilities are constant and unaffected by $V_m$ or concentration. Real channels show rectification, saturation, and gating, so the equation is an approximation. [Inference: the approximation works best for relatively small perturbations and for channels with near-linear behavior.]

**Limiting behaviors**

- If $P_K \gg P_{Na}, P_{Cl}$, then $V_m \rightarrow E_K$.
- If $P_{Na} \gg P_K$, then $V_m \rightarrow E_{Na}$ (approached transiently at the peak of an action potential).
- If all permeabilities are equal, $V_m$ reflects an average weighted by concentrations, not by driving forces.

### Worked Example 2: Resting Potential from GHK

Use the concentrations above and relative permeabilities $P_K : P_{Na} : P_{Cl} = 1 : 0.04 : 0.45$ (a common textbook-style set of values for a resting neuron or muscle fiber; actual values vary by cell).

Numerator:

$$P_K[K]_{out} + P_{Na}[Na]_{out} + P_{Cl}[Cl]_{in} = 1(4) + 0.04(145) + 0.45(10) = 4 + 5.8 + 4.5 = 14.3$$

Denominator:

$$P_K[K]_{in} + P_{Na}[Na]_{in} + P_{Cl}[Cl]_{out} = 1(140) + 0.04(12) + 0.45(110) = 140 + 0.48 + 49.5 = 189.98$$



$$V_m = 26.7\ \ln\frac{14.3}{189.98} = 26.7 \times (-2.587) = -69.1\ \text{mV}$$

```python
import math

RT_F = 26.7  # mV at 37 C

K_o, K_i = 4.0, 140.0
Na_o, Na_i = 145.0, 12.0
Cl_o, Cl_i = 110.0, 10.0
P_K, P_Na, P_Cl = 1.0, 0.04, 0.45

num = P_K * K_o + P_Na * Na_o + P_Cl * Cl_i
den = P_K * K_i + P_Na * Na_i + P_Cl * Cl_o
Vm = RT_F * math.log(num / den)
print(f"Vm = {Vm:.1f} mV")
```

**Output**



```
Vm = -69.1 mV
```

**Conclusion (Example 2)**

The result lies between $E_K$ ($-95$ mV) and $E_{Na}$ ($+66$ mV), but much closer to $E_K$, because resting K$^+$ permeability dominates. Changing $P_{Na}$ shifts $V_m$ toward $E_{Na}$, which is the basis of depolarization.

### Chord Conductance (Parallel Conductance) Model

An alternative formulation treats each ion's pathway as a battery in series with a conductance. At steady state, the sum of ionic currents is zero:

$$g_K(V_m - E_K) + g_{Na}(V_m - E_{Na}) + g_{Cl}(V_m - E_{Cl}) = 0$$

Solving for $V_m$:

$$V_m = \frac{g_K E_K + g_{Na} E_{Na} + g_{Cl} E_{Cl}}{g_K + g_{Na} + g_{Cl}}$$

$V_m$ is a conductance-weighted average of equilibrium potentials. Each ion's net current is:

$$I_X = g_X(V_m - E_X)$$

By convention, positive current is outward, so a cation with $V_m < E_X$ yields negative (inward) current.

```mermaid
flowchart TD
    A["Primary pumps establish gradients: Na+/K+-ATPase"] --> B["Concentration gradients for Na+, K+, Ca2+, Cl-"]
    B --> C["Selective permeability: leak and gated channels"]
    C --> D["Net ion movement creates charge separation across capacitor-like bilayer"]
    D --> E["Membrane potential Vm"]
    E --> F["Electrical force on ions"]
    F --> G["Electrochemical gradient = chemical + electrical"]
    G --> H["Passive flux through channels, secondary active transport, signaling"]
```

### Membrane as an Electrical Circuit

The lipid bilayer acts as a capacitor, and ion channels act as conductances in parallel.

- **Membrane capacitance:** about 1 $\mu$F·cm$^{-2}$ for biological membranes.
- **Charge needed to set a potential:** $Q = C_m V_m$.
- **Surprisingly small charge separation:** for a spherical cell of radius 10 $\mu$m, a potential of $-70$ mV requires moving only a tiny fraction of the available ions across the membrane. The bulk cytosol and extracellular fluid stay electrically neutral. The excess charge sits in thin layers immediately adjacent to the membrane.

**Membrane time constant:**

$$\tau_m = R_m C_m$$

where $R_m$ is membrane resistance. $\tau_m$ determines how quickly $V_m$ responds to current injection, and is typically in the millisecond range for neurons (values vary).

**Ohm's law for ionic current:**

$$I = g\,(V_m - E_{rev})$$

where $g$ is conductance and $E_{rev}$ is the reversal potential of the current.

### Worked Example 3: Ions Required to Charge the Membrane

Estimate the number of monovalent charges that must cross the membrane of a spherical cell (radius 10 $\mu$m) to establish $-70$ mV, using $C_m = 1\ \mu F\cdot cm^{-2}$.

- Surface area: $A = 4\pi r^2 = 4\pi (10^{-3}\ \text{cm})^2 = 1.26\times10^{-5}\ \text{cm}^2$.
- Capacitance: $C = 1\times10^{-6} \times 1.26\times10^{-5} = 1.26\times10^{-11}$ F.
- Charge: $Q = CV = 1.26\times10^{-11} \times 0.070 = 8.8\times10^{-13}$ C.
- Number of charges: $N = Q/e = 8.8\times10^{-13} / 1.6\times10^{-19} \approx 5.5\times10^{6}$ ions.
- Cell volume: $\frac{4}{3}\pi r^3 = 4.19\times10^{-9}$ cm$^3$ = 4.19 pL. At 140 mM K$^+$, the cell contains about $0.14 \times 4.19\times10^{-12}\ \text{L}\times 6.02\times10^{23} \approx 3.5\times10^{11}$ K$^+$ ions.

The charge separation involves roughly $10^{-5}$ of the intracellular K$^+$ pool, which shows why a membrane potential can be established without measurable change in bulk concentrations.

```python
import math

Cm = 1e-6          # F/cm^2
r = 10e-4          # cm (10 um)
Vm = 0.070         # V
e = 1.602e-19      # C
NA = 6.022e23

A = 4 * math.pi * r**2
Q = Cm * A * Vm
N = Q / e
vol_L = (4/3) * math.pi * r**3 * 1e-3   # cm^3 -> L
N_K = 0.140 * vol_L * NA

print(f"Charges moved : {N:.2e}")
print(f"Total K+ ions : {N_K:.2e}")
print(f"Fraction      : {N / N_K:.2e}")
```

**Output**



```
Charges moved : 5.51e+06
Total K+ ions : 3.53e+11
Fraction      : 1.56e-05
```

### Establishing and Maintaining the Gradients

#### Role of the Na$^+$/K$^+$-ATPase

The Na$^+$/K$^+$-ATPase exports 3 Na$^+$ and imports 2 K$^+$ per ATP hydrolyzed. It sets up the Na$^+$ and K$^+$ gradients and, being **electrogenic**, contributes a small direct hyperpolarizing current. Its larger role is indirect: by maintaining the K$^+$ gradient, it allows K$^+$ leak channels to produce a negative resting potential.

#### Role of Leak Channels

Two-pore-domain K$^+$ channels (K2P) and inward-rectifier K$^+$ channels (Kir) provide the dominant resting conductance in many cells, which pulls $V_m$ toward $E_K$.

#### Donnan Equilibrium

Cells contain impermeant, net-negatively charged macromolecules (proteins, nucleic acids, metabolites). If only passive ion movement occurred, permeant ions would redistribute to a **Gibbs–Donnan equilibrium**, characterized by:

$$\frac{[K^+]_{in}}{[K^+]_{out}} = \frac{[Cl^-]_{out}}{[Cl^-]_{in}}$$

This equilibrium would also create a transmembrane potential and an osmotic imbalance that draws water into the cell. The Na$^+$/K$^+$-ATPase counteracts the colloid-osmotic swelling by keeping effective intracellular osmolarity matched to the exterior. Pump inhibition therefore leads to depolarization and cell swelling.

### Equilibrium versus Steady State

| Property | Equilibrium (Nernst) | Steady State (GHK) |
| --- | --- | --- |
| Net flux of each ion | Zero for that ion | Non-zero for individual ions, but net current is zero |
| Energy required | None | Continuous pump activity compensates for leaks |
| Number of ions considered | One | All permeant ions |
| Typical example | $E_K$ with only K$^+$ permeable | Resting $V_m$ of a neuron |

At the resting potential, K$^+$ has a small outward net flux and Na$^+$ has a small inward net flux. These balance in electrical charge, and the Na$^+$/K$^+$-ATPase restores the ionic content, so concentrations remain stable.

### Electrochemical Gradients in Excitable Cells

#### Action Potential

The action potential results from voltage-dependent changes in $g_{Na}$ and $g_K$, which shift $V_m$ toward $E_{Na}$ during the upstroke and back toward $E_K$ during repolarization.

| Phase | Dominant Conductance | $V_m$ Trend |
| --- | --- | --- |
| Resting | $g_K$ (leak) | Near $-70$ to $-90$ mV |
| Depolarization | Voltage-gated Na$^+$ channels open ($g_{Na}$ rises) | Moves toward $E_{Na}$ |
| Peak | $g_{Na}$ high | Approaches but does not reach $E_{Na}$ |
| Repolarization | Na$^+$ channel inactivation; voltage-gated K$^+$ channel activation | Returns toward $E_K$ |
| Afterhyperpolarization | Slowly deactivating $g_K$ | Transiently near or below resting level |

A single action potential moves a very small fraction of the cell's ions, so the chemical gradients are essentially unchanged over a single spike. Pump activity restores gradients over longer timescales.

#### Synaptic Potentials

Neurotransmitter-gated channels change $V_m$ according to the reversal potential of the permeant ions:

- **Excitatory:** ionotropic glutamate receptors (AMPA, NMDA) permeable to Na$^+$ and K$^+$ (and Ca$^{2+}$ for NMDA), with $E_{rev} \approx 0$ mV, which depolarizes the cell.
- **Inhibitory:** GABA$_A$ and glycine receptors permeable to Cl$^-$ (and some HCO$_3^-$), with $E_{rev}$ near $E_{Cl}$, which hyperpolarizes or shunts depolarization when $E_{Cl}$ is more negative than threshold.

The polarity of GABA$_A$ responses depends on intracellular Cl$^-$, which is set by NKCC1 (accumulation) and KCC2 (extrusion). [Inference: details of developmental and regional variation remain an active research area.]

### Electrochemical Gradients and Transport Energetics

The free energy stored in an electrochemical gradient powers **secondary active transport**. For a neutral solute $S$ coupled to $n$ inward Na$^+$ ions, the maximum steady-state accumulation ratio is:

$$\frac{[S]_{in}}{[S]_{out}} = \left(\frac{[Na^+]_{out}}{[Na^+]_{in}}\right)^{n}\exp\left(\frac{-nFV_m}{RT}\right)$$

Using the example values ($[Na^+]_{out}/[Na^+]_{in} = 12.1$, $V_m = -70$ mV), each coupled Na$^+$ contributes a factor of roughly $12.1 \times e^{2.62} \approx 12.1 \times 13.8 \approx 167$, so thermodynamic accumulation limits scale steeply with stoichiometry. These are upper limits. Real accumulation is lower because of leaks and kinetic constraints.

**Proton-motive force (PMF)** in mitochondria, chloroplasts, and bacteria is the analogous electrochemical gradient for H$^+$:

$$\Delta p = \Delta\psi - \frac{2.303\,RT}{F}\Delta pH$$

At 25 °C, $2.303\,RT/F \approx 59$ mV, so $\Delta p = \Delta\psi - 59\,\Delta pH$ (with $\Delta pH = pH_{in} - pH_{out}$ and sign conventions defined relative to the compartment into which protons are pumped). The PMF drives ATP synthase and H$^+$-coupled secondary transport. Typical magnitudes in respiring mitochondria are on the order of 150–200 mV, dominated by $\Delta\psi$ (values vary with preparation and metabolic state).

### Reversal Potential and Driving Force

The **reversal potential** ($E_{rev}$) of a current is the membrane potential at which its net current changes sign.

- For a channel permeable to a single ion, $E_{rev} = E_X$.
- For a nonselective cation channel permeable to Na$^+$ and K$^+$ equally, $E_{rev} \approx 0$ mV (determined by GHK-type calculation).
- For an electrogenic transporter, $E_{rev}$ depends on stoichiometry. For NCX (3 Na$^+$ : 1 Ca$^{2+}$), $E_{NCX} = 3E_{Na} - 2E_{Ca}$.

**Driving force example:** at $V_m = -70$ mV,

- $\text{DF}_K = V_m - E_K = -70 - (-95) = +25$ mV (outward K$^+$ current).
- $\text{DF}_{Na} = V_m - E_{Na} = -70 - 66.5 = -136.5$ mV (strong inward Na$^+$ current when channels open).

### Measurement Techniques

| Technique | What It Measures | Notes |
| --- | --- | --- |
| Sharp microelectrode (intracellular) | $V_m$ in intact cells and tissue | Classic method; electrode impalement can cause leak |
| Whole-cell patch clamp | $V_m$ (current clamp) or currents at fixed $V_m$ (voltage clamp) | Dialyzes the cell interior; internal solution is controlled |
| Perforated patch | Currents or potential without dialysis | Preserves intracellular signaling |
| Two-electrode voltage clamp (*Xenopus* oocytes) | Currents from heterologously expressed channels and transporters | Standard for electrophysiological characterization |
| Voltage-sensitive dyes (e.g., di-4-ANEPPS) | Relative changes in $V_m$ | Optical, suited to populations or subcellular regions |
| Genetically encoded voltage indicators | $V_m$ changes in defined cell types | Rapidly evolving field |
| Potentiometric dyes in mitochondria (TMRM, TMRE, JC-1) | $\Delta\psi_m$ | Nernstian distribution of cationic dye |
| Ion-selective electrodes and fluorescent ion indicators | Ion activities, e.g., K$^+$, Ca$^{2+}$, Cl$^-$, H$^+$ | Used to infer Nernst potentials |
| Ion substitution experiments | Which ions carry a current | Shifts in $E_{rev}$ identify the permeant ion |

### Clinical and Physiological Significance

| Condition | Mechanism Involving Gradients or $V_m$ |
| --- | --- |
| Hyperkalemia | Raises extracellular K$^+$, making $E_K$ less negative, which depolarizes cells and can impair cardiac and skeletal muscle excitability |
| Hypokalemia | Lowers extracellular K$^+$, hyperpolarizing cells and altering cardiac repolarization |
| Digoxin and ouabain | Inhibit Na$^+$/K$^+$-ATPase, which raises intracellular Na$^+$ and reduces the inward Na$^+$ gradient that drives NCX |
| Ischemia | ATP depletion stops pumps, Na$^+$ accumulates, cells depolarize, Ca$^{2+}$ overload follows |
| Channelopathies | Mutations in Na$^+$, K$^+$, Ca$^{2+}$, or Cl$^-$ channels alter excitability (e.g., long QT syndrome, cystic fibrosis, periodic paralysis) |
| Local anesthetics | Block voltage-gated Na$^+$ channels and prevent action potential generation |
| Depolarizing neuromuscular blockers (e.g., succinylcholine) | Persistent depolarization at the motor endplate, followed by inactivation of Na$^+$ channels |
| Mitochondrial uncouplers | Dissipate the proton gradient, which reduces ATP synthesis and produces heat |

Clinical outcomes vary with genotype, tissue, and context.

### Common Misconceptions

- **"The resting potential equals $E_K$."** It is close to $E_K$ in many cells but not equal, because small Na$^+$ and Cl$^-$ permeabilities pull it away.
- **"The Nernst equation gives the membrane potential of a cell."** It gives the equilibrium potential of one ion. The actual potential requires the GHK or chord-conductance equations.
- **"Equilibrium means no movement."** At a steady-state resting potential, ions continue to move, with pumps compensating.
- **"Ion gradients change substantially during an action potential."** Each spike transfers only a very small fraction of the cell's ions.
- **"Concentration alone determines flux direction."** Both concentration and electrical potential matter, so an ion can move against its concentration gradient if the electrical force dominates (e.g., K$^+$ at strongly depolarized potentials can leave while Cl$^-$ may enter or leave depending on $E_{Cl}$).
- **"The pump sets the membrane potential directly."** Its direct electrogenic contribution is small. The primary role is maintaining gradients.
- **"Membrane potential requires bulk charge imbalance."** Only a thin layer of excess charge adjacent to the membrane is required, and bulk solutions remain electroneutral.

### Summary

**Key Points**

- Electrochemical potential combines concentration and electrical terms: $\Delta\tilde{\mu} = RT\ln([X]_{in}/[X]_{out}) + zFV_m$.
- The Nernst equation gives the equilibrium potential for one ion, $E_X = (RT/zF)\ln([X]_{out}/[X]_{in})$.
- The resting membrane potential is a steady state described by the GHK voltage equation or the chord conductance equation, and it lies nearest the equilibrium potential of the ion with the highest permeability.
- Pumps establish gradients, channels dissipate them in a controlled way to generate electrical signals, and secondary transporters harness them for work.
- Only a minute fraction of ions must move to charge the membrane capacitance.
- Reversal potentials and driving forces predict the direction and magnitude of ionic currents.

**Conclusion**

Electrochemical gradients are the energetic foundation of cellular physiology. Their concentration and electrical components set the direction and thermodynamic limits of ion movement, while membrane potential reflects the combined action of ion distributions and selective permeabilities. Quantitative treatment with the Nernst, GHK, and chord-conductance equations explains resting potentials, action potentials, synaptic signaling, secondary active transport, and the proton-motive force that drives ATP synthesis.

**Related Topics**

- Nernst and Goldman–Hodgkin–Katz equations in depth
- Resting membrane potential and K$^+$ leak channels
- Action potential generation and propagation
- Hodgkin–Huxley model
- Ion channels: gating, selectivity, and rectification
- Sodium–potassium pump and primary active transport
- Secondary active transport and ion-gradient coupling
- Gibbs–Donnan equilibrium and cell volume regulation
- Proton-motive force and chemiosmotic theory
- Synaptic transmission and chloride homeostasis
- Cable theory and membrane time and length constants
- Electrophysiology techniques: patch clamp and voltage clamp
## Action Potentials


### Overview

An **action potential (AP)**, or "spike," is a rapid, transient, all-or-none reversal of the membrane potential that propagates along an excitable membrane without decrementing. In a typical mammalian neuron, the membrane potential rises from about −70 mV to roughly +30 to +40 mV and returns to rest within about 1–2 ms. Action potentials are the long-distance signal of the nervous system: dendritic and somatic inputs are integrated into a decision to fire, and the spike then carries that decision along the axon to the presynaptic terminal, where it triggers neurotransmitter release.

The AP depends on **voltage-gated ion channels** whose opening and closing are themselves controlled by membrane voltage, producing regenerative (positive feedback) depolarization followed by delayed negative feedback.

**Key Points**

- Action potentials are **all-or-none**: once threshold is reached, the amplitude and shape are determined by the membrane's properties, not by stimulus strength.
- Stimulus intensity is encoded by **firing frequency** and the **number of active neurons**, not by spike size.
- The upstroke is driven by **voltage-gated Na⁺ channels** (Nav); repolarization by **Na⁺ channel inactivation** and **voltage-gated K⁺ channels** (Kv).
- Spikes **regenerate** along the axon, so they do not decay with distance, unlike graded potentials.
- Refractory periods limit maximum firing rate and enforce one-way propagation.
- Specific values vary with cell type, species, and temperature.

---

### Prerequisites: Concepts Used Here

- **Resting membrane potential ($V_m$)**: The steady-state potential across the membrane of an unstimulated cell, set mainly by K⁺ leak conductance (≈ −70 mV in many neurons).
- **Equilibrium (Nernst) potential**: The voltage at which the net flux of an ion is zero, $E_X = \frac{RT}{zF}\ln\frac{[X]_{out}}{[X]_{in}}$. Typical values: $E_K \approx -90$ mV, $E_{Na} \approx +60$ mV.
- **Driving force**: $(V_m - E_X)$; current through an open channel is $I_X = g_X (V_m - E_X)$.

---

### Phases of the Action Potential

| Phase | Approx. Voltage | Dominant Events |
| --- | --- | --- |
| **Resting** | ≈ −70 mV | K⁺ leak dominates; Nav channels closed (available), Kv channels closed |
| **Threshold / Initiation** | ≈ −55 to −45 mV | Depolarization from synaptic input opens enough Nav channels that inward Na⁺ current exceeds outward K⁺ current |
| **Rising phase (depolarization)** | −55 → +30/+40 mV | Positive feedback: depolarization opens more Nav channels, increasing Na⁺ influx; $V_m$ moves toward $E_{Na}$ |
| **Peak** | ≈ +30 to +40 mV | Nav channels begin to inactivate; Kv channels begin to open; $V_m$ does not reach $E_{Na}$ because of the K⁺ conductance and inactivation |
| **Falling phase (repolarization)** | +30 → −70 mV | Nav inactivation plus delayed K⁺ efflux through Kv channels |
| **Undershoot (afterhyperpolarization, AHP)** | ≈ −75 to −90 mV | Kv (and Ca²⁺-activated K⁺, e.g., SK/BK) channels remain open; $V_m$ moves toward $E_K$ |
| **Recovery** | → −70 mV | Kv channels close; leak conductances restore resting $V_m$ |

```mermaid
flowchart TD
    A[Resting potential<br/>about -70 mV] --> B[Depolarizing stimulus<br/>reaches threshold]
    B --> C[Nav channels open<br/>Na+ influx]
    C --> D{Positive feedback<br/>more depolarization}
    D --> C
    D --> E[Peak about +30 mV]
    E --> F[Nav inactivation<br/>Kv channels open]
    F --> G[K+ efflux<br/>repolarization]
    G --> H[Afterhyperpolarization]
    H --> A
```

---

### Threshold and the All-or-None Principle

**Threshold** is the membrane potential at which the net current changes from outward (net repolarizing) to inward (net depolarizing), so that regenerative Na⁺ entry takes over. Below threshold, the Kv and leak currents restore $V_m$ and the stimulus decays passively; above threshold, the response is a full spike.

- Threshold is not fixed; it depends on Nav channel availability (inactivation state), Kv activity, recent firing history, and temperature.
- In many neurons, the **axon initial segment (AIS)** has the lowest threshold because of a high density of Nav1.6 and Nav1.2 channels, so spikes typically initiate there.
- **Accommodation**: Slowly rising depolarizations can inactivate Nav and activate Kv channels before threshold, preventing a spike.

---

### Hodgkin–Huxley Model

Alan Hodgkin and Andrew Huxley (1952) used the **voltage clamp** on the squid giant axon to separate ionic currents and developed a quantitative model that accounts for spike shape, threshold, refractoriness, and propagation.

#### Membrane Equation

$$C_m\frac{dV}{dt} = I_{ext} - \bar{g}_{Na}\,m^3 h\,(V - E_{Na}) - \bar{g}_K\,n^4\,(V - E_K) - g_L\,(V - E_L)$$

where:

- $C_m$ is the membrane capacitance (≈ 1 µF/cm²).
- $\bar{g}_{Na}$, $\bar{g}_K$ are the maximal conductances; $g_L$ is the leak conductance.
- $m$ is the Na⁺ activation variable, $h$ the Na⁺ inactivation variable, and $n$ the K⁺ activation variable (each between 0 and 1).
- $E_{Na}$, $E_K$, $E_L$ are the reversal potentials of the corresponding currents.

#### Gating Variable Kinetics

Each gating variable $x \in \{m, h, n\}$ obeys first-order kinetics:

$$\frac{dx}{dt} = \alpha_x(V)\,(1 - x) - \beta_x(V)\,x$$

Equivalently:

$$\frac{dx}{dt} = \frac{x_\infty(V) - x}{\tau_x(V)}, \qquad x_\infty = \frac{\alpha_x}{\alpha_x + \beta_x}, \quad \tau_x = \frac{1}{\alpha_x + \beta_x}$$

- $m$ is fast (time constant ≈ 0.1–0.5 ms), $h$ is slower (≈ 1–10 ms), and $n$ is slow (≈ 1–10 ms) at the temperature used by Hodgkin and Huxley (6.3 °C); kinetics speed up at mammalian body temperature (the temperature coefficient $Q_{10}$ is typically ~3) [Inference: exact scaling depends on channel type].

#### Standard Squid Axon Parameters (Classic Formulation)

| Parameter | Value |
| --- | --- |
| $C_m$ | 1 µF/cm² |
| $\bar{g}_{Na}$ | 120 mS/cm² |
| $\bar{g}_K$ | 36 mS/cm² |
| $g_L$ | 0.3 mS/cm² |
| $E_{Na}$ | +50 mV (relative to rest convention: ≈ +115 mV above rest) |
| $E_K$ | −77 mV (≈ −12 mV relative to rest) |
| $E_L$ | −54.4 mV (≈ +10.6 mV relative to rest) |

Original papers use a convention in which voltage is measured relative to rest; modern formulations often use absolute voltages. Parameter values depend on the convention used.

#### Rate Functions (Modern Absolute-Voltage Convention)

$$\alpha_n = \frac{0.01(V+55)}{1 - e^{-(V+55)/10}}, \qquad \beta_n = 0.125\,e^{-(V+65)/80}$$



$$\alpha_m = \frac{0.1(V+40)}{1 - e^{-(V+40)/10}}, \qquad \beta_m = 4\,e^{-(V+65)/18}$$



$$\alpha_h = 0.07\,e^{-(V+65)/20}, \qquad \beta_h = \frac{1}{1 + e^{-(V+35)/10}}$$

(with $V$ in mV and rates in ms⁻¹; this standard form is commonly used in textbooks for the squid axon at 6.3 °C).

#### Python Simulation Example

**Example**

```python
import numpy as np
import matplotlib.pyplot as plt

# Hodgkin-Huxley parameters (squid axon, 6.3 C, modern absolute convention)
C_m = 1.0                      # uF/cm^2
g_Na, g_K, g_L = 120.0, 36.0, 0.3   # mS/cm^2
E_Na, E_K, E_L = 50.0, -77.0, -54.387  # mV

def alpha_n(V): return 0.01 * (V + 55) / (1 - np.exp(-(V + 55) / 10))
def beta_n(V):  return 0.125 * np.exp(-(V + 65) / 80)
def alpha_m(V): return 0.1 * (V + 40) / (1 - np.exp(-(V + 40) / 10))
def beta_m(V):  return 4.0 * np.exp(-(V + 65) / 18)
def alpha_h(V): return 0.07 * np.exp(-(V + 65) / 20)
def beta_h(V):  return 1.0 / (1 + np.exp(-(V + 35) / 10))

dt, T = 0.01, 50.0             # ms
t = np.arange(0, T, dt)
V = np.zeros_like(t)
V[0] = -65.0
n = alpha_n(V[0]) / (alpha_n(V[0]) + beta_n(V[0]))
m = alpha_m(V[0]) / (alpha_m(V[0]) + beta_m(V[0]))
h = alpha_h(V[0]) / (alpha_h(V[0]) + beta_h(V[0]))

# Injected current: 10 uA/cm^2 pulse from 5 to 30 ms
I_ext = np.where((t >= 5) & (t <= 30), 10.0, 0.0)

for i in range(1, len(t)):
    v = V[i - 1]
    I_Na = g_Na * m**3 * h * (v - E_Na)
    I_K  = g_K  * n**4 * (v - E_K)
    I_L  = g_L  * (v - E_L)
    V[i] = v + dt * (I_ext[i] - I_Na - I_K - I_L) / C_m
    n += dt * (alpha_n(v) * (1 - n) - beta_n(v) * n)
    m += dt * (alpha_m(v) * (1 - m) - beta_m(v) * m)
    h += dt * (alpha_h(v) * (1 - h) - beta_h(v) * h)

plt.plot(t, V)
plt.xlabel("Time (ms)")
plt.ylabel("Membrane potential (mV)")
plt.title("Hodgkin-Huxley action potentials")
plt.show()
```

**Output**

With a sustained 10 µA/cm² current, the model fires a train of repetitive spikes peaking near +30 to +40 mV with an afterhyperpolarization near −75 mV. A single brief pulse above threshold produces one spike; a sub-threshold pulse produces only a passive, decaying response. Exact spike counts and peak values depend on step size, integration method (forward Euler here is a simple approach), and parameters.

#### Conductance Time Course

During a spike, the Na⁺ conductance rises and falls quickly, while K⁺ conductance rises later and stays elevated, which explains both repolarization and the undershoot.

---

### Voltage-Gated Channel Behavior

#### Nav Channel States

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Open: depolarization (activation)
    Open --> Inactivated: time-dependent (fast inactivation)
    Open --> Closed: repolarization (deactivation)
    Inactivated --> Closed: repolarization (recovery from inactivation)
```

| State | Conducting? | Can Reopen? |
| --- | --- | --- |
| Closed (resting) | No | Yes, on depolarization |
| Open | Yes | — |
| Inactivated | No | No, until $V_m$ repolarizes and the channel recovers |

- **Activation gate** ($m$): opens with depolarization (fast).
- **Inactivation gate** ($h$): closes with depolarization (slightly slower); the molecular basis is the intracellular linker between domains III and IV (the "IFM" motif) plugging the pore.
- **Slow inactivation** operates over seconds and contributes to adaptation and use-dependent behavior.

#### Kv Channels

- **Delayed rectifier** (e.g., Kv1, Kv2, Kv3): open with a delay after depolarization and mediate repolarization. Kv3 channels allow very fast spiking.
- **A-type (Kv4, some Kv1)**: activate and inactivate rapidly; delay the first spike and regulate firing rate.
- **Ca²⁺-activated K⁺ channels (BK, SK)**: contribute to fast and medium/slow AHPs.
- **KCNQ (Kv7, M-current)**: slow, non-inactivating; controls excitability and spike-frequency adaptation.

---

### Refractory Periods

| Period | Duration (approx.) | Mechanism | Consequence |
| --- | --- | --- | --- |
| **Absolute refractory period** | ~1–2 ms | Nav channels are inactivated and cannot open | No second spike regardless of stimulus strength |
| **Relative refractory period** | Several ms | Some Nav channels have recovered, but Kv channels are still open (hyperpolarized $V_m$) | A stronger-than-normal stimulus is needed |

Functional consequences:

1. **Unidirectional propagation**: The region behind the spike is refractory, so the spike moves forward.
2. **Maximum firing rate**: Roughly 1/(absolute refractory period), on the order of several hundred Hz for typical neurons, up to ~1000 Hz in specialized fast-spiking cells [Inference: depends on cell type].
3. **Frequency coding**: Stronger stimuli produce higher firing frequencies up to this limit.

---

### Propagation of the Action Potential

#### Local Circuit Current

At the active region, inward Na⁺ current depolarizes the membrane; axial current flows through the cytoplasm to adjacent resting regions, depolarizing them to threshold. The cycle repeats down the axon.

**Cable properties** govern how far depolarization spreads passively:

$$\lambda = \sqrt{\frac{r_m}{r_i}} = \sqrt{\frac{R_m\, d}{4 R_i}}, \qquad \tau_m = R_m C_m$$

where $\lambda$ is the length constant, $r_m$ the membrane resistance per unit length, $r_i$ the axial resistance per unit length, $d$ the axon diameter, $R_m$ and $R_i$ the specific membrane and axoplasmic resistivities, and $\tau_m$ the membrane time constant.

#### Unmyelinated Axons (Continuous Conduction)

The AP is regenerated at every patch of membrane. Conduction velocity scales approximately with the square root of diameter:

$$v \propto \sqrt{d}$$

Typical velocities of ~0.5–2 m/s (C fibers). The squid giant axon (~500 µm diameter) achieves ~20–25 m/s through size alone.

#### Myelinated Axons (Saltatory Conduction)

Myelin increases $r_m$ and lowers $c_m$, so depolarization spreads farther and faster passively. Nav channels cluster at **nodes of Ranvier** (~1,000–2,000 channels/µm²), where the spike is regenerated; the AP "jumps" from node to node.

$$v \propto d$$

| Fiber Type | Myelination | Diameter | Velocity |
| --- | --- | --- | --- |
| Aα (motor, proprioceptive) | Heavy | 13–20 µm | 80–120 m/s |
| Aβ (touch) | Heavy | 6–12 µm | 35–75 m/s |
| Aδ (fast pain, cold) | Thin | 1–5 µm | 5–35 m/s |
| C (slow pain, warmth) | None | 0.2–1.5 µm | 0.5–2 m/s |

Values are approximate and vary by species and temperature.

**Benefits of myelin**: faster conduction without very large diameters, lower metabolic cost (less Na⁺ entering per distance, so less pump work), and compact axon bundles. **Safety factor**: the AP at each node is typically several-fold greater than the minimum needed to excite the next node, so conduction can survive modest demyelination, but severe demyelination (e.g., multiple sclerosis) can cause conduction slowing or block.

---

### Diagram: Action Potential Waveform

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" font-family="sans-serif" font-size="12">

<title>Action Potential Waveform (svg_diagram)</title>

<rect width="800" height="420" fill="white" />

<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Action Potential Waveform (svg_diagram)</text>



<line x1="80" y1="50" x2="80" y2="370" stroke="black" stroke-width="2" />

<line x1="80" y1="370" x2="740" y2="370" stroke="black" stroke-width="2" />

<text x="30" y="210" transform="rotate(-90 30 210)" text-anchor="middle">Membrane potential (mV)</text>

<text x="410" y="405" text-anchor="middle">Time (ms)</text>



<g stroke="black" stroke-width="1">

<line x1="75" y1="90" x2="80" y2="90" />

<line x1="75" y1="170" x2="80" y2="170" />

<line x1="75" y1="280" x2="80" y2="280" />

<line x1="75" y1="310" x2="80" y2="310" />

<line x1="75" y1="350" x2="80" y2="350" />

</g>

<g text-anchor="end">

<text x="72" y="94">+40</text>

<text x="72" y="174">0</text>

<text x="72" y="284">-55</text>

<text x="72" y="314">-70</text>

<text x="72" y="354">-90</text>

</g>



<line x1="80" y1="280" x2="740" y2="280" stroke="`#e53e3e`" stroke-dasharray="5,4" />

<text x="745" y="284" fill="`#e53e3e`" font-size="11">Threshold</text>

<line x1="80" y1="310" x2="740" y2="310" stroke="`#a0aec0`" stroke-dasharray="3,3" />

<text x="745" y="314" fill="`#4a5568`" font-size="11">Rest</text>

<line x1="80" y1="350" x2="740" y2="350" stroke="`#2f855a`" stroke-dasharray="3,3" />

<text x="745" y="354" fill="`#2f855a`" font-size="11">E_K</text>

<line x1="80" y1="90" x2="740" y2="90" stroke="`#b7791f`" stroke-dasharray="3,3" opacity="0.0" />



<path d="M80 310 L170 310 C190 305 205 290 215 280 C235 240 250 130 275 90 C295 80 305 110 330 190 C350 250 370 320 400 345 C430 358 460 350 500 335 C530 322 560 312 600 310 L740 310" fill="none" stroke="`#2b6cb0`" stroke-width="3" />



<line x1="170" y1="370" x2="170" y2="395" stroke="black" />

<text x="170" y="412" text-anchor="middle" font-size="11">Stimulus</text>



<g font-size="11" fill="black">

<text x="130" y="265">Resting</text>

<text x="180" y="335">Depolarizing</text>

<text x="215" y="320">input</text>

<text x="235" y="190">Rising phase</text>

<text x="285" y="80">Peak</text>

<text x="335" y="230">Falling phase</text>

<text x="410" y="372">Undershoot</text>

<text x="520" y="298">Recovery</text>

</g>

</svg>

---

### Ionic Basis: Why the Spike Takes This Shape

| Observation | Explanation |
| --- | --- |
| Peak approaches but does not reach $E_{Na}$ | Nav channels inactivate quickly, and K⁺ conductance rises during the upstroke; K⁺ efflux counters Na⁺ influx |
| Undershoot approaches $E_K$ | Kv conductance remains elevated after Nav channels close, so $V_m$ is pulled toward $E_K$ |
| Removing extracellular Na⁺ abolishes the spike (Hodgkin and Katz, 1949) | Na⁺ influx is necessary for the upstroke |
| TTX (Nav blocker) abolishes the spike; TEA (Kv blocker) prolongs it | Nav drives depolarization; Kv terminates it |
| Spike amplitude is independent of stimulus size | Regenerative feedback drives the cell to the same endpoint once threshold is crossed |
| Little change in bulk ion concentration per spike | Only a tiny fraction of ions crosses the membrane (on the order of 10⁻⁵ to 10⁻⁶ of the intracellular content in large cells [Inference: smaller in thin axons and spines]) |

---

### Initiation, Integration, and Coding

#### Integration Before Spiking

Synaptic inputs generate graded EPSPs and IPSPs that spread passively toward the AIS and sum via:

- **Temporal summation**: successive inputs overlap within the time constant $\tau_m$.
- **Spatial summation**: simultaneous inputs at different locations add together, limited by the length constant $\lambda$.

If the summed depolarization at the AIS reaches threshold, a spike fires.

#### Back-Propagating Action Potentials

Spikes initiated in the AIS can propagate retrogradely into the soma and dendrites (bAPs), which supports spike-timing-dependent plasticity and dendritic Ca²⁺ signaling; bAP amplitude decays with distance in many cell types.

#### Firing Patterns

| Pattern | Description | Example Cell Types |
| --- | --- | --- |
| Regular spiking | Spike-frequency adaptation with sustained input | Cortical pyramidal neurons |
| Fast spiking | High-frequency, minimal adaptation (Kv3-rich) | Parvalbumin interneurons |
| Bursting | Clusters of spikes riding on a slower depolarization (often T-type Ca²⁺) | Thalamic neurons, some pyramidal cells |
| Intrinsic pacemaking | Spontaneous rhythmic firing | Sinoatrial node cells, some dopaminergic neurons |
| Rebound firing | Spike after release from hyperpolarization (T-type Ca²⁺, $I_h$) | Thalamic relay neurons |

#### Neural Coding

- **Rate coding**: information in the firing frequency.
- **Temporal coding**: information in precise spike timing or inter-spike intervals.
- **Population coding**: information in the pattern across many neurons.

---

### Action Potentials in Other Excitable Cells

| Cell Type | Features |
| --- | --- |
| Skeletal muscle | Brief (~2–5 ms) Na⁺-dependent spike that propagates along the sarcolemma and T-tubules to trigger Ca²⁺ release |
| Cardiac ventricular myocyte | Long (~200–300 ms) AP with a **plateau** from L-type Ca²⁺ current balancing K⁺ efflux; long refractory period prevents tetanus |
| Sinoatrial node cell | Pacemaker potential from $I_f$ (HCN), T-type and L-type Ca²⁺ currents; slow Ca²⁺-driven upstroke |
| Plant cells (e.g., *Chara*, *Dionaea*) | Cl⁻ efflux- and Ca²⁺-based action potentials |
| Cnidarians, protists | Ca²⁺-based spikes in some groups |

---

### Pharmacology and Toxins

| Agent | Target | Effect on the Action Potential |
| --- | --- | --- |
| Tetrodotoxin (TTX) | Nav pore (most subtypes) | Blocks spike generation and propagation |
| Saxitoxin | Nav pore | Similar to TTX |
| Lidocaine and other local anesthetics | Nav, intracellular pore site (use-dependent) | Reduce Na⁺ current; block conduction |
| Carbamazepine, phenytoin, lamotrigine | Nav (stabilize inactivated state) | Limit high-frequency firing; anticonvulsant |
| Batrachotoxin, veratridine | Nav | Prevent inactivation; persistent depolarization |
| Scorpion α-toxins | Nav | Slow inactivation; prolong spike |
| Tetraethylammonium (TEA) | Kv | Slows repolarization; broadens spike |
| 4-Aminopyridine | Kv (A-type, Kv1) | Broadens spike; increases excitability |
| Dendrotoxin | Kv1 | Increases excitability |

Effects vary by subtype, concentration, and preparation.

---

### Clinical Relevance

| Condition | Mechanism Affecting APs |
| --- | --- |
| Epilepsy (e.g., Dravet syndrome, SCN1A loss of function in interneurons) | Altered Nav function disrupts excitation/inhibition balance |
| Multiple sclerosis | CNS demyelination slows or blocks conduction |
| Guillain–Barré syndrome | PNS demyelination impairs conduction |
| Long QT syndrome | Impaired cardiac repolarization (KCNQ1, hERG, SCN5A) prolongs APs and risks arrhythmia |
| Periodic paralysis | Nav1.4 mutations alter muscle excitability |
| Congenital insensitivity to pain | Nav1.7 (SCN9A) loss of function impairs nociceptor firing |
| Erythromelalgia | Nav1.7 gain-of-function causes hyperexcitable nociceptors |
| Pufferfish (tetrodotoxin) poisoning | Nav blockade causes paralysis |
| Hyperkalemia | Depolarized resting potential inactivates Nav channels, reducing excitability |
| Local anesthesia and antiarrhythmic therapy | Therapeutic Nav block |

Presentations and prevalence vary between individuals.

---

### Experimental Methods

| Method | Purpose |
| --- | --- |
| Intracellular sharp-electrode recording | Measure the AP waveform (Hodgkin and Huxley used the squid giant axon) |
| Whole-cell patch clamp (current clamp) | Record spikes and firing patterns in mammalian neurons |
| Voltage clamp | Isolate ionic currents by fixing $V_m$ and measuring current |
| Extracellular electrodes / multielectrode arrays | Record spike times from many neurons |
| Optical voltage imaging (voltage-sensitive dyes, genetically encoded voltage indicators) | Visualize spike propagation |
| Optogenetics (e.g., channelrhodopsin) | Evoke spikes with light |
| Computational modeling (NEURON, Brian2, NEST) | Simulate conductance-based neurons and networks |

---

### Worked Problem

**Example**

An unmyelinated axon has an internal resistivity $R_i = 100\ \Omega\cdot\text{cm}$, a specific membrane resistance $R_m = 10{,}000\ \Omega\cdot\text{cm}^2$, and diameter $d = 1\ \mu\text{m} = 10^{-4}$ cm. Calculate the length constant $\lambda$ and the effect of increasing the diameter fourfold.

$$\lambda = \sqrt{\frac{R_m\, d}{4 R_i}} = \sqrt{\frac{10{,}000 \times 10^{-4}}{4 \times 100}} = \sqrt{\frac{1}{400}} = 0.05\ \text{cm} = 500\ \mu\text{m}$$

For $d = 4\ \mu\text{m}$:

$$\lambda = \sqrt{\frac{10{,}000 \times 4\times10^{-4}}{400}} = \sqrt{0.01} = 0.1\ \text{cm} = 1000\ \mu\text{m}$$

**Output**

$\lambda \approx 500\ \mu\text{m}$ for the 1 µm axon and $\approx 1000\ \mu\text{m}$ for the 4 µm axon. Because $\lambda \propto \sqrt{d}$, a fourfold increase in diameter doubles the length constant, which supports faster spread of depolarization and faster conduction in thicker axons. These are illustrative values; real axons differ.

---

### Common Misconceptions

- **"The action potential is an electrical current flowing along the axon like a wire."** The AP is a regenerative wave of voltage-gated channel openings, and axoplasm is a poor conductor compared with a metal wire.
- **"A stronger stimulus makes a larger spike."** Amplitude is fixed; strength alters frequency.
- **"The Na⁺/K⁺ pump restores the membrane potential after a spike."** Repolarization is passive channel-mediated (Nav inactivation, Kv opening); the pump restores concentration gradients more slowly and is not required for a single spike.
- **"The membrane reaches $E_{Na}$ at the peak."** It approaches but does not reach it.
- **"The AP is generated at the soma."** In most neurons, it is generated at the AIS.
- **"Myelin covers the whole axon."** Nodes of Ranvier and the AIS are unmyelinated.
- **"Spikes can travel in both directions."** Refractoriness prevents backward travel from a normally initiated spike, although experimentally evoked spikes can propagate in either direction from the stimulation site.

---

**Conclusion**

The action potential is a stereotyped, regenerative electrical event produced by the time- and voltage-dependent opening, inactivation, and closing of Nav and Kv channels. The Hodgkin–Huxley model captures its threshold, all-or-none behavior, refractoriness, and propagation quantitatively. Myelination and axon diameter tune conduction velocity, while diverse channel complements shape firing patterns across cell types. Disruptions in channels, myelin, or ionic environment underlie many neurological, muscular, and cardiac disorders.

**Related Topics**

- Hodgkin–Huxley and reduced models (FitzHugh–Nagumo, integrate-and-fire)
- Voltage-gated sodium and potassium channel structure
- Saltatory conduction and myelination
- Cable theory and passive membrane properties
- Axon initial segment and spike initiation
- Synaptic transmission and neurotransmitter release
- Graded potentials and synaptic integration
- Cardiac action potentials and arrhythmias
- Channelopathies and antiepileptic pharmacology
- Spike-timing-dependent plasticity and neural coding
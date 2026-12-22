## Synaptic Integration


### Overview

**Synaptic integration** is the process by which a neuron combines the many excitatory and inhibitory synaptic inputs it receives, across space and time, into a single output decision: whether, when, and how often to fire action potentials. A typical cortical pyramidal neuron receives on the order of 10³–10⁴ synaptic inputs, yet each unitary input produces only a small postsynaptic potential (often ~0.1–1 mV at the soma). The neuron's output therefore depends on how these small signals are filtered by the cell's passive cable properties, shaped by voltage-gated and ligand-gated conductances in the dendrites, and summed at the **axon initial segment (AIS)**, where spikes are normally initiated.

Integration is not a simple arithmetic sum. Dendrites contain active conductances that can amplify, saturate, or gate inputs, and inhibitory synapses can veto excitation through hyperpolarization or **shunting**. As a result, single neurons perform substantial computation.

**Key Points**

- Postsynaptic potentials (PSPs) are **graded**, **decremental**, and **summable**, in contrast to all-or-none action potentials.
- **Temporal summation** combines inputs that arrive close together in time (limited by the membrane time constant $\tau_m$); **spatial summation** combines inputs at different locations (limited by the length constant $\lambda$).
- **Inhibition** acts through hyperpolarization and through **shunting** (an increase in membrane conductance that reduces the effect of excitation). Its location relative to excitation matters greatly.
- **Dendritic nonlinearities** (NMDA spikes, Ca²⁺ spikes, Na⁺ spikes) allow single dendritic branches to act as semi-independent computational subunits.
- Spike initiation depends on the net depolarization at the AIS reaching threshold, which is itself dynamic.
- Quantitative values are approximate and vary by cell type, species, and temperature.

---

### Prerequisites: Concepts Used Here

- **Postsynaptic potential**: A transient change in membrane potential produced by synaptic receptor activation. An **EPSP** depolarizes (for example, via AMPA/NMDA receptors, $E_{rev} \approx 0$ mV); an **IPSP** hyperpolarizes or shunts (for example, via GABA-A receptors, $E_{rev} \approx E_{Cl}$).
- **Synaptic current**: $I_{syn}(t) = g_{syn}(t)\,(V_m - E_{rev})$.
- **Passive cable properties**: The length constant $\lambda = \sqrt{r_m/r_i}$ (distance over which a steady voltage decays to $1/e$) and the membrane time constant $\tau_m = R_m C_m$.
- **Action potential threshold**: The membrane potential at which inward Na⁺ current exceeds outward current, starting a regenerative spike.

---

### Postsynaptic Potentials as Integrable Signals

| Property | Postsynaptic Potential | Action Potential |
| --- | --- | --- |
| Amplitude | Graded (depends on number of receptors activated) | All-or-none |
| Propagation | Passive, decrementing | Regenerative, non-decrementing |
| Duration | Several ms to hundreds of ms | ~1–2 ms |
| Summation | Yes | No (refractory period) |
| Sign | Excitatory or inhibitory | Always depolarizing spike |
| Location | Dendrites and soma | AIS, axon |

**Typical PSP properties (approximate)**

| Receptor Mediating PSP | Rise Time | Decay Time Constant | Notes |
| --- | --- | --- | --- |
| AMPA | ~0.2–1 ms | ~1–5 ms | Fast EPSP |
| NMDA | ~5–10 ms | ~50–300 ms | Voltage-dependent Mg²⁺ block |
| GABA-A | ~0.5–2 ms | ~5–30 ms | Fast IPSP (or shunt) |
| GABA-B | tens of ms | hundreds of ms to seconds | Slow IPSP via GIRK channels |

The somatic EPSP is usually slower and smaller than the local dendritic EPSP because the dendritic cable acts as a **low-pass filter**: high-frequency components and amplitude are lost with distance.

---

### Passive Cable Properties and Dendritic Filtering

#### Cable Equation

For a passive dendritic cylinder:

$$\lambda^2\frac{\partial^2 V}{\partial x^2} = \tau_m\frac{\partial V}{\partial t} + V, \qquad \lambda = \sqrt{\frac{R_m\,d}{4R_i}}, \quad \tau_m = R_m C_m$$

For a steady voltage $V_0$ at $x = 0$ in a semi-infinite cable, voltage decays as:

$$V(x) = V_0\,e^{-x/\lambda}$$

where $d$ is dendritic diameter, $R_m$ specific membrane resistance, $R_i$ axoplasmic resistivity, and $C_m$ specific membrane capacitance (~1 µF/cm²).

#### Consequences

- **Attenuation with distance**: A distal EPSP is smaller at the soma than at its origin. Steady-state attenuation from dendrite to soma can be large (10-fold or more in long dendrites), and attenuation of fast transients is greater than of slow signals.
- **Slowing and broadening**: Dendritic filtering lengthens the rise time and half-width of PSPs recorded at the soma, which depends on the electrotonic distance of the synapse.
- **Location-dependent efficacy**: Because identical synaptic conductances produce different somatic effects, many neurons compensate by **synaptic scaling**, with distal synapses having larger conductances or more receptors in some cell types [Inference: observed in hippocampal CA1 pyramidal neurons; not universal].
- **Dendritic diameter and branching**: Thicker dendrites have a longer $\lambda$; branch points create impedance mismatches that influence signal transfer.

#### Electrotonic Length

$$L = \frac{\ell}{\lambda}$$

where $\ell$ is the physical length. Neurons with $L \ll 1$ are electrically compact (inputs summed almost equally), whereas neurons with $L > 1$ are electrotonically extensive (inputs located far apart integrate more independently).

**Example**

A dendrite with $R_m = 20{,}000\ \Omega\cdot\text{cm}^2$, $R_i = 100\ \Omega\cdot\text{cm}$, and $d = 2\ \mu\text{m} = 2\times10^{-4}$ cm. Calculate $\lambda$ and the fraction of steady-state voltage remaining 300 µm from the input.

$$\lambda = \sqrt{\frac{20{,}000\times 2\times10^{-4}}{4\times100}} = \sqrt{0.01} = 0.1\ \text{cm} = 1000\ \mu\text{m}$$



$$\frac{V(300\ \mu\text{m})}{V_0} = e^{-300/1000} = e^{-0.3} \approx 0.74$$

**Output**

$\lambda \approx 1$ mm, and 74% of a steady-state voltage remains at 300 µm. This simple model assumes a uniform, semi-infinite, passive cable. Real dendrites taper, branch, have spines, and show high background synaptic conductance (the "high-conductance state"), which can substantially shorten the effective $\lambda$ and $\tau_m$. These values are illustrative only.

---

### Temporal Summation

When successive PSPs arrive before the earlier ones have decayed, the potentials add. The extent of temporal summation depends on $\tau_m$.

For identical PSPs with decay time constant $\tau$ arriving at interval $\Delta t$, with single-PSP peak amplitude $A$, the steady-state peak amplitude in a linear system is approximately:

$$V_{ss} \approx \frac{A}{1 - e^{-\Delta t/\tau}}$$

**Example**

An EPSP of 0.5 mV with $\tau_m = 20$ ms arrives at 100 Hz ($\Delta t = 10$ ms):

$$V_{ss} \approx \frac{0.5}{1 - e^{-10/20}} = \frac{0.5}{1 - 0.607} = \frac{0.5}{0.393} \approx 1.27\ \text{mV}$$

**Output**

Temporal summation builds the potential to ~1.3 mV above rest, an approximately 2.5-fold gain over a single EPSP. At 10 Hz ($\Delta t = 100$ ms), $V_{ss} \approx 0.5/(1 - e^{-5}) \approx 0.50$ mV, so essentially no summation occurs. This shows how a longer $\tau_m$ widens the **integration window**. Real synapses add short-term plasticity (facilitation or depression), which changes $A$ during the train. This calculation assumes linear summation, which holds approximately only for small PSPs.

**Factors that increase temporal summation**

- Larger $\tau_m$ (high input resistance, low background conductance).
- Slow receptor kinetics (NMDA receptors, with decay of tens to hundreds of ms).
- High-frequency presynaptic firing.
- Presynaptic facilitation.

**Factors that limit temporal summation**

- Low $\tau_m$ from open leak and synaptic conductances.
- **Active conductances** such as $I_h$ (HCN channels) and Kv channels, which shorten the effective integration window and speed PSP decay. This is a form of **voltage-dependent shunting** that is more prominent for large depolarizations.

---

### Spatial Summation

Simultaneous PSPs from different synapses add at the soma. In a linear, passive approximation:

$$V_{soma} = \sum_i V_i$$

Two key limits:

1. **Electrotonic attenuation** weakens distal contributions.
2. **Sublinear summation** occurs when two inputs are close together in space: each synaptic conductance reduces the driving force $(V_m - E_{rev})$ for the other, and adds membrane conductance, so the combined response is smaller than the arithmetic sum.

**Sublinear summation example**

Two identical excitatory synapses at the same site each produce 3 mV alone. If together they produce 5 mV, the linearity ratio is $5/6 \approx 0.83$. Spreading them to separate branches typically yields summation closer to linear (~6 mV at the soma), which is one reason spatial distribution of inputs matters.

**Supralinear summation** can occur when clustered inputs activate NMDA receptors or voltage-gated channels (see dendritic nonlinearities).

---

### Synaptic Conductance and Driving Force

Because the effect of a synapse depends on $V_m - E_{rev}$, the same conductance has different effects at different voltages.

$$I_{syn}(t) = g_{syn}(t)\,(V_m - E_{rev})$$

**Excitatory synapses**: $E_{rev} \approx 0$ mV, so at $V_m = -70$ mV the driving force is 70 mV (strong inward current), and decreases as the cell depolarizes toward threshold.

**Inhibitory GABA-A synapses**: $E_{rev} \approx E_{Cl}$ (about −75 to −65 mV in mature neurons), so the driving force is small near rest and increases with depolarization. Inhibition is therefore stronger when the cell is more excited.

#### Steady-State Effect of a Synaptic Conductance

For a neuron with resting leak conductance $g_L$ ($E_L$) and one synaptic conductance $g_s$ ($E_s$), the steady-state membrane potential is:

$$V_{ss} = \frac{g_L E_L + g_s E_s}{g_L + g_s}$$

**Example**

A neuron has $g_L = 10$ nS, $E_L = -70$ mV, and receives an excitatory conductance $g_e = 1$ nS ($E_e = 0$ mV):

$$V_{ss} = \frac{10(-70) + 1(0)}{10 + 1} = \frac{-700}{11} \approx -63.6\ \text{mV}$$

**Output**

Steady-state depolarization of about 6.4 mV. If a GABA-A conductance $g_i = 5$ nS with $E_i = -70$ mV is added at the same time:

$$V_{ss} = \frac{10(-70) + 1(0) + 5(-70)}{10 + 1 + 5} = \frac{-1050}{16} \approx -65.6\ \text{mV}$$

The depolarization is reduced from 6.4 mV to 4.4 mV with no hyperpolarization below rest, because $E_i = E_L$. This is pure **shunting inhibition**: it reduces the effect of excitation by increasing total conductance, even without changing the resting potential. The steady-state model ignores capacitance and dendritic geometry, so it overestimates the effect compared with transient synaptic events [Inference].

---

### Inhibition and Its Computational Roles

#### Mechanisms of Inhibition

| Mechanism | Description |
| --- | --- |
| **Hyperpolarizing inhibition** | $E_{rev}$ is more negative than $V_m$; moves the cell away from threshold |
| **Shunting inhibition** | $E_{rev} \approx V_m$ (or above rest but below threshold); increases conductance, reducing the effect of excitatory currents |
| **Presynaptic inhibition** | Reduces transmitter release (for example, via GABA-B receptors, axo-axonic synapses) |
| **Voltage-dependent inhibition** | $K^+$ conductance activation, such as GIRK channels via GABA-B receptors |

#### Spatial Organization of Inhibition

| Inhibitory Synapse Location | Typical Interneuron | Effect |
| --- | --- | --- |
| **Distal dendrite** | Somatostatin-positive (Martinotti) cells | Local control of dendritic excitation and Ca²⁺ spikes |
| **Proximal dendrite / soma** | Parvalbumin-positive basket cells | Powerful control of firing output and timing |
| **Axon initial segment** | Chandelier (axo-axonic) cells | Veto of spike initiation (although in some conditions the effect can be depolarizing [Unverified/Contested]) |
| **Onto other interneurons (disinhibition)** | VIP-positive cells | Release of pyramidal cells from inhibition |

**On-the-path inhibition**: An inhibitory synapse located between an excitatory input and the soma is more effective at shunting that input than an inhibitory synapse elsewhere, because it sits in the current's path.

#### Feedforward and Feedback Inhibition

```mermaid
flowchart LR
    subgraph Feedforward
        A1[Afferent input] --> B1[Pyramidal cell]
        A1 --> C1[Interneuron]
        C1 -. inhibits .-> B1
    end
    subgraph Feedback
        B2[Pyramidal cell] --> C2[Interneuron]
        C2 -. inhibits .-> B2
    end
```

- **Feedforward inhibition**: The same afferent excites both the principal cell and an interneuron that inhibits it; this shortens the **integration window** for coincident excitation, sharpening temporal precision.
- **Feedback (recurrent) inhibition**: Principal cells excite interneurons that return inhibition, controlling gain and stabilizing activity (for example, gamma oscillations).
- **Lateral inhibition**: Inhibition spreads to neighboring cells, enhancing contrast (for example, in the retina).

#### Excitation–Inhibition Balance

In cortex, excitation and inhibition are generally **co-tuned** and track each other in time. Excitatory and inhibitory conductances during activity are of comparable magnitude, which keeps neurons in a fluctuation-driven regime near threshold, where spike output is sensitive to input correlation and timing [Inference: described for many cortical areas; varies].

---

### Dendritic Integration: Active Nonlinearities

Dendrites contain voltage-gated Na⁺, Ca²⁺, and K⁺ channels and NMDA receptors that make integration nonlinear.

| Nonlinearity | Mechanism | Consequence |
| --- | --- | --- |
| **NMDA spike** | Clustered glutamate release depolarizes a dendritic segment, relieving Mg²⁺ block; regenerative NMDA receptor current (plateau lasting tens to hundreds of ms) | Supralinear summation within a branch; local amplification |
| **Dendritic Na⁺ spike** | Voltage-gated Na⁺ channels in dendrites (brief, fast) | Local or propagating spikes; can boost distal inputs |
| **Dendritic Ca²⁺ spike** | L-, T-, or P/Q-type Ca²⁺ channels (for example, apical tuft of layer 5 pyramidal cells) | Long plateau; can trigger burst firing at the soma |
| **Back-propagating action potential (bAP)** | Somatic/AIS spike invades dendrites (actively and decrementally) | Signals output to dendrites; coincidence with synaptic input triggers plasticity and Ca²⁺ spikes (BAC firing) |
| **$I_h$ (HCN)** | Hyperpolarization-activated cation current, density increasing with distance in some pyramidal dendrites | Normalizes temporal summation across dendritic locations; shortens integration window |
| **A-type K⁺ current (Kv4)** | Rapidly inactivating K⁺ current in dendrites | Limits bAP propagation and local excitability; relieved by depolarization or modulators |
| **Persistent Na⁺ current** | Slowly inactivating Na⁺ channels | Amplifies subthreshold depolarization |

#### Two-Layer and Subunit Models

Because individual dendritic branches can integrate inputs nonlinearly, a neuron can be modeled as a **two-layer network**: each branch applies a sigmoidal nonlinearity to its summed synaptic inputs, and the soma sums branch outputs (Poirazi, Brannon, and Mel, 2003; Polsky, Mel, and Schiller, 2004). In this view, the number of independently computing subunits is large, and a single neuron has computational power beyond a simple "weighted sum and threshold" unit [Inference: the framework is a model-based interpretation supported by experiments in several cell types].

A simple abstraction of the two-layer model:

$$V_{out} = f\!\left(\sum_{b=1}^{B} \sigma\!\left(\sum_{i \in b} w_i x_i\right)\right)$$

where $x_i$ are inputs, $w_i$ synaptic weights, $b$ indexes dendritic branches, $\sigma$ is a branch-level nonlinearity (for example, sigmoid from NMDA spikes), and $f$ is the somatic spike threshold nonlinearity.

**Clustered versus distributed input**

Inputs clustered on the same branch generate NMDA spikes and add supralinearly, whereas dispersed inputs add nearly linearly. Thus, **where** inputs land can matter as much as how many arrive [Inference: ongoing research on the extent of clustering in vivo].

#### Coincidence Detection

- **Temporal**: Short $\tau_m$ and feedforward inhibition make neurons sensitive to near-simultaneous inputs (for example, auditory brainstem neurons for sound localization, with integration windows under ~1 ms).
- **Pre–post coincidence**: NMDA receptors detect simultaneous presynaptic glutamate release and postsynaptic depolarization (bAP).
- **BAC firing**: In layer 5 pyramidal neurons, a bAP coinciding with distal tuft input triggers a dendritic Ca²⁺ spike and burst output.

---

### Spike Initiation at the Axon Initial Segment

- The AIS (~20–60 µm) contains a high density of Nav1.6 and Nav1.2 channels (anchored by ankyrin-G), giving it the **lowest threshold** in the neuron.
- The somatic EPSP/IPSP sum is integrated into **current flow** into the AIS; spikes arise when net depolarization reaches threshold (roughly −55 to −45 mV, depending on the cell and recent history).
- **Threshold is dynamic**: Na⁺ channel inactivation, Kv1/Kv7 conductances, and rate of depolarization all shift it. Faster depolarizing inputs trigger spikes at lower thresholds than slow ramps (**accommodation**).
- The AIS can show **plasticity**: its length and position shift with chronic activity changes, adjusting excitability [Inference: shown in several cell types].

```mermaid
flowchart TD
    A[Dendritic synaptic inputs<br/>EPSPs and IPSPs] --> B[Local dendritic processing<br/>filtering and nonlinearities]
    B --> C[Propagation to soma<br/>attenuation and slowing]
    C --> D[Summation at soma and AIS]
    D --> E{Threshold reached?}
    E -- Yes --> F[Action potential initiation<br/>and bAP into dendrites]
    E -- No --> G[Decay back to rest]
    F --> H[Output to axon and terminals]
```

---

### Input–Output Functions and Gain Control

The relationship between input and firing rate (**f–I curve**) describes the neuron's output transformation.

| Concept | Description |
| --- | --- |
| **Threshold** | Minimum input to evoke firing |
| **Gain** | Slope of the f–I curve |
| **Additive (shift) modulation** | Excitatory or inhibitory current shifts the curve laterally |
| **Multiplicative modulation** | Changes the slope; commonly attributed to noisy, high-conductance conditions or shunting inhibition in some preparations [Inference: effect depends on the experimental paradigm] |
| **Adaptation** | Spike-frequency adaptation (M-current, Ca²⁺-activated K⁺, Na⁺ inactivation) lowers firing rate over time |

Background synaptic activity (**synaptic noise**) increases membrane conductance, shortens $\tau_m$, and linearizes the f–I curve, which can enhance sensitivity to small inputs and speed responses (**stochastic resonance**-like effects, see [Inference]).

**Integrate-and-fire abstraction** of subthreshold integration:

$$\tau_m\frac{dV}{dt} = -(V - V_{rest}) + R_{in}\,I_{syn}(t)$$

with a spike and reset when $V$ reaches threshold $V_{th}$. In the leaky integrate-and-fire (LIF) model, the neuron's membrane acts as a **leaky integrator**: inputs are summed, but the memory of past inputs decays with $\tau_m$.

---

### Neuromodulation of Integration

| Modulator | Receptor | Effect on Integration |
| --- | --- | --- |
| Acetylcholine | M1 (Gq) | Closes KCNQ (M-current), increasing excitability, reducing adaptation |
| Norepinephrine | β (Gs), α2 (Gi/o) | Modulates $I_h$, Ca²⁺ channels, gain |
| Dopamine | D1 (Gs), D2 (Gi/o) | Modulates NMDA, Na⁺ and K⁺ channels, and dendritic excitability; context-dependent |
| Serotonin | 5-HT₁A, 5-HT₂A | Hyperpolarization (GIRK) or depolarization depending on subtype |
| Endocannabinoids | CB1 | Retrograde suppression of release |
| Adenosine | A1 | Inhibits release and opens K⁺ channels |

Neuromodulators therefore reconfigure the same synaptic input pattern into different outputs depending on behavioral state (for example, arousal, attention).

---

### Integration in Specific Neurons

| Neuron | Integration Features |
| --- | --- |
| **Spinal motor neuron** | Large soma and extensive dendrites; integrates thousands of inputs; **size principle** (small motor neurons with higher input resistance fire first at low input) |
| **Layer 5 cortical pyramidal neuron** | Apical tuft with Ca²⁺ spikes; BAC firing; two-zone integration (basal/proximal versus distal tuft) |
| **CA1 pyramidal neuron** | Distance-dependent $I_h$ and synaptic scaling; NMDA spikes in thin oblique dendrites |
| **Purkinje cell** | Extensively branched flat dendrites with ~100,000+ parallel fiber synapses; Ca²⁺ spikes; climbing fiber complex spikes; powerful inhibition from stellate and basket cells |
| **Auditory brainstem neurons (MSO)** | Very short $\tau_m$ (Kv1, $I_h$), sub-millisecond coincidence detection; inhibition tunes interaural time difference |
| **Retinal ganglion cell** | Integrates bipolar (excitatory) and amacrine (inhibitory) input; direction selectivity from asymmetric inhibition |
| **Fast-spiking interneuron** | Fast AMPA kinetics, Kv3 channels, narrow integration window; high-frequency, precise firing |

---

### Worked Problems

**Example 1: Will the neuron fire? (linear summation)**

A neuron rests at −70 mV with threshold at −55 mV (15 mV to depolarize). Over a short window it receives 25 EPSPs of 0.8 mV each and 6 IPSPs of −1.0 mV each, all at sites with comparable electrotonic distance. Assuming linear summation:

$$\Delta V = 25(0.8) + 6(-1.0) = 20 - 6 = 14\ \text{mV}$$



$$V = -70 + 14 = -56\ \text{mV}$$

**Output**

The cell reaches −56 mV, 1 mV short of threshold, so it does not fire. One more EPSP (0.8 mV) would still leave it just below threshold at −55.2 mV, and two would cross it. In a real neuron, sublinear summation would make the actual depolarization smaller, while NMDA-spike amplification in clustered inputs could make it larger [Inference]. Threshold is also not perfectly fixed.

**Example 2: Effect of $\tau_m$ on the integration window**

Two neurons receive identical EPSP trains (0.4 mV, 5 ms spacing). Neuron A has $\tau_m = 5$ ms and neuron B has $\tau_m = 25$ ms.

$$V_{ss,A} \approx \frac{0.4}{1 - e^{-5/5}} = \frac{0.4}{0.632} \approx 0.63\ \text{mV}$$



$$V_{ss,B} \approx \frac{0.4}{1 - e^{-5/25}} = \frac{0.4}{0.181} \approx 2.2\ \text{mV}$$

**Output**

Neuron B integrates over a longer window and accumulates ~3.5 times more depolarization than A from the same input. Neuron A is a better coincidence detector (needs near-simultaneous inputs), while neuron B functions as an integrator.

**Example 3: Simulating shunting inhibition**

```python
import numpy as np
import matplotlib.pyplot as plt

# Single-compartment conductance-based neuron with excitatory and inhibitory synapses
C_m = 200.0        # pF
g_L = 10.0         # nS
E_L, E_e, E_i = -70.0, 0.0, -70.0   # mV (E_i = E_L gives pure shunting)
dt, T = 0.05, 200.0                  # ms
t = np.arange(0, T, dt)

def syn_g(t, onset, gmax, tau_r, tau_d):
    s = np.clip(t - onset, 0, None)
    g = np.exp(-s / tau_d) - np.exp(-s / tau_r)
    g[t < onset] = 0
    return gmax * g / (np.max(g) if np.max(g) > 0 else 1)

def simulate(use_inhibition):
    g_e = syn_g(t, 50, 3.0, 0.5, 5.0)           # nS, AMPA-like
    g_i = syn_g(t, 50, 15.0, 1.0, 10.0) if use_inhibition else np.zeros_like(t)
    V = np.full_like(t, E_L)
    for k in range(1, len(t)):
        I = g_L*(V[k-1]-E_L) + g_e[k]*(V[k-1]-E_e) + g_i[k]*(V[k-1]-E_i)  # pA (nS*mV)
        V[k] = V[k-1] + dt * (-I) / C_m * 1.0
    return V

V_ctrl = simulate(False)
V_inh  = simulate(True)
plt.plot(t, V_ctrl, label="EPSP alone")
plt.plot(t, V_inh, label="EPSP + shunting inhibition")
plt.xlabel("Time (ms)"); plt.ylabel("Vm (mV)"); plt.legend()
plt.title("Shunting inhibition reduces EPSP without hyperpolarizing")
plt.show()
```

**Output**

The control trace shows an EPSP of a few mV. With the added GABA-A conductance (reversal equal to rest), the baseline does not move, but the EPSP peak is substantially reduced because the extra conductance shunts the excitatory current. Exact amplitudes depend on the parameters chosen here, which are illustrative. Forward Euler integration is adequate for this small step but is a simple approximation.

---

### Diagram: Synaptic Integration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 460" width="860" height="460" font-family="sans-serif" font-size="12">

<title>Synaptic Integration at a Neuron (svg_diagram)</title>

<rect width="860" height="460" fill="white" />

<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold">Synaptic Integration at a Neuron (svg_diagram)</text>



<g stroke="`#2b6cb0`" stroke-width="4" fill="none" stroke-linecap="round">

<path d="M300 230 L200 170 L120 110" />

<path d="M200 170 L120 190" />

<path d="M300 250 L210 310 L130 360" />

<path d="M210 310 L120 290" />

</g>



<ellipse cx="350" cy="240" rx="55" ry="45" fill="`#bee3f8`" stroke="`#2b6cb0`" stroke-width="2" />

<text x="350" y="244" text-anchor="middle">Soma</text>



<path d="M400 232 L440 238 L440 242 L400 248 Z" fill="`#fbd38d`" stroke="`#c05621`" />

<line x1="440" y1="240" x2="760" y2="240" stroke="`#c05621`" stroke-width="4" />

<text x="470" y="225" font-size="11">AIS: spike initiation</text>

<text x="620" y="225" font-size="11">Axon: spike conduction</text>



<g fill="`#e53e3e`">

<circle cx="120" cy="110" r="9" />

<circle cx="120" cy="190" r="9" />

<circle cx="130" cy="360" r="9" />

</g>

<text x="120" y="90" text-anchor="middle" fill="`#9b2c2c`" font-size="11">Excitatory (EPSP)</text>



<g fill="`#2f855a`">

<circle cx="260" cy="206" r="9" />

<circle cx="395" cy="222" r="9" />

</g>

<text x="250" y="190" text-anchor="middle" fill="`#276749`" font-size="11">Inhibitory (dendrite)</text>

<text x="395" y="205" text-anchor="middle" fill="`#276749`" font-size="11">Inhibitory (soma/AIS)</text>



<g fill="none" stroke="`#e53e3e`" stroke-width="2">

<path d="M60 420 L90 420 C100 420 105 400 115 395 C130 392 140 410 160 418 L200 420" />

</g>

<text x="130" y="440" text-anchor="middle" font-size="11">Local EPSP</text>

<g fill="none" stroke="`#e53e3e`" stroke-width="2">

<path d="M260 420 L290 420 C305 420 312 410 325 408 C345 407 360 416 385 419 L420 420" />

</g>

<text x="340" y="440" text-anchor="middle" font-size="11">Attenuated, slowed EPSP at soma</text>



<g fill="none" stroke="`#2b6cb0`" stroke-width="2">

<path d="M500 420 L530 420 C545 415 555 400 575 390 C600 380 620 385 650 405 L700 420" />

</g>

<text x="600" y="440" text-anchor="middle" font-size="11">Summed potential at AIS vs. threshold</text>

<line x1="500" y1="392" x2="700" y2="392" stroke="`#a0aec0`" stroke-dasharray="4,3" />

<text x="705" y="396" font-size="11" fill="`#4a5568`">Threshold</text>



<g stroke="black" stroke-width="1.5" fill="none">

<path d="M200 100 L200 80" />

</g>

<text x="430" y="70" text-anchor="middle" font-size="11">Inputs are filtered by the dendritic cable, combined in space and time, and compared with threshold at the AIS</text>

</svg>

---

### Clinical and Pathological Relevance

| Condition | Integration Defect |
| --- | --- |
| **Epilepsy** | Imbalance of excitation and inhibition; loss of interneuron function (for example, *SCN1A* loss of function in Dravet syndrome); altered Cl⁻ homeostasis (KCC2 downregulation) turning inhibition into depolarization |
| **Autism spectrum disorder / intellectual disability** | Altered synaptic gene function (*SHANK3*, *NLGN*, *FMR1*) and E/I balance; changes in dendritic spine morphology and integration [Inference: mechanisms vary] |
| **Fragile X syndrome** | Altered dendritic ion channel and spine properties (loss of FMRP) |
| **Schizophrenia** | NMDA receptor hypofunction and reduced parvalbumin interneuron function (disrupted gamma synchrony) [Inference: hypotheses] |
| **Alzheimer's disease** | Early dendritic spine loss; altered excitability and synaptic integration |
| **Anesthesia** | Enhanced GABA-A inhibition and suppressed dendritic integration in cortical layer 5 neurons [Inference: active research] |
| **Neuropathic pain** | Loss of inhibition (KCC2 downregulation in spinal dorsal horn), altered gain |
| **Stroke / excitotoxicity** | Excessive NMDA-mediated depolarization |

Presentations and mechanisms vary between individuals.

---

### Experimental Methods

| Method | Purpose |
| --- | --- |
| Whole-cell patch clamp (current clamp and voltage clamp) | Measure PSPs, PSCs, threshold, and input resistance |
| Dendritic patch recordings (for example, from apical dendrites) | Measure bAPs, dendritic spikes, local PSPs |
| Two-photon glutamate uncaging | Activate individual spines or clusters with sub-micrometer precision |
| Two-photon Ca²⁺ and voltage imaging | Map dendritic activity and synaptic inputs in vitro and in vivo |
| Dynamic clamp | Inject artificial conductances in real time to test integration |
| Optogenetics | Activate defined excitatory or inhibitory populations |
| In vivo whole-cell recordings | Measure E/I conductances during sensory stimulation |
| Compartmental modeling (NEURON, Brian2) | Simulate integration in reconstructed morphologies |
| Electron microscopy reconstruction (connectomics) | Map synapse location and number on dendrites |

---

### Common Misconceptions

- **"Neurons simply add up inputs and fire at threshold."** Dendrites filter, amplify, and gate inputs nonlinearly; the "weighted sum and threshold" model is a first approximation.
- **"Inhibition always hyperpolarizes."** Shunting inhibition can leave $V_m$ unchanged (or even depolarize slightly) while still reducing excitation.
- **"All synapses of equal strength contribute equally."** Location, local dendritic properties, and neighboring inputs strongly alter efficacy.
- **"Spatial and temporal summation are separate processes."** They interact: the same neuron simultaneously integrates across space and time, and the filters are linked through the cable equation.
- **"Spikes start at the soma."** They typically start at the AIS.
- **"Dendrites are passive wires."** Active conductances enable local spikes, amplification, and plasticity-relevant signals.
- **"A single EPSP triggers an action potential."** Except at specialized synapses (for example, the calyx of Held or neuromuscular junction), many coincident inputs are usually needed.
- **"Integration time window is fixed."** It shifts with background activity, neuromodulation, and cell state (the high-conductance state shortens it).

---

**Conclusion**

Synaptic integration transforms thousands of small, graded excitatory and inhibitory inputs into a firing decision at the axon initial segment. Passive cable properties set the baseline filtering and attenuation, while temporal and spatial summation, shunting and hyperpolarizing inhibition, neuromodulation, and active dendritic conductances (NMDA, Ca²⁺, Na⁺, $I_h$, Kv) refine and sometimes amplify signals nonlinearly. Dendritic branches act as semi-independent computational subunits, and the spatial arrangement of excitation and inhibition shapes the output. Disruptions in excitation–inhibition balance or dendritic function underlie epilepsy, neurodevelopmental and psychiatric disorders, and neurodegeneration.

**Related Topics**

- Excitatory and inhibitory postsynaptic potentials
- Cable theory and dendritic filtering
- Dendritic spikes and active dendrites
- Shunting inhibition and interneuron diversity
- Axon initial segment and spike threshold
- Excitation–inhibition balance
- Synaptic plasticity (LTP, LTD, STDP) and dendritic Ca²⁺
- Neuromodulation of neuronal excitability
- Compartmental modeling and leaky integrate-and-fire neurons
- Neural coding and population dynamics
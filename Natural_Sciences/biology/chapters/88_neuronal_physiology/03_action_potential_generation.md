## Action Potential Generation

### Overview

The action potential is a rapid, stereotyped, all-or-none reversal and restoration of membrane potential that serves as the fundamental unit of long-distance electrical signaling in neurons and other excitable cells. It arises from the sequential, voltage-dependent opening and closing of specific ion channels — chiefly voltage-gated $\text{Na}^+$ and $\text{K}^+$ channels — and propagates without decrement along the axon, in contrast to the graded, decremental potentials generated at synapses.

### Prerequisite Concept: Resting State

At rest (approximately -70 mV in a typical neuron), voltage-gated $\text{Na}^+$ and $\text{K}^+$ channels are closed, and membrane potential is dominated by passive $\text{K}^+$ leak conductance, as established by the Nernst/GHK relationships governing the resting membrane potential. The action potential departs from, and ultimately returns to, this baseline state.

### Phase 1: Depolarization to Threshold

A sufficiently large **depolarizing stimulus** (typically summed excitatory postsynaptic potentials reaching the axon hillock) must bring the membrane potential to **threshold** (typically around -55 mV in mammalian neurons) to trigger a regenerative response. Subthreshold depolarizations produce only graded, decremental changes that do not propagate.

### Phase 2: Rapid Depolarization (Rising Phase)

At threshold, **voltage-gated $\text{Na}^+$ channels** begin to open. Each channel has two gates: a fast-acting **activation gate** (opens on depolarization) and a slower **inactivation gate** (closes with a delay following depolarization). Because $\text{Na}^+$ channel opening itself causes further depolarization (as $\text{Na}^+$ flows down its steep inward electrochemical gradient, $E_{Na^+} \approx +60$ mV), this creates a **positive feedback loop**: depolarization → more $\text{Na}^+$ channels open → more $\text{Na}^+$ influx → more depolarization. This regenerative cycle drives the membrane potential rapidly toward $E_{Na^+}$, producing the sharp upstroke and overshoot (into positive voltage territory, typically peaking around +30 to +40 mV) characteristic of the action potential.

$$\text{Depolarization} \rightarrow \uparrow P_{Na^+} \rightarrow \text{Na}^+ \text{ influx} \rightarrow \text{further depolarization (positive feedback)}$$

### Phase 3: Repolarization (Falling Phase)

Two simultaneous processes terminate the rising phase and drive repolarization:

1. **$\text{Na}^+$ channel inactivation**: The slower inactivation gate closes (a time-dependent process independent of further voltage change once triggered), rapidly reducing $\text{Na}^+$ permeability despite the membrane still being depolarized.
2. **Delayed $\text{K}^+$ channel opening**: **Voltage-gated $\text{K}^+$ channels**, which open more slowly than $\text{Na}^+$ channels in response to depolarization, become significantly active around the peak of the action potential, increasing $\text{K}^+$ efflux (down its outward electrochemical gradient, $E_{K^+} \approx -90$ mV) and driving the membrane potential back toward, and ultimately past, the resting potential.

### Phase 4: Afterhyperpolarization (Undershoot)

Because voltage-gated $\text{K}^+$ channels close more slowly than they opened (a general property of their gating kinetics) and remain open somewhat after the membrane has returned to resting potential, $\text{K}^+$ efflux transiently continues, driving the membrane potential briefly below the normal resting value (closer to $E_{K^+}$) before $\text{K}^+$ channels fully close and the resting potential is re-established.

### Refractory Periods

**Absolute refractory period**: For a brief interval following an action potential (corresponding roughly to the period when $\text{Na}^+$ channels remain inactivated), no stimulus, regardless of magnitude, can trigger a second action potential, since inactivated $\text{Na}^+$ channels cannot be reopened by depolarization until they first return to the closed (resting, activatable) state via repolarization.

**Relative refractory period**: Following the absolute refractory period, as $\text{Na}^+$ channels progressively recover from inactivation and $\text{K}^+$ channels remain partially open (producing afterhyperpolarization), a stronger-than-normal stimulus is required to reach threshold and trigger another action potential.

**Functional significance**: Refractory periods enforce unidirectional propagation (preventing the action potential from reversing back toward already-depolarized/recently-fired membrane) and set an upper limit on neuronal firing frequency.

### All-or-None Principle and Signal Coding

Once threshold is reached, the action potential's amplitude and waveform are essentially fixed (determined by channel properties and ion gradients, not by stimulus strength) — this is the **all-or-none principle**. Consequently, information about stimulus intensity is encoded not in action potential amplitude but in **firing frequency** (rate coding) and, in some systems, in the precise timing pattern of action potentials (temporal coding).

### Propagation Along the Axon

**Local current spread**: Depolarization at one point on the membrane causes local current to flow passively to adjacent membrane regions (via the axon's cytoplasmic resistance), depolarizing the neighboring segment toward threshold and triggering a new, full-amplitude action potential there — this **regenerative, self-propagating** process ensures the action potential travels without decrement, unlike passively-spreading graded potentials.

**Unmyelinated axons**: Continuous conduction, with the action potential regenerated at every adjacent patch of membrane sequentially along the axon.

**Myelinated axons**: **Saltatory conduction** — myelin segments (internodes) have very low $\text{Na}^+$ channel density and high membrane resistance/low capacitance, so the action potential effectively "jumps" from one node of Ranvier (where $\text{Na}^+$ channels are densely concentrated) to the next, substantially increasing conduction velocity while reducing metabolic cost (ion pumping is required only at the nodes).

### Comparative Table: Channel States During the Action Potential

| Phase | Na+ Channel State | K+ Channel State | Membrane Potential Trend |
| --- | --- | --- | --- |
| Resting | Closed | Closed (leak channels dominate) | ~-70 mV, stable |
| Threshold reached | Beginning to open (activation) | Closed | Rapid depolarization begins |
| Rising phase (peak) | Open (fully activated) | Beginning to open | Rapid depolarization to ~+30 mV |
| Falling phase | Inactivated | Open | Repolarization |
| Afterhyperpolarization | Inactivated → recovering to closed | Still open (slow to close) | Below resting potential |
| Return to rest | Closed (recovered) | Closed | ~-70 mV, stable |

### Diagram: Action Potential Waveform and Channel Dynamics (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 500">
<text x="420" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Action Potential Phases (svg_diagram)</text>

<line x1="80" y1="400" x2="780" y2="400" stroke="#374151" stroke-width="1.5" />
<line x1="80" y1="80" x2="80" y2="400" stroke="#374151" stroke-width="1.5" />
<text x="420" y="440" text-anchor="middle" font-size="11" fill="#374151">Time →</text>
<text x="35" y="240" text-anchor="middle" font-size="11" fill="#374151" transform="rotate(-90 35 240)">Membrane potential (mV)</text>

<line x1="80" y1="300" x2="780" y2="300" stroke="#9ca3af" stroke-dasharray="3,3" />
<text x="60" y="304" text-anchor="end" font-size="9" fill="#6b7280">-70</text>
<line x1="80" y1="270" x2="780" y2="270" stroke="#fca5a5" stroke-dasharray="3,3" />
<text x="60" y="274" text-anchor="end" font-size="9" fill="#dc2626">-55 (threshold)</text>


<path d="M 100 300 L 200 300 L 260 130 L 300 300 L 340 330 L 420 300" fill="none" stroke="`#111827`" stroke-width="2.5" />



<text x="150" y="290" text-anchor="middle" font-size="9" fill="`#374151`">Resting</text>

<text x="230" y="150" text-anchor="middle" font-size="9" fill="`#dc2626`">Rising phase</text>

<text x="230" y="165" text-anchor="middle" font-size="9" fill="`#dc2626`">(Na+ influx)</text>

<text x="320" y="290" text-anchor="middle" font-size="9" fill="`#2563eb`">Falling phase</text>

<text x="320" y="303" text-anchor="middle" font-size="9" fill="`#2563eb`">(K+ efflux)</text>

<text x="360" y="345" text-anchor="middle" font-size="9" fill="`#16a34a`">Afterhyper-</text>

<text x="360" y="358" text-anchor="middle" font-size="9" fill="`#16a34a`">polarization</text>


<rect x="260" y="410" width="60" height="15" fill="#fee2e2" stroke="#dc2626" stroke-width="1" />
<text x="290" y="440" text-anchor="middle" font-size="8" fill="#7f1d1d">Absolute</text>
<text x="290" y="452" text-anchor="middle" font-size="8" fill="#7f1d1d">refractory</text>
<rect x="320" y="410" width="80" height="15" fill="#fef3c7" stroke="#d97706" stroke-width="1" />
<text x="360" y="440" text-anchor="middle" font-size="8" fill="#78350f">Relative</text>
<text x="360" y="452" text-anchor="middle" font-size="8" fill="#78350f">refractory</text>
<rect x="470" y="90" width="300" height="280" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="620" y="113" text-anchor="middle" font-size="11" font-weight="bold" fill="#374151">Channel States</text>
<text x="620" y="138" text-anchor="middle" font-size="9" fill="#374151">Rising phase: Na+ channels OPEN</text>
<text x="620" y="155" text-anchor="middle" font-size="9" fill="#374151">(fast activation gate)</text>
<text x="620" y="180" text-anchor="middle" font-size="9" fill="#374151">Peak: Na+ INACTIVATING,</text>
<text x="620" y="197" text-anchor="middle" font-size="9" fill="#374151">K+ channels beginning to open</text>
<text x="620" y="222" text-anchor="middle" font-size="9" fill="#374151">Falling phase: Na+ INACTIVATED,</text>
<text x="620" y="239" text-anchor="middle" font-size="9" fill="#374151">K+ channels OPEN</text>
<text x="620" y="264" text-anchor="middle" font-size="9" fill="#374151">Undershoot: K+ channels slowly</text>
<text x="620" y="281" text-anchor="middle" font-size="9" fill="#374151">closing, Na+ recovering to closed</text>
<text x="620" y="310" text-anchor="middle" font-size="9" fill="#374151">Positive feedback loop: depolarization</text>
<text x="620" y="327" text-anchor="middle" font-size="9" fill="#374151">-&gt; more Na+ channels open -&gt; more</text>
<text x="620" y="344" text-anchor="middle" font-size="9" fill="#374151">depolarization (drives rising phase)</text>
</svg>

### Generation and Propagation Logic

```mermaid
flowchart TD
    A[Depolarizing stimulus reaches axon hillock] --> B{Threshold reached, approx -55 mV?}
    B -->|No| C[Subthreshold graded potential - decays, no propagation]
    B -->|Yes| D[Voltage-gated Na+ channels open - activation gate]
    D --> E[Na+ influx - positive feedback depolarization]
    E --> F[Peak approx +30 mV]
    F --> G[Na+ channel inactivation gate closes]
    F --> H[Voltage-gated K+ channels open - delayed]
    G --> I[Repolarization - K+ efflux dominates]
    H --> I
    I --> J[Afterhyperpolarization - K+ channels slow to close]
    J --> K[Return to resting potential]
    E --> L[Local current spreads to adjacent membrane]
    L --> M[Adjacent Na+ channels reach threshold - new full-amplitude AP]
    M --> N{Myelinated axon?}
    N -->|Yes| O[Saltatory conduction: jumps node to node]
    N -->|No| P[Continuous conduction along membrane]
```

**Key Points**

- The action potential's rising phase is a regenerative positive feedback loop between depolarization and $\text{Na}^+$ channel opening; the falling phase results from the combination of time-dependent $\text{Na}^+$ channel inactivation and delayed $\text{K}^+$ channel opening.
- The all-or-none principle means stimulus intensity is encoded in firing frequency, not action potential amplitude.
- The absolute refractory period (due to $\text{Na}^+$ channel inactivation) enforces unidirectional propagation and caps maximum firing rate; the relative refractory period (due to residual $\text{K}^+$ channel opening and partial $\text{Na}^+$ channel recovery) requires a stronger stimulus to trigger a subsequent action potential.
- Local current spread to adjacent membrane, triggering new full-amplitude action potentials at each successive point, is what makes propagation non-decremental, in contrast to the passive, decremental spread of graded potentials.

**Related Topics**

- Resting Membrane Potential
- Neuron Structure and Glia
- Synaptic Transmission and Neurotransmitter Release
- Voltage-Gated Ion Channel Structure and Kinetics
- Local Anesthetic Mechanisms (Na+ Channel Blockade)
- Cardiac Action Potentials (Comparative Ion Channel Physiology)
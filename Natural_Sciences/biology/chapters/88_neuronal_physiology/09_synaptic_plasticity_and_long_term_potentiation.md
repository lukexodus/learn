## Synaptic Plasticity and Long-Term Potentiation


### Overview

Synaptic plasticity refers to the activity-dependent modification of synaptic strength — the ability of a synapse to become more or less effective at transmitting signals based on the history of its recent activity. Long-term potentiation (LTP) is the best-characterized form of long-lasting synaptic strengthening and is widely used as a cellular model for learning and memory, particularly in the hippocampus.

### Taxonomy of Synaptic Plasticity

| Type | Timescale | Mechanism Class |
| --- | --- | --- |
| Facilitation | Milliseconds–seconds | Residual presynaptic Ca²⁺ |
| Augmentation | Seconds–tens of seconds | Presynaptic Ca²⁺ accumulation |
| Post-tetanic potentiation | Tens of seconds–minutes | Prolonged presynaptic Ca²⁺ elevation |
| Short-term depression | Milliseconds–seconds | Vesicle pool depletion |
| Long-term potentiation (LTP) | Hours–lifetime | Postsynaptic receptor trafficking, gene transcription |
| Long-term depression (LTD) | Hours–lifetime | Postsynaptic receptor internalization |

Short-term forms are generally attributed to presynaptic mechanisms (residual calcium affecting vesicle release probability), while long-term forms involve both presynaptic and, predominantly, postsynaptic structural and molecular changes.

### NMDA-Receptor-Dependent LTP: Induction

**Key Points**

- The most extensively studied form of LTP, occurring at Schaffer collateral–CA1 synapses in the hippocampus.
- Requires **coincidence detection**: presynaptic glutamate release must occur together with sufficient postsynaptic depolarization.
- The NMDA receptor serves as the molecular coincidence detector because its channel pore is blocked by extracellular Mg²⁺ at resting potential; only simultaneous glutamate binding and depolarization (e.g., from strong or repetitive AMPA-receptor-mediated activity) relieves this block.

**Mechanistic sequence**:

1. High-frequency presynaptic stimulation (classically, tetanic stimulation) releases glutamate onto both AMPA and NMDA receptors.
2. Summed AMPA-receptor-mediated depolarization relieves the Mg²⁺ block on NMDA receptors.
3. NMDA receptors, now conducting, allow substantial Ca²⁺ influx into the postsynaptic spine.
4. Elevated intracellular Ca²⁺ activates calcium/calmodulin-dependent protein kinase II (CaMKII) and related kinases (PKC, PKA).

### LTP Expression Mechanisms

**Key Points**

- **AMPA receptor trafficking**: Activated CaMKII phosphorylates existing AMPA receptors (increasing single-channel conductance) and promotes insertion of additional AMPA receptors into the postsynaptic density from intracellular vesicle pools, increasing synaptic strength.
- **Structural remodeling**: Dendritic spines can enlarge and the postsynaptic density can reorganize, consistent with a stable increase in synaptic efficacy.
- **Presynaptic contribution**: Some LTP protocols also implicate increased presynaptic neurotransmitter release probability, potentially mediated by retrograde signaling (e.g., nitric oxide) from postsynaptic to presynaptic terminal. [Inference: the relative contribution of pre- versus postsynaptic expression mechanisms varies by synapse type, developmental stage, and induction protocol, and is not fully resolved for all LTP forms.]

### Early-Phase vs. Late-Phase LTP

| Phase | Duration | Dependence |
| --- | --- | --- |
| Early-phase LTP (E-LTP) | ~1–3 hours | Post-translational modification of existing proteins (kinase activity, receptor trafficking); protein-synthesis independent |
| Late-phase LTP (L-LTP) | Hours to persistent | Requires new gene transcription and protein synthesis; involves CREB-mediated transcription |

Late-phase LTP is generally understood to require activation of the transcription factor CREB (cAMP response element-binding protein) downstream of PKA and MAPK signaling, driving expression of plasticity-related proteins necessary for maintaining synaptic changes beyond the window sustainable by existing protein pools.

### Synaptic Tagging and Capture

A proposed mechanism explaining how synapse-specific plasticity can persist despite gene transcription occurring at the cell-wide (nuclear) level: a brief tetanus sets a transient molecular "tag" at the activated synapse, marking it to capture plasticity-related proteins synthesized following any strong stimulation event elsewhere in the same neuron, allowing weakly stimulated synapses to be converted from early- to late-phase LTP if tagged near in time to a strong stimulation event. [Inference: synaptic tagging and capture is a well-supported experimental model but the precise molecular identity of the "tag" remains an active area of investigation.]

### Long-Term Depression (LTD) as a Complementary Process

**Key Points**

- NMDA-receptor-dependent LTD typically results from prolonged, low-frequency stimulation producing a smaller, more sustained rise in postsynaptic Ca²⁺ than LTP-inducing stimulation.
- Lower Ca²⁺ levels preferentially activate protein phosphatases (e.g., calcineurin, PP1) over kinases, leading to AMPA receptor dephosphorylation and internalization (endocytosis) rather than insertion.
- The **BCM theory** (Bienstock-Cooper-Munro) provides a sliding-threshold framework in which the same synaptic input can induce either LTP or LTD depending on postsynaptic activity level relative to a modification threshold, which itself adjusts based on recent average activity — a homeostatic mechanism preventing runaway potentiation.

### Spike-Timing-Dependent Plasticity (STDP)

A refinement of Hebbian plasticity incorporating precise millisecond-scale timing between pre- and postsynaptic spikes:

- If the presynaptic spike precedes the postsynaptic spike by a short interval (classically within ~20 ms), the synapse is potentiated (causal ordering).
- If the postsynaptic spike precedes the presynaptic spike, the synapse is depressed (acausal ordering).

This timing-dependent asymmetric learning rule is often summarized by an exponential STDP window function:

$$\Delta w=\begin{cases}A_+e^{-\Delta t/\tau_+}&\Delta t>0\\-A_-e^{\Delta t/\tau_-}&\Delta t<0\end{cases}$$

where $\Delta t=t_{post}-t_{pre}$, and $A_+$, $A_-$, $\tau_+$, $\tau_-$ are empirically fit amplitude and time-constant parameters. [Inference: exact parameter values and even the qualitative shape of the STDP window vary considerably across synapse types and brain regions and should not be treated as universal constants.]

### Hebbian Principle

The conceptual foundation underlying LTP is frequently summarized by Hebb's postulate: cells that fire together, wire together — meaning synapses are strengthened when presynaptic activity reliably contributes to postsynaptic firing, formalized in NMDA-receptor-dependent LTP through the coincidence-detection mechanism described above.

### Diagram: LTP Induction and Expression Pathway

```mermaid
flowchart TD
    A[High-Frequency Presynaptic Stimulation] --> B[Glutamate Release]
    B --> C[AMPA Receptor Activation - Depolarization]
    C --> D[Mg2+ Block Relieved on NMDA Receptor]
    B --> D
    D --> E[Ca2+ Influx Through NMDA Receptor]
    E --> F[CaMKII / PKC / PKA Activation]
    F --> G[AMPA Receptor Phosphorylation]
    F --> H[AMPA Receptor Insertion into Postsynaptic Density]
    F --> I[Signaling to Nucleus - MAPK/CREB]
    I --> J[Gene Transcription - Late-Phase LTP]
    G --> K[Early-Phase LTP - Increased Synaptic Strength]
    H --> K
    J --> L[Persistent Structural and Functional Change]
```

### Worked Example

**Scenario**: A Schaffer collateral synapse onto a CA1 pyramidal neuron receives a single tetanic stimulation train (100 Hz, 1 second).

**Step-by-step**:

1. Rapid, repetitive glutamate release produces strong temporal summation of AMPA-receptor-mediated EPSPs, substantially depolarizing the postsynaptic spine.
2. This depolarization relieves the Mg²⁺ block on co-localized NMDA receptors during the tetanus.
3. Significant Ca²⁺ enters through NMDA receptors, exceeding the threshold that favors kinase activation (CaMKII) over phosphatase activation.
4. CaMKII autophosphorylates, becoming persistently active independent of continued Ca²⁺ elevation, and phosphorylates AMPA receptors while promoting insertion of additional receptors.
5. Within the first 1–3 hours, synaptic strength is elevated via this existing-protein-based mechanism (early-phase LTP).
6. If the stimulation was sufficiently strong or repeated, concurrent PKA/MAPK signaling reaches the nucleus, activating CREB-dependent transcription, and by several hours later the synapse is maintained by newly synthesized plasticity-related proteins (late-phase LTP), including if applicable through synaptic tagging and capture at this or other tagged synapses on the same neuron.

### Related Topics

- Hebbian learning rules and computational models of plasticity
- NMDA receptor subunit composition (GluN2A vs. GluN2B) and developmental switching
- CREB signaling and immediate early genes (Arc, c-Fos)
- Metaplasticity and the BCM sliding threshold
- Hippocampal circuitry (CA3–CA1, dentate gyrus, perforant path)
- Homeostatic synaptic scaling
- Memory consolidation and systems-level engram theory
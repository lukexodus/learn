## Synaptic Integration

### Overview

Synaptic integration is the process by which a postsynaptic neuron combines the spatially and temporally distributed excitatory and inhibitory inputs it receives across its dendritic tree and soma into a net decision at the axon initial segment: whether or not to fire an action potential. Because a typical central neuron receives thousands of synaptic contacts, integration is fundamentally a computational operation performed on converging, graded electrical signals rather than a simple pass-through of individual synaptic events.

### Postsynaptic Potentials as the Basic Unit

- **Excitatory postsynaptic potential (EPSP)**: A local depolarization produced by net cation influx (e.g., via AMPA or NMDA receptor activation), moving membrane potential toward threshold.
- **Inhibitory postsynaptic potential (IPSP)**: A local hyperpolarization or shunting effect, typically via Cl⁻ influx (GABA-A) or K⁺ efflux (GABA-B), moving membrane potential away from threshold or clamping it near resting potential.

Both are graded, decremental potentials — unlike the action potential, they do not regenerate as they propagate and their amplitude diminishes with distance from the synapse due to the cable properties of the dendrite.

### Spatial Summation

**Key Points**

- Occurs when multiple synapses at different dendritic locations are activated simultaneously (or within a brief overlapping window).
- Individual subthreshold PSPs algebraically sum at the site of integration (classically the axon hillock/axon initial segment) if their depolarizing effects arrive close enough in time to overlap.
- Summation is not strictly linear in real neurons: nonlinearities arise from voltage-gated conductances, driving-force changes near reversal potentials, and dendritic geometry — but linear summation is the standard first-order model. [Inference: the degree of sublinearity or supralinearity is dendrite- and channel-density-dependent and varies substantially by neuron type.]

### Temporal Summation

**Key Points**

- Occurs when a single synapse (or input pathway) is activated repeatedly in rapid succession.
- If the interval between presynaptic action potentials is shorter than the decay time constant of the resulting PSP, successive PSPs summate because the membrane has not returned to baseline before the next input arrives.
- Governed by the postsynaptic membrane time constant, $\tau=R_mC_m$, where $R_m$ is membrane resistance and $C_m$ is membrane capacitance; a larger $\tau$ widens the temporal window over which summation can occur.

### Cable Properties and Passive Decay

Dendrites behave as leaky electrical cables. As a PSP travels from its site of origin toward the soma, its amplitude decays approximately exponentially with distance, characterized by the **length constant** (space constant):

$$\lambda=\sqrt{\frac{R_m}{R_i}}$$

where $R_m$ is membrane resistance (per unit area) and $R_i$ is intracellular axial resistance (per unit length). A larger $\lambda$ means signals travel farther with less attenuation. This passive decay means synapses located electrotonically distant from the soma (e.g., on distal dendritic branches) exert weaker influence per unit synaptic conductance than proximal synapses, all else equal — a property termed **synaptic democracy** when active dendritic mechanisms partially compensate for this distance-dependent attenuation. [Inference: the extent to which real neurons achieve full democratization of distal inputs via active conductances (e.g., dendritic voltage-gated Na⁺ or Ca²⁺ channels) is neuron-type-specific and not universal.]

### Shunting Inhibition

A specific inhibitory mechanism in which GABA-A receptor activation increases membrane conductance (opens Cl⁻ channels) without necessarily producing large hyperpolarization, especially when the Cl⁻ reversal potential is close to resting potential. The increased conductance effectively "short-circuits" or divides the amplitude of concurrent excitatory currents passing through the same membrane region, reducing depolarization at the soma without a large visible IPSP. Shunting inhibition is most effective when located proximal to, or between, the excitatory synapse and the site of spike initiation.

### Threshold and Spike Initiation

Integration culminates at the **axon initial segment (AIS)**, which has the lowest threshold and highest density of voltage-gated Na⁺ channels in the neuron, making it the site where summed depolarization is most likely to trigger a regenerative action potential. If the net summed potential at the AIS depolarizes the membrane past threshold (typically around −55 mV, membrane-type dependent), a full all-or-none action potential is initiated and propagates down the axon; if not, the depolarization simply decays without producing output.

### Nonlinear Dendritic Computation

**Key Points**

- Active dendritic conductances (voltage-gated Na⁺, Ca²⁺, and NMDA-receptor-mediated currents) allow dendrites to perform computations beyond simple linear summation.
- **NMDA spikes**: Localized regenerative depolarizations within a dendritic branch, occurring when sufficiently many co-active glutamatergic synapses relieve the Mg²⁺ block cooperatively, producing supralinear summation within that branch.
- This supports a two-layer computational model in which individual dendritic branches act as semi-independent subunits performing local thresholded summation before their outputs combine at the soma. [Speculation: whether this constitutes a biologically realized analog of a multilayer neural network, as opposed to a useful modeling abstraction, remains debated in computational neuroscience.]

### Diagram: Spatial and Temporal Summation

```mermaid
flowchart TD
    subgraph Spatial Summation
        S1[Synapse A - EPSP] --> Sum1((Sum at AIS))
        S2[Synapse B - EPSP] --> Sum1
        S3[Synapse C - IPSP] --> Sum1
    end

    subgraph Temporal Summation
        T1[Synapse A Spike 1] --> Sum2((Sum at AIS))
        T2[Synapse A Spike 2 - short ISI] --> Sum2
        T3[Synapse A Spike 3 - short ISI] --> Sum2
    end

    Sum1 --> D{Threshold Reached?}
    Sum2 --> D
    D -->|Yes| AP[Action Potential Fired]
    D -->|No| Decay[Subthreshold Decay - No Spike]
```

### Worked Example

**Scenario**: A neuron has a membrane time constant $\tau=10\text{ ms}$. Synapse A fires twice, 5 ms apart, each producing a 4 mV EPSP with single-exponential decay.

**Step-by-step**:

1. First EPSP peaks at 4 mV at $t=0$, then begins decaying as $V(t)=4e^{-t/10}$ mV.
2. At $t=5$ ms, residual depolarization from the first EPSP is $V(5)=4e^{-0.5}\approx2.43$ mV.
3. The second EPSP adds its own 4 mV peak on top of this residual: total ≈ $2.43+4=6.43$ mV.
4. Because the interspike interval (5 ms) is shorter than $\tau$ (10 ms), substantial residual depolarization remains, producing temporal summation well above what a single EPSP could achieve.
5. If a concurrent IPSP of −3 mV from a spatially separate inhibitory synapse arrives in the same window, linear spatial summation would reduce the net summed potential to approximately 3.43 mV, illustrating how excitatory and inhibitory inputs compete at the same integration site.

### Related Topics

- Passive cable theory and dendritic electrotonic structure
- Action potential generation and voltage-gated Na⁺/K⁺ channel dynamics
- Dendritic spikes and active dendritic conductances
- Short-term synaptic plasticity (facilitation and depression)
- GABA-A receptor pharmacology and shunting inhibition
- Compartmental modeling of neurons
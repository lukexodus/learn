## Propagation and Myelination

### Overview

Propagation is the process by which an action potential, once generated, travels along an axon without loss of amplitude, achieved through the regenerative local-circuit mechanism common to all excitable axons. Myelination is the specialized adaptation — an insulating sheath interrupted at regular intervals — that dramatically accelerates this propagation in vertebrate axons through saltatory conduction, while simultaneously reducing its metabolic cost.

### The Local Current (Local Circuit) Mechanism

When a segment of axonal membrane depolarizes during an action potential, positive charge flows passively, through the cytoplasm, toward adjacent, still-resting regions of membrane, and correspondingly, current flows in the reverse direction through the extracellular fluid, completing the circuit. This passive spread of depolarizing current is described by the axon's **cable properties**:

- **Space (length) constant ($\lambda$)**: The distance over which a passively-spreading depolarization decays to 1/e (~37%) of its original amplitude, given by:

$$\lambda = \sqrt{\frac{r_m}{r_i}}$$

where $r_m$ is membrane resistance (resistance to current leaking out across the membrane) and $r_i$ is internal (axoplasmic) resistance (resistance to current flow along the inside of the axon). A larger $\lambda$ means passive current spreads farther before decaying, bringing more distant membrane closer to threshold.

- **Time constant ($\tau$)**: $\tau = r_m \times c_m$ (where $c_m$ is membrane capacitance), describing how quickly the membrane potential responds to a change in current — a smaller $\tau$ allows faster, more temporally precise depolarization of adjacent regions.

If the passively-spreading local current is sufficient to depolarize the adjacent membrane segment to threshold, a **new, full-amplitude action potential** is regenerated there (via the voltage-gated $\text{Na}^+$ channel mechanism), which then repeats the process at the next segment — ensuring that, unlike a passive electrical signal that would decay with distance, the action potential propagates without decrement over arbitrarily long distances.

**Directionality**: Because the region of membrane just behind the actively propagating action potential is in its **refractory period** (inactivated $\text{Na}^+$ channels), the local current spreading backward cannot regenerate a new action potential there, enforcing **unidirectional propagation** away from the site of initiation (normally the axon hillock) under physiological conditions.

### Determinants of Conduction Velocity

Conduction velocity is directly related to how quickly local current can passively depolarize the next segment of membrane to threshold, which depends on:

1. **Axon diameter**: Larger diameter reduces internal (axoplasmic) resistance $r_i$ (since resistance is inversely related to cross-sectional area), increasing $\lambda$ and allowing local current to spread farther and faster — the basis for the substantial conduction velocity increase seen in invertebrate giant axons (e.g., the squid giant axon, a classic experimental model for exactly this reason) achieved purely through diameter increase, without myelination.
2. **Myelination**: Dramatically increases $r_m$ (myelin's multiple lipid bilayers greatly increase resistance to transmembrane current leak) and decreases $c_m$ (myelin increases effective membrane thickness, reducing capacitance), both of which increase $\lambda$ and decrease $\tau$ — achieving a similar functional outcome to increased diameter, but far more space- and metabolically-efficient, since a modestly-sized myelinated axon can conduct as fast as, or faster than, a vastly larger unmyelinated axon.

### Continuous Conduction (Unmyelinated Axons)

In unmyelinated axons, essentially every adjacent patch of membrane must independently reach threshold and generate its own action potential sequentially, since $\text{Na}^+$ channels are distributed relatively uniformly along the entire membrane. This is metabolically costly (the $\text{Na}^+$/$\text{K}^+$-ATPase must restore ion gradients along the entire membrane length after each action potential passage) and relatively slow (typically well under 1-2 m/s for small-diameter unmyelinated axons, though larger-diameter unmyelinated axons, such as invertebrate giant axons, can reach considerably higher velocities via the diameter mechanism alone).

### Saltatory Conduction (Myelinated Axons)

Myelin (formed by oligodendrocytes in the CNS, Schwann cells in the PNS) wraps axonal segments called **internodes** in multiple concentric layers of lipid-rich membrane, essentially electrically insulating that stretch of axon. Voltage-gated $\text{Na}^+$ channels are instead densely concentrated at the unmyelinated gaps between internodes, the **nodes of Ranvier**.

**Mechanism**: Because the myelinated internodal membrane has very high resistance and low capacitance, local current generated by an action potential at one node spreads passively — and nearly without loss — along the entire length of the myelinated internode to reach the next node, where the high density of $\text{Na}^+$ channels allows a new action potential to be regenerated. The action potential thus appears to "jump" from node to node (Latin *saltare*, to leap), rather than being regenerated continuously along the membrane.

**Consequences**:

- **Speed**: Myelinated axons conduct substantially faster (often cited as roughly 10-100x, depending on fiber comparison) than unmyelinated axons of comparable diameter, since the time-limiting step — regeneration of a full action potential — occurs only at discrete nodes rather than continuously.
- **Metabolic efficiency**: Since $\text{Na}^+$ influx (and the subsequent $\text{Na}^+$/$\text{K}^+$-ATPase-dependent restoration of ion gradients) occurs only at the nodes rather than along the entire membrane, myelinated conduction is substantially more energy-efficient per unit length of axon.
- **Space efficiency**: Myelination allows a smaller-diameter axon to achieve conduction velocities that would otherwise require a much larger unmyelinated axon, an important consideration given the physical space constraints of packing many axons into peripheral nerves and CNS white matter tracts.

### Nodal Organization

The nodes of Ranvier are organized into distinct molecular domains:

- **Node proper**: Dense clustering of voltage-gated $\text{Na}^+$ channels (and some $\text{K}^+$ channels), anchored by scaffolding proteins (e.g., ankyrin-G, neurofascin) that organize this high-density channel cluster.
- **Paranode**: Flanking regions where the myelin loops make close, specialized junctional contact with the axolemma, functioning as a diffusion barrier that helps segregate nodal channels from internodal channels.
- **Juxtaparanode**: Contains a distinct concentration of certain voltage-gated $\text{K}^+$ channel subtypes, thought to help stabilize the resting potential of the internodal axon segment and limit re-excitation.

### Comparative Table: Continuous vs. Saltatory Conduction

| Feature | Continuous (Unmyelinated) | Saltatory (Myelinated) |
| --- | --- | --- |
| Na+ channel distribution | Relatively uniform along membrane | Concentrated at nodes of Ranvier |
| Action potential regeneration | At every adjacent membrane patch | Only at nodes |
| Conduction velocity | Slower (increases with diameter) | Much faster for a given diameter |
| Metabolic cost | Higher (ion pumping along entire length) | Lower (ion pumping only at nodes) |
| Axon diameter needed for high speed | Very large (e.g., squid giant axon) | Comparatively small |

### Diagram: Local Current Spread and Saltatory Conduction (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 460">
<text x="420" y="26" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a1a">Saltatory vs. Continuous Conduction (svg_diagram)</text>


<text x="60" y="70" font-size="12" font-weight="bold" fill="`#374151`">Myelinated (saltatory)</text>

<line x1="60" y1="110" x2="780" y2="110" stroke="`#374151`" stroke-width="2" />

<rect x="90" y="98" width="90" height="24" rx="10" fill="`#fef3c7`" stroke="`#d97706`" stroke-width="1.5" />

<rect x="220" y="98" width="90" height="24" rx="10" fill="`#fef3c7`" stroke="`#d97706`" stroke-width="1.5" />

<rect x="350" y="98" width="90" height="24" rx="10" fill="`#fef3c7`" stroke="`#d97706`" stroke-width="1.5" />

<rect x="480" y="98" width="90" height="24" rx="10" fill="`#fef3c7`" stroke="`#d97706`" stroke-width="1.5" />

<rect x="610" y="98" width="90" height="24" rx="10" fill="`#fef3c7`" stroke="`#d97706`" stroke-width="1.5" />

<circle cx="185" cy="110" r="6" fill="#dc2626" />
<circle cx="315" cy="110" r="6" fill="#dc2626" />
<circle cx="445" cy="110" r="6" fill="#dc2626" />
<circle cx="575" cy="110" r="6" fill="#dc2626" />
<text x="185" y="145" text-anchor="middle" font-size="8" fill="#7f1d1d">Node</text>
<path d="M 185 90 Q 250 60 315 90" stroke="#16a34a" stroke-width="2" fill="none" marker-end="url(#arrowSM)" />
<text x="250" y="55" text-anchor="middle" font-size="8" fill="#14532d">AP jumps node-to-node</text>


<text x="60" y="220" font-size="12" font-weight="bold" fill="`#374151`">Unmyelinated (continuous)</text>

<line x1="60" y1="260" x2="780" y2="260" stroke="`#374151`" stroke-width="2" />

<circle cx="120" cy="260" r="5" fill="`#dc2626`" />

<circle cx="180" cy="260" r="5" fill="`#dc2626`" />

<circle cx="240" cy="260" r="5" fill="`#dc2626`" />

<circle cx="300" cy="260" r="5" fill="`#dc2626`" />

<circle cx="360" cy="260" r="5" fill="`#dc2626`" />

<circle cx="420" cy="260" r="5" fill="`#dc2626`" />

<circle cx="480" cy="260" r="5" fill="`#dc2626`" />

<text x="300" y="240" text-anchor="middle" font-size="8" fill="`#7f1d1d`">Every patch regenerates sequentially</text>

<path d="M 120 285 Q 300 310 480 285" stroke="`#dc2626`" stroke-width="2" fill="none" stroke-dasharray="4,3" />

<text x="300" y="325" text-anchor="middle" font-size="8" fill="`#7f1d1d`">Slower, continuous regeneration required at every point</text>

<rect x="100" y="360" width="640" height="80" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="420" y="383" text-anchor="middle" font-size="11" font-weight="bold" fill="#374151">Conduction Velocity Determinants</text>
<text x="420" y="405" text-anchor="middle" font-size="10" fill="#374151">Axon diameter ↑ → internal resistance ↓ → λ ↑ → velocity ↑</text>
<text x="420" y="423" text-anchor="middle" font-size="10" fill="#374151">Myelination → membrane resistance ↑, capacitance ↓ → λ ↑, τ ↓ → velocity ↑</text>
</svg>

### Propagation Mechanism Flowchart

```mermaid
flowchart TD
    A[Action potential occurs at a point on axon] --> B[Local current spreads passively to adjacent membrane]
    B --> C{Myelinated segment ahead?}
    C -->|Yes| D[High resistance, low capacitance internode: current spreads with minimal loss to next node]
    D --> E[Node of Ranvier: dense Na+ channels regenerate full action potential]
    E --> B
    C -->|No, unmyelinated| F[Adjacent membrane patch depolarizes toward threshold]
    F --> G[New action potential regenerated at that patch]
    G --> B
    H[Region behind propagating AP is refractory] --> I[Prevents backward regeneration]
    I --> J[Enforces unidirectional propagation]
```

**Key Points**

- Propagation relies on local current spreading passively to depolarize adjacent membrane to threshold, where a new full-amplitude action potential is regenerated — this regenerative step is what prevents signal decay over distance.
- Both increased axon diameter and myelination increase conduction velocity through the same underlying cable-property mechanism (increasing $\lambda$, decreasing $\tau$), but myelination achieves this far more space- and energy-efficiently.
- Saltatory conduction is faster and more metabolically efficient than continuous conduction because action potential regeneration, and the associated ion pumping cost, occurs only at the nodes of Ranvier rather than continuously along the membrane.
- The refractory period of recently-active membrane is what enforces unidirectional propagation of the action potential away from its site of initiation.

**Related Topics**

- Action Potential Generation
- Voltage Gated Channels
- Neuron Structure and Glia
- Multiple Sclerosis and Demyelinating Disease
- Peripheral Nerve Injury and Regeneration
- Comparative Invertebrate Giant Axon Physiology
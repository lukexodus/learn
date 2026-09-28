## Nervous Tissue


### Definition and General Characteristics

Nervous tissue is one of the four primary animal tissue types, specialized for the rapid detection, integration, and transmission of information through electrochemical signaling. It is composed of two principal cell categories: **neurons**, the excitable signal-transmitting cells, and **neuroglia (glial cells)**, which support, insulate, nourish, and protect neurons. Nervous tissue derives embryologically from ectoderm, specifically the neural tube and neural crest.

Defining functional properties:

- **Excitability**: capacity to respond to stimuli by generating a change in membrane potential.
- **Conductivity**: capacity to propagate an electrical signal (action potential) along the cell membrane over long distances without decrement.
- **Secretory capacity**: capacity to release neurotransmitters or neurohormones at specialized junctions to transmit signals to target cells.

### Neuron Structure

A typical neuron consists of three functional regions:

- **Cell body (soma/perikaryon)**: contains the nucleus and major organelles (rough ER, called **Nissl bodies** in neurons, and Golgi apparatus), the primary site of protein synthesis and metabolic activity.
- **Dendrites**: short, branched processes that receive synaptic input and conduct graded potentials toward the soma, typically increasing receptive surface area via dendritic spines.
- **Axon**: a single, typically elongated process that conducts action potentials away from the soma toward target cells; originates at the **axon hillock** (the site of action potential initiation, where voltage-gated $Na^+$ channel density is highest) and terminates in **axon terminals (synaptic boutons)** containing neurotransmitter-filled synaptic vesicles.

### Neuron Classification

**By structure (number of processes from the soma):**

- **Multipolar**: one axon, multiple dendrites — the most common type, found in motor neurons and most CNS interneurons.
- **Bipolar**: one axon and one dendrite — found in specialized sensory pathways (retina, olfactory epithelium, inner ear).
- **Unipolar (pseudounipolar)**: a single process that splits into peripheral and central branches — characteristic of most sensory neurons with cell bodies in dorsal root ganglia.

**By function:**

- **Sensory (afferent) neurons**: conduct impulses from receptors toward the central nervous system (CNS).
- **Motor (efferent) neurons**: conduct impulses from the CNS to effector organs (muscles, glands).
- **Interneurons (association neurons)**: located entirely within the CNS, integrating sensory input and coordinating motor output; constitute the vast majority of neurons in the human nervous system.

### Neuroglia (Glial Cells)

| Glial Cell Type | Location | Primary Function |
| --- | --- | --- |
| Astrocytes | CNS | Blood-brain barrier maintenance, ion/neurotransmitter regulation, metabolic support |
| Oligodendrocytes | CNS | Myelin sheath formation (each cell myelinates multiple axon segments) |
| Microglia | CNS | Immune surveillance, phagocytosis of debris/pathogens (resident macrophage-lineage cells) |
| Ependymal cells | CNS (ventricle lining) | Cerebrospinal fluid production and circulation (ciliated) |
| Schwann cells | PNS | Myelin sheath formation (each cell myelinates one axon segment) |
| Satellite cells | PNS | Structural/metabolic support of neuronal cell bodies in ganglia |

**[Inference]** The precise ratio of glial cells to neurons in the human brain has historically been cited using varying figures across studies depending on methodology (stereological vs. isotropic fractionator counting), so specific numeric ratios should be treated as estimates rather than settled constants.

### Myelination and Conduction Velocity

Myelin — a lipid-rich, multilayered wrapping of glial cell plasma membrane around axons — dramatically increases conduction velocity by electrically insulating the axon and restricting depolarization to periodic gaps called **nodes of Ranvier**, where voltage-gated $Na^+$ channels are densely clustered.

```mermaid
flowchart LR
    A[Unmyelinated Axon] --> A1[Continuous conduction]
    A1 --> A2[Sequential Na+ channel activation along entire membrane]
    A2 --> A3[Slower propagation]

    B[Myelinated Axon] --> B1[Saltatory conduction]
    B1 --> B2[Depolarization jumps node to node]
    B2 --> B3[Faster propagation, lower energy cost]
```

In **saltatory conduction**, the action potential appears to "jump" between nodes of Ranvier because the myelinated internodal segments are electrically insulated, allowing passive current spread (electrotonic conduction) to rapidly reach the next node, where active regeneration occurs. This mechanism both increases conduction speed and reduces the metabolic cost of ion pumping compared to continuous conduction along an unmyelinated fiber of equivalent diameter.

### Action Potential Generation

The action potential is an all-or-none electrical event driven by voltage-gated ion channel activity:

1. **Resting membrane potential**: approximately $-70\ \text{mV}$, maintained primarily by the Na+/K+-ATPase (3 Na+ out : 2 K+ in) and differential membrane permeability (higher resting $K^+$ permeability via leak channels).
2. **Depolarization**: a stimulus reaching threshold (typically around $-55\ \text{mV}$) opens voltage-gated $Na^+$ channels, causing rapid $Na^+$ influx and membrane potential reversal toward $+30\ \text{mV}$.
3. **Repolarization**: voltage-gated $Na^+$ channels inactivate, and voltage-gated $K^+$ channels open, causing $K^+$ efflux and return toward resting potential.
4. **Hyperpolarization**: delayed closure of $K^+$ channels causes a brief undershoot below resting potential.
5. **Refractory periods**: the **absolute refractory period** (during $Na^+$ channel inactivation) prevents a new action potential regardless of stimulus strength; the **relative refractory period** (during hyperpolarization) requires a stronger-than-normal stimulus to trigger a new action potential.

The Nernst equation describes the equilibrium potential for a given ion:

$$E_{ion} = \frac{RT}{zF}\ln\frac{[ion]_{out}}{[ion]_{in}}$$

where $R$ is the gas constant, $T$ is absolute temperature, $z$ is ion valence, and $F$ is Faraday's constant.

### Synaptic Transmission

```mermaid
flowchart TD
    A[Action potential arrives at axon terminal] --> B[Voltage-gated Ca2+ channels open]
    B --> C[Ca2+ influx triggers vesicle fusion]
    C --> D[Neurotransmitter released into synaptic cleft via exocytosis]
    D --> E[Neurotransmitter binds postsynaptic receptors]
    E --> F{Receptor type}
    F -->|Ionotropic| G[Direct ion channel opening: fast, brief EPSP/IPSP]
    F -->|Metabotropic| H[G-protein-coupled cascade: slower, modulatory effect]
    G --> I[Postsynaptic potential summation]
    H --> I
    I --> J{Threshold reached at axon hillock?}
    J -->|Yes| K[New action potential generated]
    J -->|No| L[Signal decays, no propagation]
```

**Postsynaptic potentials** are graded (not all-or-none) and summate:

- **Excitatory postsynaptic potentials (EPSPs)**: depolarizing, moving membrane potential toward threshold (e.g., via glutamate binding AMPA/NMDA receptors).
- **Inhibitory postsynaptic potentials (IPSPs)**: hyperpolarizing or shunting, moving membrane potential away from threshold (e.g., via GABA binding GABA-A receptors, causing $Cl^-$ influx).
- **Spatial summation**: combination of multiple simultaneous inputs from different synapses.
- **Temporal summation**: combination of repeated inputs from the same synapse in rapid succession.

Signal termination at the synapse occurs via neurotransmitter reuptake (transporter-mediated), enzymatic degradation (e.g., acetylcholinesterase breaking down acetylcholine), or diffusion away from the synaptic cleft.

### Neuron and Synapse Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 280">
<text x="320" y="22" font-size="15" font-weight="bold" text-anchor="middle" fill="#222">Neuron Structure and Chemical Synapse (svg_diagram)</text>
<path d="M30,90 L30,70 M30,90 L15,75 M30,90 L45,72 M40,95 L25,110 M40,95 L50,115" stroke="#4a7c9c" stroke-width="2" fill="none" />
<text x="35" y="55" font-size="9" text-anchor="middle" fill="#333">Dendrites</text>
<circle cx="70" cy="110" r="22" fill="#c8dce8" stroke="#4a7c9c" stroke-width="1.5" />
<circle cx="70" cy="110" r="9" fill="#2c5670" />
<text x="70" y="145" font-size="9" text-anchor="middle" fill="#333">Soma</text>
<line x1="92" y1="110" x2="420" y2="110" stroke="#c9a86b" stroke-width="4" />
<text x="250" y="95" font-size="9" text-anchor="middle" fill="#333">Axon</text>
<ellipse cx="140" cy="110" rx="14" ry="10" fill="#f5e8c8" stroke="#a3862a" />
<ellipse cx="200" cy="110" rx="14" ry="10" fill="#f5e8c8" stroke="#a3862a" />
<ellipse cx="260" cy="110" rx="14" ry="10" fill="#f5e8c8" stroke="#a3862a" />
<ellipse cx="320" cy="110" rx="14" ry="10" fill="#f5e8c8" stroke="#a3862a" />
<text x="200" y="135" font-size="8" text-anchor="middle" fill="#666">Myelin sheath (Schwann cells)</text>
<text x="170" y="150" font-size="7.5" text-anchor="middle" fill="#666">Node of Ranvier</text>
<circle cx="440" cy="110" r="10" fill="#c9a86b" />
<text x="440" y="135" font-size="9" text-anchor="middle" fill="#333">Axon terminal</text>
<rect x="460" y="60" width="140" height="140" fill="#fafafa" stroke="#ccc" stroke-dasharray="3,2" />
<text x="530" y="75" font-size="9" font-weight="bold" text-anchor="middle" fill="#333">Synapse (zoomed)</text>
<circle cx="490" cy="100" r="4" fill="#a35d78" />
<circle cx="500" cy="90" r="4" fill="#a35d78" />
<circle cx="485" cy="115" r="4" fill="#a35d78" />
<text x="480" y="135" font-size="7.5" fill="#666">Synaptic vesicles</text>
<line x1="475" y1="150" x2="600" y2="150" stroke="#999" stroke-width="1" stroke-dasharray="2,2" />
<text x="530" y="165" font-size="7.5" text-anchor="middle" fill="#666">Synaptic cleft</text>
<rect x="475" y="170" width="125" height="15" fill="#e0d0e0" stroke="#7c4a9c" />
<text x="530" y="182" font-size="7.5" text-anchor="middle" fill="#333">Postsynaptic membrane (receptors)</text>
</svg>

### Nervous Tissue Organization: CNS and PNS

- **Central nervous system (CNS)**: brain and spinal cord; **gray matter** (predominantly cell bodies, dendrites, and unmyelinated processes) versus **white matter** (predominantly myelinated axon tracts).
- **Peripheral nervous system (PNS)**: cranial nerves, spinal nerves, and associated ganglia; organized further into the **somatic nervous system** (voluntary control of skeletal muscle) and **autonomic nervous system** (involuntary control of smooth muscle, cardiac muscle, and glands), the latter subdivided into sympathetic and parasympathetic divisions with generally antagonistic effects on target organs.

### Nervous Tissue in Homeostasis

Nervous tissue provides the primary rapid-response regulatory system for physiological homeostasis, operating alongside the (typically slower) endocrine system:

- **Reflex arcs**: stereotyped sensory-motor circuits (e.g., withdrawal reflex, baroreceptor reflex) provide rapid, often subconscious corrective responses to homeostatic disturbances.
- **Autonomic regulation**: sympathetic and parasympathetic divisions continuously modulate heart rate, blood pressure, digestive activity, and pupil diameter to match physiological demand.
- **Hypothalamic integration**: the hypothalamus serves as a major homeostatic control center, integrating neural and endocrine signaling to regulate body temperature, water balance, hunger/satiety, and circadian rhythm via connections to the pituitary gland.
- **Sensory feedback**: proprioceptors, thermoreceptors, chemoreceptors, and baroreceptors continuously feed status information into CNS integrative centers, forming the afferent limb of homeostatic negative feedback loops.

**[Inference]** The relative contribution of central versus peripheral chemoreceptors to respiratory drive regulation is an area where quantitative emphasis can vary depending on the physiological context (e.g., acute vs. chronic hypercapnia), so specific proportional contributions should be treated as context-dependent rather than fixed.

### Key Points

- Nervous tissue comprises neurons (signal-transmitting) and neuroglia (supporting), both essential to functional signaling and homeostatic regulation.
- Neuron structure (dendrites, soma, axon) supports directional signal flow, with the axon hillock as the site of action potential initiation.
- Myelination enables saltatory conduction, substantially increasing signal speed and reducing metabolic cost relative to continuous conduction.
- Action potentials are all-or-none electrical events driven by sequential voltage-gated $Na^+$ and $K^+$ channel activity, while postsynaptic potentials are graded and subject to spatial/temporal summation.
- Nervous tissue forms the fast-acting arm of homeostatic control, operating through reflex arcs, autonomic regulation, and hypothalamic integration alongside slower endocrine mechanisms.

### Related Topics

- Synaptic plasticity and long-term potentiation
- Autonomic nervous system: sympathetic vs. parasympathetic regulation
- Neurotransmitter systems (cholinergic, adrenergic, GABAergic, glutamatergic)
- Reflex arc anatomy and spinal cord organization
- Hypothalamic-pituitary axis and neuroendocrine integration
- Blood-brain barrier structure and function
- Demyelinating disorders (e.g., multiple sclerosis, Guillain-Barré syndrome)
- Sensory receptor types and transduction mechanisms
- Resting membrane potential and ion channel electrophysiology
- Neural regeneration and neuroplasticity
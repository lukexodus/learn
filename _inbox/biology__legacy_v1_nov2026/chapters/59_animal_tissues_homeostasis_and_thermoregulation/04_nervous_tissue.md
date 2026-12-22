## Nervous Tissue


### Overview

**Nervous tissue** is one of the four basic animal tissue types. It is specialized for detecting stimuli, processing information, and transmitting signals rapidly between regions of the body. It forms the brain, spinal cord, nerves, ganglia, and sensory organs. Nervous tissue consists of two principal cell classes:

- **Neurons:** excitable cells that generate and conduct electrical signals and release chemical messengers.
- **Glial cells (neuroglia):** non-excitable supporting cells that nourish, insulate, protect, and modulate neurons.

Unlike connective tissue, nervous tissue has very little extracellular matrix, and its cells are packed closely together. Neurons and glia derive mainly from **ectoderm** (the neural tube and neural crest), with the exception of microglia, which originate from yolk-sac progenitors of mesodermal lineage [Inference: origin of microglia is well supported but terminology varies between sources].

The nervous system works with the endocrine system to maintain **homeostasis**. Sensory neurons detect deviations from set points, integration centers (for example the hypothalamus) compare them with targets, and effectors (muscles, glands) restore balance. Thermoregulation is a classic example.

### Organization of the Nervous System

```mermaid
flowchart TD
    A["Nervous system"] --> B["Central nervous system (CNS)"]
    A --> C["Peripheral nervous system (PNS)"]
    B --> B1["Brain"]
    B --> B2["Spinal cord"]
    C --> C1["Sensory (afferent) division"]
    C --> C2["Motor (efferent) division"]
    C2 --> D1["Somatic: skeletal muscle"]
    C2 --> D2["Autonomic: smooth muscle, cardiac muscle, glands"]
    D2 --> E1["Sympathetic"]
    D2 --> E2["Parasympathetic"]
    D2 --> E3["Enteric"]
```

| Division | Components | Function |
| --- | --- | --- |
| **CNS** | Brain and spinal cord | Integration, processing, memory, command output |
| **PNS** | Cranial and spinal nerves, ganglia, sensory receptors | Links CNS to body |
| **Sensory (afferent)** | Sensory neurons | Carry information to the CNS |
| **Somatic motor** | Motor neurons to skeletal muscle | Voluntary movement and reflexes |
| **Autonomic** | Preganglionic and postganglionic neurons | Involuntary control of viscera |
| **Enteric** | Plexuses in the gut wall | Can regulate gut motility and secretion with some independence from the CNS |

### Neurons

#### Structure

A typical neuron has these regions:

| Region | Description | Function |
| --- | --- | --- |
| **Cell body (soma, perikaryon)** | Contains nucleus, abundant rough ER (Nissl bodies), Golgi, mitochondria | Metabolic center; protein synthesis |
| **Dendrites** | Short, branched processes, often bearing spines | Receive input; integrate graded potentials |
| **Axon hillock** | Cone-shaped origin of the axon; high density of voltage-gated Na⁺ channels | Trigger zone where action potentials usually begin |
| **Axon** | Single long process, may branch into collaterals | Conducts action potentials away from the soma |
| **Axon terminals (synaptic boutons)** | Swellings containing synaptic vesicles and mitochondria | Release neurotransmitter |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 320" width="820" height="320" role="img">

<title>Structure of a Multipolar Motor Neuron (svg_diagram)</title>

<rect width="820" height="320" fill="`#ffffff`" />

<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="`#222222`">Structure of a Multipolar Motor Neuron (svg_diagram)</text>

<path d="M60 120 L110 150 M50 160 L105 165 M60 205 L110 180 M80 95 L115 140" stroke="`#5a3a78`" stroke-width="3" fill="none" />

<path d="M45 110 L60 120 M35 160 L50 160 M45 215 L60 205" stroke="`#5a3a78`" stroke-width="2" fill="none" />

<ellipse cx="160" cy="165" rx="52" ry="45" fill="`#cfb3e6`" stroke="`#5a3a78`" stroke-width="2.5" />

<circle cx="160" cy="165" r="17" fill="`#6a4c90`" />

<polygon points="210,150 250,160 250,170 210,180" fill="`#cfb3e6`" stroke="`#5a3a78`" stroke-width="2" />

<line x1="250" y1="165" x2="300" y2="165" stroke="`#5a3a78`" stroke-width="5" />

<rect x="300" y="155" width="55" height="20" rx="10" fill="`#f3e3a8`" stroke="`#8a6a1c`" stroke-width="2" />

<rect x="360" y="155" width="55" height="20" rx="10" fill="`#f3e3a8`" stroke="`#8a6a1c`" stroke-width="2" />

<rect x="420" y="155" width="55" height="20" rx="10" fill="`#f3e3a8`" stroke="`#8a6a1c`" stroke-width="2" />

<rect x="480" y="155" width="55" height="20" rx="10" fill="`#f3e3a8`" stroke="`#8a6a1c`" stroke-width="2" />

<line x1="355" y1="165" x2="360" y2="165" stroke="`#5a3a78`" stroke-width="5" />

<line x1="415" y1="165" x2="420" y2="165" stroke="`#5a3a78`" stroke-width="5" />

<line x1="475" y1="165" x2="480" y2="165" stroke="`#5a3a78`" stroke-width="5" />

<line x1="535" y1="165" x2="600" y2="165" stroke="`#5a3a78`" stroke-width="5" />

<path d="M600 165 L650 130 M600 165 L655 165 M600 165 L650 200" stroke="`#5a3a78`" stroke-width="3" fill="none" />

<circle cx="655" cy="128" r="9" fill="`#e6a3a3`" stroke="`#8a2a2a`" stroke-width="2" />

<circle cx="662" cy="165" r="9" fill="`#e6a3a3`" stroke="`#8a2a2a`" stroke-width="2" />

<circle cx="655" cy="202" r="9" fill="`#e6a3a3`" stroke="`#8a2a2a`" stroke-width="2" />

<line x1="75" y1="95" x2="75" y2="60" stroke="`#333333`" stroke-width="1" />

<line x1="160" y1="120" x2="160" y2="60" stroke="`#333333`" stroke-width="1" />

<line x1="230" y1="150" x2="230" y2="60" stroke="`#333333`" stroke-width="1" />

<line x1="327" y1="155" x2="327" y2="100" stroke="`#333333`" stroke-width="1" />

<line x1="440" y1="175" x2="440" y2="250" stroke="`#333333`" stroke-width="1" />

<line x1="378" y1="168" x2="378" y2="250" stroke="`#333333`" stroke-width="1" />

<line x1="662" y1="156" x2="662" y2="100" stroke="`#333333`" stroke-width="1" />

<text x="75" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Dendrites</text>

<text x="160" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Soma</text>

<text x="235" y="52" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Axon hillock</text>

<text x="327" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Myelin sheath</text>

<text x="440" y="268" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Node of Ranvier (gap)</text>

<text x="662" y="92" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#222222`">Axon terminals</text>

<text x="410" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#555555`">Schematic only; proportions are not to scale</text>

</svg>

#### Cytoskeleton and Axonal Transport

The neuronal cytoskeleton comprises microtubules, neurofilaments, and actin filaments. Because axons can be a meter or longer, materials must be moved by **axonal transport**:

- **Anterograde transport (soma to terminal):** driven by **kinesin** motors along microtubules; carries vesicles, mitochondria, and membrane proteins.
- **Retrograde transport (terminal to soma):** driven by **dynein**; returns recycled material, signaling endosomes, and some pathogens (for example, rabies virus and herpes simplex virus).
- Fast transport reaches roughly 200 to 400 mm per day, while slow transport is on the order of 0.2 to 8 mm per day [Inference: values vary by cargo and neuron type].

#### Structural Classification

| Class | Processes | Examples |
| --- | --- | --- |
| **Multipolar** | One axon, several dendrites | Most CNS neurons, motor neurons |
| **Bipolar** | One axon, one dendrite | Retinal bipolar cells, olfactory receptor neurons |
| **Unipolar (pseudounipolar)** | A single process that splits into peripheral and central branches | Most somatic sensory neurons in dorsal root ganglia |

#### Functional Classification

| Class | Direction | Role |
| --- | --- | --- |
| **Sensory (afferent)** | Periphery to CNS | Transduce stimuli (temperature, touch, light, chemicals) |
| **Interneuron (association)** | Within CNS | Integrate and relay; the large majority of neurons |
| **Motor (efferent)** | CNS to effectors | Control muscles and glands |

### Glial Cells

| Glial cell | Location | Main functions |
| --- | --- | --- |
| **Astrocytes** | CNS | Support the blood-brain barrier, regulate extracellular K⁺ and neurotransmitter levels (for example glutamate uptake), supply metabolic substrates, scar formation after injury |
| **Oligodendrocytes** | CNS | Produce myelin; one cell can myelinate segments of several axons |
| **Microglia** | CNS | Resident immune cells; phagocytosis of debris and pathogens; synaptic pruning |
| **Ependymal cells** | Lining of ventricles and central canal | Produce and circulate cerebrospinal fluid (CSF) using cilia |
| **Schwann cells** | PNS | Produce myelin (one cell myelinates one segment of one axon); support regeneration |
| **Satellite cells** | PNS ganglia | Surround and support neuronal cell bodies |
| **Radial glia** | Developing CNS | Act as scaffolds for neuronal migration and serve as progenitors |

Glial cells outnumber neurons by roughly 1:1 in the human brain according to recent estimates, which revises the older claim of a 10:1 ratio [Inference: counts depend on method and brain region].

#### Myelination

**Myelin** is a lipid-rich, multilayered insulating sheath formed by the wrapping of glial plasma membrane around axons. It increases conduction speed and reduces energy use. Gaps between myelin segments are **nodes of Ranvier**, where voltage-gated Na⁺ channels are concentrated. Conduction jumps from node to node in **saltatory conduction**.

Typical conduction velocities:

| Fiber | Myelination | Diameter | Approx. velocity |
| --- | --- | --- | --- |
| A-alpha (motor, proprioception) | Heavy | 12 to 20 μm | 70 to 120 m/s |
| A-delta (fast pain, cold) | Light | 1 to 5 μm | 5 to 30 m/s |
| C fibers (slow pain, warmth, autonomic) | Unmyelinated | 0.2 to 1.5 μm | 0.5 to 2 m/s |

Demyelinating diseases include **multiple sclerosis** (autoimmune attack on CNS myelin) and **Guillain-Barré syndrome** (autoimmune attack on PNS myelin).

### Membrane Potentials and Electrical Signaling

#### Resting Membrane Potential

A neuron at rest has a membrane potential of about −70 mV (inside negative), established by:

- Unequal ion distribution: high K⁺ inside and high Na⁺ and Cl⁻ outside.
- Greater resting permeability to K⁺ than to Na⁺ (through **K⁺ leak channels**).
- The **Na⁺/K⁺-ATPase pump**, which moves 3 Na⁺ out and 2 K⁺ in per ATP, contributing to the gradient and to a small direct electrogenic effect.

The **Nernst equation** gives the equilibrium potential for a single ion:

$$E_{ion} = \frac{RT}{zF}\ln\frac{[ion]_{out}}{[ion]_{in}}$$

At 37 °C this simplifies to approximately

$$E_{ion} \approx \frac{61.5\ \text{mV}}{z}\log_{10}\frac{[ion]_{out}}{[ion]_{in}}$$

**Example:** For K⁺ in a typical mammalian neuron with $[K^+]_{out} = 5$ mM and $[K^+]_{in} = 140$ mM:

$$E_K = 61.5 \log_{10}\frac{5}{140} = 61.5 \times (-1.447) \approx -89\ \text{mV}$$

For Na⁺ with $[Na^+]_{out} = 145$ mM and $[Na^+]_{in} = 12$ mM:

$$E_{Na} = 61.5 \log_{10}\frac{145}{12} = 61.5 \times 1.082 \approx +67\ \text{mV}$$

The actual resting potential falls between these values and is closer to $E_K$ because K⁺ permeability dominates. The **Goldman-Hodgkin-Katz (GHK) equation** accounts for multiple ions:

$$V_m = \frac{RT}{F}\ln\frac{P_K[K^+]_{out} + P_{Na}[Na^+]_{out} + P_{Cl}[Cl^-]_{in}}{P_K[K^+]_{in} + P_{Na}[Na^+]_{in} + P_{Cl}[Cl^-]_{out}}$$

where $P$ denotes relative permeability. Typical ion concentrations differ slightly between sources and species.

#### Graded Potentials

Graded potentials are local changes in membrane potential whose amplitude depends on stimulus strength. They decay with distance and are summed at the axon hillock:

- **Excitatory postsynaptic potential (EPSP):** depolarizing, brings the membrane toward threshold.
- **Inhibitory postsynaptic potential (IPSP):** hyperpolarizing (or stabilizing), moves the membrane away from threshold.
- **Temporal summation:** repeated inputs at the same synapse in rapid succession.
- **Spatial summation:** simultaneous inputs at multiple synapses.

#### Action Potential

An **action potential (AP)** is an all-or-none, self-propagating change in membrane potential. Its phases are:

1. **Resting state:** voltage-gated Na⁺ and K⁺ channels are closed.
2. **Depolarization to threshold** (about −55 mV): enough Na⁺ channels open to trigger positive feedback.
3. **Rising phase:** Na⁺ influx drives the potential toward $E_{Na}$ (peak around +30 to +40 mV).
4. **Falling phase (repolarization):** Na⁺ channels inactivate, and voltage-gated K⁺ channels open, so K⁺ flows out.
5. **Undershoot (afterhyperpolarization):** K⁺ channels close slowly, and the membrane briefly dips below resting potential.
6. **Return to rest** through leak channels and the Na⁺/K⁺ pump.

```mermaid
flowchart LR
    A["Stimulus reaches threshold (about -55 mV)"] --> B["Voltage-gated Na+ channels open"]
    B --> C["Na+ influx: depolarization"]
    C --> D["Na+ channels inactivate, K+ channels open"]
    D --> E["K+ efflux: repolarization"]
    E --> F["Hyperpolarization (undershoot)"]
    F --> G["Return to resting potential"]
    C -. "positive feedback" .-> B
```

**Refractory periods:**

- **Absolute refractory period:** no new AP can be triggered because Na⁺ channels are inactivated; it ensures one-way propagation and limits firing frequency.
- **Relative refractory period:** a stronger-than-normal stimulus can trigger an AP while the membrane is hyperpolarized and K⁺ channels remain open.

**Coding of stimulus intensity:** Because APs are all-or-none, intensity is encoded by **firing frequency** and by the number of neurons recruited, not by AP amplitude.

#### Propagation and the Cable Properties of Axons

The **length constant** $\lambda$ describes how far a graded potential spreads passively along an axon:

$$\lambda = \sqrt{\frac{r_m}{r_i}}$$

where $r_m$ is membrane resistance and $r_i$ is internal (axial) resistance, each per unit length. A larger $\lambda$ means the signal decays more slowly with distance. Myelination raises $r_m$ and lowers membrane capacitance, so $\lambda$ increases and conduction speeds up. Larger axon diameter lowers $r_i$ and also increases velocity. In unmyelinated axons, velocity scales roughly with the square root of diameter, whereas in myelinated axons it scales approximately linearly with diameter [Inference: scaling relationships are approximate].

#### Channelopathies and Toxins

| Agent or condition | Target | Effect |
| --- | --- | --- |
| **Tetrodotoxin (pufferfish), saxitoxin** | Voltage-gated Na⁺ channels | Block AP initiation; paralysis |
| **Local anesthetics (lidocaine)** | Voltage-gated Na⁺ channels | Block conduction in pain fibers |
| **Tetraethylammonium (TEA)** | K⁺ channels | Prolongs APs in experiments |
| **Epilepsy-associated channel mutations** | Various Na⁺, K⁺ channels | Hyperexcitability |

### Synapses and Neurotransmission

A **synapse** is a specialized junction where a neuron communicates with another neuron, muscle fiber, or gland cell.

#### Electrical Synapses

Electrical synapses use **gap junctions** (connexin channels) that allow ions to flow directly between cells. They are fast, bidirectional, and synchronize activity (for example in cardiac muscle and some brain regions).

#### Chemical Synapses

At a chemical synapse the sequence is:

1. An AP reaches the axon terminal and opens **voltage-gated Ca²⁺ channels**.
2. Ca²⁺ influx triggers fusion of **synaptic vesicles** with the presynaptic membrane (exocytosis through SNARE proteins, with synaptotagmin as the Ca²⁺ sensor).
3. Neurotransmitter diffuses across the **synaptic cleft** (about 20 nm).
4. Neurotransmitter binds postsynaptic receptors.
5. Signal ends through reuptake, enzymatic breakdown, or diffusion.

```mermaid
flowchart TD
    A["Action potential arrives at terminal"] --> B["Voltage-gated Ca2+ channels open"]
    B --> C["Ca2+ enters terminal"]
    C --> D["Vesicles fuse with membrane (SNAREs)"]
    D --> E["Neurotransmitter released into cleft"]
    E --> F["Binds postsynaptic receptors"]
    F --> G["Ionotropic: direct channel opening"]
    F --> H["Metabotropic: G protein and second messengers"]
    G --> I["EPSP or IPSP"]
    H --> I
    I --> J["Signal termination: reuptake, enzymatic degradation, diffusion"]
```

#### Receptors

| Receptor type | Mechanism | Speed | Examples |
| --- | --- | --- | --- |
| **Ionotropic (ligand-gated ion channels)** | Ligand binding opens an ion channel | Milliseconds | Nicotinic ACh receptor, AMPA, NMDA, GABA<sub>A</sub>, glycine |
| **Metabotropic (G protein-coupled)** | Activate G proteins and second messengers | Slower, longer lasting | Muscarinic ACh, adrenergic, dopamine, mGluR, GABA<sub>B</sub> |

#### Major Neurotransmitters

| Neurotransmitter | Class | Principal actions |
| --- | --- | --- |
| **Glutamate** | Amino acid | Main excitatory transmitter in the CNS; learning and memory (NMDA, AMPA receptors) |
| **GABA** | Amino acid | Main inhibitory transmitter in the brain |
| **Glycine** | Amino acid | Inhibitory in spinal cord and brainstem |
| **Acetylcholine (ACh)** | Choline ester | Neuromuscular junction, autonomic ganglia, parasympathetic targets, attention and memory |
| **Norepinephrine** | Catecholamine | Sympathetic postganglionic transmitter; arousal and attention |
| **Epinephrine** | Catecholamine | Adrenal hormone; minor neurotransmitter |
| **Dopamine** | Catecholamine | Reward, motor control, motivation |
| **Serotonin (5-HT)** | Monoamine | Mood, sleep, appetite, thermoregulation |
| **Histamine** | Monoamine | Wakefulness; modulates thermoregulation |
| **Neuropeptides (substance P, endorphins)** | Peptide | Pain modulation and many other functions; often co-released |
| **Nitric oxide** | Gas | Retrograde messenger; vasodilation |

#### Integration and Plasticity

Neurons integrate thousands of inputs. **Synaptic plasticity** underlies learning and memory:

- **Long-term potentiation (LTP):** a persistent strengthening of synapses after high-frequency stimulation, which depends in many hippocampal synapses on NMDA receptor activation and Ca²⁺ entry.
- **Long-term depression (LTD):** a persistent weakening of synaptic strength.
- Structural plasticity includes the growth and loss of dendritic spines.

#### The Neuromuscular Junction

At the **neuromuscular junction (NMJ)**, a motor neuron releases ACh onto nicotinic receptors at the motor end plate of a skeletal muscle fiber, producing an end-plate potential that reliably triggers a muscle AP. **Acetylcholinesterase** rapidly degrades ACh. Disorders and toxins include **myasthenia gravis** (autoantibodies against ACh receptors), **botulinum toxin** (blocks ACh release through cleavage of SNARE proteins), and **organophosphates** (inhibit acetylcholinesterase).

### Protective Structures and Support of Neural Tissue

- **Meninges:** Three membranes (dura mater, arachnoid mater, pia mater) surround the brain and spinal cord.
- **Cerebrospinal fluid (CSF):** Produced mostly by the **choroid plexus** in the ventricles; it cushions the CNS and removes some metabolic wastes. Total volume is about 150 mL in adult humans, and it is renewed several times per day.
- **Blood-brain barrier (BBB):** Formed by endothelial cells with tight junctions, supported by astrocyte endfeet and pericytes. It restricts passage of many solutes, and lipid-soluble molecules, O₂, and CO₂ cross readily, whereas glucose enters through transporters (GLUT1).
- **Neural metabolism:** The brain has high energy demand, accounting for roughly 20% of resting oxygen consumption in humans even though it makes up about 2% of body mass [Inference: values vary with age and method]. Neurons rely mainly on aerobic metabolism of glucose, so interruption of blood flow quickly damages tissue.

### Reflexes and Neural Circuits

A **reflex arc** has five components: receptor, sensory neuron, integration center, motor neuron, and effector.

- **Monosynaptic reflex (stretch reflex):** The sensory neuron synapses directly on a motor neuron (for example, the knee-jerk reflex), and reciprocal inhibition relaxes the antagonist muscle through an interneuron.
- **Polysynaptic reflex (withdrawal reflex):** Interneurons mediate withdrawal from pain, and often involve crossed extension.

### Nervous Tissue and Homeostasis

Homeostasis relies on feedback loops, and most are **negative feedback** systems in which the response opposes the stimulus. Nervous tissue provides:

- **Sensors:** Receptors in the skin, hypothalamus, and viscera.
- **Integrators:** Neural circuits in the brainstem and hypothalamus.
- **Effectors:** Motor outputs to muscles and glands.

```mermaid
flowchart LR
    A["Stimulus: body temperature change"] --> B["Thermoreceptors in skin and hypothalamus"]
    B --> C["Afferent neurons"]
    C --> D["Hypothalamic integration center compares with set point"]
    D --> E["Efferent neurons: autonomic and somatic"]
    E --> F["Effectors: sweat glands, skin vessels, skeletal muscle, brown fat"]
    F --> G["Body temperature returns toward set point"]
    G -. "negative feedback" .-> B
```

#### Neural Control of Thermoregulation

In mammals, temperature regulation involves coordinated sensing, integration, and effector responses.

**Sensing:**

- **Peripheral thermoreceptors:** Free nerve endings in skin, with cold receptors (stimulated by cooling, mediated in part by channels such as TRPM8) and warm receptors (activated by warming). Cold signals are carried largely by thinly myelinated A-delta fibers, and warm signals by unmyelinated C fibers.
- **Central thermoreceptors:** Temperature-sensitive neurons in the **preoptic area and anterior hypothalamus (POA)**, spinal cord, and viscera.
- Several **TRP channels** (TRPV1, TRPM8, TRPA1 and others) act as molecular temperature sensors. Their thresholds differ among species and conditions.

**Integration:** The hypothalamus, especially the preoptic area, acts as the main integrator. The posterior hypothalamus coordinates cold-defense responses. The concept of a single fixed "set point" is a simplification, and models often describe a regulated range that can shift in conditions such as fever, sleep, and circadian cycles.

**Effector responses:**

| Condition | Autonomic and somatic response | Result |
| --- | --- | --- |
| **Cold** | Sympathetic vasoconstriction of skin vessels | Reduces heat loss |
|  | Shivering (somatic motor activation of skeletal muscle) | Heat production |
|  | Non-shivering thermogenesis in brown adipose tissue via sympathetic norepinephrine (UCP1) | Heat production |
|  | Piloerection (in furred mammals) | Increases insulation |
|  | Behavioral responses (seek warmth, add clothing) | Reduce heat loss |
| **Heat** | Vasodilation of skin vessels (reduced sympathetic vasoconstrictor tone) | Increases heat loss |
|  | Sweating via sympathetic cholinergic fibers to eccrine glands | Evaporative cooling |
|  | Panting (in dogs and many other mammals) | Evaporative cooling |
|  | Behavioral responses (shade, water, less activity) | Reduce heat gain |

**Fever** arises when pyrogens (such as interleukin-1β, interleukin-6, and prostaglandin E<sub>2</sub>) shift the hypothalamic regulated temperature upward. Antipyretics such as aspirin and acetaminophen reduce prostaglandin synthesis.

**Example:** Heat balance in a resting person can be described by

$$S = M - W \pm R \pm C \pm K - E$$

where $S$ is heat storage, $M$ is metabolic heat production, $W$ is external work, $R$ is radiation, $C$ is convection, $K$ is conduction, and $E$ is evaporation. When $S = 0$, body temperature is stable. In a hot environment where radiation and convection add heat, sweating raises $E$ to offset the gain.

#### Other Homeostatic Roles

- **Blood pressure:** Baroreceptors in the carotid sinus and aortic arch send afferent signals through cranial nerves IX and X to the medulla, which adjusts autonomic output to the heart and vessels.
- **Respiration:** Chemoreceptors detect $P_{CO_2}$, pH, and $P_{O_2}$, and brainstem respiratory centers adjust ventilation.
- **Fluid and osmotic balance:** Hypothalamic osmoreceptors regulate thirst and antidiuretic hormone (ADH) release.
- **Feeding and energy balance:** Hypothalamic circuits respond to leptin, insulin, and ghrelin.
- **Hypothalamic-pituitary link:** Neurosecretory cells control the pituitary gland and thus connect the nervous and endocrine systems.

### Autonomic Nervous System Comparison

| Feature | Sympathetic | Parasympathetic |
| --- | --- | --- |
| Origin | Thoracolumbar spinal cord (T1 to L2) | Craniosacral (cranial nerves III, VII, IX, X; sacral S2 to S4) |
| Ganglia | Near the spinal cord (paravertebral chain), and prevertebral ganglia | Near or within target organs |
| Preganglionic fiber | Short; releases ACh | Long; releases ACh |
| Postganglionic fiber | Long; mainly releases norepinephrine (sweat glands: ACh) | Short; releases ACh |
| General effect | "Fight or flight": increased heart rate, pupil dilation, bronchodilation | "Rest and digest": decreased heart rate, increased digestion |
| Thermoregulation | Vasoconstriction, sweating, brown fat activation | Minor direct role |

### Nervous Tissue Across Animals

- **Cnidarians:** A diffuse **nerve net** without a centralized brain.
- **Flatworms:** Cephalization with a simple brain and ventral nerve cords.
- **Annelids and arthropods:** Ventral nerve cord with segmental **ganglia** and a dorsal brain.
- **Mollusks:** Ganglia that are highly developed in cephalopods, which have large brains and giant axons. The squid giant axon (up to about 1 mm in diameter) was used by Hodgkin and Huxley to characterize action potentials.
- **Vertebrates:** A dorsal hollow nerve cord with a brain divided into forebrain, midbrain, and hindbrain.
- **Myelin:** Present in vertebrates (the major advantage for speed), and some invertebrates such as certain crustaceans have myelin-like sheaths.

### Development and Regeneration

Nervous tissue forms through **neurulation**. The neural plate folds into the **neural tube**, which becomes the CNS, and the **neural crest** gives rise to many PNS components (sensory neurons, Schwann cells, autonomic ganglia, and adrenal medulla cells).

- **Neurogenesis:** In adult mammals, neurogenesis persists in limited regions (the hippocampal dentate gyrus and the subventricular zone), though its extent in adult humans is debated [Inference].
- **Regeneration:** PNS axons can regenerate after injury, guided by Schwann cells (including **Wallerian degeneration** of the distal segment). CNS regeneration is limited by inhibitory molecules in myelin, glial scars, and a weaker intrinsic growth response.

### Disorders of Nervous Tissue

| Disorder | Features |
| --- | --- |
| **Alzheimer's disease** | Neurodegeneration with amyloid-β plaques and tau tangles |
| **Parkinson's disease** | Loss of dopaminergic neurons in the substantia nigra |
| **Multiple sclerosis** | Autoimmune demyelination of CNS |
| **Epilepsy** | Recurrent seizures from abnormal synchronous firing |
| **Stroke** | Interruption of blood supply causing neuronal death |
| **Amyotrophic lateral sclerosis (ALS)** | Degeneration of motor neurons |
| **Peripheral neuropathy** | Damage to peripheral nerves (diabetes, toxins, nutritional deficits) |
| **Meningitis** | Infection or inflammation of meninges |
| **Heat stroke and hypothermia** | Failure of thermoregulation with CNS dysfunction |

### Quantitative Examples and Simulation

#### Conduction Time

**Example:** A signal travels along a 1.0 m myelinated A-alpha motor axon at 100 m/s and along a 1.0 m unmyelinated C fiber at 1 m/s.

$$t_{A\alpha} = \frac{1.0\ \text{m}}{100\ \text{m/s}} = 0.010\ \text{s} = 10\ \text{ms}$$



$$t_C = \frac{1.0\ \text{m}}{1\ \text{m/s}} = 1.0\ \text{s}$$

The myelinated fiber is about 100 times faster.

#### Leaky Integrate-and-Fire Model

A simple model of a neuron's subthreshold behavior treats the membrane as a capacitor with a leak:

$$\tau_m \frac{dV}{dt} = -(V - V_{rest}) + R_m I(t)$$

where $\tau_m = R_m C_m$ is the membrane time constant. When $V$ reaches a threshold, a spike is recorded and $V$ resets.

**Example:**

```python
import numpy as np

# Leaky integrate-and-fire neuron (illustrative parameters)
dt = 0.1          # ms
T = 200           # ms
tau_m = 10.0      # membrane time constant (ms)
R_m = 10.0        # membrane resistance (MOhm)
V_rest = -70.0    # mV
V_th = -55.0      # threshold (mV)
V_reset = -75.0   # reset (mV)
I_ext = 2.0       # constant input current (nA)

steps = int(T / dt)
V = np.full(steps, V_rest)
spikes = []

for t in range(1, steps):
    dV = (-(V[t-1] - V_rest) + R_m * I_ext) / tau_m
    V[t] = V[t-1] + dV * dt
    if V[t] >= V_th:
        spikes.append(t * dt)
        V[t] = V_reset

print(f"Number of spikes: {len(spikes)}")
print(f"Mean firing rate: {len(spikes) / (T / 1000):.1f} Hz")
print(f"First spike times (ms): {[round(s, 1) for s in spikes[:3]]}")
```

**Output:** Exact numbers depend on the integration scheme and parameters; with these values the steady-state voltage for the input would be $V_{rest} + R_m I = -50$ mV, which exceeds threshold, so the model fires regularly at a rate of a few tens of Hz. This is a toy model that omits ion channel dynamics, refractory periods, and adaptation.

### Methods for Studying Nervous Tissue

| Method | Use |
| --- | --- |
| **Nissl stain, H&E** | Cell bodies and general histology |
| **Golgi stain, Cajal silver stain** | Complete morphology of individual neurons |
| **Myelin stains (Luxol fast blue)** | Myelinated tracts |
| **Immunohistochemistry** | Markers such as NeuN (neurons), GFAP (astrocytes), Iba1 (microglia), MBP (myelin) |
| **Patch-clamp electrophysiology** | Currents and potentials in single cells |
| **Extracellular recording and EEG** | Population activity and brain rhythms |
| **Calcium and voltage imaging** | Activity of many neurons simultaneously |
| **Optogenetics and chemogenetics** | Control of defined neuronal populations |
| **fMRI, PET, CT** | Non-invasive imaging of structure and activity |
| **Single-cell RNA sequencing** | Cell type classification |
| **Electron microscopy and connectomics** | Synaptic-level wiring maps |

Work with animals or human participants requires ethical approval and compliance with applicable regulations.

### Comparison With Other Tissue Types

| Feature | Nervous | Epithelial | Connective | Muscle |
| --- | --- | --- | --- | --- |
| Main cells | Neurons, glia | Epithelial cells | Fibroblasts, adipocytes, blood cells | Myocytes |
| ECM | Minimal | Minimal (basement membrane) | Abundant | Moderate |
| Excitability | Highest; conducts APs | Low | Low | High; contracts |
| Regeneration | Very limited in CNS, better in PNS | High | Variable | Limited in cardiac, moderate in skeletal |
| Main role | Signaling and integration | Covering, secretion, absorption | Support, storage, transport | Movement |

### Practical Exercises

1. **Neuron identification:** Examine prepared slides of a spinal cord cross-section (motor neurons with Nissl bodies) and a peripheral nerve (longitudinal and transverse sections), and identify soma, axons, myelin, and Schwann cells.
2. **Nernst calculation:** Compute the equilibrium potentials for K⁺, Na⁺, and Cl⁻ using given concentrations, then predict how raising extracellular K⁺ would change the resting potential.
3. **Action potential analysis:** Use a recorded or simulated AP trace to measure threshold, peak, duration, and undershoot.
4. **Two-point discrimination or thermal sensation test:** Test cold and warm sensitivity on different skin regions using safe, mild stimuli, and relate the results to receptor density. Avoid extreme temperatures.
5. **Reflex test:** Test the patellar reflex in a classroom demonstration and describe the arc.
6. **Homeostasis diagram:** Draw a negative feedback loop for cold exposure showing receptor, integrator, effector, and response.

Results depend on individual variation, conditions, and methods. Experiments on humans require informed consent and supervision.

### Common Misconceptions

- Neurons are not the only cells in the nervous system; glia are numerous and have active roles in signaling, metabolism, and immune defense.
- Action potentials do not get larger with stronger stimuli; intensity is encoded by frequency and recruitment.
- Humans do not use only 10% of their brain; imaging and lesion studies show activity throughout the brain.
- Myelin does not cover the entire axon; nodes of Ranvier are essential gaps.
- Electrical signals in neurons are not the same as the flow of electrons in a wire; they are ion movements across membranes.
- Neurons do not all release one fixed neurotransmitter and nothing else; co-release of multiple transmitters and peptides is common.
- The brain does not stop producing new neurons completely in adulthood in all mammals, though the extent in humans is debated.
- The hypothalamus does not act alone in thermoregulation; skin and spinal thermoreceptors, brainstem circuits, and behavior also contribute.

**Key Points**

- Nervous tissue consists of neurons, which conduct signals, and glial cells, which support them.
- The nervous system divides into the CNS and PNS, and the PNS contains somatic, autonomic, and enteric components.
- Resting potential arises from ion gradients, K⁺ leak channels, and the Na⁺/K⁺-ATPase, and can be described with the Nernst and GHK equations.
- Action potentials are all-or-none events driven by voltage-gated Na⁺ and K⁺ channels, and propagate faster in large and myelinated axons through saltatory conduction.
- Chemical synapses use neurotransmitters and receptors (ionotropic and metabotropic), and plasticity such as LTP underlies learning.
- Glia perform myelination, ion buffering, barrier formation, immune defense, and CSF production.
- Nervous tissue is central to homeostasis through sensors, integrators (especially the hypothalamus), and effectors in negative feedback loops.
- Thermoregulation uses thermoreceptors, hypothalamic integration, and autonomic and somatic effectors such as vasomotion, sweating, shivering, and brown fat thermogenesis.

**Conclusion**

Nervous tissue is specialized for rapid, precise communication. Its excitable neurons convert stimuli into electrical and chemical signals, and its glial cells supply structural, metabolic, and protective support. Through reflex arcs and integrative centers such as the hypothalamus, the nervous system senses internal and external conditions and coordinates effector responses that maintain homeostasis, including stable body temperature. Understanding membrane electrophysiology, synaptic transmission, and neural circuits provides the foundation for explaining both normal physiology and neurological disease.

**Related Topics**

- Muscle tissue and excitation-contraction coupling
- Epithelial tissue and sensory epithelia
- Endocrine system and neuroendocrine integration
- Autonomic nervous system and visceral reflexes
- Sensory physiology and transduction
- Brain structure, hypothalamic function, and sleep-wake regulation
- Synaptic plasticity, learning, and memory
- Thermoregulation in endotherms and ectotherms
- Neurodegenerative and demyelinating diseases
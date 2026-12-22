## Learning and Memory


### Overview

Learning is the process by which experience produces lasting changes in behavior or in the nervous system. Memory is the encoding, storage, consolidation, and retrieval of those changes. The biological study of learning and memory spans several levels: behavioral paradigms, brain systems (hippocampus, amygdala, striatum, cerebellum, neocortex), cellular and synaptic mechanisms (long-term potentiation, long-term depression), molecular cascades (kinases, transcription factors, protein synthesis), and structural changes (dendritic spines, engram cell ensembles).

**Key Points**

- Memory is not a single faculty. It is divided into **declarative (explicit)** and **nondeclarative (implicit)** systems that rely on partially distinct brain structures.
- **Synaptic plasticity**, the experience-dependent change in synaptic strength, is the leading cellular mechanism proposed for information storage.
- **Long-term potentiation (LTP)** at glutamatergic synapses requires NMDA receptor activation, calcium influx, kinase signaling, and AMPA receptor trafficking.
- Short-term changes rely on covalent modification of existing proteins. Long-term changes require gene transcription, new protein synthesis, and structural remodeling.
- Newly formed memories are labile and undergo **consolidation** (synaptic and systems level). Retrieved memories can become labile again and undergo **reconsolidation**.
- Disorders such as Alzheimer's disease, amnesia, and post-traumatic stress disorder illustrate how disruptions at different levels alter memory.

```mermaid
flowchart TD
    A["Sensory input"] --> B["Sensory memory (milliseconds to seconds)"]
    B -->|"attention"| C["Working memory (seconds, limited capacity)"]
    C -->|"encoding"| D["Long-term memory"]
    D --> E["Declarative (explicit)"]
    D --> F["Nondeclarative (implicit)"]
    E --> E1["Episodic"]
    E --> E2["Semantic"]
    F --> F1["Procedural skills and habits"]
    F --> F2["Priming"]
    F --> F3["Classical conditioning"]
    F --> F4["Non-associative learning"]
    D -->|"retrieval"| C
```

### Types of Learning

| Type | Definition | Example |
| --- | --- | --- |
| **Habituation** | Decreased response to a repeated, harmless stimulus | Reduced gill-withdrawal reflex in *Aplysia* after repeated light touch |
| **Sensitization** | Increased response to many stimuli after a strong or noxious stimulus | Enhanced withdrawal after tail shock in *Aplysia* |
| **Classical (Pavlovian) conditioning** | A neutral conditioned stimulus (CS) acquires the ability to elicit a response through pairing with an unconditioned stimulus (US) | Tone paired with footshock produces conditioned freezing |
| **Operant (instrumental) conditioning** | Behavior is shaped by its consequences (reward or punishment) | Rat presses a lever for food |
| **Spatial learning** | Acquisition of an internal map of the environment | Morris water maze performance |
| **Observational/social learning** | Learning by watching others | Song learning in juvenile songbirds |
| **Perceptual and motor learning** | Improvement with practice in sensory discrimination or motor skills | Mirror-drawing, piano practice |

### Classification of Memory

#### By Duration

- **Sensory memory:** Brief (milliseconds to a few seconds) buffers for iconic (visual) and echoic (auditory) information.
- **Short-term and working memory:** Short-term memory holds a small amount of information for seconds. **Working memory** (Baddeley and Hitch) is an active system for manipulating information. It includes a phonological loop, visuospatial sketchpad, central executive, and episodic buffer. Classic estimates suggest a capacity of about 7 ± 2 items (Miller), and more recent estimates suggest about 4 chunks (Cowan). Estimates vary with task and definition.
- **Long-term memory:** Storage lasting from minutes to a lifetime, with no clearly defined capacity limit.

#### By Content (Squire's Taxonomy)

| Category | Subtypes | Principal brain structures |
| --- | --- | --- |
| **Declarative (explicit)** | Episodic (events), semantic (facts) | Medial temporal lobe (hippocampus, entorhinal, perirhinal, parahippocampal cortices), neocortex, diencephalon |
| **Procedural (implicit)** | Skills and habits | Striatum (dorsal), motor cortex, cerebellum |
| **Priming** | Perceptual and conceptual priming | Neocortex |
| **Emotional conditioning** | Fear and affective associations | Amygdala |
| **Skeletal-muscle conditioning** | Eyeblink conditioning | Cerebellum |
| **Non-associative learning** | Habituation, sensitization | Reflex pathways |

### Neuroanatomy of Memory Systems

#### Hippocampal Formation

The hippocampus is a medial temporal lobe structure essential for forming new declarative memories. Its principal circuitry is the **trisynaptic loop**:

1. **Entorhinal cortex (layer II)** projects via the **perforant path** to dentate gyrus granule cells.
2. **Dentate gyrus** granule cells project via **mossy fibers** to CA3 pyramidal neurons.
3. **CA3** pyramidal neurons project via **Schaffer collaterals** to CA1 pyramidal neurons (and also have extensive recurrent collaterals).
4. **CA1** projects to the subiculum and entorhinal cortex (layer V), returning output to neocortex.

```mermaid
flowchart LR
    EC2["Entorhinal cortex (layer II)"] -->|"perforant path"| DG["Dentate gyrus"]
    DG -->|"mossy fibers"| CA3["CA3"]
    CA3 -->|"Schaffer collaterals"| CA1["CA1"]
    CA1 --> SUB["Subiculum"]
    SUB --> EC5["Entorhinal cortex (deep layers)"]
    EC2 -->|"temporoammonic path"| CA1
    CA3 -->|"recurrent collaterals"| CA3
```

Proposed computational roles:

- **Dentate gyrus:** Pattern separation, making similar inputs more distinct (aided by sparse activity and adult neurogenesis).
- **CA3:** Pattern completion, retrieving a full stored pattern from a partial cue, via recurrent collaterals (autoassociative network).
- **CA1:** Comparison and output, integrating CA3 and entorhinal input.

**Spatial cells.** Place cells in the hippocampus (O'Keefe) fire when an animal occupies a specific location. Grid cells in the medial entorhinal cortex (Moser and Moser) fire in a hexagonal lattice pattern. Head-direction cells, boundary/border cells, and speed cells contribute to a spatial map. The 2014 Nobel Prize in Physiology or Medicine recognized these discoveries.

#### Other Key Structures

- **Amygdala:** Basolateral complex and central nucleus mediate emotional learning, particularly fear conditioning, and modulate consolidation of memories in other regions.
- **Striatum:** Supports stimulus-response habits and reinforcement learning, with dopaminergic input from the substantia nigra pars compacta and ventral tegmental area.
- **Cerebellum:** Supports timing-dependent motor learning, including eyeblink conditioning and the vestibulo-ocular reflex.
- **Prefrontal cortex:** Supports working memory, strategic encoding and retrieval, and executive control.
- **Perirhinal and parahippocampal cortices:** Support object/item recognition and contextual/spatial information, respectively.
- **Neocortex:** Serves as the major long-term repository of consolidated declarative memories.
- **Thalamus and mammillary bodies (Papez circuit):** Damage contributes to diencephalic amnesia such as Korsakoff syndrome.

**Key Points**

- Case **H.M.** (Henry Molaison), who underwent bilateral medial temporal lobe resection in 1953, showed profound anterograde amnesia for new declarative memories with preserved working memory, intelligence, and procedural learning (e.g., mirror tracing). His case demonstrated that memory is separable from other cognitive functions and that distinct memory systems exist.
- **Retrograde amnesia** (loss of previously stored memories) is often temporally graded after hippocampal damage, with older memories relatively spared, which is evidence for systems consolidation.

### Cellular Basis: Learning in *Aplysia*

Eric Kandel and colleagues studied the **gill-withdrawal reflex** of the sea slug *Aplysia californica*, which has large, identifiable neurons. Sensory neurons (siphon) synapse directly onto motor neurons (gill), with modulation by facilitatory interneurons.

| Process | Mechanism |
| --- | --- |
| **Habituation** | Repeated stimulation reduces neurotransmitter release from the sensory neuron (decreased presynaptic Ca²⁺ channel activity and vesicle availability) |
| **Short-term sensitization** | Serotonin (5-HT) from facilitatory interneurons activates a G protein-coupled receptor, raising cAMP and activating **PKA**. PKA phosphorylates K⁺ channels (reducing K⁺ current), prolonging the action potential and increasing Ca²⁺ influx and transmitter release. Minutes in duration |
| **Long-term sensitization** | Repeated 5-HT pulses cause PKA and MAPK to translocate to the nucleus, phosphorylate **CREB-1** (activator) and relieve **CREB-2** (repressor). CREB drives immediate early genes (e.g., *C/EBP*), leading to new protein synthesis and **growth of new synaptic varicosities**. Days to weeks in duration |

This work illustrates a general principle: short-term memory arises from modification of existing proteins, and long-term memory requires gene expression and structural change. Kandel shared the 2000 Nobel Prize in Physiology or Medicine.

### Synaptic Plasticity

#### Hebb's Postulate

Donald Hebb (1949) proposed that when a presynaptic cell repeatedly or persistently takes part in firing a postsynaptic cell, the efficacy of that synapse increases. It is often summarized as "cells that fire together wire together." Hebbian learning can be written as a simple rule:

$$\Delta w_{ij} = \eta\, x_i\, y_j$$

where $w_{ij}$ is the synaptic weight, $x_i$ is presynaptic activity, $y_j$ is postsynaptic activity, and $\eta$ is a learning rate.

#### Long-Term Potentiation (LTP)

LTP was first described by Bliss and Lømo (1973) in the rabbit dentate gyrus: a brief high-frequency (tetanic) stimulation of the perforant path produced a lasting increase in synaptic response.

**Properties of NMDA receptor-dependent LTP at CA3–CA1 synapses:**

- **Cooperativity:** Enough afferents must be active together to depolarize the postsynaptic cell.
- **Associativity:** A weak input can be potentiated if paired with strong activity at a neighboring input.
- **Input specificity:** Only the stimulated synapses are potentiated.
- **Persistence:** It can last hours in slices and days to weeks or longer in vivo.

**Molecular mechanism (early-phase LTP, E-LTP):**

1. Glutamate released from the presynaptic terminal binds **AMPA receptors** (Na⁺ influx, depolarization) and **NMDA receptors**.
2. At resting potential, NMDA receptors are blocked by extracellular **Mg²⁺**. Sufficient postsynaptic depolarization relieves the block. The NMDA receptor therefore acts as a **coincidence detector** of presynaptic glutamate release and postsynaptic depolarization.
3. **Ca²⁺ enters** through the unblocked NMDA receptor and rises in the dendritic spine.
4. Ca²⁺ binds calmodulin and activates **CaMKII**, which autophosphorylates at Thr286 and becomes persistently active. Other kinases (PKC, PKA, Src-family kinases) also contribute.
5. Active CaMKII phosphorylates AMPA receptor subunits (e.g., GluA1 at Ser831) to increase channel conductance and promotes **insertion of additional AMPA receptors** into the postsynaptic density (exocytosis from recycling endosomes, lateral diffusion, and anchoring through PSD-95 and TARPs such as stargazin).
6. The result is a larger postsynaptic response to the same amount of glutamate.

**Late-phase LTP (L-LTP):** Lasts beyond roughly 3 hours and requires transcription and protein synthesis. Sustained cAMP/PKA, MAPK/ERK, and Ca²⁺ signaling activate **CREB** and other transcription factors, inducing immediate early genes (e.g., *Arc*, *c-fos*, *Zif268/Egr1*, *BDNF*) and plasticity-related proteins. Local dendritic translation also occurs. The **synaptic tagging and capture** hypothesis (Frey and Morris) proposes that a stimulated synapse is "tagged" and captures plasticity-related proteins produced elsewhere in the cell, explaining how a weak stimulus can persist if a strong one occurs nearby in time.

**Structural plasticity:** LTP is accompanied by enlargement of dendritic spine heads, actin cytoskeleton remodeling, and in some conditions formation of new spines. Persistent maintenance of LTP has been linked to atypical PKC isoform **PKMζ** and to other mechanisms, although the exact role of PKMζ is disputed because knockout mice show intact LTP and memory.

```mermaid
flowchart TD
    A["Presynaptic glutamate release"] --> B["AMPA receptor activation and depolarization"]
    B --> C["Mg2+ block of NMDA receptor relieved"]
    A --> C
    C --> D["Ca2+ influx into spine"]
    D --> E["Calmodulin, CaMKII, PKC activation"]
    E --> F["AMPA receptor phosphorylation and insertion"]
    F --> G["Early LTP: larger EPSP"]
    D --> H["cAMP / PKA / MAPK signaling"]
    H --> I["CREB activation and gene expression"]
    I --> J["Protein synthesis and spine growth"]
    J --> K["Late LTP: persistent potentiation"]
```

#### Long-Term Depression (LTD)

LTD is a lasting decrease in synaptic strength. In hippocampal CA1, low-frequency stimulation (about 1 Hz for several minutes) produces a modest, prolonged Ca²⁺ rise that preferentially activates the phosphatases **calcineurin** and **PP1**, leading to dephosphorylation of AMPA receptors and their **removal (endocytosis)** from the synapse. Other forms of LTD depend on metabotropic glutamate receptors (mGluR-LTD) or endocannabinoid signaling. In the cerebellum, parallel fiber–Purkinje cell LTD (coincident with climbing fiber activity) underlies certain forms of motor learning.

#### Calcium Threshold: The BCM Perspective

The magnitude and temporal pattern of postsynaptic Ca²⁺ determines the direction of plasticity: low-to-moderate elevations favor LTD, and large elevations favor LTP. The **Bienenstock–Cooper–Munro (BCM)** theory formalizes this with a sliding modification threshold $\theta_M$:

$$\frac{dw}{dt} = \eta\, x\, \phi(y, \theta_M)$$

where $\phi(y,\theta_M) < 0$ for $y < \theta_M$ (depression) and $\phi > 0$ for $y > \theta_M$ (potentiation), and $\theta_M$ shifts with the history of postsynaptic activity to stabilize the network.

#### Spike-Timing-Dependent Plasticity (STDP)

In STDP, the relative timing of presynaptic and postsynaptic spikes determines the sign of change. When the presynaptic spike precedes the postsynaptic spike by a few to tens of milliseconds, LTP occurs (causal pairing). When the order is reversed, LTD occurs. A common phenomenological window function is:

$$\Delta w(\Delta t) = \begin{cases} A_+ e^{-\Delta t/\tau_+}, & \Delta t > 0 \\ -A_- e^{\Delta t/\tau_-}, & \Delta t < 0 \end{cases}$$

where $\Delta t = t_{post} - t_{pre}$. Typical time constants are on the order of 10–20 ms, though they vary by synapse type and preparation.

**Example**

The following Python code simulates STDP weight changes for spike-pair timings.

```python
import numpy as np

A_plus, A_minus = 0.010, 0.012      # amplitudes (A_minus slightly larger for stability)
tau_plus, tau_minus = 17.0, 34.0    # ms (illustrative values)

def stdp(delta_t):
    """delta_t = t_post - t_pre in ms"""
    if delta_t > 0:
        return A_plus * np.exp(-delta_t / tau_plus)
    elif delta_t < 0:
        return -A_minus * np.exp(delta_t / tau_minus)
    return 0.0

for dt in [-40, -20, -10, -5, 5, 10, 20, 40]:
    print(f"dt = {dt:>4} ms -> dw = {stdp(dt):+.5f}")
```

**Output**

```text
dt =  -40 ms -> dw = -0.00370
dt =  -20 ms -> dw = -0.00666
dt =  -10 ms -> dw = -0.00894
dt =   -5 ms -> dw = -0.01036
dt =    5 ms -> dw = +0.00745
dt =   10 ms -> dw = +0.00555
dt =   20 ms -> dw = +0.00309
dt =   40 ms -> dw = +0.00095
```

Positive $\Delta t$ (pre before post) yields potentiation, and negative $\Delta t$ yields depression. The magnitude decays with increasing separation. Exact values depend on the parameters chosen, which here are illustrative and not taken from a specific experimental dataset.

#### Homeostatic Plasticity

Hebbian LTP and LTD are inherently destabilizing (positive feedback), so neurons also use compensatory mechanisms:

- **Synaptic scaling:** Prolonged activity blockade increases the strength of all synapses on a neuron multiplicatively (via AMPA receptor accumulation), and prolonged hyperactivity decreases it (Turrigiano). Scaling preserves relative differences between synaptic weights.
- **Intrinsic plasticity:** Changes in ion channel expression alter neuronal excitability.
- **Metaplasticity:** Prior activity alters the ease with which later LTP or LTD can be induced.
- **Inhibitory plasticity:** Changes at GABAergic synapses help maintain excitation–inhibition balance.

### Molecular Players in Memory Consolidation

| Molecule | Role | Evidence |
| --- | --- | --- |
| **NMDA receptor (GluN1/GluN2A/GluN2B)** | Coincidence detection and Ca²⁺ entry | CA1-specific NR1 knockout impairs LTP and spatial learning (Tonegawa); NR2B overexpression ("Doogie mice") enhances learning |
| **CaMKII** | Decodes Ca²⁺ signals; phosphorylates AMPAR | α-CaMKII mutant mice show impaired LTP and spatial learning |
| **PKA/cAMP** | Late-phase plasticity, CREB activation | Required for L-LTP and long-term memory in rodents and *Drosophila* |
| **CREB** | Transcription factor for memory genes | Disruption impairs long-term (not short-term) memory in *Aplysia*, *Drosophila*, and mice |
| **MAPK/ERK** | Links synaptic activity to nuclear transcription | Inhibition blocks consolidation in several paradigms |
| **BDNF–TrkB** | Supports LTP, spine growth, and survival | BDNF supports L-LTP; the Val66Met human polymorphism is associated with altered hippocampal function |
| **Arc/Arg3.1** | Immediate early gene regulating AMPAR endocytosis | Required for consolidation; induced by learning |
| **Protein synthesis (mTOR, eIF2α, CPEB)** | Local translation of plasticity-related proteins | Anisomycin blocks long-term memory consolidation when given near training |
| **Calcineurin, PP1** | Phosphatases promoting LTD; constrain memory formation | Calcineurin inhibitors facilitate LTP and some memories |
| **Neuromodulators (dopamine, noradrenaline, acetylcholine)** | Gate plasticity, signal salience, reward, and novelty | Dopamine D1/D5 receptor activation enhances L-LTP |

**Key Points**

- A conserved cAMP–PKA–CREB pathway is implicated in long-term memory across invertebrates and vertebrates, although other pathways are also required.
- Because many of these molecules also serve non-mnemonic functions, interpreting knockout and pharmacological results requires care. Behavioral deficits may reflect changes in attention, motivation, or sensorimotor function.

### Memory Consolidation, Reconsolidation, and Systems Organization

#### Synaptic (Cellular) Consolidation

Occurs over minutes to hours after learning and depends on kinase signaling, transcription, and protein synthesis. Interference such as protein synthesis inhibitors, electroconvulsive shock, or certain drugs shortly after training prevents long-term retention without eliminating short-term memory.

#### Systems Consolidation

Occurs over days to years as memories become gradually independent of the hippocampus.

- **Standard consolidation model:** The hippocampus initially binds distributed cortical representations. Through repeated reactivation (especially during sleep), cortico-cortical connections strengthen until the memory can be retrieved without the hippocampus.
- **Multiple trace theory / transformation hypothesis:** The hippocampus remains involved in retrieving detailed episodic memories indefinitely, while semantic or gist-like memories become hippocampus-independent.
- **Complementary learning systems (McClelland, McNaughton, O'Reilly):** A fast-learning hippocampal system rapidly stores specific episodes, while a slow-learning neocortical system gradually extracts statistical regularities through interleaved replay. This avoids catastrophic interference.

**Sleep and replay.** Hippocampal place-cell sequences that occurred during waking are replayed in compressed form during **sharp-wave ripples** in slow-wave sleep and quiet wakefulness. Coordinated hippocampal ripples, thalamocortical spindles, and cortical slow oscillations are proposed to support consolidation. Disrupting ripples impairs memory in rodents. Human evidence also supports a role for sleep in consolidation, though the details of mechanism are still under investigation.

#### Reconsolidation

Retrieval can return a consolidated memory to a labile state that requires protein synthesis to restabilize (Nader, Schafe, and LeDoux, 2000, in amygdala-dependent fear memory). Blocking restabilization can weaken the memory in some experimental conditions. Reconsolidation is being studied for clinical applications, such as PTSD, but boundary conditions and reproducibility in humans remain under active investigation. Whether reconsolidation represents erasure or merely impaired expression of the memory is debated.

### Engrams: Physical Memory Traces

An **engram** (Semon, 1904; Lashley's search for it) is the physical substrate of a specific memory. Modern techniques label and manipulate neurons that were active during learning:

- **Activity-dependent labeling:** Immediate early gene promoters (e.g., *c-fos*, *Arc*) drive expression of a tag (e.g., a tetracycline transactivator system or CreER) in recently active neurons.
- **Optogenetic reactivation:** Artificially stimulating labeled dentate gyrus neurons that were active during fear conditioning can induce freezing in a neutral context (Liu, Ramirez, and Tonegawa, 2012).
- **Silent engrams:** In some amnesia models, engram cells exist but cannot be retrieved by natural cues, while direct optogenetic stimulation can still trigger recall, suggesting some amnesias reflect retrieval failure.
- **Allocation:** Neurons with higher CREB activity or excitability at the time of learning are preferentially recruited into an engram (Silva and colleagues).

Engrams are thought to be distributed across multiple brain regions, with engram cell ensembles connected by strengthened synapses. Caution is warranted in generalizing rodent engram findings to complex human memories.

### Learning Theories and Computational Models

#### Reinforcement Learning and Dopamine

Dopamine neurons of the midbrain encode a **reward prediction error (RPE)** (Schultz, Dayan, and Montague):

$$\delta_t = r_t + \gamma V(s_{t+1}) - V(s_t)$$

where $r_t$ is reward received, $V(s)$ is the estimated value of state $s$, and $\gamma$ is a discount factor. Positive $\delta$ (better than expected) increases dopamine firing, and negative $\delta$ (worse than expected) decreases it. The value estimate updates as:

$$V(s_t) \leftarrow V(s_t) + \alpha\,\delta_t$$

with learning rate $\alpha$. This temporal-difference framework accounts for many features of conditioning and habit learning.

**Example**

The following code simulates a simple Rescorla–Wagner/TD-style learning of a cue-reward association.

```python
import numpy as np

alpha = 0.2      # learning rate
V = 0.0          # value of cue
reward = 1.0     # reward delivered every trial

history = []
for trial in range(1, 11):
    delta = reward - V          # prediction error (single-step case)
    V += alpha * delta
    history.append((trial, delta, V))

for t, d, v in history:
    print(f"Trial {t:>2}: prediction error = {d:.3f}, value = {v:.3f}")
```

**Output**

```text
Trial  1: prediction error = 1.000, value = 0.200
Trial  2: prediction error = 0.800, value = 0.360
Trial  3: prediction error = 0.640, value = 0.488
Trial  4: prediction error = 0.512, value = 0.590
Trial  5: prediction error = 0.410, value = 0.672
Trial  6: prediction error = 0.328, value = 0.738
Trial  7: prediction error = 0.262, value = 0.790
Trial  8: prediction error = 0.210, value = 0.832
Trial  9: prediction error = 0.168, value = 0.866
Trial 10: prediction error = 0.134, value = 0.893
```

The prediction error shrinks as the cue comes to predict the reward, mirroring the decline of dopamine responses to a fully predicted reward. The learned value follows $V_n = 1 - (1-\alpha)^n$.

#### Forgetting

Hermann Ebbinghaus (1885) measured retention of nonsense syllables and described a roughly exponential-like forgetting curve, often modeled as:

$$R(t) = e^{-t/S}$$

where $R$ is retention, $t$ is elapsed time, and $S$ is memory strength (stability). Empirical forgetting curves are often better fit by power functions, and retention depends heavily on material and rehearsal. Spaced repetition and retrieval practice (the testing effect) improve retention.

Proposed biological causes of forgetting include **decay**, **interference** (proactive and retroactive), **retrieval failure**, and **active forgetting**, for example through dopamine-dependent mechanisms in *Drosophila* and through increased adult hippocampal neurogenesis in rodents, which can remodel existing circuits.

### Memory Disorders

| Condition | Features | Biological basis |
| --- | --- | --- |
| **Anterograde amnesia (e.g., H.M.)** | Inability to form new declarative memories | Bilateral medial temporal lobe damage |
| **Korsakoff syndrome** | Severe anterograde and variable retrograde amnesia, confabulation | Thiamine deficiency (often from chronic alcohol use) damages diencephalic structures (mammillary bodies, thalamus) |
| **Transient global amnesia** | Sudden, temporary anterograde amnesia (hours) | Mechanism uncertain; hippocampal involvement suspected |
| **Alzheimer's disease** | Progressive episodic memory loss, then wider cognitive decline | Amyloid-β plaques, tau neurofibrillary tangles, synapse and neuron loss beginning in entorhinal cortex and hippocampus; soluble amyloid-β oligomers impair LTP |
| **Vascular and other dementias** | Memory and executive impairment | Cerebrovascular damage, Lewy bodies, frontotemporal degeneration |
| **PTSD** | Intrusive, overconsolidated fear memories; impaired contextual regulation | Amygdala hyperreactivity, reduced prefrontal and hippocampal regulation |
| **Age-related memory decline** | Slower learning, reduced episodic memory | Synaptic changes, reduced neuromodulation, altered hippocampal circuits |
| **Savant-like or exceptional memory conditions** | Highly superior autobiographical memory | Rare, mechanisms not well understood |

**Therapeutic considerations.** Acetylcholinesterase inhibitors (e.g., donepezil) and the NMDA receptor antagonist memantine are used symptomatically in Alzheimer's disease. Amyloid-targeting antibody therapies exist and have been associated with modest slowing of decline in some clinical trials, with safety considerations such as amyloid-related imaging abnormalities. Efficacy and clinical utility continue to be evaluated and may vary by patient and by regulatory jurisdiction.

### Factors Influencing Learning and Memory

- **Attention and arousal:** Moderate arousal (noradrenaline, glucocorticoids acting on the amygdala) enhances consolidation of emotional memories, and excessive stress can impair retrieval and hippocampal function (an inverted-U relationship).
- **Sleep:** Supports consolidation and synaptic homeostasis. Sleep deprivation impairs encoding and consolidation.
- **Exercise:** Aerobic exercise increases BDNF, hippocampal neurogenesis in rodents, and is associated with better memory outcomes in humans.
- **Nutrition and metabolism:** Glucose, omega-3 fatty acids, and micronutrients influence neural function. Effects of supplements on healthy cognition are generally modest or inconsistent.
- **Age and development:** Infantile amnesia (poor recall of early childhood events) reflects immature hippocampal circuitry and ongoing neurogenesis. Critical and sensitive periods shape certain forms of learning.
- **Emotion:** Emotional events are typically better remembered, an effect mediated by the amygdala.
- **Learning strategies:** Spaced practice, retrieval practice, elaborative encoding, and interleaving improve retention.

### Research Methods

| Method | Application |
| --- | --- |
| Lesion studies and clinical case analysis | Dissociate memory systems (e.g., H.M.) |
| Behavioral assays: Morris water maze, fear conditioning, novel object recognition, radial arm maze, eyeblink conditioning | Test specific memory types in rodents and other species |
| Electrophysiology (slice LTP/LTD, in vivo recordings, tetrode/Neuropixels) | Measure synaptic plasticity and neural coding, including place cells |
| Genetics (knockouts, conditional and inducible alleles) | Test molecular necessity |
| Pharmacology (NMDA blockers, protein synthesis inhibitors) | Probe mechanism and temporal windows |
| Optogenetics and chemogenetics | Causally manipulate cells and circuits |
| Calcium imaging and two-photon microscopy | Track neuronal ensembles and spines over days |
| fMRI, EEG/MEG, PET | Map human memory networks and oscillations |
| Computational modeling | Test theories (attractor networks, reinforcement learning, deep-network analogies) |
| Non-invasive stimulation (TMS, tDCS) | Modulate human memory-related networks; effect sizes vary across studies |

### Limitations and Open Questions

- **Is LTP the memory mechanism?** Evidence is correlational and causal in several ways (occlusion, erasure, and induction experiments), but it remains debated whether LTP in its laboratory form is identical to memory storage in vivo.
- **Maintenance:** How memories persist for years despite protein turnover is unresolved. Proposed mechanisms include CaMKII, PKMζ, prion-like CPEB aggregates, and structural stability of spines, each with open questions.
- **Human adult neurogenesis:** Findings conflict on how much occurs and its function.
- **Reproducibility:** Some behavioral and psychological effects (e.g., certain human reconsolidation interventions) show inconsistent replication.
- **Generalization from animal models:** Species differences limit translation. Statements about humans drawn from rodent data should be treated as hypotheses [Inference].

**Conclusion**

Learning and memory emerge from interacting levels of organization. Distinct brain systems (hippocampus, amygdala, striatum, cerebellum, neocortex) support different memory types. At synapses, NMDA receptor-dependent Ca²⁺ signaling, kinase and phosphatase cascades, AMPA receptor trafficking, and gene expression change synaptic strength and structure. Consolidation stabilizes memories over hours (synaptic) to years (systems), and retrieval can destabilize them again. Computational frameworks such as Hebbian learning, STDP, and reinforcement learning capture key principles, and disorders from amnesia to Alzheimer's disease reveal the consequences of disrupting these mechanisms.

**Related Topics**

- Long-term potentiation and synaptic plasticity mechanisms
- Hippocampal circuitry and spatial navigation (place, grid, and head-direction cells)
- Fear conditioning and amygdala function
- Sleep, memory consolidation, and neural replay
- Neurotransmitter systems: glutamate, GABA, dopamine, acetylcholine
- Reinforcement learning and dopaminergic reward circuits
- Engram technology and optogenetics
- Alzheimer's disease and neurodegenerative disorders
- Executive function and working memory in the prefrontal cortex
- Brain development and critical periods
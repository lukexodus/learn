## Electrical Synapses


### Overview

An **electrical synapse** is a specialized site of direct cytoplasmic continuity between two neurons (or other excitable cells) in which ionic current and small molecules pass through clusters of intercellular channels called **gap junctions**. In contrast to a chemical synapse, where a presynaptic action potential triggers neurotransmitter release and receptor activation across a ~20 nm cleft, an electrical synapse transmits voltage changes directly. The gap between the two membranes is only about **2–4 nm**, bridged by channels that connect the two cytoplasms.

Electrical synapses were first established physiologically in the crayfish giant motor synapse (Furshpan and Potter, 1959). In vertebrates, they were later demonstrated in the goldfish Mauthner cell, the inferior olive, the retina, the thalamic reticular nucleus, and the cortex, among other regions.

**Key Points**

- Transmission is **fast** (essentially no synaptic delay, typically ≪ 0.1 ms) and can be **bidirectional**.
- The channels are built from **connexins** in vertebrates (neuronal: mainly **Connexin36, Cx36, encoded by *GJD2***) and **innexins** in invertebrates. Pannexins form related membrane channels, but they generally function as non-junctional channels.
- The postsynaptic signal is **attenuated and low-pass filtered**: a presynaptic spike produces a small, slower **coupling potential** (spikelet) in the neighbor.
- Electrical synapses support **synchronization**, rapid escape reflexes, and population oscillations, and they can be **plastic** and **modulated**.
- Coupling strength is quantified by the **coupling coefficient** and the **junctional conductance** $g_j$.
- Values given here are approximate and vary by cell type, preparation, and temperature.

---

### Prerequisites: Concepts Used Here

- **Membrane time constant** $\tau_m = R_m C_m$: The time scale over which membrane voltage changes in response to current; it sets low-pass filtering behavior.
- **Input resistance** $R_{in}$: The voltage change per unit injected current for a cell at steady state.
- **Passive electrical properties and Ohm's law**: Current through a conductance is $I = g\,\Delta V$.
- **Chemical synapse**: Transmission via vesicular neurotransmitter release and receptor activation, with a synaptic delay of roughly 0.5–several ms.

---

### Molecular Architecture of the Gap Junction

#### Hierarchy

```mermaid
flowchart TD
    A[Connexin subunit<br/>4 transmembrane helices] --> B[Connexon / hemichannel<br/>hexamer of connexins]
    B --> C[Gap junction channel<br/>two docked connexons]
    C --> D[Gap junction plaque<br/>tens to thousands of channels]
    D --> E[Electrical synapse]
```

- **Connexin (Cx)**: A four-transmembrane-domain protein (TM1–TM4) with two extracellular loops (E1, E2), a cytoplasmic loop, and cytoplasmic N- and C-termini. Named by predicted molecular mass (for example, Cx36 ≈ 36 kDa). Humans have 21 connexin genes.
- **Connexon (hemichannel)**: A hexamer of connexins in one cell's membrane. It can be **homomeric** (one connexin type) or **heteromeric**.
- **Gap junction channel**: Two connexons from adjacent cells dock head-to-head through their extracellular loops (E1/E2 interactions) to form a continuous aqueous pore.
- **Gap junction plaque**: A cluster of channels, from tens to thousands, that forms the structural basis of the synapse. A single electrical synapse typically comprises numerous channels, and the total conductance is the sum of the open channels.

#### Compatibility of Docking

| Term | Meaning |
| --- | --- |
| **Homotypic** | Both connexons made of the same connexin (for example, Cx36/Cx36) |
| **Heterotypic** | Connexons of different connexins docked together (for example, Cx45/Cx36 in some mixed contacts) |
| **Homomeric** | A connexon built of a single connexin type |
| **Heteromeric** | A connexon built of two or more connexin types |

Not all connexins can dock with one another, which creates selectivity in which cells couple.

#### Channel Properties

| Property | Typical Description |
| --- | --- |
| Pore diameter | ~1.2–2 nm (vestibule wider); permeable to ions and small molecules up to ~1 kDa |
| Permeant molecules | Inorganic ions (Na⁺, K⁺, Cl⁻, Ca²⁺), second messengers (cAMP, cGMP, IP₃), metabolites (ATP, glucose), and small dyes (Lucifer yellow, neurobiotin) |
| Unitary conductance | Varies by connexin: Cx36 ≈ 10–15 pS; Cx43 ≈ 60–100 pS; Cx26 ≈ 120 pS; Cx40 ≈ 120–200 pS [Inference: values depend on recording conditions] |
| Selectivity | Weak ion selectivity; charge and size selectivity differ by connexin |
| Gating | Voltage (Vj) gating, chemical gating (low pH, high Ca²⁺ close many channels), and phosphorylation |
| Turnover | Fast; connexin half-life is a few hours |

#### Neuronal Connexin36 (Cx36)

- The dominant neuronal gap junction protein in mammalian CNS. Associated proteins include ZO-1, ZO-2, and CaMKII-related regulatory machinery.
- Expressed in inferior olive neurons, cortical and hippocampal interneurons, thalamic reticular neurons, retinal cells (including AII amacrine cells), and pancreatic β cells.
- *Gjd2* knockout mice show reduced electrical coupling, impaired gamma oscillations, and altered retinal processing.

Other neuronal connexins include Cx45, Cx35/Cx34.7 (fish orthologs of Cx36), Cx30.2, Cx57 (horizontal cells), and Cx43/Cx30 (astrocytes).

#### Innexins in Invertebrates

Invertebrate gap junctions are formed by **innexins** (for example, *shaking-B*/*unc-7*/*unc-9* in *Drosophila* and *C. elegans*), which are structurally analogous to connexins but unrelated in sequence. In *Drosophila*, *shaking-B* mutants lose the giant fiber escape circuit's electrical transmission.

---

### Biophysics of Electrical Transmission

#### Equivalent Circuit

```mermaid
flowchart LR
    A[Cell 1<br/>Rm1 and Cm1] --- G[Junctional conductance gj]
    G --- B[Cell 2<br/>Rm2 and Cm2]
    I1[Injected or synaptic current I1] --> A
```

Each cell is modeled as a parallel $R_m$–$C_m$ circuit; the gap junction is a resistor with conductance $g_j$ (resistance $R_j = 1/g_j$) linking their interiors.

#### Coupling Coefficient

For a steady current injected into cell 1 (and a passive, isopotential model of both cells):

$$CC_{1\to2} = \frac{\Delta V_2}{\Delta V_1} = \frac{R_{in,2}\ \text{(effective)}}{R_j + R_{in,2}} = \frac{g_j}{g_j + g_{in,2}}$$

where $g_{in,2} = 1/R_{in,2}$ is the input conductance of cell 2 (the conductance of cell 2 to the extracellular space). The coefficient is **not symmetric** in general: $CC_{1\to2} \ne CC_{2\to1}$ if the two cells differ in size or input resistance. A smaller cell with a higher input resistance receives a larger fraction of the signal from a large neighbor than it contributes in the reverse direction.

Equivalently, with the coupled-pair formulation:

$$CC_{1\to2} = \frac{R_{in,2}}{R_{in,2} + R_j}$$

**Example**

Two neurons with $R_{in,1} = 200\ \text{M}\Omega$, $R_{in,2} = 100\ \text{M}\Omega$, and a gap junction resistance $R_j = 400\ \text{M}\Omega$ ($g_j = 2.5\ \text{nS}$).

$$CC_{1\to2} = \frac{100}{100 + 400} = 0.20, \qquad CC_{2\to1} = \frac{200}{200 + 400} = 0.33$$

**Output**

Depolarizing cell 1 by 10 mV at steady state produces about 2 mV in cell 2. The reverse direction transmits a larger fraction (0.33) because cell 1 has the larger input resistance. This asymmetry arises from geometry, not from channel rectification. (These values follow the simplified two-compartment steady-state model; real coupling to a dendrite or electrically distant site requires cable analysis.)

#### Low-Pass Filtering

Because the postsynaptic membrane capacitance shunts high frequencies, the transfer is a low-pass filter. For the two-compartment passive model the coupling coefficient at angular frequency $\omega$ is approximately:

$$CC(\omega) \approx \frac{CC_0}{\sqrt{1 + (\omega\,\tau_{c})^2}}, \qquad \tau_c \approx \tau_{m,2}\,(1 - CC_0)\ \text{ [Inference: depends on the model] }$$

so the **cutoff frequency** is $f_c = 1/(2\pi\tau_c)$. As a result:

- Slow signals (subthreshold potentials, after-hyperpolarizations) are transmitted efficiently.
- The fast upstroke of an action potential is attenuated and broadened, so a presynaptic spike appears in the neighbor as a small, slower **spikelet** (typically 0.1–several mV).
- Coupling efficiency depends on both $g_j$ and the cells' input resistances, which are modulated by activity and neuromodulators.

**Example (spikelet amplitude)**

A presynaptic spike of 100 mV amplitude, with an effective high-frequency coupling coefficient of 0.02 after low-pass filtering:

$$\Delta V_{post} \approx 0.02 \times 100\ \text{mV} = 2\ \text{mV}$$

**Output**

A 2 mV spikelet. In isolation, this is usually below the threshold of a postsynaptic neuron, so reliable spike transmission generally requires **convergent** coupling from many cells, summation with other inputs, or a postsynaptic cell near threshold. (The numbers here are illustrative.)

#### Rectification and Asymmetry

Some electrical synapses are **rectifying**, passing current preferentially in one direction. The classic case is the crayfish giant motor synapse (and some vertebrate junctions), where depolarization in the presynaptic cell opens channels more effectively than the reverse. Rectification can arise from heterotypic channels, differences in voltage gating, or differences in cell properties [Inference: mechanisms differ between preparations].

---

### Gating and Regulation

| Mechanism | Description | Example |
| --- | --- | --- |
| **Transjunctional voltage (Vj) gating** | Channels close at large voltage differences between cells | Cx43, Cx26; weaker for Cx36 |
| **Intracellular pH** | Acidification closes most gap junctions | Ischemia and spreading depolarization |
| **Intracellular Ca²⁺** | High Ca²⁺ closes channels (calmodulin-dependent mechanisms are implicated) | Cell injury isolates damaged cells |
| **Phosphorylation** | PKA, PKC, CaMKII, and others alter conductance and trafficking | CaMKII-dependent potentiation of Cx36 coupling |
| **Neuromodulators** | Dopamine (D1/D2), serotonin, acetylcholine, nitric oxide, and endocannabinoids modulate coupling | Dopamine uncouples AII amacrine to cone bipolar (and horizontal-cell) networks in light adaptation |
| **Lipophilic uncouplers** | Heptanol, octanol, carbenoxolone, meclofenamic acid, mefloquine, and 18β-glycyrrhetinic acid | Used experimentally; specificity is limited |
| **Mg²⁺ / polyamines / other cytoplasmic factors** | Influence Cx36 and other connexins | [Inference: effects vary] |

Because gap junction channels are weakly voltage- and chemically gated compared with voltage-gated ion channels, coupling is mostly tonically "on" but still modulated.

#### Plasticity of Electrical Synapses

- **Activity-dependent plasticity**: Patterns of coupled activity can potentiate or depress coupling. In goldfish Mauthner cell club endings, coordinated activity of electrical and glutamatergic transmission produces long-lasting potentiation of electrical coupling that is NMDA receptor- and CaMKII-dependent.
- **Thalamic reticular nucleus** coupling shows long-term depression when neurons receive activity-dependent metabotropic input, followed by mGluR-dependent changes.
- **Mixed synapses**: Many "electrical" synapses coexist with chemical synapses at the same site (for example, club endings on the Mauthner cell, and some mammalian synapses). The chemical component can regulate the electrical component through postsynaptic signaling.
- **Developmental changes**: Coupling in immature neocortex and spinal cord is widespread and decreases as chemical synapses mature, although specific interneuron networks keep strong coupling in adults.

---

### Comparison With Chemical Synapses

| Feature | Electrical Synapse | Chemical Synapse |
| --- | --- | --- |
| Cleft width | ~2–4 nm | ~20–40 nm |
| Transmission medium | Ion flow through gap junction channels | Neurotransmitter diffusing and binding receptors |
| Synaptic delay | Virtually none (≪ 0.1 ms) | ~0.5–5 ms (Ca²⁺ entry, vesicle fusion, receptor activation) |
| Direction | Usually bidirectional (sometimes rectifying) | Unidirectional |
| Sign of signal | Same sign (depolarization transmits as depolarization) | Excitatory or inhibitory, set by the receptor |
| Gain / amplification | Attenuating; cannot amplify | Can amplify (one vesicle opens many channels) |
| Signal shape | Low-pass filtered | Wide variety of time courses |
| Modifiability | Moderate; regulated by phosphorylation, modulators, and activity | High; extensive presynaptic and postsynaptic plasticity |
| Molecular machinery | Connexin/innexin channels | Vesicles, SNAREs, Ca²⁺ channels, receptors, transporters |
| Metabolic transfer | Passes small metabolites and second messengers | No direct cytoplasmic transfer |
| Typical function | Synchrony, speed, reliability | Computation, flexibility, long-term plasticity |

---

### Physiological Roles

#### 1. Fast, Reliable Escape and Reflex Circuits

- **Mauthner cell (teleost fish)**: Electrical transmission from auditory afferent (club endings) triggers a rapid C-start escape response.
- **Crayfish giant fiber system**: Electrical synapses between giant fibers and motor giants drive the tail-flip.
- **Drosophila giant fiber system**: Innexin (*shaking-B*)-dependent coupling between the giant fiber and the tergotrochanteral motor neuron mediates the escape jump.

#### 2. Synchronization and Oscillations

- **Inferior olive**: Cx36-mediated coupling synchronizes subthreshold oscillations and shapes the timing of climbing fiber inputs to cerebellar Purkinje cells.
- **Cortical and hippocampal interneurons**: Coupling among parvalbumin-positive (basket) and somatostatin-positive interneurons supports **gamma-frequency (30–80 Hz)** synchrony and sharp-wave ripple activity [Inference: the relative contribution of electrical versus chemical connectivity is still debated].
- **Thalamic reticular nucleus**: Coupling supports synchronization of spindle oscillations.
- **Respiratory rhythm generators (for example, the preBötzinger complex)**: Gap junctions contribute to population synchrony.

#### 3. Sensory Processing

- **Retina**: AII amacrine cells couple to ON cone bipolar cells through Cx36 in the rod pathway; horizontal cells are heavily coupled (Cx57 in mouse) to enlarge receptive fields; ganglion cells show coupling that correlates spike timing. Light adaptation and dopamine regulate coupling.
- **Olfactory bulb**: Mitral cell dendrodendritic coupling contributes to synchronization.
- **Electrosensory systems** and the **inner ear** also use gap junctions in some species.

#### 4. Development

Transient widespread coupling in the immature nervous system coordinates spontaneous activity waves (retina, neocortex, spinal cord), supports neurogenesis, and helps shape circuits.

#### 5. Non-Neuronal Roles

- **Glia**: Astrocytes form a large coupled syncytium (Cx43 and Cx30) that supports **spatial K⁺ buffering**, Ca²⁺ wave propagation, and metabolic distribution (for example, glucose and lactate). Oligodendrocytes couple to astrocytes (Cx47/Cx32 to Cx43/Cx30) and between myelin layers (Cx32).
- **Cardiac muscle**: Cx43 (and Cx40, Cx45) in intercalated discs enables rapid conduction through the myocardium.
- **Smooth muscle, pancreatic islets (Cx36), and liver (Cx32 and Cx26)** use gap junction coupling for coordination.

---

### Diagram: Electrical Synapse Structure

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" font-family="sans-serif" font-size="12">

<title>Electrical Synapse with Gap Junction Channels (svg_diagram)</title>

<rect width="800" height="420" fill="white" />

<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Electrical Synapse with Gap Junction Channels (svg_diagram)</text>



<rect x="40" y="50" width="720" height="130" rx="10" fill="`#ebf8ff`" stroke="`#2b6cb0`" stroke-width="2" />

<text x="70" y="80" font-weight="bold">Cell 1 cytoplasm (presynaptic spike, Vm1)</text>



<rect x="40" y="240" width="720" height="130" rx="10" fill="`#fff5f5`" stroke="`#c53030`" stroke-width="2" />

<text x="70" y="355" font-weight="bold">Cell 2 cytoplasm (coupling potential, Vm2)</text>



<rect x="40" y="180" width="720" height="60" fill="`#f7fafc`" />

<text x="640" y="214" font-size="11" fill="`#4a5568`">Gap about 2-4 nm</text>



<g stroke="`#2f855a`" stroke-width="2">

<rect x="160" y="150" width="50" height="40" fill="`#c6f6d5`" />

<rect x="160" y="230" width="50" height="40" fill="`#c6f6d5`" />

<rect x="360" y="150" width="50" height="40" fill="`#c6f6d5`" />

<rect x="360" y="230" width="50" height="40" fill="`#c6f6d5`" />

<rect x="560" y="150" width="50" height="40" fill="`#c6f6d5`" />

<rect x="560" y="230" width="50" height="40" fill="`#c6f6d5`" />

</g>



<g fill="`#fefcbf`" stroke="`#b7791f`">

<rect x="178" y="190" width="14" height="40" />

<rect x="378" y="190" width="14" height="40" />

<rect x="578" y="190" width="14" height="40" />

</g>



<g stroke="`#9b2c2c`" stroke-width="2.5">

<line x1="185" y1="140" x2="185" y2="255" />

<line x1="385" y1="140" x2="385" y2="255" />

<line x1="585" y1="140" x2="585" y2="255" />

</g>

<g fill="`#9b2c2c`">

<polygon points="185,262 178,248 192,248" />

<polygon points="385,262 378,248 392,248" />

<polygon points="585,262 578,248 592,248" />

</g>

<text x="185" y="135" text-anchor="middle" font-size="11">Gap junction channel</text>

<text x="385" y="135" text-anchor="middle" font-size="11">(connexon + connexon)</text>

<text x="585" y="135" text-anchor="middle" font-size="11">Ions and small molecules</text>

<text x="400" y="395" text-anchor="middle" font-size="11">Each channel: two connexons (hexamers of connexins) docked across the gap; current flows bidirectionally</text>

</svg>

---

### Diagram: Signal Transfer Through an Electrical Synapse

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" font-family="sans-serif" font-size="12">

<title>Spikelet and Low-Pass Filtering (svg_diagram)</title>

<rect width="800" height="380" fill="white" />

<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Spikelet and Low-Pass Filtering (svg_diagram)</text>



<text x="40" y="60" font-weight="bold">Presynaptic cell</text>

<line x1="40" y1="160" x2="760" y2="160" stroke="`#a0aec0`" stroke-dasharray="3,3" />

<path d="M40 150 L220 150 L240 148 L255 60 L275 150 L295 165 L330 152 L760 150" fill="none" stroke="`#2b6cb0`" stroke-width="3" />

<text x="262" y="52" text-anchor="middle" font-size="11">Spike (about 100 mV)</text>



<text x="40" y="215" font-weight="bold">Postsynaptic cell</text>

<line x1="40" y1="320" x2="760" y2="320" stroke="`#a0aec0`" stroke-dasharray="3,3" />

<path d="M40 315 L230 315 C250 314 262 302 275 298 C290 297 305 307 330 314 C360 316 400 315 760 315" fill="none" stroke="`#c53030`" stroke-width="3" />

<text x="300" y="285" text-anchor="middle" font-size="11">Spikelet (small, slower)</text>



<line x1="255" y1="170" x2="255" y2="300" stroke="`#718096`" stroke-dasharray="4,3" />

<text x="520" y="250" font-size="11" fill="`#4a5568`">Near-zero delay; attenuated and filtered</text>

<text x="400" y="365" text-anchor="middle" font-size="11">Amplitudes not to scale between the two traces</text>

</svg>

---

### Pathology and Pharmacology

| Condition | Gap Junction Involvement |
| --- | --- |
| **Charcot–Marie–Tooth disease, X-linked (CMTX1)** | Mutations in *GJB1* (Cx32) disrupt coupling in Schwann cells and impair myelin maintenance |
| **Non-syndromic deafness** | *GJB2* (Cx26) mutations are the most common genetic cause of hereditary hearing loss; cochlear K⁺ recycling is impaired |
| **Oculodentodigital dysplasia** | *GJA1* (Cx43) mutations |
| **Pelizaeus–Merzbacher-like disease** | *GJC2* (Cx47) mutations affect oligodendrocyte–astrocyte coupling |
| **Cardiac arrhythmia** | Altered Cx43 or Cx40 expression and localization in ischemia and heart failure slow conduction and promote reentry |
| **Epilepsy and seizure propagation** | Neuronal and astrocytic coupling can enhance synchrony; pharmacologic uncouplers (for example, carbenoxolone) have shown anti-seizure effects in some models [Unverified: translational relevance is limited] |
| **Stroke / ischemia** | Acidification and Ca²⁺ rise close channels, which can limit injury spread; open hemichannels and pannexin channels may worsen damage [Inference: roles are still being debated] |
| **Cancer** | Connexin expression changes are associated with tumor progression and the "bystander effect" [Inference: context-dependent] |

**Pharmacology**

| Agent | Effect | Caveat |
| --- | --- | --- |
| Carbenoxolone, 18β-glycyrrhetinic acid | Block many gap junctions | Off-target effects on other channels and receptors |
| Mefloquine | Fairly selective for Cx36 and Cx50 at certain concentrations | Also affects other targets |
| Quinine, quinidine | Block Cx36 | Many off-target effects |
| Heptanol, octanol | Lipophilic uncouplers | Non-selective |
| Meclofenamic acid | Gap junction blocker | Also inhibits cyclooxygenase |
| Dopamine, cAMP/PKA agonists | Modulate Cx36 coupling in a cell- and region-dependent way | Context-dependent |
| Genetic tools | Cx36 knockout; cell-specific conditional deletion | Compensation by other connexins is possible |

Because no pharmacological blocker is perfectly selective, genetic approaches and multiple controls are generally preferred.

---

### Experimental Methods

| Method | Purpose |
| --- | --- |
| **Paired whole-cell recordings** (current clamp) | Inject current in one cell and measure the response in the other to determine coupling coefficient and spikelet amplitude |
| **Voltage clamp of a cell pair** | Directly measure junctional conductance $g_j = I_j/V_j$ |
| **Dual patch of cell-attached or excised patches** | Resolve unitary channel conductance |
| **Dye coupling (neurobiotin, Lucifer yellow)** | Map coupled networks; limited by dye size and charge selectivity |
| **Fluorescence recovery after photobleaching (FRAP) / gap-FRAP** | Measure intercellular diffusion |
| **Immunohistochemistry / freeze-fracture EM** | Localize Cx36 plaques and ultrastructure |
| **Cryo-EM and X-ray crystallography** | Determine connexin channel structure (for example, Cx26 and Cx46/50 structures) |
| **Optogenetics with paired recordings** | Test whether stimulation of one cell drives coupled neighbors |
| **Computational modeling (NEURON, Brian2)** | Network simulations with gap junction conductances |

**Example (measuring junctional conductance)**

In a dual voltage clamp, cell 1 is stepped by $\Delta V_1 = 10$ mV while cell 2 is held at a constant potential. The current recorded in cell 2 is $I_2 = -50$ pA.

$$g_j = \frac{-I_2}{\Delta V_1 - \Delta V_2} = \frac{50\ \text{pA}}{10\ \text{mV}} = 5\ \text{nS}$$

**Output**

$g_j \approx 5$ nS, equivalent to roughly 300–500 open Cx36 channels at ~10–15 pS each ($5000\ \text{pS} / 12\ \text{pS} \approx 417$). This estimate assumes complete voltage clamp of cell 2 and no series-resistance error.

---

### Worked Problem

**Example**

Two coupled interneurons each have $R_{in} = 150\ \text{M}\Omega$ and $\tau_m = 15$ ms. The gap junction conductance is $g_j = 1\ \text{nS}$ ($R_j = 1000\ \text{M}\Omega$). Estimate the steady-state coupling coefficient and an approximate cutoff frequency.

Steady-state coupling:

$$CC_0 = \frac{R_{in}}{R_{in} + R_j} = \frac{150}{150 + 1000} = 0.13$$

Approximate effective coupling time constant (following the simplified relation above):

$$\tau_c \approx \tau_m (1 - CC_0) = 15 \times 0.87 \approx 13\ \text{ms}, \qquad f_c = \frac{1}{2\pi\,\tau_c} = \frac{1}{2\pi \times 0.013} \approx 12\ \text{Hz}$$

**Output**

Steady-state coupling is about 13%, so a 10 mV sustained depolarization yields ~1.3 mV in the neighbor. Frequencies above about 12 Hz are attenuated (this is a rough estimate from a simplified model), consistent with spikes appearing as small spikelets. Raising $g_j$ to 5 nS would increase $CC_0$ to $150/(150+200) \approx 0.43$. Real neurons have dendrites and nonuniform coupling sites, so cable models give more accurate results [Inference].

---

### Common Misconceptions

- **"Electrical synapses are just a primitive precursor of chemical synapses."** They are widespread in mammals, are plastic, and have specialized computational roles.
- **"Electrical transmission is always excitatory."** The sign is preserved: a hyperpolarization transmits as a hyperpolarization. Coupling can effectively inhibit a cell when a depolarized neighbor receives a hyperpolarizing input or when the coupled neighbor acts as a shunt [Inference].
- **"Transmission is perfectly symmetric."** Coupling coefficients are usually asymmetric because of differences in input resistance, and some synapses rectify.
- **"The signal is the same as the presynaptic spike."** It is attenuated and low-pass filtered into a spikelet.
- **"Gap junctions are static."** They are regulated by phosphorylation, neuromodulators, pH, Ca²⁺, and activity.
- **"Electrical synapses cannot be inhibitory or integrate information."** They contribute to integration and can combine with chemical inhibition to shape synchrony.
- **"Connexons (hemichannels) in the membrane act as gap junctions."** Unpaired hemichannels are typically closed under normal conditions; when open, they act as large non-selective pores and may be pathological.
- **"Connexin and pannexin are the same."** Pannexins have a distinct sequence and typically function as non-junctional channels (for example, ATP release).

---

**Conclusion**

Electrical synapses link cells through connexin (vertebrates) or innexin (invertebrates) channels that provide direct, fast, usually bidirectional ionic and molecular continuity. Because the coupled cells' membranes act as a low-pass filter, a presynaptic spike appears as a small, attenuated spikelet, and reliable transmission depends on junctional conductance and the input resistances of the cells. Coupling can be modulated by voltage, pH, Ca²⁺, phosphorylation, and neuromodulators, and can undergo activity-dependent plasticity. Electrical synapses underlie fast escape reflexes, network synchronization and oscillations, sensory processing, and development, and their dysfunction contributes to hearing loss, peripheral neuropathy, cardiac arrhythmia, and possibly epilepsy.

**Related Topics**

- Chemical synapses and neurotransmitter release
- Connexin structure, assembly, and trafficking
- Cable theory and passive electrical properties
- Neuronal oscillations and synchrony (gamma, spindles)
- Mixed (electrical–chemical) synapses and plasticity
- Retinal circuitry and coupling
- Astrocyte networks and K⁺ spatial buffering
- Pannexins and hemichannels
- Dual-patch electrophysiology
- Channelopathies and gap junction diseases
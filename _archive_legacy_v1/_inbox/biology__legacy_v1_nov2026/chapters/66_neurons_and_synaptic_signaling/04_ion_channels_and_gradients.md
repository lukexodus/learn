## Ion Channels and Gradients


### Overview

**Ion gradients** are differences in the concentration of ions across the plasma membrane. **Ion channels** are pore-forming membrane proteins that let specific ions cross the otherwise impermeable lipid bilayer passively, down their electrochemical gradients. Together they are the basis of all electrical signaling in neurons: gradients store potential energy (like a charged battery), and channels control when and how that energy is released as ionic current.

Two distinct classes of membrane protein establish and use gradients:

- **Active transporters (pumps and secondary transporters)** build and maintain gradients, using ATP or the energy of another gradient.
- **Ion channels** dissipate gradients selectively and rapidly, generating electrical signals.

**Key Points**

- Gradients are built **slowly and at metabolic cost**; channel-mediated flux is **fast** (up to ~10⁷–10⁸ ions per second per open channel) and passive.
- The direction of ion flow through an open channel is set by the **driving force** $(V_m - E_{ion})$, not by the channel itself.
- Channels differ in **selectivity**, **gating** (what opens them), **kinetics**, and **conductance**.
- Only a tiny fraction of ions need to cross the membrane to change voltage substantially, so bulk concentrations remain nearly constant during signaling.

---

### Ion Gradients

#### Typical Mammalian Neuron Concentrations

| Ion | Extracellular (mM) | Intracellular (mM) | Equilibrium Potential (37 °C) |
| --- | --- | --- | --- |
| Na⁺ | ~145 | ~10–15 | ≈ +60 to +67 mV |
| K⁺ | ~4–5 | ~140 | ≈ −90 mV |
| Cl⁻ | ~110 | ~5–15 (variable) | ≈ −65 to −85 mV |
| Ca²⁺ | ~1–2 | ~0.0001 (100 nM, free) | ≈ +120 mV or higher |
| Mg²⁺ (free) | ~1 | ~0.5 | Context-dependent |
| H⁺ (pH) | ~40 nM (pH 7.4) | ~100 nM (pH 7.0) | Small |

These values are approximate and vary with cell type, species, and conditions.

#### Electrochemical Gradient

The net force on an ion has two components:

1. **Chemical gradient**: diffusion from high to low concentration.
2. **Electrical gradient**: attraction or repulsion by the membrane potential.

The free energy stored per mole of an ion X moving across the membrane is:

$$\Delta G = zF(V_m - E_X)$$

Positive $(V_m - E_X)$ for a cation drives net outward movement; negative drives inward movement.

#### Nernst Potential

$$E_X = \frac{RT}{zF}\ln\frac{[X]_{out}}{[X]_{in}} \approx \frac{61.5\ \text{mV}}{z}\log_{10}\frac{[X]_{out}}{[X]_{in}} \quad (37^\circ\text{C})$$

**Example**

For Ca²⁺ ($z = +2$), $[Ca^{2+}]_{out} = 2$ mM and $[Ca^{2+}]_{in} = 100$ nM $= 10^{-4}$ mM:

$$E_{Ca} = \frac{61.5}{2}\log_{10}\frac{2}{10^{-4}} = 30.75 \times 4.301 \approx +132\ \text{mV}$$

**Output**

$E_{Ca} \approx +132$ mV. Because $V_m$ is far more negative, Ca²⁺ has an enormous inward driving force, and even brief channel opening produces a large Ca²⁺ signal in a tiny intracellular volume.

---

### How Gradients Are Established and Maintained

#### Primary Active Transport

| Transporter | Stoichiometry | Effect |
| --- | --- | --- |
| **Na⁺/K⁺-ATPase** | 3 Na⁺ out, 2 K⁺ in per ATP | Maintains low intracellular Na⁺ and high K⁺; electrogenic |
| **PMCA** (plasma-membrane Ca²⁺-ATPase) | 1 Ca²⁺ out (with H⁺ in) per ATP | High-affinity, low-capacity Ca²⁺ extrusion |
| **SERCA** | 2 Ca²⁺ into the endoplasmic reticulum per ATP | Sequesters cytosolic Ca²⁺ into stores |
| **V-type H⁺-ATPase** | H⁺ into vesicles | Acidifies synaptic vesicles to power neurotransmitter loading |

#### Secondary Active Transport (Uses an Existing Gradient)

| Transporter | Type | Role |
| --- | --- | --- |
| **Na⁺/Ca²⁺ exchanger (NCX)** | Antiporter (typically 3 Na⁺ in : 1 Ca²⁺ out) | High-capacity Ca²⁺ extrusion, especially after strong activity |
| **KCC2** (K⁺–Cl⁻ cotransporter) | Symporter | Lowers intracellular Cl⁻ in mature neurons, making GABA-A/glycine responses hyperpolarizing or shunting |
| **NKCC1** (Na⁺–K⁺–2Cl⁻ cotransporter) | Symporter | Raises intracellular Cl⁻ (prominent in immature neurons), making GABA-A responses depolarizing |
| **Na⁺/H⁺ exchanger (NHE)** | Antiporter | pH regulation |
| **Neurotransmitter transporters** (EAATs, GAT, SERT, DAT) | Na⁺-coupled symporters | Clear transmitters using the Na⁺ gradient |

**Energy budget**: Restoring gradients after electrical activity is a major energy cost of the brain. Estimates for the fraction of neuronal ATP spent on the Na⁺/K⁺ pump are substantial, but values depend on cell type, activity level, and method [Inference].

---

### Ion Channel Fundamentals

#### Structure

Most ion channels are **integral membrane proteins** assembled from one or more subunits that surround a central aqueous pore. Key structural features:

- **Pore and selectivity filter**: A narrow region where residues (for example, the backbone carbonyls of the K⁺ channel signature sequence TVGYG) coordinate dehydrated ions and discriminate by size and charge.
- **Gate**: A conformational element that opens or closes the pore.
- **Sensor domains**: Regions responding to voltage, ligands, mechanical force, temperature, or other stimuli.
- **Auxiliary subunits**: Modulate trafficking, kinetics, and pharmacology (for example, β subunits of Nav and Kv channels).

#### Channel Families by Architecture

| Family | Subunit Architecture | Examples |
| --- | --- | --- |
| Voltage-gated Na⁺, Ca²⁺ channels | Single α subunit with four homologous domains (I–IV), each with six transmembrane segments (S1–S6) | Nav1.1–1.9, Cav1–3 |
| Voltage-gated K⁺ channels | Tetramer of subunits with six transmembrane segments each | Kv1–Kv12 |
| Inward-rectifier K⁺ (Kir) | Tetramer, two transmembrane segments per subunit | Kir2.x, GIRK (Kir3.x), K-ATP (Kir6.x) |
| Two-pore-domain K⁺ (K2P) | Dimer, each subunit with two pore domains and four transmembrane segments | TREK, TASK, TRAAK |
| Pentameric ligand-gated (Cys-loop) | Pentamer | Nicotinic ACh receptor, GABA-A, glycine, 5-HT3 receptors |
| Ionotropic glutamate receptors | Tetramer | AMPA, NMDA, kainate receptors |
| Transient receptor potential (TRP) | Tetramer | TRPV1, TRPM8, TRPA1 |
| Mechanosensitive | Various | Piezo1/2, MscL (bacterial) |
| Cl⁻ channels | Dimer (CLC family), others | ClC-1, ClC-2, CFTR, TMEM16 (Ca²⁺-activated) |
| Gap junction channels (connexins) | Hexameric hemichannel (connexon); two docked connexons form a channel | Connexin36 (neuronal electrical synapses) |

---

### Properties of Ion Channels

#### 1. Selectivity

Channels discriminate among ions with different efficiency; selectivity is rarely absolute.

- **K⁺ channels**: ~10,000-fold preference for K⁺ over Na⁺, despite Na⁺ being smaller. The selectivity filter holds K⁺ in a set of oxygen-lined binding sites that closely mimic its hydration shell, while Na⁺ fits poorly [Inference: simplified description of the multi-ion filter mechanism].
- **Na⁺ channels**: Select by size and charge using a filter formed by key residues (for example, the DEKA motif).
- **Ca²⁺ channels**: A ring of glutamate residues (EEEE locus) binds Ca²⁺ with high affinity, yet permits fast flux through multi-ion occupancy.
- **Non-selective cation channels**: Pass Na⁺, K⁺, and often Ca²⁺ (for example, AMPA, NMDA, and nicotinic receptors).

#### 2. Gating

| Gating Mode | Trigger | Examples |
| --- | --- | --- |
| Voltage-gated | Change in $V_m$ sensed by S4 segments with charged residues | Nav, Kv, Cav, HCN |
| Ligand-gated (extracellular ligand) | Neurotransmitter binding | nAChR, GABA-A, AMPA, NMDA |
| Ligand-gated (intracellular ligand) | Ca²⁺, cAMP, cGMP, ATP, G-protein βγ | BK, SK, CNG, K-ATP, GIRK |
| Mechanically gated | Membrane tension or force | Piezo, TREK-1, hair-cell transduction channel |
| Thermally / chemically gated | Temperature, protons, lipids | TRPV1, ASICs |
| Leak (constitutively open) | Little or no gating | K2P channels |

#### 3. Conductance and Kinetics

- **Single-channel conductance** ($\gamma$) is typically 1–300 pS (picosiemens). BK channels are among the largest (~200–300 pS); many Nav and Cav channels are ~10–25 pS.
- **Open probability** ($P_o$) is the fraction of time the channel is open.
- **Macroscopic current**:

$$I = N \cdot P_o \cdot i, \qquad i = \gamma\,(V_m - E_{rev})$$

where $N$ is the number of channels, $P_o$ is open probability, $i$ is the single-channel current, and $E_{rev}$ is the reversal potential.

**Example**

A cell has $N = 1000$ Na⁺ channels with $\gamma = 20$ pS, $E_{Na} = +60$ mV, at $V_m = -20$ mV, with $P_o = 0.3$:

$i = 20\ \text{pS} \times (-20 - 60)\ \text{mV} = 20 \times 10^{-12} \times (-0.080) = -1.6\ \text{pA}$

$I = 1000 \times 0.3 \times (-1.6\ \text{pA}) = -480\ \text{pA}$

**Output**

The net Na⁺ current is about **−480 pA** (inward, by convention negative). The sign reflects the direction of the driving force, not any property of the channel.

#### 4. Voltage-Gated Channel States

Voltage-gated Na⁺ channels cycle through three principal functional states:

```mermaid
stateDiagram-v2
    [*] --> Closed
    Closed --> Open: depolarization
    Open --> Inactivated: time-dependent inactivation
    Inactivated --> Closed: repolarization (recovery)
    Open --> Closed: repolarization (deactivation)
```

- **Closed (resting)**: Can open upon depolarization.
- **Open (active)**: Conducting; lasts about a millisecond.
- **Inactivated**: Non-conducting, and refractory until the membrane repolarizes; basis of the **absolute refractory period**.

Kv channels such as the delayed rectifier open with a delay and do not inactivate substantially; A-type (Kv4) channels inactivate quickly.

#### 5. Rectification

Rectification describes a non-linear current–voltage (I–V) relation:

- **Inward rectifier (Kir)**: Passes inward current more readily than outward at voltages positive to $E_K$ because intracellular Mg²⁺ and polyamines block the pore from the inside during depolarization.
- **Outward rectifier**: Passes outward current more readily (many Kv channels).
- **Ohmic**: Linear I–V (many leak channels, approximately).

---

### Ohm's Law Applied to Ion Channels

For any ion X the membrane current is:

$$I_X = g_X\,(V_m - E_X)$$

The total membrane current balance, including capacitive current, is:

$$C_m\frac{dV_m}{dt} = -\sum_X g_X\,(V_m - E_X) + I_{pump} + I_{ext}$$

At steady state, $dV_m/dt = 0$, and ionic currents sum to zero (with pump current), which gives the resting potential. Increases in a given conductance move $V_m$ toward that ion's equilibrium potential.

**Effect of channel opening on $V_m$**

| Channel Opened | Direction of Net Current | Effect on $V_m$ (typical neuron) |
| --- | --- | --- |
| Na⁺ or non-selective cation | Inward | Depolarization (excitatory) |
| K⁺ | Outward | Hyperpolarization (inhibitory) |
| Cl⁻ | Depends on $E_{Cl}$ vs. $V_m$ | Hyperpolarizing, shunting, or depolarizing |
| Ca²⁺ | Inward | Depolarization and triggers Ca²⁺ signaling |

---

### Chloride and the Polarity of Inhibition

GABA-A and glycine receptors are Cl⁻-permeable ligand-gated channels. Their effect depends on $E_{Cl}$, which depends on the Cl⁻ gradient built by KCC2 and NKCC1:

| Neuron | Dominant Cl⁻ Transporter | $[Cl^-]_{in}$ | $E_{Cl}$ vs. $V_{rest}$ | GABA Effect |
| --- | --- | --- | --- | --- |
| Mature CNS neuron | KCC2 | Low (~5–10 mM) | More negative | Hyperpolarizing / shunting inhibition |
| Immature neuron | NKCC1 | Higher (~20–40 mM) | Less negative / positive | Depolarizing |

This shift (the "developmental switch") is important in neural development, and disruption of KCC2 is implicated in epilepsy and neuropathic pain [Inference: relative contributions differ among models].

---

### Calcium Channels and Gradients

Intracellular Ca²⁺ is held about 10,000-fold below extracellular levels, making Ca²⁺ an ideal second messenger.

| Ca²⁺ Entry/Release Route | Examples | Function |
| --- | --- | --- |
| Voltage-gated Ca²⁺ channels | Cav2.1 (P/Q), Cav2.2 (N), Cav2.3 (R) at presynaptic terminals | Trigger neurotransmitter release |
| L-type (Cav1) | Cav1.2, Cav1.3 | Excitation–transcription coupling, cardiac and muscle contraction |
| T-type (Cav3) | Cav3.1–3.3 | Low-threshold bursting, pacemaking |
| NMDA receptors | GluN1/GluN2 | Coincidence detection; Mg²⁺ block relieved by depolarization |
| Intracellular release | IP₃ receptors, ryanodine receptors | Release from the endoplasmic reticulum |

Ca²⁺ clearance relies on PMCA, NCX, SERCA, mitochondrial uptake, and cytosolic buffers (for example, calbindin, parvalbumin, calmodulin).

---

### Pharmacology and Toxins

| Agent | Target | Effect |
| --- | --- | --- |
| Tetrodotoxin (TTX) | Nav channel pore (most subtypes) | Blocks action potentials |
| Saxitoxin | Nav channels | Blocks Na⁺ permeation |
| Local anesthetics (lidocaine) | Nav, binds inside the pore (use-dependent) | Blocks nerve conduction |
| Tetraethylammonium (TEA) | Kv channels | Prolongs action potentials |
| 4-Aminopyridine (4-AP) | Kv channels (for example, Kv1, A-type) | Increases excitability |
| ω-Conotoxin | Cav2.2 | Blocks presynaptic Ca²⁺ entry |
| Dihydropyridines (nifedipine) | Cav1 | Vasodilation, antihypertensive |
| Bicuculline / picrotoxin | GABA-A receptors | Convulsant |
| Benzodiazepines | GABA-A (positive allosteric modulators) | Anxiolytic, sedative |
| Curare / α-bungarotoxin | Nicotinic receptors | Paralysis |
| Ouabain / digoxin | Na⁺/K⁺-ATPase | Raises intracellular Na⁺ and Ca²⁺ |
| Capsaicin | TRPV1 | Burning sensation |
| Carbamazepine, phenytoin | Nav (use-dependent block) | Anticonvulsant |

Effects can vary by subtype, concentration, and preparation.

---

### Channelopathies

| Disorder | Channel / Gene | Basic Mechanism |
| --- | --- | --- |
| Cystic fibrosis | CFTR (Cl⁻ channel) | Defective epithelial Cl⁻ transport |
| Dravet syndrome | SCN1A (Nav1.1) | Loss of function in inhibitory interneurons |
| Long QT syndrome | KCNQ1, KCNH2 (hERG), SCN5A | Impaired repolarization; arrhythmia |
| Episodic ataxia type 1 | KCNA1 (Kv1.1) | Altered axonal excitability |
| Episodic ataxia type 2 | CACNA1A (Cav2.1) | Disrupted presynaptic Ca²⁺ signaling |
| Hyperkalemic periodic paralysis | SCN4A (Nav1.4) | Defective inactivation |
| Myotonia congenita | CLCN1 (ClC-1) | Reduced Cl⁻ conductance; muscle hyperexcitability |
| Neonatal diabetes | KCNJ11 / ABCC8 (K-ATP) | Altered insulin secretion |
| Generalized epilepsy with febrile seizures plus | SCN1A, SCN1B, GABRG2 | Altered excitability |
| Congenital insensitivity to pain | SCN9A (Nav1.7) loss of function | Failure of nociceptor firing |

---

### Techniques for Studying Channels and Gradients

| Technique | Use |
| --- | --- |
| Patch clamp (cell-attached, inside-out, outside-out, whole-cell) | Single-channel and macroscopic currents |
| Voltage clamp | Holds $V_m$ constant to measure ionic currents (Hodgkin–Huxley approach) |
| Two-electrode voltage clamp (Xenopus oocytes) | Expression and characterization of cloned channels |
| Ion-sensitive electrodes and fluorescent indicators (for example, Fura-2, GCaMP, Cl⁻ sensors) | Measure intracellular ions |
| Cryo-electron microscopy and X-ray crystallography | Structural determination |
| Site-directed mutagenesis and heterologous expression | Structure–function studies |
| Planar lipid bilayers | Reconstituted channel function |

---

### Diagram: Gradients, Pumps, and Channels

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" font-family="sans-serif" font-size="12">

<title>Gradients, Pumps, and Channels (svg_diagram)</title>

<rect width="800" height="420" fill="white" />

<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold">Gradients, Pumps, and Channels (svg_diagram)</text>



<rect x="30" y="45" width="740" height="110" fill="`#ebf8ff`" />

<text x="45" y="68" font-weight="bold">Extracellular: Na+ 145 mM, K+ 5 mM, Cl- 110 mM, Ca2+ 1-2 mM</text>



<rect x="30" y="155" width="740" height="40" fill="`#fefcbf`" stroke="`#b7791f`" stroke-width="2" />



<rect x="30" y="195" width="740" height="190" fill="`#fff5f5`" />

<text x="45" y="368" font-weight="bold">Intracellular: Na+ 12 mM, K+ 140 mM, Cl- 5-15 mM, Ca2+ 100 nM</text>



<rect x="80" y="150" width="36" height="50" fill="`#feb2b2`" stroke="`#9b2c2c`" stroke-width="2" />

<text x="98" y="140" text-anchor="middle">Nav</text>

<line x1="98" y1="105" x2="98" y2="235" stroke="`#9b2c2c`" stroke-width="3" />

<polygon points="98,245 90,229 106,229" fill="`#9b2c2c`" />

<text x="98" y="262" text-anchor="middle">Na+ in</text>



<rect x="210" y="150" width="36" height="50" fill="`#9ae6b4`" stroke="`#276749`" stroke-width="2" />

<text x="228" y="140" text-anchor="middle">Kv / leak</text>

<line x1="228" y1="240" x2="228" y2="110" stroke="`#276749`" stroke-width="3" />

<polygon points="228,102 220,118 236,118" fill="`#276749`" />

<text x="228" y="262" text-anchor="middle">K+ out</text>



<rect x="340" y="150" width="36" height="50" fill="`#fbd38d`" stroke="`#c05621`" stroke-width="2" />

<text x="358" y="140" text-anchor="middle">Cav</text>

<line x1="358" y1="105" x2="358" y2="235" stroke="`#c05621`" stroke-width="3" />

<polygon points="358,245 350,229 366,229" fill="`#c05621`" />

<text x="358" y="262" text-anchor="middle">Ca2+ in</text>



<ellipse cx="500" cy="175" rx="55" ry="32" fill="`#c3dafe`" stroke="`#3c366b`" stroke-width="2" />

<text x="500" y="179" text-anchor="middle" font-size="11">Na+/K+-ATPase</text>

<line x1="470" y1="235" x2="470" y2="110" stroke="`#3c366b`" stroke-width="3" />

<polygon points="470,102 462,118 478,118" fill="`#3c366b`" />

<text x="470" y="252" text-anchor="middle" font-size="11">3 Na+ out</text>

<line x1="530" y1="110" x2="530" y2="235" stroke="`#3c366b`" stroke-width="3" />

<polygon points="530,245 522,229 538,229" fill="`#3c366b`" />

<text x="530" y="100" text-anchor="middle" font-size="11">2 K+ in</text>



<ellipse cx="660" cy="175" rx="45" ry="30" fill="`#e9d8fd`" stroke="`#553c9a`" stroke-width="2" />

<text x="660" y="179" text-anchor="middle" font-size="11">NCX</text>

<text x="660" y="252" text-anchor="middle" font-size="11">3 Na+ in / 1 Ca2+ out</text>



<text x="400" y="405" text-anchor="middle" font-size="11">Channels dissipate gradients passively; pumps and exchangers rebuild them using energy</text>

</svg>

---

### Worked Problem

**Example**

A neuron has $[Cl^-]_{out} = 110$ mM and $[Cl^-]_{in} = 8$ mM at 37 °C with $V_{rest} = -70$ mV. Determine $E_{Cl}$ and the direction of net Cl⁻ movement when GABA-A channels open.

For an anion, $z = -1$:

$$E_{Cl} = \frac{61.5}{-1}\log_{10}\frac{110}{8} = -61.5 \times 1.138 \approx -70\ \text{mV}$$

**Output**

$E_{Cl} \approx -70$ mV, equal to $V_{rest}$. There is no net driving force, so opening GABA-A channels causes no voltage change at rest (**shunting inhibition**). Inhibition still occurs because the added conductance clamps $V_m$ near $-70$ mV and reduces the effect of excitatory inputs. If $[Cl^-]_{in}$ were 20 mM, $E_{Cl} \approx -49$ mV, and GABA would depolarize the cell (though it might still inhibit by shunting if $E_{Cl}$ stays below threshold).

---

### Common Misconceptions

- **"Channels pump ions."** Channels permit passive diffusion down the electrochemical gradient; only pumps and transporters can move ions against it.
- **"Open channels always depolarize."** Effects depend on the ion and its equilibrium potential relative to $V_m$.
- **"Significant ion concentrations change during an action potential."** Only a minute fraction crosses the membrane per spike in large cells, so bulk concentrations hardly change, although small compartments (spines, thin axons) can show larger changes.
- **"The K⁺ channel excludes Na⁺ because Na⁺ is bigger."** Na⁺ is the smaller ion; the filter's geometry favors K⁺ dehydration energetics.
- **"Inhibitory neurotransmitters always hyperpolarize."** GABA's effect depends on $E_{Cl}$.

---

**Conclusion**

Ion gradients are built by energy-consuming pumps and transporters, and ion channels convert that stored energy into electrical signals by selectively permitting passive flux. Equilibrium potentials, conductances, and driving forces together determine the direction and magnitude of every ionic current. Gating diversity (voltage, ligand, mechanical, and other triggers) lets neurons generate action potentials, integrate synaptic inputs, and trigger intracellular signaling. Disruptions in channels or gradients underlie a wide range of neurological, cardiac, muscular, and epithelial disorders.

**Related Topics**

- Resting membrane potential
- Nernst and Goldman–Hodgkin–Katz equations
- Hodgkin–Huxley model and action potential propagation
- Voltage-gated channel structure and gating mechanisms
- Ligand-gated receptors and synaptic transmission
- Chloride homeostasis and the developmental GABA switch
- Calcium signaling and neurotransmitter release
- Channelopathies and ion channel pharmacology
- Patch-clamp and voltage-clamp techniques
- Cellular energetics of the brain
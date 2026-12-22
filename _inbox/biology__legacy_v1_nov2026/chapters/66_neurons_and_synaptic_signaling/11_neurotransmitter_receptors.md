## Neurotransmitter Receptors


### Overview

A **neurotransmitter receptor** is a membrane-associated protein that binds a specific neurotransmitter (the **ligand**) and converts that binding event into a cellular response. Receptors are the decoding step of chemical synaptic transmission: the same transmitter can excite one cell and inhibit another, because the response is determined by the receptor's structure, its coupled effector, and the ion gradients of the target cell.

Receptors fall into two principal superfamilies:

- **Ionotropic receptors (ligand-gated ion channels, LGICs)**: the receptor and the ion pore are one protein complex; binding opens or closes the pore within about a millisecond.
- **Metabotropic receptors (mainly G-protein-coupled receptors, GPCRs)**: the receptor activates intracellular signaling cascades (G proteins, second messengers, kinases) over tens of milliseconds to minutes.

**Key Points**

- Ionotropic receptors mediate **fast** transmission; metabotropic receptors mediate **slow, modulatory** transmission with signal amplification.
- LGICs are grouped into three structural families: **Cys-loop pentamers**, **ionotropic glutamate receptor tetramers**, and **P2X trimers**.
- GPCR signaling is organized by the G protein: **Gs**, **Gi/o**, **Gq/11**, and **G12/13**.
- Receptor function is shaped by **subunit composition**, **desensitization**, **trafficking**, **post-translational modification**, and **auxiliary subunits**.
- Receptors are the targets of most neuropharmacological drugs (agonists, antagonists, allosteric modulators) and of several autoimmune and genetic diseases.
- Specific values (affinities, kinetics, conductances) are approximate and vary by subunit composition, preparation, and temperature.

---

### Prerequisites: Concepts Used Here

- **Reversal potential ($E_{rev}$)**: The membrane voltage at which current through a channel reverses sign; for a non-selective cation channel, $E_{rev} \approx 0$ mV; for a Cl⁻-selective channel, $E_{rev} \approx E_{Cl}$.
- **Synaptic current**: $I_{syn} = g_{syn}(V_m - E_{rev})$, where $g_{syn}$ is the receptor-mediated conductance.
- **Chemical synapse**: A junction where Ca²⁺-triggered vesicle fusion releases transmitter into a ~20–40 nm cleft, producing a transient (about 1 mM for glutamate, lasting a fraction of a millisecond) concentration pulse at receptors.

---

### Pharmacological Concepts

#### Ligand–Receptor Binding

For a ligand $L$ and receptor $R$ with dissociation constant $K_d$ (equilibrium assumption):

$$\theta = \frac{[L]}{[L] + K_d}$$

where $\theta$ is fractional occupancy. For cooperative binding of $n$ ligands (Hill equation):

$$\theta = \frac{[L]^n}{K_{0.5}^{\,n} + [L]^n}$$

#### Terminology

| Term | Definition |
| --- | --- |
| **Affinity** | How tightly a ligand binds (low $K_d$ = high affinity) |
| **Efficacy** | Ability of a bound ligand to produce a response |
| **Potency** | Concentration producing a defined effect, usually $EC_{50}$ (agonists) or $IC_{50}$ (antagonists) |
| **Full agonist** | Produces the maximal response |
| **Partial agonist** | Produces a submaximal response even at full occupancy |
| **Competitive antagonist** | Binds the orthosteric site without activating; surmountable by raising agonist concentration |
| **Non-competitive / allosteric antagonist** | Binds elsewhere or blocks the channel; not surmountable |
| **Positive allosteric modulator (PAM)** | Increases agonist efficacy or potency without activating on its own (for example, benzodiazepines at GABA-A) |
| **Negative allosteric modulator (NAM)** | Reduces agonist efficacy or potency |
| **Inverse agonist** | Reduces constitutive receptor activity |
| **Orthosteric vs. allosteric site** | Endogenous-ligand site vs. a topographically distinct site |

#### Dose–Response Relationship

$$E = \frac{E_{max}\,[A]^{n}}{EC_{50}^{\,n} + [A]^{n}}$$

**Example**

An agonist has $EC_{50} = 10\ \mu\text{M}$ and Hill coefficient $n = 1$. What fraction of the maximal response occurs at $[A] = 30\ \mu\text{M}$?

$$\frac{E}{E_{max}} = \frac{30}{10 + 30} = 0.75$$

**Output**

75% of the maximal response. At $[A] = 1\ \mu\text{M}$ the response would be $1/(10+1) \approx 9\%$. If $n = 2$ for the same $EC_{50}$, the response at $30\ \mu\text{M}$ is $900/(100+900) = 90\%$, showing how cooperativity steepens the curve.

#### Schild Analysis for Competitive Antagonists

A competitive antagonist at concentration $[B]$ produces a rightward shift of the agonist dose–response curve by the **dose ratio** $DR$:

$$DR = 1 + \frac{[B]}{K_B}$$

where $K_B$ is the antagonist's dissociation constant. The plot of $\log(DR - 1)$ versus $\log[B]$ has a slope of 1 for simple competitive antagonism.

---

### Ionotropic Receptors (Ligand-Gated Ion Channels)

```mermaid
flowchart TD
    A[Ligand-gated ion channels] --> B[Cys-loop pentamers]
    A --> C[Ionotropic glutamate receptors<br/>tetramers]
    A --> D[P2X receptors<br/>trimers]
    B --> B1[Cation selective<br/>nAChR, 5-HT3, ZAC]
    B --> B2[Anion selective<br/>GABA-A, glycine]
    C --> C1[AMPA]
    C --> C2[NMDA]
    C --> C3[Kainate]
    C --> C4[Delta GluD]
    D --> D1[P2X1 to P2X7]
```

#### General Gating Scheme

A minimal kinetic model for an LGIC includes closed, open, and desensitized states:

```mermaid
stateDiagram-v2
    [*] --> Resting
    Resting --> Bound: agonist binding
    Bound --> Open: channel gating
    Open --> Bound: closing
    Bound --> Resting: unbinding
    Bound --> Desensitized: desensitization
    Open --> Desensitized: desensitization
    Desensitized --> Resting: recovery after agonist removal
```

- **Activation**: Agonist binding triggers a conformational change opening the pore.
- **Deactivation**: Current decays after agonist removal (unbinding and closing).
- **Desensitization**: The channel closes despite continued agonist presence.
- **Single-channel conductance ($\gamma$)** and **open probability ($P_o$)** determine the macroscopic current:

$$I = N\,P_o\,\gamma\,(V_m - E_{rev})$$

#### 1. Cys-Loop Receptors (Pentamers)

All members share a pentameric architecture around a central pore; each subunit has a large extracellular N-terminal domain containing the ligand-binding site (at subunit interfaces) and the signature disulfide-bonded "Cys-loop," four transmembrane helices (M1–M4), and an intracellular loop between M3 and M4. M2 helices line the pore.

**Nicotinic acetylcholine receptors (nAChRs)**

| Subtype | Composition | Location | Properties |
| --- | --- | --- | --- |
| Muscle (adult) | (α1)₂β1δε | Neuromuscular junction | Fast, Na⁺/K⁺ permeable, $\gamma$ ~ 40–60 pS; two ACh binding sites at α/ε and α/δ interfaces |
| Muscle (fetal) | (α1)₂β1δγ | Developing/denervated muscle | Longer open times, lower conductance |
| Ganglionic | α3β4 (with α5, β2) | Autonomic ganglia | Fast excitation |
| Neuronal heteromeric | α4β2 | CNS (high-affinity nicotine binding) | Nicotine addiction target; varenicline is a partial agonist |
| Neuronal homomeric | α7 | CNS, immune cells | High Ca²⁺ permeability; rapid desensitization |

Antagonists: **curare** (competitive), **α-bungarotoxin** (muscle and α7; essentially irreversible), **hexamethonium** (ganglionic blocker), **mecamylamine** (noncompetitive).

**GABA-A receptors**

- Typically **2α + 2β + 1γ** (or δ extrasynaptically); at least 19 subunit genes (α1–6, β1–3, γ1–3, δ, ε, θ, π, ρ1–3).
- Cl⁻-selective (also some HCO₃⁻); $E_{rev} \approx E_{Cl}$, so the effect depends on [Cl⁻]ᵢ set by KCC2 and NKCC1.
- **Two GABA binding sites** at β/α interfaces; the **benzodiazepine site** lies at the α/γ interface.

| Modulator | Binding Site | Effect |
| --- | --- | --- |
| Benzodiazepines (diazepam) | α/γ interface | PAM; increase channel-opening **frequency** |
| Barbiturates | Transmembrane domain | PAM; increase open **duration**; direct activation at high concentrations |
| Neurosteroids (allopregnanolone) | Transmembrane domain | PAM; potentiation and direct activation |
| General anesthetics (propofol, etomidate), ethanol (partly) | Transmembrane domain | PAM [Inference: ethanol effects are subtype- and concentration-dependent] |
| Flumazenil | Benzodiazepine site | Competitive antagonist of the benzodiazepine site |
| Bicuculline | GABA site | Competitive antagonist |
| Picrotoxin | Pore | Noncompetitive channel blocker |
| Z-drugs (zolpidem) | α1-preferring benzodiazepine site | Hypnotic |

**Synaptic versus extrasynaptic GABA-A receptors**: Synaptic receptors (often α1/2/3βγ2) mediate **phasic** inhibition; extrasynaptic receptors (α4βδ, α5βγ2) mediate **tonic** inhibition through ambient GABA, with high affinity and slow desensitization.

**Glycine receptors**

- Pentamers of α1–4 and β subunits (adult spinal: α1β, about 3α:2β); Cl⁻ channel; gephyrin anchors the receptor at synapses.
- Antagonist: **strychnine** (competitive).
- Loss-of-function mutations (for example, *GLRA1*) cause **hyperekplexia** (exaggerated startle).

**5-HT₃ receptors**: The only ionotropic serotonin receptor; cation-selective; antagonists (ondansetron) are antiemetics.

#### 2. Ionotropic Glutamate Receptors (Tetramers)

Each subunit has four domains: an **amino-terminal domain (ATD)**, a **ligand-binding domain (LBD)** with a clamshell-like "Venus flytrap" structure, a **transmembrane domain (TMD)** with three membrane-spanning helices plus a re-entrant pore loop, and a **C-terminal domain (CTD)** that anchors signaling complexes.

| Receptor | Subunits | Agonist(s) | Key Properties |
| --- | --- | --- | --- |
| **AMPA** | GluA1–4 | Glutamate, AMPA | Fast (decay ~1–5 ms); Na⁺/K⁺; GluA2-containing receptors (edited Q/R site) are Ca²⁺-impermeable; GluA2-lacking receptors are Ca²⁺-permeable and inwardly rectifying (polyamine block) |
| **NMDA** | Obligatory GluN1 + GluN2A–D (and/or GluN3A/B) | Glutamate (GluN2) and glycine/D-serine (GluN1) | Slow; high Ca²⁺ permeability; voltage-dependent Mg²⁺ block; decay tens–hundreds of ms |
| **Kainate** | GluK1–5 | Glutamate, kainate | Pre- and postsynaptic roles; also metabotropic-like signaling in some cases |
| **Delta** | GluD1–2 | — (no classical glutamate gating) | Synaptic organizer (for example, via Cbln–neurexin) [Inference: not conventionally ligand-gated] |

**AMPA receptor auxiliary subunits**: **TARPs** (stargazin/γ2, γ3, γ4, γ8), **cornichons** (CNIH2/3), **CKAMP44**, **GSG1L**, and **SynDIG** modulate trafficking, gating (slower desensitization, increased conductance), and pharmacology.

**NMDA receptor features**

1. **Coincidence detection**: Requires glutamate (presynaptic activity) plus depolarization to relieve Mg²⁺ block (postsynaptic activity).
2. **Mg²⁺ block**: Voltage-dependent; described approximately by

$$B(V) = \frac{1}{1 + \dfrac{[Mg^{2+}]_o}{3.57\ \text{mM}}\,e^{-0.062\,V}}$$

(with $V$ in mV; the fraction of unblocked channels is $B(V)$, using a commonly employed empirical form [Inference: parameter values depend on subunit composition and measurement conditions]).

**Example**

With $[Mg^{2+}]_o = 1$ mM, compute $B$ at $V = -70$ mV and $V = -20$ mV.

At −70 mV: $e^{-0.062\times(-70)} = e^{4.34} \approx 76.7$; $B = 1/(1 + 0.2801 \times 76.7) = 1/(1+21.5) \approx 0.044$

At −20 mV: $e^{1.24} \approx 3.46$; $B = 1/(1 + 0.2801 \times 3.46) = 1/(1+0.969) \approx 0.51$

**Output**

Only ~4% of NMDA channels are unblocked at −70 mV but ~51% at −20 mV, which illustrates why NMDA receptors contribute little current at rest but strongly during depolarization.

3. **Subunit-dependent kinetics**: GluN2A (faster decay, higher open probability), GluN2B (slower decay; enriched in immature and extrasynaptic sites), GluN2C/D (lower Mg²⁺ sensitivity).
4. **Pharmacology**: Competitive antagonists (APV/AP5), channel blockers (ketamine, PCP, memantine, MK-801), glycine-site antagonists (7-chlorokynurenic acid), GluN2B-selective negative modulators (ifenprodil).
5. **Excitotoxicity**: Excessive NMDA receptor activation produces Ca²⁺ overload and cell death (stroke, trauma). **Anti-NMDA receptor encephalitis** involves autoantibodies against GluN1.

#### 3. P2X Receptors (Trimers)

- Three subunits (P2X1–7) form cation-selective channels activated by extracellular ATP; each subunit has two transmembrane helices.
- Permeable to Na⁺, K⁺, and Ca²⁺; P2X7 forms a large pore with prolonged activation.
- Roles: fast excitatory transmission in autonomic neurons, nociception (P2X3), microglial activation, inflammation.

---

### Metabotropic Receptors (GPCRs)

#### Structure and Activation

GPCRs share a seven-transmembrane (7TM) helical bundle, an extracellular N-terminus, and an intracellular C-terminus. Ligand binding stabilizes an active conformation (outward movement of transmembrane helix 6) that allows coupling to **heterotrimeric G proteins** ($G\alpha\beta\gamma$).

```mermaid
flowchart TD
    A[Ligand binds GPCR] --> B[Receptor acts as GEF<br/>GDP released from G alpha]
    B --> C[GTP binds G alpha]
    C --> D[G alpha-GTP and G beta-gamma dissociate]
    D --> E[Effectors regulated<br/>enzymes and ion channels]
    E --> F[Second messengers and kinases]
    D --> G[GTP hydrolysis by G alpha<br/>RGS proteins accelerate]
    G --> H[Heterotrimer reassembles]
    A --> I[GRK phosphorylation<br/>arrestin binding]
    I --> J[Desensitization, internalization,<br/>arrestin signaling]
```

#### G Protein Families and Signaling

| G Protein | Effector | Second Messenger | Typical Neuronal Outcome |
| --- | --- | --- | --- |
| **Gs** | Adenylyl cyclase ↑ | cAMP ↑ → PKA | Phosphorylation of channels and CREB; modulation of plasticity |
| **Gi/o** | Adenylyl cyclase ↓; Gβγ opens **GIRK** (Kir3) channels and inhibits **Cav2** channels | cAMP ↓ | Hyperpolarization; presynaptic inhibition of release |
| **Gq/11** | Phospholipase C-β | IP₃ (ER Ca²⁺ release) and DAG (PKC) | Ca²⁺ signaling; closing of M-type K⁺ channels (KCNQ) → excitation |
| **G12/13** | RhoGEFs | Rho/ROCK | Cytoskeletal regulation |

**Signal amplification**: One activated receptor activates multiple G proteins; each effector enzyme generates many second messengers, so a single binding event can produce a large downstream response.

**cAMP and PKA pathway**:

$$\text{ATP} \xrightarrow{\text{adenylyl cyclase}} \text{cAMP} \xrightarrow{\text{PDE}} \text{AMP}$$

cAMP activates PKA, which phosphorylates substrates including AMPA receptors, L-type Ca²⁺ channels, and CREB.

**Phosphoinositide pathway**:

$$\text{PIP}_2 \xrightarrow{\text{PLC-}\beta} \text{IP}_3 + \text{DAG}$$

IP₃ binds IP₃ receptors on the ER, releasing Ca²⁺; DAG and Ca²⁺ activate PKC.

#### Major Neurotransmitter GPCRs

| Transmitter | Receptors | G Protein | Notes |
| --- | --- | --- | --- |
| **Acetylcholine** | M1, M3, M5 | Gq | Excitation (closing KCNQ), smooth muscle contraction, secretion |
|  | M2, M4 | Gi/o | M2 slows heart rate via GIRK; M4 striatal modulation |
| **Glutamate** | mGluR1, mGluR5 (Group I) | Gq | Postsynaptic; LTD, Ca²⁺ release |
|  | mGluR2, mGluR3 (Group II) | Gi/o | Presynaptic inhibition |
|  | mGluR4, 6, 7, 8 (Group III) | Gi/o | Presynaptic autoreceptors; mGluR6 mediates ON-bipolar cell light response |
| **GABA** | GABA-B (obligate heterodimer GABA-B1/B2) | Gi/o | Slow IPSP via GIRK; presynaptic inhibition; baclofen is an agonist |
| **Dopamine** | D1, D5 (D1-like) | Gs | ↑ cAMP |
|  | D2, D3, D4 (D2-like) | Gi/o | ↓ cAMP; D2 autoreceptors |
| **Norepinephrine / Epinephrine** | α1 | Gq | Vasoconstriction, excitation |
|  | α2 | Gi/o | Autoreceptor; clonidine is an agonist |
|  | β1, β2, β3 | Gs | Cardiac stimulation (β1), bronchodilation (β2) |
| **Serotonin** | 5-HT₁ (A, B, D, E, F) | Gi/o | 5-HT₁A somatodendritic autoreceptor |
|  | 5-HT₂ (A, B, C) | Gq | 5-HT₂A: target of classic psychedelics |
|  | 5-HT₄, 5-HT₆, 5-HT₇ | Gs | Cognition, GI motility |
| **Histamine** | H1 | Gq | Wakefulness, allergy |
|  | H2 | Gs | Gastric acid secretion |
|  | H3 | Gi/o | Presynaptic autoreceptor/heteroreceptor |
| **Adenosine** | A1 | Gi/o | Inhibitory; caffeine antagonizes |
|  | A2A | Gs | Striatal modulation |
| **ATP** | P2Y family | Gq, Gi, Gs | Glial and neuronal signaling |
| **Opioids** | μ, δ, κ | Gi/o | Analgesia; naloxone is a competitive antagonist |
| **Cannabinoids** | CB1 | Gi/o | Retrograde presynaptic inhibition; THC is a partial agonist |
| **Neuropeptides** | NK1 (substance P), Y1/Y2 (NPY), OX1/OX2 (orexin), OXTR, V1a | Mostly Gq or Gi/o | Slow modulation |

#### GPCR Regulation

- **Desensitization**: **GRKs** phosphorylate the activated receptor, and **β-arrestins** bind, uncoupling it from G proteins.
- **Internalization**: Arrestin recruits clathrin/AP2 for endocytosis; receptors are recycled or degraded.
- **Biased agonism (functional selectivity)**: Different ligands stabilize conformations that preferentially signal through G proteins or β-arrestins [Inference: therapeutic exploitation is still being developed].
- **Dimerization**: Heterodimers (for example, GABA-B1/B2 obligate heterodimer; D1–D2 and mGluR heteromers reported) can alter pharmacology [Inference: physiological significance varies by pair].
- **RGS proteins** accelerate GTP hydrolysis by Gα, shortening signaling.
- **Constitutive activity**: Some receptors signal without agonist, which makes inverse agonists meaningful.

#### Effects on Ion Channels Through GPCRs

| GPCR Pathway | Ion Channel Target | Effect |
| --- | --- | --- |
| Gβγ (from Gi/o) | GIRK (Kir3) | K⁺ efflux, slow hyperpolarization |
| Gβγ (from Gi/o) | Cav2.1/2.2 | Reduced Ca²⁺ entry; lower release probability |
| Gq → PIP₂ depletion | KCNQ (M current) | Channel closing; depolarization |
| PKA phosphorylation (Gs) | Cav1.2, AMPA receptors, Nav | Increased current or altered gating |
| PKC phosphorylation (Gq) | NMDA receptors, others | Potentiation or modulation |

---

### Comparison of Ionotropic and Metabotropic Receptors

| Feature | Ionotropic (LGIC) | Metabotropic (GPCR) |
| --- | --- | --- |
| Architecture | Multi-subunit channel (pentamer, tetramer, trimer) | Single 7TM protein + G protein |
| Latency | < 1–2 ms | ~10–100 ms or longer |
| Duration | ms to hundreds of ms | seconds to minutes or longer |
| Amplification | Low | High |
| Mechanism | Direct ion flux | Second messengers, kinases, effectors |
| Location | Largely within the postsynaptic density | Perisynaptic, extrasynaptic, and presynaptic |
| Function | Point-to-point fast signaling | Modulation, plasticity, tuning excitability |
| Representative drugs | Benzodiazepines, ketamine, curare, ondansetron | SSRIs (indirect), antipsychotics, β-blockers, opioids |

---

### Receptor Localization and Organization

#### Postsynaptic Scaffolds

| Receptor | Scaffold | Features |
| --- | --- | --- |
| AMPA / NMDA | **PSD-95** (and PSD-93, SAP102, SAP97), Homer, Shank, GKAP | Anchor receptors and link to signaling and the actin cytoskeleton; TARP–PSD-95 interaction anchors AMPARs |
| GABA-A, glycine | **Gephyrin**, collybistin | Cluster inhibitory receptors |
| nAChR (NMJ) | **Rapsyn**, agrin–LRP4–MuSK signaling | Clusters AChRs at ~10,000/µm² on junctional folds |

#### Synaptic, Perisynaptic, Extrasynaptic

- **Synaptic**: Exposed to the brief high-concentration transmitter pulse; low-affinity receptors (AMPA) function well here.
- **Perisynaptic/extrasynaptic**: Exposed to low, prolonged concentrations (spillover or ambient levels); high-affinity receptors (extrasynaptic GABA-A, GluN2B-containing NMDA, mGluRs) are tuned for this.
- **Presynaptic**: Autoreceptors and heteroreceptors modulate release (for example, D2, α2, mGluR2/3, GABA-B, CB1, A1, kainate).

#### Receptor Trafficking

- Receptors are synthesized in the ER, assembled (subunit assembly is frequently a quality-control checkpoint), processed in the Golgi, and delivered by motor-driven transport to synapses.
- **Lateral diffusion** in the plasma membrane exchanges receptors between synaptic and extrasynaptic pools; receptors are captured by scaffolds.
- **Endocytosis and recycling** regulate receptor number; phosphorylation, palmitoylation, ubiquitination, and auxiliary subunits control these steps.

---

### Receptors and Synaptic Plasticity

| Process | Receptor-Level Mechanism |
| --- | --- |
| **LTP (NMDA-dependent, hippocampal CA1)** | NMDA receptor Ca²⁺ influx activates **CaMKII**; AMPA receptors are phosphorylated (GluA1 Ser831, Ser845) and inserted into the synapse; unitary conductance and number increase |
| **LTD** | Modest Ca²⁺ rise activates **calcineurin/PP1**; AMPA receptors are dephosphorylated and endocytosed |
| **Silent synapses** | Contain NMDA but few or no AMPA receptors; "unsilenced" by AMPA receptor insertion |
| **Homeostatic scaling** | Global up- or down-regulation of AMPA receptors in response to activity changes (mediated by factors including TNF-α and retinoic acid) |
| **Developmental subunit switch** | GluN2B → GluN2A and GABA-A α2/3 → α1 shifts alter kinetics and plasticity thresholds |
| **GABA-A trafficking** | Phosphorylation, gephyrin clustering, and neurosteroid or neuromodulator signaling regulate inhibitory strength |

---

### Worked Problems

**Example 1: Peak synaptic conductance and current**

A single synapse has 40 AMPA receptors, each with single-channel conductance $\gamma = 10\ \text{pS}$. During a release event the peak open probability is $P_o = 0.4$. Calculate the peak synaptic conductance and the EPSC at $V_m = -70$ mV, $E_{rev} = 0$ mV.

$$g_{peak} = N\,P_o\,\gamma = 40 \times 0.4 \times 10\ \text{pS} = 160\ \text{pS}$$



$$I = g_{peak}(V_m - E_{rev}) = 160\ \text{pS} \times (-70\ \text{mV}) = -11.2\ \text{pA}$$

**Output**

A peak EPSC of about −11 pA. If LTP increases the number of AMPA receptors from 40 to 60, the current rises to about −16.8 pA (a 50% increase), showing how receptor number sets synaptic strength.

**Example 2: Direction of GABA-A current**

A neuron has $V_m = -60$ mV and $E_{Cl} = -75$ mV. Determine the direction and sign of the GABA-A-mediated response.

Driving force $= V_m - E_{Cl} = -60 - (-75) = +15$ mV. Chloride moves **into** the cell, which is an outward (positive) current by convention, so $V_m$ is pulled toward −75 mV: a hyperpolarizing **IPSP**.

If the cell had $E_{Cl} = -50$ mV, the driving force would be $-10$ mV, so the current is inward (Cl⁻ efflux), and GABA would depolarize the cell, possibly still inhibiting by shunting.

**Output**

The polarity of GABA-A responses is set by $E_{Cl}$, not by the receptor itself.

**Example 3: Estimating receptor occupancy during a glutamate pulse**

A glutamate transient of 1 mM reaches a receptor with $K_d = 500\ \mu\text{M}$ (AMPA-like) versus a receptor with $K_d = 2\ \mu\text{M}$ (NMDA-like). Equilibrium occupancy:

$$\theta_{AMPA} = \frac{1000}{1000 + 500} = 0.67, \qquad \theta_{NMDA} = \frac{1000}{1000 + 2} \approx 0.998$$

**Output**

Both receptors are strongly occupied at the peak, but the NMDA receptor remains bound as the concentration falls (low $K_d$ implies slow unbinding), so its current decays slowly. The AMPA receptor current follows the rapid fall in concentration. This equilibrium calculation is a simplification because the transient lasts only about a millisecond and kinetics, not equilibrium, determine the peak [Inference].

**Example 4: Simulating a postsynaptic current**

```python
import numpy as np
import matplotlib.pyplot as plt

# Double-exponential synaptic conductance for AMPA and NMDA components
dt = 0.1                      # ms
t = np.arange(0, 300, dt)

def g_double_exp(t, tau_r, tau_d, gmax):
    g = np.exp(-t / tau_d) - np.exp(-t / tau_r)
    return gmax * g / g.max()

g_ampa = g_double_exp(t, 0.3, 3.0, 1.0)      # nS, fast
g_nmda = g_double_exp(t, 5.0, 100.0, 0.5)    # nS, slow

def mg_block(V, mg=1.0):
    return 1.0 / (1.0 + (mg / 3.57) * np.exp(-0.062 * V))

for V in (-70.0, -20.0):
    I_ampa = g_ampa * (V - 0.0)
    I_nmda = g_nmda * mg_block(V) * (V - 0.0)
    plt.plot(t, I_ampa + I_nmda, label=f"Total, Vm = {V:.0f} mV")
    plt.plot(t, I_nmda, "--", label=f"NMDA only, Vm = {V:.0f} mV")

plt.xlabel("Time (ms)"); plt.ylabel("Current (pA, nS x mV)")
plt.legend(); plt.title("AMPA and NMDA components of an EPSC")
plt.show()
```

**Output**

At −70 mV, the EPSC is dominated by a fast AMPA component with very little NMDA current because of Mg²⁺ block. At −20 mV, the NMDA current is larger and produces a prolonged tail, although the driving force is smaller than at −70 mV. The parameter values are illustrative and not tied to a specific synapse.

---

### Diagram: Ionotropic and Metabotropic Receptor Mechanisms

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 460" width="860" height="460" font-family="sans-serif" font-size="12">

<title>Ionotropic and Metabotropic Receptor Signaling (svg_diagram)</title>

<rect width="860" height="460" fill="white" />

<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold">Ionotropic and Metabotropic Receptor Signaling (svg_diagram)</text>



<rect x="30" y="45" width="800" height="90" fill="`#ebf8ff`" />

<text x="45" y="68" font-weight="bold">Synaptic cleft / extracellular space</text>



<g fill="`#805ad5`">

<circle cx="220" cy="105" r="6" />

<circle cx="240" cy="118" r="6" />

<circle cx="640" cy="105" r="6" />

<circle cx="660" cy="118" r="6" />

</g>

<text x="230" y="90" text-anchor="middle" font-size="11">Transmitter</text>

<text x="650" y="90" text-anchor="middle" font-size="11">Transmitter</text>



<rect x="30" y="135" width="800" height="36" fill="`#fefcbf`" stroke="`#b7791f`" stroke-width="2" />

<text x="780" y="158" text-anchor="end" font-size="11">Plasma membrane</text>



<rect x="190" y="125" width="30" height="56" fill="`#feb2b2`" stroke="`#9b2c2c`" stroke-width="2" />

<rect x="250" y="125" width="30" height="56" fill="`#feb2b2`" stroke="`#9b2c2c`" stroke-width="2" />

<text x="235" y="205" text-anchor="middle" font-weight="bold">Ionotropic receptor (LGIC)</text>

<line x1="235" y1="110" x2="235" y2="230" stroke="`#9b2c2c`" stroke-width="3" />

<polygon points="235,240 227,224 243,224" fill="`#9b2c2c`" />

<text x="235" y="262" text-anchor="middle" font-size="11">Ion flux through pore</text>

<text x="235" y="278" text-anchor="middle" font-size="11">(Na+, K+, Ca2+ or Cl-)</text>

<text x="235" y="300" text-anchor="middle" font-size="11" fill="`#9b2c2c`">Latency under 2 ms</text>



<rect x="620" y="125" width="60" height="56" fill="`#d6bcfa`" stroke="`#553c9a`" stroke-width="2" />

<text x="650" y="158" text-anchor="middle" font-size="11">GPCR</text>

<text x="650" y="205" text-anchor="middle" font-weight="bold">Metabotropic receptor</text>



<ellipse cx="650" cy="240" rx="45" ry="20" fill="`#c6f6d5`" stroke="`#276749`" stroke-width="2" />

<text x="650" y="244" text-anchor="middle" font-size="11">G alpha-beta-gamma</text>

<path d="M650 260 L650 295" stroke="`#276749`" stroke-width="3" fill="none" />

<polygon points="650,303 642,287 658,287" fill="`#276749`" />

<rect x="590" y="305" width="120" height="30" fill="`#fbd38d`" stroke="`#c05621`" stroke-width="2" />

<text x="650" y="324" text-anchor="middle" font-size="11">Effector enzyme / channel</text>

<path d="M650 335 L650 365" stroke="`#c05621`" stroke-width="3" fill="none" />

<polygon points="650,373 642,357 658,357" fill="`#c05621`" />

<text x="650" y="392" text-anchor="middle" font-size="11">Second messengers (cAMP, IP3, DAG, Ca2+)</text>

<text x="650" y="410" text-anchor="middle" font-size="11" fill="`#553c9a`">Latency tens of ms to seconds; amplification</text>



<text x="45" y="440" font-weight="bold">Intracellular space</text>

</svg>

---

### Pharmacology Targeting Receptors

| Drug / Agent | Receptor and Action | Use or Effect |
| --- | --- | --- |
| Nicotine | nAChR agonist | Stimulant; addiction |
| Varenicline | α4β2 nAChR partial agonist | Smoking cessation |
| Curare, rocuronium | Muscle nAChR competitive antagonists | Neuromuscular blockade |
| Succinylcholine | Muscle nAChR depolarizing agonist | Short-acting paralysis |
| Atropine, scopolamine | Muscarinic antagonists | Bradycardia, mydriasis, motion sickness |
| Benzodiazepines | GABA-A PAMs | Anxiolytic, anticonvulsant, sedative |
| Flumazenil | Benzodiazepine-site antagonist | Reversal of benzodiazepine overdose |
| Baclofen | GABA-B agonist | Muscle spasticity |
| Ketamine, memantine | NMDA channel blockers | Anesthesia, rapid-acting antidepressant (ketamine), Alzheimer's disease (memantine) |
| Perampanel | AMPA receptor noncompetitive antagonist | Anticonvulsant |
| Haloperidol, risperidone | D2 antagonists (and 5-HT₂A for atypicals) | Antipsychotics |
| L-DOPA, pramipexole | Dopamine precursor; D2/D3 agonist | Parkinson's disease |
| Propranolol, metoprolol | β-adrenoceptor antagonists | Hypertension, arrhythmia |
| Clonidine, dexmedetomidine | α2 agonists | Sedation, hypertension |
| Triptans | 5-HT₁B/₁D agonists | Migraine |
| Ondansetron | 5-HT₃ antagonist | Antiemetic |
| LSD, psilocin | 5-HT₂A agonists | Psychedelic effects |
| Morphine, fentanyl | μ-opioid agonists | Analgesia; respiratory depression |
| Naloxone | Opioid antagonist | Overdose reversal |
| THC | CB1 partial agonist | Psychoactive effects |
| Caffeine | Adenosine A1/A2A antagonist | Stimulant |
| Strychnine | Glycine receptor antagonist | Convulsant |
| Histamine H1 antagonists | H1 | Antiallergic; first-generation agents sedating |

Effects vary by dose, subtype, tissue, and individual.

---

### Receptor-Related Diseases

| Condition | Receptor Involvement |
| --- | --- |
| Myasthenia gravis | Autoantibodies against muscle nAChR (and sometimes MuSK or LRP4) |
| Congenital myasthenic syndromes | Mutations in nAChR subunits, rapsyn, or agrin–MuSK pathway |
| Hyperekplexia | Glycine receptor mutations (*GLRA1*, *GLRB*) |
| Anti-NMDA receptor encephalitis | Autoantibodies against GluN1 |
| Epilepsy syndromes | Mutations in GABA-A (*GABRG2*, *GABRA1*), nAChR (*CHRNA4*, *CHRNB2* in nocturnal frontal lobe epilepsy), and NMDA subunits (*GRIN2A*, *GRIN2B*) |
| Neurodevelopmental disorders | *GRIN* gene variants; autism and schizophrenia risk gene associations [Inference: effect sizes vary] |
| Schizophrenia | Dopamine D2 hyperactivity and NMDA receptor hypofunction hypotheses |
| Parkinson's disease | Loss of nigrostriatal dopamine; D2-receptor-targeted therapy |
| Alzheimer's disease | Cholinergic deficit; NMDA excitotoxicity; amyloid-β effects on synaptic receptors |
| Addiction | Altered dopamine D2 and glutamatergic receptor function; opioid μ-receptor adaptations |
| Stroke / excitotoxicity | Excess NMDA and AMPA receptor activation |
| Stiff-person syndrome | Autoantibodies against GAD, amphiphysin, or glycine receptors in related variants |

Presentations and mechanisms vary between individuals.

---

### Experimental Methods

| Method | Purpose |
| --- | --- |
| Whole-cell patch clamp with pharmacological isolation | Receptor-specific EPSCs/IPSCs (for example, NBQX for AMPA, APV for NMDA, bicuculline for GABA-A) |
| Outside-out patch with fast agonist application | Receptor kinetics (activation, deactivation, desensitization) |
| Single-channel recording | Conductance, open probability, subconductance states |
| Two-electrode voltage clamp in *Xenopus* oocytes | Heterologous expression and subunit analysis |
| Radioligand binding and autoradiography | $K_d$, $B_{max}$, regional distribution |
| PET imaging (for example, [¹¹C]raclopride for D2) | Receptor occupancy in vivo |
| Cryo-EM and X-ray crystallography | Atomic structures (for example, nAChR, GABA-A, AMPA, NMDA, GPCR–G protein complexes) |
| BRET/FRET sensors, GRAB and dLight sensors | GPCR activation and transmitter dynamics in cells |
| Glutamate uncaging | Map receptor distribution on single spines |
| Single-particle tracking, super-resolution imaging | Receptor diffusion and nanodomain organization |
| CRISPR, knockout, and knock-in mice | Subunit-specific function |
| Single-cell RNA sequencing | Subunit expression by cell type |

---

### Common Misconceptions

- **"The receptor determines excitation or inhibition by itself."** The outcome depends on ion selectivity, $E_{rev}$ relative to $V_m$, and coupled effectors; GABA-A responses depolarize when $E_{Cl}$ is above $V_m$.
- **"Metabotropic receptors are always slow and weak."** Their latency is longer, but amplification and Gβγ-mediated channel modulation can produce powerful effects.
- **"All glutamate receptors conduct Ca²⁺."** Only NMDA and GluA2-lacking AMPA receptors (and some kainate receptors) have substantial Ca²⁺ permeability.
- **"NMDA receptors only need glutamate."** They also require a co-agonist (glycine or D-serine) and depolarization to relieve Mg²⁺ block.
- **"Benzodiazepines open GABA-A channels directly."** They are PAMs that increase the effect of GABA and generally require GABA to be present.
- **"Desensitization is the same as antagonism."** Desensitization is an agonist-induced closed state that reverses after agonist removal.
- **"Receptor numbers are fixed."** Receptors are continuously trafficked, and synaptic strength depends heavily on receptor number and localization.
- **"A receptor subtype name tells you its function."** Function depends on cell type, subunit composition, and subcellular location.

---

**Conclusion**

Neurotransmitter receptors translate chemical signals into electrical and biochemical responses. Ionotropic receptors (Cys-loop pentamers, glutamate receptor tetramers, and P2X trimers) provide rapid, direct ion flux and underlie fast synaptic transmission, while metabotropic GPCRs signal through G proteins and second messengers to modulate excitability, release, and plasticity over longer timescales. Subunit composition, auxiliary proteins, scaffolding, trafficking, and the ionic environment together determine each receptor's physiological role. Because receptors are central to synaptic function and plasticity, they are the principal targets for neuropharmacology and key contributors to neurological and psychiatric disease.

**Related Topics**

- Excitatory and inhibitory postsynaptic potentials
- Synaptic integration and summation
- Synaptic plasticity: LTP and LTD mechanisms
- G-protein signaling cascades and second messengers
- Cys-loop receptor structure and gating
- NMDA receptor physiology and excitotoxicity
- Receptor trafficking and postsynaptic density organization
- Neuropharmacology of receptor agonists and antagonists
- Autoimmune and genetic receptor disorders
- Neuromodulation and volume transmission
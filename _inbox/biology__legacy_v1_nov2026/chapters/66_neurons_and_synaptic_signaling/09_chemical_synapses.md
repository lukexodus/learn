## Chemical Synapses


### Overview

A **chemical synapse** is a specialized junction at which a presynaptic neuron converts an electrical signal (an action potential) into a chemical signal (release of **neurotransmitter**), which diffuses across a **synaptic cleft** (~20–40 nm) and binds **receptors** on the postsynaptic cell, producing an electrical or biochemical response. Chemical synapses are the dominant form of communication in the mammalian nervous system and provide **unidirectional transmission**, **signal amplification**, **excitatory or inhibitory sign**, and extensive **plasticity**.

The sequence of events, from action potential arrival to postsynaptic response, typically takes about **0.5–2 ms** (the **synaptic delay**) at mammalian body temperature. Most of this delay is spent on Ca²⁺ channel opening, Ca²⁺-triggered vesicle fusion, and transmitter diffusion and binding.

**Key Points**

- Presynaptic **voltage-gated Ca²⁺ channels** (mainly Cav2.1/P/Q-type and Cav2.2/N-type) convert depolarization into Ca²⁺ entry, which triggers **SNARE-mediated exocytosis** of neurotransmitter-filled **synaptic vesicles**.
- Release is **quantal**: each vesicle releases a roughly fixed packet (a **quantum**) of transmitter, producing a unitary postsynaptic response.
- Postsynaptic receptors are either **ionotropic** (ligand-gated ion channels; fast) or **metabotropic** (G-protein-coupled; slower and modulatory).
- Signal termination uses **reuptake**, **enzymatic degradation**, and **diffusion**.
- Synaptic strength is dynamic: **short-term** (milliseconds to minutes) and **long-term** (minutes to lifetime) plasticity modify transmission.
- Quantitative values are approximate and vary by synapse type, species, and temperature.

---

### Prerequisites: Concepts Used Here

- **Action potential**: An all-or-none regenerative depolarization (about −70 mV to +30/+40 mV) that propagates along the axon to the presynaptic terminal.
- **Equilibrium (Nernst) potential and driving force**: The voltage $E_X$ at which net flux of ion X is zero, $E_X = \frac{RT}{zF}\ln\frac{[X]_{out}}{[X]_{in}}$; current through open channels is $I_X = g_X(V_m - E_X)$.
- **Reversal potential ($E_{rev}$)**: The membrane voltage at which a synaptic current changes sign; set by the ion selectivity of the receptor channel.
- **Membrane time constant** $\tau_m = R_m C_m$: Governs how long postsynaptic potentials last and how they sum in time.

---

### Anatomy of the Chemical Synapse

#### Presynaptic Terminal (Bouton)

| Component | Description / Function |
| --- | --- |
| **Active zone** | Protein-dense region of the presynaptic membrane where vesicles dock and fuse; contains RIM, RIM-BP, Munc13, ELKS/CAST, Bassoon, Piccolo, and Cav2 channels |
| **Synaptic vesicles** | ~40–50 nm diameter organelles storing transmitter; classically clear-core (small molecule transmitters) |
| **Dense-core vesicles** | ~70–200 nm; store neuropeptides and amines; released outside the active zone, often with higher-frequency stimulation |
| **Mitochondria** | ATP for vesicle cycling and Ca²⁺ buffering |
| **Endoplasmic reticulum / endosomes** | Ca²⁺ stores and vesicle recycling |
| **Cytoskeleton** (actin, synapsin-bound vesicle clusters) | Organizes vesicle pools |

**Vesicle pools** (operationally defined):

| Pool | Approx. Size | Description |
| --- | --- | --- |
| Readily releasable pool (RRP) | Few to tens of vesicles per active zone | Docked and primed; released first |
| Recycling pool | Larger | Mobilized during sustained activity |
| Reserve pool | Largest | Tethered by synapsins; recruited under intense stimulation |

#### Synaptic Cleft

A ~20–40 nm space containing extracellular matrix, adhesion molecules, and enzymes (for example, acetylcholinesterase at the neuromuscular junction). Adhesion complexes include **neurexin–neuroligin**, **SynCAM**, **LRRTMs**, **cadherins**, and **Eph/ephrin**, which align pre- and postsynaptic specializations and shape synapse identity.

#### Postsynaptic Specialization

| Feature | Description |
| --- | --- |
| **Postsynaptic density (PSD)** | Electron-dense protein scaffold at excitatory synapses (PSD-95, Shank, Homer, SynGAP, CaMKII); anchors AMPA and NMDA receptors and signaling molecules |
| **Inhibitory postsynaptic scaffold** | Gephyrin (for glycine and GABA-A receptors), collybistin |
| **Dendritic spines** | Most excitatory synapses in cortex and hippocampus sit on spines (~0.5–2 µm) |
| **Receptors and ion channels** | Ionotropic and metabotropic receptors, plus voltage-gated channels that shape integration |

**Classical morphological types** (Gray's types):

| Type | Appearance | Typical Sign |
| --- | --- | --- |
| **Type I (asymmetric)** | Thick PSD, wider cleft | Excitatory (glutamatergic) |
| **Type II (symmetric)** | Thin PSD, narrower cleft | Inhibitory (GABAergic, glycinergic) |

---

### Neurotransmitters

#### Criteria for a Classical Neurotransmitter

1. Synthesized in (or accumulated by) the presynaptic neuron.
2. Stored in vesicles and released in a Ca²⁺-dependent manner upon stimulation.
3. Applied exogenously, it mimics the effect of nerve stimulation.
4. A mechanism exists for its removal or inactivation.

(Exceptions exist: for example, endocannabinoids and NO are non-vesicular and retrograde.)

#### Major Classes

| Class | Examples | Notes |
| --- | --- | --- |
| **Amino acids** | Glutamate (main excitatory), GABA and glycine (main inhibitory), aspartate, D-serine (co-agonist) | Fast ionotropic and slower metabotropic actions |
| **Biogenic amines** | Dopamine, norepinephrine, epinephrine, serotonin (5-HT), histamine | Mostly neuromodulatory; many via GPCRs |
| **Acetylcholine (ACh)** | — | Nicotinic (ionotropic) and muscarinic (metabotropic) receptors; neuromuscular junction, autonomic ganglia, CNS |
| **Purines** | ATP, adenosine | P2X (ionotropic), P2Y and P1 (metabotropic) |
| **Neuropeptides** | Substance P, enkephalins, endorphins, neuropeptide Y, oxytocin, vasopressin, orexin | Synthesized in the soma as precursors, packaged in dense-core vesicles; act at low concentrations over longer distances |
| **Gasotransmitters / lipid messengers** | Nitric oxide (NO), carbon monoxide, endocannabinoids (2-AG, anandamide) | Diffuse freely; often retrograde |

**Dale's principle** (classically): a neuron releases the same transmitter(s) at all its terminals. The modern view allows **co-transmission** (for example, GABA with glycine, glutamate with GABA in some cells, peptides with classical transmitters) while a neuron's overall transmitter identity remains consistent [Inference: strictness varies by cell type].

#### Synthesis, Storage, and Release Machinery Summary

| Transmitter | Synthesis | Vesicular Transporter | Removal |
| --- | --- | --- | --- |
| Glutamate | From glutamine via glutaminase | VGLUT1–3 | EAAT1–5 (astrocytes and neurons) |
| GABA | Glutamate → GABA via GAD65/67 | VGAT (also loads glycine) | GAT1–3; transaminated by GABA-T |
| Glycine | From serine (SHMT) | VGAT | GlyT1 (glia), GlyT2 (neurons) |
| ACh | Choline + acetyl-CoA via ChAT | VAChT | Acetylcholinesterase; choline reuptake by CHT |
| Dopamine | Tyrosine → L-DOPA (TH) → dopamine (AADC) | VMAT2 | DAT; MAO, COMT |
| Norepinephrine | Dopamine → NE (DBH) | VMAT2 | NET; MAO, COMT |
| Serotonin | Tryptophan → 5-HTP (TPH) → 5-HT | VMAT2 | SERT; MAO |

---

### The Synaptic Transmission Cycle

```mermaid
flowchart TD
    A[Action potential invades terminal] --> B[Voltage-gated Ca2+ channels open]
    B --> C[Ca2+ influx at the active zone]
    C --> D[Ca2+ binds synaptotagmin]
    D --> E[SNARE complex zippers<br/>vesicle fuses with membrane]
    E --> F[Transmitter released into cleft]
    F --> G[Binds postsynaptic receptors]
    G --> H[Postsynaptic current and potential<br/>EPSP or IPSP]
    F --> I[Reuptake, enzymatic degradation, diffusion]
    E --> J[Endocytosis and vesicle recycling]
    J --> K[Vesicle refilled by transporters]
    K --> E
```

#### Step 1: Presynaptic Depolarization and Ca²⁺ Entry

The AP waveform opens Cav2 channels, which are clustered within tens of nanometers of docked vesicles in many synapses (**nanodomain coupling**), while in others they are more distant (**microdomain coupling**). Local Ca²⁺ concentrations at the vesicle sensor can reach tens to hundreds of µM for a fraction of a millisecond.

The relation between release probability and Ca²⁺ is steeply nonlinear, approximately:

$$P_r \propto [Ca^{2+}]^n, \qquad n \approx 3\text{–}5$$

where $n$ reflects the cooperative binding of several Ca²⁺ ions to the release sensor. A small change in Ca²⁺ entry therefore produces a large change in release.

#### Step 2: Vesicle Docking and Priming

- **Docking**: Vesicles are tethered at the active zone.
- **Priming**: Munc13 (and Munc18) assemble SNARE proteins into a fusion-competent state; complexin clamps the primed state.
- Primed vesicles constitute the RRP.

#### Step 3: SNARE-Mediated Exocytosis

| Protein | Location | Role |
| --- | --- | --- |
| **Synaptobrevin (VAMP2)** | Vesicle (v-SNARE) | Forms four-helix bundle with target SNAREs |
| **Syntaxin-1** | Plasma membrane (t-SNARE) | Binds Munc18; core SNARE component |
| **SNAP-25** | Plasma membrane (t-SNARE) | Contributes two helices |
| **Synaptotagmin-1 (and -2, -9)** | Vesicle | Ca²⁺ sensor for fast synchronous release; binds Ca²⁺ via C2 domains and interacts with SNAREs and phospholipids |
| **Complexin** | Cytosol | Clamps and facilitates fusion |
| **Munc18, Munc13** | Cytosol / active zone | Template and prime SNARE assembly |
| **NSF and α-SNAP** | Cytosol | Disassemble SNARE complexes after fusion using ATP |

Assembly ("zippering") of the SNARE complex pulls vesicle and plasma membranes together, driving fusion pore opening. Ca²⁺ binding to synaptotagmin triggers fusion in less than a millisecond.

**Release modes**: **Synchronous** (tightly coupled to the AP via synaptotagmin-1/2), **asynchronous** (delayed, via synaptotagmin-7 and other sensors), and **spontaneous** (miniature events without an AP).

**Clostridial neurotoxins** cleave SNAREs: **botulinum toxins** (serotypes A–G) cleave SNAP-25, syntaxin, or synaptobrevin at cholinergic terminals, causing flaccid paralysis; **tetanus toxin** cleaves synaptobrevin in inhibitory interneurons after retrograde transport, causing spastic paralysis.

#### Step 4: Vesicle Recycling

| Mode | Description |
| --- | --- |
| **Clathrin-mediated endocytosis** | AP2, clathrin, dynamin, and endophilin retrieve membrane after full fusion (timescale of seconds) |
| **Kiss-and-run** | Transient fusion pore opens and closes without full collapse [Inference: prevalence at central synapses is debated] |
| **Ultrafast endocytosis** | Occurs within ~50–100 ms near the active zone at some synapses |
| **Bulk endocytosis** | Large membrane infoldings during intense activity; vesicles regenerate from endosomes |

After retrieval, vesicles are reacidified by the V-type H⁺-ATPase and refilled via transporters that exploit the proton electrochemical gradient. The V-ATPase generates the gradient used by VGLUT, VMAT, and VAChT.

---

### Quantal Analysis

Bernard Katz and colleagues (Fatt and Katz, 1952; del Castillo and Katz, 1954) showed at the frog neuromuscular junction that postsynaptic responses are composed of discrete units.

- **Miniature end-plate potentials (mEPPs)** (spontaneous, ~0.4–1 mV) are the response to a single vesicle; the amplitude of a single quantum is $q$.
- Evoked responses are integer multiples of $q$.

The mean evoked response is:

$$\bar{I} = N \cdot p \cdot q$$

where $N$ is the number of release sites, $p$ is the release probability per site, and $q$ is the quantal size. If release at each site is independent, the number of quanta released per stimulus follows a **binomial distribution**; at low $p$ and large $N$, it approximates a **Poisson distribution**:

$$P(k) = \frac{m^k e^{-m}}{k!}, \qquad m = N\,p$$

where $m$ is the **quantal content** (mean number of quanta released per stimulus).

**Example**

At a synapse, the mean mEPSC amplitude is $q = 15$ pA and the mean evoked EPSC is 90 pA. Estimate $m$, and compute the probability of a failure (no release) using the Poisson approximation.

$$m = \frac{90}{15} = 6, \qquad P(0) = e^{-6} \approx 0.0025$$

**Output**

The quantal content is 6, and failures are expected in about 0.25% of trials. At a low-release-probability synapse with $m = 0.5$, $P(0) = e^{-0.5} \approx 0.61$, i.e., failures in about 61% of trials. Estimates of this kind assume independence of sites and uniform $q$, which often does not hold exactly [Inference].

**Neuromuscular junction safety factor**: A motor neuron releases far more transmitter than the minimum needed to bring the muscle fiber to threshold (quantal content ~50–300 at normal Ca²⁺), so each AP reliably triggers a muscle action potential. In **myasthenia gravis** (autoantibodies to nicotinic ACh receptors) and **Lambert–Eaton myasthenic syndrome** (autoantibodies to presynaptic Cav2.1 channels), the safety factor falls.

---

### Postsynaptic Receptors

#### Ionotropic Receptors (Ligand-Gated Ion Channels)

| Receptor | Architecture | Ion Selectivity | $E_{rev}$ | Effect |
| --- | --- | --- | --- | --- |
| **Nicotinic ACh (muscle and neuronal)** | Pentamer (Cys-loop) | Na⁺, K⁺ (and Ca²⁺ in neuronal subtypes) | ~0 mV | Excitatory |
| **AMPA (GluA1–4)** | Tetramer | Na⁺, K⁺; Ca²⁺ if lacking GluA2 (edited Q/R site) | ~0 mV | Fast excitation |
| **NMDA (GluN1 + GluN2A–D)** | Tetramer | Na⁺, K⁺, high Ca²⁺ | ~0 mV | Slow excitation; voltage- and ligand-dependent |
| **Kainate (GluK1–5)** | Tetramer | Na⁺, K⁺ | ~0 mV | Excitation and modulation |
| **GABA-A** | Pentamer (Cys-loop) | Cl⁻ (and HCO₃⁻) | ≈ $E_{Cl}$ (about −70 to −80 mV in mature neurons) | Inhibition (hyperpolarizing or shunting) |
| **Glycine receptor** | Pentamer | Cl⁻ | ≈ $E_{Cl}$ | Inhibition (spinal cord, brainstem) |
| **5-HT3** | Pentamer | Na⁺, K⁺ | ~0 mV | Excitation |
| **P2X** | Trimer | Na⁺, K⁺, Ca²⁺ | ~0 mV | Excitation |

**NMDA receptor features**:

- Requires **glutamate and a co-agonist** (glycine or D-serine).
- **Mg²⁺ block** at resting potential, relieved by depolarization, so NMDA receptors act as **coincidence detectors** of presynaptic release and postsynaptic depolarization.
- High Ca²⁺ permeability allows activation of CaMKII and other signaling cascades that drive plasticity.
- Slow kinetics (decay time constants from tens to hundreds of ms) compared with AMPA receptors (a few ms).
- Blocked by APV (AP5), ketamine, memantine, and MK-801; excessive activation contributes to **excitotoxicity**.

#### Metabotropic Receptors (GPCRs)

| Family | Examples | Signaling |
| --- | --- | --- |
| mGluR group I (mGluR1, 5) | Glutamate | Gq → PLC → IP₃ and DAG, Ca²⁺ release |
| mGluR group II/III | Glutamate | Gi/o → ↓ cAMP; presynaptic inhibition |
| GABA-B | GABA | Gi/o → activates GIRK (K⁺) channels, inhibits Cav; slow inhibition |
| Muscarinic (M1–M5) | ACh | M1/3/5: Gq; M2/4: Gi/o |
| Adrenergic (α, β) | NE, epinephrine | Gq, Gi, Gs depending on subtype |
| Dopamine (D1-like, D2-like) | Dopamine | D1-like: Gs; D2-like: Gi |
| Serotonin (most 5-HT receptors) | 5-HT | Various |
| Opioid, neuropeptide receptors | Enkephalins, etc. | Mostly Gi/o |

Metabotropic signaling is slower (tens of ms to seconds or longer), can amplify via second messengers, and modulates excitability, transmitter release, and plasticity.

---

### Postsynaptic Potentials

#### Excitatory and Inhibitory Postsynaptic Potentials

- **EPSP**: Depolarizing; opens cation channels with $E_{rev}$ near 0 mV (glutamate, nicotinic ACh).
- **IPSP**: Hyperpolarizing (or shunting) when $E_{rev}$ lies below threshold; opens Cl⁻ (GABA-A, glycine) or K⁺ (GABA-B via GIRK) channels.

The synaptic current is:

$$I_{syn}(t) = g_{syn}(t)\,\big(V_m - E_{rev}\big)$$

Excitatory synapses have $E_{rev} \approx 0$ mV, so at $V_m = -70$ mV the driving force is large and inward. For inhibitory GABA-A synapses with $E_{Cl} = -75$ mV, at rest the driving force is small, producing little voltage change but a significant conductance increase that reduces the effect of excitatory inputs (**shunting inhibition**).

#### Typical Time Course

A synaptic conductance is often approximated by a **double exponential** (or alpha function):

$$g_{syn}(t) = \bar{g}\,\big(e^{-t/\tau_{decay}} - e^{-t/\tau_{rise}}\big)\cdot \text{norm}$$

| Receptor | Rise Time | Decay Time (approx.) |
| --- | --- | --- |
| AMPA | ~0.2–1 ms | ~1–5 ms |
| NMDA | ~5–10 ms | ~50–300 ms |
| GABA-A | ~0.5–2 ms | ~5–30 ms |
| GABA-B | tens of ms | hundreds of ms to seconds |
| Nicotinic (NMJ) | < 1 ms | ~1–2 ms |

#### Integration

| Process | Description |
| --- | --- |
| **Temporal summation** | Successive PSPs overlap within $\tau_m$ |
| **Spatial summation** | PSPs from different sites add, limited by the length constant $\lambda$ |
| **Shunting and inhibition** | Inhibitory synapses near the soma or AIS exert strong veto control |
| **Dendritic nonlinearities** | NMDA spikes, Ca²⁺ spikes, and Na⁺ spikes enable local computation |

Summed depolarization at the axon initial segment, if it reaches threshold, produces an action potential.

---

### Signal Termination

| Mechanism | Example |
| --- | --- |
| **Enzymatic degradation** | Acetylcholinesterase hydrolyzes ACh (turnover rate near 10⁴ s⁻¹ per enzyme), inhibited by organophosphates (nerve agents) and drugs such as neostigmine |
| **Reuptake** | Na⁺-coupled transporters (SERT, DAT, NET, GAT, EAAT, GlyT) into presynaptic terminals or glia |
| **Diffusion** | Glutamate diffuses out of the cleft within a millisecond or less |
| **Glial uptake and recycling** | Astrocytes take up glutamate via EAAT1/2 and convert it to glutamine (glutamine synthetase) for return to neurons |
| **Receptor desensitization** | Channels enter a closed, agonist-bound state during prolonged exposure |

---

### Presynaptic Modulation

- **Autoreceptors**: Presynaptic receptors for the terminal's own transmitter (for example, D2 autoreceptors, α2 adrenoceptors) usually reduce release via Gi/o.
- **Heteroreceptors**: Receptors for other transmitters (for example, GABA-B or mGluR on glutamatergic terminals; adenosine A1; opioid receptors).
- **Presynaptic inhibition**: Gβγ subunits inhibit Cav channels and SNARE function, lowering $p$.
- **Retrograde signaling**: Endocannabinoids (CB1 receptors) mediate depolarization-induced suppression of inhibition/excitation (DSI/DSE); NO and BDNF also act retrogradely.
- **Axo-axonic synapses**: Presynaptic inhibition or facilitation at the terminal, for example, GABAergic axo-axonic contacts on primary afferents.

---

### Synaptic Plasticity

#### Short-Term Plasticity (milliseconds to minutes)

| Form | Timescale | Mechanism | Effect |
| --- | --- | --- | --- |
| **Paired-pulse facilitation** | 10s–100s of ms | Residual presynaptic Ca²⁺ raises $p$ | Larger second response |
| **Short-term depression** | 100s of ms–s | Depletion of the RRP; Ca²⁺ channel inactivation | Smaller responses during trains |
| **Augmentation / post-tetanic potentiation (PTP)** | Seconds–minutes | Residual Ca²⁺, mitochondrial Ca²⁺ release, synapsin/PKC signaling | Enhanced release after a train |
| **Facilitation vs. depression balance** | — | Set by initial $p$: low-$p$ synapses tend to facilitate; high-$p$ synapses tend to depress | Filters information (for example, high-pass vs. low-pass) |

A widely used phenomenological model (Tsodyks–Markram) describes the fraction of available resources $x$ and utilization $u$:

$$\frac{dx}{dt} = \frac{1 - x}{\tau_{rec}} - u\,x\,\delta(t - t_{sp}), \qquad \frac{du}{dt} = -\frac{u}{\tau_{facil}} + U(1-u)\,\delta(t - t_{sp})$$

where $\tau_{rec}$ is the recovery time from depression, $\tau_{facil}$ is the facilitation decay time constant, $U$ is the baseline utilization, and $t_{sp}$ are spike times.

#### Long-Term Plasticity (minutes to lifetime)

**Long-term potentiation (LTP)** and **long-term depression (LTD)** are lasting changes in synaptic strength, first described for hippocampal perforant-path synapses (Bliss and Lømo, 1973).

| Feature | NMDA-Dependent LTP (CA1 Schaffer collateral) | NMDA-Dependent LTD |
| --- | --- | --- |
| Induction | High-frequency stimulation or pairing with postsynaptic depolarization | Prolonged low-frequency stimulation (~1 Hz) |
| Ca²⁺ signal | Large, rapid postsynaptic Ca²⁺ rise through NMDA receptors | Modest, prolonged Ca²⁺ rise |
| Key enzymes | CaMKII, PKA, PKC | Calcineurin (PP2B), PP1 |
| Expression | AMPA receptor phosphorylation and insertion (trafficking), increased spine size, possible presynaptic changes | AMPA receptor dephosphorylation and endocytosis, spine shrinkage |
| Late phase (L-LTP) | Requires protein synthesis, CREB-mediated transcription, structural change | Protein synthesis in some forms |

**Spike-timing-dependent plasticity (STDP)**: If the presynaptic spike precedes the postsynaptic spike by ~0–20 ms, LTP tends to result; if the order is reversed, LTD tends to result. The details vary by synapse and region.

**Homeostatic plasticity**: Synaptic scaling, adjustments of intrinsic excitability, and inhibitory plasticity stabilize overall network activity.

---

### Fast vs. Slow Synaptic Transmission

| Feature | Fast (Ionotropic) | Slow (Metabotropic) |
| --- | --- | --- |
| Latency | ~1 ms | tens to hundreds of ms |
| Duration | ms to tens of ms | seconds to minutes (or longer) |
| Mechanism | Direct channel gating | G-protein, second messengers, or kinases |
| Amplification | Limited | High |
| Role | Point-to-point signaling | Modulation, neuromodulation, plasticity |
| Spatial range | Cleft-restricted | Can extend beyond the synapse (**volume transmission**) |

---

### Specific Synapses

#### Neuromuscular Junction (NMJ)

- Presynaptic motor neuron terminal opposes the **motor end plate**, a postsynaptic membrane folded into **junctional folds** densely packed with **nicotinic ACh receptors** (~10,000 per µm²) and acetylcholinesterase in the basal lamina.
- One ACh quantum contains ~5,000–10,000 ACh molecules and opens about a thousand channels, producing an mEPP of ~0.5–1 mV.
- An AP in the motor neuron typically releases 50–300 quanta, generating an **end-plate potential (EPP)** of ~50 mV, well above the ~15–20 mV needed to trigger a muscle action potential.
- Agents: **curare** and **α-bungarotoxin** (competitive or irreversible nicotinic blockers), **succinylcholine** (depolarizing blocker), **neostigmine** and **pyridostigmine** (cholinesterase inhibitors), **botulinum toxin** (blocks ACh release).

#### Glutamatergic Synapse in the CNS

- Typically on dendritic spines, with AMPA receptors (fast) and NMDA receptors (slow, Ca²⁺-permeable) co-localized in the PSD.
- Release probability is often 0.1–0.5 per vesicle release site and varies across synapses.
- Astrocytic processes ensheath the synapse and uptake glutamate (the **tripartite synapse**).

#### GABAergic and Glycinergic Synapses

- Inhibitory synapses located on the soma, proximal dendrites, and the AIS (for example, basket and chandelier cells) provide strong control over firing.
- Chloride homeostasis (KCC2 and NKCC1) determines whether GABA-A receptor activation hyperpolarizes or depolarizes (see the developmental GABA switch).

#### Neuromodulatory Synapses and Volume Transmission

Dopaminergic, serotonergic, noradrenergic, and cholinergic projection systems release transmitter from varicosities that often lack tightly apposed postsynaptic specializations, so transmitter diffuses over micrometers to act on extrasynaptic GPCRs [Inference: the proportion of "wired" vs. "volume" transmission varies by system].

---

### Diagram: Chemical Synapse

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 480" width="820" height="480" font-family="sans-serif" font-size="12">

<title>Chemical Synapse and Neurotransmitter Release (svg_diagram)</title>

<rect width="820" height="480" fill="white" />

<text x="410" y="24" text-anchor="middle" font-size="15" font-weight="bold">Chemical Synapse and Neurotransmitter Release (svg_diagram)</text>



<path d="M120 50 H700 V215 H120 Z" fill="`#ebf8ff`" stroke="`#2b6cb0`" stroke-width="2" />

<text x="140" y="75" font-weight="bold">Presynaptic terminal</text>



<ellipse cx="620" cy="120" rx="40" ry="22" fill="`#fed7aa`" stroke="`#c05621`" />

<text x="620" y="124" text-anchor="middle" font-size="11">Mitochondrion</text>



<g fill="`#bee3f8`" stroke="`#2b6cb0`" stroke-width="1.5">

<circle cx="210" cy="110" r="14" />

<circle cx="250" cy="140" r="14" />

<circle cx="190" cy="160" r="14" />

<circle cx="300" cy="120" r="14" />

</g>

<text x="250" y="102" text-anchor="middle" font-size="11">Reserve pool</text>



<g fill="`#9ae6b4`" stroke="`#276749`" stroke-width="1.5">

<circle cx="380" cy="190" r="14" />

<circle cx="440" cy="190" r="14" />

</g>

<text x="410" y="165" text-anchor="middle" font-size="11">Docked / primed vesicles</text>



<g fill="`#fbd38d`" stroke="`#c05621`" stroke-width="2">

<rect x="335" y="207" width="16" height="16" />

<rect x="470" y="207" width="16" height="16" />

</g>

<text x="410" y="238" text-anchor="middle" font-size="11" fill="`#c05621`" dx="-120">Cav2 channel (Ca2+ in)</text>



<rect x="120" y="215" width="580" height="8" fill="`#2b6cb0`" />



<rect x="120" y="223" width="580" height="40" fill="`#f7fafc`" />

<text x="140" y="248" font-size="11" fill="`#4a5568`">Synaptic cleft (20-40 nm)</text>



<g fill="`#805ad5`">

<circle cx="390" cy="235" r="3" />

<circle cx="410" cy="245" r="3" />

<circle cx="430" cy="236" r="3" />

<circle cx="450" cy="248" r="3" />

<circle cx="470" cy="238" r="3" />

<circle cx="420" cy="255" r="3" />

</g>

<text x="560" y="250" font-size="11" fill="`#553c9a`">Neurotransmitter</text>



<rect x="120" y="263" width="580" height="8" fill="`#c53030`" />



<g fill="`#feb2b2`" stroke="`#9b2c2c`" stroke-width="2">

<rect x="375" y="263" width="22" height="22" />

<rect x="420" y="263" width="22" height="22" />

<rect x="465" y="263" width="22" height="22" />

</g>

<text x="430" y="305" text-anchor="middle" font-size="11" fill="`#9b2c2c`">Postsynaptic receptors (ionotropic and metabotropic) on PSD</text>



<path d="M120 271 H700 V440 H120 Z" fill="`#fff5f5`" stroke="`#c53030`" stroke-width="2" />

<text x="140" y="430" font-weight="bold">Postsynaptic cell (EPSP or IPSP)</text>



<line x1="430" y1="320" x2="430" y2="380" stroke="`#9b2c2c`" stroke-width="3" />

<polygon points="430,388 422,372 438,372" fill="`#9b2c2c`" />

<text x="445" y="360" font-size="11" fill="`#9b2c2c`">Ion flux</text>



<ellipse cx="710" cy="243" rx="12" ry="28" fill="`#e9d8fd`" stroke="`#6b46c1`" />

<text x="745" y="262" text-anchor="middle" font-size="11" fill="`#553c9a`">Glial uptake</text>



<line x1="100" y1="100" x2="125" y2="100" stroke="black" stroke-width="2" />

<text x="60" y="95" font-size="11">Action</text>

<text x="60" y="109" font-size="11">potential</text>

</svg>

---

### Worked Problems

**Example 1: Synaptic delay and distance**

Diffusion time for a transmitter across a cleft of width $x = 30$ nm, with diffusion coefficient $D \approx 4 \times 10^{-6}\ \text{cm}^2/\text{s}$ (about $4 \times 10^{2}\ \mu\text{m}^2/\text{s}$ for small molecules in water):

$$t \approx \frac{x^2}{2D} = \frac{(30\times10^{-7}\ \text{cm})^2}{2 \times 4\times10^{-6}\ \text{cm}^2/\text{s}} = \frac{9\times10^{-12}}{8\times10^{-6}} \approx 1.1\times10^{-6}\ \text{s}$$

**Output**

Diffusion across the cleft takes roughly 1 µs, negligible compared with the ~0.5–2 ms synaptic delay. Most of the delay comes from Ca²⁺ channel kinetics, vesicle fusion, and receptor activation. (The estimate assumes free diffusion in water; the actual cleft is crowded and may slow diffusion several-fold.)

**Example 2: EPSP amplitude from conductance**

A synapse opens a peak conductance $g_{syn} = 0.5\ \text{nS}$ with $E_{rev} = 0$ mV. The postsynaptic neuron has $V_m = -70$ mV and an input resistance $R_{in} = 200\ \text{M}\Omega$. Estimate the peak EPSP amplitude (ignoring time dependence and the capacitive filtering effect).

$$I_{syn} = g_{syn}(V_m - E_{rev}) = 0.5\ \text{nS} \times (-70\ \text{mV}) = -35\ \text{pA}$$



$$\Delta V \approx |I_{syn}| \cdot R_{in} = 35\ \text{pA} \times 200\ \text{M}\Omega = 7\ \text{mV}$$

**Output**

The idealized steady-state estimate is ~7 mV. Real EPSPs peak lower (typically ~0.1–1 mV for single central synapses) because synaptic conductances last only a few milliseconds, so capacitive filtering reduces the peak, and because most central unitary conductances are smaller than 0.5 nS. Reaching threshold generally needs many coincident inputs.

**Example 3: Short-term plasticity simulation**

```python
import numpy as np
import matplotlib.pyplot as plt

# Tsodyks-Markram short-term plasticity (event-based, discrete updates)
U, tau_rec, tau_facil = 0.2, 500.0, 50.0   # ms (illustrative values)
spike_times = np.arange(0, 400, 20.0)      # 50 Hz train for 400 ms

x, u = 1.0, U
last_t = spike_times[0]
amplitudes = []
for i, t in enumerate(spike_times):
    dt = t - last_t
    if i > 0:
        # recover between spikes
        x = 1 - (1 - x) * np.exp(-dt / tau_rec)
        u = U + (u - U) * np.exp(-dt / tau_facil)
    u = u + U * (1 - u)       # facilitation jump at the spike
    amp = u * x               # relative PSC amplitude
    x = x - u * x             # resource depletion
    amplitudes.append(amp)
    last_t = t

plt.plot(range(1, len(amplitudes) + 1), amplitudes, "o-")
plt.xlabel("Spike number in train"); plt.ylabel("Relative PSC amplitude")
plt.title("Short-term plasticity during a 50 Hz train")
plt.show()
```

**Output**

With a low baseline $U$ and slow recovery, the first few responses may facilitate slightly, followed by depression as the resource variable $x$ is depleted, leading to a steady-state amplitude below the first response. Changing $U$ to 0.6 produces stronger initial depression. The parameters are illustrative, and the exact trajectory depends on the model variant and the values chosen.

---

### Pharmacology of Chemical Synapses

| Agent | Target | Effect |
| --- | --- | --- |
| **Botulinum toxin** | SNARE cleavage (SNAP-25, etc.) | Blocks ACh release; flaccid paralysis (also used therapeutically) |
| **Tetanus toxin** | Synaptobrevin cleavage in inhibitory interneurons | Disinhibition; spastic paralysis |
| **α-Latrotoxin** | Presynaptic receptors (neurexins, latrophilins) | Massive transmitter release |
| **ω-Conotoxins** | Cav2.2 | Block presynaptic Ca²⁺ entry; analgesia (ziconotide) |
| **Reserpine** | VMAT | Depletes monoamines |
| **Amphetamine, cocaine, methylphenidate** | DAT/NET/SERT (reverse transport or blockade) | Raise extracellular monoamines |
| **SSRIs (for example, fluoxetine)** | SERT | Increase synaptic 5-HT |
| **MAO inhibitors** | Monoamine oxidase | Increase monoamine stores |
| **Acetylcholinesterase inhibitors** (donepezil, neostigmine; organophosphates) | AChE | Prolong ACh action |
| **Curare, α-bungarotoxin** | Nicotinic receptors | Neuromuscular block |
| **Benzodiazepines, barbiturates** | GABA-A (allosteric modulators) | Enhanced inhibition |
| **Bicuculline, picrotoxin** | GABA-A | Block inhibition; convulsant |
| **Strychnine** | Glycine receptors | Block spinal inhibition; convulsant |
| **Ketamine, PCP, memantine, APV** | NMDA receptor | Channel block or competitive antagonism |
| **Levetiracetam** | SV2A | Anticonvulsant (mechanism incompletely defined [Inference]) |
| **Gabapentin and pregabalin** | α2δ subunit of Cav channels | Reduce transmitter release; analgesic and anticonvulsant |
| **Opioids** | μ, δ, κ GPCRs | Inhibit Cav, activate GIRK; analgesia |

Effects vary by dose, subtype, and tissue.

---

### Clinical Relevance

| Condition | Synaptic Mechanism |
| --- | --- |
| **Myasthenia gravis** | Autoantibodies against nicotinic AChR at the NMJ |
| **Lambert–Eaton myasthenic syndrome** | Autoantibodies against presynaptic Cav2.1 |
| **Botulism and tetanus** | SNARE cleavage by clostridial toxins |
| **Parkinson's disease** | Degeneration of nigrostriatal dopaminergic neurons; treated with L-DOPA and dopamine agonists |
| **Depression and anxiety disorders** | Altered monoaminergic and GABAergic/glutamatergic signaling; targets of SSRIs, SNRIs, benzodiazepines, ketamine (esketamine) [Inference: mechanisms remain under study] |
| **Schizophrenia** | Dopaminergic and NMDA receptor hypofunction hypotheses |
| **Epilepsy** | Imbalance of excitation and inhibition; many drugs target Nav, GABA-A, SV2A, or Cav channels |
| **Alzheimer's disease** | Early synapse loss; cholinergic deficit; amyloid-β and tau effects on synaptic function |
| **Autism spectrum disorder and intellectual disability** | Mutations in synaptic genes (*NRXN1*, *NLGN3/4*, *SHANK3*, *SYNGAP1*) |
| **Addiction** | Drug-induced adaptations in dopaminergic and glutamatergic synapses |
| **Excitotoxicity (stroke, trauma)** | Excess glutamate and NMDA receptor-mediated Ca²⁺ overload |
| **Congenital myasthenic syndromes** | Mutations in AChR, rapsyn, choline acetyltransferase, or agrin–MuSK pathway components |

Presentations and mechanisms vary between individuals.

---

### Experimental Methods

| Method | Purpose |
| --- | --- |
| Whole-cell patch clamp (voltage and current clamp) | EPSCs/IPSCs, mEPSCs, synaptic integration |
| Paired recordings | Unitary connection properties between identified neurons |
| Minimal stimulation and quantal analysis | Estimate $N$, $p$, $q$ |
| Optogenetics and optical stimulation | Activate defined presynaptic populations |
| Glutamate or GABA uncaging | Map receptor distribution and synaptic inputs |
| Ca²⁺ imaging and iGluSnFR / pHluorin imaging | Visualize release and vesicle cycling (synaptopHluorin) |
| Electron microscopy, electron tomography, flash-and-freeze | Ultrastructure, vesicle docking, endocytosis kinetics |
| Super-resolution microscopy (STORM, STED), expansion microscopy | Nanoscale organization of active zones and PSDs |
| Capacitance measurements (calyx of Held, mossy fiber bouton) | Presynaptic exocytosis and endocytosis |
| Microdialysis, fast-scan cyclic voltammetry, genetically encoded sensors | Measure extracellular transmitter |
| Genetics (knockouts, conditional deletions, CRISPR) | Dissect protein function |

---

### Comparison: Chemical vs. Electrical Synapses

| Feature | Chemical | Electrical |
| --- | --- | --- |
| Cleft | 20–40 nm | 2–4 nm |
| Delay | ~0.5–5 ms | Near zero |
| Directionality | Unidirectional | Usually bidirectional |
| Gain | Can amplify | Attenuates |
| Sign | Excitatory or inhibitory | Same sign as source |
| Plasticity | Extensive | Moderate |
| Molecular basis | Vesicles, receptors, transporters | Connexin or innexin channels |

---

### Common Misconceptions

- **"Neurotransmitters are either excitatory or inhibitory."** The effect is set by the **receptor** and the ion gradients: ACh excites skeletal muscle (nicotinic) but slows the heart (M2); GABA can depolarize immature neurons.
- **"A single presynaptic spike always triggers release."** Release probability per active zone is often well below 1, so failures are common at many central synapses.
- **"Vesicles release all of their contents at random sites in the terminal."** Release is concentrated at active zones near Ca²⁺ channels.
- **"The synaptic delay is due to transmitter diffusion."** Diffusion across the cleft is on the order of microseconds; most delay is from Ca²⁺ channel opening and the fusion machinery.
- **"Reuptake is the only way transmitters are cleared."** Enzymatic degradation (ACh), diffusion, and glial uptake are also major mechanisms.
- **"LTP is purely postsynaptic."** Evidence supports both postsynaptic and presynaptic components, varying by synapse.
- **"Neuropeptides act like classical fast transmitters."** They act via GPCRs, are released from dense-core vesicles, and can act at a distance with slower, longer-lasting effects.
- **"Dale's principle means one neuron releases exactly one transmitter."** Co-transmission is common.

---

**Conclusion**

Chemical synapses convert presynaptic action potentials into graded postsynaptic responses through a tightly regulated sequence: Ca²⁺ entry through Cav2 channels, SNARE- and synaptotagmin-mediated vesicle fusion, transmitter diffusion across the cleft, receptor activation, and rapid clearance. The mix of ionotropic and metabotropic receptors, quantal release statistics, presynaptic modulation, and activity-dependent plasticity makes chemical synapses highly adaptable computational elements. Disruption at any step underlies many neurological and psychiatric disorders and provides the targets for much of neuropharmacology.

**Related Topics**

- Neurotransmitter receptors and their pharmacology
- Excitatory and inhibitory postsynaptic potentials and synaptic integration
- Short-term and long-term synaptic plasticity (LTP, LTD, STDP)
- SNARE complex and synaptic vesicle cycle
- Neuromuscular junction physiology
- Neuromodulation and G-protein signaling
- Astrocyte–neuron interactions at the tripartite synapse
- Homeostatic plasticity and excitation–inhibition balance
- Synaptopathies and neurodevelopmental disorders
- Computational models of synaptic transmission
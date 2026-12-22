## Neurotransmitters


### Overview

A **neurotransmitter** is a chemical messenger released by a neuron (or glial cell) that carries a signal across a synapse to a target cell, where it binds specific receptors and alters the target's electrical or biochemical state. Neurotransmitters are synthesized in or taken up by the presynaptic cell, stored (usually in vesicles), released in response to a stimulus (typically Ca²⁺ entry), act on receptors, and are then removed or inactivated.

The effect of a neurotransmitter is not intrinsic to the molecule. It is determined by the **receptor subtype** the molecule binds, the **ion gradients** of the target cell, and the **location** of the synapse. For example, acetylcholine excites skeletal muscle through nicotinic receptors but slows the heart through muscarinic M2 receptors.

**Key Points**

- Neurotransmitters fall into several chemical classes: amino acids, biogenic amines, acetylcholine, purines, neuropeptides, and gaseous or lipid messengers.
- Small-molecule transmitters are generally packaged in **small clear-core vesicles**, whereas neuropeptides are packaged in **large dense-core vesicles**.
- Receptors are either **ionotropic** (fast, ligand-gated channels) or **metabotropic** (slower, G-protein-coupled).
- Signal termination occurs through **reuptake**, **enzymatic degradation**, **diffusion**, and **glial uptake**.
- Many drugs, toxins, and diseases act at specific steps of the neurotransmitter life cycle.
- Concentrations, timescales, and distributions are approximate and vary by brain region, synapse type, species, and temperature.

---

### Prerequisites: Concepts Used Here

- **Chemical synapse**: A junction where presynaptic Ca²⁺-triggered, SNARE-mediated vesicle fusion releases transmitter into a ~20–40 nm cleft, producing a postsynaptic response.
- **Reversal potential ($E_{rev}$)**: The membrane voltage at which current through a receptor channel reverses direction; it depends on the channel's ion selectivity. Excitatory ionotropic receptors typically have $E_{rev} \approx 0$ mV; Cl⁻-selective receptors have $E_{rev} \approx E_{Cl}$.
- **G-protein-coupled receptor (GPCR)**: A seven-transmembrane receptor that signals through heterotrimeric G proteins ($G_s$, $G_{i/o}$, $G_q$) and second messengers such as cAMP, IP₃, and DAG.

---

### Criteria and Classification

#### Classical Criteria for a Neurotransmitter

1. The substance is **synthesized** in, or accumulated by, the presynaptic neuron.
2. It is **stored** in the presynaptic terminal and **released** in a Ca²⁺-dependent manner.
3. **Exogenous application** at physiological concentrations mimics the effect of nerve stimulation.
4. A **mechanism of removal** or inactivation exists.
5. Pharmacological agents that block or enhance its action have parallel effects on synaptic transmission.

Exceptions exist: nitric oxide and endocannabinoids are not stored in vesicles and often act retrogradely; adenosine is generated extracellularly from released ATP.

#### Major Classes

| Class | Examples | Typical Receptors | Typical Speed |
| --- | --- | --- | --- |
| Amino acids | Glutamate, GABA, glycine, aspartate, D-serine | Ionotropic and metabotropic | Fast and slow |
| Acetylcholine | ACh | Nicotinic (ionotropic), muscarinic (metabotropic) | Fast and slow |
| Biogenic amines (catecholamines) | Dopamine, norepinephrine, epinephrine | GPCRs | Slow (modulatory) |
| Biogenic amines (other) | Serotonin (5-HT), histamine | Mostly GPCRs; 5-HT₃ is ionotropic | Slow, one fast |
| Purines | ATP, adenosine | P2X (ionotropic), P2Y and P1 (metabotropic) | Fast and slow |
| Neuropeptides | Substance P, enkephalins, endorphins, NPY, oxytocin, vasopressin, orexin | GPCRs | Slow, long-lasting |
| Gases | NO, CO, H₂S | Soluble guanylyl cyclase, protein modification | Slow, diffusible |
| Lipid messengers | Anandamide, 2-AG | CB1/CB2 GPCRs | Retrograde, slow |

---

### Life Cycle of a Neurotransmitter

```mermaid
flowchart TD
    A[Synthesis<br/>enzymes and precursors] --> B[Vesicular loading<br/>VGLUT, VGAT, VAChT, VMAT]
    B --> C[Storage and docking<br/>active zone]
    C --> D[Ca2+-triggered release<br/>SNARE and synaptotagmin]
    D --> E[Receptor binding<br/>ionotropic or metabotropic]
    E --> F[Postsynaptic response]
    D --> G[Termination]
    G --> H[Reuptake by transporters]
    G --> I[Enzymatic degradation]
    G --> J[Diffusion and glial uptake]
    H --> A
    I --> A
```

#### 1. Synthesis

- **Small-molecule transmitters** are synthesized in the terminal by cytosolic enzymes, with rate-limiting steps often subject to feedback regulation. Enzymes are made in the soma and delivered by axonal transport.
- **Neuropeptides** are synthesized in the soma as large precursor **prepropeptides** on rough ER, processed in the Golgi and during transport in dense-core vesicles by prohormone convertases, then delivered to terminals by fast axonal transport.

#### 2. Vesicular Loading

Vesicular transporters use the proton electrochemical gradient generated by the **V-type H⁺-ATPase** to concentrate transmitter inside vesicles (to roughly 0.1–0.5 M for some transmitters).

| Transporter | Substrate | Dominant Driving Force Component |
| --- | --- | --- |
| VGLUT1–3 | Glutamate | Membrane potential ($\Delta\psi$) |
| VGAT | GABA, glycine | Mainly $\Delta$pH and $\Delta\psi$ |
| VAChT | ACh | $\Delta$pH |
| VMAT1/2 | Dopamine, NE, 5-HT, histamine | $\Delta$pH |

Vesicle content determines **quantal size**, and increasing transporter expression can increase the amount per vesicle.

#### 3. Release

Ca²⁺ entry through Cav2 channels triggers SNARE-mediated fusion. Small clear-core vesicle release occurs at active zones with a delay of well under 1 ms from Ca²⁺ entry; dense-core vesicle release often requires higher-frequency stimulation and occurs at sites outside the active zone, with a longer latency [Inference: details vary by cell type].

#### 4. Receptor Binding and Signal Transduction

Binding opens channels (ionotropic) or activates G proteins (metabotropic), as detailed later.

#### 5. Termination

| Mechanism | Example |
| --- | --- |
| Enzymatic degradation | Acetylcholinesterase hydrolyzes ACh to choline and acetate; MAO and COMT degrade catecholamines; peptidases degrade neuropeptides |
| Reuptake | Na⁺-coupled plasma membrane transporters (SERT, DAT, NET, GAT, EAAT, GlyT, CHT) |
| Glial uptake and metabolism | Astrocytic EAAT1/EAAT2 uptake; glutamine synthetase converts glutamate to glutamine, returned to neurons (the glutamate–glutamine cycle) |
| Diffusion | Dilution away from the cleft; dominant for peptides and volume transmission |
| Receptor desensitization | Closes channels despite ongoing agonist presence |

---

### Amino Acid Neurotransmitters

#### Glutamate

The principal excitatory transmitter of the vertebrate CNS. Cytosolic concentration is ~10 mM; extracellular concentration is kept in the low micromolar range or below.

- **Synthesis**: From glutamine (via glutaminase) and from α-ketoglutarate through transamination.
- **Vesicular transport**: VGLUT1, VGLUT2, VGLUT3.
- **Receptors**:

| Receptor | Type | Key Properties |
| --- | --- | --- |
| AMPA (GluA1–4) | Ionotropic | Fast Na⁺/K⁺ current; decay a few ms; GluA2-lacking receptors are Ca²⁺-permeable |
| NMDA (GluN1 + GluN2A–D, GluN3) | Ionotropic | Requires glycine or D-serine co-agonist; Mg²⁺ block relieved by depolarization; high Ca²⁺ permeability; slow decay (tens to hundreds of ms) |
| Kainate (GluK1–5) | Ionotropic | Pre- and postsynaptic modulation |
| mGluR1/5 | Metabotropic (Gq) | PLC activation, Ca²⁺ release |
| mGluR2/3 and mGluR4/6/7/8 | Metabotropic (Gi/o) | Reduce release, inhibit cAMP |

- **Termination**: EAAT1 (GLAST), EAAT2 (GLT-1) in astrocytes (the majority of uptake), EAAT3 in neurons.
- **Pathology**: Excess extracellular glutamate causes **excitotoxicity** through sustained NMDA receptor Ca²⁺ influx (stroke, trauma, possibly neurodegeneration).

**NMDA receptor coincidence detection**: Channel opening requires both glutamate binding and postsynaptic depolarization, linking the receptor to Hebbian plasticity.

#### GABA (γ-aminobutyric acid)

The principal inhibitory transmitter in the mature brain.

- **Synthesis**: Glutamate → GABA by **glutamic acid decarboxylase** (GAD65 and GAD67), with pyridoxal phosphate (vitamin B₆) as a cofactor.
- **Vesicular transport**: VGAT.
- **Receptors**: **GABA-A** (pentameric Cl⁻ channel; modulated by benzodiazepines, barbiturates, neurosteroids, and general anesthetics) and **GABA-B** (Gi/o GPCR that activates GIRK K⁺ channels and inhibits Cav channels).
- **Polarity of GABA-A responses** depends on $E_{Cl}$, which is set by KCC2 (lowers [Cl⁻]ᵢ in mature neurons) and NKCC1 (raises [Cl⁻]ᵢ in immature neurons). For a mature neuron with $[Cl^-]_{out} = 110$ mM and $[Cl^-]_{in} = 8$ mM at 37 °C:

$$E_{Cl} = -61.5\log_{10}\frac{110}{8} \approx -70\ \text{mV}$$

- **Termination**: GAT-1 (neurons) and GAT-3 (astrocytes); GABA transaminase degrades GABA.
- **Types of inhibition**: **Phasic** (synaptic, millisecond) and **tonic** (extrasynaptic receptors containing α5 or δ subunits, responding to ambient GABA).

#### Glycine

- Major inhibitory transmitter in the spinal cord and brainstem; acts on pentameric **glycine receptors** (Cl⁻ channels, blocked by **strychnine**).
- Also an obligatory **co-agonist** at NMDA receptors.
- Termination: GlyT1 (glia) and GlyT2 (neurons).

---

### Acetylcholine

The first neurotransmitter identified (Loewi's *Vagusstoff* experiment, 1921; characterized by Dale).

- **Synthesis**: Choline + acetyl-CoA → ACh by **choline acetyltransferase (ChAT)** in cholinergic terminals; choline is taken up by the high-affinity **choline transporter (CHT)**, the rate-limiting step.
- **Vesicular transport**: VAChT.
- **Termination**: **Acetylcholinesterase (AChE)** in the synaptic cleft hydrolyzes ACh extremely rapidly; choline is recycled via CHT.

| Receptor | Mechanism | Locations and Effects |
| --- | --- | --- |
| **Nicotinic (nAChR)** | Pentameric ligand-gated cation channel | Skeletal muscle (α1₂β1δε), autonomic ganglia (α3β4), CNS (α4β2, α7); fast excitation |
| **Muscarinic M1, M3, M5** | Gq | Excitation, glandular secretion, smooth muscle contraction |
| **Muscarinic M2, M4** | Gi/o | Slowing of the heart (M2), inhibition |

**Major cholinergic systems**: motor neurons (neuromuscular junction), preganglionic autonomic neurons, postganglionic parasympathetic neurons, basal forebrain cholinergic neurons (attention, learning), and the pedunculopontine and laterodorsal tegmental nuclei.

**Clinical relevance**: Myasthenia gravis (anti-nAChR antibodies), Alzheimer's disease (cholinergic deficit; treated with AChE inhibitors such as donepezil), organophosphate nerve agent poisoning (AChE inhibition), curare (nicotinic antagonist), botulinum toxin (blocks release), atropine (muscarinic antagonist).

---

### Biogenic Amines

#### Catecholamine Synthesis Pathway

```mermaid
flowchart LR
    A[Tyrosine] -->|Tyrosine hydroxylase<br/>rate limiting| B[L-DOPA]
    B -->|Aromatic L-amino acid<br/>decarboxylase| C[Dopamine]
    C -->|Dopamine beta-hydroxylase<br/>in vesicles| D[Norepinephrine]
    D -->|PNMT| E[Epinephrine]
```

#### Dopamine

- **Synthesis**: Tyrosine → L-DOPA (tyrosine hydroxylase, rate-limiting, requires tetrahydrobiopterin) → dopamine (AADC).
- **Storage**: VMAT2.
- **Termination**: Reuptake by **DAT**; degradation by **MAO** and **COMT**. In prefrontal cortex, where DAT is sparse, COMT and diffusion play a larger role [Inference].
- **Receptors**: **D1-like (D1, D5)**: Gs, ↑ cAMP; **D2-like (D2, D3, D4)**: Gi/o, ↓ cAMP.
- **Pathways**: nigrostriatal (motor control), mesolimbic (reward, motivation), mesocortical (cognition), tuberoinfundibular (inhibits prolactin).
- **Clinical**: Parkinson's disease (loss of nigrostriatal neurons; L-DOPA, dopamine agonists, MAO-B inhibitors), schizophrenia (D2 antagonist antipsychotics), addiction (cocaine blocks DAT; amphetamine reverses DAT and disrupts VMAT2), ADHD (methylphenidate).

#### Norepinephrine (Noradrenaline)

- **Synthesis**: Dopamine → NE by dopamine β-hydroxylase (inside vesicles).
- **Origin**: **Locus coeruleus** (pons) projects widely; also sympathetic postganglionic neurons.
- **Receptors**: α1 (Gq), α2 (Gi/o, also autoreceptor), β1–β3 (Gs).
- **Functions**: Arousal, attention, stress responses, sympathetic activation.
- **Termination**: NET reuptake; MAO and COMT.

#### Epinephrine (Adrenaline)

Minor CNS transmitter (brainstem neurons); mainly a hormone from the adrenal medulla. Synthesized by **PNMT** (requires cortisol).

#### Serotonin (5-Hydroxytryptamine, 5-HT)

- **Synthesis**: Tryptophan → 5-HTP (tryptophan hydroxylase, TPH2 in the brain, rate-limiting) → 5-HT (AADC).
- **Origin**: **Raphe nuclei** in the brainstem project throughout the CNS; most of the body's 5-HT is in gut enterochromaffin cells.
- **Receptors**: At least 14 subtypes. 5-HT₃ is a ligand-gated cation channel; the others are GPCRs (5-HT₁: Gi/o; 5-HT₂: Gq; 5-HT₄/6/7: Gs).
- **Termination**: SERT reuptake; MAO degradation to 5-HIAA.
- **Functions**: Mood, sleep, appetite, nociception, gastrointestinal motility.
- **Clinical**: SSRIs (block SERT) for depression and anxiety; triptans (5-HT₁B/₁D agonists) for migraine; 5-HT₃ antagonists (ondansetron) for nausea; serotonin syndrome from excess serotonergic activity; psychedelics such as LSD and psilocybin act on 5-HT₂A receptors.

#### Histamine

- **Synthesis**: Histidine → histamine by histidine decarboxylase.
- **Origin**: **Tuberomammillary nucleus** of the hypothalamus.
- **Receptors**: H1 (Gq), H2 (Gs), H3 (Gi/o autoreceptor), H4.
- **Functions**: Wakefulness, appetite regulation. First-generation H1 antihistamines cause sedation by blocking central H1 receptors.

---

### Purines

#### ATP and Adenosine

- **ATP** is co-stored and co-released with other transmitters (for example, with norepinephrine in sympathetic nerves, ACh, and glutamate) and is released by astrocytes. It acts on **P2X** (ionotropic cation channels) and **P2Y** (GPCR) receptors.
- Extracellular ATP is degraded by ectonucleotidases (CD39 and CD73) to **adenosine**, which acts on **P1 receptors** (A1: Gi/o, inhibitory, reduces release and promotes sleep pressure; A2A: Gs).
- **Caffeine** is an adenosine receptor antagonist (A1 and A2A).
- **Roles**: Neuron–glia signaling, microglial chemotaxis (P2Y12), nociception, sleep homeostasis.

---

### Neuropeptides

#### Properties

| Property | Description |
| --- | --- |
| Size | 3 to ~40 amino acids |
| Synthesis | Soma (ribosomes → ER → Golgi), from **preprohormone** precursors |
| Packaging and transport | Large dense-core vesicles; fast axonal transport |
| Release | Extrasynaptic sites; typically requires higher-frequency firing and a global Ca²⁺ rise |
| Receptors | Almost exclusively GPCRs |
| Potency | Active at nanomolar concentrations |
| Termination | Peptidase degradation and diffusion; **no efficient reuptake** |
| Pattern | Frequently co-released with classical transmitters |

#### Examples

| Peptide | Function (illustrative) |
| --- | --- |
| **Substance P** | Nociception (NK1 receptor), emesis |
| **Opioid peptides** (β-endorphin, enkephalins, dynorphins) | Analgesia and reward via μ, δ, κ receptors |
| **Neuropeptide Y** | Feeding stimulation, anxiolysis |
| **Oxytocin and vasopressin** | Social behavior, parturition, lactation, water balance |
| **Orexin/hypocretin** | Wakefulness; loss of orexin neurons causes narcolepsy type 1 |
| **CRH** | Stress response |
| **VIP, CCK, somatostatin, galanin** | Modulation of cortical interneuron function, gut, and endocrine axes |

---

### Gaseous and Lipid Messengers

#### Nitric Oxide (NO)

- Synthesized on demand from L-arginine by **nitric oxide synthase** (nNOS is activated by Ca²⁺/calmodulin, for example after NMDA receptor activation).
- Not stored in vesicles; diffuses freely, acting through **soluble guanylyl cyclase** → cGMP, often as a retrograde signal in LTP at some synapses [Inference: the extent of its role varies by synapse].
- Also important in vasodilation (endothelial NO) and gut motility.

#### Endocannabinoids

- **2-AG** and **anandamide** are synthesized on demand from membrane lipids in the postsynaptic cell and act **retrogradely** on presynaptic **CB1** receptors (Gi/o), which reduce Ca²⁺ entry and release probability.
- Mediate **DSI/DSE** (depolarization-induced suppression of inhibition or excitation) and some forms of LTD.
- Exogenous ligands: Δ⁹-tetrahydrocannabinol (THC) is a CB1 partial agonist.

---

### Ionotropic versus Metabotropic Signaling

| Feature | Ionotropic | Metabotropic |
| --- | --- | --- |
| Structure | Ligand-gated ion channel (Cys-loop pentamers, glutamate-receptor tetramers, P2X trimers) | Seven-transmembrane GPCR |
| Onset | < 1–2 ms | tens of ms to seconds |
| Duration | ms to hundreds of ms | seconds to minutes (or longer) |
| Mechanism | Direct ion flux | G proteins, second messengers, kinases, effector channels |
| Amplification | Low | High |
| Role | Fast point-to-point signaling | Modulation, plasticity, tuning excitability |
| Location | Mostly within the synapse | Often perisynaptic or extrasynaptic; volume transmission |

**Second messenger pathways** (summary):

| G Protein | Effector | Messenger | Typical Outcome |
| --- | --- | --- | --- |
| Gs | Adenylyl cyclase ↑ | cAMP ↑ → PKA | Phosphorylation of channels and CREB |
| Gi/o | Adenylyl cyclase ↓; GIRK ↑; Cav ↓ (via Gβγ) | cAMP ↓ | Hyperpolarization, reduced release |
| Gq | Phospholipase C | IP₃ (Ca²⁺ release) and DAG (PKC) | Excitation, Ca²⁺ signaling |

**Example (postsynaptic effect depends on receptor)**

Consider acetylcholine release:

1. At a skeletal muscle end plate (nicotinic receptors, $E_{rev} \approx 0$ mV): cation influx depolarizes the fiber (EPP), triggering a muscle action potential.
2. At a cardiac pacemaker cell (M2 receptors → Gβγ → GIRK K⁺ channels): K⁺ efflux hyperpolarizes the cell, slowing the heart rate.

**Output**

The same transmitter produces excitation in one tissue and inhibition in another, determined by the receptor and its coupled effector rather than the transmitter itself.

---

### Dale's Principle and Co-transmission

**Dale's principle** (as classically interpreted): a neuron releases the same transmitter(s) at all of its synapses. Modern evidence shows **co-transmission**:

- Classical transmitter + neuropeptide (for example, ACh + VIP; glutamate + dynorphin).
- Two fast transmitters in one neuron (for example, GABA + glycine in spinal interneurons; glutamate + GABA in some hippocampal mossy fiber and basal ganglia terminals).
- Dopamine neurons that co-release glutamate or GABA in some projections [Inference: functional significance is still being resolved].
- Different vesicles within the same terminal can have distinct release properties.

---

### Quantitative Aspects

#### Quantal Release

Each vesicle releases a roughly fixed amount (a **quantum**). The mean evoked response is:

$$\bar{I} = N\,p\,q$$

where $N$ is the number of release sites, $p$ the release probability, and $q$ the quantal size.

**Example**

At the neuromuscular junction, one ACh vesicle contains about 5,000–10,000 ACh molecules. If an evoked end-plate potential involves 100 quanta, the number of ACh molecules released is approximately:

$$100 \times 7{,}500 = 7.5\times10^{5}\ \text{molecules}$$

**Output**

Roughly $10^{6}$ ACh molecules are released per action potential at a motor end plate, which explains the large safety factor for muscle activation. These numbers are approximate.

#### Receptor Occupancy and Binding

For a ligand $L$ binding a receptor with dissociation constant $K_d$, fractional occupancy at equilibrium is:

$$\theta = \frac{[L]}{[L] + K_d}$$

Synaptic transmitter concentrations in the cleft can reach about 1 mM for glutamate transiently (hundreds of µs), far above the $K_d$ of AMPA receptors (several hundred µM to mM) and NMDA receptors (low µM). Because cleft concentrations fall rapidly, high-affinity receptors can remain bound after the concentration drops, giving them slow kinetics.

For cooperative binding of $n$ ligand molecules (Hill equation):

$$\theta = \frac{[L]^{n}}{K_{0.5}^{\,n} + [L]^{n}}$$

**Example**

A receptor with $K_d = 100\ \mu\text{M}$ is exposed to a transient peak of 1 mM transmitter:

$$\theta = \frac{1000}{1000 + 100} = 0.91$$

**Output**

About 91% of receptors are bound at the peak under equilibrium assumptions, although real synaptic responses are non-equilibrium (the pulse lasts only ~1 ms), so the peak occupancy is typically lower [Inference].

#### Reuptake Kinetics

Transporters follow Michaelis–Menten behavior:

$$v = \frac{V_{max}\,[S]}{K_m + [S]}$$

At the low end, drugs such as SSRIs and cocaine **competitively or allosterically inhibit** transporters, raising the extracellular concentration and prolonging receptor activation.

---

### Major Neurotransmitter Systems at a Glance

| Transmitter | Primary Source | Main Targets/Function | Key Receptors | Common Drugs |
| --- | --- | --- | --- | --- |
| Glutamate | Cortical pyramidal cells, thalamocortical neurons, many others | Excitation, plasticity | AMPA, NMDA, kainate, mGluR | Ketamine, memantine, antiepileptics |
| GABA | Interneurons, striatal and cerebellar projection neurons | Inhibition | GABA-A, GABA-B | Benzodiazepines, barbiturates, baclofen |
| Glycine | Spinal and brainstem interneurons | Inhibition, reflexes | GlyR, NMDA co-agonist site | Strychnine (antagonist) |
| ACh | Motor neurons, basal forebrain, brainstem | Muscle contraction, attention, autonomic control | nAChR, mAChR | Donepezil, atropine, curare, nicotine |
| Dopamine | Substantia nigra, VTA | Motor control, reward | D1–D5 | L-DOPA, antipsychotics, stimulants |
| Norepinephrine | Locus coeruleus | Arousal, attention | α, β adrenoceptors | Beta-blockers, SNRIs, clonidine |
| Serotonin | Raphe nuclei | Mood, sleep, appetite | 5-HT₁–₇ | SSRIs, triptans, ondansetron |
| Histamine | Tuberomammillary nucleus | Wakefulness | H1–H4 | Antihistamines |
| Opioid peptides | Many regions | Analgesia, reward | μ, δ, κ | Morphine, naloxone |
| ATP/adenosine | Many; glia | Modulation, sleep | P2X/P2Y, A1/A2A | Caffeine |

---

### Diagram: Neurotransmitter Systems and Receptors

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 460" width="860" height="460" font-family="sans-serif" font-size="12">

<title>Neurotransmitter Release, Receptors, and Termination (svg_diagram)</title>

<rect width="860" height="460" fill="white" />

<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold">Neurotransmitter Release, Receptors, and Termination (svg_diagram)</text>



<rect x="80" y="45" width="560" height="150" rx="10" fill="`#ebf8ff`" stroke="`#2b6cb0`" stroke-width="2" />

<text x="100" y="68" font-weight="bold">Presynaptic terminal</text>

<text x="100" y="92" font-size="11">1. Synthesis (enzymes)</text>

<text x="100" y="110" font-size="11">2. Vesicular loading (VGLUT, VGAT, VAChT, VMAT)</text>

<g fill="`#bee3f8`" stroke="`#2b6cb0`" stroke-width="1.5">

<circle cx="170" cy="150" r="14" />

<circle cx="215" cy="160" r="14" />

<circle cx="260" cy="148" r="14" />

</g>

<g fill="`#9ae6b4`" stroke="`#276749`" stroke-width="1.5">

<circle cx="380" cy="175" r="14" />

<circle cx="440" cy="175" r="14" />

</g>

<text x="410" y="150" text-anchor="middle" font-size="11">3. Ca2+-triggered release</text>



<rect x="560" y="188" width="40" height="14" fill="`#fbd38d`" stroke="`#c05621`" stroke-width="2" />

<text x="580" y="170" text-anchor="middle" font-size="11">Reuptake</text>

<text x="580" y="182" text-anchor="middle" font-size="11">transporter</text>



<rect x="80" y="195" width="560" height="40" fill="`#f7fafc`" />

<g fill="`#805ad5`">

<circle cx="390" cy="210" r="3" />

<circle cx="410" cy="222" r="3" />

<circle cx="430" cy="212" r="3" />

<circle cx="450" cy="224" r="3" />

</g>

<text x="110" y="220" font-size="11" fill="`#4a5568`">Synaptic cleft</text>



<rect x="80" y="235" width="560" height="170" rx="10" fill="`#fff5f5`" stroke="`#c53030`" stroke-width="2" />

<text x="100" y="392" font-weight="bold">Postsynaptic cell</text>



<rect x="330" y="235" width="40" height="30" fill="`#feb2b2`" stroke="`#9b2c2c`" stroke-width="2" />

<text x="350" y="285" text-anchor="middle" font-size="11">Ionotropic</text>

<line x1="350" y1="290" x2="350" y2="330" stroke="`#9b2c2c`" stroke-width="3" />

<polygon points="350,338 342,322 358,322" fill="`#9b2c2c`" />

<text x="350" y="355" text-anchor="middle" font-size="11">Fast ion flux</text>



<rect x="460" y="235" width="40" height="30" fill="`#d6bcfa`" stroke="`#553c9a`" stroke-width="2" />

<text x="480" y="285" text-anchor="middle" font-size="11">Metabotropic</text>

<text x="480" y="300" text-anchor="middle" font-size="11">(GPCR)</text>

<path d="M480 308 L480 335" stroke="`#553c9a`" stroke-width="3" fill="none" />

<polygon points="480,343 472,327 488,327" fill="`#553c9a`" />

<text x="480" y="360" text-anchor="middle" font-size="11">G protein and second messengers</text>



<ellipse cx="710" cy="215" rx="40" ry="55" fill="`#e9d8fd`" stroke="`#6b46c1`" stroke-width="2" />

<text x="710" y="212" text-anchor="middle" font-size="11">Astrocyte</text>

<text x="710" y="228" text-anchor="middle" font-size="11">uptake (EAAT, GAT)</text>



<text x="130" y="262" font-size="11" fill="`#744210`">Enzymatic degradation</text>

<text x="130" y="276" font-size="11" fill="`#744210`">(AChE, MAO, COMT)</text>

</svg>

---

### Pharmacology Across the Transmitter Life Cycle

| Step | Mechanism of Drug Action | Examples |
| --- | --- | --- |
| Synthesis | Precursor supply or enzyme inhibition/activation | L-DOPA (precursor), α-methyl-p-tyrosine (inhibits tyrosine hydroxylase), carbidopa (inhibits peripheral AADC) |
| Vesicular storage | VMAT block | Reserpine (depletes monoamines), tetrabenazine (VMAT2 inhibitor) |
| Release | Enhance or block release | Amphetamine (promotes release), botulinum toxin (blocks release), ω-conotoxin (blocks Cav2.2), α-latrotoxin (massive release) |
| Receptor | Agonist, antagonist, allosteric modulator | Nicotine, curare, atropine, benzodiazepines, ketamine, naloxone, haloperidol, propranolol |
| Reuptake | Transporter inhibition | SSRIs, SNRIs, cocaine, methylphenidate, tricyclic antidepressants |
| Degradation | Enzyme inhibition | MAO inhibitors, COMT inhibitors (entacapone), AChE inhibitors (donepezil, neostigmine) |

Effects vary by dose, receptor subtype, brain region, and individual.

---

### Neurotransmitters and Disease

| Condition | Neurotransmitter Link |
| --- | --- |
| Parkinson's disease | Dopaminergic neuron loss in substantia nigra pars compacta |
| Huntington's disease | Loss of striatal GABAergic medium spiny neurons |
| Alzheimer's disease | Cholinergic deficit, glutamatergic dysfunction; AChE inhibitors and memantine |
| Depression | Monoamine hypothesis (serotonin, norepinephrine, dopamine) and glutamatergic mechanisms; contributions remain debated [Inference] |
| Schizophrenia | Dopaminergic hyperactivity (mesolimbic) and NMDA receptor hypofunction hypotheses |
| Epilepsy | Imbalance of excitation and inhibition (glutamate vs. GABA) |
| Anxiety disorders | GABAergic and serotonergic modulation |
| Narcolepsy type 1 | Loss of orexin/hypocretin neurons |
| Myasthenia gravis | Antibodies against nicotinic receptors |
| Tetanus and strychnine poisoning | Loss of inhibitory transmission (glycine, GABA) |
| Addiction | Dopamine surges in the mesolimbic pathway and glutamatergic adaptations |
| Stroke | Glutamate excitotoxicity |
| Migraine | Serotonin and CGRP signaling |

Presentations, prevalence, and mechanisms vary between individuals and studies.

---

### Experimental Methods

| Method | Purpose |
| --- | --- |
| Immunohistochemistry (ChAT, TH, GAD, VGLUT) | Identify transmitter phenotype of neurons |
| In situ hybridization and single-cell RNA sequencing | Classify neurons by transmitter-related genes |
| Microdialysis with HPLC | Measure extracellular transmitter concentrations over minutes |
| Fast-scan cyclic voltammetry | Subsecond dopamine, serotonin detection |
| Genetically encoded sensors (iGluSnFR, GRAB-DA, GRAB-ACh, dLight) | Real-time transmitter dynamics with cellular resolution |
| Patch clamp | Postsynaptic currents (EPSCs, IPSCs) and pharmacological isolation |
| Optogenetics and chemogenetics (DREADDs) | Selective control of transmitter-defined neurons |
| Autoradiography and PET (for example, [¹¹C]raclopride for D2 receptors) | Receptor and transporter distribution in vivo |
| Knockout and conditional genetics | Role of synthetic enzymes, transporters, and receptors |
| Mass spectrometry / metabolomics | Detect and quantify transmitters and metabolites |

---

### Worked Problem

**Example**

A synapse releases GABA onto a mature neuron with resting potential $V_{rest} = -65$ mV and $E_{Cl} = -75$ mV. Determine the direction of Cl⁻ current at rest and the effect on membrane potential. Then calculate the new response if intracellular Cl⁻ rises such that $E_{Cl} = -55$ mV.

**Case 1 ($E_{Cl} = -75$ mV)**

Driving force: $V_{rest} - E_{Cl} = -65 - (-75) = +10$ mV. For an anion, positive driving force means net Cl⁻ **influx** (negative charge enters), which carries an outward (hyperpolarizing) current. The cell hyperpolarizes toward −75 mV: an **IPSP**.

**Case 2 ($E_{Cl} = -55$ mV)**

Driving force: $-65 - (-55) = -10$ mV. Net Cl⁻ **efflux** (negative charge leaves), carrying an inward current that **depolarizes** the cell toward −55 mV. If the firing threshold is about −50 mV, the depolarization is still sub-threshold, so GABA depolarizes without firing the cell but can still inhibit through **shunting** of excitatory inputs [Inference: the net effect depends on the timing and location of excitatory input].

**Output**

The same transmitter (GABA) and the same receptor produce either hyperpolarization or depolarization depending only on $E_{Cl}$. This explains why GABA is depolarizing in immature neurons (high NKCC1 activity) and in some pathological conditions with KCC2 downregulation (for example, after injury or in some epilepsy models).

---

### Common Misconceptions

- **"Neurotransmitters are inherently excitatory or inhibitory."** The sign is determined by the receptor and ion gradients, not by the molecule.
- **"Dopamine is the pleasure chemical."** Dopamine is more accurately linked to motivation, prediction error, learning, and movement; its role in subjective pleasure is debated.
- **"Serotonin deficiency causes depression."** Evidence for a simple chemical imbalance is weak; antidepressant effects involve downstream adaptations and are not fully explained [Inference: mechanisms remain under investigation].
- **"Each neuron uses only one neurotransmitter."** Co-transmission of classical transmitters and neuropeptides is common.
- **"Neurotransmitters are removed only by reuptake."** Enzymatic degradation (ACh), diffusion, and glial uptake are also major routes.
- **"Most serotonin is in the brain."** Roughly 90% of the body's serotonin is in the gut.
- **"Neuropeptides act as fast as classical transmitters."** They act through GPCRs over longer timescales and distances.
- **"Glutamate is bad (toxic)."** Glutamate is essential for normal excitatory transmission; toxicity results from excessive or prolonged receptor activation.

---

**Conclusion**

Neurotransmitters are diverse chemical messengers synthesized, packaged, released, and cleared in tightly regulated cycles. Amino acids such as glutamate and GABA provide the principal fast excitation and inhibition; acetylcholine and the monoamines modulate arousal, movement, mood, and autonomic function; purines, neuropeptides, gases, and lipid messengers add slower, diffusible, and retrograde signaling layers. The response to any transmitter depends on the receptors and ion gradients of the target cell, and fast ionotropic and slow metabotropic pathways combine to shape computation and plasticity. Many neurological and psychiatric disorders, and most psychoactive drugs, arise from or act on specific steps in the neurotransmitter life cycle.

**Related Topics**

- Neurotransmitter receptors: structure and pharmacology
- Excitatory and inhibitory postsynaptic potentials
- Synaptic vesicle cycle and SNARE-mediated exocytosis
- G-protein signaling and second messengers
- Monoaminergic systems and neuromodulation
- Neuropeptide signaling and co-transmission
- Synaptic plasticity (LTP, LTD) and retrograde messengers
- Astrocyte–neuron interactions and transmitter clearance
- Neuropharmacology of psychoactive drugs
- Neurotransmitter disorders and clinical therapeutics
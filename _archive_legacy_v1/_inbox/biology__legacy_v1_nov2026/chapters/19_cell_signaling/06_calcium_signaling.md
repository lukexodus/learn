## Calcium Signaling


### Overview and Core Concepts

**Calcium (Ca²⁺) signaling** is a universal intracellular signaling system in which transient or oscillatory changes in cytosolic free Ca²⁺ concentration ($[Ca^{2+}]_i$) regulate processes ranging from fertilization and muscle contraction to gene transcription, secretion, synaptic plasticity, and cell death. Ca²⁺ acts as a **second messenger**: an extracellular stimulus changes $[Ca^{2+}]_i$, and Ca²⁺-binding proteins decode that change into a specific cellular response.

Key terms:

- **Cytosolic free Ca²⁺:** the unbound Ca²⁺ concentration in the cytoplasm, maintained at roughly 50-100 nM at rest.
- **Ca²⁺ store:** an organelle lumen holding high Ca²⁺, principally the endoplasmic reticulum (ER) and sarcoplasmic reticulum (SR), where luminal concentration is roughly 100-800 µM (estimates vary by cell type and method).
- **Ca²⁺ toolkit:** the full set of channels, pumps, exchangers, buffers, and sensors that shape Ca²⁺ signals.
- **Ca²⁺ sensor/effector:** a protein that binds Ca²⁺ and changes activity, such as calmodulin, troponin C, synaptotagmin, or calcineurin.
- **Ca²⁺ signature:** the amplitude, duration, frequency, and spatial pattern of a Ca²⁺ signal, which encode information.
- **Ca²⁺ microdomain (nanodomain):** a small region near an open channel where local $[Ca^{2+}]$ greatly exceeds the bulk cytosolic level.

**Key Points**

- The steep gradient of roughly 10,000-fold between extracellular (about 1-2 mM) and cytosolic (about 100 nM) Ca²⁺ lets brief channel openings produce large, fast signals.
- Ca²⁺ cannot be chemically degraded like cAMP, so it must be removed by pumps, exchangers, buffers, and sequestration.
- Signal specificity arises from spatial organization, temporal patterns (spikes, oscillations, waves), and the cell's complement of sensors.
- Sustained high Ca²⁺ is toxic, so cells tightly limit signal magnitude and duration.

### The Ca²⁺ Gradient and Why Ca²⁺ Is Special

| Compartment | Approximate free $[Ca^{2+}]$ |
| --- | --- |
| Extracellular fluid | ~1-2 mM |
| Cytosol (resting) | ~50-100 nM |
| Cytosol (stimulated) | ~0.5-1 µM (higher in microdomains) |
| ER/SR lumen | ~100-800 µM |
| Mitochondrial matrix (resting) | Near cytosolic, rising during signals |
| Golgi, lysosomes, acidic stores | Tens to hundreds of µM (varies) |

Ca²⁺ is well suited as a messenger because:

- Its coordination chemistry (typically 6-8 oxygen ligands, flexible geometry) allows high-affinity, selective binding to proteins.
- It precipitates phosphate, so cells must keep cytosolic Ca²⁺ low to avoid calcium phosphate formation with ATP and other phosphates.
- The energetic cost of maintaining the gradient is paid by ATP-driven pumps and Na⁺ gradient-driven exchangers.

The Nernst equilibrium potential for Ca²⁺ is:

$$E_{Ca} = \frac{RT}{zF}\ln\frac{[Ca^{2+}]_o}{[Ca^{2+}]_i}$$

With $z = 2$, $T = 310\ K$, $[Ca^{2+}]_o = 2\ mM$, and $[Ca^{2+}]_i = 100\ nM$, $E_{Ca}$ is roughly +125 mV. This strongly inward driving force means Ca²⁺ flows into the cell whenever channels open at typical membrane potentials.

### The Ca²⁺ Signaling Toolkit

#### "ON" Mechanisms: Ca²⁺ Entry and Release

| Component | Location | Activation | Role |
| --- | --- | --- | --- |
| **Voltage-gated Ca²⁺ channels (CaV)** | Plasma membrane | Depolarization | Excitable cells: L-type (CaV1) in muscle and endocrine cells, P/Q-, N-, R-type (CaV2) at nerve terminals, T-type (CaV3) in pacemaking |
| **Ligand-gated channels** | Plasma membrane | Neurotransmitters | NMDA receptors (glutamate plus depolarization), nicotinic acetylcholine receptors (partly Ca²⁺ permeable), P2X purinergic receptors |
| **TRP channels** | Plasma membrane and organelles | Temperature, chemicals, lipids, stretch | Sensory transduction (for example TRPV1), non-selective cation entry |
| **Store-operated channels (Orai/CRAC)** | Plasma membrane | ER Ca²⁺ depletion sensed by STIM | Sustained entry, T cell activation, mast cell signaling |
| **IP₃ receptors (IP₃R1-3)** | ER membrane | IP₃ plus Ca²⁺ | Receptor-triggered release |
| **Ryanodine receptors (RyR1-3)** | ER/SR membrane | Ca²⁺ (CICR), direct coupling to CaV1.1 (RyR1), cADPR modulation | Excitation-contraction coupling, neuronal and cardiac signals |
| **Two-pore channels (TPC)** | Endolysosomal membrane | NAADP (mechanism debated) | Release from acidic stores |
| **Piezo and other mechanosensitive channels** | Plasma membrane | Membrane tension | Mechanotransduction |

#### "OFF" Mechanisms: Removal and Buffering

| Component | Mechanism | Properties |
| --- | --- | --- |
| **PMCA (plasma membrane Ca²⁺-ATPase)** | Primary active transport out of the cell | High affinity, low capacity; stimulated by calmodulin; fine-tunes basal levels |
| **SERCA (sarco/endoplasmic reticulum Ca²⁺-ATPase)** | Pumps Ca²⁺ into the ER/SR | High affinity; inhibited by thapsigargin, cyclopiazonic acid; regulated by phospholamban in heart |
| **NCX (Na⁺/Ca²⁺ exchanger)** | Exports Ca²⁺ using the Na⁺ gradient | Low affinity, high capacity; ~3 Na⁺ in per Ca²⁺ out, so it is electrogenic; can reverse in some conditions |
| **SPCA** | Pumps Ca²⁺ (and Mn²⁺) into the Golgi | Secretory pathway Ca²⁺ |
| **Mitochondrial uniporter (MCU)** | Takes up Ca²⁺ into the matrix | Low affinity; driven by the negative membrane potential; matrix Ca²⁺ stimulates TCA cycle dehydrogenases |
| **Mitochondrial NCLX** | Exports matrix Ca²⁺ | Na⁺/Ca²⁺ (and Li⁺) exchanger |
| **Cytosolic buffers** | Parvalbumin, calbindin-D28k, calretinin, and others | Shape the amplitude and spread of signals; fast versus slow kinetics |
| **ER luminal buffers** | Calreticulin, calsequestrin (SR), BiP | High capacity, low affinity |

Cells vary widely in their toolkit composition, and the same stimulus can yield different signals in different cell types.

### Receptor-Coupled Ca²⁺ Release: The IP₃ Pathway

```mermaid
flowchart TD
    L["Ligand: ACh, histamine, norepinephrine, growth factor"] --> R["Gq-coupled GPCR or RTK"]
    R --> PLC["Phospholipase C beta or gamma"]
    PLC -->|"hydrolyzes"| PIP2["PIP2 in plasma membrane"]
    PIP2 --> IP3["IP3 (soluble)"]
    PIP2 --> DAG["DAG (membrane)"]
    IP3 --> IP3R["IP3 receptor on ER"]
    IP3R --> REL["Ca2+ release from ER into cytosol"]
    DAG --> PKC["Protein kinase C (with Ca2+)"]
    REL --> SENS["Ca2+ sensors: calmodulin, PKC, calcineurin"]
    REL --> STIM["ER store depletion: STIM activation"]
    STIM --> ORAI["Orai channels open: store-operated Ca2+ entry"]
```

**Mechanism:**

1. A Gq-coupled GPCR activates Gαq, which stimulates **phospholipase C-β (PLC-β)**. Receptor tyrosine kinases and some immune receptors activate **PLC-γ**.
2. PLC hydrolyzes **phosphatidylinositol 4,5-bisphosphate (PIP₂)** into **inositol 1,4,5-trisphosphate (IP₃)** and **diacylglycerol (DAG)**:

$$\text{PIP}_2 \xrightarrow{\text{PLC}} \text{IP}_3 + \text{DAG}$$

3. IP₃ diffuses to the ER and binds **IP₃ receptors**, tetrameric Ca²⁺-release channels, causing Ca²⁺ efflux from the ER.
4. DAG and Ca²⁺ together activate conventional **PKC** isoforms.
5. IP₃ is inactivated by **IP₃ 5-phosphatase** (producing IP₂) or by **IP₃ 3-kinase** (producing IP₄).

#### Biphasic Regulation of IP₃ Receptors

IP₃Rs require both IP₃ and Ca²⁺ to open. Low cytosolic Ca²⁺ promotes opening, and high Ca²⁺ inhibits it. This **bell-shaped dependence on cytosolic Ca²⁺** underlies positive feedback (Ca²⁺-induced Ca²⁺ release, CICR) at low Ca²⁺ and negative feedback at high Ca²⁺, which produces oscillations and waves.

#### Store-Operated Ca²⁺ Entry (SOCE)

1. Ca²⁺ release or leak depletes the ER lumen.
2. **STIM1/STIM2**, ER membrane proteins with luminal EF-hand Ca²⁺ sensors, lose bound Ca²⁺, oligomerize, and move to ER-plasma membrane junctions.
3. STIM binds and gates **Orai1/2/3** channels in the plasma membrane, producing the highly Ca²⁺-selective **CRAC current** (I_CRAC).
4. Ca²⁺ entering through Orai is taken up by SERCA to refill the ER.

SOCE is essential in lymphocytes, as loss-of-function mutations in STIM1 or ORAI1 cause severe combined immunodeficiency (SCID)-like disease.

### Ca²⁺ Entry in Excitable Cells

#### Excitation-Contraction Coupling

- **Cardiac muscle:** depolarization opens L-type channels (CaV1.2) in T-tubules. A small Ca²⁺ influx triggers **Ca²⁺-induced Ca²⁺ release** from the SR through RyR2. Cytosolic Ca²⁺ binds **troponin C**, enabling cross-bridge cycling. Relaxation depends on SERCA2a (modulated by phospholamban) and NCX.
- **Skeletal muscle:** CaV1.1 acts mainly as a voltage sensor, mechanically coupled to RyR1 so that release does not require Ca²⁺ influx.
- **Smooth muscle:** Ca²⁺ binds calmodulin, activating **myosin light chain kinase (MLCK)**, which phosphorylates myosin light chain and triggers contraction.

#### Neurotransmitter Release

- An action potential opens presynaptic CaV2 channels (P/Q-type and N-type).
- Ca²⁺ in a nanodomain next to the channel binds **synaptotagmin**, triggering SNARE-mediated vesicle fusion within a fraction of a millisecond.
- Release probability is steeply dependent on local Ca²⁺, with an apparent cooperativity of roughly 3-5.

### Ca²⁺ Decoding: Sensor and Effector Proteins

#### EF-Hand Proteins

The **EF-hand** is a helix-loop-helix Ca²⁺-binding motif. A canonical EF-hand loop of 12 residues coordinates Ca²⁺ with oxygen ligands.

| Protein | Function | Notes |
| --- | --- | --- |
| **Calmodulin (CaM)** | Ubiquitous sensor; four EF-hands; binds Ca²⁺ cooperatively | Ca²⁺/CaM activates CaMKs, calcineurin, MLCK, NOS, PDE1, AC1/AC8, PMCA |
| **Troponin C** | Skeletal and cardiac muscle contraction trigger | Ca²⁺ binding shifts tropomyosin |
| **Calbindin, parvalbumin, calretinin** | Buffers | Shape signal kinetics |
| **S100 proteins** | Diverse regulators | Cell- and tissue-specific |
| **Calcineurin B, NCS proteins** | Regulatory subunits and sensors | Neuronal calcium sensors |

#### Other Ca²⁺-Binding Domains

- **C2 domain** (synaptotagmin, PKC, cPLA₂): Ca²⁺-dependent membrane and phospholipid binding.
- **Annexins:** Ca²⁺-dependent phospholipid binding, membrane repair.
- **Gla domains:** γ-carboxyglutamate-containing, required in coagulation factors (not a signaling mechanism, but a Ca²⁺-binding module).
- **Cadherin repeats:** extracellular Ca²⁺ binding for cell adhesion.

#### Calmodulin-Dependent Effectors

| Effector | Type | Function |
| --- | --- | --- |
| **CaMKII** | Serine/threonine kinase, dodecameric | Autophosphorylation at Thr286 gives Ca²⁺-independent (autonomous) activity; central in long-term potentiation (LTP) |
| **CaMKI, CaMKIV** | Kinases | Gene expression regulation through CREB phosphorylation |
| **Calcineurin (PP2B)** | Ca²⁺/CaM-dependent phosphatase | Dephosphorylates NFAT, enabling its nuclear entry; target of cyclosporin A and tacrolimus |
| **MLCK** | Kinase | Smooth muscle contraction |
| **Nitric oxide synthase (eNOS, nNOS)** | Enzyme | Produces NO from L-arginine |
| **PDE1** | Phosphodiesterase | Links Ca²⁺ to cAMP and cGMP degradation |
| **AC1, AC8** | Adenylyl cyclases | Ca²⁺-stimulated cAMP production |

#### Decoding Frequency: CaMKII

CaMKII is a frequency decoder. Its subunits phosphorylate neighbors in a holoenzyme when bound to Ca²⁺/CaM. At higher stimulus frequencies, successive Ca²⁺ pulses add up, leading to autonomous activity. This is a leading model for how synapses distinguish high-frequency stimuli that induce LTP from low-frequency stimuli that induce long-term depression (LTD). The exact molecular details of memory maintenance are still being studied.

### Spatial and Temporal Organization of Ca²⁺ Signals

| Pattern | Description | Examples |
| --- | --- | --- |
| **Elementary events** | Localized release from a single channel (**blip**) or a cluster (**puff** for IP₃R, **spark** for RyR) | Sparks in cardiac myocytes; puffs in Xenopus oocytes and HeLa cells |
| **Global transients** | Summation of many elementary events | Cardiac twitch |
| **Oscillations** | Repetitive spikes at regular or irregular intervals | Hepatocytes, pancreatic acinar cells, fertilized eggs |
| **Waves** | Regenerative propagation of release from cell to cell or across a cell | Fertilization waves; intercellular waves in astrocytes |
| **Microdomains** | Local high Ca²⁺ near channel mouths | Presynaptic active zones; ER-mitochondria contacts |

#### Frequency Encoding

Cells can decode oscillation **frequency** rather than amplitude alone:

- Higher agonist concentrations often increase spike frequency while spike amplitude stays similar.
- Downstream effectors such as CaMKII and NFAT integrate frequency over time.
- NFAT nuclear translocation can depend on the pattern of Ca²⁺ elevations, with different NFAT isoforms responding to different frequencies.

#### Mechanism of Oscillations

Oscillations arise from positive feedback (CICR through IP₃R or RyR) combined with delayed negative feedback (Ca²⁺ inhibition of IP₃R at high levels, store depletion, and refilling dynamics). Simple models consist of coupled differential equations of the form:

$$\frac{dc}{dt} = J_{release}(c, p, s) - J_{SERCA}(c) + J_{leak} - J_{PMCA}(c) + J_{in}$$

where $c$ is cytosolic Ca²⁺, $p$ is IP₃, $s$ is ER Ca²⁺, and the fluxes represent channel release, pump uptake, leak, plasma membrane extrusion, and entry.

### Quantitative Principles

#### Buffering

Most cytosolic Ca²⁺ is bound to buffers. The **buffering capacity** $\kappa_B$ is the ratio of bound to free Ca²⁺ change:

$$\kappa_B = \frac{d[\text{Ca-Buffer}]}{d[Ca^{2+}]} = \frac{[B]_T K_d}{(K_d + [Ca^{2+}])^2}$$

where $[B]_T$ is total buffer concentration and $K_d$ is the buffer's dissociation constant. Typical $\kappa_B$ values in cells are in the range of tens to hundreds (often cited as roughly 20-2000 depending on cell type). A high $\kappa_B$ means that most Ca²⁺ entering a cell is quickly bound, limiting the free Ca²⁺ rise.

#### Diffusion and Microdomains

Free Ca²⁺ has a diffusion coefficient of roughly 220 µm²/s in water, but effective diffusion in cytoplasm is much lower (often cited as about 13-65 µm²/s) because of buffering. The characteristic length over which a point source produces an elevated signal in the presence of a buffer is:

$$\lambda = \sqrt{\frac{D_{Ca}}{k_{on}[B]}}$$

where $k_{on}$ is the buffer's binding rate and $[B]$ is the free buffer concentration. Fast, high-capacity buffers (such as BAPTA) shrink the spatial extent to tens of nanometers, whereas slower buffers (such as EGTA) allow Ca²⁺ to spread farther. This is the basis for the **BAPTA versus EGTA test**, used experimentally to estimate the distance between a Ca²⁺ source and its sensor.

#### Cooperative Binding by Sensors

Binding to a protein with $n$ cooperative sites is approximated by the Hill equation:

$$\theta = \frac{[Ca^{2+}]^n}{K_{0.5}^n + [Ca^{2+}]^n}$$

Calmodulin has $K_{0.5}$ values in the sub-micromolar to micromolar range (affected by target binding), while synaptotagmin's low affinity ($K_{0.5}$ in the tens of micromolar range) requires nanodomain Ca²⁺ for activation. Values depend on conditions such as phospholipid and ionic composition.

#### Energetics

SERCA transports 2 Ca²⁺ per ATP hydrolyzed, and PMCA transports 1 Ca²⁺ per ATP. NCX is driven by the electrochemical Na⁺ gradient, which is itself maintained by the Na⁺/K⁺-ATPase.

### Ca²⁺ in Organelles

- **ER/SR:** the main intracellular store. Luminal Ca²⁺ is required for chaperone activity and protein folding. Depletion triggers the unfolded protein response.
- **Mitochondria:** the MCU complex (MCU, MICU1/2, EMRE) takes up Ca²⁺ at ER-mitochondria contacts. Matrix Ca²⁺ stimulates pyruvate, isocitrate, and α-ketoglutarate dehydrogenases, coupling workload to ATP supply. Excess matrix Ca²⁺ can trigger the **mitochondrial permeability transition pore** and cell death.
- **Golgi:** SPCA pumps load Ca²⁺ and Mn²⁺.
- **Lysosomes and acidic stores:** release through TPCs and TRPML channels, with a role in autophagy and membrane repair.
- **Nucleus:** nuclear Ca²⁺ can be regulated locally and controls transcription programs.

### Ca²⁺-Dependent Gene Expression

| Pathway | Sensor | Transcription factor | Outcome |
| --- | --- | --- | --- |
| **Calcineurin-NFAT** | Calcineurin (Ca²⁺/CaM-dependent) | NFAT dephosphorylated and imported into the nucleus | T cell activation (IL-2), cardiac hypertrophy, neuronal development |
| **CaMK-CREB** | CaMKIV, CaMKII | CREB phosphorylated at Ser133 | Neuronal plasticity, survival genes |
| **DREAM** | Direct Ca²⁺ binding | DREAM (a Ca²⁺-binding transcriptional repressor) | Derepression of target genes (for example prodynorphin) when Ca²⁺ binds |
| **CRTC/TORC** | Calcineurin and cAMP | CRTC dephosphorylated and nuclear | Cooperates with CREB |
| **MEF2/HDAC** | CaMK | Class II HDAC export, MEF2 activation | Muscle and neuronal gene programs |

### Interplay with Other Signaling Systems

- **cAMP:** Ca²⁺/CaM activates AC1 and AC8, inhibits AC5 and AC6, and stimulates PDE1. Reciprocally, PKA phosphorylates IP₃R, RyR, and L-type channels.
- **DAG/PKC:** DAG produced with IP₃ activates PKC isoforms that require Ca²⁺ (conventional PKCs) or not (novel PKCs).
- **cGMP and NO:** Ca²⁺/CaM activates eNOS, producing NO, which stimulates soluble guanylyl cyclase.
- **MAPK/ERK:** Ca²⁺ can activate Ras and ERK through Ca²⁺-sensitive GEFs (such as RasGRF and RasGRP) and CaMK-dependent routes.
- **mTOR and AMPK:** CaMKKβ phosphorylates AMPK in response to Ca²⁺ elevation, linking Ca²⁺ to energy balance.
- **Reactive oxygen species and redox:** Ca²⁺ and ROS signaling are mutually regulating, especially around mitochondria and the ER.

### Ca²⁺ in Physiology

| System | Ca²⁺-dependent process | Key components |
| --- | --- | --- |
| **Fertilization** | Sperm triggers a Ca²⁺ wave (and oscillations in mammals) in the egg that drives egg activation | PLCζ, IP₃R1, CaMKII |
| **Muscle** | Contraction | CaV1.1/1.2, RyR, SERCA, troponin C |
| **Nervous system** | Synaptic release, plasticity, excitability | CaV2, NMDA receptors, synaptotagmin, CaMKII |
| **Immune system** | Lymphocyte and mast cell activation | STIM/Orai, calcineurin, NFAT |
| **Secretion** | Exocytosis in endocrine and exocrine cells | CaV channels, synaptotagmin family |
| **Epithelia** | Fluid secretion, ion transport | IP₃R, TMEM16A (Ca²⁺-activated Cl⁻ channel) |
| **Platelets** | Aggregation and degranulation | IP₃R, STIM1/Orai1, thrombin signaling |
| **Plants** | Responses to light, pathogens, drought, symbiosis | CDPKs, CBLs and CIPKs, CNGCs, calmodulin-like proteins |
| **Cell death** | Apoptosis, necrosis, excitotoxicity | Mitochondrial Ca²⁺ overload, calpains |
| **Bone and mineral homeostasis** | Systemic Ca²⁺ regulation | Calcium-sensing receptor (CaSR), PTH, calcitonin, vitamin D |

#### Systemic Calcium Homeostasis

Plasma total Ca²⁺ is about 2.2-2.6 mM (around half is ionized). The **calcium-sensing receptor (CaSR)** on parathyroid cells senses extracellular Ca²⁺ and, when Ca²⁺ falls, reduces its signaling, which increases **parathyroid hormone (PTH)** secretion. PTH raises Ca²⁺ by promoting bone resorption, renal Ca²⁺ reabsorption, and activation of vitamin D (1,25-dihydroxyvitamin D, calcitriol), which enhances intestinal absorption. Calcitonin lowers Ca²⁺ in some species, with a modest role in humans.

### Diagram: The Ca²⁺ Signaling Network

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" role="img">
<title>Calcium Signaling (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Calcium Signaling Network (svg_diagram)</text>
<text x="40" y="60" font-family="sans-serif" font-size="12" fill="#333333">Extracellular: ~1-2 mM Ca2+</text>
<rect x="30" y="150" width="840" height="30" fill="#e8e8e8" stroke="#666666" stroke-width="2" />
<text x="780" y="170" font-family="sans-serif" font-size="12" fill="#111111">Plasma membrane</text>
<rect x="70" y="120" width="90" height="70" rx="8" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="115" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gq GPCR</text>
<text x="115" y="166" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(ligand)</text>
<rect x="200" y="120" width="90" height="70" rx="8" fill="#ffd9a0" stroke="#8a5a00" stroke-width="2" />
<text x="245" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CaV channel</text>
<text x="245" y="166" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(depolarization)</text>
<rect x="330" y="120" width="90" height="70" rx="8" fill="#ffe0e0" stroke="#a02020" stroke-width="2" />
<text x="375" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Orai (CRAC)</text>
<text x="375" y="166" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">(STIM-gated)</text>
<rect x="680" y="120" width="70" height="70" rx="8" fill="#d6eaff" stroke="#1f5fa8" stroke-width="2" />
<text x="715" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PMCA</text>
<text x="715" y="166" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">NCX</text>
<line x1="245" y1="100" x2="245" y2="118" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<line x1="375" y1="100" x2="375" y2="118" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<line x1="715" y1="190" x2="715" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<text x="740" y="100" font-family="sans-serif" font-size="10" fill="#333333">extrusion</text>
<text x="260" y="95" font-family="sans-serif" font-size="10" fill="#333333">influx</text>
<rect x="60" y="235" width="110" height="34" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="115" y="257" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PLC: PIP2 to IP3</text>
<line x1="115" y1="192" x2="115" y2="233" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<rect x="250" y="360" width="260" height="110" rx="30" fill="#f1e8ff" stroke="#5b3ea8" stroke-width="2" />
<text x="380" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">ER / SR store (100-800 uM)</text>
<rect x="270" y="410" width="90" height="34" rx="6" fill="#e0d6f5" stroke="#5b3ea8" stroke-width="2" />
<text x="315" y="432" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">IP3R / RyR</text>
<rect x="400" y="410" width="90" height="34" rx="6" fill="#e0d6f5" stroke="#5b3ea8" stroke-width="2" />
<text x="445" y="432" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">SERCA</text>
<line x1="115" y1="271" x2="290" y2="408" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<text x="150" y="350" font-family="sans-serif" font-size="10" fill="#333333">IP3</text>
<ellipse cx="450" cy="285" rx="130" ry="42" fill="#ffe0e0" stroke="#a02020" stroke-width="2" />
<text x="450" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Cytosolic Ca2+</text>
<text x="450" y="297" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">rest ~100 nM to ~1 uM stimulated</text>
<line x1="315" y1="408" x2="400" y2="325" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<line x1="445" y1="408" x2="445" y2="329" stroke="#a02020" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#k1)" />
<text x="460" y="372" font-family="sans-serif" font-size="10" fill="#333333">uptake</text>
<rect x="640" y="250" width="110" height="70" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="695" y="275" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Calmodulin</text>
<text x="695" y="291" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">+ buffers</text>
<line x1="582" y1="285" x2="638" y2="285" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<rect x="780" y="220" width="100" height="34" rx="8" fill="#e0f0f0" stroke="#2a7a7a" stroke-width="2" />
<text x="830" y="242" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CaMKII, CaMKIV</text>
<rect x="780" y="265" width="100" height="34" rx="8" fill="#e0f0f0" stroke="#2a7a7a" stroke-width="2" />
<text x="830" y="287" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Calcineurin-NFAT</text>
<rect x="780" y="310" width="100" height="34" rx="8" fill="#e0f0f0" stroke="#2a7a7a" stroke-width="2" />
<text x="830" y="332" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">MLCK, NOS, PDE1</text>
<line x1="752" y1="275" x2="778" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<line x1="752" y1="285" x2="778" y2="282" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<line x1="752" y1="295" x2="778" y2="325" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<rect x="580" y="390" width="130" height="50" rx="8" fill="#fff0e0" stroke="#8a5a00" stroke-width="2" />
<text x="645" y="412" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Mitochondria (MCU)</text>
<text x="645" y="428" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">uptake, ATP, cell death</text>
<line x1="540" y1="315" x2="610" y2="388" stroke="#333333" stroke-width="2" marker-end="url(#k1)" />
<text x="450" y="505" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Schematic: entry and release raise Ca2+, sensors decode it, pumps and exchangers restore the resting level</text>
</svg>

### Experimental Methods

| Method | Measures | Principle |
| --- | --- | --- |
| **Chemical fluorescent indicators (Fura-2, Indo-1, Fluo-4, Cal-520)** | Free $[Ca^{2+}]_i$ | Ca²⁺ binding changes fluorescence intensity or excitation/emission ratio; AM-ester forms load into cells |
| **Ratiometric imaging (Fura-2)** | Quantitative $[Ca^{2+}]_i$ | Excitation at 340 and 380 nm gives a ratio that is independent of dye concentration |
| **Genetically encoded indicators (GCaMP, R-GECO, Cameleon, aequorin)** | Ca²⁺ in specified cells or organelles | GFP-based sensors fused to calmodulin and M13, or photoprotein luminescence |
| **Patch-clamp electrophysiology** | Ca²⁺ currents (ICa, ICRAC) | Direct recording of channel activity |
| **Pharmacological tools** | Pathway dissection | Thapsigargin (SERCA inhibitor, depletes stores), ionomycin (Ca²⁺ ionophore), caffeine (RyR activator), 2-APB (IP₃R/Orai modulator, with limited selectivity), xestospongin C (IP₃R inhibitor), nifedipine (L-type blocker), U73122 (PLC inhibitor, with off-target effects) |
| **Ca²⁺ chelators** | Test Ca²⁺ dependence | BAPTA-AM (fast), EGTA-AM (slow), extracellular EGTA to remove entry |
| **Caged compounds** | Controlled release | UV photolysis of caged Ca²⁺ or caged IP₃ gives rapid, spatially defined signals |
| **In vivo imaging (two-photon, miniscope, fiber photometry)** | Neural and tissue Ca²⁺ activity | GCaMP fluorescence as an activity proxy |
| **Genetic approaches** | Component function | Knockout and CRISPR editing of channels, STIM/Orai, MCU, and sensors |

Fluorescent indicators also buffer Ca²⁺, so high dye loading can distort the signal being measured. GCaMP signals report Ca²⁺ with slower kinetics than neuronal spikes, and spike inference from them is approximate.

#### Example: Calibrating Fura-2 Ratios

The Grynkiewicz equation converts a Fura-2 ratio to $[Ca^{2+}]$:

$$[Ca^{2+}]_i = K_d \cdot \frac{R - R_{min}}{R_{max} - R}\cdot\frac{S_{f2}}{S_{b2}}$$

where $R = F_{340}/F_{380}$, $R_{min}$ and $R_{max}$ are the ratios at zero and saturating Ca²⁺, and $S_{f2}/S_{b2}$ is the ratio of 380 nm fluorescence in Ca²⁺-free versus Ca²⁺-saturated conditions.

**Example**

The following Python script applies the Grynkiewicz equation to simulated ratio data and models a simple Ca²⁺ oscillation with a phenomenological equation. All parameter values are illustrative and are not measured calibration constants.

```python
import numpy as np

# Illustrative calibration constants (must be measured per setup)
Kd = 224.0        # nM, commonly cited Fura-2 Kd at 37 C (approximate)
Rmin = 0.3
Rmax = 8.0
Sf2_over_Sb2 = 5.0

def ratio_to_ca(R):
    return Kd * (R - Rmin) / (Rmax - R) * Sf2_over_Sb2

# Simulated ratios: resting, agonist peak, plateau
ratios = {"resting": 0.45, "agonist peak": 1.6, "plateau": 0.85}
for label, R in ratios.items():
    print(f"{label:>13}: R = {R:.2f} -> [Ca2+] = {ratio_to_ca(R):.0f} nM")

# Phenomenological oscillation: baseline + periodic spikes with fast rise, slow decay
t = np.linspace(0, 120, 1201)       # seconds
baseline = 100.0                     # nM
amp = 700.0                          # nM
period = 30.0                        # s
tau_decay = 5.0                      # s

ca = np.full_like(t, baseline)
for t0 in np.arange(10, 120, period):
    mask = t >= t0
    ca[mask] += amp * np.exp(-(t[mask] - t0) / tau_decay)

# Peak detection by simple threshold crossing
thresh = 400.0
above = ca > thresh
rising = np.where(~above[:-1] & above[1:])[0]
print(f"\nDetected spikes: {len(rising)}")
print(f"Mean inter-spike interval: {np.diff(t[rising]).mean():.1f} s")
print(f"Spike frequency: {1/np.diff(t[rising]).mean()*60:.1f} per min")
```

**Output**

Results follow directly from the stated parameters. Exact values depend on the calibration constants chosen:

```text
     resting: R = 0.45 -> [Ca2+] = ~22 nM
agonist peak: R = 1.60 -> [Ca2+] = ~273 nM
     plateau: R = 0.85 -> [Ca2+] = ~71 nM

Detected spikes: 4
Mean inter-spike interval: 30.0 s
Spike frequency: 2.0 per min
```

The calibration values above are arbitrary placeholders, so the converted concentrations should not be compared with physiological values. In practice $R_{min}$, $R_{max}$, and $S_{f2}/S_{b2}$ are measured on the same imaging setup with Ca²⁺-free and Ca²⁺-saturating solutions. The oscillation model shows how spike frequency, rather than amplitude, can be extracted as a signaling readout.

### Clinical and Pharmacological Relevance

- **Cardiovascular disease:**
  - Dihydropyridine L-type blockers (nifedipine, amlodipine) treat hypertension and angina. Non-dihydropyridines (verapamil, diltiazem) also slow cardiac conduction.
  - Mutations in RyR2 cause catecholaminergic polymorphic ventricular tachycardia (CPVT), and mutations in CaV1.2 cause Timothy syndrome.
  - Dysregulated SR Ca²⁺ handling and SERCA2a downregulation contribute to heart failure.
- **Malignant hyperthermia:** mutations in RyR1 (or CaV1.1) lead to uncontrolled SR Ca²⁺ release triggered by volatile anesthetics and succinylcholine. Dantrolene, an RyR1 antagonist, is the treatment.
- **Neurological disease:**
  - Gabapentinoids bind the α2δ subunit of CaV channels.
  - Ziconotide, a conotoxin-derived N-type blocker, is used for severe chronic pain.
  - Ethosuximide blocks T-type channels in absence epilepsy.
  - Excitotoxicity from excess Ca²⁺ entry through NMDA receptors contributes to stroke injury.
  - Ca²⁺ dysregulation is implicated in Alzheimer and Parkinson diseases. [Inference] Whether it is a cause or a consequence in each disease remains under investigation.
- **Immunology:** cyclosporin A and tacrolimus inhibit calcineurin and prevent NFAT activation, serving as immunosuppressants in transplantation. STIM1/ORAI1 loss of function causes immunodeficiency, myopathy, and anhidrotic ectodermal dysplasia features.
- **Endocrine disease:** CaSR mutations cause familial hypocalciuric hypercalcemia (inactivating) or autosomal dominant hypocalcemia (activating). Calcimimetics such as cinacalcet are positive allosteric modulators of CaSR, used for secondary hyperparathyroidism.
- **Channelopathies:** many Ca²⁺ channel and pump mutations cause disease, including Brody disease (SERCA1), Darier disease (SERCA2), and episodic ataxia type 2 and familial hemiplegic migraine type 1 (CaV2.1).
- **Cancer:** altered Ca²⁺ signaling influences proliferation, migration, and apoptosis resistance, with context-dependent roles for specific channels and pumps.
- **Cell death:** Ca²⁺ overload triggers calpain activation, mitochondrial permeability transition, and necrotic or apoptotic death. ER-mitochondria Ca²⁺ transfer can sensitize cells to apoptosis.

### Evolutionary and Comparative Notes

- **Plants:** Ca²⁺ signals mediate responses to light, cold, drought, pathogen attack, and symbiotic partners. Plants use Ca²⁺-dependent protein kinases (CDPKs), calcineurin B-like proteins (CBLs) with CBL-interacting kinases (CIPKs), and calmodulin-like proteins. Many animal-type channels such as CaV and Orai are absent, and plants rely on CNGCs, GLRs, and other channel families.
- **Bacteria:** Ca²⁺ is regulated in bacteria and affects chemotaxis, though the signaling machinery is distinct from that of eukaryotes.
- **Invertebrates and early eukaryotes:** Ca²⁺ signaling toolkits are ancient. [Inference] Many components, such as calmodulin, are strongly conserved, consistent with an early origin.

### Common Misconceptions

- **"Ca²⁺ is degraded like cAMP."** Ca²⁺ is an element and cannot be destroyed. It is removed by pumps and exchangers or sequestered by buffers and organelles.
- **"A bigger Ca²⁺ rise always produces a bigger response."** Frequency, duration, location, and the sensor repertoire can matter more than peak amplitude.
- **"Only extracellular Ca²⁺ matters."** Intracellular stores (ER, SR, and acidic organelles) are a major source in many signals.
- **"IP₃ receptors only respond to IP₃."** They also require Ca²⁺ as a co-agonist and show bell-shaped regulation by Ca²⁺.
- **"Ca²⁺ influx through voltage-gated channels is always needed for muscle contraction."** In skeletal muscle, release occurs by direct mechanical coupling of CaV1.1 to RyR1 without requiring Ca²⁺ entry.
- **"Calmodulin activates all its targets in the same way."** Targets differ in affinity for Ca²⁺-bound versus Ca²⁺-free calmodulin, and some bind apo-calmodulin.
- **"Fluorescent Ca²⁺ indicators passively report Ca²⁺ with no effect."** They are buffers that can alter the dynamics, and their kinetics limit temporal resolution.

**Conclusion**

Calcium signaling uses a steep Ca²⁺ gradient across the plasma membrane and ER to generate rapid, spatially organized signals that regulate nearly every cellular function. Signals arise from entry through voltage-gated, ligand-gated, TRP, and store-operated channels, and from release through IP₃ and ryanodine receptors. They are shaped by buffers, pumps (PMCA, SERCA), exchangers (NCX), and mitochondrial uptake, and are decoded by EF-hand proteins such as calmodulin and by C2-domain proteins such as synaptotagmin. Specificity comes from amplitude, frequency, duration, and subcellular localization, through spikes, oscillations, waves, and nanodomains. Ca²⁺ couples to downstream kinases, phosphatases, and transcription factors, including CaMKII, calcineurin-NFAT, and CREB, and cross-talks with cAMP, DAG, NO, and energy-sensing pathways. Dysregulation underlies cardiac, neurological, immune, and endocrine diseases, and the pathway is a major target for drugs ranging from calcium channel blockers to calcineurin inhibitors.

**Related Topics**

- Phosphoinositide signaling and phospholipase C isoforms
- IP₃ receptor and ryanodine receptor structure and gating
- Store-operated calcium entry: STIM and Orai
- Calmodulin structure and target recognition
- CaMKII and synaptic plasticity (LTP and LTD)
- Calcineurin-NFAT signaling in immunity
- Excitation-contraction coupling in cardiac and skeletal muscle
- Mitochondrial calcium uptake and the permeability transition
- Calcium-sensing receptor and systemic calcium homeostasis
- Genetically encoded calcium indicators and in vivo imaging
- Calcium signaling in plants
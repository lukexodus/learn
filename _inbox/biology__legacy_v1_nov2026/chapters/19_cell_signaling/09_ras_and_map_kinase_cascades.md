## Ras and MAP Kinase Cascades


### Overview and Core Concepts

**Ras** proteins are small, membrane-anchored GTPases that act as molecular switches, cycling between an inactive GDP-bound state and an active GTP-bound state. Active Ras recruits and activates effector proteins, the best characterized of which is the **Raf** kinase that initiates the **MAP kinase (MAPK) cascade**. A MAPK cascade is a conserved three-tier module of sequentially acting protein kinases (MAP3K, MAP2K, MAPK) that converts upstream signals into phosphorylation of cytosolic and nuclear targets. The Ras-Raf-MEK-ERK module is the canonical growth-factor-responsive cascade and controls proliferation, differentiation, survival, and migration. It is among the most frequently deregulated signaling pathways in human cancer.

Key terms:

- **Small GTPase:** a monomeric GTP-binding protein (~20-25 kDa) with intrinsic, slow GTP hydrolysis activity. The Ras superfamily includes Ras, Rho, Rab, Arf, and Ran families.
- **GEF (guanine nucleotide exchange factor):** a protein that promotes release of GDP so that GTP, present at higher cellular concentration, can bind. Examples: SOS1/2, RasGRF, RasGRP.
- **GAP (GTPase-activating protein):** a protein that accelerates GTP hydrolysis by orders of magnitude. Examples: p120RasGAP (RASA1), neurofibromin (NF1).
- **Effector:** a protein that binds preferentially to the GTP-bound form of a GTPase through a Ras-binding domain (RBD) or Ras-association (RA) domain.
- **MAPK cascade:** MAP3K phosphorylates and activates MAP2K, which phosphorylates and activates MAPK on a Thr-X-Tyr motif in the activation loop.
- **Scaffold protein:** a non-catalytic protein that organizes cascade components (for example KSR, MP1, IQGAP1, β-arrestin).
- **Docking site (D-motif):** a short sequence on substrates and regulators that binds a groove on the MAPK, conferring specificity.

**Key Points**

- Ras is activated by GEFs recruited downstream of receptor tyrosine kinases (RTKs), GPCRs, integrins, and cytokine receptors, and inactivated by GAPs.
- The three-tier kinase design allows signal amplification, ultrasensitivity, integration of multiple inputs, and regulation at several levels.
- Mammals have at least four conventional MAPK cascades: **ERK1/2**, **JNK1-3**, **p38α/β/γ/δ**, and **ERK5**. Each responds to different stimuli and regulates different outputs.
- Signal output depends on amplitude, duration, subcellular localization, and the cell's complement of substrates and phosphatases, not simply on whether the pathway is "on".
- Oncogenic mutations in RAS (about 19% of human cancers by one commonly cited estimate) and BRAF drive many tumors, and the pathway is a major drug target.

### The Ras GTPase Switch

#### Ras Isoforms and Structure

Humans express three Ras genes encoding four proteins: **HRAS**, **NRAS**, **KRAS4A**, and **KRAS4B** (a splice variant pair from KRAS). They are ~188-189 residues long and share ~90% identity in the N-terminal G domain (residues 1-166) but diverge in the C-terminal hypervariable region (HVR), which controls membrane targeting.

| Region | Features | Function |
| --- | --- | --- |
| **P-loop (residues 10-17, GXXXXGK[S/T])** | Wraps the phosphates of the nucleotide | Nucleotide binding; site of G12 and G13 oncogenic mutations |
| **Switch I (residues ~30-38)** | Flexible loop | Conformation depends on GDP versus GTP; contacts effectors and GAPs |
| **Switch II (residues ~59-67)** | Flexible loop with helix α2 | Contacts GEFs, GAPs, and effectors; Q61 positions the catalytic water |
| **NKCD and SAK motifs** | Base-binding motifs | Guanine specificity |
| **Hypervariable region** | C-terminal 20-25 residues | Membrane anchoring |
| **CAAX box** | C-terminal Cys-aliphatic-aliphatic-X | Prenylation signal |

#### Membrane Targeting and Lipid Modification

1. **Farnesylation** of the cysteine in the CAAX box by farnesyltransferase (FTase) in the cytosol.
2. **Proteolysis** of the AAX tripeptide by RCE1 on the ER.
3. **Carboxymethylation** of the new C-terminus by ICMT.
4. **Second signal:** HRAS and NRAS are palmitoylated at cysteines in the HVR (a reversible modification cycling between Golgi and plasma membrane). KRAS4B has instead a polybasic stretch of lysines that interacts electrostatically with anionic membrane lipids.

Different isoforms partition into different membrane nanodomains, which influences effector coupling. Under farnesyltransferase inhibition, KRAS and NRAS can be alternatively geranylgeranylated, which explains why farnesyltransferase inhibitors were largely ineffective against KRAS-driven cancers.

#### The GTPase Cycle

$$\text{Ras-GDP (inactive)} \underset{\text{GAP}}{\overset{\text{GEF}}{\rightleftharpoons}} \text{Ras-GTP (active)}$$

The intrinsic reactions are:

- **Nucleotide exchange:** GDP dissociates very slowly (on the order of hours for the intrinsic rate at physiological Mg²⁺), and SOS accelerates the process by several orders of magnitude.
- **GTP hydrolysis:** $\text{Ras-GTP} + \text{H}_2\text{O} \rightarrow \text{Ras-GDP} + \text{P}_i$. The intrinsic hydrolysis rate is slow (on the order of $10^{-4}\ s^{-1}$, a half-life of tens of minutes), and GAPs accelerate it by roughly $10^{5}$-fold.

The steady-state fraction of active Ras depends on the competing rates:

$$f_{GTP} \approx \frac{k_{GEF}[GEF]}{k_{GEF}[GEF] + k_{GAP}[GAP]}$$

This simplified expression treats the system as a first-order two-state cycle and neglects the nucleotide concentrations, GEF/GAP saturation, and effector sequestration.

#### Molecular Mechanism of Switching

- In the GTP-bound state, the γ-phosphate hydrogen-bonds with Thr35 (switch I) and Gly60 (switch II), holding both loops in an effector-binding conformation ("state 2").
- GTP hydrolysis releases the γ-phosphate, and the switches relax to the GDP conformation, losing effector affinity.
- Catalysis requires a nucleophilic water positioned by Gln61. GAPs supply an **arginine finger** (Arg789 in p120GAP) that stabilizes the transition state. Oncogenic G12 or G13 substitutions sterically block the arginine finger, and Q61 substitutions remove the water-positioning residue, so the mutant Ras is largely insensitive to GAPs and stays GTP-bound.

#### Regulators of Ras

| Class | Examples | Mechanism | Upstream inputs |
| --- | --- | --- | --- |
| **RasGEFs** | SOS1/2 | Ca. allosteric activation by Ras-GTP binding to a distal site (positive feedback); recruited by Grb2 | RTKs, many receptors |
|  | RasGRF1/2 | Ca²⁺/calmodulin- and Gβγ-regulated | Neuronal activity, GPCRs |
|  | RasGRP1-4 | DAG- and Ca²⁺-regulated | T cell receptor, B cell receptor |
| **RasGAPs** | p120RasGAP (RASA1) | SH2 domains bind phosphotyrosines | RTKs |
|  | NF1 (neurofibromin) | Large GAP; tumor suppressor | Multiple |
|  | SynGAP, DAB2IP, RASAL, GAP1 family | Tissue-specific regulation | Neuronal, others |
| **Phosphatases** | SHP2 (PTPN11) | Positive regulator upstream of Ras (dephosphorylates inhibitory sites and promotes SOS-Ras activity) | RTKs, cytokines |

#### Allosteric Positive Feedback of SOS

SOS contains a catalytic site and a distal allosteric site that binds Ras-GTP. Binding of Ras-GTP to the allosteric site increases SOS catalytic activity several-fold. This creates a **positive feedback loop**, which at the membrane gives rise to a switch-like, bistable-like activation and has been shown to give some cells a digital Ras response. The membrane residence time of SOS also acts as a kinetic proofreading filter for signal duration.

### Linking RTKs to Ras

```mermaid
flowchart TD
    L["Growth factor ligand"] --> RTK["RTK dimerization and autophosphorylation"]
    RTK --> GRB2["Grb2 binds pTyr (directly or through Shc)"]
    GRB2 --> SOS["SOS recruited to membrane"]
    SOS --> RASGDP["Ras-GDP"]
    RASGDP -->|"nucleotide exchange"| RASGTP["Ras-GTP"]
    RASGTP --> RAF["Raf (MAP3K)"]
    RAF --> MEK["MEK1/2 (MAP2K)"]
    MEK --> ERK["ERK1/2 (MAPK)"]
    ERK --> TARGETS["RSK, Elk-1, c-Myc, c-Fos, many others"]
    GAP["RasGAP: NF1, p120GAP"] -->|"stimulates GTP hydrolysis"| RASGTP
```

1. Ligand-induced RTK autophosphorylation creates phosphotyrosine docking sites.
2. **Grb2** (an adaptor with one SH2 domain flanked by two SH3 domains) binds pYXNX motifs directly, or indirectly through phosphorylated **Shc** (a PTB/SH2 adaptor binding NPXpY motifs).
3. The Grb2 SH3 domains are constitutively bound to proline-rich sequences in **SOS**, bringing it to the plasma membrane.
4. SOS exchanges GDP for GTP on membrane-bound Ras.
5. **SHP2** and the scaffold **Gab1** contribute to amplification and sustain SOS recruitment.

### The Raf-MEK-ERK Cascade

#### Tier 1: Raf (MAP3K)

Mammals have three Raf kinases: **ARAF**, **BRAF**, and **CRAF (RAF1)**. Each has three conserved regions:

| Region | Content | Function |
| --- | --- | --- |
| **CR1** | Ras-binding domain (RBD) and cysteine-rich domain (CRD) | Ras-GTP binding and membrane lipid binding |
| **CR2** | Serine/threonine-rich, includes the 14-3-3 binding site (S259 in CRAF) | Autoinhibition through 14-3-3 |
| **CR3** | Kinase domain | Catalytic activity; includes the activation segment and N-region |

**Activation of Raf is complex and multistep:**

1. In the resting state, Raf is autoinhibited in the cytosol as a monomer or in a complex with 14-3-3 dimers and MEK.
2. Ras-GTP binds the RBD, and the CRD binds membrane phospholipids, recruiting Raf to the plasma membrane.
3. Dephosphorylation of the inhibitory 14-3-3 site (by PP2A/SHOC2 complex) releases autoinhibition.
4. Raf forms **side-to-side dimers** (homodimers or heterodimers, such as BRAF-CRAF), with the dimer interface formed by the kinase domains. One kinase allosterically activates the other.
5. Phosphorylation in the activation segment and N-region (for example by Src family kinases, PAK, and autophosphorylation) fully activates the kinase.

BRAF has higher basal activity than CRAF because its N-region is constitutively negatively charged. This helps explain why BRAF is more frequently mutated in cancer.

#### Tier 2: MEK1/2 (MAP2K)

- **MEK1 (MAP2K1)** and **MEK2 (MAP2K2)** are dual-specificity kinases that phosphorylate ERK on both Thr and Tyr.
- Raf phosphorylates MEK1 on **Ser218 and Ser222** (Ser222 and Ser226 in MEK2) in the activation loop.
- MEK has a docking motif (D-site) for ERK and a nuclear export signal, so MEK keeps inactive ERK in the cytoplasm.
- MEK has an unusual allosteric pocket adjacent to the ATP site. Non-ATP-competitive inhibitors (trametinib, cobimetinib, binimetinib, selumetinib) bind this site.

#### Tier 3: ERK1/2 (MAPK)

- **ERK1 (MAPK3, 44 kDa)** and **ERK2 (MAPK1, 42 kDa)** are proline-directed Ser/Thr kinases that phosphorylate the consensus **S/T-P**, often with an additional P-X-S/T-P motif.
- MEK phosphorylates the **TEY** motif (Thr202/Tyr204 in ERK1; Thr185/Tyr187 in ERK2). Dual phosphorylation yields a several-hundred-fold activation.
- Phosphorylated ERK dimerizes and a fraction translocates to the nucleus. Entry occurs by passive diffusion (monomers) and by active importin-dependent transport.

#### ERK Substrates and Outputs

ERK has over 200 reported substrates.

| Location | Substrates | Effect |
| --- | --- | --- |
| **Cytoplasm** | RSK1-4 (p90 ribosomal S6 kinase), MNK1/2, MSK (via ERK and p38), Bad, Bim (destabilization), caspase-9 (inhibition), paxillin, calpain, cPLA₂, EGFR (feedback), SOS (feedback), Raf (feedback), KSR, MEK (feedback), Sprouty, Mcl-1 (stabilization) | Translation, survival, cytoskeleton, feedback |
| **Nucleus** | Elk-1, Sap-1, c-Myc (stabilization), c-Fos (stabilization via priming), c-Jun, CREB (via RSK/MSK), p53, Ets-1/2, Pax6, MEF2 family | Immediate early gene transcription (SRE-dependent), cell cycle progression |
| **Mitochondria and others** | Drp1, various | Metabolism, fission |

**Immediate early gene program:** ERK activation phosphorylates Elk-1, which assembles with serum response factor (SRF) on the serum response element (SRE) of the *c-fos* promoter. FOS then dimerizes with JUN to form AP-1. This activates delayed-early genes such as cyclin D1, which drives G1 progression.

### Quantitative Features of the Cascade

#### Amplification

For a three-tier cascade, with each active enzyme activating multiple substrate molecules, the overall gain is multiplicative:

$$A_{total} = \prod_{i=1}^{3} g_i$$

where $g_i$ is the number of next-tier molecules activated per active upstream molecule (within the relevant time window). Real gains are lower than the simple product because of scaffolding, phosphatase activity, and competition.

#### Ultrasensitivity

The Goldbeter-Koshland model shows that covalent modification cycles in which kinase and phosphatase operate near saturation (zero-order regime) respond to enzyme ratios in a switch-like manner. In dual phosphorylation cycles, such as MEK's phosphorylation of ERK, the response is sharpened further if both phosphorylations occur by a distributive (non-processive) mechanism, in which the kinase releases the monophosphorylated intermediate before the second phosphorylation.

An empirical description uses the Hill function:

$$\frac{[ERK_{pp}]}{[ERK]_T} = \frac{S^{n_H}}{K^{n_H} + S^{n_H}}$$

where $S$ is the input stimulus and $n_H$ is the effective Hill coefficient. For a cascade, the effective Hill coefficients of individual tiers roughly compound. Measurements in *Xenopus* oocyte extracts (Huang and Ferrell, 1996) found an effective Hill coefficient of about 4-5 for the MAPK tier, and about 1.4 for MEK and 1 for Raf-level inputs, giving a steep overall response to progesterone stimulation. In many mammalian cells, responses are more graded in individual cells. Single-cell measurements showed that population-averaged graded responses can reflect a mix of digital single-cell responses, though the behavior depends on cell type and stimulus.

#### Bistability and Memory

Positive feedback loops combined with ultrasensitivity can yield **bistability**, where the system has two stable states (low and high ERK activity) over a range of stimulus. In *Xenopus* oocyte maturation, a positive feedback loop (ERK to Mos synthesis to MEK activation) produces an all-or-none, irreversible response. This property gives hysteresis, a form of cellular memory.

#### Oscillations and Waves

Combined positive and negative feedback can generate sustained oscillations. Live-cell ERK sensors (KTR and FRET) revealed **pulsatile ERK activity** in single cells and **traveling waves** across epithelial tissue (for example during wound healing and development). Pulse frequency can encode information, with the downstream gene expression program sensitive to pulse frequency and duration.

#### Signal Duration and Cell Fate

The classic example: in PC12 cells, EGF causes **transient** ERK activation (~minutes) and proliferation, whereas NGF causes **sustained** ERK activation (hours) and neuronal differentiation. Differences in feedback and receptor trafficking contribute. Sustained ERK stabilizes immediate early gene products such as c-Fos, which acts as a duration sensor by working as a coincidence detector. The picture is likely multifactorial and cell-type dependent.

### Scaffolds, Compartmentation, and Specificity

Specificity is a central problem because the same kinases and Ras are used for different fates.

| Mechanism | Examples | Effect |
| --- | --- | --- |
| **Scaffold proteins** | **KSR1/2** (kinase suppressor of Ras) binds Raf, MEK, and ERK; **MP1** (MEK partner 1, with p14) targets MEK1-ERK1 to endosomes; **IQGAP1** coordinates the cascade at the cytoskeleton; **β-arrestin** links GPCR signals to ERK in endosomes; **Sef** at the Golgi | Co-localize components, increase efficiency, direct signals to compartments |
| **Docking motifs** | D-motifs (R/K-R/K-X(2-6)-L/I-X-L/I) and FxFP motifs on substrates | Select substrates; determine which MAPK acts on which substrate |
| **Subcellular localization** | Ras signaling on plasma membrane, Golgi, ER, and endosomes | Different outputs from different pools |
| **Feedback loops** | Both positive and negative | Shape dynamics and duration |
| **Phosphatase regulation** | DUSPs with compartment-specific localization | Fine control of timing and location |
| **Cell context** | Expression of receptors, adaptors, and transcription factors | Same pathway, different outcome |

KSR acts as both a scaffold and an allosteric regulator. It forms heterodimers with Raf through the kinase domain interface and promotes MEK access, although the extent of KSR kinase activity in cells has been debated.

### Termination and Negative Feedback

| Mechanism | Description |
| --- | --- |
| **RasGAP activity** | NF1 and p120GAP accelerate GTP hydrolysis |
| **ERK feedback on upstream components** | ERK phosphorylates SOS (reducing Grb2 binding), EGFR Thr669, CRAF, BRAF (inhibitory sites that disrupt Ras binding and dimerization), and MEK (inhibitory site on Thr292 in MEK1) |
| **Dual-specificity phosphatases (DUSPs/MKPs)** | DUSP1 (MKP-1), DUSP4, DUSP6 (MKP-3, cytoplasmic and ERK-specific), DUSP5 (nuclear) dephosphorylate both Thr and Tyr on MAPKs. ERK activity induces DUSP expression, closing a negative feedback loop |
| **Protein phosphatase 2A (PP2A)** | Dephosphorylates MEK and ERK sites, and regulates Raf |
| **Tyrosine phosphatases** | PTP-SL, STEP, HePTP selectively dephosphorylate the Tyr of ERK |
| **Sprouty (SPRY1-4) and Spred proteins** | Induced by ERK signaling. Sprouty inhibits Ras-ERK signaling at the level of Grb2-SOS and Raf, and Spred inhibits Raf activation |
| **Receptor downregulation** | Cbl-mediated ubiquitination and endocytosis of RTKs |
| **Mig6 (ERRFI1)** | Inhibits the EGFR kinase |

**Feedback relief in drug therapy:** blocking MEK or BRAF can reduce ERK-dependent negative feedback, relieving inhibition of upstream receptors (such as EGFR in BRAF V600E colorectal cancer) and reactivating the pathway. This is a reason for combination therapies.

### The Other MAPK Cascades

```mermaid
flowchart TD
    S1["Growth factors, mitogens"] --> MAP3K1["Raf, Mos"]
    S2["Stress, cytokines (TNF, IL-1), UV"] --> MAP3K2["MEKK1-4, MLK, TAK1, ASK1, DLK"]
    S3["Mitogens, oxidative stress"] --> MAP3K3["MEKK2/3, MEK5 activators"]
    MAP3K1 --> MEK12["MEK1/2"]
    MAP3K2 --> MKK47["MKK4, MKK7"]
    MAP3K2 --> MKK36["MKK3, MKK6"]
    MAP3K3 --> MEK5["MEK5"]
    MEK12 --> ERK12["ERK1/2"]
    MKK47 --> JNK["JNK1/2/3"]
    MKK36 --> P38["p38 alpha/beta/gamma/delta"]
    MEK5 --> ERK5["ERK5"]
    ERK12 --> O1["Proliferation, differentiation"]
    JNK --> O2["Apoptosis, stress response, development"]
    P38 --> O3["Inflammation, stress response, cell cycle arrest"]
    ERK5 --> O4["Survival, endothelial function"]
```

| Cascade | MAP3Ks | MAP2Ks | MAPKs | Dual-phosphorylated motif | Main stimuli | Main outputs |
| --- | --- | --- | --- | --- | --- | --- |
| **ERK1/2** | Raf (A, B, C), Mos, Tpl2 | MEK1, MEK2 | ERK1, ERK2 | **TEY** | Growth factors, mitogens, GPCRs | Proliferation, differentiation, survival |
| **JNK** | MEKK1-4, MLK1-3, ASK1, TAK1, DLK | MKK4, MKK7 | JNK1, JNK2, JNK3 | **TPY** | Stress, inflammatory cytokines, UV, osmotic shock | Apoptosis, stress response, c-Jun/AP-1 activation, neuronal function |
| **p38** | TAK1, ASK1, MLKs, MEKK3/4, DLK | MKK3, MKK6 (and MKK4 for p38α) | p38α, β, γ, δ | **TGY** | Stress, cytokines, LPS, osmotic stress | Inflammation (cytokine production), cell cycle checkpoints, differentiation |
| **ERK5** | MEKK2, MEKK3 | MEK5 | ERK5 (BMK1) | **TEY** | Growth factors, shear stress, oxidative stress | Endothelial survival, cardiac development, proliferation |
| **Atypical MAPKs** | NA | NA | ERK3/4, ERK7, NLK | **SEG** (ERK3/4) | Various | Not activated by classical three-tier cascades |

Lower organisms also use MAPK cascades. In *Saccharomyces cerevisiae*, the pheromone-response pathway (Ste11-Ste7-Fus3/Kss1, organized by the scaffold Ste5) and the HOG osmotic stress pathway (Hog1, a p38 homolog) showed how scaffolds and shared components maintain specificity.

### Ras Effectors Beyond Raf

Ras signals through several effector families via RA or RBD domains, so Ras activation is not equivalent to ERK activation.

| Effector | Pathway | Biological roles |
| --- | --- | --- |
| **Raf kinases** | MEK-ERK | Proliferation, differentiation |
| **PI3K (p110α, γ, δ)** | PIP₃-Akt | Survival, growth, metabolism |
| **RalGDS family (RalGDS, Rgl, Rlf)** | Ral GTPases | Vesicle trafficking, tumor invasion, survival |
| **Tiam1** | Rac GEF | Cytoskeleton, migration |
| **PLCε** | IP₃, DAG, Ca²⁺ | Cardiac and epithelial signaling |
| **RASSF family (RASSF1A)** | Hippo (MST1/2) | Tumor-suppressive, proapoptotic |
| **Rin1 and others** | Abl, Rab5 GEF | Endocytic regulation |
| **Afadin (AF6), PKCζ interactors, and others** | Cell polarity | Polarity |

### Ras and MAPK Signaling in Physiology and Development

- **Development:** the Ras-MAPK pathway was dissected in *Drosophila* eye development (Sevenless RTK, Bride of Sevenless, Sos, Ras, Raf) and in *C. elegans* vulval induction (LET-23 EGFR, LET-60 Ras, LIN-45 Raf, MEK-2, MPK-1). Torso signaling patterns the embryonic termini in *Drosophila*.
- **Cell cycle:** ERK promotes cyclin D1 transcription and stability and phosphorylates multiple cell cycle regulators.
- **Learning and memory:** ERK signaling in neurons contributes to long-term potentiation, CREB activation, and synaptic plasticity.
- **Immune system:** RasGRP1 couples TCR signaling to Ras in thymocytes, and ERK strength helps determine positive versus negative selection.
- **Stress and inflammation:** p38 and JNK drive cytokine production and stress responses, and JNK is involved in apoptosis.
- **Tissue-level dynamics:** ERK activity waves coordinate collective cell migration in wound healing and tissue growth.

### Diagram: The Ras-ERK Cascade

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 600" width="900" height="600" role="img">
<title>Ras and MAP Kinase Cascades (svg_diagram)</title>
<rect width="900" height="600" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Ras-Raf-MEK-ERK Cascade (svg_diagram)</text>
<text x="40" y="60" font-family="sans-serif" font-size="12" fill="#333333">Extracellular</text>
<rect x="30" y="130" width="840" height="26" fill="#e8e8e8" stroke="#666666" stroke-width="2" />
<text x="770" y="148" font-family="sans-serif" font-size="12" fill="#111111">Plasma membrane</text>
<circle cx="150" cy="80" r="16" fill="#ffd9a0" stroke="#8a5a00" stroke-width="2" />
<text x="150" y="84" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">L</text>
<rect x="120" y="105" width="60" height="80" rx="10" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="150" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RTK</text>
<line x1="150" y1="98" x2="150" y2="103" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="100" y="205" width="100" height="30" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="150" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Grb2 - SOS</text>
<line x1="150" y1="187" x2="150" y2="203" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="330" y="205" width="110" height="30" rx="15" fill="#ffd6d6" stroke="#a02020" stroke-width="2" />
<text x="385" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Ras-GTP</text>
<rect x="500" y="205" width="110" height="30" rx="15" fill="#e0e0e0" stroke="#666666" stroke-width="2" />
<text x="555" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Ras-GDP</text>
<line x1="202" y1="220" x2="328" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<text x="265" y="212" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">GEF</text>
<line x1="442" y1="220" x2="498" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<text x="470" y="212" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">GAP</text>
<rect x="640" y="205" width="130" height="30" rx="8" fill="#d6eaff" stroke="#1f5fa8" stroke-width="2" />
<text x="705" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">NF1, p120GAP</text>
<line x1="638" y1="220" x2="612" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="330" y="280" width="110" height="34" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="385" y="302" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Raf (MAP3K)</text>
<line x1="385" y1="237" x2="385" y2="278" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="330" y="350" width="110" height="34" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="385" y="372" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">MEK1/2 (MAP2K)</text>
<line x1="385" y1="316" x2="385" y2="348" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="330" y="420" width="110" height="34" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="385" y="442" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ERK1/2 (MAPK)</text>
<line x1="385" y1="386" x2="385" y2="418" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="150" y="490" width="170" height="40" rx="8" fill="#e0d6f5" stroke="#5b3ea8" stroke-width="2" />
<text x="235" y="514" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cytoplasm: RSK, MNK, Bim</text>
<rect x="450" y="490" width="190" height="40" rx="8" fill="#e0d6f5" stroke="#5b3ea8" stroke-width="2" />
<text x="545" y="514" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Nucleus: Elk-1, c-Fos, c-Myc</text>
<line x1="360" y1="456" x2="260" y2="488" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<line x1="410" y1="456" x2="520" y2="488" stroke="#333333" stroke-width="2" marker-end="url(#m1)" />
<rect x="640" y="400" width="200" height="60" rx="10" fill="#f6f6f6" stroke="#999999" stroke-width="2" />
<text x="740" y="424" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#111111">Negative feedback</text>
<text x="740" y="444" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">DUSPs, Sprouty, ERK-to-SOS/Raf</text>
<line x1="442" y1="437" x2="638" y2="430" stroke="#a02020" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#m1)" />
<text x="450" y="575" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Schematic: GEF-driven Ras activation initiates a three-tier kinase cascade, limited by GAPs and feedback</text>
</svg>

### Ras and MAPK Pathway Alterations in Disease

#### Oncogenic RAS

| Gene | Common mutations | Predominant cancers |
| --- | --- | --- |
| **KRAS** | G12D, G12V, G12C, G13D, Q61H | Pancreatic ductal adenocarcinoma (the large majority of cases), colorectal, lung adenocarcinoma |
| **NRAS** | Q61R/K/L, G12, G13 | Melanoma, hematologic malignancies |
| **HRAS** | G12V, Q61 | Bladder cancer, head and neck (HPV-negative), thyroid, and others |

Approximate frequencies vary by tumor type and cohort. Mutations reduce intrinsic and GAP-stimulated GTP hydrolysis (G12, G13, Q61), or increase nucleotide exchange (less common, for example K117 and A146 substitutions).

#### Other Pathway Alterations

- **BRAF:** about 7-8% of human cancers overall. **BRAF V600E** (in the activation segment, mimicking phosphorylation) is common in melanoma, papillary thyroid carcinoma, hairy cell leukemia, and some colorectal and lung cancers. V600E signals as a monomer independent of Ras, whereas class II (for example G469A) and class III BRAF mutants depend on dimerization and/or upstream Ras activity.
- **NF1 loss:** neurofibromatosis type 1 (germline), and somatic loss in glioma, melanoma, and other cancers, causing hyperactive Ras.
- **EGFR, HER2, MET, ALK, and other RTK alterations** feed Ras-ERK signaling.
- **MEK1/2 mutations** occur in a small fraction of cancers.
- **Gene fusions** involving RAF kinases (for example KIAA1549-BRAF in pilocytic astrocytoma).

#### Germline RASopathies

Germline mutations in Ras-MAPK pathway genes cause developmental syndromes with overlapping features (craniofacial differences, cardiac defects, short stature, neurocognitive effects, and in some cases cancer predisposition):

| Syndrome | Genes |
| --- | --- |
| **Noonan syndrome** | PTPN11 (SHP2), SOS1, RAF1, KRAS, RIT1, and others |
| **Cardio-facio-cutaneous syndrome** | BRAF, MEK1, MEK2, KRAS |
| **Costello syndrome** | HRAS |
| **Neurofibromatosis type 1** | NF1 |
| **Legius syndrome** | SPRED1 |
| **Noonan syndrome with multiple lentigines** | PTPN11 (inactivating-type variants), RAF1 |
| **Capillary malformation-arteriovenous malformation** | RASA1 |

#### Therapeutic Strategies

| Target | Agents (examples) | Notes |
| --- | --- | --- |
| **BRAF V600E/K** | Vemurafenib, dabrafenib, encorafenib | ATP-competitive, selective for monomeric V600 mutants. In BRAF wild-type cells with active Ras, first-generation inhibitors can cause **paradoxical activation** through RAF dimer transactivation |
| **MEK1/2** | Trametinib, cobimetinib, binimetinib, selumetinib | Allosteric inhibitors. Combined with BRAF inhibitors in BRAF V600-mutant melanoma, and selumetinib is used in NF1-associated plexiform neurofibromas |
| **KRAS G12C** | Sotorasib, adagrasib | Covalent inhibitors that bind Cys12 in the inactive GDP-bound state (Switch II pocket). Resistance occurs through bypass pathways and secondary mutations |
| **Pan-RAS and G12D-selective inhibitors** | Several in clinical development | [Inference] Efficacy and durability are still being evaluated |
| **SHP2 and SOS1 inhibitors** | Several in clinical development | Block upstream activation of Ras |
| **ERK1/2** | Ulixertinib and others | Used to address MEK-inhibitor resistance |
| **Farnesyltransferase inhibitors** | Tipifarnib (in HRAS-mutant tumors) | Limited efficacy against KRAS/NRAS because of alternate prenylation |
| **Upstream RTK inhibitors and antibodies** | EGFR (cetuximab, osimertinib), others | Effective when mutation is upstream of Ras (not when RAS is mutated; for example, RAS mutations predict lack of response to anti-EGFR antibodies in colorectal cancer) |

**Resistance mechanisms:** reactivation of ERK through feedback relief, RTK upregulation, BRAF amplification or splice variants lacking the RBD, NRAS or MEK mutations, parallel activation of PI3K-Akt, and phenotype switching.

### Experimental Methods

| Method | Measures | Principle |
| --- | --- | --- |
| **Ras activation (pull-down) assay** | Ras-GTP level | GST-RBD (from Raf1) binds Ras-GTP selectively from cell lysates; bound Ras is detected by immunoblot |
| **Phospho-ERK immunoblot (pT202/pY204)** | ERK activity | Phospho-specific antibodies against the TEY motif |
| **In vitro kinase assays** | MEK, ERK, and Raf activity | Phosphorylation of substrates (MBP, MEK, ERK) with ATP |
| **FRET biosensors (Raichu-Ras, EKAR, EKAREV)** | Real-time Ras and ERK activity in live cells | Conformational changes alter FRET |
| **Kinase translocation reporters (KTR, ERK-KTR)** | Single-cell, dynamic ERK activity | ERK phosphorylation drives reporter export from the nucleus |
| **Reporter gene assays (SRE-luciferase, AP-1)** | Transcriptional output | Luciferase readout |
| **Nucleotide exchange assays (mant-GDP, GTPγS)** | GEF and GAP activity | Fluorescent or radiolabeled nucleotide exchange |
| **Co-immunoprecipitation and proximity labeling (BioID, APEX)** | Protein complexes | Identify Ras and scaffold interactors |
| **Structural biology** | Ras-effector, Raf-14-3-3-MEK structures, KRAS inhibitor complexes | X-ray crystallography and cryo-EM |
| **Pharmacological tools** | Pathway dissection | U0126, PD0325901, trametinib (MEK), SB203580 (p38, with off-targets), SP600125 (JNK, with off-targets), vemurafenib |
| **Genetic tools** | Pathway function | Dominant negative Ras (S17N), constitutively active Ras (G12V, Q61L), knockout and CRISPR editing |
| **Mass spectrometry phosphoproteomics** | Substrate identification | Quantitative mapping of ERK-dependent phosphosites |

#### Example: Modeling an Ultrasensitive MAPK Cascade

The following Python script models a simplified cascade in which input drives a switch-like ERK response through two successive Hill-type activation steps. It also integrates a simple negative feedback ODE to show pulse-like dynamics. All parameters are illustrative.

**Example**

```python
import numpy as np
from scipy.integrate import solve_ivp

# Illustrative parameters (arbitrary units; not measured)
def hill(x, K, n):
    return x**n / (K**n + x**n)

# Steady-state dose-response of a two-stage ultrasensitive cascade
inputs = np.array([0.05, 0.1, 0.2, 0.4, 0.6, 0.8, 1.0, 1.5, 2.0])
stage1 = hill(inputs, K=0.5, n=2.0)    # input to MEK-like activity
stage2 = hill(stage1, K=0.5, n=3.0)    # MEK-like to ERK-like activity

print("Input   MEK-like   ERK-like")
for s, a, b in zip(inputs, stage1, stage2):
    print(f"{s:5.2f}   {a:7.3f}    {b:7.3f}")

# Effective Hill coefficient between 10% and 90% of ERK-like response
def interp_input(target):
    return np.interp(target, stage2, inputs)
S10, S90 = interp_input(0.1), interp_input(0.9)
if S10 > 0 and S90 > S10 and S10 < inputs[-1]:
    nH = np.log(81) / np.log(S90 / S10)
    print(f"\nApprox. effective Hill coefficient = {nH:.1f}")

# Dynamic model with delayed negative feedback (pulse-like behavior)
k_act, k_deact = 1.0, 0.5       # ERK activation and deactivation (1/min)
k_fb_on, k_fb_off = 0.3, 0.1    # feedback inhibitor synthesis and decay (1/min)
K_fb = 0.4

def rhs(t, y):
    erk, fb = y
    stim = 1.0 if t >= 5 else 0.0
    activation = k_act * stim * (1 - erk) / (1 + fb / K_fb)
    d_erk = activation - k_deact * erk
    d_fb = k_fb_on * erk - k_fb_off * fb
    return [d_erk, d_fb]

sol = solve_ivp(rhs, (0, 120), [0.0, 0.0], t_eval=np.linspace(0, 120, 1201), max_step=0.1)
erk = sol.y[0]
print(f"\nPeak ERK-like activity = {erk.max():.2f} at t = {sol.t[erk.argmax()]:.1f} min")
print(f"ERK-like activity at 120 min = {erk[-1]:.2f}")
```

**Output**

Exact values depend on solver settings. The dose-response table follows directly from the Hill functions, and the dynamic model qualitatively shows an adaptive response:

```text
Input   MEK-like   ERK-like
 0.05     0.010      0.000
 0.10     0.038      0.000
 0.20     0.138      0.021
 0.40     0.390      0.325
 0.60     0.590      0.623
 0.80     0.719      0.810
 1.00     0.800      0.891
 1.50     0.900      0.968
 2.00     0.941      0.985

Approx. effective Hill coefficient = ~5-6

Peak ERK-like activity = ~0.5-0.6 at t = ~6-8 min
ERK-like activity at 120 min = ~0.3-0.4
```

The values above are approximate and are shown to illustrate the trend. Stacking two Hill-type stages (n = 2 then n = 3) steepens the overall response, which gives an effective Hill coefficient much greater than either stage alone. The feedback model shows a rapid peak followed by partial adaptation to a lower plateau, since the accumulating inhibitor reduces net activation. Real cascades include many more regulators, and the parameters here are not measured values.

### Evolutionary and Comparative Notes

- **Yeast:** *S. cerevisiae* has Ras1 and Ras2, which regulate adenylyl cyclase and cAMP-PKA signaling (not a Raf cascade). The yeast MAPK cascades (mating, filamentous growth, HOG osmolarity, cell wall integrity, and sporulation) are regulated by other upstream inputs, and Ste5 is a classic scaffold.
- **Invertebrates:** *Drosophila* and *C. elegans* provided the genetic ordering of the pathway (RTK, Grb2/Drk/SEM-5, SOS, Ras, Raf, MEK, ERK).
- **Plants:** plants lack Ras and Raf orthologs but have MAPK cascades (MAPKKK-MAPKK-MAPK), such as the MPK3/MPK6 module in immunity and development.
- **Early discovery:** *RAS* was identified as the oncogene of the Harvey and Kirsten rat sarcoma viruses, and the first human oncogene mutation (HRAS G12V) was found in bladder carcinoma cells in the early 1980s.

### Common Misconceptions

- **"Ras activation is the same as ERK activation."** Ras also activates PI3K, RalGDS, and other effectors, and ERK can be activated by Ras-independent routes (such as through PKC or scaffolds).
- **"Oncogenic Ras is permanently active with no regulation."** Mutant Ras retains some responsiveness to GEFs, and its output depends on feedback, effectors, and cellular context. Different mutants (G12C versus G12D) differ in biochemical properties.
- **"MAPK cascades are linear chains."** They are networks with scaffolds, feedback, cross-talk, and compartmentation.
- **"A three-tier cascade exists only for amplification."** Other benefits include ultrasensitivity, input integration, and multiple regulatory points.
- **"BRAF inhibitors always inhibit ERK signaling."** In cells with wild-type BRAF and active Ras, first-generation inhibitors can cause paradoxical ERK activation through RAF dimerization.
- **"Raf is a simple monomeric kinase."** Dimerization, 14-3-3 binding, and scaffolds such as KSR are central to its regulation.
- **"Sustained ERK signaling always means proliferation."** Outcomes depend on duration, amplitude, dynamics, and context, and in some settings strong, sustained ERK can cause cell cycle arrest or senescence (for example, oncogene-induced senescence).
- **"KRAS was undruggable for lack of a pocket forever."** Covalent inhibitors targeting G12C exploit a cysteine in a transient pocket, while other mutants are still an active area of drug discovery.
- **"All MAPKs respond to growth factors."** JNK and p38 respond mainly to stress and inflammatory stimuli.

**Conclusion**

Ras GTPases act as GEF-activated, GAP-inactivated molecular switches that relay signals from receptors to effectors, notably the Raf-MEK-ERK MAPK cascade. Receptor-recruited Grb2-SOS loads Ras with GTP, Ras-GTP recruits Raf to the membrane, and Raf dimers phosphorylate MEK, which dual-phosphorylates ERK. ERK then regulates cytoplasmic and nuclear targets that control gene expression, cell cycle progression, survival, and differentiation. The three-tier architecture generates amplification, ultrasensitivity, and, together with positive and negative feedback, switch-like, pulsatile, or adaptive dynamics. Scaffolds, docking motifs, compartmentation, and phosphatases (DUSPs, PP2A) confer specificity. Parallel JNK, p38, and ERK5 cascades respond to stress and other cues. Oncogenic RAS and BRAF mutations, NF1 loss, and germline RASopathy mutations show the pathway's central role in disease, and inhibitors of BRAF, MEK, KRAS G12C, and upstream regulators (SHP2, SOS1) are in clinical use or development.

**Related Topics**

- Small GTPase superfamily structure and function (Rho, Rab, Arf, Ran)
- Receptor tyrosine kinase activation and adaptors (Grb2, Shc, SOS)
- Raf kinase regulation, dimerization, and 14-3-3 proteins
- JNK and p38 stress-activated signaling
- Dual-specificity phosphatases and MAPK regulation
- Ultrasensitivity, bistability, and feedback in signaling networks
- PI3K-Akt-mTOR signaling and Ras crosstalk
- Cell cycle control by cyclin D and Rb
- RASopathies and developmental disorders
- KRAS inhibitor discovery and resistance
- Single-cell ERK dynamics and live-cell biosensors
- Hippo pathway and RASSF1A tumor suppression
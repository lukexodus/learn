## Receptor Tyrosine Kinases


### Overview and Core Concepts

**Receptor tyrosine kinases (RTKs)** are single-pass transmembrane receptors whose cytoplasmic domain is an intrinsic **protein tyrosine kinase**. Ligand binding to the extracellular region induces dimerization or a conformational rearrangement of a preformed dimer, which activates the kinase. The kinase phosphorylates tyrosine residues on the receptor itself (**autophosphorylation**) and on other proteins. These phosphotyrosines then serve as docking sites for adaptor and effector proteins, launching downstream cascades that control proliferation, survival, differentiation, migration, metabolism, and tissue patterning.

The human genome encodes **58 RTKs** grouped into about 20 subfamilies. Together with the cytoplasmic and receptor-associated tyrosine kinases, they make up the roughly 90 tyrosine kinases in humans.

Key terms:

- **Ligand:** a growth factor, hormone, or cytokine-like protein (for example EGF, insulin, PDGF, VEGF, NGF, ephrins) that binds the extracellular domain.
- **Autophosphorylation (trans-autophosphorylation):** phosphorylation of one receptor's tyrosines by the kinase domain of its dimerization partner.
- **SH2 domain (Src homology 2):** a ~100-residue module that binds phosphotyrosine within a specific local sequence context.
- **PTB domain (phosphotyrosine-binding):** a module that recognizes phosphotyrosine in an NPXpY context (for example in Shc and IRS-1).
- **Adaptor protein:** a protein with no enzymatic activity that links phosphorylated receptors to effectors (for example Grb2, Shc, Gab1, IRS-1/2).
- **Activation loop (A-loop):** a flexible segment of the kinase domain whose phosphorylation stabilizes the active conformation.
- **Oncogene addiction:** dependence of a tumor on a single hyperactive signaling protein, such as a mutant RTK.

**Key Points**

- RTKs convert extracellular ligand binding into intracellular phosphotyrosine signals through dimerization-dependent kinase activation.
- Specificity arises from the receptor's phosphotyrosine sites, the SH2/PTB-domain adaptors that bind them, and the cell's complement of effectors.
- Major downstream pathways are **Ras-MAPK**, **PI3K-Akt**, **PLCγ-Ca²⁺/PKC**, and **JAK-STAT** (in some contexts).
- Signals are terminated by protein tyrosine phosphatases, receptor endocytosis, ubiquitination (for example by Cbl), and negative feedback.
- RTK mutations, amplifications, and fusions are among the most common drivers of human cancer, and RTKs are major drug targets.

### Domain Architecture of RTKs

All RTKs share a modular design:

| Region | Features | Function |
| --- | --- | --- |
| **Extracellular domain (ECD)** | Ligand-binding modules such as immunoglobulin-like (Ig), fibronectin type III (FnIII), cysteine-rich, EGF-like, leucine-rich, and kringle domains | Ligand recognition and dimerization interface |
| **Single transmembrane helix** | One α-helix, often with dimerization motifs (such as GxxxG) | Membrane anchoring and transmission of conformational change |
| **Juxtamembrane (JM) region** | Variable length; contains regulatory phosphorylation sites | Autoinhibition (for example in Kit, Flt3, EphB, MuSK) or activation (EGFR JM latch) |
| **Tyrosine kinase domain** | Bilobal kinase fold with N-lobe, C-lobe, ATP cleft, and activation loop | Catalyzes transfer of the γ-phosphate of ATP to tyrosine |
| **C-terminal tail** | Multiple tyrosines (and sometimes serine/threonine sites) | Docking sites for SH2/PTB proteins; regulatory phosphorylation |

The catalytic reaction is:

$$\text{Protein-Tyr-OH} + \text{ATP} \xrightarrow{\text{Mg}^{2+}} \text{Protein-Tyr-OPO}_3^{2-} + \text{ADP}$$

#### Kinase Domain Features

- **Catalytic (HRD) motif:** the HRD aspartate acts as the catalytic base.
- **DFG motif:** the Asp-Phe-Gly motif at the start of the activation loop coordinates Mg²⁺. In active kinases the DFG adopts a "DFG-in" conformation, whereas many inhibitors bind the "DFG-out" conformation.
- **αC helix:** its inward positioning allows formation of a salt bridge between a conserved glutamate and the lysine that positions ATP (αC-in is active).
- **Regulatory and catalytic spines:** hydrophobic residue stacks that assemble in the active state.
- **Gatekeeper residue:** controls access to a back pocket of the ATP site and is a common site of drug-resistance mutations (for example T790M in EGFR, T315I in Abl, which is a non-receptor tyrosine kinase but an instructive example).

### RTK Subfamilies

| Subfamily | Examples | Typical ligands | Notable features |
| --- | --- | --- | --- |
| **ErbB/EGFR (class I)** | EGFR (ErbB1/HER1), ErbB2/HER2, ErbB3/HER3, ErbB4/HER4 | EGF, TGF-α, amphiregulin, neuregulins | Ligand-induced heterodimers; HER2 has no known ligand and HER3 has impaired kinase activity |
| **Insulin receptor (class II)** | Insulin receptor (IR), IGF-1R, IRR | Insulin, IGF-1, IGF-2 | Preformed covalent (disulfide-linked) α₂β₂ heterotetramers; signal via IRS adaptors |
| **PDGFR (class III)** | PDGFRα/β, Kit, CSF1R, Flt3 | PDGF, SCF, M-CSF, Flt3 ligand | Five Ig-like domains; kinase insert domain; hematopoietic roles |
| **VEGFR (class V)** | VEGFR1, VEGFR2, VEGFR3 | VEGF-A/B/C/D, PlGF | Seven Ig-like domains; angiogenesis and lymphangiogenesis |
| **FGFR (class IV)** | FGFR1-4 | FGFs (with heparan sulfate and Klotho co-receptors for endocrine FGFs) | Three Ig-like domains; alternative splicing controls ligand specificity |
| **Trk** | TrkA, TrkB, TrkC | NGF, BDNF, NT-3, NT-4/5 | Neurotrophin signaling; neuronal survival and plasticity |
| **Eph** | EphA1-8, EphB1-6 | Ephrin-A and ephrin-B (membrane-bound) | Contact-dependent bidirectional signaling; axon guidance, boundary formation |
| **Met** | Met, Ron | HGF, MSP | Cell scattering, invasion, regeneration |
| **Axl/Tyro3/Mer (TAM)** | Axl, Tyro3, Mer | Gas6, Protein S | Efferocytosis, immune regulation |
| **Tie** | Tie1, Tie2 | Angiopoietins | Vascular stability and remodeling |
| **Ret** | Ret | GDNF family ligands with GFRα co-receptors | Enteric nervous system and kidney development |
| **ROR, MuSK, DDR, ALK/LTK, LMR, RYK, PTK7, ROS, and others** | Various | Various (some are collagen receptors, such as DDR1/2, or Wnt co-receptors, such as ROR and RYK) | Specialized developmental and disease roles |

Some members (for example PTK7, RYK, HER3) have pseudokinase or reduced-activity kinase domains and signal through allosteric or scaffolding mechanisms.

### Mechanisms of Activation

#### Ligand-Induced Dimerization

Several distinct activation architectures exist:

| Mechanism | Description | Examples |
| --- | --- | --- |
| **Ligand-bridged dimerization** | A bivalent ligand (or two monovalent ligands) physically bridges two receptors | PDGFR, VEGFR, Kit (dimeric ligands: PDGF, VEGF, SCF) |
| **Receptor-mediated dimerization** | Ligands are monomeric and each binds one receptor; contacts between the receptors themselves stabilize the dimer | EGFR (EGF binding exposes a dimerization arm in domain II) |
| **Co-receptor-assisted dimerization** | Accessory molecules increase affinity or bridge the complex | FGFR with heparan sulfate or Klotho, Ret with GFRα |
| **Preformed dimer conformational change** | The receptor exists as a covalent or noncovalent dimer; ligand binding repositions the subunits and brings kinase domains together | Insulin receptor, IGF-1R |
| **Clustering** | Membrane-bound ligands on adjacent cells cluster receptors into higher-order assemblies | Eph receptors with ephrins |

```mermaid
flowchart TD
    L["Ligand binds extracellular domain"] --> D["Dimerization or conformational change of preformed dimer"]
    D --> K["Kinase domains brought into proximity"]
    K --> A["Trans-autophosphorylation of activation loop tyrosines"]
    A --> AK["Kinase fully active"]
    AK --> P["Phosphorylation of C-terminal and juxtamembrane tyrosines"]
    P --> S["SH2 and PTB proteins dock: Grb2, Shc, PLCgamma, p85, Src, Gab1, IRS"]
    S --> C["Downstream cascades: Ras-MAPK, PI3K-Akt, PLCgamma, STAT"]
```

#### Case Study: EGFR Asymmetric Dimer

EGF binding to domains I and III of the EGFR ectodomain releases an intramolecular tether between domains II and IV, exposing the dimerization arm in domain II. In the resulting back-to-back dimer, the kinase domains form an **asymmetric dimer**. The C-lobe of one kinase (the activator) contacts the N-lobe of the other (the receiver) and pushes its αC helix into the active position. This allosteric mechanism resembles cyclin activation of CDKs. The receiver kinase is activated and phosphorylates tyrosines in the C-terminal tail of the activator (and vice versa in the alternate orientation).

HER2 has an extended, dimerization-competent ectodomain conformation without ligand and is a preferred heterodimerization partner. HER3, with reduced catalytic activity, acts mainly as an allosteric activator of its partners and a strong PI3K docking platform because of multiple p85-binding YXXM motifs.

#### Case Study: Insulin Receptor

The insulin receptor is a disulfide-linked (αβ)₂ dimer. Insulin binding to the α-subunits shifts the receptor from an inverted-"U" (Λ-shaped) inactive arrangement toward a "T" or "Y" shape, bringing the two β-subunit kinase domains close together. The kinases then trans-autophosphorylate three tyrosines in the activation loop (Tyr1158, Tyr1162, and Tyr1163 in the standard numbering). The juxtamembrane phosphotyrosine (Tyr960) recruits IRS proteins through their PTB domains.

#### Autoinhibition and Release

Many RTKs are autoinhibited in the basal state through juxtamembrane segments (Kit, Flt3, EphB2, MuSK), the activation loop (insulin receptor, FGFR), or C-terminal tails (Tie2). Phosphorylation of key tyrosines in these regions relieves inhibition. This is why mutations disrupting autoinhibition (for example Flt3 internal tandem duplications in the JM region) lead to constitutive activation in cancer.

#### Activation Loop Phosphorylation as a Switch

Phosphorylation of tyrosines in the activation loop stabilizes the loop in an extended conformation that permits substrate binding. This increases catalytic activity by up to several orders of magnitude in some kinases (the extent differs among family members).

### Signal Transduction: Docking and Downstream Pathways

#### Phosphotyrosine-Dependent Recruitment

| Docking protein | Domain | Binds | Pathway activated |
| --- | --- | --- | --- |
| **Grb2** (with SOS) | SH2 (binds pYXNX) | Receptor or Shc phosphotyrosines | Ras activation |
| **Shc** | PTB and SH2 | NPXpY sites (for example EGFR pY1148 and pY1173) | Link to Grb2-SOS |
| **p85 (PI3K regulatory subunit)** | SH2 (binds pYXXM) | pYXXM motifs (PDGFR, HER3, IRS) | PI3K activation |
| **PLCγ1** | SH2 domains | Receptor phosphotyrosines (for example PDGFR, FGFR, EGFR) | IP₃, DAG, Ca²⁺, PKC |
| **Src family kinases** | SH2 | Receptor phosphotyrosines | Additional phosphorylation, Ras and STAT signaling |
| **SHP2 (PTPN11)** | SH2 | Receptor or Gab1 phosphotyrosines | Positive regulator of Ras-ERK signaling |
| **STATs** | SH2 | Phosphotyrosines | Direct transcriptional activation |
| **IRS-1/2** | PTB (binds the receptor); phosphorylated on YXXM motifs | Insulin receptor, IGF-1R | PI3K, Grb2-SOS |
| **Gab1/2** | PH, scaffold | Grb2, receptor | PI3K, SHP2 amplification |
| **Cbl** | TKB domain | Receptor phosphotyrosines | Ubiquitination and downregulation |
| **Crk, Nck, Dok, FRS2** | SH2/PTB | Various | Cytoskeleton, FGFR signaling, and others |

#### Ras-MAPK Pathway

1. Phosphotyrosines recruit **Grb2**, which is bound constitutively to the Ras GEF **SOS** (directly or through Shc).
2. SOS is brought to the membrane, where it exchanges GDP for GTP on **Ras**.
3. Ras-GTP recruits and activates **Raf** (MAP3K), which phosphorylates and activates **MEK1/2** (MAP2K).
4. MEK phosphorylates **ERK1/2** (MAPK) on Thr and Tyr in the TEY motif.
5. ERK phosphorylates cytosolic and nuclear targets, including **RSK**, **Elk-1**, **c-Myc**, **c-Fos**, and others, regulating proliferation and differentiation.

The Ras cycle is:

$$\text{Ras-GDP} \xrightarrow{\text{SOS (GEF)}} \text{Ras-GTP} \xrightarrow{\text{NF1, p120GAP (GAPs)}} \text{Ras-GDP}$$

Oncogenic Ras mutations (G12, G13, Q61) impair GTP hydrolysis.

#### PI3K-Akt Pathway

p85 binds pYXXM motifs on the RTK, an adaptor (IRS, Gab1), or HER3. This relieves inhibition of the p110 catalytic subunit. PI3K converts PI(4,5)P₂ to PI(3,4,5)P₃, which recruits **PDK1** and **Akt** through PH domains. Akt is phosphorylated at Thr308 (PDK1) and Ser473 (mTORC2). It phosphorylates substrates including GSK3, FoxO, TSC2, and BAD, promoting growth, survival, and metabolism.

#### PLCγ Pathway

PLCγ binds phosphotyrosines through its SH2 domains and is itself phosphorylated by the receptor (for example Tyr783 in PLCγ1), which activates it. PLCγ cleaves PI(4,5)P₂ into IP₃ (releasing Ca²⁺ from the ER) and DAG (activating PKC).

#### STAT and Other Pathways

Some RTKs (EGFR, PDGFR) phosphorylate STATs directly or through Src and JAK kinases. Other routes include the **Crk-Rac/Rho** pathway (cytoskeleton, migration), **FRS2** (FGFR-specific scaffold that binds Grb2 and Shp2), and **Src** kinases that amplify signals.

#### Signal Specificity

The same pathways are used by many RTKs, yet outcomes differ. Contributing factors include:

- **Signal duration and amplitude:** in PC12 cells, EGF causes transient ERK activation and proliferation, whereas NGF causes sustained ERK activation and neuronal differentiation. The difference is linked to receptor-specific feedback and trafficking, although the detailed mechanism is multifactorial.
- **Phosphotyrosine code:** distinct sets of tyrosines recruit different adaptors.
- **Subcellular location:** signaling from endosomes can differ from plasma membrane signaling.
- **Cell context:** expression of adaptors, phosphatases, and transcription factors.
- **Receptor heterodimerization:** for example, EGFR/HER2/HER3 combinations strongly shape downstream PI3K and ERK output.

### Termination and Negative Regulation

| Mechanism | Description |
| --- | --- |
| **Protein tyrosine phosphatases (PTPs)** | PTP1B (ER-anchored, dephosphorylates internalized receptors), SHP1, SHP2 (context-dependent roles), DEP-1/PTPRJ, and receptor-type PTPs reverse phosphotyrosine marks |
| **Cbl-mediated ubiquitination** | The E3 ligase **c-Cbl** binds phosphorylated tyrosines (for example EGFR pY1045) directly or through Grb2 and attaches ubiquitin, directing receptors to lysosomes |
| **Receptor endocytosis** | Clathrin-mediated (and for EGFR at high ligand levels, clathrin-independent) internalization; recycling or lysosomal degradation sets signal duration |
| **Transcriptional feedback** | Ligand-induced expression of **Sprouty**, **Spred**, **SPRY**, **Mig6 (ERRFI1)**, **LRIG1**, and DUSPs (dual-specificity phosphatases that inactivate ERK) |
| **Kinase-mediated feedback** | ERK phosphorylates EGFR (Thr669), SOS, and Raf to reduce signaling; Akt-mTORC1-S6K phosphorylates IRS-1 on serines, reducing PI3K coupling |
| **Decoy and truncated receptors** | Soluble or kinase-deficient isoforms, such as sVEGFR1 and some FGFR splice forms, can sequester ligand or form non-signaling heterodimers |
| **Ligand shedding and sequestration** | Metalloprotease-regulated release of EGFR ligands and extracellular binding proteins (for example IGFBPs) |

```mermaid
flowchart LR
    RTK["Active RTK dimer"] --> ENDO["Endocytosis"]
    ENDO --> EE["Early endosome"]
    EE -->|"Recycling"| PM["Return to plasma membrane"]
    EE -->|"Cbl ubiquitination"| LYS["Lysosomal degradation"]
    RTK --> PTP["PTPs dephosphorylate receptor"]
    RTK --> FB["Feedback: ERK, Sprouty, Mig6, DUSP"]
    FB --> RTK
```

### Quantitative Principles

#### Ligand Binding and Dimerization

For a ligand $L$ binding two receptors $R$, a simplified two-step model is:

$$R + L \rightleftharpoons RL, \qquad RL + R \rightleftharpoons R_2L$$

where the second step is dimerization in the membrane with an effective 2D dissociation constant. Dimer formation reaches a maximum at intermediate ligand concentration for bivalent bridging ligands, and decreases at high ligand concentration because separate ligands saturate individual receptors (**bell-shaped dose-response, "prozone" effect**). Receptor-mediated dimerization (EGFR) shows more conventional saturation.

EGFR is often described as having high-affinity and low-affinity binding classes, with apparent $K_d$ values of roughly $10^{-11}$ to $10^{-9}\ M$ for the high-affinity class and $10^{-9}$ to $10^{-8}\ M$ for the low-affinity class. The origin of this heterogeneity (negative cooperativity, dimer states, or other factors) has been debated, and measured values vary by cell type and method.

#### Receptor Abundance and Response

RTK numbers per cell range from about $10^3$ to $10^6$. Cells with high EGFR expression (for example A431 cells, about $2 \times 10^6$ receptors) can generate a response with a small fraction of receptors occupied (receptor reserve).

#### Enzyme Kinetics of the Kinase Reaction

Substrate phosphorylation follows Michaelis-Menten kinetics:

$$v = \frac{V_{max}[S]}{K_m + [S]}$$

with $V_{max} = k_{cat}[E]_T$. The apparent $K_m$ for ATP in RTKs is typically in the range of tens of micromolar, whereas cellular ATP is in the millimolar range. This difference is why ATP-competitive inhibitors need high biochemical potency to inhibit the kinase in cells. (Values vary among kinases and assay conditions.)

#### Signal Amplification

Gain across a cascade is multiplicative:

$$A_{total} = g_{RTK \to Ras} \cdot g_{Ras \to Raf} \cdot g_{Raf \to MEK} \cdot g_{MEK \to ERK}$$

Sequential, multisite phosphorylation in the MAPK cascade can produce **ultrasensitive**, switch-like responses. Experiments in *Xenopus* oocytes showed that the MEK-to-ERK step approaches a Hill coefficient of about 4-5, though in many mammalian cells ERK responses are more graded because of feedback and cell variability.

#### Signal Duration and Time Constants

For an activation-deactivation cycle in which phosphorylation by kinase (rate $k_K[K]$) opposes dephosphorylation by phosphatase (rate $k_P[P]$), the steady-state fraction of phosphorylated substrate in the simplest unsaturated case is:

$$\frac{[S_p]}{[S]_T} = \frac{k_K[K]}{k_K[K] + k_P[P]}$$

When both enzymes operate near saturation, the response becomes ultrasensitive (zero-order ultrasensitivity, Goldbeter-Koshland), a mechanism that can sharpen RTK-driven decisions.

### Diagram: RTK Activation and Signaling

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 560" width="900" height="560" role="img">
<title>Receptor Tyrosine Kinases (svg_diagram)</title>
<rect width="900" height="560" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">RTK Activation and Downstream Signaling (svg_diagram)</text>
<text x="40" y="60" font-family="sans-serif" font-size="12" fill="#333333">Extracellular</text>
<rect x="30" y="150" width="840" height="30" fill="#e8e8e8" stroke="#666666" stroke-width="2" />
<text x="770" y="170" font-family="sans-serif" font-size="12" fill="#111111">Plasma membrane</text>
<circle cx="260" cy="90" r="18" fill="#ffd9a0" stroke="#8a5a00" stroke-width="2" />
<text x="260" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">L</text>
<circle cx="440" cy="90" r="18" fill="#ffd9a0" stroke="#8a5a00" stroke-width="2" />
<text x="440" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">L</text>
<rect x="235" y="115" width="50" height="95" rx="10" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="260" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RTK</text>
<rect x="415" y="115" width="50" height="95" rx="10" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="440" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">RTK</text>
<line x1="260" y1="109" x2="260" y2="113" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="440" y1="109" x2="440" y2="113" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="290" y1="165" x2="410" y2="165" stroke="#333333" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#r1)" />
<text x="350" y="155" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">dimerize</text>
<rect x="225" y="215" width="70" height="22" rx="6" fill="#ffd6d6" stroke="#a02020" stroke-width="2" />
<text x="260" y="231" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">P-Tyr</text>
<rect x="405" y="215" width="70" height="22" rx="6" fill="#ffd6d6" stroke="#a02020" stroke-width="2" />
<text x="440" y="231" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">P-Tyr</text>
<text x="350" y="260" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">trans-autophosphorylation</text>
<rect x="60" y="300" width="100" height="36" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="110" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Grb2 / SOS</text>
<rect x="190" y="300" width="100" height="36" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="240" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">p85 / PI3K</text>
<rect x="320" y="300" width="100" height="36" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="370" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PLC-gamma</text>
<rect x="450" y="300" width="100" height="36" rx="8" fill="#fff0b3" stroke="#997a00" stroke-width="2" />
<text x="500" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">STAT / Src</text>
<line x1="245" y1="240" x2="120" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="255" y1="240" x2="230" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="440" y1="240" x2="380" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="450" y1="240" x2="495" y2="298" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<rect x="60" y="375" width="100" height="34" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="110" y="397" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Ras - Raf - MEK - ERK</text>
<rect x="190" y="375" width="100" height="34" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="240" y="397" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PIP3 - Akt - mTOR</text>
<rect x="320" y="375" width="100" height="34" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="370" y="397" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">IP3 / DAG: Ca2+, PKC</text>
<rect x="450" y="375" width="100" height="34" rx="8" fill="#d9f2d9" stroke="#2f7a2f" stroke-width="2" />
<text x="500" y="397" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Gene transcription</text>
<line x1="110" y1="338" x2="110" y2="373" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="240" y1="338" x2="240" y2="373" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="370" y1="338" x2="370" y2="373" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<line x1="500" y1="338" x2="500" y2="373" stroke="#333333" stroke-width="2" marker-end="url(#r1)" />
<rect x="640" y="215" width="200" height="130" rx="10" fill="#f6f6f6" stroke="#999999" stroke-width="2" />
<text x="740" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Termination</text>
<text x="740" y="265" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PTPs (PTP1B, SHP, DEP-1)</text>
<text x="740" y="285" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cbl ubiquitination</text>
<text x="740" y="305" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Endocytosis and degradation</text>
<text x="740" y="325" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Sprouty, Mig6, DUSP feedback</text>
<line x1="478" y1="226" x2="638" y2="260" stroke="#a02020" stroke-width="2" stroke-dasharray="5 3" marker-end="url(#r1)" />
<text x="450" y="500" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Schematic: ligand-induced dimerization drives autophosphorylation, SH2/PTB docking, and four principal downstream branches</text>
</svg>

### Representative RTK Systems

| Receptor | Ligand | Key downstream outputs | Physiological roles |
| --- | --- | --- | --- |
| **EGFR** | EGF, TGF-α, HB-EGF | Ras-ERK, PI3K-Akt, PLCγ, STAT3 | Epithelial proliferation, wound healing, development |
| **Insulin receptor** | Insulin | IRS-PI3K-Akt (metabolic); Shc-Ras-ERK (mitogenic) | Glucose uptake, glycogen and lipid synthesis, growth |
| **IGF-1R** | IGF-1, IGF-2 | IRS-PI3K-Akt, Ras-ERK | Growth, survival |
| **PDGFR** | PDGF | Ras-ERK, PI3K, PLCγ | Mesenchymal proliferation, wound healing, blood vessel pericytes |
| **VEGFR2** | VEGF-A | PLCγ-PKC-ERK, PI3K-Akt, Src | Endothelial proliferation, permeability, angiogenesis |
| **FGFR** | FGFs | FRS2-Grb2-SOS-Ras-ERK, PI3K, PLCγ | Embryonic patterning, limb and skeletal development, metabolism (FGF19/21/23) |
| **Trk receptors** | Neurotrophins | Ras-ERK, PI3K, PLCγ | Neuronal survival, differentiation, synaptic plasticity |
| **Kit** | Stem cell factor | Ras-ERK, PI3K, STAT | Hematopoiesis, melanocytes, germ cells, mast cells |
| **Met** | HGF | Gab1-SHP2, Ras-ERK, PI3K | Invasion, tissue regeneration, branching morphogenesis |
| **Eph receptors** | Ephrins | Rho family GTPases | Axon guidance, cell sorting, tissue boundaries (contact-dependent) |
| **Ret** | GDNF family with GFRα | Ras-ERK, PI3K | Enteric neuron and kidney development |
| **Tie2** | Angiopoietin-1/2 | PI3K-Akt | Vascular stabilization and remodeling |

### Receptor Tyrosine Kinases in Disease

#### Cancer

RTK dysregulation occurs through several mechanisms:

| Mechanism | Examples |
| --- | --- |
| **Overexpression/gene amplification** | HER2 (ERBB2) amplification in a subset of breast and gastric cancers; EGFR amplification in glioblastoma; MET amplification |
| **Activating point mutations** | EGFR L858R and exon 19 deletions in non-small cell lung cancer (NSCLC); Kit D816V in systemic mastocytosis and some GISTs; Kit and PDGFRA mutations in gastrointestinal stromal tumors (GIST); Ret mutations in multiple endocrine neoplasia type 2 (MEN2) |
| **Internal tandem duplications** | Flt3-ITD in acute myeloid leukemia |
| **Gene fusions** | ALK fusions (EML4-ALK) in NSCLC; RET fusions in thyroid and lung cancers; NTRK fusions (TRK fusion cancers); FGFR fusions |
| **Autocrine loops** | TGF-α/EGFR, PDGF/PDGFR in some tumors |
| **Ectodomain variants** | EGFRvIII (deletion of exons 2-7) is a ligand-independent variant in glioblastoma |

#### Targeted Therapies

| Class | Examples | Mechanism |
| --- | --- | --- |
| **Small-molecule tyrosine kinase inhibitors (TKIs)** | Gefitinib, erlotinib, afatinib, osimertinib (EGFR); lapatinib, tucatinib (HER2); crizotinib, alectinib, lorlatinib (ALK); imatinib (Kit, PDGFR, and Abl); sunitinib, sorafenib, axitinib (multi-target, including VEGFR); larotrectinib, entrectinib (TRK); selpercatinib (RET); capmatinib (MET); erdafitinib (FGFR) | ATP-competitive inhibition of the kinase domain (type I, type I½, type II, or covalent) |
| **Monoclonal antibodies** | Trastuzumab, pertuzumab (HER2); cetuximab, panitumumab (EGFR); bevacizumab (VEGF ligand); ramucirumab (VEGFR2) | Block ligand binding or dimerization, induce antibody-dependent cellular cytotoxicity, or neutralize ligand |
| **Antibody-drug conjugates** | Trastuzumab emtansine, trastuzumab deruxtecan | Deliver cytotoxic payload to receptor-expressing cells |
| **Ligand traps** | Aflibercept (VEGF) | Soluble receptor fusion that sequesters ligand |

#### Mechanisms of Drug Resistance

- **Gatekeeper mutations:** EGFR T790M reduces binding of first-generation inhibitors. Third-generation covalent inhibitors (osimertinib) target T790M and bind Cys797, and the C797S mutation can then confer resistance.
- **Bypass pathway activation:** MET amplification or HER3 signaling can sustain PI3K and ERK signaling despite EGFR inhibition.
- **Histologic transformation** (for example NSCLC to small cell lung cancer).
- **Downstream mutations** in KRAS, BRAF, or PIK3CA.
- **Feedback relief:** inhibiting one node can derepress upstream receptors (for example RAF/MEK inhibition relieving ERK feedback on EGFR).

#### Other Diseases

- **Diabetes and insulin resistance:** reduced IR-IRS-PI3K-Akt signaling. Rare insulin receptor mutations cause severe insulin resistance syndromes (for example Donohue syndrome, Rabson-Mendenhall syndrome).
- **Skeletal dysplasias:** gain-of-function FGFR3 mutations cause achondroplasia (G380R is the most common), hypochondroplasia, and thanatophoric dysplasia. FGFR1, FGFR2, and FGFR3 mutations cause craniosynostosis syndromes (for example Apert, Crouzon).
- **Vascular disease:** VEGF-driven neovascularization in wet age-related macular degeneration is treated with anti-VEGF agents. VEGFR and Tie2 mutations are linked to vascular malformations.
- **Hirschsprung disease and MEN2:** loss-of-function (Hirschsprung) and gain-of-function (MEN2A/2B) RET mutations show how the same gene can cause different disorders.
- **RASopathies:** germline mutations in genes of the Ras-MAPK pathway (PTPN11, SOS1, KRAS, BRAF, and others) cause Noonan syndrome and related developmental disorders.
- **Neurological disease:** altered BDNF-TrkB signaling is implicated in depression and neurodegeneration. [Inference] The causal contribution remains under investigation.
- **Infection:** some viruses and bacteria use RTKs as entry factors or manipulate RTK signaling (for example Axl and TAM receptors have been proposed as entry cofactors for some viruses, with debated physiological relevance).

### Experimental Methods

| Method | Measures | Principle |
| --- | --- | --- |
| **Anti-phosphotyrosine immunoblotting (for example 4G10, PY99)** | Global RTK and substrate phosphorylation | Antibodies recognize phosphotyrosine regardless of context |
| **Site-specific phospho-antibodies** | Individual receptor sites (for example pY1068 EGFR) | Distinguish activation-loop and docking-site phosphorylation |
| **Immunoprecipitation and co-immunoprecipitation** | Receptor-adaptor complexes | Pull down receptor and probe for SH2 and PTB partners |
| **Phospho-RTK arrays and mass spectrometry phosphoproteomics** | Systems-level phosphorylation | Antibody arrays or enrichment of phosphopeptides (pTyr antibody, IMAC, TiO₂) |
| **In vitro kinase assays** | Catalytic activity and inhibitor potency ($IC_{50}$) | Radiolabeled ATP (³²P, ³³P), ADP-Glo, TR-FRET, or fluorescence readouts |
| **FRET/BRET and single-molecule imaging** | Dimerization and conformational change in live cells | Energy transfer or fluorescence correlation, single-particle tracking |
| **Crystallography and cryo-EM** | Structures of ectodomain-ligand complexes and kinase domains | Mechanism of activation, inhibitor binding, and autoinhibition |
| **Biosensors (ERK-KTR, EKAR FRET)** | Real-time ERK activity in single cells | Kinase translocation reporters or FRET-based sensors |
| **Reporter gene assays (SRE, AP-1, STAT)** | Transcriptional output | Luciferase downstream of pathway-responsive elements |
| **Cell proliferation and survival assays** | Functional response | Growth-factor dependent cell lines such as Ba/F3 |
| **Pharmacological tools** | Pathway dissection | TKIs (gefitinib, imatinib), PI3K inhibitors (alpelisib), MEK inhibitors (trametinib), and neutralizing antibodies |
| **CRISPR screens and deep mutational scanning** | Variant effects and dependencies | Systematic perturbation of receptors and pathway genes |

#### Example: Dose-Response of an RTK Inhibitor

The following Python script fits a four-parameter logistic model to simulated inhibition data for an RTK inhibitor and estimates an $IC_{50}$. It also applies the Cheng-Prusoff relationship to convert an $IC_{50}$ to $K_i$ for an ATP-competitive inhibitor. Parameter values are illustrative.

**Example**

```python
import numpy as np
from scipy.optimize import curve_fit

rng = np.random.default_rng(seed=11)

def inhibition(logc, top, bottom, logic50, hill):
    # Percent kinase activity remaining at inhibitor concentration 10**logc (M)
    return bottom + (top - bottom) / (1 + 10 ** ((logc - logic50) * hill))

# Inhibitor concentrations from 0.1 nM to 10 uM (log10 M)
logc = np.linspace(-10, -5, 11)

# True (illustrative) parameters
true = dict(top=100.0, bottom=2.0, logic50=-8.0, hill=1.0)
y = inhibition(logc, **true) + rng.normal(0, 3, size=logc.size)

popt, _ = curve_fit(inhibition, logc, y, p0=[100, 0, -8, 1])
top, bottom, logic50, hill = popt
IC50 = 10 ** logic50
print(f"IC50  = {IC50 * 1e9:.1f} nM (pIC50 = {-logic50:.2f})")
print(f"Hill  = {hill:.2f}")

# Cheng-Prusoff for an ATP-competitive inhibitor
ATP = 100e-6      # M, assay ATP concentration (illustrative)
Km_ATP = 20e-6    # M, kinase Km for ATP (illustrative)
Ki = IC50 / (1 + ATP / Km_ATP)
print(f"Ki    = {Ki * 1e9:.2f} nM")

# Effect of cellular ATP (1 mM) on apparent IC50 for the same Ki
ATP_cell = 1e-3
IC50_cell = Ki * (1 + ATP_cell / Km_ATP)
print(f"Predicted IC50 at 1 mM ATP = {IC50_cell * 1e9:.1f} nM")
```

**Output**

Exact values vary with the random noise and library version. A typical run is close to:

```text
IC50  = ~10 nM (pIC50 = ~8.0)
Hill  = ~1.0
Ki    = ~1.7 nM
Predicted IC50 at 1 mM ATP = ~85 nM
```

The $K_i$ follows from $IC_{50}/(1 + [ATP]/K_m) = 10/(1 + 5) \approx 1.7$ nM. At 1 mM ATP, the predicted $IC_{50}$ rises to $K_i(1 + 50) \approx 85$ nM, which illustrates why ATP-competitive inhibitors lose apparent potency in cells compared with low-ATP biochemical assays. The model assumes simple competitive, reversible binding.

### Evolutionary and Comparative Notes

- **Metazoan origin:** RTKs appear in choanoflagellates (the closest unicellular relatives of animals), which have a large and diverse set of tyrosine kinases. This suggests that tyrosine kinase signaling expanded with the origin of multicellularity. [Inference] Some choanoflagellate RTKs may have functions in environmental sensing rather than intercellular signaling.
- **Invertebrate models:** *Drosophila* Sevenless (R7 photoreceptor induction through Bride of Sevenless), Torso, and DER (EGFR) pathways were instrumental in elucidating the Ras-MAPK cascade. In *C. elegans*, LET-23 (EGFR) signaling controls vulval induction.
- **Plants and yeast:** classical RTKs are absent in plants and yeast. Plants use receptor-like serine/threonine kinases, and tyrosine phosphorylation in plants occurs through dual-specificity kinases and other mechanisms.

### Common Misconceptions

- **"All RTKs are activated by simple dimerization."** Several, including the insulin receptor, are preformed dimers activated by conformational change, and Eph receptors rely on higher-order clustering.
- **"Dimerization alone activates the kinase."** Activation also requires correct orientation of the kinase domains (for example the EGFR asymmetric dimer), and often release from autoinhibition.
- **"RTK signaling is a linear pathway."** It is a branched, cross-regulated network with extensive feedback and cross-talk with GPCR, integrin, and cytokine receptor signaling.
- **"Pseudokinases are inert."** HER3, PTK7, and others signal allosterically or as scaffolds even with little catalytic activity.
- **"Signaling happens only at the plasma membrane."** Internalized receptors can continue to signal from endosomes, and trafficking influences the outcome.
- **"Tyrosine phosphorylation is rare."** Tyrosine phosphorylation is a small fraction (roughly 0.05% to 1%, depending on the method and system) of total protein phosphorylation relative to serine and threonine, yet it is a major regulator of signaling.
- **"Inhibiting the RTK always stops tumor growth."** Resistance through bypass pathways, secondary mutations, and downstream alterations is common.

**Conclusion**

Receptor tyrosine kinases are single-pass membrane receptors that couple ligand binding to intrinsic tyrosine kinase activity. Ligand-induced dimerization or rearrangement of preformed dimers promotes trans-autophosphorylation, creating phosphotyrosine docking sites for SH2 and PTB domain proteins such as Grb2, Shc, PLCγ, p85, and IRS. These interactions drive the Ras-MAPK, PI3K-Akt, PLCγ, and STAT pathways, which regulate growth, survival, differentiation, migration, and metabolism. Signal specificity comes from the phosphotyrosine code, signal duration, subcellular location, and cell context, and signals are terminated by phosphatases, Cbl-dependent ubiquitination, endocytosis, and feedback inhibitors. Because activating mutations, amplifications, and fusions of RTKs are central drivers of cancer, and loss of signaling causes developmental and metabolic disease, RTKs are among the most successfully targeted protein families, with kinase inhibitors, antibodies, and antibody-drug conjugates in widespread clinical use.

**Related Topics**

- Ras GTPase and the MAPK/ERK cascade
- PI3K-Akt-mTOR signaling
- Phospholipase Cγ and calcium signaling
- SH2 and PTB domain structure and specificity
- Protein tyrosine phosphatases (PTP1B, SHP2)
- Insulin receptor signaling and glucose homeostasis
- Growth factor receptor endocytosis and trafficking
- Cbl-mediated ubiquitination and receptor degradation
- JAK-STAT and cytokine receptor signaling
- Kinase inhibitor design, resistance, and precision oncology
- Eph-ephrin bidirectional signaling and axon guidance
- Angiogenesis and VEGF signaling
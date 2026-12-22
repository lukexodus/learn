## Wnt, Notch and Hedgehog Pathways


### Overview

Wnt, Notch, and Hedgehog (Hh) are three evolutionarily conserved signaling pathways that pattern embryos, maintain adult stem cell niches, and control tissue homeostasis. All three were first identified through *Drosophila* genetics (*wingless*, *Notch*, *hedgehog*) and mammalian tumor virus integration studies (*Int-1*, which together with *wingless* gave the name Wnt). Each pathway uses a distinct receptor architecture and mode of signal delivery, but they share design principles:

- Ligands and receptors undergo extensive post-translational processing (lipidation, glycosylation, proteolysis) that is required for signaling.
- Target genes are held in a default repressed state by DNA-bound transcription factors, and signaling converts these factors into activators.
- Signal output is tuned by feedback loops, regulated proteolysis, and receptor turnover.
- Deregulation causes congenital malformations and cancer, so each pathway is a drug target.

**Key Points**

- **Wnt:** secreted, lipid-modified WNT proteins bind Frizzled (FZD) receptors and LRP5/6 co-receptors. In the canonical branch, this inhibits the AXIN/APC/GSK3/CK1α destruction complex and stabilizes β-catenin, which partners with TCF/LEF transcription factors. Non-canonical branches signal through small GTPases and Ca²⁺ and control cell polarity and movement.
- **Notch:** a juxtacrine pathway. A DSL ligand (DLL or JAG) on one cell binds a NOTCH receptor on a neighbor. Ligand endocytosis generates a pulling force that exposes cleavage sites. ADAM10 and γ-secretase release the Notch intracellular domain (NICD), which converts the CSL (RBPJ) repressor complex into an activator. There is no enzymatic amplification, so signal strength tracks receptor and ligand dosage.
- **Hedgehog:** HH ligands carry cholesterol and palmitate and act as long-range morphogens. HH binds Patched (PTCH1), which relieves PTCH1's inhibition of Smoothened (SMO). In vertebrates this occurs at the primary cilium and converts GLI transcription factors from repressor to activator forms.
- Wnt and Hh receptors (FZD and SMO) are both Class F G protein-coupled receptor (GPCR)-like proteins. Both pathways use GSK3, CK1, and the E3 ligase adaptor β-TrCP to control the stability or processing of their transcription effectors.
- Gain-of-function mutations drive tumors (for example, *APC* or *CTNNB1* in colorectal and liver cancer, *NOTCH1* in T-cell acute lymphoblastic leukemia, *PTCH1* or *SMO* in basal cell carcinoma and medulloblastoma). Loss-of-function mutations cause developmental syndromes (for example, Alagille syndrome from *JAG1*, holoprosencephaly from *SHH*).
- Approved drugs include SMO inhibitors (vismodegib, sonidegib, glasdegib), a γ-secretase inhibitor (nirogacestat), a DLL3-directed T-cell engager (tarlatamab), and an anti-sclerostin antibody (romosozumab) that acts by relieving Wnt antagonism. Approval status changes, so verify current labeling.

### Comparison of the Three Pathways

| Feature | Wnt (canonical) | Notch | Hedgehog |
| --- | --- | --- | --- |
| Ligand | WNT1–WNT16 (19 human genes) | DLL1, DLL3, DLL4, JAG1, JAG2 (membrane-bound) | SHH, IHH, DHH |
| Ligand modification | Palmitoleoylation by PORCN | O-fucosylation, O-glucosylation, Fringe elongation of the receptor; ubiquitination of the ligand | C-terminal cholesterol (autoprocessing); N-terminal palmitoylation by HHAT |
| Receptor | FZD1–10 plus LRP5/6 | NOTCH1–4 | PTCH1 (receptor), SMO (transducer) |
| Delivery | Short to intermediate range, with lipoprotein particles, exosomes, cytonemes, and glypicans | Cell-contact dependent (juxtacrine) | Long range (hundreds of µm), via lipoproteins, cytonemes, exovesicles, glypicans |
| Key intracellular event | Inhibition of β-catenin degradation | Proteolytic release of NICD | GLI processing and activation, controlled at the cilium |
| Nuclear effector | β-catenin with TCF/LEF | NICD with CSL (RBPJ) and MAML | GLI1, GLI2, GLI3 |
| Default state of target genes | TCF/LEF with TLE/Groucho repress | CSL with corepressors (SMRT/NCoR, SPEN, KDM5A, HDACs) repress | GLI3 and GLI2 repressor forms repress |
| Typical target genes | *AXIN2*, *LGR5*, *NKD1*, *SP5* | *HES1*, *HEY1*, *NRARP*, *DTX1* | *GLI1*, *PTCH1*, *HHIP* |
| Signal amplification | Yes (stabilized β-catenin accumulates) | No (one receptor yields one NICD) | Yes (GLI activation with positive feedback through *GLI1*) |
| Archetypal developmental role | Axis formation, stem cell self-renewal | Lateral inhibition, binary fate decisions, boundaries | Morphogen patterning (neural tube, limb) |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 500" width="100%" role="img" aria-label="Active states of the Wnt, Notch and Hedgehog pathways (svg_diagram)">
<title>Active States of the Wnt, Notch and Hedgehog Pathways (svg_diagram)</title>
<rect width="960" height="500" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-family="sans-serif" font-size="17" font-weight="bold" fill="#111111">Active States of the Wnt, Notch and Hedgehog Pathways (svg_diagram)</text>
<rect x="140" y="44" width="250" height="40" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="265" y="69" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Wnt (canonical)</text>
<rect x="400" y="44" width="250" height="40" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="525" y="69" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Notch</text>
<rect x="660" y="44" width="250" height="40" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="785" y="69" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Hedgehog</text>
<text x="75" y="128" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Ligand</text>
<text x="75" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Receptor step</text>
<text x="75" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Transducer</text>
<text x="75" y="344" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Nuclear effector</text>
<text x="75" y="416" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Target genes</text>
<rect x="140" y="100" width="250" height="48" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="265" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">WNT (lipidated by PORCN)</text>
<text x="265" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">+ R-spondin / LGR4-6 boost</text>
<rect x="400" y="100" width="250" height="48" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="525" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">DSL ligand on neighboring cell</text>
<text x="525" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(DLL1/3/4, JAG1/2)</text>
<rect x="660" y="100" width="250" height="48" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="785" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">HH (cholesterol + palmitate)</text>
<text x="785" y="136" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">released by DISP1 / SCUBE2</text>
<rect x="140" y="172" width="250" height="48" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="265" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">FZD + LRP5/6 signalosome</text>
<text x="265" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">recruits DVL and AXIN</text>
<rect x="400" y="172" width="250" height="48" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="525" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Pulling force exposes S2 site;</text>
<text x="525" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ADAM10 then gamma-secretase cuts</text>
<rect x="660" y="172" width="250" height="48" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="785" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">HH binds PTCH1 (+ CDON/BOC/GAS1);</text>
<text x="785" y="208" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PTCH1 leaves cilium, SMO activated</text>
<rect x="140" y="244" width="250" height="48" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="265" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Destruction complex inhibited;</text>
<text x="265" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">beta-catenin stabilized</text>
<rect x="400" y="244" width="250" height="48" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="525" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">NICD released from membrane</text>
<text x="525" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">and imported into the nucleus</text>
<rect x="660" y="244" width="250" height="48" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="785" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PKA activity falls; SUFU-GLI dissociates;</text>
<text x="785" y="280" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">GLI repressor lost, GLI activator made</text>
<rect x="140" y="316" width="250" height="48" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="265" y="336" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">beta-catenin + TCF/LEF</text>
<text x="265" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(+ BCL9, PYGO, CBP/p300)</text>
<rect x="400" y="316" width="250" height="48" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="525" y="336" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">NICD + CSL (RBPJ) + MAML</text>
<text x="525" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(+ p300)</text>
<rect x="660" y="316" width="250" height="48" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="785" y="336" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">GLI activators (mainly GLI2)</text>
<text x="785" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">bound to GLI sites in DNA</text>
<rect x="140" y="388" width="250" height="48" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="265" y="408" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">AXIN2, LGR5, NKD1, SP5</text>
<text x="265" y="424" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(context dependent)</text>
<rect x="400" y="388" width="250" height="48" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="525" y="408" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">HES1, HEY1, NRARP, DTX1</text>
<text x="525" y="424" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(context dependent)</text>
<rect x="660" y="388" width="250" height="48" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="785" y="408" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">GLI1, PTCH1, HHIP</text>
<text x="785" y="424" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(feedback and cell-type targets)</text>
<line x1="265" y1="148" x2="265" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="525" y1="148" x2="525" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="785" y1="148" x2="785" y2="172" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="265" y1="220" x2="265" y2="244" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="525" y1="220" x2="525" y2="244" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="785" y1="220" x2="785" y2="244" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="265" y1="292" x2="265" y2="316" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="525" y1="292" x2="525" y2="316" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="785" y1="292" x2="785" y2="316" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="265" y1="364" x2="265" y2="388" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="525" y1="364" x2="525" y2="388" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<line x1="785" y1="364" x2="785" y2="388" stroke="#333333" stroke-width="2" marker-end="url(#arw)" />
<text x="480" y="466" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Schematic of the signal-ON state for each pathway. Components, stoichiometry and target genes vary by cell type.</text>
<text x="480" y="484" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Wnt shown is the canonical beta-catenin branch only.</text>
</svg>

### Wnt Pathway

#### Components

| Category | Examples | Role |
| --- | --- | --- |
| Ligands | WNT1, WNT2, WNT3, WNT3A, WNT5A, WNT7A, WNT11 | Secreted glycoproteins, about 40 kDa, with a conserved set of cysteines and a palmitoleate lipid |
| Maturation and secretion | PORCN (O-acyltransferase in the endoplasmic reticulum), WLS (Wntless, also called Evi or GPR177), TMED5 | PORCN attaches palmitoleate to a conserved serine (Ser209 in WNT3A). WLS escorts lipidated WNTs to the cell surface |
| Receptors and co-receptors | FZD1–10 (Class F GPCR-like proteins with an extracellular cysteine-rich domain, CRD); LRP5, LRP6 (canonical); ROR1, ROR2, RYK, PTK7 (non-canonical) | WNT binds the FZD CRD, and the lipid inserts into a groove of the CRD |
| Extracellular modulators | sFRPs, WIF1 (bind WNT); DKK1–4 (bind LRP5/6 and KREMEN); sclerostin (SOST, binds LRP5/6); NOTUM (deacylase that removes the lipid); RSPO1–4 with LGR4–6; Norrin (activates FZD4 with TSPAN12); glypicans | Shape the range and strength of signaling |
| Cytoplasmic transducers | DVL1–3 (Dishevelled), AXIN1/2, APC, GSK3α/β, CK1α/γ, β-catenin (*CTNNB1*), β-TrCP | The destruction complex and its regulators |
| Receptor turnover | ZNRF3 and RNF43 (membrane E3 ligases that ubiquitinate FZD and LRP6) | R-spondin–LGR binding sequesters them and increases surface FZD |
| Nuclear effectors | TCF7 (TCF1), TCF7L1 (TCF3), TCF7L2 (TCF4), LEF1; BCL9/BCL9L, PYGO1/2; CBP/p300; TLE/Groucho | HMG-box transcription factors and their cofactors |

#### Canonical Pathway: Signal OFF

In the absence of WNT, a cytoplasmic destruction complex captures β-catenin:

1. Scaffold proteins AXIN and APC bring β-catenin together with the kinases CK1α and GSK3.
2. CK1α phosphorylates β-catenin at Ser45, which primes sequential GSK3 phosphorylation at Thr41, Ser37, and Ser33.
3. The phosphodegron (pSer33/pSer37) is recognized by the F-box protein β-TrCP, part of an SCF E3 ubiquitin ligase.
4. Polyubiquitinated β-catenin is degraded by the proteasome, keeping the cytoplasmic pool low.
5. In the nucleus, TCF/LEF proteins bind Wnt-responsive elements and recruit TLE/Groucho corepressors and histone deacetylases.

#### Canonical Pathway: Signal ON

1. WNT binds the FZD CRD and LRP5/6, forming a ternary complex.
2. DVL is recruited to FZD through its DEP domain and polymerizes through its DIX domain, creating a "signalosome" that clusters receptors.
3. LRP6 tails are phosphorylated at PPPSPxS motifs by CK1γ and GSK3. These phosphorylated motifs recruit AXIN.
4. AXIN is pulled to the membrane, and the destruction complex is inhibited. The precise mechanism is still debated. Proposed contributions include direct inhibition of GSK3 by phosphorylated LRP6 motifs, AXIN sequestration and degradation, and saturation of the ubiquitination step so that phosphorylated β-catenin is no longer efficiently degraded.
5. Newly synthesized β-catenin accumulates and enters the nucleus.
6. Nuclear β-catenin displaces TLE/Groucho from TCF/LEF and recruits BCL9–PYGO, CBP/p300, and chromatin-modifying coactivators, driving transcription of target genes (*AXIN2* as a negative-feedback gene, *LGR5*, *NKD1*, *SP5*; *MYC* and *CCND1* in some contexts).

```mermaid
flowchart TD
    subgraph OFF["Wnt OFF"]
        A1["AXIN / APC / GSK3 / CK1a destruction complex"] -->|"phosphorylates beta-catenin: S45, T41, S37, S33"| A2["beta-TrCP recognizes phosphodegron, ubiquitination"]
        A2 --> A3["Proteasomal degradation"]
        A4["TCF/LEF + TLE/Groucho on DNA"] -.-> A5["Target genes repressed"]
    end
    subgraph ON["Wnt ON"]
        B1["WNT binds FZD + LRP5/6"] --> B2["DVL polymerization, LRP6 phosphorylation (CK1g, GSK3)"]
        B2 --> B3["AXIN recruited to membrane, destruction complex inhibited"]
        B3 --> B4["beta-catenin accumulates, enters nucleus"]
        B4 --> B5["TCF/LEF + beta-catenin + BCL9 + PYGO + CBP/p300"]
        B5 --> B6["AXIN2, LGR5, NKD1 transcription"]
        B6 -.->|"AXIN2 feedback"| B3
    end
    RSPO["R-spondin + LGR4-6"] -->|"blocks ZNRF3/RNF43"| B1
    DKK["DKK1 or sclerostin"] -.->|"blocks LRP5/6"| B1
```

#### Non-Canonical Pathways

| Branch | Receptors | Effectors | Main outputs |
| --- | --- | --- | --- |
| Planar cell polarity (PCP) | FZD, DVL, VANGL, PRICKLE, CELSR (Flamingo), Diego/ANKRD6; WNT5A/WNT11 with ROR2, PTK7 | DAAM1 → RhoA → ROCK; Rac → JNK | Tissue polarity, convergent extension, ciliary orientation |
| Wnt/Ca²⁺ | FZD, ROR2, G proteins | PLC → IP₃ → Ca²⁺ release → CaMKII, calcineurin → NFAT, PKC | Cell adhesion, migration, dorsoventral patterning in some species |
| Other | ROR2, RYK | Various kinases, Src family | Axon guidance, cell migration |

Non-canonical branches can antagonize or modulate canonical signaling depending on the receptor context (for example, WNT5A–ROR2 can inhibit β-catenin transcription in some cells and enhance it in others).

#### β-Catenin Beyond Transcription

β-catenin also binds the cytoplasmic tail of cadherins, linking adherens junctions to the actin cytoskeleton through α-catenin. The junctional pool is mostly separate from the transcriptionally active pool, and regulation of the two is coordinated in epithelial-to-mesenchymal transition.

#### Physiological Roles

- **Embryonic axis and gastrulation:** maternal Wnt/β-catenin signaling specifies the dorsal side of *Xenopus* embryos, and WNT3 in the mouse posterior epiblast is required for primitive streak formation.
- **Stem cell maintenance:** intestinal crypt stem cells (LGR5-positive) depend on Wnt and R-spondin. Hair follicle and mammary stem cells also depend on Wnt.
- **Bone:** LRP5/6 signaling promotes osteoblast function. Sclerostin, made by osteocytes, restrains bone formation.
- **Organogenesis:** limb, kidney, neural crest, and neural tube patterning, with the roof plate acting as a source of WNT1 and WNT3A.
- **Polarity and morphogenesis:** PCP controls hair-cell orientation in the inner ear and convergent extension of the neural plate.

#### Wnt-Related Diseases

| Condition | Gene or mechanism | Notes |
| --- | --- | --- |
| Familial adenomatous polyposis; most sporadic colorectal cancers | Loss-of-function *APC* | Truncated APC retains partial function, so β-catenin signaling is elevated but kept within a tolerable range |
| Hepatocellular carcinoma, endometrial, other cancers | Activating *CTNNB1* mutations (often exon 3, affecting Ser33/37, Thr41, Ser45) | Stabilized β-catenin escapes degradation |
| Subsets of colorectal and other tumors | *RNF43*/*ZNRF3* inactivation; *RSPO2*/*RSPO3* fusions (for example, *PTPRK–RSPO3*) | Increased surface FZD, ligand-dependent hypersensitivity |
| Osteoporosis-pseudoglioma syndrome | Loss-of-function *LRP5* | Low bone mass and eye vascular defects |
| High bone mass phenotypes | Gain-of-function *LRP5*; loss of *SOST* (sclerosteosis, van Buchem disease) | Excess bone |
| Familial exudative vitreoretinopathy | *FZD4*, *LRP5*, *NDP* (Norrin), *TSPAN12* | Defective retinal angiogenesis |
| Tetra-amelia syndrome | Loss-of-function *WNT3* | Limb absence |
| Type 2 diabetes risk | Common variants in *TCF7L2* | Association with impaired insulin secretion; mechanism is under study |

#### Therapeutic Targeting of Wnt

| Approach | Example | Status and notes |
| --- | --- | --- |
| Neutralize an antagonist | Romosozumab (anti-sclerostin) | Approved for osteoporosis in certain high-risk patients; carries a cardiovascular safety warning in labeling |
| Inhibit WNT secretion | PORCN inhibitors (WNT974/LGK974, ETC-159, RXC004) | Investigational; useful mainly in ligand-dependent tumors (for example, *RNF43*-mutant or RSPO-fusion tumors) |
| Stabilize AXIN | Tankyrase inhibitors (XAV939, G007-LK) | Mostly preclinical; intestinal toxicity is a concern |
| Block receptors or ligands | Anti-FZD antibody (vantictumab), FZD8-Fc decoy (ipafricept), anti-RSPO3 antibody | Investigational; bone-related adverse effects reported |
| Block downstream complexes | β-catenin–TCF or CBP inhibitors | Early-stage or preclinical |

Wnt signaling is difficult to inhibit selectively because it is needed for intestinal and bone homeostasis, and most colorectal tumors carry mutations downstream of the receptor.

### Notch Pathway

#### Components

| Category | Examples | Role |
| --- | --- | --- |
| Receptors | NOTCH1–NOTCH4 | Single-pass transmembrane proteins. Extracellular domain: 29–36 EGF-like repeats, then a negative regulatory region (NRR: three LIN12-Notch repeats plus a heterodimerization domain, HD). Intracellular domain: RAM, ankyrin repeats, transactivation domain, PEST sequence |
| Ligands (DSL family) | DLL1, DLL3, DLL4, JAG1, JAG2 | Single-pass transmembrane ligands. DLL3 localizes mainly in the Golgi and acts largely as a cis-inhibitor |
| Receptor modification | POFUT1 (O-fucose), POGLUT1 (O-glucose), Fringe family (LFNG, MFNG, RFNG; extend O-fucose with N-acetylglucosamine), EOGT | Glycans on EGF repeats tune ligand binding. Fringe enhances DLL signaling and reduces JAG signaling in many contexts |
| Processing proteases | Furin (S1), ADAM10 (S2, ligand-induced), γ-secretase complex (S3: presenilin 1/2, nicastrin, APH-1, PEN-2) | Sequential cleavages that release NICD |
| Ligand activation | MIB1, MIB2, Neuralized (E3 ubiquitin ligases), epsins | Ubiquitination and endocytosis of ligand generate a pulling force |
| Nuclear effectors | CSL (RBPJ), MAML1–3, p300/CBP; corepressors SMRT/NCoR, SPEN (SHARP), KDM5A, CtBP, HDACs | Transcription switch |
| Turnover | CDK8 (phosphorylates NICD PEST), FBXW7 (SCF E3 ligase), NUMB, ITCH, CBL | Terminate signal |

#### Mechanism

1. **Biosynthesis.** The Notch precursor is cleaved by furin (S1) in the Golgi, yielding a non-covalently associated heterodimer held together by the HD domain and calcium. O-glycosylation of EGF repeats controls ligand binding.
2. **Ligand binding.** EGF repeats 11–12 of Notch bind the DSL domain of a ligand on an adjacent cell.
3. **Ligand activation and pulling force.** MIB1 or Neuralized ubiquitinates the ligand's intracellular domain, and epsin-dependent endocytosis in the sending cell generates mechanical force that pulls on the receptor.
4. **S2 cleavage.** The force unfolds the NRR, exposing the S2 site, which is cleaved by ADAM10, creating the membrane-tethered NEXT fragment.
5. **S3 cleavage.** γ-secretase cleaves NEXT within the membrane, releasing NICD.
6. **Transcription.** NICD enters the nucleus and binds CSL. NICD recruits MAML and p300/CBP and displaces corepressors, switching CSL from a repressor to an activator. Targets include *HES1*, *HES5*, *HEY1*, *HEY2*, *NRARP*, *DTX1*, *MYC*, and *PTCRA*.
7. **Termination.** CDK8 phosphorylates the NICD PEST region, and FBXW7 targets NICD for proteasomal degradation, so NICD has a short half-life.

```mermaid
flowchart TD
    A["Sender cell: DSL ligand (DLL1/4, JAG1/2)"] -->|"binds EGF repeats 11-12"| B["Receiver cell: NOTCH heterodimer (furin S1 cleaved)"]
    A -->|"MIB1 or Neuralized ubiquitination, epsin-dependent endocytosis"| C["Mechanical pulling force"]
    C --> D["NRR unfolds, S2 site exposed"]
    D -->|"ADAM10"| E["NEXT (membrane-tethered)"]
    E -->|"gamma-secretase: PSEN, NCSTN, APH1, PEN2"| F["NICD released"]
    F --> G["Nuclear import"]
    G --> H["NICD + CSL (RBPJ) + MAML, p300 recruited, corepressors displaced"]
    H --> I["HES1, HEY1, NRARP, MYC transcription"]
    F -.->|"CDK8 phosphorylates PEST, FBXW7 ubiquitinates"| J["NICD degraded"]
```

Because each activated receptor yields exactly one NICD, signal strength depends on receptor and ligand dosage, and haploinsufficiency of Notch pathway genes often produces phenotypes (for example, Alagille syndrome from *JAG1* heterozygosity).

#### Signaling Modes

| Mode | Description | Example |
| --- | --- | --- |
| Lateral inhibition | A cell with slightly more ligand activates Notch in neighbors, which downregulate their own ligand and adopt the opposite fate | Neuroblast selection in the neuroectoderm; hair cell and supporting cell mosaic in the inner ear |
| Lateral induction | Ligand (often JAG1) induces more ligand expression in neighbors, spreading the signal | Boundary and sensory patch formation |
| Cis-inhibition | A ligand and receptor in the same cell inhibit each other | Sharpens fate decisions, with DLL3 acting mainly this way |
| Asymmetric cell division | NUMB segregates to one daughter and inhibits Notch there | Neural stem cell and sensory organ precursor divisions |
| Boundary formation | Fringe restricts which ligand can activate Notch in a domain | *Drosophila* wing margin; vertebrate somite boundaries |
| Oscillatory signaling | Delayed negative feedback in *HES7* and *LFNG* creates oscillations | Somitogenesis clock (about 2 hours per somite in mouse) |

#### Physiological Roles

- **Neurogenesis:** Notch maintains neural progenitors, and lateral inhibition selects cells that become neurons.
- **Somitogenesis:** Notch oscillations in the presomitic mesoderm generate segmentation.
- **Vasculature:** VEGF induces DLL4 in tip cells, which activates Notch in neighboring stalk cells, lowering VEGFR2 signaling and restraining tip-cell behavior. JAG1 antagonizes DLL4 effects.
- **Hematopoiesis and immunity:** NOTCH1 with DLL4 in the thymus drives T-cell lineage commitment. NOTCH2 supports marginal zone B-cell development.
- **Intestine:** Notch maintains progenitors and favors absorptive over secretory fates. Notch inhibition causes goblet cell metaplasia.
- **Heart and bile ducts:** Notch signaling shapes valve development, outflow tract formation, and intrahepatic bile duct morphogenesis.

#### Notch-Related Diseases

| Condition | Gene or mechanism | Notes |
| --- | --- | --- |
| T-cell acute lymphoblastic leukemia (T-ALL) | Activating *NOTCH1* mutations (HD domain and PEST-truncating); *FBXW7* loss | NOTCH1 mutations occur in more than half of cases. Reported frequencies vary by cohort |
| Chronic lymphocytic leukemia, mantle cell lymphoma | *NOTCH1* PEST mutations | Stabilize NICD |
| Splenic marginal zone lymphoma | *NOTCH2* mutations | Subset of cases |
| Squamous cell carcinoma (skin, head and neck) | Loss-of-function *NOTCH1* | Notch acts as a tumor suppressor in this setting |
| CADASIL | *NOTCH3* cysteine-altering mutations in EGF repeats | Small-vessel disease with stroke, migraine, and dementia; NOTCH3 ectodomain aggregates around vascular smooth muscle |
| Alagille syndrome | *JAG1* (more than 90% of cases), *NOTCH2* | Bile duct paucity, cardiac, vertebral, ocular, and facial features |
| Spondylocostal dysostosis | *DLL3*, *HES7*, *LFNG*, *MESP2* | Segmentation defects |
| Hajdu–Cheney syndrome | *NOTCH2* truncations removing the PEST domain | Acro-osteolysis and osteoporosis |
| Adams–Oliver syndrome; bicuspid aortic valve | *NOTCH1*, *DLL4*, *RBPJ* (variants) | Limb and scalp defects; valve anomalies |

#### Therapeutic Targeting of Notch

| Approach | Example | Status and notes |
| --- | --- | --- |
| γ-Secretase inhibitors (GSIs) | Nirogacestat (approved for progressing desmoid tumors in adults); MK-0752, RO4929097, AL101 (investigational) | On-target intestinal toxicity (goblet cell metaplasia, diarrhea) limits dosing. GSIs inhibit many γ-secretase substrates besides Notch |
| Failed non-oncology use | Semagacestat in Alzheimer's disease | Phase III trial halted because of worsened cognition and adverse events, partly attributed to Notch inhibition |
| Ligand-targeting antibodies | Anti-DLL4 antibodies (demcizumab, enoticumab) | Investigational; vascular toxicities including pulmonary hypertension and heart failure were reported |
| DLL3-directed therapy | Tarlatamab (a DLL3-by-CD3 bispecific T-cell engager) | Approved (accelerated pathway) for extensive-stage small cell lung cancer. DLL3 is used as a tumor surface antigen, not for Notch inhibition |
| Receptor-specific antibodies | Anti-NOTCH1 (brontictuzumab) and anti-NRR antibodies | Early clinical or preclinical |

### Hedgehog Pathway

#### Components

| Category | Examples | Role |
| --- | --- | --- |
| Ligands | SONIC HEDGEHOG (SHH), INDIAN HEDGEHOG (IHH), DESERT HEDGEHOG (DHH) | Precursor autoprocessed into HH-N (signaling domain) with C-terminal cholesterol. HHAT adds palmitate to the N-terminal cysteine |
| Release and transport | DISP1 (Dispatched, a transporter-like protein), SCUBE2, glypicans (for example, GPC3/5, *Drosophila* Dally and Dlp), lipoproteins, exovesicles, cytonemes | Extend the range of lipid-modified HH |
| Receptor | PTCH1 (12-pass membrane protein with a sterol-sensing domain, related to resistance-nodulation-division transporters), PTCH2 | Inhibits SMO in the absence of ligand |
| Co-receptors | CDON, BOC, GAS1 (positive); HHIP (negative, feedback target) | Enhance or restrict ligand binding |
| Transducer | SMO (Class F GPCR-like protein) | Activated by cholesterol or oxysterol binding to its extracellular cysteine-rich domain and 7-transmembrane pocket |
| Cilium and cytoplasmic regulators | Primary cilium, IFT proteins, KIF7, GPR161, PKA, CK1α, GSK3, GRK2, EVC and EVC2, SUFU, β-TrCP, SPOP–CUL3 | Convert the ligand signal into GLI activity |
| Transcription factors | GLI1 (activator only, itself a target), GLI2 (mainly activator), GLI3 (mainly repressor) | Zinc-finger proteins that bind GLI sites (consensus about GACCACCCA) |

#### Mechanism in Vertebrates

**Signal OFF.** PTCH1 localizes to the ciliary membrane and keeps SMO inactive. PTCH1 acts as a cholesterol transporter that lowers accessible cholesterol in the ciliary membrane, which prevents cholesterol from activating SMO. SMO is excluded from the cilium. GPR161 in the cilium raises cAMP through Gαs and keeps PKA active. PKA phosphorylates GLI2 and GLI3, which primes phosphorylation by CK1 and GSK3. β-TrCP then recognizes the phosphorylated GLI proteins, and the proteasome partially degrades them, producing truncated GLI repressors (GLI3R, and to a lesser extent GLI2R). SUFU also restrains any full-length GLI, keeping target genes repressed.

**Signal ON.**

1. Cholesterol-modified, palmitoylated HH, released through DISP1 and SCUBE2 or carried on lipoproteins and other carriers, binds PTCH1 with the co-receptors CDON, BOC, and GAS1.
2. PTCH1 is inactivated and leaves the cilium, and accessible cholesterol in the ciliary membrane rises.
3. SMO accumulates in the cilium, binds cholesterol, and is phosphorylated in its C-terminal tail (by CK1α, GRK2, and PKA at priming sites), shifting it to an active conformation.
4. Active SMO reduces PKA activity in the cilium, and GPR161 leaves. The mechanistic details, including roles for Gαi and direct inhibition of PKA catalytic subunits, are still being worked out.
5. GLI processing to repressor stops. SMO engages EVC–EVC2 at the ciliary base, SUFU–GLI complexes dissociate, and full-length GLI2 (and GLI3) become activators and enter the nucleus.
6. Targets include *GLI1* and *PTCH1* (positive and negative feedback respectively), *HHIP* (negative feedback), and context-specific genes such as *FOXA2*, *NKX2-2*, *OLIG2*, *CCND1/2*, and *MYCN*.

```mermaid
flowchart TD
    A["No HH: PTCH1 active in cilium, depletes accessible cholesterol"] --> B["SMO inactive, excluded from cilium"]
    B --> C["GPR161 and PKA active at cilium"]
    C --> D["GLI2/3 phosphorylated by PKA, CK1, GSK3"]
    D --> E["beta-TrCP, partial proteasomal processing, GLI3 repressor"]
    E --> F["Target genes repressed"]
    G["HH (cholesterol + palmitate) binds PTCH1 with CDON, BOC, GAS1"] --> H["PTCH1 leaves cilium, accessible cholesterol rises"]
    H --> I["SMO enters cilium, binds cholesterol, phosphorylated by CK1a, GRK2, PKA"]
    I --> J["PKA activity falls, GPR161 leaves cilium"]
    J --> K["SUFU-GLI complex dissociates, GLI activators formed"]
    K --> L["Nuclear GLI activators drive GLI1, PTCH1, HHIP"]
    L -.->|"PTCH1 and HHIP negative feedback"| G
```

In *Drosophila*, the pathway is similar in logic but does not require a cilium. Smoothened acts at the plasma membrane, and the GLI homolog Cubitus interruptus (Ci) is processed to a repressor (Ci75) by the same kinase and β-TrCP-type (Slimb) machinery, with Costal2 and Fused as regulators. SUFU plays a minor role in flies but an essential role in mammals.

#### Non-Canonical Hedgehog Signaling

- **SMO-dependent, GLI-independent:** SMO coupling to Gαi, Rho family GTPases, and Ca²⁺/AMPK signaling has been reported to influence axon guidance, cell migration, and metabolism.
- **PTCH1-dependent, GLI-independent:** PTCH1 in the absence of ligand has been reported to promote apoptosis and to influence cell cycle regulators.

The physiological weight of these branches is less established than that of the canonical pathway.

#### Morphogen Action and Patterning

HH forms concentration gradients that specify cell fates in a dose- and time-dependent manner.

- **Neural tube:** SHH from the notochord and floor plate patterns ventral progenitor domains (p3, pMN, p2, p1, p0) by inducing or repressing homeodomain transcription factors such as NKX2-2 and OLIG2. Cells integrate both concentration and duration of signaling, and GLI activity adapts over time through feedback (*PTCH1*, *HHIP*).
- **Limb bud:** SHH from the zone of polarizing activity (ZPA) at the posterior margin specifies digit identity along the anterior-posterior axis. Mutations in the distant ZPA regulatory sequence (ZRS) that drive ectopic *SHH* expression cause preaxial polydactyly.
- **Other tissues:** IHH regulates chondrocyte differentiation in growth plates. DHH regulates peripheral nerve sheath and testis development. Hh signaling also contributes to lung, gut, hair follicle, and cerebellar granule neuron precursor proliferation, and to adult stem cell regulation.

#### Hedgehog-Related Diseases

| Condition | Gene or mechanism | Features |
| --- | --- | --- |
| Gorlin syndrome (basal cell nevus syndrome) | Loss-of-function *PTCH1* (rarely *SUFU* or *PTCH2*) | Multiple basal cell carcinomas, jaw keratocysts, medulloblastoma risk, skeletal anomalies |
| Sporadic basal cell carcinoma | *PTCH1* loss, activating *SMO* mutations | Most cases carry Hh pathway alterations |
| SHH-subgroup medulloblastoma | *PTCH1*, *SMO*, *SUFU*, *GLI2*, *MYCN*, *TP53* alterations | Tumors arise from cerebellar granule neuron precursors |
| Holoprosencephaly | Loss-of-function *SHH* and other pathway genes (for example, *ZIC2*, *SIX3*) | Failure of forebrain division; cyclopia in severe cases |
| Greig cephalopolysyndactyly | *GLI3* haploinsufficiency | Polydactyly, macrocephaly |
| Pallister–Hall syndrome | Truncating *GLI3* mutations that produce constitutive repressor | Hypothalamic hamartoma, polydactyly |
| Smith–Lemli–Opitz syndrome | *DHCR7* deficiency (cholesterol synthesis defect) | Reduced cholesterol impairs HH processing and SMO activation. The clinical picture overlaps with holoprosencephaly in severe cases |
| Ciliopathies (Joubert syndrome, Bardet–Biedl syndrome, Ellis–van Creveld syndrome, acrocallosal syndrome) | Genes for cilia, IFT, *EVC/EVC2*, *KIF7* | Defective Hh signaling contributes to skeletal, neurological, and renal features |
| Teratogenic exposure | Cyclopamine from *Veratrum californicum* | Binds SMO and causes cyclopia in lambs. Used as a research tool |

#### Therapeutic Targeting of Hedgehog

| Agent | Target | Status and notes |
| --- | --- | --- |
| Vismodegib | SMO antagonist | Approved for advanced or metastatic basal cell carcinoma |
| Sonidegib | SMO antagonist | Approved for locally advanced basal cell carcinoma |
| Glasdegib | SMO antagonist | Approved with low-dose cytarabine for newly diagnosed acute myeloid leukemia in patients who cannot receive intensive chemotherapy |
| Itraconazole, arsenic trioxide | SMO (itraconazole), GLI stability and function (arsenic trioxide) | Repurposed; investigational for Hh-driven cancers |
| GANT61 and other GLI inhibitors | GLI-DNA binding | Preclinical |

**Class adverse effects.** Muscle spasms, hair loss, taste disturbance, and weight loss are common. SMO inhibitors are embryotoxic and teratogenic and carry boxed warnings. Premature growth plate fusion has been reported in children, which limits pediatric use.

**Resistance mechanisms.** Mutations in SMO that impair drug binding (for example, D473H), loss of *SUFU*, amplification of *GLI2*, and activation of non-canonical GLI inputs (for example, PI3K, MAPK, or other transcriptional cooperation) allow tumors to bypass SMO inhibition.

**Pancreatic cancer.** Hh inhibitors failed to show benefit in clinical trials in pancreatic cancer despite a strong preclinical rationale. Hh signaling in this tumor type is largely paracrine, from tumor cells to stroma. Preclinical work suggested that stromal Hh signaling may restrain tumor aggressiveness, but the explanation remains debated. [Inference: the trial failures may reflect context-specific roles of the stroma.]

### Crosstalk and Shared Machinery

| Shared element | Wnt | Notch | Hedgehog | Notes |
| --- | --- | --- | --- | --- |
| GSK3 and CK1 phosphorylation | β-catenin priming and degradation | GSK3 can phosphorylate NICD and influence its stability | GLI2/3 phosphorylation (with PKA) | The same kinases act in different complexes. Sequestration of GSK3 in multivesicular bodies affects multiple substrates |
| β-TrCP and SCF ligases | β-catenin | FBXW7 (a related F-box protein) targets NICD | GLI2/3 processing | Ubiquitin-dependent processing converts a signal into a repressor-to-activator switch |
| Lipid-dependence of signaling | Palmitoleate on WNT | Not lipid-modified; relies on membrane trafficking and endocytosis | Cholesterol and palmitate on HH; cholesterol activates SMO | Both Wnt and Hh need dedicated release factors (WLS, DISP1) |
| Class F receptors | FZD | — | SMO | Class F receptors bind sterols and lipids and use non-classical GPCR coupling |
| Heparan sulfate proteoglycans | Glypicans and syndecans | Limited role | Glypicans and HHIP–heparan binding | Shape gradient range |
| Primary cilium | Contributes in some contexts (non-canonical and canonical Wnt modulation) | Notch activity influences ciliary SMO localization in some cell types | Essential for vertebrate Hh signaling | Cilia dysfunction alters Hh output more than Wnt output |

Context-specific interactions include:

- **Wnt and Notch in the intestine:** Wnt sustains crypt stem cells and induces expression of *JAG1* and other Notch pathway genes, while Notch inhibition converts progenitors into goblet cells. In *APC*-mutant adenomas, Notch signaling is needed for maintaining proliferation.
- **Hh and Notch:** Hh can induce *HES1* in neural progenitors and some tumors. Notch activity has been reported to prime cells for Hh responsiveness by promoting SMO localization to the cilium.
- **Hh and Wnt:** GLI3 repressor and WNT signals jointly pattern the dorsal neural tube and limbs. *SFRP1*, a Wnt antagonist, is regulated by Hh in some tissues.
- **Crosstalk with other pathways:** all three interact with BMP, FGF, TGF-β, and PI3K–AKT signaling. For example, AKT and mTOR can modulate GLI and β-catenin activity, and MAPK signaling affects NOTCH and GLI function.

Interpretations of crosstalk are tissue-specific, and relationships established in one cell type often do not generalize.

### Quantitative Concepts

#### Morphogen Gradient from Diffusion and Degradation

A steady-state gradient of a morphogen (such as HH or WNT) produced at a source and cleared by degradation or receptor-mediated uptake follows an exponential profile in a one-dimensional tissue:

$$C(x)=C_0\,e^{-x/\lambda},\qquad \lambda=\sqrt{\frac{D}{k}}$$

where $C_0$ is the concentration at the source, $D$ is the effective diffusion coefficient, $k$ is the first-order clearance rate, and $\lambda$ is the decay length. A cell adopts a fate when the local concentration exceeds a threshold $C_T$, placing the boundary at

$$x_b=\lambda\ln\!\left(\frac{C_0}{C_T}\right)$$

Doubling $C_0$ shifts the boundary by $\lambda\ln 2$. Real gradients involve receptor binding, heparan sulfate interactions, cytonemes, and feedback (for example, *PTCH1* and *HHIP* induction), which shape the profile and its scaling with tissue size.

#### Destruction Complex Kinetics (β-Catenin Turnover)

A minimal model of cytoplasmic β-catenin treats synthesis at a constant rate $s$ and first-order destruction at rate $k_d$:

$$\frac{d\beta}{dt}=s-k_d\,\beta,\qquad \beta_{ss}=\frac{s}{k_d},\qquad t_{1/2}=\frac{\ln 2}{k_d}$$

Wnt signaling reduces $k_d$, which both raises the steady-state level and slows its dynamics. The model ignores nuclear transport, binding to cadherins, and feedback through AXIN2.

#### Lateral Inhibition Model

A classic model for two or more cells in contact describes Notch activity $N_i$ and Delta activity $D_i$ in cell $i$:

$$\frac{dN_i}{dt}=f(\bar{D}_i)-N_i,\qquad \frac{dD_i}{dt}=g(N_i)-D_i$$

where $\bar{D}_i$ is the mean Delta of neighboring cells, $f(x)=x^k/(a+x^k)$ is an increasing function (Delta in neighbors activates Notch), and $g(x)=1/(1+bx^h)$ is a decreasing function (Notch activity represses Delta). When the feedback gain is high enough, small initial asymmetries are amplified, and neighboring cells settle into opposite states: high Delta and low Notch (sender) versus low Delta and high Notch (receiver).

### Experimental Methods

| Method | Pathway | Application | Notes |
| --- | --- | --- | --- |
| TOPFlash and FOPFlash luciferase reporters; 7xTcf-eGFP | Wnt | Measures β-catenin/TCF transcriptional activity. FOPFlash has mutated TCF sites as a specificity control | TOP/FOP ratio is a standard readout. Normalize to a constitutive reporter |
| Active β-catenin antibody (non-phosphorylated at Ser33/37/Thr41); subcellular fractionation | Wnt | Detects stabilized β-catenin | Total and nuclear levels differ |
| Wnt3a-conditioned medium, recombinant WNT3A, CHIR99021 (GSK3 inhibitor), IWP-2 or LGK974 (PORCN), IWR-1 or XAV939 (tankyrase) | Wnt | Activation and inhibition | CHIR99021 affects other GSK3 substrates, and conditioned medium composition varies |
| 12xCSL (RBPJ) luciferase, TP1 reporter, Notch reporter mice | Notch | Measures NICD-dependent transcription | Ligand co-culture or ligand-coated plates are used to activate |
| Cleaved Notch1 (Val1744) antibody | Notch | Detects γ-secretase-cleaved NICD | Epitope specific to S3-cleaved NOTCH1 |
| DAPT, DBZ, compound E, nirogacestat (GSIs); ADAM10 inhibitors | Notch | Block S3 or S2 cleavage | GSIs inhibit all γ-secretase substrates (APP, CD44, ErbB4, and others) |
| 8xGli-binding-site luciferase (Gli-Luc), Shh-LIGHT2 cells | Hedgehog | Measures GLI transcriptional activity | NIH-3T3 cells need serum starvation to form cilia |
| SAG or purmorphamine (SMO agonists); vismodegib, cyclopamine (SMO antagonists); GANT61 (GLI inhibitor) | Hedgehog | Activation and inhibition | BODIPY-cyclopamine measures SMO binding |
| Cilia imaging (ARL13B, acetylated tubulin; SMO, GLI2, and SUFU localization) | Hedgehog | Ciliary trafficking | Requires high-resolution imaging |
| qPCR or RNA-seq for target genes (*AXIN2*, *HES1*, *GLI1*) | All | Pathway activity readout | Target sets are cell-type specific, and several genes are shared with other pathways |
| CRISPR knockouts, conditional alleles, organoid cultures | All | Gene function and stem cell dependence | Intestinal and other organoids depend on Wnt, R-spondin, and sometimes Notch and BMP modulators |
| Lineage tracing (*Lgr5*-CreER, *Gli1*-CreER) | Wnt, Hedgehog | Fate of pathway-responsive cells | Cre driver specificity matters |
| Live imaging and FRAP of fluorescent ligands | All | Gradient formation and kinetics | Tagging can affect lipidation and transport |

**Common pitfalls.** Reporter assays depend on promoter context and may reflect cross-activation. Pharmacological inhibitors can have off-target effects (GSK3 inhibitors, GSIs). Overexpression of pathway components can create artifacts. Hh assays need intact cilia. Gene dosage and cell density influence Notch signaling because it depends on cell contact.

### Worked Examples

**Example 1: Morphogen gradient decay length and threshold boundary**

Assume a one-dimensional tissue with HH effective diffusion coefficient $D=0.4\ \mu\text{m}^2/\text{s}$ and clearance rate $k=4\times10^{-4}\ \text{s}^{-1}$. The decay length is $\lambda=\sqrt{D/k}=\sqrt{1000}\approx31.6\ \mu\text{m}$. If a cell needs at least 20% of source concentration to adopt a ventral fate (threshold $C_T=0.2\,C_0$), the boundary lies at $x_b=\lambda\ln 5\approx50.9\ \mu\text{m}$. If the source doubles, $x_b=\lambda\ln 10\approx72.8\ \mu\text{m}$, a shift of about 21.9 µm. The numbers are illustrative.

```python
import numpy as np

D = 0.4      # um^2/s (illustrative effective diffusion coefficient)
k = 4e-4     # 1/s (illustrative clearance rate)
lam = np.sqrt(D / k)
print(f"lambda = {lam:.1f} um")

for x in (0, 25, 50, 100, 150):
    print(f"x = {x:3d} um  C/C0 = {np.exp(-x / lam):.3f}")

threshold = 0.2
for scale in (1, 2):
    xb = lam * np.log(scale / threshold)
    print(f"C0 x{scale}: boundary at {xb:.1f} um")
```

**Output**



```
lambda = 31.6 um
x =   0 um  C/C0 = 1.000
x =  25 um  C/C0 = 0.454
x =  50 um  C/C0 = 0.206
x = 100 um  C/C0 = 0.042
x = 150 um  C/C0 = 0.009
C0 x1: boundary at 50.9 um
C0 x2: boundary at 72.8 um
```

Interpretation: a modest change in source strength shifts the position of a fate boundary by a large fraction of the decay length, which is why developing tissues need feedback (for example, *PTCH1* and *HHIP* induction) and receptor-mediated clearance to keep patterns robust. The model ignores receptor binding kinetics and time dependence.

**Example 2: Effect of Wnt on β-catenin steady state and response time**

Using the turnover model with synthesis $s=1$ (arbitrary units per minute), the destruction rate constant is $k_d=0.10\ \text{min}^{-1}$ without Wnt and is reduced tenfold to $0.01\ \text{min}^{-1}$ with Wnt.

```python
import numpy as np

s = 1.0
for label, k in [("Wnt OFF", 0.10), ("Wnt ON", 0.01)]:
    ss = s / k
    t_half = np.log(2) / k
    t90 = np.log(10) / k
    print(f"{label:8s} k_d={k:5.2f} /min  steady state={ss:6.1f}  "
          f"half-life={t_half:5.1f} min  t90={t90:6.1f} min")
```

**Output**



```
Wnt OFF  k_d= 0.10 /min  steady state=  10.0  half-life=  6.9 min  t90=  23.0 min
Wnt ON   k_d= 0.01 /min  steady state= 100.0  half-life= 69.3 min  t90= 230.3 min
```

Interpretation: a tenfold reduction in the destruction rate gives a tenfold higher steady-state β-catenin and a tenfold slower approach to the steady state. In real cells, the pool is regulated by AXIN2 feedback, nuclear retention, and cadherin binding, and the measured half-life depends on cell type and method. The parameters are illustrative.

**Example 3: Lateral inhibition between two cells**

```python
import numpy as np
from scipy.integrate import solve_ivp

k, h, a, b = 2, 2, 0.01, 100.0
f = lambda x: x**k / (a + x**k)        # Delta in the neighbor activates Notch
g = lambda x: 1.0 / (1.0 + b * x**h)   # Notch activity represses Delta

def rhs(t, y):
    N1, D1, N2, D2 = y
    return [f(D2) - N1, g(N1) - D1, f(D1) - N2, g(N2) - D2]

# Nearly identical initial states with a small Delta asymmetry
sol = solve_ivp(rhs, (0, 50), [0.5, 0.51, 0.5, 0.49], rtol=1e-8, atol=1e-10)
N1, D1, N2, D2 = sol.y[:, -1]
print(f"Cell 1: Notch={N1:.3f}, Delta={D1:.3f}")
print(f"Cell 2: Notch={N2:.3f}, Delta={D2:.3f}")
```

**Output**

The exact digits depend on solver settings. The system has an asymmetric stable state in which one cell has Delta near 0.99 and Notch near 0.01 (sender), and the other has Notch near 0.99 and Delta near 0.01 (receiver). Because cell 1 starts with slightly more Delta, it is expected to become the sender. A different initial asymmetry would reverse the roles. Rerun the code to confirm.

Interpretation: the model shows how feedback between receptor activation and ligand expression turns tiny differences into a binary fate decision, which is the logic of neuroblast selection and inner ear hair cell patterning. Real tissues add cis-inhibition, cell shape, noise, and ligand dynamics.

**Example 4: Interpreting pathway reporter results**

| Observation | Plausible interpretation |
| --- | --- |
| TOPFlash increases with WNT3A, FOPFlash unchanged, signal lost with β-catenin siRNA | Canonical β-catenin/TCF-dependent transcription |
| Autocrine Wnt-driven reporter signal blocked by a PORCN inhibitor but restored by CHIR99021 | Ligand secretion is the limiting step, and downstream components (destruction complex, β-catenin, TCF) are intact |
| Reporter signal unaffected by a PORCN inhibitor or *LRP6* knockout, but lost with β-catenin siRNA | Pathway activated at or below the destruction complex (for example, *APC*, *AXIN1*, or *CTNNB1* mutation) |
| CSL reporter increases with ligand co-culture and is blocked by a GSI | Canonical γ-secretase-dependent Notch signaling |
| CSL reporter increases after transfecting NICD and is insensitive to a GSI | Signal arises downstream of S3 cleavage, as expected for exogenous NICD. T-ALL cells with *NOTCH1* HD or PEST mutations are usually GSI-sensitive because they still need S3 cleavage |
| Gli-Luc increases with SAG and is blocked by vismodegib, lost in cilia-deficient cells | Canonical SMO- and cilium-dependent Hh signaling |
| Gli-Luc is high in *Sufu*-null cells and unaffected by vismodegib | Pathway activated downstream of SMO, so SMO antagonists are expected to fail |

Each interpretation needs orthogonal confirmation, such as target gene qPCR, genetic perturbation, and a second inhibitor.

**Conclusion**

Wnt, Notch, and Hedgehog signaling are three conserved pathways that convert extracellular cues into transcriptional programs by controlling the fate of a DNA-bound repressor complex. Wnt acts by inhibiting β-catenin destruction, Notch by contact-dependent proteolytic release of NICD, and Hedgehog by relieving PTCH1 inhibition of SMO at the primary cilium to change GLI processing. They differ in range (juxtacrine versus morphogen), amplification, and the nature of the signal, but share lipid modification of ligands or receptors, kinases such as GSK3 and CK1, E3 ligases such as β-TrCP, and extensive feedback. They pattern tissues, maintain stem cells, and are deregulated in colorectal, liver, leukemic, skin, and brain cancers and in numerous developmental syndromes. Drugs against SMO, γ-secretase, DLL3, and sclerostin have reached the clinic, while selective targeting of the other nodes is limited by on-target toxicity in normal stem cell niches and by downstream resistance mutations. The specific components, thresholds, kinetic parameters, drug indications, and regulatory status described here vary by tissue, species, and time, and the models presented are simplified approximations.

**Related Topics**

- Morphogen gradients and tissue patterning
- Primary cilia and ciliopathies
- Class F GPCRs (Frizzled and Smoothened) and sterol sensing
- Proteolysis in signaling (γ-secretase, ADAM proteases, ubiquitin ligases)
- Stem cell niches and organoid culture
- BMP and TGF-β signaling and its crosstalk with Wnt
- Cadherins, adherens junctions, and cell polarity
- Somitogenesis and the segmentation clock
- Developmental syndromes caused by pathway mutations
- Targeted therapy resistance in Hh- and Wnt-driven cancers
- Mathematical modeling of developmental signaling
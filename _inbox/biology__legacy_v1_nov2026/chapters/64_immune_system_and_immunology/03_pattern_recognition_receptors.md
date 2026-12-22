## Pattern Recognition Receptors


### Overview

**Pattern recognition receptors (PRRs)** are germline-encoded sensor proteins of the innate immune system. They detect conserved molecular structures associated with microbes and with host cell damage, and they initiate signaling cascades that produce inflammation, interferon responses, antimicrobial effector programs, and instruction of the adaptive immune response.

**Key Points**

- PRRs recognize **pathogen-associated molecular patterns (PAMPs)**, **damage-associated molecular patterns (DAMPs)**, and in some cases **homeostasis-altering molecular processes**.
- Major PRR families in humans are **Toll-like receptors (TLRs)**, **C-type lectin receptors (CLRs)**, **NOD-like receptors (NLRs)**, **RIG-I-like receptors (RLRs)**, **cytosolic DNA sensors** (cGAS, AIM2, IFI16), and **scavenger receptors**.
- PRRs are located at the cell surface, in endosomes, and in the cytosol, which allows surveillance of extracellular, vacuolar, and intracellular compartments.
- Signaling converges on a small set of transcription factors (**NF-κB**, **AP-1**, **IRF3/IRF7**) and on **inflammasome** assembly.
- Because PRRs are encoded in the germline and are non-clonal, they recognize broad molecular classes, in contrast to the somatically rearranged, clonal antigen receptors of B and T cells.
- Dysregulated PRR signaling contributes to sepsis, autoinflammatory disease, autoimmunity, and chronic inflammatory conditions. Receptor-specific details and clinical associations vary by cell type, species, and context.

---

### Conceptual Framework

#### PAMPs, DAMPs, and MAMPs

| Term | Definition | Examples |
| --- | --- | --- |
| PAMP | Conserved molecular motif essential to microbial physiology, shared by classes of microbes | Lipopolysaccharide (LPS), peptidoglycan, flagellin, β-glucan, viral dsRNA, unmethylated CpG DNA |
| MAMP | Microbe-associated molecular pattern; the term emphasizes that commensals also display these patterns | Commensal LPS, peptidoglycan |
| DAMP | Endogenous molecule released or exposed by stressed, damaged, or dying cells | HMGB1, ATP, uric acid crystals, S100 proteins, mitochondrial DNA, cell-free histones |

**Why PAMPs are good targets.** PAMPs are usually invariant, essential structures. A microbe cannot readily mutate them away without losing fitness, which makes them reliable detection targets. They are also absent from host cells, which enables discrimination of non-self.

**Self versus non-self.** PRR discrimination is not perfect. Self nucleic acids can trigger nucleic acid sensors when they are mislocalized (for example, cytosolic DNA from mitochondrial leakage), and compartmentalization (for example, restricting TLR7/9 to endosomes) reduces inappropriate activation.

#### Functional Outcomes of PRR Activation

- Production of pro-inflammatory cytokines (TNF-α, IL-1β, IL-6) and chemokines.
- Production of type I interferons (IFN-α/β) and an antiviral state.
- Phagocytosis, autophagy, and enhanced microbial killing.
- Maturation of dendritic cells (upregulation of MHC molecules, co-stimulatory molecules CD80/CD86, and CCR7).
- Activation of the complement and coagulation systems (for example, via soluble PRRs).
- Induction of programmed cell death (pyroptosis) in the case of inflammasomes.

---

### Classification by Location and Family

```mermaid
flowchart TD
    A["Pattern recognition receptors"] --> B["Membrane-bound"]
    A --> C["Cytosolic"]
    A --> D["Secreted / soluble"]
    B --> B1["TLRs (surface: TLR1, 2, 4, 5, 6, 10)"]
    B --> B2["TLRs (endosomal: TLR3, 7, 8, 9)"]
    B --> B3["C-type lectin receptors"]
    B --> B4["Scavenger receptors"]
    C --> C1["NLRs: NOD1, NOD2, NLRP3, NLRC4, NAIP"]
    C --> C2["RLRs: RIG-I, MDA5, LGP2"]
    C --> C3["DNA sensors: cGAS, AIM2, IFI16"]
    C --> C4["Others: pyrin, ZBP1"]
    D --> D1["Complement components, MBL, ficolins"]
    D --> D2["Pentraxins: CRP, SAP; LBP; surfactant proteins"]
```

| Family | Subcellular location | Principal ligand classes |
| --- | --- | --- |
| TLRs | Plasma membrane or endosome | Lipids, lipoproteins, proteins, nucleic acids |
| CLRs | Plasma membrane | Carbohydrates (mannose, fucose, β-glucan) |
| NLRs | Cytosol | Peptidoglycan fragments, bacterial toxins and effectors, danger signals |
| RLRs | Cytosol | Viral RNA |
| Cytosolic DNA sensors | Cytosol or nucleus | Double-stranded DNA |
| Scavenger receptors | Plasma membrane | Modified lipoproteins, lipoteichoic acid, apoptotic cells |
| Soluble PRRs | Extracellular fluid | Microbial carbohydrates, lipids, apoptotic cells |

---

### Toll-Like Receptors (TLRs)

#### Discovery and Structure

*Toll* was first identified in *Drosophila* for its role in dorsoventral patterning and was later shown to be required for antifungal defense in flies. Mammalian homologs, the TLRs, were then identified as innate immune sensors. TLR4 was shown to be the LPS receptor, work recognized by the 2011 Nobel Prize in Physiology or Medicine (shared with the discovery of dendritic cells).

**Domain architecture**

- **Ectodomain:** leucine-rich repeats (LRRs) forming a horseshoe-shaped solenoid that binds ligands.
- **Transmembrane helix.**
- **Cytoplasmic TIR domain** (Toll/interleukin-1 receptor homology domain), which recruits TIR-containing adaptors. The IL-1 receptor family shares the TIR domain.

Humans have 10 functional TLRs (TLR1–TLR10); mice have 12 (TLR1–9 and TLR11–13, with TLR10 non-functional in some strains).

#### Human TLRs: Ligands and Localization

| TLR | Location | Ligand | Adaptor | Principal signaling output |
| --- | --- | --- | --- | --- |
| TLR1/TLR2 heterodimer | Surface | Triacylated lipopeptides | MyD88 (with TIRAP/Mal) | NF-κB, pro-inflammatory cytokines |
| TLR2/TLR6 heterodimer | Surface | Diacylated lipopeptides, lipoteichoic acid, zymosan (with Dectin-1) | MyD88 (with TIRAP/Mal) | NF-κB, pro-inflammatory cytokines |
| TLR3 | Endosome | Double-stranded RNA | TRIF | IRF3, NF-κB, type I IFN |
| TLR4 (with MD-2, CD14) | Surface and endosome | LPS (lipid A), some viral proteins, DAMPs | MyD88 (with TIRAP) and TRIF (with TRAM) | NF-κB, IRF3, cytokines and type I IFN |
| TLR5 | Surface | Bacterial flagellin | MyD88 | NF-κB |
| TLR7 | Endosome | Single-stranded RNA, imidazoquinolines | MyD88 | IRF7, NF-κB, type I IFN |
| TLR8 | Endosome | Single-stranded RNA | MyD88 | NF-κB, cytokines |
| TLR9 | Endosome | Unmethylated CpG DNA | MyD88 | IRF7, NF-κB, type I IFN |
| TLR10 | Surface | Not fully defined; reported inhibitory or modulatory roles | MyD88-related | [Unverified: precise function and ligands remain debated] |

Ligand assignments are standard for the main receptors, but cell-type, species, and co-receptor context can alter specificity.

#### TLR4: LPS Recognition in Detail

1. **LBP (LPS-binding protein)**, a plasma protein, extracts LPS monomers from bacterial membranes or aggregates.
2. LBP transfers LPS to **CD14** (membrane-bound or soluble).
3. CD14 transfers LPS to **MD-2**, which is associated with TLR4.
4. LPS binding induces dimerization of two TLR4-MD-2-LPS complexes (an "m"-shaped dimer), bringing the TIR domains together.
5. TLR4 signals first from the plasma membrane (MyD88-dependent), then, after endocytosis, from the endosome (TRIF-dependent).

The lipid A moiety of LPS is the main immunostimulatory component. Its acylation pattern affects potency: hexa-acylated lipid A (for example, from *E. coli*) is strongly stimulatory in humans, while under-acylated variants are weaker or antagonistic. Some bacteria modify lipid A to evade detection.

#### TLR Signaling Pathways

```mermaid
flowchart TD
    A["TLR ligand binding and dimerization"] --> B{"Adaptor usage"}
    B -- "MyD88-dependent (most TLRs)" --> C["IRAK4 and IRAK1/2 recruitment"]
    C --> D["TRAF6 (E3 ubiquitin ligase)"]
    D --> E["TAK1 complex"]
    E --> F["IKK complex activation"]
    F --> G["IkB degradation, NF-kB release"]
    E --> H["MAPK cascade, AP-1"]
    G --> I["Pro-inflammatory cytokines: TNF-alpha, IL-6, pro-IL-1beta"]
    H --> I
    B -- "TRIF-dependent (TLR3, endosomal TLR4)" --> J["TRAF3 and TBK1/IKK-epsilon"]
    J --> K["IRF3 phosphorylation and dimerization"]
    K --> L["Type I interferons, ISGs"]
    B -- "TLR7/9 in pDCs" --> M["MyD88-IRAK4-TRAF6-IRF7"]
    M --> L
```

**MyD88-dependent pathway.** MyD88 (myeloid differentiation primary response 88) uses its TIR domain to bind the receptor and its death domain to assemble the **Myddosome** with IRAK4, IRAK1, and IRAK2. TRAF6 then catalyzes K63-linked polyubiquitination, activating the TAK1 complex, which activates the IKK complex (IKKα/IKKβ/NEMO) and MAPKs. IKK phosphorylates IκB, targeting it for proteasomal degradation. Free **NF-κB** (commonly the p50/p65 heterodimer) translocates to the nucleus and activates transcription.

**TRIF-dependent pathway.** TRIF recruits TRAF3 and TBK1/IKKε, which phosphorylate **IRF3**. Phosphorylated IRF3 dimerizes, enters the nucleus, and induces IFN-β and interferon-stimulated genes. TRIF also recruits TRAF6 and RIPK1 for delayed NF-κB activation.

**Adaptors and sorting.** TIRAP/Mal and TRAM are bridging adaptors that connect TLR2/TLR4 and TLR4 (endosomal), respectively, to MyD88 and TRIF.

#### Regulation of TLR Signaling

Because uncontrolled TLR signaling causes immunopathology, many negative regulators exist:

- **IRAK-M**, **SOCS1**, **A20 (TNFAIP3)**, and **SHIP1** inhibit signaling.
- **Endotoxin tolerance:** repeated or prolonged LPS exposure reprograms macrophages to reduce pro-inflammatory output, a feature thought to be relevant to the immunoparalysis phase of sepsis.
- **Compartmentalization:** nucleic-acid-sensing TLRs (3, 7, 8, 9) reside in endosomes and require proteolytic cleavage (for example, by cathepsins and asparagine endopeptidase) for activity. UNC93B1 traffics these TLRs from the endoplasmic reticulum to endosomes.
- **Soluble decoys and transcriptional feedback.**

---

### C-Type Lectin Receptors (CLRs)

CLRs contain one or more **carbohydrate-recognition domains (CRDs)**. Many require Ca²⁺ for ligand binding (hence "C-type"). They are especially important for antifungal immunity and recognition of glycans.

| CLR | Cell expression | Ligand | Signaling | Function |
| --- | --- | --- | --- | --- |
| Dectin-1 (CLEC7A) | Macrophages, DCs, neutrophils | β-1,3-glucan (fungal cell wall) | Syk and CARD9 → NF-κB | Antifungal immunity, phagocytosis, ROS, cytokines |
| Dectin-2 | DCs, macrophages | α-mannans (*Candida*, others) | FcRγ, Syk, CARD9 | Antifungal Th17 responses |
| Mincle (CLEC4E) | Macrophages | Trehalose dimycolate (mycobacterial cord factor), damaged-cell components | FcRγ, Syk, CARD9 | Anti-mycobacterial, DAMP sensing |
| Mannose receptor (CD206) | Macrophages, DCs | Terminal mannose, fucose, GlcNAc | Mainly endocytosis | Antigen uptake |
| DC-SIGN (CD209) | DCs | Mannose-rich glycans (HIV gp120, others) | Modulates TLR signaling | Antigen uptake, can be exploited by pathogens |
| Langerin (CD207) | Langerhans cells | Mannose and sulfated sugars | Endocytosis, Birbeck granule formation | Antigen capture in skin |

**Syk-CARD9 pathway.** Many signaling CLRs use an ITAM (immunoreceptor tyrosine-based activation motif) or ITAM-like motif, either in their own cytoplasmic tail (Dectin-1, hemi-ITAM) or through the associated FcRγ chain. Tyrosine phosphorylation recruits **Syk**, which activates **CARD9-BCL10-MALT1**, leading to NF-κB activation.

**Clinical note.** Defects in CARD9 or Dectin-1 are associated with susceptibility to chronic mucocutaneous candidiasis and invasive fungal disease in humans.

---

### NOD-Like Receptors (NLRs)

NLRs (nucleotide-binding oligomerization domain, leucine-rich repeat-containing receptors) are cytosolic proteins. Their general architecture includes an N-terminal effector domain (CARD, pyrin domain [PYD], or BIR), a central **NACHT** (NOD) domain, and C-terminal LRRs that mediate ligand sensing or autoinhibition.

#### NOD1 and NOD2

| Receptor | Ligand | Source |
| --- | --- | --- |
| NOD1 | γ-D-glutamyl-meso-diaminopimelic acid (iE-DAP) | Peptidoglycan of Gram-negative bacteria and some Gram-positive bacteria |
| NOD2 | Muramyl dipeptide (MDP) | Peptidoglycan of nearly all bacteria |

Ligand binding leads to oligomerization and recruitment of **RIPK2** through CARD-CARD interactions, then activation of TAK1, NF-κB, and MAPK pathways. NOD2 is notable for its association with **Crohn's disease**: loss-of-function variants are risk factors, and gain-of-function mutations cause Blau syndrome [Inference: the mechanisms linking NOD2 variants to disease involve defects in Paneth cell function, microbiota handling, and cytokine regulation, and are still being clarified].

#### Inflammasomes

**Inflammasomes** are cytosolic multiprotein complexes that activate **caspase-1**. Active caspase-1 cleaves pro-IL-1β and pro-IL-18 into mature cytokines and cleaves **gasdermin D (GSDMD)**, whose N-terminal fragment forms membrane pores, releasing cytokines and causing lytic cell death (**pyroptosis**).

| Inflammasome sensor | Activators | Adaptor |
| --- | --- | --- |
| NLRP3 | K⁺ efflux triggered by ATP, pore-forming toxins, crystals (monosodium urate, cholesterol, silica, alum), mitochondrial dysfunction | ASC |
| NLRC4 (with NAIP) | Bacterial flagellin (NAIP5/6) and type III secretion system components (NAIP1/2 in mice; NAIP in humans) | Direct caspase-1 (ASC optional) |
| NLRP1 | Proteolytic or viral protease cleavage, dipeptidyl peptidase inhibition, depending on species | ASC or CARD |
| AIM2 (non-NLR, PYHIN family) | Cytosolic double-stranded DNA | ASC |
| Pyrin | Inactivation of RhoA by bacterial toxins | ASC |
| NLRP6, others | Context-dependent | ASC |
| Non-canonical (caspase-4/5 in humans; caspase-11 in mice) | Cytosolic LPS (direct binding) | Not required; engages GSDMD and secondary NLRP3 activation |

**Two-signal model for NLRP3 activation (canonical)**

1. **Priming (signal 1):** TLR or cytokine signaling (for example, TNF-α, IL-1β) activates NF-κB, upregulating NLRP3 and pro-IL-1β expression.
2. **Activation (signal 2):** a second stimulus (such as K⁺ efflux, lysosomal rupture, mitochondrial ROS) triggers NLRP3 oligomerization, **ASC speck** assembly, caspase-1 activation, and maturation of IL-1β/IL-18 and GSDMD cleavage.

```mermaid
flowchart TD
    A["Signal 1: TLR or cytokine priming"] --> B["NF-kB activation"]
    B --> C["Upregulation of NLRP3 and pro-IL-1beta"]
    D["Signal 2: K+ efflux, crystals, toxins, mitochondrial stress"] --> E["NLRP3 oligomerization"]
    C --> E
    E --> F["ASC recruitment: ASC speck"]
    F --> G["Pro-caspase-1 cleavage to active caspase-1"]
    G --> H["Pro-IL-1beta to IL-1beta; pro-IL-18 to IL-18"]
    G --> I["Gasdermin D cleavage"]
    I --> J["Membrane pores and pyroptosis"]
    H --> K["Secretion of IL-1beta and IL-18"]
    J --> K
```

**Clinical correlates**

- **Cryopyrin-associated periodic syndromes (CAPS)** arise from gain-of-function *NLRP3* mutations and cause recurrent fever and inflammation. They are treated with IL-1 blockade (for example, anakinra, canakinumab, rilonacept).
- **Gout:** monosodium urate crystals activate NLRP3.
- **Familial Mediterranean fever:** *MEFV* (pyrin) mutations.
- NLRP3 activation has been implicated in atherosclerosis and other metabolic inflammatory conditions, with evidence strongest for IL-1β targeting in cardiovascular risk reduction in some trials [Inference: the relative contribution of NLRP3 across different diseases varies].

---

### RIG-I-Like Receptors (RLRs)

RLRs are cytosolic RNA helicases that detect viral RNA and trigger antiviral type I and III interferon responses. The three members are **RIG-I (DDX58)**, **MDA5 (IFIH1)**, and **LGP2 (DHX58)**.

| Receptor | Preferred ligand | Typical viral examples |
| --- | --- | --- |
| RIG-I | Short double-stranded RNA bearing a 5′-triphosphate (or 5′-diphosphate) end, short dsRNA with blunt ends | Influenza virus, Sendai virus, vesicular stomatitis virus, Japanese encephalitis virus |
| MDA5 | Long dsRNA and higher-order RNA structures | Picornaviruses (such as encephalomyocarditis virus, poliovirus), and others |
| LGP2 | Regulatory; lacks CARDs; modulates RIG-I and MDA5 activity | N/A |

**Discrimination of self from non-self RNA.** Host cytosolic mRNAs are protected by a 5′ cap (cap-0/cap-1 with 2′-O-methylation) and lack 5′ triphosphate, which reduces recognition by RIG-I. Many viruses have evolved strategies to hide or modify their 5′ ends.

**Signaling mechanism**

1. RNA binding releases the CARDs of RIG-I from autoinhibition, allowing K63-linked ubiquitination (by TRIM25 and RIPLET) and ATP-dependent activation.
2. The CARDs of RIG-I or MDA5 interact with the CARD of the adaptor **MAVS** (mitochondrial antiviral signaling protein, located on mitochondria, peroxisomes, and mitochondria-associated membranes).
3. MAVS forms prion-like filaments and recruits TRAF3, TRAF6, TBK1, and IKKε.
4. **IRF3** and **IRF7** are phosphorylated and dimerize; NF-κB is also activated.
5. **Type I and type III interferons** are produced and induce interferon-stimulated genes (ISGs).

**Clinical note.** Gain-of-function *IFIH1* (MDA5) variants are linked to Aicardi-Goutières syndrome and related type I interferonopathies, and some variants are associated with autoimmune disease susceptibility.

---

### Cytosolic DNA Sensors

Cytosolic double-stranded DNA (from DNA viruses, bacteria, damaged mitochondria, or micronuclei) is normally absent and is a strong danger signal.

#### cGAS-STING Pathway

1. **cGAS (cyclic GMP-AMP synthase)** binds dsDNA in a sequence-independent manner (length-dependent), forms phase-separated condensates, and synthesizes the second messenger **2′3′-cGAMP** from ATP and GTP.
2. cGAMP binds **STING** (stimulator of interferon genes), an endoplasmic reticulum membrane protein.
3. STING dimers translocate from the ER through the Golgi, recruiting **TBK1**.
4. TBK1 phosphorylates STING (and subsequently **IRF3**), driving type I interferon and ISG expression, and also activates NF-κB.
5. STING also contributes to autophagy induction and, in some contexts, cell death or senescence programs.

Bacterial cyclic dinucleotides (for example, c-di-AMP, c-di-GMP) can bind STING directly.

**Cellular context.** Cytosolic access of self-DNA (from mitochondria, micronuclei from genomic instability, or defective nuclease activity) can activate cGAS-STING and drive autoinflammation. Examples include the **TREX1**-deficiency-associated interferonopathies, including Aicardi-Goutières syndrome, and **STING-associated vasculopathy with onset in infancy (SAVI)** due to gain-of-function *STING1* variants.

**Therapeutic context.** STING agonists have been studied as cancer immunotherapy adjuvants, and STING or cGAS inhibitors are being investigated for autoinflammatory diseases. Clinical efficacy is still under investigation [Inference: development stage varies by compound].

#### AIM2 and IFI16

- **AIM2** (absent in melanoma 2) binds cytosolic dsDNA through its HIN-200 domain and forms an inflammasome with ASC and caspase-1.
- **IFI16** is a nuclear and cytosolic DNA sensor of the PYHIN family that detects viral DNA (for example, herpesviruses) and can engage STING and inflammasome pathways.

#### ZBP1

ZBP1 (Z-DNA binding protein 1) senses Z-form nucleic acids (Z-RNA/Z-DNA) and promotes inflammatory cell death (PANoptosis, necroptosis) in some contexts, including influenza virus infection.

---

### Scavenger Receptors and Other Membrane PRRs

**Scavenger receptors** form a structurally diverse group that bind modified self molecules and microbial ligands.

| Receptor | Representative ligands | Roles |
| --- | --- | --- |
| SR-A (MSR1) | Acetylated and oxidized LDL, lipoteichoic acid, LPS | Phagocytosis, foam cell formation in atherosclerosis |
| CD36 | Oxidized LDL, diacylglycerides, *Plasmodium falciparum*-infected erythrocytes, lipoteichoic acid | Lipid uptake, cooperation with TLR2/TLR6, sterile inflammation |
| MARCO | Bacterial surface components | Alveolar macrophage defense |
| LOX-1 | Oxidized LDL | Endothelial uptake, atherosclerosis |

**Other membrane-associated PRR functions**

- **Formyl peptide receptors (FPRs):** G-protein-coupled receptors that detect N-formylated peptides from bacteria and mitochondria, directing neutrophil chemotaxis.
- **Triggering receptor expressed on myeloid cells (TREM) family:** modulate TLR signaling and inflammation.
- **Receptor for advanced glycation end products (RAGE):** binds HMGB1 and S100 proteins, among other ligands, and contributes to sterile inflammation.

---

### Soluble and Humoral PRRs

| Molecule | Class | Function |
| --- | --- | --- |
| Mannose-binding lectin (MBL) and ficolins | Collectin and ficolin | Activate the lectin pathway of complement (through MASPs) upon binding carbohydrate patterns |
| C1q | Complement | Binds antibody-antigen complexes, apoptotic cells, and some microbial surfaces |
| C-reactive protein (CRP) and serum amyloid P (SAP) | Pentraxins | Bind phosphocholine and other ligands, opsonize, and activate complement; CRP is an acute-phase marker used clinically |
| Surfactant proteins A and D (SP-A, SP-D) | Collectins | Opsonize and aggregate microbes in the lung |
| LBP and sCD14 | Lipid-binding | Present LPS to TLR4-MD-2 |
| Peptidoglycan recognition proteins (PGRPs) | PGRP family | Some are amidases or antimicrobial; roles vary substantially across species |

---

### Signaling Convergence and Transcriptional Programs

Despite diverse receptors, signaling converges on a limited set of nodes.

| Transcription factor | Activated by | Principal targets |
| --- | --- | --- |
| NF-κB | TLRs, NLRs (NOD1/2), CLRs, RLR-MAVS, cGAS-STING | Pro-inflammatory cytokines, chemokines, adhesion molecules, pro-IL-1β, NLRP3 |
| AP-1 (Fos/Jun) | MAPK pathways downstream of most PRRs | Cytokines, matrix metalloproteinases |
| IRF3 and IRF7 | TRIF, RLR-MAVS, cGAS-STING, TLR7/9 in pDCs | Type I interferons, ISGs |
| IRF5 | TLR7/8/9 signaling | Pro-inflammatory cytokines, type I IFN (associated with lupus risk variants) |
| Caspase-1 (post-translational) | Inflammasomes | Mature IL-1β, IL-18, GSDMD pore formation |

**Cytokine outcomes by pathway**

- NF-κB and MAPK pathways: **TNF-α, IL-1β (after processing), IL-6, IL-8, IL-12**.
- IRF pathways: **IFN-α/β**, which signal through IFNAR and the JAK-STAT pathway (JAK1/TYK2, STAT1/STAT2 with IRF9 forming ISGF3) to induce ISGs such as *MX1*, *OAS1*, *ISG15*, and *PKR*.

The overall response is further modulated by receptor crosstalk. For example, NLRP3 priming requires a TLR or cytokine signal, and TLR and CLR (Dectin-1) cooperation enhances fungal responses.

---

### PRRs and Adaptive Immunity

PRR signaling in antigen-presenting cells is a bridge to adaptive immunity.

- **Dendritic cell maturation:** TLR signaling increases MHC class II and co-stimulatory molecule expression and induces CCR7-mediated migration to lymph nodes.
- **Cytokine polarization:** distinct PRR ligands favor distinct T-helper outcomes. For example, TLR signaling and IL-12 promote Th1 differentiation, Dectin-1/Dectin-2 and CARD9 signaling promote Th17 responses, and IL-1β and IL-23 support Th17 maintenance.
- **B-cell activation:** TLR7 and TLR9 signaling in B cells enhances antibody responses and class switching.
- **Adjuvants:** many vaccine adjuvants act through PRRs (for example, monophosphoryl lipid A for TLR4, CpG oligonucleotides for TLR9, alum partly through NLRP3-related and other pathways, with the exact mechanism of alum debated).

---

### Pathogen Evasion of PRR Recognition

| Strategy | Example |
| --- | --- |
| Modifying PAMPs | Altering lipid A acylation or phosphorylation (*Yersinia pestis* at 37°C, *Pseudomonas aeruginosa*, *Salmonella*); flagellin variants that escape TLR5 |
| Masking PAMPs | Capsules, glycan shielding, β-glucan masking by *Candida* mannans |
| Blocking signaling | Viral and bacterial proteins that target MyD88, TRIF, TRAF, TBK1, or IRF3 (for example, hepatitis C virus NS3/4A protease cleaves MAVS; *Yersinia* YopJ inhibits kinases) |
| Capping and modifying RNA | Viral 5′ cap mimicry and 2′-O-methylation, avoiding RIG-I and MDA5 |
| Degrading or sequestering nucleic acid | Viral nucleases and proteins that bind dsRNA (such as influenza NS1, vaccinia E3L) |
| Inhibiting inflammasomes | Poxvirus serpins and pyrin-domain-only mimics |
| Degrading cGAMP or blocking STING | Viral proteins targeting STING or cGAS, and poxviral nucleases (poxins) that degrade cGAMP |

---

### Genetic Variants and Human Disease

| Gene or pathway | Variant type | Phenotype |
| --- | --- | --- |
| *MYD88*, *IRAK4* | Loss-of-function | Susceptibility to invasive pyogenic bacterial infections (*Streptococcus pneumoniae*, *S. aureus*), often in childhood, with improvement with age |
| *UNC93B1*, *TLR3* | Loss-of-function | Susceptibility to herpes simplex encephalitis |
| *TLR7* | Loss-of-function variants | Severe COVID-19 in some young male patients; susceptibility to severe viral disease [Inference: penetrance and prevalence vary by population] |
| *TLR5* (stop codon polymorphism) | Common polymorphism | Associated with susceptibility to Legionnaires' disease and, in some studies, other conditions |
| *NOD2* | Loss-of-function variants / gain-of-function | Crohn's disease risk / Blau syndrome |
| *NLRP3* | Gain-of-function | CAPS |
| *MEFV* | Gain-of-function | Familial Mediterranean fever |
| *CARD9* | Loss-of-function | Mucocutaneous and invasive fungal infection |
| *IFIH1* (MDA5) | Gain-of-function | Type I interferonopathies; some variants alter autoimmunity risk |
| *TREX1*, *STING1* | Loss-of-function or gain-of-function | Aicardi-Goutières syndrome, SAVI |
| *TLR2*, *TLR4* polymorphisms | Variable | Associations with infection or inflammatory disease are inconsistent across studies [Unverified: effect sizes vary and replication is inconsistent] |

---

### Clinical and Therapeutic Relevance

| Area | Application |
| --- | --- |
| Sepsis | LPS-TLR4 signaling contributes to hyperinflammation; trials of TLR4 antagonists (such as eritoran) did not show survival benefit |
| Autoimmunity | TLR7/9 and nucleic acid sensing are implicated in systemic lupus erythematosus (anti-nucleic acid antibodies and interferon signature); TLR7/9 inhibitors and interferon-pathway blockade (such as anifrolumab, targeting IFNAR) are used or studied |
| Autoinflammation | IL-1 blockade for CAPS, FMF, gout flares; inflammasome inhibitors under development |
| Cancer immunotherapy | TLR7 agonist imiquimod (topical, for actinic keratosis, superficial basal cell carcinoma, genital warts); BCG (acts through multiple PRRs) for bladder cancer; STING agonists and TLR9 agonists in clinical development |
| Vaccines | TLR-based adjuvants in licensed vaccines (for example, MPL in AS04 and AS01 systems; CpG 1018 in a hepatitis B vaccine) |
| mRNA vaccines | Modified nucleosides (for example, N1-methylpseudouridine) reduce unwanted recognition by RNA sensors such as TLR7/8 and RIG-I, while the innate stimulation that remains contributes to immunogenicity |
| Diagnostics | CRP as an acute-phase biomarker |

---

### Worked Examples

**Example: Recognition of a Gram-negative bacterium by a macrophage**

1. The bacterium sheds LPS. LBP and CD14 deliver LPS to the TLR4-MD-2 complex.
2. TLR4 dimerizes and signals from the plasma membrane through TIRAP and MyD88, activating NF-κB and AP-1 for early TNF-α, IL-6, and pro-IL-1β expression.
3. After TLR4 is internalized, it signals through TRAM and TRIF, activating IRF3 and a delayed IFN-β response.
4. Bacterial peptidoglycan fragments reaching the cytosol engage NOD1/NOD2, amplifying NF-κB signaling through RIPK2.
5. If bacteria deliver LPS or flagellin into the cytosol, caspase-4/5 (non-canonical) and NAIP/NLRC4 inflammasomes trigger pyroptosis and IL-1β/IL-18 release.
6. The resulting cytokines recruit neutrophils, activate the endothelium, and promote dendritic cell maturation.

**Example: Detection of an RNA virus in an epithelial cell**

1. A negative-strand RNA virus replicates and generates RNA with a 5′-triphosphate end that RIG-I binds.
2. RIG-I undergoes a conformational change, is ubiquitinated, and interacts with MAVS.
3. MAVS filaments recruit TBK1, which phosphorylates IRF3.
4. IFN-β is produced and signals in an autocrine and paracrine manner through IFNAR and JAK-STAT, producing an antiviral state with ISGs.

**Example: Quantifying pathway activation (illustrative computation)**

A common approach to quantify reporter activation is fold change over unstimulated control:

$$\text{Fold induction} = \frac{\text{Signal}_{\text{stimulated}}}{\text{Signal}_{\text{unstimulated}}}$$

For a luciferase reporter assay using an NF-κB-driven reporter in HEK293 cells expressing TLR4, MD-2, and CD14:

```python
unstimulated = [1200, 1100, 1300]   # relative light units (illustrative)
lps_treated  = [48000, 51000, 45000]
baseline = sum(unstimulated) / len(unstimulated)
fold = [x / baseline for x in lps_treated]
print([round(f, 1) for f in fold])
print(round(sum(fold) / len(fold), 1))
```

**Output**

```plaintext
[40.0, 42.5, 37.5]
40.0
```

The values are illustrative and do not represent actual experimental data.

---

### Experimental Approaches

| Method | Purpose |
| --- | --- |
| Reporter cell lines (HEK-Blue, NF-κB or IRF-luciferase) | Test ligand specificity and receptor activity |
| Knockout and knock-in mice, CRISPR-Cas9 knockouts | Define receptor and adaptor function *in vivo* and in cells |
| Cytokine measurement (ELISA, multiplex, intracellular staining) | Quantify downstream output |
| Immunoblot of phospho-proteins (p-IRF3, p-IκB, p-TBK1, p-p65) | Track signaling activation |
| qPCR and RNA-seq of ISGs and cytokines | Profile transcriptional response |
| ASC speck imaging, caspase-1 activity assays, LDH release | Evaluate inflammasome activation and pyroptosis |
| Co-immunoprecipitation and structural biology (X-ray crystallography, cryo-EM) | Map receptor-ligand and adaptor interactions |
| Ligand panels (Pam3CSK4 for TLR1/2, FSL-1 for TLR2/6, poly(I:C) for TLR3/MDA5, LPS for TLR4, flagellin for TLR5, R848 for TLR7/8, CpG ODN for TLR9, 3p-hpRNA for RIG-I, cGAMP for STING) | Probe specific pathways |

---

### Illustration: Cellular Locations of PRR Families

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" width="640" height="400" role="img" aria-label="Cellular locations of pattern recognition receptors">
<rect x="0" y="0" width="640" height="400" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">PRR Localization in a Cell (svg_diagram)</text>
<ellipse cx="320" cy="215" rx="285" ry="155" fill="#fdf6e3" stroke="#555555" stroke-width="2" />
<text x="320" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Plasma membrane / extracellular side</text>
<rect x="70" y="95" width="150" height="40" fill="#90caf9" stroke="#555555" />
<text x="145" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Surface TLRs: 1, 2, 4, 5, 6</text>
<text x="145" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">CLRs, scavenger receptors</text>
<rect x="420" y="95" width="150" height="40" fill="#fff59d" stroke="#555555" />
<text x="495" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Soluble PRRs outside cell:</text>
<text x="495" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">MBL, CRP, LBP, SP-A/D</text>
<ellipse cx="145" cy="235" rx="85" ry="42" fill="#c5e1a5" stroke="#555555" />
<text x="145" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Endosome</text>
<text x="145" y="242" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">TLR3, TLR7, TLR8, TLR9</text>
<text x="145" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">(endosomal TLR4 signaling)</text>
<rect x="245" y="180" width="170" height="110" fill="#ffccbc" stroke="#555555" />
<text x="330" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Cytosol</text>
<text x="330" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">NLRs: NOD1, NOD2</text>
<text x="330" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Inflammasomes: NLRP3, NLRC4, AIM2</text>
<text x="330" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">RLRs: RIG-I, MDA5</text>
<text x="330" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">cGAS, caspase-4/5</text>
<ellipse cx="505" cy="235" rx="70" ry="38" fill="#ce93d8" stroke="#555555" />
<text x="505" y="231" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Mitochondrion</text>
<text x="505" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">MAVS (adaptor)</text>
<ellipse cx="330" cy="330" rx="75" ry="28" fill="#b0bec5" stroke="#555555" />
<text x="330" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Endoplasmic reticulum</text>
<text x="330" y="343" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">STING (adaptor)</text>

<text x="320" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#000000`">Schematic only; not to scale</text>

</svg>

---

### Common Misconceptions

- **"PRRs only recognize pathogens."** PRRs also detect host-derived DAMPs and altered self, which drives sterile inflammation.
- **"TLRs are the only PRRs."** TLRs are one of several families; cytosolic and soluble PRRs are equally important for many pathogens.
- **"PRR signaling always causes inflammation."** Outputs vary. Some pathways drive interferon responses, some drive phagocytosis or autophagy, and regulatory mechanisms and tolerance limit responses.
- **"Innate receptors are completely non-specific."** They are broadly specific for molecular classes and show considerable ligand discrimination (for example, TLR5 for flagellin, TLR9 for unmethylated CpG DNA).
- **"The receptors are the same in all species."** TLR repertoires, ligand specificities, and inflammasome sensors differ between humans and mice, so extrapolation requires care.
- **"IL-1β is secreted by classical secretion."** IL-1β lacks a signal peptide and is released through gasdermin D pores or cell lysis, not the classical ER-Golgi route.

---

### Study Summary

| Family | Location | Ligand examples | Adaptor or effector | Main outcome |
| --- | --- | --- | --- | --- |
| TLRs | Surface/endosome | LPS, flagellin, lipopeptides, dsRNA, ssRNA, CpG DNA | MyD88, TRIF | NF-κB, IRFs, cytokines, type I IFN |
| CLRs | Surface | β-glucan, mannans, trehalose dimycolate | Syk, CARD9 | Antifungal and anti-mycobacterial responses |
| NLRs (NOD1/2) | Cytosol | Peptidoglycan fragments | RIPK2 | NF-κB, MAPK |
| Inflammasomes | Cytosol | Toxins, crystals, flagellin, DNA, cytosolic LPS | ASC, caspase-1 | IL-1β/IL-18 maturation, pyroptosis |
| RLRs | Cytosol | Viral RNA | MAVS | Type I and III IFN |
| cGAS-STING | Cytosol/ER | Cytosolic dsDNA, cyclic dinucleotides | STING, TBK1, IRF3 | Type I IFN, NF-κB |
| Scavenger receptors | Surface | Modified lipoproteins, bacterial ligands | Various | Uptake, co-signaling |
| Soluble PRRs | Extracellular | Microbial carbohydrates, lipids | Complement, opsonization | Opsonization, complement activation |

**Conclusion**

Pattern recognition receptors give the innate immune system a compact set of sensors that cover extracellular, endosomal, and cytosolic compartments. Their ligand specificities, adaptor usage, and transcriptional outputs shape the quality of the immune response, from inflammatory cytokines and antiviral interferons to pyroptotic cell death and dendritic cell maturation. Genetic defects reveal their non-redundant roles in human infection, and their dysregulation underlies autoinflammatory and autoimmune disease. This makes PRR pathways important targets for vaccines, adjuvants, and immunomodulatory therapies.

**Related Topics**

- Toll-like receptor structural biology and MyD88 Myddosome assembly
- Inflammasome biology, pyroptosis, and gasdermin pores
- Type I interferon signaling and the JAK-STAT pathway
- Innate immune cells and their effector functions
- The complement system and lectin pathway
- Cytokines, chemokines, and the acute-phase response
- Antigen-presenting cells and the link to adaptive immunity
- Autoinflammatory diseases and interferonopathies
- Vaccine adjuvants and innate immune stimulation
- Viral and bacterial immune evasion strategies
- Trained immunity and epigenetic reprogramming of innate cells
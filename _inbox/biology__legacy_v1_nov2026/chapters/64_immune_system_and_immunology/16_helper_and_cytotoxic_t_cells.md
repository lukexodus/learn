## Helper and Cytotoxic T Cells


### Overview

**Helper T cells** (CD4⁺ T cells) and **cytotoxic T cells** (CD8⁺ T lymphocytes, CTLs) are the two principal effector arms of cell-mediated adaptive immunity. Both are αβ T cells whose receptors (TCRs) recognize short peptides displayed on major histocompatibility complex (MHC) molecules. CD4⁺ cells recognize peptide:MHC class II (pMHC II), and CD8⁺ cells recognize peptide:MHC class I (pMHC I). This MHC restriction is established during thymic positive selection (the process in which thymocytes whose TCRs bind self-MHC with low to moderate affinity survive and commit to the CD4 or CD8 lineage).

| Feature | Helper T cells (CD4⁺) | Cytotoxic T cells (CD8⁺) |
| --- | --- | --- |
| Co-receptor | CD4 | CD8αβ |
| MHC restriction | Class II (APCs: dendritic cells, macrophages, B cells) | Class I (nearly all nucleated cells) |
| Antigen source | Mostly exogenous (endocytosed) antigens; also cross-presentation exceptions | Mostly endogenous (cytosolic) antigens; cross-presentation of exogenous antigens by specialized DCs |
| Principal function | Orchestrate immune responses via cytokines and contact-dependent signals | Kill infected, transformed, or damaged cells |
| Key transcription factors | ThPOK (*Zbtb7b*), lineage-specific T-bet, GATA3, RORγt, Bcl6, Foxp3 | Runx3, Eomes, T-bet, Blimp-1 |
| Hallmark effector molecules | Cytokines (IFN-γ, IL-4, IL-17, IL-21), CD40L | Perforin, granzymes, FasL, IFN-γ, TNF |

**Key Points**

- Naive T cells require three signals for full activation: TCR recognition (Signal 1), co-stimulation (Signal 2), and polarizing cytokines (Signal 3).
- CD4⁺ T cells differentiate into several functionally distinct subsets, and CD8⁺ T cells differentiate into effector and memory populations.
- CD4⁺ help is required to license dendritic cells and to sustain CD8⁺ T cell responses and memory in many settings.
- Killing by CTLs is antigen-specific, contact-dependent, and largely spares bystander cells.

### Antigen Presentation Pathways (Refresher)

**MHC class I pathway.** Cytosolic proteins are degraded by the proteasome (or immunoproteasome, in which β1i/β2i/β5i subunits replace the constitutive catalytic subunits under interferon exposure). Peptides are transported into the endoplasmic reticulum by TAP1/TAP2, trimmed by ERAP1/ERAP2, and loaded onto MHC I with the peptide-loading complex (tapasin, calreticulin, ERp57). Stable peptide:MHC I complexes traffic to the cell surface.

**MHC class II pathway.** Exogenous antigens are internalized into endosomes, and proteolysis (cathepsins) generates peptides. The invariant chain (Ii) blocks the peptide groove of newly synthesized MHC II until the MIIC compartment, where Ii is processed to CLIP and replaced by antigenic peptide with the catalytic help of HLA-DM (H-2M in mice).

**Cross-presentation.** Specialized dendritic cells (in mice, the **cDC1** subset, defined by XCR1, CD8α/CD103, and dependence on BATF3 and IRF8; human equivalents express XCR1 and CLEC9A) can present exogenous antigen on MHC I. This is essential for priming CD8⁺ T cells against viruses that do not infect DCs and against tumors.

### T Cell Activation

#### Three-Signal Model

| Signal | Molecules | Consequence |
| --- | --- | --- |
| **Signal 1** | TCR:CD3 complex binding pMHC, with CD4 or CD8 co-receptor engaging MHC | Initiates proximal signaling (Lck, ZAP-70, LAT, SLP-76) |
| **Signal 2** | CD28 binding CD80/CD86; ICOS, OX40, 4-1BB, CD27 as additional costimulators | Lowers activation threshold, supports survival (Bcl-xL) and IL-2 production |
| **Signal 3** | Cytokines (e.g., IL-12, IL-4, IL-6, TGF-β, IL-23, type I IFN) | Directs differentiation programs |

Signal 1 without Signal 2 can induce **anergy** (a state of functional unresponsiveness). Inhibitory receptors (CTLA-4, PD-1, LAG-3, TIM-3, TIGIT) provide checkpoints that limit activation.

#### Proximal Signaling Cascade

```mermaid
flowchart TD
    A["TCR binds pMHC; CD4 or CD8 co-receptor brings Lck"] --> B["Lck phosphorylates ITAMs on CD3 and zeta chains"]
    B --> C["ZAP-70 recruited and phosphorylated"]
    C --> D["LAT and SLP-76 signalosome forms"]
    D --> E["PLC-gamma1 activation"]
    E --> F["PIP2 cleaved to IP3 and DAG"]
    F --> G["IP3: Ca2+ release, calcineurin, NFAT"]
    F --> H["DAG: PKC-theta, NF-kB"]
    F --> I["DAG: RasGRP, Ras, ERK, AP-1"]
    D --> J["CD28: PI3K, Akt, mTOR"]
    G --> K["IL-2 gene transcription, proliferation, differentiation"]
    H --> K
    I --> K
    J --> K
```

The calcium–calcineurin–NFAT branch is the target of the immunosuppressants **cyclosporine A** and **tacrolimus** (FK506), and mTOR is the target of **sirolimus** (rapamycin).

#### Immunological Synapse

At the T cell–APC interface a structured **immunological synapse** forms. In its classical description, a central supramolecular activation cluster (cSMAC) contains the TCR and pMHC, surrounded by a peripheral ring (pSMAC) rich in LFA-1:ICAM-1 integrin interactions, and an outer distal ring (dSMAC) containing CD45. Synapse formation focuses signaling and, in CTLs, directs lytic granule release.

#### Clonal Expansion Kinetics

Activated T cells proliferate rapidly, with IL-2 acting in an autocrine and paracrine manner through the high-affinity IL-2 receptor (CD25/CD122/CD132). The cell number after $n$ divisions is:

$$N(n) = N_0 \cdot 2^{n}$$

**Example**

Suppose 100 naive CD8⁺ precursor cells divide an average of 15 times during an acute viral infection (illustrative; real numbers depend on antigen, dose, and infection):

```python
n0 = 100
divisions = 15
print(n0 * 2**divisions)
```

**Output**



```
3276800
```

That is about $3.3 \times 10^{6}$ effector cells. After antigen clearance, a large majority die by apoptosis during the **contraction phase** (commonly cited as roughly 90–95%; it varies), and survivors form memory.

### Helper T Cells (CD4⁺)

#### Core Functions

- Secrete cytokines that direct other immune cells
- Provide **CD40L (CD154)** signals to B cells and dendritic cells
- Promote B cell class switching, germinal center reactions, and antibody affinity maturation
- Enhance macrophage microbicidal activity
- Support CD8⁺ T cell expansion and memory formation
- Regulate immune responses (Treg subset)

#### Differentiation into Subsets

Naive CD4⁺ T cells, depending on the cytokine environment and signal strength, differentiate into distinct lineages defined by "master" transcription factors and signature cytokines.

| Subset | Inducing cytokines | Master regulator(s) | Signature effector cytokines | Main functions | Representative pathology when dysregulated |
| --- | --- | --- | --- | --- | --- |
| **Th1** | IL-12, IFN-γ | T-bet (*Tbx21*), STAT4, STAT1 | IFN-γ, TNF, IL-2 | Intracellular pathogens (viruses, mycobacteria); macrophage activation | Organ-specific autoimmunity (e.g., type 1 diabetes, multiple sclerosis contributions) |
| **Th2** | IL-4 | GATA3, STAT6 | IL-4, IL-5, IL-13 | Helminths, IgE responses, eosinophil recruitment | Allergy, asthma |
| **Th17** | TGF-β + IL-6 (and IL-1β, IL-21); IL-23 for stabilization | RORγt, STAT3 | IL-17A/F, IL-22, GM-CSF | Extracellular bacteria and fungi, mucosal defense; neutrophil recruitment | Psoriasis, inflammatory bowel disease, rheumatoid arthritis |
| **Tfh** | IL-6, IL-21, ICOS signaling | Bcl6 | IL-21, IL-4 (in context), CD40L, ICOS | Help B cells in germinal centers | Autoantibody-driven disease (e.g., lupus) |
| **Treg (iTreg/tTreg)** | TGF-β + IL-2 (induced); thymic selection (natural) | Foxp3 | IL-10, TGF-β, IL-35, CTLA-4, CD25 consumption of IL-2 | Suppress immune responses; maintain tolerance | IPEX syndrome (*FOXP3* mutation), autoimmunity |
| **Th9** | TGF-β + IL-4 | PU.1, IRF4 | IL-9 | Helminth defense; allergic inflammation | Asthma contributions |
| **Th22** | IL-6, TNF | AhR | IL-22 | Epithelial barrier and repair | Skin inflammation |

The pattern is a **simplification**: subsets show plasticity and overlap (e.g., Th17 cells converting to a Th1-like state, Tregs losing Foxp3, and cells co-expressing markers). [Inference] The classification is best treated as a spectrum of functional states and not as strictly fixed lineages.

#### Cross-Regulation

Cytokines from one subset typically inhibit others:

- IFN-γ promotes Th1 and suppresses Th2 and Th17.
- IL-4 promotes Th2 and suppresses Th1.
- TGF-β in the absence of IL-6 favors Treg, and with IL-6 favors Th17.

```mermaid
flowchart TD
    N["Naive CD4+ T cell"] -->|"IL-12, IFN-g"| Th1["Th1: T-bet, IFN-g"]
    N -->|"IL-4"| Th2["Th2: GATA3, IL-4, IL-5, IL-13"]
    N -->|"TGF-b + IL-6, IL-23"| Th17["Th17: RORgt, IL-17, IL-22"]
    N -->|"IL-6, IL-21, ICOS"| Tfh["Tfh: Bcl6, IL-21, CD40L"]
    N -->|"TGF-b + IL-2"| Treg["iTreg: Foxp3, IL-10, TGF-b"]
    Th1 -. "IFN-g inhibits" .-> Th2
    Th2 -. "IL-4 inhibits" .-> Th1
    Treg -. "suppresses" .-> Th1
    Treg -. "suppresses" .-> Th17
```

#### Helper Cell Effector Mechanisms

**Th1: macrophage activation.** CD4⁺ Th1 cells with CD40L and IFN-γ activate macrophages, upregulating iNOS (nitric oxide), reactive oxygen species, and phagolysosome fusion. This is critical for defense against *Mycobacterium tuberculosis*. Defects in the IL-12/IFN-γ axis (e.g., *IL12RB1*, *IFNGR1*, *STAT1* mutations) cause **Mendelian susceptibility to mycobacterial disease (MSMD)**.

**Th2: allergic and anti-helminth responses.** IL-4 and IL-13 drive IgE class switching and mucus production, IL-5 drives eosinophil differentiation and activation, and IL-13 promotes goblet cell hyperplasia and smooth muscle contraction.

**Th17: barrier defense.** IL-17 induces epithelial cells and fibroblasts to produce G-CSF, IL-8 (CXCL8), and antimicrobial peptides, recruiting neutrophils. Defects in the Th17 pathway (*STAT3* mutations in hyper-IgE syndrome, *IL17RA*, *IL17F*) cause chronic mucocutaneous candidiasis and staphylococcal infections.

**Tfh: B cell help in the germinal center.** Tfh cells express **CXCR5** (homing to B cell follicles), PD-1, ICOS, and Bcl6. Cognate CD40L–CD40 and cytokine (IL-21, IL-4) signals drive B cell proliferation, somatic hypermutation selection, class switching, and plasma and memory B cell differentiation. Defects in CD40L cause **X-linked hyper-IgM syndrome**.

**Treg: suppression mechanisms.**

| Mechanism | Description |
| --- | --- |
| IL-2 consumption | High CD25 expression sequesters IL-2 from effector cells |
| Inhibitory cytokines | IL-10, TGF-β, IL-35 |
| Contact-dependent inhibition | CTLA-4 strips CD80/CD86 from APCs (trans-endocytosis) |
| Metabolic disruption | CD39/CD73 generate adenosine |
| Cytolysis | Granzyme-dependent killing of effectors (in some contexts) |

#### CD4⁺ Cytotoxic and Other Variants

A subset of CD4⁺ T cells can express granzymes and perforin and kill MHC II-expressing targets. These cells appear in chronic viral infections (e.g., CMV) and some tumors. The extent of their contribution is context-dependent. Other CD4⁺ variants include Th1-like Tr1 cells (IL-10-producing, Foxp3⁻) and exhausted populations in chronic infection.

#### HIV and CD4⁺ T Cell Dependence

HIV-1 uses CD4 as its primary receptor with CCR5 or CXCR4 as co-receptors, infecting and depleting CD4⁺ T cells. Loss of CD4⁺ help leads to **acquired immunodeficiency syndrome (AIDS)**, characterized by opportunistic infections. Individuals homozygous for the *CCR5-Δ32* allele have substantially reduced susceptibility to R5-tropic strains.

### Cytotoxic T Cells (CD8⁺)

#### Activation and Licensing

Naive CD8⁺ cells recognize pMHC I on professional APCs (often cross-presenting cDC1). Full activation depends on costimulation, and in many settings on **CD4⁺ T cell "help"** delivered by **licensing** of the DC: CD4⁺ T cells engage CD40 on DCs through CD40L, enhancing CD80/CD86, IL-12, and IL-15 production and cross-presentation. CD4 help also supports secondary expansion and long-term memory (to a degree that depends on infection type, with some infections generating CD4-independent primary responses).

#### Effector Differentiation

Effector CTLs upregulate T-bet, Eomes, Blimp-1, and Runx3, and acquire cytolytic granules containing perforin and granzymes. Strong inflammatory signals (IL-12, high antigen) favor terminal effector cells (KLRG1^hi IL-7R^lo), whereas weaker signals favor memory precursor effector cells (KLRG1^lo IL-7R^hi) that later form memory.

#### Mechanisms of Target Cell Killing

CTLs kill by two principal routes, plus cytokine effects.

**1. Granule exocytosis pathway (perforin/granzyme).**

1. TCR engagement of the target pMHC I and LFA-1 adhesion create a tight conjugate and synapse.
2. The centrosome and microtubule-organizing center polarize toward the synapse, delivering **lytic granules** by kinesin-dependent transport.
3. Granules fuse with the plasma membrane at a secretory domain of the synapse, releasing contents into the synaptic cleft.
4. **Perforin** (a pore-forming protein, with structural similarity to complement C9) facilitates delivery of **granzymes** into the target cell. Current models favor perforin pores or membrane repair-triggered endocytosis and endosomal release; the exact route is debated.
5. **Granzyme B** cleaves substrates after aspartate residues, directly activating caspase-3 and cleaving Bid (engaging the mitochondrial pathway). **Granzyme A** induces caspase-independent single-strand DNA nicking.
6. The target undergoes apoptosis, and the CTL detaches, remaining viable to attack further targets (serial killing).

**2. Fas–FasL pathway.** Activated CTLs express **FasL (CD95L)**, which engages Fas (CD95) on the target, recruiting FADD and caspase-8 to form the DISC and activating the caspase cascade. This pathway is particularly relevant for regulation of lymphocyte numbers (activation-induced cell death).

**3. Cytokine-mediated effects.** IFN-γ increases MHC I expression and antigen processing machinery in neighboring cells, and TNF contributes to target cell death in some settings.

```mermaid
flowchart LR
    A["CTL recognizes pMHC I on target"] --> B["Synapse formation: TCR, LFA-1 and ICAM-1"]
    B --> C["MTOC polarizes toward target"]
    C --> D["Lytic granule release"]
    D --> E["Perforin and granzymes enter target"]
    E --> F["Granzyme B activates caspase-3 and Bid"]
    F --> G["Target apoptosis"]
    B --> H["FasL engages Fas on target"]
    H --> I["FADD, caspase-8, caspase-3"]
    I --> G
```

**Self-protection of CTLs.** CTLs avoid damaging themselves through mechanisms including lysosomal membrane protection (cathepsin B at the cell surface is implicated in perforin inactivation) and perforin and granzyme packaging within serglycin-containing, acidic granules that keep perforin inactive until release. These protective details are active research areas.

#### Cytotoxic Granule Defects

| Condition | Gene | Defect |
| --- | --- | --- |
| Familial hemophagocytic lymphohistiocytosis type 2 (FHL2) | *PRF1* | Perforin deficiency |
| FHL3 | *UNC13D* | Granule priming defect |
| FHL4 | *STX11* | Syntaxin-11 (granule fusion) |
| FHL5 | *STXBP2* | Munc18-2 |
| Chediak-Higashi syndrome | *LYST* | Lysosome-related organelle trafficking defect |
| Griscelli syndrome type 2 | *RAB27A* | Granule docking defect |

Cytotoxic dysfunction in these conditions causes uncontrolled immune activation and hemophagocytic lymphohistiocytosis (HLH).

### Comparison of Killing Mechanisms

| Feature | Perforin/granzyme | Fas–FasL |
| --- | --- | --- |
| Trigger | Granule release at synapse | Membrane-bound or soluble FasL binding to Fas |
| Speed | Rapid (minutes) | Slower (hours) |
| Target cell requirement | Antigen-bearing target | Fas-expressing cell |
| Key effectors | Granzymes A/B, perforin | FADD, caspase-8 |
| Role | Main route for killing infected and tumor cells | Immune regulation, contraction, some target killing |

### Memory T Cells

After antigen clearance, a subset of T cells persists as long-lived **memory T cells** that respond faster and more strongly upon re-exposure.

| Memory subset | Phenotype (human, typical) | Location | Features |
| --- | --- | --- | --- |
| **Central memory (T_CM)** | CCR7⁺ CD62L⁺ CD45RA⁻ | Lymph nodes, blood | High proliferative capacity; less immediate effector function |
| **Effector memory (T_EM)** | CCR7⁻ CD62L⁻ CD45RA⁻ | Blood, peripheral tissues | Immediate effector function |
| **Tissue-resident memory (T_RM)** | CD69⁺ CD103⁺ (often, especially CD8) | Skin, gut, lung, and other tissues | Do not recirculate; front-line local protection |
| **T_EMRA** | CCR7⁻ CD45RA⁺ | Blood | Terminally differentiated effector memory; often cytotoxic |

Homeostatic maintenance depends on **IL-7** and **IL-15** (for CD8⁺ memory), and IL-7 for CD4⁺ memory. CD4⁺ memory subsets mirror lineages (memory Th1, Th2, Th17, Tfh) with partially overlapping phenotypes.

### Exhaustion and Regulation

Under persistent antigen stimulation (chronic infection, cancer), T cells can become **exhausted**: they progressively lose cytokine production, proliferative ability, and cytotoxicity, and sustain high expression of inhibitory receptors (PD-1, TIM-3, LAG-3, TIGIT, CTLA-4). Transcription factors **TOX** and **NR4A** family members are involved in establishing the exhaustion program. A progenitor-like exhausted population expressing **TCF-1** (*Tcf7*) responds to PD-1 blockade by generating a burst of effector-like progeny, which is a central concept in checkpoint immunotherapy.

**Regulation of T cell responses**

- **CTLA-4** outcompetes CD28 for CD80/CD86 binding
- **PD-1** binds PD-L1/PD-L2 and recruits SHP-2 to dampen TCR/CD28 signaling
- Tregs suppress effectors
- **Activation-induced cell death (AICD)** via Fas–FasL removes excess activated cells
- IL-2 withdrawal triggers Bim-dependent apoptosis

### Quantitative Perspectives

#### Precursor Frequency

The number of naive T cells specific for a given epitope is small. Typical estimates in mice are on the order of 10–1000 cells per epitope in a whole animal (varying by epitope and method). The ratio of expansion to precursor yields the observed response magnitude:

$$\text{Fold expansion} = \frac{N_{\text{peak}}}{N_{\text{precursor}}}$$

CD8⁺ T cell responses can expand by $10^{4}$ to $10^{5}$-fold (acute infections in mice, approximate), and CD4⁺ T cell expansion is often lower, roughly $10^{2}$ to $10^{3}$-fold (approximate).

#### Cytotoxicity Assay Calculation

The classical **chromium-51 release assay** (and its modern fluorescent or impedance-based analogs) quantifies CTL killing. Specific lysis is calculated as:

$$\%\ \text{Specific lysis} = \frac{\text{Experimental release} - \text{Spontaneous release}}{\text{Maximum release} - \text{Spontaneous release}} \times 100$$

**Example**

```python
experimental = 3200   # counts per minute
spontaneous = 400
maximum = 6000

specific_lysis = (experimental - spontaneous) / (maximum - spontaneous) * 100
print(f"{specific_lysis:.1f}% specific lysis")
```

**Output**



```
50.0% specific lysis
```

A typical experiment tests multiple effector-to-target (E:T) ratios (e.g., 40:1, 20:1, 10:1), and the lysis curve is expected to decline as the E:T ratio drops.

### Experimental Methods

| Method | Purpose |
| --- | --- |
| **Flow cytometry** (CD3, CD4, CD8, CD44, CD62L, CCR7, CD45RA) | Phenotyping subsets and activation states |
| **Intracellular cytokine staining (ICS)** | Quantify cytokine-producing cells after restimulation |
| **ELISpot** | Count antigen-specific cytokine-secreting cells |
| **MHC tetramer/multimer staining** | Directly enumerate antigen-specific T cells |
| **Cytotoxicity assays** (⁵¹Cr release, calcein-AM, flow-based, xCELLigence) | Quantify killing |
| **CFSE or CellTrace dilution** | Track proliferation |
| **TCR sequencing and single-cell RNA-seq** | Clonality and transcriptional states |
| **Adoptive transfer with TCR transgenic cells (OT-I, OT-II)** | Follow antigen-specific responses in vivo |
| **Gene-targeted mice** (e.g., *Cd4*⁻/⁻, *Cd8a*⁻/⁻, *Prf1*⁻/⁻, *Tbx21*⁻/⁻) | Define molecular requirements |
| **Depleting antibodies** | Remove CD4⁺ or CD8⁺ populations in vivo |

### Clinical Relevance and Therapeutics

| Area | Relevance |
| --- | --- |
| **Vaccines** | Induce CD4⁺ help and CD8⁺ memory (e.g., mRNA and viral-vector vaccines engage both arms, with CD4⁺ responses supporting antibody quality) |
| **Viral infections** | CD8⁺ CTLs clear infected cells (influenza, EBV, CMV); CD4⁺ help sustains responses |
| **Cancer immunotherapy** | Checkpoint inhibitors (anti-PD-1, anti-PD-L1, anti-CTLA-4) restore T cell function; tumor-infiltrating lymphocyte (TIL) therapy; **CAR-T cells** (engineered CD8⁺ and CD4⁺ T cells) |
| **Transplantation** | CD8⁺ and CD4⁺ alloreactive T cells mediate rejection; calcineurin inhibitors, mTOR inhibitors, and anti-T cell antibodies (e.g., ATG, anti-CD3) suppress them |
| **Autoimmunity** | Autoreactive Th1/Th17 cells and CTLs (e.g., in type 1 diabetes, multiple sclerosis, rheumatoid arthritis, psoriasis); biologics target cytokines (IL-17, IL-23, TNF) |
| **Allergy and asthma** | Th2 cytokines; anti-IL-5, anti-IL-4Rα (dupilumab), anti-IgE therapies |
| **Immunodeficiency** | HIV/AIDS (CD4 loss), SCID, MHC class II deficiency (reduced CD4⁺), TAP deficiency (reduced CD8⁺), CD40L deficiency |
| **Graft-versus-host disease (GVHD)** | Donor T cells attack recipient tissues after hematopoietic stem cell transplant |
| **Cytokine release syndrome** | Occurs with CAR-T and T cell engager therapies due to massive T cell activation |

#### Immune Evasion by Pathogens and Tumors

| Strategy | Examples |
| --- | --- |
| MHC I downregulation | HSV ICP47 (blocks TAP), CMV US2/US11 (target MHC I for degradation), tumor loss of B2M or HLA |
| Antigenic variation | Influenza drift, HIV escape mutations in CTL epitopes |
| Immune checkpoint upregulation | Tumor PD-L1 expression |
| Immunosuppressive microenvironment | Tregs, MDSCs, TGF-β, IL-10, adenosine |
| Interference with Fas or granzyme pathways | Viral serpins and caspase inhibitors |

MHC I downregulation increases susceptibility to NK cell killing through "missing-self" recognition, a counterbalancing innate mechanism.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| CD4⁺ T cells only "help" and never kill | A minority of CD4⁺ T cells have cytotoxic function, and Tregs can suppress by cytolysis in certain contexts |
| CD8⁺ T cells recognize only intracellular pathogens | They recognize any MHC I-presented peptide, including tumor antigens, alloantigens, and cross-presented exogenous antigens |
| Th subsets are fixed, permanent lineages | Substantial plasticity exists, especially for Th17, Treg, and Tfh |
| CTLs die after killing a target | CTLs can serially kill multiple targets |
| CD4 and CD8 are simply "markers" | They are co-receptors that stabilize TCR–pMHC interaction and recruit Lck to the TCR complex |
| T cells directly recognize free, intact antigen | They recognize processed peptide fragments displayed on MHC (or lipids on CD1, metabolites on MR1 for unconventional T cells) |
| Antibodies and T cells work independently | Antibody responses to protein antigens generally require CD4⁺ Tfh help |

### Study Checklist

- Distinguish CD4⁺ and CD8⁺ T cells by MHC restriction, co-receptor, antigen source, and effector function.
- Describe the three-signal model and the proximal TCR signaling cascade through to NFAT, NF-κB, and AP-1.
- List the major CD4⁺ subsets with their inducing cytokines, master transcription factors, and effector functions.
- Explain how Tfh cells support germinal center responses and what happens when CD40L is defective.
- Describe the perforin/granzyme and Fas–FasL killing pathways and the steps of the lytic synapse.
- Explain DC licensing and cross-presentation in CD8⁺ T cell priming.
- Compare memory subsets (T_CM, T_EM, T_RM) and the roles of IL-7 and IL-15.
- Define T cell exhaustion and explain the basis of checkpoint blockade.
- Calculate clonal expansion ($N = N_0 \cdot 2^{n}$) and percent specific lysis.
- Link immunodeficiencies (HIV, FHL, hyper-IgM, MSMD) to the defective helper or cytotoxic pathways.

**Conclusion**

Helper and cytotoxic T cells together provide the core of cell-mediated adaptive immunity. CD4⁺ helper T cells coordinate the response by differentiating into specialized subsets (Th1, Th2, Th17, Tfh, Treg, and others) that shape the activity of macrophages, B cells, and other T cells, while CD8⁺ cytotoxic T cells directly eliminate infected and malignant cells through perforin/granzyme and Fas–FasL pathways. Their activation depends on antigen presentation by MHC class II and class I, costimulation, and cytokine cues, and their regulation through checkpoints, Tregs, and activation-induced cell death prevents damage to host tissues. Disruption at any point, whether through genetic defects, infection such as HIV, tumor evasion, or loss of tolerance, produces immunodeficiency, chronic infection, cancer progression, or autoimmunity, and this is why these cell types are central targets of vaccines and modern immunotherapies.

**Related Topics**

- TCR signaling and the immunological synapse in depth
- MHC class I and II antigen processing and presentation
- Dendritic cell subsets and cross-presentation
- CD4⁺ T cell subset plasticity and transcriptional regulation
- Germinal center reaction and Tfh–B cell interactions
- Regulatory T cells and peripheral tolerance
- T cell memory formation and maintenance
- T cell exhaustion and immune checkpoint blockade
- CAR-T cell therapy and TCR-engineered T cells
- NK cells and innate lymphoid cells
- Cytokine signaling (JAK–STAT) in lymphocytes
- HIV pathogenesis and primary immunodeficiencies
## Antigen Presentation


### Overview

**Antigen presentation** is the process by which cells display fragments of antigens, usually short peptides, on their surface in complexes with specialized molecules so that T lymphocytes can detect them. T cells cannot recognize free, intact antigen. Their T-cell receptors (TCRs) recognize a composite surface made of a **peptide bound to a Major Histocompatibility Complex (MHC) molecule**, called a peptide–MHC complex (pMHC).

**Foundations refresher**

- **MHC class I** (HLA-A, -B, -C in humans) is a heterodimer of a polymorphic heavy chain and β2-microglobulin. It has a closed-ended groove that binds peptides of about 8–10 residues. It is found on nearly all nucleated cells and is recognized by **CD8+** T cells.
- **MHC class II** (HLA-DR, -DQ, -DP) is a heterodimer of α and β chains with an open-ended groove that binds peptides of about 13–25 residues. It is found mainly on professional antigen-presenting cells (APCs) and is recognized by **CD4+** T cells.
- The **TCR** (αβ in most T cells) binds pMHC with modest affinity. Dissociation constants of about 1–100 µM and short half-lives are typical. The coreceptors **CD8** and **CD4** bind the non-polymorphic parts of class I and class II and recruit the kinase Lck.

**Why it matters**

- It lets the adaptive immune system sample the inside of cells (class I) and the extracellular environment (class II).
- It drives T-cell development in the thymus, priming of naive T cells, effector function, and peripheral tolerance.
- It underlies vaccination, transplant rejection, autoimmunity, allergy and cancer immunotherapy.

### Types of Antigen-Presenting Cells

| APC type | MHC I | MHC II | Main role |
| --- | --- | --- | --- |
| **Conventional dendritic cells (cDC1)** | Yes | Yes (high) | Specialized for **cross-presentation** to CD8+ T cells. Human markers include XCR1, CLEC9A and CD141 (BDCA-3). Development depends on BATF3 and IRF8. |
| **Conventional dendritic cells (cDC2)** | Yes | Yes (high) | Efficient MHC class II presentation, priming of CD4+ T cells (Th2, Th17 and others, depending on context). |
| **Plasmacytoid DC (pDC)** | Yes | Lower, inducible | Mainly type I interferon production. Antigen presentation capacity is context dependent. |
| **Monocyte-derived DC** | Yes | Yes | Inflammatory settings. |
| **Langerhans cells** | Yes | Yes | Epidermal DC population (langerin-positive). |
| **Macrophages** | Yes | Yes (inducible) | Efficient phagocytosis and re-stimulation of effector T cells. Less effective at priming naive T cells. |
| **B cells** | Yes | Yes | Present antigen captured through the B-cell receptor (BCR) at very low antigen concentrations. Key for T-cell help in germinal centers. |
| **Thymic epithelial cells** | Yes | Yes | Positive and negative selection of developing T cells. |
| **Other nucleated cells** | Yes | Only if induced (for example by IFN-γ) | Targets of CD8+ T cells. Human endothelial cells and activated T cells can also express class II. |

**Professional vs non-professional APCs:** "professional" APCs constitutively express MHC class II **and** costimulatory molecules, which lets them activate naive T cells. A cell that presents peptide on MHC without costimulation tends to induce tolerance rather than activation.

### Pathway Overview

```mermaid
flowchart TD
    subgraph CI["MHC class I pathway (endogenous antigen)"]
        A1["Cytosolic protein"] --> A2["Proteasome or immunoproteasome"]
        A2 --> A3["TAP transport into ER"]
        A3 --> A4["Peptide loading complex"]
        A4 --> A5["Surface pMHC I"]
        A5 --> A6["CD8+ T cell"]
    end
    subgraph CII["MHC class II pathway (exogenous antigen)"]
        B1["Endocytosed antigen"] --> B2["Endosomal proteolysis"]
        B2 --> B3["HLA-DM assisted loading in MIIC"]
        B3 --> B4["Surface pMHC II"]
        B4 --> B5["CD4+ T cell"]
    end
    subgraph XP["Cross-presentation (specialized DCs)"]
        C1["Exogenous antigen"] --> C2["Phagosome"]
        C2 --> C3["Processing, cytosolic or vacuolar route"]
    end
    C3 -.-> A4
```

### MHC Class I Pathway

#### Source of Peptides

- Substrates are proteins degraded in the cytosol and nucleus, including self-proteins, viral proteins, mutated tumor proteins and **defective ribosomal products (DRiPs)**. DRiPs are newly synthesized polypeptides that are misfolded or truncated and rapidly degraded. They are thought to supply a large share of class I ligands, and estimates of the fraction of nascent proteins involved (up to about 30%) are approximate and debated.
- Only a very small fraction of generated peptides is eventually presented.
- The pathway lets the immune system sample **newly made** viral proteins within the first hours of infection, because DRiPs shorten the time between synthesis and presentation.

#### Proteasomal Processing

- The **26S proteasome** degrades ubiquitinated proteins. In the presence of IFN-γ, the catalytic β subunits are replaced to form the **immunoproteasome**:
  - β1i (LMP2, PSMB9), β2i (MECL-1, PSMB10), β5i (LMP7, PSMB8).
  - Cleavage preferences shift toward hydrophobic or basic C-termini, which suit class I anchor requirements.
- The **PA28αβ (11S)** regulator can enhance peptide production.
- The **thymoproteasome** (β5t, PSMB11) is specific to cortical thymic epithelium and contributes to positive selection of CD8+ T cells.
- Proteasomes often generate the correct C-terminus. N-terminal extensions are trimmed later in the ER.

#### TAP Transport and ER Trimming

- **TAP1/TAP2** form an ATP-dependent ABC transporter that moves peptides from the cytosol into the ER lumen. It prefers peptides of about 8–16 residues, though longer ones are transported with reduced efficiency, and favors hydrophobic or basic C-terminal residues.
- **ERAP1** (and **ERAP2**, present in humans but absent in mice) trim N-terminal extensions to produce peptides of the optimal length (8–10 residues). They can also destroy epitopes by over-trimming.
- A **TAP-independent** route exists for some peptides, for example signal-sequence-derived peptides, which support HLA-E loading.

#### Peptide Loading Complex (PLC)

| Component | Role |
| --- | --- |
| **Tapasin (TAPBP)** | Bridges TAP and the class I heavy chain, stabilizes the empty molecule, and **edits** the peptide repertoire toward stable, high-affinity binders |
| **Calreticulin** | Lectin chaperone binding the glycan of the heavy chain |
| **ERp57** | Thiol oxidoreductase that supports disulfide formation |
| **β2-microglobulin** | Required for stable folding of the heavy chain |
| **Calnexin** | Early chaperone for the nascent heavy chain before β2m binding |

- **TAPBPR** is a tapasin-related chaperone that performs peptide editing in post-ER compartments and in the cis-Golgi.
- Once a stable peptide is bound, the complex is released from the PLC and moves through the Golgi to the plasma membrane. Class I molecules without a high-affinity peptide are unstable and are degraded or recycled.

#### Regulation

- Class I expression is induced by type I and II interferons through IRF1, NF-κB and the class I transactivator **NLRC5**.
- Interferon-inducible components include LMP2, LMP7, TAP1/2, tapasin, ERAP1 and PA28, so interferon enhances the whole pathway coordinately.

### Cross-Presentation

**Cross-presentation** is the loading of **exogenous** antigen onto MHC class I. It is critical for priming CD8+ T cells against viruses that do not infect DCs and against tumors. Pathway names for the mechanisms below are conventional, and the details are still partly debated.

- **Specialized cells:** cDC1 (mouse CD8α+ and CD103+ DCs, human CD141+ DCs) are the most efficient. Other cells, such as inflammatory monocyte-derived DCs, can cross-present in some contexts.
- **Cytosolic route (TAP and proteasome dependent):** antigen escapes from the phagosome or endosome to the cytosol, is degraded by the proteasome, and peptides are loaded either in the ER or after TAP transport back into the phagosome. Proposed exit mechanisms include Sec61 and ERAD-related machinery (still debated).
- **Vacuolar route (TAP independent):** proteins are cleaved in endosomes or phagosomes (for example by cathepsin S), and peptides are loaded onto class I in the same compartment (with IRAP-positive endosomes involved in some models).
- **Phagosomal environment:** NADPH oxidase NOX2 limits acidification and proteolysis in the phagosomes of DCs, which helps preserve epitopes.
- **Outcomes:**
  - **Cross-priming:** activation of naive CD8+ T cells, which requires costimulation (often with CD4 "help" and CD40-mediated DC licensing).
  - **Cross-tolerance:** presentation in the steady state without activation leads to deletion or anergy of self-reactive CD8+ T cells.

### MHC Class II Pathway

#### Assembly and Trafficking

- In the ER, class II α and β chains assemble with the **invariant chain (Ii, CD74)**. Ii forms trimers that bind three αβ dimers, and a segment of Ii occupies the peptide groove, which prevents binding of endogenous ER peptides.
- Ii also contains targeting motifs that direct the complex to the endosomal pathway and into the **MHC class II compartment (MIIC)**, a late endosomal or lysosome-related structure.
- Proteases degrade Ii in stages. **Cathepsin S** is the main enzyme in most APCs, and **cathepsin L** is important in cortical thymic epithelium. A small fragment, **CLIP** (class II-associated invariant chain peptide), remains in the groove.

#### Antigen Processing

- Antigen is taken up by phagocytosis, macropinocytosis, receptor-mediated endocytosis, or BCR-mediated internalization in B cells.
- Endosomal acidification activates proteases (cathepsins B, D, L, S and **asparaginyl endopeptidase**/legumain). **GILT** reduces disulfide bonds to unfold proteins.
- Class II ligands are generated by trimming of longer fragments. The mature peptides are typically 13–25 residues with a 9-residue core in the groove.

#### Peptide Exchange

- **HLA-DM** (non-classical class II) catalyzes release of CLIP and **edits** the repertoire by favoring kinetically stable peptide–MHC complexes, which removes weak binders.
- **HLA-DO** modulates DM activity and is expressed in B cells and thymic epithelial cells. It is thought to influence which peptides are presented (the exact functional consequences are still being studied).
- Peptides bind via conserved hydrogen bonds between MHC residues and the **peptide backbone**, plus anchor side chains in pockets at about P1, P4, P6 and P9.

#### Alternative Routes to Class II

- **Macroautophagy** delivers cytosolic and nuclear antigens to the MIIC. The Epstein–Barr virus protein EBNA1 is a classic example.
- **LC3-associated phagocytosis (LAP)** modifies phagosomes and can affect presentation.
- **Cell-surface recycling** and direct peptide exchange also occur at some sites.

#### Regulation and Dendritic-Cell Maturation

- **CIITA** is the master regulator of class II transcription. It is constitutive in DCs and B cells and induced by IFN-γ in many other cell types.
- In **immature DCs**, the E3 ubiquitin ligase **MARCH1** ubiquitinates MHC II (and CD86) and drives their degradation, which keeps surface levels low. On **maturation**, MARCH1 is down-regulated and pMHC II accumulates on the surface with a longer half-life.

### Dendritic-Cell Life Cycle and Naive T-Cell Priming

```mermaid
flowchart TD
    A["Immature DC in peripheral tissue: high antigen uptake, low surface MHC II and costimulators"] --> B["Antigen capture by phagocytosis, macropinocytosis or receptor-mediated endocytosis"]
    B --> C["Pattern recognition receptor signaling by PAMPs or DAMPs, for example TLRs"]
    C --> D["Maturation: more surface pMHC, CD80, CD86, CD40 and CCR7, reduced antigen uptake"]
    D --> E["CCR7-guided migration through afferent lymphatics"]
    E --> F["Lymph node T-cell zone"]
    F --> G["Priming of rare antigen-specific naive T cells"]
```

- Naive T cells recirculate through lymph nodes. The frequency of naive T cells specific for a single pMHC is low, often cited on the order of $10^{-6}$ to $10^{-5}$ of the naive repertoire (approximate and system dependent), so DCs must contact many T cells to find a match. Estimates of hundreds of T-cell contacts per DC per hour are approximate.
- Small soluble antigens can also drain directly through lymph-node conduits to resident DCs.

### T-Cell Activation: The Three-Signal Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" font-family="Arial, sans-serif" font-size="12">

<rect x="0" y="0" width="760" height="420" fill="`#ffffff`" />

<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">Three-Signal Model of T-Cell Priming by an APC (svg_diagram)</text>

<ellipse cx="380" cy="100" rx="230" ry="50" fill="`#bde0fe`" stroke="`#1d3557`" stroke-width="1.5" />

<text x="380" y="95" text-anchor="middle" font-weight="bold">T cell (CD4+ or CD8+)</text>

<ellipse cx="380" cy="335" rx="300" ry="60" fill="`#ffd6a5`" stroke="`#7f4f24`" stroke-width="1.5" />

<text x="380" y="365" text-anchor="middle" font-weight="bold">Antigen-presenting cell (APC)</text>

<rect x="170" y="132" width="60" height="18" fill="`#4361ee`" />

<text x="200" y="145" text-anchor="middle" fill="`#ffffff`" font-size="11">TCR</text>

<rect x="170" y="268" width="60" height="18" fill="`#e63946`" />

<text x="200" y="281" text-anchor="middle" fill="`#ffffff`" font-size="11">pMHC</text>

<line x1="200" y1="150" x2="200" y2="268" stroke="#333" stroke-width="1.5" marker-start="url(#arrStart)" marker-end="url(#arrEnd)" />

<text x="212" y="205" font-weight="bold">Signal 1</text>

<text x="212" y="221" font-size="11">TCR-pMHC; CD4/CD8</text>

<rect x="350" y="152" width="60" height="18" fill="`#4361ee`" />

<text x="380" y="165" text-anchor="middle" fill="`#ffffff`" font-size="11">CD28</text>

<rect x="350" y="257" width="60" height="18" fill="`#e63946`" />

<text x="380" y="270" text-anchor="middle" fill="`#ffffff`" font-size="10">CD80/86</text>

<line x1="380" y1="170" x2="380" y2="257" stroke="#333" stroke-width="1.5" marker-start="url(#arrStart)" marker-end="url(#arrEnd)" />

<text x="392" y="205" font-weight="bold">Signal 2</text>

<text x="392" y="221" font-size="11">CD28-CD80/CD86</text>

<rect x="530" y="132" width="60" height="18" fill="`#4361ee`" />

<text x="560" y="145" text-anchor="middle" fill="`#ffffff`" font-size="10">Cytokine R</text>

<rect x="530" y="268" width="60" height="18" fill="`#e63946`" />

<text x="560" y="281" text-anchor="middle" fill="`#ffffff`" font-size="10">Cytokines</text>

<line x1="560" y1="268" x2="560" y2="150" stroke="#333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrEnd)" />

<text x="572" y="205" font-weight="bold">Signal 3</text>

<text x="572" y="221" font-size="11">Polarizing cytokines</text>

<text x="380" y="412" text-anchor="middle" font-size="11" fill="#555">Co-inhibitory pairs (CTLA-4 with CD80/86, PD-1 with PD-L1) dampen signal 2.</text>

</svg>

| Signal | Molecules | Function |
| --- | --- | --- |
| **Signal 1** | TCR–pMHC; CD4 or CD8 coreceptor | Specificity: antigen recognition and initiation of TCR signaling |
| **Signal 2** | CD28 with CD80/CD86 (B7); also CD40–CD40L, ICOS, OX40, 4-1BB | Costimulation: promotes survival, proliferation and IL-2 production. Absence favors **anergy** or tolerance. |
| **Signal 3** | Cytokines such as IL-12 (Th1), IL-6 with TGF-β (Th17 in mice; IL-1β and IL-23 contribute in humans), TGF-β with IL-2 (Treg), IL-21 and IL-6 (Tfh) | Polarization of effector or regulatory T-cell differentiation |

**Co-inhibitory pathways**

- **CTLA-4** on T cells outcompetes CD28 for CD80/CD86.
- **PD-1** on T cells binds PD-L1/PD-L2 on APCs and tumor cells and dampens TCR signaling. Checkpoint-blocking antibodies target these pathways.

**The immunological synapse**

- The T-cell/APC contact forms a structured interface: a central supramolecular activation cluster (cSMAC, TCR–pMHC), a peripheral ring (pSMAC, adhesion through LFA-1–ICAM-1), and a distal region (dSMAC).
- TCR signaling is sensitive: a small number of agonist pMHC can trigger responses (as few as one to ten pMHC for effector CD8+ T cells in some systems [approximate]). Models such as **kinetic proofreading** explain how the dwell time of the TCR–pMHC bond sets the response.

### Non-Peptide Antigen Presentation

| Presenting molecule | Antigen type | T-cell population | Example |
| --- | --- | --- | --- |
| **CD1a, CD1b, CD1c** (group 1) | Lipids, glycolipids | Diverse T cells | CD1b presents mycobacterial mycolic-acid-derived lipids |
| **CD1d** (group 2) | Lipids, glycolipids | **iNKT cells** | α-Galactosylceramide is a model agonist |
| **MR1** | Vitamin B (riboflavin) pathway metabolites | **MAIT cells** | 5-OP-RU |
| **Butyrophilins (BTN3A1 and BTN2A1)** | Phosphoantigens (for example HMBPP, IPP) | **Vγ9Vδ2 γδ T cells** | Sensing involves the intracellular B30.2 domain of BTN3A1 (the full mechanism is still being refined) |
| **HLA-E (and mouse Qa-1b)** | Leader peptides from other class I molecules, some pathogen peptides | NK cells (CD94/NKG2A), some CD8+ T cells | Surveillance of overall class I expression |

CD1 and MR1 are **not** encoded in the MHC locus (both are on chromosome 1 in humans) but have a similar overall fold.

### Antigen Presentation in Tolerance and Autoimmunity

- **Central tolerance:** thymic epithelial and dendritic cells present self-peptides. Self-reactive thymocytes are deleted (negative selection) or diverted to regulatory fates. **AIRE** drives expression of many tissue-restricted antigens in medullary thymic epithelial cells.
- **Peripheral tolerance:** steady-state DCs present self-antigen without strong costimulation, leading to anergy, deletion or Treg induction.
- **Mechanisms of autoimmunity** that involve presentation:
  - **Molecular mimicry:** a microbial peptide resembles a self-peptide.
  - **Post-translational modifications:** citrullinated peptides in rheumatoid arthritis (presented by HLA-DR shared-epitope alleles), and gluten peptides deamidated by tissue transglutaminase in celiac disease (presented by HLA-DQ2/DQ8).
  - **Hybrid or neo-epitopes:** for example hybrid insulin peptides in type 1 diabetes.
  - **Epitope spreading:** the response diversifies to new epitopes as tissue damage releases more antigen.
- **Allergy:** allergens are processed and presented on MHC II to Th2 cells, which supports IgE class switching.

### Pathogen and Tumor Evasion of Presentation

| Mechanism | Example | Effect |
| --- | --- | --- |
| TAP inhibition | Herpes simplex virus **ICP47**; human cytomegalovirus **US6** | Blocks peptide supply to the ER |
| Class I degradation | Cytomegalovirus **US2, US11** | Retrotranslocation of class I heavy chains for proteasomal degradation |
| ER retention | Adenovirus **E3-19K** | Retains class I in the ER |
| Surface down-regulation | HIV **Nef** (HLA-A, -B) | Removes class I from the surface, with partial sparing of HLA-C and HLA-E to limit NK-cell responses |
| Ubiquitination of MHC | Kaposi's sarcoma-associated herpesvirus **K3/K5** | Triggers endocytosis and degradation of class I |
| Interference with class II | *Mycobacterium tuberculosis* (blocks phagosome maturation and reduces class II expression) | Reduces CD4+ T-cell priming |
| Tumor escape | *B2M* mutation, HLA loss of heterozygosity, reduced antigen-processing components, reduced expression of PD-L1-independent factors | Evades CD8+ T cells and contributes to resistance to checkpoint blockade |

### Quantitative Aspects

**Binding affinity and occupancy** (simplified one-site equilibrium model)

$$K_d = \frac{k_{\text{off}}}{k_{\text{on}}}, \qquad \theta = \frac{[P]}{[P] + K_d}$$

where $\theta$ is the fraction of MHC molecules occupied at free peptide concentration $[P]$.

**Example:** with $K_d = 50\,\text{nM}$ and $[P] = 100\,\text{nM}$, then $\theta = 100/(100+50) \approx 0.67$.

**Standard free energy of binding** at 310 K ($R = 1.987\times 10^{-3}\ \text{kcal mol}^{-1}\text{K}^{-1}$):

$$\Delta G^{\circ} = RT \ln K_d$$

For $K_d = 5\times 10^{-8}\,\text{M}$: $\Delta G^{\circ} \approx 0.616 \times (-16.8) \approx -10.4\ \text{kcal/mol}$.

**Multi-step presentation probability** (a simplification that treats the steps as independent, which is not strictly true):

$$P_{\text{present}} \approx P_{\text{generation}} \cdot P_{\text{transport}} \cdot P_{\text{binding}} \cdot P_{\text{stability}}$$

**Population coverage of an epitope** that binds a set of HLA alleles with combined allele frequency $f$ (Hardy–Weinberg, one locus):

$$C = 1 - (1 - f)^2$$

**Example:** three alleles with frequencies 0.25, 0.10 and 0.05 give $f = 0.40$, so $C = 1 - 0.60^2 = 0.64$ (64% of individuals carry at least one allele).

### Practical Examples

#### Example 1: Scanning a Protein for Candidate Class I Epitopes (Toy Motif)

This script slides a 9-residue window along a sequence and keeps windows that match a **simplified** HLA-A*02:01-like anchor motif. It is a teaching illustration only. Real predictors such as NetMHCpan use trained models.

```python
P2_OK = set("LMIV")   # simplified anchor preference at position 2
P9_OK = set("VLI")    # simplified anchor preference at position 9 (C-terminus)

def candidates(seq, k=9):
    for i in range(len(seq) - k + 1):
        pep = seq[i:i + k]
        if pep[1] in P2_OK and pep[-1] in P9_OK:
            yield i + 1, pep

# Illustrative sequence containing the influenza M1 58-66 epitope
seq = "MKAGILGFVFTLTVPSE"
print(len(seq) - 9 + 1, "windows")
for start, pep in candidates(seq):
    print(start, pep)
```

**Output**



```
9 windows
4 GILGFVFTL
```

Of the nine windows, only `GILGFVFTL` satisfies both anchor rules, and it is the known HLA-A*02:01-restricted epitope.

#### Example 2: Experimental Systems and Assays

| Method | What it measures |
| --- | --- |
| **T2 cell binding assay** | T2 cells are TAP-deficient and express unstable, mostly empty HLA-A*02:01. Added peptides that bind stabilize surface HLA-A2, which is measured by flow cytometry. |
| **OT-I and OT-II transgenic T cells** | TCR-transgenic mouse T cells specific for ovalbumin peptides: OVA 257–264 (SIINFEKL) on H-2Kb for CD8+ (OT-I) and OVA 323–339 on I-Ab for CD4+ (OT-II). They are used to track antigen-specific proliferation (for example CFSE dilution). |
| **pMHC tetramers or multimers** | Fluorescent multimers bind T cells with matching TCRs, for direct identification and sorting. |
| **ELISpot and intracellular cytokine staining** | Frequency of antigen-specific T cells producing IFN-γ and other cytokines. |
| **Immunopeptidomics (LC-MS/MS)** | Elution of peptides from immunoprecipitated MHC molecules, followed by mass-spectrometric sequencing of the presented ligands. |
| **Computational prediction** | NetMHCpan and NetMHCIIpan for binding. Commonly used cutoffs are an IC50 below 500 nM for binders and a percentile rank below about 2% for weak binders (cutoffs are conventions and vary by tool and version). Proteasomal cleavage and TAP prediction tools can be added to the workflow. |

### Applications

- **Vaccines:**
  - Subunit protein vaccines depend on uptake by APCs and need **adjuvants** (for example alum, oil-in-water emulsions, TLR agonists) to induce maturation and costimulation.
  - **mRNA vaccines** lead to endogenous synthesis of antigen, which supports class I presentation, and secreted or shed antigen can be presented on class II.
  - **Dendritic-cell vaccines:** sipuleucel-T, an autologous cellular product, was approved in 2010 for metastatic castration-resistant prostate cancer.
- **Cancer immunotherapy:**
  - Somatic mutations create **neoantigens**, but only a small fraction of mutations produce peptides that are presented and immunogenic.
  - Checkpoint blockade (anti-PD-1, anti-PD-L1, anti-CTLA-4) works through the T cells that recognize presented tumor peptides.
  - **TCR-mimic therapeutics** target pMHC. For example, tebentafusp (a gp100 peptide/HLA-A*02:01-directed bispecific protein) is approved for HLA-A*02:01-positive uveal melanoma.
  - Engineered TCR-T cells depend on a defined HLA restriction.
- **Transplantation:** donor MHC is recognized through the **direct** pathway (intact donor MHC on donor APCs), the **indirect** pathway (donor peptides on recipient MHC), and the **semi-direct** pathway.
- **Drug hypersensitivity:** some drugs alter the repertoire of peptides presented, for example abacavir with HLA-B*57:01.

### Common Misconceptions

- **"Class II pathway only handles extracellular antigen."** It also presents cytosolic and nuclear antigens through autophagy.
- **"Class I presents only self or intracellular antigen."** Through cross-presentation, class I also presents exogenous antigen.
- **"Any cell can prime naive T cells."** Priming usually requires a professional APC with costimulation. Presentation without costimulation tends to induce tolerance.
- **"Peptides are presented in proportion to their abundance."** Presentation depends on generation, transport, MHC binding and stability, so abundance is only one factor.
- **"MHC class II presents only to CD4+ T cells and class I only to CD8+ T cells, with no exceptions."** This is the general rule, but exceptions exist (for example, class II-restricted cytotoxic CD4+ T cells).

### Key Points

- T cells see **peptide–MHC complexes**, not free antigen. Class I presents peptides to CD8+ T cells and class II presents peptides to CD4+ T cells.
- **Class I pathway:** proteasome (or immunoproteasome) → TAP → ER trimming by ERAP → peptide loading complex (tapasin, calreticulin, ERp57) → surface.
- **Class II pathway:** endocytosed antigen → endosomal proteolysis → Ii processing to CLIP → HLA-DM-catalyzed exchange in the MIIC → surface.
- **Cross-presentation** by specialized DCs (especially cDC1) lets exogenous antigen prime CD8+ T cells, using cytosolic or vacuolar routes.
- Full T-cell activation needs three signals: antigen (signal 1), costimulation (signal 2) and polarizing cytokines (signal 3). Antigen without costimulation promotes tolerance.
- Non-peptide antigens are presented by CD1 (lipids), MR1 (metabolites) and butyrophilins (phosphoantigens).
- Pathogens and tumors evade immunity by disrupting presentation at nearly every step.

### Conclusion

Antigen presentation connects the molecular content of cells and their surroundings to the T-cell repertoire. Its multiple pathways, quality-control systems (tapasin, TAPBPR, HLA-DM), cell-type specializations and checkpoints (costimulation and co-inhibition) determine whether an immune response is initiated, shaped or suppressed. A detailed understanding of these mechanisms underpins vaccine design, cancer immunotherapy, transplantation medicine and the treatment of autoimmune and allergic disease.

### Related Topics

- Major Histocompatibility Complex genetics, structure and polymorphism
- T-cell receptor structure, signaling and V(D)J recombination
- Dendritic-cell subsets and migration
- T-cell differentiation and helper subsets (Th1, Th2, Th17, Tfh, Treg)
- B-cell activation and T-cell help in germinal centers
- Central and peripheral tolerance (AIRE, anergy, regulatory T cells)
- Immune checkpoints and checkpoint-blockade therapy
- Neoantigen discovery and cancer vaccines
- Innate pattern-recognition receptors (TLRs, NLRs, cGAS–STING) and DC maturation
- Immunopeptidomics and epitope-prediction algorithms
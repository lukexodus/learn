## B Cell Activation


### Overview

**B cell activation** is the process by which a naive B lymphocyte that recognizes an antigen through its B cell receptor (BCR) is triggered to proliferate and differentiate. The outcomes are **antibody-secreting plasma cells** and **memory B cells**. Activation is the first step of the humoral arm of adaptive immunity. It determines the speed, affinity, isotype and durability of the antibody response.

**Foundations refresher**

- A **B cell** develops in the bone marrow, where it assembles a unique BCR by V(D)J recombination and undergoes central tolerance. Mature naive B cells recirculate through blood and secondary lymphoid organs.
- The **BCR** is a membrane immunoglobulin (mIgM and mIgD on naive cells) non-covalently associated with the signaling heterodimer **Igα/Igβ (CD79A/CD79B)**. The cytoplasmic tails of mIgM and mIgD are only three amino acids long, so signaling depends on Igα/Igβ, each of which has an **ITAM** (immunoreceptor tyrosine-based activation motif).
- **Clonal selection** (Burnet's theory) states that antigen selects pre-existing lymphocytes with matching receptors for expansion.
- **MHC class II** molecules present peptides to CD4+ T cells. **T follicular helper (Tfh) cells** are the CD4+ subset that provides help to B cells.

### B Cell Subsets Relevant to Activation

| Subset | Main location | Typical activation mode | Notes |
| --- | --- | --- | --- |
| **Follicular (B-2) B cells** | Lymphoid follicles of lymph nodes, spleen | T-dependent, germinal center responses | Majority of recirculating B cells. High-affinity, class-switched, long-lived responses. |
| **Marginal zone (MZ) B cells** | Splenic marginal zone | Fast T-independent and T-dependent responses to blood-borne antigen | Poised for rapid plasmablast differentiation. |
| **B-1 cells** (best defined in mice; B-1a express CD5) | Peritoneal and pleural cavities | T-independent, "natural" IgM | Polyreactive, low-affinity antibody to common microbial and self-antigens. Whether a strict human equivalent exists is **debated**. |
| **B-reg and other minor subsets** | Various | Cytokine-mediated regulation (IL-10) | Functional definition varies between studies. |

### BCR Signaling

#### Signal Initiation

- Antigen binding, particularly **multivalent or membrane-bound antigen**, clusters BCRs in the plasma membrane. Clustering changes BCR conformation and organization within membrane microdomains (lipid rafts or nanoclusters).
- Src-family kinases (**Lyn, Fyn, Blk**) phosphorylate the Igα/Igβ ITAMs. The phosphorylated ITAMs recruit and activate **Syk**.
- Syk phosphorylates the scaffold **BLNK (SLP-65)**, which assembles **BTK** (a Tec-family kinase) and **PLCγ2**.

```mermaid
flowchart TD
    A["Multivalent antigen cross-links BCR"] --> B["Lyn, Fyn and Blk phosphorylate ITAMs of Ig-alpha and Ig-beta"]
    B --> C["Syk recruited and activated"]
    C --> D["BLNK scaffold phosphorylated"]
    D --> E["BTK and PLC-gamma2 recruited and activated"]
    E --> F["IP3 releases ER Ca2+; DAG activates PKC-beta and RasGRP"]
    F --> G["Calcineurin activates NFAT"]
    F --> H["CARD11-BCL10-MALT1 complex activates NF-kB"]
    F --> I["Ras-ERK pathway activates AP-1 and other targets"]
    C --> J["CD19 phosphorylation recruits PI3K, generating PIP3 and AKT signaling"]
    G --> K["Gene expression: survival, proliferation, CCR7, MHC II, costimulatory molecules"]
    H --> K
    I --> K
    J --> K
```

#### Key Components

| Component | Function | Clinical relevance |
| --- | --- | --- |
| **Igα/Igβ (CD79A/B)** | ITAM-bearing signal-transducing subunits | Mutations can block B cell development. |
| **Lyn / Fyn / Blk** | Initiate ITAM phosphorylation. Lyn also has an inhibitory role. | Altered Lyn function is linked to autoimmune-prone phenotypes in mice. |
| **Syk** | Central tyrosine kinase downstream of ITAMs | Syk inhibitors have been investigated therapeutically. |
| **BLNK** | Adaptor scaffold | Deficiency blocks B cell development. |
| **BTK** | Activates PLCγ2 and amplifies Ca2+ signaling | Mutations cause **X-linked agammaglobulinemia (XLA)**. BTK inhibitors (ibrutinib, acalabrutinib, zanubrutinib) are used against B cell malignancies. |
| **PLCγ2** | Cleaves PIP2 into IP3 and DAG | Gain-of-function variants can cause immune dysregulation. |
| **CARD11-BCL10-MALT1 (CBM)** | Links PKCβ signaling to NF-κB | Activating *CARD11* mutations occur in some lymphomas. |
| **PI3K / AKT** | Survival, metabolism and growth | Recruited largely via CD19. |

**Downstream outcomes of BCR signaling**

- **Ca2+ flux and NFAT:** transcription of activation genes.
- **NF-κB:** survival (for example BCL-XL), proliferation and cytokine receptor expression.
- **ERK/MAPK:** proliferation and differentiation.
- **Internalization:** the BCR delivers antigen to endosomes for processing and presentation on MHC class II.

#### Co-Receptors and Co-Stimulatory Inputs

| Input | Molecules | Effect |
| --- | --- | --- |
| **CD19/CD21 (CR2)/CD81 complex** | CD21 binds complement fragment C3d on opsonized antigen. CD19 recruits PI3K. | Lowers the antigen threshold for activation by roughly orders of magnitude in some experimental systems [approximate]. |
| **TLR signaling** | TLR4 (LPS), TLR7 (single-stranded RNA), TLR9 (unmethylated CpG DNA) via MyD88 | Synergizes with the BCR and supports proliferation and class switching. |
| **BAFF and APRIL** | Receptors BAFF-R, TACI and BCMA | Survival and maturation signals. BAFF-R is key for naive B cell survival, and TACI and BCMA support plasma cell responses. |
| **CD40** | Binds CD40L (CD154) on T cells | Essential for T-dependent responses. Signals via TRAF adaptors to NF-κB, supporting survival, proliferation, AID expression and class switching. |
| **Cytokine receptors** | IL-4R, IL-21R, IL-6R, IL-2R, and others | Shape proliferation, isotype and differentiation. |

**Negative regulation**

- **FcγRIIB** contains an ITIM and recruits SHIP-1. It is engaged when IgG immune complexes co-ligate it with the BCR, providing feedback inhibition.
- **CD22** recruits SHP-1 and sets the activation threshold.
- **CD72, PIR-B and Siglec-G** also dampen signaling, and Lyn contributes inhibitory signals.

### Types of B Cell Antigens and Responses

| Feature | **T-dependent (TD)** | **T-independent type 1 (TI-1)** | **T-independent type 2 (TI-2)** |
| --- | --- | --- | --- |
| Typical antigens | Soluble or particulate **proteins** | LPS, CpG DNA (TLR ligands) | Repetitive polysaccharides, polymeric antigens (for example pneumococcal capsule) |
| Mechanism | BCR plus cognate CD4+ T-cell help | BCR plus strong TLR signaling | Extensive BCR cross-linking, often with cytokines or complement |
| Germinal center? | Yes | Limited | Limited |
| Affinity maturation | Yes | Minimal | Minimal |
| Memory | Yes | Weak | Weak and short-lived |
| Isotype | Switched (IgG, IgA, IgE) | Mainly IgM | Mainly IgM, some IgG |
| Notes | The basis of long-lasting immunity | At high doses, LPS acts as a polyclonal activator | Poor in infants. **Conjugate vaccines** link the polysaccharide to a carrier protein to recruit T-cell help. |

### T-Dependent Activation of Follicular B Cells

```mermaid
flowchart TD
    A["Naive follicular B cell encounters antigen in the lymph node follicle"] --> B["BCR signaling plus antigen internalization"]
    B --> C["Up-regulation of CCR7, EBI2, MHC II and CD80/CD86; movement to the T-B border"]
    C --> D["Cognate interaction with antigen-primed CD4+ T cell: MHC II-TCR, CD40-CD40L, ICOS, cytokines"]
    D --> E["Extrafollicular response: short-lived plasmablasts and early memory B cells"]
    D --> F["Germinal center formation"]
    F --> G["Dark zone: proliferation and somatic hypermutation"]
    G --> H["Light zone: selection by follicular dendritic cell antigen and Tfh help"]
    H --> G
    H --> I["Memory B cells"]
    H --> J["Long-lived plasma cells"]
```

#### Step 1: Antigen Delivery and Capture

- Antigen reaches lymph nodes through afferent lymph, either as soluble antigen through conduits or as particulate antigen displayed by **subcapsular sinus macrophages** and other cells.
- **Follicular dendritic cells (FDCs)** retain native antigen on their surface for long periods, often as complement-bound immune complexes via CR1/CR2.
- B cells follow the chemokine **CXCL13** (receptor CXCR5) to enter follicles and scan these surfaces.
- B cells can **extract** membrane-bound antigen from presenting cells, and mechanical force helps discriminate antigen affinity.

#### Step 2: Early Activation and Migration

- Within hours of antigen engagement, B cells up-regulate **CD69, CD86, MHC II, CCR7 and EBI2 (GPR183)**. This shifts them toward the follicle border adjoining the T-cell zone (CCL19/CCL21 and oxysterol gradients guide migration).
- The B cell has internalized antigen through its BCR, processed it, and displays peptide on MHC II (see the dedicated topic on antigen presentation for details of processing).

#### Step 3: Cognate T–B Interaction at the T–B Border

- CD4+ T cells already primed by dendritic cells (in the first days after antigen exposure) up-regulate CXCR5, ICOS, PD-1 and Bcl6, becoming **pre-Tfh** cells.
- The B cell displays pMHC II to the T cell's TCR. The T cell provides:
  - **CD40L** (binds CD40 on the B cell).
  - **ICOS** (binds ICOSL on the B cell), which supports Tfh function and stable contacts.
  - **Cytokines:** IL-4, IL-21, IL-6 and others.
  - **SLAM-family receptors with the adaptor SAP**, which stabilize T–B conjugates. Deficiency of SAP causes **X-linked lymphoproliferative disease (XLP1)**.
- The B cell, in turn, provides costimulation (CD80/CD86 to CD28) and sustains Tfh differentiation.
- The B cell is a particularly efficient presenter of the antigen it recognized through its own BCR, even at low antigen concentrations.

#### Step 4: Fate Decision

After the T–B interaction, B cells commit to one of three early routes:

1. **Extrafollicular plasmablast response:** rapid, usually lower affinity, producing early antibody.
2. **Early memory B cell formation.**
3. **Germinal center (GC) entry:** B cells move into the follicle center and proliferate.

Timing varies by antigen and species. In mice, GCs typically form about 4–7 days after immunization and peak around 2 weeks [approximate].

### The Germinal Center Reaction

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" font-family="Arial, sans-serif" font-size="12">

<rect width="760" height="430" fill="`#ffffff`" />

<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold">Germinal Center Cycle (svg_diagram)</text>

<ellipse cx="190" cy="190" rx="130" ry="90" fill="`#cdb4db`" stroke="`#5a189a`" stroke-width="1.5" />

<text x="190" y="148" text-anchor="middle" font-weight="bold">Dark zone</text>

<text x="190" y="170" text-anchor="middle">Centroblasts</text>

<text x="190" y="188" text-anchor="middle">Rapid proliferation</text>

<text x="190" y="206" text-anchor="middle">AID: somatic hypermutation</text>

<text x="190" y="224" text-anchor="middle">CXCR4 high</text>

<ellipse cx="570" cy="190" rx="130" ry="90" fill="`#ffd6a5`" stroke="`#7f4f24`" stroke-width="1.5" />

<text x="570" y="148" text-anchor="middle" font-weight="bold">Light zone</text>

<text x="570" y="170" text-anchor="middle">Centrocytes</text>

<text x="570" y="188" text-anchor="middle">Antigen on FDCs + Tfh help</text>

<text x="570" y="206" text-anchor="middle">Selection of high-affinity clones</text>

<text x="570" y="224" text-anchor="middle">CXCR5, CD83, CD86</text>

<path d="M 305 150 C 345 105, 415 105, 455 150" fill="none" stroke="#333" stroke-width="1.8" marker-end="url(#gcArrow)" />

<text x="380" y="98" text-anchor="middle" font-size="11">Centrocytes migrate</text>

<path d="M 455 230 C 415 275, 345 275, 305 230" fill="none" stroke="#333" stroke-width="1.8" marker-end="url(#gcArrow)" />

<text x="380" y="298" text-anchor="middle" font-size="11">Selected cells recycle</text>

<line x1="540" y1="277" x2="520" y2="330" stroke="#333" stroke-width="1.8" marker-end="url(#gcArrow)" />

<line x1="600" y1="277" x2="650" y2="330" stroke="#333" stroke-width="1.8" marker-end="url(#gcArrow)" />

<rect x="455" y="332" width="130" height="30" fill="`#ffadad`" stroke="#333" />

<text x="520" y="352" text-anchor="middle">Plasma cell</text>

<rect x="585" y="332" width="130" height="30" fill="`#caffbf`" stroke="#333" />

<text x="650" y="352" text-anchor="middle">Memory B cell</text>

<text x="380" y="395" text-anchor="middle" font-size="11" fill="#555">Failed selection leads to apoptosis. Class switching begins before GC entry and can continue within the GC.</text>

<text x="380" y="413" text-anchor="middle" font-size="11" fill="#555">Zone names refer to histology. Cycling between zones can repeat many times.</text>

</svg>

#### Structure and Cell Behavior

| Feature | Dark zone | Light zone |
| --- | --- | --- |
| Cell name | Centroblasts | Centrocytes |
| Main activity | Rapid proliferation, **somatic hypermutation (SHM)** | Antigen testing, selection, differentiation decisions |
| Key chemokine receptor | CXCR4 (high) | CXCR5, lower CXCR4 |
| Partner cells | Few | **FDCs** (antigen), **Tfh cells** (help) |
| Gene signature | FOXO1-driven, high cell cycle activity | Higher CD83, CD86, MYC induction in positively selected cells |

**Process:**

1. B cells divide and mutate their V-region genes in the dark zone.
2. They migrate to the light zone, where their mutated BCR is tested for **affinity** to antigen displayed on FDCs.
3. Cells that capture more antigen present more pMHC II and receive more help from limited numbers of Tfh cells (competition for T-cell help is considered the principal selective force). These cells receive survival and proliferation signals (for example CD40 signaling that induces MYC).
4. Selected cells either re-enter the dark zone for further mutation and expansion (**cyclic re-entry**) or exit as memory B cells or plasma cells.
5. Cells that fail selection undergo apoptosis and are cleared by tingible-body macrophages.

#### Somatic Hypermutation (SHM)

- **Activation-induced cytidine deaminase (AID, encoded by *AICDA*)** deaminates cytosine to uracil in single-stranded DNA at transcribed Ig loci.
- Processing of the U:G mismatch by uracil-DNA glycosylase (UNG) and mismatch repair (MSH2/MSH6) and error-prone polymerases (notably polymerase η) generates point mutations. The resulting mutation rate is on the order of $10^{-3}$ per base pair per cell division, about a million-fold above the background rate (approximate).
- Mutations concentrate in the rearranged V region, with preferential targeting of "hotspot" motifs (WRCY/RGYW) and enrichment in the CDRs, which encode the antigen contact loops.
- Most mutations are neutral or harmful. A few increase affinity, and selection amplifies those clones.

#### Class Switch Recombination (CSR)

- CSR replaces the constant region exon (Cμ) with Cγ, Cα or Cε. The variable region, and therefore antigen specificity, is unchanged.
- **Switch (S) regions** upstream of each constant gene are transcribed in response to cytokines (germline transcription), and AID introduces lesions in the targeted S regions. DNA breaks are joined by non-homologous end joining, deleting the intervening DNA as a circle.
- Both the **cytokine environment** and CD40 signaling select the target isotype.
- CSR begins in activated B cells before GC entry and may continue in GCs.

| Cytokine or signal | Principal isotypes induced (mouse) | Principal isotypes induced (human) |
| --- | --- | --- |
| IL-4 (and IL-13 in human) | IgG1, IgE | IgG4, IgE |
| IFN-γ | IgG2a/c, IgG3 | IgG1, IgG3 |
| TGF-β (with retinoic acid, APRIL/BAFF) | IgA, IgG2b | IgA |

Mouse and human isotype–cytokine relationships differ in detail and context, so these entries are general associations rather than strict rules.

**Genes and disease:** defects in CSR produce **hyper-IgM syndromes**, with high or normal IgM and low IgG, IgA and IgE. Causes include mutations in *CD40LG* (X-linked, HIGM1), *CD40*, *AICDA* (HIGM2) and *UNG* (HIGM5).

### Effector and Memory Outcomes

#### Plasma Cells

- Plasma cells are terminally differentiated antibody factories. **Blimp-1 (PRDM1)** is a master regulator. It represses programs for B cell identity and the GC (including PAX5 and BCL6). **IRF4** and **XBP1** support the plasma cell program and the expansion of the endoplasmic reticulum and secretory capacity.
- They switch from membrane to **secreted** Ig by alternative RNA processing (alternative polyadenylation and splicing of the heavy chain transcript).
- Output is high, on the order of thousands of antibody molecules per second per cell (approximate).
- **Plasmablasts** are short-lived, proliferating precursors seen early in a response. **Long-lived plasma cells** reside in niches (notably bone marrow) supported by CXCL12, APRIL, BAFF, IL-6 and the receptor BCMA. They can persist for years, which maintains baseline antibody levels.

#### Memory B Cells

- Memory B cells can be class-switched or IgM+, and often carry somatic mutations.
- They respond faster and at lower antigen doses than naive cells. They can re-enter GCs or differentiate directly into plasmablasts.
- Human memory B cells are commonly identified by **CD27**, although CD27-negative memory subsets exist.
- Differentiation cues are **debated**: higher-affinity cells appear biased toward plasma cell fate, while memory cells are less affinity-restricted, but exceptions are well documented.
- Atypical or age-associated B cells (T-bet+, CD11c+, often CD27-negative) expand in chronic infection, aging and autoimmunity. Their precise function is still under investigation.

#### Surface and Marker Phenotypes (Human, Simplified)

| Cell type | Common markers |
| --- | --- |
| Naive B cell | CD19+, CD20+, IgD+, IgM+, CD27- |
| Germinal center B cell | CD19+, CD20+, CD38+, CD10+, IgD-, BCL6+ |
| Memory B cell | CD19+, CD20+, CD27+ (typical), often IgD- (class-switched) |
| Plasmablast / plasma cell | CD27 high, CD38 high, CD138+ (plasma cells), CD20 low or negative, low surface Ig and MHC II |

### Antibody Isotypes and Functions

| Isotype | Main features |
| --- | --- |
| **IgM** | Pentameric secreted form. First antibody produced. Strong complement activation. |
| **IgD** | Mainly a surface receptor on naive B cells. Co-expressed with IgM by alternative splicing. |
| **IgG (IgG1–4 in humans)** | Most abundant in serum. Opsonization, complement activation (subclass dependent), antibody-dependent cellular cytotoxicity, placental transfer by the neonatal Fc receptor (FcRn). |
| **IgA** | Dimeric (with J chain) in mucosal secretions, transported across epithelium by the polymeric Ig receptor. Neutralizes pathogens at mucosal surfaces. |
| **IgE** | Binds FcεRI on mast cells and basophils. Involved in defense against helminths and in allergy. |

### Transcriptional Control of B Cell Fate

| Factor | Role |
| --- | --- |
| **PAX5** | Maintains B cell identity. Repressed in plasma cells. |
| **BCL6** | Master regulator of the GC reaction. Represses DNA damage response and plasma cell genes, allowing tolerance of AID-induced lesions. |
| **BACH2** | Supports GC and memory programs. Restrains premature plasma cell differentiation. |
| **MYC** | Induced in positively selected light-zone cells to drive re-entry and proliferation. |
| **IRF4** | Dose-dependent: lower levels support GC functions, higher levels promote plasma cell differentiation. |
| **BLIMP-1** | Drives and maintains plasma cell identity. |
| **XBP1** | Unfolded-protein-response regulator supporting secretory capacity. |
| **FOXO1** | Supports dark zone programs. |

### Quantitative and Practical Examples

**Clonal expansion**

A single B cell undergoing $n$ divisions produces

$$N = N_0 \cdot 2^{n}$$

cells. After $n = 10$ divisions, $N = 1024$ cells per founder, ignoring cell death.

**Expected SHM per division** (simplified Poisson model; $\mu$ is the mutation rate per base pair per division and $L$ the length of the V region in base pairs):

$$\lambda = \mu L, \qquad P(k) = \frac{e^{-\lambda}\lambda^{k}}{k!}$$

**Affinity and free energy**

$$K_d = \frac{k_{\text{off}}}{k_{\text{on}}}, \qquad \Delta G^{\circ} = RT \ln K_d$$

A 100-fold improvement in affinity corresponds to $\Delta\Delta G^{\circ} = RT \ln(1/100) \approx -2.8$ kcal/mol at 310 K. Typical naive BCR affinities (roughly micromolar to tens of nanomolar) increase to low-nanomolar or sub-nanomolar after affinity maturation (approximate, antigen dependent).

#### Example 1: Somatic Hypermutation Load

```python
import math

mu = 1e-3        # mutations per base pair per division (approximate)
L = 350          # approximate length of a rearranged V region in bp
lam = mu * L     # expected mutations per division

p0 = math.exp(-lam)
print(f"lambda per division = {lam:.2f}")
print(f"P(no new mutation)  = {p0:.3f}")
print(f"P(>=1 mutation)     = {1 - p0:.3f}")
for n in (1, 5, 10, 20):
    print(f"after {n:>2} divisions: expected mutations = {lam * n:.2f}")
```

**Output**



```
lambda per division = 0.35
P(no new mutation)  = 0.705
P(>=1 mutation)     = 0.295
after  1 divisions: expected mutations = 0.35
after  5 divisions: expected mutations = 1.75
after 10 divisions: expected mutations = 3.50
after 20 divisions: expected mutations = 7.00
```

This ignores selection, hotspot targeting and variation of mutation rate between cells, so it gives only a baseline expectation.

#### Example 2: Energetics of Affinity Maturation

```python
import math

R = 1.987e-3     # kcal/(mol*K)
T = 310          # K
kd_naive = 1e-7      # 100 nM
kd_matured = 1e-9    # 1 nM

dg_naive = R * T * math.log(kd_naive)
dg_matured = R * T * math.log(kd_matured)
print(f"dG naive   = {dg_naive:.2f} kcal/mol")
print(f"dG matured = {dg_matured:.2f} kcal/mol")
print(f"ddG        = {dg_matured - dg_naive:.2f} kcal/mol")
```

**Output**



```
dG naive   = -9.93 kcal/mol
dG matured = -12.76 kcal/mol
ddG        = -2.84 kcal/mol
```

The calculation uses a 1 M standard state and treats binding as a simple one-site equilibrium.

#### Example 3: Experimental Models and Assays

| Method | Use |
| --- | --- |
| **NP-CGG immunization (mouse)** | The anti-NP response is dominated by VH186.2 and the λ1 light chain. A Trp33→Leu substitution (W33L) in VH186.2 increases affinity for NP and serves as a molecular marker of affinity maturation. |
| **HEL-specific BCR transgenic (MD4) and SW_HEL mice** | Defined BCR specificity for hen egg lysozyme, useful for tracking antigen-specific B cell fate and tolerance. |
| **Flow cytometry** | Identification of GC B cells (for example GL7+ and FAS+ in mice; CD38+ and CD10+ in human), plasmablasts, memory subsets, and class switching. |
| **ELISA and ELISpot** | Serum antibody titers and numbers of antibody-secreting cells. Using low- versus high-valency antigens (for example NP4 versus NP25) gives a relative measure of affinity. |
| **BCR repertoire sequencing** | Clonal lineages, SHM load and isotype usage. |
| **Limiting dilution and single-cell cloning** | Frequency and cloning of antigen-specific B cells. |
| **Intravital two-photon microscopy** | Real-time visualization of B cell–T cell contacts and GC dynamics. |

### Tolerance and Regulation

- **Central tolerance:** self-reactive immature B cells undergo receptor editing, clonal deletion or anergy in the bone marrow.
- **Peripheral tolerance:** autoreactive B cells that escape become **anergic** (reduced surface IgM, blunted signaling) and compete poorly for BAFF and for T-cell help.
- **Follicular regulatory T cells (Tfr)** restrain Tfh and GC B cell responses.
- **Dose-dependent checkpoints:** the requirement for CD40L and cytokines means that autoreactive B cells lacking T-cell help are not fully activated, although T-independent routes can bypass this.
- Failure of these checkpoints contributes to systemic lupus erythematosus, rheumatoid arthritis and other autoantibody-mediated disease. High BAFF levels are associated with reduced tolerance in some models.

### Disorders of B Cell Activation

| Condition | Defect | Features |
| --- | --- | --- |
| **X-linked agammaglobulinemia (XLA)** | *BTK* mutation | Very few B cells, very low immunoglobulins, recurrent bacterial infections |
| **Hyper-IgM syndromes** | *CD40LG*, *CD40*, *AICDA*, *UNG* | High or normal IgM, low switched isotypes. CD40L deficiency also affects T–macrophage interactions. |
| **XLP1** | *SH2D1A* (SAP) | Dysregulated responses to Epstein–Barr virus, hypogammaglobulinemia |
| **Common variable immunodeficiency (CVID)** | Heterogeneous (for example *TNFRSF13B* (TACI) variants, others) | Hypogammaglobulinemia, impaired antibody responses |
| **Autoimmune disease (for example SLE)** | Multifactorial | Autoantibody production, expanded atypical B cells and plasmablasts |
| **GC-derived B cell lymphomas** | AID-related translocations and mutations | Follicular lymphoma (t(14;18), *BCL2*), Burkitt lymphoma (t(8;14), *MYC*), diffuse large B cell lymphoma. Off-target AID activity contributes to oncogenic lesions. |
| **Allergy** | Th2-driven IgE class switching | Mast cell sensitization |

### Therapeutic and Vaccine Applications

| Strategy | Mechanism |
| --- | --- |
| **Anti-CD20 antibodies (for example rituximab)** | Deplete B cells (not plasma cells) in lymphoma, autoimmune disease and some transplant settings. |
| **Anti-CD19 agents and CD19 CAR T cells** | Target a broader B lineage range including some plasmablasts. |
| **BTK inhibitors (ibrutinib, acalabrutinib, zanubrutinib)** | Block BCR signaling in malignant B cells. |
| **Anti-BAFF (belimumab)** | Reduces BAFF survival signals in SLE. |
| **BCMA-directed therapies** | Target plasma cells in multiple myeloma. |
| **Conjugate vaccines (Hib, pneumococcal, meningococcal)** | Link polysaccharide to a carrier protein to recruit T-cell help and generate memory in infants. |
| **Adjuvants and mRNA vaccines** | Enhance innate activation, Tfh responses and GC formation. Lymph node sampling studies in humans have detected GC responses for months after SARS-CoV-2 mRNA vaccination. |
| **Germline-targeting immunogens and sequential immunization** | Design strategies to guide B cell lineages toward broadly neutralizing antibodies (for example for HIV). |

### Primary vs. Secondary Responses

| Feature | Primary response | Secondary response |
| --- | --- | --- |
| Lag phase | About 5–10 days | About 1–3 days |
| Dominant isotype | IgM first, then switched isotypes | Switched isotypes (IgG, IgA, IgE) |
| Peak titer | Lower | Higher and more sustained |
| Affinity | Lower | Higher on average |
| Responding cells | Naive B cells | Memory B cells (and some naive cells) |

### Common Misconceptions

- **"B cells need T cells for all antibody responses."** TI-1 and TI-2 antigens can activate B cells without T-cell help, but these responses lack robust affinity maturation and memory.
- **"Affinity maturation happens in the bone marrow."** SHM and selection occur in germinal centers of secondary lymphoid tissues (and in ectopic lymphoid structures during chronic inflammation).
- **"Plasma cells are the same as activated B cells."** Plasma cells lose many B cell features (surface BCR, MHC II, CD20) and do not proliferate once terminally differentiated, although plasmablasts can divide.
- **"Class switching changes antigen specificity."** CSR changes only the constant region. The variable region and specificity remain the same.
- **"Memory B cells and long-lived plasma cells are the same population."** They are distinct. Memory B cells are quiescent and re-activatable, whereas long-lived plasma cells secrete antibody continuously.
- **"Mouse and human isotype–cytokine rules are identical."** They differ in details (for example IgG subclass nomenclature and cytokine effects).

### Key Points

- B cell activation requires **signal 1** (antigen through the BCR), usually **signal 2** (costimulation, especially CD40L from T cells) and **cytokines**. TLR, complement and BAFF inputs modulate the response.
- BCR signaling flows through Igα/Igβ ITAMs, Lyn/Syk, BLNK, BTK and PLCγ2 to Ca2+/NFAT, NF-κB, ERK and PI3K/AKT.
- T-dependent responses start at the T–B border, then diverge into **extrafollicular plasmablast** and **germinal center** pathways.
- The GC reaction cycles between a dark zone (proliferation and AID-driven SHM) and a light zone (selection by FDC antigen and Tfh help), producing **affinity-matured** memory B cells and long-lived plasma cells.
- **AID** drives both SHM and CSR. Cytokines and CD40 determine the isotype.
- Defects in BTK, CD40L, AID and SAP illustrate the key checkpoints of B cell activation clinically.
- B cell–targeted therapies (anti-CD20, BTK inhibitors, BAFF blockade, CAR T cells) and modern vaccines rely on understanding these steps.

### Conclusion

B cell activation integrates antigen recognition, co-receptor and innate signals, and cognate T-cell help into a coordinated program of proliferation, mutation, selection and differentiation. The resulting antibody and memory responses are tuned in affinity, isotype and persistence. Understanding the molecular and cellular steps explains primary immunodeficiencies, autoimmunity and B cell malignancy, and guides rational vaccine design and B cell–directed therapy.

### Related Topics

- B cell development and central tolerance (V(D)J recombination, receptor editing)
- Antigen presentation and the MHC class II pathway
- T follicular helper cell differentiation and function
- Antibody structure, effector functions and Fc receptors
- Germinal center dynamics, clonal evolution and affinity maturation modeling
- Mucosal immunity and IgA responses
- Vaccinology: adjuvants, conjugate vaccines and mRNA platforms
- Autoimmune B cell mechanisms (SLE, rheumatoid arthritis, myasthenia gravis)
- B cell lymphomas and AID-associated genomic instability
- Plasma cell biology and bone marrow survival niches
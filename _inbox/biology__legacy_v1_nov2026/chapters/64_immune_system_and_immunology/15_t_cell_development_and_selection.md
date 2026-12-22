## T Cell Development and Selection


### Overview

**T cell development** is the process by which bone marrow-derived progenitors mature in the thymus into functional, self-tolerant, MHC-restricted T lymphocytes. Each developing T cell (thymocyte) assembles a unique T cell receptor (TCR) by somatic gene rearrangement. Thymic selection then retains cells whose TCRs recognize self-peptide:MHC complexes (pMHC) with useful affinity and eliminates or redirects the rest.

The thymus enforces three outcomes:

| Requirement | Mechanism | Result |
| --- | --- | --- |
| A functional TCR | Rearrangement checkpoints (β-selection) | Only cells with productive receptor chains proceed |
| MHC restriction | Positive selection | TCRs must bind self-MHC with sufficient affinity |
| Self-tolerance | Negative selection and Treg diversion | Strongly self-reactive cells are deleted or diverted to a regulatory fate |

**Key Points**

- Thymocytes are generated at high numbers, but only a small fraction (on the order of a few percent; estimates vary by species and method) survive selection to exit as mature T cells.
- The two principal selection checkpoints are **positive selection** (mainly cortical) and **negative selection** (cortical and medullary).
- Selection depends on the **strength and duration of TCR signaling**, which is determined by TCR affinity, pMHC density, and co-receptor and co-stimulatory input.
- The thymic microenvironment (stromal cells, cytokines, Notch ligands, and chemokines) is essential at every stage.

### The Thymus as a Developmental Organ

#### Anatomy and Compartments

The thymus is a bilobed organ divided into lobules. Each lobule has an outer **cortex** and an inner **medulla**, joined at the **corticomedullary junction (CMJ)**, where blood vessels enter and exit.

| Compartment | Dominant stromal cells | Main developmental functions |
| --- | --- | --- |
| Subcapsular zone | Epithelial cells, mesenchyme | Hosts the most proliferative DN3/DN4 cells |
| Cortex | Cortical thymic epithelial cells (cTECs), macrophages | Early commitment, β-selection, positive selection |
| Medulla | Medullary thymic epithelial cells (mTECs), dendritic cells (DCs), B cells | Negative selection, Treg generation, final maturation |
| Corticomedullary junction | Endothelium, perivascular space | Progenitor entry, mature T cell egress |

#### Key Stromal Molecules

| Cell type | Notable features | Function |
| --- | --- | --- |
| cTEC | DLL4 (Notch ligand), IL-7, CXCL12, **thymoproteasome (β5t, encoded by *Psmb11*)**, TSSP (*Prss16*), cathepsin L | Commitment signals and generation of a unique self-peptide repertoire for positive selection |
| mTEC | **AIRE**, **Fezf2**, high MHC II and CD80/86 (in the mature mTEC^hi subset), CCL19/CCL21 | Ectopic expression of tissue-restricted antigens (TRAs); chemoattraction of SP cells |
| Thymic DCs | Cross-presentation of antigens, including blood-borne and peripheral antigens | Negative selection and Treg induction |
| Thymic B cells | Antigen presentation | Contribute to negative selection |

The transcription factor **FOXN1** drives differentiation of thymic epithelium. Its loss causes the "nude" phenotype (absent thymus, athymia).

#### Thymic Involution

The thymus is most active early in life and gradually involutes with age, with epithelial space replaced by adipose tissue. Output of new T cells declines, and naive T cell numbers in adults are sustained largely by peripheral homeostatic proliferation. The rate and consequences of involution vary between individuals and species.

### Thymic Colonization and Lineage Commitment

#### Progenitor Entry

Multipotent progenitors originate in the bone marrow and travel through the blood. Seeding progenitors (often called early thymic progenitors, ETPs, or thymus-seeding progenitors) enter at the CMJ. Entry involves:

- Adhesion via P-selectin and its ligand PSGL-1
- Chemokine signaling through CCR7 and CCR9 (and their ligands)
- Transendothelial migration into the perivascular space

#### Notch1 and Cytokine Signaling

T lineage commitment requires continuous **Notch1** signaling by DLL4 on cTECs. Supporting factors include **IL-7** (survival and proliferation), **SCF/Kit**, and **Flt3 ligand** in the earliest stages.

| Factor | Role |
| --- | --- |
| Notch1 | Instructs T lineage choice and suppresses alternative fates (B cell, myeloid) |
| TCF-1 (*Tcf7*) | Early T lineage program; downstream of Notch |
| GATA-3 | Required for T cell specification and β-selection |
| Bcl11b | Commitment factor; its induction at DN2b marks irreversible T lineage commitment and repression of alternative potential |
| Runx1/CBFβ | Regulates TCR locus accessibility and gene expression |
| E proteins (E2A, HEB) | Drive TCR gene rearrangement and developmental progression |

### Double-Negative (DN) Stages

Early thymocytes lack both CD4 and CD8 and are called **double-negative (DN)**. In mice, DN stages are defined by CD44 and CD25 expression.

| Stage | Mouse markers | Key events |
| --- | --- | --- |
| **DN1 (ETP)** | CD44^+ CD25^- (c-Kit^hi) | Multilineage potential; Notch signaling begins |
| **DN2** | CD44^+ CD25^+ | Proliferation; commitment (DN2a to DN2b via Bcl11b); TCRγ, δ, β rearrangement begins |
| **DN3** | CD44^lo/- CD25^+ | RAG1/RAG2 active; TCRβ V(D)J recombination; **β-selection checkpoint** |
| **DN4** | CD44^- CD25^- | Post-β-selection proliferation; CD25 downregulated; transitions to DP |

In humans, equivalent stages are typically defined with CD34, CD7, and CD1a (e.g., CD34^+ CD1a^- progenitors to CD34^+ CD1a^+ committed cells), and the immature single-positive (ISP) intermediate is usually CD4^+ in humans and CD8^+ in mice. Nomenclature differs between species.

#### Overview Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1080 420" width="1080" height="420" role="img" aria-labelledby="tcd_title">
<title id="tcd_title">T Cell Development Pathway (svg_diagram)</title>
<rect width="1080" height="420" fill="#ffffff" stroke="#999999" />
<text x="540" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">T Cell Development Pathway (svg_diagram)</text>
<rect x="10" y="145" width="115" height="80" rx="6" fill="#f8bbd0" stroke="#333333" />
<text x="67" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Bone marrow</text>
<text x="67" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">HSC → CLP / ETP</text>
<text x="67" y="206" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">enter via blood</text>
<rect x="160" y="50" width="460" height="330" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="390" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Thymic cortex (cTECs)</text>
<rect x="670" y="50" width="230" height="330" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="785" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Thymic medulla (mTECs, DCs)</text>
<polyline points="125,185 140,185 140,125 183,125" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<circle cx="215" cy="125" r="30" fill="#bbdefb" stroke="#333333" />
<text x="215" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">DN1/DN2</text>
<circle cx="300" cy="125" r="30" fill="#bbdefb" stroke="#333333" />
<text x="300" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">DN3</text>
<circle cx="385" cy="125" r="30" fill="#bbdefb" stroke="#333333" />
<text x="385" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">DN4</text>
<circle cx="500" cy="125" r="30" fill="#90caf9" stroke="#333333" />
<text x="500" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">DP</text>
<line x1="247" y1="125" x2="268" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<line x1="332" y1="125" x2="353" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<line x1="417" y1="125" x2="468" y2="125" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<text x="215" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">CD44+ CD25-/+</text>
<text x="215" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">Notch1, IL-7, Kit</text>
<text x="300" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">CD44- CD25+</text>
<text x="300" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">β-selection</text>
<text x="385" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">CD44- CD25-</text>
<text x="385" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">Expansion</text>
<text x="500" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">CD4+ CD8+</text>
<text x="500" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">TCRα rearranges</text>
<polyline points="530,125 590,125 590,233" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<rect x="175" y="250" width="140" height="60" rx="6" fill="#ffcdd2" stroke="#c62828" />
<text x="245" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#000000">Death by neglect</text>
<text x="245" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">no useful pMHC signal</text>
<rect x="335" y="235" width="270" height="90" rx="6" fill="#c8e6c9" stroke="#2e7d32" />
<text x="470" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Positive selection</text>
<text x="470" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">TCR binds self-pMHC on cTEC (weak to moderate)</text>
<text x="470" y="288" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">MHC I → CD8 lineage | MHC II → CD4 lineage</text>
<text x="470" y="304" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">thymoproteasome (β5t) shapes peptides</text>
<polyline points="605,310 650,310 650,125 708,125" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<circle cx="740" cy="125" r="30" fill="#a5d6a7" stroke="#333333" />
<text x="740" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">CD4 SP</text>
<circle cx="840" cy="125" r="30" fill="#a5d6a7" stroke="#333333" />
<text x="840" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">CD8 SP</text>
<rect x="685" y="175" width="200" height="75" rx="6" fill="#fff3e0" stroke="#ef6c00" />
<text x="785" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#000000">Negative selection</text>
<text x="785" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">mTEC (AIRE, Fezf2) and DCs</text>
<text x="785" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">Bim-dependent deletion of</text>
<text x="785" y="237" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">strongly self-reactive cells</text>
<rect x="685" y="262" width="200" height="50" rx="6" fill="#e1bee7" stroke="#6a1b9a" />
<text x="785" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#000000">Treg diversion (Foxp3+)</text>
<text x="785" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">agonist selection, IL-2 dependent</text>
<line x1="900" y1="185" x2="938" y2="185" stroke="#333333" stroke-width="2" marker-end="url(#tarr)" />
<rect x="940" y="145" width="125" height="80" rx="6" fill="#fff9c4" stroke="#f9a825" />
<text x="1002" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#000000">Naive T cells</text>
<text x="1002" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">egress via S1PR1</text>
<text x="1002" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">KLF2, Foxo1 up</text>
<text x="540" y="405" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Most thymocytes die at the positive or negative selection checkpoints; only a small fraction exits the thymus.</text>
</svg>

#### Process Flow

```mermaid
flowchart TD
    A["Bone marrow progenitor (ETP)"] --> B["Thymus entry at corticomedullary junction"]
    B --> C["DN1-DN2: Notch1 signaling, T lineage commitment"]
    C --> D["DN3: TCRb, TCRg, TCRd rearrangement"]
    D --> E{"Productive TCRb paired with pTa (pre-TCR)?"}
    E -- "No" --> F["Apoptosis"]
    E -- "Yes" --> G["Beta-selection: proliferation, TCRb allelic exclusion"]
    D --> H{"Productive gd TCR with strong signal?"}
    H -- "Yes" --> I["gd T cell lineage"]
    G --> J["DN4 to DP: CD4 and CD8 upregulated"]
    J --> K["TCRa rearrangement, TCRd locus deleted"]
    K --> L{"Self-pMHC recognition on cTEC?"}
    L -- "None or too weak" --> M["Death by neglect"]
    L -- "Too strong" --> N["Cortical negative selection"]
    L -- "Weak to moderate" --> O["Positive selection"]
    O --> P{"MHC class recognized?"}
    P -- "MHC II" --> Q["CD4 SP, ThPOK high"]
    P -- "MHC I" --> R["CD8 SP, Runx3"]
    Q --> S["Medulla: negative selection or Treg diversion"]
    R --> S
    S --> T["Egress to periphery: S1PR1, KLF2"]
```

### TCR Gene Rearrangement in Thymocytes

#### TCR Structure and Loci

Most T cells express an **αβ TCR**, a heterodimer associated with the CD3 signaling complex (CD3εδ, CD3εγ, and ζζ homodimers). A minority express a **γδ TCR**. Each chain's variable region is built by **V(D)J recombination**.

| Chain | Segments joined | Notes |
| --- | --- | --- |
| TCRβ | V, D, J | Rearranged first among αβ chains (DN2/DN3) |
| TCRα | V, J | Rearranged at the DP stage; can rearrange repeatedly |
| TCRγ | V, J | Rearranged in DN stages |
| TCRδ | V, D, J | Nested within the α locus, so it is deleted when α rearranges |

#### Recombination Machinery (Refresher)

- **RAG1/RAG2** recognize recombination signal sequences (RSSs; heptamer and nonamer separated by a 12- or 23-bp spacer, obeying the "12/23 rule") and introduce double-strand breaks.
- The breaks are repaired by ubiquitous **non-homologous end joining (NHEJ)** factors.
- **Terminal deoxynucleotidyl transferase (TdT)** adds non-templated (N) nucleotides, and exonuclease trimming and P-nucleotides add further junctional diversity.
- The CDR3 region, formed at the V(D)J junction, is the most diverse part of the TCR and contacts the peptide.

#### Illustrative Diversity Estimate

Approximate counts of functional human segments vary by individual and annotation. Using round numbers:

$$\text{TCR}\beta\ \text{combinations} \approx 48 \times 2 \times 13 \approx 1.2 \times 10^{3}$$



$$\text{TCR}\alpha\ \text{combinations} \approx 45 \times 50 \approx 2.3 \times 10^{3}$$



$$\text{Combinatorial } \alpha\beta \text{ diversity} \approx 1.2 \times 10^{3} \times 2.3 \times 10^{3} \approx 2.8 \times 10^{6}$$

Junctional diversity expands the theoretical repertoire by many orders of magnitude (often cited as $10^{15}$ to $10^{20}$ or more; estimates vary). The actual number of distinct TCRs in one person at any time is much smaller, because it is limited by the number of T cells and by selection.

#### Probability of a Productive Rearrangement

Because junctions are random, only about one in three is expected to maintain the reading frame. A simplified model gives the probability of at least one productive outcome after $n$ independent attempts:

$$P(n) = 1 - \left(\frac{2}{3}\right)^{n}$$

The model is a simplification: attempts are not strictly independent, and different loci have different numbers of available gene segments.

**Example**

```python
p_prod = 1 / 3
for attempts in (1, 2, 4, 6):
    print(attempts, round(1 - (1 - p_prod) ** attempts, 3))
```

**Output**



```
1 0.333
2 0.556
4 0.802
6 0.912
```

This explains why the TCRα locus, which can undergo multiple sequential rearrangements using progressively more distal Vα and Jα segments, supports efficient generation of productive receptors in DP thymocytes.

### β-Selection

**β-selection** is the first major checkpoint, occurring at the DN3 stage.

1. A DN3 cell rearranges TCRβ. A productive TCRβ chain pairs with the invariant **pre-TCRα (pTα)** and associates with CD3 to form the **pre-TCR**.
2. The pre-TCR signals in a largely **ligand-independent** manner (the pTα extracellular domain promotes pre-TCR oligomerization). Signaling involves Lck, ZAP-70/Syk, LAT, SLP-76, and Notch cooperation.
3. Signaling results in:
   - Survival (rescue from apoptosis)
   - Strong proliferative expansion (DN3 to DN4 and beyond)
   - **TCRβ allelic exclusion** (shutdown of rearrangement on the second β allele)
   - Downregulation of CD25 and pTα
   - Upregulation of CD4 and CD8 (to the DP stage)
   - Reinduction of RAG expression and opening of the TCRα locus after proliferation
4. DN3 cells that fail to produce a functional pre-TCR die by apoptosis.

| Defect | Consequence |
| --- | --- |
| RAG1/RAG2 null | Developmental arrest at DN3; no TCRs |
| pTα deficiency | Reduced but not absent αβ development (partial bypass) |
| Lck or CD3 component defects | Impaired β-selection and arrest at DN3 |

### The αβ versus γδ Lineage Decision

Thymocytes can adopt the γδ lineage if they produce a functional γδ TCR before a pre-TCR.

- A prominent model holds that **stronger signals** (via the γδ TCR, which can signal more intensely than the pre-TCR) favor the γδ fate, while weaker pre-TCR signals favor the αβ fate. This is a "signal strength" model, and the extent to which signaling strength versus intrinsic commitment dictates the choice is debated.
- Signaling through ERK, Egr, and Id3 is implicated in lineage choice.
- γδ T cells often exit the thymus with innate-like effector programs preset. Some fetal-derived γδ subsets (e.g., dendritic epidermal T cells in mice) depend on specific ligands such as Skint1.
- γδ T cells do not require MHC-mediated positive selection in the classical sense.

### Double-Positive Stage and TCRα Rearrangement

After β-selection and proliferation, cells become **CD4^+ CD8^+ double-positive (DP)** thymocytes. They stop dividing, re-express RAG1/RAG2, and rearrange the TCRα locus. Key features:

- **Deletion of the δ locus:** Vα to Jα rearrangement excises the TCRδ gene segments (as an episomal circle), so a cell committing to αβ loses γδ potential.
- **Successive α rearrangements:** the DP cell continues to rearrange until a TCR gets positively selected or the cell dies (DP lifespan is short, on the order of days in mice, approximately 3 to 4 days).
- **Receptor revision:** secondary rearrangements can replace a non-selected TCRα, increasing the chance of generating a useful receptor.
- **Incomplete α allelic exclusion:** some T cells express two TCRα chains, so a single T cell may carry two different receptors in a minority of cases.
- DP cells are the most numerous thymocyte population (the large majority of thymocytes in a young mouse).

### Positive Selection

#### Principle

**Positive selection** occurs in the cortex. DP thymocytes survive only if their TCR binds self-pMHC presented by cTECs with at least a minimum (low to moderate) affinity. This ensures that mature T cells can recognize antigenic peptides in the context of the host's own MHC (**MHC restriction**).

#### Outcomes in the Cortex

| TCR interaction with self-pMHC | Outcome |
| --- | --- |
| No productive recognition / too weak | **Death by neglect** (apoptosis from lack of survival signals) |
| Weak to moderate affinity | **Positive selection** (survival and maturation) |
| Very strong affinity | Negative selection (clonal deletion) or agonist selection into specialized lineages |

#### Role of cTEC Peptide Processing

cTECs have a unique antigen-processing apparatus:

- The **thymoproteasome** (containing β5t, encoded by *Psmb11*) generates peptides with distinct C-termini that are poorly generated elsewhere and are important for efficient positive selection of CD8^+ T cells.
- **TSSP** (thymus-specific serine protease) and **cathepsin L** shape the MHC II-bound peptide repertoire, which is important for CD4^+ T cell selection.
- Peptide repertoire uniqueness is thought to ensure that positively selected T cells are not simply tuned to the same peptides that mediate negative selection elsewhere. This idea is often described as a rationale for why selecting ligands may differ from deleting ligands. The extent of this effect is still an active research question.

#### Signaling Basis of Positive Selection

A leading view is that **weak to moderate, sustained signals** favor survival, whereas strong signals trigger apoptosis. The differential signaling model proposes that:

- **Positive selection:** modest TCR signaling preferentially activates the Ras–ERK pathway, with Bcl-2 family survival effects and cell maturation.
- **Negative selection:** strong signaling activates JNK/p38 and sustained Ca^2+ flux, induces **Nur77 (*Nr4a1*)** and **Bim (*Bcl2l11*)**, and triggers mitochondrial apoptosis.

[Inference] The ERK-versus-JNK/p38 division is a simplification, and the signaling networks overlap substantially.

Evidence from altered peptide ligand experiments supports an **affinity window**: peptides that are weak agonists or partial agonists (including antagonists) promote positive selection, while strong agonists cause deletion.

#### CD4 versus CD8 Lineage Choice

Cells whose TCRs are selected by MHC class II become **CD4^+ T helper-lineage** cells, and those selected by MHC class I become **CD8^+ cytotoxic-lineage** cells. During positive selection, DP cells transiently pass through a CD4^+ CD8^lo intermediate.

| Aspect | CD4 lineage | CD8 lineage |
| --- | --- | --- |
| Selecting MHC | Class II | Class I |
| Master regulator | **ThPOK** (*Zbtb7b*) | **Runx3** (with Tox, Gata3 upstream, and others) |
| Co-receptor and Lck | CD4 binds Lck efficiently, giving sustained signal | CD8 coupling to Lck is less efficient |
| Cytokine input | Signals via IL-7 and others support maturation | IL-7R signaling supports CD8 lineage commitment after CD8 downregulation |

A widely discussed **kinetic signaling model** proposes that CD8 expression is transiently downregulated in selected DP cells. If TCR signaling persists (as expected for MHC II, because CD4 remains) the cell commits to the CD4 lineage, and if signaling is lost (as expected for MHC I, because CD8 is reduced) the cell may be rescued by cytokines (e.g., IL-7) and commits to the CD8 lineage. Alternative **instructive** and **stochastic/selective** models also exist, and current understanding likely includes elements of several.

#### Migration to the Medulla

Positively selected cells upregulate **CCR7** and migrate toward medullary chemokines (CCL19, CCL21), moving from the cortex to the medulla for the next stage.

### Negative Selection (Central Tolerance)

#### Principle

**Negative selection** removes thymocytes whose TCRs bind self-pMHC with high affinity or avidity, reducing the risk of autoimmunity. It occurs in two main locations:

- **Cortex:** DP cells encountering strong signals (often from cTECs, DCs, and macrophages) can be deleted.
- **Medulla:** newly formed SP cells are tested against a broad array of self-antigens presented by mTECs and DCs.

#### Tissue-Restricted Antigens, AIRE, and Fezf2

Thymic tolerance requires access to antigens that are normally expressed in specific peripheral tissues.

- **AIRE** (autoimmune regulator) in mature mTECs promotes ectopic expression of thousands of tissue-restricted antigens (TRAs; e.g., insulin), enabling central tolerance to peripheral tissue antigens.
- **Fezf2** controls the expression of a partially distinct set of TRAs.
- DCs (including those that migrate into the thymus from the periphery) bring in additional antigens, and mTECs can transfer antigen to DCs for cross-presentation.

#### Molecular Execution

Strong TCR signaling induces apoptosis chiefly via the **intrinsic (mitochondrial) pathway**, in which **Bim** is a central pro-apoptotic factor and Bcl-2 family balance determines survival. Nur77 and related factors participate in the response. Death receptor pathways (e.g., Fas) have a more limited role in thymic deletion.

#### Treg Diversion

Some thymocytes with relatively high self-reactivity (strong, but below the deletion threshold, or otherwise redirected) develop into **Foxp3^+ regulatory T cells (thymic or "natural" Tregs)**.

- A **two-step model** is widely used: TCR signals first generate CD25^+ Foxp3^- Treg precursors, and IL-2 (and other γc cytokine) signals then induce Foxp3 (and a Foxp3-low population contributes as well).
- Tregs depend on co-stimulation (CD28) and IL-2 signaling.
- Tregs mediate peripheral tolerance and suppress autoreactive effector cells.
- Defects in FOXP3 cause **IPEX syndrome** in humans.

#### Affinity and Avidity: Summary of Outcomes

| TCR signal strength from self-pMHC | Typical fate |
| --- | --- |
| None | Death by neglect |
| Low to moderate | Positive selection (conventional CD4 or CD8 T cell) |
| High | Deletion (negative selection) |
| High but below deletion threshold (in a permissive niche) | Treg or other agonist-selected lineage |

```mermaid
flowchart LR
    A["TCR signal strength from self-pMHC"] --> B{"Signal level"}
    B -- "None" --> C["Death by neglect"]
    B -- "Low to moderate" --> D["Positive selection: conventional naive T cell"]
    B -- "High, deleting" --> E["Clonal deletion via Bim and Nur77"]
    B -- "High, sub-deleting with IL-2 and CD28" --> F["Treg or other agonist-selected lineage"]
```

Formally, the selection outcome can be expressed as a function of affinity ($K$), pMHC density ($\rho$), and co-signals ($\sigma$):

$$\text{Fate} = f(K,\ \rho,\ \sigma)$$

This is a conceptual relationship and not a measured equation. The thresholds that separate positive from negative selection are not fixed numbers and depend on the TCR, the ligand, and the cellular context. [Inference] The precise biophysical parameter that best predicts outcome (affinity, dwell time, or avidity) is not fully settled.

#### Comparison of the Two Selection Events

| Feature | Positive selection | Negative selection |
| --- | --- | --- |
| Main site | Cortex | Cortex and medulla |
| Main presenting cells | cTECs | mTECs, DCs, B cells (and cTECs) |
| Stage affected | DP thymocytes | DP and early SP thymocytes |
| Signal required | Weak to moderate TCR signal | Strong TCR signal |
| Result | Survival, MHC restriction, lineage choice | Apoptosis (or Treg diversion) |
| Failure consequence | Few or no mature T cells (immunodeficiency) | Autoreactive T cells in the periphery (autoimmunity) |

### Unconventional Selection Pathways

Not all T cells follow classical selection. Some lineages are selected by non-classical ligands or by agonist signals.

| Cell type | Selecting molecule | Selecting cell | Features |
| --- | --- | --- | --- |
| iNKT cells | CD1d (lipid antigen) | DP thymocytes | Semi-invariant TCR (Vα14-Jα18 in mice, Vα24-Jα18 in humans); PLZF-dependent innate-like program |
| MAIT cells | MR1 (vitamin B metabolite derivatives) | DP thymocytes | Semi-invariant TCR; innate-like functions |
| CD8αα intraepithelial lymphocyte precursors | Self-agonist peptides | Thymocytes and stromal cells | Agonist selection of cells that would otherwise be deleted |
| Natural Tregs | Self-pMHC II | mTECs and DCs | Foxp3^+; required for tolerance |
| γδ T cell subsets | Variable (e.g., Skint1 for DETCs) | Thymic epithelium | MHC-independent selection |

### Thymic Maturation and Egress

Single-positive (SP) thymocytes undergo several days (approximately 4 to 5 days in mice) of medullary maturation before leaving. Features of maturation include:

- Downregulation of **CD69** and **CD24 (HSA)**; upregulation of **Qa2** (mouse maturation marker).
- Upregulation of **S1PR1** (sphingosine-1-phosphate receptor 1), driven by transcription factors **KLF2** and **Foxo1**.
- Egress along the S1P gradient (higher in blood and lymph than in tissue) through the CMJ vessels.

The newly exported cells are called **recent thymic emigrants (RTEs)**. RTEs remain functionally somewhat immature (e.g., reduced responses) for a period and then join the mature naive T cell pool. Naive T cell survival in the periphery depends on **IL-7** and low-level tonic TCR signals from self-pMHC.

### Timeline and Quantitative Overview

| Event | Approximate duration or magnitude (mouse; varies) |
| --- | --- |
| DN1 to DN4 transit | About 2 weeks total through DN stages |
| β-selection proliferation | Approximately 6 to 8 divisions (estimates vary by study) |
| DP residence | About 3 to 4 days |
| Medullary SP residence | About 4 to 5 days |
| Young adult mouse thymus | On the order of $10^{8}$ thymocytes, majority DP |
| Survival through selection | A few percent (often cited as about 2 to 5%) |

These are approximate values that depend on mouse strain, age, and measurement method.

**Example**

A simple funnel model of selection (illustrative parameters only):

```python
n_dp = 1_000_000          # DP thymocytes entering selection
pos_frac = 0.05           # fraction passing positive selection
neg_deleted = 0.5         # fraction of positively selected cells deleted

after_pos = n_dp * pos_frac
after_neg = after_pos * (1 - neg_deleted)

print(f"DP thymocytes: {n_dp}")
print(f"After positive selection: {int(after_pos)}")
print(f"After negative selection: {int(after_neg)}")
print(f"Overall survival: {after_neg / n_dp:.1%}")
```

**Output**



```
DP thymocytes: 1000000
After positive selection: 50000
After negative selection: 25000
Overall survival: 2.5%
```

The parameter values are chosen for demonstration. Real values differ by species, age, and TCR specificity.

### Experimental Evidence and Methods

| Approach | What it demonstrated |
| --- | --- |
| **MHC knockout mice** (MHC I or MHC II deficient) | Loss of CD8 (MHC I deficiency) or CD4 (MHC II deficiency) SP T cells, showing MHC-dependent positive selection |
| **TCR transgenic mice** (e.g., OT-I, OT-II, H-Y TCR) | Direct tracking of selection fate for a defined TCR, including deletion in the presence of the cognate antigen |
| **Bone marrow chimeras** | Showed that the MHC haplotype of thymic epithelium, not hematopoietic cells, dictates positive selection |
| **Fetal thymic organ culture (FTOC) with altered peptide ligands** | Defined the affinity window: weak ligands select, strong ligands delete |
| **Nur77-GFP reporter mice** | Quantify TCR signal strength experienced during selection |
| **OP9-DL1 co-culture** | Showed that Notch signaling is sufficient to drive T lineage development in vitro |
| **AIRE-deficient mice and patients** | Demonstrated the role of ectopic TRA expression in central tolerance |
| **Single-cell RNA sequencing and TCR sequencing** | Resolve developmental trajectories, selection-associated gene programs, and repertoire changes |
| **Flow cytometry (CD4, CD8, CD44, CD25, CD69, TCRβ)** | Standard staging of thymocyte populations |

### Clinical Relevance

| Condition | Gene or defect | Thymic consequence |
| --- | --- | --- |
| **DiGeorge syndrome (22q11.2 deletion)** | Deletion affecting TBX1 and neighbors; pharyngeal arch defects | Thymic hypoplasia or aplasia, variable T cell deficiency |
| **Nude/FOXN1 deficiency** | *FOXN1* mutation | Thymic epithelial failure, athymia, T cell deficiency |
| **SCID (T^- B^-)** | *RAG1/RAG2*, *DCLRE1C* (Artemis) | Blocked V(D)J recombination; arrest at DN3 |
| **SCID (T^- B^+)** | *IL2RG*, *JAK3*, *IL7R* | Defective cytokine signaling needed for survival and expansion |
| **ADA deficiency** | *ADA* | Metabolite toxicity to lymphocytes causing SCID |
| **Omenn syndrome** | Hypomorphic *RAG* mutations | Restricted oligoclonal T cells, autoimmune-like features |
| **MHC class II deficiency (bare lymphocyte syndrome type II)** | *CIITA*, *RFX5*, *RFXAP*, *RFXANK* | Poor CD4^+ T cell selection |
| **MHC class I deficiency** | *TAP1*, *TAP2*, *TAPBP* | Reduced CD8^+ T cells |
| **ZAP-70 deficiency** | *ZAP70* | Absent CD8^+ T cells and nonfunctional CD4^+ T cells (impaired positive selection) |
| **APS-1 (APECED)** | *AIRE* mutation | Failure of TRA expression, organ-specific autoimmunity |
| **IPEX** | *FOXP3* mutation | Absent functional Tregs, severe multi-organ autoimmunity |
| **Thymoma-associated immunodeficiency and autoimmunity** | Abnormal thymic epithelial tumors | Disrupted selection; associated with autoimmune conditions such as myasthenia gravis |

#### Therapeutic Connections

- **Hematopoietic stem cell transplantation** and **thymus tissue transplantation** are used for severe T cell deficiencies such as complete DiGeorge syndrome (thymus tissue) and SCID (stem cell or gene therapy).
- **Gene therapy** for SCID forms aims to restore normal T cell development.
- **Checkpoint immunotherapy and autoimmunity risk** relate to the strength of central and peripheral tolerance mechanisms. [Inference] Incomplete central deletion of self-reactive clones may influence the autoimmune side effects of immune checkpoint blockade.
- **Immune reconstitution after chemotherapy or transplantation** depends on thymic function, and thymic regeneration is an active area of research.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Positive selection is selection for foreign antigen | It selects for self-pMHC recognition at low to moderate affinity. Foreign antigen is not present in the thymus in the usual case |
| Negative selection removes all self-reactive T cells | It is incomplete. Peripheral tolerance (anergy, Tregs, checkpoints) handles escapees |
| All thymocytes in the thymus become mature T cells | Only a small fraction survive; most die by neglect or deletion |
| T cells undergo somatic hypermutation in the thymus | Conventional T cells do not use somatic hypermutation. Diversity arises by V(D)J recombination |
| CD4 and CD8 lineage choice is purely determined by co-receptor | Co-receptor, signal duration, cytokines, and transcription factors (ThPOK, Runx3) all contribute |
| γδ T cells are selected the same way as αβ T cells | γδ T cells are not MHC-restricted in the classical sense and use different selection logic |

### Study Checklist

- Describe thymic anatomy and the roles of cTECs, mTECs, and DCs.
- Order the DN1 to DN4, DP, and SP stages with their surface markers.
- Explain β-selection, the pre-TCR, and TCRβ allelic exclusion.
- Explain how TCRα rearrangement deletes the TCRδ locus and why TCRα can undergo multiple rounds.
- Compare positive and negative selection in terms of location, antigen-presenting cells, signal strength, and outcome.
- Explain the role of AIRE and Fezf2 in central tolerance.
- Describe CD4 versus CD8 lineage commitment (ThPOK, Runx3, kinetic signaling).
- Explain how Tregs and unconventional T cells arise.
- Connect gene defects (RAG, FOXN1, AIRE, FOXP3, ZAP70) to clinical phenotypes.

**Conclusion**

T cell development couples random generation of receptor diversity with stringent selection. Progenitors commit to the T lineage under Notch signaling, assemble a TCR through V(D)J recombination, and pass through the β-selection checkpoint. DP thymocytes are then tested against self-pMHC: those with no useful recognition die by neglect, those with weak to moderate affinity are positively selected into the CD4 or CD8 lineage, and those with strong self-reactivity are deleted or diverted into the regulatory lineage. Together these processes produce a self-tolerant, MHC-restricted peripheral T cell repertoire. Failures at any step lead to immunodeficiency or autoimmunity, which is why this pathway is central to understanding human immune disease and to designing cell and gene therapies.

**Related Topics**

- V(D)J recombination mechanisms (RAG1/RAG2, RSS, NHEJ, TdT)
- TCR structure, CD3 complex, and TCR signaling
- MHC class I and II antigen processing and presentation
- Thymic epithelial cell biology (FOXN1, AIRE, Fezf2)
- Regulatory T cell development and function
- γδ T cells and innate-like T cells (iNKT, MAIT)
- Peripheral tolerance (anergy, checkpoints, Tregs)
- T cell activation, differentiation, and memory
- Thymic involution and immune aging
- Primary immunodeficiencies (SCID, DiGeorge syndrome)
- Autoimmune disease mechanisms (APS-1, IPEX)
- Thymic regeneration and T cell reconstitution therapies
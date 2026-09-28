## Monoclonal Antibodies


### Overview

Monoclonal antibodies (mAbs) are laboratory-produced antibodies derived from a single B cell clone, giving them uniform specificity for a single epitope on a target antigen. This uniformity distinguishes them from polyclonal antibody preparations, which contain a heterogeneous mixture of antibodies recognizing multiple epitopes. Monoclonal antibody technology has become a foundational platform for diagnostics, immunosuppression, autoimmune disease treatment, infectious disease prophylaxis and treatment, and oncology.

### Antibody Structure Relevant to mAb Design

**Key Points**

- An antibody (immunoglobulin) monomer consists of two identical heavy chains and two identical light chains linked by disulfide bonds, forming a Y-shaped structure.
- The **Fab (fragment antigen-binding) region** contains the variable domains (VH and VL) that determine antigen specificity, including the hypervariable complementarity-determining regions (CDRs) that make direct contact with the epitope.
- The **Fc (fragment crystallizable) region** is constant within a given antibody class and mediates effector functions: binding to Fc receptors on immune cells (enabling antibody-dependent cellular cytotoxicity, ADCC), complement activation (via C1q binding), and interaction with the neonatal Fc receptor (FcRn), which recycles IgG and extends its serum half-life.
- Because the Fc region determines effector function, therapeutic antibody engineering can select or modify the Fc region (isotype, glycosylation) to enhance or silence specific effector functions depending on the therapeutic goal.

### Hybridoma Technology (Original Production Method)

The classical method for generating monoclonal antibodies, developed by Köhler and Milstein:

1. A mouse is immunized with the target antigen, generating a polyclonal B cell response.
2. Antibody-producing B cells (plasma cells) are harvested from the spleen.
3. These B cells are fused with immortalized myeloma cells to create hybridomas — cells that combine the antibody-secreting capacity of the B cell with the indefinite proliferative capacity of the myeloma cell line.
4. Hybridomas are cultured in a selective medium (typically HAT medium: hypoxanthine-aminopterin-thymidine), which permits survival only of successfully fused cells, since unfused myeloma cells lack a required salvage pathway enzyme and unfused B cells cannot survive indefinitely in culture.
5. Individual hybridoma clones are screened and selected for the desired antigen specificity, then expanded to produce a continuous, uniform supply of monoclonal antibody.

```mermaid
flowchart TD
    A[Immunize Mouse with Antigen] --> B[Harvest Antibody-Producing B Cells from Spleen]
    C[Immortalized Myeloma Cell Line] --> D[Cell Fusion]
    B --> D
    D --> E[Hybridoma Cells]
    E --> F[Selection in HAT Medium]
    F --> G[Surviving Fused Hybridomas]
    G --> H[Screen Clones for Target Specificity]
    H --> I[Expand Selected Clone]
    I --> J[Continuous Monoclonal Antibody Production]
```

### Antibody Engineering and Humanization

A central challenge for therapeutic use of hybridoma-derived (fully murine) antibodies is immunogenicity: the human immune system can recognize the mouse-derived protein as foreign, generating human anti-mouse antibodies (HAMA) that neutralize the drug and can cause hypersensitivity reactions. This has driven progressive engineering toward more "humanized" antibody constructs:

| Category | Composition (Mouse : Human) | Naming Suffix (older convention) | Immunogenicity Risk |
| --- | --- | --- | --- |
| Murine | ~100% mouse | -omab | Highest |
| Chimeric | ~33% mouse (variable regions), ~67% human (constant regions) | -ximab | Moderate |
| Humanized | ~5–10% mouse (CDRs only), ~90-95% human | -zumab | Low |
| Fully Human | 100% human | -umab | Lowest |

- **Chimeric antibodies** fuse murine variable (antigen-binding) regions onto human constant regions, retaining original antigen specificity while reducing immunogenicity (e.g., rituximab, infliximab).
- **Humanized antibodies** graft only the murine complementarity-determining regions (CDRs) — the specific loops making antigen contact — onto an otherwise fully human antibody framework (e.g., trastuzumab, omalizumab).
- **Fully human antibodies** are produced without any murine sequence, typically using transgenic mice engineered to carry human immunoglobulin genes, or through phage display library screening entirely in vitro (e.g., adalimumab, panitumumab).

[Note: the World Health Organization revised international nonproprietary naming conventions in 2021, phasing out the source-indicating infixes (e.g., -zu-, -xi-, -u-) shown in the table above for newly named antibodies; the table reflects the historical convention still widely used to describe older, currently marketed antibodies.]

### Antibody Fragments and Engineered Formats

Beyond full-length IgG molecules, engineered antibody formats are used to modify pharmacokinetics, tissue penetration, or valency:

- **Fab fragments**: Contain only the antigen-binding region without the Fc domain, lacking effector function and having a shorter half-life due to the absence of FcRn-mediated recycling (e.g., ranibizumab for intraocular use, where smaller size aids tissue penetration).
- **F(ab')2 fragments**: Contain two Fab regions joined by disulfide bonds, retaining bivalent antigen binding without the Fc region.
- **Single-chain variable fragments (scFv)**: The VH and VL domains connected by a synthetic peptide linker, forming the smallest antigen-binding unit; commonly used as the extracellular targeting domain in CAR-T cell constructs.
- **Bispecific antibodies**: Engineered to simultaneously bind two distinct epitopes or antigens, often on different cell types. A prominent example is blinatumomab, a bispecific T-cell engager (BiTE) that simultaneously binds CD19 on malignant B cells and CD3 on T cells, physically bridging the two to trigger T cell-mediated killing of the tumor cell independent of T cell receptor-MHC recognition.
- **Antibody-drug conjugates (ADCs)**: A monoclonal antibody chemically linked to a cytotoxic payload via a stable linker, enabling the antibody's targeting specificity to deliver the toxic agent selectively to antigen-expressing cells while sparing normal tissue (e.g., trastuzumab emtansine, targeting HER2-positive cells with a microtubule-disrupting payload).

```mermaid
flowchart LR
    A[Full-Length IgG] --> B[Fab Fragment]
    A --> C[F ab' 2 Fragment]
    A --> D[scFv]
    D --> E[CAR-T Extracellular Domain]
    A --> F[Bispecific Antibody]
    F --> G[Simultaneous Binding: Tumor Antigen + CD3]
    A --> H[Antibody-Drug Conjugate]
    H --> I[Targeted Cytotoxic Payload Delivery]
```

### Mechanisms of Therapeutic Action

Monoclonal antibodies achieve therapeutic effects through several distinct mechanisms, often in combination:

1. **Neutralization**: Direct binding blocks a ligand-receptor interaction or a pathogen's ability to enter cells (e.g., anti-VEGF antibodies like bevacizumab blocking angiogenic signaling; anti-viral neutralizing antibodies blocking receptor engagement).
2. **Receptor Antagonism/Agonism**: Binding to a cell-surface receptor can block downstream signaling (antagonism) or, less commonly, trigger it (agonism).
3. **Antibody-Dependent Cellular Cytotoxicity (ADCC)**: The Fc region of an antibody bound to a target cell engages Fc receptors (particularly FcγRIIIa) on NK cells and other effectors, triggering target cell lysis.
4. **Complement-Dependent Cytotoxicity (CDC)**: Antibody binding activates the classical complement pathway via C1q engagement, forming the membrane attack complex on the target cell.
5. **Immune Checkpoint Blockade**: Antibodies block inhibitory receptor-ligand interactions (e.g., PD-1/PD-L1, CTLA-4) to restore endogenous T cell anti-tumor activity, as covered under tumor immunology and immune checkpoint inhibitors.
6. **Targeted Payload Delivery**: As with antibody-drug conjugates, the antibody serves purely as a delivery vehicle rather than as the direct effector.

### Clinical Applications by Category

| Application Area | Example Agents | Target |
| --- | --- | --- |
| Autoimmune/Inflammatory disease | Infliximab, adalimumab | TNF-alpha |
| Autoimmune/Inflammatory disease | Rituximab | CD20 (B cell depletion) |
| Transplant immunosuppression | Basiliximab | IL-2 receptor (CD25) |
| Oncology (checkpoint blockade) | Pembrolizumab, nivolumab | PD-1 |
| Oncology (targeted therapy) | Trastuzumab | HER2 |
| Allergic disease | Omalizumab | IgE |
| Infectious disease prophylaxis | Palivizumab | RSV fusion protein |
| Hypercholesterolemia | Evolocumab | PCSK9 |
| Migraine prevention | Erenumab | CGRP receptor |

### Pharmacokinetic Considerations

Monoclonal antibodies are large proteins (approximately 150 kDa for full-length IgG) and are therefore administered parenterally (intravenous, subcutaneous, or intramuscular), as they would be degraded by gastrointestinal proteolysis if given orally. Full-length IgG antibodies benefit from FcRn-mediated recycling, which protects them from lysosomal degradation and confers relatively long serum half-lives, often on the order of one to three weeks, allowing infrequent dosing schedules (e.g., every two to eight weeks) compared to small-molecule drugs. Engineered fragments lacking the Fc region (such as Fab fragments) lose this recycling benefit and are cleared more rapidly, generally through renal filtration.

### Adverse Effects and Safety Considerations

- **Infusion reactions**: Can range from mild (fever, chills) to severe (anaphylaxis), and are generally more common with chimeric or murine antibodies than with fully human constructs, though [Behavior may vary based on the specific agent, infusion rate, and pre-medication protocol used].
- **Immunogenicity**: Development of anti-drug antibodies can reduce efficacy over time and increase infusion reaction risk, particularly relevant with less-humanized constructs.
- **On-target, off-tumor toxicity**: Because many tumor-associated antigens are also expressed at lower levels on normal tissue, targeted therapies can produce toxicity in normal tissues expressing the same antigen (e.g., cardiotoxicity with anti-HER2 therapy, given baseline HER2 expression in cardiac tissue).
- **Immune-related adverse events**: Specific to checkpoint inhibitor antibodies, as discussed under tumor immunology, resulting from loss of peripheral immune tolerance.
- **Cytokine release syndrome**: Particularly associated with T-cell engaging bispecific antibodies (e.g., blinatumomab) and CAR-T therapies, due to massive cytokine release following widespread T cell activation.

### Clinical Example

**Example**

A patient with rheumatoid arthritis inadequately controlled on methotrexate is started on adalimumab, a fully human monoclonal antibody targeting TNF-alpha. By neutralizing this pro-inflammatory cytokine, the drug reduces synovial inflammation and joint destruction. Because adalimumab is fully human, the risk of anti-drug antibody formation is lower than it would be with an older chimeric anti-TNF agent, though it is not eliminated entirely, and periodic monitoring for loss of clinical response (which can indicate immunogenicity) remains part of long-term management.

### Related Topics

- Antibody Structure and Immunoglobulin Classes
- Immune Checkpoint Inhibitors in Tumor Immunology
- CAR-T Cell Therapy and Antigen-Binding Domain Design
- Complement System Activation Pathways
- Antibody-Dependent Cellular Cytotoxicity and Fc Receptor Biology
- Autoimmune Disease Mechanisms and Biologic Therapies
- Pharmacokinetics of Biologic Drugs
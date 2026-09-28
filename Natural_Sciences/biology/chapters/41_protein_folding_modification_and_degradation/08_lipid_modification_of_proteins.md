## Lipid Modification of Proteins


### Overview

Lipid modification, or lipidation, is the covalent attachment of lipid moieties to proteins, serving primarily to anchor otherwise hydrophilic proteins to cellular membranes and, in several cases, to mediate specific protein-protein interactions through the resulting hydrophobic surface. Unlike most other post-translational modifications, which alter charge or create binding motifs through polar chemical groups, lipidation works principally through hydrophobic partitioning into lipid bilayers, making it a distinct and mechanistically specialized category of PTM.

### Major Classes of Protein Lipidation

**Key Points**

- **Myristoylation**: N-terminal, largely co-translational and irreversible
- **Palmitoylation**: Cysteine-linked, the only major reversible lipid modification
- **Prenylation**: C-terminal, comprising farnesylation and geranylgeranylation, generally irreversible
- **GPI anchoring**: C-terminal, a complex glycolipid structure anchoring proteins to the extracellular leaflet of the plasma membrane
- **Cholesterylation**: A rarer modification, notably characterizing Hedgehog family signaling proteins

```mermaid
flowchart TD
    A[Protein Lipidation] --> B[N-terminal:<br/>Myristoylation]
    A --> C[Cysteine-linked:<br/>Palmitoylation - reversible]
    A --> D[C-terminal prenylation]
    D --> E[Farnesylation]
    D --> F[Geranylgeranylation]
    A --> G[GPI anchoring]
    A --> H[Cholesterylation]
```

### Myristoylation

Covalent attachment of the 14-carbon saturated fatty acid **myristate** to an N-terminal glycine residue, via an amide bond.

- Catalyzed by **N-myristoyltransferase (NMT)**, typically occurring **co-translationally**, immediately after the initiator methionine is removed by methionine aminopeptidase, exposing the glycine at the new N-terminus
- Requires a specific N-terminal consensus sequence beginning with Gly at position 2 (following Met removal), generally with additional favorable residues at nearby positions
- Essentially **irreversible** under normal physiological conditions — no well-characterized demyristoylase reverses this modification during the protein's functional lifetime
- **Example substrates**: Many Src-family tyrosine kinases, the HIV Gag polyprotein (myristoylation is required for proper membrane targeting during viral particle assembly), and several G-protein alpha subunits

$$\text{Protein-Gly-NH}_2 + \text{Myristoyl-CoA} \xrightarrow{\text{NMT}} \text{Protein-Gly-NH-Myristoyl} + \text{CoA-SH}$$

### Palmitoylation

Covalent attachment of the 16-carbon saturated fatty acid **palmitate**, most commonly to a cysteine thiol group via a **thioester bond** (S-palmitoylation) — distinguishing it mechanistically and functionally from the other major lipid modifications.

#### Reversibility: A Defining Feature

- **Writers**: **DHHC family** palmitoyltransferases (named for their conserved Asp-His-His-Cys catalytic motif), a family of polytopic membrane-embedded enzymes
- **Erasers**: **Acyl-protein thioesterases (APTs)** and related enzymes hydrolyze the thioester bond, releasing palmitate
- Because the thioester linkage is chemically labile and enzymatically reversible, palmitoylation is the **only major lipid modification subject to dynamic, regulated cycling** between the membrane-anchored and cytosolic states of a substrate protein — conceptually analogous to the reversibility seen in phosphorylation, though achieved through an entirely different chemistry

**Example — Ras GTPase trafficking**: Certain Ras isoforms (e.g., H-Ras, N-Ras) require both prenylation (irreversible, see below) and palmitoylation (reversible) for proper membrane localization; cycles of palmitoylation and depalmitoylation allow these Ras proteins to shuttle between the plasma membrane and the Golgi, contributing to spatial regulation of Ras signaling output.

### Prenylation

Covalent attachment of an isoprenoid lipid group to a C-terminal cysteine residue, generally within a defined C-terminal motif.

#### The CAAX Motif and Processing Cascade

Most prenylated proteins terminate in a **CAAX motif** (Cysteine, two Aliphatic residues, and any residue, X), which directs a coordinated, multi-step maturation process:

1. **Prenylation**: Farnesyltransferase (FTase) or geranylgeranyltransferase I (GGTase-I) attaches the isoprenoid group to the CAAX cysteine, with the identity of the X residue generally influencing which enzyme preferentially acts
2. **AAX cleavage**: The **Ras-converting enzyme 1 (RCE1)** protease removes the terminal three residues (AAX), leaving the prenylated cysteine as the new C-terminus
3. **Carboxymethylation**: **Isoprenylcysteine carboxyl methyltransferase (ICMT)** methylates the newly exposed C-terminal carboxyl group, neutralizing its negative charge and further enhancing membrane affinity

$$\text{Protein-CAAX} \xrightarrow{\text{FTase/GGTase-I}} \text{Protein-C(prenyl)-AAX} \xrightarrow{\text{RCE1}} \text{Protein-C(prenyl)} \xrightarrow{\text{ICMT}} \text{Protein-C(prenyl)-OMe}$$

#### Farnesylation vs. Geranylgeranylation

| Feature | Farnesylation | Geranylgeranylation |
| --- | --- | --- |
| Isoprenoid chain length | 15 carbons (farnesyl) | 20 carbons (geranylgeranyl) |
| Enzyme | Farnesyltransferase (FTase) | Geranylgeranyltransferase I (GGTase-I) |
| Example substrates | H-Ras, N-Ras (partial), lamin A/B | K-Ras (predominant), Rho/Rac/Cdc42 family GTPases |

**[Inference]** The precise determinants governing which CAAX-motif proteins are preferentially farnesylated versus geranylgeranylated are generally understood to depend substantially on the identity of the C-terminal X residue, though cross-prenylation and context-dependent exceptions have been documented, and the complete predictive rule set is not considered fully exhaustive across all CAAX-motif proteins.

### GPI Anchoring

A structurally elaborate C-terminal modification in which a pre-assembled **glycosylphosphatidylinositol (GPI) anchor** is attached to the C-terminus of a protein, tethering it to the extracellular leaflet of the plasma membrane.

- Synthesized and attached in the endoplasmic reticulum: a specific **GPI transamidase complex** cleaves a C-terminal GPI-attachment signal sequence and simultaneously attaches the pre-formed GPI glycolipid moiety
- GPI-anchored proteins are exclusively **extracellular-facing**, since attachment occurs on the luminal (topologically equivalent to extracellular) face of the ER membrane
- **Example substrates**: Numerous cell-surface receptors, enzymes, and adhesion molecules, including prion protein (PrP), whose GPI anchor is relevant to prion disease biology, and various complement regulatory proteins (deficiency in GPI anchor biosynthesis causes paroxysmal nocturnal hemoglobinuria, due to loss of GPI-anchored complement regulatory proteins on blood cell surfaces)
- GPI-anchored proteins are notably enriched in **lipid rafts**, specialized membrane microdomains implicated in signal transduction clustering

### Cholesterylation

A rare and highly specific modification, best characterized in the **Hedgehog family** of developmental signaling proteins.

- The Hedgehog precursor protein undergoes autoproteolytic cleavage, during which the C-terminal cleavage product covalently attaches a **cholesterol** moiety to the newly generated C-terminus of the N-terminal signaling fragment
- The N-terminal signaling domain is additionally **palmitoylated** at its N-terminus, giving mature Hedgehog ligand dual lipidation — a combination proposed to be important for proper long-range signaling gradient formation and receptor engagement in developmental patterning

### Functional Consequences of Lipidation

| Consequence | Explanation |
| --- | --- |
| Membrane targeting | The primary and most universal function — converting an otherwise soluble protein into one capable of stable or regulated membrane association |
| Subcellular trafficking | Coupled prenylation/palmitoylation cycles (e.g., Ras) enable dynamic shuttling between membrane compartments |
| Protein-protein interaction | Some lipid modifications create or stabilize interfaces recognized by specific lipid-binding domains on partner proteins |
| Regulation of protein half-life | In some cases, lipidation state can influence protein stability or susceptibility to degradation pathways |
| Signal gradient formation | Dual lipidation of Hedgehog ligands is implicated in modulating the range and potency of developmental signaling gradients |

### Detection Methods

| Method | Application |
| --- | --- |
| Metabolic labeling with clickable lipid analogs (e.g., alkynyl-palmitate, alkynyl-myristate) | Click chemistry-based detection and enrichment of lipidated proteins |
| Acyl-biotin exchange (ABE) | Specific chemical method for detecting reversible S-palmitoylation by exploiting thioester bond lability |
| Mass spectrometry | Direct identification and site-mapping of lipid modifications on purified or enriched proteins |
| Radiolabeled lipid precursors (historical) | Classical metabolic labeling approach, largely superseded by click chemistry-based methods in current research |

### Disease and Therapeutic Relevance

- **Cancer**: Because oncogenic Ras proteins require prenylation for membrane localization and downstream signaling activity, **farnesyltransferase inhibitors (FTIs)** were developed as a targeted anticancer strategy; clinical efficacy against K-Ras-driven cancers specifically was limited by K-Ras's ability to undergo alternative geranylgeranylation when farnesylation is blocked, illustrating a biochemical escape mechanism that constrained this particular therapeutic approach
- **Prion disease**: The GPI anchor of prion protein (PrP) is implicated in the membrane-associated conformational conversion process central to prion disease pathogenesis
- **Paroxysmal nocturnal hemoglobinuria**: A hematologic disease caused by acquired somatic mutations disrupting GPI anchor biosynthesis, resulting in loss of GPI-anchored complement regulatory proteins and consequent complement-mediated hemolysis
- **Developmental disorders**: Disruption of Hedgehog pathway lipidation and signaling is implicated in various congenital developmental abnormalities, given Hedgehog signaling's central role in embryonic patterning

### Related Topics

- Post-translational modifications overview (phosphorylation, ubiquitination, glycosylation)
- Ras GTPase signaling and oncogenic activation
- Hedgehog signaling pathway in developmental biology
- Lipid rafts and membrane microdomain organization
- GPI anchor biosynthesis and paroxysmal nocturnal hemoglobinuria
- Prion protein structure and prion disease mechanisms
- Signal recognition particle pathway and co-translational protein targeting
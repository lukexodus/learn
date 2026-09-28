## Plant Receptors and Signal Transduction


### Overview

Plant hormone perception relies on a structurally diverse set of receptor mechanisms, ranging from nuclear F-box/co-receptor systems to plasma-membrane receptor kinases and soluble intracellular receptors. Unlike animal systems, which rely heavily on GPCRs and receptor tyrosine kinases, plants predominantly use receptor-like kinases (RLKs), nuclear hormone-receptor complexes involving targeted proteolysis, and PP2C-phosphatase-coupled systems. This section documents receptor classes by structural mechanism and the downstream transduction logic of each.

### Classification of Plant Hormone Receptor Mechanisms

**Key Points**

- **Nuclear/proteolysis-coupled receptors**: Hormone binding promotes ubiquitin-ligase-mediated degradation of a repressor protein (auxin, jasmonate, gibberellin, strigolactone systems).
- **Membrane-bound receptor-like kinases (RLKs)**: Extracellular ligand binding triggers kinase domain trans-phosphorylation and downstream phosphorelay (brassinosteroid, peptide hormones, some pattern-recognition receptors).
- **Soluble cytoplasmic/nuclear receptors coupled to phosphatase inhibition**: Hormone binding inhibits a negative regulatory phosphatase, releasing a kinase cascade (abscisic acid).
- **Two-component phosphorelay systems**: Histidine kinase receptors transfer phosphate groups through intermediate proteins to transcriptional regulators (cytokinin, and ethylene's upstream perception, though ethylene signaling diverges downstream).
- **Gaseous ligand receptors with metal cofactors**: Copper-dependent receptors bind a gaseous hormone directly (ethylene).

### Auxin Perception: TIR1/AFB–Aux/IAA–ARF System

**Key Points**

- **TIR1 (TRANSPORT INHIBITOR RESPONSE 1)** and paralogous AFB proteins are F-box subunits of an SCF (SKP1-CUL1-F-box) E3 ubiquitin ligase complex.
- Auxin (IAA) acts as a "molecular glue," binding in a pocket at the TIR1–Aux/IAA interface and increasing the affinity between TIR1 and Aux/IAA repressor proteins rather than inducing a classical allosteric conformational change in a separate receptor.
- Aux/IAA proteins, once bound, are polyubiquitinated and degraded via the 26S proteasome.
- In the absence of auxin, Aux/IAA proteins heterodimerize with **ARF (Auxin Response Factor)** transcription factors and recruit **TOPLESS (TPL)** co-repressor complexes, silencing auxin-responsive genes.
- Auxin-triggered Aux/IAA degradation releases ARFs to activate (or in some cases repress, depending on ARF class) transcription of auxin-responsive genes containing **AuxRE (auxin response element)** promoter motifs.

$$\text{Auxin} + \text{TIR1-Aux/IAA} \rightarrow \text{Enhanced complex affinity} \rightarrow \text{Aux/IAA ubiquitination} \rightarrow \text{Degradation} \rightarrow \text{ARF-driven transcription}$$

### Gibberellin Perception: GID1–DELLA–SCF System

**Key Points**

- **GID1 (GIBBERELLIN INSENSITIVE DWARF1)** is a soluble receptor with structural similarity to hormone-sensitive lipases, lacking the catalytic activity of that enzyme family.
- GA binding induces a conformational change in GID1's N-terminal lid domain, which closes over the bound hormone and creates a new surface for DELLA protein interaction.
- The GID1-GA-DELLA ternary complex is recognized by the F-box protein **SLY1** (Arabidopsis) or **GID2** (rice), components of an SCF complex, leading to DELLA polyubiquitination and degradation.
- DELLA removal releases sequestered transcription factors (PIFs, BZR1, JAZs — see hormone-interactions content) to drive growth-promoting transcriptional programs.

### Jasmonate Perception: COI1–JAZ System

**Key Points**

- **COI1 (CORONATINE INSENSITIVE 1)** is the F-box component of an SCF complex, structurally and mechanistically analogous to TIR1.
- The bioactive form, jasmonoyl-isoleucine (JA-Ile), binds at the COI1–JAZ interface, again functioning as a molecular glue.
- JAZ (JASMONATE ZIM-domain) repressor proteins are degraded following ubiquitination, releasing transcription factors such as **MYC2** from TOPLESS-mediated repression.
- This receptor architecture (F-box + Aux/IAA-like repressor + molecular-glue ligand) is shared structurally across auxin, jasmonate, and — with different specific components — gibberellin systems, representing a broadly conserved plant strategy for hormone-triggered proteolysis.

### Strigolactone Perception: D14 Hydrolase-Receptor

Covered in detail under strigolactone-specific content; summarized here for comparative purposes: D14 is unusual among plant receptors in that it is catalytically active on its own ligand, with the hydrolyzed product remaining covalently associated with the receptor to produce the conformational change required for downstream SCF^MAX2 engagement. This is mechanistically distinct from the molecular-glue mechanism of TIR1/COI1/GID1, where the intact hormone is retained.

### Abscisic Acid Perception: PYR/PYL/RCAR–PP2C–SnRK2 System

**Key Points**

- **PYR/PYL/RCAR** proteins are soluble START-domain receptors that bind ABA in an internal ligand-binding pocket.
- ABA binding closes a "gate" loop over the pocket, creating a surface that allows the receptor to bind and inhibit **clade-A PP2C phosphatases** (e.g., ABI1, ABI2, HAB1).
- In the absence of ABA, PP2Cs constitutively dephosphorylate and inactivate **SnRK2 kinases** (SNF1-related kinase 2 family, e.g., SnRK2.6/OST1).
- ABA-bound receptor inhibition of PP2C allows SnRK2 autophosphorylation and activation.
- Active SnRK2 phosphorylates downstream targets including the transcription factor **ABF/AREB** (driving ABA-responsive gene expression) and the **SLAC1 anion channel** in guard cells (driving stomatal closure).

This receptor mechanism is fundamentally different from the SCF-based systems: it operates through phosphatase inhibition and kinase cascade activation rather than targeted protein degradation, making ABA signaling faster and more directly coupled to ion channel regulation — relevant to its role in rapid stomatal responses.

$$\text{ABA} + \text{PYR/PYL} \dashv \text{PP2C} \Rightarrow \text{SnRK2 active} \Rightarrow \text{ABF phosphorylation, SLAC1 activation}$$

### Cytokinin Perception: Two-Component Phosphorelay (AHK–AHP–ARR)

**Key Points**

- **AHK (ARABIDOPSIS HISTIDINE KINASE)** receptors (AHK2, AHK3, AHK4/CRE1) are plasma-membrane/ER-localized hybrid histidine kinases with an extracellular cytokinin-binding CHASE domain.
- Cytokinin binding triggers receptor autophosphorylation on a conserved histidine residue.
- The phosphate is relayed intramolecularly to an aspartate residue, then transferred to mobile **AHP (Histidine Phosphotransfer Protein)** intermediates.
- Phosphorylated AHPs translocate to the nucleus and transfer the phosphate to **type-B ARR (Response Regulator)** transcription factors, activating cytokinin-responsive gene expression, including induction of type-A ARRs, which act as negative-feedback regulators of the pathway.
- This multi-step phosphorelay (His→Asp→His→Asp) is structurally homologous to bacterial two-component signaling systems, an evolutionary hallmark distinguishing cytokinin/ethylene upstream perception from other plant hormone systems.

### Ethylene Perception: ETR/ERS Receptor Family

**Key Points**

- Ethylene receptors (ETR1, ETR2, ERS1, ERS2, EIN4 in Arabidopsis) are ER-membrane-localized proteins related to bacterial two-component histidine kinases, requiring a copper cofactor (delivered by the RAN1 transporter) for ethylene binding.
- Unlike most receptors, ethylene receptors are **active repressors in the absence of hormone**: unliganded receptors activate the downstream kinase **CTR1 (CONSTITUTIVE TRIPLE RESPONSE 1)**, a Raf-like kinase that phosphorylates and inhibits **EIN2**.
- Ethylene binding inactivates the receptor complex, which inactivates CTR1, allowing unphosphorylated EIN2's C-terminal domain to be cleaved and translocate to the nucleus.
- Nuclear EIN2 C-terminal fragment stabilizes transcription factors **EIN3/EIL1**, which drive ethylene-responsive transcription (including *ERF1*, relevant to hormone cross-talk).
- This is a double-negative regulatory architecture ("receptor represses a repressor"), distinct from the direct activation logic of the phosphorelay and SCF systems.

### Brassinosteroid Perception: BRI1–BAK1 Receptor Kinase Complex

**Key Points**

- **BRI1 (BRASSINOSTEROID INSENSITIVE 1)** is a leucine-rich repeat receptor kinase (LRR-RK) with an extracellular island domain that directly binds brassinosteroid.
- Ligand binding promotes heterodimerization with the co-receptor **BAK1/SERK3**, triggering reciprocal trans-phosphorylation that activates the intracellular kinase domains.
- Downstream, this inactivates the constitutively active kinase **BIN2** (a GSK3-like kinase that otherwise phosphorylates and inhibits BZR1/BES1 transcription factors).
- Dephosphorylated BZR1/BES1 (via PP2A phosphatase action once BIN2 is inactivated) accumulate in the nucleus and regulate brassinosteroid-responsive gene expression.
- BAK1 is a shared co-receptor used by multiple RLK pathways (including pattern-recognition receptors FLS2 and EFR in immunity), representing a signaling-component-level cross-talk node between growth and defense pathways.

### Comparative Receptor Mechanism Table

| Hormone | Receptor | Receptor Class | Core Downstream Mechanism |
| --- | --- | --- | --- |
| Auxin | TIR1/AFB | F-box (SCF) | Molecular glue; Aux/IAA degradation |
| Gibberellin | GID1 | Soluble hydrolase-fold | Conformational change; DELLA degradation via SCF |
| Jasmonate | COI1 | F-box (SCF) | Molecular glue; JAZ degradation |
| Strigolactone | D14 | α/β-hydrolase (catalytic receptor) | Hydrolysis-coupled conformational change; D53/SMXL degradation via SCF |
| Abscisic acid | PYR/PYL/RCAR | Soluble START-domain | PP2C inhibition; SnRK2 kinase activation |
| Cytokinin | AHK2/3/4 | Histidine kinase (two-component) | His-Asp phosphorelay to type-B ARRs |
| Ethylene | ETR1/ERS1/etc. | Histidine kinase-related, Cu-dependent | Double-negative: inactivates CTR1, releases EIN2/EIN3 |
| Brassinosteroid | BRI1–BAK1 | LRR receptor kinase | Trans-phosphorylation; BIN2 inactivation, BZR1/BES1 release |

### Signal Transduction Logic Diagram (Mermaid)

```mermaid
flowchart TD
    subgraph SCF_Systems["SCF-based degradation systems"]
        A1["Auxin-TIR1"] --> A2["Aux/IAA degradation"] --> A3["ARF activation"]
        G1["GA-GID1"] --> G2["DELLA degradation"] --> G3["PIF/BZR1/JAZ released"]
        J1["JA-Ile-COI1"] --> J2["JAZ degradation"] --> J3["MYC2 activation"]
        S1["SL-D14 hydrolysis"] --> S2["D53/SMXL degradation"] --> S3["Branching TFs de-repressed"]
    end
    subgraph Phosphorelay["Two-component phosphorelay"]
        C1["Cytokinin-AHK"] --> C2["His-Asp relay via AHP"] --> C3["Type-B ARR activation"]
    end
    subgraph DoubleNegative["Double-negative kinase cascade"]
        E1["Ethylene-ETR/ERS"] -->|inactivates| E2["CTR1 kinase"]
        E2 -->|normally inhibits| E3["EIN2"]
        E3 --> E4["EIN3/EIL1 stabilization"]
    end
    subgraph PhosphataseInhibition["Phosphatase inhibition cascade"]
        B1["ABA-PYR/PYL"] -->|inhibits| B2["PP2C phosphatase"]
        B2 -->|normally inhibits| B3["SnRK2 kinase"]
        B3 --> B4["ABF/SLAC1 phosphorylation"]
    end
    subgraph RLK_System["Receptor kinase trans-phosphorylation"]
        R1["BR-BRI1"] --> R2["BAK1 heterodimerization"] --> R3["BIN2 inactivation"] --> R4["BZR1/BES1 accumulation"]
    end
```

### Example: Identifying Receptor Class from Mutant Phenotype

**Scenario**: A mutant shows constitutive activation of a hormone response pathway even in the complete absence of the hormone, and the mutation maps to the hormone-binding receptor gene itself.

**Diagnostic reasoning:**

1. For SCF-based systems (auxin, GA, JA, SL), a gain-of-function receptor mutation constitutively promoting repressor degradation would phenocopy hormone treatment — plausible if the mutation stabilizes the receptor–repressor interface independent of ligand.
2. For the ethylene system, loss-of-function receptor mutations (not gain-of-function) produce constitutive signaling, because unliganded receptors are normally active repressors (via CTR1) — a documented example is the *etr1* class of receptor mutants when non-functional, contrasted with the specific dominant *etr1-1* allele, which instead locks the receptor in a signaling-incompetent state and causes ethylene insensitivity. This inverse logic (loss-of-function → constitutive response) is a hallmark that should immediately flag an ETR/ERS-type double-negative receptor rather than an SCF or phosphorelay system.
3. For ABA, a receptor mutation eliminating PP2C-inhibitory capacity would reduce, not increase, downstream signaling — behaving oppositely to the ethylene case, since PYR/PYL is a positive-acting inhibitor of a negative regulator (PP2C), one additional negative step removed from ETR1's logic.

This receptor-class-dependent reasoning about gain- vs. loss-of-function phenotypes is a frequently tested conceptual checkpoint distinguishing genuine understanding of pathway architecture from rote memorization of gene names.

### Shared Structural Motifs Across Receptor Families

**Key Points**

- **F-box/SCF machinery** is reused across auxin, GA, and JA perception, with substrate specificity determined by the F-box protein (TIR1/AFB, SLY1/GID2, COI1) rather than by distinct ubiquitin ligase core machinery — an example of modular reuse of a conserved proteolytic system across independently evolved ligand-binding interfaces.
- **LRR (leucine-rich repeat) domains** appear in both hormone receptors (BRI1) and immune pattern-recognition receptors (FLS2, EFR), with BAK1 as a shared co-receptor, illustrating convergent use of a single structural fold and partner protein across growth and defense signaling.
- **START/Bet v1-like domains** in PYR/PYL receptors are structurally related to a broader family of small-molecule-binding proteins found across plant and other eukaryotic lineages [Inference — the evolutionary origin of this domain's recruitment to ABA perception specifically remains an active area of comparative genomic study].

**Related Topics**

- SCF ubiquitin ligase complex assembly and proteasome-mediated degradation
- DELLA protein integration hub (see Hormone Interactions)
- Guard cell signaling and stomatal aperture control
- Receptor-like kinase evolution and the LRR-RK superfamily
- Two-component signaling systems in bacteria vs. plants (evolutionary comparison)
- Pattern-recognition receptors and innate immune signaling
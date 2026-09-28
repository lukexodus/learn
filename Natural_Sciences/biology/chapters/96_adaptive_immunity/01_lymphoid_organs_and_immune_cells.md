## Lymphoid Organs and Immune Cells


### Overview

The adaptive immune system is organized around a specialized set of tissues and organs — collectively the **lymphoid system** — where immune cells develop, mature, and encounter antigen. These are conventionally divided into **primary (central) lymphoid organs**, where lymphocytes develop and undergo selection, and **secondary (peripheral) lymphoid organs**, where mature lymphocytes encounter antigen and mount adaptive immune responses.

### Primary Lymphoid Organs

**Bone Marrow**

The site of **hematopoiesis** in adults, where all blood cell lineages originate from hematopoietic stem cells (HSCs). For the adaptive immune system, bone marrow is the site of:

- **B lymphocyte development**: Complete maturation through the pro-B, pre-B, immature, and (in part) mature B cell stages occurs in the bone marrow, including immunoglobulin gene rearrangement and central (negative) selection against strongly self-reactive receptors.
- **Common lymphoid progenitor generation**: The shared precursor giving rise to B cells, T cells (which migrate to the thymus to complete maturation), and innate lymphoid cells/NK cells.

**Thymus**

A bilobed organ located in the anterior mediastinum, the site of **T lymphocyte development**. T cell precursors (thymocytes) migrate from the bone marrow to the thymus, where they undergo:

- **T cell receptor (TCR) gene rearrangement**, generating a diverse repertoire of antigen specificities.
- **Positive selection** in the thymic cortex: thymocytes whose TCR can bind self-MHC molecules with appropriate low-to-moderate affinity survive; those unable to bind self-MHC at all die by neglect (apoptosis).
- **Negative selection** in the thymic medulla: thymocytes whose TCR binds self-peptide-MHC complexes with excessively high affinity are eliminated (or diverted to regulatory T cell lineages), a key mechanism of **central tolerance**.
- The thymic medulla expresses the transcription factor **AIRE (autoimmune regulator)**, which drives ectopic expression of a wide range of tissue-restricted self-antigens, allowing negative selection against antigens that would otherwise only be encountered in peripheral organs.

The thymus undergoes progressive **involution** (replacement of functional thymic tissue with fatty tissue) with age, contributing to reduced naive T cell output later in life, though thymic output does not cease entirely.

```mermaid
flowchart TD
    A[Hematopoietic Stem Cell - Bone Marrow] --> B[Common Lymphoid Progenitor]
    B --> C[B Cell Lineage]
    B --> D[T Cell Precursor]
    C --> E[B Cell Maturation in Bone Marrow]
    E --> F[Central Tolerance Selection]
    F --> G[Mature Naive B Cell to Periphery]
    D --> H[Migrates to Thymus]
    H --> I[TCR Gene Rearrangement - Cortex]
    I --> J[Positive Selection - Cortex]
    J --> K[Negative Selection - Medulla, AIRE-dependent]
    K --> L[Mature Naive T Cell to Periphery]
```

### Secondary (Peripheral) Lymphoid Organs

Secondary lymphoid organs are the sites where naive lymphocytes encounter antigen, typically presented by dendritic cells, and undergo activation, clonal expansion, and differentiation into effector and memory cells.

**Lymph Nodes**

Bean-shaped, encapsulated structures distributed along the lymphatic vasculature, filtering **lymph** drained from peripheral tissues. Key architectural features:

- **Cortex**: Contains B cell follicles, including **germinal centers** that form during active humoral immune responses, where B cells undergo somatic hypermutation and affinity maturation with help from follicular dendritic cells and follicular helper T cells.
- **Paracortex**: T cell-rich zone, where dendritic cells that have migrated from peripheral tissues present antigen to naive T cells.
- **Medulla**: Contains medullary cords (plasma cells, macrophages) and sinuses through which lymph, now filtered, exits via efferent lymphatic vessels.
- Afferent lymphatics deliver antigen and antigen-presenting cells from peripheral tissue; a single efferent lymphatic vessel drains each node toward downstream nodes and eventually the thoracic duct or right lymphatic duct.

**Spleen**

The largest secondary lymphoid organ, specialized for filtering **blood** rather than lymph (lacking afferent lymphatics), and for mounting immune responses against blood-borne antigens.

- **Red pulp**: Filters aged/damaged erythrocytes and blood-borne pathogens; site of splenic macrophage-mediated clearance.
- **White pulp**: Lymphoid tissue organized around central arterioles, containing the **periarteriolar lymphoid sheath (PALS)** (T cell zone) and adjacent B cell follicles, structurally analogous to lymph node T and B cell zones.
- The spleen is particularly important for defense against **encapsulated bacteria** (e.g., *Streptococcus pneumoniae*, *Haemophilus influenzae*, *Neisseria meningitidis*), since it is a major site of antibody production against polysaccharide antigens and of macrophage-mediated opsonophagocytic clearance; splenectomized patients face significantly increased risk of severe infection with these organisms.

**Mucosa-Associated Lymphoid Tissue (MALT)**

Lymphoid tissue distributed along mucosal surfaces, the primary portals of pathogen entry, including:

- **Gut-associated lymphoid tissue (GALT)**: Peyer's patches (in the small intestine, particularly the ileum), the appendix, and isolated lymphoid follicles. Antigen sampling from the gut lumen is performed by specialized **M cells** overlying Peyer's patches, which transcytose luminal antigens to underlying dendritic cells and lymphocytes.
- **Bronchus-associated lymphoid tissue (BALT)** and **nasopharynx-associated lymphoid tissue (NALT)**: Analogous structures along the respiratory tract, including the tonsils and adenoids (Waldeyer's ring).
- MALT is a major site of **IgA** class-switching and secretion, supporting mucosal immunity via secretory IgA transport across epithelial surfaces.

| Organ | Fluid Filtered | Primary Function |
| --- | --- | --- |
| Lymph node | Lymph | Regional antigen surveillance from tissue drainage |
| Spleen | Blood | Systemic blood-borne antigen surveillance; encapsulated bacteria defense |
| MALT | Mucosal luminal contents | Mucosal antigen sampling; IgA production |

### Lymphocyte Recirculation

Naive lymphocytes continuously recirculate between blood, secondary lymphoid organs, and lymph, maximizing the probability of encountering their cognate antigen despite the extremely low frequency of any single antigen-specific clone. Entry into lymph nodes from blood occurs primarily through specialized **high endothelial venules (HEVs)**, whose cuboidal endothelium expresses adhesion molecules (e.g., peripheral node addressin) that support the rolling, adhesion, and transmigration of circulating naive lymphocytes bearing the homing receptor **L-selectin (CD62L)**.

### Cells of the Adaptive Immune System

**B Lymphocytes**

Originate and mature in bone marrow; recognize antigen via the **B cell receptor (BCR)**, a membrane-bound immunoglobulin. Upon activation (typically requiring both BCR engagement and T cell help), B cells differentiate into:

- **Plasma cells**: Terminally differentiated, antibody-secreting effector cells.
- **Memory B cells**: Long-lived cells enabling accelerated, higher-affinity antibody responses upon antigen re-exposure.

**T Lymphocytes**

Mature in the thymus; recognize antigen via the **T cell receptor (TCR)**, which binds short peptide fragments presented on **MHC molecules** rather than free antigen. Major subsets:

- **CD4+ T helper cells**: Recognize peptide-MHC class II (presented by professional antigen-presenting cells); differentiate into functional subsets (Th1, Th2, Th17, Tfh, Treg) that orchestrate and regulate immune responses through cytokine secretion and direct cell contact.
- **CD8+ cytotoxic T lymphocytes**: Recognize peptide-MHC class I (presented by virtually all nucleated cells); kill infected or aberrant cells via perforin/granzyme-mediated cytotoxicity and Fas-FasL-induced apoptosis.
- **Regulatory T cells (Tregs)**: A CD4+ subset (typically FOXP3+) that suppresses immune responses, maintaining peripheral tolerance and preventing autoimmunity.

**Antigen-Presenting Cells (APCs)**

- **Dendritic cells**: The most potent professional APCs, uniquely capable of activating naive T cells; capture antigen in peripheral tissue and migrate to secondary lymphoid organs to present it.
- **Macrophages**: Phagocytic cells performing pathogen clearance and antigen presentation, particularly to previously activated/memory T cells.
- **B cells**: Can present antigen to CD4+ T cells via MHC class II, particularly relevant for receiving T cell help during antibody responses.

**Natural Killer (NK) Cells**

Innate lymphoid cells (not adaptive, though possessing some memory-like features in certain contexts) that kill virally infected or transformed cells lacking normal MHC class I expression ("missing self" recognition), and mediate antibody-dependent cellular cytotoxicity (ADCC) via Fc receptor engagement.

### Immune Cell Origins: Simplified Hematopoietic Lineage

```mermaid
flowchart TD
    A[Hematopoietic Stem Cell] --> B[Common Myeloid Progenitor]
    A --> C[Common Lymphoid Progenitor]
    B --> D[Granulocytes: Neutrophils, Eosinophils, Basophils]
    B --> E[Monocytes to Macrophages]
    B --> F[Megakaryocytes to Platelets]
    B --> G[Erythrocytes]
    C --> H[B Lymphocytes]
    C --> I[T Lymphocytes]
    C --> J[NK Cells]
    C --> K[Some Dendritic Cell Subsets]
    H --> L[Plasma Cells and Memory B Cells]
    I --> M[CD4+ Helper Subsets]
    I --> N[CD8+ Cytotoxic T Cells]
    I --> O[Regulatory T Cells]
```

### Central vs. Peripheral Tolerance

| Feature | Central Tolerance | Peripheral Tolerance |
| --- | --- | --- |
| Location | Bone marrow (B cells), thymus (T cells) | Secondary lymphoid organs, peripheral tissues |
| Key mechanism | Negative selection / clonal deletion; receptor editing (B cells) | Regulatory T cell suppression, anergy, clonal deletion, immune privilege |
| Key molecule | AIRE (thymic medulla) | FOXP3 (Tregs), CTLA-4, PD-1 |
| Limitation addressed | Cannot cover every possible peripheral tissue antigen perfectly | Provides a safeguard for self-reactive lymphocytes that escape central selection |

### Worked Example: Tracing a Lymphocyte's Anatomical Journey

**Scenario**: A naive CD8+ T cell is activated in a lymph node draining a viral skin infection and must reach the site of infection to exert effector function.

**Key Points**

- The T cell precursor originated in bone marrow and completed positive and negative selection in the thymus before entering circulation as a naive T cell.
- It entered the draining lymph node from blood via a high endothelial venule, guided by L-selectin-mediated adhesion.
- Within the paracortex, it encountered viral peptide-MHC class I complexes displayed by a dendritic cell that had migrated from the infected skin via afferent lymphatics.
- Following activation and clonal expansion, effector CD8+ T cells downregulate lymph-node-homing receptors and upregulate tissue-homing molecules (e.g., specific integrins and chemokine receptors matched to inflamed peripheral tissue), exit via efferent lymphatics into the bloodstream, and extravasate at the site of infection to eliminate virally infected cells.

This trajectory illustrates how the primary lymphoid organs (bone marrow, thymus) generate a diverse, tolerant naive repertoire, while secondary lymphoid organs (lymph nodes) serve as the anatomical hubs where antigen encounter, activation, and the generation of tissue-directed effector responses actually occur.

**Related Topics**

- T Cell Receptor Gene Rearrangement and Selection
- B Cell Development and Immunoglobulin Class Switching
- Antigen Presentation: MHC Class I and Class II Pathways
- Germinal Center Reactions and Affinity Maturation
- Immune Cell Trafficking and Chemokine Signaling
- Central and Peripheral Immune Tolerance
- Humoral vs. Cell-Mediated Immune Responses
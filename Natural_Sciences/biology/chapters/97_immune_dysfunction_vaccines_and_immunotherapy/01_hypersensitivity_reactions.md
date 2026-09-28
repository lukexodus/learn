## Hypersensitivity Reactions


### Overview

Hypersensitivity reactions are pathological, excessive, or misdirected immune responses that produce tissue damage and clinical disease, rather than protective immunity. First systematically classified by Gell and Coombs, hypersensitivity reactions are divided into four principal types (I-IV) based on the underlying immunological mechanism involved, distinguishing antibody-mediated reactions (Types I-III) from cell-mediated reactions (Type IV). This classification remains the standard conceptual framework for understanding immunopathology across a wide range of allergic, autoimmune, and other immune-mediated diseases.

### Overview of the Four Types

| Type | Mechanism | Timing | Key Mediators | Representative Conditions |
| --- | --- | --- | --- | --- |
| Type I | IgE-mediated mast cell/basophil degranulation | Immediate (minutes) | IgE, histamine, mast cells | Allergic rhinitis, asthma, anaphylaxis |
| Type II | Antibody directed against cell-surface/tissue antigen | Hours | IgG/IgM, complement, ADCC | Autoimmune hemolytic anemia, Goodpasture syndrome |
| Type III | Immune complex deposition | Hours to days | IgG immune complexes, complement | Serum sickness, lupus nephritis |
| Type IV | T cell-mediated (delayed-type) | Delayed (24-72 hours) | Th1 cells, CTLs, macrophages | Contact dermatitis, tuberculin reaction, transplant rejection |

```mermaid
flowchart TD
    A[Hypersensitivity Reactions] --> B["Type I: IgE-mediated"]
    A --> C["Type II: Antibody vs. Cell/Tissue Antigen"]
    A --> D["Type III: Immune Complex"]
    A --> E["Type IV: T Cell-mediated Delayed"]
    B --> F[Mast Cell Degranulation]
    C --> G[Complement Activation, ADCC, Opsonization]
    D --> H[Complement Activation, Neutrophil Recruitment]
    E --> I[Th1/CTL-mediated Tissue Damage]
```

### Type I Hypersensitivity: Immediate (IgE-Mediated)

**Sensitization Phase**

Initial allergen exposure drives a Th2-skewed response, with IL-4-dependent class switching to allergen-specific **IgE**. This IgE binds with high affinity to **FcεRI** receptors on the surface of tissue mast cells and circulating basophils, effectively "arming" these cells for future allergen encounter without itself producing symptoms.

**Effector Phase**

Upon re-exposure, allergen cross-links adjacent IgE molecules bound to FcεRI on sensitized mast cells, triggering rapid (within minutes) degranulation:

- **Preformed mediators** (released immediately): Histamine (vasodilation, increased vascular permeability, smooth muscle contraction), tryptase, and other granule contents.
- **Newly synthesized mediators** (over minutes to hours): Leukotrienes and prostaglandins (derived from arachidonic acid metabolism), contributing to more sustained bronchoconstriction and inflammation.
- **Cytokines** (IL-4, IL-5, IL-13): Recruit and activate eosinophils and further amplify the Th2/IgE response, contributing to the **late-phase reaction** occurring several hours after initial exposure.

$$\text{Allergen} \rightarrow \text{IgE Cross-linking on FcεRI} \rightarrow \text{Mast Cell Degranulation} \rightarrow \text{Histamine, Leukotrienes, Cytokines}$$

**Clinical Spectrum**: Ranges from localized reactions (allergic rhinitis, urticaria) to systemic, life-threatening **anaphylaxis**, characterized by widespread mast cell/basophil activation causing severe hypotension, bronchoconstriction, and airway edema.

```mermaid
flowchart TD
    A[First Allergen Exposure] --> B[Th2 Response - IL-4]
    B --> C["B Cell Class Switching to IgE"]
    C --> D["IgE Binds FceRI on Mast Cells/Basophils"]
    D --> E["Sensitized State (Asymptomatic)"]
    E --> F[Repeat Allergen Exposure]
    F --> G[Allergen Cross-links IgE-FceRI]
    G --> H[Mast Cell Degranulation]
    H --> I["Histamine (Immediate)"]
    H --> J["Leukotrienes, Prostaglandins"]
    H --> K["Cytokines: Eosinophil Recruitment (Late Phase)"]
```

### Type II Hypersensitivity: Antibody-Mediated Cytotoxicity

Antibody (IgG or IgM) binds directly to antigens present on the surface of cells or within fixed tissue structures, triggering tissue damage through several converging mechanisms:

- **Complement-mediated lysis**: Classical pathway activation leading to membrane attack complex formation and direct cell lysis.
- **Opsonization and phagocytosis**: Antibody- and complement-coated cells are cleared by phagocytic cells expressing Fc and complement receptors.
- **Antibody-dependent cellular cytotoxicity (ADCC)**: NK cells engage antibody-coated target cells via Fc receptors, triggering cytotoxic killing.
- **Functional receptor modulation**: In some Type II reactions, antibody binding to a cell-surface receptor alters its function (activating or blocking) without necessarily causing direct cell destruction — a variant sometimes discussed separately but sharing the same fundamental antibody-against-fixed-antigen mechanism.

**Representative Conditions**: Autoimmune hemolytic anemia (antibody against red blood cell surface antigens), Goodpasture syndrome (antibody against basement membrane collagen), hemolytic disease of the newborn (maternal anti-Rh antibody against fetal red blood cells), and myasthenia gravis (antibody against the acetylcholine receptor, illustrating the receptor-modulation variant).

### Type III Hypersensitivity: Immune Complex-Mediated

Rather than antibody binding directly to a fixed tissue antigen (as in Type II), Type III reactions involve antibody binding **soluble antigen** in circulation, forming **immune complexes** that subsequently deposit within tissues, particularly at sites of high blood flow and filtration pressure (renal glomeruli, joint synovium, small blood vessels). Deposited immune complexes activate the classical complement pathway, generating anaphylatoxins (C3a, C5a) that recruit neutrophils, whose subsequent attempt at phagocytosis of the complex (frustrated by its fixed, tissue-bound nature) results in local release of proteolytic enzymes and reactive oxygen species, causing tissue damage.

**Determinants of Pathogenicity**: The size and clearance efficiency of immune complexes substantially influence disease outcome; complexes formed under conditions of antigen excess tend to be smaller and less efficiently cleared by the reticuloendothelial system, favoring tissue deposition, compared to larger complexes formed at antibody excess or equivalence, which are typically cleared more effectively.

**Representative Conditions**: Serum sickness (classically following administration of foreign protein, e.g., certain antitoxins), systemic lupus erythematosus (immune complexes involving anti-nuclear antibodies, particularly affecting renal glomeruli), and post-streptococcal glomerulonephritis.

```mermaid
flowchart TD
    A[Soluble Antigen] --> B[Antibody Binding in Circulation]
    B --> C[Immune Complex Formation]
    C --> D[Deposition in Tissue - Vessel Walls, Glomeruli, Joints]
    D --> E[Classical Complement Activation]
    E --> F["Anaphylatoxin Generation (C3a, C5a)"]
    F --> G[Neutrophil Recruitment]
    G --> H["Frustrated Phagocytosis"]
    H --> I[Enzyme and ROS Release]
    I --> J[Local Tissue Damage]
```

### Type IV Hypersensitivity: Delayed-Type (T Cell-Mediated)

Unlike Types I-III, Type IV hypersensitivity is mediated by **T lymphocytes rather than antibody**, and consequently develops over a substantially longer timeframe (typically 24-72 hours) following re-exposure to the inciting antigen, reflecting the time required for antigen-specific effector T cell recruitment and activation, rather than the rapid, pre-formed antibody-mediated mechanisms of the other three types.

**Subtypes**:

- **Th1-mediated (classic delayed-type hypersensitivity)**: Previously sensitized Th1 memory cells recognize antigen presented locally, releasing IFN-γ and other cytokines that recruit and activate macrophages, producing a firm, indurated local inflammatory response. The classic example is the **tuberculin skin test (PPD test)**, in which intradermal injection of mycobacterial antigen in a previously sensitized individual produces a characteristic delayed, indurated reaction peaking around 48-72 hours.
- **CTL-mediated**: Direct cytotoxic T lymphocyte killing of target cells displaying the relevant antigen on MHC class I, relevant to certain forms of contact hypersensitivity and viral exanthems.
- **Contact hypersensitivity**: A specific and common clinical manifestation, in which small reactive chemicals (haptens, e.g., poison ivy urushiol, nickel, certain cosmetic ingredients) penetrate the skin, covalently modify self-proteins, and are processed and presented by skin-resident dendritic cells (Langerhans cells) to previously sensitized T cells, producing localized eczematous dermatitis at the site of contact.

**Transplant Rejection**: Acute cellular graft rejection is substantially mediated by Type IV mechanisms, with recipient T cells recognizing donor MHC/minor histocompatibility antigens (either directly, on donor antigen-presenting cells within the graft, or indirectly, via recipient antigen-presenting cell processing of donor antigen) and mounting a delayed, T cell-driven inflammatory and cytotoxic attack on graft tissue.

```mermaid
flowchart TD
    A["Previously Sensitized Memory T Cell"] --> B[Re-exposure to Antigen]
    B --> C["Th1 Cells: IFN-gamma Release"]
    B --> D["CTLs: Direct Cytotoxic Killing"]
    C --> E[Macrophage Recruitment and Activation]
    E --> F["Indurated Local Inflammation (24-72 hrs)"]
    D --> G[Direct Target Cell Killing]
```

### Comparative Summary: Antibody-Mediated vs. Cell-Mediated Hypersensitivity

| Feature | Types I-III (Antibody-Mediated) | Type IV (Cell-Mediated) |
| --- | --- | --- |
| Primary effector | Antibody (IgE, IgG, IgM) | T lymphocytes |
| Onset timing | Minutes (Type I) to hours (Types II-III) | 24-72 hours |
| Passive transfer capability | Transferable via serum (antibody) | Transferable via sensitized T cells, not serum |
| Complement involvement | Central (Types II-III) or absent (Type I) | Generally not central |

### Worked Example: Differentiating Hypersensitivity Types in a Clinical Vignette

**Scenario**: Three patients present with distinct reactions: (1) a patient develops facial swelling and wheezing within minutes of eating shellfish; (2) a patient develops joint pain and low-grade fever roughly 10 days after receiving an antitoxin injection; (3) a patient develops an itchy, blistering rash on the wrist 2 days after wearing a new metal watch.

**Key Points**

- The shellfish reaction, with onset within minutes, is characteristic of Type I hypersensitivity: pre-existing allergen-specific IgE bound to mast cell/basophil FcεRI is rapidly cross-linked upon re-exposure, triggering immediate histamine-mediated symptoms.
- The delayed joint pain and fever following antitoxin administration, occurring after a roughly week-long delay, is characteristic of Type III hypersensitivity (serum sickness): antibody generated against the foreign antitoxin protein forms circulating immune complexes that deposit in tissues (including joints), triggering complement-mediated inflammation once sufficient antibody has been generated to form complexes with the still-circulating foreign protein.
- The delayed, localized dermatitis following metal contact, developing over roughly 48 hours and localized specifically to the contact site, is characteristic of Type IV contact hypersensitivity: the metal (acting as a hapten) modifies local skin proteins, which are processed and presented to previously sensitized T cells, producing the characteristic delayed, T cell-driven inflammatory response.
- This differential timing and mechanism illustrates why the Gell and Coombs classification remains clinically useful: onset kinetics alone often provide a strong initial clue toward the underlying hypersensitivity mechanism, informing both diagnostic reasoning and subsequent management approach.

**Related Topics**

- Antibody Structure and Classes
- Cytokine Networks
- Helper and Cytotoxic T Cells
- Autoimmune Disease Mechanisms
- Transplant Immunology and HLA Matching
- Complement System Activation Pathways
- Anaphylaxis Recognition and Emergency Management
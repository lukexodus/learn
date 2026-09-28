## Antibody Structure and Classes

### Overview

Antibodies (immunoglobulins, Ig) are glycoprotein molecules produced by B lymphocytes and plasma cells that function as the principal effector molecules of humoral immunity. They exist in two forms: as a membrane-bound **B cell receptor** on the B cell surface, and as a **secreted antibody** released by plasma cells into blood and mucosal secretions. All immunoglobulins share a common core structural architecture while differing in constant region sequence, which determines the distinct effector functions of the five antibody classes.

### Basic Structural Architecture

Every immunoglobulin monomer is built from four polypeptide chains: two identical **heavy chains** and two identical **light chains**, linked together by disulfide bonds into a characteristic Y-shaped (or T-shaped) structure.

**Heavy and Light Chains**

- **Heavy chains**: Determine the antibody **class (isotype)** — μ (IgM), δ (IgD), γ (IgG), α (IgA), or ε (IgE) — and consist of one variable domain ($V_H$) and either three or four constant domains ($C_H1$–$C_H4$, depending on isotype).
- **Light chains**: Occur in two types, **kappa (κ)** or **lambda (λ)**, with any given antibody molecule containing only one type (not a mixture). Each light chain has one variable domain ($V_L$) and one constant domain ($C_L$).

**Functional Regions**

- **Fab region (Fragment antigen-binding)**: Comprises the variable domains of one heavy and one light chain plus their first constant domains; contains the antigen-binding site. Each antibody monomer has two identical Fab arms, conferring **bivalent** antigen binding.
- **Fc region (Fragment crystallizable)**: Formed by the paired constant domains of the two heavy chains (excluding $C_H1$); mediates effector functions by engaging Fc receptors on immune cells and complement components. The Fc region determines which effector cells and molecules the antibody can recruit.
- **Hinge region**: A flexible segment (present in IgG, IgA, and IgD, but structurally distinct/absent in IgM and IgE, which instead have an extra constant domain, $C_H2$, providing analogous flexibility) connecting the Fab arms to the Fc region, allowing the two antigen-binding sites to move independently and accommodate binding to epitopes at variable spacing.

```mermaid
flowchart TD
    A["Antibody Monomer (Y-shape)"] --> B[2 Identical Heavy Chains]
    A --> C[2 Identical Light Chains]
    B --> D["Variable Domain (VH)"]
    B --> E["Constant Domains (CH1-CH3/4)"]
    C --> F["Variable Domain (VL)"]
    C --> G["Constant Domain (CL)"]
    D --> H[Fab Region - Antigen Binding]
    F --> H
    E --> I[Fc Region - Effector Function]
    H --> J[Hinge Region]
    J --> I
```

### Variable Regions and Antigen Specificity

Antigen-binding specificity resides in the variable domains ($V_H$ and $V_L$), each containing three hypervariable loops called **complementarity-determining regions (CDR1, CDR2, CDR3)**, interspersed among more conserved framework regions. The CDRs, particularly the especially diverse CDR3 (formed at the V(D)J junction), form the actual contact surface with the epitope and are the principal determinant of binding specificity and affinity. This structural organization directly reflects the combinatorial and junctional diversity generated during immunoglobulin gene rearrangement.

### The Five Immunoglobulin Classes (Isotypes)

Antibody class is determined entirely by the heavy chain constant region. Human antibodies are classified into five major isotypes:

| Isotype | Heavy Chain | Structure | Serum Half-life | Key Distinguishing Feature |
| --- | --- | --- | --- | --- |
| IgM | μ | Pentamer (secreted); monomer (membrane) | ~5-10 days (as effective functional half-life in circulation) | First antibody produced in primary response; highest valency |
| IgG | γ | Monomer | ~21-23 days (longest of all isotypes) | Most abundant serum antibody; only isotype crossing placenta |
| IgA | α | Monomer (serum); dimer (secretory) | ~5-6 days | Principal mucosal antibody |
| IgD | δ | Monomer | Very short (~2-3 days) | Predominantly a naive B cell surface receptor; minimal secreted function |
| IgE | ε | Monomer | Very short (~1-5 days, though tissue-bound on mast cells persists longer) | Mediates immediate hypersensitivity and anti-parasite defense |

### IgM: The Primary Response Antibody

IgM is the first antibody class expressed by developing B cells (as membrane-bound BCR) and the first class secreted during a primary immune response, prior to class switching. Secreted IgM typically assembles as a **pentamer** (five monomeric units joined by a **J chain** and disulfide bonds), giving it a theoretical valency of up to 10 antigen-binding sites, though steric constraints typically limit simultaneous engagement to fewer sites in practice. This high valency compensates for the comparatively lower individual binding affinity typical of early, non-affinity-matured IgM, since **avidity** (overall binding strength considering all binding sites) is enhanced by multivalent engagement even when per-site affinity is modest. IgM is also a highly effective activator of the **classical complement pathway**, since complement component C1q preferentially engages the clustered Fc regions of pentameric IgM once bound to a multivalent antigen surface.

### IgG: The Principal Serum Antibody

IgG is the most abundant serum immunoglobulin (accounting for the majority of total serum antibody) and the dominant isotype of secondary immune responses following class switching and affinity maturation. Humans express four IgG subclasses (**IgG1, IgG2, IgG3, IgG4**), which differ in hinge region structure, complement activation capacity, and Fc receptor binding affinity, producing meaningfully different functional profiles despite sharing the same basic IgG structure. [Inference: exact subclass functional hierarchies can vary somewhat depending on the specific effector assay and antigen context studied.]

Key IgG functions:

- **Placental transfer**: IgG is the only immunoglobulin class actively transported across the placenta (via the **neonatal Fc receptor, FcRn**), providing passive humoral immunity to the fetus/newborn during late gestation and early infancy.
- **Opsonization**: IgG-coated pathogens are recognized by Fcγ receptors on phagocytes, enhancing phagocytic uptake.
- **Complement activation**: Certain IgG subclasses (notably IgG1 and IgG3 in humans) efficiently activate the classical complement pathway.
- **Antibody-dependent cellular cytotoxicity (ADCC)**: IgG bound to target cell surface antigens engages Fcγ receptors on NK cells, triggering cytotoxic killing of the antibody-coated target.
- **FcRn-mediated recycling**: Beyond placental transfer, FcRn also protects circulating IgG from lysosomal degradation within endothelial and other cells, substantially explaining IgG's comparatively long serum half-life relative to other isotypes.

### IgA: The Mucosal Antibody

IgA is the predominant antibody class at mucosal surfaces and in secretions (saliva, tears, breast milk, gastrointestinal and respiratory mucus), reflecting its central role in mucosal immune defense. It exists in two forms:

- **Serum IgA**: Predominantly monomeric, circulating in blood.
- **Secretory IgA (sIgA)**: A **dimer** (two monomers joined by a J chain, analogous to but distinct from the pentameric IgM assembly), further associated with an additional **secretory component** derived from the **polymeric immunoglobulin receptor (pIgR)** during transcytosis across mucosal epithelial cells. The secretory component confers resistance to proteolytic degradation within the harsh mucosal/luminal environment, allowing sIgA to function effectively in secretions.

IgA functions predominantly through **immune exclusion**, binding and neutralizing pathogens/toxins at mucosal surfaces to prevent epithelial attachment and invasion, generally without strongly activating complement or triggering intense local inflammation — an appropriate strategy for a heavily colonized mucosal environment where excessive inflammatory responses would be counterproductive. Breast milk-derived secretory IgA additionally provides passive mucosal immunity to breastfeeding infants.

### IgD: Predominantly a Membrane Receptor

IgD is co-expressed with IgM on the surface of mature naive B cells (generated via alternative mRNA splicing of a single primary transcript, rather than class switch recombination), and serves primarily as a component of the BCR complex on naive B cells prior to antigen encounter. Secreted IgD circulates at very low concentrations, and its independent physiological function beyond its role as a naive B cell surface receptor remains comparatively less well defined relative to the other isotypes. [Inference: proposed additional roles for secreted IgD, such as involvement in mucosal immune regulation via binding to basophils, are supported by some experimental evidence but represent a less thoroughly established area of the literature compared to the other isotypes' functions.]

### IgE: Mediator of Immediate Hypersensitivity and Anti-Parasitic Defense

IgE circulates at extremely low serum concentrations relative to other isotypes, since the majority of IgE in the body is found bound to **high-affinity Fcε receptors (FcεRI)** on the surface of **mast cells** and **basophils**, rather than free in circulation. Key functions:

- **Immediate hypersensitivity (Type I)**: Allergen cross-linking of IgE bound to FcεRI on sensitized mast cells triggers rapid degranulation, releasing histamine and other mediators responsible for allergic symptoms (and, in severe cases, anaphylaxis).
- **Anti-parasitic defense**: IgE-mediated activation of eosinophils (via FcεRI/FcεRII engagement) contributes to defense against multicellular parasites (notably helminths), which are generally too large for conventional phagocytosis.

```mermaid
flowchart LR
    A[Naive B Cell] -->|Surface Expression| B["IgM and IgD (co-expressed via alternative splicing)"]
    B -->|Antigen Encounter and T Cell Help| C[Class Switch Recombination]
    C --> D["IgG (opsonization, complement, ADCC, placental transfer)"]
    C --> E["IgA (mucosal immune exclusion)"]
    C --> F["IgE (mast cell/basophil sensitization, anti-parasitic)"]
```

### Antibody Effector Mechanisms Summary

| Mechanism | Description | Principal Isotypes Involved |
| --- | --- | --- |
| Neutralization | Direct blocking of pathogen/toxin binding sites, preventing host cell attachment or receptor engagement | All isotypes, especially IgG and IgA |
| Opsonization | Fc-mediated enhancement of phagocytic uptake | IgG |
| Complement activation (classical pathway) | Fc-mediated recruitment of C1q, triggering the complement cascade | IgM (highly efficient), IgG1/IgG3 |
| Antibody-dependent cellular cytotoxicity (ADCC) | Fc engagement of NK cell Fcγ receptors, triggering cytotoxic killing | IgG |
| Mast cell/basophil sensitization | FcεRI engagement triggering degranulation upon antigen cross-linking | IgE |
| Mucosal immune exclusion | Prevention of pathogen adherence/invasion at mucosal surfaces | Secretory IgA |

### Worked Example: Distinguishing Isotypes by Clinical Context

**Scenario**: Serologic testing during an acute infection shows elevated pathogen-specific IgM with low pathogen-specific IgG, while a sample from the same patient six weeks later shows the reverse pattern.

**Key Points**

- Elevated IgM with low IgG in the acute sample is consistent with a **primary immune response** in progress, since IgM is characteristically the first antibody class secreted before class switch recombination has substantially progressed.
- The shift toward dominant IgG by six weeks reflects completed class switch recombination and affinity maturation within germinal centers, generating the class-switched, higher-affinity antibody response typical of a maturing or resolving primary response.
- This IgM-to-IgG kinetic pattern is a standard basis for distinguishing recent/acute infection (IgM-dominant) from past infection or immune memory (IgG-dominant) in clinical serological testing, though the precise time course varies depending on the specific pathogen and individual immune response. [Note: interpretation in an actual clinical setting should account for assay-specific and pathogen-specific reference patterns rather than this generalized timeline alone.]

**Related Topics**

- B Cell Development and Activation
- Antigens and Epitopes
- Complement System Activation Pathways
- Type I Hypersensitivity and Allergic Disease
- Fc Receptor Biology and Effector Cell Function
- Monoclonal Antibody Technology and Therapeutics
- Neonatal and Passive Immunity
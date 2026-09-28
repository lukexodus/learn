## Complement System


### Overview

The complement system is a set of more than 30 plasma and cell-surface proteins that operate as a proteolytic cascade, providing rapid innate immune defense through direct pathogen destruction, opsonization for enhanced phagocytosis, and recruitment/amplification of the broader inflammatory response. Complement proteins circulate predominantly in an inactive zymogen form, becoming sequentially activated through limited proteolytic cleavage in a cascading, amplifying manner analogous to the blood clotting cascade.

### Three Activation Pathways

**Key Points**

Complement activation can be initiated through three distinct pathways, each triggered by different recognition events, but all converging on a common downstream sequence:

1. **Classical pathway**: Initiated when the **C1 complex** (C1q bound to C1r and C1s) binds to antibody (IgM or clustered IgG) that has already bound its target antigen, linking complement activation to the adaptive humoral immune response. C1q can also directly bind certain pathogen surfaces or apoptotic cell debris independent of antibody in some contexts.
2. **Lectin pathway**: Initiated when **mannose-binding lectin (MBL)** or **ficolins** bind specific carbohydrate patterns (such as mannose residues arranged in patterns characteristic of many microbial surfaces but not typical of host cell surfaces) on a pathogen, activating associated MBL-associated serine proteases (MASPs).
3. **Alternative pathway**: Initiated through spontaneous, low-level hydrolysis of complement component C3 in plasma (a process termed "tick-over"), generating a small but continuous baseline of active C3b that can bind to any nearby surface; on host cells, regulatory proteins rapidly inactivate this bound C3b, while many pathogen surfaces lack these regulatory proteins, allowing amplified activation to proceed selectively on foreign surfaces.

### Diagram: Three Complement Activation Pathways

```mermaid
flowchart TD
    A[Classical Pathway] --> D[C1 complex binds antibody-antigen complex]
    B[Lectin Pathway] --> E[MBL or ficolins bind microbial carbohydrate patterns]
    C[Alternative Pathway] --> F[Spontaneous C3 tick-over hydrolysis]
    D --> G[Convergence: C3 convertase formation]
    E --> G
    F --> G
    G --> H[Common Terminal Pathway]
```

### The Central Convergence Point: C3 Convertase

**Key Points**

- All three activation pathways converge on the formation of a **C3 convertase** enzyme complex (though the specific protein components differ between the classical/lectin pathways versus the alternative pathway), which cleaves the abundant plasma protein **C3** into two fragments: **C3a** (a small soluble fragment) and **C3b** (a larger fragment that covalently attaches to nearby surfaces).
- Surface-bound C3b can itself participate in forming additional C3 convertase complexes, creating a powerful **amplification loop** that generates a rapidly escalating quantity of C3b deposited on the target surface from a comparatively small initial activation signal.
- C3b deposition on the alternative pathway additionally combines with C3 convertase to form a **C5 convertase**, which cleaves **C5** into **C5a** (a potent soluble inflammatory mediator) and **C5b** (which initiates the terminal pathway).

$$\text{C3 Convertase} \xrightarrow{} \text{C3a} + \text{C3b (surface-bound)}$$



$$\text{C5 Convertase} \xrightarrow{} \text{C5a} + \text{C5b}$$

### Diagram: C3/C5 Convertase Amplification Loop

```mermaid
flowchart TD
    A[Initial C3 convertase formation] --> B[C3 cleaved into C3a and C3b]
    B --> C[C3b deposits on target surface]
    C --> D[Additional C3 convertase complexes form]
    D --> B
    C --> E[C5 convertase formed]
    E --> F[C5 cleaved into C5a and C5b]
    F --> G[C5b initiates Terminal Pathway]
```

### The Terminal Pathway and Membrane Attack Complex

**Key Points**

- **C5b** sequentially recruits complement components **C6, C7, C8**, and multiple copies of **C9**, which polymerize to form the **membrane attack complex (MAC)**.
- The MAC inserts into the target cell membrane, forming a stable transmembrane pore that disrupts membrane integrity, causing osmotic influx of water and ions, ultimately leading to cell lysis.
- The MAC is particularly effective against gram-negative bacteria (whose outer membrane is directly accessible to complement components) but less effective against gram-positive bacteria (whose thick peptidoglycan layer impedes MAC insertion) and is generally ineffective against host cells under normal conditions due to regulatory protein protection (detailed below).

### Diagram: Terminal Pathway and MAC Formation

```mermaid
flowchart LR
    A[C5b generated] --> B[Sequential recruitment of C6, C7, C8]
    B --> C[C9 molecules recruited and polymerize]
    C --> D[Membrane Attack Complex forms transmembrane pore]
    D --> E[Osmotic influx of water and ions]
    E --> F[Cell lysis]
```

### Key Functional Outcomes of Complement Activation

**Key Points**

Complement activation produces three principal categories of downstream effector function, often summarized as opsonization, inflammation, and lysis:

1. **Opsonization**: C3b (and its degradation fragment iC3b) deposited on a pathogen surface serves as an opsonin, a molecular "tag" recognized by complement receptors on phagocytes (macrophages, neutrophils), substantially enhancing phagocytic uptake and destruction of the tagged pathogen.
2. **Inflammation (anaphylatoxins)**: The small soluble fragments **C3a** and **C5a**, termed anaphylatoxins, bind receptors on mast cells (triggering degranulation and histamine release) and act as potent chemoattractants recruiting neutrophils and other leukocytes to the site of complement activation.
3. **Direct lysis**: The membrane attack complex directly destroys susceptible target cells, particularly certain gram-negative bacteria, through membrane pore formation.

### Diagram: Three Functional Outcomes of Complement Activation

```mermaid
flowchart TD
    A[Complement Activation] --> B[Opsonization]
    A --> C[Inflammation]
    A --> D[Direct Lysis]
    B --> E[C3b/iC3b tags pathogen for phagocytosis]
    C --> F[C3a/C5a anaphylatoxins: mast cell degranulation, chemotaxis]
    D --> G[Membrane attack complex forms pores]
```

### Regulation of Complement Activity

**Key Points**

Given the complement system's powerful amplification capacity and potential for host tissue damage, multiple regulatory mechanisms protect host cells from inappropriate complement-mediated injury:

- **Decay-accelerating factor (DAF/CD55)**: A host cell surface protein that accelerates the breakdown of C3/C5 convertase complexes, limiting amplification on host surfaces.
- **CD59 (protectin)**: A host cell surface protein that specifically inhibits MAC assembly by blocking C9 polymerization, protecting host cells from complement-mediated lysis.
- **Factor H and Factor I**: Plasma regulatory proteins that promote inactivation of C3b on host surfaces (Factor H accelerates convertase decay and serves as a cofactor for Factor I-mediated proteolytic inactivation of C3b) while being comparatively less effective at protecting many pathogen surfaces, contributing to the alternative pathway's inherent self/non-self discrimination.
- **C1 inhibitor (C1-INH)**: Regulates the classical (and lectin) pathway by inactivating C1r/C1s (and MASP proteases), preventing excessive early-pathway activation; deficiency in C1-INH is the underlying cause of hereditary angioedema. [Inference: while C1-INH deficiency is the well-established primary cause of hereditary angioedema, the precise downstream mechanistic details connecting this deficiency to the specific clinical presentation of episodic tissue swelling involve additional interacting pathways beyond complement regulation alone.]

### Diagram: Complement Regulatory Mechanisms

```mermaid
flowchart TD
    A[Complement Regulatory Proteins] --> B[DAF/CD55]
    A --> C[CD59/Protectin]
    A --> D[Factor H and Factor I]
    A --> E[C1 Inhibitor]
    B --> F[Accelerates convertase decay]
    C --> G[Blocks MAC assembly/C9 polymerization]
    D --> H[Inactivates C3b on host surfaces]
    E --> I[Inactivates C1r/C1s and MASP proteases]
```

### Comparative Summary of the Three Pathways

**Example**

| Feature | Classical Pathway | Lectin Pathway | Alternative Pathway |
| --- | --- | --- | --- |
| Initiating recognition molecule | C1q (bound to antibody) | Mannose-binding lectin, ficolins | Spontaneous C3 hydrolysis |
| Adaptive immunity dependence | Yes (requires antibody) | No | No |
| Relative activation speed | Requires prior antibody response | Immediate, antibody-independent | Immediate, continuous baseline activity |
| Key early enzyme complex | C1r/C1s | MASP1/MASP2 | Factor B/Factor D |

### Clinical Relevance of Complement Deficiencies

**Key Points**

Deficiencies in specific complement components produce characteristic clinical vulnerabilities: deficiencies in early classical pathway components are associated with increased susceptibility to certain autoimmune conditions (proposed to relate partly to impaired complement-mediated clearance of immune complexes and apoptotic debris), while deficiencies in terminal pathway components (C5-C9) are specifically associated with increased susceptibility to *Neisseria* species infections (including meningococcal disease), reflecting the particular importance of MAC-mediated lysis for controlling this specific gram-negative genus. [Inference: the precise mechanistic explanation for the particular susceptibility pattern linking terminal complement deficiency specifically to *Neisseria* infections, relative to other gram-negative bacteria, continues to be an area of immunological research interest.]

### Conclusion

The complement system provides a rapid, amplifying proteolytic cascade capable of pathogen destruction, opsonization, and inflammatory recruitment through three convergent activation pathways, tightly regulated by host-protective mechanisms to prevent self-directed damage. Its integration point with adaptive immunity via the antibody-dependent classical pathway, alongside its antibody-independent lectin and alternative pathway mechanisms, positions complement as a functional bridge linking innate and adaptive immune system components.

**Related Topics**

- Pattern Recognition Receptors
- Inflammation and Chemokines
- Innate Immune Cells and Phagocytosis
- Physical and Chemical Barriers
- Adaptive Immunity: Overview and Activation
- Autoimmune disease mechanisms involving complement dysregulation
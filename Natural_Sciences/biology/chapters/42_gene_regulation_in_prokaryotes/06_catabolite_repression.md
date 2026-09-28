## Catabolite Repression

### Overview

Catabolite repression is the regulatory phenomenon by which the presence of a preferred carbon source, typically glucose, suppresses the expression of genes and operons required for catabolizing alternative, less energetically favorable carbon sources. In *E. coli* and related bacteria, this is mediated primarily through the cAMP-CAP (catabolite activator protein, also called CRP) signaling system, which links central carbon metabolism status to transcriptional output at dozens of operons genome-wide.

**Key Points**

- Catabolite repression ensures hierarchical, sequential utilization of carbon sources, with glucose consumed preferentially before alternatives like lactose, arabinose, or maltose
- The core signal is intracellular cAMP concentration, which is inversely related to glucose availability via regulation of adenylate cyclase activity
- CAP (CRP) is the master transcriptional activator that, when bound to cAMP, enhances transcription at target promoters genome-wide, not merely at the *lac* operon
- The phosphotransferase system (PTS) links glucose transport status directly to adenylate cyclase activity, providing the direct molecular link between sugar availability and cAMP levels

---

### Molecular Basis: The PTS and Adenylate Cyclase Link

The **phosphoenolpyruvate:sugar phosphotransferase system (PTS)** is the primary sensing mechanism connecting glucose status to cAMP levels.

- Glucose is transported and phosphorylated simultaneously by the PTS, involving a phosphorelay: PEP → EI → HPr → EIIA<sup>Glc</sup> → EIIB<sup>Glc</sup>/EIIC<sup>Glc</sup> → glucose-6-phosphate
- **EIIA<sup>Glc</sup>** exists in phosphorylated and unphosphorylated forms depending on glucose flux through the system
- When glucose is abundant, EIIA<sup>Glc</sup> is predominantly **dephosphorylated** (its phosphate is rapidly transferred to incoming glucose) — dephosphorylated EIIA<sup>Glc</sup> does not stimulate adenylate cyclase, so cAMP synthesis remains low
- When glucose is scarce, EIIA<sup>Glc</sup> accumulates in its **phosphorylated** form (no glucose to receive the phosphate) — phosphorylated EIIA<sup>Glc</sup> directly stimulates adenylate cyclase, increasing cAMP synthesis
- Elevated cAMP binds CAP, forming the active CAP-cAMP complex

```mermaid
flowchart TD
    A[Glucose abundant] --> B[High PTS flux]
    B --> C[EIIA-Glc mostly dephosphorylated]
    C --> D[Adenylate cyclase not stimulated]
    D --> E[Low cAMP]
    E --> F[CAP inactive]
    F --> G[Catabolic operons weakly transcribed]

    H[Glucose scarce] --> I[Low PTS flux]
    I --> J[EIIA-Glc mostly phosphorylated]
    J --> K[Adenylate cyclase stimulated]
    K --> L[High cAMP]
    L --> M[CAP-cAMP complex forms]
    M --> N[Catabolic operons strongly activated]
```

---

### CAP-cAMP as a Global Regulator

CAP is not specific to the *lac* operon — it is a **global transcription factor** with an estimated 100+ binding sites across the *E. coli* genome, activating operons for catabolism of lactose, arabinose, maltose, galactose, and various other secondary carbon sources.

| Feature | Description |
| --- | --- |
| Protein structure | Homodimer; each monomer has a cAMP-binding domain and a helix-turn-helix DNA-binding domain |
| Activation requirement | Must bind two cAMP molecules (one per monomer) to adopt the DNA-binding-competent conformation |
| Mechanism of activation | Binds specific DNA sequences upstream of target promoters; bends DNA ~90°; facilitates RNA polymerase recruitment via direct protein-protein contact (particularly with the RNA polymerase α subunit C-terminal domain) |
| Binding site position | Varies by promoter class; Class I sites are positioned further upstream (CAP contacts RNAP alone), Class II sites overlap the -35 promoter element (CAP contacts RNAP at multiple points, generally producing stronger activation) |

[Unverified] The precise mechanistic distinction between Class I and Class II CAP-dependent promoters, while well established in the primary literature, is a level of detail beyond what most introductory treatments cover and is included here for completeness rather than as a universally tested distinction.

---

### Integration with Operon-Specific Repressors

**Example**

Catabolite repression operates as one layer among several at any given catabolic operon; it does not replace substrate-specific control, it supplements it:

| Operon | Substrate-specific control | Catabolite repression layer |
| --- | --- | --- |
| *lac* | LacI repressor (senses lactose/allolactose) | CAP-cAMP (senses glucose absence) |
| *ara* | AraC dual repressor/activator (senses arabinose) | CAP-cAMP (senses glucose absence) |
| *mal* (maltose) | MalT activator (senses maltose) | CAP-cAMP (senses glucose absence) |

In each case, maximal transcription requires both signals aligned: the specific sugar present AND glucose absent. This combinatorial logic prevents wasteful expression of a catabolic pathway for a rare/absent alternative sugar even if glucose happens to be low, and prevents wasteful use of the alternative pathway's machinery when glucose is preferentially available.

---

### Diauxic Growth: The Physiological Consequence

When *E. coli* is grown in a medium containing both glucose and a second sugar (e.g., lactose), it exhibits a characteristic **diauxic growth curve**:

1. **Phase 1:** Rapid exponential growth on glucose; catabolite repression keeps the *lac* operon (and similar operons) transcriptionally minimal despite lactose's presence
2. **Lag phase:** As glucose is depleted, PTS flux drops, EIIA<sup>Glc</sup>-P accumulates, cAMP rises, and CAP-cAMP becomes active; simultaneously, residual lactose permits derepression of *lacI*. This transition requires new protein synthesis (permease, β-galactosidase), causing a temporary growth pause
3. **Phase 2:** A second, typically slower, exponential growth phase on lactose, now that the *lac* operon is fully activated

```mermaid
flowchart LR
    A[Growth on glucose - Phase 1] --> B[Glucose depleted]
    B --> C[Lag phase: lac operon activation]
    C --> D[Growth on lactose - Phase 2]
```

---

### Diauxic Growth Curve (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="Arial, sans-serif">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold">Diauxic Growth Curve (svg_diagram)</text>

<line x1="70" y1="320" x2="650" y2="320" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="320" x2="70" y2="60" stroke="#333" stroke-width="1.5" />
<text x="360" y="355" text-anchor="middle" font-size="12">Time</text>
<text x="30" y="190" text-anchor="middle" font-size="12" transform="rotate(-90 30 190)">Cell density (log)</text>


<path d="M 90 300 Q 180 130 280 120 L 340 120 Q 380 140 400 220 Q 430 280 470 260 Q 560 160 630 90" fill="none" stroke="`#2b6ca3`" stroke-width="3" />


<rect x="110" y="70" width="140" height="24" fill="#dceefb" stroke="#2b6ca3" />
<text x="180" y="86" text-anchor="middle" font-size="10">Phase 1: Glucose</text>
<rect x="360" y="240" width="90" height="24" fill="#fdf1d8" stroke="#b5821a" />
<text x="405" y="256" text-anchor="middle" font-size="10">Lag phase</text>
<rect x="480" y="60" width="150" height="24" fill="#e3f7e3" stroke="#2f8a3e" />
<text x="555" y="76" text-anchor="middle" font-size="10">Phase 2: Lactose</text>

<text x="405" y="290" text-anchor="middle" font-size="9" fill="#555">lac operon</text>

<text x="405" y="302" text-anchor="middle" font-size="9" fill="#555">induction occurs here</text>

</svg>

---

### Historical Naming Note

The term "catabolite repression" originated from early observations that some breakdown product ("catabolite") of glucose metabolism seemed to repress alternative catabolic operons — the term predates full elucidation of the cAMP-CAP mechanism and is retained conventionally, even though the modern mechanistic understanding centers on cAMP signaling and CAP activation (an indirect, activator-based effect) rather than a repressor directly sensing a glucose breakdown product.

---

### Common Pitfalls / Clarifications

- Catabolite repression is fundamentally a **positive control deficiency**, not a classical repressor-operator mechanism — low glucose does not "repress" via a bound repressor protein; rather, high glucose fails to activate CAP, so target operons simply lack the activation boost needed for strong transcription
- Glucose does not bind CAP directly, nor does it directly inhibit adenylate cyclase in a simple sense — the connection is mediated through PTS-dependent EIIA<sup>Glc</sup> phosphorylation state, which is the direct regulator of adenylate cyclase activity
- Catabolite repression and operon-specific repression (e.g., LacI) are independent, parallel control layers acting on the same promoter region — neither can substitute for the other; both signals must be favorable for maximal expression
- Not all catabolite-repressed genes rely on cAMP-CAP exclusively — some organisms and some *E. coli* systems use additional or alternative global regulators (e.g., Crc-mediated repression in *Pseudomonas*), so the cAMP-CAP mechanism described here is specific to the well-characterized *E. coli*/enteric bacteria model rather than universal across all bacteria

**Related Topics**

- *lac* operon mechanism and combinatorial control with CAP
- *ara* operon and CAP integration with AraC dual control
- Phosphotransferase system (PTS) architecture and sugar transport
- CAP/CRP structure and Class I vs. Class II promoter activation
- Diauxic growth and bacterial carbon source hierarchies
- Global transcriptional regulators beyond CAP (e.g., Fis, H-NS)
- Comparative catabolite repression mechanisms in other bacterial species
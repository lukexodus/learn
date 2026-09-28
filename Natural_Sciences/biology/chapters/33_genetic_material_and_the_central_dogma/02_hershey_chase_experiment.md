## Hershey Chase Experiment

### Overview

The Hershey-Chase experiment (1952), conducted by Alfred Hershey and Martha Chase, provided decisive experimental confirmation that **DNA**, rather than protein, is the genetic material of bacteriophages — and by extension, a strong independent line of evidence supporting DNA as the general molecule of heredity. The experiment exploited bacteriophage T2's structural composition and elemental differences between DNA and protein to physically track which molecule entered infected bacterial cells and directed the production of progeny phage.

### Key Points

- Used **bacteriophage T2**, a virus that infects *E. coli*, composed of only two macromolecule types: a protein coat and a DNA core.
- Exploited an elemental difference: **DNA contains phosphorus but not sulfur**; **protein contains sulfur (in cysteine/methionine) but not phosphorus**.
- Radioactive isotopes (**³²P** for DNA, **³⁵S** for protein) were used to independently label and track each component.
- A **blender** was used to physically shear phage coats from the bacterial cell surface after infection, followed by **centrifugation** to separate cells (pellet) from phage debris (supernatant).
- Only the ³²P (DNA) label was found associated with infected cells and subsequent phage progeny, confirming DNA as the genetic material injected during infection.

### Biological Background: Bacteriophage T2 Structure and Life Cycle

Bacteriophage T2 consists structurally of a **protein coat (capsid)** surrounding a core of **DNA**. During infection, the phage attaches to the bacterial cell surface and injects its genetic material into the host cell, while the empty protein coat ("ghost") remains attached outside the cell.

```mermaid
flowchart TD
    A["Phage T2 attaches to E. coli surface"] --> B["Genetic material injected into cell"]
    B --> C["Empty protein coat ('ghost') remains outside"]
    C --> D["Injected genetic material directs<br/>synthesis of new phage components"]
    D --> E["New progeny phage assembled within host"]
    E --> F["Cell lysis releases progeny phage"]
```

### Experimental Design

**Differential Radioactive Labeling**

| Label | Element | Location Labeled | Rationale |
| --- | --- | --- | --- |
| ³²P (radioactive phosphorus) | Phosphorus | DNA (in phosphate backbone) | DNA contains phosphorus; protein does not |
| ³⁵S (radioactive sulfur) | Sulfur | Protein coat (cysteine/methionine residues) | Protein contains sulfur; DNA does not |

Two separate batches of phage were grown: one in a medium containing radioactive ³²P (labeling only phage DNA), and another in a medium containing radioactive ³⁵S (labeling only phage protein coats).

**Experimental Procedure**

```mermaid
flowchart TD
    A["Prepare two phage batches"] --> B["Batch 1: 32P-labeled DNA"]
    A --> C["Batch 2: 35S-labeled protein coat"]
    B --> D["Infect separate E. coli cultures"]
    C --> D
    D --> E["Allow brief infection period"]
    E --> F["Blend in kitchen blender<br/>(shear phage coats from cell surface)"]
    F --> G["Centrifuge<br/>(separate heavier cells/pellet from lighter phage debris/supernatant)"]
    G --> H["Measure radioactivity in pellet vs. supernatant"]
    H --> I{"Which label is in the pellet (cells)?"}
    I -->|32P batch| J["Most 32P found in pellet (cells)"]
    I -->|35S batch| K["Most 35S found in supernatant (phage ghosts)"]
    J --> L["Conclusion: DNA enters the cell"]
    K --> L
```

**The Blender Step: Rationale**

The mechanical agitation (blending) was designed specifically to shear the empty phage protein coats off the outer surface of the bacterial cells without disrupting the cells themselves, physically separating whatever remained attached outside the cell (protein coats) from whatever had been injected inside (genetic material).

**The Centrifugation Step: Rationale**

Following blending, differential centrifugation separated the two components by size/density: the larger, denser bacterial cells formed a **pellet** at the bottom of the centrifuge tube, while the smaller, lighter phage protein coats (ghosts) remained suspended in the **supernatant**.

### Key Results

| Labeled Batch | Radioactivity Found Primarily In | Interpretation |
| --- | --- | --- |
| ³²P (DNA-labeled) | **Pellet** (bacterial cells) | DNA entered the cell during infection |
| ³⁵S (protein-labeled) | **Supernatant** (phage ghosts) | Protein coat remained outside the cell |

Furthermore, when infected cells (from the ³²P experiment) were allowed to complete the infection cycle and produce progeny phage, a significant proportion of the ³²P label was found incorporated into the **progeny phage DNA**, demonstrating that the injected DNA was not only present inside the cell but was directly involved in directing the production of new phage particles carrying genetic continuity.

### Visualization: Blender/Centrifugation Separation (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="20" text-anchor="middle" font-size="15" font-weight="bold">Hershey-Chase: Separating Label Location (svg_diagram)</text>

<text x="170" y="50" font-size="13" font-weight="bold" text-anchor="middle">32P-labeled DNA batch</text>

<rect x="100" y="70" width="140" height="90" fill="none" stroke="black" stroke-width="1.5" />

<line x1="100" y1="130" x2="240" y2="130" stroke="#888" stroke-dasharray="3,3" />

<circle cx="150" cy="145" r="10" fill="`#334455`" />

<circle cx="190" cy="150" r="10" fill="`#334455`" />

<text x="170" y="175" font-size="10" text-anchor="middle" fill="`#cc2222`">Pellet: high 32P radioactivity</text>

<circle cx="150" cy="90" r="3" fill="`#3366cc`" />

<circle cx="180" cy="100" r="3" fill="`#3366cc`" />

<text x="170" y="65" font-size="9" fill="`#3366cc`">(minimal label in supernatant)</text>

<text x="530" y="50" font-size="13" font-weight="bold" text-anchor="middle">35S-labeled protein batch</text>

<rect x="460" y="70" width="140" height="90" fill="none" stroke="black" stroke-width="1.5" />

<line x1="460" y1="130" x2="600" y2="130" stroke="#888" stroke-dasharray="3,3" />

<circle cx="510" cy="145" r="10" fill="`#334455`" />

<circle cx="550" cy="150" r="10" fill="`#334455`" />

<text x="530" y="175" font-size="10" text-anchor="middle" fill="`#3366cc`">(minimal label in pellet)</text>

<circle cx="490" cy="90" r="3" fill="`#cc2222`" />

<circle cx="520" cy="95" r="3" fill="`#cc2222`" />

<circle cx="550" cy="100" r="3" fill="`#cc2222`" />

<text x="530" y="65" font-size="9" fill="`#cc2222`">Supernatant: high 35S radioactivity</text>

<text x="350" y="220" font-size="12" text-anchor="middle" font-weight="bold">Cells (pellet) contain the injected genetic material</text>

<text x="350" y="240" font-size="12" text-anchor="middle" font-weight="bold">→ DNA, not protein, enters the cell and directs phage production</text>

</svg>

### Interpretation and Significance

The experiment's logic rested on the principle that **whichever molecule entered the bacterial cell must be the genetic material**, since only material inside the cell could plausibly direct the synthesis of new progeny phage. By showing that DNA (³²P label), but not protein (³⁵S label), was reproducibly found inside infected cells and subsequently incorporated into phage progeny, Hershey and Chase provided compelling physical evidence for DNA's genetic role.

**Relationship to Avery-MacLeod-McCarty**

While the Avery-MacLeod-McCarty experiment (1944) had already provided strong biochemical evidence for DNA as the transforming principle in bacteria, some contemporary scientists remained skeptical, partly due to concerns about potential protein contamination in the purified extracts. The Hershey-Chase experiment provided an independent line of evidence, using a distinctly different experimental system (bacteriophage infection rather than bacterial transformation) and methodology (radioactive tracing rather than enzymatic digestion), which helped solidify broader scientific acceptance of DNA as genetic material. [Inference — the relative contribution of Hershey-Chase versus Avery-MacLeod-McCarty to shifting scientific consensus is a commonly discussed historical narrative, though the precise weighting of influence involves some historiographical nuance]

### Limitations and Nuances

- The separation of labels was not perfectly complete — a small percentage of ³⁵S label was still found associated with infected cells, and a small percentage of ³²P was found in the supernatant, meaning the result was strongly suggestive rather than absolutely conclusive on its own. [Unverified — precise percentage figures from the original experiment vary in secondary sources]
- The experiment specifically demonstrated the genetic role of DNA in a bacteriophage system; broader generalization to all cellular organisms was consistent with, but not directly proven by, this specific experiment alone (converging with other evidence, including Avery-MacLeod-McCarty).

### Historical and Scientific Impact

The Hershey-Chase experiment is widely regarded as one of the classic, elegant experiments in the history of molecular biology, notable for its conceptual clarity and its use of simple physical separation techniques (blending, centrifugation) combined with radioactive tracing to resolve a fundamental biological question. Together with the structural elucidation of DNA by Watson and Crick shortly thereafter (1953), it helped cement DNA's central role as the molecule of heredity, providing essential experimental grounding for the subsequent development of the central dogma of molecular biology.

### Conclusion

The Hershey-Chase experiment used differential radioactive labeling of bacteriophage DNA and protein, combined with mechanical and physical separation techniques, to demonstrate that DNA — not protein — is the genetic material injected into host cells during infection and responsible for directing the production of progeny phage. This work provided crucial, independent confirmation of DNA's genetic role, complementing the earlier Avery-MacLeod-McCarty findings and helping to establish the foundational premise upon which the modern understanding of molecular genetics was built.

**Related Topics**

- Transformation Experiments (Griffith, Avery-MacLeod-McCarty)
- Bacteriophage Biology and Life Cycle
- DNA Double Helix Structure (Watson and Crick)
- Radioactive Isotope Labeling Techniques in Molecular Biology
- History of the Central Dogma of Molecular Biology
- Nucleic Acid Biochemistry
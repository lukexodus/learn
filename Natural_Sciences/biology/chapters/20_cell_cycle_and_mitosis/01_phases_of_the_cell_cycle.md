## Phases of the Cell Cycle

### Overview

The cell cycle is the ordered sequence of events by which a eukaryotic cell duplicates its contents and divides into two daughter cells. It is broadly divided into **Interphase** (growth and DNA replication) and the **Mitotic (M) Phase** (nuclear and cytoplasmic division). Progression through the cycle is unidirectional and tightly regulated by checkpoints that ensure fidelity of genetic transmission.

**Key Points**

- The cell cycle consists of four principal phases: $G_1$, $S$, $G_2$ (collectively Interphase), and $M$ (Mitosis, including cytokinesis).
- A resting/quiescent state, $G_0$, exists outside the active cycle for cells that are not dividing.
- Cell-cycle length varies by cell type; in rapidly dividing mammalian cells, a full cycle is often cited as approximately 24 hours, with Interphase occupying roughly 90–95% of that time [Inference: exact durations are cell-type and organism dependent].

---

### Interphase

Interphase is the preparatory period between successive mitotic divisions, during which the cell grows, performs its normal metabolic functions, and replicates its DNA.

#### $G_1$ Phase (Gap 1 / Growth 1)

- Occurs immediately after cytokinesis of the previous division.
- The cell increases in size, synthesizes mRNA and proteins, and produces organelles needed for eventual division.
- Contains the **$G_1$ checkpoint (Restriction Point, R)**, at which the cell assesses cell size, nutrient availability, growth factor signals, and DNA integrity before committing to replication.
- Cyclin D–CDK4/6 complexes phosphorylate the retinoblastoma protein (Rb), releasing the E2F transcription factor and enabling transcription of S-phase genes.

#### $S$ Phase (Synthesis)

- DNA replication occurs: each chromosome, consisting of a single chromatid, is duplicated to form two identical **sister chromatids** joined at the centromere.
- Total DNA content doubles from $2n$ (diploid) to $4n$ in terms of DNA mass, while chromosome number remains $2n$.
- Histone protein synthesis is upregulated to package the newly replicated DNA into chromatin.
- Centrosome duplication also begins during this phase in many cell types.

#### $G_2$ Phase (Gap 2 / Growth 2)

- The cell continues growing and synthesizes proteins required for mitosis, including tubulin for spindle fiber assembly.
- Contains the **$G_2$/M checkpoint**, which verifies that DNA replication is complete and undamaged before mitotic entry.
- Activation of the Cyclin B–CDK1 (MPF, Maturation/Mitosis-Promoting Factor) complex triggers entry into mitosis.

#### $G_0$ Phase (Quiescence)

- A non-dividing state that cells may enter from $G_1$.
- Includes terminally differentiated cells (e.g., most neurons, cardiac muscle cells) and reversibly quiescent cells (e.g., some lymphocytes, hepatocytes) that can re-enter the cycle upon appropriate stimulation.

---

### M Phase (Mitosis and Cytokinesis)

Mitosis is subdivided into five (sometimes described as six) sequential stages, followed by cytokinesis.

#### Prophase

- Chromatin condenses into visible, discrete chromosomes, each composed of two sister chromatids.
- The mitotic spindle begins forming as centrosomes migrate toward opposite poles of the cell.
- The nucleolus disappears.

#### Prometaphase

- The nuclear envelope breaks down, allowing spindle microtubules to access chromosomes.
- Kinetochores assemble on the centromeres, and spindle microtubules attach to them (kinetochore microtubules).

#### Metaphase

- Chromosomes align at the cell's equatorial plane, forming the **metaphase plate**.
- The **spindle assembly checkpoint (SAC)** ensures all chromosomes are properly bi-oriented and attached to spindle fibers from opposite poles before anaphase can proceed.

#### Anaphase

- The protein complex separase cleaves cohesin, splitting sister chromatids at the centromere.
- Sister chromatids (now individual chromosomes) are pulled to opposite poles via shortening of kinetochore microtubules and elongation of the cell via polar microtubules.

#### Telophase

- Chromosomes decondense back into chromatin at each pole.
- Nuclear envelopes reform around each set of chromosomes, and nucleoli reappear.
- The mitotic spindle disassembles.

#### Cytokinesis

- Division of the cytoplasm to form two separate daughter cells; often overlaps temporally with telophase.
- In animal cells, an actin-myosin **contractile ring** pinches the cell membrane inward, forming a cleavage furrow.
- In plant cells, a **cell plate** forms from Golgi-derived vesicles along the former metaphase plate, developing into a new cell wall.

---

### Regulatory Checkpoints Summary

| Checkpoint | Location | Primary Function |
| --- | --- | --- |
| $G_1$/S (Restriction Point) | End of $G_1$ | Assesses cell size, nutrients, growth signals, DNA integrity |
| $G_2$/M | End of $G_2$ | Confirms complete, undamaged DNA replication |
| Spindle Assembly (SAC) | Metaphase | Confirms proper bi-orientation of all chromosomes |

Cyclins and cyclin-dependent kinases (CDKs) drive checkpoint transitions; their sequential activation and degradation (via the anaphase-promoting complex/cyclosome, APC/C) impose directionality on the cycle.

---

### Diagram: Cell Cycle Phase Progression (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 500">
<text x="250" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Cell Cycle Phases (svg_diagram)</text>
<circle cx="250" cy="260" r="180" fill="none" stroke="#333" stroke-width="2" />
<path d="M250,80 A180,180 0 0,1 405,170" fill="none" stroke="#4a90d9" stroke-width="30" />
<text x="345" y="115" font-size="14" fill="#fff" font-weight="bold">G1</text>
<path d="M405,170 A180,180 0 0,1 405,350" fill="none" stroke="#7ac36a" stroke-width="30" />
<text x="440" y="265" font-size="14" fill="#fff" font-weight="bold">S</text>
<path d="M405,350 A180,180 0 0,1 250,440" fill="none" stroke="#e8a33d" stroke-width="30" />
<text x="345" y="405" font-size="14" fill="#fff" font-weight="bold">G2</text>
<path d="M250,440 A180,180 0 0,1 95,350" fill="none" stroke="#c94f4f" stroke-width="30" />
<text x="150" y="405" font-size="14" fill="#fff" font-weight="bold">M</text>
<path d="M95,350 A180,180 0 0,1 95,170" fill="none" stroke="#999" stroke-width="30" />
<text x="60" y="265" font-size="13" fill="#fff" font-weight="bold">G0</text>
<path d="M95,170 A180,180 0 0,1 250,80" fill="none" stroke="#4a90d9" stroke-width="30" stroke-dasharray="6,4" />
<circle cx="250" cy="260" r="60" fill="#f5f5f5" stroke="#333" stroke-width="1.5" />
<text x="250" y="255" font-size="13" text-anchor="middle" fill="#222" font-weight="bold">Interphase</text>
<text x="250" y="272" font-size="11" text-anchor="middle" fill="#555">+ Mitosis</text>
</svg>

---

### Diagram: Checkpoint Logic Flow

```mermaid
flowchart TD
    A[G1 Phase] -->|G1 Checkpoint: size, nutrients, DNA OK?| B[S Phase]
    B -->|DNA Replication Complete| C[G2 Phase]
    C -->|G2/M Checkpoint: DNA undamaged?| D[Mitosis: Prophase]
    D --> E[Prometaphase]
    E --> F[Metaphase]
    F -->|Spindle Assembly Checkpoint: all chromosomes attached?| G[Anaphase]
    G --> H[Telophase]
    H --> I[Cytokinesis]
    I --> A
    A -.exit.-> J[G0 Quiescence]
    J -.re-entry stimulus.-> A
```

---

### Worked Example

**Example**

A somatic human cell begins $G_1$ with 46 chromosomes (each single-chromatid, $2n = 46$). During $S$ phase, each chromosome is replicated, producing 46 chromosomes each now composed of two sister chromatids (DNA content doubles to $4n$, chromosome count remains 46). At anaphase, sister chromatids separate and each daughter pole receives 46 single-chromatid chromosomes. After cytokinesis, both daughter cells are diploid with $2n = 46$, restoring the original chromosome number and single-chromatid state.

---

**Next Steps**

- Regulation of the Cell Cycle: Cyclins and CDKs
- The Anaphase-Promoting Complex (APC/C) and Protein Degradation
- Checkpoint Failure and Cancer (p53, Rb pathway dysfunction)
- Meiosis vs. Mitosis: Comparative Chromosome Behavior
- Cytoskeletal Mechanics of Spindle Formation
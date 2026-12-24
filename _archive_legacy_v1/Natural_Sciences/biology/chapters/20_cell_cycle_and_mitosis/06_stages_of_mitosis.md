## Stages of Mitosis


### Overview

Mitosis is the process by which a eukaryotic cell partitions its previously replicated chromosomes into two genetically identical daughter nuclei. It is conventionally divided into five sequential stages — prophase, prometaphase, metaphase, anaphase, and telophase — followed by cytokinesis, which divides the cytoplasm. Each stage is defined by distinct, morphologically observable events driven by an underlying regulatory network of cyclin-CDK activity, motor proteins, and proteolytic switches.

**Key Points**

- Mitosis begins with chromatin condensation into discrete chromosomes and ends with the reformation of two intact nuclear envelopes.
- Entry is triggered by activation of Cyclin B–CDK1 (MPF); exit is triggered by APC/C-mediated destruction of cyclin B and securin.
- Chromosome segregation fidelity depends on the coordinated action of the spindle apparatus and the spindle assembly checkpoint (SAC).

---

### Prophase

**Defining events:**

- Chromatin condenses into visible, discrete chromosomes, each consisting of two sister chromatids joined at the centromere (a product of prior S-phase replication and cohesin deposition).
- Condensin complexes drive large-scale chromatin compaction.
- Centrosomes, duplicated in S phase, begin migrating toward opposite poles of the cell, nucleating microtubules that will form the mitotic spindle.
- The nucleolus disassembles and nucleolar proteins disperse.
- The nuclear envelope remains intact at this stage.

---

### Prometaphase

**Defining events:**

- The nuclear envelope breaks down (NEBD), driven by CDK1-mediated phosphorylation of nuclear lamins and nuclear pore complex proteins.
- Spindle microtubules gain direct access to chromosomes.
- **Kinetochores** assemble at the centromere of each sister chromatid, serving as the attachment site for spindle microtubules.
- Chromosomes undergo dynamic "search-and-capture," with microtubules probing the cytoplasm until they engage kinetochores; erroneous attachments (syntelic, merotelic, monotelic) are corrected by Aurora B kinase activity.
- Chromosomes begin congressing toward the cell's equatorial region.

*Note: Some classification schemes merge prometaphase into prophase or metaphase; treatment as a distinct stage is standard in most modern textbooks.*

---

### Metaphase

**Defining events:**

- All chromosomes align at the **metaphase plate**, the equatorial plane equidistant from both spindle poles.
- Each pair of sister kinetochores is attached to microtubules from opposite poles (amphitelic/bi-oriented attachment), generating balanced tension across each chromosome.
- The **spindle assembly checkpoint (SAC)** actively monitors attachment status; any unattached or improperly attached kinetochore generates an inhibitory signal (via the mitotic checkpoint complex, MCC) that blocks anaphase onset by inhibiting APC/C^Cdc20.
- This stage represents the longest-monitored checkpoint-gated period of mitosis, ensuring segregation does not proceed until all chromosomes are correctly aligned.

---

### Anaphase

**Defining events, in two sub-phases:**

*Anaphase A:*

- The SAC is satisfied once all kinetochores are properly attached; APC/C^Cdc20 is activated.
- APC/C^Cdc20 ubiquitinates **securin**, targeting it for proteasomal degradation.
- Degradation of securin releases **separase**, a protease that cleaves the **cohesin** complex holding sister chromatids together.
- Sister chromatids separate and are pulled toward opposite poles as kinetochore microtubules depolymerize at their kinetochore-proximal ends.

*Anaphase B:*

- Interpolar microtubules elongate and slide apart (via kinesin-5 motor activity), pushing the spindle poles further apart.
- Astral microtubules and cortical dynein contribute additional pole-separating forces.
- Overall cell elongation occurs, increasing the physical distance between segregating chromosome sets.

---

### Telophase

**Defining events:**

- Chromosomes arrive at opposite spindle poles and begin decondensing back into a less compact chromatin state.
- Nuclear envelopes reassemble around each set of chromosomes, reconstituted in part from fragments of the parental nuclear envelope and endoplasmic reticulum membranes.
- Nuclear pore complexes reassemble, and nucleoli reappear as ribosomal RNA transcription resumes.
- The mitotic spindle disassembles as CDK1 activity (already reduced by cyclin B degradation) falls further.

---

### Cytokinesis

**Defining events (often overlapping temporally with telophase):**

- **Animal cells:** An actomyosin **contractile ring**, positioned by signals from the central spindle (anaphase spindle midzone), assembles beneath the plasma membrane at the equator. Ring constriction via myosin II motor activity pulls the membrane inward, forming a **cleavage furrow** that ultimately pinches the cell into two.
- **Plant cells:** Lack a contractile ring; instead, Golgi-derived vesicles are trafficked along the **phragmoplast** (a specialized microtubule array) to the equatorial plane, fusing to form a **cell plate** that develops into a new cell wall separating the daughter cells.

---

### Stage Summary Table

| Stage | Nuclear Envelope | Chromosome State | Spindle Status | Key Regulatory Event |
| --- | --- | --- | --- | --- |
| Prophase | Intact | Condensing | Forming (centrosomes separating) | CDK1/Cyclin B activation |
| Prometaphase | Broken down | Condensed, kinetochores forming | Capturing chromosomes | Aurora B error correction |
| Metaphase | Absent | Aligned at metaphase plate | Bipolar, fully attached | SAC monitoring |
| Anaphase | Absent | Sister chromatids separating | Elongating (A and B) | APC/C-Cdc20 activates separase |
| Telophase | Reforming | Decondensing | Disassembling | CDK1 activity falls |
| Cytokinesis | Two nuclei formed | Fully decondensed | Absent | Contractile ring / cell plate |

---

### Diagram: Sequential Stages of Mitosis (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260">
<text x="350" y="20" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Stages of Mitosis (svg_diagram)</text>
<circle cx="70" cy="140" r="45" fill="none" stroke="#4a90d9" stroke-width="2" />
<path d="M55,120 Q70,100 85,120" fill="none" stroke="#c94f4f" stroke-width="3" />
<path d="M55,160 Q70,180 85,160" fill="none" stroke="#c94f4f" stroke-width="3" />
<text x="70" y="205" font-size="11" text-anchor="middle" fill="#333">Prophase</text>
<circle cx="190" cy="140" r="45" fill="none" stroke="#4a90d9" stroke-width="2" stroke-dasharray="3,3" />
<circle cx="180" cy="130" r="4" fill="#c94f4f" />
<circle cx="200" cy="150" r="4" fill="#c94f4f" />
<circle cx="175" cy="155" r="4" fill="#c94f4f" />
<line x1="140" y1="140" x2="240" y2="140" stroke="#7ac36a" stroke-width="1" />
<text x="190" y="205" font-size="11" text-anchor="middle" fill="#333">Prometaphase</text>
<circle cx="310" cy="140" r="45" fill="none" stroke="#4a90d9" stroke-width="2" stroke-dasharray="3,3" />
<line x1="310" y1="120" x2="310" y2="160" stroke="#c94f4f" stroke-width="3" />
<line x1="265" y1="140" x2="355" y2="140" stroke="#7ac36a" stroke-width="1" />
<text x="310" y="205" font-size="11" text-anchor="middle" fill="#333">Metaphase</text>
<circle cx="430" cy="140" r="45" fill="none" stroke="#4a90d9" stroke-width="2" stroke-dasharray="3,3" />
<line x1="415" y1="120" x2="410" y2="105" stroke="#c94f4f" stroke-width="3" />
<line x1="445" y1="160" x2="450" y2="175" stroke="#c94f4f" stroke-width="3" />
<line x1="385" y1="140" x2="475" y2="140" stroke="#7ac36a" stroke-width="1" />
<text x="430" y="205" font-size="11" text-anchor="middle" fill="#333">Anaphase</text>
<circle cx="550" cy="120" r="28" fill="none" stroke="#4a90d9" stroke-width="2" />
<circle cx="550" cy="160" r="28" fill="none" stroke="#4a90d9" stroke-width="2" />
<text x="550" y="205" font-size="11" text-anchor="middle" fill="#333">Telophase</text>
<circle cx="650" cy="120" r="26" fill="none" stroke="#4a90d9" stroke-width="2" />
<circle cx="650" cy="160" r="26" fill="none" stroke="#4a90d9" stroke-width="2" />
<line x1="650" y1="145" x2="650" y2="135" stroke="#e8a33d" stroke-width="2" />
<text x="650" y="205" font-size="11" text-anchor="middle" fill="#333">Cytokinesis</text>
</svg>

---

### Diagram: Mitotic Progression Logic

```mermaid
flowchart LR
    A[Prophase] --> B[Prometaphase]
    B --> C[Metaphase]
    C -->|SAC satisfied| D[Anaphase]
    D --> E[Telophase]
    E --> F[Cytokinesis]
    F --> G[Two Daughter Cells]

    A2[CDK1-Cyclin B activation] -.drives.-> A
    B2[NEBD, kinetochore capture] -.drives.-> B
    C2[Chromosome congression] -.drives.-> C
    D2[APC/C-Cdc20 to separase] -.drives.-> D
    E2[CDK1 activity falls] -.drives.-> E
```

---

**Related Topics**

- Kinetochore Structure and the Ndc80 Complex
- Cohesin and Condensin: SMC Complex Function
- The Spindle Assembly Checkpoint in Detail
- Cytokinesis Regulation: RhoA and the Contractile Ring
- Errors in Mitosis: Nondisjunction and Aneuploidy
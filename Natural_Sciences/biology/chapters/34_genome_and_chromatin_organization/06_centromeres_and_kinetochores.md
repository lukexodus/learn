## Centromeres and Kinetochores

### Overview

Centromeres and kinetochores together form the structural and functional apparatus responsible for accurate chromosome segregation during mitosis and meiosis. The centromere is the specialized chromosomal locus, while the kinetochore is the multiprotein complex assembled at the centromere that physically connects chromosomes to spindle microtubules. Together they ensure that each daughter cell receives a complete and accurate set of chromosomes.

### Key Points

- The centromere is defined largely **epigenetically** in most eukaryotes, marked by the histone H3 variant **CENP-A**, rather than by DNA sequence alone.
- Human centromeres are embedded within large arrays of **alpha-satellite repetitive DNA**.
- The **kinetochore** is a large multiprotein structure built upon the centromere that mediates microtubule attachment.
- The **Constitutive Centromere-Associated Network (CCAN)** links CENP-A chromatin to the outer kinetochore.
- The **spindle assembly checkpoint (SAC)** monitors kinetochore-microtubule attachment and delays anaphase until all chromosomes are properly attached.
- Errors in centromere/kinetochore function cause chromosome mis-segregation, **aneuploidy**, and are implicated in cancer and developmental disorders.

### Centromere Structure

**DNA sequence organization (human centromeres):**

- Composed of long arrays of **alpha-satellite (alphoid) DNA**, tandem repeats of a ~171 bp monomer unit, organized into higher-order repeat (HOR) arrays spanning hundreds of kilobases to several megabases.
- Despite this sequence enrichment, alpha-satellite DNA alone is **neither necessary nor sufficient** to specify centromere identity — the definitive determinant is the epigenetic presence of CENP-A-containing nucleosomes.
- **Neocentromeres** — centromeres that form at ectopic, non-alpha-satellite genomic locations following loss of the native centromere — provide strong evidence for the epigenetic (rather than strictly sequence-based) model of centromere specification.

**Species variation in centromere organization:**

| Organism | Centromere Type |
| --- | --- |
| Humans/mammals | Regional, repetitive alpha-satellite-based |
| *Saccharomyces cerevisiae* | Point centromere (~125 bp, sequence-defined, single CENP-A nucleosome) |
| *Schizosaccharomyces pombe* | Regional, flanked by heterochromatin, sequence-independent |
| *Drosophila* | Regional, repeat-rich but epigenetically maintained |
| Holocentric organisms (e.g., *C. elegans*) | Kinetochore assembles along the entire chromosome length rather than a single locus |

### CENP-A: The Epigenetic Mark of Centromere Identity

- **CENP-A** is a centromere-specific histone H3 variant that replaces canonical H3 in nucleosomes at the centromere.
- CENP-A nucleosomes are interspersed with canonical H3 nucleosomes in a specialized chromatin configuration, rather than forming a uniform, continuous array.
- CENP-A deposition is **replication-independent**, occurring primarily in **early G1 phase**, mediated by the chaperone **HJURP**, in contrast to canonical H3 deposition which is replication-coupled (via CAF-1).
- CENP-A is propagated epigenetically: pre-existing CENP-A nucleosomes are diluted two-fold at each S phase (as with canonical histones) and replenished specifically in G1, maintaining centromere identity across cell divisions without requiring a specific DNA sequence cue.

```mermaid
flowchart TD
    A["S phase: CENP-A nucleosomes diluted 2-fold during replication"] --> B["Mitosis: CENP-A levels remain diluted"]
    B --> C["Early G1: HJURP-mediated new CENP-A deposition"]
    C --> D["CENP-A levels restored to pre-replication amount"]
    D --> A
```

### The Constitutive Centromere-Associated Network (CCAN)

The CCAN is a group of proteins that associate with CENP-A chromatin throughout the cell cycle, forming the structural bridge between centromeric chromatin and the outer kinetochore.

- Includes proteins such as **CENP-C**, **CENP-N**, **CENP-T**, **CENP-H/I/K**, and others (numbering reflects historical discovery order, not necessarily functional grouping).
- **CENP-C** directly reads and binds CENP-A nucleosomes, serving as a key structural link.
- **CENP-T/W/S/X** form a histone-fold-containing subcomplex that also contacts centromeric DNA and helps recruit the outer kinetochore.
- The CCAN is considered the **inner kinetochore**.

### Kinetochore Architecture

The kinetochore is organized into two broad, functionally and physically distinct layers:

```mermaid
flowchart TD
    subgraph Chromatin["Centromeric Chromatin"]
        CENPA["CENP-A nucleosomes"]
    end
    subgraph Inner["Inner Kinetochore (CCAN)"]
        CENPC["CENP-C, CENP-T/W/S/X, CENP-H/I/K/N, etc."]
    end
    subgraph Outer["Outer Kinetochore (KMN network)"]
        KNL1["KNL1 complex"]
        MIS12["MIS12 complex"]
        NDC80["NDC80 complex"]
    end
    CENPA --> CENPC
    CENPC --> KNL1
    CENPC --> MIS12
    CENPC --> NDC80
    NDC80 --> MT["Spindle microtubule attachment"]
```

**Outer kinetochore — the KMN network:**

- **K**NL1 complex: scaffolds spindle assembly checkpoint proteins and contributes to microtubule interaction.
- **M**IS12 complex: structural linker connecting inner kinetochore (CCAN) to the outer KMN network.
- **N**DC80 complex (NDC80, NUF2, SPC24, SPC25): the primary direct microtubule-binding module; its calponin-homology domains grip microtubule lattice.

**Kinetochore schematic:**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 350">
<text x="200" y="20" text-anchor="middle" font-size="14" font-weight="bold">Kinetochore Structure (svg_diagram)</text>
<rect x="150" y="280" width="100" height="30" fill="#2d3748" />
<text x="200" y="300" text-anchor="middle" font-size="10" fill="#fff">CENP-A chromatin</text>
<rect x="150" y="240" width="100" height="30" fill="#805ad5" />
<text x="200" y="260" text-anchor="middle" font-size="9" fill="#fff">Inner kinetochore (CCAN)</text>
<rect x="150" y="200" width="100" height="30" fill="#3182ce" />
<text x="200" y="220" text-anchor="middle" font-size="9" fill="#fff">Outer kinetochore (KMN)</text>
<line x1="200" y1="200" x2="200" y2="100" stroke="#38a169" stroke-width="6" />
<text x="230" y="150" font-size="10" fill="#38a169">Spindle microtubule</text>
<circle cx="200" cy="90" r="8" fill="#38a169" />
<text x="200" y="70" text-anchor="middle" font-size="9">Spindle pole direction</text>
</svg>

### Microtubule Attachment and Error Correction

- Proper chromosome segregation requires **amphitelic (bi-oriented) attachment**: sister kinetochores attached to microtubules from opposite spindle poles.
- Erroneous attachments (syntelic, merotelic, monotelic) must be detected and corrected before anaphase.
- **Aurora B kinase**, part of the **Chromosomal Passenger Complex (CPC)**, phosphorylates outer kinetochore components (including NDC80) to destabilize incorrect attachments, allowing renewed attachment attempts — a process central to the **error correction mechanism**.
- Correct attachment generates **tension** across sister kinetochores (due to opposing spindle pulling forces plus cohesin-mediated cohesion), which stabilizes attachments and silences local Aurora B activity.

### Spindle Assembly Checkpoint (SAC)

The SAC is a surveillance mechanism that delays anaphase onset until all kinetochores achieve proper, stable microtubule attachment.

- Unattached or improperly attached kinetochores generate a "wait anaphase" signal via assembly of the **Mitotic Checkpoint Complex (MCC)**, composed of **MAD2, BUBR1 (Mad3), BUB3, and CDC20**.
- The MCC inhibits the **Anaphase-Promoting Complex/Cyclosome (APC/C)**, preventing degradation of **securin** and **cyclin B**.
- Once all kinetochores are properly attached, the SAC is satisfied/silenced, the MCC disassembles, and APC/C-CDC20 becomes active:
  - Degrades securin → releases **separase** → cleaves cohesin → sister chromatid separation.
  - Degrades cyclin B → mitotic exit.

```mermaid
flowchart TD
    A["Unattached kinetochore"] --> B["MAD2/BUBR1/BUB3/CDC20 form MCC"]
    B --> C["MCC inhibits APC/C"]
    C --> D["Anaphase delayed"]
    E["All kinetochores properly attached under tension"] --> F["SAC silenced"]
    F --> G["APC/C-CDC20 active"]
    G --> H["Securin degraded -> Separase active -> Cohesin cleaved"]
    H --> I["Sister chromatid separation (Anaphase)"]
```

### Holocentric Chromosomes (Contrast)

- In holocentric organisms (e.g., *C. elegans*, some plants and insects), kinetochore proteins assemble along the **entire length** of the chromosome rather than at a single localized centromere.
- This provides increased resistance to chromosome fragmentation causing acentric loss, since any fragment retains kinetochore activity.
- [Inference] The evolutionary transitions between monocentric and holocentric chromosome organization across different lineages are inferred primarily from comparative genomic and cytological studies rather than direct observation of transition events.

### Clinical and Research Relevance

- **Chromosome mis-segregation and aneuploidy**: kinetochore or SAC dysfunction can lead to aneuploidy, a hallmark of many cancers.
- **CENP-A overexpression**: observed in several cancer types and associated with genomic instability. [Unverified] The precise causal contribution of CENP-A overexpression to tumorigenesis versus being a consequence of proliferation is still being clarified across cancer types.
- **Anti-centromere antibodies**: used as a diagnostic marker in certain autoimmune conditions, notably limited cutaneous systemic sclerosis (CREST syndrome).
- **Artificial/synthetic chromosomes**: understanding centromere function underpins efforts to construct **human artificial chromosomes (HACs)** for biotechnology applications.

### Techniques for Studying Centromeres and Kinetochores

- **ChIP-seq (anti-CENP-A)**: maps genome-wide centromeric chromatin location.
- **Live-cell fluorescence microscopy**: tracks kinetochore-microtubule dynamics and chromosome segregation in real time.
- **CENP-A chromatin immunoprecipitation combined with sequencing of alpha-satellite arrays**: characterizes centromere DNA organization.
- **Super-resolution and electron microscopy**: resolves kinetochore ultrastructure and microtubule attachment geometry.
- **CRISPR-based centromere inactivation/neocentromere induction studies**: used to probe epigenetic centromere specification experimentally.

### Related Topics

- Cohesin complex structure and sister chromatid cohesion
- Condensin-mediated mitotic chromosome condensation
- Aneuploidy, chromosomal instability, and cancer
- Human artificial chromosome (HAC) engineering
- Meiotic chromosome segregation and centromere behavior in meiosis I vs. II
- Aurora B kinase and the Chromosomal Passenger Complex
- Neocentromere formation and epigenetic centromere specification
- Holocentric chromosome biology across taxa
## Nucleotide Excision Repair

### Overview

Nucleotide excision repair (NER) is the principal pathway for correcting bulky, helix-distorting DNA lesions, including UV-induced pyrimidine dimers and chemical adducts. Unlike base excision repair, which removes a single damaged base, NER excises a short single-stranded segment of DNA (typically 24–32 nucleotides in humans) surrounding the lesion, followed by resynthesis using the intact complementary strand as template.

### Lesions Targeted by NER

**Key Points**

- NER recognizes lesions primarily by the structural distortion they cause to the DNA helix, rather than by the specific chemical identity of the damaged base, giving it broad substrate specificity.
- Common substrates include:
  - **UV-induced pyrimidine dimers**: cyclobutane pyrimidine dimers (CPDs) and 6-4 photoproducts.
  - **Bulky chemical adducts**: such as those formed by polycyclic aromatic hydrocarbons (e.g., benzo[a]pyrene metabolites) and certain chemotherapeutic agents.
  - **Some intrastrand crosslinks**.
- Because recognition depends on helix distortion, NER complements base excision repair, which handles smaller, non-distorting lesions.

### Two Sub-Pathways: Global Genome vs. Transcription-Coupled NER

**Key Points**

- **Global genome NER (GG-NER)**: surveys the entire genome for helix-distorting lesions, independent of transcriptional activity; damage recognition relies substantially on the XPC-RAD23B complex (in humans), which detects helical distortion.
- **Transcription-coupled NER (TC-NER)**: specifically repairs lesions located on the transcribed strand of actively transcribed genes; initiated when RNA polymerase II stalls at a lesion, triggering recruitment of TC-NER-specific factors (including CSA and CSB proteins) rather than the XPC-based recognition used in GG-NER.
- TC-NER generally repairs transcribed-strand lesions more rapidly than GG-NER repairs the same lesion type elsewhere in the genome, reflecting the biological priority of maintaining transcriptional fidelity in active genes.
- Both sub-pathways converge on a shared set of downstream excision and repair synthesis steps once the lesion is recognized.

### Core NER Mechanism

**Function**

Following lesion recognition (via either GG-NER or TC-NER), a common core machinery unwinds the DNA around the lesion, makes dual incisions flanking the damage, removes the lesion-containing oligonucleotide, and resynthesizes the excised region.

**Mechanism (Step-by-Step)**

1. **Damage recognition**: XPC-RAD23B (GG-NER) or stalled RNA Pol II with CSA/CSB (TC-NER) identifies the lesion site.
2. **Complex assembly and verification**: the transcription factor **TFIIH** (a multi-subunit complex including the helicases XPB and XPD) is recruited, unwinding the DNA around the lesion and helping verify that genuine damage is present (as opposed to a false-positive helix distortion).
3. **Pre-incision complex formation**: additional factors, including **XPA** (which helps stabilize the open complex and verify damage) and **RPA** (which coats and protects the undamaged single strand), are recruited.
4. **Dual incision**: two structure-specific endonucleases make incisions flanking the lesion — **XPG** cuts 3' to the lesion, and the **ERCC1-XPF** complex cuts 5' to the lesion — excising an oligonucleotide of approximately 24–32 nucleotides containing the damage.
5. **Gap filling**: DNA polymerase (typically Pol δ or Pol ε, aided by PCNA and RFC) synthesizes new DNA to fill the resulting gap, using the intact complementary strand as template.
6. **Ligation**: DNA ligase (Ligase I or the Ligase III-XRCC1 complex) seals the remaining nick, restoring the continuous phosphodiester backbone.

### NER Pathway Diagram

```mermaid
flowchart TD
    A[Helix-distorting lesion present] --> B{Recognition pathway}
    B -->|Genome-wide| C[XPC-RAD23B detects distortion]
    B -->|Transcribed strand| D[RNA Pol II stalls, CSA/CSB recruited]
    C --> E[TFIIH recruited, unwinds DNA]
    D --> E
    E --> F[XPA and RPA stabilize open complex]
    F --> G[Dual incision]
    G --> G1[XPG cuts 3' to lesion]
    G --> G2[ERCC1-XPF cuts 5' to lesion]
    G1 --> H[Lesion-containing oligonucleotide excised]
    G2 --> H
    H --> I[Pol delta/epsilon with PCNA fill gap]
    I --> J[DNA ligase seals nick]
```

### Comparison: GG-NER vs. TC-NER

| Feature | GG-NER | TC-NER |
| --- | --- | --- |
| Scope | Entire genome | Transcribed strand of active genes |
| Initial trigger | Helix distortion detected by XPC-RAD23B | RNA Pol II stalling at lesion |
| Key initiating factors | XPC, RAD23B | CSA, CSB |
| Speed of repair | Slower, genome-wide surveillance | Faster for affected genes |
| Downstream machinery | Shared (TFIIH, XPA, RPA, XPG, ERCC1-XPF, Pol, Ligase) | Shared (same core machinery) |

### Clinical Relevance: NER-Deficiency Disorders

**Key Points**

- **Xeroderma pigmentosum (XP)**: caused by mutations in various NER genes (XPA through XPG); results in extreme sensitivity to UV light and a dramatically increased risk of skin cancers due to impaired repair of pyrimidine dimers.
- **Cockayne syndrome**: associated with mutations in CSA or CSB, primarily affecting TC-NER; characterized by developmental and neurological abnormalities alongside UV sensitivity, though notably without the marked skin cancer predisposition seen in XP, reflecting differences in the biological consequences of GG-NER versus TC-NER deficiency.
- **Trichothiodystrophy**: linked to certain mutations in TFIIH components (e.g., XPB, XPD), presenting with brittle hair/nails and other developmental features, illustrating the dual role of some NER proteins in both repair and basal transcription.
- [Inference] The differing clinical presentations among these NER-deficiency disorders, despite some overlapping affected genes, likely reflect the distinct additional roles some NER proteins play in transcription and other cellular processes beyond repair itself.

### Example

Consider a skin cell exposed to UVB radiation, resulting in formation of a cyclobutane pyrimidine dimer between two adjacent thymines on the non-transcribed strand of a gene:

1. Because this lesion occurs outside the actively transcribed strand, it is detected via GG-NER: XPC-RAD23B recognizes the helical distortion caused by the dimer.
2. TFIIH is recruited and unwinds the DNA around the lesion; XPA and RPA stabilize this open complex.
3. XPG and ERCC1-XPF make incisions flanking the dimer, excising a ~27-nucleotide fragment containing the damaged thymines.
4. Pol δ, aided by PCNA, fills the resulting gap using the intact complementary strand as template, correctly reinserting two thymines (and their pairing adenines) at the original positions.
5. DNA ligase seals the nick, completing repair and restoring the original undamaged sequence.

### Conclusion

Nucleotide excision repair addresses bulky, helix-distorting DNA lesions through a versatile, structure-based recognition mechanism, followed by dual incision, excision of a short damaged oligonucleotide, and resynthesis. Its two sub-pathways — global genome NER and transcription-coupled NER — allow both genome-wide surveillance and prioritized repair of actively transcribed genes, and its clinical importance is underscored by the severe phenotypes associated with NER-deficiency disorders such as xeroderma pigmentosum and Cockayne syndrome.

**Related Topics**

- Base Excision Repair and Small Lesion Correction
- Xeroderma Pigmentosum and UV-Associated Skin Cancer
- Cockayne Syndrome and Transcription-Coupled Repair
- TFIIH: Dual Roles in Transcription and DNA Repair
- Mutagens and Carcinogens (UV Radiation, Bulky Adducts)
- Double-Strand Break Repair (Homologous Recombination, NHEJ)
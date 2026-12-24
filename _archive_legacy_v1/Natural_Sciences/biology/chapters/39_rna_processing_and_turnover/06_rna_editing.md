## RNA Editing


### Overview

RNA editing is a co- or post-transcriptional process that alters the nucleotide sequence of an RNA molecule relative to its DNA template, distinct from splicing (which rearranges exon boundaries but does not change nucleotide identity within retained sequence) and distinct from mutation (which occurs at the DNA level). Editing mechanisms include base substitution (deamination) and, in some organisms, insertion/deletion of nucleotides, and can affect coding sequence, splicing, stability, and immune recognition of the transcript.

### Major Classes of RNA Editing

**Key Points**

- **A-to-I editing**: adenosine deamination to inosine, catalyzed by **ADAR** (Adenosine Deaminase Acting on RNA) enzymes; the most common and best-characterized form of RNA editing in mammals.
- **C-to-U editing**: cytidine deamination to uridine, catalyzed by **APOBEC** family deaminases (notably APOBEC1 in the classic apolipoprotein B example).
- **Insertion/deletion (guide-RNA-directed) editing**: extensive uridine insertion/deletion editing of mitochondrial (kinetoplast) mRNAs in trypanosomatid parasites, directed by small guide RNAs (gRNAs) and carried out by a multiprotein "editosome" complex.
- Editing can occur in coding sequence (altering the encoded amino acid), UTRs, or intronic/regulatory sequence (potentially affecting splicing or miRNA targeting).

### A-to-I Editing by ADAR Enzymes

**Key Points**

- **ADAR enzymes** (ADAR1, ADAR2/ADARB1, and catalytically inactive ADAR3/ADARB2 in some tissues) hydrolytically deaminate adenosine to **inosine (I)** within double-stranded RNA regions.
- Because inosine is read by the ribosome and by most downstream cellular machinery (including reverse transcriptase during sequencing) as if it were **guanosine (G)**, A-to-I editing events appear as **A-to-G changes** when comparing RNA-seq data to the genomic DNA sequence.
- ADARs require a double-stranded RNA substrate, typically formed by imperfect intramolecular base-pairing (e.g., between an exon and a complementary intronic sequence, or within inverted repeat elements such as **Alu elements** in humans, which are a major site of extensive A-to-I editing in primates).

**Functional consequences of A-to-I editing:**

1. **Recoding editing**: changes a codon, altering the encoded amino acid. Classic example: the **GluR-B (GRIA2)** glutamate receptor subunit, where editing of a codon in the pore-forming region (a well-known Q/R site) changes glutamine to arginine, altering the receptor's calcium permeability; this editing event is essential for normal neuronal function in mammals.
2. **Splicing regulation**: editing can create or destroy splice sites, or alter intronic elements that influence splice site selection.
3. **miRNA targeting alteration**: editing within 3' UTR miRNA binding sites, or within the miRNA precursor itself, can change which mRNAs are targeted or alter miRNA processing efficiency.
4. **Innate immune regulation**: **ADAR1** editing of endogenous double-stranded RNA (notably arising from inverted Alu repeats) is critical for preventing this self-RNA from being misrecognized as viral dsRNA by the cytosolic sensor **MDA5**; loss of ADAR1 editing activity triggers an aberrant type I interferon response. Mutations in ADAR1 cause **Aicardi-Goutières syndrome**, a type I interferonopathy. [Well-established mechanism from genetic and biochemical studies]

$$\text{Adenosine} \xrightarrow{\text{ADAR, hydrolytic deamination}} \text{Inosine (read as G)}$$

### Diagram: A-to-I Editing and Its Consequences

```mermaid
flowchart TD
    A[Double-stranded RNA region
e.g., exon-intron fold-back or Alu repeat] -->|ADAR1/ADAR2 deaminates A| B[Inosine formed at edited site]
    B --> C[Recoding: altered codon
e.g., GluR-B Q/R site]
    B --> D[Splicing alteration:
new/lost splice site]
    B --> E[miRNA targeting change]
    B --> F[Marks RNA as "self":
prevents MDA5 activation]
    F -->|Loss of ADAR1 function| G[Aberrant interferon response
e.g., Aicardi-Goutieres syndrome]
```

### C-to-U Editing by APOBEC Enzymes

**Key Points**

- **APOBEC1** deaminates a specific cytidine within **apolipoprotein B (APOB) mRNA**, converting a CAA glutamine codon into a UAA stop codon.
- This editing event, which requires the cofactor protein **APOBEC1 complementation factor (A1CF)** as part of an "editosome" complex assembled at a mooring sequence downstream of the edited cytidine, produces a tissue-specific truncated protein: full-length **ApoB100** (unedited, in liver) versus truncated **ApoB48** (edited, in intestine), which have distinct roles in lipid transport and lipoprotein assembly.
- Broader APOBEC/AID family members (e.g., AID, APOBEC3 family) primarily act on DNA (e.g., AID in antibody somatic hypermutation and class-switch recombination; APOBEC3 family in antiviral restriction and, notably, as a major mutational signature source in many cancers), representing DNA-editing rather than RNA-editing activity for those specific family members. [Distinguishing RNA-editing versus DNA-editing family members is important; overlap in nomenclature can cause confusion]

### Guide-RNA-Directed Editing in Trypanosomes

**Key Points**

- In trypanosomatid mitochondria (kinetoplasts), certain mRNAs undergo extensive **uridine insertion and deletion editing**, in some cases converting a large fraction of the mature mRNA sequence relative to the unedited primary transcript.
- Small **guide RNAs (gRNAs)**, encoded separately in the mitochondrial genome, base-pair imperfectly with the pre-edited mRNA and template the sites and number of U insertions/deletions.
- The multiprotein **editosome** complex catalyzes the reaction through a series of endonucleolytic cleavage, U addition/removal (via terminal uridylyl transferase and exouridylylase activities), and RNA ligation steps, proceeding progressively (typically 3' to 5' along the mRNA) as successive gRNAs direct editing of adjacent regions.
- This form of editing is essential for producing translatable, functional mitochondrial mRNAs in these organisms, since many genes are otherwise non-functional (encoding frameshifted or nonsensical sequence) without editing. [Established for trypanosomatid biology; specific details of editosome composition can vary somewhat by species studied]

### Detection and Study of RNA Editing

**Key Points**

| Method | Application |
| --- | --- |
| RNA-seq vs. matched genomic DNA-seq comparison | Identifies candidate editing sites as systematic RNA-DNA sequence mismatches (most reliably A-to-G for ADAR editing) |
| Sanger sequencing of RT-PCR products | Validates specific candidate editing sites at single-site resolution |
| Inosine chemical erasing (ICE-seq) | Chemically distinguishes inosine from guanosine to directly confirm A-to-I editing sites |
| ADAR knockdown/knockout with RNA-seq | Establishes ADAR-dependence of candidate editing sites |
| Long-read sequencing | Assesses combinatorial editing patterns across multiple sites on the same RNA molecule |

### Editing Level Regulation and Variability

**Key Points**

- Editing levels at a given site can vary substantially between tissues, developmental stages, and disease states; ADAR2-mediated editing at the GluR-B Q/R site, for instance, is tightly regulated and nearly complete (~99%) at the mature mRNA level in healthy neurons, and reduced editing at this site has been implicated in some neurodegenerative contexts. [Some causal links between editing dysregulation and disease outcomes remain areas of active investigation — Inference regarding full causal role in specific diseases]
- Global A-to-I editing levels (particularly at Alu-derived sites) are altered in various cancers, and ADAR1 itself has been studied as a potential therapeutic target in some tumor contexts due to its role in suppressing the interferon response. [Speculation/active research area regarding therapeutic translation]

### Example: Interpreting a Candidate Editing Site

**Example**

Comparison of RNA-seq data to matched genomic DNA-seq from the same individual reveals a systematic A-to-G mismatch at a specific transcript position, present in RNA-seq reads but absent from genomic DNA reads, located within a predicted double-stranded RNA structure formed by inverted Alu repeats in the 3' UTR.

**Interpretation:**

- The position, mismatch direction (A-to-G, consistent with inosine being read as G), and dsRNA structural context are all consistent with **ADAR-mediated A-to-I editing**.
- Because this site is in the 3' UTR rather than the coding sequence, likely functional consequences to consider include altered miRNA binding site availability or altered RNA structure affecting stability, rather than a recoding (amino-acid-changing) effect.
- [Inference] Confirming ADAR-dependence would require an orthogonal method, such as ADAR knockdown followed by re-sequencing to confirm loss of the editing signal at this site.

### Next Steps

- **Related Topics**:
  - ADAR1 and innate immune self/non-self RNA discrimination (MDA5 pathway)
  - Aicardi-Goutières syndrome and other type I interferonopathies
  - APOBEC/AID family DNA deamination in immunity and cancer mutagenesis
  - Alu element biology and inverted repeat-driven dsRNA formation
  - Kinetoplastid mitochondrial gene expression and guide RNA biology
  - RNA editing as a potential therapeutic tool (site-directed RNA editing technologies)
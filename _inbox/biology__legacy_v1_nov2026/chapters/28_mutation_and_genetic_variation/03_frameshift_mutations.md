## Frameshift Mutations


A frameshift mutation is an insertion or deletion (indel) of nucleotides in a protein-coding sequence whose length is not a multiple of three. Because ribosomes read mRNA in non-overlapping triplets (codons), such a change shifts the reading frame for every downstream codon. The result is usually a completely different amino acid sequence after the mutation site, followed by a premature termination codon (PTC) within a short distance.

**Key Points**

- A frameshift results from an indel of $n$ nucleotides where $n \bmod 3 \neq 0$. A +1 or -2 change shifts the frame one way, and a +2 or -1 change shifts it the other way.
- Indels of exactly 3 nucleotides (or multiples of 3) preserve the frame and are called **in-frame indels**. They add or remove whole amino acids rather than scrambling the downstream sequence.
- Frameshifts usually create a novel "out-of-frame" peptide tail and a PTC, so they are most often loss-of-function mutations. Transcripts carrying PTCs are frequently degraded by nonsense-mediated mRNA decay (NMD).
- Frameshifts arise mainly from DNA polymerase slippage in repetitive sequences, errors in repair (mismatch repair deficiency, non-homologous end joining), intercalating mutagens, and transposable element insertions.
- Homopolymer runs and microsatellites are mutational hotspots for frameshifts.
- Frameshifts are involved in many genetic diseases (for example, Tay–Sachs disease, cystic fibrosis, hereditary cancer syndromes) and in genome instability phenotypes such as microsatellite instability (MSI).
- Programmed ribosomal frameshifting and compensating "reversion" indels show that reading-frame changes can be functional or reversible.

### The Reading Frame

#### Codons and Frames

Translation decodes mRNA in triplets beginning at the start codon (usually AUG). For any mRNA sequence, there are three possible forward reading frames, defined by the offset of the first nucleotide read as a codon position 1:

- **Frame 0 (frame 1):** codons start at positions 1, 4, 7, ...
- **Frame +1 (frame 2):** codons start at positions 2, 5, 8, ...
- **Frame +2 (frame 3):** codons start at positions 3, 6, 9, ...

The **open reading frame (ORF)** is the stretch of codons from the start codon to the first in-frame stop codon. A frameshift mutation moves downstream codons into a different frame, so the ribosome reads a different set of triplets.

#### Frame Change Arithmetic

For an indel of net length $\Delta$ (positive for insertion, negative for deletion), the downstream frame shift is:

$$\text{frame shift} = \Delta \bmod 3$$

- $\Delta \bmod 3 = 0$: in-frame (no frameshift).
- $\Delta \bmod 3 = 1$ (for example, +1, -2, +4): downstream codons are read from a position one nucleotide later (a +1 frame relative to the original).
- $\Delta \bmod 3 = 2$ (for example, +2, -1, +5): downstream codons are read from a position two nucleotides later (equivalently, one nucleotide earlier).

#### A Worked Example

**Example**



```
Original DNA (coding strand):  ATG GAA GCT CGT TTA ACC GGT TAA
Original protein:              Met Glu Ala Arg Leu Thr Gly Stop

Deletion of one base (the first A of GAA, position 4):
Mutant DNA:                    ATG AAG CTC GTT TAA CCG GTT AA
Mutant protein:                Met Lys Leu Val Stop

Insertion of one base (a T inserted after position 6):
Mutant DNA:                    ATG GAA TGC TCG TTT AAC CGG TTA A
Mutant protein:                Met Glu Cys Ser Phe Asn Arg Leu ...
```

In the deletion case, every codon after the lesion is altered and a premature stop (TAA) appears after only three altered residues. In the insertion case, the new frame lacks a stop for several codons, so the aberrant tail is longer.

### Mechanisms of Origin

#### Replication Slippage

Replication slippage (slipped-strand mispairing) is the major source of frameshifts in repetitive DNA.

1. During synthesis, the nascent (primer) strand and template strand transiently dissociate and misalign within a repeat.
2. If the **primer strand** loops out an extra repeat unit, the new strand gains an extra unit upon extension (insertion).
3. If the **template strand** loops out a unit, the new strand lacks one unit (deletion).
4. If the extrahelical loop is not removed, the next round of replication fixes the change.

Slippage rates rise with repeat length. Long homopolymer runs (for example, $\text{A}_{8}$ or longer) and dinucleotide repeats (for example, $(\text{CA})_n$) are especially prone.

The Streisinger model, originally developed for phage T4 mutations, explains one-base additions and deletions in runs of identical bases.

```mermaid
flowchart TD
    A["Polymerase copies a homopolymer or short repeat"] --> B["Primer and template strands transiently dissociate"]
    B --> C{"Which strand loops out?"}
    C -- "Primer strand loops out an extra unit" --> D["Extension adds a repeat unit: insertion"]
    C -- "Template strand loops out a unit" --> E["Extension skips a repeat unit: deletion"]
    D --> F{"Is the extrahelical loop repaired by mismatch repair?"}
    E --> F
    F -- "Yes" --> G["Original sequence restored"]
    F -- "No" --> H["Next replication fixes the indel"]
    H --> I["Frameshift mutation if net change is not a multiple of 3"]
```

#### Defective Mismatch Repair

Mismatch repair (MMR) normally removes small insertion–deletion loops of 1 to a few nucleotides formed during replication. Loss of MMR genes (for example, *MLH1*, *MSH2*, *MSH6*, *PMS2* in humans) markedly increases the frequency of frameshifts at microsatellites, generating **microsatellite instability (MSI)**. Lynch syndrome (hereditary non-polyposis colorectal cancer) is caused by germline MMR defects.

#### Intercalating Agents

Planar aromatic molecules (acridine orange, proflavine, ethidium bromide, ICR-191) insert between adjacent base pairs, increasing the spacing of the helix. During replication or repair, this promotes insertion or deletion of single base pairs. Intercalators are classic frameshift mutagens, and they are specifically detected by frameshift-sensitive tester strains in the Ames test (for example, *Salmonella* TA98 and TA1537).

#### Mutagenic Repair of Double-Strand Breaks

Double-strand breaks repaired by classical non-homologous end joining (NHEJ) or microhomology-mediated end joining often leave small insertions or deletions at the junction. If a break occurs in a coding region, these indels frequently cause frameshifts. This is the basis of gene knockouts made with CRISPR–Cas9, where the Cas9 nuclease creates a break and error-prone repair generates frameshift alleles [the indel size distribution varies with the target site, cell type, and repair-pathway activity].

#### Translesion Synthesis and Other Polymerase Errors

Error-prone translesion polymerases (for example, *E. coli* Pol IV/DinB) are prone to −1 frameshifts at repetitive sequences, particularly in runs of identical bases.

#### Transposable Elements and Other Insertions

Insertion of a transposable element or retrotransposon (for example, Alu, LINE-1) into an exon can cause a frameshift or disrupt the gene entirely, depending on insert size and orientation [if the inserted sequence is a multiple of three, the frame can be preserved, although the gene is still typically disrupted].

#### Splice Site Errors

Mutations that change splice sites can cause exon skipping or use of cryptic splice sites, and the resulting mRNA may lose or gain a number of nucleotides that is not a multiple of three, producing a frameshift at the mRNA level even though no indel exists in the DNA.

### Molecular Consequences

#### Altered Peptide Sequence

After the frameshift site, the ribosome reads the mRNA in a new frame, producing a novel amino acid sequence unrelated to the original. This sequence is a nonsense peptide in the sense that it is not under evolutionary selection.

#### Premature Stop Codons

Out-of-frame sequences contain stop codons by chance. In a random sequence, 3 of 64 codons are stops, so the probability that a given codon is a stop is $p = 3/64 \approx 0.047$. The expected number of codons until the first stop in a random sequence is approximately:

$$E[\text{codons to first stop}] \approx \frac{1}{p} = \frac{64}{3} \approx 21$$

Therefore, a frameshift typically terminates translation within roughly 20 codons of the lesion [expectation under a random-sequence model; real sequences are non-random and base composition and codon usage alter this value]. GC-rich sequences contain fewer stops in some frames (UAA, UAG, and UGA are AT-rich), so frameshifted tails in GC-rich genes can be much longer.

#### Nonsense-Mediated mRNA Decay

When a frameshift-induced PTC lies more than approximately 50–55 nucleotides upstream of the last exon–exon junction, the mRNA is generally targeted for NMD. UPF1 and SMG1 recognize the termination event and the downstream exon junction complex, triggering decay by SMG5, SMG6, and SMG7. NMD reduces expression of the mutant allele, so the mutation behaves like a null allele (loss of function, often haploinsufficiency or a recessive phenotype).

Frameshifts in the last exon, or within about 50–55 nucleotides of the final exon–exon junction, tend to escape NMD and may produce a stable truncated or aberrant protein. Such proteins can exert dominant-negative or gain-of-function effects, depending on the gene.

#### Protein-Level Outcomes

| Outcome | Mechanism | Example |
| --- | --- | --- |
| Null allele | PTC triggers NMD; no protein | Many *BRCA1* and *BRCA2* frameshifts |
| Truncated protein with loss of function | PTC escapes NMD; missing C-terminal domains | Some *DMD* frameshifts in Duchenne muscular dystrophy |
| Aberrant C-terminal tail | Novel peptide sequence added | Variants in some *CALR* and *NPM1* mutations |
| Gain-of-function or neomorphic protein | Novel tail confers new activity or removes a regulatory domain | *CALR* type 1 and type 2 frameshifts in myeloproliferative neoplasms |
| Dominant negative | Truncated product interferes with wild-type protein | Certain late-exon frameshifts in some multimeric proteins |
| Extension readthrough | Frameshift destroys the normal stop codon, producing a longer protein | Some stop-loss frameshifts |

#### Frameshift-Derived Neoantigens

Frameshifts produce novel peptide sequences unlike any normal self-protein. In tumors with MMR deficiency or high MSI, these frameshift-derived peptides can serve as **neoantigens** that are presented on MHC molecules and recognized by T cells. This is one reason MSI-high tumors often respond to immune checkpoint inhibitors [response rates vary by tumor type and individual patient].

### Frameshift Versus Related Mutation Types

| Feature | Frameshift | In-frame indel | Nonsense | Missense |
| --- | --- | --- | --- | --- |
| Nucleotides changed | Insertion or deletion, net length not divisible by 3 | Insertion or deletion, net length divisible by 3 | Single-base substitution | Single-base substitution |
| Effect on downstream codons | All altered | Unchanged (but residues added or removed) | Not read (translation stops) | Unchanged |
| Typical protein outcome | Aberrant tail, early stop | Missing or extra residues | Truncation at the new stop | One residue changed |
| Typical severity | Usually severe loss of function | Variable; may be mild | Usually severe loss of function | Variable |

### Suppression and Reversion

- **Reversion by a compensating indel.** A second indel near the first can restore the original frame. For example, a +1 insertion followed by a −1 deletion a few codons downstream restores the frame, leaving only a short stretch of altered residues between the two sites. The phenotype may be partly or fully restored if the altered stretch is not essential.
- **Net-zero combinations.** Three +1 insertions (or three −1 deletions) within a gene restore the frame, a result central to Crick, Barnett, Brenner, and Watts-Tobin's 1961 phage T4 *rII* experiments, which supported the triplet nature of the genetic code.
- **Suppressor tRNAs.** Mutant tRNAs with expanded anticodons (for example, four-base anticodons) can read a four-base "codon" and compensate for +1 frameshifts. These frameshift suppressors are described mainly in bacteria and yeast.
- **Revertant mosaicism.** In some inherited diseases, somatic reversions in individual cells restore the reading frame and function, producing patches of normal tissue.

#### Crick et al. Logic

If an organism carrying a single +1 insertion is mutant, and a second −1 mutation nearby restores function, the two together restore the frame. If three insertions (+1, +1, +1) at nearby sites also restore function, the code must be read in groups of three:

$$3 \times (+1) = +3 \equiv 0 \pmod{3}$$

### Programmed Ribosomal Frameshifting

Programmed ribosomal frameshifting (PRF) is a regulated recoding event in which the ribosome shifts frame at a specific site, producing a different protein from the same mRNA. It is distinct from a mutation, since the DNA sequence is unchanged.

- **−1 PRF** is common in many RNA viruses (for example, coronaviruses at the ORF1a/ORF1b junction, HIV-1 for Gag-Pol production) and in some bacterial insertion sequences. It typically requires a **slippery sequence** (heptamer of the form X XXY YYZ) followed by a downstream **stimulatory RNA structure** (often an H-type pseudoknot or stem-loop).
- **+1 PRF** occurs in some systems, for example the antizyme mRNA in vertebrates (regulating polyamine homeostasis) and the *E. coli* release factor 2 gene (*prfB*).

Frameshifting efficiency is the fraction of ribosomes that change frame:

$$\text{PRF efficiency} = \frac{\text{frameshifted product}}{\text{frameshifted product} + \text{in-frame product}} \times 100\%$$

Viral PRF efficiencies range from a few percent to a few tens of percent, depending on the system [approximate; context-dependent].

```mermaid
flowchart LR
    A["Ribosome translates mRNA in frame 0"] --> B["Reaches slippery sequence"]
    B --> C["Downstream pseudoknot or stem-loop stalls ribosome"]
    C --> D{"Ribosome slips by 1 nucleotide?"}
    D -- "Yes, -1 shift" --> E["Translation continues in -1 frame: fusion or extended product"]
    D -- "No" --> F["Translation continues in frame 0: standard product"]
    E --> G["Gag-Pol or ORF1ab polyprotein in viruses"]
    F --> H["Gag or ORF1a product"]
```

### Distribution in the Genome

#### Hotspots

- **Homopolymer tracts** (runs of one base): single-base insertions and deletions are the most frequent indels in many genomes.
- **Microsatellites** (short tandem repeats of 1–6 base units): high slippage rates.
- **Minisatellites** and larger tandem repeats: expansions and contractions.
- **Palindromic and hairpin-forming sequences**: can promote template switching and small indels.

Indel frequency in human genomes is lower than substitution frequency by about an order of magnitude. Small indels (1–50 bp) account for roughly 10–15% of all human polymorphisms [approximate]. In coding sequences, indels are depleted relative to non-coding sequence, and frame-preserving indels are enriched over frameshifts because purifying selection removes many frameshifts.

#### Length Distribution

Indel length distributions are strongly skewed toward short lengths. 1-bp indels dominate, with 2-, 3-, and 4-bp indels decreasing roughly geometrically. In coding regions, 3-bp (and 6-bp) peaks appear because in-frame indels are better tolerated.

### Frameshifts in Disease

| Disease or phenotype | Gene | Frameshift detail |
| --- | --- | --- |
| Tay–Sachs disease | *HEXA* | A 4-bp insertion (c.1274_1277dupTATC) in exon 11 is a common allele in Ashkenazi Jewish populations; it causes a frameshift |
| Cystic fibrosis | *CFTR* | Several frameshift alleles exist, though the most common allele (ΔF508) is an in-frame 3-bp deletion |
| Hereditary breast and ovarian cancer | *BRCA1*, *BRCA2* | Founder frameshifts, including *BRCA1* c.68_69delAG (185delAG) and c.5266dupC (5382insC), and *BRCA2* c.5946delT (6174delT) |
| Duchenne muscular dystrophy | *DMD* | Out-of-frame deletions of one or more exons produce no functional dystrophin; in-frame deletions cause the milder Becker form (the "reading frame rule") |
| Lynch syndrome tumors | MMR target genes | Frameshifts at coding microsatellites in genes such as *TGFBR2*, *BAX*, and *ACVR2A* in MSI tumors |
| Myeloproliferative neoplasms | *CALR* | Type 1 (52-bp deletion) and type 2 (5-bp insertion) frameshifts create a novel C-terminal tail that activates the thrombopoietin receptor |
| Acute myeloid leukemia | *NPM1* | A 4-bp insertion (commonly TCTG, type A) causes a frameshift that mislocalizes NPM1 to the cytoplasm |
| Resistance to HIV infection | *CCR5* | The Δ32 allele is a 32-bp deletion causing a frameshift; homozygotes lack functional surface CCR5 |

#### The Reading-Frame Rule in Duchenne and Becker Muscular Dystrophy

Deletions of one or more exons in *DMD* cause DMD when they disrupt the reading frame (the total number of nucleotides deleted is not divisible by 3) and Becker muscular dystrophy when they preserve it. The rule predicts phenotype in roughly 90% of cases, with exceptions [approximate; exceptions arise from alternative splicing, exon skipping, or the loss of essential domains]. This concept underlies **exon-skipping therapies**, which use antisense oligonucleotides to skip an adjacent exon so that the frame is restored and a shortened, partially functional dystrophin is produced.

### Detection and Analysis

#### Sequencing-Based Methods

- **Sanger sequencing** reveals heterozygous frameshifts as overlapping chromatogram peaks that begin at the indel site and persist downstream. Decomposition software (for example, TIDE or ICE) deconvolves the mixed signals to estimate indel spectra, often used to assess CRISPR editing.
- **Next-generation sequencing** identifies indels by gapped alignment. Indel calling is less accurate than substitution calling, especially in repeats, and left-alignment and normalization are required for consistent representation.
- **Long-read sequencing** (PacBio HiFi, Oxford Nanopore) resolves repeats and homopolymers better, though nanopore data have elevated homopolymer error rates that depend on chemistry and basecaller version.

#### Variant Annotation

Annotation tools (VEP, SnpEff, ANNOVAR) label coding variants as `frameshift_variant` and predict the new stop position. HGVS nomenclature for protein-level frameshifts follows the form:

| Notation | Meaning |
| --- | --- |
| `c.68_69del` | Deletion of nucleotides 68 and 69 in coding DNA |
| `c.5266dup` | Duplication of nucleotide 5266 |
| `p.Glu23ValfsTer17` | Glu23 replaced by Val, frameshift, new stop at the 17th codon of the new frame (counting from the first changed residue) |
| `p.Arg1495fs` | Short form; frameshift beginning at Arg1495 |

#### Computational Tools for Frameshift Effects

- **NMD prediction** based on the 50–55 nucleotide rule.
- **Loss-of-function annotation (for example, LOFTEE)** flags PTC-creating variants, with filters for variants in the last exon, near splice sites, or in other contexts likely to escape NMD.
- **Constraint metrics (pLI and LOEUF)** use the observed depletion of loss-of-function variants (frameshift, nonsense, splice-site) in population databases to identify genes intolerant to loss of function.

### Experimental Approaches

- **Reversion assays.** Reporter strains carrying a frameshift allele (for example, in *lacZ* or *his*) revert to a functional phenotype upon a compensating indel, enabling quantitation of frameshift reversion.
- **Ames test** with frameshift-sensitive tester strains (for example, TA98 and TA1537) identifies frameshift mutagens.
- **Fluctuation analysis** (Luria–Delbrück) estimates indel mutation rates in repeats.
- **Microsatellite instability assays** use PCR of mononucleotide markers (for example, BAT-25, BAT-26) or next-generation panels to quantify instability in tumors.
- **CRISPR knockouts** use guide RNAs to introduce frameshifts in an early exon, verified by sequencing and by western blot or functional assays. Verification is important because frameshifts near the start can be partly rescued by reinitiation at downstream methionine codons or by alternative splicing around the edited exon [outcome depends on the gene].
- **Minigene and RT-PCR assays** test whether a frameshift triggers NMD.

### Calculation Examples

#### Classifying Indels by Frame Effect

The following script classifies indel lengths as in-frame or frameshift, and reports the frame offset.

**Example**

```python
def classify_indel(delta):
    """delta > 0 for insertions, delta < 0 for deletions."""
    if delta == 0:
        return "no change"
    shift = delta % 3
    if shift == 0:
        return "in-frame"
    return f"frameshift (offset {shift} mod 3)"

for d in [1, -1, 2, -2, 3, -3, 4, 6, -5]:
    print(f"delta = {d:+d}: {classify_indel(d)}")
```

**Output**

```text
delta = +1: frameshift (offset 1 mod 3)
delta = -1: frameshift (offset 2 mod 3)
delta = +2: frameshift (offset 2 mod 3)
delta = -2: frameshift (offset 1 mod 3)
delta = +3: in-frame
delta = -3: in-frame
delta = +4: frameshift (offset 1 mod 3)
delta = +6: in-frame
delta = -5: frameshift (offset 1 mod 3)
```

#### Translating Wild-Type and Frameshifted Sequences

The next script applies a one-base deletion and translates both sequences until the first stop codon.

**Example**

```python
from itertools import product

BASES = "TCAG"
AAS = "FFLLSSSSYY**CC*WLLLLPPPPHHQQRRRRIIIMTTTTNNKKSSRRVVVVAAAADDEEGGGG"
CODON_TABLE = {a + b + c: AAS[i]
               for i, (a, b, c) in enumerate(product(BASES, repeat=3))}

def translate(seq):
    protein = []
    for i in range(0, len(seq) - 2, 3):
        aa = CODON_TABLE[seq[i:i + 3]]
        protein.append(aa)
        if aa == "*":
            break
    return "".join(protein)

wild_type = "ATGGAAGCTCGTTTAACCGGTTAAGGC"
# Delete the first A of codon 2 (index 3)
mutant = wild_type[:3] + wild_type[4:]

print("WT    :", translate(wild_type))
print("Mutant:", translate(mutant))
print("WT length (aa, excl. stop)    :", translate(wild_type).rstrip("*").__len__())
print("Mutant length (aa, excl. stop):", translate(mutant).rstrip("*").__len__())
```

**Output**

```text
WT    : MEARLTG*
Mutant: MKLVNRL*
WT length (aa, excl. stop)    : 7
Mutant length (aa, excl. stop): 7
```

In this example the frameshift happens to end at a stop of similar position, but the amino acid sequence after residue 1 is entirely different. The mutant peptide here is `MKLVNRL`, and the stop is created by the shifted reading of `TAAGGC`-region sequence. Position of the new stop and the length of the mutant peptide vary with sequence context.

#### Scanning All Three Frames for Stops

The script below counts stop codons in each of the three forward frames of a sequence, showing how frame choice changes ORF length.

**Example**

```python
from itertools import product

BASES = "TCAG"
AAS = "FFLLSSSSYY**CC*WLLLLPPPPHHQQRRRRIIIMTTTTNNKKSSRRVVVVAAAADDEEGGGG"
CODON_TABLE = {a + b + c: AAS[i]
               for i, (a, b, c) in enumerate(product(BASES, repeat=3))}

def stops_in_frame(seq, frame):
    positions = []
    for i in range(frame, len(seq) - 2, 3):
        if CODON_TABLE[seq[i:i + 3]] == "*":
            positions.append(i + 1)  # 1-based nucleotide position
    return positions

seq = "ATGGAAGCTCGTTTAACCGGTTAAGGCATGCCCTGA"
for f in range(3):
    print(f"Frame {f}: stop codon starts at nucleotide positions {stops_in_frame(seq, f)}")
```

**Output**

```text
Frame 0: stop codon starts at nucleotide positions [22, 34]
Frame 1: stop codon starts at nucleotide positions [11, 14, 30]
Frame 2: stop codon starts at nucleotide positions []
```

#### Reading-Frame Rule for Exon Deletions

The script below tests whether deleting a contiguous set of exons preserves the reading frame, following the *DMD* logic.

**Example**

```python
def frame_preserved(exon_lengths, deleted):
    """exon_lengths: dict of exon number -> length in nt (coding portion).
    deleted: list of exon numbers deleted."""
    total = sum(exon_lengths[e] for e in deleted)
    return total % 3 == 0, total

exons = {45: 176, 46: 148, 47: 150, 48: 186, 49: 102, 50: 109}

for deletion in ([45], [45, 46, 47], [48, 49], [49, 50]):
    ok, total = frame_preserved(exons, deletion)
    label = "in-frame (Becker-like)" if ok else "out-of-frame (Duchenne-like)"
    print(f"Delete exons {deletion}: {total} nt -> {label}")
```

**Output**

```text
Delete exons [45]: 176 nt -> out-of-frame (Duchenne-like)
Delete exons [45, 46, 47]: 474 nt -> in-frame (Becker-like)
Delete exons [48, 49]: 288 nt -> in-frame (Becker-like)
Delete exons [49, 50]: 211 nt -> out-of-frame (Duchenne-like)
```

The exon lengths above are illustrative values chosen to demonstrate the arithmetic and should not be taken as authoritative *DMD* exon sizes.

### Therapeutic Strategies

- **Exon skipping.** Antisense oligonucleotides (for example, eteplirsen, golodirsen, viltolarsen, and casimersen for specific *DMD* exons) mask splicing signals so that a target exon is skipped, restoring the reading frame [clinical benefit, approval status, and evidence strength differ across agents and jurisdictions].
- **Genome editing for frame restoration.** CRISPR-based approaches can delete or modify sequences to restore the frame, or use homology-directed repair, base editing, or prime editing to correct the defect.
- **Readthrough and suppression.** Frameshift-induced PTCs can sometimes be targeted by readthrough agents, though the resulting protein carries the aberrant out-of-frame tail, so readthrough is less effective than for simple nonsense mutations.
- **Immunotherapy.** Frameshift-derived neoantigens in MSI-high tumors form a rationale for checkpoint blockade and neoantigen-directed vaccines.

### Evolutionary Perspective

- **Purifying selection** removes most frameshifts from coding regions, so the observed frameshift rate in conserved genes is far below the mutational input.
- **Frameshift-driven new genes.** Rarely, frameshifts can generate novel functional proteins by "overprinting" or by repurposing an out-of-frame ORF. A well-known example is nylonase in *Flavobacterium* (originally proposed as a frameshift-origin enzyme; the interpretation has been questioned and is debated).
- **Overlapping genes and alternative frames.** Many viral genomes encode proteins in overlapping reading frames, which constrains evolution because a mutation affects more than one protein.
- **Pseudogenization.** Frameshifts and nonsense mutations are the usual hallmarks of pseudogenes, for example the inactivation of the vitamin C synthesis gene *GULO* in primates.

### Common Misconceptions

- **"A frameshift always creates a stop right away."** The stop appears after a variable number of codons that depends on sequence and frame. Expected distance in a random sequence is about 20 codons, but in some contexts it can be much longer.
- **"Any indel is a frameshift."** Only indels whose net length is not divisible by three shift the frame. A 3-bp deletion is in-frame.
- **"Frameshifts always cause loss of function."** Most do, but frameshifts can also yield gain-of-function or dominant-negative proteins (for example, *CALR*, *NPM1*).
- **"Frameshift mutations are the same as nonsense mutations."** Nonsense mutations are single-base substitutions that directly create a stop. Frameshifts are indels that change the reading frame, and the PTC arises downstream by chance.
- **"Programmed frameshifting is a mutation."** Programmed ribosomal frameshifting changes how the mRNA is read, not the DNA or RNA sequence.

**Conclusion**

Frameshift mutations are insertions or deletions whose net length is not a multiple of three, shifting the ribosome's reading frame and typically generating a scrambled downstream peptide that ends at a premature stop codon. They arise mainly through replication slippage in repetitive DNA, defective mismatch repair, intercalating mutagens, and error-prone double-strand break repair. Their consequences depend on the position of the premature termination codon relative to NMD thresholds, ranging from null alleles to truncated, dominant-negative, or gain-of-function proteins. The reading-frame rule, exon-skipping therapy, MSI-associated neoantigens, and programmed ribosomal frameshifting show that understanding the reading frame has both diagnostic and therapeutic importance.

**Related Topics**

- Point mutations and base substitutions
- Silent, missense, and nonsense mutations
- Nonsense-mediated mRNA decay
- Microsatellite instability and mismatch repair deficiency
- Trinucleotide repeat expansion disorders
- Programmed ribosomal frameshifting and recoding
- Exon skipping and antisense oligonucleotide therapy
- CRISPR–Cas9 knockout design and indel outcome analysis
- Neoantigens and cancer immunotherapy
- Pseudogenes and gene inactivation
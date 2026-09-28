## Prokaryotic Translation Initiation


### Overview

Translation initiation is the rate-limiting and most highly regulated stage of protein synthesis. In bacteria, initiation is a streamlined process relative to eukaryotes, relying on direct RNA-RNA base-pairing to position the ribosome at the correct start codon rather than a scanning mechanism. It requires three initiation factors (IF1, IF2, IF3), the 30S and 50S ribosomal subunits, mRNA, and initiator fMet-tRNA^fMet, culminating in assembly of a translation-competent 70S initiation complex.

### Key Components

**Key Points**

- **30S ribosomal subunit**: Binds mRNA and initiator tRNA prior to large subunit joining
- **Initiator tRNA**: A specialized tRNA, distinct from elongator tRNA^Met, charged with **N-formylmethionine (fMet)**
- **Shine-Dalgarno (SD) sequence**: A purine-rich mRNA element upstream of the start codon that base-pairs with 16S rRNA
- **Initiation factors IF1, IF2, IF3**: Each with distinct, non-redundant roles in complex assembly and fidelity

### N-Formylmethionine and the Initiator tRNA

Unlike eukaryotic translation, bacterial protein synthesis always begins with a modified methionine residue.

- The initiator tRNA (tRNA^fMet) is first aminoacylated with methionine by methionyl-tRNA synthetase (MetRS), identical to the charging of elongator tRNA^Met
- A separate enzyme, **methionyl-tRNA formyltransferase**, then transfers a formyl group from N10-formyltetrahydrofolate to the amino group of Met-tRNA^fMet, generating fMet-tRNA^fMet
- The formyl group blocks the free α-amino group, preventing this tRNA from participating in peptide elongation as an internal residue and restricting it to the P site during initiation
- The N-terminal formyl-methionine (and often the methionine itself) is frequently removed post-translationally by **deformylase** and **methionine aminopeptidase**

$$\text{Met} + \text{tRNA}^{\text{fMet}} \xrightarrow{\text{MetRS}} \text{Met-tRNA}^{\text{fMet}} \xrightarrow{\text{Transformylase}} \text{fMet-tRNA}^{\text{fMet}}$$

### The Shine-Dalgarno Sequence

Identified by John Shine and Lynn Dalgarno, this is the principal mechanism by which bacterial ribosomes locate the correct start codon without scanning.

- Consensus sequence: **5'-AGGAGG-3'**, typically located 5–10 nucleotides upstream of the AUG start codon
- Base-pairs directly with the complementary **anti-Shine-Dalgarno sequence** (3'-UCCUCC-5') at the 3' end of 16S rRNA
- Strength and spacing of SD-antiSD pairing influences translation initiation efficiency — well-positioned, strongly complementary SD sequences generally support more efficient initiation, though optimal spacing can vary
- This mechanism allows bacterial mRNAs to be **polycistronic**: internal SD sequences upstream of downstream ORFs enable ribosomes to reinitiate translation at internal start codons within the same transcript, without requiring 5' cap-dependent scanning

```mermaid
flowchart TD
    A["mRNA: 5'-...AGGAGG-N7-AUG...-3'"] --> B[Shine-Dalgarno sequence]
    B --> C[Base-pairs with anti-SD<br/>sequence on 16S rRNA]
    C --> D[Positions 30S subunit<br/>at correct start codon]
    D --> E[AUG placed in P site]
```

### Step-by-Step Assembly of the 30S Preinitiation Complex

1. **IF3 binds the free 30S subunit**, preventing premature association with the 50S subunit and helping to dissociate any residual 70S ribosomes from prior rounds of translation
2. **IF1 binds the A site** of the 30S subunit, sterically blocking premature aminoacyl-tRNA or fMet-tRNA^fMet binding at that site and enhancing IF3's proofreading function
3. **mRNA binds the 30S subunit**, positioned via Shine-Dalgarno:anti-SD pairing
4. **IF2 (a GTPase), bound to GTP, delivers fMet-tRNA^fMet** to the P site, where it base-pairs with the AUG start codon
5. Formation of the **30S initiation complex** (30S + mRNA + fMet-tRNA^fMet + IF1 + IF2•GTP + IF3)

### Role of Each Initiation Factor

| Factor | Function |
| --- | --- |
| IF1 | Blocks the A site during initiation; enhances fidelity; promotes IF3 dissociation timing |
| IF2 | GTPase; selects and delivers fMet-tRNA^fMet specifically to the P site; GTP hydrolysis triggers factor release after subunit joining |
| IF3 | Prevents premature 50S joining; proofreads correct codon-anticodon pairing at the P site; dissociates 70S ribosomes post-termination for recycling |

### 50S Subunit Joining and 70S Initiation Complex Formation

- **IF3 dissociates** from the 30S preinitiation complex once correct codon-anticodon pairing (AUG:fMet-tRNA^fMet anticodon) is verified, permitting 50S subunit joining
- **IF2-GTP hydrolysis** (stimulated by ribosomal association) triggers conformational changes leading to release of **IF1 and IF2-GDP**
- The resulting **70S initiation complex** has fMet-tRNA^fMet correctly positioned in the P site, with an empty A site ready to accept the first elongator aminoacyl-tRNA delivered by EF-Tu

```mermaid
flowchart LR
    A[30S + IF1 + IF3] --> B[mRNA binds via<br/>SD:anti-SD pairing]
    B --> C[IF2-GTP delivers<br/>fMet-tRNA to P site]
    C --> D[30S Initiation Complex]
    D --> E[IF3 dissociates]
    E --> F[50S subunit joins]
    F --> G[IF2 GTP hydrolysis]
    G --> H[IF1, IF2-GDP released]
    H --> I[70S Initiation Complex<br/>ready for elongation]
```

### Alternative and Non-Canonical Start Codons

While AUG is the predominant start codon, bacterial ribosomes can also initiate, generally less efficiently, at:

- **GUG** (~14% of *E. coli* genes)
- **UUG** (~3% of *E. coli* genes)
- Rarely, AUU and other near-cognate codons in specific contexts

In each case, initiator fMet-tRNA^fMet is still incorporated as the first residue (via wobble-like pairing at the initiation site), regardless of which start codon is used — the identity of the amino acid at the N-terminus is determined by the initiator tRNA identity, not literal codon-anticodon Watson-Crick matching at the third position.

### Regulation of Initiation Efficiency

Because initiation is rate-limiting, bacteria regulate translation substantially at this stage:

- **mRNA secondary structure**: Stem-loops occluding the SD sequence or start codon reduce ribosome access; can be relieved by trans-acting factors or temperature-dependent RNA thermometers
- **Riboswitches**: Metabolite-binding mRNA elements in the 5' UTR that alter secondary structure to expose or occlude the SD sequence in response to ligand concentration
- **Small regulatory RNAs (sRNAs)**: Base-pair with the 5' UTR (often with Hfq chaperone assistance) to block or expose the SD sequence, modulating initiation efficiency
- **Translational coupling**: In polycistronic operons, translation of an upstream cistron can influence ribosome accessibility to the downstream cistron's SD sequence, coordinating stoichiometric expression of operon-encoded proteins

**[Inference]** The magnitude of translational coupling effects across natural operons varies considerably by SD sequence strength and intercistronic spacing, and the general principle is well established even though quantitative coupling strength is not uniformly characterized for every known operon.

### Comparison Preview: Prokaryotic vs. Eukaryotic Initiation

| Feature | Prokaryotic | Eukaryotic (for contrast) |
| --- | --- | --- |
| Start codon recognition | Shine-Dalgarno base-pairing | 5' cap-dependent scanning |
| Initiator tRNA charge | fMet-tRNA^fMet | Met-tRNA_i (unformylated) |
| Number of initiation factors | 3 (IF1, IF2, IF3) | 12+ (eIF1, eIF1A, eIF2, eIF3, eIF4 family, eIF5, eIF5B, etc.) |
| mRNA structure | Often polycistronic | Monocistronic (typically) |

### Related Topics

- Eukaryotic translation initiation and the cap-dependent scanning model
- Riboswitch structure and metabolite-sensing mechanisms
- Translational coupling in bacterial operons
- Elongation cycle mechanics (EF-Tu, EF-G, GTP hydrolysis proofreading)
- Termination and ribosome recycling (RF1, RF2, RF3, RRF)
- Small RNA-mediated post-transcriptional regulation (Hfq-dependent sRNAs)
- IRES-mediated and non-canonical eukaryotic initiation mechanisms
## Frameshifting and Recoding


### Overview

Recoding refers to programmed deviations from standard translational decoding rules, in which the ribosome is directed by specific mRNA signals to alter its normal reading behavior — shifting reading frame, reading through a stop codon, or incorporating a non-standard amino acid. Unlike accidental translational errors, recoding events are genetically programmed, evolutionarily conserved, and serve regulatory or genome-compacting functions across viruses, bacteria, and eukaryotes.

### Categories of Recoding

**Key Points**

- **Programmed ribosomal frameshifting (PRF)**: The ribosome shifts reading frame by +1 or −1 nucleotide at a defined site
- **Stop codon readthrough**: A near-cognate tRNA or specialized tRNA outcompetes release factor binding at a stop codon, continuing translation into the 3' UTR
- **Codon redefinition**: A sense or stop codon is reassigned to incorporate a non-standard amino acid (selenocysteine, pyrrolysine)
- **Ribosomal bypassing (hopping)**: The ribosome skips a stretch of mRNA entirely, resuming translation downstream

```mermaid
flowchart TD
    A[Recoding Events] --> B[Programmed Frameshifting]
    A --> C[Stop Codon Readthrough]
    A --> D[Codon Redefinition]
    A --> E[Ribosomal Bypassing]
    B --> F[-1 PRF: slippery sequence<br/>+ stimulatory structure]
    B --> G[+1 PRF: rare codon<br/>+ pausing signal]
    D --> H[Selenocysteine at UGA]
    D --> I[Pyrrolysine at UAG]
```

### −1 Programmed Ribosomal Frameshifting (−1 PRF)

The best-characterized and most widespread form of recoding, in which the ribosome shifts one nucleotide in the 5' direction (backward) relative to the original reading frame, at a precisely defined site.

#### Required cis-Acting Elements

1. **Slippery sequence**: A heptanucleotide motif of the general form X-XXY-YYZ (using the 0-frame reading), most commonly conforming to patterns like U-UUA-AAC, where re-pairing of the P-site and A-site tRNAs in the −1 frame remains largely compatible with wobble rules
2. **Spacer region**: A short (typically 5–9 nucleotide) linker sequence between the slippery sequence and the downstream stimulatory structure
3. **Stimulatory RNA structure**: Usually an **mRNA pseudoknot** or, in some cases, a simple stem-loop, positioned to physically impede ribosome translocation and increase the dwell time needed for frameshifting to occur

#### Mechanism

$$\text{Ribosome stalls at pseudoknot} \rightarrow \text{P-site and A-site tRNAs slip} -1 \text{ nucleotide} \rightarrow \text{Re-pairing in new frame} \rightarrow \text{Translation continues in} -1 \text{ frame}$$

The stalled ribosome experiences torsional strain from the downstream pseudoknot, which favors simultaneous slippage of both P-site and A-site tRNAs by one nucleotide in the 5' direction. Because the tRNA anticodons can often still form at least two correct Watson-Crick pairs with the new (−1 frame) codon (via wobble tolerance at the third position), the slipped pairing remains stable enough to permit continued elongation in the new frame.

**Example — HIV-1 Gag-Pol Frameshifting**

HIV-1 and many other retroviruses use −1 PRF to control the ratio of structural (Gag) to enzymatic (Gag-Pol, containing reverse transcriptase and integrase) proteins from a single mRNA:

$$\text{Gag ORF} \xrightarrow{\sim 5-10\% \text{ frameshift efficiency}} \text{Gag-Pol fusion protein}$$

Only a small, tightly regulated fraction of ribosomes (typically 5–10% in HIV-1) undergo the frameshift; the remainder terminate normally at the Gag stop codon. This ratio is critical for proper virion assembly — experimentally altering frameshift efficiency significantly impairs viral infectivity, making −1 PRF a target of antiviral drug development interest.

### +1 Programmed Ribosomal Frameshifting

Less common than −1 PRF, +1 frameshifting involves the ribosome shifting one nucleotide forward (in the 3' direction).

- Often triggered by a combination of a **hungry codon** (a rare codon corresponding to a low-abundance tRNA, causing ribosomal pausing) followed by a nearby stimulatory element
- **Example**: The yeast *Ty1* retrotransposon uses +1 PRF to produce a Gag-Pol fusion protein, analogous in purpose to retroviral −1 PRF systems but using the opposite shift direction
- **Example**: The bacterial gene *prfB*, encoding release factor 2 (RF2) itself, uses +1 PRF as an autoregulatory mechanism — when RF2 is abundant, efficient termination at RF2's own internal stop codon limits full-length RF2 production; when RF2 is scarce, ribosomes stall and are more likely to frameshift, bypassing the stop codon and producing more full-length RF2, creating an elegant negative feedback loop

### Stop Codon Readthrough

Rather than shifting frame, some recoding events involve a near-cognate or specialized tRNA outcompeting release factor binding at a stop codon, allowing translation to continue into the 3' UTR until a subsequent, "true" stop codon is reached.

- Requires a **weak stop codon context** — factors including the specific stop codon identity (UGA is generally the "leakiest"), the identity of the nucleotide immediately 3' of the stop codon, and surrounding mRNA structural elements
- **Example — Tobacco Mosaic Virus**: Readthrough of a UAG stop codon produces an extended viral replicase protein containing additional functional domains not present in the shorter, non-readthrough product
- **Example — Mammalian VEGFA and other cellular transcripts**: A subset of cellular genes have been shown to undergo regulated stop codon readthrough, producing C-terminally extended protein isoforms with additional functional domains or altered localization signals

**[Unverified]** The full extent and physiological significance of stop codon readthrough across the mammalian transcriptome is still being characterized via ribosome profiling and mass spectrometry approaches, and estimates of how many genes undergo functionally significant readthrough vary across studies and detection methods.

### Codon Redefinition: Selenocysteine and Pyrrolysine

Distinct from readthrough in that these events involve genuinely programmed reassignment of a stop codon's meaning at specific mRNA locations, using dedicated aminoacylation and elongation machinery, rather than a leaky competition between near-cognate tRNA and release factor.

| Amino Acid | Codon Redefined | Required cis-Element | Dedicated Machinery |
| --- | --- | --- | --- |
| Selenocysteine (Sec) | UGA | SECIS element (3' UTR in eukaryotes; downstream in bacteria) | tRNA^Sec, SelB/eEFSec, SECIS-binding protein |
| Pyrrolysine (Pyl) | UAG | PYLIS-like element (less universally characterized) | tRNA^Pyl, dedicated PylRS synthetase |

The **SECIS (Selenocysteine Insertion Sequence) element**, a specific stem-loop structure, is essential: without it, UGA functions as a normal stop codon at that position. This context-dependence — the same UGA codon meaning "stop" at most locations but "selenocysteine" at SECIS-associated locations within the same transcript — exemplifies how recoding operates at the level of specific mRNA context rather than universal codon reassignment.

### Ribosomal Bypassing (Hopping)

The most structurally unusual recoding event, in which the ribosome physically dissociates its peptidyl-tRNA from the mRNA at a "takeoff" codon, translocates along or scans past a stretch of intervening mRNA sequence without translating it, and resumes translation at a "landing" codon downstream.

- **Example**: Bacteriophage T4 gene *60* mRNA contains a 50-nucleotide bypassed sequence between the takeoff and landing sites; the peptidyl-tRNA remains associated with the ribosome throughout the bypass, and specific matching of takeoff/landing codon identity, along with a stimulatory stem-loop, guides successful re-engagement
- This remains one of the rarest and most mechanistically distinct recoding phenomena characterized, largely confined to specific bacteriophage systems

### Recoding Signal Comparison

```mermaid
flowchart LR
    A["-1 PRF: Slippery sequence<br/>+ spacer + pseudoknot"] --> B[Frame shifts backward 1 nt]
    C["+1 PRF: Hungry codon<br/>+ stimulatory signal"] --> D[Frame shifts forward 1 nt]
    E["Readthrough: Weak stop context<br/>+ favorable 3' nucleotide"] --> F[Near-cognate tRNA<br/>outcompetes release factor]
    G["Sec/Pyl redefinition: SECIS/PYLIS<br/>element + dedicated tRNA"] --> H[Stop codon reassigned<br/>to amino acid]
```

### Biological and Evolutionary Significance

- **Genome compaction**: Overlapping reading frames accessed via frameshifting allow viruses with small genomes to encode multiple distinct proteins from a single nucleotide stretch
- **Stoichiometric regulation**: Controlling frameshift or readthrough efficiency precisely tunes the ratio of two protein products from one transcript (e.g., retroviral Gag:Gag-Pol ratios), which is often essential for proper particle assembly or enzymatic function
- **Autoregulatory feedback**: As in bacterial *prfB*, recoding efficiency itself can respond to the cellular concentration of the protein being produced, creating self-limiting feedback loops
- **Antiviral drug targets**: Because efficient viral replication in several systems (notably retroviruses and coronaviruses) depends on tightly controlled −1 PRF efficiency, small molecules that alter frameshifting rates are of active interest as a distinct antiviral strategy

### Related Topics

- Genetic code properties and standard triplet decoding rules
- Selenocysteine and pyrrolysine biosynthesis and dedicated tRNA charging
- Retroviral gene expression strategies (HIV-1 Gag/Gag-Pol regulation)
- RNA pseudoknot structure and function
- Ribosome stalling and collision sensing in quality control pathways
- Antiviral drug development targeting programmed ribosomal frameshifting
- Wobble hypothesis and near-cognate tRNA competition dynamics
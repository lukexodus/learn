## Trp Operon and Attenuation

### Overview

The *trp* operon controls tryptophan biosynthesis in *E. coli* and serves as the classic model of a repressible operon. Unlike the *lac* operon, it employs two sequential layers of negative control: repressor-mediated transcriptional initiation control, and a second, prokaryote-specific mechanism called **attenuation** that fine-tunes transcription elongation based on real-time translational conditions. Together these layers allow graded, highly sensitive matching of biosynthetic enzyme output to intracellular tryptophan levels.

**Key Points**

- The *trp* operon is ON by default; TrpR repressor is inactive alone and requires tryptophan itself as a corepressor to bind the operator
- Attenuation acts downstream of repressor control, terminating transcription prematurely within a leader sequence when tryptophan is abundant
- Attenuation exploits coupled transcription-translation, using ribosome position on the nascent leader mRNA to control formation of alternative RNA secondary structures
- The two mechanisms provide roughly multiplicative combined repression, extending the dynamic range of regulation beyond what either mechanism alone could achieve

---

### Structural Genes and Operon Organization

| Gene | Enzyme Function |
| --- | --- |
| *trpE* | Anthranilate synthase component I |
| *trpD* | Anthranilate synthase component II / phosphoribosyltransferase |
| *trpC* | Indole-3-glycerol phosphate synthase / PRA isomerase |
| *trpB* | Tryptophan synthase β subunit |
| *trpA* | Tryptophan synthase α subunit |

These five genes are transcribed as a single polycistronic mRNA from one promoter, encoding the enzymes of the tryptophan biosynthetic pathway in sequence.

---

### Layer 1: Repressor-Mediated Control

1. The *trpR* gene (located elsewhere on the chromosome, not part of the operon) is constitutively expressed at a low level, producing an **aporepressor** — inactive alone, unable to bind the operator
2. When intracellular tryptophan is abundant, tryptophan binds the aporepressor as a **corepressor**, inducing a conformational change that activates its DNA-binding capability
3. The activated TrpR-tryptophan complex binds the operator (overlapping the promoter), blocking RNA polymerase from initiating transcription
4. When tryptophan is scarce, the corepressor dissociates, TrpR reverts to its inactive conformation, and transcription initiation resumes

This produces roughly a 70-fold range of repression on its own — but attenuation extends this further.

---

### Layer 2: Attenuation

Attenuation acts on the small fraction of transcripts that escape repressor control (or occurs during the interval before repressor fully engages), fine-tuning elongation past the leader region.

#### The Leader Sequence

Between the promoter/operator and the first structural gene (*trpE*) lies a ~162-nucleotide **leader sequence** containing:

- A short **leader peptide** open reading frame (*trpL*) containing two consecutive **tryptophan codons** (UGG-UGG) — an unusually high concentration of Trp codons, since tryptophan is normally a rare amino acid in proteins
- Four RNA segments (numbered 1, 2, 3, 4) capable of forming two alternative sets of secondary structure hairpins depending on ribosome position:
  - Segments 1:2 pairing → **pause structure** (transient)
  - Segments 2:3 pairing → **antiterminator** hairpin
  - Segments 3:4 pairing → **terminator** hairpin (a classic intrinsic/Rho-independent terminator, followed by a U-rich sequence)

#### Mechanism: High Tryptophan (Transcription Terminates)

1. RNA polymerase begins transcribing the leader sequence; a ribosome loads onto the nascent leader mRNA almost immediately (coupled transcription-translation)
2. Because charged tRNA<sup>Trp</sup> is abundant, the ribosome translates through the leader peptide's two Trp codons rapidly and without stalling, continuing to a stop codon within region 2
3. The ribosome's position over region 2 physically prevents region 2 from pairing with region 3
4. Region 3 is therefore free to pair with region 4, forming the **3:4 terminator hairpin**
5. This hairpin, followed by the U-rich sequence, causes RNA polymerase to terminate transcription prematurely, before reaching the structural genes

#### Mechanism: Low Tryptophan (Transcription Continues)

1. Charged tRNA<sup>Trp</sup> is scarce, so the ribosome **stalls** at the tandem Trp codons within region 1
2. The stalled ribosome physically covers region 1, leaving region 2 exposed and free to pair with region 3, forming the **2:3 antiterminator hairpin**
3. Because region 3 is now sequestered in the 2:3 structure, it is unavailable to form the 3:4 terminator hairpin
4. Without the terminator hairpin, RNA polymerase reads through the attenuator into the structural genes, and the full-length *trpEDCBA* mRNA is produced

```mermaid
flowchart TD
    A[RNA polymerase transcribes leader region] --> B{Ribosome translating leader peptide}
    B -->|Trp abundant: no stall| C[Ribosome covers region 2]
    C --> D[Region 3:4 terminator hairpin forms]
    D --> E[Transcription terminates - operon OFF]
    B -->|Trp scarce: ribosome stalls at Trp codons| F[Region 1 covered, region 2 exposed]
    F --> G[Region 2:3 antiterminator hairpin forms]
    G --> H[Region 3 unavailable for terminator]
    H --> I[Transcription proceeds into structural genes]
```

---

### Attenuator Secondary Structures (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" font-family="Arial, sans-serif">
<text x="390" y="25" text-anchor="middle" font-size="16" font-weight="bold">trp Leader Attenuation Mechanism (svg_diagram)</text>


<text x="190" y="55" text-anchor="middle" font-size="13" font-weight="bold">High Tryptophan</text>

<rect x="40" y="70" width="300" height="20" fill="`#cde3f7`" stroke="`#2b6ca3`" />

<text x="190" y="85" text-anchor="middle" font-size="9">Leader mRNA (regions 1-2-3-4)</text>

<circle cx="110" cy="115" r="12" fill="#d7f0d7" stroke="#2f8a3e" />
<text x="110" y="119" text-anchor="middle" font-size="8">Ribo</text>
<text x="110" y="140" text-anchor="middle" font-size="8">covers region 2</text>
<line x1="110" y1="90" x2="110" y2="103" stroke="#2f8a3e" stroke-width="1" marker-end="url(#a5)" />
<path d="M 250 100 Q 280 70 310 100" fill="none" stroke="#b53030" stroke-width="2" />
<text x="280" y="65" text-anchor="middle" font-size="9" fill="#b53030">3:4 terminator hairpin</text>
<rect x="150" y="180" width="120" height="25" fill="#fbe4e4" stroke="#b53030" stroke-width="1.5" />
<text x="210" y="197" text-anchor="middle" font-size="10">Termination — OFF</text>
<line x1="190" y1="90" x2="210" y2="180" stroke="#888" stroke-width="1" stroke-dasharray="2,2" />


<text x="590" y="55" text-anchor="middle" font-size="13" font-weight="bold">Low Tryptophan</text>

<rect x="440" y="70" width="300" height="20" fill="`#cde3f7`" stroke="`#2b6ca3`" />

<text x="590" y="85" text-anchor="middle" font-size="9">Leader mRNA (regions 1-2-3-4)</text>

<circle cx="470" cy="115" r="12" fill="#fdf1d8" stroke="#b5821a" />
<text x="470" y="119" text-anchor="middle" font-size="8">Ribo</text>
<text x="470" y="140" text-anchor="middle" font-size="7">stalled at Trp codons</text>
<line x1="470" y1="90" x2="470" y2="103" stroke="#b5821a" stroke-width="1" marker-end="url(#a5)" />
<path d="M 560 100 Q 590 70 620 100" fill="none" stroke="#2f8a3e" stroke-width="2" />
<text x="590" y="65" text-anchor="middle" font-size="9" fill="#2f8a3e">2:3 antiterminator hairpin</text>
<rect x="530" y="180" width="150" height="25" fill="#d7f0d7" stroke="#2f8a3e" stroke-width="1.5" />
<text x="605" y="197" text-anchor="middle" font-size="10">Readthrough — ON</text>
<line x1="590" y1="90" x2="605" y2="180" stroke="#888" stroke-width="1" stroke-dasharray="2,2" />

<text x="390" y="260" text-anchor="middle" font-size="10" fill="#555">Ribosome position on the leader peptide ORF determines which mutually exclusive hairpin forms</text>

</svg>

---

### Combined Effect of Both Layers

**Example**

| Tryptophan level | TrpR repressor | Attenuation | Net transcription |
| --- | --- | --- | --- |
| High | Active — blocks initiation | Terminator forms — blocks elongation of escaped transcripts | Strongly OFF (multiplicative repression) |
| Intermediate | Partially active | Partial readthrough | Intermediate, graded output |
| Low/absent | Inactive — transcription initiates freely | Antiterminator forms — full readthrough | Strongly ON |

[Inference] The reported combined repression range (often cited as roughly 600-fold across both mechanisms in standard references) reflects classic strain- and condition-specific measurements rather than a fixed universal constant, and exact fold-repression figures can vary across experimental systems.

---

### Why Attenuation Requires Prokaryotic Physiology

Attenuation is mechanistically impossible in eukaryotes under normal conditions because:

- Eukaryotic transcription (nucleus) and translation (cytoplasm) are spatially and temporally separated by the nuclear envelope
- Eukaryotic mRNAs undergo processing (splicing, capping, polyadenylation) before translation, eliminating any coupling between the position of RNA polymerase and ribosome position on the same molecule
- This makes attenuation a defining example of a regulatory strategy unique to the prokaryotic (and organellar) gene expression context

---

### Common Pitfalls / Clarifications

- Attenuation is not an alternative to repressor control — both mechanisms operate on the same operon simultaneously and are not mutually exclusive; repressor control gates initiation, attenuation gates elongation past the leader
- The critical determinant is ribosome **position/stalling**, not simply ribosome presence — a ribosome translating normally through the leader (fast, no stall) still permits terminator formation; only stalling specifically at the tandem Trp codons prevents it
- Do not confuse the leader peptide (a short, non-functional regulatory ORF) with any of the five biosynthetic enzymes — the leader peptide itself has no known enzymatic role; its sole function is regulatory, exposing/hiding RNA regions via ribosome position
- The terminator hairpin (3:4) is a classic intrinsic (Rho-independent) terminator — GC-rich hairpin followed by a U-rich tract — mechanistically the same type of terminator used at the true end of many bacterial operons, just positioned prematurely within the leader

**Related Topics**

- *lac* operon as a contrasting inducible system
- Intrinsic (Rho-independent) vs. Rho-dependent transcription termination
- Riboswitch-mediated regulation as an alternative *cis*-acting control strategy
- Coupled transcription-translation in prokaryotes
- Amino acid biosynthesis pathway regulation more broadly
- Operon concept and general negative/positive control logic
- Feedback inhibition (allosteric, post-translational) of the first committed enzyme in the pathway
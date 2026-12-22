## Transfer RNA Structure

Transfer RNA (tRNA) is the adaptor molecule of translation. It carries one specific amino acid on its 3′ end and reads one or more mRNA codons through its anticodon. A tRNA is typically about 76 nucleotides long (about 25 kDa), and its fold places the amino acid attachment site and the anticodon about 75 Å apart. That separation lets one end sit in the ribosomal peptidyl transferase center while the other pairs with the mRNA in the decoding center. The same architecture is shared by nearly all elongator tRNAs, so enzymes and translation factors can recognize the whole family while still distinguishing individual species by small structural differences.

**Key Points**

- A canonical tRNA is 73–93 nucleotides long (standard numbering covers positions 1–76, with extra positions for insertions).
- The secondary structure is a **cloverleaf**: acceptor stem, D arm, anticodon arm, variable loop, and TΨC arm.
- The tertiary structure is an **L-shape** built from two stacked A-form helical domains joined at an "elbow" by D-loop/T-loop contacts.
- The 3′ terminal **CCA** sequence carries the amino acid. The **anticodon** (positions 34–36) reads the mRNA codon.
- Roughly 8–15 nucleotides per tRNA are chemically modified (varying by organism and isoacceptor). These modifications stabilize the fold and tune decoding accuracy.
- The acceptor stem, the discriminator base (position 73), and often the anticodon act as **identity elements** that let aminoacyl-tRNA synthetases select the correct tRNA.

### Primary Structure

The primary structure is the linear sequence of ribonucleotides, including modified bases.

- **5′ end:** a monophosphate (5′-P) left by RNase P cleavage (or pG1 in some contexts).
- **3′ end:** the universally conserved single-stranded **CCA** trinucleotide (C74-C75-A76). It is either encoded in the tRNA gene (common in bacteria) or added post-transcriptionally by the CCA-adding enzyme (tRNA nucleotidyltransferase), which is the usual route in eukaryotes.
- **Discriminator base (N73):** the unpaired nucleotide immediately 5′ of the CCA end. It is an important identity element for synthetase recognition.
- **Length:** most elongator tRNAs have 73–78 nucleotides. Class II tRNAs with long variable arms (for example, tRNA^Leu^ and tRNA^Ser^) can reach about 93.

**Standard (Sprinzl) numbering** gives every tRNA the same coordinates, so equivalent positions can be compared across species. Insertions use suffix notation (such as 17a, 20a, 20b, and 47:1–47:16).

| Region | Positions | Typical size | Notes |
| --- | --- | --- | --- |
| Acceptor stem | 1–7 paired with 66–72 | 7 bp | Includes the 1:72 end pair |
| Discriminator | 73 | 1 nt | Unpaired, identity element |
| 3′ CCA tail | 74–76 | 3 nt | Site of aminoacylation |
| Connector | 8–9 | 2 nt | Links acceptor stem to D arm |
| D stem | 10–13 paired with 22–25 | 3–4 bp |  |
| D loop | 14–21 | 7–11 nt | Contains the conserved G18 and G19 |
| Connector | 26 | 1 nt |  |
| Anticodon stem | 27–31 paired with 39–43 | 5 bp |  |
| Anticodon loop | 32–38 | 7 nt | Anticodon at 34–36, U33 conserved |
| Variable loop | 44–48 | 4–5 nt (class I), 13–21 nt (class II) | Often contributes to tRNA identity |
| T stem | 49–53 paired with 61–65 | 5 bp |  |
| T loop | 54–60 | 7 nt | Contains T54, Ψ55, C56 |

**Highly conserved nucleotides** (conserved across most elongator tRNAs, with occasional exceptions) are tabulated below. R denotes a purine and Y a pyrimidine.

| Position | Consensus | Role |
| --- | --- | --- |
| 8 | U | Forms the U8·A14 reverse Hoogsteen pair, tying the connector to the D loop |
| 14 | A | Partner in the U8·A14 pair |
| 15 | R | Pairs with position 48 (Levitt pair) |
| 18, 19 | G, G | Elbow contacts with Ψ55 and C56 |
| 21 | A | Participates in a base triple |
| 33 | U | "U-turn" at the start of the anticodon loop |
| 48 | Y | Partner of position 15 |
| 54, 55, 56 | T, Ψ, C | T-loop signature sequence |
| 57 | R | Stacking in the T loop |
| 58 | A | Frequently methylated (m¹A58), partner of T54 |
| 60 | Y | T-loop closing |

### Secondary Structure: The Cloverleaf

When drawn as a two-dimensional base-pairing map, a tRNA looks like a cloverleaf with four helical stems and their associated loops.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 560" width="640" height="560" role="img" aria-labelledby="cloverTitle" font-family="sans-serif">
<title id="cloverTitle">tRNA Cloverleaf Secondary Structure (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">tRNA Cloverleaf Secondary Structure (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="none">
<line x1="285" y1="70" x2="285" y2="160" />
<line x1="335" y1="70" x2="335" y2="160" />
<path d="M285 160 L285 190 L270 190" />
<path d="M335 160 L335 190 L350 190" />
<line x1="200" y1="190" x2="270" y2="190" />
<line x1="200" y1="220" x2="270" y2="220" />
<path d="M270 220 L295 250" />
<line x1="295" y1="250" x2="295" y2="340" />
<line x1="325" y1="250" x2="325" y2="340" />
<line x1="350" y1="190" x2="420" y2="190" />
<line x1="350" y1="220" x2="420" y2="220" />
<path d="M350 220 Q 372 255 325 250" />
<circle cx="165" cy="205" r="38" fill="currentColor" fill-opacity="0.08" />
<circle cx="455" cy="205" r="38" fill="currentColor" fill-opacity="0.08" />
<circle cx="310" cy="395" r="55" fill="currentColor" fill-opacity="0.08" />
</g>
<g stroke="currentColor" stroke-width="1.2" opacity="0.6">
<line x1="285" y1="76" x2="335" y2="76" />
<line x1="285" y1="88" x2="335" y2="88" />
<line x1="285" y1="100" x2="335" y2="100" />
<line x1="285" y1="112" x2="335" y2="112" />
<line x1="285" y1="124" x2="335" y2="124" />
<line x1="285" y1="136" x2="335" y2="136" />
<line x1="285" y1="148" x2="335" y2="148" />
<line x1="210" y1="190" x2="210" y2="220" />
<line x1="228" y1="190" x2="228" y2="220" />
<line x1="246" y1="190" x2="246" y2="220" />
<line x1="264" y1="190" x2="264" y2="220" />
<line x1="295" y1="258" x2="325" y2="258" />
<line x1="295" y1="274" x2="325" y2="274" />
<line x1="295" y1="290" x2="325" y2="290" />
<line x1="295" y1="306" x2="325" y2="306" />
<line x1="295" y1="322" x2="325" y2="322" />
<line x1="358" y1="190" x2="358" y2="220" />
<line x1="373" y1="190" x2="373" y2="220" />
<line x1="388" y1="190" x2="388" y2="220" />
<line x1="403" y1="190" x2="403" y2="220" />
<line x1="416" y1="190" x2="416" y2="220" />
</g>
<g fill="currentColor" font-size="12">
<text x="275" y="62" text-anchor="end">5′ end (P)</text>
<text x="345" y="62" text-anchor="start">N73 · C74 · C75 · A76-3′OH</text>
<text x="345" y="112" text-anchor="start" font-weight="bold">Acceptor stem</text>
<text x="345" y="128" text-anchor="start">(1–7 : 66–72)</text>
<text x="165" y="209" text-anchor="middle" font-weight="bold">D loop</text>
<text x="165" y="262" text-anchor="middle" font-weight="bold">D arm</text>
<text x="165" y="278" text-anchor="middle">stem 10–13 : 22–25</text>
<text x="165" y="294" text-anchor="middle">loop 14–21</text>
<text x="455" y="209" text-anchor="middle" font-weight="bold">TΨC loop</text>
<text x="455" y="262" text-anchor="middle" font-weight="bold">TΨC arm</text>
<text x="455" y="278" text-anchor="middle">stem 49–53 : 61–65</text>
<text x="372" y="300" text-anchor="start" font-weight="bold">Variable loop</text>
<text x="372" y="316" text-anchor="start">(44–48)</text>
<text x="310" y="385" text-anchor="middle" font-size="11">Anticodon loop</text>
<text x="310" y="402" text-anchor="middle" font-size="11">(positions 32–38)</text>
<text x="370" y="345" text-anchor="start" font-weight="bold">Anticodon stem</text>
<text x="370" y="361" text-anchor="start">(27–31 : 39–43)</text>
<text x="286" y="472" text-anchor="middle">34</text>
<text x="310" y="478" text-anchor="middle">35</text>
<text x="334" y="472" text-anchor="middle">36</text>
<text x="310" y="500" text-anchor="middle" font-weight="bold">Anticodon (5′-N34 N35 N36-3′)</text>
<text x="310" y="518" text-anchor="middle">pairs antiparallel with the mRNA codon</text>
<text x="320" y="548" text-anchor="middle" font-size="11">Positions follow Sprinzl standard numbering (1–76)</text>
</g>
<g fill="currentColor">
<circle cx="286" cy="444" r="7" />
<circle cx="310" cy="450" r="7" />
<circle cx="334" cy="444" r="7" />
</g>
</svg>

**Arms and their roles:**

- **Acceptor stem:** The 5′ and 3′ ends pair to form a 7 bp helix. The 3′ overhang (N73 plus CCA) projects beyond it and carries the amino acid.
- **D arm:** Named for **dihydrouridine** (D), a modified base abundant in its loop. It contains the conserved G18 and G19 that anchor the tertiary fold.
- **Anticodon arm:** A 5 bp stem closing a 7-nucleotide loop. Positions 34–36 form the anticodon, and U33 introduces a sharp turn that exposes the anticodon bases.
- **Variable loop:** Its length distinguishes **class I** tRNAs (4–5 nt, the majority) from **class II** tRNAs (13–21 nt, often with a stem). Class II examples are tRNA^Leu^, tRNA^Ser^, and bacterial tRNA^Tyr^.
- **TΨC arm:** Named for the conserved ribothymidine–pseudouridine–cytidine (T54-Ψ55-C56) sequence in its loop. It contacts the D loop in the tertiary fold.

**Base pairing census.** A canonical cloverleaf has 7 + 4 + 5 + 5 = 21 base pairs. The fraction of nucleotides in these helices is:

$$f_{\text{paired}} = \frac{2 \times (7+4+5+5)}{76} = \frac{42}{76} \approx 0.553$$

About 55% of the nucleotides in a standard 76-nucleotide tRNA therefore lie in secondary-structure helices. The rest form loops, connectors, and the 3′ tail.

### Tertiary Structure: The L-Shaped Fold

In three dimensions, the cloverleaf folds into an **L-shape**, first revealed by X-ray crystallography of yeast tRNA^Phe^ in 1974.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" role="img" aria-labelledby="lshapeTitle" font-family="sans-serif">
<title id="lshapeTitle">tRNA L-Shaped Tertiary Fold (svg_diagram)</title>
<text x="320" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">tRNA L-Shaped Tertiary Fold (svg_diagram)</text>
<g stroke="currentColor" stroke-width="2" fill="currentColor" fill-opacity="0.08">
<rect x="420" y="70" width="40" height="210" rx="10" />
<rect x="140" y="240" width="320" height="40" rx="10" />
<circle cx="112" cy="260" r="30" />
</g>
<g stroke="currentColor" stroke-width="1.5" fill="none" stroke-dasharray="5 4">
<line x1="420" y1="165" x2="460" y2="165" />
<line x1="285" y1="240" x2="285" y2="280" />
<circle cx="440" cy="262" r="24" />
<line x1="420" y1="72" x2="118" y2="232" />
</g>
<g fill="currentColor" font-size="12">
<text x="440" y="58" text-anchor="middle" font-weight="bold">3′ CCA end (amino acid attaches here)</text>
<text x="470" y="118" text-anchor="start">Acceptor stem (7 bp)</text>
<text x="470" y="205" text-anchor="start">TΨC stem (5 bp)</text>
<text x="205" y="265" text-anchor="middle" font-size="11">Anticodon stem (5 bp)</text>
<text x="352" y="265" text-anchor="middle" font-size="11">D stem (4 bp)</text>
<text x="112" y="264" text-anchor="middle" font-weight="bold">NNN</text>
<text x="112" y="312" text-anchor="middle" font-weight="bold">Anticodon loop</text>
<text x="112" y="328" text-anchor="middle">(34–36)</text>
<text x="440" y="332" text-anchor="middle" font-weight="bold">Elbow: D loop · T loop contacts</text>
<text x="440" y="348" text-anchor="middle">G18–Ψ55, G19–C56</text>
<text x="300" y="112" text-anchor="end">≈ 75 Å between CCA end</text>
<text x="300" y="128" text-anchor="end">and anticodon (approximate)</text>
</g>
</svg>

**Two helical domains:**

1. **Acceptor–TΨC minihelix.** The acceptor stem (7 bp) stacks coaxially on the T stem (5 bp), forming a continuous helix of about 12 bp.
2. **D–anticodon domain.** The D stem (3–4 bp) stacks on the anticodon stem (5 bp), forming a helix of about 9 bp.

A-form RNA rises roughly 2.8 Å per base pair (the value depends on helix geometry). The acceptor-side helix is therefore approximately:

$$L_{\text{acceptor-T}} \approx 12 \times 2.8\ \mathrm{\AA} \approx 34\ \mathrm{\AA}$$

The CCA overhang adds further length, which is consistent with the roughly 75 Å separation reported between the 3′ end and the anticodon in crystal structures.

**Tertiary interactions.** The elbow contacts and base triples below are described from the classic yeast tRNA^Phe^ structure. Many are conserved across tRNAs, but their exact geometry varies with sequence.

| Interaction | Location | Description |
| --- | --- | --- |
| G18–Ψ55 | D loop to T loop | Elbow contact that locks the two loops together |
| G19–C56 | D loop to T loop | Watson–Crick-like pair across the elbow |
| U8·A14 | Connector to D loop | Reverse Hoogsteen pair |
| G15·C48 | D loop to variable loop | Levitt (reverse Watson–Crick) pair |
| G26·A44 | Junction between domains | Purine–purine pair stabilizing the corner |
| T54·A58 | Within T loop | Reverse Hoogsteen pair |
| Base triples | 9-12-23, 10-25-45, 13-22-46, 8-14-21 | Major-groove triples packing the core |

**Metal ions.** Folding into the tertiary state requires divalent cations, usually $\mathrm{Mg^{2+}}$ at millimolar concentrations in vitro. Bound magnesium ions neutralize backbone phosphate repulsion at the sharp turns, particularly in the D loop and near the elbow. Secondary structure forms at low ionic strength, while the compact L-shape depends on $\mathrm{Mg^{2+}}$.

**Evolutionary note.** One hypothesis proposes that the L-shape arose from the fusion of two hairpin-like minihelix ancestors, one resembling the acceptor–TΨC domain and one resembling the anticodon domain. [Speculation] This remains debated.

### Functional Sites Encoded in the Structure

#### Acceptor Stem and the 3′ End

Aminoacyl-tRNA synthetases attach the amino acid to the terminal adenosine (A76) in two steps:

$$\text{aa} + \text{ATP} \rightarrow \text{aa-AMP} + \text{PP}_i$$



$$\text{aa-AMP} + \text{tRNA} \rightarrow \text{aa-tRNA} + \text{AMP}$$

The product has a high-energy ester bond to the ribose of A76. The amino acid can migrate rapidly between the 2′-OH and 3′-OH, and the ribosomal substrate is the 3′-aminoacyl form. On the ribosome, the CCA end base-pairs with conserved 23S rRNA nucleotides in the P-loop and A-loop of the peptidyl transferase center, positioning the amino acid for peptide bond formation.

#### Anticodon Loop and Wobble Decoding

The anticodon loop contains seven nucleotides (32–38). The conserved U33 forms a "U-turn" that stacks positions 34–36 in an A-form-like arrangement so they can pair with the mRNA codon. Position 37, immediately 3′ of the anticodon, is almost always a modified purine such as m¹G37, t⁶A37, or i⁶A37. Its modification prevents frameshifting and strengthens weak codon–anticodon pairs.

Codon–anticodon pairing is antiparallel. The **Crick wobble hypothesis** (a relaxed pairing rule at the third codon position) lets one tRNA read several synonymous codons, because position 34 can form non-Watson–Crick pairs:

| Anticodon position 34 base | Codon third-position bases read |
| --- | --- |
| G | U, C |
| C | G |
| U | A, G (modified U can expand or restrict this) |
| A | U (usually modified to inosine) |
| I (inosine) | U, C, A |

Modifications at position 34 refine this pattern. Examples include inosine in eukaryotic tRNAs, queuosine in tRNAs for Tyr, His, Asn, and Asp, and mcm⁵s²U in tRNAs for Lys, Gln, and Glu.

#### The Elbow

The elbow, where the D loop and T loop meet, is the corner of the L. It is recognized by RNase P (which cleaves the 5′ leader), by elongation factor EF-Tu, and by ribosomal elements (the L1 stalk, for example, in exit-site tRNA). In eukaryotes, the same D-loop and T-loop sequences form the A-box and B-box internal promoter elements that RNA polymerase III transcription factors bind on tRNA genes.

### Post-Transcriptional Modifications

Hundreds of RNA modifications are known, and tRNAs are the most heavily modified RNA class. Modifications fall into two groups: those in the core that stabilize the fold, and those in the anticodon loop that tune decoding.

| Modification | Typical position(s) | Enzyme family (examples) | Structural or functional effect |
| --- | --- | --- | --- |
| Dihydrouridine (D) | 16, 17, 20, 20a, 47 | Dus family | Increases local flexibility of the D loop |
| Pseudouridine (Ψ) | 13, 32, 38, 39, 55 | TruA, TruB, Pus enzymes | Adds an extra N1-H hydrogen bond donor, rigidifies the backbone |
| Ribothymidine (T, m⁵U) | 54 | TrmA (bacteria), Trm2 (yeast) | Stabilizes the elbow and T-loop stacking |
| 1-methyladenosine (m¹A) | 58 | TrmI, Trm6/Trm61 | Supports tertiary stability |
| 7-methylguanosine (m⁷G) | 46 | TrmB, Trm8/Trm82 | Stabilizes the triple with 13 and 22 |
| 2′-O-methylation (Nm) | 32, 34 and others | Trm7 | Protects backbone and shapes the loop |
| Inosine (I) | 34 | TadA (bacteria), ADAT2/3 (eukaryotes) | Expands wobble decoding |
| Queuosine (Q) | 34 | Tgt | Modulates decoding of C- and U-ending codons |
| mcm⁵s²U | 34 | Elongator complex, Ncs6 | Restricts and tunes wobble reading |
| N⁶-threonylcarbamoyladenosine (t⁶A) | 37 | TsaC/TsaD/TsaB/TsaE (bacteria), KEOPS (eukaryotes) | Prevents frameshifting, supports A-U codon pairing |
| m¹G | 37 | TrmD (bacteria) | Prevents +1 frameshifting |
| Wybutosine (yW) | 37 in tRNA^Phe^ (eukaryotes) | Tyw1–Tyw4 | Stabilizes codon–anticodon stacking |

Modification landscapes differ by organism, organelle, and tRNA species, and the table lists representative examples rather than a complete inventory. Loss of specific modifications leads to defects in stability, accuracy, and in some cases disease phenotypes.

### Identity Elements and Synthetase Recognition

Each aminoacyl-tRNA synthetase (aaRS) must pair the correct amino acid with its cognate tRNA. Synthetases read **identity elements**, specific nucleotides and structural features on the tRNA. This is sometimes called the "second genetic code."

- **Acceptor stem and discriminator base.** Examples include the G3·U70 wobble pair, which is the principal identity element for tRNA^Ala^.
- **Anticodon.** Many synthetases contact anticodon bases directly (for example, those for Phe, Gln, and Met).
- **Variable arm.** Serine and leucine synthetases rely on the extended variable arm.
- **Tertiary shape.** Subtle changes in the L-shape or backbone flexibility contribute to discrimination.

Synthetases fall into two structural classes with different modes of tRNA approach:

| Feature | Class I | Class II |
| --- | --- | --- |
| Typical examples | Arg, Cys, Gln, Glu, Ile, Leu, Met, Tyr, Trp, Val | Ala, Asn, Asp, Gly, His, Lys, Phe, Pro, Ser, Thr |
| Active-site fold | Rossmann fold | Antiparallel β-sheet |
| Approach to acceptor stem | Minor-groove side | Major-groove side |
| Initial aminoacylation site | Generally 2′-OH | Generally 3′-OH (PheRS is an exception) |

### Specialized tRNA Structures

- **Initiator tRNA (tRNA^fMet^ in bacteria, tRNA^iMet^ in eukaryotes).** Bacterial initiator tRNA has a C1·A72 mismatch at the top of the acceptor stem (recognized by methionyl-tRNA formyltransferase) and three consecutive G–C pairs in the anticodon stem that help P-site binding. Eukaryotic initiator tRNA carries different distinguishing features, including an A1–U72 pair and unusual T-loop nucleotides (A54 and A60). These features keep initiator tRNA out of the elongation pathway.
- **Selenocysteine tRNA (tRNA^Sec^).** It has an elongated acceptor–T helix (a 13 bp combined length) and a long variable arm. This distinctive shape is recognized by selenocysteine-specific factors.
- **Mitochondrial tRNAs.** They are often structurally non-canonical. Bovine mitochondrial tRNA^Ser(AGY)^ lacks a D arm, and some nematode mitochondrial tRNAs lack D or T arms entirely.
- **Class II (long variable arm) tRNAs.** The extended variable arm for Leu, Ser, and bacterial Tyr is a recognition element for their cognate synthetases.

### Biogenesis and Structural Maturation

tRNA folding is coupled to a multi-step maturation pathway.

```mermaid
flowchart TD
    A["tRNA gene"] --> B["Primary transcript: 5' leader + tRNA body + 3' trailer, optional intron"]
    B --> C["RNase P cleaves the 5' leader"]
    B --> D["3' trailer removed by RNase Z, RNase E or exonucleases"]
    C --> E["Intron splicing in archaea and eukaryotes"]
    D --> E
    E --> F["CCA added by CCA-adding enzyme if not gene-encoded"]
    F --> G["Base modifications and folding into the L-shape"]
    G --> H["Nuclear export in eukaryotes"]
    H --> I["Aminoacylation by cognate synthetase"]
    I --> J["Aminoacyl-tRNA delivered to ribosome by EF-Tu or eEF1A"]
```

The order and location of steps vary among organisms and organelles. In eukaryotes, tRNA genes are transcribed by RNA polymerase III using internal A-box and B-box promoters that coincide with D-loop and T-loop sequences. Introns, when present, usually interrupt the anticodon loop one nucleotide 3′ of position 37.

### tRNA Structure on the Ribosome

During translation, tRNA structure interacts with the ribosome and elongation factors in several ways:

- The anticodon stem-loop positions the codon–anticodon helix in the small-subunit decoding center, where 16S rRNA nucleotides A1492, A1493, and G530 (*E. coli* numbering) monitor the geometry of the first two codon–anticodon pairs.
- During initial binding, the tRNA is delivered in the **A/T state** as part of a ternary complex with EF-Tu (eEF1A in eukaryotes) and GTP. The tRNA is bent at the anticodon stem, which relaxes upon codon recognition and accommodation.
- The tRNA moves through A, P, and E sites, passing through hybrid states (A/P, P/E) as translocation proceeds.
- The elbow contacts ribosomal protein and rRNA elements, such as the L1 stalk in the E site.

### Experimental Methods for Studying tRNA Structure

| Method | What it reveals |
| --- | --- |
| X-ray crystallography | Atomic-resolution folds (for example, yeast tRNA^Phe^ at 1.93 Å, PDB 1EHZ) |
| Cryo-EM | tRNA in ribosome, synthetase, and processing enzyme complexes |
| NMR | Solution dynamics of stem-loops and modified residues |
| Chemical and enzymatic probing (DMS, SHAPE, nucleases) | Secondary and tertiary accessibility |
| LC-MS/MS of nucleosides | Identity and quantity of modifications |
| tRNA sequencing (tRNA-seq with demethylase pretreatment) | Abundance and, indirectly, modification state |
| Computational tools (tRNAscan-SE, GtRNAdb, Modomics) | Gene finding, annotated structures, modification databases |

The following command line scans a bacterial genome for tRNA genes. Option names and output may vary between tRNAscan-SE versions.

```bash
tRNAscan-SE -B -o trnas.out -f trnas.ss -m trnas.stats genome.fasta
```

The output table lists tRNA coordinates, isotype, anticodon, intron positions, and a covariance-model score. The structure file contains a predicted cloverleaf in dot-bracket-style notation.

### Worked Example: Dot-Bracket Analysis of Yeast tRNA^Phe^

**Example**

The script encodes the cloverleaf of yeast tRNA^Phe^ (unmodified sequence) as a dot-bracket string. It parses base pairs and classifies them.

```python
SEQ = "GCGGAUUUAGCUCAGUUGGGAGAGCGCCAGACUGAAGAUCUGGAGGUCCUGUGUUCGAUCCACAGAAUUCGCACCA"

# Segments follow Sprinzl numbering for a tRNA without insertions
SEGMENTS = [
    ("acceptor 5' strand (1-7)",    "((((((("),
    ("connector (8-9)",             ".."),
    ("D stem 5' strand (10-13)",    "(((("),
    ("D loop (14-21)",              "........"),
    ("D stem 3' strand (22-25)",    "))))"),
    ("connector (26)",              "."),
    ("anticodon stem 5' (27-31)",   "((((("),
    ("anticodon loop (32-38)",      "......."),
    ("anticodon stem 3' (39-43)",   ")))))"),
    ("variable loop (44-48)",       "....."),
    ("T stem 5' strand (49-53)",    "((((("),
    ("T loop (54-60)",              "......."),
    ("T stem 3' strand (61-65)",    ")))))"),
    ("acceptor 3' strand (66-72)",  ")))))))"),
    ("discriminator + CCA (73-76)", "...."),
]

dot = "".join(s for _, s in SEGMENTS)
assert len(SEQ) == len(dot) == 76

stack, pairs = [], []
for i, ch in enumerate(dot, start=1):
    if ch == "(":
        stack.append(i)
    elif ch == ")":
        pairs.append((stack.pop(), i))
pairs.sort()

CANONICAL = {("G", "C"), ("C", "G"), ("A", "U"), ("U", "A")}
WOBBLE = {("G", "U"), ("U", "G")}

for i, j in pairs:
    p = (SEQ[i - 1], SEQ[j - 1])
    if p in CANONICAL:
        kind = "Watson-Crick"
    elif p in WOBBLE:
        kind = "wobble"
    else:
        kind = "non-canonical"
    print(f"{SEQ[i-1]}{i}-{SEQ[j-1]}{j}\t{kind}")

paired = 2 * len(pairs)
print(f"base pairs: {len(pairs)}")
print(f"paired nucleotides: {paired}/{len(SEQ)} = {paired/len(SEQ):.1%}")
print("anticodon (34-36):", SEQ[33:36])
print("discriminator (73):", SEQ[72])
print("3' end (74-76):", SEQ[73:76])
```

**Output**



```
G1-C72	Watson-Crick
C2-G71	Watson-Crick
G3-C70	Watson-Crick
G4-U69	wobble
A5-U68	Watson-Crick
U6-A67	Watson-Crick
U7-A66	Watson-Crick
G10-C25	Watson-Crick
C11-G24	Watson-Crick
U12-A23	Watson-Crick
C13-G22	Watson-Crick
C27-G43	Watson-Crick
C28-G42	Watson-Crick
A29-U41	Watson-Crick
G30-C40	Watson-Crick
A31-U39	Watson-Crick
C49-G65	Watson-Crick
U50-A64	Watson-Crick
G51-C63	Watson-Crick
U52-A62	Watson-Crick
G53-C61	Watson-Crick
base pairs: 21
paired nucleotides: 42/76 = 55.3%
anticodon (34-36): GAA
discriminator (73): A
3' end (74-76): CCA
```

The 21 base pairs match the 7 + 4 + 5 + 5 stem census. The anticodon 5′-GAA-3′ (Gm34 in the native molecule) reads the Phe codons UUC and UUU. The script treats modified bases as their unmodified parents. In the native tRNA, position 39 is Ψ and position 40 is m⁵C. Exact output formatting may vary by Python version.

### Common Misconceptions

- **The cloverleaf is not the cellular shape.** It is a two-dimensional base-pairing map. Functional tRNA adopts the compact L-shape.
- **The anticodon does not always match its codon by Watson–Crick pairing at all three positions.** The wobble position (anticodon position 34) tolerates non-canonical pairs, and organisms use fewer than 61 distinct anticodons.
- **The CCA end is not always genomically encoded.** Many tRNAs receive it post-transcriptionally from the CCA-adding enzyme.
- **Modifications are not decorative.** Removing specific modifications can destabilize the tRNA, reduce decoding accuracy, or trigger tRNA decay.

**Conclusion**

Transfer RNA combines a conserved architecture with sequence and modification diversity that encodes amino acid identity. A seven-base-pair acceptor stem with an unpaired CCA end carries the amino acid. A seven-nucleotide anticodon loop reads the mRNA. Two coaxially stacked helices, joined at an elbow by conserved D-loop and T-loop contacts, hold these ends about 75 Å apart in an L-shape. Chemical modifications, bound magnesium ions, and tertiary pairs keep the fold stable and tune decoding, while identity elements let synthetases select the right tRNA from the pool. Understanding this structure is the basis for studying aminoacylation, ribosomal decoding, tRNA processing, and tRNA-related disease.

**Related Topics**

- Aminoacyl-tRNA synthetase mechanisms and proofreading
- Wobble base pairing and codon usage bias
- tRNA modification enzymes and associated disorders
- EF-Tu and eEF1A ternary complex formation
- Ribosomal A, P, and E sites and tRNA translocation
- tRNA biogenesis: RNase P, splicing, and CCA addition
- Initiator tRNA and translation initiation factors
- tRNA-derived fragments (tRFs and tiRNAs)
- Selenocysteine and pyrrolysine incorporation
- Mitochondrial tRNA structure and mutations
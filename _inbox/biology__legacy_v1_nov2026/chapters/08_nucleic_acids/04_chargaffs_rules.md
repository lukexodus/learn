## Chargaff's Rules

### Overview

Chargaff's rules are empirical regularities in the base composition of nucleic acids, discovered by the biochemist Erwin Chargaff and colleagues in the late 1940s and early 1950s using paper chromatography and ultraviolet spectrophotometry. They describe how the four DNA bases (adenine, thymine, guanine, cytosine) are distributed in the DNA of different organisms, and they provided one of the key empirical constraints that led Watson and Crick to propose complementary base pairing in the double helix.

Two related observations are usually distinguished:

- **Chargaff's first parity rule (PR1):** in double-stranded DNA, the amount of adenine equals the amount of thymine, and the amount of guanine equals the amount of cytosine.
- **Chargaff's second parity rule (PR2):** within a single strand of DNA of sufficient length, the amount of A approximately equals the amount of T, and G approximately equals C. This was recognized in later genome-scale analyses and is an approximate statistical regularity, not an exact equality.

A third observation is often listed as a corollary: base composition (the GC content) varies between species but is roughly constant between tissues of the same organism, which supported DNA as the stable, species-specific carrier of genetic information.

**Key Points**

- PR1 holds exactly (within experimental error) for double-stranded DNA because each A on one strand pairs with a T on the other, and each G pairs with a C.
- PR1 does not hold for single-stranded genomes or for most RNA, because there is no complementary strand in the same molecule.
- The ratio $(A+T)/(G+C)$ is species-specific and is not constrained to equal 1.
- PR2 applies to long stretches of single-stranded sequence in most bacterial, archaeal, and eukaryotic genomes. Local deviations (skews) are biologically meaningful.
- Because $A=T$ and $G=C$, the purine content equals the pyrimidine content in duplex DNA: $[A]+[G]=[T]+[C]$.

### Historical Context

Before the 1940s, the "tetranucleotide hypothesis" proposed that DNA was a monotonous repeating polymer of equal amounts of all four bases and therefore too simple to carry genetic information. Chargaff's quantitative analyses of DNA from many species showed this was wrong.

| Period | Development |
| --- | --- |
| 1944 | Avery, MacLeod, and McCarty identify DNA as the transforming principle, motivating Chargaff to analyze DNA composition |
| 1949–1952 | Chargaff and coworkers publish base-composition data from calf thymus, ox spleen, yeast, *Mycobacterium tuberculosis*, sea urchin, salmon, and other sources |
| 1950–1951 | Compositional regularities summarized: base ratios vary between species, but A/T and G/C ratios are near 1 |
| 1952 | Chargaff's regularities are discussed with Crick and Watson, one of several inputs (with X-ray diffraction data from Franklin and Wilkins) |
| 1953 | Watson and Crick propose the double helix with A:T and G:C base pairs, which explains the parity rule |
| 1968 | Rudner, Karkas, and Chargaff report intra-strand parity, the basis of the second parity rule |

### The Rules in Detail

#### First Parity Rule

For double-stranded DNA with strands 1 and 2, complementary pairing implies:

$$A_1 = T_2, \quad T_1 = A_2, \quad G_1 = C_2, \quad C_1 = G_2$$

Counting both strands together:

$$[A] = [T], \quad [G] = [C]$$

Consequences:

$$[A]+[G] = [C]+[T]$$



$$\frac{[A]+[G]}{[C]+[T]} = 1$$

The GC content is defined as:

$$\text{GC\%} = \frac{[G]+[C]}{[A]+[T]+[G]+[C]} \times 100$$

For a duplex, GC content can be computed from G and C alone (or from A and T alone) because the pairs are equal. The remaining ratio, the AT/GC ratio, is what varies among species.

#### Second Parity Rule

PR2 states that, within one strand of a long DNA molecule:

$$[A] \approx [T], \quad [G] \approx [C]$$

[Inference] The leading explanations for PR2 involve the combined effect of mutation and selection pressures operating symmetrically on both strands over evolutionary time. Examples include inversions and inverted transpositions that exchange sequence between strands, strand-symmetric mutation rates, and the presence of reverse-complement repeats. No single explanation is universally accepted, and the relative contributions are still debated.

#### Species Dependence of Base Composition

Although parity holds within duplex DNA, the overall GC content differs substantially between organisms.

| Organism (genome type) | Approximate GC content | A+T / G+C trend |
| --- | --- | --- |
| *Plasmodium falciparum* (nuclear genome) | ~19% | Very AT-rich |
| *Saccharomyces cerevisiae* | ~38% | AT-rich |
| *Homo sapiens* | ~41% (average) | Moderately AT-rich, with isochore variation |
| *Escherichia coli* K-12 | ~51% | Near balanced |
| *Streptomyces coelicolor* | ~72% | Very GC-rich |

Values are approximate and vary with the assembly, region, and method used for measurement.

### Structural Basis

The parity rule follows directly from the hydrogen-bonding geometry of Watson–Crick base pairs. A purine always pairs with a pyrimidine, keeping the helix diameter constant (approximately 2 nm), and the pairing specificity is determined by complementary hydrogen-bond donor and acceptor patterns.

| Base pair | Hydrogen bonds | Pair type |
| --- | --- | --- |
| A:T | 2 | Purine:pyrimidine |
| G:C | 3 | Purine:pyrimidine |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" role="img" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
<title>Chargaff Parity from Complementary Strands (svg_diagram)</title>
<text x="340" y="26" text-anchor="middle" fill="currentColor" stroke="none" font-size="15" font-family="sans-serif" font-weight="bold">Chargaff Parity from Complementary Strands (svg_diagram)</text>
<g font-family="sans-serif" font-size="16" fill="currentColor" stroke="none">
<text x="40" y="90">Strand 1 (5′→3′)</text>
<text x="40" y="190">Strand 2 (3′→5′)</text>
<text x="250" y="90">A</text>
<text x="300" y="90">T</text>
<text x="350" y="90">G</text>
<text x="400" y="90">C</text>
<text x="450" y="90">G</text>
<text x="500" y="90">A</text>
<text x="250" y="190">T</text>
<text x="300" y="190">A</text>
<text x="350" y="190">C</text>
<text x="400" y="190">G</text>
<text x="450" y="190">C</text>
<text x="500" y="190">T</text>
<text x="40" y="250" font-size="13">Totals across both strands: A = 3, T = 3, G = 3, C = 3</text>
<text x="40" y="272" font-size="12">Schematic illustration only. Counts are for this short example duplex.</text>
</g>
<line x1="255" y1="100" x2="255" y2="172" />
<line x1="305" y1="100" x2="305" y2="172" />
<line x1="355" y1="100" x2="355" y2="172" />
<line x1="405" y1="100" x2="405" y2="172" />
<line x1="455" y1="100" x2="455" y2="172" />
<line x1="505" y1="100" x2="505" y2="172" />
</svg>

### Where the Rules Do Not Apply

| Nucleic acid | Parity expected? | Reason |
| --- | --- | --- |
| Double-stranded genomic DNA (bacteria, eukaryotes, dsDNA viruses) | PR1 yes | Complementary strands |
| Single-stranded DNA viruses (e.g., φX174, parvoviruses) | No | Only one strand present in the virion, so A≠T and G≠C in general |
| Single-stranded RNA (mRNA, rRNA, tRNA, ssRNA viruses) | No (strictly) | Uracil replaces thymine, and there is no complementary strand in the same molecule |
| Double-stranded RNA (e.g., reoviruses) | A=U and G=C | Complementary RNA strands |
| Mitochondrial DNA (human) | PR1 as a duplex, but strong strand asymmetry | Heavy and light strands differ in composition, so single-strand PR2 deviates |
| Short or local sequence windows | Not guaranteed | Skews arise from replication and transcription |

**Key Points**

- Early analyses showed that the single-stranded phage φX174 has unequal A and T, which helped establish that its DNA is single-stranded. This is a practical use of Chargaff's rules as a diagnostic.
- Highly structured single-stranded RNAs show partial parity within stems due to intramolecular base pairing, but overall composition is not constrained to equality.
- Parity at the whole-molecule level does not imply parity at every local position.

### Deviations from Intra-Strand Parity: Skews

Local departures from PR2 are quantified by composition skews:

$$\text{GC skew} = \frac{G - C}{G + C}, \qquad \text{AT skew} = \frac{A - T}{A + T}$$

Observed patterns, with the usual caveat that magnitude varies by species:

- **Replication-associated skew:** in many bacterial genomes, the leading strand is enriched in G over C (positive GC skew), and the skew changes sign at the origin and terminus of replication. This is commonly used computationally to predict the origin of replication.
- **Transcription-associated skew:** in many genomes, genes show strand asymmetry related to transcription-coupled repair and mutational bias.
- **Mitochondrial DNA:** a pronounced strand asymmetry exists between the two strands due to the replication mechanism and deamination patterns.

```mermaid
flowchart TD
    A["Double-stranded DNA with complementary pairing"] --> B["First parity rule: A = T, G = C across both strands"]
    A --> C["Long single-strand sequence in genomes"]
    C --> D["Second parity rule: A ≈ T, G ≈ C within one strand"]
    D --> E["Local deviations: composition skews"]
    E --> F["Replication skew: used to locate origin and terminus"]
    E --> G["Transcription skew: strand-biased mutation and repair"]
    A --> H["Species-specific AT/GC ratio"]
    H --> I["GC content varies widely between organisms"]
    A --> J["Violated by single-stranded genomes and most RNA"]
```

### Practical Applications

- **Confirming double-strandedness:** if A≈T and G≈C in a viral genome, it is likely double-stranded. If they differ, it is likely single-stranded.
- **Estimating melting temperature:** GC content correlates with duplex stability because G:C pairs have three hydrogen bonds and stronger stacking. For long DNA in standard salt, melting temperature rises with GC fraction.
- **Taxonomy and genomics:** GC content is a classic descriptor in bacterial species characterization.
- **Quality control for sequencing:** unusual deviations from expected parity in a double-stranded library can signal contamination, strand-specific bias, or errors in library prep.
- **Origin prediction:** cumulative GC skew plots help locate replication origins and termini in bacterial genomes.

An approximate empirical relationship between GC fraction and the melting temperature of long DNA in moderate salt is:

$$T_m \approx 69.3 + 0.41\,(\text{GC\%})\ \text{°C}$$

This is an approximate relationship for long DNA at a specific salt concentration (roughly 0.15 M Na⁺ in classic formulations). The coefficients vary between references, ionic conditions, and fragment lengths, so actual behavior may vary.

### Worked Example: Testing Parity in a Sequence

**Example**

The script below counts bases in a sequence, tests first-parity on a duplex (sequence plus its reverse complement), and computes single-strand skews.

```python
from collections import Counter

COMP = {"A": "T", "T": "A", "G": "C", "C": "G"}

def reverse_complement(seq: str) -> str:
    return "".join(COMP[b] for b in reversed(seq.upper()))

def composition(seq: str) -> dict:
    c = Counter(seq.upper())
    n = len(seq)
    return {b: c.get(b, 0) for b in "ATGC"} | {"n": n}

def skews(seq: str) -> dict:
    c = Counter(seq.upper())
    a, t, g, cc = c["A"], c["T"], c["G"], c["C"]
    return {
        "GC_skew": round((g - cc) / (g + cc), 3) if g + cc else 0.0,
        "AT_skew": round((a - t) / (a + t), 3) if a + t else 0.0,
        "GC_percent": round(100 * (g + cc) / len(seq), 1),
    }

strand1 = "ATGGCGGAATTGGGCCA"
duplex = strand1 + reverse_complement(strand1)  # both strands counted together

print("Strand 1 composition:", composition(strand1))
print("Strand 1 skews:", skews(strand1))
print("Duplex composition:", composition(duplex))
print("Duplex skews:", skews(duplex))
```

**Output**

```plaintext
Strand 1 composition: {'A': 4, 'T': 3, 'G': 7, 'C': 3, 'n': 17}
Strand 1 skews: {'GC_skew': 0.4, 'AT_skew': 0.143, 'GC_percent': 58.8}
Duplex composition: {'A': 7, 'T': 7, 'G': 10, 'C': 10, 'n': 34}
Duplex skews: {'GC_skew': 0.0, 'AT_skew': 0.0, 'GC_percent': 58.8}
```

The short single strand deviates from parity (G=7, C=3), as expected for a short, unconstrained sequence, because PR2 is a property of long sequences. When the strand is combined with its reverse complement, A=T and G=C exactly, demonstrating the first parity rule as a direct consequence of complementarity. The actual numbers depend on the input sequence.

### Experimental Determination of Base Composition

| Method | Principle | Notes |
| --- | --- | --- |
| Paper chromatography with UV detection (historical) | DNA hydrolyzed to bases or nucleotides, spots eluted and quantified by absorbance | The method used by Chargaff |
| HPLC and LC–MS/MS of hydrolysate | Enzymatic digestion to nucleosides, separation, and quantification | Also measures modified bases |
| Thermal denaturation (melting curve) | $T_m$ correlates with GC content | Indirect estimate |
| Buoyant density centrifugation (CsCl gradient) | Density increases with GC content | Historical method for GC estimation |
| Whole-genome sequencing | Direct counting of bases | Standard modern approach |

### Common Pitfalls

- Stating that A=T and G=C holds for any nucleic acid. It strictly holds for double-stranded DNA (and approximately for long single strands of most genomes).
- Concluding that A+T equals G+C. The rules do not constrain the AT/GC ratio, which differs among species.
- Applying the rule to RNA without substituting uracil for thymine, or without recognizing that most RNA is single-stranded.
- Treating the second parity rule as exact. It is an approximate statistical property of long sequences.
- Interpreting parity as proof of the double helix. It is consistent with base pairing, but it does not by itself establish helical geometry.
- Ignoring local skews when analyzing genomes with strong replication or transcription asymmetry.
- Confusing Chargaff's rules (a statement about composition) with base-pairing rules (a statement about molecular recognition).

**Conclusion**

Chargaff's rules summarize a simple but powerful pattern: in double-stranded DNA, adenine equals thymine and guanine equals cytosine, while the overall GC content varies between species. The first parity rule is a direct consequence of Watson–Crick complementarity, and the approximate second parity rule reflects long-term symmetric evolutionary processes acting on both strands. Together with systematic deviations such as GC skew, the rules provide both a historical foundation for the double-helix model and a practical toolkit for genome analysis, viral classification, and replication-origin prediction.

**Related Topics**

- Purines and pyrimidines: structure, tautomerism, and base pairing
- DNA double helix: A-, B-, and Z-form geometries
- Hydrogen bonding and base stacking in nucleic acid stability
- GC content, isochores, and genome composition
- DNA melting and hybridization thermodynamics
- Replication origins, leading and lagging strands, and strand asymmetry
- Genome composition skews and origin prediction
- Single-stranded DNA and RNA viruses
- Mitochondrial DNA strand asymmetry
- Historical experiments establishing DNA as genetic material
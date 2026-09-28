## Ribosome Structure


### Overview

The ribosome is a large ribonucleoprotein machine that catalyzes protein synthesis by decoding mRNA sequence into polypeptide chains. It is a ribozyme at its catalytic core — peptide bond formation is carried out by rRNA, not protein — and is composed of two unequal subunits that assemble around mRNA to form the functional translating complex. Ribosome architecture is broadly conserved across all domains of life, with prokaryotic and eukaryotic ribosomes differing primarily in size, subunit composition, and the number of accessory proteins.

### Overall Composition: Prokaryotic vs. Eukaryotic

**Key Points**

- Ribosomes are named by their **sedimentation coefficient** (Svedberg units, S), a measure of sedimentation rate during centrifugation — not a strictly additive mass measure, which is why subunit S values do not sum arithmetically to the whole ribosome's S value
- Composed of ribosomal RNA (rRNA) and ribosomal proteins in roughly equal mass proportions in bacteria, with rRNA making up a somewhat larger mass fraction in eukaryotic ribosomes

| Feature | Prokaryotic (70S) | Eukaryotic (80S) |
| --- | --- | --- |
| Whole ribosome | 70S | 80S |
| Small subunit | 30S | 40S |
| Large subunit | 50S | 60S |
| Small subunit rRNA | 16S rRNA | 18S rRNA |
| Large subunit rRNA | 23S rRNA, 5S rRNA | 28S rRNA, 5.8S rRNA, 5S rRNA |
| Small subunit proteins | ~21 proteins | ~33 proteins |
| Large subunit proteins | ~31 proteins | ~49 proteins |

```mermaid
flowchart TD
    A[Ribosome] --> B[Small Subunit]
    A --> C[Large Subunit]
    B --> D[Decoding center:<br/>mRNA-tRNA codon matching]
    C --> E[Peptidyl transferase center PTC:<br/>peptide bond formation]
    C --> F[Polypeptide exit tunnel]
    B --> G[16S/18S rRNA + proteins]
    C --> H[23S/28S + 5S rRNA + proteins]
```

### Small Subunit: The Decoding Center

The small subunit (30S in bacteria, 40S in eukaryotes) is primarily responsible for **mRNA binding and codon-anticodon fidelity checking**.

- **16S/18S rRNA** forms the structural core, including the decoding site where codon-anticodon base pairing is monitored
- **Decoding center**: Uses conserved adenine residues (notably A1492 and A1493 in bacterial 16S rRNA) that flip out to directly monitor Watson-Crick geometry of the codon-anticodon minor groove, distinguishing correct from near-cognate tRNA pairings
- In bacteria, the **Shine-Dalgarno sequence** on the mRNA base-pairs with the anti-Shine-Dalgarno sequence at the 3' end of 16S rRNA to position the start codon correctly during initiation
- In eukaryotes, the 40S subunit associates with initiation factors and scans the 5' UTR from the 7-methylguanosine cap to locate the start codon (cap-dependent scanning model)

### Large Subunit: The Catalytic Center

The large subunit (50S in bacteria, 60S in eukaryotes) houses the catalytic machinery for peptide bond formation and provides the exit path for the nascent polypeptide.

#### Peptidyl Transferase Center (PTC)

- Composed entirely of **rRNA** (23S/28S rRNA) — the ribosome functions as a **ribozyme**, with no protein side chains directly participating in the chemistry of peptide bond formation
- Catalyzes nucleophilic attack of the aminoacyl-tRNA's α-amino group on the carbonyl carbon of the peptidyl-tRNA in the P site, forming a new peptide bond and transferring the growing chain to the A-site tRNA
- Primarily achieves catalysis through **substrate positioning and entropic effects** (proximity and orientation), rather than through direct acid-base chemistry from ribosomal groups

#### Polypeptide Exit Tunnel

- A tunnel roughly 80–100 Å long spanning the large subunit, through which the nascent polypeptide passes as it emerges from the PTC
- Lined predominantly by rRNA, with some protein loops (notably uL4 and uL22) forming a constriction point implicated in monitoring nascent chain sequence and can pause translation in a phenomenon called **ribosome stalling**

### The Three tRNA Binding Sites: A, P, E

All three sites span both subunits, straddling the interface between small and large subunits.

| Site | Full Name | Function |
| --- | --- | --- |
| A site | Aminoacyl site | Accepts incoming aminoacyl-tRNA delivered by EF-Tu (bacteria) / eEF1A (eukaryotes) |
| P site | Peptidyl site | Holds tRNA attached to the growing peptide chain |
| E site | Exit site | Transiently holds deacylated tRNA before release |

**Example**

During a single elongation cycle:

$$\text{A-site charging} \rightarrow \text{Peptide bond formation} \rightarrow \text{Translocation (A→P, P→E)} \rightarrow \text{tRNA release from E site}$$

### Subunit Interface and the mRNA Channel

- The two subunits associate at an interface that forms the **mRNA channel**, through which the message threads as the ribosome translocates codon by codon
- Intersubunit bridges (RNA-RNA, RNA-protein, and protein-protein contacts) mediate the conformational changes (ratcheting) required for translocation
- Ribosomal "ratcheting" — a rotation of the small subunit relative to the large subunit — is a key conformational intermediate during EF-G/eEF2-catalyzed translocation

### GTPase-Associated Center

A structural region on the large subunit near the base of the L7/L12 stalk (bacteria) that serves as the docking site for translational GTPases:

- **EF-Tu/eEF1A**: Delivers aminoacyl-tRNA to the A site
- **EF-G/eEF2**: Catalyzes translocation of the ribosome along mRNA
- **IF2/eIF5B**: GTPase involved in initiation, promoting large subunit joining
- **RF3**: Bacterial GTPase assisting release factor recycling during termination

GTP hydrolysis at this center drives conformational proofreading steps, contributing an additional layer of fidelity beyond the initial codon-anticodon geometric check at the decoding center.

### Ribosome Assembly

- **Bacterial ribosome assembly**: Occurs co-transcriptionally in the nucleoid; rRNA processing, protein binding, and folding proceed in a hierarchical, cooperative order (established via classic Nomura assembly maps)
- **Eukaryotic ribosome assembly**: Substantially more complex, occurring across nucleolus, nucleoplasm, and cytoplasm; requires over 200 trans-acting assembly factors (helicases, GTPases, chaperones, snoRNP-guided rRNA modification complexes) and involves nucleolar rRNA processing of a single 45S/47S precursor transcript cleaved into 18S, 5.8S, and 28S rRNAs

**[Inference]** The substantially greater complexity of eukaryotic ribosome biogenesis is generally attributed to the added requirements of nuclear compartmentalization, additional quality-control checkpoints, and greater rRNA/protein content, though the full functional rationale for each individual assembly factor is not established for all of the 200+ identified factors.

### Structural Determination Methods

| Method | Contribution |
| --- | --- |
| X-ray crystallography | First atomic-resolution bacterial ribosome structures (Nobel Prize 2009: Ramakrishnan, Steitz, Yonath) |
| Cryo-electron microscopy (cryo-EM) | Enabled near-atomic resolution structures of eukaryotic ribosomes and dynamic translation intermediates without crystallization |
| Cryo-EM single-particle reconstruction | Captures multiple conformational states (pre-translocation, post-translocation, ratcheted) from a single sample |

### Antibiotic Targeting of the Ribosome

Differences between bacterial (70S) and eukaryotic cytoplasmic (80S) ribosome structure are extensively exploited by clinically important antibiotics, providing selective toxicity:

| Antibiotic | Target Site | Mechanism |
| --- | --- | --- |
| Streptomycin | 30S (16S rRNA, decoding site) | Causes misreading of mRNA |
| Tetracycline | 30S (A site) | Blocks aminoacyl-tRNA binding |
| Chloramphenicol | 50S (PTC) | Inhibits peptide bond formation |
| Erythromycin (macrolides) | 50S (exit tunnel) | Blocks nascent chain exit |
| Linezolid | 50S (PTC region) | Blocks initiator tRNA positioning |

### Ribosome Structural Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460">
<text x="400" y="28" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">Ribosome Structural Architecture (svg_diagram)</text>
<ellipse cx="400" cy="150" rx="220" ry="90" fill="#fce7f3" stroke="#9d174d" stroke-width="2" />
<text x="400" y="100" text-anchor="middle" font-size="12" font-weight="bold" fill="#831843">Large Subunit (50S/60S)</text>
<text x="400" y="118" text-anchor="middle" font-size="10" fill="#831843">23S/28S + 5S(+5.8S) rRNA</text>
<circle cx="330" cy="150" r="20" fill="#fef3c7" stroke="#92400e" stroke-width="2" />
<text x="330" y="154" text-anchor="middle" font-size="9" font-weight="bold" fill="#78350f">PTC</text>
<rect x="380" y="180" width="16" height="90" fill="#e5e7eb" stroke="#4b5563" stroke-width="1" />
<text x="460" y="230" font-size="10" fill="#374151">Exit tunnel</text>
<line x1="450" y1="225" x2="400" y2="225" stroke="#4b5563" stroke-width="1" marker-end="url(#arrow4)" />
<ellipse cx="400" cy="290" rx="180" ry="70" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="400" y="270" text-anchor="middle" font-size="12" font-weight="bold" fill="#1e3a8a">Small Subunit (30S/40S)</text>
<text x="400" y="288" text-anchor="middle" font-size="10" fill="#1e3a8a">16S/18S rRNA</text>
<text x="400" y="304" text-anchor="middle" font-size="10" fill="#1e3a8a">Decoding center</text>
<rect x="220" y="255" width="60" height="30" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="250" y="274" text-anchor="middle" font-size="10" font-weight="bold" fill="#14532d">E</text>
<rect x="300" y="245" width="60" height="30" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="330" y="264" text-anchor="middle" font-size="10" font-weight="bold" fill="#14532d">P</text>
<rect x="380" y="245" width="60" height="30" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="410" y="264" text-anchor="middle" font-size="10" font-weight="bold" fill="#14532d">A</text>
<line x1="140" y1="290" x2="660" y2="290" stroke="#000000" stroke-width="3" />
<text x="700" y="294" font-size="10" fill="#374151">mRNA</text>
</svg>

### Related Topics

- Translation initiation, elongation, and termination mechanisms in detail
- Ribosome as a ribozyme: catalytic mechanism of the peptidyl transferase center
- Ribosome biogenesis and nucleolar rRNA processing
- Co-translational protein folding and chaperone recruitment at the exit tunnel
- Ribosome stalling, quality control (RQC), and no-go decay
- Antibiotic mechanisms and ribosome-targeting drug resistance
- Specialized/heterogeneous ribosomes and translational selectivity
## Restriction Enzymes


### Overview

**Restriction enzymes** (restriction endonucleases) are bacterial and archaeal enzymes that recognize specific short DNA sequences and cleave the phosphodiester backbone at or near those sites. In nature they are the effector arm of **restriction–modification (R-M) systems**, a defense against invading DNA such as bacteriophage genomes and plasmids. In the laboratory they are the foundational tools of recombinant DNA technology, used for cloning, mapping, genotyping, library construction, and genome analysis.

**Key Points**

- Each enzyme recognizes a defined **recognition site** (usually 4–8 bp, often palindromic) and cuts at a defined position.
- Cuts can leave **sticky (cohesive) ends** or **blunt ends**, which determines how fragments can be joined.
- Host DNA is protected by **methylation** of the same recognition site; foreign unmodified DNA is cleaved.
- Reaction outcome depends on buffer, temperature, DNA purity, DNA methylation state, and enzyme concentration.
- Naming follows a standard nomenclature (genus, species, strain, order of discovery).

### Historical Development

| Period | Milestone |
| --- | --- |
| 1950s–1960s | Luria, Bertani, and Arber observe **host-controlled restriction and modification** of bacteriophage λ, in which phage grown in one strain infect another strain poorly. |
| 1968 | Meselson and Yuan isolate the first Type I restriction enzyme (EcoK). Linn and Arber describe the EcoB enzyme. |
| 1970 | Smith and Wilcox purify HindII from *Haemophilus influenzae* and show it cuts DNA at a specific sequence. |
| 1971 | Nathans and Smith use restriction enzymes to map SV40 DNA. |
| 1972–1973 | Cohen, Boyer, and colleagues use EcoRI to construct the first recombinant DNA molecules. |
| 1978 | Nobel Prize in Physiology or Medicine awarded to Arber, Nathans, and Smith. |
| 1980s–present | Hundreds of enzymes commercially available. High-fidelity engineered variants, rapid (15-minute) digestion formulations, and nicking enzymes are developed. |

### Biological Function: Restriction–Modification Systems

An R-M system has two activities acting on the same recognition sequence:

- **Restriction endonuclease (REase):** cleaves unmodified DNA at the recognition site.
- **Modification methyltransferase (MTase):** adds a methyl group to a base within the site, which blocks cleavage by the cognate REase.

Methylation patterns are inherited by daughter strands through the action of the MTase (in some systems on hemimethylated DNA after replication). Incoming DNA lacking the host methylation pattern is cleaved. Phages respond with countermeasures such as anti-restriction proteins, unusual modified bases, and sequence avoidance.

Common methylation marks:

| Base modification | Examples |
| --- | --- |
| N6-methyladenine (m6A) | Dam methylase (GATC), EcoRI MTase |
| N4-methylcytosine (m4C) | Many bacterial MTases |
| 5-methylcytosine (m5C) | Dcm methylase (CCWGG), HpaII MTase, eukaryotic CpG methylation |

### Classification

Restriction enzymes are grouped into four main types (plus additional specialized types) based on subunit composition, cofactor requirements, and cleavage behavior.

| Feature | Type I | Type II | Type III | Type IV |
| --- | --- | --- | --- | --- |
| Subunits | Multi-subunit complex (HsdR, HsdM, HsdS) with restriction, modification, and specificity functions | Typically separate REase and MTase proteins | Mod (methylation and recognition) and Res (cleavage) subunits | REase acts on modified DNA (methylated, hydroxymethylated, glucosylated) |
| Cofactors | ATP, Mg²⁺, S-adenosylmethionine (SAM) | Mg²⁺ (usually) | ATP, Mg²⁺, SAM (SAM stimulatory) | Varies, commonly GTP and Mg²⁺ |
| Cleavage position | Random, often far (hundreds to thousands of bp) from the site | At or very near the recognition site | About 25–27 bp downstream of the site | Varies, often at a distance |
| Laboratory use | Rare | Dominant | Limited | Limited (used to study modified DNA) |
| Mechanism | DNA translocation before cleavage | Direct cleavage at defined positions | Requires two sites in head-to-head orientation, translocation or collision | Cuts DNA only if it carries specific modifications |

Because Type II enzymes cut at predictable locations, they are the workhorses of molecular biology.

#### Type II Subclasses

| Subclass | Description | Example |
| --- | --- | --- |
| **IIP** | Palindromic recognition sequence, symmetric cleavage (the classic enzymes) | EcoRI, BamHI, HindIII |
| **IIA** | Asymmetric recognition sequence | FokI, BsaI |
| **IIB** | Cleaves on both sides of the recognition sequence, excising a fragment | BcgI |
| **IIC** | Combined REase and MTase in one polypeptide | HaeIV |
| **IIE / IIF** | Require two recognition sites (allosteric activation by a second site, or enzyme acts as tetramer at two sites) | NaeI, SfiI |
| **IIG** | Require SAM for activity, or carry both activities | Eco57I |
| **IIM** | Require methylated recognition sequence | DpnI |
| **IIS** | Cleave outside (at a defined distance from) an asymmetric recognition site | BsaI, BsmBI, BbsI, FokI |
| **IIT** | Heterodimeric enzymes | Bpu10I |

### Recognition Sequences and Cleavage Patterns

#### Palindromes

Most Type IIP sites are **palindromic in the biological sense**: the sequence read 5′→3′ on one strand equals the sequence read 5′→3′ on the complementary strand (a reverse-complement palindrome). This allows a symmetric dimeric enzyme to bind and cut both strands.

For example, EcoRI recognizes `GAATTC`. The reverse complement of GAATTC is also GAATTC.

#### Types of Ends

| End type | Description | Examples |
| --- | --- | --- |
| **5′ overhang (sticky)** | Staggered cut leaves single-stranded 5′ extensions | EcoRI (G^AATTC), BamHI (G^GATCC), HindIII (A^AGCTT) |
| **3′ overhang (sticky)** | Staggered cut leaves single-stranded 3′ extensions | PstI (CTGCA^G), KpnI (GGTAC^C), SacI (GAGCT^C) |
| **Blunt** | Cut at the symmetric center, no overhang | EcoRV (GAT^ATC), SmaI (CCC^GGG), PvuII (CAG^CTG), HpaI (GTT^AAC) |

```text
EcoRI (5' overhang)
5'-...G AATTC...-3'          5'-...G        AATTC...-3'
3'-...CTTAA G...-5'   --->   3'-...CTTAA        G...-5'

SmaI (blunt)
5'-...CCC GGG...-3'          5'-...CCC       GGG...-3'
3'-...GGG CCC...-5'   --->   3'-...GGG       CCC...-5'
```

Compatible cohesive ends allow ligation between fragments cut by different enzymes. For example, BamHI (G^GATCC), BglII (A^GATCT), BclI (T^GATCA), and Sau3AI (^GATC) all produce 5′-GATC overhangs and can be ligated together. The resulting hybrid junction often destroys both original sites.

#### Degenerate and Interrupted Sites

Recognition sequences can include ambiguity codes:

| Code | Bases | Code | Bases |
| --- | --- | --- | --- |
| R | A or G | N | A, C, G, or T |
| Y | C or T | W | A or T |
| S | C or G | M | A or C |
| K | G or T | B, D, H, V | Three-base combinations |

Examples: HaeIII (GG^CC), HincII (GTY^RAC), AvaI (C^YCGRG), BglI (GCCNNNN^NGGC, an interrupted palindrome), and XmnI (GAANN^NNTTC).

#### Isoschizomers and Neoschizomers

| Term | Definition | Example |
| --- | --- | --- |
| **Isoschizomers** | Different enzymes recognizing the same sequence and cutting at the same position | SphI and BbuI |
| **Neoschizomers** | Recognize the same sequence but cut at a different position | SmaI (CCC^GGG, blunt) and XmaI (C^CCGGG, sticky) |
| **Isocaudomers** | Recognize different sequences but produce identical (compatible) overhangs | BamHI, BglII, BclI, Sau3AI |
| **Heteroschizomers** | Isoschizomers with different sensitivity to methylation | MboI (blocked by Dam methylation), Sau3AI (not blocked), DpnI (requires methylation) |

### Nomenclature

Names follow the Smith–Nathans convention:

1. First letter: genus (italicized in formal usage).
2. Next two letters: species.
3. Optional letter or number: strain or serotype.
4. Roman numeral: order of discovery or characterization within that strain.

| Enzyme | Source organism | Breakdown |
| --- | --- | --- |
| **EcoRI** | *Escherichia coli* RY13 | **E**scherichia **co**li, strain **R**, **I** (first enzyme) |
| **HindIII** | *Haemophilus influenzae* Rd | **H**aemophilus **in**fluenzae, strain **d**, third enzyme |
| **BamHI** | *Bacillus amyloliquefaciens* H | **Ba**cillus **am**yloliquefaciens, strain **H**, first enzyme |
| **TaqI** | *Thermus aquaticus* | **Taq** source organism, first enzyme |
| **NotI** | *Nocardia otitidis-caviarum* | **No**cardia **ot**itidis, first enzyme |

### Molecular Mechanism of Cleavage

Type II enzymes typically function as homodimers (some as tetramers) that bind the palindromic site in a symmetric orientation.

1. **Search:** the enzyme scans DNA non-specifically (sliding, hopping, and intersegment transfer) to locate its recognition site.
2. **Recognition:** direct hydrogen bonding to base functional groups in the major groove (and some minor groove contacts) and indirect readout through DNA shape. Binding induces DNA bending or distortion and organizes the active site.
3. **Catalysis:** a Mg²⁺-dependent hydrolysis of the phosphodiester bond. Each subunit cuts one strand, producing **5′-phosphate and 3′-hydroxyl termini**.
4. **Product release.**

Most Type II enzymes share a conserved **PD…(D/E)XK catalytic motif** in an α/β nucleotidase-like core fold. Some families (for example, HNH-type or GIY-YIG-type) use different catalytic folds.

The 5′-phosphate and 3′-hydroxyl ends generated are exactly what **DNA ligase** needs to rejoin fragments. Dephosphorylation of the 5′ end (for example, with alkaline phosphatase) prevents religation of a vector.

#### Specificity and Star Activity

**Star activity** is relaxed specificity, in which an enzyme cleaves sequences similar but not identical to its canonical site. Conditions that promote star activity include:

- Excess enzyme (high units per µg DNA) or long incubation.
- Glycerol concentration above about 5% (v/v) in the final reaction, which often results from adding too much enzyme stock.
- Low ionic strength.
- Substitution of Mg²⁺ with Mn²⁺ or other divalent cations.
- Presence of organic solvents (ethanol, DMSO) or high pH.

Examples: EcoRI* cleaves AATT, and BamHI* cleaves variants such as NGATCN. High-fidelity (HF) engineered enzymes are designed to minimize star activity.

### Enzyme Units and Reaction Setup

**Definition of a unit:** One unit of a restriction enzyme is commonly defined as the amount of enzyme required to completely digest 1 µg of a standard substrate DNA (often λ DNA) in 1 hour at the recommended temperature in a 50 µL reaction. Exact definitions vary between suppliers, so consult the product literature.

Typical reaction (50 µL):

| Component | Amount |
| --- | --- |
| DNA | 0.1–1 µg (up to ~1–3 µg for plasmid preps) |
| 10× reaction buffer | 5 µL |
| Restriction enzyme | 1–10 units (commonly 10 units per µg DNA for convenience) |
| Nuclease-free water | To 50 µL |
| Incubation | 37 °C for most enzymes, 1 hour (some enzymes require other temperatures) |

**Rules of thumb:**

- Keep enzyme volume to ≤10% of the total reaction volume so that glycerol stays below ~5%.
- Digest fully, but avoid unnecessary overdigestion, which can cause star activity and nonspecific nuclease contamination effects.
- Always add enzyme last and mix gently. Keep enzymes on ice or in a cold block and return them promptly to −20 °C.
- Use higher unit amounts or longer times for substrates with many sites, supercoiled plasmids, genomic DNA, or poor-quality DNA.

#### Temperature Optima

| Enzyme | Optimal temperature |
| --- | --- |
| Most (EcoRI, BamHI, HindIII, PstI) | 37 °C |
| SmaI | 25 °C |
| TaqI | 65 °C |
| BsaI-HFv2, BsmBI | 37 °C or 55 °C (BsmBI-v2 at 55 °C), per supplier |
| ApaI | 25 °C (supplier-dependent) |

#### Buffer Components and Compatibility

Typical buffer components include Tris-HCl or Bis-Tris-propane (pH ~7.0–8.0), MgCl₂, NaCl or KCl, a reducing agent (DTT or β-mercaptoethanol), and often BSA. Manufacturers formulate "universal" or "supercompatible" buffers (for example, CutSmart-type) in which most enzymes from that supplier retain strong activity. Activity in a non-optimal buffer is reported as a percentage of maximum and can be checked in the supplier's compatibility chart.

#### Double Digests

Two enzymes can be used in one reaction if they share a compatible buffer. When no common buffer exists, options are:

- Sequential digestion with purification or buffer exchange between steps.
- Digest first with the enzyme requiring lower salt, then add salt and the second enzyme.
- Adjust conditions or use a supplier's double-digest finder tool.

Enzymes should also be checked for **minimum distance to the DNA end** and between sites. Cutting near the end of a PCR product or between two closely spaced sites can fail or be inefficient.

#### Inactivation

| Method | Notes |
| --- | --- |
| Heat (typically 65 °C or 80 °C for 20 min) | Works only for heat-labile enzymes (check the supplier). Some enzymes are not heat-inactivatable. |
| EDTA (10–20 mM final) | Chelates Mg²⁺ and stops the reaction. Interferes with subsequent Mg²⁺-dependent steps. |
| Spin column or gel purification | Removes the enzyme physically and is essential if the enzyme cannot be heat-inactivated. |
| Phenol–chloroform extraction | Effective but more laborious. |

### Sensitivity to DNA Methylation

Enzyme activity can be blocked or required by methylation of the substrate DNA.

| Methylation | Site | Blocks (examples) | Not blocked / requires |
| --- | --- | --- | --- |
| **Dam** (m6A at GATC) | *E. coli* K-12 derived strains | MboI, BclI, ClaI (when overlapping), XbaI (when overlapping), BspHI (overlapping) | Sau3AI is not blocked. DpnI cuts *only* methylated GATC. |
| **Dcm** (m5C at CCWGG) | *E. coli* K-12 | EcoRII, some overlapping sites (e.g., AvaII, StuI, ApaI in particular contexts) | BstNI is not blocked (isoschizomer-related behavior varies) |
| **CpG methylation** (mammalian, plant) | CpG dinucleotides | HpaII (blocked), NotI, SmaI, SacII, NruI (often blocked) | MspI (not blocked, isoschizomer of HpaII). Used in methylation-sensitive assays. |
| **Overlapping methylation** | Combined effect of Dam/Dcm at the site | Context-dependent | Supplier tables list "blocked", "impaired", or "not sensitive" |

Workarounds when a site is blocked:

- Propagate plasmid in a *dam⁻/dcm⁻* host (for example, *E. coli* strains that lack the Dam and Dcm MTases) so unmodified DNA is produced.
- Use an isoschizomer insensitive to the methylation.
- Use PCR products, which are unmethylated.

**Methylation-based applications:**

- Methylation-sensitive enzyme pairs (HpaII/MspI) distinguish methylated from unmethylated CpG sites.
- Methylation-dependent enzymes (e.g., DpnI) selectively digest the methylated parental template after site-directed mutagenesis, enriching for newly synthesized mutant DNA.
- Type IV enzymes (such as McrBC) cleave methylated DNA.

### Frequency of Cutting

For a random DNA sequence with equal base composition, a recognition sequence of length $n$ with no degeneracy occurs with probability $(1/4)^n$ per position, so the expected average fragment length is:

$$L = 4^n \text{ bp}$$

| Recognition length | Expected frequency | Examples |
| --- | --- | --- |
| 4 bp | About 1 per 256 bp | MspI, HaeIII, Sau3AI, AluI |
| 5 bp | About 1 per 1,024 bp | HinfI, Sau96I, AvaII |
| 6 bp | About 1 per 4,096 bp | EcoRI, BamHI, HindIII, XbaI |
| 8 bp | About 1 per 65,536 bp | NotI, SfiI (interrupted), AscI, PacI |

For degenerate sites, the probability is the product of per-position probabilities. For a site with $d_i$ allowed bases at position $i$ among $n$ positions:

$$P = \prod_{i=1}^{n} \frac{d_i}{4}, \qquad L = \frac{1}{P}$$

For example, HincII (GTYRAC) has two degenerate positions (Y: 2 bases, R: 2 bases), so $P = (1/4)^4 \times (2/4)^2 = 1/1024$.

Real genomes depart from these estimates because of:

- **Non-random base composition** (GC content).
- **Dinucleotide biases**, for example CpG depletion in vertebrates, which makes CG-containing sites (NotI, SmaI, SacII, BssHII) cut much less frequently than expected in mammalian genomes. This property makes them suitable for generating large fragments for pulsed-field gel electrophoresis and for CpG islands analysis.
- **Sequence repetition and local structure.**

#### Number of Fragments

- **Linear DNA:** $k$ cuts give $k+1$ fragments.
- **Circular DNA (for example, plasmid):** $k$ cuts (with $k \ge 1$) give $k$ fragments.

**Example**

A simulation of recognition-site mapping and digest prediction:

```python
import re
from dataclasses import dataclass

IUPAC = {"A": "A", "C": "C", "G": "G", "T": "T", "R": "[AG]", "Y": "[CT]",
         "S": "[CG]", "W": "[AT]", "K": "[GT]", "M": "[AC]",
         "B": "[CGT]", "D": "[AGT]", "H": "[ACT]", "V": "[ACG]", "N": "[ACGT]"}

@dataclass(frozen=True)
class Enzyme:
    name: str
    site: str      # recognition sequence, IUPAC allowed
    cut_top: int   # cut position on the top strand, offset from the 5' end of the site

ENZYMES = [
    Enzyme("EcoRI", "GAATTC", 1),
    Enzyme("BamHI", "GGATCC", 1),
    Enzyme("HindIII", "AAGCTT", 1),
    Enzyme("EcoRV", "GATATC", 3),
]

def revcomp(s: str) -> str:
    comp = {"A": "T", "T": "A", "G": "C", "C": "G", "R": "Y", "Y": "R",
            "S": "S", "W": "W", "K": "M", "M": "K", "B": "V", "V": "B",
            "D": "H", "H": "D", "N": "N"}
    return "".join(comp[b] for b in reversed(s))

def find_cuts(seq: str, enz: Enzyme):
    """Return top-strand cut positions (0-based index of first base after the cut).
    Both orientations are searched; palindromic sites are counted once."""
    seq = seq.upper()
    pat = "".join(IUPAC[b] for b in enz.site)
    cuts = set()
    # lookahead so overlapping sites are still found
    for m in re.finditer(f"(?=({pat}))", seq):
        cuts.add(m.start() + enz.cut_top)
    rc = revcomp(enz.site)
    if rc != enz.site:  # non-palindromic: scan reverse-complement orientation too
        rc_pat = "".join(IUPAC[b] for b in rc)
        for m in re.finditer(f"(?=({rc_pat}))", seq):
            cuts.add(m.start() + len(enz.site) - enz.cut_top)
    return sorted(cuts)

def digest(seq: str, enzymes, circular=False):
    cuts = sorted({c for e in enzymes for c in find_cuts(seq, e)})
    n = len(seq)
    if not cuts:
        return [n]
    if circular:
        frags = [b - a for a, b in zip(cuts, cuts[1:])]
        frags.append(n - cuts[-1] + cuts[0])   # wrap-around fragment
    else:
        bounds = [0] + cuts + [n]
        frags = [b - a for a, b in zip(bounds, bounds[1:])]
    return sorted(frags, reverse=True)

seq = ("ATGC" * 20 + "GAATTC" + "CGTA" * 25 + "GGATCC" + "TTAA" * 30 + "AAGCTT" + "GCAT" * 15)
print("Length:", len(seq))
for e in ENZYMES:
    print(e.name, "cuts at", find_cuts(seq, e))
print("EcoRI + BamHI, linear:  ", digest(seq, ENZYMES[:2]))
print("EcoRI + BamHI, circular:", digest(seq, ENZYMES[:2], circular=True))
```

**Output**

```text
Length: 410
EcoRI cuts at [81]
BamHI cuts at [187]
HindIII cuts at [309]
EcoRV cuts at []
EcoRI + BamHI, linear:   [223, 106, 81]
EcoRI + BamHI, circular: [304, 106]
```

The simulation reports top-strand cut positions only. Real overhang products also depend on the bottom-strand cut position, and on methylation and star-activity effects not modeled here.

### Experimental Applications

#### Restriction Mapping

A **restriction map** records the positions of enzyme sites along a DNA molecule. Maps are built by comparing fragment sizes from single and double digests, and by partial digestion. Mapping was historically used to characterize plasmids, phages, and genomic clones, and is still used to verify constructs. Fragment sizes are estimated from gel migration against a DNA ladder, where migration distance is approximately linear in $\log_{10}$(size).

**Example**

A 5,000 bp circular plasmid has one EcoRI site and one BamHI site.

| Digest | Fragments observed | Interpretation |
| --- | --- | --- |
| EcoRI | 5,000 bp | One site (circle linearized) |
| BamHI | 5,000 bp | One site |
| EcoRI + BamHI | 3,800 bp + 1,200 bp | The sites are 1,200 bp apart (or 3,800 bp apart the other way around the circle) |

A third digest with a site-specific enzyme or an asymmetrically placed second enzyme resolves which arc contains a feature of interest.

#### Cloning (Restriction–Ligation Cloning)

```mermaid
flowchart TD
    A["Vector plasmid with MCS"] --> C["Digest with enzyme(s)"]
    B["Insert: PCR product or fragment with matching sites"] --> D["Digest with the same enzyme(s)"]
    C --> E["Optional: dephosphorylate vector with phosphatase"]
    E --> F["Purify vector and insert: gel or column"]
    D --> F
    F --> G["Ligate with T4 DNA ligase"]
    G --> H["Transform competent E. coli"]
    H --> I["Select colonies: antibiotic, blue-white, colony PCR"]
    I --> J["Verify: diagnostic digest and sequencing"]
```

Design principles:

- **Directional cloning:** using two different enzymes with incompatible ends forces the insert to enter in one orientation and prevents vector self-ligation.
- **Single-enzyme cloning:** compatible ends on both vector and insert can ligate in either orientation, and the vector can self-close. Dephosphorylation of the vector reduces self-ligation.
- **Blunt-end cloning:** lower ligation efficiency, no orientation control. Usually needs higher DNA concentration, more ligase, or PEG.
- **PCR-product cloning:** include recognition sites in the primer 5′ tails, and add several extra bases upstream (a "clamp") so enzymes can bind and cut near the DNA end. Cutting efficiency near a terminus varies by enzyme.
- Check that the enzyme **does not cut inside the insert** and that no site conflicts exist in the vector.
- Account for reading frame at junctions when cloning coding sequences.

**Example**

Ligation ratio calculation for a vector and insert mixed at a defined molar ratio:

$$\text{ng insert} = \frac{\text{ng vector} \times L_{\text{insert}}}{L_{\text{vector}}} \times R$$

where $L$ is length in bp and $R$ is the desired insert:vector molar ratio. For 50 ng of a 3,000 bp vector, a 600 bp insert, and $R = 3$:

$$\text{ng insert} = \frac{50 \times 600}{3000} \times 3 = 30 \text{ ng}$$

**Output**

Approximately 30 ng of insert should be added to the ligation reaction. A common practice is to test ratios from 1:1 to 10:1 for difficult constructs.

#### Golden Gate Assembly (Type IIS Enzymes)

Type IIS enzymes such as **BsaI**, **BsmBI/Esp3I**, **BbsI**, and **SapI** cut outside their recognition site, so the overhang sequence is user-defined. Designing recognition sites that point *away* from the fragment of interest means the sites are removed from the final product. Digestion and ligation can be performed in the same tube with cycling between digestion and ligation temperatures, which drives the reaction toward correctly assembled, site-free products. This enables **scarless, ordered, multi-fragment assembly** and underlies modular cloning standards such as MoClo and GoldenBraid.

```text
BsaI site: GGTCTC(N)1^ , cuts bottom strand (N)5

5'- ...GGTCTC N^NNNN ...-3'      NNNN = user-designed 4-nt overhang
3'- ...CCAGAG N NNNN^...-5'
```

#### Diagnostic Digests and Genotyping

- **RFLP (Restriction Fragment Length Polymorphism):** a sequence variant that creates or destroys a restriction site changes the fragment pattern. Historically used for linkage mapping and paternity and forensic testing.
- **PCR-RFLP (CAPS, cleaved amplified polymorphic sequences):** PCR amplification of a locus followed by digestion to genotype single-nucleotide variants. It is inexpensive and does not require sequencing.
- **dCAPS:** primers with intentional mismatches create a site artificially in one allele.
- **Plasmid verification:** a diagnostic digest with one or two enzymes confirms insert presence, orientation, and approximate size.

#### Southern Blotting

Genomic DNA is digested, resolved on an agarose gel, transferred to a membrane, and hybridized with a labeled probe. Restriction fragment patterns reveal gene copy number, rearrangements, or methylation state (when combined with methylation-sensitive enzymes).

#### Genomic Library Construction and Partial Digests

For libraries with large inserts, genomic DNA is **partially digested** with a frequent cutter (for example, Sau3AI or MboI) by limiting enzyme amount, incubation time, or temperature, which yields overlapping fragments in a desired size range. The fragments can be cloned into BamHI-cut vectors, since the GATC overhang is compatible.

#### Reduced-Representation Sequencing

**RAD-seq, GBS (genotyping-by-sequencing), ddRAD, and RRBS** use restriction enzymes to reduce genome complexity. Only fragments adjacent to restriction sites are sequenced, giving thousands of markers at low cost without a reference genome. RRBS uses MspI (CCGG) to enrich CpG-rich regions for methylation profiling. Marker density depends on enzyme choice, genome size, and GC content, and **restriction-site polymorphism can cause allele dropout**.

#### Pulsed-Field Gel Electrophoresis (PFGE)

Rare-cutting enzymes (NotI, SfiI, AscI, SmaI, XbaI) produce large fragments resolved in agarose with alternating electric field orientation. Samples are embedded in agarose plugs to prevent shearing. Used for bacterial strain typing, genome size estimation, and physical mapping.

#### CRISPR and Genome Editing Verification

Restriction digestion of PCR amplicons can detect edits when the editing event creates or destroys a restriction site, and it is a rapid screen before sequencing. For example, in T7E1-style or RFLP-based assays, loss of a site indicates modification.

#### Methylation Analysis

- **HpaII/MspI pair:** both cut CCGG, but HpaII is blocked by CpG methylation of the internal cytosine while MspI is not. Differences in digestion patterns report methylation.
- **McrBC:** cleaves methylated DNA.
- **Bisulfite-conversion followed by restriction analysis** (for example, COBRA) detects methylation-dependent site retention or loss.

### Engineered and Specialty Restriction Enzymes

| Category | Description | Utility |
| --- | --- | --- |
| **High-fidelity (HF) enzymes** | Engineered to reduce star activity, often active in a single universal buffer | Reliable digests with extended incubation or excess enzyme |
| **Time-saver / fast digest enzymes** | Optimized for complete digestion in 5–15 minutes | Rapid cloning screens |
| **Nicking enzymes (nickases)** | Cleave only one strand (for example, Nt.BstNBI, Nb.BsmI) | Strand displacement amplification, nicking-based cloning, sequencing library methods |
| **Homing endonucleases** | Very long recognition sites (12–40 bp) (for example, I-SceI, PI-SceI) | Extremely rare cutting, genome engineering, and double-strand break induction |
| **Methylation-dependent enzymes** | DpnI, McrBC, MspJI family | Epigenetic assays, template removal |
| **Designer nucleases** | ZFNs, TALENs (FokI cleavage domain fused to a DNA-binding domain), and CRISPR-Cas systems | Programmable cleavage for genome editing. The FokI domain from a natural Type IIS enzyme is repurposed in ZFNs and TALENs. |
| **Thermostable enzymes** | TaqI, BstNI, BsaI-HFv2 (for some applications) | Reaction at higher temperature reduces secondary structure and star activity in some contexts |

### Practical Considerations and Best Practices

#### DNA Substrate Quality

- Contaminants such as salts, ethanol, phenol, EDTA, SDS, and proteins can inhibit digestion. Purify DNA if needed (spin column, ethanol precipitation).
- Residual EDTA from TE buffer chelates Mg²⁺, so keep the DNA volume to a modest fraction of the reaction.
- PCR products may need cleanup before digestion because polymerase buffers can interfere.
- **Supercoiled plasmids** are often digested more slowly than linear DNA, so more enzyme or longer times may help. Some enzymes are sensitive to supercoiling or need multiple sites (SfiI, NaeI, and others in the IIE class).

#### Site-Specific Cautions

- **Cutting near ends:** Enzymes need extra bases flanking the site for efficient cleavage. Suppliers publish tables of the minimum number of flanking bases required for cutting of oligonucleotides or PCR products.
- **Star activity:** minimize by using high-fidelity enzymes, lower enzyme amounts, and shorter incubations.
- **Partial digestion:** can result from methylation, site context, insufficient enzyme, or a reaction that is not at the optimal temperature or buffer.
- **Overlapping sites:** adjacent or overlapping sites for two enzymes may prevent simultaneous cleavage.
- **Compatible-end ligations:** ligating compatible but non-identical overhangs creates hybrid sites that may not be recut.

#### Storage

- Enzymes are typically stored at −20 °C in ~50% glycerol (check specific manufacturer instructions).
- Avoid frost-free freezers because of temperature cycling.
- Do not vortex, and avoid repeated warming.
- Buffers containing DTT should be stored aliquoted at −20 °C because DTT degrades.

### Troubleshooting

| Problem | Likely causes | Remedies |
| --- | --- | --- |
| **No digestion** | Inactive enzyme, wrong buffer, inhibitors in DNA, methylation blocking, no site present, EDTA carryover | Test enzyme on control DNA (for example, λ DNA), repurify DNA, use correct buffer, check methylation sensitivity, check sequence for the site |
| **Partial digestion** | Too little enzyme or time, supercoiled substrate, suboptimal temperature or buffer, site near end, impaired site (methylation) | Increase units or time, check supplier conditions, use HF enzyme, use dam⁻/dcm⁻ DNA |
| **Unexpected extra bands** | Star activity, contaminating nuclease, additional sites, incomplete digestion, plasmid topoisomers, mixed plasmid populations | Reduce enzyme, shorten time, lower glycerol, use HF enzyme, rerun on gel after purification, inspect sequence |
| **Smeared digest** | Nuclease contamination, degraded DNA, overloaded gel, protein bound to DNA | Fresh DNA prep, remove proteins (add SDS or proteinase K before loading), reduce loading |
| **Failure to ligate after digest** | Incomplete digestion, 5′ phosphate loss, enzyme not inactivated, lack of compatible ends, damaged ends from UV exposure during gel extraction | Verify with test ligation, inactivate or purify enzyme, avoid prolonged UV, use blue-light imaging |
| **Low cloning efficiency** | Vector self-ligation, poor transformation, wrong insert:vector ratio | Dephosphorylate vector, test ratios, use controls (vector-only ligation) |
| **Digest of PCR product fails** | Site too close to end, leftover polymerase buffer inhibitors, wrong primer design | Add clamp bases, purify the PCR product, redesign the primers |
| **Non-reproducible results** | Enzyme aliquots degraded, pipetting inaccuracy, glycerol over-addition | Use fresh aliquots, master mixes, verify pipettes |

**Key Points**

- Type II enzymes cut at or near defined recognition sites and are the main laboratory enzymes; Type IIS enzymes cut outside their sites and enable Golden Gate assembly.
- Sticky ends (5′ or 3′ overhangs) permit directional, efficient cloning; blunt ends offer flexibility with lower efficiency.
- Isoschizomers, neoschizomers, and isocaudomers allow flexibility in experimental design.
- Methylation (Dam, Dcm, CpG) can block cleavage and can be exploited for epigenetic assays.
- Star activity arises from non-optimal conditions and is reduced with high-fidelity enzymes and proper reaction setup.
- Expected fragment size scales as $4^n$ for an $n$-bp non-degenerate site, but real genomes deviate because of composition and dinucleotide bias.
- Applications extend from cloning and mapping to RFLP, genotyping, reduced-representation sequencing, PFGE, and methylation profiling.

**Conclusion**

Restriction enzymes evolved as bacterial defenses against foreign DNA and became essential tools that made recombinant DNA technology possible. Their defining feature, sequence-specific cleavage that generates reproducible, ligatable ends, underlies cloning, DNA mapping, genotyping, library construction, and epigenetic analysis. Although programmable nucleases and PCR- or recombination-based assembly methods now complement them, restriction enzymes remain indispensable for diagnostic digests, Golden Gate assembly, reduced-representation sequencing, and routine construct verification. Effective use depends on understanding recognition sequences, end types, buffer and temperature requirements, methylation sensitivity, and the conditions that lead to star activity. Exact conditions vary between enzyme suppliers and lots, so consult the product documentation for each enzyme.

**Related Topics**

- DNA ligases and ligation chemistry
- Plasmid vectors and multiple cloning sites
- Golden Gate, Gibson, and other assembly methods
- Agarose gel electrophoresis and fragment sizing
- PCR and primer design with restriction sites
- RFLP, CAPS, and molecular marker analysis
- DNA methylation and epigenetic assays
- Reduced-representation sequencing (RAD-seq, GBS, RRBS)
- Homing endonucleases, ZFNs, TALENs, and CRISPR-Cas systems
- Bacterial defense systems (CRISPR, BREX, DISARM, abortive infection)
- Pulsed-field gel electrophoresis and physical mapping
- Alkaline phosphatase and DNA end modification
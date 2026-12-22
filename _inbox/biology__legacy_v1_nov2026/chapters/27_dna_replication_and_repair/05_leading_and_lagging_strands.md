## Leading and Lagging Strands


### Overview

At a replication fork, the two antiparallel parental strands are copied simultaneously, but DNA polymerases can extend a primer only in the **5'→3' direction**. This single biochemical constraint forces the two new strands to be made by different strategies. The **leading strand** is synthesized continuously in the same direction as fork movement. The **lagging strand** is synthesized discontinuously, as a series of short segments called **Okazaki fragments**, each made in the direction opposite to fork movement and later joined together.

The two strands are defined relative to the direction in which the fork advances, not by any intrinsic property of the DNA. At a bidirectional origin, each parental strand serves as a leading-strand template for one fork and a lagging-strand template for the other.

**Key Points**

- Polymerases extend only 3'-OH ends, so new DNA grows 5'→3' on both daughter strands.
- The **leading-strand template** has its 3' end pointing toward the fork's direction of travel, so synthesis is continuous and needs one primer per origin per fork.
- The **lagging-strand template** has its 5' end pointing toward the direction of travel, so synthesis is discontinuous and needs a new primer for every Okazaki fragment.
- Okazaki fragments are about 1000–2000 nt in bacteria and about 100–200 nt in eukaryotes (approximate values).
- Fragment maturation requires primer removal, gap filling, and nick sealing by DNA ligase.
- Leading and lagging strand synthesis are coordinated within the replisome, described by the **trombone model**.
- Discontinuous synthesis creates strand asymmetries in mutation, repair, and nucleotide composition that are used experimentally (for example, GC skew, strand-specific mutation signatures, and Okazaki fragment sequencing).

### The Geometric Problem

#### Antiparallel Strands and Polymerase Directionality

Each strand of a duplex runs in the opposite chemical direction to its partner. The helicase opens the fork in one direction, so one template strand presents its 3' end toward the fork, and the other presents its 5' end.

| Property | Leading strand | Lagging strand |
| --- | --- | --- |
| Template orientation relative to fork direction | Template read 3'→5' in the direction of fork movement | Template read 3'→5' in the direction away from the fork |
| Direction of new-strand synthesis | 5'→3', same direction as fork movement | 5'→3', opposite to fork movement |
| Continuity | Continuous | Discontinuous (Okazaki fragments) |
| Primers needed | One initial primer per fork (plus repriming after stalls) | One primer per Okazaki fragment |
| Template strand encircled by helicase | Eukaryotic CMG: leading-strand template (3'→5' translocation) | Bacterial DnaB: lagging-strand template (5'→3' translocation) |
| Main bacterial polymerase | Pol III holoenzyme | Pol III holoenzyme |
| Main eukaryotic polymerase (prevailing model) | Pol ε | Pol δ (with Pol α-primase for priming) |

```mermaid
flowchart LR
    A["Parental duplex"] --> B["Replication fork"]
    B --> C["Leading-strand template: 3' end toward fork direction"]
    B --> D["Lagging-strand template: 5' end toward fork direction"]
    C --> E["Continuous 5' to 3' synthesis in fork direction"]
    D --> F["Repeated priming and short 5' to 3' segments"]
    F --> G["Okazaki fragments"]
    G --> H["Primer removal, gap fill, ligation"]
    E --> I["Intact daughter strand"]
    H --> I
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" font-family="sans-serif" font-size="12">
<title>Leading and Lagging Strand Synthesis (svg_diagram)</title>
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Leading and Lagging Strand Synthesis (svg_diagram)</text>
<line x1="40" y1="170" x2="200" y2="170" stroke="currentColor" stroke-width="2" />
<line x1="40" y1="200" x2="200" y2="200" stroke="currentColor" stroke-width="2" />
<text x="40" y="160" fill="currentColor">Parental duplex</text>
<circle cx="215" cy="185" r="14" fill="none" stroke="currentColor" stroke-width="2" />
<text x="215" y="210" text-anchor="middle" fill="currentColor">helicase</text>
<line x1="229" y1="178" x2="520" y2="92" stroke="currentColor" stroke-width="2" />
<text x="525" y="86" fill="currentColor">Lagging-strand template (5' end toward fork)</text>
<line x1="229" y1="192" x2="520" y2="290" stroke="currentColor" stroke-width="2" />
<text x="525" y="296" fill="currentColor">Leading-strand template (3' end toward fork)</text>
<line x1="300" y1="262" x2="470" y2="262" stroke="currentColor" stroke-width="3" marker-end="url(#arr)" />
<text x="300" y="252" fill="currentColor">Leading strand: 5' to 3', continuous</text>
<line x1="330" y1="128" x2="290" y2="128" stroke="currentColor" stroke-width="3" marker-end="url(#arr)" />
<line x1="400" y1="108" x2="360" y2="108" stroke="currentColor" stroke-width="3" marker-end="url(#arr)" />
<line x1="470" y1="88" x2="430" y2="88" stroke="currentColor" stroke-width="3" marker-end="url(#arr)" />
<text x="250" y="60" fill="currentColor">Lagging strand: Okazaki fragments, each 5' to 3' (arrowheads at 3' ends)</text>
<line x1="60" y1="330" x2="200" y2="330" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="210" y="334" fill="currentColor">Direction of fork movement is toward the parental duplex on the left; schematic not to scale</text>
</svg>

The cartoon is orientation-simplified. The key relationship is that the lagging-strand fragments are made away from the fork, so the oldest fragment lies farthest from the helicase and the newest primer is placed closest to it.

### Discovery and Experimental Evidence

#### Discontinuous Synthesis (Okazaki, 1968)

Reiji and Tsuneko Okazaki pulse-labeled *E. coli* with $^3$H-thymidine for seconds and examined the size of newly made DNA after denaturation. Short labeled fragments (about 1000–2000 nt) appeared first, and these were chased into high-molecular-weight DNA with longer incubation. This indicated that at least part of nascent DNA is made as short pieces that are subsequently joined.

#### Supporting Evidence

| Evidence | Observation | Interpretation |
| --- | --- | --- |
| Pulse-chase of nascent DNA | Short fragments appear in a short pulse and move into long DNA after a chase | Short fragments are intermediates |
| DNA ligase-deficient mutants (for example, *E. coli lig* ts, yeast *cdc9*) | Short DNA fragments accumulate | Ligase joins the fragments |
| Pol I 5'→3' exonuclease and RNase H/FEN1 mutants | Defects in primer removal and fragment joining | Primer removal is required to complete maturation |
| Uracil-incorporation experiments (*dut ung* mutants) | Excess uracil in DNA is removed by uracil-DNA glycosylase, which creates breaks and exaggerates small fragments | Early work showed that some short pieces arose from repair and not only discontinuous synthesis, which led to clarification of the model |
| Okazaki fragment sequencing (OK-seq) | Strand polarity of fragments is reversed on either side of an origin | Directly maps fork direction and origin location |
| Ribonucleotide-mapping and polymerase-variant mutation signatures | Different strand biases for different polymerase alleles | Supports polymerase division of labor |

Early debate about whether the leading strand is also made discontinuously is now resolved for cellular replication in the sense that the leading strand is made essentially continuously, with occasional repriming after lesions or stalls [Inference: low-level discontinuity on the leading strand is expected, particularly after DNA damage].

### Leading-Strand Synthesis

1. **Priming at the origin.** After helicase activation, primase (DnaG in bacteria; Pol α-primase in eukaryotes) synthesizes a short RNA primer on each leading-strand template.
2. **Clamp loading.** The clamp loader (γ/τ complex or RFC) loads the sliding clamp (β clamp or PCNA) at the primer–template junction.
3. **Processive extension.** The leading-strand polymerase (Pol III core; Pol ε in eukaryotes) extends the primer continuously behind the helicase.
4. **Helicase coupling.** The polymerase stays near the helicase (via τ–DnaB in bacteria; via direct binding of Pol ε to CMG in eukaryotes), which keeps the leading-strand template from being exposed for long.

Because the helicase and polymerase move together, little single-stranded leading-strand template is exposed in normal conditions. If the leading polymerase stalls at a lesion, the helicase can continue for a short distance (**helicase–polymerase uncoupling**), exposing single-stranded DNA that triggers checkpoint signaling and restart pathways such as repriming (PrimPol in eukaryotes, DnaG in bacteria).

### Lagging-Strand Synthesis

#### The Okazaki Fragment Cycle

1. **Template exposure.** The helicase advances and exposes a stretch of lagging-strand template, which is coated with SSB or RPA.
2. **Priming.** Primase is recruited at the fork (DnaB–DnaG interaction in bacteria; Pol α-primase bound to CMG via Ctf4/AND-1 in eukaryotes) and lays down an RNA primer. In eukaryotes, Pol α extends the primer by about 20 nt of DNA, which yields an RNA–DNA primer of roughly 30 nt total.
3. **Clamp loading.** The clamp loader replaces Pol α or primase at the primer–template junction and loads a sliding clamp.
4. **Elongation.** The lagging-strand polymerase (Pol III core; Pol δ in eukaryotes) extends the primer 5'→3' away from the fork until it reaches the 5' end of the previous Okazaki fragment.
5. **Recycling.** The polymerase is released, and the clamp is left behind on the DNA. The polymerase is then recycled to a new primer closer to the fork.
6. **Maturation.** Primers are removed, the gap is filled, and the nick is sealed.

```mermaid
flowchart TD
    A["Helicase exposes lagging-strand template; SSB or RPA binds"] --> B["Primase synthesizes RNA primer"]
    B --> C["Eukaryotes: Pol alpha extends primer with short DNA"]
    C --> D["Clamp loader loads sliding clamp"]
    D --> E["Lagging polymerase extends 5' to 3' away from fork"]
    E --> F["Polymerase reaches previous fragment and is released"]
    F --> G["Primer removal and gap filling"]
    G --> H["DNA ligase seals nick"]
    F -.-> B
```

#### Okazaki Fragment Maturation

| Step | Bacteria | Eukaryotes |
| --- | --- | --- |
| Primer removal | Pol I 5'→3' exonuclease (nick translation) and RNase HI | Pol δ strand displacement creates a flap; FEN1 cleaves it; RNase H2 removes internal RNA |
| Gap filling | Pol I polymerase activity | Pol δ |
| Long-flap processing | Not a major pathway | Dna2 nuclease/helicase with RPA-coated flaps, followed by FEN1 |
| Nick sealing | DNA ligase LigA (NAD$^+$-dependent) | DNA ligase 1 (ATP-dependent), acting with PCNA |

In eukaryotes, Pol δ often displaces one to a few nucleotides of the downstream fragment, creating a short flap that FEN1 cleaves. Repeated cycles of displacement and cleavage are described as **nick translation** that removes the lower-fidelity DNA synthesized by Pol α. [Inference: the extent of this process in vivo determines how much Pol α-synthesized DNA remains in the genome and is debated.]

#### Nucleosome Assembly on Lagging Strand

In eukaryotes, the size of Okazaki fragments (about 150–200 nt) is close to the nucleosome repeat length. Okazaki fragment sequencing patterns show periodicity that correlates with nucleosome positions, which indicates that nucleosome assembly on the lagging strand is coupled to fragment synthesis and maturation. Histone chaperones (CAF-1 with PCNA) help to deposit histones on newly synthesized DNA [Inference: the relationship between nucleosome positioning and fragment length is well supported but may vary by organism and context].

### Coordination: The Trombone Model

Both strands are replicated at the same average rate, even though the lagging strand is synthesized in the direction opposite to fork movement. In the **trombone model**, the lagging-strand template forms a loop that extends behind the replisome.

- As the helicase advances, the loop grows.
- The lagging polymerase extends its primer, keeping pace with the fork by feeding the template through its active site.
- When the polymerase reaches the previous fragment (or on a priming signal), it is released, the loop collapses, and the polymerase rebinds the next primer near the fork.

The resulting loop length is on the order of the Okazaki fragment size, which links fragment size to replisome dynamics.

#### Bacterial Pol III Holoenzyme

The Pol III holoenzyme is a dimeric or trimeric assembly of Pol III cores held together by τ subunits within a clamp loader complex (τ₃δδ'χψ or related forms). The τ subunits also bind DnaB, which links polymerases to the helicase. A third core is thought to provide extra capacity for lagging-strand synthesis in some models. Single-molecule experiments show that polymerases exchange dynamically with the replisome, so the cartoon of permanent dimeric attachment is simplified [Inference: stoichiometry and exchange rates vary among experiments and models].

#### Eukaryotic Replisome

| Component | Position and role |
| --- | --- |
| CMG helicase | Leads the fork; encircles leading-strand template |
| Pol ε | Bound to CMG; leading-strand synthesis |
| Ctf4/AND-1 trimer | Hub connecting CMG to Pol α-primase and other factors |
| Pol α-primase | Starts leading and lagging strands |
| PCNA and RFC | Clamp and clamp loader for both strands |
| Pol δ | Lagging-strand extension and fragment maturation |
| Tof1–Csm3 (TIMELESS–TIPIN) and Mrc1 (Claspin) | Fork protection and coordination |
| RPA | Binds single-stranded lagging-strand template |

#### Polymerase Switching and Fragment Size

Cycles of lagging-strand polymerase release depend on collisions between the extending polymerase and the 5' end of the downstream fragment (the "collision release" model) and on signals associated with priming (the "signaling" model). The two are not mutually exclusive, and evidence for both has been presented for bacterial and eukaryotic systems [Inference: relative contributions are still under study].

### Quantitative Aspects

#### Number of Primers and Fragments

For a replicon of length $L$ with a mean Okazaki fragment length $\ell$ synthesized from one origin by two forks, the approximate number of lagging-strand fragments is:

$$N_{\text{OF}} \approx \frac{L}{\ell}$$

because each fork makes one lagging strand covering half of the replicon (and each half of the replicon has lagging synthesis for one of the two parental strands), so across both forks the total lagging-strand length is approximately $L$.

For the *E. coli* chromosome ($L = 4.64 \times 10^6$ bp, $\ell \approx 1500$ nt), this gives about 3100 Okazaki fragments. For the human diploid genome ($6.4 \times 10^9$ bp, $\ell \approx 150$ nt), the number is on the order of $4 \times 10^7$ fragments per S phase, although the exact numbers depend on assumptions [Inference: values are order-of-magnitude estimates].

#### Priming Burden and Fork Rate

If the fork moves at speed $v$ and the lagging strand is primed once per fragment of length $\ell$, the priming frequency per fork is:

$$f_{\text{prime}} = \frac{v}{\ell}$$

For *E. coli* ($v \approx 1000$ nt/s, $\ell \approx 1500$ nt) this is about 0.7 primers per second per fork. For a human fork ($v \approx 25$ nt/s, $\ell \approx 150$ nt) it is about 0.17 primers per second.

#### Okazaki Fragment Size Relationship

The loop size grows during fragment synthesis, and the average fragment length can be viewed as the product of fork speed and the time between priming events:

$$\ell \approx v \cdot t_{\text{cycle}}$$

where $t_{\text{cycle}}$ is the average time between successive primer syntheses (or polymerase release events). Modulating primase activity or polymerase release changes $\ell$, which has been seen experimentally (for example, altered primase concentration or DnaB–DnaG interaction affects fragment size).

**Example**

The following Python script estimates fragment numbers, priming frequency, and RNA primer content under idealized assumptions. Inputs are illustrative approximations.

```python
def lagging_stats(genome_bp, fragment_nt, fork_nt_per_s, primer_rna_nt, forks=2):
    """Idealized lagging-strand statistics for a replicon copied by `forks` forks.

    genome_bp: total DNA copied (bp)
    fragment_nt: mean Okazaki fragment length (nt)
    fork_nt_per_s: fork rate (nt/s)
    primer_rna_nt: RNA primer length (nt)
    """
    n_fragments = genome_bp / fragment_nt
    primers_per_s_per_fork = fork_nt_per_s / fragment_nt
    rna_total_nt = n_fragments * primer_rna_nt
    rna_fraction = primer_rna_nt / fragment_nt
    return n_fragments, primers_per_s_per_fork, rna_total_nt, rna_fraction

systems = {
    "E. coli": dict(genome_bp=4.64e6, fragment_nt=1500, fork_nt_per_s=1000, primer_rna_nt=11),
    "Human (diploid, haploid-equivalent per strand)": dict(genome_bp=6.4e9, fragment_nt=150, fork_nt_per_s=25, primer_rna_nt=10),
}

for name, kw in systems.items():
    n, f, rna, frac = lagging_stats(**kw)
    print(f"{name}")
    print(f"  Okazaki fragments : {n:,.0f}")
    print(f"  Primers/s/fork    : {f:.2f}")
    print(f"  Total RNA primed  : {rna:,.0f} nt")
    print(f"  RNA fraction/frag : {frac*100:.2f}%")
```

**Output**

```text
E. coli
  Okazaki fragments : 3,093
  Primers/s/fork    : 0.67
  Total RNA primed  : 34,027 nt
  RNA fraction/frag : 0.73%
Human (diploid, haploid-equivalent per strand)
  Okazaki fragments : 42,666,667
  Primers/s/fork    : 0.17
  Total RNA primed  : 426,666,667 nt
  RNA fraction/frag : 6.67%
```

The calculation treats the lagging strand as covering the whole replicated length once. Because only half of the newly made DNA (one strand per fork) is lagging, the real fragment count is similar to this order of magnitude but depends on how the replicon is partitioned and on the lagging-strand fraction. In practice, fragment size distributions are broad, so these numbers are averages.

### Biological Consequences of Strand Asymmetry

#### Compositional Skew

In many bacteria, the leading strand is enriched in G over C (positive GC skew, $\text{skew}=(G-C)/(G+C)$) and, in some species, in T over A. The skew changes sign at the origin and terminus because the leading strand switches from one parental strand to the other at those points. The asymmetry arises from strand-specific differences in mutation and repair, for example differential cytosine deamination while the lagging-strand template is transiently single-stranded, and transcription–replication orientation biases. Skew is used computationally to predict origins and termini [Inference: skew magnitude and direction vary among genomes and are affected by gene orientation and horizontal transfer].

#### Strand-Specific Mutation and Ribonucleotide Patterns

| Observation | Explanation |
| --- | --- |
| Polymerase mutator alleles (for example, yeast *pol2-M644G* and *pol3-L612M*) produce characteristic strand-specific base substitution patterns | Provides evidence that Pol ε is predominantly leading-strand and Pol δ lagging-strand |
| Ribonucleotide incorporation maps differ for leading and lagging strands | Polymerase-specific steric gate properties lead to different rNMP incorporation patterns, and RNase H2-deficient strains reveal strand bias |
| Increased mutation at the replication timing and strand context | Lagging-strand template single-stranded exposure and repair efficiency can differ from leading |
| Cancer mutational signatures (for example, replication-strand asymmetry in some signatures) | Reflect biased mutational processes relative to the direction of replication |

#### Lagging-Strand Vulnerabilities

The lagging strand exposes more single-stranded template and requires many primer–removal events, which has several consequences:

- **Single-stranded exposure** of the lagging-strand template increases susceptibility to deamination, APOBEC-family cytosine deaminase activity, and secondary structure formation.
- **Repetitive trinucleotide sequences** (for example, CAG and CTG repeats) can form hairpins within flaps during maturation, which contributes to repeat expansions and contractions.
- **Defects in maturation** (for example, FEN1 or ligase 1 mutations) cause genome instability.
- **Unligated nicks** can persist and promote strand breaks during subsequent cell cycle events.

#### Leading-Strand Vulnerabilities

The leading strand is replicated by a single, highly processive polymerase. A lesion on the leading-strand template can stall the polymerase and uncouple helicase and polymerase, which exposes a long stretch of single-stranded DNA until repriming or repair occurs. This is one reason PrimPol-dependent repriming and fork protection pathways are important.

### Termination, Telomeres, and the End-Replication Problem

The lagging strand has an inherent difficulty at the ends of linear chromosomes. After removal of the terminal RNA primer, no upstream 3'-OH exists to prime filling of the resulting gap. The result is progressive shortening of the 3' overhang of the lagging-strand daughter, the **end-replication problem**. Most eukaryotes solve it using **telomerase**, which extends the 3' end of the template with an internal RNA template, or by recombination-based mechanisms (alternative lengthening of telomeres, ALT). The leading strand also needs end-processing, but it can in principle copy to the end of the template.

At circular bacterial chromosomes, there are no ends, so the issue does not arise in the same form, but fork convergence and termination (for example, at Tus–*ter* sites) and chromosome decatenation must still be coordinated.

### Methods for Studying Leading and Lagging Strands

| Method | Principle | Information obtained |
| --- | --- | --- |
| Pulse-chase labeling and denaturing gel electrophoresis | Label nascent DNA briefly and follow size | Presence and processing of short fragments |
| Okazaki fragment sequencing (OK-seq, and variants such as ligase-deficient or EdU-based capture) | Sequence nascent short fragments with strand information | Fork direction, origin positions, fragment size, and nucleosome periodicity |
| Polymerase-usage sequencing (Pu-seq) | Map ribonucleotide incorporation by polymerase-variant strains | Genome-wide leading/lagging polymerase use |
| Mutator-allele signature analysis | Sequence mutations caused by polymerase variants | Strand assignments for polymerases |
| In vitro reconstituted replisome assays | Purified proteins on rolling-circle or forked substrates | Rates, coupling, and fragment size |
| Single-molecule fluorescence and force spectroscopy | Real-time observation of loops and polymerase exchange | Trombone model dynamics and replisome stoichiometry |
| DNA fiber assay and DNA combing | Labeled analog incorporation | Fork speed and stalls |
| Electron microscopy of replication intermediates | Visualize single-stranded gaps and forks | Gaps at the lagging side and fork architecture |
| GC-skew analysis | Compute $(G-C)/(G+C)$ in windows | Origin and terminus prediction in bacterial genomes |

### Clinical and Biological Relevance

| Topic | Connection |
| --- | --- |
| FEN1 and LIG1 defects | Impaired Okazaki fragment maturation; linked to genome instability and cancer predisposition in model systems and certain human variants [Inference: human disease associations are limited and vary] |
| Trinucleotide repeat expansion diseases (for example, Huntington disease, myotonic dystrophy) | Hairpin formation during lagging-strand flap processing is one proposed contributor to expansions |
| POLE and POLD1 proofreading mutations | Strand-biased mutation patterns in hypermutated tumors |
| Replication stress in cancer | Fork stalling and uncoupling on either strand exposes single-stranded DNA and engages the ATR–Chk1 pathway |
| APOBEC mutagenesis | Single-stranded lagging-strand template is a favored substrate in some cancers, which produces strand-coordinated clusters of mutations |
| Antimicrobials | Inhibitors of bacterial primase, helicase, DNA ligase, or Pol III are experimental or targeted antibacterial strategies [Unverified: clinical status varies by compound] |
| Telomere biology | Lagging-strand end-replication problem underlies telomere shortening and the role of telomerase in cancer and aging |

### Common Misconceptions

- **"The lagging strand is synthesized backward."** Polymerases always add nucleotides 5'→3'. The lagging strand appears to be made "backward" only because each fragment is synthesized away from the fork, while the fork as a whole moves in the opposite direction.
- **"Leading and lagging strands are fixed properties of a DNA strand."** They are defined relative to the direction of the fork. The same parental strand is a leading-strand template at one fork and a lagging-strand template at the fork moving in the opposite direction.
- **"The lagging strand is made more slowly."** On average, both strands are copied at the fork rate. The trombone mechanism keeps them in step, although the lagging strand has a short delay while primers are made and fragments are completed.
- **"The leading strand never needs more than one primer."** After lesions or stalls, repriming can create gaps, and re-initiation can occur on the leading strand.
- **"Okazaki fragments are the same size everywhere."** Fragment size is variable, and differs between bacteria and eukaryotes and among genomic regions.
- **"RNA primers remain in the final DNA."** Primers are removed and replaced by DNA during maturation, and ligase seals the nicks.
- **"The same polymerase always copies the same strand."** Pol ε (leading) and Pol δ (lagging) is the prevailing model, but exceptions occur, such as Pol δ participating in leading-strand synthesis under some conditions.

### Practice Problems

**Example**

1. A replication fork moves to the right along a parental duplex. The top template is oriented 3'→5' (left to right), and the bottom template 5'→3' (left to right). Which is the leading-strand template?
   - The leading-strand template is the one whose 3' end points in the direction of fork movement. Here the fork moves right, and the top template has its 3' end at the left, so synthesis to the right is not possible on the top template as written. Re-reading the orientation: a template written 3'→5' left to right has its 5' end at the right (toward the fork), so it is the lagging-strand template. The bottom template, written 5'→3' left to right, has its 3' end at the right, toward the fork, so it is the leading-strand template.
2. An *E. coli* lagging-strand fragment is 1500 nt, and the fork moves at 1000 nt/s. How often does a primer need to be laid down per fork?
   - $f = v/\ell = 1000/1500 \approx 0.67$ primers per second.
3. A temperature-sensitive DNA ligase mutant is shifted to the nonpermissive temperature, and nascent DNA is analyzed by alkaline gel electrophoresis. What is expected?
   - Short fragments (Okazaki fragments) accumulate because nicks between fragments cannot be sealed.
4. How many origins' worth of strand switching occur at a bidirectional origin?
   - At each bidirectional origin, the leading strand switches parental strand: each parental strand serves as the leading-strand template for one fork and the lagging-strand template for the other.
5. Predict the effect of reducing primase activity on Okazaki fragment size.
   - Fewer primers per unit time are laid down, so the mean fragment length increases.
6. Explain why Pol α, which lacks proofreading, does not threaten genome accuracy in a major way.
   - It synthesizes only a short stretch (about 20 nt of DNA after the RNA primer), and this stretch is largely replaced during nick translation by Pol δ and FEN1, and mismatches can also be repaired by mismatch repair. [Inference: the proportion of Pol α-synthesized DNA that persists in the genome is debated.]
7. A researcher sequences Okazaki fragments and observes that fragments map to the Watson strand to the left of a locus and to the Crick strand to the right. What does this suggest?
   - The locus lies at an origin or initiation zone: the leading/lagging identity of each strand switches there, which reverses fragment strand polarity.

### Quick Reference

| Question | Short answer |
| --- | --- |
| Which strand is synthesized continuously? | Leading strand |
| Which strand yields Okazaki fragments? | Lagging strand |
| Direction of polymerase extension | Always 5'→3' |
| Leading-strand template orientation | 3' end toward the direction of fork movement |
| Okazaki fragment length (bacteria) | About 1000–2000 nt |
| Okazaki fragment length (eukaryotes) | About 100–200 nt |
| Primase | DnaG (bacteria); Pol α-primase (eukaryotes) |
| Prevailing eukaryotic leading polymerase | Pol ε |
| Prevailing eukaryotic lagging polymerase | Pol δ |
| Primer removal in eukaryotes | FEN1 and RNase H2 (and Dna2 for long flaps) |
| Nick sealing | DNA ligase (LigA in bacteria; Lig1 in eukaryotes) |
| Model coordinating both strands | Trombone model |
| End-replication problem arises on | The lagging strand at the 3' overhang of linear chromosome ends |

**Conclusion**

The distinction between leading and lagging strands follows directly from two facts: DNA is antiparallel, and polymerases extend only in the 5'→3' direction. The leading strand is copied continuously behind the helicase, while the lagging strand is copied discontinuously as Okazaki fragments that need repeated priming, primer removal, gap filling, and ligation. The replisome keeps both strands in step through a looped lagging-strand template (the trombone model) and through physical links among helicase, primase, polymerases, and clamps. This asymmetry has wide consequences, including strand-specific mutation patterns, compositional skew, nucleosome assembly, repeat instability, the end-replication problem, and several genome-instability disorders.

**Related Topics**

- Replication fork architecture and the replisome
- Replicative helicases: DnaB and CMG
- DNA polymerases: families, fidelity, and processivity
- Primase and RNA primer synthesis
- Sliding clamps and clamp loaders (β clamp, PCNA, RFC, γ complex)
- Okazaki fragment maturation: FEN1, Dna2, RNase H2, and DNA ligases
- Telomeres, telomerase, and the end-replication problem
- Replication-coupled chromatin assembly (CAF-1, histone chaperones)
- Replication stress, fork stalling, and fork restart
- Replication–transcription conflicts and mutational strand asymmetry
- Origin mapping by OK-seq and related genomic methods
- Key references: Okazaki et al. (1968, *PNAS*); Sakabe and Okazaki (1966); Alberts, Kornberg, and colleagues on the trombone model; Smith and Whitehouse (2012, *Nature*); Burgers and Kunkel (2017, *Annu. Rev. Biochem.*); Garbacz et al. (2018, *Nat. Struct. Mol. Biol.*)
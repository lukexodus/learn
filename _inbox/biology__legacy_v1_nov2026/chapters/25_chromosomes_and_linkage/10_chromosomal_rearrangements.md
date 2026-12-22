## Chromosomal Rearrangements


### Overview

Chromosomal rearrangements (structural chromosomal aberrations, or large-scale structural variants) are changes in the *structure* of one or more chromosomes. They arise when chromosomes break and the broken ends rejoin in a new configuration. They differ from changes in chromosome *number* (aneuploidy and polyploidy), which alter the count of whole chromosomes.

Rearrangements can be:

- **Constitutive (germline):** present in every cell, inherited or arising de novo in a gamete or early embryo.
- **Acquired (somatic):** present only in a clone of cells, as in cancer.
- **Microscopic:** visible by light microscopy (roughly ≥5 to 10 Mb).
- **Submicroscopic:** copy-number or structural variants detectable only by molecular methods.

Roughly 1 in 500 live births carries a balanced structural rearrangement (the estimate varies by survey and population). Across the human genome, structural variation accounts for more total base-pair differences between individuals than single-nucleotide variants do.

**Key Points**

- A rearrangement requires at least one DNA double-strand break (DSB) and an erroneous or non-allelic repair or joining event.
- **Balanced** rearrangements change gene order or location without net gain or loss of DNA, so the carrier is often phenotypically normal. They are a major cause of infertility, recurrent miscarriage, and unbalanced offspring.
- **Unbalanced** rearrangements change gene dosage (deletions and duplications) and often cause developmental disorders.
- Rearrangements strongly affect **linkage and recombination**. Inversions suppress recovered recombinants, translocations create pseudolinkage, and deletions unmask recessive alleles (pseudodominance).
- Rearrangements drive evolution, speciation, and cancer, and are engineered deliberately in model organisms.

### Terminology Refresher

- **Breakpoint:** the position where a chromosome breaks and rejoins.
- **Centromere:** the constriction that organizes the kinetochore. It divides a chromosome into a short arm ($p$) and a long arm ($q$). Chromosomes with a terminal centromere are *acrocentric*.
- **Telomere:** the protective repeat-containing chromosome end. A broken end without a telomere is "sticky" and prone to fusion.
- **Chiasma (crossover):** the physical site of exchange between non-sister chromatids of homologous chromosomes during meiotic prophase I.
- **Bivalent / quadrivalent:** a pairing structure of two or four homologous or partially homologous chromosomes at meiosis I.
- **Balanced vs. unbalanced:** whether the net gene dosage of the genome is normal.
- **Derivative chromosome ($der$):** a chromosome produced by a rearrangement that involves one or more chromosomes.
- **Dicentric chromosome:** a chromosome with two centromeres. It can form an anaphase bridge.
- **Acentric fragment:** a fragment with no centromere. It cannot attach to the spindle and is usually lost.

### Classification

```mermaid
flowchart TD
    R["Chromosomal Rearrangements"] --> B["Balanced: no net gain or loss"]
    R --> U["Unbalanced: net gain or loss"]
    B --> INV["Inversions"]
    B --> RT["Reciprocal translocations"]
    B --> RB["Robertsonian translocations"]
    B --> INS["Balanced insertions"]
    U --> DEL["Deletions"]
    U --> DUP["Duplications"]
    U --> RING["Ring chromosomes"]
    U --> ISO["Isochromosomes"]
    U --> DIC["Dicentric chromosomes"]
    INV --> PARA["Paracentric: excludes centromere"]
    INV --> PERI["Pericentric: includes centromere"]
    DUP --> TAND["Tandem, displaced, or reverse"]
    DEL --> TERM["Terminal or interstitial"]
```

The following schematic shows the principal simple rearrangements. Letters are chromosome segments and the filled circle is the centromere.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 360" width="600" height="360" font-family="Arial, Helvetica, sans-serif">
<title>Major Chromosomal Rearrangement Types (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Major Chromosomal Rearrangement Types (svg_diagram)</text>
<text x="10" y="56" font-size="12" fill="currentColor">Normal</text>
<rect x="200" y="40" width="48" height="22" fill="#ef9a9a" stroke="#444" />
<text x="224" y="56" font-size="12" text-anchor="middle" fill="#222">A</text>
<rect x="250" y="40" width="48" height="22" fill="#ffcc80" stroke="#444" />
<text x="274" y="56" font-size="12" text-anchor="middle" fill="#222">B</text>
<rect x="300" y="40" width="48" height="22" fill="#fff59d" stroke="#444" />
<text x="324" y="56" font-size="12" text-anchor="middle" fill="#222">C</text>
<circle cx="357" cy="51" r="6" fill="#555" />
<rect x="366" y="40" width="48" height="22" fill="#a5d6a7" stroke="#444" />
<text x="390" y="56" font-size="12" text-anchor="middle" fill="#222">D</text>
<rect x="416" y="40" width="48" height="22" fill="#90caf9" stroke="#444" />
<text x="440" y="56" font-size="12" text-anchor="middle" fill="#222">E</text>
<rect x="466" y="40" width="48" height="22" fill="#ce93d8" stroke="#444" />
<text x="490" y="56" font-size="12" text-anchor="middle" fill="#222">F</text>
<text x="10" y="100" font-size="12" fill="currentColor">Deletion (B lost)</text>
<rect x="200" y="84" width="48" height="22" fill="#ef9a9a" stroke="#444" />
<text x="224" y="100" font-size="12" text-anchor="middle" fill="#222">A</text>
<rect x="250" y="84" width="48" height="22" fill="none" stroke="currentColor" stroke-dasharray="4 3" />
<text x="274" y="99" font-size="10" text-anchor="middle" fill="currentColor">lost</text>
<rect x="300" y="84" width="48" height="22" fill="#fff59d" stroke="#444" />
<text x="324" y="100" font-size="12" text-anchor="middle" fill="#222">C</text>
<circle cx="357" cy="95" r="6" fill="#555" />
<rect x="366" y="84" width="48" height="22" fill="#a5d6a7" stroke="#444" />
<text x="390" y="100" font-size="12" text-anchor="middle" fill="#222">D</text>
<rect x="416" y="84" width="48" height="22" fill="#90caf9" stroke="#444" />
<text x="440" y="100" font-size="12" text-anchor="middle" fill="#222">E</text>
<rect x="466" y="84" width="48" height="22" fill="#ce93d8" stroke="#444" />
<text x="490" y="100" font-size="12" text-anchor="middle" fill="#222">F</text>
<text x="10" y="144" font-size="12" fill="currentColor">Tandem duplication (B)</text>
<rect x="200" y="128" width="48" height="22" fill="#ef9a9a" stroke="#444" />
<text x="224" y="144" font-size="12" text-anchor="middle" fill="#222">A</text>
<rect x="250" y="128" width="48" height="22" fill="#ffcc80" stroke="#444" />
<text x="274" y="144" font-size="12" text-anchor="middle" fill="#222">B</text>
<rect x="300" y="128" width="48" height="22" fill="#ffcc80" stroke="#444" />
<text x="324" y="144" font-size="12" text-anchor="middle" fill="#222">B</text>
<rect x="350" y="128" width="48" height="22" fill="#fff59d" stroke="#444" />
<text x="374" y="144" font-size="12" text-anchor="middle" fill="#222">C</text>
<circle cx="407" cy="139" r="6" fill="#555" />
<rect x="416" y="128" width="48" height="22" fill="#a5d6a7" stroke="#444" />
<text x="440" y="144" font-size="12" text-anchor="middle" fill="#222">D</text>
<rect x="466" y="128" width="48" height="22" fill="#90caf9" stroke="#444" />
<text x="490" y="144" font-size="12" text-anchor="middle" fill="#222">E</text>
<rect x="516" y="128" width="48" height="22" fill="#ce93d8" stroke="#444" />
<text x="540" y="144" font-size="12" text-anchor="middle" fill="#222">F</text>
<text x="10" y="188" font-size="12" fill="currentColor">Paracentric inversion (B-C)</text>
<rect x="200" y="172" width="48" height="22" fill="#ef9a9a" stroke="#444" />
<text x="224" y="188" font-size="12" text-anchor="middle" fill="#222">A</text>
<rect x="250" y="172" width="48" height="22" fill="#fff59d" stroke="#444" />
<text x="274" y="188" font-size="12" text-anchor="middle" fill="#222">C</text>
<rect x="300" y="172" width="48" height="22" fill="#ffcc80" stroke="#444" />
<text x="324" y="188" font-size="12" text-anchor="middle" fill="#222">B</text>
<circle cx="357" cy="183" r="6" fill="#555" />
<rect x="366" y="172" width="48" height="22" fill="#a5d6a7" stroke="#444" />
<text x="390" y="188" font-size="12" text-anchor="middle" fill="#222">D</text>
<rect x="416" y="172" width="48" height="22" fill="#90caf9" stroke="#444" />
<text x="440" y="188" font-size="12" text-anchor="middle" fill="#222">E</text>
<rect x="466" y="172" width="48" height="22" fill="#ce93d8" stroke="#444" />
<text x="490" y="188" font-size="12" text-anchor="middle" fill="#222">F</text>
<line x1="250" y1="199" x2="348" y2="199" stroke="currentColor" stroke-width="2" />
<text x="10" y="232" font-size="12" fill="currentColor">Pericentric inversion (C-D)</text>
<rect x="200" y="216" width="48" height="22" fill="#ef9a9a" stroke="#444" />
<text x="224" y="232" font-size="12" text-anchor="middle" fill="#222">A</text>
<rect x="250" y="216" width="48" height="22" fill="#ffcc80" stroke="#444" />
<text x="274" y="232" font-size="12" text-anchor="middle" fill="#222">B</text>
<rect x="300" y="216" width="48" height="22" fill="#a5d6a7" stroke="#444" />
<text x="324" y="232" font-size="12" text-anchor="middle" fill="#222">D</text>
<circle cx="357" cy="227" r="6" fill="#555" />
<rect x="366" y="216" width="48" height="22" fill="#fff59d" stroke="#444" />
<text x="390" y="232" font-size="12" text-anchor="middle" fill="#222">C</text>
<rect x="416" y="216" width="48" height="22" fill="#90caf9" stroke="#444" />
<text x="440" y="232" font-size="12" text-anchor="middle" fill="#222">E</text>
<rect x="466" y="216" width="48" height="22" fill="#ce93d8" stroke="#444" />
<text x="490" y="232" font-size="12" text-anchor="middle" fill="#222">F</text>
<line x1="300" y1="243" x2="414" y2="243" stroke="currentColor" stroke-width="2" />
<text x="10" y="284" font-size="12" fill="currentColor">Translocation: der(1)</text>
<rect x="200" y="268" width="48" height="22" fill="#ef9a9a" stroke="#444" />
<text x="224" y="284" font-size="12" text-anchor="middle" fill="#222">A</text>
<rect x="250" y="268" width="48" height="22" fill="#ffcc80" stroke="#444" />
<text x="274" y="284" font-size="12" text-anchor="middle" fill="#222">B</text>
<rect x="300" y="268" width="48" height="22" fill="#fff59d" stroke="#444" />
<text x="324" y="284" font-size="12" text-anchor="middle" fill="#222">C</text>
<circle cx="357" cy="279" r="6" fill="#555" />
<rect x="366" y="268" width="48" height="22" fill="#a5d6a7" stroke="#444" />
<text x="390" y="284" font-size="12" text-anchor="middle" fill="#222">D</text>
<rect x="416" y="268" width="48" height="22" fill="#9fa8da" stroke="#444" />
<text x="440" y="284" font-size="12" text-anchor="middle" fill="#222">Y</text>
<rect x="466" y="268" width="48" height="22" fill="#ffe082" stroke="#444" />
<text x="490" y="284" font-size="12" text-anchor="middle" fill="#222">Z</text>
<text x="10" y="316" font-size="12" fill="currentColor">Translocation: der(2)</text>
<rect x="200" y="300" width="48" height="22" fill="#80cbc4" stroke="#444" />
<text x="224" y="316" font-size="12" text-anchor="middle" fill="#222">U</text>
<rect x="250" y="300" width="48" height="22" fill="#bcaaa4" stroke="#444" />
<text x="274" y="316" font-size="12" text-anchor="middle" fill="#222">V</text>
<rect x="300" y="300" width="48" height="22" fill="#f48fb1" stroke="#444" />
<text x="324" y="316" font-size="12" text-anchor="middle" fill="#222">W</text>
<circle cx="357" cy="311" r="6" fill="#555" />
<rect x="366" y="300" width="48" height="22" fill="#c5e1a5" stroke="#444" />
<text x="390" y="316" font-size="12" text-anchor="middle" fill="#222">X</text>
<rect x="416" y="300" width="48" height="22" fill="#90caf9" stroke="#444" />
<text x="440" y="316" font-size="12" text-anchor="middle" fill="#222">E</text>
<rect x="466" y="300" width="48" height="22" fill="#ce93d8" stroke="#444" />
<text x="490" y="316" font-size="12" text-anchor="middle" fill="#222">F</text>
<text x="10" y="342" font-size="11" fill="currentColor">Circle = centromere; dashed box = deleted segment; bar = inverted region.</text>
<text x="10" y="356" font-size="11" fill="currentColor">Translocation: chromosomes A-F and U-Z exchange distal segments (E,F with Y,Z).</text>
</svg>

#### Summary Table of Rearrangement Types

| Type | Description | Net DNA change | Characteristic meiotic configuration | Typical consequence |
| --- | --- | --- | --- | --- |
| Terminal deletion | Loss of a chromosome end | Loss | Unpaired region (or mismatched ends) | Haploinsufficiency syndromes |
| Interstitial deletion | Loss of an internal segment | Loss | Deletion (compensation) loop | Haploinsufficiency, pseudodominance |
| Tandem duplication | Extra copy adjacent to the original | Gain | Buckled/loop region | Dosage effects, unequal crossing over |
| Paracentric inversion | Inverted segment excluding centromere | None | Inversion loop | Dicentric and acentric recombinants, suppressed recombination |
| Pericentric inversion | Inverted segment including centromere | None | Inversion loop | Duplication/deficiency recombinants |
| Reciprocal translocation | Exchange of segments between non-homologs | None | Quadrivalent (cross shape) | Semisterility, pseudolinkage, unbalanced gametes |
| Robertsonian translocation | Fusion of two acrocentric chromosomes at their centromeres | Loss of short arms (usually benign) | Trivalent | Trisomy/monosomy in offspring |
| Insertion | Segment moved into a non-terminal site | None | Complex loops | Up to ~50% theoretical risk of recombinant offspring |
| Ring chromosome | Both ends lost, remainder joined | Loss | Variable | Mitotic instability |
| Isochromosome | Two identical arms mirror-imaged | Gain and loss | Variable | Partial trisomy and monosomy |

### Molecular Origins

#### Sources of Breaks

- **Ionizing radiation and radiomimetic drugs:** produce DSBs directly. Hermann J. Muller showed in the 1920s that X-rays induce mutations and rearrangements.
- **Replication stress:** stalled or collapsed forks at common fragile sites, repetitive DNA, or secondary-structure-forming sequences.
- **Oxidative damage and topoisomerase II poisons:** for example, etoposide is associated with therapy-related rearrangements of the *KMT2A* (*MLL*) gene.
- **Programmed DSBs gone wrong:** meiotic SPO11-induced breaks, and V(D)J recombination and class-switch recombination (RAG and AID enzymes) in lymphocytes. Their mis-repair underlies many lymphoid translocations.
- **Dysfunctional telomeres:** telomere loss exposes chromosome ends that can fuse end to end.
- **Mitotic errors:** lagging chromosomes trapped in micronuclei can fragment (see chromothripsis below).

#### Repair Pathways and Their Signatures

| Mechanism | Principle | Typical breakpoint signature |
| --- | --- | --- |
| Non-allelic homologous recombination (NAHR) | Recombination between repeats at different positions (low-copy repeats, segmental duplications, *Alu*/LINE elements) | Breakpoints within long, highly similar repeats; recurrent rearrangements of the same size in unrelated individuals |
| Non-homologous end joining (NHEJ) | Ligation of broken ends with little or no homology | Blunt joins, 0 to 4 bp microhomology, small insertions or deletions at the junction |
| Microhomology-mediated end joining (MMEJ / alt-EJ) | End resection followed by annealing at short microhomologies | 2 to 20 bp microhomology, small deletions at the junction |
| FoSTeS / MMBIR (replication-based) | Template switching of a stalled fork, or microhomology-mediated break-induced replication | Complex rearrangements, duplications and triplications, microhomology, templated insertions |
| Transposable-element-mediated | Recombination between or insertion of mobile elements | Breakpoints within repetitive elements |
| Breakage-fusion-bridge (BFB) cycles | A dicentric chromosome breaks at anaphase, the broken ends re-fuse after replication, and the cycle repeats | Amplification, inverted duplications, terminal deletions |
| Chromothripsis | Shattering of one or a few chromosomes, then random reassembly | Tens to hundreds of clustered breakpoints, oscillating copy number between two states |

```mermaid
flowchart TD
    DSB["Double-strand break"] --> RESP["Cellular repair response"]
    RESP --> HRfaith["Faithful repair: sister-chromatid homologous recombination"]
    RESP --> NHEJ["NHEJ or MMEJ: end joining"]
    RESP --> NAHR["NAHR: repeat-to-repeat recombination"]
    HRfaith --> RESTORE["Original structure restored"]
    NHEJ --> SAME["Same two ends rejoined: restored, possibly small indel"]
    NHEJ --> WRONG["Ends from different breaks joined: translocation, inversion, deletion"]
    NAHR --> RECUR["Recurrent deletions, duplications, inversions between repeats"]
    WRONG --> DIC["If dicentric: bridge, BFB cycles, further rearrangement"]
    WRONG --> STABLE["If monocentric with telomeres: stable rearranged chromosome"]
```

**Key Points**

- NAHR yields *recurrent* rearrangements with fixed breakpoints (for example, at 22q11.2, 17p11.2, 7q11.23, and 15q11-q13).
- NHEJ, MMEJ, and replication-based mechanisms yield *non-recurrent* rearrangements with variable breakpoints.
- Spatial proximity of chromosome territories and loci in the nucleus biases which chromosomes translocate with one another.

### Deletions (Deficiencies)

A deletion is the loss of a chromosome segment. A **terminal deletion** removes the chromosome end and requires telomere healing (de novo telomere addition) or capture of a telomere. An **interstitial deletion** removes an internal region and requires two breaks.

#### Meiotic Behavior

In a deletion heterozygote, the normal chromosome has a segment with no partner, so the normal homolog bulges into a **deletion (compensation) loop** during pairing. Homozygous deletions of large regions are typically lethal.

#### Genetic Consequences

- **Haploinsufficiency:** one functional copy is insufficient for normal phenotype.
- **Pseudodominance:** a recessive allele on the homologous chromosome is expressed because the opposite homolog lacks the corresponding wild-type region.
- **Deletion mapping:** overlapping deletions (deficiencies, $Df$) are used to localize a gene. In *Drosophila*, a recessive mutation that is uncovered by a deficiency lies within the deleted interval. This approach was developed on polytene chromosomes by Bridges and colleagues.

#### Human Examples

| Syndrome | Region | Notes |
| --- | --- | --- |
| Cri-du-chat | 5p deletion | High-pitched cat-like cry in infancy, intellectual disability |
| Wolf-Hirschhorn | 4p16.3 deletion | Growth delay, distinctive facies, seizures |
| 22q11.2 deletion (DiGeorge/velocardiofacial) | About 3 Mb (typical) between low-copy repeats | Mediated by NAHR, cardiac and palatal anomalies, immune deficiency |
| Williams | 7q11.23, about 1.5 to 1.8 Mb | Includes *ELN*, NAHR-mediated |
| Prader-Willi / Angelman | 15q11-q13 | Imprinted region: paternal deletion gives Prader-Willi, maternal deletion gives Angelman |
| HNPP (hereditary neuropathy with pressure palsies) | 17p11.2 deletion containing *PMP22* | Reciprocal product of the Charcot-Marie-Tooth 1A duplication |

### Duplications

A duplication is the presence of an extra copy of a chromosome segment. Subtypes:

- **Tandem:** the copy is adjacent to the original in the same orientation.
- **Reverse tandem (inverted):** the adjacent copy is inverted.
- **Displaced:** the copy lies elsewhere on the same chromosome, or on another chromosome.

#### Meiotic Behavior and Unequal Crossing Over

Duplicated segments can mispair with each other in a **non-allelic** alignment. A crossover within such a mispaired region (unequal crossing over) generates one chromatid with three copies and one with a single copy. Repeated rounds expand or contract tandem arrays.

**Example: *Bar* eye in *Drosophila*.** The *Bar* ($B$) mutation is a tandem duplication of the 16A region of the X chromosome. It reduces the number of eye facets. Wild-type flies have one copy of the segment, *Bar* flies have two, and *double Bar* flies have three. Sturtevant (1925) showed that *Bar* reverts to wild type, and also produces *double Bar*, by unequal crossing over, at a frequency of the order of 1 in 1,600 (a historical estimate). Bridges later correlated the changes with band counts in polytene chromosomes.

#### Evolutionary and Clinical Importance

- Gene duplication provides raw material for new gene functions (neofunctionalization, subfunctionalization) and generates gene families such as globins and olfactory receptors.
- Duplications cause disease through dosage, as in Charcot-Marie-Tooth 1A (a 17p11.2 duplication that includes *PMP22*) and *MECP2* duplication syndrome.

### Inversions

An inversion is a segment that has been excised, rotated 180°, and reinserted. It requires two breaks and no net loss of DNA.

- **Paracentric inversion:** both breakpoints are in the same chromosome arm, so the centromere is outside the inverted region.
- **Pericentric inversion:** the breakpoints are in different arms, so the centromere is inside the inverted region and arm-length ratios can change.

#### Homozygotes and Heterozygotes

An inversion homozygote has normal meiotic pairing, though gene order differs from the ancestral state. An **inversion heterozygote** forms an **inversion loop** when homologous sequences pair, which brings the inverted and standard segments into alignment. Small inversions may fail to pair through the segment and simply suppress crossing over locally.

#### Consequences of a Crossover Within the Inversion Loop

| Feature | Paracentric inversion | Pericentric inversion |
| --- | --- | --- |
| Products of a single crossover in the loop | One dicentric chromatid and one acentric fragment, plus two non-recombinant chromatids | Two chromatids that each carry a duplication of one end and a deficiency of the other, plus two non-recombinant chromatids |
| Anaphase I figure | Dicentric bridge, with acentric fragment lagging | No bridge (both recombinants are monocentric) |
| Viability of recombinant products | Generally inviable or lost | Often inviable, but small imbalance can yield viable affected offspring |
| Recovered recombinants within the inversion | Very rare | Rare, but present among unbalanced offspring |

Outcomes of two-crossover events depend on which chromatids participate:

- A **two-strand double crossover** gives four viable monocentric products.
- A **three-strand double crossover** gives two viable products.
- A **four-strand double crossover** gives no viable products.

**Effect on recombination frequency and gene mapping.** In an inversion heterozygote, crossing over within the inversion still occurs, but recombinant chromatids are largely not recovered. The apparent recombination frequency between genes inside (or flanking) the inversion is therefore sharply reduced, and linkage appears tighter than it really is.

#### A Quantitative Model of Viability

Let $d$ be the genetic length in cM of the region within the inversion. Because one chiasma corresponds to about 50 cM per bivalent, the mean number of chiasmata is:

$$m = \frac{d}{50}$$

Assuming Poisson-distributed crossovers (no interference) and random choice of non-sister chromatids, a single crossover yields a 50% loss of products, and two crossovers also average 50% loss. Under this simplified model, the expected fraction of viable meiotic products is:

$$V = \frac{1}{2}\left(1 + e^{-m}\right)$$

The model is a simplification. Real crossover interference, chromatid interference, and the biology of different organisms (see below) alter the numbers.

**Important caveat for *Drosophila* females.** In female *Drosophila* heterozygous for a paracentric inversion, the dicentric and acentric products tend to be directed to the polar body nuclei, so the egg nucleus typically receives a non-recombinant chromatid. Observed loss of viability is therefore much smaller than the model predicts. *Drosophila* males do not undergo meiotic crossing over.

#### Phenotypic and Biological Effects

- **Gene disruption:** a breakpoint can interrupt a gene. Approximately 40 to 50% of severe hemophilia A cases are caused by an inversion involving intron 22 of the *F8* gene, produced by recombination between a repeat within the gene and extragenic copies near Xq28 (the exact proportion varies by cohort).
- **Position effect:** the inversion moves a gene near a different chromatin environment. The classic example is *In(1)w^m4* in *Drosophila*: an X-chromosome inversion that places the *white* gene next to pericentric heterochromatin and produces mottled eyes (position-effect variegation, first described by Muller in 1930).
- **Common polymorphisms:** a pericentric inversion of chromosome 9, inv(9)(p12q13), is a frequent heteromorphism without clinical significance. A 17q21.31 inversion is a common human polymorphism that predisposes to recurrent deletions.
- **Recombination suppression and supergenes:** inversions keep combinations of alleles together in tight linkage. Examples include inversion polymorphisms of *Drosophila pseudoobscura* (Dobzhansky) and supergene inversions in birds and insects.

#### Balancer Chromosomes

A **balancer chromosome** is a laboratory tool built from multiple overlapping inversions. It carries a dominant visible marker (for example, *Curly* wings) and often a recessive lethal allele. In heterozygotes, the balancer suppresses recovery of crossover products, so a mutation on the homologous chromosome is maintained intact in a stock and is easy to follow. Balancers exist in *Drosophila* (CyO, TM3), *C. elegans*, and mouse.

### Translocations

A translocation is the exchange or transfer of chromosome segments between non-homologous chromosomes.

#### Reciprocal Translocations

Two non-homologous chromosomes exchange distal segments, producing two derivative chromosomes. The notation is $t(A;B)(\text{breakpoints})$. The carrier is balanced and usually healthy, unless a breakpoint disrupts a gene or its regulation.

**Meiotic pairing:** homologous segments of the two normal and two derivative chromosomes pair into a **quadrivalent** (cross-shaped configuration). Chromosomes can segregate in several ways:

| Segregation mode | Chromosomes moving to the same pole | Gametes | Viability |
| --- | --- | --- | --- |
| Alternate | Alternating centromeres (for example, N1 with N2) | Normal, or balanced translocation carrier | Viable |
| Adjacent-1 | Non-homologous centromeres (N1 with T2) | Duplication/deficiency | Usually inviable |
| Adjacent-2 | Homologous centromeres (N1 with T1) | Duplication/deficiency | Usually inviable |
| 3:1 | Three chromosomes to one pole, one to the other | Trisomic or monosomic | Mostly inviable; rare viable cases |

```mermaid
flowchart TD
    Q["Quadrivalent at meiosis I in a reciprocal translocation heterozygote"] --> ALT["Alternate segregation"]
    Q --> ADJ1["Adjacent-1 segregation"]
    Q --> ADJ2["Adjacent-2 segregation"]
    Q --> THREE["3:1 segregation"]
    ALT --> ALTO["Normal gamete or balanced carrier gamete: viable"]
    ADJ1 --> ADJ1O["Partial duplication plus partial deficiency: usually inviable"]
    ADJ2 --> ADJ2O["Partial duplication plus partial deficiency: usually inviable"]
    THREE --> THREEO["Partial trisomy or monosomy: rare viable outcomes"]
```

**Semisterility.** Because roughly half of the gametes can be unbalanced, translocation heterozygotes in plants show **semisterility**: about 50% pollen or ovule abortion when alternate and adjacent-1 segregation are equally frequent. Heterozygous maize plants were used by Brink, McClintock, and Anderson to map translocation breakpoints. In humans, carriers have reduced fertility and increased risk of miscarriage and unbalanced offspring.

**Example: Emanuel syndrome.** The recurrent translocation t(11;22)(q23;q11) is the most common recurrent constitutional non-Robertsonian translocation in humans. Carriers can produce offspring with a supernumerary derivative chromosome 22 through 3:1 segregation.

#### Pseudolinkage

A translocation heterozygote produces mostly alternate-segregation gametes among the viable gametes. Genes on *different* (non-homologous) chromosomes that are close to the breakpoints therefore tend to be inherited together, and appear linked. See the worked examples for a numerical illustration.

#### Robertsonian Translocations

A **Robertsonian translocation** is the fusion of two acrocentric chromosomes (13, 14, 15, 21, and 22 in humans) at or near their centromeres, with loss of the two short arms. The short arms carry mainly repeated ribosomal RNA genes, which are redundant, so carriers are usually phenotypically normal with 45 chromosomes.

- The most common form is rob(13q14q), with a carrier frequency around 1 in 1,000 in the population.
- The 14;21 translocation is clinically important because it causes **translocation Down syndrome**. About 3 to 4% of Down syndrome cases are due to a translocation; a minority of these are inherited from a carrier parent.

**Gametes of a 14;21 carrier.** A carrier forms a trivalent at meiosis I, and in the simplest model there are six gamete types, each at a theoretical frequency of $\frac{1}{6}$:

1. Normal (one 14, one 21).
2. Balanced carrier (the fused der(14;21)).
3. Disomic for 21 (der(14;21) plus a free 21): fertilization yields trisomy 21 (Down syndrome).
4. Nullisomic for 21: fertilization yields monosomy 21 (lethal).
5. Disomic for 14 (der(14;21) plus a free 14): fertilization yields trisomy 14 (lethal).
6. Nullisomic for 14: fertilization yields monosomy 14 (lethal).

If the lethal outcomes are removed, a theoretical one third of live births would be normal, one third balanced carriers, and one third Down syndrome. Empirical risks are much lower and depend on the sex of the carrier. Risk of a Down syndrome pregnancy is higher for female carriers than for male carriers, and published estimates vary. A parent carrying a 21q21q rearrangement (a fusion of two copies of chromosome 21) has essentially a 100% risk of producing only trisomic or monosomic zygotes, aside from rare rescue events.

#### Translocations in Cancer

Acquired translocations frequently create **fusion genes** or place an oncogene next to a strong regulatory element. Gene fusions are written with a double colon, for example *BCR::ABL1*.

| Rearrangement | Disease | Genes | Consequence |
| --- | --- | --- | --- |
| t(9;22)(q34;q11.2) (Philadelphia chromosome) | Chronic myeloid leukemia; some acute lymphoblastic leukemia | *BCR::ABL1* | Constitutively active tyrosine kinase; target of imatinib |
| t(8;14)(q24;q32) | Burkitt lymphoma | *MYC*, *IGH* | MYC overexpression driven by immunoglobulin enhancers |
| t(14;18)(q32;q21) | Follicular lymphoma | *IGH*, *BCL2* | Overexpression of anti-apoptotic BCL2 |
| t(15;17)(q24;q21) | Acute promyelocytic leukemia | *PML::RARA* | Block in differentiation; treated with all-trans retinoic acid and arsenic trioxide |
| t(11;14)(q13;q32) | Mantle cell lymphoma | *CCND1*, *IGH* | Cyclin D1 overexpression |
| t(2;5)(p23;q35) | Anaplastic large cell lymphoma | *NPM1::ALK* | Constitutive ALK kinase signaling |
| t(11;22)(q24;q12) | Ewing sarcoma | *EWSR1::FLI1* | Aberrant transcription factor |
| inv(2)(p21p23) | Some non-small-cell lung cancers | *EML4::ALK* | Constitutive ALK kinase signaling |
| del(21)(q22) (interstitial deletion) | Prostate cancer | *TMPRSS2::ERG* | Androgen-regulated ERG overexpression |

The Philadelphia chromosome was first observed by Nowell and Hungerford in 1960 as a small chromosome 22. Rowley identified it in 1973 as a reciprocal translocation between chromosomes 9 and 22.

### Insertions and Other Structural Forms

#### Insertions

An **insertion** requires three breaks. A segment is excised from one location and inserted into a non-terminal site, either on the same chromosome (intrachromosomal) or on a different one (interchromosomal). The segment can be inserted in its original orientation (direct) or inverted. Carriers of a balanced insertion can theoretically produce recombinant gametes with a duplication or a deletion of the inserted segment (a commonly cited theoretical risk of unbalanced offspring is up to 50%, but empirical risks depend on the size of the segment and other factors).

#### Ring Chromosomes

A **ring chromosome** forms when both chromosome ends break and the broken ends fuse (or when telomeres fuse). Rings are mitotically unstable: sister-chromatid exchange can produce dicentric double-sized rings, which break at anaphase and generate cell-to-cell variation. Examples include ring 20 (associated with epilepsy) and ring X.

#### Isochromosomes and Dicentrics

An **isochromosome** has two genetically identical arms, formed by misdivision of the centromere (transverse instead of longitudinal) or by recombination between sister chromatids. Examples: i(Xq) in Turner syndrome, i(17q) in medulloblastoma, and i(12p) in Pallister-Killian syndrome (mosaic tetrasomy 12p) and testicular germ cell tumors. A **dicentric chromosome** has two functional centromeres. If they are pulled to opposite poles, the chromosome forms an anaphase bridge and breaks, which can initiate BFB cycles first described by McClintock in maize.

#### Complex Rearrangements

- **Marker chromosomes:** small extra structurally abnormal chromosomes whose origin needs molecular characterization.
- **Chromothripsis:** one catastrophic event produces tens to hundreds of clustered breaks in one or a few chromosomes, which are then stitched together in a scrambled order (described by Stephens and colleagues in 2011). Micronucleus formation is one proposed trigger.
- **Chromoplexy:** chained rearrangements involving multiple chromosomes, described in prostate cancer.
- **Chromoanasynthesis:** replication-based complex rearrangements with copy-number gains.

### Effects on Linkage and Genetic Mapping

| Rearrangement | Effect on linkage and recombination | Apparent genetic signature |
| --- | --- | --- |
| Inversion (heterozygote) | Recovered crossover products within the inversion are strongly reduced | Genes inside the inversion appear tightly linked, distorted map distances |
| Reciprocal translocation (heterozygote) | Alternate segregation keeps parental combinations; unbalanced products are lost | Pseudolinkage of genes on different chromosomes; semisterility |
| Deletion | Missing region cannot be tested for recombination; recessive alleles uncovered | Pseudodominance; gap in recombination map |
| Tandem duplication | Mispairing permits unequal crossing over | Unstable copy number; unusual reversion (*Bar*) |
| Insertion | Disturbed pairing around the inserted segment | Locally reduced recombination |

For small intervals, map distance is estimated from recombinants:

$$d = \frac{N_{\text{rec}}}{N_{\text{total}}} \times 100\ \text{cM}$$

A rearrangement breaks the assumption behind this formula, because recombinant classes are not recovered at their true frequency.

### Mechanisms of Phenotypic Effect

1. **Gene dosage:** deletions and duplications change copy number (haploinsufficiency and triplosensitivity).
2. **Gene disruption:** a breakpoint within a gene can inactivate it, as with the *F8* intron 22 inversion.
3. **Gene fusion:** joining parts of two genes forms a chimeric protein (*BCR::ABL1*).
4. **Position effect and regulatory disruption:** moving a gene near heterochromatin can silence it, and moving it near an enhancer can activate it ("enhancer hijacking"). Breakpoints can disrupt topologically associating domain (TAD) boundaries and rewire enhancer-promoter contacts.
5. **Unmasking of recessive alleles:** a deletion exposes the allele on the other homolog.
6. **Imprinting effects:** the parent of origin determines the phenotype of a deletion, as with 15q11-q13.
7. **Meiotic consequences:** structural heterozygosity produces unbalanced gametes and infertility or miscarriage.

### Cytogenetic Nomenclature (ISCN)

The International System for Human Cytogenomic Nomenclature (ISCN) describes karyotypes in a standard format: total chromosome number, sex chromosomes, then abnormalities. Breakpoints are given by chromosome arm, region, band, and sub-band.

| Notation | Meaning |
| --- | --- |
| `46,XX,del(5)(p15.2)` | Female, terminal deletion of the short arm of chromosome 5 distal to band 5p15.2 |
| `46,XY,t(9;22)(q34;q11.2)` | Male, reciprocal translocation between chromosomes 9 and 22 (Philadelphia chromosome) |
| `46,XY,t(8;14)(q24;q32)` | Male, reciprocal translocation between 8q24 and 14q32 |
| `45,XX,der(14;21)(q10;q10)` | Female carrier of a balanced Robertsonian translocation (45 chromosomes) |
| `46,XX,der(14;21)(q10;q10),+21` | Female with translocation Down syndrome |
| `46,XY,inv(9)(p12q13)` | Male, pericentric inversion of chromosome 9 |
| `46,XX,dup(1)(q21q32)` | Female, duplication of 1q21 to 1q32 |
| `46,XX,ins(2)(p13q21q31)` | Female, insertion of the segment 2q21 to 2q31 into 2p13 |
| `46,XX,r(13)` | Female, ring chromosome 13 |
| `46,X,i(X)(q10)` | Isochromosome for the long arm of X |

Common abbreviations include `der` (derivative chromosome), `dic` (dicentric), `add` (additional material of unknown origin), `mar` (marker chromosome), `rec` (recombinant chromosome), and `ider` (isoderivative chromosome).

### Detection Methods

| Method | Approximate resolution | Detects balanced rearrangements? | Detects unbalanced rearrangements? | Main limitation |
| --- | --- | --- | --- | --- |
| G-banded karyotype | About 5 to 10 Mb (at 400 to 550 band level) | Yes (if visible) | Yes (if large) | Requires dividing cells; low resolution |
| FISH | Targeted; probe-dependent | Yes | Yes | Only tests the loci chosen |
| Multicolor FISH / SKY | Chromosome-level; small segment detection varies | Yes (interchromosomal) | Partly | Misses intrachromosomal inversions and small changes |
| Chromosomal microarray (array CGH / SNP array) | Tens to hundreds of kb | No | Yes (copy number); SNP arrays also show regions of homozygosity | Does not show position or orientation |
| MLPA | Exon-level, targeted | No | Yes (targeted) | Only tests chosen probes |
| Short-read whole-genome sequencing | Base-pair breakpoint resolution | Yes | Yes | Difficulty in repetitive regions |
| Long-read sequencing (PacBio, Oxford Nanopore) | Base-pair; spans repeats | Yes | Yes | Cost and input requirements |
| Optical genome mapping | Structural variants of about 500 bp and larger | Yes | Yes | Needs high-molecular-weight DNA; does not give sequence |
| Hi-C / chromosome conformation capture | Contact-map based | Yes | Yes (copy-number inference) | Interpretation requires specialist analysis |

Sequencing-based methods find rearrangements through three kinds of evidence:

- **Read depth:** gains and losses show as local changes in coverage.
- **Discordant read pairs:** pairs that map at the wrong distance, orientation, or chromosome.
- **Split reads:** single reads that map to two different locations, which pinpoint the breakpoint junction.

### Worked Examples

#### Example 1: Inversion Heterozygote Testcross

Two genes lie 20 cM apart on one chromosome arm, both within a paracentric inversion in a heterozygous *Drosophila* female.

- **Without the inversion**, 1,000 testcross progeny would show about 200 recombinants (recombination frequency 0.20).
- **With the inversion**, the same crossovers occur, but recombinant (dicentric and acentric) chromatids are not recovered in viable offspring. The viable progeny are almost all parental, and observed recombinants approach zero (apart from rare two-strand double crossovers).
- **Mean chiasma number:** $m = \frac{20}{50} = 0.4$.
- **Viable fraction predicted by the simplified model:** $V = \frac{1}{2}\left(1 + e^{-0.4}\right) \approx 0.835$. In female *Drosophila*, the real reduction is smaller because of polar body segregation.

#### Example 2: Translocation Pseudolinkage

A parent is homozygous normal for two non-homologous chromosomes, which carry recessive alleles $a$ on chromosome 1 and $b$ on chromosome 2, each near the translocation breakpoint. The other parent is homozygous for the reciprocal translocation chromosomes T1 and T2, carrying $a^{+}$ and $b^{+}$. The F1 is a translocation heterozygote.

Testcross the F1 to a normal $a\,b$ parent. Assuming only alternate segregation produces viable zygotes:

- Gametes N1 N2 (carrying $a$ and $b$) give offspring with phenotype $a\,b$.
- Gametes T1 T2 (carrying $a^{+}$ and $b^{+}$) give offspring with phenotype $a^{+}\,b^{+}$.
- Recombinant phenotypes $a^{+}\,b$ and $a\,b^{+}$ require adjacent segregation, which gives inviable zygotes.

The result is about 1 $a\,b$ : 1 $a^{+}\,b^{+}$ with few or no recombinants, so two genes on different chromosomes appear linked (pseudolinkage). Only half of the zygotes survive (semisterility). The effect weakens for genes farther from the breakpoint, because crossing over between the gene and the breakpoint breaks the association.

#### Example 3: Robertsonian Carrier

A woman carries `45,XX,der(14;21)(q10;q10)` and her partner has a normal karyotype. Of the six theoretical gamete types, three give viable zygotes (normal, balanced carrier, trisomy 21), so theoretically one third of live births would have Down syndrome. In practice the observed risk is lower, and genetic counseling uses empirical risk figures that depend on the sex of the carrier.

#### Example 4: Computing Viable Fraction in an Inversion

```python
import math

def viable_fraction(d_cM: float) -> float:
    """Expected viable fraction of meiotic products in a paracentric
    inversion heterozygote under a simplified model:
    Poisson crossovers, no interference, random chromatid choice."""
    m = d_cM / 50.0          # mean chiasmata in the inverted region
    return 0.5 * (1.0 + math.exp(-m))

for d in [5, 10, 20, 40, 80]:
    m = d / 50.0
    print(f"{d:>4} cM  m={m:.2f}  viable={viable_fraction(d):.3f}")
```

**Output**



```
   5 cM  m=0.10  viable=0.952
  10 cM  m=0.20  viable=0.909
  20 cM  m=0.40  viable=0.835
  40 cM  m=0.80  viable=0.725
  80 cM  m=1.60  viable=0.601
```

The viable fraction falls as the inverted region lengthens and approaches 0.5 for very large regions. Real values vary with organism, sex, interference, and meiotic segregation behavior.

### Clinical and Reproductive Genetics

- **Reproductive risks:** roughly 2 to 5% of couples with recurrent pregnancy loss have a balanced rearrangement in one partner (estimates vary by study).
- **Phenotype of de novo balanced rearrangements:** about 6% of apparently balanced de novo rearrangements are associated with abnormal phenotypes, often due to a breakpoint that disrupts a gene or cryptic imbalance at a breakpoint (estimates vary).
- **Inversion carriers:** the risk of unbalanced offspring depends on inversion size and type. Paracentric carriers rarely have unbalanced offspring, because dicentric and acentric products are usually lost. For pericentric inversions, risk depends on the size of the segments outside the inversion that would be duplicated or deleted. Large inversions leave small terminal segments, so imbalance may be tolerated, and small inversions leave large terminal segments, so imbalance is usually lethal. Specific risk estimates should come from case-specific counseling literature.
- **Example of a recombinant syndrome:** recombinant chromosome 8 (inv dup del 8p) syndrome has been reported in families with a parental pericentric inversion of chromosome 8.
- **Prenatal and preimplantation diagnosis:** karyotyping or microarray on amniotic or chorionic villus samples. Preimplantation genetic testing for structural rearrangements (PGT-SR) screens embryos for unbalanced products in carrier couples.
- **Cancer cytogenetics:** karyotype, FISH, and sequencing identify disease-defining rearrangements that guide diagnosis, prognosis, and targeted therapy (for example, imatinib for *BCR::ABL1*).

### Evolutionary Significance

- **Chromosome fusion in human evolution:** human chromosome 2 arose by head-to-head fusion of two ancestral acrocentric chromosomes still separate in chimpanzees and other great apes. Evidence includes a vestigial second centromere near 2q21.2 and interstitial telomere-like repeats at the fusion site (Ijdo and colleagues, 1991). This explains why humans have 23 chromosome pairs and other great apes have 24.
- **Inversions between species:** several chromosomes differ between humans and chimpanzees by pericentric inversions.
- **Karyotype diversity:** Indian muntjac females have a diploid number of 6 and Chinese muntjacs have 46, a difference attributed to repeated chromosome fusions.
- **Speciation:** rearrangements can reduce fertility in hybrids and suppress recombination in the rearranged region, which can protect combinations of locally adapted alleles from being broken up by gene flow (the recombination-suppression model of chromosomal speciation).
- **Supergenes:** inversions maintain co-adapted allele sets in tight linkage, for example in *Drosophila*, sparrows, butterflies, and ants.

### Experimental Engineering of Rearrangements

- **Radiation mutagenesis:** X-rays induce translocations, inversions, and deletions, as in the classical work of Muller and Bridges.
- **Cre-lox recombination:** the outcome depends on the arrangement of the *loxP* sites.

| *loxP* arrangement | Outcome of Cre recombination |
| --- | --- |
| Two sites on the same chromosome, same orientation | Deletion (excision of the intervening segment as a circle) |
| Two sites on the same chromosome, opposite orientation | Inversion of the intervening segment |
| Sites on different chromosomes | Reciprocal translocation |

- **CRISPR-Cas9:** pairs of guide RNAs targeting two loci can generate deletions, inversions, or translocations, including disease-relevant fusions such as *EML4::ALK* in cell and mouse models.
- **Synthetic genomes:** the SCRaMbLE system in synthetic yeast chromosomes (Sc2.0) uses inducible Cre-mediated rearrangement of engineered *loxP* sites to generate genome diversity.
- **Balancer chromosomes:** used in *Drosophila*, *C. elegans*, and mouse to maintain lethal or sterile mutations in stocks.

### Common Misconceptions and Pitfalls

**Key Points**

- A balanced rearrangement is not always harmless: a breakpoint can disrupt a gene or its regulation, and carriers can produce unbalanced gametes.
- Inversions do not prevent crossing over. They prevent recovery of viable recombinant products.
- Pseudolinkage is a real transmission pattern in translocation heterozygotes, not true physical linkage.
- Karyotyping cannot detect small or cryptic rearrangements, and microarrays cannot detect balanced rearrangements. Method choice should match the clinical question.
- Theoretical segregation ratios (such as one third affected for a 14;21 carrier) overestimate empirical risks, which depend on the sex of the carrier and the specific rearrangement.

**Conclusion**

Chromosomal rearrangements are heritable or acquired changes in chromosome structure caused by breakage and altered repair. The main classes are deletions, duplications, inversions, translocations, and insertions, plus complex forms such as ring chromosomes and chromothripsis. Their consequences follow from two properties: whether gene dosage is changed, and how rearranged chromosomes pair and segregate at meiosis. These properties explain suppressed recombination in inversions, pseudolinkage and semisterility in translocations, and the unmasking of recessive alleles by deletions. Together with detection methods ranging from banding to long-read sequencing, they link classical linkage genetics to clinical diagnosis, cancer biology, and evolution.

**Related Topics**

- Aneuploidy and polyploidy (changes in chromosome number)
- Meiotic recombination, chiasmata, and interference
- DNA double-strand break repair pathways
- Genetic mapping and linkage analysis
- Copy-number variation and segmental duplications
- Genomic imprinting and uniparental disomy
- Fragile sites and trinucleotide repeat expansion
- Cancer cytogenetics and fusion oncogenes
- Position-effect variegation and heterochromatin
- Chromosome territories and 3D genome organization
- Genome engineering with Cre-lox and CRISPR-Cas9
- Karyotype evolution and chromosomal speciation
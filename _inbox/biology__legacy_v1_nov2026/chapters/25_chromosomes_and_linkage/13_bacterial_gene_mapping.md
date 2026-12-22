## Bacterial Gene Mapping


### Overview

Bacterial gene mapping determines the **order of genes and the distances between them** on a bacterial chromosome. Bacteria are haploid and reproduce asexually, so they have no meiosis and no routine crossing over between two complete parental genomes. Mapping therefore relies on **partial, one-way DNA transfer** from a donor cell to a recipient cell. Three natural processes supply this transfer:

- **Conjugation:** direct cell-to-cell transfer of DNA through a pilus-based mating bridge, using a plasmid such as the fertility factor F.
- **Transformation:** uptake of free DNA from the environment by a competent cell.
- **Transduction:** transfer of bacterial DNA inside a bacteriophage particle.

In each case the recipient receives only a **segment** of donor DNA. This makes it a partial diploid (a **merozygote**) for that segment. A stable recombinant arises when the segment is integrated into the recipient chromosome by homologous recombination. Mapping uses the frequency, timing, or co-inheritance of donor alleles among such recombinants.

The main physical and genetic principles are:

- **Linkage** in bacteria means *physical linkage on the same transferred DNA fragment*. It is not the meiotic recombination frequency of eukaryotes.
- The **unit of distance** differs by method. Conjugation uses minutes of transfer time. Transduction and transformation use cotransfer frequency, which is often converted to a distance. Genome sequencing uses base pairs.
- Classical mapping gave the first genetic maps of *Escherichia coli* K-12 and *Salmonella enterica*, and it showed that the bacterial chromosome is a single circular linkage group. Modern genome sequences now supply base-pair coordinates, and the classical map is used mainly to locate and cross-check mutations.

**Key Points**

- Mapping depends on **selection**. Recombinants are rare among the cells in a mating or transduction mixture, so they are detected by plating on selective media.
- **Time of entry** (interrupted mating) gives gene order and distances across the whole chromosome, to a resolution of about 1 minute.
- **Cotransduction** and **cotransformation** give fine-scale order and distances for genes within about 100 kb (P1 phage) or a few tens of kb (transformation).
- **Complementation** (cis-trans tests) and **deletion mapping** define the boundaries of genes and fine-structure positions.
- The *E. coli* K-12 chromosome (about 4.64 Mb) is divided into a **100-minute** map. One minute corresponds to roughly 46 kb (approximate; not uniform along the chromosome).

### Terminology Refresher

- **Prototroph / auxotroph:** a prototroph grows on minimal medium. An auxotroph needs a supplement because it carries a mutation in a biosynthetic gene (for example, *leuB* mutants require leucine).
- **Genotype and phenotype notation:** genes are written in italic lowercase (*leuB*), and phenotypes in roman with a capital initial (Leu+, Leu-). Resistance and sensitivity are written as StrR and StrS (streptomycin).
- **Plasmid:** an extrachromosomal, self-replicating DNA molecule. **Episome:** a plasmid that can integrate into the chromosome.
- **Fertility factor (F plasmid):** a conjugative plasmid of about 100 kb. It carries the *tra* genes for pilus formation and DNA transfer, and an origin of transfer (*oriT*).
- **F+, F-, Hfr, F':** F+ cells carry F as a free plasmid. F- cells lack F and act as recipients. **Hfr** (high frequency of recombination) cells carry F integrated into the chromosome. **F'** (F-prime) is a plasmid that has excised from the chromosome and carries a segment of chromosomal DNA.
- **Merozygote (merodiploid):** a recipient that is diploid for only part of the genome.
- **Exconjugant:** a recipient cell after mating. **Transductant** and **transformant:** recipients after transduction or transformation.
- **Selected and unselected markers:** a selected marker is one that recombinants must carry in order to grow on the selective medium. Unselected markers are scored afterward by replica plating or other screening.
- **Homologous recombination:** exchange between DNA molecules with similar sequences. In *E. coli* it requires the RecA protein.
- **Cotransfer frequency:** the fraction of recombinants selected for one marker that also carry a second donor marker.

### Why Bacteria Require Special Mapping Methods

| Feature | Bacteria | Consequence for mapping |
| --- | --- | --- |
| Ploidy | Haploid (usually one chromosome copy per genome) | No heterozygotes. Recombinants are detected by selection, not by segregation ratios. |
| Genome form | Mostly a single circular chromosome (some species have linear or multiple chromosomes) | Linkage maps are circular. Entry orders from different Hfr strains are circular permutations. |
| Gene transfer | Partial, unidirectional, from donor to recipient | Merozygotes form. Recombinant frequencies are not symmetric. |
| Integration | Requires an even number of crossovers (usually two) to keep a circular chromosome intact | Single crossovers would linearize the circle and are lethal. |
| Frequency | Recombinants are rare (often below 1 in 10^4 to 10^6 cells for a given marker, depending on the system) | Selective plating is required. |

The following diagram shows the main strategies and how they relate.

```mermaid
flowchart TD
    BGM["Bacterial gene mapping"] --> GT["Gene-transfer based"]
    BGM --> FP["Functional and physical"]
    GT --> CONJ["Conjugation: Hfr interrupted mating and gradient of transfer"]
    GT --> TFM["Transformation: cotransformation"]
    GT --> TRD["Transduction: cotransduction with phage P1, P22, lambda"]
    FP --> CMP["Complementation: cis-trans tests with F-prime merodiploids"]
    FP --> DEL["Deletion mapping"]
    FP --> TN["Transposon insertions and Tn-seq"]
    FP --> SEQ["Genome sequencing and assembly"]
```

### Historical Milestones

| Year | Milestone |
| --- | --- |
| 1928 | Griffith observes transformation in *Streptococcus pneumoniae* |
| 1944 | Avery, MacLeod, and McCarty identify DNA as the transforming substance |
| 1946 | Lederberg and Tatum demonstrate genetic recombination in *E. coli* K-12 using auxotrophic crosses |
| 1950 | Davis' U-tube experiment shows that cell-to-cell contact is required for recombination |
| 1950 to 1953 | Cavalli-Sforza and Hayes isolate Hfr strains. Hayes shows that transfer is unidirectional (donor to recipient) |
| 1952 | Zinder and Lederberg discover transduction in *Salmonella* |
| 1955 | Wollman and Jacob develop interrupted mating. Benzer publishes fine-structure mapping of the T4 *rII* region |
| 1957 to 1958 | Jacob and Wollman deduce that the *E. coli* chromosome is circular from permuted gene orders in different Hfr strains |
| 1966 | Wu derives the relationship between cotransduction frequency and map distance |
| 1980s to 1990s | Transposon (Tn10) insertion collections and refined *E. coli* linkage maps are assembled |
| 1997 | The complete *E. coli* K-12 MG1655 genome sequence is published |
| 2000s onward | High-throughput sequencing enables Tn-seq and genome-wide mapping of mutations and insertions |

### Mapping by Conjugation

#### The F Plasmid and Its States

- **F+ × F-:** the F plasmid is transferred at high efficiency, but chromosomal genes are transferred only at very low frequency. The recipient becomes F+.
- **Hfr × F-:** F is integrated in the chromosome. A segment of the chromosome is transferred at high frequency, but F itself is rarely transferred in full, so recipients usually remain F-.
- **F' × F-:** the F' plasmid is transferred efficiently and carries a limited chromosomal segment. The recipient becomes a stable merodiploid and F'+.

**Formation of an Hfr strain.** F integrates into the chromosome by homologous recombination between insertion sequences (IS elements such as IS2, IS3, IS1, and the transposon Tn1000, also called gamma-delta) present on both F and the chromosome. Different integration sites and orientations produce different Hfr strains, each with a characteristic **origin** and **direction** of transfer.

```mermaid
flowchart TD
    FP["F+ cell with free F plasmid"] --> INT["Integration of F by recombination between IS elements"]
    INT --> HFR["Hfr cell: F inserted in the chromosome"]
    HFR --> NICK["Relaxase nicks one strand at oriT inside integrated F"]
    NICK --> TR["Nicked strand is transferred 5' end first, with rolling-circle replication"]
    TR --> MZ["Recipient F- becomes a merozygote, partially diploid for transferred DNA"]
    MZ --> REC["RecA-dependent recombination with an even number of crossovers"]
    REC --> EXC["Stable recombinant exconjugant, usually still F-"]
    HFR --> EXC2["Rare event: imprecise excision of F gives an F-prime plasmid"]
```

**Mechanism of transfer in brief:**

1. The F-encoded pilus attaches the donor to a recipient and draws the cells together, forming a mating pair with a cytoplasmic bridge.
2. A relaxase (TraI) nicks one DNA strand at *oriT*. The nicked strand's 5' end is threaded into the recipient.
3. Replication by a rolling-circle mechanism replaces the transferred strand in the donor. In the recipient, the incoming single strand is converted into a double-stranded segment.
4. The mating pair is fragile. Spontaneous or mechanical separation can stop transfer at any time, which creates a **gradient** of transferred markers.
5. Because the leading end contains the origin and a part of F, and the rest of the F plasmid sits at the trailing end, complete transfer of F requires transfer of the entire chromosome. Under typical conditions this takes about **100 minutes** at 37 °C in *E. coli* (approximate; conditions and strain affect timing).

The following schematic shows an Hfr chromosome with illustrative markers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="560" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Hfr Transfer on a Circular Chromosome (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Hfr Transfer on a Circular Chromosome (svg_diagram)</text>
<circle cx="170" cy="180" r="110" fill="none" stroke="currentColor" stroke-width="3" />
<path d="M 170 55 A 125 125 0 0 1 232.5 71.75" fill="none" stroke="#d84315" stroke-width="3" marker-end="url(#hfrArrow)" />
<circle cx="170" cy="70" r="7" fill="#d84315" stroke="#444" />
<text x="162" y="46" font-size="12" text-anchor="end" fill="currentColor">O (oriT)</text>
<circle cx="240.7" cy="95.7" r="6" fill="#90caf9" stroke="#444" />
<text x="254" y="92" font-size="12" fill="currentColor">A</text>
<circle cx="279.6" cy="170.4" r="6" fill="#a5d6a7" stroke="#444" />
<text x="293" y="175" font-size="12" fill="currentColor">B</text>
<circle cx="247.8" cy="257.8" r="6" fill="#fff59d" stroke="#444" />
<text x="258" y="275" font-size="12" fill="currentColor">C</text>
<circle cx="150.9" cy="288.3" r="6" fill="#ce93d8" stroke="#444" />
<text x="146" y="310" font-size="12" text-anchor="middle" fill="currentColor">D</text>
<circle cx="66.6" cy="217.6" r="6" fill="#ffcc80" stroke="#444" />
<text x="52" y="224" font-size="12" text-anchor="end" fill="currentColor">E</text>
<circle cx="85.7" cy="109.3" r="6" fill="#ef9a9a" stroke="#444" />
<text x="72" y="104" font-size="12" text-anchor="end" fill="currentColor">F</text>
<text x="170" y="178" font-size="11" text-anchor="middle" fill="currentColor">Circular</text>
<text x="170" y="193" font-size="11" text-anchor="middle" fill="currentColor">chromosome</text>
<text x="330" y="110" font-size="11" fill="currentColor">Hfr cell: F is integrated at O.</text>
<text x="330" y="128" font-size="11" fill="currentColor">Transfer begins at oriT and proceeds</text>
<text x="330" y="146" font-size="11" fill="currentColor">in the direction of the arrow.</text>
<text x="330" y="170" font-size="11" fill="currentColor">Order of entry: A, B, C, D, E, F.</text>
<text x="330" y="194" font-size="11" fill="currentColor">Whole chromosome: about 100 min</text>
<text x="330" y="212" font-size="11" fill="currentColor">at 37 °C in E. coli (approximate).</text>
<text x="330" y="236" font-size="11" fill="currentColor">Letters are illustrative markers.</text>
</svg>

#### Interrupted Mating (Time-of-Entry Mapping)

The **interrupted mating** technique (Wollman and Jacob) uses the fact that markers enter the recipient in a fixed order at a roughly constant rate. Mating is stopped at timed intervals, and the **earliest time at which each donor marker appears** in recipients is recorded.

**Typical design:**

| Component | Donor (Hfr) | Recipient (F-) |
| --- | --- | --- |
| Nutritional markers | Prototrophic for the markers scored (for example, A+, B+, C+) | Auxotrophic (A-, B-, C-) |
| Counterselection marker | StrS (streptomycin sensitive) | StrR (streptomycin resistant) |
| Cell ratio | 1 | About 10 (excess of recipients so that nearly every donor finds a partner) |

**Procedure:**

1. Grow donor and recipient cultures separately to log phase and mix them at time zero.
2. At intervals (for example, every 2 to 5 minutes), remove a sample and **interrupt mating** by violent agitation (originally a kitchen blender), by dilution, or by adding an agent such as phage T6 or antibodies to pili.
3. Plate each sample on **selective media**. A medium that lacks the nutrient for marker A, contains streptomycin, and is otherwise complete supports growth of only the recombinants that received A+ from the donor. Donors cannot grow because they are StrS, and unrecombined recipients cannot grow because they are A-.
4. Count colonies for each marker as a function of time.
5. Replica-plate colonies to test for **unselected** markers, if the aim is to examine cotransfer.

**Analysis:** For each marker, the number of recombinants rises linearly after the marker first enters. It then plateaus when all mating pairs have separated or all transfer has finished. The **entry time** $t_0$ is the point where the extrapolated linear rise meets the time axis:

$$R(t) = k\,(t - t_0) \quad \text{for } t_0 \le t \le t_{\text{plateau}}$$

Here $R$ is the number of recombinants, $k$ is the slope, and $t_0$ is the entry time. The distance between two markers is the difference in their entry times, in minutes:

$$d_{AB} = t_{0,B} - t_{0,A}$$

The graph below shows idealized data for three markers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 340" width="560" height="340" font-family="Arial, Helvetica, sans-serif">
<title>Interrupted Mating: Recombinants Versus Time (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Interrupted Mating: Recombinants Versus Time (svg_diagram)</text>
<text x="60" y="42" font-size="11" fill="currentColor">Extrapolating each rising line back to the time axis gives the entry time.</text>
<line x1="60" y1="260" x2="500" y2="260" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="260" x2="60" y2="52" stroke="currentColor" stroke-width="2" />
<line x1="60" y1="260" x2="60" y2="266" stroke="currentColor" />
<text x="60" y="280" font-size="11" text-anchor="middle" fill="currentColor">0</text>
<line x1="140" y1="260" x2="140" y2="266" stroke="currentColor" />
<text x="140" y="280" font-size="11" text-anchor="middle" fill="currentColor">10</text>
<line x1="220" y1="260" x2="220" y2="266" stroke="currentColor" />
<text x="220" y="280" font-size="11" text-anchor="middle" fill="currentColor">20</text>
<line x1="300" y1="260" x2="300" y2="266" stroke="currentColor" />
<text x="300" y="280" font-size="11" text-anchor="middle" fill="currentColor">30</text>
<line x1="380" y1="260" x2="380" y2="266" stroke="currentColor" />
<text x="380" y="280" font-size="11" text-anchor="middle" fill="currentColor">40</text>
<line x1="460" y1="260" x2="460" y2="266" stroke="currentColor" />
<text x="460" y="280" font-size="11" text-anchor="middle" fill="currentColor">50</text>
<line x1="132" y1="260" x2="132" y2="100" stroke="#1565c0" stroke-dasharray="3 4" />
<line x1="204" y1="260" x2="204" y2="160" stroke="#2e7d32" stroke-dasharray="3 4" />
<line x1="260" y1="260" x2="260" y2="220" stroke="#ef6c00" stroke-dasharray="3 4" />
<polyline points="60,260 132,260 300,70 460,70" fill="none" stroke="#1565c0" stroke-width="2.5" />
<polyline points="60,260 204,260 364,130 460,130" fill="none" stroke="#2e7d32" stroke-width="2.5" />
<polyline points="60,260 260,260 428,190 460,190" fill="none" stroke="#ef6c00" stroke-width="2.5" />
<text x="468" y="74" font-size="12" fill="#1565c0">A</text>
<text x="468" y="134" font-size="12" fill="#2e7d32">B</text>
<text x="468" y="194" font-size="12" fill="#ef6c00">C</text>
<text x="132" y="296" font-size="11" text-anchor="middle" fill="#1565c0">A: 9</text>
<text x="204" y="296" font-size="11" text-anchor="middle" fill="#2e7d32">B: 18</text>
<text x="260" y="296" font-size="11" text-anchor="middle" fill="#ef6c00">C: 25</text>
<text x="280" y="320" font-size="12" text-anchor="middle" fill="currentColor">Time after mixing (min)</text>
<text transform="rotate(-90 20 156)" x="20" y="156" font-size="12" text-anchor="middle" fill="currentColor">Recombinants (relative)</text>
</svg>

**Gradient of transfer.** The plateau heights decrease for markers that enter later, because a growing fraction of mating pairs separates before transfer reaches them. Under a simple model that assumes random separation at a constant rate $\lambda$, the proportion of pairs still intact at a marker with entry time $t_0$ decays as:

$$f(t_0) \approx f_0\, e^{-\lambda t_0}$$

This model is a simplification. Real gradients are affected by the strain, temperature, and mating conditions. The qualitative result holds generally: markers near the origin are transferred in a much larger fraction of the population than distant markers, and markers at the far end of the chromosome appear only rarely.

#### Recombination (Gradient) Mapping in Uninterrupted Crosses

When mating is not interrupted, the order of markers can still be inferred from the **frequency of inheritance** of unselected donor markers among recombinants selected for a given marker.

- Select for a **distal** marker (one that enters late). Unselected markers that **enter earlier** are co-inherited at a high frequency, since they must have been transferred first. The frequency is below 100% because integration is a separate event.
- Unselected markers that enter **later** than the selected one appear at a lower frequency that falls with distance from the selected marker, because the mating pair must remain intact longer.
- The proportion of unselected marker among recombinants approximately estimates the relative position and the linkage of the markers. It is most useful for ordering closely spaced markers when combined with cotransduction or other fine methods.

**Cotransfer frequency:**

$$c = \frac{N_{\text{selected + unselected}}}{N_{\text{selected}}}$$

where $N_{\text{selected}}$ is the number of recombinants carrying the selected donor allele, and $N_{\text{selected + unselected}}$ is the number that also carry the unselected donor allele. The relation between $c$ and physical distance is empirical and depends on the mating conditions.

#### Why an Even Number of Crossovers

A segment of linear donor DNA integrates into a circular recipient chromosome by exchange at two sites, a **double crossover**. A single crossover would insert the entire linear fragment into the circle and break the continuity of the chromosome. More generally, any even number of crossovers (2, 4, and so on) produces an intact circle. This is why **four crossovers** are needed to produce the rare class in a three-factor cross, as seen in the transduction example later.

#### Constructing a Circular Map from Multiple Hfr Strains

Because different Hfr strains have different origins and orientations, each transfers markers in a different order. Combining the orders of overlapping Hfr strains gives a single **circular** map.

| Hfr strain | Order of entry (first to last) |
| --- | --- |
| H1 | A B C D E F |
| H2 | C B A F E D |
| H3 | E F A B C D |
| H4 | E D C B A F |

All four orders are consistent with the circular arrangement A-B-C-D-E-F-(back to A). H1 and H3 read in the same direction but start at different points, so they have different origins with the same orientation. H2 and H4 read in the opposite direction, so F is integrated in the opposite orientation. If the chromosome were linear, the orders could not wrap around. Observing permuted orders such as F before A in one strain and A before F in another is the evidence for circularity.

#### F-Prime Plasmids and Merodiploids

An **F'** plasmid forms when F excises imprecisely from the chromosome and carries adjacent chromosomal genes (for example, F' *lac*). An F' strain transferred to a recipient produces a stable **partial diploid**. F' plasmids are used for:

- **Complementation tests** (see below).
- **Dominance tests:** whether a mutant allele is recessive or dominant over the wild-type allele in the merodiploid.
- **Rescue and mapping:** deleting or mapping genes by crossing deletion strains with point mutations carried on the F'.

#### Limitations of Conjugation Mapping

- **Resolution** is limited to about 1 minute (around 46 kb) under ideal conditions.
- **Variability:** transfer rate and entry times vary with temperature, strain, and medium, and map positions in minutes are approximations of physical position.
- **Restriction and recombination systems** of the recipient (such as restriction-modification, mismatch repair, and RecBCD activity) influence integration frequency.
- Markers very close to the origin of transfer or to the terminus are difficult to map, because transfer of the terminus is rare.
- Hfr strains require a conjugation-competent F system, which is not available in all species.

### Mapping by Transformation

**Natural competence** is the ability of some bacteria to take up and integrate free DNA. It is well studied in *Bacillus subtilis*, *Streptococcus pneumoniae*, *Haemophilus influenzae*, and *Neisseria* species. In other species, such as *E. coli*, competence is induced artificially (for example, with calcium chloride or electroporation), and that approach is mainly used for plasmids.

**Process in naturally competent species:**

1. Donor DNA is isolated and sheared or fragmented to a size on the order of a few kb to tens of kb (the size depends on the species and preparation).
2. The competent recipient binds double-stranded DNA and degrades one strand during uptake, so single-stranded DNA enters the cytoplasm.
3. RecA-dependent recombination integrates the single strand into the recipient chromosome.
4. Transformants are selected on media for the donor marker.

**Cotransformation.** Two markers are **cotransformed** when they appear together in a single transformant at a frequency higher than the product of their individual transformation frequencies. High cotransformation indicates that the markers are carried on the same donor fragment and are therefore close together on the chromosome. If only a fraction of the cells in a culture are competent, even unlinked markers are cotransformed at a frequency above the product of the individual frequencies, an effect called **congression**. Linkage is therefore inferred only when cotransformation exceeds this congression background.

**Ordering by cotransformation.** Suppose three markers a, b, and c show these cotransformation frequencies with a donor $a^+ b^+ c^+$ and a recipient $a^- b^- c^-$:

| Marker pair | Cotransformation frequency |
| --- | --- |
| a and b | 40% |
| b and c | 5% |
| a and c | 2% |

The highest cotransformation is between a and b, so they are closest. The lowest is between a and c, so they are farthest apart. The consistent order is **a-b-c**, with b in the middle.

*B. subtilis* has a circular chromosome of about 4.2 Mb. Its genetic map is traditionally drawn in degrees (0 to 360). It was mapped by transformation and by transduction with phage PBS1 (a generalized transducing phage of *Bacillus*).

### Mapping by Transduction

**Transduction** transfers donor DNA by bacteriophage particles. It lets mapping reach a much finer scale than conjugation, because the transferred segment is limited by the size of the phage head.

#### Generalized Transduction

In **generalized transduction**, a phage packages a fragment of host DNA in place of its own genome. This happens when the phage packs DNA in a "headful" mechanism from a pac site and occasionally packages host DNA instead. Any region of the donor chromosome can be transduced. Typical phages and fragments are:

| Phage | Host | Approximate DNA packaged | Approximate fraction of the host chromosome |
| --- | --- | --- | --- |
| P1 | *E. coli* | About 100 kb | About 2% (about 2 minutes) |
| P22 | *Salmonella enterica* | About 44 kb | About 1% |

A given marker is transduced at a low frequency, on the order of 10^-6 to 10^-5 transductants per phage particle (approximate; varies with phage and marker).

**Cotransduction.** Two markers are **cotransduced** when they are carried on the same transducing fragment. The cotransduction frequency of two markers declines as the distance between them approaches the fragment size. Markers more than one fragment length apart are never cotransduced.

A selected marker is chosen with a selective medium, and other markers are scored among the selected transductants. The **cotransduction frequency** is:

$$c = \frac{\text{number of transductants with both donor alleles}}{\text{number of transductants selected for one donor allele}}$$

**Wu's relationship** gives an approximate map distance $d$ from $c$, using the length $L$ of the transducing fragment (in the same units as $d$):

$$c = \left(1 - \frac{d}{L}\right)^{3} \quad \Longrightarrow \quad d = L\left(1 - c^{1/3}\right)$$

This relation was derived under specific assumptions about fragment inclusion and crossover requirements, and the cubic form is an approximation. Values of $L$ and the exponent can differ between phage systems, so estimates should be treated as approximate. For P1 in *E. coli*, $L \approx 2$ minutes is a common value.

#### Three-Factor Transduction Cross for Gene Order

For three linked markers a, b, and c, select one marker (for example, $a^+$) and score the other two. The relative frequencies of the four classes reveal the order. Consider a donor $a^+ b^+ c^+$ and a recipient $a^- b^- c^-$ where **a is at one end** of the group. Among $a^+$ transductants, the rarest class is the one that requires the most crossovers. The class that carries donor alleles for the two outside markers while keeping the recipient allele for the middle marker needs **four crossovers**, and it is the rarest. The middle marker is the one that remains recipient type in this class.

This method is reliable when the selected marker is at the end of the three. If the selected marker is in the middle, all classes need two crossovers and no class is clearly rarest, so another selection scheme is needed.

#### Specialized Transduction

In **specialized transduction**, a temperate phage (such as lambda in *E. coli*) integrates at a specific attachment site (*attλ* between *gal* and *bio*). Rare imprecise excision produces a phage particle that carries adjacent bacterial genes (for example, λ*dgal* or λ*dbio*) and has lost some phage genes. Only genes next to the integration site can be transferred, so specialized transduction is used to study that region rather than to map the whole chromosome.

| Feature | Generalized transduction | Specialized transduction |
| --- | --- | --- |
| Genes transferred | Any region of the chromosome | Only genes adjacent to the prophage insertion site |
| Mechanism | Packaging error during lytic growth | Imprecise excision of the prophage |
| Example phages | P1, P22, PBS1 | Lambda |
| Use in mapping | Cotransduction, fine mapping | Study of a limited region, gene cloning |
| Frequency | Low for each marker | Can be high in a high-frequency transduction lysate |

#### Abortive Transduction

In **abortive transduction**, the donor fragment enters the recipient but does not integrate. It can be transcribed but is not replicated, so only one daughter cell inherits it in each division. Abortive transductants form **minute colonies** and are not counted as stable recombinants. Abortive transduction can complicate scoring but can be used to test complementation.

### Complementation and Deletion Mapping

#### Complementation (Cis-Trans) Test

Two recessive mutations are in the **same gene** (cistron) if they fail to complement in the *trans* arrangement of a merodiploid, and in **different genes** if they complement. In bacteria, partial diploids are made with F' plasmids or by introducing a plasmid carrying one mutant allele into a strain with the other.

| Arrangement | Genotype of merodiploid | Result if mutations are in the same gene | Result if mutations are in different genes |
| --- | --- | --- | --- |
| Trans | Chromosome with $m_1$ and plasmid with $m_2$ | Mutant phenotype (no complementation) | Wild-type phenotype (complementation) |
| Cis (control) | One DNA molecule with $m_1 m_2$ and a second with wild type | Wild-type phenotype | Wild-type phenotype |

Complementation defines **functional units** (genes) and groups mutations by gene, but it does not give position or order. For polycistronic operons, polar effects of some mutations (such as nonsense mutations that reduce expression of downstream genes) can confuse results.

#### Deletion Mapping

A set of strains with **overlapping deletions** partitions a region into segments. A point mutation is mapped by testing whether it can recombine with each deletion to give the wild type.

- If the point mutation lies **within** the deleted region, recombination cannot produce a wild-type allele, because the deletion removes the wild-type sequence. No wild-type recombinants appear.
- If the point mutation lies **outside** the deleted region, wild-type recombinants form at a measurable frequency.

Deletion mapping can sort many mutations into a small number of intervals with a handful of crosses before fine-scale mapping within an interval. In bacteria, this is often done with F' plasmids that carry deletions, or with phage crosses.

#### Fine-Structure Mapping in Phage (Benzer)

Benzer used the *rII* region of bacteriophage T4 to map mutations within a single gene region at very high resolution. A cross of two *rII* mutants in *E. coli* B yields plaques of all genotypes. Plating on *E. coli* K(λ), which restricts *rII* mutants, shows only wild-type recombinants. The recombination frequency is:

$$RF = 2 \times \frac{\text{plaques on } E.\ coli\ K(\lambda)}{\text{plaques on } E.\ coli\ B}$$

The factor of 2 accounts for the reciprocal double-mutant recombinants, which do not form plaques on K(λ) and are not counted. The smallest recombination frequencies observed were around 0.02% (approximate), consistent with recombination between adjacent nucleotide positions. This work showed that the gene is divisible by recombination and supported the view that mutation and recombination operate at the level of single nucleotides.

### Transposon-Based and Genome-Scale Mapping

#### Transposon Insertions as Mapping Tools

A transposon such as **Tn10** (tetracycline resistance) provides a **selectable marker** that can be placed at many locations in the chromosome. Collections of strains with Tn10 insertions at known map positions allow:

- **Mapping a mutation by cotransduction with Tn10.** A P1 lysate is made on a Tn10 donor that is wild type at the locus. The lysate is used to transduce a mutant recipient. Tetracycline-resistant transductants are selected, and the fraction that also regained the wild-type phenotype is the cotransduction frequency, from which distance follows (Wu's relationship).
- **Mapping with Hfr strains** that carry Tn10 near the origin of transfer. These give a set of Hfr strains with known origins and directions for rapid placement of a new marker.
- **Locating an insertion site** by sequencing outward from the transposon junction.

#### Transposon Sequencing (Tn-seq and Related Methods)

In **Tn-seq** (also called TraDIS), a pool of random transposon insertions is grown under selection, and insertion sites are mapped by sequencing the junctions between transposon and chromosome. The number of reads per site reflects the fitness effect of an insertion. It produces a genome-wide map of genes that are essential or conditionally important. It maps *functional* information to physical coordinates, rather than giving classical linkage distances.

#### Genome Sequencing and Physical Maps

Complete genome sequences give each gene a **coordinate in base pairs**. Sequencing has largely replaced classical mapping as the source of gene positions, but classical maps are still used as a framework and as an independent check. Features that help place genes on the sequence are:

- **Origin of replication (*oriC*)** at the start of the chromosome and the **terminus region** at the opposite side, with two replichores replicated in opposite directions.
- **GC skew**, which changes sign at the origin and the terminus in many bacteria:

$$\text{GC skew} = \frac{G - C}{G + C}$$

- **Gene order conservation (synteny)** between related species, which allows genes to be mapped by homology.
- Locating mutations by **whole-genome sequencing** of a mutant and comparison with a reference genome, which can pinpoint the change directly, often after a genetic cross or selection to separate the causal mutation from background changes.

For *E. coli* K-12 MG1655, the genome is 4,641,652 bp and contains roughly 4,300 protein-coding genes. The 100-minute map and the sequence coordinates can be interconverted approximately:

$$d_{\text{kb}} \approx d_{\text{min}} \times 46$$

### Map Units and Reference Maps

#### The *E. coli* K-12 Linkage Map

The *E. coli* map is divided into 100 minutes. The zero point is at the *thr* operon, and the numbering follows the direction of transfer from the origin of the classical Hfr strain used as the reference. Selected approximate positions are:

| Gene or feature | Approximate position (min) |
| --- | --- |
| *thrA* | 0 |
| *araB* | 1 |
| *lacZ* | 8 |
| *galE* | 17 |
| *trpE* | 28 |
| *hisG* | 44 |
| *recA* | 58 |
| *oriC* | 84 |
| *ilvA* | 84 to 85 |
| *malE* | 91 |

These values are approximate. Current positions and coordinates should be checked against a maintained *E. coli* database, because positions have been refined as the sequence was annotated.

#### Other Bacterial Maps

| Organism | Genome (approximate) | Main mapping tools |
| --- | --- | --- |
| *Escherichia coli* K-12 | 4.64 Mb, circular | Hfr conjugation, P1 transduction, Tn10 collections |
| *Salmonella enterica* | About 4.8 Mb, circular | P22 transduction, Hfr and F' strains |
| *Bacillus subtilis* 168 | About 4.2 Mb, circular | Transformation, PBS1 transduction |
| *Streptococcus pneumoniae* | About 2 Mb, circular | Transformation (cotransformation) |
| *Pseudomonas aeruginosa* PAO1 | About 6.3 Mb, circular | Conjugation with plasmid FP2, transduction |
| *Streptomyces coelicolor* A3(2) | About 8.7 Mb, linear | Conjugation (plasmid SCP1), recombination mapping |

### Comparison of Mapping Methods

| Method | DNA transferred | Typical range | Approximate resolution | Distance measure |
| --- | --- | --- | --- | --- |
| Interrupted mating (Hfr) | Up to the whole chromosome | Entire chromosome | About 1 min (about 46 kb) | Minutes of entry time |
| Gradient and cotransfer frequency | Chromosome segments | Several minutes | A few minutes | Cotransfer frequency (empirical) |
| P1 cotransduction | About 100 kb fragments | About 2 min around a selected marker | A few kb to tens of kb | Cotransduction frequency, converted by Wu's relationship |
| Cotransformation | A few kb to tens of kb | Species-dependent | A few kb to tens of kb | Cotransformation frequency |
| Complementation | Plasmid or F' segment | Gene scale | Gene (cistron) | Complementation group |
| Deletion mapping | Overlapping deletions | Region scale | Interval between deletion endpoints | Interval assignment |
| Phage fine-structure mapping | Phage genome | Within a gene | Single nucleotide pair (in the best cases) | Recombination frequency |
| Genome sequencing | Not applicable | Whole genome | Base pair | Base-pair coordinates |

### A Practical Workflow for Mapping an Unknown Mutation

The usual strategy is hierarchical, moving from coarse to fine resolution.

```mermaid
flowchart TD
    A["New mutant with a selectable or scorable phenotype"] --> B["Cross with a panel of Hfr strains and test for recombinants"]
    B --> C["Locate the mutation in an interval of roughly 5 to 10 min"]
    C --> D["Use Tn10 insertions in that interval: grow P1 on Tn10 donors and transduce the mutant"]
    D --> E["Select tetracycline resistance and score restoration of the wild-type phenotype"]
    E --> F["Calculate cotransduction frequencies and place the mutation within about 1 to 2 min"]
    F --> G["Order closely linked markers with a three-factor cross"]
    G --> H["Confirm by complementation with a cloned candidate gene or by sequencing"]
```

### Worked Examples

#### Example 1: Time of Entry and Distances from Interrupted Mating

An Hfr strain (A+ B+ C+ StrS) is mated with an F- strain (A- B- C- StrR). Samples are interrupted at intervals and plated on streptomycin media selective for each marker. The linear portions of the recombinant counts are:

| Marker | Time points (min) and recombinant counts |
| --- | --- |
| A | 10 min: 20; 12 min: 60; 14 min: 100 |
| B | 20 min: 4; 25 min: 14; 30 min: 24 |
| C | 27 min: 2; 30 min: 5; 33 min: 8 |

Fit a straight line for each marker, and find the time at which the line reaches zero recombinants.

```python
def entry_time(points):
    """Least-squares line through (time, count) points on the rising
    segment; returns (entry time, slope) where the line reaches zero."""
    n = len(points)
    mean_t = sum(t for t, _ in points) / n
    mean_y = sum(y for _, y in points) / n
    num = sum((t - mean_t) * (y - mean_y) for t, y in points)
    den = sum((t - mean_t) ** 2 for t, _ in points)
    slope = num / den
    intercept = mean_y - slope * mean_t
    return -intercept / slope, slope

data = {
    "A": [(10, 20), (12, 60), (14, 100)],
    "B": [(20, 4), (25, 14), (30, 24)],
    "C": [(27, 2), (30, 5), (33, 8)],
}

for name, pts in data.items():
    t0, slope = entry_time(pts)
    print(f"{name}: slope={slope:.1f}/min, entry={t0:.1f} min")
```

**Output**



```
A: slope=20.0/min, entry=9.0 min
B: slope=2.0/min, entry=18.0 min
C: slope=1.0/min, entry=25.0 min
```

The order of entry is A, B, C. The map distances are $d_{AB} = 18 - 9 = 9$ min and $d_{BC} = 25 - 18 = 7$ min. Converting with about 46 kb per minute gives roughly 414 kb between A and B and 322 kb between B and C (approximate). The slope decreases from A to C because fewer mating pairs remain intact at later times, which is the gradient of transfer.

#### Example 2: Deducing a Circular Map

Four Hfr strains give the entry orders in the table shown earlier (H1: A B C D E F; H2: C B A F E D; H3: E F A B C D; H4: E D C B A F). The procedure is:

1. Write H1 around a circle: A, B, C, D, E, F, then back to A.
2. Check H3: starting at E and going the same direction gives E, F, A, B, C, D. This matches the circle read from a different origin.
3. Check H2 and H4: reading the circle in the opposite direction, from C gives C, B, A, F, E, D (H2), and from E gives E, D, C, B, A, F (H4).
4. Every order is a rotation or a reversal of the same cyclic sequence, so the chromosome is circular and the gene order is A-B-C-D-E-F.

If the chromosome were linear, an order such as F before A in H3 and A before F in H2 would require different orientations of the same line and would also conflict with the entry orders of the other strains.

#### Example 3: Three-Factor Cotransduction Cross

A P1 lysate is made on a donor $a^+ b^+ c^+$ and used to transduce a recipient $a^- b^- c^-$. Of 1,000 $a^+$ transductants, the classes (shown as alleles at a, b, c) are:

| Class | Number |
| --- | --- |
| $a^+ b^- c^-$ | 400 |
| $a^+ b^+ c^-$ | 380 |
| $a^+ b^- c^+$ | 10 |
| $a^+ b^+ c^+$ | 210 |

**Analysis:**

- Cotransduction of a and b: $\frac{380 + 210}{1000} = 0.59$.
- Cotransduction of a and c: $\frac{10 + 210}{1000} = 0.22$.
- The rarest class is $a^+ b^- c^+$, which has donor alleles at the outside markers and the recipient allele in the middle. It needs four crossovers, so **b is the middle marker** and the order is **a-b-c**. This agrees with the higher cotransduction frequency of a with b.

Wu's relationship converts the frequencies to distances, assuming $L = 2$ min:

```python
def wu_distance(c: float, L: float = 2.0) -> float:
    """Map distance (min) from cotransduction frequency c using
    Wu's relation c = (1 - d/L)**3, i.e. d = L * (1 - c**(1/3))."""
    return L * (1.0 - c ** (1.0 / 3.0))

KB_PER_MIN = 46.0  # approx. for E. coli K-12 (4.64 Mb / 100 min)

print(f"{'c':>5} {'d (min)':>8} {'d (kb)':>7}")
for c in [0.9, 0.7, 0.5, 0.3, 0.1]:
    d = wu_distance(c)
    print(f"{c:>5.2f} {d:>8.3f} {d * KB_PER_MIN:>7.1f}")

d_ab = wu_distance(0.59)
d_ac = wu_distance(0.22)
print(f"a-b: {d_ab:.3f} min   a-c: {d_ac:.3f} min   implied b-c: {d_ac - d_ab:.3f} min")
```

**Output**



```
    c  d (min)  d (kb)
 0.90    0.069     3.2
 0.70    0.224    10.3
 0.50    0.413    19.0
 0.30    0.661    30.4
 0.10    1.072    49.3
a-b: 0.323 min   a-c: 0.793 min   implied b-c: 0.470 min
```

The distance a to b is about 0.32 min (roughly 15 kb), and a to c is about 0.79 min (roughly 36 kb), so b to c is about 0.47 min. The values are approximate, because the relationship assumes a particular model and a fixed fragment length.

#### Example 4: Selection Scheme for an Hfr Cross

Goal: select recombinants that received marker $\text{thr}^+$ from an Hfr donor into a $\text{thr}^-$ recipient.

| Strain | Genotype | Reason |
| --- | --- | --- |
| Hfr donor | $\text{thr}^+$, $\text{Str}^S$ | Provides the wild-type allele and is killed by streptomycin |
| F- recipient | $\text{thr}^-$, $\text{Str}^R$ | Cannot grow without threonine and is resistant to streptomycin |
| Medium | Minimal agar with streptomycin, supplemented with all required nutrients except threonine | Only $\text{thr}^+$ recombinants (that are $\text{Str}^R$) can grow |

Each colony can then be replica-plated to media that test the unselected donor markers. The fraction that carry each unselected marker gives its cotransfer frequency with $\text{thr}^+$.

### Common Misconceptions and Pitfalls

**Key Points**

- **Bacterial "linkage" is not meiotic linkage.** It reflects physical co-transfer of markers on one DNA fragment or in sequence during conjugation.
- **Distances in minutes and distances by cotransduction are not interchangeable.** Wu's relationship converts one to the other only approximately, and depends on the fragment length for the particular phage.
- **Recombinants must be distinguished from unrecombined cells and from the donor.** Counterselection (for example, streptomycin resistance in the recipient and sensitivity in the donor, or auxotrophy of the donor) is essential.
- **Entry times depend on the marker position relative to the origin, not on distance from other markers.** Always measure each marker against the same origin, and combine strains to place markers near the far end.
- **The gradient of transfer reduces recombinants for late markers.** Low numbers do not imply weak linkage.
- **An even number of crossovers is needed for integration.** This is why the rarest class in a three-factor cross needs four crossovers.
- **Selected marker position matters in a three-factor cross.** When the selected marker is in the middle of the three, no class clearly needs more crossovers than the others, and the order cannot be read off directly.
- **Abortive transductants form minute colonies and are not stable recombinants.** Do not count them as integration events.
- **Complementation defines genes, not positions.** A complementation group may span more than one cistron if polar effects are present.
- **Congression can mimic linkage in transformation.** A control for cotransformation of unlinked markers is needed.
- **Numerical values (transfer rate, fragment size, kb per minute) vary** with strain, temperature, growth conditions, and the specific phage or plasmid used.

**Conclusion**

Bacterial gene mapping adapted classical genetic principles to organisms with no meiosis by exploiting partial, one-way DNA transfer. Conjugation with Hfr strains gives a whole-chromosome map in minutes of entry time and showed that the chromosome is circular. Cotransduction and cotransformation give fine-scale order and distances over tens of kb. Complementation, deletion mapping, and phage fine-structure analysis define genes and resolve positions inside them. Transposon libraries and Tn-seq extend these ideas to genome-wide functional maps. Whole-genome sequencing now supplies base-pair coordinates, while the classical methods remain central for locating mutations, constructing strains, and understanding how recombination and horizontal gene transfer shape bacterial genomes.

**Related Topics**

- Bacterial conjugation and plasmid biology
- Transformation and natural competence
- Generalized and specialized transduction
- Homologous recombination and the RecA protein
- Bacteriophage genetics and fine-structure mapping
- Transposable elements and transposon mutagenesis
- Complementation and the cis-trans test
- Operons and gene regulation (lac operon genetics)
- Bacterial chromosome structure, replication origin, and terminus
- Whole-genome sequencing and comparative genomics
- Horizontal gene transfer and genome evolution
- Genetic mapping in eukaryotes using recombination frequency
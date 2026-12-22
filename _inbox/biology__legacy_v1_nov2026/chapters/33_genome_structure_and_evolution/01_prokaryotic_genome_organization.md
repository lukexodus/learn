## Prokaryotic Genome Organization


### Overview and Scope

**Prokaryotic genome organization** describes how bacterial and archaeal genetic material is physically arranged and packaged, and how its genes are laid out and varied across cells and lineages. It covers the number, shape, and size of replicons, how DNA is compacted in the membrane-free **nucleoid**, and how replication and transcription shape gene order and content. It also covers the logic of operons, repetitive and mobile DNA, and the accessory genome acquired through horizontal gene transfer.

Prokaryotic genomes are compact, gene-dense, and highly plastic. In most free-living bacteria, protein-coding sequences occupy roughly 85-90% of the DNA, genes are frequently co-transcribed in operons, and replication origins and termini impose a strong global architecture on the chromosome.

**Key Points**

- Most prokaryotes have one circular chromosome, but linear, multipartite (multiple chromosomes), polyploid, and plasmid-augmented genomes are common.
- DNA is compacted roughly 1,000-fold by supercoiling, nucleoid-associated proteins (NAPs), and SMC-type condensin complexes, with no nuclear envelope in most species.
- Replication, not just transcription, structures gene order: strand bias, GC skew, and gene dosage gradients all trace to a bidirectional replication program.
- Genomes are mosaics of a conserved core and a variable accessory fraction, shaped by gene gain through horizontal transfer and gene loss through deletion.

### Genome Size, Gene Content, and Coding Density

Prokaryotic genome sizes span about two orders of magnitude, from roughly 0.1 Mb in insect endosymbionts to about 13-16 Mb in some myxobacteria. The values below are approximate and vary by strain and annotation method.

| Organism | Group | Genome Size (Mb) | Replicons | Approx. Protein-Coding Genes | GC Content (%) |
| --- | --- | --- | --- | --- | --- |
| *Nasuia deltocephalinicola* | Bacterial endosymbiont | ~0.11 | 1 circular | ~140 | ~17 |
| *Carsonella ruddii* | Bacterial endosymbiont | ~0.16 | 1 circular | ~180 | ~17 |
| *Mycoplasma genitalium* | Bacteria (Mollicutes) | ~0.58 | 1 circular | ~480 | ~32 |
| *Pelagibacter ubique* HTCC1062 | Bacteria (marine, streamlined) | ~1.31 | 1 circular | ~1,350 | ~30 |
| *Haemophilus influenzae* Rd | Bacteria | ~1.83 | 1 circular | ~1,700 | ~38 |
| *Bacillus subtilis* 168 | Bacteria | ~4.21 | 1 circular | ~4,200 | ~43.5 |
| *Escherichia coli* K-12 MG1655 | Bacteria | ~4.64 | 1 circular | ~4,300 | ~50.8 |
| *Mycobacterium tuberculosis* H37Rv | Bacteria | ~4.41 | 1 circular | ~4,000 | ~65.6 |
| *Vibrio cholerae* N16961 | Bacteria | ~4.03 | 2 circular | ~3,800 | ~47.7 |
| *Streptomyces coelicolor* A3(2) | Bacteria | ~8.67 | 1 linear | ~7,800 | ~72 |
| *Sorangium cellulosum* So ce56 | Bacteria (myxobacterium) | ~13.0 | 1 circular | ~9,400 | ~71 |
| *Methanocaldococcus jannaschii* | Archaea | ~1.66 (plus extrachromosomal elements) | 1 circular | ~1,700 | ~31 |
| *Sulfolobus acidocaldarius* | Archaea | ~2.23 | 1 circular | ~2,300 | ~37 |
| *Methanosarcina acetivorans* | Archaea | ~5.75 | 1 circular | ~4,500 | ~43 |

In *E. coli* K-12, about 88% of the genome is protein-coding, about 1% is stable RNA (rRNA and tRNA), and the remainder is regulatory, repetitive, or otherwise noncoding. Gene density is roughly one gene per kilobase, and intergenic regions are typically short (often a few hundred base pairs or fewer).

#### GC Content

Genomic GC content ranges from about 13% (some insect endosymbionts) to about 75% (some actinobacteria and myxobacteria). It is shaped by mutational bias, DNA repair, and lifestyle, and is relatively uniform within a genome. Regions with GC content or codon usage that deviate sharply from the genomic average are candidates for horizontally acquired DNA.

#### Scaling Laws

Gene functional categories do not scale uniformly with genome size. Across sequenced bacteria, the number of transcription factors rises roughly quadratically with total gene number, while the number of genes for core informational functions (translation, replication) stays nearly constant [approximate empirical scaling; the exponent varies with the dataset].

$$N_{TF} \propto N_{genes}^{\,\approx 2}$$

This implies that larger genomes devote disproportionate gene content to regulation, which is consistent with the greater environmental variability faced by organisms like *Streptomyces* and myxobacteria.

### Replicon Architecture

A **replicon** is a DNA molecule with its own origin of replication. Prokaryotic genomes may consist of one or several replicons.

| Architecture | Description | Examples |
| --- | --- | --- |
| Single circular chromosome | The most common state, with one origin and one terminus region | *E. coli*, *B. subtilis*, *M. tuberculosis* |
| Linear chromosome | Ends are protected by hairpin telomeres or terminal proteins | *Borrelia burgdorferi* (about 0.91 Mb, hairpin telomeres resolved by telomere resolvase ResT), *Streptomyces* (terminal inverted repeats with covalently attached terminal proteins) |
| Mixed topology | Circular and linear chromosomes coexist | *Agrobacterium tumefaciens* C58 (one circular, one linear chromosome) |
| Multipartite genome | Two or more large replicons | *V. cholerae* (about 2.96 Mb and 1.07 Mb), *Burkholderia cenocepacia* (three chromosomes) |
| Polyploid | Many genome copies per cell | *Deinococcus radiodurans* (several copies), cyanobacteria such as *Synechocystis*, giant *Epulopiscium* (reported to carry very large copy numbers) |
| Chromosome plus plasmids | Extrachromosomal elements carry accessory functions | Most bacteria; *Borrelia* carries over twenty linear and circular plasmids |

#### Chromids

A **chromid** is a secondary replicon that has plasmid-type replication and partitioning systems but carries essential (core) genes and has nucleotide composition similar to the main chromosome. The second chromosome of *V. cholerae* is the standard example. Chromid replication is often coordinated with the main chromosome. In *V. cholerae*, replication of chromosome 2 is initiated by RctB and is timed by a site on chromosome 1 (*crtS*) so that both finish at approximately the same time.

#### Nuclear Envelope Exceptions

Most prokaryotes have no nuclear envelope. Reported exceptions include Planctomycetes such as *Gemmata obscuriglobus*, in which the nucleoid is enclosed by a membrane [the topology of these membranes remains debated], and the very large sulfur bacterium *Thiomargarita magnifica*, which reportedly packages DNA into membrane-bound compartments called pepins.

### Replication-Linked Genome Organization

Replication imposes the dominant large-scale structure on a bacterial chromosome. In the typical single-chromosome case, replication starts at one origin, **oriC**, and two replisomes travel in opposite directions around the two arms (**replichores**) until they meet in the terminus region.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 460" width="640" height="460" role="img">
<rect width="640" height="460" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Circular Bacterial Chromosome Organization (svg_diagram)</text>
<circle cx="320" cy="235" r="150" fill="none" stroke="#3b6ea5" stroke-width="6" />
<path d="M320,65 A170,170 0 0 1 320,405" fill="none" stroke="#444444" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrowhead)" />
<path d="M320,65 A170,170 0 0 0 320,405" fill="none" stroke="#444444" stroke-width="1.5" stroke-dasharray="6,4" marker-end="url(#arrowhead)" />
<circle cx="320" cy="85" r="9" fill="#2e8b57" stroke="#1f5e3b" stroke-width="2" />
<rect x="379" y="95" width="8" height="8" fill="#c98a1b" />
<rect x="253" y="95" width="8" height="8" fill="#c98a1b" />
<rect x="311" y="376" width="18" height="18" fill="#b04a4a" />
<polygon points="395,355 405,375 385,375" fill="#7a4aa0" />
<polygon points="245,355 255,375 235,375" fill="#7a4aa0" />
<text x="320" y="50" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">oriC (DnaA boxes, AT-rich DUE)</text>
<text x="425" y="100" font-family="Arial, sans-serif" font-size="11" fill="#222222">rrn operons (near oriC)</text>
<text x="135" y="235" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Replichore 2</text>
<text x="505" y="235" text-anchor="start" font-family="Arial, sans-serif" font-size="12" fill="#222222">Replichore 1</text>
<text x="320" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Leading-strand gene bias</text>
<text x="320" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">GC skew: G &gt; C on leading strand</text>
<text x="320" y="261" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Dashed arrows: fork direction</text>
<text x="320" y="428" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Terminus: dif (XerCD), Ter sites (Tus), matS (MatP)</text>
<text x="420" y="395" font-family="Arial, sans-serif" font-size="11" fill="#7a4aa0">Ter fork traps</text>
</svg>

#### oriC and Initiation Control

In *E. coli*, oriC is a roughly 245 bp region with these elements:

- Several 9-bp **DnaA boxes** (consensus 5'-TTATCCACA-3') that bind the initiator protein DnaA.
- An AT-rich **DNA unwinding element (DUE)** composed of 13-mer repeats that melts first.
- Binding sites for the bending proteins IHF and Fis, which help assemble the initiation complex.
- Clustered **GATC** sites that are methylated by Dam methyltransferase.

```mermaid
flowchart LR
    A["DnaA-ATP accumulates with cell growth"] --> B["DnaA binds DnaA boxes at oriC"]
    B --> C["DnaA oligomer melts the AT-rich DUE"]
    C --> D["DnaC loads DnaB helicase"]
    D --> E["Primase and DNA Pol III holoenzyme assemble"]
    E --> F["Bidirectional replication"]
    F --> G["RIDA via Hda and clamp: DnaA-ATP converted to DnaA-ADP"]
    F --> H["SeqA sequesters hemimethylated GATC sites at oriC"]
    G -.-> A
    H -.-> B
```

Initiation is limited to once per cell cycle (at the replication-competent stage) by several redundant systems:

- **RIDA** (regulatory inactivation of DnaA): Hda and the sliding clamp convert DnaA-ATP to inactive DnaA-ADP.
- **SeqA sequestration**: SeqA binds hemimethylated GATC sites at newly replicated oriC and delays remethylation and reinitiation.
- **datA and DDAH**: The datA locus titrates DnaA and promotes its inactivation.
- **DARS**: Specific sites regenerate DnaA-ATP from DnaA-ADP.

#### Termination

Replication forks meet in the terminus region. In *E. coli*, about ten **Ter** sites bound by the protein **Tus** form a polar replication fork trap that blocks forks from one direction. In *B. subtilis*, the RTP protein plays an analogous role. Chromosome dimers produced by recombination are resolved at the **dif** site (28 bp) by the XerCD recombinases, with the septal DNA translocase **FtsK** orienting DNA via KOPS motifs.

#### GC Skew and Gene Strand Bias

Because the two strands are replicated differently (leading versus lagging), mutational and repair biases create **GC skew**, a compositional asymmetry that changes sign at the origin and terminus:

$$\text{GC skew} = \frac{G - C}{G + C}$$

In most bacteria, the leading strand is richer in G than C, giving a positive skew on the leading strand. The cumulative sum of skew across windows typically has a minimum near oriC and a maximum near the terminus, and this is used to predict origins computationally.

Genes also show a **strand orientation bias**: more genes are encoded on the leading strand than expected by chance (approximately 55% in *E. coli* and approximately 75% in *B. subtilis*; the values vary by genome). Essential and highly expressed genes are more strongly co-oriented with replication, which is attributed to avoiding head-on collisions between the replisome and RNA polymerase that cause replication stalling and R-loops [the relative contributions of selection and mutational bias are debated].

#### Gene Dosage and Multifork Replication

In fast-growing bacteria, the doubling time $\tau$ can be shorter than the time to replicate the chromosome. In *E. coli* the replication time ($C$) is about 40 min and the interval between replication termination and division ($D$) is about 20 min at 37°C. New rounds of replication then begin before the previous one finishes (**multifork replication**). The ratio of origin-proximal to terminus-proximal gene copies is:

$$\frac{\text{ori}}{\text{ter}} = 2^{C/\tau}$$

For $C = 40$ min and $\tau = 20$ min, the ratio is 4. This gene dosage gradient helps explain why rRNA operons and ribosomal protein genes cluster near oriC.

### The Nucleoid: Compaction and Supercoiling

The nucleoid is an irregular, membrane-free region of the cytoplasm containing the chromosome, associated proteins, and nascent RNA. The *E. coli* chromosome has a contour length of roughly 1.6 mm in a cell about 2 µm long, which corresponds to a linear compaction of nearly 1,000-fold [estimates depend on cell and nucleoid dimensions].

```mermaid
flowchart TD
    A["Double-stranded DNA: about 1.6 mm in E. coli"] --> B["Negative supercoiling forms plectonemes"]
    B --> C["Topological domains: about 10 kb, insulated by barriers"]
    C --> D["Nucleoid-associated proteins bend, bridge, and wrap DNA"]
    D --> E["SMC and MukBEF condensin complexes organize arms"]
    E --> F["Chromosomal interaction domains: tens to hundreds of kb"]
    F --> G["Macrodomains: Ori, Ter, Left, Right"]
    G --> H["Nucleoid occupying part of the cytoplasm"]
```

#### DNA Supercoiling

Bacterial chromosomes are **negatively supercoiled** (underwound). The **linking number** $Lk$ of a covalently closed DNA is the sum of twist and writhe:

$$Lk = Tw + Wr$$

For relaxed B-DNA with about 10.5 bp per helical turn, the reference linking number is $Lk_0 = N/10.5$ for a molecule of $N$ base pairs. The **superhelical density** is:

$$\sigma = \frac{Lk - Lk_0}{Lk_0} = \frac{\Delta Lk}{Lk_0}$$

In vivo, $\sigma$ is on the order of $-0.06$, but roughly half of this is constrained by bound proteins, so the unconstrained (torsionally active) component is smaller [approximate; values vary with growth phase and condition].

| Enzyme | Activity | Notes |
| --- | --- | --- |
| DNA gyrase (GyrA2GyrB2) | Introduces negative supercoils using ATP | Target of fluoroquinolones (GyrA) and aminocoumarins such as novobiocin (GyrB) |
| Topoisomerase I (TopA) | Relaxes negative supercoils | Counterbalances gyrase |
| Topoisomerase IV (ParC2ParE2) | Decatenates daughter chromosomes, relaxes positive supercoils | Target of fluoroquinolones |
| Topoisomerase III | Decatenation, resolves late replication intermediates | Works with RecQ-type helicases |

Transcription generates supercoiling (the **twin-domain model**): positive supercoils accumulate ahead of RNA polymerase and negative supercoils behind it. Supercoiling in turn modulates promoter activity, so topology and gene expression are coupled, and supercoiling levels respond to growth phase, osmolarity, and temperature.

The chromosome is divided into **topological domains** of roughly 10 kb on average (estimates vary, with several hundred independent domains in *E. coli*), in which supercoiling is locally constrained.

#### Nucleoid-Associated Proteins

| Protein | Binding Mode | Function |
| --- | --- | --- |
| HU | Non-specific, binds and bends DNA, prefers distorted DNA | Abundant architectural protein, compaction, supercoil constraint |
| IHF | Sequence-specific, sharp DNA bend | oriC function, site-specific recombination, promoter regulation |
| Fis | Sequence-specific, abundant in exponential phase | rRNA and tRNA promoter activation, declines in stationary phase |
| H-NS | Binds AT-rich DNA, forms bridged filaments | Silences horizontally acquired (xenogeneic) DNA |
| StpA | H-NS paralog | Modulates H-NS filaments |
| Dps | Dodecameric, stationary phase | DNA protection and condensation in stress, ferritin-like iron binding |
| Lrp | Sequence-specific global regulator | Regulation by leucine availability, DNA bending |
| MatP | Binds *matS* sites in the terminus region | Organizes the Ter macrodomain |
| SeqA | Binds hemimethylated GATC | Replication initiation control, organizes newly replicated DNA |
| MukBEF | SMC-like condensin (gamma-proteobacteria) | Chromosome organization and segregation |
| SMC-ScpAB | SMC condensin loaded at *parS* (many bacteria) | Aligns chromosome arms |
| Noc / SlmA | Nucleoid occlusion proteins | Prevent division over the nucleoid |

#### Higher-Order Organization

- **Macrodomains.** In *E. coli*, genetic and imaging data define four macrodomains (Ori, Ter, Left, Right) and two less-structured regions flanking Ori. The Ter macrodomain is organized by MatP bound to *matS* sites.
- **Chromosomal interaction domains (CIDs).** Chromosome conformation capture (Hi-C) in several bacteria reveals self-interacting domains of tens to hundreds of kilobases (for example, roughly 23 domains in *Caulobacter crescentus*). Boundaries often coincide with highly expressed genes [reported; boundary determinants differ among species].
- **Longitudinal arrangement.** The origin and terminus have defined cellular positions in some species. In *Caulobacter*, oriC is anchored at the old pole and the terminus lies at the opposite pole. In slow-growing *E. coli*, the chromosome is roughly centered with the left and right arms on opposite sides.

### Gene Organization and Expression Units

#### Operons

An **operon** is a set of adjacent genes transcribed from a shared promoter into a single polycistronic mRNA, usually with related functions. The classic example is the *lac* operon (*lacZYA*), regulated by the LacI repressor and CAP-cAMP. Operon organization has several consequences:

- Coordinated expression of functionally related genes.
- **Translational coupling**, where ribosomes terminating on one cistron re-initiate on the next. Some genes overlap by a few nucleotides (for example, a 5'-AUGA-3' stop-start overlap).
- Operons evolve and move as units, and gene neighborhoods conserved across species are used to infer functional links.
- Real transcription units are more complex than the textbook model: internal promoters, terminators, and RNA processing create overlapping transcripts, and operon structure can vary with growth condition [estimates of operon number depend on method and condition].

#### Promoters, Terminators, and Translation Signals

| Element | Features |
| --- | --- |
| sigma-70 promoter | -35 hexamer (consensus TTGACA), 17 ± 1 bp spacer, -10 hexamer (consensus TATAAT) |
| Alternative sigma factors | *E. coli* encodes seven: sigma-70 (RpoD), sigma-38 (RpoS), sigma-32 (RpoH), sigma-54 (RpoN), sigma-28 (FliA), sigma-24 (RpoE), sigma-19 (FecI), each directing a different regulon |
| Rho-independent terminator | GC-rich hairpin followed by a U-rich tract |
| Rho-dependent terminator | Rho helicase terminates transcription at C-rich, unstructured sites |
| Shine-Dalgarno sequence | Purine-rich site (consensus AGGAGG) about 5-9 nt upstream of the start codon, pairs with the 16S rRNA anti-SD |
| Start codons | AUG predominates, GUG and UUG are less frequent |

Because there is no nuclear envelope, **transcription and translation are coupled**: ribosomes begin translating nascent mRNA while it is still being transcribed.

#### Regulatory RNAs and RNA Switches

- **Small regulatory RNAs (sRNAs)** base-pair with target mRNAs, often with the chaperone Hfq, to alter stability or translation.
- **Riboswitches** are mRNA leader elements that bind metabolites (for example, thiamine pyrophosphate, SAM) and change conformation to control termination or translation.
- **Attenuation** couples transcription termination to translation of a leader peptide (classically in the *trp* operon).

### Noncoding, Repetitive, and Mobile DNA

| Element | Description | Typical Features |
| --- | --- | --- |
| rRNA operons (*rrn*) | 16S-23S-5S rRNA genes, often with tRNAs | *E. coli* has seven, *B. subtilis* about ten. Copy number correlates with growth rate potential [empirical correlation] |
| tRNA genes | Dozens per genome | *E. coli* has roughly 86 |
| REP/BIME elements | Repetitive extragenic palindromic sequences | About 35 bp imperfect palindromes, several hundred copies in *E. coli*, in intergenic regions, can affect mRNA stability and bind proteins |
| CRISPR arrays | Clustered repeats separated by spacers acquired from invading DNA | Repeats typically about 23-47 bp with similar-length spacers, adjacent to *cas* genes |
| Insertion sequences (IS) | Small transposons (about 0.7-2.5 kb) encoding a transposase | Dozens of copies in some genomes, drive rearrangements and gene inactivation |
| Composite and Tn3-family transposons | Carry cargo genes such as antibiotic resistance | Tn5, Tn10, Tn3 |
| Integrons | Capture gene cassettes via IntI integrase at *attI* sites | Class 1 integrons are major vehicles of antibiotic resistance |
| Prophages | Integrated bacteriophage genomes | *E. coli* K-12 carries several, with a number being defective (cryptic) |
| Pseudogenes | Inactivated genes | Abundant in genome-reduced pathogens such as *Mycobacterium leprae* |
| Group I and II introns, inteins | Rare self-splicing elements | Found in some genes and mobile elements |
| Defense islands | Clusters of restriction-modification, CRISPR-Cas, abortive infection, and other anti-phage systems | Often located in genomic islands |

Antibiotic resistance spreads largely because transposons, integrons, and plasmids are layered: a resistance cassette captured by an integron can sit within a transposon that resides on a conjugative plasmid.

### Genomic Plasticity and Horizontal Gene Transfer

**Horizontal gene transfer (HGT)** is the acquisition of DNA from another cell by **transformation** (uptake of free DNA), **transduction** (phage-mediated), or **conjugation** (cell-to-cell transfer, usually plasmid- or ICE-mediated). Acquired DNA is integrated by homologous recombination, site-specific recombination, or transposition.

#### Genomic Islands

A **genomic island** is a large (typically 10-200 kb) horizontally acquired segment, often with a distinct GC content or codon usage, frequently inserted at tRNA genes and flanked by direct repeats, and often encoding an integrase.

| Island or Element | Organism | Function |
| --- | --- | --- |
| SPI-1 | *Salmonella enterica* | Type III secretion system for host cell invasion |
| LEE (locus of enterocyte effacement) | Enteropathogenic and enterohemorrhagic *E. coli* | Attaching and effacing lesions, type III secretion |
| VPI-1 | *Vibrio cholerae* | Colonization factors (toxin-coregulated pilus) |
| High-pathogenicity island | *Yersinia* | Siderophore (yersiniabactin) iron acquisition |
| cag PAI | *Helicobacter pylori* | Type IV secretion of CagA |
| SCC*mec* | *Staphylococcus aureus* | Methicillin resistance cassette |
| ICE (integrative and conjugative element), for example SXT, ICE*Bs1* | *V. cholerae*, *B. subtilis* | Self-transmissible integrated elements, often carrying resistance |

Many horizontally acquired regions have high AT content and are silenced by H-NS, which allows a cell to acquire new genes without immediately incurring their expression cost. Regulators can later counter-silence them when needed.

#### Phase and Antigenic Variation

Programmed genome variation generates phenotypic diversity within clonal populations:

- **Site-specific inversion**, for example the invertible *fim* switch controlling type 1 fimbriae in *E. coli* and the Hin-mediated flagellin switch in *Salmonella*.
- **Slipped-strand mispairing** at simple sequence repeats, which changes reading frames (contingency loci) in organisms like *Neisseria*.
- **Gene conversion** from silent cassettes into an expression locus, as in pilin variation in *Neisseria gonorrhoeae* and *vlsE* variation in *Borrelia*.

#### Core, Accessory, and Pan-Genomes

- The **core genome** is the set of genes present in essentially all strains of a species.
- The **accessory (dispensable) genome** is present in some strains.
- The **pan-genome** is the union of all gene families found across the strains studied.

*E. coli* has a core genome of a few thousand gene families and a pan-genome of many thousands in large surveys, so it is described as an **open pan-genome** [counts depend on dataset size and clustering thresholds]. For example, the enterohemorrhagic O157:H7 Sakai strain has a genome of about 5.5 Mb, of which over 1 Mb is absent from K-12.

Pan-genome growth is modeled using Heaps' law. The number of new genes contributed by the $N$th genome is:

$$n = \kappa N^{-\alpha}$$

An exponent $\alpha \le 1$ indicates an open pan-genome (new genes keep appearing with each added genome), while $\alpha > 1$ indicates a closed one. The decay of the core genome size with each added genome can be fit with an exponential decay to a constant.

The **complexity hypothesis** proposes that informational genes (translation, transcription, replication), whose products participate in large multiprotein complexes, are transferred less often than operational genes (metabolism, transport) [an influential but not universal generalization].

### Plasmids and Accessory Replicons

**Plasmids** are autonomously replicating extrachromosomal elements, mostly circular, ranging from about 1 kb to over 2 Mb (megaplasmids).

| Feature | Description |
| --- | --- |
| Replication control | ColE1-type plasmids use antisense RNA (RNAI) to regulate the RNAII primer, iteron plasmids use Rep proteins, and R1 uses CopA/CopT antisense RNA |
| Copy number | From one or a few copies (F plasmid) to hundreds (high-copy ColE1 derivatives such as pBR322 derivatives) |
| Incompatibility | Plasmids sharing the same replication control or partition system cannot stably coexist, which defines incompatibility (Inc) groups |
| Conjugation | Requires an origin of transfer (*oriT*), a relaxase, and a type IV secretion-type transfer apparatus |
| Partitioning | Type I: ParA Walker ATPase with ParB-*parC*. Type II: ParM actin-like filaments (plasmid R1). Type III: TubZ tubulin-like (some *Bacillus* plasmids) |
| Addiction systems | Toxin-antitoxin (for example *ccdAB*, *hok/sok*, *parDE*) kill cells that lose the plasmid |
| Cargo | Antibiotic and heavy-metal resistance, virulence factors, catabolic pathways, symbiosis genes |

### Chromosome Segregation and Cell-Cycle Organization

Bacterial chromosome segregation is largely concurrent with replication and does not use a mitotic spindle.

- **ParABS systems** (in many bacteria such as *Caulobacter* and *B. subtilis*): ParB binds *parS* sites near oriC. ParB is a CTPase that forms a sliding-clamp spreading complex, and the ParA ATPase drives movement of the ParB-*parS* complex.
- **SMC-ScpAB condensin** is loaded at *parS* and aligns the two chromosome arms, in a manner consistent with loop extrusion [the extrusion mechanism is still under investigation].
- ***E. coli*** lacks a chromosomal ParABS system and uses MukBEF, MatP, and entropic and replication-driven forces, with FtsK completing separation near the division septum.
- **Nucleoid occlusion** (Noc in *B. subtilis*, SlmA in *E. coli*) and the **Min system** position the division septum so that it does not cut the chromosome.

### Archaeal Genome Organization

Archaeal genomes combine bacterial-like gene organization with eukaryotic-like information-processing machinery.

| Feature | Archaea |
| --- | --- |
| Chromosome | Usually one circular chromosome, sometimes plus plasmids. Size from about 0.49 Mb (*Nanoarchaeum equitans*) to about 5.75 Mb (*Methanosarcina acetivorans*) and larger |
| Origins | One in many species, multiple in others (for example, three in *Sulfolobus*, several in *Haloferax*), with Orc1/Cdc6-family initiators |
| Replisome | MCM helicase, GINS, PCNA, family B (and in Euryarchaeota, family D) DNA polymerases, similar to eukaryotes |
| Chromatin proteins | Many Euryarchaeota encode histones, which form hypernucleosome-like structures, while Crenarchaeota use proteins such as Alba, Sul7d, and Cren7 |
| Transcription | RNA polymerase related to eukaryotic Pol II, TBP and TFB-based promoters with a TATA box and BRE element |
| Gene organization | Operons and polycistronic transcripts are common |
| Introns | Mostly confined to tRNA and rRNA genes (the bulge-helix-bulge motif), rare in protein-coding genes. Inteins occur |

### Comparison with Eukaryotic Genome Organization

| Feature | Bacteria | Archaea | Eukaryotes |
| --- | --- | --- | --- |
| Genome form | Usually circular (linear in some) | Usually circular | Linear chromosomes |
| Compartmentalization | Nucleoid, usually no envelope | Nucleoid | Membrane-bound nucleus |
| Packaging proteins | NAPs (HU, IHF, H-NS), SMC | Histones or Alba/Sul7d/Cren7 | Nucleosomes, histone octamers |
| Replication origins | Typically one per replicon | One to several | Hundreds to thousands |
| Coding density | Typically 85-90% | Typically 85-90% | Often far lower (about 1-2% protein-coding in humans) |
| Introns | Rare | Mostly in tRNA/rRNA | Common in protein-coding genes |
| Operons | Common | Common | Rare (exceptions such as trypanosomatids and nematodes) |
| Transcription and translation | Coupled | Coupled | Spatially separated |
| Repetitive DNA | Modest fraction | Modest fraction | Often a large fraction |

### Genome Reduction and Streamlining

Two distinct evolutionary processes produce small genomes:

- **Reductive evolution in host-restricted lineages.** Obligate endosymbionts and pathogens (for example *Buchnera aphidicola*, about 0.64 Mb, *Carsonella ruddii*, *Mycobacterium leprae*) lose genes for functions supplied by the host. Small effective population size and strong genetic drift allow slightly deleterious deletions to fix, producing pseudogene accumulation and an AT-biased composition. Repeated bottlenecks can lead to Muller's ratchet-like degeneration.
- **Genome streamlining in large free-living populations.** Marine oligotrophs such as *Pelagibacter* (SAR11) and *Prochlorococcus* have small genomes with short intergenic regions and few pseudogenes. Selection for metabolic economy is a proposed driver [the relative roles of selection and mutational bias remain debated].

The **minimal genome** concept has been explored experimentally: the synthetic JCVI-syn3.0 cell has a 531 kb genome with 473 genes, and a notable fraction of its genes had initially unknown function. In *E. coli* K-12, the Keio single-gene deletion collection identified roughly 300 genes as essential in rich medium, with essentiality varying by growth condition.

### Analysis Methods and Workflows

#### Genome Assembly and Annotation

| Step | Tools (examples) | Notes |
| --- | --- | --- |
| Sequencing | Illumina short reads, Oxford Nanopore, PacBio HiFi | Long reads span repeats such as *rrn* operons and IS elements |
| Assembly | SPAdes (short reads), Flye, Raven, Canu (long reads), Unicycler (hybrid) | A closed genome is a circular contig with overlapping ends |
| Polishing | Medaka, Pilon | Corrects residual errors |
| Reorientation | dnaapler, manual | Rotate the sequence to begin at *dnaA* or oriC by convention |
| Quality control | CheckM2, QUAST | Completeness and contamination |
| Gene prediction | Prodigal, GeneMarkS, Glimmer | Uses codon statistics and ribosome-binding site models |
| RNA genes | tRNAscan-SE, barrnap, Infernal with Rfam |  |
| Annotation pipelines | Bakta, Prokka, NCBI PGAP | Integrate gene, RNA, and function prediction |
| CRISPR and defense | CRISPRCasFinder, MinCED, DefenseFinder, PADLOC |  |
| Prophages and islands | PHASTEST, geNomad, IslandViewer |  |
| Taxonomy and relatedness | GTDB-Tk, average nucleotide identity (ANI) | An ANI of about 95-96% is a common species boundary |
| Pan-genome | Roary, Panaroo, PPanGGOLiN | Cluster genes across strains |
| Essential genes | Tn-seq, TraDIS | Transposon insertion density mapping |
| 3D organization | Hi-C, ChIP-seq of NAPs |  |

```bash
# Annotate one genome
bakta --db db --output ecoli_out --prefix ecoli genome.fna

# Alternative: Prokka
prokka --outdir ecoli_prokka --prefix ecoli --kingdom Bacteria genome.fna

# Pan-genome from a set of GFF3 files
panaroo -i gffs/*.gff -o panaroo_results --clean-mode strict
```

Command-line options and database requirements may vary by tool version.

**Example: Cumulative GC Skew**

This toy script computes GC skew on four 10-nt windows using exact fractions and locates the cumulative-skew peak, the putative terminus. The sequence begins at the origin, so the peak marks the terminus. Real analyses use windows of several kilobases over a whole genome.

```python
from fractions import Fraction

windows = ["GGGGGCCAAT", "GGGCCATTAG", "CCCCGGATTA", "CCCCCGGAAT"]
cum = Fraction(0)
cum_values = []

print("start  skew     cumulative")
for i, w in enumerate(windows):
    g, c = w.count("G"), w.count("C")
    skew = Fraction(g - c, g + c)
    cum += skew
    cum_values.append(cum)
    print(f"{i*10:>5}  {float(skew):+.4f}  {float(cum):+.4f}")

peak = max(range(len(cum_values)), key=lambda i: cum_values[i])
print(f"putative terminus near position {(peak + 1) * 10}")
```

**Output**



```
start  skew     cumulative
    0  +0.4286  +0.4286
   10  +0.3333  +0.7619
   20  -0.3333  +0.4286
   30  -0.4286  +0.0000
putative terminus near position 20
```

**Example: Quantitative Estimates for the *E. coli* Chromosome**

```python
L = 4_641_652            # E. coli K-12 MG1655 genome length (bp)
rise_nm = 0.34           # B-DNA rise per base pair (nm)
cell_length_um = 2.0     # approximate cell length (um)
helical_repeat = 10.5    # bp per helical turn
sigma = -0.06            # approximate superhelical density
fork_speed = 1000        # replication fork speed (bp/s)

contour_nm = L * rise_nm
compaction = contour_nm / (cell_length_um * 1000)
lk0 = L / helical_repeat
d_lk = sigma * lk0
c_min = (L / 2) / fork_speed / 60

print(f"Contour length: {contour_nm / 1e6:.2f} mm")
print(f"Linear compaction vs 2 um cell: {compaction:.0f}-fold")
print(f"Relaxed linking number Lk0: {lk0:,.0f}")
print(f"Delta Lk at sigma=-0.06: {d_lk:,.0f}")
print(f"Replication time C (2 forks, 1000 bp/s): {c_min:.1f} min")
for tau in (60, 40, 20):
    print(f"tau = {tau} min -> ori:ter = {2 ** (40 / tau):.2f}")
```

**Output**



```
Contour length: 1.58 mm
Linear compaction vs 2 um cell: 789-fold
Relaxed linking number Lk0: 442,062
Delta Lk at sigma=-0.06: -26,524
Replication time C (2 forks, 1000 bp/s): 38.7 min
tau = 60 min -> ori:ter = 1.59
tau = 40 min -> ori:ter = 2.00
tau = 20 min -> ori:ter = 4.00
```

The calculated replication time (about 39 min) is consistent with the experimentally observed $C$ of about 40 min. These are idealized estimates, and real fork speeds and cell dimensions vary by strain and growth condition.

### Common Misconceptions and Pitfalls

- **"Bacteria have one circular chromosome."** This is typical but not universal. Linear, multipartite, and polyploid genomes are well documented.
- **"Prokaryotes lack chromatin proteins."** Bacteria have NAPs and SMC complexes, and many archaea have histones or histone-like proteins.
- **"An operon is a single mRNA."** Operons can be split or overlapped by internal promoters and terminators, and RNA processing alters the final transcript pool.
- **"Gene number equals complexity."** Pseudogene-rich pathogens can have genome sizes similar to species with far fewer functional genes.
- **"GC skew sign is universal."** The relationship between leading strand and skew sign holds in most bacteria, but some lineages show weak or reversed skew.
- **"Pan-genome size is a fixed property of a species."** The estimate depends on how many strains are sampled, their phylogenetic spread, and the clustering thresholds used.
- **Assembly artifacts.** Repeats longer than the read length (for example *rrn* operons and IS elements) cause fragmented short-read assemblies and collapsed repeats.

**Conclusion**

Prokaryotic genome organization reflects the combined pressures of efficient replication, compact packaging, coordinated expression, and rapid adaptation. Replicon architecture, the origin-terminus axis, nucleoid compaction, operon structure, and the core-accessory partition all follow from these pressures. Understanding this organization is the foundation for genome annotation, comparative genomics, pathogen evolution, antibiotic resistance spread, and synthetic genome design.

**Related Topics**

- Bacterial DNA replication initiation and termination
- Nucleoid-associated proteins and chromosome conformation capture
- Operon regulation and bacterial transcription factors
- Horizontal gene transfer mechanisms (transformation, transduction, conjugation)
- Mobile genetic elements: transposons, integrons, and ICEs
- CRISPR-Cas systems and anti-phage defense islands
- Plasmid biology, copy number control, and partitioning
- Archaeal chromatin and replication
- Pan-genomics and bacterial population genomics
- Genome reduction in endosymbionts and minimal genomes
- Chromosome segregation: ParABS, SMC, and MukBEF
- Eukaryotic genome organization and chromatin architecture
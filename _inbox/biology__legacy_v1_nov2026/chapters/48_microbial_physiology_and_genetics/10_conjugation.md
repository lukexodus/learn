## Conjugation

### Overview

Conjugation is the unidirectional transfer of DNA from a donor bacterium to a recipient through direct cell-to-cell contact. The process is encoded by mobile genetic elements, mainly **conjugative plasmids** (autonomously replicating extrachromosomal DNA molecules) and **integrative conjugative elements (ICEs)** (chromosomally integrated elements that excise and transfer). The donor supplies a single-stranded DNA (ssDNA) copy of the element through a membrane-spanning secretion machinery. The recipient converts it to double-stranded DNA (dsDNA), so the element is replicated, not lost, in the donor.

**Key Points**

- Conjugation requires physical contact between living cells. It is insensitive to extracellular DNase because the DNA is never exposed to the medium.
- Four modules define a conjugative element: an origin of transfer (*oriT*), a relaxase, a type IV coupling protein (T4CP), and a mating-pair formation (MPF) system, which is a type IV secretion system (T4SS).
- The relaxase nicks one strand at *oriT* and remains covalently bound to the 5′ end. Transfer is coupled to rolling-circle-like replication in the donor.
- The F plasmid of *Escherichia coli* is the reference model. Its states (F⁻, F⁺, Hfr, F′) explain chromosome mobilization and underpin classical gene mapping by interrupted mating.
- Conjugation is a major route for spreading antibiotic resistance, virulence, and catabolic genes. It is also a practical tool for moving DNA into bacteria that are hard to transform.

### Historical Foundations

| Year | Contributor(s) | Finding |
| --- | --- | --- |
| 1946 | Lederberg and Tatum | Mixing two multiply auxotrophic *E. coli* K-12 strains (one *met⁻ bio⁻*, the other *thr⁻ leu⁻ thi⁻*) gave prototrophs at about 1 per $10^7$ cells, showing genetic recombination in bacteria. |
| 1950 | Davis (U-tube experiment) | Prototrophs formed only when cells could touch. A sintered-glass filter that passed medium but not cells abolished recombination. |
| 1952–1953 | Hayes; Lederberg, Cavalli-Sforza, and Lederberg | Transfer is polar (donor to recipient). The fertility factor **F** confers donor ability. |
| 1950s | Cavalli-Sforza; Hayes | Isolation of **Hfr** (high-frequency recombination) strains. |
| 1955–1957 | Wollman and Jacob | Interrupted mating showed that genes enter the recipient in a fixed linear order over time, and that the chromosome is circular. |
| Late 1950s–1960s | Watanabe, Akiba, and colleagues | Discovery of transferable multidrug resistance (R plasmids) in enteric bacteria, which linked conjugation to clinical resistance spread. |

### Comparison With Other Horizontal Gene Transfer Routes

| Feature | Conjugation | Transformation | Transduction |
| --- | --- | --- | --- |
| DNA source | Living donor cell | Free environmental DNA | Bacteriophage particle |
| Cell contact needed | Yes | No | No (phage adsorption) |
| DNase sensitivity | Resistant | Sensitive | Resistant (DNA is in the capsid) |
| Form of DNA entering | Single-stranded | Single-stranded (after uptake) | Double-stranded |
| Typical cargo size | Plasmid to whole chromosome | Fragments, tens of kb | Phage head capacity (about 40–100 kb) |
| Machinery encoded by | Mobile element (donor) | Recipient (competence genes) | Phage |

### Genetic Elements That Drive Transfer

#### Core Modules

A **relaxase** is a site-specific, strand-specific nuclease that cleaves ssDNA at *oriT* through a catalytic tyrosine. A **type IV coupling protein (T4CP)** is a hexameric AAA+ ATPase that links the relaxase-DNA complex to the secretion channel. A **type IV secretion system (T4SS)** is a multiprotein envelope-spanning channel, and its pilus-assembling part is the **mating-pair formation (MPF)** apparatus.

| Module | Function | F plasmid example |
| --- | --- | --- |
| *oriT* | DNA site where nicking and transfer begin (about 300 bp for F) | *oriT* with *nic* site |
| Relaxase | Nicks the T-strand and covalently attaches to its 5′ end | TraI (also a 5′→3′ helicase) |
| T4CP | Recruits the relaxosome and powers substrate translocation | TraD |
| MPF/T4SS | Builds the pilus and the translocation channel | Tra/Trb proteins |
| Accessory relaxosome proteins | Bend *oriT* and stimulate nicking | TraY, TraM, host IHF |

#### Classification of Conjugative Systems

Relaxases are grouped into **MOB** families (for example MOB_F, MOB_P, MOB_Q, MOB_V). MPF systems are grouped into **MPF** types. Pairing them gives a practical typing scheme for plasmids.

| MPF type | Prototype elements | Notes |
| --- | --- | --- |
| MPF_T | RP4/RK2 (IncP), R388 (IncW), Agrobacterium Ti VirB/D4 | Related to the *Agrobacterium* T-DNA delivery system |
| MPF_F | F, R100 (IncF) | Elaborate, with a flexible pilus |
| MPF_I | R64, ColIb-P9 (IncI) | Thin flexible pilus |
| Others (for example MPF_G, MPF_FA, MPF_FATA) | Many ICEs and Gram-positive elements | Occur in other lineages |

Plasmids are also classified into **incompatibility (Inc) groups** by their replication and partitioning control. Two plasmids of the same Inc group cannot be stably maintained together. Examples are IncF, IncI, IncP, IncN, IncW, IncX, and IncH. A plasmid can be **broad-host-range** (IncP, IncW) or **narrow-host-range** (IncF).

#### Mobilizable Elements

A **mobilizable plasmid** carries an *oriT* and a relaxase (or a relaxase-recruiting protein) but lacks an MPF system. It transfers only when a coresident conjugative element supplies the MPF and T4CP in *trans*. Examples are ColE1-type plasmids and the broad-host-range plasmid RSF1010 (IncQ), which can use the RP4 machinery.

### F Plasmid Architecture and Transfer Machinery

The F plasmid is a circular dsDNA molecule of about 100 kb kept at roughly 1–2 copies per cell. Its **tra region** (about 33 kb, roughly 40 genes) encodes pilus assembly, DNA processing, regulation, and exclusion. F also carries insertion sequences (IS2, two copies of IS3, and γδ/Tn*1000*). These provide homology for integration into the chromosome.

| Protein | Role |
| --- | --- |
| TraA | Pilin subunit of the F pilus |
| TraC | ATPase associated with pilus assembly |
| TraB, TraK, TraV | Outer-membrane-associated core complex of the T4SS |
| TraD | T4CP; couples relaxosome to the channel |
| TraI | Relaxase and helicase (about 192 kDa, two functional domains) |
| TraM | Relaxosome accessory protein; links *oriT* to TraD |
| TraY | *oriT*-binding protein that promotes nicking |
| TraJ | Transcriptional activator of the main *tra* operon |
| TraN, TraG | Mating-pair stabilization |
| TraS, TraT | Entry (surface) exclusion |
| FinO, FinP | Fertility inhibition (repression of *traJ*) |

### Molecular Mechanism of DNA Transfer

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 470" width="100%" role="img" aria-label="Bacterial conjugation F plasmid transfer (svg_diagram)">
<title>Bacterial conjugation: F plasmid transfer (svg_diagram)</title>
<text x="400" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Conjugative Transfer of the F Plasmid (svg_diagram)</text>
<rect x="30" y="70" width="290" height="230" rx="70" fill="#4a90d9" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<text x="175" y="105" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Donor (F+)</text>
<circle cx="110" cy="200" r="40" fill="none" stroke="currentColor" stroke-width="3" />
<text x="110" y="205" text-anchor="middle" font-size="13" fill="currentColor">F plasmid</text>
<circle cx="110" cy="160" r="7" fill="#d9534f" />
<text x="45" y="150" font-size="12" fill="currentColor">oriT / nic</text>
<rect x="170" y="185" width="85" height="32" rx="6" fill="#f0ad4e" fill-opacity="0.35" stroke="currentColor" />
<text x="212" y="205" text-anchor="middle" font-size="12" fill="currentColor">Relaxosome</text>
<text x="110" y="270" text-anchor="middle" font-size="12" fill="currentColor">replacement-strand synthesis</text>
<rect x="290" y="165" width="40" height="80" rx="8" fill="#f0ad4e" fill-opacity="0.45" stroke="currentColor" stroke-width="2" />
<text x="310" y="262" text-anchor="middle" font-size="11" fill="currentColor">T4CP + T4SS</text>
<line x1="330" y1="190" x2="480" y2="190" stroke="currentColor" stroke-width="4" />
<circle cx="480" cy="190" r="5" fill="currentColor" />
<text x="405" y="180" text-anchor="middle" font-size="12" fill="currentColor">F pilus (TraA)</text>
<path d="M 330 225 C 380 280, 430 280, 500 225" fill="none" stroke="currentColor" stroke-width="2.5" marker-end="url(#conjArrow)" />
<text x="415" y="295" text-anchor="middle" font-size="12" fill="currentColor">T-strand + TraI (5′ end first)</text>
<rect x="480" y="70" width="290" height="230" rx="70" fill="#5cb85c" fill-opacity="0.15" stroke="currentColor" stroke-width="2" />
<text x="625" y="105" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Recipient (F-)</text>
<circle cx="640" cy="200" r="40" fill="none" stroke="currentColor" stroke-width="3" stroke-dasharray="6 4" />
<text x="640" y="196" text-anchor="middle" font-size="12" fill="currentColor">complementary</text>
<text x="640" y="212" text-anchor="middle" font-size="12" fill="currentColor">strand synthesis</text>
<text x="40" y="345" font-size="14" fill="currentColor">1. Pilus contact, retraction, and mating-pair stabilization</text>
<text x="40" y="370" font-size="14" fill="currentColor">2. Relaxase (TraI) nicks oriT and binds the 5′ end through a phosphotyrosyl bond</text>
<text x="40" y="395" font-size="14" fill="currentColor">3. T4CP (TraD) delivers the T-strand and relaxase complex through the T4SS</text>
<text x="40" y="420" font-size="14" fill="currentColor">4. Donor rebuilds the strand; recipient synthesizes the complement and recircularizes</text>
</svg>

```mermaid
flowchart TD
    A["Donor carries conjugative plasmid"] --> B["Pilus extends and contacts recipient"]
    B --> C["Pilus retracts and mating pair stabilizes"]
    C --> D["Relaxosome assembles at oriT"]
    D --> E["Relaxase nicks DNA at nic site"]
    E --> F["T-strand with relaxase on its 5-prime end"]
    F --> G["T4CP docks relaxosome to T4SS"]
    G --> H["ssDNA translocated into recipient"]
    H --> I["Donor: replacement-strand synthesis"]
    H --> J["Recipient: complementary-strand synthesis"]
    I --> K["Relaxase re-ligates and circularizes DNA"]
    J --> K
    K --> L["Transconjugant becomes a new donor"]
```

#### Step 1: Pilus Extension and Mating-Pair Formation

The donor assembles an F pilus from TraA pilin. It is a helical filament about 8 nm in diameter and up to several micrometers long. The pilus extends, binds a recipient cell, and retracts, which pulls the two envelopes together. Live-cell imaging has observed this extension and retraction cycle. **Mating-pair stabilization** then locks the cells into a stable junction. In the F system, donor outer-membrane proteins such as TraN interact with recipient outer-membrane proteins (for example OmpA) and lipopolysaccharide. Variants of such adhesins influence recipient range [details vary by plasmid and species]. Male-specific phages exploit the F pilus: filamentous phages (M13, f1, fd) attach to the tip, and RNA phages (MS2, Qβ) attach along the side. This provides a simple test for F pili.

#### Step 2: Relaxosome Assembly and Nicking

The **relaxosome** is the protein-DNA complex at *oriT*. In F it contains TraI, TraY, TraM, and the host integration host factor (IHF), which bends the DNA. TraI nicks one strand at the *nic* site by transesterification. The hydroxyl group of a catalytic tyrosine attacks the phosphodiester bond. This produces a covalent **5′-phosphotyrosyl-DNA** linkage and a free **3′-OH** on the opposite side of the nick. The relaxase uses a metal-dependent HUH-type active site (common to many relaxase families). The strand that is nicked and transferred is the **T-strand**.

#### Step 3: Substrate Recruitment and Translocation

TraM and TraI interact with the T4CP TraD, which recognizes the relaxosome and docks it to the T4SS. The TraI helicase domain unwinds the duplex in the 5′→3′ direction, and ATP-dependent translocation (TraD and the T4SS ATPases) drives the relaxase-T-strand complex through the channel. The 5′ end, attached to the relaxase, enters the recipient first. The relaxase is itself a secreted protein substrate. Whether the DNA passes through the lumen of the extended pilus or only through the envelope-spanning T4SS channel is debated [Unverified]. The balance of evidence favors transfer through the T4SS channel after pilus retraction brings the cells into contact.

#### Step 4: Donor-Side Replacement Synthesis

Host DNA polymerase III extends the free 3′-OH at the nick, replacing the transferred strand. This is a **rolling-circle-like** mechanism. The donor therefore keeps a complete plasmid, so transfer produces a copy and not a loss.

#### Step 5: Recipient-Side Events

Single-stranded DNA entering the recipient is coated by single-strand-binding protein (SSB). Complementary-strand synthesis is primed at **single-strand initiation (ssi) sequences** by host primase (DnaG) or RNA polymerase. Some plasmids also encode their own primases (for example Sog of ColIb-P9). Genes in the plasmid's **leading region** are expressed early from the single strand. For F, these include *psiB*, which dampens the recipient's SOS response (the DNA-damage response triggered by ssDNA), and *ssb*-like genes. Plasmid-encoded anti-restriction functions can protect the incoming DNA from restriction enzymes.

#### Step 6: Termination and Establishment

When the relaxase reaches the end of the T-strand, it reverses the transesterification, joining the 5′ and 3′ ends and releasing a circular ssDNA. The strand is converted to dsDNA, and the **transconjugant** (a recipient that has acquired the element) can itself donate.

#### Transfer Speed

For chromosome transfer from an Hfr strain at 37 °C, the whole *E. coli* K-12 chromosome (about 4.64 Mb) takes about 100 minutes, which gives roughly 46 kb per minute. This is the basis of the 100-minute genetic map. A plasmid of about 100 kb is transferred in a few minutes. Actual rates vary with strain, temperature, and growth conditions.

$$d_{\text{kb}} \approx 46.4 \times \Delta t_{\text{min}}$$

### Mating Types and Chromosome Mobilization

| State | Description | Transfer behavior |
| --- | --- | --- |
| F⁻ | No F plasmid; recipient | Receives DNA; cannot donate |
| F⁺ | Autonomous F plasmid | Transfers F efficiently; mobilizes chromosome only rarely (about $10^{-5}$ to $10^{-7}$ per cell) |
| Hfr | F integrated into the chromosome | Transfers chromosomal genes at high frequency, starting at integrated *oriT*; the recipient usually stays F⁻ |
| F′ | F carrying a segment of chromosomal DNA | Transfers like F⁺; recipient becomes a partial diploid (merodiploid) |

```mermaid
flowchart LR
    A["F- cell (no F plasmid)"] -->|"receives F by conjugation"| B["F+ cell (autonomous F)"]
    B -->|"RecA-dependent recombination at IS or gamma-delta homology"| C["Hfr cell (F integrated)"]
    C -->|"precise excision"| B
    C -->|"imprecise excision"| D["F-prime cell (F carries chromosomal genes)"]
    D -->|"conjugation"| E["Merodiploid recipient"]
    C -->|"chromosome transfer from oriT"| G["Recombinant recipient (usually remains F-)"]
```

#### Hfr Formation

F integrates into the chromosome by **RecA-dependent homologous recombination** (the host strand-exchange pathway) between F's IS elements and homologous IS copies scattered around the chromosome. The orientation and site of integration determine where transfer starts and in which direction it proceeds. Transfer begins at the integrated *oriT* with a short leading segment of F, followed by chromosomal genes. The remainder of F, including most *tra* genes, lies at the trailing end and is almost never transferred, because spontaneous breakage separates the mating pair long before 100 minutes elapse. This is why Hfr × F⁻ crosses rarely convert the recipient to F⁺ or Hfr.

#### Recombination After Entry

Transferred chromosomal DNA cannot replicate on its own, so it persists only if integrated into the recipient chromosome by homologous recombination (RecA-dependent, with RecBCD and RecFOR pathways participating depending on the DNA's form). Replacing an allele requires an even number of crossovers. Non-integrated fragments are lost.

#### F′ Plasmids and Sexduction

Imprecise excision of F from an Hfr strain can carry adjacent chromosomal genes (for example F′ *lac*). Transfer of such an F′ to a recipient creates a **merodiploid**, a cell with two copies of some genes. This process, called **sexduction**, is useful for dominance and complementation tests.

### Gene Mapping by Interrupted Mating

#### Principle

Because chromosomal genes enter the recipient in a fixed linear order at a nearly constant rate, **time of entry** reflects position relative to the origin. Mating mixtures are agitated vigorously (for example in a blender or by vortexing) at timed intervals to sever mating pairs. DNA transfer stops, and the recipients are plated on selective medium to score which donor markers entered.

#### Procedure

1. Mix Hfr donors (prototrophic, streptomycin-sensitive) with F⁻ recipients (auxotrophic, streptomycin-resistant) in a ratio of about 1:10.
2. Incubate statically at 37 °C and remove samples at intervals.
3. Disrupt mating pairs by vigorous agitation, dilute, and plate.
4. Select recombinants on minimal medium lacking one nutrient plus streptomycin (which kills the donors).
5. Plot the number of recombinants for each marker against time, and extrapolate the linear rise back to the time axis to obtain the **time of entry**.

#### Hfr Strains and the Circular Map

Different Hfr strains have F integrated at different positions and orientations, so they transfer the same genes in different, circularly permuted orders. Overlapping orders show that the chromosome is circular. For a hypothetical circular order A–B–C–D–E–F:

| Hfr strain | Order of transfer |
| --- | --- |
| Hfr 1 | A, B, C, D, E, F |
| Hfr 2 | D, C, B, A, F, E |
| Hfr 3 | C, D, E, F, A, B |

#### Gradient of Transmission

Markers entering early are found in a high fraction of recombinants, and late markers in few, because mating pairs separate randomly. A simple first-order model treats the probability of receiving a marker at entry time $t$ as

$$P(t) \approx e^{-kt}$$

where $k$ is the rate of spontaneous mating-pair separation per minute [Inference: simplified model; real curves depend on strain and conditions].

#### Zygotic Induction

If an Hfr donor is a λ lysogen (carrying an integrated λ prophage) and the recipient is non-lysogenic, entry of the prophage into the recipient (which lacks λ repressor) triggers lytic induction. This **zygotic induction** reduces the recovery of markers after the prophage position and can be used to map prophages.

**Example**

Hypothetical interrupted-mating results with four markers (gene names are illustrative, not real loci). A plus sign means recombinants were detected.

| Interruption time (min) | geneA | geneB | geneC | geneD |
| --- | --- | --- | --- | --- |
| 5 | – | – | – | – |
| 10 | + | + | – | – |
| 15 | + | + | – | – |
| 20 | + | + | + | – |
| 30 | + | + | + | + |

Entry times extrapolated from the full time courses: geneA 8 min, geneB 9 min, geneC 18 min, geneD 25 min.

```python
GENOME_BP = 4_641_652        # E. coli K-12 MG1655 genome size (bp)
MAP_MINUTES = 100            # length of the genetic map in minutes
KB_PER_MIN = GENOME_BP / 1000 / MAP_MINUTES

entry_times_min = {"geneA": 8, "geneB": 9, "geneC": 18, "geneD": 25}

ordered = sorted(entry_times_min.items(), key=lambda kv: kv[1])
print("Gene order (first to last):", " -> ".join(g for g, _ in ordered))

for (g1, t1), (g2, t2) in zip(ordered, ordered[1:]):
    dt = t2 - t1
    print(f"{g1} -> {g2}: {dt} min ~ {dt * KB_PER_MIN:.1f} kb")
```

**Output**



```
Gene order (first to last): geneA -> geneB -> geneC -> geneD
geneA -> geneB: 1 min ~ 46.4 kb
geneB -> geneC: 9 min ~ 417.7 kb
geneC -> geneD: 7 min ~ 324.9 kb
```

The physical distances are estimates, because the transfer rate is only approximately constant.

### Quantifying Conjugation

#### Conjugation Frequency

The simplest measure is the number of transconjugants per donor (or per recipient) after a defined mating period:

$$\text{frequency} = \frac{T}{D}$$

where $T$ is transconjugant CFU/mL and $D$ is donor CFU/mL.

#### Conjugation Rate Constant

A mass-action model describes transconjugant formation as $\frac{dT}{dt} = \gamma D R$, where $R$ is recipient density and $\gamma$ is the conjugation rate constant (mL cell⁻¹ h⁻¹). When $T$ is small relative to $D$ and $R$ and population growth during the assay is negligible, a short-assay approximation is

$$\gamma \approx \frac{T}{D \cdot R \cdot t}$$

Frequency depends on densities and time, while $\gamma$ is more comparable across experiments. Both vary by orders of magnitude with plasmid, strain, medium, and mating conditions.

**Example**

A 1-hour static liquid mating with $D = 1.0 \times 10^7$ CFU/mL, $R = 1.0 \times 10^8$ CFU/mL, and $T = 5.0 \times 10^4$ CFU/mL (illustrative values):

```python
D = 1.0e7      # donors, CFU/mL
R = 1.0e8      # recipients, CFU/mL
T = 5.0e4      # transconjugants, CFU/mL
t_h = 1.0      # mating time, hours

print(f"Transconjugants per donor:     {T / D:.2e}")
print(f"Transconjugants per recipient: {T / R:.2e}")
print(f"Conjugation rate constant (mL/cell/h): {T / (D * R * t_h):.2e}")
```

**Output**



```
Transconjugants per donor:     5.00e-03
Transconjugants per recipient: 5.00e-04
Conjugation rate constant (mL/cell/h): 5.00e-11
```

### Regulation of Transfer

#### F Plasmid: FinOP Control of *traJ*

TraJ activates the promoter of the main *tra* operon, so controlling *traJ* controls transfer. In **FinOP-regulated plasmids** (for example R100 and R1), the antisense RNA **FinP** pairs with the *traJ* mRNA leader and blocks translation, and the RNA chaperone **FinO** stabilizes FinP and promotes duplex formation. Most cells carrying such plasmids are non-transferring. Mutants that lose repression (derepressed, *drd*) transfer at high frequency. The F plasmid itself is naturally derepressed because its *finO* gene is inactivated by an IS3 insertion, so F transfers efficiently. Host factors (for example IHF, Dam methylation, Lrp, and envelope-stress pathways) also influence *tra* expression [details vary by plasmid].

#### Quorum Sensing and Signals

- **Agrobacterium Ti plasmid:** opines from plant tumors induce the quorum-sensing system TraR/TraI, which uses an acyl-homoserine lactone signal to activate conjugation at high cell density.
- **Enterococcus pheromone-responsive plasmids (for example pCF10):** recipient cells secrete a small peptide pheromone. Donors import it and release repression of transfer genes, and cell aggregation is promoted by surface adhesins. Donors also secrete an inhibitor peptide to avoid self-induction.
- **ICEBs1 of *Bacillus subtilis*:** the repressor ImmR is cleaved by the protease ImmA when activated by the RapI signal (related to cell density) or by RecA-dependent DNA damage. This excises the element and drives transfer.
- **SXT/R391-family ICEs:** SOS-responsive de-repression raises transfer after DNA damage.

#### Environmental Influences

Temperature, growth phase, cell density, pH, nutrient availability, and whether cells are in liquid or on a surface affect conjugation. Subinhibitory antibiotic concentrations have been reported to change transfer rates in some systems, but the effect is not universal [Unverified as a general rule]. All of these effects vary by plasmid and strain.

### Pilus Types and Mating Conditions

| Pilus class | Examples | Mating preference |
| --- | --- | --- |
| Thick, flexible | F, R100 (IncF) | Efficient in liquid and on surfaces |
| Thin, flexible | R64, ColIb (IncI) | Efficient in liquid |
| Rigid | RP4 (IncP), R388 (IncW) | Mainly on surfaces (solid medium, biofilms) |

Biofilms provide close, persistent cell contact and are considered hot spots for conjugative exchange, though rates vary with community composition.

### Conjugation Beyond Enterobacteria

#### Integrative Conjugative Elements

ICEs are chromosomally integrated elements that excise, form a circular intermediate, transfer by conjugation, and reintegrate. They were formerly called conjugative transposons. Their transfer machinery resembles that of conjugative plasmids, but the replication step differs, since they do not generally replicate autonomously.

| ICE | Host | Notable features |
| --- | --- | --- |
| Tn*916* (about 16 kb) | *Enterococcus faecalis* and many Gram-positives | Carries *tetM* (tetracycline resistance); excises to a circle; low target-site specificity |
| ICE*Bs1* (about 20 kb) | *Bacillus subtilis* | RapI-PhrI and SOS control of ImmR/ImmA |
| SXT/R391 family (about 100 kb) | *Vibrio cholerae* and other enterics | Multidrug-resistance gene cluster; integrates at *prfC*; SOS-regulated |
| ICE*clc* (about 103 kb) | *Pseudomonas knackmussii* B13 | Chlorocatechol degradation; activated in a small fraction of stationary-phase cells |

#### Gram-Positive Bacteria

Gram-positive conjugative systems generally lack long pili and rely on adhesins and surface aggregation to establish contact. Their T4SS-like channels are simpler in architecture.

#### Streptomycetes

*Streptomyces* plasmids (for example pIJ101) use a TraB protein related to the FtsK-like DNA translocases. Evidence indicates that **double-stranded** DNA is transferred, and the plasmid then spreads through the mycelium.

#### Archaea

Conjugative plasmids exist in archaea (for example in *Sulfolobus*). Mating in *Haloferax volcanii* involves cytoplasmic bridges and cell fusion, which is mechanistically distinct from bacterial conjugation.

#### Interkingdom Transfer

The **Agrobacterium** VirB/D4 T4SS, with relaxase VirD2 attached to the 5′ end of the T-strand, delivers T-DNA into plant cells. This is a conjugation-related process. Under laboratory conditions, *E. coli* carrying RP4-type *oriT* plasmids can also transfer DNA to yeast (*Saccharomyces cerevisiae*) and to some other eukaryotic cells.

### Barriers and Host Defenses

| Barrier | Mechanism |
| --- | --- |
| Entry (surface) exclusion | TraS (inner membrane) and TraT (outer-membrane lipoprotein) reduce transfer into cells already carrying the same plasmid, by roughly 100- to 1000-fold [approximate] |
| Plasmid incompatibility | Plasmids of the same Inc group compete for replication or partitioning and are lost |
| Restriction-modification | Cleaves incoming unmethylated ssDNA/dsDNA; plasmids may encode anti-restriction proteins (for example ArdA) |
| CRISPR-Cas immunity | Can target plasmid sequences in the recipient |
| SOS response | Incoming ssDNA can induce SOS; F-encoded PsiB limits this |
| Membrane and receptor differences | Recipient outer-membrane proteins and LPS influence mating-pair stability |

### Biological and Clinical Significance

Conjugation moves clinically important genes between strains and species. Examples (the particular plasmid types vary by region and lineage):

| Cargo | Example | Typical vector |
| --- | --- | --- |
| Extended-spectrum β-lactamases | *bla*CTX-M | IncF, IncI1 plasmids |
| Carbapenemases | *bla*KPC, *bla*NDM, *bla*OXA-48 | Diverse plasmids (for example IncX, IncL/M, IncF) |
| Plasmid-borne colistin resistance | *mcr-1* | IncI2, IncX4, IncHI2 |
| Glycopeptide resistance | *vanA* on Tn*1546* | Plasmids and transposons in enterococci |
| Catabolic pathways | Toluene degradation (TOL plasmid pWW0) | *Pseudomonas* plasmids |
| Virulence factors | Toxins, adhesins, siderophores | Virulence plasmids |

Plasmids can impose a fitness cost on their host, and compensatory mutations frequently reduce that cost over time. Transfer rates, plasmid persistence, and selection pressure together determine how fast resistance genes spread. Gut, wastewater, soil, and hospital environments are studied as transfer settings.

### Laboratory Methods

#### Standard Plate or Filter Mating

1. Grow donor and recipient separately to mid-log phase (OD₆₀₀ about 0.4–0.6) in rich medium.
2. Mix donor and recipient (commonly 1:10 donor:recipient) gently. Avoid vigorous shaking, which shears pili.
3. Mate by static incubation in liquid, or concentrate cells on a membrane filter placed on agar, at 37 °C (or the optimum for the system) for a defined time.
4. Resuspend, dilute, and plate on selective media: one agent selects the plasmid marker and another selects the recipient and counterselects the donor.
5. Count colonies, and calculate frequency and, if desired, $\gamma$.

**Controls:** plate donor alone and recipient alone on the selective medium to measure background (mutants, carry-over, reversion of auxotrophies).

#### Common Counterselection Markers

| Marker | Gene or basis | Use |
| --- | --- | --- |
| Streptomycin resistance | *rpsL* mutation | Recipient is resistant; donor is sensitive |
| Nalidixic acid resistance | *gyrA* mutation | Recipient marker |
| Rifampicin resistance | *rpoB* mutation | Recipient marker |
| Auxotrophy of the donor | For example diaminopimelic acid (DAP) requirement | Donor cannot grow on medium lacking the supplement |

#### Genetic Engineering Applications

- **Biparental mating:** an *E. coli* donor carries a mobilizable vector with an *oriT* (for example RP4/RK2 *oriT*) and chromosomally integrated transfer genes (for example strain S17-1, or the DAP-auxotrophic MFDpir). The donor delivers DNA to bacteria that are difficult to transform.
- **Triparental mating:** a helper plasmid (for example pRK2013, which supplies RK2 transfer functions) mobilizes a separate mobilizable vector from a third strain into the recipient.
- **Suicide vectors:** plasmids with a conditional origin (for example R6K, which needs the Pir protein) cannot replicate in most recipients, so they are used for gene replacement and for delivering transposons.

#### Troubleshooting

| Problem | Likely cause | Remedy |
| --- | --- | --- |
| No transconjugants | Donor and recipient pili or surface incompatible; plasmid not conjugative | Verify *tra* functions; try filter mating; confirm *oriT* and helper |
| Many false colonies | Spontaneous resistant mutants; donor carry-over | Include single-strain controls; use a stricter counterselection |
| Low frequency in liquid | Rigid-pili system | Use filter or surface mating |
| Donor survives counterselection | Incomplete killing | Use a different auxotrophy or a higher antibiotic concentration |

### Inhibiting Conjugation

Approaches under study aim to reduce plasmid spread:

- Small molecules that inhibit transfer in vitro, such as unsaturated and 2-alkynoic fatty acids, with proposed T4SS ATPases as targets [Unverified for clinical efficacy].
- Plasmid curing strategies, including CRISPR-based targeting of plasmids.
- Strategies exploiting entry exclusion or incompatibility to displace resistance plasmids.

Whether such interventions work reliably in complex communities is not established.

**Conclusion**

Conjugation is a contact-dependent mechanism in which a relaxase, a coupling protein, and a type IV secretion apparatus transfer a single strand of a mobile element from donor to recipient. The F plasmid and its Hfr and F′ derivatives explain how chromosomal genes are mobilized and how interrupted mating maps them. The same machinery, found on plasmids and ICEs across bacteria and in some archaea, spreads antibiotic resistance and metabolic traits. It is also a routine tool for moving DNA into diverse hosts. Rates and host ranges vary with the element, strain, and environment.

**Related Topics**

- Type IV secretion systems and structural biology of the F pilus
- Plasmid replication, partitioning, and incompatibility
- Transformation and natural competence
- Transduction and bacteriophage-mediated gene transfer
- Integrative conjugative elements and mobile genetic element evolution
- Homologous recombination (RecA, RecBCD, RecFOR)
- Antibiotic resistance gene dissemination and surveillance
- CRISPR-Cas and restriction-modification as barriers to horizontal gene transfer
- Quorum sensing in plasmid transfer
- Genetic tools for non-model bacteria (triparental mating, suicide vectors)
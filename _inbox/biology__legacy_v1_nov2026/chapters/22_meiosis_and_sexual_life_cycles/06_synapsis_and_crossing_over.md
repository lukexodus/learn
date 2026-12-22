## Synapsis and Crossing Over

### Overview

**Synapsis** is the close, intimate pairing of homologous chromosomes during prophase I of meiosis, normally stabilized by a protein scaffold called the **synaptonemal complex (SC)**. **Crossing over** is the reciprocal exchange of DNA segments between non-sister chromatids of homologous chromosomes, arising from the repair of programmed DNA double-strand breaks through homologous recombination. The two processes are tightly coordinated, and together they accomplish three functions:

1. **Physical linkage of homologs.** Crossovers, visible cytologically as **chiasmata**, hold each pair of homologs together until anaphase I and generate the tension needed for correct bi-orientation on the spindle.
2. **Accurate chromosome segregation.** Bivalents without a crossover are prone to premature separation and nondisjunction.
3. **Genetic diversity.** Crossing over generates new allele combinations on single chromosomes, supplementing independent assortment.

Details of the mechanisms, the dependence of synapsis on recombination, and crossover patterns vary substantially among species and between sexes. The descriptions below emphasize general patterns, with specific molecular names drawn mainly from mammals and budding yeast.


### Prerequisite Concepts

- **Homologous chromosomes (homologs):** Two chromosomes, one maternal and one paternal, that carry the same genes in the same order but may carry different alleles.
- **Sister chromatids:** The two identical DNA copies of one replicated chromosome, held together by cohesin. Non-sister chromatids are chromatids belonging to different homologs.
- **Prophase I:** The long first phase of meiosis I, divided into leptotene, zygotene, pachytene, diplotene, and diakinesis, in which pairing, synapsis, and recombination occur.
- **Bivalent (tetrad):** A synapsed pair of homologs, containing four chromatids.
- **Cohesin and REC8:** Ring-shaped protein complexes that hold sister chromatids together; REC8 is the meiosis-specific kleisin subunit.
- **Homologous recombination:** A DNA repair pathway that uses an intact homologous DNA sequence as a template to repair a double-strand break (DSB).

### Timeline of Prophase I Events

| Substage | Synapsis events | Recombination events |
| --- | --- | --- |
| Leptotene | Axial elements assemble along each pair of sister chromatids; telomeres attach to the nuclear envelope | SPO11 introduces programmed DSBs; γH2AX appears |
| Zygotene | Homolog pairing, telomere bouquet formation, and SC assembly begin | Strand invasion by RAD51 and DMC1; early recombination intermediates form |
| Pachytene | Synapsis complete along autosomes; SC fully formed | Crossover designation and resolution; MLH1 foci mark class I crossovers |
| Diplotene | SC disassembles; homologs begin to separate except at chiasmata | Chiasmata visible as crossover remnants |
| Diakinesis | Maximum chromosome condensation; compact bivalents | Chiasmata terminalize and are clearly visible |

### Homolog Pairing and Alignment

Before synapsis can occur, homologous chromosomes must find each other within a nucleus crowded with non-homologous chromosomes. Pairing is not simply a consequence of synapsis; it is a distinct step, and its mechanisms differ among organisms.

**Recombination-dependent pairing (for example, budding yeast, mice, many plants)**

- Resected single-stranded DNA ends from DSBs, coated with RAD51 and DMC1 recombinases, search for sequence homology on the partner chromosome. Stable strand invasion at many sites aligns the homologs at distances of roughly 400 nm.
- In these organisms, mutants lacking DSB formation (for example, *spo11* mutants) show severe defects in pairing and, in many cases, in synapsis.

**Recombination-independent pairing (for example, *Caenorhabditis elegans*, female *Drosophila*)**

- Specialized chromosomal sites called **pairing centers** (in *C. elegans*) bind specific proteins (ZIM/HIM-8 family) and connect to cytoskeletal motors through the nuclear envelope, promoting homolog recognition and synapsis independent of DSBs.
- In *Drosophila* females, synapsis occurs even in the absence of DSBs, partly because homologs are already paired somatically.

**Telomere bouquet and chromosome movements**

- Telomeres attach to the inner nuclear envelope through meiosis-specific proteins (such as TERB1, TERB2, and MAJIN in mammals) and connect through the **LINC complex** (SUN1/KASH5 in mammals) to cytoplasmic microtubules and dynein.
- Rapid, vigorous chromosome movements driven by these connections promote homolog encounters and help disentangle non-homologous associations ("interlocks").
- In many species, telomeres cluster transiently on a small region of the nuclear envelope, forming the **bouquet**.

### The Synaptonemal Complex

#### Structure

The synaptonemal complex is a tripartite, ladder-like protein structure, about 100 nm wide in many species, that forms between aligned homologs.

| Component | Description | Examples (mammals) | Examples (budding yeast) |
| --- | --- | --- | --- |
| Axial/lateral elements | Protein cores that organize each pair of sister chromatids into loop arrays along an axis | SYCP2, SYCP3, HORMAD1, HORMAD2 | Red1, Hop1 |
| Transverse filaments | Coiled-coil proteins spanning the space between lateral elements | SYCP1 | Zip1 |
| Central element | Structure in the midline of the SC, stabilizing the transverse filaments | SYCE1, SYCE2, SYCE3, TEX12, SIX6OS1 | Ecm11, Gmc2 |

Chromatin loops extend outward from the axes, with the axis itself containing REC8-cohesin, which ties each pair of sister chromatids together along their lengths.

#### Assembly and Disassembly

- **Assembly:** SC assembly initiates at sites where recombination intermediates are being stabilized (in organisms where synapsis depends on recombination) or at pairing centers. It then extends along the chromosomes in a process often described as "zipping."
- **Polymerization:** Transverse filaments associate end-to-end and side-by-side, forming a liquid-crystal-like material. [Inference] Some evidence suggests the SC behaves as a liquid-crystalline phase, which may help explain how it propagates along chromosomes and spreads regulatory signals, but the physical model is still under investigation.
- **Disassembly:** At diplotene, the SC is removed in a process that depends on phosphorylation (for example, by Polo-like kinase and Aurora kinases), leaving homologs connected at chiasmata.

#### Roles of the SC

- Stabilizes homolog alignment and promotes recombination intermediates to mature properly.
- Contributes to **crossover interference** by acting as a medium for signal transmission along the chromosome.
- Segregates repair outcomes: recombination intermediates are physically embedded within the SC and processed by recombination nodules.
- [Inference] It may help maintain separation between the two homologs so that crossovers occur between non-sister chromatids rather than sister chromatids, though this role also depends on other proteins.

### Meiotic Recombination Pathway

Crossing over is the outcome of a regulated DNA repair pathway initiated by programmed DSBs.

#### Step-by-Step Mechanism

1. **DSB formation.** SPO11, a topoisomerase VI–like protein acting with TOPOVIBL (mammals), cleaves DNA and remains covalently attached to the 5′ ends. In mammals, hundreds of DSBs (on the order of 200 to 400 per meiocyte) are formed, far more than the eventual number of crossovers. DSB locations are shaped by chromatin features, including PRDM9-directed histone methylation (H3K4me3) in mice and humans.
2. **End processing.** The MRN complex (MRX in yeast) with CtIP (Sae2) nicks near the SPO11-bound end, and exonucleases such as EXO1 resect the 5′ strand, leaving 3′ single-stranded tails.
3. **Strand exchange.** RAD51 and the meiosis-specific recombinase DMC1 form nucleoprotein filaments on the 3′ tails and catalyze invasion of the homologous duplex, preferentially from the homolog rather than the sister chromatid. This forms a displacement loop (**D-loop**).
4. **DNA synthesis.** The invading 3′ end is extended using the homolog as a template.
5. **Fate decision (noncrossover versus crossover).**
   - **Synthesis-dependent strand annealing (SDSA):** The extended strand is displaced and anneals back to the other broken end, producing a **noncrossover** (with possible gene conversion).
   - **Second-end capture:** The other end of the DSB anneals to the displaced strand, producing a **single-end invasion intermediate** that matures into a **double Holliday junction (dHJ)**.
6. **dHJ resolution.** dHJs are resolved specifically as **crossovers** by the MLH1–MLH3 endonuclease (with help from EXO1 and, in yeast, Sgs1, among others).
7. **Gene conversion.** Mismatch repair of heteroduplex DNA can cause one allele to replace another, giving non-Mendelian segregation ratios such as 3:1 instead of 2:2.

#### Two Crossover Pathways

| Feature | Class I (ZMM-dependent) | Class II |
| --- | --- | --- |
| Fraction of crossovers | Majority in many species (about 85–90% in mouse and about 70–80% in budding yeast, approximate values) | Minority |
| Key proteins | MSH4–MSH5, ZIP2, ZIP3 (RNF212/HEI10 in mammals), MLH1–MLH3 | MUS81–EME1 (Mus81–Mms4), SLX1–SLX4, Yen1/GEN1 |
| Subject to interference | Yes | Generally not |
| Cytological marker | MLH1 foci | None specific |
| Intermediate | dHJ resolved asymmetrically | Various joint molecules, including nicked structures |

The relative contribution of each pathway differs among species. Some organisms (for example, fission yeast and *Aspergillus nidulans*) lack synaptonemal complexes and class I interference entirely, relying on class II-type events.

```mermaid
flowchart TD
    A["SPO11 creates DSB<br/>leptotene"] --> B["5' to 3' resection<br/>MRN, CtIP, EXO1"]
    B --> C["RAD51 and DMC1 filament<br/>strand invasion"]
    C --> D["D-loop and DNA synthesis"]
    D --> E{"Fate decision"}
    E -->|"SDSA"| F["Noncrossover<br/>possible gene conversion"]
    E -->|"Second-end capture"| G["Single-end invasion<br/>then double Holliday junction"]
    G --> H{"Resolution pathway"}
    H -->|"Class I: MLH1-MLH3"| I["Crossover, interference-sensitive"]
    H -->|"Class II: MUS81 and others"| J["Crossover, interference-insensitive"]
```

### Crossover Regulation

Crossover patterns are not random. Several regulatory phenomena ensure that crossovers are appropriately numbered and spaced.

**Crossover assurance (obligate crossover)**

- Each pair of homologs generally receives at least one crossover, which is required for stable bivalent formation and regular segregation. Even the smallest human chromosomes typically receive one or more crossovers.
- In some organisms (for example, *C. elegans*), exactly one crossover per bivalent is the rule.

**Crossover interference**

- A crossover reduces the probability of another crossover nearby on the same chromosome, so crossovers are more evenly spaced than expected by chance.
- Interference acts over distances of megabases in mammals and is class I specific.
- Several models have been proposed, including mechanical stress (beam-film) models and coarsening models involving diffusion of pro-crossover factors such as RNF212 and HEI10 along the SC. [Inference] The coarsening model, in which HEI10 accumulates at a subset of sites at the expense of others, is currently well supported in plants and mammals, but the details differ among systems and remain debated.

**Crossover homeostasis**

- The number of crossovers is buffered against variation in the number of initiating DSBs. When DSB numbers are reduced, the proportion of DSBs that become crossovers rises, helping maintain at least the obligate crossover.

**Crossover designation**

- Early in pachytene, a subset of recombination intermediates is selected for crossover fate through the accumulation of pro-crossover proteins (for example, MutSγ, RNF212, HEI10, CDK2). The remaining intermediates are repaired as noncrossovers.

**Quantitative picture (human, approximate)**

- Genome-wide, there are on the order of 20 to 40 crossovers per meiosis, with higher average counts in female meiosis than in male meiosis. Counts vary considerably among individuals.
- Roughly 1 to 3 crossovers occur per bivalent, scaled with chromosome length.
- Crossovers are concentrated in **recombination hotspots**, short regions (about 1–2 kb) of elevated activity, whose positions in humans and mice are determined largely by PRDM9 binding.

### Chiasmata

A **chiasma** (plural **chiasmata**) is the cytological manifestation of a crossover. It becomes visible at diplotene and diakinesis, when the SC has dissolved but homologs remain joined.

- Chiasmata, together with cohesion along the chromosome arms distal to the crossover, physically link homologs.
- Chiasmata **terminalize** (slide toward chromosome ends) as chromosomes condense further.
- In anaphase I, arm cohesin distal to the chiasma is cleaved by separase, allowing the homologs to separate.
- Bivalent shapes reflect the number and position of chiasmata: a single chiasma gives a cross or rod shape, and two chiasmata may give a ring.

The mean number of chiasmata per cell in a diploid organism can be related to genetic map length. Because each chiasma corresponds to one crossover involving two of four chromatids, one crossover per bivalent gives an average of 50 cM (50 map units) for that chromosome. Using $x$ as the mean number of crossovers per bivalent:

$$\text{map length (cM)} = 50 \times x$$

### Genetic Consequences

#### Recombinant Chromatids

A single crossover between two heterozygous linked loci produces four chromatids in the bivalent: two parental and two recombinant. Only two of the four chromatids participate in any given crossover.

**Example: Single Crossover Between Two Linked Loci**

A diploid cell has genotype $AB/ab$. After replication, each homolog has two identical chromatids. A single crossover occurs between the loci $A$ and $B$, between one chromatid of each homolog.

1. Before the crossover, the bivalent has chromatids $AB$, $AB$ (homolog 1) and $ab$, $ab$ (homolog 2).
2. After the crossover, the four chromatids are $AB$, $Ab$, $aB$, $ab$.
3. After meiosis I and II, the four gametes carry $AB$, $Ab$, $aB$, and $ab$ respectively.
4. In meioses with a crossover in this interval, 50% of gametes are recombinant.

#### Recombination Frequency and Map Distance

The recombinant frequency $r$ between two loci is:

$$r = \frac{\text{number of recombinant gametes}}{\text{total gametes}}$$

Because a crossover in the interval yields only 50% recombinant gametes, the maximum observed recombinant frequency between any two loci is 0.5, regardless of how far apart they are (unlinked genes also show $r = 0.5$). By definition, 1% recombination corresponds to 1 centimorgan (cM) for short distances.

For longer distances, multiple crossovers occur and double crossovers cancel recombinant classes. Mapping functions correct for this. **Haldane's mapping function** assumes no interference:

$$d = -\frac{1}{2}\ln\left(1 - 2r\right)$$

Here $d$ is the map distance in Morgans and $r$ is the recombinant frequency. **Kosambi's mapping function** allows for positive interference:

$$d = \frac{1}{4}\ln\left(\frac{1 + 2r}{1 - 2r}\right)$$

**Example: Converting Recombinant Frequency to Map Distance**

For $r = 0.30$:

- Haldane: $d = -0.5 \ln(1 - 0.60) = -0.5 \ln(0.40) \approx 0.458$ M, or about 45.8 cM.
- Kosambi: $d = 0.25 \ln(1.60 / 0.40) = 0.25 \ln(4.0) \approx 0.347$ M, or about 34.7 cM.

Both values exceed the raw 30 cM, and they differ from each other because they make different assumptions about interference.

#### Coefficient of Coincidence and Interference

For three linked loci, the observed number of double crossovers can be compared to the number expected if the two intervals recombined independently:

$$\text{coefficient of coincidence (c.o.c.)} = \frac{\text{observed double crossovers}}{\text{expected double crossovers}}$$



$$I = 1 - \text{c.o.c.}$$

Here $I$ is the interference. Positive interference ($I > 0$) means fewer double crossovers than expected.

**Example: Three-Point Cross Interference**

In a three-point cross, the recombinant frequencies are 0.10 for interval 1 and 0.20 for interval 2. The expected double crossover frequency is $0.10 \times 0.20 = 0.020$. If 1.0% of 2000 offspring (20 individuals) are observed double crossovers:

- Observed double crossover frequency $= 20/2000 = 0.010$.
- c.o.c. $= 0.010 / 0.020 = 0.50$.
- $I = 1 - 0.50 = 0.50$.

Half of the expected double crossovers were suppressed by interference.

#### Independent Assortment Versus Crossing Over

- Genes on **different chromosomes** assort independently ($r = 0.5$).
- Genes **far apart on the same chromosome** also give $r \approx 0.5$ because of one or more crossovers between them, though they are genetically linked in principle.
- Genes **close together** on a chromosome usually remain together (low $r$), creating **linkage groups**.

#### Gene Conversion

Because recombination involves heteroduplex DNA and mismatch repair, a heterozygous site near a DSB can be converted from one allele to the other without a reciprocal exchange. In tetrad analysis, this appears as a 3:1 or 1:3 ratio instead of 2:2. Gene conversion events are associated with both crossover and noncrossover outcomes and contribute to biased transmission and the evolution of recombination hotspots (for example, biased gene conversion favoring GC alleles).

### Synapsis of Sex Chromosomes

In heterogametic individuals (for example, mammalian XY males), the X and Y chromosomes are largely non-homologous.

- Pairing and recombination are restricted to **pseudoautosomal regions (PARs)**. In humans, PAR1 undergoes an obligate crossover in male meiosis, and its recombination rate per base pair is very high.
- The unsynapsed, non-PAR regions form the **XY body (sex body)** and are transcriptionally silenced through **meiotic sex chromosome inactivation (MSCI)**, associated with γH2AX, BRCA1, ATR, and related factors.
- Failure of X–Y pairing and recombination in PARs is a known cause of male meiotic arrest and of XXY and XYY nondisjunction.
- Other organisms use different sex chromosome pairing strategies, including achiasmate pairing at specific sites in *Drosophila* males.

### Variation Among Organisms

| Organism or group | Notable features of synapsis and crossing over |
| --- | --- |
| Budding yeast (*S. cerevisiae*) | Recombination-dependent synapsis; strong interference; ZMM pathway; well-characterized DSB hotspots |
| Fission yeast (*S. pombe*) | No canonical SC (uses linear elements); no strong interference; high recombination per kb |
| *C. elegans* | Pairing centers drive synapsis; exactly one crossover per chromosome; strong interference; holocentric chromosomes |
| *Drosophila melanogaster* | Females have SC and crossing over; males are **achiasmate**, with no crossing over and no SC |
| Mouse and human | Recombination-dependent synapsis; PRDM9-guided hotspots; class I and class II crossovers; higher female crossover rate in humans |
| *Arabidopsis* | ZMM pathway with HEI10; strong interference; recombination influenced by chromatin and centromere suppression |
| Silkworm (*Bombyx mori*) females | Achiasmate female meiosis despite normal SC-like structures [reported; mechanism specifics vary] |

### Consequences of Failure

**Defects in synapsis**

- Unsynapsed chromosomes trigger the **pachytene (synapsis/recombination) checkpoint**, leading to arrest and apoptosis, particularly in spermatocytes. Mouse mutants lacking *Sycp1*, *Sycp3*, or *Syce* genes show infertility with differing severity in males and females.

**Defects in recombination**

- *Spo11*, *Dmc1*, *Msh4*, *Msh5*, and *Mlh1* mutant mice show meiotic arrest or severe reductions in crossover formation, producing sterility or high aneuploidy.
- Reduced crossover number or poor crossover positioning is associated with increased meiotic nondisjunction. For example, in human oocytes, trisomy 21 of maternal meiosis I origin is correlated with reduced recombination, and both telomeric and pericentromeric crossovers have been associated with different error types.

**Clinical associations**

- Variants in meiotic genes can contribute to infertility, premature ovarian insufficiency, and recurrent pregnancy loss, with the genetic architecture varying considerably across populations and individuals.

### Experimental Observation

**Key Points** on the main techniques are listed first, followed by detail.

**Key Points**

- Cytological methods visualize synapsis and crossovers directly, while genetic and sequencing methods map crossovers.
- Different markers stage the cell: axial elements, SC, DSBs, and crossover sites.

**Methods**

- **Chromosome spreads with SYCP3 and SYCP1 immunostaining:** Distinguish leptotene (SYCP3 only, short fragments), zygotene (partial SYCP1), and pachytene (full SYCP1 along all autosomes) cells.
- **γH2AX, RAD51, and DMC1 foci:** Mark DSBs and early recombination intermediates; foci counts peak in leptotene–zygotene and decline in pachytene.
- **MLH1 foci counting:** Mark class I crossover sites in pachytene spreads, giving per-cell and per-bivalent crossover counts.
- **Electron microscopy (EM) of silver-stained spreads:** Reveals the tripartite SC ultrastructure and recombination nodules.
- **Super-resolution microscopy (for example, structured illumination or STORM):** Resolves SC architecture and protein positions within the complex.
- **Chiasma counts in diakinesis or metaphase I spreads:** Provide an estimate of crossover number.
- **Tetrad analysis (yeast, *Neurospora*, *Chlamydomonas*):** Allows direct recovery of all four meiotic products, detecting crossovers, noncrossovers, and gene conversion.
- **Pedigree and sperm or single-gamete sequencing:** Maps crossovers genome-wide at high resolution in humans and other species.
- **Genetic mapping crosses:** Three-point testcrosses estimate recombinant frequencies and interference.

**Example: Computing Map Distance and Interference in Python**

```python
import math

def haldane(r):
    return -0.5 * math.log(1 - 2 * r)

def kosambi(r):
    return 0.25 * math.log((1 + 2 * r) / (1 - 2 * r))

def interference(obs_dco, n_total, r1, r2):
    expected = r1 * r2 * n_total
    coc = obs_dco / expected
    return coc, 1 - coc

r = 0.30
print(f"Haldane: {haldane(r) * 100:.1f} cM")
print(f"Kosambi: {kosambi(r) * 100:.1f} cM")

coc, I = interference(obs_dco=20, n_total=2000, r1=0.10, r2=0.20)
print(f"c.o.c. = {coc:.2f}, interference = {I:.2f}")
```

**Output**



```
Haldane: 45.8 cM
Kosambi: 34.7 cM
c.o.c. = 0.50, interference = 0.50
```

### Diagrams

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" font-family="sans-serif" font-size="13" stroke-linecap="round">
<title>Synapsis and Crossing Over (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Synapsis and Crossing Over (svg_diagram)</text>

<text x="130" y="58" text-anchor="middle" font-weight="bold" fill="currentColor">1. Unpaired homologs</text>

<line x1="60" y1="90" x2="200" y2="90" stroke="`#d62728`" stroke-width="4" />

<line x1="60" y1="102" x2="200" y2="102" stroke="`#d62728`" stroke-width="4" />

<line x1="60" y1="170" x2="200" y2="170" stroke="`#1f77b4`" stroke-width="4" />

<line x1="60" y1="182" x2="200" y2="182" stroke="`#1f77b4`" stroke-width="4" />

<circle cx="130" cy="96" r="5" fill="`#888888`" stroke="currentColor" />

<circle cx="130" cy="176" r="5" fill="`#888888`" stroke="currentColor" />

<text x="130" y="140" text-anchor="middle" font-size="11" fill="currentColor">DSBs made by SPO11</text>

<text x="130" y="154" text-anchor="middle" font-size="11" fill="currentColor">(leptotene)</text>

<text x="400" y="58" text-anchor="middle" font-weight="bold" fill="currentColor">2. Synapsis, SC assembled</text>

<line x1="330" y1="90" x2="470" y2="90" stroke="`#d62728`" stroke-width="4" />

<line x1="330" y1="102" x2="470" y2="102" stroke="`#d62728`" stroke-width="4" />

<line x1="330" y1="136" x2="470" y2="136" stroke="`#1f77b4`" stroke-width="4" />

<line x1="330" y1="148" x2="470" y2="148" stroke="`#1f77b4`" stroke-width="4" />

<line x1="340" y1="102" x2="340" y2="136" stroke="`#888888`" stroke-width="2" />

<line x1="360" y1="102" x2="360" y2="136" stroke="`#888888`" stroke-width="2" />

<line x1="380" y1="102" x2="380" y2="136" stroke="`#888888`" stroke-width="2" />

<line x1="400" y1="102" x2="400" y2="136" stroke="`#888888`" stroke-width="2" />

<line x1="420" y1="102" x2="420" y2="136" stroke="`#888888`" stroke-width="2" />

<line x1="440" y1="102" x2="440" y2="136" stroke="`#888888`" stroke-width="2" />

<line x1="460" y1="102" x2="460" y2="136" stroke="`#888888`" stroke-width="2" />

<line x1="330" y1="119" x2="470" y2="119" stroke="`#888888`" stroke-width="3" />

<text x="400" y="176" text-anchor="middle" font-size="11" fill="currentColor">Lateral elements + transverse filaments</text>

<text x="400" y="190" text-anchor="middle" font-size="11" fill="currentColor">+ central element (pachytene)</text>

<text x="670" y="58" text-anchor="middle" font-weight="bold" fill="currentColor">3. Crossover formed</text>

<line x1="600" y1="90" x2="670" y2="90" stroke="`#d62728`" stroke-width="4" />

<line x1="670" y1="90" x2="740" y2="130" stroke="`#d62728`" stroke-width="4" />

<line x1="600" y1="102" x2="740" y2="102" stroke="`#d62728`" stroke-width="4" />

<line x1="600" y1="130" x2="670" y2="130" stroke="`#1f77b4`" stroke-width="4" />

<line x1="670" y1="130" x2="740" y2="90" stroke="`#1f77b4`" stroke-width="4" />

<line x1="600" y1="142" x2="740" y2="142" stroke="`#1f77b4`" stroke-width="4" />

<circle cx="705" cy="110" r="6" fill="`#ff7f0e`" stroke="currentColor" />

<text x="670" y="176" text-anchor="middle" font-size="11" fill="currentColor">Non-sister chromatids exchange segments</text>

<text x="670" y="190" text-anchor="middle" font-size="11" fill="currentColor">(MLH1 focus at crossover site)</text>

<text x="400" y="228" text-anchor="middle" font-weight="bold" fill="currentColor">4. Chiasma at diplotene and diakinesis</text>

<line x1="320" y1="260" x2="400" y2="260" stroke="`#d62728`" stroke-width="4" />

<line x1="400" y1="260" x2="480" y2="310" stroke="`#d62728`" stroke-width="4" />

<line x1="320" y1="272" x2="480" y2="272" stroke="`#d62728`" stroke-width="4" />

<line x1="320" y1="310" x2="400" y2="310" stroke="`#1f77b4`" stroke-width="4" />

<line x1="400" y1="310" x2="480" y2="260" stroke="`#1f77b4`" stroke-width="4" />

<line x1="320" y1="322" x2="480" y2="322" stroke="`#1f77b4`" stroke-width="4" />

<circle cx="316" cy="266" r="6" fill="`#888888`" stroke="currentColor" />

<circle cx="316" cy="316" r="6" fill="`#888888`" stroke="currentColor" />

<text x="400" y="344" text-anchor="middle" font-size="11" fill="currentColor">SC dissolved; homologs held at chiasma by crossover and distal arm cohesion</text>

<text x="400" y="364" text-anchor="middle" font-size="12" fill="currentColor">Red = maternal homolog; blue = paternal homolog; gray circles = centromeres; orange = crossover site</text>

</svg>

The next flowchart shows how synapsis and recombination interact across prophase I.

```mermaid
flowchart LR
    A["Leptotene<br/>axial elements, DSBs"] --> B["Zygotene<br/>pairing, SC assembly begins"]
    B --> C["Pachytene<br/>full synapsis, crossover designation"]
    C --> D["Diplotene<br/>SC disassembly, chiasmata visible"]
    D --> E["Diakinesis<br/>chiasmata terminalize"]
    E --> F["Metaphase I<br/>chiasmata hold bivalents"]
    F --> G["Anaphase I<br/>arm cohesin cleaved, homologs separate"]
```

### Summary Comparison

| Feature | Synapsis | Crossing over |
| --- | --- | --- |
| Definition | Close pairing of homologous chromosomes along their lengths | Reciprocal exchange between non-sister chromatids |
| Main structure | Synaptonemal complex | Recombination nodules, then chiasmata |
| Timing | Leptotene to pachytene (assembly), diplotene (disassembly) | DSBs at leptotene; crossovers designated at pachytene; visible as chiasmata at diplotene |
| Key proteins (mammals) | SYCP1, SYCP2, SYCP3, SYCE1–3, TEX12 | SPO11, DMC1, RAD51, MSH4–MSH5, MLH1–MLH3, MUS81 |
| Primary function | Stabilize homolog alignment and support recombination | Link homologs and generate new allele combinations |
| Failure outcome | Pachytene arrest, sterility, aneuploidy | Nondisjunction, aneuploidy, reduced genetic diversity |

**Key Points**

- Synapsis is the SC-mediated pairing of homologous chromosomes in prophase I, while crossing over is the reciprocal exchange between non-sister chromatids; the two processes are coordinated but separable.
- Programmed DSBs made by SPO11 initiate recombination. Most are repaired as noncrossovers, and a regulated minority become crossovers.
- The synaptonemal complex has lateral elements (SYCP2/SYCP3), transverse filaments (SYCP1), and a central element (SYCE1–3, TEX12), and is about 100 nm wide.
- Class I (ZMM-dependent, MLH1–MLH3) crossovers show interference and are the majority in many species; class II (MUS81-dependent) crossovers are largely interference-insensitive.
- Crossover assurance, interference, and homeostasis shape crossover number and spacing, with at least one crossover generally formed per bivalent.
- Chiasmata are the visible manifestation of crossovers and, with arm cohesion, hold homologs together until anaphase I.
- Recombinant frequency is limited to 0.5 for any pair of loci, and mapping functions (Haldane, Kosambi) correct for multiple crossovers.
- The sex chromosomes in XY males synapse and recombine only in the pseudoautosomal regions, and the remainder is silenced in the XY body.
- Mechanisms and patterns differ among species, sexes, and chromosomes; defects cause infertility and aneuploidy.

**Related Topics**

- The synaptonemal complex: protein architecture and assembly
- Programmed DNA double-strand breaks and SPO11
- PRDM9 and recombination hotspot specification
- Crossover interference models and the coarsening hypothesis
- Genetic linkage, three-point crosses, and mapping functions
- Meiotic checkpoints and the pachytene arrest
- Meiotic sex chromosome inactivation and pseudoautosomal regions
- Gene conversion and biased gene conversion
- Meiotic nondisjunction and aneuploidy
- Evolution of recombination rates and sex differences in crossing over
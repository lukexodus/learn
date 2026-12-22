## Mitosis Compared with Meiosis


**Key Points**

- Mitosis and meiosis are both nuclear division processes that follow a single round of DNA replication, but they serve different biological purposes: mitosis produces genetically identical somatic cells for growth, repair, and asexual reproduction, while meiosis produces genetically diverse haploid gametes or spores for sexual reproduction.
- Mitosis involves one division and yields two diploid daughter cells (in a diploid organism), whereas meiosis involves two successive divisions (meiosis I and meiosis II) and yields four haploid cells.
- Three events unique to meiosis I account for most differences: **synapsis** of homologous chromosomes, **crossing over** between nonsister chromatids, and **alignment of homologous pairs (bivalents)** at the metaphase plate.
- Sister chromatids separate in mitosis and in meiosis II, but **homologous chromosomes** separate in meiosis I. Centromeres do not split in anaphase I.
- Meiosis generates variation through crossing over, independent assortment, and (together with fertilization) random fusion of gametes. Mitosis does not generate variation except through rare mutations and errors.

### Definition and Scope

**Mitosis** is the division of a eukaryotic nucleus in which replicated chromosomes are distributed so that each daughter nucleus receives one complete, genetically equivalent copy of the parent cell's chromosome set. It is typically followed by **cytokinesis**, the division of the cytoplasm.

**Meiosis** is a specialized pair of nuclear divisions in which a diploid ($2n$) cell undergoes one round of DNA replication followed by two divisions, producing four haploid ($n$) cells whose chromosomes are recombined and assorted.

The comparison below applies to a diploid organism unless stated otherwise. Terminology used throughout:

- **Chromatid**: one of the two identical DNA copies of a replicated chromosome. Two sister chromatids are joined at the centromere.
- **Homologous chromosomes (homologs)**: a pair of chromosomes of the same type, one from each parent, carrying the same genes in the same order but potentially different alleles.
- **Bivalent (tetrad)**: a synapsed pair of homologs, consisting of four chromatids.
- **Chiasma**: the cytologically visible site of a crossover that holds homologs together until anaphase I.
- **Ploidy**: the number of complete chromosome sets in a cell ($n$ = haploid, $2n$ = diploid).
- **Cohesin**: a protein complex that holds sister chromatids together.

### Biological Roles

| Process | Cell types | Functions |
| --- | --- | --- |
| Mitosis | Somatic cells; single-celled eukaryotes; germline stem cells (self-renewal) | Growth, tissue repair and renewal, asexual reproduction, embryonic development |
| Meiosis | Germline cells in animals; sporocytes in plants; zygotes or sporocytes in many fungi and protists | Gamete or spore production, ploidy reduction, generation of genetic variation |

Meiosis occurs at different points in different life cycles:

| Life cycle type | Where meiosis occurs | Dominant stage | Example |
| --- | --- | --- | --- |
| Animal (gametic meiosis) | Gamete formation | Diploid | Humans |
| Plant (sporic meiosis, alternation of generations) | Spore formation | Alternates between haploid gametophyte and diploid sporophyte | Ferns, flowering plants |
| Fungal and some protist (zygotic meiosis) | Immediately after fertilization | Haploid | *Neurospora*, *Chlamydomonas* |

### Overview of Both Processes

Both processes are preceded by the **S phase** of interphase, in which each chromosome is replicated to form two sister chromatids. After replication in a human cell, the chromosome number is still 46, but the DNA content doubles from $2C$ to $4C$ (where $C$ is the haploid DNA content).

```mermaid
flowchart TD
    A["Diploid cell 2n, G1 phase"] --> B["S phase: DNA replication, 4C DNA content"]
    B --> C{"Which division program?"}
    C -->|"Mitosis"| D["One division: sister chromatids separate"]
    D --> E["Two diploid cells 2n, each 2C"]
    C -->|"Meiosis"| F["Meiosis I: homologs separate"]
    F --> G["Two haploid cells n, each 2C"]
    G --> H["Meiosis II: sister chromatids separate"]
    H --> I["Four haploid cells n, each 1C"]
```

### Stage-by-Stage Comparison

#### Mitosis

1. **Prophase**: chromatin condenses into visible chromosomes, the nuclear envelope breaks down (in open mitosis), the spindle forms, and centrosomes move to opposite poles.
2. **Prometaphase**: kinetochores assemble on centromeres and microtubules attach to them.
3. **Metaphase**: individual replicated chromosomes align at the metaphase plate. Homologs do not pair.
4. **Anaphase**: cohesin is cleaved by the protease **separase**, and sister chromatids separate and move to opposite poles.
5. **Telophase and cytokinesis**: nuclear envelopes re-form, chromosomes decondense, and the cytoplasm divides.

#### Meiosis I

1. **Prophase I** (long and complex), divided into five substages:
   - **Leptotene**: chromosomes condense and become visible as thin threads.
   - **Zygotene**: homologs begin to pair (synapsis), and the synaptonemal complex starts to assemble.
   - **Pachytene**: synapsis is complete, and crossing over occurs between nonsister chromatids.
   - **Diplotene**: the synaptonemal complex disassembles, and homologs remain connected at chiasmata.
   - **Diakinesis**: chromosomes reach maximum condensation, and the nuclear envelope breaks down.
2. **Metaphase I**: bivalents align at the metaphase plate. Kinetochores of sister chromatids behave as a single unit (monopolar attachment), so each homolog attaches to microtubules from one pole.
3. **Anaphase I**: homologs separate and move to opposite poles. Centromeric cohesion is protected (by **shugoshin**), so sister chromatids stay together.
4. **Telophase I and cytokinesis**: two haploid cells form, each with chromosomes still consisting of two chromatids. Interkinesis (a brief interphase) may occur, but no DNA replication takes place.

#### Meiosis II

Meiosis II resembles mitosis in its mechanics but begins with haploid cells.

1. **Prophase II**: spindles re-form.
2. **Metaphase II**: individual chromosomes align at the plate, with sister kinetochores attaching to opposite poles (bipolar attachment).
3. **Anaphase II**: centromeric cohesin is finally cleaved, and sister chromatids separate.
4. **Telophase II and cytokinesis**: four haploid cells result.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 560" width="800" height="560" role="img">
<title>Mitosis versus meiosis chromosome behavior (svg_diagram)</title>
<rect width="800" height="560" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#222222">Mitosis versus Meiosis: Chromosome Behavior, 2n = 4 (svg_diagram)</text>

<text x="200" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#222222`">MITOSIS</text>

<text x="600" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="`#222222`">MEIOSIS</text>

<line x1="400" y1="45" x2="400" y2="470" stroke="`#bbbbbb`" stroke-width="1" stroke-dasharray="6,4" />

<text x="200" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Parent cell after S phase (2n = 4)</text>

<ellipse cx="200" cy="130" rx="85" ry="34" fill="`#f7f7f7`" stroke="`#555555`" stroke-width="2" />

<path d="M150 112 L158 148 M158 112 L150 148" stroke="`#c0392b`" stroke-width="5" stroke-linecap="round" />

<path d="M175 116 L181 144 M181 116 L175 144" stroke="`#c0392b`" stroke-width="3.5" stroke-linecap="round" />

<path d="M215 112 L223 148 M223 112 L215 148" stroke="`#2471a3`" stroke-width="5" stroke-linecap="round" />

<path d="M240 116 L246 144 M246 116 L240 144" stroke="`#2471a3`" stroke-width="3.5" stroke-linecap="round" />

<text x="600" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Parent cell after S phase (2n = 4)</text>

<ellipse cx="600" cy="130" rx="85" ry="34" fill="`#f7f7f7`" stroke="`#555555`" stroke-width="2" />

<path d="M550 112 L558 148 M558 112 L550 148" stroke="`#c0392b`" stroke-width="5" stroke-linecap="round" />

<path d="M575 116 L581 144 M581 116 L575 144" stroke="`#c0392b`" stroke-width="3.5" stroke-linecap="round" />

<path d="M615 112 L623 148 M623 112 L615 148" stroke="`#2471a3`" stroke-width="5" stroke-linecap="round" />

<path d="M640 116 L646 144 M646 116 L640 144" stroke="`#2471a3`" stroke-width="3.5" stroke-linecap="round" />

<text x="200" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Metaphase: chromosomes align singly</text>

<line x1="110" y1="226" x2="290" y2="226" stroke="`#888888`" stroke-width="1.5" stroke-dasharray="5,4" />

<path d="M135 212 L143 240 M143 212 L135 240" stroke="`#c0392b`" stroke-width="5" stroke-linecap="round" />

<path d="M170 212 L178 240 M178 212 L170 240" stroke="`#c0392b`" stroke-width="3.5" stroke-linecap="round" />

<path d="M215 212 L223 240 M223 212 L215 240" stroke="`#2471a3`" stroke-width="5" stroke-linecap="round" />

<path d="M250 212 L258 240 M258 212 L250 240" stroke="`#2471a3`" stroke-width="3.5" stroke-linecap="round" />

<text x="600" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Metaphase I: homologous pairs align together</text>

<line x1="510" y1="226" x2="690" y2="226" stroke="`#888888`" stroke-width="1.5" stroke-dasharray="5,4" />

<path d="M545 212 L553 240 M553 212 L545 240" stroke="`#c0392b`" stroke-width="5" stroke-linecap="round" />

<path d="M565 212 L573 240 M573 212 L565 240" stroke="`#2471a3`" stroke-width="5" stroke-linecap="round" />

<path d="M625 212 L633 240 M633 212 L625 240" stroke="`#c0392b`" stroke-width="3.5" stroke-linecap="round" />

<path d="M645 212 L653 240 M653 212 L645 240" stroke="`#2471a3`" stroke-width="3.5" stroke-linecap="round" />

<text x="200" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Anaphase: sister chromatids separate</text>

<path d="M135 304 L139 326 M139 304 L135 326" stroke="`#c0392b`" stroke-width="3" stroke-linecap="round" />

<path d="M170 304 L174 326 M174 304 L170 326" stroke="`#c0392b`" stroke-width="2.5" stroke-linecap="round" />

<path d="M215 304 L219 326 M219 304 L215 326" stroke="`#2471a3`" stroke-width="3" stroke-linecap="round" />

<path d="M250 304 L254 326 M254 304 L250 326" stroke="`#2471a3`" stroke-width="2.5" stroke-linecap="round" />

<text x="200" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#666666`">(chromatid sets moving to opposite poles)</text>

<text x="600" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#444444`">Anaphase I: homologs separate, chromatids stay joined</text>

<path d="M545 304 L553 332 M553 304 L545 332" stroke="`#c0392b`" stroke-width="5" stroke-linecap="round" />

<path d="M625 304 L633 332 M633 304 L625 332" stroke="`#c0392b`" stroke-width="3.5" stroke-linecap="round" />

<path d="M565 350 L573 378 M573 350 L565 378" stroke="`#2471a3`" stroke-width="5" stroke-linecap="round" />

<path d="M645 350 L653 378 M653 350 L645 378" stroke="`#2471a3`" stroke-width="3.5" stroke-linecap="round" />

<text x="200" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1e8449`">Result: 2 cells, 2n = 4, identical</text>

<text x="600" y="404" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1e8449`">After meiosis I: 2 cells, n = 2 (2 chromatids each)</text>

<text x="600" y="424" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="`#1e8449`">After meiosis II: 4 cells, n = 2, genetically distinct</text>

<rect x="260" y="492" width="14" height="14" fill="#c0392b" />
<text x="280" y="504" font-family="Arial, sans-serif" font-size="12" fill="#222222">Maternal-origin homolog</text>
<rect x="460" y="492" width="14" height="14" fill="#2471a3" />
<text x="480" y="504" font-family="Arial, sans-serif" font-size="12" fill="#222222">Paternal-origin homolog</text>
<text x="400" y="534" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">Simplified: crossing over not drawn; thick X = longer chromosome pair, thin X = shorter chromosome pair.</text>
</svg>

### Master Comparison Table

| Feature | Mitosis | Meiosis |
| --- | --- | --- |
| Number of DNA replications | 1 | 1 |
| Number of nuclear divisions | 1 | 2 |
| Number of daughter cells | 2 | 4 |
| Ploidy of daughter cells (from $2n$) | $2n$ | $n$ |
| Genetic identity of daughter cells | Identical to parent and to each other (barring mutation) | Genetically different from parent and from each other |
| Synapsis of homologs | Does not occur | Occurs in prophase I |
| Crossing over | Rare (mitotic recombination) | Regular, at least one per bivalent in most species |
| Chiasmata | Absent | Present |
| Synaptonemal complex | Absent | Present in prophase I |
| Arrangement at metaphase | Individual chromosomes (each with two chromatids) | Bivalents at metaphase I; individual chromosomes at metaphase II |
| Kinetochore attachment of sister chromatids | Bipolar (opposite poles) | Monopolar in meiosis I, bipolar in meiosis II |
| What separates in anaphase | Sister chromatids | Homologs (anaphase I), then sister chromatids (anaphase II) |
| Centromere division | Yes, at anaphase | Not at anaphase I; yes at anaphase II |
| Independent assortment | No | Yes, at metaphase I |
| Occurrence | All proliferating somatic cells | Only germline or sporogenic cells |
| Duration | Minutes to hours | Hours to years (prolonged prophase I, especially in oocytes) |
| Role | Growth, repair, asexual reproduction | Sexual reproduction, variation |

### Ploidy and DNA Content Through Both Divisions

For a human cell, where $n = 23$ and $C$ denotes the haploid DNA amount:

| Stage | Chromosome number | Chromatids per cell | DNA content |
| --- | --- | --- | --- |
| G1 | 46 | 46 | $2C$ |
| After S phase (G2) | 46 | 92 | $4C$ |
| Mitosis: after anaphase and cytokinesis (each daughter) | 46 | 46 | $2C$ |
| Meiosis: after meiosis I (each daughter) | 23 | 46 | $2C$ |
| Meiosis: after meiosis II (each daughter) | 23 | 23 | $1C$ |

Chromosome number is counted by the number of **centromeres**, not the number of chromatids. This is why a cell after meiosis I is haploid (23 centromeres) even though it still carries replicated chromosomes.

```mermaid
flowchart LR
    A["G1: 46 chromosomes, 2C"] --> B["G2: 46 chromosomes, 4C"]
    B --> C["Mitosis anaphase: 92 separated chromosomes, 4C total"]
    C --> D["Two daughter cells: 46 chromosomes each, 2C"]
    B --> E["Meiosis I anaphase: 23 duplicated chromosomes per pole"]
    E --> F["Two cells: 23 chromosomes each, 2C"]
    F --> G["Meiosis II anaphase: sister chromatids separate"]
    G --> H["Four cells: 23 chromosomes each, 1C"]
```

### Mechanistic Differences in Chromosome Segregation

Four molecular and structural modifications convert the mitotic program into the meiotic program.

1. **Homolog pairing, synapsis, and recombination**: Programmed double-strand breaks are created by the enzyme **Spo11** in early prophase I. Repair of these breaks using the homolog as a template generates crossovers and chiasmata. Chiasmata provide the physical linkage that allows homologs to attach to opposite poles in metaphase I.
2. **Mono-orientation of sister kinetochores**: In meiosis I, the two sister kinetochores are fused or co-oriented so that they face the same pole. In yeast this depends on a protein complex called **monopolin**; in other organisms other factors contribute, and mechanisms vary by organism.
3. **Stepwise loss of cohesion**: In meiosis I, only the cohesin along chromosome arms is removed by separase, which releases the chiasmata and lets homologs separate. Centromeric cohesin is protected from cleavage by **shugoshin (SGO)** together with phosphatase activity (PP2A) until meiosis II. In mitosis, cohesin is removed along the whole chromosome at the metaphase-anaphase transition.
4. **Suppression of DNA replication between divisions**: No S phase occurs between meiosis I and meiosis II, which is how DNA content falls from $4C$ to $1C$ through two divisions.

Meiosis also uses a meiosis-specific cohesin subunit (such as REC8 in many organisms) in place of the mitotic subunit (SCC1/RAD21), though the exact subunit composition varies among species.

### Sources of Genetic Variation in Meiosis

1. **Independent assortment**: Each bivalent orients randomly at metaphase I, so a diploid cell with $n$ chromosome pairs can produce $2^n$ chromosome combinations in gametes (ignoring crossing over). For humans, $2^{23} = 8{,}388{,}608$.
2. **Crossing over**: Exchange of segments between nonsister chromatids produces **recombinant chromosomes** carrying a mix of maternal and paternal alleles.
3. **Random fertilization**: Fusion of two gametes from independent meioses multiplies possible zygote combinations to $(2^n)^2 = 4^n$ in the absence of crossing over, and the total is far larger with crossing over included.

$$N_{\text{gamete combinations}} = 2^n \qquad N_{\text{zygote combinations}} = 4^n$$

Mitosis contributes none of these sources. Daughter cells are clones except for rare **somatic mutations**, copy errors, or mitotic recombination.

**Example: Comparing outputs for a heterozygous cell $AaBb$ (unlinked genes)**

| Process | Cells produced | Genotypes of daughter cells |
| --- | --- | --- |
| Mitosis | 2 | Both $AaBb$ |
| Meiosis (one cell, no crossing over) | 4 | Two types of gamete pairs per single meiosis, such as $2\,AB + 2\,ab$ or $2\,Ab + 2\,aB$ |
| Meiosis (all cells in the population) | Many | $AB$, $Ab$, $aB$, $ab$ at about $1/4$ each |

A single meiocyte yields only two genotype classes (each duplicated), but a population of meiocytes together produces all four classes.

### Checkpoints and Regulation

| Feature | Mitosis | Meiosis |
| --- | --- | --- |
| Key cell-cycle kinase | Cyclin-dependent kinases (CDKs) with cyclins | CDKs with cyclins, plus meiosis-specific regulation |
| Spindle assembly checkpoint | Delays anaphase until all kinetochores are attached | Operates in both divisions; relatively weak in mammalian oocytes |
| DNA damage checkpoint | Arrests the cell cycle in G1, S, or G2 | Pachytene checkpoint monitors synapsis and recombination |
| Arrest points | G1/S, G2/M, metaphase checkpoints | Oocytes arrest at prophase I (dictyate) and at metaphase II until fertilization (in many vertebrates) |
| Hormonal triggers | Growth factors and mitogens | Gonadotropins (e.g., luteinizing hormone triggers oocyte maturation in mammals) |

In mammalian females, oocytes enter meiosis during fetal development and arrest in prophase I until puberty. Ovulation triggers progression to metaphase II, where the oocyte arrests again until fertilization completes meiosis II.

### Sex Differences in Meiosis (Animals)

| Feature | Spermatogenesis | Oogenesis |
| --- | --- | --- |
| Products of one meiosis | 4 functional sperm | 1 functional egg plus 2 to 3 polar bodies |
| Cytokinesis | Equal | Unequal (asymmetric) |
| Timing | Continuous from puberty | Starts in fetal life, pauses, completes at fertilization |
| Duration | About 2 to 3 weeks for the meiotic phase in humans (approximate) | Decades |
| Age-related nondisjunction risk | Low | Higher with increasing maternal age |

### Consequences of Errors

- **Mitotic errors** (nondisjunction or chromosome loss) produce aneuploid somatic cells, mosaicism if early in development, or contribute to chromosomal instability in cancer.
- **Meiotic errors** produce aneuploid gametes. **Nondisjunction** in meiosis I yields four abnormal gametes (two $n+1$, two $n-1$) for the affected chromosome, whereas nondisjunction in meiosis II yields two abnormal and two normal gametes.
- Trisomy 21 (Down syndrome) is a well-known outcome of meiotic nondisjunction, most often arising in maternal meiosis I.

### Similarities Between Mitosis and Meiosis

- Both are preceded by a single S phase that replicates DNA.
- Both use a microtubule-based spindle, kinetochores, and motor proteins.
- Both depend on cohesin to hold sister chromatids and on separase to cleave it.
- Both are regulated by CDK-cyclin activity and the spindle assembly checkpoint.
- Meiosis II is mechanically similar to mitosis: individual chromosomes align at the plate, and sister chromatids separate. The difference is that meiosis II starts with haploid cells whose sister chromatids may no longer be identical because of crossing over.

### Worked Examples

**Example 1: Counting chromosomes and chromatids**

A cell with $2n = 8$ is in each of the following stages. Give the number of chromosomes and chromatids.

| Stage | Chromosomes | Chromatids |
| --- | --- | --- |
| G1 | 8 | 8 |
| Metaphase of mitosis | 8 | 16 |
| Anaphase of mitosis (per whole cell) | 16 | 16 |
| Metaphase I | 8 (as 4 bivalents) | 16 |
| Telophase I (per daughter cell) | 4 | 8 |
| Metaphase II (per cell) | 4 | 8 |
| Anaphase II (per whole cell, before cytokinesis) | 8 | 8 |
| Gamete | 4 | 4 |

During anaphase of mitosis, each separated chromatid is counted as a chromosome, so the whole cell temporarily holds twice the original number.

**Example 2: Determining the division from a dataset**

A researcher scores DNA content (in $C$ units) in a population of cells with $2n = 46$. A peak at $2C$, a peak at $4C$, and a peak at $1C$ are observed in a testis sample. Interpretation:

- $2C$ peak: G1 cells or secondary spermatocytes after meiosis I.
- $4C$ peak: G2 cells or primary spermatocytes in prophase I.
- $1C$ peak: haploid spermatids or sperm, which are products of meiosis II.

A mitotically proliferating tissue shows only $2C$ to $4C$, with no $1C$ peak.

**Example 3: Predicting genotypes from the two processes**

A diploid cell with genotype $Aa$ on a single chromosome pair (no crossing over) undergoes:

- **Mitosis**: produces two cells, both $Aa$.
- **Meiosis**: produces four cells; after meiosis I the cells are $AA$ (chromatids) and $aa$ (chromatids); after meiosis II the gametes are $A$, $A$, $a$, $a$.

If a crossover occurs between the centromere and the $A$ locus, each meiosis I daughter cell contains both $A$ and $a$ chromatids, and the four gametes after meiosis II are still $A$, $A$, $a$, $a$, but sister chromatids separate only at meiosis II (so the segregation of $A$ from $a$ is delayed until meiosis II for that locus, a pattern called **second-division segregation**).

**Example 4: Calculating possible chromosome combinations**

For an organism with $2n = 12$:

$$N_{\text{gametes}} = 2^6 = 64$$



$$N_{\text{zygotes}} = 4^6 = 4096$$

These values ignore crossing over, so the real number of distinct genotypes is higher.

### Simulating the Chromosome Count and DNA Content

The following Python sketch tracks chromosome and chromatid counts through mitosis and meiosis for a generic $2n$ cell.

**Example**

```python
def mitosis(two_n):
    """Return a list of (stage, chromosomes, chromatids, ploidy_label)."""
    return [
        ("G1",               two_n,     two_n,     "2n"),
        ("G2 (after S)",     two_n,     two_n * 2, "2n"),
        ("Metaphase",        two_n,     two_n * 2, "2n"),
        ("Anaphase (cell)",  two_n * 2, two_n * 2, "4n transient"),
        ("Daughter cell",    two_n,     two_n,     "2n"),
    ]

def meiosis(two_n):
    n = two_n // 2
    return [
        ("G1",                two_n, two_n,     "2n"),
        ("G2 (after S)",      two_n, two_n * 2, "2n"),
        ("Metaphase I",       two_n, two_n * 2, "2n (bivalents)"),
        ("After meiosis I",   n,     n * 2,     "n"),
        ("Metaphase II",      n,     n * 2,     "n"),
        ("Anaphase II (cell)", n * 2, n * 2,    "2n transient count"),
        ("Gamete",            n,     n,         "n"),
    ]

def show(title, rows):
    print(title)
    print(f"{'Stage':20s} {'Chromosomes':>12s} {'Chromatids':>11s}  Ploidy")
    for stage, chrom, chrt, label in rows:
        print(f"{stage:20s} {chrom:12d} {chrt:11d}  {label}")
    print()

show("Mitosis, 2n = 8", mitosis(8))
show("Meiosis, 2n = 8", meiosis(8))
```

**Output**



```
Mitosis, 2n = 8
Stage                 Chromosomes  Chromatids  Ploidy
G1                              8           8  2n
G2 (after S)                    8          16  2n
Metaphase                       8          16  2n
Anaphase (cell)                16          16  4n transient
Daughter cell                   8           8  2n

Meiosis, 2n = 8
Stage                 Chromosomes  Chromatids  Ploidy
G1                              8           8  2n
G2 (after S)                    8          16  2n
Metaphase I                     8          16  2n (bivalents)
After meiosis I                 4           8  n
Metaphase II                    4           8  n
Anaphase II (cell)              8           8  2n transient count
Gamete                          4           4  n
```

The "transient" labels reflect counting separated chromatids as chromosomes at anaphase. The cell as a whole is not tetraploid or diploid in any lasting sense, since cytokinesis follows immediately.

### Comparison in Plants, Fungi, and Unicellular Eukaryotes

- **Plants**: Meiosis produces haploid **spores** (not gametes), which divide by **mitosis** to form the haploid gametophyte. Gametes are then produced by mitosis, not meiosis. This is a key difference from animals.
- **Fungi**: Many fungi are haploid for most of their life cycle. The zygote (the only diploid cell) undergoes meiosis immediately. Haploid spores then multiply by mitosis.
- **Yeast** (*Saccharomyces cerevisiae*): can reproduce asexually by mitosis (budding) in rich medium, and enter meiosis and sporulation as diploids under nitrogen starvation with a poor carbon source.

| Organism | Mitosis produces | Meiosis produces |
| --- | --- | --- |
| Human | Somatic cells, germline stem cells | Sperm and eggs |
| Flowering plant | Growth tissues; gametophytes' gametes | Haploid spores (microspores, megaspores) |
| *Neurospora* | Haploid vegetative hyphae and conidia | Haploid ascospores (in a tetrad within an ascus) |

### Related Processes and Variants

- **Mitotic recombination**: Rare crossing over between homologs during mitosis can lead to **loss of heterozygosity** in daughter cells, which is relevant in cancer and in mosaic twin spots in *Drosophila*.
- **Endomitosis and endoreduplication**: DNA replication without cell division, producing polyploid cells (such as *Drosophila* salivary gland polytene chromosomes and many plant tissues).
- **Closed versus open mitosis**: In many fungi and protists the nuclear envelope remains intact during division (closed mitosis), whereas animal cells typically break it down (open mitosis).
- **Apomixis and parthenogenesis**: Some organisms bypass meiotic reduction or fertilization to produce clonal offspring (for example, apomictic dandelions), blurring the contrast between sexual and asexual reproduction. Mechanisms vary among species.
- **Meiotic drive**: Selfish genetic elements can bias which alleles enter gametes during meiosis, a phenomenon not possible in mitosis, where each daughter receives equivalent chromosomes.

### Evolutionary Perspective

- Meiosis is thought to have evolved from a mitotic-like division by the addition of homolog pairing, recombination, and modified cohesion regulation. [Inference] Many meiotic proteins are similar to proteins involved in DNA repair and mitotic chromosome organization, which is consistent with this view, but the precise evolutionary pathway remains debated.
- Sexual reproduction with meiosis maintains genetic variation, may break up unfavorable allele combinations, and may help purge deleterious mutations. [Speculation] The relative importance of these advantages in natural populations is still actively researched, and different hypotheses (such as the Red Queen hypothesis and Muller's ratchet) emphasize different pressures.

### Practice Problems

**Problem 1.** A diploid cell with $2n = 20$ undergoes mitosis and another undergoes meiosis. State the chromosome number in each daughter cell for each process.

**Answer**: Mitosis: two cells with 20 chromosomes each. Meiosis: four cells with 10 chromosomes each.

**Problem 2.** At which exact event does the reduction of chromosome number occur in meiosis?

**Answer**: At anaphase I, when homologous chromosomes separate to opposite poles. Meiosis I is therefore the reductional division, and meiosis II is equational.

**Problem 3.** A cell has $4C$ DNA content and 46 centromeres. Is this cell in G2, metaphase of mitosis, or metaphase I of meiosis? Can the data distinguish them?

**Answer**: The data cannot distinguish among them. All three states have 46 chromosomes (centromeres) and $4C$ DNA. Additional information is needed, such as whether homologs are paired in bivalents (metaphase I) or whether the chromosomes are condensed and aligned individually (mitotic metaphase).

**Problem 4.** List three features that distinguish metaphase I from mitotic metaphase.

**Answer**: (1) Homologous pairs (bivalents) align together instead of individual chromosomes. (2) Chiasmata link homologs. (3) Sister kinetochores attach to the same pole (mono-orientation), instead of opposite poles.

**Problem 5.** Why are the four products of one meiosis genetically different, even for a cell with only one chromosome pair?

**Answer**: Crossing over in prophase I exchanges segments between nonsister chromatids, so the four chromatids that end up in separate gametes are no longer identical. Without crossing over, the four gametes would carry only two distinct chromosome types for a single pair (two copies of each).

**Problem 6.** A mutation arises in a skin cell during mitosis. Can this mutation be passed to offspring?

**Answer**: Generally no, because skin cells are somatic and do not contribute to gametes. A mutation in a germline cell, however, can be inherited.

**Problem 7.** A drug blocks separase. Predict the effect on mitosis and on meiosis I.

**Answer**: [Inference, based on the established role of separase] In mitosis, sister chromatids would remain joined and anaphase would fail, leading to arrest or a failed division. In meiosis I, arm cohesin would not be removed, so chiasmata would not be resolved and homologs could not separate. Actual cellular outcomes depend on the organism and the drug's specificity and dose.

### Common Misconceptions

- **"Meiosis I and mitosis are the same, except for the number of divisions."** Meiosis I differs fundamentally: homologs pair and recombine, and homologs, not sister chromatids, are separated.
- **"Cells are diploid again after meiosis II."** Cells are haploid after meiosis I and remain haploid through meiosis II, which only reduces DNA content from $2C$ to $1C$ per cell.
- **"Meiosis II is identical to mitosis."** It is mechanically similar, but it starts with haploid cells, with sister chromatids that may differ because of crossing over, and its chromosome alignment is not preceded by an S phase.
- **"DNA replicates before each division in meiosis."** There is only one S phase before meiosis I and none between meiosis I and II.
- **"Gametes are produced by meiosis in all organisms."** In plants, meiosis produces spores, and gametes arise by mitosis from the gametophyte.
- **"Chromosome number halves because chromatids separate."** The reduction occurs when homologous chromosomes separate in anaphase I; chromatid separation in anaphase II changes the DNA content but not the chromosome number per cell.

### Quick Mnemonics and Study Aids

- **PMAT** for mitosis: Prophase, Metaphase, Anaphase, Telophase.
- **"Meiosis I reduces, meiosis II separates"**: Meiosis I separates homologs and reduces ploidy; meiosis II separates sister chromatids.
- **"Mitosis makes more, meiosis makes different"**: Mitosis produces genetically identical cells; meiosis produces genetically varied cells.
- **Counting rule**: Count centromeres to count chromosomes; count DNA copies (or chromatids) to count DNA content.

**Conclusion**

Mitosis and meiosis share core machinery, including DNA replication, spindle-based segregation, cohesin, and separase, but differ in design and purpose. Mitosis is a single division that maintains ploidy and produces clonal cells for growth, repair, and asexual reproduction. Meiosis is two divisions after one S phase that reduces ploidy and generates variation through synapsis, crossing over, and the random orientation of homologs at metaphase I. The key conceptual distinctions are the separation of homologs in meiosis I versus sister chromatids in mitosis and meiosis II, the number of resulting cells, and the genetic identity of those cells.

**Related Topics**

- The Mitotic Cell Cycle and Its Regulation
- Prophase I of Meiosis and the Synaptonemal Complex
- Crossing Over and Chiasmata
- Independent Assortment
- Nondisjunction and Aneuploidy
- Cohesin, Shugoshin, and Separase
- Spermatogenesis and Oogenesis
- Alternation of Generations
- Mitotic Recombination and Loss of Heterozygosity
- Meiotic Drive
- Evolution of Sexual Reproduction
## Meiosis II

### Overview

Meiosis II is the second of the two nuclear divisions of meiosis. It is the **equational division**: **sister chromatids** separate and move to opposite poles, so each cell entering the division yields two haploid ($n$) daughter cells. It resembles mitosis mechanically, but it differs in important ways.

- It begins in a cell that is already haploid in chromosome number, with each chromosome still consisting of two sister chromatids.
- It is not preceded by DNA replication.
- The sister chromatids it separates are often **not genetically identical**, because crossing over during the preceding division exchanged segments between non-sister chromatids.

The net outcome of Meiosis I plus Meiosis II is four haploid cells (in most animal spermatogenesis and plant sporogenesis) or one functional haploid cell plus polar bodies (in animal oogenesis). Timing, checkpoints, and arrest points vary substantially by species, sex, and cell type, and the descriptions below emphasize general patterns, particularly in mammals.

### Prerequisite Concepts

- **Meiosis I (reductional division):** The first meiotic division, in which homologous chromosomes separate and the chromosome number is halved from $2n$ to $n$, while each chromosome keeps two sister chromatids.
- **Sister chromatids:** The two DNA copies of one replicated chromosome, held together by cohesin until they are separated.
- **Cohesin and REC8:** Cohesin is a ring-shaped protein complex that holds sister chromatids together. In meiosis its kleisin subunit is REC8 (Rec8 in yeast).
- **Separase and securin:** Separase is a protease that cleaves cohesin kleisin subunits. Securin inhibits it until securin is ubiquitinated by the APC/C and degraded.
- **Shugoshin–PP2A:** Shugoshin (SGO1/SGO2) recruits protein phosphatase 2A (PP2A) to centromeres, where it dephosphorylates REC8 and protects centromeric cohesin from separase during Meiosis I.
- **Crossing over:** Reciprocal exchange between non-sister chromatids of homologs, producing recombinant chromatids.
- **Ploidy and DNA content notation:** $n$ is the haploid chromosome number (human $n = 23$), and $C$ is the DNA content of an unreplicated haploid genome.

### Position in the Meiotic Program

Meiosis comprises one round of DNA replication followed by two chromosome segregation divisions. The interval between Meiosis I and Meiosis II is called **interkinesis** (or interphase II in some descriptions). It has no S phase, so DNA is not replicated again.

| Stage (human) | Ploidy | Chromosomes per cell | Chromatids per cell | DNA content per cell |
| --- | --- | --- | --- | --- |
| After telophase I (secondary spermatocyte or oocyte) | $n$ | 23 | 46 | $2C$ |
| Prophase II to metaphase II | $n$ | 23 | 46 | $2C$ |
| Late anaphase II (each pole) | $n$ | 23 | 23 | $1C$ |
| After cytokinesis II (gamete or spermatid) | $n$ | 23 | 23 | $1C$ |

At metaphase II the cell is haploid by chromosome number, but its DNA content is still $2C$ because each chromosome contains two chromatids. The DNA content per nucleus halves only at anaphase II.

### Interkinesis and Suppression of Re-replication

Cells must enter Meiosis II without a second S phase. Several mechanisms contribute, and their relative importance varies among organisms:

- Cyclin-dependent kinase activity (CDK1–cyclin B) is lowered only partially after Meiosis I and quickly rises again. The cell therefore never returns to a low-CDK state that permits assembly of pre-replicative complexes (origin licensing).
- Some organisms regulate translation or stability of cell-cycle proteins to ensure the transition from Meiosis I directly into Meiosis II.
- In some species, chromosomes decondense only partially and the nuclear envelope may not fully re-form. In others, interkinesis is nearly absent.

### Stages of Meiosis II

#### Prophase II

- Chromosomes, if decondensed, recondense. Each chromosome is visibly composed of two chromatids joined at the centromere, often with the chromatid arms diverging.
- If a nuclear envelope reformed after Meiosis I, it breaks down.
- A new spindle assembles. Spindle pole organization differs among cell types: centrosome-based poles in many spermatocytes, and acentriolar, microtubule-organizing-center-based poles in mouse oocytes, for example.
- No pairing, synapsis, or crossing over occurs.

#### Prometaphase II

- Spindle microtubules capture kinetochores.
- Unlike Meiosis I, the **two sister kinetochores of each chromosome attach to microtubules from opposite poles** (bi-orientation, as in mitosis). In Meiosis I the two sister kinetochores of one homolog act as a single unit facing one pole (mono-orientation). In budding yeast, removal of the monopolin complex is part of this change; mechanisms in other organisms are less uniform.
- Centromeric cohesin resists the pulling force and generates tension, which stabilizes correct attachments. Aurora B/C kinase and error-correction pathways destabilize tensionless attachments.

#### Metaphase II

- Chromosomes align at the metaphase plate, with sister kinetochores facing opposite poles.
- The **spindle assembly checkpoint (SAC)** monitors attachment before allowing anaphase II.
- In vertebrate oocytes (including mice and humans), the egg **arrests at metaphase II** until fertilization or activation (see *Regulation and Arrest*).

#### Anaphase II

- The APC/C bound to its activator Cdc20 ubiquitinates securin and cyclin B, releasing separase.
- Separase cleaves the remaining **centromeric REC8**. Centromeric cohesin that was shielded by shugoshin–PP2A during Meiosis I is no longer protected. Proposed deprotection mechanisms include tension-dependent displacement of shugoshin–PP2A from the centromere, and the detailed mechanism differs among organisms.
- Sister chromatids, now independent chromosomes, move to opposite poles.
- Anaphase A (kinetochore-to-pole shortening) and anaphase B (spindle elongation) both contribute, with proportions varying by cell type.

#### Telophase II and Cytokinesis

- Chromosomes arrive at the poles and decondense, and nuclear envelopes re-form around each haploid set.
- Cytokinesis completes the division. In animal spermatogenesis, it is symmetric and often incomplete, leaving intercellular bridges between sibling germ cells.
- In oogenesis, it is asymmetric. The spindle moves to the cortex, and one set of chromatids is extruded in a small **second polar body**.

### Regulation and Arrest

#### Cytostatic Factor Arrest at Metaphase II

In vertebrate eggs, metaphase II arrest depends on **cytostatic factor (CSF)** activity:

- **Mos–MEK–MAPK–p90Rsk** signaling stabilizes **Emi2** (Erp1).
- Emi2 inhibits APC/C–Cdc20, so cyclin B and securin remain stable, CDK1 activity stays high, and separase remains inactive.
- The spindle with aligned chromosomes remains intact for hours to days in the arrested egg.

#### Exit from Arrest at Fertilization

In mammals the exit pathway is generally described as follows. Details vary among species.

1. The sperm delivers phospholipase C zeta (PLCζ), which generates IP$_3$ and triggers repeated cytoplasmic Ca$^{2+}$ oscillations.
2. Ca$^{2+}$/calmodulin-dependent protein kinase II (CaMKII) phosphorylates Emi2, which is then targeted for degradation (with Plk1 involvement).
3. APC/C–Cdc20 becomes active and degrades cyclin B and securin.
4. Separase cleaves centromeric REC8, and anaphase II proceeds.
5. The second polar body is extruded, and maternal and paternal chromatin form pronuclei.

```mermaid
flowchart TD
    A["Metaphase II arrest<br/>Mos-MAPK, Emi2 active"] --> B["APC/C-Cdc20 inhibited"]
    B --> C["Cyclin B and securin stable<br/>CDK1 high, separase inactive"]
    D["Sperm entry<br/>PLC-zeta, IP3"] --> E["Ca2+ oscillations"]
    E --> F["CaMKII activation"]
    F --> G["Emi2 phosphorylated and degraded"]
    G --> H["APC/C-Cdc20 active"]
    H --> I["Cyclin B and securin degraded"]
    I --> J["Separase cleaves centromeric REC8"]
    J --> K["Anaphase II<br/>second polar body extruded"]
    C -.->|"released by"| D
```

#### Variation in Arrest Points

Species arrest meiosis at different stages, so the timing of Meiosis II completion varies:

| Organism group (examples) | Typical arrest point before fertilization |
| --- | --- |
| Mammals, frogs | Metaphase II |
| *Drosophila*, many ascidians | Metaphase I |
| Sea urchins | Meiosis completed before fertilization (no arrest within meiosis) |

### Spindle and Chromosome Dynamics in Oocytes

- The metaphase II spindle in mammalian oocytes is typically barrel-shaped and anchored near the cortex.
- Asymmetric division depends on actin-based forces, including formin-2 and Arp2/3-dependent pathways in mouse oocytes, which position the spindle at the cortex and drive polar body extrusion.
- The SAC in mammalian oocytes is less stringent than in mitotic somatic cells, which is thought to contribute to the high rate of aneuploidy in human eggs [Inference based on comparative studies; the relative contribution is debated].

### Outcomes by Organism and Sex

| Feature | Spermatogenesis | Oogenesis (mammals) |
| --- | --- | --- |
| Cells entering Meiosis II | Two secondary spermatocytes | One secondary oocyte (plus first polar body) |
| Meiosis II timing | Follows rapidly after Meiosis I | Arrested at metaphase II; completed at fertilization |
| Cytokinesis | Symmetric (often incomplete) | Asymmetric |
| Final products | Four haploid spermatids | One ovum plus polar bodies |
| Further differentiation | Spermiogenesis | Pronuclear formation after fertilization |

Other groups:

- **Plants:** Meiosis yields a tetrad of haploid spores. Cytokinesis may be successive (after each division) or simultaneous (after Meiosis II), depending on lineage. Male meiosis produces four microspores that develop into pollen. In many flowering plants, female meiosis yields four megaspores, of which typically one survives.
- **Fungi:** Meiosis produces four haploid nuclei, packaged into ascospores. In *Neurospora*, a post-meiotic mitosis yields eight spores per ascus.

### Genetic Consequences

#### Chromatids Are Not Necessarily Identical

Crossing over during Meiosis I creates chromatids that are mosaics of maternal and paternal DNA. Regions between the centromere and the first crossover remain identical on sister chromatids, but regions distal to a crossover differ. Meiosis II therefore sorts **non-identical chromatids** into different gametes.

#### Second-Division Segregation

A crossover between a locus and its centromere causes alleles at that locus to separate only in Meiosis II. This is called **second-division segregation (SDS)**. A locus with no crossover between it and the centromere shows **first-division segregation (FDS)**, with alleles separating in Meiosis I.

For a heterozygous locus $A/a$ with a crossover between the locus and the centromere involving one chromatid from each homolog:

1. After Meiosis I, each homolog has chromatids carrying $A$ and $a$.
2. Each secondary cell therefore enters Meiosis II as $A/a$ on its chromosome.
3. Meiosis II separates $A$ from $a$ within each cell.

The map distance of a gene from its centromere is:

$$d = \frac{\%\ \text{SDS}}{2}\ \text{map units}$$

The factor of 2 arises because each crossover involves only two of the four chromatids.

#### Additional Combinatorial Diversity

If a secondary cell contains $n$ chromosomes whose sister chromatids all differ, each chromosome's chromatids sort independently, so up to $2^n$ chromatid combinations are possible in the products of that cell:

$$2^{n}$$

When combined with random orientation of homologs in Meiosis I and the effects of crossing over, the total diversity of gametes substantially exceeds the $2^n$ expected from homolog assortment alone.

### Errors in Meiosis II

**Nondisjunction in Meiosis II** is the failure of sister chromatids to separate. Both chromatids travel to the same pole.

- **Outcome from one secondary cell:** one gamete is $n+1$ and the other is $n-1$ for the affected chromosome.
- **Outcome overall:** the other secondary cell, if it segregates normally, yields two normal ($n$) gametes. In contrast, nondisjunction in Meiosis I affects all four products.
- **Genotype signature:** An $n+1$ gamete from a Meiosis II error contains two sister chromatids, so for markers close to the centromere (with no intervening crossover) it is **homozygous**. A Meiosis I error generally yields **heterozygous** centromeric markers.

**Related mechanisms**

- **Premature separation of sister chromatids (predivision):** Centromeric cohesion is lost before anaphase II, so chromatids segregate at random.
- **Age-related cohesion loss:** In human oocytes, cohesin loaded before birth deteriorates over decades, increasing the frequency of aneuploidy with maternal age.
- **Weak SAC and error correction:** May allow misaligned chromosomes to proceed through anaphase.

**Examples of syndromes**

- **47,XYY:** arises from paternal Meiosis II nondisjunction, because the two Y chromosomes are sister chromatids.
- **Trisomy 21:** most cases are maternal, with Meiosis I errors predominating and a smaller but substantial fraction from Meiosis II. Proportions vary between studies.
- **Trisomy 18 and 47,XXX:** maternal Meiosis II errors account for a notable share of cases. Proportions vary between studies.

If $p$ is the probability of a nondisjunction error per chromosome per meiosis (assumed independent across 23 human chromosomes), the probability that a gamete is euploid is:

$$P_{\text{euploid}} = (1 - p)^{23}$$

For an illustrative value of $p = 0.01$, $P_{\text{euploid}} \approx 0.79$. Real chromosome-specific rates differ and depend strongly on age and sex.

### Comparison Tables

**Meiosis I versus Meiosis II**

| Feature | Meiosis I | Meiosis II |
| --- | --- | --- |
| Starting ploidy | $2n$ | $n$ |
| Preceding DNA replication | Yes (premeiotic S phase) | No |
| Homolog pairing and crossing over | Yes | No |
| Sister kinetochore orientation | Mono-oriented (same pole) | Bi-oriented (opposite poles) |
| Cohesin cleaved at anaphase | Arm cohesin only | Remaining centromeric cohesin |
| Units that separate | Homologous chromosomes | Sister chromatids |
| Ploidy change | $2n \to n$ | $n \to n$ |
| DNA content change per cell | $4C \to 2C$ | $2C \to 1C$ |

**Mitosis versus Meiosis II**

| Feature | Mitosis | Meiosis II |
| --- | --- | --- |
| Typical starting ploidy | Any (often $2n$) | Haploid ($n$) |
| Preceded by S phase | Yes | No |
| Sister chromatid identity | Identical (barring mutation) | Often non-identical (recombinant) |
| Daughter cell genotypes | Identical to parent | Genetically distinct |
| Biological function | Growth, repair, asexual reproduction | Formation of haploid gametes or spores |

### Worked Examples

**Example: Simulating Segregation and Nondisjunction at a Centromeric Locus**

The script below models a diploid cell heterozygous $A/a$ at a locus tightly linked to the centromere (no crossover). Each chromosome is a tuple of two sister chromatid alleles. It compares normal meiosis, Meiosis I nondisjunction, and Meiosis II nondisjunction.

```python
H1 = ("A", "A")  # homolog 1: two sister chromatids
H2 = ("a", "a")  # homolog 2: two sister chromatids

def meiosis_I(nondisjunction=False):
    if nondisjunction:
        return [[H1, H2], []]          # both homologs go to the same pole
    return [[H1], [H2]]

def meiosis_II(cell, failed_chromosome=None):
    pole1, pole2 = [], []
    for chrom in cell:
        if chrom == failed_chromosome:
            pole1.extend(chrom)        # sister chromatids go to the same pole
        else:
            pole1.append(chrom[0])
            pole2.append(chrom[1])
    return pole1, pole2

def describe(gametes):
    return ["+".join(g) if g else "none" for g in gametes]

scenarios = {
    "Normal": (False, None),
    "MI nondisjunction": (True, None),
    "MII nondisjunction (a/a chromosome)": (False, H2),
}

for name, (ndj_I, failed_II) in scenarios.items():
    gametes = []
    for cell in meiosis_I(ndj_I):
        gametes.extend(meiosis_II(cell, failed_II))
    print(f"{name}: {describe(gametes)}")
```

**Output**



```
Normal: ['A', 'A', 'a', 'a']
MI nondisjunction: ['A+a', 'A+a', 'none', 'none']
MII nondisjunction (a/a chromosome): ['A', 'A', 'a+a', 'none']
```

**Interpretation:** Meiosis I nondisjunction produces disomic gametes that are heterozygous ($A+a$) and nullisomic gametes, with no normal gametes. Meiosis II nondisjunction produces one disomic gamete that is homozygous ($a+a$), one nullisomic gamete, and two normal gametes. Crossing over between the locus and the centromere can alter these genotype signatures, so origin inference requires markers close to the centromere.

**Example: Inferring the Stage of a Trisomy Error**

A child with trisomy carries three copies of one chromosome. Genotyping a centromere-proximal marker in the child and in both parents:

- Mother is $A/a$, father is $B/B$, child has alleles $A$, $a$, and $B$. The two maternal alleles differ, so the maternal homologs did not separate, indicating a **Meiosis I error**.
- Mother is $A/a$, father is $B/B$, child has alleles $A$, $A$, and $B$. The two maternal copies are identical, consistent with sister chromatids failing to separate, indicating a **Meiosis II error**.

Caveat: A crossover between the marker and the centromere, or a post-zygotic mitotic error, can change these conclusions, so multiple markers across the chromosome are typically used.

**Example: Tracking Chromatid Counts Through Meiosis II for $n = 2$**

A secondary cell enters Meiosis II with 2 chromosomes and 4 chromatids ($2C$). At anaphase II, the 4 chromatids become 4 independent chromosomes, 2 moving to each pole. After cytokinesis, each daughter cell contains 2 chromosomes ($1C$), for a total of 4 chromosomes across both products of that secondary cell.

### Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img" font-family="sans-serif" font-size="13" stroke-linecap="round">
<title>Meiosis II Overview (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Meiosis II Overview (svg_diagram)</text>
<circle cx="100" cy="150" r="70" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="82" y1="105" x2="82" y2="145" stroke="#d62728" stroke-width="4" />
<line x1="92" y1="105" x2="92" y2="145" stroke="#d62728" stroke-width="4" />
<line x1="92" y1="105" x2="92" y2="117" stroke="#1f77b4" stroke-width="4" />
<circle cx="87" cy="125" r="4" fill="#888888" stroke="currentColor" />
<line x1="112" y1="130" x2="112" y2="175" stroke="#1f77b4" stroke-width="4" />
<line x1="122" y1="130" x2="122" y2="175" stroke="#1f77b4" stroke-width="4" />
<line x1="122" y1="130" x2="122" y2="142" stroke="#d62728" stroke-width="4" />
<circle cx="117" cy="152" r="4" fill="#888888" stroke="currentColor" />
<circle cx="300" cy="150" r="75" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="300" y1="85" x2="300" y2="215" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" />
<circle cx="228" cy="150" r="3" fill="currentColor" />
<circle cx="372" cy="150" r="3" fill="currentColor" />
<line x1="228" y1="150" x2="292" y2="115" stroke="#888888" stroke-width="1" />
<line x1="228" y1="150" x2="292" y2="185" stroke="#888888" stroke-width="1" />
<line x1="372" y1="150" x2="308" y2="115" stroke="#888888" stroke-width="1" />
<line x1="372" y1="150" x2="308" y2="185" stroke="#888888" stroke-width="1" />
<line x1="294" y1="95" x2="294" y2="135" stroke="#d62728" stroke-width="4" />
<line x1="306" y1="95" x2="306" y2="135" stroke="#d62728" stroke-width="4" />
<line x1="306" y1="95" x2="306" y2="107" stroke="#1f77b4" stroke-width="4" />
<circle cx="294" cy="115" r="3" fill="#888888" stroke="currentColor" />
<circle cx="306" cy="115" r="3" fill="#888888" stroke="currentColor" />
<line x1="294" y1="165" x2="294" y2="205" stroke="#1f77b4" stroke-width="4" />
<line x1="306" y1="165" x2="306" y2="205" stroke="#1f77b4" stroke-width="4" />
<line x1="306" y1="165" x2="306" y2="177" stroke="#d62728" stroke-width="4" />
<circle cx="294" cy="185" r="3" fill="#888888" stroke="currentColor" />
<circle cx="306" cy="185" r="3" fill="#888888" stroke="currentColor" />
<ellipse cx="500" cy="150" rx="90" ry="65" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="415" cy="150" r="3" fill="currentColor" />
<circle cx="585" cy="150" r="3" fill="currentColor" />
<line x1="415" y1="150" x2="453" y2="115" stroke="#888888" stroke-width="1" />
<line x1="415" y1="150" x2="453" y2="185" stroke="#888888" stroke-width="1" />
<line x1="585" y1="150" x2="547" y2="115" stroke="#888888" stroke-width="1" />
<line x1="585" y1="150" x2="547" y2="185" stroke="#888888" stroke-width="1" />
<line x1="456" y1="95" x2="456" y2="135" stroke="#d62728" stroke-width="4" />
<circle cx="456" cy="115" r="3" fill="#888888" stroke="currentColor" />
<line x1="544" y1="95" x2="544" y2="135" stroke="#d62728" stroke-width="4" />
<line x1="544" y1="95" x2="544" y2="107" stroke="#1f77b4" stroke-width="4" />
<circle cx="544" cy="115" r="3" fill="#888888" stroke="currentColor" />
<line x1="456" y1="165" x2="456" y2="205" stroke="#1f77b4" stroke-width="4" />
<circle cx="456" cy="185" r="3" fill="#888888" stroke="currentColor" />
<line x1="544" y1="165" x2="544" y2="205" stroke="#1f77b4" stroke-width="4" />
<line x1="544" y1="165" x2="544" y2="177" stroke="#d62728" stroke-width="4" />
<circle cx="544" cy="185" r="3" fill="#888888" stroke="currentColor" />
<text x="436" y="76" text-anchor="middle" fill="currentColor" font-size="18">←</text>
<text x="564" y="76" text-anchor="middle" fill="currentColor" font-size="18">→</text>
<circle cx="655" cy="100" r="38" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="745" cy="100" r="38" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="655" cy="190" r="38" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="745" cy="190" r="38" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="646" y1="86" x2="646" y2="114" stroke="#d62728" stroke-width="4" />
<line x1="664" y1="86" x2="664" y2="114" stroke="#1f77b4" stroke-width="4" />
<line x1="736" y1="86" x2="736" y2="114" stroke="#d62728" stroke-width="4" />
<line x1="736" y1="86" x2="736" y2="94" stroke="#1f77b4" stroke-width="4" />
<line x1="754" y1="86" x2="754" y2="114" stroke="#1f77b4" stroke-width="4" />
<line x1="754" y1="86" x2="754" y2="94" stroke="#d62728" stroke-width="4" />
<line x1="646" y1="176" x2="646" y2="204" stroke="#d62728" stroke-width="4" />
<line x1="646" y1="176" x2="646" y2="184" stroke="#1f77b4" stroke-width="4" />
<line x1="664" y1="176" x2="664" y2="204" stroke="#1f77b4" stroke-width="4" />
<line x1="736" y1="176" x2="736" y2="204" stroke="#d62728" stroke-width="4" />
<line x1="754" y1="176" x2="754" y2="204" stroke="#1f77b4" stroke-width="4" />
<line x1="754" y1="176" x2="754" y2="184" stroke="#d62728" stroke-width="4" />
<text x="100" y="262" text-anchor="middle" font-weight="bold" fill="currentColor">Prophase II</text>
<text x="100" y="280" text-anchor="middle" font-size="11" fill="currentColor">Haploid cell, 2 chromatids per chromosome</text>
<text x="300" y="262" text-anchor="middle" font-weight="bold" fill="currentColor">Metaphase II</text>
<text x="300" y="280" text-anchor="middle" font-size="11" fill="currentColor">Sister kinetochores face opposite poles</text>
<text x="500" y="262" text-anchor="middle" font-weight="bold" fill="currentColor">Anaphase II</text>
<text x="500" y="280" text-anchor="middle" font-size="11" fill="currentColor">Sister chromatids separate</text>
<text x="700" y="262" text-anchor="middle" font-weight="bold" fill="currentColor">Telophase II</text>
<text x="700" y="280" text-anchor="middle" font-size="11" fill="currentColor">Four haploid cells, 1C each</text>
<line x1="150" y1="314" x2="172" y2="314" stroke="#d62728" stroke-width="4" />
<text x="178" y="318" fill="currentColor" font-size="12">maternal-origin DNA</text>
<line x1="340" y1="314" x2="362" y2="314" stroke="#1f77b4" stroke-width="4" />
<text x="368" y="318" fill="currentColor" font-size="12">paternal-origin DNA</text>
<text x="540" y="318" fill="currentColor" font-size="12">n = 2; mixed-color chromatids are recombinant</text>
</svg>

The flowchart below summarizes the full sequence from the end of Meiosis I to haploid products.

```mermaid
flowchart TD
    A["End of Meiosis I<br/>n chromosomes, 2C per cell"] --> B["Interkinesis<br/>no S phase"]
    B --> C["Prophase II<br/>condensation, spindle assembly"]
    C --> D["Prometaphase II<br/>sister kinetochores bi-orient"]
    D --> E["Metaphase II<br/>alignment at plate"]
    E --> F["Anaphase II<br/>centromeric REC8 cleaved"]
    F --> G["Telophase II and cytokinesis"]
    G --> H["Four haploid cells, n, 1C"]
```

### Experimental Observation

- **Metaphase II chromosome spreads:** Count chromosomes and identify whether each consists of paired chromatids or single chromatids (premature separation).
- **Immunofluorescence of spindle, kinetochores, and centromeres:** Tubulin, CREST/CENP-A, and SGO2 staining reveal spindle shape, kinetochore attachment, and shugoshin localization.
- **Live-cell imaging of oocytes:** Tracks spindle migration, chromosome alignment, anaphase II timing, and polar body extrusion.
- **FISH on polar bodies or eggs:** Detects aneuploidy and helps infer whether errors arose in Meiosis I or Meiosis II.
- **Centromere-proximal marker genotyping:** Distinguishes Meiosis I from Meiosis II origin of trisomies.
- **Tetrad analysis in fungi:** Ordered asci reveal FDS versus SDS patterns and allow gene–centromere mapping.
- **Pharmacological manipulation:** Inhibitors or activators of CDK1, Mek, and Ca$^{2+}$ signaling are used to study arrest and activation.

**Key Points**

- Meiosis II is the equational division: sister chromatids separate, and each cell entering it yields two haploid cells.
- It is not preceded by DNA replication, a result of only partial lowering of CDK activity during interkinesis.
- Sister kinetochores bi-orient in Meiosis II, in contrast to the mono-orientation found in Meiosis I.
- Centromeric REC8 cohesin, protected during Meiosis I by shugoshin–PP2A, is cleaved by separase at anaphase II.
- Sister chromatids are often genetically non-identical because of crossing over, so Meiosis II adds to gamete diversity.
- Loci separating in Meiosis II show second-division segregation, which is the basis for gene–centromere mapping.
- Vertebrate eggs arrest at metaphase II through CSF (Mos–MAPK, Emi2) and resume at fertilization via Ca$^{2+}$ signaling and APC/C activation.
- Meiosis II nondisjunction produces $n+1$ and $n-1$ gametes alongside normal gametes, with homozygous centromeric markers in disomic gametes.
- Outcomes differ by species and sex: four spermatids in spermatogenesis, one ovum plus polar bodies in oogenesis.

**Related Topics**

- Meiosis I and homolog segregation
- Cohesin, shugoshin, and separase regulation
- Cytostatic factor and oocyte meiotic arrest
- Fertilization and egg activation signaling
- Polar body formation and asymmetric cell division
- Nondisjunction, aneuploidy, and maternal age effects
- Gene–centromere mapping with tetrad analysis
- Spermatogenesis and oogenesis
- Alternation of generations and meiosis in plants and fungi
## Sex Linked Inheritance


### Overview

Sex-linked inheritance describes the transmission patterns of genes located on sex chromosomes (X or Y) rather than autosomes. Because males and females differ in sex chromosome complement (e.g., XY vs. XX), genes on these chromosomes do not follow the simple 3:1 Mendelian ratios of autosomal inheritance — instead, phenotype distribution differs by sex, and inheritance patterns depend on which parent transmits the allele.

**Key Points**

- The X chromosome carries ~800–900 protein-coding genes; the Y chromosome carries far fewer (~45–70 protein-coding genes in humans), most involved in male-specific function (e.g., spermatogenesis) rather than general physiology.
- Because males are hemizygous for X-linked genes (only one X copy), recessive X-linked alleles are phenotypically expressed in males even when rare, producing characteristic sex-biased inheritance patterns.
- Sex linkage was the first experimental evidence directly connecting a specific gene to a specific chromosome (Thomas Hunt Morgan's *Drosophila* white-eye experiments, 1910).

---

### X-Linked Recessive Inheritance

#### Mechanism

- Allele located on the X chromosome; recessive allele is masked by a dominant allele in heterozygous females but always expressed in hemizygous males.
- Genotype-phenotype relationships (using $X^A$ = dominant/normal allele, $X^a$ = recessive/mutant allele):

| Genotype | Sex | Phenotype |
| --- | --- | --- |
| $X^AX^A$ | Female | Normal (homozygous dominant) |
| $X^AX^a$ | Female | Normal (carrier) |
| $X^aX^a$ | Female | Affected (rare — requires affected father + carrier/affected mother) |
| $X^AY$ | Male | Normal |
| $X^aY$ | Male | Affected |

#### Classic Examples

- **Hemophilia A/B**: deficiency in clotting factor VIII or IX; historically notable in European royal pedigrees descending from Queen Victoria, a carrier.
- **Duchenne muscular dystrophy**: mutation in the *DMD* gene (dystrophin), one of the largest known human genes, making it a high-mutation-rate target.
- **Red-green color blindness**: mutations in *OPN1LW*/*OPN1MW* opsin genes; affects a significantly higher proportion of males than females in most populations due to hemizygosity.
- **Drosophila white-eye**: the *white* ($w$) gene, recessive to red eye color, was Morgan's original demonstration of X-linkage.

#### Cross Example

**Example**

Cross a carrier female ($X^AX^a$) with a normal male ($X^AY$):

$$X^AX^a \times X^AY \rightarrow \tfrac{1}{4}X^AX^A + \tfrac{1}{4}X^AX^a + \tfrac{1}{4}X^AY + \tfrac{1}{4}X^aY$$

Resulting phenotypic ratio: all daughters phenotypically normal (½ carriers), but sons split 1:1 normal : affected. This 100%-unaffected-daughters / 50%-affected-sons pattern in a single generation is a diagnostic signature of X-linked recessive inheritance in pedigree analysis.

**Criss-cross inheritance**: A recessive X-linked trait in a male typically traces to his mother (he received his single X from her), not his father — since fathers transmit Y, not X, to sons. This asymmetric transmission pattern is a key pedigree-analysis heuristic.

---

### X-Linked Dominant Inheritance

- Rarer than recessive X-linked traits; dominant allele is expressed in both heterozygous females and hemizygous males.
- Key distinguishing feature vs. autosomal dominant: **affected fathers transmit the trait to all daughters but no sons** (since sons receive the father's Y, not X).
- Examples: X-linked hypophosphatemic rickets (vitamin D-resistant rickets), Rett syndrome (*MECP2* mutations, typically male-lethal in utero, so predominantly observed in females).
- **[Unverified]** Some X-linked dominant conditions show variable expressivity in heterozygous females due to random X-inactivation (mosaic expression), producing milder or patchy phenotypes compared to hemizygous males — the degree of variability depends on the specific gene and is not uniform across all X-linked dominant conditions.

---

### Y-Linked (Holandric) Inheritance

- Genes located in the male-specific region of the Y chromosome (MSY); transmitted exclusively from father to all sons, never to daughters.
- Produces a strict, unbroken patrilineal inheritance pattern — useful in genealogical and population studies (Y-chromosome haplogroup tracing).
- Examples: genes in the *SRY* region (testis-determining factor), some genes linked to spermatogenesis (e.g., *AZF* regions, whose deletion causes azoospermia).
- Very few phenotypic traits are confirmed strictly Y-linked in humans beyond sex-determination and fertility-related loci, since the Y chromosome is gene-poor and largely non-recombining (except in the pseudoautosomal regions, PAR1/PAR2, which behave autosomally).

---

### Pseudoautosomal Regions (PARs)

- Small regions at the tips of X and Y chromosomes that are homologous and recombine during male meiosis, behaving like autosomal loci despite being physically located on sex chromosomes.
- Genes in PAR1/PAR2 do not show classic sex-linked inheritance patterns because both sexes carry two functional copies.
- **[Inference]** This distinction is pedagogically important: not every gene physically on the X or Y chromosome follows sex-linked inheritance rules — location within a PAR is the determining factor, a nuance often omitted in introductory treatments.

---

### X-Inactivation and Mosaic Expression in Females

- Female somatic cells randomly inactivate one X chromosome per cell early in development (Lyonization), mediated by the *Xist* lncRNA.
- Consequence: heterozygous females for an X-linked gene are functional genetic mosaics — different cell populations express different alleles.
- Classic visible example: calico/tortoiseshell coat coloration in cats, where the X-linked orange/black coat color gene creates patchy coloration only possible in heterozygous females (making male calicos rare and typically XXY).
- **[Inference]** This mosaicism also explains phenotypic variability in female carriers of X-linked disorders (e.g., mild symptoms in some Duchenne muscular dystrophy carriers), though the degree of skewing in X-inactivation ratios varies between individuals and is influenced by additional, incompletely characterized factors.

---

### Pedigree Diagnostic Patterns (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320">
<text x="380" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222">Sex-Linked Pedigree Signatures (svg_diagram)</text>
<rect x="20" y="45" width="220" height="250" rx="8" fill="#eef4fb" stroke="#4a7ab5" />
<text x="130" y="68" text-anchor="middle" font-weight="bold" font-size="12" fill="#1f3a5f">X-Linked Recessive</text>
<text x="35" y="95" font-size="11" fill="#333">• More males affected</text>
<text x="35" y="115" font-size="11" fill="#333">• Skips generations</text>
<text x="35" y="135" font-size="11" fill="#333"> (via carrier females)</text>
<text x="35" y="155" font-size="11" fill="#333">• Affected father →</text>
<text x="35" y="175" font-size="11" fill="#333"> all daughters carriers,</text>
<text x="35" y="195" font-size="11" fill="#333"> never affected sons</text>
<text x="35" y="215" font-size="11" fill="#333"> from him directly</text>
<text x="35" y="245" font-size="11" fill="#333">• No male-to-male</text>
<text x="35" y="265" font-size="11" fill="#333"> transmission</text>
<rect x="270" y="45" width="220" height="250" rx="8" fill="#fbeeee" stroke="#b54a4a" />
<text x="380" y="68" text-anchor="middle" font-weight="bold" font-size="12" fill="#5f1f1f">X-Linked Dominant</text>
<text x="285" y="95" font-size="11" fill="#333">• Affected father →</text>
<text x="285" y="115" font-size="11" fill="#333"> ALL daughters affected,</text>
<text x="285" y="135" font-size="11" fill="#333"> NO sons affected</text>
<text x="285" y="165" font-size="11" fill="#333">• Affected mother →</text>
<text x="285" y="185" font-size="11" fill="#333"> ~50% of all children</text>
<text x="285" y="205" font-size="11" fill="#333"> affected (both sexes)</text>
<text x="285" y="235" font-size="11" fill="#333">• Often more/milder-</text>
<text x="285" y="255" font-size="11" fill="#333"> variable in females</text>
<text x="285" y="275" font-size="11" fill="#333"> (mosaicism)</text>
<rect x="520" y="45" width="220" height="250" rx="8" fill="#eef7ee" stroke="#4a9c5c" />
<text x="630" y="68" text-anchor="middle" font-weight="bold" font-size="12" fill="#1f5f2e">Y-Linked (Holandric)</text>
<text x="535" y="95" font-size="11" fill="#333">• Only males affected</text>
<text x="535" y="115" font-size="11" fill="#333">• Strict father-to-son</text>
<text x="535" y="135" font-size="11" fill="#333"> transmission</text>
<text x="535" y="155" font-size="11" fill="#333">• Never skips a</text>
<text x="535" y="175" font-size="11" fill="#333"> generation of males</text>
<text x="535" y="205" font-size="11" fill="#333">• No transmission</text>
<text x="535" y="225" font-size="11" fill="#333"> through daughters</text>
<text x="535" y="245" font-size="11" fill="#333"> (they lack Y)</text>
</svg>

---

### Reciprocal Cross Asymmetry

Unlike autosomal genes, X-linked genes give **different results depending on which parent carries the mutant allele** — a phenomenon absent in simple autosomal Mendelian genetics.

```mermaid
flowchart LR
    subgraph Cross1["Cross A: X^a X^a mother x X^A Y father"]
        A1[Mother affected] --> A2[All daughters carrier<br/>All sons affected]
    end
    subgraph Cross2["Cross B: X^A X^A mother x X^a Y father"]
        B1[Father affected] --> B2[All daughters carrier<br/>All sons normal]
    end
```

This reciprocal-cross asymmetry was central to Morgan's original proof that the *white* gene resides on the X chromosome — reciprocal crosses of red- and white-eyed *Drosophila* produced non-identical F1 and F2 ratios, incompatible with simple autosomal segregation.

---

### Sex-Linked vs. Sex-Limited vs. Sex-Influenced Traits (Common Conceptual Confusion)

| Term | Definition | Example |
| --- | --- | --- |
| Sex-linked | Gene physically located on a sex chromosome | Hemophilia (X-linked) |
| Sex-limited | Gene on an autosome, expressed in only one sex | Milk production traits, beard growth |
| Sex-influenced | Gene on an autosome, dominance relationship differs by sex (often hormone-mediated) | Pattern baldness (dominant in males, recessive-acting in females) |

**[Inference]** This distinction is a frequent source of confusion for students because all three produce sex-biased phenotype distributions in a population, despite having fundamentally different chromosomal and mechanistic bases — sex-limited and sex-influenced traits are not transmitted according to X/Y segregation at all.

---

**Related Topics**

- X-inactivation mechanisms and the Xist/Tsix regulatory locus
- Dosage compensation across taxa (compare to Sex Determination Systems)
- Pedigree analysis methodology for distinguishing autosomal vs. sex-linked inheritance
- Linkage mapping and recombination frequency (Morgan's contributions)
- Sex-limited and sex-influenced autosomal traits
- Fragile X syndrome and trinucleotide repeat expansion on the X chromosome
- Population genetics of X-linked allele frequency differences between sexes
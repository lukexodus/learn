## Cytoplasmic and Mitochondrial Inheritance


### Overview

**Cytoplasmic inheritance** (also called **extranuclear** or **non-Mendelian inheritance**) is the transmission of genetic determinants that reside outside the nucleus. These include the DNA of **mitochondria** and **plastids (chloroplasts)**, as well as endosymbiotic bacteria, plasmids, and some viruses. Because the egg contributes nearly all of the cytoplasm to the zygote while the sperm or pollen usually contributes little or none, these determinants are typically transmitted through the **mother** (**uniparental, maternal inheritance**).

This extends Mendelian genetics because organelle genomes do not assort on the meiotic spindle, are present in many copies per cell, and can be mixed within a single cell. As a result, they produce **reciprocal-cross differences**, an absence of the classical $3:1$ and $1:2:1$ segregation ratios, and variable phenotypes within a family.

**Key Points**

- Organelle genomes are transmitted by cytoplasmic partitioning, not by meiotic segregation of homologous chromosomes.
- Inheritance is usually **uniparental (most often maternal)**, but exceptions exist, such as paternal plastids in many conifers and biparental plastid transmission in some flowering plants.
- A cell can contain a mixture of normal and mutant organelle genomes, called **heteroplasmy**. The mutant fraction can shift between cell divisions (**replicative and mitotic segregation**) and between generations (**germline bottleneck**).
- Phenotype depends on the mutant fraction relative to a tissue-specific **threshold**, so expression and severity vary widely within families.
- Mitochondrial disease can be caused by mutations in mtDNA (maternal inheritance) or by nuclear genes encoding mitochondrial proteins (Mendelian inheritance). The two must be distinguished.
- Numerical values below (genome sizes, thresholds, copy numbers) are approximate and vary by species, tissue, and study.

### Foundational Definitions

Each term is defined briefly so this section stands alone.

| Term | Definition |
| --- | --- |
| Mitochondrial DNA (mtDNA) | The small genome inside mitochondria, which encodes some components of oxidative phosphorylation plus the RNAs needed to express them |
| Chloroplast DNA (cpDNA) | The genome of chloroplasts and other plastids in plants and algae |
| Homoplasmy | All copies of the organelle genome within a cell or individual are identical |
| Heteroplasmy | A cell or individual carries a mixture of two or more organelle genome variants |
| Heteroplasmy level ($h$) | The fraction of organelle genomes carrying a given variant |
| Replicative segregation | Random distribution of organelle copies into daughter cells at division, which shifts the proportion of variants |
| Germline (mitochondrial) bottleneck | A reduction in the number of mtDNA copies that segregate into the next generation's oocytes, producing large differences in $h$ between siblings |
| Threshold effect | A variant causes dysfunction only when its fraction exceeds a tissue-dependent level |
| Uniparental inheritance | Transmission of organelles from only one parent |
| Biparental inheritance | Transmission of organelles from both parents |
| Doubly uniparental inheritance (DUI) | Separate maternal and paternal mtDNA lineages transmitted through females and males respectively, as in some bivalves |
| Cytoplasmic male sterility (CMS) | A maternally inherited failure of pollen production in plants, caused by a mitochondrial gene |
| Genomic imprinting | Parent-of-origin-specific expression of an offspring's own nuclear alleles, controlled by epigenetic marks |
| Maternal effect | Offspring phenotype determined by the mother's nuclear genotype through products loaded into the egg |
| Nuclear mitochondrial segment (NUMT) | A fragment of mtDNA that has been inserted into the nuclear genome |
| Haplogroup | A group of related mtDNA lineages defined by shared variants and used in population genetics |

### Distinguishing Cytoplasmic Inheritance from Related Phenomena

Several phenomena give different results in reciprocal crosses. They differ in mechanism.

| Phenomenon | What Determines the Offspring Phenotype | Segregation in Meiosis | Key Diagnostic Feature |
| --- | --- | --- | --- |
| Mendelian (autosomal) | Offspring's own nuclear genotype | Yes | Reciprocal crosses give the same result |
| Sex-linked | Offspring's own genotype at a sex-chromosome locus | Yes | Pattern follows the sex chromosomes |
| Maternal effect | Mother's **nuclear** genotype acting through egg contents | Yes (nuclear alleles segregate normally) | Phenotype delayed by one generation and uniform within a brood |
| Genomic imprinting | Parental origin of the offspring's own nuclear allele | Yes | Same genotype, different phenotype depending on which parent transmitted the allele |
| Cytoplasmic (organelle) inheritance | The organelle genome transmitted through the egg | **No** (cytoplasmic partitioning) | Maternal transmission of the trait; no nuclear linkage; variable heteroplasmy |
| Maternal environmental effect | Mother's physiology or environment | Not applicable | Not tied to a specific allele or DNA element |

```mermaid
flowchart TD
    A["Reciprocal crosses give different offspring"] --> B{"Does the trait pass from the mother only?"}
    B -->|"Yes, in every generation"| C{"Does a nuclear marker co-segregate with the trait?"}
    B -->|"No"| H["Consider imprinting, sex linkage, or paternal effects"]
    C -->|"No"| D["Cytoplasmic or organelle inheritance"]
    C -->|"Yes"| E{"Does the phenotype follow the mother's genotype, delayed by one generation?"}
    E -->|"Yes"| F["Maternal effect gene"]
    E -->|"No"| G["Possible imprinting or nuclear linkage"]
    D --> I["Confirm by sequencing organelle DNA and testing heteroplasmy"]
```

### Organelle Genomes

#### Features of mtDNA and cpDNA

| Feature | Human mtDNA | Yeast (*S. cerevisiae*) mtDNA | Land plant mtDNA | Chloroplast DNA |
| --- | --- | --- | --- | --- |
| Size | 16,569 bp (reference sequence) | About 75–86 kb | Highly variable, from about 200 kb to several Mb | About 120–160 kb in most plants |
| Topology | Circular (compact) | Mostly linear or concatemeric in vivo [form debated] | Complex, with subgenomic circles and recombination | Circular map, often with an inverted repeat |
| Gene content | 37 genes: 13 polypeptides, 22 tRNAs, 2 rRNAs | Similar set plus introns and some additional genes | Tens of genes plus much non-coding DNA | About 110–130 genes |
| Introns | None in human mtDNA | Present in some genes | Present | Present in some genes |
| Recombination | Rare or absent in humans [debated] | Frequent | Frequent | Occurs, often between repeats |
| Copy number per cell | Hundreds to thousands, with very high numbers in oocytes | Tens | Variable | Hundreds per cell in leaves |
| Genetic code | Differs from the nuclear code | Differs | Standard code | Standard code |

**Human mtDNA gene content.** The 13 polypeptides are 7 subunits of complex I (*MT-ND1*, *ND2*, *ND3*, *ND4*, *ND4L*, *ND5*, *ND6*), 1 of complex III (*MT-CYB*), 3 of complex IV (*MT-CO1*, *CO2*, *CO3*), and 2 of ATP synthase (*MT-ATP6*, *ATP8*). The two rRNAs are 12S and 16S. The main regulatory region is the **D-loop (control region)**, which contains the origin of heavy-strand replication and the promoters for transcription.

**Genetic code differences in vertebrate mtDNA.** UGA codes for tryptophan rather than stop, AUA codes for methionine rather than isoleucine, and AGA and AGG are traditionally annotated as stop codons rather than arginine.

**Nuclear contribution.** The mitochondrial proteome contains roughly 1,100 or more proteins. The great majority, including the DNA polymerase, transcription factors, and most respiratory chain subunits, are encoded in the nucleus, synthesized in the cytosol, and imported. Mitochondrial function therefore depends on coordinated **nuclear and mitochondrial genomes** (mitonuclear interaction).

#### Why Organelle Genomes Behave Differently

- **High copy number**, so each cell holds a population of genomes rather than two alleles.
- **Relaxed replication**, since replication is not tied strictly to the cell cycle, so copies replicate at random.
- **Random partitioning** at cell division rather than orderly meiotic segregation.
- **Higher mutation rate**, commonly cited as roughly an order of magnitude greater than for nuclear DNA in animals [approximate], with limited recombination to repair or reshuffle variants.
- **Uniparental transmission**, which limits mixing between lineages.

### Inheritance Mechanisms

#### Maternal Transmission

The oocyte contains on the order of $10^5$ copies of mtDNA, whereas the sperm contributes a small number of mitochondria located in the midpiece. After fertilization, paternal mitochondria are generally eliminated. In mammals, sperm mitochondria are tagged with ubiquitin and degraded by autophagic or proteasomal pathways. In *C. elegans*, paternal mitochondria are removed by autophagy and nuclease activity. Mechanistic details differ among species.

**Exceptions and complications**

| Case | Description |
| --- | --- |
| Rare paternal leakage | Occasional paternal mtDNA transmission has been reported in animals including humans. A 2018 study reported biparental transmission in a small number of families, but interpretation remains debated [contested; alternative explanations such as NUMTs have been raised] |
| Doubly uniparental inheritance | In some bivalves (for example mussels of the genus *Mytilus*), females transmit one mtDNA lineage to all offspring, and males transmit a second, divergent lineage to sons |
| Paternal plastids | In many conifers, chloroplast DNA is transmitted through pollen |
| Biparental plastids | Some flowering plants, such as *Pelargonium*, transmit plastids from both parents |
| Uniparental by mating type | In *Chlamydomonas*, chloroplast genes are transmitted by the $mt^+$ parent, and mitochondrial genes by the $mt^-$ parent |
| Mitochondrial heteroplasmy from fusion | Mixing of mitochondria within a cell through fusion and fission produces a shared pool of genomes |

#### Heteroplasmy and Segregation

Heteroplasmy level is:

$$h = \frac{n_{\text{mut}}}{n_{\text{mut}} + n_{\text{wt}}}$$

where $n_{\text{mut}}$ and $n_{\text{wt}}$ are the numbers of mutant and wild-type genomes.

**Replicative and mitotic segregation.** When a heteroplasmic cell divides, each daughter receives a random sample of organelle genomes. In an idealized model with $N$ genomes sampled per generation of cell division, the variance of $h$ after $t$ rounds of sampling is:

$$\mathrm{Var}(h_t) = h_0\,(1-h_0)\left[1 - \left(1 - \frac{1}{N}\right)^{t}\right]$$

This is the standard drift expression for a population of $N$ copies. Over successive divisions, cells drift toward **homoplasmy for one variant**. In plants this produces **variegated** tissues made up of pure green sectors, pure white sectors, and mixed sectors.

**Germline bottleneck.** In the female germline, a restricted number of mtDNA copies seeds the next generation's oocytes. For a single bottleneck of effective size $N$, the offspring variance is:

$$\mathrm{Var}(h_1) = \frac{h_0\,(1-h_0)}{N}$$

A smaller $N$ produces greater differences among siblings. Estimates of the effective bottleneck size differ among studies and species and remain debated.

```mermaid
flowchart TD
    A["Heteroplasmic mother: mutant fraction h0"] --> B["Primordial germ cells: mtDNA copy number falls"]
    B --> C["Bottleneck: small sample of mtDNA copies segregates"]
    C --> D["Oogonia and oocytes: mtDNA amplified to about 100,000 copies"]
    D --> E["Mature oocytes differ widely in mutant fraction"]
    E --> F["Fertilization: most sperm mitochondria eliminated"]
    F --> G["Offspring heteroplasmy h1 differs from h0"]
    G --> H{"Is h1 above the tissue threshold?"}
    H -->|"Yes"| I["Disease phenotype"]
    H -->|"No"| J["Asymptomatic or mild"]
```

**Germline selection.** Some severe mtDNA variants, particularly those affecting tRNA genes, appear to be selected against during oogenesis in mouse models. This **purifying selection** reduces transmission of the most damaging variants, though its efficiency varies among variants and is under study.

#### Threshold Effect

A cell's phenotype depends on the proportion of defective genomes because wild-type copies can **complement** mutant ones.

$$\text{Dysfunction if } h > T_{\text{tissue}}$$

Typical values reported are around 60% for large-scale deletions and around 90% for some tRNA point mutations [approximate; thresholds vary by mutation, tissue, and energy demand]. Tissues with high ATP demand, such as brain, retina, heart, and skeletal muscle, tend to have lower effective thresholds.

### Classic Experimental Systems

#### Variegation in the Four O'Clock Plant (*Mirabilis jalapa*)

Carl Correns described branches of *Mirabilis jalapa* with green, white, and variegated leaves. Offspring phenotype followed the **branch that produced the egg (ovule)** and not the pollen donor.

| Branch Bearing the Ovule (Female Parent) | Pollen Source | Offspring |
| --- | --- | --- |
| Green | Green, white, or variegated | All green |
| White | Green, white, or variegated | All white (albino; seedlings die once seed reserves are exhausted) |
| Variegated | Green, white, or variegated | Green, white, and variegated seedlings in variable proportions |

**Interpretation.** The ovule determines the plastid population of the zygote. Green branches carry normal chloroplasts, white branches carry defective plastids, and variegated branches carry a mixture that sorts out unevenly during development and during egg formation. Because the proportions are irregular, no Mendelian ratio appears.

#### *Pelargonium* (Baur, 1909)

Erwin Baur showed that in *Pelargonium zonale*, plastid-based variegation can be transmitted through **both** the egg and the pollen. This was an early demonstration that plastid inheritance is not universally maternal.

#### Petite Mutants in Yeast (Ephrussi)

*Saccharomyces cerevisiae* petite mutants form small colonies on fermentable carbon sources and cannot respire. They fall into three genetic classes.

| Class | Genetic Basis | Cross to Wild Type | Tetrad Result |
| --- | --- | --- | --- |
| Segregational petite | Nuclear gene mutation | Diploid is normal | 2 normal : 2 petite (Mendelian) |
| Neutral petite ($\rho^-$ with no suppression, or $\rho^0$) | Deletion or total loss of mtDNA | Diploid progeny are normal because wild-type mtDNA is retained | 4 normal : 0 petite (non-Mendelian) |
| Suppressive petite ($\rho^-$ hypersuppressive) | Deleted, amplified mtDNA that outcompetes wild-type genomes | Diploid progeny are mostly petite | Mostly petite; ratios vary by strain |

The distinction between **segregational** (nuclear, 2:2) and **cytoplasmic** (non-Mendelian) petites is a standard test for extranuclear inheritance. A $\rho^0$ strain lacks mtDNA entirely, while a $\rho^-$ strain retains a partly deleted genome.

#### *poky* in *Neurospora crassa*

The *poky* mutant of the bread mold *Neurospora crassa* has slow growth caused by a defect in mitochondria. It is transmitted by the parent that contributes the cytoplasm (the protoperithecial or female parent), not by the conidial (male) parent, so reciprocal crosses differ. The determinant is mitochondrial DNA.

#### *Chlamydomonas* (Sager)

Ruth Sager mapped streptomycin-resistance in *Chlamydomonas reinhardtii* and found that chloroplast markers were inherited from the $mt^+$ parent in most zygotes, a mating-type-controlled uniparental pattern. Rare biparental zygotes allowed recombination mapping of the chloroplast genome.

#### Killer and Symbiont Systems

| System | Cytoplasmic Determinant | Phenotype |
| --- | --- | --- |
| Kappa particles in *Paramecium* | Symbiotic bacteria (*Caedibacter*) | Killer strains release toxins that kill sensitive paramecia. Maintenance of kappa also depends on a nuclear gene (*K*) |
| Killer yeast | Double-stranded RNA viruses | Secretion of a toxin and immunity to it |
| *Wolbachia* in arthropods | Intracellular maternally transmitted bacteria | Cytoplasmic incompatibility, male killing, feminization, or parthenogenesis in different hosts |
| *Buchnera* in aphids | Obligate endosymbiont | Provides essential amino acids and is transmitted maternally |
| Sigma virus in *Drosophila* | RNA virus | Carbon dioxide sensitivity, transmitted through eggs |

These examples show that cytoplasmic heredity includes **non-organelle** determinants, which can be maternally transmitted and can look like cytoplasmic genes.

#### Cytoplasmic Male Sterility in Plants

**CMS** is a maternally inherited failure of pollen production caused by a chimeric mitochondrial gene. It is widely used in hybrid seed production. Nuclear **restorer-of-fertility (*Rf*)** genes can suppress the effect.

| Cytoplasm | Nuclear Genotype | Phenotype |
| --- | --- | --- |
| Normal (N) | Any | Fertile |
| Sterile (S) | *rf rf* | Male sterile |
| Sterile (S) | *Rf* / – (at least one dominant allele) | Fertile (restored) |

**Example.** Cross an S-cytoplasm, *rf rf* female with a pollen donor that is *Rf Rf*:

- F1 is S cytoplasm with genotype *Rf rf* (cytoplasm from the mother), so all F1 plants are **fertile**.
- Selfing the F1 gives nuclear genotypes $1\,Rf\,Rf : 2\,Rf\,rf : 1\,rf\,rf$, all with S cytoplasm. The phenotype ratio is **3 fertile : 1 male sterile**.

The nuclear gene segregates in a Mendelian way, while the cytoplasm is passed only through the maternal line.

A well-known historical case is the Texas (T) cytoplasm of maize, which carried CMS and also susceptibility to Southern corn leaf blight (race T). Its widespread use contributed to the 1970 epidemic in the United States.

### Maternal Pedigree Patterns in Humans

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 370" width="700" height="370" role="img">
<title>Maternal Inheritance Pedigree (svg_diagram)</title>
<rect width="700" height="370" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Maternal Inheritance Pedigree (svg_diagram)</text>

<text x="40" y="76" font-family="Arial, sans-serif" font-size="13" fill="`#333333`">I</text>

<text x="40" y="162" font-family="Arial, sans-serif" font-size="13" fill="`#333333`">II</text>

<text x="40" y="262" font-family="Arial, sans-serif" font-size="13" fill="`#333333`">III</text>

<rect x="324" y="54" width="32" height="32" fill="#ffffff" stroke="#111111" stroke-width="2" />
<circle cx="420" cy="70" r="16" fill="#8a1c1c" stroke="#111111" stroke-width="2" />
<line x1="356" y1="70" x2="404" y2="70" stroke="#111111" stroke-width="2" />
<line x1="380" y1="70" x2="380" y2="110" stroke="#111111" stroke-width="2" />
<line x1="200" y1="110" x2="560" y2="110" stroke="#111111" stroke-width="2" />
<line x1="200" y1="110" x2="200" y2="140" stroke="#111111" stroke-width="2" />
<line x1="380" y1="110" x2="380" y2="140" stroke="#111111" stroke-width="2" />
<line x1="560" y1="110" x2="560" y2="140" stroke="#111111" stroke-width="2" />
<circle cx="200" cy="156" r="16" fill="#8a1c1c" stroke="#111111" stroke-width="2" />
<rect x="364" y="140" width="32" height="32" fill="#8a1c1c" stroke="#111111" stroke-width="2" />
<circle cx="560" cy="156" r="16" fill="#8a1c1c" stroke="#111111" stroke-width="2" />
<rect x="104" y="140" width="32" height="32" fill="#ffffff" stroke="#111111" stroke-width="2" />
<line x1="136" y1="156" x2="184" y2="156" stroke="#111111" stroke-width="2" />
<line x1="160" y1="156" x2="160" y2="220" stroke="#111111" stroke-width="2" />
<line x1="110" y1="220" x2="210" y2="220" stroke="#111111" stroke-width="2" />
<line x1="110" y1="220" x2="110" y2="240" stroke="#111111" stroke-width="2" />
<line x1="160" y1="220" x2="160" y2="240" stroke="#111111" stroke-width="2" />
<line x1="210" y1="220" x2="210" y2="240" stroke="#111111" stroke-width="2" />
<circle cx="110" cy="256" r="16" fill="#8a1c1c" stroke="#111111" stroke-width="2" />
<rect x="144" y="240" width="32" height="32" fill="#8a1c1c" stroke="#111111" stroke-width="2" />
<circle cx="210" cy="256" r="16" fill="#8a1c1c" stroke="#111111" stroke-width="2" />
<circle cx="460" cy="156" r="16" fill="#ffffff" stroke="#111111" stroke-width="2" />
<line x1="396" y1="156" x2="444" y2="156" stroke="#111111" stroke-width="2" />
<line x1="420" y1="156" x2="420" y2="220" stroke="#111111" stroke-width="2" />
<line x1="390" y1="220" x2="450" y2="220" stroke="#111111" stroke-width="2" />
<line x1="390" y1="220" x2="390" y2="240" stroke="#111111" stroke-width="2" />
<line x1="450" y1="220" x2="450" y2="240" stroke="#111111" stroke-width="2" />
<circle cx="390" cy="256" r="16" fill="#ffffff" stroke="#111111" stroke-width="2" />
<rect x="434" y="240" width="32" height="32" fill="#ffffff" stroke="#111111" stroke-width="2" />

<text x="160" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Affected mother: all children carry the variant</text>

<text x="420" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">Affected father: no children carry the variant</text>

<rect x="150" y="326" width="16" height="16" fill="#8a1c1c" stroke="#111111" stroke-width="1.5" />
<text x="172" y="339" font-family="Arial, sans-serif" font-size="12" fill="#111111">Carries variant</text>
<rect x="290" y="326" width="16" height="16" fill="#ffffff" stroke="#111111" stroke-width="1.5" />
<text x="312" y="339" font-family="Arial, sans-serif" font-size="12" fill="#111111">Does not carry variant</text>
<text x="470" y="339" font-family="Arial, sans-serif" font-size="12" fill="#111111">Circle = female, square = male</text>
</svg>

**Pedigree features that suggest mtDNA inheritance**

1. Both sexes can be affected.
2. The trait passes from affected **mothers to all of their children** (subject to heteroplasmy and penetrance).
3. Affected fathers do **not** transmit it to their children.
4. Severity varies widely among relatives, reflecting different heteroplasmy levels and tissue distributions.
5. The trait is not linked to any nuclear marker.

**Contrast with X-linked pedigrees.** X-linked recessive traits pass from carrier mothers to roughly half of sons, and affected fathers pass the allele to all daughters. mtDNA traits pass through mothers to children of both sexes, and affected fathers transmit nothing.

### Human Mitochondrial Disorders

#### mtDNA-Encoded Disorders

| Disorder | Typical Variant | Gene or Feature | Notes |
| --- | --- | --- | --- |
| Leber hereditary optic neuropathy (LHON) | m.11778G>A, m.3460G>A, m.14484T>C | Complex I genes (*MT-ND4*, *ND1*, *ND6*) | Usually homoplasmic. Reduced penetrance, with markedly higher penetrance in males than in females [approximate: roughly half of male carriers and about a tenth of female carriers of the common variants affected, varying by variant and background]. Painless subacute central vision loss in young adulthood |
| MELAS (mitochondrial encephalomyopathy, lactic acidosis, stroke-like episodes) | m.3243A>G | *MT-TL1* (tRNA-Leu) | Heteroplasmic. Severity correlates broadly with $h$. Also associated with maternally inherited diabetes and deafness |
| MERRF (myoclonic epilepsy with ragged-red fibers) | m.8344A>G | *MT-TK* (tRNA-Lys) | Myoclonus, epilepsy, ataxia, myopathy |
| NARP / maternally inherited Leigh syndrome | m.8993T>G or T>C | *MT-ATP6* | Severity increases with mutant load, with Leigh syndrome at very high $h$ and NARP at intermediate $h$ |
| Kearns–Sayre syndrome, Pearson syndrome, and some chronic progressive external ophthalmoplegia | Single large-scale deletion | Deletion of several genes | Usually **sporadic** (arising during oogenesis or early development), with low recurrence risk |
| Aminoglycoside-induced deafness | m.1555A>G | *MT-RNR1* (12S rRNA) | Hearing loss triggered by aminoglycoside antibiotics, an example of a gene-environment interaction |
| Maternally inherited diabetes and deafness (MIDD) | m.3243A>G | *MT-TL1* | Overlaps with MELAS |

#### Nuclear-Encoded Mitochondrial Disorders (Mendelian)

Many mitochondrial diseases follow Mendelian rules because the causative gene is nuclear.

| Gene | Function | Inheritance | Consequence |
| --- | --- | --- | --- |
| *POLG* | Mitochondrial DNA polymerase gamma | Autosomal recessive or dominant | mtDNA depletion or multiple deletions |
| *TWNK* | mtDNA helicase | Autosomal dominant or recessive | Multiple mtDNA deletions, progressive external ophthalmoplegia |
| *OPA1* | Inner membrane fusion | Autosomal dominant | Optic atrophy |
| *SURF1* and other complex IV assembly factors | Respiratory chain assembly | Autosomal recessive | Leigh syndrome |
| *TK2*, *DGUOK*, *RRM2B* | Mitochondrial nucleotide metabolism | Autosomal recessive | mtDNA depletion syndromes |

**Clinical rule.** The same clinical syndrome (for example Leigh syndrome) can result from mtDNA mutations (maternal inheritance) or nuclear mutations (autosomal recessive or X-linked inheritance). The recurrence risk depends on the underlying genetic cause, so a molecular diagnosis is needed.

#### Recurrence and Counseling Considerations

| Situation | Typical Implication |
| --- | --- |
| Mother homoplasmic for a pathogenic variant | All children inherit the variant. Whether they become affected depends on penetrance and modifiers (for example LHON) |
| Mother heteroplasmic | Offspring $h$ varies widely because of the bottleneck. Prediction of individual outcomes is imprecise |
| Father carries an mtDNA variant | Children are not expected to inherit it, apart from rare reports of paternal transmission |
| Single large deletion | Usually sporadic with low recurrence risk |
| Nuclear mitochondrial gene | Mendelian recurrence risk (for example 25% for autosomal recessive carrier couples) |

**Reproductive options.** Prenatal diagnosis and preimplantation genetic testing can estimate heteroplasmy in embryos, but interpretation is complicated by sampling variation and by changes in $h$ during development. **Mitochondrial replacement techniques** (maternal spindle transfer and pronuclear transfer) move the nuclear genome from a mother's egg or zygote into a donor egg or zygote with healthy mitochondria. These approaches are regulated, and their legal status varies by country. Small residual carryover of maternal mtDNA can occur, and in some cases the carried-over variant has risen in proportion, which is why long-term follow-up is part of the clinical programs [reported in published cohorts; outcomes are still being evaluated].

### Quantitative Analysis

#### Bottleneck and Drift Calculation

The program below calculates the expected spread in heteroplasmy after a single bottleneck and over repeated drift. It uses the formulas given earlier.

**Code Example**

```python
from math import sqrt
from scipy.stats import binom

h0 = 0.30  # maternal heteroplasmy level

# Part 1: single bottleneck, Var(h1) = h0(1-h0)/N
print("Single bottleneck")
for N in (10, 30, 100, 200):
    sd = sqrt(h0 * (1 - h0) / N)
    print(f"N={N:<4d} SD of offspring h = {sd:.4f}")

# Exact binomial: chance an offspring from a size-10 bottleneck has h >= 0.6
N = 10
p_over = binom.sf(5, N, h0)  # P(X >= 6)
print(f"P(h >= 0.6 | N=10) = {p_over:.4f}")

# Part 2: Wright-Fisher drift over t sampling rounds, N=30
print("\nRepeated drift, N=30")
N = 30
for t in (1, 5, 10, 20):
    var = h0 * (1 - h0) * (1 - (1 - 1 / N) ** t)
    print(f"t={t:2d}  Var={var:.4f}  SD={sqrt(var):.4f}")
```

**Output**



```
Single bottleneck
N=10   SD of offspring h = 0.1449
N=30   SD of offspring h = 0.0837
N=100  SD of offspring h = 0.0458
N=200  SD of offspring h = 0.0324
P(h >= 0.6 | N=10) = 0.0473

Repeated drift, N=30
t= 1  Var=0.0070  SD=0.0837
t= 5  Var=0.0327  SD=0.1810
t=10  Var=0.0604  SD=0.2457
t=20  Var=0.1034  SD=0.3216
```

**Interpretation:** a mother with $h_0 = 0.30$ can have offspring with widely different mutant fractions when the bottleneck is small. With $N = 10$, about 4.7% of offspring would exceed a hypothetical threshold of $0.6$, even though the mother is well below it. Under repeated random sampling, the variance grows toward the maximum $h_0(1-h_0) = 0.21$, representing sorting toward homoplasmy for one variant. This model idealizes the biology by ignoring selection, replication bias, and cell-type differences, so real values differ. Printed values can differ slightly with software rounding.

#### Mixed Nuclear and Cytoplasmic Crosses

For a trait that depends on a nuclear gene and cytoplasm (such as CMS above), the F2 phenotype ratio among selfed F1 plants with S cytoplasm and genotype $Rf\,rf$ is:

$$\Pr(\text{fertile}) = \tfrac{3}{4}, \qquad \Pr(\text{sterile}) = \tfrac{1}{4}$$

The cytoplasm is constant (maternal), so only the nuclear gene segregates.

#### Probability of Transmission

For a **homoplasmic** mutant mother:

$$\Pr(\text{child inherits variant}) = 1$$

For a **father** with the same variant (ignoring rare leakage):

$$\Pr(\text{child inherits variant}) \approx 0$$

For a **heteroplasmic** mother, the expected child heteroplasmy equals $h_0$, but the individual outcome is a random draw with variance $h_0(1-h_0)/N$.

### Evolution and Population Genetics

- **Haplogroups and phylogeography.** Because mtDNA is maternally transmitted and mostly non-recombining, it records maternal lineages. Human mtDNA haplogroups (for example L0–L6, M, N and their descendants) are used to study migrations. The most recent common matrilineal ancestor of living humans is estimated to have lived roughly 150,000–200,000 years ago [approximate; depends on the calibration].
- **Forensic and identification use.** mtDNA sequencing is useful when nuclear DNA is degraded or scarce, since it is present in many copies. In a well-known historical case, heteroplasmy at a particular site helped identify the remains of a Russian tsar [historic case; details derived from published analyses].
- **Mother's curse.** Selection acts on mtDNA only through females, so mtDNA variants that are neutral or beneficial in females but harmful in males can accumulate. Nuclear genes that compensate are expected to be favored [hypothesis supported by some data in *Drosophila* and other systems; extent in humans is debated].
- **Mitonuclear coevolution.** Nuclear and mitochondrial genomes coevolve because respiratory complexes combine subunits from both. Mismatched combinations can reduce fitness, and this contributes to some hybrid incompatibilities.
- **Muller's ratchet.** With little recombination, deleterious mtDNA mutations can accumulate irreversibly in a lineage unless purifying selection or the bottleneck removes them.
- **Endosymbiotic origin.** Mitochondria and plastids derive from ancient bacterial endosymbionts. Most of their original genes have been transferred to the nucleus or lost, leaving the reduced genomes seen today.
- **Selfish elements.** Plant CMS genes, mitochondrial deletion variants, and suppressive petite genomes show that organelle genomes can spread by replicative advantage, even at a cost to the host.

### Analysis Workflow

```mermaid
flowchart TD
    A["Suspected cytoplasmic or mitochondrial trait"] --> B["Perform reciprocal crosses or build the pedigree"]
    B --> C{"Maternal transmission pattern?"}
    C -->|"No"| D["Reconsider: autosomal, X-linked, imprinting"]
    C -->|"Yes"| E["Test for nuclear co-segregation using markers"]
    E --> F{"Co-segregates with a nuclear locus?"}
    F -->|"Yes"| G["Maternal effect or nuclear gene with maternal expression"]
    F -->|"No"| H["Sequence the organelle genome"]
    H --> I["Quantify heteroplasmy by deep sequencing or digital PCR"]
    I --> J["Measure levels in several tissues and relatives"]
    J --> K["Check for NUMT contamination and nuclear mitochondrial disease genes"]
    K --> L["Interpret using threshold and bottleneck models"]
```

**Methods**

| Method | Purpose |
| --- | --- |
| Reciprocal crosses | Show that the phenotype follows the maternal parent |
| Tetrad analysis (yeast) | Distinguish 2:2 nuclear segregation from non-Mendelian cytoplasmic patterns |
| Full mtDNA sequencing (next-generation sequencing) | Detect point mutations, deletions, and heteroplasmy |
| Digital PCR or deep sequencing | Quantify mutant fraction accurately |
| Muscle biopsy histochemistry | Ragged-red fibers (Gomori trichrome) and cytochrome c oxidase (COX)-negative fibers suggest mitochondrial dysfunction |
| Respiratory chain enzyme assays | Measure the activity of complexes I–V |
| Cybrid (cytoplasmic hybrid) experiments | Fuse enucleated cells carrying mutant mitochondria with $\rho^0$ cells, to test whether the defect travels with the cytoplasm |
| Long-range PCR and Southern blot | Detect large deletions and rearrangements |
| Whole-exome or genome sequencing | Identify nuclear genes that cause mitochondrial disease |

### Common Pitfalls

- **Assuming all non-Mendelian maternal patterns are mitochondrial.** Maternal effect genes, imprinting, and maternal environmental influences can give similar reciprocal-cross differences.
- **Assuming mitochondrial disease always means mtDNA.** Many mitochondrial diseases are caused by nuclear genes and follow Mendelian rules.
- **Ignoring heteroplasmy.** Testing blood alone can miss a variant that is present at a high level in muscle or other tissues, and the blood level can change with age.
- **Treating the threshold as fixed.** It differs among variants, tissues, individuals, and nuclear backgrounds.
- **Confusing NUMTs with true heteroplasmy.** Nuclear copies of mtDNA fragments can appear as low-level variants in sequencing data.
- **Expecting exact Mendelian ratios.** Random segregation and the bottleneck prevent clean ratios, and sibships may differ greatly.
- **Assuming strict maternal inheritance in all organisms.** Paternal and biparental transmission occur in some plants, bivalves, and other taxa, and paternal leakage in animals is rare and debated.
- **Overlooking the age and environment.** mtDNA deletions accumulate with age, and exposures such as aminoglycosides can reveal latent susceptibility.
- **Assuming absence of recombination everywhere.** Plant and fungal organelle genomes recombine readily, and the lack of recombination in animals is a generalization with debated exceptions.

**Key Points**

- Cytoplasmic inheritance is transmission through organelle genomes (mtDNA, cpDNA) and cytoplasmic symbionts, usually via the egg, and it does not follow meiotic segregation.
- Heteroplasmy, replicative segregation, and the germline bottleneck explain variable expression within families and the lack of fixed ratios.
- The phenotype depends on the mutant fraction relative to a tissue-specific threshold.
- Classic evidence includes *Mirabilis* variegation, yeast petite mutants (2:2 segregational versus non-Mendelian cytoplasmic classes), *poky* in *Neurospora*, and *Chlamydomonas* uniparental chloroplast inheritance.
- CMS in plants combines maternal cytoplasm with nuclear restorer genes and gives 3:1 ratios on a constant cytoplasmic background.
- Human mtDNA diseases (LHON, MELAS, MERRF, NARP/Leigh) show maternal pedigrees. Nuclear-encoded mitochondrial diseases are Mendelian.
- Cytoplasmic inheritance must be distinguished from maternal effect, imprinting, and sex linkage by reciprocal crosses, nuclear marker co-segregation, and organelle sequencing.

**Conclusion**

Cytoplasmic and mitochondrial inheritance shows that genetic information is not confined to the nucleus, and that some traits are transmitted by the cytoplasm of the egg and not by segregating chromosomes. Organelle genomes exist in many copies, mix within cells, and drift in frequency across divisions and generations. This explains maternal pedigrees, reciprocal-cross differences, variable severity of mitochondrial disease, and the lack of classical ratios. Reasoning with heteroplasmy, the threshold effect, and the bottleneck, and testing alternatives such as maternal effect, imprinting, and nuclear mitochondrial genes, allows these patterns to be interpreted correctly in model organisms, crop breeding, and clinical genetics.

**Related Topics**

- Maternal effect genes and the maternal-to-zygotic transition
- Genomic imprinting and parent-of-origin effects
- Mitochondrial replacement therapy and reproductive ethics
- Mitonuclear interactions and hybrid incompatibility
- Endosymbiotic theory and organelle genome evolution
- Mitochondrial disease genetics and nuclear mtDNA maintenance genes
- Cytoplasmic male sterility and hybrid seed production
- *Wolbachia* and cytoplasmic incompatibility as gene drive tools
- Human population genetics using mtDNA haplogroups
- Penetrance, expressivity, and threshold models
## Genomic Imprinting


### Overview

**Genomic imprinting** is an epigenetic phenomenon in which a gene is expressed in a manner that depends on its **parent of origin**. For an imprinted gene, the maternally inherited and paternally inherited copies are not functionally equivalent: one copy is silenced (or strongly repressed) by epigenetic marks established in the germline, while the other copy is expressed. The result is **monoallelic, parent-of-origin-specific expression**, even though both alleles have identical DNA sequence.

Imprinting extends Mendelian genetics because Mendel's framework assumes that an allele behaves the same regardless of which parent transmitted it. Imprinted loci break this assumption: a heterozygous offspring can show different phenotypes depending on whether the mutant allele came from the mother or the father, and reciprocal crosses give different results.

**Key Points**

- Imprinting is a **reversible epigenetic mark**, not a change in DNA sequence. Marks are erased in the germline and reset according to the sex of the parent.
- Imprinted genes are expressed from **only one parental allele** in at least some tissues or developmental stages.
- Imprinting is found in therian mammals (placental mammals and marsupials) and in flowering plants (mainly in endosperm), but is not a feature of all organisms.
- Imprinted genes often cluster in **imprinted domains** controlled by an **imprinting control region (ICR)**, also called a differentially methylated region (DMR).
- Imprinting disorders in humans (for example Prader–Willi, Angelman, and Beckwith–Wiedemann syndromes) arise from deletions, uniparental disomy, imprinting defects, or point mutations at imprinted loci.
- Counts and details below (number of imprinted genes, specific percentages) are approximate and vary by species, tissue, and the study methodology.

### Foundational Definitions

Each term is defined briefly so this section stands alone.

| Term | Definition |
| --- | --- |
| Epigenetic mark | A heritable chemical modification (such as DNA methylation or histone modification) that influences gene expression without changing the DNA sequence |
| DNA methylation | Addition of a methyl group to cytosine, most often at CpG dinucleotides, generally associated with transcriptional repression at promoters |
| Imprinted gene | A gene whose expression depends on whether it was inherited from the mother or the father |
| Maternally expressed gene (MEG) | An imprinted gene expressed from the maternal allele, with the paternal allele silent |
| Paternally expressed gene (PEG) | An imprinted gene expressed from the paternal allele, with the maternal allele silent |
| Imprinting control region (ICR) / DMR | A region whose methylation differs between parental alleles and that controls the imprinting of a domain |
| Germline DMR (gDMR) | A DMR whose methylation is set in the germline and survives fertilization and reprogramming |
| Secondary (somatic) DMR | A DMR whose methylation difference arises after fertilization, dependent on the gDMR |
| Uniparental disomy (UPD) | Inheritance of both copies of a chromosome (or region) from one parent |
| Imprint erasure | Removal of parental imprints in primordial germ cells |
| Imprint establishment | Setting of sex-specific imprints during gametogenesis |
| Imprint maintenance | Preservation of imprints through DNA replication and the embryonic reprogramming wave after fertilization |
| Loss of imprinting (LOI) | Abnormal expression of the normally silent allele, or loss of the normally expressed allele |
| Non-coding RNA (ncRNA) | An RNA that is not translated to protein and can regulate gene expression |

### Parent-of-Origin Effects Versus Mendelian Expectations

#### Reciprocal Cross Test

In a classic Mendelian cross, reciprocal crosses (mother with genotype X × father with genotype Y, versus the reverse) give identical offspring phenotypes for an autosomal gene. At an imprinted locus, they do not.

Consider an autosomal imprinted gene where the **paternal allele is expressed** and the maternal allele is silent. Let $m$ be a loss-of-function allele and $+$ the wild-type allele.

| Cross (Mother × Father) | Offspring Genotype | Expressed Allele | Phenotype |
| --- | --- | --- | --- |
| $+/+$ × $m/m$ | $+/m$ (mat +, pat $m$) | Paternal $m$ | Mutant phenotype |
| $m/m$ × $+/+$ | $+/m$ (mat $m$, pat +) | Paternal $+$ | Wild type |

The offspring genotypes are identical ($+/m$), yet the phenotypes differ. This is the hallmark of imprinting, and it is a violation of the assumption that heterozygotes are phenotypically equivalent.

#### Inheritance Patterns in Pedigrees

- A condition caused by a mutation in a **paternally expressed** imprinted gene shows phenotypes only when the mutation is inherited from the **father**.
- A condition caused by a mutation in a **maternally expressed** imprinted gene shows phenotypes only when the mutation is inherited from the **mother**.
- The mutation can pass silently through a carrier of the opposite sex, creating an **apparent skipped generation** or sex-biased transmission even though the allele segregates in a Mendelian way.

```mermaid
flowchart TD
    A["Grandfather: carries mutation on his allele"] --> B["Father: inherits mutation, but his own copy is silenced in a maternally expressed gene, so unaffected"]
    B --> C["Child inherits mutation from father"]
    C --> D["Child's paternal allele is silent and maternal allele is expressed and normal, so unaffected"]
    E["Grandmother: carries mutation"] --> F["Mother: inherits mutation on maternal-side allele"]
    F --> G["Child inherits mutation from mother"]
    G --> H["Child expresses only the maternal allele, which is mutant, so affected"]
```

**Interpretation:** for a maternally expressed gene, only mutations passed through the mother produce disease. A male carrier is unaffected and his children are unaffected at that locus, but his daughters transmit the mutation to the next generation, where it can manifest.

### Mechanisms of Imprinting

#### The Imprinting Life Cycle

Imprints follow a cycle that spans a generation.

```mermaid
flowchart TD
    A["Zygote: parental imprints present"] --> B["Genome-wide demethylation in preimplantation embryo"]
    B --> C["Imprinted DMRs protected from demethylation"]
    C --> D["Somatic tissues: imprints maintained through cell divisions"]
    C --> E["Primordial germ cells: imprints erased"]
    E --> F{"Sex of the individual"}
    F -->|"Male"| G["Paternal imprints established in prospermatogonia"]
    F -->|"Female"| H["Maternal imprints established in growing oocytes"]
    G --> I["Sperm carries paternal imprint"]
    H --> J["Egg carries maternal imprint"]
    I --> A
    J --> A
```

1. **Erasure.** In primordial germ cells (PGCs), the existing parental imprints are removed so that the new germline carries no memory of the individual's own parental origin of each allele.
2. **Establishment.** Imprints are set at different times in male and female gametogenesis. In males, paternal imprints are laid down in fetal prospermatogonia. In females, maternal imprints are laid down in growing oocytes, after birth in mice.
3. **Maintenance.** After fertilization, most DNA methylation is erased in the preimplantation embryo, but imprinted DMRs are protected. Factors such as ZFP57 and its cofactor KAP1 (TRIM28) and the maintenance methyltransferase DNMT1 (with its partner UHRF1) help preserve methylation at these sites.
4. **Reading.** Chromatin readers and insulators interpret the imprint to regulate gene expression.

#### Molecular Machinery

| Component | Role |
| --- | --- |
| DNMT3A and DNMT3L | De novo DNA methyltransferase and its regulatory cofactor, important for establishing germline imprints |
| DNMT1 and UHRF1 | Maintenance methylation after DNA replication |
| ZFP57 / ZNF445 and TRIM28 (KAP1) | Recognize methylated imprinting control regions and protect them from demethylation |
| TET enzymes | Oxidize 5-methylcytosine and contribute to demethylation during reprogramming |
| Histone modifications | Active and repressive marks, such as H3K4me3 and H3K9me3 or H3K27me3, differ between parental alleles |
| CTCF | An insulator protein that binds unmethylated ICRs and blocks enhancer–promoter contact |
| Long non-coding RNAs | Silence genes in cis, for example *Kcnq1ot1*, *Airn*, and *Nespas* |

[Specific protein roles and compensation among factors vary between species and tissues, and some details remain under study.]

#### Two Major Regulatory Models

**1. Insulator model (example: *H19*/*IGF2*)**

- The ICR lies between *Igf2* and *H19*. On the **maternal** allele it is unmethylated, so CTCF binds and blocks the enhancers downstream of *H19* from activating *Igf2*. Enhancers instead activate *H19*, so *H19* is expressed from the maternal allele and *Igf2* is silent.
- On the **paternal** allele the ICR is methylated, CTCF cannot bind, and the enhancers activate *Igf2*. *H19* is silenced by methylation, so *Igf2* is expressed from the paternal allele.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>H19 and IGF2 Insulator Model (svg_diagram)</title>
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">H19 / IGF2 Insulator Model (svg_diagram)</text>

<text x="30" y="70" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Maternal allele</text>

<line x1="40" y1="110" x2="660" y2="110" stroke="`#333333`" stroke-width="3" />

<rect x="90" y="92" width="80" height="36" fill="`#1f77b4`" />

<text x="130" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">IGF2</text>

<rect x="280" y="92" width="80" height="36" fill="`#e8710a`" stroke="`#111111`" stroke-width="2" />

<text x="320" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">ICR (unmeth.)</text>

<rect x="420" y="92" width="70" height="36" fill="`#2e8b57`" />

<text x="455" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">H19</text>

<rect x="560" y="92" width="80" height="36" fill="`#9467bd`" />

<text x="600" y="115" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">Enhancers</text>

<text x="320" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">CTCF bound (insulator)</text>

<text x="130" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#8a1c1c`">IGF2 OFF</text>

<text x="455" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1b6b3a`">H19 ON</text>

<path d="M 600 90 Q 530 55 455 90" fill="none" stroke="`#9467bd`" stroke-width="2" marker-end="url(#arrow)" />

<text x="30" y="215" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#111111`">Paternal allele</text>

<line x1="40" y1="255" x2="660" y2="255" stroke="`#333333`" stroke-width="3" />

<rect x="90" y="237" width="80" height="36" fill="`#1f77b4`" />

<text x="130" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">IGF2</text>

<rect x="280" y="237" width="80" height="36" fill="`#555555`" />

<text x="320" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">ICR (meth.)</text>

<rect x="420" y="237" width="70" height="36" fill="`#bbbbbb`" />

<text x="455" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#111111`">H19</text>

<rect x="560" y="237" width="80" height="36" fill="`#9467bd`" />

<text x="600" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#ffffff`">Enhancers</text>

<text x="320" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#111111`">No CTCF binding</text>

<text x="130" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#1b6b3a`">IGF2 ON</text>

<text x="455" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#8a1c1c`">H19 OFF</text>

<path d="M 600 235 Q 380 175 130 235" fill="none" stroke="`#9467bd`" stroke-width="2" />

<text x="350" y="335" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Methylation of the paternal ICR prevents CTCF binding and lets enhancers reach IGF2.</text>

</svg>

**2. Long non-coding RNA model (examples: *Kcnq1ot1*, *Airn*)**

- The ICR contains the promoter of a long non-coding RNA. On the allele where the ICR is **unmethylated**, the lncRNA is transcribed and silences neighboring protein-coding genes in cis (through chromatin modification, transcriptional interference, or both).
- On the other allele the ICR is methylated, the lncRNA is not expressed, and the neighboring genes can be expressed.
- Example: at the mouse *Igf2r* locus, the paternal allele expresses the antisense lncRNA *Airn*, which silences *Igf2r*, *Slc22a2*, and *Slc22a3* in cis, leaving them expressed only from the maternal allele.

#### Coordination Within Imprinted Clusters

Imprinted genes occur in clusters, often with both maternally and paternally expressed genes plus one or more non-coding RNAs. Typical clusters include:

| Cluster (human / mouse) | Chromosome (human) | Notable Genes | ICR Methylated On |
| --- | --- | --- | --- |
| *IGF2* / *H19* | 11p15.5 (domain 1) | *IGF2* (paternal), *H19* (maternal) | Paternal allele |
| *KCNQ1* / *CDKN1C* | 11p15.5 (domain 2) | *CDKN1C* (maternal), *KCNQ1OT1* (paternal) | Maternal allele |
| *SNRPN* / *UBE3A* | 15q11–q13 | *SNRPN*, *NDN*, *MAGEL2* (paternal), *UBE3A* (maternal, neuron-specific) | Maternal allele (at the *SNRPN* region) |
| *DLK1* / *MEG3* | 14q32 | *DLK1*, *RTL1* (paternal), *MEG3* (maternal) | Paternal allele (IG-DMR) |
| *GNAS* complex | 20q13 | *GNAS* (tissue-specific), *NESP55* (maternal), *XL*α*s* (paternal) | Multiple DMRs |

[Domain boundaries and the exact allele-specific details can vary by tissue and species.]

### Discovery and Experimental Evidence

| Experiment or Observation | Finding |
| --- | --- |
| Pronuclear transplantation in mice (McGrath and Solter, 1984; Surani and colleagues, 1984) | Embryos with two maternal pronuclei (gynogenetic) or two paternal pronuclei (androgenetic) fail to develop to term, showing that both parental genomes are required |
| Phenotypes of gynogenetic versus androgenetic embryos | Gynogenetic embryos develop embryonic tissue with poor placental and extraembryonic growth. Androgenetic embryos show poorly developed embryos and relatively greater extraembryonic tissue |
| Mouse translocation studies (Cattanach and colleagues) | Uniparental disomy of specific chromosomal regions gave distinct phenotypes depending on the parent of origin, mapping imprinted regions |
| Targeted mutations of *Igf2*, *Igf2r*, and *H19* (1990s) | Parent-of-origin-dependent phenotypes confirmed imprinted expression of specific genes |
| Human parthenogenetic and androgenetic tumors | Ovarian teratomas (maternal genome only) and complete hydatidiform moles (paternal genome only) show abnormal development, consistent with imprinting in humans |

**Interpretation:** embryos need contributions from both a mother and a father. Maternal genomes favor embryonic development, while paternal genomes favor placental and extraembryonic development.

### Evolutionary Explanations

Why would natural selection favor silencing one allele and expose recessive mutations to selection? Several hypotheses are proposed.

| Hypothesis | Core Idea | Strengths and Limits |
| --- | --- | --- |
| Parental conflict (kinship) hypothesis (Haig) | Paternal alleles favor greater maternal investment in offspring, while maternal alleles favor restraint to conserve resources for other offspring | Explains why paternally expressed genes often promote growth and maternally expressed genes often restrict it. Does not explain every imprinted gene |
| Maternal–offspring coadaptation | Imprinting evolves because of coordinated interactions between maternal and offspring traits | Supported by some modeling and for some genes |
| Protection against parthenogenesis | Imprinting prevents development from a single parent's genome | Historically proposed, but widely considered insufficient on its own |
| Host defense against foreign DNA | Silencing mechanisms originally evolved to silence transposons and other invading sequences | Some imprinting machinery overlaps with transposon silencing |

[These are hypotheses. No single explanation accounts for all imprinted genes, and the relative importance of each remains debated.]

**Example consistent with the conflict hypothesis:** *Igf2* is paternally expressed and promotes fetal growth, while *Igf2r* is maternally expressed and encodes a receptor that helps clear IGF2, restricting growth.

### Imprinted Genes and Functions

Imprinted genes are disproportionately involved in:

- **Fetal and placental growth** (for example *IGF2*, *CDKN1C*, *PEG3*, *PEG10*)
- **Nutrient transfer and metabolism**
- **Neurodevelopment and behavior** (for example *UBE3A*, *MAGEL2*, *NDN*)
- **Postnatal feeding and energy balance**

Estimates of imprinted genes in mammals typically range from roughly one hundred to a few hundred, depending on the species and the stringency of the criteria. Many imprinted genes show tissue-specific or developmental stage-specific imprinting. For example, *UBE3A* is imprinted in neurons (maternal expression) but biallelic in many other tissues.

### Imprinting Disorders in Humans

#### Summary Table

| Disorder | Region | Typical Cause | Key Features |
| --- | --- | --- | --- |
| Prader–Willi syndrome (PWS) | 15q11–q13 | Loss of paternal expression: paternal deletion (about 60–70%), maternal UPD15 (about 25–30%), imprinting defect (a few percent) | Neonatal hypotonia, feeding difficulty in infancy, later hyperphagia and obesity, developmental delay, hypogonadism |
| Angelman syndrome (AS) | 15q11–q13 | Loss of maternal *UBE3A* expression: maternal deletion (about 70%), paternal UPD15, imprinting defect, or *UBE3A* mutation | Severe developmental delay, absent speech, ataxia, seizures, happy demeanor |
| Beckwith–Wiedemann syndrome (BWS) | 11p15.5 | Loss of methylation at the *KCNQ1OT1* ICR (common), gain of methylation at *H19*/*IGF2* ICR, paternal UPD11p15, *CDKN1C* mutations | Overgrowth, macroglossia, abdominal wall defects, embryonal tumor predisposition |
| Silver–Russell syndrome (SRS) | 11p15.5, chromosome 7 | Loss of methylation at the *H19*/*IGF2* ICR, maternal UPD7 | Intrauterine and postnatal growth restriction, characteristic facial features |
| Transient neonatal diabetes mellitus (TNDM) | 6q24 | Paternal overexpression of *PLAGL1* and *HYMAI* (paternal UPD6, paternal duplication, or loss of methylation) | Neonatal diabetes that remits, then may recur |
| Temple syndrome | 14q32 | Maternal UPD14 or paternal deletion | Growth restriction, hypotonia, early puberty |
| Kagami–Ogata syndrome | 14q32 | Paternal UPD14 or maternal deletion | Polyhydramnios, thoracic abnormalities, developmental delay |
| Pseudohypoparathyroidism type 1B | 20q13 (*GNAS*) | Loss of methylation at *GNAS* DMRs | Hormone resistance (PTH), often with minimal other features |
| Albright hereditary osteodystrophy / pseudohypoparathyroidism 1A | 20q13 (*GNAS*) | Maternally inherited *GNAS* loss-of-function mutations | Short stature, round face, brachydactyly, hormone resistance |

**Note:** Percentages are approximate and vary among studies and cohorts. Clinical presentations vary and these descriptions are not diagnostic criteria.

#### Prader–Willi and Angelman Syndromes: A Worked Contrast

Both syndromes map to 15q11–q13 and often involve the **same deletion**, yet produce **different disorders**, depending on the parent from whom the deletion was inherited.

| Parental Origin of Abnormality | Resulting Disorder | Gene Mainly Responsible |
| --- | --- | --- |
| Deletion on paternal chromosome 15 | Prader–Willi | Loss of paternally expressed genes (for example *SNORD116* cluster, *MAGEL2*, *NDN*, *SNRPN*) |
| Deletion on maternal chromosome 15 | Angelman | Loss of maternally expressed *UBE3A* (in neurons) |
| Maternal UPD15 (two maternal copies, no paternal) | Prader–Willi | No paternally expressed genes |
| Paternal UPD15 (two paternal copies, no maternal) | Angelman | No maternal *UBE3A* |

In neurons, the paternal allele of *UBE3A* is silenced by a long antisense transcript (*UBE3A-ATS*), which is itself transcribed only from the paternal allele. This mechanism has motivated therapeutic strategies (such as antisense oligonucleotides) to reactivate the silent paternal *UBE3A* in Angelman syndrome. [Clinical development of these approaches is ongoing, and outcomes should be checked against current trial data.]

#### Mechanisms Producing Imprinting Disorders

```mermaid
flowchart TD
    A["Imprinting disorder"] --> B["Deletion or duplication of an imprinted region"]
    A --> C["Uniparental disomy (UPD)"]
    A --> D["Imprinting defect (epimutation)"]
    A --> E["Point mutation in an imprinted gene"]
    C --> C1["Trisomy rescue"]
    C --> C2["Monosomy rescue"]
    C --> C3["Gamete complementation"]
    C --> C4["Post-fertilization mitotic error"]
    D --> D1["Primary epimutation: no DNA sequence change"]
    D --> D2["Secondary epimutation: cis or trans genetic cause"]
```

- **Deletions and duplications** remove or add a dosage-sensitive imprinted gene.
- **Uniparental disomy** gives two copies from one parent and none from the other. Common routes are trisomy rescue (loss of one chromosome from a trisomic zygote) and monosomy rescue (duplication of the single chromosome in a monosomic zygote).
- **Imprinting defects (epimutations)** are errors in establishment or maintenance of methylation. Some are linked to maternal-effect genes such as *NLRP7* (recurrent hydatidiform moles) and *ZFP57* (transient neonatal diabetes with multi-locus imprinting disturbance), and a proportion of patients show **multi-locus imprinting disturbance**.
- **Point mutations** in an imprinted gene (such as *CDKN1C* in BWS or *UBE3A* in Angelman syndrome) produce disease depending on the parental origin of the mutant allele.

### Imprinting in Other Contexts

#### Imprinting and Cancer

Loss of imprinting at *IGF2* leads to biallelic expression and increased growth signaling. This is observed in several tumors, including Wilms tumor, colorectal cancer, and other cancers. LOI at imprinted loci is also reported in some tumors as an early or common epigenetic alteration [association; causal role varies by tumor type].

#### Imprinting and Assisted Reproductive Technologies

Some studies report a modestly increased incidence of imprinting disorders such as Beckwith–Wiedemann and Angelman syndromes among children conceived with assisted reproductive technologies. Absolute risk remains low, and it is difficult to separate effects of the technology from underlying infertility [association; causality is debated].

#### Imprinting in Plants

In flowering plants, imprinting occurs mainly in the **endosperm**, a triploid nutritive tissue with two maternal genomes and one paternal genome. Examples include *MEDEA* (*MEA*) and *FWA* in *Arabidopsis*, and *FIS2*. Imprinting in plants relies on DNA demethylation in the central cell by DEMETER (DME) glycosylase and on Polycomb repressive complexes. Plant imprinting also has parallels with the parental-conflict theory.

#### Imprinting Versus Related Phenomena

| Phenomenon | Key Difference From Imprinting |
| --- | --- |
| X-chromosome inactivation | In females, one X chromosome is silenced. In mouse extraembryonic tissues the silenced X is always paternal (imprinted). In embryonic tissues and in human X-inactivation it is random, so it is not imprinting in the strict sense |
| Allelic exclusion | Monoallelic expression chosen stochastically (for example immunoglobulin genes), not by parent of origin |
| Random monoallelic expression | Allele-specific expression in a clonal, stochastic pattern |
| Maternal effect | Offspring phenotype is determined by the mother's genotype through products deposited in the egg, not by an epigenetic mark on the offspring's alleles |
| Cytoplasmic (organelle) inheritance | Inheritance of mitochondrial or plastid genomes, usually maternal, not epigenetic silencing of nuclear alleles |
| Mosaicism | Different genotypes in different cells, not parent-of-origin gene silencing |

### Detecting and Analyzing Imprinting

| Method | Principle | Use |
| --- | --- | --- |
| Allele-specific expression (RNA-seq or pyrosequencing at an SNP) | Use heterozygous SNPs to count transcripts from each parental allele | Identify monoallelic expression and parent-of-origin bias |
| Reciprocal crosses between genetically distinct strains | Distinguish maternal and paternal alleles by strain-specific SNPs | Standard discovery approach in mice |
| Bisulfite sequencing, methylation arrays | Convert unmethylated cytosines to uracil to read methylation at single-base resolution | Detect DMRs and imprinting defects |
| Methylation-specific MLPA (MS-MLPA) | Quantifies copy number and methylation at selected loci | Clinical diagnosis of PWS, AS, BWS, and others |
| Microsatellite or SNP genotyping of trios | Compare the child's alleles with both parents' alleles | Detect uniparental disomy |
| Chromatin immunoprecipitation (ChIP) | Map allele-specific histone marks and factor binding | Study the mechanism of regulation |
| Knockout or conditional alleles with parental transmission | Transmit the mutant allele through the mother or the father separately | Test the parent-of-origin effect of a gene |

#### Workflow for Testing Imprinting at a Candidate Gene

```mermaid
flowchart TD
    A["Candidate gene with parent-of-origin phenotype"] --> B["Perform reciprocal crosses between strains with informative SNPs"]
    B --> C["Measure allele-specific expression in the tissue of interest"]
    C --> D{"Monoallelic and parent-specific?"}
    D -->|"Yes"| E["Map DMRs by bisulfite sequencing"]
    D -->|"No"| F["Consider non-imprinted allelic bias or technical artifacts"]
    E --> G["Check methylation in gametes and early embryo for germline origin"]
    G --> H["Test requirements: knock out DNMT3L, ZFP57, or the ICR"]
    H --> I["Confirm by phenotype after transmission through each parent"]
```

#### Computing Allelic Bias from Read Counts

The following code tests whether the expression ratio at a heterozygous SNP deviates from the 50:50 expected for a non-imprinted gene.

**Code Example**

```python
from scipy.stats import binomtest

def allelic_bias(maternal_reads, paternal_reads):
    n = maternal_reads + paternal_reads
    frac_mat = maternal_reads / n
    # Two-sided exact binomial test against 50:50 expression
    p = binomtest(maternal_reads, n, 0.5).pvalue
    return frac_mat, p

genes = {
    "H19-like (maternal expressed)": (480, 12),
    "IGF2-like (paternal expressed)": (15, 410),
    "Biallelic gene": (205, 195),
}

for name, (mat, pat) in genes.items():
    frac, p = allelic_bias(mat, pat)
    print(f"{name:32s} maternal fraction = {frac:.3f}, p = {p:.2e}")
```

**Output**



```
H19-like (maternal expressed)    maternal fraction = 0.976, p = 1.27e-130
IGF2-like (paternal expressed)   maternal fraction = 0.035, p = 3.57e-102
Biallelic gene                   maternal fraction = 0.512, p = 6.71e-01
```

**Interpretation:** strongly skewed fractions with very small p-values indicate parent-of-origin-specific expression. A single-SNP test is not enough on its own, since strain-specific regulatory variants, mapping bias, and sampling noise can create allelic imbalance. Reciprocal crosses and replication across several SNPs are used to confirm imprinting. The p-values shown are illustrative and exact printed values can differ with software versions.

### Quantitative Aspects

#### Expected Outcomes for an Imprinted Locus

For an autosomal locus with a **paternally expressed** gene, let $q$ be the frequency of a null allele. Offspring phenotype depends on the paternally inherited allele only, so:

$$\Pr(\text{mutant phenotype}) = \Pr(\text{paternal allele is null})$$

For a mating between a heterozygous male ($+/m$) and a wild-type female ($+/+$):

$$\Pr(\text{affected child}) = \frac{1}{2}$$

For the reciprocal mating (heterozygous female × wild-type male):

$$\Pr(\text{affected child}) = 0$$

The reciprocal outcomes differ even though both parents are heterozygous and the offspring genotype frequencies are identical.

#### Heterozygous Carrier Cross

For two heterozygous parents ($+/m \times +/m$) and a paternally expressed gene, the paternal allele passes as $m$ with probability $\tfrac{1}{2}$:

$$\Pr(\text{affected}) = \frac{1}{2}$$

This differs from the Mendelian recessive expectation of $\tfrac{1}{4}$ and from the dominant expectation of $\tfrac{3}{4}$. The imprinted locus behaves like a **haploid expression** system in which only the parent-specific copy matters.

#### Risk of a Disorder From Uniparental Disomy

For maternal UPD of a chromosome carrying a paternally expressed gene, there is **no** functional paternal allele, so the phenotype resembles a complete loss of the gene. This can occur even when neither parent carries a pathogenic variant.

#### Recurrence Risk Considerations

Recurrence risk depends on the cause:

| Cause | Typical Recurrence Risk |
| --- | --- |
| De novo deletion on the relevant allele | Low (population-level risk only), unless a parent has germline mosaicism |
| Sporadic UPD | Low |
| Imprinting defect without a sequence change | Low, though maternal-effect gene mutations may carry higher risk |
| Inherited deletion or mutation of the ICR or imprinted gene | Up to 50% if transmitted by the parent of the relevant sex, and 0% if transmitted by the other parent |
| Balanced translocation in a parent | Variable, depending on segregation |

[Recurrence risks are general estimates and should be assessed by clinical genetics services for individual families.]

### Model Systems and Tools

| System | Use |
| --- | --- |
| Mouse | Primary model for imprinting. Reciprocal crosses, knockouts, and conditional alleles. Includes interspecific crosses (for example *Mus musculus* × *Mus spretus*) to provide many SNPs |
| Human cells and tissues | Methylation arrays and allele-specific analysis in patients, placentas, and stem cells. Important for studying imprinting stability in pluripotent cells |
| *Arabidopsis*, maize | Plant endosperm imprinting |
| Marsupials (for example opossum, wallaby) | Evolution of imprinting in therian mammals |
| Monotremes (platypus, echidna) | Comparison group lacking widely documented imprinting, supporting the origin of imprinting in the therian lineage [interpretation based on limited data] |

### Common Pitfalls

- **Assuming heterozygotes are equivalent.** At an imprinted locus, $+/m$ from the mother and $+/m$ from the father can have different phenotypes.
- **Confusing imprinting with maternal effect.** A maternal effect depends on the mother's genotype, while imprinting depends on the parental origin of the offspring's own allele.
- **Confusing imprinting with X inactivation.** Random X inactivation is not parent-of-origin specific in most tissues.
- **Assuming imprinting is the same in all tissues.** Imprinting can be tissue-specific, isoform-specific, or developmental stage-specific (for example *UBE3A* in neurons).
- **Treating a skipped generation as non-Mendelian.** The allele segregates normally. Its phenotypic effect depends on parent of origin.
- **Overlooking UPD.** Parent-of-origin disorders can occur without any sequence variant in the parents.
- **Interpreting allelic imbalance as imprinting without controls.** Cis-regulatory variants, mapping bias, and low read counts can mimic parent-of-origin bias.
- **Assuming imprints never change.** They are stable through somatic divisions but are reset every generation, and they can be altered by the environment, by technology, or by disease [extent of environmental influence is an active research area].
- **Generalizing mouse findings.** Some genes are imprinted in mice but not in humans, and the reverse also occurs.

**Key Points**

- Imprinted genes are expressed from only one parental allele, and the choice depends on the sex of the parent who transmitted the allele.
- Imprints are erased in primordial germ cells, re-established according to the sex of the individual, and maintained after fertilization through protected DMRs.
- ICRs control imprinted clusters through insulator mechanisms (for example CTCF at *H19*/*IGF2*) or through long non-coding RNAs (for example *KCNQ1OT1*, *Airn*, *UBE3A-ATS*).
- Reciprocal crosses give different phenotypes at imprinted loci, and Mendelian ratios must be reinterpreted using parent of origin.
- Imprinting disorders include Prader–Willi, Angelman, Beckwith–Wiedemann, and Silver–Russell syndromes, arising from deletions, UPD, epimutations, or point mutations.
- The parental-conflict hypothesis is the most widely discussed evolutionary explanation, though it is not universal.
- Detection relies on allele-specific expression analysis, methylation profiling, and UPD testing.

**Conclusion**

Genomic imprinting shows that the two copies of an autosomal gene can differ functionally because of the sex of the parent who transmitted them, even though the DNA sequences are identical. By linking germline-established epigenetic marks, cluster-level regulatory mechanisms, and parent-of-origin-dependent phenotypes, imprinting explains reciprocal-cross differences, unusual pedigrees, and a distinct class of human developmental disorders. Understanding the imprinting life cycle (erasure, establishment, maintenance) and the diagnostic logic (reciprocal crosses, allele-specific expression, methylation analysis, and UPD testing) is essential for interpreting inheritance patterns that fall outside classical Mendelian predictions.

**Related Topics**

- Epigenetics: DNA methylation, histone modification, and chromatin states
- X-chromosome inactivation and dosage compensation
- Maternal-effect genes and cytoplasmic inheritance
- Uniparental disomy and chromosomal nondisjunction
- Penetrance, expressivity, and anticipation
- Parental-conflict theory and the evolution of imprinting
- Trinucleotide repeat expansion and anticipation
- Non-coding RNAs in gene regulation
- Epigenetic reprogramming in germ cells and early embryos
- Assisted reproduction, epigenetic risk, and genetic counseling
- Imprinting in plant endosperm
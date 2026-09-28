## Genomic Imprinting


### Overview

Classical Mendelian genetics assumes that the two alleles of an autosomal gene are functionally equivalent regardless of which parent contributed them: a heterozygote $Aa$ behaves the same whether $A$ came from the mother or the father. **Genomic imprinting** is a notable exception. It is an epigenetic phenomenon in which a subset of genes is expressed in a **parent-of-origin-dependent** manner. For an imprinted gene, only one of the two parental alleles is normally transcribed, while the other is epigenetically silenced. The DNA sequence of the two alleles is identical; what differs is the epigenetic mark placed on each allele during gametogenesis (the "imprint").

Imprinting therefore violates the assumption of **reciprocal equivalence** of Mendelian crosses: reciprocal crosses (male $A \times$ female $a$ versus female $A \times$ male $a$) can give different offspring phenotypes even though the offspring genotypes are identical.

**Key Points**

- Imprinted genes show **monoallelic, parent-of-origin-specific expression**.
- The imprint is an epigenetic mark (chiefly DNA methylation, with associated histone modifications and non-coding RNAs) established in the parental germline and maintained in somatic cells of the offspring.
- Imprints are **erased** in primordial germ cells and **re-established** according to the sex of the individual, so an allele's imprinted state depends on the parent it passes through in the current generation, not on its ancestral origin.
- Imprinting is best characterized in placental mammals (including humans and mice) and in flowering plants (endosperm); it is not established in the same way in all animals.
- In humans, approximately 100 to 200 imprinted genes have been reported, with the exact number depending on the criteria and tissues examined [Inference: catalogs continue to change as new tissues and methods are analyzed].
- Imprinting disorders (e.g., Prader-Willi, Angelman, and Beckwith-Wiedemann syndromes) illustrate the clinical consequences of disrupting the normal pattern.

```mermaid
flowchart TD
    A["Gene with two identical DNA alleles"] --> B{"Imprinted locus?"}
    B -->|"No (typical Mendelian gene)"| C["Both alleles expressible; parent of origin irrelevant"]
    B -->|"Yes"| D{"Which parent's allele is silenced?"}
    D -->|"Maternal allele silenced"| E["Paternally expressed gene (PEG)"]
    D -->|"Paternal allele silenced"| F["Maternally expressed gene (MEG)"]
    E --> G["Phenotype depends on parent of origin of the active allele"]
    F --> G
```

---

### Historical Background and Key Experiments

#### Pronuclear Transplantation in Mice (1984)

In the 1980s, groups led by Azim Surani and by Davor Solter and colleagues used micromanipulation to construct mouse embryos with unusual parental genome contributions.

- **Gynogenetic embryos** (two maternal genomes, no paternal genome): developed poorly in the extraembryonic (placental) lineage, giving small embryos with relatively better embryonic tissue development and underdeveloped trophoblast.
- **Androgenetic embryos** (two paternal genomes, no maternal genome): showed the reverse, with relatively overgrown placental tissue and poor embryonic development.
- Neither type of uniparental diploid embryo developed to term, even though each contained a full diploid genome.

The conclusion was that maternal and paternal genomes are **functionally non-equivalent** and that both are required for normal mammalian development.

#### Uniparental Disomy and Human Disease

- **Hydatidiform moles** (complete moles are typically androgenetic and show trophoblast overgrowth) and **ovarian teratomas** (typically of maternal origin and containing differentiated embryonic tissues without placental tissue) parallel the mouse findings.
- Prader-Willi syndrome (PWS) and Angelman syndrome (AS) were found to arise from deletions of the same chromosomal region 15q11-q13, with the parental origin of the deletion determining which syndrome occurs. This provided a striking human demonstration of imprinting.

#### Identification of the First Imprinted Genes (early 1990s)

- ***Igf2*** (paternally expressed), ***Igf2r*** (maternally expressed), and ***H19*** (maternally expressed noncoding RNA) were among the first imprinted genes identified in mice. Disruption experiments in mice showed parent-of-origin-specific phenotypes: paternal inheritance of an *Igf2* null allele caused growth deficiency, whereas maternal inheritance of the same allele gave normal-sized mice.

---

### The Imprinting Cycle

Imprinting is dynamic across generations. Imprints must be **erased** and **reset** so that each individual transmits gametes carrying imprints appropriate to their own sex.

1. **Somatic maintenance**: in the somatic cells of an individual, the imprint is maintained through cell divisions. Maintenance DNA methyltransferase activity (DNMT1 with UHRF1) preserves methylation of imprinted regions during DNA replication, and specific factors (e.g., ZFP57 and TRIM28/KAP1 complexes) protect imprinted regions from genome-wide demethylation in the early embryo.
2. **Erasure in primordial germ cells (PGCs)**: as PGCs migrate to the gonadal ridge, genome-wide epigenetic reprogramming removes the parental imprints, including DNA methylation at imprinted regions. After erasure, all imprinted loci are epigenetically equivalent in the germ cells of both sexes.
3. **Establishment in the germline**: new imprints are laid down according to the sex of the individual.
   - In the **male germline**, imprints are established during fetal development (prospermatogonia), largely through de novo DNA methyltransferase activity (DNMT3A with the catalytically inactive cofactor DNMT3L, and other factors).
   - In the **female germline**, imprints are established postnatally during oocyte growth, again by DNMT3A and DNMT3L, with transcription through the imprinted regions playing a major role in many maternal imprints.
4. **Fertilization and preimplantation**: after fertilization, most of the genome undergoes waves of demethylation and remethylation, but imprinted regions retain their gamete-derived marks.
5. **Transmission**: the individual passes to offspring the imprint corresponding to their own sex, regardless of the imprint state inherited.

```mermaid
flowchart LR
    Z["Zygote: maternal imprint + paternal imprint"] --> S["Somatic cells maintain imprints"]
    Z --> PGC["Primordial germ cells"]
    PGC --> ER["Genome-wide erasure of parental imprints"]
    ER --> SEX{"Sex of the individual"}
    SEX -->|"Male"| M["Paternal imprints established (prospermatogonia)"]
    SEX -->|"Female"| F["Maternal imprints established (growing oocytes)"]
    M --> SP["Sperm carry paternal imprint"]
    F --> OO["Oocytes carry maternal imprint"]
    SP --> Z2["Next generation zygote"]
    OO --> Z2
```

**Example**

Consider an imprinted gene expressed only from the paternal allele. A woman inherited this allele from her father (active in his cells) and the other allele from her mother.

**Output**

In the woman's germline, the imprints are erased and then reset to the maternal pattern. Every oocyte she produces carries the allele in a silenced (maternal) state, regardless of whether that particular allele originally came from her father or mother. Her offspring will therefore express only the allele contributed by the father, illustrating that imprinting follows the sex of the transmitting parent in the current generation, not the ancestral origin.

---

### Molecular Mechanisms

#### DNA Methylation and Differentially Methylated Regions (DMRs)

Imprinting is most closely tied to **cytosine methylation at CpG dinucleotides**. **Differentially methylated regions (DMRs)** are genomic segments where the methylation status differs between the maternal and paternal alleles.

- **Germline DMRs (gDMRs)**, also called **imprinting control regions (ICRs)** or imprinting control elements, are methylated on one parental allele in the gametes, and this methylation persists after fertilization. They are the primary imprint that controls neighboring genes.
- **Somatic (secondary) DMRs** arise after fertilization as a consequence of the primary imprint and are often tissue-specific.

Approximately two dozen germline DMRs have been identified in mice and humans, with most being maternally methylated and a smaller number being paternally methylated [Inference: exact counts depend on the detection method and the tissues analyzed].

#### Imprinted Clusters and Insulator Models

Imprinted genes are commonly found in **clusters** of a few to many genes across regions extending from tens of kilobases to over a megabase. Each cluster is usually governed by one or more ICRs.

**The *H19/IGF2* locus (chromosome 11p15.5 in humans; mouse distal chromosome 7)**

- The paternally expressed ***IGF2*** and the maternally expressed noncoding RNA ***H19*** lie near each other and share downstream enhancers.
- The ICR (also called the H19 DMR or IC1) lies between them and is **methylated on the paternal allele**.
- **Maternal allele (ICR unmethylated)**: the ICR binds the insulator protein **CTCF**, which blocks the enhancers from reaching the *IGF2* promoter. The enhancers instead activate *H19*. Result: *H19* is expressed and *IGF2* is silent.
- **Paternal allele (ICR methylated)**: CTCF cannot bind the methylated ICR, so the insulator is inactive. The enhancers can activate *IGF2*, and *H19* is silenced by methylation spreading. Result: *IGF2* is expressed and *H19* is silent.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" font-family="sans-serif" font-size="12">
<text x="340" y="24" text-anchor="middle" font-size="15" font-weight="bold">Insulator Model at the H19/IGF2 Locus (svg_diagram)</text>

<text x="20" y="62" font-weight="bold" fill="`#cc0000`">Maternal allele</text>

<line x1="40" y1="100" x2="640" y2="100" stroke="#333" stroke-width="2" />

<rect x="80" y="86" width="60" height="28" fill="`#f9cb9c`" stroke="`#b45f06`" />

<text x="110" y="104" text-anchor="middle">IGF2</text>

<rect x="240" y="86" width="60" height="28" fill="`#ffffff`" stroke="`#3d85c6`" stroke-width="2" />

<text x="270" y="104" text-anchor="middle" fill="`#3d85c6`">ICR</text>

<text x="270" y="130" text-anchor="middle" font-size="11" fill="`#3d85c6`">unmethylated + CTCF</text>

<rect x="380" y="86" width="60" height="28" fill="`#b6d7a8`" stroke="`#38761d`" />

<text x="410" y="104" text-anchor="middle">H19</text>

<rect x="520" y="86" width="60" height="28" fill="`#ffe599`" stroke="`#bf9000`" />

<text x="550" y="104" text-anchor="middle">Enhancers</text>

<path d="M 550 84 C 500 40, 440 40, 410 84" fill="none" stroke="`#38761d`" stroke-width="2" />

<text x="480" y="52" text-anchor="middle" fill="`#38761d`">activates H19</text>

<path d="M 550 116 C 470 160, 200 160, 120 118" fill="none" stroke="`#cc0000`" stroke-width="2" stroke-dasharray="5,4" />

<text x="330" y="168" text-anchor="middle" fill="`#cc0000`">enhancer-IGF2 contact blocked by CTCF</text>

<text x="20" y="212" font-weight="bold" fill="`#3d85c6`">Paternal allele</text>

<line x1="40" y1="250" x2="640" y2="250" stroke="#333" stroke-width="2" />

<rect x="80" y="236" width="60" height="28" fill="`#f9cb9c`" stroke="`#b45f06`" />

<text x="110" y="254" text-anchor="middle">IGF2</text>

<rect x="240" y="236" width="60" height="28" fill="`#999999`" stroke="#333" />

<text x="270" y="254" text-anchor="middle" fill="`#ffffff`">ICR</text>

<text x="270" y="280" text-anchor="middle" font-size="11" fill="#333">methylated, no CTCF</text>

<rect x="380" y="236" width="60" height="28" fill="`#d9d9d9`" stroke="#999" />

<text x="410" y="254" text-anchor="middle" fill="#666">H19 (off)</text>

<rect x="520" y="236" width="60" height="28" fill="`#ffe599`" stroke="`#bf9000`" />

<text x="550" y="254" text-anchor="middle">Enhancers</text>

<path d="M 550 266 C 470 310, 200 310, 120 266" fill="none" stroke="`#b45f06`" stroke-width="2" />

<text x="330" y="322" text-anchor="middle" fill="`#b45f06`">enhancers activate IGF2</text>

</svg>

#### Long Noncoding RNA Mechanisms

Some imprinted clusters use **antisense or long noncoding RNAs (lncRNAs)** transcribed from one parental allele to silence neighboring genes in *cis*.

- **The *Kcnq1ot1* (KCNQ1OT1) lncRNA** at the 11p15.5 IC2 region (KvDMR): in the paternal allele, the unmethylated ICR permits transcription of the lncRNA, which is associated with silencing of nearby genes on the same chromosome (such as *CDKN1C*). On the maternal allele, the ICR is methylated, the lncRNA is not transcribed, and the neighboring genes are expressed.
- **The *Airn* lncRNA** at the *Igf2r* locus in mice: transcribed antisense from the paternal allele, it silences *Igf2r* and other genes on the paternal chromosome, while the maternal allele expresses *Igf2r* [Inference: the precise silencing mechanism (transcriptional interference versus RNA-mediated recruitment of repressive complexes) may vary by locus].
- **The *GNAS* locus**: a complex cluster with multiple transcripts, alternative first exons, and an antisense transcript, whose imprinting varies by tissue.

#### Histone Modifications

Imprinted regions carry allele-specific chromatin marks. Typically the silenced allele is enriched for repressive marks (e.g., H3K9me3, H3K27me3, and H4K20me3 depending on the locus), while the active allele carries active marks (e.g., H3K4me3 at promoters). Some imprinted regions use **Polycomb-mediated** repression as a placenta-specific or tissue-specific imprint mechanism, including H3K27me3-based imprinting in the early mouse embryo [Inference: extent of non-canonical, H3K27me3-dependent imprinting in humans is less clearly established than in mice].

#### Protection from Reprogramming

After fertilization, global demethylation occurs, yet imprinted DMRs are retained. Factors such as **ZFP57** (with cofactor TRIM28/KAP1), which bind methylated hexanucleotide motifs at ICRs, help maintain methylation and recruit repressive machinery. Maternal-zygotic mutations of these factors cause loss of imprinting at multiple loci.

---

### Nomenclature and Patterns of Expression

| Term | Meaning |
| --- | --- |
| **Paternally expressed gene (PEG)** | Only the paternal allele is active; the maternal allele is silenced |
| **Maternally expressed gene (MEG)** | Only the maternal allele is active; the paternal allele is silenced |
| **Imprinting control region (ICR/ICE)** | DMR that controls imprinting of a gene cluster |
| **Differentially methylated region (DMR)** | Region with parent-of-origin-specific methylation |
| **Loss of imprinting (LOI)** | Abnormal biallelic expression of a normally monoallelic imprinted gene |
| **Uniparental disomy (UPD)** | Both copies of a chromosome (or region) inherited from one parent |
| **Imprinted gene notation** | Genes are often annotated by parental expression, e.g., *Igf2* (paternal), *H19* (maternal) |

Imprinting can be **tissue-specific or developmental stage-specific**. Some genes are imprinted only in placenta, or only in certain neuronal cell types, or only during a particular stage (for example, *UBE3A* is imprinted in neurons but expressed biallelically in most other tissues).

#### Examples of Well-Known Imprinted Genes

| Gene | Expressed allele | Function (summary) |
| --- | --- | --- |
| *IGF2* | Paternal | Fetal and placental growth factor |
| *H19* | Maternal | Noncoding RNA; growth-related regulation |
| *IGF2R* | Maternal (mouse; largely biallelic in humans) | Clearance of IGF2 (receptor) |
| *CDKN1C* (p57^KIP2) | Maternal | Cyclin-dependent kinase inhibitor; growth suppression |
| *SNRPN* / *SNURF* | Paternal | Component of the PWS region; small nuclear ribonucleoprotein N |
| *UBE3A* | Maternal (in neurons) | Ubiquitin ligase; Angelman syndrome gene |
| *GNAS* (Gsα) | Maternal in certain tissues | G-protein signaling |
| *MEG3* | Maternal | Long noncoding RNA at the *DLK1-MEG3* domain |
| *DLK1* | Paternal | Delta-like non-canonical Notch ligand |
| *PEG3*, *PEG10* | Paternal | Regulators of growth and placental function |
| *MAGEL2*, *MKRN3*, *NDN* | Paternal | PWS region genes |

[Inference: expression patterns of some genes vary among species, tissues, and developmental stages; the table lists the commonly cited pattern.]

---

### Evolutionary Theories of Imprinting

Why would natural selection favor silencing one parental allele, which reduces the benefits of diploidy such as masking of deleterious recessive mutations? Several hypotheses have been proposed.

#### The Kinship (Parental Conflict) Theory

Proposed by David Haig and colleagues, this is the most influential hypothesis. It argues that imprinting arises from **genetic conflict between maternal and paternal genomes** over the allocation of maternal resources to offspring in species where:

- Females may mate with multiple males across their lifetime (paternity of successive offspring differs), and
- Mothers provide substantial resources to the fetus (placental mammals, seed plants).

The logic:

- **Paternal alleles** in an offspring are "selfish" with respect to the mother's future reproduction, because future offspring might be sired by different males. Selection favors paternal alleles that promote greater maternal investment in the current offspring (growth promotion).
- **Maternal alleles** are equally related to the mother's present and future offspring, so selection favors maternal alleles that restrain demands on the mother to conserve resources for later offspring (growth restriction).

**Prediction**: paternally expressed genes tend to enhance growth, and maternally expressed genes tend to suppress growth.

Support: *Igf2* (paternal, growth-promoting) and *Igf2r* (maternal, growth-limiting), *Cdkn1c* (maternal, growth-suppressing). Complications: not all imprinted genes fit a simple growth-based pattern (many affect behavior, metabolism, or neurodevelopment).

#### Other Hypotheses

- **Ovarian time bomb hypothesis**: imprinting prevents parthenogenetic development of oocytes and thereby protects the mother from ovarian tumors, restricting trophoblast invasion [Inference: considered less widely supported].
- **Host defense hypothesis**: imprinting evolved from genome defense mechanisms against foreign DNA, with epigenetic silencing of invading elements later recruited to regulate endogenous genes.
- **Coadaptation (maternal-offspring) hypothesis**: imprinting evolves to improve coordination between offspring traits and maternal traits that also depend on the mother's own genes.
- **Sex-specific selection and other models**: additional hypotheses invoke sex-differential fitness effects or the evolution of dosage control.

**Key Points**

- The kinship theory is the dominant framework but does not explain all imprinted genes.
- Imprinting is largely confined to therian mammals (marsupials and placentals) and to flowering plants, groups in which offspring receive nutrients from the mother through a placenta or endosperm; this observation is consistent with conflict theories. Reports in monotremes and other taxa are limited, and imprinting is not found in birds in the same manner [Inference: the evidence is uneven across taxa].

---

### Imprinting in Plants

In flowering plants, imprinting occurs mainly in the **endosperm**, a nutritive tissue that arises from fertilization of the central cell (two maternal haploid nuclei) by one sperm, producing a triploid tissue with a 2 maternal : 1 paternal genome ratio.

- Examples include *MEDEA* (*MEA*, maternally expressed, a Polycomb group gene), *FWA*, and *PHERES1* in *Arabidopsis*, and *MEG1* in maize.
- Imprinting in plants often involves **DNA glycosylase-mediated demethylation** (e.g., DEMETER, DME) in the central cell before fertilization, together with Polycomb repression.
- Endosperm imprints are generally not maintained in the embryo proper and are reset in each generation.
- The kinship theory has also been applied to plants: the ratio of maternal to paternal genomes in the endosperm influences seed development, and disturbed ploidy ratios (interploidy crosses) cause seed abortion, a phenomenon connected to the "endosperm balance number" concept.

---

### Imprinting Disorders in Humans

Imprinting disorders arise from abnormalities that alter dosage of imprinted genes. Mechanisms include:

1. **Deletions** of the active parental allele or of an ICR.
2. **Uniparental disomy (UPD)**: both copies from one parent.
3. **Imprinting defects (epimutations)**: abnormal methylation without DNA sequence change, causing loss or gain of methylation at an ICR.
4. **Point mutations** in an imprinted gene (e.g., the expressed allele of *UBE3A* or *CDKN1C*).
5. **Other genomic rearrangements** (duplications, translocations).

#### Prader-Willi Syndrome (PWS) and Angelman Syndrome (AS)

Both map to **15q11-q13**, a region containing both paternally and maternally expressed genes.

| Feature | Prader-Willi Syndrome | Angelman Syndrome |
| --- | --- | --- |
| Missing active contribution | Paternal (paternally expressed genes lost) | Maternal (maternal *UBE3A* function lost in neurons) |
| Common cause | Paternal 15q11-q13 deletion (~70%); maternal UPD15 (~25%); imprinting defect (~1 to 3%) | Maternal 15q11-q13 deletion (~70%); paternal UPD15 (~2 to 5%); imprinting defect (~3%); *UBE3A* mutation (~10%) |
| Key gene(s) | *SNRPN* region, *MAGEL2*, *MKRN3*, *NDN*, snoRNA clusters (loss of multiple paternal genes) | *UBE3A* |
| Clinical features | Neonatal hypotonia and poor feeding, then hyperphagia and obesity, short stature, hypogonadism, cognitive impairment | Severe intellectual disability, absent or minimal speech, ataxia, seizures, frequent smiling and happy demeanor |

Percentages are approximate and vary across studies. [Inference: figures are general estimates from the clinical literature.]

**Mechanism at 15q11-q13**

- The **PWS-imprinting center (PWS-IC)** at the *SNRPN* promoter is unmethylated on the paternal allele and methylated on the maternal allele.
- On the paternal chromosome, the region expresses *SNRPN*, *MAGEL2*, *NDN*, *MKRN3*, and a long transcript that also produces snoRNAs and an antisense transcript overlapping *UBE3A* (*UBE3A-ATS*), which silences paternal *UBE3A* in neurons.
- On the maternal chromosome, the paternal genes are silent, and *UBE3A* is expressed in neurons.

Because **paternal *UBE3A* is silenced in neurons by the antisense transcript**, loss of maternal *UBE3A* function (by deletion or mutation) leaves neurons with no functional *UBE3A*, causing Angelman syndrome. This has prompted therapeutic strategies aimed at reactivating the silent paternal *UBE3A* allele (for instance, using antisense oligonucleotides targeting *UBE3A-ATS*) [Inference: clinical development of such approaches is ongoing and outcomes may change].

**Example**

A child has PWS features. Chromosome analysis shows no deletion, but methylation analysis of the *SNRPN* region shows only the maternal (methylated) pattern.

**Output**

The results are consistent with either maternal uniparental disomy of chromosome 15 or an imprinting defect in which the paternal allele carries a maternal methylation pattern. Distinguishing between the two requires additional testing, such as microsatellite analysis of parental and child DNA (or SNP array analysis) to detect UPD.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 320" width="660" height="320" font-family="sans-serif" font-size="12">
<text x="330" y="24" text-anchor="middle" font-size="15" font-weight="bold">Inheritance Routes to PWS and Angelman Syndromes at 15q11-q13 (svg_diagram)</text>

<text x="20" y="60" font-weight="bold">Normal</text>

<rect x="120" y="44" width="200" height="24" fill="`#cfe2f3`" stroke="`#3d85c6`" />

<text x="220" y="61" text-anchor="middle">Paternal 15: PWS genes ON, UBE3A off (neurons)</text>

<rect x="340" y="44" width="200" height="24" fill="`#f4cccc`" stroke="`#cc0000`" />

<text x="440" y="61" text-anchor="middle">Maternal 15: PWS genes off, UBE3A ON (neurons)</text>

<text x="20" y="128" font-weight="bold" fill="`#cc0000`">PWS</text>

<rect x="120" y="112" width="200" height="24" fill="`#ffffff`" stroke="#999" stroke-dasharray="5,3" />

<text x="220" y="129" text-anchor="middle" fill="#999">Paternal contribution missing or silent</text>

<rect x="340" y="112" width="200" height="24" fill="`#f4cccc`" stroke="`#cc0000`" />

<text x="440" y="129" text-anchor="middle">Maternal 15 (or two maternal copies)</text>

<text x="120" y="152" fill="#555">Causes: paternal deletion, maternal UPD15, imprinting defect</text>

<text x="20" y="220" font-weight="bold" fill="`#3d85c6`">Angelman</text>

<rect x="120" y="204" width="200" height="24" fill="`#cfe2f3`" stroke="`#3d85c6`" />

<text x="220" y="221" text-anchor="middle">Paternal 15 (or two paternal copies)</text>

<rect x="340" y="204" width="200" height="24" fill="`#ffffff`" stroke="#999" stroke-dasharray="5,3" />

<text x="440" y="221" text-anchor="middle" fill="#999">Maternal contribution missing or nonfunctional</text>

<text x="120" y="244" fill="#555">Causes: maternal deletion, paternal UPD15, imprinting defect, UBE3A mutation</text>

<text x="330" y="292" text-anchor="middle" fill="#555">Same chromosomal region; the parent of origin of the lost or missing contribution determines the syndrome</text>

</svg>

#### Beckwith-Wiedemann Syndrome (BWS) and Silver-Russell Syndrome (SRS)

These involve the **11p15.5** imprinted domain and exhibit opposing growth phenotypes, consistent with the kinship theory.

| Feature | Beckwith-Wiedemann Syndrome | Silver-Russell Syndrome |
| --- | --- | --- |
| Growth phenotype | Overgrowth (macrosomia, macroglossia, organomegaly, abdominal wall defects) | Growth restriction (intrauterine and postnatal growth retardation, relative macrocephaly, feeding difficulties) |
| Typical molecular change | Gain of methylation at IC1 (H19/IGF2 ICR), causing biallelic *IGF2* expression; loss of methylation at IC2 (KvDMR), reducing *CDKN1C* expression; paternal UPD11p15; *CDKN1C* mutations | Loss of methylation at IC1 (leading to reduced *IGF2* expression and increased *H19*); maternal UPD7 in a subset |
| Tumor risk | Increased risk of embryonal tumors (e.g., Wilms tumor, hepatoblastoma), depending on the molecular subtype | Not characterized by the same embryonal tumor predisposition |

The mirror phenotypes (over-expression of the growth-promoting *IGF2* in BWS versus reduced *IGF2* expression in SRS) illustrate how dosage of imprinted genes regulates growth.

#### Other Imprinting Disorders

- **Transient neonatal diabetes mellitus (TNDM)**: overexpression of the paternally expressed *PLAGL1* (*ZAC*) and *HYMAI* at 6q24, arising from paternal UPD6, paternal duplication, or maternal hypomethylation.
- **Pseudohypoparathyroidism type 1B and Albright hereditary osteodystrophy**: involve *GNAS* imprinting; features depend on whether the maternal or paternal allele is disrupted.
- **Temple syndrome and Kagami-Ogata syndrome**: opposite phenotypes from maternal versus paternal UPD14 at the *DLK1-MEG3* region.
- **Multi-locus imprinting disturbances (MLID)**: hypomethylation at several imprinted loci, sometimes associated with mutations in maternal-effect genes (e.g., *NLRP5*, *NLRP7*, *KHDC3L*, *ZFP57*). [Inference: the range of genes and their exact roles continues to be characterized.]
- **Familial recurrent hydatidiform mole**: mutations in *NLRP7* or *KHDC3L* cause abnormal oocyte imprinting and recurrent molar pregnancies.

#### Assisted Reproductive Technologies (ART)

Epidemiological studies have reported a modestly increased incidence of some imprinting disorders (notably BWS and Angelman syndrome) among children conceived by ART, though absolute risks remain low and the contributions of underlying subfertility versus the procedures themselves are not fully resolved. [Inference: findings vary across studies and populations.]

#### Imprinting and Cancer

Loss of imprinting (LOI) is a common epigenetic alteration in cancers. Relaxation of *IGF2* imprinting, leading to biallelic expression, has been observed in colorectal cancer and Wilms tumor, and germline or somatic disruption of imprinted domains is implicated in embryonal tumors. Imprinted genes such as *CDKN1C* and *H19* have been described with tumor-suppressive or growth-regulating roles.

---

### Inheritance Patterns and Pedigree Interpretation

Imprinted traits show unusual pedigree patterns because the phenotype depends on the parent-of-origin of the mutation. Consider a mutation in a paternally expressed gene (the maternal copy is silenced, so only the paternal copy matters).

- If a mutation is inherited from the **father**, the child lacks a functional active copy and is affected.
- If the same mutation is inherited from the **mother**, the silenced maternal copy does not contribute to expression anyway, and the child (who receives a normal active paternal copy) is unaffected.

Thus, an unaffected carrier mother can have affected children, and an affected father transmits the trait when it passes through him. The trait can appear to "skip" generations because a carrier passing the allele through a parent of the "wrong" sex appears unaffected.

```mermaid
flowchart TD
    GF["Grandfather (carrier): mutation on paternal copy of PEG"] --> F["Father: inherits mutation from HIS father, unaffected (his copy from father is expressed? see note)"]
    style GF fill:#d5d5f9,stroke:#009
    F --> C1["Child of father-carrier: mutation on paternal copy, child AFFECTED"]
    M["Mother (carrier): mutation inherited from her father, silenced in her germline reset"] --> C2["Child of mother-carrier: mutation on maternal copy (silenced), child UNAFFECTED"]
    style C1 fill:#f4cccc,stroke:#900
    style C2 fill:#d9ead3,stroke:#38761d
```

The diagram highlights a key principle: the parent's imprint state is reset in the germline, so the phenotype in offspring is determined by the sex of the transmitting parent, and the affected allele must be on the expressed chromosome.

**Example**

For a hypothetical paternally expressed gene where a loss-of-function mutation causes disease, consider the following crosses (heterozygous carrier $m/+$ crossed to a normal individual $+/+$).

**Output**

| Carrier parent | Fraction of offspring inheriting the mutant allele | Fraction of offspring affected |
| --- | --- | --- |
| Father ($m/+$) | 1/2 | 1/2 (all mutant-inheriting offspring, since the paternal copy is the expressed one) |
| Mother ($m/+$) | 1/2 | 0 (the maternal copy is silenced; the paternal normal copy is expressed) |

For a maternally expressed gene, the roles of the parents are reversed.

**Statistical note on reciprocal crosses in model organisms**: reciprocal heterozygous crosses ($+/m$ female $\times$ $+/+$ male versus $+/+$ female $\times$ $+/m$ male) give different phenotypic ratios in imprinted loci, a diagnostic feature used experimentally. In the mouse *Igf2* knockout, paternal transmission of the null allele produces small pups (about 60% of normal weight in classical reports), whereas maternal transmission produces normal-sized pups [Inference: exact percentages differ by allele and background].

---

### Distinguishing Imprinting from Related Phenomena

| Phenomenon | Key features | Difference from imprinting |
| --- | --- | --- |
| **Maternal effect** | Offspring phenotype determined by the mother's genotype (through egg cytoplasm) | In imprinting, the offspring's own gene expression is controlled by allele origin; the mother's genotype is not the direct cause |
| **X-chromosome inactivation (XCI)** | One X chromosome silenced in female mammalian somatic cells | XCI is random in the embryo proper (except in marsupials and extraembryonic tissue of rodents, where it is imprinted, paternal X silenced); imprinting is fixed by parent of origin |
| **Genetic anticipation** | Increasing severity or earlier onset in successive generations | Anticipation is due to repeat expansion; imprinting is epigenetic |
| **Mitochondrial inheritance** | Maternal transmission of mtDNA | Inherited via cytoplasm; not due to allele-specific silencing |
| **Uniparental disomy without imprinted genes** | Both copies from one parent | Usually harmless unless imprinted genes or recessive mutations are involved |
| **Random monoallelic expression** | Some autosomal genes show stochastic allele choice | Choice of allele is random, not parent-of-origin-dependent |

**Note on XCI and imprinting**: in mice, **imprinted X inactivation** occurs in the extraembryonic lineage, with the paternal X preferentially silenced (dependent on the lncRNA *Xist* and its regulatory features). In humans, the situation in extraembryonic tissues is less consistent, with reports of variable or random patterns. [Inference: conservation of imprinted XCI among mammals is incomplete.]

---

### Methods for Studying Imprinting

#### Detecting Parent-of-Origin Expression

1. **Allele-specific expression analysis**: RNA-seq or RT-PCR combined with informative single-nucleotide polymorphisms (SNPs) in a heterozygous individual. If the individual's parents are genotyped, the expressed allele can be assigned to a parental origin. Monoallelic expression from a specific parental haplotype indicates imprinting.
2. **Reciprocal crosses of inbred strains** (mouse): F$_1$ progeny of strain A female $\times$ strain B male and the reciprocal cross are compared; imprinted genes show parent-specific allele expression.
3. **Uniparental embryos or UPD models**: analysis of gene expression in parthenogenetic or androgenetic embryos, or mice with uniparental chromosomal duplications (e.g., Cattanach translocations).

#### Detecting Imprinted Methylation

1. **Bisulfite sequencing**: treatment with sodium bisulfite converts unmethylated cytosines to uracil (read as thymine), while methylated cytosines remain unchanged; allele-specific methylation at DMRs can be resolved using SNPs.
2. **Methylation-specific PCR (MS-PCR)** and **MS-MLPA** (methylation-specific multiplex ligation-dependent probe amplification): widely used clinically to detect abnormal methylation at loci such as *SNRPN* (PWS/AS) and 11p15.5 (BWS/SRS).
3. **Methylation arrays and whole-genome bisulfite sequencing**: genome-wide identification of DMRs.
4. **Long-read sequencing**: enables direct detection of methylation (with certain platforms) and haplotype phasing.

#### Diagnostic Testing Strategy for Imprinting Disorders (Simplified)

```mermaid
flowchart TD
    A["Clinical suspicion (e.g., PWS, AS)"] --> B["DNA methylation analysis at the critical locus (MS-PCR or MS-MLPA)"]
    B --> C{"Methylation pattern abnormal?"}
    C -->|"No"| D["Consider other diagnoses (e.g., UBE3A sequencing for Angelman)"]
    C -->|"Yes"| E["Copy number analysis (MLPA, array) to detect deletion"]
    E --> F{"Deletion found?"}
    F -->|"Yes"| G["Deletion class"]
    F -->|"No"| H["UPD testing (microsatellites or SNP array with parental samples)"]
    H --> I{"UPD found?"}
    I -->|"Yes"| J["UPD class"]
    I -->|"No"| K["Imprinting defect (epimutation) class; assess for ICR mutation"]
```

Recurrence risk depends on the molecular class: deletions and UPD due to chromosomal nondisjunction are typically low-recurrence events, while imprinting center microdeletions inherited from a parent can carry substantially higher risk, so molecular classification matters for genetic counseling.

#### Computational Example: Allele-Specific Expression and Imprinting Detection

The following script simulates allele-specific read counts for a set of genes in an F$_1$ hybrid obtained from a reciprocal cross and flags genes with parent-of-origin-biased expression.

```python
import numpy as np

rng = np.random.default_rng(seed=11)

n_genes = 300
depth = 200  # total informative reads per gene per sample

# Ground truth: 30 paternally expressed (PEG), 20 maternally expressed (MEG), 250 biallelic
truth = np.array(["PEG"] * 30 + ["MEG"] * 20 + ["BI"] * 250)

def simulate_maternal_fraction(kind):
    """Return the true fraction of reads coming from the maternal allele."""
    if kind == "PEG":
        return 0.02   # nearly all reads paternal
    if kind == "MEG":
        return 0.98   # nearly all reads maternal
    return 0.50       # biallelic

# Simulate maternal-allele read counts
p_mat = np.array([simulate_maternal_fraction(k) for k in truth])
mat_reads = rng.binomial(depth, p_mat)
obs_frac = mat_reads / depth

# Call imprinting when the maternal fraction is strongly skewed
calls = np.where(obs_frac >= 0.90, "MEG",
         np.where(obs_frac <= 0.10, "PEG", "BI"))

# Evaluate calls
for label in ["PEG", "MEG", "BI"]:
    tp = np.sum((calls == label) & (truth == label))
    n_true = np.sum(truth == label)
    n_called = np.sum(calls == label)
    print(f"{label}: true={n_true}, called={n_called}, correct={tp}")

overall_acc = np.mean(calls == truth)
print(f"Overall accuracy: {overall_acc:.3f}")
```

**Output**



```
PEG: true=30, called=30, correct=30
MEG: true=20, called=20, correct=20
BI: true=250, called=250, correct=250
Overall accuracy: 1.000
```

[Inference: this idealized simulation produces perfect classification because the simulated skew is extreme and depth is high; real data show partial skew, technical noise (mapping bias toward the reference allele), tissue mixtures, and strain-specific expression differences. Real analyses should use statistical tests (e.g., binomial or beta-binomial models with multiple-testing correction), reciprocal crosses, and replicates to distinguish true imprinting from allelic imbalance caused by cis-regulatory variants.]

---

### Imprinting in the Genome: Features and Function

- **Distribution**: imprinted genes are concentrated in clusters, often containing both PEGs and MEGs, together with noncoding RNAs.
- **Functions**: many imprinted genes regulate fetal and placental growth, but others function in neurodevelopment, energy metabolism, feeding behavior, and postnatal adaptation. Mouse studies link imprinted genes to maternal behavior and hypothalamic function.
- **Dosage sensitivity**: imprinting causes functional haploidy, so imprinted genes are especially vulnerable to loss-of-function mutations in the expressed allele and to duplications (overexpression).
- **Vulnerability**: because only one allele is active, imprinted genes lack the protective redundancy of a second functional copy, a cost of imprinting that the evolutionary theories must account for.
- **Species differences**: some genes are imprinted in mice but not in humans (and vice versa), and imprinting can be tissue-specific, so model organism findings need cautious translation.

---

### Imprinting and Reproductive Technology, Cloning, and Stem Cells

- **Parthenogenesis in mammals** does not lead to viable offspring under normal conditions because of imprinting: parthenogenetic embryos (two maternal genomes) fail due to lack of paternally expressed genes. Engineering imprinted regions has been used to generate bimaternal mice in experimental settings, illustrating the importance of a small number of key imprinted loci [Inference: these are specialized research results and are not applicable to routine reproduction].
- **Somatic cell nuclear transfer (cloning)**: incomplete or inaccurate epigenetic reprogramming, including imprinting errors, contributes to the low efficiency and developmental abnormalities (such as large offspring syndrome in some species) seen in cloned animals.
- **Pluripotent stem cells**: embryonic stem cells and induced pluripotent stem cells can show instability or loss of imprinting during culture, a consideration for research and potential therapeutic uses.

---

### Worked Problems

#### Problem 1: Reciprocal Crosses with an Imprinted Growth Gene

In mice, a paternally expressed growth gene *G* has a null allele $g$. Heterozygous animals $G/g$ are crossed to homozygous wild-type $G/G$ animals in both directions. Predict the phenotypes of the heterozygous progeny in each cross.

**Example**

- Cross 1: $G/g$ male $\times$ $G/G$ female. Heterozygous progeny that inherit $g$ from the father express only the paternal allele, which is null, so they lack the gene product and show the growth defect. Progeny that inherit $G$ from the father are normal.
- Cross 2: $G/G$ male $\times$ $G/g$ female. Heterozygous progeny inherit $g$ from the mother, where the maternal allele is silenced anyway. They express the paternal $G$ allele and are normal.

**Output**

Heterozygous progeny with the same genotype ($G/g$) differ in phenotype depending on the parent of origin of $g$: affected when $g$ is paternal, normal when $g$ is maternal. In cross 1, 1/2 of progeny (the $G/g$ animals) are affected; in cross 2, none are affected.

#### Problem 2: Multi-Generation Pedigree Logic

A rare disorder is caused by loss of function of a maternally expressed gene. A man carrying the mutant allele (inherited from his mother, from whom the allele was expressed, and who was affected) is unaffected. Explain his phenotype and the risk for his children.

**Example**

The man's own phenotype depends on which allele is expressed in his cells. If he inherited the mutant allele from his father, he would be affected (the maternal copy is expressed, so a mutation there causes disease). Since the question states he inherited the mutant allele in a way that made his mother affected, we consider the two scenarios carefully: in this problem, for a **maternally expressed** gene, a mutant allele inherited from his **father** would be silenced, so he would be unaffected. A mutant allele inherited from his **mother** would be expressed and would make him affected. Because he is unaffected while carrying the mutation, the mutation must have been inherited from his father (silenced in him).

His germline resets the imprint to the paternal pattern, so his sperm carry the mutant allele in a silenced state. His children who inherit the mutant allele receive it on the paternal chromosome and will be unaffected, provided the mother contributes a normal, expressed maternal copy.

**Output**

The man is unaffected because the mutation on the paternal chromosome is silenced. His risk of having affected children is low (assuming the other parent contributes a normal maternal allele); each child has a 1/2 chance of inheriting the mutant allele, but it is silenced in the child. However, his **daughters** who inherit the mutant allele are not at risk of being affected either, but when those daughters have children, the allele passes through a maternal germline, where the imprint is reset to maternal (expressed), so **her** children who inherit it will be affected. This illustrates how a carrier can be a silent conduit for two generations.

#### Problem 3: Interpreting UPD Findings

A child has features of Angelman syndrome. Methylation analysis of the *SNRPN* region shows only the paternal (unmethylated) pattern, and copy number analysis shows no deletion. Microsatellite analysis shows the child has two different alleles from the father and none from the mother at chromosome 15 markers. What is the molecular diagnosis?

**Example**

- Only the paternal methylation pattern indicates absence of the maternal contribution.
- No deletion excludes the most common cause.
- Two different paternal alleles and no maternal allele indicate paternal uniparental **heterodisomy** (two different paternal homologs).

**Output**

The diagnosis is Angelman syndrome caused by paternal uniparental disomy of chromosome 15 (heterodisomy). Paternal UPD typically arises from a complementary trisomy or monosomy rescue event. The recurrence risk is generally low.

#### Problem 4: Estimating Expression Bias

In an F$_1$ mouse hybrid, an allele-specific RNA-seq experiment yields 190 reads from the paternal allele and 10 reads from the maternal allele at a gene. In the reciprocal cross (strain origins swapped), the results are 185 paternal and 15 maternal. What do these results suggest?

**Example**

In both crosses the paternal allele dominates regardless of strain background, so the bias follows parent of origin rather than DNA sequence variants of a particular strain.

**Output**

The gene is consistent with being a **paternally expressed imprinted gene** (about 95% paternal-allele reads in both directions). A strain-specific cis-regulatory effect would instead favor the same strain's allele in both crosses.

#### Problem 5: Recurrence Risk Reasoning

Two families each have a child with Angelman syndrome. In family A, the cause is a de novo maternal 15q11-q13 deletion. In family B, the mother carries an inherited microdeletion of the imprinting center on her paternally inherited chromosome (unaffected herself). Compare recurrence risks.

**Example**

- Family A: de novo deletions occur in the maternal germline at low frequency; the recurrence risk is generally low.
- Family B: the mother carries an imprinting center deletion on the chromosome inherited from her father. In her germline, imprints are reset to the maternal pattern, but the deleted IC prevents proper resetting and the chromosome can fail to acquire the maternal imprint. Each child who inherits this chromosome from her may have an imprinting defect and Angelman syndrome, giving a recurrence risk up to about 50% for children inheriting the deletion-bearing chromosome. [Inference: exact risk depends on the specific molecular defect and penetrance.]

**Output**

Family A has a low recurrence risk; Family B has a substantially elevated risk (up to about 50%), demonstrating that molecular classification is essential for accurate genetic counseling.

---

### Common Misconceptions

- **"Imprinting changes the DNA sequence."** Incorrect. It is an epigenetic mark on identical DNA sequence, though DNA methylation is a chemical modification of the base.
- **"Imprinted genes are permanently silenced."** Incorrect. Silencing is reversible across generations: imprints are erased in the germline and reset in accordance with the sex of the individual.
- **"Imprinting means the mother's or father's genes are always the ones expressed."** Incorrect. Each imprinted gene has its own pattern; most of the genome is not imprinted, and imprinted genes include both maternally and paternally expressed examples.
- **"Imprinting is the same as X-inactivation."** Incorrect. X-inactivation silences an entire chromosome (mostly randomly in the embryo proper) for dosage compensation; imprinting silences individual genes or clusters according to parental origin.
- **"Imprinting violates Mendel's laws of segregation."** Not exactly. Alleles still segregate normally; imprinting adds a parent-of-origin dependence to the phenotype, extending the classical model.
- **"All imprinted genes affect growth."** Incorrect. Many affect neurodevelopment, metabolism, and behavior in addition to growth.
- **"Uniparental disomy always causes disease."** Incorrect. UPD is pathogenic mainly when the chromosome contains imprinted genes or when it unmasks recessive mutations (isodisomy).

---

**Conclusion**

Genomic imprinting is a parent-of-origin-dependent epigenetic mechanism that causes a subset of genes to be expressed from only one parental allele. The imprint, established in the germline through DNA methylation and associated chromatin and RNA-based mechanisms, is maintained through development and erased and reset in each generation according to the sex of the transmitting parent. Imprinting explains deviations from classical reciprocal equivalence, underlies well-characterized disorders (Prader-Willi, Angelman, Beckwith-Wiedemann, and Silver-Russell syndromes, among others), and is interpreted evolutionarily through parental conflict and related hypotheses. Its study relies on allele-specific expression analysis, methylation profiling, and molecular diagnostic classification into deletions, uniparental disomy, and epimutations, all of which are relevant for accurate interpretation of pedigrees and for genetic counseling.

**Related Topics**

- Epigenetic mechanisms: DNA methylation, histone modifications, and noncoding RNAs
- X-chromosome inactivation and dosage compensation
- Uniparental disomy and mosaic aneuploidy (trisomy and monosomy rescue)
- Differentially methylated regions and CTCF-mediated insulator models
- Kinship (parental conflict) theory and evolution of imprinting
- Epigenetic reprogramming in germ cells and early embryos
- Maternal effect genes and cytoplasmic inheritance
- Loss of imprinting in cancer
- Imprinting in plants: endosperm and the endosperm balance number
- Prader-Willi, Angelman, Beckwith-Wiedemann, and Silver-Russell syndromes
- Assisted reproductive technologies and epigenetic risk
- Methylation-specific PCR, MS-MLPA, and bisulfite sequencing
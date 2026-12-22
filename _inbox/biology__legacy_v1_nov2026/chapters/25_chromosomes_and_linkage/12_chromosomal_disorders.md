## Chromosomal Disorders


### Overview

Chromosomal disorders are conditions caused by an abnormal number or structure of chromosomes, detectable cytogenetically or by genome-wide copy-number and sequencing analysis. The cause is usually a change in **gene dosage** across many genes at once, not a mutation in a single gene. Other mechanisms include disrupted genes at breakpoints, gene fusions, loss of imprinting balance, and unmasking of recessive alleles.

Some basic quantities and terms are needed throughout:

- **Euploid:** a chromosome number that is an exact multiple of the haploid set. Humans are diploid with $2n = 46$.
- **Aneuploidy:** gain or loss of individual chromosomes (for example, $2n + 1$ trisomy or $2n - 1$ monosomy).
- **Nondisjunction:** failure of homologous chromosomes (meiosis I) or sister chromatids (meiosis II or mitosis) to separate, which produces gametes or cells with an abnormal chromosome number.
- **Balanced rearrangement:** a structural change with no net gain or loss of DNA. Carriers are usually healthy but can have unbalanced offspring.
- **Genomic imprinting:** parent-of-origin-specific epigenetic silencing of certain genes, so the maternal and paternal copies are not functionally equivalent.
- **Uniparental disomy (UPD):** inheritance of both copies of a chromosome from one parent.
- **Mosaicism:** two or more genetically distinct cell lines within one individual, derived from a single zygote.

**Epidemiology (approximate; estimates vary by population and ascertainment):**

| Setting | Approximate frequency of chromosomal abnormality |
| --- | --- |
| Recognized conceptions | A substantial minority, often cited as 10 to 30% |
| First-trimester spontaneous abortions | About 50% |
| Stillbirths | About 5 to 10% |
| Live births | About 0.5 to 0.7% (roughly 1 in 150 to 200) |

**Key Points**

- Most chromosomally abnormal conceptions are lost before term, so the disorders seen at birth are the survivable minority.
- Disorders involving small, gene-poor chromosomes (21, 18, 13) and sex chromosomes are the most compatible with survival.
- The same dosage logic applies to structural imbalance: larger deleted or duplicated regions generally cause more severe phenotypes.
- Many chromosomal disorders are **sporadic** (de novo, low recurrence risk), but a parental balanced rearrangement can raise recurrence risk substantially.
- Diagnosis uses a combination of karyotype, FISH, microarray, methylation assays, and sequencing, chosen according to the type of abnormality suspected.

### Classification

```mermaid
flowchart TD
    CD["Chromosomal disorders"] --> NUM["Numerical"]
    CD --> STR["Structural"]
    CD --> EPI["Parent-of-origin and mosaic"]
    CD --> INST["Chromosome instability"]
    NUM --> AUT["Autosomal aneuploidy: trisomy 21, 18, 13"]
    NUM --> SEX["Sex chromosome aneuploidy: Turner, Klinefelter, XXX, XYY"]
    NUM --> PLO["Polyploidy: triploidy, tetraploidy"]
    STR --> DD["Deletions and duplications: cri-du-chat, 22q11.2 deletion"]
    STR --> BAL["Balanced carriers: translocations, inversions"]
    STR --> CPX["Rings, isochromosomes, marker chromosomes"]
    EPI --> UPD["UPD and imprinting: Prader-Willi, Angelman"]
    EPI --> MOS["Mosaicism"]
    INST --> BRK["Fanconi anemia, Bloom syndrome, ataxia-telangiectasia"]
```

The following schematic links each class of disorder to its typical mechanism and a representative example.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 356" width="660" height="356" font-family="Arial, Helvetica, sans-serif">
<title>Chromosomal Disorders: Class, Mechanism, Example (svg_diagram)</title>
<text x="10" y="22" font-size="14" font-weight="bold" fill="currentColor">Chromosomal Disorders: Class, Mechanism, Example (svg_diagram)</text>
<text x="95" y="50" font-size="12" text-anchor="middle" font-weight="bold" fill="currentColor">Class</text>
<text x="330" y="50" font-size="12" text-anchor="middle" font-weight="bold" fill="currentColor">Typical mechanism</text>
<text x="565" y="50" font-size="12" text-anchor="middle" font-weight="bold" fill="currentColor">Example</text>
<rect x="10" y="60" width="170" height="48" rx="6" fill="#bbdefb" stroke="#444" />
<text x="95" y="88" font-size="12" text-anchor="middle" fill="#222">Aneuploidy</text>
<line x1="182" y1="84" x2="228" y2="84" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="230" y="60" width="200" height="48" rx="6" fill="#fff9c4" stroke="#444" />
<text x="330" y="88" font-size="11" text-anchor="middle" fill="#222">Meiotic nondisjunction</text>
<line x1="432" y1="84" x2="478" y2="84" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="480" y="60" width="170" height="48" rx="6" fill="#c8e6c9" stroke="#444" />
<text x="565" y="88" font-size="11" text-anchor="middle" fill="#222">47,XX,+21 Down syndrome</text>
<rect x="10" y="116" width="170" height="48" rx="6" fill="#bbdefb" stroke="#444" />
<text x="95" y="144" font-size="12" text-anchor="middle" fill="#222">Polyploidy</text>
<line x1="182" y1="140" x2="228" y2="140" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="230" y="116" width="200" height="48" rx="6" fill="#fff9c4" stroke="#444" />
<text x="330" y="144" font-size="11" text-anchor="middle" fill="#222">Dispermy or diploid gamete</text>
<line x1="432" y1="140" x2="478" y2="140" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="480" y="116" width="170" height="48" rx="6" fill="#c8e6c9" stroke="#444" />
<text x="565" y="144" font-size="11" text-anchor="middle" fill="#222">69,XXY triploidy</text>
<rect x="10" y="172" width="170" height="48" rx="6" fill="#bbdefb" stroke="#444" />
<text x="95" y="200" font-size="12" text-anchor="middle" fill="#222">Deletion / duplication</text>
<line x1="182" y1="196" x2="228" y2="196" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="230" y="172" width="200" height="48" rx="6" fill="#fff9c4" stroke="#444" />
<text x="330" y="200" font-size="11" text-anchor="middle" fill="#222">NAHR between repeats</text>
<line x1="432" y1="196" x2="478" y2="196" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="480" y="172" width="170" height="48" rx="6" fill="#c8e6c9" stroke="#444" />
<text x="565" y="200" font-size="11" text-anchor="middle" fill="#222">22q11.2 deletion</text>
<rect x="10" y="228" width="170" height="48" rx="6" fill="#bbdefb" stroke="#444" />
<text x="95" y="256" font-size="12" text-anchor="middle" fill="#222">Translocation</text>
<line x1="182" y1="252" x2="228" y2="252" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="230" y="228" width="200" height="48" rx="6" fill="#fff9c4" stroke="#444" />
<text x="330" y="256" font-size="11" text-anchor="middle" fill="#222">Breakage, misrepair, segregation</text>
<line x1="432" y1="252" x2="478" y2="252" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="480" y="228" width="170" height="48" rx="6" fill="#c8e6c9" stroke="#444" />
<text x="565" y="256" font-size="11" text-anchor="middle" fill="#222">der(14;21) Down syndrome</text>
<rect x="10" y="284" width="170" height="48" rx="6" fill="#bbdefb" stroke="#444" />
<text x="95" y="312" font-size="12" text-anchor="middle" fill="#222">UPD / imprinting</text>
<line x1="182" y1="308" x2="228" y2="308" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="230" y="284" width="200" height="48" rx="6" fill="#fff9c4" stroke="#444" />
<text x="330" y="312" font-size="11" text-anchor="middle" fill="#222">Trisomy rescue</text>
<line x1="432" y1="308" x2="478" y2="308" stroke="#555" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="480" y="284" width="170" height="48" rx="6" fill="#c8e6c9" stroke="#444" />
<text x="565" y="312" font-size="11" text-anchor="middle" fill="#222">Prader-Willi (maternal UPD15)</text>
<text x="10" y="350" font-size="10" fill="currentColor">NAHR = non-allelic homologous recombination; UPD = uniparental disomy; der = derivative chromosome.</text>
</svg>

### Historical Milestones

| Year | Milestone |
| --- | --- |
| 1956 | Tjio and Levan establish the human diploid number as 46 |
| 1959 | Lejeune, Gautier, and Turpin identify trisomy 21 in Down syndrome; Ford and colleagues identify 45,X in Turner syndrome; Jacobs and Strong identify 47,XXY in Klinefelter syndrome |
| 1960 | Patau (trisomy 13) and Edwards (trisomy 18) syndromes are described; Nowell and Hungerford describe the Philadelphia chromosome |
| 1963 | Lejeune describes the 5p deletion causing cri-du-chat syndrome |
| 1970 | Chromosome banding (Q- and G-banding) enables identification of each chromosome and of structural changes |
| 1980s to 1990s | Fluorescence in situ hybridization (FISH) detects microdeletions such as 22q11.2 and 15q11-q13 |
| 2000s | Chromosomal microarray becomes a first-tier test for developmental disability |
| 2011 | Noninvasive prenatal testing (NIPT) using cell-free DNA enters clinical use |

### Mechanisms of Origin

#### Numerical Abnormalities

```mermaid
flowchart TD
    ERR["Segregation error"] --> MI["Meiosis I: homologs fail to separate"]
    ERR --> MII["Meiosis II: sister chromatids fail to separate"]
    ERR --> MIT["Postzygotic mitosis: sister chromatids fail to separate"]
    ERR --> LAG["Anaphase lag: chromosome left out of daughter nucleus"]
    MI --> MIO["Four abnormal gametes: two n+1, two n-1"]
    MII --> MIIO["Two normal, one n+1, one n-1"]
    MIT --> MITO["Mosaic individual or confined mosaicism"]
    LAG --> LAGO["Monosomic cell line"]
    MIO --> FERT["Fertilization: trisomy or monosomy"]
    MIIO --> FERT
    FERT --> RESC["Possible trisomy rescue or monosomy rescue, giving UPD"]
```

- **Maternal meiosis I nondisjunction** is the most common origin of autosomal trisomy. It is strongly associated with **advanced maternal age**. Human oocytes start meiosis before birth and arrest in prophase I for years to decades, during which cohesin (the protein complex holding sister chromatids and bivalents together) deteriorates, and chiasmata can be lost.
- **Altered recombination** (absent or very distally placed crossovers) leaves bivalents prone to missegregation.
- **Paternal errors** are uncommon for autosomal trisomy but account for a large share of 47,XYY (necessarily paternal meiosis II) and a substantial share of 47,XXY.
- **Trisomy rescue** is the loss of one chromosome from a trisomic zygote in early mitosis, which restores a diploid number. If the retained pair derives from a single parent, the result is UPD.
- **Polyploidy** (triploidy $3n = 69$, tetraploidy $4n = 92$) arises from dispermy (two sperm fertilize one egg), a diploid sperm or egg, or failed cleavage divisions.

#### Structural Abnormalities

| Mechanism | Principle | Typical result |
| --- | --- | --- |
| Non-allelic homologous recombination (NAHR) | Recombination between similar repeats at different positions | Recurrent deletions and duplications (22q11.2, 7q11.23, 17p11.2, 15q11-q13) |
| Non-homologous end joining (NHEJ) and microhomology-mediated end joining | Ligation of broken ends with little or no homology | Non-recurrent deletions, translocations, and inversions with variable breakpoints |
| Replication-based mechanisms (FoSTeS and MMBIR) | Template switching at stalled replication forks | Complex rearrangements, duplications, and triplications |
| Segregation of parental balanced rearrangements | Unbalanced gametes from a translocation or inversion carrier | Offspring with partial trisomy and monosomy |
| Breakage-fusion-bridge cycles | Dicentric chromosome breaks repeatedly | Terminal deletions with inverted duplications; ring chromosomes |

**Key Points**

- The origin of an abnormality (meiotic versus mitotic, parental origin, de novo versus inherited) determines recurrence risk and whether parents need testing.
- Most structural imbalances are de novo, but a minority are inherited from a parent with a balanced rearrangement.

### Autosomal Aneuploidy Syndromes

Three autosomal trisomies are compatible with live birth in the non-mosaic state. They involve the three autosomes with the fewest protein-coding genes (21, 18, and 13). Chromosome 21 contains roughly 200 to 300 protein-coding genes, and trisomy raises the dosage of each to $\frac{3}{2} = 1.5$ times normal. In monosomy, dosage falls to $\frac{1}{2}$ of normal. Complete autosomal monosomies are almost always lethal very early in development.

| Condition | Karyotype | Approximate birth incidence | Cardinal features | Typical survival |
| --- | --- | --- | --- | --- |
| Down syndrome | 47,XX,+21 or 47,XY,+21 | About 1 in 700 | Intellectual disability, hypotonia, flat facial profile, upslanting palpebral fissures, single palmar crease, congenital heart defects (about 40 to 50%, atrioventricular septal defect is characteristic), duodenal atresia, Hirschsprung disease | Median survival now about 60 years in high-income settings (estimates vary) |
| Edwards syndrome | 47,XX,+18 or 47,XY,+18 | About 1 in 5,000 | Severe growth restriction, clenched hands with overlapping fingers, rocker-bottom feet, heart defects, small jaw | Most die within weeks; roughly 5 to 10% survive the first year |
| Patau syndrome | 47,XX,+13 or 47,XY,+13 | About 1 in 10,000 | Holoprosencephaly, cleft lip and palate, polydactyly, scalp defects, heart defects, microphthalmia | Most die within days to weeks; roughly 10% survive the first year |

#### Down Syndrome in Detail

- **Cytogenetic types:** about 95% free (standard) trisomy 21, about 3 to 4% translocation (most often a Robertsonian translocation between chromosomes 14 and 21, written der(14;21)), and about 1 to 2% mosaic.
- **Parental origin of free trisomy 21:** about 90% or more maternal, most often meiosis I.
- **Risk with maternal age** (approximate risk of a liveborn infant with trisomy 21, population-dependent):

| Maternal age (years) | Approximate risk |
| --- | --- |
| 20 | About 1 in 1,500 |
| 30 | About 1 in 900 |
| 35 | About 1 in 350 |
| 40 | About 1 in 100 |
| 45 | About 1 in 30 |

- **Associated medical conditions:** hypothyroidism, hearing and vision problems, obstructive sleep apnea, celiac disease, atlantoaxial instability, transient abnormal myelopoiesis in newborns, and an increased risk of acute leukemia (particularly myeloid leukemia of Down syndrome and B-cell acute lymphoblastic leukemia). Early-onset Alzheimer disease is common, partly because the gene encoding amyloid precursor protein (*APP*) lies on chromosome 21.
- **Gene dosage basis:** [Inference] features arise from the combined effect of dosage-sensitive genes on chromosome 21 and genome-wide transcriptional disturbance, and a single "critical region" does not explain the whole phenotype.

#### Other Autosomal Trisomies and Monosomies

- **Trisomy 16** is the most common trisomy in first-trimester miscarriages. Trisomies 8, 9, and 22 are seen mostly as mosaics in live births.
- **Confined placental mosaicism** is a situation where an aneuploid cell line is present in the placenta but absent (or present at low level) in the fetus. It can cause discordant prenatal screening and diagnostic results.
- **Complete monosomy** of any autosome is incompatible with survival to term; viable cases are typically mosaic or partial.

### Sex Chromosome Aneuploidy Syndromes

Sex chromosome aneuploidies are better tolerated than autosomal aneuploidies for two reasons. The Y chromosome carries few genes. Also, **X-chromosome inactivation (XCI)** silences all X chromosomes in a cell except one, using the long noncoding RNA *XIST*. The inactivated X condenses into a **Barr body**, so the number of Barr bodies in an interphase nucleus is:

$$N_{\text{Barr}} = N_X - 1$$

Some genes on the inactivated X escape silencing, including genes in the pseudoautosomal regions (for example, *SHOX*). Escape genes help explain why extra or missing X chromosomes still produce phenotypes.

| Condition | Karyotype | Approximate incidence | Barr bodies | Main features |
| --- | --- | --- | --- | --- |
| Turner syndrome | 45,X; mosaics such as 45,X/46,XX; 46,X,i(Xq); 46,X,del(X) | About 1 in 2,000 to 2,500 female births | 0 | Short stature, gonadal dysgenesis with primary ovarian insufficiency, webbed neck, lymphedema, bicuspid aortic valve, aortic coarctation, renal anomalies; typically normal intelligence with specific cognitive profile |
| Klinefelter syndrome | 47,XXY (and variants such as 48,XXXY) | About 1 in 600 to 1,000 male births | 1 | Tall stature, small firm testes, hypergonadotropic hypogonadism, infertility, gynecomastia, learning and language difficulties |
| Triple X syndrome | 47,XXX | About 1 in 1,000 female births | 2 | Often mild or no obvious features; tall stature, learning and language difficulties |
| Jacobs syndrome | 47,XYY | About 1 in 1,000 male births | 0 | Tall stature, often normal fertility, possible learning or behavioral difficulties |

**Further details**

- **Turner syndrome:** most 45,X conceptions are lost spontaneously (a figure of about 99% is commonly cited). If a Y chromosome or Y-derived material is present in a mosaic karyotype (for example, 45,X/46,XY), there is a risk of gonadoblastoma, and prophylactic gonadectomy is considered.
- **Klinefelter syndrome:** maternal and paternal meiotic errors contribute about equally. Testosterone replacement treats androgen deficiency, and testicular sperm extraction with assisted reproduction can sometimes achieve paternity.
- **Disorders of sex development with chromosomal causes:** 46,XX testicular disorder of sex development (usually from translocation of *SRY* from the Y to the X chromosome during paternal meiosis), 46,XY gonadal dysgenesis with *SRY* deletion, and ovotesticular conditions with mosaic karyotypes.

### Structural Chromosome Disorders

#### Deletion and Duplication Syndromes

| Syndrome | Chromosomal change | Key genes or mechanism | Principal features |
| --- | --- | --- | --- |
| Cri-du-chat | 5p deletion (critical region 5p15.2 to 5p15.3) | Contiguous gene deletion | High-pitched cat-like cry in infancy, microcephaly, intellectual disability, characteristic facies |
| Wolf-Hirschhorn | 4p16.3 deletion | Includes *NSD2* | "Greek warrior helmet" facies, growth restriction, seizures, intellectual disability |
| 1p36 deletion | Terminal deletion of 1p36 | Multiple genes | Hypotonia, developmental delay, seizures, cardiomyopathy; among the most common terminal deletions |
| 22q11.2 deletion (DiGeorge/velocardiofacial) | About 3 Mb typical deletion, NAHR between low-copy repeats | *TBX1* is the main candidate for cardiac and pharyngeal arch features | Conotruncal heart defects, palatal anomalies, hypocalcemia, T-cell deficiency (thymic hypoplasia), psychiatric risk (schizophrenia) |
| Williams | 7q11.23 deletion, about 1.5 to 1.8 Mb, NAHR | *ELN* (supravalvular aortic stenosis), others | Elfin facies, hypercalcemia, cardiovascular disease, outgoing personality, visuospatial deficits |
| Smith-Magenis | 17p11.2 deletion | *RAI1* | Intellectual disability, sleep disturbance, self-injurious behavior |
| Miller-Dieker | 17p13.3 deletion | *PAFAH1B1* (*LIS1*) | Lissencephaly, characteristic facies |
| Jacobsen | 11q23.3 to 11qter deletion | Multiple genes | Thrombocytopenia (Paris-Trousseau), intellectual disability, heart defects |
| Charcot-Marie-Tooth type 1A | 17p11.2 duplication | *PMP22* dosage | Demyelinating peripheral neuropathy |
| HNPP | 17p11.2 deletion | *PMP22* dosage | Recurrent pressure-induced neuropathies (reciprocal product of the duplication above) |
| *MECP2* duplication | Xq28 duplication | *MECP2* dosage | Severe intellectual disability, recurrent infections, seizures (mainly males) |
| 22q11.2 duplication | Reciprocal of 22q11.2 deletion | Dosage | Highly variable, often mild |

**Contiguous gene syndromes** (microdeletion syndromes) are conditions where the loss or gain of a segment containing several adjacent genes produces a combined phenotype. Reciprocal NAHR products (a deletion in one gamete and a duplication in another) often produce different, usually milder phenotypes.

#### Balanced Rearrangements and Their Consequences

- **Reciprocal translocation:** two non-homologous chromosomes exchange segments. Carriers form a quadrivalent at meiosis I, and the main segregation modes are alternate (balanced gametes), adjacent-1, adjacent-2, and 3:1 (usually unbalanced gametes). The recurrent translocation t(11;22)(q23;q11) is the most common constitutional non-Robertsonian translocation. It can produce offspring with Emanuel syndrome (a supernumerary derivative chromosome 22) through 3:1 segregation.
- **Robertsonian translocation:** fusion of two acrocentric chromosomes (13, 14, 15, 21, 22) at the centromeres with loss of the short arms. Carriers have 45 chromosomes. A theoretical trivalent segregation model gives six gamete types in equal proportions, but empirical risks differ greatly by sex of the carrier and the chromosomes involved.
- **Inversions:** pericentric inversion carriers can produce recombinant chromosomes with a duplication of one end and deficiency of the other (for example, recombinant chromosome 8 syndrome, inv dup del 8p). Paracentric inversion carriers rarely have viable unbalanced offspring, because crossovers in the inversion loop produce dicentric and acentric products that are usually lost.
- **Insertions:** three-break rearrangements with potentially high theoretical risk of unbalanced gametes, depending on the segment.
- **De novo balanced rearrangements:** about 6% of apparently balanced de novo rearrangements are associated with an abnormal phenotype (published estimates vary), usually through gene disruption or cryptic imbalance at breakpoints.

#### Ring Chromosomes, Isochromosomes, and Markers

- **Ring chromosome:** both ends of a chromosome are lost and the remaining ends fuse. Rings are mitotically unstable (sister chromatid exchange can form dicentric rings), producing mosaicism and variable phenotype. Ring 20 is associated with epilepsy.
- **Isochromosome:** a chromosome with two identical arms (for example, i(Xq) in Turner syndrome, i(17q) in several tumors, and i(12p) in Pallister-Killian syndrome, which shows tissue-limited mosaic tetrasomy 12p).
- **Supernumerary marker chromosomes:** small extra structurally abnormal chromosomes. The clinical consequence depends on their origin and gene content, and molecular characterization is needed.

### Parent-of-Origin Disorders: Imprinting and UPD

Imprinted genes are expressed from only one parental allele. A chromosomal disorder involving an imprinted region can therefore depend on which parent contributed the abnormality.

| Disorder | Region | Cause | Features |
| --- | --- | --- | --- |
| Prader-Willi syndrome | Paternal 15q11-q13 | Paternal deletion (about 65 to 75%), maternal UPD15 (about 20 to 30%), imprinting defect (about 1 to 3%) | Neonatal hypotonia, hyperphagia and obesity in childhood, hypogonadism, intellectual disability |
| Angelman syndrome | Maternal 15q11-q13 | Maternal deletion (about 70%), *UBE3A* mutation (about 10%), paternal UPD15, imprinting defect | Severe intellectual disability, absent speech, ataxia, seizures, happy demeanor |
| Beckwith-Wiedemann syndrome | 11p15.5 | Loss of methylation at *KCNQ1OT1* (imprinting center 2), gain of methylation at *H19/IGF2* (imprinting center 1), paternal UPD11p15 (mosaic), *CDKN1C* mutation | Overgrowth, macroglossia, abdominal wall defects, embryonal tumor risk |
| Silver-Russell syndrome | 11p15 and chromosome 7 | Loss of methylation at *H19/IGF2* imprinting center 1, maternal UPD7 | Growth restriction, relative macrocephaly, triangular face |
| Temple syndrome | Chromosome 14 | Maternal UPD14 or related epigenetic changes | Growth restriction, hypotonia, early puberty |
| Kagami-Ogata syndrome | Chromosome 14 | Paternal UPD14 or related epigenetic changes | Thoracic abnormalities (bell-shaped chest), polyhydramnios, abdominal wall defects |

**Two types of UPD:**

- **Heterodisomy:** both different homologs from one parent (usually from a meiosis I error).
- **Isodisomy:** two copies of the same homolog from one parent (from a meiosis II error or a postzygotic event). It can unmask recessive mutations (homozygosity for a mutation carried by only one parent).

Triploidy illustrates imprinting in a different way. A **diandric** triploid (extra paternal set) produces a large partial molar placenta with a poorly developed embryo. A **digynic** triploid (extra maternal set) produces a small placenta with severe asymmetric fetal growth restriction. This difference reflects the roles of paternally and maternally expressed genes in placental and embryonic growth.

### Fragile Sites and Repeat Expansion

A **fragile site** is a chromosomal locus that shows gaps or breaks under specific culture conditions. **Fragile X syndrome** is the main clinical example. It involves a CGG trinucleotide repeat expansion in the 5' untranslated region of *FMR1* at Xq27.3:

| Allele class | CGG repeat number (approximate) | Consequence |
| --- | --- | --- |
| Normal | About 5 to 44 | Stable |
| Intermediate (gray zone) | About 45 to 54 | Usually stable; can expand over generations |
| Premutation | About 55 to 200 | Fragile X-associated tremor/ataxia syndrome (FXTAS) in older carriers, fragile X-associated primary ovarian insufficiency (FXPOI); high risk of expansion to a full mutation when passed by a female |
| Full mutation | More than about 200 | Hypermethylation and silencing of *FMR1*, causing fragile X syndrome |

Fragile X syndrome is the most common inherited cause of intellectual disability, with an incidence of roughly 1 in 4,000 males and about 1 in 6,000 to 8,000 females (estimates vary). Although the cause is a single-gene repeat expansion, the cytogenetic fragile site historically gave it its classification among chromosomal conditions. Diagnosis today is by DNA testing for repeat size and methylation, not by karyotype.

### Chromosome Instability Syndromes

These are mostly single-gene recessive disorders of DNA repair, replication, or chromatid cohesion that produce abnormally high rates of chromosome breakage or rearrangement in cultured cells.

| Syndrome | Gene(s) | Cytogenetic hallmark | Main clinical features |
| --- | --- | --- | --- |
| Fanconi anemia | Multiple *FANC* genes | Increased breakage and radial figures after exposure to DNA cross-linking agents (diepoxybutane or mitomycin C) | Bone marrow failure, congenital anomalies (radial ray defects), cancer predisposition |
| Bloom syndrome | *BLM* | Greatly increased sister chromatid exchange, quadriradial figures | Growth deficiency, sun-sensitive rash, cancer predisposition |
| Ataxia-telangiectasia | *ATM* | Translocations involving chromosomes 7 and 14 (immune receptor loci) | Progressive cerebellar ataxia, telangiectasia, immunodeficiency, radiosensitivity, lymphoid malignancy |
| Nijmegen breakage syndrome | *NBN* | Chromosomal rearrangements, especially of chromosomes 7 and 14 | Microcephaly, immunodeficiency, lymphoma risk |
| Roberts syndrome | *ESCO2* | Premature centromere separation ("railroad track" appearance) | Limb and craniofacial malformations, growth restriction |
| ICF syndrome | *DNMT3B* and others | Pericentromeric instability of chromosomes 1, 9, and 16 | Immunodeficiency, centromeric instability, facial anomalies |

### Acquired Chromosomal Abnormalities in Disease

Chromosomal abnormalities that arise in somatic cells are a defining feature of many cancers. They are not inherited, but they illustrate the same dosage and fusion mechanisms.

| Abnormality | Disease | Consequence |
| --- | --- | --- |
| t(9;22)(q34;q11.2), Philadelphia chromosome | Chronic myeloid leukemia | *BCR::ABL1* fusion creates a constitutively active tyrosine kinase; imatinib targets it |
| t(15;17)(q24;q21) | Acute promyelocytic leukemia | *PML::RARA* fusion; treated with all-trans retinoic acid and arsenic trioxide |
| t(8;14)(q24;q32) | Burkitt lymphoma | *MYC* placed under an immunoglobulin heavy chain enhancer |
| Hyperdiploidy or hypodiploidy | Acute lymphoblastic leukemia | Different prognostic groups |
| Chromosomal instability with aneuploidy | Many solid tumors | Gain of oncogene copies and loss of tumor suppressor copies |

### Genotype-Phenotype Mechanisms

1. **Dosage imbalance:** trisomy and monosomy alter expression of many genes in proportion, and multiprotein complexes are particularly sensitive to imbalance.
2. **Haploinsufficiency and triplosensitivity:** a single gene whose half or 1.5-fold dosage is sufficient to disturb function (for example, *ELN* in Williams syndrome, *PMP22* in neuropathy).
3. **Gene disruption or fusion:** a breakpoint can inactivate a gene or fuse two genes.
4. **Position effect:** relocation of a gene near heterochromatin (silencing) or enhancers (activation), including disruption of topologically associating domain boundaries.
5. **Unmasking of recessive alleles:** a deletion exposes a recessive mutation on the other homolog (pseudodominance), and isodisomy can produce homozygosity.
6. **Imprinting imbalance:** loss or duplication of the active parental allele of an imprinted gene.
7. **Mosaicism:** the proportion and distribution of abnormal cells modulate severity, so mosaic phenotypes are often milder and more variable.
8. **Incomplete penetrance and variable expressivity:** common for recurrent microdeletions (for example, 22q11.2 and 16p11.2), so identical changes can produce different phenotypes. [Inference] Modifier genes and second-hit variants probably contribute.

**Key Points**

- The severity of a chromosomal disorder tracks the amount and gene content of the imbalanced region, not only its size.
- Autosomal aneuploidy is poorly tolerated because no global dosage compensation exists for autosomes, while X chromosome inactivation buffers sex chromosome aneuploidy.
- Mosaic and UPD cases can have atypical or milder phenotypes, which complicates diagnosis.

### Diagnosis and Screening

```mermaid
flowchart TD
    IND["Clinical indication: prenatal, miscarriage, developmental delay, infertility, malignancy"] --> Q{"Type of abnormality suspected"}
    Q --> NUMQ["Whole-chromosome number change"]
    Q --> CNVQ["Submicroscopic copy-number change"]
    Q --> BALQ["Balanced rearrangement"]
    Q --> IMPQ["Imprinting disorder or UPD"]
    NUMQ --> T1["Karyotype, QF-PCR, interphase FISH"]
    CNVQ --> T2["Chromosomal microarray, MLPA, sequencing"]
    BALQ --> T3["Karyotype, optical genome mapping, genome sequencing"]
    IMPQ --> T4["Methylation-specific assays, SNP array, UPD testing"]
    T1 --> CONF["Confirm result and define mechanism"]
    T2 --> CONF
    T3 --> CONF
    T4 --> CONF
    CONF --> PAR["Parental testing if inherited rearrangement suspected"]
    PAR --> GC["Genetic counseling and recurrence risk estimate"]
```

#### Prenatal Screening

| Test | Timing | What it measures | Notes |
| --- | --- | --- | --- |
| First-trimester combined screening | About 10 to 14 weeks | Nuchal translucency by ultrasound, free beta-hCG, PAPP-A | Risk estimate for trisomy 21, 18, 13 |
| Quadruple screen | About 15 to 22 weeks | AFP, hCG, unconjugated estriol, inhibin A | Trisomy 21 typically shows higher hCG and inhibin A with lower AFP and estriol; trisomy 18 typically shows low values of all markers |
| NIPT (cell-free DNA) | From about 10 weeks | Chromosome read counts of cell-free DNA in maternal plasma | High sensitivity for trisomy 21 (above 99% in studies); screening, not diagnostic |
| Detailed fetal ultrasound | About 18 to 22 weeks | Structural anomalies | Soft markers and major malformations raise suspicion of aneuploidy |

#### Diagnostic Tests

| Test | Sample and timing | Resolution or use | Limitation |
| --- | --- | --- | --- |
| Karyotype (G-banding) | Cultured cells from chorionic villus sampling (about 10 to 13 weeks), amniotic fluid (about 15 weeks onward), blood, or tissue | About 5 to 10 Mb; shows numerical and large structural changes, including balanced rearrangements | Needs dividing cells; misses small imbalances |
| QF-PCR | Uncultured cells | Rapid copy-number test for chromosomes 13, 18, 21, X, and Y | Targeted only |
| FISH | Interphase or metaphase cells | Locus-specific probes for microdeletions, translocations, and rapid aneuploidy | Targeted only |
| Chromosomal microarray (array CGH or SNP array) | DNA | Tens to hundreds of kb copy-number resolution; SNP arrays also show regions of homozygosity | Cannot detect balanced rearrangements |
| MLPA and methylation-specific MLPA | DNA | Exon- or locus-level copy number; imprinting methylation status (for example, 15q11-q13) | Targeted only |
| Genome and long-read sequencing, optical genome mapping | DNA | Base-pair or structural-variant resolution, including balanced rearrangements | Cost, interpretation, repetitive regions |
| Preimplantation genetic testing (PGT-A, PGT-SR) | Embryo biopsy | Aneuploidy or structural imbalance screening of embryos | Mosaic embryos complicate interpretation; clinical benefit is debated |

**Positive predictive value (PPV) of a screening test.** A positive screening result is more likely to be a true positive when the condition is more common. For sensitivity $Se$, specificity $Sp$, and prevalence $\pi$:

$$\text{PPV} = \frac{Se \cdot \pi}{Se \cdot \pi + (1 - Sp)(1 - \pi)}$$

Screening tests can also be combined with prior risk using odds:

$$\text{posterior odds} = \text{prior odds} \times LR$$

where $LR$ is the likelihood ratio from the test result (for example, the maternal-age risk is the prior, and a nuchal translucency measurement and serum markers each contribute a likelihood ratio).

### Genetic Counseling and Recurrence Risk

The following recurrence risks are commonly cited empirical estimates. They vary by study, by the specific rearrangement, and by the sex of the carrier, so individual counseling should use case-specific data.

| Situation | Approximate recurrence or transmission risk |
| --- | --- |
| Previous child with free trisomy 21 (parents with normal karyotypes) | About 1%, or the maternal-age risk if higher |
| Parent is a carrier of a Robertsonian translocation 14;21 | Empirical risk of an affected child is commonly cited at about 10 to 15% for female carriers and under about 5% for male carriers |
| Parent carries a 21;21 Robertsonian translocation | Essentially 100% of viable conceptions are trisomic (or monosomic and lost), apart from rare rescue events |
| Parent carries a balanced reciprocal translocation | Variable, from low to over 20%, depending on the chromosomes and breakpoints, and on how the family was ascertained |
| Parent carries a pericentric inversion | Commonly cited at about 5 to 10% when ascertained through an affected child and lower (about 1 to 3%) when found incidentally; depends strongly on the size of the inverted segment |
| Parent with a paracentric inversion | Low risk of viable unbalanced offspring |
| De novo structural abnormality in the child with normal parental karyotypes | Low, but not zero, because of possible germline mosaicism |
| Mosaic parent (for example, Turner mosaic) | Depends on gonadal involvement and is difficult to predict |

**Counseling principles:**

- Provide balanced information that is non-directive and respects reproductive autonomy.
- Distinguish screening from diagnostic tests, and explain false positives and false negatives.
- Offer parental karyotyping or microarray when an unbalanced rearrangement could be inherited.
- Discuss reproductive options, including prenatal diagnosis, PGT, and donor gametes.
- Explain variable expressivity and incomplete penetrance for recurrent copy-number variants, and the possibility of variants of uncertain significance on microarray.

### Management Principles

There is no cure for the underlying chromosomal change. Management is supportive and multidisciplinary, centered on surveillance and treatment of known complications.

| Disorder | Examples of management |
| --- | --- |
| Down syndrome | Early cardiac evaluation, hearing and vision screening, thyroid and celiac screening, developmental and educational support |
| Turner syndrome | Growth hormone therapy, estrogen replacement for puberty induction and maintenance, cardiac and renal imaging, fertility counseling (assisted reproduction with donor oocytes in many cases) |
| Klinefelter syndrome | Testosterone replacement in adolescence and adulthood when indicated, educational support, fertility options |
| Prader-Willi syndrome | Early feeding support, strict dietary and environmental control of food access, growth hormone therapy, multidisciplinary behavioral care |
| 22q11.2 deletion | Cardiac repair if needed, calcium monitoring, immune assessment, speech and psychiatric support |
| Fanconi anemia | Hematologic monitoring, hematopoietic stem cell transplantation, cancer surveillance |
| Philadelphia-positive leukemia | Tyrosine kinase inhibitors such as imatinib |

### Worked Examples

#### Example 1: Interpreting ISCN Karyotypes

The International System for Human Cytogenomic Nomenclature (ISCN) writes chromosome number, then sex chromosomes, then abnormalities.

| Karyotype | Interpretation |
| --- | --- |
| `47,XX,+21` | Female with trisomy 21 (Down syndrome) |
| `47,XY,+18` | Male with trisomy 18 (Edwards syndrome) |
| `45,X` | Turner syndrome (no Barr bodies expected) |
| `47,XXY` | Klinefelter syndrome (one Barr body expected) |
| `46,XX,del(5)(p15.2)` | Female with terminal deletion of 5p distal to band 5p15.2 (cri-du-chat) |
| `45,XX,der(14;21)(q10;q10)` | Female carrier of a balanced Robertsonian translocation |
| `46,XX,der(14;21)(q10;q10),+21` | Female with translocation Down syndrome |
| `46,X,i(X)(q10)` | Isochromosome for the long arm of X, a Turner syndrome karyotype |
| `45,X/46,XX` | Mosaic Turner syndrome: two cell lines |
| `69,XXY` | Triploidy |

#### Example 2: Counting Barr Bodies and Chromosomes

For a nucleus with karyotype 48,XXXY, $N_X = 3$, so $N_{\text{Barr}} = 3 - 1 = 2$ Barr bodies are expected in an interphase nucleus. For 47,XXY, $N_{\text{Barr}} = 1$. For 45,X, $N_{\text{Barr}} = 0$.

#### Example 3: Origin of Trisomy by Marker Analysis

A child with trisomy 21 inherits two different maternal alleles at a polymorphic marker located near the centromere of chromosome 21. Heterozygosity for centromere-proximal markers indicates a **meiosis I** error, because the two homologs failed to separate. If the two maternal copies were identical at centromere-proximal markers (homozygous), the error points to **meiosis II**. Crossovers between the marker and the centromere can obscure this inference, so markers close to the centromere give the clearest answer.

#### Example 4: Predictive Value of a Positive NIPT Result

Assume sensitivity of 0.99 and specificity of 0.999 (illustrative values), and use the maternal-age prevalences from the Down syndrome table.

```python
def ppv(se: float, sp: float, prevalence: float) -> float:
    """Positive predictive value of a screening test."""
    true_pos = se * prevalence
    false_pos = (1.0 - sp) * (1.0 - prevalence)
    return true_pos / (true_pos + false_pos)

SE, SP = 0.99, 0.999
cases = [(20, 1500), (30, 900), (35, 350), (40, 100), (45, 30)]

for age, denom in cases:
    pi = 1.0 / denom
    print(f"age {age}  prevalence=1/{denom:<5} PPV={ppv(SE, SP, pi):.3f}")
```

**Output**



```
age 20  prevalence=1/1500  PPV=0.398
age 30  prevalence=1/900   PPV=0.524
age 35  prevalence=1/350   PPV=0.739
age 40  prevalence=1/100   PPV=0.909
age 45  prevalence=1/30    PPV=0.972
```

Even with high sensitivity and specificity, a positive screening result in a young, low-prevalence population is a true positive only a little over a third to a half of the time, so a diagnostic test (chorionic villus sampling or amniocentesis) is needed to confirm. The real-world performance of any test depends on the specific assay, the fetal DNA fraction, mosaicism, and the population.

#### Example 5: Gene Dosage Ratios

| Chromosome state | Copies of a gene | Dosage relative to diploid |
| --- | --- | --- |
| Disomy | 2 | $\frac{2}{2} = 1.0$ |
| Trisomy | 3 | $\frac{3}{2} = 1.5$ |
| Monosomy | 1 | $\frac{1}{2} = 0.5$ |
| Tetrasomy | 4 | $\frac{4}{2} = 2.0$ |

Dosage alone does not determine the phenotype, because feedback regulation, compensation, and protein-complex stoichiometry buffer or amplify the effect.

### Common Misconceptions and Pitfalls

**Key Points**

- A chromosomal disorder is not necessarily inherited. Most numerical abnormalities and many structural ones arise de novo.
- Down syndrome is not caused by a parental "defect" in most cases. It is generally a random meiotic error whose risk rises with maternal age.
- "Balanced" does not always mean "harmless." A breakpoint can disrupt a gene, and carriers can produce unbalanced gametes.
- A normal karyotype does not exclude a submicroscopic deletion or duplication. A normal microarray does not exclude a balanced rearrangement or a repeat expansion.
- NIPT is a screening test, and a positive result needs diagnostic confirmation. A normal NIPT result lowers but does not eliminate risk, and it does not exclude all chromosomal abnormalities.
- Fragile X syndrome is detected by DNA analysis of repeat size and methylation, not by routine karyotype.
- Mosaic results (in blood, amniotic fluid, or placenta) require careful interpretation, because the cells tested may not represent the whole individual.
- Sex chromosome aneuploidies are milder than autosomal aneuploidies but are not necessarily asymptomatic. Many cases are never diagnosed.
- Recurrence risks quoted in textbooks are averages. The risk for a particular family depends on the specific rearrangement, the carrier's sex, and how the family was ascertained.

**Conclusion**

Chromosomal disorders arise from numerical or structural changes that alter gene dosage, disrupt genes, or upset imprinting. Their origins include meiotic nondisjunction (especially in maternal meiosis, with an age effect), mis-repair of broken chromosomes, recombination between repeats (NAHR), segregation of parental balanced rearrangements, trisomy rescue leading to uniparental disomy, and inherited defects of chromosome maintenance. The clinical spectrum ranges from the autosomal trisomies and sex chromosome aneuploidies to recurrent microdeletion syndromes, imprinting disorders, and chromosome instability syndromes. Accurate diagnosis relies on matching the method (karyotype, FISH, microarray, methylation testing, sequencing) to the type of abnormality. Interpretation of screening results depends on prior risk, and counseling relies on empirical recurrence data. These concepts link classical chromosome genetics to prenatal diagnosis, pediatrics, reproductive medicine, and cancer genetics.

**Related Topics**

- Nondisjunction and meiotic segregation errors
- Chromosome banding, karyotyping, and ISCN nomenclature
- X-chromosome inactivation and dosage compensation
- Genomic imprinting and uniparental disomy
- Microdeletion and microduplication syndromes
- Robertsonian and reciprocal translocation segregation
- Copy-number variation and segmental duplications
- Trinucleotide repeat expansion disorders
- DNA repair and chromosome instability syndromes
- Cancer cytogenetics and fusion oncogenes
- Prenatal screening, NIPT, and preimplantation genetic testing
- Genetic counseling and risk communication
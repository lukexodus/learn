## Genomic Imprinting Mechanisms


### Overview

**Genomic imprinting** is an epigenetic phenomenon in which a gene is expressed in a **parent-of-origin-specific** manner. For an imprinted gene, one of the two inherited alleles is silenced (or strongly repressed) according to whether it came from the mother or the father, even though the DNA sequences of the two alleles may be identical. Genes expressed only from the maternal allele are called **maternally expressed genes (MEGs)**, and those expressed only from the paternal allele are **paternally expressed genes (PEGs)**.

Imprinting is found in therian mammals (marsupials and eutherians), flowering plants (in the endosperm), and some insects. It is not found in monotremes in the canonical form seen in therians, and it is absent in most other vertebrates.

| Property | Description |
| --- | --- |
| Number of imprinted genes | Roughly 100–200 well-supported imprinted genes in mouse and human (counts depend on tissue and criteria); many are in clusters |
| Typical organization | Clusters of 2–15 genes spanning from a few hundred kilobases to over 1 Mb, controlled by a single imprinting control region (ICR) |
| Key epigenetic mark | Allele-specific DNA methylation at **differentially methylated regions (DMRs)** |
| Biological themes | Fetal and placental growth, nutrient allocation, neurological function, metabolism |
| Evolutionary explanation (leading hypothesis) | Parental conflict (kinship) theory: paternal alleles favor greater resource extraction from the mother, maternal alleles favor restraint |

**Key Points**

- Imprints are **established in the germline** (gametogenesis), **maintained** through fertilization and the genome-wide reprogramming of the pre-implantation embryo, **read** in somatic tissues, and **erased** in primordial germ cells (PGCs) before being re-established.
- Most imprinted loci are controlled by a **germline DMR (gDMR)**, also called an imprinting control region (ICR), which carries methylation inherited from one gamete.
- Two main classes of imprinted clusters exist: those with an **insulator** mechanism (for example, *H19/IGF2*) and those with a **long noncoding RNA (lncRNA)** mechanism (for example, *Kcnq1ot1*, *Airn*, *Nespas*).
- A distinct class of **non-canonical (H3K27me3-dependent) imprints** exists, particularly in the placenta.
- Imprinting disorders (Prader–Willi, Angelman, Beckwith–Wiedemann, Silver–Russell, and others) result from loss, gain, or biallelic expression of imprinted genes.

### The Imprinting Life Cycle

```mermaid
flowchart TD
    A["Primordial germ cells: erasure of parental imprints"] --> B["Gametogenesis: sex-specific establishment of gDMR methylation"]
    B --> C["Sperm: paternal imprints"]
    B --> D["Oocyte: maternal imprints"]
    C --> E["Fertilization"]
    D --> E
    E --> F["Pre-implantation reprogramming: genome-wide demethylation; imprints protected"]
    F --> G["Implantation: de novo methylation of the rest of the genome"]
    G --> H["Somatic tissues: imprints maintained and read as monoallelic expression"]
    G --> A
```

#### Stage 1: Erasure in Primordial Germ Cells

PGCs are specified in the epiblast of the embryo and migrate to the genital ridge. During this migration, DNA methylation is erased genome-wide, including at imprinted DMRs, through a combination of passive dilution (repression of DNMT1/UHRF1 maintenance) and active demethylation (**TET1/TET2** oxidation of 5mC and subsequent replication-coupled dilution or base excision repair). Erasure is essentially complete by about embryonic day 13.5 in mice. Erasure ensures that imprints can be reset in accordance with the sex of the individual, not that of the grandparent from whom the allele was inherited.

#### Stage 2: Establishment in the Germline

Imprint establishment occurs after sex determination and is sex-specific:

| Feature | Male germline | Female germline |
| --- | --- | --- |
| Timing | Prospermatogonia (fetal stage), before birth, completed in mitotic arrest | Growing oocytes, postnatally, during the growth phase of prophase I arrest |
| DMRs methylated | Few (in mice, three well-defined paternal gDMRs: *H19/Igf2* IG-DMR, *Rasgrf1*, and *Dlk1-Gtl2* IG-DMR) | Many (around 20 or more maternal gDMRs in mice, and the majority of known imprinted clusters) |
| Enzymes | DNMT3A, DNMT3L (with DNMT3C in mouse male germline for retrotransposons) | DNMT3A, DNMT3L |
| Targeting mechanism | Less well understood; involves chromatin features and transcription factors | **Transcription through the DMR** |

**Oocyte mechanism: transcription-coupled methylation.** In growing oocytes, many maternal gDMRs lie within or downstream of transcription units (for example, the *Nesp–Gnas* and *Kcnq1* loci). Transcription deposits **H3K36me3** across gene bodies through **SETD2**. The PWWP domain of **DNMT3A** reads H3K36me3, and DNMT3L stimulates its activity. Meanwhile, **H3K4 demethylation** by KDM1B (LSD1B) removes H3K4me2/3, which would otherwise block the ADD domain of DNMT3A/DNMT3L. Together, these events methylate the gDMR in oocytes. Deleting the upstream promoter or terminating transcription before the DMR prevents methylation at the corresponding gDMR in transgenic and knockout studies.

**Sperm mechanism.** Paternal gDMR establishment is less dependent on transcription through the DMR. It involves DNMT3A/DNMT3L, histone modifications such as H3K9 methylation and H3K36 methylation, **piRNA pathway** elements in some contexts (for repeats), and DNA-binding proteins. The exact targeting rules remain less defined than for the oocyte **[Inference]**.

**CpG density and CpG islands.** Most gDMRs are CpG islands. Methylation of the gDMR in one gamete but not the other is the primary imprint. Note that a methylated CpG island is the exception, since most CpG islands are unmethylated.

#### Stage 3: Protection and Maintenance After Fertilization

After fertilization, the paternal genome undergoes rapid active demethylation (largely by **TET3**), while the maternal genome is passively diluted over cleavage divisions. Imprinted gDMRs must resist this reprogramming. The mechanism involves:

1. **ZFP57 and ZFP445**: KRAB zinc finger proteins that recognize the methylated hexanucleotide motif **TGCCGC** (ZFP57) in imprinted DMRs and bind in a methylation-dependent manner.
2. **TRIM28 (KAP1/TIF1β)**: A corepressor recruited by ZFP57 that assembles a heterochromatin-like complex.
3. **SETDB1** (deposits H3K9me3), **HP1**, **NuRD**, and **DNMT1/UHRF1** recruited by TRIM28 to maintain DNA methylation.
4. **DPPA3 (STELLA/PGC7)**: Binds H3K9me2-marked chromatin and prevents TET3-mediated oxidation at some maternal imprints and the paternal *H19* DMR.
5. **Maintenance DNMT1**, in a special oocyte-derived form (DNMT1o) and the somatic form, restores methylation on the daughter strand through every pre-implantation division.

Loss of ZFP57 (maternal-zygotic) causes partial loss of imprint methylation at many loci and embryonic lethality in mice, and human *ZFP57* mutations cause transient neonatal diabetes with multi-locus imprinting disturbance.

#### Stage 4: Somatic Maintenance and Reading

Throughout life, imprints are copied by DNMT1 after each replication. The imprint is "read" by readers and effectors that produce allele-specific expression.

### Mechanisms by Which the Imprint Controls Gene Expression

#### Mechanism 1: Insulator Model (the *H19/IGF2* Locus)

The paradigm is the human 11p15.5 / mouse distal chromosome 7 domain with the reciprocally imprinted genes *Igf2* (paternally expressed, growth-promoting) and *H19* (maternally expressed lncRNA).

- The **ICR (also called H19 DMR or IC1)** lies upstream of *H19* and contains multiple binding sites for the insulator protein **CTCF**.
- On the **maternal allele**, the ICR is unmethylated. CTCF binds and forms an insulator that blocks the *Igf2* promoter from contacting enhancers downstream of *H19*. The enhancers instead activate *H19*. *Igf2* is silent.
- On the **paternal allele**, the ICR is methylated, which prevents CTCF binding. The enhancers therefore reach *Igf2* and activate it, while *H19* is silenced by methylation spreading to its promoter.

| Allele | ICR methylation | CTCF binding | *Igf2* | *H19* |
| --- | --- | --- | --- | --- |
| Maternal | Unmethylated | Bound (insulator active) | Off | On |
| Paternal | Methylated | Not bound | On | Off |

```mermaid
flowchart LR
    subgraph Maternal allele
    M1["ICR unmethylated"] --> M2["CTCF binds ICR"]
    M2 --> M3["Enhancers blocked from Igf2"]
    M3 --> M4["H19 expressed, Igf2 silent"]
    end
    subgraph Paternal allele
    P1["ICR methylated"] --> P2["CTCF cannot bind"]
    P2 --> P3["Enhancers contact Igf2 promoter"]
    P3 --> P4["Igf2 expressed, H19 silent"]
    end
```

The 5mC-sensitive binding of CTCF is a well-defined example of DNA methylation directly blocking a DNA-binding factor. In addition to the insulator, *H19* RNA is a precursor of microRNA miR-675, which has been proposed to limit growth, and *H19* RNA may have other functions whose significance is still debated.

#### Mechanism 2: lncRNA-Mediated Silencing in *cis*

Many imprinted clusters contain a large antisense or noncoding RNA expressed from one parental allele only. Expression of this lncRNA is controlled by the gDMR (often the lncRNA promoter lies in the DMR), and the lncRNA silences neighboring genes on the same chromosome in *cis*.

| Locus | ICR / gDMR | Imprinted lncRNA | Silenced genes (on the expressing allele) |
| --- | --- | --- | --- |
| *Igf2r/Airn* (mouse chr 17) | Maternally methylated promoter of *Airn* (Igf2r DMR2) | *Airn* (paternally expressed) | *Igf2r*, *Slc22a2*, *Slc22a3* on the paternal allele |
| *Kcnq1/Kcnq1ot1* (11p15.5 IC2 / KvDMR1) | Maternally methylated KvDMR | *Kcnq1ot1* (paternally expressed) | *Cdkn1c*, *Kcnq1*, *Phlda2*, *Slc22a18*, others in *cis* |
| *Gnas* locus | Maternally methylated *Nespas* and *Gnas* A/B DMRs | *Nespas* (paternally expressed) | *Nesp* (and other transcripts) regulated reciprocally |
| *Snrpn / Ube3a-ATS* (Prader–Willi/Angelman region) | PWS-IC (maternally methylated at *SNRPN* promoter) | *UBE3A-ATS*, a very long antisense transcript from the paternal allele | Silences paternal *Ube3a* in neurons |

Proposed mechanisms for the lncRNA effect:

- **Transcriptional interference**: Transcription of the lncRNA through or over the promoter of a neighboring gene prevents the initiation of the sense gene (for example, *Airn* silencing of *Igf2r*, where the act of transcription rather than the RNA product appears to be critical).
- **Recruitment of repressive complexes**: *Kcnq1ot1* and *Airn* have been reported to interact with the histone methyltransferase **G9a (EHMT2)** and with PRC2 or PRC1 components, depositing H3K9me2 and H3K27me3 on the neighboring genes. Whether specific RNA–protein interactions are required, versus transcription alone, differs by locus and is still debated **[Unverified]**.
- **Nuclear compartmentalization**: *Kcnq1ot1* RNA is reported to coat and tether chromatin to a repressive nuclear compartment near the nucleolus or lamina.

Prader–Willi Syndrome and Angelman Syndrome share the 15q11–q13 region but depend on parent-of-origin: *UBE3A* is expressed only from the maternal allele in mature neurons because the paternal allele is silenced by the long antisense transcript *UBE3A-ATS*, which originates from the paternally expressed *SNRPN* host transcript. Loss of the maternal copy gives Angelman syndrome, and loss of the paternal 15q11–q13 gives Prader–Willi syndrome.

#### Mechanism 3: Histone Modification-Based and Polycomb-Dependent Imprints

Some imprinted genes are not controlled by a germline DNA methylation mark but by **maternally inherited H3K27me3** established in the growing oocyte by PRC2. These **non-canonical imprints** (for example, *Xist*, *Gab1*, *Sfmbt2*, *Slc38a4*, *Jade1*) persist into the pre-implantation embryo as H3K27me3 on the maternal allele, repress that allele, and are then converted or maintained in extra-embryonic tissues (placenta). In the embryo proper, the imprint is largely lost, so these genes become biallelically expressed in epiblast-derived tissues. Imprinted *Xist* explains the paternal X-inactivation of the mouse extra-embryonic lineages, whereas humans lack imprinted X inactivation.

#### Mechanism 4: Secondary (Somatic) DMRs

Besides gDMRs, clusters contain **somatic DMRs (sDMRs)** that acquire parent-specific methylation after fertilization, usually secondary to the primary imprint and dependent on it (for example, the *Igf2* promoters and *H19* promoter). They stabilize the allelic expression pattern.

#### Mechanism 5: Other Local Regulators

- **Transcriptional-factor boundaries and enhancer competition**: Allele-specific looping of enhancers to different promoters, as at *H19/Igf2* and *Dlk1/Meg3*.
- **Alternative promoters**: At *Gnas*, multiple promoters with their own DMRs produce *Nesp*, *Gnasxl*, *Gnas exon 1A*, and *Gnas* with different imprinting, giving tissue-specific allelic outputs.
- **Tissue-specific imprinting**: Some genes are imprinted only in specific tissues (for example, *Ube3a* in neurons, *Igf2* in most tissues but not in the choroid plexus or adult liver), reflecting cell-type-dependent regulation of the antisense transcript or enhancers.

### Mouse Imprinting Control Regions: Summary Table

| Cluster | ICR / gDMR | Methylated allele | Expressed genes (parent) | Main mechanism |
| --- | --- | --- | --- | --- |
| *H19/Igf2* | H19 DMR (IG-DMR upstream of *H19*) | Paternal | *Igf2* (P); *H19* (M) | CTCF insulator |
| *Dlk1–Dio3* | IG-DMR (paternally methylated) | Paternal | *Dlk1*, *Rtl1*, *Dio3* (P); *Meg3*/*Gtl2*, *Rian*, *Mirg* (M) | lncRNA / enhancers / long-range regulation |
| *Rasgrf1* | Paternal DMR upstream of *Rasgrf1* | Paternal | *Rasgrf1* (P) | Repeat-element-driven methylation; also involves a transposon-derived piRNA-like mechanism (reported) |
| *Kcnq1* | KvDMR1 (IC2) | Maternal | *Cdkn1c*, *Kcnq1*, *Phlda2* (M); *Kcnq1ot1* (P) | lncRNA |
| *Igf2r/Airn* | Airn promoter DMR | Maternal | *Igf2r* (M); *Airn* (P) | lncRNA, transcriptional interference |
| *Snrpn* | PWS-IC | Maternal | *Snrpn*, *Mkrn3*, *Necdin*, *Ndn* (P); *Ube3a* (M, in neurons) | lncRNA (*Ube3a-ATS*) |
| *Gnas* | *Nespas* and *Gnas* A/B DMRs | Maternal | *Gnasxl*, *Nespas* (P); *Nesp*, *Gnas* (M) | lncRNA, alternative promoters |

(M = maternally expressed, P = paternally expressed.)

### Writers, Readers, and Erasers: Summary

| Role | Factors | Function |
| --- | --- | --- |
| **Writers** | DNMT3A, DNMT3L, DNMT3C (mouse), SETD2, KDM1B | Establish gDMR methylation in the germline |
| **Maintainers** | DNMT1, UHRF1, ZFP57/ZFP445, TRIM28, SETDB1, HP1, DPPA3 | Protect and copy imprints after fertilization |
| **Erasers** | TET1/2 (PGCs), TET3 (zygote), passive dilution via loss of DNMT1/UHRF1 | Remove imprints during PGC reprogramming |
| **Readers** | CTCF (methylation-sensitive), MBD proteins (MeCP2, MBD2 and others), ZFP57 | Translate allelic methylation into allelic expression |
| **Effectors** | lncRNAs (*Airn*, *Kcnq1ot1*, *Ube3a-ATS*), G9a, PRC1/PRC2 | Silence neighboring genes in *cis* |

### Quantifying Allelic Expression and Imprinting

Allele-specific expression is usually measured by RNA-seq or pyrosequencing across a transcribed SNP. The **allelic ratio** is:

$$r = \frac{N_{\text{ref}}}{N_{\text{ref}} + N_{\text{alt}}}$$

where $N_{\text{ref}}$ and $N_{\text{alt}}$ are read counts for the reference and alternative alleles. A gene is called imprinted if $r$ is significantly skewed away from 0.5, in a parent-specific direction, in reciprocal crosses. In reciprocal crosses of two mouse strains (A × B and B × A), true imprinting shows the same parental allele silenced regardless of strain, while strain-specific effects (genetic *cis* variation) switch the skew with strain.

A **parent-of-origin expression index** can be computed as:

$$\text{PoO} = \frac{N_{\text{mat}} - N_{\text{pat}}}{N_{\text{mat}} + N_{\text{pat}}}$$

with values near +1 for maternally expressed and near −1 for paternally expressed genes.

**Example**

Consider reciprocal cross reads at one SNP in a tissue:

| Cross (mother × father) | Maternal reads | Paternal reads |
| --- | --- | --- |
| A × B | 480 | 20 |
| B × A | 470 | 30 |

$$\text{PoO}_{A \times B} = \frac{480 - 20}{500} = 0.92, \qquad \text{PoO}_{B \times A} = \frac{470 - 30}{500} = 0.88$$

Both crosses give strongly positive values, which points to a maternally expressed imprinted gene, independent of strain. A small residual paternal signal (about 4–6%) is common and may reflect incomplete imprinting, contamination by non-imprinted cell types, or technical error.

```python
def poo_index(maternal_reads, paternal_reads):
    total = maternal_reads + paternal_reads
    return (maternal_reads - paternal_reads) / total


crosses = {
    "A x B": (480, 20),
    "B x A": (470, 30),
}

for name, (mat, pat) in crosses.items():
    print(f"{name}: PoO = {poo_index(mat, pat):+.2f}")
```

**Output**



```
A x B: PoO = +0.92
B x A: PoO = +0.88
```

In practice, statistical testing (for example, a binomial or beta-binomial test with multiple-testing correction) and replicate-aware models are used, and tissue and developmental stage must be considered because imprinting can be tissue-specific.

### Imprinting in Humans and Disease

| Disorder | Locus | Typical cause | Phenotype highlights |
| --- | --- | --- | --- |
| **Prader–Willi syndrome (PWS)** | 15q11–q13, paternally expressed genes | Paternal deletion (about 70%), maternal uniparental disomy (UPD, about 25–30%), or imprinting center defects (a few percent) | Neonatal hypotonia, hyperphagia and obesity, intellectual disability |
| **Angelman syndrome (AS)** | 15q11–q13, *UBE3A* (maternally expressed in neurons) | Maternal deletion, paternal UPD, imprinting defects, or *UBE3A* mutations | Severe developmental delay, absent speech, ataxia, seizures, happy demeanor |
| **Beckwith–Wiedemann syndrome (BWS)** | 11p15.5 | Loss of methylation at IC2 (KvDMR, most common), gain of methylation at IC1 (H19 DMR), paternal UPD, or *CDKN1C* mutation | Overgrowth, macroglossia, abdominal wall defects, embryonal tumor risk |
| **Silver–Russell syndrome (SRS)** | 11p15.5 and 7 | Loss of methylation at IC1 (H19 DMR) or maternal UPD7 | Growth restriction, relative macrocephaly |
| **Temple and Kagami–Ogata syndromes** | 14q32 | Maternal UPD14 (Temple); paternal UPD14 (Kagami–Ogata) | Growth and developmental anomalies |
| **Pseudohypoparathyroidism type 1B** | *GNAS* | Loss of maternal methylation | Hormone resistance |
| **Transient neonatal diabetes mellitus (TNDM)** | 6q24 (*PLAGL1/HYMAI*) | Paternal duplication, paternal UPD6, or maternal hypomethylation | Neonatal diabetes that resolves in infancy |
| **Multi-locus imprinting disturbance (MLID)** | Multiple | Mutations in maternal-effect genes (for example, *ZFP57*, *NLRP2*, *NLRP5*, *NLRP7*, *KHDC3L*, *PADI6*) | Variable; also involved in recurrent molar pregnancies (*NLRP7*, *KHDC3L*) |

**Molecular classes of imprinting disorders:**

1. **Deletions or point mutations** in a parental allele or ICR.
2. **Uniparental disomy (UPD)**: both copies of a chromosome from one parent.
3. **Epimutations**: Loss or gain of methylation without sequence change.
4. **Mutations in trans-acting factors** (*ZFP57*, maternal-effect genes).

**Cancer.** Loss of imprinting (LOI) at *IGF2* (biallelic expression through loss of *H19* ICR insulation or hypermethylation) is common in Wilms tumor, colorectal cancer, and others. Imprinted genes also act as growth regulators in tumors.

**Assisted reproductive technology (ART).** Some studies report a modestly increased incidence of BWS, Angelman syndrome, and other imprinting disorders after ART, though absolute risks are low and whether the cause is the procedure or the underlying infertility has been difficult to separate. Counseling is based on current literature, which should be checked for updates.

### Evolution and Function of Imprinting

- **Parental conflict (kinship) hypothesis**: In species where the mother provides resources, paternal alleles benefit from extracting more resources for the offspring, whereas maternal alleles benefit from conservative allocation because the mother's resources are shared among offspring that may have different fathers. This predicts that PEGs tend to promote growth (*Igf2*, *Peg3*, *Rtl1*) and MEGs tend to restrict it (*Igf2r*, *Cdkn1c*, *H19*). Many imprinted genes fit this pattern but others do not.
- **Placental and brain focus**: Imprinted genes are heavily expressed in the placenta and hypothalamus, regulating nutrient exchange, metabolism, feeding behavior, and maternal care.
- **Coadaptation and other hypotheses**: Mother–offspring coadaptation, ovarian time bomb, and host defense hypotheses have been proposed, and none fully explains all imprinted genes.
- **Origin from retrotransposon defense**: Some imprinted domains arise from retrotransposed gene copies (for example, *Peg10*, *Rtl1*) and ICRs may derive from host defense systems that methylate foreign DNA.
- **Species differences**: Many but not all imprinted genes are shared between mouse and human. Some are species-specific or have different tissue patterns (for example, *Igf2r* is imprinted in mouse but largely not in human), and the placenta shows more differences.

### Plants

Imprinting in flowering plants occurs mainly in the **endosperm**, a triploid tissue with two maternal and one paternal genome copies.

- **DEMETER (DME)**: A DNA glycosylase expressed in the central cell (before fertilization) and in the vegetative cell of pollen that excises 5mC, producing allele-specific demethylation in the female gametophyte.
- Maternal alleles are demethylated and expressed (for example, *MEDEA (MEA)* and *FWA* in *Arabidopsis*), while paternal alleles retain methylation and are silent, or the reverse for paternally expressed genes.
- **Polycomb repressive complex 2 (FIS-PRC2)** and H3K27me3 are important for imprinting of many plant genes.
- Plant imprinting is thought to be restricted largely to the endosperm and reset each generation, and is also interpreted in terms of parental conflict.

### Experimental Methods

| Method | Use |
| --- | --- |
| **Reciprocal crosses of polymorphic strains (for example, C57BL/6 × *Mus castaneus*) with allele-specific RNA-seq or pyrosequencing** | Identify imprinted genes and quantify allelic bias |
| **Bisulfite sequencing, EM-seq, methylation arrays** | Define DMRs and gDMR methylation status |
| **Allele-specific ChIP-seq or CUT&RUN** | Parent-specific histone marks and CTCF binding |
| **Hi-C, 4C, Capture-C with allelic resolution** | Allele-specific chromatin looping at *H19/Igf2* and other loci |
| **Knockout and deletion of ICRs and lncRNAs (including promoter and polyA-insertion experiments)** | Test requirement of transcription versus RNA product |
| **Uniparental embryos and chimeras (parthenogenotes, androgenotes), UPD mouse lines** | Show that both parental genomes are required |
| **Epigenome editing (dCas9–DNMT3A, dCas9–TET1)** | Rewrite imprints at defined loci |
| **Single-cell and low-input methods** | Imprinting in oocytes, embryos, and PGCs |
| **Pluripotent stem cell models (human ESCs/iPSCs)** | Study imprint stability; imprints can be unstable in culture, which is a concern for clinical use |
| **Clinical diagnostics (MS-MLPA, methylation-specific PCR, arrays, long-read sequencing)** | Diagnose imprinting disorders |

**Example: Experimental Logic Behind "Both Parental Genomes Are Needed"**

Embryos with two maternal genomes (parthenogenotes/gynogenotes) develop poorly, with underdeveloped extra-embryonic tissue, and embryos with two paternal genomes (androgenotes) have poorly developed embryos but relatively better trophoblast. These classical nuclear transfer experiments, which led to the discovery of imprinting, showed that maternal and paternal genomes are not functionally equivalent, which explains why mammals cannot reproduce by parthenogenesis. Later, mice with engineered deletions of the *H19* DMR and *Dlk1–Dio3* IG-DMR in the oocyte and with modified imprinting regions were reported to develop to term (bimaternal mice), though with low efficiency, underscoring the central role of a small number of imprinted loci **[Inference regarding minimal sufficiency; results depend on the specific edits]**.

### Common Misconceptions

- **"Imprinting is the same as X-chromosome inactivation."** Both involve monoallelic silencing and lncRNAs, but X-inactivation is random in the embryo proper (in eutherians) and affects a whole chromosome, whereas imprinting is parent-of-origin-specific and affects clusters. Mouse extra-embryonic X inactivation is imprinted, which links the two.
- **"Imprinted genes are always completely silent on one allele."** Imprinting is often partial and tissue- or stage-specific, and some genes show only a bias.
- **"All imprints are controlled by DNA methylation."** Non-canonical imprints rely on H3K27me3 and are transient in the embryo.
- **"Imprints are never erased."** They are erased and reset in each generation in PGCs, which is why they can switch sex-specificity.
- **"Methylation of the ICR always silences the nearest gene."** Methylation at the *H19* ICR activates *Igf2* by blocking CTCF, and methylation at the *Kcnq1ot1* promoter DMR silences the lncRNA and thereby activates neighboring genes.
- **"Imprinting disorders are inherited in a simple Mendelian way."** Many arise from epimutations or UPD, and others show parent-of-origin inheritance patterns that depend on whether the mutated allele was maternal or paternal.
- **"Human and mouse imprinting are the same."** Many loci overlap, but there are significant differences, including in placenta, so mouse results need verification in humans.

**Conclusion**

Genomic imprinting is a germline-established, parent-of-origin-specific epigenetic mark controlling clusters of genes through imprinting control regions. DNA methylation at germline DMRs is laid down in a sex-specific manner (transcription-coupled DNMT3A/DNMT3L activity in oocytes), protected from reprogramming by ZFP57/TRIM28 and DNMT1 after fertilization, and read through methylation-sensitive insulators such as CTCF at *H19/Igf2* or through imprinted long noncoding RNAs that silence neighbors in *cis*. A separate, H3K27me3-based non-canonical class operates mainly in the placenta. The system is erased in primordial germ cells in each generation, and errors cause well-defined syndromes and contribute to cancer. Open questions include the targeting rules in sperm, the precise roles of lncRNA transcription versus RNA products, species differences, and the effects of ART and culture conditions on imprint stability.

**Related Topics**

- DNA methylation establishment and maintenance (DNMT1, DNMT3A/B/L, UHRF1)
- CTCF and insulator function
- X-chromosome inactivation and *Xist* RNA
- Primordial germ cell reprogramming and TET enzymes
- ZFP57, TRIM28, and KRAB zinc finger proteins
- Long noncoding RNAs in chromatin silencing
- Prader–Willi and Angelman syndromes
- Beckwith–Wiedemann and Silver–Russell syndromes
- Uniparental disomy and imprinting disorders
- Non-canonical imprinting and H3K27me3 inheritance
- Parental conflict theory and the evolution of imprinting
- Imprinting in plants (endosperm, DEMETER, FIS-PRC2)
- Allele-specific expression and methylation analysis
- Epigenetic inheritance and germline reprogramming
- Imprinting stability in stem cells and assisted reproduction
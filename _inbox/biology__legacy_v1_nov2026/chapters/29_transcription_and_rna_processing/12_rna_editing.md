## RNA Editing


### Overview

**RNA editing** is a post-transcriptional process that changes the nucleotide sequence of an RNA molecule relative to the DNA template from which it was transcribed. The changes include base substitutions (deamination), insertions, and deletions. As a result, the mature RNA can encode a protein, a splice pattern, a regulatory element, or a structure that is not predicted by the genomic sequence.

RNA editing is distinct from splicing (removal of introns and joining of exons), from capping and polyadenylation (addition of terminal modifications), and from epitranscriptomic base modifications such as N6-methyladenosine (m6A), which chemically modify a base without changing its Watson–Crick pairing identity in the same way. Editing changes the **coding or pairing identity** of a nucleotide, for example converting adenosine to inosine, which is read as guanosine.

**Key Points**

- The best-characterized types are **A-to-I editing** (catalyzed by ADAR enzymes), **C-to-U editing** (catalyzed by APOBEC-family and plant PPR-DYW systems), **U-insertion/deletion editing** in trypanosome mitochondria (directed by guide RNAs), and **insertional editing** in some viruses and slime molds.
- In humans, A-to-I editing is by far the most abundant type, with the large majority of sites located in repetitive elements, especially inverted *Alu* repeats in introns and untranslated regions. Reported counts of human editing sites run into the millions, and the figure depends on the detection method and filtering [Unverified for any single number].
- Only a comparatively small number of editing events recode protein sequence, but several are functionally critical (for example, the Q/R site in the GluA2 AMPA receptor subunit).
- Editing can alter amino-acid identity, create or destroy splice sites, change microRNA targeting, alter RNA structure and stability, and mark endogenous double-stranded RNA (dsRNA) as "self" to prevent innate immune activation.
- Editing is regulated by enzyme expression, dsRNA structure, cofactors, and cell type, so editing levels (the fraction of transcripts edited at a site) are quantitative and tissue-specific.

### Historical Background

- **1986–1987:** Editing was first described in trypanosome kinetoplast (mitochondrial) mRNA by Rob Benne and colleagues, who found that the transcripts of the cytochrome oxidase subunit II gene contained uridines absent from the DNA template.
- **1987:** C-to-U editing of apolipoprotein B (*APOB*) mRNA was reported in mammals, which produces a shortened protein (ApoB48) in the intestine.
- **1988–1991:** A dsRNA-unwinding/modifying activity, later identified as converting adenosine to inosine, was characterized (Bass and Weintraub). Editing of the GluA2 Q/R site was reported subsequently (Sommer, Seeburg and colleagues, 1991).
- **1996:** Guide RNAs (gRNAs) were identified as templates directing U-insertion/deletion editing (Blum, Bakalara and Simpson, 1990; extended in later work).
- **1990s onward:** Editing in plant organelles (C-to-U), in the paramyxovirus P gene (G insertions), and in *Physarum* mitochondria were described.
- **2010s onward:** Deep sequencing revealed widespread A-to-I editing in repeats, and CRISPR-based RNA targeting and engineered ADAR tools opened therapeutic applications.

### Classification of RNA Editing

| Type | Chemical change | Catalyst or machinery | Typical organisms and RNAs |
| --- | --- | --- | --- |
| A-to-I | Hydrolytic deamination of adenosine to inosine | ADAR1, ADAR2 (ADARB1), ADAR3 (ADARB2, catalytically inactive in tested contexts) | Metazoa; dsRNA regions of mRNA, pre-mRNA, lncRNA, miRNA precursors, viral RNA |
| C-to-U | Hydrolytic deamination of cytidine to uridine | APOBEC1 with cofactors (A1CF/ACF, RBM47); PLS-class PPR proteins with DYW domain in plants | Mammalian *APOB* mRNA; plant mitochondrial and chloroplast transcripts |
| U-to-C (reverse) | Amination, mechanism less defined | Not fully characterized | Some plant organelles (for example, hornworts, ferns) |
| U insertion/deletion | Addition or removal of uridines | Editosome (RNA editing core complex) directed by guide RNAs | Kinetoplastid mitochondria (*Trypanosoma*, *Leishmania*) |
| Non-templated insertion | Insertion of G, C or A | Viral RNA polymerase stuttering at editing sites; mitochondrial editing in *Physarum* | Paramyxovirus P/V/W mRNA; Ebola virus GP mRNA (poly-U tract); *Physarum polycephalum* |
| tRNA editing | A-to-I at the wobble position (position 34) and elsewhere; C-to-U; other | ADAT2/ADAT3 (eukaryotic), TadA (bacterial) | Cytoplasmic tRNAs; organellar tRNAs |

Note that some authors place certain tRNA anticodon modifications under "editing" and others classify them as base modifications. Definitions differ among sources.

### A-to-I Editing by ADAR Enzymes

#### Chemistry

ADAR enzymes (adenosine deaminases acting on RNA) catalyze the hydrolytic deamination of adenosine at the C6 position to produce inosine. Inosine pairs preferentially with cytidine, so cellular machinery (ribosomes, spliceosome, reverse transcriptase) generally interprets inosine as guanosine.

$$\text{Adenosine} + \text{H}_2\text{O} \;\xrightarrow{\text{ADAR}}\; \text{Inosine} + \text{NH}_3$$

Catalysis uses a zinc ion coordinated within the deaminase domain, with a conserved glutamate acting as a proton shuttle. The target adenosine is **flipped out** of the dsRNA helix into the active site. A key residue in the editing site is inositol hexakisphosphate (IP6), which is buried in the core of the deaminase domain and is needed for activity.

#### Mammalian ADAR Family

| Enzyme | Gene | Isoforms and localization | Principal features |
| --- | --- | --- | --- |
| ADAR1 | *ADAR* | p150 (interferon-inducible, cytoplasmic and nuclear shuttling) and p110 (constitutive, mainly nuclear) | Two Z-nucleic-acid binding domains (Zα; Zβ in some descriptions), three dsRNA-binding domains (dsRBDs), deaminase domain. Edits long dsRNA promiscuously, especially repeats; critical for suppressing innate immune activation by endogenous dsRNA |
| ADAR2 | *ADARB1* | Mainly nuclear/nucleolar | Two dsRBDs and a deaminase domain. Edits specific sites with a degree of selectivity (for example, GluA2 Q/R site) |
| ADAR3 | *ADARB2* | Brain-enriched | Has dsRBDs and a deaminase-like domain, with no reported deaminase activity on tested substrates. Proposed to compete with ADAR1/2 for dsRNA binding [Inference] |

Loss of ADAR1 in mice is embryonic lethal with aberrant interferon-stimulated gene expression. Loss of ADAR2 in mice causes seizures and early postnatal death, which is rescued by expression of a pre-edited GluA2 allele (*Gria2*^R/R^), showing that the GluA2 Q/R site is the dominant physiological target of ADAR2.

#### Substrate Requirements

- **Double-stranded RNA** is required. Substrates can be long, near-perfect duplexes (for example, formed by inverted *Alu* repeats in the same transcript) or short, imperfect stem-loops (for example, the GluA2 Q/R site, formed by pairing the exon sequence with an intronic **editing site complementary sequence, ECS**).
- Long perfect duplexes (more than about 100 bp) are edited promiscuously, at roughly 50% of adenosines. Short or imperfect duplexes are edited selectively, with mismatches, bulges and loops positioning the deaminase domain.
- Neighboring nucleotide preferences exist. ADARs generally disfavor G at the 5′ nearest neighbor of the edited A, and they show a mild preference for U or A at that position. The 3′ neighbor preference differs between ADAR1 and ADAR2, and the details are context-dependent.
- Editing efficiency is also modulated by RNA structure, dsRBD binding, protein partners, and competition among ADARs.

The editing level at a site is defined as:

$$E = \frac{n_G}{n_A + n_G}$$

where $n_G$ is the number of sequencing reads that show G (the readout of inosine) at the position and $n_A$ is the number of reads that show A.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">A-to-I Editing at a Recoding Site (svg_diagram)</text>

<text x="30" y="62" fill="currentColor" font-weight="bold">1. Pre-mRNA forms an imperfect dsRNA stem-loop</text>

<rect x="60" y="76" width="200" height="26" fill="`#9ecbff`" stroke="`#1f4e8c`" stroke-width="2" />

<text x="160" y="94" text-anchor="middle" fill="#000">Exon (contains target A)</text>

<rect x="520" y="76" width="200" height="26" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="620" y="94" text-anchor="middle" fill="#000">Intron ECS (complementary)</text>

<line x1="260" y1="89" x2="520" y2="89" stroke="currentColor" stroke-width="2" stroke-dasharray="3,3" />

<line x1="100" y1="102" x2="100" y2="130" stroke="currentColor" stroke-width="2" />

<line x1="140" y1="102" x2="140" y2="130" stroke="currentColor" stroke-width="2" />

<line x1="180" y1="102" x2="180" y2="130" stroke="currentColor" stroke-width="2" />

<line x1="220" y1="102" x2="220" y2="130" stroke="currentColor" stroke-width="2" />

<rect x="60" y="130" width="200" height="26" fill="`#ffd28a`" stroke="`#8c5a1f`" stroke-width="2" />

<text x="160" y="148" text-anchor="middle" fill="#000">Paired strand (ECS region)</text>

<circle cx="180" cy="112" r="9" fill="#e55" />

<text x="180" y="170" text-anchor="middle" fill="currentColor">target A (mismatched or bulged)</text>

<line x1="390" y1="190" x2="390" y2="230" stroke="currentColor" stroke-width="2" marker-end="url(#arrE1)" />
<text x="405" y="215" fill="currentColor">2. ADAR dsRBDs bind the duplex; deaminase domain flips out target A</text>
<rect x="270" y="245" width="240" height="60" rx="10" fill="#c8f0c8" stroke="#2e7d32" stroke-width="2" />
<text x="390" y="270" text-anchor="middle" fill="#000">ADAR (dsRBDs + deaminase domain)</text>
<text x="390" y="290" text-anchor="middle" fill="#000">Zn²⁺ + IP6 in active site</text>
<line x1="390" y1="315" x2="390" y2="355" stroke="currentColor" stroke-width="2" marker-end="url(#arrE1)" />
<text x="405" y="340" fill="currentColor">3. Hydrolytic deamination: A + H₂O → I + NH₃</text>

<text x="30" y="385" fill="currentColor" font-weight="bold">4. Outcome</text>

<rect x="60" y="395" width="260" height="30" fill="`#eeeeee`" stroke="#555" stroke-width="2" />

<text x="190" y="415" text-anchor="middle" fill="#000">Codon CAG (Gln) → CIG, read as CGG (Arg)</text>

<text x="190" y="445" text-anchor="middle" fill="currentColor">Example: GluA2 Q/R site (Q607R numbering varies)</text>

<rect x="420" y="395" width="300" height="30" fill="`#eeeeee`" stroke="#555" stroke-width="2" />

<text x="570" y="415" text-anchor="middle" fill="#000">Inosine pairs with C; read as G by ribosome</text>

</svg>

#### Functional Consequences of A-to-I Editing

**Recoding of protein sequence.** Edited codons change the amino acid because inosine is decoded as guanosine.

| Target | Site | Codon change | Effect |
| --- | --- | --- | --- |
| GluA2 (*GRIA2*) | Q/R site | CAG (Gln) → CIG (Arg) | Renders the AMPA receptor channel impermeable to Ca²⁺; nearly 100% edited in adult brain |
| GluA2 | R/G site | AGA (Arg) → IGA (Gly) | Speeds recovery from desensitization |
| GluK1, GluK2 (kainate receptors) | Q/R site | CAG → CIG | Reduces Ca²⁺ permeability |
| 5-HT2C receptor (*HTR2C*) | Five sites (A to E, plus others) in exon 5 | Multiple amino-acid changes | Alters G-protein coupling and constitutive activity, giving many possible receptor isoforms |
| Kv1.1 (*KCNA1*) | I/V site | ATT (Ile) → ITT (Val) read as GTT | Changes channel inactivation recovery |
| Cyclin I, COPA, FLNA, and others | Various | Various | Modulate function in tissue-specific ways |
| Ion pump or channel orthologs in *Drosophila* and cephalopods | Many sites | Many | Cephalopod neural tissue shows especially extensive recoding, an unusual feature of coleoid cephalopods |

**Effects on splicing.** Editing can create AI-to-IG changes that generate or destroy a 3′ splice site (AA to AI is read like AG, and AG-to-IG can lose recognition) and can alter splicing regulatory elements. A well-known example is editing of *ADAR2* pre-mRNA itself, which creates a new proximal 3′ splice site and inserts a short in-frame segment, in a feedback loop that modulates ADAR2 activity [Inference regarding physiological significance].

**Effects on microRNAs.** Editing of primary miRNA transcripts can block Drosha or Dicer processing or redirect the mature miRNA to different targets (for example, editing of the miR-376 cluster seed region). Editing in 3′ UTRs can create or destroy miRNA binding sites.

**Effects on RNA stability and localization.** Inosine-containing dsRNA can be recognized by endonuclease V (EndoV, in some contexts) and by proteins such as ILF3/NF90 and the Tudor-SN complex (which cleaves inosine-containing dsRNA). Edited transcripts with intronic or UTR *Alu* duplexes can be retained in the nucleus by the paraspeckle protein p54nrb/NONO.

**Self versus non-self discrimination.** The currently best-supported model holds that A-to-I editing of endogenous dsRNA (especially inverted *Alu* repeats, forming long duplexes) disrupts the dsRNA structure and prevents the cytoplasmic dsRNA sensor **MDA5 (IFIH1)** from activating the MAVS-dependent interferon response. Further, ADAR1 p150 also limits activation of **PKR** and **OAS/RNase L**. Loss-of-function mutations in *ADAR* cause **Aicardi–Goutières syndrome** (an interferon-driven encephalopathy). A mutation in the Zα domain of ADAR1 (P193A in humans) also causes immune dysregulation, and the extent to which editing-independent roles of ADAR1 contribute is an area of active investigation [Inference for relative contributions].

**Antiviral and proviral roles.** ADAR1 edits many viral RNAs. Hyperediting (many A-to-I changes in one RNA) can inactivate viral genomes, but ADAR1 can also support replication of some viruses, so the net effect depends on the virus [Inference for individual viruses].

#### Regulation of ADAR Activity

- **Expression:** ADAR1 p150 is induced by type I and type III interferons, and ADAR2 levels vary across tissues and developmental stages.
- **Competition and partners:** ADAR3, protein partners (for example, Pin1 promotes ADAR2 stability), and RNA-binding proteins such as ILF3 modulate editing.
- **Subcellular localization:** ADAR2 is enriched in the nucleolus. Nuclear import and export of ADAR1 isoforms are regulated by importin-α and exportin-5.
- **Post-translational modification:** SUMOylation and phosphorylation influence activity and localization in some systems.
- **Developmental and tissue patterns:** Editing is generally highest in brain, and recoding levels often increase during development.

### C-to-U Editing

#### Mammalian APOBEC1 and *APOB* mRNA

In intestinal enterocytes, **APOBEC1** (apolipoprotein B mRNA editing enzyme catalytic subunit 1) deaminates cytidine 6666 in *APOB* mRNA (numbering follows the human mRNA), converting a glutamine codon (CAA) to a stop codon (UAA). The edited transcript produces **ApoB48**, a shortened protein that is the structural component of chylomicrons. In liver, the transcript is mostly unedited and produces the full-length **ApoB100**, found in VLDL and LDL particles.

Editing requires APOBEC1 together with cofactors (**A1CF**, also called ACF, and **RBM47**), which form an editosome that binds an AU-rich **mooring sequence** located about 4 nucleotides downstream of the edited cytidine. The regulatory element and its cofactors confer selectivity.

APOBEC1 and other APOBEC family members are cytidine deaminases that also act on single-stranded DNA. Overexpression or dysregulation of APOBEC enzymes is associated with off-target RNA and DNA editing and with mutational signatures in cancer genomes, though the contribution of APOBEC1 specifically to cancer risk is a topic of ongoing research [Inference].

#### Plant Organellar C-to-U Editing

In land plants, mitochondrial and chloroplast transcripts undergo C-to-U editing at tens (chloroplast) to hundreds (mitochondria) of sites, which commonly restores evolutionarily conserved amino acids or creates start and stop codons. Specificity is determined by **pentatricopeptide repeat (PPR) proteins** of the **PLS class**, in which tandem PPR motifs recognize RNA bases in a modular way (the identity of two amino acids at defined positions in each repeat specifies the recognized nucleotide). Many such proteins carry a C-terminal **DYW domain**, a cytidine deaminase-like domain with a zinc-binding motif. Additional proteins, such as MORF/RIP family factors and ORRM proteins, act as cofactors.

The number of editing sites varies greatly across lineages. Some taxa (for example, the liverwort *Marchantia* mitochondria and some algae) show little or no editing, while others (such as certain lycophytes and ferns) show over a thousand sites in mitochondria. Plant editing is required for normal development, and mutations in editing factors commonly cause defects in mitochondrial or chloroplast function.

### U-Insertion and U-Deletion Editing in Kinetoplastids

In trypanosomes and related kinetoplastid protozoa, the mitochondrial genome (the **kinetoplast DNA, kDNA**) comprises **maxicircles** and thousands of **minicircles**. Many maxicircle-encoded transcripts, called **cryptogenes**, are not translatable until extensively edited. For example, a pan-edited transcript can gain several hundred uridines and lose a smaller number. The scale of editing can exceed half of the nucleotides in some mature mRNAs.

#### Guide RNAs and the Editosome

- **Guide RNAs (gRNAs)** are short (about 50–60 nt) RNAs, mostly transcribed from minicircles (some from maxicircles). Each gRNA has an **anchor region** (about 6–15 nt) that base-pairs with the pre-edited mRNA just downstream of the region to be edited, a **guiding region** that specifies the edited sequence through Watson–Crick and G·U pairing, and a 3′ **oligo(U) tail** of about 5–25 nt that is added post-transcriptionally.
- The **RNA editing core complex (RECC, also called the 20S editosome)** carries out the enzymatic steps. It contains endonucleases (KREN1, KREN2, KREN3), a 3′ terminal uridylyl transferase (TUTase; KRET2), 3′–5′ U-specific exonuclease (KREX1, KREX2), RNA ligases (KREL1, KREL2), and many OB-fold and zinc-finger proteins. Auxiliary complexes, including the **MRB1 complex** (also called the GAP complex) and the **RESC** complex, coordinate gRNA and mRNA handling, with the nomenclature varying among publications.

#### The Enzymatic Cycle

1. **Anchor pairing:** A gRNA's anchor region hybridizes to the pre-edited mRNA.
2. **Cleavage:** An endonuclease cleaves the mRNA at the first mismatch (at the "editing site" immediately upstream of the anchor duplex). Different endonuclease subcomplexes are specialized for insertion sites and deletion sites.
3. **Modification:** For **insertion**, a TUTase adds uridines to the 3′ end of the upstream mRNA fragment, using the gRNA as a template to specify how many. For **deletion**, a U-specific 3′–5′ exonuclease removes unpaired uridines.
4. **Ligation:** An RNA ligase rejoins the two mRNA fragments.
5. **Progression:** Editing proceeds in a **3′ to 5′ direction** along the mRNA. The edited region creates a longer duplex that serves as the anchor for the next gRNA, so overlapping gRNAs act in order.

```mermaid
flowchart TD
    A["Pre-edited mRNA (cryptogene transcript)"] --> B["gRNA anchor region pairs downstream of first editing site"]
    B --> C["Endonuclease cleaves mRNA at the first mismatch"]
    C --> D{"Mismatch type"}
    D -->|"Missing U in mRNA"| E["TUTase adds U's to upstream 3′ end, templated by gRNA"]
    D -->|"Extra U in mRNA"| F["3′-5′ U-specific exonuclease removes unpaired U's"]
    E --> G["RNA ligase rejoins fragments"]
    F --> G
    G --> H["Edited region pairs fully with gRNA"]
    H --> I{"More editing sites upstream?"}
    I -->|"Yes"| J["Next gRNA anchors to newly edited duplex"]
    J --> C
    I -->|"No"| K["Mature, translatable mRNA"]
```

The overall mechanism is an **enzyme cascade** that requires no ATP for the chemistry of insertion and deletion itself, though ligation uses ATP as a cofactor for the ligase. A rough estimate of the length change is:

$$\Delta L = U_{\text{inserted}} - U_{\text{deleted}}$$

and for a pan-edited transcript $\Delta L$ is large and positive.

Kinetoplastid editing is essential for mitochondrial function and parasite survival at stages that depend on oxidative phosphorylation. The editosome proteins have no close mammalian counterparts, which makes them candidate drug targets [Inference]. Drug discovery in this area is exploratory.

### Insertional and Other Forms of Editing

- **Paramyxovirus P gene (cotranscriptional editing):** The viral RNA-dependent RNA polymerase stutters at a run of Gs in the *P/V/W* gene, adding one or two non-templated G nucleotides. The resulting frameshift generates different C-terminal domains in the V and W proteins from the P mRNA. The ratio of edited to unedited transcripts is regulated by the polymerase.
- **Ebola virus GP gene:** A run of seven uridines (poly-U tract) in the template gives, by polymerase stuttering, a proportion of transcripts that encode the full-length transmembrane glycoprotein (GP), with most transcripts encoding soluble secreted glycoprotein (sGP). The editing percentage is regulated and is a classic example of non-templated insertion.
- **Physarum polycephalum mitochondria:** Non-templated insertion of single nucleotides (mostly C, also U and A) and dinucleotides occurs cotranscriptionally at many sites in mitochondrial RNAs.
- **Hepatitis delta virus (HDV):** ADAR1 edits the amber/W site of the antigenomic RNA, changing the UAG stop codon to UIG (read as UGG, tryptophan) and generating the long delta antigen (L-HDAg), a protein with a function different from the small form (S-HDAg). The timing of this event shifts the virus from replication to packaging.
- **tRNA editing:** ADAT2/ADAT3 convert A34 to inosine in the anticodon of several eukaryotic tRNAs, which expands decoding by wobble pairing. Bacterial TadA deaminates A34 in tRNA-Arg2. Further editing occurs at other positions in some organisms (for example, A37-to-I in some tRNAs and C-to-U conversions in plant and animal organelles).
- **Mitochondrial tRNA editing in *Acanthamoeba* and some other organisms:** Editing at acceptor stems repairs mismatches introduced by the mitochondrial genome sequence.

### Editing and Disease

| Condition | Gene/process | Role of editing |
| --- | --- | --- |
| Aicardi–Goutières syndrome | *ADAR* (ADAR1) loss-of-function | Reduced editing of endogenous dsRNA activates MDA5-mediated interferon signaling |
| Dyschromatosis symmetrica hereditaria | *ADAR* mutations | Cutaneous pigment disorder linked to heterozygous ADAR1 mutations |
| Amyotrophic lateral sclerosis (ALS) | GluA2 Q/R site, *ADAR2* | Reduced Q/R editing in motor neurons is reported in sporadic ALS, allowing Ca²⁺-permeable AMPA receptors, with the causal contribution under study [Inference] |
| Epilepsy and seizures | GluA2 Q/R, ADAR2 | *Adarb1* knockout mice show seizures, rescued by pre-edited GluA2 |
| Cancers | ADAR1 amplification or overexpression; ADAR2 downregulation | ADAR1 overexpression is reported in several cancers, and ADAR1 loss sensitizes some tumors to immunotherapy and interferon (by increasing dsRNA sensing). ADAR2 loss is reported in glioblastoma, with consequences for GluA2 and other targets. Effects vary by tumor type |
| Neuropsychiatric conditions | 5-HT2C receptor editing | Altered editing profiles are reported in some studies of depression and suicide, with inconsistent findings across studies [Unverified] |
| Familial hypercholesterolemia and lipid metabolism | *APOB* editing | Editing controls the ApoB48/ApoB100 ratio, with ApoB48 specific to chylomicrons |
| Mitochondrial disease models | Editosome in trypanosomes | Essential for parasite viability |

### Experimental Detection and Analysis

#### Methods for Detecting Editing

| Method | Principle | Notes |
| --- | --- | --- |
| Sanger sequencing of RT-PCR products | A/G double peaks in cDNA when compared with genomic DNA | Quick and low-throughput; semi-quantitative |
| Amplicon deep sequencing | Quantifies editing at specific sites with high precision | Needs sufficient coverage and low error |
| RNA-seq with matched DNA sequencing | Detects A-to-G (and other) mismatches between RNA reads and DNA | Matching genomic data are needed to exclude SNPs |
| Inosine chemical erasing (ICE) | Cyanoethylation of inosine blocks reverse transcription at inosine | Confirms inosine presence |
| EndoV-based enrichment (EndoVIPER and similar) | Endonuclease V binds or cleaves inosine-containing RNA | Enriches edited transcripts |
| Antibody-based enrichment | Antibodies against inosine | Specificity depends on antibody |
| Direct RNA nanopore sequencing | Detects inosine from signal differences | Emerging; accuracy depends on model and basecaller version |
| Restriction fragment analysis of RT-PCR | Editing alters a restriction site | Used for classic sites |

#### Computational Pipeline for A-to-I Editing from RNA-seq

1. **Quality control and trimming** of reads.
2. **Alignment** to the genome with a splice-aware aligner (such as STAR or HISAT2), keeping uniquely mapped reads.
3. **Variant calling** for A→G (and T→C on the opposite strand) mismatches.
4. **Filtering:** remove known SNPs (for example, using dbSNP or matched DNA), sites near read ends, sites within homopolymers, and sites with low coverage or low base quality.
5. **Strand-aware interpretation:** with stranded libraries, restrict to A→G on the transcript strand.
6. **Annotation:** classify sites by genomic region (CDS, UTR, intron, repeat), and check overlap with databases such as REDIportal and RADAR.
7. **Quantification:** compute the editing level $E = n_G/(n_A + n_G)$ with a binomial confidence interval.
8. **Specialized handling of repeats:** *Alu* and other repeats require careful mapping because hyperedited reads may fail to align unless an adapted strategy (such as converting all A to G before alignment) is used.

A site is typically considered a high-confidence editing candidate when it shows an excess of A→G over other mismatches, no genomic variant, adequate coverage, and consistent signal across replicates. The thresholds are conventions that differ among pipelines.

**Example**

The following script computes editing levels with Wilson confidence intervals from hypothetical read counts, and then flags sites that exceed illustrative filtering thresholds. All counts and thresholds are hypothetical.

```python
import math

def editing_level(n_a, n_g):
    total = n_a + n_g
    return n_g / total if total else float("nan")

def wilson_ci(k, n, z=1.96):
    if n == 0:
        return (float("nan"), float("nan"))
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half

# (site, A reads, G reads, genomic SNP present?)
sites = [
    ("GRIA2_QR",     12, 988, False),
    ("GRIA2_RG",    410, 590, False),
    ("HTR2C_siteC", 620, 180, False),
    ("ALU_intron_1", 90,  14, False),
    ("candidate_X",  95,   5, True),
    ("low_cov_Y",     4,   2, False),
]

MIN_COVERAGE = 20
MIN_LEVEL = 0.05

print(f"{'site':<14}{'cov':>6}{'level':>8}   95% CI          call")
for name, a, g, snp in sites:
    cov = a + g
    level = editing_level(a, g)
    lo, hi = wilson_ci(g, cov)
    if snp:
        call = "reject (genomic SNP)"
    elif cov < MIN_COVERAGE:
        call = "reject (low coverage)"
    elif level < MIN_LEVEL:
        call = "reject (low level)"
    else:
        call = "editing candidate"
    print(f"{name:<14}{cov:>6}{level:>8.3f}   ({lo:.3f}, {hi:.3f})   {call}")
```

**Output**



```
site             cov   level   95% CI          call
GRIA2_QR        1000   0.988   (0.979, 0.993)   editing candidate
GRIA2_RG        1000   0.590   (0.559, 0.620)   editing candidate
HTR2C_siteC      800   0.225   (0.197, 0.256)   editing candidate
ALU_intron_1     104   0.135   (0.082, 0.215)   editing candidate
candidate_X      100   0.050   (0.022, 0.112)   reject (genomic SNP)
low_cov_Y          6   0.333   (0.097, 0.700)   reject (low coverage)
```

In this hypothetical dataset, the Q/R site is edited at nearly 100%, which matches the classic behavior of that site in adult brain. The R/G site and the 5-HT2C site show partial editing. Real analyses also require replicate-level statistics, strand information, and controls such as ADAR-knockdown samples, which should show lowered editing at true sites.

### Therapeutic and Biotechnological Applications

#### Site-Directed RNA Editing (SDRE)

Programmable RNA editing uses guide RNAs to direct an editing enzyme to a chosen adenosine or cytidine.

| Approach | Components | Principle |
| --- | --- | --- |
| Endogenous ADAR recruitment | Long antisense oligonucleotides or engineered ADAR-recruiting RNAs (arRNA, LEAPER, RESTORE, and chemically modified oligonucleotides) | A guide forms a dsRNA with the target, recruiting cellular ADAR1 or ADAR2 to edit the target adenosine, which is usually placed opposite a mismatched C |
| Engineered ADAR fusions | ADAR deaminase domain fused to a targeting module, such as the λN peptide with BoxB-containing guide RNAs, or SNAP-tag with benzylguanine-modified guides | Delivers the deaminase to a specific site |
| CRISPR-based RNA editing (REPAIR, RESCUE) | Catalytically inactive Cas13 (dCas13) fused to ADAR2 deaminase domain (REPAIR for A-to-I), or an evolved ADAR variant (RESCUE, which also performs C-to-U) | The Cas13 guide RNA recruits the deaminase to the target transcript |
| Base editors for DNA (comparison) | Cytosine and adenine base editors | Change DNA permanently, whereas RNA editing is transient |

Possible applications include correcting a point mutation at the transcript level, changing a splice site, modulating a protein's activity (for example, by changing a phosphorylation site), and transient therapeutic effects that avoid permanent genomic changes. Clinical development includes early-stage programs using oligonucleotides to recruit endogenous ADAR for conditions such as alpha-1 antitrypsin deficiency (the PiZ *SERPINA1* mutation), and the status of individual programs changes quickly, so current information should be checked [Unverified for any specific program status].

Challenges include **off-target editing** (both within the target transcript and transcriptome-wide), limited efficiency at some sites, delivery to tissues, the transient nature of the effect (requiring repeated dosing), and sequence context preferences of the deaminase (such as a 5′ G neighbor being disfavored).

#### Other Applications

- **Editing-based reporters:** Reporter constructs with a stop codon that is corrected by editing are used to measure ADAR activity in cells.
- **Transcriptome recording:** Editing enzymes fused to RNA-binding proteins (the TRIBE and HyperTRIBE methods) record RNA–protein interactions by marking bound transcripts with A-to-I edits.
- **Cancer immunotherapy:** ADAR1 inhibition is being explored to raise dsRNA sensing and improve tumor responses [Inference regarding clinical benefit].

### Evolution of RNA Editing

- **Metazoan A-to-I editing** is ancient and conserved across animals, and ADAR genes appear in nearly all metazoan lineages studied. *Alu*-dominant editing is specific to primates, since *Alu* elements are primate-specific, while rodents show editing in different repeat families such as B1 elements.
- **Cephalopods** show widespread recoding editing in the nervous system, with some evidence of reduced genomic evolution at edited sites, suggesting a trade-off between editing and genome change [Inference regarding the evolutionary mechanism].
- **Plant organellar editing** is inferred to have arisen in early land plants, with expansion of PPR gene families and later loss in some lineages. Editing often restores a conserved amino acid, so it may act as a way to tolerate otherwise deleterious mutations in organellar genomes (the "constructive neutral evolution" model) [Inference].
- **Kinetoplastid editing** is a lineage-specific phenomenon. Its evolutionary origin remains debated, and the proposal that it arose by constructive neutral evolution is discussed in the literature [Inference].

### Common Misconceptions and Caveats

**Key Points**

- **RNA editing is not the same as RNA modification.** Editing changes the base identity or sequence as read by cellular machinery. Many chemical modifications (such as m6A, pseudouridine and 2′-O-methylation) do not change the nucleotide's coding identity.
- **Inosine is not "just a G."** Inosine is read as G by many processes, but its pairing properties and recognition by proteins differ. Inosine–uridine pairs are less stable than G–C pairs, and inosine-containing dsRNA is destabilized.
- **Most A-to-I editing is noncoding.** The large majority of human sites occur in introns and UTRs within repeats, and recoding sites make up a very small fraction.
- **Editing levels are not all-or-none.** Many sites show partial editing that varies by tissue, developmental stage and condition, so quantitative measurement is needed.
- **A→G mismatches in RNA-seq are not automatically editing.** SNPs, sequencing errors, mapping artifacts, and somatic variants can mimic editing, and independent confirmation is needed.
- **Numbers vary.** Counts of editing sites, fractions of edited genes, and species-specific figures depend on detection methods, filtering and annotation versions.
- **Mechanistic claims about physiological significance of individual sites are often inferences.** Many sites have no demonstrated phenotype, and some may reflect incidental activity of ADARs on dsRNA.

### Conclusion

RNA editing alters the information content of RNA after transcription, through hydrolytic deamination (A-to-I by ADARs, C-to-U by APOBEC and PPR-DYW systems) and through guide RNA–directed uridine insertion and deletion in kinetoplastids, as well as through non-templated insertions in some viruses and organelles. Its consequences range from recoding critical neuronal proteins and modulating splicing and microRNA function to distinguishing self from non-self dsRNA in innate immunity. Defects in editing are linked to immune, neurological and oncological conditions, and engineered editing systems now provide programmable tools and emerging therapeutic strategies.

**Related Topics**

- ADAR enzymes: structure, dsRBD function and Zα domains
- Innate immune sensing of dsRNA (MDA5, PKR, OAS/RNase L)
- *Alu* elements, inverted repeats and RNA duplex formation
- APOBEC family cytidine deaminases
- Pentatricopeptide repeat proteins and organelle RNA processing
- Kinetoplastid mitochondrial biology and the editosome
- Epitranscriptomic modifications (m6A, pseudouridine, m5C)
- Alternative splicing and its regulation by editing
- MicroRNA biogenesis and editing of pri-miRNAs
- tRNA modification and wobble decoding
- CRISPR-Cas13 and programmable RNA editing therapeutics
- RNA-seq variant calling and false-positive control
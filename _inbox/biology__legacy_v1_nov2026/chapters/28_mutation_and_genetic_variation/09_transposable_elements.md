## Transposable Elements


### Prerequisites

Each term below is defined briefly before the main content builds on it.

| Prerequisite | One-to-two-sentence refresher |
| --- | --- |
| **DNA structure and replication** | DNA is a double helix of two antiparallel strands, copied by DNA polymerases during S phase. A new copy of any DNA segment can in principle be inserted elsewhere in the genome if a mechanism exists to move it. |
| **Central dogma (transcription and reverse transcription)** | DNA is transcribed into RNA by RNA polymerase, and RNA is translated into protein. Reverse transcriptase is an enzyme that makes a DNA copy from an RNA template, reversing the usual direction. |
| **Mutation** | A heritable change in the nucleotide sequence of DNA, including base substitutions, insertions, deletions, and rearrangements. Insertions of foreign DNA into a gene are one important mutation class. |
| **DNA double-strand breaks and repair** | A double-strand break (DSB) severs both strands, and is repaired by non-homologous end joining (NHEJ) or homologous recombination (HR). Transposition often creates breaks or staggered nicks that are processed by these pathways. |
| **Gene structure and regulation** | A gene includes coding exons, introns, and regulatory regions (promoters, enhancers). Insertion into any of these can disrupt or alter gene expression. |
| **Restriction-like sequence recognition by proteins** | Enzymes can bind specific short DNA sequences. Transposases recognize specific terminal sequences of their own element. |
| **Somatic vs. germline cells** | Somatic mutations are confined to the individual, while germline mutations can be inherited. Transposition in the germline contributes to heritable variation. |

We need these first because transposable elements are defined by their ability to copy or move themselves, which requires understanding how DNA is cut, copied, transcribed, and reverse-transcribed, and how the cell repairs the resulting damage.

---

### Core Definitions

| Term | Definition |
| --- | --- |
| **Transposable element (TE)** | A DNA sequence that can change its position within a genome. Also called a mobile genetic element, "jumping gene," or transposon (in a broad sense). |
| **Transposition** | The movement of a TE from one genomic location to another, or its copying to a new location. |
| **Transposase** | An enzyme that catalyzes cut-and-paste or related DNA-level transposition, encoded by many DNA transposons. |
| **Target site duplication (TSD)** | A short direct repeat of host DNA flanking a newly inserted TE, generated when the host repairs the staggered cut made at the insertion site. TSD length is characteristic of each TE family. |
| **Autonomous element** | A TE that encodes all the proteins required for its own transposition. |
| **Non-autonomous element** | A TE that lacks one or more functions and depends on proteins from an autonomous element in the same cell. |
| **Retrotransposon (Class I)** | A TE that moves via an RNA intermediate, using reverse transcription. Typically a "copy-and-paste" mechanism. |
| **DNA transposon (Class II)** | A TE that moves directly as DNA. Many use "cut-and-paste" transposition. |
| **Transposon silencing** | Host mechanisms (DNA methylation, histone modification, small RNAs) that repress TE expression and mobility. |
| **Exaptation (domestication)** | The evolutionary co-option of a TE-derived sequence for a host function. |

**Key Points**

- TEs are found in nearly all studied genomes, and they make up large fractions of many eukaryotic genomes (roughly 45% of the human genome, and often more than 80% in maize, with values depending on the annotation method).
- Most TE copies in a genome are **inactive relics**, which are truncated, mutated, or silenced. Only a small subset is capable of transposition.
- TEs are a source of both harmful mutations and beneficial genetic variation.

---

### Historical Background

| Year | Milestone |
| --- | --- |
| 1940s–1950s | Barbara McClintock studies unstable pigmentation patterns in maize kernels and proposes "controlling elements" (the *Ac/Ds* system) that move within the genome. |
| 1960s–1970s | Insertion sequences (IS elements) are discovered in bacteria as causes of unstable mutations in *E. coli*. Bacterial transposons carrying antibiotic resistance genes are described. |
| 1970s–1980s | Retrotransposons are characterized in yeast (Ty elements) and *Drosophila* (copia). Retroviruses are recognized as related to LTR retrotransposons. |
| 1983 | McClintock receives the Nobel Prize in Physiology or Medicine. |
| 1980s | P-element hybrid dysgenesis in *Drosophila* is characterized, an example of TE invasion and host response. |
| 2001 | The draft human genome sequence reveals that a large fraction of the genome derives from TEs. |
| 2000s | Small-RNA pathways (piRNAs) are recognized as key TE defenses in animal germlines. |
| 2010s onward | Studies of somatic retrotransposition in the brain and in cancer, TE contributions to gene regulation, and CRISPR-related systems tied to TE origins (e.g., Cas9 and Cas12 families related to TE-associated nucleases). |

---

### Classification of Transposable Elements

TEs are classified by their transposition mechanism and structure.

```mermaid
flowchart TD
    A["Transposable elements"] --> B["Class I: Retrotransposons (RNA intermediate)"]
    A --> C["Class II: DNA transposons (DNA intermediate)"]
    B --> D["LTR retrotransposons"]
    B --> E["Non-LTR retrotransposons"]
    E --> F["LINEs (autonomous)"]
    E --> G["SINEs (non-autonomous)"]
    E --> H["SVA elements (composite, non-autonomous)"]
    C --> I["Cut-and-paste transposons (DDE transposase)"]
    C --> J["Helitrons (rolling-circle)"]
    C --> K["Mavericks / Polintons (self-synthesizing)"]
    I --> L["Bacterial IS elements and composite transposons"]
    I --> M["Eukaryotic examples: Ac/Ds, P element, Tc1/mariner, hAT"]
```

#### Overview Table

| Class | Mechanism | Intermediate | Net effect on copy number | Examples |
| --- | --- | --- | --- | --- |
| **Class I: LTR retrotransposons** | Transcription, reverse transcription in cytoplasmic particle, integration by integrase | RNA | Increases (copy-and-paste) | Ty1/Ty3 (yeast), copia/gypsy (*Drosophila*), Tos17 (rice), human endogenous retroviruses (HERVs) |
| **Class I: Non-LTR retrotransposons (LINEs)** | Target-primed reverse transcription (TPRT) | RNA | Increases | LINE-1 (L1) in humans |
| **Class I: SINEs** | Use LINE machinery in trans | RNA | Increases | Alu (human), B1/B2 (mouse) |
| **Class I: SVA** | Use LINE-1 machinery in trans | RNA | Increases | SVA (hominid-specific composite element) |
| **Class II: Cut-and-paste DNA transposons** | Transposase excises element and reinserts it | DNA | Often unchanged per element, but can increase when transposition happens during DNA replication or when repair uses a sister chromatid template | *Ac/Ds*, P element, Tc1/mariner, *Sleeping Beauty* (reconstructed), bacterial IS elements |
| **Class II: Helitrons** | Rolling-circle replication | DNA | Increases | Helitrons in plants, animals |
| **Class II: Polintons/Mavericks** | Self-synthesizing, protein-primed DNA polymerase | DNA | Increases | Polintons in diverse eukaryotes |

---

### Class I: Retrotransposons

Retrotransposons transpose through an RNA intermediate. The element is transcribed, the RNA is reverse-transcribed into DNA, and the new DNA copy integrates elsewhere. The original copy stays in place, so copy number grows.

```plaintext
Copy-and-paste via RNA (text only)

  Genomic TE (DNA)
        │  transcription (host RNA polymerase)
        ▼
      RNA transcript
        │  reverse transcription (element-encoded RT)
        ▼
    New DNA copy (cDNA)
        │  integration at a new genomic site
        ▼
  Genomic TE (original)  +  Genomic TE (new copy)
```

#### LTR Retrotransposons

**Structure:** An LTR retrotransposon is flanked by **long terminal repeats (LTRs)**, identical direct repeats at each end that contain promoter and polyadenylation signals. Between the LTRs, the central region usually encodes:

- ***gag***: structural proteins that form a virus-like particle (VLP)
- ***pol***: protease, reverse transcriptase (RT) with RNase H activity, and integrase (IN)
- In some elements, ***env***, an envelope-like gene (found in retroviruses and a few retrotransposons)

**Mechanism (summary):**

1. The host RNA polymerase II transcribes the element from the 5' LTR.
2. The transcript is translated to produce Gag and Gag-Pol proteins, which package the RNA into VLPs.
3. Within the VLP, RT synthesizes a double-stranded DNA copy, using a tRNA primer that binds the primer-binding site (PBS) and a polypurine tract (PPT) for second-strand priming. The two LTRs are regenerated during this process.
4. Integrase carries out integration of the DNA into a new site, creating a staggered cut. The host repairs the gaps, producing a target site duplication (typically 4 to 6 bp for LTR elements).

**Relationship to retroviruses:** Retroviruses (e.g., HIV) are LTR retrotransposons that acquired an *env* gene and the ability to leave the cell and infect others. When a retrovirus integrates into a germline cell and is inherited, it becomes an **endogenous retrovirus (ERV)**. About 8% of the human genome is ERV-derived, mostly as ancient, inactive remnants.

**Solo LTRs:** Homologous recombination between the two LTRs of one element deletes the internal sequence and leaves a single LTR. Most ERV-derived sequences in the human genome are solo LTRs.

#### Non-LTR Retrotransposons: LINEs

**LINE-1 (L1)** is the only currently autonomous retrotransposon in humans.

**Structure of a full-length human L1 (about 6 kb):**

| Region | Function |
| --- | --- |
| 5' UTR | Contains an internal promoter |
| ORF1 | Encodes ORF1p, an RNA-binding protein with chaperone activity |
| ORF2 | Encodes ORF2p, which has endonuclease (EN) and reverse transcriptase (RT) activities |
| 3' UTR | Includes a polyadenylation signal and ends with a poly(A) tail |

**Mechanism: target-primed reverse transcription (TPRT):**

1. L1 is transcribed by RNA polymerase II, and the RNA is exported to the cytoplasm.
2. ORF1p and ORF2p are translated and bind the L1 RNA that encoded them (a phenomenon called **cis preference**), forming a ribonucleoprotein (RNP) particle.
3. The RNP re-enters the nucleus.
4. The ORF2p endonuclease nicks the bottom strand of genomic DNA at a degenerate consensus (commonly cited as 5'-TTTT/AA-3'), exposing a free 3'-OH.
5. The poly(A) tail of the L1 RNA anneals to the T-rich nicked strand, and the 3'-OH primes reverse transcription of the L1 RNA directly at the target site.
6. The second strand is nicked and synthesized by host machinery, and gaps are repaired, creating a TSD (variable in length, often 7 to 20 bp).

**5' truncation:** Reverse transcription often stops early, so most new L1 insertions are 5'-truncated. The average inserted L1 is only about 900 bp, and fewer than 1% of L1 copies in the genome are full length. Truncated copies lack the promoter and are therefore inactive.

**Human L1 activity:**

- The human genome contains roughly 500,000 L1-derived sequences (about 17% of the genome), but on the order of 80 to 100 copies per individual genome are thought to be retrotransposition-competent (estimates vary, with a small number of "hot" L1s responsible for most activity).
- An estimated 1 in 50 to 1 in 100 human births carries a new L1 insertion (estimates vary by method and study).

#### SINEs: Alu Elements

**SINEs** (short interspersed nuclear elements) are short (under about 500 bp), non-autonomous, and derived from small RNA genes.

- **Alu** elements (about 300 bp) are the most abundant SINE in the human genome, with roughly 1.1 million copies making up about 10% of the genome.
- Alu is derived from the 7SL RNA gene (part of the signal recognition particle) and is primate-specific.
- Alu has no protein-coding capacity. It is transcribed by RNA polymerase III, and its RNA hijacks L1 ORF2p (it is thought to associate with ribosomes and capture the nascent protein) to be reverse-transcribed.
- Alu consensus structure: two similar monomers joined by an A-rich linker, with a 3' poly(A) tail.
- Alu elements are rich in CpG dinucleotides, which makes them hotspots for methylation-driven C→T mutation.
- Because Alu elements are numerous and similar in sequence, **non-allelic homologous recombination (NAHR)** between Alu copies is a common cause of deletions, duplications, and other structural rearrangements.

#### SVA Elements

**SVA** (SINE-R, VNTR, and Alu) elements are composite, hominid-specific, non-autonomous retrotransposons (about 2 kb), with a few thousand copies in the human genome. They are mobilized by L1 machinery. Some insertions cause disease.

---

### Class II: DNA Transposons

DNA transposons move without an RNA intermediate. The classic form uses a transposase.

#### Cut-and-Paste Transposons

**Structure of a typical autonomous element:**

```plaintext
 ┌─────────────────────────────────────────────────┐
 │ TIR │      transposase gene        │ TIR │
 └─────────────────────────────────────────────────┘
   ▲  terminal inverted repeats (TIRs)  ▲
   Flanked on each side by a target site duplication (TSD)
```

- **Terminal inverted repeats (TIRs):** short sequences at each end, in opposite orientation, that the transposase recognizes.
- **Transposase gene:** encodes the enzyme that binds the TIRs, cuts the element out, and inserts it elsewhere.

**Mechanism (summary):**

1. Transposase binds the TIRs at both ends and brings them together, forming a **synaptic complex** (also called a transpososome).
2. The transposase excises the element from the donor site by cleaving both strands at each end. The donor site is left with a double-strand break.
3. The transposase cuts a target DNA site in a staggered fashion (the stagger length equals the TSD length, characteristic of each family), and joins the element's ends to the cut target.
4. Host DNA repair fills the single-strand gaps at the insertion site, creating the TSD.
5. The donor site's double-strand break is repaired by NHEJ (often leaving a small "footprint" scar, which may cause a frameshift mutation) or by HR using the sister chromatid or homologous chromosome as a template (which can restore the element).

**Many DNA transposons use a DDE-motif transposase,** named for the conserved catalytic aspartate-aspartate-glutamate residues. This catalytic domain is structurally related to retroviral integrases, which supports an evolutionary relationship between DNA transposons and retroelements.

**Why copy number can increase in a "cut-and-paste" system:**

- Transposition tends to occur soon after DNA replication, when the donor locus has replicated and one of the two sister copies can act as a template for repair. If the donor is repaired from the sister, the element is restored at the original site while a copy also inserts elsewhere.
- Transposition from a replicated site to an unreplicated target can also produce a net gain.

#### Examples of Eukaryotic DNA Transposons

| Element | Organism | Notes |
| --- | --- | --- |
| ***Ac/Ds*** | Maize | *Ac* (Activator) encodes transposase. *Ds* (Dissociation) is a non-autonomous derivative that moves only when *Ac* is present. Their movement into and out of pigment genes causes variegated kernels. |
| **P element** | *Drosophila melanogaster* | Spread rapidly through natural populations in the 20th century. Causes **hybrid dysgenesis**: crosses between P-containing males and P-lacking females give sterile progeny, because the eggs lack the maternal piRNAs needed to repress P elements. |
| **Tc1/mariner family** | Wide distribution, from nematodes to vertebrates | Very widespread superfamily. |
| **hAT family** | Plants, insects, vertebrates | Named for *hobo*, *Ac*, and *Tam3*. |
| ***Sleeping Beauty*** | Reconstructed from inactive fish Tc1/mariner-like copies | A resurrected, active transposon used as a gene-delivery tool. |
| **piggyBac** | Isolated from a moth | Used in genetic engineering. |

#### Helitrons

**Helitrons** transpose by a **rolling-circle** mechanism, lacking TIRs. They typically begin with 5'-TC and end with CTRR-3', and often form hairpins near the 3' end. They encode a Rep/Helicase protein. Helitrons are noted for **capturing and mobilizing fragments of host genes**, which makes them an important driver of gene shuffling in maize and some other organisms.

#### Polintons (Mavericks)

**Polintons** are large (15 to 20 kb) DNA elements found in diverse eukaryotes. They encode a protein-primed DNA polymerase B and an integrase. They are thought to be related to certain viruses and virophages. Their mechanism is thought to involve a self-synthesizing, extrachromosomal intermediate (this mechanism is based on structural and comparative evidence and is less directly demonstrated than for other classes).

---

### Bacterial Transposable Elements

Bacteria carry several types of mobile elements, many of which have central medical importance.

| Type | Structure | Notes |
| --- | --- | --- |
| **Insertion sequences (IS elements)** | Short (about 0.7 to 2.5 kb), carry only a transposase gene flanked by short inverted repeats | The simplest TEs. Insertion into a gene typically inactivates it. |
| **Composite transposons** | Two IS elements flank a central cargo region (often an antibiotic-resistance gene) | Example: Tn5 (kanamycin resistance), Tn10 (tetracycline resistance). The IS elements can transpose together, carrying the cargo. |
| **Non-composite (unit) transposons** | Carry transposase (and often a resolvase) plus cargo genes, flanked by short inverted repeats | Example: Tn3 family (replicative transposition, ampicillin resistance via *bla*). |
| **Conjugative transposons (integrative conjugative elements, ICEs)** | Excise to form a circular intermediate, transfer by conjugation, and integrate into a recipient genome | Spread resistance genes between species. |
| **Mu phage** | A bacteriophage that replicates by transposition | Integrates at nearly random sites. Used in transposon mutagenesis. |

#### Replicative vs. conservative transposition

| Mode | Description | Intermediate | Result |
| --- | --- | --- | --- |
| **Conservative (cut-and-paste)** | The element is excised and reinserted | Linear excised element | The element moves to a new site; donor site is broken and repaired |
| **Replicative (copy-and-paste)** | The element is copied, with one copy at the donor and one at the target | **Cointegrate**: donor and target replicons fused, with two copies of the element | Cointegrate is resolved by a resolvase (e.g., TnpR in Tn3) via site-specific recombination at the *res* site, giving two replicons, each with one copy |

**Importance:** Transposons and integrons with antibiotic-resistance cargo are central to the spread of **multidrug resistance** among bacterial populations, especially when carried on plasmids that move by conjugation.

---

### Effects of Transposition on the Genome

#### Mutagenic effects

TE insertions can alter the genome in many ways:

| Mechanism | Consequence | Example |
| --- | --- | --- |
| **Insertion into an exon** | Disrupts the coding sequence, usually causing loss of function | L1 insertion into the *F8* gene causing hemophilia A (first reported human L1 disease insertion) |
| **Insertion into an intron** | Can cause aberrant splicing, premature polyadenylation, or exon skipping | Alu insertions in various disease genes |
| **Insertion into a regulatory region** | Changes expression level or pattern | LTR insertions altering gene expression |
| **Provision of new regulatory sequences** | TEs carry promoters, enhancers, and splice sites that can be co-opted | ERV-derived promoters driving gene expression in some tissues |
| **Excision footprint** | Imperfect repair of the donor site leaves small insertions or deletions | Frameshifts after DNA transposon excision |
| **Ectopic recombination** | Recombination between dispersed copies of the same TE family causes deletions, duplications, inversions, translocations | Alu–Alu recombination causing deletions and duplications |
| **DNA damage** | Transposition intermediates create DSBs, which can lead to chromosomal rearrangements |  |
| **Gene duplication and shuffling** | Retrotransposition of cellular mRNAs by L1 machinery produces **processed pseudogenes**; occasionally these are functional retrogenes. Helitrons and some others can capture gene fragments | Processed pseudogenes lack introns and have a poly(A) tail and flanking TSDs |
| **Transduction** | L1 can carry flanking 3' genomic sequence along with it (3' transduction) and insert it elsewhere |  |

#### Genome size and architecture

- TE content is a major determinant of **genome size** differences among eukaryotes (the "C-value paradox"). Maize (about 2.3 Gb) is roughly 85% TE-derived, and the large genomes of some salamanders and conifers have very high TE content.
- TEs accumulate in **heterochromatin**, including centromeric and pericentromeric regions, and contribute to chromosomal structure.
- In *Drosophila*, **telomere maintenance** uses specialized non-LTR retrotransposons (*HeT-A*, *TART*, and *TAHRE*) rather than telomerase. Telomerase itself is thought to be evolutionarily related to retroelement reverse transcriptases.

---

### Beneficial Contributions and Domestication

Although often harmful, TEs have contributed to host evolution.

| Example | Description |
| --- | --- |
| **V(D)J recombination** | The vertebrate adaptive immune system assembles antibody and T-cell receptor genes using the RAG1/RAG2 recombinase, which is thought to have evolved from a transposase of the *Transib* family. RAG-mediated recombination resembles transposition, and the recombination signal sequences resemble TIRs. |
| **Syncytins** | Genes derived from ERV *env* genes that encode fusogenic proteins essential for **placenta** formation in mammals. Different mammalian lineages have independently captured different ERV *env* genes (convergent evolution). |
| **Regulatory evolution** | TE-derived sequences supply a substantial fraction of transcription factor binding sites, enhancers, and promoters, and can rewire gene regulatory networks. Examples include ERV-derived enhancers in the interferon response and in pluripotency networks. |
| **Telomere maintenance in *Drosophila*** | Retrotransposons replace telomerase function. |
| **CENP-B** | A human centromere protein derived from a *pogo*-family transposase. |
| **Adaptive insertions** | Examples of TE insertions associated with adaptive phenotypes, such as an insertion upstream of a gene in the peppered moth (*Biston betularia*) that is associated with the dark (carbonaria) morph, and TE-associated changes in pigmentation or stress response in various species. |
| **Cas9-type systems (CRISPR)** | The nucleases of some CRISPR-Cas systems (e.g., Cas9, Cas12) are thought to have evolved from TE-encoded nucleases such as those of the IscB and TnpB families. |

**Key Points**

- Domestication is an example of **exaptation**: a TE-encoded function that was selected for its original self-propagation is later co-opted for a host function.
- The frequency with which TE-derived regulatory elements affect fitness is still being studied, and many of them may be neutral.

---

### Host Defenses Against Transposable Elements

Because TE activity is mutagenic, hosts have evolved layered defenses.

```mermaid
flowchart TD
    A["TE transcription"] --> B{"Host defense systems"}
    B --> C["Transcriptional silencing: DNA methylation and repressive histone marks (H3K9me3)"]
    B --> D["Small RNA pathways: piRNAs (animal germline), siRNAs, RdDM (plants)"]
    B --> E["KRAB zinc finger proteins recruit TRIM28 (KAP1) and SETDB1 (tetrapod vertebrates)"]
    B --> F["RNA and protein restriction: APOBEC3 deaminases, SAMHD1, MOV10, TREX1"]
    B --> G["DNA repair and genome surveillance"]
    C --> H["Reduced TE expression"]
    D --> H
    E --> H
    F --> I["Reduced retrotransposition efficiency"]
```

#### The piRNA pathway (animals)

- **PIWI-interacting RNAs (piRNAs)** are 24 to 31 nucleotide small RNAs that bind PIWI-clade Argonaute proteins (Piwi, Aubergine, and Ago3 in *Drosophila*; MIWI, MILI, and MIWI2 in mice).
- piRNAs are derived from **piRNA clusters**, genomic regions rich in fragments of old TE insertions. A TE that inserts into a cluster becomes a source of antisense piRNAs against its own family.
- **Ping-pong amplification cycle:** Antisense piRNAs guide cleavage of sense TE transcripts, producing new sense piRNAs, which in turn guide cleavage of antisense cluster transcripts. This amplifies the response and acts at the post-transcriptional level.
- Nuclear PIWI proteins direct **transcriptional silencing** by recruiting heterochromatin-inducing factors to TE loci.
- **Maternal deposition:** In *Drosophila*, mothers deposit piRNAs in the egg, which is why P-element hybrid dysgenesis depends on the direction of the cross.

#### DNA methylation and chromatin

- In mammals, TE sequences are heavily methylated at CpG sites. Loss of DNA methylation (e.g., in primordial germ cells during epigenetic reprogramming, and in some cancers) can derepress TEs.
- **KRAB zinc finger proteins (KZFPs)** recognize TE sequences and recruit TRIM28 (KAP1), which recruits SETDB1 (depositing H3K9me3) and other repressive factors. The rapid expansion of KZFP gene families in tetrapods is consistent with an evolutionary "arms race" with TEs.
- **Plants** use **RNA-directed DNA methylation (RdDM)**, in which 24-nt small interfering RNAs guide DNA methyltransferases to TE sequences.

#### Post-transcriptional and post-integration restriction

- **APOBEC3** cytidine deaminases can inhibit L1 and LTR retrotransposons in cell-culture assays (and APOBEC3G restricts retroviruses), though they act by multiple mechanisms, some independent of deamination.
- Other host factors, such as MOV10, TREX1, and SAMHD1, have been reported to limit retrotransposition, with relative importance varying with cell type.

#### Evolutionary dynamics: the arms race

- TEs that escape silencing can burst in copy number, whereas hosts evolve new defenses, which TEs may then escape. This dynamic is a proposed explanation for the rapid turnover of TE families between species. (The idea is well supported in several systems, but the full quantitative picture is under study.)
- **Horizontal transfer:** TEs can move between species (e.g., the P element appears to have entered *D. melanogaster* from *D. willistoni* in the 20th century). This provides a way to enter naive genomes that have no defenses against the element.

---

### Transposable Elements in Human Disease

#### Germline insertions

| Disease | Gene | TE type |
| --- | --- | --- |
| Hemophilia A | *F8* | L1 insertion |
| Hemophilia B | *F9* | Alu or L1 insertions (various reported) |
| Neurofibromatosis type 1 | *NF1* | Alu and L1 insertions (various reported) |
| Duchenne muscular dystrophy | *DMD* | L1 and Alu insertions (various reported) |
| Breast cancer predisposition | *BRCA1/2* | Alu insertions or Alu-mediated rearrangements |
| X-linked dystonia-parkinsonism | *TAF1* region | SVA insertion (a founder variant in a specific population) |
| Fukuyama congenital muscular dystrophy | *FKTN* | SVA insertion (founder variant in Japan) |

An estimated several dozen to about a hundred distinct disease-causing TE insertions have been reported in humans, and a small percentage of all de novo mutations are estimated to be TE insertions (values vary between studies).

#### Somatic retrotransposition

- **Cancer:** Many epithelial tumors (colorectal, lung, ovarian, and others) show somatic L1 insertions, and some insertions inactivate tumor suppressors (e.g., *APC* in colorectal cancer). Many are likely passenger events. Frequencies vary widely among cancer types.
- **Brain:** Studies have reported L1 retrotransposition in neuronal progenitors, leading to somatic mosaicism in the brain. The scale and functional significance of this are debated, and different methods have produced different estimates.
- **Aging and senescence:** L1 derepression has been reported in senescent cells and in aged tissues, with an associated innate immune (interferon) response. The causal contribution to aging is under investigation.

#### Immune and autoimmune links

- Reverse-transcribed TE-derived cDNAs and TE RNA can be sensed by innate immune pathways (such as cGAS–STING), which may contribute to inflammation in some autoimmune and neurological conditions, such as Aicardi–Goutières syndrome (which is caused by defects in nucleic acid-processing genes, including *TREX1*). Whether TE activity is a primary cause in such conditions is still being studied.
- Expression of ERV-derived sequences in tumors can generate antigens that may be targeted by the immune system, and the relevance for immunotherapy is an area of active research.

---

### Detecting and Studying Transposable Elements

#### Computational annotation

| Approach | Principle | Examples of tools |
| --- | --- | --- |
| **Homology-based** | Align genome to a library of known TE consensus sequences | RepeatMasker with Dfam or Repbase libraries |
| ***De novo* repeat discovery** | Identify repeated sequence families without prior knowledge | RepeatModeler, EDTA (plant-focused pipeline) |
| **Structure-based** | Search for hallmark features (LTR pairs, TIRs, TSDs, ORFs) | LTR_harvest and LTR_finder (LTRs), MITE-Hunter and others for small non-autonomous elements |
| **Insertion detection from short reads** | Find reads or read pairs that span a TE-genome junction | MELT, TEMP, xTea, and others |
| **Long-read sequencing** | Reads that span the full TE and flanking sequence resolve insertions in repetitive regions | Often used for structural variants and to resolve complex repeats |

*Tool names and versions evolve, so check current documentation before use.*

#### Experimental approaches

- **Retrotransposition reporter assays:** An L1 element tagged with a reporter cassette, such as an antibiotic resistance gene or GFP, that is interrupted by an intron in the opposite orientation, such that the reporter becomes functional only after transcription, splicing, reverse transcription, and integration. This confirms a complete retrotransposition cycle.
- **Transposon mutagenesis:** Using active transposons (e.g., Tn5, *Sleeping Beauty*, piggyBac, Mu) to generate random insertions for genetic screens. In bacteria, transposon sequencing (Tn-seq) maps insertions and measures fitness effects genome-wide.
- **Enhancer and gene trapping:** Using transposons carrying reporter genes to detect expression patterns in insertion sites.
- **Small-RNA sequencing and ChIP-seq:** To characterize piRNA populations and chromatin marks over TEs.

**Worked Example: Reading an insertion signature**

Suppose a sequence analysis of a new insertion in a human gene reveals the following features:

- A 5' truncated element of about 1.2 kb ending in a poly(A) tail
- Flanking direct repeats of 14 bp on each side
- The insertion site has a 5'-TTTT/AA-3' like motif

**Interpretation:**

1. The poly(A) tail and 5' truncation are hallmarks of **TPRT-mediated non-LTR retrotransposition**.
2. TSDs of a variable length (here 14 bp) are consistent with L1 (length is variable for L1, whereas Alu and L1 TSDs are commonly in the 7 to 20 bp range).
3. The EN consensus motif at the site supports an L1 ORF2p endonuclease-based insertion.
4. The sequence identity of the insert (for example, 6 kb full-length vs. 300 bp Alu) would determine whether it is an L1 or a trans-mobilized element such as Alu.

---

### Transposable Elements as Biotechnology Tools

| Tool | Description |
| --- | --- |
| **Transposon mutagenesis** | Random insertional mutagenesis in bacteria (Tn5, Mariner-based systems), *Drosophila* (P element), mouse (*Sleeping Beauty*, piggyBac), and plants (Tos17, T-DNA, *Ac/Ds*). |
| **Gene delivery and gene therapy vectors** | *Sleeping Beauty* and piggyBac are used for stable integration of transgenes (for example, in engineered T cells), with the advantage of lacking viral components. |
| **Insertion-based genetic screens in cancer models** | Active transposons used to mutagenize somatic tissues in mice and identify cancer-driving genes by common insertion sites. |
| **Retroviral and lentiviral vectors** | Derived from retroviruses (LTR retrotransposon relatives) for gene transfer. Insertional mutagenesis is a recognized safety concern, as in early gene-therapy trials where integration near the *LMO2* oncogene was linked to leukemia. |
| **CRISPR-associated transposons (CAST)** | Systems in which Cas-like proteins guide TE-related machinery to specific sites to insert DNA without double-strand breaks. These are an active area of research. |

---

### Quantitative Concepts

#### Genome content calculation

**Worked Example: Fraction of genome and copy number**

Suppose the human haploid genome is $3.1 \times 10^{9}$ bp and Alu elements make up 10% of it, with an average length of 300 bp.

$$\text{Number of Alu copies} \approx \frac{0.10 \times 3.1 \times 10^{9}}{300} \approx 1.03 \times 10^{6}$$

This agrees with the commonly cited figure of about one million copies.

#### Insertion rate and its consequence

**Worked Example:** If new L1 insertions occur at approximately 1 per 100 live births (illustrative, since published estimates vary), and each insertion is equally likely to fall into any position, then for a gene covering 0.05% of the genome (that is, a fraction of $5 \times 10^{-4}$) and with insertion into any part of the gene disrupting function (a simplifying assumption):

$$P(\text{disruptive L1 insertion in this gene per birth}) \approx 0.01 \times 5\times10^{-4} = 5 \times 10^{-6}$$

This illustrates the arithmetic of rare events only. Real insertion sites are not uniformly random (L1 preferentially inserts at AT-rich sites), and many insertions into a gene would not be disruptive.

#### Estimating the age of a TE copy

Newly inserted LTR retrotransposons have identical 5' and 3' LTRs. Afterward, the two LTRs accumulate mutations independently, so their divergence can be used as a molecular clock:

$$T = \frac{d}{2\mu}$$

where $d$ is the proportion of nucleotide differences between the two LTRs and $\mu$ is the neutral substitution rate per site per unit time.

**Worked Example:** Suppose the two LTRs of an element differ at 2% of sites ($d = 0.02$), and the neutral rate is $\mu = 2.0 \times 10^{-9}$ per site per year.

$$T = \frac{0.02}{2 \times 2.0 \times 10^{-9}} = \frac{0.02}{4.0 \times 10^{-9}} = 5 \times 10^{6} \text{ years}$$

so the insertion occurred about 5 million years ago, under these assumed values. The estimate is only as reliable as the assumed rate, and gene conversion or CpG hypermutability (which accelerates divergence) can bias it.

**Key Points**

- Older TE copies show greater divergence from their family consensus, so the **age distribution** of a TE family can be read from its sequence divergence profile. Bursts of activity appear as peaks.
- Species-specific TE activity bursts are one source of lineage-specific genome differences.

---

### Common Misconceptions

| Misconception | Clarification |
| --- | --- |
| "TEs are 'junk DNA' with no function." | Many copies are inert, but TEs have supplied genes, regulatory sequences, and structural functions. The proportion of TE-derived sequence that is functional is still a topic of study. |
| "All TEs move by cut-and-paste." | Only some DNA transposons do. Retrotransposons copy via RNA, and others (Helitrons, Polintons) use different mechanisms. |
| "Most TE copies in the genome can still transpose." | Most are truncated, mutated, or silenced relics. |
| "Retroviruses and retrotransposons are unrelated." | LTR retrotransposons and retroviruses are closely related, and endogenous retroviruses are former infections that became inherited. |
| "TEs always cause harm." | Many insertions are neutral and a few are harmful, while some have been co-opted in ways that are beneficial. |
| "TEs insert completely at random." | Many elements show target preferences, such as AT-rich sites for L1, or preference for particular chromatin states or gene-proximal regions for some LTR elements. |
| "Transposition leaves the donor site unchanged for DNA transposons." | Excision creates a double-strand break at the donor site, and repair can leave a footprint or restore the element. |
| "Alu elements encode their own proteins." | Alu has no protein-coding capacity and relies on L1-encoded enzymes. |

---

### Checkpoint Questions

**Check your understanding before moving on.**

1. What distinguishes Class I from Class II transposable elements?

   *Answer:* Class I elements (retrotransposons) transpose through an RNA intermediate that is reverse-transcribed, usually increasing copy number. Class II elements (DNA transposons) transpose as DNA, commonly through a transposase-catalyzed cut-and-paste mechanism.
2. Why do new transposon insertions flanked by short direct repeats provide evidence about the mechanism?

   *Answer:* The direct repeats are target site duplications, produced when the enzyme makes a staggered cut in the target DNA and the host fills in the gaps after the element is joined to the cut ends. Their presence indicates an insertion event, and their characteristic length can help identify the family.
3. Alu elements have no protein-coding genes, yet there are over a million copies in the human genome. How have they spread?

   *Answer:* Alu RNA is transcribed by RNA polymerase III and is reverse-transcribed and integrated using the ORF2 protein (endonuclease and reverse transcriptase) from LINE-1, so Alu is a non-autonomous element that depends on L1 in trans.
4. Why are most L1 copies in the human genome short?

   *Answer:* Reverse transcription during TPRT frequently terminates before reaching the 5' end of the RNA, so most insertions are 5'-truncated. Truncated copies lack the 5' promoter and therefore are inactive.
5. How does the piRNA pathway restrain transposons in the animal germline?

   *Answer:* piRNAs derived from piRNA clusters guide PIWI proteins to complementary TE transcripts for cleavage (post-transcriptional silencing, with ping-pong amplification) and recruit chromatin-modifying factors to TE loci to silence transcription.
6. Give two examples where a transposable element has contributed a beneficial function to a host.

   *Answer:* Syncytin genes derived from ERV *env* genes are required for placenta formation in mammals, and the RAG1/RAG2 recombinase of the vertebrate adaptive immune system is thought to derive from a transposase. (CENP-B and *Drosophila* telomere retrotransposons are further examples.)
7. Two LTRs of an element differ at 1.5% of sites, and the neutral substitution rate is $1.5 \times 10^{-9}$ per site per year. Estimate the insertion age.

   *Answer:* $T = 0.015 / (2 \times 1.5 \times 10^{-9}) = 5 \times 10^{6}$ years, or about 5 million years.

---

**Conclusion**

Transposable elements are mobile DNA sequences that move or copy themselves within genomes. They fall into two major classes: retrotransposons, which spread via an RNA intermediate by reverse transcription (LTR elements, LINEs, SINEs, and SVAs), and DNA transposons, which move as DNA through transposase-mediated cut-and-paste or other mechanisms (including Helitrons and Polintons). Bacteria carry IS elements, composite and unit transposons, and conjugative elements that help spread antibiotic resistance. TE insertions are an important source of mutation: they can disrupt genes, alter regulation, promote ectopic recombination, shuffle genes, and expand genomes. They are also a source of evolutionary innovation, as seen in syncytins, V(D)J recombination, and regulatory networks. Hosts defend themselves with layered mechanisms (DNA methylation, KRAB zinc finger proteins, piRNAs, RdDM, and restriction factors), producing an evolutionary arms race. TEs contribute to human disease through germline and somatic insertions, and they underpin many research and biotechnology tools. They can be detected through sequence features (TSDs, TIRs, LTRs, poly(A) tails), computational annotation, and reporter assays.

**Related Topics**

- Insertion sequences and antibiotic resistance spread (plasmids, integrons, conjugation)
- Retroviruses and endogenous retroviruses
- Epigenetic silencing: DNA methylation and histone modification
- Small RNA pathways (piRNA, siRNA, miRNA, RNA interference)
- V(D)J recombination and adaptive immunity
- Genome size evolution and the C-value paradox
- Horizontal gene transfer
- Structural variation and non-allelic homologous recombination
- Genome annotation and repeat masking
- Gene therapy vectors and genome engineering (CRISPR-associated transposons)
- Somatic mosaicism in cancer and the brain
- Molecular clocks and neutral evolution
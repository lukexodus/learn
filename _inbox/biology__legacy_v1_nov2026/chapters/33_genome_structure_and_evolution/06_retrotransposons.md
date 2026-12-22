## Retrotransposons


### Definition and Overview

**Retrotransposons** (Class I transposable elements) are mobile genetic elements that replicate through an **RNA intermediate**. A retrotransposon is transcribed into RNA. That RNA is reverse-transcribed by a reverse transcriptase (RT) into complementary DNA (cDNA), and the cDNA is integrated at a new genomic location. The original copy stays in place, so each transposition event increases the copy number. For this reason the mechanism is called **copy-and-paste**.

This contrasts with **DNA transposons** (Class II elements), which move as DNA through a transposase, usually by cut-and-paste excision and reinsertion.

Retrotransposons are a major structural component of eukaryotic genomes. They influence genome size, gene regulation, chromosome architecture, genetic disease, and the origin of new genes.

**Key Points**

- Retrotransposons replicate via an RNA intermediate and RT-dependent cDNA synthesis.
- Replication is copy-and-paste, so activity expands copy number and genome size.
- They are evolutionarily related to retroviruses. Retroviruses are essentially LTR retrotransposons that acquired an envelope (*env*) gene and an extracellular phase.
- Most copies in a genome are inactive fossils, but a small number of active "source" elements drive ongoing mobilization.
- Hosts silence retrotransposons through epigenetic, RNA-interference, and innate-immunity pathways.

### Genomic Abundance

Retrotransposon content varies widely across eukaryotes. Values below are approximate and depend on the assembly, annotation pipeline, and repeat library used.

| Organism | Approx. fraction of genome from TEs | Dominant retrotransposon types |
| --- | --- | --- |
| *Homo sapiens* | ~45% (retroelements ~42%) | LINE-1 (~17%), Alu SINE (~10%), LTR/ERV (~8%) |
| *Mus musculus* | ~37–40% | LINE-1, B1/B2 SINEs, ERVs (IAP, MERV-L) |
| *Zea mays* (maize) | ~85% | Ty3/Gypsy and Ty1/Copia LTR retrotransposons |
| *Triticum aestivum* (bread wheat) | ~80–85% | Gypsy and Copia LTR retrotransposons |
| *Arabidopsis thaliana* | ~20% | Gypsy and Copia, concentrated in pericentromeric heterochromatin |
| *Drosophila melanogaster* | ~15–20% | LTR elements (e.g., *gypsy*, *copia*), non-LTR elements (*I*, *jockey*, *HeT-A*) |
| *Saccharomyces cerevisiae* | ~3% | Ty1–Ty5 LTR retrotransposons |

The wide variation in plant genome size (C-value variation) is strongly correlated with the abundance of LTR retrotransposons.

### Classification

Retrotransposons are classified using structural features, the organization of coding domains, and RT phylogeny. The widely used hierarchical scheme divides Class I into orders and superfamilies.

```mermaid
flowchart TD
    A["Transposable Elements"] --> B["Class I: Retrotransposons - RNA intermediate"]
    A --> C["Class II: DNA Transposons - DNA intermediate"]
    B --> D["LTR Retrotransposons"]
    B --> E["DIRS-like - tyrosine recombinase"]
    B --> F["Penelope-like Elements - PLE"]
    B --> G["LINEs - non-LTR, autonomous"]
    B --> H["SINEs - non-LTR, non-autonomous"]
    D --> D1["Ty3/Gypsy - Metaviridae"]
    D --> D2["Ty1/Copia - Pseudoviridae"]
    D --> D3["Bel-Pao"]
    D --> D4["Endogenous Retroviruses - ERVs"]
    G --> G1["L1 - human LINE-1"]
    G --> G2["RTE, Jockey, I, CR1"]
    G --> G3["R2 - site-specific"]
    H --> H1["Alu - from 7SL RNA"]
    H --> H2["B1, B2, MIR - tRNA/7SL-derived"]
    H --> H3["SVA - composite"]
```

#### Autonomous vs. Non-Autonomous Elements

- **Autonomous elements** encode the proteins needed for their own retrotransposition (e.g., Gag, RT, integrase or endonuclease).
- **Non-autonomous elements** lack functional coding capacity and hijack the machinery of autonomous partners. Examples are Alu and SVA elements, which parasitize LINE-1 proteins, and processed pseudogenes.

### LTR Retrotransposons

#### Structure

LTR retrotransposons are flanked by two **long terminal repeats (LTRs)**, which are identical in sequence at the moment of insertion. Each LTR is typically 100 bp to several kilobases long and is organized into three regions:

- **U3** (unique 3′): contains the enhancer and promoter elements.
- **R** (repeat): the transcript begins at the first nucleotide of R in the 5′ LTR and is polyadenylated at the end of R in the 3′ LTR.
- **U5** (unique 5′).

The internal region contains:

- **PBS (primer binding site)**: complementary to the 3′ end of a host tRNA used as the RT primer (e.g., initiator tRNA<sup>Met</sup> for Ty1).
- ***gag***: encodes the structural capsid and nucleocapsid proteins that assemble into virus-like particles (VLPs).
- ***pol***: encodes protease (PR), reverse transcriptase (RT), RNase H (RH), and integrase (IN).
- **PPT (polypurine tract)**: a purine-rich RNase H-resistant region that primes plus-strand DNA synthesis.
- Target site duplications (TSDs) of 4–6 bp flank the element after integration.

The two major superfamilies differ in the order of *pol* domains:

- **Ty1/Copia**: PR – IN – RT – RH.
- **Ty3/Gypsy**: PR – RT – RH – IN.

LTRs commonly begin with 5′-TG and end with CA-3′. Some Gypsy-like elements also encode an *env*-like gene, and the Drosophila *gypsy* element is a documented infectious example.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 260" width="100%" role="img" aria-label="LTR retrotransposon architecture">
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">LTR Retrotransposon Architecture, Ty3/Gypsy-type (svg_diagram)</text>
<line x1="110" y1="68" x2="705" y2="68" stroke="currentColor" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="408" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Pol II transcript (starts in 5' R, polyadenylated at end of 3' R)</text>
<rect x="20" y="90" width="40" height="40" fill="#f4cccc" stroke="currentColor" />
<text x="40" y="115" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">TSD</text>
<rect x="60" y="90" width="50" height="40" fill="#cfe2f3" stroke="currentColor" />
<text x="85" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">U3</text>
<rect x="110" y="90" width="25" height="40" fill="#9fc5e8" stroke="currentColor" />
<text x="122" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">R</text>
<rect x="135" y="90" width="25" height="40" fill="#b6d7a8" stroke="currentColor" />
<text x="147" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">U5</text>
<rect x="160" y="90" width="20" height="40" fill="#ffe599" stroke="currentColor" />
<text x="170" y="115" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PBS</text>
<rect x="180" y="90" width="130" height="40" fill="#d9d2e9" stroke="currentColor" />
<text x="245" y="115" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">gag</text>
<rect x="310" y="90" width="60" height="40" fill="#fce5cd" stroke="currentColor" />
<text x="340" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PR</text>
<rect x="370" y="90" width="90" height="40" fill="#f9cb9c" stroke="currentColor" />
<text x="415" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">RT</text>
<rect x="460" y="90" width="60" height="40" fill="#fce5cd" stroke="currentColor" />
<text x="490" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">RH</text>
<rect x="520" y="90" width="90" height="40" fill="#f9cb9c" stroke="currentColor" />
<text x="565" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">IN</text>
<rect x="610" y="90" width="20" height="40" fill="#ffe599" stroke="currentColor" />
<text x="620" y="115" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">PPT</text>
<rect x="630" y="90" width="50" height="40" fill="#cfe2f3" stroke="currentColor" />
<text x="655" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">U3</text>
<rect x="680" y="90" width="25" height="40" fill="#9fc5e8" stroke="currentColor" />
<text x="692" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">R</text>
<rect x="705" y="90" width="25" height="40" fill="#b6d7a8" stroke="currentColor" />
<text x="717" y="115" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">U5</text>
<rect x="730" y="90" width="40" height="40" fill="#f4cccc" stroke="currentColor" />
<text x="750" y="115" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">TSD</text>
<line x1="60" y1="145" x2="160" y2="145" stroke="currentColor" stroke-width="2" />
<text x="110" y="162" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">5' LTR</text>
<line x1="630" y1="145" x2="730" y2="145" stroke="currentColor" stroke-width="2" />
<text x="680" y="162" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">3' LTR</text>
<line x1="310" y1="145" x2="610" y2="145" stroke="currentColor" stroke-width="2" />
<text x="460" y="162" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">pol (PR - RT - RH - IN)</text>
<text x="400" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Copia-type order of pol domains: PR - IN - RT - RH</text>
<text x="400" y="222" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">TSD = target site duplication (4-6 bp); PBS = primer binding site; PPT = polypurine tract</text>
</svg>

#### Replication Cycle of LTR Retrotransposons

1. **Transcription**: host RNA polymerase II transcribes the element from a promoter in the 5′ LTR. The mRNA acts as both the translation template and the genomic RNA.
2. **Translation**: Gag and Gag-Pol polyproteins are produced, with Gag-Pol often arising through programmed ribosomal frameshifting or read-through.
3. **VLP assembly**: Gag assembles into virus-like particles that package two copies of genomic RNA, a tRNA primer, and Pol proteins.
4. **Protease processing**: PR cleaves the polyproteins into mature capsid, RT, RH, and IN.
5. **Reverse transcription** inside the particle:
   - The tRNA 3′ end anneals to the PBS and primes minus-strand synthesis, producing minus-strand strong-stop DNA, which contains the R and U5 sequences.
   - RNase H degrades the RNA template portion. The first strand transfer moves the strong-stop DNA to the 3′ R region, using R-R complementarity.
   - Minus-strand synthesis continues, and RNase H degrades most of the RNA except the PPT.
   - The PPT primes plus-strand synthesis. After a second strand transfer at the PBS, synthesis is completed and the double-stranded cDNA is flanked by full LTRs (U3-R-U5).
6. **Nuclear import and integration**: the pre-integration complex enters the nucleus, where IN catalyzes 3′ processing and strand transfer into the host DNA. Staggered cuts followed by gap repair generate TSDs.

```mermaid
flowchart LR
    A["Pol II transcription from 5' LTR"] --> B["Translation of Gag and Gag-Pol"]
    B --> C["VLP assembly with RNA and tRNA primer"]
    C --> D["Reverse transcription in VLP"]
    D --> E["Minus-strand strong-stop DNA"]
    E --> F["First strand transfer"]
    F --> G["Plus-strand priming at PPT"]
    G --> H["Second strand transfer at PBS"]
    H --> I["Double-stranded cDNA with full LTRs"]
    I --> J["Integrase-mediated integration and TSD formation"]
```

#### Integration Site Preferences in Yeast

Different Ty elements in *S. cerevisiae* show characteristic targeting:

- **Ty1**: integrates upstream of Pol III-transcribed genes (e.g., tRNA genes), guided by an interaction between integrase and the Pol III subunit AC40.
- **Ty3**: integrates at the transcription start sites of Pol III genes through interactions with TFIIIB and TFIIIC.
- **Ty5**: integrates into silent heterochromatin, directed by interaction between integrase and the silencing factor Sir4.

This targeting limits damage to essential protein-coding genes and is a clear example of host-element coevolution.

#### Copy Number Control in Ty1

Ty1 shows a form of copy number control (CNC), mediated in part by p22, a truncated Gag-derived protein that interferes with VLP function. This is an element-encoded mechanism that restrains its own proliferation.

#### Plant LTR Retrotransposon Examples

- **Tos17** (rice): activated in tissue culture and widely used to generate insertional mutant libraries.
- **Tnt1** (tobacco): used for insertional mutagenesis in model legumes such as *Medicago truncatula*.
- **ONSEN** (Arabidopsis Copia family): transcriptionally activated by heat stress, and transposes when epigenetic silencing is compromised.
- **BARE-1** (barley): a highly abundant Copia-type element used in population studies.

#### Solo LTRs

Homologous recombination between the two LTRs of a single element deletes the internal region and leaves one **solo LTR**. In the human genome the large majority of LTR-derived sequences are solo LTRs, which retain regulatory sequences but lack coding capacity.

### Endogenous Retroviruses (ERVs)

**Endogenous retroviruses** are retroviral proviruses that integrated into the germline and are inherited vertically. They resemble LTR retrotransposons but originated from infectious retroviruses.

- ERV-derived sequences make up about 8% of the human genome.
- **HERV-K (HML-2)** is the youngest human ERV group. Some insertions are polymorphic among humans.
- Most ERVs have accumulated mutations, deletions, or silencing marks and cannot produce infectious virions.
- In mice, active ERVs such as IAP elements remain a source of new mutations (e.g., the agouti viable yellow allele, $A^{vy}$, caused by an IAP insertion).
- ERV *env* genes have been repeatedly domesticated as **syncytins**, which mediate placental cell fusion in many mammalian lineages.

### Non-LTR Retrotransposons

Non-LTR retrotransposons lack LTRs and are mobilized through **target-primed reverse transcription (TPRT)**.

#### LINEs (Long Interspersed Nuclear Elements)

The human LINE-1 (L1) is the only currently active autonomous retrotransposon in humans. Its features are:

- **Length**: about 6 kb in full-length form.
- **Copy number**: about 500,000 copies, approximately 17% of the genome. Fewer than 1% are full length, and most are 5′ truncated.
- **5′ UTR**: contains an internal Pol II promoter and an antisense promoter.
- **ORF1**: encodes ORF1p (~40 kDa), an RNA-binding protein with nucleic acid chaperone activity.
- **ORF2**: encodes ORF2p (~150 kDa), with endonuclease (EN), reverse transcriptase (RT), and a cysteine-rich domain.
- **3′ UTR**: ends in a poly(A) tract.
- **ORF0**: a primate-specific antisense open reading frame reported to enhance retrotransposition.
- An average human genome is estimated to contain roughly 80–100 retrotransposition-competent L1s, and only a few "hot" elements account for most activity.

**Cis preference**: L1 proteins preferentially act on the RNA that encoded them, forming a ribonucleoprotein (RNP) particle. This cis preference limits, but does not abolish, trans-mobilization of Alu elements and cellular mRNAs.

#### Target-Primed Reverse Transcription (TPRT)

```mermaid
flowchart TD
    A["L1 transcription by Pol II"] --> B["Export to cytoplasm and translation of ORF1p and ORF2p"]
    B --> C["L1 RNP forms with the encoding RNA"]
    C --> D["Nuclear entry"]
    D --> E["ORF2p endonuclease nicks bottom strand at degenerate 5'-TTTT/A-3' site"]
    E --> F["Exposed 3'-OH from T-rich DNA anneals to poly-A tail of L1 RNA"]
    F --> G["ORF2p RT primes first-strand cDNA synthesis"]
    G --> H["Top-strand cleavage at staggered position"]
    H --> I["Second-strand synthesis and repair"]
    I --> J["New insertion flanked by TSDs and ending in poly-A tail"]
```

Hallmarks of a new L1 insertion:

- Target site duplications of variable length, typically 7–20 bp.
- A poly(A) tail at the 3′ end.
- A degenerate endonuclease cleavage consensus, roughly 5′-TTTT/AA-3′.
- Frequent 5′ truncation, with an average inserted length of about 900 bp, attributed to incomplete reverse transcription or premature termination.
- Occasional 5′ inversion, attributed to a twin-priming mechanism.
- 3′ transduction, in which downstream flanking sequence is co-mobilized through read-through transcription past the weak L1 polyadenylation signal.

#### Other Non-LTR Mechanisms

- **R2 elements** insert site-specifically into 28S rDNA of many arthropods. R2 uses an ORF with RT and a restriction-like endonuclease domain, and it cleaves both DNA strands sequentially.
- **Drosophila telomeric retrotransposons** (*HeT-A*, *TART*, *TAHRE*) maintain chromosome ends by repeated transposition to telomeres, replacing the telomerase-based mechanism found in most eukaryotes.
- Telomerase reverse transcriptase (TERT) is evolutionarily related to retroelement RTs.

### SINEs and Composite Elements

**SINEs (Short Interspersed Nuclear Elements)** are non-autonomous retrotransposons of about 100–500 bp. They are derived from Pol III-transcribed RNAs (tRNA, 7SL RNA, or 5S rRNA) and depend on LINE enzymes for mobilization. Typical features are an internal Pol III promoter (A and B boxes), a 3′ A-rich or poly(A) tail, and a 3′ tail that resembles that of the partner LINE.

#### Alu Elements

- Primate-specific SINE of about 280–300 bp, derived from 7SL RNA.
- Dimeric structure: two related monomers (left and right) joined by an A-rich linker, with a poly(A) tail.
- About 1.1–1.2 million copies, approximately 10% of the human genome.
- Subfamilies by age: AluJ (oldest), AluS (intermediate), AluY (youngest, includes polymorphic and recent insertions).
- Alu RNA binds SRP9/14 and is recruited to ribosomes, where it can compete for L1 ORF2p to be reverse-transcribed in trans.
- Because Alu elements are CpG-rich and highly abundant, they are hotspots for **non-allelic homologous recombination (NAHR)** causing deletions and duplications.

#### Other SINEs

- **MIR**: ancient mammalian-wide tRNA-derived SINE, no longer active.
- **B1** (rodent): derived from 7SL RNA, an Alu counterpart.
- **B2** (mouse): derived from tRNA.

#### SVA Elements

**SVA (SINE-R, VNTR, Alu)** is a hominoid-specific composite non-autonomous element, about 2 kb long, with roughly 2,700 copies in the human genome. It contains CCCTCT hexamer repeats, an Alu-like region, a VNTR, and a SINE-R region derived from an HERV-K env–LTR segment. SVA is mobilized by L1 machinery.

#### Processed Pseudogenes

L1 ORF2p can also reverse-transcribe cellular mRNAs, generating **processed pseudogenes**. They lack introns, lack the original promoter, end in a poly(A) tract, and are flanked by TSDs. The human genome contains on the order of 8,000–10,000 of them.

### Other Retrotransposon Lineages

- **DIRS-like elements**: use a tyrosine recombinase instead of a DDE-type integrase, with inverted or split direct repeats rather than classic LTRs.
- **Penelope-like elements (PLEs)**: encode an RT related to telomerase and a GIY-YIG endonuclease. They are found in animals, fungi, plants, and protists, and some retain introns.
- **Bel/Pao**: a Gypsy-related LTR retrotransposon lineage found in animals.

### Comparison of Major Retrotransposon Classes

| Feature | LTR Retrotransposons | LINEs (Non-LTR) | SINEs |
| --- | --- | --- | --- |
| Terminal repeats | Long terminal repeats | None (poly(A) tail or tandem repeat) | None (poly(A) tail) |
| Promoter | In the LTR (Pol II) | Internal Pol II promoter (some are 5′ UTR) | Internal Pol III promoter |
| Autonomy | Autonomous or non-autonomous | Autonomous | Non-autonomous |
| Reverse transcription | In cytoplasmic VLP, tRNA-primed | In nucleus on target DNA (TPRT) | Uses LINE machinery |
| Integration enzyme | Integrase (DDE or tyrosine recombinase) | Endonuclease (EN) | LINE endonuclease |
| TSD length | 4–6 bp | Variable (often 7–20 bp) | Variable |
| Example | Ty1, Ty3, *gypsy*, *copia*, HERV-K | Human L1, R2, *jockey* | Alu, B1, MIR |

### Host Defense and Regulation

Because uncontrolled retrotransposition damages the genome, hosts have evolved layered defenses.

#### Transcriptional and Epigenetic Silencing

- **DNA methylation**: CpG methylation of promoters represses expression. Loss of methylation (e.g., in cancer, or in primordial germ cell reprogramming) can derepress L1 and ERVs.
- **Histone modification**: H3K9me3-dependent heterochromatin is deposited by KRAB zinc-finger proteins (KRAB-ZFPs) that recruit TRIM28 (KAP1) and the methyltransferase SETDB1.
- **HUSH complex** (TASOR, MPP8, periphilin): silences young L1 elements and other transcripts with certain features, including long intronless transcripts.
- **KRAB-ZFP evolution**: KRAB-ZFP families have expanded rapidly in vertebrate lineages, consistent with an evolutionary arms race against newly emerging retroelement families.

#### Small RNA Pathways

- **piRNA pathway** (animal germline): PIWI-clade Argonautes bound to piRNAs silence transposons. In Drosophila, primary piRNAs are derived from piRNA clusters. The **ping-pong cycle**, involving Aubergine (Aub) and Argonaute3 (Ago3), amplifies secondary piRNAs. The signature of this cycle is a 10-nt overlap between sense and antisense piRNA 5′ ends, with a 1U bias in primary piRNAs and a 10A bias in secondary piRNAs. In mammals, MILI and MIWI2 direct *de novo* DNA methylation of retrotransposons in male germ cells.
- **RNA-directed DNA methylation (RdDM)** in plants: involves Pol IV, RDR2, DCL3, AGO4, Pol V, and DRM2.
- **siRNA pathways** (e.g., endogenous siRNAs in Drosophila somatic tissues and mouse oocytes).

#### Post-Transcriptional and Innate Restriction

- **APOBEC3 cytidine deaminases** (e.g., APOBEC3A, APOBEC3B, APOBEC3C): restrict L1 and Alu retrotransposition, in part by deaminating cDNA.
- **MOV10** (RNA helicase), **SAMHD1**, **ZAP**, and **TREX1** (cytoplasmic exonuclease that degrades cDNA) reduce retrotransposition or its inflammatory consequences.
- **DNA damage response and repair factors** also influence the outcome of integration events.

**Key Points**

- Silencing is strongest in germline and early embryo, where heritable insertions would have the greatest evolutionary effect.
- Several defense systems act at different stages, including transcription, RNA fate, cDNA stability, and integration.
- Failure of silencing is linked to infertility, neurodegeneration, autoinflammation, and cancer.

### Evolutionary and Functional Impact

#### Genome Size and Architecture

- Bursts of LTR retrotransposon amplification can double genome size within a few million years, as seen in many plant lineages.
- Genome expansion is counterbalanced by DNA loss through illegitimate recombination and unequal homologous recombination.
- Retrotransposons concentrate in pericentromeric and heterochromatic regions in many species, shaping chromosome architecture and centromere function.
- Ectopic recombination between dispersed copies causes deletions, duplications, inversions, and translocations.

#### Insertional Mutagenesis and Disease

- **Hemophilia A**: de novo L1 insertions into the *F8* gene were among the first documented cases of a mobile element causing human disease.
- **Alu insertions**: reported in genes such as *NF1* and *BRCA* genes, among others, causing neurofibromatosis, breast cancer predisposition, and other conditions.
- **Alu-Alu recombination**: involved in numerous deletions and duplications associated with genetic disease.
- **Somatic insertions in cancer**: epithelial tumors, including colorectal cancer, frequently show somatic L1 insertions, some of which disrupt tumor suppressors such as *APC*.
- **Neurological and aging relevance**: L1 somatic mosaicism in neurons has been reported, though the rate and functional relevance remain debated [Unverified]. Derepressed L1 can generate cytoplasmic DNA that activates the cGAS–STING pathway, linking retrotransposon activity to cellular senescence and chronic inflammation.
- **Aicardi–Goutières syndrome**: mutations in *TREX1* and related genes cause interferon-driven autoinflammation, and accumulated nucleic acids from endogenous retroelements are one proposed contributor.

Estimated rates of new germline insertions in humans are approximately one new Alu insertion per ~20 births, one L1 per ~100–200 births, and one SVA per ~900 births. These values are estimates and vary between studies.

#### Regulatory Rewiring and Innovation

- ERV LTRs and other retrotransposon sequences can serve as **promoters, enhancers, insulators, and transcription factor binding sites**. Examples include LTR7/HERVH in human pluripotency networks, MER41 elements in interferon-responsive regulation, and ERV-derived p53 and OCT4 binding sites.
- **Exonization**: intronic Alu elements can be recruited as new exons through cryptic splice site activation.
- **Alternative polyadenylation and transcript diversification** can arise from retrotransposon-contributed signals.
- **MERVL** transcription is characteristic of the mouse 2-cell stage embryo, and HERVK/HERVH expression marks specific stages of human early development.

#### Adaptive Phenotypes from Retrotransposon Insertions

- **Blood oranges**: insertion of a Copia-like retrotransposon upstream of the *Ruby* gene drives anthocyanin production.
- **White grapes**: insertion of the *Gret1* LTR retrotransposon in the *VvMybA1* promoter disrupts anthocyanin synthesis, giving loss of skin color.
- **Maize domestication**: a Hopscotch retrotransposon insertion enhances expression of *teosinte branched1* (*tb1*), contributing to the apical dominance phenotype of maize.

#### Domestication of Retrotransposon-Derived Genes

- **Syncytins**: *env*-derived genes that mediate trophoblast fusion in placentation. They have been independently co-opted in multiple mammalian lineages.
- **PEG10, RTL1**: Gag/Pol-derived genes essential for placental development in mammals.
- **Arc**: derived from a Ty3/Gypsy Gag, it forms capsid-like structures and mediates intercellular RNA transfer in neuronal plasticity.
- **Fv1**: a *gag*-derived restriction factor in mice.
- **Telomerase (TERT)**: the catalytic subunit evolved from a retroelement-related reverse transcriptase.

#### Horizontal Transfer

Retrotransposons can occasionally move between species. A well-known example is **BovB**, a LINE-like element found in squamate reptiles and ruminants, whose distribution is difficult to explain by vertical inheritance alone.

### Population Dynamics and Quantitative Models

#### Copy-Number Balance Model

A simplified model for copy number $n$ of an element, with transposition rate $u$ and loss rate $v$ per copy per generation, and a selection coefficient $s$ penalizing deleterious effects that scale with copy number:

$$\frac{dn}{dt} = (u - v)\,n - s\,n^{2}$$

The nonzero equilibrium copy number is:

$$\hat{n} = \frac{u - v}{s}$$

This is an idealized transposition-selection balance model. Real populations also depend on drift, recombination, host silencing, and horizontal gene flow, so quantitative predictions are limited.

#### Dating LTR Retrotransposon Insertions

Both LTRs of a new insertion are identical at the moment of integration. Neutral divergence between them accumulates at rate $r$ per site per year on each branch, so the insertion age $T$ is:

$$T = \frac{K}{2r}$$

where $K$ is the corrected divergence between the 5′ and 3′ LTRs. A Jukes–Cantor correction for observed proportion of differences $p$ is:

$$K = -\frac{3}{4}\ln\left(1 - \frac{4}{3}p\right)$$

**Example**

For $p = 0.02$ and a plant substitution rate of $r = 1.3 \times 10^{-8}$ substitutions per site per year:

$$K = -\frac{3}{4}\ln\left(1 - \frac{4}{3}(0.02)\right) \approx 0.0203$$



$$T = \frac{0.0203}{2\,(1.3 \times 10^{-8})} \approx 7.8 \times 10^{5}\ \text{years}$$

The insertion is therefore dated at about 0.78 million years. This estimate assumes neutral evolution and a reliable substitution rate. Gene conversion between LTRs can cause underestimates, and the rate $r$ is uncertain and lineage-specific.

### Detection, Annotation, and Analysis

Genome-wide identification combines several complementary strategies:

- **Homology-based**: compare the genome with libraries of known repeats (Dfam, Repbase). Tool: RepeatMasker.
- ***De novo* repeat discovery**: identify repeat families without prior knowledge. Tools: RepeatModeler, RepeatScout.
- **Structure-based**: detect LTR pairs, TSDs, PBS, and PPT features. Tools: LTRharvest, LTR_FINDER, LTR_retriever.
- **Integrated pipelines**: EDTA (Extensive *de-novo* TE Annotator), which combines several structure-based and homology-based modules.
- **Classification**: TEsorter and similar tools assign superfamily and lineage using conserved domains such as RT.

#### Example Annotation Workflow

```bash
# 1. Build a database and run de novo repeat discovery
BuildDatabase -name genomeDB genome.fa
RepeatModeler -database genomeDB -threads 16 -LTRStruct

# 2. Mask the genome using the species-specific library
RepeatMasker -pa 8 -lib genomeDB-families.fa -xsmall -gff genome.fa

# 3. Structure-based LTR retrotransposon discovery
gt suffixerator -db genome.fa -indexname genome -tis -suf -lcp -des -ssp -sds -dna
gt ltrharvest -index genome -minlenltr 100 -maxlenltr 7000 \
    -mintsd 4 -maxtsd 6 -motif TGCA -motifmis 1 \
    -similar 85 -vic 10 -seed 20 -seqids yes > genome.ltrharvest.gff3

# 4. Alternative integrated pipeline
EDTA.pl --genome genome.fa --species others --step all \
    --sensitive 1 --anno 1 --threads 16
```

Command-line options and defaults may vary between tool versions, so consult the documentation of the installed release.

**Output**

The RepeatMasker summary table (`genome.fa.tbl`) reports the fraction of the genome in each repeat class. The values below are illustrative only:

```text
                      number of      length   percentage
                      elements*    occupied  of sequence
Retroelements           412,300    98.1 Mbp      61.2 %
   SINEs:                21,800     2.3 Mbp       1.4 %
   LINEs:                48,900    10.4 Mbp       6.5 %
   LTR elements:        341,600    85.4 Mbp      53.3 %
      Ty1/Copia          98,200    24.1 Mbp      15.0 %
      Gypsy/DIRS1       215,400    57.9 Mbp      36.1 %
DNA transposons          52,600     7.8 Mbp       4.9 %
```

#### Computing LTR Insertion Age in Python

```python
import math

def jc_distance(ltr5: str, ltr3: str) -> tuple[float, float]:
    """Return (p, jukes_cantor_K) for two aligned LTR sequences.
    Alignment gap columns are ignored."""
    pairs = [(a, b) for a, b in zip(ltr5.upper(), ltr3.upper())
             if a != "-" and b != "-" and a != "N" and b != "N"]
    if not pairs:
        raise ValueError("No comparable sites.")
    mismatches = sum(a != b for a, b in pairs)
    p = mismatches / len(pairs)
    if p >= 0.75:
        raise ValueError("Divergence too high for JC correction.")
    k = -0.75 * math.log(1 - (4 / 3) * p)
    return p, k

def ltr_age_years(k: float, mu: float) -> float:
    """Insertion age T = K / (2 * mu), mu = substitutions/site/year."""
    return k / (2 * mu)

# Toy 50-column alignment with a single mismatch
ltr5 = ("ACGT" * 12) + "AC"
ltr3 = list(ltr5)
ltr3[24] = "T" if ltr3[24] != "T" else "A"
ltr3 = "".join(ltr3)

mu = 1.3e-8
p, k = jc_distance(ltr5, ltr3)
age = ltr_age_years(k, mu)
print(f"p = {p:.4f}, K = {k:.4f}, age = {age/1e6:.2f} My")
```

**Output**

```text
p = 0.0200, K = 0.0203, age = 0.78 My
```

#### Experimental Methods

- **L1 retrotransposition reporter assay**: an L1 element is tagged with a reporter cassette (e.g., *mneoI*) in the antisense orientation, interrupted by an intron in the sense orientation. Only after transcription, intron splicing, reverse transcription, and integration is the reporter functional. Cells then become G418-resistant or fluorescent, so colony counts quantify retrotransposition.
- **Ty1 reporter in yeast**: an analogous design uses an indicator gene such as *HIS3* disrupted by an artificial intron (*his3AI*) to detect new insertions.

```mermaid
flowchart LR
    A["L1 with antisense neo cassette interrupted by intron"] --> B["Transcription of L1 mRNA"]
    B --> C["Intron spliced out in sense transcript"]
    C --> D["Reverse transcription and integration"]
    D --> E["Intact neo gene under its own promoter"]
    E --> F["G418-resistant colonies"]
```

- **Insertion mapping**: L1-seq, RC-seq, TIP-seq, and ATLAS-seq enrich for L1-genome junctions. Long-read sequencing (Oxford Nanopore, PacBio) resolves full-length insertions and their structural variants.
- **Variant callers for TE insertions**: MELT, TEMP, xTea, TEBreak, and TraFiC-mem detect polymorphic or somatic insertions in short- or long-read data.
- **Expression quantification**: TEtranscripts, SQuIRE, and Telescope estimate retrotransposon transcript abundance from RNA-seq, with locus-specific resolution being limited by multi-mapping reads.
- **Epigenetic profiling**: ChIP-seq (e.g., KAP1, H3K9me3), bisulfite sequencing, and CUT&RUN characterize silencing at retrotransposon loci.

#### Practical Applications

- **Molecular markers** in plant breeding and population genetics (IRAP, REMAP, SSAP, RBIP) exploit polymorphic retrotransposon insertions.
- **Insertional mutagenesis** libraries use Tos17 in rice and Tnt1 in legumes.
- **Phylogenetics**: because retrotransposon insertions are largely irreversible and rarely occur at the same site independently, SINE and LINE presence/absence markers are used to infer species relationships.
- **Biotechnology** [Speculation]: R2 and other non-LTR RTs are under investigation as platforms for programmable RNA-mediated gene insertion, but this field is emerging and methods are not yet standard.

### Common Misconceptions

- Retrotransposons are not simply "junk DNA". They are mutagens, regulators, and a source of coding and regulatory innovation.
- Most retrotransposon copies are not active. Only a minority of elements in most genomes are transposition-competent.
- Retrotransposons are not identical to retroviruses, although ERVs descend from retroviruses and LTR retrotransposons share their core replication logic. The distinguishing feature of a retrovirus is the *env* gene and an infectious extracellular stage.
- Copy-and-paste does not mean the old copy is preserved unchanged forever. Solo LTR formation, deletion, and mutation erode copies over evolutionary time.

**Conclusion**

Retrotransposons are RNA-mediated mobile elements that make up a large fraction of many eukaryotic genomes. Their major classes, LTR retrotransposons, LINEs, and SINEs, use distinct replication strategies: VLP-based reverse transcription with integrase for LTR elements, and TPRT for non-LTR elements. They shape genome size, structure, and regulation, they cause genetic disease and somatic mutation, and they have been repeatedly domesticated into essential host genes. Hosts counter them with layered epigenetic, small RNA, and innate immune defenses, producing a long-running evolutionary arms race. Their study draws on comparative genomics, molecular biology, evolutionary theory, and clinical genetics.

**Related Topics**

- DNA transposons and transposase mechanisms
- Reverse transcriptase structure and function
- Retroviruses and retroviral integration
- LINE-1 biology in cancer and aging
- Alu elements and primate genome evolution
- piRNA pathway and germline genome defense
- KRAB zinc-finger proteins and TRIM28/KAP1 silencing
- DNA methylation and heterochromatin formation
- Telomere maintenance and telomerase evolution
- Placental evolution and syncytin domestication
- Transposable element annotation and pangenome analysis
- Horizontal transfer of transposable elements
- Structural variation and non-allelic homologous recombination
- Cell-intrinsic innate immunity and cGAS–STING signaling
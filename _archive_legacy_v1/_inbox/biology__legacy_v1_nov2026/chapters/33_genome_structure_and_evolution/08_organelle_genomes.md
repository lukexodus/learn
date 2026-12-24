## Organelle Genomes


### Definition and Overview

**Organelle genomes** are the DNA molecules found inside semi-autonomous, membrane-bound organelles of eukaryotic cells. The two principal types are the **mitochondrial genome (mtDNA)**, present in nearly all eukaryotes, and the **plastid genome (ptDNA or cpDNA)**, present in plants, algae, and some other photosynthetic or formerly photosynthetic eukaryotes. Additional genomes exist in nucleomorphs (relict nuclei of secondary endosymbionts), apicoplasts, kinetoplasts (a specialized mtDNA network), and chromatophores of the amoeba *Paulinella*.

These genomes are remnants of free-living bacteria. Mitochondria descend from an alphaproteobacterial endosymbiont, and plastids descend from a cyanobacterial endosymbiont. Over time most endosymbiont genes were lost or transferred to the nucleus (**endosymbiotic gene transfer, EGT**). The organelle genome that remains encodes a small, conserved set of components for the respiratory or photosynthetic machinery, plus the apparatus for expressing them in some lineages.

**Key Points**

- Organelle genomes derive from bacterial endosymbionts via the **endosymbiotic theory** (supported by Lynn Margulis's synthesis and by phylogenomics).
- They encode only a small fraction of the organelle proteome. Human mitochondria contain on the order of 1,100–1,500 proteins, of which only 13 are encoded by mtDNA.
- They are typically present in many copies per cell, are usually uniparentally inherited, and show non-Mendelian segregation.
- Architecture, size, gene content, and genetic code vary enormously across lineages, especially in mitochondria.
- Organelle genomes are central to evolutionary phylogenetics, population genetics, forensics, agriculture (cytoplasmic male sterility), and human disease.

### Endosymbiotic Origin

```mermaid
flowchart TD
    A["Archaeal host cell"] --> B["Engulfment of alphaproteobacterium"]
    B --> C["Proto-mitochondrion"]
    C --> D["Gene loss and endosymbiotic gene transfer to host nucleus"]
    D --> E["Mitochondrion with reduced mtDNA"]
    E --> F["Eukaryotic cell with mitochondria"]
    F --> G["Engulfment of cyanobacterium by a mitochondriate eukaryote"]
    G --> H["Primary plastid"]
    H --> I["Gene loss and transfer to host nucleus"]
    I --> J["Plastid with reduced ptDNA - Archaeplastida"]
    J --> K["Secondary and tertiary endosymbioses"]
    K --> L["Complex plastids - apicoplast, nucleomorph-bearing algae, dinoflagellate plastids"]
    E --> M["Hydrogenosomes and mitosomes - highly reduced, some lack genomes"]
```

Key lines of evidence for the endosymbiotic origin:

- **Genome features**: circular or circular-mapping chromosomes, bacterial-like gene organization (operons in plastids, in some protist mtDNAs), and bacterial-type RNA polymerase in plastids (plastid-encoded RNA polymerase, PEP).
- **Ribosomes**: organelle ribosomes resemble bacterial 70S-type ribosomes in many respects, and are sensitive to antibiotics such as chloramphenicol.
- **Phylogenetics**: mitochondrial genes group with alphaproteobacteria, and plastid genes with cyanobacteria. The precise alphaproteobacterial relative of mitochondria remains debated, and the identity of the archaeal host (Asgard archaea are strong candidates) is an active research area [Inference for fine-scale placement].
- **Membrane structure**: double membranes, with an inner membrane containing cardiolipin (mitochondria) and bacterial-like lipids and transporters.
- **Protein import and division**: organelles divide by fission, with machinery of partly bacterial origin (e.g., FtsZ homologs in plastids and some protist mitochondria).

#### Endosymbiotic Gene Transfer and Gene Loss

Genes from the symbiont have moved to the nucleus over evolutionary time. Their products carry **N-terminal targeting peptides** (mitochondrial presequences, chloroplast transit peptides) and are imported through translocases (TOM/TIM in mitochondria, TOC/TIC in plastids). Estimates suggest that a large fraction of nuclear genes in plants have cyanobacterial ancestry, though quantitative estimates vary by method.

Hypotheses for why some genes remain in organelles include:

- **Co-location for Redox Regulation (CoRR)**: genes encoding core redox components stay in the organelle so that their expression can be regulated locally by the redox state of each organelle.
- **Hydrophobicity hypothesis**: highly hydrophobic membrane proteins are difficult to import, or may be mis-targeted to the endoplasmic reticulum, favoring retention.
- **Genetic code differences** in mitochondria can make a transferred gene non-functional in the nucleus without recoding.

These are not mutually exclusive, and their relative importance varies among lineages.

### Mitochondrial Genomes

#### Diversity Across Eukaryotes

| Lineage or Organism | Approx. mtDNA Size | Gene Content (Approx.) | Notable Features |
| --- | --- | --- | --- |
| *Homo sapiens* | 16,569 bp | 37 genes (13 protein, 22 tRNA, 2 rRNA) | Compact, circular, almost no intergenic space, one major non-coding control region (D-loop) |
| *Saccharomyces cerevisiae* | ~75–86 kb | ~35 genes | Many AT-rich spacers and optional introns, frequent recombination |
| *Drosophila melanogaster* | ~19.5 kb | 37 genes | AT-rich control region |
| *Arabidopsis thaliana* | ~367 kb | ~57 genes | Large genome with recombination across repeats, mapping as a master circle with subgenomic forms |
| *Silene conica* | ~11 Mb | Similar gene number to other plants | Among the largest known mitogenomes, with extreme expansion of non-coding DNA (reported values vary) |
| *Cucumis melo* and relatives | ~2.7 Mb (cucurbits vary widely) | Similar to other plants | Rapid size variation within a family |
| *Reclinomonas americana* | ~69 kb | ~97 genes (about 67 protein-coding) | One of the most gene-rich, bacteria-like mitogenomes known, encoding a bacterial-type multisubunit RNA polymerase |
| *Plasmodium falciparum* | ~6 kb | 5 genes (3 protein-coding plus fragmented rRNAs) | Smallest known mtDNA, linear tandem repeats |
| *Trypanosoma brucei* (kinetoplast) | Maxicircles ~20–40 kb plus thousands of minicircles ~1 kb | Maxicircles encode genes, with minicircles encoding guide RNAs | Extensive U-insertion/deletion RNA editing |
| *Amoebidium parasiticum* | Hundreds of linear pieces | Gene fragments | Highly fragmented mitogenome |
| Dinoflagellates | Reduced to a few protein genes | cox1, cox3, cob and fragmented rRNAs | Fragmented rRNAs, extensive editing and gene copies |
| *Henneguya salminicola* | No mitochondrial genome reported | None | A myxozoan reported to lack mtDNA and aerobic respiration (reported by one study, and independent confirmation is limited) |

Mitochondrial genome size does not track gene number. In animals, the genome is small and compact, in fungi it has intermediate size with introns, and in land plants it is large mostly because of non-coding DNA and repeats.

#### Human Mitochondrial Genome

The human mitogenome is a circular double-stranded molecule with a **heavy (H) strand** (guanine-rich) and **light (L) strand** (cytosine-rich), named for their buoyant density in alkaline CsCl gradients. It encodes:

- **13 polypeptides** of oxidative phosphorylation (OXPHOS): ND1, ND2, ND3, ND4, ND4L, ND5, ND6 (Complex I), CYTB (Complex III), COX1, COX2, COX3 (Complex IV), ATP6, ATP8 (Complex V). Complex II is entirely nuclear-encoded.
- **22 tRNAs** and **2 rRNAs** (12S and 16S), supplying a minimal translation system.
- A **control region (D-loop)** of ~1.1 kb that contains the promoters for H-strand and L-strand transcription (HSP and LSP) and the origin of H-strand replication (OH). The origin of L-strand replication (OL) lies elsewhere, in a tRNA cluster.

The H strand encodes 28 of the 37 genes (12 proteins, 14 tRNAs, 2 rRNAs), and the L strand encodes ND6 and 8 tRNAs. Genes are tightly packed, some overlap (ATP8/ATP6, ND4L/ND4), and several protein-coding genes lack complete stop codons, which are created by **polyadenylation** of the transcript (an incomplete T or TA is completed to TAA).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 520" width="100%" role="img" aria-label="Human mitochondrial genome map">
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Human Mitochondrial Genome, 16,569 bp (svg_diagram)</text>
<circle cx="320" cy="270" r="170" fill="none" stroke="currentColor" stroke-width="2" />
<circle cx="320" cy="270" r="120" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="4,4" />
<rect x="300" y="88" width="40" height="24" rx="3" fill="#fce5cd" stroke="currentColor" />
<text x="320" y="104" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">D-loop</text>
<text x="320" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">position 1 / 16,569</text>
<rect x="396" y="116" width="46" height="22" rx="3" fill="#d9ead3" stroke="currentColor" />
<text x="419" y="131" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">12S, 16S</text>
<rect x="470" y="168" width="52" height="22" rx="3" fill="#cfe2f3" stroke="currentColor" />
<text x="496" y="183" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ND1, ND2</text>
<rect x="496" y="240" width="52" height="22" rx="3" fill="#cfe2f3" stroke="currentColor" />
<text x="522" y="255" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">COX1-3</text>
<rect x="490" y="314" width="62" height="22" rx="3" fill="#cfe2f3" stroke="currentColor" />
<text x="521" y="329" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ATP8, ATP6</text>
<rect x="420" y="394" width="60" height="22" rx="3" fill="#cfe2f3" stroke="currentColor" />
<text x="450" y="409" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ND3-ND5</text>
<rect x="290" y="424" width="60" height="22" rx="3" fill="#f4cccc" stroke="currentColor" />
<text x="320" y="439" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">ND5, ND6</text>
<rect x="160" y="394" width="52" height="22" rx="3" fill="#cfe2f3" stroke="currentColor" />
<text x="186" y="409" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">CYTB</text>
<text x="320" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">mtDNA</text>
<text x="320" y="288" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">13 proteins, 22 tRNAs, 2 rRNAs</text>
<rect x="60" y="476" width="22" height="14" rx="2" fill="#cfe2f3" stroke="currentColor" />
<text x="90" y="487" font-family="sans-serif" font-size="11" fill="currentColor">protein genes</text>
<rect x="190" y="476" width="22" height="14" rx="2" fill="#d9ead3" stroke="currentColor" />
<text x="220" y="487" font-family="sans-serif" font-size="11" fill="currentColor">rRNA genes</text>
<rect x="310" y="476" width="22" height="14" rx="2" fill="#fce5cd" stroke="currentColor" />
<text x="340" y="487" font-family="sans-serif" font-size="11" fill="currentColor">control region</text>
<rect x="440" y="476" width="22" height="14" rx="2" fill="#f4cccc" stroke="currentColor" />
<text x="470" y="487" font-family="sans-serif" font-size="11" fill="currentColor">L-strand-encoded gene</text>
<text x="320" y="508" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only. Positions and gene order are simplified, and the 22 tRNAs between genes are omitted.</text>
</svg>

#### Mitochondrial Replication and Transcription

- **Replication** uses the nuclear-encoded polymerase gamma (POLG, with accessory subunit POLG2), the helicase Twinkle (TWNK), and mitochondrial single-stranded DNA-binding protein (mtSSB). The classical strand-displacement model and alternative models (strand-coupled, RITOLS) are all discussed in the literature, and which dominates in vivo remains debated.
- **Transcription** is carried out by a single-subunit phage T7-like RNA polymerase (POLRMT) with TFAM and TFB2M. The polycistronic transcripts are processed by the **tRNA punctuation model**, in which RNase P and RNase Z excise tRNAs that flank the rRNA and mRNA sequences.
- **Packaging**: mtDNA is organized into **nucleoids** with TFAM as the major packaging protein, not into histone-based nucleosomes.
- **Translation** uses mitochondrial ribosomes (mitoribosomes) that have a higher protein-to-RNA ratio than bacterial ribosomes. Mitoribosomal proteins are nuclear-encoded.

#### Variant Genetic Codes

The mitochondrial genetic code deviates from the standard code in many lineages. In vertebrate mitochondria:

| Codon | Standard code | Vertebrate mitochondrial code |
| --- | --- | --- |
| UGA | Stop | Trp |
| AUA | Ile | Met |
| AGA, AGG | Arg | Stop |

Yeasts, invertebrates, and other lineages show different reassignments (e.g., CUN codons as Thr in yeast mitochondria). The existence of multiple distinct variant codes reflects independent reassignment events [Inference regarding the specific mechanism, such as codon capture versus ambiguous intermediate].

#### Plant Mitochondrial Genomes

Land plant mitogenomes are distinct from animal ones:

- **Large size and low mutation rate in coding regions**: the synonymous substitution rate is roughly an order of magnitude lower than in the plant nucleus in many lineages, while the structural rearrangement rate is very high.
- **Recombination across repeats**: large repeats recombine frequently, generating multipartite structures with a **master circle** and subgenomic molecules. In sequenced cases many molecules in vivo are linear or branched rather than circular, so the circular map is a convenient representation.
- **Foreign DNA**: extensive intracellular DNA transfer from plastid and nucleus, and horizontal transfer from other plants.
- **RNA editing**: C-to-U editing (with additional U-to-C editing in hornworts, lycophytes, and ferns) at hundreds of sites, mediated by nuclear-encoded **pentatricopeptide repeat (PPR)** proteins (such as the PLS subclass) along with associated factors.
- **Trans-splicing** of group II introns (e.g., *nad1*, *nad2*, *nad5*), with exons dispersed across the genome.
- **Cytoplasmic male sterility (CMS)**: chimeric open reading frames that arise through recombination (e.g., *T-urf13* in maize T-cytoplasm, *orf79* in rice) disrupt pollen development. Nuclear **restorer-of-fertility (Rf)** genes, frequently PPR genes, suppress CMS. CMS is widely used in hybrid seed production.
- **Gene loss and transfer in flowering plants**: for example, *cox2* has been transferred to the nucleus in legumes, and ribosomal protein genes have been lost or transferred repeatedly.

#### Unusual Mitochondrial Architectures

- **Kinetoplast DNA (kDNA)** of trypanosomatids is a network of interlocked maxicircles and minicircles. Maxicircle transcripts are "cryptogenes" that require **U-insertion/deletion RNA editing**, directed by guide RNAs from minicircles.
- **Fragmented and multipartite genomes** appear in lice (minicircles), in some dinoflagellates and apicomplexans, in *Amoebidium*, and in *Diphyllobothrium*-like cases. [Inference: the selective advantage, if any, of fragmentation is not established.]
- **Linear mitogenomes with telomere-like ends** occur in some yeasts (e.g., *Candida parapsilosis*), *Chlamydomonas*, and *Tetrahymena*.
- **Hydrogenosomes and mitosomes**, derived from mitochondria in anaerobic eukaryotes, often have lost the genome entirely. Some hydrogenosomes (e.g., in the ciliate *Nyctotherus*) retain a small genome.
- **Heteroplasmy** and **paramutation-like** effects are discussed below.

### Plastid Genomes

#### Typical Structure of Land Plant Plastomes

Land plant plastid genomes are generally 120–170 kb and encode about 110–130 distinct genes (the counts vary by species). Their canonical architecture is a **quadripartite** circular-mapping structure:

- **Large single-copy (LSC)** region
- **Small single-copy (SSC)** region
- Two **inverted repeats (IRA and IRB)** separating the single-copy regions, each typically 20–30 kb in angiosperms and containing the rRNA operon

Recombination between the inverted repeats is thought to generate two isomeric forms that differ in the orientation of the SSC region relative to the LSC region. These coexist in equimolar amounts in many species. The IR also stabilizes the genome and lowers the substitution rate of its genes through copy-correction by gene conversion.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 500" width="100%" role="img" aria-label="Typical land plant plastid genome map">
<text x="320" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Typical Angiosperm Plastid Genome, ~155 kb (svg_diagram)</text>
<circle cx="320" cy="260" r="165" fill="none" stroke="currentColor" stroke-width="2" />
<path d="M 320 95 A 165 165 0 0 1 479.3 304.6" fill="none" stroke="#6fa8dc" stroke-width="16" />
<path d="M 479.3 304.6 A 165 165 0 0 1 394.5 402.1" fill="none" stroke="#e69138" stroke-width="16" />
<path d="M 394.5 402.1 A 165 165 0 0 1 245.5 402.1" fill="none" stroke="#6fa8dc" stroke-width="16" opacity="0" />
<path d="M 245.5 402.1 A 165 165 0 0 1 160.7 304.6" fill="none" stroke="#e69138" stroke-width="16" opacity="0" />
<path d="M 394.5 402.1 A 165 165 0 0 1 160.7 304.6" fill="none" stroke="#93c47d" stroke-width="16" />
<path d="M 160.7 304.6 A 165 165 0 0 1 320 95" fill="none" stroke="#6fa8dc" stroke-width="16" />
<text x="320" y="75" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">position 1</text>
<text x="320" y="250" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">ptDNA</text>
<text x="320" y="268" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">~80 protein genes, 30 tRNAs, 4 rRNAs</text>
<text x="450" y="180" font-family="sans-serif" font-size="12" fill="currentColor">LSC (blue)</text>
<text x="480" y="372" font-family="sans-serif" font-size="12" fill="currentColor">IRB (orange)</text>
<text x="270" y="448" font-family="sans-serif" font-size="12" fill="currentColor">SSC (green)</text>
<text x="80" y="330" font-family="sans-serif" font-size="12" fill="currentColor">IRA</text>
<text x="140" y="180" font-family="sans-serif" font-size="12" fill="currentColor">LSC (blue)</text>
<text x="320" y="478" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Schematic only. Arc lengths and region boundaries are not to scale.</text>
</svg>

#### Plastid Gene Content

Plastid genes in land plants fall into three broad functional groups:

| Category | Examples | Function |
| --- | --- | --- |
| **Photosynthesis** | *psaA/B*, *psbA–Z*, *petA/B/D*, *atpA/B/E/F/H/I*, *ndh* genes, *rbcL* | Photosystems I and II, cytochrome b6f, ATP synthase, NADH dehydrogenase-like complex, large subunit of Rubisco |
| **Gene expression** | *rpoA/B/C1/C2*, *rps* and *rpl* genes, *rrn16/23/4.5/5*, tRNA genes | Plastid-encoded RNA polymerase (PEP), ribosomal proteins, rRNAs, and tRNAs |
| **Other** | *accD*, *clpP*, *ycf1*, *ycf2*, *matK*, *cemA* | Fatty acid synthesis (acetyl-CoA carboxylase subunit), protease, protein import (*ycf1*), maturase for group II intron splicing |

The small subunit of Rubisco (*rbcS*) is nuclear-encoded, so Rubisco assembly needs coordination between two genomes. **Nuclear–plastid coordination** involves anterograde signaling (nucleus to plastid, through sigma factors and PPR proteins) and retrograde signaling (plastid to nucleus, such as the GUN pathway and chloroplast-derived metabolites). The mechanistic details of retrograde signals are an area of ongoing study [Inference regarding the relative importance of individual signals].

#### Plastid Gene Expression Features

- **Two RNA polymerases**: PEP is a bacterial-type multisubunit enzyme, and the nuclear-encoded phage-type RNA polymerase (NEP) transcribes housekeeping genes and early-expressed genes.
- **Operon organization** with polycistronic transcripts and processing by endonucleases and PPR proteins that stabilize RNA ends.
- **RNA editing** (C-to-U) at a few to a few dozen sites in angiosperms (e.g., *ndhD* start codon creation).
- **Introns**: group II introns in tRNA and protein genes, with some *trans*-spliced (e.g., *rps12* in many land plants).
- **Plastid inheritance** is maternal in most angiosperms, biparental in some (e.g., certain *Oenothera* species), and paternal in many conifers.

#### Variation in Plastome Architecture

- **IR loss** in some legumes (the inverted-repeat-lacking clade), conifers (reduced IRs), and some others, accompanied by increased rearrangements in several cases.
- **Gene loss in non-photosynthetic parasites**: holoparasitic plants such as *Epifagus virginiana* have plastomes of ~70 kb that lack photosynthesis genes but keep translation-related genes and a few others. Plastids in non-photosynthetic plants and algae still perform essential tasks (e.g., fatty acid, amino acid, and heme synthesis), which explains why the genome is rarely lost entirely [Inference].
- **Extremely large plastomes**: some green algae (e.g., *Floydiella terrestris*, ~521 kb) have large plastid genomes with long spacers and many introns.
- **Extremely reduced plastomes**: the apicoplast of *Plasmodium* is ~35 kb and encodes no photosynthesis genes but maintains the essential isoprenoid pathway, so the organelle is a drug target.
- **Dinoflagellate plastids**: peridinin-containing dinoflagellates have plastid genes distributed on small "minicircles".
- **Free-living lineages that lack a plastid genome**: some endoparasitic plants (e.g., *Rafflesiaceae*) are reported to have lost the plastid genome, which is a recent finding that is still being evaluated [Unverified].
- **Rearrangements**: some lineages, such as *Pelargonium*, *Trifolium*, and *Campanulaceae*, show dramatic structural changes.

### Inheritance and Population Genetics

#### Modes of Inheritance

Organelle genomes are generally uniparentally inherited, which makes them non-Mendelian and non-recombining across lineages in most cases.

| Organism group | Mitochondria | Plastids |
| --- | --- | --- |
| Most animals (humans, mice) | Maternal | Not applicable |
| Most angiosperms | Maternal | Maternal |
| Many gymnosperms (pines) | Maternal for mitochondria in some, with variation | Paternal in many conifers |
| Mussels (*Mytilus*) | **Doubly uniparental inheritance (DUI)**: separate F and M mtDNA lineages | Not applicable |
| *Chlamydomonas* | Paternal (mt-) | Maternal (mt+) |
| Yeast | Biparental, with rapid segregation to homoplasmy | Not applicable |

Mechanisms that enforce uniparental inheritance include **dilution** of paternal mtDNA by a vast excess of maternal copies, active elimination of sperm mitochondria after fertilization (ubiquitin-dependent mitophagy and related mechanisms in mammals and *C. elegans*), degradation of paternal mtDNA during spermatogenesis, and exclusion of plastids from pollen cytoplasm in plants. Reports of paternal mtDNA transmission in humans have appeared and are contested. Their frequency, if real, is low [Unverified].

#### Heteroplasmy, Bottleneck, and Segregation

A cell may contain a mixture of mtDNA variants, called **heteroplasmy**. With $m$ the fraction of mutant mtDNA, phenotypic effects typically appear above a **threshold** (often 60–90% for severe pathogenic mutations, depending on the mutation and tissue).

Segregation of heteroplasmy during germline development occurs through the **mitochondrial genetic bottleneck**, in which a small effective number of mtDNA copies populates each oocyte, so offspring can differ markedly from the mother in mutation load. A simplified population-genetic model treats the variance of heteroplasmy after $n$ segregation events, with $N_e$ the effective number of segregating units and starting fraction $p_0$:

$$\operatorname{Var}(p_t) \approx p_0 (1 - p_0)\left[1 - \left(1 - \frac{1}{N_e}\right)^{t}\right]$$

**Example**

For $p_0 = 0.30$, $N_e = 30$ segregating units, and $t = 20$ generations of segregation (cell divisions):

$$\operatorname{Var}(p_{20}) \approx 0.30 \times 0.70 \times \left[1 - \left(\tfrac{29}{30}\right)^{20}\right] \approx 0.21 \times 0.4915 \approx 0.103$$

The standard deviation is therefore about 0.32, which is large relative to the mean of 0.30, showing how a bottleneck can generate offspring with widely different heteroplasmy levels. The effective bottleneck size and its time course are debated, and estimates for humans range over roughly an order of magnitude depending on the study and method.

**Key Points**

- Heteroplasmy levels shift by **random genetic drift** during cell division, by **purifying selection** in the germline (reducing deleterious loads), and by **clonal expansion** in somatic tissues.
- Selfish or replicative advantages (such as shorter deletions replicating faster) contribute to the accumulation of deletions in post-mitotic tissues with age.
- **Muller's ratchet** (irreversible accumulation of deleterious mutations in non-recombining genomes) and **mitonuclear coadaptation** are central concepts in organelle genome evolution.

#### Population Genetics and Molecular Evolution

- **Effective population size**: organelle genomes are haploid and uniparentally inherited, so their effective population size is roughly one quarter that of nuclear autosomes in a population with a 1:1 sex ratio (for maternally inherited mtDNA). This makes them more sensitive to drift and to bottlenecks, and it speeds lineage sorting.
- **Substitution rates**: in animals, mtDNA evolves roughly 5–10 times faster than single-copy nuclear DNA, which is attributed to differences in replication fidelity, repair, and oxidative environment [Inference regarding the relative contribution of each factor]. In land plants, mitochondrial and plastid genes evolve slowly relative to the nucleus, with notable lineage-specific accelerations (e.g., *Silene*, *Plantago*, *Geraniaceae*).
- **Mutation spectrum**: mtDNA mutations in animals are dominated by transitions, with strand asymmetry (G>A and T>C on the heavy strand) that relates to replication timing and deamination in single-stranded DNA.
- **Selection**: the mitochondrial genome is sometimes treated as a single non-recombining unit, so selection acts on the whole genome as a linked block (a form of **genetic hitchhiking**).
- **Mother's curse**: because mtDNA is transmitted only by females, mutations harmful to males but neutral or beneficial to females can spread, since selection cannot act in males on mtDNA variants. This hypothesis has empirical support in *Drosophila* and in some human conditions such as certain mitochondrial variants linked to male infertility, but the generality is still under study [Inference].

#### Divergence-Time Estimation

For a gene with a neutral substitution rate $\mu$ per site per year, the divergence time between two lineages with pairwise divergence $d$ (corrected for multiple hits) is:

$$T = \frac{d}{2\mu}$$

**Example**

Two mtDNA control-region sequences differ by a corrected distance of $d = 0.04$ substitutions per site. With an illustrative rate of $\mu = 1.0\times10^{-7}$ substitutions per site per year for a fast-evolving control region:

$$T = \frac{0.04}{2 \times 1.0\times10^{-7}} = 2.0\times10^{5}\ \text{years}$$

The estimate depends critically on calibration. Molecular-clock rates for mtDNA vary among sites, genes, and lineages, and rate calibrations based on short-term pedigrees often give faster rates than phylogenetic calibrations (the "time dependency of rates" effect).

```mermaid
flowchart TD
    A["Heteroplasmic zygote or oocyte pool"] --> B["Germline bottleneck during oocyte development"]
    B --> C["Oocytes with varied heteroplasmy levels"]
    C --> D["Purifying selection against high mutant loads in some oocytes"]
    D --> E["Fertilization - paternal mtDNA diluted or eliminated"]
    E --> F["Embryonic development - random segregation in dividing cells"]
    F --> G["Tissue-specific heteroplasmy shifts"]
    G --> H{"Mutant load above threshold?"}
    H -->|"No"| I["Normal or mild phenotype"]
    H -->|"Yes"| J["Mitochondrial dysfunction - disease phenotype"]
```

### Mitochondrial Genetics and Human Disease

Pathogenic variants in mtDNA, together with nuclear genes that affect mtDNA maintenance, cause primary mitochondrial diseases, with an estimated prevalence of roughly 1 in 4,300 for clinically manifesting disease in some population studies (estimates differ).

| Disease | Genetic cause | Features |
| --- | --- | --- |
| **LHON** (Leber hereditary optic neuropathy) | Point mutations in complex I genes (m.3460G>A *MT-ND1*, m.11778G>A *MT-ND4*, m.14484T>C *MT-ND6*) | Often homoplasmic, with incomplete penetrance and a male bias in vision loss |
| **MELAS** | m.3243A>G in *MT-TL1* (tRNA-Leu(UUR)) | Stroke-like episodes, lactic acidosis, encephalopathy, and often diabetes and deafness |
| **MERRF** | m.8344A>G in *MT-TK* | Myoclonic epilepsy with ragged-red fibers |
| **NARP / Leigh syndrome** | m.8993T>G or T>C in *MT-ATP6* | Neuropathy, ataxia, retinitis pigmentosa, or severe infantile neurodegeneration depending on heteroplasmy |
| **Kearns–Sayre syndrome, CPEO, Pearson syndrome** | Single large-scale mtDNA deletions, usually sporadic | Progressive external ophthalmoplegia, retinopathy, cardiac conduction block |
| **mtDNA depletion syndromes** | Nuclear gene defects (*POLG*, *TWNK*, *TK2*, *DGUOK*, *MPV17* and others) | Reduced mtDNA copy number, with variable tissue involvement |
| **Aminoglycoside-induced deafness** | m.1555A>G in *MT-RNR1* (12S rRNA) | Hearing loss triggered by aminoglycosides, and a point of pharmacogenetic relevance |

Features of mitochondrial disease genetics:

- **Maternal inheritance** pattern (affected mothers transmit to all children, affected fathers do not), complicated by heteroplasmy, bottleneck effects, and nuclear modifiers.
- **Tissue specificity** driven by energy demand (brain, muscle, heart, retina) and by differing heteroplasmy among tissues.
- **Threshold effect**: clinical expression requires a mutant fraction that exceeds tissue-specific thresholds.
- **Somatic accumulation**: age-related accumulation of deletions and point mutations has been observed, particularly in post-mitotic tissues such as neurons and muscle. A causal role in normal aging is debated [Inference].

#### Reproductive Interventions

- **Mitochondrial replacement therapy (MRT)**, including spindle transfer, pronuclear transfer, and polar body transfer, is intended to reduce transmission of pathogenic mtDNA. It results in offspring with nuclear DNA from two parents and mitochondria from a donor. The legal and ethical status differs among countries (e.g., permitted under regulation in the United Kingdom, restricted elsewhere), and carryover of residual maternal mtDNA and potential reversion to maternal haplotypes remain subjects of study.
- **Preimplantation genetic testing** can select embryos with low mutant load, with limitations for variable heteroplasmy.

### Nuclear Copies of Organelle DNA: NUMTs and NUPTs

Fragments of mtDNA and ptDNA are transferred to the nuclear genome, forming **NUMTs** (nuclear mitochondrial DNA segments) and **NUPTs** (nuclear plastid DNA segments). Characteristics:

- Present in most eukaryotes. The human genome contains hundreds of NUMTs, together comprising on the order of a few hundred kilobases (counts depend on the detection thresholds).
- Their integration is thought to occur during repair of double-strand breaks, with the donor DNA arriving through organelle lysis or leakage. This is a continuing process, and new germline and somatic insertions have been documented.
- NUMTs decay as pseudogenes ("**molecular fossils**") because they typically lack functional expression in the nuclear context and evolve at the slower nuclear rate, so they preserve ancestral mtDNA sequence.
- **Pitfalls**: NUMTs can contaminate mtDNA PCR amplification and sequencing, producing false heteroplasmy or spurious phylogenetic signals, and they can be misread as mtDNA variants. Mitigations include using long-range PCR of intact mtDNA, enriching mtDNA, or aligning reads to both mitochondrial and nuclear references.
- Rare disease-causing NUMT insertions have been reported (e.g., insertions disrupting nuclear genes).

### Organelle Genomes in Bacteria-Like and Reduced Contexts

| Organelle or relict | Description | Genome status |
| --- | --- | --- |
| **Mitochondrion** (typical) | Aerobic respiration, ATP synthesis, iron–sulfur cluster biogenesis | mtDNA present |
| **Hydrogenosome** | Anaerobic ATP production with hydrogen release (e.g., *Trichomonas*) | Usually no genome |
| **Mitosome** | Reduced organelle with iron–sulfur cluster assembly (e.g., *Giardia*, *Encephalitozoon*) | No genome |
| **Apicoplast** | Non-photosynthetic plastid in Apicomplexa | ~35 kb circular genome |
| **Nucleomorph** | Vestigial nucleus of a secondary endosymbiont (cryptophytes, chlorarachniophytes) | Very small chromosomes, ~0.45 to 1 Mb in total |
| **Chromatophore** (*Paulinella chromatophora*) | Cyanobacterium-derived photosynthetic organelle acquired independently of primary plastids | ~1 Mb genome, much larger than typical plastomes |
| **Kinetoplast** | Mitochondrial DNA network in trypanosomatids | Maxicircles and minicircles |

*Paulinella chromatophora* is a useful model of an early stage of organellogenesis, since its endosymbiont arose roughly 100 million years ago, which is much later than the primary plastid in Archaeplastida.

### Organelle Genome Sequencing and Analysis

#### Sequencing and Assembly Strategies

1. **Isolation or enrichment**: differential centrifugation, DNase treatment of intact organelles, long-range PCR, or capture hybridization. Total-DNA sequencing also works because organelle reads are abundant (often 1–10% of reads in plants, with more in some tissues).
2. **Sequencing platforms**: short reads (Illumina) for high accuracy and long reads (Oxford Nanopore, PacBio HiFi) to resolve repeats and structural isomers.
3. **Assembly**: seed-and-extend organelle assemblers recover circular plastomes and mitogenomes from short reads, and long-read assemblers are especially useful for plant mitogenomes with multipartite structures.
4. **Annotation**: homology-based annotation with reference organelle genomes, with attention to RNA-editing sites, trans-spliced introns, and nonstandard genetic codes.
5. **Validation**: read-mapping to detect misassemblies, and checks for IR boundaries and gene content.

```bash
# Plastome assembly from short reads with GetOrganelle (embplant_pt = embryophyte plastid)
get_organelle_from_reads.py -1 reads_R1.fq.gz -2 reads_R2.fq.gz \
    -o plastome_out -R 15 -k 21,45,65,85,105 -F embplant_pt -t 8

# Plant mitogenome assembly attempt (embplant_mt = embryophyte mitochondrion)
get_organelle_from_reads.py -1 reads_R1.fq.gz -2 reads_R2.fq.gz \
    -o mitogenome_out -R 30 -k 21,45,65,85,105 -F embplant_mt -t 8

# Annotation of a plastome (GeSeq is a web service, Chlorobox is another).
# For animal mitogenomes, MITOS2 can be run locally:
runmitos.py -i mito.fasta -c 2 -o mitos_out -r refseqs/ --refdir refseqs/
# -c 2 selects the invertebrate mitochondrial genetic code (see MITOS docs).
```

Option names, defaults, and tool versions differ across releases, so consult the documentation of the installed version. Assembly of plant mitogenomes may produce multiple contigs or a graph that does not resolve into a single circle, and that is often biologically expected.

#### Human mtDNA Variant Calling and Haplogroups

Human mitochondrial haplogroups (e.g., L0–L6 in Africa, M and N outside Africa, with derived groups such as H, U, and J) are defined by diagnostic variants along a phylogenetic tree rooted at "mitochondrial Eve", the matrilineal most recent common ancestor of present-day human mtDNA, estimated at roughly 150,000 to 200,000 years ago in many analyses (estimates vary by method and calibration).

The **revised Cambridge Reference Sequence (rCRS)** is the standard reference for numbering positions in human mtDNA. Variant nomenclature uses the prefix `m.` (for example, `m.3243A>G`).

```python
# Compute heteroplasmy fraction from allele counts at a single mtDNA position
def heteroplasmy(ref_count: int, alt_count: int) -> float:
    """Return the alternate-allele fraction, or raise if there is no coverage."""
    depth = ref_count + alt_count
    if depth == 0:
        raise ValueError("No coverage at this position.")
    return alt_count / depth

# Example: m.3243A>G observed in 1,200 reads, with 840 reference and 360 alternate
h = heteroplasmy(840, 360)
print(f"Heteroplasmy at m.3243A>G: {h:.1%}")

# Rough 95% binomial confidence interval (normal approximation)
import math
n = 840 + 360
se = math.sqrt(h * (1 - h) / n)
print(f"95% CI approx: {h - 1.96*se:.1%} to {h + 1.96*se:.1%}")
```

**Output**

```text
Heteroplasmy at m.3243A>G: 30.0%
95% CI approx: 27.4% to 32.6%
```

The confidence interval reflects sampling variation only. Sequencing error, NUMT contamination, and mapping bias add further uncertainty, so low-level heteroplasmy (generally below about 1–5%) needs careful validation.

#### Barcoding and Phylogeography

- **DNA barcoding** of animals uses a ~658 bp segment of mitochondrial *COI* (cytochrome c oxidase subunit I). Plants use plastid markers such as *rbcL* and *matK* (with additional markers such as *trnH–psbA* and nuclear ITS commonly added).
- **Phylogeography** uses organelle haplotype networks and trees to infer population history and migration. Because organelle genomes reflect a single maternal (or paternal) lineage, conclusions can be biased by sex-biased dispersal, selection, introgression, or mitonuclear discordance, and they should be tested against nuclear data.
- **Ancient DNA and forensics**: high copy number makes organelle DNA recoverable from degraded samples, with applications in identifying remains (e.g., the identification of the remains of the Romanov family), in ancient hominin studies (Neanderthal and Denisovan mtDNA), and in forensic matching using the control region.
- **Mitonuclear discordance** (organelle phylogeny differing from nuclear phylogeny) can result from introgression, incomplete lineage sorting, or sex-biased gene flow, and it is a signal worth investigating.

### Mitonuclear Interactions and Coevolution

Respiratory complexes I, III, IV, and V are chimeric, with subunits encoded by both genomes. The nuclear genome must therefore evolve in step with the organelle genome.

- **Coadaptation**: nuclear-encoded subunits and assembly factors coevolve with mitochondria-encoded partners, so mismatched combinations (for example, in interpopulation or interspecies hybrids) can lower fitness. This is one proposed source of **hybrid incompatibility** [Inference regarding its overall importance in speciation].
- **Cybrid experiments** (cells or individuals combining one nuclear background with another mitochondrial genome) and **conplastic** strains (e.g., in mice and *Drosophila*) test the phenotypic effects of mtDNA variation. Some studies report effects on metabolism, aging, and fertility, though the magnitude is variable and context-dependent.
- **Compensatory evolution**: in lineages with high mtDNA mutation rates (e.g., some angiosperms, bivalves, or primates), nuclear-encoded OXPHOS proteins show accelerated rates, consistent with compensation for deleterious mitochondrial substitutions [Inference].
- **Mito-nuclear communication**: signals from mitochondria to the nucleus (retrograde responses such as the mitochondrial unfolded protein response, UPRmt) modulate nuclear gene expression and stress resistance.

### Organelle Genome Maintenance and Quality Control

- **DNA repair**: mitochondria have base excision repair (BER) as the major pathway, along with limited mismatch repair and double-strand-break repair. Nucleotide excision repair is largely absent in animal mitochondria. Plant organelles use homologous recombination-based repair extensively, including break-induced replication.
- **Oxidative damage**: reactive oxygen species generated by the respiratory chain can damage mtDNA (for instance, 8-oxoguanine lesions). The relative importance of ROS versus replication errors in mutation generation is debated [Inference].
- **Quality control**: damaged mitochondria are removed by **mitophagy** (PINK1–Parkin pathway and receptor-mediated pathways), and mitochondrial **fusion and fission** allow complementation among partly dysfunctional organelles.
- **Copy number regulation**: mtDNA copy number per cell varies widely, from hundreds to over 100,000 in human oocytes, and differs among tissues. Plastid genome copy number per plastid and plastid number per cell vary with cell type and developmental state.

### Common Misconceptions

- Mitochondria are not the only organelles with DNA. Plastids, apicoplasts, nucleomorphs, and kinetoplasts also carry genomes.
- Organelle genomes are not always circular. Many are linear or multipartite, and plant mitogenomes often exist as branched or linear molecules in vivo, with circular maps being a convenient abstraction.
- Mitochondrial inheritance is not always strictly maternal. Doubly uniparental inheritance in some bivalves, paternal plastid inheritance in many conifers, and rare reported cases of paternal mtDNA transmission in animals show that variation exists.
- A small mtDNA gene count does not mean mitochondria are simple. Most mitochondrial proteins are nuclear-encoded and imported.
- Mutation rate is not uniformly high in organelle genomes. Animal mtDNA evolves quickly, whereas plant organellar genes often evolve slowly.
- Mitochondrial DNA is not sufficient to describe a person's ancestry. It traces a single maternal line and reflects a tiny fraction of the genealogical ancestry of an individual.
- NUMTs are not the same as mtDNA, and failing to account for them can generate false-positive variants.

**Conclusion**

Organelle genomes are bacterial remnants preserved in mitochondria and plastids, together with relict genomes in apicoplasts, nucleomorphs, kinetoplasts, and chromatophores. Endosymbiotic gene transfer left each organelle with a reduced gene set whose content, structure, and genetic code vary widely among lineages. Animal mtDNA is compact and fast-evolving, plant mtDNA is large, recombinogenic, and slowly evolving in sequence, and plastomes are generally conserved quadripartite molecules with occasional major reconfigurations. Uniparental inheritance, heteroplasmy, bottlenecks, and the lack of recombination shape their population genetics, and their mutations underlie mitochondrial diseases and agriculturally important traits such as cytoplasmic male sterility. They are also valuable tools in phylogenetics, population genetics, barcoding, and forensics. Their study requires attention to NUMTs, mitonuclear coevolution, and the limits of single-locus inference.

**Related Topics**

- Endosymbiotic theory and the origin of eukaryotes
- Endosymbiotic gene transfer and organelle protein import
- Mitochondrial DNA replication, transcription, and nucleoid organization
- Mitochondrial diseases and heteroplasmy dynamics
- Mitochondrial replacement therapy and bioethics
- Plastid genome evolution and photosynthesis loss in parasitic plants
- RNA editing and PPR proteins in organelles
- Cytoplasmic male sterility and restorer-of-fertility genes
- Doubly uniparental inheritance and sex-biased organelle transmission
- Mitonuclear coevolution and hybrid incompatibility
- NUMTs, NUPTs, and nuclear integration of organelle DNA
- DNA barcoding and phylogeography with organelle markers
- Ancient DNA and human mitochondrial haplogroups
- Genetic code variants and codon reassignment
- Secondary and tertiary endosymbiosis and complex plastids
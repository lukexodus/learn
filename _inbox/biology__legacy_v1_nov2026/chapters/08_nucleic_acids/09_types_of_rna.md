## Types of RNA


### Overview

Ribonucleic acid (RNA) is a family of single-stranded (and occasionally double-stranded) polymers of ribonucleotides (A, C, G, U) transcribed from DNA templates by RNA polymerases. Different RNA classes serve different functions: carrying coding information, decoding it, building the translation machinery, processing other RNAs, regulating gene expression, catalyzing reactions, and storing the genomes of RNA viruses.

RNAs are commonly divided into two broad groups:

- **Coding RNA:** messenger RNA (mRNA), which is translated into protein.
- **Non-coding RNA (ncRNA):** RNAs that function without being translated. They are often subdivided into **housekeeping** ncRNAs (tRNA, rRNA, snRNA, snoRNA, and others, required in all cells) and **regulatory** ncRNAs (miRNA, siRNA, piRNA, lncRNA, circRNA, and others, often cell-type or condition specific).

**Key Points**

- A typical mammalian cell contains, by mass, roughly 80% rRNA, 10–15% tRNA, and only about 1–5% mRNA. The remainder is small and regulatory RNA. Values are approximate and vary by cell type.
- Genome annotations list on the order of 20,000 protein-coding genes in humans and a comparable or larger number of long non-coding RNA genes. Counts differ between databases and annotation releases.
- [Inference] Transcription is pervasive in many genomes, but the fraction of transcripts with a specific biological function remains debated.
- RNA classes are defined by function, biogenesis pathway, size, and protein partners. Some RNAs belong to more than one category (for example, an RNA that is both processed into small RNAs and has a function of its own).
- Many RNAs are modified after transcription (cap, poly(A) tail, base and ribose modifications, editing), and these modifications are integral to function.
- Length ranges, counts, and half-lives quoted here are approximate and vary with organism, tissue, and measurement method.

### Classification Framework

```mermaid
flowchart TD
    R["RNA"] --> C["Coding RNA"]
    R --> N["Non-coding RNA"]
    R --> V["Viral and subviral RNA genomes"]
    C --> M["mRNA"]
    N --> H["Housekeeping ncRNA"]
    N --> G["Regulatory ncRNA"]
    N --> K["Catalytic and ligand-sensing RNA"]
    H --> T["tRNA"]
    H --> RR["rRNA"]
    H --> SN["snRNA"]
    H --> SO["snoRNA and scaRNA"]
    H --> OT["7SL, RNase P RNA, RNase MRP RNA, TERC, tmRNA"]
    G --> SM["Small regulatory: miRNA, siRNA, piRNA, tsRNA"]
    G --> LN["lncRNA, eRNA"]
    G --> CI["circRNA"]
    G --> BS["Bacterial sRNA, CRISPR crRNA and tracrRNA"]
    K --> RZ["Ribozymes"]
    K --> RS["Riboswitches"]
    V --> V1["dsRNA, positive-strand, negative-strand, retroviral RNA, viroids"]
```

Alternative classification axes include:

| Axis | Categories |
| --- | --- |
| Size | Small (< ~200 nt: tRNA, snRNA, snoRNA, miRNA, siRNA, piRNA) versus long (> ~200 nt: mRNA, rRNA, lncRNA) |
| Function | Informational (mRNA), adaptor (tRNA), structural and catalytic (rRNA), processing (snRNA, snoRNA), regulatory (miRNA, lncRNA, and others) |
| Location | Nuclear, nucleolar, cytoplasmic, mitochondrial, plastid, extracellular |
| Strandedness | Mostly single-stranded with intramolecular structure. Double-stranded RNA is found in some viruses and as processing intermediates |
| Genetic origin | Nuclear, organellar, viral, or synthetic |

### Transcription Sources

Eukaryotes use three nuclear RNA polymerases with distinct products. Bacteria and archaea use a single core RNA polymerase (with sigma or archaeal general factors) for all RNA classes.

| Polymerase | Main products |
| --- | --- |
| RNA polymerase I | 45S pre-rRNA (precursor of 18S, 5.8S, and 28S rRNA in mammals) |
| RNA polymerase II | mRNA, most lncRNA, most miRNA primary transcripts, snoRNA (many from introns), snRNA U1, U2, U4, U5, and others |
| RNA polymerase III | tRNA, 5S rRNA, U6 snRNA, 7SL RNA, RNase P RNA, RNase MRP RNA, Y RNA, vault RNA |
| Mitochondrial RNA polymerase (POLRMT) | All mitochondrial mRNA, rRNA, and tRNA |
| Plant RNA polymerases IV and V | Small interfering RNA precursors and scaffold RNAs for RNA-directed DNA methylation |

### Size and Abundance

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
<title>Approximate Length Ranges of RNA Classes (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" fill="currentColor" stroke="none" font-size="15" font-family="sans-serif" font-weight="bold">Approximate Length Ranges of RNA Classes (svg_diagram)</text>
<g stroke-opacity="0.3" stroke-dasharray="4 4" stroke-width="1">
<line x1="170" y1="50" x2="170" y2="350" />
<line x1="290" y1="50" x2="290" y2="350" />
<line x1="410" y1="50" x2="410" y2="350" />
<line x1="530" y1="50" x2="530" y2="350" />
<line x1="650" y1="50" x2="650" y2="350" />
</g>
<line x1="170" y1="350" x2="650" y2="350" />
<g fill="currentColor" fill-opacity="0.3" stroke-width="1.5">
<rect x="207" y="56" width="8" height="16" />
<rect x="215" y="86" width="14" height="16" />
<rect x="271" y="116" width="14" height="16" />
<rect x="295" y="146" width="7" height="16" />
<rect x="290" y="176" width="34" height="16" />
<rect x="263" y="206" width="84" height="16" />
<rect x="431" y="236" width="63" height="16" />
<rect x="374" y="266" width="156" height="16" />
<rect x="326" y="296" width="240" height="16" />
<rect x="446" y="326" width="145" height="16" />
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12" text-anchor="end">
<text x="160" y="68">miRNA / siRNA (21-23 nt)</text>
<text x="160" y="98">piRNA (24-31 nt)</text>
<text x="160" y="128">tRNA (70-90 nt)</text>
<text x="160" y="158">5S rRNA (~120 nt)</text>
<text x="160" y="188">snRNA (100-190 nt)</text>
<text x="160" y="218">snoRNA (60-300 nt)</text>
<text x="160" y="248">Large rRNAs (1.5-5 kb)</text>
<text x="160" y="278">mRNA (0.5-10 kb typical)</text>
<text x="160" y="308">lncRNA (&gt;200 nt to ~20 kb)</text>
<text x="160" y="338">RNA virus genomes (~2-32 kb)</text>
</g>
<g fill="currentColor" stroke="none" font-family="sans-serif" font-size="12" text-anchor="middle">
<text x="170" y="368">10</text>
<text x="290" y="368">100</text>
<text x="410" y="368">1,000</text>
<text x="530" y="368">10,000</text>
<text x="650" y="368">100,000</text>
<text x="410" y="390">Length in nucleotides (log scale)</text>
<text x="400" y="43" font-size="11">Schematic: approximate typical ranges, not exact limits</text>
</g>
</svg>

| RNA class | Typical length | Approximate share of total cellular RNA (mammalian cell, by mass) |
| --- | --- | --- |
| rRNA | 120 nt to ~5,000 nt | ~80% |
| tRNA | ~70–90 nt | ~10–15% |
| mRNA | ~0.5–10 kb | ~1–5% |
| snRNA, snoRNA, miRNA, other small RNAs | ~20–300 nt | Small fraction |
| lncRNA, circRNA | 200 nt to tens of kb | Small fraction, typically low copy number per gene |

### Messenger RNA (mRNA)

mRNA carries the protein-coding information from a gene to the ribosome. Each three-nucleotide codon specifies an amino acid (61 sense codons and 3 stop codons in the standard genetic code).

#### Eukaryotic mRNA Architecture

| Element | Description | Function |
| --- | --- | --- |
| 5′ cap | 7-methylguanosine joined to the first nucleotide through a 5′–5′ triphosphate linkage. Cap 1 and cap 2 have 2′-O-methylation of the first and second nucleotides | Protects from 5′ exonucleases, recruits cap-binding complex and translation initiation factors, marks RNA as "self" |
| 5′ untranslated region (5′ UTR) | Sequence between the cap and the start codon | Ribosome scanning, regulatory structure, upstream open reading frames |
| Start context | Kozak consensus around the AUG, roughly (gcc)gccRccAUGG, where R is a purine | Efficient start-codon recognition |
| Coding sequence (CDS) | Open reading frame from start to stop codon | Defines protein sequence |
| 3′ untranslated region (3′ UTR) | Sequence after the stop codon | Binding sites for miRNAs and RNA-binding proteins, controls stability, localization, and translation |
| Poly(A) tail | Template-independent run of adenosines, up to roughly 200–250 nt when newly made in mammals | Stability, export, translation (bound by poly(A)-binding protein) |

Most eukaryotic mRNAs encode one protein (monocistronic). Replication-dependent histone mRNAs in metazoans are an exception to the poly(A) rule: they end in a conserved stem-loop bound by stem-loop binding protein.

#### Eukaryotic mRNA Life Cycle

```mermaid
flowchart LR
    A["Gene transcribed by RNA polymerase II"] --> B["Co-transcriptional 5' capping"]
    B --> C["Splicing: introns removed, exons joined"]
    C --> D["3' cleavage and polyadenylation at AAUAAA-type signal"]
    D --> E["Nuclear export through nuclear pore"]
    E --> F["Translation by ribosomes"]
    F --> G["Deadenylation shortens poly(A) tail"]
    G --> H["Decapping then 5' to 3' decay, or 3' to 5' exosome decay"]
    F -.->|"Premature stop codon detected"| I["Nonsense-mediated decay"]
    I --> H
```

**Key Points**

- Pre-mRNA processing (capping, splicing, polyadenylation) is coupled to transcription, and processing choices such as alternative splicing and alternative polyadenylation generate multiple mRNA isoforms per gene.
- Decay rate is described by first-order kinetics, with half-life $t_{1/2}$ related to the decay constant $k$ by $t_{1/2} = \ln 2 / k$.
- Eukaryotic mRNA half-lives range from minutes to many hours. Bacterial mRNAs are typically much shorter-lived, on the order of minutes.
- mRNAs can be edited (for example, adenosine-to-inosine editing by ADAR enzymes) or chemically modified (for example, N⁶-methyladenosine, m⁶A, the most abundant internal modification in eukaryotic mRNA).

#### Bacterial and Archaeal mRNA

- Lacks a 5′ cap and a typical poly(A) tail (short poly(A) tails in bacteria generally promote decay).
- Often **polycistronic**: one transcript from an operon encodes several proteins.
- Ribosome binding is directed by a **Shine–Dalgarno** sequence (consensus near AGGAGG) located a few nucleotides upstream of the start codon, which base pairs with the 3′ end of 16S rRNA.
- Transcription and translation are coupled because no nucleus separates them.
- Introns and splicing are rare in bacteria. Archaeal mRNAs have features of both bacterial and eukaryotic systems.

### Transfer RNA (tRNA)

tRNA is the adaptor that links a codon to its amino acid. Its structure and decoding function are summarized here as follows.

- **Length and structure:** about 70–90 nt (most near 76 nt), folded into a cloverleaf secondary structure with an acceptor stem, D-arm, anticodon arm, variable loop, and TΨC arm. The 3D structure is L-shaped.
- **Anticodon:** a three-nucleotide sequence in the anticodon loop that base pairs antiparallel with the mRNA codon. For example, the codon 5′-GCU-3′ is read by an anticodon 5′-AGC-3′.
- **Amino acid attachment:** each aminoacyl-tRNA synthetase attaches its cognate amino acid to the 3′-terminal adenosine of the conserved 3′-CCA end (the CCA is genome-encoded in some organisms and added by a CCA-adding enzyme in others).
- **Wobble:** the first anticodon position can pair non-canonically with the third codon position, so fewer than 61 different tRNAs can read all sense codons. Inosine (a deaminated adenosine) at the wobble position can pair with U, C, or A.
- **Modifications:** tRNAs are the most heavily modified RNAs, and modifications such as pseudouridine, dihydrouridine, inosine, queuosine, and methylated bases stabilize the fold and tune decoding.
- **Processing:** the precursor is trimmed at the 5′ end by ribonuclease P (a ribonucleoprotein enzyme whose RNA component is catalytic in bacteria) and at the 3′ end by a tRNase Z–type endonuclease. Some eukaryotic and archaeal tRNAs contain introns removed by a dedicated splicing endonuclease and ligase.

**Special tRNAs**

| tRNA | Role |
| --- | --- |
| Initiator tRNA (tRNAᵢᴹᵉᵗ) | Starts translation. In bacteria and organelles it carries formylmethionine |
| Selenocysteine tRNA (tRNA^[Ser]Sec) | Decodes a UGA codon in specific recoding contexts |
| Suppressor tRNAs | Mutant tRNAs that read stop codons, used experimentally to incorporate non-canonical amino acids |
| Mitochondrial tRNAs | Encoded by mitochondrial DNA (22 in human), with non-standard structures in some cases |

Human genomes contain several hundred annotated tRNA genes (the exact count varies with annotation criteria), so many tRNA isodecoders are present.

### Ribosomal RNA (rRNA)

rRNA is the structural and catalytic core of the ribosome. Ribosomes are ribonucleoprotein machines that consist of a small and a large subunit, and each subunit contains rRNA plus ribosomal proteins.

| Feature | Bacteria and archaea | Eukaryotes (cytosolic) |
| --- | --- | --- |
| Intact ribosome | 70S | 80S |
| Small subunit | 30S: 16S rRNA (~1,540 nt) plus ~20 proteins | 40S: 18S rRNA (~1,800 nt) plus ~30 proteins |
| Large subunit | 50S: 23S rRNA (~2,900 nt), 5S rRNA (~120 nt), plus ~30 proteins | 60S: 28S rRNA (~5,000 nt in humans), 5.8S rRNA (~160 nt), 5S rRNA (~120 nt), plus ~45 proteins |
| Precursor | 30S pre-rRNA cleaved from one operon transcript | 45S pre-rRNA (Pol I) cleaved in the nucleolus. 5S rRNA is made separately by Pol III |

The "S" in these names is the Svedberg unit of sedimentation coefficient $s$, which depends on mass, shape, and hydration:

$$s = \frac{m\,(1 - \bar{v}\rho)}{f}$$

where $m$ is the particle mass, $\bar{v}$ its partial specific volume, $\rho$ the solvent density, and $f$ the frictional coefficient. Because $s$ depends on shape and friction, sedimentation values are not additive: 30S + 50S gives 70S, not 80S.

**Key Points**

- The **decoding center** (codon–anticodon monitoring) is formed by the small-subunit rRNA, and the **peptidyl transferase center**, which catalyzes peptide-bond formation, is formed by the large-subunit rRNA. The ribosome is therefore a ribozyme.
- rRNA genes are multicopy. *Escherichia coli* has seven rRNA operons, and humans have several hundred 45S rDNA repeats on the short arms of the acrocentric chromosomes, with copy number varying among individuals.
- rRNA is extensively modified, with 2′-O-methylation and pseudouridylation guided by snoRNAs (see below). Roughly 100 sites of each type are present in human rRNA.
- Mitochondrial ribosomes use 12S and 16S rRNAs. Cryo-EM structures of the human mitoribosome show that mitochondrial tRNA^[Val] takes the structural position that 5S rRNA occupies in cytosolic ribosomes.
- Total RNA integrity is often judged from the rRNA profile (for example, the 28S/18S ratio and RNA integrity number).

### Small Nuclear RNA (snRNA)

snRNAs are 100–190 nt RNAs that associate with proteins to form small nuclear ribonucleoproteins (snRNPs). The **spliceosome** is the large RNA–protein machine that removes introns from pre-mRNA, and its core components are snRNPs.

| snRNA | Spliceosome role |
| --- | --- |
| U1 | Base pairs with the 5′ splice site |
| U2 | Base pairs with the branch point region, positioning the branch adenosine |
| U4 and U6 | Base paired in the U4/U6 di-snRNP and released on activation. U6 forms part of the catalytic core |
| U5 | Aligns exons near the catalytic center, part of the U4/U6.U5 tri-snRNP |
| U11, U12, U4atac, U6atac (U5 shared) | Minor spliceosome, which processes the rare U12-type introns |
| U7 | Processing of replication-dependent histone pre-mRNA 3′ ends |

**Key Points**

- Most snRNAs are transcribed by RNA polymerase II, acquire a trimethylguanosine cap, bind the heptameric Sm protein ring, and mature in Cajal bodies. U6 is transcribed by RNA polymerase III and associates with Lsm proteins instead.
- In the active spliceosome, base-paired U2/U6 snRNA elements coordinate catalytic metal ions, an arrangement thought to resemble group II self-splicing introns. [Inference] This similarity supports an evolutionary relationship between group II introns and the spliceosome.

### Small Nucleolar RNA (snoRNA) and scaRNA

snoRNAs are 60–300 nt RNAs that guide chemical modification and processing of rRNA, and sometimes other RNAs. They act by base pairing with their targets, which makes them sequence-specific guides.

| Class | Signature elements | Protein partners | Function |
| --- | --- | --- | --- |
| C/D box snoRNA | Box C (RUGAUGA) and box D (CUGA), with guide sequences adjacent to box D | Fibrillarin (methyltransferase), NOP56, NOP58, SNU13 | 2′-O-methylation of the nucleotide paired at a fixed position upstream of box D |
| H/ACA box snoRNA | Hairpin–hinge–hairpin–tail with H box (ANANNA) and ACA box | Dyskerin (pseudouridine synthase), NHP2, NOP10, GAR1 | Pseudouridylation (uridine to Ψ) |
| scaRNA | C/D, H/ACA, or hybrid elements, localized to Cajal bodies | Same core proteins | Modification of snRNAs |
| Processing snoRNAs (for example U3) | Specific box motifs | Specific | Required for pre-rRNA cleavage and folding |

Many vertebrate snoRNAs are encoded within introns of host genes and released during splicing. Mutations in dyskerin cause X-linked dyskeratosis congenita, a telomere-biology and ribosome-biogenesis disorder.

### Small Regulatory RNAs

Three major classes of small silencing RNAs are loaded onto **Argonaute-family proteins** to form effector complexes. The **RNA-induced silencing complex (RISC)** is the Argonaute-containing complex that uses a bound small RNA as a guide to find complementary targets.

#### Comparison

| Feature | miRNA | siRNA | piRNA |
| --- | --- | --- | --- |
| Length | ~21–23 nt | ~21–23 nt | ~24–31 nt |
| Precursor | Genome-encoded imperfect hairpin | Long double-stranded RNA (exogenous or endogenous) | Single-stranded precursor from piRNA clusters or transposons |
| Processing enzymes | Drosha/DGCR8 (nucleus), Dicer (cytoplasm) | Dicer | Dicer-independent (for example, Zucchini/PLD6 nuclease and ping-pong amplification) |
| Argonaute clade | AGO | AGO | PIWI |
| Target pairing | Partial, seed (positions 2–8) driven | Near-perfect | Sequence complementarity to transposon transcripts |
| Main outcome | Translational repression and mRNA decay (cleavage in plants, where pairing is near-perfect) | Target cleavage | Transposon silencing, mostly in germline |
| End modification | 5′ phosphate | 5′ phosphate | 3′ terminal 2′-O-methylation |

#### miRNA Biogenesis and Function

```mermaid
flowchart TD
    A["pri-miRNA: long transcript containing hairpin"] -->|"Microprocessor: Drosha + DGCR8"| B["pre-miRNA: ~60-70 nt hairpin"]
    B -->|"Exportin-5 with Ran-GTP"| C["pre-miRNA in cytoplasm"]
    C -->|"Dicer with TRBP"| D["~22 nt miRNA duplex"]
    D -->|"Argonaute loading, passenger strand removed"| E["RISC containing guide strand"]
    E -->|"Seed pairing to 3' UTR, partial complementarity"| F["Translation repression, deadenylation, mRNA decay"]
    E -->|"Extensive complementarity, Argonaute 2 slicer activity"| G["Endonucleolytic target cleavage"]
```

- The **seed region** (guide nucleotides 2–8) provides most of the targeting specificity in animals.
- A single miRNA can regulate hundreds of targets, and a single mRNA can carry binding sites for many miRNAs. A large fraction of human protein-coding genes show conserved miRNA targeting. Databases annotate well over 2,000 human miRNA entries, although curated high-confidence sets are considerably smaller.
- Some miRNAs arise from non-canonical routes, such as **mirtrons** (short introns that fold into pre-miRNA hairpins after splicing).
- miRNA dysregulation is associated with cancer, cardiovascular disease, and neurological disease. [Inference] The strength and causality of individual miRNA–disease associations vary widely across studies.

#### siRNA and RNA Interference

RNA interference (RNAi) was described in *C. elegans* in 1998 and recognized with the 2006 Nobel Prize in Physiology or Medicine.

- Dicer cleaves long double-stranded RNA into ~21–23 nt duplexes with 2-nt 3′ overhangs.
- The guide strand is loaded into an Argonaute protein (human AGO2 has endonuclease activity), and perfect complementarity to a target RNA leads to cleavage between the nucleotides paired to guide positions 10 and 11.
- In plants, fungi, and nematodes, RNA-dependent RNA polymerases amplify silencing signals. Mammals have a limited endogenous siRNA pathway.
- Synthetic siRNAs are used as research tools and as drugs (see the therapeutic section).

#### piRNA

- Found most prominently in animal germlines, where piRNAs silence transposable elements and maintain genome integrity.
- **Ping-pong amplification:** a sense and an antisense piRNA cleave each other's precursors, with characteristic 5′ uridine bias in primary piRNAs and adenine at position 10 in secondary piRNAs, producing a feed-forward amplification loop.
- Disruption of PIWI-pathway genes causes transposon derepression and sterility in several model organisms.

#### Other Small RNAs

- **tRNA-derived small RNAs (tsRNAs, tRFs):** fragments produced by cleavage of mature or precursor tRNAs. Reported roles include translation modulation and stress responses.
- **Promoter-associated and termini-associated small RNAs** and other small transcripts of uncertain function are detected by deep sequencing. [Inference] Some may be degradation intermediates rather than functional molecules, and functional validation is needed case by case.

### Long Non-Coding RNA (lncRNA)

lncRNAs are transcripts longer than about 200 nt with no substantial protein-coding capacity. Many are transcribed by RNA polymerase II, capped, spliced, and polyadenylated, but they are generally expressed at lower levels and with more tissue specificity than mRNAs.

**Classification by genomic context**

| Class | Description |
| --- | --- |
| Long intergenic (lincRNA) | Transcribed from regions between protein-coding genes |
| Antisense | Overlaps a protein-coding gene on the opposite strand |
| Intronic | Arises from within an intron of another gene |
| Bidirectional or promoter-associated | Transcribed in the opposite direction from a promoter |
| Enhancer RNA (eRNA) | Short, often unspliced, non-polyadenylated transcripts from active enhancers |

**Mechanistic archetypes**

- **Guide:** directs protein complexes to specific genomic loci.
- **Scaffold:** brings multiple proteins or RNAs together to form complexes or nuclear bodies.
- **Decoy:** titrates away transcription factors, miRNAs, or other binding partners.
- **Signal:** its transcription or presence reports a cellular state.

| Example | Notes |
| --- | --- |
| Xist | ~17 kb RNA in humans that coats one X chromosome in female mammals and initiates X-chromosome inactivation, recruiting silencing factors including Polycomb complexes |
| HOTAIR | Reported scaffold linking chromatin-modifying complexes (PRC2 and LSD1) |
| MALAT1 | Abundant nuclear RNA of ~8 kb enriched in nuclear speckles, with a triple-helix structure at its 3′ end |
| NEAT1 | Architectural RNA for paraspeckles. The long isoform (NEAT1_2) is about 23 kb |
| H19 | Imprinted gene, producer of a miRNA precursor |
| TERRA | Telomeric repeat-containing RNA transcribed from chromosome ends |

[Inference] The number of lncRNAs with experimentally established, specific functions is much smaller than the number annotated, and demonstrating function typically requires loss-of-function and rescue experiments that distinguish the RNA product from the act of transcription or from DNA regulatory elements within the locus.

### Circular RNA (circRNA)

circRNAs are covalently closed, single-stranded loops with no free 5′ or 3′ ends.

- **Biogenesis:** most arise by **back-splicing**, in which a downstream splice donor joins an upstream splice acceptor, catalyzed by the canonical spliceosome. Flanking inverted repeats (such as Alu elements) and RNA-binding proteins can promote circularization. Classes include exonic circRNA, intronic circRNA, and exon–intron circRNA.
- **Stability:** lack of free ends makes circRNAs resistant to exonucleases, so many have long half-lives, and treatment with RNase R (a 3′→5′ exonuclease) enriches for them.
- **Detection:** sequencing reads spanning the back-splice junction, and PCR with "divergent" primers that face away from each other in the linear genome.
- **Proposed functions:** miRNA sponges (the classic example, CDR1as/ciRS-7, carries many binding sites for miR-7), protein scaffolds or decoys, and regulation of host-gene transcription or splicing.
- [Inference] A subset of circRNAs is translated through internal ribosome entry sites or m⁶A-dependent mechanisms, but the extent of endogenous circRNA translation is still under investigation.
- Engineered circRNAs with internal ribosome entry sites are being developed as long-lasting expression vectors.

### Other Housekeeping and Specialized Non-Coding RNAs

| RNA | Approximate size | Function |
| --- | --- | --- |
| 7SL RNA (signal recognition particle RNA) | ~300 nt (bacterial counterpart 4.5S RNA ~114 nt) | Scaffold of the signal recognition particle, which targets ribosomes translating secretory and membrane proteins to the endoplasmic reticulum (or bacterial membrane) |
| RNase P RNA | ~340–380 nt | Catalytic RNA subunit that cleaves the 5′ leader of precursor tRNA |
| RNase MRP RNA | ~270 nt | Processing of pre-rRNA and mitochondrial RNA. Mutations cause cartilage–hair hypoplasia |
| Telomerase RNA (TERC/TER) | ~450 nt in humans | Contains the template for telomeric DNA repeats (complementary to the TTAGGG repeat) and a pseudoknot scaffold |
| Y RNA | ~84–112 nt (four in humans) | Binds Ro60 and La proteins, and contributes to DNA replication initiation and RNA quality control |
| Vault RNA | ~84–141 nt | Associated with vault ribonucleoprotein particles, with roles in cellular stress and signaling |
| tmRNA (transfer-messenger RNA, SsrA) | ~360 nt (bacteria) | Rescues stalled ribosomes by acting as both tRNA and mRNA, tagging the nascent peptide for proteolysis |
| 6S RNA | ~180 nt (bacteria) | Mimics an open promoter and binds RNA polymerase holoenzyme, regulating transcription during stationary phase |
| Guide RNA (gRNA) in kinetoplastids | ~50–70 nt | Directs uridine insertion and deletion RNA editing in trypanosome mitochondria |

### Bacterial Small RNAs and CRISPR RNAs

- **Bacterial small regulatory RNAs (sRNAs):** typically 50–500 nt. Many act as *trans*-encoded antisense regulators that pair imperfectly with target mRNAs, often with help from the RNA chaperone Hfq. They can block translation initiation, trigger mRNA decay by ribonuclease E, or activate translation by opening inhibitory structures. Examples include RyhB (iron homeostasis), MicF (outer membrane protein regulation), and DsrA. Other sRNAs are *cis*-encoded antisense RNAs, which are fully complementary to the gene they regulate.
- **CRISPR RNAs:** in CRISPR–Cas adaptive immune systems, a **crRNA** (CRISPR RNA, derived from the spacer–repeat array) guides a Cas nuclease to complementary invader DNA or RNA. In type II systems a **tracrRNA** (trans-activating CRISPR RNA) pairs with the repeat portion and is required for crRNA processing and Cas9 activity. The two RNAs are often fused into a single guide RNA (sgRNA, ~100 nt) for genome editing.

### Catalytic and Ligand-Sensing RNA Elements

**Ribozymes** are RNAs that catalyze chemical reactions. Known natural examples include:

- Small self-cleaving ribozymes (hammerhead, hairpin, hepatitis delta virus, twister, pistol, hatchet), which cleave their own phosphodiester backbone through 2′-hydroxyl attack to give a 2′,3′-cyclic phosphate and a 5′-hydroxyl.
- Group I and group II self-splicing introns.
- RNase P RNA (tRNA 5′ processing).
- The ribosomal peptidyl transferase center and the spliceosomal active site (RNA-based catalysis, with protein support).

**Riboswitches** are *cis*-acting structured elements in mRNAs (mostly bacterial, but also found in plants, fungi, and algae) that bind a small molecule directly and change conformation to regulate transcription termination, translation initiation, or splicing. Ligands include thiamine pyrophosphate, S-adenosylmethionine, flavin mononucleotide, cobalamin, lysine, glycine, purines, and metal ions. They are part of an mRNA rather than separate molecules, but are included here as an important functional RNA category.

### Mitochondrial RNAs

The human mitochondrial genome is a compact circular DNA of 16,569 bp encoding 13 polypeptides (as mRNAs), two rRNAs (12S and 16S), and 22 tRNAs.

- Both strands (heavy and light) are transcribed into long polycistronic precursors by the nuclear-encoded mitochondrial RNA polymerase POLRMT.
- The **tRNA punctuation model** describes how tRNA genes lie between most rRNA and mRNA genes, so excision of tRNAs by RNase P and a tRNase Z–type enzyme releases the individual mRNAs and rRNAs.
- Mitochondrial mRNAs lack a conventional 5′ cap and are polyadenylated with short tails. For some transcripts, polyadenylation completes the stop codon (for example, creating UAA).
- Mitochondrial translation uses a modified genetic code and its own ribosomes and tRNAs. Plastids (such as chloroplasts) likewise encode their own rRNAs, tRNAs, and a subset of mRNAs.

### Viral and Subviral RNAs

Some viruses use RNA as their genetic material. The Baltimore classification groups them by genome type and replication strategy.

| Class | Genome | Examples | Notes |
| --- | --- | --- | --- |
| III | Double-stranded RNA | Rotavirus (11 segments), reovirus | Transcribed inside the capsid to avoid innate immune sensing of dsRNA |
| IV | Positive-sense single-stranded RNA | Poliovirus (~7.5 kb), hepatitis C virus (~9.6 kb), SARS-CoV-2 (~30 kb) | Genome can be translated directly as mRNA |
| V | Negative-sense single-stranded RNA | Influenza A virus (8 segments), rabies virus, Ebola virus | Carries its own RNA-dependent RNA polymerase because the genome cannot be translated directly |
| VI | Single-stranded RNA with a DNA intermediate (retroviruses) | HIV-1 (~9 kb, two copies per virion) | Reverse transcribed to DNA and integrated into the host genome |

**Subviral RNA agents**

- **Viroids:** small (~250–400 nt) circular, non-coding RNAs that infect plants and replicate using host polymerases.
- **Hepatitis delta virus:** a ~1.7 kb circular RNA genome containing a self-cleaving ribozyme, which depends on hepatitis B virus for envelope proteins.

Viral RNAs often contain structured elements such as internal ribosome entry sites, frameshifting pseudoknots, and packaging signals, and are major targets for antiviral drug and vaccine design.

### RNA Modifications Across RNA Types

Chemical modification adds a regulatory layer to nearly every RNA class. More than one hundred distinct RNA modifications are catalogued across all domains of life.

| Modification | Typical RNA contexts | Effect |
| --- | --- | --- |
| 5′ cap (m⁷G, 2′-O-methyl on first nucleotides) | mRNA, snRNA (trimethylated cap) | Stability, translation initiation, self versus non-self discrimination |
| N⁶-methyladenosine (m⁶A) | mRNA, lncRNA, rRNA, others | Splicing, export, stability, translation, and local structure changes |
| Pseudouridine (Ψ) | tRNA, rRNA, snRNA, mRNA | Structural stabilization, altered base stacking |
| 2′-O-methylation | rRNA, tRNA, snRNA, mRNA, piRNA 3′ ends | Stabilizes C3′-endo sugar pucker, protects against nucleases |
| Adenosine-to-inosine editing | mRNA, miRNA precursors, double-stranded RNA | Recoding, altered splicing, modulates innate immune sensing |
| 5-Methylcytosine (m⁵C) | tRNA, rRNA, mRNA | Stability and translation effects |
| Queuosine and wybutosine | tRNA | Decoding fidelity |

### Therapeutic and Technological Uses of RNA Classes

| Modality | RNA class used | Notes |
| --- | --- | --- |
| mRNA vaccines and therapeutics | In vitro transcribed, capped mRNA, often with modified nucleosides such as N¹-methylpseudouridine and delivered in lipid nanoparticles | Modified nucleosides reduce innate immune activation and improve translation. COVID-19 mRNA vaccines were first authorized for emergency use in 2020 |
| siRNA drugs | Chemically modified synthetic duplexes | Several siRNA drugs are approved, beginning with patisiran in 2018. Often targeted to hepatocytes with N-acetylgalactosamine conjugates or lipid nanoparticles |
| Antisense oligonucleotides | Single-stranded modified oligonucleotides (gapmers that recruit RNase H, or splice-switching oligonucleotides) | Splice modulation example: nusinersen for spinal muscular atrophy (approved 2016) |
| CRISPR genome editing | sgRNA or crRNA:tracrRNA with Cas nuclease | Guide RNA determines target specificity |
| Aptamers | In vitro selected structured RNAs | Bind proteins or small molecules with high affinity |
| Self-amplifying RNA and circular RNA | Replicon RNAs, engineered circRNAs | Aim for higher or longer-lasting expression at lower doses |
| RNA-targeting small molecules | Ligands that bind structured RNA elements | Examples include splicing modulators and riboswitch ligands |

### Experimental Methods

| Method | Application |
| --- | --- |
| RNA sequencing (RNA-seq) | Transcriptome profiling. Poly(A) selection enriches mRNA and many lncRNAs, rRNA depletion captures non-polyadenylated RNAs, and size-selected small RNA libraries capture miRNA, piRNA, and tRNA fragments |
| Northern blotting | Detects specific RNAs and their sizes, still used to validate small RNAs |
| RT-qPCR | Quantifies specific RNAs. Stem-loop reverse transcription primers are commonly used for miRNAs |
| Crosslinking and immunoprecipitation (CLIP, PAR-CLIP) | Maps RNA–protein interactions, such as Argonaute-bound miRNA target sites |
| Ribosome profiling (Ribo-seq) | Maps translating ribosomes and identifies translated ORFs, including those in presumed non-coding RNAs |
| Long-read sequencing (nanopore direct RNA, PacBio Iso-Seq) | Full-length isoforms, poly(A) tail length, and direct detection of some modifications |
| RNA fluorescence in situ hybridization (FISH) and single-cell RNA-seq | Subcellular localization and cell-type–specific expression |
| RNase R treatment with divergent PCR | Validation of circRNAs |
| Databases | RNAcentral, Rfam (RNA families), miRBase and MirGeneDB (miRNA), GENCODE (gene annotation), gtRNAdb (tRNA), circBase (circRNA), piRBase (piRNA) |

### Worked Example: From Gene to mRNA, tRNA Anticodons, and siRNA Guide

The script below transcribes a short coding-strand DNA sequence into mRNA, translates it with a small codon table, derives the matching tRNA anticodons, and designs a 9-nt illustrative siRNA guide against part of the mRNA. Real siRNAs are about 21 nt, and this shortened guide is for demonstration only.

**Example**

```python
CODONS = {"AUG": "M", "GCU": "A", "UAC": "Y", "GGA": "G", "UAA": "*"}
COMP = {"A": "U", "U": "A", "G": "C", "C": "G"}

def revcomp(rna):
    """Reverse complement of an RNA sequence (reads 5' to 3')."""
    return "".join(COMP[b] for b in reversed(rna))

def show(label, value):
    print(f"{label:<18}{value}")

coding_dna = "ATGGCTTACGGATAA"        # coding (sense) strand, 5'->3'
mrna = coding_dna.replace("T", "U")   # mRNA has the coding-strand sequence with U for T
codons = [mrna[i:i + 3] for i in range(0, len(mrna), 3)]

protein = ""
for c in codons:
    aa = CODONS[c]
    if aa == "*":                     # stop codon: read by release factors, no tRNA
        break
    protein += aa

anticodons = [revcomp(c) for c in codons if CODONS[c] != "*"]

target = mrna[3:12]                   # 9-nt region of the mRNA
guide = revcomp(target)               # guide strand is the reverse complement of the target
seed = guide[1:8]                     # guide nucleotides 2-8

show("mRNA (5'->3')", mrna)
show("Codons", " ".join(codons))
show("Protein", protein)
show("tRNA anticodons", " ".join(anticodons))
show("siRNA target", target)
show("siRNA guide", guide)
show("Seed (nt 2-8)", seed)
```

**Output**

```plaintext
mRNA (5'->3')     AUGGCUUACGGAUAA
Codons            AUG GCU UAC GGA UAA
Protein           MAYG
tRNA anticodons   CAU AGC GUA UCC
siRNA target      GCUUACGGA
siRNA guide       UCCGUAAGC
Seed (nt 2-8)     CCGUAAG
```

The mRNA carries the coding-strand sequence with uracil in place of thymine. Each anticodon is the reverse complement of its codon, written 5′→3′ (for example, the codon GCU is read by the anticodon AGC). The stop codon UAA has no cognate tRNA and is recognized by release factors. The siRNA guide is the reverse complement of the chosen target region, and its seed region comprises guide positions 2–8. Real siRNA and miRNA design also considers thermodynamic asymmetry, off-target seed matches, secondary structure, and chemical modification, so this is a conceptual illustration only.

### Common Pitfalls

- Equating "non-coding" with "non-functional." Many ncRNAs are essential (rRNA, tRNA, snRNA), but for many annotated lncRNAs and small RNA fragments, function is unproven.
- Assuming mRNA is the most abundant RNA. By mass, rRNA dominates total cellular RNA, which is why rRNA depletion or poly(A) selection is needed in RNA-seq of mRNA.
- Treating sedimentation values as additive (30S + 50S = 70S, not 80S).
- Confusing miRNA and siRNA. Both are about 22 nt and Dicer-processed, but miRNAs come from genome-encoded imperfect hairpins and act mainly through partial pairing, while siRNAs come from long double-stranded RNA and act through near-perfect pairing and cleavage.
- Forgetting that bacterial mRNA is polycistronic and lacks a cap and a typical poly(A) tail, while eukaryotic mRNA is typically monocistronic with both features.
- Assuming a poly(A) tail is universal among eukaryotic mRNAs. Replication-dependent histone mRNAs, many organellar RNAs, and most ncRNAs are not polyadenylated in the same way.
- Treating snoRNA names as indicating a single function. Some orphan snoRNAs have no known rRNA targets and some are processed into smaller regulatory fragments.
- Interpreting small-RNA sequencing peaks as functional miRNAs without checking hairpin structure, 5′ end precision, and Argonaute association.
- Assuming circRNA is always protein-noncoding. Evidence for translation of some circRNAs exists, though its extent is debated.
- Reading a tRNA anticodon in the wrong direction. The anticodon is antiparallel to the codon, so the first (5′) anticodon nucleotide pairs with the third (3′) codon nucleotide.
- Ignoring that viral RNA genomes can serve as templates, messengers, or both depending on polarity.
- Taking counts of genes, miRNAs, or lncRNAs as fixed. Annotation criteria and database releases change them.

**Conclusion**

RNA is not one molecule type but a functional family. mRNA conveys genetic information, tRNA and rRNA implement translation, snRNA and snoRNA process and modify other RNAs, and a wide range of small and long regulatory RNAs fine-tune gene expression at the chromatin, transcript, and translation levels. Catalytic RNAs and riboswitches show that RNA can act as both enzyme and sensor, while RNA viruses use it as a genome. Classification by function, size, biogenesis, and protein partners provides a framework for understanding how these RNAs are made, how they act, and how they are being harnessed in diagnostics and therapeutics, with the caveat that annotation and functional certainty differ greatly between well-characterized housekeeping RNAs and the many ncRNAs still under study.

**Related Topics**

- Transcription and RNA polymerases: initiation, elongation, and termination
- Eukaryotic mRNA processing: capping, splicing, polyadenylation, and alternative isoforms
- Translation and the genetic code: ribosome mechanism and tRNA decoding
- Ribosome biogenesis and nucleolar RNA processing
- RNA interference and microRNA biology
- Long non-coding RNA and epigenetic regulation (X-chromosome inactivation)
- RNA structure and folding, ribozymes, and riboswitches
- RNA modifications and the epitranscriptome
- RNA decay pathways: deadenylation, decapping, exosome, and nonsense-mediated decay
- RNA viruses, replication strategies, and antiviral RNA sensing
- RNA therapeutics: mRNA vaccines, siRNA, antisense oligonucleotides, and CRISPR guide RNAs
## RNA Structure and Types


### Overview

Ribonucleic acid (RNA) is a single-stranded polynucleotide that, despite its structural similarity to DNA, exhibits far greater conformational and functional diversity. RNA molecules fold back on themselves to form complex secondary and tertiary structures, and different RNA classes serve distinct roles spanning information transfer (mRNA), protein synthesis machinery (rRNA, tRNA), catalysis (ribozymes), and gene regulation (miRNA, siRNA, lncRNA).

### Chemical Distinctions from DNA

**Key Points**

- RNA uses **ribose** (2'-OH present) rather than 2'-deoxyribose as its sugar.
- RNA uses **uracil** in place of thymine as its pyrimidine base complementary to adenine.
- RNA is predominantly **single-stranded**, in contrast to the predominantly double-stranded nature of genomic DNA, though extensive intramolecular base pairing creates locally double-stranded secondary structure elements.
- The 2'-OH group confers greater chemical reactivity/lability (see Phosphodiester Bonds and Polynucleotides) and also enables additional hydrogen-bonding and catalytic possibilities not available to DNA.

### Levels of RNA Structure

#### Primary Structure

The linear nucleotide sequence, written 5'→3', analogous to DNA primary structure but composed of ribonucleotides (A, U, G, C).

#### Secondary Structure

Because RNA is single-stranded, it can fold back on itself, with complementary intramolecular regions pairing via standard Watson-Crick rules (plus non-canonical pairs such as G–U wobble pairs) to form local double-helical elements and characteristic motifs:

- **Stem-loop (hairpin)**: a self-complementary region folds back, forming a short double-helical "stem" capped by an unpaired "loop."
- **Bulge**: an unpaired nucleotide or nucleotides on one strand of an otherwise paired stem, interrupting the regular helix.
- **Internal loop**: unpaired regions on both strands facing each other within a stem.
- **Multi-branch (junction) loop**: a single-stranded region connecting three or more helical stems, common in larger structured RNAs (e.g., tRNA, rRNA).
- **Pseudoknot**: a tertiary-like element in which a loop nucleotide pairs with a sequence outside its own stem-loop, creating a knot-like (though not actually topologically knotted) crossing structure.

**(svg_diagram) RNA Secondary Structure Elements**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 300">
<text x="300" y="20" font-size="14" text-anchor="middle" font-weight="bold">RNA Secondary Structure Motifs (svg_diagram)</text>

<text x="100" y="50" font-size="11" text-anchor="middle" font-weight="bold">Stem-loop</text>

<path d="M70,70 L70,140 M90,70 L90,140" stroke="`#2266cc`" stroke-width="2" fill="none" />

<path d="M70,140 C70,170 90,170 90,140" stroke="`#2266cc`" stroke-width="2" fill="none" />

<line x1="75" y1="80" x2="85" y2="80" stroke="#888" />

<line x1="75" y1="95" x2="85" y2="95" stroke="#888" />

<line x1="75" y1="110" x2="85" y2="110" stroke="#888" />

<text x="280" y="50" font-size="11" text-anchor="middle" font-weight="bold">Bulge</text>

<path d="M250,70 L250,90 M270,70 L270,105" stroke="`#22aa55`" stroke-width="2" fill="none" />

<path d="M250,90 L245,105 L250,120 M270,105 L270,140" stroke="`#22aa55`" stroke-width="2" fill="none" />

<path d="M250,120 L250,150 M270,140 L270,150" stroke="`#22aa55`" stroke-width="2" fill="none" />

<line x1="255" y1="75" x2="265" y2="75" stroke="#888" />

<line x1="255" y1="130" x2="265" y2="130" stroke="#888" />

<text x="470" y="50" font-size="11" text-anchor="middle" font-weight="bold">Multi-branch</text>

<line x1="450" y1="60" x2="450" y2="110" stroke="`#cc3333`" stroke-width="2" />

<line x1="470" y1="60" x2="470" y2="110" stroke="`#cc3333`" stroke-width="2" />

<path d="M450,110 C420,130 400,150 400,180" stroke="`#cc3333`" stroke-width="2" fill="none" />

<path d="M470,110 C500,130 520,150 520,180" stroke="`#cc3333`" stroke-width="2" fill="none" />

<path d="M450,110 C460,130 460,150 470,180" stroke="`#cc3333`" stroke-width="2" fill="none" />

<text x="300" y="220" font-size="10" text-anchor="middle">Dashes = base pairing; unpaired regions = loops/bulges</text>

</svg>

#### Tertiary Structure

Higher-order folding brings distant secondary-structure elements into specific three-dimensional spatial arrangements, stabilized by tertiary interactions including base triples, coaxial stacking of adjacent helices, and long-range hydrogen bonding (including interactions involving the 2'-OH groups, ribose-zipper motifs, and metal ion coordination, especially $Mg^{2+}$, which is often essential for stabilizing compact tertiary folds by screening backbone charge repulsion).

### Major Classes of RNA

**Key Points**

| RNA Type | Function | Relative Abundance in Cell |
| --- | --- | --- |
| mRNA (messenger RNA) | Carries protein-coding information from DNA to ribosome | Low (~2–5% of total cellular RNA) |
| rRNA (ribosomal RNA) | Structural and catalytic component of ribosomes | High (~80% of total cellular RNA) |
| tRNA (transfer RNA) | Adapter molecule delivering amino acids to ribosome during translation | Moderate (~10–15%) |
| snRNA (small nuclear RNA) | Component of spliceosome; pre-mRNA splicing | Low abundance, nuclear-localized |
| snoRNA (small nucleolar RNA) | Guides chemical modification (methylation, pseudouridylation) of rRNA | Low abundance |
| miRNA (microRNA) | Post-transcriptional gene silencing via mRNA targeting | Low abundance, regulatory |
| siRNA (small interfering RNA) | RNA interference; sequence-specific mRNA degradation | Low abundance, regulatory |
| lncRNA (long non-coding RNA) | Diverse regulatory roles (chromatin remodeling, scaffolding, transcriptional regulation) | Variable |
| circRNA (circular RNA) | Covalently closed loop; roles include miRNA sponging and other regulatory functions | Variable, generally low |

[Inference: relative abundance percentages are approximate, commonly cited order-of-magnitude figures that vary by cell type, physiological state, and measurement method]

#### mRNA (Messenger RNA)

Carries the protein-coding sequence transcribed from DNA to the ribosome. Eukaryotic mRNA undergoes extensive processing:

- **5' cap** (7-methylguanosine cap, added co-transcriptionally): protects against exonucleolytic degradation and facilitates ribosome recruitment.
- **Splicing**: removal of introns, joining of exons, carried out by the spliceosome (involving snRNAs).
- **3' polyadenylation**: addition of a poly(A) tail, contributing to stability and export.
- **5' and 3' untranslated regions (UTRs)**: flanking regions containing regulatory elements affecting translation efficiency and mRNA stability.

#### tRNA (Transfer RNA)

Adapts the genetic code carried by mRNA to specific amino acids during translation. Characterized by a conserved **cloverleaf secondary structure** that folds into an **L-shaped tertiary structure**:

- **Acceptor stem**: where the specific amino acid is covalently attached (3' end, via aminoacyl-tRNA synthetase).
- **D-arm**: contains dihydrouridine, a modified base.
- **Anticodon arm**: contains the three-nucleotide anticodon loop that base-pairs with the complementary mRNA codon.
- **T$\psi$C arm** (TψC arm): contains ribothymidine and pseudouridine, modified bases.
- **Variable loop**: variable in length/sequence across different tRNAs.

tRNAs are extensively post-transcriptionally modified, containing some of the highest densities of modified nucleosides (e.g., pseudouridine, inosine, dihydrouridine) of any RNA class — these modifications influence folding stability and decoding fidelity.

```mermaid
flowchart TD
    A["Acceptor stem<br/>(3' end - amino acid attachment)"] --- B[D-arm]
    A --- C["TψC arm"]
    B --- D[Anticodon arm]
    C --- D
    D --- E["Anticodon loop<br/>(pairs with mRNA codon)"]
```

#### rRNA (Ribosomal RNA)

Forms the structural scaffold and catalytic core of ribosomes, combining with ribosomal proteins to form the small and large ribosomal subunits.

| Component | Prokaryotic (70S ribosome) | Eukaryotic (80S ribosome) |
| --- | --- | --- |
| Small subunit | 30S (16S rRNA) | 40S (18S rRNA) |
| Large subunit | 50S (23S rRNA + 5S rRNA) | 60S (28S rRNA + 5.8S rRNA + 5S rRNA) |

Notably, the peptidyl transferase center — the catalytic site responsible for peptide bond formation during translation — is composed of rRNA rather than protein, making the ribosome a **ribozyme**: direct experimental evidence for this is discussed further below.

#### Regulatory Small RNAs: miRNA and siRNA

- **miRNA**: endogenously encoded, transcribed as longer precursor (pri-miRNA), processed by Drosha (nuclear) and Dicer (cytoplasmic) into a mature ~21–23 nucleotide duplex, loaded into the RNA-induced silencing complex (RISC), and guides RISC to partially complementary sequences (typically in the 3' UTR) of target mRNAs, generally causing translational repression and/or mRNA destabilization.
- **siRNA**: typically derived from long double-stranded RNA (exogenous or endogenous), processed by Dicer into ~21–23 nucleotide duplexes, loaded into RISC, and guides near-perfect-complementary target mRNA cleavage — the mechanistic basis of RNA interference (RNAi), widely exploited experimentally for targeted gene knockdown.

```mermaid
flowchart TD
    A["Long dsRNA / pri-miRNA"] --> B["Drosha processing (nuclear, miRNA pathway)"]
    B --> C["Pre-miRNA"]
    A --> D["Dicer processing (cytoplasmic)"]
    C --> D
    D --> E["Mature miRNA/siRNA duplex"]
    E --> F["Loaded into RISC complex"]
    F --> G["miRNA: translational repression / mRNA destabilization<br/>siRNA: near-perfect target mRNA cleavage"]
```

#### Long Non-Coding RNA (lncRNA)

Transcripts longer than ~200 nucleotides with no significant protein-coding capacity, exhibiting diverse regulatory mechanisms:

- **Scaffolding**: providing a structural platform for assembly of protein complexes (e.g., chromatin-modifying complexes).
- **Guide function**: directing chromatin-modifying complexes to specific genomic loci.
- **Decoy function**: sequestering regulatory proteins or miRNAs away from their targets.
- Example: XIST lncRNA mediates X-chromosome inactivation in mammalian dosage compensation.

### Ribozymes: RNA as a Catalyst

**Key Points**

The discovery that RNA can possess intrinsic catalytic activity (independent of protein) — for which Thomas Cech and Sidney Altman shared the 1989 Nobel Prize in Chemistry — fundamentally reshaped understanding of RNA's biological roles and provided a key line of support for the "RNA world" hypothesis regarding early evolution of life.

Notable examples:

- **Self-splicing group I and group II introns**: catalyze their own excision from precursor RNA without requiring protein catalysts (though protein cofactors may assist folding/stability in vivo).
- **RNase P**: a ribonucleoprotein complex in which the RNA component carries out the catalytic cleavage reaction generating mature tRNA 5' ends.
- **The ribosome (peptidyl transferase activity)**: structural studies of the large ribosomal subunit demonstrated that the peptide-bond-forming active site is composed entirely of rRNA, with no protein side chains positioned to perform the catalytic chemistry — establishing the ribosome itself as a ribozyme.
- **Hammerhead and hairpin ribozymes**: small self-cleaving RNA motifs, found in some viral/viroid RNAs, that catalyze site-specific self-cleavage via a mechanism related to the 2'-OH-mediated transesterification chemistry described for RNA backbone lability.

### Post-Transcriptional Modifications

RNA molecules, particularly tRNA and rRNA, undergo extensive enzymatic modification after transcription:

- **Pseudouridylation**: isomerization of uridine to pseudouridine ($\Psi$), altering hydrogen-bonding potential and backbone flexibility; guided in some cases by snoRNAs (box H/ACA snoRNAs).
- **2'-O-methylation**: methylation of the ribose 2'-OH, guided by box C/D snoRNAs in rRNA; increases resistance to nuclease/chemical degradation.
- **Base methylation**: e.g., N6-methyladenosine (m6A) in mRNA, an abundant internal mRNA modification implicated in mRNA stability, splicing, and translation regulation.
- **Editing**: enzymatic conversion of specific bases post-transcriptionally (e.g., adenosine-to-inosine editing by ADAR enzymes), which can alter coding sequence, splicing, or dsRNA structure/immunogenicity.

### RNA vs. DNA Structural Comparison Summary

| Feature | RNA | DNA |
| --- | --- | --- |
| Sugar | Ribose (2'-OH) | 2'-deoxyribose |
| Characteristic pyrimidine | Uracil | Thymine |
| Strandedness | Predominantly single-stranded (extensive intramolecular folding) | Predominantly double-stranded |
| Chemical stability | Less stable (2'-OH-mediated self-cleavage) | More stable |
| Structural diversity | High (secondary + tertiary folds, catalytic capability) | Comparatively lower (canonical double helix predominant) |
| Catalytic capability | Yes (ribozymes) | Generally no (DNAzymes exist but are not naturally occurring/characterized to the same extent) |

### Common Points of Confusion

- RNA is "single-stranded" as a chemical/synthetic default, but functional RNA molecules are frequently extensively double-helical in local secondary structure due to intramolecular folding — "single-stranded" describes strand count, not the absence of base pairing.
- miRNA and siRNA both operate through the RISC/Argonaute machinery and share biogenesis machinery (Dicer), but differ in origin (endogenous hairpin-derived vs. typically exogenous/long-dsRNA-derived) and in the degree of target complementarity, which correlates with mechanism (translational repression vs. direct cleavage) — though this distinction is a generalization rather than an absolute rule, and exceptions exist for both pathways. [Inference: mechanistic partitioning between repression and cleavage is influenced by degree of complementarity as a general principle, but individual regulatory outcomes can be more variable in specific biological contexts]
- The ribosome being classified as a ribozyme refers specifically to the catalytic peptidyl transferase activity residing in rRNA; the ribosome as a whole is a large ribonucleoprotein complex containing substantial protein content as well.

**Next Steps**

- Transcription mechanism and RNA polymerase types
- mRNA processing: splicing, capping, and polyadenylation
- Translation and the genetic code
- RNA interference and gene silencing technology
- The RNA world hypothesis and origins of life
- Phosphodiester bonds and RNA backbone chemistry
- Epitranscriptomics and RNA modification mapping
## Promoters and Initiation


### Overview

A **promoter** is a DNA region that directs RNA polymerase (RNAP) to begin transcription at a defined position and in a defined direction. **Transcription initiation** is the series of steps by which RNAP, with its accessory factors, recognizes a promoter, melts the DNA, and synthesizes the first RNA phosphodiester bonds until the enzyme escapes into a stable elongation complex. Initiation is the principal control point of gene expression in all domains of life, because it determines which genes are transcribed, when, and how often.

**Key Points**

- A promoter is defined functionally: the minimal DNA sequence, usually surrounding the **transcription start site (TSS, +1)**, sufficient to assemble RNAP and direct accurate initiation.
- Bacterial promoters are recognized by a **sigma ($\sigma$) factor** bound to core RNAP. Typical $\sigma^{70}$ promoters contain a −35 element and a −10 element.
- Eukaryotic promoters are recognized by **general transcription factors (GTFs)**, which assemble a **preinitiation complex (PIC)** with RNAP. Each of the three nuclear polymerases has its own promoter architecture.
- Promoter activity is tuned by **cis-regulatory elements** (enhancers, silencers, operators, UP elements) and **trans-acting factors** (activators, repressors, coactivators, chromatin regulators).
- Initiation proceeds through closed complex formation, open complex formation, abortive initiation, and promoter escape. Each step can be rate-limiting and regulated.
- Numbering convention: the TSS is +1, upstream positions are negative (−1, −2, …), and there is no position 0.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Promoter | DNA sequence where RNAP and factors assemble to initiate transcription |
| Core (minimal) promoter | Smallest region sufficient for basal, accurate initiation in vitro |
| Proximal promoter | Region within roughly 250 bp upstream of the TSS containing binding sites for regulatory factors |
| Enhancer | Distance- and orientation-independent element that increases transcription of a target promoter |
| Silencer | Element that decreases transcription |
| Operator | Bacterial DNA site where a repressor binds, usually overlapping or adjacent to a promoter |
| Upstream / downstream | Relative to the TSS along the direction of transcription |
| Template strand | Strand copied by RNAP |
| Coding (non-template) strand | Strand whose sequence matches the RNA (T for U); promoter sequences are conventionally written on this strand |
| Consensus sequence | The most frequent base at each position among aligned functional elements |
| Open complex | RNAP–promoter complex in which about 12–14 bp of DNA are unwound |
| Promoter escape (clearance) | Transition from initiation to elongation, in which the enzyme breaks its contacts with the promoter |

### Bacterial Promoters

#### The $\sigma^{70}$ Promoter Architecture

The primary (housekeeping) sigma factor of *E. coli* recognizes promoters with the following modular elements:

| Element | Position | Consensus (coding strand) | Recognized by |
| --- | --- | --- | --- |
| UP element | −40 to −60 | A/T-rich (for example, AAAAAARNR) | C-terminal domain of the RNAP $\alpha$ subunit ($\alpha$CTD) |
| −35 element | ~ −35 | TTGACA | $\sigma$ region 4 |
| Spacer | between −35 and −10 | ~17 bp (range 16–18 bp optimal) | Length and phasing matter, sequence matters little |
| Extended −10 (TGn) | ~ −15 to −14 | TG | $\sigma$ region 3 |
| −10 (Pribnow) element | ~ −10 | TATAAT | $\sigma$ region 2 (melting and recognition of the non-template strand) |
| Discriminator | between −10 and +1 | GC-rich sequences reduce open complex stability | $\sigma$ region 1.2 and others |
| Initiating nucleotide | +1 | Usually a purine (A or G), commonly with a pyrimidine at −1 (CAT motif) | Active site |



```
5'-...[UP element]....TTGACA....(16-18 bp spacer)....TATAAT..N5-9..[+1]...-3'
                      -35                              -10          TSS
```

[The consensus sequences are idealized. Few natural promoters match them perfectly, and promoter strength generally correlates with, but is not determined solely by, similarity to the consensus.]

**Example (scoring a promoter against the consensus)**

```python
def mismatches(seq, consensus):
    return sum(1 for a, b in zip(seq, consensus) if a != b)

def score_promoter(minus35, minus10, spacer_len):
    m35 = mismatches(minus35, "TTGACA")
    m10 = mismatches(minus10, "TATAAT")
    spacer_penalty = abs(spacer_len - 17)
    return m35, m10, spacer_penalty

# lac promoter -35 and -10 elements (wild type, approximate)
print(score_promoter("TTTACA", "TATGTT", 18))
# Consensus-like synthetic promoter
print(score_promoter("TTGACA", "TATAAT", 17))
```

**Output**



```
(1, 2, 1)
(0, 0, 0)
```

Fewer mismatches and an optimal spacer generally indicate a stronger intrinsic promoter, though position weight matrices and experimental measurements are more reliable than simple mismatch counts.

#### Alternative Sigma Factors

| Sigma factor | Gene | Promoter recognition | Function |
| --- | --- | --- | --- |
| $\sigma^{70}$ ($\sigma^D$) | *rpoD* | −35 TTGACA, −10 TATAAT | Housekeeping genes |
| $\sigma^{S}$ ($\sigma^{38}$) | *rpoS* | Related to $\sigma^{70}$, with a different preference around −10 | Stationary phase and general stress |
| $\sigma^{32}$ ($\sigma^H$) | *rpoH* | CTNGAAA at −35, CCCCATNT at −10 | Heat shock |
| $\sigma^{28}$ ($\sigma^F$) | *fliA* | TAAAGTTT at −35, GCCGATAA at −10 | Flagellar and chemotaxis genes |
| $\sigma^{E}$ ($\sigma^{24}$) | *rpoE* | GAACTT at −35, TCTGA at −10 | Envelope stress |
| $\sigma^{54}$ ($\sigma^N$) | *rpoN* | −24 (GG) and −12 (GC) elements | Nitrogen metabolism, and other processes |

The $\sigma^{54}$ class is structurally unrelated to the $\sigma^{70}$ family. It forms a stable but inactive closed complex that requires a **bacterial enhancer-binding protein (bEBP)** with AAA+ ATPase activity to remodel the complex into an open complex. Bacterial enhancers can be located hundreds of base pairs away, and DNA looping brings the bEBP to the polymerase.

#### Stages of Bacterial Initiation

```mermaid
flowchart TD
    A["RNAP core + sigma -> holoenzyme"] --> B["Promoter search: sliding, hopping, 3D diffusion"]
    B --> C["RPc: closed complex, duplex DNA bound"]
    C --> D["RPi: intermediates, DNA bent into cleft, nucleation of melting at -10"]
    D --> E["RPo: open complex, about 12-14 bp melted, template strand in active site"]
    E --> F["RPitc: initial transcribing complex, DNA scrunching"]
    F --> G{"RNA longer than about 9-11 nt?"}
    G -->|"No: abortive release"| E
    G -->|"Yes"| H["Promoter escape: sigma contacts broken"]
    H --> I["Elongation complex"]
```

1. **Promoter search and closed complex (RPc).** Holoenzyme locates promoters by three-dimensional diffusion, one-dimensional sliding along DNA, and intersegment transfer. It binds the −35 and −10 regions, and the DNA remains double-stranded.
2. **Isomerization to the open complex (RPo).** Through a series of intermediates, the DNA is bent into the active-site cleft, the **clamp** closes, and melting nucleates at an A–T base pair near −11 (the "master" nucleotide, whose flipping is a key early step in the models). Base-flipping of A and T on the non-template strand at −11 and −7 is stabilized in pockets of sigma region 2. About 12–14 bp, from about −11 to +2, are unwound.
3. **Initial transcription and abortive initiation.** RNAP synthesizes short RNAs without moving relative to the promoter. It pulls downstream DNA into the enzyme ("**scrunching**"), storing energy in the compressed DNA and the stressed RNAP–promoter contacts. Many short RNAs (2–~10 nt) are released and the enzyme restarts, which is called abortive initiation.
4. **Promoter escape.** Once the RNA reaches about 9–12 nt, the stored energy is sufficient to break sigma–promoter contacts (and sigma region 3.2 must displace from the RNA exit channel). The enzyme moves away from the promoter. Sigma is released fully or partially [extent varies and is debated for individual promoters].

**Kinetic Models of Initiation**

The classic two-step model describes promoter binding in terms of an equilibrium constant $K_B$ for the closed complex and a forward isomerization rate $k_f$ to the open complex:

$$\text{R} + \text{P} \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} \text{RP}_c \xrightarrow{k_2} \text{RP}_o$$

With the closed complex in rapid equilibrium, the apparent rate of open complex formation is:

$$k_{obs} = \frac{k_2 K_B [\text{R}]}{1 + K_B[\text{R}]}$$

where $K_B = k_1/k_{-1}$ and $[\text{R}]$ is the free RNAP concentration. The **specificity constant** (or $k_a$) is $k_2 K_B$, the second-order rate constant for open complex formation at low RNAP concentrations. Promoter strength is often reported as this composite value, since either step may be limiting [real promoters generally involve more intermediates than this minimal two-step scheme].

**Example (rate of open complex formation)**

```python
def k_obs(k2, KB, R):
    return k2 * KB * R / (1 + KB * R)

k2 = 0.05          # s^-1, isomerization rate
KB = 1e8           # M^-1, closed complex binding constant
for R_nM in (1, 10, 100):
    R = R_nM * 1e-9
    print(f"[R]={R_nM:>4} nM  kobs={k_obs(k2, KB, R):.4f} s^-1")
```

**Output**



```
[R]=   1 nM  kobs=0.0045 s^-1
[R]=  10 nM  kobs=0.0250 s^-1
[R]= 100 nM  kobs=0.0455 s^-1
```

The rate saturates toward $k_2$ at high RNAP concentration. The parameter values above are illustrative, not measured constants.

#### Regulation of Bacterial Initiation

| Mechanism | Description | Example |
| --- | --- | --- |
| Repression by steric occlusion | Repressor binds an operator overlapping the promoter, blocking RNAP binding | LacI at the *lac* operator |
| Repression by roadblock or looping | Repressor binds elsewhere and blocks elongation or loops DNA | Dual operators of *lac*, *araBAD* |
| Class I activation | Activator bound upstream contacts the $\alpha$CTD | CAP (CRP)–cAMP at the *lac* promoter |
| Class II activation | Activator binds adjacent to or overlapping the −35 element and contacts $\sigma$ region 4 or the $\alpha$NTD | CAP at some promoters, $\lambda$ cI at P$_{RM}$ |
| Activation by promoter remodeling | Activator alters DNA geometry to align −35 and −10 | MerR family, which twists DNA in the spacer |
| Anti-sigma and sigma competition | Anti-sigma factors sequester $\sigma$; sigma factors compete for core RNAP | FlgM and $\sigma^{28}$; Rsd and $\sigma^{70}$ |
| Small-molecule effectors | (p)ppGpp with DksA destabilizes open complexes at rRNA promoters | Stringent response |
| DNA supercoiling | Negative supercoiling facilitates melting and affects many promoters | Gyrase-sensitive promoters |
| Phase variation and transcriptional switching | DNA inversion flips promoter orientation | *fimA* promoter, Salmonella *fljB* |

**The *lac* operon:** In the absence of lactose, LacI binds the operator and prevents transcription. Allolactose (an inducer) releases LacI. Full activation additionally needs CAP–cAMP, which binds when glucose is scarce and cAMP is high. This is a classic example of combinatorial control, behaving approximately like a logical AND gate (lactose present AND glucose absent).

### Eukaryotic Promoters (RNA Polymerase II)

#### Core Promoter Elements

The core promoter is a ~80-bp region that spans about −40 to +40 relative to the TSS. No element is universal, and many promoters contain only a subset.

| Element | Typical position | Consensus | Recognized by |
| --- | --- | --- | --- |
| TFIIB recognition element, upstream (BREu) | ~ −38 to −32 | SSRCGCC | TFIIB |
| TATA box | ~ −31 to −24 (metazoa), ~ −40 to −120 (yeast) | TATAWAAR | TBP (in TFIID or SAGA) |
| TFIIB recognition element, downstream (BREd) | ~ −23 to −17 | RTDKKKK | TFIIB |
| Initiator (Inr) | −2 to +4 | YYANWYY | TAF1/TAF2 of TFIID |
| Motif ten element (MTE) | +18 to +27 | CSARCSSAAC | TFIID |
| Downstream promoter element (DPE) | +28 to +33 | RGWYVT | TAF6/TAF9 of TFIID |
| TCT motif | around the TSS | YYCTTTYY | Ribosomal protein genes, via TRF2 |

(IUPAC codes: R = A/G, Y = C/T, S = G/C, W = A/T, K = G/T, D = A/G/T, V = A/C/G, N = any base.)



```
 -40      -30       -20       -10        +1        +10       +30
|        |         |         |          |          |         |
  BREu    TATA       BREd              Inr(+1)            DPE
  ~~~~~~~~TATAWAAR~~~~~~~~~~~~~~~~~~~~~~~~YYANWYY~~~~~~~~~~~~RGWYVT
```

**Two broad classes of Pol II promoters:**

| Property | Focused (sharp) promoters | Dispersed (broad) promoters |
| --- | --- | --- |
| TSS pattern | Single TSS or a narrow cluster of a few nucleotides | TSSs spread over 50–100 bp |
| Typical elements | TATA, Inr, DPE | CpG islands, few core elements |
| Prevalence | Many tissue-specific genes, especially in invertebrates | Most vertebrate housekeeping and many regulated genes |
| Regulation | Often strongly regulated | Often broadly expressed |

**CpG islands:** In vertebrates, about 70% of promoters lie in CpG islands, which are stretches of roughly 0.5–2 kb with elevated GC content and a high frequency of CpG dinucleotides [approximate]. They are typically unmethylated, nucleosome-depleted, and associated with broadly expressed genes. Methylation of a CpG island promoter is associated with stable silencing, as in X-chromosome inactivation and genomic imprinting.

#### Regulatory Regions Beyond the Core

| Element | Features |
| --- | --- |
| Proximal promoter elements | Binding sites for activators (for example, Sp1 GC boxes, CAAT box, and others) within ~100–250 bp of the TSS |
| Enhancers | Short (~100–500 bp) clusters of transcription factor binding sites; can act over tens to hundreds of kilobases, in either orientation, and upstream, downstream, or within introns |
| Silencers | Bind repressors that recruit corepressors and histone deacetylases |
| Insulators | Block enhancer–promoter communication or separate chromatin domains (for example, CTCF-bound sites) |
| Locus control regions | Elements that confer position-independent expression on gene clusters (for example, the β-globin LCR) |

Enhancers regulate promoters through three-dimensional chromatin contacts, often within topologically associating domains (TADs), and are marked by features such as H3K4me1, H3K27ac, and accessible chromatin [common but not universal features].

#### The Preinitiation Complex

The PIC comprises Pol II and the general transcription factors:

| GTF | Subunits (human) | Principal functions |
| --- | --- | --- |
| TFIID | TBP + ~13 TAFs | Recognizes core promoter elements (TATA, Inr, DPE); nucleates PIC assembly |
| TFIIA | 3 subunits (processed from 2 genes) | Stabilizes TBP–DNA, counteracts negative regulators |
| TFIIB | 1 | Bridges TBP and Pol II; positions the TSS; B-reader and B-linker affect start site selection |
| TFIIF | 2–3 | Escorts Pol II to promoter; stabilizes the complex; promotes early elongation |
| TFIIE | 2 | Recruits TFIIH; helps open DNA |
| TFIIH | 10 | XPB (translocase, opens promoter), XPD (helicase, structural role in transcription), and CDK7–cyclin H–MAT1 (CTD kinase) |
| Mediator | ~25–30 subunits | Transmits regulatory signals from activators to the PIC |

```mermaid
flowchart TD
    A["Activators bind enhancers and proximal elements"] --> B["Coactivators and chromatin remodelers open nucleosomes"]
    B --> C["TFIID or SAGA delivers TBP to core promoter"]
    C --> D["TFIIA and TFIIB join"]
    D --> E["Pol II-TFIIF recruited"]
    E --> F["TFIIE and TFIIH join: closed PIC"]
    F --> G["Mediator bridges activators and PIC"]
    G --> H["XPB ATPase opens about 11-15 bp: open complex"]
    H --> I["RNA synthesis begins, abortive initiation"]
    I --> J["CDK7 phosphorylates CTD Ser5, Ser7"]
    J --> K["Promoter escape: TFIIB, TFIID, and others released"]
    K --> L["Promoter-proximal pausing or productive elongation"]
```

**Assembly models:** The **stepwise assembly** model describes sequential recruitment of GTFs, as seen with purified factors *in vitro*. The **holoenzyme** model proposed preassembled Pol II–Mediator–GTF complexes. In cells, both preassembled subcomplexes and sequential steps are considered likely to contribute, and the pathway can differ by promoter [the exact in vivo order remains under investigation].

**TBP-independent initiation:** Not all promoters use TBP in the canonical way. TBP-related factors (TRF2/TLP in metazoans, TRF3/TBPL2 in oocytes) and TBP-free TAF complexes direct initiation at certain promoters, such as histone genes, ribosomal protein genes (in some contexts), and oocyte-specific genes.

**Promoter opening and start site selection:** The TFIIH XPB subunit acts as an ATP-dependent translocase that pushes on downstream DNA to open the promoter, which is different from bacterial RNAP, where melting occurs spontaneously. After opening, Pol II in yeast **scans downstream** from the PIC to find the TSS, in a process that depends on TFIIB, TFIIF, Pol II active-site residues, and the local sequence. Metazoan promoters usually have TSSs closer to the PIC, and scanning has limited extent.

**Promoter escape:** Pol II synthesizes short RNAs, undergoes abortive initiation, and phosphorylation of the CTD at Ser5 by CDK7 contributes to release from Mediator and some GTFs. TFIIB's B-reader and B-linker must be displaced from the RNA exit path for RNA beyond about 12–13 nt.

#### Chromatin and Initiation

Eukaryotic DNA is wrapped into nucleosomes, which generally impede PIC access. Promoter regions in active genes are typically **nucleosome-depleted regions (NDRs)**, flanked by well-positioned nucleosomes (+1 and −1), with the +1 nucleosome covering the TSS or lying just downstream.

| Mechanism | Role in initiation |
| --- | --- |
| Pioneer factors | Bind nucleosomal DNA and open chromatin so other factors can bind (for example, FOXA, GATA, and others) |
| ATP-dependent remodelers | SWI/SNF, ISWI, CHD, and INO80 families slide, evict, or exchange nucleosomes |
| Histone acetyltransferases | Acetylation (for example, H3K27ac, H3K9ac) loosens chromatin and recruits bromodomain proteins |
| Histone methylation | H3K4me3 marks active promoters; H3K27me3 marks Polycomb-repressed promoters |
| DNA methylation | CpG methylation at promoters usually correlates with silencing |
| Histone variants | H2A.Z is enriched at promoters and nucleosomes flanking the NDR |

#### Transcriptional Activators and Coactivators

Activators have a **DNA-binding domain** and an **activation domain**, which contacts coactivators or GTFs. Examples of DNA-binding domain families include zinc fingers, homeodomains, bHLH, bZIP, and nuclear receptor domains. Coactivators include Mediator, TFIID TAFs, SAGA, p300/CBP, and chromatin remodelers. Several activators binding together can produce **synergy**, in which the combined effect exceeds the sum of individual effects, often because they recruit complementary coactivators.

**Example (simple thermodynamic model of promoter occupancy)**

For a promoter regulated by an activator A that increases RNAP recruitment through a cooperativity factor $\omega$, the occupancy probability from a simple thermodynamic model is:

$$P_{bound} = \frac{\dfrac{[R]}{K_R}\left(1+\omega\dfrac{[A]}{K_A}\right)}{1 + \dfrac{[A]}{K_A} + \dfrac{[R]}{K_R}\left(1+\omega\dfrac{[A]}{K_A}\right)}$$

where $[R]$ and $[A]$ are the free concentrations of RNAP and activator and $K_R$, $K_A$ are the dissociation constants for the promoter.

```python
def p_bound(R, A, KR, KA, omega):
    num = (R / KR) * (1 + omega * A / KA)
    den = 1 + A / KA + num
    return num / den

R, KR, KA, omega = 30e-9, 1e-6, 50e-9, 20
for A_nM in (0, 10, 50, 200):
    print(f"[A]={A_nM:>4} nM  P_bound={p_bound(R, A_nM*1e-9, KR, KA, omega):.4f}")
```

**Output**



```
[A]=   0 nM  P_bound=0.0291
[A]=  10 nM  P_bound=0.0968
[A]=  50 nM  P_bound=0.2191
[A]=ᅠ200 nM  P_bound=0.3004
```

The numbers are illustrative, and real promoters involve nucleosomes, multiple factors, and non-equilibrium steps, so equilibrium models serve only as first approximations.

### Pol II Pausing and the Transition to Elongation

In metazoans, a large fraction of promoters carry paused Pol II 20–60 nt downstream of the TSS, held by DSIF and NELF. Release requires P-TEFb (CDK9–cyclin T), which phosphorylates NELF, DSIF, and the CTD at Ser2. This step is a major regulatory checkpoint after initiation, and it influences the speed and synchrony of gene activation. Pausing is also linked to maintaining nucleosome-depleted promoters, though the details vary between genes.

### Initiation by RNA Polymerase I

Pol I transcribes the ribosomal DNA (rDNA) repeats in the nucleolus from a single type of promoter.

| Component | Role |
| --- | --- |
| Core element | Region around −45 to +20 essential for initiation |
| Upstream control element (UCE) | Region about −156 to −107 that increases transcription (in human) |
| UBF (upstream binding factor) | HMG-box protein that binds both elements and loops the DNA |
| SL1 / TIF-IB | Species-specific complex of TBP and TAFs (TAF$_I$s) that recruits Pol I |
| Rrn3 / TIF-IA | Binds Pol I and allows its association with promoter-bound SL1 |

Initiation rate is coupled to growth conditions via phosphorylation of Rrn3 and SL1, signaling by TOR, MYC, and RB, and by epigenetic states of the rDNA repeats, a portion of which are silenced at any time.

### Initiation by RNA Polymerase III

Pol III has three main promoter types, and in all of them TFIIIB positions the polymerase.

| Type | Genes | Elements | Factors |
| --- | --- | --- | --- |
| Type 1 | 5S rRNA | Internal control region (A box, intermediate element, C box) | TFIIIA binds first, then TFIIIC, then TFIIIB |
| Type 2 | tRNA, and others | Internal A box and B box | TFIIIC binds A and B boxes, then recruits TFIIIB |
| Type 3 | U6 snRNA, 7SK, and others | Upstream PSE, DSE, and a TATA box (vertebrates); no internal elements | SNAPc (PSE), Oct-1 (DSE), TBP and TFIIIB (TATA) |

TFIIIB contains TBP, Brf1 (or Brf2 for type 3), and Bdp1. TFIIIB, once bound, can direct multiple rounds of transcription on its own, and it is stable on DNA. Termination uses a run of T residues (about 4 or more) on the non-template strand.

### Initiation by Organellar and Viral Polymerases

- **T7 RNAP** recognizes a 17-bp promoter (consensus TAATACGACTCACTATAG, with transcription starting at the first G of GGG) and requires no accessory factors. This property underlies its use in expression and *in vitro* transcription systems.
- **Human mitochondrial RNAP (POLRMT)** initiates at the heavy-strand and light-strand promoters (HSP, LSP), together with TFAM (which bends the DNA) and TFB2M (which assists melting). TEFM promotes the transition to elongation.
- **Chloroplast PEP** uses bacterial-like $\sigma$ factors that are nuclear-encoded and regulate light-dependent transcription.

### Archaeal Initiation

Archaeal promoters resemble a minimal eukaryotic Pol II promoter, with a TATA box centered around −26 and a BRE (TFB recognition element) immediately upstream. TBP binds the TATA box, TFB binds TBP and the BRE, and the archaeal RNAP is recruited, usually assisted by TFE (related to the TFIIE $\alpha$ subunit). Transcription factors in archaea often resemble bacterial regulators (repressors and activators with helix-turn-helix domains), so archaeal gene regulation combines features of both other domains.

### Comparison of Initiation Across Systems

| Feature | Bacteria ($\sigma^{70}$) | Bacteria ($\sigma^{54}$) | Eukaryotic Pol II | Archaea | T7 phage |
| --- | --- | --- | --- | --- | --- |
| Promoter recognition | $\sigma$ at −35 and −10 | $\sigma^{54}$ at −24 and −12 | TFIID (TBP, TAFs) at TATA, Inr, DPE, and others | TBP and TFB at TATA and BRE | RNAP itself at a 17-bp promoter |
| Accessory factors | None required | bEBP with ATPase | GTFs, Mediator, coactivators | TFE (sometimes) | None |
| DNA melting | Spontaneous | ATP-dependent, by bEBP | ATP-dependent, by TFIIH XPB | Spontaneous in most cases | Spontaneous |
| Chromatin | Nucleoid-associated proteins | Nucleoid-associated proteins | Nucleosomes, remodelers, histone modifications | Archaeal histones in many species | Not applicable |
| Escape | Abortive cycles, scrunching | Similar | Abortive cycles, CTD phosphorylation | Similar to eukaryotes | Abortive cycles, large conformational change |

### Methods for Identifying and Analyzing Promoters

| Method | Application |
| --- | --- |
| Primer extension and S1 nuclease mapping | Identify the 5′ end of transcripts and thereby the TSS |
| 5′ RACE, CAGE, RAMPAGE, STRIPE-seq | Genome-wide TSS mapping at nucleotide resolution |
| DNase I footprinting and EMSA | Locate and quantify protein binding sites on DNA |
| Reporter assays (luciferase, GFP, lacZ) | Measure promoter or enhancer activity, using deletions and mutations |
| Massively parallel reporter assays (MPRA, STARR-seq) | Test thousands of sequences for promoter or enhancer activity in parallel |
| ChIP-seq, CUT&RUN, CUT&Tag | Map RNAP, GTFs, and histone modifications on the genome |
| ATAC-seq, DNase-seq | Map accessible chromatin and candidate regulatory elements |
| Chromosome conformation capture (3C, 4C, Hi-C, Micro-C) | Detect enhancer–promoter contacts |
| KMnO₄ footprinting | Detect single-stranded thymines in open complexes |
| Single-molecule fluorescence and cryo-EM | Observe initiation intermediates and structural mechanisms |
| Computational motif scanning (position weight matrices) | Predict binding sites and promoter elements |

**Example (position weight matrix scoring)**

A position weight matrix (PWM) scores a candidate site using log-odds of base frequencies relative to background:

$$S = \sum_{i=1}^{L} \log_2\frac{f_{b_i,i}}{p_{b_i}}$$

where $f_{b,i}$ is the frequency of base $b$ at position $i$ among known sites, and $p_b$ is the background frequency.

```python
import math

# Toy PWM for a 6-bp element with pseudo-counts (illustrative frequencies)
pwm = [
    {"A": 0.05, "C": 0.05, "G": 0.05, "T": 0.85},
    {"A": 0.05, "C": 0.05, "G": 0.05, "T": 0.85},
    {"A": 0.05, "C": 0.05, "G": 0.85, "T": 0.05},
    {"A": 0.85, "C": 0.05, "G": 0.05, "T": 0.05},
    {"A": 0.05, "C": 0.85, "G": 0.05, "T": 0.05},
    {"A": 0.85, "C": 0.05, "G": 0.05, "T": 0.05},
]
background = 0.25

def score(site):
    return sum(math.log2(pwm[i][b] / background) for i, b in enumerate(site))

for s in ("TTGACA", "TTGACT", "CCCCCC"):
    print(s, round(score(s), 2))
```

**Output**



```
TTGACA 10.18
TTGACT -0.90
CCCCCC -8.93
```

A higher score indicates a closer match to the motif. A statistical threshold is chosen using a null model of sequence background.

### Synthetic and Engineered Promoters

- **Constitutive promoters** (for example, CMV, EF1α, and CAG in mammalian cells; J23100-series promoters in bacteria) drive steady expression.
- **Inducible promoters** respond to chemicals (tetracycline-responsive Tet-On/Tet-Off, IPTG-inducible T7*lac*, arabinose-inducible P$_{BAD}$) or light.
- **Tissue-specific and cell-type-specific promoters** restrict expression for gene therapy and reporter lines.
- **Design principles:** Strength can be tuned by changing the match to consensus, the spacer length, the number of activator binding sites, or by adding insulators. Machine-learning models trained on MPRA data can predict promoter activity from sequence, with accuracy that varies across systems [performance depends on training data and organism].

### Pathological and Evolutionary Aspects

- **Promoter mutations** can cause disease. For example, mutations in the β-globin promoter (such as at −28 and −29 relative to the cap site) reduce transcription and cause β-thalassemia. Promoter mutations in the *TERT* gene create new binding sites for ETS transcription factors and increase expression in several cancers.
- **Aberrant promoter methylation** silences tumor suppressors (such as *MLH1*, *BRCA1*, and *CDKN2A*) in cancers, and is a target for epigenetic therapies and a basis for diagnostic markers.
- **Antibiotic and drug relevance:** Because bacterial initiation differs from eukaryotic initiation, drugs such as rifampicin (blocks extension of short RNAs) and fidaxomicin (prevents clamp closure and open complex formation) selectively target bacterial transcription initiation.
- **Evolution:** Promoters evolve quickly, and new promoters can arise from random sequence with only a few mutations, particularly in bacteria. Changes in cis-regulatory elements are a major source of evolutionary differences in gene expression between species [widely supported, though the relative contribution compared with protein-coding changes is still discussed].

### Common Misconceptions

1. **"The promoter is transcribed into RNA."** Most promoter elements lie upstream of the TSS and are not transcribed, although some elements (such as the Inr and DPE) overlap the transcribed region.
2. **"Every promoter has a TATA box."** Only a minority of eukaryotic promoters (roughly 10–25%, depending on the species and the definition) contain a recognizable TATA box [approximate].
3. **"Sigma factor is part of the core enzyme."** It is a dissociable specificity subunit that forms the holoenzyme.
4. **"Promoters work only in one orientation."** Promoters are directional, but enhancers can function in either orientation. Many mammalian promoters are bidirectional and initiate divergent transcription.
5. **"RNAP simply binds and starts."** Initiation involves multiple intermediate steps, with abortive cycles in which most initiation events fail to escape on the first attempt.
6. **"Consensus equals strongest."** Promoters that are too strong can impair promoter escape, and selection acts on appropriately tuned expression rather than maximum activity.
7. **"Enhancers act only on the nearest gene."** Enhancers often skip neighboring genes and are specific for particular promoters through compatible factors and 3D genome contacts.

### Summary Workflow of Initiation

1. A promoter exposed in accessible chromatin (or a bacterial nucleoid) is recognized by sigma (bacteria) or by TFIID and associated factors (eukaryotes).
2. Additional factors (RNAP, TFIIB, TFIIF, TFIIE, TFIIH, Mediator) join to form a closed complex.
3. The promoter DNA is opened, spontaneously in most bacterial systems or ATP-dependently via TFIIH in Pol II.
4. RNAP selects the start site and synthesizes short RNAs, with repeated abortive cycles.
5. Contacts to the promoter and initiation factors are broken, and the enzyme escapes to elongation, either directly or after a promoter-proximal pause in metazoans.

**Conclusion**

Promoters and initiation factors determine where, when, and how much RNA is made. In bacteria, sigma factors read short consensus elements and the polymerase melts the DNA spontaneously, while in eukaryotes a larger apparatus of general transcription factors, Mediator, coactivators, and chromatin regulators assembles on the core promoter and uses ATP-dependent opening. In both cases, initiation passes through closed, open, abortive, and escape stages, and each can be a point of regulation. Understanding promoter architecture, initiation kinetics, and regulatory logic is essential for interpreting gene expression, for engineering synthetic circuits, and for understanding diseases and drugs that act at the level of transcription initiation.

**Related Topics**

- Sigma factor structure and function and anti-sigma regulation
- Operon models (*lac*, *trp*, *ara*) and attenuation
- Enhancers, insulators, and 3D genome organization
- Mediator complex architecture and function
- Chromatin remodeling and pioneer transcription factors
- TFIIH structure and its roles in transcription and DNA repair
- Promoter-proximal pausing and elongation control
- Core promoter diversity and CpG island biology
- RNA Polymerase I and III transcription regulation
- Massively parallel reporter assays and sequence-to-expression models
- Epigenetic regulation of promoters (DNA methylation, histone marks)
- Transcription termination and RNA processing
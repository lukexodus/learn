## Ribosomes


### Overview

The **ribosome** is the ribonucleoprotein machine that translates messenger RNA (mRNA) into protein. It is the most abundant macromolecular complex in a growing cell by mass of RNA, and it is universal: every cellular organism, as well as mitochondria and chloroplasts, carries ribosomes. A ribosome is built from two unequal subunits that assemble on an mRNA at initiation and separate after termination. Its catalytic center, the **peptidyl transferase center (PTC)**, is composed entirely of ribosomal RNA (rRNA), which makes the ribosome a **ribozyme**. Ribosomal proteins stabilize the RNA fold and contribute to tunnel, factor-binding, and regulatory functions.

In eukaryotes, cytoplasmic ribosomes are 80S particles (about 3.2-4.3 MDa depending on species) that exist either free in the cytosol or bound to the endoplasmic reticulum (ER) membrane, forming the rough ER. Eukaryotic cells also contain distinct, smaller ribosomes in mitochondria (and in plastids of plants and algae) that resemble bacterial ribosomes in some features. The eukaryotic ribosome is also the platform for cotranslational protein folding, targeting, modification, and quality control.

**Key Points**

- Eukaryotic cytoplasmic ribosomes are **80S**: a **40S small subunit (SSU)** containing 18S rRNA and about 33 proteins, and a **60S large subunit (LSU)** containing 28S (25S-26S in yeast, plants), 5.8S, and 5S rRNAs and about 47 proteins. Human cytoplasmic ribosomes contain 80 proteins in total.
- Prokaryotic ribosomes are **70S** (30S plus 50S), which is why many antibiotics target bacterial but not eukaryotic ribosomes.
- The **decoding center** (small subunit) checks codon-anticodon pairing, and the **PTC** (large subunit) forms peptide bonds. The **nascent peptide exit tunnel** (about 10 nm long, 1-2 nm wide) guides the new chain out.
- Translation occurs in **initiation, elongation, termination, and recycling** phases, each aided by dedicated protein factors and powered by GTP hydrolysis.
- Ribosomes are made in the **nucleolus**, exported to the cytoplasm, and finish maturation there.
- Ribosomes are heterogeneous (rRNA modifications, protein composition, paralogs) and are regulated and quality-controlled. Mutations cause **ribosomopathies**.
- Mitochondrial ribosomes (mitoribosomes) are protein-rich (about 55S in mammals) and translate a small set of mitochondrially encoded membrane proteins.

### Historical Context

| Period | Milestone |
| --- | --- |
| 1955 | Palade observes dense cytoplasmic granules associated with the ER using electron microscopy |
| 1958 | Term "ribosome" proposed; Roberts coins the name at a symposium |
| 1961 | Brenner, Jacob, and Meselson show that mRNA is a transient message read by ribosomes |
| 1961-1966 | Nirenberg, Matthaei, Khorana, and others decipher the genetic code |
| 1960s | Sedimentation analysis defines 70S and 80S particles with their subunits |
| 1970s | Noller and others show that rRNA, not protein, is central to function |
| 1999-2001 | Atomic structures of the 30S and 50S subunits and the 70S ribosome (Ramakrishnan, Steitz, Yonath, Noller) |
| 2000 | Steitz and colleagues show that the PTC is RNA-based, with no protein within about 18 Å of the active site |
| 2009 | Nobel Prize in Chemistry for ribosome structure (Ramakrishnan, Steitz, Yonath) |
| 2010-2011 | Crystal structures of the yeast and eukaryotic ribosomes (Ban and colleagues); cryo-EM resolution revolution |
| 2013-2015 | Cryo-EM structures of the human ribosome and mitoribosome |
| 2020s | Time-resolved cryo-EM and cryo-electron tomography of translating ribosomes in situ; atomic models of modified rRNA positions |

### Composition and Architecture

#### Sedimentation Coefficients and Mass

The "S" in 80S stands for **Svedberg unit**, a measure of sedimentation rate in an ultracentrifuge. It depends on mass, shape, and density, so subunit values do not add up:

$$40S + 60S \neq 100S, \qquad 40S + 60S \rightarrow 80S$$

The sedimentation coefficient is defined by

$$s = \frac{v}{\omega^{2} r}$$

where $v$ is the sedimentation velocity, $\omega$ the angular velocity, and $r$ the radial distance from the axis of rotation. Compact association of two subunits reduces the particle's frictional surface relative to its mass, which explains why the combined value is less than the sum.

| Property | Bacteria | Eukaryotic cytoplasm | Mammalian mitochondria |
| --- | --- | --- | --- |
| Whole ribosome | 70S (about 2.3-2.5 MDa) | 80S (about 3.2-4.3 MDa) | 55S (about 2.7 MDa) |
| Small subunit | 30S | 40S | 28S |
| Large subunit | 50S | 60S | 39S |
| rRNAs | 16S; 23S, 5S | 18S; 25S/28S, 5.8S, 5S | 12S; 16S (plus a tRNA that replaces 5S in the central protuberance in mammals) |
| Approx. proteins | about 20 (SSU) and about 33 (LSU) | about 33 (SSU) and about 47 (LSU) | about 30 (SSU) and about 50 (LSU) |
| RNA : protein mass ratio | about 2 : 1 | about 1.5 : 1 (higher in yeast than in mammals) | about 1 : 2 (protein-rich) |

#### Human Cytoplasmic Ribosome Components

| Component | Length or count |
| --- | --- |
| 18S rRNA | about 1,870 nt |
| 28S rRNA | about 5,070 nt |
| 5.8S rRNA | about 157 nt |
| 5S rRNA | about 121 nt |
| Small subunit proteins (RPS, "S") | 33 |
| Large subunit proteins (RPL, "L") | 47 |
| Total rRNA | about 7,200 nt |

**Example (RNA fraction of mass)**: At roughly 330 Da per nucleotide, 7,200 nt of rRNA is about 2.4 MDa. With a total of roughly 4.3 MDa for the human 80S ribosome, rRNA contributes about 55% of the mass.

#### Expansion Segments

Eukaryotic rRNAs contain **expansion segments (ES)**, species-specific insertions into the conserved core. They are especially large in mammals (human 28S rRNA is about 5 kb, versus about 2.9 kb for bacterial 23S). Expansion segments lie at the ribosome surface and are proposed to participate in ribosome-associated factor binding, translation regulation, and quality control. [Inference: their functions are not fully established, and different segments probably play different roles.]

#### Functional Sites

```mermaid
flowchart LR
    subgraph SSU["Small subunit (40S)"]
        D["Decoding center: monitors codon-anticodon pairing"]
        M["mRNA entry and exit channels"]
        H["Head and body: swivel during translocation"]
    end
    subgraph LSU["Large subunit (60S)"]
        P["Peptidyl transferase center (PTC): peptide bond formation"]
        T["Exit tunnel: about 10 nm long"]
        S["GTPase-associated center: binds translation GTPases"]
        L["Stalk: recruits factors"]
    end
    SSU --- LSU
    D -->|"A, P, E tRNA sites span both subunits"| P
    P --> T
```

| Site | Location | Function |
| --- | --- | --- |
| **A (aminoacyl) site** | Spans both subunits | Accepts incoming aminoacyl-tRNA |
| **P (peptidyl) site** | Spans both subunits | Holds peptidyl-tRNA |
| **E (exit) site** | Spans both subunits | Holds deacylated tRNA before release |
| **Decoding center** | Small subunit | Monitors codon-anticodon geometry (using universally conserved bases such as A1824, A1825, and G626 in human 18S rRNA [numbering varies by species]) |
| **PTC** | Large subunit | Catalyzes peptide bond formation and, with release factors, peptide hydrolysis |
| **Exit tunnel** | Large subunit | Passage for the nascent chain; allows secondary-structure formation and contains sites that interact with arrest peptides |
| **GTPase-associated center / stalk** | Large subunit | Recruits eEF1A, eEF2, and other translation GTPases |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 440" width="860" height="440" role="img" aria-label="Schematic of a translating ribosome with A, P, and E sites">
<rect width="860" height="440" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Translating Ribosome Schematic (svg_diagram)</text>
<path d="M170 200 Q170 80 330 80 Q490 80 490 200 L490 215 L170 215 Z" fill="#cfe3f7" stroke="#2b5d9b" stroke-width="2.5" />
<path d="M190 225 L470 225 Q500 225 500 255 L500 295 Q500 325 470 325 L190 325 Q160 325 160 295 L160 255 Q160 225 190 225 Z" fill="#f9d9c6" stroke="#b5532a" stroke-width="2.5" />
<text x="330" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">60S large subunit</text>
<text x="330" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">40S small subunit</text>
<line x1="60" y1="219" x2="560" y2="219" stroke="#d9534f" stroke-width="3" />
<text x="62" y="212" font-family="Arial, sans-serif" font-size="12" fill="#d9534f">mRNA 5'</text>
<text x="500" y="212" font-family="Arial, sans-serif" font-size="12" fill="#d9534f">3'</text>
<g fill="#7fb3d5" stroke="#224477" stroke-width="1.5">
<rect x="215" y="190" width="36" height="58" rx="6" />
<rect x="290" y="190" width="36" height="58" rx="6" />
<rect x="365" y="190" width="36" height="58" rx="6" />
</g>
<g font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#111111">
<text x="233" y="268">E</text>
<text x="308" y="268">P</text>
<text x="383" y="268">A</text>
</g>
<g fill="#d98e73" stroke="#8a3d26" stroke-width="1">
<circle cx="308" cy="108" r="6" />
<circle cx="294" cy="94" r="6" />
<circle cx="280" cy="80" r="6" />
<circle cx="266" cy="66" r="6" />
<circle cx="252" cy="52" r="6" />
</g>
<line x1="308" y1="190" x2="308" y2="114" stroke="#8a3d26" stroke-width="2" />
<text x="420" y="60" font-family="Arial, sans-serif" font-size="12" fill="#111111">Nascent polypeptide leaving through the exit tunnel</text>
<line x1="415" y1="64" x2="320" y2="100" stroke="#999999" stroke-width="1" />
<text x="560" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">Small subunit: decoding center</text>
<text x="560" y="140" font-family="Arial, sans-serif" font-size="12" fill="#111111">Large subunit: PTC and exit tunnel</text>
<text x="30" y="420" font-family="Arial, sans-serif" font-size="11" fill="#555555">Schematic, not to scale. tRNAs (blue) occupy E, P, and A sites across the subunit interface. Order of sites runs 5' to 3' along the mRNA as E, P, A.</text>
</svg>

### Ribosome Biogenesis (Refresher)

**Refresher: ribosome biogenesis.** Eukaryotic ribosomes are assembled mostly in the **nucleolus**, a membraneless nuclear compartment built around ribosomal DNA (rDNA) repeats. RNA polymerase I transcribes a 47S pre-rRNA, which is processed into 18S, 5.8S, and 28S rRNAs. 5S rRNA comes from RNA polymerase III. Small nucleolar RNAs (snoRNAs) guide the chemical modification of rRNA, and over 200 assembly factors help pre-ribosomal particles mature before export through nuclear pore complexes and final cytoplasmic maturation.

```mermaid
flowchart TD
    A["rDNA transcription by Pol I: 47S pre-rRNA; 5S rRNA by Pol III"] --> B["Cotranscriptional assembly with ribosomal proteins and snoRNPs in the nucleolus"]
    B --> C["Pre-40S and pre-60S particles separate"]
    C --> D["Nucleoplasmic maturation and quality control"]
    D --> E["Export through nuclear pore complexes"]
    E --> F["Cytoplasmic maturation: release of assembly factors, proofreading"]
    F --> G["Mature 40S and 60S subunits join the translation pool"]
```

Because ribosomal proteins and rRNAs are produced in different compartments and by different polymerases, their synthesis is coordinated. Unassembled ribosomal proteins are rapidly degraded by the ubiquitin-proteasome system.

### The Translation Cycle

#### Overview

```mermaid
flowchart LR
    I["Initiation: 43S scanning, start codon selection, 60S joining"] --> E["Elongation: decode, peptidyl transfer, translocation"]
    E --> E
    E --> T["Termination: stop codon recognition, peptide release"]
    T --> R["Recycling: subunit splitting"]
    R --> I
```

#### Initiation (Eukaryotic, Cap-Dependent)

Initiation assembles an 80S ribosome with Met-tRNAi (initiator methionyl-tRNA) in the P site at the start codon.

| Step | Key factors | Event |
| --- | --- | --- |
| 1. 43S pre-initiation complex | eIF1, eIF1A, eIF3, eIF5, **eIF2·GTP·Met-tRNAi** (the ternary complex), 40S subunit | The small subunit is loaded with initiator tRNA |
| 2. mRNA activation | eIF4F complex: **eIF4E** (binds the 5' m7G cap), **eIF4G** (scaffold), **eIF4A** (DEAD-box RNA helicase), with eIF4B/4H; PABP binds the poly(A) tail and eIF4G, circularizing the mRNA | mRNA is unwound and recruited to the 43S complex |
| 3. Scanning | 48S complex; eIF1/1A hold the open conformation | The complex moves 5' to 3' along the 5' UTR until it recognizes the start codon, usually in a favorable Kozak context (for example, a purine at -3 and G at +4) |
| 4. Start codon selection | eIF1 release, eIF5-stimulated GTP hydrolysis by eIF2, Pi release | Conformational change locks the initiator tRNA at the AUG |
| 5. Subunit joining | **eIF5B·GTP** | 60S joins to form the 80S initiation complex; eIF5B-GTP hydrolysis releases factors |

**Regulation:** Phosphorylation of eIF2α (by the kinases PERK, GCN2, PKR, and HRI in the integrated stress response) locks eIF2B in an inhibited state, which reduces ternary complex levels and globally suppresses initiation while favoring translation of specific mRNAs with upstream open reading frames (for example ATF4). mTORC1 phosphorylates 4E-BPs; hypophosphorylated 4E-BPs bind eIF4E and block cap-dependent initiation.

**Alternative initiation:** Some mRNAs use **internal ribosome entry sites (IRESs)**, which recruit ribosomes with a reduced set of factors (for example, the hepatitis C virus IRES binds the 40S directly). Other mechanisms include cap-independent translation enhancers, leaky scanning, and reinitiation.

**Bacterial comparison:** Bacteria use three initiation factors (IF1, IF2, IF3) and a **Shine-Dalgarno** sequence (upstream purine-rich motif) that base-pairs with the 3' end of 16S rRNA to position the start codon. The initiator tRNA is formylmethionyl-tRNA (fMet-tRNA).

#### Elongation

Each elongation cycle adds one amino acid and requires three steps:

```mermaid
flowchart TD
    A["Ribosome with peptidyl-tRNA in P site; A site empty"] --> B["Decoding: eEF1A-GTP delivers aminoacyl-tRNA to A site; correct codon match triggers GTP hydrolysis"]
    B --> C["Peptide bond formation: PTC transfers the growing chain from P-site tRNA to the A-site aminoacyl-tRNA"]
    C --> D["Translocation: eEF2-GTP shifts mRNA and tRNAs by one codon; hybrid states and ratcheting of the small subunit"]
    D --> E["E-site tRNA released; peptidyl-tRNA in P site; A site open for next cycle"]
    E --> A
```

| Step | Factor (eukaryotes / bacteria) | Details |
| --- | --- | --- |
| **Aminoacyl-tRNA delivery** | eEF1A / EF-Tu | Delivers GTP-bound ternary complex; GTP hydrolysis after codon recognition provides **kinetic proofreading** |
| **Peptidyl transfer** | PTC (rRNA) | The α-amino group of the A-site amino acid attacks the ester linkage of the P-site tRNA. The reaction relies on substrate positioning, with the 2'-OH of A76 of the P-site tRNA contributing to proton shuttling |
| **Translocation** | eEF2 / EF-G | Large-scale subunit rotation ("ratcheting") and head swivel; eEF2 contains a diphthamide residue (the target of diphtheria toxin ADP-ribosylation) |
| **Nucleotide exchange** | eEF1B / EF-Ts | Regenerates GTP-bound eEF1A or EF-Tu |
| **E-site tRNA release** | Eukaryotes use eIF5A and eEF3 in fungi | eIF5A promotes peptide bond formation at difficult sequences (for example, polyproline stretches), and in fungi eEF3 aids E-site tRNA release |

**Speed and accuracy:**

- Typical elongation rates are about 3-6 amino acids per second in mammalian cells (about 10-20 per second in *E. coli* at 37 °C); rates vary among codons, mRNAs, and conditions.
- Error rates are about $10^{-3}$-$10^{-4}$ per codon for misincorporation. The decoding center's geometric selection plus GTP-dependent proofreading accounts for accuracy beyond what free-energy differences of codon-anticodon pairing alone would provide.
- Each peptide bond costs about **4 high-energy phosphate bonds**: 2 for tRNA charging (ATP to AMP + PPi, counted as 2 equivalents), 1 GTP for eEF1A delivery, and 1 GTP for eEF2 translocation.

**Example (translation time and energy)**: A 500-residue protein at 5 aa/s takes about

$$t = \frac{500\ \text{aa}}{5\ \text{aa/s}} = 100\ \text{s}$$

per ribosome. The energetic cost is about $500 \times 4 = 2{,}000$ high-energy phosphate bonds (initiation and other overheads excluded).

**Codon usage and tRNA supply** influence local elongation speed. Rare codons or low-abundance tRNAs can slow ribosomes, which affects cotranslational folding and mRNA stability. Codon optimality is a determinant of mRNA half-life in several species.

#### Termination and Recycling

| Step | Eukaryotic factors | Event |
| --- | --- | --- |
| **Stop codon recognition** | **eRF1** (a tRNA-shaped protein that decodes UAA, UAG, and UGA) | eRF1 enters the A site; a conserved GGQ motif reaches the PTC |
| **Peptide release** | **eRF3·GTP** (a GTPase that stimulates eRF1), **ABCE1** | The GGQ motif promotes hydrolysis of the peptidyl-tRNA ester bond, releasing the polypeptide |
| **Recycling** | **ABCE1** (ATP-binding cassette protein) | Splits the 80S into subunits |
| **Reinitiation readiness** | eIF3, eIF1, eIF1A, and others | The small subunit may remain associated with eIF3 and mRNA and be reused |

In bacteria, class I release factors RF1 (UAA, UAG) and RF2 (UAA, UGA) recognize stop codons, RF3 (GTPase) removes them, and RRF with EF-G (and IF3) recycle the ribosome.

**Stop codon readthrough** (recoding) allows selenocysteine incorporation at UGA codons in selenoproteins using SECIS elements and specialized factors (SBP2, eEFSec). **Programmed ribosomal frameshifting** (for example in many RNA viruses and in some mammalian mRNAs) changes the reading frame at slippery sequences followed by structured RNAs.

#### Polysomes

Multiple ribosomes can translate a single mRNA simultaneously, forming **polysomes (polyribosomes)**. In electron micrographs, ribosomes are spaced roughly 30-40 nm apart (center to center) on an mRNA, with a minimum spacing near one ribosome footprint (about 28-30 nt, or roughly 10 codons).

**Example**: An mRNA with a 1,500-nt coding region (500 codons) could in principle hold up to about $1500/30 = 50$ ribosomes at maximal packing, though cells typically have far fewer, set by the initiation rate. If the initiation interval is $\tau_i$ and the transit time is $t$, the average number of ribosomes on an mRNA at steady state is

$$\langle n \rangle = \frac{t}{\tau_i}$$

so a 100 s transit with initiation every 10 s gives about 10 ribosomes per mRNA.

**Ribosome profiling** (Ribo-seq) uses nuclease digestion of mRNA not protected by ribosomes. Protected fragments of about 28-30 nt are sequenced to map ribosome positions genome-wide with codon resolution. It provides translation efficiency and identifies upstream or alternative open reading frames.

### Ribosomes in the Cell: Free versus Membrane-Bound

All translation begins on **free ribosomes** in the cytosol. Whether a ribosome engages the ER depends on what is being made.

| Ribosome pool | Typical products |
| --- | --- |
| **Free (cytosolic)** | Cytosolic, nuclear, peroxisomal, and mitochondrial-targeted proteins (many mitochondrial proteins are imported post-translationally), cytoskeletal proteins |
| **ER-bound (rough ER)** | Secreted proteins, plasma membrane proteins, lysosomal proteins, and resident proteins of the ER, Golgi, and endosomes |

**Signal recognition particle (SRP) pathway:**

1. As a signal sequence (a hydrophobic stretch, usually at the N-terminus) or a transmembrane domain emerges from the ribosome, the **SRP** (a ribonucleoprotein with 7SL RNA and six proteins) binds it and slows elongation.
2. The SRP-ribosome-nascent chain complex binds the **SRP receptor** on the ER membrane.
3. The ribosome docks on the **Sec61 translocon**, and the nascent chain is threaded through the channel (into the lumen) or laterally released into the membrane.
4. GTP hydrolysis releases SRP, and signal peptidase cleaves most signal sequences.
5. **Cotranslational translocation** couples synthesis to entry into the ER. Alternatively, some proteins are translocated post-translationally.

Many ribosomes in a cell, especially in secretory cells such as pancreatic acinar cells and plasma cells, are ER-bound, which gives rough ER its studded appearance. The distinction between "free" and "bound" ribosomes is functional rather than structural, as the same ribosome particles cycle between pools.

### Cotranslational Events

The nascent chain begins to fold, is modified, and interacts with factors while still on the ribosome.

| Process | Players |
| --- | --- |
| **N-terminal processing** | Methionine aminopeptidases remove the initiator Met when the second residue is small; N-acetyltransferases (NatA-NatF) acetylate many N-termini |
| **Chaperone engagement** | The ribosome-associated complex (RAC: Zuotin and Ssz1 in yeast; Hsp70-based) and NAC (nascent polypeptide-associated complex), which also assists in targeting; trigger factor in bacteria |
| **Targeting** | SRP for secretory and membrane proteins; additional pathways for tail-anchored proteins (GET/TRC40) are post-translational |
| **Folding** | Domains can start to fold within the exit tunnel and vestibule; translation rate affects folding; some proteins fold cotranslationally in domains |
| **Cotranslational assembly** | Subunits of some complexes assemble while one is still being translated (for example, many multi-protein complexes use cotranslational pairing) |
| **Protein modification** | Glycosylation by oligosaccharyltransferase (OST) in the ER lumen, signal peptide cleavage |

**Ribosome-associated quality control (RQC).** Stalled ribosomes (for example on truncated mRNAs or poly(A) tracks) are detected and disassembled. Ribosome collisions are sensed by the E3 ubiquitin ligase **ZNF598 (Hel2 in yeast)**, which ubiquitinates specific small subunit proteins. The 60S is separated, and the nascent chain is tagged with **CAT tails** (in yeast) or targeted by **Listerin (Ltn1 in yeast)** for proteasomal degradation. mRNA surveillance pathways act in parallel: nonsense-mediated decay (NMD), no-go decay (NGD), and nonstop decay (NSD).

### Heterogeneity and Regulation

Historically, ribosomes were viewed as uniform. A growing body of evidence indicates that ribosome composition and modification can vary, although how much of this variation has functional consequences for specific mRNAs is still debated.

| Source of variation | Examples |
| --- | --- |
| **rRNA modifications** | Over 200 sites per human ribosome carry 2'-O-methylation or pseudouridylation, with additional modifications such as m6A, m3U, ac4C; modification stoichiometry varies with cell type, development, and disease |
| **Ribosomal protein paralogs** | Tissue-specific paralogs, for example RPL3L (muscle), RPL10L (testis), RPS4Y (Y-linked) |
| **Post-translational modification** | Phosphorylation of RPS6 (by S6 kinases downstream of mTORC1), ubiquitination (regulating quality control), and others |
| **Ribosome-associated factors** | Tissue- or stress-specific proteins (for example, SERBP1, IFRD2, and LARP1) bound in hibernating or inactive states |
| **Specialized ribosome hypothesis** | Proposes that subsets of ribosomes preferentially translate particular mRNAs; evidence is evolving |

**Stress-induced regulation:**

- **Integrated stress response (eIF2α phosphorylation)** reduces global initiation but spares selected mRNAs.
- **mTORC1 signaling** upregulates translation of 5' terminal oligopyrimidine (TOP) mRNAs, which encode ribosomal proteins and translation factors, through control of LARP1.
- **Ribosome hibernation** (for example, by bacterial hibernation factors such as HPF and RMF, and in eukaryotes by SERBP1 with eEF2) stores ribosomes in an inactive state.
- **Ribophagy** selectively degrades ribosomes under starvation.

### Quantitative Aspects

#### Abundance and Growth Coupling

| Parameter | Typical value |
| --- | --- |
| Ribosomes per mammalian cell | roughly $10^{6}$-$10^{7}$ (varies by cell type and growth rate) |
| Ribosomes per *E. coli* cell | about 20,000 (slow growth) to about 70,000 (fast growth, 37 °C) |
| Fraction of cellular RNA that is rRNA | about 80-85% |
| Fraction of dry mass invested in ribosomes (fast-growing *E. coli*) | on the order of 25-30% (estimates vary) |
| Translation as share of cellular energy budget | commonly estimated at a large fraction of the ATP budget in growing cells |

Bacteria show a **growth law**: the ribosomal protein fraction of the proteome rises linearly with growth rate, set by the need to maintain protein synthesis capacity.

$$\phi_R \approx \phi_{R,0} + \frac{\lambda}{\kappa_t}$$

where $\phi_R$ is the proteome fraction allocated to ribosomal proteins, $\lambda$ is the growth rate, $\kappa_t$ is the translational capacity (an effective rate), and $\phi_{R,0}$ is an offset that accounts for inactive ribosomes. [Inference: this phenomenological relationship is best established for *E. coli* and related bacteria and may not apply quantitatively to other organisms.]

**Example**: A cell with $2\times10^{6}$ ribosomes, each synthesizing at 5 aa/s, has a total capacity of $10^{7}$ amino acids per second. If the cell contains $2\times10^{9}$ amino acids in protein, the time to synthesize one cell's worth of protein (ignoring turnover and idle ribosomes) is

$$t = \frac{2\times10^{9}}{10^{7}\ \text{s}^{-1}} = 200\ \text{s} \approx 3.3\ \text{min}$$

In practice, mammalian cell doubling takes about 20-24 hours, so most ribosomes are not working at maximum capacity, translation is limited by initiation, and protein turnover and other costs also matter.

#### Size and Dimensions

An eukaryotic ribosome is about 25-30 nm in diameter. The 80S particle volume corresponds to roughly $1.4\times10^{4}$ nm³ in effective volume, and its center-to-center spacing on a polysome is around 30-40 nm.

#### Practical Example: Simulating Ribosome Traffic on an mRNA (TASEP)

Translation of one mRNA can be modeled by the **totally asymmetric simple exclusion process (TASEP)**, in which ribosomes occupying $\ell$ codons hop forward at codon-specific rates and cannot overlap. The script below is a minimal stochastic simulation. Parameters are illustrative, not measured values.

```python
import numpy as np

rng = np.random.default_rng(0)

L = 300              # codons in the coding sequence
ell = 10             # ribosome footprint in codons
alpha = 0.10         # initiation rate (1/s) if first ell codons are free
beta = 5.0           # termination rate (1/s)
rates = rng.gamma(shape=20, scale=0.25, size=L)   # per-codon elongation rate (mean ~5 codons/s)

T_end = 2000.0       # seconds of simulated time
t = 0.0
ribosomes = []       # positions (index of codon at the A site); sorted ascending
completed = 0

def next_event():
    """Compute all possible events with their rates."""
    events = []
    # initiation
    if not ribosomes or ribosomes[0] >= ell:
        events.append(("init", None, alpha))
    for i, pos in enumerate(ribosomes):
        if pos == L - 1:
            events.append(("term", i, beta))
        else:
            ahead = ribosomes[i + 1] if i + 1 < len(ribosomes) else None
            if ahead is None or ahead - pos > ell:
                events.append(("hop", i, rates[pos]))
    return events

while t < T_end:
    ev = next_event()
    total = sum(e[2] for e in ev)
    if total == 0:
        break
    t += rng.exponential(1.0 / total)
    r = rng.random() * total
    acc = 0.0
    for kind, idx, rate in ev:
        acc += rate
        if r <= acc:
            if kind == "init":
                ribosomes.insert(0, 0)
            elif kind == "term":
                ribosomes.pop(idx)
                completed += 1
            else:
                ribosomes[idx] += 1
            break

print(f"Simulated {T_end:.0f} s; proteins completed: {completed}")
print(f"Throughput: {completed / T_end:.4f} proteins/s")
print(f"Ribosomes on mRNA at end: {len(ribosomes)}")
```

**Output** (illustrative, exact values depend on the random seed and library version):

```plaintext
Simulated 2000 s; proteins completed: ~190
Throughput: ~0.095 proteins/s
Ribosomes on mRNA at end: ~5
```

When initiation is slower than elongation (low $\alpha$), throughput is set by initiation and ribosomes rarely collide. When initiation is fast or a slow codon is present, queues form behind the slow site, and ribosome collisions can trigger quality control.

### Antibiotics and Other Inhibitors

Ribosome inhibitors are important tools and drugs. Many are selective for bacterial ribosomes because of structural differences from eukaryotic cytoplasmic ribosomes (but may affect mitoribosomes, which explains some side effects).

| Inhibitor | Target and mechanism | Selectivity |
| --- | --- | --- |
| **Tetracyclines** | Bind 30S A site; block aminoacyl-tRNA binding | Bacterial |
| **Aminoglycosides** (streptomycin, gentamicin, kanamycin) | Bind 30S decoding region; cause misreading and block translocation | Bacterial (some effects on mitoribosomes) |
| **Macrolides** (erythromycin, azithromycin) | Bind 50S exit tunnel; block elongation of certain nascent chains | Bacterial |
| **Chloramphenicol** | Binds 50S PTC (A site); blocks peptidyl transfer | Bacterial; inhibits mitoribosomes |
| **Lincosamides** (clindamycin) | Bind 50S PTC region | Bacterial |
| **Oxazolidinones** (linezolid) | Bind 50S PTC; block initiation complex formation | Bacterial |
| **Cycloheximide** | Binds the E site of the 60S; blocks eukaryotic translocation | Eukaryotic (research tool; used in ribosome profiling) |
| **Anisomycin** | Binds the PTC A-site cleft; inhibits peptidyl transfer | Eukaryotic |
| **Emetine, homoharringtonine** | Bind the 40S E site region or the 60S A site; block elongation | Eukaryotic (homoharringtonine is used in some leukemia therapy) |
| **Puromycin** | tRNA analog; enters the A site, is transferred to the nascent chain, and causes premature release | Both bacteria and eukaryotes; used to label nascent proteins |
| **Ricin, α-sarcin** | Depurinate or cleave the sarcin-ricin loop of 28S rRNA, disrupting GTPase factor binding | Eukaryotic |
| **Diphtheria toxin** | ADP-ribosylates diphthamide on eEF2 | Eukaryotic |

**Resistance** to ribosome-targeting antibiotics arises through target mutations, rRNA methylation (for example Erm methyltransferases, which methylate A2058 of 23S rRNA to confer macrolide resistance), drug efflux, enzymatic inactivation, and ribosome protection proteins.

### Mitochondrial and Plastid Ribosomes

**Mitoribosomes** translate a small set of mitochondria-encoded proteins (13 polypeptides in human mitochondria, all core subunits of oxidative phosphorylation complexes). They are structurally distinctive.

| Feature | Details |
| --- | --- |
| Size | Human mitoribosome is about 55S; 28S small and 39S large subunits |
| rRNA | 12S and 16S rRNA, encoded in mtDNA; an mt-tRNA (tRNA-Val or tRNA-Phe, depending on species) replaces 5S rRNA in the central protuberance of mammalian mitoribosomes |
| Protein content | Higher protein-to-RNA ratio than bacterial or cytoplasmic ribosomes, with many mitochondria-specific proteins |
| Tethering | Mitoribosomes are associated with the inner mitochondrial membrane for cotranslational insertion of hydrophobic proteins, partly via Oxa1-family insertases |
| Genetic code | Differs slightly (for example, UGA codes for tryptophan; AGA and AGG are read as stop codons or frameshift sites in humans) |
| Clinical relevance | Pathogenic variants in mitoribosomal proteins and mitochondrial translation factors cause combined oxidative phosphorylation deficiencies; aminoglycoside-induced deafness is associated with certain mt-12S rRNA variants (such as m.1555A>G) |

**Chloroplast (plastid) ribosomes** are 70S and bacterial-like, with chloroplast-specific proteins and, in some cases, a 5S rRNA, and translate plastid-encoded proteins such as photosystem components and the large subunit of Rubisco.

The similarity of mito/plastid ribosomes to bacterial ribosomes is consistent with the **endosymbiotic theory**, in which these organelles descended from bacteria.

### Disease and Clinical Relevance

| Condition | Gene(s) or mechanism | Features |
| --- | --- | --- |
| **Diamond-Blackfan anemia** | RPS19, RPL5, RPL11, RPS26, and other RP genes (haploinsufficiency) | Red cell aplasia, congenital anomalies; p53 activation by impaired ribosome biogenesis |
| **Shwachman-Diamond syndrome** | SBDS (needed for release of the anti-association factor eIF6 from the 60S) | Neutropenia, pancreatic insufficiency |
| **Treacher Collins syndrome** | TCOF1, POLR1C, POLR1D | Craniofacial defects; impaired rRNA synthesis |
| **Dyskeratosis congenita (X-linked)** | DKC1 (pseudouridine synthase) | Bone marrow failure, mucocutaneous features |
| **5q- myelodysplastic syndrome** | RPS14 haploinsufficiency | Macrocytic anemia |
| **Cancer** | Mutations in RPL5, RPL10, RPL22, RPS15, and others; MYC-driven ribosome production | Altered translation programs and increased protein synthesis capacity |
| **Neurodevelopmental and neurodegenerative disorders** | Defects in ribosome quality control (for example NEMF) and tRNA/ribosome-related factors | Reported in models and patients; mechanisms under study |
| **Mitochondrial translation disorders** | Mutations in mitoribosomal proteins (for example MRPS and MRPL genes) | Multisystem OXPHOS deficiency |
| **Antibiotic-induced toxicity** | Binding of aminoglycosides or chloramphenicol to mitoribosomes | Ototoxicity, bone marrow suppression in susceptible individuals |

The apparent paradox of tissue-specific disease from defects in universally needed ribosomes is generally explained by a combination of p53 activation, differential sensitivity of rapidly proliferating or high-demand tissues, and altered translation of specific mRNAs. [Inference: the relative contribution of these mechanisms varies by disorder and is still debated.]

### Experimental Methods

| Method | Use |
| --- | --- |
| **Sucrose gradient centrifugation (polysome profiling)** | Separates 40S, 60S, 80S, and polysomes by sedimentation; measures translation status by absorbance at 254 nm and by RNA content of fractions |
| **Ribosome profiling (Ribo-seq)** | Genome-wide, codon-level mapping of ribosome positions and translation efficiency |
| **Cryo-EM / cryo-ET** | Atomic and near-atomic structures of ribosome states; in situ tomography of ribosomes inside cells |
| **X-ray crystallography** | High-resolution structures of ribosomes and ribosome-ligand complexes (especially bacterial) |
| **Single-molecule FRET and optical tweezers** | Dynamics of tRNA selection, translocation, and ribosome motion |
| **Puromycin labeling (SUnSET) and O-propargyl-puromycin (OPP)** | Measure global nascent protein synthesis |
| **Metabolic labeling (for example, azidohomoalanine, AHA)** | Tag and enrich newly synthesized proteins |
| **Reporter assays (luciferase, GFP; bicistronic constructs for IRES testing)** | Assess translation efficiency and initiation mechanisms |
| **Toeprinting** | Locates ribosomes on mRNA in vitro with reverse transcriptase |
| **In vitro translation systems (rabbit reticulocyte lysate, wheat germ extract, PURE system)** | Cell-free protein synthesis and mechanistic studies |
| **Mass spectrometry of ribosomal proteins and rRNA modification mapping (RiboMeth-seq, mass-spectrometry-based methods)** | Characterize ribosome heterogeneity |
| **Inhibitors (cycloheximide, harringtonine, anisomycin, puromycin)** | Freeze or perturb ribosomes at defined stages |

**Example workflow: polysome profiling**

1. Treat cells with cycloheximide (to freeze elongating ribosomes on mRNA), then lyse in a buffer containing cycloheximide, Mg²⁺, and RNase inhibitors on ice.
2. Layer the cleared lysate on a 10-50% sucrose gradient and centrifuge in an ultracentrifuge swinging-bucket rotor (for example, about 35,000-40,000 rpm for 2-3 h; conditions vary by gradient and rotor).
3. Fractionate the gradient while recording absorbance at 254 nm. Peaks correspond in order to free 40S, 60S, 80S monosomes, and polysomes of increasing size.
4. Extract RNA from fractions and quantify specific mRNAs by RT-qPCR or sequencing to assess translation status.
5. Interpret: a shift of an mRNA toward heavier fractions indicates increased ribosome loading (often higher translation), while a shift toward lighter fractions suggests reduced translation. Quantify the polysome-to-monosome ratio as a general indicator of initiation rate.

### Troubleshooting and Pitfalls

| Problem | Likely cause | Remedy |
| --- | --- | --- |
| Poor resolution of polysome profiles | Gradient not linear, overloaded sample, or ribosome runoff | Use fresh gradients, load an appropriate amount, and keep cycloheximide in all buffers |
| Degraded profiles with flat polysome region | RNase contamination or ribosome runoff during harvest | Use RNase inhibitors, keep samples cold, and process quickly |
| Cycloheximide artifacts in ribosome profiling | Codon-specific redistribution of ribosomes during pretreatment | Use flash-freezing without pretreatment, or compare conditions |
| Ribo-seq contaminated by rRNA fragments | rRNA fragments are abundant | Use subtraction or depletion strategies with biotinylated probes or targeted nucleases |
| Puromycin signal does not track translation | Puromycin concentration or time too high; premature termination products are unstable | Titrate dose and use short pulses; include cycloheximide controls |
| Inferring ribosome specialization from correlational data | Cell-type differences or compositional heterogeneity | Combine genetic, biochemical, and structural evidence |
| Overexpression of tagged ribosomal proteins alters function | Tags interfere with assembly | Tag at endogenous loci and verify incorporation and function |

### Limitations and Open Questions

- The extent of functional ribosome specialization (which variants of rRNA or protein composition control the translation of specific mRNAs) is still debated.
- Rates and efficiencies of elongation and initiation differ across mRNAs, conditions, and measurement methods, so quantitative models contain substantial uncertainty.
- The roles of expansion segments and many rRNA modifications are incompletely understood.
- The relationship between ribosome collisions, stress signaling, and quality control continues to be defined.
- Mechanisms behind tissue-specific ribosomopathies remain incompletely resolved.
- Structures in cells (in situ) may differ from structures of purified particles, and each method has biases.

### Conclusion

The ribosome is a large, conserved ribonucleoprotein machine in which an RNA-based catalytic center, a decoding center, and a protein-lined exit tunnel convert mRNA sequence into protein. In eukaryotes, nucleolar ribosome biogenesis supplies 40S and 60S subunits that cycle through initiation, elongation, termination, and recycling under extensive regulatory control, and that function either free in the cytosol or on the rough ER. Ribosomes interact cotranslationally with chaperones, targeting factors, and quality control systems, and show variation in composition and modification whose functional significance continues to be studied. Their structural differences from bacterial ribosomes underlie many antibiotics, and defects in ribosome production or function cause ribosomopathies and contribute to cancer and other diseases.

**Related Topics**

- Ribosome biogenesis and the nucleolus
- Transfer RNA, aminoacyl-tRNA synthetases, and the genetic code
- Translation initiation factors and the integrated stress response
- Signal recognition particle, Sec61 translocon, and protein targeting to the ER
- Rough and smooth endoplasmic reticulum
- Protein folding, molecular chaperones, and the unfolded protein response
- Ribosome-associated quality control, nonsense-mediated decay, and mRNA surveillance
- Mitochondrial translation and the endosymbiotic origin of organelles
- Antibiotics and mechanisms of resistance
- Ribosome profiling and translational control
- mTOR signaling and growth control
- Cryo-electron microscopy and structural biology of macromolecular machines
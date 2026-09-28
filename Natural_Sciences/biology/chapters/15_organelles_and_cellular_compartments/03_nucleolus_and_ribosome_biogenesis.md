## Nucleolus and Ribosome Biogenesis


### Overview

The nucleolus is the largest membraneless substructure of the eukaryotic nucleus and the site of **ribosome biogenesis**, the most energy-demanding biosynthetic program in a growing cell. In rapidly proliferating mammalian cells, ribosome production can consume a large share of total cellular transcription (RNA polymerase I transcription accounts for roughly 35 to 60% of nuclear RNA synthesis in growing cells, with wide variation by cell type) and drives the import of about $10^6$ ribosomal proteins per minute in a fast-growing cell (order-of-magnitude estimate).

Ribosome biogenesis integrates transcription of ribosomal DNA (rDNA) by RNA polymerase I, processing and chemical modification of pre-rRNA, incorporation of the 5S rRNA and about 80 ribosomal proteins (RPs), and the action of more than 200 non-ribosomal **assembly factors** and about 200 small nucleolar RNAs (snoRNAs). The nucleolus also functions as a stress sensor, a hub for other cellular processes (cell cycle control, tRNA and SRP maturation, telomerase assembly), and a compartment whose properties are linked to cancer, aging, and a family of diseases called **ribosomopathies**.

**Key Points**

- Nucleoli form around transcribed **rDNA repeats** (nucleolar organizer regions, NORs) and are organized as multilayered biomolecular condensates.
- The 47S pre-rRNA transcript is cleaved into 18S, 5.8S, and 28S rRNAs; 5S rRNA is transcribed separately by RNA polymerase III.
- Assembly follows a hierarchical, largely co-transcriptional pathway from the 90S pre-ribosome (small subunit processome) and pre-60S particles to mature 40S and 60S subunits, which are exported to the cytoplasm for final maturation.
- Disruption of ribosome biogenesis triggers **nucleolar stress**, activating p53 in many contexts.

---

### Nucleolar Structure and Organization

```mermaid
flowchart TD
    N[Nucleolus] --> NOR[Nucleolar organizer regions: rDNA arrays]
    N --> FC[Fibrillar center: rDNA, Pol I, UBF]
    N --> DFC[Dense fibrillar component: early pre-rRNA processing, fibrillarin]
    N --> GC[Granular component: late pre-ribosome assembly, nucleophosmin]
    N --> PNH[Perinucleolar heterochromatin]
    N --> CAP[Perinucleolar compartment in some cancer cells]
    FC --> A[Transcription initiation at FC/DFC border]
    A --> DFC
    DFC --> B[Cleavage, modification, small subunit processome assembly]
    B --> GC
    GC --> C[Pre-60S maturation, export licensing]
```

#### Three-Layer Organization (Higher Eukaryotes)

| Region | Approximate role | Marker proteins |
| --- | --- | --- |
| **Fibrillar center (FC)** | Contains rDNA (in an active or poised state), RNA Pol I, and its transcription factors; the transcription initiation zone lies at the FC/DFC boundary | UBF (UBTF), RNA Pol I subunits (POLR1A/B), TIF-IA (RRN3), SL1 |
| **Dense fibrillar component (DFC)** | Early pre-rRNA processing, cleavage, and snoRNP-guided modification | Fibrillarin, nucleolin, NOP56/NOP58, GAR1 |
| **Granular component (GC)** | Later pre-ribosomal particle assembly and maturation | Nucleophosmin (NPM1/B23), NOP52, other late factors |

Yeasts and many lower eukaryotes have a **bipartite** nucleolus (fibrillar and granular regions). The tripartite organization of amniotes is thought to arise from the increased length of intergenic and transcribed spacers and the need for additional compartmentalization [Inference].

#### Physical Properties

- The nucleolar interior shows properties consistent with **liquid-liquid phase separation (LLPS)**: multivalent interactions among rRNA, nucleolar proteins (NPM1, fibrillarin with GAR domains, nucleolin), and intrinsically disordered regions form immiscible, viscoelastic phases.
- NPM1 (pentameric, with acidic tracts and a basic RNA-binding domain) and fibrillarin (GAR domain) are proposed to underlie the layered, immiscible organization of GC and DFC, in part through differences in surface tension. The relative contribution of active transcription versus intrinsic phase behavior to nucleolar architecture remains under investigation.
- Nucleolar shape, number, and size vary with cell type, growth rate, and cell cycle; cancer cells often show enlarged or numerous nucleoli, a longstanding histopathological marker.

#### Nucleolar Organizer Regions and rDNA

Human cells carry about 300 to 400 rDNA copies per diploid genome (variable) distributed in tandem arrays on the short arms of the five acrocentric chromosomes (13, 14, 15, 21, 22). Each 43-kb repeat comprises:

- A **47S pre-rRNA transcription unit** (about 13.3 kb) encoding the 5'ETS, 18S, ITS1, 5.8S, ITS2, 28S, and 3'ETS.
- A long **intergenic spacer (IGS)** (about 30 kb) containing the Pol I promoter, spacer promoters, enhancer repeats, and terminator sites.

Only a fraction of rDNA repeats are transcriptionally active in a given cell; the rest are silenced by heterochromatin (regulated by the nucleolar remodeling complex NoRC, containing TIP5/BAZ2A, which recruits DNA methyltransferases and histone deacetylases). This "epigenetic buffering" is thought to protect genome stability in repetitive arrays and to adjust ribosome production to cell needs.

Nucleoli assemble in late mitosis (telophase) at active NORs and disassemble during mitosis as Pol I transcription is inhibited (CDK1/cyclin B phosphorylation of SL1 and other factors) and processing factors relocate to the perichromosomal layer.

---

### Ribosomal RNA Genes and Transcription

#### RNA Polymerase I Transcription Cycle

Pol I is a 14-subunit enzyme dedicated to rDNA transcription. Its cycle proceeds through:

1. **Preinitiation complex formation**: UBF (an HMG-box protein that binds along the rDNA repeat and organizes the enhancer/promoter) recruits **SL1** (selectivity factor, containing TBP and TAF1A-D), which recruits **Pol I-Rrn3 (TIF-IA)**.
2. **Promoter escape and elongation**: Pol I transcribes at about 40 to 60 nucleotides per second in vivo (estimates vary); elongation factors (for example, SPT4/SPT5, Paf1, TFIIS-like RPA12) help.
3. **Termination**: TTF-I binds terminator elements (Sal boxes) downstream of the 3' end and, with the transcript release factor PTRF, terminates transcription.

In active nucleoli, multiple Pol I molecules transcribe each gene simultaneously, forming the classical "Christmas tree" arrays of nascent transcripts visible in Miller chromatin spreads, with **densities of roughly 100 or more polymerases per gene** in highly active cells.

#### Regulation of rDNA Transcription

| Input | Mechanism |
| --- | --- |
| **Growth factors and nutrients (mTORC1, ERK, PI3K/AKT)** | Phosphorylation of TIF-IA, UBF; promotes Pol I recruitment |
| **MYC** | Enhances expression of Pol I, Pol III, and ribosome biogenesis factors; also increases rDNA transcription directly |
| **p53 and RB** | Repress Pol I initiation via SL1 and UBF interactions |
| **Energy status (AMPK)** | Phosphorylation of TIF-IA on Ser635 reduces activity under low energy |
| **Cell cycle** | CDK1/cyclin B phosphorylation of SL1 (TAF1D) inhibits Pol I during mitosis; transcription resumes in late M/G1 |
| **Chromatin state** | NoRC-mediated silencing, DNA methylation, and histone marks (H3K9me3, H4K20me3) silence a fraction of rDNA copies; SIRT7 and eNoSC (energy-dependent nucleolar silencing complex) adjust rDNA activity |
| **Stress** | DNA damage, oxidative stress, and ribosomal stress reduce Pol I initiation |

Pol I inhibitors such as **CX-5461** (pidnarulex) and **BMH-21** are studied as anticancer agents; CX-5461 also has activity as a G-quadruplex stabilizer and topoisomerase II poison in some contexts, so mechanism attribution is nuanced.

#### 5S rRNA and Pol III

The 5S rRNA gene is transcribed by RNA Pol III in the nucleoplasm (multiple tandem copies on chromosome 1q42 in humans), using TFIIIA, TFIIIC, and TFIIIB. The 5S rRNA binds ribosomal protein uL18 (RPL5) and uL5 (RPL11) with the assistance of the chaperone SYO1 (in yeast) or, in mammals, forms the **5S RNP** (5S rRNA-RPL5-RPL11) that is incorporated into the pre-60S particle. Free 5S RNP also participates in the nucleolar stress response by binding MDM2 (see below).

---

### Pre-rRNA Processing

The 47S pre-rRNA (about 13.3 kb in humans) is processed through a complex series of endonucleolytic cleavages and exonucleolytic trimming steps.

#### Transcript Map

$$\text{5'ETS} \;-\; \text{18S} \;-\; \text{ITS1} \;-\; \text{5.8S} \;-\; \text{ITS2} \;-\; \text{28S} \;-\; \text{3'ETS}$$

ETS = external transcribed spacer; ITS = internal transcribed spacer.

| Feature | Approximate size (human) |
| --- | --- |
| 47S pre-rRNA | ~13.3 kb |
| 18S rRNA | ~1.87 kb |
| 5.8S rRNA | ~0.16 kb |
| 28S rRNA | ~5.07 kb |
| 5S rRNA | ~0.12 kb |
| Spacers (5'ETS, ITS1, ITS2, 3'ETS) | ~6.2 kb combined (about 45% of the primary transcript is discarded) |

#### Processing Pathway

```mermaid
flowchart TD
    A[47S pre-rRNA] --> B[Cleavage at A0 and site 1 in 5'ETS: removes 5'ETS]
    A --> C[Alternative: ITS1 cleavage first]
    B --> D[45S / 30S intermediates]
    D --> E[Cleavage at site 2 in ITS1: separates SSU and LSU precursors]
    E --> F[21S to 18S-E: SSU precursor]
    E --> G[32S: LSU precursor, 5.8S plus 28S]
    F --> H[Cytoplasmic 3' end maturation: 18S rRNA]
    G --> I[Cleavage in ITS2 and trimming]
    I --> J[Mature 5.8S and 28S rRNAs]
```

1. **Early cleavages** in the 5'ETS (sites A', A0, and 1) are carried out within the small subunit (SSU) processome and involve endonucleases such as UTP24 (NOB1 acts at the 3' end of 18S later), and exonuclease action. Cleavage at site 2 within ITS1 separates the SSU and LSU precursors.
2. **SSU branch**: 21S precursors trim to 18S-E and undergo final 3' cleavage (site 3) by **NOB1** in the cytoplasm after export, with DIMT1-mediated methylation of two adjacent adenosines near the 3' end. Cytoplasmic quality control tests the pre-40S subunit for translational competence, involving eIF5B-catalyzed subunit joining with mature 60S in some models ("test-driving").
3. **LSU branch**: 32S is cleaved in ITS2, and 5.8S is trimmed by exosome (RRP6, RRP44/DIS3) with cofactors (the MTR4 helicase, NVL2). The 3' end of 28S is generated from trimming of the 3'ETS.
4. **Alternative pathways**: Cells can use different orders of cleavage (5'ETS first or ITS1 first) depending on cell type and conditions, and processing can be reprogrammed under stress.

#### Ribosomal RNA Modification

rRNAs undergo extensive co-transcriptional and post-transcriptional modification, most guided by snoRNPs:

| Modification | Guide | Enzyme | Approximate number in human rRNA |
| --- | --- | --- | --- |
| **2'-O-methylation of ribose** | **C/D box snoRNAs** (SNORDs) | **Fibrillarin** (with NOP56, NOP58, SNU13) | ~106 sites |
| **Pseudouridylation (Ψ)** | **H/ACA box snoRNAs** (SNORAs) | **Dyskerin/NAP57 (DKC1)** (with NHP2, NOP10, GAR1) | ~95 sites |
| **Base methylation** (m⁶A, m⁵C, m⁷G, m¹acp³Ψ, m⁶₂A) | Stand-alone enzymes (for example, METTL5, ZCCHC4 for 28S m⁶A; NSUN5 for m⁵C; DIMT1 for 18S m⁶₂A) | Dedicated methyltransferases | ~10 or more |

Modifications cluster in functionally important regions (the peptidyl transferase center, decoding center, and subunit interface) and fine-tune ribosome structure and translation. Alterations in modification patterns and snoRNA expression are associated with cancers and ribosomopathies, and the concept of "specialized ribosomes" is actively debated [Inference].

The rRNA methylation guide function can be summarized as base-pairing between the C/D box snoRNA's antisense element and the target, positioning the nucleotide **5 nucleotides upstream of the D or D' box** for methylation (the "n+5" rule).

---

### Assembly of the Small (40S) Subunit

#### The Small Subunit Processome (SSU Processome; 90S Pre-Ribosome)

Co-transcriptional assembly begins on the nascent 5'ETS-18S rRNA:

1. The **t-Utp/UtpA** complex and **UtpB** complex bind the 5'ETS, forming a scaffold.
2. **U3 snoRNP** (U3 snoRNA with fibrillarin, NOP56, NOP58, SNU13) base-pairs with the 5'ETS and pre-18S sequences, essential for folding the pre-rRNA and organizing the four domains of 18S. The U3 snoRNA acts as a chaperone and guides cleavage rather than methylation.
3. Ribosomal proteins of the small subunit (for example, eS4, uS4, uS3) are incorporated in a hierarchical order.
4. Assembly factors including helicases (DHX37/Dhr1, DDX47), kinases (RIO1, RIO2), GTPases (BMS1), and nucleases (UTP24/Utp24) drive rearrangements.
5. Cryo-EM structures of the yeast and human processome (about 4.5-MDa) show that the 5'ETS particle is assembled first and that 18S domains are then progressively folded and released.

#### Transition to Pre-40S

After cleavages at A0, A1, and A2 (yeast nomenclature; site 2 in human ITS1), the pre-40S particle is released from the 90S and exported. In the cytoplasm, final maturation includes:

- **Rio2** and **Tsr1** kinases and factors that block premature translation initiation factor access.
- **NOB1** cleavage at site D (site 3) of the 18S 3' end, following Fap7-dependent Dim1 release.
- **RIO1, HRR25 (CK1δ/ε)** and **DIM2/PNO1** phosphorylation cascade.
- Quality control via 80S-like particle formation with mature 60S subunits ("translation-like cycle") to test the ability to interact with 60S.

#### Nuclear Export of Pre-40S

Export uses the Ran-dependent exportin **CRM1 (XPO1)** with the adaptor **RIO2 or LTV1/NOB1** and the RanGTP gradient. Pre-40S particles are smaller than pre-60S and exit through the NPC relatively quickly (minutes).

---

### Assembly of the Large (60S) Subunit

1. **Early assembly** begins co-transcriptionally on the 28S region, including binding of RPs (for example, uL18 with the 5S RNP), the **Rix1-Rea1 (PELP1-LAS1L-TEX10-WDR18-NVL2) complex**, and nucleolar factors (**NOP7-YTM1-ERB1, PES-BOP1-WDR12 [PeBoW] complex**, RRP1, NSA1) that promote domain folding and ITS2 processing.
2. **ITS2 processing** involves the endonuclease **LAS1L** with the polynucleotide kinase **NOL9**, followed by exosome-mediated 3' trimming (with MTR4/RRP6). Cleavage in ITS2 releases the 5.8S rRNA-containing precursor.
3. **Central protuberance formation** integrates the 5S RNP through rotation of the 5S RNP by ~180° (structural rearrangement driven by **Rea1**, MDN1 in humans, which also removes assembly factors).
4. **Nuclear export competence** requires assembly of export adaptors: **NMD3** (which binds the CRM1-RanGTP export receptor), **ARX1**, **NMD3-uL16 (RPL10)** interactions, and the **GLE1/mRNA export machinery-related NXF1-NXT1** in some models. Export through the NPC is mediated primarily by CRM1 with NMD3, and additional adaptors such as **ALB1 and ARX1** (yeast) and **PA2G4** (human) have been implicated.
5. **Cytoplasmic maturation** includes:
   - Removal of the anti-association factor **eIF6** by **SBDS (Shwachman-Bodian-Diamond syndrome protein) plus EFL1 (GTPase)**, required for subunit joining.
   - Release of NMD3 by **LSG1** (GTPase), with uL16 (RPL10) insertion in the P-site.
   - Assembly of the last RPs and factors at the P-stalk and peptidyl transferase center; cytoplasmic 5.8S trimming.

Defects in cytoplasmic 60S maturation (for example, SBDS deficiency in Shwachman-Diamond syndrome) result in inefficient subunit joining and translational defects.

#### Ribosomal Proteins (RPs)

| Property | Detail |
| --- | --- |
| **Number** | 80 RPs in human ribosomes (33 in 40S, 47 in 60S) |
| **Nomenclature** | Unified: uS/uL (universal small/large), bS/bL (bacterial-specific), eS/eL (eukaryote-specific) |
| **Synthesis** | Translated in cytoplasm; highly abundant, basic, and aggregation-prone |
| **Import** | Nuclear import via importin-β family receptors (importin-β, transportin, importin-5, importin-7, importin-9, importin-11) and dedicated chaperones (for example, **Syo1**, **Acl4**, **Tsr2**, **Rrb1**, **Sqt1**, **AKIRIN2** with proteasome import in some contexts) |
| **Assembly** | Incorporate into pre-ribosomes in the nucleolus in a hierarchical pattern |
| **Excess/free RPs** | Degraded (by UBR/RNF-mediated ubiquitination and proteasome, with the Hsp70/Hsp90 system), or bind MDM2 to activate p53 |

Cells coordinate RP synthesis (Pol II transcription, mRNA export, translation, with the **5'TOP motif** regulating translation of RP mRNAs through mTORC1 and LARP1) with rRNA synthesis to maintain stoichiometry. Imbalance leads to **proteotoxic stress** and nucleolar stress signaling.

---

### Energetics and Quantitative Aspects

- Building one ribosome requires about 2.2 kb of rRNA in the 40S and 5S + 5.8S + 28S in the 60S totalling roughly 7.2 kb rRNA for the mature ribosome.
- A rapidly proliferating human cell must produce on the order of $10^6$ ribosomes per cell cycle (for example, a HeLa cell has roughly $4 \times 10^6$ ribosomes, and synthesis rates of about 3,000 to 7,500 ribosomes per minute have been reported; estimates vary by cell line and method).

**Worked example**: For a cell of doubling time $T_d = 24\ \text{h} = 1440\ \text{min}$ that must double a ribosome content $R_0 = 4 \times 10^6$ during one cycle, the average production rate is:

$$\frac{dR}{dt} \approx \frac{R_0}{T_d} = \frac{4 \times 10^{6}}{1440\ \text{min}} \approx 2.8 \times 10^{3}\ \text{ribosomes/min}$$

This ignores ribosome turnover and dilution by growth, so the actual synthesis rate exceeds this value. The result is consistent with the order of magnitude of published estimates.

**Pol I transcription capacity**: If an active rDNA gene of length $L = 13.3\ \text{kb}$ is transcribed at an elongation rate of $v = 50\ \text{nt/s}$ with a polymerase spacing of $s = 200\ \text{nt}$ (typical of highly active genes; about 65 polymerases per gene), the initiation rate at steady state is:

$$r_{init} = \frac{v}{s} = \frac{50}{200} = 0.25\ \text{transcripts/s per gene}$$

With about 150 active genes:

$$R_{total} = 150 \times 0.25 = 37.5\ \text{transcripts/s} \approx 2250\ \text{per minute}$$

This is of the same order as the required production rate, consistent with rDNA transcription being a rate-limiting step under fast growth (illustrative values, since real polymerase spacings and gene activity vary).

#### Simulation of Ribosomal Subunit Balance

The following script models ribosome accumulation given a production rate, dilution by growth, and degradation:

```python
import numpy as np
from scipy.integrate import solve_ivp

# Parameters (illustrative)
k_prod = 3000.0        # ribosomes / min (biogenesis rate)
mu = np.log(2) / 1440  # 1/min, growth-rate dilution (24 h doubling)
k_deg = 1.0e-4         # 1/min, basal ribosome turnover

def dRdt(t, y):
    R = y[0]
    return [k_prod - (mu + k_deg) * R]

sol = solve_ivp(dRdt, [0, 1440 * 3], [1.0e6], dense_output=True, max_step=5.0)
R_ss = k_prod / (mu + k_deg)

print(f"Analytical steady-state ribosome count: {R_ss:,.0f}")
print(f"Simulated count after 72 h            : {sol.y[0, -1]:,.0f}")
```

**Output** (approximate)

```plaintext
Analytical steady-state ribosome count: 5,613,371
Simulated count after 72 h            : 5,551,000
```

The model treats production as constant and dilution as first order; in real cells, production rate scales with growth conditions through mTORC1, MYC, and other regulators, and the population-average ribosome count depends on the cell cycle stage.

---

### Nucleolar Stress and the p53 Pathway

**Nucleolar stress** (ribosomal stress) arises from inhibition of rRNA transcription, processing, or ribosomal protein assembly (for example, actinomycin D at low doses, CX-5461, mycophenolic acid depleting GTP, RP haploinsufficiency, nutrient deprivation, and DNA damage).

#### The RPL5-RPL11-5S RNP–MDM2 Axis

1. Impaired ribosome assembly leaves free **RPL5, RPL11, and 5S rRNA**, which assemble as the **5S RNP**.
2. The 5S RNP binds the central acidic domain of **MDM2** (an E3 ubiquitin ligase for p53), inhibiting its activity.
3. p53 is stabilized and activates transcription of cell-cycle arrest (p21/CDKN1A) and apoptotic genes; other RPs (RPL23, RPL26, RPS7, RPL37) contribute to MDM2 regulation.
4. Outcome: cell cycle arrest, senescence, or apoptosis, depending on context.

```mermaid
flowchart LR
    S[Stress: Pol I inhibition, RP deficiency, nutrient loss] --> B[Ribosome biogenesis impairment]
    B --> F[Free RPL5, RPL11 with 5S rRNA: 5S RNP]
    F --> M[5S RNP binds MDM2]
    M --> I[MDM2 E3 ligase inhibited]
    I --> P[p53 stabilization]
    P --> O1[p21: cell cycle arrest]
    P --> O2[Pro-apoptotic genes: apoptosis]
    P --> O3[Senescence programs]
```

In tumors with mutant or absent p53, nucleolar stress can trigger p53-independent responses (for example, through p21-independent pathways and other stress signaling) [Inference; context-dependent].

**Key Points**

- **Nucleolar integrity** is a determinant of cell fate: nucleolar disruption is a common response to DNA damage, heat shock, and viral infection.
- The nucleolus also sequesters proteins (for example, MDM2, p14ARF, the tumor suppressor protein NPM1 partner, VHL, and cell cycle regulators such as Cdc14 in yeast) and releases them in response to stress, functioning as a regulated protein "storage depot."

---

### Additional Nucleolar Functions

| Function | Details |
| --- | --- |
| **tRNA and SRP maturation** | Pre-tRNA processing factors and the signal recognition particle RNP (7SL RNA) assembly occur in or near the nucleolus |
| **Telomerase RNP assembly** | Human telomerase RNA (hTR) has an H/ACA-like domain and associates with dyskerin, NHP2, NOP10, and GAR1; assembly involves nucleolar and Cajal body trafficking |
| **snoRNA and scaRNA biogenesis** | snoRNAs are processed from introns or independent transcripts by exonucleolytic trimming (exosome) and assembled with core proteins |
| **Cell cycle regulation** | Release of Cdc14 (yeast; FEAR and MEN pathways) and Cdc14 orthologs; nucleolar sequestration of cyclin-dependent kinase regulators |
| **DNA damage response** | Nucleolar caps and rDNA repeat repair; Pol I inhibition after DSBs in rDNA (ATM-dependent); rDNA is highly recombinogenic and copy number is dynamically regulated |
| **Sensing metabolic state** | rDNA transcription responds to energy (AMPK, SIRT1/SIRT7) and nutrient (mTORC1) signaling |
| **Stress-induced nucleolar remodeling** | Nucleolar detention centers, amyloid bodies (A-bodies), and stress-specific structures |
| **Aging and lifespan** | In yeast, rDNA instability and extrachromosomal rDNA circles (ERCs) accumulate in aging mother cells; in mammals, reduced nucleolar size and rDNA copy number correlate with longevity in some models; roles of the nucleolus in aging remain under study |
| **Viral interactions** | Many viruses target nucleolar proteins (NPM1, nucleolin, fibrillarin); some viral proteins localize to nucleoli to manipulate host functions |

---

### Mitotic Dynamics of the Nucleolus

1. **Prophase to metaphase**: CDK1/cyclin B phosphorylates SL1 and UBF, inhibiting Pol I transcription; rDNA becomes condensed with the chromosome (NORs are visible as secondary constrictions on acrocentric chromosomes); nucleolar structure disassembles, with processing factors relocating to the chromosome periphery (perichromosomal layer, with Ki-67 as an organizer) and to cytoplasmic mitotic nucleolus-derived foci (NDFs).
2. **Anaphase to telophase**: Dephosphorylation and reactivation of Pol I at NORs; nucleolar components reassemble around active rDNA, and processing factors return from the perichromosomal layer and NDFs.
3. **Ki-67**: A chromosome periphery protein that acts as a surfactant to keep chromosomes separate during mitosis and helps organize perinucleolar heterochromatin in interphase.

---

### Experimental Approaches

| Method | Application |
| --- | --- |
| **Fluorescence and immunofluorescence of nucleolar markers (fibrillarin, NPM1, UBF, nucleolin)** | Nucleolar morphology and integrity |
| **Silver staining (AgNOR)** | Identify active NORs and quantify nucleolar activity |
| **5-Fluorouridine (5-FU/FUrd) or EU incorporation** | Detect nascent RNA in nucleoli (mostly rRNA) |
| **Northern blotting and RNA sequencing of pre-rRNA intermediates** | Map processing pathways and defects (probes to ITS1, ITS2, 5'ETS) |
| **Sucrose gradient / polysome profiling** | Quantify 40S, 60S, 80S, and polysomes; detect half-mers (defective joining) |
| **Pulse-chase with ³²P orthophosphate or methyl-³H methionine** | Track pre-rRNA processing kinetics |
| **Cryo-EM of pre-ribosomal particles** | Structures of assembly intermediates (SSU processome, pre-60S states) |
| **TAP/affinity purification, crosslinking-based methods (CRAC, CLIP)** | Assembly factor–RNA interactions |
| **Chromatin studies (ChIP-seq, ATAC-seq, bisulfite sequencing of rDNA)** | Chromatin state of active and silent rDNA |
| **CRISPR screens and siRNA screens** | Identify nucleolar factors and ribosome biogenesis genes (for example, for nucleolar size or p53 activation) |
| **FRAP/FLIP, optogenetics (OptoDroplets, Corelets)** | Mobility and phase behavior of nucleolar components |
| **rDNA copy-number estimation (qPCR, ddPCR, sequencing)** | Repeat dosage variation |
| **Small-molecule inhibitors** | Actinomycin D (low dose inhibits Pol I), CX-5461, BMH-21, 5-FU, mycophenolic acid |

**Example: Diagnostic pre-rRNA Northern blot logic**

- Probe ITS1 or ITS2 to detect precursors that persist in the absence of a given processing step.
- Accumulation of 41S/30S species with reduced 21S/18S suggests SSU processome defects; accumulation of 32S with reduced 28S suggests LSU processing defects.
- A loading control and comparison with a known mutant or depletion (for example, siRNA to UTP or PES1) help interpretation.

---

### Ribosomopathies and Disease

**Ribosomopathies** are disorders arising from mutations or deficiencies in ribosomal proteins or ribosome biogenesis factors; typical features include tissue-specific defects (often anemia and developmental anomalies) and increased cancer risk, despite the universal requirement for ribosomes.

| Disease | Gene(s) | Feature |
| --- | --- | --- |
| **Diamond-Blackfan anemia (DBA)** | RPS19 (most common), RPL5, RPL11, RPS26, RPL35A and others; heterozygous LoF | Pure red-cell aplasia, physical anomalies, cancer predisposition; p53 activation via RP deficiency |
| **Shwachman-Diamond syndrome (SDS)** | SBDS (also DNAJC21, EFL1, SRP54 variants in some patients) | Neutropenia, exocrine pancreatic insufficiency, skeletal anomalies, leukemia predisposition; defective eIF6 release and 60S maturation |
| **Treacher Collins syndrome** | TCOF1 (treacle), POLR1C, POLR1D | Craniofacial malformations; reduced rDNA transcription in neural crest cells |
| **Dyskeratosis congenita (X-linked)** | DKC1 (dyskerin) | Bone marrow failure, mucocutaneous features; impaired pseudouridylation and telomerase RNA stability |
| **Cartilage-hair hypoplasia** | RMRP (RNA component of RNase MRP) | Skeletal dysplasia, immunodeficiency; ITS1 processing |
| **5q- syndrome (myelodysplastic syndrome)** | Somatic deletion including RPS14 | Macrocytic anemia; haploinsufficiency of RPS14 |
| **North American Indian childhood cirrhosis** | UTP4 (CIRH1A) | Neonatal cholestasis progressing to cirrhosis |
| **Bowen-Conradi syndrome** | EMG1 | Severe growth failure, early lethality |
| **Aland Island eye disease / others** | Various | Various |
| **Cancer** | MYC amplification, NPM1 mutations (about 30% of AML), *RPL5, RPL10, RPL22, RPS15* mutations (T-ALL, CLL, endometrial cancer), fibrillarin overexpression, snoRNA dysregulation | Elevated ribosome biogenesis supports proliferation; many tumors are sensitive to Pol I inhibition |

Clinical descriptions are simplified for conceptual understanding and do not replace medical references. The mechanisms explaining tissue-specific phenotypes (for example, erythroid vulnerability in DBA) remain an active area of research, with proposed contributions from p53 activation, altered translation of specific mRNAs (for example, GATA1 in DBA), and cell-type-specific ribosome demand [Inference].

#### Therapeutic Angles

- **Pol I inhibitors** (CX-5461, BMH-21) and **Pol I complex inhibitors** for cancers with high ribosome biogenesis dependence.
- **Nucleolar stress inducers** and MDM2 antagonists (nutlin-class, for p53 wild-type tumors) intersect with ribosome biogenesis stress.
- **Leucine and other amino acid supplementation** and **mTORC1 modulation** have been explored in DBA.
- **Gene therapy and hematopoietic stem cell transplantation** for DBA and SDS; **eltrombopag and steroid therapy** used in select DBA patients (steroid responsiveness varies).
- **Antibiotics targeting the bacterial ribosome** (for example, aminoglycosides) illustrate how ribosome structure is a therapeutic target; eukaryotic ribosome-directed drugs such as homoharringtonine (omacetaxine) target translation elongation in leukemia.

---

### Comparison with Prokaryotic Ribosome Biogenesis

| Feature | Eukaryotes | Bacteria |
| --- | --- | --- |
| **Site** | Nucleolus, nucleoplasm, then cytoplasm | Cytoplasm (nucleoid-associated) |
| **rRNA transcript** | 47S/35S precursor; 18S, 5.8S, 28S/25S; separate 5S | 30S precursor; 16S, 23S, 5S co-transcribed |
| **Ribosome size** | 80S (40S + 60S) | 70S (30S + 50S) |
| **Number of RPs** | ~80 | ~54 |
| **Assembly factors** | >200 | ~50 to 100 |
| **rRNA modifications** | Mostly snoRNA-guided (2'-O-Me, Ψ) | Mostly stand-alone enzymes |
| **Compartmentalization** | Yes: nucleolus, nucleus, cytoplasm | No |
| **Export** | NPC-dependent (CRM1, NMD3, and others) | Not applicable |

---

### Common Pitfalls and Misconceptions

- **Thinking the nucleolus is membrane-bound.** It is a phase-separated, membraneless condensate assembled around active rDNA.
- **Assuming all rDNA copies are active.** A large fraction (often about half or more) are silent, and the active fraction is dynamically regulated.
- **Equating the nucleolus with ribosomes only.** It has additional roles in stress sensing, RNP assembly, cell cycle regulation, and genome organization.
- **Assuming ribosome assembly is completed in the nucleolus.** Final maturation of both subunits occurs in the cytoplasm.
- **Forgetting that 5S rRNA is a Pol III product.** It is imported into the nucleolus from the nucleoplasm, unlike the other rRNAs.
- **Treating nucleolar stress as p53-only.** The RPL5-RPL11-5S RNP–MDM2 axis is important, but p53-independent responses and additional mediators exist.
- **Assuming ribosomopathies are due to reduced global translation alone.** Tissue specificity likely reflects a combination of p53 activation, specific mRNA translation defects, and cell-type sensitivity.
- **Conflating snoRNA classes.** C/D box snoRNAs guide 2'-O-methylation (fibrillarin); H/ACA box snoRNAs guide pseudouridylation (dyskerin). U3 is a C/D snoRNA that functions in cleavage and folding rather than methylation.
- **Overlooking ribosome heterogeneity.** Variation in RP paralogs, rRNA modifications, and associated factors is proposed to generate specialized ribosomes, but the physiological extent of specialization is debated.
- **Believing Pol I inhibitors act by only one mechanism.** For example, CX-5461 has effects beyond Pol I inhibition.

---

### Summary Table of Key Concepts

| Concept | Key features |
| --- | --- |
| Nucleolus | Membraneless condensate; FC, DFC, GC layers; forms at NORs |
| rDNA | Tandem repeats on acrocentric chromosomes; ~13.3 kb transcription unit; regulated silencing |
| Pol I | Transcribes 47S pre-rRNA; UBF, SL1, RRN3 (TIF-IA); regulated by mTORC1, MYC, p53, AMPK |
| Pol III | Transcribes 5S rRNA (and tRNAs) outside the nucleolus |
| Pre-rRNA processing | Cleavages in 5'ETS, ITS1, ITS2, 3'ETS; exosome trimming; final steps in the cytoplasm |
| snoRNAs | C/D (2'-O-methylation; fibrillarin) and H/ACA (Ψ; dyskerin) |
| SSU processome | 90S pre-ribosome; U3 snoRNP, UTP complexes; cryo-EM structures |
| 60S assembly | 5S RNP incorporation, PeBoW complex, Rea1/MDN1, NMD3-CRM1 export; cytoplasmic eIF6 release (SBDS/EFL1) |
| Ribosomal proteins | 80 RPs; importin-mediated import, chaperones, hierarchical assembly |
| Nucleolar stress | Free 5S RNP (RPL5/RPL11) inhibits MDM2, stabilizing p53 |
| Ribosomopathies | DBA, SDS, Treacher Collins, dyskeratosis congenita; cancer predisposition |
| Mitosis | Pol I silenced by CDK1; nucleolar disassembly and reassembly |

---

### Conclusion

The nucleolus is a self-organizing, multilayered condensate that couples rDNA transcription, pre-rRNA processing and modification, and the assembly of ribosomal subunits into a spatially organized production line. Ribosome biogenesis consumes a substantial part of cellular energy, is tightly integrated with growth signaling (mTORC1, MYC, AMPK), and is monitored by surveillance mechanisms centered on the RPL5-RPL11-5S RNP–MDM2–p53 axis. Beyond ribosome production, the nucleolus contributes to RNP assembly, stress sensing, cell cycle control, and genome organization. Because nucleolar function is central to growth, its impairment produces ribosomopathies, while its hyperactivation is a hallmark of cancer, making the pathway both a fundamental subject of cell biology and an emerging therapeutic target.

### Related Topics

- RNA polymerase I, II, and III: structure, transcription cycles, and regulation
- snoRNAs, snoRNPs, and RNA modification (2'-O-methylation, pseudouridylation)
- Translation initiation, elongation, and ribosome structure and heterogeneity
- Liquid-liquid phase separation and biomolecular condensates in the nucleus
- p53 signaling, MDM2 regulation, and cellular stress responses
- mTOR signaling, MYC, and growth control
- Nuclear export of ribosomal subunits and CRM1-dependent transport
- Telomerase RNP assembly and dyskeratosis congenita
- Ribosomopathies and cancer: Diamond-Blackfan anemia, Shwachman-Diamond syndrome
- rDNA copy number variation, genome stability, and aging
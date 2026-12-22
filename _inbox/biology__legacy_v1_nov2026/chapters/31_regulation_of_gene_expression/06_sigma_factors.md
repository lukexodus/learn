## Sigma Factors


### Introduction and Scope

**Sigma factors (σ)** are dissociable protein subunits of bacterial RNA polymerase (RNAP) that confer promoter-specific recognition on the enzyme. The catalytic **core enzyme** (subunits α₂ββ′ω) can synthesize RNA but cannot initiate specifically at promoters. Association of a σ factor with the core produces the **holoenzyme** (α₂ββ′ωσ), which recognizes promoter DNA, melts a short stretch of the helix, and begins transcription. Because bacteria encode multiple σ factors that recognize different promoter sequences, **competition among σ factors for a limited pool of core RNAP** is a central mechanism of global gene regulation.

Quantitative values (cellular copy numbers, binding constants, rate constants, promoter consensus conservation) vary with species, strain, growth phase, and assay and should be read as representative rather than universal.

**Key Points**

- σ factors direct RNAP to specific promoters and are required for transcription initiation in bacteria.
- Most bacteria have one *housekeeping* σ (σ⁷⁰ family, group 1) and several *alternative* σ factors that reprogram transcription in response to stress, development, or environmental change.
- Regulation occurs at the level of σ synthesis, stability, activity (anti-σ factors, regulated proteolysis, regulated intramembrane proteolysis), and competition for core RNAP.
- σ factors are released from the transcription complex after promoter escape in many cases, though retention during early elongation occurs and can influence pausing.
- Archaea and eukaryotes use functionally analogous (but non-homologous) general transcription factors, such as TBP/TFB and TFIID/TFIIB.

### Core RNAP and Holoenzyme Architecture

#### Subunit Composition

| Component | Gene (*E. coli*) | Copies | Role |
| --- | --- | --- | --- |
| α (alpha) | *rpoA* | 2 | Assembly scaffold; α C-terminal domain (αCTD) contacts UP elements and activators |
| β (beta) | *rpoB* | 1 | Forms part of the active-site cleft; target of rifampicin |
| β′ (beta prime) | *rpoC* | 1 | Forms the other half of the cleft; binds DNA and the σ coiled-coil region |
| ω (omega) | *rpoZ* | 1 | Assists β′ assembly and stability |
| σ (sigma) | *rpoD* (σ⁷⁰) and others | 1 | Promoter recognition, DNA melting, and initiation |

#### Holoenzyme Formation

The σ factor binds across the core enzyme, contacting the β′ clamp coiled-coil, the β flap, and the β protrusion. This positions σ domains to read the promoter −35 and −10 elements and to hold the nontemplate strand in the melted bubble. Free σ⁷⁰ adopts a compact conformation in which region 1.1 occludes the DNA-binding surface, so free σ binds DNA weakly. Core binding rearranges the domains to the extended, DNA-binding-competent conformation.

### The σ⁷⁰ Family

#### Classification

Bacterial σ factors fall into two evolutionarily distinct families:

- **σ⁷⁰ family**: the large majority of σ factors. Named for the 70 kDa *E. coli* housekeeping factor.
- **σ⁵⁴ family (σᴺ, RpoN)**: structurally and mechanistically unrelated to σ⁷⁰.

The σ⁷⁰ family is subdivided by domain content:

| Group | Description | Examples |
| --- | --- | --- |
| Group 1 | Essential, primary (housekeeping) σ; contains region 1.1 | σ⁷⁰ (RpoD, *E. coli*), SigA (*B. subtilis*) |
| Group 2 | Nonessential, closely related to group 1; lacks region 1.1; often stationary phase | σˢ (RpoS, *E. coli*) |
| Group 3 | Specialized, more divergent; regulons for heat shock, flagellar synthesis, sporulation | σ³² (RpoH), σ²⁸ (FliA), SigB, SigF, SigE, SigG, SigK |
| Group 4 | Extracytoplasmic function (ECF) σ factors; smallest, lacking regions 1 and 3 | σ²⁴ (RpoE), SigW, SigV |

Grouping criteria are based on sequence conservation and domain organization, and group boundaries are conventions rather than sharp natural divisions.

#### Conserved Regions and Domains

σ⁷⁰ family members contain up to four conserved regions, which are mapped to structural domains:

| Region | Domain | Function |
| --- | --- | --- |
| 1.1 | σ₁.₁ | Autoinhibition of free σ; helps position DNA in the holoenzyme (group 1 only) |
| 1.2 | σ₂ (N-terminal part) | Discriminator recognition (binds nucleotides immediately downstream of −10) |
| 2.1 | σ₂ | Core RNAP binding (binds β′ coiled-coil) |
| 2.2 | σ₂ | Core binding |
| 2.3 | σ₂ | DNA melting; aromatic residues flip out and capture nontemplate bases |
| 2.4 | σ₂ | Recognition of the −10 element (nontemplate strand, in single-stranded form) |
| 3.0/3.1 | σ₃ | Binds the extended −10 TG motif; contributes to the "σ finger" linker |
| 3.2 | σ linker | The σ finger (region 3.2) inserts into the RNA exit channel and the active-site cleft; promotes initiation and constrains early RNA |
| 4.1 | σ₄ | Recognition of the −35 element (helix-turn-helix) |
| 4.2 | σ₄ | Binds −35 DNA; contacts activators (for example, CAP and λ cI) |

#### Promoter Elements Recognized by σ⁷⁰

$$\text{Promoter} = \text{UP element} - (\text{−35}) - \text{spacer} - (\text{−10}) - (\text{discriminator}) - (+1)$$

| Element | Typical consensus (σ⁷⁰, *E. coli*) | Recognized by |
| --- | --- | --- |
| UP element | A/T-rich, upstream of −35 | αCTD |
| −35 element | 5′-TTGACA-3′ | σ region 4.2 |
| Spacer | 17 ± 1 bp | Spacing modulates promoter strength |
| Extended −10 | 5′-TGn-3′ immediately upstream of −10 | σ region 3.0 |
| −10 element (Pribnow box) | 5′-TATAAT-3′ | σ regions 2.3–2.4 |
| Discriminator | G-rich region between −10 and +1 | σ region 1.2 |
| +1 (transcription start) | Usually a purine, typically 7 ± 1 bp downstream of −10 | Active site |

Very few natural promoters match the consensus exactly. Promoter strength reflects a balance between how tightly holoenzyme binds and how quickly it escapes the promoter, and promoter sequences are tuned for regulatory needs rather than maximum strength.

### Transcription Initiation Cycle

1. **Closed complex (RPc)**: Holoenzyme binds duplex promoter DNA, recognizing −35 and −10 elements.
2. **Isomerization to open complex (RPo)**: The DNA bends into the active-site cleft, the DNA near −11 to +2 is melted (a ~13-nt transcription bubble forms), and the template strand is placed in the active site. Region 2.3 aromatic residues capture the flipped-out nontemplate adenine at −11.
3. **Initial transcription and abortive initiation**: RNAP synthesizes short RNAs (typically 2–9 nt) while remaining at the promoter, in a "scrunching" process that pulls downstream DNA into the enzyme. Many short transcripts are released as abortive products.
4. **Promoter escape**: When the RNA reaches roughly 9–12 nt, the σ finger is displaced, RNAP breaks contacts with the promoter, and the elongation complex forms.
5. **σ release or retention**: σ is often (but not always) released from the elongation complex. Retained σ can mediate σ-dependent promoter-proximal pausing at −10-like sequences.

```mermaid
flowchart LR
    A["Core RNAP + σ"] --> B["Holoenzyme"]
    B --> C["Closed complex RPc: binds -35 and -10"]
    C --> D["Open complex RPo: ~13 nt bubble"]
    D --> E["Initial transcription: scrunching, abortive RNAs"]
    E --> F["Promoter escape: σ finger displaced"]
    F --> G["Elongation complex"]
    G --> H["σ released or retained"]
    H --> A
```

The overall rate of initiation can be described with a simple two-step model:

$$R + P \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} RP_c \xrightarrow{k_2} RP_o$$

where $R$ is RNAP holoenzyme, $P$ is promoter DNA, $RP_c$ is the closed complex, and $RP_o$ is the open complex. The apparent second-order rate constant for open complex formation is:

$$k_{obs} = \frac{k_2}{K_B}, \quad K_B = \frac{k_{-1}+k_2}{k_1}$$

Real promoters usually involve multiple intermediates, so this two-step form is a simplification.

### The Housekeeping σ Factor

In *E. coli*, **σ⁷⁰ (RpoD)** transcribes most genes during exponential growth, including ribosomal RNA, ribosomal proteins, and metabolic enzymes. In *B. subtilis*, **SigA** has the same role. Housekeeping σ is typically the most abundant σ factor in growing cells.

### Alternative σ Factors

Alternative σ factors redirect core RNAP to **regulons**, which are sets of genes sharing a recognized promoter motif and a common physiological function.

#### Alternative σ Factors in *E. coli*

| σ factor | Gene | Family/group | Trigger | Regulon function | Promoter motifs (approx. consensus) |
| --- | --- | --- | --- | --- | --- |
| σ⁷⁰ | *rpoD* | σ⁷⁰ group 1 | Exponential growth | Housekeeping | −35 TTGACA, −10 TATAAT |
| σˢ (σ³⁸) | *rpoS* | σ⁷⁰ group 2 | Stationary phase, osmotic stress, acid stress | General stress response | −10 CTATACT-like; weak −35 dependence |
| σ³² (σᴴ) | *rpoH* | σ⁷⁰ group 3 | Heat shock, misfolded proteins | Chaperones (DnaK, GroEL), proteases | −35 CTTGAA, −10 CCCCATNT |
| σ²⁴ (σᴱ) | *rpoE* | σ⁷⁰ group 4 (ECF) | Envelope stress, unfolded outer membrane proteins | Envelope repair, *rpoH* expression | −35 GAACTT, −10 TCTGA |
| σ²⁸ (σᶠ) | *fliA* | σ⁷⁰ group 3 | Flagellar assembly checkpoint | Late flagellar and chemotaxis genes | −35 TAAA, −10 GCCGATAA |
| σ⁵⁴ (σᴺ) | *rpoN* | σ⁵⁴ family | Nitrogen limitation | Nitrogen assimilation, other regulons | −24 GG, −12 GC |
| σ¹⁹ (FecI) | *fecI* | σ⁷⁰ group 4 (ECF) | Ferric citrate | Iron transport | Species-specific |

Consensus sequences listed are approximate and vary among sources.

#### Alternative σ Factors in *B. subtilis*

*B. subtilis* encodes about 17–18 σ factors. Representative examples:

| σ factor | Function |
| --- | --- |
| SigA | Housekeeping |
| SigB | General stress response (regulated by a partner-switching cascade) |
| SigD | Flagella, motility, chemotaxis, autolysins |
| SigE, SigF, SigG, SigK | Sporulation (SigF and SigE in the forespore and mother cell early, SigG in the forespore late, SigK in the mother cell late) |
| SigH | Stationary-phase and early sporulation genes |
| SigL | σ⁵⁴-type factor (levan and arginine catabolism) |
| SigM, SigW, SigX, SigV, SigY, SigZ | ECF σ factors for cell envelope stress |

### σ⁵⁴ Family

σ⁵⁴ (σᴺ, RpoN) is structurally and evolutionarily unrelated to the σ⁷⁰ family and has a distinct mechanism.

- Recognizes promoters with conserved elements at −24 (GG) and −12 (GC), different from the −35/−10 of σ⁷⁰.
- Forms a **stable closed complex** that cannot spontaneously isomerize to the open complex.
- Requires an **enhancer-binding protein (EBP)**, a member of the AAA+ ATPase family (for example NtrC/NifA), which binds distant upstream activator sequences (UAS, 70–150 bp upstream) and uses ATP hydrolysis to remodel σ⁵⁴ and drive open-complex formation.
- DNA looping (often assisted by the architectural protein IHF) brings the EBP and the holoenzyme together.

```mermaid
flowchart TD
    A["RNAP-σ54 holoenzyme binds -24/-12 promoter"] --> B["Stable closed complex, inactive"]
    C["EBP (for example NtrC) binds upstream activator sequence"] --> D["Signal activates EBP: phosphorylation or ligand"]
    D --> E["EBP oligomerizes into AAA+ ring"]
    E --> F["DNA looping, often aided by IHF"]
    B --> F
    F --> G["ATP hydrolysis remodels σ54 region I"]
    G --> H["Open complex forms"]
    H --> I["Transcription initiation"]
```

**Example: Nitrogen regulation in *E. coli***

Under nitrogen limitation, the sensor kinase NtrB phosphorylates NtrC. Phosphorylated NtrC oligomerizes at enhancer sites upstream of *glnAp2* (encoding glutamine synthetase) and activates σ⁵⁴-RNAP through ATP hydrolysis. When nitrogen is plentiful, NtrB acts as a phosphatase and NtrC remains inactive.

### Extracytoplasmic Function (ECF) σ Factors

ECF σ factors are the most numerous and diverse σ⁷⁰ family group. They are small (~20 kDa), contain only regions 2 and 4, and typically respond to extracellular or envelope signals.

- Their genes are often co-transcribed with a gene for an **anti-σ factor** (frequently a membrane-anchored protein).
- Many ECF σ factors are autoregulated, so signal-induced activation amplifies its own expression.
- ECF classification is based on phylogeny, with dozens of subgroups defined by sequence, domain architecture, and genomic context.

### Regulation of σ Factor Activity

#### Levels of Control

| Level | Mechanism | Example |
| --- | --- | --- |
| Transcription | Regulated promoters for σ genes | *rpoS* induced in stationary phase; *rpoH* promoters induced by heat |
| Translation | Small RNAs and RNA thermometers | *rpoS* translation stimulated by sRNAs DsrA, RprA, and ArcZ (with Hfq); *rpoH* mRNA thermometer |
| Proteolysis | Targeted degradation by ATP-dependent proteases | RpoS degraded by ClpXP via the adaptor RssB; σ³² degraded by FtsH |
| Anti-σ factors | Direct sequestration of σ | FlgM–σ²⁸; RseA–σᴱ; Rsd–σ⁷⁰ |
| Regulated intramembrane proteolysis | Sequential cleavage of anti-σ in the membrane | RseA cleaved by DegS and RseP |
| Partner switching | Phosphorylation-dependent anti-σ/anti-anti-σ interactions | SigB cascade (RsbW, RsbV) |
| Competition for core | Concentration, affinity for core, and accessory factors | 6S RNA, Crl, ppGpp/DksA, Rsd |

#### Anti-σ Factors and Anti-anti-σ Factors

An **anti-σ factor** binds σ directly and prevents it from forming a productive holoenzyme or from binding promoter DNA. An **anti-anti-σ factor** binds the anti-σ and releases σ.

**Example: FlgM and σ²⁸ (*Salmonella*/*E. coli*)**

Flagellar regulation is coupled to assembly:

1. Early genes (flhDC) activate middle genes, which encode the hook-basal body and the anti-σ factor **FlgM**.
2. FlgM binds σ²⁸ (FliA), inhibiting transcription of late flagellar genes.
3. When the hook-basal body is completed, the type III secretion system secretes FlgM out of the cell.
4. Free σ²⁸ activates late genes (flagellin, motor, chemotaxis).

This is a checkpoint in which structural assembly directly controls gene expression.

**Example: Regulated intramembrane proteolysis of RseA (σᴱ)**

1. Unfolded outer membrane proteins (OMPs) accumulate in the periplasm (envelope stress).
2. The OMP C-terminal motifs activate the periplasmic protease **DegS**, which makes the first cleavage of the anti-σ factor **RseA**.
3. The intramembrane protease **RseP (YaeL)** makes the second cleavage within the membrane.
4. Cytoplasmic proteases (for example ClpXP, with adaptor SspB) degrade the remaining RseA fragment, releasing σᴱ.
5. σᴱ directs transcription of envelope-repair genes and of its own operon.

```mermaid
flowchart TD
    A["Envelope stress: unfolded OMPs accumulate"] --> B["DegS activated; first cleavage of RseA"]
    B --> C["RseP second cleavage inside membrane"]
    C --> D["Cytoplasmic RseA fragment degraded by ClpXP"]
    D --> E["σE released"]
    E --> F["σE-RNAP transcribes envelope repair genes"]
    F --> G["rpoE operon autoinduced"]
```

**Example: Partner switching in the *B. subtilis* σᴮ general stress response**

Under non-stress conditions, the anti-σ factor RsbW binds σᴮ. RsbW is also a kinase that phosphorylates the anti-anti-σ factor RsbV, keeping it inactive. Under stress, phosphatases (RsbU for environmental stress, RsbP for energy stress) dephosphorylate RsbV. Unphosphorylated RsbV binds RsbW, freeing σᴮ to activate the general stress regulon.

#### Competition for Core RNAP

Core RNAP is limited relative to the total pool of σ factors. A simplified model treats σ factor $i$ as competing for core $E$:

$$E + \sigma_i \rightleftharpoons E\sigma_i, \quad K_{d,i} = \frac{[E][\sigma_i]}{[E\sigma_i]}$$

The fraction of core bound to σ factor $i$ is:

$$f_i = \frac{[\sigma_i]/K_{d,i}}{1 + \sum_j [\sigma_j]/K_{d,j}}$$

where $[\sigma_j]$ refers to free σ concentrations and $K_{d,j}$ are the dissociation constants for each σ. Housekeeping σ⁷⁰ has relatively high affinity for core and is abundant, so alternative σ factors typically must increase in concentration, be freed from anti-σ factors, or be assisted by accessory factors to compete effectively. In *E. coli*, σ⁷⁰ has a lower $K_d$ for core than most alternative σ factors, and σˢ binds core more weakly [approximate relationship, strain and assay dependent].

Several accessory factors shift the balance:

- **6S RNA**: A small RNA that mimics an open promoter and binds σ⁷⁰-holoenzyme, accumulating in stationary phase and reducing transcription from σ⁷⁰ promoters. During recovery from stationary phase, RNAP uses 6S RNA as a template to synthesize short product RNAs (pRNAs), releasing the enzyme.
- **Rsd**: Anti-σ⁷⁰ factor that binds free σ⁷⁰, increasing the effective supply of core for alternative σ factors during stationary phase.
- **ppGpp and DksA**: Stringent-response alarmones that bind RNAP, reduce transcription from rRNA promoters, and favor alternative σ factor activity.
- **Crl**: Chaperone-like protein that promotes σˢ association with core.

### The Stringent Response and σ Factor Competition

During amino acid starvation, uncharged tRNA in the ribosomal A site activates RelA to synthesize **ppGpp** (and pppGpp). Together with DksA, ppGpp binds RNAP at two sites and destabilizes open complexes at promoters (such as rRNA promoters) that form intrinsically short-lived open complexes. This frees core RNAP for alternative σ factors and shifts the transcriptional program from growth to survival.

### Sporulation as a σ Cascade: *Bacillus subtilis*

Sporulation involves a temporally ordered, compartment-specific σ factor cascade.

| Stage | σ factor | Compartment | Activation mechanism |
| --- | --- | --- | --- |
| Early | σᶠ (SigF) | Forespore | Anti-σ SpoIIAB released through partner switching (SpoIIAA–SpoIIE) |
| Early | σᴱ (SigE) | Mother cell | Pro-σᴱ cleaved by SpoIIGA, signaled from forespore (SpoIIR) |
| Late | σᴳ (SigG) | Forespore | Activated after engulfment, dependent on σᴱ-driven signals |
| Late | σᴷ (SigK) | Mother cell | Pro-σᴷ cleaved by SpoIVFB, signaled from forespore σᴳ products |

Each σ factor activates genes that lead to the next stage, and signals between compartments (cell–cell communication) couple the activation of σ factors in the two cells. This ensures developmental coordination.

```mermaid
flowchart TD
    A["Asymmetric division: forespore and mother cell"] --> B["σF active in forespore"]
    B --> C["Signal SpoIIR to mother cell"]
    C --> D["SpoIIGA cleaves pro-σE: σE active in mother cell"]
    D --> E["Engulfment of forespore"]
    E --> F["σG active in forespore"]
    F --> G["Signal to mother cell: SpoIVB, SpoIVFB cleaves pro-σK"]
    G --> H["σK active in mother cell"]
    H --> I["Mother cell lysis: mature spore released"]
```

### Heat Shock Response: σ³² as a Thermosensor Feedback Loop

The *E. coli* heat shock response illustrates multi-level σ regulation.

- **Translation**: A secondary structure in *rpoH* mRNA occludes the ribosome-binding site at low temperature. Higher temperature melts the structure and enhances translation (RNA thermometer).
- **Stability**: σ³² is normally unstable, degraded by the protease FtsH, and kept inactive by chaperones DnaK/DnaJ/GrpE, which bind σ³².
- **Feedback**: When misfolded proteins accumulate during heat stress, DnaK is titrated away from σ³². σ³² is stabilized and activates transcription of heat shock genes, including *dnaK*, *groEL*, and *ftsH*. As chaperone levels recover, DnaK again binds σ³² and promotes its degradation, closing the negative feedback loop.

### General Stress Response: σˢ (RpoS)

σˢ accumulates during entry into stationary phase and in response to osmotic, acid, and other stresses. Regulation is multi-layered:

| Level | Mechanism |
| --- | --- |
| Transcription | Induction of *rpoS* by ppGpp and other signals |
| Translation | Hfq-dependent sRNAs (DsrA, RprA, ArcZ) disrupt an inhibitory stem-loop in the *rpoS* 5′ UTR |
| Proteolysis | RssB (a response-regulator adaptor) delivers σˢ to ClpXP for degradation; stress inactivates RssB via anti-adaptors (IraP, IraM, IraD) |
| Competition | Crl, ppGpp, and low σ⁷⁰ activity favor σˢ-core interaction |

During exponential growth, σˢ is rapidly degraded (half-life on the order of minutes). During stress, its half-life increases substantially, and its concentration rises.

### Comparison with Archaeal and Eukaryotic Initiation

| Feature | Bacteria | Archaea | Eukaryotes (Pol II) |
| --- | --- | --- | --- |
| Promoter recognition | σ factor | TBP + TFB (TFIIB homolog) | TBP/TFIID + TFIIB + other GTFs |
| Core enzyme | α₂ββ′ω | Multi-subunit, Pol II-like | Multi-subunit Pol II |
| Open complex formation | Spontaneous (σ⁷⁰) or EBP-assisted (σ⁵⁴) | Spontaneous, assisted by TFE | TFIIH helicase/ATPase |
| Regulation | Alternative σ, anti-σ | Bacterial-like repressors and eukaryotic-like activators | Many activators, Mediator, chromatin |

σ factors are functionally analogous to TFIIB-like general factors and are **not homologous** to TBP or TFB.

### Experimental Approaches

| Method | Application |
| --- | --- |
| *In vitro* transcription with reconstituted holoenzyme | Test promoter specificity of individual σ factors |
| ChIP-seq / ChIP-chip for RNAP and σ | Genome-wide mapping of σ binding sites and regulons |
| RNA-seq in σ deletion or overexpression strains | Define regulon membership |
| Promoter–reporter fusions (*lacZ*, GFP, luciferase) | Quantify σ-dependent promoter activity |
| Pull-down, bacterial two-hybrid, co-IP | Identify σ–anti-σ interactions |
| Crystallography and cryo-EM | Holoenzyme and open-complex structures |
| Single-molecule FRET and footprinting | Dynamics of open complex formation, σ release |
| Bioinformatic promoter motif discovery (MEME, RegulonDB) | Predict regulon members from promoter consensus |
| 5′ RACE, Cappable-seq, dRNA-seq | Mapping of transcription start sites |

### Worked Example: σ Factor Competition Model

Consider a cell with a fixed amount of core RNAP and two σ factors, a housekeeping σᴴ and an alternative σᴬ. Assume free σ concentrations of $[\sigma_H] = 100\ \text{nM}$ and $[\sigma_A] = 20\ \text{nM}$, and dissociation constants $K_{d,H} = 1\ \text{nM}$ and $K_{d,A} = 10\ \text{nM}$.

The fractions of core bound to each σ are:

$$f_H = \frac{100/1}{1 + 100/1 + 20/10} = \frac{100}{103} \approx 0.971$$



$$f_A = \frac{20/10}{1 + 100/1 + 20/10} = \frac{2}{103} \approx 0.019$$

Free core is approximately $1/103 \approx 0.010$.

Now suppose an anti-σ factor sequesters most of the housekeeping σ, leaving $[\sigma_H] = 5\ \text{nM}$:

$$f_H = \frac{5}{1 + 5 + 2} = \frac{5}{8} = 0.625, \qquad f_A = \frac{2}{8} = 0.25$$

The Python code below reproduces this calculation:

```python
def core_fractions(sigmas, kds):
    ratios = [s / k for s, k in zip(sigmas, kds)]
    denom = 1.0 + sum(ratios)
    return [r / denom for r in ratios], 1.0 / denom

kds = [1.0, 10.0]  # nM: housekeeping, alternative

for sigma_h in (100.0, 5.0):
    fracs, free = core_fractions([sigma_h, 20.0], kds)
    print(f"[sigma_H] = {sigma_h:>5.1f} nM -> "
          f"f_H = {fracs[0]:.3f}, f_A = {fracs[1]:.3f}, free core = {free:.3f}")
```

**Output**



```
[sigma_H] = 100.0 nM -> f_H = 0.971, f_A = 0.019, free core = 0.010
[sigma_H] =   5.0 nM -> f_H = 0.625, f_A = 0.250, free core = 0.125
```

Reducing the free housekeeping σ by 20-fold increases the share of core bound to the alternative σ more than 10-fold. This illustrates how anti-σ factors, proteolysis, and accessory factors can reprogram transcription without changing the amount of core RNAP. The model assumes simple equilibrium binding, free σ concentrations treated as fixed, and no cooperativity, and real cells deviate from these assumptions.

### Clinical and Applied Relevance

- **Rifampicin** inhibits bacterial RNAP by binding the β subunit, blocking extension of short RNAs. It is a first-line antituberculosis drug. Resistance usually arises from point mutations in *rpoB*.
- **Fidaxomicin** targets the RNAP clamp and traps an open-promoter-incompetent state. It is used for *Clostridioides difficile* infection.
- **Virulence regulation**: σ factors control virulence gene expression in many pathogens. Examples include σᴮ and σᴴ in *Staphylococcus aureus* and *Listeria monocytogenes*, σˢ in *Salmonella*, and multiple ECF σ factors in *Mycobacterium tuberculosis* (for example SigE, SigH).
- **Biotechnology**: Orthogonal σ/promoter pairs and ECF σ/anti-σ libraries have been used to build synthetic genetic circuits and insulated gene expression modules.

### Common Misconceptions

- **"σ factors are required for elongation."** σ is required for initiation. Elongation is carried out by core RNAP, although σ can be retained for a time after promoter escape and influence pausing.
- **"Alternative σ factors replace the housekeeping σ entirely."** Alternative σ factors compete for a shared core pool, and housekeeping σ remains active, although its activity can decline during stress.
- **"σ⁷⁰ and σ⁵⁴ are variants of the same protein family."** They are structurally and mechanistically unrelated. σ⁵⁴ requires an AAA+ enhancer-binding protein for open-complex formation.
- **"σ factors are present only in bacteria."** σ factors are bacterial (and found in some plastids of algae and plants, where nuclear-encoded σ-like factors help direct plastid-encoded RNAP). Archaea and eukaryotes use non-homologous general transcription factors.
- **"Consensus promoter means strongest promoter."** Natural promoters are often tuned to be less than maximal, and promoter escape rate matters as much as binding affinity.
- **"Anti-σ factors only act by blocking DNA binding."** They act by several mechanisms, including preventing core binding, occluding DNA-binding surfaces, and targeting σ for degradation.

**Conclusion**

σ factors are the primary specificity determinants of bacterial transcription initiation. By assembling with core RNAP into holoenzymes that recognize distinct promoter classes, they enable bacteria to switch among transcriptional programs in response to growth conditions, stress, and developmental cues. Regulation of σ factors at the levels of synthesis, translation, proteolysis, anti-σ sequestration, regulated intramembrane proteolysis, and competition for core RNAP gives bacteria rapid, hierarchical control of global gene expression. The σ⁷⁰ and σ⁵⁴ families illustrate two mechanistic solutions to promoter recognition, and σ cascades in processes such as sporulation show how σ factors can coordinate complex developmental programs.

**Related Topics**

- Bacterial RNA polymerase structure and the transcription cycle
- Promoter architecture, UP elements, and promoter strength
- Open complex formation and abortive initiation
- Transcription termination: Rho-independent and Rho-dependent
- Transcriptional activators and repressors (CAP, LacI, AraC)
- Two-component systems and response regulators
- Stringent response, ppGpp, and DksA
- 6S RNA and stationary-phase transcription
- Regulated intramembrane proteolysis
- Bacterial sporulation and developmental gene regulation
- Quorum sensing and virulence regulation in pathogens
- Eukaryotic general transcription factors (TBP, TFIIB, TFIID, TFIIH)
- RNAP inhibitors: rifampicin, fidaxomicin, and mechanisms of resistance
- Synthetic biology with orthogonal σ factors
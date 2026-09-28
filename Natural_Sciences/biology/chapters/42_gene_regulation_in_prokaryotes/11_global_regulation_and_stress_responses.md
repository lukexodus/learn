## Global Regulation and Stress Responses


### Overview

Global regulation refers to regulatory systems that simultaneously control large sets of genes (regulons) spanning multiple operons, often across unrelated metabolic pathways, in coordinated response to a single environmental signal. Unlike operon-specific regulators (LacI, TrpR) that control one functional gene cluster, global regulators — sigma factors, nucleoid-associated proteins, and stress-specific transcription factors — reprogram substantial fractions of the bacterial transcriptome to enable a coherent, system-wide adaptive response.

**Key Points**

- Global regulators act as master switches controlling regulons: sets of genes/operons, often scattered across the chromosome, sharing a common regulatory input despite functional diversity
- Alternative sigma factors are a primary mechanism of global reprogramming, redirecting RNA polymerase to entirely different promoter sets
- Major characterized stress responses include the heat shock response (σ32), the general stress/stationary phase response (σ38/RpoS), the SOS response (RecA/LexA), and the stringent response (ppGpp-mediated)
- Global regulatory networks are frequently interconnected — a single stress condition can simultaneously activate multiple global systems (e.g., stationary phase entry involves RpoS, ppGpp, and nucleoid-associated protein changes together)

---

### Alternative Sigma Factors as Global Switches

RNA polymerase core enzyme requires an associated σ subunit to recognize promoter sequences; swapping the σ factor redirects the same core enzyme to an entirely different set of promoters, achieving global reprogramming without altering individual gene regulatory elements.

| σ Factor (*E. coli*) | Gene | Regulon Context |
| --- | --- | --- |
| σ70 | *rpoD* | Housekeeping genes; primary factor during normal exponential growth |
| σ32 | *rpoH* | Heat shock response; chaperone and protease genes |
| σ38 (RpoS) | *rpoS* | General stress response; stationary phase survival genes |
| σ54 | *rpoN* | Nitrogen metabolism; notably requires an activator bound at an enhancer-like site and DNA looping, mechanistically distinct from σ70-family promoters |
| σ24 (σE) | *rpoE* | Extracytoplasmic/envelope stress response |
| σ28 (FliA) | *fliA* | Flagellar biosynthesis and motility genes |

---

### Heat Shock Response (σ32/RpoH)

1. Under normal temperature, σ32 is synthesized continuously but is rapidly degraded (short half-life, ~1 minute) and its translation is repressed by an mRNA secondary structure that sequesters its own Shine-Dalgarno sequence
2. A temperature upshift causes accumulation of misfolded proteins in the cytoplasm
3. Misfolded proteins compete with σ32 for binding by chaperones (DnaK/DnaJ, GroEL) that normally target σ32 for degradation via the FtsH protease — titrating chaperones away from σ32 stabilizes it
4. Elevated temperature also relaxes the inhibitory secondary structure on *rpoH* mRNA (a form of RNA thermometer), increasing σ32 translation
5. Stabilized, increased σ32 associates with RNA polymerase core, redirecting transcription toward heat-shock genes (*dnaK*, *dnaJ*, *groEL*, *groES*, proteases)
6. As newly synthesized chaperones refold the accumulated misfolded proteins, free chaperone capacity is restored, σ32 degradation resumes, and the response subsides — a self-limiting negative feedback loop

```mermaid
flowchart TD
    A[Temperature increase] --> B[Misfolded proteins accumulate]
    B --> C[Chaperones titrated away from sigma32]
    C --> D[Sigma32 stabilized and increased]
    D --> E[RNA polymerase redirected to heat shock genes]
    E --> F[Chaperones/proteases increase]
    F --> G[Misfolded proteins refolded/degraded]
    G --> H[Chaperone capacity restored]
    H --> C
```

---

### General Stress Response (σ38/RpoS)

RpoS (σ38) governs entry into a broadly stress-resistant physiological state, activated by multiple distinct stress inputs converging on a common regulator (starvation, osmotic stress, low pH, high cell density, stationary phase entry).

- RpoS is regulated at multiple levels simultaneously: transcription, translation (via sRNAs including DsrA, discussed in the sRNA topic, which activates *rpoS* translation), and protein stability (RssB adaptor protein targets RpoS for ClpXP-mediated degradation during active growth; this targeting is relieved under stress)
- The RpoS regulon includes genes conferring resistance to oxidative stress, osmotic stress, and general starvation, plus genes for altered cell morphology and metabolism characteristic of stationary phase
- [Unverified] The RpoS regulon size is frequently cited as encompassing several hundred genes in *E. coli*, though precise counts vary across studies and growth conditions tested

---

### The Stringent Response (ppGpp-Mediated)

A rapid, global response to amino acid starvation (and other nutrient limitations), mediated by the alarmone **(p)ppGpp** (guanosine tetraphosphate/pentaphosphate) rather than by sigma factor switching.

1. Amino acid starvation causes uncharged tRNA to occupy the ribosomal A site
2. **RelA**, associated with stalled ribosomes, detects the uncharged tRNA and synthesizes (p)ppGpp from ATP and GTP/GDP
3. (p)ppGpp binds RNA polymerase directly (at multiple sites, often together with the protein DksA), altering promoter selectivity globally
4. Genes for stable RNA synthesis (rRNA, tRNA promoters) are strongly repressed — reducing translational capacity investment when amino acids are unavailable
5. Simultaneously, genes for amino acid biosynthesis and stress survival are favored/activated
6. **SpoT**, a bifunctional enzyme, can both synthesize and degrade (p)ppGpp, fine-tuning alarmone levels in response to additional signals (fatty acid, carbon, iron limitation)

```mermaid
flowchart TD
    A[Amino acid starvation] --> B[Uncharged tRNA occupies ribosomal A site]
    B --> C[RelA activated at stalled ribosome]
    C --> D[ppGpp synthesized]
    D --> E[ppGpp + DksA bind RNA polymerase]
    E --> F[rRNA/tRNA promoters repressed]
    E --> G[Amino acid biosynthesis genes favored]
    F --> H[Growth rate reduction]
    G --> H
```

---

### The SOS Response (RecA/LexA)

Triggered by DNA damage, coordinating DNA repair gene expression genome-wide (also the mechanism underlying bacteriophage lambda prophage induction, discussed separately).

1. DNA damage (e.g., UV irradiation, replication fork stalling) generates single-stranded DNA
2. RecA binds single-stranded DNA, forming an activated nucleoprotein filament (RecA*)
3. RecA* stimulates the **autoproteolytic cleavage** of LexA, the SOS regulon's master repressor, which normally binds operator sites ("SOS boxes") upstream of over 40 DNA repair and damage-tolerance genes in *E. coli*
4. LexA cleavage derepresses the SOS regulon, inducing genes for nucleotide excision repair, recombinational repair, and error-prone translesion synthesis polymerases
5. As DNA damage is repaired, single-stranded DNA substrates for RecA* activation diminish, LexA autocleavage stimulation ceases, and newly synthesized intact LexA re-represses the regulon, restoring the normal state

---

### Global Stress Response Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">Global Regulatory Systems Overview (svg_diagram)</text>

<rect x="30" y="55" width="170" height="330" rx="8" fill="#fdf1e0" stroke="#b5731a" stroke-width="1.5" />
<text x="115" y="78" text-anchor="middle" font-size="12" font-weight="bold">Heat Shock</text>
<text x="115" y="98" text-anchor="middle" font-size="10">Signal:</text>
<text x="115" y="112" text-anchor="middle" font-size="9">Misfolded proteins</text>
<text x="115" y="140" text-anchor="middle" font-size="10">Mediator:</text>
<text x="115" y="154" text-anchor="middle" font-size="9">Sigma32 (RpoH)</text>
<text x="115" y="182" text-anchor="middle" font-size="10">Output:</text>
<text x="115" y="196" text-anchor="middle" font-size="9">Chaperones, proteases</text>

<rect x="215" y="55" width="170" height="330" rx="8" fill="#eef4fb" stroke="#2b6ca3" stroke-width="1.5" />
<text x="300" y="78" text-anchor="middle" font-size="12" font-weight="bold">Stringent</text>
<text x="300" y="98" text-anchor="middle" font-size="10">Signal:</text>
<text x="300" y="112" text-anchor="middle" font-size="9">Amino acid starvation</text>
<text x="300" y="140" text-anchor="middle" font-size="10">Mediator:</text>
<text x="300" y="154" text-anchor="middle" font-size="9">(p)ppGpp + DksA</text>
<text x="300" y="182" text-anchor="middle" font-size="10">Output:</text>
<text x="300" y="196" text-anchor="middle" font-size="9">rRNA/tRNA repressed</text>

<rect x="400" y="55" width="170" height="330" rx="8" fill="#eaf7ea" stroke="#2f8a3e" stroke-width="1.5" />
<text x="485" y="78" text-anchor="middle" font-size="12" font-weight="bold">General Stress</text>
<text x="485" y="98" text-anchor="middle" font-size="10">Signal:</text>
<text x="485" y="112" text-anchor="middle" font-size="9">Starvation, stationary phase</text>
<text x="485" y="140" text-anchor="middle" font-size="10">Mediator:</text>
<text x="485" y="154" text-anchor="middle" font-size="9">Sigma38 (RpoS)</text>
<text x="485" y="182" text-anchor="middle" font-size="10">Output:</text>
<text x="485" y="196" text-anchor="middle" font-size="9">Broad stress resistance</text>

<rect x="585" y="55" width="185" height="330" rx="8" fill="#fbe9e9" stroke="#b53030" stroke-width="1.5" />
<text x="677" y="78" text-anchor="middle" font-size="12" font-weight="bold">SOS Response</text>
<text x="677" y="98" text-anchor="middle" font-size="10">Signal:</text>
<text x="677" y="112" text-anchor="middle" font-size="9">DNA damage (ssDNA)</text>
<text x="677" y="140" text-anchor="middle" font-size="10">Mediator:</text>
<text x="677" y="154" text-anchor="middle" font-size="9">RecA* / LexA cleavage</text>
<text x="677" y="182" text-anchor="middle" font-size="10">Output:</text>
<text x="677" y="196" text-anchor="middle" font-size="9">DNA repair genes</text>

<text x="400" y="360" text-anchor="middle" font-size="10" fill="#555">Each system reprograms RNA polymerase activity genome-wide via a distinct molecular strategy</text>

</svg>

---

### Interconnection Between Global Systems

**Example**

Stress responses are not isolated silos; a single environmental condition often triggers overlapping global responses:

| Condition | Systems Activated |
| --- | --- |
| Entry into stationary phase | RpoS regulon, ppGpp accumulation, nucleoid-associated protein changes (increased Dps, altered H-NS binding) |
| Severe amino acid starvation | Stringent response (ppGpp) directly; can secondarily influence RpoS stability |
| UV irradiation in a lysogen | SOS response (host) and lambda prophage induction (phage) simultaneously, sharing the RecA-mediated autocleavage mechanism |
| Envelope/periplasmic stress | σE (σ24) regulon, distinct from but potentially overlapping with general stress signaling |

[Inference] The extent of cross-talk and hierarchical integration among these systems (e.g., whether ppGpp directly influences RpoS translation/stability under all starvation conditions or only specific ones) is an area of active research, and the summary above reflects generally accepted connections rather than an exhaustive, fully resolved network map.

---

### Nucleoid-Associated Proteins as Global Modulators

Beyond sigma factors and dedicated regulators, several abundant DNA-binding proteins influence global gene expression by altering chromosome architecture:

- **H-NS (histone-like nucleoid-structuring protein):** Preferentially binds AT-rich DNA, often silencing horizontally acquired genes (including many virulence genes in pathogens) by forming repressive nucleoprotein filaments
- **Fis:** Abundant during rapid growth; influences DNA topology and directly regulates rRNA operon transcription among other targets
- **Dps:** Induced during stationary phase and oxidative stress; binds and protects DNA non-specifically, condensing the nucleoid into a more protected state

---

### Common Pitfalls / Clarifications

- Global regulators and operon-specific regulators are not mutually exclusive categories operating in isolation — a single gene can be subject to both an operon-specific repressor/activator (e.g., LacI/CAP) and global-level sigma factor or nucleoid protein influence simultaneously
- The stringent response is not sigma-factor-mediated — (p)ppGpp acts by binding RNA polymerase directly (with DksA), distinguishing its mechanism from the sigma-factor-swapping strategy used by heat shock and general stress responses
- Do not conflate the SOS response with the stringent response — both are "global stress responses" in the broad sense but respond to entirely different signals (DNA damage vs. nutrient/amino acid limitation) via entirely different molecular mediators (LexA cleavage vs. ppGpp synthesis)
- RpoS regulation is multi-layered (transcriptional, translational via sRNAs, and post-translational via regulated proteolysis) — attributing RpoS control to any single mechanism alone omits significant regulatory complexity documented in the literature

**Related Topics**

- Sigma factor structure and promoter recognition mechanisms
- Small regulatory RNAs (DsrA, RprA) in RpoS translational control
- SOS response and bacteriophage lambda prophage induction
- Nucleoid-associated proteins and bacterial chromosome organization
- Persister cell formation and stress-induced dormancy
- Biofilm formation as a multi-regulon coordinated stress response
- Comparative stress response systems in Gram-positive bacteria (e.g., *Bacillus subtilis* sigma factor cascades)
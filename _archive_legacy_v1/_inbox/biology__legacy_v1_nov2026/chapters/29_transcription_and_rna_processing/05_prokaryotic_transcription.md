## Prokaryotic Transcription


### Overview

**Prokaryotic transcription** is the synthesis of RNA from a DNA template in bacteria and archaea. This item focuses primarily on bacterial transcription, using *Escherichia coli* as the reference organism, and notes archaeal differences where they matter. In bacteria, a single multisubunit RNA polymerase (RNAP) produces all classes of RNA (mRNA, rRNA, tRNA, and regulatory small RNAs). Because bacteria lack a nucleus, transcription occurs in the cytoplasmic nucleoid and is physically and kinetically **coupled to translation**: ribosomes begin translating an mRNA while it is still being synthesized.

**Key Points**

- A single core RNAP ($\alpha_2\beta\beta'\omega$) is directed to promoters by a dissociable **sigma ($\sigma$) factor**, forming the holoenzyme.
- The transcription cycle has four stages: **initiation** (promoter binding, open complex formation, abortive synthesis, promoter escape), **elongation**, **termination**, and **recycling** of the polymerase.
- Termination is either **intrinsic** (Rho-independent: hairpin plus U-tract) or **Rho-dependent** (an ATP-driven RNA translocase).
- Genes are frequently organized in **operons**, producing **polycistronic mRNAs** under the control of a single promoter.
- Regulation occurs at every stage: promoter recognition (sigma factors, activators, repressors), elongation (pausing, attenuation, riboswitches), and termination (antitermination).
- Bacterial mRNAs are typically short-lived (half-lives of seconds to minutes) and are not capped, spliced, or polyadenylated in the way eukaryotic mRNAs are.
- Bacterial RNAP is the target of clinically important antibiotics such as rifampicin and fidaxomicin.

### Defining Features of Prokaryotic Transcription

| Feature | Bacteria | Notes |
| --- | --- | --- |
| Compartment | Nucleoid region in the cytoplasm | No nuclear envelope |
| RNA polymerase | One core enzyme for all RNA classes | Archaea use a eukaryote-like multisubunit enzyme |
| Promoter recognition | Sigma factor | Archaea use TBP, TFB, and TFE |
| Template organization | Operons; polycistronic mRNA | Archaeal genes are also frequently in operons |
| Coupling to translation | Co-transcriptional | Ribosomes follow RNAP closely |
| RNA processing of mRNA | Minimal | rRNA and tRNA require cleavage and modification |
| mRNA lifetime | Short | Typical half-life of about 1–5 minutes in *E. coli* [approximate; varies by transcript and conditions] |
| Chromatin | Nucleoid-associated proteins (H-NS, HU, IHF, Fis) | Archaea frequently have histone-like proteins |

### The Bacterial RNA Polymerase

#### Subunit Composition

| Subunit | Gene (*E. coli*) | Approximate mass | Function |
| --- | --- | --- | --- |
| $\alpha$ (two copies) | *rpoA* | ~37 kDa | Core assembly; $\alpha$ C-terminal domain ($\alpha$CTD) binds UP elements and activators |
| $\beta$ | *rpoB* | ~151 kDa | Catalytic center; rifampicin-binding site |
| $\beta'$ | *rpoC* | ~155 kDa | Catalytic center; binds DNA; contains the bridge helix and trigger loop |
| $\omega$ | *rpoZ* | ~11 kDa | Assembly and stabilization of $\beta'$ |
| $\sigma$ | *rpoD* ($\sigma^{70}$) and others | ~70 kDa for $\sigma^{70}$ | Promoter recognition and DNA melting |

The **core enzyme** ($\alpha_2\beta\beta'\omega$, about 400 kDa) can elongate RNA but cannot initiate at promoters specifically. The **holoenzyme** ($\alpha_2\beta\beta'\omega\sigma$) can.

#### Structural Elements

- **Active-site cleft** holding two catalytic Mg²⁺ ions coordinated by aspartates in the conserved NADFDGD motif of $\beta'$.
- **Clamp:** a mobile domain that opens to admit DNA and closes during elongation.
- **Bridge helix and trigger loop:** elements that participate in nucleotide selection, catalysis, and translocation.
- **Secondary channel:** a funnel through which NTPs enter, and where regulators (GreA/B, DksA) bind.
- **RNA exit channel:** passage for the nascent RNA, in which $\sigma$ region 3.2 sits before promoter escape.
- **Rifampicin pocket** in $\beta$, adjacent to the path of the 5′ end of the RNA.

### Sigma Factors and Promoter Recognition

Sigma factors reversibly bind core RNAP, reduce its nonspecific DNA affinity, and direct it to promoter classes. In *E. coli* there are seven sigma factors, divided into the **$\sigma^{70}$ family** (six members) and the structurally distinct **$\sigma^{54}$ family**.

| Sigma factor | Gene | Condition or function |
| --- | --- | --- |
| $\sigma^{70}$ ($\sigma^{D}$) | *rpoD* | Housekeeping genes, exponential growth |
| $\sigma^{S}$ ($\sigma^{38}$) | *rpoS* | Stationary phase, general stress |
| $\sigma^{32}$ ($\sigma^{H}$) | *rpoH* | Heat shock, cytoplasmic protein misfolding |
| $\sigma^{E}$ ($\sigma^{24}$) | *rpoE* | Envelope stress |
| $\sigma^{28}$ ($\sigma^{F}$) | *fliA* | Flagellar and chemotaxis genes |
| $\sigma^{FecI}$ | *fecI* | Iron citrate transport |
| $\sigma^{54}$ ($\sigma^{N}$) | *rpoN* | Nitrogen metabolism and other specialized functions |

#### Domain Organization of $\sigma^{70}$

| Region | Function |
| --- | --- |
| Region 1.1 | Autoinhibition: occupies the DNA-binding channel in free $\sigma$; displaced on promoter binding |
| Region 1.2 | Recognizes the discriminator sequence |
| Region 2 (2.1–2.4) | Binds core RNAP; recognizes and melts the −10 element; flips key bases on the non-template strand |
| Region 3 (3.0–3.2) | Recognizes the extended −10 (TG) motif; region 3.2 (the "$\sigma$ finger") lies in the RNA exit channel and clashes with RNA longer than about 5 nt |
| Region 4 | Recognizes the −35 element; binds the $\beta$ flap |

#### Promoter Architecture ($\sigma^{70}$)

| Element | Position | Consensus (coding strand) | Contact |
| --- | --- | --- | --- |
| UP element | −40 to −60 | A/T-rich | $\alpha$CTD |
| −35 element | ~ −35 | TTGACA | $\sigma$ region 4 |
| Spacer | between −35 and −10 | ~17 bp (16–18 bp) | Length and phasing |
| Extended −10 | ~ −15 | TG | $\sigma$ region 3 |
| −10 (Pribnow box) | ~ −10 | TATAAT | $\sigma$ region 2 |
| Discriminator | between −10 and +1 | GC-rich sequences destabilize open complexes | $\sigma$ region 1.2 |
| Transcription start site | +1 | Usually A or G, with a pyrimidine at −1 | Active site |



```
5'-..UP element..TTGACA-(16-18 bp)-TATAAT-(5-9 bp)-[+1]..-3'
                  -35                -10           TSS
```

Natural promoters rarely match the consensus exactly. The $\sigma^{54}$ class instead recognizes elements at −24 (GG) and −12 (GC) and needs an ATP-driven bacterial enhancer-binding protein (bEBP) to open the promoter.

**Example (scanning a sequence for a $\sigma^{70}$ promoter)**

```python
def mismatches(s, cons):
    return sum(a != b for a, b in zip(s, cons))

def scan(seq, max_mm=3):
    hits = []
    for i in range(len(seq) - 6):
        m35 = seq[i:i + 6]
        d35 = mismatches(m35, "TTGACA")
        if d35 > max_mm:
            continue
        for spacer in (16, 17, 18):
            j = i + 6 + spacer
            if j + 6 > len(seq):
                continue
            m10 = seq[j:j + 6]
            d10 = mismatches(m10, "TATAAT")
            if d10 <= max_mm:
                hits.append((i, spacer, m35, m10, d35 + d10))
    return sorted(hits, key=lambda h: h[4])

seq = "GCTATTGACAGCTAGCTCAGTCCTAGGTATAATGCTAGCATG"
for h in scan(seq)[:3]:
    print(h)
```

**Output**



```
(4, 17, 'TTGACA', 'TATAAT', 0)
```

Simple mismatch counting is a rough heuristic. Position weight matrices or experimentally trained models predict promoter strength more reliably.

### The Transcription Cycle

```mermaid
flowchart TD
    A["Core RNAP + sigma -> holoenzyme"] --> B["Promoter search: 3D diffusion, sliding, hopping"]
    B --> C["RPc: closed complex"]
    C --> D["RPi: intermediates, DNA bent into cleft"]
    D --> E["RPo: open complex, about 12-14 bp melted"]
    E --> F["Initial transcription: abortive cycles, DNA scrunching"]
    F --> G["Promoter escape: sigma contacts broken"]
    G --> H["Elongation complex: pausing, backtracking, factors"]
    H --> I{"Terminator?"}
    I -->|"Intrinsic"| J["Hairpin + U-tract release"]
    I -->|"Rho-dependent"| K["Rho translocation and release"]
    I -->|"No"| H
    J --> L["Core RNAP recycled"]
    K --> L
    L --> A
```

### Initiation

#### Stage 1: Promoter Search and Closed Complex (RPc)

The holoenzyme locates promoters among millions of base pairs by **facilitated diffusion**: three-dimensional diffusion, one-dimensional sliding, hopping, and intersegment transfer. In RPc, region 4 binds the −35 element and region 2 the −10 element, while the DNA remains double-stranded and outside the active-site cleft.

#### Stage 2: Open Complex Formation (RPo)

Isomerization from RPc to RPo proceeds through intermediates (RPi) and includes:

1. Bending and loading of the promoter DNA into the cleft.
2. Closing of the clamp.
3. Nucleation of melting at the −10 element, where the conserved adenine at −11 is flipped out of the helix and captured in a pocket of $\sigma$ region 2.
4. Propagation of melting to about +2, yielding a **transcription bubble of about 12–14 nucleotides**.
5. Placement of the template strand into the active site.

Open complex formation is spontaneous: it does not require ATP hydrolysis for $\sigma^{70}$ promoters. Negative supercoiling, temperature, and the GC content of the discriminator influence open complex stability.

**Kinetic model:**

$$\text{R} + \text{P} \underset{k_{-1}}{\overset{k_1}{\rightleftharpoons}} \text{RP}_c \xrightarrow{k_2} \text{RP}_o$$

With rapid equilibrium for closed complex formation, the observed rate is:

$$k_{obs} = \frac{k_2 K_B [\text{R}]}{1 + K_B [\text{R}]}, \qquad K_B = \frac{k_1}{k_{-1}}$$

The ratio $k_2 K_B$ (the specificity constant) describes promoter strength at low RNAP concentration [simplified; real pathways have additional intermediates].

#### Stage 3: Initial Transcription and Abortive Initiation

RNAP synthesizes short RNAs while remaining anchored to the promoter. It pulls downstream DNA into itself (**scrunching**), storing strain energy. Many initiating complexes release short RNAs (about 2–10 nt) and restart, which is called **abortive initiation**. Typically, a substantial fraction of initiation events at a given promoter do not escape at the first attempt.

#### Stage 4: Promoter Escape

When the RNA reaches roughly 9–12 nt, the stored energy suffices to break the $\sigma$–promoter contacts, and RNA displaces $\sigma$ region 3.2 from the exit channel. RNAP leaves the promoter. $\sigma$ is released from the elongation complex, either fully or partially, and the extent varies by promoter [debated].

### Elongation

The elongation complex (EC) is a highly stable ternary complex of RNAP, DNA, and RNA with an 8–9 bp RNA–DNA hybrid inside a bubble of about 12–14 nt.

**Nucleotide addition cycle:** NTP binding to the post-translocated state → trigger-loop folding → catalysis via a two-metal-ion mechanism ($\text{RNA}_n + \text{NTP} \rightarrow \text{RNA}_{n+1} + \text{PP}_i$) → PP$_i$ release → translocation by one base pair.

| Property | Typical value |
| --- | --- |
| Elongation rate (*E. coli*, in vivo, average) | ~40–80 nt/s [approximate; sequence and condition dependent] |
| Error rate | ~$10^{-5}$ to $10^{-4}$ per nucleotide [approximate] |
| Processivity | Tens of kilobases without dissociation |

#### Pausing, Backtracking, and Rescue

- **Elemental pauses** arise from sequence-dependent active-site rearrangements, with a consensus approximately G₋₁₀Y₋₁G₊₁ [approximate].
- **Hairpin-stabilized pauses** involve an RNA hairpin in the exit channel (for example, the *his* leader pause), stabilized by NusA.
- **Backtracking** displaces the RNA 3′ end into the secondary channel. **GreA** (cleaving 2–3 nt) and **GreB** (cleaving longer fragments) stimulate RNA cleavage and restore elongation.

#### Elongation Factors

| Factor | Function |
| --- | --- |
| **NusA** | Stimulates hairpin-dependent pausing and intrinsic termination; participates in antitermination |
| **NusG** | Suppresses backtracking, accelerates elongation; its C-terminal domain binds either Rho (promoting termination) or ribosomal protein S10 (promoting transcription–translation coupling) |
| **NusB–NusE (S10)** | Bind *boxA* in antitermination complexes |
| **GreA / GreB** | Rescue backtracked complexes and improve fidelity |
| **DksA with (p)ppGpp** | Binds the secondary channel; regulates initiation and elongation during the stringent response |
| **Mfd** | Transcription-repair coupling factor; displaces stalled RNAP and recruits nucleotide excision repair |
| **RfaH** | Specialized NusG paralog recruited to *ops* sites; suppresses termination and enhances translation of selected long operons |

### Coupling of Transcription and Translation

In bacteria, the leading ribosome can follow RNAP closely. Structures of the **expressome** (RNAP–NusG–ribosome complex) show that NusG can bridge RNAP and the ribosome (via S10 and NusE interaction in some models).

Consequences:

- **Prevention of premature Rho termination:** Translating ribosomes occlude *rut* sites on the nascent mRNA.
- **Polarity:** A nonsense mutation within an operon gene frees the mRNA behind the stalled ribosome, exposing *rut* sites and causing Rho-dependent termination of downstream genes.
- **Attenuation:** Ribosome position on a leader peptide determines which RNA hairpin forms (see below).
- **Synchronization of rates:** Ribosome pushing on RNAP can reduce backtracking [the extent of physical coupling varies among species and conditions].

### Termination

#### Intrinsic (Rho-Independent) Termination

An intrinsic terminator has a **GC-rich hairpin** (typically a 7–20 bp stem) followed immediately by a **U-rich tract** (about 7–9 nt, containing a run of about 4 or more U's) in the nascent RNA.



```
5'-...GCCCGCC AAAA GGCGGGC UUUUUUUU-3'   (RNA)
```

**Mechanism:** RNAP pauses at the U-tract because the rU:dA hybrid is the weakest base-pairing arrangement. Hairpin formation in the exit channel destabilizes the EC through hybrid shearing (forward translocation without nucleotide addition), allosteric changes (such as clamp opening), or both. The RNA and DNA then dissociate. NusA enhances this process.

$$\text{Termination efficiency} = \frac{\text{terminated transcripts}}{\text{terminated} + \text{read-through transcripts}} \times 100\%$$

#### Rho-Dependent Termination

**Rho** is a homohexameric, ring-shaped, ATP-dependent RNA translocase and helicase.

| Step | Description |
| --- | --- |
| 1. Loading | Rho binds a ***rut*** site (Rho utilization site), a C-rich, G-poor, relatively unstructured RNA segment of about 70–100 nt not shielded by ribosomes |
| 2. Translocation | ATP hydrolysis drives 5′ → 3′ movement along the RNA toward RNAP |
| 3. Catching the EC | Rho reaches RNAP, usually when RNAP pauses |
| 4. Release | Rho contacts the EC and dissociates the transcript, through pulling and allosteric effects on RNAP [mechanistic details are still being investigated] |

Functions of Rho extend beyond ending operons: it limits pervasive antisense transcription, resolves R-loops, mediates polarity, and silences foreign DNA together with H-NS. Rho-dependent termination is inhibited by **bicyclomycin**.

#### Comparison of Termination Mechanisms

| Feature | Intrinsic | Rho-dependent |
| --- | --- | --- |
| Required cis element | Hairpin plus U-tract | *rut* site plus a pause site |
| Protein factor | None essential (NusA stimulates) | Rho, with NusG |
| Energy source | Thermodynamics of the RNA–DNA hybrid | ATP hydrolysis |
| Coupling to translation | Weakly affected | Strongly inhibited by ribosomes covering *rut* |
| Typical locations | Ends of many operons, and rRNA genes | Ends of many operons, and untranslated regions |

#### Antitermination

- **Phage $\lambda$ N protein:** binds *nut* RNA sites and assembles with Nus factors to form a termination-resistant polymerase.
- **Phage $\lambda$ Q protein:** loads onto a paused RNAP at *qut* and allows late gene read-through.
- **rRNA operon antitermination:** *boxA/boxB* elements and Nus factors prevent Rho-dependent termination within rRNA transcripts.
- **RfaH:** counters Rho and NusG-dependent termination on operons with an *ops* element.

### Regulation of Prokaryotic Transcription

#### Operons

An **operon** is a set of genes transcribed together from a single promoter into a polycistronic mRNA, usually with related functions.

**The *lac* operon**

| Condition | LacI repressor | CAP–cAMP | Outcome |
| --- | --- | --- | --- |
| Glucose present, no lactose | Bound to operator | Low cAMP; CAP not bound | Off |
| Glucose present, lactose present | Released by allolactose | Low cAMP; CAP not bound | Low expression |
| Glucose absent, no lactose | Bound to operator | CAP–cAMP bound | Off (repressed) |
| Glucose absent, lactose present | Released | CAP–cAMP bound | High expression |

The *lac* operon thus approximates an AND logic: it is strongly expressed only if lactose is present and glucose is absent.

**The *trp* operon:** repressed by TrpR when tryptophan is high (negative feedback), and further regulated by **attenuation**.

**The *ara* operon:** AraC acts as both repressor (by DNA looping) and activator, depending on the presence of arabinose.

#### Types of Regulators

| Mechanism | Description | Example |
| --- | --- | --- |
| Repression by steric occlusion | Repressor binds an operator overlapping the promoter | LacI, TrpR |
| Repression by DNA looping | Repressor binds two operators and loops DNA | LacI, AraC |
| Class I activation | Activator bound upstream contacts $\alpha$CTD | CAP at the *lac* promoter |
| Class II activation | Activator binds adjacent to or overlaps the −35 and contacts $\sigma$ region 4 or $\alpha$NTD | $\lambda$ cI at P$_{RM}$ |
| Promoter remodeling | Activator realigns the −35 and −10 elements by twisting the DNA | MerR family |
| Sigma factor control | Anti-sigma factors, sigma competition, regulated proteolysis | FlgM and $\sigma^{28}$; RseA and $\sigma^{E}$ |
| Small-molecule effectors | (p)ppGpp with DksA | Stringent response |
| DNA supercoiling | Alters melting and promoter accessibility | Gyrase-sensitive promoters |
| Nucleoid-associated proteins | H-NS silences AT-rich DNA; Fis, IHF, and HU modulate | Silencing of horizontally acquired genes |
| Two-component systems | Sensor kinase phosphorylates a response regulator that acts as a transcription factor | PhoB, OmpR, NtrC |

#### Attenuation of the *trp* Operon

The leader RNA contains four regions that can form hairpins 1:2, 2:3, or 3:4. Region 1 encodes a short leader peptide with two tandem tryptophan codons.

| Tryptophan level | Ribosome behavior | Hairpin | Result |
| --- | --- | --- | --- |
| High | Translates region 1 and covers region 2 | 3:4 terminator | Termination; operon off |
| Low | Stalls at Trp codons in region 1 | 2:3 antiterminator | Read-through; operon on |

#### Riboswitches

A **riboswitch** is a structured element in the 5′ untranslated region of an mRNA that binds a small molecule (such as thiamine pyrophosphate, FMN, lysine, or SAM). Ligand binding changes RNA folding to control either transcription termination or translation initiation.

#### The Stringent Response

During amino acid starvation, the ribosome-associated RelA synthesizes **(p)ppGpp**. Together with DksA, it binds RNAP, reducing transcription from rRNA and tRNA promoters (which form unstable open complexes) and upregulating amino acid biosynthesis genes. This reallocates RNAP from growth-related to survival-related transcription.

#### Anti-Sigma Factors and Sigma Cascades

- **FlgM** inhibits $\sigma^{28}$ until flagellar hook assembly completes and FlgM is exported.
- **RseA** sequesters $\sigma^{E}$ at the inner membrane. Envelope stress triggers sequential proteolysis of RseA, releasing $\sigma^{E}$.
- **Sporulation in *Bacillus subtilis*:** a cascade of compartment-specific sigma factors ($\sigma^{F}$, $\sigma^{E}$, $\sigma^{G}$, $\sigma^{K}$) controls differential gene expression in the forespore and mother cell.

### Processing of Bacterial RNAs

| RNA class | Processing |
| --- | --- |
| mRNA | Usually none before translation; 5′ triphosphate converted to monophosphate by RppH to trigger decay; short poly(A) tails promote degradation, in contrast with eukaryotic poly(A) stability |
| rRNA (16S, 23S, 5S) | Transcribed as a single precursor, cleaved by RNase III, RNase E, and others, with trimming and base modification |
| tRNA | 5′ end processed by RNase P (a ribozyme), 3′ end trimmed by exonucleases, CCA added if not encoded, base modifications |
| Small regulatory RNAs | Often require the chaperone Hfq to pair with target mRNAs |

**mRNA decay.** Bacterial mRNA is degraded by endonuclease RNase E, which is organized in the degradosome with PNPase, RhlB helicase, and enolase, followed by exonucleolytic degradation. mRNA stability regulates gene expression alongside transcription.

### Archaeal Transcription

Archaeal transcription resembles a minimal eukaryotic Pol II system while using bacterial-like regulators.

| Feature | Archaea |
| --- | --- |
| RNA polymerase | About 11–13 subunits, homologous to eukaryotic Pol II |
| Promoter | TATA box (about −26) and BRE immediately upstream |
| General factors | TBP, TFB (TFIIB homolog), TFE (TFIIE $\alpha$ homolog) |
| Regulators | Often bacterial-like (helix-turn-helix repressors and activators) |
| Termination | Intrinsic-like U-runs in many species; factor-dependent termination (for example, aCPSF1) has been described [active research; species differences] |
| Chromatin | Histone-like proteins in many species |
| Coupling to translation | Co-transcriptional coupling reported in some archaea [documented, but less characterized than in bacteria] |

### Worked Examples

#### Example 1: Transcribing a Template

Given the coding strand (5′ → 3′): `ATGAAAGGCTTTTAA`

1. Template strand (5′ → 3′): `TTAAAAGCCTTTCAT`
2. RNA (5′ → 3′): `AUGAAAGGCUUUUAA` (identical to the coding strand, with U in place of T).

```python
COMP = {"A": "T", "T": "A", "G": "C", "C": "G"}

def reverse_complement(seq):
    return "".join(COMP[b] for b in reversed(seq))

coding = "ATGAAAGGCTTTTAA"
template = reverse_complement(coding)
rna = coding.replace("T", "U")
print("template:", template)
print("RNA:     ", rna)
```

**Output**



```
template: TTAAAAGCCTTTCAT
RNA:      AUGAAAGGCUUUUAA
```

#### Example 2: Time to Transcribe an Operon

A 5,000-nt operon, transcribed at an effective rate of 50 nt/s, requires:

$$t = \frac{5000\ \text{nt}}{50\ \text{nt/s}} = 100\ \text{s}$$

During this time, the first ribosome may begin translating the first gene within seconds of the ribosome-binding site emerging, which illustrates the temporal overlap of transcription and translation.

#### Example 3: Rifampicin Resistance

Rifampicin binds the $\beta$ subunit near the RNA exit channel, blocking extension of RNA beyond about 2–3 nt. Resistance typically arises from point mutations in *rpoB*, clustered in a region known as the rifampicin resistance-determining region (RRDR). In *Mycobacterium tuberculosis*, mutations such as S450L (S531L in *E. coli* numbering) are among the most common clinically observed [specific frequencies vary by region].

### Inhibitors of Bacterial Transcription

| Compound | Target | Mechanism |
| --- | --- | --- |
| **Rifampicin** (rifamycins) | $\beta$ subunit | Blocks extension of short RNAs by steric occlusion in the exit path |
| **Fidaxomicin** | RNAP clamp and switch region | Traps clamp in an open state, preventing open complex formation |
| **Streptolydigin** | Bridge helix and trigger loop region | Inhibits nucleotide addition |
| **Actinomycin D** | DNA intercalation | Blocks elongation of RNAP (limited bacterial use due to poor permeability and host toxicity) |
| **Bicyclomycin** | Rho | Inhibits ATP hydrolysis and RNA translocation |
| **Sorangicin and myxopyronin** | $\beta$ and $\beta'$ switch regions | Inhibit RNAP through distinct binding sites |

### Experimental Methods

| Method | Application |
| --- | --- |
| *In vitro* transcription with purified RNAP | Promoter strength, termination efficiency, factor requirements |
| Primer extension, S1 nuclease mapping, 5′ RACE | Locate the transcription start site |
| Differential RNA-seq (dRNA-seq, Cappable-seq) | Genome-wide start site mapping using the 5′ triphosphate of primary transcripts |
| DNase I and KMnO₄ footprinting | Map RNAP contacts and the extent of unpaired DNA in open complexes |
| ChIP-seq and ChIP-exo | Genome-wide RNAP, sigma factor, and regulator occupancy |
| Term-seq and 3′-end mapping | Identify terminator positions |
| RNA-seq and Ribo-seq | Transcript abundance and translation |
| Reporter fusions (*lacZ*, *gfp*, *lux*) | Promoter activity *in vivo* |
| Single-molecule fluorescence and optical tweezers | Dynamics of initiation, pausing, and termination |
| Cryo-EM and X-ray crystallography | Structures of holoenzymes, ECs, and expressomes |
| Bacterial genetics (*rpoB* alleles, Tn-seq) | Functional analysis of RNAP and regulators |

### Applications and Significance

- **Antibiotic development:** The bacterial RNAP is a validated drug target, with rifamycins (tuberculosis, leprosy) and fidaxomicin (*Clostridioides difficile*) in clinical use. Structural differences from eukaryotic polymerases enable selectivity.
- **Biotechnology and synthetic biology:** Constitutive and inducible bacterial promoters (such as the J23 series, P$_{lac}$, P$_{tac}$, P$_{BAD}$, and T7-based systems) drive recombinant protein expression and genetic circuits. Terminator libraries and orthogonal sigma factors increase circuit modularity.
- **Pathogenesis:** Virulence gene regulation often depends on alternative sigma factors, two-component systems, and nucleoid-associated proteins.
- **Evolutionary biology:** Core RNAP subunits are conserved across all cellular life, which supports the common ancestry of the transcription machinery.
- **Systems biology:** Bacteria are model systems for studying stochastic gene expression and transcriptional bursting.

### Common Misconceptions

1. **"Bacteria have several RNA polymerases, one per RNA type."** A single core RNAP transcribes all bacterial RNA classes.
2. **"Sigma factor is a permanent part of RNAP."** It is a dissociable specificity subunit, released at least partially after promoter escape.
3. **"Open complex formation requires ATP."** For $\sigma^{70}$ promoters it is spontaneous. $\sigma^{54}$ promoters are the exception, requiring bEBP ATPase activity.
4. **"All bacterial terminators use a hairpin."** Rho-dependent terminators do not require a hairpin, and instead use a *rut* site.
5. **"Bacterial mRNA is processed like eukaryotic mRNA."** Bacterial mRNAs are not capped or spliced and are translated while being synthesized.
6. **"The −35 and −10 sequences are always perfect consensus."** Natural promoters vary widely, and strength depends on the whole promoter context, including the spacer, UP element, discriminator, and regulators.
7. **"Prokaryotic means bacterial."** Archaea are prokaryotes with a transcription apparatus more similar to eukaryotic Pol II.

### Summary Workflow

1. Core RNAP combines with a sigma factor, and the holoenzyme searches DNA for promoters.
2. The holoenzyme forms a closed complex at the −35 and −10 elements, then isomerizes to an open complex with a melted bubble.
3. RNAP synthesizes short abortive RNAs, escapes the promoter, and sigma is released fully or partially.
4. The elongation complex extends RNA at tens of nucleotides per second, with pausing and rescue by Gre factors, and coupling to the leading ribosome via NusG.
5. Intrinsic or Rho-dependent termination releases the RNA and DNA, and the core enzyme is recycled.
6. Regulatory layers (repressors, activators, sigma factors, attenuation, riboswitches, and the stringent response) tune transcription to the cell's needs.

**Conclusion**

Prokaryotic transcription is carried out by a compact, highly conserved machinery in which one core RNA polymerase, directed by interchangeable sigma factors, handles the entire transcriptome. Its stages (promoter recognition, open complex formation, abortive initiation, elongation with pausing, and termination by hairpin or Rho) are each subject to regulation by DNA-binding proteins, small molecules, RNA structures, and the translating ribosome. The close coupling of transcription and translation, the operon organization of genes, and the speed of mRNA turnover allow bacteria to reprogram gene expression within minutes. These same features make bacterial RNAP an important antibiotic target and a versatile platform for biotechnology.

**Related Topics**

- Sigma factor structure, evolution, and anti-sigma regulation
- Operon models (*lac*, *trp*, *ara*) and combinatorial control
- Transcription attenuation and riboswitch mechanisms
- Rho helicase structure and mechanism
- Transcription–translation coupling and the expressome
- Stringent response and (p)ppGpp signaling
- Small regulatory RNAs and Hfq-mediated regulation
- Bacterial mRNA degradation and the RNA degradosome
- Nucleoid-associated proteins and chromosome organization
- Antibiotics targeting RNA polymerase and resistance mechanisms
- Archaeal transcription machinery
- Synthetic biology: promoter and terminator engineering
## RNA Polymerases


### Overview

**RNA polymerases (RNAPs)** are enzymes that synthesize RNA by copying a DNA template in a process called **transcription**. They catalyze the formation of phosphodiester bonds between ribonucleoside triphosphates (NTPs), extending the RNA chain in the 5′ → 3′ direction. Unlike DNA polymerases, RNAPs can start a new chain *de novo*, without a primer. All cellular RNAPs share a conserved catalytic core, but the number of subunits, the factors needed for promoter recognition, and the classes of RNA produced differ greatly among bacteria, archaea, eukaryotes, organelles, and viruses.

**Key Points**

- The catalytic reaction is a two-metal-ion (Mg²⁺) mechanism that adds one NMP per cycle and releases pyrophosphate (PPi).
- Bacteria and archaea use a single multisubunit RNAP (bacteria) or a single eukaryote-like multisubunit RNAP (archaea). Eukaryotic nuclei contain **three** (Pol I, II, III) in animals and fungi, with a **fourth** and **fifth** (Pol IV and Pol V) in plants.
- Core catalytic subunits are homologous across all multisubunit RNAPs: the two largest subunits form the active-site cleft (bacterial $\beta$ and $\beta'$; eukaryotic Rpb1 and Rpb2).
- Initiation requires additional factors: **sigma factors** in bacteria and **general transcription factors** in eukaryotes.
- Single-subunit RNAPs (bacteriophage T7, mitochondrial POLRMT) are structurally related to DNA polymerases and unrelated to multisubunit RNAPs.
- Many antibiotics (rifampicin, fidaxomicin) and toxins ($\alpha$-amanitin) work by inhibiting RNAPs.

### Reaction Chemistry

RNAP catalyzes nucleotidyl transfer from an incoming NTP to the 3′-OH of the growing RNA:

$$(\text{NMP})_n + \text{NTP} \rightarrow (\text{NMP})_{n+1} + \text{PP}_i$$

- Template: one strand of DNA (the **template strand**); the RNA sequence matches the **coding (non-template) strand**, with U replacing T.
- Substrates: ATP, GTP, CTP, UTP (ribonucleotides, not deoxyribonucleotides).
- Pyrophosphate release and its subsequent hydrolysis by pyrophosphatase make the reaction effectively irreversible *in vivo*.
- **Two-metal-ion mechanism:** One Mg²⁺ (metal A) activates the 3′-OH of the RNA terminus for nucleophilic attack on the $\alpha$-phosphate of the incoming NTP. The second Mg²⁺ (metal B) is coordinated by the NTP phosphates and stabilizes the leaving pyrophosphate. Both ions are held by conserved aspartate residues in the catalytic NADFDGD motif of the largest subunit.
- **Fidelity:** Error rates are roughly $10^{-5}$ to $10^{-4}$ per nucleotide [approximate; varies by enzyme and conditions]. Fidelity depends on correct base pairing in the active site, a conformational change of the trigger loop, and on backtracking with transcript cleavage (stimulated by GreA/GreB in bacteria and TFIIS in eukaryotes).

### Classification of RNA Polymerases

| Class | Organisms | Subunits | Examples |
| --- | --- | --- | --- |
| Multisubunit, bacterial | Bacteria, chloroplast (PEP) | Core $\alpha_2\beta\beta'\omega$ (5 subunits) plus sigma factor | *E. coli* RNAP holoenzyme |
| Multisubunit, archaeal | Archaea | About 11–13 subunits | Eukaryote-like, with TBP, TFB, TFE |
| Multisubunit, eukaryotic | Eukaryotic nucleus | 12 (Pol II) to 17 (Pol III) subunits | Pol I, Pol II, Pol III, plant Pol IV and Pol V |
| Single-subunit (phage-type) | Bacteriophages, mitochondria, some plastids | One polypeptide | T7 RNAP, POLRMT, NEP |
| RNA-dependent RNAP | RNA viruses, some eukaryotes | One or several subunits | Viral replicase, eukaryotic RdRP (RNAi amplification) |

### Bacterial RNA Polymerase

#### Subunit Composition

| Subunit | Gene (*E. coli*) | Approximate mass | Function |
| --- | --- | --- | --- |
| $\alpha$ (two copies) | *rpoA* | ~37 kDa | Assembly of the core; N-terminal domain scaffolds $\beta$ and $\beta'$; C-terminal domain binds UP elements and some activators |
| $\beta$ | *rpoB* | ~151 kDa | Part of the catalytic center; rifampicin binding site |
| $\beta'$ | *rpoC* | ~155 kDa | Part of the catalytic center; binds DNA; clamp and bridge helix |
| $\omega$ | *rpoZ* | ~11 kDa | Promotes assembly and stability of $\beta'$ |
| $\sigma$ | *rpoD* ($\sigma^{70}$) and others | ~70 kDa for $\sigma^{70}$ | Promoter recognition and DNA melting |

The **core enzyme** ($\alpha_2\beta\beta'\omega$) can elongate but cannot initiate specifically. The **holoenzyme** ($\alpha_2\beta\beta'\omega\sigma$) recognizes promoters.

#### Structural Features of the Active-Site Cleft

- **Clamp:** a mobile domain that swings open for DNA entry and closes to hold the template during elongation.
- **Bridge helix:** a long $\alpha$-helix spanning the cleft that is adjacent to the active site and bends during translocation.
- **Trigger loop:** a flexible element that folds into helices upon correct NTP binding and promotes catalysis.
- **Secondary channel (pore):** a funnel through which NTPs enter, and through which factors such as GreA/B and DksA bind.
- **Rudder, lid, and zipper elements:** elements that separate the RNA–DNA hybrid and maintain the transcription bubble.
- **Exit channel:** guides the nascent RNA out of the enzyme; in bacteria, it can bind a hairpin pause signal.
- **Downstream DNA jaw:** grips DNA ahead of the active site.

#### Sigma Factors

Sigma factors reversibly associate with core RNAP and direct it to specific promoter classes.

| Sigma factor | Gene | Role |
| --- | --- | --- |
| $\sigma^{70}$ ($\sigma^{D}$) | *rpoD* | Housekeeping genes during exponential growth |
| $\sigma^{S}$ ($\sigma^{38}$) | *rpoS* | General stress response and stationary phase |
| $\sigma^{32}$ ($\sigma^{H}$) | *rpoH* | Heat-shock response |
| $\sigma^{54}$ ($\sigma^{N}$) | *rpoN* | Nitrogen metabolism; requires bacterial enhancer-binding proteins with ATPase activity |
| $\sigma^{E}$ | *rpoE* | Extracytoplasmic (envelope) stress |
| $\sigma^{28}$ ($\sigma^{F}$) | *fliA* | Flagellar genes |

The $\sigma^{70}$ family recognizes the **−35 element** (consensus TTGACA) and the **−10 (Pribnow) element** (consensus TATAAT), separated by about 17 base pairs, and sometimes an extended −10 element and the discriminator region. Promoter strength correlates with similarity to the consensus, spacer length, and upstream (UP) elements. The $\sigma^{54}$ family is structurally distinct and recognizes −24 and −12 elements.

### Bacterial Transcription Cycle

```mermaid
flowchart TD
    A["Core RNAP + sigma factor -> holoenzyme"] --> B["Closed complex RPc: binds promoter -35 and -10"]
    B --> C["Open complex RPo: about 12-14 bp melted"]
    C --> D["Initial transcription: abortive short RNAs"]
    D --> E["Promoter escape: sigma released (fully or partially)"]
    E --> F["Elongation complex: processive, bubble about 12-14 nt"]
    F --> G{"Termination signal?"}
    G -->|"Intrinsic: hairpin + U-tract"| H["RNA released"]
    G -->|"Rho-dependent: Rho helicase"| H
    G -->|"No"| F
    H --> I["Core RNAP recycles, binds new sigma"]
    I --> A
```

1. **Initiation:** RNAP binds the promoter forming a closed complex (RPc), isomerizes into the open complex (RPo) by melting about 12–14 base pairs from −11 to +3, and loads the template strand into the active site.
2. **Abortive initiation:** The enzyme makes and releases short RNAs (2–~10 nt) while "scrunching" downstream DNA into itself. The energy stored drives promoter escape.
3. **Promoter escape:** Sigma loses contacts with the promoter and, at least in part, dissociates from the elongation complex [the extent of sigma release varies and may remain associated in some cases].
4. **Elongation:** The enzyme advances at tens of nucleotides per second under typical conditions, with pausing and backtracking regulated by NusA, NusG, and GreA/B.
5. **Termination:**
   - **Intrinsic (Rho-independent):** a GC-rich RNA hairpin followed by a run of uridines destabilizes the weak rU:dA hybrid and releases the transcript.
   - **Rho-dependent:** the hexameric RNA helicase Rho binds a C-rich, unstructured *rut* site and translocates 5′ → 3′ along the RNA to dissociate the elongation complex.

**Translocation models:** Two models are discussed for the translocation step. The **power-stroke** model proposes that PPi release or bridge-helix bending drives the movement. The **Brownian ratchet** model proposes that the enzyme thermally fluctuates between pre- and post-translocated states, with NTP binding rectifying the movement forward. Evidence supports aspects of the ratchet model, but the issue remains an active research area [debated].

### Eukaryotic Nuclear RNA Polymerases

#### Overview of the Three Classical Polymerases

| Feature | Pol I | Pol II | Pol III |
| --- | --- | --- | --- |
| Location | Nucleolus | Nucleoplasm | Nucleoplasm |
| Number of subunits (yeast) | 14 | 12 | 17 |
| Main products | 47S pre-rRNA (processed to 18S, 5.8S, 28S rRNA) | mRNA precursors, most snRNAs, snoRNAs, miRNAs, lncRNAs | tRNAs, 5S rRNA, U6 snRNA, 7SL RNA, other small RNAs |
| $\alpha$-Amanitin sensitivity | Insensitive | Highly sensitive (inhibited at ~0.01–1 µg/mL) | Moderately sensitive (higher concentrations) |
| Approximate share of cellular transcription | Large share by mass (rRNA dominates total RNA) | Smaller share by mass but most diverse | Smaller share |
| Key initiation factors | UBF, SL1 (TIF-IB), Rrn3 (TIF-IA) | TFIID, TFIIA, TFIIB, TFIIF, TFIIE, TFIIH, Mediator | TFIIIA (5S only), TFIIIB, TFIIIC |
| Promoter features | Core element and upstream control element | TATA box, Inr, BRE, DPE, enhancers | Internal (A and B boxes) for tRNAs; external for U6 |

[The percentage contributions to total transcription differ by cell type and growth state, so exact numbers are omitted.]

#### Subunit Architecture

Eukaryotic RNAPs share a conserved catalytic core homologous to the bacterial enzyme.

| Bacterial | Pol I | Pol II | Pol III |
| --- | --- | --- | --- |
| $\beta'$ | A190 | Rpb1 | C160 |
| $\beta$ | A135 | Rpb2 | C128 |
| $\alpha$ (two) | AC40, AC19 | Rpb3, Rpb11 | AC40, AC19 |
| $\omega$ | Rpb6 | Rpb6 | Rpb6 |

- **Ten core subunits are common or homologous** across the three polymerases, with five subunits (Rpb5, Rpb6, Rpb8, Rpb10, Rpb12) shared identically among Pol I, II, and III in yeast.
- Additional dissociable subunits form **stalk** and **heterodimer** modules; for Pol II, Rpb4/7 forms the stalk, and for Pol I and Pol III, additional subunits provide initiation-like or termination-like functions integrated into the enzyme. Pol III contains subcomplexes related to TFIIF (C37/C53), TFIIE (C82/C34/C31), and TFIIB-related domains.
- Pol III's larger size reflects incorporation of initiation and termination activities directly into the enzyme.

#### RNA Polymerase II in Detail

**The C-terminal domain (CTD).** The largest subunit Rpb1 carries a long, intrinsically disordered tail composed of tandem repeats of the heptapeptide consensus **Tyr1-Ser2-Pro3-Thr4-Ser5-Pro6-Ser7**. The number of repeats increases with organismal complexity (about 26–27 in yeast, 52 in humans) [approximate].

The CTD acts as a **landing pad** and is phosphorylated in a patterned manner, forming the "CTD code":

| Phosphorylation | Kinase (examples) | Typical stage |
| --- | --- | --- |
| Ser5-P | CDK7 (TFIIH subunit; Kin28 in yeast) | Initiation and promoter-proximal; recruits capping enzyme |
| Ser2-P | CDK9 (P-TEFb; Bur1/Ctk1 in yeast), CDK12/13 | Elongation and 3′ processing; recruits splicing and polyadenylation factors |
| Ser7-P | CDK7 and others | snRNA gene transcription and other roles |
| Tyr1-P, Thr4-P | Various | Elongation and termination regulation [functions still being clarified] |

**Preinitiation complex (PIC) assembly (TATA-containing promoters):**

1. TFIID (TBP plus TAFs) recognizes the TATA box and core promoter, bending the DNA.
2. TFIIA stabilizes TBP–DNA binding.
3. TFIIB binds, bridging TBP and the polymerase and positioning the transcription start site.
4. Pol II–TFIIF joins.
5. TFIIE and TFIIH are recruited; TFIIH's XPB helicase subunit opens the promoter using ATP, and its CDK7 phosphorylates the CTD.
6. Mediator links activators to the PIC.

```mermaid
flowchart LR
    A["TFIID binds TATA / core promoter"] --> B["TFIIA stabilizes"]
    B --> C["TFIIB recruited"]
    C --> D["Pol II + TFIIF recruited"]
    D --> E["TFIIE + TFIIH recruited: PIC"]
    E --> F["ATP-dependent DNA opening (XPB)"]
    F --> G["Initiation + CTD Ser5 phosphorylation"]
    G --> H["Promoter escape"]
    H --> I["Promoter-proximal pause: NELF, DSIF"]
    I --> J["P-TEFb releases pause; Ser2-P"]
    J --> K["Productive elongation"]
    K --> L["Termination coupled to 3' processing"]
```

**Promoter-proximal pausing.** In metazoans, Pol II frequently pauses about 20–60 nucleotides downstream of the start site, stabilized by DSIF and NELF. The kinase P-TEFb (CDK9–cyclin T) phosphorylates DSIF, NELF, and Ser2 of the CTD to release the pause. Pausing is a major regulatory step for many genes, including heat-shock and developmental genes.

**Elongation factors.** Include DSIF (Spt4/5), NELF, PAF1 complex, Spt6, TFIIS (rescues backtracked enzymes by stimulating RNA cleavage), the FACT chromatin remodeler, and the Elongin and ELL families.

**Termination.** Pol II transcribes past the polyadenylation signal, where the cleavage and polyadenylation machinery cuts the transcript. Two (non-exclusive) models describe the termination of the polymerase afterward: the **allosteric (anti-terminator loss)** model, in which changes in the elongation complex after the polyadenylation signal make it termination-prone, and the **torpedo** model, in which the 5′→3′ exonuclease Xrn2 (Rat1 in yeast) degrades the downstream RNA and dislodges the polymerase. Many data support aspects of both.

#### RNA Polymerase I

- Transcribes the multicopy rDNA repeats into a single 47S precursor (human) that is processed into 18S, 5.8S, and 28S rRNA.
- Initiation requires the **upstream binding factor (UBF)**, **SL1/TIF-IB** (TBP plus TAFs), and **Rrn3/TIF-IA**, which binds Pol I and enables it to join the PIC.
- Termination uses a terminator-binding protein (Reb1 in yeast, TTF1 in mammals).
- Rate of transcription is tightly coupled to cell growth and nutrient status via signaling pathways (for example, TOR, MYC, and p53).

#### RNA Polymerase III

- Transcribes tRNAs, 5S rRNA, U6 snRNA, and other short non-coding RNAs.
- **Three promoter types:** Type 1 (5S rRNA genes; internal control region bound by TFIIIA), Type 2 (tRNA genes; internal A and B boxes bound by TFIIIC), and Type 3 (U6 snRNA and others; upstream elements such as a TATA box, PSE, and DSE, bound by SNAPc and TBP).
- TFIIIB (TBP, Brf1, Bdp1) is the key positioning factor for all types.
- Termination is simple and intrinsic: a run of four or more T residues on the non-template strand, with no need for additional factors.
- Maf1 is a repressor that inhibits Pol III under stress.

#### Plant-Specific Polymerases (Pol IV and Pol V)

Pol IV and Pol V evolved from Pol II in plants and function in **RNA-directed DNA methylation (RdDM)**. Pol IV produces short transcripts converted to double-stranded RNA by RDR2 and then cleaved by DCL3 into 24-nucleotide siRNAs. Pol V produces scaffold transcripts that base-pair with siRNA-loaded AGO4, recruiting DNA methyltransferases to silence transposons and repeats.

### Archaeal RNA Polymerase

Archaeal RNAP is a multisubunit enzyme homologous to eukaryotic Pol II. Its initiation machinery resembles a simplified Pol II system.

| Archaeal factor | Eukaryotic counterpart |
| --- | --- |
| TBP | TBP |
| TFB | TFIIB |
| TFE | TFIIE (α subunit) |
| Spt4/5 | DSIF |
| TFS | TFIIS |

Archaeal promoters typically contain a TATA box and a BRE element. Archaea thus provide a useful model for understanding the core of the eukaryotic transcription machinery.

### Single-Subunit RNA Polymerases

#### Bacteriophage T7 RNAP

- A single ~99 kDa polypeptide with a right-hand polymerase fold (palm, fingers, thumb), related to DNA polymerase I and reverse transcriptases.
- Recognizes a 17–23 bp promoter and needs no accessory factors for initiation.
- Highly processive and fast; widely used for *in vitro* transcription, RNA production for vaccines and structural biology, and in recombinant protein expression systems (such as pET vectors with DE3 lysogens).

#### Mitochondrial RNAP (POLRMT)

- A phage-type single-subunit polymerase encoded in the nucleus. In humans, POLRMT works with TFAM and TFB2M to initiate transcription of the circular mitochondrial genome, and with TEFM for elongation.
- Mitochondrial transcription typically produces long polycistronic transcripts that are processed by cleavage at tRNA sequences ("tRNA punctuation model").

#### Plastids

Plastids use a plastid-encoded multisubunit RNAP (PEP, bacterial-like, with nuclear-encoded sigma factors) together with nuclear-encoded phage-type RNAP (NEP).

### RNA-Dependent RNA Polymerases

RNA-dependent RNA polymerases (RdRPs) copy RNA templates and are the core of replication in most RNA viruses (including coronaviruses, influenza, hepatitis C virus, and poliovirus). They share a conserved palm domain and several catalytic motifs (A–G). Because they lack proofreading in many viruses (coronaviruses are a notable exception with an exonuclease partner), error rates are high, around $10^{-6}$ to $10^{-4}$ per nucleotide [approximate]. Nucleoside analog drugs such as remdesivir and sofosbuvir target viral RdRPs. Eukaryotic cellular RdRPs (for example, in plants, fungi, and nematodes) amplify small RNAs in RNA interference pathways.

### Comparison of Initiation Strategies

| Polymerase | Promoter-recognition mechanism | Template melting |
| --- | --- | --- |
| Bacterial RNAP | $\sigma$ factor binds −35 and −10 elements | Spontaneous isomerization (no ATP hydrolysis required) in most cases; $\sigma^{54}$ requires an activator ATPase |
| Pol II | TFIID/TBP and other general factors | ATP-dependent, via TFIIH (XPB translocase) |
| Pol I | UBF and SL1 | Largely ATP-independent in vitro |
| Pol III | TFIIIC/TFIIIB | ATP-independent |
| T7 RNAP | Direct DNA binding of promoter | Spontaneous |

### Regulation of RNA Polymerase Activity

- **Bacteria:**
  - Sigma-factor competition and anti-sigma factors (for example, the anti-$\sigma^{70}$ protein Rsd).
  - **Stringent response:** the alarmone (p)ppGpp, together with DksA, binds RNAP to downregulate rRNA promoters during amino acid starvation.
  - Activators (such as CAP/CRP, which binds the $\alpha$ CTD and $\sigma$ region 4) and repressors (such as LacI) at the promoter level.
  - **Attenuation and riboswitches** regulate elongation and termination.
- **Eukaryotes:**
  - Activators, repressors, and coactivators (Mediator, SAGA, histone acetyltransferases).
  - Chromatin structure: nucleosomes impede Pol II, and remodelers and histone chaperones assist passage.
  - Post-translational modification of the CTD and of elongation factors.
  - Enhancer–promoter looping, and topologically associating domains.
  - Transcriptional condensates formed by phase separation have been proposed to concentrate factors [an active area of investigation; contested in detail].

### Transcription Rates and Energetics

Typical elongation rates of RNAP (mean, including pausing):

| Enzyme | Approximate elongation rate |
| --- | --- |
| *E. coli* RNAP | ~40–80 nt/s |
| Eukaryotic Pol II | ~1–4 kb/min (about 15–70 nt/s) in cells |
| T7 RNAP | ~200–250 nt/s |

[Rates vary by gene, sequence, temperature, and measurement method.]

**Example (time to transcribe a gene)**

For a human gene of length $L = 100{,}000$ nt (100 kb) and an average Pol II rate of $v = 2$ kb/min:

$$t = \frac{L}{v} = \frac{100\ \text{kb}}{2\ \text{kb/min}} = 50\ \text{min}$$

```python
def transcription_time_minutes(length_nt: int, rate_nt_per_s: float) -> float:
    return length_nt / rate_nt_per_s / 60.0

gene_length = 100_000
rate = 2000 / 60  # 2 kb/min expressed in nt per second
print(f"Time: {transcription_time_minutes(gene_length, rate):.1f} min")

# E. coli lacZ (about 3,075 nt) at 50 nt/s
print(f"lacZ: {transcription_time_minutes(3075, 50):.2f} min")
```

**Output**



```
Time: 50.0 min
lacZ: 1.03 min
```

### Pausing, Backtracking, and Proofreading

- **Pausing:** Elongation is discontinuous. **Elemental pauses** arise from sequence-dependent rearrangements in the active site. **Hairpin-stabilized pauses** involve an RNA hairpin in the exit channel.
- **Backtracking:** The enzyme slides backward along the DNA, extruding the RNA 3′ end into the secondary channel and disengaging it from the active site. Backtracked complexes are arrested unless rescued.
- **Rescue:** GreA and GreB (bacteria) or TFIIS (Pol II) stimulate the intrinsic endonuclease activity of RNAP, cleaving the extruded RNA and generating a new 3′-end.
- **Proofreading:** Misincorporated nucleotides promote pausing and backtracking, and cleavage can excise the error. RNAP proofreading is less efficient than that of replicative DNA polymerases, so transcription is less accurate than replication.

### Inhibitors of RNA Polymerases

| Inhibitor | Target | Mechanism | Use or relevance |
| --- | --- | --- | --- |
| **Rifampicin** (rifampin) | Bacterial $\beta$ subunit | Binds in the RNA exit channel and blocks extension past a 2–3 nt RNA | Antibiotic for tuberculosis and other infections |
| **Fidaxomicin** | Bacterial RNAP (switch region) | Traps the clamp open, blocking open complex formation | *Clostridioides difficile* infection |
| **Actinomycin D** | DNA (intercalator) | Blocks elongation by all RNAPs by binding the template | Research tool; chemotherapy |
| **$\alpha$-Amanitin** | Pol II (strong), Pol III (weaker) | Binds near the bridge helix and trigger loop, slowing translocation | Toxin from *Amanita phalloides*; used to distinguish polymerases |
| **Triptolide** | TFIIH (XPB) | Inhibits ATPase activity needed for promoter opening | Research tool; anti-proliferative |
| **Flavopiridol** | CDK9 (P-TEFb) | Blocks pause release | Research tool; investigational therapy |
| **$\alpha$-Amanitin-resistant mutants** | Pol II Rpb1 | Altered binding site | Used in genetic studies |
| **Remdesivir** | Viral RdRP | Nucleotide analog that causes delayed chain termination | Antiviral |

### Experimental Methods for Studying RNA Polymerases

| Method | What it reveals |
| --- | --- |
| *In vitro* transcription (run-off assays) | Promoter strength, factor requirements |
| Footprinting (DNase I, KMnO₄) | Promoter contacts and extent of melted DNA (KMnO₄ reacts with unpaired thymines) |
| Cryo-EM and X-ray crystallography | Atomic structures of initiation, elongation, and termination complexes |
| Single-molecule methods (optical tweezers, smFRET) | Pausing, translocation, and force generation |
| ChIP-seq and CUT&RUN | Genome-wide polymerase and factor occupancy |
| NET-seq, PRO-seq, GRO-seq | Nascent transcript and polymerase position at nucleotide resolution |
| RNA-seq | Steady-state transcript levels |
| Genetic selection (for example, *rpoB* mutants) | Functional dissection of subunits and drug resistance |

**Example (computing pausing index from PRO-seq data)**

The Pol II **pausing index** (traveling ratio variant) compares polymerase density in the promoter-proximal region to the gene body:

$$\text{Pausing index} = \frac{\text{reads per kb in the promoter-proximal window}}{\text{reads per kb in the gene body}}$$

```python
def pausing_index(pp_reads, pp_len_bp, gb_reads, gb_len_bp):
    pp_density = pp_reads / (pp_len_bp / 1000.0)
    gb_density = gb_reads / (gb_len_bp / 1000.0)
    return pp_density / gb_density

# Promoter-proximal window: 500 reads over 500 bp
# Gene body: 600 reads over 10,000 bp
print(round(pausing_index(500, 500, 600, 10_000), 1))
```

**Output**



```
16.7
```

A high index suggests strong pausing, though window definitions vary across studies.

### Evolutionary Relationships

```mermaid
flowchart TD
    A["Last universal common ancestor: multisubunit RNAP"] --> B["Bacterial RNAP: alpha2 beta beta' omega"]
    A --> C["Archaeal RNAP: about 11-13 subunits"]
    C --> D["Eukaryotic Pol II"]
    C --> E["Eukaryotic Pol I"]
    C --> F["Eukaryotic Pol III"]
    D --> G["Plant Pol IV and Pol V"]
    H["Phage-type single-subunit RNAP"] --> I["T7 RNAP"]
    H --> J["Mitochondrial POLRMT"]
    K["Viral and cellular RdRPs"] --- L["Separate lineage"]
```

The multisubunit RNAPs form a single homologous family. The duplication events giving rise to Pol I, II, and III occurred early in eukaryotic evolution. Phage-type RNAPs belong to the nucleotidyltransferase superfamily with DNA polymerase I and reverse transcriptases. Their relationship to multisubunit RNAPs is evolutionary distant at best, and the multisubunit enzymes' common ancestry is not shared with them.

### Summary Diagram of Key Domains (Multisubunit RNAP)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img">
<title>Simplified multisubunit RNAP architecture (svg_diagram)</title>
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Simplified multisubunit RNAP architecture (svg_diagram)</text>
<ellipse cx="350" cy="170" rx="170" ry="110" fill="#e8f0fe" stroke="#1f2937" stroke-width="2" />
<text x="350" y="120" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Catalytic cleft (largest two subunits)</text>
<circle cx="350" cy="170" r="16" fill="#fce8e6" stroke="#1f2937" />
<text x="350" y="175" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Mg²⁺</text>
<text x="350" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Active site</text>
<line x1="20" y1="150" x2="190" y2="160" stroke="#1f2937" stroke-width="3" marker-end="url(#ah)" />
<text x="20" y="140" font-family="sans-serif" font-size="12" fill="#111111">Downstream DNA</text>
<line x1="500" y1="200" x2="680" y2="240" stroke="#9a3412" stroke-width="3" marker-end="url(#ah)" />
<text x="560" y="262" font-family="sans-serif" font-size="12" fill="#9a3412">Nascent RNA exit</text>
<line x1="350" y1="60" x2="350" y2="100" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="360" y="62" font-family="sans-serif" font-size="12" fill="#111111">Clamp (mobile)</text>
<line x1="350" y1="320" x2="350" y2="285" stroke="#1f2937" stroke-width="2" marker-end="url(#ah)" />
<text x="360" y="316" font-family="sans-serif" font-size="12" fill="#111111">Secondary channel (NTP entry)</text>
</svg>

### Common Misconceptions

1. **"RNA polymerase needs a primer."** It does not; it initiates *de novo*, though initiation often begins with a purine.
2. **"Sigma factor stays bound throughout transcription."** Sigma is released at least partially after promoter escape, and its retention can vary.
3. **"All eukaryotic RNA is made by Pol II."** Pol I and Pol III make the bulk of cellular RNA by mass (rRNA and tRNA), and Pol II makes the most diverse set of products.
4. **"Eukaryotes have only one RNA polymerase because they have one genome."** Eukaryotes have at least three nuclear enzymes plus organellar ones.
5. **"RNAP proofreads as well as DNA polymerase."** RNAP's accuracy is orders of magnitude lower, which is tolerated because RNA molecules are transient.
6. **"The template strand and the coding strand are the same."** The RNA sequence matches the coding strand; the template strand is read.

### Applications and Significance

- **Medicine:** Rifamycins treat tuberculosis. Fidaxomicin treats *C. difficile*. RdRP inhibitors treat viral infections. Resistance mutations in *rpoB* are common in rifampicin-resistant *Mycobacterium tuberculosis*.
- **Biotechnology:** T7 RNAP underlies *in vitro* transcription for mRNA vaccine production, RNA structural studies, and recombinant protein expression systems.
- **Synthetic biology:** Orthogonal RNAPs and sigma factors enable layered genetic circuits.
- **Basic research:** Cryo-EM structures of RNAPs have revealed detailed mechanisms of promoter melting, translocation, and regulation.
- **Disease:** Mutations in Pol III subunits cause leukodystrophies, and mutations in Pol I and Pol III subunits cause Treacher Collins syndrome, among other conditions. Mutations in Pol II regulators are linked to cancers and developmental disorders [some links are well-established, others still emerging].

**Conclusion**

RNA polymerases are the central enzymes of gene expression, converting DNA sequence into RNA through a conserved catalytic mechanism built on a shared multisubunit core. Bacteria use one enzyme directed by sigma factors, whereas eukaryotes divide the labor among Pol I, II, and III (with additional plant-specific enzymes) assisted by elaborate general transcription factors, Mediator, and the CTD code. Single-subunit phage-type enzymes and viral RdRPs represent separate evolutionary solutions. Regulation of initiation, pausing, elongation, and termination provides numerous control points that shape cellular phenotypes, and RNAPs are major targets for antibiotics, antivirals, and research tools.

**Related Topics**

- Promoter architecture and consensus elements in bacteria and eukaryotes
- General transcription factors and the preinitiation complex
- Mediator complex and enhancer-driven transcription
- CTD phosphorylation code and co-transcriptional RNA processing
- Transcription termination mechanisms (Rho, torpedo, allosteric models)
- Operons and transcriptional regulation in bacteria
- Chromatin remodeling and nucleosome passage during transcription
- RNA-directed DNA methylation and plant polymerases
- Mitochondrial gene expression
- Structural biology of transcription complexes (cryo-EM)
- Antibiotic resistance mechanisms targeting RNAP
- Viral replication and RdRP inhibitors
## Double Strand Break Repair


### Overview

A **DNA double-strand break (DSB)** is a severance of both strands of the double helix at positions close enough that base pairing and chromatin structure alone cannot hold the two ends together. DSBs are among the most cytotoxic DNA lesions. A single unrepaired DSB can be lethal to a cell, and misrepaired DSBs produce deletions, insertions, translocations and other rearrangements that drive cancer and genetic disease.

Refresher on the DNA damage response: cells detect DNA lesions through sensor kinases of the PI3K-like family (**ATM**, **ATR** and **DNA-PKcs**), which phosphorylate substrates that arrest the cell cycle, modify chromatin and recruit repair factors. A hallmark of DSB signaling is phosphorylation of histone variant H2AX at serine 139 (**γH2AX**), which spreads over a megabase-scale chromatin domain around the break.

Cells do not have a single DSB repair pathway. They have several, and the choice among them is regulated by cell-cycle phase, the structure of the DNA ends, chromatin context and the proteins present at the break.

**Key Points**

- The two major pathways are **non-homologous end joining (NHEJ)**, which ligates ends with little or no processing, and **homologous recombination (HR)**, which copies sequence from a homologous template and is largely error-free.
- Minor or backup pathways are **alternative end joining (alt-EJ**, also called **microhomology-mediated end joining, MMEJ**, or **polymerase theta-mediated end joining, TMEJ)** and **single-strand annealing (SSA)**. Both are intrinsically mutagenic because they delete sequence.
- **Pathway choice** is governed largely by **DNA end resection**. Ends that stay unresected are channeled into NHEJ. Ends that are resected to produce 3′ single-stranded DNA are channeled into HR, alt-EJ or SSA.
- The central antagonism is between **53BP1 (with RIF1 and shieldin)**, which blocks resection, and **BRCA1 (with CtIP)**, which promotes it.
- DSBs arise from endogenous sources (replication fork collapse, reactive oxygen species, topoisomerase cleavage complexes, programmed breaks during V(D)J recombination, class-switch recombination and meiosis) and exogenous sources (ionizing radiation, radiomimetic drugs such as bleomycin, topoisomerase poisons such as etoposide, and nucleases such as Cas9).
- Defects in DSB repair genes cause cancer predisposition, immunodeficiency, neurodegeneration and radiosensitivity. Targeting repair pathways is a major therapeutic strategy (for example PARP inhibitors in *BRCA*-deficient cancers).

### Sources and Chemistry of DSBs

| Source | Mechanism | Typical end structure |
| --- | --- | --- |
| Ionizing radiation | Direct energy deposition and radical attack on both strands | "Dirty" ends with blocked termini (3′-phosphoglycolate, 3′-phosphate, 5′-OH), often in clusters of lesions |
| Radiomimetic drugs (bleomycin, neocarzinostatin) | Oxidative cleavage | Blocked or damaged ends |
| Topoisomerase II poisons (etoposide) | Trapping of the cleavage complex with a covalent 5′-phosphotyrosyl protein bond | Protein-linked 5′ ends |
| Topoisomerase I poisons (camptothecin) | Trapped TOP1 cleavage complex, converted to a DSB when a replication fork collides | Protein-linked 3′ end on one side |
| Replication fork collapse | Run-off at a single-strand nick, or nuclease cleavage of stalled forks | One-ended DSB (single-ended DSB, seDSB) |
| Programmed breaks | RAG1/RAG2 (V(D)J), AID-initiated lesions (class-switch recombination), SPO11 (meiosis) | Hairpin-sealed coding ends (RAG), protein-linked 5′ ends (SPO11) |
| Programmed nuclease | Cas9, restriction enzymes, I-SceI | Typically blunt (Cas9) or defined overhangs |
| Mechanical or chromatin stress | Dicentric chromosomes, nuclear envelope rupture | Variable |

The **structure of the ends** matters. Blunt or compatible-overhang ends are easy to ligate. Dirty ends require cleaning by enzymes such as Artemis, PNKP, TDP1 and TDP2 before they can be joined. One-ended DSBs from replication cannot be rejoined by NHEJ in a productive way because there is no second end, so they require HR.

### Detection and Signaling

```mermaid
flowchart TD
    A["Double-strand break"] --> B["MRN complex (MRE11-RAD50-NBS1) and Ku70-Ku80 compete for the ends"]
    B --> C["ATM activation (via MRN) and DNA-PKcs activation (via Ku)"]
    C --> D["H2AX phosphorylation (gamma-H2AX) spreads in chromatin"]
    D --> E["MDC1 binds gamma-H2AX; RNF8 and RNF168 ubiquitylate histones"]
    E --> F["53BP1 and BRCA1-A complex are recruited"]
    F --> G{"Pathway choice: is the end resected?"}
    G -- "No resection (53BP1-RIF1-shieldin)" --> H["Classical NHEJ"]
    G -- "Limited resection" --> I["Alt-EJ / MMEJ (Pol theta)"]
    G -- "Extensive resection, S/G2 phase" --> J["Homologous recombination"]
    G -- "Resection exposes flanking repeats" --> K["Single-strand annealing"]
```

#### Sensors

- **Ku70/Ku80 (Ku heterodimer).** A ring-shaped complex with very high affinity for DNA ends (roughly $10^9$ M⁻¹ order of magnitude is often cited) that threads onto the DNA end. It is abundant (hundreds of thousands of copies per cell), and it is thought to be the first factor to arrive at most DSBs in G1 and throughout the cell cycle. Ku recruits **DNA-PKcs**.
- **MRE11-RAD50-NBS1 (MRN).** A complex with nuclease activity (MRE11) and ATPase activity (RAD50) that tethers DNA ends through the RAD50 zinc hook and activates ATM. NBS1 recruits ATM and CtIP.
- **PARP1.** Rapidly binds DNA breaks and synthesizes poly(ADP-ribose), recruiting repair proteins and aiding chromatin relaxation. It also contributes to alt-EJ.

#### Signal Amplification

1. **ATM** (activated by MRN) phosphorylates H2AX, MDC1, 53BP1, CHK2, p53 and many other substrates.
2. **MDC1** binds γH2AX and recruits more MRN and ATM, which spreads the signal.
3. **RNF8** and **RNF168** are E3 ubiquitin ligases that add K63-linked ubiquitin to histone H1 and ubiquitylate H2A at lysine 13 or 15 (H2AK15ub).
4. **53BP1** recognizes H4K20 dimethylation (H4K20me2) together with H2AK15ub, and **BRCA1-A** complex members recognize ubiquitin marks. This chromatin code controls access to the break.

The mark **H4K20me0** (unmethylated H4K20) on newly synthesized histones in S phase, recognized by BARD1 (the partner of BRCA1), is one mechanism that favors BRCA1 and HR in S/G2 phase. This links pathway choice to cell-cycle phase.

### Classical Non-Homologous End Joining (c-NHEJ)

NHEJ is the dominant pathway in mammalian cells in G1 and operates throughout the cell cycle. It ligates DSB ends directly with minimal or no use of sequence homology, so it is fast (half-time of tens of minutes) but can be mutagenic if ends must be processed.

#### Core Factors

| Factor | Role |
| --- | --- |
| **Ku70/Ku80** | Binds ends, protects them from degradation, serves as a scaffold |
| **DNA-PKcs (PRKDC)** | Large serine/threonine kinase; forms the DNA-PK holoenzyme with Ku; autophosphorylation regulates end access and DNA-PKcs dissociation |
| **Artemis (DCLRE1C)** | Endonuclease activated by DNA-PKcs; opens hairpins and trims 5′ and 3′ overhangs |
| **XRCC4** | Scaffold that stabilizes DNA ligase IV |
| **DNA ligase IV (LIG4)** | Catalyzes the final ligation |
| **XLF (Cernunnos, NHEJ1)** | Structural factor that interacts with XRCC4 and forms filaments that bridge DNA ends |
| **PAXX** | Paralog of XRCC4 and XLF that binds Ku and supports synapsis |
| **Pol μ and Pol λ (X-family polymerases)** | Fill short gaps, add nucleotides to ends; Pol μ can act template-independently |
| **TdT** | Terminal deoxynucleotidyl transferase; adds non-templated nucleotides during V(D)J recombination in lymphocytes |
| **PNKP, APLF, WRN, aprataxin, TDP1, TDP2** | End-processing enzymes for blocked termini |

#### Mechanism

1. **End recognition and protection.** Ku binds both ends within seconds and recruits DNA-PKcs.
2. **Synapsis.** The two ends are brought together. A "long-range synaptic complex" involves DNA-PKcs and XLF-XRCC4 filaments. A "short-range complex" positions ends for ligation, with LIG4-XRCC4-XLF. Both Ku and DNA-PKcs can be seen in structures of these complexes by cryo-EM.
3. **End processing.** If ends are not directly ligatable, Artemis trims overhangs and hairpins, polymerases μ and λ fill gaps, and PNKP and other enzymes repair termini.
4. **Ligation.** DNA ligase IV seals the two strands in complex with XRCC4 (and XLF). LIG4 can ligate mismatched or non-complementary ends, and can ligate across a gap in some contexts, which gives NHEJ its flexibility.
5. **Ku removal.** Ku remains on DNA after ligation and is removed by proteasome-mediated degradation or by nucleases in a process that is not fully resolved [Unverified].

#### Fidelity

Perfectly compatible ends (for example from two clean cuts with the same enzyme) are often rejoined precisely. Ends that require processing are joined with small deletions or insertions, usually a few nucleotides. Therefore NHEJ is "error-prone" in a context-dependent sense. In many physiologic settings, such as repair of Cas9 breaks, NHEJ is often accurate for the two ends of the same break, and indels reflect re-cutting cycles. This view is consistent with data from several studies, but the proportion depends on the end structure and the cell type [Unverified for specific systems].

### Homologous Recombination (HR)

HR uses a homologous DNA sequence, typically the **sister chromatid** in S and G2 phases, as a template to restore the lost information at the break site. Because the sister contains identical sequence, HR is high fidelity. HR also repairs one-ended DSBs at collapsed forks and interstrand crosslinks.

#### Step 1: DNA End Resection

Resection generates 3′ single-stranded DNA tails and commits the break to HR (or alt-EJ or SSA).

- **Initiation (short-range resection).** The **MRE11-RAD50-NBS1 (MRN)** complex, with **CtIP (RBBP8; Sae2 in yeast)**, makes an endonucleolytic cut on the 5′ strand some distance (tens of bases) from the DNA end, then MRE11 degrades back toward the end with 3′→5′ exonuclease activity. This is important for removal of protein adducts (such as Spo11 and trapped topoisomerases) and for ends bound by Ku. CtIP is activated by CDK phosphorylation (at S327 and T847 in humans), linking HR to S/G2.
- **Extension (long-range resection).** **EXO1** (5′→3′ exonuclease) or **DNA2** (nuclease-helicase) acting with **BLM** (or WRN) helicase extends resection over hundreds to thousands of nucleotides.
- **RPA coating.** The single-stranded 3′ tail is bound by **RPA**, which protects it, removes secondary structure and activates ATR through ATRIP and **TOPBP1**.

#### Step 2: RAD51 Filament Formation

**BRCA2** (with PALB2 and BRCA1) loads **RAD51** onto RPA-coated ssDNA and displaces RPA. BRCA2 contains eight BRC repeats that bind RAD51 and a C-terminal domain that stabilizes filaments. RAD51 paralogs (RAD51B, RAD51C, RAD51D, XRCC2, XRCC3, and the SWSAP1-SWS1 complex) assist filament assembly and stability. Bacterial RecA and yeast Rad51 are homologs.

The RAD51 nucleoprotein filament is a right-handed helix that stretches the DNA, with about three nucleotides per RAD51 monomer, and is the active species for homology search.

#### Step 3: Homology Search and Strand Invasion

The filament scans the genome for homologous duplex DNA and, on finding it, invades to form a **displacement loop (D-loop)**, pairing the 3′ end with the complementary strand of the template. RAD54 (a SWI2/SNF2-family translocase) promotes strand invasion and later removes RAD51 from the heteroduplex. The speed and mechanism of the homology search in the crowded nucleus are active research topics.

#### Step 4: DNA Synthesis

The invading 3′ end is extended by a polymerase, **Pol δ** (with PCNA and RFC) in most models, using the donor as template. Pol η and other polymerases can contribute.

#### Step 5: Resolution Sub-pathways

```mermaid
flowchart TD
    A["3' ssDNA tail coated with RAD51 invades homologous duplex"] --> B["D-loop formed; Pol delta extends the invading 3' end"]
    B --> C{"Fate of the D-loop"}
    C -- "Displaced and re-annealed" --> D["Synthesis-dependent strand annealing (SDSA): non-crossover"]
    C -- "Second end captured" --> E["Double Holliday junction (dHJ)"]
    E --> F["Dissolution by BLM-TOP3A-RMI1-RMI2: non-crossover"]
    E --> G["Resolution by GEN1, SLX1-SLX4-MUS81-EME1: crossover or non-crossover"]
    C -- "One-ended break" --> H["Break-induced replication (BIR)"]
```

| Sub-pathway | Description | Outcome |
| --- | --- | --- |
| **Synthesis-dependent strand annealing (SDSA)** | The extended strand is displaced from the D-loop (by helicases such as RTEL1, FANCM, BLM) and anneals to the other end of the break | Non-crossover; the predominant route in somatic mitotic cells |
| **Double Holliday junction (dHJ) dissolution** | The second end is captured, forming a dHJ; BLM-TOP3A-RMI1-RMI2 ("dissolvasome") migrates the junctions together and decatenates them | Non-crossover; avoids loss of heterozygosity |
| **dHJ resolution** | Structure-selective nucleases (GEN1, SLX1-SLX4 with MUS81-EME1) cut the junctions | Crossover or non-crossover |
| **Break-induced replication (BIR)** | An invading end initiates replication that can proceed to the chromosome end (using Pol32/POLD3 and PIF1 helicase) | Conservative DNA synthesis, mutagenic; used for one-ended breaks and in ALT telomeres |

Crossovers in mitotic cells can cause **loss of heterozygosity (LOH)** and gross rearrangements, so cells have mechanisms (BLM dissolution, anti-recombinases such as FANCJ, RTEL1 and the Srs2/FBH1 helicases) that limit them. In meiosis, crossovers are required for chromosome segregation and are generated mainly by MutLγ (MLH1-MLH3) and EXO1 acting on single-end invasion intermediates.

### Alternative End Joining (Alt-EJ / MMEJ / TMEJ)

Alt-EJ is a **resection-dependent** pathway that anneals short **microhomologies (2 to 20 nt, most often 2 to 6 nt)** exposed on resected ends. It works in the absence of core NHEJ and HR factors and may function even when they are present, particularly at HR-deficient or complex breaks.

#### Mechanism

1. **Limited resection** (MRN-CtIP) exposes 3′ overhangs.
2. **PARP1** and **Pol θ (POLQ)** are recruited. Pol θ is a large protein with an N-terminal helicase domain and a C-terminal polymerase domain. The helicase domain removes RPA and promotes annealing, and the polymerase domain extends the annealed microhomology.
3. **Annealing** of microhomologous sequences generates 3′ flaps that are removed by **FEN1** or ERCC1-XPF.
4. **Gap filling** by Pol θ or other polymerases, then **ligation** by **DNA ligase III (with XRCC1)** or ligase I.

#### Features

- Produces **deletions** flanking the break and characteristic **microhomology at the junction**, along with templated insertions, so it is a mutagenic pathway.
- **Pol θ-mediated end joining (TMEJ)** is essential for the survival of cells with *BRCA1/2* defects, which explains the synthetic lethality of POLQ loss with HR deficiency. Small-molecule inhibitors of the Pol θ polymerase or helicase domains have been developed and tested in early clinical trials [clinical benefit is not yet established].
- Evidence suggests that alt-EJ is more active in S and G2 phases and in the presence of chromosome translocation events, where it contributes to oncogenic rearrangements.

### Single-Strand Annealing (SSA)

SSA repairs DSBs that lie **between two direct repeats**. After extensive resection exposes complementary single-stranded repeats on each side of the break, the repeats anneal.

- **RAD52** (which has a major role in SSA) promotes annealing of RPA-coated strands. In humans, RAD52 is also a backup factor in HR when BRCA2 is lost.
- The non-homologous 3′ tails are removed by **ERCC1-XPF** (Rad1-Rad10 in yeast), and the gaps are filled and ligated.
- The outcome is always a **deletion** of one of the repeats and the sequence between them, so SSA is mutagenic.

Because the human genome is rich in repeats (for example Alu elements), SSA can contribute to genomic rearrangements.

### Pathway Choice

| Determinant | Favors NHEJ | Favors HR (or other resection-based pathways) |
| --- | --- | --- |
| Cell cycle | G1 (and throughout) | S and G2 (sister chromatid available; CDK activity high) |
| End structure | Blunt, or ends that are ligatable | Complex ends, protein-linked ends, one-ended breaks |
| Key chromatin proteins | 53BP1, RIF1, shieldin (REV7, SHLD1-3), CST, polymerase α-primase fill-in | BRCA1-BARD1, CtIP, MRN, EXO1, DNA2 |
| Ku and DNA-PKcs | Bound and stabilized | Removed by MRN-CtIP processing |
| Histone marks | H4K20me2 recognized by 53BP1 | H4K20me0 recognized by BARD1 |

#### The 53BP1–BRCA1 Antagonism

- **53BP1** with its effectors **RIF1** and the **shieldin complex (SHLD1, SHLD2, SHLD3, REV7/MAD2L2)** binds the resected ends and prevents further nucleolytic processing. The **CST-Pol α-primase** complex then fills in the 5′ strand ("fill-in"), restoring a near-blunt end for NHEJ.
- **BRCA1-BARD1** antagonizes 53BP1 by promoting its dephosphorylation and displacement, and by promoting CtIP-mediated resection.
- In *BRCA1*-deficient cells, loss of 53BP1 or shieldin components restores resection and partly restores HR, which is a mechanism of **resistance to PARP inhibitors**. Other mechanisms include reversion mutations that restore the open reading frame of *BRCA1* or *BRCA2*, upregulation of drug efflux pumps, and replication fork protection.

#### Phosphorylation and Cell Cycle

CDK phosphorylation of CtIP, EXO1 and other factors during S and G2 raises resection. This keeps HR from acting in G1, where there is no sister chromatid, and where HR using a homologous chromosome could cause LOH.

### Mathematical Description of Repair Kinetics

DSB repair is often biphasic: a fast component (mostly NHEJ, with a half-time of tens of minutes) and a slow component (mostly HR and processed breaks, with a half-time of several hours). The number of unrepaired breaks $N(t)$ is commonly modeled as:

$$N(t) = N_f e^{-k_f t} + N_s e^{-k_s t}$$

where $N_f$ and $N_s$ are the numbers of breaks repaired by the fast and slow processes with rate constants $k_f$ and $k_s$. The half-time of each process is:

$$t_{1/2} = \frac{\ln 2}{k}$$

The model also guides radiobiology. The **linear-quadratic model** of cell survival after dose $D$ is:

$$S(D) = e^{-\alpha D - \beta D^2}$$

where $\alpha$ reflects lethal lesions produced by a single event and $\beta$ reflects lethal lesions produced by the interaction of two independent events (as in misrepair or incorrect pairing of ends from two different breaks).

**Example**

The script below models a biphasic decline in the number of unrepaired DSBs after a radiation dose, with illustrative (not measured) parameters, and evaluates the linear-quadratic survival fraction.

```python
import math

# Biphasic repair model with illustrative parameters
N_f, t_half_f = 30.0, 0.5   # fast component: breaks and half-time (hours)
N_s, t_half_s = 10.0, 6.0   # slow component
k_f = math.log(2) / t_half_f
k_s = math.log(2) / t_half_s

print(f"{'time (h)':>8} | {'unrepaired DSBs':>15}")
for t in (0, 0.5, 1, 2, 4, 8, 16, 24):
    N = N_f * math.exp(-k_f * t) + N_s * math.exp(-k_s * t)
    print(f"{t:>8} | {N:15.1f}")

# Linear-quadratic survival with illustrative alpha and beta (Gy^-1, Gy^-2)
alpha, beta = 0.2, 0.05
print()
for D in (0, 2, 4, 6, 8):
    S = math.exp(-alpha * D - beta * D**2)
    print(f"Dose {D} Gy -> surviving fraction {S:.3f}")
```

**Output**

```text
time (h) | unrepaired DSBs
       0 |            40.0
     0.5 |            23.9
       1 |            16.3
       2 |            10.0
       4 |             6.3
       8 |             4.0
      16 |             1.6
      24 |             0.6

Dose 0 Gy -> surviving fraction 1.000
Dose 2 Gy -> surviving fraction 0.449
Dose 4 Gy -> surviving fraction 0.202
Dose 6 Gy -> surviving fraction 0.067
Dose 8 Gy -> surviving fraction 0.012
```

These numbers are illustrative. Real kinetics depend on cell type, radiation quality, chromatin context and the assay used (for example γH2AX foci resolution versus pulsed-field gel electrophoresis).

(svg_diagram) appears in the label of the following illustration comparing the end-joining and homology-based outcomes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" font-family="sans-serif" font-size="13">
<text x="380" y="20" text-anchor="middle" font-weight="bold" fill="currentColor">Major DSB Repair Outcomes (svg_diagram)</text>

<text x="40" y="50" font-weight="bold" fill="currentColor">Double-strand break</text>

<line x1="40" y1="75" x2="340" y2="75" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="90" x2="340" y2="90" stroke="currentColor" stroke-width="3" />

<line x1="372" y1="75" x2="700" y2="75" stroke="currentColor" stroke-width="3" />

<line x1="372" y1="90" x2="700" y2="90" stroke="currentColor" stroke-width="3" />

<text x="356" y="68" text-anchor="middle" fill="`#ef4444`" font-size="16">✗</text>

<text x="40" y="130" font-weight="bold" fill="currentColor">A. Classical NHEJ (G1 and all phases): ligate with little processing</text>

<line x1="40" y1="155" x2="700" y2="155" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="170" x2="700" y2="170" stroke="currentColor" stroke-width="3" />

<rect x="340" y="148" width="24" height="29" fill="`#f59e0b`" fill-opacity="0.4" stroke="`#f59e0b`" />

<text x="352" y="195" text-anchor="middle" font-size="11" fill="currentColor">Ku, DNA-PKcs, XRCC4-LIG4 (possible small indel)</text>

<text x="40" y="225" font-weight="bold" fill="currentColor">B. Alt-EJ / MMEJ: anneal microhomology after limited resection (deletion)</text>

<line x1="40" y1="250" x2="330" y2="250" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="265" x2="300" y2="265" stroke="currentColor" stroke-width="3" />

<line x1="378" y1="250" x2="700" y2="250" stroke="currentColor" stroke-width="3" />

<line x1="408" y1="265" x2="700" y2="265" stroke="currentColor" stroke-width="3" />

<rect x="318" y="244" width="24" height="12" fill="`#ef4444`" fill-opacity="0.4" stroke="`#ef4444`" />

<rect x="366" y="244" width="24" height="12" fill="`#ef4444`" fill-opacity="0.4" stroke="`#ef4444`" />

<text x="352" y="290" text-anchor="middle" font-size="11" fill="currentColor">microhomology (red) anneals; Pol theta and LIG3 complete the join</text>

<text x="40" y="325" font-weight="bold" fill="currentColor">C. Homologous recombination (S and G2): copy from sister chromatid</text>

<line x1="40" y1="350" x2="700" y2="350" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="365" x2="700" y2="365" stroke="currentColor" stroke-width="3" />

<line x1="40" y1="410" x2="700" y2="410" stroke="`#3b82f6`" stroke-width="3" />

<line x1="40" y1="425" x2="700" y2="425" stroke="`#3b82f6`" stroke-width="3" />

<rect x="340" y="344" width="24" height="27" fill="`#22c55e`" fill-opacity="0.4" stroke="`#22c55e`" />

<text x="352" y="445" text-anchor="middle" font-size="11" fill="currentColor">repaired region (green) is copied from the intact sister (blue): error-free restoration</text>

<text x="40" y="463" font-size="10" fill="currentColor">Legend: black = broken chromatid, blue = intact sister, red = microhomology, green = restored sequence</text>

</svg>

### Programmed DSBs in Physiological Processes

#### V(D)J Recombination

In developing B and T lymphocytes, **RAG1/RAG2** introduce DSBs at recombination signal sequences, creating a **hairpin-sealed coding end** and a **blunt signal end**. Hairpins are opened by **Artemis-DNA-PKcs**, and ends are modified by **TdT** (adding non-templated N-nucleotides) and joined by NHEJ. Defects in *RAG1/2*, *ARTEMIS*, *LIG4*, *XLF* or *DNA-PKcs* cause **severe combined immunodeficiency (SCID)**, often with radiosensitivity (**RS-SCID**) when the gene also acts in general DSB repair.

#### Class-Switch Recombination (CSR)

**AID** deaminates cytosines in switch regions, and processing through base excision repair and mismatch repair creates DSBs. The breaks are joined by NHEJ (and by alt-EJ) to change the antibody heavy-chain constant region. 53BP1 and shieldin are required for efficient CSR, which shows a physiological role for the pathway choice machinery.

#### Meiotic Recombination

**SPO11** generates programmed DSBs, which are processed by MRN-CtIP and repaired by HR using **DMC1** (meiosis-specific RAD51 homolog) and RAD51. The resulting crossovers ensure chromosome segregation and generate genetic diversity.

#### Mating-Type Switching and Genome Editing

In budding yeast, HO endonuclease creates a DSB that is repaired by gene conversion. In genome editing, Cas9-induced DSBs are repaired by NHEJ (producing indels), alt-EJ and HR (with a donor template for precise editing). Methods to bias outcome include inhibiting DNA-PKcs or LIG4, using Cas9 variants that nick instead of cut, or timing delivery to S and G2.

### Disorders and Clinical Relevance

| Condition | Gene(s) | Features |
| --- | --- | --- |
| **Ataxia-telangiectasia (A-T)** | *ATM* | Cerebellar ataxia, telangiectasia, immunodeficiency, radiosensitivity, cancer predisposition |
| **Nijmegen breakage syndrome** | *NBS1 (NBN)* | Microcephaly, immunodeficiency, radiosensitivity, lymphoma risk |
| **Ataxia-telangiectasia-like disorder (ATLD)** | *MRE11* | Resembles A-T with a milder course |
| **Hereditary breast and ovarian cancer** | *BRCA1*, *BRCA2*, *PALB2*, *RAD51C*, *RAD51D* | HR deficiency; strongly elevated breast, ovarian, and other cancer risk; Fanconi anemia in biallelic *BRCA2*, *PALB2*, *RAD51C* cases |
| **LIG4 syndrome** | *LIG4* | Microcephaly, growth delay, immunodeficiency, radiosensitivity |
| **XLF deficiency (Cernunnos)** | *NHEJ1* | Microcephaly, immunodeficiency, radiosensitivity |
| **Artemis-SCID** | *DCLRE1C* | T-B-NK+ SCID with radiosensitivity |
| **Bloom syndrome** | *BLM* | Elevated sister chromatid exchange, cancer predisposition, short stature |
| **Werner syndrome** | *WRN* | Premature aging, cancer predisposition |
| **Li-Fraumeni syndrome** | *TP53* | Defective checkpoint response; multiple early-onset tumors |

#### Therapeutic Exploitation

- **PARP inhibitors** (olaparib, niraparib, rucaparib, talazoparib) trap PARP1 on DNA and cause replication-associated DSBs that are lethal in HR-deficient cells (**synthetic lethality** with *BRCA1/2* deficiency).
- **Radiotherapy** and **topoisomerase II poisons** produce DSBs. Radiosensitization strategies target DNA-PKcs, ATM, ATR or WEE1. Several inhibitors of DNA-PKcs and ATM have been evaluated in trials, and some are in ongoing development [efficacy and safety profiles vary and remain under study].
- **Pol θ inhibitors** are being explored in HR-deficient cancers.
- **Resistance mechanisms** include restoration of HR (reversion mutations, loss of 53BP1-shieldin) and drug efflux, as noted above.

### Experimental Methods

| Method | What it measures |
| --- | --- |
| **γH2AX and 53BP1 immunofluorescence foci** | Number and persistence of DSBs (a surrogate, not a direct count) |
| **Pulsed-field gel electrophoresis; neutral comet assay** | Physical DSB amounts |
| **Reporter assays (DR-GFP for HR, EJ5-GFP and EJ2-GFP for end joining, SA-GFP for SSA)** | Pathway-specific repair frequencies after I-SceI cutting |
| **Clonogenic survival assay** | Radiosensitivity and sensitivity to DSB-inducing drugs |
| **Sister chromatid exchange (SCE) assay** | Recombination between sister chromatids |
| **RAD51 foci formation** | Functional HR proficiency |
| **END-seq, BLISS, DSBCapture, GUIDE-seq** | Genome-wide DSB mapping, resection profiling or off-target cleavage |
| **Amplicon sequencing of Cas9 cut sites** | Spectrum of repair outcomes (for example indel patterns, microhomology signatures) |
| **Live-cell imaging of tagged repair factors with laser microirradiation** | Recruitment kinetics and hierarchy |
| **Cryo-EM, X-ray crystallography, single-molecule imaging** | Structures of synaptic complexes, filaments, and DNA curtains of resection and strand exchange |

### Common Misconceptions

- **"NHEJ is always error-prone and HR is always error-free."** NHEJ is often accurate when ends are clean, and HR can be mutagenic when it uses a repeat or homologous chromosome (LOH, translocations) or when it proceeds by BIR.
- **"HR can occur in any phase of the cell cycle."** In mammalian cells HR using a sister chromatid is restricted mostly to S and G2, because CDK activity, the chromatin state and the sister's availability gate resection.
- **"γH2AX foci equal DSBs."** Foci mark the signaling response in a chromatin domain and can persist after repair or arise at stalled forks and during apoptosis.
- **"Alt-EJ is just a back-up that acts only when NHEJ is lost."** Evidence shows it operates with the core pathways present, although its contribution relative to NHEJ varies with context [debated].
- **"A DSB always requires a repair template."** NHEJ and alt-EJ do not need a template. Only HR (and SSA through flanking repeats) uses homology.
- **"One-ended DSBs are repaired by NHEJ."** Joining a single end to an unrelated end creates rearrangements, so one-ended breaks at forks are repaired by HR or BIR.

**Conclusion**

Double-strand breaks are repaired by a network of pathways whose choice is controlled by cell-cycle phase, end structure and chromatin context. Sensors (Ku, MRN) and kinases (DNA-PKcs, ATM) detect the break and organize a chromatin response. Classical NHEJ rapidly ligates ends through Ku, DNA-PKcs, XRCC4, XLF and DNA ligase IV. Resection, driven by MRN-CtIP, EXO1 and DNA2, commits the break to homologous recombination (BRCA1, BRCA2, RAD51, with SDSA, dHJ dissolution or resolution, and BIR as outcomes), alternative end joining (Pol θ), or single-strand annealing (RAD52). The 53BP1-shieldin versus BRCA1-CtIP balance is the central switch for pathway choice. Failures in these pathways cause immunodeficiency, neurodegeneration, radiosensitivity and cancer, while the dependence of repair-deficient tumors on the remaining pathways is the basis for therapies such as PARP inhibition.

**Related Topics**

- DNA damage response signaling (ATM, ATR, CHK1, CHK2, p53)
- Chromatin and histone modifications at DSBs (γH2AX, H2AK15ub, H4K20 methylation)
- DNA end resection nucleases and helicases (MRE11, CtIP, EXO1, DNA2, BLM)
- RAD51 filament biology and BRCA2 function
- Holliday junction processing and resolvases (GEN1, MUS81, SLX4)
- Break-induced replication and alternative lengthening of telomeres
- Polymerase theta and microhomology-mediated end joining
- PARP inhibitors, synthetic lethality and resistance mechanisms
- V(D)J recombination, class-switch recombination and SCID
- Meiotic recombination and SPO11-induced breaks
- CRISPR-Cas9 repair outcomes and genome editing strategies
- Chromosomal translocations and cancer genome rearrangements
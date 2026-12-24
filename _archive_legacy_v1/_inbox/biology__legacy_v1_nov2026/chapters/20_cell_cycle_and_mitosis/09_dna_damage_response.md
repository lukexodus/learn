## DNA Damage Response


### Overview

The **DNA damage response (DDR)** is the integrated network of sensors, signal transducers, repair machinery, chromatin remodelers, and cell-fate effectors that detects DNA lesions, signals their presence, coordinates their repair, and decides whether the cell resumes proliferation, arrests, or is eliminated. It protects the genome against thousands of lesions that arise in every cell each day from normal metabolism and environmental exposure.

Terms used throughout:

- **Double-strand break (DSB):** a break in both strands of the DNA duplex, the most toxic common lesion.
- **Single-strand break (SSB):** a break in one strand only.
- **ATM, ATR, DNA-PKcs:** three PI3K-related protein kinases (PIKKs) that act as apical DDR kinases and phosphorylate substrates at serine or threonine followed by glutamine (S/T-Q motifs).
- **Chk1 and Chk2:** effector checkpoint kinases activated by ATR and ATM, respectively.
- **p53 (TP53):** a tumor suppressor transcription factor stabilized after damage that induces cell-cycle arrest, senescence, or apoptosis genes.
- **CDK (cyclin-dependent kinase):** a cell-cycle kinase whose activity drives cell-cycle transitions and is a main target of DDR-induced arrest.
- **Checkpoint:** a regulatory pathway that delays cell-cycle progression until a defect is resolved.

**Key Points**

- The DDR has four functional layers: **damage sensors**, **mediators/adaptors**, **transducer kinases**, and **effectors**, which together control repair, cell-cycle checkpoints, transcription, and cell fate.
- Three apical kinases decode different lesion types: **ATM** responds mainly to DSBs, **ATR** to RPA-coated single-stranded DNA (ssDNA) and replication stress, and **DNA-PKcs** to Ku-bound DSB ends during non-homologous end joining.
- Lesion type determines the repair pathway: base excision repair (BER), nucleotide excision repair (NER), mismatch repair (MMR), homologous recombination (HR), non-homologous end joining (NHEJ), translesion synthesis (TLS), interstrand crosslink (ICL) repair, and direct reversal.
- **DSB repair pathway choice** is governed by DNA end resection, cell-cycle phase, and the antagonism between 53BP1 and BRCA1.
- Defects in DDR genes cause cancer predisposition, neurodegeneration, immunodeficiency, and premature aging syndromes. DDR dependencies are exploited therapeutically (PARP, ATR, Wee1, and DNA-PK inhibitors; radiation; genotoxic chemotherapy).

---

### Sources and Types of DNA Damage

#### Endogenous Sources

| Source | Principal lesions |
| --- | --- |
| Hydrolysis | Depurination (abasic sites), deamination of cytosine to uracil and 5-methylcytosine to thymine |
| Reactive oxygen species (ROS) | 8-oxoguanine, thymine glycol, SSBs, oxidized abasic sites |
| Alkylation by endogenous agents (for example, S-adenosylmethionine) | O⁶-methylguanine, 3-methyladenine |
| Lipid peroxidation byproducts | Exocyclic base adducts (for example, malondialdehyde adducts) |
| Replication errors | Base mismatches, insertion/deletion loops |
| Replication stress and fork collapse | ssDNA gaps, one-ended DSBs |
| Topoisomerase trapping | Protein-linked SSBs and DSBs |
| Transcription–replication conflicts, R-loops | ssDNA, DSBs, replication fork stalling |
| Programmed breaks (V(D)J recombination, class-switch recombination, meiotic recombination) | Physiological DSBs |

#### Exogenous Sources

| Agent | Principal lesions |
| --- | --- |
| Ultraviolet light (UVB, UVC) | Cyclobutane pyrimidine dimers (CPDs), (6-4) photoproducts |
| Ionizing radiation (X-rays, γ-rays, particle radiation) | DSBs, SSBs, clustered lesions, base damage |
| Alkylating agents (temozolomide, MMS) | O⁶-methylguanine, N7-methylguanine, N3-methyladenine |
| Platinum agents (cisplatin) | Intrastrand adducts, interstrand crosslinks |
| Topoisomerase poisons (etoposide, camptothecin) | Trapped topoisomerase–DNA complexes, DSBs |
| Aromatic carcinogens (benzo[a]pyrene, aflatoxin B1) | Bulky adducts |
| Nucleotide analogs and antimetabolites (hydroxyurea, gemcitabine) | Nucleotide depletion, stalled forks |

#### Scale of the Problem

Estimates of spontaneous lesions in a mammalian cell are commonly given as on the order of $10^4$ to $10^5$ events per cell per day. These figures are approximate, depend on the lesion class counted, and vary with cell type and metabolic state. Ionizing radiation produces on the order of tens of DSBs per cell per gray (Gy). A frequently cited approximation is about 35 DSBs per Gy in a diploid human cell, together with roughly a thousand SSBs per Gy. These values are approximations and depend on the method of measurement.

---

### Architecture of the DDR Signaling Pathway

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="100%" role="img" aria-labelledby="ddr-title">
<title id="ddr-title">DNA damage response signaling layers (svg_diagram)</title>
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">DNA Damage Response Signaling Layers (svg_diagram)</text>
<rect x="15" y="70" width="140" height="150" rx="8" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="85" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">DNA damage</text>
<text x="85" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">DSBs</text>
<text x="85" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">SSBs, base lesions</text>
<text x="85" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Bulky adducts, ICLs</text>
<text x="85" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Stalled forks</text>
<text x="85" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Unprotected telomeres</text>
<line x1="157" y1="145" x2="190" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<rect x="195" y="70" width="140" height="150" rx="8" fill="none" stroke="#2e86c1" stroke-width="2" />
<text x="265" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Sensors</text>
<text x="265" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">MRN complex</text>
<text x="265" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Ku70/Ku80</text>
<text x="265" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">PARP1</text>
<text x="265" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">RPA-ssDNA, 9-1-1</text>
<text x="265" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">XPC, DDB2, MutS</text>
<line x1="337" y1="145" x2="370" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<rect x="375" y="70" width="140" height="150" rx="8" fill="none" stroke="#27ae60" stroke-width="2" />
<text x="445" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Mediators</text>
<text x="445" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">H2AX, MDC1</text>
<text x="445" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">RNF8, RNF168</text>
<text x="445" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">53BP1, BRCA1</text>
<text x="445" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">TopBP1, claspin</text>
<text x="445" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">ATRIP</text>
<line x1="517" y1="145" x2="550" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<rect x="555" y="70" width="140" height="150" rx="8" fill="none" stroke="#e67e22" stroke-width="2" />
<text x="625" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Transducers</text>
<text x="625" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">ATM</text>
<text x="625" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">ATR</text>
<text x="625" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">DNA-PKcs</text>
<text x="625" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Chk2, Chk1</text>
<line x1="697" y1="145" x2="730" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<rect x="735" y="70" width="150" height="150" rx="8" fill="none" stroke="#8e44ad" stroke-width="2" />
<text x="810" y="95" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Effectors</text>
<text x="810" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">p53, p21, MDM2</text>
<text x="810" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Cdc25A/B/C, Wee1</text>
<text x="810" y="156" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Repair factors</text>
<text x="810" y="174" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Transcription programs</text>
<text x="810" y="192" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Apoptosis machinery</text>
<line x1="810" y1="222" x2="810" y2="262" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<rect x="560" y="268" width="325" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="722" y="290" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="currentColor">Outcomes</text>
<text x="722" y="308" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Repair and resumption, arrest, senescence, apoptosis</text>
</svg>

| Layer | Function | Examples |
| --- | --- | --- |
| **Sensors** | Recognize the lesion or its structural consequence | MRN (Mre11–Rad50–Nbs1) at DSBs, Ku70/Ku80 at DSB ends, PARP1 at SSBs, RPA at ssDNA, XPC–RAD23B and DDB2 for UV lesions, MutSα at mismatches |
| **Mediators/adaptors** | Assemble repair and signaling platforms on chromatin and amplify the signal | H2AX (γH2AX), MDC1, RNF8, RNF168, 53BP1, BRCA1, TopBP1, claspin |
| **Transducers** | Phosphorylate and activate effectors | ATM, ATR, DNA-PKcs, Chk1, Chk2 |
| **Effectors** | Execute arrest, repair, transcriptional response, and cell fate | p53, p21, Cdc25 phosphatases, Wee1, repair enzymes, BAX/PUMA/NOXA |

Phosphoproteomic studies show that ATM and ATR phosphorylate hundreds of substrates, which indicates that the DDR extends well beyond cell-cycle control to include chromatin organization, transcription, RNA processing, metabolism, and DNA repair itself.

---

### Apical Kinases

#### ATM

**ATM (ataxia telangiectasia mutated)** exists in unstimulated cells as an inactive dimer. After DSB formation, the **MRN complex** binds DNA ends and recruits and activates ATM, partly through the C-terminus of Nbs1. ATM monomerizes and undergoes autophosphorylation (Ser1981 in human ATM is a commonly used marker, though its functional necessity differs among model systems). Oxidative stress can also activate ATM through a distinct, DSB-independent mechanism involving disulfide-linked dimers.

Major ATM substrates:

- **H2AX** at Ser139, forming **γH2AX**
- **MDC1**, **Nbs1**, **BRCA1**, **53BP1**, **CtIP**
- **Chk2** at Thr68
- **p53** at Ser15 and **MDM2**
- **KAP1/TRIM28** at Ser824, promoting local chromatin relaxation

#### ATR

**ATR (ATM and Rad3-related)** acts as a complex with **ATRIP**. It is recruited to **RPA-coated ssDNA**, which arises at stalled replication forks, during DSB end resection, and during nucleotide excision repair. Full activation requires an activator: **TopBP1**, recruited through the **9-1-1 clamp** (Rad9–Hus1–Rad1) loaded by the Rad17–RFC clamp loader, or **ETAA1**. ATR phosphorylates **Chk1** (Ser317 and Ser345), assisted by the mediator **claspin** during replication. Unlike ATM, ATR and Chk1 are essential for proliferation of most mammalian cells because ssDNA and fork stalling occur in every S phase.

#### DNA-PKcs

**DNA-PKcs** is the catalytic subunit of **DNA-PK**. Its regulatory partner is the **Ku70/Ku80** heterodimer, which binds DNA ends with high affinity and recruits DNA-PKcs. DNA-PKcs phosphorylates itself (autophosphorylation at the ABCDE/PQR clusters regulates end processing and complex dissociation) and other NHEJ factors, and can phosphorylate H2AX.

| Kinase | Primary trigger | Primary effector kinase | Essential in proliferating mammalian cells? |
| --- | --- | --- | --- |
| ATM | DSBs (via MRN), oxidative stress | Chk2 | No (loss causes ataxia-telangiectasia) |
| ATR | RPA-ssDNA, replication stress | Chk1 | Yes |
| DNA-PKcs | Ku-bound DSB ends | None canonical | No (needed for efficient NHEJ and V(D)J recombination) |

---

### DSB Signaling in Chromatin

1. **Recognition:** MRN and Ku bind DSB ends. PARP1 binds breaks rapidly and synthesizes poly(ADP-ribose) (PAR) chains that recruit chromatin remodelers and repair factors.
2. **γH2AX spreading:** ATM phosphorylates H2AX at Ser139 over a chromatin domain of up to megabase scale around the break.
3. **MDC1 recruitment:** MDC1 binds γH2AX via its BRCT domains and retains more MRN–ATM, forming a positive feedback loop that amplifies and spreads the signal.
4. **Ubiquitin cascade:** ATM-phosphorylated MDC1 recruits the E3 ligase **RNF8**, which ubiquitylates histone H1 (and other substrates), enabling recruitment of **RNF168**. RNF168 ubiquitylates histone H2A at Lys13/Lys15 (H2AK15ub).
5. **Reader recruitment:** **53BP1** binds dimethylated H4 Lys20 (H4K20me2) together with H2AK15ub. The **BRCA1–BARD1** complex is recruited through ubiquitin-binding adaptors (for example, RAP80 in the BRCA1-A complex) and through other interactions.
6. **Foci formation:** The accumulated factors are visible by immunofluorescence as **γH2AX and 53BP1 foci**. Foci are widely used as surrogate markers of DSBs, though a focus is a signaling domain and does not equate to a single break in all situations.
7. **Transient transcriptional silencing:** ATM-dependent signaling suppresses transcription in cis near breaks, which limits transcription–repair conflicts.

Signal termination involves phosphatases (PP2A, PP4, **Wip1/PPM1D**), deubiquitylases, and dismantling of the ubiquitin signal. Wip1 dephosphorylates ATM, Chk2, p53, and γH2AX substrates, and silences the response after repair.

[Inference] The assembly of 53BP1 and other DDR factors into microscopically visible foci has been proposed to involve phase-separation-like condensation. The functional importance of this property remains under investigation.

---

### Replication Stress Signaling

Replication stress is slowed or stalled fork progression. It arises from nucleotide depletion, DNA lesions, secondary structures, transcription conflicts, and oncogene-driven hyperproliferation.

- Polymerase–helicase uncoupling generates ssDNA that is coated by **RPA**.
- **ATR–ATRIP** is recruited and activated through TopBP1 or ETAA1, then phosphorylates **Chk1**.
- Chk1 phosphorylates **Cdc25A**, targeting it for SCF-β-TrCP-mediated degradation, which keeps CDK2 inhibited and limits **late origin firing**.
- ATR signaling stabilizes stalled forks, supports fork reversal and restart, promotes dNTP supply, and protects common fragile sites.
- Prolonged stalling or fork collapse converts one-ended structures into DSBs, which engages ATM.

---

### Single-Strand Break Detection and PARP1

**PARP1** binds SSBs and DNA nicks within seconds, which activates its catalytic synthesis of PAR chains on itself and nearby proteins (including histones). PAR serves as a scaffold that recruits **XRCC1**, which in turn assembles **DNA ligase III (LIG3)**, **DNA polymerase β**, and **PNKP**. PARP1 is released by auto-modification and by PAR-degrading enzymes such as PARG. **PARP inhibitors** block catalytic activity and also **trap** PARP1 on DNA, creating cytotoxic lesions that are especially damaging in cells deficient in homologous recombination.

---

### DNA Repair Pathways

#### Pathway Overview

| Pathway | Lesion types | Key factors | Fidelity |
| --- | --- | --- | --- |
| **Direct reversal** | O⁶-methylguanine, some alkylated bases | MGMT (suicide enzyme), ALKBH2/ALKBH3 | Error-free |
| **Base excision repair (BER)** | Oxidized, deaminated, alkylated bases; abasic sites; SSBs | DNA glycosylases (UNG, OGG1, MUTYH, NTHL1), APE1, PARP1, XRCC1, Pol β, LIG3 (short-patch); Pol δ/ε, FEN1, PCNA, LIG1 (long-patch) | Generally error-free |
| **Nucleotide excision repair (NER)** | Bulky, helix-distorting lesions (UV photoproducts, adducts) | GG-NER: XPC–RAD23B, DDB2 (XPE); TC-NER: CSA, CSB; TFIIH (XPB, XPD), XPA, RPA, XPF–ERCC1, XPG | Error-free |
| **Mismatch repair (MMR)** | Replication errors (mismatches, small indels) | MutSα (MSH2–MSH6), MutSβ (MSH2–MSH3), MutLα (MLH1–PMS2), EXO1, PCNA | Improves replication fidelity by orders of magnitude |
| **Homologous recombination (HR)** | DSBs, one-ended DSBs, ICL intermediates | MRN, CtIP, EXO1, DNA2, BLM, RPA, BRCA1, PALB2, BRCA2, RAD51 | Error-free (uses sister chromatid template) |
| **Non-homologous end joining (NHEJ)** | DSBs | Ku70/Ku80, DNA-PKcs, Artemis, XRCC4–XLF–LIG4, PAXX | Can be error-prone (small indels) |
| **Alternative end joining (alt-EJ/MMEJ)** | DSBs when HR and NHEJ are limited | PARP1, Polθ (POLQ), LIG3 or LIG1 | Error-prone (microhomology deletions) |
| **Single-strand annealing (SSA)** | DSBs between direct repeats | RAD52, ERCC1–XPF | Deletes intervening sequence |
| **Translesion synthesis (TLS)** | Lesions blocking replicative polymerases (tolerance, not removal) | PCNA mono-ubiquitination (RAD6–RAD18), Pol η, Pol ι, Pol κ, REV1, Pol ζ | Often error-prone, but Pol η bypasses UV dimers accurately |
| **Interstrand crosslink repair** | Covalent crosslinks between strands | Fanconi anemia (FA) core complex, FANCD2–FANCI, nucleases (SLX4, FAN1), HR, TLS | Mixed |

#### Base Excision Repair

1. A **DNA glycosylase** recognizes and removes the damaged base, leaving an abasic (AP) site.
2. **APE1** cleaves the backbone at the AP site.
3. In **short-patch BER**, Pol β inserts one nucleotide and removes the 5′-deoxyribose phosphate, and XRCC1–LIG3 seals the nick.
4. In **long-patch BER**, a PCNA-dependent polymerase synthesizes about 2 to 10 nucleotides, FEN1 removes the displaced flap, and LIG1 ligates.

#### Nucleotide Excision Repair

1. **Recognition:** In global genome NER (GG-NER), XPC–RAD23B (with DDB2 for UV lesions) detects helix distortion. In transcription-coupled NER (TC-NER), an RNA polymerase II stalled at a lesion recruits CSB and CSA.
2. **Unwinding and verification:** TFIIH (with the XPB and XPD helicases), XPA, and RPA open the DNA around the lesion.
3. **Dual incision:** XPF–ERCC1 incises on the 5′ side and XPG on the 3′ side, releasing an oligonucleotide of roughly 24 to 32 nucleotides.
4. **Resynthesis and ligation:** PCNA-dependent polymerases fill the gap and LIG1 or LIG3 seals it.

#### Mismatch Repair

MutSα recognizes base–base mismatches and single-nucleotide loops, and MutSβ recognizes larger loops. MutLα (an endonuclease) is activated by PCNA and nicks the discontinuous strand, EXO1 excises the mismatch-containing segment, and a polymerase and ligase restore the strand. Loss of MMR causes **microsatellite instability (MSI)**.

#### Translesion Synthesis and DNA Damage Tolerance

When a replicative polymerase encounters a lesion it cannot copy, **PCNA** is mono-ubiquitylated at Lys164 by RAD6–RAD18, enabling recruitment of low-fidelity TLS polymerases. Alternatively, template switching (via PCNA poly-ubiquitylation and HR factors) or repriming leaves ssDNA gaps that are filled after replication. These are **damage tolerance** pathways, which allow replication to continue without removing the lesion.

---

### DSB Repair Pathway Choice

The central question in DSB repair is whether the ends are directly ligated or are first **resected** (processed by nucleases to generate 3′ ssDNA overhangs).

#### Resection

1. **MRN with CtIP** initiates short-range resection (Mre11 endonuclease incises the 5′ strand, and Mre11 exonuclease activity proceeds 3′ to 5′ toward the break).
2. **EXO1** and **DNA2 with BLM** perform long-range 5′ to 3′ resection.
3. RPA coats the resulting 3′ ssDNA overhangs, followed by RAD51 loading (HR) or Polθ (alt-EJ).

#### Control of Resection

- **Cell-cycle phase:** CDK activity in S and G2 phosphorylates CtIP (including Ser327 and Thr847), and other resection factors, promoting resection. HR requires a sister chromatid, which is present after replication. In G1, resection is limited and NHEJ dominates.
- **53BP1 pathway (limits resection):** 53BP1, with RIF1 and the **shieldin complex** (SHLD1–3 with REV7/MAD2L2) and CST–Polα/primase fill-in, protects DNA ends and favors NHEJ.
- **BRCA1–BARD1 pathway (promotes resection):** BRCA1 antagonizes 53BP1 (in part by promoting its dephosphorylation and displacement) and supports CtIP-mediated resection.
- **Loss of 53BP1 or shieldin** can partly restore HR in *BRCA1*-deficient cells, and is a reported mechanism of resistance to PARP inhibitors.

```mermaid
flowchart TD
    A["Double-strand break"] --> B["Ku70/Ku80 and MRN bind ends"]
    B --> C{"Cell-cycle phase and 53BP1-BRCA1 balance"}
    C -->|"G1, 53BP1-RIF1-shieldin dominant"| D["Resection blocked"]
    D --> E["DNA-PKcs, Artemis, XRCC4-XLF-LIG4"]
    E --> F["Classical NHEJ: rapid ligation, possible small indels"]
    C -->|"S or G2, CDK phosphorylates CtIP, BRCA1 active"| G["Resection by MRN-CtIP, EXO1, DNA2-BLM"]
    G --> H["RPA-coated 3-prime ssDNA"]
    H --> I{"Repair route"}
    I -->|"BRCA1, PALB2, BRCA2 load RAD51"| J["Homologous recombination: strand invasion using sister chromatid"]
    I -->|"Direct repeats flank the break"| K["Single-strand annealing: RAD52, deletion"]
    I -->|"Polymerase theta, short microhomology"| L["Alt-EJ: microhomology-mediated deletion"]
    J --> M["Error-free repair"]
```

#### Homologous Recombination Steps

1. **Resection** produces RPA-coated 3′ ssDNA.
2. **BRCA1–PALB2–BRCA2** promote replacement of RPA with **RAD51**, forming a nucleoprotein filament.
3. **Homology search and strand invasion** of the sister chromatid form a displacement loop (D-loop).
4. **DNA synthesis** extends the invading 3′ end.
5. **Resolution** proceeds through synthesis-dependent strand annealing (SDSA, mostly non-crossover) or double Holliday junction formation and dissolution or resolution.

#### Classical NHEJ Steps

1. Ku70/Ku80 binds the ends within seconds and recruits **DNA-PKcs**.
2. Synapsis holds the two ends together, and DNA-PKcs autophosphorylation allows end processing.
3. **Artemis** (activated by DNA-PKcs) opens hairpins and trims overhangs, and polymerases μ and λ fill gaps.
4. **XRCC4–XLF–LIG4** (with PAXX) ligates the ends.

---

### Checkpoint Effectors: Connecting Damage to the Cell Cycle

#### Cdc25 and CDK Inhibition

Chk1 and Chk2 phosphorylate **Cdc25A**, targeting it for degradation, and phosphorylate **Cdc25C**, creating a **14-3-3** binding site that sequesters it. Without Cdc25 phosphatase activity, CDK2 and CDK1 remain phosphorylated on Thr14/Tyr15 by **Wee1** and **Myt1**, and stay inactive. This produces a rapid, p53-independent delay at G1/S, within S phase, and at G2/M.

#### The p53 Pathway

**p53** is kept at low levels in undamaged cells by the E3 ubiquitin ligase **MDM2**, which ubiquitylates p53 for proteasomal degradation. Following damage, ATM, ATR, Chk1, and Chk2 phosphorylate p53 (including Ser15 and Ser20) and MDM2, which reduces their interaction and stabilizes p53. Active p53 transactivates target genes:

| Target gene | Product | Function |
| --- | --- | --- |
| *CDKN1A* | p21 | Inhibits cyclin–CDK complexes, sustaining arrest; promotes senescence |
| *MDM2* | MDM2 | Negative feedback on p53 |
| *GADD45A* | GADD45α | Linked to G2/M arrest and repair |
| *BBC3* | PUMA | Pro-apoptotic BH3-only protein |
| *PMAIP1* | NOXA | Pro-apoptotic BH3-only protein |
| *BAX* | BAX | Mitochondrial outer membrane permeabilization |
| *RRM2B* | p53R2 | Ribonucleotide reductase subunit supplying dNTPs for repair |

Cell-cycle arrest by p53 involves the **DREAM complex**, which represses cell-cycle genes in response to p21-mediated inhibition of CDKs and subsequent Rb-family hypophosphorylation.

#### Quantitative View of p53 Accumulation

For p53 concentration $P$, synthesis rate $s$, and first-order degradation rate constant $k_d$:

$$\frac{dP}{dt} = s - k_d P, \qquad P_{ss} = \frac{s}{k_d}$$

Damage-induced phosphorylation lowers the effective $k_d$ (reduced MDM2-mediated turnover). If $k_d$ falls from 0.10 min⁻¹ to 0.02 min⁻¹ at constant $s$, the steady-state level rises by $0.10/0.02 = 5$-fold. In individual cells, the p53–MDM2 negative feedback loop has been reported to produce **pulses** of p53 after DSBs, with sustained rather than pulsatile signaling associated with different outcomes in some studies. The generality of this relationship varies among cell types and damage types.

---

### Cell Fate Decisions

```mermaid
flowchart TD
    A["DNA damage detected"] --> B["ATM, ATR, DNA-PK signaling"]
    B --> C["Chk1 and Chk2 activation"]
    B --> D["p53 stabilization"]
    C --> E["Transient CDK inhibition: Cdc25 loss"]
    D --> F["p21 induction"]
    E --> G{"Repair completed?"}
    F --> G
    G -->|"Yes"| H["Phosphatases (Wip1, PP2A) silence signaling"]
    H --> I["Cell-cycle resumption"]
    G -->|"No, damage persists at low or moderate level"| J["Sustained p53-p21 and p16-Rb signaling"]
    J --> K["Senescence: stable arrest, secretory phenotype"]
    G -->|"No, damage extensive"| L["PUMA, NOXA, BAX induction"]
    L --> M["Apoptosis"]
    G -->|"Checkpoint adaptation or slippage"| N["Cycle continues with damage: mutation, aneuploidy, mitotic catastrophe"]
```

| Outcome | Hallmarks |
| --- | --- |
| **Repair and recovery** | Foci resolve, checkpoint signaling is dephosphorylated, cycle resumes |
| **Senescence** | Persistent DDR signaling (for example, persistent γH2AX/53BP1 foci), stable p21 and p16INK4A expression, senescence-associated secretory phenotype (SASP) |
| **Apoptosis** | Mitochondrial pathway via PUMA, NOXA, BAX/BAK, caspase activation |
| **Adaptation/slippage** | Cell proceeds into mitosis with unresolved damage; may produce aneuploid, polyploid, or mutated progeny |
| **Mitotic catastrophe** | Death or arrest after aberrant mitosis caused by premature entry with damage |

The choice among outcomes depends on damage load, repair capacity, cell type, p53 status and dynamics, and survival signals. Specific thresholds differ among systems.

---

### Telomeres and the DDR

Linear chromosome ends resemble DSBs. The **shelterin complex** (TRF1, TRF2, POT1, TIN2, TPP1, RAP1) and the **t-loop** structure prevent their recognition as damage: TRF2 suppresses ATM signaling and classical NHEJ at telomeres, and POT1 suppresses ATR signaling by competing with RPA on the single-stranded telomeric overhang. Critically short or deprotected telomeres activate the DDR, producing **replicative senescence** or, in cells with defective checkpoints, end-to-end chromosome fusions and genome instability.

---

### DDR in Mitosis and Cytosolic DNA Sensing

- **Mitosis:** DSB signaling is attenuated during mitosis. ATM can still be activated and γH2AX forms, but recruitment of some downstream factors (such as 53BP1 and BRCA1) and repair by NHEJ are restricted. This restriction helps prevent telomere fusions and chromosome mis-joining. Damage carried through mitosis can be handled in the next G1, including through 53BP1 nuclear bodies at under-replicated regions (reported).
- **Micronuclei and cytosolic DNA:** Chromosome fragments or lagging chromosomes can form micronuclei with fragile envelopes. Exposed DNA can activate the **cGAS–STING** pathway, linking genome damage to innate immune signaling.

---

### Clinical Relevance

#### Inherited DDR Disorders

| Disorder | Gene(s) | Main features |
| --- | --- | --- |
| Ataxia-telangiectasia | *ATM* | Cerebellar degeneration, telangiectasia, immunodeficiency, radiosensitivity, cancer predisposition |
| Nijmegen breakage syndrome | *NBN* | Microcephaly, immunodeficiency, radiosensitivity, lymphoma risk |
| Ataxia-telangiectasia-like disorder | *MRE11* | Cerebellar ataxia with radiosensitivity |
| Seckel syndrome (some forms) | *ATR* and others | Microcephaly, growth retardation |
| Xeroderma pigmentosum | *XPA–XPG*, *POLH* (variant) | UV sensitivity, skin cancer predisposition; neurological features in some groups |
| Cockayne syndrome | *ERCC6* (CSB), *ERCC8* (CSA) | Growth failure, neurodegeneration, UV sensitivity, no strong cancer predisposition |
| Lynch syndrome | *MLH1*, *MSH2*, *MSH6*, *PMS2* | Colorectal and endometrial cancer predisposition, MSI |
| Fanconi anemia | *FANC* genes (including *FANCD1* = *BRCA2*) | Bone marrow failure, congenital anomalies, cancer predisposition, ICL hypersensitivity |
| Hereditary breast/ovarian cancer | *BRCA1*, *BRCA2*, *PALB2* | Breast, ovarian, and other cancers |
| Li–Fraumeni syndrome | *TP53* | Multiple early-onset cancers |
| Bloom and Werner syndromes | *BLM*, *WRN* | Genomic instability, cancer predisposition (Bloom); premature aging (Werner) |
| LIG4 syndrome | *LIG4* | Immunodeficiency, microcephaly, radiosensitivity |

#### Cancer Therapy

| Strategy | Mechanism | Examples |
| --- | --- | --- |
| Radiation and genotoxic chemotherapy | Induce DNA damage beyond repair capacity | Ionizing radiation, cisplatin, doxorubicin, temozolomide |
| **PARP inhibitors** | Trap PARP1 and exploit HR deficiency (synthetic lethality) | Olaparib, niraparib, rucaparib, talazoparib (approved for selected *BRCA*-mutant or HR-deficient cancers) |
| **ATR inhibitors** | Abrogate replication stress response; cells with high replication stress or ATM/p53 loss are proposed to be more dependent | Ceralasertib, berzosertib (investigational) |
| **Chk1 and Wee1 inhibitors** | Force damaged cells into mitosis | Adavosertib (investigational) |
| **DNA-PK inhibitors** | Block NHEJ, radiosensitize | Investigational |
| **Polθ inhibitors** | Exploit dependence on alt-EJ in HR-deficient tumors | Investigational |
| **MGMT promoter methylation as a biomarker** | Silencing of MGMT predicts response to temozolomide in glioblastoma | Clinical biomarker |

Drug names, approvals, and trial status change over time, and efficacy depends on tumor genotype and combination regimen.

---

### Quantitative Models

#### Radiation Survival: Linear-Quadratic Model

Clonogenic cell survival after radiation dose $D$ is commonly described by the linear-quadratic (LQ) model:

$$S(D) = e^{-(\alpha D + \beta D^{2})}$$

The linear term $\alpha D$ represents lethal lesions produced by single events (for example, unrepairable DSBs from one track). The quadratic term $\beta D^{2}$ represents lethal lesions arising from interaction of independently produced sublethal lesions. The **$\alpha/\beta$ ratio** is the dose at which the linear and quadratic contributions to cell killing are equal. It is used in radiobiology to characterize tissue response to fractionation.

#### Biphasic DSB Repair Kinetics

After a pulse of radiation, the number of unrepaired DSBs $N(t)$ (for example, scored as foci) often declines with at least two kinetic components, a fast component (typically associated with NHEJ) and a slow component (including HR and difficult-to-repair breaks):

$$N(t) = N_0\left[f\,e^{-k_f t} + (1-f)\,e^{-k_s t}\right]$$

Here $N_0$ is the initial number of breaks, $f$ is the fast fraction, and $k_f$ and $k_s$ are first-order rate constants related to half-lives by $k = \ln 2 / t_{1/2}$. Real data vary with cell type, dose, chromatin context, and scoring method.

---

### Worked Example: Radiation Survival and DSB Repair Kinetics

**Example**

Assume (hypothetically) a cell line with $\alpha = 0.2\ \text{Gy}^{-1}$ and $\beta = 0.02\ \text{Gy}^{-2}$, so $\alpha/\beta = 10$ Gy. Assume a 2 Gy exposure produces about 70 DSBs (35 per Gy), 80% of which repair with a half-life of 0.5 h and 20% with a half-life of 6 h.

```python
import math

# Linear-quadratic survival
alpha = 0.2    # Gy^-1
beta = 0.02    # Gy^-2

def survival(dose):
    return math.exp(-(alpha * dose + beta * dose ** 2))

print("Linear-quadratic survival")
for d in (0, 2, 4, 6, 8):
    print(f"  D = {d} Gy: S = {survival(d):.4f}")

# Dose giving 10% survival: solve beta*D^2 + alpha*D - ln(10) = 0
target = math.log(10)
d10 = (-alpha + math.sqrt(alpha ** 2 + 4 * beta * target)) / (2 * beta)
print(f"  D10 (10% survival) = {d10:.2f} Gy")

# Biphasic DSB repair kinetics
n0 = 70.0
f = 0.8
k_fast = math.log(2) / 0.5   # per hour
k_slow = math.log(2) / 6.0   # per hour

def unrepaired(t):
    return n0 * (f * math.exp(-k_fast * t) + (1 - f) * math.exp(-k_slow * t))

print("Unrepaired DSBs per cell")
for t in (0, 1, 2, 4, 8, 24):
    print(f"  t = {t:>2} h: {unrepaired(t):.1f}")
```

**Output**

```text
Linear-quadratic survival
  D = 0 Gy: S = 1.0000
  D = 2 Gy: S = 0.6188
  D = 4 Gy: S = 0.3263
  D = 6 Gy: S = 0.1466
  D = 8 Gy: S = 0.0561
  D10 (10% survival) = 6.84 Gy
Unrepaired DSBs per cell
  t =  0 h: 70.0
  t =  1 h: 26.5
  t =  2 h: 14.6
  t =  4 h: 9.0
  t =  8 h: 5.6
  t = 24 h: 0.9
```

**Interpretation**

- Survival falls with a downward-curving (shouldered) profile on a log scale because of the quadratic term. About 62% of cells survive 2 Gy in this hypothetical line, and about 10% survive 6.84 Gy.
- The unrepaired DSB count drops rapidly in the first hour (the fast component) and then declines slowly (the slow component). In this example, fewer than one DSB per cell remains after 24 hours on average, but the residual breaks are the lesions most likely to cause persistent checkpoint signaling, senescence, or death.
- The parameters are hypothetical. Experimental values vary with cell line, oxygenation, dose rate, and measurement method.

---

### Experimental Methods

| Method | Application | Notes |
| --- | --- | --- |
| **γH2AX and 53BP1 immunofluorescence** | DSB signaling foci over time | Foci count approximates DSB load but is affected by chromatin context and cell-cycle phase |
| **Comet assay (alkaline or neutral)** | SSBs and alkali-labile sites (alkaline) or DSBs (neutral) | Single-cell electrophoresis of DNA |
| **Pulsed-field gel electrophoresis** | Direct DSB measurement | Detects fragmented DNA |
| **Immunoblotting of DDR phosphoproteins** | Pathway activation | Phospho-ATM (Ser1981), phospho-Chk1 (Ser345), phospho-Chk2 (Thr68), phospho-p53 (Ser15), phospho-KAP1 (Ser824), γH2AX |
| **Reporter assays (DR-GFP, EJ5-GFP, others)** | Relative HR and end-joining activity | Measure repair of a defined I-SceI-induced break |
| **Site-specific nuclease systems (I-SceI, AsiSI, Cas9)** | Controlled DSBs at defined loci | Chromatin immunoprecipitation (ChIP) maps factor recruitment |
| **DNA fiber assay** | Replication fork speed, stalling, restart, origin firing | Sequential labeling with two nucleoside analogs |
| **Laser microirradiation with live imaging** | Recruitment kinetics of fluorescent repair proteins | Fast recruitment readout; laser conditions affect lesion types |
| **Clonogenic survival assay** | Reproductive survival after genotoxic stress | Gold standard for radiosensitivity |
| **Sequencing-based break mapping (for example, END-seq, BLISS)** | Genome-wide DSB mapping | Requires specialized protocols |
| **Mutational signature analysis** | Identifies footprints of repair defects in tumor genomes | For example, HR deficiency and MMR deficiency signatures |
| **Pharmacological tools** | KU-55933 or KU-60019 (ATM), VE-821 (ATR), NU7441 (DNA-PK), nutlin-3 (MDM2–p53 interaction), PARP inhibitors | Specificity and concentration should be validated for each model |

---

### Common Misconceptions

- **"The DDR is only about cell-cycle arrest."** Arrest is one output. The DDR also controls repair pathway choice, chromatin remodeling, transcription, RNA metabolism, apoptosis, senescence, and innate immune signaling.
- **"ATM and ATR are interchangeable."** They respond to different structures (DSBs versus RPA-coated ssDNA), act through different effector kinases (Chk2 versus Chk1), and have different essentiality.
- **"p53 is required for the initial checkpoint arrest."** Rapid arrest through Cdc25 degradation and inhibitory CDK phosphorylation occurs without p53. p53 sustains and reinforces arrest and mediates apoptosis and senescence.
- **"NHEJ is always mutagenic and HR is always accurate."** Classical NHEJ often rejoins ends with little or no sequence change, and HR can cause loss of heterozygosity, rearrangements, and crossovers in some contexts.
- **"One γH2AX focus equals one DSB."** A focus marks a signaling domain, and the correspondence to individual breaks depends on conditions. Clustered damage and replication-associated signaling complicate interpretation.
- **"Repair removes every lesion before the cell cycle continues."** Cells can adapt, slip through checkpoints, or tolerate lesions by TLS, and some damage is carried into the next cell cycle.

---

**Key Points**

- The DDR operates through sensors, mediators, transducer kinases (ATM, ATR, DNA-PKcs; Chk1, Chk2), and effectors (p53, p21, Cdc25, repair factors).
- ATM–Chk2 handles DSBs and ATR–Chk1 handles ssDNA and replication stress. Both converge on Cdc25 inhibition and p53 stabilization.
- A chromatin-based signaling cascade (γH2AX, MDC1, RNF8, RNF168, 53BP1, BRCA1) amplifies the DSB signal and organizes repair.
- Lesion-specific pathways (direct reversal, BER, NER, MMR, HR, NHEJ, alt-EJ, TLS, ICL repair) provide complementary protection. DSB repair choice depends on resection, cell-cycle phase, and the 53BP1–BRCA1 balance.
- Outcomes include repair, arrest, senescence, and apoptosis, and failures of the DDR lead to mutation, aneuploidy, and cancer.
- DDR defects underlie multiple inherited syndromes and are the basis for synthetic-lethality-based cancer therapies.

**Conclusion**

The DNA damage response is a layered surveillance and repair system that couples detection of diverse lesions to specific repair mechanisms and to control of the cell cycle and cell fate. Apical kinases translate lesion structures into phosphorylation cascades on chromatin and in effector pathways, while repair machinery restores genome integrity through lesion-specific and cell-cycle-regulated pathways. When damage is irreparable or the response is defective, cells arrest permanently, die, or propagate altered genomes. Understanding the DDR explains cancer susceptibility, drives the design of radiation and chemotherapy regimens, and has produced targeted therapies that exploit vulnerabilities in repair-deficient tumors.

**Related Topics**

- Cell cycle checkpoints
- p53 and the MDM2 regulatory network
- Homologous recombination and BRCA1/BRCA2 function
- Non-homologous end joining and V(D)J recombination
- Base and nucleotide excision repair
- Mismatch repair and microsatellite instability
- Replication stress and fork protection
- Telomere biology and shelterin
- Cellular senescence and the SASP
- Apoptosis pathways
- PARP inhibitors and synthetic lethality
- Chromatin remodeling and histone modifications in repair
- cGAS–STING signaling and genome instability
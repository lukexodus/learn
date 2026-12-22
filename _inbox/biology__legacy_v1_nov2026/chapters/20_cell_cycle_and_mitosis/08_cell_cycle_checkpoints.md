## Cell Cycle Checkpoints


### Overview

**Cell cycle checkpoints** are surveillance and control mechanisms that monitor the completion of key cell-cycle events and the integrity of the genome, and that delay or arrest progression when a problem is detected. They do not drive the cycle forward. They act as brakes on the underlying engine, which is the oscillating activity of **cyclin-dependent kinases (CDKs)**. A checkpoint converts a defect (a DNA lesion, unreplicated DNA, a misattached chromosome) into a signal that lowers CDK activity or blocks a cell-cycle transition, buying time for repair or completion. If the defect cannot be resolved, the cell may undergo apoptosis, senescence, or other fates.

Terms used throughout:

- **CDK (cyclin-dependent kinase):** a serine/threonine kinase that becomes active upon binding a cyclin and drives cell-cycle transitions.
- **APC/C (anaphase-promoting complex/cyclosome):** a ubiquitin ligase that, with co-activators Cdc20 or Cdh1, targets proteins such as cyclin B and securin for proteasomal degradation.
- **CKI (CDK inhibitor):** a protein such as p21 (CDKN1A) or p27 (CDKN1B) that binds and inhibits cyclin–CDK complexes.
- **Cdc25 phosphatases:** enzymes (Cdc25A, B, C) that remove inhibitory phosphates from CDKs at Thr14 and Tyr15, activating them.
- **Wee1/Myt1:** kinases that add those inhibitory phosphates to CDK1 and CDK2.
- **DNA damage response (DDR):** the signaling network that detects DNA lesions and coordinates repair with cell-cycle control.

**Key Points**

- Checkpoints are **signal transduction pathways** composed of sensors, mediators, transducer kinases, and effectors, which together act on CDKs or the APC/C.
- The major checkpoints are the **G1/S (restriction/DNA damage)**, **intra-S**, **G2/M**, and **spindle assembly (metaphase-to-anaphase)** checkpoints, with additional surveillance points such as the **replication checkpoint**, **abscission checkpoint**, and **tetraploidy checkpoint**.
- DNA damage checkpoints rely on the apical kinases **ATM** and **ATR**, the effector kinases **Chk2** and **Chk1**, and the transcription factor **p53**.
- The spindle assembly checkpoint (SAC) prevents APC/C-Cdc20 activation until every kinetochore is properly attached.
- Checkpoint genes (*TP53*, *ATM*, *CHEK2*, *RB1*, *BRCA1*) are frequently mutated in cancer, and checkpoint kinases are therapeutic targets.
- The distinction between a **checkpoint** (a regulatory feedback pathway that is dispensable under perfect conditions) and the cell cycle's intrinsic **dependency relationships** (for example, mitosis requiring prior DNA replication) was formalized by Hartwell and Weinert.

---

### Concept and Historical Background

Hartwell and Weinert (1989) defined a checkpoint as a control mechanism that enforces dependence of one cell-cycle event on completion of an earlier event. Their key observation in budding yeast was that mutants lacking such controls (for example, *rad9* mutants) continue dividing after DNA damage and die, even though they have no defect in the basic cell-cycle machinery. Checkpoint genes are therefore often not essential for an unperturbed cycle but are essential for survival after perturbation.

A checkpoint pathway typically has four functional layers:

| Layer | Function | Examples |
| --- | --- | --- |
| **Sensors** | Detect the defect | MRN complex (double-strand breaks), RPA-coated single-stranded DNA with the 9-1-1 clamp (replication stress), Mad1/Mad2 at unattached kinetochores |
| **Mediators/adaptors** | Assemble signaling platforms and amplify the signal | 53BP1, MDC1, claspin, TopBP1, BRCA1, Bub1/BubR1 |
| **Transducers** | Phosphorylate effectors | ATM, ATR, DNA-PK, Chk1, Chk2, Mps1 |
| **Effectors** | Act on the cell-cycle machinery | p53 and p21, Cdc25A/B/C degradation or sequestration, Wee1, mitotic checkpoint complex (MCC) inhibition of APC/C |

---

### Overview of the Checkpoints in the Cell Cycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" width="100%" role="img" aria-labelledby="cp-title">
<title id="cp-title">Cell cycle checkpoints overview (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Cell Cycle Checkpoints Overview (svg_diagram)</text>
<circle cx="450" cy="235" r="130" fill="none" stroke="currentColor" stroke-width="2" stroke-opacity="0.35" />
<path d="M 450,105 A 130,130 0 0 1 580,235" fill="none" stroke="#2e86c1" stroke-width="12" />
<path d="M 580,235 A 130,130 0 0 1 450,365" fill="none" stroke="#27ae60" stroke-width="12" />
<path d="M 450,365 A 130,130 0 0 1 320,235" fill="none" stroke="#e67e22" stroke-width="12" />
<path d="M 320,235 A 130,130 0 0 1 450,105" fill="none" stroke="#8e44ad" stroke-width="12" />
<text x="450" y="228" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Cell</text>
<text x="450" y="246" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="currentColor">Cycle</text>
<text x="545" y="148" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#2e86c1">G1</text>
<text x="548" y="338" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#27ae60">S</text>
<text x="352" y="338" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#e67e22">G2</text>
<text x="352" y="148" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#8e44ad">M</text>
<circle cx="580" cy="235" r="9" fill="#c0392b" />
<line x1="589" y1="235" x2="640" y2="235" stroke="currentColor" stroke-opacity="0.6" />
<text x="648" y="226" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">G1/S checkpoint</text>
<text x="648" y="243" font-family="sans-serif" font-size="11" fill="currentColor">DNA damage, mitogens, Rb-E2F, p53-p21</text>
<circle cx="450" cy="365" r="9" fill="#c0392b" />
<line x1="450" y1="374" x2="450" y2="400" stroke="currentColor" stroke-opacity="0.6" />
<text x="450" y="418" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Intra-S checkpoint</text>
<text x="450" y="435" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Replication stress, ATR-Chk1; DNA damage, ATM-Chk2</text>
<circle cx="320" cy="235" r="9" fill="#c0392b" />
<line x1="311" y1="235" x2="260" y2="235" stroke="currentColor" stroke-opacity="0.6" />
<text x="252" y="226" text-anchor="end" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">G2/M checkpoint</text>
<text x="252" y="243" text-anchor="end" font-family="sans-serif" font-size="11" fill="currentColor">Unreplicated or damaged DNA; Chk1, Wee1, Cdc25</text>
<circle cx="450" cy="105" r="9" fill="#c0392b" />
<line x1="450" y1="96" x2="450" y2="70" stroke="currentColor" stroke-opacity="0.6" />
<text x="450" y="58" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Spindle assembly checkpoint (metaphase to anaphase)</text>
<text x="450" y="446" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor" opacity="0.0">.</text>
</svg>

| Checkpoint | Cell-cycle position | What is monitored | Main effector outcome |
| --- | --- | --- | --- |
| **G1/S (restriction point and DNA damage)** | Late G1 | Mitogen and growth signals, cell size and nutrients, DNA integrity | Rb remains hypophosphorylated, p21 inhibits cyclin E–CDK2, S-phase entry blocked |
| **Intra-S** | S phase | Replication fork stalling, DNA damage during replication | Cdc25A degradation, reduced origin firing, fork stabilization, repair |
| **G2/M** | Late G2 | Completion of replication, DNA damage | Inhibitory phosphorylation of CDK1 maintained, mitotic entry delayed |
| **Spindle assembly checkpoint** | Prometaphase and metaphase | Kinetochore attachment and tension | APC/C-Cdc20 inhibited, anaphase delayed |
| **Abscission checkpoint** | Late cytokinesis | Chromatin in the intercellular bridge | Abscission delayed through Aurora B activity |
| **Tetraploidy and mitotic surveillance** | After failed mitosis or prolonged mitosis | Extra chromosome sets, extra centrosomes, long mitotic duration | p53-dependent arrest |

---

### The DNA Damage Response Signaling Core

#### ATM and Chk2 Axis (Double-Strand Breaks)

**ATM (ataxia telangiectasia mutated)** is a PI3K-related kinase that is activated primarily by DNA double-strand breaks (DSBs).

1. The **MRN complex** (Mre11–Rad50–Nbs1) binds DSB ends and recruits ATM.
2. ATM autophosphorylates (Ser1981 in human ATM, a commonly used activation marker) and becomes active.
3. ATM phosphorylates histone variant **H2AX at Ser139** (producing **γH2AX**) over a large chromatin domain flanking the break.
4. **MDC1** binds γH2AX and recruits more MRN and ATM, amplifying the signal. **53BP1** and **BRCA1** assemble on the chromatin through ubiquitin signaling by RNF8 and RNF168.
5. ATM phosphorylates **Chk2** (Thr68), which activates through dimerization and autophosphorylation, and phosphorylates **p53** (Ser15) directly.

#### ATR and Chk1 Axis (Single-Stranded DNA and Replication Stress)

**ATR (ATM and Rad3-related)** responds to **single-stranded DNA (ssDNA)** coated by **RPA**, as arises at stalled replication forks or during resection of DSBs.

1. ATR is recruited with its partner **ATRIP** to RPA-coated ssDNA.
2. The **9-1-1 clamp** (Rad9–Hus1–Rad1) is loaded at the primer–template junction by the Rad17–RFC clamp loader.
3. **TopBP1**, recruited through the 9-1-1 complex, activates ATR kinase. **ETAA1** provides a parallel activation route.
4. ATR phosphorylates **Chk1** (Ser317 and Ser345) with the help of mediator **claspin**.
5. Chk1 phosphorylates Cdc25 phosphatases and other targets to delay the cycle and stabilize forks.

Unlike ATM, ATR and Chk1 are essential for cell viability in proliferating mammalian cells, which reflects their role in every S phase.

```mermaid
flowchart TD
    A["Double-strand break"] --> B["MRN complex senses DSB"]
    B --> C["ATM activated"]
    C --> D["gamma-H2AX, MDC1, 53BP1 amplification"]
    C --> E["Chk2 phosphorylated"]
    C --> P["p53 phosphorylated (Ser15)"]
    E --> P2["p53 phosphorylated (Ser20)"]
    E --> F["Cdc25A phosphorylated: degradation"]
    F --> K["CDK2 and CDK1 remain phosphorylated and inactive"]
    P --> Q["p53 stabilized: MDM2 binding reduced"]
    P2 --> Q
    Q --> R["p21 transcribed"]
    R --> S["Cyclin-CDK inhibited: G1 arrest"]
    G["Stalled fork or resected ssDNA"] --> H["RPA-coated ssDNA"]
    H --> I["ATR-ATRIP recruited; 9-1-1 and TopBP1 activate ATR"]
    I --> J["Chk1 phosphorylated (with claspin)"]
    J --> F
    J --> L["Cdc25C sequestered by 14-3-3"]
    L --> K
    K --> M["Cell-cycle delay: repair or apoptosis or senescence"]
    S --> M
```

---

### G1/S Checkpoint

#### The Restriction Point

The **restriction point** is a late-G1 commitment point. Before it, the cell requires continuous mitogenic signaling to continue cycling. After it, the cell is committed to complete the cycle even if growth factors are withdrawn. The molecular basis is the **Rb–E2F pathway**:

- **Rb (retinoblastoma protein)** binds E2F transcription factors and represses S-phase genes.
- Mitogens induce **cyclin D**, which activates CDK4/6 and starts Rb phosphorylation.
- Cyclin E–CDK2 further phosphorylates Rb, and E2F-driven transcription of cyclin E creates a positive feedback loop that makes the commitment switch-like and effectively irreversible.

Single-cell studies reported that commitment can correspond to a bistable switch in CDK2 activity and APC/C-Cdh1 inactivation. The precise timing of the restriction point relative to these molecular events is an area of active research, and the relation of the classic restriction point to the point of no return for CDK2 activity may vary by cell type.

#### DNA Damage Arrest in G1

DNA damage in G1 triggers two temporally distinct responses:

- **Fast response (minutes to hours):** ATM/ATR–Chk2/Chk1 phosphorylate **Cdc25A**, which is then ubiquitylated and degraded. Loss of Cdc25A keeps CDK2 phosphorylated on Tyr15 and inactive, which blocks origin firing.
- **Sustained response (hours):** Phosphorylation of **p53** at Ser15 and Ser20 (by ATM, ATR, Chk2, Chk1) reduces its interaction with the E3 ligase **MDM2**. p53 accumulates and transactivates **CDKN1A**, producing **p21**, which inhibits cyclin E–CDK2 and cyclin A–CDK2 and helps maintain Rb in the hypophosphorylated state.

#### Quantitative Aspects of p53 Dynamics

p53 level is determined by synthesis and MDM2-dependent degradation. A simple model for p53 concentration $P$ with synthesis rate $s$ and degradation rate constant $k_d$ is:

$$\frac{dP}{dt} = s - k_d P$$

with steady-state level $P_{ss} = s/k_d$. DNA damage signaling lowers $k_d$ (via phosphorylation and MDM2 inhibition), so $P_{ss}$ rises. If $k_d$ falls from 0.1 min⁻¹ to 0.02 min⁻¹ at constant $s$, the steady-state level rises five-fold:

$$\frac{P_{ss,\text{damaged}}}{P_{ss,\text{basal}}} = \frac{k_{d,\text{basal}}}{k_{d,\text{damaged}}} = \frac{0.1}{0.02} = 5$$

In real cells, p53 is regulated by a negative feedback loop (p53 induces MDM2) that can generate **pulses** of p53 after DSBs (reported in single-cell studies), and the pulse pattern has been proposed to influence outcome. The relationship between p53 dynamics and cell fate is reported to vary with cell type and damage type.

---

### Intra-S Checkpoint

The **intra-S checkpoint** responds to replication stress and DNA damage during DNA synthesis.

**Functions**

- **Inhibition of late origin firing:** Chk1 and ATR signaling reduce CDK2 and DDK activity, limiting origin initiation while allowing existing forks to continue.
- **Fork stabilization and restart:** ATR–Chk1 signaling stabilizes stalled forks, prevents collapse into DSBs, and supports restart through remodeling and repair factors.
- **Cdc25A degradation:** Chk1-dependent phosphorylation of Cdc25A, via the SCF-β-TrCP ligase, lowers CDK2 activity.
- **Nucleotide supply:** ATR–Chk1 signaling promotes dNTP production, in part through effects on ribonucleotide reductase regulation.
- **Fragile site protection:** Common fragile sites are prone to breakage under replication stress, and the checkpoint reduces their instability.

**Replication stress sources** include nucleotide depletion (for example, by hydroxyurea), polymerase inhibitors (aphidicolin), DNA lesions, collisions with transcription, secondary DNA structures, and oncogene-induced hyperproliferation.

The **S-phase checkpoint** is distinct from the **replication checkpoint**, a term often used for the ATR–Chk1 response to stalled forks specifically. In practice, the terms overlap, and usage differs between sources.

---

### G2/M Checkpoint

The G2/M checkpoint prevents entry into mitosis when DNA is damaged or incompletely replicated. The target is **cyclin B1–CDK1**, whose activation is switch-like.

#### Mechanism of Arrest

1. ATM/ATR and Chk1/Chk2 phosphorylate **Cdc25A, Cdc25B, and Cdc25C**.
2. Phosphorylation of **Cdc25C** at Ser216 creates a **14-3-3** binding site, which sequesters Cdc25C in the cytoplasm. Phosphorylated Cdc25A is degraded.
3. **Wee1** and **Myt1** keep CDK1 phosphorylated on Thr14/Tyr15, so cyclin B1–CDK1 is inactive.
4. **Plk1** activity, which normally promotes mitotic entry by phosphorylating Cdc25 and inhibiting Wee1, is suppressed by DDR signaling.
5. **p53 and p21** contribute to sustained arrest: p21 inhibits CDK1 complexes. p53 also induces **14-3-3σ** and **GADD45**, and p53 represses cyclin B1 and Cdc25C transcription in some systems (this transcriptional repression is mediated in part by the DREAM complex).

#### Initiation Versus Maintenance

The G2 checkpoint has a rapid, p53-independent **initiation** phase, driven by ATM/ATR–Chk1/Chk2 and Cdc25 inactivation, and a slower **maintenance** phase that depends on p53 and p21. Cells lacking p53 can enter an initial G2 arrest but frequently escape it, which is one reason p53-deficient tumor cells rely more heavily on the G2/M checkpoint for survival after DNA damage.

#### Recovery and Checkpoint Adaptation

When damage is repaired, the checkpoint is silenced. Recovery requires dephosphorylation of checkpoint effectors by phosphatases (including PP2A and Wip1/PPM1D, which dephosphorylates ATM, Chk2, p53, and γH2AX substrates), reaccumulation of Cdc25 activity, and Plk1 activation (with Aurora A and Bora). **Adaptation** refers to the eventual entry into mitosis despite persistent damage. It was characterized in yeast, and reports in mammalian cells show cells can escape G2 arrest with unrepaired damage, with consequences for genome stability.

```mermaid
flowchart LR
    A["DNA damage in G2"] --> B["ATM/ATR"]
    B --> C["Chk1 and Chk2 active"]
    C --> D["Cdc25A degraded, Cdc25C bound by 14-3-3"]
    D --> E["CDK1 Tyr15 stays phosphorylated"]
    W["Wee1, Myt1 active"] --> E
    E --> F["Cyclin B1-CDK1 inactive: G2 arrest"]
    B --> G["p53 stabilized"]
    G --> H["p21, 14-3-3-sigma, GADD45"]
    H --> F
    F --> I{"Damage repaired?"}
    I -- "Yes" --> J["Wip1/PP2A dephosphorylate effectors; Plk1 and Cdc25 reactivate"]
    J --> K["Mitotic entry"]
    I -- "No" --> L["Apoptosis, senescence, or adaptation"]
```

---

### Spindle Assembly Checkpoint (SAC)

#### Purpose

The **SAC** (also called the mitotic checkpoint) ensures accurate chromosome segregation by delaying **anaphase** until every chromosome is attached to spindle microtubules from opposite poles (**amphitelic** attachment) and bioriented. A single unattached kinetochore is sufficient to maintain the checkpoint in many cell types, which is a remarkable example of signal amplification.

#### The Target: APC/C-Cdc20

APC/C-Cdc20 ubiquitylates **securin** and **cyclin B1**. Securin degradation frees **separase**, which cleaves **cohesin** that holds sister chromatids together. Cyclin B1 degradation reduces CDK1 activity and drives mitotic exit. The SAC inhibits Cdc20 so that these degradations are blocked until attachment is complete.

#### Molecular Components

| Component | Role |
| --- | --- |
| **Mps1** kinase | Apical SAC kinase at unattached kinetochores; phosphorylates Knl1 MELT motifs and other targets |
| **Knl1** (with Zwint) | Kinetochore scaffold whose phosphorylated MELT repeats recruit Bub3–Bub1 |
| **Bub1, Bub3, BubR1** | Scaffolds and effectors; BubR1 is a component of the MCC and a pseudokinase in humans |
| **Mad1–Mad2** | Mad1 recruits Mad2 to unattached kinetochores, where Mad2 converts to its active closed form (C-Mad2) |
| **Mad2** | Binds Cdc20 and inhibits APC/C-Cdc20 |
| **MCC (mitotic checkpoint complex)** | Mad2, BubR1, Bub3, and Cdc20; the diffusible inhibitor of APC/C |
| **Aurora B (in the chromosomal passenger complex)** | Corrects erroneous attachments by destabilizing kinetochore–microtubule interactions lacking tension |
| **Ndc80 complex** | Primary microtubule-binding element of the kinetochore |
| **p31comet, TRIP13, TRIM36 and others** | Silencing and disassembly of Mad2 and MCC when attachment is achieved |

#### Mechanism of Signal Generation

1. Unattached kinetochores recruit Mps1, which phosphorylates Knl1.
2. Phospho-Knl1 recruits Bub1–Bub3, which helps recruit Mad1–Mad2 (via phosphorylation of Bub1 and other interactions).
3. Kinetochore-bound Mad1–C-Mad2 acts as a template that converts free open Mad2 (O-Mad2) to closed Mad2 bound to Cdc20.
4. Mad2–Cdc20 combines with BubR1–Bub3 to form the MCC, which binds and inhibits APC/C.
5. When all kinetochores attach, Mps1 activity at kinetochores drops (stripping by dynein and PP1 and PP2A-B56 phosphatase recruitment), MCC production stops, TRIP13 and p31comet disassemble existing MCC, and APC/C-Cdc20 becomes active.

The **Mad2 template model** is the prevailing mechanism, but details of MCC assembly rate and the relative contributions of cytosolic and kinetochore-based assembly remain under investigation.

#### Attachment Error Correction

Aurora B senses lack of tension across sister kinetochores. Phosphorylation of Ndc80 and other kinetochore substrates reduces microtubule affinity, so improper attachments (**syntelic**, in which both sister kinetochores attach to the same pole, and **merotelic**, in which a single kinetochore attaches to both poles) can be released and tried again. Merotelic attachments are not reliably detected by the SAC and are a major source of **lagging chromosomes** and chromosomal instability.

```mermaid
flowchart TD
    A["Unattached kinetochore"] --> B["Mps1 phosphorylates Knl1 MELT motifs"]
    B --> C["Bub3-Bub1 recruited"]
    C --> D["Mad1-Mad2 recruited"]
    D --> E["Open Mad2 converted to closed Mad2"]
    E --> F["Mad2 binds Cdc20"]
    F --> G["MCC: Mad2, BubR1, Bub3, Cdc20"]
    G --> H["APC/C-Cdc20 inhibited"]
    H --> I["Securin and cyclin B1 stable: metaphase arrest"]
    J["All kinetochores attached and under tension"] --> K["Mps1 and Mad1-Mad2 removed; PP1 and PP2A-B56 recruited"]
    K --> L["TRIP13 and p31comet disassemble MCC"]
    L --> M["APC/C-Cdc20 active"]
    M --> N["Securin degraded: separase cleaves cohesin"]
    M --> O["Cyclin B1 degraded: CDK1 inactivated"]
    N --> P["Anaphase"]
    O --> P
```

#### Checkpoint Slippage and Mitotic Arrest Outcomes

During a prolonged mitotic arrest (for example, with microtubule poisons), cyclin B1 is slowly degraded even when the SAC is active. Two broad outcomes are reported:

- **Death in mitosis:** Cells die during the arrest, for example through degradation of the anti-apoptotic protein Mcl-1.
- **Mitotic slippage:** Cells exit mitosis without dividing, producing tetraploid G1 cells.

The relative fraction of each outcome varies strongly among cell lines and drug concentrations, and the competition between cyclin B1 degradation and apoptotic signaling has been proposed as the underlying determinant.

---

### Additional Surveillance Mechanisms

| Mechanism | Trigger | Mediators | Result |
| --- | --- | --- | --- |
| **Abscission checkpoint** | Chromatin bridges or lagging chromosomes in the midbody | Aurora B, CHMP4C phosphorylation (ESCRT-III component) | Delays final cytokinetic cut, protects DNA from severing |
| **Tetraploidy checkpoint** | Cytokinesis failure, mitotic slippage | LATS2 (Hippo pathway), p53 stabilization through MDM2 inhibition | Arrest of tetraploid G1 cells |
| **Mitotic duration (stopwatch) surveillance** | Prolonged mitosis (reported in the range of about 90 minutes or longer in some cell lines) | 53BP1–USP28–p53 complex | p53-dependent arrest in the next G1 |
| **Centrosome surveillance** | Centrosome loss or extra centrosomes | PIDDosome (PIDD1–RAIDD–caspase-2) leading to MDM2 cleavage and p53 stabilization | Arrest of cells with extra centrosomes |
| **Unreplicated DNA in mitosis** | Under-replicated regions carried into mitosis | 53BP1 nuclear bodies in the next G1 | Inheritance and protection of lesions (reported) |
| **DNA replication origin licensing checkpoint** | Insufficient MCM loading in G1 | Reported to involve Rb and cyclin D–CDK4/6 control of S-phase entry | Prevents S-phase entry with too few licensed origins (reported in untransformed cells) |
| **Cell size and nutrient control** | Insufficient growth | mTOR and Whi5 or Rb dilution (system-dependent) | Delays G1/S |

Details of the mitotic stopwatch and the licensing checkpoint are the subject of ongoing work, and the quantitative thresholds are [Inference] variable between cell types.

---

### Checkpoint Outcomes: Repair, Arrest, or Death

After checkpoint activation, a cell can follow one of several routes:

| Outcome | Features |
| --- | --- |
| **Repair and resumption** | Damage is repaired through the relevant pathway (base excision repair, nucleotide excision repair, mismatch repair, homologous recombination, non-homologous end joining), the signal is silenced, and the cycle continues |
| **Transient arrest** | Temporary delay with reentry |
| **Senescence** | Stable, long-term arrest, associated with sustained p53–p21 and p16INK4A–Rb signaling, and a secretory phenotype (SASP) |
| **Apoptosis** | Programmed cell death, driven by p53 targets such as PUMA and NOXA through the mitochondrial pathway |
| **Adaptation or slippage** | Progression despite unresolved defects, risking aneuploidy or mutation |

The decision between arrest and apoptosis depends on damage level, cell type, p53 dynamics and post-translational modification, and the cellular signaling environment. The pathway details vary by system.

---

### Comparison with Yeast Checkpoint Pathways

| Function | Budding yeast | Fission yeast | Mammals |
| --- | --- | --- | --- |
| Apical kinase for ssDNA and replication stress | Mec1 (with Ddc2) | Rad3 (with Rad26) | ATR (with ATRIP) |
| Apical kinase for DSBs | Tel1 | Tel1 | ATM |
| Effector kinases | Rad53, Chk1 | Cds1, Chk1 | Chk2, Chk1 |
| Mediator adaptors | Rad9, Mrc1 | Crb2, Mrc1 | 53BP1, BRCA1, claspin |
| Sliding clamp | 9-1-1 (Ddc1–Mec3–Rad17) | 9-1-1 | 9-1-1 (Rad9–Hus1–Rad1) |
| Main G2/M target | Swe1 and Cdc28 regulation, securin Pds1 stabilization | Cdc25 and Wee1 | Cdc25 and Wee1 |
| SAC | Mad1, Mad2, Mad3 (BubR1 homolog), Bub1, Bub3, Mps1 | Same conserved components | Same conserved components |

Yeast genetics established the conceptual framework, and the pathways have clear mammalian counterparts. Mammals additionally rely on p53–p21 for sustained arrest, a feature without a direct yeast equivalent.

---

### Checkpoints and Cancer

#### Checkpoint Defects in Tumorigenesis

| Gene | Normal checkpoint role | Alteration and consequence |
| --- | --- | --- |
| *TP53* | G1 and G2 arrest, apoptosis | Mutated in roughly half of human cancers [approximate; varies by tumor type]; loss permits proliferation with damage |
| *RB1* | G1/S gatekeeper | Inactivated directly or through cyclin D/CDK4/p16 pathway changes |
| *ATM* | DSB signaling | Biallelic loss causes ataxia-telangiectasia (cerebellar degeneration, immunodeficiency, cancer predisposition, radiosensitivity) |
| *CHEK2* | Transducer | Germline variants associated with elevated risk of breast and other cancers; Li–Fraumeni-like presentations |
| *BRCA1*, *BRCA2* | DNA repair and checkpoint | Germline mutations predispose to breast and ovarian cancer |
| *NBN* | MRN component | Nijmegen breakage syndrome |
| *MAD2L1*, *BUB1B* | SAC | Reduced or altered expression linked to chromosomal instability; biallelic *BUB1B* mutations cause mosaic variegated aneuploidy |
| *CDKN2A* (p16INK4A) | CDK4/6 inhibition | Frequently deleted or silenced |

#### Oncogene-Induced Replication Stress

Oncogenes (for example, *MYC*, *CCNE1*, *RAS*) promote premature S-phase entry and cause replication stress and DNA damage. The DDR therefore acts as a **barrier to tumorigenesis**: early lesions show persistent DDR activation, and selection pressure favors loss of *TP53* or *ATM* to bypass the barrier.

#### Therapeutic Implications

| Strategy | Rationale | Examples |
| --- | --- | --- |
| **DNA-damaging chemotherapy and radiation** | Induce damage that activates checkpoints and apoptosis | Cisplatin, doxorubicin, ionizing radiation |
| **ATR, Chk1, Wee1 inhibitors** | Abrogate S and G2/M checkpoints, forcing cells with damaged DNA into mitosis (mitotic catastrophe); p53-deficient or replication-stressed tumors proposed to be more dependent | Adavosertib (Wee1; investigational), ceralasertib and berzosertib (ATR; investigational), prexasertib (Chk1; investigational) |
| **PARP inhibitors** | Exploit defects in homologous recombination (synthetic lethality) | Olaparib, niraparib, rucaparib, talazoparib (approved for certain *BRCA*-mutant cancers) |
| **CDK4/6 inhibitors** | Enforce the G1/S checkpoint arrest in Rb-proficient cells | Palbociclib, ribociclib, abemaciclib |
| **Antimitotic agents** | Activate the SAC | Taxanes, vinca alkaloids |
| **Mps1 and Aurora inhibitors** | Compromise the SAC or error correction, producing missegregation | Investigational |

Clinical benefit of checkpoint inhibitors is context dependent, and the list of agents and their regulatory status changes over time.

---

### Experimental Approaches

| Approach | What it measures | Notes |
| --- | --- | --- |
| **Flow cytometry (DNA content)** | Distribution of cells in G1, S, G2/M after damage | Propidium iodide or DAPI; a G2/M peak does not distinguish G2 from M |
| **Mitotic marker staining (phospho-histone H3 Ser10)** | Fraction of cells in mitosis | Combined with DNA content to separate G2 arrest from mitotic arrest |
| **EdU or BrdU pulse labeling** | S-phase entry and DNA synthesis rate | Distinguishes G1/S arrest and intra-S slowing |
| **Immunoblotting of checkpoint markers** | Pathway activation | γH2AX (Ser139), phospho-ATM (Ser1981), phospho-Chk1 (Ser345), phospho-Chk2 (Thr68), phospho-p53 (Ser15), p21, phospho-CDK1 (Tyr15) |
| **Immunofluorescence foci** | Sites of repair and signaling | γH2AX, 53BP1, RAD51 foci |
| **Time-lapse microscopy** | Mitotic duration, slippage, death in mitosis | Fluorescent histone markers and phase contrast; mitotic timing from nuclear envelope breakdown to anaphase |
| **FUCCI reporters** | Live-cell phase visualization | Reporters based on Cdt1 and geminin fragments |
| **Comet assay** | DNA breaks at single-cell level | Alkaline and neutral versions detect different break types |
| **Pharmacological tools** | Perturb specific nodes | KU-55933 (ATM), VE-821 (ATR), UCN-01 or other Chk1 inhibitors, caffeine (nonselective ATM/ATR inhibition), nocodazole or taxol (SAC activation), reversine (Mps1) |
| **Genetic tools** | Loss of function | siRNA, CRISPR knockouts, analog-sensitive kinases |

Inhibitor specificity, concentration, and treatment duration should be optimized and controlled for each cell line, and off-target effects are common with older compounds.

---

### Worked Example: Interpreting a Checkpoint Experiment

**Example**

Cultured p53-proficient cells are treated with a DNA-damaging agent and analyzed by flow cytometry for DNA content together with phospho-histone H3 (Ser10) at 24 hours. Hypothetical data:

| Condition | G1 | S | G2/M | pH3-positive mitotic cells (of all cells) |
| --- | --- | --- | --- | --- |
| Untreated | 55% | 30% | 15% | 4.0% |
| Damaged | 20% | 15% | 65% | 0.5% |
| Damaged + Chk1 inhibitor | 18% | 14% | 68% | 7.5% |

```python
conditions = {
    "Untreated":          {"G2M": 15, "pH3": 4.0},
    "Damaged":            {"G2M": 65, "pH3": 0.5},
    "Damaged + Chk1i":    {"G2M": 68, "pH3": 7.5},
}

print(f"{'Condition':<20}{'G2/M %':>8}{'pH3 %':>8}{'Mitotic fraction of 4N':>26}")
for name, d in conditions.items():
    mitotic_fraction = 100 * d["pH3"] / d["G2M"]
    print(f"{name:<20}{d['G2M']:>8}{d['pH3']:>8.1f}{mitotic_fraction:>25.1f}%")
```

**Output**

```text
Condition             G2/M %   pH3 %   Mitotic fraction of 4N
Untreated                 15     4.0                     26.7%
Damaged                   65     0.5                      0.8%
Damaged + Chk1i           68     7.5                     11.0%
```

**Interpretation**

- Untreated: about 27% of 4N cells are in mitosis, a normal mixture of G2 and M cells.
- Damaged: most cells have 4N DNA, but under 1% of them are pH3-positive, so the cells are arrested in **G2** before mitosis (a G2/M checkpoint arrest), not in mitosis.
- Damaged + Chk1 inhibitor: the 4N population remains large, but the pH3-positive fraction rises roughly 14-fold relative to damaged cells (from 0.5% to 7.5% of all cells). This is consistent with **abrogation of the G2 checkpoint**, so damaged cells enter mitosis. Longer observation would typically be needed to confirm mitotic defects or cell death.

These data are hypothetical. Real experiments need replicates, time courses, and controls, since a rise in pH3 can also reflect a mitotic arrest from other causes.

---

### Common Misconceptions

- **"Checkpoints are part of the basic cell-cycle clock."** Checkpoints are feedback controls layered on the CDK oscillator. Cells can cycle without them under ideal conditions, but they fail catastrophically under stress.
- **"A G2/M peak in flow cytometry means mitotic arrest."** The 4N peak contains G2 and M cells (and tetraploid G1 cells). Mitotic markers such as phospho-histone H3 are needed.
- **"The spindle checkpoint monitors only attachment."** It responds to unattached kinetochores, and Aurora B-mediated error correction links tension to attachment stability. Merotelic attachments commonly escape detection.
- **"p53 is required for all checkpoint arrests."** The initial G1 and G2 arrests operate through Cdc25 degradation and inhibitory CDK phosphorylation independent of p53. p53 sustains and reinforces arrest.
- **"Checkpoint arrest equals cell death."** Arrest, senescence, repair, and apoptosis are distinct outcomes.
- **"Checkpoint inhibitors are universally beneficial in cancer."** They are expected to help mainly in tumors with high replication stress or lost compensatory checkpoints, and they can also harm normal proliferating tissues.

---

**Key Points**

- Checkpoints delay cell-cycle transitions until conditions are satisfied. They act on CDKs (through Cdc25, Wee1, p21) or the APC/C (through the MCC).
- ATM–Chk2 responds to DSBs, and ATR–Chk1 responds to ssDNA and replication stress. Both converge on Cdc25 and p53.
- The G1/S checkpoint is gated by Rb–E2F and p53–p21. The G2/M checkpoint maintains CDK1 inhibitory phosphorylation. The intra-S checkpoint restrains origin firing and stabilizes forks.
- The SAC uses kinetochore-templated Mad2 conversion to build the MCC, which inhibits APC/C-Cdc20 until all chromosomes are bioriented.
- Additional surveillance covers abscission, tetraploidy, centrosome number, and mitotic duration.
- Checkpoint genes are major tumor suppressors, and checkpoint kinases and CDK4/6 are therapeutic targets.

**Conclusion**

Cell cycle checkpoints are signaling networks that couple the progression of the cell cycle to the status of DNA and chromosome segregation. By converting sensor inputs (DNA breaks, stalled forks, unattached kinetochores) into inhibition of CDK activity or APC/C-Cdc20, they provide time for repair and prevent the transmission of damaged or mis-segregated genomes. Their loss or attenuation is a hallmark of cancer, and cancer therapy increasingly exploits both the presence and absence of checkpoint functions.

**Related Topics**

- Cyclins and cyclin-dependent kinases
- DNA damage repair pathways (homologous recombination, NHEJ, mismatch repair, nucleotide excision repair)
- p53 and the MDM2 regulatory network
- Rb–E2F pathway and the restriction point
- Kinetochore structure and microtubule attachment
- APC/C regulation and mitotic exit
- Apoptosis and cellular senescence
- Replication stress and genome instability
- Synthetic lethality and PARP inhibitor therapy
- Aneuploidy and chromosomal instability in cancer
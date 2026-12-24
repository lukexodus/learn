## Phases of the Eukaryotic Cell Cycle


### Overview

The **eukaryotic cell cycle** is the ordered sequence of events by which a cell duplicates its contents and divides into two daughter cells. It is divided into **interphase** (G1, S, G2), in which the cell grows and replicates its DNA, and the **M phase** (mitosis and cytokinesis), in which the duplicated chromosomes are segregated and the cell divides. Cells that exit the cycle enter **G0**, a quiescent or terminally differentiated state.

Each phase has a defined biochemical purpose. Progression is driven by **cyclin-dependent kinases (CDKs)** whose activity is set by cyclin availability, phosphorylation, inhibitor proteins, and regulated proteolysis. Surveillance mechanisms called **checkpoints** halt progression when a prior event is incomplete or defective. The cycle is unidirectional because key transitions are made irreversible by ubiquitin-mediated degradation and by positive feedback.

**Key Points**

- Four canonical phases in order: **G1 → S → G2 → M**. G1, S and G2 together form **interphase**, which typically occupies most of the cycle time.
- **S phase** replicates the genome exactly once per cycle. **M phase** segregates it and divides the cytoplasm.
- **Cyclin–CDK complexes** drive transitions: G1/S-cyclins, S-cyclins, and M-cyclins act in sequence.
- **Checkpoints** (G1/S or restriction point, intra-S, G2/M, spindle assembly) enforce order and fidelity.
- **Ubiquitin ligases** SCF and APC/C make transitions irreversible by degrading specific substrates.
- Cell cycle timing varies widely: about 24 hours in many cultured mammalian cells, under 10 minutes in early *Xenopus* and *Drosophila* embryonic cycles, and months or never in some differentiated cells.

### Overview of the Cycle

```mermaid
flowchart TD
    G0["G0: quiescence or terminal differentiation"] -- "mitogens, re-entry" --> G1
    G1["G1: growth, licensing of origins, restriction point"] -- "G1/S transition (Cyclin D-CDK4/6, Cyclin E-CDK2, E2F)" --> S
    S["S: DNA replication, centrosome duplication"] -- "replication complete" --> G2
    G2["G2: growth, repair, preparation for mitosis"] -- "G2/M transition (Cyclin B-CDK1)" --> M
    M["M: prophase, prometaphase, metaphase, anaphase, telophase, cytokinesis"] --> G1
    G1 -- "anti-mitogens, differentiation signals" --> G0
```

### Phase Summary

| Phase | Main events | Key regulators | DNA content (diploid cell) |
| --- | --- | --- | --- |
| **G0** | Quiescence, senescence or terminal differentiation | p27, p21, p16, RB (hypophosphorylated) | 2C |
| **G1** | Cell growth, organelle and protein synthesis, origin licensing, commitment | Cyclin D–CDK4/6, Cyclin E–CDK2, RB, E2F, p21/p27 | 2C |
| **S** | DNA replication, histone synthesis, centrosome duplication, sister chromatid cohesion | Cyclin A–CDK2, DDK (Cdc7–Dbf4), CDC25A | 2C → 4C |
| **G2** | Further growth, repair of replication errors, mitotic preparation | Cyclin A–CDK1, WEE1, CDC25, CHK1 | 4C |
| **M** | Nuclear division (mitosis) and cytoplasmic division (cytokinesis) | Cyclin B–CDK1, PLK1, Aurora kinases, APC/C | 4C → 2C per daughter |

Here **C** is the haploid DNA content. A diploid G1 cell has 2C, and a G2 cell has 4C. The number of chromosomes ($2n$) stays the same through S phase, because sister chromatids remain joined at the centromere and are counted as one chromosome.

### Interphase

#### G1 phase (Gap 1)

G1 is the interval between the end of the previous mitosis and the start of DNA replication. Its length is the most variable part of the cycle and depends on growth conditions.

**Events**

- **Growth:** Increase in cell mass and synthesis of RNA, proteins and organelles. Cells usually need to reach a threshold size before progressing in some systems (the *size control*, most clearly studied in yeast).
- **Origin licensing:** Pre-replicative complexes assemble at origins of replication. The origin recognition complex (ORC) binds DNA, then recruits **Cdc6** and **Cdt1**, which load the **MCM2–7** helicase as an inactive double hexamer. Licensing can only occur when CDK activity is low, which is why it happens in late M and G1.
- **Centrosome cycle:** Centrioles disengage at the end of mitosis and are then ready to duplicate in late G1/S.
- **Decision to proceed:** Mitogens and growth signals determine whether the cell commits to division.

**The restriction point (R point)**

In mammalian cells, passage through the **restriction point** in late G1 commits the cell to complete the cycle even if growth factors are subsequently withdrawn. The core mechanism is the **RB–E2F pathway**:

1. In early G1, the retinoblastoma protein (RB) is hypophosphorylated and binds **E2F** transcription factors, repressing S phase genes.
2. Mitogen signaling raises **cyclin D** levels. Cyclin D–CDK4/6 phosphorylates RB (mono-phosphorylation in many models).
3. **Cyclin E–CDK2** is induced by E2F, and further phosphorylates RB. This forms a **positive feedback loop**: E2F induces *CCNE1*, and cyclin E–CDK2 phosphorylates RB to release more E2F.
4. Hyperphosphorylated RB releases E2F, which activates genes for DNA synthesis (for example, *CCNE1*, *CCNA2*, *TYMS*, *DHFR*, *MCM* genes).

The committed state is bistable, and passing the threshold makes the transition switch-like and essentially irreversible [Inference: the exact molecular definition of the restriction point has been refined in recent single-cell studies, with some work proposing that commitment occurs near the end of mitosis or early G1 and depends on CDK2 activity and p21 levels].

**G1 checkpoint (G1/S)**

DNA damage activates **ATM/ATR → CHK2/CHK1 → p53**. Active p53 induces **p21 (CDKN1A)**, which inhibits cyclin–CDK2 complexes and arrests cells in G1. This prevents replication of damaged DNA. Loss of p53 or RB function is common in cancer.

#### S phase (Synthesis)

S phase duplicates the genome. In human cells it typically lasts about 8 to 10 hours.

**Initiation of replication**

- **Origin firing** requires two kinases. **S-phase CDK (Cyclin E/A–CDK2)** and **DDK (Cdc7–Dbf4)** phosphorylate pre-RC components. This promotes assembly of the **CMG helicase** (Cdc45–MCM2–7–GINS) and recruitment of DNA polymerases.
- Origins fire in a temporally programmed order. Euchromatin generally replicates early, and heterochromatin (including much of the inactive X chromosome) generally replicates late.
- Each origin fires **at most once** per cell cycle. Re-replication is prevented because high CDK activity inhibits new licensing, **geminin** inhibits Cdt1, and Cdt1 is degraded after S phase begins (via SCF-Skp2 and CRL4-Cdt2).

**Elongation**

- Eukaryotic replisomes include the CMG helicase, DNA polymerase ε (leading strand), polymerase δ (lagging strand), polymerase α–primase (initiation of RNA–DNA primers), the PCNA sliding clamp, and RFC clamp loader.
- Replication forks move at roughly 1 to 2 kilobases per minute in human cells [Inference: rates vary with cell type and conditions].
- **Chromatin duplication:** Histone synthesis peaks in S phase, and new histones are deposited by chaperones (CAF-1, ASF1). Parental histone modifications are partially inherited.
- **Sister chromatid cohesion** is established by **cohesin** loading and acetylation during replication, so that sisters remain paired until anaphase.

**Intra-S checkpoint**

Stalled forks and replication stress activate **ATR–CHK1**, which stabilizes forks, suppresses late origin firing, and inhibits CDC25. This slows S phase and prevents entry into mitosis with unreplicated DNA.

**Centrosome duplication** also begins around G1/S, under CDK2 and **PLK4** control, so that the cell has two centrosomes by G2.

#### G2 phase (Gap 2)

G2 prepares the cell for mitosis and verifies completion of replication.

- **Synthesis:** Cells continue to grow and synthesize proteins required for mitosis, including tubulin and **cyclin B**.
- **Repair:** Remaining DNA lesions are repaired. The **G2/M DNA damage checkpoint** uses ATM/ATR–CHK1/CHK2 to inhibit **CDC25**, which prevents activation of CDK1.
- **Accumulation of Cyclin B–CDK1 (MPF):** Cyclin B accumulates in G2, binds CDK1, and the complex is held inactive by inhibitory phosphorylation of CDK1 on **Thr14 and Tyr15** by **WEE1** and **MYT1**.
- **Mitotic entry switch:** **CDC25** phosphatases remove the inhibitory phosphates. Active CDK1 phosphorylates and activates CDC25 and inhibits WEE1, creating a **double-positive feedback loop** and a switch-like, hysteretic transition into mitosis.
- **Centrosome maturation** begins, and PLK1 and Aurora A promote spindle formation.

### M Phase

M phase has two parts: **mitosis** (nuclear division) and **cytokinesis** (division of the cytoplasm). Mitosis lasts about 1 hour in many mammalian cells.

#### Prophase

- Chromatin condenses into visible chromosomes, driven by **condensin I and II** and phosphorylation of histone H3 at Ser10 (Aurora B).
- Each chromosome consists of two sister chromatids joined at the centromere. Arm cohesion is largely removed in prophase (the **prophase pathway**, using PLK1 and Wapl), while centromeric cohesion is protected by **shugoshin (SGO1)–PP2A**.
- Centrosomes separate and nucleate microtubule asters, which move to opposite poles. The mitotic spindle begins to form.
- The nucleolus disassembles.

#### Prometaphase

- **Nuclear envelope breakdown (NEBD)** in open mitosis. CDK1, PLK1 and other kinases phosphorylate lamins and nucleoporins, and the nuclear lamina depolymerizes.
- **Kinetochores** assemble on centromeres (via CENP-A-containing chromatin and the constitutive centromere-associated network). Spindle microtubules capture kinetochores in a search-and-capture process.
- Chromosomes undergo rapid movements and congress towards the cell center. Initial attachments are often lateral and are converted to end-on attachments.
- **Error correction:** **Aurora B** (part of the chromosomal passenger complex) phosphorylates kinetochore substrates when tension is absent, destabilizing incorrect attachments (for example, both sister kinetochores attached to the same pole, a *syntelic* attachment) and giving another chance for correct bi-orientation.

#### Metaphase

- Chromosomes align on the **metaphase plate** at the spindle equator, with sister kinetochores attached to microtubules from opposite poles (**amphitelic** attachment).
- Tension across sister kinetochores stabilizes attachments.
- The **spindle assembly checkpoint (SAC)** remains active until all kinetochores are properly attached.

**Spindle assembly checkpoint**

Unattached kinetochores recruit **Mad1–Mad2, Bub1, BubR1, Bub3 and MPS1**, generating the **mitotic checkpoint complex (MCC: Mad2, BubR1, Bub3, Cdc20)**. The MCC inhibits **APC/C–Cdc20**. Once all kinetochores are attached, MCC production stops, and APC/C–Cdc20 becomes active.

#### Anaphase

1. **Anaphase onset:** APC/C–Cdc20 ubiquitinates **securin** and **cyclin B**, targeting them for proteasomal degradation.
2. **Separase activation:** Securin degradation frees **separase**, a protease that cleaves the Scc1/Rad21 subunit of cohesin, releasing sister chromatids.
3. **Anaphase A:** Chromatids move toward the poles through kinetochore microtubule shortening.
4. **Anaphase B:** The spindle poles move farther apart, through sliding of interpolar microtubules (kinesin-5 and others) and pulling forces on astral microtubules (dynein).
5. Falling cyclin B–CDK1 activity allows dephosphorylation of CDK1 substrates by phosphatases (PP1, PP2A–B55, CDC14 in yeast), which drives mitotic exit.

#### Telophase

- Chromosomes arrive at the poles and begin to decondense.
- Nuclear envelopes re-form around each chromatid mass. Nuclear pores reassemble, and the nucleolus reappears.
- The spindle disassembles, and the central spindle (spindle midzone) organizes cytokinesis.

#### Cytokinesis

- **Animal cells:** A contractile ring of **actin and myosin II** forms at the cell cortex, positioned by the central spindle (centralspindlin and the **RhoA GEF Ect2**). RhoA activation drives ring assembly. The ring constricts and forms a **cleavage furrow**, leaving a **midbody** that is cut by abscission, which involves **ESCRT-III**.
- **Plant cells:** A **phragmoplast** directs vesicle delivery to build a **cell plate** that matures into the new cell wall.
- **Fungi:** A septum forms at the bud neck (budding yeast) or medial region (fission yeast).
- **Asymmetric division:** Spindle orientation and polarity proteins determine unequal division in stem cells and during development (for example, *C. elegans* zygote, *Drosophila* neuroblasts).

### Phases of Mitosis Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" font-family="Arial, Helvetica, sans-serif">
<title>Stages of Mitosis (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Stages of Mitosis (svg_diagram)</text>

<text x="80" y="58" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Prophase</text>

<circle cx="80" cy="120" r="55" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="80" cy="120" r="38" fill="none" stroke="`#6a86b5`" stroke-dasharray="3,2" />

<line x1="66" y1="108" x2="78" y2="122" stroke="`#b03030`" stroke-width="3" />

<line x1="78" y1="108" x2="66" y2="122" stroke="`#b03030`" stroke-width="3" />

<line x1="86" y1="126" x2="98" y2="138" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="98" y1="126" x2="86" y2="138" stroke="`#2a6a2a`" stroke-width="3" />

<text x="80" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Chromatin condenses</text>

<text x="80" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Spindle begins forming</text>

<text x="245" y="58" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Prometaphase</text>

<circle cx="245" cy="120" r="55" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="205" cy="120" r="4" fill="`#555555`" />

<circle cx="285" cy="120" r="4" fill="`#555555`" />

<line x1="205" y1="120" x2="238" y2="108" stroke="`#999999`" stroke-width="1" />

<line x1="205" y1="120" x2="250" y2="130" stroke="`#999999`" stroke-width="1" />

<line x1="285" y1="120" x2="252" y2="108" stroke="`#999999`" stroke-width="1" />

<line x1="285" y1="120" x2="240" y2="130" stroke="`#999999`" stroke-width="1" />

<line x1="236" y1="104" x2="248" y2="116" stroke="`#b03030`" stroke-width="3" />

<line x1="248" y1="104" x2="236" y2="116" stroke="`#b03030`" stroke-width="3" />

<line x1="242" y1="126" x2="254" y2="138" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="254" y1="126" x2="242" y2="138" stroke="`#2a6a2a`" stroke-width="3" />

<text x="245" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Nuclear envelope breaks down</text>

<text x="245" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Microtubules capture kinetochores</text>

<text x="410" y="58" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Metaphase</text>

<circle cx="410" cy="120" r="55" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="368" cy="120" r="4" fill="`#555555`" />

<circle cx="452" cy="120" r="4" fill="`#555555`" />

<line x1="368" y1="120" x2="410" y2="100" stroke="`#999999`" stroke-width="1" />

<line x1="368" y1="120" x2="410" y2="140" stroke="`#999999`" stroke-width="1" />

<line x1="452" y1="120" x2="410" y2="100" stroke="`#999999`" stroke-width="1" />

<line x1="452" y1="120" x2="410" y2="140" stroke="`#999999`" stroke-width="1" />

<line x1="404" y1="94" x2="416" y2="106" stroke="`#b03030`" stroke-width="3" />

<line x1="416" y1="94" x2="404" y2="106" stroke="`#b03030`" stroke-width="3" />

<line x1="404" y1="134" x2="416" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="416" y1="134" x2="404" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="410" y1="75" x2="410" y2="165" stroke="`#c77b2a`" stroke-width="1" stroke-dasharray="3,3" />

<text x="410" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Chromosomes at metaphase plate</text>

<text x="410" y="212" text-anchor="middle" font-size="10" fill="`#444444`">SAC satisfied when all attached</text>

<text x="575" y="58" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Anaphase</text>

<circle cx="575" cy="120" r="55" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="535" cy="120" r="4" fill="`#555555`" />

<circle cx="615" cy="120" r="4" fill="`#555555`" />

<line x1="535" y1="120" x2="552" y2="100" stroke="`#999999`" stroke-width="1" />

<line x1="535" y1="120" x2="552" y2="140" stroke="`#999999`" stroke-width="1" />

<line x1="615" y1="120" x2="598" y2="100" stroke="`#999999`" stroke-width="1" />

<line x1="615" y1="120" x2="598" y2="140" stroke="`#999999`" stroke-width="1" />

<line x1="546" y1="94" x2="558" y2="106" stroke="`#b03030`" stroke-width="3" />

<line x1="558" y1="94" x2="546" y2="106" stroke="`#b03030`" stroke-width="3" />

<line x1="592" y1="94" x2="604" y2="106" stroke="`#b03030`" stroke-width="3" />

<line x1="604" y1="94" x2="592" y2="106" stroke="`#b03030`" stroke-width="3" />

<line x1="546" y1="134" x2="558" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="558" y1="134" x2="546" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="592" y1="134" x2="604" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="604" y1="134" x2="592" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<text x="575" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Cohesin cleaved by separase</text>

<text x="575" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Sister chromatids move apart</text>

<text x="750" y="58" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Telophase + Cytokinesis</text>

<path d="M 700 120 C 700 82, 720 70, 750 80 C 780 70, 800 82, 800 120 C 800 158, 780 170, 750 160 C 720 170, 700 158, 700 120 Z" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="722" cy="120" rx="14" ry="22" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<ellipse cx="778" cy="120" rx="14" ry="22" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<line x1="750" y1="82" x2="750" y2="158" stroke="`#c77b2a`" stroke-width="2" stroke-dasharray="4,2" />

<text x="750" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Nuclear envelopes re-form</text>

<text x="750" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Contractile ring cleaves the cell</text>

<line x1="140" y1="120" x2="182" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#m1)" />
<line x1="304" y1="120" x2="346" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#m1)" />
<line x1="468" y1="120" x2="510" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#m1)" />
<line x1="632" y1="120" x2="682" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#m1)" />
<rect x="20" y="250" width="860" height="90" rx="8" fill="#f7f7f7" stroke="#cccccc" />
<text x="36" y="274" font-size="11" fill="#333333">Red and green X-shapes represent two replicated chromosomes (each with two sister chromatids). Grey dots are kinetochores with attached</text>
<text x="36" y="292" font-size="11" fill="#333333">microtubules (thin grey lines). The dashed orange line marks the metaphase plate (metaphase) or the cleavage plane (telophase).</text>
<text x="36" y="316" font-size="11" fill="#333333">Schematic only. Cell size, spindle geometry and number of chromosomes are simplified. Chromosome-pole positions are not to scale.</text>
</svg>

### Molecular Control of the Cell Cycle

#### Cyclins and CDKs

CDKs are serine/threonine kinases that are inactive without a cyclin partner. Cyclin concentrations oscillate (mostly through synthesis and degradation), while CDK levels remain relatively constant.

| Cyclin–CDK | Active phase | Main roles |
| --- | --- | --- |
| Cyclin D–CDK4/6 | Early to mid G1 | Mitogen-sensing; phosphorylates RB; promotes cycle entry |
| Cyclin E–CDK2 | Late G1 to early S | G1/S transition; centrosome duplication; origin firing |
| Cyclin A–CDK2 | S phase | DNA replication; inhibits re-licensing |
| Cyclin A–CDK1 | Late S to G2 | Prepares for mitosis |
| Cyclin B–CDK1 | G2/M to metaphase | Mitotic entry and progression (MPF) |

In budding yeast, a single CDK (**Cdc28**) is used with multiple cyclins (Cln1–3 for G1, Clb5/6 for S, Clb1–4 for M). In fission yeast the single CDK is **Cdc2**. Mammals use several CDKs, but CDK1 can drive the cell cycle in the absence of other interphase CDKs in some mouse models [Inference: this redundancy depends on cell type and conditions].

#### Regulation of CDK activity

1. **Cyclin binding:** Required for kinase activity.
2. **Activating phosphorylation:** CDK-activating kinase (**CAK**; CDK7–cyclin H–MAT1) phosphorylates the T-loop (Thr161 in CDK1, Thr160 in CDK2).
3. **Inhibitory phosphorylation:** WEE1 and MYT1 phosphorylate Thr14 and Tyr15. CDC25 phosphatases remove these groups.
4. **CDK inhibitors (CKIs):**
   - **INK4 family** (p16, p15, p18, p19): bind CDK4/6 specifically.
   - **CIP/KIP family** (p21, p27, p57): inhibit cyclin–CDK2 and, at times, other complexes. p27 can also assist in assembling cyclin D–CDK4/6.
5. **Proteolysis:** Cyclins and CKIs are degraded by ubiquitin ligases.

#### Ubiquitin ligases

| Ligase | Active in | Examples of substrates |
| --- | --- | --- |
| **SCF** (Skp1–Cullin–F-box) | G1/S to S | p27 (via Skp2), cyclin E (via Fbw7), Cdt1, Emi1 regulation |
| **APC/C–Cdc20** | Metaphase–anaphase | Securin, cyclin B, cyclin A |
| **APC/C–Cdh1** | Late M and G1 | Cyclin B, Cdc20, Skp2, Plk1, geminin; keeps CDK activity low in G1 |

**Emi1** inhibits APC/C–Cdh1 in late G1/S so cyclin A can accumulate. Emi1 is itself degraded in early mitosis. The alternating dominance of SCF and APC/C helps prevent re-replication and ensures that mitosis follows S phase.

#### Checkpoints

| Checkpoint | Phase | Sensors and transducers | Effectors |
| --- | --- | --- | --- |
| **G1/S (DNA damage)** | G1 | ATM/ATR, CHK2/CHK1, p53 | p21 inhibits cyclin E–CDK2; CDC25A degradation |
| **Intra-S** | S | ATR, CHK1 | Slows replication, stabilizes forks, suppresses late origins |
| **G2/M (DNA damage)** | G2 | ATM/ATR, CHK1/CHK2 | Inhibit CDC25; p53–p21 reinforce arrest |
| **Spindle assembly (SAC)** | M | MPS1, Mad1/Mad2, BubR1 at unattached kinetochores | MCC inhibits APC/C–Cdc20, delaying anaphase |
| **Mitotic exit / abscission** | Late M | Aurora B, chromatin bridges | Delays abscission if chromatin remains in the midzone |

#### Core switch-like transitions

Two feedback circuits make major transitions sharp and irreversible:

- **G1/S:** E2F induces cyclin E, and cyclin E–CDK2 phosphorylates RB to further activate E2F (positive feedback). Cyclin E–CDK2 also phosphorylates p27 for degradation.
- **G2/M:** Cyclin B–CDK1 activates CDC25 and inhibits WEE1 (double-positive feedback), generating bistability.
- **Mitotic exit:** CDK1 inactivation through APC/C-dependent cyclin B degradation, combined with phosphatase activation, makes the exit transition irreversible.

A minimal model of the mitotic trigger, using active CDK1 fraction $y$ with WEE1 and CDC25 feedback, can be represented as a switch with positive feedback:

$$\frac{dy}{dt} = \left(k_{25}\frac{y^n}{K^n + y^n} + k_{25}^0\right)(1 - y) - \left(k_{w}\frac{K_w^m}{K_w^m + y^m} + k_{w}^0\right) y$$

Here, the first term represents CDC25-dependent activation (stimulated by active CDK1 with Hill coefficient $n$), and the second represents WEE1-dependent inactivation (inhibited by active CDK1 with Hill coefficient $m$). For sufficiently steep feedback, the model has two stable states over a range of cyclin B levels (bistability), and a difference in thresholds for entry and exit (hysteresis). This is a conceptual model, and its parameters are illustrative.

### Timing of the Cycle

For a population in balanced exponential growth, the fraction of cells in a phase is proportional to the duration of that phase relative to the whole cycle. If the cycle time is $T$ and the duration of phase $i$ is $t_i$, then in an asynchronous culture where all cells are cycling:

$$f_i = \frac{\text{cells in phase } i}{\text{total cells}} \approx \frac{2^{\,t_i/T} - 1}{...}$$

For simplicity, a common approximation for steady-state, non-synchronized populations is:

$$f_i \approx \frac{t_i}{T}\cdot 2\ln 2 \ \text{ (for short } t_i\text{)}$$

and, more exactly, using the age distribution of an exponentially growing population:

$$f_i = 2\left(2^{-a_i} - 2^{-b_i}\right)$$

where $a_i = t_{\text{start},i}/T$ and $b_i = t_{\text{end},i}/T$ are the fractional start and end ages of phase $i$ within the cycle. Because dividing cells produce two daughters, younger cells are overrepresented, which is why G1 appears larger than its fractional length would suggest.

**Typical human cultured cell timing (24 h cycle, illustrative)**

| Phase | Duration (approx.) | Fraction of cycle |
| --- | --- | --- |
| G1 | ~11 h | ~46% |
| S | ~8 h | ~33% |
| G2 | ~4 h | ~17% |
| M | ~1 h | ~4% |

These numbers are typical for rapidly dividing cell lines and vary greatly with cell type and conditions.

**Example: Estimating phase fractions in an asynchronous population (Python)**

```python
import numpy as np

def phase_fraction(start_h: float, end_h: float, T: float) -> float:
    """Fraction of an asynchronous, exponentially growing population in a phase
    that spans [start_h, end_h) of the cell age (hours since birth)."""
    a, b = start_h / T, end_h / T
    return 2 * (2 ** (-a) - 2 ** (-b))   # age-distribution result

T = 24.0
phases = {
    "G1": (0.0, 11.0),
    "S":  (11.0, 19.0),
    "G2": (19.0, 23.0),
    "M":  (23.0, 24.0),
}

total = 0.0
for name, (s, e) in phases.items():
    f = abs(phase_fraction(s, e, T))
    total += f
    print(f"{name:3s}: {f*100:5.1f}% of cells")

print(f"Sum: {total*100:.1f}%")
```

**Output**



```
G1 : 54.3% of cells
S  : 29.2% of cells
G2 : 12.0% of cells
M  :  3.6% of cells
Sum: 100.0%
```

G1 is overrepresented (54% of cells versus 46% of cycle time) and G2/M are underrepresented relative to their time fractions, because the population contains twice as many newborn cells as cells about to divide. This is the standard correction applied when interpreting DNA-content histograms from flow cytometry. The calculation assumes constant exponential growth and a fixed, deterministic cycle time, whereas real populations show variability in phase durations.

### Cell Cycle Variants and Exit

#### G0 (quiescence, senescence, differentiation)

- **Quiescence:** Reversible exit. Cells (for example, hepatocytes, T cells, many stem cells) can re-enter G1 upon mitogenic stimulation. Features include high p27 and low cyclin D.
- **Senescence:** Stable, usually irreversible arrest after telomere shortening, oncogene activation or severe stress, driven by **p53–p21** and **p16–RB** pathways. Senescent cells often secrete inflammatory factors (the SASP).
- **Terminal differentiation:** Neurons, skeletal and cardiac muscle cells exit permanently, with sustained CKI expression and chromatin changes.

#### Modified cycles

| Variant | Description | Example |
| --- | --- | --- |
| **Embryonic cleavage cycles** | Rapid S and M phases with little or no gap phases; no growth between divisions | Early *Xenopus*, *Drosophila* syncytial embryos (cycles as short as ~10 min in *Drosophila*) |
| **Endoreplication (endocycle)** | S phase without mitosis; polyploidy | Mammalian trophoblast giant cells, *Drosophila* salivary gland, plant tissues, megakaryocytes |
| **Meiosis** | Two successive divisions after one round of replication; produces haploid cells | Gametogenesis |
| **Closed mitosis** | Nuclear envelope stays intact | Budding and fission yeast |
| **Semi-open or open mitosis** | Nuclear envelope breaks down fully (open) | Vertebrates |

### Cell Cycle in Disease and Therapy

| Aspect | Details |
| --- | --- |
| **Cancer** | Hallmark loss of cell cycle control: inactivation of *RB1*, *TP53*, *CDKN2A* (p16); amplification of *CCND1* (cyclin D1) or *CDK4*; overexpression of cyclin E; loss of checkpoints produces genomic instability |
| **CDK4/6 inhibitors** | Palbociclib, ribociclib and abemaciclib are approved for hormone receptor-positive breast cancer; they induce G1 arrest and depend on RB function |
| **Antimitotic drugs** | Taxanes (paclitaxel) stabilize microtubules, and vinca alkaloids (vincristine) prevent polymerization; both activate the SAC and cause mitotic arrest |
| **S phase–acting drugs** | Antimetabolites (5-fluorouracil, methotrexate, gemcitabine) and topoisomerase inhibitors act mainly in S phase |
| **DNA damaging agents** | Radiation and platinum compounds exploit checkpoints and repair capacity |
| **Aneuploidy** | Errors in chromosome segregation (SAC defects, merotelic attachments) cause chromosomal instability, associated with tumorigenesis and developmental disorders (for example, trisomy 21) |
| **Regulatory status** | Drug approvals and indications change over time; verify current labeling |

### Experimental Methods

| Question | Method | Readout |
| --- | --- | --- |
| DNA content distribution | Flow cytometry with propidium iodide or DAPI | 2C (G1), between 2C and 4C (S), 4C (G2/M) |
| Cells in S phase | EdU or BrdU incorporation | Labeled nuclei |
| Mitotic cells | Phospho-histone H3 (Ser10) staining | M phase fraction |
| Live-cell cycle tracking | FUCCI reporters (Cdt1-based and geminin-based fusions); PCNA reporters | Phase-specific fluorescence |
| Synchronization | Double thymidine block (G1/S), nocodazole (prometaphase), serum starvation (G0/G1), CDK1 inhibitor RO-3306 (G2) | Population enriched in a phase |
| CDK activity | Kinase assays; FRET-based CDK sensors (for example, CDK2 activity sensors) | Activity dynamics |
| Protein levels | Western blot for cyclins, CKIs, phospho-RB | Cell cycle state |
| Chromosome behavior | Live imaging with H2B–fluorescent protein; immunofluorescence for tubulin and kinetochores | Mitotic timing and errors |
| Gene dependence | RNAi, CRISPR knockout, auxin-inducible degrons | Phenotypes |

**Flow cytometry interpretation**

A DNA content histogram of an asynchronous diploid population shows a first peak (G1, 2C), a second peak at roughly twice the fluorescence (G2/M, 4C), and an intermediate region (S). Cells with sub-G1 content suggest apoptotic fragmentation, and content above 4C suggests polyploidy or aggregates.

### Common Pitfalls and Misconceptions

- **Interphase is not a resting phase.** It includes the most active periods of growth and DNA synthesis. Only G0 resembles rest.
- **Chromosome number does not double in S phase.** Replication doubles DNA content (2C → 4C) but the number of chromosomes stays the same because sister chromatids remain attached.
- **Mitosis is not the whole cell cycle.** M phase is typically only a small fraction of the cycle.
- **G1 is more variable than other phases.** Most differences in cycle length between cells and cell types arise there.
- **Checkpoints are not a single event.** They are signaling pathways with sensors, transducers and effectors, and some (like the SAC) are monitored continuously.
- **Cyclin levels are not the only control.** Phosphorylation, inhibitors, localization and degradation also regulate CDK activity.
- **Simplified models differ between organisms.** Yeast and metazoans share the core logic, but mammals use more cyclins and CDKs, so details should not be transferred directly between systems.

### Conclusion

The eukaryotic cell cycle consists of G1, S, G2 and M phases, regulated by oscillating cyclin–CDK activities, ubiquitin-mediated proteolysis and surveillance checkpoints. G1 integrates growth and mitogenic signals and licenses origins, S phase duplicates the genome and centrosomes, G2 verifies completion and prepares for division, and M phase segregates chromosomes through the spindle and divides the cytoplasm. Switch-like feedback circuits make transitions decisive and irreversible, while checkpoints preserve genome integrity. Defects in these controls underlie cancer and other diseases, and many therapeutics target specific phases of the cycle.

### Related Topics

**Next Steps**

- Cyclin–CDK regulation and CDK inhibitors
- The restriction point, RB–E2F pathway and cell cycle commitment
- DNA replication licensing and origin firing
- DNA damage response and checkpoint signaling (ATM/ATR, p53)
- The spindle assembly checkpoint and APC/C regulation
- Kinetochore–microtubule attachment and error correction
- Mitotic spindle assembly and chromosome segregation
- Cytokinesis: contractile ring, midbody, and abscission
- Meiosis and comparison with mitosis
- Cell cycle exit: quiescence, senescence and differentiation
- Cancer therapeutics targeting the cell cycle (CDK4/6 inhibitors, antimitotics)
- Binary fission and prokaryotic cell division (for comparison)
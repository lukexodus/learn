## Stages of Mitosis


### Overview

**Mitosis** is the process by which a eukaryotic cell divides its duplicated nuclear genome into two identical sets, so that each daughter nucleus receives one complete copy of every chromosome. It is part of the **M phase** of the cell cycle and is usually followed immediately by **cytokinesis**, the division of the cytoplasm. Before mitosis begins, DNA has been replicated in S phase, so each chromosome consists of two **sister chromatids** held together by **cohesin** and joined at the **centromere**.

Mitosis is traditionally divided into **prophase, prometaphase, metaphase, anaphase, and telophase**. These stages are morphological landmarks along a continuous process. The transitions between them are controlled by a small number of biochemical switches: activation of **cyclin B–CDK1**, completion of kinetochore–microtubule attachment (the **spindle assembly checkpoint**), activation of **APC/C–Cdc20**, and inactivation of CDK1 with phosphatase activation.

**Key Points**

- Mitosis produces **two genetically identical nuclei** from one parent nucleus (barring mutation). The chromosome number is unchanged: a diploid cell with $2n$ chromosomes yields two diploid daughters.
- **Five stages** in order: prophase → prometaphase → metaphase → anaphase → telophase. Cytokinesis begins during late anaphase and completes after telophase.
- **Prophase:** chromosome condensation, centrosome separation, early spindle formation.
- **Prometaphase:** nuclear envelope breakdown (in open mitosis), kinetochore capture, error correction.
- **Metaphase:** chromosomes bi-oriented and aligned at the metaphase plate; the spindle assembly checkpoint is satisfied.
- **Anaphase:** separase cleaves cohesin; sister chromatids move to opposite poles (anaphase A) and the poles separate (anaphase B).
- **Telophase:** chromosomes decondense, nuclear envelopes reform, and the spindle disassembles.
- Whole mitosis takes about 30 to 90 minutes in typical cultured mammalian cells, though timing varies by cell type and conditions.

### Pre-Mitotic Context

| Feature | State entering mitosis |
| --- | --- |
| DNA content | 4C (replicated), diploid cell |
| Chromosome structure | Each chromosome is two sister chromatids held by cohesin |
| Centrosomes | Duplicated (two centrosomes, each with a mother and daughter centriole pair) |
| Kinase state | Cyclin B–CDK1 activation switch is triggered at the G2/M transition |
| Checkpoints satisfied | G2/M DNA damage checkpoint passed; replication complete |

Entry into mitosis is triggered by the switch-like activation of **cyclin B–CDK1**. CDC25 phosphatases remove the inhibitory phosphates that WEE1 and MYT1 place on CDK1, and active CDK1 reinforces itself by activating CDC25 and inhibiting WEE1 (a double-positive feedback loop).

### Overview Diagram

```mermaid
flowchart TD
    G2["G2: cyclin B-CDK1 accumulates, then switches on"] --> P["Prophase: chromosomes condense; centrosomes separate"]
    P --> PM["Prometaphase: nuclear envelope breakdown; kinetochore capture; error correction"]
    PM --> M["Metaphase: bi-orientation; chromosomes align; SAC satisfied"]
    M --> A["Anaphase: APC/C-Cdc20 activates; securin and cyclin B degraded; separase cleaves cohesin"]
    A --> T["Telophase: chromosomes decondense; nuclear envelope reforms; spindle disassembles"]
    T --> C["Cytokinesis: contractile ring and abscission"]
    C --> G1["Two daughter cells in G1"]
    PM -. "unattached kinetochores" .-> SAC["Spindle assembly checkpoint: MCC inhibits APC/C-Cdc20"]
    SAC -. "all kinetochores attached" .-> M
```

### Stage-by-Stage Description

#### Prophase

**Main events**

1. **Chromosome condensation.** Condensin II (from early prophase) and later condensin I compact chromatin into discrete, individualized chromosomes. Histone H3 is phosphorylated on Ser10 by Aurora B, a widely used marker of mitotic chromatin. Each chromosome is visible as two sister chromatids joined at the centromere.
2. **Cohesin removal from arms.** In vertebrates, the **prophase pathway** (PLK1 phosphorylation and the release factor WAPL) removes most cohesin from chromosome arms. Centromeric cohesin is protected by **shugoshin (SGO1)–PP2A**, so sisters stay joined at the centromere.
3. **Centrosome maturation and separation.** Centrosomes recruit additional pericentriolar material (for example, pericentrin, γ-tubulin ring complexes) under control of PLK1 and Aurora A, increasing microtubule nucleation. Motor proteins, mainly **kinesin-5 (Eg5/KIF11)**, push the centrosomes apart along the nuclear envelope.
4. **Interphase microtubule network disassembles.** Microtubule dynamics increase sharply (shorter, more dynamic microtubules).
5. **Nucleolar disassembly and transcription shutdown.** Ribosomal RNA synthesis ceases, and most transcription stops.
6. **Golgi and ER reorganization.** The Golgi fragments, and the ER reorganizes.

**Cytology:** The nucleus is still bounded by an intact nuclear envelope, and condensing chromosomes appear as thin threads.

#### Prometaphase

**Main events**

1. **Nuclear envelope breakdown (NEBD)** in open mitosis. CDK1, PLK1 and other kinases phosphorylate nucleoporins and lamins, and lamina and pore complexes disassemble. Microtubules gain access to the chromosomes. In closed mitosis (yeasts, many protists) the envelope persists and the spindle forms inside the nucleus.
2. **Kinetochore assembly and capture.** Kinetochores are protein structures built on centromeric chromatin containing the histone variant **CENP-A**. The inner kinetochore is the constitutive centromere-associated network (CCAN), and the outer kinetochore includes the **KMN network** (KNL1, Mis12 complex, Ndc80 complex), which binds microtubules. Dynamic microtubules explore the cytoplasm in a **search-and-capture** process. Additional mechanisms include the RanGTP gradient, which promotes microtubule nucleation near chromosomes, and augmin-dependent branching nucleation.
3. **Lateral-to-end-on conversion.** Initial attachments are often lateral, along the microtubule side, and chromosomes are transported toward the poles by dynein and then toward the equator by **CENP-E** (a kinesin). These attachments are converted to stable **end-on attachments** coupled to depolymerizing plus ends.
4. **Error correction.** The chromosomal passenger complex (**Aurora B, INCENP, Survivin, Borealin**) senses a lack of tension and phosphorylates outer kinetochore substrates (for example, NDC80), reducing microtubule affinity and destabilizing incorrect attachments. Correct, tension-bearing attachments are stabilized because Aurora B substrates move beyond its reach.

| Attachment type | Description | Outcome |
| --- | --- | --- |
| **Amphitelic** | Sister kinetochores attach to opposite poles | Correct; stabilized by tension |
| **Syntelic** | Both sister kinetochores attach to the same pole | Corrected by Aurora B |
| **Merotelic** | One kinetochore attaches to both poles | Often not corrected by the SAC; can cause lagging chromosomes and aneuploidy |
| **Monotelic** | Only one sister kinetochore attached | Normal intermediate; SAC remains active |

5. **Spindle assembly checkpoint (SAC) activation.** Unattached kinetochores recruit MPS1, KNL1-bound BUB1/BUB3, and the Mad1–Mad2 complex, catalyzing production of the **mitotic checkpoint complex (MCC)** (Mad2, BubR1, Bub3, Cdc20). The MCC inhibits **APC/C–Cdc20**.

**Cytology:** The nuclear region is no longer bounded by an envelope, and chromosomes move rapidly and erratically toward the center of the forming spindle.

#### Metaphase

**Main events**

1. **Chromosome congression and alignment.** All chromosomes bi-orient and align at the **metaphase plate**, an imaginary plane equidistant from the spindle poles. Chromosomes oscillate around the plate through alternating polymerization and depolymerization of kinetochore microtubules (**directional instability**). Tension across sister kinetochores stabilizes attachments.
2. **Spindle structure.** The metaphase spindle is a bipolar, steady-state array. It contains three main types of microtubules:

| Microtubule class | Origin and target | Function |
| --- | --- | --- |
| **Kinetochore (K-fibers)** | Pole to kinetochore | Chromosome attachment and movement |
| **Interpolar (overlap)** | Pole to overlap zone with opposite-pole microtubules | Spindle stability and pole separation (kinesin-5, PRC1) |
| **Astral** | Pole to cell cortex | Spindle positioning and orientation (dynein) |

The spindle maintains a **poleward flux**: tubulin subunits are added at plus ends near kinetochores and removed at minus ends near poles, so microtubules treadmill toward the poles even when the spindle length is constant.

3. **SAC satisfaction.** When the last kinetochore attaches and comes under tension, MCC production stops, existing MCC is disassembled (involving TRIP13 and p31comet), and APC/C–Cdc20 is released from inhibition.

**Cytology:** A band of aligned chromosomes in the cell center, with a visible bipolar spindle. Metaphase is the stage most commonly used for karyotyping because chromosomes are maximally condensed and well separated.

#### Anaphase

**Main events**

1. **APC/C–Cdc20 activation.** The active APC/C ubiquitinates **securin** and **cyclin B**, targeting them for proteasomal degradation.
2. **Separase activation.** Securin degradation frees **separase**, a cysteine protease that cleaves the **Scc1/RAD21** subunit of cohesin, releasing all remaining cohesion. Declining cyclin B–CDK1 activity (cyclin B degradation) also helps separase activity and the mitotic exit program.
3. **Sister chromatid separation.** Sisters, now each an independent chromosome, move to opposite poles in a synchronous, near-simultaneous wave.

| Sub-stage | Mechanism | Result |
| --- | --- | --- |
| **Anaphase A** | Kinetochore microtubule depolymerization (mainly at kinetochores, plus poleward flux), with motor contributions | Chromosomes move toward the poles, typically at about 1 µm/min in many animal cells |
| **Anaphase B** | Sliding of interpolar microtubules apart (kinesin-5 pushing), polymerization at plus ends, and pulling forces on astral microtubules (dynein) | Poles move farther apart; spindle elongates |

4. **Central spindle formation.** Antiparallel interpolar microtubules are bundled by **PRC1**, and **centralspindlin** (MKLP1/KIF23 with MgcRacGAP/CYK-4) accumulates at the spindle midzone. Aurora B relocates from centromeres to the central spindle.
5. **Phosphatase activation.** Falling CDK1 activity allows phosphatases (PP1, PP2A–B55; **Cdc14** in budding yeast) to dephosphorylate CDK substrates, which drives the transition to mitotic exit.
6. **Cytokinesis initiation.** In animal cells, centralspindlin recruits the RhoA GEF **Ect2**, so active RhoA forms a zone at the equatorial cortex and starts to assemble the contractile ring.

**Cytology:** Two sets of chromosomes, V-shaped (centromere leading), moving to opposite poles. The cell elongates.

#### Telophase

**Main events**

1. **Chromosome arrival and decondensation.** Chromosomes reach the poles, and condensin and histone modifications are reversed (H3S10 dephosphorylated). Chromosomes unfold.
2. **Nuclear envelope reassembly.** Membrane vesicles and ER tubules are recruited to chromatin surfaces, aided by **BAF** (barrier-to-autointegration factor), and then nuclear pore complexes and lamins reassemble. Nuclear import resumes, and the nucleus expands.
3. **Spindle disassembly.** Kinetochore and astral microtubules depolymerize. The midzone microtubules persist as the **midbody**.
4. **Nucleolus reappears.** rRNA transcription restarts, and nucleoli form around nucleolar organizing regions.
5. **Transcription resumes.** Interphase chromatin organization (topologically associating domains, compartments) is re-established in early G1.

**Cytology:** Two reforming nuclei at opposite ends of an elongated cell, with a cleavage furrow.

### Cytokinesis

Cytokinesis is distinct from mitosis but coordinated with it.

| Organism | Mechanism |
| --- | --- |
| **Animal cells** | A contractile ring of **actin filaments and non-muscle myosin II** assembles at the equatorial cortex under RhoA control. Furrowing constricts the ring, leaving a **midbody** between daughters. **Abscission** cuts the intercellular bridge, using **ESCRT-III** proteins, and is delayed by Aurora B signaling if chromatin remains in the midzone (the abscission checkpoint). |
| **Plant cells** | A **phragmoplast** (microtubules and actin) directs vesicle delivery to build a **cell plate** that expands outward and fuses with the parental wall. |
| **Budding yeast** | Septins and an actomyosin ring form at the bud neck, followed by septum formation. |
| **Fission yeast** | A medial contractile ring forms, followed by septum synthesis. |

**Spindle orientation** determines the division plane and can produce asymmetric divisions in stem cells and developing tissues, based on cortical polarity and astral microtubule pulling forces (for example, the NuMA–LGN–Gαi complex and dynein).

### Stages Summary Table

| Stage | Nuclear envelope | Chromosomes | Spindle | Key regulators |
| --- | --- | --- | --- | --- |
| **Prophase** | Intact | Condensing; sister chromatids visible | Forming; centrosomes separating | CDK1, PLK1, Aurora A, condensins, Eg5 |
| **Prometaphase** | Breaks down (open mitosis) | Captured by microtubules; moving | Bipolar spindle building | CDK1, PLK1, Aurora B, MPS1, NDC80, CENP-E |
| **Metaphase** | Absent | Aligned at plate; bi-oriented | Mature bipolar spindle | SAC (Mad2, BubR1), Aurora B, tension |
| **Anaphase** | Absent | Sister chromatids separating | Elongating (A and B) | APC/C–Cdc20, securin, separase, PRC1 |
| **Telophase** | Reforming | Decondensing | Disassembling; midzone persists | PP1, PP2A, Cdc14 (yeast), BAF |
| **Cytokinesis** | Reformed | Decondensed | Midbody | RhoA, Ect2, centralspindlin, ESCRT-III |

### Stage Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="900" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Stages of Mitosis in an Animal Cell (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" />
<text x="450" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Stages of Mitosis in an Animal Cell (svg_diagram)</text>

<text x="80" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Prophase</text>

<circle cx="80" cy="120" r="58" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="80" cy="120" r="38" fill="`#f6fbff`" stroke="`#6a86b5`" stroke-width="1.5" />

<line x1="66" y1="108" x2="82" y2="126" stroke="`#b03030`" stroke-width="3" />

<line x1="82" y1="108" x2="66" y2="126" stroke="`#b03030`" stroke-width="3" />

<line x1="84" y1="118" x2="98" y2="134" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="98" y1="118" x2="84" y2="134" stroke="`#2a6a2a`" stroke-width="3" />

<circle cx="40" cy="82" r="4" fill="`#c77b2a`" />

<circle cx="120" cy="82" r="4" fill="`#c77b2a`" />

<text x="80" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Chromosomes condense</text>

<text x="80" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Envelope intact</text>

<text x="245" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Prometaphase</text>

<circle cx="245" cy="120" r="58" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="200" cy="120" r="4" fill="`#c77b2a`" />

<circle cx="290" cy="120" r="4" fill="`#c77b2a`" />

<line x1="200" y1="120" x2="238" y2="108" stroke="`#999999`" stroke-width="1" />

<line x1="200" y1="120" x2="250" y2="132" stroke="`#999999`" stroke-width="1" />

<line x1="290" y1="120" x2="252" y2="108" stroke="`#999999`" stroke-width="1" />

<line x1="290" y1="120" x2="240" y2="132" stroke="`#999999`" stroke-width="1" />

<line x1="234" y1="100" x2="248" y2="116" stroke="`#b03030`" stroke-width="3" />

<line x1="248" y1="100" x2="234" y2="116" stroke="`#b03030`" stroke-width="3" />

<line x1="240" y1="124" x2="254" y2="140" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="254" y1="124" x2="240" y2="140" stroke="`#2a6a2a`" stroke-width="3" />

<text x="245" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Envelope breakdown</text>

<text x="245" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Kinetochores captured</text>

<text x="410" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Metaphase</text>

<circle cx="410" cy="120" r="58" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="366" cy="120" r="4" fill="`#c77b2a`" />

<circle cx="454" cy="120" r="4" fill="`#c77b2a`" />

<line x1="366" y1="120" x2="410" y2="102" stroke="`#999999`" stroke-width="1" />

<line x1="366" y1="120" x2="410" y2="138" stroke="`#999999`" stroke-width="1" />

<line x1="454" y1="120" x2="410" y2="102" stroke="`#999999`" stroke-width="1" />

<line x1="454" y1="120" x2="410" y2="138" stroke="`#999999`" stroke-width="1" />

<line x1="404" y1="94" x2="416" y2="108" stroke="`#b03030`" stroke-width="3" />

<line x1="416" y1="94" x2="404" y2="108" stroke="`#b03030`" stroke-width="3" />

<line x1="404" y1="132" x2="416" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="416" y1="132" x2="404" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="410" y1="72" x2="410" y2="168" stroke="`#c77b2a`" stroke-width="1" stroke-dasharray="3,3" />

<text x="410" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Chromosomes at plate</text>

<text x="410" y="212" text-anchor="middle" font-size="10" fill="`#444444`">SAC satisfied</text>

<text x="575" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Anaphase</text>

<ellipse cx="575" cy="120" rx="68" ry="55" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<circle cx="522" cy="120" r="4" fill="`#c77b2a`" />

<circle cx="628" cy="120" r="4" fill="`#c77b2a`" />

<line x1="522" y1="120" x2="548" y2="104" stroke="`#999999`" stroke-width="1" />

<line x1="522" y1="120" x2="548" y2="136" stroke="`#999999`" stroke-width="1" />

<line x1="628" y1="120" x2="602" y2="104" stroke="`#999999`" stroke-width="1" />

<line x1="628" y1="120" x2="602" y2="136" stroke="`#999999`" stroke-width="1" />

<line x1="546" y1="94" x2="558" y2="108" stroke="`#b03030`" stroke-width="3" />

<line x1="558" y1="94" x2="546" y2="108" stroke="`#b03030`" stroke-width="3" />

<line x1="592" y1="94" x2="604" y2="108" stroke="`#b03030`" stroke-width="3" />

<line x1="604" y1="94" x2="592" y2="108" stroke="`#b03030`" stroke-width="3" />

<line x1="546" y1="132" x2="558" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="558" y1="132" x2="546" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="592" y1="132" x2="604" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<line x1="604" y1="132" x2="592" y2="146" stroke="`#2a6a2a`" stroke-width="3" />

<text x="575" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Cohesin cleaved</text>

<text x="575" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Chromatids to poles</text>

<text x="770" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">Telophase + Cytokinesis</text>

<path d="M 700 120 C 700 82, 724 68, 770 80 C 816 68, 840 82, 840 120 C 840 158, 816 172, 770 160 C 724 172, 700 158, 700 120 Z" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="728" cy="120" rx="16" ry="24" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<ellipse cx="812" cy="120" rx="16" ry="24" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<line x1="770" y1="80" x2="770" y2="160" stroke="`#c77b2a`" stroke-width="2" stroke-dasharray="4,2" />

<text x="770" y="198" text-anchor="middle" font-size="10" fill="`#444444`">Nuclei reform</text>

<text x="770" y="212" text-anchor="middle" font-size="10" fill="`#444444`">Contractile ring constricts</text>

<line x1="140" y1="120" x2="182" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#s1)" />
<line x1="305" y1="120" x2="345" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#s1)" />
<line x1="470" y1="120" x2="502" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#s1)" />
<line x1="645" y1="120" x2="696" y2="120" stroke="#333333" stroke-width="1.6" marker-end="url(#s1)" />
<rect x="20" y="250" width="860" height="130" rx="8" fill="#f7f7f7" stroke="#cccccc" />
<text x="36" y="274" font-size="11" fill="#333333">Red and green X-shapes: two replicated chromosomes (each two sister chromatids). Orange dots: centrosomes or spindle poles.</text>
<text x="36" y="294" font-size="11" fill="#333333">Grey dots mark kinetochore positions on the chromosomes with attached microtubules (thin grey lines). Dashed orange line: metaphase plate</text>
<text x="36" y="312" font-size="11" fill="#333333">(metaphase) or cleavage plane (late anaphase and telophase).</text>
<text x="36" y="338" font-size="11" fill="#555555">Schematic only. Spindle geometry, chromosome number, kinetochore positions and cell proportions are simplified and not to scale.</text>
<text x="36" y="356" font-size="11" fill="#555555">The animal-cell pattern shown here differs in detail from plant cells (no centrosomes, phragmoplast) and from yeasts (closed mitosis).</text>
</svg>

### Molecular Control of Stage Transitions

#### Prophase → prometaphase

NEBD is triggered by CDK1 and PLK1 phosphorylation of lamins and nucleoporins. In addition, microtubule-driven tearing forces (dynein-dependent pulling on the nuclear envelope) help rupture the envelope in many cells.

#### Prometaphase → metaphase: the spindle assembly checkpoint

The SAC converts a local signal (an unattached kinetochore) into a global anaphase block.

1. MPS1 phosphorylates KNL1 at MELT motifs, recruiting BUB3–BUB1.
2. BUB1 and MPS1 help recruit Mad1–Mad2. The Mad1–Mad2 complex catalyzes conversion of open Mad2 (O-Mad2) into closed Mad2 (C-Mad2).
3. C-Mad2 binds Cdc20 and assembles with BubR1–Bub3 into the **MCC**, which inhibits APC/C–Cdc20.
4. Attachment and tension stop production of MCC, and TRIP13 with p31comet disassembles existing MCC.

A single unattached kinetochore is sufficient to delay anaphase, which makes the checkpoint a sensitive, though not perfect, safeguard. The checkpoint can weaken when many kinetochores are only partially attached, and merotelic attachments do not trigger it effectively.

#### Metaphase → anaphase: the irreversible commitment

Once the SAC is silenced, APC/C–Cdc20 degrades securin and cyclin B. Because securin degradation activates separase in an abrupt, switch-like manner, all chromosomes separate nearly synchronously. Separase is itself regulated by securin binding and by inhibitory phosphorylation by cyclin B–CDK1, so cyclin B degradation provides a second input.

#### Mitotic exit

Declining CDK1 activity, together with phosphatase activation, reverses mitotic phosphorylations in an ordered sequence. Substrates are dephosphorylated with different kinetics, so events like spindle midzone formation, nuclear envelope reassembly and cytokinesis occur in a defined order. APC/C–Cdh1 takes over from APC/C–Cdc20 and keeps CDK activity low in G1.

A minimal sketch of anaphase switch behavior uses active separase fraction $s$ driven by free (unbound) securin level $u$:

$$\frac{ds}{dt} = k_a\,(1 - s)\,\frac{K^n}{K^n + u^n} - k_d\, s$$

For steep dependence on securin ($n$ large) and rapid securin degradation after the SAC is silenced, $s$ rises sharply, which captures the near-simultaneous separation of all chromosomes. This is a conceptual illustration, and its parameters are not fitted to data.

### Quantitative Aspects

#### Chromosome and DNA counts through mitosis

For a diploid cell with $2n$ chromosomes and DNA content $2C$ in G1:

| Stage | Chromosomes (counted by centromeres) | Chromatids | DNA content |
| --- | --- | --- | --- |
| G1 | $2n$ | $2n$ (single) | $2C$ |
| After S, G2, prophase, metaphase | $2n$ | $4n$ (paired as sisters) | $4C$ |
| Anaphase (after separation) | $4n$ (counted by centromeres) | $4n$ (independent chromosomes) | $4C$ in the cell |
| Each daughter after cytokinesis | $2n$ | $2n$ | $2C$ |

Anaphase temporarily doubles the number of chromosomes counted by centromeres, because each sister chromatid becomes an independent chromosome. For a human cell, this is 46 chromosomes (92 chromatids) before anaphase and 92 chromosomes after separation, which then distribute as 46 per daughter.

#### Segregation fidelity

If the per-chromosome probability of missegregation per division is $p$, then for $N$ chromosomes the probability that a cell divides with no segregation error is:

$$P_{\text{correct}} = (1 - p)^{N}$$

For humans, $N = 46$. If $p = 10^{-3}$, then $P_{\text{correct}} \approx 0.955$, so about 4.5% of divisions would carry an error. Actual error rates in normal somatic cells are generally much lower, on the order of 1 in $10^3$ to $10^2$ cells with a whole-chromosome gain or loss per division in some measurements, and are higher in cancer cells and in oocyte meiosis [Inference: rates vary widely with cell type, measurement method and genetic background].

**Example: Tracking chromosome and chromatid counts and error probability (Python)**

```python
def mitosis_counts(diploid_n: int):
    """Chromosome / chromatid / DNA content (relative C) through mitosis
    for a diploid cell with 2n = diploid_n chromosomes."""
    return [
        ("G1",                  diploid_n,       diploid_n,       2),
        ("G2 / Prophase",       diploid_n,       2 * diploid_n,   4),
        ("Metaphase",           diploid_n,       2 * diploid_n,   4),
        ("Anaphase (separated)", 2 * diploid_n,  2 * diploid_n,   4),
        ("Each daughter cell",  diploid_n,       diploid_n,       2),
    ]

def p_error_free(p_per_chromosome: float, n_chromosomes: int) -> float:
    """Probability of a division with no whole-chromosome missegregation."""
    return (1.0 - p_per_chromosome) ** n_chromosomes

N = 46  # human diploid chromosome number
print(f"{'Stage':<24}{'Chromosomes':>12}{'Chromatids':>12}{'DNA (C)':>9}")
for stage, chrs, chromatids, dna in mitosis_counts(N):
    print(f"{stage:<24}{chrs:>12}{chromatids:>12}{dna:>9}")

print()
for p in (1e-4, 1e-3, 1e-2):
    print(f"p = {p:.0e}: P(error-free division) = {p_error_free(p, N):.3f}")
```

**Output**



```
Stage                    Chromosomes  Chromatids  DNA (C)
G1                                46          46        2
G2 / Prophase                     46          92        4
Metaphase                         46          92        4
Anaphase (separated)              92          92        4
Each daughter cell                46          46        2

p = 1e-04: P(error-free division) = 0.995
p = 1e-03: P(error-free division) = 0.955
p = 1e-02: P(error-free division) = 0.629
```

Here "Chromatids" in G1 counts one DNA molecule per chromosome, and "Chromosomes" counts centromeres. The error-probability model assumes independent, equal per-chromosome error rates, which is a simplification, since long chromosomes, certain attachments and lagging chromosomes carry different risks.

### Variants and Related Processes

| Variant | Description |
| --- | --- |
| **Open mitosis** | Nuclear envelope fully breaks down (vertebrates, many animals) |
| **Closed mitosis** | Envelope persists; spindle forms in the nucleus (budding and fission yeast; many protists) |
| **Semi-open mitosis** | Partial breakdown (for example, *Aspergillus*; some fungi and protists) [Inference: classification varies by author] |
| **Plant mitosis** | No centrosomes; spindle poles are organized by other microtubule-organizing mechanisms; preprophase band predicts the division plane; phragmoplast-based cytokinesis |
| **Syncytial mitosis** | Nuclear divisions without cytokinesis (early *Drosophila* embryo) |
| **Endomitosis / endoreplication** | DNA replication without full mitosis, producing polyploid cells |
| **Meiosis** | Two successive divisions after one round of replication; homologs pair and recombine; yields haploid products |
| **Asymmetric division** | Unequal partitioning of cell fate determinants or size, set by spindle position and cortical polarity |

### Mitosis Versus Meiosis (Brief Comparison)

| Feature | Mitosis | Meiosis |
| --- | --- | --- |
| Purpose | Growth, repair, asexual reproduction | Gamete or spore formation |
| Number of divisions | One | Two |
| Daughter cells | Two, diploid, genetically identical | Four, haploid, genetically distinct |
| Homolog pairing | No | Yes (synapsis and crossing over in prophase I) |
| Sister chromatid separation | Anaphase | Anaphase II (not anaphase I) |
| Kinetochore orientation | Sister kinetochores attach to opposite poles | Anaphase I: sister kinetochores co-orient (monopolar attachment) |

### Experimental Methods

| Question | Method | Readout |
| --- | --- | --- |
| Identify mitotic stage | DAPI/Hoechst staining with tubulin immunofluorescence | Chromosome shape, spindle morphology |
| Mitotic index | Phospho-histone H3 (Ser10) immunostaining; flow cytometry | Fraction of cells in M phase |
| Live imaging of mitosis | Time-lapse with H2B–fluorescent protein and tubulin or SiR-tubulin dyes | Duration of prometaphase to anaphase onset |
| Tracking cell cycle phases | FUCCI reporters | Phase-specific fluorescence |
| Synchronization | Double thymidine block and release; nocodazole or STLC (Eg5 inhibitor) arrest; RO-3306 (CDK1 inhibitor) for G2 | Enriched mitotic populations |
| Mitotic arrest and chromosome spreads | Colcemid/colchicine arrest, hypotonic swelling, fixation | Karyotypes and metaphase counts |
| Kinetochore attachment state | Immunostaining for BubR1, Mad2 (unattached), Aurora B phospho-substrates, cold-stable microtubule assay | Attachment status |
| SAC function | Nocodazole challenge with live imaging | Time in mitosis; mitotic slippage |
| Function of specific proteins | RNAi, CRISPR, auxin-inducible degrons, small-molecule inhibitors (for example, Aurora B, PLK1, MPS1 inhibitors) | Specific mitotic defects |
| Cytokinesis | Fluorescent actin/myosin, midbody markers, live imaging | Furrow ingression and abscission timing |

**Common phenotypes**

- **Mad2 or BubR1 loss:** shortened mitosis, premature anaphase, chromosome missegregation.
- **Eg5 inhibition:** monopolar spindles ("monoasters"), prometaphase arrest.
- **Aurora B inhibition:** incorrect attachments persist, cytokinesis failure, polyploidy.
- **Separase or cohesin dysfunction:** lagging chromosomes, anaphase bridges.
- **Cytokinesis failure:** binucleate cells.

### Disease and Pharmacology

| Topic | Details |
| --- | --- |
| **Aneuploidy** | Gain or loss of whole chromosomes after missegregation. Constitutional aneuploidy (for example, trisomy 21) usually arises from meiotic errors, whereas mitotic errors produce mosaic and somatic aneuploidy |
| **Chromosomal instability (CIN)** | Persistent chromosome missegregation in cancer; associated with merotelic attachments, SAC weakness, extra centrosomes, and cohesion defects |
| **Micronuclei** | Lagging chromosomes can form micronuclei with fragile envelopes, which can lead to DNA damage and chromothripsis |
| **Microtubule poisons** | Taxanes (paclitaxel, docetaxel) stabilize microtubules, and vinca alkaloids (vincristine, vinblastine) inhibit polymerization; both disrupt spindle dynamics and cause prolonged mitotic arrest |
| **Mitotic kinase inhibitors** | Aurora A/B, PLK1 and CDK1 inhibitors have been studied in oncology; clinical use varies |
| **Colchicine** | Inhibits microtubule polymerization; used experimentally for metaphase arrest and clinically for gout |
| **Mitotic slippage** | Cells in prolonged arrest can exit mitosis without proper division by gradual cyclin B degradation, giving tetraploid cells; relevant to drug response |
| **Microcephaly** | Mutations in centrosome and spindle genes (for example, *ASPM*, *CDK5RAP2*, *CENPJ*) impair neural progenitor divisions |

Drug use, approvals and risks change over time, so verify current guidance for any specific agent.

### Common Pitfalls and Misconceptions

- **Stages are not discrete steps.** They are a continuous process divided by convention. Different chromosomes within one cell can be in different "stages" during prometaphase.
- **Prometaphase is often omitted in simplified textbooks.** Older "four-stage" descriptions fold it into prophase or metaphase.
- **Chromosome number does not double in S phase.** DNA content doubles, but chromosome count stays the same until anaphase, when sister chromatids become independent chromosomes.
- **Mitosis is not the same as cell division.** Mitosis divides the nucleus, and cytokinesis divides the cell. Some cells undergo mitosis without cytokinesis (syncytia, binucleate cells).
- **Metaphase is not "the chromosomes lined up in a straight line."** They congress to a plate region, and individual chromosomes oscillate around it.
- **The spindle assembly checkpoint is not perfect.** Merotelic attachments can pass unnoticed.
- **Open mitosis is not universal.** Yeasts and many protists divide with an intact nuclear envelope.
- **Anaphase A and B are not strictly sequential.** They overlap in many cells, and their relative contributions differ among organisms.
- **Timings are approximate.** Duration depends on cell type, temperature, and culture conditions.

### Conclusion

Mitosis distributes replicated chromosomes equally to two daughter nuclei through a tightly regulated sequence. Prophase condenses chromosomes and starts spindle assembly, prometaphase breaks down the envelope and captures kinetochores, metaphase aligns and bi-orients chromosomes under SAC surveillance, anaphase separates sister chromatids through APC/C–Cdc20, securin degradation and separase activity, and telophase rebuilds the nuclei as cytokinesis divides the cell. The process relies on switch-like, feedback-driven transitions and on error correction and checkpoint mechanisms that protect genome integrity. Failures in these mechanisms cause aneuploidy and chromosomal instability and are targeted by several classes of cancer therapeutics.

### Related Topics

**Next Steps**

- Chromosome condensation and condensin complexes
- Mitotic spindle assembly and microtubule dynamics
- Kinetochore structure and microtubule attachment error correction
- The spindle assembly checkpoint (Mad2, BubR1, MPS1) and the APC/C
- Sister chromatid cohesion, cohesin, and separase
- Nuclear envelope breakdown and reassembly
- Cytokinesis: contractile ring, midbody, and abscission
- Mitotic exit and phosphatase control (PP1, PP2A–B55, Cdc14)
- Chromosomal instability, aneuploidy and cancer
- Meiosis and comparison with mitosis
- Asymmetric cell division and spindle orientation
- Antimitotic drugs: taxanes, vinca alkaloids, and kinase inhibitors
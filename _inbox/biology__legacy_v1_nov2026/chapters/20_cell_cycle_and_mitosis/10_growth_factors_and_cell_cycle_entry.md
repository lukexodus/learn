## Growth Factors and Cell Cycle Entry


### Overview

**Growth factors** are extracellular signaling proteins (and a few small molecules and lipids) that bind cell-surface receptors and instruct cells to survive, grow, proliferate, migrate, or differentiate. Growth factors that specifically promote cell-cycle entry and progression are called **mitogens**. The decision to enter the cell cycle is made in G1, where mitogenic signaling is converted into the activity of cyclin-dependent kinases and the inactivation of the retinoblastoma protein.

Terms used throughout:

- **G0 (quiescence):** a reversible, non-dividing state in which cells have exited the cell cycle but can re-enter in response to appropriate signals.
- **RTK (receptor tyrosine kinase):** a transmembrane receptor whose intracellular kinase domain autophosphorylates tyrosine residues after ligand-induced dimerization.
- **Rb (retinoblastoma protein, RB1):** a tumor suppressor that binds E2F transcription factors and represses S-phase genes until it is phosphorylated by CDKs.
- **E2F:** a family of transcription factors, partnered with DP proteins, that activate genes required for S phase.
- **CDK (cyclin-dependent kinase):** a serine/threonine kinase activated by cyclin binding that drives cell-cycle transitions.
- **Restriction point (R):** a late-G1 commitment point after which a cell completes the cycle without further mitogen requirement.
- **Immediate early genes (IEGs):** genes such as *FOS*, *JUN*, and *MYC* that are induced within minutes of mitogenic stimulation without new protein synthesis.

**Key Points**

- Mitogens act through receptors (mainly RTKs, but also cytokine receptors, GPCRs, and others) and activate intracellular cascades, including **Ras–Raf–MEK–ERK**, **PI3K–AKT–mTOR**, **PLCγ**, and **JAK–STAT** pathways.
- These cascades converge on **cyclin D induction**, **MYC** activation, and **suppression of CDK inhibitors** such as p27, which together activate **cyclin D–CDK4/6** and start Rb phosphorylation.
- Rb phosphorylation releases E2F, which induces **cyclin E**, **cyclin A**, and replication genes, creating a **positive feedback loop** that makes cell-cycle commitment switch-like and effectively irreversible.
- Continuous mitogen exposure is required during early and mid G1; after the restriction point, progression becomes mitogen-independent.
- Deregulation of growth factor signaling (for example, *EGFR*, *HER2*, *RAS*, *BRAF*, *PIK3CA*, *PTEN*, *MYC*) is a defining feature of cancer, and many targeted therapies act on these pathways.

---

### Quiescence, G0, and Cell Cycle Entry

Most differentiated cells in adult tissues are in G0 or are terminally differentiated. Quiescent cells can be induced to re-enter the cycle by mitogens (for example, serum-starved fibroblasts stimulated with serum, or hepatocytes after partial hepatectomy).

| Feature | Quiescence (G0) | Senescence | Terminal differentiation |
| --- | --- | --- | --- |
| Reversibility | Reversible with mitogens | Generally stable, not reversible by mitogens | Typically permanent |
| Key markers | Low cyclin D, high p27, hypophosphorylated Rb | p16INK4A, p21, SA-β-gal, SASP | Tissue-specific differentiation program |
| Response to mitogens | Re-enters G1 | Does not re-enter | Variable, usually none |

**Cell cycle entry from quiescence** has two broad stages. In the **G0 to early G1** transition, immediate early genes are induced and cells grow in size. In **mid to late G1**, cyclin D–CDK4/6 and then cyclin E–CDK2 activity rises until the restriction point is passed.

The time course of re-entry from G0 is typically longer than the G1 phase of continuously cycling cells because the cell must rebuild the G1 machinery. Re-entry time varies widely among cell types, and the time to S phase for serum-stimulated fibroblasts is commonly reported on the order of 12 to 20 hours, though values depend on the line and conditions.

---

### Major Classes of Growth Factors and Receptors

| Growth factor family | Representative ligands | Receptor class | Principal target cells and notes |
| --- | --- | --- | --- |
| **EGF family** | EGF, TGF-α, amphiregulin, HB-EGF, neuregulins | ErbB RTKs (EGFR/HER1, HER2, HER3, HER4) | Epithelial cells; HER2 has no known ligand and signals as a heterodimer partner |
| **PDGF family** | PDGF-AA, -AB, -BB, -CC, -DD | PDGFRα, PDGFRβ | Fibroblasts, smooth muscle cells, pericytes |
| **FGF family** | FGF1 to FGF23 (approximately 22 members in humans) | FGFR1 to FGFR4 | Broad; require heparan sulfate co-receptors |
| **VEGF family** | VEGF-A, -B, -C, -D, PlGF | VEGFR1 to VEGFR3 | Endothelial cells; angiogenesis |
| **IGF and insulin** | IGF-1, IGF-2, insulin | IGF1R, insulin receptor | Growth, survival; IGF-binding proteins modulate availability |
| **HGF** | HGF (scatter factor) | MET | Epithelial and endothelial cells, hepatocytes |
| **NGF/neurotrophins** | NGF, BDNF, NT-3, NT-4 | Trk receptors, p75NTR | Neurons |
| **SCF (KIT ligand)** | Stem cell factor | KIT | Hematopoietic and germ cells, mast cells |
| **Cytokines and hematopoietic growth factors** | IL-2, IL-3, IL-6, erythropoietin (EPO), G-CSF, GM-CSF | Cytokine receptors (JAK-associated) | Blood and immune cells |
| **TGF-β superfamily** | TGF-β, activins, BMPs | Serine/threonine kinase receptors | Often **anti-mitogenic** in epithelial cells; context-dependent |
| **Wnt** | Wnt proteins | Frizzled with LRP5/6 | Stem and progenitor proliferation; β-catenin stabilization induces *MYC* and *CCND1* |
| **Notch ligands** | Delta, Jagged | Notch | Cell-fate and proliferation control |
| **Hedgehog** | Sonic, Indian, Desert Hedgehog | Patched/Smoothened | Development, stem cells |
| **Hippo pathway inputs (cell density, mechanics)** | Contact and mechanical cues | LATS1/2 kinases regulating YAP/TAZ | Not a classical growth factor, but controls proliferation and contact inhibition |

Growth factors can act in **autocrine** (the cell produces and responds to its own ligand), **paracrine** (neighboring cells), **endocrine** (distant targets through blood), and **juxtacrine** (membrane-bound ligands) modes. Anchorage to the extracellular matrix through **integrins** is a co-requirement for proliferation in most normal adherent cells, so mitogens and adhesion signals cooperate.

---

### Receptor Tyrosine Kinase Activation

1. **Ligand binding** induces receptor dimerization (or stabilizes pre-formed dimers or oligomers).
2. **Trans-autophosphorylation** of tyrosines in the kinase activation loop increases catalytic activity and phosphorylates additional tyrosines in cytoplasmic tails.
3. **Phosphotyrosines recruit SH2- and PTB-domain proteins**: Grb2 (with SOS), Shc, PLCγ, the p85 subunit of PI3K, Src family kinases, SHP2, and others.
4. **Signal termination** occurs through phosphatases (PTPs such as PTP1B and SHP family members), receptor internalization by clathrin-mediated endocytosis, and lysosomal degradation (the E3 ligase **c-Cbl** ubiquitylates activated RTKs).

Ligand-bound EGFR is internalized rapidly and continues to signal from endosomes, so endocytic trafficking is a regulatory layer, not simply a shutoff mechanism.

---

### Core Signaling Pathways

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="100%" role="img" aria-labelledby="gf-title">
<title id="gf-title">Growth factor signaling to cell cycle entry (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Growth Factor Signaling to Cell Cycle Entry (svg_diagram)</text>
<rect x="330" y="40" width="240" height="34" rx="6" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="450" y="62" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Growth factor (mitogen)</text>
<line x1="450" y1="76" x2="450" y2="98" stroke="currentColor" stroke-width="2" marker-end="url(#ar)" />
<rect x="330" y="100" width="240" height="34" rx="6" fill="none" stroke="#2e86c1" stroke-width="2" />
<text x="450" y="122" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Receptor tyrosine kinase</text>
<line x1="400" y1="136" x2="230" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#ar)" />
<line x1="500" y1="136" x2="670" y2="170" stroke="currentColor" stroke-width="2" marker-end="url(#ar)" />
<rect x="110" y="172" width="240" height="64" rx="6" fill="none" stroke="#27ae60" stroke-width="2" />
<text x="230" y="196" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Ras - Raf - MEK - ERK</text>
<text x="230" y="216" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">MYC, FOS, cyclin D1 transcription</text>
<rect x="550" y="172" width="240" height="64" rx="6" fill="none" stroke="#e67e22" stroke-width="2" />
<text x="670" y="196" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">PI3K - AKT - mTORC1</text>
<text x="670" y="216" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Translation, GSK3 inhibition, p27 control</text>
<line x1="230" y1="238" x2="400" y2="282" stroke="currentColor" stroke-width="2" marker-end="url(#ar)" />
<line x1="670" y1="238" x2="500" y2="282" stroke="currentColor" stroke-width="2" marker-end="url(#ar)" />
<rect x="330" y="284" width="240" height="40" rx="6" fill="none" stroke="#8e44ad" stroke-width="2" />
<text x="450" y="302" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Cyclin D - CDK4/6 active</text>
<text x="450" y="317" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">p27 sequestered or reduced</text>
<line x1="450" y1="326" x2="450" y2="346" stroke="currentColor" stroke-width="2" marker-end="url(#ar)" />
<rect x="330" y="348" width="240" height="34" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="450" y="370" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Rb phosphorylation, E2F release</text>
<line x1="450" y1="384" x2="450" y2="404" stroke="currentColor" stroke-width="2" marker-end="url(#ar)" />
<rect x="290" y="406" width="320" height="40" rx="6" fill="none" stroke="#c0392b" stroke-width="2" />
<text x="450" y="424" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Cyclin E - CDK2, positive feedback</text>
<text x="450" y="439" text-anchor="middle" font-family="sans-serif" font-size="10" fill="currentColor">Restriction point passed, S phase entry</text>
</svg>

#### Ras–Raf–MEK–ERK (MAPK) Pathway

1. **Grb2–SOS recruitment:** Grb2 binds phosphotyrosines on the receptor (directly or through Shc), bringing the Ras guanine nucleotide exchange factor **SOS** to the membrane.
2. **Ras activation:** SOS converts Ras-GDP to Ras-GTP. GTP hydrolysis is accelerated by GTPase-activating proteins (for example, NF1 and p120RasGAP).
3. **Raf recruitment:** Ras-GTP recruits **Raf** kinases (ARAF, BRAF, CRAF) to the membrane, where they are activated.
4. **MEK and ERK phosphorylation:** Raf phosphorylates **MEK1/2**, which phosphorylates **ERK1/2** on the TEY motif (Thr202/Tyr204 in ERK1 and Thr185/Tyr187 in ERK2).
5. **Substrates:** Active ERK enters the nucleus and phosphorylates transcription factors including **ELK1** (promoting *FOS* induction), **MYC** (Ser62, which stabilizes it), and others, and also phosphorylates cytoplasmic substrates such as RSK.

**Duration and strength matter.** Classical work in PC12 cells reported that transient ERK activation (induced by EGF) leads to proliferation, while sustained activation (induced by NGF) leads to differentiation. The generality of this model across cell types is debated, and signal dynamics, including pulses and waves of ERK activity, have been reported in single-cell studies to influence proliferation decisions.

#### PI3K–AKT–mTOR Pathway

1. **PI3K activation:** Class IA PI3K (p85–p110 heterodimers) is recruited to phosphotyrosines (or activated by Ras-GTP) and phosphorylates PI(4,5)P₂ to PI(3,4,5)P₃ (PIP₃).
2. **AKT activation:** PIP₃ recruits **AKT** and **PDK1** to the membrane. PDK1 phosphorylates AKT at Thr308, and **mTORC2** phosphorylates AKT at Ser473.
3. **PTEN antagonism:** The lipid phosphatase **PTEN** converts PIP₃ back to PI(4,5)P₂, constraining the pathway.
4. **Key AKT outputs relevant to cell cycle entry:**
   - Phosphorylates **GSK3β**, inhibiting it. GSK3β otherwise phosphorylates cyclin D1 (Thr286) and promotes its nuclear export and degradation, and phosphorylates MYC (Thr58) promoting degradation.
   - Phosphorylates **FOXO** transcription factors, causing nuclear exclusion and reducing *CDKN1B* (p27) transcription.
   - Phosphorylates **p27** (Thr157, Thr198), reducing its nuclear localization and inhibitory function.
   - Phosphorylates **MDM2**, supporting p53 degradation.
   - Activates **mTORC1** (through TSC2 phosphorylation, which relieves inhibition of Rheb), promoting translation of growth-related mRNAs through S6K and 4E-BP1.

#### Other Pathways

| Pathway | Mechanism | Link to cell cycle |
| --- | --- | --- |
| **PLCγ** | Hydrolyzes PI(4,5)P₂ into IP₃ and diacylglycerol (DAG), leading to Ca²⁺ release and PKC activation | Supports proliferative signaling; context-dependent |
| **JAK–STAT** | Cytokine receptors recruit JAKs, which phosphorylate STATs (STAT3, STAT5) that dimerize and translocate to the nucleus | STAT3 and STAT5 induce *CCND1*, *MYC*, and survival genes |
| **Wnt–β-catenin** | Wnt inhibits the destruction complex (APC, Axin, GSK3, CK1), stabilizing β-catenin | β-catenin with TCF/LEF induces *MYC* and *CCND1* |
| **Hippo–YAP/TAZ** | Low density or high tension inactivates LATS kinases, allowing nuclear YAP/TAZ with TEAD | Induces proliferation genes; links mechanical cues to cell-cycle entry |
| **Src family kinases** | Phosphorylate multiple substrates downstream of RTKs and integrins | Support ERK and STAT activation |
| **Integrin–FAK signaling** | Adhesion activates FAK and Src | Adhesion input is required for cyclin D1 expression and for restricting p27 and p21 in many adherent cells |

---

### Transcriptional Response to Mitogens

Mitogen stimulation drives a temporally ordered gene expression program.

| Phase | Timing (approximate) | Gene class | Examples |
| --- | --- | --- | --- |
| **Immediate early** | Minutes; no new protein synthesis needed | Transcription factors | *FOS*, *JUN*, *EGR1*, *MYC* |
| **Delayed early** | Roughly 1 to several hours; requires immediate early proteins | Regulators and metabolic genes | *CCND1* (cyclin D1), ribosome biogenesis genes, *ID* genes |
| **Late (G1/S)** | Several hours onward | E2F targets | *CCNE1*, *CCNA2*, *CDC6*, *MCM* genes, *DHFR*, *TYMS* |

#### Role of MYC

**MYC** (with its partner MAX) is a master regulator of growth and proliferation. It increases transcription of ribosomal RNA, ribosomal proteins, translation factors, and metabolic enzymes, and it promotes expression of *CCND2*, *CDK4*, and *E2F* family genes, while repressing CDK inhibitors such as *CDKN1A* (p21) and *CDKN2B* (p15). MYC is highly unstable (half-life on the order of 20 to 30 minutes in many cells), so its level responds quickly to changes in upstream signaling, and ERK and AKT signaling stabilize it by controlling Ser62 and Thr58 phosphorylation.

#### Control of Cyclin D1 Abundance

- **Transcription:** induced by AP-1 (FOS/JUN), β-catenin–TCF, STAT3/5, NF-κB, and ETS factors.
- **Translation:** mTORC1 and 4E-BP1 control cap-dependent translation of *CCND1* mRNA.
- **Protein stability:** AKT inhibits GSK3β, thereby preventing Thr286 phosphorylation and degradation. Cyclin D1 has a short half-life (reported on the order of 30 minutes or less in many cells), which means continuous mitogenic signaling is needed to maintain it.
- **Localization:** GSK3β-dependent phosphorylation promotes nuclear export, and cyclin D1 is generally nuclear in G1 and exported during S phase.

---

### The Cyclin D–CDK4/6–Rb Axis

#### Assembly and Activation of Cyclin D–CDK4/6

Cyclin D binds CDK4 or CDK6. Assembly is supported by the Cip/Kip proteins **p21** and **p27**, which at low stoichiometry act as assembly factors, while chaperones Hsp90–Cdc37 assist CDK4 folding. Activation requires T-loop phosphorylation (Thr172 on CDK4 and Thr177 on CDK6) by the CDK-activating kinase CDK7–cyclin H–MAT1, though the details of this step in CDK4/6 regulation are less well resolved than for CDK2 and the contribution of other kinases is reported.

Cyclin D–CDK4/6 contributes to cell-cycle entry in two ways:

1. **Rb phosphorylation:** it phosphorylates Rb, initially leading to monophosphorylated forms. [Inference] Recent structural and biochemical work suggests mono-phosphorylation by cyclin D–CDK4/6 produces Rb isoforms with distinct E2F-binding behavior, and the classical model in which cyclin D alone drives full Rb inactivation is a simplification.
2. **Titration of Cip/Kip inhibitors:** cyclin D–CDK4/6 sequesters p21 and p27, lowering their availability for inhibiting cyclin E–CDK2.

INK4 proteins (**p16INK4A**, p15INK4B, p18INK4C, p19INK4D) bind CDK4 and CDK6 monomers and block cyclin D binding, providing an anti-mitogenic brake.

#### Rb–E2F Regulation

In G0 and early G1, hypophosphorylated Rb binds E2F1 to E2F3 (activators) and recruits chromatin-modifying complexes (histone deacetylases, and others), repressing target genes. Related pocket proteins **p107** and **p130** associate with E2F4/5 in the **DREAM complex** that represses cell-cycle genes in quiescent cells.

Progressive Rb phosphorylation by cyclin D–CDK4/6 and cyclin E–CDK2 at more than a dozen sites reduces its E2F binding, releasing E2F to drive transcription of *CCNE1*, *CCNA2*, *CDC25A*, *MYBL2*, replication factors, and *E2F1* itself.

#### Positive Feedback and Commitment

```mermaid
flowchart TD
    A["Growth factor binds RTK"] --> B["Ras-ERK and PI3K-AKT signaling"]
    B --> C["MYC and AP-1 induced"]
    B --> D["GSK3 inhibited; FOXO excluded"]
    C --> E["Cyclin D1 transcription and translation"]
    D --> E
    D --> F["p27 reduced or mislocalized"]
    E --> G["Cyclin D-CDK4/6 active"]
    INK["p16INK4A and other INK4 proteins"] -->|"inhibit"| G
    G --> H["Rb monophosphorylated and partially inactivated"]
    G --> I["p21 and p27 titrated away from CDK2"]
    H --> J["E2F released"]
    J --> K["Cyclin E, cyclin A, Cdc25A, replication genes induced"]
    K --> L["Cyclin E-CDK2 active"]
    F --> L
    I --> L
    L -->|"hyperphosphorylates"| M["Rb fully inactivated"]
    M -->|"positive feedback"| J
    L -->|"phosphorylates p27 Thr187"| N["SCF-Skp2 degrades p27"]
    N --> L
    L --> O["Restriction point passed: APC/C-Cdh1 inactivated, S phase entry"]
```

Positive feedback loops give the switch its all-or-none character:

- **E2F–cyclin E–Rb loop:** E2F induces cyclin E, cyclin E–CDK2 phosphorylates Rb, and phosphorylated Rb releases more E2F.
- **p27 degradation loop:** cyclin E–CDK2 phosphorylates p27 on Thr187, targeting it for SCF-Skp2 ubiquitylation, which further activates CDK2.
- **APC/C-Cdh1 inactivation:** active APC/C-Cdh1 degrades cyclin A and Skp2 in G1. Cyclin E–CDK2 and Emi1 (an E2F target) inactivate APC/C-Cdh1, which allows accumulation of S-phase cyclins and Skp2.

---

### The Restriction Point and Commitment

**Pardee's restriction point** (1974) described the observation that cells deprived of growth factors in early G1 arrest, whereas cells deprived after a point in late G1 continue through the cycle.

Contemporary single-cell work has refined the model:

- Cells can be classified by their **CDK2 activity** at mitotic exit and by the time spent in G1. Cells born with high CDK2 activity (inherited from the previous cycle) enter the next cycle directly, while those born with low CDK2 activity enter a **quiescent-like state** that is decided by mitogen levels during the next several hours (reported in several studies, with the exact fraction varying by cell type and culture conditions).
- The **Rb phosphorylation threshold** and **APC/C-Cdh1 inactivation** have been proposed as the molecular basis of the point of no return, which occurs a few hours before S phase.
- Mitogen withdrawal before the commitment point causes a drop in cyclin D levels (due to its short half-life), and cells revert to a quiescent state.

[Inference] Because the molecular identity of the restriction point has been defined differently by different groups (Rb phosphorylation, CDK2 activation, APC/C-Cdh1 inactivation, or E2F-dependent transcription), the term is best understood as a functional commitment property resulting from several coupled switches rather than a single molecular event.

#### Quantitative Model of Cyclin D Dependence on Mitogen

A simple model for cyclin D1 protein level $D$ with mitogen-dependent synthesis and first-order degradation:

$$\frac{dD}{dt} = s_0 + s_1\,\frac{M^{n}}{K^{n} + M^{n}} - k_d D$$

Here $M$ is the mitogen signal, $s_0$ is basal synthesis, $s_1$ is the maximal induced synthesis, $K$ is the half-maximal mitogen level, $n$ is a Hill coefficient, and $k_d$ is the degradation rate constant. The steady-state level is:

$$D_{ss} = \frac{1}{k_d}\left[s_0 + s_1\frac{M^{n}}{K^{n}+M^{n}}\right]$$

After mitogen withdrawal ($M \to 0$), $D$ decays toward $s_0/k_d$ with half-life $t_{1/2} = \ln 2 / k_d$. With a cyclin D1 half-life of 30 minutes, $k_d = \ln 2/30 \approx 0.023\ \text{min}^{-1}$, so about 94% of the mitogen-induced component of cyclin D1 is lost within two hours. This illustrates why continuous mitogen exposure is needed in G1. The values here are illustrative, and measured half-lives vary among cell types and conditions.

---

### Negative Regulators of Cell Cycle Entry

| Regulator | Class | Mechanism |
| --- | --- | --- |
| **p27 (CDKN1B)** | Cip/Kip CKI | Accumulates in G0, binds cyclin E–CDK2 and cyclin A–CDK2; reduced by AKT and CDK2 signaling |
| **p21 (CDKN1A)** | Cip/Kip CKI | Induced by p53; inhibits CDK2 and CDK1; also assembly factor for cyclin D–CDK4/6 |
| **p57 (CDKN1C)** | Cip/Kip CKI | Developmental roles; imprinted gene |
| **INK4 proteins (p16, p15, p18, p19)** | CKIs | Inhibit CDK4/6; p16 accumulates in senescence |
| **Rb, p107, p130** | Pocket proteins | Repress E2F targets |
| **TGF-β signaling** | Growth inhibitory cytokine | SMAD complexes induce p15INK4B and p21 and repress *MYC*; in many epithelial cells causes G1 arrest |
| **Contact inhibition** | Density signaling | Hippo pathway activation and cadherin-based signaling reduce YAP/TAZ activity and upregulate p27 |
| **p53** | Tumor suppressor | Responds to stress; induces p21 and other targets |
| **PTEN, NF1, TSC1/2** | Tumor suppressors | Restrain PI3K, Ras, and mTORC1 signaling |

---

### Growth Control Beyond Mitogens

- **Cell growth and size:** cell cycle entry is coupled to cell size and biosynthetic capacity. In mammalian cells, mTORC1 activity and Rb dilution (reported in some systems) are proposed contributors to size-dependent G1 length. In budding yeast, dilution of the Rb-like inhibitor **Whi5** with growth connects size to **Start**, the commitment point in yeast.
- **Nutrient and energy status:** amino acids activate mTORC1, while energy stress activates AMPK, which inhibits mTORC1 and promotes p53 and p27 activity.
- **Oxygen and metabolism:** hypoxia-inducible factors (HIFs) modulate proliferation, and nucleotide availability limits S-phase entry.
- **Mechanical and spatial cues:** matrix stiffness and cell spreading influence YAP/TAZ and integrin–FAK signaling, thereby regulating cell cycle entry.

---

### Physiological Contexts

| Context | Growth factor input | Notes |
| --- | --- | --- |
| **Fibroblast wound response** | PDGF, FGF, EGF, TGF-β | Platelet release of PDGF stimulates fibroblast re-entry |
| **Liver regeneration** | HGF, EGF family ligands, TNF, IL-6 | After partial hepatectomy, quiescent hepatocytes re-enter G1 in a priming and progression sequence |
| **T-cell activation** | Antigen receptor engagement plus IL-2 | IL-2 signaling via JAK–STAT5 and PI3K drives clonal expansion |
| **Erythropoiesis** | Erythropoietin (EPO), SCF | EPO receptor signaling via JAK2–STAT5 supports erythroid progenitor survival and proliferation |
| **Neural stem cells** | EGF, FGF2, Notch, Wnt, Shh | Maintain progenitor proliferation |
| **Mammary and other epithelia** | Estrogen (via ER), EGF family ligands, IGF | Estrogen induces cyclin D1 in ER-positive breast epithelium, linking hormone signaling to cell cycle entry |
| **Embryonic stem cells** | Distinctive: short G1 and high CDK activity | Less dependent on mitogen-controlled restriction point |

Estrogen, androgens, and other steroid hormones are not classical growth factors, but they induce cyclin D1 and MYC in hormone-responsive tissues.

---

### Pathology: Deregulated Growth Factor Signaling in Cancer

#### Mechanisms of Pathway Hyperactivation

| Mechanism | Example |
| --- | --- |
| **Receptor overexpression or amplification** | *EGFR* amplification in glioblastoma; *ERBB2* (HER2) amplification in a subset of breast and gastric cancers |
| **Activating receptor mutations** | *EGFR* kinase domain mutations (L858R, exon 19 deletions) in lung adenocarcinoma; *KIT* and *PDGFRA* in gastrointestinal stromal tumors; *FLT3* internal tandem duplications in leukemia |
| **Autocrine loops** | TGF-α–EGFR or PDGF–PDGFR loops |
| **Gene fusions** | *BCR-ABL1* (constitutive tyrosine kinase in CML); *EML4-ALK* in lung cancer |
| **Ras pathway mutations** | *KRAS*, *NRAS*, *HRAS* activating mutations (impair GTP hydrolysis); *BRAF* V600E; *NF1* loss |
| **PI3K pathway alterations** | *PIK3CA* activating mutations; *PTEN* loss; *AKT1* E17K |
| **Cell cycle machinery** | *CCND1* amplification or translocation; *CDK4* alterations; *CDKN2A* (p16) loss; *RB1* loss |
| **MYC activation** | Amplification or translocation (for example, t(8;14) in Burkitt lymphoma) |

#### Targeted Therapies

| Target | Examples | Notes |
| --- | --- | --- |
| **EGFR** | Gefitinib, erlotinib, osimertinib (small-molecule TKIs); cetuximab, panitumumab (antibodies) | Mutation-specific benefit in lung cancer; *KRAS* mutation predicts lack of response to anti-EGFR antibodies in colorectal cancer |
| **HER2** | Trastuzumab, pertuzumab, lapatinib, trastuzumab conjugates | Used in HER2-positive breast and gastric cancers |
| **BCR-ABL, KIT, PDGFR** | Imatinib and successors | Imatinib transformed treatment of CML and GIST |
| **BRAF and MEK** | Vemurafenib, dabrafenib, trametinib, cobimetinib | BRAF V600-mutant melanoma and other tumors; resistance through pathway reactivation |
| **KRAS G12C** | Sotorasib, adagrasib | Covalent inhibitors for KRAS G12C-mutant cancers |
| **PI3K, AKT, mTOR** | Alpelisib, capivasertib, everolimus | Used in selected breast cancers and other indications |
| **CDK4/6** | Palbociclib, ribociclib, abemaciclib | Block Rb phosphorylation; used with endocrine therapy in HR-positive, HER2-negative breast cancer |
| **VEGF/VEGFR** | Bevacizumab, sunitinib, sorafenib | Anti-angiogenic therapy |

Resistance commonly develops through secondary receptor mutations (for example, EGFR T790M), bypass signaling (for example, MET amplification), feedback reactivation of upstream pathways, and loss of Rb. Drug approvals and indications change with time, and clinical use depends on tumor genotype and guidelines.

---

### Experimental Approaches

| Method | Application | Notes |
| --- | --- | --- |
| **Serum starvation and re-stimulation** | Synchronizes cells in G0/G1 and studies re-entry | Typically 0 to 0.5% serum for 24 to 72 hours; efficiency varies by cell line, and some tumor cells do not arrest |
| **Contact inhibition and CDK4/6 inhibition** | Alternative methods of G1 arrest | CDK4/6 inhibitor arrest is reversible after washout |
| **Western blotting** | Pathway activity | Phospho-ERK (Thr202/Tyr204), phospho-AKT (Ser473, Thr308), phospho-Rb (for example, Ser780, Ser807/811), cyclin D1, p27, MYC |
| **Flow cytometry** | Cell-cycle profile | DNA content with propidium iodide or DAPI; EdU or BrdU incorporation for S phase; Ki-67 and pyronin Y or Hoechst to distinguish G0 from G1 |
| **FUCCI and live-cell reporters** | Single-cell phase tracking | Cdt1- and geminin-based reporters |
| **CDK2 activity sensor (DHB-based)** | Live-cell CDK2 activity | Cytoplasmic-to-nuclear ratio reports commitment status |
| **ERK and AKT biosensors (KTR, FRET)** | Single-cell signaling dynamics | Used to correlate ERK pulses with proliferation |
| **Inhibitors** | Dissect pathways | EGFR inhibitors (erlotinib), MEK inhibitors (U0126, trametinib), PI3K inhibitors (LY294002, wortmannin, with specificity limits), mTOR inhibitors (rapamycin, torin1), CDK4/6 inhibitors (palbociclib) |
| **Genetic perturbation** | Function of specific genes | siRNA, CRISPR knockouts, degron systems |
| **RNA-seq and chromatin profiling** | Mitogen-induced transcription | Time-course studies reveal immediate early and delayed early gene waves |

Concentrations, incubation times, and cell-line responses should be optimized empirically. Off-target effects are common with older inhibitors.

---

### Worked Example: Serum Re-Stimulation Experiment

**Example**

Quiescent fibroblasts (serum-starved for 48 hours) are stimulated with 10% serum and pulse-labeled with EdU for 1 hour before fixation at several time points. Hypothetical results are recorded as the fraction of EdU-positive cells and the fraction of cells with phosphorylated Rb (pRb-positive).

| Time after stimulation (h) | pRb-positive cells (%) | EdU-positive cells (%) |
| --- | --- | --- |
| 0 | 3 | 2 |
| 6 | 8 | 2 |
| 12 | 45 | 6 |
| 16 | 78 | 32 |
| 20 | 90 | 61 |
| 24 | 93 | 70 |

```python
import numpy as np

hours = np.array([0, 6, 12, 16, 20, 24])
prb = np.array([3, 8, 45, 78, 90, 93], dtype=float)
edu = np.array([2, 2, 6, 32, 61, 70], dtype=float)

def interpolate_time(hours, values, target):
    """Linear interpolation of time at which a curve reaches a target value."""
    return float(np.interp(target, values, hours))

t50_prb = interpolate_time(hours, prb, 50)
t50_edu = interpolate_time(hours, edu, 50)
lag = t50_edu - t50_prb

print(f"Time to 50% pRb-positive: {t50_prb:.1f} h")
print(f"Time to 50% EdU-positive: {t50_edu:.1f} h")
print(f"Lag between Rb phosphorylation and S phase: {lag:.1f} h")
print(f"Max EdU fraction: {edu.max():.0f}%")
```

**Output**

```text
Time to 50% pRb-positive: 12.8 h
Time to 50% EdU-positive: 18.0 h
Lag between Rb phosphorylation and S phase: 5.2 h
Max EdU fraction: 70%
```

**Interpretation**

- Rb phosphorylation rises before S-phase entry, as expected for the order Rb phosphorylation, E2F activation, then DNA synthesis. The estimated lag of about 5 hours is a property of this hypothetical dataset.
- The plateau at 70% EdU-positive cells (instead of 100%) reflects a typical feature of such experiments: not all cells re-enter the cycle, and the non-responding fraction depends on how deeply cells were arrested and the quality of the stimulus.
- A real experiment would include replicate coverslips, a mitogen-free control, and an inhibitor control (for example, a CDK4/6 inhibitor or MEK inhibitor) to test pathway dependence. Linear interpolation gives only a coarse estimate between sampled time points.

---

### Common Misconceptions

- **"Growth factors directly activate CDKs."** They act indirectly: signaling cascades regulate transcription, translation, and stability of cyclin D, MYC, and CDK inhibitors, and CDKs are then activated.
- **"Mitogens are required throughout the entire cell cycle."** Mitogen dependence is largely restricted to G1, and after the restriction point progression becomes autonomous.
- **"Cyclin D–CDK4/6 alone fully inactivates Rb."** Current evidence indicates cooperation with cyclin E–CDK2 and other CDKs, with a mono-phosphorylation step by cyclin D–CDK4/6.
- **"The restriction point is a single molecular event."** It is a functional commitment property produced by coupled feedback switches (Rb–E2F, p27, APC/C-Cdh1).
- **"All growth factors stimulate proliferation."** Some, such as TGF-β in many epithelial cells, are growth inhibitory, and effects of the same factor depend on cell type, dose, and context.
- **"Growth and proliferation are the same."** Growth (increase in mass) and proliferation (increase in cell number) are coordinated but separable, for example in cells that grow without dividing (endoreplication, hypertrophy).
- **"CDK4/6 inhibitors act on cells independent of Rb."** Their cytostatic activity depends largely on functional Rb, so *RB1*-null cells are generally resistant.

---

**Key Points**

- Growth factors bind receptors (mainly RTKs) and activate Ras–ERK, PI3K–AKT–mTOR, PLCγ, JAK–STAT, and related pathways.
- These pathways raise MYC and cyclin D, inactivate GSK3 and FOXO to protect cyclin D and reduce p27, and thereby activate cyclin D–CDK4/6.
- Rb phosphorylation releases E2F, which induces cyclin E and other S-phase genes, and positive feedback loops (E2F–cyclin E–Rb, p27 degradation, APC/C-Cdh1 inactivation) make commitment switch-like.
- Continuous mitogen signaling is needed through early and mid G1 because cyclin D and MYC are unstable. After the restriction point, the cycle proceeds without mitogens.
- INK4 and Cip/Kip inhibitors, TGF-β, contact inhibition, and tumor suppressors (Rb, p53, PTEN) oppose cell cycle entry.
- Oncogenic activation of growth factor pathways is central to cancer, and many drugs target receptors, Ras–ERK, PI3K–AKT–mTOR, and CDK4/6.

**Conclusion**

Entry into the cell cycle is governed by the integration of extracellular growth factor signals with intracellular growth, nutrient, and adhesion status. Receptor-initiated signaling cascades converge on cyclin D–CDK4/6 and on the Rb–E2F axis, and feedback loops convert graded mitogenic input into an all-or-none commitment to replicate DNA. This framework explains why quiescent cells require sustained stimulation to proliferate, why cells become mitogen-independent after the restriction point, and why mutations that mimic constitutive growth factor signaling or disable Rb-pathway brakes drive cancer. It also underlies several classes of targeted anticancer therapy.

**Related Topics**

- Cyclins and cyclin-dependent kinases
- Cell cycle checkpoints
- Rb–E2F pathway and the restriction point
- Receptor tyrosine kinase signaling and endocytic trafficking
- Ras GTPase signaling and the MAPK cascade
- PI3K–AKT–mTOR signaling and cell growth
- MYC biology and transcriptional control of proliferation
- TGF-β signaling and growth inhibition
- Hippo–YAP/TAZ signaling and contact inhibition
- Quiescence, senescence, and cellular aging
- Targeted therapy resistance in cancer
- Cell size control and the coupling of growth to division
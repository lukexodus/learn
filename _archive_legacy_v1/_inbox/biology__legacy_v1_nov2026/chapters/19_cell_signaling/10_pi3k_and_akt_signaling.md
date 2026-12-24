## PI3K and Akt Signaling


### Overview

The phosphoinositide 3-kinase (PI3K)–Akt pathway is a conserved signaling axis that couples extracellular cues (insulin, IGF-1, growth factors, cytokines, chemokines, antigen receptors) to cell growth, survival, proliferation, metabolism, and migration. The pathway is organized around a membrane lipid second messenger. Activated PI3K phosphorylates the inositol ring of the plasma membrane lipid phosphatidylinositol 4,5-bisphosphate (PIP₂) to generate phosphatidylinositol 3,4,5-trisphosphate (PIP₃). PIP₃ recruits pleckstrin homology (PH) domain-containing kinases, chiefly PDK1 and Akt (also called protein kinase B, PKB), to the membrane, where Akt is activated and phosphorylates a large set of substrates.

$$\text{PI(4,5)P}_2 + \text{ATP} \xrightarrow{\text{class I PI3K}} \text{PI(3,4,5)P}_3 + \text{ADP}$$

**Key Points**

- Class I PI3Ks are heterodimers (catalytic p110 plus a regulatory subunit) that convert PIP₂ to PIP₃ at the plasma membrane.
- PIP₃ is very low in abundance in resting cells and is rapidly removed by lipid phosphatases (PTEN, SHIP1/2), so the pathway behaves as a tightly controlled, transient signal.
- Akt is fully activated by two phosphorylations: Thr308 in the activation loop (PDK1) and Ser473 in the hydrophobic motif (mTORC2). The numbering is for AKT1.
- Akt phosphorylates substrates containing an `R-X-R-X-X-[S/T]-Φ` consensus motif (Φ is a bulky hydrophobic residue). Its substrates include GSK3, FOXO transcription factors, TSC2, PRAS40, BAD, MDM2, p21, p27, and AS160.
- Negative feedback loops (for example, mTORC1/S6K1 acting on IRS proteins) and compensatory loops (FOXO-driven receptor upregulation) shape pathway output and drug response.
- The pathway is among the most frequently altered in human cancer (*PIK3CA* mutation, *PTEN* loss, *AKT1* E17K) and is central to insulin action and glucose homeostasis.
- Several drugs targeting PI3K, Akt, and mTOR are clinically approved. Their on-target toxicities (notably hyperglycemia) reflect the pathway's role in normal physiology.

### Pathway Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 560" width="100%" role="img" aria-label="PI3K–Akt signaling pathway (svg_diagram)">
<title>PI3K–Akt Signaling Pathway (svg_diagram)</title>
<rect width="960" height="560" fill="#ffffff" />
<text x="480" y="24" text-anchor="middle" font-family="sans-serif" font-size="17" font-weight="bold" fill="#111111">PI3K–Akt Signaling Pathway (svg_diagram)</text>
<rect x="130" y="45" width="200" height="34" rx="8" fill="#fef9c3" stroke="#854d0e" />
<text x="230" y="67" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Insulin / growth factor</text>
<rect x="10" y="92" width="940" height="20" fill="#e5e7eb" stroke="#6b7280" />
<text x="940" y="106" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">Plasma membrane</text>
<rect x="150" y="84" width="160" height="36" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="230" y="107" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">RTK (pY motifs)</text>
<line x1="230" y1="79" x2="230" y2="84" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<rect x="130" y="140" width="200" height="34" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="230" y="162" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">IRS / Gab1 adaptors</text>
<line x1="230" y1="120" x2="230" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<rect x="130" y="196" width="200" height="40" rx="8" fill="#dcfce7" stroke="#166534" />
<text x="230" y="221" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Class IA PI3K (p85–p110)</text>
<text x="122" y="220" text-anchor="end" font-family="sans-serif" font-size="11" fill="#111111">also: Ras, Gβγ</text>
<line x1="230" y1="174" x2="230" y2="196" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<rect x="130" y="260" width="200" height="36" rx="8" fill="#f3e8ff" stroke="#6b21a8" />
<text x="230" y="283" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">PIP3 (membrane lipid)</text>
<text x="240" y="253" text-anchor="start" font-family="sans-serif" font-size="11" fill="#111111">PIP2 → PIP3</text>
<line x1="230" y1="236" x2="230" y2="260" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<rect x="20" y="260" width="80" height="36" rx="8" fill="#fee2e2" stroke="#991b1b" />
<text x="60" y="283" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">PTEN / SHIP</text>
<line x1="100" y1="278" x2="124" y2="278" stroke="#991b1b" stroke-width="2" />
<line x1="124" y1="268" x2="124" y2="288" stroke="#991b1b" stroke-width="3" />
<rect x="130" y="330" width="200" height="52" rx="8" fill="#ffedd5" stroke="#9a3412" />
<text x="230" y="352" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Akt / PKB (AKT1–3)</text>
<text x="230" y="371" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">active at the membrane</text>
<text x="240" y="318" text-anchor="start" font-family="sans-serif" font-size="11" fill="#111111">PH-domain binding</text>
<line x1="230" y1="296" x2="230" y2="330" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<rect x="10" y="325" width="100" height="26" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="60" y="342" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">PDK1 (T308)</text>
<rect x="10" y="358" width="100" height="26" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="60" y="375" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">mTORC2 (S473)</text>
<line x1="110" y1="338" x2="128" y2="338" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="110" y1="371" x2="128" y2="371" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="330" y1="356" x2="420" y2="356" stroke="#333333" stroke-width="2" />
<line x1="420" y1="157" x2="420" y2="487" stroke="#333333" stroke-width="2" />
<line x1="420" y1="157" x2="468" y2="157" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="420" y1="212" x2="468" y2="212" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="420" y1="267" x2="468" y2="267" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="420" y1="322" x2="468" y2="322" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="420" y1="377" x2="468" y2="377" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="420" y1="432" x2="468" y2="432" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="420" y1="487" x2="468" y2="487" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<rect x="470" y="140" width="240" height="34" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="162" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">TSC2 (−), PRAS40 (−) → mTORC1</text>
<rect x="470" y="195" width="240" height="34" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="217" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">GSK3α/β (−) (S21/S9)</text>
<rect x="470" y="250" width="240" height="34" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="272" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">FOXO1/3/4 (−) (nuclear exclusion)</text>
<rect x="470" y="305" width="240" height="34" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="327" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">BAD (−), MDM2 (+)</text>
<rect x="470" y="360" width="240" height="34" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="382" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">p21 (−), p27 (−) (cytoplasmic)</text>
<rect x="470" y="415" width="240" height="34" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="437" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">AS160 (−) → GLUT4 translocation</text>
<rect x="470" y="470" width="240" height="34" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="590" y="492" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">ACLY (+), HK2 (+), PFKFB2 (+)</text>
<text x="725" y="162" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Cell growth, translation</text>
<text x="725" y="217" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Glycogen synthesis, cell cycle</text>
<text x="725" y="272" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Survival, gluconeogenesis control</text>
<text x="725" y="327" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Survival, p53 turnover</text>
<text x="725" y="382" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Cell-cycle progression</text>
<text x="725" y="437" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Glucose uptake</text>
<text x="725" y="492" text-anchor="start" font-family="sans-serif" font-size="12" fill="#111111">Lipogenesis, glycolysis</text>
<path d="M590,140 V128 H350 V157 H336" fill="none" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6,4" />
<line x1="334" y1="148" x2="334" y2="166" stroke="#b91c1c" stroke-width="3" />
<text x="470" y="123" text-anchor="start" font-family="sans-serif" font-size="11" fill="#b91c1c">S6K1 negative feedback on IRS</text>
<text x="480" y="540" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Solid arrows: signal flow. Dashed red: negative feedback. (−) = inhibited by Akt phosphorylation; (+) = activated or stabilized.</text>
</svg>

### Phosphoinositide Refresher

Phosphoinositides are phosphorylated derivatives of phosphatidylinositol (PI), a glycerophospholipid whose inositol headgroup can be phosphorylated at the 3′, 4′, and 5′ hydroxyls. The distinct phosphorylation patterns act as membrane "zip codes" recognized by protein domains such as PH, PX, FYVE, and C2.

| Lipid | Principal location / role |
| --- | --- |
| PI(4,5)P₂ | Plasma membrane; substrate of class I PI3K and PLC; regulates cytoskeleton and ion channels |
| PI(3,4,5)P₃ (PIP₃) | Plasma membrane; signaling lipid recognized by PH domains of Akt, PDK1, Btk, and GEFs |
| PI(3,4)P₂ | Plasma membrane and endocytic structures; also binds Akt and TAPP adaptors |
| PI(3)P | Early endosomes and autophagosomes; produced mainly by class III PI3K (Vps34) |

### The PI3K Family

Mammals have eight PI3K catalytic isoforms in three classes. Only class I enzymes generate PIP₃ in response to cell-surface receptors.

| Class | Catalytic subunit (gene) | Regulatory subunit (gene) | Preferred substrate | Main product | Representative functions |
| --- | --- | --- | --- | --- | --- |
| IA | p110α (*PIK3CA*), p110β (*PIK3CB*), p110δ (*PIK3CD*) | p85α/p55α/p50α (*PIK3R1*), p85β (*PIK3R2*), p55γ (*PIK3R3*) | PI(4,5)P₂ | PIP₃ | RTK and insulin signaling; p110δ is enriched in leukocytes |
| IB | p110γ (*PIK3CG*) | p101 (*PIK3R5*), p84/p87 (*PIK3R6*) | PI(4,5)P₂ | PIP₃ | GPCR signaling, myeloid chemotaxis |
| II | PI3K-C2α/β/γ (*PIK3C2A/B/G*) | None (monomeric) | PI, PI(4)P | PI(3)P, PI(3,4)P₂ | Membrane trafficking, endocytosis |
| III | Vps34 (*PIK3C3*) | Vps15 (*PIK3R4*) | PI | PI(3)P | Autophagy, endosomal sorting |

#### Domain Organization of Class IA PI3K

- **p110 catalytic subunit** (N→C): adaptor-binding domain (ABD), Ras-binding domain (RBD), C2 domain, helical domain, and kinase domain.
- **p85α regulatory subunit** (N→C): SH3 domain, breakpoint cluster region homology (BH) domain, N-terminal SH2 (nSH2), inter-SH2 coiled coil (iSH2), and C-terminal SH2 (cSH2).

The iSH2 coiled coil binds the p110 ABD and stabilizes the catalytic subunit. In the basal state, the nSH2 domain contacts the p110 helical and kinase domains and suppresses catalytic activity. The SH2 domains recognize phosphotyrosine motifs of the form pY-X-X-M.

### Activation of Class I PI3K

Class IA and IB enzymes are activated by several inputs, which can act together:

1. **Receptor tyrosine kinases (RTKs) and adaptors.** Ligand binding triggers RTK autophosphorylation. The receptor, or an adaptor such as IRS1/2 (insulin and IGF-1 receptors), Gab1, or the co-receptor HER3 (which has multiple pYXXM motifs), recruits p85 through its SH2 domains. Binding of the nSH2 domain to phosphotyrosine peptides relieves its inhibition of p110.
2. **Ras-GTP.** Ras binds the p110 RBD and contributes to membrane recruitment and activation, a route of crosstalk between the Ras–MAPK and PI3K pathways.
3. **GPCRs.** Gβγ subunits activate p110γ (with p101 or p84) and also contribute to p110β activation.
4. **Small GTPases and others.** Rac1 and Cdc42 can engage p110β. Cytokine receptors and immune receptors (BCR, TCR, CD19, CD28) recruit p110δ through adaptors.

Isoform preferences differ. In most cell types, p110α is the main isoform for insulin and growth factor signaling. p110β is important in PTEN-deficient tumors and in GPCR-coupled signaling. p110δ and p110γ dominate in leukocytes. Preferences are cell-context dependent and can vary.

### Termination of PIP₃ Signaling

| Enzyme | Reaction | Notes |
| --- | --- | --- |
| PTEN | PIP₃ → PI(4,5)P₂ (removes the 3-phosphate) | Tumor suppressor (*PTEN*, chromosome 10q23). Also has protein phosphatase activity. Regulated by C-terminal tail phosphorylation, PIP₂ binding, and oxidation |
| SHIP1 (*INPP5D*), SHIP2 (*INPPL1*) | PIP₃ → PI(3,4)P₂ (removes the 5-phosphate) | SHIP1 is hematopoietic. The PI(3,4)P₂ product can also bind and activate Akt |
| INPP4B / INPP4A | PI(3,4)P₂ → PI(3)P | Reported as tumor suppressors in some cancers |

PTEN opposes PI3K directly, so loss of PTEN raises steady-state PIP₃ and sustains Akt activation even without upstream receptor input.

### Akt (Protein Kinase B)

#### Isoforms and Structure

| Isoform | Gene | Key phosphorylation sites | Knockout mouse phenotype (summary) |
| --- | --- | --- | --- |
| AKT1 | *AKT1* | T308 / S473 | Growth retardation, increased apoptosis |
| AKT2 | *AKT2* | T309 / S474 | Insulin resistance and diabetes-like phenotype |
| AKT3 | *AKT3* | T305 / S472 | Reduced brain size |

Akt belongs to the AGC kinase family and has three regions:

- An N-terminal **PH domain** that binds PIP₃ and PI(3,4)P₂.
- A central **kinase domain** with an activation loop (containing Thr308 in AKT1).
- A C-terminal **regulatory tail** with a hydrophobic motif (containing Ser473) and a turn motif (Thr450).

In the inactive state, the PH domain packs against the kinase domain in an autoinhibited conformation.

#### Activation Mechanism

```mermaid
flowchart TD
    A["Inactive Akt (cytosol, PH domain autoinhibited)"] -->|"PIP3 or PI(3,4)P2 binds PH domain"| B["Membrane recruitment, conformational opening"]
    B -->|"PDK1 (also PIP3-bound) phosphorylates activation loop"| C["pT308 Akt (partially active)"]
    B -->|"mTORC2 phosphorylates hydrophobic motif"| D["pS473 Akt"]
    C --> E["pT308 + pS473 Akt (fully active)"]
    D --> E
    E -->|"Phosphorylates RxRxxS/T substrates"| F["Cytosolic and nuclear targets"]
    E -.->|"PP2A removes pT308, PHLPP removes pS473"| A
    G["PTEN / SHIP degrade PIP3"] -.->|"Releases Akt from membrane"| A
```

1. **Membrane recruitment.** PIP₃ binding to the Akt PH domain releases autoinhibition and brings Akt to the plasma membrane. Reported K63-linked ubiquitination (for example, by TRAF6 or the SKP2–SCF complex) has also been proposed to promote recruitment in some contexts.
2. **Thr308 phosphorylation.** PDK1, which has its own PIP₃-binding PH domain, phosphorylates the activation loop. This produces substantial kinase activity.
3. **Ser473 phosphorylation.** mTORC2 (a complex of the kinase mTOR with Rictor, mSin1, and mLST8) phosphorylates the hydrophobic motif, which further enhances activity. Other kinases, such as DNA-PK, can phosphorylate this site in specific settings, such as DNA damage.
4. **Turn motif phosphorylation.** Thr450 is phosphorylated during or shortly after translation and contributes to protein stability.
5. **Dephosphorylation.** PP2A removes the phosphate from Thr308, and PHLPP1/2 remove it from Ser473.

mTORC2 is a kinase complex that, in addition to Akt, phosphorylates SGK1 and PKC isoforms. It is regulated by growth factor signaling and by ribosome association, and it is relatively insensitive to acute rapamycin treatment.

### The Akt–mTORC1 Axis

mTORC1 (mTOR with Raptor, mLST8, and PRAS40) is a kinase complex that promotes anabolic growth. Akt activates it by two mechanisms:

- Phosphorylating **TSC2** (tuberin, part of the TSC1–TSC2 complex), which inhibits its GTPase-activating protein (GAP) activity toward the small GTPase **Rheb**. Rheb-GTP at the lysosomal surface then activates mTORC1.
- Phosphorylating **PRAS40** (Thr246), which relieves PRAS40-mediated inhibition of mTORC1.

mTORC1 activation additionally requires amino acid availability, sensed through the Rag GTPases, so growth factors and nutrients act as coincident inputs. Active mTORC1 phosphorylates **S6K1** and **4E-BP1**, increasing translation, ribosome biogenesis, and lipid synthesis, and suppressing autophagy.

### Akt Substrates and Cellular Outputs

| Substrate | Phosphorylation (typical) | Effect | Cellular outcome |
| --- | --- | --- | --- |
| GSK3α/β | Ser21 / Ser9 | Inhibition | Glycogen synthesis; stabilization of cyclin D1, β-catenin, c-Myc (for primed substrates) |
| FOXO1/3/4 | e.g., Thr24, Ser256, Ser319 (FOXO1) | 14-3-3 binding, nuclear exclusion | Reduced transcription of pro-apoptotic (*BIM*, *FASLG*), cell-cycle arrest (*CDKN1B*), gluconeogenic (*G6PC*, *PCK1*), and muscle atrophy (*FBXO32*, *TRIM63*) genes |
| TSC2 | Multiple (e.g., Ser939, Thr1462) | Inhibition of GAP activity | mTORC1 activation |
| PRAS40 | Thr246 | Release from Raptor | mTORC1 activation |
| BAD | Ser136 (human) | 14-3-3 sequestration | Reduced pro-apoptotic activity |
| MDM2 | Ser166, Ser186 | Nuclear entry, activation | Increased p53 degradation |
| p21 (CDKN1A) | Thr145 | Cytoplasmic localization | Reduced CDK inhibition in the nucleus |
| p27 (CDKN1B) | Thr157 | Cytoplasmic mislocalization | Cell-cycle progression |
| AS160 (TBC1D4) | Multiple | Inhibition of Rab-GAP activity | GLUT4 vesicle translocation, glucose uptake |
| PFKFB2, HK2, ACLY | Site-specific | Activation | Glycolysis and lipogenesis |
| eNOS | Ser1177 (human) | Activation | Nitric oxide production, vasodilation |
| Caspase-9 | Ser196 (human; reported) | Inhibition | Reduced apoptosis; this site is not conserved in rodents |

The net outputs are:

- **Survival:** inhibition of BAD, FOXO-driven apoptotic genes, and caspase-9; activation of MDM2.
- **Growth:** mTORC1 activation, increased nutrient uptake and biosynthesis.
- **Proliferation:** GSK3 inhibition, relief of p21/p27 inhibition, and FOXO exclusion.
- **Metabolism:** glucose uptake, glycolysis, glycogen and lipid synthesis, and suppression of hepatic gluconeogenesis.

### Feedback Loops and Crosstalk

```mermaid
flowchart LR
    RTK["RTK / Insulin receptor"] --> IRS["IRS proteins"]
    IRS --> PI3K["PI3K"]
    PI3K --> AKT["Akt"]
    AKT --> mTORC1["mTORC1"]
    mTORC1 --> S6K1["S6K1"]
    S6K1 -.->|"Ser phosphorylation, reduces IRS function"| IRS
    mTORC1 -.->|"Stabilizes Grb10, which inhibits receptor"| RTK
    AKT -.->|"Inhibits FOXO"| FOXO["FOXO"]
    FOXO -->|"Induces receptor expression (HER3, IGF1R, INSR)"| RTK
    RAS["Ras - MAPK"] -->|"Ras-GTP binds p110"| PI3K
    RAS -.->|"Parallel growth signal"| mTORC1
```

- **S6K1–IRS feedback.** Active S6K1 phosphorylates IRS1 on serine residues, which reduces its coupling to the insulin receptor and to PI3K. mTORC1 also phosphorylates and stabilizes Grb10, which dampens receptor signaling. Inhibiting mTORC1 with rapamycin analogs (rapalogs) relieves this feedback and can increase PI3K and Akt activity. This is a rationale for combination or dual-pathway inhibition.
- **FOXO-driven compensation.** When Akt or PI3K is inhibited, nuclear FOXO increases expression of receptors such as HER3, IGF1R, and the insulin receptor, partially restoring pathway activity.
- **Ras–MAPK crosstalk.** Ras directly engages p110, and both pathways can converge on mTORC1 and on shared transcriptional targets. Inhibition of one pathway can increase activity in the other.
- **PIP₃ effectors beyond Akt.** PIP₃ also recruits Btk/Tec-family kinases (lymphocyte signaling), Rac/Arf GEFs (for example, P-Rex1, Tiam1, and cytohesins), and others. PDK1 phosphorylates additional AGC kinases (SGK, S6K, RSK, PKC isoforms), so some PI3K-dependent responses are Akt-independent. SGK1 shares substrate preferences with Akt and can contribute to resistance to Akt inhibition.

### Physiological Roles

#### Insulin Action and Glucose Homeostasis

Insulin binds its receptor, which phosphorylates IRS1/2. IRS proteins recruit p85–p110α, and PIP₃ production activates Akt (largely Akt2 in insulin-responsive tissues). Tissue-specific outcomes include:

- **Skeletal muscle and adipose:** AS160 phosphorylation allows GLUT4 storage vesicles to translocate to the plasma membrane, increasing glucose uptake.
- **Liver:** FOXO1 exclusion suppresses gluconeogenic genes, GSK3 inhibition promotes glycogen synthesis, and SREBP-1c activation promotes lipogenesis.
- **Insulin resistance:** impaired signaling through IRS–PI3K–Akt (for example, via serine phosphorylation of IRS proteins) is a core feature of type 2 diabetes. Selective insulin resistance, in which some hepatic outputs are blunted while others persist, is a recognized concept, though mechanistic details are still debated.

#### Immune Cells and Chemotaxis

- p110δ is central to B-cell and T-cell receptor signaling. Hyperactivating variants cause activated PI3K delta syndrome (APDS).
- p110γ mediates GPCR-driven neutrophil and macrophage chemotaxis.
- In *Dictyostelium* and neutrophils, PIP₃ accumulates at the leading edge while PTEN localizes to the trailing edge, a classic example of PIP₃ establishing cell polarity.

#### Growth, Development, and Aging

The insulin/IGF-like signaling pathway is conserved in model organisms:

| Organism | Insulin/IGF receptor | PI3K | Akt | FOXO | PTEN |
| --- | --- | --- | --- | --- | --- |
| *C. elegans* | *daf-2* | *age-1* | *akt-1/2* | *daf-16* | *daf-18* |
| *Drosophila* | InR | Dp110 | dAkt | dFOXO | dPTEN |
| Mammals | INSR / IGF1R | p110/p85 | AKT1–3 | FOXO1/3/4 | PTEN |

Reduced signaling extends lifespan in worms and flies through FOXO-dependent programs. Whether the same relationships hold in mammals is more complex and context dependent.

### Pathway Alterations in Disease

#### Cancer

| Alteration | Mechanism | Typical settings |
| --- | --- | --- |
| *PIK3CA* hotspot mutations (E542K, E545K in the helical domain; H1047R in the kinase domain) | Gain of function: helical-domain mutations disrupt nSH2 inhibitory contacts; H1047R enhances membrane binding | Breast (especially HR-positive), endometrial, colorectal, head and neck, and others |
| *PIK3R1* mutations | Loss of p85α inhibitory or PTEN-stabilizing function | Endometrial, glioblastoma, and others |
| *PTEN* loss (mutation, deletion, silencing) | Elevated PIP₃, sustained Akt signaling | Endometrial, prostate, glioblastoma, and many others |
| *AKT1* E17K | PH-domain mutation that enhances membrane association | Breast, others; also mosaic in Proteus syndrome |
| RTK amplification or activation (EGFR, HER2, IGF1R, MET) | Increased upstream drive | Many carcinomas |
| *INPP4B* loss | Persistent PI(3,4)P₂ signaling | Subsets of breast and other cancers |

Alteration frequencies vary by tumor type and cohort, and published estimates differ. Many tumors carry multiple pathway alterations, and the amplitude of pathway output affects therapeutic sensitivity.

#### Hereditary and Developmental Disorders

| Disorder | Gene / mechanism | Features |
| --- | --- | --- |
| PTEN hamartoma tumor syndrome (including Cowden syndrome) | Germline *PTEN* loss-of-function | Hamartomas, macrocephaly, increased cancer risk |
| PIK3CA-related overgrowth spectrum (PROS) | Mosaic activating *PIK3CA* mutations | Segmental overgrowth, vascular malformations |
| Proteus syndrome | Mosaic *AKT1* E17K | Progressive asymmetric overgrowth |
| Activated PI3Kδ syndrome (APDS) | Gain-of-function *PIK3CD* (for example, E1021K) or loss-of-function *PIK3R1* | Immune dysregulation, recurrent infections, lymphoproliferation |
| Severe insulin resistance | Dominant-negative *AKT2* variants (for example, R274H) | Insulin resistance, diabetes |

### Therapeutic Targeting

| Class | Agent (examples) | Target | Notes |
| --- | --- | --- | --- |
| α-selective PI3K inhibitor | Alpelisib | p110α | Approved (with fulvestrant) for PIK3CA-mutated HR-positive/HER2-negative advanced breast cancer; a related formulation is approved for PROS |
| α-selective PI3K inhibitor | Inavolisib | p110α | Approved in combination regimens for PIK3CA-mutated, endocrine-resistant HR-positive/HER2-negative breast cancer |
| δ or δ/γ PI3K inhibitors | Idelalisib, duvelisib, leniolisib | p110δ (± γ) | Idelalisib and duvelisib in B-cell malignancies; leniolisib for APDS |
| Pan-PI3K inhibitors | Buparlisib, copanlisib | Class I isoforms | Limited by toxicity; copanlisib was withdrawn after initial accelerated approval |
| ATP-competitive Akt inhibitors | Capivasertib, ipatasertib | AKT1–3 | Capivasertib is approved (with fulvestrant) for HR-positive/HER2-negative breast cancer with PIK3CA, AKT1, or PTEN alterations |
| Allosteric Akt inhibitors | MK-2206, miransertib | PH–kinase interface | Investigational |
| mTORC1 inhibitors (rapalogs) | Sirolimus, everolimus, temsirolimus | mTORC1 (via FKBP12) | Used in transplantation, renal cell carcinoma, TSC-related tumors, and breast cancer |
| Mutant-selective PI3Kα inhibitors | RLY-2608, STX-478 | Mutant p110α | Investigational; clinical status may have changed |

Regulatory approvals, withdrawals, and indications change over time. Verify current status against up-to-date prescribing information.

**On-target toxicities.** PI3Kα and Akt inhibitors commonly cause hyperglycemia (because insulin signaling is blocked in muscle, adipose, and liver, with compensatory hyperinsulinemia that can itself reactivate pathway signaling in tumors), rash, and diarrhea. PI3Kδ inhibitors are associated with immune-mediated toxicities such as colitis, pneumonitis, hepatotoxicity, and infections.

**Mechanisms of resistance.** Documented or proposed mechanisms include:

- Loss of PTEN or upregulation of p110β.
- Feedback receptor upregulation through FOXO.
- Activation of parallel pathways (MAPK, SGK1, PIM kinases).
- Secondary mutations in the target kinase.
- Hyperinsulinemia-driven reactivation after PI3K inhibition.

### Experimental Methods

| Approach | What it measures | Notes |
| --- | --- | --- |
| Immunoblot for pAkt (S473, T308) and total Akt | Akt activation state | Include phosphatase inhibitors in lysis buffer; the two sites can respond independently |
| Immunoblot for pS6 (S235/236, S240/244), p4E-BP1, pPRAS40 (T246), pGSK3 (S9), pFOXO | Downstream pathway activity | pS6 can also be influenced by ERK–RSK and amino acid signaling |
| PIP₃ biosensors (GFP-tagged Akt-PH or Btk-PH), TIRF microscopy | Real-time PIP₃ dynamics at the membrane | Reporter overexpression can buffer PIP₃ |
| FRET-based Akt activity reporters (for example, AktAR-type reporters) | Live-cell kinase activity | Reflect Akt-family substrate phosphorylation |
| Lipid mass assays, mass spectrometry of phosphoinositides | Absolute PIP₃/PIP₂ levels | Technically demanding because of low PIP₃ abundance |
| *In vitro* lipid kinase assays | PI3K enzymatic activity and inhibitor potency | Use PIP₂-containing liposomes or lipid micelles |
| Pharmacological inhibitors | Pathway dependence | Wortmannin (covalent, ATP-site lysine) and LY294002 (reversible, ATP-competitive; also inhibits other targets) are classic tools; use isoform-selective modern compounds where possible |
| Genetic approaches (CRISPR knockout, conditional alleles, knock-in hotspot mutants) | Isoform-specific roles | Compensation between isoforms is common |
| Tumor sequencing (NGS, digital PCR), IHC for PTEN | Patient stratification | Alterations can be subclonal |

Common pitfalls include comparing pAkt without normalizing to total Akt, interpreting a single timepoint (pAkt kinetics typically peak within minutes of growth factor stimulation and then decline, varying by cell type), failing to serum-starve before stimulation experiments, and assuming that Akt phosphorylation always equals PI3K dependence.

### Worked Examples

**Example 1: Quantitative effect of PTEN dosage on Akt activation (toy model)**

Assume PIP₂ is a constant, abundant pool and PIP₃ is removed by first-order phosphatase activity. Then

$$\frac{d[\text{PIP}_3]}{dt} = D - k_{\text{deg}}[\text{PIP}_3], \qquad [\text{PIP}_3]_{ss} = \frac{D}{k_{\text{deg}}}$$

where $D$ is the PI3K-driven production rate and $k_{\text{deg}}$ is the combined PTEN and SHIP degradation rate constant. Fractional Akt activation is approximated by a Hill function of PIP₃:

$$f_{\text{Akt}} = \frac{[\text{PIP}_3]^{n}}{K^{n} + [\text{PIP}_3]^{n}}$$

With $D = 1$, $K = 1$, $n = 2$ (all in arbitrary units), the steady-state values are:

| Condition | $k_{\text{deg}}$ | $[\text{PIP}_3]_{ss}$ | $f_{\text{Akt}}$ | Signal half-life $\ln 2 / k_{\text{deg}}$ |
| --- | --- | --- | --- | --- |
| Normal PTEN | 1.0 | 1.0 | 0.500 | 0.69 |
| PTEN heterozygous (50%) | 0.5 | 2.0 | 0.800 | 1.39 |
| Severe PTEN loss (10% activity) | 0.1 | 10.0 | 0.990 | 6.93 |

A modest reduction in phosphatase activity therefore produces a large increase in steady-state Akt activation and a prolonged signal. This simple model illustrates why even partial PTEN loss can be oncogenic. It omits PIP₂ depletion, feedback loops, spatial organization, and multiple pools, and the parameters are illustrative, not measured.

```python
import numpy as np
from scipy.integrate import solve_ivp

def simulate(k_deg, drive=1.0, K=1.0, n=2, t_end=200.0):
    # d[PIP3]/dt = drive - k_deg * [PIP3]   (PIP2 pool assumed constant)
    sol = solve_ivp(lambda t, y: [drive - k_deg * y[0]], (0, t_end), [0.0],
                    rtol=1e-8, atol=1e-10)
    pip3 = sol.y[0, -1]
    f_active = pip3**n / (K**n + pip3**n)
    return pip3, f_active

for label, k in [("PTEN 100%", 1.0), ("PTEN 50%", 0.5), ("PTEN 10%", 0.1)]:
    pip3, f = simulate(k)
    print(f"{label:10s}  PIP3_ss = {pip3:6.3f}  active Akt fraction = {f:5.3f}")
```

**Output**



```
PTEN 100%   PIP3_ss =  1.000  active Akt fraction = 0.500
PTEN 50%    PIP3_ss =  2.000  active Akt fraction = 0.800
PTEN 10%    PIP3_ss = 10.000  active Akt fraction = 0.990
```

(Values at the final digit may differ slightly with solver tolerances.)

**Example 2: Interpreting immunoblot patterns**

| Observation | Plausible interpretation |
| --- | --- |
| ↑ pAkt S473 and T308, ↑ pS6, PTEN absent | Constitutive PIP₃ signaling from PTEN loss |
| ↓ pAkt after a PI3Kα inhibitor, ↑ pAkt at a later time point | Feedback relief or compensatory receptor upregulation (FOXO-mediated) |
| ↑ pAkt S473 but low pT308 | Dominant mTORC2 input or limited PDK1 or PIP₃ signaling |
| ↓ pS6 with rapalog, ↑ pAkt S473 | Relief of S6K1–IRS negative feedback |
| ↑ pAkt in a cell line with wild-type PIK3CA and PTEN | Upstream RTK activation, Ras-driven p110 activation, or other regulators; examine receptors and Ras status |

Interpretations are hypotheses that require confirmation with orthogonal assays, and cell-type context can change the pattern.

### Conclusion

The PI3K–Akt pathway converts receptor signals into a membrane lipid message (PIP₃), which is read by PH domain proteins such as PDK1 and Akt. Akt, activated by sequential phosphorylation at Thr308 and Ser473, regulates a broad substrate network that controls growth through mTORC1, survival through FOXO, BAD, and MDM2, proliferation through GSK3 and CDK inhibitors, and metabolism through AS160 and glycolytic and lipogenic enzymes. Tight control by PTEN, SHIP, and phosphatases for Akt keeps the signal transient, whereas negative and compensatory feedback loops shape its amplitude and complicate pharmacological inhibition. Dysregulation underlies cancer, overgrowth syndromes, immune disorders, and insulin resistance, and a growing set of isoform-selective PI3K, Akt, and mTOR inhibitors target it. Details of isoform use, feedback strength, and drug response vary by tissue, species, and genetic context.

**Related Topics**

- Receptor tyrosine kinase signaling and adaptor proteins
- Insulin signaling and glucose homeostasis
- mTORC1 and mTORC2 regulation
- Ras–MAPK/ERK signaling and pathway crosstalk
- Phosphoinositide metabolism and lipid-binding domains
- FOXO transcription factors, aging, and stress responses
- Apoptosis and the Bcl-2 family
- Tumor suppressors (PTEN, TSC1/2, p53) and oncogenic signaling
- PI3K in immune signaling and primary immunodeficiencies
- Targeted therapy resistance and combination strategies
- Systems biology and mathematical modeling of signaling networks
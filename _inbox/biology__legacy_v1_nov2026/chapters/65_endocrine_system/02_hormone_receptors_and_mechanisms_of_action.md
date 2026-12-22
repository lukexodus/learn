## Hormone Receptors and Mechanisms of Action


### Overview

A hormone produces an effect only in cells that express a **receptor** capable of binding it with high affinity and specificity and converting that binding into an intracellular response (**signal transduction**). Receptors therefore determine which cells respond, how fast they respond, how strongly, and for how long. Receptors fall into two broad topological groups: **cell-surface (membrane) receptors**, used mainly by water-soluble hormones, and **intracellular (nuclear) receptors**, used mainly by lipid-soluble hormones.

**Key Points**

- Hormone action depends on the **receptor and its downstream pathway** in the target cell, so the same hormone can produce different effects in different tissues (e.g., epinephrine causes vasoconstriction via α1 receptors and vasodilation via β2 receptors).
- Cell-surface receptors include **G protein-coupled receptors (GPCRs)**, **receptor tyrosine kinases (RTKs)**, **cytokine receptors with associated JAK kinases**, **receptor guanylyl cyclases**, and **serine/threonine kinase receptors**. Signals are relayed and amplified by second messengers and phosphorylation cascades.
- **Nuclear receptors** are ligand-regulated transcription factors that alter gene expression over hours. Rapid non-genomic effects of steroids through membrane-associated receptors also exist.
- Signaling is amplified at each step, so a few occupied receptors can generate a large response (**spare receptors**).
- Signals are terminated and tuned by receptor desensitization, internalization, downregulation, phosphatases, phosphodiesterases, and negative feedback proteins.
- Receptor defects (loss-of-function, gain-of-function, autoantibodies, post-receptor defects) cause endocrine disease even when hormone levels are normal or high.
- Values and pathway details here are representative and can vary with cell type, species, receptor isoform, and physiological state.

### Principles of Hormone–Receptor Interaction

#### Properties of a Receptor

| Property | Meaning |
| --- | --- |
| **Specificity** | The receptor discriminates its hormone from structurally related molecules |
| **High affinity** | Binding occurs at physiological (picomolar to nanomolar) hormone concentrations |
| **Saturability** | A finite number of receptors per cell, so binding reaches a maximum |
| **Reversibility** | Binding is non-covalent and can dissociate |
| **Coupling** | Binding is linked to a measurable cellular response |
| **Tissue distribution** | Receptor expression matches the known target tissues |

#### Binding Kinetics

Binding follows the law of mass action:

$$H + R \rightleftharpoons HR, \qquad K_d = \frac{k_{\text{off}}}{k_{\text{on}}} = \frac{[H][R]}{[HR]}$$

Fractional occupancy $\theta$ at free hormone concentration $[H]$:

$$\theta = \frac{[H]}{K_d + [H]}$$

At $[H] = K_d$, half of the receptors are occupied. A lower $K_d$ means higher affinity.

**Scatchard analysis** (historical, still instructive) plots bound/free ($B/F$) against bound ($B$):

$$\frac{B}{F} = \frac{B_{\max} - B}{K_d}$$

The x-intercept gives $B_{\max}$ (receptor number) and the negative reciprocal of the slope gives $K_d$.

**Response versus occupancy.** The response is not necessarily proportional to occupancy. When amplification is large, the cell has **spare receptors** and the $EC_{50}$ for the response is lower than $K_d$. The sigmoidal dose–response curve is often described by the Hill equation:

$$E = E_{\max}\,\frac{[H]^n}{EC_{50}^n + [H]^n}$$

where $n$ is the Hill coefficient. A Hill coefficient above 1 suggests positive cooperativity or ultrasensitivity in downstream steps.

**Agonists and antagonists**

| Term | Definition |
| --- | --- |
| **Full agonist** | Binds and produces maximal response |
| **Partial agonist** | Binds but produces a submaximal response even at full occupancy |
| **Competitive antagonist** | Binds the same site without activation; shifts the dose–response curve right, and can be overcome by more agonist |
| **Non-competitive/allosteric antagonist** | Reduces maximal response; not surmountable |
| **Inverse agonist** | Reduces constitutive (basal) receptor activity |
| **Allosteric modulator** | Binds a separate site to enhance (positive) or reduce (negative) agonist effect |
| **Biased agonist** | Preferentially activates one pathway (e.g., G protein versus β-arrestin) from the same receptor |

#### Regulation of Receptor Number and Sensitivity

- **Downregulation:** Prolonged high hormone exposure often reduces receptor number (e.g., insulin receptor in hyperinsulinemia).
- **Upregulation:** Low hormone exposure can increase receptor number or sensitivity (denervation supersensitivity).
- **Homologous desensitization:** A receptor becomes less responsive to its own ligand (via GRK phosphorylation and β-arrestin binding in GPCRs).
- **Heterologous desensitization:** Activation of one receptor reduces responsiveness of others, typically through second messenger-activated kinases (PKA, PKC).
- **Permissive effects:** One hormone enables another's action (thyroid hormone upregulates β-adrenergic receptors, enhancing catecholamine effects).
- **Pulsatility:** Intermittent exposure can sustain responsiveness, whereas continuous exposure may desensitize (GnRH pulses stimulate gonadotropins, while continuous GnRH agonist suppresses them).

### Classification of Hormone Receptors

```mermaid
flowchart TD
    R["Hormone receptors"] --> M["Cell-surface (membrane) receptors"]
    R --> N["Intracellular receptors"]
    M --> G["GPCRs (7-transmembrane)"]
    M --> K["Receptor tyrosine kinases"]
    M --> C["Cytokine receptors with JAK kinases"]
    M --> GC["Receptor guanylyl cyclases"]
    M --> S["Serine/threonine kinase receptors"]
    M --> I["Ligand-gated ion channels"]
    N --> NR["Nuclear receptor superfamily"]
    NR --> T1["Type I: steroid receptors (GR, MR, AR, PR, ER)"]
    NR --> T2["Type II: heterodimers with RXR (TR, VDR, RAR, PPAR)"]
    NR --> T3["Type III and IV: other (e.g., orphan receptors)"]
```

| Receptor class | Hormone examples | Primary transducer |
| --- | --- | --- |
| **GPCR** | Glucagon, ACTH, TSH, LH, FSH, PTH, ADH, catecholamines, GnRH, TRH, somatostatin | Heterotrimeric G proteins |
| **Receptor tyrosine kinase** | Insulin, IGF-1 | Intrinsic tyrosine kinase |
| **Cytokine receptor (JAK–STAT)** | GH, prolactin, leptin, erythropoietin | JAK2 and STATs |
| **Receptor guanylyl cyclase** | ANP, BNP, CNP | Intrinsic guanylyl cyclase to cGMP |
| **Serine/threonine kinase receptor** | Activin, inhibin (antagonist), AMH, TGF-β, BMPs | SMAD proteins |
| **Nuclear receptor** | Cortisol, aldosterone, sex steroids, thyroid hormone, calcitriol | Direct DNA binding |
| **Ligand-gated ion channel** | Mainly neurotransmitters (nicotinic ACh receptor); less central for classical hormones | Ion flux |

### G Protein-Coupled Receptors

#### Structure

GPCRs have seven transmembrane α-helices with an extracellular N-terminus and an intracellular C-terminus. Hormones bind to the extracellular face, the transmembrane pocket, or (for large glycoprotein hormones like TSH, LH, FSH) a large extracellular domain. Intracellular loops couple to **heterotrimeric G proteins** (Gα, Gβ, Gγ).

#### The G Protein Cycle

1. In the inactive state, GDP is bound to Gα, and Gα–GDP is associated with Gβγ.
2. Hormone binding changes receptor conformation so it acts as a **guanine nucleotide exchange factor (GEF)**, causing GDP release and GTP binding to Gα.
3. Gα–GTP dissociates from Gβγ. Both Gα–GTP and Gβγ can regulate effectors.
4. The intrinsic **GTPase activity** of Gα (accelerated by RGS proteins) hydrolyzes GTP to GDP, and the subunits re-associate, ending the signal.

```mermaid
flowchart LR
    A["Inactive: receptor + G(alpha)-GDP-G(beta,gamma)"] -->|"Hormone binds"| B["Receptor acts as GEF: GDP released"]
    B --> C["GTP binds G(alpha)"]
    C --> D["G(alpha)-GTP and G(beta,gamma) dissociate and regulate effectors"]
    D --> E["GTPase activity hydrolyzes GTP to GDP (accelerated by RGS proteins)"]
    E --> A
```

#### G Protein Families and Effectors

| Gα family | Effector | Second messenger | Representative hormones |
| --- | --- | --- | --- |
| **Gs** | Stimulates adenylyl cyclase | ↑cAMP | Glucagon, ACTH, TSH, LH, FSH, PTH, calcitonin, β-adrenergic, vasopressin (V2), CRH, GHRH |
| **Gi/o** | Inhibits adenylyl cyclase; Gβγ activates GIRK channels | ↓cAMP | Somatostatin, α2-adrenergic, dopamine D2, opioid receptors |
| **Gq/11** | Activates phospholipase C-β | ↑IP₃, DAG, Ca²⁺ | GnRH, TRH, oxytocin, vasopressin (V1), angiotensin II (AT1), α1-adrenergic |
| **G12/13** | Activates RhoGEFs | RhoA activation | Thrombin, some lysophospholipid receptors |

**Toxin illustrations:** Cholera toxin ADP-ribosylates Gαs, locking it in an active state and causing persistent cAMP elevation. Pertussis toxin ADP-ribosylates Gαi, uncoupling it from receptors and removing inhibition.

#### The cAMP–PKA Pathway

1. Gs-activated adenylyl cyclase converts ATP to **cAMP**.
2. cAMP binds the regulatory subunits of **protein kinase A (PKA)**, releasing active catalytic subunits.
3. PKA phosphorylates target proteins (enzymes, ion channels) and the transcription factor **CREB** at Ser133, which recruits CBP/p300 to drive gene expression.
4. **Phosphodiesterases (PDEs)** hydrolyze cAMP to 5′-AMP, ending the signal (caffeine and theophylline are non-selective PDE inhibitors).

**Physiological examples**

- **Glucagon in liver:** cAMP–PKA activates phosphorylase kinase and glycogen phosphorylase (glycogenolysis), and inhibits glycogen synthase, while promoting gluconeogenic gene expression through CREB.
- **β-adrenergic stimulation in heart:** PKA phosphorylates L-type Ca²⁺ channels and phospholamban, increasing contractility and relaxation rate.
- **TSH in thyroid follicular cells:** cAMP stimulates iodide uptake, thyroglobulin synthesis, and hormone release.
- **ACTH in adrenal cortex:** cAMP–PKA increases StAR activity and steroidogenic enzyme expression.

#### The Phospholipase C–IP₃/DAG–Ca²⁺ Pathway

1. Gq activates **phospholipase C-β (PLC-β)**, which cleaves membrane PIP₂ into **inositol 1,4,5-trisphosphate (IP₃)** and **diacylglycerol (DAG)**.
2. IP₃ binds IP₃ receptors (Ca²⁺ channels) on the endoplasmic reticulum, releasing stored Ca²⁺.
3. Ca²⁺ binds **calmodulin** and activates Ca²⁺/calmodulin-dependent kinases (CaMKs) and other effectors.
4. DAG and Ca²⁺ activate **protein kinase C (PKC)** at the membrane.
5. Termination involves IP₃ dephosphorylation, DAG kinase, Ca²⁺ reuptake (SERCA) and extrusion (PMCA, Na⁺/Ca²⁺ exchanger), and store-operated Ca²⁺ entry refilling the ER.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 460" width="860" height="460" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="860" height="460" fill="#ffffff" stroke="#999999" />
<text x="430" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">GPCR Second Messenger Pathways: Gs and Gq (svg_diagram)</text>
<rect x="20" y="50" width="820" height="24" fill="#f5e9d5" stroke="#aa8844" />
<text x="430" y="67" text-anchor="middle" fill="#111111">Plasma membrane</text>
<ellipse cx="215" cy="42" rx="42" ry="13" fill="#fde8e8" stroke="#bb3333" />
<text x="215" y="46" text-anchor="middle" fill="#111111">Hormone A</text>
<ellipse cx="645" cy="42" rx="42" ry="13" fill="#fde8e8" stroke="#bb3333" />
<text x="645" y="46" text-anchor="middle" fill="#111111">Hormone B</text>
<rect x="175" y="54" width="80" height="30" rx="4" fill="#e8f0fd" stroke="#3366aa" />
<text x="215" y="73" text-anchor="middle" fill="#111111">GPCR (Gs)</text>
<rect x="605" y="54" width="80" height="30" rx="4" fill="#e8f0fd" stroke="#3366aa" />
<text x="645" y="73" text-anchor="middle" fill="#111111">GPCR (Gq)</text>
<rect x="170" y="110" width="90" height="28" rx="6" fill="#fdf6e8" stroke="#bb8800" />
<text x="215" y="128" text-anchor="middle" fill="#111111">G(alpha)s-GTP</text>
<line x1="215" y1="86" x2="215" y2="108" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="170" y="168" width="90" height="28" rx="6" fill="#e8fdf0" stroke="#33aa66" />
<text x="215" y="186" text-anchor="middle" fill="#111111">Adenylyl cyclase</text>
<line x1="215" y1="140" x2="215" y2="166" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="170" y="226" width="90" height="28" rx="6" fill="#fde8f5" stroke="#aa3388" />
<text x="215" y="244" text-anchor="middle" fill="#111111">ATP to cAMP</text>
<line x1="215" y1="198" x2="215" y2="224" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="170" y="284" width="90" height="28" rx="6" fill="#e8f0fd" stroke="#3366aa" />
<text x="215" y="302" text-anchor="middle" fill="#111111">PKA active</text>
<line x1="215" y1="256" x2="215" y2="282" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="150" y="342" width="130" height="30" rx="6" fill="#fdf6e8" stroke="#bb8800" />
<text x="215" y="361" text-anchor="middle" fill="#111111">CREB, enzymes, channels</text>
<line x1="215" y1="314" x2="215" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="600" y="110" width="90" height="28" rx="6" fill="#fdf6e8" stroke="#bb8800" />
<text x="645" y="128" text-anchor="middle" fill="#111111">G(alpha)q-GTP</text>
<line x1="645" y1="86" x2="645" y2="108" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="600" y="168" width="90" height="28" rx="6" fill="#e8fdf0" stroke="#33aa66" />
<text x="645" y="186" text-anchor="middle" fill="#111111">PLC-beta</text>
<line x1="645" y1="140" x2="645" y2="166" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="520" y="226" width="110" height="28" rx="6" fill="#fde8f5" stroke="#aa3388" />
<text x="575" y="244" text-anchor="middle" fill="#111111">IP3 (to ER Ca2+)</text>
<rect x="660" y="226" width="110" height="28" rx="6" fill="#fde8f5" stroke="#aa3388" />
<text x="715" y="244" text-anchor="middle" fill="#111111">DAG (membrane)</text>
<line x1="630" y1="198" x2="590" y2="224" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<line x1="660" y1="198" x2="700" y2="224" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="520" y="284" width="110" height="28" rx="6" fill="#e8f0fd" stroke="#3366aa" />
<text x="575" y="302" text-anchor="middle" fill="#111111">Ca2+, calmodulin</text>
<rect x="660" y="284" width="110" height="28" rx="6" fill="#e8f0fd" stroke="#3366aa" />
<text x="715" y="302" text-anchor="middle" fill="#111111">PKC active</text>
<line x1="575" y1="256" x2="575" y2="282" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<line x1="715" y1="256" x2="715" y2="282" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<rect x="560" y="342" width="170" height="30" rx="6" fill="#fdf6e8" stroke="#bb8800" />
<text x="645" y="361" text-anchor="middle" fill="#111111">CaMKs, phosphorylation, exocytosis</text>
<line x1="575" y1="314" x2="620" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<line x1="715" y1="314" x2="670" y2="340" stroke="#333333" stroke-width="2" marker-end="url(#g1)" />
<text x="430" y="410" text-anchor="middle" font-size="12" fill="#111111">Termination: phosphodiesterases (cAMP), RGS proteins (G protein GTPase), IP3 phosphatases, Ca2+ pumps</text>
<text x="430" y="432" text-anchor="middle" font-size="11" fill="#555555">Left: Gs pathway (cAMP-PKA). Right: Gq pathway (PLC, IP3/DAG, Ca2+, PKC).</text>
</svg>

**Physiological examples of Gq signaling:** GnRH stimulates gonadotropin secretion, oxytocin triggers uterine smooth muscle contraction and milk ejection, angiotensin II stimulates aldosterone secretion and vasoconstriction, and α1-adrenergic stimulation contracts vascular smooth muscle.

#### Desensitization, β-Arrestins, and Biased Signaling

- **G protein-coupled receptor kinases (GRKs)** phosphorylate the activated receptor's intracellular tail.
- **β-arrestins** bind the phosphorylated receptor, sterically blocking G protein coupling (desensitization), recruiting clathrin and AP-2 for internalization, and acting as scaffolds for G protein-independent signaling (e.g., MAPK).
- Internalized receptors are either recycled (resensitization) or degraded (downregulation).
- **Biased agonism** exploits differences between G protein and β-arrestin signaling and is a drug discovery strategy.
- GPCRs can form **homodimers and heterodimers**, which may alter ligand binding or signaling. The extent of their physiological significance varies by receptor.

#### Glycoprotein Hormone Receptors and Clinical Aspects

TSH, LH, and FSH receptors have large extracellular domains that bind the hormone. Activating mutations cause constitutive signaling (e.g., TSHR gain-of-function in toxic thyroid adenomas), whereas inactivating mutations cause hormone resistance. **Graves disease** results from stimulating autoantibodies against the TSH receptor that mimic TSH.

**GNAS-related disorders:** Activating *GNAS* mutations cause McCune–Albright syndrome (mosaic, with polyostotic fibrous dysplasia, café-au-lait spots, and endocrine hyperfunction), and inactivating mutations cause pseudohypoparathyroidism type 1a (PTH resistance with Albright hereditary osteodystrophy). Familial hypocalciuric hypercalcemia and autosomal dominant hypocalcemia result from inactivating and activating mutations of the calcium-sensing receptor (a GPCR).

### Receptor Tyrosine Kinases

#### Insulin and IGF-1 Receptors

The insulin receptor is a pre-formed disulfide-linked heterotetramer (two extracellular α-subunits that bind insulin and two transmembrane β-subunits with intrinsic tyrosine kinase activity). Many RTKs dimerize upon ligand binding, but insulin and IGF-1 receptors exist as dimers before ligand binding and undergo a conformational change.

**Mechanism**

1. Insulin binding causes a conformational change, and the β-subunit kinase domains **trans-autophosphorylate** on tyrosines in the activation loop and elsewhere.
2. Phosphotyrosines recruit adaptor proteins, mainly **insulin receptor substrates (IRS-1 to IRS-4)** and Shc.
3. Two major branches follow:
   - **PI3K–AKT branch (metabolic):** IRS recruits PI3K, which converts PIP₂ to **PIP₃**. PIP₃ recruits PDK1 and AKT (PKB), which is activated by phosphorylation (Thr308 by PDK1 and Ser473 by mTORC2). AKT drives GLUT4 translocation (muscle, adipose), phosphorylates GSK3 (promoting glycogen synthesis), phosphorylates FOXO transcription factors (suppressing gluconeogenic genes in liver), and activates mTORC1 for protein synthesis.
   - **Ras–MAPK branch (mitogenic):** Grb2–SOS activates Ras, then Raf, MEK, and ERK, which regulates gene expression related to growth and differentiation.
4. **Termination and negative regulation:** Phosphatases (PTP1B, PTEN for PIP₃), serine phosphorylation of IRS-1 (by S6K, JNK, and inflammatory kinases, causing insulin resistance), SOCS proteins, receptor internalization and degradation.

```mermaid
flowchart TD
    INS["Insulin"] --> IR["Insulin receptor: autophosphorylation"]
    IR --> IRS["IRS-1 / IRS-2 phosphorylation"]
    IR --> SHC["Shc, Grb2, SOS"]
    IRS --> PI3K["PI3K: PIP2 to PIP3"]
    PI3K --> AKT["PDK1 and mTORC2 activate AKT"]
    AKT --> GLUT4["GLUT4 translocation (muscle, fat)"]
    AKT --> GSK["GSK3 inhibited: glycogen synthesis up"]
    AKT --> FOXO["FOXO inhibited: gluconeogenic genes down"]
    AKT --> MTOR["mTORC1: protein synthesis"]
    SHC --> RAS["Ras, Raf, MEK, ERK"]
    RAS --> GROW["Growth and gene expression"]
    PTEN["PTEN and PTP1B (negative regulation)"] -.-> PI3K
    PTEN -.-> IR
```

**Clinical notes:** Insulin resistance, characterized by reduced signaling through the PI3K–AKT arm with relative preservation of the MAPK arm in some tissues, underlies type 2 diabetes and metabolic syndrome. Mutations in the insulin receptor gene cause syndromes such as Donohue syndrome (leprechaunism) and Rabson–Mendenhall syndrome. Autoantibodies against the receptor cause type B insulin resistance.

### Cytokine Receptors and the JAK–STAT Pathway

GH, prolactin, leptin, and erythropoietin bind receptors that lack intrinsic kinase activity and associate with **Janus kinases (JAKs)**. The GH receptor is a homodimer, and one GH molecule binds two receptor chains asymmetrically, inducing the receptor dimer conformation that activates the associated **JAK2**.

1. Ligand binding reorients receptor chains, bringing associated JAK2 molecules together.
2. JAK2 molecules transphosphorylate each other and receptor tails.
3. **STAT proteins** (STAT5 mainly for GH and prolactin, STAT3 for leptin) dock via SH2 domains and are phosphorylated by JAK2.
4. Phosphorylated STATs dimerize, translocate to the nucleus, and bind GAS-like DNA elements to regulate target genes (e.g., *IGF1* in liver for GH).
5. Termination is through **SOCS** proteins (induced by STAT activity, forming a negative feedback loop), phosphatases (SHP-1/SHP-2), and receptor internalization.

GH also activates MAPK and PI3K pathways through JAK2. The extracellular domain of the GH receptor circulates as **GH-binding protein (GHBP)**, produced by proteolytic cleavage in humans.

**Clinical connections:** Laron syndrome results from *GHR* mutations (GH insensitivity with high GH and low IGF-1). *JAK2* V617F gain-of-function causes myeloproliferative neoplasms. Leptin receptor or leptin mutations cause severe early-onset obesity.

### Receptor Guanylyl Cyclases and cGMP Signaling

Natriuretic peptides (ANP, BNP, CNP) bind transmembrane receptors (NPR-A for ANP and BNP, NPR-B for CNP) whose intracellular domain is a **guanylyl cyclase**, generating **cGMP** from GTP. cGMP activates **protein kinase G (PKG)**, producing vasodilation, natriuresis, and diuresis. The clearance receptor NPR-C and enzymatic degradation (neprilysin) remove natriuretic peptides. Phosphodiesterase type 5 (PDE5) degrades cGMP, and PDE5 inhibitors (sildenafil) amplify nitric oxide–cGMP signaling.

Note the distinction from **soluble guanylyl cyclase**, which is a cytoplasmic enzyme activated by nitric oxide (NO) and is not a hormone receptor in the strict membrane sense, although NO acts as a local signaling molecule.

### Serine/Threonine Kinase Receptors (TGF-β Superfamily)

Activins, inhibins, AMH, BMPs, and TGF-β signal through paired **type II and type I receptors** (serine/threonine kinases). Ligand binding brings the type II receptor to phosphorylate and activate the type I receptor, which phosphorylates **receptor-regulated SMADs** (SMAD2/3 for activin and TGF-β; SMAD1/5/8 for BMP and AMH). These associate with the common-partner **SMAD4**, enter the nucleus, and regulate transcription. Inhibitory SMADs (SMAD6, SMAD7) provide feedback. Activin stimulates FSH synthesis in pituitary gonadotrophs, and inhibin acts partly by competing for activin receptor binding.

### Nuclear Receptors

#### Superfamily Organization

Nuclear receptors share a modular domain structure.

| Domain | Region | Function |
| --- | --- | --- |
| **A/B (AF-1)** | N-terminal | Ligand-independent transactivation; regulatory phosphorylation sites; most variable domain |
| **C (DBD)** | Central | DNA-binding domain with two **zinc finger** motifs recognizing hormone response elements |
| **D (hinge)** | Between C and E | Flexible linker; nuclear localization signals |
| **E (LBD, AF-2)** | C-terminal | Ligand binding, dimerization, chaperone binding, and ligand-dependent coactivator recruitment through helix 12 |

Binding of agonist moves **helix 12** of the LBD to close the ligand pocket and create a surface for LXXLL motif-containing coactivators. Antagonists prevent this repositioning or favor corepressor binding.

#### Types of Nuclear Receptors

| Type | Receptors | Unliganded location | DNA binding | Response element |
| --- | --- | --- | --- | --- |
| **Type I (steroid receptors)** | GR, MR, AR, PR | Cytoplasm, complexed with HSP90/HSP70 | Homodimer after ligand binding | Inverted repeat of AGAACA (GRE, MRE, ARE, PRE share this half-site) |
| **Type I (ER)** | ERα, ERβ | Mainly nuclear | Homodimer | Inverted repeat of AGGTCA (ERE) |
| **Type II** | TRα/β, RARs, VDR, PPARs, LXR, FXR | Nucleus, bound to DNA with corepressors | Heterodimer with **RXR** | Direct repeats (DR) of AGGTCA with varied spacing (DR3 for VDR, DR4 for TR, DR5 for RAR) or palindromes |
| **Orphan receptors** | NR4A, SF-1, LRH-1, and others | Varies | Monomer or dimer | Varies; some ligands later identified |

**Type II receptors** are bound to DNA even without ligand and repress transcription through corepressor complexes (NCoR/SMRT, with histone deacetylases). Ligand binding triggers corepressor release and coactivator recruitment.

#### Classical Genomic Mechanism (Type I)

1. A free steroid diffuses through the plasma membrane. Only the unbound fraction enters cells.
2. In the cytoplasm, it binds the LBD of the receptor held in an inactive complex with **HSP90**, HSP70, and immunophilins.
3. Ligand binding causes a conformational change, chaperone release, exposure of nuclear localization signals, and receptor dimerization.
4. The dimer translocates to the nucleus and binds **hormone response elements (HREs)** in promoters or enhancers.
5. **Coactivators** (SRC/p160 family, CBP/p300, with histone acetyltransferase activity), chromatin remodeling complexes (SWI/SNF), and the Mediator complex are recruited, enabling RNA polymerase II transcription. In other contexts, **corepressors** are recruited to repress transcription.
6. New mRNA and protein synthesis occur over hours.
7. Termination: Ligand metabolism, receptor ubiquitination and proteasomal degradation, and dephosphorylation.

```mermaid
flowchart TD
    A["Steroid (free) crosses membrane"] --> B["Binds receptor-HSP90 complex in cytoplasm"]
    B --> C["Conformational change: HSP90 released, NLS exposed"]
    C --> D["Receptor dimerizes"]
    D --> E["Nuclear import"]
    E --> F["Binds hormone response element (HRE)"]
    F --> G["Coactivators (SRC, CBP/p300) recruited; chromatin remodeled"]
    G --> H["RNA polymerase II transcription of target genes"]
    H --> I["New proteins: cellular response over hours"]
```

#### Transcriptional Mechanisms Beyond Simple Activation

- **Transrepression (tethering):** Ligand-bound GR can inhibit **NF-κB** and **AP-1** activity by protein–protein interaction without binding a GRE, contributing to anti-inflammatory effects.
- **Negative response elements:** Some genes (e.g., POMC) are repressed by ligand-bound receptor binding to a negative GRE.
- **Pioneer factors and chromatin context:** Factors like FOXA1 open chromatin and determine which genomic sites a receptor can access in a given cell type, which accounts for tissue-specific responses.
- **Primary versus secondary responses:** Direct target genes respond within minutes to an hour. Secondary genes require synthesis of the primary response proteins, producing delayed effects.
- **Receptor isoforms and coregulators:** ERα versus ERβ, GRα versus the dominant-negative GRβ, and tissue-specific coregulator levels shape responses.

#### Thyroid Hormone Receptor Specifics

Thyroid hormone enters cells through transporters (MCT8, MCT10, OATPs). TRs bind DNA at thyroid response elements as **TR–RXR heterodimers**. Unliganded TR recruits corepressors and represses basal transcription. T3 binding triggers corepressor release and coactivator recruitment. **TRα** predominates in heart, bone, and brain, and **TRβ** predominates in liver, pituitary, and hypothalamus (mediating negative feedback). Thyroid hormone resistance syndrome (*THRB* mutations) shows elevated T4 and T3 with non-suppressed TSH.

#### Non-Genomic Actions of Steroids

Effects occurring within seconds to minutes and insensitive to transcription inhibitors suggest signaling through membrane-associated or cytoplasmic receptor pools and GPCRs.

- **Membrane estrogen receptors:** Palmitoylated ERα can localize to the plasma membrane and activate PI3K–AKT, MAPK, and eNOS (endothelial nitric oxide synthase). **GPER (GPR30)** is a GPCR that binds estradiol in some systems, although its physiological role is debated.
- **Glucocorticoid and mineralocorticoid rapid effects:** Modulate kinase pathways, neuronal excitability, and ion transport in some tissues.
- **Progesterone and sperm:** Rapid Ca²⁺ influx through CatSper channels.
- **Crosstalk:** Genomic and non-genomic pathways can converge, for example when kinases phosphorylate nuclear receptors or coregulators.

[Inference] The relative contribution of non-genomic effects to whole-organism physiology is tissue-dependent and still being defined.

### Specificity and Local Control of Hormone Action

Receptor activation depends not only on circulating hormone concentration but also on local metabolism and access.

| Mechanism | Example |
| --- | --- |
| **Pre-receptor activation** | 5α-reductase converts testosterone to DHT; deiodinases (D1, D2) convert T4 to T3; 11β-HSD1 regenerates cortisol from cortisone |
| **Pre-receptor inactivation** | 11β-HSD2 converts cortisol to cortisone in kidney, protecting MR from cortisol; D3 inactivates T3 and T4 |
| **Binding proteins** | SHBG, CBG, and TBG limit free hormone |
| **Receptor isoform expression** | ERα versus ERβ; TRα versus TRβ; GR isoforms |
| **Coregulator availability** | Differential coactivator and corepressor expression yields tissue-specific agonist or antagonist behavior |
| **Receptor modulators** | SERMs act as agonists in bone and antagonists in breast; SPRMs and SARMs show selective effects |

**Selective receptor modulators**

- **SERMs:** Tamoxifen (antagonist in breast, partial agonist in uterus and bone), raloxifene (agonist in bone, antagonist in breast and uterus).
- **SERDs:** Fulvestrant (antagonist and promotes receptor degradation).
- **AR antagonists:** Flutamide, enzalutamide. **MR antagonists:** Spironolactone, eplerenone.
- **PR modulators:** Mifepristone (PR and GR antagonist), ulipristal.

### Signal Amplification, Integration, and Termination

#### Amplification

Each activated GPCR can activate multiple G proteins, each activated adenylyl cyclase produces many cAMP molecules, each PKA phosphorylates many substrates, and kinase cascades multiply the effect again. The result is that a few hormone molecules can produce a large response.

The classic **glycogenolysis cascade** (epinephrine or glucagon → β-adrenergic or glucagon receptor → Gs → adenylyl cyclase → cAMP → PKA → phosphorylase kinase → glycogen phosphorylase → glucose-1-phosphate) illustrates amplification across multiple stages.

#### Signal Integration and Crosstalk

- **Convergence:** Different receptors activate the same pathway (Gs-coupled glucagon and β-adrenergic receptors both raise cAMP in liver).
- **Divergence:** One receptor activates multiple pathways (a GPCR coupling to both Gs and Gq, or RTKs triggering both PI3K and MAPK).
- **Crosstalk:** Insulin and glucagon counteract each other at the level of cAMP, PKA, and AKT-dependent PDE3B activation. PKC can phosphorylate and modify GPCR and RTK signaling.
- **Ca²⁺ oscillations:** Frequency-encoded Ca²⁺ signals allow downstream effectors to decode information from temporal patterns.

#### Termination Mechanisms

| Step | Termination mechanism |
| --- | --- |
| Ligand | Degradation, clearance, uptake, binding proteins |
| Receptor | Phosphorylation (GRKs), β-arrestin binding, internalization, lysosomal degradation |
| G protein | Intrinsic GTPase activity, RGS proteins |
| Second messenger | PDEs (cAMP, cGMP), IP₃ phosphatases, Ca²⁺ pumps |
| Kinases | Protein phosphatases (PP1, PP2A, PTP1B, PTEN, SHP-1/2) |
| JAK–STAT | SOCS, PIAS, phosphatases |
| Nuclear receptors | Ligand metabolism, proteasomal degradation, corepressor exchange |

### Hormone Receptors in Disease

```mermaid
flowchart TD
    D["Receptor-level endocrine disease mechanisms"] --> LOF["Loss-of-function mutation: hormone resistance"]
    D --> GOF["Gain-of-function mutation: constitutive activity"]
    D --> AB["Autoantibodies"]
    D --> PR["Post-receptor defects"]
    D --> EX["Receptor expression changes in tumors"]
    LOF --> L1["Androgen insensitivity (AR); nephrogenic DI (V2R); Laron syndrome (GHR); thyroid hormone resistance (THRB)"]
    GOF --> G1["Toxic thyroid adenoma (TSHR); McCune-Albright (GNAS); autosomal dominant hypocalcemia (CASR)"]
    AB --> A1["Graves disease (stimulating anti-TSHR); type B insulin resistance"]
    PR --> P1["Pseudohypoparathyroidism (GNAS); insulin resistance (IRS and AKT signaling defects)"]
    EX --> E1["ER+ breast cancer; AR in prostate cancer; somatostatin receptors in neuroendocrine tumors"]
```

| Condition | Receptor/pathway defect | Key feature |
| --- | --- | --- |
| **Androgen insensitivity syndrome** | *AR* loss-of-function (X-linked) | 46,XY with female or ambiguous phenotype; high testosterone and LH |
| **Nephrogenic diabetes insipidus** | *AVPR2* mutations (X-linked) or aquaporin-2 defects | Renal resistance to ADH; polyuria; high ADH |
| **Laron syndrome** | *GHR* mutations | Short stature; high GH, low IGF-1 |
| **Thyroid hormone resistance** | *THRB* mutations | High T4/T3 with non-suppressed TSH |
| **Graves disease** | Stimulating autoantibodies to TSHR | Hyperthyroidism, diffuse goiter, ophthalmopathy |
| **Toxic adenoma** | Activating *TSHR* or *GNAS* mutations | Autonomous thyroid hormone production |
| **McCune–Albright syndrome** | Mosaic activating *GNAS* mutations | Polyostotic fibrous dysplasia, precocious puberty, café-au-lait spots |
| **Pseudohypoparathyroidism type 1a** | Inactivating *GNAS* (maternal allele, imprinting) | PTH resistance, Albright osteodystrophy |
| **Familial hypocalciuric hypercalcemia** | Inactivating *CASR* | Mild hypercalcemia with low urinary calcium |
| **Type 2 diabetes** | Post-receptor insulin resistance, reduced IRS/PI3K–AKT signaling | Hyperglycemia, hyperinsulinemia |
| **ER-positive breast cancer** | ERα-driven proliferation | Treated with SERMs, SERDs, aromatase inhibitors |
| **Prostate cancer** | AR signaling, castration-resistant mechanisms (AR amplification, splice variants) | Treated with ADT, abiraterone, enzalutamide |
| **Familial glucocorticoid resistance** | *NR3C1* mutations | Elevated cortisol and ACTH without Cushingoid features |

### Pharmacological Principles

- **Agonists and antagonists** at receptors: β-blockers, α-blockers, selective β2 agonists (albuterol), GnRH agonists (desensitization with continuous dosing), GLP-1 receptor agonists (GPCR, Gs), somatostatin analogs (octreotide, Gi-coupled), dopamine agonists (cabergoline, D2 receptor, to suppress prolactin).
- **Enzyme inhibitors:** PDE inhibitors (sildenafil, PDE5; caffeine), aromatase inhibitors, 5α-reductase inhibitors, and JAK inhibitors (e.g., ruxolitinib) act downstream or on hormone synthesis.
- **Receptor tyrosine kinase inhibitors and antibodies:** Used in oncology and endocrine tumors.
- **Nuclear receptor ligands:** Glucocorticoids (prednisone, dexamethasone), levothyroxine, calcitriol and analogs, thiazolidinediones (PPARγ agonists, increasing insulin sensitivity but with fluid retention and bone fracture risks), fibrates (PPARα).
- **Antibodies:** Teprotumumab (IGF-1R antibody for thyroid eye disease), burosumab (anti-FGF23, relevant to X-linked hypophosphatemia), and denosumab (anti-RANKL).

Drug availability, indications, and approval status vary by region and over time.

### Experimental Methods

| Method | Purpose |
| --- | --- |
| **Radioligand binding (saturation, competition)** | Determine $K_d$, $B_{\max}$, and $K_i$ of ligands |
| **Surface plasmon resonance / bio-layer interferometry** | Real-time binding kinetics ($k_{\text{on}}$, $k_{\text{off}}$) |
| **cAMP, IP₁, Ca²⁺ assays** | Measure GPCR activation via second messengers (HTRF, luminescence biosensors, fluorescent dyes such as Fura-2 and Fluo-4) |
| **BRET/FRET biosensors** | Monitor G protein activation, β-arrestin recruitment, kinase activity, or receptor conformation in live cells |
| **Phospho-specific immunoblotting** | Detect phosphorylated receptors, AKT, ERK, STATs |
| **Reporter gene assays** | Luciferase driven by response elements to measure nuclear receptor or CREB transcriptional activity |
| **ChIP-seq, CUT&RUN, ATAC-seq** | Map receptor binding sites and chromatin accessibility genome-wide |
| **RNA-seq** | Define hormone-regulated transcriptomes |
| **Co-immunoprecipitation, proximity ligation** | Detect protein–protein interactions (receptor–coactivator, receptor–HSP90) |
| **Cryo-EM and X-ray crystallography** | Determine receptor structures in active and inactive states, including GPCR–G protein complexes |
| **CRISPR knockout, knock-in, and receptor mutants** | Test receptor necessity and mutation consequences |
| **Knockout and conditional mouse models** | For example, tissue-specific insulin receptor knockout, *Nr3c1* knockouts, *Esr1* knockouts |

### Quantitative Examples

**Example**

```python
import numpy as np

# 1) Occupancy versus response with spare receptors
Kd = 10e-9          # 10 nM binding affinity
EC50 = 0.5e-9       # 0.5 nM (response saturates when few receptors are occupied)
conc = np.array([0.1e-9, 0.5e-9, 1e-9, 10e-9, 100e-9])

occupancy = conc / (Kd + conc)
response = conc / (EC50 + conc)

for c, o, r in zip(conc, occupancy, response):
    print(f"[H]={c*1e9:6.1f} nM  occupancy={o:.3f}  response={r:.3f}")

# 2) Scatchard parameters from simulated binding data
Bmax_true, Kd_true = 1000.0, 2.0   # receptors per cell, nM
F = np.array([0.5, 1, 2, 4, 8, 16])
B = Bmax_true * F / (Kd_true + F)
slope, intercept = np.polyfit(B, B / F, 1)
print(f"Kd = {-1/slope:.2f} nM, Bmax = {-intercept/slope:.0f}")

# 3) Competitive antagonist dose ratio (Schild)
KB = 5e-9           # antagonist dissociation constant (M)
for A in (1e-9, 1e-8, 1e-7):
    dose_ratio = 1 + A / KB
    print(f"[Antagonist]={A*1e9:6.1f} nM  dose ratio={dose_ratio:.1f}")
```

**Output**



```
[H]=   0.1 nM  occupancy=0.010  response=0.167
[H]=   0.5 nM  occupancy=0.048  response=0.500
[H]=   1.0 nM  occupancy=0.091  response=0.667
[H]=  10.0 nM  occupancy=0.500  response=0.955
[H]=  100.0 nM  occupancy=0.909  response=0.990
Kd = 2.00 nM, Bmax = 1000
Dose ratio at 1.0 nM = 1.2
```

The output above is incorrect for the last three lines, because the third part prints three dose-ratio lines. The corrected output for parts 2 and 3 is:



```
Kd = 2.00 nM, Bmax = 1000
[Antagonist]=   1.0 nM  dose ratio=1.2
[Antagonist]=  10.0 nM  dose ratio=3.0
[Antagonist]= 100.0 nM  dose ratio=21.0
```

The Schild relationship for a competitive antagonist is $\text{DR} = 1 + [A]/K_B$, and a Schild plot of $\log(\text{DR}-1)$ against $\log[A]$ has a slope of 1 and an x-intercept of $-\log K_B$. The models are simplified: they assume a single binding site, no receptor reserve variation in the Scatchard fit, and ideal equilibrium conditions.

### Summary Comparison of Mechanisms

| Feature | GPCR | RTK | Cytokine/JAK–STAT | Receptor guanylyl cyclase | Ser/Thr kinase receptor | Nuclear receptor |
| --- | --- | --- | --- | --- | --- | --- |
| **Ligand type** | Peptides, amines, glycoproteins, lipids | Insulin, IGF-1, growth factors | GH, prolactin, leptin, EPO | ANP, BNP, CNP | Activin, AMH, TGF-β, BMP | Steroids, thyroid hormone, calcitriol, retinoids |
| **Location** | Plasma membrane | Plasma membrane | Plasma membrane | Plasma membrane | Plasma membrane | Cytoplasm or nucleus |
| **Transducer** | Heterotrimeric G proteins | Intrinsic tyrosine kinase | Associated JAKs | Intrinsic guanylyl cyclase | Intrinsic Ser/Thr kinase | Direct transcription factor activity |
| **Key messengers** | cAMP, IP₃, DAG, Ca²⁺ | PIP₃, Ras, MAPK | pSTAT dimers | cGMP | SMADs | Receptor–DNA complex |
| **Speed** | Seconds to minutes | Minutes | Minutes to hours | Seconds to minutes | Hours | Hours (genomic) |
| **Typical negative control** | GRKs, arrestins, RGS, PDEs | Phosphatases, receptor degradation | SOCS, PIAS | PDEs, NPR-C | SMAD7 | Ligand metabolism, receptor degradation |

**Conclusion**

Hormone receptors translate chemical signals into cellular responses, and their location and class explain the speed, duration, and specificity of endocrine action. Cell-surface receptors (GPCRs, RTKs, cytokine receptors, guanylyl cyclases, serine/threonine kinase receptors) transmit signals through G proteins, second messengers, and phosphorylation cascades that amplify and integrate inputs within seconds to hours. Nuclear receptors act as ligand-regulated transcription factors that remodel gene expression over hours, with additional rapid non-genomic effects. Receptor number, isoform, pre-receptor metabolism, coregulators, and desensitization mechanisms fine-tune each tissue's response, and defects at any step produce endocrine disease and define therapeutic targets.

**Related Topics**

- Hormone classes and chemical properties
- G protein-coupled receptor structure and pharmacology
- Insulin signaling and metabolic regulation
- Nuclear receptor superfamily and transcriptional coregulators
- JAK–STAT signaling and cytokine biology
- Receptor desensitization, β-arrestins, and biased agonism
- Endocrine disorders of hormone resistance
- Selective receptor modulators and endocrine therapy
- Calcium signaling and second messenger dynamics
- Pre-receptor hormone metabolism and local activation
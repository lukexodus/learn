## Invasion and Metastasis


Invasion and metastasis are the processes by which malignant cells leave a primary tumor, breach tissue barriers, travel through the body, and establish secondary tumors in distant organs. In the "Hallmarks of Cancer" framework, "activating invasion and metastasis" is a core capability of malignant progression, and later versions of the framework add phenotypic plasticity as an enabling characteristic. Metastasis accounts for the large majority of cancer-related deaths (commonly cited as roughly 90%), while many primary tumors are curable by surgery or local therapy.

- **Invasion** is the local penetration of neoplastic cells into adjacent tissue, through the basement membrane and the stromal extracellular matrix (ECM).
- **Metastasis** is the multistep dissemination of cancer cells to distant sites and their growth there into clinically detectable lesions.
- **Carcinoma in situ** describes neoplastic cells confined within the basement membrane. Breach of the membrane defines invasive carcinoma.

---

### Clinical Significance

| Aspect | Detail |
| --- | --- |
| Staging | The TNM system encodes tumor size/extent (T), regional lymph node involvement (N), and distant metastasis (M0 or M1). |
| Survival gradient | Survival drops sharply with stage. For breast cancer, 5-year relative survival is roughly 99% for localized disease versus roughly 30% for distant disease (approximate registry figures; they vary by year and database). |
| Common metastatic sites | Lymph nodes, lung, liver, bone, brain, adrenal glands, peritoneum |
| Oligometastasis | A limited-burden metastatic state that may respond to local ablative therapy such as stereotactic radiotherapy or surgery |
| Occult dissemination | Disseminated tumor cells (DTCs) can be present before diagnosis and can remain dormant for years to decades |

---

### The Invasion–Metastasis Cascade

The cascade is a sequence of rate-limiting steps. A cell must complete every step to form a metastasis.

```mermaid
flowchart TD
    A["Primary tumor: heterogeneity, hypoxia, inflammation"] --> B["Local invasion: ECM degradation, EMT, migration"]
    B --> C["Intravasation into blood or lymphatic vessels"]
    C --> D["Survival in circulation: CTCs, clusters, platelet cloaking"]
    D --> E["Arrest and extravasation in a distant organ"]
    E --> F["Disseminated tumor cells: dormancy or death"]
    F --> G["Micrometastasis colonization"]
    G --> H["Macrometastatic outgrowth and angiogenesis"]
    F -. "reactivation signals" .-> G
    D -. "anoikis, shear stress, immune attack" .-> X["Most cells die"]
```

**Key Points**

- The cascade is inefficient. Millions of cells may be shed from a tumor, but very few seed overt metastases.
- Early steps (invasion, intravasation) are largely about cell-intrinsic motility and tumor microenvironment (TME) support.
- Late steps (colonization) are largely about adapting to the foreign organ microenvironment, which is the main bottleneck.

---

### Local Invasion

#### The Barrier: Basement Membrane and Stromal ECM

- The **basement membrane** is a thin sheet of specialized ECM, rich in type IV collagen, laminin, nidogen, and perlecan, that separates epithelium from stroma.
- The **interstitial stroma** is dominated by fibrillar type I collagen, fibronectin, and proteoglycans, and its density and stiffness influence migration.
- Tumor cells cross these barriers through proteolysis, mechanical force generation, and deformation of cell and nucleus, often in combination.

#### Invadopodia and Proteases

**Invadopodia** are actin-rich, protrusive membrane structures that concentrate proteases at sites of ECM degradation. Their core machinery includes:

- Actin nucleation: Arp2/3 complex, N-WASP, cortactin
- Actin dynamics: cofilin, TKS5 (scaffold)
- Protease delivery: MT1-MMP (MMP-14) trafficking, MMP-2, MMP-9

| Protease class | Examples | Function in invasion |
| --- | --- | --- |
| Matrix metalloproteinases (MMPs) | MMP-1, -2, -9, -13, MT1-MMP (MMP-14) | Cleave collagens, gelatin, laminin. Also release ECM-bound growth factors and cleave cell-surface proteins. |
| ADAM/ADAMTS | ADAM10, ADAM17 | Shed cadherins and growth factor ligands, and remodel ECM |
| Serine proteases | uPA/uPAR, plasmin, FAP | Generate plasmin, which activates pro-MMPs |
| Cysteine cathepsins | Cathepsin B, L | Degrade ECM, often in acidic pericellular niches |
| Endogenous inhibitors | TIMP-1 to -4, PAI-1 | Counterbalance protease activity |

#### The Migration Cycle

Cell migration through ECM follows a repeating mechanical cycle:

1. **Polarization and protrusion.** Rac1 and Cdc42 drive actin polymerization to form lamellipodia and filopodia.
2. **Adhesion.** Integrins (for example, $\alpha 5\beta 1$ and $\alpha v\beta 3$) bind ECM and recruit focal adhesion proteins such as FAK, Src, talin, and vinculin.
3. **Proteolysis and contraction.** RhoA–ROCK signaling drives actomyosin contractility.
4. **Rear retraction and detachment.** Adhesions at the trailing edge are released.

#### Modes of Invasion

| Mode | Features | Key regulators |
| --- | --- | --- |
| Mesenchymal (single cell) | Elongated shape, protease-dependent, strong integrin adhesion | Rac1, MMPs, integrins |
| Amoeboid (single cell) | Rounded, blebbing, weak adhesion, squeezes through pores | RhoA–ROCK, MLC2 |
| Collective | Cohesive cell groups or strands with leader cells, preserved cell–cell junctions | E-cadherin or P-cadherin, leader cell programs |
| Lobopodial | Nuclear-piston-driven protrusions in 3D matrix | Cdc42, RhoA, myosin II |

Tumor cells can switch between modes, a property called **plasticity**. This can enable escape from therapies targeting a single mode, such as MMP inhibition [Inference: the clinical relevance of mode switching is debated].

**Key Points**

- Invasion needs proteolysis, adhesion, and contractile force in coordination.
- Collective invasion preserves cell–cell contacts and may carry clusters directly into vessels.
- Nuclear stiffness is a physical limit in confined spaces. Nuclear envelope rupture and DNA damage during confined migration have been reported experimentally.

---

### Epithelial–Mesenchymal Transition and Plasticity

**Epithelial–mesenchymal transition (EMT)** is a reversible cellular program in which epithelial cells lose polarity and cell–cell junctions and gain migratory, mesenchymal properties. It is used in normal embryogenesis and wound healing and is co-opted by cancer cells. The reverse process is **mesenchymal–epithelial transition (MET)**.

(svg_diagram) rendering of the EMT spectrum follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="emtTitle">
<title id="emtTitle">EMT Spectrum (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111827">EMT Spectrum (svg_diagram)</text>
<rect x="20" y="50" width="200" height="170" rx="12" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="120" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Epithelial</text>
<text x="120" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">E-cadherin, ZO-1, keratins</text>
<text x="120" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Apical-basal polarity</text>
<text x="120" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Tight cell-cell junctions</text>
<text x="120" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Low motility</text>
<rect x="280" y="50" width="200" height="170" rx="12" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="380" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Hybrid E/M (partial EMT)</text>
<text x="380" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">E-cadherin and vimentin co-expressed</text>
<text x="380" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Collective migration</text>
<text x="380" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Stem-like traits, plasticity</text>
<text x="380" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Often linked to metastatic potential</text>
<rect x="540" y="50" width="200" height="170" rx="12" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="640" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111827">Mesenchymal</text>
<text x="640" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">N-cadherin, vimentin, fibronectin</text>
<text x="640" y="132" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Front-rear polarity</text>
<text x="640" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Protease secretion</text>
<text x="640" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">High motility and invasion</text>
<line x1="222" y1="135" x2="278" y2="135" stroke="#374151" stroke-width="2" marker-end="url(#arrowHead)" />
<line x1="482" y1="135" x2="538" y2="135" stroke="#374151" stroke-width="2" marker-end="url(#arrowHead)" />
<text x="380" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">EMT: loss of junctions and polarity, gain of motility and invasiveness →</text>
<text x="380" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111827">← MET: re-epithelialization at distant sites may support colonization</text>
</svg>

#### Regulatory Network

```mermaid
flowchart LR
    SIG["TGF-beta, Wnt, Notch, hypoxia via HIF-1a"] --> TF["SNAI1, SNAI2, ZEB1, ZEB2, TWIST1"]
    TF -->|represses| CDH1["E-cadherin gene CDH1"]
    TF -->|induces| MES["N-cadherin, vimentin, MMPs"]
    ZEB["ZEB1 and ZEB2"] -->|represses transcription| MIR["miR-200 family"]
    MIR -->|inhibits translation| ZEB
```

- **EMT transcription factors (EMT-TFs):** SNAI1 (Snail), SNAI2 (Slug), ZEB1, ZEB2, TWIST1. They repress epithelial genes such as *CDH1* and induce mesenchymal genes.
- **Double-negative feedback loop:** The miR-200 family targets *ZEB1/ZEB2* mRNA, and ZEB factors repress miR-200 transcription. This loop can generate bistable or multistable states and supports the hybrid E/M state.
- **Cadherin switching:** Reduced E-cadherin and increased N-cadherin change adhesion partners and enhance motility and survival signaling.

#### Partial EMT and the Stemness Link

- Many invasive carcinomas appear to occupy **hybrid E/M states** rather than a fully mesenchymal state. Hybrid states have been linked to collective migration, cluster formation, and high tumor-initiating ability.
- EMT induction in some experimental systems increases cancer stem-cell-like properties such as mammosphere formation and CD44-high/CD24-low marker profiles.

#### An Ongoing Debate

Lineage-tracing studies in mouse models of breast and pancreatic cancer have reported that metastases can form from cells that did not undergo overt, complete EMT. Those studies also found that EMT can contribute to chemoresistance. Other studies report that EMT programs contribute to dissemination. A reasonable current reading is that EMT is neither universally required nor irrelevant, and its role depends on tumor type, model, and the degree of EMT considered.

**Key Points**

- EMT is a spectrum of states with substantial plasticity, not a binary switch.
- MET at the distant site is thought to support outgrowth in some contexts.
- E-cadherin loss is not sufficient or necessary for invasion in every tumor type. For example, collective invasion can depend on retained cadherins.

---

### The Tumor Microenvironment in Invasion

The TME contains stromal and immune cells, vasculature, and ECM that actively promote invasion.

| Component | Pro-invasive mechanisms |
| --- | --- |
| Cancer-associated fibroblasts (CAFs) | Secrete and remodel ECM, release MMPs, align collagen fibers, secrete TGF-β and HGF |
| Tumor-associated macrophages (TAMs) | Produce EGF, proteases (cathepsins, MMPs), and angiogenic factors. A CSF-1/EGF paracrine loop between macrophages and tumor cells promotes motility. |
| Neutrophils | Release proteases and neutrophil extracellular traps (NETs), which can promote dissemination and awaken dormant cells |
| Myeloid-derived suppressor cells | Suppress cytotoxic immunity and support angiogenesis |
| Endothelial cells and pericytes | Form leaky, abnormal tumor vessels |
| ECM stiffness | Lysyl oxidase (LOX)-mediated collagen crosslinking raises stiffness, activating integrin–FAK and mechanotransduction pathways such as YAP/TAZ |
| Hypoxia | HIF-1α induces EMT-TFs, LOX, and VEGF, and promotes invasive phenotypes |

**Key Points**

- Invasion is a cooperative property of tumor and stroma rather than a tumor-cell-autonomous trait.
- Mechanical properties of the ECM, not only chemistry, regulate invasion.

---

### Intravasation

**Intravasation** is entry of tumor cells into the lumen of blood or lymphatic vessels.

#### Hematogenous Route

- Tumor vessels are often leaky, tortuous, and have discontinuous endothelium, which favors entry.
- **TMEM (Tumor Microenvironment of Metastasis)** is a defined anatomical "doorway" consisting of a Mena-expressing tumor cell, a perivascular macrophage, and an endothelial cell in direct contact. Macrophage-derived VEGF-A is reported to cause transient vascular permeability, enabling tumor cell entry. TMEM density has been explored as a prognostic marker in breast cancer.
- Tumor cell migration toward vessels follows chemotactic gradients, for example EGF from macrophages.

#### Lymphatic Route

- Lymphatic vessels have thin walls with loose junctions and little basement membrane, so they are easily entered.
- **VEGF-C/VEGF-D–VEGFR3** signaling drives lymphangiogenesis.
- **CCL21–CCR7** chemokine signaling attracts CCR7-expressing tumor cells toward lymphatics.
- Sentinel lymph node biopsy is a clinical procedure for staging lymphatic spread.
- Tumor cells in lymph nodes can also enter the blood circulation through lymph node vasculature or through the thoracic duct, so lymph node metastasis and distant metastasis are not strictly separate routes.

#### Other Routes

- **Transcoelomic spread:** shedding into body cavities, typical of ovarian and some gastrointestinal cancers.
- **Perineural invasion:** growth along nerves, common in pancreatic and head and neck cancers.

---

### Survival in Circulation

**Circulating tumor cells (CTCs)** are tumor cells shed into the bloodstream, whether as single cells or clusters.

#### Hazards

- **Anoikis:** apoptosis triggered by loss of matrix attachment. Resistance can arise through integrin-independent survival signaling (for example, PI3K–AKT activation and TrkB signaling) and Bcl-2 family regulation.
- **Hemodynamic shear stress** and mechanical trapping in capillaries.
- **Immune surveillance**, especially natural killer (NK) cells.
- **Oxidative stress.**

#### Survival Strategies

| Strategy | Detail |
| --- | --- |
| Platelet cloaking | Platelets coat CTCs, shielding them from NK cells and delivering TGF-β and other signals that support EMT-like changes |
| CTC clusters | Clusters (including tumor-cell homotypic clusters) have been reported to have much greater metastatic potential per cell than single CTCs, with junction proteins such as plakoglobin implicated. Heterotypic clusters with neutrophils have also been reported to enhance proliferation. |
| Mesenchymal–epithelial hybrids | Hybrid E/M CTCs have been associated with greater metastatic competence |
| Coagulation activation | Tissue factor and fibrin can promote CTC arrest and protection |

CTC half-life in the circulation is short, reported on the order of minutes to a few hours in clinical studies, and the number of CTCs is very small relative to blood cells (often one or a few per milliliter or fewer, depending on disease stage and detection method).

#### Detection

- **CellSearch** is an FDA-cleared EpCAM-based enrichment system with cytokeratin staining. EpCAM-negative CTCs, such as those with strong EMT, can be missed.
- Label-free methods (size-based filtration, microfluidics, density gradient) and **ctDNA** (cell-free tumor DNA) analysis are complementary liquid biopsy approaches.

---

### Arrest and Extravasation

**Extravasation** is exit of tumor cells from the vasculature into the organ parenchyma.

#### Arrest

- **Physical trapping:** CTCs, which are often larger than capillary diameter, lodge in the first capillary bed they meet (the lung for venous return, the liver for portal drainage).
- **Active adhesion:** E-selectin, integrins ($\alpha v\beta 3$, $\beta 1$), CD44, and VCAM-1–$\alpha 4\beta 1$ interactions.

Both mechanisms contribute. Mechanical trapping explains some patterns, while molecular adhesion and organ-specific factors explain others.

#### Crossing the Endothelium

Tumor cells can secrete factors that disrupt endothelial junctions and increase permeability. Examples of factors implicated experimentally include:

- ANGPTL4, EREG, COX-2, MMP-1, and MMP-2 in lung metastasis
- COX-2, HBEGF, and ST6GALNAC5 in brain metastasis

Some tumor cells induce endothelial death or retraction (for example, through necroptosis-like signaling in endothelium, as reported in experimental models). Others proliferate inside vessels, or **co-opt existing vessels** rather than extravasating, growing along the vascular surface.

---

### Colonization, Dormancy, and Outgrowth

#### Disseminated Tumor Cells and Dormancy

- **DTCs** are tumor cells that have reached a distant site. They can be found in bone marrow of patients without clinical metastasis.
- **Cellular dormancy:** solitary DTCs are in prolonged quiescence (G0/G1 arrest).
- **Tumor mass dormancy:** small cell clusters where proliferation is balanced by apoptosis, restricted by limited angiogenesis or immune control.

| Regulator | Effect on dormancy |
| --- | --- |
| High p38 to ERK signaling ratio | Favors quiescence |
| TGF-β2, BMP7 | Can induce dormancy through p38 and p27 in some contexts |
| Stable perivascular niche (for example, thrombospondin-1 from mature endothelium) | Supports dormancy |
| NR2F1 | Nuclear receptor associated with dormant DTC programs |
| Sprouting neovasculature (TGF-β1, periostin, VEGF) | Associated with reactivation |
| Chronic inflammation, NETs, fibrosis | Reported to awaken dormant cells through ECM remodeling and integrin signaling |

Latency between primary diagnosis and metastatic relapse can span years to decades in some cancers, such as estrogen receptor-positive breast cancer, prostate cancer, and uveal melanoma, which makes dormancy clinically important.

#### Organ-Specific Adaptation

Colonization requires adaptation to the cellular and metabolic environment of the new organ.

| Organ | Examples of adaptation |
| --- | --- |
| Lung | Tenascin-C, periostin, and other niche factors support stem-like survival. Cells may use Id1/Id3 programs. |
| Bone | Tumor-derived PTHrP, IL-6, and others induce osteoclast activation through RANKL, releasing growth factors from bone matrix (the "vicious cycle") |
| Brain | Astrocytes can be both barrier and supporter. Reported mechanisms include cGAMP transfer through gap junctions (protocadherin 7 and connexin 43) activating pro-survival signaling, and serpins that inhibit plasmin-mediated killing. |
| Liver | Interaction with hepatic stellate cells, Kupffer cells, and ECM. Many metastases here are partly shaped by portal drainage. |
| Lymph node | Metabolic remodeling, including protection from ferroptosis, has been reported to favor survival in lymph |

#### Metastasis Suppressor Genes

Metastasis suppressor genes inhibit metastasis without necessarily blocking primary tumor growth.

| Gene | Product or function |
| --- | --- |
| *NME1* (NM23) | Nucleoside diphosphate kinase |
| *KISS1* | Kisspeptin, maintains dormancy of DTCs in some models |
| *BRMS1* | Chromatin-associated regulator |
| *PEBP1* (RKIP) | Raf kinase inhibitor, dampens MAPK signaling |
| *MAP2K4* (MKK4) | Stress-activated kinase |
| *CD82* (KAI1) | Tetraspanin |

**Key Points**

- Colonization is considered the most inefficient and rate-limiting step.
- Dormancy provides a time window for therapeutic intervention but is difficult to target clinically.
- Metastasis-initiating cells need self-renewal, stress tolerance, and niche-compatible signaling.

---

### Seed and Soil: Organotropism and the Pre-Metastatic Niche

Metastasis is non-random. **Stephen Paget's "seed and soil" hypothesis (1889)** proposed that certain tumor cells (seeds) grow preferentially in compatible organs (soil). **James Ewing's mechanical hypothesis** proposed that anatomical blood flow patterns determine sites. Modern evidence supports both: circulation determines delivery, and organ microenvironment determines survival and growth.

| Primary tumor | Frequent metastatic sites |
| --- | --- |
| Breast | Bone, lung, liver, brain |
| Prostate | Bone |
| Colorectal | Liver (portal drainage), lung |
| Lung (non-small cell, small cell) | Brain, bone, adrenal glands, liver |
| Melanoma | Lung, brain, liver, skin, lymph nodes |
| Pancreatic | Liver, peritoneum, lung |
| Renal cell carcinoma | Lung, bone, brain |
| Uveal melanoma | Liver |
| Ovarian | Peritoneum (transcoelomic) |

#### Chemokine Axes

- **CXCL12–CXCR4:** CXCL12 is abundant in bone marrow, lung, and liver, attracting CXCR4-expressing tumor cells.
- **CCL21–CCR7:** lymph node homing.

#### The Pre-Metastatic Niche

Primary tumors can remodel distant organs before tumor cells arrive:

- Secretion of soluble factors (VEGF, TGF-β, TNF-α, LOX) and **extracellular vesicles** (exosomes).
- Recruitment of bone marrow-derived cells (VEGFR1-positive hematopoietic progenitors) and myeloid cells that deposit fibronectin and S100A8/A9.
- **Exosomal integrin patterns** have been reported to direct organotropic uptake, for example $\alpha 6\beta 4$ and $\alpha 6\beta 1$ associated with lung and $\alpha v\beta 5$ with liver.

[Inference] Pre-metastatic niche studies are largely preclinical, and the extent to which the same mechanisms operate in patients is still being evaluated.

---

### Genetics, Epigenetics, and Evolution of Metastasis

- **Driver mutations:** Large genomic comparisons of primary tumors and metastases generally find that most driver mutations are shared. Few metastasis-specific recurrent driver mutations are found across cancers, though differences in copy number alterations, whole-genome doubling, and certain gene alterations (for example, *TP53* and *CDKN2A* in some settings) are enriched in metastases.
- **Branching vs. linear models:** Clonal sublineages may disseminate early (parallel progression) or late (linear progression). Evidence of **metastasis-to-metastasis seeding** has been reported in several cancers.
- **Polyclonal seeding:** Clusters of cells from multiple clones can seed a metastasis.
- **Chromosomal instability (CIN):** Reported to promote metastasis in experimental models, including through chronic cytosolic DNA sensing by cGAS–STING and downstream noncanonical NF-κB signaling.
- **Epigenetic reprogramming:** Chromatin remodeling and DNA methylation changes contribute to plasticity.
- **Non-coding RNAs:** miR-10b and miR-9 are reported as pro-metastatic. miR-335, miR-126, and the miR-200 family are reported as suppressive. lncRNAs such as HOTAIR and MALAT1 have been linked to metastatic phenotypes.

---

### Immune Interactions

- **Immunoediting:** Tumor cells that survive immune pressure tend to be less immunogenic.
- **Evasion in circulation and at the target site:** reduced MHC class I, PD-L1 expression, recruitment of regulatory T cells and myeloid suppressors, and platelet shielding.
- **Dormancy and immune control:** Adaptive immunity can maintain tumor cells in dormancy, and immune weakening can precede relapse. [Inference] The prevalence of this mechanism in humans is not fully established.
- **Immune checkpoint inhibitors** (anti-PD-1, anti-PD-L1, anti-CTLA-4) are used in metastatic melanoma, lung cancer, and others. Responses vary by organ site. For example, liver metastases have been associated with poorer response in some analyses.

---

### Quantitative Perspectives

#### Metastatic Efficiency

Overall probability of a shed cell forming a macroscopic metastasis can be modeled as a product of step probabilities:

$$P_{met} = P_{surv} \cdot P_{arrest} \cdot P_{extrav} \cdot P_{init} \cdot P_{grow}$$

where $P_{surv}$ is survival in circulation, $P_{arrest}$ is arrest in a capillary bed, $P_{extrav}$ is extravasation, $P_{init}$ is initiation of micrometastatic growth, and $P_{grow}$ is progression to macroscopic outgrowth.

**Example**

A hypothetical illustration (numbers chosen for demonstration, not measured values): suppose $10^6$ cells enter circulation, with $P_{surv}=0.1$, $P_{arrest}\cdot P_{extrav}=0.5$, $P_{init}=0.025$, and $P_{grow}=0.008$.

$$10^6 \times 0.1 \times 0.5 \times 0.025 \times 0.008 = 10$$

**Output**

About 10 macroscopic metastases from $10^6$ circulating cells, an overall efficiency of $P_{met} = 10^{-5}$. Experimental intravital studies in mice have reported that extravasation can be efficient while the bulk of attrition occurs at post-extravasation growth stages, with the exact fractions varying by model.

#### Tumor Growth and Preclinical Duration

Exponential growth with doubling time $T_d$:

$$N(t) = N_0 \cdot 2^{t/T_d}$$

A tumor reaches about $10^9$ cells (approximately 1 cm$^3$, near typical clinical detection) after about 30 doublings, since $2^{30} \approx 1.07 \times 10^9$. If $T_d = 60$ days, the time from one cell to $10^9$ cells is $30 \times 60 = 1800$ days, about 4.9 years. Real tumors deviate from pure exponential growth, and doubling times vary widely, so this is only a scale illustration.

Mathematical models of metastasis (for example, the Iwata–Kawasaki–Shigesada family) represent the rate of colonization as a power law of primary tumor size, $\beta x^{\alpha}$, where $x$ is primary size and $\alpha$ and $\beta$ are fitted parameters.

---

### Experimental Methods

#### In Vitro Assays

| Assay | What it measures | Notes |
| --- | --- | --- |
| Scratch (wound-healing) | 2D collective migration | Cannot separate migration from proliferation unless proliferation is inhibited |
| Transwell (Boyden chamber) migration | Chemotactic migration through a porous membrane | Pore size 8 µm is typical for many carcinoma lines |
| Matrigel invasion | Invasion through reconstituted basement membrane | Matrigel is a mouse tumor-derived matrix with batch variability |
| 3D spheroid invasion in collagen | Invasion into fibrillar matrix | More physiological geometry |
| Gelatin degradation assay | Invadopodia activity | Fluorescent gelatin shows degradation foci |
| Gelatin zymography | MMP-2/MMP-9 activity | Detects pro and active forms by size |
| Microfluidic and organ-on-chip systems | Intravasation and extravasation | Allow endothelial barrier modeling |
| Organoids and co-cultures | Cell–stroma interaction | Tumor-type dependent |

**Example**

Matrigel Transwell invasion protocol (typical values, optimize per cell line):

1. Coat 8 µm pore inserts with diluted Matrigel (commonly in the range of 100–300 µg/mL) and let it gel at 37 °C.
2. Serum-starve cells for 12–24 h.
3. Seed $2$–$5 \times 10^4$ cells per insert in serum-free medium (upper chamber). Add medium with 10% fetal bovine serum to the lower chamber as chemoattractant.
4. Incubate for 16–48 h, depending on invasiveness.
5. Remove non-invaded cells from the upper surface with a cotton swab.
6. Fix (methanol or 4% paraformaldehyde) and stain (crystal violet or DAPI).
7. Count cells in at least five random fields per insert with replicate inserts.
8. Run uncoated inserts in parallel as a migration control, and consider a proliferation control because proliferation can confound the count.

Quantification of the invasion index and a statistical comparison:

```python
import numpy as np
from scipy import stats

# Cells counted per field (n = 5 replicate inserts, synthetic data)
invaded_ctrl  = np.array([80, 90, 85, 75, 70])        # Matrigel, vehicle
migrated_ctrl = np.array([200, 210, 190, 205, 195])   # uncoated, vehicle
invaded_drug  = np.array([40, 45, 35, 50, 30])        # Matrigel, inhibitor
migrated_drug = np.array([195, 200, 205, 190, 210])   # uncoated, inhibitor

def invasion_index(invaded, migrated):
    """Mean invaded cells divided by mean migrated cells."""
    return invaded.mean() / migrated.mean()

idx_ctrl = invasion_index(invaded_ctrl, migrated_ctrl)
idx_drug = invasion_index(invaded_drug, migrated_drug)

t, p = stats.ttest_ind(invaded_ctrl, invaded_drug, equal_var=False)

print(f"Invasion index (vehicle):   {idx_ctrl:.2f}")
print(f"Invasion index (inhibitor): {idx_drug:.2f}")
print(f"Relative invasion (inhibitor/vehicle): {idx_drug / idx_ctrl:.2f}")
print(f"Welch t = {t:.2f}, " + ("p < 1e-4" if p < 1e-4 else f"p = {p:.4f}"))
```

**Output**

```plaintext
Invasion index (vehicle):   0.40
Invasion index (inhibitor): 0.20
Relative invasion (inhibitor/vehicle): 0.50
Welch t = 8.00, p < 1e-4
```

The synthetic inhibitor halves invasion without affecting the uncoated-insert migration control, which argues against a generic toxicity or motility effect. In real experiments, treat replicate inserts as the unit of replication and repeat across independent experiments.

#### In Vivo Models

| Model | Purpose |
| --- | --- |
| Orthotopic implantation | Tumor cells placed in the organ of origin. Spontaneous metastasis can be assessed. |
| Experimental metastasis (tail vein, intracardiac, intrasplenic or portal vein) | Tests post-intravasation steps (arrest, extravasation, colonization). Bypasses early steps. |
| Genetically engineered mouse models (for example, MMTV-PyMT breast, KPC pancreatic, RIP-Tag2 pancreatic islet) | Spontaneous metastasis in an immunocompetent context |
| Patient-derived xenografts | Preserve human tumor heterogeneity but require immunodeficient hosts |
| Zebrafish xenografts | Transparent embryos allow live imaging of dissemination |
| Chick chorioallantoic membrane | Rapid invasion and intravasation assays |
| Intravital multiphoton microscopy | Real-time imaging of motility, TMEM activity, intravasation |
| Bioluminescence imaging and barcoding or lineage tracing | Longitudinal burden tracking and clonal dynamics |

Behavior and metastatic patterns vary substantially between models, host strain, and injection route, so conclusions should be validated in more than one system.

---

### Therapeutic Considerations

| Approach | Status and notes |
| --- | --- |
| MMP inhibitors (marimastat, batimastat) | Failed in clinical trials, with musculoskeletal toxicity and limited efficacy. Contributing factors include poor selectivity, late-stage patient selection, and dual roles of some MMPs. |
| Bone-targeted agents | Bisphosphonates (zoledronic acid) and the anti-RANKL antibody denosumab reduce skeletal-related events in bone metastasis |
| FAK, Src, and integrin inhibitors | Studied in trials with limited success as single agents |
| Anti-angiogenic agents (for example, anti-VEGF) | Used in several cancers, with variable benefit for metastatic disease |
| Systemic therapy by tumor type | Endocrine therapy, HER2-targeted drugs, immune checkpoint inhibitors, and chemotherapy |
| Local ablative therapy for oligometastasis | Stereotactic radiotherapy, surgery, radiofrequency ablation |
| Dormancy-directed strategies | Under investigation. Aim to maintain dormancy or eliminate DTCs. Clinical efficacy remains unproven. |

No therapy is approved specifically as an "anti-invasion" or "anti-metastasis" drug as a class. Most treatment focuses on controlling established metastatic disease.

---

### Common Misconceptions

- **"Invasion equals metastasis."** Invasion is necessary for dissemination but not sufficient. Many invasive tumors metastasize rarely.
- **"EMT is all-or-none."** Hybrid and partial states are common and appear functionally important.
- **"CTCs always seed metastases."** The vast majority die or fail to initiate growth.
- **"MMPs only degrade matrix."** They also process signaling molecules, release growth factors, and modulate immunity.
- **"Metastases are genetically very different from primaries."** They usually share most drivers, with differences in subclonal composition, copy number, and epigenetic state.

---

### Conclusion

**Conclusion**

Invasion and metastasis form a multistep, highly inefficient cascade that depends on tumor-cell plasticity, cooperation with the tumor microenvironment, survival in circulation, and adaptation to the target organ. Local invasion relies on protease activity, adhesion dynamics, and contractility, with EMT and hybrid E/M states providing cellular flexibility. Dissemination can be early, and colonization is the dominant bottleneck, with dormancy creating long latency. Despite substantial mechanistic understanding, therapies that specifically prevent metastasis remain a major unmet clinical need.

---

**Related Topics**

- Epithelial–mesenchymal transition and cancer stem cells
- Extracellular matrix remodeling and mechanotransduction
- Tumor angiogenesis and lymphangiogenesis
- Circulating tumor cells and liquid biopsy
- Tumor microenvironment and cancer-associated fibroblasts
- Tumor dormancy and minimal residual disease
- Pre-metastatic niche and extracellular vesicles
- Cancer immunoediting and immunotherapy for metastatic disease
- Metastasis suppressor genes
- Tumor heterogeneity and clonal evolution
- Bone, brain, liver, and lung metastasis biology
- Preclinical models of metastasis and intravital imaging
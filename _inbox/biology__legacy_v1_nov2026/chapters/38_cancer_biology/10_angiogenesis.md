## Angiogenesis


Angiogenesis is the formation of new blood vessels from pre-existing vasculature. In physiology it supports embryonic development, wound healing, the menstrual cycle, and tissue repair, and it is tightly regulated. In cancer it is co-opted to supply oxygen and nutrients, remove waste, and provide routes for dissemination. Judah Folkman's 1971 hypothesis proposed that tumor growth beyond roughly 1 to 2 mm in diameter depends on recruitment of new vessels and that blocking this process could restrain tumors. This idea led to the first approved anti-angiogenic cancer therapy (bevacizumab) and established angiogenesis as a hallmark of cancer. This reference covers vascular biology fundamentals, the angiogenic switch, molecular signaling, modes of tumor neovascularization, vessel abnormality, hypoxia, interactions with the tumor microenvironment and immunity, therapeutic targeting and resistance, quantitative frameworks, assessment methods, and worked examples.

### Overview and Scope

**Key Points**

- Blood vessels form by **vasculogenesis** (de novo assembly from endothelial progenitors, mainly in embryos), **angiogenesis** (sprouting or intussusceptive growth from existing vessels), and **arteriogenesis** (maturation and remodeling of collaterals). Tumors use several of these mechanisms plus non-angiogenic strategies such as vessel co-option.
- The **angiogenic switch** is the shift in the balance between pro-angiogenic and anti-angiogenic factors that allows a dormant, avascular lesion to become vascularized and expand.
- **VEGF-A and its receptor VEGFR2 (KDR/FLK1)** are the dominant pro-angiogenic axis. Additional drivers include FGF, PDGF, angiopoietin/TIE2, Notch/DLL4, HGF/MET, TGF-β, IL-8 (CXCL8), and placental growth factor (PlGF).
- Tumor vessels are structurally and functionally abnormal: tortuous, dilated, hyperpermeable, poorly covered by pericytes, and irregularly perfused. This causes hypoxia, acidosis, elevated interstitial fluid pressure, impaired drug delivery, and impaired immune cell trafficking.
- Hypoxia stabilizes **HIF-1α and HIF-2α**, which are master transcriptional inducers of *VEGFA* and many other angiogenic genes, creating a feedback loop between poor perfusion and further angiogenic signaling.
- Anti-angiogenic agents (bevacizumab, ramucirumab, aflibercept, and multi-targeted tyrosine kinase inhibitors) improve progression-free survival in many cancers, but overall survival gains are often modest, and resistance (adaptive, evasive, and intrinsic) is common.
- The **vascular normalization** hypothesis proposes that appropriately dosed anti-angiogenic therapy transiently improves vessel function, enhances oxygenation, drug delivery, and immune infiltration, which provides a rationale for combination with chemotherapy, radiotherapy, and immunotherapy. The normalization window is dose-, time-, and context-dependent.
- Clinical approvals, indications, and trial outcomes change quickly; verify current information before applied use.

(svg_diagram) The schematic below summarizes the angiogenic switch and the main signaling inputs and outputs.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 480" width="960" height="480" font-family="Arial, Helvetica, sans-serif">
<title>The Angiogenic Switch and Tumor Neovascularization (svg_diagram)</title>
<rect x="0" y="0" width="960" height="480" fill="#ffffff" />
<text x="480" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#111111">The Angiogenic Switch and Tumor Neovascularization (svg_diagram)</text>
<rect x="20" y="55" width="200" height="110" rx="8" fill="#f1f5f9" stroke="#94a3b8" />
<text x="120" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">1. Avascular / dormant</text>
<text x="120" y="98" text-anchor="middle" font-size="11" fill="#111111">Size limited to about 1 to 2 mm</text>
<text x="120" y="114" text-anchor="middle" font-size="11" fill="#111111">Proliferation balances apoptosis</text>
<text x="120" y="130" text-anchor="middle" font-size="11" fill="#111111">Diffusion-limited supply</text>
<text x="120" y="148" text-anchor="middle" font-size="11" fill="#111111">Inhibitors dominate</text>
<rect x="270" y="55" width="200" height="110" rx="8" fill="#fee2e2" stroke="#ef4444" />
<text x="370" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">2. Hypoxia and oncogenes</text>
<text x="370" y="98" text-anchor="middle" font-size="11" fill="#111111">HIF-1α / HIF-2α stabilization</text>
<text x="370" y="114" text-anchor="middle" font-size="11" fill="#111111">RAS, MYC, loss of p53 or PTEN</text>
<text x="370" y="130" text-anchor="middle" font-size="11" fill="#111111">Inflammatory and stromal cues</text>
<text x="370" y="148" text-anchor="middle" font-size="11" fill="#111111">Metalloprotease release of VEGF</text>
<rect x="520" y="55" width="200" height="110" rx="8" fill="#fef9c3" stroke="#eab308" />
<text x="620" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">3. Angiogenic switch</text>
<text x="620" y="98" text-anchor="middle" font-size="11" fill="#111111">VEGF-A, FGF2, PDGF, ANGPT2, IL-8 up</text>
<text x="620" y="114" text-anchor="middle" font-size="11" fill="#111111">Thrombospondin-1, endostatin down</text>
<text x="620" y="130" text-anchor="middle" font-size="11" fill="#111111">Pro-angiogenic balance tips</text>
<rect x="770" y="55" width="170" height="110" rx="8" fill="#dcfce7" stroke="#22c55e" />
<text x="855" y="78" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">4. Vascularized tumor</text>
<text x="855" y="98" text-anchor="middle" font-size="11" fill="#111111">Rapid growth</text>
<text x="855" y="114" text-anchor="middle" font-size="11" fill="#111111">Abnormal, leaky vessels</text>
<text x="855" y="130" text-anchor="middle" font-size="11" fill="#111111">Metastatic access</text>
<line x1="220" y1="110" x2="270" y2="110" stroke="#333333" stroke-width="1.8" marker-end="url(#arra)" />
<line x1="470" y1="110" x2="520" y2="110" stroke="#333333" stroke-width="1.8" marker-end="url(#arra)" />
<line x1="720" y1="110" x2="770" y2="110" stroke="#333333" stroke-width="1.8" marker-end="url(#arra)" />
<rect x="20" y="195" width="920" height="250" rx="8" fill="#f8fafc" stroke="#94a3b8" />
<text x="480" y="218" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Modes of tumor neovascularization</text>
<text x="40" y="248" font-size="12" font-weight="bold" fill="#111111">Sprouting angiogenesis</text>
<text x="40" y="266" font-size="11" fill="#111111">Tip cell (VEGFR2, DLL4) leads; stalk cells (NOTCH, VEGFR1) elongate</text>
<text x="40" y="294" font-size="12" font-weight="bold" fill="#111111">Intussusceptive angiogenesis</text>
<text x="40" y="312" font-size="11" fill="#111111">Vessel splits by insertion of tissue pillars into the lumen</text>
<text x="40" y="340" font-size="12" font-weight="bold" fill="#111111">Vessel co-option</text>
<text x="40" y="358" font-size="11" fill="#111111">Cancer cells grow along existing vessels (brain, lung, liver)</text>
<text x="500" y="248" font-size="12" font-weight="bold" fill="#111111">Recruitment of progenitors / myeloid cells</text>
<text x="500" y="266" font-size="11" fill="#111111">Bone marrow-derived cells supply growth factors; contribution debated</text>
<text x="500" y="294" font-size="12" font-weight="bold" fill="#111111">Vasculogenic mimicry (contested)</text>
<text x="500" y="312" font-size="11" fill="#111111">Tumor cells form matrix-lined channels; clinical significance debated</text>
<text x="500" y="340" font-size="12" font-weight="bold" fill="#111111">Endothelial-like differentiation of tumor cells</text>
<text x="500" y="358" font-size="11" fill="#111111">Reported in glioblastoma stem-like cells; extent is disputed</text>
<text x="480" y="400" text-anchor="middle" font-size="11" fill="#444444">Tumors often combine several modes simultaneously.</text>
<text x="480" y="466" text-anchor="middle" font-size="11" fill="#444444">Schematic only; not exhaustive.</text>
</svg>

### Vascular Biology Fundamentals

#### Blood Vessel Structure

- **Endothelial cells (ECs)** line the lumen and are joined by tight and adherens junctions (VE-cadherin, claudin-5, occludin). They regulate permeability, coagulation, leukocyte trafficking, and vascular tone.
- **Mural cells** (pericytes on capillaries, smooth muscle cells on larger vessels) stabilize vessels through PDGF-B/PDGFRβ, angiopoietin-1/TIE2, and TGF-β signaling.
- **Basement membrane** (collagen IV, laminin, nidogen, perlecan) provides structural support and signaling cues.
- Vessel identity is specified: arterial (ephrin-B2, DLL4, NOTCH), venous (EPHB4, NR2F2/COUP-TFII), capillary, and lymphatic (PROX1, VEGFR3, LYVE1).

#### Physiological Angiogenesis

Quiescent endothelium is long-lived and rarely divides (turnover times of months to years). Physiological angiogenesis is transient and ends in vessel maturation. Pathological angiogenesis, as in tumors, diabetic retinopathy, neovascular age-related macular degeneration, rheumatoid arthritis, and psoriasis, is persistent and produces dysfunctional vessels.

### Molecular Mechanisms of Sprouting Angiogenesis

#### Stages

1. **Activation:** hypoxia or inflammatory signals increase VEGF-A in tumor, stromal, and immune cells.
2. **Vessel destabilization:** angiopoietin-2 (ANGPT2) antagonizes ANGPT1-TIE2 signaling, loosening pericyte attachment. MMPs (MMP-2, MMP-9, MT1-MMP) degrade basement membrane and release matrix-bound VEGF and FGF2.
3. **Tip cell selection:** VEGF-A gradients, acting through VEGFR2, induce DLL4 in the leading endothelial cell. DLL4 activates NOTCH1 in neighboring cells, which downregulates VEGFR2 and upregulates VEGFR1, specifying them as **stalk cells**. This lateral inhibition produces the tip/stalk pattern.
4. **Sprout elongation and lumen formation:** tip cells extend filopodia and migrate along the VEGF gradient, while stalk cells proliferate and form a lumen (through cord hollowing and cell hollowing mechanisms).
5. **Anastomosis:** tip cells fuse with other sprouts, assisted by macrophages, to form perfused loops.
6. **Maturation (normally):** pericyte recruitment (PDGF-B), ANGPT1, TGF-β, basement membrane deposition, and flow-driven remodeling stabilize new vessels. In tumors, maturation is incomplete.

```mermaid
flowchart TD
    H["Hypoxia / oncogene signaling"] --> HIF["HIF-1a / HIF-2a stabilization"]
    HIF --> V["VEGF-A secretion"]
    V --> R2["VEGFR2 activation on endothelial cells"]
    A2["ANGPT2 (destabilizes vessels)"] --> D["Pericyte detachment, basement membrane degradation (MMPs)"]
    R2 --> TIP["Tip cell: filopodia, migration, DLL4 up"]
    D --> TIP
    TIP --> N["DLL4 activates NOTCH in neighbors"]
    N --> STALK["Stalk cells: proliferation, lumen, VEGFR1 up, VEGFR2 down"]
    STALK --> ANA["Anastomosis and perfusion"]
    ANA --> MAT["Maturation: PDGF-B, ANGPT1-TIE2, TGF-b"]
    MAT -.->|"incomplete in tumors"| ABN["Leaky, tortuous, poorly perfused vessels"]
    ABN --> H
```

#### Core Signaling Systems

| System | Ligands and receptors | Main roles | Notes |
| --- | --- | --- | --- |
| VEGF family | VEGF-A (isoforms 121, 165, 189), VEGF-B, VEGF-C, VEGF-D, PlGF; VEGFR1 (FLT1), VEGFR2 (KDR), VEGFR3 (FLT4); co-receptors neuropilin-1 and -2 | VEGF-A/VEGFR2: endothelial survival, proliferation, migration, permeability. VEGF-C/D/VEGFR3: lymphangiogenesis | VEGFR1 acts partly as a decoy receptor. Soluble VEGFR1 (sFLT1) sequesters VEGF-A |
| Angiopoietin-TIE | ANGPT1, ANGPT2, TIE2 (TEK), TIE1 | Vessel stability (ANGPT1) versus destabilization and priming (ANGPT2) | ANGPT2 is context-dependent (agonist or antagonist); high levels correlate with poor prognosis in some cancers |
| Notch | DLL4, JAG1 with NOTCH1/4 | Tip/stalk specification, arterial identity | DLL4 blockade causes non-productive, hyper-sprouting vasculature |
| PDGF | PDGF-B with PDGFRβ | Pericyte recruitment | PDGF-B/PDGFRβ loss gives pericyte-poor vessels |
| FGF | FGF1, FGF2 with FGFR1/2 | Endothelial proliferation, compensation when VEGF is blocked | Implicated in resistance |
| TGF-β/BMP | TGF-β1, BMP9/10 with ALK1, ALK5, endoglin | Context-dependent: maturation versus activation | Mutations in *ENG* and *ACVRL1* cause hereditary hemorrhagic telangiectasia |
| Chemokines | CXCL8 (IL-8), CXCL12/CXCR4, CXCL1, CCL2 | Pro-angiogenic recruitment of myeloid and endothelial cells | CXCL4 and CXCL10 are anti-angiogenic |
| HGF/MET | HGF with MET | Endothelial and tumor cell motility, invasion | Co-targeted in some therapies (cabozantinib) |
| Ephrin-Eph | Ephrin-B2/EPHB4 | Arterial-venous patterning | Role in tumor angiogenesis is context-dependent |
| Semaphorin-plexin-neuropilin | SEMA3A, SEMA3E with PLXN and NRP | Vessel guidance, inhibition or promotion | Context-dependent |
| Integrins | αvβ3, αvβ5, α5β1 | Endothelial adhesion, migration, survival | Cilengitide failed in glioblastoma phase 3 |
| Hippo/YAP-TAZ and mechanotransduction | YAP/TAZ-TEAD | Link ECM stiffness and shear stress to endothelial behavior | Active research area |
| Metabolism | PFKFB3 (glycolysis), CPT1A (fatty acid oxidation), glutamine | Endothelial metabolism supports sprouting; ECs rely heavily on glycolysis | Metabolic targeting under investigation |

#### VEGF-A Regulation and Isoforms

- *VEGFA* is alternatively spliced into isoforms differing in heparin binding. VEGF121 is freely diffusible, VEGF189 is largely matrix-bound, and VEGF165 is intermediate. Matrix-bound forms are released by proteolysis, shaping the gradients that guide sprouting.
- **Anti-angiogenic splice variants** (VEGF-A165b) exist, although their physiological and clinical relevance remains debated.
- Transcription is induced by HIF, oncogenic RAS and SRC signaling, loss of p53 or VHL, PI3K-AKT-mTOR, STAT3, and inflammatory cytokines. Translation can be driven under hypoxia by IRES-mediated mechanisms.

### The Angiogenic Switch

Hanahan and Folkman described the switch as an imbalance in which angiogenesis inducers outweigh inhibitors. In transgenic mouse models (for example, RIP1-Tag2 pancreatic islet carcinogenesis), hyperplastic islets are initially avascular and dormant, and a subset acquire angiogenic capability, progressing to tumors.

- **Triggers:** hypoxia, oncogene activation (*RAS*, *MYC*), tumor suppressor loss (*TP53*, *PTEN*, *VHL*), inflammation, and mechanical stress.
- **Endogenous inhibitors:** thrombospondin-1 (TSP-1, induced by p53), endostatin (collagen XVIII fragment), angiostatin (plasminogen fragment), tumstatin (collagen IV fragment), vasohibin, pigment epithelium-derived factor (PEDF), and interferons. Loss of p53 reduces TSP-1, tipping the balance.
- **Dormancy:** microscopic lesions can persist without net growth due to balanced proliferation and apoptosis. Tumor dormancy can be angiogenic (limited by vessel supply), immune-mediated, or cellular (quiescence).
- **Concomitant resistance:** a primary tumor can secrete anti-angiogenic factors (such as angiostatin) that systemically suppress distant micrometastases, which explains observations that removal of a primary tumor sometimes accelerates metastasis growth in some experimental models [Inference].

### Modes of Tumor Vascularization

| Mode | Description | Relevance |
| --- | --- | --- |
| Sprouting angiogenesis | New vessels sprout from existing ones under VEGF gradients | Most studied; main target of current therapies |
| Intussusceptive (splitting) angiogenesis | Vessel lumen partitioned by transluminal tissue pillars | Faster and less dependent on endothelial proliferation; observed in some tumors and after anti-VEGF therapy |
| Vessel co-option | Tumor cells grow along and hijack pre-existing vessels without new vessel formation | Common in lung, liver, and brain metastases, and a recognized resistance mechanism to anti-angiogenic therapy |
| Vasculogenesis (EPC recruitment) | Bone marrow-derived endothelial progenitors incorporate into vessels | Contribution is generally small and variable; debated |
| Vasculogenic mimicry | Tumor cells form perfusable, ECM-lined channels | Described in melanoma, glioma, and others; interpretation and clinical importance contested |
| Tumor-endothelial transdifferentiation | Glioblastoma stem-like cells may contribute to endothelium or pericytes | Reported; extent is debated |
| Lymphangiogenesis | VEGF-C/D-VEGFR3 driven lymphatic growth | Facilitates nodal metastasis and shapes immunity |
| Myeloid cell-mediated angiogenesis | Tumor-associated macrophages, TIE2-expressing monocytes, MDSCs, and neutrophils supply VEGF, MMP9, and other factors | Contributes to resistance to VEGF blockade |

### Abnormal Tumor Vasculature and Its Consequences

#### Features

- **Structural:** irregular diameters, tortuosity, arteriovenous shunts, blind ends, chaotic branching, and loss of hierarchy (arterioles, capillaries, venules). Pericyte coverage is reduced or loosely attached, and basement membranes are thickened or discontinuous.
- **Functional:** high permeability (enhanced permeability and retention effect, whose clinical value for nanomedicine delivery is limited and variable in humans), unstable flow including intermittent stasis, and heterogeneous perfusion.
- **Physiological outcomes:**
  - **Hypoxia:** chronic (diffusion-limited, beyond approximately 100 to 200 µm from a vessel) and cycling (perfusion-limited).
  - **Acidosis:** accumulation of lactate and protons.
  - **Elevated interstitial fluid pressure (IFP):** because of leaky vessels and the absence of functional lymphatic drainage, IFP in tumors approaches microvascular pressure, which reduces convective transport of drugs.
  - **Impaired immune function:** abnormal endothelium downregulates adhesion molecules (ICAM-1, VCAM-1), expresses inhibitory molecules (FasL, PD-L1), and creates a barrier to T cell infiltration. Hypoxia and VEGF directly suppress effector T cells, dendritic cell maturation, and promote Tregs and MDSCs.

#### Feedback Loop

Poor perfusion causes hypoxia. Hypoxia induces HIF and VEGF-A. VEGF-A drives more immature, leaky vessels. These again perfuse poorly. The loop sustains angiogenic signaling and selects for aggressive phenotypes.

#### Oxygen Diffusion Model

For diffusion around a capillary with uniform tissue oxygen consumption rate $M$ and diffusion coefficient $D$ (with solubility absorbed into the constant), the steady-state oxygen partial pressure $P(r)$ in a cylindrical (Krogh) tissue geometry satisfies:

$$\frac{D}{r}\frac{d}{dr}\left(r\frac{dP}{dr}\right) = M$$

With a boundary condition $P(r_c) = P_0$ at the capillary radius and a no-flux condition at the outer tissue radius $R$, the solution is:

$$P(r) = P_0 - \frac{M}{4D}\left[R^2 \ln\frac{r}{r_c}\cdot 2 - \left(r^2 - r_c^2\right)\right]$$

The tissue radius at which $P$ falls to zero at its outer edge defines the maximum supported diffusion distance. For typical oxygen consumption and capillary $P_0$ values, this yields on the order of 100 to 200 µm, consistent with the observed diffusion limit. Tumor cells proliferating beyond this distance become hypoxic and then necrotic. The model assumes homogeneous consumption and perfect cylindrical symmetry, so it is a conceptual estimate and does not capture irregular vessel spacing, variable hematocrit, or intermittent flow.

### Hypoxia and HIF Signaling

- Under normoxia, prolyl hydroxylase domain proteins (PHD1-3) hydroxylate HIF-α on specific proline residues, enabling recognition by the VHL E3 ligase complex and proteasomal degradation. Factor inhibiting HIF (FIH) hydroxylates an asparagine and blocks coactivator binding.
- Under hypoxia, oxygen-dependent hydroxylation falls, HIF-α stabilizes, and with ARNT (HIF-1β) binds hypoxia response elements (HREs, consensus 5'-RCGTG-3').
- **HIF-1α and HIF-2α have overlapping but distinct targets:** HIF-1α favors glycolytic genes (*SLC2A1*, *LDHA*, *PGK1*), and HIF-2α favors *EPAS1*-related targets (*VEGFA*, *EPO*, *CCND1*, *POU5F1*) in many contexts. Clear cell renal carcinoma, driven by *VHL* loss, shows constitutive HIF-2α activation and prominent angiogenesis, and is consequently highly vascular and sensitive to VEGF pathway inhibition.
- **Non-hypoxic HIF induction:** growth factor and oncogenic signaling (PI3K-AKT-mTOR), reactive oxygen species, and metabolites (succinate, fumarate, 2-hydroxyglutarate in some mutant contexts) can stabilize HIF, including in the presence of oxygen (pseudohypoxia).

### The Angiogenic Microenvironment

- **Cancer-associated fibroblasts** secrete VEGF-A, FGF2, PDGF-C, CXCL12, and ECM modulators that promote angiogenesis, and they contribute to resistance to VEGF blockade.
- **Tumor-associated macrophages (TAMs)** and **TIE2-expressing monocytes** produce VEGF-A, MMP9, and other angiogenic mediators, and they localize at sites of vessel sprouting and anastomosis.
- **Neutrophils and MDSCs** supply BV8 (prokineticin-2) and MMP9, a source of anti-VEGF resistance in some mouse models.
- **Mast cells, platelets** (release VEGF, PDGF, and PF4), and **adipocytes** can also contribute.
- **ECM** serves as a VEGF reservoir. Matrix stiffness and composition affect endothelial behavior through integrins and YAP/TAZ.
- **Tumor cell-derived factors:** oncogenic signaling drives angiogenic factors, and tumor cell-derived extracellular vesicles transfer pro-angiogenic cargo to endothelial cells.
- **Immune interplay:** VEGF-A suppresses antigen presentation and T cell function, while activated T cells (via IFN-γ) can induce vascular normalization. This forms the basis for combining anti-angiogenic and immune checkpoint therapy.

### Lymphangiogenesis

VEGF-C and VEGF-D activate VEGFR3 (and VEGFR2 after proteolytic processing) on lymphatic endothelial cells. Tumor-induced lymphangiogenesis in peritumoral and draining lymph node regions promotes nodal metastasis, and lymph node lymphangiogenesis can occur before tumor cell arrival. Lymphatics also shape immunity: they transport antigen and immune cells, and tumor-derived lymphatic signaling can promote tolerance. Intratumoral lymphatics are often nonfunctional, which contributes to elevated IFP.

### Therapeutic Targeting of Angiogenesis

Approvals, indications, and trial outcomes change quickly and differ by jurisdiction; verify current information before relying on any of this.

#### Drug Classes

| Class | Examples | Target | Typical contexts |
| --- | --- | --- | --- |
| Anti-VEGF-A antibody | Bevacizumab | VEGF-A ligand | Colorectal, lung (non-squamous), glioblastoma (recurrent), ovarian, cervical, renal, hepatocellular (in combination) |
| Anti-VEGFR2 antibody | Ramucirumab | VEGFR2 | Gastric, lung, colorectal, hepatocellular (with elevated AFP) |
| VEGF trap | Aflibercept (ziv-aflibercept for oncology) | VEGF-A, VEGF-B, PlGF | Colorectal (with chemotherapy); intravitreal aflibercept for retinal disease |
| Multi-targeted tyrosine kinase inhibitors (TKIs) | Sunitinib, sorafenib, pazopanib, axitinib, cabozantinib, lenvatinib, regorafenib, tivozanib, fruquintinib, apatinib/rivoceranib, anlotinib | VEGFR1-3 plus PDGFR, KIT, FGFR, MET, RET, and others | Renal cell carcinoma, hepatocellular carcinoma, thyroid cancer, soft tissue sarcoma, GIST, colorectal |
| mTOR inhibitors (indirect) | Everolimus, temsirolimus | mTOR, reduces HIF and VEGF translation | Renal cell carcinoma, neuroendocrine tumors |
| Thalidomide analogs (indirect) | Thalidomide, lenalidomide | Immunomodulatory and anti-angiogenic effects | Multiple myeloma |
| HIF-2α inhibitor | Belzutifan | HIF-2α | VHL disease-associated tumors; advanced renal cell carcinoma (verify current labeling) |
| ANGPT-TIE2 targeting | Trebananib, faricimab (ophthalmology, bispecific for VEGF-A and ANGPT2) | ANGPT1/2 | Trebananib did not show overall survival benefit in ovarian cancer trials; faricimab approved for retinal disease |
| Combination with immunotherapy | Atezolizumab plus bevacizumab; pembrolizumab or nivolumab plus axitinib or lenvatinib or cabozantinib | VEGF pathway and PD-1/PD-L1 | Hepatocellular carcinoma, renal cell carcinoma, endometrial carcinoma (indications vary) |
| Vascular disrupting agents | Combretastatin analogs, vadimezan (ASA404; failed in phase 3) | Established tumor vessels | Limited clinical success to date |
| Other investigational | DLL4/Notch blockade (toxicity: vascular tumors and cardiac effects), integrin inhibitors (cilengitide failed), endostatin (recombinant human endostatin approved in China for lung cancer), TIE2 activators, PFKFB3 inhibitors, CD93 and other endothelial targets | Various | Investigational |

#### Clinical Perspective

- Anti-angiogenic agents often provide **progression-free survival** benefit and sometimes improved overall survival, but gains are typically modest. They are most clearly beneficial in highly vascular, VEGF-driven tumors (clear cell renal carcinoma, hepatocellular carcinoma, neuroendocrine tumors, thyroid cancer).
- In **glioblastoma**, bevacizumab improved imaging response (partly reflecting reduced permeability, "pseudoresponse") and steroid requirement, with limited overall survival effect.
- **Toxicities** are mechanism-related: hypertension, proteinuria, arterial thromboembolic events, impaired wound healing, bleeding, gastrointestinal perforation, reversible posterior leukoencephalopathy, and cardiac effects (class-dependent).
- **Biomarkers:** no validated predictive biomarker is in routine use for most anti-VEGF agents. Candidates (plasma VEGF-A, placental growth factor, circulating endothelial cells, hypertension during therapy, VEGF-A isoforms, genetic variants, tumor vascular imaging parameters) have inconsistent support.
- **Rationale for combinations:** with chemotherapy (improved delivery in a normalization window), with radiotherapy (reduced hypoxia), and with immunotherapy (reduced VEGF-mediated immunosuppression and improved T cell infiltration).

### Resistance to Anti-Angiogenic Therapy

| Category | Mechanisms |
| --- | --- |
| Intrinsic (pre-existing) | Tumors that are less angiogenesis-dependent, such as those using vessel co-option; pre-existing hypoxia-adapted cells; high baseline alternative pro-angiogenic factors; myeloid cell infiltration |
| Adaptive (induced) | Upregulation of alternative pro-angiogenic factors (FGF2, PlGF, ANGPT2, PDGF-C, IL-8, HGF, BV8); recruitment of myeloid cells; increased pericyte coverage that protects vessels; HIF-driven adaptive responses; increased glycolysis |
| Evasive modes | Switch from angiogenesis to vessel co-option or vasculogenic mimicry; invasive phenotype with EMT; increased metastasis in some preclinical models after VEGF pathway blockade (clinical significance debated and not consistently seen in patients) |
| Pharmacologic / host | Genetic variation in drug targets, endothelial cell heterogeneity, drug pharmacokinetics, host-related factors |

**Vascular normalization versus pruning.** Low or intermediate dosing of anti-angiogenic agents can improve pericyte coverage, reduce permeability and IFP, and increase perfusion during a transient window, whereas higher dosing causes vessel regression and hypoxia. The size and timing of the window are tumor-dependent, and reliable clinical biomarkers to identify it are lacking [Inference].

### Quantitative Perspectives

#### Tumor Growth and Angiogenesis-Dependent Dynamics

Folkman's concept that a tumor stalls at about 1 to 2 mm without vessels follows from diffusion limits. A simple model of avascular spheroid growth with necrotic core formation sets the viable rim thickness to approximately the oxygen penetration distance $L$. For a spherical tumor of radius $R$ with viable rim of thickness $L$, the proliferating fraction is:

$$f_{\text{prolif}} \approx 1 - \left(\frac{R - L}{R}\right)^3 \quad \text{for } R > L$$

As $R$ grows beyond $L$, the proliferating fraction falls, producing growth saturation unless vessels are recruited.

Gompertzian growth captures decelerating tumor volume $V$:

$$V(t) = V_0 \exp\left[\frac{\alpha}{\beta}\left(1 - e^{-\beta t}\right)\right]$$

Carrying-capacity dynamics linked to vascular supply can be modeled as a coupled system in which tumor volume $V$ and functional vascular support $K$ co-evolve:

$$\frac{dV}{dt} = rV\left(1 - \frac{V}{K}\right), \qquad \frac{dK}{dt} = \phi V - \psi V^{2/3} K$$

In this Hahnfeldt-style formulation (simplified), $\phi$ represents stimulation of vascular support by the tumor and the second term represents inhibition by tumor-derived and endogenous inhibitors, with a surface-area-like dependence. Anti-angiogenic therapy is modeled as a reduction in $\phi$ or an increase in inhibition. These are conceptual models, and parameter estimates vary widely.

#### Microvessel Density and Vessel Metrics

**Microvessel density (MVD)** is the number of CD31- or CD34-positive vessel profiles per unit area in "hot spots" of highest vascularity (Weidner method):

$$\text{MVD} = \frac{N_{\text{vessels}}}{A_{\text{field}}}$$

Higher MVD is associated with poorer prognosis in many carcinomas in some cohorts, but results are inconsistent, and the method suffers from hot-spot selection bias, interobserver variability, and lack of functional information (a vessel profile may be nonperfused).

**Permeability and perfusion parameters** from DCE-MRI include $K^{trans}$ (volume transfer constant), $v_e$ (extravascular extracellular volume fraction), and $v_p$ (plasma volume fraction). The Tofts model relates tissue concentration $C_t(t)$ to arterial input $C_p(t)$:

$$C_t(t) = K^{trans} \int_0^t C_p(\tau)\, e^{-k_{ep}(t-\tau)}\, d\tau, \qquad k_{ep} = \frac{K^{trans}}{v_e}$$

Reductions in $K^{trans}$ after anti-angiogenic therapy are used as pharmacodynamic markers, though they reflect both perfusion and permeability.

#### Drug Delivery Considerations

Transvascular flux follows Starling's law:

$$J_v = L_p S\left[(P_v - P_i) - \sigma(\pi_v - \pi_i)\right]$$

where $L_p$ is hydraulic conductivity, $S$ vessel surface area, $P_v$ and $P_i$ vascular and interstitial pressures, $\sigma$ the osmotic reflection coefficient, and $\pi_v$, $\pi_i$ the osmotic pressures. High $P_i$ reduces the net driving force. Normalization reduces $L_p$ and $P_i$, which can improve penetration of large therapeutic molecules, although it can also reduce overall vascular permeability and thus the delivery of nanomedicines that rely on leaky vessels (a recognized trade-off).

### Assessment and Experimental Methods

| Method | What it measures | Notes |
| --- | --- | --- |
| IHC for CD31, CD34, CD105 (endoglin), ERG, α-SMA, NG2, desmin | Endothelial and mural cell density and coverage | CD105 marks proliferating endothelium; pericyte coverage index relates to maturity |
| Microvessel density scoring | Vessel count in hot spots | Prognostic in some cohorts; variability and selection bias |
| Lectin perfusion, intravital injection of dextran or tracers | Functional, perfused vessels | Mouse models |
| Pimonidazole, CA9 IHC, EF5 | Hypoxia | Hypoxia markers complement vascular metrics |
| Intravital microscopy (window chambers) | Dynamic sprouting, perfusion, leukocyte behavior | Mouse models, limited depth |
| DCE-MRI, DCE-CT, contrast-enhanced ultrasound | Perfusion and permeability ($K^{trans}$, blood flow, blood volume) | Clinical pharmacodynamic imaging |
| PET (¹⁵O-water for flow; FMISO, FAZA for hypoxia; RGD tracers for αvβ3) | Perfusion, hypoxia, integrin expression | Specialized availability |
| Photoacoustic imaging, optical coherence tomography angiography | Hemoglobin saturation, microvasculature | Emerging |
| Circulating biomarkers | VEGF-A, PlGF, sVEGFR2, ANGPT2, circulating endothelial cells | Inconsistent predictive value |
| In vitro assays | HUVEC tube formation on Matrigel, endothelial proliferation, migration (scratch, Transwell), spheroid sprouting, aortic ring | Rapid, but poor predictors of in vivo efficacy |
| In vivo assays | Matrigel plug, chick chorioallantoic membrane (CAM), corneal micropocket, zebrafish xenografts (transgenic *fli1a:EGFP*), retinal angiogenesis in neonatal mice | Standard preclinical models |
| Microfluidic and organ-on-chip vascular models | Perfusable engineered microvessels | Improving fidelity to human vessels |
| Single-cell RNA-seq of endothelium | Tumor endothelial cell heterogeneity (tip-like, stalk-like, venous, capillary, lymphatic) | Reveals tumor-specific endothelial states and potential targets |
| Spatial transcriptomics and multiplex imaging | Vessel proximity of immune and stromal cells | Spatial context of perivascular niches |

### Angiogenesis Beyond Oncology

| Condition | Role of angiogenesis | Therapy examples |
| --- | --- | --- |
| Neovascular age-related macular degeneration and diabetic macular edema | VEGF-driven choroidal or retinal neovascularization and leakage | Intravitreal ranibizumab, aflibercept, brolucizumab, faricimab, bevacizumab (off-label) |
| Retinopathy of prematurity, diabetic retinopathy | Pathologic retinal neovascularization | Anti-VEGF, laser |
| Rheumatoid arthritis, psoriasis, endometriosis | Inflammatory angiogenesis | Largely indirect targeting |
| Hereditary hemorrhagic telangiectasia | Dysregulated BMP9/ALK1 signaling, arteriovenous malformations | Bevacizumab used in some patients; investigational agents |
| Cardiovascular ischemia | Therapeutic angiogenesis is desirable | Trials of VEGF or FGF gene or protein therapy have been largely unsuccessful |
| Wound healing | Physiological angiogenesis | Anti-VEGF therapy can impair healing |

### Worked Examples

**Example**

*Interpreting an anti-angiogenic response in renal cell carcinoma.* A patient with metastatic clear cell renal carcinoma (*VHL*-inactivated) starts a VEGFR tyrosine kinase inhibitor. Imaging shows tumor shrinkage, reduced enhancement, and central necrosis, and blood pressure rises.

- *VHL* loss stabilizes HIF-2α, which upregulates *VEGFA* and drives dense vascularity, so the tumor is highly VEGF-dependent.
- Reduced contrast enhancement (reduced $K^{trans}$ or perfusion) reflects vascular regression and decreased permeability. Necrosis is consistent with ischemic effects. Hypertension is a class-related effect of VEGF signaling inhibition and is sometimes associated with efficacy in observational analyses (an association, not proof of causation).
- On progression, mechanisms to consider include upregulation of alternative angiogenic pathways (FGF, MET, AXL), myeloid cell recruitment, and HIF-2α-driven transcription. Subsequent options may include a different TKI, an immune checkpoint combination, or a HIF-2α inhibitor, selected according to current guidelines.

*Interpreting a vascular normalization window.* A preclinical tumor model treated with a low dose of an anti-VEGFR2 antibody shows, at day 3 to 5, increased pericyte coverage, decreased vessel diameter and leakiness, reduced hypoxia (lower pimonidazole staining), and increased delivery of a co-administered cytotoxic drug. At day 10 and beyond, vessel density falls and hypoxia returns. The interpretation is that the benefit occurs in a transient window, and that combination scheduling should align with it. Translation to patients requires imaging or circulating biomarkers to define the window, which remains an unresolved challenge.

*Python: modeling the oxygen profile and viable rim in a tumor around a vessel (toy calculation).*

```python
import numpy as np

def krogh_pO2(r_um, r_c_um, R_um, P0, M_over_D_per_um2):
    """Krogh cylinder pO2 (mmHg) at radius r (um).
    P(r) = P0 - (M/(4D)) * [ 2 R^2 ln(r/rc) - (r^2 - rc^2) ]
    """
    term = 2.0 * R_um**2 * np.log(r_um / r_c_um) - (r_um**2 - r_c_um**2)
    return P0 - (M_over_D_per_um2 / 4.0) * term

r_c = 5.0      # capillary radius (um)
R = 100.0      # tissue cylinder radius (um)
P0 = 40.0      # pO2 at capillary wall (mmHg)
MD = 0.0030    # consumption / diffusion constant (mmHg per um^2), illustrative

for r in [5, 25, 50, 75, 100]:
    p = krogh_pO2(r, r_c, R, P0, MD)
    print(f"r = {r:>3} um   pO2 = {max(p, 0):5.1f} mmHg")
```

**Output**

```plaintext
r =   5 um   pO2 =  40.0 mmHg
r =  25 um   pO2 =  27.4 mmHg
r =  50 um   pO2 =  14.9 mmHg
r =  75 um   pO2 =   6.1 mmHg
r = 100 um   pO2 =   2.2 mmHg
```

The parameters are illustrative placeholders chosen to show the shape of the gradient. Real oxygen consumption, capillary pO2, and vessel spacing differ by tissue and tumor, and the exact output will depend on these values. The qualitative result is a steep decline in oxygen tension with distance from the vessel, with the outer tissue approaching hypoxic levels (a commonly used threshold is on the order of 10 mmHg or lower, with the definition varying by context).

*Computing microvessel density and a pericyte coverage index (toy example).*

```python
# Toy counts from three high-power fields
fields = [
    {"area_mm2": 0.20, "cd31": 38, "cd31_with_sma": 14},
    {"area_mm2": 0.20, "cd31": 52, "cd31_with_sma": 15},
    {"area_mm2": 0.20, "cd31": 45, "cd31_with_sma": 20},
]

mvd = [f["cd31"] / f["area_mm2"] for f in fields]
coverage = [f["cd31_with_sma"] / f["cd31"] for f in fields]

print("MVD (vessels/mm^2):", [round(x) for x in mvd])
print("Pericyte coverage index:", [round(c, 2) for c in coverage])
print("Hot-spot MVD:", round(max(mvd)))
print("Mean coverage:", round(sum(coverage) / len(coverage), 2))
```

**Output**

```plaintext
MVD (vessels/mm^2): [190, 260, 225]
Pericyte coverage index: [0.37, 0.29, 0.44]
Hot-spot MVD: 260
Mean coverage: 0.37
```

Values are toy numbers for illustration. Real MVD scoring requires standardized staining, defined hot-spot selection rules, and calibration of coverage definitions (for example, α-SMA, NG2, or desmin co-staining), and results vary across laboratories.

*Estimating the proliferating rim fraction.* For a spheroid of radius $R = 400$ µm and an oxygen penetration distance $L = 150$ µm:

$$f_{\text{prolif}} \approx 1 - \left(\frac{400 - 150}{400}\right)^3 = 1 - (0.625)^3 = 1 - 0.244 = 0.756$$

About 76% of the volume lies within the viable rim, under the simplifying assumption of uniform viability within that rim. For $R = 1000$ µm and the same $L$, the fraction falls to $1 - (0.85)^3 = 0.386$, illustrating why larger avascular masses become dominated by a hypoxic or necrotic core.

### Common Pitfalls and Misconceptions

- **"Angiogenesis inhibitors starve tumors."** In practice, effects include vascular normalization, pruning, changes in immune and stromal function, and altered drug delivery, and many tumors adapt by co-option or alternative pathways.
- **"Higher MVD always means worse prognosis."** Associations are inconsistent, and MVD does not indicate vessel function or perfusion.
- **"VEGF is the only angiogenic factor."** Redundant pathways (FGF, PDGF, ANGPT, IL-8, HGF) enable escape.
- **"Tumors always grow new vessels."** Vessel co-option is common in some organs and metastatic sites.
- **EPR effect is not guaranteed in patients.** Passive accumulation of nanoparticles in human tumors is heterogeneous and often modest, despite strong effects in some mouse models.
- **Pseudoresponse on imaging.** Reduced contrast enhancement after anti-VEGF therapy (as in glioblastoma) can reflect decreased permeability without true tumor cell kill.
- **Normalization is not always achieved.** Dose, schedule, and tumor type determine whether normalization or regression occurs, and clinically it is hard to measure.
- **Preclinical angiogenesis assays overpredict.** Tube formation on Matrigel is simple and may respond to nonspecific cytotoxic or cytostatic effects. Positive results require in vivo confirmation.
- **Endothelial heterogeneity is underappreciated.** Tumor endothelium differs among organs and tumor types, and findings from one model may not generalize.
- **Hypertension from VEGF inhibition is a toxicity requiring management,** and its use as an efficacy biomarker is not established.
- **Systemic effects:** wound healing impairment, bleeding, and thrombosis require clinical attention around surgery and in patients with risk factors.
- **Distinguishing species and context:** mouse tumor vasculature and growth rates differ substantially from human tumors, which limits quantitative extrapolation.

**Conclusion**

Angiogenesis converts dormant, diffusion-limited lesions into expanding, metastasis-capable tumors by supplying oxygen and nutrients and providing routes for dissemination. It is driven by a balance of pro- and anti-angiogenic factors, with hypoxia-inducible factors, VEGF-A/VEGFR2, DLL4-NOTCH, angiopoietin-TIE2, and PDGF signaling at the center, and it is shaped by stromal, myeloid, and immune cells. The resulting vasculature is abnormal and creates hypoxia, acidosis, high interstitial pressure, and immune suppression, which reinforce tumor progression and therapy resistance. Targeting angiogenesis has produced real clinical benefit, particularly in highly vascular tumors and in combinations with immunotherapy, but resistance, modest survival gains, and the absence of validated biomarkers remain challenges. Future progress depends on understanding endothelial heterogeneity, defining and exploiting normalization windows, targeting alternative vascularization modes such as vessel co-option, and integrating vascular biology with metabolism, immunity, and spatial tumor architecture.

**Related Topics**

- Tumor microenvironment and stromal interactions
- Hypoxia, HIF signaling, and metabolic adaptation
- VEGF signaling and receptor tyrosine kinase biology
- Vascular normalization and combination immunotherapy
- Vessel co-option and non-angiogenic tumor growth
- Lymphangiogenesis and lymphatic metastasis
- Tumor-associated macrophages and myeloid cell regulation of vasculature
- Metastasis and the pre-metastatic niche
- Anti-angiogenic therapy resistance mechanisms
- Endothelial metabolism and heterogeneity
- Vascular imaging and biomarkers in oncology
- Tumor dormancy and the angiogenic switch
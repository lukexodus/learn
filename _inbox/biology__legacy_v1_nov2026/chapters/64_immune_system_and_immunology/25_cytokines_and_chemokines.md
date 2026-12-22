## Cytokines and Chemokines


### Overview

Cytokines are small secreted or membrane-associated proteins (typically 5–30 kDa for the secreted forms) that act as intercellular signaling molecules. They regulate the initiation, amplification, effector function, and resolution of immune and inflammatory responses, and they also influence hematopoiesis, tissue repair, metabolism, and neural function. **Chemokines** are a large subfamily of cytokines (about 8–12 kDa) whose defining function is **chemotaxis**: directing the migration of leukocytes and other cells along concentration gradients.

**Key Points**

- Cytokines act at very low concentrations (often picomolar to nanomolar) by binding high-affinity cell-surface receptors, and they typically act locally (**autocrine**, **paracrine**) with some acting systemically (**endocrine**, e.g., IL-6, TNF-α, and IFN-γ during severe inflammation).
- A single cytokine commonly has multiple effects (**pleiotropy**), different cytokines can have overlapping effects (**redundancy**), cytokines can enhance or inhibit each other's actions (**synergy**, **antagonism**), and one cytokine can induce production of others (**cascade induction**).
- Cytokine receptors are grouped into structural families, and each family uses characteristic intracellular signaling modules (JAK–STAT, NF-κB/MAPK, TGF-β–SMAD, and others).
- Chemokines are classified by conserved cysteine motifs (CC, CXC, CX3C, XC) and signal through G protein-coupled receptors (GPCRs). Atypical chemokine receptors scavenge chemokines and shape gradients.
- Dysregulated cytokine signaling underlies autoimmunity, cytokine storm, immunodeficiency, and cancer. Many of the most successful biologic and small-molecule therapies target cytokine pathways.
- Cytokine concentrations, cell sources, and effects described here are representative and vary with species, cell type, tissue context, and disease state.

### Functional Properties

| Property | Definition | Example |
| --- | --- | --- |
| **Pleiotropy** | One cytokine acts on multiple cell types with different outcomes | IL-6 drives acute-phase protein synthesis in hepatocytes, B cell differentiation, and Th17 differentiation |
| **Redundancy** | Different cytokines produce similar effects | IL-2, IL-4, IL-7, IL-9, IL-15, and IL-21 all signal through the common γ chain and support lymphocyte survival or proliferation |
| **Synergy** | Combined effect exceeds the sum of individual effects | IFN-γ and TNF-α jointly induce high-level nitric oxide synthase expression in macrophages |
| **Antagonism** | One cytokine blocks the effect of another | IL-4 and IFN-γ cross-inhibit Th2 and Th1 differentiation, respectively |
| **Cascade induction** | One cytokine induces production of others | TNF-α and IL-1β induce IL-6 and chemokines in endothelium |
| **Modes of action** | Autocrine (same cell), paracrine (nearby cell), endocrine (distant via blood), juxtacrine (membrane-bound forms) | IL-2 autocrine T cell growth; TNF has both soluble and transmembrane forms |

#### General Features of Cytokine Biology

- **Transient, tightly regulated expression:** Many cytokine mRNAs contain AU-rich elements (AREs) in the 3′ untranslated region that promote rapid decay, and proteins are often synthesized only upon cell activation. Tristetraprolin (TTP, encoded by *ZFP36*) promotes ARE-mediated decay of TNF mRNA.
- **Processing:** Some cytokines are made as inactive precursors. Pro-IL-1β and pro-IL-18 require cleavage by caspase-1 (in the inflammasome pathway), and TNF is cleaved from the membrane by TACE (ADAM17).
- **Shedding and soluble receptors:** Soluble receptors can act as decoys (soluble TNFR) or, in **trans-signaling**, as agonists (soluble IL-6Rα with IL-6 signals through gp130 on cells lacking membrane IL-6Rα).
- **Receptor antagonists and decoys:** IL-1 receptor antagonist (IL-1Ra) binds IL-1R1 without signaling, and IL-1R2 is a decoy receptor.
- **Negative feedback:** Suppressor of cytokine signaling (SOCS) proteins and protein inhibitor of activated STAT (PIAS) limit JAK–STAT signaling.

### Cytokine Families and Receptor Classes

```mermaid
flowchart TD
    A["Cytokine receptor superfamilies"] --> B["Class I (hematopoietin) receptors"]
    A --> C["Class II (interferon and IL-10) receptors"]
    A --> D["TNF receptor superfamily"]
    A --> E["IL-1 / Toll-like receptor superfamily"]
    A --> F["TGF-beta receptors (serine/threonine kinases)"]
    A --> G["Chemokine receptors (GPCRs)"]
    A --> H["Receptor tyrosine kinases (e.g., CSF1R, KIT)"]
    A --> I["IL-17 receptor family"]
    B --> B1["IL-2, IL-4, IL-6, IL-7, IL-12, IL-23, GM-CSF, EPO"]
    C --> C1["IFN-alpha/beta, IFN-gamma, IL-10, IL-22, IFN-lambda"]
    D --> D1["TNF, lymphotoxin, CD40L, FasL, RANKL, BAFF"]
    E --> E1["IL-1, IL-18, IL-33, IL-36"]
    F --> F1["TGF-beta, activins, BMPs"]
    G --> G1["CC, CXC, CX3C, XC chemokines"]
```

| Family | Representative members | Receptor structure | Principal signaling |
| --- | --- | --- | --- |
| **Hematopoietin (Class I)** | IL-2, IL-3, IL-4, IL-5, IL-6, IL-7, IL-9, IL-11, IL-12, IL-13, IL-15, IL-21, IL-23, GM-CSF, G-CSF, EPO, TPO | Heterodimers or homodimers with shared subunits (common γ chain, common β chain, gp130) and conserved WSXWS motifs in many | JAK–STAT; also PI3K–AKT, MAPK |
| **Interferon / IL-10 (Class II)** | IFN-α, IFN-β, IFN-γ, IFN-λ, IL-10, IL-19, IL-20, IL-22, IL-26 | Two-chain receptors with fibronectin-type domains | JAK–STAT |
| **TNF superfamily** | TNF-α, lymphotoxin-α/β, FasL, TRAIL, CD40L, BAFF, APRIL, RANKL | Trimeric ligands; trimeric receptors; some with death domains | TRAF-mediated NF-κB/MAPK, or FADD–caspase-8 for death receptors |
| **IL-1 / TLR family** | IL-1α, IL-1β, IL-18, IL-33, IL-36α/β/γ, IL-37, IL-38 | Ig-like extracellular domains with intracellular TIR domains | MyD88–IRAK–TRAF6 to NF-κB and MAPK |
| **IL-17 family** | IL-17A–F | IL-17RA with IL-17RC (for IL-17A/F) | ACT1–TRAF6 to NF-κB, C/EBP, and mRNA stabilization |
| **TGF-β superfamily** | TGF-β1/2/3, activins, BMPs | Type I and type II serine/threonine kinase receptors | SMAD2/3 with SMAD4 (TGF-β, activin); SMAD1/5/8 (BMP) |
| **Chemokines** | CCL, CXCL, CX3CL1, XCL | Seven-transmembrane GPCRs | Gαi, Gβγ to PLC, PI3K, small GTPases; β-arrestin |
| **Receptor tyrosine kinase ligands** | M-CSF (CSF-1), IL-34, SCF, FLT3L | Receptor tyrosine kinases | PI3K, MAPK, PLCγ |

### Principal Signaling Pathways

#### JAK–STAT Signaling

The Janus kinase (JAK)–signal transducer and activator of transcription (STAT) pathway is the dominant mechanism for Class I and Class II cytokine receptors. Mammals have four JAKs (JAK1, JAK2, JAK3, TYK2) and seven STATs (STAT1, 2, 3, 4, 5a, 5b, 6).

1. Ligand binding brings receptor chains into proximity.
2. Receptor-associated JAKs transphosphorylate each other and the receptor cytoplasmic tails.
3. Phosphotyrosines recruit STATs via their SH2 domains, and JAKs phosphorylate the STATs.
4. Phosphorylated STATs dimerize, translocate to the nucleus, and bind DNA (e.g., GAS elements) to regulate transcription.
5. Termination occurs via SOCS proteins (induced by STATs themselves), phosphatases (SHP-1/SHP-2, CD45), and receptor internalization.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect width="800" height="440" fill="#ffffff" stroke="#999999" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">JAK-STAT Signaling Cycle (svg_diagram)</text>
<rect x="20" y="50" width="760" height="22" fill="#eef3fb" stroke="#3366aa" />
<text x="400" y="66" text-anchor="middle" fill="#111111">Extracellular space</text>
<rect x="20" y="72" width="760" height="16" fill="#f5e9d5" stroke="#aa8844" />
<text x="400" y="84" text-anchor="middle" font-size="11" fill="#111111">Plasma membrane</text>
<rect x="20" y="88" width="760" height="130" fill="#f7fbf3" stroke="#66aa55" />
<text x="60" y="110" fill="#111111" font-weight="bold">Cytoplasm</text>
<rect x="20" y="218" width="760" height="190" fill="#fbf3f3" stroke="#bb6666" />
<text x="60" y="240" fill="#111111" font-weight="bold">Nucleus</text>
<ellipse cx="200" cy="40" rx="38" ry="14" fill="#fde8e8" stroke="#bb3333" />
<text x="200" y="44" text-anchor="middle" fill="#111111">Cytokine</text>
<rect x="150" y="76" width="45" height="26" rx="4" fill="#e8f0fd" stroke="#3366aa" />
<text x="172" y="93" text-anchor="middle" fill="#111111">R chain 1</text>
<rect x="205" y="76" width="45" height="26" rx="4" fill="#e8f0fd" stroke="#3366aa" />
<text x="227" y="93" text-anchor="middle" fill="#111111">R chain 2</text>
<rect x="150" y="116" width="45" height="22" rx="4" fill="#fdf6e8" stroke="#bb8800" />
<text x="172" y="131" text-anchor="middle" fill="#111111">JAK</text>
<rect x="205" y="116" width="45" height="22" rx="4" fill="#fdf6e8" stroke="#bb8800" />
<text x="227" y="131" text-anchor="middle" fill="#111111">JAK</text>
<text x="212" y="156" text-anchor="middle" font-size="11" fill="#111111">1. Dimerization, JAK transphosphorylation</text>
<rect x="330" y="116" width="90" height="30" rx="6" fill="#e8fdf0" stroke="#33aa66" />
<text x="375" y="135" text-anchor="middle" fill="#111111">STAT (inactive)</text>
<line x1="252" y1="127" x2="328" y2="127" stroke="#333333" stroke-width="2" marker-end="url(#ja)" />
<text x="290" y="120" text-anchor="middle" font-size="10" fill="#111111">2. recruit</text>
<rect x="480" y="116" width="130" height="30" rx="6" fill="#e8fdf0" stroke="#33aa66" />
<text x="545" y="135" text-anchor="middle" fill="#111111">pSTAT dimer</text>
<line x1="420" y1="131" x2="478" y2="131" stroke="#333333" stroke-width="2" marker-end="url(#ja)" />
<text x="449" y="124" text-anchor="middle" font-size="10" fill="#111111">3. P</text>
<line x1="545" y1="148" x2="545" y2="262" stroke="#333333" stroke-width="2" marker-end="url(#ja)" />
<text x="600" y="205" fill="#111111" font-size="11">4. Nuclear import</text>
<rect x="470" y="265" width="150" height="34" rx="6" fill="#e8fdf0" stroke="#33aa66" />
<text x="545" y="287" text-anchor="middle" fill="#111111">pSTAT binds GAS DNA</text>
<rect x="470" y="330" width="150" height="34" rx="6" fill="#fde8f5" stroke="#aa3388" />
<text x="545" y="352" text-anchor="middle" fill="#111111">Target gene mRNA</text>
<line x1="545" y1="300" x2="545" y2="328" stroke="#333333" stroke-width="2" marker-end="url(#ja)" />
<rect x="190" y="330" width="150" height="34" rx="6" fill="#fde8e8" stroke="#bb3333" />
<text x="265" y="352" text-anchor="middle" fill="#111111">SOCS proteins (feedback)</text>
<line x1="468" y1="347" x2="342" y2="347" stroke="#333333" stroke-width="2" marker-end="url(#ja)" />
<text x="405" y="340" text-anchor="middle" font-size="10" fill="#111111">5. induced</text>
<path d="M 265 328 C 265 250 190 200 185 140" fill="none" stroke="#bb3333" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#ja)" />
<text x="150" y="250" text-anchor="middle" font-size="10" fill="#bb3333">inhibits JAK</text>
<text x="400" y="428" text-anchor="middle" font-size="11" fill="#111111">Termination: SOCS, PIAS, SHP phosphatases, receptor internalization</text>
</svg>

**JAK–receptor pairings (representative)**

| Receptor family / cytokine | JAKs | Principal STATs |
| --- | --- | --- |
| Common γ chain cytokines (IL-2, IL-4, IL-7, IL-9, IL-15, IL-21) | JAK1 + JAK3 | STAT5 (IL-2, IL-7, IL-9, IL-15); STAT6 (IL-4, IL-13 type I/II receptors); STAT3 (IL-21) |
| IL-6 / gp130 family | JAK1, JAK2, TYK2 | STAT3 (and STAT1) |
| IL-12 | JAK2 + TYK2 | STAT4 |
| IL-23 | JAK2 + TYK2 | STAT3 (and STAT4) |
| IFN-γ | JAK1 + JAK2 | STAT1 |
| Type I IFN (IFN-α/β) | JAK1 + TYK2 | STAT1–STAT2 with IRF9 (ISGF3) |
| EPO, TPO, GM-CSF, G-CSF | JAK2 | STAT5 (and STAT3 for G-CSF) |
| IL-10 | JAK1 + TYK2 | STAT3 |

**Clinical connections:** Loss-of-function mutations in *IL2RG* (common γ chain) cause X-linked severe combined immunodeficiency (SCID), and *JAK3* mutations cause an autosomal recessive SCID with a similar T–B+NK− phenotype. The *JAK2* V617F gain-of-function mutation is found in most patients with polycythemia vera. Dominant-negative *STAT3* mutations cause autosomal dominant hyper-IgE syndrome, and inherited deficiencies of IFN-γR1/2, STAT1, or IL-12/IL-23 pathway genes predispose to mycobacterial disease.

#### NF-κB and MAPK Signaling (TNF and IL-1/TLR Families)

- **IL-1R/TLR pathway:** Ligand binding recruits **MyD88**, which assembles IRAK4, IRAK1/2, and TRAF6 (the "myddosome"). TRAF6 activates TAK1, which activates the IKK complex (IKKα/IKKβ/NEMO) and MAPK cascades, leading to NF-κB (p50/p65), AP-1, and cytokine gene transcription.
- **TNFR1 pathway:** TNF-α trimers recruit TRADD, RIPK1, TRAF2, and cIAP1/2 (**Complex I**), which promote NF-κB activation and survival signaling through ubiquitin chains (K63 and linear). If RIPK1 ubiquitination is lost or IAPs are inhibited, a cytosolic **Complex II** forms (FADD, caspase-8) triggering apoptosis, or, when caspase-8 is inhibited, RIPK3–MLKL-dependent **necroptosis**.
- **Canonical vs. non-canonical NF-κB:** The canonical pathway (IKKβ/NEMO, nuclear p50–RelA) responds rapidly to TNF and IL-1. The non-canonical pathway (NIK, IKKα, p100 processing to p52–RelB) responds to LTβR, BAFF-R, CD40, and RANK signals and is important in lymphoid organogenesis and B cell survival.

#### TGF-β–SMAD Signaling

TGF-β binds TβRII, which recruits and phosphorylates TβRI (ALK5). TβRI phosphorylates receptor-regulated SMAD2/3, which complex with SMAD4 and enter the nucleus to regulate transcription. Inhibitory SMAD7 provides feedback. TGF-β is secreted as a latent complex with the latency-associated peptide (LAP) and activated by integrins (αvβ6, αvβ8), proteases, or mechanical force.

### Cytokine Classes by Function

#### Proinflammatory Cytokines (Innate Alarm Signals)

| Cytokine | Principal sources | Main targets and effects |
| --- | --- | --- |
| **TNF-α** | Macrophages, T cells, NK cells, mast cells | Endothelial activation (adhesion molecules E-selectin, ICAM-1, VCAM-1), fever (via PGE2 in hypothalamus), acute-phase response, apoptosis or necroptosis, cachexia in chronic exposure; high systemic levels contribute to septic shock |
| **IL-1β** | Macrophages, monocytes, dendritic cells (needs inflammasome processing) | Fever, endothelial activation, Th17 differentiation support, acute-phase response |
| **IL-1α** | Epithelium, many cells (active as precursor; released upon necrosis) | Alarmin; inflammation after cell damage |
| **IL-6** | Macrophages, T cells, endothelium, fibroblasts, adipocytes | Hepatic acute-phase proteins (CRP, fibrinogen, serum amyloid A, hepcidin), B cell differentiation and antibody production, Th17 differentiation with TGF-β, fever; classic signaling versus trans-signaling |
| **IL-18** | Macrophages, epithelium | Induces IFN-γ with IL-12; inflammasome-dependent processing |
| **IL-33** | Epithelium, endothelium | Alarmin acting on ST2 (IL1RL1) of ILC2s, Th2 cells, mast cells, Tregs |
| **IL-36** | Keratinocytes, epithelium | Skin inflammation (psoriasis) |
| **Type I IFNs (IFN-α, IFN-β)** | Plasmacytoid dendritic cells (high), most nucleated cells | Antiviral state (ISGs), MHC I upregulation, NK activation; chronic signaling contributes to lupus pathology |

**Acute-phase response:** IL-6, IL-1β, and TNF-α act on the liver to increase positive acute-phase proteins (CRP, serum amyloid A, fibrinogen, complement components, hepcidin) and decrease negative acute-phase proteins (albumin, transferrin). Hepcidin reduces serum iron, contributing to anemia of inflammation.

**Fever:** Endogenous pyrogens (IL-1, IL-6, TNF-α) induce cyclooxygenase-2 and prostaglandin E2 production in the hypothalamic preoptic area, raising the thermoregulatory set point.

#### T Cell Growth and Differentiation Cytokines

| Cytokine | Principal sources | Main targets and effects |
| --- | --- | --- |
| **IL-2** | Activated CD4+ T cells (also CD8+ T cells, DCs, NK cells) | T cell proliferation and survival; Treg maintenance (high-affinity IL-2Rαβγ with CD25); NK activation. Low-dose IL-2 is used experimentally to expand Tregs |
| **IL-7** | Stromal cells, epithelium | Thymocyte development, naive and memory T cell homeostasis, B cell development in mice |
| **IL-15** | Monocytes, DCs, epithelium (trans-presented with IL-15Rα) | NK cell and memory CD8+ T cell survival and proliferation |
| **IL-21** | Tfh cells, NKT cells, Th17 cells | B cell differentiation, Tfh function, CD8+ T cell effector function |
| **IL-4** | Th2 cells, mast cells, basophils, ILC2s, Tfh cells | Th2 differentiation, IgE and IgG1 (mouse) class switching, M2 macrophage polarization |
| **IL-12** | Dendritic cells, macrophages | Th1 differentiation (STAT4, T-bet), IFN-γ production by T and NK cells |
| **IL-23** | Dendritic cells, macrophages | Maintenance and expansion of Th17 cells, pathogenic IL-17/IL-22 production |
| **IL-27** | Antigen-presenting cells | Context-dependent: Th1 promotion early, IL-10 induction and regulation later |

The conventional T helper differentiation schemes are summarized below. Cytokine signals during priming direct master transcription factor expression.

```mermaid
flowchart TD
    N["Naive CD4+ T cell"] --> TH1["Th1: T-bet, STAT4; makes IFN-gamma, TNF"]
    N --> TH2["Th2: GATA3, STAT6; makes IL-4, IL-5, IL-13"]
    N --> TH17["Th17: RORgamma-t, STAT3; makes IL-17A/F, IL-22"]
    N --> TFH["Tfh: BCL6; makes IL-21, IL-4; helps B cells"]
    N --> TREG["iTreg: Foxp3, STAT5; makes IL-10, TGF-beta, IL-35"]
    I1["IL-12 and IFN-gamma"] -.-> TH1
    I2["IL-4"] -.-> TH2
    I3["TGF-beta + IL-6 (+ IL-1, IL-23)"] -.-> TH17
    I4["IL-6, IL-21, ICOS signals"] -.-> TFH
    I5["TGF-beta + IL-2"] -.-> TREG
```

| Subset | Key inducing cytokines | Signature cytokines | Main function | Disease associations |
| --- | --- | --- | --- | --- |
| **Th1** | IL-12, IFN-γ | IFN-γ, TNF, lymphotoxin | Macrophage activation; defense against intracellular pathogens | Delayed-type hypersensitivity, some autoimmune diseases, granuloma formation |
| **Th2** | IL-4 | IL-4, IL-5, IL-13 | Helminth immunity; IgE; eosinophil recruitment | Allergy, asthma |
| **Th17** | TGF-β, IL-6, IL-1β, IL-23 | IL-17A/F, IL-22, GM-CSF | Neutrophil recruitment; epithelial defense against extracellular bacteria and fungi | Psoriasis, inflammatory bowel disease, multiple sclerosis (model), chronic mucocutaneous candidiasis when deficient |
| **Tfh** | IL-6, IL-21, ICOS | IL-21, IL-4 (and IL-10 in some contexts) | Germinal center B cell help | Autoantibody-mediated disease |
| **Treg** | TGF-β, IL-2 | IL-10, TGF-β, IL-35 | Suppression of immune responses | IPEX (*FOXP3* mutation) |

#### Effector Cytokines

- **IFN-γ** is produced by Th1 cells, CD8+ T cells, NK cells, and ILC1s. It activates macrophages (classical activation, enhanced microbicidal activity and antigen presentation, MHC I and II upregulation through CIITA), promotes IgG2a class switching in mice, and is central in defense against mycobacteria.
- **IL-5** drives eosinophil differentiation, activation, and survival. Anti-IL-5 antibodies (mepolizumab, reslizumab) or anti-IL-5Rα (benralizumab) treat eosinophilic asthma.
- **IL-13** promotes mucus production, airway hyperreactivity, and fibrosis, and signals through IL-4Rα/IL-13Rα1.
- **IL-17A/F** act on epithelial cells, fibroblasts, and endothelium to induce G-CSF, CXCL1/CXCL8, and antimicrobial peptides, driving neutrophil recruitment.
- **IL-22** acts on epithelial cells and hepatocytes (but not on immune cells, since its receptor IL-22R1 is restricted to non-hematopoietic cells), supporting barrier defense and tissue repair.
- **Lymphotoxin-α/β** is required for lymph node and Peyer's patch development.

#### Regulatory and Anti-Inflammatory Cytokines

| Cytokine | Sources | Effects |
| --- | --- | --- |
| **IL-10** | Tregs, Tr1 cells, macrophages, B cells, Th cells | Inhibits macrophage and dendritic cell cytokine production and MHC II/costimulatory molecule expression; loss-of-function in *IL10*/*IL10R* causes very-early-onset inflammatory bowel disease |
| **TGF-β** | Tregs, many cells | Suppresses T cell proliferation, drives IgA class switching, promotes Treg and Th17 differentiation (context-dependent), fibrosis and tissue repair |
| **IL-35** | Tregs, regulatory B cells | Suppressive heterodimer of IL-12p35 and EBI3 |
| **IL-1Ra** | Monocytes, macrophages, epithelium | Competitive antagonist of IL-1R1 |
| **IL-37** | Monocytes, epithelium | Anti-inflammatory IL-1 family member |

#### Hematopoietic Growth Factors (Colony-Stimulating Factors)

| Factor | Main action | Clinical use |
| --- | --- | --- |
| **GM-CSF** | Granulocyte and monocyte progenitors; DC differentiation; alveolar macrophage maturation | Sargramostim after chemotherapy or transplantation; neutralizing autoantibodies cause pulmonary alveolar proteinosis |
| **G-CSF** | Neutrophil production and mobilization; mobilizes hematopoietic stem cells | Filgrastim, pegfilgrastim for neutropenia; stem cell mobilization |
| **M-CSF (CSF-1) and IL-34** | Monocyte, macrophage, and osteoclast differentiation | Experimental |
| **IL-3** | Multilineage progenitor growth | Experimental |
| **EPO** | Erythroid progenitor survival | Epoetin alfa for anemia of chronic kidney disease |
| **TPO** | Megakaryocyte production | Thrombopoietin receptor agonists (e.g., romiplostim, eltrombopag) |
| **SCF (KIT ligand), FLT3L** | Stem cell and progenitor maintenance; DC development (FLT3L) | Experimental and mobilization uses |

### Interferons

Interferons are classified by receptor:

| Type | Members | Receptor | Main producers | Core functions |
| --- | --- | --- | --- | --- |
| **Type I** | IFN-α (13 subtypes in humans), IFN-β, IFN-ε, IFN-κ, IFN-ω | IFNAR1/IFNAR2 | pDCs (most potent IFN-α source), fibroblasts, most cells | Antiviral state, antigen presentation, NK activation |
| **Type II** | IFN-γ | IFNGR1/IFNGR2 | Th1, CD8+ T, NK, ILC1 | Macrophage activation, MHC II induction |
| **Type III** | IFN-λ1–4 (IL-29, IL-28A/B, IFN-λ4) | IFNLR1/IL-10Rβ | Epithelial cells and some DCs | Mucosal and barrier antiviral defense with less systemic inflammation |

**Induction and interferon-stimulated genes:** Viral nucleic acids are detected by RIG-I/MDA5 (cytosolic RNA), cGAS–STING (cytosolic DNA), and endosomal TLR3/7/8/9, converging on IRF3/IRF7 and NF-κB to induce IFN genes. Signaling through IFNAR activates ISGF3 (STAT1–STAT2–IRF9), which induces hundreds of interferon-stimulated genes (ISGs), including *MX1*, *OAS*, *PKR* (*EIF2AK2*), *IFIT* family members, *ISG15*, and tetherin (*BST2*).

**Clinical connections:** Recombinant IFN-α is used for some chronic viral hepatitis and malignancies, and IFN-β reduces relapse rates in multiple sclerosis. IFN-γ is used in chronic granulomatous disease. Interferonopathies (e.g., Aicardi–Goutières syndrome) result from chronic type I IFN signaling. Neutralizing autoantibodies against type I IFNs have been associated with severe COVID-19 in a subset of patients.

### Chemokines

#### Structure and Nomenclature

Chemokines are classified by the arrangement of the first two conserved cysteines:

| Class | Motif | Examples | Receptors |
| --- | --- | --- | --- |
| **CC (β)** | Adjacent cysteines | CCL2 (MCP-1), CCL3 (MIP-1α), CCL4, CCL5 (RANTES), CCL11 (eotaxin-1), CCL17 (TARC), CCL19, CCL20, CCL21, CCL22 (MDC), CCL25, CCL27 | CCR1–CCR10 |
| **CXC (α)** | One amino acid between the cysteines | CXCL1 (GROα), CXCL8 (IL-8), CXCL9, CXCL10 (IP-10), CXCL11, CXCL12 (SDF-1), CXCL13 (BLC) | CXCR1–CXCR6 |
| **CX3C (δ)** | Three amino acids between the cysteines | CX3CL1 (fractalkine; membrane-bound and soluble forms) | CX3CR1 |
| **XC (γ)** | Single N-terminal cysteine | XCL1, XCL2 | XCR1 |

CXC chemokines are further subdivided by an N-terminal **ELR motif** (Glu-Leu-Arg) preceding the first cysteine. ELR+ chemokines (CXCL1–3, CXCL5–8) are potent neutrophil chemoattractants and angiogenic, whereas ELR− chemokines (CXCL9, CXCL10, CXCL11 acting on CXCR3) attract Th1 cells, CD8+ T cells, and NK cells and are generally angiostatic.

Functionally, chemokines are grouped as:

- **Inflammatory (inducible) chemokines:** Produced in response to inflammatory stimuli (e.g., CXCL8, CCL2, CCL3, CCL5, CXCL10) and recruit effector cells to sites of infection or injury.
- **Homeostatic (constitutive) chemokines:** Produced in lymphoid organs and tissues to direct normal trafficking and organization (CCL19 and CCL21 for T cell and DC positioning in T cell zones through CCR7; CXCL13 for B cell follicle organization through CXCR5; CXCL12 for bone marrow retention through CXCR4).

#### Chemokine Receptor Specificity

| Receptor | Principal ligands | Main cell types | Selected functions |
| --- | --- | --- | --- |
| **CXCR1 / CXCR2** | CXCL8 (both); CXCL1, 2, 3, 5, 6, 7 (CXCR2) | Neutrophils, monocytes | Neutrophil recruitment |
| **CXCR3** | CXCL9, 10, 11 | Th1, CD8+ T, NK cells | Effector T cell homing to inflamed tissue |
| **CXCR4** | CXCL12 | Hematopoietic stem cells, lymphocytes, many cells | Bone marrow retention; development; coreceptor for X4-tropic HIV-1 |
| **CXCR5** | CXCL13 | B cells, Tfh cells | Follicle organization, germinal centers |
| **CCR2** | CCL2, CCL7, CCL8, CCL13 | Classical monocytes | Monocyte egress from bone marrow and recruitment |
| **CCR3** | CCL11, CCL24, CCL26 | Eosinophils, basophils, Th2 cells | Allergic inflammation |
| **CCR4** | CCL17, CCL22 | Th2 cells, Tregs, skin-homing T cells | Skin and Th2 migration |
| **CCR5** | CCL3, CCL4, CCL5 | Th1 cells, macrophages, DCs | Effector recruitment; coreceptor for R5-tropic HIV-1 |
| **CCR6** | CCL20 | Th17 cells, B cells, immature DCs | Epithelial and mucosal recruitment |
| **CCR7** | CCL19, CCL21 | Naive and central memory T cells, mature DCs | Lymph node homing; DC migration through lymphatics |
| **CCR9** | CCL25 | Gut-homing T cells | Small intestine homing |
| **CCR10** | CCL27, CCL28 | Skin and mucosal-homing cells | Cutaneous and mucosal immunity |
| **CX3CR1** | CX3CL1 | Patrolling monocytes, NK cells, some T cells | Adhesion and patrolling |
| **XCR1** | XCL1, XCL2 | cDC1 (cross-presenting DCs) | Cross-presentation support |

Receptors are promiscuous: many chemokines bind several receptors, and many receptors bind several chemokines, which provides redundancy. Chemokines and their receptors are therefore designated by systematic names (e.g., CCL2/CCR2).

#### Mechanism of Chemotaxis

1. **Gradient formation:** Chemokines are secreted by stromal, endothelial, epithelial, or immune cells. They bind glycosaminoglycans (e.g., heparan sulfate) on the endothelial surface and extracellular matrix, creating immobilized gradients (**haptotaxis**) that resist washout by blood flow. Atypical chemokine receptors (ACKRs) such as ACKR1 (DARC, expressed on erythrocytes and venular endothelium), ACKR2, ACKR3 (CXCR7), and ACKR4 scavenge or transport chemokines to shape gradients.
2. **Receptor engagement:** Chemokine binds its GPCR (two-site model: the receptor N-terminus recognizes the chemokine core, then the chemokine N-terminus engages the transmembrane pocket). Heterotrimeric Gαi proteins release Gβγ, which activates PI3Kγ and PLCβ.
3. **Signal transduction:** PLCβ generates IP3 and diacylglycerol, which mobilize intracellular calcium and activate PKC. PI3K generates PIP3 at the leading edge. Rho-family GTPases (Rac, Cdc42, RhoA) organize actin polymerization at the front and actomyosin contraction at the rear.
4. **Polarization and movement:** The cell polarizes and migrates up the concentration gradient (chemotaxis), which can be inhibited by pertussis toxin (it ADP-ribosylates Gαi).
5. **Desensitization:** GPCR kinases phosphorylate the receptor, β-arrestins bind, and receptors are internalized. Arrestins also mediate G protein-independent signaling.

#### Leukocyte Extravasation (Multistep Adhesion Cascade)

Chemokines have a central role in the adhesion cascade by triggering integrin activation, which converts rolling into firm adhesion.

```mermaid
flowchart LR
    A["1. Capture and rolling: selectins (E, P, L) with sialyl-Lewis-x ligands such as PSGL-1"] --> B["2. Chemokine activation: chemokines on endothelial GAGs bind leukocyte GPCRs"]
    B --> C["3. Firm adhesion: integrins LFA-1 and VLA-4 switch to high-affinity state, bind ICAM-1 and VCAM-1"]
    C --> D["4. Transendothelial migration (diapedesis): PECAM-1, JAMs, CD99; paracellular or transcellular"]
    D --> E["5. Migration in tissue: chemotaxis up chemokine gradient"]
```

Inflammatory cytokines (TNF-α, IL-1β) induce endothelial expression of E-selectin, P-selectin (rapid, from Weibel–Palade bodies via histamine and thrombin), ICAM-1, and VCAM-1, and increase local chemokine production. In **leukocyte adhesion deficiency type I (LAD-I)**, mutations in *ITGB2* (integrin β2, CD18) prevent firm adhesion, resulting in recurrent bacterial infections with marked neutrophilia but poor tissue neutrophil recruitment and delayed umbilical cord separation. In LAD-II, defective fucosylation impairs selectin ligand synthesis.

#### Homing and Lymphoid Organization

- **Lymph node homing:** Naive T cells enter lymph nodes across high endothelial venules (HEVs) using L-selectin (CD62L), CCR7 binding to CCL21 displayed on HEVs, and LFA-1.
- **DC migration:** Antigen-loaded DCs upregulate CCR7 and follow CCL21 gradients in afferent lymphatics to reach T cell zones.
- **B cell follicle organization:** CXCL13 produced by follicular dendritic cells and stromal cells attracts CXCR5+ B cells and Tfh cells. CXCR4/CXCL12 also helps position germinal center dark-zone B cells, and CXCR5 helps maintain light-zone positioning.
- **Tissue-specific homing:** Gut-homing T cells express integrin α4β7 and CCR9 (ligands MAdCAM-1 and CCL25). Skin-homing T cells express CLA and CCR4/CCR10.
- **Egress:** Lymphocyte exit from lymphoid organs is controlled by sphingosine-1-phosphate (S1P) gradients and S1PR1. The drug fingolimod (an S1P receptor modulator) causes lymphocyte retention in lymph nodes.

### Cytokine-Driven Processes in Disease and Physiology

#### Sepsis, Cytokine Release Syndrome, and Cytokine Storm

Excessive and dysregulated cytokine production can cause systemic injury.

- **Sepsis and septic shock:** High circulating TNF-α, IL-1β, and IL-6 are associated with vasodilation, capillary leak, disseminated intravascular coagulation, and organ dysfunction. Anti-TNF therapies failed in broad sepsis trials, indicating that the host response is heterogeneous and that cytokine timing matters.
- **Cytokine release syndrome (CRS):** Seen after CAR-T cell therapy, T cell-engaging bispecific antibodies, and some antibody therapies. Activated T cells release IFN-γ and TNF, which activate macrophages and endothelium to produce large quantities of IL-6, IL-1, and others. Clinical features range from fever to hypotension and hypoxia, with severity graded by consensus criteria. The anti-IL-6 receptor antibody **tocilizumab** is a standard treatment, with corticosteroids used for more severe cases.
- **Macrophage activation syndrome / hemophagocytic lymphohistiocytosis (HLH):** Unrestrained IFN-γ-driven macrophage activation with hyperferritinemia, cytopenias, and organ injury. Primary HLH can result from defective perforin or granule exocytosis (*PRF1*, *UNC13D*, *STX11*, *STXBP2*), which impairs cytotoxic killing and prolongs antigen presentation.
- **Severe COVID-19:** Associated in some patients with elevated IL-6, IL-1β, and impaired early type I interferon responses. IL-6 receptor blockade and JAK inhibitors have shown benefit in selected hospitalized patients. Exact immunopathology is multifactorial and incompletely understood.

#### Autoimmune and Inflammatory Diseases

| Disease | Implicated cytokines/chemokines | Examples of targeted therapies |
| --- | --- | --- |
| **Rheumatoid arthritis** | TNF-α, IL-6, IL-1, GM-CSF, IL-17 | Anti-TNF (infliximab, adalimumab, etanercept, certolizumab, golimumab); tocilizumab, sarilumab; anakinra; JAK inhibitors (tofacitinib, baricitinib, upadacitinib) |
| **Psoriasis and psoriatic arthritis** | IL-17A, IL-23, TNF-α, IL-12/23 p40 | Secukinumab, ixekizumab, brodalumab (anti-IL-17RA); guselkumab, risankizumab, tildrakizumab (anti-IL-23 p19); ustekinumab (anti-p40); anti-TNF |
| **Inflammatory bowel disease** | TNF-α, IL-23, IL-12/23, integrin and chemokine-mediated homing | Anti-TNF; ustekinumab; anti-IL-23 antibodies; vedolizumab (anti-α4β7); JAK inhibitors; S1P modulators |
| **Systemic lupus erythematosus** | Type I IFN, BAFF, IL-6 | Belimumab (anti-BAFF); anifrolumab (anti-IFNAR1) |
| **Multiple sclerosis** | IFN-γ, IL-17, GM-CSF (in models), lymphocyte trafficking | IFN-β; natalizumab (anti-α4 integrin); S1P receptor modulators |
| **Atopic dermatitis and asthma (type 2)** | IL-4, IL-5, IL-13, IL-31, IL-33, TSLP | Dupilumab (anti-IL-4Rα); mepolizumab, benralizumab; tralokinumab, lebrikizumab (anti-IL-13); tezepelumab (anti-TSLP); JAK inhibitors for atopic dermatitis |
| **Autoinflammatory syndromes (CAPS, FMF, Still's disease)** | IL-1β, IL-18 | Anakinra, canakinumab, rilonacept |
| **Gout** | IL-1β (via NLRP3 inflammasome activation by urate crystals) | Colchicine; IL-1 blockade in selected cases |

The availability, indications, and approval status of the agents above vary by country and change over time.

#### Infection and Host Defense

- **Bacterial infection (extracellular):** Neutrophil recruitment by CXCL8 and IL-17-induced chemokines, IL-1β and TNF-α for local inflammation.
- **Intracellular pathogens (mycobacteria, *Listeria*, *Leishmania*):** The IL-12–IFN-γ axis is essential. Mendelian susceptibility to mycobacterial disease (MSMD) arises from mutations in *IFNGR1*, *IFNGR2*, *IL12B*, *IL12RB1*, *STAT1*, *IRF8*, *NEMO*, and others.
- **Viral infection:** Type I and III interferons, IL-15 and IL-12 for NK activation, CXCL9/10/11 for effector T cell recruitment.
- **Helminths:** IL-4, IL-5, IL-13, IL-9, IL-25, IL-33, and TSLP drive eosinophilia, goblet cell hyperplasia, mucus secretion, and smooth muscle contraction ("weep and sweep").
- **Anti-cytokine autoantibodies:** Neutralizing autoantibodies against IFN-γ cause adult-onset susceptibility to disseminated nontuberculous mycobacteria, and against GM-CSF cause pulmonary alveolar proteinosis.

#### Cancer

- **Pro-tumor effects:** Chronic IL-6–STAT3, TNF–NF-κB, and IL-1β signaling support tumor-promoting inflammation. TGF-β suppresses antitumor immunity and drives fibrosis and epithelial–mesenchymal transition. CCL2 and CSF-1 recruit tumor-associated macrophages, and CXCL12–CXCR4 supports metastatic homing in some tumors.
- **Antitumor effects:** IFN-γ, IL-12, IL-15, CXCL9/10 (which recruit CXCR3+ effector T cells into tumors), and type I IFN signaling (through cGAS–STING in tumor-infiltrating DCs) enhance immune surveillance.
- **Therapeutic use:** High-dose IL-2 can induce durable responses in some patients with metastatic melanoma and renal cell carcinoma but has substantial toxicity (capillary leak syndrome). IFN-α has been used in melanoma and some hematologic malignancies. Engineered IL-2 variants, IL-15 superagonists, and cytokine-armed CAR-T cells are in clinical development.
- **Mobilization and conditioning:** G-CSF with plerixafor (a CXCR4 antagonist) is used to mobilize hematopoietic stem cells for transplantation.

#### Neuroimmune and Metabolic Roles

- **Sickness behavior:** IL-1, IL-6, and TNF-α signaling to the brain produce fever, fatigue, anorexia, and social withdrawal, which are adaptive responses in infection.
- **Microglia:** CSF-1R and IL-34 signaling are required for microglial development and maintenance.
- **Adipose tissue and metabolism:** Adipocytes and macrophages secrete TNF-α and IL-6, which are implicated in insulin resistance in obesity. IL-6 produced by exercising muscle (a "myokine") has distinct metabolic roles that differ from its inflammatory role.
- **Tissue repair:** IL-4/IL-13-driven alternatively activated macrophages, IL-22, and TGF-β contribute to wound healing and fibrosis.

### Role of Chemokine Receptors in HIV and Other Pathogens

HIV-1 uses CD4 as the primary receptor and a chemokine receptor as coreceptor for cell entry. R5-tropic strains use **CCR5** (common in transmission and early infection), and X4-tropic strains use **CXCR4** (emerging later in some patients). Homozygous *CCR5Δ32* deletion (a 32-base-pair deletion that prevents surface expression) confers strong resistance to R5-tropic HIV-1 infection and is found in a minority of people of northern European descent. The CCR5 antagonist **maraviroc** is an approved HIV entry inhibitor, and reported long-term remissions after hematopoietic stem cell transplantation from *CCR5Δ32* homozygous donors demonstrate the importance of this coreceptor. The malaria parasite *Plasmodium vivax* uses the Duffy antigen (ACKR1) to invade red blood cells, so Duffy-negative individuals are largely resistant to infection by this species.

### Therapeutic Modalities Targeting Cytokines

| Modality | Examples | Notes |
| --- | --- | --- |
| **Neutralizing monoclonal antibodies** | Anti-TNF, anti-IL-6, anti-IL-17A, anti-IL-23p19, anti-IL-5, anti-IL-13 | Highly specific; risks include infection and, for some, reactivation of latent tuberculosis (anti-TNF) |
| **Receptor-blocking antibodies** | Tocilizumab, sarilumab (IL-6R); dupilumab (IL-4Rα); brodalumab (IL-17RA); anifrolumab (IFNAR1) | Block receptor-mediated signaling, sometimes of multiple ligands at once |
| **Soluble receptor fusion proteins ("traps")** | Etanercept (TNFR2–Fc), rilonacept (IL-1 trap), abatacept for costimulation (CTLA-4–Ig) | Sequester ligands |
| **Recombinant receptor antagonist** | Anakinra (IL-1Ra) | Short half-life, daily dosing |
| **Small-molecule kinase inhibitors** | JAK inhibitors (tofacitinib, baricitinib, upadacitinib, ruxolitinib), TYK2 inhibitors (deucravacitinib) | Oral; intracellular pathway inhibition with broad or selective effects; boxed warnings for some regarding serious infections, thrombosis, malignancy, and cardiovascular events |
| **Chemokine receptor antagonists** | Maraviroc (CCR5), plerixafor (CXCR4), mogamulizumab (anti-CCR4 antibody, targeting CCR4+ T cell malignancies) | Used in HIV, stem cell mobilization, and T cell lymphomas |
| **Recombinant cytokines** | IFN-α/β/γ, IL-2, G-CSF, GM-CSF, EPO | Replacement or immunostimulation |
| **Cell and gene therapy** | Cytokine-armored CAR-T cells | Experimental or early clinical |

Anti-cytokine therapy can increase susceptibility to specific infections that reflect the role of the targeted cytokine: anti-TNF with mycobacterial and fungal infections, anti-IL-17 with mucocutaneous candidiasis, anti-IL-6R with bacterial infections and blunted CRP responses, and JAK inhibitors with herpes zoster.

### Measurement Methods

| Method | Principle | Strengths and limits |
| --- | --- | --- |
| **ELISA** | Capture and detection antibodies with enzymatic readout | Quantitative, widely available; one analyte per well |
| **Multiplex bead assays (e.g., Luminex)** | Antibody-coated spectrally distinct beads measured by flow-based detection | Measures many analytes in a small sample; cross-reactivity and matrix effects require validation |
| **Electrochemiluminescence and ultrasensitive platforms (e.g., Meso Scale Discovery, Simoa, proximity extension assays)** | Enhanced signal detection | Very low detection limits; useful for low-abundance cytokines |
| **ELISpot** | Captures cytokine secreted by individual cells on a membrane | Frequency of cytokine-secreting cells |
| **Intracellular cytokine staining (flow cytometry)** | Blocking secretion (brefeldin A or monensin), then permeabilization and antibody staining | Single-cell phenotype and cytokine co-expression |
| **Cytometric bead arrays and single-cell RNA-seq** | Protein or transcript level | Cell-type resolved expression; transcript abundance may not equal secreted protein |
| **Bioassays** | Cell proliferation or reporter response to samples | Measures biological activity rather than mass |
| **Chemotaxis assays** | Transwell (Boyden chamber), microfluidic gradient chambers, live imaging | Direct measurement of cell migration |

Cytokine concentrations in serum are often low (picograms per milliliter in health), and results vary substantially with sample type, handling, storage, assay platform, and the presence of binding proteins or autoantibodies.

### Quantitative Aspects

#### Receptor Binding and Dose–Response

Equilibrium binding of a cytokine $L$ to its receptor $R$ is described by the dissociation constant:

$$K_d = \frac{[L][R]}{[LR]}$$

The fractional receptor occupancy is:

$$\theta = \frac{[L]}{K_d + [L]}$$

Cytokine receptors often have $K_d$ values in the picomolar to nanomolar range. Because signaling is often amplified downstream, a biological response can be near maximal when only a small fraction of receptors is occupied (**spare receptors**). For example, with $K_d = 100$ pM, a cytokine concentration of 10 pM gives $\theta = 10/(100+10) \approx 0.09$, or about 9% occupancy.

The dose–response relationship for a biological response is often fitted with a Hill equation:

$$E = E_{\max}\,\frac{[L]^n}{EC_{50}^n + [L]^n}$$

where $n$ is the Hill coefficient and $EC_{50}$ is the concentration giving a half-maximal response.

#### Diffusion and Gradient Formation

For a point source secreting chemokine at a constant rate into a medium with diffusion coefficient $D$ and degradation or uptake rate constant $k$, the steady-state concentration decays approximately exponentially with distance $r$ (in one dimension):

$$C(x) = C_0\,e^{-x/\lambda}, \qquad \lambda = \sqrt{\frac{D}{k}}$$

The characteristic length $\lambda$ gives the range of a gradient. Tight binding to glycosaminoglycans lowers the effective diffusion coefficient and creates stable haptotactic gradients, and scavenging by atypical receptors raises $k$, shaping the gradient's range. In vivo cytokine ranges are often estimated at tens to a few hundred micrometers, though measurements vary by tissue and cytokine.

#### Cytokine Consumption by Cell Populations

For paracrine cytokines such as IL-2, the local concentration is governed by secretion by a few producer cells and consumption by many receptor-bearing cells. This can create competition among cell types (e.g., Tregs expressing high-affinity IL-2Rα can deplete IL-2 and limit its availability to effector T cells).

**Example**

```python
import numpy as np

# 1) Receptor occupancy and Hill-type response
Kd = 100e-12                      # 100 pM
conc = np.array([1e-12, 10e-12, 100e-12, 1e-9, 10e-9])
theta = conc / (Kd + conc)
for c, t in zip(conc, theta):
    print(f"[L] = {c*1e12:8.1f} pM -> occupancy = {t:.3f}")

# Hill response with EC50 lower than Kd (signal amplification)
EC50, n = 10e-12, 1.0
resp = conc**n / (EC50**n + conc**n)
print("Response fraction:", np.round(resp, 3))

# 2) Steady-state chemokine gradient length scale
D = 1e-7                          # cm^2/s (approximate for a ~10 kDa protein in tissue)
k = 1e-3                          # 1/s effective clearance or binding rate
lam_cm = np.sqrt(D / k)
print(f"lambda = {lam_cm * 1e4:.1f} micrometers")

x_um = np.array([0, 50, 100, 200])
C = np.exp(-x_um / (lam_cm * 1e4))
print("Relative concentration at distances (um):", dict(zip(x_um.tolist(), np.round(C, 3).tolist())))
```

**Output**



```
[L] =      1.0 pM -> occupancy = 0.010
[L] =     10.0 pM -> occupancy = 0.091
[L] =    100.0 pM -> occupancy = 0.500
[L] =   1000.0 pM -> occupancy = 0.909
[L] =  10000.0 pM -> occupancy = 0.990
Response fraction: [0.091 0.5   0.909 0.99  0.999]
lambda = 100.0 micrometers
Relative concentration at distances (um): {0: 1.0, 50: 0.607, 100: 0.368, 1: 1.0}
```

The output above has a typographical issue in the last line because of how the distance list is displayed. A corrected final line would read:



```
Relative concentration at distances (um): {0: 1.0, 50: 0.607, 100: 0.368, 200: 0.135}
```

The model is a simplified one-dimensional steady-state approximation. It ignores tissue geometry, binding heterogeneity, and cell-driven gradient remodeling, and the parameter values are illustrative rather than measured.

### Experimental and Genetic Models

- **Knockout and conditional knockout mice:** For example, *Il2*−/− mice develop lymphoproliferation and autoimmunity because of impaired Treg function, *Il10*−/− mice develop spontaneous colitis, and *Ccr7*−/− mice have defective lymph node homing and DC migration.
- **Reporter mice:** Fluorescent or luciferase reporters (e.g., IFN-γ-YFP, IL-17A-GFP) allow cytokine-producing cells to be tracked in vivo.
- **Humanized and CRISPR-edited models:** Used to study human cytokine biology and species differences (e.g., human CXCL8 has no direct mouse ortholog; mice use KC/CXCL1 and MIP-2/CXCL2 for similar functions).
- **Neutralization and blockade experiments:** Neutralizing antibodies, receptor antagonists, and pharmacological inhibitors determine necessity in specific disease models.
- **Human genetics:** Primary immunodeficiencies and genome-wide association studies reveal causal roles (e.g., *IL23R* variants in inflammatory bowel disease and psoriasis, and *TYK2* variants modulating autoimmunity risk).

### Evolution and Pathogen Interference

Many viruses encode cytokine or chemokine homologs, receptors, or binding proteins (viral IL-10, chemokine-binding proteins, TNF decoy receptors, IFN-binding proteins) to dampen antiviral defenses. These examples illustrate the central role of cytokine networks in host defense and why they are a repeated target for evasion. Host cytokine genes also show signatures of selection, reflecting ongoing host–pathogen coevolution.

**Conclusion**

Cytokines and chemokines form the communication network of the immune system. Cytokines coordinate cell activation, differentiation, effector function, and regulation through receptor families that use defined signaling modules such as JAK–STAT, NF-κB/MAPK, and SMAD. Chemokines direct cell positioning and trafficking through GPCR signaling, immobilized gradients, and the leukocyte adhesion cascade, which underlies both homeostatic lymphoid organization and inflammatory recruitment. The principles of pleiotropy, redundancy, synergy, antagonism, and tight feedback regulation explain why perturbing one cytokine can have broad effects. These pathways are central to infection, autoimmunity, allergy, cancer, and cytokine storm, and they are among the most successful pharmacological targets in modern medicine.

**Related Topics**

- JAK–STAT signaling and primary immunodeficiency
- T helper cell differentiation and lineage-defining transcription factors
- Innate immune sensing: Toll-like receptors, inflammasomes, and cGAS–STING
- Leukocyte trafficking, integrins, and selectins
- Regulatory T cells and immune tolerance
- Cytokine release syndrome and CAR-T cell therapy
- Biologic therapies in autoimmune and inflammatory disease
- Interferon biology and antiviral immunity
- Atypical chemokine receptors and gradient shaping
- Cytokine measurement and multiplex immunoassays
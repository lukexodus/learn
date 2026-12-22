## Inflammation


### Overview

**Inflammation** is the coordinated, protective response of vascularized tissue to infection, tissue injury, or other noxious stimuli. Its purposes are to eliminate the initiating cause (microbes, toxins, necrotic cells), limit damage, clear debris, and begin repair. It involves resident tissue cells, plasma-derived mediator systems, circulating leukocytes, and the vasculature. Inflammation is normally self-limiting, but when it is excessive, misdirected, or unresolved it becomes a driver of tissue damage and chronic disease.

**Key Points**

- Inflammation can be **acute** (minutes to days, dominated by fluid exudation and neutrophils) or **chronic** (weeks to years, dominated by mononuclear cells, tissue destruction, and attempted repair).
- The five **cardinal signs** are *rubor* (redness), *calor* (heat), *tumor* (swelling), *dolor* (pain), and *functio laesa* (loss of function).
- Core events: **recognition** of the stimulus, **vascular changes**, **leukocyte recruitment**, **clearance** of the agent, and **resolution and repair**.
- Mediators include **vasoactive amines** (histamine, serotonin), **lipid mediators** (prostaglandins, leukotrienes, platelet-activating factor), **cytokines and chemokines**, **complement fragments**, **kinins**, and **reactive oxygen and nitrogen species**.
- **Resolution** is an active process mediated by specialized pro-resolving mediators, not merely the passive decay of pro-inflammatory signals.
- **Sterile inflammation** (without microbes) is triggered by damage-associated molecular patterns (DAMPs) and underlies conditions such as gout, ischemic injury, and atherosclerosis.
- Timelines, cell proportions, and mediator concentrations vary by tissue, stimulus, species, and individual.

---

### Classification of Inflammation

| Feature | Acute inflammation | Chronic inflammation |
| --- | --- | --- |
| Onset | Rapid (minutes to hours) | Insidious or follows unresolved acute inflammation |
| Duration | Days (typically resolves or progresses) | Weeks to years |
| Dominant cells | Neutrophils (early), then monocytes and macrophages | Macrophages, lymphocytes, plasma cells, eosinophils, fibroblasts |
| Principal changes | Vasodilation, increased permeability, exudation, leukocyte emigration | Tissue destruction, angiogenesis, fibrosis, granuloma formation |
| Outcome | Resolution, scarring, abscess, or progression to chronic | Persistent damage, fibrosis, loss of function |
| Typical triggers | Bacterial infection, trauma, burns, crystals, hypersensitivity | Persistent infection (tuberculosis), autoimmune disease, prolonged toxin exposure, foreign material |

**Morphological patterns of acute inflammation**

| Pattern | Description | Example |
| --- | --- | --- |
| Serous | Watery, low-protein fluid exudate | Skin blister, viral infection |
| Fibrinous | Fibrinogen-rich exudate that polymerizes to fibrin | Fibrinous pericarditis, lobar pneumonia |
| Suppurative (purulent) | Pus: neutrophils, necrotic cells, edema fluid | Abscess, acute appendicitis |
| Pseudomembranous | Necrotic mucosa with fibrin and inflammatory cells | *Clostridioides difficile* colitis, diphtheria |
| Hemorrhagic | Exudate with red blood cells | Severe vascular injury |
| Ulcerative | Local defect from sloughing of inflamed necrotic tissue | Peptic ulcer |

Other classes include **granulomatous inflammation** (a form of chronic inflammation with epithelioid macrophages) and **allergic inflammation** (IgE, mast cells, eosinophils).

---

### Overall Sequence of the Acute Response

```mermaid
flowchart TD
    A["Stimulus: infection, tissue injury, crystals, toxins"] --> B["Recognition by tissue macrophages, mast cells, dendritic cells, epithelium via PRRs"]
    B --> C["Release of mediators: histamine, prostaglandins, TNF-alpha, IL-1beta, chemokines"]
    C --> D["Vascular changes: vasodilation, increased permeability"]
    C --> E["Endothelial activation: adhesion molecules"]
    D --> F["Plasma protein exudation: complement, antibodies, fibrinogen"]
    E --> G["Leukocyte rolling, adhesion, transmigration"]
    G --> H["Chemotaxis and phagocytosis"]
    F --> H
    H --> I{"Stimulus eliminated?"}
    I -- Yes --> J["Resolution: pro-resolving mediators, efferocytosis, repair"]
    I -- No --> K["Persistent inflammation: chronic inflammation, abscess, fibrosis"]
```

---

### Initiation: Recognition of Danger

Inflammation begins when sentinel cells (tissue macrophages, mast cells, dendritic cells, epithelial and endothelial cells) detect danger.

- **Pattern recognition receptors (PRRs)** (Toll-like receptors, NOD-like receptors, C-type lectin receptors, RIG-I-like receptors, cytosolic DNA sensors) detect **PAMPs** (for example, lipopolysaccharide, flagellin, viral nucleic acids).
- The same PRRs and others detect **DAMPs** released by stressed or necrotic cells: HMGB1, extracellular ATP, uric acid crystals, S100 proteins, mitochondrial DNA, and heat-shock proteins.
- Other triggers include **complement fragments** (C3a, C5a), **IgE cross-linking** on mast cells, and **physical or chemical injury** (heat, cold, irradiation, caustic substances).
- **Neuronal input** from nociceptors releases neuropeptides (substance P, CGRP) that promote vasodilation and permeability (neurogenic inflammation).

Signaling through NF-κB, AP-1, IRFs, and inflammasomes drives production of the first wave of cytokines, chemokines, and lipid mediators. An **inflammasome** (for example, NLRP3) activates caspase-1, which cleaves pro-IL-1β and pro-IL-18 into active cytokines.

---

### Vascular Events

#### Changes in Vascular Caliber and Flow

1. A brief, transient **arteriolar vasoconstriction** may occur initially.
2. **Vasodilation** of arterioles, then capillary beds, follows, increasing blood flow (**hyperemia**), which causes warmth and redness.
3. Increased permeability allows protein-rich fluid to leave vessels, concentrating red cells and raising blood viscosity (**stasis**).
4. Stasis favors **leukocyte margination**, where white cells move to the vessel periphery along the endothelium.

#### Increased Vascular Permeability

Increased permeability produces an **exudate** (protein-rich, high specific gravity, more than about 3 g/dL protein), which differs from a **transudate** (low protein, low specific gravity, resulting from hydrostatic or oncotic imbalance without increased permeability).

| Mechanism | Description | Timing |
| --- | --- | --- |
| Endothelial contraction (gaps in venules) | Histamine, bradykinin, leukotrienes act on endothelial receptors, causing cell contraction and widening of interendothelial junctions | Rapid (minutes), short-lived (about 15–30 minutes) |
| Delayed prolonged leakage | Direct injury or cytokine-induced cytoskeletal changes (TNF, IL-1) | Hours, can persist for days |
| Direct endothelial injury | Necrosis or detachment from burns, toxins, severe infection | Immediate and sustained |
| Leukocyte-mediated injury | Activated leukocytes release reactive oxygen species and proteases | Later |
| Increased transcytosis | VEGF-induced vesiculo-vacuolar organelles | Variable |
| New vessel leakiness | Angiogenesis during repair | Later |

**Starling forces** describe fluid movement across the capillary wall:

$$J_v = K_f\left[(P_c - P_i) - \sigma(\pi_c - \pi_i)\right]$$

where $J_v$ is net fluid flux, $K_f$ is the filtration coefficient, $P_c$ and $P_i$ are capillary and interstitial hydrostatic pressures, $\pi_c$ and $\pi_i$ are capillary and interstitial oncotic pressures, and $\sigma$ is the reflection coefficient. In inflammation, $K_f$ rises, $\sigma$ falls (protein leaks), $P_c$ increases (vasodilation), and $\pi_i$ increases (protein in the interstitium), all favoring edema.

**Lymphatic response.** Lymphatic flow increases to drain edema fluid, cells, and microbes. Lymphatic spread can cause **lymphangitis** (red streaks) and **lymphadenitis** (tender, enlarged nodes).

---

### Cellular Events: Leukocyte Recruitment

Leukocytes (initially neutrophils, later monocytes) travel from the bloodstream into the tissue through a multistep **adhesion cascade**.

```mermaid
flowchart LR
    A["Margination"] --> B["Rolling: selectins and sialyl-Lewis X"]
    B --> C["Activation: chemokines and integrin conformational change"]
    C --> D["Firm adhesion: integrins LFA-1, Mac-1 with ICAM-1"]
    D --> E["Transmigration (diapedesis): PECAM-1 / CD31, JAMs, CD99"]
    E --> F["Chemotaxis toward C5a, IL-8, LTB4, fMLP"]
    F --> G["Phagocytosis and killing"]
```

| Step | Key molecules | Notes |
| --- | --- | --- |
| Rolling | **E-selectin** and **P-selectin** on endothelium; **L-selectin** on leukocytes; ligands such as sialyl-Lewis X | Weak, transient, reversible binding. P-selectin is stored in Weibel-Palade bodies and mobilized rapidly by histamine and thrombin |
| Activation | Chemokines (such as CXCL8/IL-8) bound to endothelial proteoglycans | Triggers G-protein-coupled receptor signaling and integrin activation |
| Firm adhesion | **LFA-1** (CD11a/CD18) and **Mac-1** (CD11b/CD18) binding **ICAM-1**; VLA-4 binding VCAM-1 | Cytokines (TNF, IL-1) upregulate ICAM-1 and VCAM-1 on endothelium |
| Transmigration | **PECAM-1 (CD31)**, JAMs, CD99; leukocytes secrete collagenases to cross the basement membrane | Occurs mainly in post-capillary venules |
| Chemotaxis | Chemoattractants: bacterial products (N-formyl peptides), C5a, leukotriene B4, CXC chemokines (IL-8) | Cells follow concentration gradients |

**Cell sequence.** Neutrophils dominate in the first 6–24 hours, partly because they are abundant, respond fast to chemokines, and adhere well. Monocytes and macrophages dominate after about 24–48 hours, with longer survival and a role in resolution. Some stimuli favor other cells: viral infections favor lymphocytes, allergic reactions favor eosinophils, and parasitic infections favor eosinophils.

**Clinical correlate.** **Leukocyte adhesion deficiency type 1 (LAD-1)** results from defects in the CD18 integrin subunit and impairs neutrophil adhesion. It causes recurrent bacterial infections, impaired pus formation, marked blood neutrophilia, and delayed umbilical cord separation.

---

### Clearance of the Stimulus: Phagocytosis and Killing

- **Recognition and attachment:** phagocytes use PRRs, Fc receptors (for IgG-opsonized targets), and complement receptors (CR1, CR3 for C3b and iC3b).
- **Engulfment:** the phagocyte forms a phagosome, which fuses with lysosomes to form a phagolysosome.
- **Killing:** oxygen-dependent mechanisms (NADPH oxidase respiratory burst, then myeloperoxidase-generated hypochlorous acid), nitric oxide from iNOS in macrophages, and oxygen-independent mechanisms (lysozyme, defensins, lactoferrin, proteases).
- **Neutrophil extracellular traps (NETs):** decondensed chromatin with granule proteins that trap and kill microbes. Excess NETs can drive thrombosis and tissue injury.
- **Leukocyte-induced tissue injury:** granule enzymes and reactive oxygen species released into the extracellular space can damage host tissue, which explains why inflammation can be harmful even when beneficial.

---

### Chemical Mediators of Inflammation

Mediators are produced by cells (preformed in granules or newly synthesized) or by plasma proteolytic cascades. They are short-lived, act locally, and are tightly regulated.

#### Vasoactive Amines

| Mediator | Source | Actions |
| --- | --- | --- |
| **Histamine** | Mast cell granules, basophils, platelets | Arteriolar dilation, venular permeability (H1 receptor), smooth muscle contraction, itching |
| **Serotonin (5-HT)** | Platelets, enterochromaffin cells | Vasoconstriction or vasodilation depending on context, permeability changes |

#### Lipid Mediators (Arachidonic Acid Metabolites and Others)

Phospholipase A₂ releases **arachidonic acid** from membrane phospholipids, which is then converted by two main pathways.

```mermaid
flowchart TD
    A["Membrane phospholipids"] -- "Phospholipase A2 (inhibited by corticosteroids via lipocortin/annexin A1)" --> B["Arachidonic acid"]
    B -- "Cyclooxygenases COX-1 and COX-2 (inhibited by NSAIDs)" --> C["Prostaglandin H2"]
    C --> D["PGE2, PGD2, PGF2alpha, PGI2 (prostacyclin), TXA2"]
    B -- "5-Lipoxygenase (inhibited by zileuton)" --> E["5-HPETE"]
    E --> F["LTB4, LTC4, LTD4, LTE4"]
    B -- "12-LOX and 15-LOX" --> G["Lipoxins (pro-resolving)"]
```

| Mediator | Main source | Actions |
| --- | --- | --- |
| **PGE₂** | Many cells, macrophages, fibroblasts | Vasodilation, pain sensitization, fever (acts on hypothalamus) |
| **PGD₂** | Mast cells | Vasodilation, bronchoconstriction, chemotaxis of some leukocytes |
| **PGI₂ (prostacyclin)** | Endothelium | Vasodilation, inhibits platelet aggregation |
| **Thromboxane A₂ (TXA₂)** | Platelets | Vasoconstriction, platelet aggregation |
| **Leukotriene B₄ (LTB₄)** | Neutrophils, macrophages | Neutrophil chemotaxis and adhesion |
| **Leukotrienes C₄, D₄, E₄ (cysteinyl)** | Mast cells, eosinophils | Bronchoconstriction, increased vascular permeability |
| **Lipoxins** | Platelet-leukocyte interactions | Inhibit neutrophil recruitment, promote resolution |
| **Platelet-activating factor (PAF)** | Mast cells, neutrophils, endothelium | Platelet aggregation, vasodilation, bronchoconstriction, leukocyte activation |

**Pharmacological relevance.** **NSAIDs** (aspirin, ibuprofen, naproxen) inhibit cyclooxygenases and reduce prostaglandins, relieving pain and fever. **Corticosteroids** broadly suppress inflammatory gene expression and phospholipase A₂ activity. **Leukotriene receptor antagonists** (montelukast) and 5-lipoxygenase inhibitors are used in asthma. Aspirin irreversibly acetylates COX, whereas most other NSAIDs are reversible.

#### Cytokines and Chemokines

| Cytokine | Main sources | Key actions in inflammation |
| --- | --- | --- |
| **TNF-α** | Macrophages, T cells, mast cells | Endothelial activation (adhesion molecules), neutrophil priming, fever, acute-phase response; at high systemic levels causes shock and cachexia |
| **IL-1β** (and IL-1α) | Macrophages, epithelial cells, endothelium | Endothelial activation, fever, acute-phase response, T-cell activation. IL-1β requires inflammasome processing |
| **IL-6** | Macrophages, T cells, endothelium | Acute-phase protein production by the liver, fever, B-cell differentiation |
| **IL-8 (CXCL8)** | Macrophages, endothelium, epithelium | Neutrophil chemotaxis and activation |
| **IL-17** | Th17 cells, γδ T cells, ILC3 | Recruits neutrophils, stimulates epithelial chemokine production |
| **IL-12 and IFN-γ** | Macrophages, DCs (IL-12); Th1 and NK cells (IFN-γ) | Macrophage activation, Th1 polarization |
| **IL-10 and TGF-β** | Macrophages, regulatory T cells | Anti-inflammatory, immunoregulatory, TGF-β also promotes fibrosis |
| **Type I interferons** | Many cells, especially plasmacytoid DCs | Antiviral state, modulation of inflammation |
| **CCL2 (MCP-1)** | Endothelium, macrophages | Monocyte recruitment |

Chemokines are grouped by cysteine motifs (CXC, CC, CX3C, and C) and signal through G-protein-coupled receptors. CXC chemokines with the ELR motif (such as IL-8) preferentially attract neutrophils, while CC chemokines tend to attract monocytes, lymphocytes, and eosinophils.

#### Plasma Protein Systems

Four interconnected plasma proteolytic cascades contribute to inflammation.

| System | Key products | Roles |
| --- | --- | --- |
| **Complement** | C3a, C5a (anaphylatoxins), C3b (opsonin), C5b-9 (membrane attack complex) | Increased permeability, mast cell activation, chemotaxis, opsonization, lysis |
| **Kinin system** | **Bradykinin** generated from high-molecular-weight kininogen by kallikrein | Increased permeability, vasodilation, pain; degraded by angiotensin-converting enzyme (ACE) |
| **Coagulation** | Thrombin, fibrin, factor Xa | Fibrin deposition, PAR signaling on endothelium, links inflammation with thrombosis |
| **Fibrinolytic system** | Plasmin | Degrades fibrin, can activate complement and cleave C3 |

Factor XII (Hageman factor) activation by contact with negatively charged surfaces or damaged tissue links kinin generation, coagulation, and fibrinolysis.

#### Other Mediators

- **Reactive oxygen species (ROS)** and **nitric oxide (NO)** from phagocytes: microbicidal, but also damaging to host tissue. NO from endothelial NOS causes vasodilation, whereas iNOS-derived NO in macrophages contributes to microbial killing.
- **Neuropeptides** (substance P, CGRP): neurogenic inflammation, pain, and vasodilation.
- **Lysosomal enzymes** (elastase, collagenases): tissue breakdown, normally controlled by antiproteases such as **α₁-antitrypsin**. Deficiency causes emphysema from unchecked elastase.
- **Adenosine and ATP:** extracellular ATP is a DAMP that activates the NLRP3 inflammasome through P2X7.

---

### Systemic Manifestations

When inflammatory mediators spill into the circulation, they cause the **systemic inflammatory response**.

| Feature | Mechanism |
| --- | --- |
| **Fever** | IL-1, TNF, and IL-6 act on the hypothalamic thermoregulatory center, inducing **PGE₂** (via COX-2) and raising the thermoregulatory set point. Antipyretics (NSAIDs, acetaminophen) reduce prostaglandin synthesis |
| **Acute-phase response** | IL-6 (with IL-1 and TNF) induces hepatocytes to produce **C-reactive protein (CRP)**, **serum amyloid A (SAA)**, fibrinogen, hepcidin, and others. Albumin falls (negative acute-phase protein) |
| **Leukocytosis** | Increased release of leukocytes from the marrow (bacterial infection: neutrophilia with left shift; parasitic or allergic: eosinophilia; viral: lymphocytosis in some infections) |
| **Increased erythrocyte sedimentation rate (ESR)** | Fibrinogen promotes red cell rouleaux formation, increasing sedimentation |
| **Anemia of chronic disease** | Hepcidin-mediated iron sequestration and suppressed erythropoiesis |
| **Other** | Sickness behavior (fatigue, anorexia, sleep changes), increased heart rate, decreased blood pressure in severe cases |

**Sepsis and septic shock.** Systemic spread of microbial products can cause uncontrolled cytokine release (TNF, IL-1, IL-6), widespread vasodilation, increased permeability, disseminated intravascular coagulation (DIC), and organ dysfunction. Sepsis involves both hyperinflammatory and immunosuppressive phases, and management is supportive plus treatment of infection [Inference: the relative contribution of each phase varies between patients].

**CRP as a biomarker.** CRP rises within hours of an inflammatory stimulus and falls quickly when the stimulus is controlled, so it is useful for monitoring. High-sensitivity CRP is used in cardiovascular risk stratification. Reference values vary by assay and laboratory.

---

### Outcomes of Acute Inflammation

```mermaid
flowchart TD
    A["Acute inflammation"] --> B["Complete resolution"]
    A --> C["Healing by fibrosis (scarring)"]
    A --> D["Abscess formation"]
    A --> E["Progression to chronic inflammation"]
    B --> B1["Minimal tissue damage, regeneration possible"]
    C --> C1["Substantial tissue destruction or fibrin that cannot be cleared"]
    D --> D1["Pus collection, common with pyogenic bacteria"]
    E --> E1["Persistent stimulus or failure of resolution"]
```

---

### Resolution of Inflammation

Resolution is an **active** process that returns the tissue to homeostasis.

**Key processes**

1. **Removal of the stimulus** and cessation of pro-inflammatory mediator production (many mediators are short-lived).
2. **Neutrophil apoptosis** and clearance. Neutrophils are short-lived once in tissue, and apoptosis limits release of toxic contents.
3. **Efferocytosis:** macrophages engulf apoptotic neutrophils and cells without triggering inflammation, and begin producing anti-inflammatory mediators (IL-10, TGF-β).
4. **Class switch of lipid mediators:** from pro-inflammatory prostaglandins and leukotrienes to **specialized pro-resolving mediators (SPMs)** including **lipoxins**, **resolvins** (from EPA and DHA), **protectins**, and **maresins**. They reduce neutrophil infiltration, enhance macrophage clearance, and promote tissue repair.
5. **Macrophage reprogramming** to a repair-promoting state.
6. **Drainage of edema and cells** through lymphatics.
7. **Return of vascular permeability** to baseline.

[Inference: the physiological significance of individual SPMs in humans and their therapeutic potential are active research areas, and measurement of some SPMs has been debated.]

---

### Chronic Inflammation

**Causes**

- **Persistent infections** (for example, *Mycobacterium tuberculosis*, certain viruses, fungi, parasites) in which organisms resist clearance.
- **Immune-mediated disease:** autoimmune diseases (rheumatoid arthritis, inflammatory bowel disease, multiple sclerosis) and allergic or chronic hypersensitivity conditions (asthma).
- **Prolonged exposure to toxic agents:** silica, asbestos, cigarette smoke, or endogenous toxic substances (oxidized lipids in atherosclerosis, urate crystals).
- **Low-grade metabolic inflammation** associated with obesity and aging ("inflammaging") [Inference: causal contributions to disease risk are under active study].

**Histological features**

- Infiltration by **mononuclear cells** (macrophages, lymphocytes, plasma cells).
- **Tissue destruction** by inflammatory cells and mediators.
- **Attempts at repair:** angiogenesis and fibrosis.

**Roles of the cells**

| Cell | Role in chronic inflammation |
| --- | --- |
| **Macrophages** | Central orchestrators. Derived from circulating monocytes (and in some tissues, embryonically derived resident macrophages). Produce cytokines, ROS, proteases, growth factors. Activated by IFN-γ (classical or M1-like) or by IL-4 and IL-13 (alternative or M2-like), though these are two ends of a spectrum |
| **T lymphocytes** | CD4⁺ T cells (Th1, Th2, Th17) produce cytokines that sustain and shape the response. Bidirectional interaction with macrophages |
| **B cells and plasma cells** | Antibody production, sometimes in tertiary lymphoid structures |
| **Eosinophils** | Allergic and parasitic inflammation, major basic protein toxicity |
| **Mast cells** | Present in both acute and chronic inflammation, allergic conditions |
| **Fibroblasts** | Deposit collagen, driven by TGF-β |
| **Neutrophils** | May persist in some chronic infections (for example, osteomyelitis) |

#### Granulomatous Inflammation

A **granuloma** is a focus of chronic inflammation made of activated macrophages with an epithelioid appearance, often with multinucleated **giant cells** (Langhans-type or foreign-body type), surrounded by lymphocytes, and sometimes a rim of fibrosis.

| Type | Mechanism | Examples |
| --- | --- | --- |
| **Immune granuloma** | T-cell-mediated (Th1 and IFN-γ activation of macrophages) against poorly degradable antigens | Tuberculosis (with **caseous necrosis**), sarcoidosis (non-caseating), Crohn's disease, leprosy, fungal infections |
| **Foreign-body granuloma** | Inert foreign material (sutures, talc, silica, splinters) without adaptive immunity | Surgical suture granuloma |

In tuberculosis, TNF-α is crucial for granuloma formation and maintenance, and anti-TNF therapy can reactivate latent tuberculosis, so screening is standard before such therapy.

#### Tissue Repair and Fibrosis

Chronic injury leads to attempts at repair: **angiogenesis** (VEGF, FGF), **fibroblast proliferation** and **collagen deposition** (TGF-β, PDGF), **remodeling** by matrix metalloproteinases, and eventually **scar formation**. Excessive or persistent fibrosis impairs organ function (for example, cirrhosis, pulmonary fibrosis, cardiac fibrosis).

---

### Tissue Repair: Regeneration and Healing

**Outcomes depend on the tissue.**

- **Regeneration:** replacement by cells of the same type (labile tissues such as the epidermis and gut epithelium, and stable tissues such as the liver, can regenerate if the framework is intact).
- **Scar formation (repair by fibrosis):** when tissue damage is extensive, the cells are permanent (cardiac muscle, neurons), or the connective tissue framework is destroyed.

**Wound healing phases (skin, simplified)**

| Phase | Time (approximate) | Key events |
| --- | --- | --- |
| Hemostasis | Minutes | Platelet plug, fibrin clot |
| Inflammation | Hours to days | Neutrophils, then macrophages clear debris |
| Proliferation | Days to weeks | Granulation tissue (new vessels, fibroblasts), re-epithelialization |
| Remodeling | Weeks to months | Collagen type III replaced by type I, cross-linking, scar maturation |

**Healing by primary versus secondary intention.** Primary intention describes closure of clean, apposed wound edges (surgical incision) with minimal granulation tissue. Secondary intention describes larger wounds with tissue loss, which heal by more granulation tissue, wound contraction (myofibroblasts), and larger scars.

Factors impairing healing include infection, diabetes, ischemia, malnutrition (including vitamin C and zinc deficiency), corticosteroid use, foreign bodies, and mechanical stress.

---

### Regulation and Termination

Excessive inflammation is limited by many checkpoints.

- **Intracellular negative regulators:** A20 (TNFAIP3), SOCS proteins, IRAK-M, and IκBα resynthesis (a negative feedback loop for NF-κB).
- **Anti-inflammatory cytokines:** IL-10, TGF-β, IL-1 receptor antagonist (IL-1Ra, a natural IL-1 antagonist).
- **Regulatory T cells** (Foxp3⁺).
- **Glucocorticoids** (endogenous cortisol suppresses inflammation through glucocorticoid receptor-mediated transrepression of NF-κB and AP-1).
- **Neuro-immune reflexes:** the **inflammatory reflex** (vagus nerve and acetylcholine acting on α7 nicotinic receptors on macrophages) reduces TNF production in some experimental models [Inference: clinical translation is still under investigation].
- **Specialized pro-resolving mediators** (see above).
- **Protease inhibitors** such as α₁-antitrypsin.
- **Short half-lives** of mediators and decay of signaling.

---

### Inflammation and Disease

| Condition | Inflammatory features |
| --- | --- |
| **Atherosclerosis** | Chronic arterial wall inflammation: endothelial activation, LDL oxidation, monocyte recruitment, foam cell formation, plaque instability. Cholesterol crystals activate the NLRP3 inflammasome. Trials of IL-1β blockade (canakinumab) reduced cardiovascular events in selected high-risk patients [Inference: therapeutic role of targeting inflammation in cardiovascular disease continues to be explored] |
| **Rheumatoid arthritis** | Autoimmune synovitis, TNF, IL-6, IL-1, Th17 and B cells, joint destruction. Treated with DMARDs, anti-TNF, anti-IL-6R, JAK inhibitors, and other biologics |
| **Gout** | Monosodium urate crystals activate NLRP3, causing acute neutrophilic arthritis. Treated with NSAIDs, colchicine, glucocorticoids, urate-lowering therapy, and IL-1 blockade in selected cases |
| **Inflammatory bowel disease** | Crohn's disease (transmural, granulomas possible) and ulcerative colitis (mucosal). Dysregulated mucosal immunity and barrier function |
| **Asthma** | Chronic airway inflammation with eosinophils, mast cells, Th2 cytokines (IL-4, IL-5, IL-13), airway hyperresponsiveness, and remodeling |
| **Sepsis** | Systemic dysregulated inflammatory response to infection |
| **Autoinflammatory syndromes** | Mutations in innate immune genes (*NLRP3* in CAPS, *MEFV* in familial Mediterranean fever) cause recurrent fever and inflammation without autoantibodies |
| **Neurodegeneration** | Microglial activation and neuroinflammation accompany Alzheimer's and other diseases [Speculation: whether neuroinflammation is a primary driver or a secondary response remains debated] |
| **Cancer** | Chronic inflammation increases cancer risk in some sites (for example, hepatitis-related liver cancer, inflammatory bowel disease-associated colorectal cancer). Tumor-associated inflammation can also promote growth, and anti-tumor immunity can be inflammatory |
| **Ischemia-reperfusion injury** | Sterile inflammation after restoration of blood flow, with complement activation, ROS, and neutrophil infiltration |
| **Allergy and anaphylaxis** | IgE-mediated mast cell degranulation, rapid histamine, and lipid mediator release |

**Hypersensitivity linkage.** Types I–IV hypersensitivity reactions are inflammation driven by adaptive immune mechanisms (IgE, antibody-mediated, immune complex, and T-cell-mediated).

---

### Therapeutic Modulation of Inflammation

| Drug class | Mechanism | Examples |
| --- | --- | --- |
| **NSAIDs** | COX inhibition (COX-1 and/or COX-2), reduced prostaglandins | Ibuprofen, naproxen, aspirin, celecoxib (COX-2-selective). Risks include gastrointestinal bleeding, kidney effects, and cardiovascular risk for some agents |
| **Glucocorticoids** | Transcriptional suppression of cytokines, adhesion molecules, and enzymes (and induction of anti-inflammatory proteins) | Prednisone, dexamethasone |
| **Colchicine** | Inhibits microtubule polymerization, reducing neutrophil migration and NLRP3 activation | Gout, familial Mediterranean fever, pericarditis |
| **Conventional DMARDs** | Variable immunomodulation | Methotrexate, sulfasalazine, hydroxychloroquine |
| **Anti-TNF biologics** | Neutralize TNF-α | Infliximab, adalimumab, etanercept |
| **IL-1 inhibitors** | Block IL-1 signaling | Anakinra, canakinumab, rilonacept |
| **IL-6 pathway inhibitors** | Block IL-6 receptor or IL-6 | Tocilizumab, sarilumab |
| **JAK inhibitors** | Block cytokine receptor signaling | Tofacitinib, baricitinib, upadacitinib |
| **IL-17 and IL-23 inhibitors** | Target Th17 axis | Secukinumab, ustekinumab |
| **Leukotriene modifiers** | Block cysteinyl leukotriene receptors or 5-LOX | Montelukast, zileuton |
| **Antihistamines** | H1-receptor antagonism | Cetirizine, loratadine |
| **Anti-IgE** | Neutralizes free IgE | Omalizumab |
| **Dietary omega-3 fatty acids** | Precursors of resolvins and related mediators | Fish oil [Unverified: clinical anti-inflammatory benefit varies by condition and dose] |

Clinical use, dosing, and safety depend on guidelines and individual patient context, and the lists above are educational summaries rather than prescribing advice.

---

### Illustration: Acute Inflammation Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 360" width="660" height="360" role="img" aria-label="Timeline of acute inflammation">
<rect x="0" y="0" width="660" height="360" fill="#ffffff" />
<text x="330" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Timeline of Acute Inflammation (svg_diagram)</text>
<text x="330" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Schematic; real timing varies with stimulus and tissue</text>
<line x1="60" y1="300" x2="620" y2="300" stroke="#555555" stroke-width="2" />
<text x="60" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">0</text>
<text x="180" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Minutes</text>
<text x="300" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Hours</text>
<text x="440" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">1-2 days</text>
<text x="580" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Days+</text>
<rect x="60" y="70" width="170" height="34" fill="#ffccbc" stroke="#555555" />
<text x="145" y="91" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Mast cell degranulation, histamine</text>
<rect x="90" y="115" width="230" height="34" fill="#ffab91" stroke="#555555" />
<text x="205" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Vasodilation and permeability, edema</text>
<rect x="150" y="160" width="270" height="34" fill="#90caf9" stroke="#555555" />
<text x="285" y="181" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Neutrophil recruitment and phagocytosis</text>
<rect x="300" y="205" width="250" height="34" fill="#a5d6a7" stroke="#555555" />
<text x="425" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Monocyte and macrophage arrival</text>
<rect x="430" y="250" width="190" height="34" fill="#fff59d" stroke="#555555" />
<text x="525" y="271" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Resolution and repair</text>
</svg>

---

### Worked Examples

**Example 1: Acute inflammation after a bacterial skin infection**

A splinter introduces *Staphylococcus aureus* into the skin.

1. Resident macrophages and mast cells detect bacterial components (TLR2 recognizes lipoproteins and lipoteichoic acid) and release histamine, TNF-α, IL-1β, and chemokines.
2. Vasodilation and increased venular permeability cause redness, warmth, and swelling. Plasma proteins (complement, antibodies, fibrinogen) enter the tissue.
3. Endothelial cells upregulate E-selectin and ICAM-1. Neutrophils roll, adhere, transmigrate, and follow IL-8 and C5a gradients.
4. Neutrophils phagocytose opsonized bacteria and kill them. A collection of dead neutrophils, bacteria, and debris forms **pus** (suppurative inflammation), possibly an **abscess**.
5. Bradykinin and prostaglandins sensitize nociceptors, causing pain. IL-1, IL-6, and TNF may raise body temperature and hepatic CRP production.
6. Once bacteria are cleared, neutrophils undergo apoptosis, macrophages perform efferocytosis, SPMs promote resolution, and fibroblasts and new vessels repair the tissue.

**Example 2: Interpreting inflammatory markers**

A patient has a CRP of 80 mg/L (elevated), ESR of 70 mm/h, neutrophilia, and low albumin, with fever and a swollen, tender knee. The pattern is consistent with a significant acute inflammatory process (for example, septic arthritis or crystal arthritis), and further evaluation (joint aspiration, culture, crystal analysis) is needed to distinguish causes. Laboratory reference ranges vary.

**Example 3: Estimating fold change in inflammatory gene expression (illustrative computation)**

The 2^(−ΔΔCt) method is often used to quantify cytokine mRNA by qPCR:

$$\text{Fold change} = 2^{-\Delta\Delta C_t}, \quad \Delta\Delta C_t = (C_{t,target} - C_{t,ref})_{treated} - (C_{t,target} - C_{t,ref})_{control}$$

```python
ct_target_treated, ct_ref_treated = 22.0, 18.0
ct_target_control, ct_ref_control = 28.0, 18.0

delta_treated = ct_target_treated - ct_ref_treated
delta_control = ct_target_control - ct_ref_control
ddct = delta_treated - delta_control
fold = 2 ** (-ddct)

print(ddct)
print(fold)
```

**Output**

```plaintext
-6.0
64.0
```

In this illustrative example, the target gene (for example, *IL6*) is induced about 64-fold after LPS stimulation, compared with untreated control. The values are hypothetical.

---

### Experimental and Clinical Assessment

| Method | Use |
| --- | --- |
| Clinical signs (rubor, calor, tumor, dolor) | Bedside assessment |
| CRP, ESR, procalcitonin, ferritin, fibrinogen | Systemic markers of inflammation |
| Complete blood count with differential | Leukocytosis, neutrophilia, eosinophilia, lymphocytosis |
| Cytokine measurement (ELISA, multiplex) | Research and select clinical settings |
| Histology (H&E) | Identification of cell types, necrosis, granulomas, fibrosis |
| Immunohistochemistry and flow cytometry | Leukocyte subsets and activation markers |
| Imaging (ultrasound, MRI, PET) | Localize inflammation; FDG-PET highlights metabolically active inflammatory tissue |
| Animal models (carrageenan paw edema, LPS challenge, zymosan peritonitis, cecal ligation and puncture) | Study mechanisms and test drugs |
| Intravital microscopy | Observe leukocyte rolling and adhesion in living tissue |

---

### Common Misconceptions

- **"Inflammation is always bad."** Acute inflammation is essential for defense and repair. Harm results from excess, misdirection, or persistence.
- **"Inflammation requires infection."** Sterile triggers (crystals, ischemia, trauma, autoimmunity) are common.
- **"Resolution is passive fading."** It is an active, mediator-driven program.
- **"Fever should always be suppressed."** Fever can enhance some host defenses, and the decision to treat depends on patient comfort and clinical context.
- **"Pus means a failed immune response."** Pus consists largely of dead neutrophils, reflecting an active neutrophilic response.
- **"Neutrophils are the only acute inflammatory cells."** Macrophages, mast cells, eosinophils, and others are involved depending on the stimulus.
- **"NSAIDs and corticosteroids work the same way."** NSAIDs inhibit cyclooxygenases, while corticosteroids broadly alter gene expression.

---

### Study Summary

| Topic | Key facts |
| --- | --- |
| Cardinal signs | Rubor, calor, tumor, dolor, functio laesa |
| Vascular events | Vasodilation, increased permeability (histamine, bradykinin, leukotrienes), exudate |
| Leukocyte recruitment | Margination, rolling (selectins), adhesion (integrins and ICAM-1), transmigration (PECAM-1), chemotaxis |
| Mediators | Histamine, prostaglandins, leukotrienes, cytokines (TNF, IL-1, IL-6), chemokines, complement, kinins |
| Systemic effects | Fever (PGE₂), acute-phase proteins (CRP, SAA), leukocytosis |
| Outcomes | Resolution, scarring, abscess, chronic inflammation |
| Chronic inflammation | Macrophages, lymphocytes, plasma cells, tissue destruction, fibrosis, granulomas |
| Resolution | Neutrophil apoptosis, efferocytosis, lipoxins, resolvins, protectins, maresins |
| Therapy | NSAIDs, glucocorticoids, colchicine, biologics (anti-TNF, anti-IL-1, anti-IL-6), JAK inhibitors |

**Conclusion**

Inflammation integrates recognition, vascular responses, cellular recruitment, mediator signaling, and resolution into a protective program that eliminates threats and repairs tissue. Its benefits depend on precise control of intensity and duration. When regulation fails, it contributes to sepsis, autoimmune and autoinflammatory disease, fibrosis, atherosclerosis, and many other conditions, which makes its pathways central targets for modern therapeutics.

**Related Topics**

- Pattern recognition receptors and inflammasome signaling
- The complement system
- Innate immune cells: neutrophils, macrophages, mast cells
- Cytokines, chemokines, and their receptors
- Eicosanoid biochemistry and NSAID pharmacology
- Hypersensitivity reactions (types I–IV)
- Autoimmune and autoinflammatory diseases
- Wound healing and fibrosis
- Sepsis pathophysiology
- Specialized pro-resolving mediators and resolution pharmacology
- Immunosenescence and inflammaging
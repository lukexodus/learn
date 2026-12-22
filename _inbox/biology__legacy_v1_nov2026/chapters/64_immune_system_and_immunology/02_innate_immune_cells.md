## Innate Immune Cells


### Overview

**Innate immune cells** are the leukocytes (white blood cells) and tissue-resident cells that mount rapid, non-specific defense against pathogens and damaged tissue. They recognize conserved microbial structures and host danger signals through germline-encoded receptors, and they respond within minutes to hours without requiring prior exposure. They also shape the adaptive immune response by presenting antigen and secreting cytokines.

**Key Points**

- Innate immune cells arise from hematopoietic stem cells in the bone marrow, mainly through the **myeloid lineage** (neutrophils, eosinophils, basophils, mast cells, monocytes, macrophages, dendritic cells) and the **innate lymphoid lineage** (natural killer cells and innate lymphoid cells).
- They detect pathogens with **pattern recognition receptors (PRRs)**, which bind pathogen-associated molecular patterns (PAMPs) and damage-associated molecular patterns (DAMPs).
- Core effector functions include **phagocytosis**, **degranulation**, **respiratory burst**, **cytokine and chemokine secretion**, **cytotoxicity**, and **antigen presentation**.
- Some innate cells exhibit **trained immunity** (epigenetically and metabolically programmed enhanced responses), which blurs the older view that innate immunity has no memory.
- Cell counts, proportions, and lifespans vary with age, sex, health status, tissue, and measurement method. Values below are typical reference ranges.

---

### Hematopoietic Origins

All blood cells derive from **hematopoietic stem cells (HSCs)**. HSCs give rise to multipotent progenitors, which split into a common myeloid progenitor and a common lymphoid progenitor.

```mermaid
flowchart TD
    A["Hematopoietic stem cell"] --> B["Common myeloid progenitor"]
    A --> C["Common lymphoid progenitor"]
    B --> D["Granulocyte-monocyte progenitor"]
    B --> E["Megakaryocyte-erythrocyte progenitor"]
    D --> F["Neutrophil"]
    D --> G["Eosinophil"]
    D --> H["Basophil"]
    D --> I["Monocyte"]
    I --> J["Macrophage"]
    I --> K["Monocyte-derived dendritic cell"]
    B --> L["Mast cell progenitor"]
    L --> M["Mast cell (matures in tissue)"]
    B --> N["Dendritic cell progenitors"]
    C --> O["NK cell"]
    C --> P["Innate lymphoid cells ILC1, ILC2, ILC3"]
    C --> Q["B cells and T cells (adaptive)"]
```

Key regulators of differentiation include cytokines and growth factors such as G-CSF (neutrophils), GM-CSF (granulocytes, macrophages, dendritic cells), M-CSF (monocytes and macrophages), IL-5 (eosinophils), IL-3 (basophils), SCF (mast cells), Flt3 ligand (dendritic cells), and IL-15 (NK cells).

---

### Recognition: Pattern Recognition Receptors

Innate cells sense danger through PRRs, which are encoded in the germline, are non-clonal, and recognize broad classes of molecules.

| PRR family | Location | Example ligands | Examples |
| --- | --- | --- | --- |
| Toll-like receptors (TLRs) | Cell surface or endosomal membrane | LPS (TLR4), bacterial lipoproteins (TLR2), flagellin (TLR5), dsRNA (TLR3), ssRNA (TLR7/8), unmethylated CpG DNA (TLR9) | TLR1–TLR10 in humans |
| C-type lectin receptors (CLRs) | Cell surface | Fungal β-glucans, mannose structures | Dectin-1, mannose receptor, DC-SIGN |
| NOD-like receptors (NLRs) | Cytoplasm | Peptidoglycan fragments, danger signals | NOD1, NOD2, NLRP3 (inflammasome sensor) |
| RIG-I-like receptors (RLRs) | Cytoplasm | Viral RNA | RIG-I, MDA5 |
| Cytosolic DNA sensors | Cytoplasm | Cytosolic double-stranded DNA | cGAS-STING pathway, AIM2 |
| Scavenger receptors | Cell surface | Modified lipoproteins, bacterial components | CD36, SR-A |

**Signaling outcomes**

- TLR signaling through the adaptor **MyD88** (and TRIF for TLR3 and TLR4) activates **NF-κB**, **AP-1**, and **IRF** transcription factors, driving expression of pro-inflammatory cytokines (TNF-α, IL-1β, IL-6) and type I interferons.
- **Inflammasomes** (such as NLRP3) are multiprotein complexes that activate caspase-1, which cleaves pro-IL-1β and pro-IL-18 into active forms and can induce an inflammatory cell death called pyroptosis through gasdermin D.
- **cGAS-STING** and **RLR-MAVS** pathways drive type I interferon production, establishing an antiviral state.

---

### Phagocytes

Phagocytosis is the engulfment of particles larger than about 0.5 µm into a membrane-bound vacuole (the phagosome), which then fuses with lysosomes to form a phagolysosome.

#### Neutrophils

Neutrophils are the most abundant circulating leukocyte (roughly 40–70% of blood leukocytes in adults) and are the first responders to acute bacterial and fungal infection.

| Feature | Description |
| --- | --- |
| Morphology | Multilobed nucleus (typically 3–5 lobes), pale cytoplasm with fine granules, about 10–12 µm diameter |
| Lifespan | Short in circulation (commonly cited as hours to a day or so); can be prolonged by inflammatory signals. Estimates vary by method |
| Granules | Primary (azurophilic): myeloperoxidase, defensins, elastase. Secondary (specific): lactoferrin, lysozyme. Tertiary (gelatinase) and secretory vesicles |
| Key receptors | PRRs, Fc receptors (FcγR), complement receptors (CR1, CR3), chemokine receptor CXCR2 |
| Main functions | Phagocytosis, degranulation, respiratory burst, neutrophil extracellular traps (NETs) |

**Recruitment cascade (extravasation)**

1. **Rolling:** selectins on endothelium (E-selectin, P-selectin) bind sialyl-Lewis X ligands on neutrophils, slowing them.
2. **Activation:** chemokines (such as IL-8/CXCL8) bind neutrophil receptors, activating integrins.
3. **Firm adhesion:** integrins (LFA-1, Mac-1) bind ICAM-1 on endothelium.
4. **Transendothelial migration (diapedesis):** neutrophils cross the vessel wall.
5. **Chemotaxis:** neutrophils migrate toward the infection site along chemoattractant gradients (C5a, fMLP, leukotriene B4, IL-8).

**Killing mechanisms**

- **Oxygen-dependent:** the **respiratory burst** uses **NADPH oxidase** (NOX2) to convert O₂ into superoxide:

$$2O_2 + NADPH \xrightarrow{NADPH\ oxidase} 2O_2^{\cdot -} + NADP^+ + H^+$$

Superoxide dismutates to hydrogen peroxide, and **myeloperoxidase (MPO)** converts it to hypochlorous acid (HOCl), a potent microbicide:

$$H_2O_2 + Cl^- \xrightarrow{MPO} HOCl + OH^-$$

- **Oxygen-independent:** lysozyme, lactoferrin, defensins, cathepsins, elastase, and bactericidal permeability-increasing protein.
- **NETs:** neutrophils extrude decondensed chromatin decorated with granule proteins that trap and kill microbes. Excessive NET formation contributes to thrombosis and autoimmune pathology.

**Clinical correlate:** **Chronic granulomatous disease (CGD)** results from defective NADPH oxidase. Patients have recurrent infections with catalase-positive organisms (*Staphylococcus aureus*, *Aspergillus*, *Burkholderia cepacia*) and granuloma formation.

#### Monocytes

Monocytes make up roughly 2–10% of circulating leukocytes. They circulate for a few days and enter tissues in response to chemokines, where they differentiate into macrophages or dendritic cells.

| Human subset | Markers | Properties |
| --- | --- | --- |
| Classical | CD14⁺⁺ CD16⁻ | Majority subset, phagocytic, recruited to inflamed tissue (CCR2-dependent) |
| Intermediate | CD14⁺⁺ CD16⁺ | Antigen presentation, cytokine production |
| Non-classical | CD14⁺ CD16⁺⁺ | Patrol the vasculature, monitor endothelial integrity |

#### Macrophages

Macrophages are long-lived tissue phagocytes. Many tissue-resident populations are established during embryonic development and self-renew, while others are replenished by blood monocytes, with the balance depending on the tissue.

| Tissue | Resident macrophage |
| --- | --- |
| Brain | Microglia |
| Liver | Kupffer cells |
| Lung | Alveolar macrophages |
| Bone | Osteoclasts (bone-resorbing; related lineage) |
| Spleen | Red pulp and marginal zone macrophages |
| Skin | Langerhans cells (epidermal; macrophage-like origin with dendritic cell function) |
| Peritoneum | Peritoneal macrophages |
| Connective tissue | Histiocytes |

**Functions**

- Phagocytosis of microbes, apoptotic cells (efferocytosis), and debris.
- Secretion of cytokines (IL-1β, IL-6, TNF-α, IL-12, IL-10) and chemokines.
- Antigen presentation on MHC class II to CD4⁺ T cells.
- Tissue repair and remodeling (growth factors, matrix metalloproteinases).
- Killing of intracellular pathogens, aided by IFN-γ activation, through reactive oxygen species and **nitric oxide** produced by inducible nitric oxide synthase (iNOS).

**Polarization.** Macrophages adopt functional states depending on the microenvironment. The classical **M1/M2** nomenclature is a simplification, and in vivo states form a spectrum.

| State | Typical inducers | Features |
| --- | --- | --- |
| M1-like (classically activated) | IFN-γ, LPS | Pro-inflammatory, microbicidal, high iNOS, IL-12, TNF-α |
| M2-like (alternatively activated) | IL-4, IL-13, IL-10 | Anti-inflammatory and tissue repair, arginase-1, helminth defense, fibrosis |

#### Steps of Phagocytosis

```mermaid
flowchart LR
    A["Chemotaxis to site"] --> B["Recognition and attachment: PRRs, Fc receptors, complement receptors"]
    B --> C["Ingestion: pseudopod extension, phagosome formation"]
    C --> D["Phagosome-lysosome fusion: phagolysosome"]
    D --> E["Killing: ROS, RNS, enzymes, low pH"]
    E --> F["Digestion and exocytosis of debris"]
    F --> G["Antigen processing and presentation (APCs)"]
```

**Opsonization** enhances recognition. **Opsonins** coat pathogens and bridge them to phagocyte receptors:

- **IgG** (binds FcγR).
- **Complement fragments C3b and iC3b** (bind CR1 and CR3).
- **Collectins** such as mannose-binding lectin and surfactant proteins.

---

### Dendritic Cells

Dendritic cells (DCs) are the principal **professional antigen-presenting cells** that link innate and adaptive immunity. They capture antigen in peripheral tissues, mature, migrate through lymphatics to lymph nodes, and activate naive T cells.

| Subset | Features |
| --- | --- |
| Conventional DC type 1 (cDC1) | Specialized in **cross-presentation** on MHC class I to CD8⁺ T cells; important for antiviral and antitumor immunity |
| Conventional DC type 2 (cDC2) | Present to CD4⁺ T cells; promote helper T-cell differentiation |
| Plasmacytoid DC (pDC) | Produce large amounts of type I interferon in response to viral nucleic acids (TLR7/TLR9) |
| Monocyte-derived DC | Arise in inflammation from monocytes |
| Langerhans cells | Epidermal antigen-presenting cells |

**Maturation and activation** are triggered by PAMPs and DAMPs. Immature DCs are efficient at antigen capture but poor T-cell stimulators. Mature DCs upregulate MHC molecules, **co-stimulatory molecules (CD80/CD86)**, and the chemokine receptor **CCR7** (directing migration to lymph nodes), and secrete polarizing cytokines (IL-12, IL-23, IL-10). Naive T-cell activation requires three signals: (1) peptide-MHC engagement of the T-cell receptor, (2) co-stimulation, and (3) cytokine polarization.

---

### Granulocytes of Allergy and Parasite Defense

#### Eosinophils

| Feature | Description |
| --- | --- |
| Abundance | About 1–6% of blood leukocytes (varies) |
| Morphology | Bilobed nucleus, large eosinophilic (red-staining) granules |
| Granule contents | Major basic protein, eosinophil cationic protein, eosinophil peroxidase, eosinophil-derived neurotoxin |
| Differentiation | Driven by IL-5 |
| Functions | Defense against helminths (antibody-dependent cellular cytotoxicity via IgE and FcεR), modulation of allergic inflammation |
| Disease associations | Asthma, atopic disease, eosinophilic esophagitis, parasitic infection |

#### Basophils

| Feature | Description |
| --- | --- |
| Abundance | Less than about 1% of blood leukocytes |
| Morphology | Bilobed or irregular nucleus obscured by large basophilic (blue-purple) granules |
| Granule contents | Histamine, heparin, leukotrienes, IL-4 and IL-13 secretion |
| Key receptor | High-affinity IgE receptor **FcεRI** |
| Functions | Allergic reactions, anti-parasite immunity, promotion of Th2 responses |

#### Mast Cells

Mast cells reside in tissues (skin, mucosa, near blood vessels and nerves), where they mature from progenitors that left the bone marrow.

| Feature | Description |
| --- | --- |
| Granule contents | Preformed histamine, heparin, proteases (tryptase, chymase), TNF-α |
| Newly synthesized mediators | Prostaglandin D₂, leukotrienes (LTC₄), cytokines |
| Activation | Cross-linking of IgE bound to FcεRI by allergen; complement fragments (C3a, C5a); neuropeptides; some drugs |
| Functions | Allergic (type I hypersensitivity) responses, vasodilation and increased vascular permeability, recruitment of other immune cells, host defense against parasites and bacteria, wound healing |

**Anaphylaxis** is a systemic, life-threatening mast cell and basophil degranulation event, characterized by hypotension, bronchoconstriction, and urticaria, and treated with intramuscular epinephrine.

**Example: IgE-mediated degranulation sequence**

1. Prior exposure leads to B-cell production of allergen-specific IgE, which binds FcεRI on mast cells (sensitization).
2. Re-exposure: allergen cross-links adjacent IgE-FcεRI complexes.
3. Intracellular signaling (Syk, calcium influx) triggers degranulation.
4. Histamine released acts on H1 receptors, causing vasodilation, increased permeability, smooth muscle contraction, itching, and mucus secretion.

---

### Natural Killer (NK) Cells

NK cells are cytotoxic innate lymphocytes. They comprise roughly 5–15% of circulating lymphocytes. They kill virus-infected and transformed cells without antigen-specific receptors and secrete IFN-γ.

**Missing-self recognition.** NK cells integrate signals from **activating** and **inhibitory** receptors.

| Receptor type | Examples | Ligands |
| --- | --- | --- |
| Inhibitory | KIRs (killer-cell immunoglobulin-like receptors), CD94/NKG2A | MHC class I molecules (HLA-A, -B, -C, HLA-E) |
| Activating | NKG2D, NKp30, NKp44, NKp46, CD16 (FcγRIII) | Stress-induced ligands (MICA/MICB, ULBPs), viral proteins, IgG-coated cells |

Healthy cells express MHC class I, delivering inhibitory signals that prevent killing. Virus infection or tumor transformation can downregulate MHC class I ("missing self") and/or upregulate stress ligands ("induced self"), tipping the balance toward activation.

**Cytotoxic mechanisms**

- **Perforin and granzymes:** perforin forms pores in the target membrane, and granzymes enter and activate caspases, inducing apoptosis.
- **Death receptor ligands:** FasL and TRAIL engage death receptors on targets.
- **Antibody-dependent cellular cytotoxicity (ADCC):** CD16 binds the Fc region of IgG on antibody-coated targets.
- **Cytokines:** IFN-γ and TNF-α activate macrophages and shape adaptive responses.

**Regulation.** IL-12 and IL-18 (from macrophages and DCs) activate NK cells, and IL-15 supports their development and survival. Type I interferons enhance cytotoxicity.

```mermaid
flowchart TD
    A["NK cell meets target cell"] --> B{"Balance of signals"}
    B -- "MHC I present, inhibitory signal dominates" --> C["No killing"]
    B -- "MHC I reduced and activating ligands up" --> D["Activation"]
    D --> E["Granule polarization to synapse"]
    E --> F["Perforin pores and granzymes enter target"]
    F --> G["Caspase activation, apoptosis of target"]
    D --> H["IFN-gamma and TNF-alpha secretion"]
```

---

### Innate Lymphoid Cells (ILCs)

ILCs lack antigen-specific receptors (no T-cell receptor or B-cell receptor) and respond to cytokines and tissue signals. They are enriched at mucosal and barrier tissues and mirror the functions of helper T-cell subsets.

| Group | Transcription factor | Key cytokines produced | Role |
| --- | --- | --- | --- |
| ILC1 | T-bet | IFN-γ, TNF-α | Defense against intracellular pathogens |
| ILC2 | GATA3 | IL-5, IL-13, amphiregulin | Defense against helminths, allergy, tissue repair |
| ILC3 | RORγt | IL-17, IL-22 | Mucosal defense, lymphoid tissue formation, epithelial barrier maintenance |

NK cells are generally classified with the cytotoxic ILC lineage, and lymphoid tissue inducer (LTi) cells belong to the ILC3 group.

---

### Other Innate-like Lymphocytes

| Cell type | Features |
| --- | --- |
| γδ T cells | Express a T-cell receptor with limited diversity, enriched in epithelia, respond rapidly to stress ligands and microbial metabolites |
| NKT cells | Recognize lipid antigens presented by CD1d, rapidly secrete cytokines |
| MAIT cells | Recognize microbial riboflavin metabolites presented by MR1 |

---

### Soluble Partners of Innate Cells

Innate cells work together with humoral components:

- **Complement system** provides opsonization (C3b), chemotaxis (C3a, C5a), and lysis (membrane attack complex C5b-9).
- **Cytokines** (TNF-α, IL-1β, IL-6, type I interferons, IL-12) coordinate inflammation, fever, and the acute-phase response.
- **Chemokines** guide leukocyte trafficking.
- **Acute-phase proteins** (C-reactive protein, serum amyloid A) are produced by the liver in response to IL-6 and act as opsonins.

---

### Cells at Work: The Inflammatory Response

**Acute inflammation** is the coordinated innate response to infection or injury. Its classic signs are redness (*rubor*), heat (*calor*), swelling (*tumor*), pain (*dolor*), and loss of function (*functio laesa*).

**Sequence of events**

1. **Sensing:** tissue macrophages and mast cells detect PAMPs and DAMPs.
2. **Mediator release:** histamine, prostaglandins, TNF-α, IL-1β, and chemokines are released.
3. **Vascular changes:** vasodilation and increased permeability allow plasma proteins (complement, antibodies) to enter tissue.
4. **Neutrophil recruitment:** extravasation and chemotaxis to the site.
5. **Pathogen clearance:** phagocytosis and killing.
6. **Monocyte recruitment and macrophage activity:** debris clearance and transition to repair.
7. **Resolution:** pro-resolving mediators (lipoxins, resolvins), apoptosis and efferocytosis of neutrophils, and tissue repair. Failure to resolve leads to chronic inflammation.

**Systemic effects.** IL-1, IL-6, and TNF-α act on the hypothalamus (via prostaglandin E₂) to induce **fever**, and on the liver to induce acute-phase proteins. Fever can enhance some immune functions and limit growth of some pathogens, though it is not always beneficial.

---

### Comparative Summary of Innate Immune Cells

| Cell | Origin | Typical location | Key receptors | Primary roles |
| --- | --- | --- | --- | --- |
| Neutrophil | Myeloid | Blood, recruited to tissue | PRRs, FcγR, CR3 | Phagocytosis, NETs, respiratory burst |
| Monocyte | Myeloid | Blood | CCR2, CD14, TLRs | Precursor, inflammation, patrol |
| Macrophage | Myeloid (embryonic or monocyte) | Tissues | PRRs, FcR, scavenger receptors | Phagocytosis, cytokines, repair, antigen presentation |
| Dendritic cell | Myeloid (and lymphoid-derived pDC) | Tissues, lymphoid organs | PRRs, MHC, CCR7 | Antigen presentation, T-cell activation |
| Eosinophil | Myeloid | Blood, mucosa | FcεRI, IL-5R | Anti-helminth, allergy |
| Basophil | Myeloid | Blood | FcεRI | Allergy, Th2 promotion |
| Mast cell | Myeloid | Tissue | FcεRI, C3aR, C5aR | Allergy, vascular permeability, defense |
| NK cell | Lymphoid | Blood, tissues | KIRs, NKG2D, CD16 | Cytotoxicity, IFN-γ |
| ILC1/2/3 | Lymphoid | Mucosa, barrier tissues | Cytokine receptors | Cytokine-driven tissue immunity |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img" aria-label="Relative abundance of circulating leukocytes">
<rect x="0" y="0" width="640" height="330" fill="#ffffff"/>
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Typical Adult Blood Leukocyte Proportions (svg_diagram)</text>
<text x="320" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Approximate midpoints of commonly cited ranges; actual values vary</text>
<line x1="150" y1="65" x2="150" y2="280" stroke="#555555" stroke-width="1"/>

<text x="140" y="95" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#000000`">Neutrophils</text>

<rect x="150" y="80" width="330" height="22" fill="`#90caf9`" stroke="`#555555`"/>

<text x="488" y="96" font-family="Arial, sans-serif" font-size="11" fill="`#000000`">~55-60%</text>

<text x="140" y="130" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#000000`">Lymphocytes</text>

<rect x="150" y="115" width="180" height="22" fill="`#a5d6a7`" stroke="`#555555`"/>

<text x="338" y="131" font-family="Arial, sans-serif" font-size="11" fill="`#000000`">~30%</text>

<text x="140" y="165" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#000000`">Monocytes</text>

<rect x="150" y="150" width="48" height="22" fill="`#fff59d`" stroke="`#555555`"/>

<text x="206" y="166" font-family="Arial, sans-serif" font-size="11" fill="`#000000`">~5-8%</text>

<text x="140" y="200" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#000000`">Eosinophils</text>

<rect x="150" y="185" width="18" height="22" fill="`#ffcc80`" stroke="`#555555`"/>

<text x="176" y="201" font-family="Arial, sans-serif" font-size="11" fill="`#000000`">~2-3%</text>

<text x="140" y="235" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="`#000000`">Basophils</text>

<rect x="150" y="220" width="6" height="22" fill="`#ce93d8`" stroke="`#555555`"/>

<text x="164" y="236" font-family="Arial, sans-serif" font-size="11" fill="`#000000`"><1%</text>

<text x="320" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="`#000000`">Mnemonic (descending abundance): Never Let Monkeys Eat Bananas</text>

</svg>

---

### Trained Immunity

**Trained immunity** is the long-term functional reprogramming of innate cells (and their bone marrow progenitors) after a primary stimulus, leading to altered, often enhanced, responses to subsequent challenges. It is mediated by epigenetic changes (histone modifications such as H3K4me3 and H3K27ac) and metabolic rewiring (increased glycolysis, glutamine metabolism, and cholesterol synthesis). Stimuli include BCG vaccine and β-glucan. It is distinct from adaptive memory because it does not involve antigen-specific receptor rearrangement. Its clinical significance, durability, and role in non-specific vaccine effects are active research areas, and findings vary by study [Inference: some claims about the durability and clinical benefit in humans remain under investigation].

---

### Evasion and Dysfunction

| Mechanism | Example |
| --- | --- |
| Avoiding phagocytosis | Polysaccharide capsules (*Streptococcus pneumoniae*, *Haemophilus influenzae*), protein A binding IgG Fc (*S. aureus*) |
| Surviving inside phagocytes | *Mycobacterium tuberculosis* blocks phagosome-lysosome fusion; *Listeria* escapes the phagosome |
| Killing phagocytes | Leukocidins (*S. aureus* Panton-Valentine leukocidin), streptolysins |
| Inhibiting complement | Binding of host complement regulators by pathogens |
| Reducing NK recognition | Viral proteins that downregulate MHC class I (and decoy ligands), as in cytomegalovirus |
| Inhibiting inflammasomes | Viral and bacterial effector proteins |

| Immunodeficiency | Defect | Consequence |
| --- | --- | --- |
| Chronic granulomatous disease | NADPH oxidase | Recurrent catalase-positive infections |
| Leukocyte adhesion deficiency type 1 | Integrin β2 (CD18) | Impaired neutrophil extravasation, recurrent infections, delayed umbilical cord separation |
| Chediak-Higashi syndrome | LYST gene, defective lysosomal trafficking | Giant granules, partial albinism, recurrent infections |
| Severe congenital neutropenia | Mutations such as *ELANE* | Very low neutrophil counts and severe bacterial infections |
| Complement and NK-cell deficiencies | Various | Increased susceptibility (for example, herpesvirus infections with NK deficiency) |

---

### Worked Example: Wound Infection

**Example**

A splinter introduces *Staphylococcus aureus* into the skin.

1. Resident macrophages and mast cells detect bacterial lipoproteins and peptidoglycan through TLR2 and NOD2, releasing TNF-α, IL-1β, histamine, and chemokines.
2. Vasodilation and permeability increase; the area becomes red, warm, and swollen.
3. Neutrophils roll, adhere, and migrate along the IL-8 gradient, arriving within hours. They phagocytose opsonized bacteria and kill them via NADPH oxidase, MPO, and granule proteins. Dead neutrophils and tissue debris accumulate as **pus**.
4. Monocytes arrive and differentiate into macrophages, which clear remaining bacteria and neutrophil remnants.
5. Dendritic cells carry bacterial antigen to the draining lymph node, initiating adaptive T-cell and B-cell responses. The lymph node may enlarge and become tender.
6. IL-1, IL-6, and TNF-α may cause fever and acute-phase protein production.
7. Resolution: pro-resolving mediators, efferocytosis, and macrophage-driven tissue repair restore tissue integrity.

**Conclusion**

Innate immune cells form an integrated, rapid-response network. Granulocytes and phagocytes eliminate invaders, dendritic cells and macrophages translate innate recognition into adaptive immunity, and NK cells and ILCs provide cytotoxic and cytokine-based protection at tissues. Defects in any component produce characteristic susceptibility patterns, which illustrates each cell's specific contribution.

---

### Common Misconceptions

- **"Innate immunity has no memory."** Innate cells can exhibit trained immunity, although it is not antigen-specific like adaptive memory.
- **"Neutrophils are only short-lived killers."** They also secrete cytokines, form NETs, and can influence adaptive immunity and tissue repair.
- **"Macrophages are all the same."** They are heterogeneous by tissue origin and functional state, and the M1/M2 labels are a simplification.
- **"NK cells are T cells."** NK cells are lymphoid-lineage innate cells that lack T-cell receptors and do not require antigen-specific recognition.
- **"Inflammation is always harmful."** Acute inflammation is essential for defense and repair, and pathology arises when it is excessive, misdirected, or unresolved.

---

**Related Topics**

- Pattern recognition receptors and Toll-like receptor signaling pathways
- The complement system
- Inflammation, fever, and the acute-phase response
- Antigen processing and presentation (MHC class I and II)
- Cytokines and chemokines
- Hypersensitivity reactions (types I–IV)
- Natural killer cell biology and cancer immunotherapy
- Trained immunity and non-specific effects of vaccines
- Innate immune evasion by pathogens
- Primary immunodeficiencies of innate immunity
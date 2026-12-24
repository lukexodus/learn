## Lymphocytes and Lymphoid Organs


### Overview

**Lymphocytes** are the white blood cells that mediate adaptive immunity and part of innate immunity. They recognize antigens through clonally distributed receptors, proliferate when activated, and form long-lived memory populations. **Lymphoid organs** are the specialized tissues where lymphocytes develop (primary lymphoid organs) and where they encounter antigen and are activated (secondary lymphoid organs). Together they form an anatomical and cellular network that surveys the body, initiates immune responses, and maintains tolerance.

**Key Points**

- The three main lymphocyte classes are **B cells**, **T cells**, and **natural killer (NK) cells**, with **innate lymphoid cells (ILCs)** and innate-like lymphocytes as additional groups.
- **Primary (central) lymphoid organs**, the **bone marrow** and **thymus**, are sites of lymphocyte generation, antigen receptor assembly, and selection.
- **Secondary (peripheral) lymphoid organs** (lymph nodes, spleen, mucosa-associated lymphoid tissue) filter lymph or blood and concentrate antigen, antigen-presenting cells, and lymphocytes for activation.
- Antigen receptor diversity arises from **V(D)J recombination**, mediated by **RAG1/RAG2**, and is refined by positive and negative selection, which establishes **central tolerance**.
- Lymphocytes continuously **recirculate** between blood, lymphoid tissue, and lymph, directed by adhesion molecules, chemokines, and sphingosine-1-phosphate gradients.
- Defects in lymphocyte development or function cause immunodeficiency, and dysregulation causes autoimmunity and lymphoproliferative disease and malignancy.
- Numerical values (cell counts, frequencies, timings) are typical reference points that vary with age, individual, tissue, and method.

---

### Overview of Lymphocyte Lineages

All lymphocytes arise from hematopoietic stem cells (HSCs) in the bone marrow via the **common lymphoid progenitor (CLP)**.

```mermaid
flowchart TD
    A["Hematopoietic stem cell (bone marrow)"] --> B["Common lymphoid progenitor"]
    B --> C["B cell lineage: develops in bone marrow"]
    B --> D["T cell progenitor: migrates to thymus"]
    B --> E["NK cell and ILC precursors"]
    C --> C1["Naive mature B cell: circulates to secondary lymphoid organs"]
    D --> D1["Thymocyte: positive and negative selection"]
    D1 --> D2["Naive CD4+ T cell"]
    D1 --> D3["Naive CD8+ T cell"]
    D1 --> D4["Regulatory T cell, gamma-delta T cell, NKT, MAIT"]
    E --> E1["NK cell, ILC1, ILC2, ILC3"]
    C1 --> F["Antigen encounter in lymph node, spleen, or MALT"]
    D2 --> F
    D3 --> F
    F --> G["Effector cells: plasma cells, Th subsets, cytotoxic T cells"]
    F --> H["Memory B and T cells"]
```

| Lymphocyte class | Antigen receptor | Recognition | Principal functions |
| --- | --- | --- | --- |
| **B cell** | B-cell receptor (membrane immunoglobulin) | Native antigen (proteins, polysaccharides, lipids, nucleic acids) | Antibody production, antigen presentation, cytokine secretion |
| **αβ T cell** | T-cell receptor (TCR) α/β | Peptide presented on **MHC** molecules | Help (CD4⁺), cytotoxicity (CD8⁺), regulation |
| **γδ T cell** | TCR γ/δ | Non-peptide ligands, stress molecules, phosphoantigens; often MHC-independent | Rapid epithelial and tissue responses |
| **NK cell** | Germline-encoded activating and inhibitory receptors | Missing-self and induced-self | Cytotoxicity and IFN-γ production |
| **ILCs (ILC1, ILC2, ILC3)** | None (cytokine-responsive) | Cytokines and tissue signals | Tissue immunity mirroring helper T-cell programs |
| **NKT and MAIT cells** | Semi-invariant TCR | Lipids on CD1d (NKT); microbial vitamin B metabolites on MR1 (MAIT) | Innate-like rapid responses |

Lymphocytes make up roughly 20–40% of circulating white blood cells in adults (T cells are about 60–80% of blood lymphocytes, B cells about 5–15%, and NK cells about 5–15%). Ranges vary with age (children have higher lymphocyte proportions) and laboratory.

**Morphology.** Small resting lymphocytes are about 7–10 µm, with a round, dense nucleus and scant cytoplasm. Activated lymphocytes enlarge (lymphoblasts). Large granular lymphocytes are mostly NK cells and some cytotoxic T cells. Plasma cells (terminally differentiated B cells) have abundant rough endoplasmic reticulum and an eccentric nucleus ("clock-face" chromatin).

---

### Generation of Antigen Receptor Diversity

#### V(D)J Recombination

Antigen receptor genes (immunoglobulin heavy and light chains, TCR α, β, γ, δ) are assembled in developing lymphocytes by somatic rearrangement of variable (V), diversity (D, in heavy chain, TCR β, and TCR δ), and joining (J) gene segments.

**Mechanism**

1. **RAG1/RAG2** recombinase recognizes **recombination signal sequences (RSSs)** flanking gene segments (heptamer and nonamer sequences separated by a 12- or 23-bp spacer, following the "12/23 rule").
2. RAG introduces double-strand breaks, forming hairpin-sealed coding ends.
3. **Artemis** (with DNA-PKcs) opens hairpins, **TdT (terminal deoxynucleotidyl transferase)** adds non-templated (N) nucleotides, and the non-homologous end-joining machinery (Ku70/Ku80, XRCC4, DNA ligase IV) joins the ends.

**Sources of diversity**

| Source | Contribution |
| --- | --- |
| Combinatorial joining of V, D, and J segments | Many different variable-region combinations |
| Junctional diversity (N-nucleotide addition by TdT, P-nucleotides, exonuclease trimming) | Large diversity at the CDR3 region, the main antigen-contact loop |
| Heavy and light (or α and β) chain pairing | Multiplicative combinatorial effect |
| Somatic hypermutation (B cells only) | Point mutations in variable regions after antigen activation, enabling affinity maturation |

The theoretical repertoire of receptors is enormous (commonly cited as exceeding 10¹¹ to 10¹⁵ possible specificities for TCRs and BCRs combined), and the expressed repertoire in an individual is a much smaller subset. Estimates vary with method [Inference: exact figures depend on assumptions].

**Allelic exclusion.** Each B cell expresses a single heavy-chain allele and a single light chain (κ or λ), and each T cell has one functional TCRβ allele, ensuring one specificity per cell (with notable exceptions, such as some dual TCRα expression).

**Clinical correlates.** Mutations in *RAG1*, *RAG2*, *DCLRE1C* (Artemis), and other recombination genes cause **severe combined immunodeficiency (SCID)** with absent T and B cells. Hypomorphic *RAG* variants cause Omenn syndrome (oligoclonal T cells, erythroderma, eosinophilia).

---

### Primary Lymphoid Organs

#### Bone Marrow

The bone marrow is the site of **hematopoiesis**, **B-cell development**, and housing of long-lived plasma cells and some memory T cells.

**Structure.** Hematopoietic cells reside in extravascular spaces between venous sinusoids, supported by stromal cells (reticular cells, osteoblasts, endothelial cells) that secrete essential factors, such as **CXCL12**, **SCF**, **IL-7**, and **FLT3 ligand**.

**B-cell development in the bone marrow**

```mermaid
flowchart LR
    A["Common lymphoid progenitor"] --> B["Pro-B cell: D-J then V-DJ heavy chain rearrangement"]
    B --> C["Pre-B cell: pre-BCR (mu heavy chain + surrogate light chain) checkpoint"]
    C --> D["Light chain V-J rearrangement (kappa then lambda)"]
    D --> E["Immature B cell: surface IgM; negative selection"]
    E --> F["Transitional B cell: leaves marrow for spleen"]
    F --> G["Mature naive B cell: IgM and IgD"]
```

| Stage | Key events | Key factors |
| --- | --- | --- |
| Pro-B | Heavy-chain D-J then V-DJ rearrangement; RAG expression | EBF1, PAX5, E2A, IL-7 |
| Pre-B | Pre-BCR signaling checks productive heavy chain (first checkpoint); allelic exclusion; proliferation | Igα/Igβ (CD79a/b), BTK |
| Immature B | Light-chain rearrangement; surface IgM; test for self-reactivity (second checkpoint) | Negative selection |
| Transitional and mature | Migration to periphery; IgD co-expression; follicular or marginal zone fates | BAFF, BAFF-R |

**Central tolerance in B cells.** Immature B cells that strongly bind self antigen in the marrow undergo **receptor editing** (further light-chain rearrangement), **clonal deletion** (apoptosis), or **anergy**. This reduces the autoreactive repertoire but does not remove all autoreactive clones.

**Clinical correlate.** Mutations in *BTK* cause **X-linked agammaglobulinemia** (Bruton's), with a block at the pre-B stage, very low mature B cells, and absent immunoglobulins, leading to recurrent bacterial infections beginning after maternal IgG wanes.

#### Thymus

The thymus is a bilobed organ in the anterior mediastinum where T-cell progenitors mature. It is largest relative to body size in infancy and involutes progressively after puberty, with fat replacing functional tissue (T-cell output continues at a lower level through peripheral expansion and residual thymopoiesis).

**Structure**

| Region | Cells | Function |
| --- | --- | --- |
| **Subcapsular zone and outer cortex** | Cortical thymic epithelial cells (cTECs), thymocytes (double negative then double positive), macrophages | Entry of progenitors, TCR rearrangement, **positive selection** |
| **Inner cortex** | Densely packed double-positive (CD4⁺CD8⁺) thymocytes | Positive selection, cell death of non-selected cells |
| **Corticomedullary junction** | Dendritic cells | Negative selection |
| **Medulla** | Medullary TECs (mTECs), dendritic cells, macrophages, mature single-positive thymocytes, **Hassall's corpuscles** | **Negative selection**, regulatory T-cell generation, exit |

**T-cell development stages**

```mermaid
flowchart TD
    A["Bone marrow progenitor enters thymus"] --> B["Double negative (CD4- CD8-): DN1 to DN4, TCR beta rearrangement"]
    B --> C["Pre-TCR checkpoint (beta-selection): pre-T-alpha + TCR beta + CD3"]
    C --> D["Double positive (CD4+ CD8+): TCR alpha rearrangement"]
    D --> E{"TCR recognizes self peptide-MHC on cortical epithelium?"}
    E -- "No (about 90%+)" --> F["Death by neglect"]
    E -- "Yes, weak or moderate (positive selection)" --> G["Commitment to CD4+ (MHC II) or CD8+ (MHC I)"]
    G --> H{"Medulla: strong reactivity to self antigen?"}
    H -- "Yes (negative selection)" --> I["Clonal deletion or Treg diversion"]
    H -- "No" --> J["Mature naive single-positive T cell exits thymus"]
```

**Key concepts**

- **Beta-selection:** a productive TCRβ chain pairs with the pre-Tα chain; signaling drives proliferation, allelic exclusion, and progression to the double-positive stage.
- **Positive selection:** double-positive thymocytes whose TCRs bind self peptide-MHC with sufficient (low-to-moderate) affinity receive survival signals. MHC class I recognition leads to CD8⁺ commitment, and MHC class II recognition leads to CD4⁺ commitment. Thymocytes that fail to bind die by "neglect." The large majority of thymocytes (often cited as about 95% or more) do not complete maturation [Inference: precise percentages vary by estimate].
- **Negative selection:** thymocytes with high-affinity TCR for self peptide-MHC are deleted by apoptosis (or diverted to regulatory T-cell fate). Medullary thymic epithelial cells express a wide array of tissue-restricted antigens, driven by **AIRE (autoimmune regulator)**, enabling self-reactive T-cell deletion for many peripheral tissue antigens.
- **Regulatory T cells (Tregs):** some self-reactive thymocytes become **Foxp3⁺ CD4⁺ Tregs**, which maintain peripheral tolerance.

**Clinical correlates**

| Condition | Defect | Features |
| --- | --- | --- |
| **DiGeorge (22q11.2 deletion) syndrome** | Abnormal development of the third and fourth pharyngeal pouches; thymic hypoplasia | Low T cells, hypocalcemia (parathyroid), cardiac defects, facial anomalies |
| **Complete SCID** | Mutations (for example, *IL2RG*, *ADA*, *RAG1/2*) | Absent T cells, severe infections in infancy |
| **APECED (APS-1)** | *AIRE* mutation | Defective negative selection, multi-organ autoimmunity with chronic mucocutaneous candidiasis |
| **IPEX** | *FOXP3* mutation | Absent Tregs, severe autoimmunity (enteropathy, diabetes, eczema) |
| **Thymoma** | Neoplasm of thymic epithelium | Associated with myasthenia gravis and some autoimmune syndromes |

---

### Secondary Lymphoid Organs

Secondary lymphoid organs are strategically placed to capture antigen from tissues (lymph nodes), blood (spleen), and mucosal surfaces (MALT). Common features are organized **T-cell zones** and **B-cell follicles**, antigen-presenting cells (dendritic cells, macrophages), **high endothelial venules (HEVs)** for lymphocyte entry (except in the spleen), and stromal reticular networks.

#### Lymph Nodes

Lymph nodes are bean-shaped organs located along lymphatic vessels (cervical, axillary, inguinal, mesenteric, and others) that filter lymph and initiate responses to tissue-derived antigens.

**Anatomy**

```mermaid
flowchart TD
    A["Afferent lymphatics (multiple)"] --> B["Subcapsular sinus"]
    B --> C["Cortex: B-cell follicles (primary and secondary with germinal centers)"]
    B --> D["Paracortex: T-cell zone with dendritic cells and HEVs"]
    C --> E["Medulla: medullary cords (plasma cells, macrophages) and sinuses"]
    D --> E
    E --> F["Efferent lymphatic (single) at the hilum"]
    G["Blood: arteriole and HEV at the hilum/paracortex"] --> D
    F --> H["Thoracic duct or right lymphatic duct, then venous blood"]
```

| Region | Cells and features | Function |
| --- | --- | --- |
| **Capsule and subcapsular sinus** | Afferent lymph enters; sinus macrophages capture antigen | Antigen filtration and display |
| **Cortex (outer)** | **B-cell follicles**; follicular dendritic cells (FDCs); **primary follicles** (naive B cells) and **secondary follicles** (with germinal centers) | B-cell activation, germinal center reactions |
| **Paracortex** | **T-cell zone**, interdigitating dendritic cells, **high endothelial venules (HEVs)**, fibroblastic reticular cells | T-cell priming, entry site for naive lymphocytes |
| **Medulla** | Medullary cords (plasma cells, macrophages), medullary sinuses | Antibody secretion, final lymph filtration |
| **Efferent lymphatic** | Single vessel at the hilum | Exit of lymph, lymphocytes, and antibody |

**Lymph flow.** Afferent lymphatics → subcapsular sinus → cortical and paracortical sinuses → medullary sinuses → efferent lymphatic. Because many afferent vessels converge on one efferent vessel, flow slows through the node, improving antigen capture.

**Lymphocyte entry and organization**

- Naive T cells and B cells enter the node mainly across **HEVs**, using **L-selectin (CD62L)** and **CCR7**, with **integrin LFA-1** engagement of ICAM-1.
- **Chemokines** organize zones: **CCL19 and CCL21** attract CCR7⁺ T cells and dendritic cells to the T zone; **CXCL13** (from FDCs) attracts CXCR5⁺ B cells to follicles.
- Dendritic cells carry antigen from peripheral tissues through afferent lymph (guided by CCR7 and CCL21) and present peptide-MHC to T cells in the paracortex.

**Clinical significance.** Reactive lymphadenopathy (enlarged, tender nodes) occurs with infection as follicles and paracortex expand. Hard, fixed, or painless nodes raise concern for malignancy. Sentinel lymph node biopsy is used to stage cancers because tumor cells often spread through lymphatics to the first draining node. Lymphoma, a neoplasm of lymphocytes, commonly presents as lymphadenopathy.

#### Germinal Centers

When a B cell encounters antigen and receives cognate help from a **T follicular helper (Tfh) cell**, it can seed a **germinal center (GC)** within a follicle.

**Zones**

| Zone | Cell activity |
| --- | --- |
| **Dark zone** | Centroblasts proliferate rapidly and undergo **somatic hypermutation (SHM)** via **AID (activation-induced cytidine deaminase)** |
| **Light zone** | Centrocytes test their mutated BCRs against antigen displayed on **FDCs**, and compete for Tfh help. Higher-affinity clones are selected |

**Outputs.** Selected B cells differentiate into **memory B cells** or **long-lived plasma cells** (which migrate to the bone marrow). **Class-switch recombination (CSR)** (also AID-dependent) changes the heavy-chain constant region from IgM and IgD to IgG, IgA, or IgE, guided by cytokines (for example, IL-4 for IgE, IFN-γ for IgG subclasses, TGF-β for IgA). **CD40-CD40L** interaction is essential for GC formation and CSR.

**Clinical correlates.** Defects in **CD40L** (*CD40LG*) cause **X-linked hyper-IgM syndrome**, with high IgM, low IgG, IgA, and IgE, and susceptibility to opportunistic infections. AID deficiency causes an autosomal hyper-IgM syndrome. Germinal-center-derived B cells are the origin of many B-cell lymphomas (for example, follicular lymphoma with t(14;18) and BCL2 overexpression; Burkitt lymphoma with t(8;14) and MYC).

#### Spleen

The spleen filters **blood** and is the largest secondary lymphoid organ. It lies in the left upper abdomen.

| Compartment | Structure | Function |
| --- | --- | --- |
| **White pulp** | Lymphoid tissue around central arterioles: **periarteriolar lymphoid sheath (PALS)** (T-cell zone), follicles (B cells), marginal zone | Adaptive immune responses to blood-borne antigens |
| **Marginal zone** | Specialized B cells (marginal zone B cells), macrophages, DCs | Rapid response to encapsulated bacteria and T-independent antigens |
| **Red pulp** | Splenic cords (of Billroth) and venous sinusoids; macrophages | Removal of aged or damaged red blood cells, iron recycling, platelet storage, filtration of opsonized bacteria |

**Features.** The spleen has no afferent lymphatics and no HEVs. Blood enters through the splenic artery, branches to central arterioles, and lymphocytes access the white pulp through marginal zone sinuses.

**Clinical correlates**

- **Asplenia and hyposplenism** (splenectomy, sickle cell disease) increase susceptibility to **overwhelming post-splenectomy infection (OPSI)** from encapsulated bacteria (*Streptococcus pneumoniae*, *Haemophilus influenzae* type b, *Neisseria meningitidis*). Vaccination against these organisms (and, per guidelines, prophylaxis in some cases) is recommended.
- **Howell-Jolly bodies** (nuclear remnants) in red cells on a peripheral smear indicate reduced splenic function.
- Splenomegaly occurs with portal hypertension, infection (mononucleosis, malaria), hematologic malignancy, and hemolytic anemia.

#### Mucosa-Associated Lymphoid Tissue (MALT)

MALT protects the mucosal surfaces (the largest surface area exposed to the environment) and contains a large fraction of the body's lymphocytes and plasma cells.

| Component | Location | Notes |
| --- | --- | --- |
| **Gut-associated lymphoid tissue (GALT)** | **Peyer's patches** (small intestine, especially ileum), isolated lymphoid follicles, appendix, mesenteric lymph nodes | **M cells** in the follicle-associated epithelium transcytose luminal antigens to underlying dendritic cells and lymphocytes |
| **Nasopharynx-associated lymphoid tissue (NALT) and Waldeyer's ring** | Adenoids, palatine and lingual tonsils | Sample inhaled and ingested antigens |
| **Bronchus-associated lymphoid tissue (BALT)** | Lung | More prominent in children and inflammation |
| **Skin-associated lymphoid tissue (SALT)** | Skin | Langerhans cells, dermal DCs, resident T cells |
| **Others** | Conjunctiva, genitourinary tract, salivary glands, mammary glands | Local mucosal immunity |

**Mucosal immune features**

- Dominant antibody class is **secretory IgA (sIgA)**, produced by plasma cells in the lamina propria and transported across epithelium by the **polymeric immunoglobulin receptor (pIgR)**.
- **Intraepithelial lymphocytes (IELs)**, many of which are CD8⁺ or γδ T cells, provide rapid responses at the epithelial barrier.
- **Tolerance to harmless antigens and commensals** relies on regulatory T cells, tolerogenic dendritic cells, and IgA.
- **Homing:** gut-primed lymphocytes express **integrin α4β7** and **CCR9**, targeting **MAdCAM-1** and **CCL25** in intestinal tissue, so lymphocytes activated in gut tissue return to gut. The anti-α4β7 antibody **vedolizumab** exploits this in inflammatory bowel disease.

**Common mucosal immune concept.** Lymphocytes activated at one mucosal site can disseminate to other mucosal sites, which partly underlies the rationale for mucosal vaccination.

---

### Comparison of Lymphoid Organs

| Organ | Type | Antigen source | Key cell zones | Main output |
| --- | --- | --- | --- | --- |
| Bone marrow | Primary | None (development) | Stromal niches | B cells, all blood lineages; houses plasma cells |
| Thymus | Primary | Self antigens (selection) | Cortex, medulla | Naive CD4⁺, CD8⁺ T cells, Tregs |
| Lymph node | Secondary | Lymph (tissue antigens) | Follicles, paracortex, medulla | Effector and memory cells, plasma cells |
| Spleen | Secondary | Blood | White pulp (PALS, follicles, marginal zone), red pulp | Response to blood-borne antigens; RBC clearance |
| MALT | Secondary | Mucosal lumen | Follicles, interfollicular T zones | IgA responses, mucosal memory |

---

### Lymphocyte Trafficking and Recirculation

Naive lymphocytes continuously patrol secondary lymphoid organs in search of cognate antigen. The lymphocyte cycle is:

```mermaid
flowchart LR
    A["Blood"] --> B["Cross HEV into lymph node (L-selectin, CCR7, LFA-1)"]
    B --> C["Scan dendritic cells in T zone / follicle"]
    C --> D{"Cognate antigen found?"}
    D -- "No" --> E["Exit via efferent lymph (S1P gradient, S1PR1)"]
    E --> F["Thoracic duct to subclavian vein to blood"]
    F --> A
    D -- "Yes" --> G["Retention, activation, proliferation, differentiation"]
    G --> H["Effector cells exit and home to inflamed tissue; memory cells recirculate"]
```

| Step | Molecules | Notes |
| --- | --- | --- |
| Tethering and rolling on HEV | **L-selectin (CD62L)** binding sialylated, sulfated ligands (peripheral node addressin, PNAd, including CD34, GlyCAM-1) | Entry to lymph nodes |
| Chemokine activation | **CCL21** (on HEV) acting on **CCR7** | Triggers integrin activation |
| Firm adhesion | **LFA-1** binding **ICAM-1/2** | Arrest |
| Transendothelial migration | Chemokine gradients | Entry to the node parenchyma |
| Retention and egress | **S1P (sphingosine-1-phosphate)** high in lymph and blood; **S1PR1** on lymphocytes. Activation transiently downregulates S1PR1 (via CD69), retaining lymphocytes during responses | Exit after a few hours to a day if no antigen is found |

**Functional implications.** Because each lymphocyte specificity is rare (perhaps 1 in 10⁴ to 10⁶ naive cells), continuous recirculation increases the chance that a rare antigen-specific cell meets its antigen. The drug **fingolimod** (a functional S1P receptor antagonist, used in multiple sclerosis) traps lymphocytes in lymph nodes and lowers circulating lymphocyte counts.

**Effector and memory homing**

- Effector T cells downregulate L-selectin and CCR7 and upregulate **tissue-homing receptors** (for example, α4β7 and CCR9 for gut, **CLA (cutaneous lymphocyte antigen)** and CCR4/CCR10 for skin) and inflammatory chemokine receptors (CXCR3 for Th1 and CD8⁺ T cells).
- **Memory T-cell subsets:** central memory (T_CM; CCR7⁺CD62L⁺, in lymphoid organs), effector memory (T_EM; CCR7⁻, in peripheral tissues and blood), and **tissue-resident memory (T_RM)** cells (CD69⁺, often CD103⁺, remain in tissues).

---

### T Lymphocytes in Detail

**Subsets and surface markers**

| Subset | Markers | MHC restriction | Principal role |
| --- | --- | --- | --- |
| **Helper T cells (CD4⁺)** | CD3, CD4 | MHC class II | Orchestrate immune responses through cytokines and co-stimulation |
| **Cytotoxic T lymphocytes (CD8⁺)** | CD3, CD8 | MHC class I | Kill infected or transformed cells (perforin, granzymes, FasL) |
| **Regulatory T cells** | CD4, CD25 (IL-2Rα), Foxp3 | MHC II | Suppress immune responses (IL-10, TGF-β, CTLA-4, IL-2 consumption) |
| **γδ T cells** | CD3, TCR γδ | Often MHC-independent | Rapid epithelial responses and stress surveillance |

**CD4⁺ T-helper differentiation** is directed by cytokines at the time of activation.

| Subset | Driving cytokines | Master transcription factor | Signature cytokines | Main role |
| --- | --- | --- | --- | --- |
| **Th1** | IL-12, IFN-γ | T-bet | IFN-γ | Intracellular pathogens, macrophage activation |
| **Th2** | IL-4 | GATA3 | IL-4, IL-5, IL-13 | Helminths, allergy |
| **Th17** | TGF-β, IL-6, IL-23 | RORγt | IL-17, IL-22 | Extracellular bacteria and fungi, mucosal defense; autoimmunity |
| **Tfh** | IL-6, IL-21 | BCL6 | IL-21, with CXCR5 expression | Help for germinal center B cells |
| **Treg** | TGF-β, IL-2 | Foxp3 | IL-10, TGF-β | Tolerance and regulation |

**T-cell activation: three signals**

1. **Signal 1:** TCR engagement of peptide-MHC (with CD3 and CD4 or CD8 coreceptor).
2. **Signal 2:** **co-stimulation**, principally CD28 on the T cell binding **CD80/CD86** on the antigen-presenting cell. Without signal 2, T cells become anergic.
3. **Signal 3:** polarizing cytokines (for example, IL-12 for Th1).

**Immune checkpoints.** **CTLA-4** competes with CD28 for CD80/CD86 and dampens activation. **PD-1** (binding PD-L1/PD-L2) restrains effector function in tissues and tumors. Checkpoint inhibitor antibodies (anti-CTLA-4, anti-PD-1, anti-PD-L1) are used in cancer immunotherapy and can cause immune-related adverse effects.

**Cytotoxic mechanisms of CD8⁺ T cells (and NK cells)**

- **Perforin** forms pores, and **granzymes** enter the target to activate caspases.
- **Fas ligand (FasL)** engages Fas (CD95) on target cells.
- **IFN-γ and TNF-α** secretion.

**Clinical correlates.** HIV infects CD4⁺ T cells (through CD4 and the co-receptors CCR5 or CXCR4), and falling CD4⁺ counts (normal roughly 500–1500 cells/µL; values below about 200 cells/µL define advanced disease, AIDS) predispose to opportunistic infections. T-cell lymphomas and leukemias arise from T-lineage cells.

---

### B Lymphocytes in Detail

**Subsets**

| Subset | Location | Features |
| --- | --- | --- |
| **Follicular (B-2) B cells** | Follicles in lymph nodes, spleen | Majority; T-dependent responses, GC reactions, high-affinity IgG, IgA, IgE |
| **Marginal zone B cells** | Splenic marginal zone | Rapid, largely T-independent responses to polysaccharides |
| **B-1 cells** | Peritoneal and pleural cavities (mouse), with human equivalents debated | Natural antibodies, polyreactive IgM |
| **Plasma cells** | Lymph node medulla, bone marrow, mucosa | Antibody secretion (thousands of molecules per second per cell reported), often CD138⁺, lacking CD20 |
| **Memory B cells** | Recirculating | Rapid recall responses |
| **Regulatory B cells** | Various | IL-10 production (a functional designation) |

**B-cell activation**

- **T-dependent activation:** BCR binds antigen, internalizes and processes it, and presents peptide on MHC II to a cognate helper T cell. CD40-CD40L and cytokines drive proliferation, germinal center formation, class switching, SHM, and differentiation.
- **T-independent activation:** repetitive polysaccharide antigens (TI-2) cross-link many BCRs, and TLR ligands (TI-1, such as LPS) can activate B cells directly. Responses are mostly IgM, with limited memory and affinity maturation. This explains why young infants respond poorly to plain polysaccharides and why **conjugate vaccines** (polysaccharide linked to a protein carrier) recruit T-cell help.
- **B-cell co-receptor:** CD19-CD21 (CR2)-CD81 lowers the activation threshold when antigen is coated with complement fragment C3d.

**Key markers.** CD19 and CD20 (mature B cells; CD20 is the target of rituximab and other anti-CD20 antibodies used in lymphoma, rheumatoid arthritis, and other autoimmune disease), CD79a/b (signaling), surface IgM and IgD (naive), CD27 (memory in humans).

---

### NK Cells and Innate Lymphoid Cells

**NK cells** (CD56⁺CD16⁺CD3⁻) kill virus-infected and transformed cells without prior sensitization. They integrate **inhibitory** signals (KIRs, CD94/NKG2A binding MHC class I) and **activating** signals (NKG2D, natural cytotoxicity receptors, CD16 for antibody-dependent cellular cytotoxicity). Loss of MHC class I ("missing self") or induction of stress ligands tips the balance toward killing.

**ILCs** reside largely in tissues and respond to cytokines, mirroring helper T-cell subsets.

| Group | Transcription factor | Cytokines |
| --- | --- | --- |
| ILC1 (and NK cells as cytotoxic ILC) | T-bet | IFN-γ |
| ILC2 | GATA3 | IL-5, IL-13 |
| ILC3 | RORγt | IL-17, IL-22 |

---

### Tolerance Mechanisms Involving Lymphocytes and Lymphoid Organs

| Mechanism | Site | Process |
| --- | --- | --- |
| **Central tolerance (T)** | Thymus | Negative selection (AIRE-dependent tissue-restricted antigen display), Treg generation |
| **Central tolerance (B)** | Bone marrow | Receptor editing, deletion, anergy |
| **Peripheral tolerance** | Secondary lymphoid organs and tissues | Anergy (lack of co-stimulation), deletion (activation-induced cell death via Fas), suppression by Tregs, checkpoint inhibition (CTLA-4, PD-1), immune privilege (eye, testis, brain) |
| **Ignorance** | Anatomical or molecular sequestration | Self-reactive cells that never encounter their antigen |

Failure of tolerance underlies autoimmune disease. Regulatory pathways also limit responses to commensals and foods.

---

### Lymphatic System: Vessels and Drainage

Lymphatic vessels collect interstitial fluid (about 2–4 L per day in adults, with estimates varying) that escapes blood capillaries and return it to the blood, in addition to transporting antigen, antigen-presenting cells, and lymphocytes.

- **Lymphatic capillaries** have overlapping, button-like endothelial junctions, anchoring filaments, and are blind-ended.
- **Collecting vessels** have valves and smooth muscle that propel lymph.
- **Major ducts:** the **thoracic duct** drains most of the body (left side of the head, neck, and chest and everything below the diaphragm) into the left subclavian-internal jugular junction. The **right lymphatic duct** drains the right upper quadrant.
- **Intestinal lacteals** absorb dietary fats (chylomicrons).

**Clinical correlates.** **Lymphedema** results from impaired lymphatic drainage (surgery, radiation, filariasis, congenital causes). Lymphatic spread is a major route of metastasis for carcinomas.

---

### Clinical Assessment

| Test | Principle | Interpretation |
| --- | --- | --- |
| **Complete blood count with differential** | Counts lymphocytes | Lymphopenia (viral infection, HIV, immunodeficiency, corticosteroids); lymphocytosis (viral infection, pertussis, CLL) |
| **Flow cytometry (lymphocyte subsets)** | CD3, CD4, CD8, CD19/CD20, CD16/CD56 | CD4 counts in HIV; B-cell absence in agammaglobulinemia; T-cell absence in SCID |
| **Serum immunoglobulins and specific antibodies** | Quantify IgG, IgA, IgM, IgE; vaccine responses | Humoral immunodeficiency |
| **Newborn screening for SCID** | **TREC (T-cell receptor excision circle)** assay on dried blood spots | Low TRECs signal impaired T-cell production |
| **Lymphocyte proliferation assays** | Response to mitogens and antigens | T-cell function |
| **Lymph node biopsy and immunohistochemistry** | Architecture and cell phenotype | Lymphoma diagnosis, reactive hyperplasia |
| **Imaging** | Ultrasound, CT, PET | Lymphadenopathy, splenomegaly, thymic masses |
| **Bone marrow aspirate and biopsy** | Cellularity, lineage maturation | Leukemia, lymphoma staging, marrow failure |

**Example: interpreting a lymphocyte subset panel**

A 6-month-old infant has recurrent infections and a CBC with an absolute lymphocyte count of 400 cells/µL. Flow cytometry shows CD3⁺ T cells nearly absent, CD19⁺ B cells present, and NK cells absent. This T-B⁺NK⁻ pattern is characteristic of X-linked SCID from *IL2RG* mutation (common gamma chain, required for signaling through IL-2, IL-4, IL-7, IL-9, IL-15, and IL-21 receptors). Confirmation requires genetic testing, and treatment is urgent (hematopoietic stem cell transplantation or gene therapy, with infection prophylaxis). Reference values for infants are higher than for adults, so age-adjusted ranges are required.

---

### Quantitative Perspective

**Clonal expansion.** If an activated lymphocyte divides with a doubling time $t_d$, the number of cells after time $t$ is:

$$N(t) = N_0 \cdot 2^{t/t_d}$$

where $N_0$ is the initial number of cells.

**Example**

Antigen-specific CD8⁺ T cells can divide roughly every 6–8 hours during peak expansion in some infection models. The calculation below estimates expansion over 7 days with an illustrative average doubling time of 8 hours:

```python
n0 = 100            # initial antigen-specific naive cells (illustrative)
t_hours = 7 * 24    # 168 hours
doubling_time = 8   # hours (illustrative)

n_t = n0 * 2 ** (t_hours / doubling_time)
print(f"{n_t:.2e}")

precursor_frequency = 1e-5   # 1 in 100,000 naive T cells (illustrative)
total_naive_t_cells = 1e11   # approximate total naive pool size (illustrative)
print(round(precursor_frequency * total_naive_t_cells))
```

**Output**

```plaintext
2.10e+08
1000000
```

Real expansion is slower because cells do not divide continuously at the maximum rate, cell death occurs, and expansion is limited by contraction after antigen clearance. Reported expansion factors of 10⁴-fold or more for some antigen-specific CD8⁺ T-cell populations in mice are consistent with this order of magnitude [Inference: actual human expansion varies]. The numbers above are hypothetical.

---

### Illustration: Lymph Node Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 420" width="660" height="420" role="img" aria-label="Lymph node architecture">
<rect x="0" y="0" width="660" height="420" fill="#ffffff" />
<text x="330" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Lymph Node Architecture (svg_diagram)</text>
<ellipse cx="300" cy="225" rx="230" ry="155" fill="#fdf6e3" stroke="#555555" stroke-width="3" />
<text x="300" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Capsule and subcapsular sinus</text>
<ellipse cx="180" cy="160" rx="55" ry="38" fill="#90caf9" stroke="#555555" />
<text x="180" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">B-cell follicle</text>
<text x="180" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">(germinal center)</text>
<ellipse cx="300" cy="150" rx="45" ry="32" fill="#90caf9" stroke="#555555" />
<text x="300" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">B-cell follicle</text>
<ellipse cx="420" cy="160" rx="55" ry="38" fill="#90caf9" stroke="#555555" />
<text x="420" y="157" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">B-cell follicle</text>
<rect x="150" y="215" width="300" height="55" fill="#a5d6a7" stroke="#555555" />
<text x="300" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Paracortex: T-cell zone</text>
<text x="300" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">dendritic cells, HEVs</text>
<rect x="190" y="285" width="220" height="50" fill="#ffccbc" stroke="#555555" />
<text x="300" y="307" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Medulla: cords and sinuses</text>
<text x="300" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">plasma cells, macrophages</text>
<line x1="60" y1="120" x2="115" y2="145" stroke="#555555" stroke-width="2" />
<polygon points="115,139 125,148 112,151" fill="#555555" />
<text x="60" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Afferent lymph</text>
<line x1="300" y1="380" x2="300" y2="400" stroke="#555555" stroke-width="2" />
<text x="300" y="414" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Efferent lymph (hilum)</text>
<line x1="540" y1="270" x2="470" y2="250" stroke="#555555" stroke-width="2" />
<text x="590" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#000000">Blood in/out</text>
<text x="590" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#000000">(HEV entry)</text>
</svg>

---

### Lymphoid Neoplasms (Overview)

Lymphocyte clonality underlies lymphoid cancers, which resemble different developmental stages.

| Neoplasm | Cell of origin | Notes |
| --- | --- | --- |
| **Acute lymphoblastic leukemia (ALL)** | B- or T-lineage precursors | Most common childhood leukemia; marrow replacement; TdT⁺ blasts |
| **Chronic lymphocytic leukemia (CLL)** | Mature B cells (CD5⁺, CD23⁺) | Older adults, "smudge cells," lymphocytosis |
| **Hodgkin lymphoma** | Germinal-center-derived B cells | Reed-Sternberg cells |
| **Non-Hodgkin lymphomas** | B, T, or NK cells | Includes diffuse large B-cell lymphoma, follicular lymphoma, Burkitt lymphoma, mantle cell lymphoma, T-cell lymphomas |
| **Multiple myeloma** | Plasma cells | Monoclonal protein, bone lesions, kidney injury, hypercalcemia |
| **Waldenström macroglobulinemia** | Lymphoplasmacytic cells | IgM paraprotein, hyperviscosity |

Detailed classification, staging, and therapy follow evolving guidelines and are outside the scope of this overview.

---

### Worked Examples

**Example 1: Following a naive T cell during a skin infection**

1. A bacterium enters the skin. Dendritic cells (Langerhans and dermal DCs) capture antigen, mature after PRR signaling, upregulate **CCR7**, and migrate through afferent lymphatics to the draining lymph node.
2. Naive T cells from the blood enter the node through HEVs (L-selectin, CCR7, LFA-1) and scan DCs in the paracortex.
3. A naive CD4⁺ T cell whose TCR recognizes the bacterial peptide-MHC II on a DC receives signal 1 (TCR), signal 2 (CD28-CD80/86), and signal 3 (for example, IL-12), and begins to proliferate.
4. Differentiated effector T cells downregulate CCR7 and L-selectin, upregulate skin-homing receptors (CLA, CCR4), and exit through efferent lymph, entering the blood and then the infected skin.
5. Some effector cells help B cells (Tfh) in the follicles. After clearance, most effector cells die, and memory T cells (including skin T_RM) remain.

**Example 2: T-dependent antibody response**

1. A B cell binds a protein antigen through its BCR, internalizes it, and presents peptides on MHC II.
2. At the T-B border, a cognate Tfh cell delivers CD40L and IL-21 help.
3. Some B cells form an early plasmablast response (low affinity IgM), while others seed a **germinal center**.
4. In the GC dark zone, AID drives SHM. In the light zone, B cells with improved affinity capture antigen on FDCs and compete for Tfh help.
5. Selected clones undergo class switching and differentiate into long-lived plasma cells (migrating to the bone marrow) and memory B cells. Serum IgG with higher affinity appears over days to weeks.

**Conclusion**

Lymphocytes provide specificity and memory to the immune system, while lymphoid organs supply the developmental niches, selection environments, and meeting places required to generate and deploy them. The bone marrow and thymus build and test the repertoire. The lymph nodes, spleen, and MALT concentrate antigen and cells to initiate and refine responses. Coordinated lymphocyte trafficking, tolerance mechanisms, and cell-cell interactions make the system effective and self-limiting, and defects at any level produce characteristic immunodeficiency, autoimmune, or neoplastic disease.

---

### Common Misconceptions

- **"Lymphocytes are all the same."** B cells, T cells, NK cells, ILCs, and innate-like lymphocytes differ greatly in receptors, development, and function.
- **"T cells recognize free antigen like antibodies."** αβ T cells recognize processed peptide presented on MHC molecules.
- **"The thymus is only important in childhood."** It involutes with age but continues to produce some T cells, and peripheral T-cell maintenance sustains the pool.
- **"The spleen is not essential."** People can live without a spleen, but they have elevated risk of severe infection by encapsulated bacteria.
- **"Lymph nodes make lymph."** Lymph forms from interstitial fluid. Nodes filter lymph and host immune responses.
- **"Central tolerance eliminates all self-reactive cells."** It is incomplete, so peripheral tolerance mechanisms are essential.
- **"Antibody-secreting cells are B cells in their naive form."** Plasma cells are terminally differentiated, lose most surface BCR and CD20, and are long-lived in the bone marrow.
- **"The spleen has lymph node-like HEVs and afferent lymphatics."** It does not. Blood enters through the marginal zone.

---

### Study Summary

| Topic | Key facts |
| --- | --- |
| Lymphocyte classes | B cells (antibody), T cells (CD4⁺ help, CD8⁺ cytotoxicity, Tregs), NK cells, ILCs, innate-like T cells |
| Receptor diversity | V(D)J recombination (RAG1/2, TdT), junctional diversity, SHM and CSR (AID) in B cells |
| Primary organs | Bone marrow (B-cell development, hematopoiesis); thymus (T-cell development, positive and negative selection, AIRE) |
| Secondary organs | Lymph nodes (lymph filtration, follicles, paracortex, HEVs); spleen (blood filtration, white and red pulp); MALT (mucosal IgA, M cells, Peyer's patches) |
| Trafficking | L-selectin, CCR7/CCL21, LFA-1, S1P-S1PR1 egress, tissue-homing receptors |
| Germinal center | Dark zone (SHM), light zone (selection by Tfh and FDCs), memory and plasma cell output |
| Tolerance | Central (thymus, marrow) and peripheral (anergy, Tregs, checkpoints, deletion) |
| Clinical links | SCID, DiGeorge syndrome, XLA, hyper-IgM, APECED, asplenia, HIV, lymphomas and leukemias |

**Next Steps**

- Antigen processing and presentation (MHC class I and II)
- T-cell receptor signaling and co-stimulation
- B-cell receptor signaling and antibody structure
- Antibody classes, class switching, and affinity maturation
- Cell-mediated immunity and cytotoxic T-cell responses
- Immune tolerance and autoimmunity
- Primary and secondary immunodeficiencies
- Immunological memory and vaccination
- Mucosal immunology and secretory IgA
- Hematologic malignancies of lymphocytes
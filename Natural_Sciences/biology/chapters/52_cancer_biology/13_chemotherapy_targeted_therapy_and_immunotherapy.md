## Chemotherapy, Targeted Therapy, and Immunotherapy


### Definition and Scope

Modern cancer treatment encompasses three broad pharmacological paradigms distinguished by their mechanism of tumor-selective action: chemotherapy, which exploits the proliferative characteristics of cancer cells through cytotoxic mechanisms; targeted therapy, which inhibits specific molecular alterations driving tumor growth; and immunotherapy, which harnesses or restores the host immune system's capacity to recognize and eliminate malignant cells.

**Key Points**

- These modalities differ fundamentally in their selectivity principle: chemotherapy exploits proliferation kinetics, targeted therapy exploits specific molecular dependencies, immunotherapy exploits immune recognition
- Modern treatment regimens increasingly combine modalities to achieve synergistic efficacy and address resistance mechanisms
- Each modality carries a distinct toxicity profile reflecting its underlying mechanism of action

### Chemotherapy

#### Mechanistic Basis

Cytotoxic chemotherapy exploits the relatively higher proliferation rate of cancer cells compared to most normal tissue, targeting fundamental processes of DNA replication and cell division. This selectivity is imperfect, as rapidly dividing normal tissues (bone marrow, gastrointestinal epithelium, hair follicles) are also affected, accounting for characteristic chemotherapy toxicities.

#### Major Classes

**Alkylating agents** (e.g., cyclophosphamide, cisplatin)

- Form covalent DNA adducts and interstrand/intrastrand crosslinks, physically preventing DNA strand separation required for replication and transcription
- Platinum-based agents (cisplatin, carboplatin, oxaliplatin) form platinum-DNA adducts, primarily at guanine N7 positions

**Antimetabolites** (e.g., methotrexate, 5-fluorouracil, gemcitabine)

- Structural analogs of normal nucleotide precursors that competitively inhibit enzymes required for nucleotide synthesis, or become incorporated into DNA/RNA causing chain termination
- Methotrexate inhibits dihydrofolate reductase, depleting reduced folate pools required for thymidylate and purine synthesis

**Antimitotic agents** (e.g., paclitaxel, vincristine)

- **Taxanes** (paclitaxel, docetaxel): stabilize microtubules, preventing depolymerization required for mitotic spindle breakdown, arresting cells in mitosis
- **Vinca alkaloids** (vincristine, vinblastine): inhibit tubulin polymerization, preventing mitotic spindle assembly

**Topoisomerase inhibitors** (e.g., etoposide, irinotecan)

- Stabilize transient topoisomerase-DNA cleavage complexes, converting normally reversible enzymatic breaks into permanent DNA strand breaks

**Anthracyclines** (e.g., doxorubicin)

- Multiple mechanisms: DNA intercalation, topoisomerase II inhibition, and free radical generation contributing to characteristic cardiotoxicity

```mermaid
flowchart TD
    A[Chemotherapy Classes] --> B[Alkylating Agents]
    A --> C[Antimetabolites]
    A --> D[Antimitotic Agents]
    A --> E[Topoisomerase Inhibitors]
    B --> F[DNA Crosslinks/Adducts]
    C --> G[Nucleotide Synthesis Blockade]
    D --> H[Mitotic Spindle Disruption]
    E --> I[Irreversible DNA Strand Breaks]
    F --> J[Replication Fork Collapse]
    G --> J
    H --> K[Mitotic Arrest]
    I --> J
    J --> L[DNA Damage Checkpoint Activation]
    K --> L
    L --> M[Apoptosis in Rapidly Dividing Cells]
```

#### Toxicity Profile

Toxicities directly reflect collateral effects on normal proliferating tissues: myelosuppression (bone marrow), mucositis and diarrhea (GI epithelium), alopecia (hair follicles), and agent-specific toxicities (e.g., cisplatin nephrotoxicity and ototoxicity, doxorubicin cardiotoxicity, vincristine peripheral neuropathy).

### Targeted Therapy

#### Mechanistic Basis

Targeted therapies exploit specific molecular alterations that drive tumor growth, ideally acting on dependencies unique to or markedly enriched in cancer cells relative to normal tissue, conceptually improving the therapeutic index relative to cytotoxic chemotherapy. The concept of "oncogene addiction" — tumor dependence on a single dominant oncogenic driver despite accumulated genomic complexity — underlies much of targeted therapy rationale.

#### Small Molecule Tyrosine Kinase Inhibitors (TKIs)

Orally bioavailable compounds that competitively inhibit ATP binding at the kinase active site, blocking downstream signal transduction.

- **Imatinib**: inhibits BCR-ABL fusion kinase in chronic myeloid leukemia, historically the paradigm-establishing example of molecularly targeted therapy
- **Osimertinib**: inhibits EGFR, including resistance-conferring mutations (T790M), in EGFR-mutant lung cancer
- **Vemurafenib**: inhibits BRAF V600E mutant kinase in melanoma

#### Monoclonal Antibodies

Target extracellular receptor domains or ligands, blocking receptor activation or flagging cells for immune-mediated destruction.

- **Trastuzumab**: targets HER2 extracellular domain in HER2-amplified breast and gastric cancer
- **Cetuximab**: targets EGFR extracellular domain
- **Bevacizumab**: targets circulating VEGF-A ligand, inhibiting angiogenesis

#### PARP Inhibitors

Exploit synthetic lethality in BRCA1/2-mutant tumors: PARP inhibition blocks base excision repair, and in cells already deficient in homologous recombination (due to BRCA1/2 mutation), the resulting unrepaired DNA damage is catastrophic and selectively lethal to the tumor cell while sparing normal heterozygous cells.

$$\text{PARP inhibition} + \text{BRCA deficiency} \rightarrow \text{Synthetic Lethality}$$

#### Proteasome Inhibitors and Other Targeted Classes

- **Bortezomib**: inhibits the 26S proteasome, disrupting protein degradation and inducing apoptosis, particularly effective in multiple myeloma due to plasma cells' high protein synthesis burden
- **CDK4/6 inhibitors** (e.g., palbociclib): block cell cycle progression at the G1-S checkpoint in hormone receptor-positive breast cancer

#### Resistance to Targeted Therapy

Resistance commonly arises through:

- Secondary "gatekeeper" mutations within the target protein that prevent drug binding (e.g., EGFR T790M, BCR-ABL T315I)
- Activation of bypass signaling pathways that circumvent the inhibited node
- Histological transformation (e.g., EGFR-mutant lung adenocarcinoma transforming to small cell lung cancer phenotype under treatment pressure)

### Immunotherapy

#### Mechanistic Basis

Immunotherapy aims to restore, enhance, or redirect the host immune system's capacity to recognize and eliminate malignant cells, exploiting immune specificity and potential for durable memory responses rather than direct cytotoxic or molecular-inhibitory action against the tumor cell itself.

#### Immune Checkpoint Inhibitors

Block inhibitory signaling pathways that tumors exploit to induce T-cell exhaustion and evade immune-mediated elimination.

- **Anti-PD-1/PD-L1 antibodies** (e.g., pembrolizumab, nivolumab, atezolizumab): block the PD-1/PD-L1 interaction, which normally dampens T-cell activity within peripheral tissue and the tumor microenvironment, restoring cytotoxic T-cell function
- **Anti-CTLA-4 antibodies** (e.g., ipilimumab): block CTLA-4-mediated inhibition of T-cell priming at the level of the lymph node, broadening the initial T-cell activation response

```mermaid
flowchart TD
    A[Tumor Cell PD-L1] -->|Binds| B[T-cell PD-1]
    B --> C[T-cell Exhaustion/Inhibition]
    D[Anti-PD-1 Antibody] -.->|Blocks| B
    E[Anti-PD-L1 Antibody] -.->|Blocks| A
    D --> F[Restored T-cell Activity]
    E --> F
    F --> G[Tumor Cell Killing]
    H[APC CTLA-4 Ligand] -->|Binds| I[T-cell CTLA-4]
    I --> J[Reduced T-cell Priming]
    K[Anti-CTLA-4 Antibody] -.->|Blocks| I
    K --> L[Enhanced T-cell Priming]
    L --> F
```

**Key Points**

- Response is generally associated with higher tumor mutational burden (greater neoantigen availability), pre-existing T-cell infiltration ("hot" tumors), and PD-L1 expression, though biomarker prediction remains imperfect
- Characteristic toxicity profile differs fundamentally from chemotherapy: immune-related adverse events (irAEs) arising from breakdown of self-tolerance, potentially affecting any organ system (colitis, pneumonitis, endocrinopathies, hepatitis)

#### CAR-T Cell Therapy

Chimeric antigen receptor (CAR) T-cell therapy involves genetically engineering a patient's own T cells to express a synthetic receptor combining an antibody-derived extracellular antigen-recognition domain with intracellular T-cell activation signaling domains, conferring MHC-independent, antigen-specific cytotoxic capacity.

**General workflow:**

1. Leukapheresis to collect patient T cells
2. Viral vector-mediated transduction to introduce the CAR construct
3. Ex vivo T-cell expansion
4. Lymphodepleting chemotherapy conditioning
5. CAR-T cell infusion

Established efficacy particularly in CD19-directed CAR-T therapy for B-cell malignancies (acute lymphoblastic leukemia, certain B-cell lymphomas) and BCMA-directed CAR-T for multiple myeloma.

**Key toxicities:**

- **Cytokine release syndrome (CRS)**: systemic inflammatory response driven by massive cytokine release (particularly IL-6) from activated and proliferating CAR-T cells, managed with the IL-6 receptor antagonist tocilizumab
- **Immune effector cell-associated neurotoxicity syndrome (ICANS)**: neurological toxicity of incompletely understood mechanism, managed with corticosteroids

#### Cancer Vaccines and Oncolytic Viruses

- **Therapeutic cancer vaccines**: aim to prime or boost T-cell responses against tumor-associated or tumor-specific (neoantigen) targets; efficacy has been more limited relative to checkpoint inhibitors and CAR-T to date [Inference — the field is rapidly evolving, particularly with personalized neoantigen vaccine approaches, and generalizations about relative efficacy may not hold uniformly across all current approaches]
- **Oncolytic viruses** (e.g., talimogene laherparepvec/T-VEC): engineered viruses that preferentially replicate within and lyse tumor cells while also stimulating local anti-tumor immune responses

### Combination Strategies

**Example**

A patient with locally advanced non-small cell lung cancer without a targetable driver mutation may receive concurrent chemoradiation followed by adjuvant anti-PD-L1 checkpoint inhibitor therapy, reflecting a rational combination strategy: chemotherapy and radiation induce immunogenic cell death, releasing tumor antigens and increasing tumor immunogenicity, which is then leveraged by checkpoint inhibition to sustain an anti-tumor immune response.

**Rationale for combination approaches:**

- Targeting multiple independent resistance mechanisms simultaneously
- Chemotherapy/radiation-induced immunogenic cell death can enhance subsequent immunotherapy efficacy
- Anti-angiogenic therapy can improve tumor perfusion and immune cell infiltration, potentiating checkpoint inhibitor activity
- Targeted therapy combined with immunotherapy remains an active area of investigation, though some combinations have shown unexpectedly increased toxicity [Unverified — specific combination toxicity profiles vary by regimen and are not detailed here]

### Comparative Selectivity and Therapeutic Index

| Modality | Selectivity Basis | Primary Toxicity Pattern |
| --- | --- | --- |
| Chemotherapy | Proliferation rate | Myelosuppression, mucositis, alopecia |
| Targeted therapy | Specific molecular dependency | Agent-specific (e.g., rash, hypertension) |
| Immunotherapy | Immune recognition | Immune-related adverse events (irAEs) |

### Conclusion

Chemotherapy, targeted therapy, and immunotherapy represent mechanistically distinct but increasingly complementary approaches to cancer treatment, each exploiting a different vulnerability of malignant cells: proliferative kinetics, specific oncogenic molecular dependency, and immune evasion, respectively. Contemporary oncology practice increasingly integrates these modalities in combination or sequence to maximize efficacy and address the diverse resistance mechanisms that malignant cells employ against any single therapeutic approach.

**Related Topics**

- Tumor Heterogeneity and Clonal Evolution
- Cancer Genomics
- Cancer Immunoediting and Immune Evasion Mechanisms
- Mechanisms of Chemotherapy and Radiotherapy Resistance
- Synthetic Lethality in Cancer Therapy
- Precision Oncology and Biomarker-Driven Treatment Selection
## Cancer Immunotherapy


### Overview and Historical Context

Cancer immunotherapy is the family of treatments that harness, restore, or redirect the host immune system to recognize and eliminate malignant cells. Unlike cytotoxic chemotherapy or targeted small molecules, which act on the tumor cell directly, immunotherapy acts on the immune system. It can therefore produce durable, sometimes curative responses that persist after treatment stops, and it can also cause unique autoimmune-like toxicities.

**Key Points**

- The immune system can detect tumor-specific alterations (neoantigens and aberrantly expressed self-antigens) and eliminate transformed cells. Tumors survive by evolving escape mechanisms.
- Immunotherapies fall into several modalities: immune checkpoint inhibitors, adoptive cell therapies, T-cell-engaging bispecific antibodies, cancer vaccines, oncolytic viruses, cytokines, and tumor-targeting monoclonal antibodies.
- Response depends on tumor antigenicity, T-cell infiltration, the immunosuppressive microenvironment, host factors (HLA, microbiome), and tumor-intrinsic resistance pathways.
- Approvals, indications, and dosing change frequently and vary by jurisdiction. Regulatory statements below are illustrative and should be verified against current labels and guidelines.

**Milestones**

| Year | Milestone |
| --- | --- |
| 1890s | William Coley treats sarcoma patients with bacterial preparations ("Coley's toxins") |
| 1976–1990 | Intravesical BCG becomes the first successful clinical cancer immunotherapy, approved for bladder carcinoma in situ in 1990 |
| 1985–1992 | High-dose interleukin-2 (aldesleukin) produces durable responses in some melanoma and renal cell carcinoma patients |
| 1996 | Allison and colleagues show that CTLA-4 blockade causes tumor rejection in mice |
| 1992–2000 | Honjo and colleagues identify PD-1 and establish its inhibitory function |
| 2010 | Sipuleucel-T, the first autologous cellular cancer vaccine, is approved for prostate cancer |
| 2011 | Ipilimumab (anti-CTLA-4) is approved for metastatic melanoma after a survival benefit in a phase 3 trial |
| 2014–2015 | Anti-PD-1 antibodies (pembrolizumab, nivolumab) and talimogene laherparepvec (T-VEC) are approved |
| 2017 | First tissue-agnostic approval based on a biomarker (MSI-H/dMMR), and first CAR-T therapies approved |
| 2018 | Nobel Prize in Physiology or Medicine awarded to James Allison and Tasuku Honjo |
| 2022–2024 | Approval of LAG-3 co-blockade, the bispecific TCR engager tebentafusp, TIL therapy (lifileucel), TCR-T therapy, and a DLL3 T-cell engager (tarlatamab) |

### Immunological Foundations

#### The Cancer-Immunity Cycle

The Cancer-Immunity Cycle describes the seven steps an anti-tumor immune response must complete to kill cancer cells. Each step can be disrupted, and each disruption suggests a therapeutic opportunity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 520" font-family="Arial, Helvetica, sans-serif">
<text x="400" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="currentColor">Cancer-Immunity Cycle (svg_diagram)</text>
<text x="400" y="262" text-anchor="middle" font-size="13" fill="currentColor">Self-reinforcing cycle</text>
<text x="400" y="282" text-anchor="middle" font-size="12" fill="currentColor">Checkpoint blockade acts mainly at steps 3 and 6</text>
<rect x="315" y="66" width="170" height="48" rx="8" fill="#e8eef9" stroke="#3b5b92" />
<text x="400" y="87" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">1. Antigen release</text>
<text x="400" y="104" text-anchor="middle" font-size="11" fill="#111111">tumor cell death</text>
<rect x="526" y="134" width="170" height="48" rx="8" fill="#e8eef9" stroke="#3b5b92" />
<text x="611" y="155" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">2. Antigen presentation</text>
<text x="611" y="172" text-anchor="middle" font-size="11" fill="#111111">DCs: MHC-I / MHC-II</text>
<rect x="578" y="286" width="170" height="48" rx="8" fill="#fde8d4" stroke="#b5651d" />
<text x="663" y="307" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">3. Priming and activation</text>
<text x="663" y="324" text-anchor="middle" font-size="11" fill="#111111">lymph node; CTLA-4 site</text>
<rect x="432" y="408" width="170" height="48" rx="8" fill="#e8eef9" stroke="#3b5b92" />
<text x="517" y="429" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">4. T-cell trafficking</text>
<text x="517" y="446" text-anchor="middle" font-size="11" fill="#111111">chemokines, vasculature</text>
<rect x="198" y="408" width="170" height="48" rx="8" fill="#e8eef9" stroke="#3b5b92" />
<text x="283" y="429" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">5. Tumor infiltration</text>
<text x="283" y="446" text-anchor="middle" font-size="11" fill="#111111">stroma, endothelial barrier</text>
<rect x="52" y="286" width="170" height="48" rx="8" fill="#fde8d4" stroke="#b5651d" />
<text x="137" y="307" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">6. Recognition</text>
<text x="137" y="324" text-anchor="middle" font-size="11" fill="#111111">TCR-pMHC-I; PD-1 site</text>
<rect x="104" y="134" width="170" height="48" rx="8" fill="#e8eef9" stroke="#3b5b92" />
<text x="189" y="155" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">7. Cancer cell killing</text>
<text x="189" y="172" text-anchor="middle" font-size="11" fill="#111111">perforin, granzyme, FasL</text>
<line x1="485" y1="95" x2="560" y2="134" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="645" y1="182" x2="660" y2="286" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="650" y1="334" x2="580" y2="408" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="432" y1="432" x2="368" y2="432" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="225" y1="408" x2="150" y2="334" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="140" y1="286" x2="155" y2="182" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="240" y1="134" x2="315" y2="100" stroke="#555555" stroke-width="2" marker-end="url(#arrowhead)" />
</svg>

**Steps of the cycle:**

1. **Release of cancer cell antigens.** Dying tumor cells release antigens and immunogenic signals (ATP, calreticulin exposure, HMGB1, type I interferon).
2. **Antigen presentation.** Dendritic cells (DCs) capture antigens. The cDC1 subset (dependent on the transcription factor BATF3) is especially efficient at cross-presenting antigen on MHC class I to CD8+ T cells.
3. **Priming and activation.** In draining lymph nodes, naive T cells need signal 1 (TCR–peptide–MHC), signal 2 (CD28–B7 co-stimulation), and signal 3 (cytokines such as IL-12). CTLA-4 constrains this step.
4. **Trafficking of T cells to tumors.** Chemokines (for example CXCL9 and CXCL10 acting on CXCR3) and adhesion molecules guide effector T cells to tumors.
5. **Infiltration into the tumor.** T cells must cross the vascular endothelium and stroma. Abnormal tumor vasculature, VEGF, and dense extracellular matrix can block this.
6. **Recognition of cancer cells.** T cells recognize tumor peptide–MHC-I complexes. PD-1 signaling is engaged here when tumor or myeloid cells express PD-L1.
7. **Killing of cancer cells.** Cytotoxic T lymphocytes (CTLs) kill through perforin/granzyme and Fas ligand, releasing more antigen and restarting the cycle.

#### Tumor Antigens

| Class | Description | Examples |
| --- | --- | --- |
| Neoantigens (tumor-specific) | Peptides from somatic mutations, frameshifts, or splice alterations that are absent from normal tissue and escape central tolerance | Patient-specific mutant peptides |
| Cancer-testis antigens | Normally restricted to germline tissue, aberrantly expressed in tumors | NY-ESO-1, MAGE-A4 |
| Differentiation antigens | Lineage-restricted self-proteins | gp100, MART-1 (melanoma), PSA |
| Overexpressed antigens | Present in normal tissue at low levels and amplified in tumors | HER2, WT1, survivin |
| Viral antigens | Oncoviral proteins | HPV E6/E7, EBV LMP1/2, MCPyV T antigen |

Neoantigen immunogenicity depends on the mutation being expressed, processed by the proteasome, transported by TAP, and bound by the patient's HLA alleles. As a rule of thumb, predicted peptide–MHC binding affinity is often filtered at $\text{IC}_{50}<500\ \text{nM}$ (strong binders $<50\ \text{nM}$), although binding is necessary rather than sufficient for T-cell recognition.

#### Cancer Immunoediting

Cancer immunoediting is the process by which the immune system both protects against and shapes tumors. It has three phases:

- **Elimination.** Innate and adaptive immunity detect and destroy nascent transformed cells.
- **Equilibrium.** Surviving tumor cells are held in a dormant or slowly changing state while selective pressure favors less immunogenic variants.
- **Escape.** Variants that have lost antigens, downregulated MHC-I, or built an immunosuppressive microenvironment grow into clinically detectable disease.

Immunotherapy aims to push the system from escape back toward elimination.

#### Tumor Immune Microenvironment and Immune Phenotypes

The tumor immune microenvironment (TIME) comprises cancer cells, T and B cells, NK cells, DCs, macrophages, myeloid-derived suppressor cells (MDSCs), regulatory T cells (Tregs), fibroblasts, and endothelium. Tumors are often grouped into three immune phenotypes:

| Phenotype | Features | General implication |
| --- | --- | --- |
| Immune-inflamed | CD8+ T cells infiltrate tumor parenchyma, IFN-γ signature, often PD-L1 expression | Most likely to respond to checkpoint blockade |
| Immune-excluded | T cells accumulate at the stroma or invasive margin but do not penetrate | Needs strategies targeting stroma, TGF-β, or VEGF |
| Immune-desert | Few T cells, often low antigenicity or poor priming | Needs strategies that increase antigen release and priming |

**Key immunosuppressive mechanisms:**

- **Cellular:** Tregs (FOXP3+), MDSCs, tumor-associated macrophages with an M2-like profile, and cancer-associated fibroblasts.
- **Soluble factors:** TGF-β, IL-10, VEGF, prostaglandin E2, and kynurenine from indoleamine 2,3-dioxygenase (IDO1).
- **Metabolic:** Adenosine produced by CD39/CD73, hypoxia, lactate, and nutrient depletion.
- **Structural:** Abnormal vasculature and extracellular matrix.
- **Organization:** Tertiary lymphoid structures (TLS), which contain B cells and T cells, have been associated with better responses to checkpoint blockade in several tumor types.

### Classes of Cancer Immunotherapy

| Class | Mechanism | Representative agents |
| --- | --- | --- |
| Immune checkpoint inhibitors (ICIs) | Block inhibitory receptors or ligands to release T-cell brakes | Ipilimumab, pembrolizumab, nivolumab, atezolizumab, durvalumab, relatlimab |
| Adoptive cell therapy (ACT) | Infuse expanded or engineered immune cells | CAR-T, TIL (lifileucel), TCR-T |
| T-cell engagers | Bispecific molecules link T cells to tumor antigens | Blinatumomab, teclistamab, tarlatamab, tebentafusp |
| Therapeutic and preventive vaccines | Induce or boost antigen-specific immunity | Sipuleucel-T, HPV vaccines, personalized mRNA neoantigen vaccines |
| Oncolytic viruses | Selectively lyse tumor cells and stimulate immunity | T-VEC |
| Cytokines and immune agonists | Expand or activate effector lymphocytes | Aldesleukin (IL-2), IFN-α, N-803 (IL-15 superagonist) |
| Tumor-targeting antibodies | Opsonize or signal tumor cells (ADCC, ADCP, CDC) | Rituximab, trastuzumab, daratumumab, dinutuximab |
| Local immunostimulation | Innate immune activation in situ | Intravesical BCG |

### Immune Checkpoint Inhibitors

#### Biology of Checkpoints

**CTLA-4 (CD152).** CTLA-4 is upregulated on T cells after activation and binds B7-1/B7-2 (CD80/CD86) with higher affinity than the co-stimulatory receptor CD28. It dampens priming mostly in lymph nodes, and it is constitutively high on Tregs. Anti-CTLA-4 antibodies enhance priming and, depending on the Fc region, can deplete intratumoral Tregs through Fc-mediated mechanisms.

**PD-1 (CD279).** PD-1 is expressed on activated and exhausted T cells and engages PD-L1 (B7-H1) and PD-L2. PD-L1 is induced on tumor and myeloid cells by IFN-γ via JAK–STAT–IRF1 signaling (adaptive immune resistance) and can also be driven by oncogenic signaling. Ligand binding recruits the phosphatase SHP2 to the PD-1 cytoplasmic ITIM/ITSM motifs, and CD28 co-stimulatory signaling appears to be a preferential target of this dephosphorylation. PD-1 acts mostly in peripheral tissues during the effector phase.

**T-cell exhaustion.** Chronic antigen exposure drives T cells into an exhausted state marked by high PD-1, TIM-3, LAG-3, TIGIT, and the transcription factor TOX. Progenitor-exhausted T cells expressing TCF1 are thought to be the main population that proliferates after PD-1 blockade, which helps explain why terminally exhausted cells respond poorly.

**LAG-3.** LAG-3 binds MHC-II and other ligands, and it independently limits T-cell function. Co-blockade with PD-1 gave added benefit in melanoma.

#### Approved Checkpoint Inhibitors (Representative)

| Target | Agent | Class |
| --- | --- | --- |
| CTLA-4 | Ipilimumab, tremelimumab | Human IgG1 / IgG2 mAb |
| PD-1 | Pembrolizumab, nivolumab, cemiplimab, dostarlimab, retifanlimab, toripalimab, tislelizumab | IgG4 mAbs (Fc engineered to limit effector function) |
| PD-L1 | Atezolizumab, durvalumab, avelumab | IgG1-based mAbs (Fc effector function varies) |
| LAG-3 | Relatlimab (fixed-dose with nivolumab) | mAb |

**Illustrative labeled regimens** (verify current labels, as schedules differ by indication):

| Agent | Common fixed schedules |
| --- | --- |
| Pembrolizumab | 200 mg every 3 weeks or 400 mg every 6 weeks |
| Nivolumab | 240 mg every 2 weeks or 480 mg every 4 weeks |
| Ipilimumab plus nivolumab (melanoma) | Ipilimumab 3 mg/kg with nivolumab 1 mg/kg for 4 doses, then nivolumab maintenance (alternative regimens exist) |

Subcutaneous formulations of some PD-1/PD-L1 antibodies have been approved or are in late-stage development. Availability varies by region [Unverified for current status].

#### Selected Landmark Clinical Findings

- **Melanoma.** Anti-PD-1 plus anti-CTLA-4 produced long-term survival in a substantial fraction of patients. In the CheckMate 067 trial, 5-year overall survival was approximately 52% for combination therapy, 44% for nivolumab, and 26% for ipilimumab, at the cost of higher toxicity with the combination.
- **Non-small cell lung cancer (NSCLC).** In patients with PD-L1 tumor proportion score of 50% or more and no actionable EGFR/ALK alterations, first-line pembrolizumab monotherapy improved overall survival compared with platinum chemotherapy (KEYNOTE-024).
- **Mismatch repair-deficient tumors.** MSI-H/dMMR tumors respond frequently. In a small study of dMMR locally advanced rectal cancer treated with dostarlimab alone, all patients in the initial reported cohort had a complete clinical response. Follow-up and generalizability are still being studied.
- **Hepatocellular carcinoma.** Atezolizumab plus bevacizumab improved survival over sorafenib (IMbrave150), showing the value of combining ICI with anti-VEGF therapy.

#### Combination and Sequencing Principles

- **ICI plus chemotherapy:** Chemotherapy can increase antigen release and deplete suppressive cells (for example KEYNOTE-189 in non-squamous NSCLC).
- **ICI plus anti-angiogenic or TKI therapy:** VEGF inhibition normalizes vasculature and reduces myeloid suppression (for example pembrolizumab plus axitinib in renal cell carcinoma).
- **ICI plus radiotherapy:** Radiation can enhance antigen release and type I interferon signaling. The abscopal effect, regression of non-irradiated lesions, is rare but documented.
- **Dual checkpoint blockade:** CTLA-4 plus PD-1 or LAG-3 plus PD-1 targets complementary phases of T-cell regulation.
- **Neoadjuvant ICI:** Treating before surgery exposes the full tumor antigen repertoire to T cells and, in several tumor types, has produced pathological responses that correlate with outcome.

### Predictive Biomarkers

No single biomarker is sufficient. Current practice combines several, and their performance varies by tumor type and assay.

#### PD-L1 Expression

PD-L1 is assessed by immunohistochemistry (IHC) with assay- and indication-specific antibodies (22C3, 28-8, SP142, SP263). Two scores are common.

$$\text{TPS}=\frac{N_{\text{PD-L1}^+\text{ tumor cells}}}{N_{\text{viable tumor cells}}}\times 100\%$$



$$\text{CPS}=\frac{N_{\text{PD-L1}^+\text{ tumor cells, lymphocytes, macrophages}}}{N_{\text{viable tumor cells}}}\times 100$$

CPS is capped at 100 by convention. Limitations include spatial and temporal heterogeneity, different antibodies and thresholds across indications, and responses in PD-L1-negative tumors.

#### Mismatch Repair Deficiency and Microsatellite Instability

Defects in DNA mismatch repair (dMMR) cause microsatellite instability (MSI-H) and a high mutational burden with frequent frameshift neoantigens. These tumors respond well to PD-1 blockade, which led to the first tissue-agnostic approval of an anticancer drug based on a biomarker rather than tumor site.

#### Tumor Mutational Burden

$$\text{TMB}=\frac{N_{\text{nonsynonymous somatic mutations}}}{L_{\text{sequenced region (Mb)}}}$$

A threshold of 10 mutations per megabase on a specific validated panel supported a tissue-agnostic pembrolizumab indication. TMB estimates depend on panel size, bioinformatic pipeline, and tumor purity, and the utility of the threshold varies by tumor type.

#### Other Emerging or Supportive Markers

| Marker | Rationale |
| --- | --- |
| IFN-γ / T-cell-inflamed gene expression profiles | Capture active adaptive immunity |
| Tumor-infiltrating lymphocyte density and TLS | Reflect pre-existing immune infiltration |
| Circulating tumor DNA (ctDNA) dynamics | Early molecular response and minimal residual disease detection |
| HLA class I diversity and HLA loss of heterozygosity | Breadth of antigen presentation |
| STK11/KEAP1, PTEN, JAK1/2, B2M alterations | Associated with primary or acquired resistance |
| Gut microbiome composition | Associated with response in observational studies (for example Akkermansia muciniphila) |
| Baseline clinical factors | LDH, tumor burden, performance status, steroid or antibiotic exposure |

### Adoptive Cell Therapy

#### Chimeric Antigen Receptor T Cells

A chimeric antigen receptor (CAR) is a synthetic receptor that redirects T cells to a surface antigen independent of MHC.

**CAR architecture:**

- **Extracellular antigen-binding domain:** Typically a single-chain variable fragment (scFv) from an antibody.
- **Hinge and transmembrane domain:** Set flexibility and synapse geometry.
- **Intracellular signaling:** CD3ζ (signal 1) plus one or more co-stimulatory domains. CD28 domains give rapid effector function and shorter persistence. 4-1BB domains give slower expansion and longer persistence.
- **Generations:** First generation (CD3ζ only), second (one co-stimulatory domain, used in approved products), third (two domains), and fourth/"armored" (additional cytokine or ligand payloads).

```mermaid
flowchart LR
    A["Leukapheresis<br/>(patient T cells)"] --> B["T-cell selection<br/>and activation"]
    B --> C["Gene transfer<br/>(lentiviral or gamma-retroviral vector)"]
    C --> D["Ex vivo expansion<br/>(roughly 1-2 weeks)"]
    D --> E["Quality control<br/>and release testing"]
    E --> F["Cryopreservation<br/>and shipment"]
    G["Lymphodepleting chemotherapy<br/>(fludarabine plus cyclophosphamide)"] --> H["Infusion"]
    F --> H
    H --> I["In vivo expansion, tumor killing,<br/>monitoring for CRS and ICANS"]
```

**Representative approved CAR-T products** (verify current indications):

| Product | Target | Co-stimulatory domain | Representative indication |
| --- | --- | --- | --- |
| Tisagenlecleucel | CD19 | 4-1BB | B-cell ALL (young patients), large B-cell lymphoma, follicular lymphoma |
| Axicabtagene ciloleucel | CD19 | CD28 | Large B-cell lymphoma, follicular lymphoma |
| Brexucabtagene autoleucel | CD19 | CD28 | Mantle cell lymphoma, adult B-ALL |
| Lisocabtagene maraleucel | CD19 | 4-1BB | Large B-cell lymphoma, CLL, others |
| Obecabtagene autoleucel | CD19 | 4-1BB | Adult relapsed/refractory B-ALL |
| Idecabtagene vicleucel | BCMA | 4-1BB | Multiple myeloma |
| Ciltacabtagene autoleucel | BCMA | 4-1BB | Multiple myeloma |

**Toxicities:**

- **Cytokine release syndrome (CRS):** Driven by systemic cytokine release (IL-6, IFN-γ, IL-1) after CAR-T activation. Graded by fever, hypotension, and hypoxia. Managed with supportive care, the IL-6 receptor antibody tocilizumab, and corticosteroids for higher grades.
- **Immune effector cell-associated neurotoxicity syndrome (ICANS):** Ranges from confusion and aphasia to seizures and cerebral edema. Graded by the ICE score and clinical signs, with corticosteroids as the mainstay.
- **On-target, off-tumor effects:** For example, B-cell aplasia and hypogammaglobulinemia with CD19 CAR-T therapy.
- **Prolonged cytopenias, infections, and rare secondary T-cell malignancies.** Regulators have required boxed warnings about T-cell malignancies for several approved CAR-T products.

**Limitations in solid tumors:** Antigen heterogeneity, lack of tumor-restricted targets, poor trafficking and infiltration, suppressive microenvironment, T-cell exhaustion, and on-target toxicity in normal tissues. Strategies under study include dual-target or logic-gated CARs, armored CARs, local delivery, and CAR-NK or CAR-macrophage platforms. Allogeneic "off-the-shelf" products and in vivo CAR generation are emerging approaches with evolving clinical evidence [Unverified for current status].

#### Tumor-Infiltrating Lymphocyte Therapy

TIL therapy expands lymphocytes from a resected tumor ex vivo with high-dose IL-2, then infuses them after lymphodepletion, usually followed by IL-2 support. The first regulatory approval, lifileucel for previously treated advanced melanoma, was based on a single-arm study with an objective response rate of roughly 30%. Treatment-related toxicity is substantial (cytopenias from lymphodepletion, IL-2 effects), so it requires specialized centers.

#### TCR-Engineered T Cells

T cells can be engineered with a tumor-specific T-cell receptor that recognizes intracellular antigens presented on a specific HLA allele. This extends targeting beyond surface antigens but restricts use to patients with the matching HLA type. An HLA-restricted MAGE-A4-directed TCR-T therapy has been approved for synovial sarcoma. Risks include cross-reactivity with unintended peptides and CRS.

### T-Cell Engagers and Immune-Modulating Antibodies

#### Bispecific T-Cell Engagers

Bispecific T-cell engagers (BiTEs and related formats) bind CD3 on T cells and a tumor antigen simultaneously. This forces formation of an immune synapse and polyclonal T-cell activation independent of TCR specificity and MHC.

| Agent | Tumor target | Disease |
| --- | --- | --- |
| Blinatumomab | CD19 | B-cell ALL |
| Teclistamab, elranatamab | BCMA | Multiple myeloma |
| Talquetamab | GPRC5D | Multiple myeloma |
| Epcoritamab, glofitamab, mosunetuzumab | CD20 | B-cell lymphomas |
| Tarlatamab | DLL3 | Small cell lung cancer |
| Tebentafusp | gp100 peptide on HLA-A*02:01 (ImmTAC TCR-based) | Uveal melanoma |

Toxicities overlap with CAR-T therapy (CRS, neurotoxicity, infections), though they are often more predictable, and step-up dosing is used to reduce CRS. A key advantage is off-the-shelf availability.

#### Tumor-Targeting Antibodies

Monoclonal antibodies can kill by antibody-dependent cellular cytotoxicity (ADCC, mainly via NK cells and the Fcγ receptor), antibody-dependent cellular phagocytosis (ADCP), complement-dependent cytotoxicity (CDC), and direct signaling blockade. Examples include rituximab (CD20), trastuzumab (HER2), daratumumab (CD38), and dinutuximab (GD2).

### Cancer Vaccines and Oncolytic Viruses

#### Preventive Vaccines

Vaccines against oncogenic viruses prevent cancers indirectly. HPV vaccines (for example the nonavalent vaccine covering HPV 6, 11, 16, 18, 31, 33, 45, 52, and 58) prevent cervical and other anogenital and oropharyngeal cancers. Hepatitis B vaccination reduces the risk of hepatocellular carcinoma.

#### Therapeutic Vaccines

- **Sipuleucel-T:** Autologous APCs activated ex vivo with a prostatic acid phosphatase–GM-CSF fusion protein, approved for metastatic castration-resistant prostate cancer. It extended survival without objectively shrinking tumors in most patients.
- **Peptide, DNA, and mRNA vaccines:** Deliver defined tumor antigens or neoantigens.
- **Personalized neoantigen vaccines:** Sequence each patient's tumor to select patient-specific mutant peptides.

```mermaid
flowchart TD
    A["Tumor biopsy plus normal blood sample"] --> B["Whole-exome and RNA sequencing"]
    B --> C["Somatic variant calling"]
    B --> D["HLA typing"]
    B --> E["Gene expression quantification"]
    C --> F["Candidate mutant peptides"]
    D --> G["Peptide-MHC binding prediction"]
    F --> G
    E --> H["Filter by expression and clonality"]
    G --> H
    H --> I["Rank and select neoantigens"]
    I --> J["Manufacture mRNA, peptide, or DNA vaccine"]
    J --> K["Administer, often with a checkpoint inhibitor"]
    K --> L["Monitor T-cell responses and recurrence<br/>(ELISpot, TCR sequencing, ctDNA)"]
```

**Clinical evidence (early-phase):** A randomized phase 2b study of an mRNA neoantigen vaccine (mRNA-4157/V940) plus pembrolizumab in resected high-risk melanoma reported improved recurrence-free survival compared with pembrolizumab alone, and phase 3 trials are ongoing [Unverified for the latest readouts]. A personalized mRNA neoantigen vaccine (autogene cevumeran) in resected pancreatic cancer induced neoantigen-specific T cells in about half of vaccinated patients in a phase 1 trial. Those responders had delayed recurrence in that small, non-randomized cohort.

#### Oncolytic Viruses

Oncolytic viruses replicate preferentially in tumor cells, cause lysis, release antigens and danger signals, and can express immunostimulatory transgenes. Talimogene laherparepvec (T-VEC) is an attenuated HSV-1 encoding GM-CSF, injected into accessible melanoma lesions. Local responses are common, and systemic (abscopal) responses are less frequent. Related local approaches include intravesical BCG and an adenoviral vector delivering interferon alfa-2b to the bladder.

### Cytokine and Innate Immune Approaches

- **High-dose IL-2 (aldesleukin):** Expands T and NK cells. It can produce durable remissions in a small fraction of patients with melanoma or renal cell carcinoma, but causes capillary leak syndrome, hypotension, and organ toxicity, so it needs experienced inpatient management.
- **Interferon-α:** Used as adjuvant melanoma therapy in the past, now largely replaced by checkpoint inhibitors and targeted therapy.
- **IL-15 superagonist (N-803) with BCG:** Approved for BCG-unresponsive non-muscle-invasive bladder cancer.
- **Engineered cytokines:** Pegylated or biased IL-2 variants (for example bempegaldesleukin) were designed to avoid regulatory T-cell expansion, but a major phase 3 combination program with nivolumab failed to meet its endpoints.
- **Innate agonists:** STING agonists, TLR agonists, and CD40 agonists are being tested to improve priming. Dose-limiting toxicity and delivery remain challenges.

### Combination Strategies and Next-Generation Targets

| Target or approach | Rationale | Clinical status (illustrative) |
| --- | --- | --- |
| LAG-3 with PD-1 | Non-redundant inhibitory axes | Approved in melanoma |
| TIGIT | Inhibitory receptor on T and NK cells | Major phase 3 trials with anti-TIGIT plus anti-PD-L1 did not show benefit in several settings |
| TIM-3 | Marker of terminal exhaustion | Under investigation |
| IDO1 inhibition | Reduce kynurenine-mediated suppression | Phase 3 melanoma trial of epacadostat plus pembrolizumab failed |
| CD39/CD73/A2A | Reduce adenosine immunosuppression | Under investigation |
| PD-1 plus VEGF bispecific antibodies | Combine checkpoint blockade with anti-angiogenesis in one molecule | Late-stage trials ongoing, results and regulatory status evolving [Unverified] |
| Cytokine-armed or masked antibodies | Localize immune stimulation to tumor | Early phase |
| Microbiome modulation | Associations with response in cohort studies | Early-phase trials of fecal microbiota transplantation with anti-PD-1 therapy |

### Immune-Related Adverse Events

Immune-related adverse events (irAEs) result from loss of peripheral tolerance and off-tumor immune activation. They can affect any organ and can appear during treatment or months after it ends. Anti-CTLA-4 therapy generally causes more frequent and severe irAEs than anti-PD-1/PD-L1 therapy, and combinations carry the highest risk. In melanoma trials, grade 3–4 treatment-related adverse events occurred in roughly 55–60% of patients on ipilimumab plus nivolumab, versus roughly 20% on nivolumab alone. Rates vary by tumor type, regimen, and population.

| Organ system | Typical manifestation | Key considerations |
| --- | --- | --- |
| Skin | Rash, pruritus, vitiligo, rarely severe cutaneous reactions | Often the earliest irAE |
| Gastrointestinal | Diarrhea, colitis | Rule out infection. Refractory cases may need infliximab or vedolizumab |
| Liver | Transaminitis, hepatitis | Exclude viral and drug causes |
| Lung | Pneumonitis | Cough, dyspnea. Can be life-threatening |
| Endocrine | Thyroid dysfunction, hypophysitis, adrenal insufficiency, type 1 diabetes | Often permanent, managed by hormone replacement without necessarily stopping ICI |
| Heart | Myocarditis | Uncommon but high mortality. Check troponin and ECG early |
| Nervous system | Myasthenia-like syndromes, Guillain-Barré, encephalitis | Urgent evaluation |
| Other | Nephritis, arthritis, ocular inflammation, hematologic events | Organ-specific evaluation |

**General management framework** (consult current ASCO, NCCN, ESMO, or SITC guidelines):

- **Grade 1:** Usually continue ICI with close monitoring.
- **Grade 2:** Hold ICI, start corticosteroids (commonly prednisone-equivalent 0.5–1 mg/kg/day), and resume after improvement to grade 1 or less.
- **Grade 3:** Hold ICI, start higher-dose corticosteroids (commonly 1–2 mg/kg/day), and consider permanent discontinuation depending on organ and agent.
- **Grade 4:** Typically permanently discontinue and give high-dose corticosteroids, with second-line immunosuppression for steroid-refractory disease.
- Taper steroids over at least 4–6 weeks, and use prophylaxis against opportunistic infection in prolonged courses.

Management varies by organ, severity, and institution.

### Resistance Mechanisms

**Primary resistance** (no initial response):

- Low tumor antigenicity (low TMB, few neoantigens).
- T-cell exclusion or an immune-desert microenvironment, including WNT/β-catenin pathway activation and loss of PTEN.
- STK11 (LKB1) loss in NSCLC associated with a suppressive, neutrophil-rich microenvironment.
- Abundant suppressive cells (Tregs, MDSCs, M2-like macrophages).
- Unfavorable host factors, such as microbiome dysbiosis or chronic immunosuppression.

**Acquired resistance** (relapse after response):

- Loss or mutation of B2M or HLA genes, which impairs antigen presentation.
- Loss-of-function mutations in JAK1/JAK2 or IFN-γ pathway genes, which make tumors insensitive to IFN-γ.
- Immunoediting of the neoantigen landscape, with loss of immunogenic clones.
- Upregulation of alternative checkpoints (TIM-3, LAG-3, TIGIT, VISTA).
- Progressive T-cell exhaustion.

**Hyperprogressive disease:** A rare phenomenon of accelerated tumor growth after ICI initiation has been reported. Its definition and biological basis are debated [Unverified].

### Response Assessment and Clinical Endpoints

#### Response Criteria

RECIST 1.1 defines response using the sum of target lesion diameters.

- **Partial response (PR):** At least a 30% decrease from baseline.
- **Progressive disease (PD):** At least a 20% increase from the smallest sum on study, with an absolute increase of at least 5 mm.

$$\text{ORR}=\frac{N_{\text{CR}}+N_{\text{PR}}}{N_{\text{evaluable}}}$$

**Pseudoprogression:** Apparent tumor enlargement or new lesions caused by immune infiltration, followed by regression. It occurs in a minority of patients (from a few percent to roughly 10% in some series). iRECIST requires confirmation of progression on a later scan (typically 4–8 weeks) before declaring confirmed progression, which can help avoid premature discontinuation in clinically stable patients.

#### Endpoints and Statistics

Immunotherapy often produces a "tail" of long-term survivors and delayed separation of survival curves, which violates the proportional hazards assumption behind the standard hazard ratio:

$$\text{HR}=\frac{h_{\text{treatment}}(t)}{h_{\text{control}}(t)}$$

When hazards are non-proportional, a single HR can mislead. Alternatives include landmark survival rates at fixed timepoints, weighted log-rank tests, and the restricted mean survival time up to a horizon $\tau$:

$$\text{RMST}(\tau)=\int_0^{\tau}S(t)\,dt$$

where $S(t)$ is the survival function. Commonly reported endpoints are overall survival, progression-free survival, event-free survival, duration of response, pathological complete response (neoadjuvant setting), and minimal residual disease or ctDNA clearance.

### Conceptual Quantitative Model of Tumor-Immune Dynamics

Mathematical models help explain why tumors can be controlled, eliminated, or escape. A simplified two-compartment ordinary differential equation model (in the tradition of Kuznetsov-type models) describes tumor cells $T$ and effector cells $E$:

$$\frac{dT}{dt}=rT\left(1-\frac{T}{K}\right)-\kappa\frac{ET}{h+T}$$



$$\frac{dE}{dt}=s+\frac{\rho ET}{g+T}-\delta E$$

Here $r$ is the tumor growth rate, $K$ is the carrying capacity, $\kappa$ is the maximal killing rate, $h$ and $g$ are saturation constants, $s$ is the baseline effector influx, $\rho$ is antigen-stimulated effector proliferation, and $\delta$ is effector death or exhaustion. [Inference] In this class of model, checkpoint blockade can be represented as a reduction in $\delta$ or an increase in $\kappa$ or $\rho$, and sufficiently strong intervention shifts the system from a high-tumor stable state toward a low-tumor state. Such models are conceptual and are not calibrated to individual patients.

### Practical Examples

**Example 1: Computing PD-L1 TPS, CPS, and TMB**

The following Python code computes standard biomarker scores from pathology and sequencing counts.

```python
def tps(pdl1_pos_tumor, viable_tumor):
    """Tumor Proportion Score (%)."""
    return 100 * pdl1_pos_tumor / viable_tumor

def cps(pos_tumor, pos_lymph, pos_macro, viable_tumor):
    """Combined Positive Score, capped at 100."""
    return min(100, 100 * (pos_tumor + pos_lymph + pos_macro) / viable_tumor)

def tmb(nonsyn_mutations, panel_mb):
    """Tumor mutational burden (mutations per megabase)."""
    return nonsyn_mutations / panel_mb

viable_tumor = 400
score_tps = tps(120, viable_tumor)
score_cps = cps(120, 60, 20, viable_tumor)
score_tmb = tmb(14, 1.0)

print(f"TPS = {score_tps:.1f} %")
print(f"CPS = {score_cps:.1f}")
print(f"TMB = {score_tmb:.1f} mut/Mb")
print("TMB-high (>=10 mut/Mb):", score_tmb >= 10)
```

**Output**



```
TPS = 30.0 %
CPS = 50.0
TMB = 14.0 mut/Mb
TMB-high (>=10 mut/Mb): True
```

The tumor has an intermediate TPS (30%), a CPS of 50, and a TMB above the commonly used 10 mut/Mb threshold. Interpretation depends on tumor type, assay, and regulatory thresholds for the specific indication.

**Example 2: Reasoning through a treatment-selection scenario (educational)**

A patient has stage IV NSCLC with a TPS of 60% and no EGFR or ALK alterations on molecular testing.

1. Check for oncogenic drivers first, because patients with EGFR or ALK alterations generally derive limited benefit from checkpoint inhibitors and have effective targeted options.
2. With a high PD-L1 TPS and no drivers, anti-PD-1 monotherapy is a standard option and is supported by survival data from KEYNOTE-024. Chemotherapy plus ICI is an alternative, particularly with high disease burden.
3. Monitor for irAEs (rash, diarrhea, cough, thyroid dysfunction) with baseline and periodic labs (liver enzymes, TSH, cortisol if indicated).
4. Assess response with imaging every 6–12 weeks, and apply iRECIST concepts if atypical progression appears in a clinically stable patient.

Actual management requires multidisciplinary clinical judgment.

**Example 3: Grading and responding to an irAE**

A patient on ipilimumab plus nivolumab develops 7 loose stools per day above baseline and abdominal pain.

1. This corresponds to grade 3 diarrhea (7 or more stools per day above baseline). Evaluate for infection (stool studies, *C. difficile*) and consider imaging or endoscopy.
2. Hold ICI and begin systemic corticosteroids (commonly 1–2 mg/kg/day prednisone equivalent).
3. If there is no improvement in 2–3 days, consider infliximab or vedolizumab per guideline.
4. Taper steroids gradually, and make a shared decision about rechallenge versus permanent discontinuation (anti-CTLA-4 is usually not resumed after severe colitis).

### Emerging Directions

- Personalized neoantigen vaccines and mRNA platforms.
- In vivo CAR-T and allogeneic or iPSC-derived cell products.
- Multispecific T-cell engagers and masked or conditionally active antibodies.
- Multi-omic and AI-guided biomarker integration.
- Neoadjuvant and perioperative immunotherapy, with ctDNA-guided de-escalation or escalation.
- Microbiome modulation and metabolic reprogramming of the TIME.
- Targeting myeloid cells, Tregs, and stromal elements.
- Strategies to overcome immune-desert and immune-excluded tumors.

**Conclusion**

Cancer immunotherapy works by restoring or redirecting the steps of the Cancer-Immunity Cycle. Checkpoint inhibitors release brakes on existing T cells, cellular therapies and T-cell engagers supply or redirect effector cells, and vaccines, oncolytic viruses, and cytokines amplify antigen presentation and activation. Efficacy is shaped by tumor antigenicity, the immune microenvironment, and tumor-intrinsic resistance mechanisms. Biomarkers such as PD-L1, MSI/dMMR, and TMB help but remain imperfect. Safety management of immune-related and cell-therapy toxicities is a core competency, and endpoint interpretation needs awareness of non-proportional hazards and atypical response patterns.

**Related Topics**

- T-cell receptor signaling, co-stimulation, and co-inhibition
- Antigen processing and presentation (MHC class I and II)
- Tumor microenvironment and metabolic immunosuppression
- Immunoediting and mechanisms of immune escape
- Neoantigen prediction and bioinformatics pipelines
- CAR design, gene transfer vectors, and cell manufacturing
- Immune-related adverse events and autoimmunity
- Biomarker development and companion diagnostics
- Clinical trial design for immunotherapy (RECIST, iRECIST, RMST)
- Microbiome–immune interactions in cancer
- Antibody engineering (Fc engineering, bispecific formats)
## Adult Stem Cells and Niches


### Definition and Overview

**Adult stem cells** (also called **somatic** or **tissue-resident stem cells**) are undifferentiated cells found in postnatal tissues that can both **self-renew** and give rise to one or more differentiated cell types of their tissue of residence. Their principal physiological role is to maintain **tissue homeostasis** (replacing cells lost through normal turnover) and to support **repair after injury**.

A **stem cell niche** is the specialized local microenvironment that houses stem cells and regulates their number, quiescence, self-renewal, and differentiation. The concept was introduced by Ray Schofield in 1978 for hematopoietic stem cells and has since been documented across many tissues and organisms.

**Key Points**

- Adult stem cells are typically **multipotent** or **unipotent**, in contrast to pluripotent embryonic stem cells.
- Stem cell behavior is governed by **intrinsic factors** (transcription factors, chromatin state, cell cycle regulators) and **extrinsic niche signals** (cell-cell contacts, secreted factors, extracellular matrix, mechanical forces, oxygen tension, innervation, and systemic cues).
- Tissues differ greatly in turnover rate, from rapidly renewing (intestinal epithelium, blood, epidermis) to slowly renewing (skeletal muscle, brain, liver in the absence of injury).
- Stem cells can be **quiescent** (reversibly non-dividing), **slow-cycling**, or **actively cycling**, and many tissues contain both reserve and active stem cell pools.
- Stem cell identity is defined **functionally** (self-renewal plus multilineage output in vivo, ideally by transplantation or lineage tracing) and not solely by surface markers.

### Defining Properties and Terminology

| Term | Definition |
| --- | --- |
| **Self-renewal** | Division that produces at least one daughter cell with the same developmental potential as the parent |
| **Multipotent** | Can generate several cell types of a lineage (for example, hematopoietic stem cells) |
| **Unipotent** | Generates a single differentiated cell type but retains self-renewal (for example, spermatogonial stem cells) |
| **Progenitor / transit-amplifying cell** | A more committed, rapidly dividing descendant with limited self-renewal that expands the differentiated cell output |
| **Quiescence (G0)** | A reversible, non-proliferative state that protects stem cells from damage and exhaustion |
| **Asymmetric division** | Division yielding two daughters with distinct fates |
| **Symmetric division** | Division yielding two daughters with the same fate (both stem or both differentiating) |
| **Population asymmetry** | Balanced fates at the population level, achieved through stochastic choice among symmetric divisions |
| **Facultative stem cell** | A differentiated or committed cell that can revert to stem-like behavior after injury |

### Niche Components and Functions

#### Cellular and Molecular Constituents

A niche typically comprises several elements that act together:

1. **Supporting (niche) cells**: Stromal cells, endothelial cells, mesenchymal cells, neurons, glia, and differentiated progeny that supply signals (for example, Paneth cells in the intestinal crypt; osteoblasts and perivascular cells in the bone marrow; hair follicle dermal papilla).
2. **Extracellular matrix (ECM)**: Provides anchorage (through integrins), stores growth factors, and transmits mechanical cues.
3. **Soluble and membrane-bound signals**: Wnt, Notch ligands, BMP, Hedgehog, FGF, cytokines (for example, SCF/KITLG, CXCL12), and others.
4. **Physical factors**: Matrix stiffness, geometry, shear stress, and oxygen tension (hypoxic niches are proposed for hematopoietic and some other stem cells, although the extent of hypoxia and its functional necessity are debated). [Inference]
5. **Neural, vascular, and immune inputs**: Sympathetic nerves regulate hematopoietic stem cell mobilization; macrophages, regulatory T cells, and other immune cells influence stem cell behavior in muscle, skin, and hair follicles.
6. **Systemic factors**: Hormones, circulating cytokines, metabolites, and age-associated factors.

#### Niche Functions

- **Maintain stemness**: Prevent differentiation and preserve self-renewal.
- **Regulate quiescence and activation**: Control entry into and exit from the cell cycle.
- **Anchor stem cells**: Retain them in a defined location (for example, through cadherin and integrin adhesion).
- **Orient divisions**: Spindle orientation relative to the niche drives asymmetric outcomes in some systems.
- **Integrate tissue demand**: Couple stem cell output to injury or physiological need.

```mermaid
flowchart TD
    A[Niche: support cells, ECM, vasculature, nerves, immune cells] --> B[Signals: Wnt, Notch, BMP, SCF, CXCL12, mechanical cues]
    B --> C[Adult stem cell: quiescent or cycling]
    C --> D{Division outcome}
    D -->|Self-renewal| C
    D -->|Commitment| E[Progenitor / transit-amplifying cell]
    E --> F[Terminal differentiation]
    F --> G[Mature tissue cells]
    G -->|Feedback signals| A
    H[Injury / systemic cues / aging] --> A
```

### Classical Model Niches

#### *Drosophila* Germline Stem Cell Niches

These invertebrate systems provided the first detailed, in vivo definition of niches.

- **Ovary**: 2–3 germline stem cells (GSCs) contact **cap cells** at the anterior of the germarium. Cap cells secrete **Dpp/BMP (Decapentaplegic)** and Gbb, which activate signaling in the GSC and repress the differentiation gene ***bam* (bag of marbles)**. Daughter cells displaced away from the niche lose this signal, express *bam*, and differentiate (a "cystoblast"). Adhesion by **E-cadherin** anchors GSCs to cap cells.
- **Testis**: GSCs surround the **hub**, a cluster of somatic cells that secrete **Unpaired (Upd)**, activating the **JAK–STAT** pathway in adjacent GSCs and cyst stem cells. GSCs divide with the spindle oriented perpendicular to the hub, so one daughter remains in contact and the other is displaced.

These systems illustrate that niche signals act over a **short range**, allowing a sharp boundary between self-renewal and differentiation.

#### *C. elegans* Germline

The **distal tip cell (DTC)** forms the niche at the gonad tip, using **Notch (GLP-1) signaling** to maintain the proliferative germ cell pool; PUF-family RNA-binding proteins (FBF-1/2) repress differentiation-promoting mRNAs.

#### Mammalian Niches

##### Hematopoietic Stem Cell (HSC) Niche

HSCs reside primarily in the **bone marrow** in adults (fetal liver and spleen contribute during development).

- **Cellular components**: CXCL12-abundant reticular (CAR) cells, leptin receptor-positive (LepR+) perivascular stromal cells, endothelial cells, megakaryocytes, macrophages, osteoblast-lineage cells, and sympathetic nerve-associated cells and glia.
- **Key factors**: **SCF (KITLG)** and **CXCL12** (from perivascular cells) are required for HSC maintenance; other factors include thrombopoietin (TPO), angiopoietin-1, and Notch ligands.
- **Anatomical models**: An earlier model emphasized an **endosteal niche** (near bone surfaces), whereas evidence now emphasizes a **perivascular niche** around sinusoids and arterioles. [Inference] Most current views hold that multiple niches coexist, with quiescent HSCs and active HSCs potentially occupying distinct microenvironments.
- **Mobilization**: G-CSF administration and CXCR4 antagonists (for example, plerixafor) disrupt CXCL12 retention, releasing HSCs into the blood for collection.
- **Clinical relevance**: HSC transplantation is the longest-established stem cell therapy, used for leukemias, lymphomas, and certain inherited blood disorders.

##### Intestinal Stem Cells

The small intestinal epithelium renews roughly every 3–5 days in mice, one of the fastest-renewing tissues.

- **Location**: Crypts of Lieberkühn.
- **Stem cells**: **Crypt base columnar (CBC) cells** marked by **Lgr5** (Barker et al., 2007), interspersed with **Paneth cells**.
- **Niche**: Paneth cells provide **Wnt3, EGF, and Notch ligands (Dll1/Dll4)**, while surrounding mesenchymal cells supply Wnt agonists (R-spondins), BMP antagonists (for example, Noggin, Gremlin), and other factors. A gradient of **Wnt** highest at the crypt base and **BMP** highest at the villus tip organizes proliferation and differentiation along the crypt-villus axis.
- **Progeny**: Transit-amplifying cells divide several times, then differentiate into enterocytes, goblet cells, enteroendocrine cells, and tuft cells.
- **Reserve stem cells**: A quiescent or slow-cycling population (for example, marked by Bmi1 in some studies; the identity and significance of this population remain debated) may replace CBC cells after damage, and differentiated progenitors can dedifferentiate under injury.
- **Organoids**: Sato and Clevers (2009) showed that single Lgr5+ cells cultured in Matrigel with **R-spondin, EGF, and Noggin** form self-organizing crypt-villus organoids ("mini-guts").

##### Epidermal and Hair Follicle Stem Cells

- **Interfollicular epidermis**: Basal layer cells renew the stratified epithelium; models include long-lived stem cells and committed progenitors, with debate over the relative contributions and their hierarchy. [Inference]
- **Hair follicle bulge stem cells**: Located in the **bulge**, marked by **Keratin 15, CD34 (mouse), Sox9, Lgr5, Lgr6**, and others. They cycle with the hair growth cycle (anagen, catagen, telogen). Signals from the **dermal papilla** (Wnt, BMP inhibitors, FGF, and others) trigger activation, while inhibitory BMP signals from the surrounding niche maintain quiescence during telogen.
- **Melanocyte stem cells**: Located in the bulge and hair germ; their loss underlies hair graying in mouse models.

##### Skeletal Muscle Stem Cells (Satellite Cells)

- **Location**: Between the **basal lamina** and sarcolemma of muscle fibers.
- **Markers**: **Pax7** (defining), Pax3 in some muscles, CD34, integrin α7, M-cadherin.
- **State**: Quiescent in resting adult muscle. Injury activates them; they express **MyoD**, proliferate as myoblasts, and differentiate (myogenin, MRF4) and fuse to repair fibers. A fraction returns to quiescence to replenish the stem cell pool.
- **Niche signals**: Notch signaling from the fiber, fibronectin and collagen in the basal lamina, and inputs from fibro-adipogenic progenitors (FAPs), macrophages, and endothelial cells.
- **Disease relevance**: Duchenne muscular dystrophy involves chronic degeneration and, in some models, satellite cell dysfunction; the dystrophin-dependent polarity of satellite cell division is under study.

##### Neural Stem Cells

- **Adult neurogenic niches** (established in rodents): the **subventricular zone (SVZ)** of the lateral ventricles (giving rise to olfactory bulb interneurons via the rostral migratory stream) and the **subgranular zone (SGZ)** of the hippocampal dentate gyrus (giving rise to granule neurons).
- **Cell types**: Radial glia-like (type B in SVZ) neural stem cells → transit-amplifying cells → neuroblasts → neurons.
- **Niche factors**: Vasculature (contact with endothelial cells and the basal lamina), cerebrospinal fluid signals (SVZ), Notch, BMP and Noggin, Shh, Wnt, and neurotransmitters.
- **Human adult neurogenesis**: Its extent, particularly in the adult hippocampus, has been actively debated, with studies reaching different conclusions depending on methods and tissue quality. [Unverified] The degree of ongoing adult neurogenesis in humans is not settled.

##### Mesenchymal Stromal/Stem Cells (MSCs)

MSCs (also called **mesenchymal stromal cells** or skeletal stem cells depending on context) are isolated from bone marrow, adipose tissue, umbilical cord, and other tissues by plastic adherence and surface marker criteria (for example, CD73, CD90, CD105 positive; CD45, CD34, HLA-DR negative per ISCT minimal criteria).

- They can differentiate into osteoblasts, chondrocytes, and adipocytes in vitro, and secrete trophic and immunomodulatory factors.
- Whether cultured MSCs correspond to a single defined stem cell population in vivo is debated; **perivascular cells** (pericytes) and specific skeletal stem cell populations (for example, Gremlin1+ or LepR+ cells, defined by lineage tracing) have been proposed as in vivo counterparts. [Inference]
- Clinical claims for MSC therapy exceed rigorously established evidence in many indications, and approved uses are limited (regulatory status varies by country).

##### Other Adult Stem Cell Systems

| Tissue | Stem/progenitor cells | Notes |
| --- | --- | --- |
| **Liver** | Hepatocytes themselves proliferate after injury; bipotent progenitor (oval) cells in severe injury; Axin2+ pericentral hepatocytes proposed as a source | Debates over the existence of a dedicated stem cell population |
| **Lung** | Basal cells (airway), club cells, alveolar type 2 (AT2) cells (alveolar progenitors) | AT2 cells self-renew and generate AT1 cells |
| **Testis** | Spermatogonial stem cells (SSCs) | Niche formed by Sertoli cells; GDNF/GFRα1–RET signaling |
| **Mammary gland** | Luminal and basal progenitors | Lineage-restricted stem/progenitor cells in adults and multipotent cells during development |
| **Prostate** | Basal and luminal progenitors | Luminal cells can self-sustain in adults |
| **Cornea** | Limbal epithelial stem cells | Located at the corneal limbus; cell therapy using cultured limbal stem cells has regulatory approval in some regions |
| **Heart** | Limited endogenous cardiomyocyte renewal (about 1% per year in young adults, declining with age, by carbon-14 dating) | Claims of adult cardiac stem cells have been largely not reproduced; the field revised many earlier claims |
| **Kidney** | Tubular epithelial cells, with repair via dedifferentiation and proliferation | No clear dedicated adult stem cell population in mammals |
| **Dental pulp, periodontal ligament** | Dental stem cells | Investigated for tooth and bone repair |

### Regulatory Mechanisms

#### Intrinsic Regulators

- **Transcription factors**: Lineage-specific factors (Pax7 for satellite cells, Lgr5-associated Wnt targets such as Ascl2 in intestinal stem cells, GATA2, RUNX1, and HOXB4 in HSCs).
- **Chromatin regulators**: **Polycomb group** proteins (Bmi1, EZH2) repress differentiation and cell cycle inhibitor genes (for example, *Ink4a/Arf*); DNA methylation (DNMT3A mutations are frequent in age-related clonal hematopoiesis), TET2, and histone modifiers.
- **Cell cycle regulators**: p21, p27, p57, and p16^INK4a modulate quiescence and senescence.
- **RNA regulation and translation**: RNA-binding proteins and microRNAs; HSCs maintain low protein synthesis rates, and both increased and decreased translation impair function.
- **Metabolism**: Quiescent HSCs rely more on glycolysis and fatty acid oxidation; mitochondrial quality control, autophagy, and reactive oxygen species (ROS) levels are influential.
- **DNA damage response**: Protects genomic integrity, and quiescence limits replication stress but relies on error-prone repair.

#### Extrinsic Regulators

| Pathway/factor | Typical role in adult stem cells |
| --- | --- |
| **Wnt/β-catenin** | Maintenance of intestinal, hair follicle, and other epithelial stem cells |
| **Notch** | Stem cell maintenance vs. differentiation; quiescence in satellite cells and neural stem cells |
| **BMP** | Often promotes quiescence or differentiation (intestinal villus, hair follicle, neural niche) |
| **Hedgehog** | Regulates neural, hair follicle, and other stem cells |
| **SCF/KIT, CXCL12/CXCR4** | HSC maintenance and retention |
| **TGF-β** | Quiescence of HSCs and others |
| **FGF, EGF, IGF** | Proliferation and growth |
| **Hippo/YAP–TAZ** | Mechanosensitive control of stem cell proliferation and regeneration (for example, intestine, liver, skin) |
| **Integrin/ECM signaling** | Anchorage and mechanotransduction |

#### Modes of Division and Fate Control

Adult stem cells use both asymmetric and symmetric strategies depending on the tissue and context. Examples include:

- **Invariant asymmetry** (the *Drosophila* germline; classic example).
- **Population asymmetry with neutral competition** (mouse intestinal crypts and epidermis in many lineage tracing studies): stem cells are equivalent and compete for niche space, so over time crypts become clonal ("neutral drift").
- **Immortal strand hypothesis** (Cairns, 1975): proposes that stem cells selectively retain template DNA strands to limit replication-induced mutations. Evidence is mixed and the hypothesis remains controversial. [Unverified/Debated]

**Key Points**

- Neutral drift dynamics can be modeled as a stochastic process in which clone sizes follow characteristic distributions; quantitative lineage tracing provides estimates of stem cell number and division rates.
- Symmetry of outcomes does not equate to symmetry of division: fate can be determined after division by niche access. [Inference]

### Plasticity, Injury Response, and Dedifferentiation

Adult stem cell systems show **plasticity** when injured:

- **Reserve and facultative stem cells**: In the intestine, secretory and enterocyte progenitors can dedifferentiate to replace lost Lgr5+ cells after irradiation or ablation.
- **Airway**: Club cells and other secretory cells can dedifferentiate into basal stem cells after basal cell loss.
- **Liver**: Hepatocytes and biliary cells can transdifferentiate under specific chronic injury conditions.
- **Regeneration versus repair**: Some tissues regenerate functionally, whereas others repair with **fibrosis**, in which case stem cell function and niche integrity are altered.

This plasticity blurs the classical hierarchy between stem and differentiated cells, and it suggests that "stemness" can be a **state** conferred by niche signals and context rather than a fixed cell identity. [Inference]

### Aging of Adult Stem Cells and Niches

Aging affects both stem cells and their niches:

- **Reduced regenerative capacity**: Slower muscle repair, impaired wound healing, and decreased hematopoietic output in older individuals.
- **HSC aging**: Increase in HSC number but decline in function per cell; **myeloid-biased** differentiation, reduced lymphoid output, DNA damage accumulation, epigenetic drift, and loss of polarity.
- **Clonal hematopoiesis**: Age-related expansion of blood cell clones bearing somatic mutations (commonly in *DNMT3A*, *TET2*, and *ASXL1*), associated with increased risk of hematologic malignancy and cardiovascular disease (associations demonstrated in population studies; causal mechanisms are still under investigation).
- **Muscle stem cell aging**: Decreased quiescence maintenance, increased senescence in some populations, and altered niche signaling (for example, changes in Notch and FGF2 signaling).
- **Systemic influences**: **Heterochronic parabiosis** experiments (joining the circulation of young and old mice) suggested that young blood factors can enhance aged tissue function and old blood can be detrimental; specific factors (for example, GDF11) have been proposed but their effects and identities have been contested. [Unverified for many candidate factors]
- **Inflammaging**: Chronic low-grade inflammation impairs stem cell function.
- **Senescent cells** in the niche secrete the **senescence-associated secretory phenotype (SASP)**, which can affect neighboring stem cells.

### Stem Cells and Cancer

- **Cell of origin**: Mutations in stem or progenitor cells can initiate cancers; because stem cells are long-lived, they can accumulate mutations. In mouse models, activating *Apc* (Wnt pathway) mutations in Lgr5+ intestinal stem cells efficiently produces adenomas.
- **Cancer stem cell (CSC) model**: Proposes that some tumors are organized hierarchically with a subset of tumor-initiating cells sustaining growth. Evidence is strong for certain leukemias and in some solid tumors, whereas other tumors show more plastic, dynamic hierarchies; the model's generality is debated. [Inference]
- **Niche co-option**: Tumor cells can hijack niche signals or remodel the niche (for example, leukemia cells altering the bone marrow niche).
- **Therapy resistance**: Quiescence and DNA repair capacity in stem-like cells contribute to resistance to certain therapies.

### Experimental Approaches

| Approach | Purpose |
| --- | --- |
| **Lineage tracing** (Cre-lox with inducible CreER, multicolor reporters such as Confetti/Brainbow, CRISPR barcodes) | Determine in vivo fate, clonal dynamics, and stem cell hierarchies |
| **Transplantation assays** | Test self-renewal and multilineage reconstitution (for example, serial transplantation of HSCs, limiting dilution analysis) |
| **Flow cytometry and FACS** | Prospective isolation using surface markers and reporter alleles |
| **Ablation** (for example, diphtheria toxin receptor) | Test the necessity of a cell type or the capacity for replacement |
| **Organoid culture** | In vitro culture of stem cells with niche factors (intestine, stomach, liver, pancreas, mammary, lung, others) |
| **Intravital imaging** | Track stem cell behavior in live animals (for example, hair follicle, skin, intestine, bone marrow) |
| **Single-cell RNA-seq and multiomics** | Map heterogeneity, states, and differentiation trajectories |
| **Spatial transcriptomics** | Reveal niche architecture and cell-cell neighborhoods |
| **Conditional gene knockout** | Test niche factor requirements (for example, deleting *Scf* or *Cxcl12* from specific niche cells) |
| **Engineered niches and biomaterials** | Test the effect of stiffness, ligands, and geometry (hydrogels, micropatterning) |

**Example**

A conceptual intestinal organoid establishment protocol (parameters vary; consult current protocols):

```plaintext
1. Isolate small intestinal crypts by incubating tissue in a chelating
   buffer (EDTA) and mechanical agitation; filter to enrich crypts.
2. Embed crypts (or sorted Lgr5+ cells) in basement membrane extract
   (for example, Matrigel) domes.
3. Overlay with basal medium supplemented with EGF, Noggin, and
   R-spondin ("ENR" medium); add a ROCK inhibitor and Wnt agonist
   or Wnt3a conditioned medium for single-cell seeding.
4. Culture at 37 C; observe cyst formation within about a day and
   crypt-like budding within several days.
5. Passage every ~5-7 days by mechanical or enzymatic disruption.
6. Characterize by markers (Lgr5, Olfm4 for stem cells; Muc2, ChgA,
   Lyz for differentiated types) and morphology.
```

**Output**

Expected outcome: self-renewing epithelial organoids with a central lumen containing shed cells and budding crypt domains harboring stem cells and Paneth cells. Withdrawal of Wnt agonists (R-spondin) or addition of BMP promotes differentiation, illustrating dependence on niche-mimicking signals. Reproducibility depends on matrix batch, growth factor activity, and donor variability.

### Clinical and Translational Aspects

**Key Points**

- **Hematopoietic stem cell transplantation (HSCT)**: The most established application, using bone marrow, mobilized peripheral blood, or cord blood; graft-versus-host disease and donor matching are major issues.
- **Epithelial stem cell therapies**: Cultured epidermal autografts for severe burns, and gene-corrected epidermal stem cell sheets for epidermolysis bullosa (reported in a small number of patients); limbal stem cell transplantation for corneal disease.
- **Gene therapy in HSCs**: Ex vivo modification of autologous HSCs (lentiviral or CRISPR-based) for hemoglobinopathies and immunodeficiencies has reached clinical use in some countries.
- **Regenerative strategies**: Approaches include activating endogenous stem cells (small molecules, growth factors), transplanting cultured cells, and engineering niches; efficacy in most indications remains under investigation.
- **Regulation and unproven interventions**: Unregulated stem cell clinics offering unproven treatments are a documented safety concern; therapy claims should be evaluated against controlled clinical evidence.

### Comparison with Embryonic and Induced Pluripotent Stem Cells

| Feature | Adult stem cells | ESCs | iPSCs |
| --- | --- | --- | --- |
| Potency | Multipotent/unipotent | Pluripotent | Pluripotent |
| Source | Adult tissues | Blastocyst ICM | Reprogrammed somatic cells |
| In vivo persistence | Yes (defined niche) | Transient embryonic state | Artificial (in vitro) |
| Culture | Often difficult to maintain; organoids improve this for some tissues | Extensive expansion | Extensive expansion |
| Tumor risk after transplantation | Generally lower | Teratoma risk | Teratoma risk |
| Immune compatibility | Autologous possible | Allogeneic | Potentially autologous |
| Ethical concerns | Low | Embryo destruction | Lower |

### Limitations and Open Questions

- **Identification**: Markers vary between species, tissues, states, and injury contexts, and no universal adult stem cell marker exists.
- **Culture**: Many adult stem cells are hard to expand in vitro while preserving function (HSCs being a prominent example), though progress with defined conditions and organoids continues.
- **Niche complexity**: The relative contributions of multiple niche cell types and signals are still being resolved in many tissues.
- **Human relevance**: Much of the mechanistic work derives from mouse and *Drosophila*; human tissues differ in size, lifespan, and turnover, so extrapolation should be cautious.
- **Stem cell number and clonal dynamics** in aging and disease remain active research areas.
- **Therapeutic translation**: Restoring niche function, reversing stem cell aging, and safely expanding stem cells are major challenges.

### Conclusion

Adult stem cells sustain tissue renewal and repair throughout life, and their behavior is inseparable from the niches that host them. Niches integrate cellular, molecular, mechanical, and systemic cues to control quiescence, self-renewal, and differentiation, as revealed by classical *Drosophila* germline systems and by mammalian intestinal, hematopoietic, epidermal, muscle, and neural niches. The picture emerging from lineage tracing, single-cell profiling, and organoid culture is one of dynamic, plastic systems in which stemness can be a context-dependent state, and in which aging, injury, and cancer reshape both stem cells and niches. Understanding these principles underlies current therapies such as hematopoietic stem cell transplantation and guides efforts to enhance regeneration and treat degenerative disease and cancer.

### Related Topics

- Embryonic stem cells and pluripotency
- Induced pluripotent stem cells and direct reprogramming
- Hematopoiesis and the blood lineage hierarchy
- Regeneration and blastema formation
- Wnt, Notch, and Hippo signaling in tissue homeostasis
- Organoids and tissue engineering
- Aging, senescence, and clonal hematopoiesis
- Cancer stem cells and tumor heterogeneity
- Asymmetric cell division and spindle orientation
- Extracellular matrix and mechanotransduction
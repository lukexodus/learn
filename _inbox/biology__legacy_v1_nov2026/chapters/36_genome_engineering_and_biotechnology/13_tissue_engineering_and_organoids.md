## Tissue Engineering and Organoids


### Overview

**Tissue engineering** is the construction of functional living tissue by combining cells, scaffolds or matrices, and biochemical and physical signals. Its goals are to replace or repair damaged tissue, to provide human-relevant models of tissue function and disease, and to supply platforms for drug testing. **Organoids** are three-dimensional, self-organizing cell assemblies, derived from stem cells or tissue progenitors, that recapitulate aspects of the cellular composition, spatial organization, and function of an organ.

The two fields overlap but differ in emphasis:

- **Tissue engineering** is typically *engineered from the top down*: cells are seeded onto designed scaffolds or printed into defined architectures, with geometry and mechanical properties specified by the engineer.
- **Organoid technology** is typically *self-organized from the bottom up*: a stem cell population, given appropriate cues, undergoes patterning and morphogenesis with limited external instruction.
- **Convergent approaches** combine both, for example by seeding organoid-forming cells into patterned hydrogels, bioprinting organoids, or placing organoids on microfluidic chips.

Genome engineering connects these fields at several levels:

- **Cell sources:** induced pluripotent stem cells (iPSCs), embryonic stem cells (ESCs), and adult stem cells are all amenable to editing.
- **Reporters and lineage tracing:** knock-in fluorescent reporters and barcodes track differentiation in living tissue.
- **Disease modeling:** isogenic control pairs differing by a single edited variant isolate a mutation's effect.
- **Synthetic morphogenesis:** engineered signaling circuits (for example synthetic Notch receptors) program cells to self-organize.
- **Hypoimmunogenic grafts:** edits to immune-recognition genes aim to reduce rejection of engineered tissue.
- **Functional genomic screens:** CRISPR screens in organoids identify genes controlling development, cancer, and infection.

**Key Points**

- Tissue engineering rests on three pillars, often called the **tissue engineering triad**: cells, scaffolds, and signals (growth factors, mechanical forces, and electrical cues).
- Organoids are not whole organs. They are typically small (micrometers to a few millimeters), lack complete vasculature, immune cells, and innervation, and are usually closer to fetal than adult tissue in maturity [outcomes vary by protocol and tissue].
- The central unsolved engineering challenge for large tissues is **vascularization**: oxygen diffusion in tissue is limited to roughly 100–200 µm from a capillary or surface.
- Most clinically used engineered tissues are thin or avascular (skin, cartilage, cornea) or are acellular scaffolds; thick, vascularized, solid organs have not yet been replaced by engineered constructs.
- Clinical programs and regulatory status change quickly. Statements about specific products and trials reflect the literature at the time of writing and should be checked against current registries and regulator databases.

#### Comparison of Model Systems

| Property | 2D monolayer culture | Organoid | Engineered tissue construct | Animal model |
| --- | --- | --- | --- | --- |
| Dimensionality | Flat | 3D, self-organized | 3D, designed | Whole organism |
| Cellular complexity | Low (often one cell type) | Moderate; several epithelial or lineage cell types | Defined by design; can include several cell types | Highest |
| Human-specific biology | Yes (if human cells) | Yes (if human cells) | Yes (if human cells) | No (species differences) |
| Architecture control | None | Limited; emergent | High; engineered | Native |
| Reproducibility | High | Variable | Moderate to high | Variable (genetics, environment) |
| Throughput | Very high | Medium to high | Low to medium | Low |
| Typical maturity | Often immature | Often fetal-like | Depends on conditioning | Native |

---

### Historical Development

| Year | Milestone |
| --- | --- |
| 1907 | Ross Harrison cultures frog nerve fibers in a lymph clot, establishing tissue culture |
| 1975 | Rheinwald and Green establish serial cultivation of human keratinocytes |
| 1981 | Cultured epidermal autografts used to treat burn patients |
| 1981 | Mouse embryonic stem cells derived |
| 1987 | Term "tissue engineering" is in use following a workshop; the concept is formalized in the late 1980s |
| 1993 | Langer and Vacanti publish a defining overview of tissue engineering in *Science* |
| 1997 | An engineered ear shape on a mouse back (the "Vacanti mouse") draws public attention to cartilage engineering |
| 1998 | Human embryonic stem cells derived |
| 1999–2006 | Engineered bladders implanted in patients, an early example of an engineered hollow organ |
| 2006–2007 | Mouse and human iPSCs reported |
| 2008 | Self-organizing optic cup formed from embryonic stem cells in 3D culture |
| 2009 | Single Lgr5⁺ intestinal stem cells shown to build crypt-villus organoids (Sato and Clevers) |
| 2011 | iPSC- and ESC-derived intestinal organoids; engineered tracheal transplant using a decellularized scaffold reported |
| 2013 | Cerebral organoids described (Lancaster and Knoblich) |
| 2014 | Kidney and lung organoid protocols reported; "organ-on-a-chip" lung model published |
| 2015 | Patient-derived tumor organoid biobanks established |
| 2016–2017 | Organoid models used to study Zika virus effects on neural tissue |
| 2018–2019 | Assembloids (fusions of region-specific organoids) described; embryo-like structures from stem cells reported |
| 2020s | Vascularized and immune-competent organoids, bioprinted tissues, and organoid screens used in drug development; regulatory agencies begin accepting some non-animal methods (for example organ-chips) in drug evaluation |

---

### Core Principles of Tissue Engineering

```mermaid
flowchart TD
    T["Tissue engineering triad"] --> C["Cells"]
    T --> S["Scaffolds and matrices"]
    T --> G["Signals"]
    C --> C1["Primary cells"]
    C --> C2["Adult stem cells"]
    C --> C3["ESCs and iPSCs"]
    S --> S1["Natural polymers"]
    S --> S2["Synthetic polymers"]
    S --> S3["Decellularized matrix"]
    S --> S4["Ceramics and composites"]
    G --> G1["Growth factors and morphogens"]
    G --> G2["Mechanical stimulation"]
    G --> G3["Electrical and perfusion cues"]
```

#### Cell Sources

| Source | Advantages | Limitations |
| --- | --- | --- |
| Primary tissue cells (for example chondrocytes, keratinocytes, hepatocytes) | Mature, native phenotype | Limited expansion; dedifferentiation in culture; donor biopsy required |
| Adult stem cells (mesenchymal stromal cells, intestinal, hematopoietic, epithelial stem cells) | Established protocols; some can be autologous | Limited potency; donor variability; potency declines with age |
| Embryonic stem cells | Pluripotent; unlimited expansion | Allogeneic; ethical constraints in some jurisdictions |
| iPSCs | Pluripotent; patient-matched; editable | Reprogramming and differentiation cost; genomic instability risk; immature derivatives |
| Direct lineage-converted cells | Avoid pluripotent intermediate | Lower yield; limited expansion |
| Immortalized or cell-line sources | Reproducible | Altered physiology; unsuitable for therapy |

#### Scaffolds and Matrices

A scaffold provides a structural template and a microenvironment for cell attachment, migration, and differentiation. Desirable properties include biocompatibility, controlled degradation matched to tissue formation, appropriate stiffness, porosity that supports cell infiltration and nutrient transport, and bioactive cues.

| Material class | Examples | Notes |
| --- | --- | --- |
| Natural polymers | Collagen, fibrin, hyaluronic acid, alginate, chitosan, silk, gelatin (and GelMA) | Bioactive; batch variability; limited mechanical tunability |
| Basement membrane extracts | Matrigel and similar mouse sarcoma-derived products | Widely used for organoids; undefined composition and batch variability; xenogeneic, so unsuited to therapeutic use |
| Synthetic polymers | Polyethylene glycol (PEG), polylactic acid (PLA), polyglycolic acid (PGA), poly(lactic-co-glycolic acid) (PLGA), polycaprolactone (PCL) | Tunable and reproducible; typically lack native bioactivity unless functionalized with adhesion peptides (for example RGD) |
| Decellularized extracellular matrix (dECM) | Decellularized heart, lung, liver, trachea, and tissue-derived hydrogels | Preserves native architecture and cues; incomplete decellularization can trigger immune responses |
| Ceramics and composites | Hydroxyapatite, β-tricalcium phosphate, bioactive glass | Used mainly for bone |
| Engineered protein and peptide hydrogels | Self-assembling peptides, recombinant elastin-like and collagen-like proteins | Defined composition; tunable |
| Cell-secreted matrix and scaffold-free approaches | Cell sheets, spheroids, self-assembled tissue | Avoid scaffold degradation products; mechanically weaker |

#### Mechanical and Biophysical Properties

Cells sense stiffness and force through integrins, focal adhesions, and mechanotransduction pathways such as YAP/TAZ. Matrix stiffness can steer stem-cell fate. Typical elastic moduli differ by orders of magnitude between tissues:

| Tissue | Approximate elastic modulus |
| --- | --- |
| Brain | ~0.1–1 kPa |
| Liver, kidney | ~1–10 kPa |
| Muscle | ~10–15 kPa |
| Pre-calcified bone / osteoid | ~30+ kPa |
| Cortical bone | ~10–20 GPa |

These ranges are approximate and depend on measurement method and tissue state. Scaffold viscoelasticity (stress relaxation) also affects cell spreading, migration, and differentiation, and many natural tissues are viscoelastic rather than purely elastic.

#### Signals: Growth Factors and Culture Environment

- **Morphogens and growth factors:** WNT, BMP, FGF, Hedgehog, Notch, EGF, TGF-β, and retinoic acid pathways are used in defined combinations and doses.
- **Mechanical conditioning:** cyclic stretch (heart, vascular, tendon), compression (cartilage), and fluid shear (vascular, bone) improve maturation.
- **Electrical stimulation:** used for cardiac and skeletal muscle and neural tissue.
- **Oxygen tension:** physiological hypoxia affects differentiation and survival.
- **Bioreactors:** perfusion, rotating-wall, spinner, and stretch bioreactors control nutrient delivery and mechanical forces in 3D culture.

#### Mass Transport and the Diffusion Limit

Oxygen reaches the interior of avascular tissue only by diffusion, so cell survival depends on the balance between diffusion and cellular consumption. For a slab of tissue with constant volumetric oxygen consumption rate $Q$ and oxygen diffusivity $D$, the steady-state oxygen concentration profile is parabolic, and the maximum distance from an oxygen source at which the concentration just reaches zero is:

$$L_{max}=\sqrt{\frac{2DC_0}{Q}}$$

where $C_0$ is the oxygen concentration at the surface. For a sphere (such as a spheroid or organoid) of radius $R$ with the same assumptions, the center concentration reaches zero when:

$$C_0=\frac{QR^2}{6D}\quad\Rightarrow\quad R_{max}=\sqrt{\frac{6DC_0}{Q}}$$

**Example**

```python
import math

# Illustrative parameters (order-of-magnitude values)
D = 2.0e-9        # m^2/s, oxygen diffusivity in tissue/hydrogel
C0 = 0.2          # mol/m^3, approx. dissolved O2 at ~ 150 mmHg in medium (illustrative)

for name, Q in (("low-demand tissue", 0.002), ("moderate", 0.01), ("high-demand (e.g., hepatocytes/cardiac)", 0.05)):
    L = math.sqrt(2 * D * C0 / Q)          # slab
    R = math.sqrt(6 * D * C0 / Q)          # sphere
    print(f"{name:<42} Q={Q:<6} mol/m3/s  slab Lmax = {L * 1e6:6.0f} um   sphere Rmax = {R * 1e6:6.0f} um")
```

**Output**

```text
low-demand tissue                          Q=0.002  mol/m3/s  slab Lmax =    632 um   sphere Rmax =   1095 um
moderate                                   Q=0.01   mol/m3/s  slab Lmax =    283 um   sphere Rmax =    490 um
high-demand (e.g., hepatocytes/cardiac)    Q=0.05   mol/m3/s  slab Lmax =    126 um   sphere Rmax =    219 um
```

The model assumes uniform consumption, no convection, and no Michaelis-Menten saturation of oxygen uptake. Real tissues vary, and measured limits are often cited as roughly 100–200 µm for metabolically active tissue. The key lesson is that required diffusion distance scales as $1/\sqrt{Q}$, so dense, metabolically active constructs such as liver or cardiac tissue need perfusable vasculature at much smaller spacing than the overall construct size.

---

### Fabrication Technologies

#### Scaffold and Construct Fabrication Methods

| Method | Principle | Typical use |
| --- | --- | --- |
| Solvent casting and particulate leaching | Cast polymer with removable porogen | Porous polymer scaffolds |
| Freeze-drying | Ice-crystal templating | Porous collagen and chitosan sponges |
| Electrospinning | Electric field draws polymer solution into nanofibers | Fibrous mats mimicking extracellular matrix; vascular grafts, wound dressings |
| Gas foaming | Gas generation creates pores | Porous scaffolds |
| Decellularization and recellularization | Detergent or perfusion removal of cells, then reseeding | Whole-organ scaffolds in research; trachea, heart valve, and other tissues |
| Cell sheet engineering | Temperature-responsive surfaces release intact cell sheets | Cornea, myocardial patches |
| Microfluidic fabrication and soft lithography | PDMS casting of microchannels | Organ-chips, vascular networks |
| Self-assembly and spheroid aggregation | Cell-driven assembly in low-attachment wells or hanging drops | Spheroids, microtissues, tissue building blocks |

#### 3D Bioprinting

**Bioprinting** deposits cell-laden materials ("bioinks") layer by layer according to a digital design.

| Technique | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Extrusion-based | Pneumatic or mechanical pressure extrudes a continuous filament | Wide material range; high cell density; simple | Shear stress on cells; limited resolution (roughly tens to hundreds of µm) |
| Inkjet / droplet-based | Thermal, piezoelectric, or acoustic ejection of droplets | High speed; low cost | Low viscosity inks only; limited cell density |
| Laser-assisted | Laser-induced forward transfer | High resolution; no nozzle clogging | Cost; complexity |
| Stereolithography and digital light processing (DLP) | Photopolymerization of liquid resin by patterned light | High resolution and speed; complex geometries, including vascular networks | Needs photocrosslinkable materials; light and photoinitiator effects on cells |
| Embedded printing (FRESH, suspended-bath) | Print into a support bath that holds soft inks in place | Prints soft collagen and complex shapes | Bath removal step |
| Sacrificial templating | Print removable channels (for example gelatin, carbohydrate glass) to create perfusable lumens | Vascular channels in thick constructs | Channel size and endothelial lining must be optimized |

**Bioink requirements:** printability (shear-thinning, rapid gelation), cell compatibility, structural fidelity after printing, and support of cell function. Typical materials include alginate, gelatin methacryloyl (GelMA), collagen, fibrin, hyaluronic acid, PEG derivatives, and dECM bioinks.

```mermaid
flowchart LR
    A["Medical imaging or CAD design"] --> B["Slicing and print path"]
    B --> C["Bioink: cells plus hydrogel"]
    C --> D["Bioprinter deposition"]
    D --> E["Crosslinking: ionic, thermal, or photo"]
    E --> F["Maturation in bioreactor"]
    F --> G["Characterization and use"]
```

---

### Vascularization

Vascularization is the most important constraint on engineered tissue size.

| Strategy | Description | Notes |
| --- | --- | --- |
| Pre-vascularization by co-culture | Endothelial cells plus supporting cells (pericytes, fibroblasts, mesenchymal stromal cells) self-assemble into capillary-like networks | Networks must connect to host vessels on implantation (inosculation) |
| Angiogenic factor delivery | Controlled release of VEGF, FGF2, angiopoietin-1, PDGF-BB | Dose and timing matter; leaky or disorganized vessels can result |
| Perfusable channels | Microfluidic or bioprinted channels lined with endothelium | Allows perfusion in vitro |
| Sacrificial and 3D-printed vascular trees | Hierarchical branching designs | Capillary-scale resolution is difficult to print directly |
| Decellularized organ scaffold with intact vascular tree | Recellularized through the native vasculature | Requires complete endothelial coverage to avoid thrombosis |
| In vivo prevascularization | Implant construct, or wrap with vascularized tissue (omentum, arteriovenous loop), to grow vessels | Adds a surgical step |
| In vivo transplantation of organoids | Host vessels infiltrate grafts, for example kidney organoids transplanted under the kidney capsule | Improves maturation; typically xenogeneic in research settings |
| Genetic induction of endothelial programs | Overexpression of transcription factors such as *ETV2* to drive endothelial cell formation in organoids | Research stage |

Capillary-scale vessels are about 5–10 µm in diameter and spaced about 100–200 µm apart in dense tissues, so engineering them across centimeter-scale constructs remains a major challenge.

---

### Organoid Technology

#### Definition and Origin

An organoid is generally defined by several features:

1. It contains **multiple organ-specific cell types**.
2. It shows **self-organization** into structures resembling the organ's architecture.
3. It displays **some organ-specific function**.
4. It originates from **stem or progenitor cells** (or, in tumor organoids, from patient cancer cells).

Organoids are produced from two main origins:

| Origin | Description | Examples |
| --- | --- | --- |
| **Pluripotent stem cell (PSC)-derived** | ESCs or iPSCs are guided by sequential developmental signals through germ layer specification and tissue patterning | Brain, retina, kidney, lung, intestine, liver, stomach, inner ear, heart organoids |
| **Adult stem cell (ASC)-derived** | Tissue-resident stem cells or progenitors are expanded from biopsies in niche-mimicking medium | Intestinal, gastric, colon, liver, pancreas, prostate, mammary, airway, endometrial, and tumor organoids |

```mermaid
flowchart TD
    P["Pluripotent stem cells"] --> L["Germ layer patterning"]
    L --> R["Regional specification with morphogens"]
    R --> A["3D aggregation in matrix or suspension"]
    A --> M["Self-organization and morphogenesis"]
    M --> O["Maturation, 3D architecture, and function"]
    B["Biopsy: adult stem cells or tumor cells"] --> N["Isolation and embedding in extracellular matrix"]
    N --> D["Niche medium: WNT, R-spondin, EGF, Noggin, and others"]
    D --> G["Growth and passaging as organoids"]
```

#### Self-Organization Mechanisms

Organoid formation depends on:

- **Cell sorting** by differential adhesion (cadherin and other adhesion molecule expression), which was proposed in Steinberg's differential adhesion hypothesis.
- **Cell-fate bifurcation** through lateral inhibition (Notch-Delta), reaction-diffusion mechanisms (Turing-type patterning), and morphogen gradients.
- **Symmetry breaking** and spontaneous polarity establishment, including apical-basal polarity of epithelia.
- **Mechanical forces** such as tension, compression, and buckling that drive lumen formation and folding.
- **Stem cell niche signaling** that maintains a stem-cell compartment alongside differentiating progeny.

#### Intestinal Organoids: The Canonical Adult Stem Cell Model

Intestinal organoids grown from Lgr5⁺ stem cells recapitulate crypt-villus-like architecture. A typical culture medium contains factors that mimic the niche:

| Component | Role |
| --- | --- |
| R-spondin 1 | Potentiates WNT signaling (stabilizes Frizzled/LRP receptors) and supports stem-cell maintenance |
| Noggin | BMP inhibitor; maintains stemness |
| EGF | Proliferation |
| WNT3A or WNT surrogates | Stem-cell self-renewal in some tissues |
| A83-01 (TGF-β inhibitor), SB202190 (p38 inhibitor), nicotinamide, N-acetylcysteine, B27 | Support long-term culture |
| Basement membrane extract (for example Matrigel) | 3D support; laminin-rich |

Organoids are passaged by mechanical or enzymatic disruption and re-embedding, and can be expanded for months to years with stable karyotype in many reports.

#### PSC-Derived Organoid Protocols (Simplified)

| Organoid | Key steps and signals (illustrative) | Typical features and limits |
| --- | --- | --- |
| **Cerebral (brain) organoids** | Embryoid body formation; neural induction (often dual SMAD inhibition); embedding in matrix; long-term culture in spinning or orbital shaker | Cortical-like layers and diverse neural cell types; no vasculature; variability; maturation takes months; necrotic cores in large organoids |
| **Region-specific brain organoids** | Patterning with WNT, SHH, FGF, or retinoic acid modulators (for example cortical, midbrain, hypothalamic, spinal cord) | Better reproducibility than unguided protocols; enable assembloid fusion |
| **Optic cups / retinal organoids** | Neural retina induction with BMP and WNT modulation; long culture | Laminated retina with photoreceptors; no native RPE interface unless co-cultured |
| **Intestinal organoids (PSC-derived)** | Definitive endoderm (Activin A), hindgut patterning (WNT3A, FGF4), then 3D culture | Contain epithelium and mesenchyme; fetal-like |
| **Kidney organoids** | Primitive streak (WNT activation, for example CHIR99021), intermediate mesoderm, nephron progenitors, 3D or air-liquid interface culture | Nephron-like structures; limited vasculature; fetal-like maturity; some off-target cell types |
| **Lung and airway organoids** | Anterior foregut endoderm, then lung specification (NKX2-1⁺), then alveolar or airway differentiation | Alveolar organoids from AT2 cells; infection modeling |
| **Liver organoids** | Endoderm to hepatic specification; co-culture with endothelial and mesenchymal cells | Cells often resemble fetal hepatocytes; incomplete adult metabolic function |
| **Pancreatic and islet organoids** | Stepwise differentiation through pancreatic progenitors | Endocrine cell clusters; maturation challenging |
| **Cardiac organoids** | Mesoderm induction (WNT modulation), cardiac specification, 3D culture; self-assembling "cardioids" with chambers in some protocols | Beating and chamber-like; immature |
| **Inner-ear organoids** | Stepwise BMP and FGF modulation with a non-neural ectoderm route | Hair-cell-like cells; research tool |

#### Tumor Organoids

Patient-derived tumor organoids (PDOs) are grown from surgical or biopsy specimens and preserve many genomic and histologic features of the original tumor in numerous reports. Applications include:

- **Living biobanks:** collections of tumor organoids from many patients and cancer types.
- **Drug-sensitivity testing:** correlation between organoid drug response and patient clinical response has been reported in several studies, although predictive value varies by cancer type and study design and prospective validation is ongoing [Inference].
- **Mechanistic studies:** identification of resistance mechanisms and tumor-microenvironment interactions through co-culture with immune cells, fibroblasts, or endothelial cells.
- **Engineered cancer models:** CRISPR editing of normal organoids (for example introducing *APC*, *KRAS*, *TP53*, and *SMAD4* mutations stepwise in colon organoids) to model tumor progression.

Limitations include variable establishment rates, overgrowth of normal cells in some samples, absence of native stroma and immune cells unless added, and the use of Matrigel.

#### Assembloids and Higher-Order Models

- **Assembloids:** separately differentiated, region-specific organoids fused to study cell migration and circuit formation (for example cortical-striatal or cortical-spinal-muscle assembloids, and interneuron migration from ventral to dorsal forebrain organoids).
- **Organoid-immune and organoid-microbiome co-cultures:** incorporate T cells, macrophages, or microbes to model inflammation, infection, or host-pathogen interaction.
- **Organoids with enteric nervous system:** co-development of neural crest-derived enteric neurons in intestinal organoids.
- **Embryo models:** gastruloids, blastoids, and other stem-cell-based embryo-like structures study early development and raise distinct ethical questions.

#### Limitations of Organoids

| Limitation | Details | Approaches |
| --- | --- | --- |
| Immaturity | Fetal-like transcriptional and functional state | Extended culture, transplantation, mechanical or electrical stimulation, metabolic conditioning |
| Heterogeneity and variability | Variation between lines, batches, and individual organoids | Defined media, guided differentiation, standardized protocols, automation, patterning with microwells or bioprinting |
| Lack of vasculature | Necrotic cores, limited size | Co-culture with endothelial cells, microfluidic perfusion, transplantation, slicing (air-liquid interface cultures) |
| Missing cell types | Immune cells, microglia, nerves, stroma often absent | Co-cultures, assembloids, ETV2 or other transgene induction, tissue-specific protocols |
| Undefined matrices | Matrigel is a tumor-derived mixture with batch variability and xenogeneic components | Synthetic and defined hydrogels (PEG, peptide-based, recombinant proteins) |
| Limited cell-type-appropriate architecture | Often inverted or closed lumens (apical-in), no continuous flow | Apical-out organoids, 2D monolayers from dissociated organoids, microfluidic chips |
| Scalability | Imaging and analysis difficulty, large-scale culture | Microwell arrays, automated liquid handling, high-content imaging |

---

### Organ-on-a-Chip and Microphysiological Systems

**Organ-on-a-chip (OoC)** devices use microfluidic channels and compartments lined with living cells to recreate tissue-tissue interfaces, fluid flow, and mechanical forces. Microphysiological systems (MPS) include chips, perfused tissues, and linked multi-organ platforms.

| Feature | Purpose |
| --- | --- |
| Microchannels with controlled flow | Shear stress for endothelium; nutrient and waste exchange |
| Porous membrane between channels | Co-culture of epithelium and endothelium (for example lung alveolus-capillary, gut, kidney proximal tubule, blood-brain barrier) |
| Mechanical actuation | Cyclic stretch mimicking breathing or peristalsis |
| Integrated sensors | Transepithelial electrical resistance (TEER), oxygen, pH, and impedance monitoring |
| Multi-organ connection | Study of inter-organ drug metabolism and toxicity ("body-on-a-chip") |

Organoids and chips can be combined (for example intestinal organoid-derived epithelium on a chip with flow). Regulatory agencies have taken steps to accept qualified non-animal methods (including organ-chips) in some drug development contexts, but acceptance depends on context of use and validation.

**Transepithelial electrical resistance (TEER)** is a standard barrier-integrity readout. The corrected value for a cell layer is:

$$TEER = (R_{total}-R_{blank})\times A$$

where $R_{total}$ is the measured resistance with cells, $R_{blank}$ is the resistance of the insert without cells, and $A$ is the membrane area, giving units of $\Omega\cdot\text{cm}^2$.

**Example**

```python
def teer(r_total_ohm, r_blank_ohm, area_cm2):
    return (r_total_ohm - r_blank_ohm) * area_cm2

# Illustrative values for a 24-well insert (area ~0.33 cm^2)
area = 0.33
samples = {
    "Day 2 (immature barrier)": (180, 120),
    "Day 7 (maturing)":         (650, 120),
    "Day 14 (tight barrier)":   (2200, 120),
}
for label, (r_total, r_blank) in samples.items():
    print(f"{label:<26} TEER = {teer(r_total, r_blank, area):8.1f} ohm*cm^2")
```

**Output**

```text
Day 2 (immature barrier)   TEER =     19.8 ohm*cm^2
Day 7 (maturing)           TEER =    174.9 ohm*cm^2
Day 14 (tight barrier)     TEER =    686.4 ohm*cm^2
```

Values are illustrative. Real TEER depends on cell type, temperature, medium, and electrode geometry, and it is a relative indicator rather than an absolute standard.

---

### Genome Engineering in Tissue Engineering and Organoids

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 360" width="860" height="360" role="img" aria-labelledby="ge-title">
<title id="ge-title">Genome Engineering Workflow for Organoids (svg_diagram)</title>
<text x="430" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Genome Engineering Workflow for Organoids (svg_diagram)</text>
<rect x="20" y="60" width="150" height="90" rx="10" fill="none" stroke="#3b82f6" stroke-width="2" />
<text x="95" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">1. Cell source</text>
<text x="95" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Patient iPSCs or</text>
<text x="95" y="127" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">adult stem cells</text>
<line x1="170" y1="105" x2="205" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#ge-arrow)" />
<rect x="205" y="60" width="150" height="90" rx="10" fill="none" stroke="#22c55e" stroke-width="2" />
<text x="280" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">2. Genome edit</text>
<text x="280" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">CRISPR RNP, base or</text>
<text x="280" y="127" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">prime editing</text>
<line x1="355" y1="105" x2="390" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#ge-arrow)" />
<rect x="390" y="60" width="150" height="90" rx="10" fill="none" stroke="#f97316" stroke-width="2" />
<text x="465" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">3. Clonal QC</text>
<text x="465" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Genotype, karyotype,</text>
<text x="465" y="127" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">off-target screen</text>
<line x1="540" y1="105" x2="575" y2="105" stroke="currentColor" stroke-width="2" marker-end="url(#ge-arrow)" />
<rect x="575" y="60" width="150" height="90" rx="10" fill="none" stroke="#a855f7" stroke-width="2" />
<text x="650" y="88" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">4. Differentiate</text>
<text x="650" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Organoid or engineered</text>
<text x="650" y="127" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">tissue formation</text>
<line x1="650" y1="150" x2="650" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#ge-arrow)" />
<rect x="500" y="195" width="300" height="90" rx="10" fill="none" stroke="#ef4444" stroke-width="2" />
<text x="650" y="223" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">5. Readouts and use</text>
<text x="650" y="245" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Isogenic comparison, imaging, scRNA-seq,</text>
<text x="650" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">drug testing, screens, transplantation</text>

<text x="215" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Edits can also be added after</text>

<text x="215" y="258" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">organoid formation (for example by</text>

<text x="215" y="276" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">electroporation or viral delivery)</text>

<text x="430" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Isogenic controls differ by a single defined edit, isolating its effect from genetic background</text>

</svg>

| Application | Approach | Example |
| --- | --- | --- |
| **Isogenic disease models** | Correct a patient mutation or introduce it into a healthy line | Cystic fibrosis: CFTR repair in intestinal organoids with functional swelling assays (forskolin-induced swelling) as readout |
| **Cancer progression models** | Sequential introduction of driver mutations | Stepwise *APC*, *KRAS*, *TP53*, *SMAD4* edits in human colon organoids |
| **Reporter and lineage tracing lines** | Knock-in of fluorescent proteins or barcodes at lineage-specific loci | Visualizing stem-cell dynamics or neuron subtype emergence |
| **Genome-wide and focused screens** | Pooled CRISPR knockout, CRISPRi, or CRISPRa in organoids with FACS or imaging readouts | Identifying regulators of differentiation, tumor suppressors, or viral entry factors |
| **Transcription factor programming** | Inducible overexpression of lineage factors (for example *NGN2* for neurons, *ETV2* for endothelium, *MYOD1* for muscle) | Rapid generation of neurons or vascular cells and vascularization of organoids |
| **Synthetic morphogenesis** | Engineered receptors and gene circuits (for example synthetic Notch, cadherin expression programs) instruct cell sorting and patterning | Programmed multicellular patterning in engineered cell collectives |
| **Hypoimmunogenic grafts** | Knockout of *B2M* and *CIITA* and expression of immune-evasion proteins (for example CD47, HLA-E) | Aim to reduce rejection of allogeneic engineered tissue |
| **Safety switches** | Inducible caspase-9 or suicide genes | Allow elimination of grafted cells if problems arise |
| **Gene therapy in organoids** | Testing AAV or lipid nanoparticle delivery, base editors, or prime editors in human tissue models | Evaluating on-target efficiency and cell-type tropism |
| **Humanized animal models** | Transplanting engineered human organoids into immunodeficient mice | Human liver, kidney, or intestinal tissue in vivo for maturation and drug testing |

Practical considerations when editing organoid-forming cells include delivery (electroporation of ribonucleoprotein complexes is common for stem cells), clonal isolation from single cells (which is stressful for stem cells, often requiring ROCK inhibitor), screening for on-target large deletions and chromosomal abnormalities, and monitoring *TP53* status because double-strand breaks can select for p53-deficient cells in some stem cell contexts.

---

### Characterization and Analysis

| Category | Methods |
| --- | --- |
| Morphology and architecture | Brightfield and confocal or light-sheet imaging; tissue clearing (for example CLARITY, iDISCO); histology; electron microscopy |
| Cell composition | Immunostaining; flow cytometry; single-cell and single-nucleus RNA sequencing; spatial transcriptomics; mass cytometry (CyTOF) |
| Fidelity to native tissue | Comparison of transcriptomes and epigenomes to fetal and adult reference atlases (for example Human Cell Atlas) |
| Function | Electrophysiology and multielectrode arrays (neural and cardiac); calcium imaging; contractility; barrier function (TEER, permeability); secretion assays (insulin, albumin, urea); forskolin-induced swelling (CFTR) |
| Viability and metabolism | Live/dead staining; ATP assays; oxygen sensors; metabolomics |
| Mechanical properties | Rheometry, atomic force microscopy, tensile or compression testing |
| Genomic integrity | Karyotyping, whole-genome sequencing, targeted sequencing of edited loci |
| Reproducibility metrics | Batch-to-batch comparison across lines, differentiation runs, and sites |

Organoid size and growth are often summarized by growth rate. A simple exponential growth model for organoid volume $V$ gives:

$$V(t)=V_0e^{kt},\qquad t_{d}=\frac{\ln 2}{k}$$

where $k$ is the growth rate constant and $t_d$ is the doubling time. Growth saturates once diffusion limits are reached, so logistic or Gompertz models are more realistic at later stages.

---

### Applications

```mermaid
flowchart TD
    A["Tissue engineering and organoids"] --> B["Basic biology"]
    A --> C["Disease modeling"]
    A --> D["Drug discovery and toxicology"]
    A --> E["Personalized medicine"]
    A --> F["Regenerative therapy"]
    B --> B1["Development and morphogenesis"]
    C --> C1["Genetic disease"]
    C --> C2["Infection"]
    C --> C3["Cancer"]
    D --> D1["Efficacy and safety screening"]
    E --> E1["Patient-derived drug testing"]
    F --> F1["Transplantable tissues"]
```

#### Developmental Biology and Basic Research

Organoids permit study of human development, which is otherwise difficult to observe, including neural tube and cortical development, intestinal crypt-villus formation, and nephrogenesis. Species differences (for example in cortical expansion) can be studied directly by comparing human with non-human primate organoids.

#### Infectious Disease Modeling

| Pathogen | Organoid or tissue model | Insight |
| --- | --- | --- |
| Zika virus | Cerebral organoids | Infection of neural progenitors and reduced organoid growth, consistent with microcephaly |
| SARS-CoV-2 | Lung, airway, intestinal, kidney, and vascular models | Cell-type tropism and entry factors (ACE2, TMPRSS2) and antiviral testing |
| Rotavirus and norovirus | Intestinal organoids | Replication in human intestinal epithelium; tests of antivirals |
| *Cryptosporidium* | Intestinal organoids and airway cultures | Life-cycle support in 3D human epithelium |
| *Helicobacter pylori* | Gastric organoids | Epithelial responses and effects on stem cell function |
| Influenza | Airway organoids | Strain-specific infection and drug response |

#### Genetic Disease Modeling

- **Cystic fibrosis:** rectal and intestinal organoids from patients swell in response to forskolin when CFTR is functional. This assay has been used to test the response of rare CFTR variants to modulator drugs and has entered clinical decision-making research in several countries.
- **Neurodevelopmental disorders:** brain organoids from patients with microcephaly, autism-associated variants, or Rett syndrome show altered progenitor dynamics and network activity.
- **Polycystic kidney disease:** kidney organoids form cysts when *PKD1* or *PKD2* are mutated.
- **Liver disease:** liver organoids model alpha-1 antitrypsin deficiency, Alagille syndrome, and other conditions.
- **Retinal degeneration:** retinal organoids from patients show photoreceptor defects.

#### Cancer Research and Precision Oncology

Tumor organoid biobanks and co-culture models of tumor and immune cells support drug testing, immunotherapy studies (including T-cell killing assays and CAR T cell evaluation), and identification of resistance mechanisms. Clinical trials evaluating whether organoid drug sensitivity can guide therapy selection are ongoing, and their utility is not yet broadly established [Inference].

#### Drug Discovery and Toxicology

- **Efficacy screening** in human disease-relevant tissue models.
- **Toxicity testing:** liver organoids and chips for drug-induced liver injury; cardiac tissues for arrhythmia risk; kidney and intestinal models for nephro- and enterotoxicity; neural organoids for developmental neurotoxicity.
- **Pharmacokinetic modeling:** multi-organ chips for absorption, distribution, metabolism, and excretion studies.
- **Reduction of animal use:** regulators and funders have expressed interest in human-relevant non-animal methods, while formal qualification and context-of-use validation are still needed.

#### Regenerative Medicine

| Tissue | Engineering approach | Status (as of the literature reviewed) |
| --- | --- | --- |
| **Skin** | Cultured keratinocyte sheets; bilayered constructs with dermal and epidermal layers; genetically corrected epidermal stem cells | Approved products exist for burns and chronic wounds; gene-corrected epidermal grafts were used in epidermolysis bullosa, including early compassionate-use cases |
| **Cartilage** | Autologous chondrocyte implantation, sometimes on scaffolds | Approved procedures for knee cartilage defects |
| **Cornea and ocular surface** | Cultured limbal epithelial stem cell sheets; iPSC-derived corneal cells | Approved or clinical products in some regions; iPSC approaches are early clinical |
| **Bone** | Scaffold (ceramic, polymer) plus mesenchymal cells or growth factors such as BMP-2; 3D-printed patient-specific implants | Clinically used bone graft substitutes; cell-laden engineered bone is more limited |
| **Blood vessels and vascular grafts** | Decellularized or tissue-engineered vascular grafts; small-diameter grafts remain difficult | Early clinical use of acellular engineered vessels for hemodialysis access and other indications |
| **Trachea and airway** | Decellularized or synthetic scaffolds (with or without cells) | Early compassionate-use cases; some produced serious complications, and the approach is now regarded with caution |
| **Bladder** | Collagen or PGA scaffolds seeded with urothelial and muscle cells | Early clinical cases; long-term results mixed |
| **Heart valves and cardiac patches** | Decellularized valves; iPSC-derived cardiomyocyte sheets or patches | Valves in clinical use or trials; cardiac patches early clinical |
| **Liver** | Hepatocyte transplantation; liver organoids and engineered liver tissue | Hepatocyte transplantation is limited by cell supply and engraftment; engineered liver tissue is preclinical to early clinical |
| **Pancreatic islets** | Stem-cell-derived islet-like clusters, sometimes encapsulated or immune-evasive | Early clinical studies for type 1 diabetes |
| **Intestine and kidney** | Organoid-derived epithelium and engineered tissue | Largely preclinical; some first-in-human studies of organoid-derived epithelium for inflammatory bowel conditions are being explored |
| **Nerve and spinal cord** | Conduits and scaffolds with growth factors or cells | Nerve conduits clinically available for short gaps; spinal cord approaches are early clinical |

Whole solid organs (heart, liver, kidney, lung) have not been successfully replaced with engineered equivalents. Related approaches include **xenotransplantation** using gene-edited pig organs and **blastocyst complementation** (growing human cells in animal embryos), which raise their own safety and ethical questions.

---

### Safety, Regulation, and Quality

#### Safety Considerations

| Risk | Concern | Mitigation |
| --- | --- | --- |
| Tumorigenicity | Residual undifferentiated pluripotent cells; genomic abnormalities | Purification, genomic QC, suicide genes, tumorigenicity studies |
| Immune rejection | Allogeneic cells and scaffolds; residual xenogeneic or donor antigens | HLA matching, immunosuppression, immune-evasive edits, complete decellularization |
| Scaffold-related inflammation | Degradation products, residual cell debris, endotoxin | Biomaterial testing, degradation profile control |
| Infection | Donor-derived or reagent-derived adventitious agents | Donor screening, xeno-free GMP reagents, sterility testing |
| Poor integration | Lack of vascular or neural connection; mechanical mismatch | Prevascularization, mechanical matching, host integration studies |
| Genome editing off-target effects | Unintended edits and chromosomal rearrangements | Off-target and structural variant analysis; base or prime editing |
| Xenogeneic components | Matrigel and animal-derived sera or matrices | Defined, xeno-free matrices and media |

#### Regulatory Classification

Engineered tissues and cell-based products are regulated according to their composition and intended use. In the United States they are typically regulated as biologics (cell and gene therapy products), medical devices (acellular scaffolds), or combination products. In the European Union, tissue-engineered products fall under the advanced therapy medicinal product (ATMP) framework. Requirements include good manufacturing practice (GMP), characterization of potency and identity, comparability after process changes, and long-term follow-up. Classification and requirements vary by jurisdiction and product, so confirm with the relevant regulatory authority.

#### Standardization and Reproducibility

Organoid research faces reproducibility challenges: differences in starting cell lines, culture reagents, protocol execution, and lab environment. Ongoing efforts include minimum reporting standards, reference cell lines, defined and xeno-free media, automation, and benchmarking against human tissue atlases.

---

### Ethical and Social Considerations

- **Brain organoids and consciousness:** current organoids lack sensory input and structural complexity comparable to a developed brain, and there is no evidence of consciousness, but the possibility as models become more complex is actively discussed [policy and scientific consensus are evolving].
- **Donor consent and privacy:** organoids carry the donor's full genome, so consent should cover long-term storage, data sharing, commercial use, and re-identification risk.
- **Embryo models:** stem-cell-based embryo-like structures raise questions about the relevance of existing embryo research limits, such as the 14-day rule, and oversight differs by country.
- **Human-animal chimeras:** transplanting human organoids or cells into animals, particularly the brain, prompts discussion on moral status and limits.
- **Commercialization and access:** costs of engineered tissues, patents on cell lines, and unequal access to personalized organoid-based testing.
- **Unproven therapies:** unregulated clinics marketing stem-cell or tissue products have caused patient harm.

---

### Challenges and Emerging Directions

- **Vascularized and perfusable organoids:** integrating endothelial networks, with transplantation or microfluidic perfusion for larger, more mature tissues.
- **Improved maturation:** better electrophysiological, metabolic, and structural maturity; adult-like cell states.
- **Defined and synthetic matrices:** replacement of Matrigel with chemically defined, tunable, xeno-free hydrogels, including dynamically responsive and viscoelastic materials.
- **Automation and AI:** robotic culture, high-content imaging, machine-learning analysis of organoid morphology, and AI-guided protocol optimization. The generality of such models across labs and tissue types is still limited [Inference].
- **Immune and microbiome integration:** immunocompetent organoids and co-culture with microbiota to model inflammation, infection, and cancer immunotherapy.
- **Organoid intelligence and neural interfaces:** use of brain organoids for computation and interfaces is an early research idea with substantial uncertainty and ethical considerations [Speculation].
- **Multi-organ systems:** linked organoid and chip platforms to model inter-organ interactions and systemic pharmacology.
- **In situ and in vivo tissue engineering:** bioprinting directly into wounds, injectable scaffolds, in vivo reprogramming, and regeneration guided by biomaterials and signals instead of transplanted cells.
- **Programmable tissues:** synthetic biology circuits that control cell sorting, patterning, and therapeutic secretion, with logic-gated and sense-and-respond behavior.
- **Gene-edited xenogeneic and humanized organs:** pigs with multiple edits for organ transplantation, and human-organoid-containing chimeric hosts, are active research areas with regulatory and ethical debate.
- **Standards and validation:** consensus metrics for organoid quality and context-of-use qualification for regulatory acceptance.

**Conclusion**

Tissue engineering and organoid technology convert cells, materials, and signaling cues into three-dimensional human tissue that can be studied, tested, and, in selected cases, transplanted. Scaffolds, bioprinting, and bioreactors supply top-down design control, while self-organizing stem cell systems supply the emergent complexity of real organs. Genome engineering strengthens both approaches through isogenic disease models, reporters, functional genomic screens, programmed differentiation, hypoimmunogenic grafts, and synthetic morphogenetic circuits. The main barriers are vascularization, maturity, reproducibility, defined materials, scalable manufacturing, and the regulatory and ethical frameworks for increasingly complex human tissue models.

**Related Topics**

- Induced pluripotent stem cells and directed differentiation
- CRISPR-Cas9, base editing, and prime editing in stem cells
- Extracellular matrix biology and biomaterial design
- 3D bioprinting and bioink development
- Microfluidics, organ-on-a-chip, and microphysiological systems
- Angiogenesis and vascular tissue engineering
- Mechanobiology and YAP/TAZ signaling
- Patient-derived tumor organoids and precision oncology
- Xenotransplantation and gene-edited donor organs
- Single-cell and spatial transcriptomics of organoids
- Synthetic morphogenesis and engineered gene circuits
- Regulatory science for cell, gene, and tissue-engineered products
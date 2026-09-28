## Integrins and Focal Adhesions

### Overview

Integrins are the principal transmembrane receptors mediating cell-ECM adhesion, transducing bidirectional signals between the extracellular matrix and the intracellular cytoskeleton. Focal adhesions are the multiprotein complexes assembled at sites of integrin-ECM engagement, physically and biochemically coupling ECM adhesion to actin cytoskeletal dynamics and intracellular signaling.

- **Integrins**: Heterodimeric transmembrane receptors linking ECM ligands to the actin cytoskeleton.
- **Focal adhesions**: Dynamic, multiprotein plaques that anchor integrins to actin stress fibers and organize signaling machinery.

### Integrin Structure

#### Heterodimeric Architecture

**Key Points**

- Integrins are obligate heterodimers composed of one α subunit and one β subunit, non-covalently associated.
- In humans, 18 α and 8 β subunits combinatorially assemble into at least 24 distinct integrin heterodimers, each with characteristic ligand specificity and tissue distribution.
- Each subunit has a large extracellular domain, a single-pass transmembrane helix, and (with rare exception) a short cytoplasmic tail.

| Domain | Location | Function |
| --- | --- | --- |
| Extracellular headpiece (β-propeller on α; βI domain on β) | Extracellular | Ligand binding (e.g., RGD motif recognition) |
| Legs/stalk region | Extracellular | Conformational relay between headpiece and membrane |
| Transmembrane helix | Membrane-spanning | Mechanical and signal transmission across membrane |
| Cytoplasmic tail | Intracellular | Recruitment of adaptor/signaling proteins (talin, kindlin) |

#### Representative Integrin Heterodimers and Ligands

| Integrin | Principal Ligand(s) | Tissue/Context |
| --- | --- | --- |
| α5β1 | Fibronectin (RGD-dependent) | Fibroblasts, fibronectin fibrillogenesis |
| αVβ3 | Vitronectin, fibronectin, osteopontin | Angiogenesis, osteoclasts, platelets |
| α6β4 | Laminin | Hemidesmosomes, epithelial basal cells |
| α6β1 | Laminin | Various epithelia, stem cell niches |
| αIIbβ3 | Fibrinogen | Platelet aggregation |
| αLβ2 (LFA-1) | ICAM-1 | Leukocyte adhesion/immune synapse |

### Integrin Activation: Bidirectional Signaling

Integrins uniquely transmit signals in both directions across the plasma membrane, a property central to regulated adhesion.

#### Inside-Out Signaling

**Key Points**

- Integrins default to a bent, low-affinity conformation.
- Intracellular signals (e.g., chemokine receptor activation) trigger talin and kindlin recruitment to the integrin β-tail cytoplasmic domain.
- Talin/kindlin binding disrupts the α/β cytoplasmic tail clasp, propagating a conformational change through the transmembrane and extracellular domains, extending the receptor into a high-affinity, ligand-competent state.
- This mechanism allows rapid, regulatable adhesion — critical for processes such as leukocyte arrest on endothelium during inflammation.

#### Outside-In Signaling

**Key Points**

- ECM ligand binding to the extended, high-affinity integrin stabilizes the active conformation and promotes integrin clustering.
- Clustering nucleates recruitment of adaptor and signaling proteins to the cytoplasmic tails, initiating focal adhesion assembly and downstream signaling cascades (e.g., FAK/Src, Rho GTPase pathways).
- This transmits information about the mechanical and biochemical properties of the ECM into the cell, influencing proliferation, survival, and differentiation.

```mermaid
flowchart TD
    A[Bent, low-affinity integrin] -->|Inside-out signal: talin/kindlin recruitment| B[Extended, high-affinity integrin]
    B -->|ECM ligand binding e.g. RGD| C[Ligand-bound integrin]
    C --> D[Integrin clustering]
    D -->|Outside-in signaling| E[Adaptor recruitment: talin, vinculin, paxillin]
    E --> F[FAK/Src activation]
    F --> G[Actin polymerization and stress fiber linkage]
    G --> H[Mature Focal Adhesion]
    H --> I[Downstream signaling: proliferation, survival, migration]
```

### Focal Adhesion Assembly and Composition

#### Core Structural Components

**Key Points**

- **Talin**: A large cytoskeletal adaptor that binds the integrin β-tail directly and links to actin, serving as a primary mechanosensitive switch — force-induced unfolding of talin rod domains exposes cryptic vinculin-binding sites.
- **Vinculin**: Reinforces the talin-actin linkage; its recruitment strengthens focal adhesions under mechanical load, a key mechanotransduction feedback step.
- **Paxillin**: A scaffolding adaptor recruiting signaling enzymes to nascent adhesions.
- **Focal adhesion kinase (FAK)**: A non-receptor tyrosine kinase activated upon integrin clustering; autophosphorylation creates a binding site for Src family kinases, amplifying downstream signaling.
- **α-actinin**: Cross-links actin filaments at the adhesion site.

#### Maturation of Adhesion Structures

| Stage | Size/Location | Characteristics |
| --- | --- | --- |
| Nascent adhesions | Leading edge (lamellipodium) | Small, short-lived, actin-polymerization dependent |
| Focal complexes | Lamellipodium/lamellum boundary | Slightly larger, Rac1-dependent, still dynamic |
| Focal adhesions | Cell periphery, along stress fibers | Larger, elongated, associated with actomyosin contractility (RhoA/ROCK-dependent) |
| Fibrillar adhesions | Central, more internal regions | Associated with fibronectin fibrillogenesis, contain tensin rather than paxillin-rich composition |

[Inference] The transition between these adhesion states is generally understood to depend on the balance of Rac1 (promoting nascent adhesion formation at the leading edge) versus RhoA/ROCK (promoting contractility-driven maturation into focal adhesions), though the precise molecular switches governing transition kinetics can vary by cell type and substrate.

### Mechanotransduction at Focal Adhesions

**Example**

- Actomyosin-generated contractile force is transmitted through the talin-vinculin-integrin axis to the ECM.
- Talin's rod domain contains multiple helix bundles that unfold sequentially under increasing force, exposing cryptic vinculin-binding sites — a direct example of force-dependent conformational signaling ("catch bond" behavior in some integrin-ligand interactions, where bond lifetime increases, rather than decreases, under moderate tensile force).
- Substrate stiffness sensed via this pathway influences focal adhesion size/stability, cytoskeletal organization, and downstream transcriptional programs (e.g., via YAP/TAZ nuclear translocation).

$$F_{adhesion} \propto k_{substrate} \times x_{deformation}$$

[Inference] The relationship between substrate stiffness and focal adhesion size/maturation is well established qualitatively; the precise quantitative force-response relationship is cell-type and context dependent and is described here in simplified form.

### Comparative Diagram: Focal Adhesion Molecular Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Focal Adhesion Molecular Architecture (svg_diagram)</text>

<rect x="50" y="330" width="600" height="20" fill="#d9d2c5" stroke="#8B4513" />
<text x="350" y="365" font-size="11" text-anchor="middle" fill="#8B4513">Extracellular Matrix (e.g., fibronectin)</text>

<path d="M 320 330 L 320 290 L 300 260 M 320 290 L 340 260" stroke="#1f4e8c" stroke-width="5" fill="none" />
<path d="M 380 330 L 380 290 L 360 260 M 380 290 L 400 260" stroke="#c0392b" stroke-width="5" fill="none" />
<text x="300" y="250" font-size="10" fill="#1f4e8c">alpha subunit</text>
<text x="400" y="250" font-size="10" fill="#c0392b">beta subunit</text>

<rect x="50" y="270" width="600" height="10" fill="#eee" stroke="#999" />
<text x="620" y="278" font-size="9" fill="#555">plasma membrane</text>

<line x1="380" y1="260" x2="380" y2="200" stroke="#2E8B57" stroke-width="6" />
<text x="410" y="230" font-size="10" fill="#2E8B57">Talin (mechanosensor)</text>

<circle cx="400" cy="190" r="12" fill="#e07b39" />
<text x="430" y="195" font-size="10" fill="#e07b39">Vinculin</text>

<line x1="380" y1="200" x2="380" y2="120" stroke="#333" stroke-width="4" />
<line x1="400" y1="190" x2="400" y2="120" stroke="#333" stroke-width="4" />
<text x="350" y="100" font-size="11" fill="#333" text-anchor="middle">Actin stress fiber</text>

<circle cx="330" cy="240" r="10" fill="#8e44ad" />
<text x="230" y="245" font-size="10" fill="#8e44ad">FAK / Paxillin (signaling)</text>
<line x1="330" y1="240" x2="380" y2="270" stroke="#8e44ad" stroke-width="1.5" />

<text x="350" y="55" font-size="11" text-anchor="middle" fill="#444">Force transmission: ECM ↔ Integrin ↔ Talin/Vinculin ↔ Actin</text>

</svg>

### Downstream Signaling Pathways

| Pathway | Trigger | Major Outcomes |
| --- | --- | --- |
| FAK-Src | Integrin clustering | Cell migration, survival (anti-anoikis), proliferation |
| Rho GTPases (Rho, Rac, Cdc42) | Adhesion maturation cues | Actin remodeling, lamellipodia/filopodia formation, contractility |
| PI3K-Akt | Integrin-growth factor receptor crosstalk | Cell survival signaling |
| MAPK/ERK | Integrin-growth factor receptor crosstalk | Proliferation |

### Clinical Correlations

**Example**

- **Leukocyte adhesion deficiency (LAD)**: Mutations in β2 integrin subunit (ITGB2) impair leukocyte firm adhesion to endothelium via LFA-1/ICAM-1, causing recurrent bacterial infections and impaired wound healing.
- **Glanzmann thrombasthenia**: Mutations in αIIbβ3 integrin impair platelet aggregation via fibrinogen binding, causing a bleeding disorder.
- **Junctional epidermolysis bullosa**: α6β4 integrin mutations disrupt hemidesmosome formation, producing skin fragility (see also laminin-332 mutations in the same phenotype family).
- **Cancer cell invasion**: Altered integrin expression profiles (e.g., αVβ3 upregulation) are implicated in tumor angiogenesis and metastatic dissemination; integrin antagonists have been explored as anti-cancer and anti-angiogenic therapeutics. [Unverified: clinical efficacy of integrin-targeted therapeutics has varied significantly across trials and integrin targets.]

### Conclusion

Integrins serve as the principal transmembrane linkers between the ECM and the actin cytoskeleton, uniquely capable of bidirectional (inside-out and outside-in) signal transmission. Focal adhesions, built around the talin-vinculin-actin axis and organized by FAK/paxillin signaling scaffolds, convert this molecular linkage into a dynamic mechanosensory and signaling platform, coupling ECM composition and mechanics to cell shape, migration, proliferation, and survival. Dysregulation of integrin function or focal adhesion signaling underlies diverse pathologies spanning immunodeficiency, bleeding disorders, blistering skin disease, and cancer metastasis.

**Related Topics**

- Cadherins and cell-cell adhesion junctions
- Actin cytoskeleton dynamics and Rho GTPase signaling
- Hemidesmosomes and epithelial basement membrane anchorage
- Mechanotransduction and substrate stiffness sensing
- Anoikis and integrin-mediated survival signaling
- Cancer cell migration and metastasis
- Leukocyte adhesion cascade and immune cell trafficking
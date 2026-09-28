## Adherens Junctions and Desmosomes

### Overview

Adherens junctions and desmosomes are the two principal cadherin-based, actin- and intermediate-filament-linked adhesive structures that mechanically couple adjacent cells within tissues. While both rely on the calcium-dependent cadherin superfamily for their transmembrane adhesive interaction, they differ fundamentally in their cytoskeletal linkage, spatial organization, and mechanical role.

- **Adherens junctions**: Cadherin-catenin complexes coupled to the actin cytoskeleton, typically forming a continuous apical belt.
- **Desmosomes**: Cadherin-plakin complexes coupled to intermediate filaments, forming discrete spot-like rivets.

### Adherens Junctions

#### Molecular Composition

**Key Points**

- The core transmembrane adhesion molecule is a classical cadherin (most commonly E-cadherin in epithelia, N-cadherin in neural and mesenchymal tissue).
- Extracellular EC1-domain-mediated, Ca²⁺-dependent strand-swap dimerization drives trans-adhesion between cadherins on opposing cell membranes; lateral cis-clustering increases adhesive avidity.
- The cytoplasmic tail of the cadherin binds a catenin complex that links the junction to the actin cytoskeleton.

| Protein | Binding Partner | Function |
| --- | --- | --- |
| E-cadherin (or N-cadherin) | Homophilic (trans) | Primary transmembrane adhesion molecule |
| p120-catenin | Juxtamembrane cadherin tail | Stabilizes cadherin surface expression, regulates endocytosis |
| β-catenin | Distal cadherin cytoplasmic tail | Links cadherin to α-catenin; also a Wnt signaling effector |
| α-catenin | β-catenin | Links complex to actin, directly or via adaptors; mechanosensitive |
| Vinculin | α-catenin (force-dependent) | Reinforces actin linkage under tension |
| Afadin/nectin | Accessory adhesion system | Nucleates initial cell-cell contact, recruits cadherin complexes |

#### Structural Organization: The Zonula Adherens

**Key Points**

- In polarized epithelial cells, adherens junctions typically organize as a continuous, belt-like structure (zonula adherens) encircling the cell just basal to the tight junction, coupled to a circumferential actin bundle.
- This creates a tissue-wide, mechanically continuous network capable of transmitting contractile forces across an epithelial sheet — essential for coordinated morphogenetic movements such as apical constriction during neural tube closure or ventral furrow formation.
- Nectin-afadin adhesion complexes often initiate and help position nascent cell-cell contacts prior to full cadherin-based junction maturation.

```mermaid
flowchart TD
    A[Nectin-afadin initiates cell-cell contact] --> B[E-cadherin recruited to contact site]
    B --> C[EC1 strand-swap trans-dimerization - Ca2+ dependent]
    C --> D[Cis-clustering of cadherin dimers]
    D --> E[p120-catenin stabilizes cadherin at membrane]
    D --> F[Beta-catenin binds cadherin tail]
    F --> G[Alpha-catenin links to actin]
    G -->|tension-dependent| H[Vinculin reinforcement]
    H --> I[Mature Zonula Adherens - circumferential actin belt]
```

### Desmosomes

#### Molecular Composition

**Key Points**

- Desmosomal cadherins — **desmogleins (Dsg1–4)** and **desmocollins (Dsc1–3)** — mediate the transmembrane trans-adhesive interaction, structurally related to classical cadherins but forming a distinct adhesive interface.
- The cytoplasmic plaque contains **plakoglobin** (γ-catenin, homologous to β-catenin) and **plakophilins** (homologous in role to p120-catenin), which recruit **desmoplakin**.
- Desmoplakin directly binds and anchors **keratin intermediate filaments**, coupling the junction to the intermediate filament cytoskeleton rather than actin.

| Protein | Analogous Adherens Junction Component | Function |
| --- | --- | --- |
| Desmoglein / Desmocollin | E-cadherin | Transmembrane trans-adhesion |
| Plakoglobin (γ-catenin) | β-catenin | Links cadherin tail to plakophilin/desmoplakin |
| Plakophilin | p120-catenin | Stabilizes complex, regulates assembly |
| Desmoplakin | α-catenin (functionally) | Anchors complex to cytoskeleton (intermediate filaments, not actin) |
| Keratin intermediate filaments | Actin | Cytoskeletal network under mechanical load |

#### Structural Organization: The Macula Adherens

**Key Points**

- Desmosomes form discrete, button- or spot-like junctions ("macula adherens") rather than a continuous belt, distributed across the lateral cell membrane.
- Desmosomal cadherins within the junction pack into a highly ordered, sometimes crystalline, array, and the intercellular space often contains a distinct electron-dense midline visible by electron microscopy.
- By coupling to intermediate filaments — which have much greater tensile/shear resistance than actin filaments under sustained load — desmosomes are specialized for tissues subject to substantial mechanical stress (epidermis, myocardium).

```mermaid
flowchart TD
    A[Desmoglein/Desmocollin trans-interaction] --> B[Ordered cadherin array - macula adherens]
    B --> C[Plakoglobin binds cytoplasmic tail]
    B --> D[Plakophilin stabilizes complex]
    C --> E[Desmoplakin recruitment]
    D --> E
    E --> F[Anchoring of keratin intermediate filaments]
    F --> G[Mature Desmosome - mechanically resilient spot junction]
```

### Comparative Diagram: Adherens Junction vs. Desmosome Molecular Linkage (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340">
<text x="380" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Adherens Junction vs. Desmosome Molecular Linkage (svg_diagram)</text>


<text x="180" y="55" font-size="13" font-weight="bold" text-anchor="middle" fill="`#1f4e8c`">Adherens Junction</text>

<line x1="140" y1="80" x2="140" y2="220" stroke="`#1f4e8c`" stroke-width="5" />

<line x1="220" y1="80" x2="220" y2="220" stroke="`#1f4e8c`" stroke-width="5" />

<circle cx="140" cy="150" r="6" fill="`#e07b39`" />

<circle cx="220" cy="150" r="6" fill="`#e07b39`" />

<text x="180" y="240" font-size="9" text-anchor="middle" fill="#444">E-cadherin (trans-dimer)</text>

<circle cx="140" cy="180" r="5" fill="#2ca02c" />
<text x="90" y="185" font-size="8" fill="#2ca02c">beta-cat</text>
<circle cx="140" cy="200" r="5" fill="#8e44ad" />
<text x="85" y="205" font-size="8" fill="#8e44ad">alpha-cat</text>
<line x1="140" y1="205" x2="100" y2="230" stroke="#333" stroke-width="3" />
<line x1="140" y1="205" x2="100" y2="180" stroke="#333" stroke-width="3" />
<text x="60" y="245" font-size="9" fill="#333">actin filaments</text>

<line x1="380" y1="45" x2="380" y2="300" stroke="#ccc" stroke-width="1" stroke-dasharray="4,4" />


<text x="570" y="55" font-size="13" font-weight="bold" text-anchor="middle" fill="`#c0392b`">Desmosome</text>

<line x1="530" y1="80" x2="530" y2="220" stroke="`#c0392b`" stroke-width="5" />

<line x1="610" y1="80" x2="610" y2="220" stroke="`#c0392b`" stroke-width="5" />

<circle cx="530" cy="130" r="5" fill="`#8e44ad`" />

<circle cx="610" cy="130" r="5" fill="`#8e44ad`" />

<circle cx="530" cy="150" r="5" fill="`#8e44ad`" />

<circle cx="610" cy="150" r="5" fill="`#8e44ad`" />

<circle cx="530" cy="170" r="5" fill="`#8e44ad`" />

<circle cx="610" cy="170" r="5" fill="`#8e44ad`" />

<text x="570" y="240" font-size="9" text-anchor="middle" fill="#444">Desmoglein/Desmocollin (ordered array)</text>

<circle cx="530" cy="195" r="5" fill="#2ca02c" />
<text x="490" y="200" font-size="8" fill="#2ca02c">plako.</text>
<path d="M 530 200 Q 500 220, 470 200 Q 450 190, 460 170" stroke="#333" stroke-width="3" fill="none" />
<path d="M 530 200 Q 500 240, 470 260" stroke="#333" stroke-width="3" fill="none" />
<text x="440" y="275" font-size="9" fill="#333">keratin intermediate filaments</text>
</svg>

### Functional Comparison

| Property | Adherens Junction | Desmosome |
| --- | --- | --- |
| Transmembrane protein | Classical cadherins (E-, N-cadherin) | Desmosomal cadherins (desmogleins, desmocollins) |
| Cytoplasmic plaque | Catenins (p120, β, α) | Plakophilin, plakoglobin, desmoplakin |
| Cytoskeletal linkage | Actin filaments | Keratin intermediate filaments |
| Spatial pattern | Continuous belt (zonula adherens) | Discrete spot/button (macula adherens) |
| Mechanical role | Coordinated contractility, tissue tension transmission | High resistance to shear/mechanical stress |
| Signaling crosstalk | β-catenin: dual junctional/Wnt transcriptional role | Plakoglobin: can also modulate Wnt signaling, though less centrally than β-catenin |

### Coordinated Function in Epithelial Integrity

**Key Points**

- Adherens junctions and desmosomes act together, along with tight junctions, as the apical junctional complex, providing a layered system of adhesion: adherens junctions enable dynamic, force-responsive cohesion suited to active morphogenetic remodeling, while desmosomes provide static, high-strength mechanical anchorage.
- This division of labor is especially apparent in tissues under high mechanical demand: the epidermis and myocardium are particularly rich in desmosomes, while highly dynamic, remodeling epithelia (e.g., during wound re-epithelialization) rely heavily on adherens-junction plasticity.

[Inference] The relative density and turnover rates of adherens junctions versus desmosomes are generally understood to reflect the mechanical demands and remodeling activity of a given tissue, though precise quantitative relationships vary across cell types and have not been comprehensively characterized for all tissues.

### Clinical Correlations

**Example**

- **Pemphigus vulgaris/foliaceus**: Autoantibodies against desmoglein-3 (mucosal-dominant) or desmoglein-1 (skin-dominant) disrupt desmosomal adhesion, causing intraepidermal blistering.
- **Arrhythmogenic right ventricular cardiomyopathy (ARVC)**: Mutations in desmosomal genes (*PKP2*, *DSP*, *DSG2*, *DSC2*) weaken cardiac desmosomes, predisposing to myocyte detachment and arrhythmogenic fibrofatty replacement.
- **Hereditary diffuse gastric cancer**: Germline *CDH1* (E-cadherin) mutations impair adherens junction integrity, predisposing to diffuse gastric and lobular breast carcinoma.
- **Staphylococcal scalded skin syndrome**: Exfoliative toxins produced by *Staphylococcus aureus* cleave desmoglein-1, causing superficial epidermal blistering distinct from the deeper, basal-layer blistering of other conditions.

### Conclusion

Adherens junctions and desmosomes both rely on the cadherin superfamily for calcium-dependent, homophilic transmembrane adhesion, but diverge sharply in cytoplasmic linkage and structural organization: adherens junctions couple to actin via catenins in a continuous, contractile belt suited to dynamic tissue remodeling, while desmosomes couple to intermediate filaments via plakins in discrete, highly resilient spot junctions suited to sustained mechanical load. Together, they form a complementary, layered adhesive system essential to epithelial and myocardial tissue integrity, and their disruption underlies a spectrum of autoimmune, hereditary, infectious, and oncologic disease.

**Related Topics**

- Tight junctions and the paracellular barrier
- Gap junctions and connexin-based intercellular communication
- Intermediate filament cytoskeleton biology (keratins, desmin)
- Wnt/β-catenin signaling and its junctional crosstalk
- Epithelial-mesenchymal transition and cadherin switching
- Autoimmune blistering skin diseases
- Cardiomyopathies of desmosomal origin
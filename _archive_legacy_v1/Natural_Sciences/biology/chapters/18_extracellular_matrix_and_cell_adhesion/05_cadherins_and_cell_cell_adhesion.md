## Cadherins and Cell Cell Adhesion

### Overview

Cadherins are the principal family of calcium-dependent transmembrane glycoproteins mediating cell-cell adhesion, distinct from the integrin-based cell-ECM adhesions covered previously. Cadherin-mediated junctions organize tissue architecture, maintain epithelial integrity, and provide mechanical and signaling links between the plasma membranes of adjacent cells via the actin and intermediate filament cytoskeletons.

- **Cadherins**: Single-pass transmembrane glycoproteins mediating homophilic, Ca²⁺-dependent cell-cell adhesion.
- **Adherens junctions and desmosomes**: The two principal cadherin-based junctional structures linking cadherins to distinct cytoskeletal systems.

### Cadherin Structure

#### Extracellular and Cytoplasmic Domains

**Key Points**

- The classical cadherin extracellular region consists of five tandem cadherin (EC) repeat domains (EC1–EC5), each roughly 110 amino acids.
- Ca²⁺ ions bind at the interfaces between adjacent EC repeats, rigidifying the otherwise flexible domain linkages into a rod-like, curved extracellular structure — hence the strict calcium dependence of cadherin adhesive function.
- The most N-terminal domain, EC1, mediates the primary homophilic binding interaction through a "strand-swap" mechanism, in which a conserved tryptophan residue inserts into a hydrophobic pocket of the EC1 domain on an opposing cadherin molecule.
- The cytoplasmic tail of classical cadherins binds catenins, linking the adhesion complex to the actin cytoskeleton.

$$\text{Ca}^{2+} \text{ binding at EC repeat interfaces} \rightarrow \text{rigid rod-like ectodomain}$$

#### Trans- and Cis-Interactions

**Key Points**

- **Trans-dimerization**: EC1-mediated strand-swap binding between cadherins on opposing cell membranes (across the intercellular space).
- **Cis-dimerization**: Lateral association between cadherin molecules on the same cell membrane, which clusters trans-dimers into higher-order adhesive arrays, increasing avidity beyond what a single trans-interaction (which is intrinsically weak) could achieve.
- This cooperative clustering converts many individually weak, fast-exchanging bonds into a mechanically robust, zipper-like adhesive interface.

### Cadherin Superfamily Classification

| Class | Representative Members | Tissue/Context |
| --- | --- | --- |
| Classical (Type I) | E-cadherin, N-cadherin, P-cadherin | Epithelia (E-), neural/mesenchymal tissue (N-), placenta (P-) |
| Classical (Type II) | Cadherin-11, VE-cadherin | Osteoblasts (cadherin-11), vascular endothelium (VE-cadherin) |
| Desmosomal cadherins | Desmogleins, desmocollins | Desmosomes in epithelia, cardiac muscle |
| Protocadherins | Clustered protocadherins (Pcdh-α, -β, -γ) | Neuronal self-avoidance, synaptic specificity |
| Atypical | Fat, Dachsous | Planar cell polarity signaling |

**Key Points**

- E-cadherin (epithelial cadherin) is the prototypical classical cadherin and the principal adhesion molecule of epithelial adherens junctions.
- Cadherin expression follows the principle of homophilic specificity and differential adhesion: cells expressing the same cadherin type preferentially adhere to one another, a mechanism implicated in tissue sorting and boundary formation during development (the "differential adhesion hypothesis").

### The Cadherin-Catenin Complex and Adherens Junctions

#### Molecular Linkage to Actin

**Key Points**

- **β-catenin** binds directly to the cadherin cytoplasmic tail.
- **α-catenin** binds β-catenin and links the complex to the actin cytoskeleton, either directly or through actin-binding adaptors (e.g., vinculin, formin family members), depending on mechanical context.
- **p120-catenin** binds a juxtamembrane region of the cadherin tail and stabilizes cadherin at the cell surface by regulating its endocytic turnover.
- Similar to talin at focal adhesions, α-catenin is mechanosensitive: under actomyosin-generated tension, it undergoes a conformational change exposing a cryptic vinculin-binding site, reinforcing the junction under load.

```mermaid
flowchart TD
    A[E-cadherin extracellular EC1-EC5 domains] -->|Ca2+ dependent trans-dimerization| B[Homophilic adhesion across adjacent cells]
    B --> C[Cis-clustering of cadherin dimers]
    C --> D[Cadherin cytoplasmic tail]
    D --> E[p120-catenin binds juxtamembrane domain]
    D --> F[Beta-catenin binds cytoplasmic tail]
    F --> G[Alpha-catenin links beta-catenin to actin]
    G -->|Force-dependent conformational change| H[Vinculin recruitment]
    H --> I[Reinforced actin linkage - Adherens Junction]
```

#### Adherens Junction Organization

- Adherens junctions typically form a continuous adhesive belt (zonula adherens) just below the apical surface in polarized epithelial cells, encircling the cell and coupling to a circumferential actin belt.
- This organization allows coordinated, tissue-wide mechanical coupling, important for processes such as coordinated epithelial sheet contraction during morphogenesis (e.g., neural tube closure).

### Desmosomes

#### Composition

**Key Points**

- Desmosomes are punctate, spot-like adhesive junctions that couple to intermediate filaments (keratins in epithelia, desmin in cardiac muscle) rather than actin.
- Desmosomal cadherins (desmogleins, desmocollins) mediate the trans-membrane adhesive interaction, analogous to classical cadherins but structurally distinct.
- Cytoplasmic plaque proteins — **desmoplakin**, **plakoglobin** (γ-catenin), and **plakophilin** — link the desmosomal cadherin tails to the keratin intermediate filament network.

| Component | Analogous Role To (Adherens Junction) |
| --- | --- |
| Desmoglein/Desmocollin | E-cadherin |
| Plakoglobin | β-catenin |
| Plakophilin | p120-catenin |
| Desmoplakin | α-catenin/actin-linker (links to intermediate filaments instead) |
| Keratin intermediate filaments | Actin cytoskeleton |

**Key Points**

- By linking to the intermediate filament cytoskeleton rather than actin, desmosomes provide exceptional resistance to mechanical shearing stress, which is why they are especially abundant in tissues subject to high mechanical load (epidermis, cardiac muscle).

### Comparative Diagram: Adherens Junction vs. Desmosome (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360">
<text x="380" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Adherens Junction vs. Desmosome (svg_diagram)</text>

<line x1="50" y1="100" x2="710" y2="100" stroke="#999" stroke-width="4" />
<line x1="50" y1="180" x2="710" y2="180" stroke="#999" stroke-width="4" />


<text x="180" y="70" font-size="13" font-weight="bold" text-anchor="middle" fill="`#1f4e8c`">Adherens Junction</text>

<line x1="150" y1="100" x2="150" y2="180" stroke="`#1f4e8c`" stroke-width="5" />

<line x1="210" y1="100" x2="210" y2="180" stroke="`#1f4e8c`" stroke-width="5" />

<circle cx="150" cy="140" r="5" fill="`#e07b39`" />

<circle cx="210" cy="140" r="5" fill="`#e07b39`" />

<text x="180" y="200" font-size="9" text-anchor="middle" fill="#444">E-cadherin trans-dimer (Ca2+-dependent)</text>

<line x1="150" y1="100" x2="120" y2="60" stroke="#2ca02c" stroke-width="3" />
<line x1="210" y1="180" x2="240" y2="220" stroke="#2ca02c" stroke-width="3" />
<text x="120" y="50" font-size="9" fill="#2ca02c">actin</text>
<text x="240" y="235" font-size="9" fill="#2ca02c">actin</text>

<text x="180" y="255" font-size="9" text-anchor="middle" fill="#444">beta-catenin / alpha-catenin link to actin</text>


<line x1="380" y1="45" x2="380" y2="340" stroke="#ccc" stroke-width="1" stroke-dasharray="4,4" />


<text x="570" y="70" font-size="13" font-weight="bold" text-anchor="middle" fill="`#c0392b`">Desmosome</text>

<line x1="540" y1="100" x2="540" y2="180" stroke="`#c0392b`" stroke-width="5" />

<line x1="600" y1="100" x2="600" y2="180" stroke="`#c0392b`" stroke-width="5" />

<circle cx="540" cy="140" r="5" fill="`#8e44ad`" />

<circle cx="600" cy="140" r="5" fill="`#8e44ad`" />

<text x="570" y="200" font-size="9" text-anchor="middle" fill="#444">Desmoglein/Desmocollin</text>

<path d="M 540 100 Q 500 70, 470 50 Q 460 45, 450 55" stroke="#333" stroke-width="3" fill="none" />
<path d="M 600 180 Q 640 210, 670 230 Q 680 235, 690 225" stroke="#333" stroke-width="3" fill="none" />
<text x="460" y="45" font-size="9" fill="#333">keratin IF</text>
<text x="670" y="245" font-size="9" fill="#333">keratin IF</text>

<text x="570" y="255" font-size="9" text-anchor="middle" fill="#444">Desmoplakin/plakoglobin link to intermediate filaments</text>

</svg>

### Cadherins in Development and Signaling

#### Epithelial-Mesenchymal Transition (EMT)

**Key Points**

- Loss of E-cadherin expression, often via transcriptional repressors (e.g., Snail, Slug, Twist, ZEB1), is a hallmark of EMT — the process by which polarized epithelial cells acquire migratory, mesenchymal characteristics.
- A frequently observed accompanying event is the upregulation of N-cadherin ("cadherin switching"), which reduces cell-cell cohesion and increases cell motility.
- EMT is essential to normal processes such as gastrulation and neural crest delamination, but is also implicated in cancer invasion and metastasis.

#### Wnt Signaling Crosstalk

**Key Points**

- β-catenin has a dual role: as a structural adherens junction component and as a transcriptional co-activator in canonical Wnt signaling.
- Free cytoplasmic β-catenin (not sequestered at cadherin junctions) is normally targeted for degradation by the destruction complex (APC, Axin, GSK-3β); Wnt pathway activation inhibits this degradation, allowing β-catenin nuclear translocation and target gene transcription.
- This creates a mechanistic link between cell-adhesion status and Wnt-dependent transcriptional programs, illustrating how junctional and signaling functions of the same protein can be interconnected.

[Inference] The extent to which the "free" cytoplasmic and "junctional" β-catenin pools are dynamically interchangeable in a given cell type, versus operating in largely separate compartments, is a nuanced and context-dependent area of ongoing research.

### Clinical Correlations

**Example**

- **Pemphigus vulgaris**: An autoimmune blistering disease in which autoantibodies target desmoglein-3 (and sometimes desmoglein-1), disrupting desmosomal adhesion between keratinocytes and causing intraepidermal blistering.
- **Hereditary diffuse gastric cancer**: Germline mutations in *CDH1* (E-cadherin) predispose to diffuse-type gastric cancer and lobular breast carcinoma, reflecting E-cadherin's role as a tumor suppressor via maintenance of epithelial cohesion.
- **Arrhythmogenic right ventricular cardiomyopathy (ARVC)**: Mutations in desmosomal genes (e.g., *PKP2*, *DSP*, *DSG2*) weaken cardiac desmosomes, predisposing to myocyte detachment, fibrofatty replacement, and life-threatening arrhythmias.
- **Cancer metastasis**: Loss of E-cadherin function/expression is broadly associated with increased invasive and metastatic potential across multiple carcinoma types via EMT-related mechanisms.

### Conclusion

Cadherins constitute the principal calcium-dependent adhesion receptors mediating cell-cell contact, operating through homophilic EC1 strand-swap trans-interactions reinforced by lateral cis-clustering. Their cytoplasmic tails couple to distinct cytoskeletal systems — actin via the catenin complex at adherens junctions, and intermediate filaments via desmoplakin/plakoglobin at desmosomes — providing mechanically robust, tissue-organizing contacts. Beyond structural adhesion, cadherin biology intersects centrally with developmental signaling (Wnt/β-catenin) and epithelial plasticity (EMT), and its disruption underlies autoimmune blistering disease, cardiomyopathy, and cancer progression.

**Related Topics**

- Tight junctions and claudins/occludins (paracellular barrier function)
- Gap junctions and connexins (intercellular communication)
- Wnt/β-catenin signaling pathway in development and cancer
- Epithelial-mesenchymal transition in development and metastasis
- Intermediate filament cytoskeleton (keratins, desmin, vimentin)
- Planar cell polarity signaling (Fat/Dachsous)
- Autoimmune blistering diseases (pemphigus, bullous pemphigoid)
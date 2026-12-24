## PI3K, Akt, and mTOR Signaling

### Overview

The PI3K-AKT-mTOR pathway is a central intracellular signaling axis controlling cell growth, metabolism, proliferation, and survival in response to growth factors, nutrients, and energy status. It integrates extracellular signals from receptor tyrosine kinases (RTKs) and, in some contexts, GPCRs, converting them into coordinated changes in protein synthesis, lipid/glucose metabolism, and cell cycle progression.

### Phosphoinositide 3-Kinase (PI3K)

**Class I PI3K Structure**

Class I PI3Ks — the primary focus of growth factor signaling — are heterodimers composed of:

- A **catalytic subunit (p110)**: isoforms α, β, δ, γ.
- A **regulatory subunit (p85)**: containing SH2 domains that bind phosphotyrosine residues on activated RTKs.

**Activation**

1. Growth factor binds an RTK, triggering dimerization and trans-autophosphorylation.
2. The p85 regulatory subunit's SH2 domains bind specific phosphotyrosine motifs on the activated receptor (or on an adaptor protein such as IRS-1 downstream of the insulin receptor).
3. This recruitment relieves inhibitory constraint on p110 and localizes the enzyme to the plasma membrane, where its substrate resides.
4. Activated p110 phosphorylates the 3-position hydroxyl of **PIP2** (phosphatidylinositol-4,5-bisphosphate), generating **PIP3** (phosphatidylinositol-3,4,5-trisphosphate):

$$PIP_2 \xrightarrow{\text{PI3K (p110)}} PIP_3$$

**Key Points**

- PI3K can also be activated downstream of certain Gβγ subunits released from activated GPCRs (notably PI3Kγ), providing an additional route into this pathway beyond RTK signaling.
- PIP3 functions as a membrane-embedded docking site, recruiting proteins containing **pleckstrin homology (PH) domains**.

### AKT (Protein Kinase B) Activation

**Key Points**

- AKT possesses an N-terminal PH domain that binds PIP3, recruiting AKT to the plasma membrane where it colocalizes with its activating kinases.
- Full AKT activation requires **dual phosphorylation**:
  - **PDK1** (also PH-domain-containing, PIP3-recruited) phosphorylates AKT at Thr308 within the activation loop.
  - **mTORC2** (mechanistic target of rapamycin complex 2) phosphorylates AKT at Ser473 in the hydrophobic motif, required for maximal activity.
- The lipid phosphatase **PTEN** dephosphorylates PIP3 back to PIP2, directly antagonizing PI3K activity and acting as a major tumor suppressor in this pathway.

### Diagram: PI3K-AKT Membrane Recruitment (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" font-family="sans-serif">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle">PI3K-AKT Membrane Recruitment (svg_diagram)</text>

<rect x="50" y="80" width="600" height="24" fill="#fdf3d8" stroke="#999" stroke-dasharray="4,2" />
<text x="360" y="70" font-size="11" text-anchor="middle">Plasma membrane</text>

<rect x="150" y="50" width="16" height="60" rx="6" fill="#a8d8ff" stroke="black" />
<circle cx="158" cy="108" r="5" fill="red" />
<text x="158" y="130" font-size="8" text-anchor="middle">P</text>
<text x="158" y="40" font-size="9" text-anchor="middle">RTK</text>

<ellipse cx="220" cy="108" rx="28" ry="14" fill="#c9a8ff" stroke="black" />
<text x="220" y="106" font-size="8" text-anchor="middle">p85</text>
<ellipse cx="255" cy="108" rx="28" ry="14" fill="#ffcf99" stroke="black" />
<text x="255" y="106" font-size="8" text-anchor="middle">p110</text>
<path d="M 176 108 L 190 108" stroke="black" marker-end="url(#arrowP)" />
<circle cx="330" cy="95" r="10" fill="#ffb3b3" />
<text x="330" y="98" font-size="7" text-anchor="middle">PIP2</text>
<path d="M 285 100 Q 305 90 320 92" stroke="black" fill="none" marker-end="url(#arrowP2)" />
<path d="M 340 95 Q 370 95 390 95" stroke="black" fill="none" marker-end="url(#arrowP3)" />
<circle cx="420" cy="95" r="12" fill="#7ec8e3" />
<text x="420" y="98" font-size="7" text-anchor="middle">PIP3</text>

<path d="M 420 107 L 420 150" stroke="black" stroke-dasharray="2,2" />
<rect x="395" y="150" width="50" height="30" rx="6" fill="#ffe0cc" stroke="black" />
<text x="420" y="169" font-size="9" text-anchor="middle">AKT (PH)</text>

<ellipse cx="330" cy="195" rx="30" ry="16" fill="#a8d8ff" stroke="black" />
<text x="330" y="199" font-size="8" text-anchor="middle">PDK1</text>
<path d="M 358 190 L 393 175" stroke="black" marker-end="url(#arrowP4)" />
<text x="330" y="215" font-size="8" text-anchor="middle">Thr308</text>
<ellipse cx="510" cy="195" rx="35" ry="16" fill="#c9a8ff" stroke="black" />
<text x="510" y="199" font-size="8" text-anchor="middle">mTORC2</text>
<path d="M 480 190 L 447 175" stroke="black" marker-end="url(#arrowP5)" />
<text x="510" y="215" font-size="8" text-anchor="middle">Ser473</text>
<path d="M 420 180 L 420 230" stroke="black" stroke-width="2" marker-end="url(#arrowP6)" />
<text x="420" y="250" font-size="10" text-anchor="middle" font-weight="bold">Active AKT: substrate phosphorylation</text>

<text x="350" y="330" font-size="10" text-anchor="middle" fill="gray">PTEN reverses PIP3 to PIP2, counteracting PI3K and limiting AKT activation</text>

</svg>

### mTOR: Two Distinct Complexes

**mTORC1 (mTOR Complex 1)**

- Components: mTOR, Raptor, mLST8, PRAS40, DEPTOR.
- Activated downstream of AKT via inhibition of the **TSC1/TSC2 complex** (a GAP for the small GTPase Rheb); AKT phosphorylates and inhibits TSC2, relieving suppression of Rheb-GTP, which directly activates mTORC1.
- Also directly sensitive to amino acid availability (via the Rag GTPases recruiting mTORC1 to the lysosomal surface) and cellular energy status (via AMPK, which phosphorylates and inhibits TSC2/Raptor under low-energy conditions).
- Key substrates: **S6K1** (ribosomal S6 kinase, promoting ribosome biogenesis and protein synthesis) and **4E-BP1** (phosphorylation releases eIF4E, permitting cap-dependent translation initiation).
- Sensitive to rapamycin inhibition (hence the name).

**mTORC2 (mTOR Complex 2)**

- Components: mTOR, Rictor, mSIN1, mLST8, DEPTOR.
- Phosphorylates AKT at Ser473 (see above), as well as other AGC-family kinases (SGK, PKC).
- Regulates cytoskeletal organization and cell survival.
- Comparatively rapamycin-insensitive under acute treatment, though chronic exposure can disrupt its assembly in some contexts. [Inference: the extent and mechanism of mTORC2 sensitivity to prolonged rapamycin exposure varies across cell types and is not fully resolved]

| Feature | mTORC1 | mTORC2 |
| --- | --- | --- |
| Defining subunit | Raptor | Rictor |
| Key input sensed | Amino acids, energy status, growth factors | Growth factors (via PI3K) |
| Key substrates | S6K1, 4E-BP1 | AKT (Ser473), SGK, PKC |
| Acute rapamycin sensitivity | High | Low |
| Primary output | Protein synthesis, ribosome biogenesis, autophagy inhibition | Cytoskeletal regulation, AKT feedback activation |

### Mermaid Diagram: Integrated PI3K-AKT-mTOR Network

```mermaid
flowchart TD
    A["Growth factor binds RTK"] --> B["PI3K (p85-p110) recruited"]
    B --> C["PIP2 to PIP3"]
    C --> D["AKT recruited via PH domain"]
    D --> E["PDK1 phosphorylates Thr308"]
    D --> F["mTORC2 phosphorylates Ser473"]
    E --> G["Active AKT"]
    F --> G
    G --> H["TSC1/TSC2 inhibited"]
    H --> I["Rheb-GTP accumulates"]
    I --> J["mTORC1 activated"]
    J --> K["S6K1: ribosome biogenesis"]
    J --> L["4E-BP1 released: cap-dependent translation"]
    J -.->|"inhibits"| M["Autophagy"]
    G --> N["BAD inhibition: survival"]
    G --> O["FOXO inhibition: reduced gluconeogenic/atrophy genes"]
    PTEN["PTEN"] -.->|"reverses"| C
    AMPK["AMPK (low energy)"] -.->|"activates TSC2, inhibits Raptor"| H
```

### Downstream Functional Outputs of AKT

**Key Points**

- **Survival**: AKT phosphorylates and inhibits pro-apoptotic BAD and caspase-9, and inhibits FOXO transcription factors (phosphorylation promotes their cytoplasmic sequestration, preventing transcription of pro-apoptotic and atrophy-related genes).
- **Metabolism**: AKT phosphorylates and inhibits glycogen synthase kinase-3 (GSK-3), relieving inhibition of glycogen synthase and promoting glycogen synthesis; AKT also promotes GLUT4 translocation to the plasma membrane in insulin-responsive tissues, increasing glucose uptake.
- **Growth**: via mTORC1 activation, AKT signaling drives increased ribosome biogenesis and cap-dependent mRNA translation, supporting cell size and mass increase.

### Clinical and Disease Relevance

- **PTEN loss-of-function mutations** are among the most common tumor-suppressor alterations across multiple cancer types, resulting in constitutive PIP3 accumulation and pathway hyperactivation.
- **PIK3CA mutations** (encoding p110α) are frequently observed activating mutations in several solid tumors, including a substantial proportion of breast cancers. [Inference: exact mutation frequencies vary by cancer subtype and cohort studied]
- **mTOR inhibitors** (rapamycin/sirolimus and rapalogs such as everolimus) are used clinically as immunosuppressants (post-transplant) and in specific cancer and tuberous sclerosis complex treatment contexts.
- **Tuberous sclerosis complex**: caused by germline TSC1 or TSC2 mutations, leading to constitutive mTORC1 activation and characteristic benign tumor formation (hamartomas) across multiple organ systems.
- Insulin receptor-PI3K-AKT signaling defects are implicated in insulin resistance underlying type 2 diabetes pathophysiology.

**Related Topics**

- Receptor tyrosine kinase activation and adaptor recruitment
- RAS-MAPK cascade as a parallel RTK-downstream pathway
- Autophagy regulation and nutrient sensing
- Cell cycle control and cyclin-CDK regulation
- Insulin signaling and glucose homeostasis
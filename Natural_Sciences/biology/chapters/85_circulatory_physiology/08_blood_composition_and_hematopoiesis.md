## Blood Composition and Hematopoiesis


### Overview

Blood is a specialized connective tissue consisting of a cellular fraction suspended in a liquid extracellular matrix (plasma). It performs transport (gases, nutrients, hormones, waste), regulatory (pH, temperature, osmotic balance), and protective (immune defense, hemostasis) functions. Hematopoiesis is the process by which all blood cell lineages are generated from a common progenitor population, occurring primarily in the bone marrow in postnatal life.

### Blood Composition Overview

| Component | Approximate Fraction | Contents |
| --- | --- | --- |
| Plasma | ~55% of whole blood volume | Water (~92%), proteins (albumin, globulins, fibrinogen), electrolytes, nutrients, hormones, waste products |
| Formed elements | ~45% of whole blood volume (hematocrit) | Erythrocytes, leukocytes, platelets |

$$\text{Hematocrit (Hct)} = \frac{\text{Volume of packed RBCs}}{\text{Total blood volume}} \times 100\%$$

Normal hematocrit: approximately 40–52% (male), 36–48% (female) — sex differences largely attributable to androgen-stimulated erythropoiesis and menstrual blood loss.

### Plasma Proteins

| Protein | Approx. % of Plasma Protein | Primary Function |
| --- | --- | --- |
| Albumin | ~55–60% | Principal contributor to plasma oncotic pressure; carrier for fatty acids, bilirubin, many drugs |
| Globulins (α, β, γ) | ~35–38% | Transport (α/β: lipids, hormones, metal ions), immune function (γ-globulins = immunoglobulins) |
| Fibrinogen | ~4–7% | Precursor of fibrin in the coagulation cascade |

Serum differs from plasma in that serum lacks fibrinogen and other clotting factors, having been allowed to clot before separation.

### Hematopoietic Hierarchy

```mermaid
flowchart TD
    HSC["Hematopoietic Stem Cell<br/>(pluripotent, self-renewing)"] --> CMP["Common Myeloid Progenitor"]
    HSC --> CLP["Common Lymphoid Progenitor"]
    CMP --> MEP["Megakaryocyte-Erythroid Progenitor"]
    CMP --> GMP["Granulocyte-Monocyte Progenitor"]
    MEP --> RBC["Erythrocytes"]
    MEP --> PLT["Platelets (from Megakaryocytes)"]
    GMP --> NEUT["Neutrophils"]
    GMP --> EOS["Eosinophils"]
    GMP --> BASO["Basophils"]
    GMP --> MONO["Monocytes → Macrophages"]
    CLP --> TCELL["T Lymphocytes"]
    CLP --> BCELL["B Lymphocytes"]
    CLP --> NK["NK Cells"]
```

**Key Points**

- All formed elements derive from a single self-renewing hematopoietic stem cell (HSC) population
- Differentiation proceeds through progressively lineage-restricted progenitors under the influence of specific growth factors and transcription factors
- Postnatally, hematopoiesis occurs primarily in red bone marrow (axial skeleton, proximal long bones in adults); in the fetus, sequentially in the yolk sac, liver/spleen, and then bone marrow

### Erythropoiesis

Red blood cell production proceeds through a defined maturation sequence: proerythroblast → basophilic erythroblast → polychromatophilic erythroblast → orthochromatic erythroblast → reticulocyte → mature erythrocyte. Key features of this process:

- Progressive hemoglobin accumulation and nuclear condensation
- Nuclear extrusion occurs at the orthochromatic erythroblast stage, producing an enucleated reticulocyte
- Reticulocytes retain residual ribosomal RNA (detectable with supravital stains) and mature into erythrocytes within ~1–2 days in circulation
- Mature erythrocytes lack a nucleus and mitochondria, relying entirely on anaerobic glycolysis for ATP generation

**Erythropoietin (EPO)** is the principal regulator, produced primarily by renal peritubular interstitial cells in response to tissue hypoxia (detected via hypoxia-inducible factor, HIF, signaling). EPO stimulates proliferation and differentiation of erythroid progenitors in the bone marrow.

$$\text{Reticulocyte count corrected} = \text{Reticulocyte \%} \times \frac{Hct_{patient}}{Hct_{normal}}$$

This correction accounts for the fact that reticulocyte percentage alone can be misleading when total red cell mass is abnormal (as in anemia, where the denominator of "percent of RBCs" is reduced).

### Leukopoiesis and Leukocyte Types

| Cell Type | Approx. % of WBC Differential | Primary Function |
| --- | --- | --- |
| Neutrophils | 50–70% | Phagocytosis of bacteria; first responders in acute inflammation |
| Lymphocytes | 20–40% | Adaptive immunity (T cells, B cells, NK cells) |
| Monocytes | 2–8% | Differentiate into tissue macrophages; phagocytosis, antigen presentation |
| Eosinophils | 1–4% | Defense against parasites; modulate allergic/inflammatory responses |
| Basophils | <1% | Release histamine and heparin; involved in allergic/inflammatory responses |

Mnemonic ordering by relative abundance: "Never Let Monkeys Eat Bananas" (Neutrophils > Lymphocytes > Monocytes > Eosinophils > Basophils).

Granulocytes (neutrophils, eosinophils, basophils) and monocytes derive from the myeloid lineage; lymphocytes derive from the lymphoid lineage, with T cells undergoing further maturation in the thymus.

### Thrombopoiesis

Platelets (thrombocytes) are anucleate cell fragments derived from megakaryocytes, large polyploid cells in the bone marrow that undergo cytoplasmic fragmentation to release thousands of platelets into circulation. **Thrombopoietin (TPO)**, produced primarily by the liver (and to a lesser extent the kidney), stimulates megakaryocyte proliferation and maturation. Platelets are essential for primary hemostasis (platelet plug formation) and provide a phospholipid surface for coagulation factor assembly.

### Hemoglobin Structure and Function

Hemoglobin is a tetrameric protein, typically composed of two α-globin and two β-globin chains (adult HbA), each bound to a heme group containing a central Fe²⁺ ion capable of reversibly binding one O₂ molecule.

$$Hb + 4O_2 \rightleftharpoons Hb(O_2)_4$$

- **Cooperative binding**: O₂ binding at one heme site increases affinity at the remaining sites, producing the characteristic sigmoidal oxygen-hemoglobin dissociation curve
- **Bohr effect**: increased $CO_2$/decreased pH (as in metabolically active tissue) shifts the curve rightward, decreasing O₂ affinity and promoting O₂ unloading where it is needed
- **2,3-BPG**: a glycolytic intermediate that stabilizes the low-affinity (deoxy) conformation of hemoglobin; elevated in chronic hypoxia, shifting the curve rightward to favor peripheral O₂ delivery

### Regulation of Erythropoiesis — Feedback Loop

```mermaid
flowchart LR
    A["↓ Tissue O2 delivery<br/>(hypoxia, anemia, altitude)"] --> B["↑ Renal HIF stabilization"]
    B --> C["↑ Erythropoietin (EPO) production"]
    C --> D["↑ Erythroid progenitor proliferation<br/>(bone marrow)"]
    D --> E["↑ RBC mass / Hct"]
    E --> F["↑ Tissue O2 delivery"]
    F -.negative feedback.-> A
```

### Common Disorders by Mechanism

| Category | Example | Mechanistic Basis |
| --- | --- | --- |
| Reduced production | Iron-deficiency anemia, aplastic anemia | Nutrient deficiency or marrow failure disrupting hematopoietic output |
| Increased destruction | Hemolytic anemia (e.g., G6PD deficiency, hereditary spherocytosis) | Premature RBC lysis exceeding marrow production capacity |
| Blood loss | Acute/chronic hemorrhage | Direct loss of formed elements and plasma |
| Malignant proliferation | Leukemias | Clonal, unregulated proliferation of a hematopoietic lineage, often with normal hematopoiesis crowded out |
| Thrombocytopenia | Immune thrombocytopenic purpura (ITP) | Immune-mediated platelet destruction or impaired thrombopoiesis |

Behavioral and laboratory presentations of these disorders can vary considerably with underlying etiology, chronicity, and compensatory marrow response, and diagnosis requires integration of multiple laboratory and clinical parameters beyond isolated cell counts.

### SVG: Oxygen-Hemoglobin Dissociation Curve with Rightward Shift (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<rect width="700" height="400" fill="#ffffff" />
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle" fill="#111">Oxygen-Hemoglobin Dissociation Curve (svg_diagram)</text>
<line x1="70" y1="340" x2="650" y2="340" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="60" x2="70" y2="340" stroke="#333" stroke-width="1.5" />
<text x="360" y="375" font-size="12" text-anchor="middle" fill="#333">PO2 (mmHg)</text>
<text x="30" y="200" font-size="12" text-anchor="middle" fill="#333" transform="rotate(-90 30 200)">% Hb Saturation</text>

<text x="60" y="345" font-size="10" text-anchor="end" fill="#666">0</text>

<text x="60" y="65" font-size="10" text-anchor="end" fill="#666">100</text>

<text x="220" y="355" font-size="10" text-anchor="middle" fill="#666">40</text>

<text x="380" y="355" font-size="10" text-anchor="middle" fill="#666">80</text>

<text x="540" y="355" font-size="10" text-anchor="middle" fill="#666">120</text>



<path d="M 70,335 C 150,330 190,310 230,240 C 260,180 300,120 380,90 C 460,75 550,68 640,65" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />

<text x="420" y="82" font-size="11" fill="`#1a5fb4`" font-weight="bold">Normal</text>



<path d="M 70,338 C 170,335 220,325 270,270 C 310,215 350,150 420,110 C 500,90 580,80 640,78" fill="none" stroke="`#c01c28`" stroke-width="2.5" stroke-dasharray="6,3" />

<text x="460" y="130" font-size="11" fill="`#c01c28`" font-weight="bold">Right shift</text>

<text x="440" y="145" font-size="9" fill="`#c01c28`">(↑CO2, ↓pH, ↑temp, ↑2,3-BPG)</text>

</svg>

### Related Topics

- Capillary Exchange and Starling Forces (plasma protein role in oncotic pressure)
- Hemostasis: primary platelet plug formation and the coagulation cascade
- Iron metabolism and regulation (hepcidin, transferrin, ferritin)
- Anemia classification: morphologic (MCV-based) and etiologic approaches
- Blood typing and transfusion immunology (ABO, Rh systems)
- Acid-base physiology and the role of hemoglobin as a buffer
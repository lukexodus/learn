## Blood Composition


### Overview

**Blood** is a specialized connective tissue consisting of cellular elements suspended in a fluid extracellular matrix called **plasma**. It circulates continuously through the cardiovascular system and performs transport (oxygen, carbon dioxide, nutrients, wastes, hormones), regulation (pH, temperature, fluid balance), and protection (immune defense, hemostasis) functions. In an adult human, blood makes up roughly 7–8% of body mass, corresponding to a volume of about 5 L in a 70 kg adult (approximately 70–80 mL/kg; values vary with sex, body composition, and fitness).

**Key Points**

- Blood is ~55% plasma and ~45% formed elements by volume in healthy adult humans; the proportion of red cells is the **hematocrit**.
- Plasma is ~90–92% water, with proteins (~7–8%), electrolytes, nutrients, gases, hormones, and wastes.
- Formed elements are **erythrocytes** (red blood cells), **leukocytes** (white blood cells), and **platelets** (thrombocytes, cell fragments).
- All formed elements derive from **hematopoietic stem cells** in the bone marrow.
- Blood is a non-Newtonian fluid, with viscosity roughly 3–4 times that of water at normal hematocrit.
- Blood composition is tightly regulated; deviations are diagnostic of many diseases.

---

### Prerequisite Refreshers

- **Connective tissue:** A tissue type comprising cells embedded in an extracellular matrix; in blood the matrix is liquid plasma.
- **Osmotic pressure and oncotic pressure:** Osmotic pressure is the pressure needed to prevent water movement across a semipermeable membrane due to solute concentration; oncotic (colloid osmotic) pressure is the portion due to large molecules such as plasma proteins.
- **Hemoglobin:** An iron-containing, four-subunit protein in erythrocytes that reversibly binds oxygen.
- **Hematopoiesis:** The formation of blood cells from stem cells, occurring mainly in bone marrow in adults.

---

### Overall Composition

```mermaid
flowchart TD
    A[Whole blood] --> B[Plasma ~55%]
    A --> C[Formed elements ~45%]
    B --> B1[Water ~90-92%]
    B --> B2[Proteins ~7-8%]
    B --> B3[Solutes: electrolytes, nutrients, gases, hormones, wastes]
    C --> C1[Erythrocytes ~99% of formed elements by number]
    C --> C2[Leukocytes <1%]
    C --> C3[Platelets <1% by volume]
    C2 --> D1[Neutrophils]
    C2 --> D2[Lymphocytes]
    C2 --> D3[Monocytes]
    C2 --> D4[Eosinophils]
    C2 --> D5[Basophils]
```

| Component | Approx. proportion (adult human) |
| --- | --- |
| Plasma | ~55% of volume |
| Buffy coat (leukocytes and platelets) | < 1% of volume |
| Erythrocytes (hematocrit) | ~40–45% (males ~41–50%; females ~36–44%; ranges vary by laboratory) |

A centrifuged anticoagulated sample separates into three layers: plasma (top), a thin **buffy coat** (middle), and packed red cells (bottom).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 380" width="560" height="380" font-family="Arial, Helvetica, sans-serif">
<title>Centrifuged Blood Sample Layers (svg_diagram)</title>
<text x="280" y="24" font-size="15" font-weight="bold" text-anchor="middle">Centrifuged Blood Sample Layers (svg_diagram)</text>

<rect x="200" y="50" width="80" height="270" rx="6" fill="#ffffff" stroke="#333" stroke-width="2" />
<rect x="202" y="52" width="76" height="140" fill="#f7e9a6" />
<rect x="202" y="192" width="76" height="6" fill="#f2f2f2" stroke="#999" stroke-width="0.5" />
<rect x="202" y="198" width="76" height="120" fill="#b5252b" />

<text x="300" y="125" font-size="12" fill="#333">Plasma (~55%)</text>
<line x1="280" y1="122" x2="296" y2="122" stroke="#333" />
<text x="300" y="192" font-size="12" fill="#333">Buffy coat (&lt;1%)</text>
<line x1="280" y1="195" x2="296" y2="195" stroke="#333" />
<text x="300" y="262" font-size="12" fill="#333">Erythrocytes (~45%)</text>
<line x1="280" y1="258" x2="296" y2="258" stroke="#333" />
<text x="195" y="195" font-size="11" text-anchor="end" fill="#555">Leukocytes and platelets</text>
<text x="280" y="350" font-size="11" text-anchor="middle">Schematic only; layer thicknesses approximate</text>
</svg>

**Blood volume** can be estimated by indicator dilution, and hematocrit relates to red-cell volume as:

$$Hct = \frac{V_{RBC}}{V_{blood}} \times 100\%$$

**Example**

A centrifuged capillary tube shows a total blood column of 50 mm and a packed red-cell column of 22 mm:

$$Hct = \frac{22}{50} \times 100\% = 44\%$$

**Output**

```plaintext
Hct = 44%
```

The simple height ratio slightly overestimates the true hematocrit because of plasma trapped between packed red cells (trapped plasma) [Inference: the correction is typically ~2–3% in standard microhematocrit methods].

---

### Plasma

Plasma is a straw-colored, slightly alkaline fluid (pH 7.35–7.45) with an osmolality of about 275–295 mOsm/kg. Serum is plasma minus clotting proteins (fibrinogen and others consumed during clotting).

#### Water

Water (~90–92% of plasma) is the solvent and transport medium, carrying dissolved solutes and heat.

#### Plasma Proteins

Total plasma protein is typically ~6–8 g/dL. The major classes are:

| Protein class | Approx. concentration | Main source | Principal functions |
| --- | --- | --- | --- |
| **Albumin** | ~3.5–5.0 g/dL (~55–60% of total) | Liver | Main contributor to plasma oncotic pressure (~75–80%); carrier for fatty acids, bilirubin, hormones, drugs, Ca²⁺ |
| **Globulins (α, β)** | ~2–3 g/dL combined | Mostly liver | Transport (transferrin, ceruloplasmin, lipoproteins, haptoglobin), protease inhibitors (α₁-antitrypsin), complement |
| **Gamma globulins (immunoglobulins)** | ~0.7–1.6 g/dL | Plasma cells (B lineage) | Antibodies (IgG, IgA, IgM, IgE, IgD) |
| **Fibrinogen** | ~0.2–0.4 g/dL (~4% of total) | Liver | Precursor of fibrin in coagulation; acute-phase reactant |
| **Clotting factors** (prothrombin, factor V, factor VIII, etc.) | Trace | Mostly liver | Coagulation cascade |
| **Complement proteins** | Variable | Liver, macrophages | Innate immunity and opsonization |
| **Regulatory proteins and hormones** | Trace | Various | Signaling (e.g., insulin, cytokines) |
| **Acute-phase proteins** (C-reactive protein, serum amyloid A) | Variable (rise during inflammation) | Liver | Inflammatory response |

Reference ranges differ by laboratory and method.

#### Plasma Protein Functions

1. **Oncotic pressure:** Plasma proteins, chiefly albumin, generate colloid osmotic pressure (~25–28 mmHg) that retains water in the vasculature.
2. **Transport:** Binding of hydrophobic or poorly soluble molecules.
3. **Buffering:** Protein side chains contribute to the buffer capacity.
4. **Immune defense:** Antibodies and complement.
5. **Hemostasis:** Coagulation factors and anticoagulant proteins (antithrombin, protein C and S).
6. **Viscosity contribution:** Particularly large proteins like fibrinogen raise plasma viscosity.

The **Landis–Pappenheimer** relationship approximates oncotic pressure as a nonlinear function of protein concentration. A commonly cited approximation for plasma is:

$$\pi = 2.1\,c + 0.16\,c^2 + 0.009\,c^3$$

where $\pi$ is oncotic pressure in mmHg and $c$ is total protein concentration in g/dL.

**Example**

For $c = 7.0\ g/dL$:

$$\pi = 2.1(7.0) + 0.16(49) + 0.009(343) = 14.7 + 7.84 + 3.087 \approx 25.6\ mmHg$$

**Output**

```plaintext
π ≈ 25.6 mmHg
```

#### Electrolytes

| Ion | Approx. plasma concentration (mmol/L) | Role |
| --- | --- | --- |
| Sodium ($Na^+$) | 135–145 | Principal extracellular cation; determines osmolality and volume |
| Potassium ($K^+$) | 3.5–5.0 | Resting membrane potential; cardiac excitability |
| Calcium (total) | 2.2–2.6 (~1.1–1.3 ionized) | Coagulation, muscle contraction, signaling |
| Magnesium ($Mg^{2+}$) | 0.7–1.1 | Enzyme cofactor, neuromuscular function |
| Chloride ($Cl^-$) | 98–107 | Principal extracellular anion |
| Bicarbonate ($HCO_3^-$) | 22–28 | Main plasma buffer; $CO_2$ transport |
| Phosphate | 0.8–1.5 | Buffering; energy metabolism; bone mineral |
| Sulfate and organic acids | Small | Anion balance |

The unmeasured ions can be estimated by the **anion gap**:

$$AG = [Na^+] - ([Cl^-] + [HCO_3^-])$$

Typically ~8–12 mmol/L (when $K^+$ is excluded), though the reference range depends on analyzer method.

**Example**

For $Na^+ = 140$, $Cl^- = 104$, and $HCO_3^- = 24$ mmol/L:

$$AG = 140 - (104 + 24) = 12\ mmol/L$$

**Output**

```plaintext
Anion gap = 12 mmol/L
```

Plasma osmolality can be approximated by:

$$Osm \approx 2[Na^+] + \frac{Glucose}{18} + \frac{BUN}{2.8}$$

with glucose and blood urea nitrogen (BUN) in mg/dL and sodium in mmol/L.

**Example**

For $Na^+ = 140$ mmol/L, glucose $= 90$ mg/dL, BUN $= 14$ mg/dL:

$$Osm \approx 280 + 5 + 5 = 290\ mOsm/kg$$

**Output**

```plaintext
Calculated osmolality ≈ 290 mOsm/kg
```

#### Other Dissolved Constituents

| Category | Examples | Notes |
| --- | --- | --- |
| **Nutrients** | Glucose (~70–100 mg/dL fasting), amino acids, lipids, vitamins | Transport from gut and liver to tissues |
| **Lipids and lipoproteins** | Chylomicrons, VLDL, LDL, HDL; cholesterol, triglycerides | Carried in lipoprotein particles because of insolubility |
| **Nitrogenous wastes** | Urea, creatinine, uric acid, ammonia | Transported to the kidneys for excretion |
| **Gases** | Dissolved $O_2$, $CO_2$, $N_2$ | Small fraction of total gas carriage |
| **Hormones** | Insulin, cortisol, thyroid hormones, etc. | Many bound to carrier proteins |
| **Bilirubin** | Breakdown product of heme | Bound to albumin; accumulates in jaundice |

---

### Formed Elements

#### Overview of Cell Types

| Cell type | Approx. count (adult human) | Diameter | Nucleus | Lifespan (approx.) | Main function |
| --- | --- | --- | --- | --- | --- |
| **Erythrocyte** | 4.2–6.1 × 10¹²/L | ~7–8 µm | Absent (mature) | ~120 days | $O_2$ and $CO_2$ transport |
| **Neutrophil** | 2.0–7.5 × 10⁹/L | 10–12 µm | Multilobed (2–5) | Hours in blood; days in tissue | Phagocytosis of bacteria |
| **Lymphocyte** | 1.0–4.0 × 10⁹/L | 7–15 µm | Large, round | Days to years | Adaptive immunity |
| **Monocyte** | 0.2–0.8 × 10⁹/L | 12–20 µm | Kidney-shaped | Hours to days in blood; months as macrophages | Phagocytosis, antigen presentation |
| **Eosinophil** | 0.04–0.4 × 10⁹/L | 10–14 µm | Bilobed | Days | Anti-parasitic and allergic responses |
| **Basophil** | 0.0–0.1 × 10⁹/L | 8–12 µm | Lobed, often obscured | Hours to days | Histamine release; allergic responses |
| **Platelet** | 150–400 × 10⁹/L | 2–3 µm | Absent (fragment) | ~7–10 days | Hemostasis |

Reference intervals vary with age, sex, altitude, and laboratory.

---

### Erythrocytes (Red Blood Cells)

#### Structure

- **Shape:** Biconcave disc, ~7–8 µm in diameter and ~2 µm thick, providing a high surface-area-to-volume ratio and flexibility to deform in capillaries.
- **Membrane:** Lipid bilayer with an underlying **spectrin–actin cytoskeleton** (tethered by ankyrin and band 3, protein 4.1, and glycophorins), which maintains shape and deformability.
- **Cytoplasm:** Dominated by hemoglobin (~270–340 g/L; about 97% of the dry weight of the cell), with glycolytic enzymes, carbonic anhydrase, and antioxidant systems. Mature mammalian erythrocytes lack nuclei and mitochondria, so they rely on **anaerobic glycolysis** for ATP and do not consume the oxygen they carry.
- Mammalian erythrocytes are anucleate, whereas the red blood cells of birds, reptiles, amphibians, and fish are nucleated.

#### Hemoglobin

Adult hemoglobin (HbA) is a tetramer ($\alpha_2\beta_2$), each subunit containing a **heme** group with a central $Fe^{2+}$ atom that binds one $O_2$ molecule, so one hemoglobin molecule binds up to four $O_2$ molecules.

| Hemoglobin type | Composition | Notes |
| --- | --- | --- |
| **HbA** | $\alpha_2\beta_2$ | ~95–98% in adults |
| **HbA₂** | $\alpha_2\delta_2$ | ~2–3.5% in adults |
| **HbF** | $\alpha_2\gamma_2$ | Fetal; higher $O_2$ affinity due to reduced 2,3-BPG binding |
| **HbS** | Valine replaces glutamate at $\beta$6 | Sickle hemoglobin; polymerizes when deoxygenated |
| **Methemoglobin** | Heme iron in $Fe^{3+}$ | Cannot bind $O_2$; reduced by methemoglobin reductase |
| **Carboxyhemoglobin** | $CO$ bound | $CO$ affinity ~200–250 times that of $O_2$ |

Oxygen binding is **cooperative**, producing a sigmoidal oxygen–hemoglobin dissociation curve described by the Hill equation:

$$Y = \frac{P_{O_2}^n}{P_{50}^n + P_{O_2}^n}$$

where $Y$ is fractional saturation, $P_{50}$ is the partial pressure at half-saturation (~26–27 mmHg for adult human blood at standard conditions), and $n$ is the Hill coefficient (~2.7 for hemoglobin).

**Example**

For $P_{O_2} = 40\ mmHg$ (typical mixed venous), $P_{50} = 26.8\ mmHg$, and $n = 2.7$:

$$Y = \frac{40^{2.7}}{26.8^{2.7} + 40^{2.7}} \approx \frac{1}{1 + (26.8/40)^{2.7}} \approx \frac{1}{1 + 0.339} \approx 0.75$$

**Output**

```plaintext
Y ≈ 0.75 (about 75% saturation)
```

Factors that shift the curve:

| Shift | Factors | Effect |
| --- | --- | --- |
| **Right** (lower affinity, easier unloading) | ↑ $PCO_2$, ↓ pH (Bohr effect), ↑ temperature, ↑ 2,3-bisphosphoglycerate (2,3-BPG) | Enhanced $O_2$ release in active tissue |
| **Left** (higher affinity) | ↓ $PCO_2$, ↑ pH, ↓ temperature, ↓ 2,3-BPG, HbF, CO | Reduced $O_2$ release |

#### Oxygen Content

Blood oxygen content combines hemoglobin-bound and dissolved oxygen:

$$C_{O_2} = (1.34 \times [Hb] \times S_{O_2}) + (0.003 \times P_{O_2})$$

where $[Hb]$ is in g/dL, $S_{O_2}$ is fractional saturation, $P_{O_2}$ is in mmHg, and $C_{O_2}$ is in mL $O_2$/dL. The factor 1.34 (mL/g) is the theoretical oxygen-binding capacity; measured values are often ~1.31–1.39 depending on method.

**Example**

For $[Hb] = 15\ g/dL$, $S_{O_2} = 0.98$, $P_{O_2} = 100\ mmHg$:

$$C_{O_2} = (1.34 \times 15 \times 0.98) + (0.003 \times 100) = 19.70 + 0.30 = 20.0\ mL/dL$$

**Output**

```plaintext
CaO2 ≈ 20.0 mL O2/dL
```

#### Red Cell Indices

| Index | Formula | Typical adult value |
| --- | --- | --- |
| **MCV** (mean corpuscular volume) | $\dfrac{Hct (\%) \times 10}{RBC\ (10^{12}/L)}$ (fL) | ~80–100 fL |
| **MCH** (mean corpuscular hemoglobin) | $\dfrac{Hb\ (g/dL) \times 10}{RBC\ (10^{12}/L)}$ (pg) | ~27–33 pg |
| **MCHC** | $\dfrac{Hb\ (g/dL)}{Hct\ (\%)} \times 100$ (g/dL) | ~32–36 g/dL |
| **RDW** | Variation in red cell size | ~11–15% |

**Example**

For $Hct = 45\%$, $Hb = 15\ g/dL$, and $RBC = 5.0 \times 10^{12}/L$:

$$MCV = \frac{45 \times 10}{5.0} = 90\ fL$$



$$MCH = \frac{15 \times 10}{5.0} = 30\ pg$$



$$MCHC = \frac{15}{45} \times 100 = 33.3\ g/dL$$

**Output**

```plaintext
MCV  = 90 fL
MCH  = 30 pg
MCHC = 33.3 g/dL
```

#### Erythrocyte Metabolism and Protection

- **Glycolysis (Embden–Meyerhof pathway)** produces ATP for membrane ion pumps ($Na^+/K^+$-ATPase) and maintains cell shape.
- **Rapoport–Luebering shunt** produces 2,3-BPG, which lowers hemoglobin's $O_2$ affinity.
- **Pentose phosphate pathway** generates NADPH for glutathione reduction, protecting against oxidative damage; **G6PD deficiency** impairs this pathway and can cause hemolysis under oxidative stress.
- **Carbonic anhydrase** catalyzes $CO_2 + H_2O \rightleftharpoons H_2CO_3 \rightleftharpoons H^+ + HCO_3^-$, enabling bicarbonate-based $CO_2$ transport.
- **Chloride shift:** $HCO_3^-$ exits red cells via band 3 in exchange for $Cl^-$.

#### Erythropoiesis

```mermaid
flowchart LR
    A[Hematopoietic stem cell] --> B[Common myeloid progenitor]
    B --> C[Megakaryocyte-erythroid progenitor]
    C --> D[BFU-E]
    D --> E[CFU-E]
    E --> F[Proerythroblast]
    F --> G[Basophilic erythroblast]
    G --> H[Polychromatic erythroblast]
    H --> I[Orthochromatic erythroblast]
    I --> J[Reticulocyte after enucleation]
    J --> K[Mature erythrocyte]
```

- **Site:** Red bone marrow in adults (vertebrae, ribs, sternum, pelvis, proximal long bones); yolk sac, liver, and spleen in the fetus.
- **Regulation:** The kidney peritubular interstitial cells sense reduced oxygen via **hypoxia-inducible factor (HIF)** and release **erythropoietin (EPO)**, which stimulates erythroid progenitors through the EPO receptor and JAK2–STAT5 signaling.
- **Requirements:** Iron, vitamin B₁₂, folate, vitamin B₆, copper, and protein.
- **Maturation:** Hemoglobin accumulation, nuclear condensation, and enucleation; reticulocytes (~1% of circulating red cells) mature in about 1–2 days in circulation.
- **Production rate:** ~2 million red cells per second in healthy adults [Inference: commonly cited approximation].

#### Iron Metabolism

| Aspect | Details |
| --- | --- |
| **Total body iron** | ~3–4 g in adults; ~65–70% in hemoglobin |
| **Dietary absorption** | Duodenum; heme iron via heme transporters; non-heme $Fe^{3+}$ reduced to $Fe^{2+}$ and taken up by DMT1 |
| **Transport** | **Transferrin** binds $Fe^{3+}$ in plasma |
| **Storage** | **Ferritin** and hemosiderin in the liver, spleen, and macrophages |
| **Export** | **Ferroportin** exports iron from enterocytes and macrophages |
| **Regulation** | **Hepcidin** (liver peptide) binds ferroportin and promotes its degradation, lowering iron availability; hepcidin rises with inflammation and iron overload |
| **Recycling** | Splenic macrophages phagocytose senescent red cells and recover iron for reuse |

#### Red Cell Destruction

Senescent erythrocytes (~120 days) become rigid and display "eat-me" signals (e.g., exposed phosphatidylserine, altered band 3). Splenic and hepatic macrophages remove them, and heme is degraded:

$$\text{Heme} \xrightarrow{\text{heme oxygenase}} \text{Biliverdin} + Fe^{2+} + CO$$



$$\text{Biliverdin} \xrightarrow{\text{biliverdin reductase}} \text{Bilirubin (unconjugated)}$$

Unconjugated bilirubin is carried on albumin to the liver, conjugated with glucuronic acid, and excreted in bile.

#### Blood Groups

| System | Antigens | Clinical relevance |
| --- | --- | --- |
| **ABO** | A and B carbohydrate antigens on red cells; naturally occurring anti-A and anti-B antibodies in plasma | Transfusion compatibility; group O individuals lack A and B antigens |
| **Rh (RhD)** | D antigen (Rh-positive if present) | Hemolytic disease of the fetus and newborn if Rh-negative mother carries an Rh-positive fetus |
| Others | Kell, Duffy, Kidd, MNS, etc. | Transfusion reactions and alloimmunization |

| ABO group | Red cell antigen | Plasma antibodies | Can donate red cells to | Can receive red cells from |
| --- | --- | --- | --- | --- |
| A | A | Anti-B | A, AB | A, O |
| B | B | Anti-A | B, AB | B, O |
| AB | A and B | None | AB | A, B, AB, O |
| O | None | Anti-A and anti-B | A, B, AB, O | O |

Allele frequencies and group distributions vary among populations. Compatibility testing and crossmatching are required in clinical practice.

---

### Leukocytes (White Blood Cells)

Leukocytes are nucleated cells that defend against pathogens and clear debris. They leave the circulation by **diapedesis** at postcapillary venules. They are classified as **granulocytes** (neutrophils, eosinophils, basophils) and **agranulocytes** (lymphocytes, monocytes).

#### Differential Count (Adult Human, Approximate)

| Cell type | % of leukocytes |
| --- | --- |
| Neutrophils | 40–70% |
| Lymphocytes | 20–40% |
| Monocytes | 2–8% |
| Eosinophils | 1–4% |
| Basophils | 0–1% |

A mnemonic ("Never Let Monkeys Eat Bananas") lists them in descending order of abundance.

#### Granulocytes

| Cell | Appearance | Granule content | Principal roles |
| --- | --- | --- | --- |
| **Neutrophil** | Multilobed nucleus; pale pink-lilac granules | Myeloperoxidase, lysozyme, defensins, elastase, lactoferrin | First responder to bacterial and fungal infection; phagocytosis, respiratory burst, degranulation, **neutrophil extracellular traps (NETs)** |
| **Eosinophil** | Bilobed nucleus; bright red-orange granules | Major basic protein, eosinophil peroxidase, eosinophil cationic protein | Defense against helminths; modulation of allergic inflammation |
| **Basophil** | Lobed nucleus obscured by large dark blue-purple granules | Histamine, heparin, leukotrienes | Allergic reactions via IgE-bound FcεRI; related to tissue mast cells |

Neutrophil functions include chemotaxis (e.g., toward IL-8/CXCL8, C5a, fMLP), the **leukocyte adhesion cascade** (selectin-mediated rolling, integrin-mediated firm adhesion, transmigration), phagocytosis, and the **respiratory burst** (NADPH oxidase generating superoxide):

$$2\,O_2 + NADPH \xrightarrow{\text{NADPH oxidase}} 2\,O_2^{\bullet-} + NADP^+ + H^+$$

#### Agranulocytes

| Cell | Appearance | Roles |
| --- | --- | --- |
| **Lymphocytes** | Large round nucleus with thin rim of cytoplasm | **T cells** (cell-mediated immunity; CD4⁺ helper, CD8⁺ cytotoxic, regulatory); **B cells** (antibody production, plasma cell differentiation); **NK cells** (innate cytotoxicity) |
| **Monocytes** | Largest leukocyte; kidney-shaped nucleus | Differentiate into **macrophages** and **dendritic cells** in tissue; phagocytosis, antigen presentation, cytokine release |

#### Leukopoiesis

```mermaid
flowchart TD
    A[Hematopoietic stem cell] --> B[Common myeloid progenitor]
    A --> C[Common lymphoid progenitor]
    B --> D[Granulocyte-monocyte progenitor]
    B --> E[Megakaryocyte-erythroid progenitor]
    D --> F[Myeloblast: neutrophil, eosinophil, basophil lineages]
    D --> G[Monoblast: monocyte]
    C --> H[T cell precursors: thymus]
    C --> I[B cell precursors: bone marrow]
    C --> J[NK cell precursors]
    E --> K[Erythroid lineage]
    E --> L[Megakaryocyte: platelets]
```

- Regulated by colony-stimulating factors (**G-CSF** for neutrophils, **GM-CSF**, **M-CSF**), interleukins (**IL-3**, **IL-5** for eosinophils, **IL-7** for lymphoid cells), and stem cell factor (SCF).
- Bone marrow holds a large reserve of mature neutrophils (the storage pool), which can be mobilized rapidly during infection or stress, producing **neutrophilia** and an increase in immature "band" forms (a "left shift").

#### Clinical Terms for Leukocyte Changes

| Term | Meaning |
| --- | --- |
| **Leukocytosis / leukopenia** | Elevated / decreased total white count |
| **Neutrophilia / neutropenia** | Elevated / decreased neutrophils |
| **Lymphocytosis / lymphopenia** | Elevated / decreased lymphocytes |
| **Eosinophilia** | Elevated eosinophils (allergy, parasites, drug reactions) |
| **Leukemia** | Malignant proliferation of hematopoietic cells |

---

### Platelets (Thrombocytes)

#### Structure

Platelets are anucleate cytoplasmic fragments (2–3 µm) shed from **megakaryocytes** in the bone marrow. They contain:

- **Alpha granules:** Fibrinogen, von Willebrand factor, factor V, PDGF, P-selectin.
- **Dense granules:** ADP, ATP, serotonin, calcium, polyphosphate.
- **Open canalicular system:** Membrane invaginations that increase surface area.
- **Cytoskeleton:** Actin and microtubule marginal band maintaining the discoid shape.
- **Membrane receptors:** GPIb-IX-V (binds von Willebrand factor), GPIIb/IIIa (integrin αIIbβ3, binds fibrinogen), GPVI (collagen), P2Y₁₂ and P2Y₁ (ADP), PAR1/PAR4 (thrombin).

#### Thrombopoiesis

**Thrombopoietin (TPO)**, produced mainly by the liver, stimulates megakaryocyte development through the MPL receptor. A single megakaryocyte can yield thousands of platelets (estimates ~1000–5000). About one-third of platelets are sequestered in the spleen under normal conditions.

#### Platelet Functions

1. **Adhesion:** Exposed subendothelial collagen binds vWF, which engages GPIb on platelets, particularly under high shear.
2. **Activation:** Shape change, granule release, and exposure of phosphatidylserine; thromboxane A₂ (TXA₂) synthesis via cyclooxygenase-1.
3. **Aggregation:** Activated GPIIb/IIIa binds fibrinogen, bridging platelets.
4. **Procoagulant activity:** The platelet surface supports assembly of coagulation factor complexes (tenase and prothrombinase) and thrombin generation.
5. **Clot retraction and wound repair:** Contraction of the actin–myosin machinery and release of growth factors.

---

### Hemostasis and Coagulation

Hemostasis halts bleeding through three overlapping steps.

```mermaid
flowchart TD
    A[Vascular injury] --> B[Vasoconstriction]
    A --> C[Platelet plug: adhesion, activation, aggregation]
    A --> D[Coagulation cascade activation]
    D --> E[Thrombin generation]
    E --> F[Fibrinogen to fibrin]
    F --> G[Stabilized fibrin mesh with platelets: clot]
    G --> H[Clot retraction]
    H --> I[Fibrinolysis by plasmin: clot dissolution]
```

#### Coagulation Cascade (Cell-Based Model)

| Phase | Events |
| --- | --- |
| **Initiation** | Tissue factor (TF) exposed on subendothelial cells binds factor VIIa; activates factors IX and X; small amounts of thrombin are generated |
| **Amplification** | Thrombin activates platelets, factors V, VIII, and XI |
| **Propagation** | Tenase ($IXa$-$VIIIa$) and prothrombinase ($Xa$-$Va$) complexes assemble on activated platelet surfaces, generating a thrombin burst |
| **Stabilization** | Thrombin converts fibrinogen to fibrin; factor XIIIa cross-links fibrin; TAFI limits fibrinolysis |

The classical "intrinsic" and "extrinsic" pathways converge at the **common pathway** at factor X, and are still used to interpret laboratory tests:

| Test | Pathway assessed | Prolonged by |
| --- | --- | --- |
| **Prothrombin time (PT), INR** | Extrinsic and common | Warfarin, vitamin K deficiency, liver disease, factor VII deficiency |
| **Activated partial thromboplastin time (aPTT)** | Intrinsic and common | Heparin, hemophilia A and B, factor XII, XI deficiency, lupus anticoagulant |
| **Thrombin time** | Fibrinogen to fibrin | Heparin, fibrinogen abnormalities |

The **International Normalized Ratio** is calculated as:

$$INR = \left(\frac{PT_{patient}}{PT_{normal\ mean}}\right)^{ISI}$$

where $ISI$ is the International Sensitivity Index of the thromboplastin reagent.

**Example**

For $PT_{patient} = 18\ s$, $PT_{normal\ mean} = 12\ s$, $ISI = 1.0$:

$$INR = (18/12)^{1.0} = 1.5$$

**Output**

```plaintext
INR = 1.5
```

#### Natural Anticoagulants and Fibrinolysis

- **Antithrombin** (inhibits thrombin and factor Xa; potentiated by heparin).
- **Protein C and protein S** (inactivate factors Va and VIIIa; protein C is activated by thrombin–thrombomodulin).
- **Tissue factor pathway inhibitor (TFPI)** (inhibits TF–VIIa–Xa).
- **Endothelial products:** Nitric oxide, prostacyclin, and surface heparan sulfate inhibit platelet activation and coagulation.
- **Fibrinolysis:** Tissue plasminogen activator (tPA) converts plasminogen to **plasmin**, which degrades fibrin to fibrin degradation products, including **D-dimer**; inhibited by PAI-1 and α₂-antiplasmin.

#### Vitamin K Dependence

Factors II, VII, IX, and X (and proteins C and S) require **vitamin K** for γ-carboxylation of glutamate residues, enabling calcium-dependent binding to phospholipid surfaces. Warfarin inhibits vitamin K epoxide reductase (VKOR), reducing synthesis of functional vitamin K-dependent factors.

---

### Blood as a Fluid: Rheology

Blood's flow properties depend on hematocrit, plasma proteins, red cell deformability, aggregation, and shear rate.

- **Non-Newtonian behavior:** Viscosity falls as shear rate increases (**shear thinning**) because red cell aggregates (**rouleaux**) disperse and cells align and deform.
- **Hematocrit dependence:** Viscosity rises sharply with hematocrit; polycythemia raises viscosity, whereas anemia lowers it.
- **Fåhræus effect:** In small vessels, red cells concentrate in the axial stream, so tube hematocrit is lower than systemic hematocrit.
- **Fåhræus–Lindqvist effect:** Apparent viscosity decreases in vessels with diameters from approximately 300 µm down to about 10 µm.
- **Typical viscosity:** ~3–4 mPa·s at normal hematocrit and high shear, versus ~0.7 mPa·s for water at 37 °C.

A simple empirical relation for relative viscosity is:

$$\eta_{rel} = \frac{\eta_{blood}}{\eta_{plasma}} \approx 1 + 2.5\,H + 7.35\,H^2$$

where $H$ is hematocrit as a fraction (a simplified approximation valid only over limited ranges).

**Example**

For $H = 0.45$:

$$\eta_{rel} \approx 1 + 1.125 + 1.488 = 3.61$$

**Output**

```plaintext
Relative viscosity ≈ 3.6 (blood relative to plasma)
```

---

### Gas Transport in Blood

| Gas | Dissolved | Combined form | Notes |
| --- | --- | --- | --- |
| **$O_2$** | ~1.5–2% of total | Bound to hemoglobin (~98%) | $O_2$ capacity ~20 mL/dL at $Hb = 15$ g/dL |
| **$CO_2$** | ~5–10% | Bicarbonate (~70%); carbamino compounds (~20–25%) | Haldane effect: deoxygenated Hb binds more $CO_2$ |

- **Bohr effect:** Higher $PCO_2$ and lower pH decrease hemoglobin affinity for $O_2$.
- **Haldane effect:** Oxygenation of hemoglobin decreases its ability to carry $CO_2$ and $H^+$, favoring $CO_2$ release in the lungs.
- **Percentages vary** with physiological state and source.

---

### Acid–Base Buffering in Blood

Blood pH is maintained at 7.35–7.45 by buffer systems, respiratory control of $CO_2$, and renal regulation of $H^+$ and $HCO_3^-$.

| Buffer | Characteristics |
| --- | --- |
| **Bicarbonate–carbonic acid** | Most important extracellular buffer; open system with respiratory and renal regulation |
| **Hemoglobin** | Major intracellular buffer; imidazole groups of histidine residues |
| **Plasma proteins** | Additional buffering via side chains |
| **Phosphate** | Important in urine and intracellular fluid; minor in plasma |

The **Henderson–Hasselbalch equation** for the bicarbonate system:

$$pH = 6.1 + \log\left(\frac{[HCO_3^-]}{0.03 \times P_{CO_2}}\right)$$

**Example**

For $[HCO_3^-] = 24\ mmol/L$ and $P_{CO_2} = 40\ mmHg$:

$$pH = 6.1 + \log\left(\frac{24}{0.03 \times 40}\right) = 6.1 + \log(20) = 6.1 + 1.301 = 7.40$$

**Output**

```plaintext
pH = 7.40
```

---

### Hematopoiesis

#### Sites Across Development

| Stage | Main site |
| --- | --- |
| Early embryo (weeks ~2–8) | Yolk sac (primitive hematopoiesis) |
| Fetus (~weeks 6–30) | Aorta–gonad–mesonephros region, then liver and spleen |
| Late fetus onward | Bone marrow |
| Childhood | Marrow of most bones |
| Adult | Axial skeleton and proximal long bones (red marrow); yellow (fatty) marrow elsewhere |

Extramedullary hematopoiesis in the liver or spleen can reappear in disease (e.g., myelofibrosis).

#### Stem Cell Hierarchy

Hematopoietic stem cells (HSCs) are rare (~1 in 10,000–100,000 marrow cells [Inference: estimates vary by definition and species]), self-renewing, and multipotent. They reside in **niches** formed by stromal cells, endothelial cells, and osteoblasts, which provide signals such as CXCL12 and stem cell factor (KIT ligand). Lineage commitment is guided by transcription factors, including GATA1 (erythroid and megakaryocytic), PU.1 (myeloid), and PAX5 (B-lineage).

#### Regulators of Hematopoiesis

| Factor | Primary target |
| --- | --- |
| **Erythropoietin (EPO)** | Erythroid progenitors |
| **Thrombopoietin (TPO)** | Megakaryocytes and HSCs |
| **G-CSF** | Neutrophil lineage |
| **GM-CSF** | Granulocyte and monocyte lineages |
| **M-CSF** | Monocyte and macrophage lineage |
| **IL-3, IL-5, IL-7** | Multipotent progenitors, eosinophils, lymphoid cells |
| **Stem cell factor (SCF)** | Early progenitors, mast cells |

---

### Blood Collection and Laboratory Assessment

#### Anticoagulants and Sample Types

| Sample | Anticoagulant | Mechanism / use |
| --- | --- | --- |
| **EDTA tube** | EDTA (K₂ or K₃) | Chelates calcium; complete blood count |
| **Citrate tube** | Sodium citrate | Chelates calcium reversibly; coagulation tests |
| **Heparin tube** | Heparin | Potentiates antithrombin; chemistry and blood gas |
| **Serum (no anticoagulant)** | None | Clot allowed to form; chemistry and serology |
| **Fluoride-oxalate tube** | Sodium fluoride and potassium oxalate | Inhibits glycolysis; glucose measurement |

#### Complete Blood Count (CBC) Typical Adult Reference Ranges

| Parameter | Typical range (varies by laboratory) |
| --- | --- |
| Hemoglobin | ~13.5–17.5 g/dL (male); ~12.0–15.5 g/dL (female) |
| Hematocrit | ~41–50% (male); ~36–44% (female) |
| RBC count | ~4.5–5.9 × 10¹²/L (male); ~4.1–5.1 × 10¹²/L (female) |
| MCV | ~80–100 fL |
| WBC | ~4.0–11.0 × 10⁹/L |
| Platelets | ~150–400 × 10⁹/L |
| Reticulocytes | ~0.5–2.5% |

#### Other Common Tests

- **Peripheral blood smear:** Morphology of red cells (e.g., sickle cells, schistocytes, target cells), white cells (blasts, atypical lymphocytes), and platelets.
- **Erythrocyte sedimentation rate (ESR):** Rate of red cell settling; nonspecific marker of inflammation (affected by fibrinogen and rouleaux formation).
- **Iron studies:** Serum iron, transferrin saturation, total iron-binding capacity, ferritin.
- **Hemoglobin electrophoresis or HPLC:** Identifies hemoglobinopathies.
- **Arterial blood gas:** $pH$, $PaCO_2$, $PaO_2$, bicarbonate, base excess.
- **Basic metabolic and liver panels:** Electrolytes, glucose, urea, creatinine, bilirubin, albumin, transaminases.
- **Flow cytometry:** Immunophenotyping of leukocyte subsets and malignant clones.
- **Bone marrow aspiration and biopsy:** Diagnosis of marrow disorders.

**Example: Interpreting a CBC Pattern**

A patient has $Hb = 9.0\ g/dL$, $MCV = 68\ fL$, $RDW$ elevated, and low ferritin. The small red cells (microcytosis) with variable size and depleted iron stores are most consistent with **iron-deficiency anemia**. Other causes of microcytic anemia (thalassemia, anemia of chronic disease) are distinguished by ferritin, iron indices, and hemoglobin electrophoresis, and interpretation requires clinical context.

---

### Calculation Script Example

```python
import math

def hematocrit(rbc_height_mm, total_height_mm):
    return rbc_height_mm / total_height_mm * 100.0

def red_cell_indices(hb_g_dl, hct_pct, rbc_e12_l):
    mcv = hct_pct * 10.0 / rbc_e12_l
    mch = hb_g_dl * 10.0 / rbc_e12_l
    mchc = hb_g_dl / hct_pct * 100.0
    return mcv, mch, mchc

def oxygen_content(hb_g_dl, sat, pao2_mmhg):
    return 1.34 * hb_g_dl * sat + 0.003 * pao2_mmhg

def hill_saturation(po2, p50=26.8, n=2.7):
    return po2 ** n / (p50 ** n + po2 ** n)

def anion_gap(na, cl, hco3):
    return na - (cl + hco3)

def henderson_hasselbalch(hco3, pco2):
    return 6.1 + math.log10(hco3 / (0.03 * pco2))

def calc_osmolality(na, glucose_mg_dl, bun_mg_dl):
    return 2 * na + glucose_mg_dl / 18.0 + bun_mg_dl / 2.8

def inr(pt_patient, pt_normal, isi=1.0):
    return (pt_patient / pt_normal) ** isi

print("Hct (%):", round(hematocrit(22, 50), 1))
mcv, mch, mchc = red_cell_indices(15.0, 45.0, 5.0)
print("MCV, MCH, MCHC:", round(mcv, 1), round(mch, 1), round(mchc, 1))
print("CaO2 (mL/dL):", round(oxygen_content(15.0, 0.98, 100), 1))
print("Saturation at PO2 40:", round(hill_saturation(40), 2))
print("Anion gap:", anion_gap(140, 104, 24))
print("pH:", round(henderson_hasselbalch(24, 40), 2))
print("Osmolality:", round(calc_osmolality(140, 90, 14), 1))
print("INR:", round(inr(18, 12, 1.0), 2))
```

**Output**

```plaintext
Hct (%): 44.0
MCV, MCH, MCHC: 90.0 30.0 33.3
CaO2 (mL/dL): 20.0
Saturation at PO2 40: 0.75
Anion gap: 12
pH: 7.4
Osmolality: 290.2
INR: 1.5
```

---

### Comparative Aspects

| Group | Features of blood composition |
| --- | --- |
| **Mammals** | Anucleate biconcave erythrocytes (camelids and some others have elliptical, anucleate cells); hemoglobin-based $O_2$ transport |
| **Birds, reptiles, amphibians, most fish** | Nucleated, usually oval erythrocytes; thrombocytes (nucleated) replace platelets |
| **Fish (Antarctic icefish, Channichthyidae)** | Lack hemoglobin and red cells in most species; rely on dissolved oxygen in cold, oxygen-rich water |
| **Arthropods and many molluscs** | Hemolymph with **hemocyanin** (copper-based oxygen carrier; blue when oxygenated); cells called hemocytes |
| **Annelids** | Extracellular hemoglobin (erythrocruorin) dissolved in plasma in many species |
| **Insects** | Hemolymph transports nutrients and immune cells but generally does not carry most of the respiratory gases (tracheal system) |
| **High-altitude and diving animals** | Elevated hemoglobin concentration, high-affinity hemoglobin variants (e.g., bar-headed goose, llama), large myoglobin stores in diving mammals |
| **Camelids** | Small, elliptical, anucleate red cells that tolerate large osmotic swings during dehydration |

Normal values and cell counts differ substantially across species and with age, sex, and environment.

---

### Pathophysiology and Clinical Correlates

#### Disorders of Red Cells

| Condition | Basis |
| --- | --- |
| **Iron-deficiency anemia** | Insufficient iron for heme synthesis; microcytic, hypochromic cells |
| **Vitamin B₁₂ or folate deficiency (megaloblastic anemia)** | Impaired DNA synthesis; macrocytic cells |
| **Anemia of chronic disease** | Hepcidin-mediated iron sequestration; reduced EPO response |
| **Hemolytic anemias** | Premature red cell destruction (autoimmune, hereditary spherocytosis, G6PD deficiency, mechanical) |
| **Sickle cell disease** | HbS polymerization under deoxygenation; vaso-occlusion and hemolysis |
| **Thalassemias** | Reduced synthesis of α or β globin chains; imbalance and ineffective erythropoiesis |
| **Aplastic anemia** | Marrow failure with pancytopenia |
| **Polycythemia (primary or secondary)** | Elevated red cell mass; increased viscosity and thrombosis risk |
| **Methemoglobinemia / carbon monoxide poisoning** | Impaired $O_2$ transport despite normal $PO_2$; oxygen saturation measurements require co-oximetry for accuracy |

#### Disorders of Leukocytes

| Condition | Basis |
| --- | --- |
| **Leukemias** | Clonal malignant proliferation of marrow cells (acute and chronic; myeloid or lymphoid) |
| **Lymphomas** | Malignancies of lymphocytes in lymphoid tissue |
| **Neutropenia** | Increased infection risk; causes include chemotherapy, autoimmunity, drugs |
| **Primary immunodeficiencies** | Defects in lymphocyte, phagocyte, or complement function |
| **Eosinophilia and mast cell disorders** | Allergy, parasitic infection, clonal disorders |

#### Disorders of Hemostasis

| Condition | Basis |
| --- | --- |
| **Hemophilia A / B** | Deficiency of factor VIII / IX (X-linked recessive); prolonged aPTT |
| **von Willebrand disease** | Deficient or dysfunctional vWF; impaired platelet adhesion and factor VIII stability |
| **Immune thrombocytopenia** | Autoantibody-mediated platelet destruction |
| **Disseminated intravascular coagulation (DIC)** | Systemic activation of coagulation with consumption of factors and platelets |
| **Venous thromboembolism** | Virchow's triad: stasis, endothelial injury, hypercoagulability; inherited thrombophilias (e.g., factor V Leiden) |
| **Vitamin K deficiency or warfarin effect** | Reduced vitamin K-dependent clotting factors |

#### Disorders of Plasma

| Condition | Basis |
| --- | --- |
| **Hypoalbuminemia** | Liver disease, nephrotic syndrome, malnutrition; edema from reduced oncotic pressure |
| **Hyper- and hyponatremia, hyper- and hypokalemia** | Disturbed water or ion balance; altered excitability and volume |
| **Hyperlipidemia** | Elevated lipoproteins; cardiovascular risk |
| **Monoclonal gammopathy and multiple myeloma** | Clonal plasma cell proliferation with abnormal immunoglobulins |
| **Hyperbilirubinemia (jaundice)** | Excess bilirubin from hemolysis, hepatic dysfunction, or biliary obstruction |
| **Hypoglycemia / hyperglycemia** | Disturbed glucose homeostasis |

Clinical presentations and thresholds depend on age, population, and diagnostic criteria, and interpretation requires clinical correlation.

---

### Blood Transfusion and Blood Products

| Product | Content | Common use |
| --- | --- | --- |
| **Packed red blood cells** | Concentrated erythrocytes | Anemia, hemorrhage |
| **Fresh frozen plasma** | Plasma with clotting factors | Coagulopathy |
| **Platelet concentrates** | Platelets | Thrombocytopenia, bleeding |
| **Cryoprecipitate** | Fibrinogen, factor VIII, vWF, factor XIII | Hypofibrinogenemia |
| **Albumin** | Purified plasma protein | Volume expansion in selected conditions |
| **Immunoglobulin** | Pooled IgG | Immune deficiency, passive immunization |

Risks include hemolytic reactions (ABO incompatibility), febrile and allergic reactions, transfusion-related acute lung injury (TRALI), circulatory overload, and infection. Use is guided by clinical protocols.

---

### Practical Study Examples

**Example: Calculating Oxygen-Carrying Capacity**

A patient with severe anemia has $Hb = 7\ g/dL$ and $SaO_2 = 98\%$:

$$C_{O_2} = 1.34 \times 7 \times 0.98 + 0.003 \times 100 = 9.19 + 0.30 \approx 9.5\ mL/dL$$

**Output**

```plaintext
CaO2 ≈ 9.5 mL O2/dL (less than half the normal ~20 mL/dL)
```

Although $PaO_2$ and saturation are normal, oxygen content is greatly reduced because hemoglobin is low. This illustrates why saturation alone does not describe oxygen delivery.

**Example: Interpreting Hematocrit Change After Hemorrhage and Fluid Resuscitation**

Immediately after acute hemorrhage, hematocrit may remain normal because red cells and plasma are lost proportionally. Over hours, interstitial fluid shifts into capillaries and infused crystalloid dilute the blood, lowering hematocrit and hemoglobin. Early hematocrit therefore underestimates blood loss.

**Example: Why Is Serum Different from Plasma?**

Serum is the fluid obtained after blood clots; fibrinogen and other clotting proteins are consumed and platelets release additional substances (e.g., potassium, growth factors). Serum potassium is therefore slightly higher than plasma potassium (typically by ~0.1–0.5 mmol/L), which matters when platelet counts are very high (pseudohyperkalemia).

**Example: Matching Blood Groups in an Emergency**

For a patient with unknown blood group in an emergency, group O red cells (and AB or low-titer O plasma, depending on the protocol) are typically used, because O red cells lack A and B antigens. Local protocols govern Rh and plasma selection.

**Example: Predicting Edema in Hypoalbuminemia**

A fall in albumin from 4.0 to 2.0 g/dL reduces plasma oncotic pressure significantly. Using the Landis–Pappenheimer relationship with total protein dropping from 7.0 to ~5.0 g/dL:

$$\pi = 2.1(5.0) + 0.16(25) + 0.009(125) = 10.5 + 4.0 + 1.125 \approx 15.6\ mmHg$$

**Output**

```plaintext
π ≈ 15.6 mmHg (down from ~25.6 mmHg)
```

The lowered oncotic pressure weakens the force retaining fluid in capillaries, promoting interstitial edema.

---

### Summary of Structure–Function Pairings

| Component | Key feature | Function |
| --- | --- | --- |
| Plasma water | Universal solvent | Transport medium for solutes and heat |
| Albumin | Abundant, negatively charged | Oncotic pressure; carrier protein |
| Immunoglobulins | Variable antigen-binding regions | Humoral immunity |
| Fibrinogen and clotting factors | Convertible to fibrin | Hemostasis |
| Electrolytes and bicarbonate | Charged solutes | Osmolality, membrane potentials, pH buffering |
| Erythrocytes | Biconcave, anucleate, hemoglobin-rich | Efficient $O_2$/$CO_2$ transport and deformability |
| Neutrophils and monocytes | Phagocytic, migratory | Innate defense and tissue repair |
| Lymphocytes | Antigen-receptor diversity | Adaptive immunity |
| Eosinophils and basophils | Granule contents | Parasite defense; allergic inflammation |
| Platelets | Adhesion receptors, granules | Primary hemostasis and clot support |
| Hematopoietic stem cells | Multipotent, self-renewing | Lifelong blood cell replenishment |
| Erythropoietin, TPO, CSFs | Lineage-specific cytokines | Demand-matched cell production |

---

**Conclusion**

Blood is a dynamic tissue whose fluid and cellular components are tuned for transport, regulation, and defense. Plasma carries water, proteins, electrolytes, nutrients, hormones, and wastes while setting osmotic and oncotic balance and buffering pH. Erythrocytes deliver oxygen and assist in carbon dioxide transport through hemoglobin and carbonic anhydrase, leukocytes mount innate and adaptive immune responses, and platelets with coagulation proteins provide rapid hemostasis. All formed elements arise from hematopoietic stem cells under cytokine and niche control, and their numbers and functions are monitored clinically through blood counts, chemistry, and coagulation tests. Alterations in any component reveal specific physiological and pathological states, from anemia and clotting disorders to infection, malignancy, and metabolic disease.

**Related Topics**

- Hematopoiesis and stem cell biology
- Oxygen and carbon dioxide transport (hemoglobin dissociation curve)
- Hemostasis, coagulation, and fibrinolysis
- Immune system: innate and adaptive immunity
- Blood groups and transfusion medicine
- Acid–base balance and renal regulation
- Iron metabolism and anemias
- Hematologic malignancies (leukemia, lymphoma, myeloma)
- Plasma proteins and oncotic pressure
- Comparative respiratory pigments across animals
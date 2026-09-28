## Pancreatic Hormones


### Overview

The endocrine pancreas, organized into microscopic clusters called the **islets of Langerhans**, secretes hormones central to systemic glucose, lipid, and nutrient homeostasis. While the exocrine pancreas (acinar tissue) handles digestive enzyme secretion, the islets contain distinct cell populations each secreting a specific hormone, with insulin and glucagon forming the principal antagonistic pair regulating blood glucose concentration within a narrow physiological range.

### Islet Cell Types and Hormones

| Cell Type | Proportion (approximate) | Hormone Secreted | Primary Effect |
| --- | --- | --- | --- |
| Beta (β) cells | ~65-80% | Insulin | Lowers blood glucose |
| Alpha (α) cells | ~15-20% | Glucagon | Raises blood glucose |
| Delta (δ) cells | ~3-10% | Somatostatin | Inhibits insulin, glucagon, and GI hormone secretion |
| PP (F) cells | Small minority | Pancreatic polypeptide | Modulates GI secretion and motility |

**Key Points**

- Islet cell types are arranged with specific spatial organization within each islet (classically described as a beta-cell-dominant core with alpha and delta cells at the periphery in rodent islets, though human islet cytoarchitecture is now recognized to be considerably more intermixed); this spatial arrangement supports paracrine signaling between adjacent cell types, notably somatostatin's local inhibitory influence on both insulin and glucagon secretion. [Inference] The functional significance of species differences in islet cytoarchitecture between rodent and human models remains an area of ongoing comparative physiological interest.

```mermaid
flowchart TD
    A[Islet of Langerhans] --> B[Beta cells: Insulin]
    A --> C[Alpha cells: Glucagon]
    A --> D[Delta cells: Somatostatin]
    A --> E[PP cells: Pancreatic polypeptide]
    D -.inhibits.-> B
    D -.inhibits.-> C
```

### Insulin: Synthesis and Secretion Mechanism

- Synthesized as **preproinsulin**, cleaved to **proinsulin**, then processed within secretory granules into mature **insulin** and **C-peptide** in equimolar amounts; C-peptide, though not itself biologically active in glucose regulation, serves as a useful clinical marker of endogenous insulin production (since it is not present in exogenously administered insulin preparations).

**Glucose-Stimulated Insulin Secretion Mechanism**

1. Glucose enters the beta cell via the **GLUT2** transporter (a high-capacity, insulin-independent glucose transporter in humans, allowing glucose entry proportional to extracellular concentration).
2. Glucose is phosphorylated by **glucokinase**, the rate-limiting step and the beta cell's functional glucose sensor, and metabolized through glycolysis and oxidative phosphorylation, raising the intracellular ATP:ADP ratio.
3. The elevated ATP:ADP ratio closes ATP-sensitive K⁺ (K_ATP) channels, causing membrane depolarization.
4. Depolarization opens voltage-gated Ca²⁺ channels, and the resulting Ca²⁺ influx triggers exocytosis of pre-formed insulin-containing secretory granules.

```mermaid
flowchart TD
    A[Glucose enters beta cell via GLUT2] --> B[Glucokinase phosphorylates glucose]
    B --> C[Glycolysis and oxidative phosphorylation]
    C --> D[Increased ATP:ADP ratio]
    D --> E[K-ATP channel closure]
    E --> F[Membrane depolarization]
    F --> G[Voltage-gated Ca2+ channel opens]
    G --> H[Ca2+ influx triggers insulin granule exocytosis]
```

### Diagram: Beta Cell Glucose-Sensing Mechanism (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 220">
<text x="230" y="20" font-size="14" font-weight="bold" text-anchor="middle">Beta Cell Insulin Secretion (svg_diagram)</text>
<rect x="30" y="60" width="400" height="20" fill="#c9d6e3" />
<text x="180" y="55" font-size="9">Beta cell membrane</text>
<rect x="60" y="60" width="25" height="20" fill="#3a6fd8" />
<text x="40" y="100" font-size="8">GLUT2</text>
<circle cx="150" cy="120" r="15" fill="#e8a13a" />
<text x="120" y="150" font-size="8">Glucokinase → ATP↑</text>
<rect x="230" y="60" width="25" height="20" fill="#c9432c" />
<text x="215" y="100" font-size="8">K-ATP (closes)</text>
<rect x="330" y="60" width="25" height="20" fill="#2c8a4a" />
<text x="310" y="100" font-size="8">Ca2+ channel (opens)</text>
<circle cx="342" cy="150" r="10" fill="#7a5230" />
<text x="360" y="155" font-size="8">Insulin granule exocytosis</text>
</svg>

### Insulin Receptor Signaling and Actions

- Insulin binds a **receptor tyrosine kinase**, triggering autophosphorylation and recruitment of insulin receptor substrate (IRS) proteins, activating the PI3K-Akt signaling pathway.
- In skeletal muscle and adipose tissue, this pathway promotes translocation of **GLUT4** transporters to the plasma membrane, increasing cellular glucose uptake — this insulin-dependent GLUT4 translocation is the primary mechanism underlying insulin's glucose-lowering effect in these tissues, in contrast to constitutively expressed, insulin-independent transporters (e.g., GLUT2 in the liver and pancreatic beta cells, GLUT1/GLUT3 in the brain).
- **Metabolic actions**: promotes glycogen synthesis (liver, muscle), inhibits hepatic gluconeogenesis and glycogenolysis, promotes lipogenesis and inhibits lipolysis in adipose tissue, and promotes cellular amino acid uptake and protein synthesis — collectively an anabolic hormonal profile.

### Glucagon: Regulation and Action

- Secreted by alpha cells predominantly in response to **hypoglycemia**, and also stimulated by certain amino acids (e.g., following a high-protein meal, preventing the hypoglycemia that might otherwise result from insulin co-secretion without accompanying carbohydrate intake) and by sympathetic nervous system activation.
- Acts via a Gs-coupled GPCR on hepatocytes, increasing cAMP and activating protein kinase A, which promotes **glycogenolysis** (breakdown of stored liver glycogen) and **gluconeogenesis** (synthesis of new glucose from amino acid and glycerol precursors), raising blood glucose.
- **Key Points**: Glucagon's principal physiological target is the liver; skeletal muscle, despite storing substantial glycogen, lacks significant glucagon receptor expression and does not respond directly to glucagon for glycogenolysis, relying instead on local signals (e.g., epinephrine, AMP) during exercise-related glycogen mobilization.

```mermaid
flowchart LR
    A[Hypoglycemia] --> B[Alpha cell: glucagon secretion]
    B --> C[Hepatocyte Gs-GPCR activation]
    C --> D[Increased cAMP, PKA activation]
    D --> E[Glycogenolysis]
    D --> F[Gluconeogenesis]
    E --> G[Increased blood glucose]
    F --> G
```

### Insulin-Glucagon Antagonism and Glucose Homeostasis

$$\text{Blood glucose} = f(\text{Insulin secretion} \downarrow, \text{Glucagon secretion} \uparrow) \text{ or vice versa}$$

- Insulin and glucagon secretion are reciprocally regulated by blood glucose concentration: hyperglycemia stimulates insulin and suppresses glucagon; hypoglycemia suppresses insulin and stimulates glucagon — this reciprocal regulation, combined with each hormone's opposing hepatic metabolic effects, maintains blood glucose within a relatively narrow physiological range despite intermittent, variable dietary carbohydrate intake.
- **Incretin effect**: Oral glucose ingestion produces a substantially greater insulin secretory response than an equivalent intravenous glucose infusion, attributable to **incretin hormones** (notably GLP-1 and GIP) secreted by intestinal enteroendocrine cells in response to nutrient presence in the gut, which potentiate glucose-stimulated insulin secretion — a physiological principle with direct pharmacological relevance (e.g., GLP-1 receptor agonists used in type 2 diabetes and obesity management).

### Clinical Correlations

- **Type 1 diabetes mellitus**: Autoimmune destruction of pancreatic beta cells leads to absolute insulin deficiency, requiring exogenous insulin replacement; C-peptide levels are characteristically low or absent, reflecting minimal endogenous insulin production.
- **Type 2 diabetes mellitus**: Characterized primarily by peripheral insulin resistance (impaired GLUT4 translocation response despite adequate or even elevated circulating insulin) combined with progressive relative beta-cell secretory dysfunction over the disease course; C-peptide levels may be normal, elevated, or eventually reduced depending on disease stage.
- **Glucagonoma**: A rare alpha-cell tumor causing glucagon excess, producing hyperglycemia and a characteristic skin finding (necrolytic migratory erythema), among other systemic effects.
- **Insulinoma**: A beta-cell tumor causing inappropriate insulin hypersecretion, producing episodic hypoglycemia with characteristically elevated insulin and C-peptide levels despite low blood glucose, an important diagnostic distinction from exogenous insulin administration (factitious hypoglycemia), where C-peptide is characteristically suppressed.

**Related Topics**

- Hormone classes and receptor tyrosine kinase signaling mechanisms
- GLUT transporter isoforms and tissue-specific glucose uptake regulation
- Incretin physiology and GLP-1-based diabetes pharmacotherapy
- Diabetes mellitus pathophysiology: type 1 versus type 2 mechanisms
- Whole-body fuel metabolism integration: fasting versus fed state regulation
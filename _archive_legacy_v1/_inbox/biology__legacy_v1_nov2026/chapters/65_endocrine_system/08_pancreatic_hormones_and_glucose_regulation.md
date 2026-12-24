## Pancreatic Hormones and Glucose Regulation


### Overview

The endocrine pancreas consists of the **islets of Langerhans**, clusters of hormone-secreting cells embedded in the exocrine pancreas. Islets make up only about 1-2% of pancreatic mass, yet they are the principal regulators of fuel metabolism. The two major hormones, **insulin** (the anabolic, glucose-lowering hormone) and **glucagon** (the catabolic, glucose-raising hormone), act in opposition to hold fasting plasma glucose in a narrow range (roughly 70-100 mg/dL, or 3.9-5.6 mmol/L). Additional islet hormones (somatostatin, pancreatic polypeptide, amylin, ghrelin) fine-tune secretion and nutrient handling. Their actions are integrated with gut hormones (incretins), counter-regulatory hormones (epinephrine, cortisol, growth hormone), and the autonomic nervous system.

**Key Points**

- Insulin is secreted by β cells in response to rising glucose and other nutrients, and it promotes storage of glucose, fat, and protein.
- Glucagon is secreted by α cells in response to falling glucose and promotes hepatic glucose production.
- Glucose-stimulated insulin secretion depends on glucose metabolism, ATP generation, closure of K_ATP channels, and Ca²⁺ entry.
- Insulin acts through a receptor tyrosine kinase and the PI3K-Akt pathway; GLUT4 translocation drives glucose uptake in muscle and adipose tissue.
- Diabetes mellitus results from insulin deficiency (type 1) or insulin resistance with relative β-cell failure (type 2).
- Hypoglycemia is defended by a hierarchy of responses: decreased insulin, increased glucagon, then epinephrine, cortisol, and growth hormone.

### Islet Anatomy and Cell Types

| Cell type | Approx. fraction of islet cells (human) | Hormone | Principal action |
| --- | --- | --- | --- |
| β (beta) | ~50-60% | Insulin, C-peptide, amylin (IAPP) | Lowers blood glucose; anabolic |
| α (alpha) | ~30-40% | Glucagon | Raises blood glucose; catabolic |
| δ (delta) | ~5-10% | Somatostatin | Paracrine inhibition of insulin and glucagon |
| PP (F) cells | ~1-5% | Pancreatic polypeptide | Modulates exocrine secretion and appetite |
| ε (epsilon) | <1% | Ghrelin | Appetite signaling; may inhibit insulin secretion |

Proportions vary by species, islet location, and individual. Human islets have a more intermixed arrangement of cell types than rodent islets, which have a β-cell core and a peripheral rim of α and δ cells.

Islets receive a rich blood supply (roughly 10-15% of pancreatic blood flow). Venous drainage runs to the **portal vein**, so the liver is exposed to insulin and glucagon concentrations 2-3 times higher than those in peripheral blood, and the liver removes about 50% of secreted insulin on first pass. Islets are innervated by sympathetic, parasympathetic (vagal), and sensory fibers.

### Insulin

#### Biosynthesis and Processing

1. The gene (INS, chromosome 11) is transcribed to mRNA and translated as **preproinsulin**.
2. The signal peptide is removed in the rough endoplasmic reticulum, yielding **proinsulin** (A chain, C-peptide, and B chain; disulfide bonds fold the molecule).
3. Proinsulin is packaged in the Golgi into immature secretory granules, where prohormone convertases (PC1/3 and PC2) and carboxypeptidase E excise the **C-peptide**.
4. Mature insulin (51 amino acids, A chain of 21 and B chain of 30 residues linked by two disulfide bonds) is stored as zinc-containing hexamers in granules, together with equimolar C-peptide and amylin.

C-peptide is secreted in equimolar amounts with insulin but is cleared more slowly by the kidney and has a longer half-life, so it serves as a clinical marker of endogenous insulin production (useful when a person is receiving exogenous insulin). Insulin half-life in plasma is about 4-6 minutes. It is cleared mainly by the liver and kidney (insulin-degrading enzyme, IDE).

#### Glucose-Stimulated Insulin Secretion

```mermaid
flowchart TD
    A["Plasma glucose rises"] --> B["GLUT1/GLUT3 (human) or GLUT2 (rodent) uptake into β cell"]
    B --> C["Glucokinase phosphorylates glucose (glucose sensor)"]
    C --> D["Glycolysis and mitochondrial oxidation"]
    D --> E["ATP/ADP ratio increases"]
    E --> F["K-ATP channels close"]
    F --> G["Membrane depolarization"]
    G --> H["Voltage-gated Ca2+ channels open"]
    H --> I["Cytosolic Ca2+ rises"]
    I --> J["Insulin granule exocytosis"]
```

- **Glucokinase** (hexokinase IV) has a high K_m (~5-8 mM) and is not inhibited by its product, so flux through it tracks glucose concentration across the physiological range. It functions as the β cell's **glucose sensor**.
- The **K_ATP channel** consists of Kir6.2 (pore) and SUR1 (regulatory sulfonylurea receptor) subunits. Sulfonylureas close the channel pharmacologically. Activating mutations cause neonatal diabetes, and inactivating mutations cause congenital hyperinsulinism.
- Secretion is **biphasic**: a rapid first phase (minutes) from the readily releasable pool of docked granules, followed by a sustained second phase from granule mobilization and new synthesis. Loss of first-phase secretion is an early abnormality in type 2 diabetes.
- Secretion is **pulsatile**, with oscillations roughly every 5-10 minutes (rapid pulses) superimposed on slower ultradian oscillations.

#### Modulators of Insulin Secretion

| Stimulators | Inhibitors |
| --- | --- |
| Glucose (primary), amino acids (arginine, leucine) | Low glucose |
| Incretins (GLP-1, GIP) | Epinephrine and norepinephrine (α₂ receptors) |
| Vagal (parasympathetic) stimulation via acetylcholine (muscarinic M3) | Somatostatin |
| Fatty acids (acutely, via GPR40/FFAR1) | Sympathetic stimulation |
| Glucagon (paracrine) | Amylin (modest, on glucagon and gastric emptying more than insulin) |
| Sulfonylureas, meglitinides | Diazoxide (opens K_ATP channels) |

The **incretin effect** is the greater insulin response to oral glucose than to an intravenous glucose load producing equal plasma glucose. It accounts for up to ~50-70% of the postprandial insulin response and is mediated by **GLP-1** (from intestinal L cells) and **GIP** (from K cells). Both act on Gs-coupled receptors on β cells to raise cAMP, amplifying glucose-dependent secretion. Both are rapidly degraded by **dipeptidyl peptidase-4 (DPP-4)**.

#### Insulin Receptor Signaling

The insulin receptor is a heterotetramer (two extracellular α subunits that bind insulin and two transmembrane β subunits with intrinsic tyrosine kinase activity).

1. Insulin binding triggers autophosphorylation of the β subunits.
2. The receptor phosphorylates **insulin receptor substrates (IRS-1, IRS-2)**.
3. IRS proteins recruit and activate **phosphoinositide 3-kinase (PI3K)**, generating PIP₃, which activates **PDK1** and **Akt (protein kinase B)**.
4. Akt mediates most **metabolic** effects: GLUT4 translocation, glycogen synthase activation (through inhibition of GSK-3), and suppression of gluconeogenic genes (through phosphorylation of FoxO1).
5. A parallel **Ras-MAPK** branch (via Shc and Grb2) mediates mitogenic and growth effects.
6. Termination involves phosphatases (PTP1B, PTEN) and serine phosphorylation of IRS proteins, which contributes to insulin resistance.

```mermaid
flowchart LR
    INS["Insulin"] --> IR["Insulin receptor (tyrosine kinase)"]
    IR --> IRS["IRS-1 / IRS-2"]
    IRS --> PI3K["PI3K → PIP3"]
    PI3K --> AKT["PDK1 → Akt"]
    AKT --> GLUT4["GLUT4 translocation (muscle, fat)"]
    AKT --> GS["GSK-3 inhibited → glycogen synthesis up"]
    AKT --> FOXO["FoxO1 inhibited → gluconeogenesis down"]
    AKT --> MTOR["mTORC1 → protein synthesis"]
    IR --> SHC["Shc / Grb2 / Ras"]
    SHC --> MAPK["MAPK → growth and mitogenic effects"]
```

#### Metabolic Actions of Insulin

| Tissue | Carbohydrate | Lipid | Protein |
| --- | --- | --- | --- |
| **Liver** | ↑ Glycogen synthesis; ↓ glycogenolysis; ↓ gluconeogenesis; ↑ glycolysis | ↑ De novo lipogenesis (SREBP-1c); ↑ VLDL synthesis; ↓ ketogenesis | ↑ Protein synthesis |
| **Skeletal muscle** | ↑ GLUT4-mediated glucose uptake; ↑ glycogen synthesis | ↑ Fatty acid uptake from lipoprotein (LPL) | ↑ Amino acid uptake and protein synthesis; ↓ proteolysis |
| **Adipose tissue** | ↑ GLUT4-mediated glucose uptake | ↑ Lipoprotein lipase activity; ↑ triglyceride synthesis; **↓ hormone-sensitive lipase (↓ lipolysis)** | ↑ Protein synthesis |
| **Other** | Brain, red cells, and renal medulla take up glucose insulin-independently | Promotes cell growth; shifts K⁺ into cells (Na⁺/K⁺-ATPase stimulation) | Vascular effects (NO release) |

**Net effect:** insulin lowers blood glucose, free fatty acids, ketones, and amino acids, and promotes storage as glycogen, triglyceride, and protein. Insulin also drives potassium into cells, which is the basis for insulin-based treatment of hyperkalemia.

#### Glucose Transporters

| Transporter | Principal tissues | Insulin dependent? | Notes |
| --- | --- | --- | --- |
| GLUT1 | Red cells, brain endothelium, many tissues | No | Basal uptake |
| GLUT2 | Liver, β cells (rodent), kidney, intestine (basolateral) | No | Low affinity, high capacity |
| GLUT3 | Neurons | No | High affinity |
| GLUT4 | Skeletal muscle, heart, adipose | **Yes** | Stored in vesicles; translocates to the membrane with insulin or exercise |
| GLUT5 | Intestine, sperm | No | Fructose transport |
| SGLT1 / SGLT2 | Intestine / proximal tubule | No | Sodium-coupled glucose uptake and renal reabsorption |

Muscle contraction (via AMPK and Ca²⁺ signaling) also stimulates GLUT4 translocation independently of insulin, which explains the glucose-lowering effect of exercise.

### Glucagon

#### Synthesis and Secretion

Glucagon is a 29-amino-acid peptide derived from **proglucagon** by prohormone convertase 2 (PC2) in pancreatic α cells. In intestinal L cells, the same precursor is cleaved by PC1/3 to produce GLP-1, GLP-2, and oxyntomodulin. Plasma half-life is about 5-6 minutes.

| Stimulators | Inhibitors |
| --- | --- |
| Hypoglycemia (a direct α-cell effect, plus loss of paracrine suppression by insulin and zinc) | Hyperglycemia |
| Amino acids (especially arginine and alanine; protein meals) | Insulin (paracrine) |
| Sympathetic activation and epinephrine | Somatostatin |
| Cortisol | GLP-1 |
| Prolonged exercise | Free fatty acids and ketones (modest) |
| Cholecystokinin (CCK) |  |

A protein-rich meal stimulates both insulin and glucagon, which prevents hypoglycemia that unopposed insulin could cause.

#### Receptor and Actions

Glucagon binds the **glucagon receptor** (a Gs-coupled receptor, mainly on hepatocytes), raising cAMP and activating **protein kinase A (PKA)**.

- **Glycogenolysis:** PKA activates phosphorylase kinase, which activates glycogen phosphorylase; glycogen synthase is inhibited.
- **Gluconeogenesis:** increased expression of PEPCK and glucose-6-phosphatase (via CREB and PGC-1α); decreased fructose-2,6-bisphosphate (reducing glycolysis).
- **Ketogenesis:** activation of fatty acid oxidation (reduced malonyl-CoA) supports ketone body production.
- **Amino acid uptake and ureagenesis** in the liver.
- Modest lipolytic effects in adipose tissue.

The liver is the principal target. Muscle lacks glucagon receptors and lacks glucose-6-phosphatase, so muscle glycogen cannot directly release free glucose. The **insulin-to-glucagon ratio** is the key determinant of the hepatic fuel state: a high ratio favors storage (fed state), and a low ratio favors mobilization (fasting).

### Other Islet and Gut Hormones

| Hormone | Source | Main actions |
| --- | --- | --- |
| **Somatostatin** | δ cells (and hypothalamus, gut) | Inhibits insulin and glucagon release (paracrine); inhibits GI secretion and motility |
| **Amylin (IAPP)** | β cells (co-secreted with insulin) | Slows gastric emptying, suppresses postprandial glucagon, promotes satiety; deposits as amyloid in type 2 diabetic islets |
| **Pancreatic polypeptide** | PP cells | Inhibits pancreatic exocrine secretion and gallbladder contraction; satiety effects |
| **GLP-1** | Intestinal L cells | Glucose-dependent insulin secretion, glucagon suppression, slowed gastric emptying, satiety |
| **GIP** | Intestinal K cells | Glucose-dependent insulin secretion; promotes fat storage |
| **Ghrelin** | Stomach (and ε cells) | Orexigenic; may inhibit insulin secretion |

### Counter-Regulatory Hormones

| Hormone | Source | Onset | Effects on glucose |
| --- | --- | --- | --- |
| Glucagon | α cells | Minutes | ↑ Hepatic glucose output (first-line defense) |
| Epinephrine | Adrenal medulla | Minutes | ↑ Glycogenolysis and gluconeogenesis; ↓ insulin; ↑ lipolysis; ↓ glucose uptake in muscle |
| Cortisol | Adrenal cortex | Hours | ↑ Gluconeogenesis; ↓ peripheral glucose uptake; permissive effects |
| Growth hormone | Anterior pituitary | Hours | ↓ Peripheral glucose use; ↑ lipolysis (insulin antagonism) |

**Hierarchy of defense against hypoglycemia (approximate glucose thresholds in non-diabetic individuals; values vary):**

1. Insulin secretion falls (~80-85 mg/dL).
2. Glucagon and epinephrine rise (~65-70 mg/dL).
3. Cortisol and growth hormone rise (~65-70 mg/dL).
4. Autonomic symptoms such as tremor, palpitations, and sweating appear (~55-60 mg/dL).
5. Neuroglycopenic symptoms (confusion, seizures, coma) appear at lower values (~<50 mg/dL).

In long-standing type 1 diabetes, the glucagon response to hypoglycemia is lost early and the epinephrine response may diminish, causing **hypoglycemia-associated autonomic failure** and hypoglycemia unawareness.

### Integrated Glucose Homeostasis

#### Fed State (Postprandial)

- Rising glucose and incretins increase insulin and decrease glucagon.
- The liver switches from net glucose output to net uptake and storage (glycogen and lipogenesis). Roughly one-third or more of an oral glucose load is taken up by the splanchnic bed.
- Skeletal muscle takes up most of the remaining insulin-stimulated glucose (about 70-80% of peripheral uptake).
- Adipose tissue stores triglyceride, and lipolysis is suppressed.

#### Post-Absorptive and Fasting States

| Time since meal | Principal glucose source | Notes |
| --- | --- | --- |
| 0-4 h | Meal-derived glucose | Insulin high |
| 4-16 h | **Glycogenolysis** (liver glycogen ~80-100 g) | Insulin falls, glucagon rises |
| 16-48 h | **Gluconeogenesis** (lactate, glycerol, alanine, glutamine) increasingly dominates | Hepatic glycogen depleted |
| Prolonged fasting (days) | Gluconeogenesis plus **ketone bodies** replace much of the brain's glucose requirement | Muscle protein sparing improves; renal gluconeogenesis contributes |

The brain consumes roughly 120 g of glucose per day (about 20% of resting energy) and depends on a steady supply because it stores little glycogen. After prolonged fasting, ketones (β-hydroxybutyrate and acetoacetate) cover a substantial fraction of cerebral energy needs.

#### Hepatic Glucose Balance

$$\text{Plasma glucose} \approx \text{Hepatic glucose output (HGO)} + \text{Intestinal absorption} - \text{Tissue uptake} - \text{Renal loss}$$

In the fasting state, HGO of about 2 mg/kg/min (roughly 10 µmol/kg/min) balances obligatory glucose utilization, primarily by the brain. Renal glucose loss is normally negligible because SGLT2 and SGLT1 reabsorb nearly all filtered glucose. Glucosuria appears when plasma glucose exceeds the renal threshold of about 180 mg/dL (it varies between individuals).

### Quantitative Tools

**Homeostatic Model Assessment of Insulin Resistance (HOMA-IR):**

$$\text{HOMA-IR} = \frac{G_0 \,(\text{mmol/L}) \times I_0 \,(\mu\text{U/mL})}{22.5}$$

where $G_0$ is fasting glucose and $I_0$ is fasting insulin. With glucose in mg/dL, the denominator is 405. Higher values indicate greater insulin resistance, although cut-offs are population- and assay-dependent.

**HOMA-β (β-cell function estimate):**

$$\text{HOMA-}\beta = \frac{20 \times I_0 \,(\mu\text{U/mL})}{G_0 \,(\text{mmol/L}) - 3.5}$$

**Estimated average glucose from HbA1c** (ADAG relationship):

$$\text{eAG (mg/dL)} = 28.7 \times \text{HbA1c (\%)} - 46.7$$

HbA1c reflects glycation of hemoglobin and integrates average glucose over roughly the preceding 2-3 months. It is unreliable in conditions altering red cell lifespan (hemolysis, anemia, hemoglobinopathies, recent transfusion).

**Example**

A short Python sketch computing HOMA-IR, HOMA-β, and eAG (illustrative arithmetic, not clinical advice):

```python
def homa_ir(glucose_mg_dl, insulin_uU_ml):
    """HOMA-IR using glucose in mg/dL."""
    return (glucose_mg_dl * insulin_uU_ml) / 405.0

def homa_beta(glucose_mg_dl, insulin_uU_ml):
    """HOMA-beta (%) with glucose converted to mmol/L."""
    g_mmol = glucose_mg_dl / 18.0
    return (20.0 * insulin_uU_ml) / (g_mmol - 3.5)

def eag_from_a1c(a1c_percent):
    """Estimated average glucose (mg/dL) from HbA1c (%)."""
    return 28.7 * a1c_percent - 46.7

g, i, a1c = 100.0, 12.0, 6.5
print(f"HOMA-IR  : {homa_ir(g, i):.2f}")
print(f"HOMA-beta: {homa_beta(g, i):.1f} %")
print(f"eAG at A1c {a1c}%: {eag_from_a1c(a1c):.0f} mg/dL")
```

**Output**



```
HOMA-IR  : 2.96
HOMA-beta: 120.0 %
eAG at A1c 6.5%: 140 mg/dL
```

Rounding may vary slightly between platforms, and reference ranges depend on assay and population.

### Clinical Disorders

#### Diabetes Mellitus

| Feature | Type 1 | Type 2 |
| --- | --- | --- |
| Mechanism | Autoimmune destruction of β cells; absolute insulin deficiency | Insulin resistance plus progressive β-cell dysfunction |
| Typical onset | Childhood to young adulthood (can occur at any age) | Usually adulthood, increasingly earlier |
| Autoantibodies | Often present (GAD65, IA-2, ZnT8, insulin) | Absent |
| C-peptide | Low or absent | Normal or high early, may fall later |
| Ketoacidosis | Prone | Less common (can occur) |
| Body habitus | Often lean | Often overweight or obese (not always) |
| Genetic factors | HLA-DR3/DR4 | Polygenic; strong familial component |

**Other categories:** gestational diabetes; monogenic forms (MODY, caused by mutations in genes such as GCK, HNF1A, HNF4A; neonatal diabetes through KCNJ11/ABCC8); pancreatic disease (pancreatitis, cystic fibrosis, hemochromatosis, pancreatectomy); drug- or hormone-induced diabetes (glucocorticoids, acromegaly, Cushing syndrome).

**Diagnostic criteria (American Diabetes Association; thresholds may be updated by guideline revisions):**

| Test | Normal | Prediabetes | Diabetes |
| --- | --- | --- | --- |
| Fasting plasma glucose | <100 mg/dL (<5.6 mmol/L) | 100-125 mg/dL | ≥126 mg/dL (≥7.0 mmol/L) |
| 2-h glucose in 75 g OGTT | <140 mg/dL | 140-199 mg/dL | ≥200 mg/dL (≥11.1 mmol/L) |
| HbA1c | <5.7% | 5.7-6.4% | ≥6.5% |
| Random glucose with classic symptoms | - | - | ≥200 mg/dL |

In the absence of unequivocal hyperglycemia, a diagnosis generally requires confirmation by repeat testing.

**Pathophysiology of insulin resistance in type 2 diabetes**

- Excess visceral and ectopic fat releasing free fatty acids, which impair insulin signaling (diacylglycerol activation of PKC isoforms and serine phosphorylation of IRS-1).
- Chronic low-grade inflammation (TNF-α, IL-6) and altered adipokines (reduced adiponectin, raised leptin and resistin).
- Hepatic fat accumulation with increased gluconeogenesis, and impaired hepatic suppression of glucose output.
- Mitochondrial dysfunction, endoplasmic reticulum stress, and oxidative stress.
- Progressive β-cell failure from glucotoxicity, lipotoxicity, amyloid deposition, and reduced β-cell mass. Compensatory hyperinsulinemia eventually fails.
- Impaired incretin effect and relative hyperglucagonemia.

#### Acute Complications

| Condition | Key features |
| --- | --- |
| **Diabetic ketoacidosis (DKA)** | Insulin deficiency plus elevated counter-regulatory hormones leads to hyperglycemia, ketonemia, high anion gap metabolic acidosis, osmotic diuresis with dehydration, and potassium depletion (total body) despite possibly normal or high serum K⁺ initially |
| **Hyperosmolar hyperglycemic state (HHS)** | Very high glucose (often >600 mg/dL), marked hyperosmolality and dehydration, minimal ketosis; typical in older adults with type 2 diabetes |
| **Hypoglycemia** | Neuroglycopenic and autonomic symptoms; most often from insulin or sulfonylurea therapy; Whipple triad (symptoms, low measured glucose, relief with glucose) is the classical diagnostic framework |

#### Chronic Complications

- **Microvascular:** retinopathy, nephropathy (diabetic kidney disease), neuropathy. Mechanisms include advanced glycation end-products (AGEs), polyol pathway flux, protein kinase C activation, and oxidative stress.
- **Macrovascular:** coronary artery disease, stroke, peripheral artery disease.
- Other: diabetic foot ulcers, infection susceptibility, gastroparesis, erectile dysfunction.

#### Hypoglycemic Disorders

- **Insulinoma:** β-cell tumor causing fasting hypoglycemia with inappropriately high insulin, C-peptide, and proinsulin.
- **Factitious or exogenous insulin:** high insulin with **low** C-peptide.
- **Sulfonylurea ingestion:** high insulin and C-peptide, with detectable drug in plasma or urine.
- **Congenital hyperinsulinism:** commonly from K_ATP channel mutations.
- **Post-bariatric hypoglycemia** and reactive hypoglycemia.
- **Glucagonoma:** rare α-cell tumor associated with necrolytic migratory erythema, diabetes, weight loss, and anemia.

### Pharmacological Principles (Conceptual)

These are educational summaries and not clinical instructions.

| Class | Mechanism | Notable considerations |
| --- | --- | --- |
| Insulin and analogs (rapid, short, intermediate, long-acting) | Replace or supplement insulin | Hypoglycemia, weight gain |
| Metformin | Reduces hepatic gluconeogenesis; activates AMPK (mechanism incompletely settled); improves insulin sensitivity | Gastrointestinal effects; lactic acidosis risk in severe renal impairment |
| Sulfonylureas and meglitinides | Close K_ATP channels, increasing insulin secretion | Hypoglycemia, weight gain |
| Thiazolidinediones (PPAR-γ agonists) | Improve insulin sensitivity in adipose tissue | Fluid retention, weight gain, fracture risk |
| GLP-1 receptor agonists | Incretin mimetics: ↑ glucose-dependent insulin, ↓ glucagon, slow gastric emptying, satiety | Nausea; weight loss; cardiovascular and renal benefits shown in trials |
| DPP-4 inhibitors | Prolong endogenous incretin activity | Modest glycemic effect |
| SGLT2 inhibitors | Block renal glucose reabsorption, causing glucosuria | Genital infections, volume depletion, euglycemic ketoacidosis; cardiorenal benefits |
| α-Glucosidase inhibitors | Slow intestinal carbohydrate digestion | Flatulence |
| Amylin analog (pramlintide) | Mimics amylin | Used with mealtime insulin |
| Glucagon and glucagon analogs | Rescue treatment for severe hypoglycemia | Nausea; less effective with depleted glycogen |
| Dual or multi-agonists (for example, GIP/GLP-1 combinations) | Enhanced incretin receptor activation | [Unverified: newer agents; consult current labeling and guidelines] |

### Overview Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Glucose Regulation by Insulin and Glucagon (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Glucose Regulation by Insulin and Glucagon (svg_diagram)</text>
<rect x="290" y="190" width="200" height="80" rx="8" fill="#fff4e0" stroke="#b36b00" stroke-width="2" />
<text x="390" y="222" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Blood glucose</text>
<text x="390" y="244" text-anchor="middle" font-size="12" fill="#222222">Fasting ~70-100 mg/dL</text>
<rect x="40" y="60" width="210" height="80" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="145" y="92" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Beta cells</text>
<text x="145" y="114" text-anchor="middle" font-size="12" fill="#222222">Secrete insulin when glucose is high</text>
<rect x="530" y="60" width="210" height="80" rx="8" fill="#fde8e8" stroke="#b71c1c" stroke-width="2" />
<text x="635" y="92" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Alpha cells</text>
<text x="635" y="114" text-anchor="middle" font-size="12" fill="#222222">Secrete glucagon when glucose is low</text>
<rect x="40" y="340" width="210" height="90" rx="8" fill="#e8f0fe" stroke="#335599" stroke-width="2" />
<text x="145" y="368" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Muscle, fat, liver</text>
<text x="145" y="390" text-anchor="middle" font-size="12" fill="#222222">Glucose uptake, glycogen</text>
<text x="145" y="408" text-anchor="middle" font-size="12" fill="#222222">and lipid storage</text>
<rect x="530" y="340" width="210" height="90" rx="8" fill="#f3e8fd" stroke="#6a1b9a" stroke-width="2" />
<text x="635" y="368" text-anchor="middle" font-size="14" font-weight="bold" fill="#222222">Liver</text>
<text x="635" y="390" text-anchor="middle" font-size="12" fill="#222222">Glycogenolysis and</text>
<text x="635" y="408" text-anchor="middle" font-size="12" fill="#222222">gluconeogenesis</text>
<line x1="330" y1="190" x2="200" y2="142" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<text x="215" y="182" font-size="11" fill="#222222">high glucose stimulates</text>
<line x1="450" y1="190" x2="580" y2="142" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<text x="520" y="182" font-size="11" fill="#222222">low glucose stimulates</text>
<line x1="100" y1="142" x2="100" y2="338" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<text x="108" y="240" font-size="12" fill="#222222">insulin</text>
<line x1="680" y1="142" x2="680" y2="338" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<text x="688" y="240" font-size="12" fill="#222222">glucagon</text>
<line x1="252" y1="380" x2="338" y2="272" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<text x="195" y="330" font-size="11" fill="#222222">lowers glucose</text>
<line x1="528" y1="380" x2="442" y2="272" stroke="#333333" stroke-width="2" marker-end="url(#arrG)" />
<text x="500" y="330" font-size="11" fill="#222222">raises glucose</text>

<text x="390" y="455" text-anchor="middle" font-size="12" fill="`#222222`">Negative feedback: glucose changes reverse the stimulus that triggered each hormone</text>

</svg>

### Common Misconceptions and Pitfalls

- Insulin is not simply "the sugar hormone": it governs lipid and protein metabolism, potassium distribution, and cell growth.
- Glucagon is not merely an emergency hormone. It is continuously active in setting basal hepatic glucose output, and the insulin-to-glucagon ratio matters more than either hormone alone.
- The brain, red blood cells, and renal medulla do not require insulin for glucose uptake, but the brain is still dependent on adequate blood glucose.
- Type 2 diabetes is not only insulin resistance: β-cell dysfunction is necessary for the development of overt hyperglycemia.
- Type 1 diabetes can occur in adults, and type 2 diabetes can occur in lean people.
- C-peptide, not insulin, is the preferred marker of endogenous insulin secretion in a patient receiving exogenous insulin.
- Serum potassium may appear normal or high in DKA despite substantial total-body potassium depletion.
- HbA1c may be misleading in conditions altering red cell turnover, so alternative measures (fructosamine, continuous glucose monitoring) may be needed.
- Glucose-lowering drugs that act in a glucose-dependent manner (for example, incretin-based agents) carry less intrinsic hypoglycemia risk than insulin or sulfonylureas, but risk increases in combination therapy.

**Conclusion**

Pancreatic hormones and glucose regulation form a tightly coordinated feedback system. Insulin and glucagon, released in response to the same nutrient and hormonal cues but with opposing actions, adjust hepatic glucose output and peripheral glucose disposal so that plasma glucose is maintained in a narrow range across feeding, fasting, exercise, and stress. Incretins, somatostatin, amylin, and counter-regulatory hormones refine this balance. Failure at any node (autoimmune β-cell loss, insulin resistance with β-cell exhaustion, impaired counter-regulation, or defects in transporters and signaling) produces the syndromes of diabetes and hypoglycemia, and these nodes are the targets of modern therapy.

**Related Topics**

- Insulin receptor signaling and cellular glucose transport
- Incretin biology and GLP-1-based therapeutics
- Intermediary metabolism: glycolysis, gluconeogenesis, and glycogen metabolism
- Ketone body metabolism and diabetic ketoacidosis
- Metabolic syndrome, obesity, and adipose tissue endocrinology
- β-cell development, regeneration, and islet transplantation
- Monogenic diabetes (MODY and neonatal diabetes)
- Diabetic complications and microvascular pathology
- Continuous glucose monitoring and closed-loop insulin delivery
- Stress response and counter-regulatory hormones
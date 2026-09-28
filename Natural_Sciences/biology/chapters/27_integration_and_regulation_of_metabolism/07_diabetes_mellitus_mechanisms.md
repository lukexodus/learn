## Diabetes Mellitus Mechanisms


### Overview

Diabetes mellitus (DM) is a heterogeneous group of metabolic disorders defined by chronic hyperglycemia resulting from defects in insulin secretion, insulin action, or both. The mechanisms differ by type, but all converge on a failure of the integrated control of glucose production, glucose disposal, and lipid and protein metabolism that this chapter describes.

**Key Points**

- Glucose homeostasis depends on a balance between **insulin** (anabolic, glucose-lowering) and **counter-regulatory hormones** (glucagon, epinephrine, cortisol, growth hormone), acting on liver, skeletal muscle, adipose tissue, and the brain.
- Type 1 DM (T1DM) is primarily **autoimmune β-cell destruction** leading to absolute insulin deficiency.
- Type 2 DM (T2DM) is **insulin resistance plus progressive β-cell dysfunction**, on a background of genetic susceptibility and obesity.
- Chronic hyperglycemia damages tissues through a small set of shared molecular mechanisms (polyol flux, advanced glycation end-products, PKC activation, hexosamine flux, oxidative stress).

---

### Classification

| Category | Mechanistic basis | Examples |
| --- | --- | --- |
| Type 1 DM | Autoimmune β-cell destruction; absolute insulin deficiency | Classic T1DM, latent autoimmune diabetes in adults (LADA) |
| Type 2 DM | Insulin resistance with relative insulin deficiency; progressive β-cell failure | Most common form (roughly 90 to 95% of cases) |
| Gestational DM | Glucose intolerance first recognized in pregnancy; placental hormones (hPL, progesterone, cortisol) increase insulin resistance | Resolves after delivery in most cases; raises later T2DM risk |
| Monogenic DM | Single-gene defects of β-cell function or insulin action | MODY (HNF1A, HNF4A, GCK, HNF1B), neonatal diabetes (KCNJ11, ABCC8, INS) |
| Secondary DM | Pancreatic disease or other endocrine or drug causes | Pancreatitis, cystic fibrosis, hemochromatosis, Cushing syndrome, acromegaly, glucocorticoids |

---

### Diagnostic Criteria

Commonly used criteria (for example, ADA and WHO frameworks; verify current guideline thresholds):

| Test | Diabetes | Prediabetes (ADA) |
| --- | --- | --- |
| Fasting plasma glucose | ≥ 126 mg/dL (7.0 mmol/L) | 100 to 125 mg/dL |
| 2-h plasma glucose (75 g OGTT) | ≥ 200 mg/dL (11.1 mmol/L) | 140 to 199 mg/dL |
| HbA1c | ≥ 6.5% (48 mmol/mol) | 5.7 to 6.4% |
| Random glucose with classic symptoms | ≥ 200 mg/dL | Not applicable |

HbA1c reflects glycation of hemoglobin over the roughly 120-day erythrocyte lifespan and is unreliable when red-cell turnover is altered (hemolysis, iron deficiency, hemoglobinopathies, recent transfusion).

---

### Normal Glucose Homeostasis

#### Fed and Fasted States

| State | Dominant hormone | Hepatic response | Muscle and adipose response |
| --- | --- | --- | --- |
| Fed (postprandial) | Insulin high, glucagon low | Glycogen synthesis, glycolysis, de novo lipogenesis; suppressed gluconeogenesis | GLUT4-mediated glucose uptake, glycogen synthesis (muscle), triglyceride storage (adipose), lipolysis inhibited |
| Fasted | Glucagon high, insulin low | Glycogenolysis then gluconeogenesis; ketogenesis in prolonged fasting | Lipolysis raises free fatty acids (FFAs); muscle shifts toward fat oxidation |

#### Insulin Biosynthesis and Secretion

**Biosynthesis**

1. Preproinsulin is translated at the rough ER; the signal peptide is cleaved to give **proinsulin**.
2. Proinsulin folds (three disulfide bonds), moves through the Golgi, and is packaged in secretory granules.
3. **PC1/3 and PC2** (prohormone convertases) with carboxypeptidase E cleave proinsulin into **insulin** and **C-peptide**, stored in equimolar amounts (with zinc, as hexamers) in granules.

C-peptide is a useful clinical marker of endogenous insulin secretion, since it is co-secreted with insulin and is not extracted by the liver as extensively.

**Glucose-stimulated insulin secretion (GSIS) in the β-cell**

1. Glucose enters via **GLUT2** (rodents; GLUT1/GLUT3 predominate in human β-cells).
2. **Glucokinase (GCK)**, the β-cell "glucose sensor" with high K_m and no product inhibition, phosphorylates glucose. This is the rate-controlling step linking glucose concentration to secretion.
3. Glycolysis and mitochondrial oxidation raise the **ATP/ADP ratio**.
4. **K_ATP channels** (Kir6.2, encoded by *KCNJ11*, plus SUR1, encoded by *ABCC8*) close, depolarizing the membrane.
5. **Voltage-gated Ca²⁺ channels** open; Ca²⁺ influx triggers exocytosis of insulin granules.
6. **Amplifying pathways** (K_ATP-independent) involve anaplerosis, glutamate, and cAMP signaling.

```mermaid
flowchart TD
    A[Blood glucose rises] --> B[GLUT transporter uptake]
    B --> C[Glucokinase phosphorylation]
    C --> D[Glycolysis and mitochondrial metabolism]
    D --> E[Increased ATP/ADP ratio]
    E --> F[K-ATP channel closure]
    F --> G[Membrane depolarization]
    G --> H[Voltage-gated Ca2+ channel opening]
    H --> I[Ca2+ influx]
    I --> J[Insulin granule exocytosis]
    K[GLP-1 and GIP via cAMP/PKA/Epac2] --> J
    L[Sulfonylureas close K-ATP channels] --> F
```

**Biphasic secretion**: a rapid **first phase** (release of docked granules, over a few minutes) followed by a sustained **second phase** (mobilization of reserve granules). Loss of first-phase secretion is one of the earliest detectable β-cell defects in T2DM.

**Incretin effect**: oral glucose provokes a greater insulin response than intravenous glucose at matched glycemia, due to **GLP-1** (L-cells) and **GIP** (K-cells). In T2DM, the incretin effect is reduced, largely because β-cells respond poorly to GIP.

#### Insulin Signaling (Recap)

1. Insulin binds the α-subunits of the **insulin receptor** (a receptor tyrosine kinase); β-subunit autophosphorylation occurs.
2. **IRS-1/IRS-2** are phosphorylated on tyrosine residues.
3. **PI3K → PIP₃ → PDK1 → Akt** drives GLUT4 translocation (muscle, adipose), GSK3 inhibition (glycogen synthesis), FoxO1 exclusion (reduced gluconeogenic gene expression), and mTORC1 activation.
4. The parallel **Ras/MAPK** arm mediates mitogenic effects.

#### Counter-Regulation and Glucagon

- α-cells secrete **glucagon** in response to low glucose, amino acids, and sympathetic input; it acts through the Gs-coupled glucagon receptor on hepatocytes to raise cAMP → PKA, promoting glycogenolysis, gluconeogenesis, and ketogenesis.
- Insulin suppresses glucagon secretion via paracrine effects within the islet (insulin, zinc, GABA, and somatostatin from δ-cells).
- In T2DM, **hyperglucagonemia** and failure to suppress glucagon after meals contribute to excess hepatic glucose output.

---

### Type 1 Diabetes Mechanisms

#### Autoimmune β-Cell Destruction

T1DM is a T-cell-mediated autoimmune disease in genetically susceptible individuals after an environmental trigger.

**Genetic susceptibility**

| Locus | Contribution |
| --- | --- |
| **HLA class II** (*DR3-DQ2* and *DR4-DQ8* haplotypes) | The strongest genetic determinant (roughly 40 to 50% of genetic risk); peptide presentation of islet antigens |
| *INS* (VNTR region) | Affects thymic insulin expression and central tolerance |
| *PTPN22* | T-cell receptor signaling threshold |
| *CTLA4*, *IL2RA* | Regulatory T-cell function and T-cell activation |

Protective HLA haplotypes (for example, *DQB1*06:02*) also exist.

**Environmental triggers (proposed)** [Inference: causal roles are not firmly established for most]: enteroviral infections (Coxsackie B), altered gut microbiome, early dietary exposures, and vitamin D status.

**Immunopathogenesis**

1. Loss of tolerance to islet antigens (insulin, GAD65, IA-2, ZnT8).
2. Antigen presentation and activation of autoreactive **CD4⁺ T cells** and **CD8⁺ cytotoxic T cells**.
3. Insulitis: infiltration of islets by T cells, B cells, macrophages, and dendritic cells.
4. β-cell killing through perforin/granzyme, Fas/FasL, and cytokines (IFN-γ, TNF-α, IL-1β), which induce iNOS, nitric oxide, ER stress, and apoptosis.
5. Progressive β-cell loss until insulin secretion is insufficient; clinical onset often occurs when a substantial proportion of functional β-cell mass is lost (the exact percentage is variable and debated).

**Autoantibodies** (markers, not thought to be primary effectors): anti-insulin (IAA), anti-GAD65, anti-IA-2, anti-ZnT8. Two or more antibodies indicate high risk of progression.

**Staging** (widely used framework)

| Stage | Features |
| --- | --- |
| Stage 1 | ≥ 2 islet autoantibodies, normoglycemia |
| Stage 2 | Autoantibodies with dysglycemia, presymptomatic |
| Stage 3 | Clinical diabetes with symptoms |

#### Metabolic Consequences of Absolute Insulin Deficiency

- **Hyperglycemia**: unrestrained hepatic gluconeogenesis and glycogenolysis plus impaired peripheral glucose uptake.
- **Osmotic diuresis**: glucose exceeds the renal threshold (about 180 mg/dL), causing glycosuria, polyuria, polydipsia, and volume depletion.
- **Lipolysis and ketogenesis**: with insulin absent and glucagon high, hormone-sensitive lipase is disinhibited, FFAs flood the liver, and **CPT-I** is disinhibited (malonyl-CoA falls), driving β-oxidation and ketone body synthesis (acetoacetate, β-hydroxybutyrate, and acetone).
- **Diabetic ketoacidosis (DKA)**: accumulation of ketoacids causes an anion-gap metabolic acidosis. It is the hallmark acute complication of T1DM.
- **Catabolism**: proteolysis, weight loss, and muscle wasting.

```mermaid
flowchart TD
    A[Absolute insulin deficiency] --> B[Increased hepatic glucose output]
    A --> C[Reduced peripheral glucose uptake]
    A --> D[Adipose lipolysis unrestrained]
    B --> E[Hyperglycemia]
    C --> E
    E --> F[Osmotic diuresis and dehydration]
    D --> G[High FFA delivery to liver]
    G --> H[Increased beta-oxidation, ketogenesis]
    H --> I[Ketoacidosis]
    F --> J[DKA: dehydration, acidosis, electrolyte disturbance]
    I --> J
```

---

### Type 2 Diabetes Mechanisms

T2DM develops when β-cell insulin secretion can no longer compensate for insulin resistance.

#### The Natural History

1. **Insulin resistance** develops (driven by obesity, physical inactivity, genetics, aging).
2. **Compensatory hyperinsulinemia** maintains normoglycemia (β-cell mass and secretion increase).
3. **Impaired glucose tolerance / prediabetes** as compensation begins to fail.
4. **Overt T2DM** when β-cell dysfunction and loss progress; β-cell function may already be substantially reduced at diagnosis (estimates vary between studies).

$$\text{Disposition index} = \text{Insulin sensitivity} \times \text{β-cell secretory response}$$

The relationship is approximately **hyperbolic**: a fall in insulin sensitivity must be offset by a proportional rise in secretion to maintain glucose tolerance. Diabetes emerges when this compensation falls short.

#### Insulin Resistance

Detailed molecular mechanisms:

| Mechanism | Description |
| --- | --- |
| Inhibitory serine phosphorylation of IRS-1 | JNK, IKKβ, PKCθ/ε, and mTOR/S6K1 phosphorylate IRS-1 on serine residues, blocking tyrosine phosphorylation and PI3K activation |
| Lipid intermediates | **Diacylglycerol** activates novel PKC isoforms; **ceramides** inhibit Akt |
| Inflammation | TNF-α, IL-6, IL-1β, and saturated FFAs (via TLR4) activate NF-κB and JNK |
| ER stress / unfolded protein response | PERK, IRE1α, and ATF6 pathways feed into JNK activation |
| Mitochondrial dysfunction | Reduced oxidative capacity, incomplete β-oxidation, ROS |
| Phosphatases | PTP1B, PTEN, and SHIP2 attenuate insulin receptor/PIP₃ signaling |

**Site-specific consequences**

| Tissue | Effect of insulin resistance |
| --- | --- |
| Skeletal muscle | Reduced GLUT4 translocation and glycogen synthesis; muscle is the dominant site of insulin-stimulated glucose disposal |
| Liver | Failure to suppress gluconeogenesis (elevated fasting glucose), continued lipogenesis (steatosis, hypertriglyceridemia): the "selective insulin resistance" paradox |
| Adipose tissue | Impaired antilipolytic effect of insulin → elevated FFA flux, which worsens hepatic and muscle insulin resistance |
| Endothelium | Reduced eNOS-derived nitric oxide with preserved MAPK/ET-1 signaling |

#### β-Cell Dysfunction and Failure

| Mechanism | Description |
| --- | --- |
| **Glucotoxicity** | Chronic hyperglycemia impairs insulin gene transcription (loss of PDX1 and MafA), promotes oxidative stress, and reduces secretory capacity |
| **Lipotoxicity** | Chronic exposure to elevated FFAs (especially saturated) impairs GSIS and induces ER stress and apoptosis |
| **Glucolipotoxicity** | The combination is more damaging than either alone |
| **ER stress** | Increased proinsulin folding demand exceeds ER capacity; sustained UPR (CHOP-mediated) leads to apoptosis |
| **Islet amyloid** | Aggregation of **IAPP (amylin)**, co-secreted with insulin, forms toxic oligomers and amyloid deposits |
| **Inflammation** | IL-1β and macrophage infiltration in islets contribute to dysfunction |
| **Dedifferentiation** | β-cells may lose identity markers and revert toward progenitor-like states (evidence from animal models; contribution in humans is under investigation) |
| Reduced incretin responsiveness | Blunted β-cell response to GIP |

#### Other Contributing Defects (The "Ominous Octet")

The DeFronzo model describes eight interacting defects contributing to hyperglycemia in T2DM:

| Defect | Effect |
| --- | --- |
| Decreased insulin secretion (β-cell) | Reduced glucose-lowering signal |
| Increased glucagon secretion (α-cell) | Excess hepatic glucose output |
| Increased hepatic glucose production | Fasting hyperglycemia |
| Decreased incretin effect | Impaired postprandial insulin release |
| Increased lipolysis (adipocyte) | High FFAs worsen resistance and lipotoxicity |
| Decreased muscle glucose uptake | Impaired postprandial disposal |
| Increased renal glucose reabsorption (SGLT2 upregulation) | Raised renal threshold, sustaining hyperglycemia |
| Brain (neurotransmitter dysfunction and insulin resistance) | Impaired appetite regulation, weight gain |

#### Genetic and Environmental Factors

- T2DM is polygenic; GWAS have identified hundreds of loci, many affecting β-cell function (*TCF7L2*, the strongest common-variant signal; *KCNJ11*, *SLC30A8*, *CDKAL1*, *IGF2BP2*) and some affecting insulin action or adiposity (*PPARG*, *FTO*).
- Risk is amplified by obesity (especially visceral), sedentary lifestyle, diet, aging, family history, and ethnicity.
- **Developmental programming** (the thrifty phenotype hypothesis) links intrauterine growth restriction to later T2DM risk.

```mermaid
flowchart TD
    A[Genetic susceptibility + obesity + inactivity] --> B[Insulin resistance: muscle, liver, adipose]
    B --> C[Compensatory hyperinsulinemia]
    C --> D[Sustained beta-cell demand]
    D --> E[Glucolipotoxicity, ER stress, amyloid]
    E --> F[Beta-cell dysfunction and loss]
    F --> G[Insufficient insulin secretion]
    B --> H[Increased hepatic glucose output]
    G --> I[Fasting and postprandial hyperglycemia]
    H --> I
    I --> J[Further glucotoxicity]
    J --> F
```

#### Acute Hyperglycemic Emergency in T2DM

**Hyperosmolar hyperglycemic state (HHS)**: severe hyperglycemia (often > 600 mg/dL) with marked hyperosmolality and dehydration but little or no ketoacidosis, because residual insulin is sufficient to restrain lipolysis and ketogenesis. It is more typical of T2DM, especially in older adults.

---

### Other Forms of Diabetes: Mechanisms

#### Monogenic Diabetes

| Type | Gene | Mechanism | Features |
| --- | --- | --- | --- |
| **MODY2** | *GCK* (glucokinase) | Raised glucose set-point for insulin secretion | Mild, stable fasting hyperglycemia; complications rare; usually no treatment needed |
| **MODY3** | *HNF1A* | β-cell transcription factor defect; reduced GSIS | Progressive; often sulfonylurea-sensitive |
| **MODY1** | *HNF4A* | Similar transcription factor defect | Sulfonylurea-sensitive; macrosomia and neonatal hypoglycemia possible |
| **MODY5** | *HNF1B* | Renal cysts and pancreatic development | Renal and genitourinary abnormalities |
| **Neonatal diabetes** | *KCNJ11*, *ABCC8* (activating K_ATP mutations) | K_ATP channels fail to close → no depolarization → no insulin secretion | Often responds to high-dose sulfonylureas |
| Neonatal diabetes | *INS* (dominant-negative misfolding) | Misfolded proinsulin → ER stress and β-cell death | Insulin required |

Mutations of the mitochondrial genome (for example, m.3243A>G) can cause maternally inherited diabetes and deafness (MIDD).

#### Gestational Diabetes

Placental hormones (human placental lactogen, progesterone, cortisol, prolactin, and placental growth hormone variant) cause physiologic insulin resistance rising through the second and third trimesters. Women with insufficient β-cell reserve develop hyperglycemia. Fetal hyperinsulinemia in response to maternal hyperglycemia promotes macrosomia and neonatal hypoglycemia (**Pedersen hypothesis**).

---

### Mechanisms of Chronic Complications

Chronic hyperglycemia, together with dyslipidemia, hypertension, and inflammation, injures tissues, especially those where glucose entry is insulin-independent (endothelium, retinal cells, renal mesangial cells, Schwann cells and neurons).

#### Unifying Hypothesis: Mitochondrial Overproduction of Superoxide

One influential model (Brownlee) proposes that hyperglycemia-driven mitochondrial superoxide overproduction inhibits **GAPDH**, diverting upstream glycolytic intermediates into four damaging pathways (a model that remains influential but is not universally accepted as the sole unifying mechanism):

| Pathway | Mechanism | Consequence |
| --- | --- | --- |
| **Polyol (sorbitol) pathway** | **Aldose reductase** converts glucose to sorbitol (consuming NADPH); sorbitol dehydrogenase converts it to fructose | NADPH depletion reduces glutathione regeneration → oxidative stress; osmotic effects (especially lens) |
| **Advanced glycation end-products (AGEs)** | Non-enzymatic glycation of proteins, lipids, nucleic acids → cross-linking (via methylglyoxal and other dicarbonyls) | Extracellular matrix stiffening; **RAGE** receptor activation → NF-κB, inflammation |
| **Protein kinase C (PKC) activation** | Hyperglycemia raises de novo **diacylglycerol** synthesis | Altered vascular permeability, blood flow, and pro-fibrotic/angiogenic signaling (for example, VEGF and TGF-β) |
| **Hexosamine pathway** | Fructose-6-phosphate diverted to GFAT → UDP-GlcNAc | O-GlcNAc modification of transcription factors (for example, Sp1) → increased TGF-β and PAI-1 expression |

**Additional contributors**: RAAS activation, endothelial dysfunction (reduced NO), inflammation, hemodynamic stress (glomerular hyperfiltration), and epigenetic **metabolic memory** (persistent gene-expression changes after glycemic control improves; supported by long-term follow-up of DCCT/EDIC and UKPDS "legacy effects").

#### Microvascular Complications

| Complication | Key mechanisms | Manifestations |
| --- | --- | --- |
| **Retinopathy** | Pericyte loss, basement-membrane thickening, capillary occlusion, VEGF-driven neovascularization and vascular leakage | Microaneurysms, macular edema, proliferative retinopathy, vision loss |
| **Nephropathy** | Glomerular hyperfiltration, mesangial expansion (TGF-β), basement-membrane thickening, podocyte injury, RAAS activation | Albuminuria → declining GFR → end-stage kidney disease |
| **Neuropathy** | Polyol pathway, oxidative stress, microvascular ischemia of vasa nervorum, AGE effects | Distal symmetric sensorimotor neuropathy, autonomic neuropathy, foot ulcers |

#### Macrovascular Complications

Accelerated **atherosclerosis** (coronary, cerebrovascular, and peripheral arterial disease) driven by insulin resistance, atherogenic dyslipidemia (high TG, low HDL, small dense LDL), endothelial dysfunction, hypertension, a prothrombotic state (elevated PAI-1, fibrinogen), and inflammation. Cardiovascular disease is the leading cause of death in T2DM.

---

### Acute Metabolic Complications

| Condition | Mechanism | Key features |
| --- | --- | --- |
| **DKA** | Absolute or severe relative insulin deficiency plus counter-regulatory excess → ketogenesis | Hyperglycemia, ketonemia, anion-gap metabolic acidosis, dehydration |
| **HHS** | Relative insulin deficiency enough to prevent ketosis but not hyperglycemia; profound osmotic diuresis | Very high glucose, hyperosmolality, altered mental status |
| **Hypoglycemia** | Treatment-related excess insulin (or secretagogue) relative to intake; impaired counter-regulation in longstanding T1DM | Neuroglycopenic and adrenergic symptoms; hypoglycemia unawareness |

**Anion gap** (as used for DKA assessment):

$$AG = [Na^+] - ([Cl^-] + [HCO_3^-])$$

**Example**

A patient has Na⁺ = 132 mmol/L, Cl⁻ = 94 mmol/L, HCO₃⁻ = 10 mmol/L:

$$AG = 132 - (94 + 10) = 28 \text{ mmol/L}$$

**Output**

An anion gap of 28 mmol/L is markedly elevated (reference ranges vary by laboratory, commonly about 8 to 12 mmol/L), consistent with an anion-gap metabolic acidosis such as DKA when accompanied by ketonemia.

---

### Pharmacological Mechanisms of Glucose-Lowering Therapies

| Class | Mechanism | Notes |
| --- | --- | --- |
| **Insulin** (rapid-, short-, intermediate-, long-acting analogues) | Replaces or supplements insulin action | Essential in T1DM |
| **Metformin** | Reduces hepatic gluconeogenesis (mechanisms include mitochondrial complex I inhibition, altered cellular energy charge, AMPK-dependent and -independent effects); improves insulin sensitivity | First-line in T2DM; weight-neutral; rare lactic acidosis risk in renal impairment |
| **Sulfonylureas** (glimepiride, glipizide) | Bind SUR1, close K_ATP channels → insulin secretion (glucose-independent) | Hypoglycemia and weight gain risks |
| **Meglitinides** | Also close K_ATP channels (different binding, shorter action) | Prandial use |
| **Thiazolidinediones** (pioglitazone) | **PPARγ** agonists; promote adipocyte differentiation and lipid storage, increase adiponectin, improve insulin sensitivity | Fluid retention, weight gain, fracture risk |
| **GLP-1 receptor agonists** | Enhance glucose-dependent insulin secretion, suppress glucagon, slow gastric emptying, promote satiety | Weight loss; cardiovascular benefit for some agents |
| **DPP-4 inhibitors** | Reduce degradation of endogenous GLP-1/GIP | Weight-neutral; modest efficacy |
| **SGLT2 inhibitors** | Block renal proximal-tubule glucose reabsorption → glycosuria | Weight loss; cardiovascular and renal benefit; genital infections, euglycemic DKA risk |
| **α-Glucosidase inhibitors** (acarbose) | Delay intestinal carbohydrate digestion | Gastrointestinal effects |
| **Amylin analogues** (pramlintide) | Slow gastric emptying, suppress glucagon, increase satiety | Adjunct in insulin-treated patients |

Current indications, contraindications, and comparative benefits are guideline- and jurisdiction-dependent; consult current prescribing information.

---

### Monitoring and Experimental Approaches

| Tool | Purpose |
| --- | --- |
| Fasting glucose, OGTT | Diagnosis; assess glucose tolerance |
| HbA1c | Average glycemia over about 2 to 3 months |
| Continuous glucose monitoring (CGM) | Time in range, glycemic variability |
| C-peptide | Assess endogenous insulin secretion |
| Islet autoantibodies | Diagnose and stage T1DM |
| HOMA-IR, HOMA-B | Surrogate indices of insulin resistance and β-cell function |
| Hyperinsulinemic-euglycemic clamp | Reference method for insulin sensitivity |
| Hyperglycemic clamp | First- and second-phase insulin secretion |

$$HOMA\text{-}IR = \frac{\text{Fasting insulin (}\mu U/mL) \times \text{Fasting glucose (mmol/L)}}{22.5}$$



$$HOMA\text{-}B = \frac{20 \times \text{Fasting insulin (}\mu U/mL)}{\text{Fasting glucose (mmol/L)} - 3.5}$$

**Example**

Fasting insulin = 15 µU/mL and fasting glucose = 6.5 mmol/L:

$$HOMA\text{-}IR = \frac{15 \times 6.5}{22.5} \approx 4.33$$



$$HOMA\text{-}B = \frac{20 \times 15}{6.5 - 3.5} = 100\%$$

**Output**

HOMA-IR ≈ 4.3 suggests marked insulin resistance (cut-offs vary by assay and population). HOMA-B of 100% corresponds to normal β-cell function in the reference population as defined by the model, though it should be interpreted alongside glycemia and clinical context.

**Experimental models**

| Model | Use |
| --- | --- |
| NOD mouse | Spontaneous autoimmune T1DM |
| Streptozotocin (STZ) or alloxan | Chemical β-cell ablation (T1DM-like) |
| *db/db* and *ob/ob* mice | Obesity with insulin resistance and hyperglycemia |
| High-fat-diet mice | Diet-induced insulin resistance; closest to common human T2DM |
| Zucker diabetic fatty (ZDF) rat | Obesity with overt diabetes |
| Islet isolation and perifusion | Ex vivo GSIS and dynamic secretion |
| Human iPSC-derived β-like cells | Disease modeling and cell-replacement strategies |

---

### Integrative View

**Conclusion**

Diabetes mellitus results from a failure of the coordinated hormonal control of fuel metabolism. In T1DM, autoimmune destruction of β-cells produces absolute insulin deficiency, leading to unrestrained gluconeogenesis, lipolysis, and ketogenesis. In T2DM, insulin resistance in liver, muscle, and adipose tissue, combined with progressive β-cell glucolipotoxicity, ER stress, and amyloid-mediated failure, gradually erodes the ability to maintain glycemic control. Persistent hyperglycemia then drives tissue damage via polyol flux, AGE formation, PKC activation, hexosamine flux, and oxidative stress, producing the characteristic micro- and macrovascular complications. Understanding these mechanisms explains both the clinical presentation and the rationale for each therapeutic class.

---

### Related Topics

- Insulin receptor signaling and mechanisms of insulin resistance
- β-cell biology: development, stimulus-secretion coupling, and regeneration
- Autoimmunity and immune tolerance in type 1 diabetes
- Incretin biology and GLP-1-based therapies
- Ketone body metabolism and ketoacidosis
- Advanced glycation end-products and oxidative stress
- Diabetic nephropathy, retinopathy, and neuropathy pathophysiology
- Obesity, metabolic syndrome, and MASLD
- Hormonal counter-regulation of hypoglycemia
- Monogenic diabetes and precision medicine
- Islet transplantation and stem-cell-derived β-cell therapies
- Continuous glucose monitoring and closed-loop insulin delivery
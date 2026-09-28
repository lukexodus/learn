## Obesity and Metabolic Syndrome


### Overview

Obesity and metabolic syndrome (MetS) are interrelated disorders of energy homeostasis in which chronic positive energy balance, ectopic lipid deposition, low-grade inflammation, and insulin resistance converge to raise the risk of type 2 diabetes mellitus (T2DM), atherosclerotic cardiovascular disease (ASCVD), non-alcoholic fatty liver disease (NAFLD, now termed MASLD), and certain cancers.

**Key Points**

- Obesity is an excess or dysfunctional accumulation of adipose tissue that impairs health. It is usually defined by BMI, but body composition and fat distribution matter more mechanistically than weight alone.
- Metabolic syndrome is a *cluster* of risk factors (central obesity, dyslipidemia, elevated blood pressure, dysglycemia) sharing insulin resistance as a central pathophysiological node.
- Both conditions reflect failure of the integrated regulatory networks covered in this chapter: hormonal control (insulin, glucagon, leptin), tissue crosstalk (adipose, liver, muscle, brain, gut), and nutrient sensing (AMPK, mTOR).

---

### Definitions and Diagnostic Criteria

#### Obesity

$$BMI = \frac{\text{mass (kg)}}{\text{height (m)}^2}$$

| Category (WHO, adults) | BMI (kg/m²) |
| --- | --- |
| Underweight | < 18.5 |
| Normal | 18.5 to 24.9 |
| Overweight (pre-obese) | 25.0 to 29.9 |
| Obesity class I | 30.0 to 34.9 |
| Obesity class II | 35.0 to 39.9 |
| Obesity class III | ≥ 40.0 |

**Limitations of BMI**

- It does not distinguish fat mass from lean mass (false positives in muscular individuals; false negatives in "normal-weight obesity" or sarcopenic obesity).
- It ignores fat distribution: visceral (intra-abdominal) fat is far more metabolically harmful than subcutaneous gluteofemoral fat.
- Ethnic-specific thresholds are used in some guidelines (for example, lower BMI cut-offs of about 23 to 27.5 for many Asian populations because of higher visceral adiposity at a given BMI).

**Complementary measures**

| Measure | Notes |
| --- | --- |
| Waist circumference (WC) | Proxy for visceral adiposity; sex- and ethnicity-specific cut-offs |
| Waist-to-hip ratio (WHR) | Central vs. peripheral fat distribution |
| Waist-to-height ratio | A threshold of about 0.5 is commonly used for elevated risk |
| DXA, CT, MRI | Direct quantification of fat depots (research and specialized clinical use) |
| Bioelectrical impedance | Estimates of body fat percentage; accuracy varies with hydration and device |

#### Metabolic Syndrome

Multiple consensus definitions exist (WHO, NCEP ATP III, IDF, and the harmonized 2009 "Joint Interim Statement"). The harmonized criteria require **any three of five** components:

| Component | Harmonized threshold |
| --- | --- |
| Elevated waist circumference | Population- and country-specific (commonly ≥ 102 cm in men and ≥ 88 cm in women in the US; ≥ 90 cm and ≥ 80 cm for many Asian populations) |
| Elevated triglycerides | ≥ 150 mg/dL (1.7 mmol/L) or drug treatment |
| Reduced HDL-cholesterol | < 40 mg/dL (1.0 mmol/L) in men, < 50 mg/dL (1.3 mmol/L) in women, or drug treatment |
| Elevated blood pressure | Systolic ≥ 130 and/or diastolic ≥ 85 mmHg, or antihypertensive treatment |
| Elevated fasting glucose | ≥ 100 mg/dL (5.6 mmol/L) or drug treatment for elevated glucose |

**Key Points**

- Thresholds differ slightly between organizations; verify the specific guideline in use.
- The syndrome's clinical value is debated: it identifies people at elevated risk of T2DM (about 5-fold) and ASCVD (about 2-fold), but some argue it adds little beyond the individual components.

---

### Epidemiology

- Global obesity prevalence has roughly tripled since the mid-1970s, and the number of people with obesity now exceeds one billion when children and adults are combined (figures vary by source and year).
- MetS prevalence rises with age and BMI; in many adult populations estimates range from about 20 to 35 percent [Inference: exact figures depend strongly on the definition and population studied].
- Childhood obesity is a strong predictor of adult obesity and early-onset T2DM.

---

### Energy Homeostasis: The Regulatory Baseline

Body weight is regulated by a **negative-feedback system** with a hypothalamic controller, peripheral afferent signals, and effector arms (intake and expenditure).

$$\Delta E_{\text{stored}} = E_{\text{intake}} - E_{\text{expenditure}}$$

**Components of energy expenditure**

| Component | Approximate share of total daily expenditure |
| --- | --- |
| Basal (resting) metabolic rate | 60 to 70% |
| Thermic effect of food | about 10% |
| Physical activity (exercise + NEAT) | 15 to 30% (highly variable) |

NEAT = non-exercise activity thermogenesis (fidgeting, posture, ambulation), which varies substantially between individuals.

#### Hypothalamic Control Circuitry

The **arcuate nucleus (ARC)** integrates peripheral signals through two antagonistic neuronal populations:

| Neuron population | Neuropeptides | Effect |
| --- | --- | --- |
| Orexigenic (first-order) | NPY / AgRP | Increase food intake, decrease energy expenditure |
| Anorexigenic (first-order) | POMC / CART (yielding α-MSH) | Decrease food intake, increase energy expenditure |

Second-order neurons in the paraventricular nucleus (PVN), lateral hypothalamus, and ventromedial hypothalamus carry the signals onward via **melanocortin 4 receptor (MC4R)**. α-MSH activates MC4R (anorexigenic) whereas AgRP is an inverse agonist/antagonist (orexigenic).

```mermaid
flowchart TD
    subgraph Periphery
        A[Adipose tissue: Leptin]
        B[Pancreas: Insulin, Amylin]
        C[Stomach: Ghrelin]
        D[Gut L-cells: GLP-1, PYY]
    end
    subgraph Hypothalamus_ARC
        E[NPY/AgRP neurons]
        F[POMC/CART neurons]
    end
    G[Second-order neurons: PVN, LH, VMH via MC4R]
    H[Decreased food intake, increased energy expenditure]
    I[Increased food intake, decreased energy expenditure]

    A -->|inhibits| E
    A -->|stimulates| F
    B -->|inhibits| E
    B -->|stimulates| F
    C -->|stimulates| E
    D -->|stimulates| F
    D -->|inhibits| E
    F --> G
    E --> G
    G --> H
    G --> I
```

#### Key Peripheral Signals

| Signal | Source | Type | Main action on ARC | Behavior in obesity |
| --- | --- | --- | --- | --- |
| Leptin | Adipocytes | Adiposity (long-term) signal | Inhibits NPY/AgRP, stimulates POMC | Circulating levels high, but **leptin resistance** blunts signaling |
| Insulin | Pancreatic β-cells | Adiposity and nutrient signal | Similar to leptin (central action) | Hyperinsulinemia; central insulin resistance |
| Ghrelin | Stomach (X/A-like cells) | Hunger (meal-initiating) signal | Stimulates NPY/AgRP | Fasting levels tend to be lower in obesity; postprandial suppression is blunted [Inference: findings vary between studies] |
| GLP-1 | Intestinal L-cells | Satiety incretin | Stimulates POMC, inhibits NPY/AgRP; slows gastric emptying | Postprandial secretion may be reduced |
| PYY(3-36) | Intestinal L-cells | Satiety | Inhibits NPY/AgRP via Y2 receptor | Blunted postprandial response in some studies |
| CCK | Duodenum, jejunum | Meal-termination signal | Acts via vagal afferents | Short-term satiety |
| Amylin | β-cells (co-secreted with insulin) | Satiety | Area postrema and hypothalamus | Reduced or dysregulated |

**Leptin physiology in detail**

- Encoded by the *LEP* gene (*ob* in mice); acts on the long isoform of its receptor (LepRb, encoded by *LEPR*/*db*), signaling via **JAK2 → STAT3**, with additional PI3K and ERK arms.
- Leptin's principal physiological role is as a **starvation signal**: falling leptin during energy deficit triggers hunger, reduced thermogenesis, and neuroendocrine adaptation. Rising leptin in obesity is a much weaker brake on intake than falling leptin is a trigger for it (an asymmetry).
- **Mechanisms proposed for leptin resistance**: impaired transport across the blood-brain barrier, SOCS3 and PTP1B upregulation (negative feedback on JAK2/STAT3), hypothalamic inflammation (IKKβ/NF-κB, ER stress), and gliosis.

---

### Adipose Tissue Biology

#### Types of Adipose Tissue

| Type | Location | Function | Key features |
| --- | --- | --- | --- |
| White adipose tissue (WAT) | Subcutaneous and visceral depots | Energy storage, endocrine organ | Unilocular lipid droplet, few mitochondria |
| Brown adipose tissue (BAT) | Interscapular, supraclavicular, paravertebral (in adults) | Non-shivering thermogenesis | Multilocular droplets, abundant mitochondria, **UCP1** |
| Beige (brite) adipocytes | Within WAT depots | Inducible thermogenesis | Emerge with cold exposure or β3-adrenergic stimulation |

**UCP1 (thermogenin)** dissipates the proton gradient across the inner mitochondrial membrane, uncoupling oxidative phosphorylation from ATP synthesis and releasing energy as heat. Non-UCP1 thermogenic pathways (creatine cycling, SERCA2b-mediated calcium cycling) have also been described.

#### Subcutaneous vs. Visceral Fat

| Feature | Subcutaneous WAT | Visceral WAT |
| --- | --- | --- |
| Portal drainage | No | Yes (drains into portal vein, delivering FFAs and cytokines directly to liver) |
| Lipolytic sensitivity | Lower | Higher (more responsive to catecholamines, less to insulin's antilipolytic effect) |
| Inflammatory profile | Lower | Higher (more macrophage infiltration) |
| Adipogenic capacity | Greater expandability | Limited |
| Association with MetS | Weaker | Strong |

#### Adipose Expansion: Hyperplasia vs. Hypertrophy

- **Hyperplasia** (new adipocyte recruitment from precursors via PPARγ- and C/EBP-driven adipogenesis) is generally *metabolically healthy* expansion.
- **Hypertrophy** (enlargement of existing adipocytes) leads to hypoxia, fibrosis, cell stress, and inflammation.
- **Adipose tissue expandability hypothesis**: when subcutaneous fat reaches its individual storage limit, excess lipid overflows into ectopic sites (liver, muscle, pancreas, heart, visceral depots), causing lipotoxicity. This explains why lipodystrophies (too little adipose tissue) also produce severe insulin resistance and MetS features.

#### Adipokines and Endocrine Function

| Adipokine | Effect | Change in obesity |
| --- | --- | --- |
| Leptin | Satiety, immune modulation | Increased |
| Adiponectin | Insulin-sensitizing, anti-inflammatory, activates AMPK and PPARα | **Decreased** (inversely correlates with visceral fat) |
| TNF-α | Impairs insulin signaling (serine phosphorylation of IRS-1) | Increased |
| IL-6 | Pro-inflammatory; hepatic acute-phase induction | Increased |
| Resistin | Insulin resistance (clearly established in rodents; human role less certain) | Variable |
| RBP4 | Retinol transport, associated with insulin resistance | Increased [Inference: causal role in humans is debated] |
| MCP-1 (CCL2) | Recruits monocytes/macrophages into adipose tissue | Increased |
| PAI-1 | Inhibits fibrinolysis, prothrombotic | Increased |
| Angiotensinogen | Substrate for angiotensin II production, contributes to hypertension | Increased |

---

### Pathophysiology of Insulin Resistance

Insulin resistance (IR) is a diminished biological response of target tissues to normal or elevated insulin concentrations. It is the unifying mechanism for most MetS components.

#### Molecular Mechanism of Normal Insulin Signaling

1. Insulin binds the **insulin receptor** (IR; a receptor tyrosine kinase) → autophosphorylation.
2. Phosphorylation of **IRS-1/IRS-2** on tyrosine residues.
3. Activation of **PI3K** → PIP₃ generation → **PDK1** → **Akt/PKB**.
4. Akt effects:
   - Translocation of **GLUT4** to the plasma membrane (muscle, adipose): glucose uptake.
   - Phosphorylation of **GSK3** (inhibition): glycogen synthesis.
   - Phosphorylation of **FoxO1** (nuclear exclusion): suppressed hepatic gluconeogenesis.
   - Activation of **mTORC1** via TSC2 inhibition: protein synthesis, lipogenesis.
5. A parallel **Ras/MAPK** arm controls mitogenic and growth effects.

#### How Insulin Signaling Fails

| Mechanism | Description |
| --- | --- |
| Serine/threonine phosphorylation of IRS-1 | Kinases (JNK, IKKβ, PKCθ, PKCε, mTOR/S6K1) phosphorylate IRS-1 on inhibitory serine residues, blocking tyrosine phosphorylation and downstream PI3K signaling |
| Lipid intermediates | **Diacylglycerol (DAG)** activates novel PKC isoforms (PKCθ in muscle, PKCε in liver); **ceramides** inhibit Akt |
| Inflammatory signaling | TNF-α, IL-1β, IL-6, and saturated fatty acids acting through **TLR4** activate NF-κB and JNK |
| ER stress and the unfolded protein response | PERK, IRE1α, ATF6 pathways activate JNK and impair insulin action |
| Oxidative stress and mitochondrial dysfunction | Reduced fatty acid oxidation capacity, ROS generation |
| Phosphatases | PTP1B, PTEN, and SHIP2 dephosphorylate IR/IRS or PIP₃ |

#### Selective (Pathway-Specific) Hepatic Insulin Resistance

A central paradox of MetS: in the liver, insulin **fails to suppress gluconeogenesis** (FoxO1 arm resistant) yet **continues to stimulate de novo lipogenesis** (SREBP-1c arm remains sensitive/hyperstimulated). The result is simultaneous hyperglycemia and hypertriglyceridemia. The exact molecular basis of this branch-point dissociation remains an active research topic [Inference: proposed explanations include differential dependence on Akt/mTORC1 signaling and compensatory hyperinsulinemia].

#### Tissue-Specific Consequences

| Tissue | Consequence of IR |
| --- | --- |
| Skeletal muscle | Reduced GLUT4-mediated glucose uptake and glycogen synthesis (muscle is the dominant site of postprandial glucose disposal) |
| Liver | Increased hepatic glucose output, increased VLDL-TG secretion, steatosis |
| Adipose tissue | Impaired antilipolytic action of insulin → elevated FFA flux to liver and muscle |
| Pancreatic β-cells | Initially compensatory hyperinsulinemia; later failure from glucolipotoxicity, amyloid deposition (IAPP), and ER stress → T2DM |
| Endothelium | Reduced eNOS activity and NO production while MAPK-driven ET-1 signaling persists → endothelial dysfunction, hypertension |
| Brain | Central insulin resistance impairs anorexigenic signaling |

---

### Adipose Inflammation and the "Lipotoxicity" Model

```mermaid
flowchart TD
    A[Chronic positive energy balance] --> B[Adipocyte hypertrophy]
    B --> C[Hypoxia, cell stress, fibrosis]
    C --> D[Adipocyte death and MCP-1 secretion]
    D --> E[Macrophage infiltration: M1 polarization]
    E --> F[TNF-a, IL-6, IL-1b release]
    F --> G[Local and systemic insulin resistance]
    B --> H[Impaired lipid storage capacity]
    H --> I[Increased circulating FFAs]
    I --> J[Ectopic lipid deposition: liver, muscle, pancreas]
    J --> K[DAG and ceramide accumulation]
    K --> G
    F --> L[Reduced adiponectin]
    L --> G
    G --> M[Metabolic syndrome: dyslipidemia, hypertension, dysglycemia]
```

**Key Points**

- Lean adipose tissue is dominated by anti-inflammatory **M2 macrophages**, Tregs, and eosinophils. Obese adipose tissue shifts toward pro-inflammatory **M1 macrophages** (forming "crown-like structures" around dead adipocytes), CD8⁺ T cells, and Th1 cells.
- **Metabolically healthy obesity (MHO)** is a proposed phenotype with preserved insulin sensitivity despite high BMI; its stability over time is debated, and many individuals transition to metabolically unhealthy states.

---

### Lipid and Lipoprotein Abnormalities: Atherogenic Dyslipidemia

The characteristic MetS lipid pattern is:

- **Elevated triglycerides** (increased hepatic VLDL production from FFA flux and de novo lipogenesis; reduced lipoprotein lipase activity in IR).
- **Low HDL-C** (CETP-mediated exchange of TG into HDL from TG-rich lipoproteins, followed by hepatic lipase-mediated HDL catabolism).
- **Small, dense LDL** particles (TG enrichment then lipolysis of LDL); more atherogenic per unit LDL-C, and LDL-C itself may be near normal.
- Elevated **apoB** and non-HDL cholesterol.

$$\text{Non-HDL-C} = \text{Total cholesterol} - \text{HDL-C}$$



---

### Non-Alcoholic / Metabolic Dysfunction-Associated Steatotic Liver Disease (MASLD)

MASLD is the hepatic manifestation of MetS.

**Spectrum**

1. Simple steatosis (≥ 5% hepatocytes with lipid).
2. Steatohepatitis (MASH; inflammation, hepatocyte ballooning).
3. Fibrosis.
4. Cirrhosis and hepatocellular carcinoma (HCC).

**Sources of hepatic triglyceride (approximate, in NAFLD patients)**

| Source | Approximate contribution |
| --- | --- |
| Adipose-derived FFAs | about 60% |
| De novo lipogenesis | about 25% |
| Dietary chylomicron remnants | about 15% |

[Inference: these proportions derive from isotopic tracer studies of limited cohorts and vary between individuals.]

The "multiple-hit" model proposes that lipotoxicity, oxidative stress, gut-derived endotoxin, and adipokine imbalance act in parallel to drive progression from steatosis to inflammation and fibrosis.

---

### Hypertension in MetS

Contributing mechanisms include:

- **Hyperinsulinemia**: renal sodium retention, sympathetic nervous system activation.
- **Endothelial dysfunction**: reduced NO bioavailability.
- **RAAS activation**: adipose-derived angiotensinogen; leptin-mediated sympathetic drive and aldosterone stimulation.
- **Vascular remodeling** and arterial stiffness from inflammation and oxidative stress.
- **Obstructive sleep apnea** (common in obesity): intermittent hypoxia raises sympathetic tone.

---

### Prothrombotic and Proinflammatory State

- Elevated **PAI-1**, fibrinogen, and CRP (hs-CRP, an IL-6-driven acute-phase protein commonly used as a risk marker).
- Increased platelet reactivity.
- These features promote thrombosis and plaque instability, adding to ASCVD risk beyond conventional lipid levels.

---

### Etiological Factors

#### Genetic and Epigenetic

| Category | Examples |
| --- | --- |
| Monogenic obesity (rare, severe, early-onset) | *LEP*, *LEPR*, *POMC*, *PCSK1*, **MC4R** (the most common monogenic cause, about 2 to 5% of severe childhood obesity) |
| Syndromic obesity | Prader-Willi syndrome, Bardet-Biedl syndrome |
| Polygenic risk | Common variants in *FTO* (the strongest common-variant signal for BMI; acts through *IRX3*/*IRX5* regulation in adipocyte precursors rather than *FTO* itself in some models), *MC4R*, *TMEM18*, and hundreds of other loci, each with small effect |
| Epigenetic | Maternal nutrition, gestational diabetes, and early-life exposures alter DNA methylation and chromatin state ("developmental programming"; the thrifty phenotype hypothesis) |

Heritability of BMI in twin studies is high (often estimated at 40 to 70%), but the modern rise in prevalence demonstrates dominant **gene-environment interaction**.

#### Environmental and Behavioral

- Energy-dense, highly processed diets; sugar-sweetened beverages; large portion sizes.
- Sedentary behavior, reduced NEAT.
- Short sleep and circadian misalignment (elevated ghrelin, reduced leptin, impaired glucose tolerance).
- Chronic psychosocial stress (cortisol-mediated visceral fat deposition).
- Certain medications (some antipsychotics, glucocorticoids, insulin, sulfonylureas, some antidepressants and antiepileptics).

#### Gut Microbiome

- Obesity is associated with reduced microbial diversity and altered *Firmicutes*:*Bacteroidetes* ratios (the reproducibility of this specific ratio is debated).
- Proposed mechanisms: increased energy harvest, altered short-chain fatty acid (SCFA) production (butyrate, propionate, acetate signaling via GPR41/GPR43), bile acid metabolism (FXR/TGR5), and **metabolic endotoxemia** (LPS translocation activating TLR4).
- Fecal microbiota transfer from obese to germ-free mice transfers adiposity phenotypes; human causal evidence remains limited.

---

### Metabolic Adaptation and Weight Regain

After weight loss, the body defends the prior weight set-point via coordinated changes:

- Decreased leptin and thyroid hormone (T3), increased ghrelin, reduced sympathetic tone.
- **Adaptive thermogenesis**: energy expenditure falls beyond what is predicted from lost body mass.
- Enhanced reward-driven responses to food cues.

This explains why long-term maintenance of weight loss is difficult and why obesity is regarded as a chronic, relapsing condition.

---

### Complications and Comorbidities

| System | Complication |
| --- | --- |
| Endocrine/metabolic | T2DM, MetS, PCOS, hypogonadism (men) |
| Cardiovascular | Hypertension, coronary artery disease, heart failure (including HFpEF), atrial fibrillation, stroke, venous thromboembolism |
| Hepatic | MASLD/MASH, cirrhosis, HCC |
| Respiratory | Obstructive sleep apnea, obesity hypoventilation syndrome |
| Musculoskeletal | Osteoarthritis, gout |
| Oncologic | Increased risk of many cancers (colorectal, postmenopausal breast, endometrial, kidney, esophageal adenocarcinoma, pancreatic, among others) |
| Renal | Obesity-related glomerulopathy, chronic kidney disease |
| Psychosocial | Depression, stigma-related outcomes |

---

### Assessment and Diagnosis in Practice

**Clinical workup (typical)**

1. Anthropometry: weight, height, BMI, waist circumference.
2. Blood pressure measurement.
3. Fasting plasma glucose and/or HbA1c (± oral glucose tolerance test).
4. Fasting lipid panel (TC, LDL-C, HDL-C, TG; calculate non-HDL-C).
5. Liver enzymes (ALT, AST) and fibrosis risk scores (for example, FIB-4).
6. Additional testing as indicated: hs-CRP, uric acid, sleep study, TSH, cortisol assessment when secondary causes are suspected.

**Surrogate indices of insulin resistance**

$$HOMA\text{-}IR = \frac{\text{Fasting insulin (}\mu U/mL) \times \text{Fasting glucose (mmol/L)}}{22.5}$$



$$TyG = \ln\left[\frac{\text{TG (mg/dL)} \times \text{Fasting glucose (mg/dL)}}{2}\right]$$

The hyperinsulinemic-euglycemic clamp is the reference standard for measuring insulin sensitivity but is a research technique.

**Example**

A patient has fasting insulin of 12 µU/mL and fasting glucose of 5.5 mmol/L:

$$HOMA\text{-}IR = \frac{12 \times 5.5}{22.5} \approx 2.93$$

**Output**

HOMA-IR ≈ 2.9, above commonly cited cut-offs (values of roughly 2.0 to 2.5 or higher are often interpreted as suggesting insulin resistance, though thresholds vary by assay and population).

---

### Management Strategies

#### Lifestyle Intervention (Foundation)

| Domain | Evidence-based approaches |
| --- | --- |
| Diet | Caloric deficit through Mediterranean, low-carbohydrate, low-fat, or DASH-style patterns; reduced ultra-processed foods and sugar-sweetened beverages; the best diet is often the one an individual can sustain |
| Physical activity | At least 150 to 300 min/week of moderate aerobic activity plus resistance training; exercise improves insulin sensitivity (GLUT4 translocation independent of insulin via AMPK; increased mitochondrial biogenesis via PGC-1α) even without weight loss |
| Behavioral therapy | Self-monitoring, goal-setting, cognitive-behavioral strategies |
| Sleep and stress | Sleep of 7 to 9 hours; stress management |

A weight loss of even 5 to 10% typically yields meaningful improvements in glycemia, blood pressure, triglycerides, and hepatic fat. The **Diabetes Prevention Program (DPP)** showed a 58% relative reduction in progression from prediabetes to T2DM with intensive lifestyle intervention (versus placebo), outperforming metformin (31%).

#### Pharmacotherapy

| Drug class / agent | Mechanism | Notes |
| --- | --- | --- |
| **GLP-1 receptor agonists** (semaglutide, liraglutide) | Activate GLP-1R: central satiety, slowed gastric emptying, glucose-dependent insulin secretion, glucagon suppression | Substantial weight loss in trials (semaglutide 2.4 mg: roughly 15% mean loss in STEP trials); cardiovascular benefit demonstrated for some agents |
| **Dual GIP/GLP-1 agonist** (tirzepatide) | Co-agonism of GIP and GLP-1 receptors | Greater average weight loss than GLP-1 RA alone in head-to-head data; reported mean loss up to about 20% at higher doses in trials |
| Orlistat | Inhibits gastric and pancreatic lipases, reducing fat absorption | Modest weight loss; gastrointestinal side effects |
| Naltrexone/bupropion | Modulates hypothalamic POMC and reward pathways | Central appetite control |
| Phentermine (± topiramate) | Sympathomimetic appetite suppression (± additional mechanisms) | Short-term (phentermine) or extended-release combination use; contraindications apply |
| Metformin | Suppresses hepatic gluconeogenesis, activates AMPK | Modest weight effect; used in prediabetes and T2DM |
| SGLT2 inhibitors | Increase urinary glucose excretion | Modest weight loss; cardiorenal benefits |
| Statins, antihypertensives (ACEi/ARB), etc. | Treat individual MetS components | Risk-based indications |

Adverse effects, contraindications, and current approval status vary by agent and jurisdiction; consult current prescribing information and guidelines. Weight typically regains after discontinuation of anti-obesity medications [Inference: magnitude varies across agents and individuals].

#### Bariatric (Metabolic) Surgery

| Procedure | Description |
| --- | --- |
| Roux-en-Y gastric bypass (RYGB) | Small gastric pouch anastomosed to jejunum; bypasses duodenum and proximal jejunum |
| Sleeve gastrectomy | Removal of a large portion of the stomach along the greater curvature |
| Biliopancreatic diversion (± duodenal switch) | Malabsorptive component |
| Adjustable gastric band | Largely fallen out of favor |

Surgical benefits often appear **before** major weight loss, indicating weight-independent mechanisms: altered bile acid signaling (FXR/TGR5), enhanced postprandial GLP-1 and PYY secretion, changes in gut microbiota, and reduced ghrelin (especially after sleeve gastrectomy). Many patients experience remission of T2DM. Risks include nutritional deficiencies (iron, B12, calcium, vitamin D), dumping syndrome, and surgical complications.

---

### Experimental Models and Research Tools

| Model | Use |
| --- | --- |
| *ob/ob* mouse (leptin-deficient) | Hyperphagia, obesity, insulin resistance; rescued by leptin |
| *db/db* mouse (LepR-deficient) | Obesity and severe diabetes; leptin-resistant |
| Diet-induced obesity (high-fat diet) mouse | Closest to common human polygenic obesity |
| Zucker fatty rat (*fa/fa*) | LepR mutation; insulin resistance |
| Tissue-specific knockouts (Cre-lox) | For example, adipocyte-specific or hepatocyte-specific insulin receptor deletion |
| Human genetic studies (GWAS, exome sequencing) | Identification of obesity loci and rare high-impact variants |
| Hyperinsulinemic-euglycemic clamp with tracers | Quantify tissue-specific insulin sensitivity |
| Indirect calorimetry | Measure energy expenditure and respiratory exchange ratio (RER) |

$$RER = \frac{\dot{V}CO_2}{\dot{V}O_2}$$

RER of about 0.7 indicates predominant fat oxidation; about 1.0 indicates predominant carbohydrate oxidation. **Metabolic inflexibility** (impaired switching between fuels between fasted and fed states) is a hallmark of insulin resistance.

---

### Integrative Perspective

```mermaid
flowchart LR
    A[Genetics + Environment] --> B[Positive energy balance]
    B --> C[Visceral and ectopic fat]
    C --> D[Insulin resistance]
    C --> E[Chronic inflammation]
    D --> F[Hyperinsulinemia]
    E --> D
    F --> G[Hypertension]
    D --> H[Atherogenic dyslipidemia]
    D --> I[Hepatic steatosis]
    D --> J[Beta-cell failure]
    J --> K[Type 2 diabetes]
    G --> L[Cardiovascular disease]
    H --> L
    K --> L
    I --> M[MASH, cirrhosis, HCC]
```

**Conclusion**

Obesity and metabolic syndrome arise when the regulatory circuits that normally match energy intake to expenditure and partition nutrients between tissues are overwhelmed or dysregulated. Adipose tissue dysfunction (limited expandability, inflammation, altered adipokine output) and ectopic lipid accumulation drive insulin resistance, which in turn produces the hallmark cluster of hyperglycemia, dyslipidemia, and hypertension. Effective management requires addressing the underlying energy imbalance and its metabolic consequences through lifestyle, pharmacological, and surgical strategies, tailored to the individual.

---

### Related Topics

- Leptin, ghrelin, and hypothalamic circuits of appetite regulation
- Insulin signaling pathways and mechanisms of insulin resistance
- Type 2 diabetes mellitus: β-cell dysfunction and glucotoxicity
- Adipose tissue biology: brown/beige fat and adaptive thermogenesis
- AMPK and mTOR nutrient-sensing networks
- Lipoprotein metabolism and atherosclerosis
- MASLD/MASH pathogenesis and hepatic lipid metabolism
- Gut microbiome, bile acids, and enteroendocrine hormones (GLP-1, PYY)
- Circadian regulation of metabolism
- Developmental programming and epigenetics of metabolic disease
- Pharmacology of incretin-based therapies
- Bariatric surgery and mechanisms of diabetes remission
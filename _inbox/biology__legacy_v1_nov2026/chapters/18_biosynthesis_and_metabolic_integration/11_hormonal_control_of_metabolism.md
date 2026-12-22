## Hormonal Control of Metabolism


### Introduction and Biological Significance

Hormonal control of metabolism is the coordinated regulation of fuel storage, mobilization, and utilization by endocrine signals. Hormones integrate metabolism across organs (liver, skeletal muscle, adipose tissue, pancreas, brain, kidney) so that blood glucose, fatty acids, amino acids, and ketone bodies stay within a controlled range through feeding, fasting, exercise, stress, and growth.

Core principles:

- **Anabolic vs catabolic signaling:** Insulin promotes storage and synthesis; glucagon, catecholamines, cortisol, and growth hormone promote mobilization and oxidation.
- **Tissue-specific responses:** One hormone can produce different outcomes depending on receptor subtype, downstream effector, and the tissue's enzyme complement (for example, epinephrine stimulates glycogenolysis in liver but also in muscle, while only liver releases free glucose because only liver expresses glucose-6-phosphatase).
- **Two timescales:** Rapid effects arise from covalent modification (phosphorylation) and allosteric changes in existing enzymes (seconds to minutes). Slow effects arise from changes in gene transcription and protein abundance (hours to days).
- **Amplification and termination:** Receptor-initiated cascades amplify weak signals, and phosphodiesterases, phosphatases, receptor desensitization, and negative feedback end them.

**Key Points**

- Hormones reach target cells through three signaling logics: cell-surface receptors coupled to second messengers (peptide hormones and catecholamines), cell-surface receptor tyrosine kinases or cytokine-type receptors (insulin, growth hormone, leptin), and intracellular nuclear receptors (steroids, thyroid hormone).
- The **insulin/glucagon ratio** is the dominant determinant of whether the liver is in a storage or output state.
- Hormonal regulation operates on a small number of **control enzymes** (glycogen phosphorylase, glycogen synthase, PFK-2/FBPase-2, acetyl-CoA carboxylase, hormone-sensitive lipase, HMG-CoA reductase, PEPCK, and others).
- Dysregulation of these systems underlies diabetes mellitus, obesity, Cushing syndrome, thyroid disease, and related disorders.

[Statements describe typical mammalian (human) physiology unless noted; magnitudes, time courses, and tissue distributions vary by species, sex, age, and physiological state.]

---

### Classes of Hormones and Receptor Mechanisms

| Hormone class | Examples | Solubility | Receptor location | Principal signaling mode |
| --- | --- | --- | --- | --- |
| Peptide/protein | Insulin, glucagon, GLP-1, GH, leptin, amylin, ghrelin | Hydrophilic | Plasma membrane | RTK, GPCR, cytokine receptor/JAK-STAT |
| Catecholamines | Epinephrine, norepinephrine | Hydrophilic | Plasma membrane | GPCR (α and β adrenergic) |
| Steroids | Cortisol, aldosterone, sex steroids | Lipophilic | Cytosol/nucleus | Nuclear receptor, gene transcription |
| Thyroid hormones | T3, T4 | Lipophilic (iodothyronines) | Nucleus | Nuclear receptor (TR), gene transcription |
| Eicosanoids and others | Prostaglandins | Lipophilic | Membrane GPCR | GPCR |

#### Refresher: G-Protein Coupled Receptor (GPCR) Signaling

A GPCR is a seven-transmembrane receptor that activates heterotrimeric G proteins (α, β, γ) by promoting GDP-to-GTP exchange on the Gα subunit.

| G protein | Effector | Second messenger | Typical metabolic role |
| --- | --- | --- | --- |
| **Gαs** | Adenylyl cyclase (stimulated) | cAMP ↑ | Glucagon (liver), β-adrenergic (liver, muscle, fat) |
| **Gαi** | Adenylyl cyclase (inhibited) | cAMP ↓ | α2-adrenergic, adenosine A1 and others in adipocytes |
| **Gαq** | Phospholipase C-β | IP₃ and diacylglycerol (DAG); Ca²⁺ ↑ | α1-adrenergic (liver glycogenolysis), vasopressin |

$$\text{ATP} \xrightarrow{\text{adenylyl cyclase}} \text{cAMP} + \text{PP}_i \qquad \text{cAMP} \xrightarrow{\text{phosphodiesterase}} \text{5'-AMP}$$

cAMP activates **protein kinase A (PKA)** by binding its regulatory subunits and releasing active catalytic subunits. Termination relies on phosphodiesterases (PDEs), which are activated by insulin (PDE3B) in adipocytes and liver, and are inhibited by methylxanthines such as caffeine.

#### Refresher: Receptor Tyrosine Kinase (RTK) Signaling and the Insulin Receptor

The insulin receptor is a preassembled α₂β₂ heterotetramer. Insulin binding to the extracellular α subunits triggers trans-autophosphorylation of the β subunit tyrosine kinase domains, which then phosphorylate adaptor proteins (**IRS-1 to IRS-4**, Shc). Two main branches follow:

- **PI3K–PDK1–AKT (PKB) branch:** Mediates most acute metabolic effects (glucose uptake, glycogen synthesis, lipogenesis, inhibition of gluconeogenesis).
- **Ras–MAPK branch:** Mediates mitogenic and growth-related effects.

---

### Integrated Overview of Hormone Actions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img" aria-label="Hormonal control overview">
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Hormonal Control of Fuel Metabolism (svg_diagram)</text>
<rect x="40" y="60" width="200" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Fed state signal</text>
<text x="140" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">High glucose, amino acids, GLP-1</text>
<rect x="520" y="60" width="200" height="60" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="86" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Fasting / stress signal</text>
<text x="620" y="106" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Low glucose, exercise, fear</text>
<line x1="140" y1="120" x2="140" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#a1)" />
<line x1="620" y1="120" x2="620" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#a1)" />
<rect x="40" y="162" width="200" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="140" y="184" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Insulin (beta cells)</text>
<text x="140" y="202" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Anabolic</text>
<rect x="500" y="162" width="240" height="70" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="620" y="182" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Glucagon, epinephrine,</text>
<text x="620" y="200" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">cortisol, growth hormone</text>
<text x="620" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Catabolic / counter-regulatory</text>
<line x1="140" y1="212" x2="140" y2="262" stroke="currentColor" stroke-width="2" marker-end="url(#a1)" />
<line x1="620" y1="232" x2="620" y2="262" stroke="currentColor" stroke-width="2" marker-end="url(#a1)" />
<rect x="40" y="264" width="260" height="120" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="170" y="286" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Storage outcomes</text>
<text x="170" y="308" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Glucose uptake (GLUT4)</text>
<text x="170" y="326" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Glycogen and fat synthesis</text>
<text x="170" y="344" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Protein synthesis</text>
<text x="170" y="362" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Gluconeogenesis suppressed</text>
<rect x="460" y="264" width="280" height="120" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="600" y="286" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Mobilization outcomes</text>
<text x="600" y="308" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Glycogenolysis, gluconeogenesis</text>
<text x="600" y="326" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Lipolysis and fatty acid oxidation</text>
<text x="600" y="344" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Ketogenesis</text>
<text x="600" y="362" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Proteolysis in muscle</text>
<line x1="300" y1="324" x2="460" y2="324" stroke="currentColor" stroke-width="2" stroke-dasharray="5,4" />
<text x="380" y="316" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">mutual antagonism</text>
</svg>

---

### Pancreatic Islet Hormones

#### Islet Cell Types

| Cell type | Approximate share of islet cells (human) | Hormone | Primary stimulus |
| --- | --- | --- | --- |
| β cell | About 50 to 60% | Insulin, C-peptide, amylin | Glucose, amino acids, incretins |
| α cell | About 30 to 40% | Glucagon | Low glucose, amino acids, adrenergic input |
| δ cell | About 5 to 10% | Somatostatin | Glucose, local signals |
| PP cell | Small | Pancreatic polypeptide | Meals, vagal signals |
| ε cell | Very small | Ghrelin | Fasting |

[Proportions vary between species and individuals.]

#### Insulin Synthesis and Secretion

**Biosynthesis:**

1. Preproinsulin is synthesized on the rough ER; signal peptide cleavage yields **proinsulin**.
2. Proinsulin folds with three disulfide bonds and is transported to the Golgi and immature secretory granules.
3. Prohormone convertases (PC1/3, PC2) and carboxypeptidase E cleave proinsulin into mature **insulin** (A chain, 21 residues; B chain, 30 residues; two interchain disulfide bonds) and **C-peptide**, stored together (with zinc as hexamers) in granules.
4. **C-peptide** is released in equimolar amounts and is used clinically to estimate endogenous insulin secretion because it has a longer half-life than insulin and is not extensively extracted by the liver.

**Glucose-stimulated insulin secretion (GSIS):**

```mermaid
flowchart TD
    A["Plasma glucose rises"] --> B["GLUT1 or GLUT2 uptake into beta cell"]
    B --> C["Glucokinase phosphorylates glucose, glucose sensor"]
    C --> D["Glycolysis and mitochondrial oxidation, ATP/ADP ratio rises"]
    D --> E["KATP channels close"]
    E --> F["Membrane depolarization"]
    F --> G["Voltage-gated Ca2+ channels open"]
    G --> H["Cytosolic Ca2+ rises"]
    H --> I["Insulin granule exocytosis"]
    J["GLP-1 and GIP, Gs, cAMP, PKA and Epac2"] -->|"amplify"| I
    K["Acetylcholine, Gq, PLC"] -->|"amplify"| I
    L["Epinephrine, alpha-2, Gi"] -.->|"inhibits"| I
    M["Sulfonylureas"] -->|"close KATP"| E
```

- **Glucokinase (hexokinase IV)** has a high K_m for glucose (about 5 to 8 mM) and is not inhibited by glucose 6-phosphate, so it couples glucose flux to the physiological glucose concentration and acts as the β-cell glucose sensor.
- Secretion is **biphasic**: a rapid first phase (release of docked granules, minutes) followed by a sustained second phase (granule mobilization and replenishment).
- Inhibitors: epinephrine and norepinephrine via α2 receptors (Gi), somatostatin, and diazoxide (opens K_ATP channels).
- Insulin's plasma half-life is only several minutes; the liver extracts a large portion on first pass.

#### Insulin Action

**Insulin receptor signaling to metabolic outputs:**

```mermaid
flowchart TD
    INS["Insulin"] --> IR["Insulin receptor, tyrosine autophosphorylation"]
    IR --> IRS["IRS-1 and IRS-2 phosphorylation"]
    IRS --> PI3K["PI3K, PIP2 to PIP3"]
    PI3K --> PDK1["PDK1"]
    PDK1 --> AKT["AKT, PKB"]
    AKT --> GLUT4["AS160 inhibition, GLUT4 vesicle translocation"]
    AKT --> GSK3["GSK3 inhibition, glycogen synthase activation"]
    AKT --> FOXO["FOXO1 phosphorylation, nuclear exclusion, less PEPCK and G6Pase"]
    AKT --> MTOR["mTORC1 activation, protein synthesis"]
    AKT --> PDE3B["PDE3B activation, lower cAMP"]
    AKT --> SREBP["SREBP-1c induction, lipogenesis"]
    IR --> SHC["Shc, Grb2, SOS, Ras, MAPK, growth and gene expression"]
```

| Tissue | Insulin effects |
| --- | --- |
| **Liver** | ↑ Glycogen synthesis (glycogen synthase activation via GSK3 inhibition and PP1 activity); ↓ gluconeogenesis and glycogenolysis; ↑ glycolysis and de novo lipogenesis (SREBP-1c, ChREBP cooperation); ↑ VLDL secretion; ↓ ketogenesis (lower CPT1 activity through higher malonyl-CoA) |
| **Skeletal muscle** | ↑ GLUT4 translocation and glucose uptake; ↑ glycogen synthesis; ↑ amino acid uptake and protein synthesis; ↓ proteolysis |
| **Adipose tissue** | ↑ GLUT4-mediated glucose uptake; ↑ lipoprotein lipase (LPL) activity; ↑ triacylglycerol synthesis; **↓ lipolysis** (PDE3B activation lowers cAMP, reduces PKA phosphorylation of hormone-sensitive lipase and perilipin) |
| **Brain** | Modulates feeding, energy expenditure, and hepatic glucose output signals through hypothalamic circuits (mechanisms are still being refined) |

**Control of glycogen synthase:** Glycogen synthase is inactivated by phosphorylation (GSK3, PKA) and activated by dephosphorylation (PP1, whose activity is promoted by insulin). Glucose 6-phosphate is an allosteric activator that favors the dephosphorylated state.

**Control of fructose 2,6-bisphosphate in liver:** The bifunctional enzyme PFK-2/FBPase-2 sets the level of fructose 2,6-bisphosphate (F2,6BP), a potent activator of PFK-1 and inhibitor of FBPase-1.

- Insulin (via protein phosphatase activity) dephosphorylates the enzyme, which favors the kinase (PFK-2) activity, raises F2,6BP, and stimulates glycolysis.
- Glucagon (via PKA) phosphorylates the enzyme, which favors the phosphatase (FBPase-2) activity, lowers F2,6BP, and favors gluconeogenesis.

#### Glucagon

Glucagon is a 29-residue peptide derived from proglucagon (processed by PC2 in α cells; processed to GLP-1 and GLP-2 by PC1/3 in intestinal L cells).

| Stimulus | Effect on α-cell secretion |
| --- | --- |
| Hypoglycemia | ↑ (partly intrinsic, partly paracrine and autonomic) |
| Amino acids (especially alanine, arginine) | ↑ (protein-rich meals raise glucagon alongside insulin) |
| Epinephrine, sympathetic activity | ↑ |
| Hyperglycemia, insulin, somatostatin | ↓ |

**Glucagon action in liver (primary target):**

1. Glucagon receptor (Gαs, also Gαq) → adenylyl cyclase → cAMP → PKA.
2. PKA phosphorylates and activates **phosphorylase kinase**, which activates **glycogen phosphorylase**; PKA also phosphorylates glycogen synthase (inactivating it) and activates **inhibitor-1** of PP1, preventing reversal.
3. PKA phosphorylates PFK-2/FBPase-2 (lowers F2,6BP) and pyruvate kinase L (reduces activity), diverting flux to gluconeogenesis.
4. PKA phosphorylates **CREB** (together with CRTC2 coactivator) and induces **PEPCK**, **G6Pase**, and PGC-1α, increasing gluconeogenic gene expression.
5. Lipolysis and ketogenesis are favored by lower malonyl-CoA (ACC phosphorylation, in part via AMPK in some conditions) and more CPT1 activity.

**Example: Phosphorylation Cascade for Glycogenolysis**

$$\text{Hormone} \rightarrow \text{GPCR} \rightarrow G_{\alpha s} \rightarrow \text{AC} \rightarrow \text{cAMP} \rightarrow \text{PKA} \rightarrow \text{phosphorylase kinase} \rightarrow \text{glycogen phosphorylase } a \rightarrow \text{glucose 1-phosphate}$$

Each step amplifies the signal. A few receptor molecules can lead to the mobilization of many thousands of glucosyl units, which is why the response to nanomolar hormone concentrations is rapid and large [the exact amplification factor depends on cell type and conditions].

Glucagon does not act on muscle glycogen because muscle lacks glucagon receptors; muscle glycogenolysis is driven by epinephrine, Ca²⁺ (via calmodulin and phosphorylase kinase), and AMP (allosteric activation of phosphorylase b).

#### Somatostatin, Amylin, and Pancreatic Polypeptide

- **Somatostatin** (δ cells, also hypothalamus and gut) inhibits secretion of insulin, glucagon, GH, and many gut hormones through Gi-coupled receptors.
- **Amylin** (IAPP) is co-secreted with insulin; slows gastric emptying, suppresses glucagon, and promotes satiety. The analog pramlintide is used therapeutically.
- **Pancreatic polypeptide** modulates gastrointestinal and appetite responses.

---

### Gut-Derived Hormones and the Incretin Effect

The **incretin effect** is the observation that oral glucose provokes a greater insulin response than an intravenous glucose infusion producing the same plasma glucose profile. It is mediated mainly by:

| Hormone | Source | Actions |
| --- | --- | --- |
| **GIP** (glucose-dependent insulinotropic polypeptide) | K cells (duodenum, jejunum) | ↑ Glucose-dependent insulin secretion; effects on adipose tissue; reduced insulinotropic potency in type 2 diabetes |
| **GLP-1** (glucagon-like peptide-1) | L cells (ileum, colon) | ↑ Glucose-dependent insulin secretion; ↓ glucagon; slowed gastric emptying; central satiety signaling |
| **CCK** | I cells | Gallbladder contraction, pancreatic enzyme secretion, satiety |
| **Ghrelin** | Stomach (X/A-like cells) | Stimulates appetite and growth hormone release |
| **PYY** | L cells | Reduces appetite |

GLP-1 is rapidly degraded by **dipeptidyl peptidase-4 (DPP-4)**, with a plasma half-life of only a few minutes. Therapies exploit this:

- **GLP-1 receptor agonists** (e.g., exenatide, liraglutide, semaglutide, dulaglutide) resist DPP-4 degradation; used for type 2 diabetes and weight management.
- **DPP-4 inhibitors** (gliptins) raise endogenous incretin levels.
- **Dual or multi-receptor agonists** (such as GIP/GLP-1 co-agonists) are in clinical use or development [evolving area; check current prescribing information].

---

### Counter-Regulatory Hormones

#### Epinephrine and Norepinephrine

Catecholamines are released from the adrenal medulla (mainly epinephrine) and sympathetic nerve terminals (mainly norepinephrine) in response to stress, hypoglycemia, and exercise.

| Receptor | G protein | Metabolic effects |
| --- | --- | --- |
| **β1, β2** | Gαs → cAMP ↑ | Liver and muscle glycogenolysis; adipose lipolysis (via hormone-sensitive lipase and perilipin phosphorylation); ↑ glucagon secretion; ↑ heart rate and contractility |
| **β3** | Gαs | Adipocyte lipolysis and thermogenesis (brown adipose tissue in rodents; human relevance of β3 is more limited) |
| **α1** | Gαq → IP₃, Ca²⁺ ↑ | Hepatic glycogenolysis (Ca²⁺-dependent), vasoconstriction |
| **α2** | Gαi → cAMP ↓ | Inhibition of insulin secretion in β cells; antilipolytic effects in some adipocytes |

**Net result:** Rapid increase in plasma glucose and free fatty acids, suppression of insulin secretion, and redirection of fuel to working muscle ("fight or flight").

#### Cortisol (Glucocorticoids)

Cortisol is synthesized in the adrenal cortex (zona fasciculata) from cholesterol under control of **ACTH**, which is under hypothalamic **CRH**. It follows a circadian rhythm with a peak in the early morning (in diurnally active humans).

**Mechanism:** Cortisol diffuses into cells and binds the cytosolic **glucocorticoid receptor (GR)**. The ligand-receptor complex dissociates from chaperones (Hsp90), translocates to the nucleus, and binds **glucocorticoid response elements (GREs)** as a dimer to regulate transcription. It can also repress genes through tethering to other transcription factors.

| Tissue | Effects of cortisol |
| --- | --- |
| Liver | ↑ Gluconeogenic enzymes (PEPCK, G6Pase) and amino acid-metabolizing enzymes; permissive for glucagon and catecholamine actions |
| Skeletal muscle | ↑ Protein catabolism (releasing amino acids as gluconeogenic substrates); ↓ glucose uptake (antagonism of insulin) |
| Adipose tissue | Permissive lipolysis; with chronic excess, redistribution toward visceral and central fat deposition |
| Immune and connective tissue | Anti-inflammatory and immunosuppressive effects; reduced collagen synthesis and bone formation with prolonged excess |

**Clinical link:** Chronic cortisol excess (Cushing syndrome, or exogenous glucocorticoids) causes hyperglycemia and insulin resistance, central obesity, muscle wasting, osteoporosis, hypertension, and skin thinning.

#### Growth Hormone (GH) and IGF-1

- **GH** is secreted by pituitary somatotrophs in pulses; stimulated by GHRH and ghrelin, inhibited by somatostatin.
- GH binds a cytokine-type receptor that activates **JAK2–STAT5**. In the liver, GH induces **IGF-1**, which mediates many growth effects.
- **Direct metabolic effects of GH:** ↑ Lipolysis, ↓ glucose uptake in peripheral tissues (counter-regulatory, "diabetogenic" effect), ↑ hepatic glucose output.
- **IGF-1 effects:** Anabolic, promoting cell growth and protein synthesis. IGF-1 acts through the IGF-1 receptor (an RTK similar to the insulin receptor) and is regulated by IGF-binding proteins.

#### Summary of Counter-Regulatory Responses to Hypoglycemia

| Hormone | Onset | Main action |
| --- | --- | --- |
| Insulin suppression | Minutes (first response) | ↓ Glucose uptake and ↑ hepatic output |
| Glucagon | Minutes | ↑ Hepatic glucose output |
| Epinephrine | Minutes (backup to glucagon) | ↑ Glycogenolysis, gluconeogenesis, lipolysis |
| Cortisol and GH | Hours | Sustained support of glucose supply and ↓ glucose utilization |

[In long-standing type 1 diabetes, glucagon and epinephrine responses can become blunted, increasing hypoglycemia risk.]

---

### Thyroid Hormones and Metabolic Rate

#### Synthesis and Transport

- **Hypothalamic TRH → pituitary TSH → thyroid** forms the hypothalamic-pituitary-thyroid axis with negative feedback by free T3 and T4.
- Thyroid follicular cells iodinate tyrosine residues on **thyroglobulin** (thyroid peroxidase catalyzes oxidation and coupling), yielding thyroxine (**T4**, mostly secreted) and triiodothyronine (**T3**, the more active form).
- **Deiodinases** (D1, D2, D3) convert T4 to T3 (activation) or to reverse T3 (inactivation) in peripheral tissues.
- Most circulating hormone is bound to thyroxine-binding globulin, transthyretin, and albumin; the free fraction is biologically active.

#### Metabolic Actions

T3 binds **thyroid hormone receptors (TRα, TRβ)** bound to thyroid response elements as heterodimers with RXR, altering transcription.

| Process | Effect of thyroid hormone excess |
| --- | --- |
| Basal metabolic rate and thermogenesis | ↑ (increased Na⁺/K⁺-ATPase expression, mitochondrial biogenesis, uncoupling protein expression in some tissues) |
| Carbohydrate metabolism | ↑ Glucose absorption, glycogenolysis, gluconeogenesis |
| Lipid metabolism | ↑ Lipolysis and fatty acid oxidation; ↑ LDL receptor expression, so serum cholesterol falls with excess and rises in hypothyroidism |
| Protein metabolism | Permissive for growth; excess causes catabolism |
| Cardiovascular | ↑ Heart rate, contractility |

| Condition | Typical findings |
| --- | --- |
| Hyperthyroidism (e.g., Graves disease) | Weight loss despite appetite, heat intolerance, tachycardia, tremor, suppressed TSH |
| Hypothyroidism (e.g., Hashimoto thyroiditis) | Fatigue, weight gain, cold intolerance, bradycardia, elevated TSH (primary), hypercholesterolemia |

---

### Adipokines and Leptin

Adipose tissue is an endocrine organ.

| Hormone | Source | Action |
| --- | --- | --- |
| **Leptin** | Adipocytes (proportional to fat mass) | Signals energy sufficiency via hypothalamic receptors (JAK2–STAT3), suppressing appetite (↓ NPY/AgRP, ↑ POMC/CART neurons) and supporting energy expenditure and reproductive function |
| **Adiponectin** | Adipocytes (lower in obesity) | Insulin-sensitizing; promotes fatty acid oxidation through AdipoR1/R2 and AMPK activation |
| Resistin, RBP4, TNF-α, IL-6 | Adipose tissue and associated immune cells | Associated with insulin resistance and inflammation [relative roles are species-dependent and debated] |

- **Leptin deficiency** (rare congenital) causes severe hyperphagia and obesity that responds to leptin replacement. Common obesity usually shows elevated leptin with reduced responsiveness (**leptin resistance**) [mechanisms remain under investigation].
- Falling leptin during fasting acts as a starvation signal that lowers thyroid hormone, reproductive hormones, and energy expenditure.

---

### Intracellular Energy Sensors that Interface with Hormones

#### AMP-Activated Protein Kinase (AMPK)

AMPK is a heterotrimeric kinase (α catalytic; β and γ regulatory) activated when the AMP/ATP ratio rises, through allosteric binding of AMP and phosphorylation of Thr172 by **LKB1** (also CaMKK2 in response to Ca²⁺).

- **Effects:** Switches on catabolic pathways that generate ATP (glucose uptake, fatty acid oxidation through ACC phosphorylation and lower malonyl-CoA) and switches off ATP-consuming anabolic pathways (fatty acid and cholesterol synthesis through ACC and HMG-CoA reductase phosphorylation; mTORC1 inhibition).
- Hormonal links: adiponectin and leptin can activate AMPK in muscle; exercise activates AMPK; metformin lowers hepatic gluconeogenesis, in part through AMPK-dependent and AMPK-independent mechanisms (complex I inhibition and altered AMP signaling) [mechanism is still debated].

#### mTORC1

**mTORC1** integrates growth factors (insulin/IGF-1 via AKT–TSC2), amino acids (Rag GTPases at the lysosome), and energy status (AMPK). Activation drives protein, lipid, and nucleotide synthesis and suppresses autophagy.

---

### Hormonal Regulation of Key Pathways

#### Glycogen Metabolism

| Hormone | Mediator | Glycogen phosphorylase | Glycogen synthase | Net result |
| --- | --- | --- | --- | --- |
| Insulin | AKT → GSK3 inhibition, PP1 activation | Inactivated (dephosphorylation) | Activated | Glycogen synthesis |
| Glucagon (liver) | cAMP/PKA | Activated | Inactivated | Glycogen breakdown, glucose release |
| Epinephrine (liver and muscle) | cAMP/PKA (β); Ca²⁺ (α1) | Activated | Inactivated | Glycogen breakdown |

#### Gluconeogenesis and Glycolysis (Liver)

| Control point | Insulin (fed) | Glucagon (fasting) |
| --- | --- | --- |
| PEPCK, G6Pase gene expression | ↓ (FOXO1 exclusion) | ↑ (CREB/CRTC2, PGC-1α) |
| PFK-2/FBPase-2 and F2,6BP | ↑ F2,6BP | ↓ F2,6BP |
| Pyruvate kinase (L isoform) | Dephosphorylated, more active | Phosphorylated, less active |
| Pyruvate carboxylase | Lower acetyl-CoA activation | ↑ via higher acetyl-CoA from fatty acid oxidation |

#### Lipid Metabolism

| Process | Insulin | Glucagon, catecholamines, cortisol, GH |
| --- | --- | --- |
| Adipose lipolysis | ↓ (PDE3B, dephosphorylation of HSL and perilipin) | ↑ (PKA phosphorylation of HSL and perilipin; ATGL activation) |
| Adipose LPL | ↑ | Variable; ↓ during fasting |
| Hepatic fatty acid synthesis | ↑ (ACC activation, SREBP-1c, ChREBP) | ↓ (ACC phosphorylation) |
| CPT1 and β-oxidation | ↓ (malonyl-CoA rises) | ↑ (malonyl-CoA falls) |
| Ketogenesis (HMGCS2) | ↓ | ↑ |
| Cholesterol synthesis | ↑ (SREBP-2/HMGCR) | ↓ (HMGCR phosphorylation) |

**Acetyl-CoA carboxylase (ACC) regulation:** ACC catalyzes acetyl-CoA + ATP + HCO₃⁻ → malonyl-CoA. It is activated by citrate and by insulin-induced dephosphorylation, and inhibited by long-chain acyl-CoA and by phosphorylation (AMPK, PKA). Malonyl-CoA inhibits CPT1, preventing newly made fatty acids from being oxidized.

#### Protein and Amino Acid Metabolism

- **Insulin and IGF-1:** Stimulate amino acid uptake, mTORC1-dependent translation, and suppress proteolysis (including autophagy and ubiquitin-proteasome activity).
- **Glucocorticoids:** Promote muscle proteolysis and release of alanine and glutamine.
- **Glucagon:** Increases hepatic amino acid uptake and ureagenesis, and drives gluconeogenesis from alanine.
- **GH and androgens:** Support protein anabolism.

---

### Metabolic Integration Across Nutritional States

| State | Dominant hormones | Liver | Muscle | Adipose tissue | Brain |
| --- | --- | --- | --- | --- | --- |
| **Fed (absorptive)** | High insulin, low glucagon | Glycogen synthesis, glycolysis, lipogenesis, VLDL export | Glucose uptake, glycogen and protein synthesis | Glucose uptake, TAG storage | Glucose |
| **Early fasting (post-absorptive, about 4 to 16 h)** | Falling insulin, rising glucagon | Glycogenolysis, then gluconeogenesis | Fatty acids and ketones when resting; glycogen reserved for local use | Lipolysis rising | Glucose |
| **Prolonged fasting (days)** | Low insulin, high glucagon, cortisol, GH | Gluconeogenesis, ketogenesis | Reduced glucose use, proteolysis to supply amino acids | Maximal lipolysis | Ketone bodies supply a large share of energy (partial adaptation) |
| **Exercise** | Falling insulin, rising epinephrine, glucagon, GH, cortisol; contraction-induced AMPK and Ca²⁺ signaling | Glycogenolysis and gluconeogenesis | Contraction-induced GLUT4 translocation (insulin-independent) | Lipolysis | Glucose |
| **Stress / acute illness** | Catecholamines, cortisol, glucagon, inflammatory cytokines | Gluconeogenesis, acute-phase protein synthesis | Proteolysis | Lipolysis | Glucose |

```mermaid
flowchart LR
    F["Fed: insulin high"] -->|"hours"| PA["Post-absorptive: insulin falling, glucagon rising"]
    PA -->|"hours to days"| FA["Fasting: glucagon, cortisol, GH high"]
    FA -->|"days to weeks"| PF["Prolonged fasting: ketone adaptation, muscle protein sparing"]
    PA --> LG["Liver glycogenolysis"]
    FA --> GNG["Gluconeogenesis and ketogenesis"]
    PF --> KB["Brain uses ketone bodies"]
```

**Example: The Cori and Glucose-Alanine Cycles**

- **Cori cycle:** Active muscle (and erythrocytes) release lactate, which the liver converts to glucose through gluconeogenesis (an energy-costing cycle powered by hepatic ATP from fat oxidation) and returns to the blood.
- **Glucose-alanine cycle:** Muscle exports alanine (carrying amino groups and carbon from pyruvate), the liver converts it to glucose and urea, and glucose returns to muscle.
- Glucagon, epinephrine, and cortisol increase the capacity of both cycles.

---

### Nuclear Receptor and Transcriptional Integration

| Transcription factor | Hormonal or nutrient input | Main targets |
| --- | --- | --- |
| **SREBP-1c** | Insulin (induces), PUFA (suppress) | Lipogenic genes (ACC, FASN, SCD1) |
| **SREBP-2** | Cellular sterol depletion | Cholesterol synthesis and LDLR |
| **ChREBP** | Glucose metabolites (xylulose 5-phosphate, glucose 6-phosphate) | Glycolytic and lipogenic genes (L-PK, ACC, FASN) |
| **FOXO1** | Insulin (represses via AKT phosphorylation) | Gluconeogenic genes |
| **CREB/CRTC2, PGC-1α** | Glucagon, cAMP, fasting | Gluconeogenic and mitochondrial genes |
| **PPARα** | Fatty acids, fasting (activated by fibrates) | Fatty acid oxidation and ketogenesis |
| **PPARγ** | Fatty acid derivatives (activated by thiazolidinediones) | Adipocyte differentiation, lipid storage, insulin sensitization |
| **LXR** | Oxysterols | Cholesterol efflux, SREBP-1c |
| **FXR** | Bile acids | Bile acid synthesis suppression, lipid and glucose regulation |
| **GR** | Cortisol | Gluconeogenic and proteolytic programs |
| **TR** | T3 | Metabolic rate, lipid metabolism |

---

### Disorders of Hormonal Metabolic Control

#### Diabetes Mellitus

| Feature | Type 1 | Type 2 |
| --- | --- | --- |
| Primary defect | Autoimmune β-cell destruction; absolute insulin deficiency | Insulin resistance with progressive relative insulin deficiency |
| Typical onset | Often childhood to young adulthood | Typically adult, increasingly younger |
| Ketoacidosis tendency | High | Lower (can occur under stress) |
| Insulin levels | Very low or undetectable | Initially normal or high, later reduced |
| Management | Insulin replacement | Lifestyle, metformin, GLP-1 agonists, SGLT2 inhibitors, others, insulin when needed |

**Pathophysiology of diabetic ketoacidosis (DKA):**

1. Insulin deficiency and glucagon excess → unrestrained lipolysis, high hepatic fatty acid oxidation, and ketogenesis.
2. Acetoacetate and β-hydroxybutyrate accumulate (both are acids), causing a high anion gap metabolic acidosis.
3. Hyperglycemia produces osmotic diuresis, dehydration, and electrolyte loss.
4. Treatment centers on fluids, insulin, potassium management, and treating the precipitating cause.

**Selective insulin resistance:** In insulin-resistant liver, insulin fails to suppress gluconeogenesis but continues to stimulate lipogenesis, producing both hyperglycemia and hypertriglyceridemia [mechanisms are debated and are an active research area].

#### Other Endocrine-Metabolic Disorders

| Disorder | Hormonal change | Metabolic consequences |
| --- | --- | --- |
| Cushing syndrome | ↑ Cortisol | Hyperglycemia, central obesity, muscle wasting |
| Addison disease | ↓ Cortisol (± aldosterone) | Hypoglycemia, fatigue, hypotension, hyperkalemia (if aldosterone low) |
| Acromegaly | ↑ GH/IGF-1 | Insulin resistance, hyperglycemia |
| Pheochromocytoma | ↑ Catecholamines | Hyperglycemia, hypertension |
| Insulinoma | ↑ Insulin (inappropriate) | Fasting hypoglycemia |
| Glucagonoma | ↑ Glucagon | Hyperglycemia, weight loss, necrolytic migratory erythema |
| Hypo- and hyperthyroidism | See thyroid section | Altered metabolic rate and lipid profile |

---

### Pharmacological Modulation of Hormonal Pathways

| Drug / class | Target | Mechanism and use |
| --- | --- | --- |
| Insulin and analogs | Insulin receptor | Replacement therapy (rapid-, short-, intermediate-, long-acting formulations) |
| Sulfonylureas | β-cell K_ATP channel (SUR1) | Close channel, stimulate insulin secretion regardless of glucose; hypoglycemia risk |
| Metformin | Hepatic gluconeogenesis, AMPK-related signaling | First-line type 2 diabetes drug; lowers hepatic glucose output |
| Thiazolidinediones | PPARγ | Insulin sensitizers; fluid retention and weight gain |
| GLP-1 receptor agonists | GLP-1R | Glucose-dependent insulin secretion, weight loss, cardiovascular benefit in some agents |
| DPP-4 inhibitors | DPP-4 | Prolong endogenous incretin action |
| SGLT2 inhibitors | Renal SGLT2 | Increase urinary glucose excretion; benefits in heart and kidney disease |
| Pramlintide | Amylin receptor | Adjunct in insulin-treated diabetes |
| Glucocorticoids | GR | Anti-inflammatory; cause hyperglycemia with chronic use |
| β-blockers | β-adrenergic receptors | Can blunt adrenergic warning symptoms of hypoglycemia |
| Methimazole, propylthiouracil | Thyroid peroxidase | Antithyroid therapy |
| Levothyroxine | Thyroid hormone receptors (as T4 prodrug) | Hypothyroidism replacement |
| Glucagon (and analogs) | Glucagon receptor | Rescue treatment for severe hypoglycemia |

---

### Experimental Approaches

| Technique | Application |
| --- | --- |
| **Oral glucose tolerance test (OGTT) and HbA1c** | Clinical assessment of glucose handling and long-term glycemia |
| **Hyperinsulinemic-euglycemic clamp** | Reference method for whole-body insulin sensitivity |
| Radioimmunoassay and ELISA for hormones | Quantifying insulin, C-peptide, glucagon, cortisol, TSH, and others |
| cAMP and Ca²⁺ reporters (FRET, luminescence) | Real-time measurement of second messenger dynamics |
| Phospho-specific immunoblotting (p-AKT, p-AMPK, p-ACC, p-HSL) | Pathway activation states |
| Isolated islet perifusion | Dynamics of biphasic insulin secretion |
| Stable isotope tracers (²H₂O, ¹³C-glucose, ¹³C-lactate) | In vivo flux through gluconeogenesis, glycogen synthesis, and lipogenesis |
| Tissue-specific knockout mice (Cre-lox) | Role of receptors and enzymes in individual organs |
| Continuous glucose monitoring | Ambulatory glucose dynamics |

---

### Worked Problems

**Problem 1: Why does a fasting individual not break down muscle glycogen to maintain blood glucose?**

Muscle lacks **glucose-6-phosphatase**, so glucose 6-phosphate from muscle glycogen cannot be dephosphorylated and exported as free glucose. It is used within the muscle for glycolysis. Liver glycogen (and later hepatic and renal gluconeogenesis) supplies blood glucose.

**Problem 2: Explain how glucagon and insulin oppose each other at the level of liver glycogen synthase.**

Glucagon activates PKA, which phosphorylates glycogen synthase (inactive form) and phosphorylase kinase (active form), and activates inhibitor-1 of PP1. Insulin activates AKT, which phosphorylates and inhibits GSK3 and promotes PP1 activity, leading to dephosphorylated (active) glycogen synthase and inactive phosphorylase.

**Problem 3: A patient on a nonselective β-blocker reports fewer warning symptoms during hypoglycemia. Why?**

Many early hypoglycemia symptoms (tremor, palpitations, anxiety) are produced by catecholamine action on β-adrenergic receptors. Blockade can mask these warning signs. Sweating, mediated by cholinergic sympathetic fibers, is typically preserved. β-blockade can also blunt the epinephrine-driven glycogenolysis and gluconeogenesis, which can slow recovery.

**Problem 4: Why does cholera toxin cause large cAMP increases?**

Cholera toxin ADP-ribosylates Gαs, locking it in an active GTP-bound state by inhibiting its intrinsic GTPase activity. Adenylyl cyclase remains stimulated, so cAMP accumulates and drives chloride and water secretion in intestinal epithelium. (Pertussis toxin ADP-ribosylates Gαi, which removes its inhibitory effect.)

**Problem 5: What is the effect of a sulfonylurea on a patient who has no functional β cells?**

Little to no effect, because sulfonylureas act by closing K_ATP channels in residual β cells to trigger insulin exocytosis. Without viable β cells, exogenous insulin is required.

**Problem 6: Predict the effect of a PDE3B inhibitor on adipocyte lipolysis.**

Inhibiting PDE3B prevents cAMP degradation, so PKA stays more active, phosphorylating HSL and perilipin and increasing lipolysis. It mimics the loss of insulin's antilipolytic effect.

**Problem 7: Why can hypothyroidism raise serum LDL cholesterol?**

Thyroid hormone upregulates hepatic LDL receptor expression (partly through SREBP-2) and promotes cholesterol conversion to bile acids. In hypothyroidism these processes slow, so LDL clearance falls and LDL-cholesterol rises.

---

### Conclusion

Hormonal control of metabolism couples a small set of endocrine signals to the key regulatory enzymes of carbohydrate, lipid, and protein metabolism. Insulin drives storage through the IRS–PI3K–AKT axis, whereas glucagon, catecholamines, cortisol, and growth hormone mobilize fuels through cAMP/PKA, Ca²⁺, and nuclear receptor pathways. Incretins, thyroid hormones, and adipokines add feed-forward, long-term, and energy-balance information. Intracellular sensors such as AMPK and mTORC1 integrate hormonal and nutrient signals, and transcription factors (SREBP, ChREBP, FOXO, PPAR, CREB) translate them into sustained changes in enzyme abundance. The resulting coordination across liver, muscle, adipose tissue, and brain maintains glucose homeostasis through feeding, fasting, exercise, and stress; failure of these systems underlies diabetes, obesity, and other endocrine-metabolic diseases and is the basis of many current therapies.

---

### Related Topics

- Insulin resistance, metabolic syndrome, and obesity pathophysiology
- Diabetes pharmacotherapy and incretin-based therapies
- Hypothalamic regulation of appetite and energy balance
- Adrenal and pituitary physiology (HPA, HPT axes)
- Lipoprotein metabolism and lipolysis regulation
- Glycogen metabolism and glycogen storage diseases
- Ketone body metabolism and ketoacidosis
- Brown adipose tissue and thermogenesis
- Exercise physiology and muscle metabolism
- AMPK, mTOR, and nutrient-sensing networks
- Circadian regulation of metabolism
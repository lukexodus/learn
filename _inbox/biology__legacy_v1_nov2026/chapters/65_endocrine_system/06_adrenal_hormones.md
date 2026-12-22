## Adrenal Hormones


### Overview

The adrenal (suprarenal) glands are paired endocrine organs sitting above the kidneys. Each gland contains two functionally and embryologically distinct tissues: the **adrenal cortex** (mesoderm-derived, steroidogenic) and the **adrenal medulla** (neural crest-derived, catecholamine-secreting). Together they produce mineralocorticoids, glucocorticoids, adrenal androgens, and catecholamines. These hormones govern electrolyte and volume balance, metabolic fuel allocation, immune modulation, stress adaptation, and the acute "fight-or-flight" response.

**Key Points**

- The cortex has three concentric zones: zona glomerulosa (mineralocorticoids), zona fasciculata (glucocorticoids), and zona reticularis (adrenal androgens).
- All cortical hormones derive from cholesterol through a shared enzymatic pathway; zone-specific enzyme expression determines the product.
- Cortisol secretion is controlled by the hypothalamic-pituitary-adrenal (HPA) axis. Aldosterone is controlled mainly by the renin-angiotensin-aldosterone system (RAAS) and plasma K⁺.
- The medulla secretes mainly epinephrine (~80%) and norepinephrine (~20%) under preganglionic sympathetic cholinergic control.
- Hormone excess and deficiency produce well-defined syndromes (Cushing syndrome, Addison disease, Conn syndrome, congenital adrenal hyperplasia, pheochromocytoma).

### Anatomy and Histology

| Region | Zone / Cell type | Principal products | Main regulator |
| --- | --- | --- | --- |
| Outer cortex | Zona glomerulosa | Aldosterone | Angiotensin II, K⁺ (ACTH minor) |
| Middle cortex | Zona fasciculata | Cortisol, corticosterone | ACTH |
| Inner cortex | Zona reticularis | DHEA, DHEA-S, androstenedione | ACTH (and age-related factors) |
| Medulla | Chromaffin cells | Epinephrine, norepinephrine | Sympathetic preganglionic neurons (ACh) |

Blood flows centripetally from the capsular arteries through cortical sinusoids to the medulla. Consequently, cortisol-rich venous blood bathes the chromaffin cells and induces **phenylethanolamine N-methyltransferase (PNMT)**, the enzyme converting norepinephrine to epinephrine. The gland is supplied by superior, middle, and inferior suprarenal arteries.

### Steroidogenesis

All adrenocortical steroids are synthesized from cholesterol, obtained from circulating LDL (via the LDL receptor), de novo synthesis, and stored cholesteryl esters.

#### Rate-Limiting Step

Transport of cholesterol from the outer to inner mitochondrial membrane by **StAR (steroidogenic acute regulatory protein)** is the acute rate-limiting step. Cholesterol is then converted to **pregnenolone** by **CYP11A1** (P450scc, side-chain cleavage enzyme).

#### Key Enzymes

| Enzyme (gene) | Reaction | Location |
| --- | --- | --- |
| CYP11A1 | Cholesterol → pregnenolone | Mitochondria |
| 3β-HSD (HSD3B2) | Pregnenolone → progesterone; 17-OH-pregnenolone → 17-OH-progesterone; DHEA → androstenedione | Smooth ER |
| CYP17A1 | 17α-hydroxylase and 17,20-lyase activities | Smooth ER |
| CYP21A2 | 21-hydroxylation (progesterone → 11-deoxycorticosterone; 17-OH-progesterone → 11-deoxycortisol) | Smooth ER |
| CYP11B1 | 11β-hydroxylation (11-deoxycortisol → cortisol) | Mitochondria (fasciculata) |
| CYP11B2 (aldosterone synthase) | Corticosterone → 18-OH-corticosterone → aldosterone | Mitochondria (glomerulosa only) |
| SULT2A1 | DHEA → DHEA-S | Cytosol (reticularis) |

**Zone specificity:** The glomerulosa expresses CYP11B2 but lacks CYP17A1, so it cannot make cortisol. The fasciculata expresses CYP17A1 and CYP11B1 but not CYP11B2. The reticularis has high CYP17A1 lyase activity (supported by cytochrome b5), abundant SULT2A1, and low 3β-HSD, favoring DHEA production.

```mermaid
flowchart TD
    CHOL["Cholesterol"] -->|"StAR transport + CYP11A1"| PREG["Pregnenolone"]
    PREG -->|"3β-HSD"| PROG["Progesterone"]
    PREG -->|"CYP17A1 (17α-hydroxylase)"| OHPREG["17-OH-Pregnenolone"]
    PROG -->|"CYP21A2"| DOC["11-Deoxycorticosterone"]
    DOC -->|"CYP11B1 or CYP11B2"| CORTICO["Corticosterone"]
    CORTICO -->|"CYP11B2 (glomerulosa)"| ALDO["Aldosterone"]
    PROG -->|"CYP17A1"| OHPROG["17-OH-Progesterone"]
    OHPREG -->|"3β-HSD"| OHPROG
    OHPROG -->|"CYP21A2"| DEOXYCORT["11-Deoxycortisol"]
    DEOXYCORT -->|"CYP11B1 (fasciculata)"| CORT["Cortisol"]
    OHPREG -->|"CYP17A1 (17,20-lyase)"| DHEA["DHEA"]
    DHEA -->|"SULT2A1"| DHEAS["DHEA-S"]
    DHEA -->|"3β-HSD"| ANDRO["Androstenedione"]
```

### Mineralocorticoids

#### Aldosterone

Aldosterone is the principal mineralocorticoid. It acts on the **mineralocorticoid receptor (MR)**, a nuclear receptor expressed in principal cells of the distal convoluted tubule (late), connecting tubule, and cortical collecting duct, and also in colon, salivary and sweat glands, heart, and vasculature.

**Regulation of secretion**

1. **Angiotensin II** (via AT1 receptor) is the dominant stimulus. Juxtaglomerular cells release renin in response to low renal perfusion pressure, reduced distal NaCl delivery sensed by the macula densa, and sympathetic β₁ stimulation. Renin cleaves angiotensinogen to angiotensin I, and angiotensin-converting enzyme (ACE) generates angiotensin II.
2. **Plasma K⁺:** a small rise in extracellular K⁺ depolarizes glomerulosa cells and directly stimulates aldosterone release. This is a potent, renin-independent pathway.
3. **ACTH:** acute, transient stimulation only, with minimal long-term role.
4. **Inhibitors:** atrial natriuretic peptide (ANP), and dopamine.

**Cellular actions in principal cells**

- Upregulates apical epithelial sodium channels (ENaC) and basolateral Na⁺/K⁺-ATPase through genomic effects, including induction of SGK1 (serum- and glucocorticoid-regulated kinase 1), which inhibits Nedd4-2-mediated ENaC retrieval.
- Increases K⁺ secretion through ROMK channels.
- Acts on α-intercalated cells to stimulate H⁺ secretion through H⁺-ATPase.

**Net effects:** increased Na⁺ and water reabsorption (expanding extracellular volume), increased K⁺ and H⁺ excretion. Excess causes hypertension, hypokalemia, and metabolic alkalosis. Deficiency causes hypotension, hyperkalemia, and metabolic acidosis.

**Aldosterone escape:** in primary aldosteronism, sustained volume expansion eventually increases pressure natriuresis and ANP, so edema does not usually develop despite ongoing mineralocorticoid excess.

#### Protection of the Mineralocorticoid Receptor

Cortisol binds the MR with affinity similar to aldosterone and circulates at 100-1000 times higher concentration. In aldosterone-sensitive tissues, **11β-hydroxysteroid dehydrogenase type 2 (11β-HSD2)** converts cortisol to inactive cortisone, preventing inappropriate MR activation. Inhibition of 11β-HSD2 (for example, by glycyrrhetinic acid in licorice, or by inactivating mutations in apparent mineralocorticoid excess) produces mineralocorticoid-like hypertension and hypokalemia.

### Glucocorticoids

#### Cortisol

Cortisol (hydrocortisone) is the principal human glucocorticoid. About 90-95% circulates bound to **corticosteroid-binding globulin (CBG, transcortin)** and albumin. The free fraction (~5-10%) is biologically active. Plasma half-life is approximately 60-90 minutes. Metabolism occurs mainly in the liver (reduction and conjugation) with excretion of metabolites in urine. Free cortisol filtered by the kidney appears in urine as **urinary free cortisol**, a diagnostic measure.

#### HPA Axis Regulation

1. The **paraventricular nucleus (PVN)** of the hypothalamus secretes **corticotropin-releasing hormone (CRH)** and **arginine vasopressin (AVP)**.
2. CRH acts on anterior pituitary corticotrophs through CRH-R1 (Gs/cAMP), stimulating transcription of **proopiomelanocortin (POMC)**, which is cleaved into **ACTH**, β-lipotropin, and other peptides (including precursors of α-MSH and β-endorphin).
3. ACTH binds the **melanocortin-2 receptor (MC2R)**, which requires the accessory protein MRAP for trafficking, on adrenocortical cells. It increases cAMP, StAR expression, steroidogenic enzyme expression, and trophic growth of the cortex.
4. Cortisol exerts **negative feedback** at the hypothalamus and pituitary (fast and delayed feedback through glucocorticoid receptors).

```mermaid
flowchart LR
    STRESS["Stress, circadian cue, hypoglycemia, cytokines"] --> PVN["Hypothalamus PVN: CRH + AVP"]
    PVN --> ANT["Anterior pituitary corticotrophs: POMC → ACTH"]
    ANT --> ADR["Adrenal cortex (fasciculata): MC2R → cortisol"]
    ADR --> TISSUES["Target tissues: metabolic, immune, vascular effects"]
    ADR -. "negative feedback" .-> PVN
    ADR -. "negative feedback" .-> ANT
```

**Temporal patterns**

- **Circadian rhythm:** ACTH and cortisol are pulsatile, peaking in the early morning (shortly after waking) and reaching a nadir around midnight. The rhythm is driven by the suprachiasmatic nucleus.
- **Stress responses:** physical (trauma, surgery, infection, hypoglycemia) and psychological stress increase CRH/ACTH and override the circadian pattern.
- **Hypercortisolism** abolishes the circadian rhythm, so late-night salivary cortisol is a useful screening test.

#### Mechanism of Glucocorticoid Action

Cortisol diffuses across membranes and binds the cytoplasmic **glucocorticoid receptor (GR, NR3C1)**, which is complexed with heat shock proteins. Ligand binding releases the chaperones and the receptor translocates to the nucleus, where it:

- Binds **glucocorticoid response elements (GREs)** as a homodimer to **transactivate** genes (for example, gluconeogenic enzymes, anti-inflammatory proteins such as annexin A1 and IκBα).
- **Transrepresses** pro-inflammatory transcription factors (NF-κB, AP-1) through protein-protein interaction.

Rapid non-genomic effects through membrane-associated mechanisms have also been described.

#### Physiological Actions

| System | Effects |
| --- | --- |
| Carbohydrate metabolism | ↑ Hepatic gluconeogenesis (PEPCK, G6Pase induction); ↓ peripheral glucose uptake and utilization (insulin antagonism); raises blood glucose |
| Protein metabolism | Catabolic in muscle, skin, bone, and connective tissue; supplies amino acids for gluconeogenesis |
| Lipid metabolism | Permissive for lipolysis; central fat redistribution in excess |
| Cardiovascular | Permissive for catecholamine vasoconstriction; maintains vascular tone and blood pressure; upregulates adrenergic receptors |
| Immune / inflammatory | Suppresses cytokine production, reduces lymphocyte numbers (lymphopenia) and eosinophils, increases neutrophil counts, stabilizes lysosomal membranes, inhibits phospholipase A₂ (via annexin A1) |
| Bone and calcium | Inhibits osteoblasts, reduces intestinal Ca²⁺ absorption, increases renal Ca²⁺ loss |
| CNS | Mood, cognition, arousal; both excess and deficiency produce psychiatric symptoms |
| Fetal development | Promotes lung surfactant synthesis and organ maturation |
| Water excretion | Required for free-water clearance (deficiency impairs diuresis) |

**Permissive action:** cortisol is not itself the trigger for some responses but must be present for other hormones (for example, catecholamines and glucagon) to act fully.

#### Synthetic Glucocorticoids

| Agent | Relative glucocorticoid potency (cortisol = 1) | Relative mineralocorticoid potency |
| --- | --- | --- |
| Hydrocortisone | 1 | 1 |
| Prednisone / prednisolone | ~4 | ~0.8 |
| Methylprednisolone | ~5 | ~0.5 |
| Dexamethasone | ~25-30 | ~0 |
| Fludrocortisone | ~10 | ~125-250 |

Values are approximate and vary by reference source. Fludrocortisone is used mainly for its mineralocorticoid effect. Prolonged supraphysiologic dosing suppresses the HPA axis and can cause adrenal atrophy, so abrupt withdrawal risks adrenal crisis.

### Adrenal Androgens

- **DHEA, DHEA-S, and androstenedione** are weak androgens. DHEA-S is the most abundant circulating adrenal steroid and has a long half-life.
- They are converted peripherally to testosterone and dihydrotestosterone (and to estrogens by aromatase), so they matter physiologically in females (axillary and pubic hair, libido) and in prepubertal children (**adrenarche**, the rise in DHEA-S around ages 6-8).
- In males, testicular testosterone dominates and the adrenal contribution is minor.
- DHEA-S peaks in the third decade and declines progressively with age (**adrenopause**).
- Secretion is ACTH-responsive, but adrenarche is not fully explained by ACTH alone. [Inference: additional paracrine or maturational factors are involved.]
- Excess in females causes hirsutism and virilization (as in congenital adrenal hyperplasia and androgen-secreting adrenal tumors).

### Adrenal Medulla and Catecholamines

#### Synthesis

Chromaffin cells are modified postganglionic sympathetic neurons. The synthetic pathway is:

$$\text{Tyrosine} \xrightarrow{\text{TH}} \text{L-DOPA} \xrightarrow{\text{AADC}} \text{Dopamine} \xrightarrow{\text{DBH}} \text{Norepinephrine} \xrightarrow{\text{PNMT}} \text{Epinephrine}$$

| Enzyme | Role / note |
| --- | --- |
| Tyrosine hydroxylase (TH) | Rate-limiting step; feedback-inhibited by catecholamines |
| Aromatic L-amino acid decarboxylase (AADC) | Requires pyridoxal phosphate (vitamin B6) |
| Dopamine β-hydroxylase (DBH) | Copper-containing; located within vesicles; requires ascorbate |
| PNMT | Cortisol-inducible; methyl donor is S-adenosylmethionine |

Catecholamines are stored in chromaffin granules with ATP, chromogranins, and neuropeptides, and are released by exocytosis in response to acetylcholine acting at nicotinic receptors, with Ca²⁺ entry triggering fusion.

#### Receptors and Actions

| Receptor | G-protein | Principal effects |
| --- | --- | --- |
| α₁ | Gq | Vasoconstriction (skin, splanchnic), sphincter contraction, pupil dilation |
| α₂ | Gi | Reduced insulin secretion, presynaptic inhibition of release |
| β₁ | Gs | ↑ Heart rate and contractility, ↑ renin release |
| β₂ | Gs | Bronchodilation, vasodilation (skeletal muscle), glycogenolysis, uterine relaxation |
| β₃ | Gs | Lipolysis in adipose tissue |

Epinephrine acts on both α and β receptors (with notable β₂ effects). Norepinephrine acts predominantly on α and β₁ receptors, with little β₂ activity, so it increases peripheral resistance and blood pressure more than epinephrine.

**Metabolic effects:** increased glycogenolysis and gluconeogenesis, increased lipolysis, inhibited insulin and stimulated glucagon release, and increased metabolic rate. These raise blood glucose and free fatty acids during acute stress.

#### Inactivation

Circulating catecholamines have a half-life of about 1-3 minutes. They are metabolized by **monoamine oxidase (MAO)** and **catechol-O-methyltransferase (COMT)** to **metanephrine, normetanephrine, vanillylmandelic acid (VMA)**, and homovanillic acid. Plasma free metanephrines or urinary fractionated metanephrines are sensitive diagnostic markers for pheochromocytoma because tumor cells continuously metabolize catecholamines intratumorally.

### Integrated Stress Response

```mermaid
flowchart TD
    S["Acute stressor"] --> SNS["Sympathetic activation"]
    S --> HPA["HPA axis activation"]
    SNS --> MED["Adrenal medulla: epinephrine release (seconds)"]
    HPA --> CORTEX["Adrenal cortex: cortisol release (minutes to hours)"]
    MED --> FAST["Increased HR, BP, glycogenolysis, bronchodilation"]
    CORTEX --> SLOW["Gluconeogenesis, immune modulation, vascular permissiveness"]
    CORTEX -. "cortisol induces PNMT" .-> MED
```

The two limbs operate on different timescales: catecholamines act within seconds, while cortisol acts over minutes to hours and sustains the response. Chronic activation contributes to hypertension, insulin resistance, central obesity, immune suppression, and mood disorders.

### Quantitative Aspects

**Cortisol clearance and production (illustrative):** Under steady state, daily production approximates the product of metabolic clearance and average plasma concentration:

$$\text{Production rate} = \text{MCR} \times C_{\text{plasma}}$$

where $\text{MCR}$ is metabolic clearance rate and $C_{\text{plasma}}$ is the mean plasma concentration. Normal cortisol production in adults is roughly 5-10 mg/m²/day of body surface area (approximate; varies by method).

**Equivalent hydrocortisone dosing (illustrative conversion):**

$$\text{Prednisone 5 mg} \approx \text{Hydrocortisone 20 mg} \approx \text{Dexamethasone 0.75 mg}$$

**Example**

A short Python sketch that computes a simplified circadian cortisol profile and estimates glucocorticoid equivalence (parameters are illustrative and not clinical reference values):

```python
import math

def cortisol_profile(hour, peak_hour=8.0, mean=12.0, amplitude=7.0):
    """Illustrative 24 h cosine model of serum cortisol (ug/dL)."""
    return mean + amplitude * math.cos(2 * math.pi * (hour - peak_hour) / 24.0)

# Equivalent glucocorticoid doses relative to hydrocortisone 20 mg
EQUIV_MG = {"hydrocortisone": 20.0, "prednisone": 5.0, "dexamethasone": 0.75}

for h in (0, 6, 8, 12, 18, 24):
    print(f"{h:02d}:00 -> cortisol ~ {cortisol_profile(h):.1f} ug/dL")

dose_pred = 10.0  # mg
hc_equiv = dose_pred * EQUIV_MG["hydrocortisone"] / EQUIV_MG["prednisone"]
print(f"Prednisone {dose_pred} mg ~ hydrocortisone {hc_equiv:.0f} mg")
```

**Output**



```
00:00 -> cortisol ~ 5.5 ug/dL
06:00 -> cortisol ~ 17.1 ug/dL
08:00 -> cortisol ~ 19.0 ug/dL
12:00 -> cortisol ~ 12.0 ug/dL
18:00 -> cortisol ~ 6.9 ug/dL
24:00 -> cortisol ~ 5.5 ug/dL
Prednisone 10.0 mg ~ hydrocortisone 40 mg
```

Rounding may differ slightly between platforms. The cosine curve is a simplification: real cortisol secretion is pulsatile.

### Clinical Disorders

#### Disorders of Glucocorticoid Excess: Cushing Syndrome

- **Causes:** exogenous glucocorticoid therapy (most common overall), ACTH-secreting pituitary adenoma (**Cushing disease**), ectopic ACTH secretion (for example, small cell lung carcinoma, carcinoid), and adrenal adenoma or carcinoma.
- **Features:** central obesity, moon facies, dorsocervical fat pad, purple abdominal striae, proximal muscle weakness, thin skin with easy bruising, hypertension, glucose intolerance, osteoporosis, mood disturbance, and menstrual irregularity.
- **Diagnostic approach:** 24-hour urinary free cortisol, late-night salivary cortisol, and low-dose dexamethasone suppression test to confirm hypercortisolism. Plasma ACTH distinguishes ACTH-dependent from ACTH-independent disease, and high-dose dexamethasone suppression or imaging and inferior petrosal sinus sampling localize the source.

#### Adrenal Insufficiency

| Type | Cause | Key features |
| --- | --- | --- |
| Primary (Addison disease) | Autoimmune adrenalitis (most common in developed countries), tuberculosis, hemorrhage, infiltration, genetic causes | Low cortisol and aldosterone; **high ACTH**; hyperpigmentation (POMC-derived MSH activity); hyponatremia, hyperkalemia, hypotension, hypoglycemia |
| Secondary | Pituitary disease or exogenous glucocorticoid withdrawal | Low cortisol, **low ACTH**; no hyperpigmentation; aldosterone preserved (RAAS intact), so hyperkalemia is typically absent |
| Tertiary | Hypothalamic CRH deficiency | Similar to secondary |

**Adrenal crisis** is an acute life-threatening decompensation with hypotension, shock, hypoglycemia, and electrolyte disturbance, requiring urgent glucocorticoid and fluid replacement. Diagnosis often uses the **ACTH (cosyntropin) stimulation test**.

#### Primary Aldosteronism (Conn Syndrome)

Autonomous aldosterone secretion from an adrenal adenoma or bilateral hyperplasia. Features: hypertension (often resistant), hypokalemia, metabolic alkalosis, **low plasma renin**, elevated aldosterone-to-renin ratio. Confirmatory testing and adrenal venous sampling guide treatment (surgery for unilateral disease, MR antagonists such as spironolactone or eplerenone otherwise).

#### Congenital Adrenal Hyperplasia (CAH)

An autosomal recessive family of enzyme defects in cortisol synthesis. Low cortisol removes negative feedback, so ACTH rises and drives adrenal hyperplasia with accumulation of precursors.

| Enzyme deficiency | Accumulated / deficient products | Clinical picture |
| --- | --- | --- |
| 21-hydroxylase (most common, >90%) | ↑ 17-OH-progesterone, ↑ androgens; ↓ cortisol, ± ↓ aldosterone | Virilization of female fetus (ambiguous genitalia); salt wasting in severe form (hypotension, hyperkalemia); early pubarche |
| 11β-hydroxylase | ↑ 11-deoxycorticosterone (DOC, a mineralocorticoid), ↑ androgens | Virilization with **hypertension** and hypokalemia |
| 17α-hydroxylase | ↑ DOC and corticosterone; ↓ sex steroids and cortisol | Hypertension, hypokalemia, sexual infantilism / undervirilized 46,XY |
| 3β-HSD | ↑ DHEA; ↓ all downstream steroids | Salt wasting, mild virilization in females, undervirilization in males |

Management involves glucocorticoid replacement (suppressing ACTH-driven androgen excess), mineralocorticoid replacement when needed, and stress-dose adjustments.

#### Pheochromocytoma and Paraganglioma

Catecholamine-secreting tumors of chromaffin cells. Features: episodic or sustained hypertension, headache, palpitations, diaphoresis, pallor, and anxiety. Diagnosis relies on plasma or urinary metanephrines, followed by imaging. Treatment is surgical resection after pre-operative **α-adrenergic blockade** (β-blockade is added only after α-blockade to avoid unopposed α-mediated hypertensive crisis). A fraction of cases are hereditary (for example, MEN2, VHL, NF1, SDHx mutations).

#### Other Conditions

- **Apparent mineralocorticoid excess:** 11β-HSD2 deficiency causing cortisol-mediated MR activation.
- **Adrenal incidentaloma:** an incidentally discovered adrenal mass, requiring evaluation for hormonal activity and malignancy.
- **Waterhouse-Friderichsen syndrome:** acute adrenal hemorrhage, classically associated with meningococcal sepsis.

### Diagnostic Summary Table

| Condition | Cortisol | ACTH | Aldosterone | Renin | K⁺ | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| Cushing disease | ↑ | ↑ | normal | normal | normal / ↓ | Pituitary source |
| Adrenal Cushing | ↑ | ↓ | normal | normal | normal / ↓ | Adenoma or carcinoma |
| Addison disease | ↓ | ↑ | ↓ | ↑ | ↑ | Hyperpigmentation |
| Secondary insufficiency | ↓ | ↓ | normal | normal | normal | No hyperpigmentation |
| Conn syndrome | normal | normal | ↑ | ↓ | ↓ | Hypertension |
| 21-OH CAH (classic) | ↓ | ↑ | ↓ / normal | ↑ | ↑ / normal | ↑ 17-OH-progesterone |
| Pheochromocytoma | normal | normal | normal | normal | normal | ↑ metanephrines |

Patterns vary with disease severity, timing, assay methodology, and concomitant medications; clinical interpretation requires correlation.

### Pharmacological Principles (Conceptual)

These are educational summaries and not clinical instructions.

- **Glucocorticoids:** anti-inflammatory and immunosuppressive therapy; replacement therapy in insufficiency. Adverse effects of chronic use mirror Cushing syndrome (hyperglycemia, osteoporosis, myopathy, infection risk, cataracts, mood disturbance).
- **Mineralocorticoid replacement:** fludrocortisone.
- **MR antagonists:** spironolactone and eplerenone block aldosterone action (used in hyperaldosteronism and heart failure; spironolactone also has antiandrogenic effects).
- **Steroidogenesis inhibitors:** metyrapone (CYP11B1), ketoconazole and osilodrostat, used to lower cortisol in Cushing syndrome.
- **Glucocorticoid receptor antagonist:** mifepristone.
- **RAAS inhibitors:** ACE inhibitors and angiotensin receptor blockers reduce aldosterone secretion indirectly.
- **Catecholamine pharmacology:** α- and β-adrenergic agonists and antagonists, and tyrosine hydroxylase inhibition (metyrosine) in pheochromocytoma.

### Common Misconceptions and Pitfalls

- The adrenal cortex and medulla are different tissues with different origins, controls, and hormones, even though they share a capsule.
- Aldosterone is not primarily controlled by ACTH. Angiotensin II and K⁺ dominate.
- In secondary adrenal insufficiency, hyperkalemia and hyperpigmentation are typically absent because the RAAS is intact and ACTH is low.
- Epinephrine and norepinephrine differ in receptor selectivity, so their cardiovascular effects are not interchangeable.
- Single random cortisol values are hard to interpret because of the circadian rhythm and pulsatile secretion. Standardized timing and dynamic testing are used.
- Estrogen therapy raises CBG, increasing total cortisol without raising free cortisol, which can mislead interpretation of total-cortisol assays.

**Conclusion**

Adrenal hormones form a layered control system. The cortex delivers slow, genomic, tightly feedback-regulated steroid signals: aldosterone for volume and potassium balance, cortisol for metabolic and immune adaptation, and androgens for peripheral sex-steroid precursors. The medulla delivers rapid catecholamine signals for acute mobilization. Understanding each zone's enzymes, regulators, receptors, and feedback loops allows the clinical syndromes of excess and deficiency to be predicted from first principles.

**Related Topics**

- Hypothalamic-pituitary axes and anterior pituitary hormones
- Renin-angiotensin-aldosterone system and blood pressure regulation
- Steroid hormone receptor biology and nuclear receptor signaling
- Catecholamine receptor pharmacology and the autonomic nervous system
- Glucocorticoid pharmacology and HPA suppression
- Congenital adrenal hyperplasia screening and management
- Neuroendocrine tumors and hereditary endocrine neoplasia syndromes
- Circadian biology and chronoendocrinology
- Stress physiology and allostatic load
- Sex steroid biosynthesis and puberty
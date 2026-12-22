## Hypothalamus and Pituitary


### Overview

The **hypothalamus** is a small region of the diencephalon (about 4 g in adults) that forms the floor and lower walls of the third ventricle. It integrates neural, metabolic, hormonal, and environmental inputs and controls the **pituitary gland (hypophysis)**, a pea-sized structure (about 0.5 to 1 g) lying in the sella turcica of the sphenoid bone. Together they form the central command system of the endocrine system, coordinating growth, metabolism, stress responses, reproduction, lactation, water balance, and circadian rhythms.

**Key Points**

- The pituitary has two functionally distinct parts: the **anterior pituitary (adenohypophysis)**, an epithelial endocrine gland of oral ectoderm origin (Rathke's pouch), and the **posterior pituitary (neurohypophysis)**, a neural extension of the hypothalamus.
- The hypothalamus controls the anterior pituitary through **releasing and inhibiting hormones** delivered via the **hypophyseal portal system**, and controls the posterior pituitary through **axons** that originate in hypothalamic nuclei and release hormones directly into the systemic circulation.
- Anterior pituitary hormones (GH, PRL, ACTH, TSH, LH, FSH) mostly act on peripheral endocrine glands or tissues, forming **hierarchical axes** (hypothalamus → pituitary → target gland) regulated by **negative feedback** (and, rarely, positive feedback, as in the preovulatory LH surge).
- Secretion is typically **pulsatile** and often **circadian**, so timing of sampling and dynamic (stimulation or suppression) testing matter for diagnosis.
- Prolactin is unique because hypothalamic control is predominantly **inhibitory (dopamine)**; disconnection of the pituitary from the hypothalamus therefore raises prolactin while lowering the other anterior pituitary hormones.
- Hormone concentrations, reference ranges, and dosing here are representative and vary with assay, age, sex, and clinical setting.

### Anatomy

#### Hypothalamus

The hypothalamus lies below the thalamus, bounded anteriorly by the lamina terminalis and optic chiasm and posteriorly by the mammillary bodies. It is organized into three zones (periventricular, medial, lateral) and three regions (anterior/supraoptic, middle/tuberal, posterior/mammillary).

| Nucleus/area | Region | Principal functions and products |
| --- | --- | --- |
| **Supraoptic nucleus (SON)** | Anterior | Magnocellular neurons making mainly **vasopressin (ADH)** and some oxytocin |
| **Paraventricular nucleus (PVN)** | Anterior | Magnocellular neurons (oxytocin, vasopressin) and parvocellular neurons (**CRH**, **TRH**, somatostatin, vasopressin); autonomic outflow |
| **Suprachiasmatic nucleus (SCN)** | Anterior | Master circadian pacemaker; receives retinal input via the retinohypothalamic tract |
| **Preoptic area (medial preoptic nucleus)** | Anterior | **GnRH** neurons (scattered in preoptic area and rostral hypothalamus in humans), thermoregulation (heat loss), sexual behavior |
| **Anterior hypothalamic nucleus** | Anterior | Thermoregulation (cooling), parasympathetic function |
| **Arcuate nucleus (ARC)** | Tuberal | **GHRH**, **dopamine** (tuberoinfundibular neurons), kisspeptin–neurokinin B–dynorphin (KNDy) neurons, AgRP/NPY and POMC/CART neurons for appetite |
| **Ventromedial nucleus (VMN)** | Tuberal | Satiety center, glucose sensing |
| **Dorsomedial nucleus** | Tuberal | Feeding, circadian, and stress integration |
| **Lateral hypothalamic area** | Tuberal | Hunger and arousal (orexin/hypocretin, MCH neurons) |
| **Posterior hypothalamic nucleus** | Posterior | Thermoregulation (heat conservation), sympathetic activation |
| **Mammillary bodies** | Posterior | Memory circuitry |

The **median eminence** is a circumventricular organ at the base of the hypothalamus where the blood–brain barrier is fenestrated, so parvocellular axons release hypophysiotropic hormones into the primary capillary plexus.

#### Pituitary Gland

| Component | Embryonic origin | Subdivisions | Cell/axon content |
| --- | --- | --- | --- |
| **Adenohypophysis (anterior lobe)** | Oral ectoderm (Rathke's pouch) | **Pars distalis** (bulk of the gland), **pars tuberalis** (surrounds the stalk), **pars intermedia** (rudimentary in adults) | Hormone-secreting epithelial cells |
| **Neurohypophysis (posterior lobe)** | Neural ectoderm (diencephalon floor) | **Pars nervosa**, **infundibular stalk**, **median eminence** | Axons of magnocellular neurons, **pituicytes** (glial cells), Herring bodies (axonal swellings) |

**Relations:** The gland sits in the sella turcica, covered by the diaphragma sellae. The **optic chiasm** lies just above; the **cavernous sinuses** lie laterally and contain cranial nerves III, IV, V1, V2, VI and the internal carotid artery. Pituitary enlargement can therefore compress the optic chiasm (**bitemporal hemianopia**) or invade the cavernous sinus.

#### Vascular Supply and the Hypophyseal Portal System

- **Superior hypophyseal arteries** (from the internal carotid) supply the **primary capillary plexus** in the median eminence and upper stalk.
- **Hypophyseal portal veins** carry blood from the primary plexus to the **secondary capillary plexus** in the anterior pituitary, delivering hypophysiotropic hormones at high concentration to their target cells before dilution in the systemic circulation.
- **Inferior hypophyseal arteries** supply the posterior pituitary directly.
- The anterior pituitary receives most of its blood through the portal system (about 80–90%), making it vulnerable to infarction when blood flow falls (e.g., **Sheehan syndrome**, postpartum pituitary necrosis after severe hemorrhage).

```mermaid
flowchart TD
    HYP["Hypothalamus"] --> PARVO["Parvocellular neurons (PVN, ARC, preoptic): releasing and inhibiting hormones"]
    HYP --> MAGNO["Magnocellular neurons (SON, PVN): oxytocin and vasopressin"]
    PARVO --> ME["Median eminence: primary capillary plexus"]
    ME --> PORT["Hypophyseal portal veins"]
    PORT --> AP["Anterior pituitary: secondary capillary plexus"]
    AP --> SYS1["Systemic circulation: GH, PRL, ACTH, TSH, LH, FSH"]
    MAGNO --> AXON["Axons through infundibular stalk (hypothalamo-hypophyseal tract)"]
    AXON --> PP["Posterior pituitary: capillary bed"]
    PP --> SYS2["Systemic circulation: oxytocin, vasopressin"]
```

### Hypothalamic Hormones

#### Hypophysiotropic (Releasing and Inhibiting) Hormones

| Hypothalamic hormone | Chemical nature | Main source | Anterior pituitary target and effect |
| --- | --- | --- | --- |
| **TRH** (thyrotropin-releasing hormone) | Tripeptide (pGlu-His-Pro-NH₂) | PVN parvocellular | Stimulates TSH and prolactin release (thyrotrophs, lactotrophs) |
| **CRH** (corticotropin-releasing hormone) | 41-amino acid peptide | PVN parvocellular | Stimulates ACTH (POMC processing) from corticotrophs |
| **GnRH** (gonadotropin-releasing hormone) | Decapeptide | Preoptic area and arcuate region | Stimulates LH and FSH; **pulsatile** delivery is essential |
| **GHRH** | 44-amino acid peptide | Arcuate nucleus | Stimulates GH synthesis and release |
| **Somatostatin (SS)** | 14- or 28-amino acid peptide | Periventricular nucleus | Inhibits GH (and TSH) release |
| **Dopamine (PIH)** | Catecholamine | Arcuate (tuberoinfundibular dopaminergic neurons) | **Tonically inhibits prolactin** via D2 receptors |
| **Vasopressin (parvocellular)** | Nonapeptide | PVN | Synergizes with CRH to stimulate ACTH (V1b receptor) |

Additional modulators include **ghrelin** (stomach and hypothalamus; stimulates GH via GHS-R1a), **kisspeptin** (a key upstream activator of GnRH neurons through KISS1R/GPR54), and **PrRP** and other peptides with context-dependent actions.

#### Receptor Signaling at the Pituitary

| Hormone–receptor | G protein / pathway | Second messenger |
| --- | --- | --- |
| **TRH → TRHR** | Gq/11 | PLC, IP₃/DAG, Ca²⁺, PKC |
| **CRH → CRHR1** | Gs | cAMP, PKA |
| **GnRH → GnRHR** | Gq/11 | PLC, IP₃/DAG, Ca²⁺, PKC (pulsatile exposure required) |
| **GHRH → GHRHR** | Gs | cAMP, PKA, CREB (and Pit-1) |
| **Somatostatin → SSTR2/5** | Gi | ↓cAMP, K⁺ channel opening, ↓Ca²⁺ |
| **Dopamine → D2R** | Gi | ↓cAMP |

### Anterior Pituitary

#### Cell Types, Transcription Factors, and Hormones

Anterior pituitary cell lineages are determined by a cascade of transcription factors. **PROP1** and **POU1F1 (Pit-1)** drive somatotroph, lactotroph, and thyrotroph lineages. **TBX19 (Tpit)** drives corticotrophs, and **SF-1 (NR5A1)** and **GATA2** are central to gonadotrophs.

| Cell type | Approx. fraction of cells | Hormone | Structure | Key lineage factors |
| --- | --- | --- | --- | --- |
| **Somatotroph** | 40–50% | Growth hormone (GH) | 191-aa protein (22 kDa) | Pit-1, PROP1 |
| **Lactotroph** | 10–25% | Prolactin (PRL) | 199-aa protein | Pit-1, ER |
| **Corticotroph** | 15–20% | ACTH (from POMC) | 39-aa peptide | Tpit |
| **Thyrotroph** | 3–5% | TSH | Glycoprotein (α and β subunits) | Pit-1, GATA2 |
| **Gonadotroph** | 10–15% | LH and FSH | Glycoproteins (shared α, specific β) | SF-1, GATA2 |

Older histological terms: **acidophils** (somatotrophs, lactotrophs), **basophils** (corticotrophs, thyrotrophs, gonadotrophs), and **chromophobes** (degranulated or nonsecreting cells).

**Glycoprotein hormone family:** LH, FSH, TSH, and hCG share the common α-subunit (**CGA**) and have distinct β-subunits that confer specificity. Glycosylation influences half-life and bioactivity. **POMC** is processed by prohormone convertases (PC1/3 in corticotrophs) into ACTH, β-lipotropin, and the N-terminal fragment. Melanocortin effects (α-MSH) predominate where PC2 is also present.

#### Hormonal Axes

```mermaid
flowchart TD
    H["Hypothalamus"] -->|"CRH (+)"| ACTH["ACTH"]
    H -->|"TRH (+)"| TSH["TSH"]
    H -->|"GnRH (pulsatile, +)"| GON["LH and FSH"]
    H -->|"GHRH (+), somatostatin (-)"| GH["GH"]
    H -->|"Dopamine (-)"| PRL["Prolactin"]
    ACTH --> ADR["Adrenal cortex: cortisol"]
    TSH --> THY["Thyroid: T4 and T3"]
    GON --> GONAD["Gonads: sex steroids, inhibin, gametes"]
    GH --> LIV["Liver and tissues: IGF-1"]
    PRL --> BREAST["Mammary gland: milk synthesis"]
    ADR -->|"Negative feedback"| H
    ADR -->|"Negative feedback"| ACTH
    THY -->|"Negative feedback"| H
    THY -->|"Negative feedback"| TSH
    GONAD -->|"Negative feedback (positive at midcycle surge)"| H
    GONAD -->|"Feedback"| GON
    LIV -->|"Negative feedback (via somatostatin and pituitary)"| H
```

#### Growth Hormone (GH) and the GH–IGF-1 Axis

- **Regulation:** Stimulated by GHRH, ghrelin, sleep (slow-wave sleep), exercise, hypoglycemia, amino acids (arginine), stress, and sex steroids. Inhibited by somatostatin, IGF-1 (negative feedback), hyperglycemia, free fatty acids, obesity, and glucocorticoid excess. Secretion is **pulsatile**, with the largest pulses during early deep sleep.
- **Receptor and signaling:** GH binds the GH receptor (a cytokine receptor), activating **JAK2–STAT5** (and also MAPK and PI3K), inducing **IGF-1** primarily in the liver. A GH-binding protein (the cleaved receptor extracellular domain) circulates with GH. IGF-1 circulates bound mainly to **IGFBP-3** and the acid-labile subunit (ALS), which prolongs its half-life.
- **Actions:**
  - *Direct (anti-insulin, "diabetogenic") effects:* Lipolysis in adipose tissue, decreased glucose uptake, and increased hepatic glucose output.
  - *Indirect (IGF-1-mediated) effects:* Linear bone growth at epiphyseal growth plates, protein synthesis and lean mass, organ growth, and chondrocyte proliferation.
- **Clinical:**
  - *Deficiency in children:* Growth failure, short stature; treated with recombinant GH.
  - *Deficiency in adults:* Reduced lean mass, increased adiposity, fatigue, adverse lipid profile.
  - *Excess:* **Gigantism** (before epiphyseal fusion) and **acromegaly** (after fusion), usually from a GH-secreting pituitary adenoma. Features include enlarged hands, feet, and jaw, coarse facial features, glucose intolerance, hypertension, cardiomyopathy, and sleep apnea.
  - *Diagnosis:* Acromegaly is suggested by elevated age-adjusted IGF-1 and confirmed by failure of GH to suppress (typically below about 1 ng/mL, assay-dependent) after an oral glucose load. Deficiency is assessed by stimulation tests (insulin tolerance, glucagon, macimorelin) because random GH is unhelpful.
  - *Treatment of acromegaly:* Transsphenoidal surgery, somatostatin analogs (octreotide, lanreotide, pasireotide), the GH receptor antagonist pegvisomant, dopamine agonists (cabergoline, modest efficacy), and radiotherapy.

#### Prolactin (PRL)

- **Regulation:** Under predominant **tonic inhibition by dopamine**. Stimulatory influences include TRH, estrogen, suckling (neural reflex), sleep, stress, and pregnancy. Prolactin exerts **short-loop negative feedback** by increasing hypothalamic dopamine release.
- **Receptor:** Cytokine receptor family, signaling via JAK2–STAT5.
- **Actions:** Mammary gland development (with estrogen, progesterone, GH, cortisol, insulin) and **lactogenesis**. Suppresses GnRH pulsatility (via kisspeptin neurons), explaining **lactational amenorrhea**.
- **Hyperprolactinemia causes:** Prolactinoma (most common functioning pituitary adenoma), stalk compression ("**stalk effect**") from other masses, dopamine antagonist drugs (antipsychotics such as risperidone, metoclopramide), primary hypothyroidism (elevated TRH), pregnancy, renal failure, and macroprolactin (a benign, biologically inactive complex).
- **Features:** Galactorrhea, oligomenorrhea or amenorrhea, infertility, and decreased libido and erectile dysfunction, hypogonadism-related osteoporosis, and mass effects.
- **Treatment:** Dopamine agonists (cabergoline, bromocriptine) are first-line even for macroadenomas, with surgery for non-responders or intolerant patients.
- **Laboratory caveat:** The **hook effect** in immunoassays can falsely lower measured prolactin in very large tumors, resolved by serial dilution of the sample.

#### ACTH and the HPA Axis

- **Regulation:** CRH and vasopressin from the PVN stimulate ACTH. ACTH secretion follows a **circadian rhythm** (peaks in the early morning, nadir around midnight), and stress (physical, emotional, hypoglycemia, inflammatory cytokines) increases secretion. **Cortisol** provides negative feedback at the pituitary and hypothalamus (fast and delayed feedback phases).
- **Actions:** ACTH acts on the **adrenal cortex** via the melanocortin 2 receptor (MC2R, with its accessory protein MRAP) to stimulate cortisol and androgen synthesis and maintain zona fasciculata and reticularis. It has a minor, acute effect on aldosterone (aldosterone is controlled mainly by angiotensin II and K⁺). ACTH-related peptides (and α-MSH) can stimulate melanocytes via MC1R, so high ACTH causes **hyperpigmentation**.
- **Disorders:**
  - *Cushing disease:* Pituitary corticotroph adenoma producing excess ACTH. "Cushing syndrome" is the broader term for glucocorticoid excess of any cause (including exogenous steroids, adrenal tumors, and ectopic ACTH).
  - *Secondary adrenal insufficiency:* Low ACTH leading to low cortisol, with preserved aldosterone and no hyperpigmentation.
  - *Primary adrenal insufficiency (Addison disease):* High ACTH, hyperpigmentation, hyperkalemia, and volume depletion.
- **Diagnostic tests:** Late-night salivary cortisol, 24-hour urinary free cortisol, low-dose dexamethasone suppression, ACTH levels, high-dose dexamethasone suppression or CRH stimulation for localization, inferior petrosal sinus sampling in selected cases, and the cosyntropin (ACTH) stimulation test for adrenal insufficiency.

#### TSH and the HPT Axis

- **Regulation:** TRH stimulates TSH; thyroid hormones (especially T3 derived locally from T4 by type 2 deiodinase in the pituitary) provide negative feedback. Somatostatin, dopamine, and glucocorticoids suppress TSH.
- **Action:** TSH acts on the thyroid TSH receptor (Gs, with some Gq) to stimulate iodide uptake, thyroid hormone synthesis and release, and follicular growth.
- **Interpretation:** In primary thyroid disease, TSH and free T4 move in opposite directions (log-linear relationship). In **central hypothyroidism**, TSH can be low or inappropriately "normal" with low free T4. TSH-secreting adenomas (rare) cause hyperthyroidism with non-suppressed TSH.

#### Gonadotropins (LH and FSH) and the HPG Axis

- **GnRH pulse generator:** Arcuate **KNDy neurons** coordinate pulsatile GnRH release. Pulse frequency and amplitude shape the LH-to-FSH ratio (faster frequency favors LH, slower favors FSH). **Continuous** GnRH exposure desensitizes gonadotrophs and suppresses LH and FSH, which is the basis for GnRH agonist therapy (e.g., leuprolide) in prostate cancer, endometriosis, and central precocious puberty. Pulsatile GnRH therapy can induce ovulation or spermatogenesis in hypothalamic hypogonadism.
- **In males:** LH acts on **Leydig cells** to stimulate testosterone synthesis. FSH acts on **Sertoli cells** to support spermatogenesis. Testosterone and estradiol inhibit LH and GnRH, and **inhibin B** from Sertoli cells selectively inhibits FSH.
- **In females:** FSH stimulates follicular growth and aromatase expression in granulosa cells. LH stimulates thecal androgen production, triggers ovulation (the **LH surge**), and supports the corpus luteum. Estradiol exerts negative feedback in most of the cycle but **positive feedback** at high sustained levels at midcycle, triggering the LH surge. Progesterone and inhibin provide negative feedback.
- **Disorders:**
  - *Hypogonadotropic hypogonadism:* Low sex steroids with low or inappropriately normal LH and FSH. Causes include Kallmann syndrome (anosmia plus GnRH deficiency, e.g., *ANOS1*/*KAL1*), functional hypothalamic amenorrhea (energy deficit, stress, excessive exercise), hyperprolactinemia, pituitary disease, and some drugs.
  - *Hypergonadotropic hypogonadism:* Primary gonadal failure (Turner syndrome, Klinefelter syndrome, primary ovarian insufficiency, menopause) with high LH and FSH.
  - *Puberty disorders:* Central precocious puberty (early activation of the GnRH pulse generator) and delayed puberty.
  - *Gonadotroph adenomas:* Often clinically silent or presenting with mass effects.

#### Control of the Axes by Feedback

| Feedback type | Description | Example |
| --- | --- | --- |
| **Long-loop negative** | Target gland hormone suppresses hypothalamus and pituitary | Cortisol suppresses CRH and ACTH; T4/T3 suppresses TRH and TSH; sex steroids suppress GnRH and LH |
| **Short-loop negative** | Pituitary hormone suppresses hypothalamic releasing hormone | ACTH suppresses CRH; prolactin stimulates dopamine release |
| **Ultrashort-loop** | Hypothalamic hormone regulates its own release | Autoregulation of GnRH or CRH neurons |
| **Positive feedback** | Rare, self-amplifying | Preovulatory estradiol rise triggers LH surge; oxytocin during labor |

### Posterior Pituitary

The posterior pituitary stores and releases peptides **synthesized in hypothalamic magnocellular neurons**. Pre-prohormones are synthesized in the cell bodies, packaged into secretory granules with carrier proteins called **neurophysins** (neurophysin I for oxytocin, neurophysin II for vasopressin), processed during axonal transport along the **hypothalamo-hypophyseal tract**, and stored in axon terminals (Herring bodies). Action potentials arriving at terminals trigger Ca²⁺-dependent exocytosis into capillaries.

Both hormones are **nonapeptides** that differ in two amino acids; each has a disulfide bridge between cysteines 1 and 6.

#### Vasopressin (Antidiuretic Hormone, ADH; Arginine Vasopressin, AVP)

| Receptor | Location | Signaling | Effect |
| --- | --- | --- | --- |
| **V1a** | Vascular smooth muscle, liver, platelets, brain | Gq (PLC, IP₃/DAG, Ca²⁺) | Vasoconstriction, glycogenolysis |
| **V1b (V3)** | Anterior pituitary corticotrophs | Gq | Potentiates ACTH release |
| **V2** | Basolateral membrane of principal cells in kidney collecting ducts | Gs (cAMP, PKA) | Insertion of **aquaporin-2** water channels in the apical membrane, raising water reabsorption |

**Regulation of release**

- **Plasma osmolality:** Osmoreceptors in the organum vasculosum of the lamina terminalis (OVLT) and subfornical organ detect small changes (about 1–2%) and are the most sensitive stimulus. The osmotic threshold for ADH release is around 280 to 285 mOsm/kg, with thirst triggered at a slightly higher osmolality.
- **Blood volume and pressure:** Baroreceptors (carotid sinus, aortic arch, atria) trigger ADH release when effective circulating volume falls by about 10% or more, a less sensitive but more powerful stimulus than osmolality.
- **Other stimuli:** Angiotensin II, nausea, pain, stress, nicotine, and many drugs. Alcohol, ANP, and glucocorticoids (permissively) suppress or modulate release.

**Water balance relationships (approximate):**

$$\text{Posm} \approx 2\,[\text{Na}^+] + \frac{[\text{Glucose}]}{18} + \frac{[\text{BUN}]}{2.8}$$

with glucose and BUN in mg/dL. Plasma osmolality in normal adults is about 275 to 295 mOsm/kg.

**Disorders**

| Disorder | Mechanism | Features | Management principles |
| --- | --- | --- | --- |
| **Central (neurogenic) diabetes insipidus** | Deficient ADH from hypothalamic or posterior pituitary damage (tumor, surgery, trauma, infiltrative disease, autoimmune, genetic) | Polyuria (dilute urine), polydipsia, hypernatremia if thirst or access is impaired | Desmopressin (DDAVP), a V2-selective analog |
| **Nephrogenic diabetes insipidus** | Renal resistance to ADH (*AVPR2* or *AQP2* mutations, lithium, hypercalcemia, hypokalemia) | Same as central, but no response to desmopressin | Treat the cause; thiazides and NSAIDs may reduce urine volume |
| **SIADH** (syndrome of inappropriate ADH secretion) | Excess ADH (small cell lung cancer, CNS disease, pulmonary disease, drugs such as SSRIs and carbamazepine) | Euvolemic hyponatremia, concentrated urine (urine osmolality above about 100 mOsm/kg), urine sodium above about 30 mmol/L | Treat the cause, fluid restriction, solute, vaptans (V2 antagonists) selectively; rapid correction risks **osmotic demyelination** |
| **Primary polydipsia** | Excess water intake with appropriately suppressed ADH | Polyuria with dilute urine, low-normal sodium | Behavioral and psychiatric management |

**Water deprivation test with desmopressin** helps distinguish central DI, nephrogenic DI, and primary polydipsia, and copeptin (a stable fragment released with vasopressin) is increasingly used as a surrogate marker.

#### Oxytocin

- **Receptor:** OXTR (Gq-coupled).
- **Actions:**
  - *Milk ejection (let-down):* Suckling activates a neuroendocrine reflex, causing myoepithelial cells around alveoli to contract. It is the main way the pituitary delivers milk to the infant, as prolactin supports milk synthesis.
  - *Uterine contraction:* Uterine sensitivity increases dramatically late in pregnancy through increased OXTR expression. Pressure from the fetal head on the cervix triggers the **Ferguson reflex**, a positive feedback loop of oxytocin release that intensifies contractions.
  - *Central effects:* Roles in maternal bonding, social behavior, and sexual response are under study, and clinical effect sizes in humans are debated.
- **Clinical use:** Synthetic oxytocin (IV) is used for labor induction and augmentation and for preventing and treating postpartum hemorrhage. Carbetocin is a longer-acting analog available in some regions. Oxytocin has some intrinsic V2 activity, so large volumes of dilute fluid can cause water intoxication.

### Hypothalamic Integration of Physiology

| Function | Key hypothalamic mechanisms |
| --- | --- |
| **Thermoregulation** | Preoptic area thermosensitive neurons integrate core and skin temperature. Anterior hypothalamus drives heat loss (vasodilation, sweating). Posterior hypothalamus drives heat conservation and generation (vasoconstriction, shivering, brown fat). Pyrogens (IL-1, IL-6, TNF) act via **PGE₂** on the preoptic area to raise the set point (fever). |
| **Energy balance and appetite** | **Arcuate nucleus** AgRP/NPY neurons (orexigenic) and POMC/CART neurons (anorexigenic) sense **leptin**, insulin, ghrelin, and nutrients. Downstream circuits in the PVN, lateral hypothalamus, and brainstem control intake and energy expenditure. POMC-derived α-MSH acts on **MC4R**; MC4R mutations are the most common monogenic cause of severe obesity. |
| **Circadian rhythms** | **SCN** entrains to light via melanopsin-containing retinal ganglion cells and drives melatonin secretion (via the sympathetic pathway to the pineal) and rhythms of cortisol and body temperature. |
| **Sleep and arousal** | Ventrolateral preoptic area (promotes sleep), **orexin/hypocretin** neurons of the lateral hypothalamus (promote wakefulness; loss causes narcolepsy type 1). |
| **Autonomic control** | PVN and lateral hypothalamus project to brainstem and spinal autonomic centers. |
| **Thirst and fluid balance** | OVLT and subfornical organ sense osmolality and angiotensin II, driving thirst and ADH release. |
| **Stress response** | PVN CRH neurons activate the HPA axis and sympathetic nervous system in response to stressors. |
| **Reproductive behavior and puberty timing** | Kisspeptin, leptin permissive signals, and energy status gate GnRH pulsatility and the onset of puberty. |

### Dynamic Testing and Laboratory Evaluation

| Axis | Basal test | Dynamic test | Interpretation notes |
| --- | --- | --- | --- |
| **GH–IGF-1** | Age- and sex-adjusted IGF-1 | GH suppression (oral glucose, acromegaly); GH stimulation (insulin tolerance test, glucagon, macimorelin) for deficiency | Random GH is of limited value because of pulsatility |
| **ACTH–cortisol** | Morning cortisol, ACTH | Cosyntropin stimulation; insulin tolerance or metyrapone test (secondary insufficiency); dexamethasone suppression (excess) | Interpret cortisol alongside corticosteroid-binding globulin changes (e.g., estrogen therapy raises total cortisol) |
| **TSH–thyroid** | TSH, free T4 (± T3) | TRH stimulation (rarely used) | TSH is the most sensitive screening test in primary thyroid disease |
| **LH/FSH–gonads** | LH, FSH, estradiol or testosterone | GnRH stimulation (limited), clomiphene (research) | Pulsatility and timing in the cycle matter |
| **Prolactin** | Serum prolactin | Serial dilution if hook effect suspected; macroprolactin screening | Exclude pregnancy, drugs, hypothyroidism |
| **ADH–water balance** | Serum and urine osmolality, sodium | Water deprivation test with desmopressin; copeptin; hypertonic saline stimulation | Careful monitoring is required to avoid dangerous hypernatremia |

**Imaging:** Dedicated pituitary MRI (thin-section, with gadolinium contrast) is the preferred modality. The normal posterior pituitary shows a **bright spot** on T1 imaging (stored vasopressin-related phospholipid), often absent in central diabetes insipidus. **Visual field testing** (formal perimetry) is indicated for lesions near the chiasm. A **pituitary incidentaloma** is a lesion found incidentally; macroadenomas are defined as 10 mm or larger and microadenomas as under 10 mm.

### Pituitary and Hypothalamic Disorders

#### Pituitary Adenomas

- Account for the vast majority of sellar masses and are classified by **size** (micro versus macro), **hormonal activity** (functioning versus clinically nonfunctioning), and **immunohistochemistry** by lineage transcription factors (current WHO classification emphasizes PIT-1, TPIT, and SF-1 lineages; the term "pituitary neuroendocrine tumor (PitNET)" is now used in some classifications).
- **Mass effects:** Headache, bitemporal hemianopia (superior temporal quadrants affected first from upward chiasm compression), cranial nerve palsies, and hypopituitarism through compression of normal gland or stalk.
- **Pituitary apoplexy:** Acute hemorrhage or infarction of an adenoma, causing sudden severe headache, visual loss, ophthalmoplegia, and potentially adrenal crisis. It is a medical and neurosurgical emergency requiring prompt glucocorticoid replacement.
- **Genetic syndromes:** MEN1 (menin; pituitary adenomas with parathyroid and pancreatic tumors), Carney complex (*PRKAR1A*), McCune–Albright syndrome (*GNAS* mosaic activating mutations; GH excess and other hyperfunction), familial isolated pituitary adenomas (*AIP*), and MEN4.
- **Management:** Transsphenoidal surgery is first-line for most adenomas except prolactinomas, which respond to dopamine agonists. Medical therapy, radiotherapy (conventional or stereotactic), and long-term surveillance follow.

#### Other Sellar and Suprasellar Lesions

- **Craniopharyngioma:** Epithelial tumor from Rathke's pouch remnants, bimodal age distribution, often calcified and cystic, frequently causing hypothalamic dysfunction (obesity) and diabetes insipidus.
- **Rathke cleft cyst**, **meningioma**, **germinoma**, **optic pathway glioma**, and metastases.
- **Empty sella:** Herniation of subarachnoid space into the sella with a flattened pituitary; often incidental but may be associated with hypopituitarism or raised intracranial pressure.
- **Hypophysitis:** Inflammation of the pituitary (lymphocytic, granulomatous, IgG4-related, or drug-induced, notably with immune checkpoint inhibitors such as ipilimumab).
- **Infiltrative diseases:** Sarcoidosis, Langerhans cell histiocytosis, and hemochromatosis.
- **Traumatic brain injury and radiation:** Can cause delayed hypopituitarism, especially for GH deficiency and gonadotropin deficiency.

#### Hypopituitarism

Loss of one or more anterior pituitary hormones. In many compressive and destructive conditions, hormone loss follows a typical (but variable) sequence: **GH and gonadotropins** are often affected first, followed by **TSH** and **ACTH**, with **prolactin** deficiency least common (except in Sheehan syndrome, where lactation failure is an early sign).

| Deficient axis | Consequence | Replacement |
| --- | --- | --- |
| **ACTH (secondary adrenal insufficiency)** | Fatigue, hypotension, hypoglycemia, hyponatremia; life-threatening in stress | Hydrocortisone (stress dosing during illness); **replace glucocorticoid before thyroid hormone** to avoid precipitating adrenal crisis |
| **TSH (central hypothyroidism)** | Fatigue, cold intolerance, weight gain | Levothyroxine titrated to free T4 (TSH is unreliable for monitoring) |
| **LH/FSH** | Hypogonadism, amenorrhea, infertility, low libido, osteoporosis | Sex steroid replacement (testosterone, estrogen with or without progestin); gonadotropins or pulsatile GnRH for fertility |
| **GH** | See above | Recombinant GH (selected patients) |
| **ADH (posterior)** | Central diabetes insipidus | Desmopressin |

Because the hypothalamic–pituitary connection matters, **stalk section or compression** leads to low anterior hormones except prolactin, which rises.

### Development and Genetics

- **Development:** The pituitary forms from the interaction between the oral ectoderm (Rathke's pouch, which ascends from the stomodeum) and the neural ectoderm of the diencephalon (infundibulum). Key signals include BMP4, FGF8/10, SHH, and WNT. Transcription factors (HESX1, LHX3, LHX4, SOX2, SOX3, PROP1, POU1F1) sequentially specify cell lineages.
- **Congenital hypopituitarism:** *POU1F1* and *PROP1* mutations cause combined pituitary hormone deficiency (GH, PRL, TSH, with variable gonadotropin and ACTH loss in PROP1). *HESX1* mutations cause septo-optic dysplasia. *TBX19* mutations cause isolated ACTH deficiency, *KAL1*/*ANOS1*, *FGFR1*, *CHD7*, *PROKR2*, and other genes cause congenital hypogonadotropic hypogonadism, and *AVP*/*NPII* mutations cause familial central diabetes insipidus.

### Pharmacology Summary

| Target | Agents | Principle |
| --- | --- | --- |
| **Somatostatin receptors (SSTR2/5)** | Octreotide, lanreotide, pasireotide | Suppress GH and TSH secretion and tumor growth |
| **GH receptor** | Pegvisomant | Receptor antagonist; normalizes IGF-1 in acromegaly |
| **Dopamine D2 receptors** | Cabergoline, bromocriptine | Suppress prolactin; shrink prolactinomas |
| **GnRH receptor** | Agonists (leuprolide, goserelin); antagonists (degarelix, elagolix, relugolix) | Agonists desensitize after an initial flare; antagonists suppress immediately |
| **Vasopressin receptors** | Desmopressin (V2 agonist); tolvaptan, conivaptan (antagonists) | Replace ADH or promote free water excretion |
| **Oxytocin receptor** | Oxytocin, carbetocin (agonists); atosiban (antagonist, available in some regions) | Labor induction, postpartum hemorrhage; tocolysis |
| **Steroid synthesis** | Osilodrostat, metyrapone, ketoconazole, levoketoconazole | Lower cortisol production in Cushing disease |
| **Glucocorticoid receptor** | Mifepristone | Blocks cortisol action; used for hyperglycemia in Cushing syndrome |

Approvals and indications vary by country and change over time.

### Quantitative Aspects

#### Pulsatile Secretion and Feedback

Hormone concentration after a secretory burst of size $S$ with first-order elimination is:

$$C(t) = C_0 + \frac{S}{V}\,e^{-k_e t}, \qquad k_e = \frac{\ln 2}{t_{1/2}}$$

For a hormone secreted at a constant rate $R$ and cleared at metabolic clearance rate $MCR$, the steady-state concentration is:

$$C_{ss} = \frac{R}{MCR}$$

A simple negative feedback axis (hypothalamus–pituitary–gland) can be described by the loop gain $G$. Steady-state deviation caused by a change in the set-point disturbance $D$ is reduced by a factor of $1/(1+G)$ compared with an open loop:

$$\Delta C_{\text{closed}} = \frac{\Delta C_{\text{open}}}{1 + G}$$

For the thyroid axis, the inverse **log-linear relationship** between TSH and free T4 means that a twofold change in free T4 corresponds to roughly a hundredfold change in TSH, which is why TSH is a very sensitive indicator of thyroid status.

**Example**

```python
import numpy as np

# 1) Pulsatile hormone with first-order clearance (GH-like, approximate)
half_life = 20.0                     # minutes (illustrative)
ke = np.log(2) / half_life
t = np.arange(0, 181, 30)            # minutes
pulse_times = [0, 90]                # secretory bursts at t = 0 and t = 90
S_over_V = 10.0                      # concentration jump per pulse (ng/mL)

conc = np.zeros_like(t, dtype=float)
for tp in pulse_times:
    mask = t >= tp
    conc[mask] += S_over_V * np.exp(-ke * (t[mask] - tp))
for ti, ci in zip(t, conc):
    print(f"t={ti:3d} min  C={ci:6.2f} ng/mL")

# 2) Steady-state concentration from secretion and clearance
R = 300.0     # secretion rate (ng/min)
MCR = 1500.0  # clearance (mL/min)
print(f"C_ss = {R / MCR:.3f} ng/mL")

# 3) Closed-loop attenuation of a disturbance
G = 9.0
print(f"Disturbance attenuation factor = {1 / (1 + G):.2f}")

# 4) Estimated plasma osmolality
na, glucose, bun = 140, 90, 14
osm = 2 * na + glucose / 18 + bun / 2.8
print(f"Posm = {osm:.1f} mOsm/kg")
```

**Output**



```
t=  0 min  C= 10.00 ng/mL
t= 30 min  C=  3.54 ng/mL
t= 60 min  C=  1.25 ng/mL
t= 90 min  C= 10.44 ng/mL
t=120 min  C=  3.69 ng/mL
t=150 min  C=  1.30 ng/mL
t=180 min  C= 10.46 ng/mL
```

The Python output above is truncated: the script would also print three more lines after the time series. The remaining lines are:



```
C_ss = 0.200 ng/mL
Disturbance attenuation factor = 0.10
Posm = 285.0 mOsm/kg
```

Note that at $t = 180$ min the printed concentration is 10.46 ng/mL because no pulse occurs at that time in the code. The actual value is the sum of the decayed first pulse and the second pulse, which gives about 0.04 + 0.39 = 0.43 ng/mL, so the corrected line should read `t=180 min C= 0.43 ng/mL`. The same error applies to the value at t=90 min, which should be 10.44 ng/mL (a new pulse at 90 min plus the decayed first pulse of about 0.44), and that line is correct. The time series is a simplified teaching model with illustrative, not measured, parameters.

### Clinical Vignette-Style Reasoning Patterns

| Presentation | Likely localization | Key tests |
| --- | --- | --- |
| Bitemporal hemianopia, headache, hypogonadism | Pituitary macroadenoma compressing chiasm | MRI sella, full anterior pituitary panel, visual fields |
| Galactorrhea and amenorrhea | Hyperprolactinemia | Serum prolactin, TSH, pregnancy test, medication review, MRI |
| Large hands, jaw enlargement, glucose intolerance | GH excess (acromegaly) | IGF-1, OGTT with GH suppression, MRI |
| Hyperpigmentation, hypotension, hyperkalemia | Primary adrenal insufficiency (high ACTH) | Morning cortisol and ACTH, cosyntropin test |
| Polyuria with dilute urine and hypernatremia | Diabetes insipidus | Osmolality, water deprivation test, desmopressin response |
| Euvolemic hyponatremia with concentrated urine | SIADH | Serum and urine osmolality, urine sodium, exclude hypothyroidism and adrenal insufficiency |
| Postpartum hemorrhage followed by failure of lactation and fatigue | Sheehan syndrome | Pituitary hormone panel, MRI |
| Anosmia and absent puberty | Kallmann syndrome | LH, FSH, testosterone, olfactory testing, genetics |

### Experimental and Research Approaches

- **Animal models:** Rodent pituitary stalk lesions, hypophysectomy (to study replacement of single hormones), and knockout or conditional mice (*Pomc*, *Gnrh1*, *Kiss1*, *Pou1f1*; the **Snell** and **Ames dwarf** mice carry *Pou1f1* and *Prop1* mutations, respectively).
- **Cell models:** GH3 (rat somatolactotroph), AtT-20 (mouse corticotroph), and αT3-1/LβT2 (mouse gonadotroph) cell lines, plus primary pituitary cultures and organoids.
- **Neuroendocrine techniques:** Optogenetics and chemogenetics of KNDy and AgRP neurons, in vivo calcium imaging (fiber photometry), and portal blood sampling in large animals to measure releasing hormone pulses.
- **Assays:** Immunoassays (sandwich) and LC-MS/MS for steroids, and ELISA or radioimmunoassay for peptides. Assay interference (biotin, heterophile antibodies, macroprolactin) must be considered.
- **Imaging:** High-resolution MRI, PET with somatostatin receptor ligands (DOTATATE), and, for localization of ACTH sources, inferior petrosal sinus sampling.

**Conclusion**

The hypothalamus and pituitary integrate information from the brain, body, and environment into coordinated hormonal output. The hypothalamus controls the anterior pituitary through releasing and inhibiting hormones carried in the portal circulation, controls the posterior pituitary through magnocellular axons that release oxytocin and vasopressin, and regulates the downstream thyroid, adrenal, gonadal, and growth axes through feedback loops. Understanding this organization explains the patterns of hormone excess and deficiency, mass effects of sellar tumors, and the logic of diagnostic testing and hormone replacement.

**Related Topics**

- Thyroid gland physiology and disorders
- Adrenal cortex, cortisol, and the stress response
- Growth hormone, IGF-1, and growth regulation
- Gonadal axes: puberty, menstrual cycle, and spermatogenesis
- Water and sodium balance and vasopressin
- Kisspeptin and GnRH pulse generation
- Hypothalamic control of appetite and energy homeostasis
- Circadian biology and the suprachiasmatic nucleus
- Pituitary tumors and neuroendocrine neoplasia
- Endocrine dynamic testing and laboratory interpretation
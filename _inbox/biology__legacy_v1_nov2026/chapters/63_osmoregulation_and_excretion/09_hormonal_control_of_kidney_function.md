## Hormonal Control of Kidney Function


### Overview

The mammalian kidney adjusts the volume, osmolarity, electrolyte content, and pH of urine under the control of several hormones. These hormones act on specific nephron segments and vascular elements, so that changes in diet, hydration, blood pressure, and metabolic state are matched by changes in excretion. Hormonal control operates alongside intrinsic mechanisms (myogenic response, tubuloglomerular feedback, glomerulotubular balance) and neural control (renal sympathetic nerves).

The organizing principle is that each hormone has a **stimulus** (what triggers its release), a **source** (the gland or tissue that releases it), a **receptor and signaling pathway** (how target cells respond), a **nephron target** (where in the nephron it acts), and a **physiological outcome** (the net change in excretion and body fluid balance).

$$E_x = F_x - R_x + S_x$$

Here $E_x$ is the excretion rate of substance $x$, $F_x$ is the filtered load, $R_x$ is the reabsorption rate, and $S_x$ is the secretion rate. Hormones change $E_x$ by altering $F_x$ (through glomerular hemodynamics), $R_x$ (through transporter activity or abundance), or $S_x$.

Values in this reference (concentrations, fractions, time courses) are representative adult human figures and vary with species, age, diet, posture, and disease.

```mermaid
flowchart TD
    A["Disturbance: low blood volume, high osmolarity, high K+, low Ca2+, high Ca2+, acidosis"] --> B["Sensors: baroreceptors, osmoreceptors, macula densa, adrenal cortex, parathyroid, atria"]
    B --> C["Hormone release: renin-angiotensin II, aldosterone, ADH, ANP/BNP, PTH, calcitonin, FGF23, others"]
    C --> D["Nephron targets: arterioles, proximal tubule, TAL, DCT, collecting duct"]
    D --> E["Altered filtration, reabsorption, secretion"]
    E --> F["Restored volume, osmolarity, ion composition, pH"]
    F -.->|"Negative feedback"| B
```

### Summary of Major Renal Hormones

| Hormone | Source | Main stimulus | Main renal target | Net renal effect |
| --- | --- | --- | --- | --- |
| **Antidiuretic hormone (ADH, vasopressin)** | Hypothalamus (supraoptic and paraventricular nuclei), released from posterior pituitary | High plasma osmolality; low blood volume or pressure | Collecting duct principal cells ($\mathrm{V_2}$ receptor); TAL | Water retention; concentrated urine |
| **Renin** (enzyme, initiates the cascade) | Juxtaglomerular cells | Low perfusion pressure; low macula densa NaCl; sympathetic ($\beta_1$) stimulation | Plasma angiotensinogen | Generates angiotensin I |
| **Angiotensin II** | Plasma (ACE-mediated conversion) | Renin release | Proximal tubule, efferent arteriole, adrenal cortex | $\mathrm{Na^+}$ retention; GFR maintenance |
| **Aldosterone** | Adrenal zona glomerulosa | Angiotensin II; high plasma $\mathrm{K^+}$ (also ACTH, weakly) | Connecting tubule and collecting duct | $\mathrm{Na^+}$ retention; $\mathrm{K^+}$ and $\mathrm{H^+}$ excretion |
| **ANP and BNP** | Cardiac atrial and ventricular myocytes | Atrial and ventricular stretch | Afferent arteriole, collecting duct, renin and aldosterone cells | Natriuresis and diuresis |
| **Parathyroid hormone (PTH)** | Parathyroid glands | Low plasma $\mathrm{Ca^{2+}}$ | Proximal tubule, TAL, DCT | Phosphaturia; $\mathrm{Ca^{2+}}$ retention; calcitriol synthesis |
| **Calcitriol (1,25-dihydroxyvitamin D)** | Proximal tubule cells (from 25-hydroxyvitamin D) | PTH; low phosphate | Intestine, bone, kidney | Raises plasma $\mathrm{Ca^{2+}}$ and phosphate |
| **FGF23** | Osteocytes and osteoblasts | High phosphate; calcitriol | Proximal tubule (with Klotho) | Phosphaturia; reduced calcitriol synthesis |
| **Erythropoietin (EPO)** | Interstitial fibroblast-like cells in renal cortex | Hypoxia (via HIF) | Bone marrow (non-renal target) | Increases red blood cell production |
| **Dopamine** | Proximal tubule cells (from L-DOPA) | Volume expansion; high sodium intake | Proximal tubule | Natriuresis |
| **Prostaglandins ($\mathrm{PGE_2}$, $\mathrm{PGI_2}$)** | Renal cortex, medulla, mesangial cells | Angiotensin II; sympathetic activity; hypovolemia | Afferent arteriole, TAL, collecting duct | Vasodilation; opposes ADH and NaCl transport |
| **Insulin** | Pancreatic beta cells | Feeding | Proximal and distal tubule | $\mathrm{Na^+}$ retention; $\mathrm{K^+}$ shift into cells |
| **Natriuretic and urodilatin** | Distal nephron cells (urodilatin, an ANP-related peptide) | Volume expansion | Medullary collecting duct | Natriuresis |

### Antidiuretic Hormone (Vasopressin)

#### Synthesis, Release, and Control

ADH is a nonapeptide synthesized in magnocellular neurons of the supraoptic and paraventricular nuclei, transported along axons, and stored in the posterior pituitary. Release is controlled by two main inputs.

| Input | Sensor | Threshold and sensitivity |
| --- | --- | --- |
| **Plasma osmolality** | Osmoreceptors in the organum vasculosum of the lamina terminalis and subfornical organ, with TRPV1/TRPV4-related mechanosensitivity | Release rises when osmolality exceeds about 280 to 285 mOsm/kg; very sensitive (a 1% rise in osmolality produces a clear increase in ADH) |
| **Blood volume and pressure** | Baroreceptors in the carotid sinus, aortic arch, and atria | Less sensitive than osmotic control, but a fall in volume of about 10% or more strongly increases ADH release and shifts the osmotic set point lower |

Nausea, pain, stress, certain drugs, and angiotensin II also stimulate release, and ethanol and ANP inhibit it. Thirst is triggered at a slightly higher osmolality than the threshold for ADH release, so ADH acts first and thirst acts when ADH alone is insufficient.

#### Signaling in the Collecting Duct

```mermaid
flowchart TD
    A["ADH binds V2 receptor (basolateral membrane, principal cell)"] --> B["Gs protein activates adenylyl cyclase"]
    B --> C["cAMP increases; protein kinase A activated"]
    C --> D["AQP2 phosphorylation (Ser256)"]
    D --> E["AQP2-containing vesicles fuse with apical membrane"]
    E --> F["Increased apical water permeability"]
    F --> G["Water leaves lumen through AQP2, exits via AQP3 and AQP4"]
    C --> H["Long-term: CREB-mediated AQP2 gene transcription"]
    C --> I["IMCD: UT-A1 phosphorylation increases urea permeability"]
    C --> J["TAL: NKCC2 activity increases"]
```

**Short-term action** (minutes): AQP2 trafficking to the apical membrane. **Long-term action** (hours to days): increased AQP2 gene transcription and abundance. ADH also increases urea permeability in the inner medullary collecting duct (UT-A1, UT-A3), enhances NKCC2-mediated NaCl transport in the thick ascending limb, and stimulates ENaC, which together increase the medullary concentration gradient.

#### $\mathrm{V_1}$ Receptors

At higher concentrations, ADH acts on **$\mathrm{V_{1a}}$ receptors** on vascular smooth muscle ($\mathrm{G_q}$, phospholipase C, calcium) to cause vasoconstriction, which contributes to blood pressure support during severe hypovolemia. The renal vasa recta and efferent arteriole also express $\mathrm{V_{1a}}$ receptors.

#### Quantitative Relationships

Urine osmolality varies with ADH roughly as follows (representative):

| Plasma ADH | Collecting duct water permeability | Urine osmolality | Approximate volume |
| --- | --- | --- | --- |
| Very low | Very low | About 50 to 100 mOsm/kg | Up to about 15 to 20 L/day or more |
| Moderate | Intermediate | About 300 to 600 mOsm/kg | Several L/day to about 1 to 2 L/day |
| Maximal | High | Up to about 1200 mOsm/kg | About 0.5 L/day (obligatory minimum) |

Free water clearance expresses the effect:

$$C_{\mathrm{osm}} = \frac{U_{\mathrm{osm}} V}{P_{\mathrm{osm}}}, \qquad C_{\mathrm{H_2O}} = V - C_{\mathrm{osm}}$$

A negative $C_{\mathrm{H_2O}}$ indicates water conservation (ADH active), and a positive value indicates excretion of free water (ADH low or absent).

**Key Points**

- ADH primarily regulates **water balance** (osmolality), whereas the renin-angiotensin-aldosterone system primarily regulates **sodium balance** (extracellular volume). The two systems interact.
- Desmopressin (dDAVP) is a synthetic $\mathrm{V_2}$-selective analog with a longer half-life and little $\mathrm{V_1}$ activity.
- Tolvaptan and other vaptans block $\mathrm{V_2}$ receptors and cause **aquaresis** (water excretion without major electrolyte loss).

#### Disorders of ADH Action

| Disorder | Defect | Urine | Plasma | Typical features |
| --- | --- | --- | --- | --- |
| **Central diabetes insipidus** | Deficient ADH secretion | Dilute, large volume | High osmolality; hypernatremia if intake is inadequate | Polyuria, polydipsia; responds to desmopressin |
| **Nephrogenic diabetes insipidus** | $\mathrm{V_2}$ receptor or AQP2 mutations; lithium; hypercalcemia; hypokalemia | Dilute, large volume | High osmolality if intake is inadequate | Does not respond to desmopressin |
| **SIADH** (syndrome of inappropriate ADH secretion) | Excess ADH | Inappropriately concentrated | Low osmolality (hyponatremia) | Euvolemic hyponatremia; causes include lung disease, CNS disease, drugs, malignancy |
| **Primary polydipsia** | Excessive water intake | Dilute | Low to normal | ADH appropriately suppressed |

### Renin-Angiotensin-Aldosterone System (RAAS)

#### Cascade

```mermaid
flowchart TD
    A["Low perfusion pressure, low macula densa NaCl delivery, beta-1 sympathetic activity"] --> B["Juxtaglomerular cells release renin"]
    B --> C["Angiotensinogen (liver) to angiotensin I"]
    C --> D["ACE (mainly pulmonary endothelium) to angiotensin II"]
    D --> E1["AT1 receptors: vasoconstriction, efferent arteriole constriction"]
    D --> E2["Proximal tubule: increased NHE3 and Na+/K+-ATPase activity"]
    D --> E3["Adrenal zona glomerulosa: aldosterone secretion"]
    D --> E4["Brain: thirst and ADH release"]
    E3 --> F["Collecting duct: ENaC activity up; Na+ retention, K+ and H+ excretion"]
    F --> G["Volume and pressure restored"]
    G -.->|"Negative feedback on renin release"| B
```

| Step | Enzyme or receptor | Notes |
| --- | --- | --- |
| Renin release | Juxtaglomerular (granular) cells | Three main inputs: intrarenal baroreceptor (low afferent arteriole pressure), macula densa (low NaCl delivery through NKCC2 and prostaglandin and nitric oxide signaling), and $\beta_1$-adrenergic stimulation. Angiotensin II and high plasma $\mathrm{Na^+}$ intake inhibit release (**short-loop negative feedback** by angiotensin II). |
| Angiotensinogen to angiotensin I | Renin (rate-limiting) | Angiotensinogen is produced by the liver |
| Angiotensin I to angiotensin II | Angiotensin-converting enzyme (ACE) | Also degrades bradykinin; chymase provides an alternative route in some tissues |
| Angiotensin II action | $\mathrm{AT_1}$ receptor ($\mathrm{G_q}$) | Mediates most classical effects |
| Counter-regulatory | ACE2 converts angiotensin II to angiotensin-(1-7), acting at the Mas receptor | Vasodilatory and natriuretic effects |

#### Renal Actions of Angiotensin II

| Site | Effect |
| --- | --- |
| Efferent arteriole | Constriction (greater sensitivity than the afferent arteriole), maintains $P_{\mathrm{GC}}$ and GFR when renal perfusion falls |
| Afferent arteriole | Constriction (moderated by local prostaglandin and nitric oxide release) |
| Mesangial cells | Contraction, which decreases $K_f$ |
| Proximal tubule | Stimulates NHE3, $\mathrm{Na^+/HCO_3^-}$ cotransporter, and $\mathrm{Na^+/K^+}$-ATPase, increasing $\mathrm{Na^+}$ and water reabsorption (biphasic dose response: low doses stimulate, very high doses may inhibit) |
| Distal nephron | Stimulates NCC and ENaC |
| Peritubular capillary | Raises filtration fraction and peritubular oncotic pressure, favoring reabsorption |

The combined effect is **sodium and water retention** with maintenance of GFR when perfusion falls.

#### Aldosterone

**Synthesis and release.** Aldosterone is a mineralocorticoid synthesized in the adrenal zona glomerulosa from cholesterol. The main stimuli are angiotensin II and rising plasma $\mathrm{K^+}$ (even a rise of 0.1 to 0.2 mmol/L can increase secretion). ACTH and, less so, low plasma $\mathrm{Na^+}$ also contribute.

**Mechanism of action** (genomic and non-genomic components):

1. Aldosterone crosses the basolateral membrane and binds the **mineralocorticoid receptor (MR)** in the cytoplasm.
2. The hormone-receptor complex translocates to the nucleus and alters transcription of target genes, including the serum- and glucocorticoid-induced kinase **SGK1**.
3. SGK1 phosphorylates and inactivates the ubiquitin ligase **Nedd4-2**, which would otherwise tag ENaC for degradation. ENaC abundance at the apical membrane increases.
4. Basolateral $\mathrm{Na^+/K^+}$-ATPase and ROMK activity also increase.
5. Increased electrogenic $\mathrm{Na^+}$ entry makes the lumen more negative, which favors $\mathrm{K^+}$ secretion (ROMK, BK) and $\mathrm{H^+}$ secretion (type A intercalated cells).

The MR binds cortisol with an affinity similar to aldosterone, but cortisol is inactivated to cortisone by **11$\beta$-hydroxysteroid dehydrogenase type 2** in aldosterone-sensitive cells, which protects the receptor. Defects in this enzyme (apparent mineralocorticoid excess) or excess licorice (glycyrrhetinic acid inhibits the enzyme) cause a hyperaldosterone-like syndrome.

**Time course.** Genomic effects require roughly 30 to 90 minutes or more to develop, so aldosterone is a slower acting regulator than ADH or ANP.

**Aldosterone escape.** With prolonged mineralocorticoid excess, sodium retention eventually plateaus because volume expansion raises ANP, increases pressure natriuresis, and reduces proximal reabsorption. This limits edema in primary hyperaldosteronism.

**Key Points**

- Aldosterone raises $\mathrm{Na^+}$ reabsorption by about 2% of the filtered load at most, yet this fraction is physiologically decisive because it is the final regulated step.
- Excess aldosterone: hypertension, hypokalemia, mild metabolic alkalosis. Deficiency: salt wasting, hypotension, hyperkalemia, metabolic acidosis.
- Spironolactone and eplerenone block the MR; amiloride and triamterene block ENaC.

#### Pharmacology of the RAAS

| Drug class | Target | Effect on kidney | Notes |
| --- | --- | --- | --- |
| Direct renin inhibitors (aliskiren) | Renin | Decrease angiotensin I and II | Less commonly used |
| ACE inhibitors (captopril, enalapril, lisinopril) | ACE | Lower angiotensin II; raise bradykinin | May lower GFR when renal perfusion is compromised; hyperkalemia; cough from bradykinin |
| Angiotensin receptor blockers (losartan, valsartan) | $\mathrm{AT_1}$ | Block angiotensin II | Similar renal and potassium effects; no bradykinin-mediated cough |
| Mineralocorticoid receptor antagonists | MR | Block aldosterone | Hyperkalemia risk |
| Neprilysin inhibitors (sacubitril, combined with valsartan) | Neprilysin (degrades natriuretic peptides) | Raise natriuretic peptides | Used in heart failure |

### Natriuretic Peptides (ANP, BNP, CNP, Urodilatin)

#### Source and Release

- **Atrial natriuretic peptide (ANP)**: released by atrial myocytes in response to atrial stretch (volume expansion).
- **B-type (brain) natriuretic peptide (BNP)**: released mainly by ventricular myocytes in response to ventricular wall stress. Plasma BNP and its precursor fragment NT-proBNP are clinical markers of heart failure.
- **C-type natriuretic peptide (CNP)**: produced mainly by endothelium, with predominantly vascular and bone-growth actions.
- **Urodilatin**: an ANP-related peptide produced in distal tubule cells and secreted into the tubular lumen, acting locally on the medullary collecting duct (receptor NPR-A).

#### Mechanism

Natriuretic peptides bind **NPR-A** (guanylyl cyclase-A) receptors (ANP and BNP) or NPR-B (CNP). Receptor activation raises intracellular **cGMP**, which activates protein kinase G. NPR-C is a clearance receptor, and neprilysin (a membrane endopeptidase) degrades the peptides.

#### Renal Actions

| Site | Action | Consequence |
| --- | --- | --- |
| Afferent arteriole | Dilation | Raises $P_{\mathrm{GC}}$ |
| Efferent arteriole | Mild constriction | Raises $P_{\mathrm{GC}}$ |
| Mesangial cells | Relaxation | Raises $K_f$ |
| Overall glomerulus |  | GFR increases |
| Proximal tubule | Inhibits angiotensin II-stimulated $\mathrm{Na^+}$ reabsorption | Natriuresis |
| Inner medullary collecting duct | Inhibits ENaC and other $\mathrm{Na^+}$ transport | Natriuresis |
| Collecting duct | Antagonizes ADH-stimulated water permeability | Diuresis |
| Juxtaglomerular cells | Inhibits renin release | Lowers angiotensin II and aldosterone |
| Adrenal zona glomerulosa | Inhibits aldosterone secretion | Further natriuresis |
| Hypothalamus and posterior pituitary | Inhibits ADH release and thirst | Diuresis |

Natriuretic peptides therefore oppose the RAAS at several levels and counter volume overload.

### Parathyroid Hormone, Vitamin D, FGF23, and Calcitonin

#### Calcium and Phosphate Handling

| Ion | Filtered fraction (approx.) | Reabsorption by segment |
| --- | --- | --- |
| $\mathrm{Ca^{2+}}$ (ultrafilterable portion) | About 60% of total plasma $\mathrm{Ca^{2+}}$ is ultrafilterable | Proximal tubule: about 60 to 70% (paracellular); TAL: about 20% (paracellular, via claudin-16/19 and lumen-positive potential); DCT and CNT: about 10% (transcellular through TRPV5, calbindin-D28k, NCX1, PMCA; this is the hormonally regulated step) |
| Phosphate | Freely filtered | Proximal tubule: about 80 to 85% (NaPi-IIa, IIc, and PiT-2); this is the main regulated site |

#### PTH

- **Release stimulus:** low plasma ionized $\mathrm{Ca^{2+}}$ sensed by the calcium-sensing receptor (CaSR) on parathyroid chief cells. High plasma phosphate and low calcitriol also promote secretion.
- **Renal actions:**
  1. Inhibits proximal tubule **phosphate** reabsorption by internalizing NaPi-IIa (phosphaturia).
  2. Stimulates **$\mathrm{Ca^{2+}}$ reabsorption** in the TAL and DCT (TRPV5 activity increases).
  3. Stimulates **1$\alpha$-hydroxylase** (CYP27B1) in proximal tubule cells, increasing calcitriol synthesis.
  4. Inhibits proximal $\mathrm{HCO_3^-}$ reabsorption and $\mathrm{Na^+/H^+}$ exchange (mild).
- **Non-renal actions:** increases bone resorption and, indirectly through calcitriol, intestinal $\mathrm{Ca^{2+}}$ absorption.

$$\text{Net effect of PTH: } \uparrow \text{plasma } \mathrm{Ca^{2+}}, \ \downarrow \text{plasma phosphate}$$

#### Calcitriol

Calcitriol is produced in the proximal tubule by 1$\alpha$-hydroxylation of 25-hydroxyvitamin D (stimulated by PTH and low phosphate, inhibited by FGF23 and high calcium). It raises plasma $\mathrm{Ca^{2+}}$ and phosphate mainly by increasing intestinal absorption, and it feeds back to suppress PTH.

#### FGF23

FGF23 is secreted by bone cells when phosphate or calcitriol is high. It acts with the co-receptor **Klotho** to reduce NaPi-II expression in the proximal tubule (phosphaturia) and to inhibit 1$\alpha$-hydroxylase while stimulating 24-hydroxylase, lowering calcitriol. In chronic kidney disease FGF23 rises early.

#### Calcitonin

Calcitonin (thyroid C cells) is released in response to high plasma $\mathrm{Ca^{2+}}$ and modestly increases renal $\mathrm{Ca^{2+}}$ and phosphate excretion. [Inference] In adult humans its physiological role in renal calcium handling is minor compared with PTH.

**Key Points**

- PTH acts as a "calcium-retaining, phosphate-wasting" hormone at the kidney.
- The CaSR in the TAL inhibits NKCC2 and ROMK, and so increases calcium and magnesium excretion during hypercalcemia, which opposes PTH's effect on the distal nephron when calcium is high.
- Loop diuretics increase $\mathrm{Ca^{2+}}$ excretion, and thiazides decrease it, because of the segment-specific transporters involved.

### Erythropoietin

Peritubular interstitial fibroblast-like cells in the renal cortex sense oxygen content. Under hypoxia, **hypoxia-inducible factor (HIF)** is stabilized, and transcription of the EPO gene rises. EPO acts on erythroid progenitors in the bone marrow, increasing red cell production through the EPO receptor and JAK2-STAT5 signaling.

| Feature | Detail |
| --- | --- |
| Sensor | HIF-prolyl hydroxylases (oxygen-dependent degradation of HIF-$\alpha$) |
| Stimulus | Reduced oxygen delivery (anemia, high altitude, hypoxemia) |
| Failure in CKD | Reduced EPO production, causing anemia of chronic kidney disease |
| Therapy | Recombinant EPO (erythropoiesis-stimulating agents), HIF-prolyl hydroxylase inhibitors |

EPO is not a regulator of excretion, but it is a major endocrine product of the kidney and is included here for completeness of renal hormonal function.

### Local and Paracrine Mediators

| Mediator | Source | Effects |
| --- | --- | --- |
| **Prostaglandins ($\mathrm{PGE_2}$, $\mathrm{PGI_2}$)** | Cortex, medulla, mesangial cells | Afferent arteriole dilation (protects GFR in hypovolemia); inhibit NaCl transport in TAL; antagonize ADH in collecting duct; stimulate renin release |
| **Nitric oxide** | Endothelium, macula densa | Vasodilation; natriuresis; modulates TGF |
| **Adenosine** | Macula densa (ATP breakdown) | Afferent arteriole constriction via $\mathrm{A_1}$ receptors (TGF), efferent dilation via $\mathrm{A_2}$ |
| **Endothelin** | Endothelium, collecting duct | Vasoconstriction; collecting duct natriuresis and diuresis |
| **Bradykinin and kallikrein** | Distal tubule (kallikrein) | Vasodilation; natriuresis |
| **Dopamine** | Proximal tubule cells | Inhibits NHE3 and $\mathrm{Na^+/K^+}$-ATPase; natriuresis during volume expansion |
| **Thromboxane, leukotrienes** | Inflammatory cells, platelets | Vasoconstriction; reduce $K_f$ |

**NSAID effect.** NSAIDs inhibit cyclooxygenase and thereby reduce prostaglandin synthesis. In volume-depleted patients, who rely on prostaglandin-mediated afferent dilation to oppose angiotensin II and sympathetic constriction, NSAIDs can cause an acute fall in GFR and sodium and water retention.

### Neural and Other Hormonal Inputs

| Factor | Renal effect |
| --- | --- |
| **Renal sympathetic nerves** | $\beta_1$-stimulated renin release; $\alpha_1$-mediated renal vasoconstriction; direct stimulation of proximal $\mathrm{Na^+}$ reabsorption; reduce GFR at high activity |
| **Catecholamines (epinephrine, norepinephrine)** | Similar to sympathetic actions |
| **Cortisol (glucocorticoids)** | At high concentrations, can bind the MR and cause mineralocorticoid effects; increase GFR modestly |
| **Insulin** | Stimulates $\mathrm{Na^+}$ reabsorption in the proximal and distal nephron; promotes cellular $\mathrm{K^+}$ uptake (relevant to hyperkalemia treatment) |
| **Thyroid hormone** | Increases GFR and $\mathrm{Na^+/K^+}$-ATPase expression |
| **Glucagon** | Increases GFR and urea excretion; stimulates TAL transport |
| **Estrogen and progesterone** | Influence fluid retention and vascular tone; [Inference] effects on renal sodium handling vary with cycle phase and are modest |

### Integrated Responses

#### Volume Depletion (e.g., Hemorrhage, Diarrhea)

```mermaid
flowchart TD
    A["Fall in effective arterial volume"] --> B["Baroreceptor unloading: sympathetic activity increases"]
    A --> C["Low renal perfusion pressure and macula densa NaCl"]
    B --> D["Renin release; vasoconstriction"]
    C --> D
    D --> E["Angiotensin II rises"]
    E --> F["Aldosterone rises"]
    E --> G["Proximal Na+ reabsorption increases; efferent constriction maintains GFR"]
    B --> H["ADH released (non-osmotic stimulus)"]
    A --> I["ANP and BNP fall"]
    F --> J["Na+ and water retention; K+ loss"]
    G --> J
    H --> K["Water retention; concentrated urine"]
    I --> J
```

#### Volume Expansion (e.g., High Salt Intake)

| Hormone | Direction of change | Effect |
| --- | --- | --- |
| ANP/BNP | Increase | Natriuresis and diuresis |
| Renin, angiotensin II, aldosterone | Decrease | Less proximal and distal $\mathrm{Na^+}$ reabsorption |
| ADH | Decrease (with osmolality maintained) | Water diuresis |
| Dopamine | Increase | Proximal natriuresis |
| Sympathetic activity | Decrease | Less $\mathrm{Na^+}$ reabsorption; renal vasodilation |
| Peritubular forces | Lower oncotic, higher hydrostatic pressure | Less proximal reabsorption (reduced glomerulotubular balance) |

#### Dehydration (High Osmolality, Normal Volume)

Osmoreceptors increase ADH, and thirst is stimulated. The kidney produces a small volume of concentrated urine, and water ingestion restores osmolality. Aldosterone and ANP change little, so sodium excretion remains largely controlled by volume status rather than osmolality.

#### Hyperkalemia

Elevated plasma $\mathrm{K^+}$ directly stimulates aldosterone secretion from the adrenal zona glomerulosa. Aldosterone increases ENaC, ROMK, and $\mathrm{Na^+/K^+}$-ATPase activity in the distal nephron, increasing $\mathrm{K^+}$ secretion. High distal flow and alkalosis augment the effect. This is the principal hormonal feedback regulating plasma $\mathrm{K^+}$.

#### Hypocalcemia

Low plasma $\mathrm{Ca^{2+}}$ raises PTH. PTH increases distal $\mathrm{Ca^{2+}}$ reabsorption, increases phosphaturia, and promotes calcitriol production, restoring plasma $\mathrm{Ca^{2+}}$ at the cost of lower plasma phosphate.

#### Metabolic Acidosis

Acidosis increases proximal ammoniagenesis and net acid excretion. Aldosterone and angiotensin II stimulate $\mathrm{H^+}$ secretion in intercalated cells, and PTH rises, in part by effects on bone buffering. [Inference] The relative contribution of each hormone to the renal adaptive response varies with the type and duration of acid load.

### Hormone Time Courses

| Hormone | Onset | Duration of effect | Mechanism type |
| --- | --- | --- | --- |
| ANP and BNP | Minutes | Minutes (short half-life, about 2 to 3 minutes for ANP) | Second messenger (cGMP) |
| ADH | Minutes (trafficking); hours to days (transcription) | Short half-life (about 10 to 20 minutes) | cAMP; transcription |
| Angiotensin II | Seconds to minutes | Short half-life (about 1 to 2 minutes) | $\mathrm{G_q}$-coupled signaling |
| Aldosterone | About 30 to 90 minutes | Hours to days | Nuclear receptor (genomic) |
| PTH | Minutes | Short half-life (about 3 to 5 minutes) | cAMP and PLC; transcription |
| EPO | Hours to days | Days (red cell maturation) | JAK2-STAT5 |

### Worked Example: Free Water Clearance and ADH Status

```python
def osmolar_clearance(u_osm: float, v: float, p_osm: float) -> float:
    """Osmolar clearance (mL/min) = U_osm x V / P_osm."""
    return u_osm * v / p_osm

def free_water_clearance(u_osm: float, v: float, p_osm: float) -> float:
    return v - osmolar_clearance(u_osm, v, p_osm)

def fractional_excretion(u_x: float, v: float, gfr: float, p_x: float) -> float:
    return (u_x * v) / (gfr * p_x)

def interpret_adh_state(c_h2o: float) -> str:
    if c_h2o > 0:
        return "Net free water excretion: ADH low or ineffective"
    if c_h2o < 0:
        return "Net free water retention: ADH active"
    return "Isosmotic urine: borderline ADH effect"

p_osm = 290.0

cases = {
    "Water load (ADH suppressed)": (80.0, 12.0),
    "Dehydration (high ADH)": (950.0, 0.6),
    "Central diabetes insipidus": (90.0, 14.0),
}

for label, (u_osm, v) in cases.items():
    cosm = osmolar_clearance(u_osm, v, p_osm)
    ch2o = free_water_clearance(u_osm, v, p_osm)
    print(f"{label}: Cosm = {cosm:.2f} mL/min, CH2O = {ch2o:.2f} mL/min -> {interpret_adh_state(ch2o)}")

# Fractional sodium excretion in high vs low aldosterone state
gfr = 120.0
p_na = 140.0
high_aldo = fractional_excretion(20.0, 1.0, gfr, p_na)
low_aldo = fractional_excretion(150.0, 1.5, gfr, p_na)
print(f"FENa (high aldosterone): {high_aldo * 100:.2f}%")
print(f"FENa (low aldosterone): {low_aldo * 100:.2f}%")
```

**Output**



```
Water load (ADH suppressed): Cosm = 3.31 mL/min, CH2O = 8.69 mL/min -> Net free water excretion: ADH low or ineffective
Dehydration (high ADH): Cosm = 1.97 mL/min, CH2O = -1.37 mL/min -> Net free water retention: ADH active
Central diabetes insipidus: Cosm = 4.34 mL/min, CH2O = 9.66 mL/min -> Net free water excretion: ADH low or ineffective
FENa (high aldosterone): 0.12%
FENa (low aldosterone): 1.34%
```

The first three lines illustrate how the sign of $C_{\mathrm{H_2O}}$ tracks ADH status. Central diabetes insipidus and water loading look alike in this single measurement, so the water deprivation test and desmopressin response distinguish them clinically. The last two lines illustrate how a sodium-avid state (high aldosterone) produces a very low fractional sodium excretion. The example values are chosen for demonstration.

### Clinical Tests and Biomarkers

| Test | Purpose | Notes |
| --- | --- | --- |
| Plasma and urine osmolality | Assess ADH effect | Used in polyuria and hyponatremia work-up |
| Water deprivation test with desmopressin | Distinguish central from nephrogenic diabetes insipidus and primary polydipsia | Requires monitoring |
| Plasma renin activity and aldosterone | Evaluate hyperaldosteronism and RAAS state | Aldosterone-to-renin ratio screens for primary aldosteronism; results are affected by posture, diet, and medications |
| Plasma $\mathrm{K^+}$ and urinary $\mathrm{K^+}$ | Assess aldosterone effect | Hypokalemia with inappropriate kaliuresis suggests mineralocorticoid excess |
| BNP or NT-proBNP | Heart failure assessment | Elevated with volume or pressure overload; also rises in renal impairment |
| PTH, calcium, phosphate, 25-hydroxy and 1,25-dihydroxyvitamin D, FGF23 | Mineral metabolism evaluation | Core of CKD-mineral bone disorder assessment |
| Hemoglobin, EPO level | Anemia work-up | Reduced EPO in CKD |

### Common Misconceptions

- **"ADH controls sodium excretion."** ADH mainly controls water reabsorption. Sodium excretion is controlled mainly by aldosterone, angiotensin II, natriuretic peptides, and hemodynamic factors.
- **"Aldosterone increases the amount of sodium reabsorbed by a large fraction of the filtered load."** Aldosterone acts on only a few percent of the filtered load, but it is the final adjustable step, which is why its effects on balance are large.
- **"Hyponatremia always reflects too little sodium."** Hyponatremia usually reflects excess water relative to sodium, often through inappropriate ADH activity.
- **"ANP simply blocks aldosterone."** ANP acts at many levels: glomerular hemodynamics, tubular transport, renin and aldosterone secretion, and ADH release.
- **"PTH lowers calcium excretion everywhere in the nephron."** PTH increases calcium reabsorption in the TAL and DCT, while its major effect on phosphate is to reduce proximal reabsorption.
- **"The kidney only responds to hormones."** The kidney also produces hormones (renin, EPO, calcitriol) and local mediators, and intrinsic autoregulation operates without any hormones.
- **"Angiotensin II only constricts blood vessels."** It also directly stimulates proximal and distal tubular transport and aldosterone secretion.

**Key Points**

- Hormonal control of kidney function is organized around stimulus, source, receptor, nephron target, and net effect for each hormone.
- ADH controls water reabsorption in the collecting duct through $\mathrm{V_2}$ receptors, cAMP, and AQP2 trafficking, and also raises urea permeability and TAL transport to support the medullary gradient.
- The renin-angiotensin-aldosterone system defends extracellular volume and blood pressure: angiotensin II maintains GFR and stimulates proximal reabsorption, and aldosterone increases distal $\mathrm{Na^+}$ reabsorption and $\mathrm{K^+}$ and $\mathrm{H^+}$ secretion.
- Natriuretic peptides (ANP, BNP, urodilatin) act through cGMP to raise GFR, inhibit $\mathrm{Na^+}$ and water reabsorption, and suppress renin, aldosterone, and ADH.
- PTH, calcitriol, and FGF23 regulate calcium and phosphate handling, and the kidney itself activates vitamin D.
- The kidney is also an endocrine organ: it secretes renin, erythropoietin, and calcitriol, and its failure produces hypertension, anemia, and mineral-bone disorders.
- Local mediators (prostaglandins, nitric oxide, adenosine, dopamine, endothelin) fine-tune hemodynamics and transport, and drugs that interfere with them (NSAIDs, ACE inhibitors, ARBs) have predictable renal effects.

**Conclusion**

Hormones link the kidney to the body's needs. ADH sets water balance, the RAAS and natriuretic peptides set sodium and volume balance, aldosterone governs potassium and distal sodium handling, PTH, calcitriol, and FGF23 govern calcium and phosphate, and the kidney in turn produces renin, erythropoietin, and calcitriol. Each hormone acts on defined nephron segments through defined receptors and transporters, which explains both normal homeostasis and the pattern of disease and drug effects when a pathway is disturbed.

**Related Topics**

- Antidiuretic hormone and aquaporin regulation
- Renin-angiotensin-aldosterone system and hypertension
- Natriuretic peptides and heart failure
- Calcium and phosphate homeostasis (PTH, vitamin D, FGF23)
- Disorders of water and sodium balance (diabetes insipidus, SIADH, hyponatremia)
- Potassium homeostasis and disorders
- Diuretic pharmacology
- Chronic kidney disease: anemia and mineral-bone disorder
- Tubuloglomerular feedback and renal autoregulation
- Neuroendocrine control of thirst and fluid intake
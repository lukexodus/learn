## Adrenal Gland


### Overview

The adrenal glands, positioned atop each kidney, are functionally divided into two embryologically and physiologically distinct components: the adrenal cortex, which synthesizes steroid hormones organized into three concentric functional zones, and the adrenal medulla, which functions as a specialized sympathetic ganglion secreting catecholamines directly into the bloodstream. This dual structure allows the adrenal gland to mediate both sustained, slower hormonal stress responses (cortex) and rapid, acute neuroendocrine responses (medulla) within a single anatomical organ.

### Adrenal Cortex: Zonal Organization

The adrenal cortex is organized into three histologically and functionally distinct zones, each expressing a distinct complement of steroidogenic enzymes that determines its final hormone product — a principle often summarized mnemonically as "salt, sugar, sex" corresponding to the three zones from outer to inner.

| Zone | Hormone Produced | Primary Regulator |
| --- | --- | --- |
| Zona glomerulosa (outermost) | Aldosterone (mineralocorticoid) | Renin-angiotensin system (angiotensin II); serum K⁺ |
| Zona fasciculata (middle) | Cortisol (glucocorticoid) | ACTH (hypothalamic-pituitary-adrenal axis) |
| Zona reticularis (innermost) | Androgens (DHEA, androstenedione) | ACTH |

**Key Points**

- Zona glomerulosa lacks 17α-hydroxylase, restricting it to mineralocorticoid production; zona fasciculata and reticularis possess this enzyme, permitting glucocorticoid and androgen synthesis, respectively — this differential enzyme expression is the molecular basis for the zone-specific hormone output.
- All three zones share cholesterol as the common steroidogenic precursor, with the specific enzymatic pathway expressed determining the final hormone product of each zone.

```mermaid
flowchart TD
    A[Cholesterol] --> B[Zona glomerulosa]
    A --> C[Zona fasciculata]
    A --> D[Zona reticularis]
    B --> B1[Aldosterone - no 17-alpha-hydroxylase]
    C --> C1[Cortisol]
    D --> D1[Androgens: DHEA, androstenedione]
```

### Diagram: Adrenal Gland Cross-Section (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260">
<text x="200" y="20" font-size="14" font-weight="bold" text-anchor="middle">Adrenal Gland Zonation (svg_diagram)</text>
<ellipse cx="200" cy="140" rx="150" ry="100" fill="#f2e0c8" stroke="black" />
<text x="60" y="60" font-size="10">Zona glomerulosa (aldosterone)</text>
<ellipse cx="200" cy="140" rx="120" ry="78" fill="#e8c68c" stroke="black" />
<text x="80" y="90" font-size="10">Zona fasciculata (cortisol)</text>
<ellipse cx="200" cy="140" rx="85" ry="55" fill="#d9a86a" stroke="black" />
<text x="150" y="115" font-size="10">Zona reticularis</text>
<text x="155" y="128" font-size="9">(androgens)</text>
<ellipse cx="200" cy="140" rx="45" ry="28" fill="#c9432c" stroke="black" />
<text x="165" y="145" font-size="10" fill="white">Medulla</text>
</svg>

### Cortisol: Synthesis, Regulation, and Function

- Regulated by the hypothalamic-pituitary-adrenal (HPA) axis: hypothalamic CRH stimulates pituitary ACTH secretion, which stimulates zona fasciculata cortisol synthesis via a Gs-coupled melanocortin 2 receptor (MC2R), increasing intracellular cAMP and upregulating steroidogenic enzyme activity.
- Exhibits a pronounced **circadian rhythm**, with peak secretion in the early morning and a nadir around midnight, reflecting hypothalamic circadian pacemaker (suprachiasmatic nucleus) influence over CRH secretion.
- **Physiological (basal) functions**: promotes hepatic gluconeogenesis, mobilizes amino acids from skeletal muscle and fatty acids from adipose tissue as gluconeogenic/metabolic substrates, and maintains vascular responsiveness to catecholamines (a permissive effect).
- **Stress-response functions**: cortisol secretion increases substantially during physical or psychological stress, supporting increased glucose availability and modulating immune/inflammatory activity.
- At pharmacological or markedly elevated pathological concentrations, cortisol exerts significant anti-inflammatory and immunosuppressive effects, the basis for therapeutic glucocorticoid use in autoimmune and inflammatory conditions.

$$\text{CRH} \rightarrow \text{ACTH} \rightarrow \text{Cortisol} \dashrightarrow \text{(negative feedback on CRH, ACTH)}$$

### Aldosterone: Synthesis, Regulation, and Function

- Primarily regulated by the **renin-angiotensin-aldosterone system (RAAS)**: reduced renal perfusion pressure or reduced distal tubular sodium delivery stimulates juxtaglomerular cell renin release, which cleaves angiotensinogen to angiotensin I; angiotensin-converting enzyme (ACE, predominantly in pulmonary vasculature) converts this to angiotensin II, which directly stimulates zona glomerulosa aldosterone synthesis (via a Gq-coupled AT1 receptor).
- Also directly stimulated by elevated serum K⁺ acting directly on zona glomerulosa cells, independent of the renin-angiotensin cascade — a second, parallel regulatory input reflecting aldosterone's dual role in both sodium/volume and potassium homeostasis.
- Acts on renal distal tubule and collecting duct principal cells via the mineralocorticoid receptor (an intracellular/nuclear receptor, consistent with its steroid hormone class), upregulating epithelial sodium channels (ENaC) and Na⁺/K⁺-ATPase, promoting net sodium reabsorption (with accompanying water reabsorption, supporting blood volume/pressure) and potassium/hydrogen ion secretion.

```mermaid
flowchart TD
    A[Reduced renal perfusion] --> B[Renin release from juxtaglomerular cells]
    B --> C[Angiotensinogen to Angiotensin I]
    C --> D[ACE converts to Angiotensin II]
    D --> E[Zona glomerulosa: aldosterone synthesis]
    F[Elevated serum K+] --> E
    E --> G[Renal distal tubule/collecting duct]
    G --> H[Increased Na+ reabsorption, K+/H+ secretion]
```

### Adrenal Androgens

- DHEA and androstenedione are relatively weak androgens produced by the zona reticularis under ACTH regulation; they serve as peripheral precursors that can be converted in target tissues to more potent androgens (testosterone) or estrogens.
- Contribute to **adrenarche**, the pre-pubertal rise in adrenal androgen secretion associated with the development of axillary and pubic hair, occurring somewhat independently of the later gonadal pubertal axis activation.
- [Inference] The physiological significance of adrenal androgens is considered comparatively modest in adult males (where testicular testosterone predominates) but relatively more significant in adult females as a contributing androgen source, given the comparatively lower ovarian androgen output.

### Adrenal Medulla: Catecholamine Synthesis

- Functions as a modified sympathetic ganglion; **chromaffin cells** are directly innervated by preganglionic sympathetic fibers (releasing acetylcholine onto nicotinic receptors), rather than being regulated hormonally in the manner of the adrenal cortex — an important distinction, since it means adrenal medullary secretion is essentially an extension of direct sympathetic nervous system activation rather than a classical hypothalamic-pituitary-regulated endocrine axis.
- Synthesizes catecholamines from tyrosine via a stepwise enzymatic pathway: tyrosine → L-DOPA → dopamine → norepinephrine → **epinephrine** (the final conversion catalyzed by phenylethanolamine N-methyltransferase, PNMT, an enzyme whose expression is notably upregulated by high local cortisol concentration, delivered via the adrenal cortex's direct venous drainage into the medulla — a functional anatomical link between the cortex and medulla).
- The adrenal medulla secretes predominantly epinephrine (approximately 80%) with a smaller proportion of norepinephrine, in contrast to sympathetic postganglionic neurons elsewhere in the body, which release predominantly norepinephrine as their neurotransmitter.

**Key Points**

- The high local cortisol concentration reaching the medulla via the adrenal's internal portal-like venous drainage (cortex-to-medulla) is considered a key factor supporting efficient epinephrine synthesis, illustrating a direct functional interdependence between the cortex and medulla despite their distinct embryological origins (mesoderm for the cortex, neural crest for the medulla).

### Clinical Correlations

- **Cushing's syndrome**: Chronic cortisol excess, whether from a pituitary ACTH-secreting adenoma (Cushing's disease), an autonomous adrenal tumor, ectopic ACTH secretion, or exogenous glucocorticoid administration, producing characteristic features including central obesity, hyperglycemia, hypertension, and skin changes.
- **Addison's disease**: Primary adrenal insufficiency, most commonly autoimmune in origin, causing deficiency of both cortisol and aldosterone (since the entire cortex is affected), presenting with hypotension, hyperkalemia, hyponatremia, and characteristic hyperpigmentation (from elevated ACTH/POMC-derived peptides due to loss of cortisol negative feedback).
- **Congenital adrenal hyperplasia**: Most commonly due to 21-hydroxylase deficiency, impairing cortisol (and often aldosterone) synthesis; the resulting loss of negative feedback drives excess ACTH secretion, shunting steroidogenic precursors toward the unaffected androgen synthesis pathway, producing androgen excess alongside variable glucocorticoid/mineralocorticoid deficiency depending on enzyme deficiency severity.
- **Pheochromocytoma**: A catecholamine-secreting tumor of adrenal medullary chromaffin cells, producing episodic or sustained hypertension, palpitations, and diaphoresis, reflecting excess and often poorly regulated catecholamine release.
- **Conn's syndrome (primary hyperaldosteronism)**: Typically due to an aldosterone-producing adrenal adenoma, causing hypertension with hypokalemia and suppressed renin activity (distinguishing it from secondary hyperaldosteronism, where renin is elevated).

**Related Topics**

- Hormone classes and steroidogenesis pathways
- Hypothalamic-pituitary-adrenal axis and the stress response
- Renin-angiotensin-aldosterone system and blood pressure regulation
- Sympathetic nervous system physiology and catecholamine signaling
- Congenital adrenal hyperplasia enzyme deficiency patterns
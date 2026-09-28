## Hypothalamus and Pituitary


### Overview

The hypothalamic-pituitary axis functions as the master coordinating unit of the endocrine system, integrating neural input (from higher brain centers, circadian pacemakers, and peripheral feedback signals) with hormonal output that regulates nearly every major peripheral endocrine gland. The hypothalamus and pituitary are anatomically and functionally divided into two distinct regulatory arrangements — one neural, one vascular — corresponding to the posterior and anterior pituitary lobes, respectively.

### Anatomical Organization

- The **pituitary gland (hypophysis)** sits within the sella turcica of the sphenoid bone, connected to the hypothalamus above via the **infundibulum (pituitary stalk)**.
- Divided into two embryologically, structurally, and functionally distinct lobes:
  - **Posterior pituitary (neurohypophysis)**: derived from neural tissue (a downgrowth of the diencephalon), functioning essentially as an extension of hypothalamic neural tissue.
  - **Anterior pituitary (adenohypophysis)**: derived from Rathke's pouch (an outpocketing of oral ectoderm), a true glandular endocrine tissue regulated by the hypothalamus via a specialized vascular connection.

### Posterior Pituitary: Neurosecretory Mechanism

- Hormones (**oxytocin** and **antidiuretic hormone/ADH, vasopressin**) are synthesized in hypothalamic magnocellular neurons, whose cell bodies reside in the **supraoptic** and **paraventricular nuclei**.
- These neurons project their axons directly down the infundibulum, terminating within the posterior pituitary itself; the hormones are transported along the axon (axonal transport) and stored in nerve terminal vesicles within the posterior pituitary until release.
- Release occurs via classical neurosecretion: an action potential arriving at the axon terminal triggers voltage-gated Ca²⁺ channel opening and calcium-dependent exocytosis, releasing the hormone directly into the posterior pituitary's capillary bed for systemic circulation.
- **Key Points**: The posterior pituitary itself synthesizes no hormones; it functions purely as a storage and release site for hormones synthesized in the hypothalamus, distinguishing its regulatory mechanism fundamentally from the anterior pituitary.

```mermaid
flowchart TD
    A[Supraoptic/paraventricular nuclei: hormone synthesis] --> B[Axonal transport down infundibulum]
    B --> C[Storage in posterior pituitary nerve terminals]
    C --> D{Action potential arrives}
    D --> E[Ca2+ influx, vesicle exocytosis]
    E --> F[ADH or oxytocin released into systemic circulation]
```

### Anterior Pituitary: Hypophyseal Portal System

- The anterior pituitary is regulated by hypothalamic **releasing** and **inhibiting hormones**, synthesized by parvocellular neurons in the hypothalamus and secreted into a specialized vascular structure called the **hypophyseal portal system**.
- This portal system consists of a primary capillary plexus in the median eminence (hypothalamus) draining into portal veins that descend the infundibulum and form a second capillary plexus within the anterior pituitary itself — allowing hypothalamic hormones to reach anterior pituitary cells at high local concentration without first being diluted into the systemic circulation.
- Hypothalamic hormones bind receptors on specific anterior pituitary cell populations, each secreting a distinct trophic hormone that acts on further downstream peripheral endocrine glands (in most, but not all, axes).

### Diagram: Hypophyseal Portal System (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 260">
<text x="200" y="20" font-size="14" font-weight="bold" text-anchor="middle">Hypophyseal Portal System (svg_diagram)</text>
<ellipse cx="200" cy="50" rx="70" ry="20" fill="#e8c68c" stroke="black" />
<text x="150" y="55" font-size="9">Hypothalamus (median eminence)</text>
<circle cx="170" cy="80" r="6" fill="#c9432c" />
<circle cx="230" cy="80" r="6" fill="#c9432c" />
<text x="240" y="85" font-size="8">Primary capillary plexus</text>
<line x1="180" y1="90" x2="180" y2="160" stroke="#3a6fd8" stroke-width="4" />
<line x1="220" y1="90" x2="220" y2="160" stroke="#3a6fd8" stroke-width="4" />
<text x="245" y="130" font-size="8">Portal veins</text>
<ellipse cx="200" cy="190" rx="70" ry="30" fill="#a8d0e8" stroke="black" />
<text x="150" y="195" font-size="9">Anterior pituitary</text>
<circle cx="180" cy="200" r="5" fill="#c9432c" />
<circle cx="220" cy="200" r="5" fill="#c9432c" />
<text x="120" y="230" font-size="8">Secondary capillary plexus → systemic circulation</text>
</svg>

### Anterior Pituitary Cell Types and Their Hormones

| Cell Type | Hormone(s) Secreted | Hypothalamic Regulator | Primary Target |
| --- | --- | --- | --- |
| Corticotrophs | Adrenocorticotropic hormone (ACTH) | CRH (stimulatory) | Adrenal cortex |
| Thyrotrophs | Thyroid-stimulating hormone (TSH) | TRH (stimulatory) | Thyroid gland |
| Gonadotrophs | Luteinizing hormone (LH), Follicle-stimulating hormone (FSH) | GnRH (stimulatory) | Gonads |
| Somatotrophs | Growth hormone (GH) | GHRH (stimulatory), somatostatin (inhibitory) | Liver (IGF-1) and direct tissue effects |
| Lactotrophs | Prolactin | Dopamine (inhibitory, tonic); TRH (stimulatory, minor) | Mammary gland |

**Key Points**

- Prolactin is regulated primarily by tonic hypothalamic **inhibition** (dopamine) rather than predominant stimulatory drive, a notable exception to the stimulatory-releasing-hormone pattern of the other anterior pituitary axes; consequently, interruption of the hypothalamic-pituitary connection (e.g., pituitary stalk compression) characteristically increases prolactin secretion while decreasing secretion of the other anterior pituitary hormones, since it removes tonic dopamine inhibition while simultaneously removing stimulatory releasing hormone input to the other cell types.

```mermaid
flowchart TD
    A[Hypothalamus] -->|CRH| B[Corticotrophs: ACTH]
    A -->|TRH| C[Thyrotrophs: TSH]
    A -->|GnRH| D[Gonadotrophs: LH, FSH]
    A -->|GHRH stimulates, somatostatin inhibits| E[Somatotrophs: GH]
    A -->|Dopamine inhibits| F[Lactotrophs: Prolactin]
    B --> G[Adrenal cortex: cortisol]
    C --> H[Thyroid: T3/T4]
    D --> I[Gonads: sex steroids, gametogenesis]
    E --> J[Liver: IGF-1; direct tissue metabolic effects]
```

### Negative Feedback Regulation

Most anterior pituitary axes are organized as a three-tier hierarchical system: hypothalamus → anterior pituitary → peripheral endocrine gland, with the peripheral gland's hormone output exerting negative feedback at both the hypothalamic and pituitary levels (**long-loop feedback**), and, in some axes, the anterior pituitary trophic hormone itself feeding back on hypothalamic secretion (**short-loop feedback**).

**Example**: In the hypothalamic-pituitary-adrenal (HPA) axis, hypothalamic CRH stimulates pituitary ACTH release, which stimulates adrenal cortisol secretion; circulating cortisol then inhibits both hypothalamic CRH and pituitary ACTH secretion, forming the long-loop negative feedback that maintains cortisol within an appropriate physiological range under basal, non-stressed conditions.

$$\text{CRH} \rightarrow \text{ACTH} \rightarrow \text{Cortisol} \dashrightarrow (\text{inhibits CRH and ACTH})$$

### Diagram: Long-Loop Negative Feedback in the HPA Axis (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 420 220">
<text x="210" y="20" font-size="14" font-weight="bold" text-anchor="middle">HPA Axis Feedback (svg_diagram)</text>
<rect x="30" y="50" width="100" height="40" fill="#e8c68c" stroke="black" />
<text x="40" y="75" font-size="10">Hypothalamus (CRH)</text>
<rect x="170" y="50" width="100" height="40" fill="#a8d0e8" stroke="black" />
<text x="185" y="75" font-size="10">Ant. pituitary (ACTH)</text>
<rect x="310" y="50" width="90" height="40" fill="#f2c68c" stroke="black" />
<text x="320" y="75" font-size="10">Adrenal (Cortisol)</text>
<line x1="130" y1="70" x2="170" y2="70" stroke="black" marker-end="url(#a1)" />
<line x1="270" y1="70" x2="310" y2="70" stroke="black" marker-end="url(#a1)" />
<path d="M355,90 Q355,160 80,160 Q80,150 80,90" stroke="#c9432c" stroke-dasharray="4,3" fill="none" marker-end="url(#a2)" />
<text x="130" y="180" font-size="9" fill="#c9432c">Negative feedback (inhibits CRH and ACTH)</text>
</svg>

### Hypothalamic Control Beyond Trophic Axes

- The hypothalamus also integrates broader homeostatic and neuroendocrine functions beyond the classical anterior pituitary trophic axes, including thermoregulation (via the preoptic area), circadian rhythm entrainment (via the suprachiasmatic nucleus, indirectly influencing pineal melatonin secretion), thirst and osmoregulation (influencing ADH secretion directly), and appetite regulation (via arcuate nucleus neuropeptide signaling).

### Clinical Correlations

- **Pituitary adenomas**: Benign tumors arising from a specific anterior pituitary cell type can cause hormone hypersecretion syndromes (e.g., prolactinoma causing hyperprolactinemia, somatotroph adenoma causing acromegaly/gigantism) or, via mass effect compressing the pituitary stalk, disrupt the balance described above (elevated prolactin from loss of dopamine inhibition, alongside reduced secretion of other anterior pituitary hormones from loss of stimulatory hypothalamic input).
- **Diabetes insipidus**: Central diabetes insipidus results from impaired ADH synthesis or release (e.g., due to hypothalamic/posterior pituitary damage), producing excessive dilute urine output; distinguished from nephrogenic diabetes insipidus, in which ADH secretion is normal but renal tubular responsiveness to ADH is impaired.
- **Sheehan syndrome**: Postpartum pituitary infarction (classically following severe obstetric hemorrhage and hypotension) can cause panhypopituitarism, reflecting the anterior pituitary's substantial dependence on adequate perfusion via the hypophyseal portal system, which may be particularly vulnerable during the physiologic pituitary enlargement of pregnancy. [Inference]

**Related Topics**

- Hormone classes and receptor-level signal transduction mechanisms
- Hypothalamic-pituitary-adrenal (HPA) axis and the stress response
- Growth hormone physiology and IGF-1 signaling
- Water balance regulation: ADH, thirst, and renal concentrating mechanisms
- Pituitary adenoma classification and clinical presentation
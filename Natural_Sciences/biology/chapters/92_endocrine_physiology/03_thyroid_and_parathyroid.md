## Thyroid and Parathyroid


### Overview

The thyroid and parathyroid glands, though anatomically adjacent in the neck, regulate two distinct physiological systems: the thyroid governs systemic metabolic rate via thyroid hormone, while the parathyroid glands govern calcium and phosphate homeostasis via parathyroid hormone. Both are frequently paired in physiological curricula due to their proximity and their shared reliance on tightly regulated negative feedback loops, but their hormones, target tissues, and regulatory triggers are functionally independent.

---

## Part I: Thyroid Gland

### Follicular Structure and Hormone Synthesis

- The thyroid gland is composed of spherical **follicles**, each lined by a single layer of follicular epithelial cells surrounding a lumen filled with **colloid**, a proteinaceous fluid containing **thyroglobulin**, the large glycoprotein precursor of thyroid hormone.

**Synthesis Steps**

1. **Iodide trapping**: Follicular cells actively transport iodide from blood into the cell via the **sodium-iodide symporter (NIS)**, against its concentration gradient.
2. **Iodide oxidation and organification**: Thyroid peroxidase (TPO) oxidizes iodide and attaches it to tyrosine residues on thyroglobulin within the colloid, forming monoiodotyrosine (MIT) and diiodotyrosine (DIT).
3. **Coupling**: TPO catalyzes coupling of MIT and DIT residues: two DIT molecules couple to form **T4 (thyroxine)**; one MIT and one DIT couple to form **T3 (triiodothyronine)**.
4. **Storage**: Iodinated thyroglobulin is stored extracellularly within the follicular colloid, representing a substantial reservoir of preformed hormone, distinguishing the thyroid from most other endocrine glands, which store comparatively little preformed hormone.
5. **Release**: Upon TSH stimulation, follicular cells endocytose colloid, and lysosomal proteolysis cleaves T3/T4 from thyroglobulin, releasing free hormone into the bloodstream.

```mermaid
flowchart TD
    A[Iodide uptake via NIS] --> B[Oxidation by thyroid peroxidase]
    B --> C[Organification: iodination of tyrosine on thyroglobulin]
    C --> D[Coupling: MIT+DIT to T3, DIT+DIT to T4]
    D --> E[Storage as iodinated thyroglobulin in colloid]
    E --> F[TSH stimulates colloid endocytosis]
    F --> G[Lysosomal proteolysis releases T3/T4 into blood]
```

### Peripheral Conversion and Receptor Action

- T4 is secreted in far greater quantity than T3, but **T3 is the biologically more potent form**, binding the nuclear thyroid hormone receptor with substantially higher affinity.
- Peripheral tissues convert T4 to T3 via **5'-deiodinase** enzymes, meaning T4 functions largely as a circulating prohormone reservoir for local, tissue-level T3 generation — allowing individual tissues some capacity to regulate their own local thyroid hormone activity independent of circulating T4 concentration alone.
- Both T3 and T4 circulate mostly protein-bound (chiefly to thyroxine-binding globulin), with only the small free fraction biologically active, consistent with the general lipophilic-hormone transport pattern.
- Acts via the nuclear (intracellular) receptor mechanism common to lipophilic hormones, altering gene transcription broadly across nearly all tissues, consistent with thyroid hormone's role in regulating basal metabolic rate globally rather than in a single restricted target organ.

### Regulation: Hypothalamic-Pituitary-Thyroid Axis

$$\text{TRH (hypothalamus)} \rightarrow \text{TSH (anterior pituitary)} \rightarrow \text{T3/T4 (thyroid)} \dashrightarrow \text{(negative feedback on TRH and TSH)}$$

- Elevated circulating T3/T4 inhibits both hypothalamic TRH and pituitary TSH secretion, forming the classical long-loop negative feedback loop governing thyroid hormone homeostasis.

### Diagram: Thyroid Follicle Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 240">
<text x="200" y="20" font-size="14" font-weight="bold" text-anchor="middle">Thyroid Follicle (svg_diagram)</text>
<circle cx="200" cy="130" r="90" fill="#f2e6a8" stroke="black" stroke-width="8" />
<text x="165" y="135" font-size="11">Colloid</text>
<text x="150" y="150" font-size="9">(thyroglobulin)</text>
<text x="60" y="60" font-size="9">Follicular epithelial cell</text>
<circle cx="120" cy="60" r="4" fill="black" />
<text x="290" y="60" font-size="9">Basement membrane</text>
</svg>

### Functions of Thyroid Hormone

- Increases basal metabolic rate via upregulated Na⁺/K⁺-ATPase expression and increased mitochondrial oxidative activity across most tissues.
- Essential for normal neurological development, particularly in the perinatal period; severe untreated congenital hypothyroidism causes irreversible intellectual disability (historically termed cretinism), underscoring the critical developmental window-dependence of this specific function.
- Permissive effects on catecholamine sensitivity, including upregulation of β-adrenergic receptor expression in cardiac tissue, contributing to the tachycardia and increased cardiac output characteristic of hyperthyroid states.

### Calcitonin

- Secreted by parafollicular (C) cells, distinct from the follicular cells responsible for T3/T4 synthesis, but anatomically located within the thyroid gland.
- Lowers serum calcium by inhibiting osteoclast activity; considered to play a comparatively modest physiological role in adult human calcium homeostasis relative to PTH and vitamin D, based on the relatively mild clinical consequences observed after total thyroidectomy (which removes the calcitonin source) or medullary thyroid carcinoma (which can markedly elevate calcitonin), neither of which characteristically produces major independent derangements in calcium homeostasis. [Inference]

---

## Part II: Parathyroid Glands

### Anatomy and PTH Synthesis

- Typically four small glands embedded on the posterior surface of the thyroid gland (though number and location can vary anatomically), composed predominantly of **chief cells**, which synthesize and secrete **parathyroid hormone (PTH)**.
- PTH secretion is regulated directly by the **calcium-sensing receptor (CaSR)**, a Gq-coupled GPCR on the chief cell surface that detects extracellular ionized calcium concentration — critically, this represents direct feedback regulation without requiring an intervening hypothalamic-pituitary axis, distinguishing parathyroid regulation from most other classical endocrine axes.
- Low extracellular Ca²⁺ reduces CaSR activation, stimulating PTH secretion; elevated extracellular Ca²⁺ activates CaSR, suppressing PTH secretion — a direct, single-tier negative feedback loop.

### PTH Actions

| Target Tissue | Effect |
| --- | --- |
| Bone | Stimulates osteoblast RANKL expression, promoting osteoclastogenesis and net bone resorption, releasing Ca²⁺ and phosphate |
| Kidney | Increases distal tubular Ca²⁺ reabsorption; decreases proximal tubular phosphate reabsorption (phosphaturic effect); stimulates renal 1α-hydroxylase, increasing active vitamin D (calcitriol) synthesis |
| Intestine | Indirect effect via increased calcitriol, which promotes intestinal Ca²⁺ and phosphate absorption |

**Key Points**

- PTH's net effect is to raise serum calcium while simultaneously lowering serum phosphate (via the renal phosphaturic effect), despite also releasing phosphate from bone — the renal effect predominates in determining net serum phosphate change, an important distinction for interpreting clinical calcium/phosphate panels in parathyroid disease.

```mermaid
flowchart TD
    A[Decreased serum Ca2+] --> B[Reduced CaSR activation on chief cells]
    B --> C[Increased PTH secretion]
    C --> D[Bone: increased RANKL, resorption]
    C --> E[Kidney: increased Ca2+ reabsorption, decreased phosphate reabsorption]
    C --> F[Kidney: increased 1-alpha-hydroxylase, more calcitriol]
    F --> G[Intestine: increased Ca2+ and phosphate absorption]
    D --> H[Serum Ca2+ rises]
    E --> H
    G --> H
    H --> I[Restored CaSR activation, PTH secretion decreases]
```

### Clinical Correlations

- **Hypothyroidism**: Reduced metabolic rate, cold intolerance, weight gain, bradycardia, and fatigue; primary hypothyroidism (thyroid gland failure) is characterized by elevated TSH with low T3/T4, reflecting loss of negative feedback, in contrast to central (secondary) hypothyroidism, where both TSH and T3/T4 are low.
- **Graves' disease**: An autoimmune condition in which thyroid-stimulating immunoglobulins (TSIs) activate the TSH receptor, causing sustained excess thyroid hormone production independent of normal TSH regulation, producing hyperthyroidism with characteristically suppressed TSH.
- **Primary hyperparathyroidism**: Most commonly caused by a parathyroid adenoma autonomously secreting excess PTH, producing hypercalcemia with inappropriately normal or elevated PTH (rather than the appropriately suppressed PTH expected in response to hypercalcemia from another cause).
- **Secondary hyperparathyroidism**: Compensatory PTH elevation in response to chronic hypocalcemia, commonly seen in chronic kidney disease (due to impaired renal 1α-hydroxylase activity and consequent reduced calcitriol production, secondarily reducing intestinal calcium absorption).
- **DiGeorge syndrome**: Congenital absence or hypoplasia of the parathyroid glands (along with the thymus), resulting in hypoparathyroidism and consequent hypocalcemia, typically presenting with neonatal tetany or seizures.

**Related Topics**

- Hormone classes and receptor mechanisms: nuclear versus surface receptor signaling
- Hypothalamic-pituitary axis and negative feedback regulation
- Bone structure and remodeling: RANK/RANKL/OPG pathway
- Vitamin D synthesis and calcium/phosphate homeostasis
- Autoimmune endocrine disease: Graves' disease and Hashimoto's thyroiditis
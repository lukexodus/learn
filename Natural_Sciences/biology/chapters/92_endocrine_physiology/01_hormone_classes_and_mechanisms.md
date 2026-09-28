## Hormone Classes and Mechanisms


### Overview

Hormones are chemical messengers secreted by endocrine glands or specialized cells directly into the bloodstream, acting on distant target tissues bearing specific receptors. Hormones are classified structurally into three principal chemical classes — steroid, amino-acid-derived (amine), and peptide/protein hormones — and this structural classification directly determines their solubility, transport mechanism, receptor location, and signal transduction mechanism, forming a unifying organizational framework for endocrine physiology.

### Structural Classification of Hormones

**Steroid Hormones**

- Derived from cholesterol; lipophilic (fat-soluble), allowing passive diffusion across the plasma membrane.
- Includes glucocorticoids (e.g., cortisol), mineralocorticoids (e.g., aldosterone), and the gonadal/sex steroids (androgens, estrogens, progestins).
- Because of their lipophilicity, steroid hormones circulate in blood largely bound to carrier proteins (e.g., cortisol-binding globulin, sex hormone-binding globulin), with only a small free fraction biologically active at any given time.

**Amine Hormones**

- Derived from single amino acids (tyrosine or tryptophan).
- **Catecholamines** (epinephrine, norepinephrine, dopamine): derived from tyrosine; hydrophilic, behaving functionally like peptide hormones (surface receptor binding, second-messenger signaling).
- **Thyroid hormones** (T3, T4): also tyrosine-derived, but distinctively lipophilic due to iodination and structural modification, behaving functionally like steroid hormones (intracellular/nuclear receptor binding) despite their amine origin — an important exception to the general amine-hormone pattern.
- **Melatonin**: derived from tryptophan; lipophilic, able to cross the blood-brain barrier and plasma membranes readily.

**Peptide and Protein Hormones**

- Range from small peptides (e.g., antidiuretic hormone, a 9-amino-acid peptide) to large glycoproteins (e.g., follicle-stimulating hormone).
- Hydrophilic; synthesized as larger precursor molecules (preprohormones, then prohormones) that undergo proteolytic processing before or during secretion.
- Stored in secretory vesicles and released via calcium-dependent exocytosis upon appropriate stimulation, in contrast to steroid hormones, which are generally synthesized and released on demand rather than pre-stored in significant quantity.

```mermaid
flowchart TD
    A[Hormone classes] --> B[Steroid: cholesterol-derived]
    A --> C[Amine: tyrosine or tryptophan-derived]
    A --> D[Peptide/protein]
    B --> B1[Lipophilic, intracellular receptor]
    C --> C1[Catecholamines: hydrophilic, surface receptor]
    C --> C2[Thyroid hormones: lipophilic, intracellular receptor]
    D --> D1[Hydrophilic, surface receptor]
```

### Signal Transduction Mechanisms

**Intracellular (Nuclear) Receptor Mechanism — Steroid and Thyroid Hormones**

1. The lipophilic hormone diffuses across the plasma membrane directly.
2. Binds to a cytoplasmic or nuclear receptor (a member of the nuclear receptor superfamily), often already residing in the nucleus (e.g., thyroid hormone receptor) or translocating to the nucleus upon ligand binding (e.g., many steroid receptors, which are held inactive in the cytoplasm by chaperone proteins such as heat shock protein 90 until hormone binding).
3. The hormone-receptor complex acts as a ligand-activated transcription factor, binding specific DNA sequences termed **hormone response elements (HREs)**.
4. This alters gene transcription, ultimately changing the cell's protein synthesis profile.

**Key Points**

- Because this mechanism requires new protein synthesis, steroid and thyroid hormone effects generally have a comparatively slow onset (hours to days) but tend to produce sustained, longer-lasting effects — a functional trade-off relative to the rapid-onset, shorter-duration effects typical of surface-receptor-mediated peptide/catecholamine signaling.

**Surface Receptor Mechanisms — Peptide and Catecholamine Hormones**

Because peptide and catecholamine hormones cannot cross the lipid bilayer, they act via cell-surface receptors, most commonly through one of two major mechanisms:

*G-protein-coupled receptor (GPCR) signaling*

- Hormone binding activates a heterotrimeric G-protein, which modulates downstream effector enzymes, generating intracellular second messengers.
- **Gs-coupled**: activates adenylyl cyclase, increasing cyclic AMP (cAMP), which activates protein kinase A (PKA) (e.g., glucagon, ACTH, TSH, epinephrine acting on β-adrenergic receptors).
- **Gi-coupled**: inhibits adenylyl cyclase, decreasing cAMP (e.g., somatostatin).
- **Gq-coupled**: activates phospholipase C, generating IP₃ (triggering intracellular Ca²⁺ release) and diacylglycerol (DAG, activating protein kinase C) (e.g., GnRH, TRH, epinephrine acting on α1-adrenergic receptors).

*Receptor tyrosine kinase (RTK) signaling*

- Hormone binding induces receptor dimerization and autophosphorylation of intracellular tyrosine residues, creating docking sites for downstream signaling proteins.
- Activates cascades including the Ras-MAPK pathway (promoting cell growth/proliferation-related gene transcription) and the PI3K-Akt pathway.
- **Example**: Insulin signals via a receptor tyrosine kinase mechanism; receptor autophosphorylation recruits insulin receptor substrate (IRS) proteins, activating PI3K-Akt signaling that promotes GLUT4 translocation to the cell membrane, increasing cellular glucose uptake.

```mermaid
flowchart TD
    A[Peptide/catecholamine hormone binds surface receptor] --> B{Receptor type}
    B -->|GPCR| C[G-protein activation]
    C --> D[Gs: increased cAMP, PKA activation]
    C --> E[Gi: decreased cAMP]
    C --> F[Gq: IP3/DAG, Ca2+ release, PKC activation]
    B -->|Receptor tyrosine kinase| G[Receptor dimerization, autophosphorylation]
    G --> H[Ras-MAPK and PI3K-Akt cascades]
```

### Diagram: Comparative Signaling Mechanisms (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<text x="250" y="20" font-size="14" font-weight="bold" text-anchor="middle">Steroid vs. Peptide Hormone Signaling (svg_diagram)</text>
<rect x="20" y="40" width="460" height="15" fill="#c9d6e3" />
<text x="200" y="52" font-size="9">Plasma membrane</text>
<circle cx="100" cy="30" r="8" fill="#e8a13a" />
<line x1="100" y1="38" x2="100" y2="110" stroke="#e8a13a" stroke-dasharray="2,2" />
<text x="60" y="75" font-size="9">Steroid diffuses through</text>
<circle cx="100" cy="120" r="15" fill="#3a6fd8" />
<text x="70" y="145" font-size="9">Intracellular receptor</text>
<path d="M100,135 L100,180" stroke="black" />
<text x="60" y="195" font-size="9">Nucleus: alters transcription</text>
<circle cx="380" cy="45" r="8" fill="#c9432c" />
<rect x="360" y="45" width="40" height="15" fill="#7a5230" />
<text x="340" y="75" font-size="9">Peptide binds surface receptor</text>
<path d="M380,60 L380,110" stroke="black" />
<text x="330" y="130" font-size="9">Second messenger cascade</text>
<text x="330" y="150" font-size="9">(cAMP, IP3/DAG, or kinase cascade)</text>
</svg>

### Hormone Transport and Half-Life

| Hormone Class | Blood Transport | Typical Half-Life | Onset of Action |
| --- | --- | --- | --- |
| Steroid | Protein-bound (mostly) | Hours | Slow (hours-days) |
| Thyroid | Protein-bound (mostly) | Days | Slow (days) |
| Catecholamine | Free (unbound) in plasma | Minutes | Rapid (seconds-minutes) |
| Peptide/protein | Free (unbound) in plasma | Minutes | Rapid (minutes) |

- [Inference] The generalization that protein-bound hormones have longer half-lives than free-circulating hormones reflects reduced renal filtration and metabolic clearance of the protein-bound fraction, though exact half-life values vary considerably by specific hormone and are typically drawn from targeted pharmacokinetic studies rather than a single universal rule.

### Regulation of Hormone Secretion: Negative Feedback

- The majority of endocrine axes are regulated by **negative feedback loops**, in which the hormone (or a downstream product/effect it induces) inhibits further secretion, either at the level of the original secreting gland or at an upstream regulatory gland (e.g., hypothalamus, anterior pituitary), maintaining hormone levels within a physiologically appropriate range.
- **Example**: In the hypothalamic-pituitary-thyroid axis, elevated circulating thyroid hormone (T3/T4) inhibits both hypothalamic thyrotropin-releasing hormone (TRH) and anterior pituitary thyroid-stimulating hormone (TSH) secretion, closing the feedback loop and preventing sustained hormone excess.
- **Positive feedback** is comparatively rare in endocrine regulation but does occur in specific contexts (e.g., the LH surge preceding ovulation, driven by rising estrogen from the developing follicle transiently switching from negative to positive feedback on GnRH/LH secretion), and oxytocin release during labor (uterine stretch promoting further oxytocin release, amplifying contractions until parturition is completed).

### Clinical Correlations

- **Receptor and post-receptor resistance syndromes**: Conditions such as androgen insensitivity syndrome (mutated androgen receptor, impairing steroid hormone signal transduction despite normal or elevated hormone levels) and type 2 diabetes (impaired insulin receptor/post-receptor signaling, i.e., insulin resistance) illustrate that endocrine dysfunction can arise from receptor or signaling pathway defects, not solely from abnormal hormone secretion.
- **Exogenous hormone pharmacology**: Understanding structural class and mechanism directly informs pharmacokinetics of hormone-based therapeutics — e.g., oral steroid hormone preparations (protein-bound, slow clearance) versus peptide hormone therapeutics (e.g., insulin), which generally require injection due to rapid gastrointestinal proteolytic degradation if taken orally and comparatively rapid plasma clearance.
- **Paraneoplastic syndromes**: Certain tumors can ectopically secrete hormones (e.g., small cell lung cancer secreting ACTH or ADH), producing clinical syndromes reflecting the mechanism and target-organ effects of the ectopically secreted hormone class.

**Related Topics**

- Hypothalamic-pituitary axis organization and feedback regulation
- Thyroid hormone synthesis, transport, and peripheral conversion (T4 to T3)
- Insulin signaling and the pathophysiology of insulin resistance
- Steroidogenesis pathways and adrenal cortex zonation
- G-protein-coupled receptor pharmacology and second messenger systems
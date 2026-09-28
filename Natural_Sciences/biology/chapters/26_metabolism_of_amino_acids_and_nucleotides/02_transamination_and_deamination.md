## Transamination and Deamination

### Overview

Transamination and deamination are the two principal enzymatic mechanisms by which the α-amino group of amino acids is removed, funneling nitrogen toward excretion (urea cycle) and carbon skeletons toward energy metabolism or biosynthesis. Transamination transfers the amino group to a keto-acid acceptor without net nitrogen loss from the amino acid pool, while deamination releases the amino group as free ammonia, representing the actual point of nitrogen liberation from organic form.

**Key Points**

- Transamination: reversible, transfers α-amino group between amino acid and α-keto acid; catalyzed by aminotransferases (transaminases), requires pyridoxal phosphate (PLP, vitamin B6 derivative)
- Deamination: releases free NH₃; oxidative deamination (primarily glutamate dehydrogenase) is the dominant physiological route
- Nearly all amino acids funnel their amino groups to glutamate via transamination before undergoing deamination — glutamate acts as the central nitrogen-collecting hub
- Products feed the urea cycle (nitrogen) and central metabolism (carbon skeletons)

---

### Transamination

**General reaction**

Aminotransferases catalyze reversible transfer of an α-amino group from an amino acid to an α-keto acid acceptor, most commonly α-ketoglutarate:

$$\text{Amino Acid}_1 + \alpha\text{-Ketoglutarate} \rightleftharpoons \alpha\text{-Keto Acid}_1 + \text{Glutamate}$$

No free ammonia is released or consumed — nitrogen is simply relocated from one carbon skeleton to another.

**Cofactor mechanism (PLP/Ping-Pong Bi-Bi)**

All aminotransferases require **pyridoxal phosphate (PLP)**, covalently bound to a active-site lysine as a Schiff base in the resting enzyme:

1. Incoming amino acid displaces lysine, forming an external aldimine (amino acid–PLP Schiff base)
2. Tautomerization to a quinonoid intermediate, then hydrolysis releases the corresponding α-keto acid, leaving PLP as **pyridoxamine phosphate (PMP)**
3. PMP then transfers its amino group to a second α-keto acid substrate (commonly α-ketoglutarate), regenerating PLP and releasing the new amino acid (commonly glutamate)

This two-stage mechanism is a classic **ping-pong bi-bi kinetic mechanism** — the first product (α-keto acid) is released before the second substrate binds.

**Clinically important aminotransferases**

| Enzyme | Reaction | Clinical relevance |
| --- | --- | --- |
| ALT (alanine aminotransferase) | Alanine + α-KG ⇌ Pyruvate + Glutamate | Elevated serum ALT: relatively liver-specific marker of hepatocellular injury |
| AST (aspartate aminotransferase) | Aspartate + α-KG ⇌ Oxaloacetate + Glutamate | Elevated serum AST: less liver-specific (also cardiac, skeletal muscle); AST/ALT ratio used diagnostically (e.g., >2 suggests alcoholic liver disease) |

**Example**

$$\text{Alanine} + \alpha\text{-Ketoglutarate} \xrightarrow{ALT} \text{Pyruvate} + \text{Glutamate}$$

This reaction underlies the **glucose-alanine cycle**: muscle transaminates pyruvate to alanine for safe nitrogen export, and hepatic ALT reverses the reaction to regenerate pyruvate for gluconeogenesis, with the glutamate-derived nitrogen entering the urea cycle.

---

### Oxidative Deamination

**Central reaction — Glutamate dehydrogenase (GDH)**

Located in the mitochondrial matrix, GDH catalyzes the only major reaction that directly releases free ammonia from glutamate's amino group, using either NAD⁺ or NADP⁺ as cofactor:

$$\text{Glutamate} + NAD(P)^+ + H_2O \rightleftharpoons \alpha\text{-Ketoglutarate} + NH_4^+ + NAD(P)H + H^+$$

Because nearly all amino acids first transfer their amino groups to α-ketoglutarate via transamination (forming glutamate), GDH effectively serves as the convergence point through which the majority of amino acid nitrogen passes en route to ammonia and the urea cycle. This two-step sequence (transamination → oxidative deamination) is sometimes collectively termed **transdeamination**.

**Allosteric regulation of GDH**

- **Activated by**: ADP (signals low energy charge, favoring amino acid oxidation for energy)
- **Inhibited by**: GTP and ATP (signal high energy charge, sparing amino acids)

This allows glutamate dehydrogenase to function as an energy-charge sensor: under low-energy conditions, deamination is favored to feed carbon skeletons into the TCA cycle for ATP production.

```mermaid
flowchart TD
    A[Amino Acid Pool - various amino acids] --> B[Transamination via PLP-dependent aminotransferases]
    B --> C[alpha-Ketoglutarate accepts amino group]
    C --> D[Glutamate formed]
    B --> E[Corresponding alpha-Keto Acid released]
    E --> F[TCA Cycle / Gluconeogenesis / Ketogenesis]
    D --> G[Glutamate Dehydrogenase - oxidative deamination]
    G --> H[Free Ammonia - NH4+]
    G --> C
    H --> I[Urea Cycle]
    G -.activated by ADP.-> G
    G -.inhibited by ATP, GTP.-> G
```

---

### Other Deamination Routes

While GDH is the dominant physiological deamination enzyme, several amino acids undergo direct, non-oxidative or alternative deamination:

- **Serine and threonine**: dehydrated by **serine/threonine dehydratase** (PLP-dependent), directly eliminating the amino group as NH₃ without forming an intermediate imino acid
- **Histidine**: deaminated by histidase to form urocanate, releasing NH₃ directly (non-oxidative)
- **AMP deaminase (purine nucleotide cycle)**: in skeletal muscle, this cycle (AMP → IMP + NH₃, linked to aspartate transamination and fumarate release) provides an alternative ammonia-generating route important during intense exercise, distinct from standard amino acid catabolism

[Inference] The relative flux contribution of the purine nucleotide cycle versus standard transdeamination to total ammonia production during exercise is tissue- and intensity-dependent, and precise quantitative partitioning varies across experimental studies.

---

### Nitrogen and Carbon Fates After Deamination

**Nitrogen fate**: Free ammonia (NH₄⁺) is toxic, particularly to the CNS, and is rapidly incorporated into either:

- **Glutamine** (via glutamine synthetase) — the primary non-toxic ammonia transport form in blood, especially from muscle and brain
- Directly into the **urea cycle** in hepatocyte mitochondria (via carbamoyl phosphate synthetase I)

**Carbon skeleton fate**: The resulting α-keto acids are classified by their metabolic destination:

| Classification | Entry point | Example amino acids |
| --- | --- | --- |
| Glucogenic | Pyruvate or TCA intermediates | Ala, Asp, Glu, Gly, Ser, Val, most others |
| Ketogenic | Acetyl-CoA or acetoacetyl-CoA | Leu, Lys (purely ketogenic) |
| Both | Mixed entry points | Ile, Phe, Tyr, Thr, Trp |

---

### Comparison: Transamination vs. Deamination

| Feature | Transamination | Oxidative Deamination |
| --- | --- | --- |
| Nitrogen fate | Relocated (no net loss from organic pool) | Released as free NH₃ |
| Reversibility | Freely reversible | Reversible in vitro, but physiologically favors deamination under energy-poor conditions |
| Cofactor | PLP | NAD⁺/NADP⁺ |
| Primary enzyme | Aminotransferases (ALT, AST, etc.) | Glutamate dehydrogenase |
| Net effect alone | No net ammonia produced | Ammonia produced, feeding urea cycle |

---

### Common Errors and Clarifications

- Transamination alone does **not** produce free ammonia — this is a frequent student misconception; ammonia is only generated at the deamination step
- Glutamate dehydrogenase is unusual among mitochondrial dehydrogenases in accepting **either** NAD⁺ or NADP⁺, reflecting its dual role in both catabolic (NAD⁺-linked deamination) and, to a lesser extent, biosynthetic (NADPH-linked reductive amination) directions depending on cellular conditions
- AST and ALT elevations are not amino acid metabolism disorders per se — they are enzyme leakage markers reflecting cellular (typically hepatocyte) injury, not impaired transamination capacity

**Related Topics**

- Urea Cycle: Reactions, Regulation, and Disorders
- Glucose-Alanine Cycle
- Purine Nucleotide Cycle in Skeletal Muscle
- Glutamine Synthetase and Ammonia Transport
- Vitamin B6 (Pyridoxine) and PLP-Dependent Enzymes
- Amino Acid Carbon Skeleton Catabolism (Glucogenic vs. Ketogenic Classification)
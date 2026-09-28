## Amino Acid Biosynthesis


### Overview

Amino acid biosynthesis encompasses the pathways by which organisms construct amino acid carbon skeletons from central metabolic intermediates and incorporate nitrogen via transamination or direct amidation. Humans synthesize only the **nonessential** and **conditionally essential** amino acids; the nine essential amino acids must be obtained from diet because humans lack the requisite biosynthetic enzymes (typically for branched-chain, aromatic, or complex-ring biosynthesis).

**Key Points**

- Nonessential amino acids derive from glycolytic, TCA cycle, or pentose phosphate pathway intermediates
- Amino acids are grouped into six biosynthetic families by their metabolic precursor
- Nitrogen incorporation occurs primarily via transamination (using glutamate/α-ketoglutarate) or direct amidation (glutamine, asparagine)
- Essential amino acid pathways (present in plants/microbes, absent in humans) are frequent antibiotic and herbicide targets

---

### Biosynthetic Families Overview

| Precursor | Amino Acids Derived |
| --- | --- |
| α-Ketoglutarate | Glutamate, Glutamine, Proline, Arginine |
| 3-Phosphoglycerate | Serine, Glycine, Cysteine |
| Oxaloacetate | Aspartate, Asparagine |
| Pyruvate | Alanine |
| Phosphoenolpyruvate + Erythrose-4-P | Aromatic amino acids (Phe, Tyr, Trp) — essential in humans |
| Ribose-5-phosphate | Histidine — essential in humans |

---

### Glutamate Family (from α-Ketoglutarate)

**Glutamate synthesis**

Glutamate dehydrogenase catalyzes reductive amination of α-ketoglutarate — the reverse direction of the deamination reaction:

$$\alpha\text{-Ketoglutarate} + NH_4^+ + NADPH + H^+ \rightarrow \text{Glutamate} + NADP^+ + H_2O$$

Glutamate can also be formed via transamination from virtually any amino acid donating its amino group to α-ketoglutarate, making glutamate the central hub of nitrogen metabolism.

**Glutamine synthesis**

**Glutamine synthetase** directly amidates glutamate's side-chain carboxyl using free ammonia, consuming ATP:

$$\text{Glutamate} + NH_4^+ + ATP \rightarrow \text{Glutamine} + ADP + P_i$$

This is the principal route for **detoxifying free ammonia** in tissues such as brain and muscle, forming a non-toxic nitrogen-transport molecule that carries two nitrogen atoms to the liver/kidney.

**Proline synthesis**

Glutamate is phosphorylated, reduced, cyclized, and reduced again (via glutamate-5-semialdehyde and pyrroline-5-carboxylate intermediates) to form proline — a multi-step reductive cyclization.

**Arginine synthesis**

Arginine is synthesized from glutamate via ornithine (through the same intermediates as proline up to glutamate-5-semialdehyde, which transaminates to ornithine), then ornithine enters the urea cycle machinery (citrulline → argininosuccinate → arginine) — meaning arginine synthesis and the urea cycle share enzymatic machinery, explaining arginine's status as only conditionally essential (adequate synthesis via the urea cycle in adults, but often insufficient during growth).

---

### Serine Family (from 3-Phosphoglycerate)

**Serine synthesis (phosphorylated pathway)**

1. 3-Phosphoglycerate is oxidized (NAD⁺-dependent) to 3-phosphohydroxypyruvate
2. Transamination (glutamate as donor) yields 3-phosphoserine
3. Dephosphorylation yields **serine**

**Glycine synthesis**

**Serine hydroxymethyltransferase (SHMT)**, a PLP-dependent enzyme, converts serine to glycine by transferring a one-carbon unit to tetrahydrofolate (THF):

$$\text{Serine} + THF \rightarrow \text{Glycine} + N^5,N^{10}\text{-methylene-THF}$$

This reaction is a major entry point of one-carbon units into folate metabolism, subsequently used for purine synthesis, thymidylate synthesis, and methionine regeneration.

**Cysteine synthesis (transsulfuration pathway)**

Cysteine synthesis requires **both** serine (carbon skeleton) and **homocysteine** (sulfur source, derived from the essential amino acid methionine via the methionine cycle):

1. Homocysteine + Serine → Cystathionine (via **cystathionine β-synthase**, PLP-dependent)
2. Cystathionine → Cysteine + α-Ketobutyrate (via **cystathionase/cystathionine γ-lyase**, PLP-dependent)

Because cysteine synthesis depends on methionine (essential), cysteine itself is classified as **conditionally essential** — dietary cysteine can spare methionine requirements, but cysteine cannot be made without an adequate methionine/homocysteine supply.

```mermaid
flowchart TD
    A[Methionine] --> B[Methionine Cycle]
    B --> C[Homocysteine]
    D[Serine] --> E[Cystathionine beta-synthase]
    C --> E
    E --> F[Cystathionine]
    F --> G[Cystathionine gamma-lyase]
    G --> H[Cysteine]
    G --> I[alpha-Ketobutyrate]
```

---

### Aspartate Family (from Oxaloacetate)

**Aspartate synthesis**

Direct transamination of oxaloacetate:

$$\text{Oxaloacetate} + \text{Glutamate} \xrightarrow{AST} \text{Aspartate} + \alpha\text{-Ketoglutarate}$$

**Asparagine synthesis**

**Asparagine synthetase** amidates aspartate using glutamine (not free ammonia) as the nitrogen donor, consuming ATP (cleaved to AMP + PPi):

$$\text{Aspartate} + \text{Glutamine} + ATP \rightarrow \text{Asparagine} + \text{Glutamate} + AMP + PPi$$

[Inference/Clinical note] Because certain leukemic cell populations have limited endogenous asparagine synthetase activity and depend on exogenous asparagine, **L-asparaginase** (which depletes circulating asparagine) is used therapeutically in some leukemia protocols — specific treatment protocols are determined by oncology specialists.

---

### Alanine (from Pyruvate)

Direct transamination of pyruvate:

$$\text{Pyruvate} + \text{Glutamate} \xrightarrow{ALT} \text{Alanine} + \alpha\text{-Ketoglutarate}$$

This reaction is the basis of the **glucose-alanine cycle**, enabling muscle-to-liver nitrogen and carbon shuttling during fasting/exercise.

---

### Aromatic and Histidine Pathways (Essential — Not Synthesized in Humans)

Though absent in humans, these pathways are biochemically and pharmacologically significant:

**Shikimate pathway** (plants, fungi, bacteria): condenses phosphoenolpyruvate (PEP) and erythrose-4-phosphate to eventually yield chorismate, the branch-point precursor for **phenylalanine, tyrosine, and tryptophan**. This pathway is the molecular target of the herbicide **glyphosate**, which inhibits EPSP synthase — a clear illustration of why this pathway's absence in animals makes it a selective target.

**Histidine biosynthesis**: an unusually long (10-step) pathway starting from ribose-5-phosphate (PRPP) and ATP, notable for being interconnected with purine biosynthesis (shares an intermediate that regenerates AICAR, a purine pathway intermediate).

[Inference] Precise evolutionary reasons for the loss of shikimate and long-chain aromatic/histidine biosynthetic capacity specifically in the animal lineage are addressed by comparative genomics research and are not fully settled to a single causal explanation.

---

### Nitrogen Donor Summary

| Nitrogen Donor | Used In |
| --- | --- |
| Free NH₄⁺ | Glutamate (via GDH), Glutamine (via glutamine synthetase) |
| Glutamate (transamination) | Aspartate, Alanine, most others |
| Glutamine (amide N) | Asparagine, and (in nucleotide synthesis) purines, CTP, and others |

---

### Common Errors and Clarifications

- Nonessential does **not** mean "unimportant" — it means the body can synthesize adequate amounts; nonessential amino acids remain fully required for protein synthesis and other functions
- Cysteine and tyrosine are frequently mislabeled as fully nonessential; both are **conditionally essential**, since their synthesis depends on adequate supply of essential precursors (methionine for cysteine, phenylalanine for tyrosine)
- The reaction catalyzed by glutamate dehydrogenase is reversible in vitro and can run in either the biosynthetic (reductive amination, NADPH-favored) or catabolic (oxidative deamination, NAD⁺-favored) direction depending on cellular NH₄⁺ concentration and energy charge — it is not exclusively a catabolic enzyme

**Next Steps**

- Transamination and Deamination
- Urea Cycle and Nitrogen Disposal
- One-Carbon Metabolism and Folate Cycle
- Methionine Cycle and Transsulfuration Pathway
- Shikimate Pathway and Aromatic Amino Acid Biosynthesis (Microbial/Plant)
- Amino Acid-Derived Biomolecules (Neurotransmitters, Heme, Nucleotides)
## Amino Acid Catabolism


### Overview

Amino acid catabolism involves removal of the α-amino group (via transamination/deamination, covered separately) followed by degradation of the remaining carbon skeleton into one of seven central metabolic intermediates: pyruvate, acetyl-CoA, acetoacetyl-CoA, α-ketoglutarate, succinyl-CoA, fumarate, or oxaloacetate. This classification determines whether an amino acid is glucogenic, ketogenic, or both, and dictates its ultimate fate in energy metabolism or biosynthesis.

**Key Points**

- All 20 amino acids funnel into one (or more) of 7 entry points into central metabolism
- Glucogenic amino acids → pyruvate or TCA cycle intermediates → gluconeogenesis
- Ketogenic amino acids → acetyl-CoA or acetoacetyl-CoA → ketone bodies/fatty acid synthesis (not glucose, due to irreversibility of pyruvate dehydrogenase)
- Leucine and lysine are the only purely ketogenic amino acids
- Branched-chain amino acid catabolism occurs predominantly in muscle, not liver
- Several rare inherited enzyme deficiencies in these pathways cause clinically significant disorders

---

### The Seven Entry Points

| Entry Point | Amino Acids |
| --- | --- |
| Pyruvate | Ala, Ser, Gly, Cys, Thr (partial) |
| Acetyl-CoA | Leu, Ile (partial), Thr (partial), Trp (partial) |
| Acetoacetyl-CoA | Leu, Lys, Phe (partial), Tyr (partial), Trp (partial) |
| α-Ketoglutarate | Glu, Gln, His, Pro, Arg |
| Succinyl-CoA | Val, Ile (partial), Met, Thr (partial) |
| Fumarate | Phe (partial), Tyr (partial) |
| Oxaloacetate | Asp, Asn |

---

### Glucogenic vs. Ketogenic Classification

$$\text{Glucogenic: enters as pyruvate or TCA intermediate} \rightarrow \text{net oxaloacetate} \rightarrow \text{PEP (gluconeogenesis)}$$



$$\text{Ketogenic: enters as acetyl-CoA/acetoacetyl-CoA} \rightarrow \text{cannot undergo net conversion to glucose (PDH is irreversible)}$$

| Category | Amino Acids |
| --- | --- |
| Purely ketogenic | Leucine, Lysine |
| Purely glucogenic | Majority (Ala, Arg, Asp, Asn, Cys, Glu, Gln, Gly, His, Met, Pro, Ser, Val) |
| Both glucogenic and ketogenic | Ile, Phe, Thr, Trp, Tyr |

---

### α-Ketoglutarate Family (Glutamate, Glutamine, Proline, Arginine, Histidine)

These five amino acids converge on glutamate before entering the TCA cycle as α-ketoglutarate:

- **Glutamine** → glutamate (via glutaminase, releasing NH₃) → α-ketoglutarate (via GDH or transamination)
- **Proline** → glutamate-5-semialdehyde → glutamate → α-ketoglutarate
- **Arginine** → ornithine (via arginase) → glutamate-5-semialdehyde → glutamate → α-ketoglutarate
- **Histidine** → urocanate → formiminoglutamate (FIGLU) → glutamate (releasing a one-carbon unit to THF) → α-ketoglutarate

**Clinical correlate**: FIGLU excretion is used as an indirect indicator of folate deficiency, since THF is required to clear the formimino group from FIGLU; impaired folate status causes FIGLU accumulation and urinary excretion.

---

### Oxaloacetate Family (Aspartate, Asparagine)

- **Asparagine** → aspartate (via asparaginase, releasing NH₃)
- **Aspartate** → oxaloacetate (via AST transamination)

Simplest and most direct catabolic route among the amino acid families.

---

### Pyruvate Family (Alanine, Serine, Glycine, Cysteine, Threonine)

- **Alanine** → pyruvate (via ALT transamination) — direct
- **Serine** → pyruvate (via serine dehydratase, PLP-dependent, direct deamination)
- **Glycine** → can be converted to serine (via SHMT, reverse direction) then to pyruvate, or oxidized directly via the glycine cleavage system (releasing CO₂, NH₃, and a one-carbon unit to THF)
- **Cysteine** → pyruvate via multiple possible routes (oxidative pathways releasing sulfate/thiosulfate as byproducts)
- **Threonine** → can be cleaved to glycine + acetaldehyde (via threonine aldolase) or degraded via a separate route to propionyl-CoA (succinyl-CoA family)

---

### Branched-Chain Amino Acids (Valine, Isoleucine, Leucine)

BCAA catabolism is distinctive: it begins in **extrahepatic tissues, predominantly skeletal muscle**, rather than the liver — unlike most other amino acids.

**Shared first two steps**

1. **Branched-chain aminotransferase (BCAT)**: transamination to the corresponding branched-chain α-keto acid
2. **Branched-chain α-ketoacid dehydrogenase (BCKDH) complex**: oxidative decarboxylation (structurally and mechanistically analogous to pyruvate dehydrogenase and α-ketoglutarate dehydrogenase, using the same five cofactors: TPP, lipoic acid, CoA, FAD, NAD⁺)

**Divergent downstream fates**

- **Valine** → ultimately succinyl-CoA (purely glucogenic)
- **Isoleucine** → both acetyl-CoA and succinyl-CoA (glucogenic + ketogenic)
- **Leucine** → acetyl-CoA and acetoacetyl-CoA (purely ketogenic)

**Clinical correlate — Maple Syrup Urine Disease (MSUD)**: deficiency of BCKDH causes accumulation of all three branched-chain α-keto acids, producing characteristic sweet-smelling urine and, if untreated, severe neurological damage. [Unverified] Specific dietary management protocols (e.g., BCAA-restricted formulas) are determined by treating metabolic specialists.

```mermaid
flowchart TD
    A[Valine, Isoleucine, Leucine] --> B[BCAT - transamination]
    B --> C[Branched-chain alpha-keto acids]
    C --> D[BCKDH complex - oxidative decarboxylation]
    D --> E[Valine pathway to Succinyl-CoA]
    D --> F[Isoleucine pathway to Acetyl-CoA and Succinyl-CoA]
    D --> G[Leucine pathway to Acetyl-CoA and Acetoacetyl-CoA]
    D -.deficiency.-> H[Maple Syrup Urine Disease]
```

---

### Aromatic Amino Acids (Phenylalanine, Tyrosine, Tryptophan)

**Phenylalanine → Tyrosine**

**Phenylalanine hydroxylase (PAH)**, using tetrahydrobiopterin (BH4) as cofactor, converts phenylalanine to tyrosine — the first and essentially only route of phenylalanine catabolism, meaning tyrosine synthesis is entirely dependent on adequate phenylalanine hydroxylation.

**Tyrosine catabolism** proceeds through a five-step pathway to **fumarate and acetoacetate**, making tyrosine (and by extension phenylalanine) both glucogenic and ketogenic:

$$\text{Tyrosine} \rightarrow \text{4-Hydroxyphenylpyruvate} \rightarrow \text{Homogentisate} \rightarrow \text{Maleylacetoacetate} \rightarrow \text{Fumarylacetoacetate} \rightarrow \text{Fumarate} + \text{Acetoacetate}$$

**Clinical correlates**:

| Disorder | Enzyme deficient | Feature |
| --- | --- | --- |
| Phenylketonuria (PKU) | Phenylalanine hydroxylase (or BH4 synthesis/regeneration defects) | Phenylalanine accumulation; requires dietary phenylalanine restriction |
| Alkaptonuria | Homogentisate oxidase | Homogentisate accumulation; urine darkens on standing/alkalinization; benign but causes ochronosis over time |
| Tyrosinemia type I | Fumarylacetoacetate hydrolase | Most severe; hepatotoxic/nephrotoxic metabolite accumulation |

**Tryptophan catabolism** is the most complex, proceeding via the **kynurenine pathway** to eventually yield alanine (glucogenic) and acetoacetyl-CoA (ketogenic); tryptophan also serves as precursor to niacin (vitamin B3) synthesis, serotonin, and melatonin — though the kynurenine pathway captures only a minor fraction of dietary tryptophan for niacin synthesis under normal conditions.

---

### Succinyl-CoA Family (Methionine, Valine, Isoleucine, Threonine — via Propionyl-CoA)

Methionine (via the methionine cycle → homocysteine → cystathionine pathway, or alternatively via propionyl-CoA route) and the odd-chain-contributing catabolic products of valine/isoleucine/threonine converge on **propionyl-CoA**, which is carboxylated (biotin-dependent propionyl-CoA carboxylase) to methylmalonyl-CoA, then isomerized (vitamin B12/cobalamin-dependent methylmalonyl-CoA mutase) to **succinyl-CoA**.

**Clinical correlates**:

- **Propionic acidemia** (propionyl-CoA carboxylase deficiency) and **methylmalonic acidemia** (methylmalonyl-CoA mutase deficiency or B12-related defects) are classic organic acidemias presenting with metabolic acidosis in infancy
- [Inference] Vitamin B12 deficiency can produce methylmalonic aciduria secondary to reduced mutase cofactor availability, though clinical presentation and severity vary with the degree and duration of deficiency

---

### Summary Table: Key Enzyme Deficiencies in Amino Acid Catabolism

| Disorder | Enzyme | Amino Acid Pathway |
| --- | --- | --- |
| PKU | Phenylalanine hydroxylase | Phenylalanine/Tyrosine |
| Alkaptonuria | Homogentisate oxidase | Tyrosine |
| Tyrosinemia I | Fumarylacetoacetate hydrolase | Tyrosine |
| MSUD | Branched-chain α-ketoacid dehydrogenase | Val/Ile/Leu |
| Propionic acidemia | Propionyl-CoA carboxylase | Val/Ile/Met/Thr |
| Methylmalonic acidemia | Methylmalonyl-CoA mutase | Val/Ile/Met/Thr |
| Homocystinuria | Cystathionine β-synthase (most common cause) | Methionine |

---

### Common Errors and Clarifications

- "Ketogenic" does not mean an amino acid directly forms ketone bodies under all conditions — it means its carbon skeleton enters via acetyl-CoA/acetoacetyl-CoA, which under appropriate hormonal/metabolic states (e.g., fasting) can be diverted to ketogenesis, but under fed conditions is more commonly oxidized via the TCA cycle
- Leucine and lysine are the only two amino acids with **no** glucogenic potential whatsoever — a frequently tested distinction
- Phenylalanine has no independent catabolic pathway distinct from conversion to tyrosine — this is why PKU causes both phenylalanine accumulation and (without treatment) potential tyrosine considerations, though tyrosine becomes conditionally essential in PKU patients specifically due to this blocked conversion

**Next Steps**

- Transamination and Deamination
- Urea Cycle and Nitrogen Disposal
- Organic Acidemias and Newborn Screening
- One-Carbon Metabolism and Folate/B12 Interactions
- Ketone Body Metabolism and Ketogenesis
- Inborn Errors of Amino Acid Metabolism (Comprehensive Review)
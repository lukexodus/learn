## Fatty Acid Synthesis

### Overview

Fatty acid synthesis, termed **lipogenesis** or **de novo lipogenesis**, is the anabolic pathway by which cells synthesize fatty acids from acetyl-CoA units, primarily for energy storage (as triglycerides), membrane lipid construction, and signaling molecule precursors. The pathway occurs in the cytosol, in direct contrast to the mitochondrial location of fatty acid oxidation, a compartmental separation that is fundamental to allowing independent regulation of the two opposing pathways. Fatty acid synthesis is most active in the liver and adipose tissue, and to a lesser degree in the lactating mammary gland, and is strongly upregulated in the fed state when carbohydrate intake exceeds immediate energy needs.

### Sourcing Cytosolic Acetyl-CoA: The Citrate Shuttle

**Key Points**

- Acetyl-CoA, the fundamental building block for fatty acid synthesis, is generated primarily within the mitochondrial matrix (via pyruvate dehydrogenase, acting on glycolysis-derived pyruvate), but fatty acid synthesis occurs in the cytosol, and acetyl-CoA itself cannot cross the mitochondrial membrane directly.
- This transport problem is solved by the **citrate shuttle**: mitochondrial acetyl-CoA condenses with oxaloacetate (via citrate synthase) to form citrate, which is exported to the cytosol via a citrate transporter.
- In the cytosol, **ATP-citrate lyase** cleaves citrate back into acetyl-CoA and oxaloacetate, consuming ATP in the process, regenerating the cytosolic acetyl-CoA needed to initiate fatty acid synthesis.
- The oxaloacetate byproduct is typically reduced to malate (via cytosolic malate dehydrogenase) and then oxidatively decarboxylated by **malic enzyme** to pyruvate, generating **NADPH** as a valuable byproduct that contributes to the overall NADPH pool required for fatty acid synthesis (supplementing the larger NADPH contribution from the pentose phosphate pathway).

```mermaid
flowchart TD
    A[Mitochondrial Acetyl-CoA] -->|Citrate synthase, with OAA| B[Citrate]
    B -->|Citrate transporter| C[Cytosolic Citrate]
    C -->|ATP-citrate lyase, uses ATP| D[Cytosolic Acetyl-CoA + Oxaloacetate]
    D --> E[Fatty acid synthesis pathway]
    D -->|Malate dehydrogenase, then Malic enzyme| F[Pyruvate + NADPH]
```

### Step 1: Formation of Malonyl-CoA (The Committed, Rate-Limiting Step)

- **Acetyl-CoA carboxylase (ACC)** catalyzes the carboxylation of acetyl-CoA to form **malonyl-CoA**, using bicarbonate as the carbon source and consuming one ATP.
- This reaction requires **biotin** as an essential cofactor, covalently attached to the enzyme, and represents the single committed, rate-limiting step of the entire fatty acid synthesis pathway.

$$\text{Acetyl-CoA} + CO_2 + ATP \xrightarrow{\text{Acetyl-CoA carboxylase}} \text{Malonyl-CoA} + ADP + P_i$$

- Malonyl-CoA serves a critical dual function in cellular metabolism: it is both the direct building-block substrate for fatty acid chain elongation (described below) and, independently, a potent allosteric inhibitor of **CPT-I**, the enzyme controlling mitochondrial fatty acid uptake for oxidation. This dual role provides an elegant reciprocal regulatory mechanism, ensuring that active fatty acid synthesis automatically suppresses fatty acid oxidation within the same cell, preventing a wasteful futile cycle.

### Step 2: Fatty Acid Synthase (FAS) — The Elongation Machine

In mammals, fatty acid synthesis beyond malonyl-CoA formation is carried out by a single large, multifunctional homodimeric enzyme complex called **fatty acid synthase (FAS)**, which contains seven distinct catalytic domains plus an **acyl carrier protein (ACP)** domain, all within one continuous polypeptide chain per monomer, working cooperatively as a dimer.

**The ACP and Priming**

- The **acyl carrier protein (ACP)** domain carries a phosphopantetheine arm (structurally related to Coenzyme A) that serves as a flexible tether, shuttling the growing fatty acid chain between the various catalytic domains of the FAS complex throughout the elongation cycle.
- Synthesis is primed by loading an acetyl group (from acetyl-CoA) onto the ACP via the **malonyl/acetyl-CoA-ACP transacylase (MAT)** domain, and subsequently transferring it to a cysteine residue on the **ketoacyl synthase (KS)** domain, freeing the ACP to accept the first malonyl group.

**The Four-Step Elongation Cycle (Repeated Per Two-Carbon Addition)**

1. **Loading**: A malonyl group (from malonyl-CoA) is loaded onto the now-free ACP via the MAT domain.
2. **Condensation**: The **ketoacyl synthase (KS)** domain catalyzes condensation between the acyl group held on the KS cysteine and the malonyl-ACP, releasing $CO_2$ (the same carbon originally added by acetyl-CoA carboxylase) and forming a beta-ketoacyl-ACP intermediate now two carbons longer.
3. **First Reduction**: The **ketoacyl reductase (KR)** domain reduces the beta-keto group to a hydroxyl group, using **NADPH**, forming beta-hydroxyacyl-ACP.
4. **Dehydration**: The **dehydratase (DH)** domain removes water, introducing a double bond and forming a trans-$\Delta^2$-enoyl-ACP.
5. **Second Reduction**: The **enoyl reductase (ER)** domain reduces the double bond, again using **NADPH**, yielding a fully saturated acyl-ACP two carbons longer than the starting material.

- The elongated acyl chain (now on ACP) is transferred back to the KS domain cysteine, freeing the ACP to load another malonyl group, and the cycle repeats.

```mermaid
flowchart TD
    A[Acetyl-ACP primed onto KS domain] --> B[Malonyl-ACP loaded via MAT domain]
    B -->|KS domain: Condensation, releases CO2| C[Beta-ketoacyl-ACP]
    C -->|KR domain: Reduction, uses NADPH| D[Beta-hydroxyacyl-ACP]
    D -->|DH domain: Dehydration| E[Trans-Delta2-Enoyl-ACP]
    E -->|ER domain: Reduction, uses NADPH| F[Saturated Acyl-ACP, +2 carbons]
    F -->|Transferred to KS domain| A
```

**Chain Termination**

- After seven cycles of elongation (adding 14 carbons to the initial 2-carbon acetyl starter, for a total of 16 carbons), the **thioesterase (TE)** domain hydrolyzes the completed acyl chain from the ACP, releasing free **palmitate (C16:0)**, the standard end product of the mammalian FAS complex.
- Elongation beyond palmitate to longer-chain fatty acids, and the introduction of double bonds (desaturation) to form unsaturated fatty acids, occurs via separate, distinct enzyme systems located in the endoplasmic reticulum (elongases and desaturases), rather than through continued FAS activity.

### Overall Stoichiometry for Palmitate Synthesis

$$8 \text{ Acetyl-CoA} + 7 ATP + 14 NADPH \rightarrow \text{Palmitate} + 8 CoA + 7 ADP + 7 P_i + 14 NADP^+ + 6H_2O$$

- Synthesis of one palmitate molecule requires **8 acetyl-CoA** (1 as the initial primer, 7 delivered via malonyl-CoA), **7 ATP** (consumed during the 7 acetyl-CoA carboxylase reactions forming malonyl-CoA), and **14 NADPH** (2 per elongation cycle, across 7 cycles).
- The substantial NADPH requirement (14 molecules per palmitate synthesized) is predominantly supplied by the **pentose phosphate pathway**, with a smaller contribution from the malic enzyme step of the citrate shuttle described above.

### Elongation and Desaturation Beyond Palmitate

- **Fatty acid elongases**, located in the endoplasmic reticulum membrane, extend palmitate (or other fatty acid substrates) using malonyl-CoA as the two-carbon donor, via a mechanistically similar four-step cycle to FAS but carried out by separate, discrete enzymes rather than a single multifunctional complex.
- **Fatty acid desaturases** (notably **stearoyl-CoA desaturase**, also called SCD or Delta-9 desaturase) introduce double bonds at specific positions, most commonly between carbons 9 and 10, converting saturated fatty acids such as stearate (C18:0) to monounsaturated fatty acids such as oleate (C18:1).
- Mammals lack the desaturase enzymes required to introduce double bonds beyond approximately the delta-9 position (counting from the carboxyl end) and therefore cannot synthesize **linoleic acid (omega-6)** or **alpha-linolenic acid (omega-3)** de novo; these are classified as **essential fatty acids** that must be obtained through dietary intake, though mammals can further elongate and desaturate these dietary essential fatty acid precursors into other important omega-3 and omega-6 derivatives (such as arachidonic acid and various eicosanoid precursors).

### Regulation of Fatty Acid Synthesis

**Allosteric Regulation of Acetyl-CoA Carboxylase**

- **Citrate** allosterically activates ACC, promoting polymerization of the enzyme into a more catalytically active filamentous form; elevated citrate signals abundant cytosolic acetyl-CoA and citric acid cycle intermediate availability, appropriately favoring increased fatty acid synthesis when carbon substrate is plentiful.
- **Palmitoyl-CoA** (and long-chain fatty acyl-CoA more generally) allosterically inhibits ACC, providing feedback inhibition by the pathway's own downstream product, preventing excessive fatty acid accumulation.

**Hormonal and Covalent Regulation**

- **Insulin** promotes fatty acid synthesis through multiple mechanisms: activating protein phosphatases that dephosphorylate and thereby activate ACC, and upregulating transcription of key lipogenic genes (including ACC and FAS themselves) via activation of the transcription factor **SREBP-1c (sterol regulatory element-binding protein 1c)**.
- **Glucagon and epinephrine** oppose these effects, activating **AMP-activated protein kinase (AMPK)** (glucagon indirectly, epinephrine also through other pathways), which phosphorylates and inhibits ACC, reducing malonyl-CoA production and consequently suppressing fatty acid synthesis while simultaneously relieving CPT-I inhibition to favor fatty acid oxidation instead.
- **AMPK** functions as a central cellular energy-sensing regulatory hub: activated by a high AMP/ATP ratio (indicating low cellular energy charge), it broadly inhibits ATP-consuming anabolic pathways, including fatty acid synthesis, while promoting ATP-generating catabolic pathways, including fatty acid oxidation.

**Transcriptional Regulation**

- **SREBP-1c**, activated in response to insulin signaling, is a master transcriptional regulator that upregulates expression of essentially the entire lipogenic gene program, including ACC, FAS, and enzymes of the associated NADPH-supplying pathways, providing longer-term (hours to days) capacity regulation of the fatty acid synthesis pathway that complements the rapid, minute-to-minute allosteric and covalent control mechanisms described above.
- Dietary carbohydrate intake, particularly fructose, has also been shown to activate lipogenic gene transcription through a distinct pathway involving the transcription factor **ChREBP (carbohydrate response element-binding protein)**, providing an additional, insulin-independent mechanism linking carbohydrate availability to fatty acid synthesis capacity. [Inference: the relative quantitative contribution of ChREBP-mediated versus SREBP-1c-mediated lipogenic regulation under various dietary conditions is an active area of ongoing metabolic research]

### Comparative Summary: Fatty Acid Synthesis vs. Fatty Acid Oxidation

| Feature | Fatty Acid Synthesis | Fatty Acid Oxidation |
| --- | --- | --- |
| Cellular location | Cytosol | Mitochondrial matrix (and peroxisomes for very-long-chain) |
| Direction of carbon flow | 2-carbon units added | 2-carbon units removed |
| Key committed enzyme | Acetyl-CoA carboxylase (ACC) | Carnitine palmitoyltransferase I (CPT-I) |
| Key regulatory metabolite | Malonyl-CoA (product, and CPT-I inhibitor) | Malonyl-CoA (inhibits the pathway) |
| Cofactor used | NADPH (reductive biosynthesis) | NAD+ and FAD (oxidative catabolism) |
| Favored by | Insulin, high energy/carbohydrate status | Glucagon, epinephrine, low energy status, AMPK activation |
| Carrier molecule | Acyl carrier protein (ACP), via phosphopantetheine arm | Coenzyme A (CoA) |

### Clinical and Physiological Relevance

- **Obesity and metabolic syndrome**: Chronic overactivation of de novo lipogenesis, often associated with excess dietary carbohydrate (particularly fructose) intake in the context of insulin resistance, is implicated in the development of hepatic steatosis (fatty liver) and contributes to broader metabolic dysfunction. [Inference: the precise quantitative contribution of de novo lipogenesis, as opposed to direct dietary fat intake, to overall hepatic and systemic lipid accumulation in various metabolic disease states is an active and evolving area of clinical nutrition and metabolic research]
- **Pharmacological targeting**: ACC and FAS have both been investigated as potential drug targets for metabolic disease and, in the case of FAS, for certain cancers where lipogenic pathway upregulation supports rapid tumor cell proliferation and membrane biosynthesis. [Unverified: the clinical efficacy and regulatory approval status of specific ACC or FAS inhibitor drugs continues to evolve; consult current pharmaceutical and clinical trial literature for up-to-date information]
- **Essential fatty acid deficiency**: Because mammals cannot synthesize linoleic acid or alpha-linolenic acid de novo, severe dietary deficiency of these essential fatty acids can result in characteristic clinical symptoms, including skin abnormalities and impaired growth, reinforcing the physiological importance of the desaturase enzyme limitations described above.

### Common Misconceptions

- Fatty acid synthesis is not simply the reverse of beta-oxidation, despite superficial similarity in the four-step cyclical logic of both pathways; the two use entirely different enzymes, different cofactors (NADPH versus NAD+/FAD), different carrier molecules (ACP versus CoA), and occur in different cellular compartments (cytosol versus mitochondria), reflecting independently regulated, distinct pathways rather than a single reversible process.
- Not all dietary fat originates from de novo synthesis; a substantial proportion of stored body fat is derived directly from dietary fat intake rather than being newly synthesized from carbohydrate-derived acetyl-CoA, and the relative contribution of each source depends heavily on diet composition.
- Malonyl-CoA's role is not limited to fatty acid synthesis; its independent function as an allosteric inhibitor of CPT-I is equally important physiologically, providing the key reciprocal regulatory link between the synthesis and oxidation pathways.

### Related Topics

- Fatty acid oxidation and the carnitine shuttle
- Acetyl-CoA carboxylase regulation and AMPK signaling
- Pentose phosphate pathway and NADPH generation
- Cholesterol and triglyceride biosynthesis
- SREBP and ChREBP transcriptional regulation of lipid metabolism
- Essential fatty acids and eicosanoid precursor metabolism
- Insulin signaling and lipogenic gene expression
- Hepatic steatosis and metabolic syndrome pathophysiology
- Citrate shuttle and mitochondrial-cytosolic metabolite transport
- Biotin-dependent carboxylase enzymes
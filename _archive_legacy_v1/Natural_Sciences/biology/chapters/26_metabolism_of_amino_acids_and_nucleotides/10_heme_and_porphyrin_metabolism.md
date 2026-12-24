## Heme and Porphyrin Metabolism

### Overview

Heme biosynthesis constructs the iron-containing porphyrin prosthetic group essential for hemoglobin, myoglobin, cytochromes, and catalase, through an eight-step pathway split between mitochondria and cytosol. Heme degradation, occurring predominantly in the reticuloendothelial system, breaks down senescent hemoglobin into bilirubin for hepatic conjugation and excretion. Disruption at any biosynthetic step causes a distinct **porphyria**, while impaired degradation/conjugation produces characteristic hyperbilirubinemic syndromes.

**Key Points**

- Synthesis alternates mitochondria (steps 1, 6, 7, 8) → cytosol (steps 2–5) → mitochondria
- Rate-limiting enzyme: **ALA synthase (ALAS)**, feedback-inhibited by heme
- Glycine + succinyl-CoA are the sole carbon/nitrogen precursors for the entire porphyrin ring
- Degradation: heme → biliverdin → bilirubin, then hepatic conjugation and biliary excretion
- Porphyrias (biosynthesis defects) vs. hyperbilirubinemias (degradation/conjugation defects) are distinct disease categories

---

### Heme Biosynthesis

**Step 1 — ALA synthesis (mitochondrial matrix, rate-limiting)**

**ALA synthase (ALAS)**, a PLP-dependent enzyme, condenses glycine and succinyl-CoA:

$$\text{Glycine} + \text{Succinyl-CoA} \xrightarrow{ALAS, PLP} \delta\text{-Aminolevulinic Acid (ALA)} + CO_2 + CoA\text{-}SH$$

Two isoforms exist: **ALAS1** (ubiquitous, feedback-inhibited by heme, inducible by drugs metabolized via cytochrome P450) and **ALAS2** (erythroid-specific, regulated by iron availability via an iron-responsive element in its mRNA, X-linked gene).

**Step 2 — Porphobilinogen formation (cytosol)**

**ALA dehydratase (porphobilinogen synthase)** condenses two ALA molecules:

$$2\ ALA \rightarrow \text{Porphobilinogen (PBG)} + 2\ H_2O$$

This zinc-dependent enzyme is exquisitely sensitive to **lead** inhibition — a key mechanism of lead toxicity's hematologic effects.

**Step 3 — Linear tetrapyrrole formation (cytosol)**

**PBG deaminase (hydroxymethylbilane synthase)** condenses four PBG molecules into a linear tetrapyrrole, hydroxymethylbilane:

$$4\ PBG \rightarrow \text{Hydroxymethylbilane} + 4\ NH_3$$

**Step 4 — Ring closure (cytosol)**

**Uroporphyrinogen III synthase** cyclizes hydroxymethylbilane with isomerization of one ring, forming **uroporphyrinogen III** (the physiologically relevant isomer; without this enzyme, spontaneous non-enzymatic cyclization produces the non-functional uroporphyrinogen I isomer).

**Step 5 — Decarboxylation (cytosol)**

**Uroporphyrinogen decarboxylase** removes four carboxyl groups from the acetate side chains, forming **coproporphyrinogen III**.

**Step 6 — Oxidative decarboxylation (mitochondrial intermembrane space)**

**Coproporphyrinogen oxidase** removes two carboxyl groups, forming **protoporphyrinogen IX**.

**Step 7 — Oxidation (mitochondrial intermembrane space)**

**Protoporphyrinogen oxidase** oxidizes the ring, forming **protoporphyrin IX** — the first fully aromatic, fully formed porphyrin ring in the pathway.

**Step 8 — Iron insertion (mitochondrial matrix)**

**Ferrochelatase** inserts Fe²⁺ into protoporphyrin IX, forming **heme**:

$$\text{Protoporphyrin IX} + Fe^{2+} \xrightarrow{\text{Ferrochelatase}} \text{Heme}$$

Ferrochelatase, like ALA dehydratase, is also inhibited by lead — the two lead-sensitive steps bracket the pathway (steps 2 and 8).

```mermaid
flowchart TD
    A[Glycine plus Succinyl-CoA] --> B[ALA Synthase - rate limiting, mitochondria]
    B --> C[ALA - delta-Aminolevulinic Acid]
    C --> D[Cytosol]
    D --> E[ALA Dehydratase - lead sensitive]
    E --> F[Porphobilinogen]
    F --> G[PBG Deaminase]
    G --> H[Hydroxymethylbilane]
    H --> I[Uroporphyrinogen III Synthase]
    I --> J[Uroporphyrinogen III]
    J --> K[Uroporphyrinogen Decarboxylase]
    K --> L[Coproporphyrinogen III]
    L --> M[Mitochondria - intermembrane space]
    M --> N[Coproporphyrinogen Oxidase]
    N --> O[Protoporphyrinogen IX]
    O --> P[Protoporphyrinogen Oxidase]
    P --> Q[Protoporphyrin IX]
    Q --> R[Ferrochelatase - lead sensitive, matrix]
    R --> S[Heme]
    S -.feedback inhibits.-> B
```

---

### Regulation

**Heme as feedback inhibitor**

Heme (and its oxidized derivative hemin) allosterically inhibits **ALAS1** and represses its gene transcription, forming a classic end-product feedback loop analogous to cholesterol's regulation of HMG-CoA reductase.

**Drug induction of ALAS1**

Many lipophilic drugs and xenobiotics are metabolized via hepatic **cytochrome P450** enzymes, which are themselves heme-containing proteins. Drug-induced upregulation of P450 synthesis consumes hepatic heme stores, relieving ALAS1 feedback inhibition and increasing ALA synthase transcription — this mechanism underlies why certain drugs (e.g., barbiturates, some anticonvulsants, alcohol) can precipitate acute porphyria attacks in susceptible individuals.

**Erythroid-specific regulation (ALAS2)**

ALAS2 mRNA contains an **iron-responsive element (IRE)** in its 5' UTR; when cellular iron is low, iron regulatory proteins bind this IRE and block translation, preventing ALA synthesis when insufficient iron is available for eventual ferrochelatase-mediated incorporation — coordinating porphyrin ring synthesis with iron supply.

---

### The Porphyrias

Each porphyria results from partial deficiency of a specific heme synthesis enzyme, causing accumulation of the substrate immediately preceding the blocked step. Porphyrias are classified as **hepatic** (accumulation primarily causes neuropsychiatric/abdominal symptoms) or **erythropoietic** (accumulation causes photosensitivity) based on the primary tissue of enzyme deficiency expression.

| Porphyria | Enzyme Deficient | Classification | Key Accumulated Substrate | Clinical Feature |
| --- | --- | --- | --- | --- |
| ALA dehydratase deficiency porphyria | ALA dehydratase | Hepatic | ALA | Very rare; neurovisceral symptoms |
| Acute intermittent porphyria (AIP) | PBG deaminase | Hepatic | ALA, PBG | Neurovisceral attacks (abdominal pain, neuropsychiatric symptoms); no photosensitivity |
| Congenital erythropoietic porphyria | Uroporphyrinogen III synthase | Erythropoietic | Uroporphyrinogen I | Severe photosensitivity, often from infancy |
| Porphyria cutanea tarda (PCT) | Uroporphyrinogen decarboxylase | Hepatic (most common porphyria overall) | Uroporphyrinogen | Photosensitivity/blistering; associated with alcohol, hepatitis C, iron overload |
| Hereditary coproporphyria | Coproporphyrinogen oxidase | Hepatic | Coproporphyrinogen | Neurovisceral symptoms plus mild photosensitivity |
| Variegate porphyria | Protoporphyrinogen oxidase | Hepatic | Protoporphyrinogen | Neurovisceral symptoms plus photosensitivity |
| Erythropoietic protoporphyria | Ferrochelatase | Erythropoietic | Protoporphyrin IX | Photosensitivity, usually milder |

**Mechanistic basis of symptom patterns**: [Inference] The general pattern — accumulated porphyrinogens/porphyrins with extended conjugation and light-absorbing properties are associated with photosensitivity, while earlier pathway intermediates (ALA, PBG) are more strongly associated with neurovisceral symptoms — is a widely referenced explanatory framework in the literature, though the precise mechanisms linking ALA/PBG accumulation to neurological symptoms remain an area of ongoing research rather than fully settled mechanism.

[Unverified] Specific diagnostic testing sequences, avoidance of precipitating drugs, and treatment protocols (e.g., hematin administration) for acute porphyria attacks are determined by treating specialists and fall outside general biochemical description.

---

### Heme Degradation

**Step 1 — Ring opening (reticuloendothelial system, primarily spleen)**

**Heme oxygenase** (using NADPH and O₂) cleaves the porphyrin ring, releasing iron (recycled) and carbon monoxide (a stoichiometric byproduct, notably one of the body's few endogenous CO sources), forming **biliverdin**:

$$\text{Heme} + O_2 + NADPH \rightarrow \text{Biliverdin} + Fe^{2+} + CO + NADP^+$$

**Step 2 — Reduction to bilirubin**

**Biliverdin reductase** reduces biliverdin to **unconjugated (indirect) bilirubin**, using NADPH.

**Step 3 — Transport to liver**

Unconjugated bilirubin, being poorly water-soluble, is transported in blood bound to **albumin**.

**Step 4 — Hepatic conjugation**

Hepatocyte **UDP-glucuronosyltransferase (UGT1A1)** conjugates bilirubin with two glucuronic acid molecules, forming water-soluble **conjugated (direct) bilirubin**, which is secreted into bile.

**Step 5 — Intestinal processing**

Gut bacteria convert conjugated bilirubin to **urobilinogen**, most of which is oxidized to **stercobilin** (contributing brown fecal color) and excreted; a fraction is reabsorbed enterohepatically, with a small portion further excreted renally as **urobilin** (contributing urine's yellow color).

```mermaid
flowchart TD
    A[Senescent RBC - Hemoglobin] --> B[Heme]
    B --> C[Heme Oxygenase - plus O2, NADPH]
    C --> D[Biliverdin]
    C --> E[Fe2+ recycled]
    C --> F[CO released]
    D --> G[Biliverdin Reductase - NADPH]
    G --> H[Unconjugated Bilirubin - albumin bound]
    H --> I[Liver: UGT1A1]
    I --> J[Conjugated Bilirubin]
    J --> K[Bile to Intestine]
    K --> L[Gut bacteria: Urobilinogen]
    L --> M[Stercobilin - feces]
    L --> N[Urobilin - urine, via enterohepatic reabsorption]
```

---

### Disorders of Bilirubin Metabolism

| Disorder | Defect | Bilirubin Type Elevated | Feature |
| --- | --- | --- | --- |
| Gilbert syndrome | Mild UGT1A1 reduced activity | Unconjugated | Common, benign, mild jaundice under stress/fasting |
| Crigler-Najjar syndrome type I | UGT1A1 absent | Unconjugated | Severe; risk of kernicterus |
| Crigler-Najjar syndrome type II | UGT1A1 severely reduced | Unconjugated | Less severe than type I; may partially respond to phenobarbital induction |
| Dubin-Johnson syndrome | Impaired canalicular bilirubin export (MRP2 transporter) | Conjugated | Benign; grossly black/dark liver on pathology |
| Rotor syndrome | Impaired hepatic bilirubin storage/uptake | Conjugated | Benign; liver appears normal (distinguishes from Dubin-Johnson) |

---

### Common Errors and Clarifications

- Porphyrias arise from **biosynthesis** enzyme defects, while hyperbilirubinemic syndromes (Gilbert, Crigler-Najjar, Dubin-Johnson, Rotor) arise from **degradation/conjugation/transport** defects — these represent two entirely distinct disease categories despite both concerning heme/porphyrin-related metabolism
- ALAS2 (erythroid) and ALAS1 (housekeeping/hepatic) are distinct gene products with different regulatory logic — ALAS1 responds to heme feedback and drug induction, while ALAS2 responds to iron availability via IRE/IRP machinery
- Carbon monoxide produced during heme oxygenase catalysis is a genuine, quantitatively significant endogenous source of CO and is increasingly recognized to have signaling roles (e.g., vascular tone modulation), not merely a degradation byproduct

**Related Topics**

- Iron Metabolism and Regulation (Hepcidin, Ferritin, Transferrin)
- Hemoglobin Structure and Oxygen Binding Cooperativity
- Cytochrome P450 System and Drug Metabolism
- Lead Toxicity and Hematologic Effects
- Bilirubin Metabolism and Neonatal Jaundice
- Iron-Responsive Element/Iron Regulatory Protein (IRE/IRP) System
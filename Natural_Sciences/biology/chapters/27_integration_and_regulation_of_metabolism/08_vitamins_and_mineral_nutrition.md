## Vitamins and Mineral Nutrition


### Overview

Vitamins and minerals are **micronutrients**: organic compounds (vitamins) and inorganic elements (minerals) required in small quantities (micrograms to grams per day) that the body cannot synthesize in adequate amounts (with notable exceptions such as vitamin D, niacin, and vitamin K by gut bacteria). They function as coenzymes, cofactors, antioxidants, hormones, structural components, electrolytes, and regulators of gene expression, and they integrate carbohydrate, lipid, protein, and nucleic-acid metabolism.

**Key Points**

- Vitamins are classified by solubility: **fat-soluble** (A, D, E, K) are stored in tissues and can accumulate to toxic levels; **water-soluble** (B-complex and C) are generally excreted in urine and rarely accumulate (B12 and folate are notable exceptions, with hepatic stores).
- Minerals are divided into **macrominerals** (required at > 100 mg/day: Ca, P, Mg, Na, K, Cl, S) and **trace elements** (< 100 mg/day: Fe, Zn, Cu, Mn, I, Se, Mo, Cr, Co, F).
- Deficiency, adequacy, and toxicity form a continuum; both too little and too much can be harmful.
- Many vitamin-dependent reactions are central to the pathways covered in this chapter: energy metabolism (B vitamins), one-carbon metabolism (folate, B12), antioxidant defense (C, E, Se), calcium and bone homeostasis (D, K, Ca, P, Mg), and oxygen transport (Fe).

---

### Dietary Reference Framework

| Term | Definition |
| --- | --- |
| **EAR** (Estimated Average Requirement) | Intake meeting the requirement of 50% of healthy individuals in a group |
| **RDA** (Recommended Dietary Allowance) | Intake meeting the needs of about 97 to 98% of individuals; approximately EAR + 2 SD |
| **AI** (Adequate Intake) | Used when evidence is insufficient to set an RDA; based on observed intakes of healthy groups |
| **UL** (Tolerable Upper Intake Level) | Highest daily intake unlikely to pose adverse-effect risk to almost all individuals |
| **DRI** | Umbrella term for the above value sets |

$$RDA \approx EAR + 2 \times SD_{EAR}$$

Values differ by age, sex, pregnancy, and lactation, and between national bodies (for example, US/Canada DRIs, EFSA, WHO/FAO); consult current tables.

---

### Fat-Soluble Vitamins

Absorption requires dietary fat, bile salts, and micelle formation; they are transported in chylomicrons and lipoproteins, and stored in liver (A, K) or adipose tissue (D, E).

#### Vitamin A (Retinoids and Carotenoids)

**Forms**: retinol, retinal, retinoic acid; provitamin A carotenoids (β-carotene).

**Metabolism**

1. β-Carotene is cleaved by **β-carotene 15,15'-dioxygenase (BCO1)** in enterocytes to retinal.
2. Retinal is reduced to retinol, esterified (by LRAT), and packaged in chylomicrons.
3. The liver stores retinyl esters in stellate cells; retinol is mobilized bound to **retinol-binding protein 4 (RBP4)** and transthyretin.
4. Retinol is oxidized to **retinal** (retinol dehydrogenases) and then **retinoic acid** (retinaldehyde dehydrogenases).

**Functions**

| Function | Active form | Mechanism |
| --- | --- | --- |
| Vision | 11-*cis*-retinal | Chromophore of **rhodopsin**; photon absorption isomerizes it to all-*trans*-retinal, triggering the phototransduction cascade |
| Gene regulation, differentiation | All-*trans* and 9-*cis*-retinoic acid | Bind **RAR/RXR** nuclear receptor heterodimers, regulating transcription (embryogenesis, epithelial differentiation, immunity) |
| Epithelial integrity, immunity | Retinoic acid | Maintains mucosal barriers and T-cell/IgA responses |

**Deficiency**: night blindness (nyctalopia), xerophthalmia, Bitot spots, keratomalacia (leading cause of preventable childhood blindness globally), increased infection susceptibility.

**Toxicity**: hypervitaminosis A (headache, hepatotoxicity, bone loss, intracranial hypertension); **retinoids are teratogenic** (excess in pregnancy causes craniofacial, cardiac, and CNS malformations). β-Carotene itself is not teratogenic but high-dose supplements increased lung cancer risk in smokers in trials (CARET, ATBC).

#### Vitamin D

**Sources**: cutaneous synthesis (UVB), diet (fatty fish, fortified foods), supplements (D₂ ergocalciferol, D₃ cholecalciferol).

**Activation pathway**

```mermaid
flowchart TD
    A[7-dehydrocholesterol in skin] -->|UVB| B[Previtamin D3]
    B -->|thermal isomerization| C[Vitamin D3 - cholecalciferol]
    D[Dietary D2 or D3] --> E[Circulating vitamin D bound to DBP]
    C --> E
    E -->|Liver: CYP2R1, CYP27A1| F[25-hydroxyvitamin D - calcidiol]
    F -->|Kidney: CYP27B1 - 1-alpha-hydroxylase| G[1,25-dihydroxyvitamin D - calcitriol]
    F -->|CYP24A1| H[24,25-OH2 D - inactive catabolite]
    G --> I[VDR/RXR: gene transcription]
    J[PTH, low Ca, low Pi] -->|stimulate| G
    K[FGF23, high Ca and Pi] -->|inhibit CYP27B1, induce CYP24A1| H
```

**Functions of calcitriol**

- **Intestine**: induces calbindin and TRPV6 → increased Ca²⁺ absorption; enhances phosphate absorption.
- **Bone**: supports mineralization and, with PTH, stimulates RANKL-mediated osteoclast activity to mobilize calcium.
- **Kidney**: modulates calcium and phosphate handling.
- **Parathyroid**: suppresses PTH gene transcription (negative feedback).
- **Immune and other tissues**: modulates immune cell function, cell differentiation (VDR is widely expressed; the clinical significance of these non-skeletal effects is still under study).

**Status marker**: serum **25(OH)D** (the principal circulating form). Thresholds for "insufficiency" and "sufficiency" differ between bodies (for example, about 20 ng/mL/50 nmol/L is used by the Institute of Medicine; some societies use 30 ng/mL) [Inference: cut-offs remain debated].

**Deficiency**: **rickets** (children; defective mineralization of growth plates, bowed legs), **osteomalacia** (adults; poorly mineralized bone, bone pain, proximal muscle weakness), secondary hyperparathyroidism.

**Toxicity**: hypercalcemia and hypercalciuria (nephrocalcinosis, kidney stones), usually from excessive supplementation, not sun exposure.

#### Vitamin E (Tocopherols and Tocotrienols)

- α-Tocopherol is the most biologically active form, retained preferentially via hepatic **α-tocopherol transfer protein (α-TTP)**.
- **Function**: the main lipid-soluble **chain-breaking antioxidant**, donating hydrogen to peroxyl radicals to interrupt lipid peroxidation in membranes and lipoproteins. The tocopheroxyl radical is regenerated by **vitamin C** (and glutathione-dependent systems).
- **Deficiency** (rare; usually from fat malabsorption, abetalipoproteinemia, or α-TTP mutations): hemolytic anemia (especially in premature infants), spinocerebellar ataxia, peripheral neuropathy.
- **Toxicity**: high doses may antagonize vitamin K and increase bleeding risk.

#### Vitamin K

**Forms**: K₁ (phylloquinone; plants), K₂ (menaquinones; bacterial and fermented foods).

**Function**: cofactor for **γ-glutamyl carboxylase**, which converts specific glutamate residues to **γ-carboxyglutamate (Gla)**, enabling calcium binding.

| Vitamin K-dependent protein | Role |
| --- | --- |
| Factors II (prothrombin), VII, IX, X | Coagulation cascade |
| Proteins C, S, Z | Anticoagulant regulation |
| Osteocalcin, matrix Gla protein | Bone mineralization and prevention of vascular calcification |

**Vitamin K cycle**: the reduced hydroquinone form drives carboxylation and is oxidized to the epoxide, which **vitamin K epoxide reductase (VKORC1)** recycles. **Warfarin** inhibits VKORC1, depleting active vitamin K and reducing functional clotting factors.

**Deficiency**: bleeding, prolonged prothrombin time. Newborns are at risk of **vitamin K deficiency bleeding** (low placental transfer, sterile gut, low breast-milk content), hence routine prophylaxis at birth.

---

### Water-Soluble Vitamins

#### B-Complex Vitamins as Coenzymes

| Vitamin | Active coenzyme | Key reactions / pathways | Deficiency syndrome |
| --- | --- | --- | --- |
| **B₁ (thiamine)** | **Thiamine pyrophosphate (TPP)** | Pyruvate dehydrogenase, α-ketoglutarate dehydrogenase, branched-chain α-keto acid dehydrogenase, transketolase (pentose phosphate pathway) | **Beriberi** (dry: neuropathy; wet: cardiac failure), **Wernicke-Korsakoff syndrome** (in alcohol use disorder) |
| **B₂ (riboflavin)** | **FAD, FMN** | Electron transport (complexes I and II), acyl-CoA dehydrogenases, glutathione reductase | Ariboflavinosis: cheilosis, angular stomatitis, glossitis, seborrheic dermatitis |
| **B₃ (niacin)** | **NAD⁺, NADP⁺** | Dehydrogenases (glycolysis, TCA cycle, β-oxidation), reductive biosynthesis (NADPH); NAD⁺ also a substrate for sirtuins and PARPs | **Pellagra**: dermatitis, diarrhea, dementia (the "three Ds"; death if untreated) |
| **B₅ (pantothenic acid)** | **Coenzyme A, acyl carrier protein** | Acyl-group transfer: fatty acid synthesis/oxidation, TCA cycle entry (acetyl-CoA) | Very rare; paresthesias ("burning feet") |
| **B₆ (pyridoxine)** | **Pyridoxal phosphate (PLP)** | Transamination, decarboxylation, glycogen phosphorylase, heme synthesis (ALAS), neurotransmitter synthesis, transsulfuration | Microcytic anemia, neuropathy, seizures, cheilosis; isoniazid causes functional deficiency |
| **B₇ (biotin)** | **Biotin (covalently bound to carboxylases)** | Carboxylation: acetyl-CoA carboxylase, pyruvate carboxylase, propionyl-CoA carboxylase, methylcrotonyl-CoA carboxylase | Dermatitis, alopecia; raw egg white (**avidin**) causes deficiency |
| **B₉ (folate)** | **Tetrahydrofolate (THF) derivatives** | One-carbon transfer: purine and thymidylate synthesis, remethylation of homocysteine, serine-glycine interconversion | **Megaloblastic anemia**; neural tube defects in pregnancy |
| **B₁₂ (cobalamin)** | **Methylcobalamin, adenosylcobalamin** | Methionine synthase; methylmalonyl-CoA mutase | **Megaloblastic (pernicious) anemia**, subacute combined degeneration of spinal cord, neuropathy |

**Example: Thiamine and energy metabolism**

TPP is the coenzyme of the **E1 subunit** of pyruvate dehydrogenase (PDH):

$$\text{Pyruvate} + CoA + NAD^+ \xrightarrow{PDH\ (TPP,\ lipoate,\ FAD)} \text{Acetyl-CoA} + CO_2 + NADH$$

In thiamine deficiency, PDH and α-ketoglutarate dehydrogenase activity falls, causing pyruvate and lactate accumulation and impaired ATP generation, particularly affecting the brain and heart (high oxidative demand).

**Output**: elevated blood pyruvate/lactate and reduced erythrocyte transketolase activity (with a stimulated TPP effect) are laboratory markers of thiamine deficiency.

#### One-Carbon Metabolism: Folate and Vitamin B₁₂

```mermaid
flowchart TD
    A[Dietary folate] --> B[Dihydrofolate DHF]
    B -->|DHFR| C[Tetrahydrofolate THF]
    C -->|SHMT, B6| D[5,10-methylene-THF]
    D -->|Thymidylate synthase| E[dUMP to dTMP: DNA synthesis]
    D -->|MTHFR| F[5-methyl-THF]
    F -->|Methionine synthase, B12| C
    G[Homocysteine] -->|Methionine synthase, B12| H[Methionine]
    F -.->|methyl donor| G
    H -->|SAM synthetase| I[S-adenosylmethionine SAM]
    I -->|methyltransferases| J[Methylation of DNA, proteins, lipids]
    I --> K[S-adenosylhomocysteine]
    K --> G
    G -->|Cystathionine beta-synthase, B6| L[Cystathionine to cysteine]
```

**The "methyl-folate trap"**: in B₁₂ deficiency, methionine synthase is blocked and folate becomes trapped as 5-methyl-THF, which cannot be recycled to THF. This reduces the THF pool available for thymidylate and purine synthesis, causing **megaloblastic anemia** (impaired DNA synthesis with preserved RNA/protein synthesis produces large, immature erythroid precursors). Because folate supplementation can correct the anemia but not the neurologic damage, high-dose folic acid can **mask B₁₂ deficiency** while neurologic injury progresses.

**Vitamin B₁₂ absorption**

1. Released from food protein by gastric acid and pepsin; binds haptocorrin (salivary R-protein).
2. Pancreatic proteases degrade haptocorrin in the duodenum; B₁₂ binds **intrinsic factor (IF)**, secreted by gastric parietal cells.
3. The B₁₂-IF complex is absorbed in the **terminal ileum** via the cubam receptor (cubilin and amnionless).
4. B₁₂ is transported in plasma by **transcobalamin II**; the liver stores several years' supply.

**Causes of deficiency**: pernicious anemia (autoimmune destruction of parietal cells or anti-IF antibodies), atrophic gastritis, gastrectomy, ileal disease or resection, *Diphyllobothrium latum* infection, metformin or proton-pump-inhibitor use (some evidence), and strict vegan diets without supplementation.

**Diagnostic markers**: low serum B₁₂; elevated **methylmalonic acid (MMA)** (elevated in B₁₂ deficiency, not folate deficiency) and elevated **homocysteine** (elevated in both).

**Folate and neural tube defects**: periconceptional folic acid supplementation reduces the risk of neural tube defects (spina bifida, anencephaly), which is the basis for mandatory grain fortification programs in many countries. Folate antagonists (methotrexate, trimethoprim) and antiepileptic drugs can impair folate metabolism.

#### Vitamin C (Ascorbic Acid)

**Functions**

| Function | Mechanism |
| --- | --- |
| Collagen synthesis | Cofactor for **prolyl hydroxylase** and **lysyl hydroxylase** (keeps Fe²⁺ in the active site reduced); hydroxyproline stabilizes the collagen triple helix |
| Antioxidant | Water-soluble electron donor; regenerates vitamin E |
| Iron absorption | Reduces Fe³⁺ to Fe²⁺ and forms absorbable chelates in the gut |
| Carnitine and neurotransmitter synthesis | Cofactor for dopamine β-hydroxylase and for enzymes in carnitine biosynthesis |

**Deficiency**: **scurvy** (defective collagen: perifollicular hemorrhages, gingival bleeding, poor wound healing, corkscrew hairs, ecchymoses, fatigue). Humans (and some other primates) lack **L-gulonolactone oxidase (GULO)**, so dietary vitamin C is required.

**Toxicity**: generally low; high doses can cause gastrointestinal upset and may increase oxalate excretion (kidney stone risk in susceptible individuals).

---

### Macrominerals

#### Calcium and Phosphate Homeostasis

Approximately 99% of body calcium is in bone (as hydroxyapatite); the remainder is in extracellular fluid and cells, where tightly regulated ionized Ca²⁺ underlies muscle contraction, neurotransmission, coagulation, and intracellular signaling.

**Hormonal regulation**

| Hormone | Stimulus | Actions |
| --- | --- | --- |
| **Parathyroid hormone (PTH)** | Low ionized Ca²⁺ (sensed by the parathyroid **calcium-sensing receptor, CaSR**) | Bone resorption (via RANKL); ↑ renal Ca²⁺ reabsorption; ↓ renal phosphate reabsorption; stimulates renal 1α-hydroxylase (↑ calcitriol) |
| **Calcitriol** | PTH, low Ca, low Pi | ↑ intestinal Ca and Pi absorption; supports bone mineralization |
| **Calcitonin** (C-cells of thyroid) | High Ca²⁺ | Inhibits osteoclasts; limited physiologic role in adult humans |
| **FGF23** (osteocytes) | High Pi, calcitriol | ↑ renal phosphate excretion; ↓ calcitriol synthesis |

```mermaid
flowchart TD
    A[Low serum ionized Ca2+] --> B[Parathyroid CaSR signaling reduced]
    B --> C[Increased PTH secretion]
    C --> D[Bone: RANKL-mediated resorption releases Ca and Pi]
    C --> E[Kidney: increased Ca reabsorption, decreased Pi reabsorption]
    C --> F[Kidney: increased 1-alpha-hydroxylase]
    F --> G[Increased calcitriol]
    G --> H[Gut: increased Ca and Pi absorption]
    D --> I[Serum Ca2+ rises]
    E --> I
    H --> I
    I -->|negative feedback| A
```

**Clinical states**

- **Hypocalcemia**: perioral paresthesia, tetany, positive Chvostek and Trousseau signs, prolonged QT.
- **Hypercalcemia**: "stones, bones, groans, and psychiatric overtones" (kidney stones, bone pain, GI symptoms, neuropsychiatric effects); commonly due to primary hyperparathyroidism or malignancy.
- **Osteoporosis**: reduced bone mass and microarchitectural deterioration; risk factors include aging, estrogen deficiency, glucocorticoids, low calcium/vitamin D, and inactivity.

**Dietary considerations**: calcium absorption is reduced by phytates and oxalates and by high sodium intake (which increases urinary Ca loss); it is enhanced by vitamin D and lactose.

#### Phosphorus

- Component of hydroxyapatite, phospholipids, nucleic acids, ATP, and phosphorylated signaling intermediates; also a urinary and intracellular buffer.
- Deficiency is rare in the diet but occurs with **refeeding syndrome** (insulin-driven intracellular shift), chronic antacid use (aluminum binding), and some renal tubular disorders (impaired ATP synthesis, hemolysis, muscle weakness).
- **Hyperphosphatemia** is a central problem of chronic kidney disease (secondary hyperparathyroidism, vascular calcification).

#### Magnesium

- Cofactor of more than 300 enzymes, notably all reactions involving **ATP** (as Mg-ATP), plus DNA/RNA polymerases and ion channel regulation.
- Required for PTH secretion and action; **hypomagnesemia causes refractory hypocalcemia and hypokalemia**.
- Deficiency features: neuromuscular hyperexcitability, arrhythmias; causes include diuretics, alcohol use disorder, and malabsorption.

#### Sodium, Potassium, and Chloride (Electrolytes)

| Ion | Principal roles | Regulation |
| --- | --- | --- |
| **Na⁺** | Extracellular osmolarity and volume; membrane potentials; secondary active transport | RAAS, ADH, natriuretic peptides |
| **K⁺** | Intracellular cation; resting membrane potential; cardiac and neuromuscular excitability | Aldosterone, insulin, catecholamines, acid-base status |
| **Cl⁻** | Major extracellular anion; gastric HCl; acid-base balance | Follows Na⁺; renal handling |

The **Na⁺/K⁺-ATPase** maintains the ion gradients (3 Na⁺ out, 2 K⁺ in per ATP) and consumes a large fraction of resting energy expenditure. Both hypo- and hyperkalemia can cause life-threatening arrhythmias.

---

### Trace Elements

#### Iron

**Functions**: heme (hemoglobin, myoglobin, cytochromes, catalase, peroxidases), iron-sulfur clusters (electron transport chain, aconitase), and non-heme enzymes (ribonucleotide reductase, hydroxylases).

**Absorption**

- **Heme iron** (meat): absorbed intact by enterocytes (about 15 to 35%); largely unaffected by other dietary factors.
- **Non-heme iron** (plants, fortified foods): Fe³⁺ is reduced to Fe²⁺ by **duodenal cytochrome b (DCYTB)** (aided by vitamin C) and taken up by **DMT1**; absorption is about 2 to 20% and is inhibited by phytates, polyphenols, calcium, and enhanced by ascorbate and meat factor.
- Iron exits the enterocyte via **ferroportin**, is oxidized by **hephaestin** (or ceruloplasmin), and binds **transferrin** in plasma.

**Systemic regulation: the hepcidin-ferroportin axis**

$$\text{High iron stores or inflammation} \rightarrow \uparrow \text{hepcidin} \rightarrow \text{ferroportin degradation} \rightarrow \downarrow \text{iron absorption and release}$$

- **Hepcidin** (hepatic peptide hormone) binds ferroportin, causing its internalization and degradation, thereby limiting iron entry into plasma from enterocytes, macrophages, and hepatocytes.
- Hepcidin is **induced** by iron loading (via BMP/SMAD signaling) and inflammation (IL-6), and **suppressed** by iron deficiency, hypoxia, and increased erythropoietic demand (via erythroferrone).
- The body has **no regulated iron-excretion pathway**; homeostasis is controlled at the level of absorption (losses occur through desquamation and bleeding).

**Cellular regulation**: **IRE/IRP** system: when cellular iron is low, iron regulatory proteins (IRPs) bind iron-responsive elements (IREs) in mRNAs, increasing transferrin receptor 1 expression (stabilized mRNA) and repressing ferritin translation.

**Iron status markers**

| Test | Iron deficiency | Anemia of chronic disease | Iron overload |
| --- | --- | --- | --- |
| Serum ferritin | ↓ | Normal/↑ | ↑↑ |
| Serum iron | ↓ | ↓ | ↑ |
| TIBC | ↑ | ↓/normal | ↓ |
| Transferrin saturation | ↓ | ↓/normal | ↑↑ |
| Soluble transferrin receptor | ↑ | Normal | ↓ |

$$\text{Transferrin saturation (\%)} = \frac{\text{Serum iron}}{\text{TIBC}} \times 100$$

Ferritin is also an acute-phase reactant, so it can be falsely normal or elevated during inflammation.

**Deficiency**: microcytic hypochromic anemia; also fatigue, impaired cognition, and impaired immune function. It is the most common single-nutrient deficiency worldwide.

**Overload**: **hereditary hemochromatosis** (most commonly *HFE* C282Y homozygosity, leading to inappropriately low hepcidin) causes hepatic cirrhosis, diabetes, cardiomyopathy, and skin pigmentation; secondary overload occurs with repeated transfusions.

#### Zinc

- Structural and catalytic component of hundreds of enzymes (carbonic anhydrase, alcohol dehydrogenase, DNA/RNA polymerases, superoxide dismutase [Cu/Zn]) and of **zinc-finger** transcription factors.
- Roles in immune function, wound healing, growth, taste and smell, and insulin storage (Zn²⁺ in insulin hexamers).
- **Deficiency**: growth retardation, hypogonadism, impaired immunity, delayed wound healing, dermatitis (perioral and acral), diarrhea, loss of taste; **acrodermatitis enteropathica** is an inherited defect of zinc absorption (*SLC39A4*, ZIP4).
- Excess zinc induces **copper deficiency** (via enterocyte metallothionein induction that traps copper).

#### Copper

- Cofactor for **cytochrome c oxidase**, **Cu/Zn superoxide dismutase**, **ceruloplasmin** (ferroxidase), **lysyl oxidase** (collagen/elastin cross-linking), **dopamine β-hydroxylase**, and tyrosinase.
- **Menkes disease** (*ATP7A* mutation): impaired intestinal copper export → systemic copper deficiency, kinky hair, neurodegeneration, connective tissue defects.
- **Wilson disease** (*ATP7B* mutation): impaired hepatic biliary copper excretion and ceruloplasmin incorporation → copper accumulation in liver, brain (basal ganglia), and cornea (**Kayser-Fleischer rings**).
- Copper deficiency can mimic iron-deficiency anemia (impaired ferroxidase activity) and cause neutropenia and myeloneuropathy.

#### Iodine

- Essential component of **thyroid hormones (T₃ and T₄)**.
- Thyroid iodide trapping via the **sodium-iodide symporter (NIS)**; thyroid peroxidase (TPO) oxidizes iodide and iodinates thyroglobulin tyrosyl residues (MIT and DIT), which couple to form T₃ and T₄.
- **Deficiency**: goiter, hypothyroidism; in utero or early-life deficiency causes **cretinism** and irreversible neurodevelopmental impairment (iodine deficiency is the leading preventable cause of intellectual disability worldwide); salt iodization is the principal public health strategy.
- Both deficiency and excess can cause thyroid dysfunction (Wolff-Chaikoff effect with excess iodide).

#### Selenium

- Incorporated as **selenocysteine** (the 21st amino acid, encoded by a UGA codon recoded by a SECIS element) in **selenoproteins**: glutathione peroxidases (GPx; peroxide detoxification), thioredoxin reductases, and **iodothyronine deiodinases** (T₄ → T₃ activation).
- **Deficiency**: Keshan disease (cardiomyopathy, in selenium-poor regions), Kashin-Beck disease (osteoarthropathy), impaired thyroid function.
- **Toxicity (selenosis)**: hair and nail loss, garlic breath, neurologic effects; narrow margin between adequacy and toxicity.

#### Other Trace Elements

| Element | Key functions | Notes |
| --- | --- | --- |
| **Manganese** | Cofactor for mitochondrial **MnSOD**, arginase, pyruvate carboxylase, glycosyltransferases | Excess (occupational inhalation) causes manganism (parkinsonian syndrome) |
| **Molybdenum** | Cofactor (molybdopterin) for **sulfite oxidase**, xanthine oxidase, aldehyde oxidase | Deficiency very rare; sulfite oxidase deficiency is a severe inborn error |
| **Chromium** | Proposed role in insulin action (chromodulin) | Essentiality in humans is debated [Inference: evidence for a defined role is limited] |
| **Fluoride** | Incorporated into enamel as fluorapatite, increasing resistance to acid | Excess causes dental and skeletal fluorosis |
| **Cobalt** | Component of vitamin B₁₂ | Requirement is met via B₁₂ |

---

### Interactions and Bioavailability

| Interaction | Effect |
| --- | --- |
| Vitamin C + non-heme iron | Enhances iron absorption |
| Phytates, oxalates, polyphenols + Fe, Zn, Ca | Reduce mineral absorption |
| Calcium and iron/zinc (at high doses) | Competitive inhibition of absorption |
| High zinc → copper deficiency | Metallothionein-mediated copper trapping |
| Vitamin D + calcium | Vitamin D enhances Ca absorption |
| Vitamin E (high dose) + vitamin K | Possible antagonism, bleeding risk |
| Vitamin C + vitamin E | Ascorbate regenerates tocopheroxyl radical |
| Folate + B₁₂ | Methyl-folate trap; folate can mask B₁₂ deficiency |
| Vitamin B₆, B₂, B₁₂, folate | Interdependent in homocysteine metabolism |
| Mg + Ca, PTH, K | Magnesium deficiency causes functional hypoparathyroidism and hypokalemia |

---

### Assessment of Micronutrient Status

| Nutrient | Common assessment |
| --- | --- |
| Vitamin A | Serum retinol (poorly reflects liver stores unless very low); dark-adaptation test |
| Vitamin D | Serum 25(OH)D |
| Vitamin E | Serum α-tocopherol (relative to total lipids) |
| Vitamin K | PT/INR; PIVKA-II (undercarboxylated prothrombin) |
| Thiamine | Erythrocyte transketolase activity; whole-blood TPP |
| Riboflavin | Erythrocyte glutathione reductase activity coefficient |
| B₆ | Plasma PLP |
| Folate | Serum folate (recent intake); RBC folate (tissue stores); homocysteine |
| B₁₂ | Serum B₁₂; MMA; holotranscobalamin |
| Vitamin C | Plasma ascorbate |
| Iron | Ferritin, transferrin saturation, sTfR, hemoglobin |
| Zinc | Plasma zinc (affected by inflammation and albumin) |
| Iodine | Urinary iodine concentration (population level), TSH |
| Selenium | Plasma selenium, GPx activity |

**Example: Interpreting a macrocytic anemia**

A patient presents with MCV 118 fL, elevated homocysteine, and elevated methylmalonic acid; serum folate is normal.

**Output**: elevated MMA together with elevated homocysteine points to **vitamin B₁₂ deficiency** (in isolated folate deficiency, homocysteine is elevated but MMA is normal). Further evaluation (anti-intrinsic-factor antibodies, dietary and medication history, gastrointestinal causes) identifies the etiology.

---

### Clinical and Public Health Aspects

- **Fortification**: iodized salt, folic acid in grain, vitamin D in milk, iron in cereals, vitamin A in oils or sugar in some regions.
- **At-risk groups**: pregnant and lactating women (folate, iron, iodine, choline), infants (vitamin K, vitamin D, iron), older adults (B₁₂, vitamin D, calcium), vegans (B₁₂, iron, zinc, iodine, omega-3 status), people with malabsorption or bariatric surgery (B₁₂, iron, folate, calcium, vitamin D, thiamine, zinc, copper), and people with alcohol use disorder (thiamine, folate, magnesium, zinc).
- **Refeeding syndrome**: on nutritional rehabilitation of severely malnourished patients, insulin surge drives intracellular shift of phosphate, potassium, and magnesium, and increased thiamine demand can precipitate Wernicke encephalopathy; thiamine and electrolyte repletion are standard precautions.
- **Supplements**: benefit is clearest for correcting documented deficiency or specific indications (for example, folic acid periconceptionally). Large trials have generally not shown cardiovascular or cancer-prevention benefits for routine multivitamin or antioxidant supplementation in well-nourished populations, and some (β-carotene in smokers, high-dose vitamin E) showed harm.
- **Vitamin-responsive inborn errors**: certain enzyme defects respond to pharmacologic doses of the cofactor (for example, some forms of homocystinuria to B₆, methylmalonic acidemia to B₁₂, maple syrup urine disease to thiamine).

---

### Summary Table: Vitamin Roles in Core Metabolic Pathways

| Pathway | Vitamins / minerals involved |
| --- | --- |
| Glycolysis / pyruvate oxidation | B₁ (TPP), B₂ (FAD), B₃ (NAD⁺), B₅ (CoA), lipoate; Mg (ATP-dependent kinases) |
| TCA cycle | B₁, B₂, B₃, B₅; Fe (aconitase), Mg |
| Fatty acid synthesis / oxidation | B₅ (CoA, ACP), B₇ (biotin), B₂, B₃; carnitine (requires vitamin C, iron) |
| Amino-acid metabolism | B₆ (PLP), B₃, folate, B₁₂, Zn |
| Gluconeogenesis | B₇ (pyruvate carboxylase), Mg, Zn |
| Pentose phosphate pathway | B₁ (transketolase), B₃ (NADP⁺) |
| Nucleotide synthesis | Folate, B₁₂, B₆, Zn (polymerases), Fe (ribonucleotide reductase) |
| Oxidative phosphorylation | B₂ (FAD/FMN), B₃, Fe, Cu (cytochrome oxidase), coenzyme Q |
| Antioxidant defense | Vitamins C and E, Se (GPx), Zn/Cu/Mn (SOD), B₂ (glutathione reductase) |
| Bone and calcium metabolism | Vitamins D, K, A; Ca, P, Mg |
| Oxygen transport | Fe (heme), B₆ (ALAS), B₁₂ and folate (erythropoiesis), Cu |
| Thyroid metabolism | Iodine, Se, Fe (TPO) |

**Conclusion**

Vitamins and minerals act as the molecular "enablers" of metabolism: B vitamins furnish the coenzymes for energy and biosynthetic reactions, folate and B₁₂ sustain one-carbon metabolism and DNA synthesis, fat-soluble vitamins regulate gene expression, coagulation, vision, and mineral homeostasis, and minerals provide structural, catalytic, electrolyte, and oxygen-transport functions. Because homeostasis is maintained by tightly regulated absorption, transport, and storage mechanisms (hepcidin for iron, PTH/calcitriol/FGF23 for calcium and phosphate, intrinsic factor for B₁₂), disturbances in intake, absorption, or regulation lead to well-defined deficiency or toxicity syndromes. Effective nutrition assessment integrates dietary history, biochemical markers, and clinical context.

---

### Related Topics

- Coenzymes and cofactors in enzyme catalysis
- One-carbon metabolism, methylation, and epigenetic regulation
- Iron homeostasis, hepcidin, and disorders of iron metabolism
- Calcium and phosphate homeostasis; bone remodeling and osteoporosis
- Antioxidant defense systems and oxidative stress
- Thyroid hormone synthesis and iodine metabolism
- Nuclear receptor signaling (RAR/RXR, VDR)
- Malabsorption syndromes and bariatric-surgery nutrition
- Nutrigenomics (for example, *MTHFR* polymorphisms) and personalized nutrition
- Malnutrition, refeeding syndrome, and parenteral nutrition
- Inborn errors of metabolism with vitamin-responsive forms
- Public health nutrition: fortification and supplementation programs
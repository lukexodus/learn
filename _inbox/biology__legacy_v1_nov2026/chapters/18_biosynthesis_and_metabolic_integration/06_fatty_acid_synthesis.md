## Fatty Acid Synthesis


### Overview

Fatty acid synthesis (de novo lipogenesis, DNL) is the anabolic pathway that builds long-chain saturated fatty acids from two-carbon units derived from acetyl-CoA. In mammals the principal product is **palmitate (C16:0)**, which is subsequently elongated, desaturated, and esterified into triacylglycerol (TAG), phospholipids, cholesteryl esters, and signaling lipids. The pathway is active mainly in the liver, lactating mammary gland, and adipose tissue (the relative contribution of liver versus adipose tissue varies by species and diet), and it is strongly upregulated in many cancers.

The pathway has three defining features:

- **Cytosolic location.** Fatty acid synthesis occurs in the cytosol, whereas β-oxidation occurs in the mitochondrial matrix (and peroxisomes). This spatial separation permits independent regulation.
- **Malonyl-CoA as the elongation donor.** Acetyl-CoA is first carboxylated to malonyl-CoA, and each elongation round uses malonyl-CoA as the two-carbon donor, with the extra carbon lost as CO₂.
- **NADPH as the reductant.** The two reduction steps in each cycle use NADPH, not NADH.

**Key Points**

- The committed, rate-controlling step is **acetyl-CoA carboxylase (ACC)**, which converts acetyl-CoA to malonyl-CoA using biotin, ATP, and HCO₃⁻.
- In animals, a single multifunctional polypeptide, **fatty acid synthase (FAS/FASN)**, catalyzes all subsequent steps and carries the growing chain on an acyl carrier protein (ACP) domain via a phosphopantetheine arm.
- Seven rounds of elongation convert one acetyl-CoA primer and seven malonyl-CoA units into palmitate.
- Citrate export from mitochondria and its cleavage by ATP-citrate lyase supply cytosolic acetyl-CoA. The pentose phosphate pathway, malic enzyme, and (in some tissues) IDH1 supply NADPH.
- Regulation is hormonal (insulin, glucagon), allosteric (citrate, long-chain acyl-CoA, malonyl-CoA), covalent (AMPK and PKA phosphorylation of ACC), and transcriptional (SREBP-1c, ChREBP, LXR).

### Overall Pathway Architecture

```mermaid
flowchart TD
    GLC["Glucose"] --> PYR["Pyruvate"]
    PYR -->|"PDH (mitochondria)"| MAC["Mitochondrial acetyl-CoA"]
    MAC -->|"Citrate synthase"| CIT["Citrate"]
    CIT -->|"Citrate carrier (SLC25A1)"| CCIT["Cytosolic citrate"]
    CCIT -->|"ATP-citrate lyase (ACLY)"| CAC["Cytosolic acetyl-CoA"]
    CAC -->|"ACC: ATP, HCO3-, biotin"| MAL["Malonyl-CoA"]
    CAC --> FAS["Fatty acid synthase cycles"]
    MAL --> FAS
    NADPH["NADPH (PPP, malic enzyme)"] --> FAS
    FAS --> PAL["Palmitate (C16:0)"]
    PAL --> ELO["Elongation (ELOVL) and desaturation (SCD1, FADS)"]
    ELO --> ESTER["Esterification: TAG, phospholipids, cholesteryl esters"]
    MAL -->|"Inhibits CPT1"| CPT["Blocks fatty acid entry to mitochondria"]
```

### Supplying the Substrates

#### Cytosolic Acetyl-CoA

Acetyl-CoA is generated in mitochondria (from pyruvate dehydrogenase, β-oxidation, and amino acid catabolism), but the inner mitochondrial membrane is impermeable to it. The **citrate shuttle** transports it:

1. Acetyl-CoA condenses with oxaloacetate to form **citrate** (citrate synthase). Under conditions of high energy charge, the TCA cycle slows and citrate accumulates.
2. Citrate is exported to the cytosol by the **mitochondrial citrate carrier (CIC, SLC25A1)**.
3. **ATP-citrate lyase (ACLY)** cleaves citrate in an ATP-dependent reaction:

$$\text{Citrate} + \text{ATP} + \text{CoA-SH} \rightarrow \text{Acetyl-CoA} + \text{Oxaloacetate} + \text{ADP} + \text{P}_i$$

Cytosolic oxaloacetate is reduced to malate by cytosolic malate dehydrogenase (using NADH). Malate is then oxidatively decarboxylated to pyruvate by **malic enzyme (ME1)**, which generates NADPH. Pyruvate re-enters mitochondria, completing a cycle often called the **pyruvate-malate (citrate-pyruvate) cycle**. An alternative cytosolic acetyl-CoA source is **acetyl-CoA synthetase 2 (ACSS2)**, which uses acetate. This route becomes important under hypoxia and in some tumors.

#### NADPH Supply

Synthesis of one palmitate requires **14 NADPH**. Principal sources:

| Source | Enzyme(s) | NADPH per substrate turn |
| --- | --- | --- |
| Oxidative pentose phosphate pathway | Glucose-6-phosphate dehydrogenase, 6-phosphogluconate dehydrogenase | 2 per glucose-6-phosphate |
| Malic enzyme (cytosolic) | ME1 | 1 per malate |
| Cytosolic isocitrate dehydrogenase | IDH1 | 1 per isocitrate |
| Folate-mediated one-carbon metabolism | MTHFD1 | Contributes in some tissues |

The relative contribution of each source varies by tissue and nutritional state. In adipose tissue and liver, the pentose phosphate pathway and malic enzyme are the major contributors, though their exact split depends on species and diet.

### Acetyl-CoA Carboxylase: The Committed Step

**Acetyl-CoA carboxylase (ACC)** catalyzes the irreversible carboxylation of acetyl-CoA:

$$\text{Acetyl-CoA} + \text{HCO}_3^- + \text{ATP} \rightarrow \text{Malonyl-CoA} + \text{ADP} + \text{P}_i$$

#### Mechanism

The reaction proceeds in two half-reactions on distinct domains:

1. **Biotin carboxylase (BC) domain:** Uses ATP to carboxylate the biotin cofactor, which is covalently attached to a lysine on the biotin carboxyl carrier protein (BCCP) domain.
2. **Carboxyltransferase (CT) domain:** Transfers the carboxyl group from carboxybiotin to acetyl-CoA, forming malonyl-CoA.

The flexible biotinyl-lysine arm swings between the two active sites.

#### Isoforms

| Isoform | Location | Primary role |
| --- | --- | --- |
| ACC1 (ACACA) | Cytosol; liver, adipose tissue, mammary gland | Supplies malonyl-CoA for fatty acid synthesis |
| ACC2 (ACACB) | Outer mitochondrial membrane; heart, skeletal muscle, liver | Generates a local malonyl-CoA pool that inhibits CPT1 and so limits fatty acid oxidation |

In bacteria, ACC is a multi-subunit complex (AccA, AccB, AccC, AccD) rather than a single polypeptide.

#### Regulation of ACC

| Mechanism | Effect |
| --- | --- |
| **Citrate** (allosteric) | Promotes polymerization into active filaments; activates |
| **Long-chain acyl-CoA** (allosteric) | Feedback inhibition (palmitoyl-CoA) |
| **AMPK phosphorylation** (Ser79 on ACC1 in human numbering, with corresponding sites on ACC2) | Inhibits; couples FA synthesis to cellular energy status |
| **PKA phosphorylation** (glucagon, epinephrine) | Inhibits |
| **Insulin** (via protein phosphatase 2A and other mechanisms) | Dephosphorylation promotes activation |
| **Transcriptional control** | SREBP-1c, ChREBP, and nutritional state regulate ACC1 expression |

### Fatty Acid Synthase

#### Architecture

Animal **fatty acid synthase (FASN)** is a homodimer of ~270 kDa polypeptides (type I FAS). Each polypeptide contains seven catalytic activities and an ACP domain on one chain. The head-to-tail, X-shaped dimer arrangement means chain growth involves cooperation between domains of the two subunits. Bacteria and plant plastids instead use a **type II FAS**, in which each activity is a separate, dissociable protein, and fungal type I FAS forms a large α₆β₆ barrel.

| Domain | Abbreviation | Function |
| --- | --- | --- |
| Malonyl/acetyl transferase | MAT | Loads acetyl and malonyl groups from CoA onto ACP |
| β-Ketoacyl synthase | KS | Condensation (chain elongation) |
| β-Ketoacyl reductase | KR | Reduces the β-keto group (NADPH) |
| β-Hydroxyacyl dehydratase | DH | Eliminates water to form a *trans*-Δ² double bond |
| Enoyl reductase | ER | Reduces the double bond (NADPH) |
| Acyl carrier protein | ACP | Carries the growing chain on a phosphopantetheine arm |
| Thioesterase | TE | Releases free palmitate |

The **phosphopantetheine** prosthetic group (derived from pantothenate/vitamin B₅, installed by a phosphopantetheinyl transferase) is attached to a serine on ACP. A cysteine thiol on the KS domain provides the second attachment point for the growing chain.

#### The Elongation Cycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 480" width="780" height="480" role="img">
<title>Fatty acid synthase elongation cycle (svg_diagram)</title>
<rect x="0" y="0" width="780" height="480" fill="#ffffff" stroke="#b0bec5" />
<text x="390" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">FAS Elongation Cycle (svg_diagram)</text>
<rect x="40" y="70" width="220" height="55" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="150" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Acyl-KS (Cₙ)</text>
<text x="150" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">+ Malonyl-ACP</text>
<rect x="520" y="70" width="220" height="55" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="630" y="94" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">β-Ketoacyl-ACP (Cₙ₊₂)</text>
<text x="630" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">+ CO₂ released</text>
<rect x="520" y="215" width="220" height="50" rx="8" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" />
<text x="630" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">D-β-Hydroxyacyl-ACP</text>
<rect x="520" y="345" width="220" height="50" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="630" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">trans-Δ²-Enoyl-ACP</text>
<rect x="40" y="345" width="220" height="50" rx="8" fill="#ede7f6" stroke="#4527a0" stroke-width="2" />
<text x="150" y="375" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#1a1a1a">Acyl-ACP (Cₙ₊₂)</text>
<line x1="264" y1="98" x2="516" y2="98" stroke="#37474f" stroke-width="2" marker-end="url(#arrfas)" />
<line x1="630" y1="129" x2="630" y2="211" stroke="#37474f" stroke-width="2" marker-end="url(#arrfas)" />
<line x1="630" y1="269" x2="630" y2="341" stroke="#37474f" stroke-width="2" marker-end="url(#arrfas)" />
<line x1="516" y1="370" x2="264" y2="370" stroke="#37474f" stroke-width="2" marker-end="url(#arrfas)" />
<line x1="150" y1="341" x2="150" y2="129" stroke="#37474f" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrfas)" />
<text x="390" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">1. Condensation (KS)</text>
<text x="640" y="170" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">2. Reduction (KR)</text>
<text x="640" y="186" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">NADPH → NADP⁺</text>
<text x="640" y="310" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">3. Dehydration (DH)</text>
<text x="640" y="326" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">− H₂O</text>
<text x="390" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">4. Reduction (ER)</text>
<text x="390" y="396" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">NADPH → NADP⁺</text>
<text x="160" y="240" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">5. Translocation (ACP → KS)</text>
<text x="160" y="256" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Chain moves to KS cysteine;</text>
<text x="160" y="272" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">ACP is reloaded with malonyl</text>
<rect x="40" y="425" width="700" height="40" rx="6" fill="#f5f5f5" stroke="#b0bec5" />
<text x="390" y="442" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">After 7 cycles the C16 acyl chain is hydrolyzed by the thioesterase (TE) domain to release palmitate.</text>
<text x="390" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Each cycle: 1 malonyl-CoA consumed, 1 CO₂ released, 2 NADPH oxidized.</text>
</svg>

#### Stepwise Reactions

**Priming and loading**

1. **Acetyl transfer:** The MAT domain transfers the acetyl group from acetyl-CoA to ACP's phosphopantetheine thiol, and it is then moved to the cysteine of KS.
2. **Malonyl transfer:** MAT loads a malonyl group from malonyl-CoA onto ACP.

**Cycle (repeated 7 times for palmitate)**

| Step | Domain | Reaction | Cofactor |
| --- | --- | --- | --- |
| 1. Condensation | KS | Acyl-S-KS + malonyl-S-ACP → β-ketoacyl-S-ACP + CO₂ + HS-KS | None; decarboxylation drives the reaction |
| 2. Reduction | KR | β-Ketoacyl-ACP → D-β-hydroxyacyl-ACP | NADPH → NADP⁺ |
| 3. Dehydration | DH | D-β-Hydroxyacyl-ACP → *trans*-Δ²-enoyl-ACP + H₂O | None |
| 4. Reduction | ER | *trans*-Δ²-Enoyl-ACP → saturated acyl-ACP | NADPH → NADP⁺ |

After step 4, the lengthened acyl group is transferred back to the KS cysteine, ACP is reloaded with another malonyl group, and the cycle repeats.

**Termination**

When the chain reaches 16 carbons, the **thioesterase (TE)** domain hydrolyzes the thioester and releases free **palmitate**. Chain length is determined mainly by the specificity of the KS and TE domains, which is why mammalian FAS stops at C16 (in lactating mammary gland, a separate thioesterase II produces medium-chain C8–C12 fatty acids).

#### Key Differences from β-Oxidation

| Feature | Fatty acid synthesis | β-Oxidation |
| --- | --- | --- |
| Location | Cytosol | Mitochondrial matrix and peroxisomes |
| Acyl carrier | ACP (phosphopantetheine) | Coenzyme A |
| Two-carbon unit | Malonyl (3C; CO₂ lost) | Acetyl-CoA (released) |
| Redox cofactor | NADPH | FAD, NAD⁺ |
| Hydroxyacyl stereochemistry | **D**-β-hydroxyacyl | **L**-3-hydroxyacyl |
| Enzyme organization | Multifunctional complex (animals) | Separate enzymes or small complexes |
| Direction of chain growth | Methyl end is the first-incorporated acetyl group; carboxyl end is added last | Carboxyl end is degraded first |
| Allosteric control | Citrate activates ACC | Malonyl-CoA inhibits CPT1 |

### Stoichiometry and Energetics

#### Malonyl-CoA Formation

$$7\,\text{Acetyl-CoA} + 7\,\text{CO}_2 + 7\,\text{ATP} \rightarrow 7\,\text{Malonyl-CoA} + 7\,\text{ADP} + 7\,\text{P}_i$$

The CO₂ consumed here is lost again during condensation, so it does not appear in the net equation.

#### Palmitate Synthesis

$$\text{Acetyl-CoA} + 7\,\text{Malonyl-CoA} + 14\,\text{NADPH} + 14\,\text{H}^+ \rightarrow \text{Palmitate} + 7\,\text{CO}_2 + 14\,\text{NADP}^+ + 8\,\text{CoA-SH} + 6\,\text{H}_2\text{O}$$

#### Net Equation

$$8\,\text{Acetyl-CoA} + 7\,\text{ATP} + 14\,\text{NADPH} + 14\,\text{H}^+ \rightarrow \text{Palmitate} + 8\,\text{CoA-SH} + 6\,\text{H}_2\text{O} + 7\,\text{ADP} + 7\,\text{P}_i + 14\,\text{NADP}^+$$

#### Cost Accounting

| Item | Quantity per palmitate |
| --- | --- |
| Acetyl-CoA consumed | 8 |
| ATP for ACC carboxylation | 7 |
| NADPH consumed | 14 |
| ATP for ACLY (cytosolic acetyl-CoA via citrate) | 8 (one per acetyl-CoA, when acetyl-CoA is exported as citrate) |
| NADPH from malic enzyme (if the pyruvate-malate cycle supplies it) | up to 8 |

If we treat the NADPH as roughly equivalent in energy to NADH at ~2.5 ATP, then the NADPH cost represents a substantial investment. Palmitate synthesis is therefore a high-cost process, and it is only favorable when energy charge and reducing power are abundant. These accountings are approximations: the relative ATP and NADPH cost depends on how the acetyl-CoA is generated and how NADPH is regenerated.

### Elongation and Desaturation After Palmitate

Palmitate is the product of the cytosolic FAS, but most cellular lipids require longer or unsaturated chains.

#### Elongation (ELOVL Enzymes)

Fatty acid elongation in the **endoplasmic reticulum** uses malonyl-CoA, NADPH, and a four-step cycle chemically parallel to FAS. Unlike FAS, the intermediates are CoA esters, and the reactions are catalyzed by separate ER membrane proteins:

1. **ELOVL** (condensation; elongation of very-long-chain fatty acids), rate-limiting and substrate-specific
2. **KAR (HSD17B12)**: β-ketoacyl reductase
3. **HACD1–4**: 3-hydroxyacyl-CoA dehydratase
4. **TER (TECR)**: *trans*-2-enoyl-CoA reductase

| ELOVL | Preferred substrate/activity |
| --- | --- |
| ELOVL1 | Saturated and monounsaturated C20–C28; sphingolipid chain lengths |
| ELOVL3 | C16–C22 saturated and monounsaturated; skin, brown fat |
| ELOVL5 | C18–C20 polyunsaturated (e.g., γ-linolenate) |
| ELOVL6 | C12–C16 saturated and monounsaturated; converts palmitate to stearate |
| ELOVL2 | C20–C22 polyunsaturated |
| ELOVL4 | C26 and longer; retina and skin |

Mitochondrial elongation systems also exist but are quantitatively minor.

#### Desaturation

Desaturases are ER membrane enzymes that use O₂, NADH, **cytochrome b₅ reductase**, and **cytochrome b₅** to introduce *cis* double bonds:

$$\text{Stearoyl-CoA} + \text{NADH} + \text{H}^+ + \text{O}_2 \rightarrow \text{Oleoyl-CoA} + \text{NAD}^+ + 2\,\text{H}_2\text{O}$$

| Desaturase | Gene | Action |
| --- | --- | --- |
| Stearoyl-CoA desaturase (Δ9) | *SCD1* (human *SCD*) | 16:0 → 16:1 (n-7); 18:0 → 18:1 (n-9) |
| Δ6-desaturase | *FADS2* | Rate-limiting in polyunsaturated fatty acid (PUFA) synthesis |
| Δ5-desaturase | *FADS1* | Converts 20:3 n-6 to arachidonate (20:4 n-6) |
| Δ4-desaturase | Mammalian pathway is indirect (via peroxisomal β-oxidation of 24:6) | Produces DHA (22:6 n-3) |

**Essential fatty acids.** Mammals lack Δ12- and Δ15-desaturases and therefore cannot introduce double bonds beyond the Δ9 position toward the methyl end. **Linoleic acid (18:2, n-6)** and **α-linolenic acid (18:3, n-3)** must therefore come from the diet. They are the precursors of arachidonic acid, eicosapentaenoic acid (EPA), and docosahexaenoic acid (DHA), and in turn of eicosanoid mediators (prostaglandins, thromboxanes, leukotrienes). Plants and many microbes possess Δ12 and Δ15 desaturases.

### Assembly into Complex Lipids

Newly synthesized and diet-derived fatty acids are activated to acyl-CoA by acyl-CoA synthetases and incorporated into TAG by the **glycerol-3-phosphate (Kennedy) pathway**:

1. **GPAT** acylates glycerol-3-phosphate to lysophosphatidic acid (LPA).
2. **AGPAT (LPAAT)** forms phosphatidic acid (PA).
3. **Lipin (PAP)** dephosphorylates PA to diacylglycerol (DAG).
4. **DGAT1/DGAT2** esterify DAG to form TAG.

Phosphatidic acid and DAG are also precursors for phospholipids (through CDP-DAG and the Kennedy CDP-choline and CDP-ethanolamine routes). In the liver, TAG is packaged into **VLDL** (requiring apoB-100 and microsomal triglyceride transfer protein, MTP) for export, or stored in cytosolic lipid droplets. In adipocytes, glyceroneogenesis (PEPCK-C-dependent) provides glycerol-3-phosphate because adipocytes have little glycerol kinase.

### Regulation

#### Hormonal and Acute Control

| Condition | Signal | Effect on fatty acid synthesis |
| --- | --- | --- |
| Fed state | High insulin | ↑ ACC activity (dephosphorylation), ↑ ACLY, ↑ FASN expression; ↑ lipogenesis |
| Fasting | High glucagon, epinephrine | ↑ cAMP/PKA; ACC phosphorylation and inhibition |
| Low energy charge | High AMP:ATP | AMPK phosphorylates and inactivates ACC; ↓ lipogenesis |
| High citrate | Signals abundant carbon and energy | ↑ ACC polymerization and activity |
| High acyl-CoA | Signals excess fatty acids | ↓ ACC (feedback inhibition) |

#### Malonyl-CoA as an Integrator

Malonyl-CoA is both the substrate for synthesis and a potent inhibitor of **carnitine palmitoyltransferase 1 (CPT1)**, the gate for fatty acid entry into the mitochondrial matrix. When malonyl-CoA is high, newly made fatty acids cannot be shuttled into mitochondria for oxidation, which prevents a futile cycle of simultaneous synthesis and degradation. Reciprocal control of ACC and CPT1 is therefore a key point of metabolic integration.

#### Transcriptional Control

```mermaid
flowchart TD
    INS["Insulin"] -->|"PI3K, Akt, mTORC1"| SR["SREBP-1c (processing and transcription)"]
    GLU["High glucose"] --> CH["ChREBP (via xylulose-5-phosphate and glucose-6-phosphate signaling)"]
    LXR["LXR activation (oxysterols)"] --> SR
    SR --> GENES["ACLY, ACACA, FASN, SCD1, ELOVL6, GPAT"]
    CH --> GENES
    PUFA["Polyunsaturated fatty acids"] -.->|"Inhibit"| SR
    GLUC["Glucagon via PKA"] -.->|"Inhibit"| SR
    AMPK["AMPK"] -.->|"Inhibit"| SR
    GENES --> LIP["Increased lipogenic capacity"]
```

- **SREBP-1c** (sterol regulatory element-binding protein 1c): The principal insulin-responsive transcription factor for lipogenic genes. It is synthesized as an ER-bound precursor that is escorted by **SCAP** to the Golgi, where site-1 and site-2 proteases release the active N-terminal fragment. The related SREBP-2 mostly controls cholesterol synthesis, and SREBP-1a is more broadly activating.
- **ChREBP** (carbohydrate response element-binding protein): Responds to glucose metabolites. It cooperates with SREBP-1c to activate lipogenic gene transcription in the liver.
- **LXR**: Binds oxysterols and drives SREBP-1c expression.
- **PUFAs** suppress SREBP-1c processing and transcription and so reduce lipogenic gene expression.

#### Reciprocal Regulation with Oxidation

| Control point | Synthesis | Oxidation |
| --- | --- | --- |
| ACC | Active (substrate supply) | Inactive when ACC is phosphorylated |
| Malonyl-CoA | High | Low (CPT1 relief) |
| AMPK | Inhibits ACC | Activates oxidation by lowering malonyl-CoA |
| Insulin | Promotes | Suppresses |
| Glucagon | Suppresses | Promotes |

### Comparative and Tissue-Specific Biology

- **Liver:** Dominant site of DNL in humans on high-carbohydrate diets. Excess DNL contributes to hepatic steatosis (non-alcoholic fatty liver disease, NAFLD/MASLD).
- **Adipose tissue:** Significant DNL in rodents. In humans, DNL in adipose tissue is generally lower, and most adipose TAG derives from dietary fat and liver-derived VLDL, though contributions vary with diet and physiological state.
- **Lactating mammary gland:** Strongly upregulated DNL, producing medium-chain fatty acids (in many species) for milk fat.
- **Cancer cells:** Frequently overexpress FASN, ACLY, and ACC1 and rely on DNL for membrane lipid synthesis; this is the basis for investigational FASN inhibitors.
- **Plants:** Fatty acid synthesis occurs in **plastids (chloroplasts)** using a type II FAS with an ACP and a heteromeric ACC; the main early products are 16:0-ACP and 18:0-ACP, with a plastidial stearoyl-ACP desaturase converting 18:0 to 18:1.
- **Bacteria:** Type II FAS (FabA–FabZ, FabB/F, FabG, FabI, FabD, FabH); regulated by FabR/FadR and by ppGpp in some species. Many antibiotics (for example, triclosan and isoniazid targeting FabI/InhA) inhibit this pathway.
- **Fungi (yeast):** Type I FAS with the α₆β₆ barrel architecture and separate α and β polypeptides.

### Pharmacological and Experimental Tools

| Compound | Target | Notes |
| --- | --- | --- |
| **Cerulenin** | KS domain of FAS | Covalently modifies the active-site cysteine; widely used laboratory inhibitor |
| **C75** | FASN (and also affects CPT1) | Synthetic cerulenin analog; broad effects limit specificity |
| **Orlistat** | FASN thioesterase domain (also a pancreatic lipase inhibitor) | Antiobesity drug with FASN-inhibiting off-target activity |
| **TVB-2640 (denifanstat)** | FASN | Investigational; clinical studies in metabolic liver disease and oncology [Unverified: current trial status may have changed] |
| **TOFA** | ACC (as TOFyl-CoA) | Research inhibitor |
| **Soraphen A** | ACC biotin carboxylase domain | Natural product; research tool |
| **Firsocostat (GS-0976)** | ACC1/2 | Clinical investigation in steatohepatitis; effects on plasma triglycerides were noted |
| **Bempedoic acid** | ACLY (as bempedoyl-CoA) | Approved for lowering LDL cholesterol; also reduces lipogenic flux |
| **Statins** | HMG-CoA reductase | Cholesterol synthesis, not fatty acid synthesis (listed to avoid confusion) |

**Measuring de novo lipogenesis:**

| Method | Principle |
| --- | --- |
| [¹⁴C]Acetate or [³H]water incorporation | Radiolabel incorporated into the saponifiable lipid fraction |
| ¹³C-acetate or ²H₂O with GC-MS | Mass isotopomer distribution analysis (MIDA) of palmitate, which quantifies the fractional contribution of DNL |
| Palmitate index (16:0/18:2 n-6) | Proxy in plasma or tissue lipids; not a direct flux measurement |
| Gene and protein expression of ACLY, ACC, FASN | Reflects lipogenic capacity, not flux |

### Worked Calculation Example

**Example**

The following Python function tallies the cofactor cost for de novo synthesis of an even-chain saturated fatty acid from acetyl-CoA, with an optional breakdown showing the cost of exporting acetyl-CoA as citrate. All ATP-equivalent figures are conventions, because the exact P/O ratio of NADPH relative to NADH is not fixed.

```python
def fas_cost(n_carbons, atp_per_nadh=2.5, count_acly=True):
    """Cost of de novo synthesis for an even-chain saturated fatty acid
    (starting from cytosolic acetyl-CoA primer plus malonyl-CoA)."""
    if n_carbons % 2 != 0 or n_carbons < 4:
        raise ValueError("Use an even chain length of at least 4 carbons.")
    acetyl_total = n_carbons // 2            # all two-carbon units
    malonyl = acetyl_total - 1               # elongation units
    cycles = malonyl                         # one cycle per malonyl-CoA
    nadph = 2 * cycles                       # two reductions per cycle
    atp_acc = malonyl                        # ACC carboxylation
    atp_acly = acetyl_total if count_acly else 0
    atp_equiv_total = atp_acc + atp_acly + nadph * atp_per_nadh
    return {"cycles": cycles, "acetyl_coa": acetyl_total, "malonyl_coa": malonyl,
            "nadph": nadph, "atp_acc": atp_acc, "atp_acly": atp_acly,
            "atp_equiv_total": atp_equiv_total}

for name, n in [("Myristate (14:0)", 14), ("Palmitate (16:0)", 16), ("Stearate (18:0)", 18)]:
    r = fas_cost(n)
    print(f"{name:<18} cycles={r['cycles']} acetyl-CoA={r['acetyl_coa']} "
          f"malonyl-CoA={r['malonyl_coa']} NADPH={r['nadph']} "
          f"ATP(ACC)={r['atp_acc']} ATP(ACLY)={r['atp_acly']} "
          f"ATP-equiv={r['atp_equiv_total']:.1f}")
```

**Output**

```text
Myristate (14:0)   cycles=6 acetyl-CoA=7 malonyl-CoA=6 NADPH=12 ATP(ACC)=6 ATP(ACLY)=7 ATP-equiv=43.0
Palmitate (16:0)   cycles=7 acetyl-CoA=8 malonyl-CoA=7 NADPH=14 ATP(ACC)=7 ATP(ACLY)=8 ATP-equiv=50.0
Stearate (18:0)    cycles=8 acetyl-CoA=9 malonyl-CoA=8 NADPH=16 ATP(ACC)=8 ATP(ACLY)=9 ATP-equiv=57.0
```

For palmitate, the function gives 7 + 8 + 14 × 2.5 = 50 ATP-equivalents of input. Compare this with the roughly 106 ATP that complete oxidation of palmitate can yield: the overall round trip is energetically costly, so cells carefully gate the pathway. The figure of 50 is a convention-dependent estimate, and it overcounts if NADPH comes from malic enzyme and the oxaloacetate-to-malate step recycles part of the reducing power.

### Common Pitfalls

- Confusing the **number of elongation cycles (7)** with the **number of acetyl-CoA units (8)** for palmitate: one acetyl-CoA is the primer, and the other seven are supplied via malonyl-CoA.
- Believing the CO₂ added by ACC is incorporated into the fatty acid: it is released at each condensation, so the carbons in the chain originate entirely from acetyl-CoA.
- Writing NADH instead of **NADPH** as the reductant in FAS.
- Forgetting that acetyl-CoA cannot cross the mitochondrial membrane, so the **citrate shuttle** (or ACSS2) is needed.
- Confusing the stereochemistry: FAS uses **D**-β-hydroxyacyl-ACP, whereas β-oxidation uses **L**-3-hydroxyacyl-CoA.
- Assuming mammals can synthesize all fatty acids: linoleate and α-linolenate are essential.
- Equating FAS with the full elongation system: palmitate is the FAS product, and longer chains come from ER ELOVL enzymes.
- Overstating human adipose DNL: in humans, liver DNL is quantitatively more important than adipose DNL on typical mixed diets, although this depends on dietary carbohydrate, insulin state, and individual metabolism.

**Conclusion**

Fatty acid synthesis assembles palmitate in the cytosol from acetyl-CoA, using ACC to generate malonyl-CoA and the multifunctional FAS complex to carry out the repeated condensation, reduction, dehydration, and reduction cycle at the expense of ATP and NADPH. Downstream elongation and desaturation in the ER diversify the product, and the Kennedy pathway packages fatty acids into TAG and phospholipids. The pathway is controlled by insulin, glucagon, AMPK, citrate, acyl-CoA, and the SREBP-1c, ChREBP, and LXR transcription factors. Malonyl-CoA's inhibition of CPT1 prevents futile cycling with β-oxidation, and this reciprocal regulation integrates lipid synthesis with whole-body energy balance.

**Related Topics**

- Fatty acid oxidation and the carnitine shuttle
- Triacylglycerol synthesis and lipid droplet biology
- Phospholipid and sphingolipid biosynthesis
- Cholesterol biosynthesis and SREBP-2 regulation
- Eicosanoid biosynthesis from arachidonic acid
- Pentose phosphate pathway and NADPH homeostasis
- Citrate metabolism and ATP-citrate lyase biology
- AMPK and mTORC1 signaling in lipid metabolism
- VLDL assembly and hepatic lipid export
- Metabolic dysfunction-associated steatotic liver disease (MASLD)
- Lipid metabolism in cancer cells
- Bacterial type II fatty acid synthesis as an antibiotic target
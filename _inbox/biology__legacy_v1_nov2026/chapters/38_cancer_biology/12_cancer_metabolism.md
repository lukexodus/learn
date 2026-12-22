## Cancer Metabolism


Cancer metabolism is the study of how malignant cells rewire nutrient uptake, energy production, biosynthesis, and redox balance to support uncontrolled proliferation, survival under stress, invasion, and therapy resistance. Deregulated cellular metabolism (called "deregulating cellular energetics" in the 2011 version of the Hallmarks of Cancer framework) is a core cancer hallmark. Metabolic rewiring is driven by oncogenes, tumor suppressors, tissue of origin, and the local tumor microenvironment (TME), and it creates both diagnostic opportunities (such as FDG-PET imaging) and therapeutic opportunities (such as antifolates, asparaginase, and IDH inhibitors).

---

### Why Cancer Cells Rewire Metabolism

A proliferating cell must do three things at once:

1. **Generate energy** (ATP) at a rate matching demand.
2. **Synthesize biomass** (proteins, lipids, nucleotides, and some carbohydrates) to duplicate its contents before division.
3. **Maintain redox homeostasis**, with enough reducing power (NADPH) and electron acceptors ($\text{NAD}^+$) to drive anabolism and neutralize reactive oxygen species (ROS).

| Demand | Main metabolic sources |
| --- | --- |
| ATP | Glycolysis, oxidative phosphorylation (OXPHOS), fatty acid oxidation, amino acid oxidation |
| Carbon skeletons | Glucose, glutamine, serine, other amino acids, lipids, acetate, lactate |
| Nitrogen | Glutamine, aspartate, glycine, serine |
| Reducing power (NADPH) | Oxidative pentose phosphate pathway (PPP), folate and one-carbon metabolism, malic enzyme 1, IDH1/IDH2 |
| Electron acceptors | Lactate dehydrogenase, mitochondrial electron transport chain (ETC) |

**Key Points**

- Protein is the largest component of cell dry mass, followed by lipids and RNA (approximate proportions vary by cell type). Experiments in cultured cells have indicated that amino acids supply a large share of biomass carbon.
- The ATP demand of proliferating cells is often modest compared with their demand for biosynthetic precursors and reducing power.
- Metabolic phenotypes are context-dependent. A pathway essential in one tumor type or microenvironment can be dispensable in another, so results from culture dishes may not transfer to tumors in patients.

---

### Overview of Central Carbon Metabolism

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 520" width="800" height="520" role="img" aria-labelledby="ccmTitle">
<title id="ccmTitle">Central Carbon Metabolism in Tumor Cells (svg_diagram)</title>
<rect width="800" height="520" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111827">Central Carbon Metabolism in Tumor Cells (svg_diagram)</text>
<rect x="440" y="180" width="340" height="300" rx="14" fill="#f3f4f6" stroke="#6b7280" stroke-width="2" stroke-dasharray="6 4" />
<text x="455" y="200" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Mitochondrion</text>
<rect x="30" y="40" width="150" height="36" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="105" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Glucose</text>
<line x1="105" y1="76" x2="105" y2="128" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="113" y="106" font-family="Arial, sans-serif" font-size="11" fill="#111827">HK2</text>
<rect x="30" y="130" width="150" height="36" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="105" y="153" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Glucose-6-phosphate</text>
<line x1="105" y1="166" x2="105" y2="208" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="113" y="191" font-family="Arial, sans-serif" font-size="11" fill="#111827">glycolysis</text>
<rect x="30" y="210" width="150" height="36" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="105" y="233" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">3-Phosphoglycerate</text>
<line x1="105" y1="246" x2="105" y2="288" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="113" y="271" font-family="Arial, sans-serif" font-size="11" fill="#111827">PKM2</text>
<rect x="30" y="290" width="150" height="36" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="105" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Pyruvate</text>
<line x1="105" y1="326" x2="105" y2="368" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="113" y="351" font-family="Arial, sans-serif" font-size="11" fill="#111827">LDHA</text>
<rect x="30" y="370" width="150" height="36" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="105" y="393" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Lactate (MCT4 export)</text>
<line x1="180" y1="148" x2="228" y2="148" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<rect x="230" y="126" width="190" height="44" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="325" y="145" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Pentose phosphate pathway</text>
<text x="325" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">NADPH, ribose-5-phosphate</text>
<line x1="180" y1="228" x2="228" y2="228" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="183" y="221" font-family="Arial, sans-serif" font-size="10" fill="#111827">PHGDH</text>
<rect x="230" y="206" width="190" height="44" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="325" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Serine, glycine, one-carbon</text>
<text x="325" y="241" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">(PHGDH, SHMT, MTHFD)</text>
<line x1="180" y1="308" x2="468" y2="308" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="200" y="300" font-family="Arial, sans-serif" font-size="11" fill="#111827">PDH, import via MPC</text>
<rect x="470" y="290" width="120" height="36" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="530" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Acetyl-CoA</text>
<line x1="590" y1="308" x2="638" y2="308" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<rect x="640" y="290" width="130" height="36" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="705" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">TCA cycle</text>
<rect x="640" y="210" width="130" height="36" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="705" y="233" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">α-Ketoglutarate</text>
<line x1="705" y1="246" x2="705" y2="288" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<rect x="640" y="40" width="130" height="36" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="705" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Glutamine</text>
<line x1="705" y1="76" x2="705" y2="108" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="713" y="96" font-family="Arial, sans-serif" font-size="11" fill="#111827">GLS</text>
<rect x="640" y="110" width="130" height="36" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="705" y="133" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Glutamate</text>
<line x1="705" y1="146" x2="705" y2="208" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="713" y="170" font-family="Arial, sans-serif" font-size="11" fill="#111827">GLUD1, GOT2</text>
<path d="M705,326 L705,380 L325,380 L325,428" fill="none" stroke="#374151" stroke-width="2" marker-end="url(#ccmArrow)" />
<text x="335" y="372" font-family="Arial, sans-serif" font-size="11" fill="#111827">citrate, ACLY</text>
<rect x="230" y="430" width="190" height="36" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="325" y="453" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Lipid synthesis (ACC, FASN)</text>
<text x="455" y="350" font-family="Arial, sans-serif" font-size="11" fill="#111827">IDH mutation: 2-HG</text>
<text x="455" y="366" font-family="Arial, sans-serif" font-size="11" fill="#111827">SDH or FH loss: succinate or fumarate</text>
<rect x="470" y="420" width="290" height="44" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="615" y="439" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">NADH, FADH2 → ETC / OXPHOS</text>
<text x="615" y="455" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">ATP, NAD+ regeneration, aspartate</text>
<text x="400" y="505" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Dashed box: mitochondrion. Arrows show net carbon flow; enzyme names are representative.</text>
</svg>

---

### Signaling Control of Metabolism

Oncogenic signaling and tumor suppressor loss directly control nutrient transporters, metabolic enzymes, and metabolic transcription factors.

```mermaid
flowchart LR
    RTK["Growth factor receptors, RAS and KRAS signaling"] --> PI3K["PI3K"]
    PI3K --> AKT["AKT"]
    AKT -->|promotes| GLUT["GLUT1 surface expression and HK2 activity"]
    AKT --> MTORC1["mTORC1"]
    MTORC1 --> SREBP["SREBP: lipid and cholesterol synthesis"]
    MTORC1 --> HIF1["HIF-1a translation"]
    MTORC1 --> ANAB["Protein and nucleotide synthesis"]
    HIF1 --> GLYC["GLUT1, HK2, LDHA, PDK1 expression"]
    MYC["MYC"] --> GLYC
    MYC --> GLN["Glutamine transporters and GLS"]
    LKB1["LKB1"] --> AMPK["AMPK"]
    AMPK -->|inhibits| MTORC1
    P53["p53"] -->|restrains| GLYC
    NRF2["NRF2"] --> REDOX["Glutathione synthesis, PPP, NADPH enzymes"]
```

| Regulator | Type | Main metabolic effects |
| --- | --- | --- |
| PI3K–AKT–mTORC1 | Oncogenic pathway (often activated by *PIK3CA* mutation or *PTEN* loss) | Increases glucose uptake, glycolysis, lipid synthesis (SREBP), protein and nucleotide synthesis |
| HIF-1 (hypoxia-inducible factor 1) | Transcription factor stabilized by low oxygen or *VHL* loss | Induces glycolytic genes, *PDK1*, *LDHA*, *CA9*, and VEGF |
| MYC | Oncogenic transcription factor | Induces glucose and glutamine uptake, glutaminase, nucleotide synthesis, ribosome biogenesis |
| KRAS | Oncogene | Increases glucose uptake and glycolysis, hexosamine flux, macropinocytosis, autophagy dependence in some tumors |
| p53 | Tumor suppressor | Restrains glycolysis (TIGAR, reduced GLUT expression), supports OXPHOS (SCO2), induces GLS2 and other targets. Loss relieves these restraints. |
| LKB1–AMPK | Energy-sensing axis | AMPK senses low ATP and inhibits mTORC1 and anabolic processes. *LKB1* loss (common in lung adenocarcinoma) weakens this checkpoint. |
| NRF2–KEAP1 | Antioxidant response | NRF2 induces glutathione synthesis, NADPH-generating enzymes, and xCT. *KEAP1* loss stabilizes NRF2. |
| BRAF V600E | Oncogene | In melanoma, associated with suppression of OXPHOS programs and glycolytic bias, with reversal in some resistant states |

---

### Aerobic Glycolysis (the Warburg Effect)

#### Definition and Biochemistry

Otto Warburg observed in the 1920s that tumor tissue consumed glucose and secreted lactate at high rates even when oxygen was plentiful. This is called **aerobic glycolysis** or the **Warburg effect**. It contrasts with the Pasteur effect, in which oxygen suppresses fermentation in normal cells.

Glycolysis net reaction with lactate fermentation:

$$\text{glucose} \rightarrow 2\,\text{lactate}^- + 2\,\text{H}^+ + 2\,\text{ATP (net)}$$

Complete oxidation of one glucose through glycolysis, the TCA cycle, and OXPHOS yields roughly 30 to 32 ATP, depending on the assumed P/O ratio (ATP synthesized per oxygen atom reduced, commonly about 2.5 for NADH and 1.5 for FADH$_2$). Glycolysis is therefore far less efficient per glucose, but it can produce ATP quickly and supplies carbon intermediates to many biosynthetic branches.

#### Warburg's Original Hypothesis Versus Current Understanding

- Warburg proposed that tumor mitochondria are defective. This is not generally supported: most tumors retain functional mitochondria, and OXPHOS contributes substantially to ATP in many tumors. Mitochondrial function is also required for tumor growth in several models.
- The effect is a shift in balance, a high glycolytic flux alongside continuing oxidative metabolism, rather than a switch from OXPHOS to glycolysis.

#### Proposed Explanations

Most are hypotheses that are not mutually exclusive, and their relative importance varies across tumors.

| Hypothesis | Rationale |
| --- | --- |
| Biosynthetic precursor supply | Glycolytic intermediates feed the PPP (nucleotides, NADPH), serine synthesis (from 3-phosphoglycerate), glycerol-3-phosphate (lipids), and the hexosamine pathway |
| Rapid ATP production | High glycolytic flux can produce ATP at a high rate per unit of enzyme mass [Inference: proteome-allocation arguments suggest this is advantageous under some conditions] |
| $\text{NAD}^+$ regeneration | Lactate dehydrogenase regenerates $\text{NAD}^+$ needed for glycolysis and for aspartate and serine synthesis |
| Microenvironment modification | Lactate and protons acidify the extracellular space, which promotes matrix degradation and can suppress anti-tumor immune cells |
| Signaling and epigenetic effects | Metabolites such as acetyl-CoA and lactate influence histone modification and gene expression |
| Limited oxidative capacity under hypoxia | HIF-1 programs adaptation to low oxygen |

#### Key Enzymes and Transporters

| Protein | Function | Cancer relevance |
| --- | --- | --- |
| GLUT1 (SLC2A1), GLUT3 | Glucose transporters | Upregulated by HIF-1, MYC, and AKT signaling |
| HK2 | Hexokinase 2, traps glucose as glucose-6-phosphate | Binds the mitochondrial outer membrane and is elevated in many tumors |
| PFKFB3 | Makes fructose-2,6-bisphosphate, which activates phosphofructokinase 1 | Strongly promotes glycolytic flux |
| PKM2 | Pyruvate kinase M2 isoform | Regulated activity gates flux into branch pathways |
| LDHA | Converts pyruvate to lactate and regenerates $\text{NAD}^+$ | Elevated serum LDH is a prognostic marker in several cancers |
| PDK1 | Phosphorylates and inhibits pyruvate dehydrogenase | Limits pyruvate entry into mitochondrial acetyl-CoA |
| MCT1, MCT4 | Monocarboxylate transporters | Lactate and proton export (MCT4) or import (MCT1) |
| CA9, NHE1 | Carbonic anhydrase IX, sodium-proton exchanger | Maintain intracellular pH while the extracellular space acidifies |

#### PKM2 Regulation

- The *PKM* gene produces PKM1 (constitutively active) or PKM2 by mutually exclusive alternative splicing of exons 9 and 10. Splicing factors PTBP1 and hnRNPA1/A2, whose expression can be driven by MYC, favor PKM2.
- PKM2 activity is allosterically increased by fructose-1,6-bisphosphate and serine, and decreased by binding of phosphotyrosine peptides from growth factor signaling or by oxidation of cysteine 358.
- Lower PKM2 activity creates a bottleneck that causes upstream intermediates to accumulate and feed the PPP and serine synthesis. Oxidation-induced PKM2 inhibition redirects glucose carbon to produce NADPH during oxidative stress.
- Non-metabolic functions of nuclear PKM2 (protein kinase or transcriptional co-activator activity) have been reported but remain contested [Unverified: broad relevance].

#### Lactate as Product and Fuel

Lactate is not only waste.

- Hypoxic tumor regions can export lactate through MCT4, and better oxygenated tumor cells can import it through MCT1 and oxidize it, a pattern called **metabolic symbiosis**.
- Isotope infusion studies in mice and in patients have shown that circulating lactate is a major carbon source for the TCA cycle in many tissues and in some tumors, including lung tumors.
- Lactate also acts as a signaling molecule and a substrate for histone lactylation.

#### Clinical Application: FDG-PET

[$^{18}$F]-fluorodeoxyglucose positron emission tomography exploits increased glucose uptake. FDG is taken up by GLUT transporters and phosphorylated by hexokinase, then trapped because the product is a poor substrate for further glycolysis.

- Widely used for staging, treatment response assessment, and detection of recurrence in lymphoma, lung cancer, and other tumors.
- Limitations: high physiological uptake in brain, heart, kidney, and bladder; false positives from inflammation or infection; low sensitivity for tumors with low glucose avidity (such as many prostate cancers, which are often imaged with PSMA-targeted tracers instead).

**Key Points**

- The Warburg effect is high glycolytic flux with lactate production in the presence of oxygen, usually alongside functioning mitochondria.
- Glycolysis supplies precursors for biosynthesis, not only ATP.
- PKM2 regulation, HIF-1, MYC, and PI3K–AKT signaling are major control points.
- Lactate can act as a fuel, a signal, and an immunomodulator.

---

### The Pentose Phosphate Pathway and NADPH Production

The **pentose phosphate pathway (PPP)** branches from glucose-6-phosphate and has two arms.

- **Oxidative arm:** glucose-6-phosphate dehydrogenase (G6PD) and 6-phosphogluconate dehydrogenase (PGD) convert glucose-6-phosphate to ribulose-5-phosphate, producing 2 NADPH per glucose-6-phosphate.
- **Non-oxidative arm:** transketolase (TKT) and transaldolase (TALDO) reversibly interconvert sugar phosphates, linking the PPP to glycolytic intermediates (fructose-6-phosphate and glyceraldehyde-3-phosphate). This arm can produce ribose-5-phosphate for nucleotides without making NADPH.

NADPH is required for fatty acid and cholesterol synthesis, glutathione regeneration (glutathione reductase), thioredoxin reduction, NADPH oxidases, and several amino acid biosynthetic steps (such as proline synthesis).

Other NADPH sources in tumors include malic enzyme 1 (ME1), cytosolic IDH1, mitochondrial IDH2, and folate-pathway dehydrogenases (MTHFD1, MTHFD2, ALDH1L2). NRF2 induces G6PD, PGD, and ME1. p53 can inhibit G6PD, so p53 loss may increase PPP flux.

**Key Points**

- Oxidative PPP flux is a major NADPH source, especially under oxidative stress.
- NADPH supply is a limiting resource for tumor cells facing oxidative challenges during metastasis.
- Multiple parallel NADPH sources reduce the effectiveness of targeting a single enzyme.

---

### Mitochondrial Metabolism, TCA Cycle, and OXPHOS

#### Mitochondria as Biosynthetic Hubs

The TCA cycle is a source of precursors as well as an energy pathway:

- Citrate for cytosolic acetyl-CoA (via ATP-citrate lyase, ACLY) and then fatty acids and histone acetylation.
- Oxaloacetate and α-ketoglutarate for aspartate and glutamate, and thereby for other amino acids and nucleotides.
- Succinyl-CoA for heme synthesis.

Because intermediates are drained for biosynthesis, the cycle needs replenishment, called **anaplerosis**, through glutamine (via glutaminase) and pyruvate carboxylase (PC), which converts pyruvate to oxaloacetate.

#### ETC Functions Beyond ATP

In experimental systems, proliferation depends on the electron transport chain mainly because it regenerates electron acceptors ($\text{NAD}^+$ and oxidized ubiquinone), not only because it makes ATP.

- Aspartate synthesis requires $\text{NAD}^+$ regeneration. When the ETC is inhibited, aspartate becomes limiting for nucleotide synthesis, and providing an alternative electron acceptor or aspartate can partly rescue proliferation in culture.
- Dihydroorotate dehydrogenase (DHODH), an enzyme in pyrimidine synthesis, transfers electrons to ubiquinone and therefore requires a functioning ETC.
- ROS generated by the ETC can act as signaling molecules at moderate levels.

#### Mitochondrial DNA and Heterogeneity

Mitochondrial DNA (mtDNA) mutations are frequent in tumors. Some complex I mutations are associated with oncocytic tumors, which accumulate mitochondria. [Inference] The functional importance of most tumor mtDNA mutations is not fully established.

#### OXPHOS Dependence Is Context-Dependent

- Some cancers, such as subsets of acute myeloid leukemia, certain stem-like or drug-tolerant populations, and therapy-resistant melanoma, have been reported to depend on OXPHOS.
- Others rely more on glycolysis.

---

### Oncometabolites

An **oncometabolite** is a metabolite that accumulates abnormally because of a cancer-associated mutation and contributes to tumorigenesis through signaling or epigenetic effects.

| Oncometabolite | Genetic cause | Mechanism | Associated tumors |
| --- | --- | --- | --- |
| D-2-hydroxyglutarate (2-HG, also called R-2-HG) | Neomorphic mutations in *IDH1* (codon R132) or *IDH2* (R140, R172) | Mutant IDH converts α-ketoglutarate to 2-HG, which competitively inhibits α-ketoglutarate-dependent dioxygenases (TET DNA demethylases, JmjC histone demethylases), causing hypermethylation and blocked differentiation | Lower-grade gliomas, a subset of acute myeloid leukemia, intrahepatic cholangiocarcinoma, chondrosarcoma |
| Succinate | Loss-of-function in *SDHA*, *SDHB*, *SDHC*, *SDHD*, or *SDHAF2* (succinate dehydrogenase) | Inhibits α-ketoglutarate-dependent dioxygenases, including prolyl hydroxylases that degrade HIF, producing "pseudohypoxia" and hypermethylation | Hereditary paraganglioma and pheochromocytoma, SDH-deficient gastrointestinal stromal tumors |
| Fumarate | Loss-of-function in *FH* (fumarate hydratase) | Similar dioxygenase inhibition, plus cysteine modification (succination), including of KEAP1, which activates NRF2 | Hereditary leiomyomatosis and renal cell cancer (HLRCC) |
| L-2-hydroxyglutarate | Not mutation-driven in the same way. Produced by promiscuous activity of LDH or MDH under hypoxia or acidic conditions. | Also inhibits dioxygenases | Reported in hypoxic or VHL-deficient settings |

The reaction catalyzed by mutant IDH is:

$$\alpha\text{-ketoglutarate} + \text{NADPH} + \text{H}^+ \rightarrow \text{D-2-hydroxyglutarate} + \text{NADP}^+$$

**Key Points**

- Oncometabolites link mitochondrial and cytosolic metabolism to the epigenome.
- Pseudohypoxia (HIF stabilization in the presence of oxygen) occurs in SDH-, FH-, and VHL-deficient tumors.
- Mutant IDH is a clinically validated metabolic drug target.

---

### Glutamine and Amino Acid Metabolism

#### Glutamine

Glutamine is the most abundant free amino acid in plasma and is heavily consumed by many cultured cancer cells ("glutamine addiction", particularly in MYC-driven models).

- **Uptake:** transporters ASCT2 (SLC1A5), SLC38A1, and SLC38A2.
- **Glutaminolysis:** glutaminase (GLS1, with isoforms KGA and GAC) converts glutamine to glutamate. Glutamate dehydrogenase (GLUD1) or transaminases (GOT2, GPT2, PSAT1) convert glutamate to α-ketoglutarate, which enters the TCA cycle.
- **Fates of glutamine:**
  - Anaplerosis (replenishing TCA intermediates).
  - Nitrogen donor for purine and pyrimidine synthesis, asparagine (via asparagine synthetase), and the hexosamine pathway.
  - Glutathione synthesis (via glutamate).
  - Efflux in exchange for essential amino acids (via LAT1, SLC7A5), which supports mTORC1 activation.
- **Reductive carboxylation:** Under hypoxia, in *VHL*-deficient cells, or with mitochondrial dysfunction, IDH1 (cytosol) and IDH2 (mitochondria) can run in the reverse direction, converting α-ketoglutarate to isocitrate and then citrate. This generates citrate for lipid synthesis without relying on glucose-derived citrate.
- **KRAS-driven pancreatic cancer** has been reported to use a non-canonical pathway in which GOT1 and malic enzyme 1 convert glutamine-derived carbon into pyruvate and NADPH.

In vivo, glutamine dependence varies widely. For example, some lung tumors in mouse models were reported to use glutamine less than the same cells in culture, since nutrient levels in tumors differ from culture media.

#### Serine, Glycine, and One-Carbon Metabolism

- **Serine synthesis** branches from 3-phosphoglycerate through PHGDH, PSAT1, and PSPH. Genomic amplification of *PHGDH* has been reported in subsets of breast cancers and melanomas.
- **Serine hydroxymethyltransferases** (SHMT1 in cytosol, SHMT2 in mitochondria) convert serine to glycine and transfer a one-carbon unit to tetrahydrofolate.
- **Folate cycle enzymes** (MTHFD1, MTHFD2, MTHFD1L, ALDH1L2) generate one-carbon units used for purine synthesis, thymidylate synthesis, and the methionine cycle (S-adenosylmethionine, or SAM, for methylation), and they also produce NADPH or NADH. *MTHFD2* is highly expressed in many tumors and low in most adult normal tissues.
- Dietary serine and glycine restriction slowed the growth of some tumors in mouse models, particularly those unable to make serine [Inference: translation to patients is unproven].

#### Other Amino Acids

| Amino acid | Cancer relevance |
| --- | --- |
| Asparagine | Some leukemic cells have low asparagine synthetase and depend on external asparagine. Asparaginase is a standard therapy in acute lymphoblastic leukemia. |
| Arginine | Tumors with low argininosuccinate synthetase 1 (ASS1), such as subsets of melanoma, hepatocellular carcinoma, and mesothelioma, may be arginine auxotrophs, motivating arginine-depleting therapies |
| Cysteine and cystine | Cystine uptake through xCT (SLC7A11) supports glutathione synthesis and protects against ferroptosis |
| Methionine | Some tumors show methionine dependence. *MTAP* deletion (frequently co-deleted with *CDKN2A*) causes methylthioadenosine accumulation that partially inhibits PRMT5, creating a vulnerability to PRMT5 or MAT2A inhibitors under clinical investigation. |
| Tryptophan | IDO1 and TDO2 convert tryptophan to kynurenine, which activates the aryl hydrocarbon receptor and suppresses T-cell function |
| Branched-chain amino acids | BCAT1/2 and BCKDH regulate catabolism. Roles vary by tumor type and are context-dependent. |
| Proline | Synthesis (P5CS, PYCR1) and degradation contribute to redox and collagen biology in some models |

**Key Points**

- Glutamine supports anaplerosis, nitrogen supply, redox, and signaling, but dependence is context-dependent.
- Serine and one-carbon metabolism connect glycolysis to nucleotide synthesis, methylation, and NADPH.
- Amino acid auxotrophies (asparagine, arginine, methionine) provide therapeutic windows.

---

### Lipid Metabolism

#### De Novo Lipogenesis

Many tumors upregulate fatty acid synthesis even when lipids are available.

1. Citrate is exported from mitochondria and cleaved by **ACLY** to cytosolic acetyl-CoA.
2. **ACC1** (acetyl-CoA carboxylase, *ACACA*) converts acetyl-CoA to malonyl-CoA.
3. **FASN** (fatty acid synthase) builds palmitate (C16:0) using NADPH.
4. Elongases (ELOVL family) and desaturases (SCD1, which makes monounsaturated fatty acids) modify palmitate.

**SREBP-1** and **SREBP-2** (sterol regulatory element-binding proteins) are transcription factors that drive lipid and cholesterol synthesis. They are activated by PI3K–AKT–mTORC1 signaling and regulated by sterol sensing through SCAP and INSIG.

Under hypoxia or lipid-poor conditions, **acetate** (via ACSS2) can supply acetyl-CoA.

#### Lipid Uptake, Storage, and Oxidation

- **Uptake:** CD36 (fatty acid translocase), FABP family proteins, and LDL receptor.
- **Storage:** lipid droplets (triacylglycerols, cholesteryl esters) buffer excess fatty acids, protect against lipotoxicity and endoplasmic reticulum stress, and provide a reserve under nutrient stress.
- **Fatty acid oxidation (FAO):** CPT1A transports fatty acids into mitochondria. FAO supports some cancers, for example certain MYC-driven breast cancers and some metastasis-initiating cells, and also supports regulatory T cells and tumor-associated macrophages.

#### Cholesterol and Other Lipids

- Cholesterol synthesis (HMG-CoA reductase, inhibited by statins; squalene epoxidase) and cholesterol esterification support membrane synthesis and signaling.
- In prostate cancer, androgen synthesis and signaling are intertwined with lipid metabolism, and inhibitors of androgen biosynthesis (such as abiraterone, which inhibits CYP17A1) are established therapies.
- Choline phospholipid metabolism (choline kinase α) produces an altered choline signal detectable by magnetic resonance spectroscopy.
- The ceramide to sphingosine-1-phosphate balance influences apoptosis and survival signaling.

**Key Points**

- Lipid synthesis, uptake, storage, and oxidation are all used by tumors, and the balance depends on context and lipid availability.
- SCD1 and membrane lipid unsaturation influence membrane fluidity and ferroptosis sensitivity.
- Brain tumors and metastases to lipid-poor environments may rely more on de novo synthesis.

---

### Redox Homeostasis and Ferroptosis

#### ROS in Cancer

- Sources: mitochondrial ETC, NADPH oxidases (NOX), peroxisomes.
- Low to moderate ROS act as signals (for example, oxidizing and inactivating phosphatases such as PTEN). High ROS damage lipids, proteins, and DNA.
- Tumors typically raise ROS production and also raise antioxidant capacity.

#### Antioxidant Systems

- **Glutathione (GSH):** synthesized from glutamate, cysteine, and glycine (rate-limiting enzyme GCLC/GCLM).
- **Thioredoxin system:** thioredoxin and thioredoxin reductase, using NADPH.
- **NRF2** (encoded by *NFE2L2*): master regulator of antioxidant genes. Gain-of-function through *KEAP1* loss or *NFE2L2* mutation is frequent in lung and some other cancers and is associated with therapy resistance.

#### Ferroptosis

**Ferroptosis** is an iron-dependent form of regulated cell death caused by accumulation of lipid peroxides in membranes containing polyunsaturated fatty acids.

| Component | Role |
| --- | --- |
| GPX4 | Reduces lipid hydroperoxides using glutathione. Inhibition (for example by RSL3 or ML162, which are tool compounds) induces ferroptosis. |
| xCT (SLC7A11) | Imports cystine to support glutathione synthesis. Inhibited by erastin and sulfasalazine. |
| FSP1 with CoQ10 | GSH-independent parallel defense that regenerates reduced ubiquinol using NAD(P)H |
| ACSL4 and LPCAT3 | Enrich membrane phospholipids with polyunsaturated fatty acids, increasing sensitivity |
| Iron metabolism | Labile iron pool drives Fenton-type lipid peroxidation |
| MUFA incorporation (SCD1) | Protective against ferroptosis |

Drug-tolerant persister cells and cells in a mesenchymal state have been reported to be particularly dependent on GPX4 in some models.

**Key Points**

- Tumor cells balance high ROS output with strong antioxidant defenses, so both elevating ROS and removing defenses can be therapeutic strategies.
- Ferroptosis sensitivity depends on lipid composition, iron, and the GPX4, FSP1, and glutathione systems.

---

### Nutrient Scavenging: Macropinocytosis and Autophagy

- **Macropinocytosis** is non-specific bulk uptake of extracellular fluid and proteins. RAS-transformed cells, notably in pancreatic ductal adenocarcinoma, internalize extracellular proteins such as albumin, which are degraded in lysosomes to amino acids (including glutamine).
- **Autophagy** degrades intracellular components in lysosomes, recycling amino acids, lipids, and nucleotides. Several KRAS-driven tumors, including pancreatic cancer, depend on autophagy in experimental models. Autophagy can also suppress tumor initiation, so its role is stage- and context-dependent.
- Other scavenging routes include engulfment of dead cells and uptake of extracellular vesicles.
- Stromal cooperation: in pancreatic cancer models, cancer-associated fibroblasts (CAFs) have been reported to supply alanine through autophagy to feed tumor-cell TCA metabolism.

---

### Metabolism in the Tumor Microenvironment and Immunity

The TME imposes nutrient limitation, hypoxia, and acidosis (extracellular pH often around 6.5 to 7.0, compared with about 7.4 in normal tissue).

| Feature | Consequences |
| --- | --- |
| Hypoxia | HIF activation, shift toward glycolysis, reductive carboxylation, ROS changes |
| Acidosis and high lactate | Inhibits cytotoxic T-cell and NK cell function, promotes alternatively activated macrophage phenotypes. Regulatory T cells have been reported to tolerate and use lactate. |
| Glucose competition | Tumor cells and effector T cells compete for glucose. Low glucose can impair T-cell signaling, partly through reduced phosphoenolpyruvate. |
| Amino acid depletion or catabolism | Tryptophan degradation by IDO1 produces kynurenine. Arginine depletion by myeloid cells (arginase) impairs T-cell function. |
| Adenosine | CD39 and CD73 convert extracellular ATP to adenosine, which signals through the A2A receptor to suppress immunity |
| Lipids and cholesterol | Tumor-associated lipids affect T-cell exhaustion and macrophage polarization (reported in several models) |
| Stromal metabolism | CAFs and other stromal cells exchange lactate, amino acids, and lipids with tumor cells |

Clinically, IDO1 inhibitor plus anti-PD-1 combinations did not improve outcomes in a phase 3 melanoma trial (epacadostat with pembrolizumab), a reminder that preclinical metabolic immunomodulation does not always translate.

---

### Metabolism and the Epigenome

Metabolites are substrates and cofactors for chromatin- and DNA-modifying enzymes, so metabolic state can change gene expression.

| Metabolite | Epigenetic role |
| --- | --- |
| Acetyl-CoA | Substrate for histone acetyltransferases. Supplied by ACLY (from citrate) and ACSS2 (from acetate). |
| S-adenosylmethionine (SAM) | Methyl donor for DNA and histone methyltransferases. Linked to methionine and one-carbon metabolism. |
| α-Ketoglutarate | Cofactor for TET enzymes and JmjC demethylases |
| 2-HG, succinate, fumarate | Competitive inhibitors of α-ketoglutarate-dependent dioxygenases |
| $\text{NAD}^+$ | Cofactor for sirtuin deacetylases and PARPs |
| UDP-GlcNAc | Substrate for O-GlcNAc modification (via OGT) of proteins, including transcription factors |
| Lactate | Substrate for histone lysine lactylation, reported to alter transcription [Inference: breadth of functional importance in cancer is still being defined] |

---

### Metabolic Heterogeneity, Plasticity, and Metastasis

- **Heterogeneity:** Metabolic phenotypes vary between tumors, between regions of one tumor (hypoxic core versus well-perfused edge), and between cells, so a drug effective in one compartment may spare another.
- **Plasticity:** Cells can switch between glycolytic and oxidative states in response to nutrient availability, drug exposure, and signaling. Resistance to BRAF inhibitors in melanoma has been associated with increased OXPHOS programs in some models.
- **Metastasis and oxidative stress:** Cells traveling through the blood and lymph face oxidative stress. In melanoma models, metastasizing cells that increased NADPH production (for example via the folate pathway) survived better. Lymph, which has different lipid composition from blood, was reported to protect melanoma cells from ferroptosis through oleic acid.
- **Organ-specific adaptation:** Brain metastases have been reported to depend on serine synthesis or fatty acid synthesis because of the nutrient-poor brain environment. Lung metastases in some breast cancer models use pyruvate carboxylase and proline metabolism. CD36-expressing cells have been implicated in metastatic initiation in some models.
- **Dormancy:** Disseminated tumor cells in quiescent states may rely on distinct metabolic programs [Inference: therapeutic exploitation is not established].

---

### Metabolic Features by Tumor Type

| Tumor type | Reported metabolic features |
| --- | --- |
| Clear cell renal cell carcinoma | *VHL* loss, constitutive HIF activation, glycolytic and lipid-rich phenotype, reduced oxidative gene expression in genomic analyses |
| Pancreatic ductal adenocarcinoma | KRAS-driven macropinocytosis and autophagy, stromal nutrient exchange, hexosamine and glucose pathway rewiring, low-nutrient microenvironment |
| Lung adenocarcinoma | Heterogeneous glucose and lactate use, frequent *KEAP1*/*NFE2L2* and *STK11* (LKB1) alterations |
| Glioma | *IDH1/2* mutation and 2-HG in lower-grade tumors, glycolysis in glioblastoma, brain-specific nutrient environment |
| Acute myeloid leukemia | *IDH1/2* mutations in a subset, reported OXPHOS and amino acid metabolism dependence in leukemia stem cells |
| Breast cancer | *PHGDH* amplification in a subset, FAO and MYC-associated metabolism in some triple-negative cancers, subtype-specific lipid metabolism |
| Prostate cancer | Androgen-regulated lipid and citrate metabolism, relatively low FDG avidity in many cases |
| Melanoma | BRAF-associated metabolic rewiring, PHGDH amplification in a subset, ASS1 loss in a subset |

These are generalizations drawn from reported studies and individual tumors vary considerably.

---

### Quantitative Perspectives

#### ATP Production Estimates

Total ATP production rate is the sum of glycolytic and oxidative contributions:

$$J_{ATP,total} = J_{ATP,glyc} + J_{ATP,ox}$$

A simplified estimate from extracellular flux data uses oligomycin-sensitive oxygen consumption (respiration coupled to ATP synthesis) and lactate efflux:

$$J_{ATP,ox} = \left(\text{OCR}_{basal} - \text{OCR}_{oligo}\right) \times 2 \times (P/O)$$



$$J_{ATP,glyc} \approx J_{lactate}\times 1$$

Here the factor of 2 converts oxygen molecules to oxygen atoms, and 1 ATP per lactate reflects the net 2 ATP per glucose converted to 2 lactate. This ignores ATP from glycolytic carbon that is oxidized rather than secreted, ATP from other fuels, and correction for non-lactate acidification (CO$_2$ from the TCA cycle also acidifies the medium), so it is an approximation. Values depend on the assumed P/O ratio and on assay conditions.

#### Glucose-to-Lactate Conversion

If all consumed glucose were converted to lactate, the molar ratio of lactate secreted to glucose consumed would be 2. The fraction of glucose carbon exported as lactate is:

$$f_{lactate} = \frac{J_{lactate}}{2\,J_{glucose}}$$

**Example**

A hypothetical culture consumes 100 nmol glucose per hour per $10^6$ cells and secretes 160 nmol lactate per hour per $10^6$ cells.

$$f_{lactate} = \frac{160}{2 \times 100} = 0.80$$

**Output**

About 80% of consumed glucose carbon appears as secreted lactate. In real experiments, some lactate can come from glutamine, so this ratio is an upper-bound style estimate for the glucose-derived fraction.

#### Flux Balance Analysis

Genome-scale metabolic models use flux balance analysis, assuming steady state:

$$\max_{v}\; c^{T}v \quad \text{subject to} \quad Sv = 0,\; v_{lb} \le v \le v_{ub}$$

where $S$ is the stoichiometric matrix (metabolites by reactions), $v$ is the vector of reaction fluxes, $c$ selects the objective (often a biomass reaction), and $v_{lb}$ and $v_{ub}$ are flux bounds. Human reconstructions such as Recon3D and Human-GEM, together with tools such as COBRApy, are used to predict essential genes and context-specific metabolism. Predictions depend heavily on the objective function and constraints chosen.

---

### Experimental Methods

| Method | What it measures | Notes |
| --- | --- | --- |
| LC-MS, GC-MS, NMR metabolomics | Steady-state metabolite levels | Rapid quenching (for example cold solvent) is essential because metabolites such as ATP and NADH turn over in seconds |
| Stable isotope tracing ($^{13}$C, $^{15}$N, $^{2}$H) | Pathway activity and fuel contribution | Interpreted via mass isotopologue distributions |
| Extracellular flux analysis (Seahorse) | Oxygen consumption rate (OCR), extracellular acidification rate (ECAR) | Mito Stress Test uses oligomycin, FCCP, and rotenone with antimycin A |
| $^{13}$C metabolic flux analysis | Quantitative intracellular fluxes | Requires isotopic steady state or non-stationary modeling |
| Genetically encoded sensors (SoNar, iNap, HyPer, Laconic) | NADH/$\text{NAD}^+$, NADPH, H$_2$O$_2$, lactate in live cells | Calibration and pH sensitivity must be controlled |
| FDG-PET | Tumor glucose uptake | Clinical imaging |
| Hyperpolarized $^{13}$C-pyruvate MRI | Pyruvate-to-lactate conversion in vivo | Investigational, rapid signal decay |
| Magnetic resonance spectroscopy | Choline, lactate, 2-HG | 2-HG detection used in IDH-mutant glioma research |
| NAD(P)H fluorescence lifetime imaging | Metabolic state of cells in tissue | Label-free |
| Mass spectrometry imaging | Spatial metabolite distribution | Reveals regional heterogeneity |
| CRISPR screens | Metabolic gene dependencies | In vitro and in vivo screens may differ |
| Physiological media (for example Plasmax, human plasma-like medium) | Culture closer to plasma nutrient levels | Standard media have supraphysiological glucose and glutamine and lack many plasma metabolites |

#### Isotope Tracing Interpretation

- $[U\text{-}^{13}C_6]$glucose labels glycolytic intermediates, lactate, and TCA intermediates.
- $[1,2\text{-}^{13}C_2]$glucose distinguishes pathways: glycolysis yields lactate M+2, while oxidative PPP loses carbon 1 as CO$_2$, yielding lactate M+1.
- $[U\text{-}^{13}C_5]$glutamine labels α-ketoglutarate as M+5. Oxidative TCA metabolism produces M+4 citrate (through succinate, malate, and oxaloacetate M+4 combining with unlabeled acetyl-CoA), whereas reductive carboxylation produces M+5 citrate.

The fractional enrichment of a metabolite with $n$ carbons and mass isotopologue fractions $M_i$ (where $i$ is the number of labeled carbons) is:

$$FE = \frac{\sum_{i=0}^{n} i\, M_i}{n \sum_{i=0}^{n} M_i}$$

```mermaid
flowchart TD
    A["Culture cells in medium with 13C-labeled nutrient"] --> B["Rapid quenching with cold solvent"]
    B --> C["Metabolite extraction"]
    C --> D["LC-MS or GC-MS measurement"]
    D --> E["Correct for natural isotope abundance"]
    E --> F["Mass isotopologue distributions and fractional enrichment"]
    F --> G["Pathway interpretation or 13C flux modeling"]
```

**Example**

Compute fractional enrichment and oxidative versus reductive labeling from a hypothetical citrate mass isotopologue distribution after $[U\text{-}^{13}C_5]$glutamine labeling, assuming natural abundance has already been corrected:

```python
import numpy as np

# Hypothetical citrate mass isotopologue distribution (M+0 ... M+6)
mid = np.array([0.30, 0.05, 0.15, 0.05, 0.35, 0.10, 0.00])
n_carbons = 6
assert abs(mid.sum() - 1.0) < 1e-9

fractional_enrichment = (np.arange(len(mid)) * mid).sum() / n_carbons
oxidative = mid[4]   # M+4: oxidative TCA cycle turn
reductive = mid[5]   # M+5: reductive carboxylation

print(f"Fractional enrichment: {fractional_enrichment:.2f}")
print(f"M+4 (oxidative): {oxidative:.2f}, M+5 (reductive): {reductive:.2f}")
print(f"M+5 / M+4 ratio: {reductive / oxidative:.2f}")
```

**Output**

```plaintext
Fractional enrichment: 0.40
M+4 (oxidative): 0.35, M+5 (reductive): 0.10
M+5 / M+4 ratio: 0.29
```

Citrate is substantially labeled, with most labeled molecules reflecting oxidative TCA flux and a smaller fraction reflecting reductive carboxylation. In real data, M+2, M+3, and other isotopologues arise from additional turns of the cycle and mixing of carbon sources, so interpretation usually requires modeling.

**Example**

Estimate the ATP production rates of two cell lines from simplified extracellular flux data:

```python
def atp_production(ocr_basal, ocr_oligo, lactate_efflux, p_o=2.5):
    """Estimate ATP production rates (pmol ATP/min) under simplified assumptions."""
    atp_linked_ocr = ocr_basal - ocr_oligo        # oligomycin-sensitive respiration
    j_ox = atp_linked_ocr * 2 * p_o               # 2 O atoms per O2, P/O ratio of 2.5
    j_glyc = lactate_efflux * 1.0                 # 1 net ATP per lactate from glucose
    total = j_ox + j_glyc
    return j_ox, j_glyc, total, j_glyc / total

cells = {
    "Cell line A (oxidative)":    dict(ocr_basal=200, ocr_oligo=60, lactate_efflux=250),
    "Cell line B (Warburg-like)": dict(ocr_basal=150, ocr_oligo=90, lactate_efflux=600),
}

for name, kw in cells.items():
    j_ox, j_glyc, total, frac = atp_production(**kw)
    print(f"{name}: J_ox = {j_ox:.1f}, J_glyc = {j_glyc:.1f}, "
          f"total = {total:.1f}, glycolytic fraction = {frac:.1%}")
```

**Output**

```plaintext
Cell line A (oxidative): J_ox = 700.0, J_glyc = 250.0, total = 950.0, glycolytic fraction = 26.3%
Cell line B (Warburg-like): J_ox = 300.0, J_glyc = 600.0, total = 900.0, glycolytic fraction = 66.7%
```

Both synthetic cell lines have similar total ATP production, but the glycolytic share differs sharply. This illustrates why measuring flux, rather than gene expression or a single metabolite, is needed to classify a metabolic phenotype. Results from real instruments depend on buffering capacity, cell number normalization, and corrections not included here.

---

### Therapeutic Targeting of Cancer Metabolism

Status reflects information available up to mid-2026. Approved indications, labels, and trial status change, so verify current sources before relying on them.

| Strategy | Examples | Status and notes |
| --- | --- | --- |
| Antimetabolites | Methotrexate (DHFR), pemetrexed (thymidylate synthase and other folate enzymes), 5-fluorouracil (thymidylate synthase), gemcitabine, 6-mercaptopurine | Long-established chemotherapies that target nucleotide metabolism |
| Amino acid depletion | L-asparaginase | Standard in acute lymphoblastic leukemia. Toxicities include hypersensitivity, pancreatitis, and thrombosis. |
| Arginine depletion | Pegylated arginine deiminase (ADI-PEG 20) | In clinical development for ASS1-deficient tumors, including mesothelioma |
| Mutant IDH inhibitors | Ivosidenib, olutasidenib (IDH1), enasidenib (IDH2), vorasidenib (IDH1/2, brain-penetrant) | Approved for specific indications including IDH-mutant leukemia, cholangiocarcinoma, and glioma. Check current labels. |
| Glutaminase inhibition | Telaglenastat (CB-839) | Clinical trials; not an established standard therapy |
| ETC complex I inhibition | Metformin (weak, with ongoing and mixed clinical investigation), IACS-010759 | The experimental complex I inhibitor IACS-010759 had dose-limiting toxicities in early trials, including neurotoxicity and lactic acidosis |
| TCA cycle enzyme targeting | Devimistat (CPI-613) | A phase 3 trial in pancreatic cancer did not meet its primary endpoint |
| Glycolysis inhibition | 2-Deoxyglucose, dichloroacetate (PDK inhibitor) | Limited clinical success so far, partly because normal tissues also depend on glycolysis |
| DHODH inhibition | Brequinar and others | Investigated, for example, for inducing differentiation in myeloid leukemia |
| PHGDH and serine pathway inhibition | Preclinical compounds | Preclinical stage |
| Fatty acid synthesis inhibition | FASN inhibitors (such as denifanstat, TVB-2640) | Early clinical development |
| Cholesterol-lowering | Statins | Observational and mixed trial evidence; not an established anticancer treatment |
| Ferroptosis induction | Tool compounds (erastin, RSL3) | Preclinical. Poor drug-like properties of many GPX4 inhibitors have limited translation. |
| MTAP-deleted tumor targeting | PRMT5 and MAT2A inhibitors | Clinical trials ongoing |
| Dietary strategies | Calorie restriction, fasting-mimicking diets, ketogenic diets, serine and glycine restriction | Mostly preclinical or small trials [Unverified: clinical benefit] |
| Managing systemic metabolism | PI3K inhibitors cause hyperglycemia, which raises insulin, and insulin can reactivate PI3K signaling in tumors. Strategies such as ketogenic diets or SGLT2 inhibitors are under investigation to blunt this feedback. | Preclinical and early clinical work |

**Challenges**

- **Therapeutic window:** Normal proliferating cells and immune cells share many metabolic pathways with tumors.
- **Redundancy and plasticity:** Compensatory pathways (alternative NADPH sources, nutrient scavenging) blunt single-agent effects.
- **Microenvironment:** Nutrient availability in vivo differs from culture, so in vitro dependencies may not translate.
- **Immune effects:** Inhibiting tumor glycolysis or glutamine metabolism may also impair T-cell function.
- **Biomarker selection:** Success so far is greatest where a defined genetic lesion creates a dependency (IDH mutation, *MTAP* deletion, ASS1 loss, asparagine auxotrophy).

---

### Common Misconceptions

- **"Cancer cells have broken mitochondria."** Most tumors have functional mitochondria, and many depend on them for aspartate synthesis, NADPH production, and biosynthesis.
- **"Cancer cells only use glucose."** They also use glutamine, lactate, acetate, amino acids, lipids, and proteins taken up from the extracellular space.
- **"Aerobic glycolysis means ATP comes only from glycolysis."** Many glycolytic tumors still obtain a large fraction of ATP from OXPHOS.
- **"Sugar intake directly feeds tumors, so avoiding sugar cures cancer."** Whole-body glucose homeostasis tightly regulates blood glucose, and no clinical evidence shows that restricting dietary sugar alone treats established cancers.
- **"A dependency seen in culture exists in patients."** Culture media have nutrient concentrations that differ from tumors, and in vivo dependencies often differ.
- **"Oncometabolites are just waste products."** They actively reprogram the epigenome and signaling.

---

### Conclusion

**Conclusion**

Cancer metabolism is the coordinated reprogramming of nutrient uptake, energy production, biosynthesis, and redox control that allows tumor cells to grow, survive stress, and spread. The Warburg effect is one prominent feature of a broader network that includes the pentose phosphate pathway, glutamine and serine metabolism, mitochondrial function, lipid synthesis and uptake, scavenging pathways, and antioxidant systems. Oncogenes and tumor suppressors set these programs, while the microenvironment and the tissue of origin shape them. Metabolites such as acetyl-CoA, α-ketoglutarate, and oncometabolites in turn feed back on the epigenome and on immune function. Therapeutically, antimetabolites, asparaginase, and mutant IDH inhibitors show that metabolic vulnerabilities can be exploited, but a narrow therapeutic window, metabolic plasticity, and differences between culture and in vivo conditions remain central challenges.

---

**Related Topics**

- Hypoxia and HIF signaling
- mTOR and AMPK nutrient-sensing pathways
- Oncometabolites and epigenetic reprogramming
- Tumor microenvironment and immunometabolism
- Ferroptosis and lipid peroxidation
- One-carbon metabolism and antifolate therapy
- Isotope tracing and metabolic flux analysis
- Metabolic imaging (FDG-PET, hyperpolarized MRI)
- Autophagy and macropinocytosis in cancer
- Metabolic adaptation in metastasis and dormancy
- Genome-scale metabolic modeling
- Diet, obesity, and cancer risk
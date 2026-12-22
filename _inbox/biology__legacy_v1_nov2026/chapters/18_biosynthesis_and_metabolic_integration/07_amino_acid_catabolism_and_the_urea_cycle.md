## Amino Acid Catabolism and the Urea Cycle


### Overview

Amino acid catabolism is the set of pathways that remove nitrogen from surplus or damaged amino acids and convert their carbon skeletons into intermediates that can be oxidized, converted to glucose, or converted to fatty acids and ketone bodies. Animals have no dedicated storage form of amino acids, so any amino acids not needed for protein synthesis or for specialized products (neurotransmitters, nucleotides, heme, creatine, glutathione) are degraded. Amino acids typically supply about 10–15% of energy in a mixed diet, and a larger share during fasting, prolonged exercise, and uncontrolled diabetes.

Catabolism splits each amino acid into two parts that follow separate routes:

- **The α-amino nitrogen** is collected as glutamate and ammonium (NH₄⁺), shuttled to the liver as glutamine or alanine, and converted into **urea**, a neutral, highly soluble, nontoxic molecule excreted by the kidney.
- **The carbon skeleton** (an α-keto acid or related acyl-CoA) enters central metabolism at one of seven points: pyruvate, α-ketoglutarate, succinyl-CoA, fumarate, oxaloacetate, acetyl-CoA, or acetoacetyl-CoA/acetoacetate.

The **urea cycle** (ornithine cycle) was described by Hans Krebs and Kurt Henseleit in 1932 and is historically the first metabolic cycle to be elucidated. It occurs mainly in periportal hepatocytes and spans the mitochondrial matrix and the cytosol.

**Key Points**

- Most amino acids lose their α-amino group by **transamination** to α-ketoglutarate, forming glutamate. Pyridoxal 5'-phosphate (PLP, the active form of vitamin B₆) is the coenzyme.
- **Glutamate dehydrogenase** releases the nitrogen as free NH₄⁺ in a reversible reaction. The combination of transamination and glutamate dehydrogenase is called **transdeamination**.
- Ammonia is toxic, particularly to the central nervous system, so it is transported in nontoxic forms: **glutamine** (from all tissues) and **alanine** (from muscle and gut).
- Urea cycle reactions: CPS1 and OTC in the matrix; ASS1, ASL, and ARG1 in the cytosol. **CPS1** is the committed step and requires the allosteric activator **N-acetylglutamate (NAG)**.
- One urea contains two nitrogen atoms: one from NH₄⁺ and one from **aspartate**. The net cost is 3 ATP converted to 2 ADP + AMP (four high-energy phosphate bonds).
- The urea cycle is coupled to the TCA cycle through **fumarate** (the "Krebs bicycle").
- Carbon skeletons are classified as **glucogenic**, **ketogenic**, or both, according to their entry point.
- Inherited defects at nearly every step cause characteristic diseases: hyperammonemia in urea cycle disorders, and organic acidemias or aminoacidopathies such as phenylketonuria, maple syrup urine disease, and homocystinuria.

### Nitrogen and Carbon Flow Overview

```mermaid
flowchart TD
    PROT["Dietary and tissue protein"] -->|"Proteases, proteasome, autophagy"| AA["Free amino acid pool"]
    AA -->|"Aminotransferases (PLP) with alpha-ketoglutarate"| GLU["Glutamate"]
    AA --> KETO["alpha-Keto acids (carbon skeletons)"]
    GLU -->|"Glutamate dehydrogenase"| NH4["NH4+"]
    GLU -->|"Glutamine synthetase (with free NH4+)"| GLN["Glutamine"]
    GLN -->|"Glutaminase in liver and kidney"| NH4
    GLU -->|"AST with oxaloacetate"| ASP["Aspartate"]
    NH4 --> UC["Urea cycle in liver"]
    ASP --> UC
    UC --> UREA["Urea to blood, kidney, urine"]
    KETO --> FATE["Pyruvate, TCA cycle intermediates, acetyl-CoA, acetoacetate"]
    FATE --> OUT["Oxidation, glucose, fatty acids, ketone bodies"]
```

### Supply of Amino Acids

#### Digestion and Absorption

1. **Stomach:** Gastric acid denatures proteins, and pepsin (from pepsinogen) cleaves them into large peptides.
2. **Small intestine lumen:** Enteropeptidase activates pancreatic trypsinogen to **trypsin**, which activates chymotrypsinogen, proelastase, and procarboxypeptidases. The resulting endopeptidases and carboxypeptidases produce oligopeptides and free amino acids.
3. **Brush border:** Aminopeptidases and dipeptidases further hydrolyze peptides.
4. **Uptake:** Enterocytes take up amino acids through Na⁺-coupled transporters and di/tripeptides through the H⁺-coupled transporter **PEPT1 (SLC15A1)**. Amino acids leave through basolateral transporters into the portal vein.

Enterocytes oxidize a substantial fraction of dietary glutamine, glutamate, and aspartate on first pass, so the portal blood amino acid profile differs from the diet. Defects in epithelial transporters, such as **Hartnup disease** (*SLC6A19*, neutral amino acids, including tryptophan), cause pellagra-like symptoms.

#### Intracellular Protein Degradation

| System | Substrates | Features |
| --- | --- | --- |
| **Ubiquitin–proteasome** | Short-lived, misfolded, and regulatory proteins | ATP-dependent; ubiquitin ligases tag substrates; muscle ligases MuRF1 and atrogin-1 (MAFbx) increase in catabolic states |
| **Autophagy–lysosome** | Long-lived proteins, organelles, bulk cytoplasm | Induced by starvation through mTORC1 inhibition and AMPK activation |
| **Calpains and caspases** | Specific regulatory cleavage | Limited proteolysis rather than complete degradation |

Whole-body protein turnover is several-fold larger than daily dietary intake (on the order of a few hundred grams per day in an adult; estimates vary), and the free amino acid pool is small relative to protein-bound amino acids. Plasma **glutamine** is the most abundant free amino acid (roughly 0.5–0.8 mmol/L), followed by alanine and glycine, though values vary with the assay and the physiological state.

### Removal of the α-Amino Group

#### Transamination

**Aminotransferases (transaminases)** transfer the α-amino group from an amino acid to an α-keto acid, usually α-ketoglutarate, giving a new α-keto acid and glutamate:

$$\text{Amino acid} + \alpha\text{-Ketoglutarate} \rightleftharpoons \alpha\text{-Keto acid} + \text{Glutamate}$$

**Mechanism (ping-pong bi-bi, PLP-dependent):**

1. PLP is bound to an active-site lysine as an internal aldimine (Schiff base).
2. The incoming amino acid displaces the lysine to form an external aldimine.
3. Proton abstraction from the α-carbon gives a resonance-stabilized quinonoid intermediate (PLP acts as an electron sink), which is reprotonated at the aldehyde carbon to form a ketimine.
4. Hydrolysis releases the α-keto acid and leaves the coenzyme as **pyridoxamine 5'-phosphate (PMP)**.
5. In the second half-reaction, PMP transfers the amino group to α-ketoglutarate (reverse of steps 4 to 1), regenerating PLP and releasing glutamate.

The reactions are freely reversible (equilibrium constant near 1), so the direction depends on substrate and product concentrations. Transaminases therefore serve both catabolism and the biosynthesis of nonessential amino acids.

| Enzyme | Reaction | Notes |
| --- | --- | --- |
| **ALT (GPT; GPT1 cytosolic, GPT2 mitochondrial)** | Alanine + α-KG ⇌ pyruvate + glutamate | Serum ALT is a relatively liver-specific marker of hepatocellular injury |
| **AST (GOT; GOT1 cytosolic, GOT2 mitochondrial)** | Aspartate + α-KG ⇌ oxaloacetate + glutamate | Also in heart and skeletal muscle; supplies aspartate for the urea cycle |
| **BCAT (BCAT1 cytosolic, BCAT2 mitochondrial)** | Leu, Ile, Val + α-KG ⇌ branched-chain α-keto acids + glutamate | BCAT2 is abundant in muscle and low in liver |
| **TAT (tyrosine aminotransferase)** | Tyrosine + α-KG ⇌ 4-hydroxyphenylpyruvate + glutamate | Hepatic; glucocorticoid-inducible |
| **OAT (ornithine δ-aminotransferase)** | Ornithine + α-KG ⇌ glutamate-γ-semialdehyde + glutamate | Transfers the δ-amino group, not the α-amino group |

Lysine and threonine do not undergo net α-transamination as their initial catabolic step (lysine uses the saccharopine pathway, and threonine uses dehydratase-type or other routes), and proline and hydroxyproline are degraded by oxidative routes.

**Clinical Correlation.** Because transaminases are intracellular enzymes, damage to hepatocytes, cardiomyocytes, or myocytes releases them into plasma. The AST/ALT ratio and the absolute levels help differentiate liver disease patterns. Reference ranges vary by laboratory.

#### Oxidative Deamination by Glutamate Dehydrogenase

**Glutamate dehydrogenase (GDH; *GLUD1*)** is a mitochondrial matrix enzyme (a hexamer) that releases ammonium from glutamate:

$$\text{Glutamate} + \text{NAD(P)}^+ + \text{H}_2\text{O} \rightleftharpoons \alpha\text{-Ketoglutarate} + \text{NH}_4^+ + \text{NAD(P)H} + \text{H}^+$$

- It uses either NAD⁺ or NADP⁺ and is unusual in this dual specificity.
- The equilibrium favors glutamate formation, but under physiological conditions rapid removal of NH₄⁺ by CPS1 and of α-KG by the TCA cycle pulls the reaction toward deamination in liver.
- **Allosteric control:** ADP and leucine activate GDH, while GTP and ATP inhibit it. High energy charge therefore slows amino acid carbon oxidation, and low energy charge accelerates it.
- Gain-of-function mutations in *GLUD1* that remove GTP inhibition cause **hyperinsulinism–hyperammonemia syndrome**, because leucine-driven glutamate oxidation then stimulates β-cell insulin secretion and lowers N-acetylglutamate availability.
- A primate-specific isoform, GLUD2, is expressed in neural tissue and testis and is less sensitive to GTP.

**Transdeamination** combines these steps: an aminotransferase moves the α-amino group to α-ketoglutarate to make glutamate, and GDH then releases NH₄⁺ in the mitochondrion, where CPS1 consumes it.

#### Other Routes of Nitrogen Removal

| Route | Enzyme(s) | Substrates and notes |
| --- | --- | --- |
| Non-oxidative deamination | Serine dehydratase (SDS), threonine dehydratase activity | Serine → pyruvate + NH₄⁺; threonine → α-ketobutyrate + NH₄⁺ (PLP-dependent) |
| Lyase deamination | Histidine ammonia-lyase (histidase) | Histidine → urocanate + NH₄⁺ |
| Amide hydrolysis | Glutaminase, asparaginase | Glutamine → glutamate + NH₄⁺; asparagine → aspartate + NH₄⁺ |
| Oxidase deamination | L-amino acid oxidase, D-amino acid oxidase (peroxisomal, FAD) | Minor for L-amino acids; D-amino acid oxidase handles D-serine and dietary D-amino acids and generates H₂O₂ |
| Glycine cleavage system | GLDC, AMT, GCSH, DLD | Glycine → CO₂ + NH₄⁺ + 5,10-methylene-tetrahydrofolate |
| Purine nucleotide cycle | Adenylosuccinate synthetase, adenylosuccinate lyase, AMP deaminase | Active in skeletal muscle and brain (described below) |

**Purine nucleotide cycle.** Aspartate condenses with IMP (GTP-dependent) to form adenylosuccinate. Adenylosuccinate lyase cleaves it to AMP and **fumarate**, and AMP deaminase converts AMP back to IMP while releasing NH₄⁺. The net effect is conversion of aspartate to fumarate and NH₄⁺, which feeds fumarate into the TCA cycle and releases ammonia in exercising muscle. Myoadenylate deaminase deficiency can cause exercise intolerance.

### Ammonia: Sources, Toxicity, and Transport

#### Sources

- Amino acid deamination in all tissues (especially liver, muscle, kidney, and gut).
- Gut bacterial urease acting on urea, and bacterial amino acid fermentation (a major source of portal ammonia).
- Enterocyte glutaminase activity.
- Purine nucleotide cycle (muscle) and nucleotide catabolism.
- Renal glutaminase, in particular during acidosis.

#### Chemistry and Toxicity

Ammonia exists in equilibrium with ammonium, with a p*K*ₐ of about 9.25:

$$\text{NH}_4^+ \rightleftharpoons \text{NH}_3 + \text{H}^+$$

The un-ionized fraction at a given pH follows the Henderson–Hasselbalch relationship:

$$f_{\text{NH}_3} = \frac{1}{1 + 10^{pK_a - pH}}$$

At pH 7.4 only about 1.4% of total ammonia is NH₃, but NH₃ diffuses freely across membranes, including the blood–brain barrier, and NH₄⁺ can substitute for K⁺ on some transporters. Alkalosis raises the NH₃ fraction and can therefore worsen neurotoxicity.

Mechanisms of hyperammonemic neurotoxicity are multifactorial and incompletely resolved, but proposed contributors include:

- Astrocytic **glutamine accumulation**, since brain detoxifies ammonia mainly through glutamine synthetase, producing osmotic swelling and cerebral edema.
- Mitochondrial dysfunction in astrocytes, including α-ketoglutarate depletion and impaired energy metabolism.
- Altered glutamatergic and GABAergic neurotransmission, including NMDA receptor over-activation and impaired glutamate uptake.
- Oxidative and nitrosative stress.

Acute severe hyperammonemia presents with vomiting, lethargy, ataxia, seizures, and coma. Laboratory ranges for plasma ammonia vary by assay and age, and sampling technique (prompt cooling and analysis, avoiding hemolysis) strongly affects results.

#### Nontoxic Nitrogen Carriers

| Carrier | Produced by | Delivered to | Notes |
| --- | --- | --- | --- |
| **Glutamine** | Glutamine synthetase (muscle, brain astrocytes, liver, lung, adipose tissue) | Liver (GLS2, urea cycle), kidney (GLS1, urinary NH₄⁺), gut, immune cells | Most abundant free amino acid in plasma; carries two nitrogens |
| **Alanine** | ALT from pyruvate and glutamate (muscle, gut) | Liver | Basis of the glucose–alanine cycle |
| **Free NH₄⁺** | Gut, kidney | Liver (portal vein) | Portal ammonia is almost completely cleared by a healthy liver |
| **Urea** | Liver | Kidney (excretion); gut (bacterial urease salvage) | Final nitrogen disposal product |

**Glutamine synthetase** (cytosolic) catalyzes:

$$\text{Glutamate} + \text{NH}_4^+ + \text{ATP} \rightarrow \text{Glutamine} + \text{ADP} + \text{P}_i$$

**Glutaminase** (mitochondrial; GLS1 "kidney type", GLS2 "liver type") reverses the nitrogen release:

$$\text{Glutamine} + \text{H}_2\text{O} \rightarrow \text{Glutamate} + \text{NH}_4^+$$

**Hepatic zonation.** Periportal hepatocytes express the urea cycle enzymes and GLS2, and they handle the bulk of ammonia as urea. Perivenous hepatocytes express glutamine synthetase and act as a "scavenger" population that converts residual ammonia (that escaped periportal ureagenesis) to glutamine, preventing ammonia from leaving the liver.

**Brain.** In the glutamate–glutamine cycle, astrocytes take up synaptic glutamate, convert it to glutamine, and release it. Neurons take up glutamine and regenerate glutamate with phosphate-activated glutaminase. This cycle is also the brain's main route for ammonia detoxification.

**Glucose–alanine cycle.** In muscle, pyruvate accepts an amino group from glutamate (ALT) to form alanine, which travels to the liver. There ALT regenerates pyruvate (for gluconeogenesis, the synthesis of glucose from non-carbohydrate precursors) and glutamate (whose nitrogen goes to urea). Glucose returns to muscle. This cycle transports nitrogen from muscle to liver and shifts part of the ATP cost of glucose synthesis to the liver.

### The Urea Cycle

#### Compartmentation and Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 580" width="800" height="580" role="img">
<title>Urea cycle compartmentation (svg_diagram)</title>
<rect x="0" y="0" width="800" height="580" fill="#ffffff" stroke="#b0bec5" />
<text x="400" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Urea Cycle Compartmentation (svg_diagram)</text>
<rect x="20" y="55" width="280" height="430" rx="10" fill="#f3f8ff" stroke="#1565c0" stroke-width="2" stroke-dasharray="6,4" />
<text x="34" y="76" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1565c0">Mitochondrial matrix</text>
<rect x="310" y="55" width="470" height="430" rx="10" fill="#fffaf2" stroke="#ef6c00" stroke-width="2" stroke-dasharray="6,4" />
<text x="324" y="76" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ef6c00">Cytosol</text>
<rect x="36" y="95" width="150" height="38" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="111" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">NH₄⁺ + HCO₃⁻ + 2 ATP</text>
<line x1="111" y1="137" x2="111" y2="177" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="196" y="152" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">CPS1</text>
<text x="196" y="166" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">(NAG-activated)</text>
<rect x="36" y="181" width="150" height="38" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="111" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Carbamoyl phosphate</text>
<rect x="200" y="234" width="90" height="38" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="245" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ornithine</text>
<line x1="198" y1="253" x2="115" y2="253" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<line x1="111" y1="223" x2="111" y2="379" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="119" y="300" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">OTC</text>
<text x="119" y="314" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">(Pᵢ released)</text>
<rect x="36" y="383" width="150" height="38" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="111" y="407" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Citrulline</text>
<line x1="190" y1="402" x2="326" y2="402" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="258" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">citrulline out</text>
<line x1="326" y1="253" x2="294" y2="253" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="310" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ORNT1</text>
<rect x="330" y="231" width="130" height="44" rx="8" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" />
<text x="395" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Ornithine</text>
<rect x="620" y="231" width="150" height="44" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="695" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Arginine</text>
<rect x="620" y="105" width="150" height="38" rx="8" fill="#ede7f6" stroke="#4527a0" stroke-width="2" />
<text x="695" y="129" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Urea (2 N atoms)</text>
<line x1="695" y1="227" x2="695" y2="147" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="705" y="186" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">to blood</text>
<text x="705" y="200" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">then kidney</text>
<line x1="616" y1="253" x2="464" y2="253" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="540" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ARG1 (arginase)</text>
<text x="540" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">+ H₂O releases urea</text>
<rect x="330" y="380" width="130" height="44" rx="8" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" />
<text x="395" y="407" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Citrulline</text>
<rect x="620" y="380" width="150" height="44" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="695" y="407" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Argininosuccinate</text>
<line x1="464" y1="402" x2="616" y2="402" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="540" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ASS1</text>
<text x="540" y="386" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">ATP → AMP + PPᵢ</text>
<rect x="490" y="440" width="100" height="32" rx="8" fill="#fff8e1" stroke="#ef6c00" stroke-width="2" />
<text x="540" y="461" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Aspartate</text>
<line x1="540" y1="436" x2="540" y2="406" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<line x1="695" y1="376" x2="695" y2="279" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<text x="705" y="330" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">ASL</text>
<rect x="455" y="301" width="145" height="48" rx="8" fill="#f1f8e9" stroke="#558b2f" stroke-width="2" />
<text x="527" y="321" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Fumarate</text>
<text x="527" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">→ malate → OAA</text>
<line x1="695" y1="325" x2="604" y2="325" stroke="#37474f" stroke-width="2" marker-end="url(#arrurea)" />
<rect x="20" y="498" width="760" height="64" rx="6" fill="#f5f5f5" stroke="#b0bec5" />
<text x="400" y="520" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Net: NH₃ + CO₂ + Aspartate + 3 ATP + 3 H₂O → Urea + Fumarate + 2 ADP + AMP + 4 Pᵢ</text>
<text x="400" y="538" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">CPS1 and OTC act in the matrix; ASS1, ASL, and ARG1 act in the cytosol.</text>
<text x="400" y="554" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Aspartate reaches the cytosol through citrin (SLC25A13); ornithine and citrulline cross via ORNT1 (SLC25A15).</text>
</svg>

#### Reactions

| Step | Enzyme (gene) | Location | Reaction |
| --- | --- | --- | --- |
| 1 | **Carbamoyl phosphate synthetase I** (*CPS1*) | Matrix | NH₄⁺ + HCO₃⁻ + 2 ATP → carbamoyl phosphate + 2 ADP + Pᵢ |
| 2 | **Ornithine transcarbamylase** (*OTC*) | Matrix | Carbamoyl phosphate + ornithine → citrulline + Pᵢ |
| 3 | **Argininosuccinate synthetase** (*ASS1*) | Cytosol | Citrulline + aspartate + ATP → argininosuccinate + AMP + PPᵢ |
| 4 | **Argininosuccinate lyase** (*ASL*) | Cytosol | Argininosuccinate → arginine + fumarate |
| 5 | **Arginase 1** (*ARG1*) | Cytosol | Arginine + H₂O → ornithine + urea |
| Accessory | **N-Acetylglutamate synthase** (*NAGS*) | Matrix | Acetyl-CoA + glutamate → N-acetylglutamate (NAG) + CoA |

**CPS1 mechanism.** CPS1 builds carbamoyl phosphate in three steps within one enzyme: ATP-dependent phosphorylation of bicarbonate to carboxyphosphate, attack by NH₃ to form carbamate (releasing Pᵢ), and a second ATP-dependent phosphorylation of carbamate to carbamoyl phosphate. The two ATP molecules are the main energetic investment. A distinct cytosolic enzyme, **CPS2** (part of the multifunctional CAD protein), uses glutamine as the nitrogen donor for pyrimidine synthesis and does not require NAG.

**ASS1 mechanism.** The ureido oxygen of citrulline is activated by ATP to form citrullyl-AMP (with release of PPᵢ), and aspartate's amino group then displaces AMP to give argininosuccinate. Pyrophosphatase hydrolyzes PPᵢ to 2 Pᵢ, so this step consumes two high-energy phosphate bonds (ATP → AMP).

**OTC and the matrix/cytosol split.** Ornithine and citrulline cross the inner mitochondrial membrane through the **ornithine–citrulline antiporter ORNT1 (SLC25A15)**, which exchanges cytosolic ornithine for matrix citrulline. Aspartate formed in the matrix (by GOT2) leaves through **citrin (SLC25A13)**, the liver aspartate–glutamate carrier, in exchange for glutamate plus a proton.

#### Source of the Two Nitrogen Atoms

- The first nitrogen enters as **NH₄⁺** (from GDH, glutaminase, or portal ammonia) at CPS1.
- The second nitrogen enters as **aspartate** at ASS1. Aspartate's amino group comes from glutamate by AST: glutamate + oxaloacetate → α-ketoglutarate + aspartate.

Both nitrogen atoms therefore originate from amino acid α-amino groups. The carbon of urea comes from bicarbonate (CO₂).

#### Stoichiometry and Energetics

$$\text{NH}_3 + \text{CO}_2 + \text{Aspartate} + 3\,\text{ATP} + 3\,\text{H}_2\text{O} \rightarrow \text{Urea} + \text{Fumarate} + 2\,\text{ADP} + \text{AMP} + 4\,\text{P}_i$$

- Three ATP are hydrolyzed, but because one ATP goes to AMP + PPᵢ (and PPᵢ is hydrolyzed), the cost is **four high-energy phosphate bonds** per urea.
- **Offset:** Fumarate is hydrated to malate by fumarase, and malate is oxidized by malate dehydrogenase to oxaloacetate, producing NADH. That NADH can yield roughly 2.5 ATP in the respiratory chain, partially offsetting the cost. Oxaloacetate is transaminated back to aspartate (or used in gluconeogenesis). Exact ATP accounting depends on shuttle usage, P/O ratios, and which NADH pools are counted, so net values are approximate conventions.
- The overall cost is a small fraction of the energy released by oxidizing the amino acid carbon skeletons, so ureagenesis is a modest energy burden relative to amino acid oxidation.

#### The Krebs Bicycle (Aspartate–Argininosuccinate Shunt)

Fumarate released by ASL can be metabolized in the cytosol by a fumarase isoform to malate and then to oxaloacetate (MDH1). Oxaloacetate is transaminated to aspartate by GOT1 with glutamate, thereby regenerating the aspartate consumed by ASS1, or it is used for gluconeogenesis through PEPCK. In mitochondria, the same intermediates are part of the **TCA cycle** (the mitochondrial cycle that oxidizes acetyl-CoA to CO₂ and generates reducing equivalents). The urea cycle and TCA cycle are linked in this way, and the malate–aspartate shuttle also exports reducing equivalents.

#### Other Fates of Arginine

Arginine is a branch point beyond urea formation:

- **Nitric oxide synthase** converts arginine to NO and citrulline (the citrulline–NO cycle can regenerate arginine through ASS1 and ASL).
- **Arginine:glycine amidinotransferase** begins creatine synthesis.
- **Ornithine decarboxylase** makes putrescine, the first step of polyamine synthesis.

#### Intestinal–Renal Axis

The gut converts glutamine and proline-derived carbon to **citrulline** (enterocytes express OTC but little ASS1). Citrulline escapes hepatic uptake, and the proximal tubule of the kidney converts it to arginine through ASS1 and ASL. Plasma arginine is therefore substantially of renal origin, and plasma citrulline is used as a marker of functional enterocyte mass.

### Regulation of the Urea Cycle

| Level | Mechanism |
| --- | --- |
| **Allosteric (acute)** | **N-acetylglutamate (NAG)** is an obligatory activator of CPS1. NAG synthesis by NAGS is stimulated by **arginine** and depends on glutamate and acetyl-CoA availability. High amino acid influx raises glutamate and arginine and therefore NAG, linking ureagenesis to protein load. |
| **Substrate supply** | Ammonia, bicarbonate, ornithine, aspartate, and ATP availability all affect flux. Ornithine can be limiting, and ORNT1 transport capacity is critical. |
| **Transcriptional (long-term)** | High-protein diets and starvation increase hepatic urea cycle enzyme content; low-protein diets reduce it. Glucagon (cAMP), glucocorticoids, and thyroid hormone upregulate gene expression, while insulin opposes this. |
| **Post-translational** | Lysine acylation of CPS1 (acetylation, succinylation) can be reversed by mitochondrial sirtuins, notably SIRT5, which enhances CPS1 activity under fasting conditions. |
| **Zonation** | Periportal expression of the cycle ensures that ammonia arriving from the portal vein is cleared first; perivenous glutamine synthetase scavenges leftover ammonia. |

**Drug and metabolic interference.** Valproate can reduce NAG formation and impair CPS1 activity, and it can cause hyperammonemia in susceptible patients. Accumulated propionyl-CoA and other short-chain acyl-CoAs (as in organic acidemias) compete with acetyl-CoA and inhibit NAGS, producing secondary hyperammonemia.

### Catabolism of Carbon Skeletons

#### Classification

Amino acids are traditionally classified by the products of their carbon skeleton catabolism:

| Amino acid | Nutritional class | Entry point(s) | Fate |
| --- | --- | --- | --- |
| Alanine | Nonessential | Pyruvate | Glucogenic |
| Arginine | Conditionally essential | α-Ketoglutarate (via ornithine, glutamate) | Glucogenic |
| Asparagine | Nonessential | Oxaloacetate | Glucogenic |
| Aspartate | Nonessential | Oxaloacetate; fumarate (via urea cycle or purine nucleotide cycle) | Glucogenic |
| Cysteine | Conditionally essential | Pyruvate | Glucogenic |
| Glutamate | Nonessential | α-Ketoglutarate | Glucogenic |
| Glutamine | Conditionally essential | α-Ketoglutarate | Glucogenic |
| Glycine | Conditionally essential | Pyruvate (via serine); CO₂ + one-carbon units (glycine cleavage) | Glucogenic |
| Histidine | Essential | α-Ketoglutarate | Glucogenic |
| Isoleucine | Essential | Acetyl-CoA + succinyl-CoA | Both |
| Leucine | Essential | Acetoacetate + acetyl-CoA | Ketogenic |
| Lysine | Essential | Acetoacetyl-CoA | Ketogenic |
| Methionine | Essential | Succinyl-CoA | Glucogenic |
| Phenylalanine | Essential | Fumarate + acetoacetate | Both |
| Proline | Conditionally essential | α-Ketoglutarate | Glucogenic |
| Serine | Nonessential | Pyruvate | Glucogenic |
| Threonine | Essential | Succinyl-CoA (via α-ketobutyrate and propionyl-CoA) | Glucogenic in humans |
| Tryptophan | Essential | Acetoacetyl-CoA/acetyl-CoA + alanine (pyruvate) | Both |
| Tyrosine | Conditionally essential | Fumarate + acetoacetate | Both |
| Valine | Essential | Succinyl-CoA (via propionyl-CoA) | Glucogenic |

Textbooks differ for a few amino acids (threonine and tryptophan in particular), and the "conditionally essential" category depends on developmental stage and disease state. Only leucine and lysine are exclusively ketogenic. Ketogenic skeletons yield acetyl-CoA or acetoacetyl-CoA, which cannot give net synthesis of glucose in animals, whereas glucogenic skeletons yield pyruvate or TCA cycle intermediates that can supply oxaloacetate for gluconeogenesis.

```mermaid
flowchart LR
    G1["Ala, Ser, Gly, Cys, Thr (minor), Trp (alanine portion)"] --> PYR["Pyruvate"]
    G2["Glu, Gln, Arg, Pro, His"] --> AKG["alpha-Ketoglutarate"]
    G3["Asp, Asn"] --> OAA["Oxaloacetate"]
    G4["Phe, Tyr, Asp (via urea cycle or purine nucleotide cycle)"] --> FUM["Fumarate"]
    G5["Val, Ile, Met, Thr"] --> SUC["Succinyl-CoA via propionyl-CoA"]
    G6["Leu, Ile, Lys, Trp"] --> ACC["Acetyl-CoA and acetoacetyl-CoA"]
    G7["Phe, Tyr, Leu"] --> ACAC["Acetoacetate"]
    PYR --> TCA["TCA cycle and gluconeogenesis"]
    AKG --> TCA
    OAA --> TCA
    FUM --> TCA
    SUC --> TCA
    ACC --> KET["Oxidation or ketone body synthesis"]
    ACAC --> KET
```

#### Cofactors in Amino Acid Catabolism

| Cofactor | Representative enzymes |
| --- | --- |
| **PLP (vitamin B₆)** | Aminotransferases, serine/threonine dehydratase, cystathionine β-synthase (CBS), cystathionine γ-lyase (CSE), glycine cleavage P-protein, ornithine aminotransferase |
| **Tetrahydrofolate (THF)** | Serine hydroxymethyltransferase, glycine cleavage T-protein, formiminotransferase (histidine) |
| **Tetrahydrobiopterin (BH₄)** | Phenylalanine hydroxylase (also tyrosine and tryptophan hydroxylases in biosynthetic pathways) |
| **Cobalamin (B₁₂)** | Methionine synthase (methylcobalamin), methylmalonyl-CoA mutase (adenosylcobalamin) |
| **Biotin** | Propionyl-CoA carboxylase, 3-methylcrotonyl-CoA carboxylase |
| **TPP, lipoate, CoA, FAD, NAD⁺** | Branched-chain α-keto acid dehydrogenase complex |
| **FAD, NAD(P)⁺** | Acyl-CoA dehydrogenases, glutamate dehydrogenase, proline dehydrogenase |
| **Fe²⁺, ascorbate, O₂** | 4-Hydroxyphenylpyruvate dioxygenase, homogentisate dioxygenase, phenylalanine hydroxylase (Fe), tryptophan 2,3-dioxygenase (heme) |
| **Molybdenum cofactor** | Sulfite oxidase |

#### Alanine, Aspartate, Asparagine, Glutamate, Glutamine

- **Alanine:** ALT converts alanine to pyruvate.
- **Aspartate:** AST converts it to oxaloacetate. Aspartate also feeds the urea cycle (giving fumarate) and the purine nucleotide cycle.
- **Asparagine:** Asparaginase hydrolyzes it to aspartate + NH₄⁺. Depleting circulating asparagine with asparaginase is a therapeutic strategy for acute lymphoblastic leukemia, because leukemic cells have low asparagine synthetase.
- **Glutamate:** Transamination or GDH gives α-ketoglutarate.
- **Glutamine:** Glutaminase gives glutamate, which enters as above.

#### Arginine, Proline, Histidine (α-Ketoglutarate Family)

**Arginine → ornithine → glutamate.** Arginase produces ornithine, and ornithine aminotransferase (OAT) transfers the δ-amino group to α-ketoglutarate, giving glutamate-γ-semialdehyde, which cyclizes to Δ¹-pyrroline-5-carboxylate (P5C). P5C dehydrogenase (ALDH4A1) oxidizes P5C to glutamate.

**Proline.** Proline dehydrogenase (PRODH, FAD-linked, on the inner mitochondrial membrane) forms P5C, which is oxidized to glutamate. Deficiency of ALDH4A1 causes hyperprolinemia type II, and OAT deficiency causes hyperornithinemia with gyrate atrophy of the choroid and retina.

**Histidine.**

1. Histidase (histidine ammonia-lyase) → urocanate + NH₄⁺.
2. Urocanase and a hydrolase → N-formiminoglutamate (**FIGLU**).
3. Formiminotransferase cyclodeaminase transfers the formimino group to tetrahydrofolate, giving glutamate and 5-formimino-THF (converted to 5,10-methenyl-THF).

Because the last step needs THF, folate deficiency raises urinary FIGLU after a histidine load (the historical "FIGLU test"). Histidinemia (histidase deficiency) is usually clinically benign.

#### Serine, Glycine, Cysteine, Threonine (Pyruvate Family and Related)

**Serine.** Serine dehydratase converts serine to pyruvate + NH₄⁺. Alternatively, **serine hydroxymethyltransferase (SHMT)** converts serine to glycine and transfers the β-carbon to THF, forming 5,10-methylene-THF, a key one-carbon donor.

**Glycine.**

- The **glycine cleavage system** (a mitochondrial multienzyme complex of P, T, H, and L proteins) converts glycine to CO₂ + NH₄⁺ + 5,10-methylene-THF, with NAD⁺ reduced to NADH. Defects (*GLDC*, *AMT*, *GCSH*) cause **nonketotic hyperglycinemia**, a severe neonatal encephalopathy.
- Glycine can also be converted to serine by SHMT (running in reverse) and then to pyruvate.
- D-amino acid oxidase and related enzymes can convert glycine to glyoxylate, which can be oxidized to oxalate.

**Cysteine.**

- **Cysteine dioxygenase (CDO1)** oxidizes cysteine to cysteine sulfinate. Transamination gives 3-sulfinylpyruvate, which decomposes to pyruvate + sulfite. **Sulfite oxidase** (molybdenum cofactor-dependent) converts sulfite to sulfate. Sulfite oxidase or molybdenum cofactor deficiency causes severe neurological disease from sulfite toxicity.
- Decarboxylation of cysteine sulfinate gives hypotaurine and taurine.
- Desulfhydration by CBS and CSE can generate H₂S, pyruvate, and NH₃.

**Threonine.** In humans, threonine is catabolized mainly by a dehydratase (SDS-type activity) to α-ketobutyrate + NH₄⁺, then through branched-chain α-keto acid dehydrogenase-type decarboxylation to **propionyl-CoA**. The mammalian threonine dehydrogenase route (to glycine and acetyl-CoA) is reported to be nonfunctional in humans because the gene is a pseudogene, although it is active in other mammals.

#### Methionine and the Transsulfuration Pathway

1. **Methionine adenosyltransferase (MAT1A in liver)** converts methionine + ATP to **S-adenosylmethionine (SAM)**, the principal methyl donor.
2. Methyltransferases transfer the methyl group to DNA, RNA, proteins, phosphatidylethanolamine, guanidinoacetate, and others, producing **S-adenosylhomocysteine (SAH)**.
3. SAH hydrolase gives **homocysteine** + adenosine.
4. Homocysteine either:
   - is **remethylated** to methionine by methionine synthase (methylcobalamin plus 5-methyl-THF) or by betaine–homocysteine methyltransferase (BHMT, liver and kidney), or
   - enters **transsulfuration**: CBS (PLP) condenses it with serine to form cystathionine, and cystathionine γ-lyase (CSE, PLP) cleaves cystathionine to **cysteine**, α-ketobutyrate, and NH₄⁺.
5. α-Ketobutyrate is converted to propionyl-CoA and then to succinyl-CoA.

**Propionyl-CoA → succinyl-CoA.** This sequence is common to isoleucine, valine, threonine, methionine, odd-chain fatty acids, and cholesterol side chains:

1. **Propionyl-CoA carboxylase** (biotin; ATP-dependent) → D-methylmalonyl-CoA.
2. **Methylmalonyl-CoA epimerase** → L-methylmalonyl-CoA.
3. **Methylmalonyl-CoA mutase** (adenosylcobalamin) → succinyl-CoA.

Defects cause propionic acidemia (step 1) and methylmalonic acidemias (step 3 or B₁₂ metabolism), which present with metabolic acidosis, ketosis, and often secondary hyperammonemia.

**Homocystinuria (CBS deficiency)** features markedly elevated homocysteine and methionine, ectopia lentis, a marfanoid habitus, thromboembolism, and variable intellectual disability. Some patients are pyridoxine (B₆)-responsive.

#### Branched-Chain Amino Acids (Leucine, Isoleucine, Valine)

The first steps are shared by all three:

1. **Transamination** by BCAT2 (largely in muscle, not liver) yields the branched-chain α-keto acids: α-ketoisocaproate (Leu), α-keto-β-methylvalerate (Ile), and α-ketoisovalerate (Val).
2. **Oxidative decarboxylation** by the **branched-chain α-keto acid dehydrogenase (BCKDH) complex** in the inner mitochondrial membrane/matrix produces the acyl-CoAs isovaleryl-CoA, 2-methylbutyryl-CoA, and isobutyryl-CoA, with NADH formed. The complex has three catalytic components: E1 (decarboxylase, TPP), E2 (dihydrolipoyl transacylase, lipoamide and CoA), and E3 (dihydrolipoamide dehydrogenase, FAD and NAD⁺, shared with pyruvate dehydrogenase and α-ketoglutarate dehydrogenase).
3. Acyl-CoA dehydrogenases (IVD, ACADSB, ACAD8) and subsequent enzymes diverge by amino acid.

| Amino acid | Key subsequent steps | End products |
| --- | --- | --- |
| **Leucine** | Isovaleryl-CoA → 3-methylcrotonyl-CoA → (3-methylcrotonyl-CoA carboxylase, biotin) 3-methylglutaconyl-CoA → HMG-CoA → (HMG-CoA lyase) | Acetoacetate + acetyl-CoA |
| **Isoleucine** | 2-Methylbutyryl-CoA → tiglyl-CoA → 2-methyl-3-hydroxybutyryl-CoA → 2-methylacetoacetyl-CoA → thiolysis | Acetyl-CoA + propionyl-CoA |
| **Valine** | Isobutyryl-CoA → methacrylyl-CoA → 3-hydroxyisobutyryl-CoA → 3-hydroxyisobutyrate → methylmalonate semialdehyde → propionyl-CoA | Propionyl-CoA (→ succinyl-CoA) |

**Regulation of BCKDH.** A dedicated kinase (**BCKDK**) phosphorylates and inactivates E1, and a phosphatase (**PPM1K**) reactivates it. Branched-chain α-keto acids (especially α-ketoisocaproate) inhibit the kinase, which turns the complex on when substrate is abundant. Because liver has low BCAT activity, BCAAs largely bypass first-pass hepatic catabolism and are taken up by muscle and other peripheral tissues. Elevated circulating BCAAs are a recognized feature of insulin resistance.

**Disorders.**

- **Maple syrup urine disease** (*BCKDHA*, *BCKDHB*, *DBT*, *DLD*): accumulation of branched-chain amino acids and keto acids, especially leucine, produces neurotoxicity and a characteristic sweet odor in urine and sweat. Some variants are thiamine-responsive.
- **Isovaleric acidemia** (*IVD*): "sweaty feet" odor from isovaleric acid.
- **3-Methylcrotonyl-CoA carboxylase deficiency** and **HMG-CoA lyase deficiency**: disorders of the leucine pathway.

#### Phenylalanine and Tyrosine

1. **Phenylalanine hydroxylase (PAH)** (liver; Fe²⁺, O₂, BH₄) converts phenylalanine to tyrosine. BH₄ is oxidized to 4a-hydroxy-BH₄ and regenerated by pterin-4a-carbinolamine dehydratase and **dihydropteridine reductase (QDPR)** using NADH.
2. **Tyrosine aminotransferase (TAT)** converts tyrosine to 4-hydroxyphenylpyruvate.
3. **4-Hydroxyphenylpyruvate dioxygenase (HPPD)** (Fe²⁺, ascorbate) converts it to **homogentisate**.
4. **Homogentisate 1,2-dioxygenase (HGD)** opens the ring, giving maleylacetoacetate.
5. Isomerization to fumarylacetoacetate, then **fumarylacetoacetate hydrolase (FAH)** cleaves it to **fumarate** + **acetoacetate**.

| Disorder | Gene | Defect and features |
| --- | --- | --- |
| **Phenylketonuria (PKU)** | *PAH* (rarely BH₄ metabolism genes) | Elevated phenylalanine; phenylpyruvate, phenyllactate in urine; untreated causes intellectual disability, seizures, hypopigmentation, "musty" odor. Management: dietary phenylalanine restriction; some patients respond to sapropterin (BH₄) or pegvaliase |
| **Tyrosinemia type I** | *FAH* | Succinylacetone accumulates; hepatic failure, renal tubulopathy, increased hepatocellular carcinoma risk. Nitisinone (HPPD inhibitor) blocks formation of toxic upstream metabolites |
| **Tyrosinemia type II** | *TAT* | Oculocutaneous lesions |
| **Alkaptonuria** | *HGD* | Homogentisate accumulates; urine darkens on standing, ochronosis, arthropathy |
| **Maternal PKU** | Maternal *PAH* | Elevated maternal phenylalanine is teratogenic; strict control needed during pregnancy |

Tyrosine is also the precursor of catecholamines, thyroid hormones, and melanin, so disorders of tyrosine use (such as albinism, caused by tyrosinase defects) are distinct from the catabolic route.

#### Tryptophan

- **Tryptophan 2,3-dioxygenase (TDO, liver)** and **indoleamine 2,3-dioxygenase (IDO1, extrahepatic and immune cells)** open the indole ring to give N-formylkynurenine, which is converted to **kynurenine**.
- Kynurenine can be cleaved by kynureninase to **alanine** (glucogenic) and anthranilate, or processed through 3-hydroxykynurenine and 3-hydroxyanthranilate.
- The pathway further branches at aminocarboxymuconate semialdehyde: spontaneous cyclization to **quinolinate** gives de novo **NAD⁺** (via quinolinate phosphoribosyltransferase), while enzymatic decarboxylation leads to intermediates that end in **glutaryl-CoA and then acetoacetyl-CoA/acetyl-CoA**.
- A conventional equivalence is that about 60 mg of tryptophan can yield about 1 mg of niacin, so dietary tryptophan partly offsets niacin deficiency. Severe deficiency of both causes **pellagra** (dermatitis, diarrhea, dementia).
- A separate route (tryptophan hydroxylase, BH₄-dependent) forms serotonin and melatonin. IDO1 activity in tumors and immune cells depletes tryptophan and generates kynurenines, a mechanism implicated in immune tolerance.

#### Lysine

Lysine is degraded principally through the **saccharopine pathway** in mitochondria:

1. Lysine + α-ketoglutarate → saccharopine (lysine–ketoglutarate reductase activity), then saccharopine → glutamate + α-aminoadipate semialdehyde (saccharopine dehydrogenase activity). Both activities reside on the bifunctional enzyme **AASS**.
2. α-Aminoadipate semialdehyde → α-aminoadipate → α-ketoadipate.
3. α-Ketoadipate → glutaryl-CoA (by a BCKDH-like complex containing DHTKD1).
4. **Glutaryl-CoA dehydrogenase (GCDH)** → crotonyl-CoA, then hydration and oxidation → acetoacetyl-CoA → 2 acetyl-CoA.

**Glutaric aciduria type I** (*GCDH*) causes accumulation of glutaric and 3-hydroxyglutaric acids and can produce macrocephaly and striatal injury triggered by catabolic stress. Management involves restricting lysine and tryptophan and providing carnitine, with intensive management during illness.

### Interorgan Integration

```mermaid
flowchart LR
    MUS["Skeletal muscle: proteolysis, BCAA transamination, alanine and glutamine release"] -->|"Alanine, glutamine"| LIV["Liver: urea cycle, gluconeogenesis, glutamine scavenging"]
    GUT["Intestine: glutamine oxidation, ammonia and alanine release, citrulline synthesis"] -->|"Portal vein: NH4+, alanine"| LIV
    LIV -->|"Glucose"| MUS
    LIV -->|"Urea"| KID["Kidney: urea excretion, arginine synthesis from citrulline, ammoniagenesis from glutamine"]
    GUT -->|"Citrulline"| KID
    MUS -->|"Glutamine"| KID
    KID -->|"Urea and NH4+"| URINE["Urine"]
    KID -->|"Arginine"| BLOOD["Systemic circulation"]
```

**Fed state.** Dietary amino acids stimulate protein synthesis (insulin and mTORC1 signaling), and the liver catabolizes most non-BCAA amino acids. Excess nitrogen is converted to urea, and surplus carbon skeletons are used for glucose or fatty acid synthesis or oxidized.

**Fasting.** Falling insulin and rising glucagon, cortisol, and catecholamines promote proteolysis in muscle. Alanine and glutamine are released and taken up by the liver (gluconeogenesis, ureagenesis) and kidney (gluconeogenesis, ammoniagenesis). Hepatic urea cycle enzyme levels rise.

**Prolonged starvation.** As the brain adapts to use ketone bodies, glucose demand and protein breakdown fall, and urinary nitrogen excretion decreases ("protein sparing").

**Hypercatabolic states** (sepsis, trauma, burns, uncontrolled diabetes) drive net protein loss and increased urea production (negative nitrogen balance).

**Nitrogen balance** is defined as:

$$N_{balance} = N_{intake} - (N_{urine} + N_{feces} + N_{other})$$

Protein contains about 16% nitrogen, so a conventional factor converts nitrogen to protein:

$$\text{Protein (g)} \approx 6.25 \times N\,(\text{g})$$

Balance is positive during growth, pregnancy, and recovery, and negative during starvation, illness, or inadequate protein or essential amino acid intake.

**Kidney and acid–base balance.** During metabolic acidosis, renal glutaminase (GLS1) and glutamate dehydrogenase increase. The resulting NH₄⁺ is excreted in urine, which removes acid, and the carbon skeleton (α-ketoglutarate) is converted to glucose or oxidized, generating new bicarbonate. Acidosis therefore diverts glutamine nitrogen from hepatic urea synthesis to renal ammonium excretion.

**Urea disposal.** Urea freely diffuses and is filtered by the kidney, with partial reabsorption that contributes to the medullary concentration gradient. A fraction diffuses into the gut, where bacterial urease releases ammonia (a mechanism of "urea salvage" and a source of ammonia in liver disease).

### Clinical Disorders

#### Urea Cycle Disorders (UCDs)

UCDs are mostly autosomal recessive (OTC deficiency is X-linked) and present across a spectrum. Complete defects present in the neonatal period with poor feeding, vomiting, lethargy, hypothermia, seizures, and coma after protein feeding begins, while partial defects may present later with episodic hyperammonemia triggered by catabolic stress or protein loads.

| Disorder | Gene | Characteristic biochemical findings |
| --- | --- | --- |
| **NAGS deficiency** | *NAGS* | Hyperammonemia; low citrulline and arginine; responds to carglumic acid |
| **CPS1 deficiency** | *CPS1* | Hyperammonemia; low citrulline and arginine; orotic acid not elevated |
| **OTC deficiency** | *OTC* (X-linked) | Hyperammonemia; low citrulline; **elevated urinary orotic acid** (carbamoyl phosphate spills into pyrimidine synthesis); most common UCD; heterozygous females have variable severity |
| **Citrullinemia type I** | *ASS1* | Markedly elevated citrulline |
| **Argininosuccinic aciduria** | *ASL* | Elevated argininosuccinate and citrulline; trichorrhexis nodosa (brittle hair), hepatic fibrosis, hypertension |
| **Arginase deficiency (hyperargininemia)** | *ARG1* | Elevated arginine; progressive spastic diplegia; hyperammonemia typically milder and less frequent |
| **HHH syndrome** | *SLC25A15* | Hyperammonemia, hyperornithinemia, homocitrullinuria |
| **Citrullinemia type II (citrin deficiency)** | *SLC25A13* | Neonatal intrahepatic cholestasis (NICCD) or adult-onset citrullinemia (CTLN2); more common in East Asian populations; preference for protein/fat and aversion to carbohydrate |

**Management principles** (individualized and directed by specialist clinicians; this is educational content and not medical advice):

- Limit protein load while providing sufficient essential amino acids and calories to prevent catabolism.
- **Nitrogen scavengers:** Sodium phenylbutyrate (and glycerol phenylbutyrate) is converted to phenylacetate, which conjugates glutamine to form phenylacetylglutamine, removing **two nitrogens per molecule** in urine. Sodium benzoate conjugates glycine to form hippurate, removing one nitrogen.
- **Arginine or citrulline supplementation** (depending on the defect): arginine becomes an essential amino acid in proximal UCDs, and in ASS1/ASL defects it promotes excretion of citrulline or argininosuccinate as nitrogen carriers. In arginase deficiency, arginine is restricted instead.
- **Carglumic acid** (a NAG analog) for NAGS deficiency, and sometimes for other causes of hyperammonemia.
- **Hemodialysis or hemofiltration** for severe acute hyperammonemia, and liver transplantation for selected severe defects.

#### Acquired Hyperammonemia

- **Cirrhosis and portosystemic shunting** impair hepatic ammonia clearance and cause hepatic encephalopathy. Treatments include lactulose (acidifies colonic content and promotes NH₄⁺ trapping and excretion) and rifaximin (reduces ammonia-producing gut bacteria).
- **Drug-induced** (for example valproate) and **organic acidemias** (secondary inhibition of NAGS).
- **Transient hyperammonemia of the newborn** and **Reye syndrome** (historically associated with salicylate use during viral illness).

#### Other Disorders of Amino Acid Catabolism

| Disorder | Defect | Hallmark |
| --- | --- | --- |
| Phenylketonuria | PAH | Hyperphenylalaninemia; neurocognitive damage if untreated |
| Maple syrup urine disease | BCKDH complex | Elevated BCAAs and keto acids; sweet urine odor |
| Homocystinuria | CBS | Ectopia lentis, thrombosis, marfanoid habitus |
| Nonketotic hyperglycinemia | Glycine cleavage system | Severe neonatal encephalopathy |
| Tyrosinemia type I | FAH | Succinylacetone; hepatorenal disease |
| Alkaptonuria | HGD | Ochronosis; dark urine |
| Glutaric aciduria type I | GCDH | Macrocephaly; striatal injury |
| Isovaleric acidemia | IVD | Sweaty-feet odor |
| Propionic acidemia | Propionyl-CoA carboxylase | Ketoacidosis, hyperammonemia |
| Methylmalonic acidemia | Methylmalonyl-CoA mutase or B₁₂ pathway | Ketoacidosis, hyperammonemia |
| Gyrate atrophy | OAT | Hyperornithinemia; chorioretinal degeneration |
| Sulfite oxidase deficiency | SUOX or molybdenum cofactor synthesis | Neurodegeneration; lens dislocation |

Many of these disorders are detected by tandem mass spectrometry in newborn screening (amino acid and acylcarnitine profiles). Presentation and severity vary widely among individuals and mutations.

### Experimental and Diagnostic Methods

| Method | Application |
| --- | --- |
| Plasma ammonia (prompt, cooled sample) | Detects hyperammonemia; delay or hemolysis falsely raises values |
| Plasma amino acid profile (ion-exchange chromatography or LC-MS/MS) | Glutamine and alanine rise in hyperammonemia; citrulline, arginine, and argininosuccinate help localize UCDs |
| Urinary orotic acid | Elevated in OTC deficiency and other proximal-pathway defects |
| Urinary organic acids (GC-MS) and plasma acylcarnitines | Distinguish organic acidemias from UCDs |
| Newborn screening by tandem MS | Detects citrulline, arginine, and argininosuccinate elevations and many aminoacidopathies |
| Enzyme assays (liver biopsy, fibroblasts) and molecular genetics | Confirmation and carrier testing |
| Allopurinol challenge | Historically used to unmask OTC deficiency in carriers (measures orotidine excretion); molecular testing is now more common |
| ¹⁵N-labeled substrates or ¹³C-labeled tracers with mass spectrometry | Quantify ureagenesis, amino acid oxidation, and protein turnover in vivo |
| Nitrogen balance studies | Estimate protein requirement and net protein gain or loss |
| Blood urea nitrogen (BUN) and urinary urea nitrogen (UUN) | Clinical estimates of nitrogen intake, catabolism, and renal function |

A convenient conversion: urea (mg/dL) ≈ 2.14 × BUN (mg/dL), because urea (molar mass about 60.06 g/mol) carries 28.01 g of nitrogen per mole.

### Comparative Biology

- **Ureotelic** animals (mammals, adult amphibians, elasmobranchs) excrete nitrogen mainly as urea. Sharks and rays retain urea (and trimethylamine N-oxide) to balance seawater osmolarity.
- **Ammonotelic** animals (most teleost fish and aquatic invertebrates) excrete NH₃ or NH₄⁺ directly into abundant water.
- **Uricotelic** animals (birds, many reptiles, insects) excrete uric acid, which conserves water but requires more energy to synthesize. Its nitrogen originates from glycine, glutamine, and aspartate through de novo purine synthesis.
- Amphibians that metamorphose from aquatic (ammonotelic) larvae to terrestrial adults switch on urea cycle enzymes. Some lungfish and fish switch to ureogenesis during aestivation.
- **Plants and microbes:** Plants assimilate ammonium through the glutamine synthetase–glutamate synthase (GS–GOGAT) cycle and store nitrogen in asparagine, glutamine, and arginine. Arginase and urease allow nitrogen recycling from arginine, though a complete urea cycle for nitrogen excretion is not their strategy. Many bacteria use the arginine deiminase pathway to generate ATP and ammonia from arginine, and ruminants recycle urea into the rumen where microbes use it.

### Worked Calculation Example

**Example**

The Python script below does three things: (1) computes nitrogen balance and corresponding urea output for three physiological scenarios, (2) computes the NH₃ fraction of total ammonia at different pH values using the Henderson–Hasselbalch relationship, and (3) tallies the simplified urea cycle ATP-equivalent cost with the NADH offset from fumarate recycling. Dietary and urinary values are illustrative. The "other losses" term (4.0 g N/day for skin, feces, and miscellaneous losses) is a conventional estimate.

```python
UREA_MW = 60.056        # g/mol, CH4N2O
N2_MW = 28.014          # g/mol, two nitrogen atoms
N_PER_PROTEIN = 6.25    # g protein per g nitrogen (conventional factor)

def nitrogen_balance(protein_g, uun_g, other_losses_g=4.0):
    """Return N in, N out, balance (g N/day) and urea mass equivalent of UUN."""
    n_in = protein_g / N_PER_PROTEIN
    n_out = uun_g + other_losses_g
    urea_g = uun_g * UREA_MW / N2_MW
    return n_in, n_out, n_in - n_out, urea_g

def ammonia_fraction(ph, pka=9.25):
    """Fraction of total ammonia present as un-ionized NH3."""
    return 1.0 / (1.0 + 10 ** (pka - ph))

def urea_cycle_cost(atp_per_nadh=2.5):
    """Simplified cost per urea: 4 high-energy phosphate bonds, offset by one NADH."""
    consumed = 4
    offset = 1 * atp_per_nadh
    return consumed, offset, consumed - offset

print("Nitrogen balance (g N/day)")
cases = [("Maintenance", 100, 12.0), ("Anabolic", 60, 5.0), ("Catabolic", 80, 14.0)]
for name, protein, uun in cases:
    n_in, n_out, bal, urea = nitrogen_balance(protein, uun)
    print(f"  {name:<12} N in={n_in:5.1f} g  N out={n_out:5.1f} g  "
          f"balance={bal:+5.1f} g  urea={urea:5.1f} g")

print("Un-ionized ammonia fraction")
for ph in (7.0, 7.4, 7.6):
    print(f"  pH {ph:.1f}: NH3 = {ammonia_fraction(ph) * 100:.2f}% of total ammonia")

print("Urea cycle cost (per urea)")
c, o, n = urea_cycle_cost()
print(f"  {c} ATP-equivalents consumed, NADH offset {o:.1f}, net {n:.1f}")
```

**Output**

```text
Nitrogen balance (g N/day)
  Maintenance  N in= 16.0 g  N out= 16.0 g  balance= +0.0 g  urea= 25.7 g
  Anabolic     N in=  9.6 g  N out=  9.0 g  balance= +0.6 g  urea= 10.7 g
  Catabolic    N in= 12.8 g  N out= 18.0 g  balance= -5.2 g  urea= 30.0 g
Un-ionized ammonia fraction
  pH 7.0: NH3 = 0.56% of total ammonia
  pH 7.4: NH3 = 1.39% of total ammonia
  pH 7.6: NH3 = 2.19% of total ammonia
Urea cycle cost (per urea)
  4 ATP-equivalents consumed, NADH offset 2.5, net 1.5
```

**Interpretation.** In the maintenance case, 100 g of protein supplies 16 g of nitrogen, and the same amount is excreted (12 g as urea nitrogen plus 4 g in other losses), so balance is zero. The catabolic case shows net loss (−5.2 g N/day, equivalent to about 32 g of body protein per day using the 6.25 factor) and a higher urea output despite lower intake. The pH calculation shows that NH₃ fraction roughly quadruples between pH 7.0 and 7.6, which is why alkalosis can worsen hyperammonemic toxicity. The urea cycle cost line uses a simplified convention; the actual net depends on how reducing equivalents are shuttled and counted.

### Common Pitfalls

- Treating transamination as a net nitrogen-removal step: aminotransferases only move the amino group to α-ketoglutarate (forming glutamate). Net release of NH₄⁺ requires glutamate dehydrogenase or another deamination reaction.
- Assuming the urea cycle occurs entirely in the cytosol or entirely in mitochondria: CPS1 and OTC are mitochondrial, whereas ASS1, ASL, and ARG1 are cytosolic.
- Confusing **CPS1** (mitochondrial, ammonia as nitrogen donor, NAG-dependent, urea cycle) with **CPS2** (cytosolic part of CAD, glutamine as donor, pyrimidine synthesis).
- Forgetting that the second nitrogen of urea comes from **aspartate**, not from free ammonia.
- Counting the urea cycle cost as 3 ATP rather than 4 high-energy phosphate bonds: ASS1 converts ATP to AMP + PPᵢ.
- Equating glucogenic with "can be made into fat only if ketogenic": acetyl-CoA from either class can be used for fatty acid synthesis, but only glucogenic skeletons give net glucose in animals.
- Assuming all amino acids are catabolized mainly in liver: BCAAs are largely taken up by muscle and other peripheral tissues because liver BCAT activity is low, and glutamine is a major fuel for gut and immune cells.
- Overlooking secondary hyperammonemia in organic acidemias and drug-induced states, where the urea cycle enzymes themselves are normal.
- Treating plasma ammonia values as precise without regard to preanalytical handling.
- Assuming reference ranges and ATP equivalents are universal: both vary with laboratory, assay, species, tissue, and physiological state.

**Conclusion**

Amino acid catabolism separates nitrogen from carbon. Transamination and deamination funnel α-amino groups into glutamate, ammonium, and aspartate, and nontoxic carriers (glutamine and alanine) move nitrogen to the liver and kidney. The liver converts it to urea through a compartmentalized cycle that is controlled by NAG, substrate availability, and hormonal and dietary signals, and that is energetically coupled to the TCA cycle through fumarate. The carbon skeletons enter central metabolism at seven points, supporting gluconeogenesis, ketogenesis, and oxidation according to the amino acid and the physiological state. Genetic defects in nearly every step produce recognizable clinical syndromes, which makes this pathway important for understanding both normal nitrogen homeostasis and inherited and acquired metabolic disease.

**Related Topics**

- Amino acid biosynthesis and the essential/nonessential distinction
- Gluconeogenesis and the glucose–alanine cycle
- Ketone body metabolism
- TCA cycle and anaplerosis
- Purine and pyrimidine nucleotide metabolism
- One-carbon metabolism, folate, and methionine cycle
- Heme, creatine, and glutathione synthesis from amino acids
- Neurotransmitter biosynthesis from amino acids
- Hepatic encephalopathy and ammonia neurotoxicity
- Inborn errors of metabolism and newborn screening
- Renal acid–base regulation and ammoniagenesis
- mTORC1 signaling and protein turnover
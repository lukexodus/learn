## Pentose Phosphate Pathway

### Overview

The **pentose phosphate pathway (PPP)**, also called the **hexose monophosphate (HMP) shunt**, the **phosphogluconate pathway**, or the **Warburg–Dickens pathway**, is a cytosolic route for glucose-6-phosphate (G6P) metabolism that neither produces nor consumes ATP directly. It has three main jobs:

1. **Reductive power:** it makes **NADPH**, the electron donor for reductive biosynthesis (fatty acids, cholesterol, steroids, deoxyribonucleotides) and for antioxidant defense (glutathione and thioredoxin systems).
2. **Pentose supply:** it makes **ribose-5-phosphate (R5P)** for nucleotides, nucleic acids, and the cofactors NAD(P), FAD, and coenzyme A.
3. **Sugar interconversion:** it links 3-, 4-, 5-, 6-, and 7-carbon sugar phosphates, connecting dietary pentoses and glycolytic intermediates with the nucleotide and aromatic-amino-acid precursor pools.

The pathway has two phases:

- The **oxidative phase** is irreversible. It converts G6P to ribulose-5-phosphate (Ru5P) with release of CO₂ and formation of 2 NADPH.
- The **non-oxidative phase** is a set of freely reversible carbon-rearrangement reactions (epimerase, isomerase, transketolase, transaldolase) that interconvert pentose phosphates with fructose-6-phosphate (F6P) and glyceraldehyde-3-phosphate (GAP).

**Key Points**

- The oxidative phase is controlled mainly by **glucose-6-phosphate dehydrogenase (G6PD)**, which is limited chiefly by the availability of NADP⁺. Flux is therefore driven by NADPH demand.
- The non-oxidative phase operates near equilibrium, so it can run forward (pentose → hexose and triose) or in reverse (hexose and triose → pentose). This lets the cell decouple ribose production from NADPH production.
- Complete oxidation of one G6P to CO₂ through the PPP can yield up to **12 NADPH** when the non-oxidative products are recycled to G6P.
- **Transketolase** needs thiamine pyrophosphate (TPP), which links the pathway to thiamine nutrition. **G6PD deficiency** is among the most common human enzyme defects and causes oxidant-triggered hemolysis.
- Numerical values below (flux fractions, ratios, assay values, prevalence) are textbook-typical approximations and vary with species, tissue, assay, and physiological state.

### Terminology and Context

| Term | Meaning |
| --- | --- |
| G6P | Glucose-6-phosphate, the entry substrate |
| 6PGL | 6-Phosphoglucono-δ-lactone |
| 6PG | 6-Phosphogluconate |
| Ru5P | Ribulose-5-phosphate (ketopentose) |
| R5P | Ribose-5-phosphate (aldopentose) |
| Xu5P | Xylulose-5-phosphate (ketopentose) |
| S7P | Sedoheptulose-7-phosphate (ketoheptose) |
| E4P | Erythrose-4-phosphate (aldotetrose) |
| F6P | Fructose-6-phosphate |
| GAP | Glyceraldehyde-3-phosphate |
| TPP | Thiamine pyrophosphate (transketolase cofactor) |
| PRPP | 5-Phosphoribosyl-1-pyrophosphate |

The pathway was worked out in the 1930s to 1950s. Otto Warburg identified G6PD and NADP⁺, and Frank Dickens, Bernard Horecker, Efraim Racker, and others elucidated the sugar-rearrangement steps.

### Location and Tissue Distribution

In animals the pathway is **cytosolic**. In plants, enzymes of the oxidative phase occur in both the cytosol and plastids. In addition, **hexose-6-phosphate dehydrogenase (H6PD)** in the lumen of the endoplasmic reticulum (ER) generates luminal NADPH, which supplies 11β-hydroxysteroid dehydrogenase type 1 (11β-HSD1) for cortisone-to-cortisol conversion.

| Tissue or cell | Why PPP activity matters |
| --- | --- |
| Erythrocytes | No mitochondria. The PPP is the only NADPH source for glutathione reduction. Normally a small fraction of glucose flux (commonly cited as a few percent up to roughly 10%), rising severalfold under oxidative stress. |
| Liver | NADPH for fatty acid and cholesterol synthesis, drug-metabolizing cytochrome P450 reductase, and glutathione recycling |
| Adipose tissue | NADPH for lipogenesis (very active in the fed state in rodents; the relative importance in human adipose differs) |
| Lactating mammary gland | High lipogenic demand |
| Adrenal cortex, gonads | NADPH for steroid hormone synthesis |
| Phagocytes | NADPH feeds the NADPH oxidase respiratory burst |
| Lens and cornea | Antioxidant protection |
| Rapidly dividing cells and many tumors | Ribose and NADPH supply (see Cancer below) |
| Skeletal muscle | Low oxidative PPP activity |

### Pathway Architecture

The diagram below shows the carbon rearrangements of the non-oxidative phase.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" font-family="sans-serif" font-size="13">
<title>Carbon Shuffle of the Non-Oxidative Phase (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Carbon Shuffle of the Non-Oxidative Phase (svg_diagram)</text>
<rect x="80" y="45" width="600" height="56" rx="8" fill="none" stroke="currentColor" stroke-width="1.8" />
<text x="380" y="66" text-anchor="middle" font-size="12" font-style="italic" fill="currentColor">Epimerase (2 molecules) and isomerase (1 molecule)</text>
<text x="380" y="88" text-anchor="middle" fill="currentColor">3 Ru5P (3 x C5) → 2 Xu5P (C5) + 1 R5P (C5)</text>
<line x1="380" y1="101" x2="380" y2="124" stroke="currentColor" stroke-width="1.5" marker-end="url(#ppparr)" />
<rect x="80" y="125" width="600" height="56" rx="8" fill="none" stroke="currentColor" stroke-width="1.8" />
<text x="380" y="146" text-anchor="middle" font-size="12" font-style="italic" fill="currentColor">Transketolase (TPP; transfers a 2-carbon unit)</text>
<text x="380" y="168" text-anchor="middle" fill="currentColor">Xu5P (C5) + R5P (C5) → GAP (C3) + S7P (C7)</text>
<line x1="380" y1="181" x2="380" y2="204" stroke="currentColor" stroke-width="1.5" marker-end="url(#ppparr)" />
<rect x="80" y="205" width="600" height="56" rx="8" fill="none" stroke="currentColor" stroke-width="1.8" />
<text x="380" y="226" text-anchor="middle" font-size="12" font-style="italic" fill="currentColor">Transaldolase (Schiff base with Lys; transfers a 3-carbon unit)</text>
<text x="380" y="248" text-anchor="middle" fill="currentColor">S7P (C7) + GAP (C3) → E4P (C4) + F6P (C6)</text>
<line x1="380" y1="261" x2="380" y2="284" stroke="currentColor" stroke-width="1.5" marker-end="url(#ppparr)" />
<rect x="80" y="285" width="600" height="56" rx="8" fill="none" stroke="currentColor" stroke-width="1.8" />
<text x="380" y="306" text-anchor="middle" font-size="12" font-style="italic" fill="currentColor">Transketolase (TPP; transfers a 2-carbon unit)</text>
<text x="380" y="328" text-anchor="middle" fill="currentColor">Xu5P (C5) + E4P (C4) → GAP (C3) + F6P (C6)</text>
<line x1="380" y1="341" x2="380" y2="374" stroke="currentColor" stroke-width="1.5" marker-end="url(#ppparr)" />
<rect x="80" y="375" width="600" height="50" rx="8" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="380" y="396" text-anchor="middle" font-weight="bold" fill="currentColor">Net: 3 Ru5P (15 C) → 2 F6P (12 C) + 1 GAP (3 C)</text>
<text x="380" y="415" text-anchor="middle" font-size="12" fill="currentColor">Products re-enter glycolysis or gluconeogenesis</text>
</svg>

The following flowchart shows the full pathway and its connections.

```mermaid
flowchart TD
    G6P["Glucose-6-phosphate"] -->|"G6PD: NADP+ to NADPH"| PGL["6-Phosphoglucono-delta-lactone"]
    PGL -->|"6-Phosphogluconolactonase: H2O"| PG6["6-Phosphogluconate"]
    PG6 -->|"6PGD: NADP+ to NADPH, CO2 released"| RU5P["Ribulose-5-phosphate"]
    RU5P -->|"Isomerase"| R5P["Ribose-5-phosphate"]
    RU5P -->|"Epimerase"| XU5P["Xylulose-5-phosphate"]
    R5P -.->|"PRPP synthetase"| NUC["PRPP, nucleotides, NAD, FAD, CoA"]
    XU5P --> TK1["Transketolase"]
    R5P --> TK1
    TK1 --> S7P["Sedoheptulose-7-phosphate (C7)"]
    TK1 --> GAP1["Glyceraldehyde-3-phosphate (C3)"]
    S7P --> TA["Transaldolase"]
    GAP1 --> TA
    TA --> E4P["Erythrose-4-phosphate (C4)"]
    TA --> F6P1["Fructose-6-phosphate (C6)"]
    XU5P --> TK2["Transketolase"]
    E4P --> TK2
    TK2 --> F6P2["Fructose-6-phosphate (C6)"]
    TK2 --> GAP2["Glyceraldehyde-3-phosphate (C3)"]
    E4P -.->|"plants and microbes"| ARO["Shikimate pathway: aromatic amino acids"]
    F6P1 --> GLY["Glycolysis or gluconeogenesis"]
    F6P2 --> GLY
    GAP2 --> GLY
    GLY -.->|"phosphoglucose isomerase"| G6P
```

### Oxidative Phase

The oxidative phase converts G6P to Ru5P in three steps and makes 2 NADPH per G6P:

$$\text{G6P} + 2NADP^+ + H_2O \rightarrow \text{Ru5P} + 2NADPH + 2H^+ + CO_2$$

#### Step 1: Glucose-6-Phosphate Dehydrogenase (G6PD)

$$\text{G6P} + NADP^+ \rightarrow \text{6PGL} + NADPH + H^+$$

- G6PD oxidizes the C1 aldehyde (as the hemiacetal) of G6P to a lactone by hydride transfer to NADP⁺. It is specific for NADP⁺ (some bacterial enzymes accept NAD⁺ as well).
- It is the **committed and primary regulatory step** of the pathway.
- Human G6PD is encoded on the **X chromosome (Xq28)**, has about 515 amino acids, and exists in a dimer–tetramer equilibrium. Besides the catalytic NADP⁺ site, it has a **tightly bound structural NADP⁺** that stabilizes the enzyme. Many deficiency variants affect this stability.
- G6PD has a low micromolar Michaelis constant for NADP⁺ and is competitively inhibited by NADPH. Free cytosolic NADP⁺ is very low, so NADP⁺ availability usually limits the reaction (see Regulation).

#### Step 2: 6-Phosphogluconolactonase

$$\text{6PGL} + H_2O \rightarrow \text{6PG} + H^+$$

The lactone hydrolyzes spontaneously, but at a modest rate. The enzyme accelerates the step and limits the accumulation of a reactive lactone that can modify proteins.

#### Step 3: 6-Phosphogluconate Dehydrogenase (6PGD)

$$\text{6PG} + NADP^+ \rightarrow \text{Ru5P} + CO_2 + NADPH$$

- This is an **oxidative decarboxylation** through a 3-keto intermediate that loses C1 as CO₂, leaving a 1,2-enediol of Ru5P.
- Together with G6PD, it makes the oxidative phase effectively **irreversible in cells**, because it combines an oxidation, a hydrolysis, and a CO₂-releasing step.
- Because C1 of glucose is the carbon released as CO₂, isotope experiments use this fact to measure oxidative PPP flux (see Experimental Methods).

### Non-Oxidative Phase

#### Enzymes

| Reaction | Enzyme | Cofactor | Group transferred |
| --- | --- | --- | --- |
| Ru5P ⇌ Xu5P | Ribulose-5-phosphate 3-epimerase (RPE) | None | None (epimerization at C3, via enediol) |
| Ru5P ⇌ R5P | Ribose-5-phosphate isomerase (RPIA) | None | None (keto-aldo isomerization, via enediol) |
| Xu5P + R5P ⇌ GAP + S7P | Transketolase (TKT) | TPP, Mg²⁺ | 2-carbon (glycolaldehyde) unit |
| S7P + GAP ⇌ E4P + F6P | Transaldolase (TALDO1) | None (Lys Schiff base) | 3-carbon (dihydroxyacetone) unit |
| Xu5P + E4P ⇌ GAP + F6P | Transketolase (TKT) | TPP, Mg²⁺ | 2-carbon unit |

#### Mechanistic Notes

- **Transketolase** transfers a two-carbon unit from a **ketose donor** (Xu5P, S7P, F6P) to an **aldose acceptor** (R5P, GAP, E4P). The donor is cleaved between C2 and C3, the two-carbon fragment is held on TPP as a hydroxyethyl-TPP carbanion, and then it is added to the aldehyde carbon of the acceptor.
- **Transaldolase** transfers a three-carbon dihydroxyacetone unit from a ketose donor (S7P, F6P) to an aldose acceptor. It forms a covalent **Schiff base** with a lysine residue and needs no cofactor.
- Epimerase and isomerase both proceed through **enediol intermediates**.
- Humans also have transketolase-like proteins (TKTL1, TKTL2). Their physiological and tumor-related roles are debated [Unverified in detail].

#### Thermodynamics

The transketolase and transaldolase reactions have standard free-energy changes near zero, so direction is set by substrate and product concentrations. This reversibility lets the cell use the same enzymes either to **make pentoses from glycolytic intermediates** or to **return pentoses to glycolysis**.

#### Carbon Bookkeeping

The net non-oxidative reaction is:

$$3\,\text{Ru5P} \rightleftharpoons 2\,\text{F6P} + \text{GAP} \qquad (3\times5 = 2\times6 + 3)$$

**Example (verifying carbon balance by script):**

```python
from collections import Counter

C = {"Ru5P": 5, "R5P": 5, "Xu5P": 5, "S7P": 7,
     "GAP": 3, "E4P": 4, "F6P": 6}

steps = [
    ("Transketolase 1", {"Xu5P": 1, "R5P": 1}, {"GAP": 1, "S7P": 1}),
    ("Transaldolase",   {"S7P": 1, "GAP": 1},  {"E4P": 1, "F6P": 1}),
    ("Transketolase 2", {"Xu5P": 1, "E4P": 1}, {"F6P": 1, "GAP": 1}),
]

def n_carbon(side):
    return sum(C[m] * n for m, n in side.items())

for name, left, right in steps:
    print(f"{name}: {n_carbon(left)} C in, {n_carbon(right)} C out")

# Start from 3 Ru5P: 2 become Xu5P (epimerase), 1 becomes R5P (isomerase)
pool = Counter({"Xu5P": 2, "R5P": 1})
for _, left, right in steps:
    pool.subtract(left)
    pool.update(right)

net = {m: n for m, n in pool.items() if n != 0}
print("Net products of the non-oxidative phase:", net)
print("Carbons in:", 3 * C["Ru5P"], "| carbons out:", n_carbon(net))
```

**Output**

```text
Transketolase 1: 10 C in, 10 C out
Transaldolase: 10 C in, 10 C out
Transketolase 2: 9 C in, 9 C out
Net products of the non-oxidative phase: {'GAP': 1, 'F6P': 2}
Carbons in: 15 | carbons out: 15
```

The script tallies the stoichiometry only. It models no kinetics, and real flux direction depends on metabolite concentrations.

### Net Stoichiometry and Operating Modes

Because the non-oxidative phase is reversible and F6P is in near-equilibrium with G6P (phosphoglucose isomerase, PGI), the cell can adjust the ratio of NADPH to ribose-5-phosphate to match demand.

| Mode | Cellular need | Net transformation | Typical context |
| --- | --- | --- | --- |
| 1 | Ribose-5-phosphate much greater than NADPH | $5\,\text{F6P} + ATP \rightarrow 6\,\text{R5P} + ADP$ (non-oxidative phase run in reverse from glycolytic intermediates; the ATP is spent at the PFK-1 step that generates GAP) | Rapid nucleotide synthesis when NADPH is sufficient |
| 2 | NADPH and R5P in balance | $\text{G6P} + 2NADP^+ + H_2O \rightarrow \text{R5P} + 2NADPH + 2H^+ + CO_2$ | Balanced growth |
| 3 | NADPH greater than R5P | $3,\text{G6P} + 6NADP^+ + 3H_2O \rightarrow 6NADPH + 6H^+ + 3CO_2 + 2,\text{F6P} + \text{GAP}$ | Lipogenesis, steroidogenesis, oxidative stress |
| 4 | NADPH and ATP both needed | Mode 3 products (F6P, GAP) proceed through lower glycolysis. In idealized accounting: 3 glucose → 5 pyruvate + 3 CO₂ + 6 NADPH + 5 NADH + 5 ATP (net, after hexokinase and PFK-1 costs) | Fed-state adipose tissue and liver |
| Complete cycling | Maximal NADPH | $\text{G6P} + 12NADP^+ + 7H_2O \rightarrow 6CO_2 + 12NADPH + 12H^+ + P_i$ | Requires recycling of F6P and GAP back to G6P |

**Derivation of complete cycling:** six G6P pass through the oxidative phase (6 CO₂, 12 NADPH) to give 6 Ru5P. The non-oxidative phase converts 6 Ru5P to 4 F6P + 2 GAP. Two GAP are converted to one F6P (aldolase, triose phosphate isomerase, and fructose-1,6-bisphosphatase, which releases one P_i). The resulting 5 F6P are isomerized to 5 G6P. Net: one G6P is consumed. Because fructose-1,6-bisphosphatase is needed, full recycling occurs mainly in tissues that express it (such as liver and kidney). Its extent in other tissues is limited and varies.

```mermaid
flowchart TD
    Q{"What does the cell need?"}
    Q -->|"Ribose-5-phosphate, NADPH sufficient"| M1["Mode 1: reverse non-oxidative phase from F6P and GAP"]
    Q -->|"NADPH and R5P in balance"| M2["Mode 2: oxidative phase, then isomerase"]
    Q -->|"NADPH in excess of R5P"| M3["Mode 3: oxidative phase, pentoses recycled to F6P and GAP"]
    Q -->|"NADPH and ATP"| M4["Mode 4: recycled F6P and GAP through lower glycolysis"]
    M3 -->|"F6P to G6P by PGI, GAP via FBPase"| M5["Complete cycling: up to 12 NADPH per G6P"]
```

### Biological Functions

#### Reductive Biosynthesis

NADPH supplies reducing equivalents for:

- **Fatty acid synthesis:** palmitate needs 14 NADPH (2 per two-carbon elongation cycle, 7 cycles).
- **Cholesterol and steroid synthesis:** on the order of 16 NADPH per cholesterol from acetyl-CoA (textbook estimate), plus NADPH for steroid hydroxylations.
- **Deoxyribonucleotide synthesis:** ribonucleotide reductase receives electrons ultimately from NADPH via thioredoxin or glutaredoxin.
- **Other pathways:** reductive amination of α-ketoglutarate by glutamate dehydrogenase (in some organisms), folate and tetrahydrobiopterin reduction, and nitrite reduction in plants.

**Example (NADPH requirement for palmitate synthesis):** if the oxidative phase alone supplied NADPH (2 NADPH per G6P):

$$\frac{14\ \text{NADPH}}{2\ \text{NADPH/G6P}} = 7\ \text{G6P per palmitate}$$

With complete cycling (12 NADPH per G6P):

$$\frac{14}{12} \approx 1.17\ \text{G6P per palmitate}$$

Cells also draw NADPH from other sources (below), so the PPP's real share varies.

#### Antioxidant Defense

- **Glutathione reductase:** $\text{GSSG} + NADPH + H^+ \rightarrow 2\,\text{GSH} + NADP^+$, which keeps reduced glutathione available for glutathione peroxidase ($H_2O_2 + 2\,\text{GSH} \rightarrow \text{GSSG} + 2H_2O$).
- **Thioredoxin reductase:** reduces thioredoxin for peroxiredoxins and other antioxidant enzymes.
- **Catalase** binds NADPH, which helps protect the enzyme from inactivation.
- In erythrocytes, this chain is the main defense that keeps hemoglobin and membrane proteins from oxidative damage.

#### Nucleotide and Cofactor Precursors

R5P is activated by **PRPP synthetase** ($\text{R5P} + ATP \rightarrow \text{PRPP} + AMP$). PRPP feeds purine and pyrimidine synthesis, salvage pathways, and the synthesis of NAD, FAD, and coenzyme A. R5P is also the sugar component of RNA, and its reduced form (via ribonucleotide reductase) is the sugar in DNA.

#### Oxygen-Dependent Biochemistry Using NADPH

- **NADPH oxidase (NOX2):** $O_2 + NADPH \rightarrow O_2^{\bullet-} + NADP^+ + H^+$, the phagocyte respiratory burst.
- **Cytochrome P450 monooxygenases:** NADPH–cytochrome P450 reductase supplies electrons for drug, xenobiotic, and steroid metabolism.
- **Nitric oxide synthases:** use NADPH to make nitric oxide from arginine.

#### Aromatic Amino Acid Precursors

In plants and microorganisms, **erythrose-4-phosphate** condenses with phosphoenolpyruvate in the first step of the shikimate pathway, which leads to phenylalanine, tyrosine, and tryptophan. Animals lack this pathway, so these aromatic amino acids are dietary requirements (tyrosine can be made from phenylalanine).

### NADPH Biology and Redox Compartmentation

NADH and NADPH have the same standard reduction potential ($E^{\circ\prime} \approx -0.320$ V), but cells keep their ratios very different. The NAD⁺/NADH pool is kept highly oxidized (favoring catabolism), and the NADPH/NADP⁺ pool is kept highly reduced (favoring biosynthesis and antioxidant defense).

**Example (effective reduction potentials from approximate free-pool ratios):** using the Nernst relation for a two-electron couple at 310 K:

$$E = E^{\circ\prime} - \frac{RT}{nF}\ln\frac{[\text{red}]}{[\text{ox}]}, \qquad \frac{RT}{2F} = \frac{(8.314)(310)}{2(96485)} \approx 0.01336\ \text{V}$$

Assuming a free cytosolic NADPH/NADP⁺ ratio of about 100 (approximate; measured values vary by cell type and method):

$$E_{NADP} \approx -0.320 - 0.01336\ln(100) \approx -0.382\ \text{V}$$

Assuming a free cytosolic NAD⁺/NADH ratio of about 700 (approximate):

$$E_{NAD} \approx -0.320 - 0.01336\ln\!\left(\frac{1}{700}\right) \approx -0.233\ \text{V}$$

The difference is about 0.149 V. Using $\Delta G = -nF\Delta E$, reducing NADP⁺ with NADH would be uphill by roughly:

$$\Delta G \approx -2(96.485)(-0.149) \approx +29\ \text{kJ/mol}$$

This is why NADH cannot simply replace NADPH and why cells need dedicated NADPH sources or energy-linked transhydrogenation. The ratios are approximate, so the result is an order-of-magnitude illustration.

#### Sources of NADPH Other Than the Oxidative PPP

| Source | Location | Notes |
| --- | --- | --- |
| Cytosolic malic enzyme (ME1) | Cytosol | Malate + NADP⁺ → pyruvate + CO₂ + NADPH |
| Isocitrate dehydrogenase 1 (IDH1) | Cytosol and peroxisomes | Isocitrate → α-ketoglutarate |
| IDH2 | Mitochondria | Mitochondrial NADPH |
| Nicotinamide nucleotide transhydrogenase (NNT) | Inner mitochondrial membrane | Uses the proton-motive force; moves reducing equivalents from NADH to NADP⁺ |
| Folate-mediated one-carbon metabolism (MTHFD1, MTHFD2, ALDH1L1) | Cytosol and mitochondria | Linked to serine catabolism |
| Hexose-6-phosphate dehydrogenase (H6PD) | ER lumen | Supplies luminal NADPH (for example to 11β-HSD1) |

In several cultured cell lines the oxidative PPP supplies a large fraction (on the order of half) of cytosolic NADPH, with the remainder from folate metabolism, malic enzyme, and IDH1 [approximate; varies by cell type, nutrient conditions, and method]. In the fed state in the liver and adipose tissue, malic enzyme and the PPP are both substantial contributors, and their relative shares differ among species.

### Regulation

#### Principal Control Point: G6PD and NADP⁺ Availability

- **NADPH is a competitive inhibitor** of G6PD against NADP⁺. The NADP⁺/NADPH ratio is the main short-term regulator.
- When NADPH is consumed (fatty acid synthesis, oxidative stress), NADP⁺ rises, inhibition is relieved, and flux increases. The pathway is **demand-driven**.
- Free cytosolic NADP⁺ is typically far below the enzyme's capacity to use it, so oxidative PPP flux is usually limited by NADP⁺, not G6P.
- 6PGD is also inhibited by NADPH and by certain metabolites (for example, some intermediates of the pathway itself), which provides an additional brake.

#### Longer-Term and Signal-Dependent Control

| Regulator | Effect | Notes |
| --- | --- | --- |
| Insulin and high-carbohydrate feeding | ↑ G6PD and 6PGD expression | Mediated in part by SREBP-1c; fasting and diabetes lower hepatic G6PD |
| Glucagon, fasting | ↓ expression and activity | Reduces lipogenic NADPH demand |
| NRF2 (oxidative-stress transcription factor) | ↑ G6PD, PGD, TKT, TALDO1 | Links oxidative stress to NADPH production |
| G6PD acetylation / SIRT2 | Deacetylation at Lys403 reported to activate G6PD | Reported in cell studies [Unverified in other contexts] |
| p53 | Binding of G6PD has been reported to inhibit its activity | Reported mainly in cancer-cell studies |
| Thioredoxin (plants) | Reduction inactivates plastidial G6PD in the light | Prevents futile cycling with the Calvin cycle |
| G6P partitioning | Competition among glycolysis, glycogen synthesis, and PPP | Hexokinase and PGI set the supply of G6P |

#### Non-Oxidative Phase

Control is by **mass action**. Reversible reactions respond to substrate and product concentrations, so removing F6P and GAP (through glycolysis) pulls pentoses back toward hexoses, while removing R5P (for nucleotides) pulls hexoses toward pentoses. Transketolase activity also depends on **thiamine** supply for TPP.

### Experimental Methods and Quantification

#### Enzyme Assay

G6PD and 6PGD activities are measured spectrophotometrically from the increase in NADPH absorbance at 340 nm ($\varepsilon_{340} = 6.22\ \text{mM}^{-1}\text{cm}^{-1}$):

$$\text{Activity (U/mL)} = \frac{\Delta A_{340}/\text{min} \times V_{total}}{\varepsilon \times l \times V_{sample}}$$

One unit (U) is 1 µmol NADPH formed per minute. Because 6PGD also produces NADPH, G6PD assays are usually corrected by measuring activity with G6P plus 6PG and with 6PG alone, or by using conditions that isolate G6PD.

**Example (illustrative calculation):** a hemolysate assay with $\Delta A_{340}/\text{min} = 0.090$, a total volume of 1.0 mL, a 0.020 mL sample, and a 1 cm path:

$$\text{Activity} = \frac{0.090 \times 1.0}{6.22 \times 1 \times 0.020} \approx 0.72\ \text{U/mL}$$

If the hemolysate contains 0.10 g hemoglobin per mL (illustrative):

$$\frac{0.72\ \text{U/mL}}{0.10\ \text{g Hb/mL}} \approx 7.2\ \text{U/g Hb}$$

Reference ranges depend on temperature and protocol, so results must be compared with the reporting laboratory's ranges.

#### Isotope Tracing

| Approach | Principle |
| --- | --- |
| [1-¹⁴C]glucose versus [6-¹⁴C]glucose | C1 is lost as CO₂ in the oxidative phase, whereas C6 is released only after passage through glycolysis and the TCA cycle. A ¹⁴CO₂ ratio (C1 over C6) greater than 1 indicates oxidative PPP activity. Quantification must correct for label recycling and TCA-cycle scrambling. |
| [1,2-¹³C₂]glucose with mass spectrometry | Glycolysis yields lactate with two labeled carbons (M+2). Oxidative PPP loses the labeled C1, producing lactate with one label (M+1). The M+1/M+2 pattern estimates relative PPP flux, with caveats for recycling through the non-oxidative phase. |
| NADPH isotopomer tracing (for example, deuterium-labeled glucose) | Tracks transfer of hydride from specific carbons of glucose to NADPH, giving more direct information on NADPH sources. |
| Genetically encoded NADPH and NADPH/NADP⁺ sensors | Report NADPH dynamics in live cells and compartments. |

#### Clinical and Functional Tests

- **Erythrocyte transketolase activity assay (ETKA):** activity is measured with and without added TPP. A large "TPP effect" (activation by added TPP) indicates thiamine deficiency. Cutoffs are commonly cited around 15 to 25% but vary by laboratory.
- **G6PD screening:** fluorescent spot test (NADPH fluorescence under UV), quantitative spectrophotometric assay, and DNA analysis for known variants.
- **Research inhibitors:** 6-aminonicotinamide (converted to 6-amino-NADP⁺, which inhibits 6PGD) and several G6PD inhibitors are used experimentally. Specificity and off-target effects vary [Unverified for in vivo selectivity].

### Clinical and Biomedical Relevance

#### G6PD Deficiency

- **Genetics:** X-linked, with hundreds of variants. It affects an estimated 400 million people worldwide (commonly cited figure), mainly males and homozygous females. Heterozygous females are mosaics because of X-inactivation, so their severity varies.
- **Mechanism:** reduced NADPH production in erythrocytes limits glutathione regeneration. Oxidative challenge denatures hemoglobin (**Heinz bodies**) and damages the membrane, and the spleen removes affected cells (**bite cells**), with acute hemolysis.
- **Triggers:** infections, fava beans (the aglycones of vicine and convicine, causing **favism**), and oxidant drugs such as primaquine, tafenoquine, dapsone, rasburicase, and methylene blue, plus naphthalene. Drug lists change, so a current formulary should be consulted.
- **Other presentations:** neonatal hyperbilirubinemia (jaundice) and, rarely, chronic nonspherocytic hemolytic anemia.
- **Variants and classification:** the World Health Organization groups variants by residual activity.

| Class | Description | Example |
| --- | --- | --- |
| I | Severe deficiency with chronic nonspherocytic hemolytic anemia | Various rare variants |
| II | Severe deficiency (less than ~10% activity) | Mediterranean |
| III | Moderate deficiency (~10 to 60% activity) | A⁻ (common in people of African descent) |
| IV | Normal activity | B (wild type), A⁺ |
| V | Increased activity | Rare |

- **Why A⁻ cells fail with age:** the variant enzyme is unstable, so activity falls in older erythrocytes, which makes old cells the most vulnerable. The same effect can produce falsely normal assay results during or just after hemolysis, because surviving young cells and reticulocytes have higher activity.
- **Malaria association:** the high frequency of G6PD deficiency in malaria-endemic regions is consistent with a protective effect against *Plasmodium falciparum*, particularly in heterozygotes. The detailed mechanisms are still debated.

#### Other Inherited and Acquired Conditions

| Condition | Defect or cause | Notes |
| --- | --- | --- |
| Transaldolase deficiency (*TALDO1*) | Transaldolase | Liver disease, hepatosplenomegaly, and other features reported |
| Ribose-5-phosphate isomerase deficiency (*RPIA*) | Isomerase | Extremely rare |
| 6PGD deficiency | 6PGD | Rare |
| Thiamine deficiency | Reduced TPP, lowering transketolase activity | Associated with Wernicke–Korsakoff syndrome and beriberi; reduced transketolase is one of several contributing mechanisms |
| Chronic granulomatous disease | Defects in NOX2 subunits (not PPP enzymes) | Impaired respiratory burst. Very severe G6PD deficiency has rarely been reported to resemble it. |

#### Cancer

Many tumors upregulate G6PD or other PPP enzymes, consistent with demand for NADPH (biosynthesis, redox balance) and ribose (nucleotides). Oxidative-stress signaling through NRF2 can increase PPP gene expression, and p53 loss may relieve inhibition of G6PD. Reports linking PPP enzyme levels to outcomes differ among tumor types, and the quantitative contribution of the PPP compared with other NADPH sources is under active study [Unverified in general].

#### Immune Function

Phagocytes need NADPH for the respiratory burst and for nitric oxide synthesis. PPP flux rises on macrophage activation, supporting these functions [reported in cell studies].

### Comparative Biology

| Organism group | Features |
| --- | --- |
| Plants and algae | Oxidative PPP enzymes occur in the cytosol and plastids. Plastidial G6PD is redox-regulated (thioredoxin reduction inactivates it in the light), so oxidation of G6P is minimized while photosynthesis supplies NADPH. In the dark and in non-photosynthetic tissue (for example roots), it supplies NADPH, for example for nitrite reduction. |
| Photosynthetic carbon fixation | The **Calvin–Benson–Bassham cycle** is sometimes called the *reductive* pentose phosphate pathway. It shares the transketolase, transaldolase, isomerase, and epimerase reactions but runs them in the direction that regenerates ribulose-1,5-bisphosphate, adding plant-specific enzymes (phosphoribulokinase, sedoheptulose-1,7-bisphosphatase). |
| *Escherichia coli* and many bacteria | PPP supplies NADPH and pentoses. Many bacteria also use the **Entner–Doudoroff pathway**, and the relative flux through each varies with species and growth conditions. Membrane-bound and soluble transhydrogenases add further NADPH supply. |
| Yeast (*Saccharomyces cerevisiae*) | G6PD is encoded by *ZWF1*; mutants are sensitive to oxidants, showing the importance of the PPP for oxidative-stress tolerance. |
| Animals | The pathway is cytosolic, with the tissue specializations described earlier. |

### Common Misconceptions

- **"The PPP produces ATP."** It neither directly consumes nor produces ATP in its core reactions. Its role is NADPH and sugar-phosphate supply. ATP appears only if its products go on through glycolysis (Mode 4).
- **"The PPP is just an alternative to glycolysis."** The two pathways share intermediates (G6P, F6P, GAP), but the PPP's main product is NADPH, not energy.
- **"NADPH and NADH are interchangeable."** They are maintained at very different redox ratios and used by different enzyme families. NADH mostly feeds the respiratory chain, while NADPH feeds biosynthesis and antioxidant defense.
- **"The oxidative phase is required to make ribose."** Cells can build R5P from F6P and GAP by running the non-oxidative phase in reverse, which is why people lacking G6PD can still make nucleotides.
- **"Glucose is completely oxidized to CO₂ through the PPP in all tissues."** Complete cycling requires recycling of F6P and GAP to G6P (including fructose-1,6-bisphosphatase), which is limited in many tissues.
- **"G6PD deficiency means no NADPH."** Residual activity is present in most variants. Complete absence is thought to be incompatible with life.

**Conclusion**

The pentose phosphate pathway is a flexible branch of glucose metabolism that makes NADPH and pentose phosphates on demand. Its irreversible oxidative phase (G6PD, 6-phosphogluconolactonase, 6PGD) converts G6P to Ru5P, CO₂, and 2 NADPH, and its reversible non-oxidative phase (epimerase, isomerase, transketolase, transaldolase) interconverts C3 to C7 sugar phosphates so that the cell can tune the ratio of NADPH, ribose-5-phosphate, and glycolytic intermediates. Flux is controlled mainly by NADP⁺ availability, with longer-term control by insulin, SREBP-1c, and NRF2. Physiologically, the pathway underlies lipogenesis, steroidogenesis, nucleotide synthesis, and cellular defense against oxidative damage. Clinically, defects show up most clearly as G6PD deficiency and its oxidant-triggered hemolysis, while thiamine status and tumor metabolism also tie into the pathway.

**Related Topics**

- Glycolysis and its regulation by glucose-6-phosphate and fructose-6-phosphate
- Gluconeogenesis and fructose-1,6-bisphosphatase
- Fatty acid and cholesterol biosynthesis
- Nucleotide biosynthesis and PRPP metabolism
- Glutathione, thioredoxin, and cellular antioxidant systems
- Calvin–Benson–Bassham cycle and photosynthetic carbon fixation
- Shikimate pathway and aromatic amino acid synthesis
- Thiamine metabolism and thiamine-dependent enzymes
- Hemolytic anemias and G6PD deficiency pharmacogenetics
- NRF2 signaling and redox homeostasis
- Cancer metabolism and metabolic reprogramming
- Metabolic flux analysis with stable-isotope tracers
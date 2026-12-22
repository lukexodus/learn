## Glycolysis

### Overview

Glycolysis (also called the Embden–Meyerhof–Parnas pathway) is a ten-reaction enzymatic pathway that converts one molecule of glucose (a six-carbon sugar, $C_6H_{12}O_6$) into two molecules of pyruvate (a three-carbon α-keto acid). It captures part of the released free energy as ATP and NADH.

- **Location:** cytosol in eukaryotes and prokaryotes (specialized organelles called glycosomes in trypanosomatids).
- **Oxygen requirement:** none. The pathway itself is anaerobic, and it operates in both aerobic and anaerobic cells.
- **Evolution:** nearly universal across all three domains of life. [Inference] This distribution suggests the pathway is very ancient and predates abundant atmospheric oxygen.
- **Biological roles:**
  - ATP production through substrate-level phosphorylation.
  - Reducing power (NADH) for downstream respiration or fermentation.
  - Carbon skeletons for biosynthesis (serine, alanine, glycerol-3-phosphate, ribose precursors via the pentose phosphate pathway, lipid backbones).
  - The only ATP source in cells lacking mitochondria, such as mature mammalian erythrocytes.

**Net reaction (per glucose):**

$$\text{Glucose} + 2\,NAD^+ + 2\,ADP + 2\,P_i \rightarrow 2\,\text{Pyruvate} + 2\,NADH + 2\,H^+ + 2\,ATP + 2\,H_2O$$

### Prerequisite Concepts (Refreshers)

- **ATP (adenosine triphosphate):** the main cellular energy currency. Hydrolysis of its terminal phosphate has a standard free energy change of about $-30.5\ kJ/mol$.
- **NAD⁺/NADH:** nicotinamide adenine dinucleotide, a soluble electron carrier. NAD⁺ accepts a hydride ion ($H^-$, two electrons plus one proton) to become NADH. Glycolysis can continue only if NADH is reoxidized to NAD⁺.
- **Substrate-level phosphorylation:** direct transfer of a phosphoryl group from a high-energy substrate to ADP, catalyzed by a kinase. It does not need a proton gradient or ATP synthase.
- **Free energy relationship:** actual free energy change depends on concentrations: $\Delta G = \Delta G^{\circ\prime} + RT\ln Q$, where $Q$ is the mass-action ratio. A reaction with positive $\Delta G^{\circ\prime}$ can proceed if $Q$ is kept low by the next reaction.
- **Phosphoryl group transfer potential:** the tendency of a phosphorylated compound to donate its phosphate group. Phosphoenolpyruvate (PEP) and 1,3-bisphosphoglycerate sit above ATP, which allows them to phosphorylate ADP.

### Pathway Diagram (Raw SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 760" width="680" height="760" font-family="Arial, Helvetica, sans-serif">
<rect width="680" height="760" fill="#ffffff" />
<text x="340" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">Glycolysis Pathway (svg_diagram)</text>
<line x1="50" y1="50" x2="50" y2="364" stroke="#2b6cb0" stroke-width="3" />
<line x1="50" y1="374" x2="50" y2="714" stroke="#2f855a" stroke-width="3" />
<text transform="translate(34,207) rotate(-90)" text-anchor="middle" font-size="12" fill="#2b6cb0">Preparatory phase (steps 1-5)</text>
<text transform="translate(34,544) rotate(-90)" text-anchor="middle" font-size="12" fill="#2f855a">Payoff phase (steps 6-10)</text>
<rect x="230" y="50" width="220" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="340" y="72" text-anchor="middle" font-size="13" fill="#1a202c">Glucose (C6)</text>
<rect x="230" y="120" width="220" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="340" y="142" text-anchor="middle" font-size="13" fill="#1a202c">Glucose 6-phosphate</text>
<rect x="230" y="190" width="220" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="340" y="212" text-anchor="middle" font-size="13" fill="#1a202c">Fructose 6-phosphate</text>
<rect x="230" y="260" width="220" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="340" y="282" text-anchor="middle" font-size="13" fill="#1a202c">Fructose 1,6-bisphosphate</text>
<rect x="230" y="330" width="220" height="34" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="340" y="352" text-anchor="middle" font-size="13" fill="#1a202c">DHAP ⇌ Glyceraldehyde 3-P</text>
<rect x="230" y="400" width="220" height="34" rx="6" fill="#e6f4ea" stroke="#2f855a" />
<text x="340" y="422" text-anchor="middle" font-size="13" fill="#1a202c">1,3-Bisphosphoglycerate</text>
<rect x="230" y="470" width="220" height="34" rx="6" fill="#e6f4ea" stroke="#2f855a" />
<text x="340" y="492" text-anchor="middle" font-size="13" fill="#1a202c">3-Phosphoglycerate</text>
<rect x="230" y="540" width="220" height="34" rx="6" fill="#e6f4ea" stroke="#2f855a" />
<text x="340" y="562" text-anchor="middle" font-size="13" fill="#1a202c">2-Phosphoglycerate</text>
<rect x="230" y="610" width="220" height="34" rx="6" fill="#e6f4ea" stroke="#2f855a" />
<text x="340" y="632" text-anchor="middle" font-size="13" fill="#1a202c">Phosphoenolpyruvate (PEP)</text>
<rect x="230" y="680" width="220" height="34" rx="6" fill="#e6f4ea" stroke="#2f855a" />
<text x="340" y="702" text-anchor="middle" font-size="13" fill="#1a202c">Pyruvate (C3)</text>
<line x1="340" y1="84" x2="340" y2="118" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="154" x2="340" y2="188" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="224" x2="340" y2="258" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="294" x2="340" y2="328" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="364" x2="340" y2="398" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="434" x2="340" y2="468" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="504" x2="340" y2="538" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="574" x2="340" y2="608" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="644" x2="340" y2="678" stroke="#4a5568" stroke-width="1.5" marker-end="url(#arr)" />
<text x="352" y="106" font-size="12" fill="#1a202c">1. Hexokinase / glucokinase</text>
<text x="352" y="176" font-size="12" fill="#1a202c">2. Phosphoglucose isomerase</text>
<text x="352" y="246" font-size="12" fill="#1a202c">3. Phosphofructokinase-1 (PFK-1)</text>
<text x="352" y="316" font-size="12" fill="#1a202c">4. Aldolase</text>
<text x="462" y="345" font-size="11" fill="#1a202c">5. Triose phosphate isomerase</text>
<text x="462" y="361" font-size="11" fill="#718096">(all later steps run twice)</text>
<text x="352" y="386" font-size="12" fill="#1a202c">6. GAPDH</text>
<text x="352" y="456" font-size="12" fill="#1a202c">7. Phosphoglycerate kinase</text>
<text x="352" y="526" font-size="12" fill="#1a202c">8. Phosphoglycerate mutase</text>
<text x="352" y="596" font-size="12" fill="#1a202c">9. Enolase</text>
<text x="352" y="666" font-size="12" fill="#1a202c">10. Pyruvate kinase</text>
<text x="328" y="106" text-anchor="end" font-size="12" fill="#c05621">ATP → ADP</text>
<text x="328" y="246" text-anchor="end" font-size="12" fill="#c05621">ATP → ADP</text>
<text x="328" y="386" text-anchor="end" font-size="12" fill="#6b46c1">NAD⁺ + Pi → NADH + H⁺</text>
<text x="328" y="456" text-anchor="end" font-size="12" fill="#c05621">ADP → ATP</text>
<text x="328" y="596" text-anchor="end" font-size="12" fill="#4a5568">− H₂O</text>
<text x="328" y="666" text-anchor="end" font-size="12" fill="#c05621">ADP → ATP</text>
</svg>

### Phase Summary

| Phase | Steps | Net ATP | Purpose |
| --- | --- | --- | --- |
| Preparatory (energy investment) | 1–5 | −2 ATP | Phosphorylate glucose twice, cleave the six-carbon sugar into two interconvertible triose phosphates |
| Payoff (energy conservation) | 6–10 | +4 ATP, +2 NADH | Oxidize glyceraldehyde 3-phosphate, generate ATP by substrate-level phosphorylation (counted per two trioses) |

### Step-by-Step Reactions

#### Step 1: Glucose → Glucose 6-phosphate (Hexokinase)

- **Reaction:** $\text{Glucose} + ATP \rightarrow \text{Glucose 6-phosphate} + ADP + H^+$
- **Enzyme class:** transferase (kinase), requires $Mg^{2+}$ (as the Mg-ATP complex).
- **Mechanism:** glucose binding induces a large conformational closure that excludes water from the active site, so the phosphoryl group is transferred to the C-6 hydroxyl and not to water (induced fit).
- **Significance:**
  - Traps glucose inside the cell because phosphorylated sugars are not substrates for GLUT transporters.
  - Maintains a concentration gradient for continued glucose uptake.
  - Essentially irreversible under cellular conditions.

#### Step 2: Glucose 6-phosphate ⇌ Fructose 6-phosphate (Phosphoglucose Isomerase)

- **Reaction:** aldose-to-ketose isomerization through an enediol intermediate (acid–base catalysis).
- **Significance:** converts the C-1 aldehyde into a C-2 ketone, creating a primary alcohol at C-1 that can be phosphorylated in step 3. Near-equilibrium and freely reversible.

#### Step 3: Fructose 6-phosphate → Fructose 1,6-bisphosphate (Phosphofructokinase-1, PFK-1)

- **Reaction:** $\text{F6P} + ATP \rightarrow \text{F1,6BP} + ADP + H^+$
- **Significance:** the main committed step and principal control point of glycolysis in most tissues. Essentially irreversible; the reverse reaction in gluconeogenesis uses fructose 1,6-bisphosphatase (FBPase-1).

#### Step 4: Fructose 1,6-bisphosphate ⇌ DHAP + Glyceraldehyde 3-phosphate (Aldolase)

- **Reaction:** reverse aldol cleavage between C-3 and C-4.
- **Mechanism (Class I aldolase, animals and plants):** a lysine residue forms a Schiff base (iminium) with the C-2 carbonyl, which stabilizes the carbanion after C–C cleavage.
- **Mechanism (Class II aldolase, many bacteria and fungi):** uses a $Zn^{2+}$ cofactor to polarize the carbonyl.
- **Thermodynamics:** the standard free energy is strongly positive ($\Delta G^{\circ\prime} \approx +23.8\ kJ/mol$), but the reaction operates near equilibrium in cells because product concentrations are kept low (see the worked example below).
- **Isozymes:** aldolase A (muscle), B (liver, kidney, intestine), C (brain).

#### Step 5: DHAP ⇌ Glyceraldehyde 3-phosphate (Triose Phosphate Isomerase, TPI)

- **Reaction:** ketose-to-aldose isomerization through an enediol(ate) intermediate; only glyceraldehyde 3-phosphate (GAP) continues down the pathway.
- **Significance:** TPI is considered a catalytically "perfect" enzyme because its rate approaches the diffusion limit. It ensures that all six carbons of glucose can be processed, so two GAP molecules are produced per glucose.

#### Step 6: GAP + NAD⁺ + Pi ⇌ 1,3-Bisphosphoglycerate + NADH + H⁺ (Glyceraldehyde 3-phosphate Dehydrogenase, GAPDH)

- **Mechanism:**
  1. The aldehyde of GAP is attacked by an active-site cysteine thiol to form a thiohemiacetal.
  2. Hydride transfer to enzyme-bound NAD⁺ yields a high-energy thioester.
  3. Inorganic phosphate attacks the thioester (phosphorolysis), releasing 1,3-bisphosphoglycerate (an acyl phosphate).
- **Significance:** the only oxidation step of glycolysis. The energy of aldehyde oxidation is conserved in the acyl-phosphate bond, which has a very high phosphoryl transfer potential.
- **Inhibitors:** iodoacetate alkylates the catalytic cysteine; arsenate substitutes for phosphate (see Clinical and Toxicological Relevance).

#### Step 7: 1,3-Bisphosphoglycerate + ADP ⇌ 3-Phosphoglycerate + ATP (Phosphoglycerate Kinase, PGK)

- **Significance:** the first substrate-level phosphorylation. Because two triose molecules are produced per glucose, this step produces 2 ATP and exactly recoups the 2 ATP invested in steps 1 and 3.
- **Thermodynamics:** its strong forward drive helps pull the unfavorable GAPDH reaction forward. The two reactions function as a coupled pair.

#### Step 8: 3-Phosphoglycerate ⇌ 2-Phosphoglycerate (Phosphoglycerate Mutase, PGM)

- **Mechanism (cofactor-dependent PGM, vertebrates):** the enzyme carries a phosphohistidine. It transfers its phosphate to C-2 of 3PG, producing 2,3-bisphosphoglycerate (2,3-BPG), then re-phosphorylates itself from C-3 of 2,3-BPG.
- **Note:** a cofactor-independent PGM (iPGM) exists in plants and many bacteria.

#### Step 9: 2-Phosphoglycerate ⇌ Phosphoenolpyruvate + H₂O (Enolase)

- **Reaction:** dehydration that creates the enol-phosphate PEP.
- **Cofactor:** requires $Mg^{2+}$ at two sites.
- **Significance:** redistributes energy within the molecule, converting a low-energy phosphate ester into one with a very high phosphoryl transfer potential. The hydrolysis of PEP has a $\Delta G^{\circ\prime}$ of about $-61.9\ kJ/mol$.
- **Inhibitor:** fluoride (in the presence of phosphate) inhibits enolase by forming a fluorophosphate–$Mg^{2+}$ complex at the active site.

#### Step 10: PEP + ADP → Pyruvate + ATP (Pyruvate Kinase, PK)

- **Mechanism:** phosphoryl transfer yields enolpyruvate, which rapidly tautomerizes to the keto form of pyruvate. The tautomerization is what makes this step so favorable.
- **Significance:** second substrate-level phosphorylation (2 ATP per glucose). Essentially irreversible; gluconeogenesis bypasses it through pyruvate carboxylase and PEP carboxykinase.

### Reaction Summary Table

Free-energy values are approximate textbook values for mammalian conditions and vary with tissue, temperature, pH, and metabolite concentrations. $\Delta G$ values are estimates for erythrocyte-like conditions.

| # | Enzyme | $\Delta G^{\circ\prime}$ (kJ/mol) | Approx. $\Delta G$ in cell (kJ/mol) | Type |
| --- | --- | --- | --- | --- |
| 1 | Hexokinase | −16.7 | ≈ −33 | Irreversible (regulated) |
| 2 | Phosphoglucose isomerase | +1.7 | ≈ −2.5 to 0 | Near-equilibrium |
| 3 | PFK-1 | −14.2 | ≈ −22 | Irreversible (regulated) |
| 4 | Aldolase | +23.8 | ≈ 0 | Near-equilibrium |
| 5 | Triose phosphate isomerase | +7.5 | ≈ 0 to +2.5 | Near-equilibrium |
| 6 | GAPDH | +6.3 | ≈ 0 | Near-equilibrium |
| 7 | Phosphoglycerate kinase | −18.8 | ≈ 0 | Near-equilibrium |
| 8 | Phosphoglycerate mutase | +4.4 | ≈ 0 | Near-equilibrium |
| 9 | Enolase | +7.5 | ≈ 0 | Near-equilibrium |
| 10 | Pyruvate kinase | −31.4 | ≈ −17 | Irreversible (regulated) |

**Key Points**

- Only three steps (hexokinase, PFK-1, pyruvate kinase) are far from equilibrium in cells. These are the regulated, effectively irreversible steps.
- The remaining seven reactions operate near equilibrium and are reversible, so they are shared with gluconeogenesis.
- A positive $\Delta G^{\circ\prime}$ does not prevent a step from occurring in cells. Substrate and product concentrations determine the real driving force.

### Energetics and Stoichiometry

**ATP accounting (per glucose):**

| Item | ATP | NADH |
| --- | --- | --- |
| Step 1 (hexokinase) | −1 |  |
| Step 3 (PFK-1) | −1 |  |
| Step 6 (GAPDH, ×2) |  | +2 |
| Step 7 (PGK, ×2) | +2 |  |
| Step 10 (PK, ×2) | +2 |  |
| **Net** | **+2** | **+2** |

**Overall free energy:** the oxidation of glucose to two pyruvate has $\Delta G^{\circ\prime} \approx -146\ kJ/mol$. Forming 2 ATP stores about $2 \times 30.5 = 61\ kJ/mol$, so the net $\Delta G^{\circ\prime}$ is roughly $-85\ kJ/mol$. This strongly negative value makes the overall pathway irreversible.

**Aerobic fate of the reducing equivalents:** cytosolic NADH cannot cross the inner mitochondrial membrane directly. It is reoxidized through shuttle systems:

- **Malate–aspartate shuttle** (liver, heart, kidney): delivers electrons as mitochondrial NADH, which yields about 2.5 ATP per NADH.
- **Glycerol 3-phosphate shuttle** (skeletal muscle, brain): delivers electrons to FADH₂ (via ubiquinone), which yields about 1.5 ATP per NADH.

Complete oxidation of one glucose in mitochondria is therefore estimated at about 30–32 ATP. Exact values depend on the P/O ratios, shuttle used, and proton leak, and are best treated as consensus estimates.

### Worked Examples

**Example 1: Why aldolase works despite a positive $\Delta G^{\circ\prime}$**

Calculate the actual free energy change at 310 K using illustrative erythrocyte-like concentrations: fructose 1,6-bisphosphate = 30 µM, DHAP = 140 µM, GAP = 19 µM (approximate values; real values vary with tissue and state).

$$Q = \frac{[DHAP][GAP]}{[F1{,}6BP]} = \frac{(140\times10^{-6})(19\times10^{-6})}{30\times10^{-6}} \approx 8.9\times10^{-5}\ M$$



$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q = 23.8 + (2.577)(\ln 8.9\times10^{-5}) \approx 23.8 - 24.0 \approx -0.25\ kJ/mol$$

```python
import math

R = 8.314e-3   # kJ/(mol*K)
T = 310.0      # K
dG0 = 23.8     # kJ/mol, aldolase standard free energy (pH 7)

fbp, dhap, gap = 30e-6, 140e-6, 19e-6  # molar, illustrative values
Q = (dhap * gap) / fbp
dG = dG0 + R * T * math.log(Q)
print(f"Q = {Q:.2e} M; dG = {dG:.2f} kJ/mol")
```

**Output**



```
Q = 8.87e-05 M; dG = -0.25 kJ/mol
```

**Conclusion:** the reaction is essentially at equilibrium. Rapid removal of GAP by GAPDH keeps $Q$ low and pulls the reaction forward.

**Example 2: Tracing glucose carbons with isotopes**

Label glucose at C-1 with ¹⁴C. Using the aldolase cleavage pattern (C-1 to C-3 become DHAP, C-4 to C-6 become GAP) and the TPI conversion, trace the label:

- DHAP carbon derived from glucose C-1 is its phosphorylated CH₂OP carbon. After isomerization to GAP, that carbon becomes C-3 of GAP.
- GAP C-3 becomes C-3 (the methyl carbon) of pyruvate.

**Result:** carbons are mapped as follows.

| Glucose carbons | Pyruvate carbon |
| --- | --- |
| C-1 and C-6 | C-3 (methyl) |
| C-2 and C-5 | C-2 (carbonyl) |
| C-3 and C-4 | C-1 (carboxyl) |

Consequently, one labeled glucose C-1 or C-6 yields a methyl-labeled pyruvate. This is a classic result used to verify the mechanism.

**Example 3: Spectrophotometric assay of glycolytic flux**

NADH absorbs at 340 nm ($\varepsilon = 6.22\ mM^{-1}cm^{-1}$), while NAD⁺ does not. In a pyruvate kinase assay coupled to lactate dehydrogenase (LDH), pyruvate produced by PK is reduced by LDH with NADH oxidation, so the absorbance decreases. If $\Delta A_{340} = -0.311/min$ in a 1 cm cuvette:

$$\text{rate} = \frac{0.311}{6.22} = 0.050\ mM/min = 50\ \mu M/min$$

### Regulation

Regulation occurs at three levels: allosteric and substrate control (seconds), covalent modification and hormones (minutes), and gene expression (hours).

#### Control of the three irreversible enzymes

| Enzyme | Inhibitors | Activators | Notes |
| --- | --- | --- | --- |
| Hexokinase (I–III) | Glucose 6-phosphate (product inhibition) |  | Low $K_m$ (≈ 0.02–0.1 mM) saturates at normal blood glucose |
| Glucokinase (hexokinase IV) | Glucokinase regulatory protein (GKRP, nuclear sequestration in liver) | High glucose, fructose 1-phosphate (releases from GKRP) | High $K_m$ (≈ 5–8 mM), sigmoidal kinetics, not inhibited by G6P; liver and pancreatic β-cells |
| PFK-1 | ATP, citrate, low pH ($H^+$) | AMP, ADP, fructose 2,6-bisphosphate (F2,6BP) | Main control point; F2,6BP is the most potent activator |
| Pyruvate kinase | ATP, alanine, PKA-phosphorylation (liver L-type) | Fructose 1,6-bisphosphate (feedforward) | Isoforms: L (liver), R (erythrocyte), M1 (muscle, brain), M2 (embryonic and proliferating cells) |

#### Hormonal control in the liver (PFK-2/FBPase-2)

Fructose 2,6-bisphosphate is synthesized and degraded by a single bifunctional enzyme with two activities, PFK-2 (kinase) and FBPase-2 (phosphatase).

```mermaid
flowchart TD
    Insulin["Insulin (fed state)"] --> Pase["Protein phosphatase"]
    Pase --> Dephos["PFK-2/FBPase-2 dephosphorylated"]
    Dephos --> PFK2on["PFK-2 active"]
    PFK2on --> F26up["Fructose 2,6-bisphosphate increases"]
    F26up --> PFK1on["PFK-1 activated: glycolysis up"]
    Glucagon["Glucagon (fasted state)"] --> cAMP["cAMP rises"]
    cAMP --> PKA["PKA activated"]
    PKA --> Phos["PFK-2/FBPase-2 phosphorylated"]
    Phos --> FBP2on["FBPase-2 active"]
    FBP2on --> F26down["Fructose 2,6-bisphosphate decreases"]
    F26down --> PFK1off["PFK-1 less active: gluconeogenesis favored"]
```

[Inference] In tissues such as heart and some cancer cells, the PFK-2 isoforms have different phosphorylation responses, so the direction of hormonal control is tissue dependent.

#### Allosteric control of PFK-1

```mermaid
flowchart LR
    ATP["High ATP"] -.->|"inhibits"| PFK1["PFK-1"]
    Citrate["Citrate"] -.->|"inhibits"| PFK1
    Proton["Low pH"] -.->|"inhibits"| PFK1
    AMP["AMP and ADP"] -->|"activates"| PFK1
    F26["Fructose 2,6-bisphosphate"] -->|"activates"| PFK1
    PFK1 --> Flux["Glycolytic flux"]
```

#### Transcriptional and long-term control

- **HIF-1α** (hypoxia-inducible factor) increases transcription of GLUT1, hexokinase II, PFK-1, aldolase, GAPDH, enolase, PKM, and LDHA under low oxygen.
- **ChREBP** and **SREBP-1c** (high glucose and insulin) induce liver glycolytic and lipogenic enzymes such as glucokinase and L-pyruvate kinase.
- **c-Myc** and oncogenic signaling (PI3K/Akt) upregulate glycolytic genes in many tumors.

#### Glucose uptake: GLUT transporters

| Transporter | Main tissues | Approx. $K_m$ for glucose | Notes |
| --- | --- | --- | --- |
| GLUT1 | Erythrocytes, brain endothelium, most cells | ≈ 1–3 mM | Basal uptake |
| GLUT2 | Liver, pancreatic β-cells, intestine, kidney | ≈ 15–20 mM | High capacity, glucose sensor |
| GLUT3 | Neurons | ≈ 1.4 mM | High affinity |
| GLUT4 | Skeletal muscle, heart, adipose | ≈ 5 mM | Insulin-regulated translocation |
| GLUT5 | Intestine, sperm | n/a (fructose) | Fructose transporter |

Intestinal and renal glucose absorption also uses sodium-glucose cotransporters (SGLT1, SGLT2), which are secondary active transporters.

### Fates of Pyruvate

The fate of pyruvate depends on oxygen availability, tissue type, and organism. Fermentation regenerates NAD⁺ so glycolysis can continue when respiration is not available.

```mermaid
flowchart TD
    Glc["Glucose"] --> Pyr["Pyruvate + NADH"]
    Pyr -->|"O2 available, mitochondria"| AcCoA["Acetyl-CoA via pyruvate dehydrogenase complex"]
    AcCoA --> TCA["Citric acid cycle and oxidative phosphorylation"]
    Pyr -->|"Anaerobic muscle, erythrocytes, many bacteria"| Lac["Lactate via lactate dehydrogenase"]
    Pyr -->|"Yeast, some bacteria"| Acet["Acetaldehyde via pyruvate decarboxylase with TPP"]
    Acet --> EtOH["Ethanol via alcohol dehydrogenase"]
    Pyr -->|"Gluconeogenesis, anaplerosis"| OAA["Oxaloacetate via pyruvate carboxylase"]
    Pyr -->|"Transamination"| Ala["Alanine via alanine aminotransferase"]
```

| Pathway | Enzyme | NAD⁺ regenerated? | Context |
| --- | --- | --- | --- |
| Lactic acid fermentation | Lactate dehydrogenase (LDH) | Yes: NADH + pyruvate → NAD⁺ + lactate | Working muscle, erythrocytes, lactic acid bacteria |
| Alcoholic fermentation | Pyruvate decarboxylase (TPP-dependent) then alcohol dehydrogenase | Yes (second step) | Yeast, some plants under anoxia |
| Aerobic oxidation | Pyruvate dehydrogenase complex | NADH reoxidized via respiratory chain | Most aerobic eukaryotic cells |

**Related physiological concepts:**

- **Cori cycle:** lactate from muscle is exported, converted to glucose in the liver by gluconeogenesis, and returned through the blood.
- **Pasteur effect:** glycolytic rate drops when oxygen is available because of higher ATP and citrate levels that inhibit PFK-1.
- **Crabtree effect:** some yeasts ferment glucose to ethanol even in the presence of oxygen when glucose is abundant.
- **Warburg effect:** many tumor cells show high glucose uptake and lactate production even when oxygen is available (aerobic glycolysis).

### Alternative Entry Points

Other carbohydrates enter glycolysis at specific intermediates:

| Substrate | Route into glycolysis |
| --- | --- |
| Glycogen | Glycogen phosphorylase → glucose 1-phosphate → (phosphoglucomutase) → glucose 6-phosphate. Phosphorolysis saves one ATP, so muscle glycogen yields a net 3 ATP per glucosyl unit. |
| Fructose (liver) | Fructokinase → fructose 1-phosphate → aldolase B → DHAP + glyceraldehyde; glyceraldehyde is phosphorylated by triose kinase to GAP. Bypasses PFK-1, so it is not subject to PFK-1 regulation. |
| Fructose (muscle, adipose) | Hexokinase → fructose 6-phosphate |
| Galactose | Leloir pathway: galactokinase → galactose 1-phosphate → UDP-glucose exchange (GALT) → glucose 1-phosphate |
| Mannose | Hexokinase → mannose 6-phosphate → phosphomannose isomerase → fructose 6-phosphate |
| Glycerol (from triacylglycerol) | Glycerol kinase → glycerol 3-phosphate → glycerol 3-phosphate dehydrogenase → DHAP |

### Pathway Variants Across Organisms

| Variant | Organisms | Key differences |
| --- | --- | --- |
| Embden–Meyerhof–Parnas (classical) | Most eukaryotes and many bacteria | The ten-step pathway described above |
| Entner–Doudoroff | *Pseudomonas*, *Zymomonas*, some archaea and other bacteria | 6-phosphogluconate dehydratase and KDPG aldolase; net 1 ATP, 1 NADH, 1 NADPH per glucose |
| Phosphoketolase (heterolactic fermentation) | Some lactic acid bacteria, *Bifidobacterium* | Pentose phosphate–derived; produces lactate plus ethanol or acetate |
| Modified archaeal pathways | Hyperthermophilic archaea | ADP-dependent kinases and ferredoxin-linked GAP oxidoreductase replace some classical enzymes |
| PPi-dependent PFK | Plants, some bacteria and protists | Pyrophosphate (PPi) replaces ATP in step 3; reversible |
| Compartmentalized glycolysis | Trypanosomatids | First seven steps occur in peroxisome-like glycosomes |

### Clinical and Toxicological Relevance

- **Pyruvate kinase deficiency (PKLR mutations):** the most common glycolytic enzyme defect causing hemolytic anemia. Erythrocytes depend entirely on glycolysis, so reduced ATP impairs membrane ion pumps and cell integrity.
- **Phosphofructokinase deficiency (Tarui disease, GSD VII):** muscle PFK-M deficiency causes exercise intolerance and cramps.
- **Aldolase B deficiency (hereditary fructose intolerance):** fructose 1-phosphate accumulates, trapping phosphate and causing hypoglycemia and liver injury after fructose ingestion.
- **Triose phosphate isomerase deficiency:** a rare, severe disorder with hemolytic anemia and neurological degeneration.
- **GCK mutations:** glucokinase is the pancreatic glucose sensor. Inactivating mutations cause MODY2 (maturity-onset diabetes of the young type 2), and activating mutations cause hyperinsulinemic hypoglycemia. Small-molecule glucokinase activators have been developed as antidiabetic drug candidates.
- **Arsenate toxicity:** arsenate replaces phosphate in the GAPDH reaction, producing 1-arseno-3-phosphoglycerate, which hydrolyzes spontaneously. Glycolysis continues, but the ATP-generating step (PGK) is bypassed.
- **Fluoride:** inhibits enolase; sodium fluoride is added to blood glucose collection tubes to prevent ongoing glycolysis in the sample.
- **Iodoacetate:** irreversibly alkylates the catalytic cysteine of GAPDH.
- **Cancer imaging and therapy:** ¹⁸F-fluorodeoxyglucose (FDG) is phosphorylated by hexokinase but cannot proceed further, so it accumulates in glucose-avid tumors and is detected by PET scanning. 2-Deoxyglucose (2-DG) acts as a competitive inhibitor of glycolysis.
- **Lactic acidosis:** impaired oxygen delivery or mitochondrial function increases lactate production and decreases blood pH.

**Key Points**

- Many glycolytic enzyme disorders show up first in erythrocytes and muscle, the tissues most dependent on glycolytic ATP.
- Tissue-specific isozymes (hexokinase/glucokinase, aldolase A/B/C, pyruvate kinase L/R/M1/M2) explain why defects often have restricted clinical presentations.

### Experimental Approaches

- **Coupled enzyme assays:** link a glycolytic reaction to NADH/NADPH oxidation or production, monitored at 340 nm.
- **Radiolabel and stable isotope tracing:** ¹⁴C- or ¹³C-labeled glucose (for example [1,2-¹³C₂]glucose) followed by mass spectrometry or NMR to quantify flux through glycolysis versus the pentose phosphate pathway.
- **Extracellular flux analysis:** instruments such as the Seahorse analyzer measure extracellular acidification rate (ECAR) as a proxy for lactate-driven glycolytic flux. [Inference] ECAR can also include CO₂-derived acidification, so interpretation requires controls.
- **Fluorescent glucose analogs:** 2-NBDG for uptake measurements.
- **Metabolomics:** LC-MS quantification of intermediates to identify bottlenecks and compute mass-action ratios.
- **Genetic and pharmacological perturbation:** knockdown of PFKFB3 or PKM2, 2-DG treatment, and glucose-deprivation experiments.

### Common Misconceptions

- **"Glycolysis requires oxygen."** It does not. It produces ATP anaerobically, though NAD⁺ regeneration afterward depends on either fermentation or respiration.
- **"Glycolysis makes 4 ATP."** It makes 4 ATP gross and 2 ATP net after accounting for the investment in steps 1 and 3.
- **"Lactate is a dead-end waste product."** Lactate is exported and used as a fuel and gluconeogenic precursor by other tissues (heart, liver, brain).
- **"A positive $\Delta G^{\circ\prime}$ means a reaction cannot proceed."** Standard free energy is defined at 1 M concentrations. Real reaction direction depends on $\Delta G$, which incorporates the actual mass-action ratio.
- **"Glycolysis is simply reversed in gluconeogenesis."** Three steps (1, 3, 10) are bypassed using different enzymes (glucose 6-phosphatase, FBPase-1, and the pyruvate carboxylase/PEPCK pair).

### Summary

**Conclusion:** glycolysis converts glucose to pyruvate in ten cytosolic steps, with a net yield of 2 ATP and 2 NADH per glucose. Its three irreversible steps (hexokinase, PFK-1, pyruvate kinase) are the sites of tight allosteric, hormonal, and transcriptional regulation. Pyruvate then enters either mitochondrial oxidation or a fermentation pathway, according to oxygen availability and cell type. Defects, hijacking (the Warburg effect), and pharmacological targeting of this pathway have major consequences for human health.

**Related Topics**

- Pyruvate dehydrogenase complex and link reaction
- Citric acid cycle
- Oxidative phosphorylation and the electron transport chain
- Lactic acid and alcoholic fermentation
- Gluconeogenesis and the Cori cycle
- Pentose phosphate pathway
- Glycogen metabolism
- Fructose and galactose metabolism
- Allosteric regulation and enzyme kinetics
- Insulin and glucagon signaling
- Metabolic reprogramming in cancer (Warburg effect)
- Inborn errors of carbohydrate metabolism
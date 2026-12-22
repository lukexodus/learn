## Oxidation and Reduction

### Introduction

Oxidation and reduction (redox) reactions transfer electrons from one chemical species to another. Nearly all energy conversion in living systems depends on them. Cells extract energy from food molecules by oxidizing them, store energy by reducing carbon in photosynthesis, and use the same chemistry to synthesize biomolecules, detoxify compounds, signal, and defend against pathogens.

Oxidation and reduction always occur together. The species that loses electrons (is oxidized) is the **reducing agent** (reductant). The species that gains electrons (is reduced) is the **oxidizing agent** (oxidant).

### Core Definitions

| Perspective | Oxidation | Reduction |
| --- | --- | --- |
| Electron transfer | Loss of electrons | Gain of electrons |
| Oxidation number | Increase | Decrease |
| Organic/biochemical view | Gain of O, or loss of H (often as H⁺ + e⁻ or hydride H⁻) | Gain of H, or loss of O |
| Carbon bonding view | More C–O (or C=O) bonds, fewer C–H bonds | More C–H bonds, fewer C–O bonds |

The mnemonic **OIL RIG** (Oxidation Is Loss, Reduction Is Gain) summarizes the electron view.

A general redox reaction is the sum of two half-reactions:

$$A_{red} \rightarrow A_{ox} + ne^{-} \qquad B_{ox} + ne^{-} \rightarrow B_{red}$$



$$A_{red} + B_{ox} \rightarrow A_{ox} + B_{red}$$

Here $A_{red}$ is the reducing agent (it is oxidized) and $B_{ox}$ is the oxidizing agent (it is reduced). A pair such as $A_{ox}/A_{red}$ is a **redox couple** (conjugate pair).

### Oxidation Numbers in Biological Molecules

Oxidation numbers track electron "ownership" by assigning each bond's electrons to the more electronegative atom. Common rules:

- Free elements are 0.
- Hydrogen is +1 (except in metal hydrides and hydride carriers, where it is −1).
- Oxygen is −2 (except in peroxides, where it is −1).
- The sum of oxidation numbers equals the net charge of the species.

**Example: the oxidation ladder of carbon**

| Compound | Formula | Oxidation number of carbon |
| --- | --- | --- |
| Methane | $CH_4$ | −4 |
| Methanol | $CH_3OH$ | −2 |
| Formaldehyde | $HCHO$ | 0 |
| Formic acid | $HCOOH$ | +2 |
| Carbon dioxide | $CO_2$ | +4 |

For molecules with several carbons, each carbon has its own oxidation number:

| Molecule | Carbon (position) | Oxidation number |
| --- | --- | --- |
| Ethanol | $CH_3$ | −3 |
| Ethanol | $CH_2OH$ | −1 |
| Acetaldehyde | $CH_3$ | −3 |
| Acetaldehyde | $CHO$ | +1 |
| Acetate | $CH_3$ | −3 |
| Acetate | $COO^-$ | +3 |
| Pyruvate | $C=O$ (C2) | +2 |
| Lactate | $CHOH$ (C2) | 0 |

Converting ethanol to acetaldehyde to acetate is a stepwise oxidation of one carbon, from −1 to +1 to +3. Converting pyruvate to lactate reduces C2 from +2 to 0.

### Redox Chemistry of Carbon and Energy Content

Biological fuels differ in how reduced they are:

- **Glucose** ($C_6H_{12}O_6$): the 12 H atoms contribute +12 and the 6 O atoms contribute −12, so the average carbon oxidation number is 0.
- **Palmitic acid** ($C_{16}H_{32}O_2$): the 32 H atoms contribute +32 and the 2 O atoms contribute −4, so the carbons sum to −28, an average of −1.75.

Fatty acids are more reduced than carbohydrates, so complete oxidation releases more energy per gram. The standard values are about 9 kcal/g for fat and about 4 kcal/g for carbohydrate.

The overall oxidation of glucose in aerobic respiration is:

$$C_6H_{12}O_6 + 6O_2 \rightarrow 6CO_2 + 6H_2O$$

with $\Delta G^{\circ\prime} \approx -2840\ \text{kJ/mol}$. Carbon is oxidized (average 0 to +4) and oxygen is reduced (0 to −2). Photosynthesis runs the reverse overall transformation, using light energy to oxidize water and reduce $CO_2$.

### Mechanisms of Biological Electron Transfer

Free electrons do not exist in solution, so cells transfer electrons through four main mechanisms:

1. **Direct electron transfer**: e.g., $Fe^{3+} + e^- \rightarrow Fe^{2+}$ in cytochromes, Fe–S clusters, and copper centers.
2. **Hydrogen atom transfer** ($e^- + H^+$): common for quinones and flavin radicals.
3. **Hydride transfer** ($:H^-$, two electrons plus a proton): characteristic of NAD⁺/NADH and NADP⁺/NADPH at the C4 position of the nicotinamide ring. Dehydrogenases are stereospecific for which face of the ring accepts or donates the hydride.
4. **Direct combination with oxygen**: oxygenases incorporate O atoms into substrates (e.g., hydroxylation).

**Proton-coupled electron transfer (PCET).** Many biological redox couples exchange both electrons and protons, so their reduction potentials depend on pH. At 25 °C, for $m$ protons and $n$ electrons:

$$\frac{\partial E}{\partial \text{pH}} \approx -0.0592\,\frac{m}{n}\ \text{V per pH unit}$$

For $O_2/H_2O$, $E^{\circ}=+1.229\ \text{V}$ at pH 0 becomes about +0.816 V at pH 7, since $1.229 - 0.0592 \times 7 \approx 0.815$.

Flavins and quinones can accept electrons one at a time through stable semiquinone radical intermediates. This lets them couple two-electron donors such as NADH to one-electron acceptors such as Fe–S clusters and cytochromes.

### Major Biological Redox Carriers

| Carrier | Oxidized ⇌ Reduced | Electrons / Protons | Typical role | Approx. $E^{\circ\prime}$ (V) |
| --- | --- | --- | --- | --- |
| NAD⁺/NADH | $NAD^+ + H^+ + 2e^- \rightleftharpoons NADH$ | 2 e⁻ (hydride), 1 H⁺ | Catabolism, ETC input | −0.320 |
| NADP⁺/NADPH | $NADP^+ + H^+ + 2e^- \rightleftharpoons NADPH$ | 2 e⁻ (hydride), 1 H⁺ | Biosynthesis, antioxidant defense | −0.324 |
| FAD/FADH₂ (free) | $FAD + 2H^+ + 2e^- \rightleftharpoons FADH_2$ | 2 e⁻, 2 H⁺ | Dehydrogenases, Complex II | −0.219 (protein-bound values vary widely) |
| Ubiquinone (Q/QH₂) | $Q + 2H^+ + 2e^- \rightleftharpoons QH_2$ | 2 e⁻, 2 H⁺ | Mobile membrane carrier | +0.045 |
| Cytochrome c | $Fe^{3+} + e^- \rightleftharpoons Fe^{2+}$ | 1 e⁻ | Electron shuttle, Complex III to IV | +0.254 |
| Fe–S clusters | Fe³⁺/Fe²⁺ (cluster-dependent) | 1 e⁻ | ETC, ferredoxins, many enzymes | Roughly −0.4 to +0.3 |
| Ferredoxin (plant-type) | $Fd_{ox} + e^- \rightleftharpoons Fd_{red}$ | 1 e⁻ | Photosynthesis, nitrogen metabolism | About −0.43 |
| Glutathione | $GSSG + 2H^+ + 2e^- \rightleftharpoons 2GSH$ | 2 e⁻ total | Antioxidant, thiol buffer | About −0.23 |
| Ascorbate (vitamin C) | Dehydroascorbate/ascorbate | 2 e⁻ (stepwise, 1 e⁻ each) | Antioxidant, cofactor | About +0.06 |

Values vary with temperature, pH, ionic strength, and protein environment.

### Oxidoreductase Enzymes

Enzymes that catalyze redox reactions are **oxidoreductases** (EC class 1).

| Type | Function | Examples |
| --- | --- | --- |
| Dehydrogenases | Remove H (as hydride or H atoms) from a substrate and pass it to NAD(P)⁺, FAD, or FMN | Lactate dehydrogenase, alcohol dehydrogenase, glyceraldehyde-3-phosphate dehydrogenase, succinate dehydrogenase |
| Oxidases | Use $O_2$ as the electron acceptor, forming $H_2O_2$ or $H_2O$ | Cytochrome c oxidase (forms $H_2O$), glucose oxidase and xanthine oxidase (form $H_2O_2$) |
| Oxygenases | Incorporate oxygen into the substrate | Cytochrome P450 (monooxygenase), catechol dioxygenase |
| Reductases | Reduce substrates, typically using NAD(P)H | Glutathione reductase, dihydrofolate reductase, ribonucleotide reductase, HMG-CoA reductase |
| Peroxidases | Use $H_2O_2$ or organic peroxides as oxidant | Glutathione peroxidase, peroxiredoxins |
| Catalase | Dismutes hydrogen peroxide | $2H_2O_2 \rightarrow 2H_2O + O_2$ |
| Superoxide dismutases | Dismute superoxide | SOD1 (Cu/Zn, cytosol), SOD2 (Mn, mitochondria), SOD3 (extracellular) |

Ribonucleotide reductase links redox chemistry to heredity. It reduces the 2′-hydroxyl of ribonucleotides to make deoxyribonucleotides for DNA synthesis.

### Thermodynamics of Redox Reactions

#### Standard Reduction Potentials

The **standard reduction potential** $E^{\circ}$ measures a couple's tendency to gain electrons relative to the hydrogen electrode (1 M reactants, 1 atm gas, 25 °C, pH 0). Biochemists use the **biological standard** $E^{\circ\prime}$, defined at pH 7.

- A more **negative** $E^{\circ\prime}$ means a stronger reducing agent (a better electron donor).
- A more **positive** $E^{\circ\prime}$ means a stronger oxidizing agent (a better electron acceptor).

Electrons flow spontaneously from a couple with a lower (more negative) potential to one with a higher (more positive) potential. Reduction potentials are intensive properties, so they are not multiplied by stoichiometric coefficients when half-reactions are combined.

| Half-reaction (reduction) | $E^{\circ\prime}$ (V) |
| --- | --- |
| $\tfrac{1}{2}O_2 + 2H^+ + 2e^- \rightarrow H_2O$ | +0.816 |
| Cytochrome a₃ ($Fe^{3+} + e^- \rightarrow Fe^{2+}$) | +0.385 |
| Cytochrome c ($Fe^{3+} + e^- \rightarrow Fe^{2+}$) | +0.254 |
| Ubiquinone + $2H^+ + 2e^-$ → ubiquinol | +0.045 |
| Fumarate + $2H^+ + 2e^-$ → succinate | +0.031 |
| Oxaloacetate + $2H^+ + 2e^-$ → malate | −0.166 |
| Pyruvate + $2H^+ + 2e^-$ → lactate | −0.185 |
| Acetaldehyde + $2H^+ + 2e^-$ → ethanol | −0.197 |
| $FAD + 2H^+ + 2e^- \rightarrow FADH_2$ (free) | −0.219 |
| $GSSG + 2H^+ + 2e^- \rightarrow 2GSH$ | −0.23 |
| $NAD^+ + H^+ + 2e^- \rightarrow NADH$ | −0.320 |
| $NADP^+ + H^+ + 2e^- \rightarrow NADPH$ | −0.324 |
| $2H^+ + 2e^- \rightarrow H_2$ | −0.414 |
| Ferredoxin (oxidized + $e^-$) | About −0.43 |

#### Relating Potential to Free Energy

For a reaction in which an electron acceptor couple and an electron donor couple are combined:

$$\Delta E^{\circ\prime} = E^{\circ\prime}_{\text{acceptor}} - E^{\circ\prime}_{\text{donor}}$$



$$\Delta G^{\circ\prime} = -nF\,\Delta E^{\circ\prime}$$



$$\Delta G^{\circ\prime} = -RT\ln K'_{eq}$$

Here $n$ is the number of electrons transferred, $F = 96.485\ \text{kJ·V}^{-1}\text{·mol}^{-1}$ is the Faraday constant, $R = 8.314\ \text{J·mol}^{-1}\text{·K}^{-1}$, and $T$ is the absolute temperature. A positive $\Delta E^{\circ\prime}$ gives a negative $\Delta G^{\circ\prime}$, so the reaction is thermodynamically favorable under standard conditions.

#### The Nernst Equation (Non-Standard Conditions)

$$E = E^{\circ\prime} + \frac{RT}{nF}\ln\frac{[\text{ox}]}{[\text{red}]}$$

At 25 °C, $RT/F \approx 0.0257\ \text{V}$; at 37 °C, $RT/F \approx 0.0267\ \text{V}$.

**Example: NADH oxidation by oxygen**

$$\Delta E^{\circ\prime} = 0.816 - (-0.320) = 1.136\ \text{V}$$



$$\Delta G^{\circ\prime} = -2(96.485)(1.136) \approx -219\ \text{kJ/mol}$$

**Example: why an unfavorable standard reaction proceeds in cells.** Malate dehydrogenase catalyzes malate + NAD⁺ → oxaloacetate + NADH + H⁺.

$$\Delta E^{\circ\prime} = -0.320 - (-0.166) = -0.154\ \text{V}$$



$$\Delta G^{\circ\prime} = -2(96.485)(-0.154) \approx +29.7\ \text{kJ/mol}$$

The reaction is unfavorable at standard conditions. In cells it proceeds forward because oxaloacetate is consumed rapidly by the next pathway step, which keeps its concentration very low. Actual free energy depends on actual concentrations, not standard states.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" width="760" height="470" role="img" aria-labelledby="tower-title">
<title id="tower-title">Biological Redox Tower (svg_diagram)</title>
<rect width="760" height="470" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Biological Redox Tower (svg_diagram)</text>
<text x="330" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Stronger reducing agent (more negative E°′)</text>
<line x1="330" y1="60" x2="330" y2="400" stroke="#333333" stroke-width="2" />
<text x="330" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Stronger oxidizing agent (more positive E°′)</text>
<line x1="120" y1="75" x2="120" y2="385" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text transform="translate(98 230) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Spontaneous electron flow</text>
<circle cx="330" cy="65" r="5" fill="#8e44ad" />
<text x="345" y="69" font-family="Arial, sans-serif" font-size="13" fill="#111111">Ferredoxin (ox/red) −0.432 V</text>
<circle cx="330" cy="94" r="5" fill="#2980b9" />
<text x="345" y="98" font-family="Arial, sans-serif" font-size="13" fill="#111111">NAD⁺/NADH −0.320 V</text>
<circle cx="330" cy="120" r="5" fill="#27ae60" />
<text x="345" y="124" font-family="Arial, sans-serif" font-size="13" fill="#111111">FAD/FADH₂ (free) −0.219 V</text>
<circle cx="330" cy="190" r="5" fill="#e67e22" />
<text x="345" y="194" font-family="Arial, sans-serif" font-size="13" fill="#111111">Ubiquinone/ubiquinol +0.045 V</text>
<circle cx="330" cy="244" r="5" fill="#c0392b" />
<text x="345" y="248" font-family="Arial, sans-serif" font-size="13" fill="#111111">Cytochrome c (Fe³⁺/Fe²⁺) +0.254 V</text>
<circle cx="330" cy="278" r="5" fill="#c0392b" />
<text x="345" y="282" font-family="Arial, sans-serif" font-size="13" fill="#111111">Cytochrome a₃ (Fe³⁺/Fe²⁺) +0.385 V</text>
<circle cx="330" cy="391" r="5" fill="#16a085" />
<text x="345" y="395" font-family="Arial, sans-serif" font-size="13" fill="#111111">O₂/H₂O +0.816 V</text>
<line x1="580" y1="94" x2="660" y2="94" stroke="#888888" stroke-width="1" stroke-dasharray="4 3" />
<line x1="580" y1="391" x2="660" y2="391" stroke="#888888" stroke-width="1" stroke-dasharray="4 3" />
<line x1="660" y1="96" x2="660" y2="389" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<text transform="translate(690 242) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">NADH → O₂: ΔE°′ = 1.136 V</text>
<text x="380" y="452" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Electrons flow from couples higher on the tower (more negative) to couples lower on it (more positive).</text>
</svg>

### Redox Reactions in Core Metabolism

#### Glycolysis and Fermentation

Glyceraldehyde-3-phosphate dehydrogenase oxidizes the aldehyde carbon of glyceraldehyde-3-phosphate (G3P) to an acyl phosphate while reducing NAD⁺:

$$\text{G3P} + NAD^+ + P_i \rightarrow \text{1,3-bisphosphoglycerate} + NADH + H^+$$

Each glucose yields 2 NADH in glycolysis. For glycolysis to continue, NADH must be reoxidized back to NAD⁺:

- **Aerobic conditions**: NADH is oxidized by the electron transport chain (directly or via shuttles).
- **Lactic acid fermentation**: $\text{pyruvate} + NADH + H^+ \rightarrow \text{lactate} + NAD^+$ (lactate dehydrogenase).
- **Alcoholic fermentation**: pyruvate is decarboxylated to acetaldehyde, which is then reduced: $\text{acetaldehyde} + NADH + H^+ \rightarrow \text{ethanol} + NAD^+$ (alcohol dehydrogenase).

Fermentation is redox-balanced. Glucose → 2 lactate involves no net change in the average oxidation state of the carbon.

#### Pyruvate Oxidation and the Citric Acid Cycle

The pyruvate dehydrogenase complex performs an oxidative decarboxylation:

$$\text{pyruvate} + CoA + NAD^+ \rightarrow \text{acetyl-CoA} + CO_2 + NADH + H^+$$

Each turn of the citric acid cycle oxidizes the two carbons of an acetyl group to $CO_2$ and generates 3 NADH, 1 FADH₂, and 1 GTP/ATP. The redox steps are catalyzed by isocitrate dehydrogenase (NAD⁺), α-ketoglutarate dehydrogenase (NAD⁺), succinate dehydrogenase (FAD), and malate dehydrogenase (NAD⁺).

#### Fatty Acid β-Oxidation

Each round of β-oxidation includes an FAD-dependent step (acyl-CoA dehydrogenase) and an NAD⁺-dependent step (3-hydroxyacyl-CoA dehydrogenase), producing 1 FADH₂ and 1 NADH plus one acetyl-CoA. Palmitoyl-CoA (C16) undergoes 7 rounds, yielding 7 FADH₂, 7 NADH, and 8 acetyl-CoA.

#### Oxidative Phosphorylation

Reduced carriers deliver electrons to the mitochondrial electron transport chain (ETC) in the inner mitochondrial membrane. Electron flow down the potential gradient powers proton pumping, and the proton-motive force drives ATP synthase.

```mermaid
flowchart LR
    NADH["NADH"] -->|"2 e-"| CI["Complex I (NADH:ubiquinone oxidoreductase)"]
    SUCC["Succinate"] -->|"2 e-"| CII["Complex II (succinate dehydrogenase, FAD)"]
    CI --> Q["Ubiquinone pool (Q / QH2)"]
    CII --> Q
    Q --> CIII["Complex III (cytochrome bc1)"]
    CIII --> CYTC["Cytochrome c"]
    CYTC --> CIV["Complex IV (cytochrome c oxidase)"]
    CIV -->|"4 e- + 4 H+"| O2["O2 reduced to 2 H2O"]
    CI -.->|"4 H+ pumped"| PMF["Proton-motive force"]
    CIII -.->|"4 H+ pumped"| PMF
    CIV -.->|"2 H+ pumped per 2 e-"| PMF
    PMF --> ATPS["ATP synthase"]
```

| Complex | Electron donor → acceptor | Redox centers | Protons pumped per 2 e⁻ |
| --- | --- | --- | --- |
| I | NADH → ubiquinone | FMN, Fe–S clusters | 4 |
| II | Succinate → ubiquinone | FAD, Fe–S clusters, heme b | 0 |
| III | Ubiquinol → cytochrome c (Q cycle) | Hemes b and c₁, Rieske Fe–S | 4 (net, via Q cycle) |
| IV | Cytochrome c → $O_2$ | Cu_A, heme a, heme a₃–Cu_B | 2 |

Oxidizing one NADH moves electrons through Complexes I, III, and IV, pumping about 10 H⁺ per 2 electrons. Commonly used consensus yields are about 2.5 ATP per NADH and about 1.5 ATP per FADH₂, though exact stoichiometries depend on the ATP synthase c-ring size and ion transport costs, so these are approximate values.

#### Pentose Phosphate Pathway

The oxidative phase generates NADPH:

$$\text{G6P} + NADP^+ \rightarrow \text{6-phosphogluconolactone} + NADPH + H^+$$



$$\text{6-phosphogluconate} + NADP^+ \rightarrow \text{ribulose-5-phosphate} + CO_2 + NADPH + H^+$$

Each glucose-6-phosphate entering the oxidative phase yields 2 NADPH, which are used for fatty acid and steroid synthesis, glutathione reduction, and other reductive biosynthesis.

#### Photosynthesis

Photosynthesis separates oxidation and reduction between light-dependent and light-independent reactions:

- **Light reactions**: Water is oxidized ($2H_2O \rightarrow O_2 + 4H^+ + 4e^-$) by photosystem II. Light energy drives electrons uphill through photosystem I to reduce $NADP^+$ to NADPH.
- **Calvin cycle**: NADPH reduces carbon. For example, $\text{1,3-bisphosphoglycerate} + NADPH \rightarrow \text{G3P} + NADP^+ + P_i$.
- **Overall**: $6CO_2 + 6H_2O \xrightarrow{\text{light}} C_6H_{12}O_6 + 6O_2$. Carbon goes from +4 to an average of 0 (reduced) and oxygen from −2 to 0 (oxidized).

#### Alternative Electron Acceptors and Lithotrophy

Many prokaryotes use acceptors other than $O_2$: nitrate ($NO_3^- \rightarrow NO_2^- \rightarrow N_2$), sulfate ($SO_4^{2-} \rightarrow H_2S$), $Fe^{3+}$, fumarate, and $CO_2$ (methanogens form $CH_4$). Chemolithotrophs oxidize inorganic donors such as $H_2$, $H_2S$, $NH_4^+$, and $Fe^{2+}$. Nitrogenase performs a highly reductive process:

$$N_2 + 8H^+ + 8e^- + 16\,ATP \rightarrow 2NH_3 + H_2 + 16\,ADP + 16\,P_i$$

### Redox Balance and Compartmentalization

Cells maintain distinct redox pools:

- **NAD⁺/NADH** is kept relatively oxidized (high ratio of free NAD⁺ to NADH) so that it can accept electrons from catabolic reactions. Free cytosolic ratios are often estimated near several hundred to one, and mitochondrial matrix ratios are lower (on the order of 10:1). Estimates vary by cell type and measurement method.
- **NADPH/NADP⁺** is kept relatively reduced so that it can donate electrons for biosynthesis and antioxidant systems.
- **GSH/GSSG** is kept strongly reduced (typically more than 100:1 in the cytosol), which sets a negative cellular redox potential.

Because the inner mitochondrial membrane is impermeable to NADH, cytosolic reducing equivalents enter mitochondria via shuttles:

- **Malate–aspartate shuttle**: transfers reducing equivalents to matrix NADH (~2.5 ATP per NADH equivalent).
- **Glycerol-3-phosphate shuttle**: transfers reducing equivalents to ubiquinone via FAD (~1.5 ATP per NADH equivalent).

**Example: ATP yield from the redox carriers of glucose**

- Glycolysis: 2 NADH (cytosolic)
- Pyruvate dehydrogenase: 2 NADH
- Citric acid cycle: 6 NADH + 2 FADH₂
- Total: 10 NADH + 2 FADH₂

$$10(2.5) + 2(1.5) = 28\ \text{ATP (oxidative)}$$

Adding 4 ATP from substrate-level phosphorylation gives 32 ATP; using the glycerol-3-phosphate shuttle for cytosolic NADH reduces this to about 30. The commonly cited range is 30–32 ATP per glucose.

**Example: ATP yield from palmitate (C16)**

- β-oxidation: 7 NADH + 7 FADH₂ + 8 acetyl-CoA
- Citric acid cycle (8 acetyl-CoA): 24 NADH + 8 FADH₂ + 8 GTP
- Totals: 31 NADH, 15 FADH₂, 8 GTP

$$31(2.5) + 15(1.5) + 8 = 108\ \text{ATP}$$

Subtracting 2 ATP equivalents for fatty acid activation gives about 106 ATP net.

### Reactive Oxygen Species and Antioxidant Defense

Molecular oxygen is a strong oxidant thermodynamically, but it is reduced stepwise, one electron at a time, in many reactions. This produces **reactive oxygen species (ROS)**:

$$O_2 \xrightarrow{+e^-} O_2^{\bullet-} \xrightarrow{+e^-,\,2H^+} H_2O_2 \xrightarrow{+e^-,\,H^+} {\bullet}OH + H_2O \xrightarrow{+e^-,\,H^+} 2H_2O$$

```mermaid
flowchart LR
    O2["O2"] -->|"+ 1 e- (ETC leak, NADPH oxidase)"| SO["Superoxide O2•-"]
    SO -->|"SOD: dismutation"| H2O2["Hydrogen peroxide H2O2"]
    H2O2 -->|"Catalase"| W1["H2O + O2"]
    H2O2 -->|"Glutathione peroxidase (2 GSH to GSSG)"| W2["2 H2O"]
    H2O2 -->|"Fenton reaction (Fe2+ to Fe3+)"| OH["Hydroxyl radical •OH"]
    OH --> DMG["Damage: lipids, proteins, DNA"]
    GSSG["GSSG"] -->|"Glutathione reductase (NADPH)"| GSH["2 GSH"]
```

Key reactions and defenses:

- **Superoxide dismutase**: $2O_2^{\bullet-} + 2H^+ \rightarrow H_2O_2 + O_2$
- **Catalase**: $2H_2O_2 \rightarrow 2H_2O + O_2$
- **Glutathione peroxidase**: $2GSH + H_2O_2 \rightarrow GSSG + 2H_2O$
- **Glutathione reductase**: $GSSG + NADPH + H^+ \rightarrow 2GSH + NADP^+$
- **Fenton reaction**: $Fe^{2+} + H_2O_2 \rightarrow Fe^{3+} + OH^- + {\bullet}OH$
- **Phagocyte respiratory burst**: NADPH oxidase generates superoxide for pathogen killing: $2O_2 + NADPH \rightarrow 2O_2^{\bullet-} + NADP^+ + H^+$. Myeloperoxidase converts $H_2O_2$ and chloride into hypochlorous acid.
- **Small-molecule antioxidants**: ascorbate, tocopherol (vitamin E, a lipid-phase radical scavenger), glutathione, and carotenoids.

Oxidative damage includes lipid peroxidation (chain reactions in membrane lipids), protein carbonylation and cysteine overoxidation, and DNA lesions such as 8-oxoguanine. The fraction of mitochondrial oxygen consumption that leaks as superoxide is estimated at a small percentage or less, and published estimates vary with conditions.

### Redox Signaling and Regulation

ROS at low, controlled levels act as signals rather than only as damaging agents:

- **Thiol switches**: Hydrogen peroxide reversibly oxidizes specific cysteine residues in proteins (e.g., phosphatases, transcription factors), changing activity.
- **Thioredoxin and peroxiredoxin systems**: Use NADPH to reduce oxidized thiols and peroxides and to regulate signaling.
- **Transcriptional responses**: The KEAP1–NRF2 pathway senses oxidative or electrophilic stress and induces antioxidant genes.
- **Oxygen sensing**: Prolyl hydroxylases (Fe²⁺, α-ketoglutarate, $O_2$-dependent) regulate HIF stability under varying oxygen.

Dysregulated redox balance is implicated in inflammation, neurodegeneration, cancer, diabetes complications, and aging, although causal relationships are complex and an active research area.

### Experimental Methods for Studying Redox

- **NAD(P)H absorbance at 340 nm**: Reduced NAD(P)H absorbs at 340 nm, while the oxidized forms do not. The molar extinction coefficient is $\varepsilon_{340} = 6220\ \text{M}^{-1}\text{cm}^{-1}$, so enzyme activity is followed with the Beer–Lambert law: $A = \varepsilon c l$.
- **Autofluorescence**: NADH fluorescence (excitation about 340 nm, emission about 460 nm) provides a label-free readout of cellular redox state.
- **Redox indicator dyes**:
  - Methylene blue: blue when oxidized, colorless when reduced.
  - DCPIP: blue to colorless on reduction (used in the Hill reaction with isolated chloroplasts).
  - Tetrazolium salts (TTC, MTT): colorless to red or purple formazan in metabolically active cells.
  - Resazurin: blue to pink, fluorescent resorufin.
- **Oxygen consumption**: Clark-type oxygen electrodes and extracellular flux analyzers measure respiration rate.
- **Genetically encoded sensors**: roGFP (glutathione redox potential), HyPer (hydrogen peroxide), and NADH/NAD⁺ sensors allow live-cell imaging.
- **Electrochemistry**: Potentiometry and cyclic voltammetry measure the reduction potentials of purified redox proteins.

**Example: calculating an enzyme rate from absorbance**

A lactate dehydrogenase assay monitors NADH appearance. If $\Delta A_{340}$ is 0.311 per minute in a 1 cm cuvette:

$$\frac{dc}{dt} = \frac{\Delta A/\Delta t}{\varepsilon l} = \frac{0.311}{6220 \times 1} \approx 5.0 \times 10^{-5}\ \text{M/min} = 50\ \mu\text{M/min}$$

### Computational Example: Redox Thermodynamics

**Example**

```python
import math

F = 96.485      # kJ·V^-1·mol^-1
R = 8.314       # J·mol^-1·K^-1
F_C = 96485     # C·mol^-1

# (E'0 acceptor, E'0 donor, n electrons)
reactions = {
    "NADH -> O2":        (0.816, -0.320, 2),
    "NADH -> Q":         (0.045, -0.320, 2),
    "Succinate -> Q":    (0.045,  0.031, 2),
    "Cyt c (red) -> O2": (0.816,  0.254, 2),
}

for name, (e_acc, e_don, n) in reactions.items():
    dE = e_acc - e_don
    dG = -n * F * dE
    print(f"{name:<20} dE = {dE:6.3f} V   dG = {dG:8.1f} kJ/mol")

def nernst(e0, n, ratio_ox_red, T=310.15):
    return e0 + (R * T / (n * F_C)) * math.log(ratio_ox_red)

for label, ratio in [("cytosol (~700:1)", 700), ("matrix (~8:1)", 8)]:
    print(f"NAD+/NADH {label:<18} E = {nernst(-0.320, 2, ratio):.3f} V")
```

**Output**

```text
NADH -> O2           dE =  1.136 V   dG =   -219.2 kJ/mol
NADH -> Q            dE =  0.365 V   dG =    -70.4 kJ/mol
Succinate -> Q       dE =  0.014 V   dG =     -2.7 kJ/mol
Cyt c (red) -> O2    dE =  0.562 V   dG =   -108.4 kJ/mol
NAD+/NADH cytosol (~700:1)   E = -0.232 V
NAD+/NADH matrix (~8:1)      E = -0.292 V
```

The Nernst results use $E^{\circ\prime}$ of −0.320 V without correcting for temperature, so they are approximations. The small $\Delta G$ for succinate → Q is consistent with Complex II not pumping protons.

### Worked Problems

**Example: identifying oxidation and reduction**

In the reaction pyruvate + NADH + H⁺ → lactate + NAD⁺:

- Pyruvate C2 changes from +2 to 0: **pyruvate is reduced** (it is the oxidizing agent).
- NADH becomes NAD⁺: **NADH is oxidized** (it is the reducing agent).
- $\Delta E^{\circ\prime} = -0.185 - (-0.320) = 0.135\ \text{V}$, so $\Delta G^{\circ\prime} = -2(96.485)(0.135) \approx -26.1\ \text{kJ/mol}$.

**Example: alcohol dehydrogenase direction**

Acetaldehyde + NADH + H⁺ → ethanol + NAD⁺ has $\Delta E^{\circ\prime} = -0.197 - (-0.320) = 0.123\ \text{V}$ and $\Delta G^{\circ\prime} \approx -23.7\ \text{kJ/mol}$. In the reverse direction (ethanol oxidation in the liver), the reaction is driven by removal of acetaldehyde and reoxidation of NADH.

### Common Misconceptions

- Oxidation does not require oxygen. The term is historical, and any electron loss is oxidation.
- The oxidizing agent is the species that gets reduced, and the reducing agent is the species that gets oxidized.
- **NADH** is the reduced carrier and **NAD⁺** is the oxidized carrier. FADH₂ is the reduced form of FAD.
- Reduction potentials are intensive, so they are not multiplied by coefficients when half-reactions are balanced. Only $n$ in $\Delta G = -nF\Delta E$ changes.
- Standard potentials ($E^{\circ\prime}$) predict standard-state spontaneity. Actual concentrations determine whether a reaction proceeds in a cell.
- Losing hydrogen from a carbon-containing biomolecule is generally oxidation, but check the electron bookkeeping with oxidation numbers instead of relying on the shortcut alone.

**Key Points**

- Oxidation is loss of electrons (or loss of H / gain of O in organic chemistry), and reduction is gain of electrons. The two always occur together.
- Biological redox is mediated by carriers: NAD⁺/NADH (catabolism), NADP⁺/NADPH (biosynthesis, antioxidant), FAD/FADH₂, quinones, cytochromes, Fe–S clusters, and glutathione.
- Reduction potentials ($E^{\circ\prime}$) predict electron flow, and $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$ links potential to free energy. The Nernst equation corrects for actual concentrations.
- Stepwise oxidation of fuels in glycolysis, the citric acid cycle, and β-oxidation transfers electrons to carriers, and the electron transport chain uses the large potential drop to oxygen to build a proton-motive force.
- Photosynthesis is the reductive counterpart of respiration, oxidizing water and reducing carbon dioxide.
- ROS arise from partial reduction of oxygen. Cells control them with SOD, catalase, peroxidases, and the glutathione and thioredoxin systems, and also use them as signals.
- Distinct NAD⁺/NADH and NADPH/NADP⁺ pools, plus compartmentalized shuttles, keep catabolic and anabolic redox chemistry separate.

**Conclusion**

Oxidation and reduction are the chemical basis of energy metabolism. Electrons move from donors with lower reduction potentials to acceptors with higher ones, and enzymes harness the energy released to build ATP, synthesize biomolecules, and maintain cellular redox balance. Understanding oxidation numbers, redox couples, reduction potentials, and the cofactors and enzymes that mediate these reactions is essential for interpreting respiration, photosynthesis, biosynthesis, oxidative stress, and redox signaling.

**Related Topics**

- Electronegativity, covalent bonds, and polarity in biomolecules
- Cellular respiration: glycolysis, the citric acid cycle, and oxidative phosphorylation
- Chemiosmosis and ATP synthase
- Photosynthesis: light reactions and the Calvin cycle
- Enzyme cofactors and coenzymes
- Bioenergetics: Gibbs free energy and coupled reactions
- Fermentation and anaerobic metabolism
- Reactive oxygen species, oxidative stress, and antioxidant systems
- Redox signaling and the KEAP1–NRF2 pathway
- Photosynthetic and respiratory electron transport in prokaryotes
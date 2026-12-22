## Oxygen Transport and Hemoglobin


Oxygen transport is the process by which O₂ moves from inspired air to the mitochondria of every cell. The blood carries almost all of that oxygen bound to hemoglobin (Hb), the iron-containing protein of red blood cells, because plasma alone dissolves far too little. Hemoglobin is a cooperative, allosteric tetramer. Its sigmoidal oxygen-binding curve lets it load oxygen almost completely at the high $P_{O_2}$ of the lungs and release a large fraction at the lower $P_{O_2}$ of working tissues. This reference covers the physical chemistry of O₂ in blood, hemoglobin structure and allostery, the oxyhemoglobin dissociation curve and its modulators, oxygen content, delivery and extraction, abnormal hemoglobins, measurement, adaptation, and comparative respiratory pigments.

**Key Points**

- Dissolved O₂ is only about 0.003 mL per dL of blood per mmHg of $P_{O_2}$. Hemoglobin raises the carrying capacity roughly 60-fold at normal $P_{aO_2}$.
- Hemoglobin A is an $\alpha_2\beta_2$ tetramer with four heme groups. Each ferrous heme binds one O₂ reversibly, and each gram of Hb can bind up to about 1.34–1.39 mL of O₂.
- Binding is cooperative (Hill coefficient about 2.6–2.7). Hb switches between a low-affinity tense (T) state and a high-affinity relaxed (R) state.
- The half-saturation pressure, $P_{50}$, is about 26–27 mmHg for normal adult blood at pH 7.40, 37 °C. Higher $P_{50}$ means lower affinity (right shift) and lower $P_{50}$ means higher affinity (left shift).
- H⁺, CO₂, temperature, and 2,3-bisphosphoglycerate (2,3-BPG) decrease Hb affinity. They promote unloading in tissues, and the first two form the basis of the Bohr effect.
- Arterial O₂ content is $C_{aO_2} = 1.34\times[Hb]\times S_{aO_2} + 0.003\times P_{aO_2}$, and delivery is $\dot{D}_{O_2} = \dot{Q}\times C_{aO_2}\times10$.
- Carbon monoxide, methemoglobin, anemia, and low cardiac output each reduce oxygen delivery by different mechanisms and can occur with a normal $P_{aO_2}$.
- Myoglobin has a hyperbolic curve with very high affinity, and it stores and facilitates O₂ diffusion in muscle.

---

### Why a Carrier Is Needed

#### Physical Solubility (Henry's Law)

At constant temperature, the concentration of a gas dissolved in a liquid is proportional to its partial pressure:

$$C_{diss} = \alpha\,P_{O_2}$$

For plasma at 37 °C, $\alpha \approx 0.003$ mL O₂ per dL per mmHg (about 0.0031).

**Example**

At $P_{aO_2} = 100$ mmHg, dissolved O₂ is $0.003\times100 = 0.3$ mL/dL, which is 3 mL per liter of blood. A resting adult consumes about 250 mL O₂/min. If dissolved O₂ were the only carrier, meeting that demand would require a cardiac output above 80 L/min even if every dissolved molecule were extracted. The real value is about 5 L/min, so hemoglobin is essential.

#### The Oxygen Cascade

$P_{O_2}$ falls in steps from air to mitochondria. Water-vapor dilution, alveolar CO₂, ventilation–perfusion inequality, diffusion, and tissue consumption each contribute to the fall.

```mermaid
flowchart TD
    A["Dry air at sea level: PO2 about 159 mmHg"] --> B["Humidified tracheal gas: about 149 mmHg (water vapor dilution)"]
    B --> C["Alveolar gas: about 100 mmHg (CO2 dilution, alveolar gas equation)"]
    C --> D["Arterial blood: about 95-100 mmHg (alveolar-arterial gradient, shunt)"]
    D --> E["Systemic capillaries: about 20-40 mmHg (O2 unloading)"]
    E --> F["Intracellular: about 5-20 mmHg (diffusion distance)"]
    F --> G["Mitochondria: about 1-5 mmHg (consumption by cytochrome c oxidase)"]
```

The alveolar gas equation gives the ideal alveolar $P_{O_2}$:

$$P_{AO_2} = F_{IO_2}\,(P_B - P_{H_2O}) - \frac{P_{aCO_2}}{R}$$

Here $P_B$ is barometric pressure, $P_{H_2O} = 47$ mmHg at 37 °C, and $R$ is the respiratory exchange ratio (about 0.8 at rest on a mixed diet).

**Example**

At sea level, with $F_{IO_2} = 0.21$, $P_{aCO_2} = 40$ mmHg, and $R = 0.8$:

$$P_{AO_2} = 0.21\times(760-47) - \frac{40}{0.8} \approx 149.7 - 50 = 99.7\ \text{mmHg}$$

The alveolar–arterial gradient, $P_{(A-a)O_2} = P_{AO_2} - P_{aO_2}$, is normally about 5–15 mmHg in young adults and increases with age. A common rule of thumb for the upper normal limit is $(\text{age}/4)+4$ mmHg [Approximate].

#### Mechanisms of Hypoxemia

| Mechanism | $P_{(A-a)O_2}$ | Response to 100% O₂ | Example |
| --- | --- | --- | --- |
| Low inspired $P_{O_2}$ | Normal | Corrected | Altitude |
| Hypoventilation | Normal | Corrected | Opioid overdose, neuromuscular weakness |
| Diffusion limitation | Increased | Corrected | Interstitial fibrosis, exercise at altitude |
| Ventilation–perfusion mismatch | Increased | Largely corrected | COPD, asthma, pneumonia |
| Right-to-left shunt | Increased | Poorly corrected | Atelectasis, intracardiac shunt |

---

### Hemoglobin Structure

#### Subunits and Heme

- Adult hemoglobin (HbA) is a tetramer of two α chains (141 amino acids) and two β chains (146 amino acids), about 64.5 kDa in total.
- Each chain folds into eight helices (A–H) around a heme b group, which is protoporphyrin IX coordinating one ferrous iron ($Fe^{2+}$).
- The iron is bound to the proximal histidine (F8) of the globin. The sixth coordination site binds O₂ and sits near the distal histidine (E7), which stabilizes the bound O₂ by hydrogen bonding and limits CO and autoxidation.
- The $\alpha_1\beta_2$ and $\alpha_2\beta_1$ interfaces are the sites of the conformational switch. The $\alpha_1\beta_1$ interface is comparatively rigid.
- A red blood cell contains on the order of $3\times10^8$ hemoglobin molecules. For a mean corpuscular hemoglobin of 30 pg and a molar mass of 64,500 g/mol, the count is about $2.8\times10^8$.

Typical blood hemoglobin concentrations are roughly 13.5–17.5 g/dL in adult men and 12–15.5 g/dL in adult women (reference ranges vary by laboratory).

#### Oxygen-Binding Capacity

One mole of Hb tetramer binds 4 mol of O₂, and 1 mol of an ideal gas occupies 22,414 mL at STP:

$$\frac{4\times22{,}414\ \text{mL}}{64{,}500\ \text{g}} \approx 1.39\ \text{mL O}_2/\text{g Hb}$$

In vivo, a small fraction of Hb is not available for O₂ (methemoglobin, carboxyhemoglobin), so a value of 1.34 mL/g is widely used in clinical calculations. Reports of the Hüfner constant range between 1.34 and 1.39.

#### Hemoglobin Types

| Hemoglobin | Chains | Notes |
| --- | --- | --- |
| HbA | $\alpha_2\beta_2$ | About 95–98% of adult Hb |
| HbA₂ | $\alpha_2\delta_2$ | About 2–3.5% in adults, raised in β-thalassemia trait |
| HbF | $\alpha_2\gamma_2$ | Dominant in the fetus, with lower affinity for 2,3-BPG and higher O₂ affinity ($P_{50}$ about 19–20 mmHg) |
| Gower 1, Gower 2, Portland | Embryonic ($\zeta$, $\epsilon$ chains) | Present in early embryonic life |

The α-like genes are clustered on chromosome 16 and the β-like genes on chromosome 11. The γ-to-β switch occurs around birth, and BCL11A is a major repressor of γ-globin expression. Reactivating γ-globin is a therapeutic strategy in sickle cell disease and β-thalassemia.

#### Red Cell Metabolism That Protects and Tunes Hb

- **Glycolysis** supplies ATP and NADH. A side branch (the Rapoport–Luebering shunt, via bisphosphoglycerate mutase) generates 2,3-BPG.
- **NADH–cytochrome b₅ reductase** reduces methemoglobin ($Fe^{3+}$) back to $Fe^{2+}$.
- **The pentose phosphate pathway** (G6PD) generates NADPH, which maintains reduced glutathione and protects Hb and the membrane from oxidative damage.

---

### Cooperativity and Allostery

#### T and R States

- **Deoxyhemoglobin (T state)**: the iron sits slightly out of the porphyrin plane, and salt bridges at the subunit interfaces and with the C-terminal residues stabilize a low-affinity quaternary structure. The central cavity between the β chains is wide enough to bind 2,3-BPG.
- **Oxyhemoglobin (R state)**: O₂ binding pulls the iron into the plane, drags the proximal histidine and the F helix with it, and breaks the salt bridges. One αβ dimer rotates about 15° relative to the other. The central cavity narrows and expels 2,3-BPG.

```mermaid
flowchart LR
    T["Deoxy-Hb, T state: low affinity, salt bridges intact"] -- "O2 binds, Fe moves toward heme plane" --> I["Intermediate liganded states"]
    I -- "Salt bridges break, dimer rotates about 15 degrees" --> R["Oxy-Hb, R state: high affinity"]
    R -- "O2 released in tissue" --> T
    H["Stabilize T: H+, CO2, 2,3-BPG, higher temperature, Cl-"] --> T
    L["Stabilize R: higher pH, lower temperature, CO, HbF with low BPG binding"] --> R
```

#### Models of Cooperativity

- **Concerted (Monod–Wyman–Changeux, MWC)**: all subunits switch together between T and R. Ligand binding shifts the equilibrium toward R, because R has higher affinity.
- **Sequential (Koshland–Némethy–Filmer, KNF)**: each subunit changes conformation individually when it binds a ligand and influences its neighbors.
- Experimental data on hemoglobin are best captured by hybrid or more detailed models (for example, the Adair scheme and models with partial tertiary changes). The affinity for the fourth O₂ is much greater than for the first, on the order of 100-fold or more [Approximate].

#### Mathematical Descriptions

The Hill equation describes fractional saturation $Y$ with a cooperativity coefficient $n$:

$$Y = \frac{P^{n}}{P_{50}^{n} + P^{n}}$$

Linearized (Hill plot):

$$\log\frac{Y}{1-Y} = n\log P - n\log P_{50}$$

For hemoglobin the slope is about 2.6–2.7 in the middle range of saturation (10–90%). It approaches 1 at the extremes, where only the first or last site is being filled. The slope of a Hill plot cannot exceed the number of sites (4).

The Adair equation, a stepwise equilibrium model with four macroscopic constants $K_1$–$K_4$:

$$Y = \frac{K_1P + 2K_1K_2P^2 + 3K_1K_2K_3P^3 + 4K_1K_2K_3K_4P^4}{4\left(1 + K_1P + K_1K_2P^2 + K_1K_2K_3P^3 + K_1K_2K_3K_4P^4\right)}$$

Myoglobin, a monomer, follows a rectangular hyperbola ($n = 1$):

$$Y_{Mb} = \frac{P}{P_{50,Mb} + P}$$



---

### The Oxyhemoglobin Dissociation Curve

The curve plots hemoglobin O₂ saturation against $P_{O_2}$. Normal adult values at 37 °C, pH 7.40, and $P_{CO_2} = 40$ mmHg:

| $P_{O_2}$ (mmHg) | Saturation, Hill model ($n=2.7$, $P_{50}=26.8$) | Saturation, Severinghaus equation | Physiological point |
| --- | --- | --- | --- |
| 10 | 0.065 | 0.097 | Severe tissue hypoxia |
| 20 | 0.312 | 0.320 | Exercising muscle venous blood |
| 26.8 | 0.500 | 0.499 | $P_{50}$ |
| 40 | 0.747 | 0.749 | Resting mixed venous blood |
| 60 | 0.898 | 0.906 | Lower limit of acceptable arterial oxygenation |
| 80 | 0.950 | 0.957 | Plateau |
| 100 | 0.972 | 0.977 | Normal arterial blood |
| 150 | 0.991 | 0.993 | Breathing air at the trachea |

A widely used empirical equation (Severinghaus) for adult blood at standard conditions is:

$$S_{O_2} = \left[\frac{23{,}400}{P_{O_2}^3 + 150\,P_{O_2}} + 1\right]^{-1}$$

It is accurate in the clinical range but is a fit, not a mechanistic model, and it deviates at very low saturation, as the table shows at 10 mmHg.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" font-family="sans-serif" font-size="12" fill="currentColor">
<title>Oxygen–Hemoglobin Dissociation Curves (svg_diagram)</title>
<text x="380" y="28" text-anchor="middle" font-size="15" font-weight="bold">Oxygen–Hemoglobin Dissociation Curves (svg_diagram)</text>
<text x="380" y="48" text-anchor="middle" font-size="11">Hill model, n = 2.7; right-shifted curve at pH 7.20 and 39 °C; myoglobin is hyperbolic</text>
<line x1="100" y1="80" x2="100" y2="380" stroke="currentColor" stroke-width="1.5" />
<line x1="100" y1="380" x2="700" y2="380" stroke="currentColor" stroke-width="1.5" />
<line x1="95" y1="380" x2="100" y2="380" stroke="currentColor" /><text x="90" y="384" text-anchor="end">0</text>
<line x1="95" y1="320" x2="100" y2="320" stroke="currentColor" /><text x="90" y="324" text-anchor="end">20</text>
<line x1="95" y1="260" x2="100" y2="260" stroke="currentColor" /><text x="90" y="264" text-anchor="end">40</text>
<line x1="95" y1="230" x2="100" y2="230" stroke="currentColor" /><text x="90" y="234" text-anchor="end">50</text>
<line x1="95" y1="200" x2="100" y2="200" stroke="currentColor" /><text x="90" y="204" text-anchor="end">60</text>
<line x1="95" y1="140" x2="100" y2="140" stroke="currentColor" /><text x="90" y="144" text-anchor="end">80</text>
<line x1="95" y1="80" x2="100" y2="80" stroke="currentColor" /><text x="90" y="84" text-anchor="end">100</text>
<line x1="100" y1="380" x2="100" y2="385" stroke="currentColor" /><text x="100" y="398" text-anchor="middle">0</text>
<line x1="220" y1="380" x2="220" y2="385" stroke="currentColor" /><text x="220" y="398" text-anchor="middle">20</text>
<line x1="340" y1="380" x2="340" y2="385" stroke="currentColor" /><text x="340" y="398" text-anchor="middle">40</text>
<line x1="460" y1="380" x2="460" y2="385" stroke="currentColor" /><text x="460" y="398" text-anchor="middle">60</text>
<line x1="580" y1="380" x2="580" y2="385" stroke="currentColor" /><text x="580" y="398" text-anchor="middle">80</text>
<line x1="700" y1="380" x2="700" y2="385" stroke="currentColor" /><text x="700" y="398" text-anchor="middle">100</text>
<line x1="100" y1="230" x2="324" y2="230" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="340" y1="80" x2="340" y2="380" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<line x1="700" y1="80" x2="700" y2="380" stroke="currentColor" stroke-dasharray="4 4" opacity="0.5" />
<path d="M100,380.0 L112,255.0 L124,203.5 L136,175.5 L148,157.8 L160,145.6 L172,136.8 L184,130.0 L196,124.7 L208,120.4 L220,116.8 L232,113.9 L244,111.3 L256,109.2 L268,107.3 L280,105.6 L292,104.1 L304,102.8 L316,101.6 L328,100.6 L340,99.6 L352,98.7 L364,97.9 L376,97.2 L388,96.5 L400,95.9 L412,95.3 L424,94.8 L436,94.3 L448,93.8 L460,93.4 L472,93.0 L484,92.6 L496,92.2 L508,91.9 L520,91.5 L532,91.2 L544,90.9 L556,90.7 L568,90.4 L580,90.1 L592,89.9 L604,89.7 L616,89.5 L628,89.3 L640,89.1 L652,88.9 L664,88.7 L676,88.5 L688,88.3 L700,88.2" fill="none" stroke="#d9822b" stroke-width="2.5" />
<path d="M100,380.0 L112,379.4 L124,376.2 L136,368.8 L148,356.7 L160,340.0 L172,319.7 L184,297.1 L196,273.9 L208,251.2 L220,230.0 L232,210.8 L244,193.8 L256,179.0 L268,166.2 L280,155.2 L292,145.8 L304,137.8 L316,130.9 L328,125.1 L340,120.0 L352,115.7 L364,111.9 L376,108.6 L388,105.8 L400,103.3 L412,101.1 L424,99.2 L436,97.5 L448,96.0 L460,94.7 L472,93.5 L484,92.4 L496,91.5 L508,90.6 L520,89.9 L532,89.2 L544,88.5 L556,87.9 L568,87.4 L580,86.9 L592,86.5 L604,86.1 L616,85.7 L628,85.4 L640,85.1 L652,84.8 L664,84.5 L676,84.3 L688,84.1 L700,83.8" fill="none" stroke="#3a9d5d" stroke-width="2.5" />
<path d="M100,380.0 L112,379.7 L124,378.2 L136,374.8 L148,369.0 L160,360.4 L172,349.2 L184,335.7 L196,320.3 L208,303.6 L220,286.4 L232,269.0 L244,252.2 L256,236.1 L268,221.1 L280,207.3 L292,194.8 L304,183.4 L316,173.2 L328,164.1 L340,156.0 L352,148.7 L364,142.3 L376,136.6 L388,131.5 L400,127.0 L412,122.9 L424,119.3 L436,116.1 L448,113.2 L460,110.6 L472,108.2 L484,106.1 L496,104.2 L508,102.5 L520,100.9 L532,99.5 L544,98.2 L556,97.0 L568,95.9 L580,94.9 L592,94.0 L604,93.1 L616,92.4 L628,91.6 L640,91.0 L652,90.4 L664,89.8 L676,89.3 L688,88.8 L700,88.3" fill="none" stroke="#2a7ab0" stroke-width="3.5" />
<path d="M100,380.0 L112,379.9 L124,379.3 L136,377.9 L148,375.4 L160,371.7 L172,366.6 L184,360.2 L196,352.4 L208,343.3 L220,333.1 L232,322.0 L244,310.2 L256,298.0 L268,285.5 L280,273.1 L292,260.8 L304,248.9 L316,237.4 L328,226.4 L340,216.1 L352,206.4 L364,197.3 L376,188.8 L388,181.0 L400,173.7 L412,167.1 L424,160.9 L436,155.2 L448,150.0 L460,145.2 L472,140.8 L484,136.8 L496,133.0 L508,129.6 L520,126.5 L532,123.5 L544,120.9 L556,118.4 L568,116.1 L580,114.0 L592,112.0 L604,110.2 L616,108.5 L628,107.0 L640,105.5 L652,104.2 L664,102.9 L676,101.7 L688,100.6 L700,99.6" fill="none" stroke="#c0392b" stroke-width="2.5" />
<circle cx="117" cy="230" r="4" fill="#d9822b" />
<circle cx="220" cy="230" r="4" fill="#3a9d5d" />
<circle cx="261" cy="230" r="4.5" fill="#2a7ab0" />
<circle cx="324" cy="230" r="4" fill="#c0392b" />
<text x="346" y="372" font-size="11">Venous ≈ 40</text>
<text x="696" y="372" text-anchor="end" font-size="11">Arterial ≈ 100</text>
<rect x="440" y="240" width="250" height="110" rx="6" fill="none" stroke="currentColor" stroke-opacity="0.4" />
<line x1="452" y1="262" x2="484" y2="262" stroke="#2a7ab0" stroke-width="3.5" /><text x="494" y="266">Normal (P50 26.8)</text>
<line x1="452" y1="284" x2="484" y2="284" stroke="#c0392b" stroke-width="2.5" /><text x="494" y="288">Right shift (P50 37.3)</text>
<line x1="452" y1="306" x2="484" y2="306" stroke="#3a9d5d" stroke-width="2.5" /><text x="494" y="310">Left shift (P50 20)</text>
<line x1="452" y1="328" x2="484" y2="328" stroke="#d9822b" stroke-width="2.5" /><text x="494" y="332">Myoglobin (P50 2.8)</text>
<text x="400" y="420" text-anchor="middle">PO₂ (mmHg)</text>
<text transform="rotate(-90 32 230)" x="32" y="230" text-anchor="middle">Saturation (%)</text>
<text x="400" y="440" text-anchor="middle" font-size="11">Schematic curves from the Hill model; circles mark P50 for each curve</text>
</svg>

#### Physiological Meaning of the Curve Shape

- **Flat upper portion (plateau)**: above about 60 mmHg, saturation changes little. Arterial O₂ content stays nearly constant despite substantial falls in alveolar $P_{O_2}$ (mild altitude, mild lung disease). This is a safety margin for loading.
- **Steep middle portion**: between about 20 and 40 mmHg, a small fall in tissue $P_{O_2}$ releases a large amount of O₂. This matches the $P_{O_2}$ range of systemic capillaries.
- **Venous reserve**: mixed venous blood at rest is still about 75% saturated, so about three quarters of the arterial O₂ is available as a reserve for exercise or stress.
- A convenient clinical anchor is that $S_{aO_2}$ of about 90% corresponds to $P_{aO_2}$ of about 60 mmHg, below which the curve becomes steep and desaturation accelerates.

---

### Factors That Shift the Curve

#### Summary

| Factor | Direction of change | $P_{50}$ | Mechanism |
| --- | --- | --- | --- |
| ↑ H⁺ (↓ pH) | Right shift | ↑ | Protonation of residues (for example, the β-chain C-terminal histidine) stabilizes T-state salt bridges |
| ↑ $P_{CO_2}$ | Right shift | ↑ | Acidification via carbonic acid and direct carbamino formation at N-terminal amino groups |
| ↑ Temperature | Right shift | ↑ | Exothermic O₂ binding is less favorable at higher temperature |
| ↑ 2,3-BPG | Right shift | ↑ | Binds the central cavity of T-state Hb and stabilizes it |
| ↑ Cl⁻ and other anions | Slight right shift | ↑ | Binding to T-state Hb |
| ↓ H⁺, ↓ $P_{CO_2}$, ↓ temperature, ↓ 2,3-BPG | Left shift | ↓ | Reverse of the above |
| Carbon monoxide (COHb) | Left shift (plus reduced capacity) | ↓ | Raises affinity of the remaining O₂-binding sites |
| Methemoglobin | Left shift | ↓ | Ferric hemes cannot bind O₂, and the remaining sites are shifted to higher affinity |
| Fetal Hb | Left shift | ↓ (about 19–20 mmHg) | Weaker binding of 2,3-BPG |

#### Bohr Effect

Lowering pH or raising $P_{CO_2}$ decreases the O₂ affinity of Hb. The Bohr coefficient is approximately $\Delta\log P_{50}/\Delta pH \approx -0.4$ to $-0.5$ in whole blood. In tissues, CO₂ and acid from metabolism favor O₂ release. In the lungs, CO₂ is expelled and the pH rises, which favors O₂ loading. The Haldane effect is the converse: deoxygenated Hb binds more CO₂ and H⁺ than oxygenated Hb, which increases CO₂ uptake in tissues and release in lungs.

An approximate correction of $P_{50}$ for pH and temperature, ignoring the direct CO₂ effect, is:

$$\log_{10}\frac{P_{50}}{26.8} = 0.48\,(7.40 - pH) + 0.024\,(T - 37)$$

with $T$ in °C. This is an empirical approximation.

| Condition | pH | T (°C) | Predicted $P_{50}$ (mmHg) |
| --- | --- | --- | --- |
| Standard | 7.40 | 37 | 26.8 |
| Acidosis | 7.20 | 37 | 33.4 |
| Alkalosis | 7.60 | 37 | 21.5 |
| Fever or exercise | 7.40 | 41 | 33.4 |
| Hypothermia | 7.40 | 30 | 18.2 |
| Working muscle | 7.20 | 39 | 37.3 |

#### 2,3-Bisphosphoglycerate (2,3-BPG)

- 2,3-BPG binds in the central cavity between the two β chains of T-state Hb. It interacts with Val1, His2, Lys82, and His143 of each β chain, and its negative charges cross-link the chains.
- In HbF the γ chain has serine at position 143 in place of histidine, so 2,3-BPG is bound less strongly, which accounts for part of the higher affinity of fetal blood.
- 2,3-BPG increases with chronic hypoxia (altitude, chronic lung disease), chronic anemia, and alkalosis. This partially compensates for reduced O₂ content by raising unloading.
- Stored red cells lose 2,3-BPG over weeks. After transfusion, levels recover over about a day or so [Approximate].

#### Net Effect of a Right Shift

A right shift decreases loading slightly at low alveolar $P_{O_2}$ but improves unloading in tissues. Over the normal physiological range, the unloading benefit usually outweighs the loading penalty. At very low $P_{aO_2}$ (extreme altitude) a left shift becomes advantageous for loading.

---

### Oxygen Content, Delivery, and Extraction

#### Equations

$$C_{O_2} = \underbrace{1.34\times[Hb]\times S_{O_2}}_{\text{bound}} + \underbrace{0.003\times P_{O_2}}_{\text{dissolved}}$$

With $[Hb]$ in g/dL, $S_{O_2}$ as a fraction, $P_{O_2}$ in mmHg, and $C_{O_2}$ in mL O₂/dL.

$$\dot{D}_{O_2} = \dot{Q}\times C_{aO_2}\times10$$

$\dot{Q}$ is cardiac output in L/min. The factor 10 converts mL/dL to mL/L, so $\dot{D}_{O_2}$ is in mL/min.

The Fick principle gives oxygen consumption:

$$\dot{V}_{O_2} = \dot{Q}\times(C_{aO_2} - C_{\bar{v}O_2})\times10$$

The oxygen extraction ratio is:

$$O_2ER = \frac{\dot{V}_{O_2}}{\dot{D}_{O_2}} = \frac{C_{aO_2} - C_{\bar{v}O_2}}{C_{aO_2}}$$

**Example**

Take $[Hb] = 15$ g/dL, $\dot{Q} = 5$ L/min, $P_{aO_2} = 100$ mmHg ($S_{aO_2} = 0.977$), and $P_{\bar{v}O_2} = 40$ mmHg ($S_{\bar{v}O_2} = 0.749$):

- $C_{aO_2} = 1.34\times15\times0.977 + 0.3 = 19.95$ mL/dL
- $C_{\bar{v}O_2} = 1.34\times15\times0.749 + 0.12 = 15.18$ mL/dL
- Arteriovenous difference $= 4.76$ mL/dL
- $\dot{D}_{O_2} \approx 997$ mL/min, $\dot{V}_{O_2} \approx 238$ mL/min, $O_2ER \approx 0.24$
- Dissolved O₂ is only 1.5% of arterial content.

Typical resting values for a healthy adult: $\dot{D}_{O_2}$ about 900–1100 mL/min (roughly 500–600 mL/min/m² when indexed to body surface area), $\dot{V}_{O_2}$ about 250 mL/min (about 3.5 mL/kg/min), and $O_2ER$ about 20–30%. In maximal exercise, $O_2ER$ of working muscle can reach 70–80% and whole-body $\dot{V}_{O_2}$ rises many-fold.

#### Determinants of Delivery

| Determinant | Examples of impairment | Effect on $\dot{D}_{O_2}$ |
| --- | --- | --- |
| $P_{aO_2}$ and $S_{aO_2}$ | Hypoxemia | Reduced via lower saturation |
| Hemoglobin concentration | Anemia, hemorrhage | Reduced in direct proportion |
| Cardiac output | Shock, heart failure | Reduced in direct proportion |
| Functional Hb | COHb, MetHb | Reduced by lowered effective capacity |
| Affinity ($P_{50}$) | Alkalosis, HbF, low 2,3-BPG | Affects unloading, not total delivery |

**Example**

Compare scenarios at $P_{aO_2} = 100$ mmHg and $\dot{Q} = 5$ L/min (unless stated):

| Scenario | $C_{aO_2}$ (mL/dL) | $\dot{D}_{O_2}$ (mL/min) |
| --- | --- | --- |
| Normal, Hb 15 g/dL | 19.95 | 997 |
| Anemia, Hb 7 g/dL | 9.47 | 473 |
| 40% COHb, Hb 15 g/dL | 12.09 | 604 |
| Hb 15 g/dL, $\dot{Q} = 2.5$ L/min | 19.95 | 499 |

The COHb row ignores the added left shift, so the true tissue oxygen availability would be lower still.

#### Compensation and Limits

- Because $\dot{V}_{O_2}$ is approximately constant at rest, a fall in $\dot{D}_{O_2}$ initially increases extraction (the venous saturation falls). This keeps $\dot{V}_{O_2}$ stable down to a critical delivery, below which consumption becomes supply dependent and anaerobic metabolism and lactate increase. The critical value is a few mL/min/kg and depends on the condition [Approximate].
- Mixed venous saturation is typically 65–75%. A low value signals high extraction (low delivery or high demand), and a high value in a sick patient can reflect shunting or impaired utilization, as in sepsis.
- Blood viscosity rises with hematocrit. Delivery benefits from higher Hb only up to the point where viscosity reduces flow. Transfusion thresholds are therefore set by balancing these effects, and a restrictive threshold near 7 g/dL is commonly used in stable critically ill adults (guidelines vary by population).

---

### Altitude, Exercise, and Development

#### Altitude

At altitude, falling barometric pressure lowers inspired and alveolar $P_{O_2}$. The table applies the simplified alveolar gas equation ($R = 1$ at altitude) with the dry-air O₂ fraction 0.2093. The $P_{aCO_2}$ values are illustrative of progressive hyperventilation [Approximate], and saturation is computed at $P_{AO_2}$, which is an upper bound for arterial saturation.

| Site | $P_B$ (mmHg) | $P_{IO_2}$ | $P_{aCO_2}$ | $P_{AO_2}$ | Saturation at $P_{AO_2}$ |
| --- | --- | --- | --- | --- | --- |
| Sea level | 760 | 149.2 | 40.0 | 99.2 | 0.98 |
| 3000 m | 526 | 100.3 | 33.0 | 67.3 | 0.93 |
| 5500 m | 380 | 69.7 | 25.0 | 44.7 | 0.80 |
| 8848 m (summit of Mount Everest) | 253 | 43.1 | 7.5 | 35.6 | 0.68 |

Measured arterial $P_{O_2}$ in climbers near the Everest summit has been reported at roughly 25 mmHg with severe hypocapnia and respiratory alkalosis [Approximate]. The alkalosis left-shifts the curve and helps loading.

**Responses**

- **Immediate**: increased ventilation through peripheral chemoreceptors (the hypoxic ventilatory response), raised heart rate and cardiac output, and a respiratory alkalosis that left-shifts the curve.
- **Days to weeks (acclimatization)**: renal bicarbonate excretion restores pH and allows more ventilation, 2,3-BPG increases, and erythropoietin (EPO) stimulates red cell production, which raises hemoglobin concentration over weeks.
- **Genetic adaptation**: Tibetan highlanders carry variants in genes of the hypoxia-inducible factor pathway (for example, EPAS1 and EGLN1) associated with lower hemoglobin concentration than Andean highlanders, who tend to have elevated hematocrit. Different populations have evolved different solutions.
- **Hypoxia-inducible factors (HIFs)**: under normoxia, prolyl hydroxylases (PHDs) tag HIF-α subunits for von Hippel–Lindau (VHL)-mediated degradation. Under hypoxia, HIF-α is stabilized and activates genes including EPO, glycolytic enzymes, and angiogenic factors. Kidney peritubular interstitial cells are the main EPO source in adults.

#### Exercise

- Working muscle is acidic, warm, and high in $P_{CO_2}$, so its blood is right-shifted. Unloading increases while arterial loading in the lungs is little affected.
- Capillary recruitment, increased cardiac output, and high extraction raise $\dot{V}_{O_2}$ several-fold. Muscle venous $P_{O_2}$ can fall to 15–20 mmHg.
- Pulmonary capillary transit time shortens in heavy exercise (toward 0.3 s or less from the resting 0.75 s). Healthy adults still equilibrate, but very fit athletes or people at altitude can show diffusion limitation [Approximate].

#### Fetal and Neonatal Oxygen Transport

- Fetal blood is left-shifted (HbF, lower 2,3-BPG sensitivity), which favors O₂ transfer across the placenta.
- The placenta shows a "double Bohr effect": CO₂ and acid transfer from fetal to maternal blood shift the maternal curve to the right (unloading) and the fetal curve to the left (loading).
- Fetal arterial $P_{O_2}$ is low (on the order of 20–30 mmHg), but fetal Hb concentration is high and HbF affinity allows adequate saturation.
- After birth, HbF is gradually replaced by HbA over the first months.

---

### Abnormal Hemoglobins and Dyshemoglobinemias

| Condition | Mechanism | Effect on O₂ transport | Notes |
| --- | --- | --- | --- |
| Carboxyhemoglobin (CO poisoning) | CO binds heme about 200–250 times more tightly than O₂ | Reduces O₂ capacity and left-shifts the curve | $P_{aO_2}$ is normal, and pulse oximetry reads falsely high |
| Methemoglobinemia | Iron oxidized to $Fe^{3+}$ | Reduces capacity and left-shifts the curve | Acquired from oxidants (for example, nitrites, dapsone, local anesthetics such as benzocaine) or hereditary (cytochrome b₅ reductase deficiency, HbM variants). Blood looks chocolate brown |
| Sulfhemoglobinemia | Sulfur incorporated into heme | Reduces capacity | Irreversible for the life of the cell |
| Sickle cell disease (HbS) | β6 Glu→Val substitution, deoxy-HbS polymerizes | Right shift, vaso-occlusion, hemolysis | Sickling is promoted by deoxygenation and acidosis |
| β-thalassemia, α-thalassemia | Reduced synthesis of a globin chain | Anemia, ineffective erythropoiesis | Unpaired chains precipitate |
| High-affinity variants | Mutations that stabilize R state | Left shift, tissue hypoxia, secondary erythrocytosis | Rare |
| Low-affinity variants | Mutations that stabilize T state | Right shift, mild anemia | Rare, and pulse oximetry may underestimate saturation [Inference] |

#### Carbon Monoxide Equilibrium

The Haldane relationship describes the competition of CO and O₂ for heme:

$$\frac{[HbCO]}{[HbO_2]} = M\,\frac{P_{CO}}{P_{O_2}}$$

with $M \approx 200$–$250$. The value of $M$ varies with pH and other conditions.

**Example**

With $M = 220$ and alveolar $P_{O_2} = 100$ mmHg, equilibrium COHb for different inhaled CO concentrations (ppm by volume) and $P_B = 760$ mmHg:

| CO (ppm) | $P_{CO}$ (mmHg) | Equilibrium COHb |
| --- | --- | --- |
| 35 | 0.025 | 5.2% |
| 100 | 0.071 | 13.6% |
| 500 | 0.356 | 44.0% |
| 1000 | 0.713 | 61.1% |

These are equilibrium values, and actual levels depend on exposure time, ventilation, and endogenous CO production. The elimination half-life of CO is on the order of 4–6 hours on room air, roughly an hour or so on 100% O₂, and shorter in hyperbaric oxygen, because high $P_{O_2}$ competes with CO [Approximate]. Treatment decisions belong to clinicians.

#### Methemoglobin

Methemoglobin cannot bind O₂ and is reduced back to ferrous Hb mainly by NADH-dependent cytochrome b₅ reductase, with a smaller contribution from NADPH-dependent systems. Normal levels are below about 1–2%. A high level causes cyanosis and, on two-wavelength pulse oximetry, a reading that drifts toward about 85% regardless of the true saturation. Methylene blue enhances NADPH-dependent reduction and is used for treatment, but it is ineffective or harmful in some settings (for example, G6PD deficiency) [Inference: clinical contraindications depend on the situation].

---

### Myoglobin and Other Globins

| Property | Hemoglobin A | Myoglobin |
| --- | --- | --- |
| Structure | Tetramer, $\alpha_2\beta_2$, about 64.5 kDa | Monomer, 153 amino acids, about 17 kDa |
| O₂ sites per molecule | 4 | 1 |
| Curve shape | Sigmoidal, $n \approx 2.7$ | Hyperbolic, $n = 1$ |
| $P_{50}$ | About 26–27 mmHg | About 2.8 mmHg (approximate) |
| Location | Red cells | Cardiac and skeletal muscle cytoplasm |
| Function | Transport, loading in lung, unloading in tissue | Storage, buffering of intracellular $P_{O_2}$, facilitated O₂ diffusion |
| Effectors | H⁺, CO₂, 2,3-BPG, temperature | Little effect |

Saturation at selected $P_{O_2}$ from the models above:

| $P_{O_2}$ (mmHg) | Myoglobin | Hemoglobin |
| --- | --- | --- |
| 1 | 0.263 | 0.000 |
| 2.8 | 0.500 | 0.002 |
| 5 | 0.641 | 0.011 |
| 10 | 0.781 | 0.065 |
| 20 | 0.877 | 0.312 |
| 40 | 0.935 | 0.747 |

Because the myoglobin curve lies far to the left of hemoglobin's, hemoglobin releases O₂ to myoglobin in the muscle cell, and myoglobin gives it up to mitochondria only when intracellular $P_{O_2}$ falls to a few mmHg. Diving mammals have markedly higher myoglobin concentrations in muscle than terrestrial mammals, which extends dive duration.

Other human globins include neuroglobin (neurons and retina) and cytoglobin (widely expressed). Their functions are under study and include O₂ buffering and redox or nitric oxide signaling [Speculation: roles are not fully settled].

#### Nitric Oxide and Hypoxic Vasodilation

Hemoglobin also interacts with nitric oxide. It scavenges NO in plasma, and S-nitrosylation of Hb cysteine β93 has been proposed to couple O₂ unloading to local vasodilation. This proposal has been influential but remains debated [Speculation].

---

### Loading in the Lung and Unloading in Tissue

#### Pulmonary Capillary Loading

- Red cells spend about 0.75 s in the pulmonary capillary at rest. Equilibration between alveolar gas and capillary blood is essentially complete within about a third of that time in healthy lungs, so O₂ uptake is perfusion limited.
- The diffusing capacity of the lung for O₂ has two serial components: the membrane and the reaction of O₂ with Hb in the capillary blood (Roughton–Forster equation):

$$\frac{1}{D_L} = \frac{1}{D_M} + \frac{1}{\theta\,V_c}$$

where $D_M$ is membrane diffusing capacity, $\theta$ is the rate of O₂ uptake per mL of blood per mmHg, and $V_c$ is capillary blood volume.

- In disease with a thickened barrier, or at altitude where the driving pressure is low, equilibration may not be complete, and uptake becomes diffusion limited.

#### Tissue Unloading

- O₂ diffuses from the capillary to the mitochondria down a $P_{O_2}$ gradient. Krogh's tissue cylinder model describes a capillary surrounded by a cylinder of tissue, with $P_{O_2}$ lowest at the edge of the cylinder farthest from the capillary.
- Capillary density, diffusion distance, and heterogeneity of capillary flow determine the lowest tissue $P_{O_2}$ more than the mean venous value. Venous blood therefore does not reveal how low $P_{O_2}$ is at the furthest cells.
- The critical mitochondrial $P_{O_2}$ below which oxidative phosphorylation is impaired is only about 1–2 mmHg [Approximate]. The steep curve and capillary design keep mean tissue $P_{O_2}$ well above this.

#### Types of Hypoxia

| Type | Primary problem | $P_{aO_2}$ | $C_{aO_2}$ | Example |
| --- | --- | --- | --- | --- |
| Hypoxemic | Low arterial $P_{O_2}$ | Low | Low | High altitude, lung disease |
| Anemic | Reduced effective Hb | Normal | Low | Anemia, COHb, MetHb |
| Stagnant (circulatory) | Low blood flow | Normal | Normal | Shock, local ischemia |
| Histotoxic | Cells cannot use O₂ | Normal | Normal | Cyanide poisoning (inhibition of cytochrome c oxidase) |

---

### Measurement of Oxygenation

| Quantity | Method | Notes |
| --- | --- | --- |
| $P_{aO_2}$ | Blood gas analyzer (Clark-type electrode) on arterial blood | Reflects dissolved O₂ only |
| $S_{aO_2}$ | Co-oximetry (multi-wavelength spectrophotometry of hemolyzed blood) | Distinguishes $O_2Hb$, $HHb$, $COHb$, $MetHb$ |
| $S_pO_2$ | Pulse oximetry | Noninvasive, estimates saturation |
| $C_{aO_2}$ | Calculated from $[Hb]$, $S_{aO_2}$, $P_{aO_2}$ | Direct measurement is also possible |
| $P_{50}$ | Tonometry at several $P_{O_2}$ levels, or an automated analyzer | Requires standard pH, temperature, and $P_{CO_2}$ for comparison |

#### Pulse Oximetry

Oxyhemoglobin and deoxyhemoglobin absorb light differently. Oxygenated Hb absorbs more infrared light (about 940 nm) and less red light (about 660 nm). A probe measures the pulsatile (AC) and baseline (DC) absorbance at both wavelengths. The ratio of ratios is:

$$R = \frac{AC_{660}/DC_{660}}{AC_{940}/DC_{940}}$$

Devices convert $R$ to $S_pO_2$ using an empirical calibration, often approximated as $S_pO_2 \approx 110 - 25R$ [Approximate]. The actual curve is device specific and derived from volunteer data.

**Limitations**

- Two wavelengths cannot separate COHb and MetHb from oxy- and deoxyhemoglobin. COHb reads as oxyhemoglobin, so $S_pO_2$ is falsely high in CO poisoning.
- Poor perfusion, motion, nail polish, and ambient light can produce errors.
- Accuracy is lower at low saturations (below about 80%), and typical accuracy is within a few percentage points.
- Studies report that pulse oximeters can overestimate saturation in people with darker skin pigmentation, which can conceal hypoxemia. Interpretation should account for this.

---

### Computational Examples

The scripts below implement the equations in this reference. Results can vary slightly with library versions and floating-point behavior.

#### Dissociation Curves, $P_{50}$ Correction, and Hill Slope

```python
import numpy as np

def so2_sev(p):
    return 1.0 / (23400.0 / (p**3 + 150.0 * p) + 1.0)

def so2_hill(p, p50=26.8, n=2.7):
    return p**n / (p50**n + p**n)

def p50_corr(ph=7.40, temp=37.0, p50_std=26.8, bohr=0.48, tcoef=0.024):
    return p50_std * 10 ** (bohr * (7.40 - ph) + tcoef * (temp - 37.0))

print("== Saturation vs PO2 ==")
print(f"{'PO2':>5}{'Hill n=2.7':>13}{'Severinghaus':>14}")
for p in (10, 20, 26.8, 40, 60, 80, 100, 150):
    print(f"{p:>5g}{so2_hill(p):>13.3f}{so2_sev(p):>14.3f}")

print("\n== P50 corrected for pH and temperature ==")
for ph, t, lab in [(7.40, 37, "Standard"), (7.20, 37, "Acidosis"), (7.60, 37, "Alkalosis"),
                   (7.40, 41, "Fever/exercise"), (7.40, 30, "Hypothermia"), (7.20, 39, "Working muscle")]:
    print(f"{lab:<16} pH={ph:.2f} T={t:>2}C  P50={p50_corr(ph, t):5.1f} mmHg")

print("\n== Hill plot slope (10-90% saturation, Severinghaus data) ==")
p = np.linspace(8, 80, 400)
y = so2_sev(p)
m = (y > 0.10) & (y < 0.90)
slope, intercept = np.polyfit(np.log10(p[m]), np.log10(y[m] / (1 - y[m])), 1)
print(f"n_H = {slope:.2f}, P50 = {10 ** (-intercept / slope):.1f} mmHg")
```

**Output**



```
== Saturation vs PO2 ==
  PO2   Hill n=2.7  Severinghaus
   10        0.065         0.097
   20        0.312         0.320
 26.8        0.500         0.499
   40        0.747         0.749
   60        0.898         0.906
   80        0.950         0.957
  100        0.972         0.977
  150        0.991         0.993

== P50 corrected for pH and temperature ==
Standard         pH=7.40 T=37C  P50= 26.8 mmHg
Acidosis         pH=7.20 T=37C  P50= 33.4 mmHg
Alkalosis        pH=7.60 T=37C  P50= 21.5 mmHg
Fever/exercise   pH=7.40 T=41C  P50= 33.4 mmHg
Hypothermia      pH=7.40 T=30C  P50= 18.2 mmHg
Working muscle   pH=7.20 T=39C  P50= 37.3 mmHg

== Hill plot slope (10-90% saturation, Severinghaus data) ==
n_H = 2.61, P50 = 26.1 mmHg
```

The fitted slope of about 2.6 is slightly below the 2.7 used in the Hill model, which illustrates that the Hill coefficient depends on the fitting range and data source.

#### Content, Delivery, Extraction, and Scenarios

```python
def so2_sev(p):
    return 1.0 / (23400.0 / (p**3 + 150.0 * p) + 1.0)

def cao2(hb, so2, po2, k=1.34, s=0.003):
    return k * hb * so2 + s * po2

hb, co = 15.0, 5.0
sa, sv = so2_sev(100), so2_sev(40)
ca, cv = cao2(hb, sa, 100), cao2(hb, sv, 40)
do2 = co * ca * 10
vo2 = co * (ca - cv) * 10
print(f"SaO2={sa:.3f} SvO2={sv:.3f}")
print(f"CaO2={ca:.2f} CvO2={cv:.2f} a-v diff={ca - cv:.2f} mL/dL")
print(f"DO2={do2:.0f} mL/min  VO2={vo2:.0f} mL/min  O2ER={vo2 / do2:.3f}")
dissolved = 0.003 * 100
print(f"Dissolved fraction of CaO2 = {dissolved / ca * 100:.1f}%")

print("\n== Scenarios (CO = 5 L/min, PaO2 = 100) ==")
print(f"{'Scenario':<28}{'CaO2':>7}{'DO2':>7}")
for lab, h, frac_hbco in [("Normal Hb 15", 15, 0.0), ("Anemia Hb 7", 7, 0.0), ("COHb 40% (Hb 15)", 15, 0.40)]:
    c = 1.34 * h * (1 - frac_hbco) * sa + 0.3
    print(f"{lab:<28}{c:>7.2f}{co * c * 10:>7.0f}")
c = 1.34 * 15 * sa + 0.3
print(f"{'Hb 15, CO 2.5 (low flow)':<28}{c:>7.2f}{2.5 * c * 10:>7.0f}")
```

**Output**



```
SaO2=0.977 SvO2=0.749
CaO2=19.95 CvO2=15.18 a-v diff=4.76 mL/dL
DO2=997 mL/min  VO2=238 mL/min  O2ER=0.239
Dissolved fraction of CaO2 = 1.5%

== Scenarios (CO = 5 L/min, PaO2 = 100) ==
Scenario                       CaO2    DO2
Normal Hb 15                  19.95    997
Anemia Hb 7                    9.47    473
COHb 40% (Hb 15)              12.09    604
Hb 15, CO 2.5 (low flow)      19.95    499
```

#### Carbon Monoxide, Altitude, and Myoglobin

```python
def so2_sev(p):
    return 1.0 / (23400.0 / (p**3 + 150.0 * p) + 1.0)

def so2_hill(p, p50=26.8, n=2.7):
    return p**n / (p50**n + p**n)

print("== Haldane equilibrium COHb (M = 220, alveolar PO2 100 mmHg) ==")
pb, M, po2 = 760.0, 220.0, 100.0
for ppm in (35, 100, 500, 1000):
    pco = ppm * 1e-6 * (pb - 47.0)
    r = M * pco / po2
    print(f"{ppm:>5} ppm  PCO={pco:6.3f} mmHg  COHb={r / (1 + r) * 100:5.1f}%")

print("\n== Alveolar gas equation (simplified, R = 1 at altitude) ==")
cases = [("Sea level", 0, 760, 40.0, 0.8), ("3000 m", 3000, 526, 33.0, 1.0),
         ("5500 m", 5500, 380, 25.0, 1.0), ("8848 m", 8848, 253, 7.5, 1.0)]
print(f"{'Site':<10}{'Pb':>5}{'PIO2':>7}{'PaCO2':>7}{'PAO2':>7}{'SO2 at PAO2':>13}")
for lab, h, pb_, pco2, r in cases:
    pio2 = 0.2093 * (pb_ - 47)
    pao2 = pio2 - pco2 / r
    print(f"{lab:<10}{pb_:>5}{pio2:>7.1f}{pco2:>7.1f}{pao2:>7.1f}{so2_sev(pao2):>13.2f}")

print("\n== Myoglobin vs hemoglobin ==")
for pp in (1, 2.8, 5, 10, 20, 40):
    print(f"PO2={pp:>5g}  Mb={pp / (2.8 + pp):.3f}  Hb={so2_hill(pp):.3f}")
```

**Output**



```
== Haldane equilibrium COHb (M = 220, alveolar PO2 100 mmHg) ==
   35 ppm  PCO= 0.025 mmHg  COHb=  5.2%
  100 ppm  PCO= 0.071 mmHg  COHb= 13.6%
  500 ppm  PCO= 0.356 mmHg  COHb= 44.0%
 1000 ppm  PCO= 0.713 mmHg  COHb= 61.1%

== Alveolar gas equation (simplified, R = 1 at altitude) ==
Site         Pb   PIO2  PaCO2   PAO2  SO2 at PAO2
Sea level   760  149.2   40.0   99.2         0.98
3000 m      526  100.3   33.0   67.3         0.93
5500 m      380   69.7   25.0   44.7         0.80
8848 m      253   43.1    7.5   35.6         0.68

== Myoglobin vs hemoglobin ==
PO2=    1  Mb=0.263  Hb=0.000
PO2=  2.8  Mb=0.500  Hb=0.002
PO2=    5  Mb=0.641  Hb=0.011
PO2=   10  Mb=0.781  Hb=0.065
PO2=   20  Mb=0.877  Hb=0.312
PO2=   40  Mb=0.935  Hb=0.747
```

These calculations are textbook-style models using linear or empirical simplifications. Real blood varies with temperature, pH, $P_{CO_2}$, 2,3-BPG, and Hb variants, so results should be treated as estimates.

---

### Comparative Respiratory Pigments

| Pigment | Metal and group | Occurrence | Features |
| --- | --- | --- | --- |
| Hemoglobin | Iron in heme | Vertebrates, many invertebrates, some bacteria and plants (leghemoglobin) | Intracellular in vertebrates, with cooperative binding |
| Erythrocruorin | Iron in heme | Annelids (for example, earthworms) and some other invertebrates | Giant extracellular multi-subunit Hb (about 3.6 MDa in earthworms), dissolved in plasma |
| Chlorocruorin | Iron in a modified heme | Some marine polychaete annelids | Green in dilute solution, extracellular |
| Hemocyanin | Two copper atoms per bound O₂ | Molluscs (for example, cephalopods and snails) and arthropods (for example, crabs and spiders) | Extracellular, blue when oxygenated, colorless when deoxygenated |
| Hemerythrin | Two non-heme iron atoms per bound O₂ | Some marine invertebrates (for example, sipunculid worms, brachiopods) | Often intracellular, violet-pink when oxygenated |

Additional comparative notes:

- **Antarctic icefishes** (Channichthyidae) lack hemoglobin and rely on O₂ dissolved in cold, oxygen-rich water, with large hearts and blood volumes.
- **Many fishes** show a Root effect, an extreme Bohr effect in which acidification reduces the O₂ capacity of Hb (not just its affinity). It supports O₂ secretion into the swim bladder and the eye.
- **Animals adapted to high altitude** (for example, llamas, bar-headed geese) often have Hb with high intrinsic O₂ affinity, though mechanisms vary by species.
- **Polymeric extracellular pigments** exert colloid osmotic pressure, so invertebrates with these pigments can carry large amounts of pigment without the viscosity and osmotic problems of intracellular packaging.

---

**Conclusion**

Oxygen transport depends on matching three components: the lung's ability to load O₂ onto hemoglobin, the circulation's ability to carry it, and the tissues' ability to extract and use it. Hemoglobin's cooperative T↔R transition produces a sigmoidal dissociation curve that is nearly flat where loading occurs and steep where unloading occurs. Allosteric effectors (H⁺, CO₂, temperature, and 2,3-BPG) tune the position of the curve to local metabolic demand. Oxygen content and delivery equations show that hemoglobin concentration, saturation, and cardiac output multiply, so a defect in any one of them can cause tissue hypoxia even with a normal $P_{aO_2}$. Abnormal hemoglobins, carbon monoxide, and methemoglobin illustrate how oxygen carrying can fail without lung disease, and why measurement choices (co-oximetry versus pulse oximetry) matter. Adaptation to altitude, exercise, and development shows that the system is regulated at several levels, from immediate chemoreflexes to HIF-driven erythropoiesis and population-level genetic differences.

**Related Topics**

- Carbon dioxide transport, bicarbonate buffering, and the Haldane effect
- Ventilation–perfusion matching and physiological shunt
- Pulmonary diffusion and diffusing capacity of the lung
- Acid–base physiology and respiratory compensation
- Hypoxia signaling: HIF pathway, EPO regulation, and erythropoiesis
- Sickle cell disease, thalassemias, and hemoglobinopathies
- Cardiovascular regulation of cardiac output and microcirculatory blood flow
- Oxygen utilization: mitochondrial oxidative phosphorylation and cytochrome c oxidase
- Altitude physiology, acclimatization, and diving physiology
- Fetal and placental gas exchange
- Respiratory pigments in invertebrates and the evolution of globins
- Blood storage, transfusion physiology, and hemoglobin-based oxygen carriers
## Fermentation Pathways


Fermentation is a set of anaerobic (oxygen-independent) metabolic routes in which an organic substrate, usually a sugar, is partially oxidized and the electrons removed are transferred to an endogenous organic electron acceptor derived from the substrate itself. No external terminal electron acceptor is used and no electron transport chain is required. Its biological function is to regenerate $\text{NAD}^+$ so that glycolysis can continue, and to produce a small amount of ATP by substrate-level phosphorylation. Different organisms reduce the glycolytic end product pyruvate (or a derivative of it) along different routes, giving distinct end products such as lactate, ethanol, acetate, formate, butyrate, butanol, propionate, and 2,3-butanediol.

### Prerequisite Refresher: Glycolysis and Redox Balance

**Glycolysis** is the ten-reaction cytosolic pathway that converts one glucose into two pyruvate. Its net equation is:

$$\text{Glucose} + 2\,\text{NAD}^+ + 2\,\text{ADP} + 2\,\text{P}_i \rightarrow 2\,\text{Pyruvate} + 2\,\text{NADH} + 2\,\text{H}^+ + 2\,\text{ATP} + 2\,\text{H}_2\text{O}$$

Two features matter for fermentation:

- **Substrate-level phosphorylation (SLP):** ATP is formed by direct transfer of a phosphoryl group from a high-energy intermediate to ADP. In glycolysis this occurs at phosphoglycerate kinase (1,3-bisphosphoglycerate → 3-phosphoglycerate) and pyruvate kinase (phosphoenolpyruvate → pyruvate).
- **The NAD$^+$ requirement:** Glyceraldehyde-3-phosphate dehydrogenase (GAPDH) oxidizes glyceraldehyde-3-phosphate using $\text{NAD}^+$ as the oxidant. The cellular pool of $\text{NAD}^+$ is small, so glycolysis stalls unless $\text{NADH}$ is reoxidized.

In aerobic cells, $\text{NADH}$ is reoxidized by the electron transport chain with $\text{O}_2$ as the terminal acceptor. When oxygen or a functional respiratory chain is unavailable, fermentation provides an alternative reoxidation route.

### Core Principles

1. **Redox balance is mandatory.** Every $\text{NADH}$ produced during substrate oxidation must be consumed by a reduction step in the same pathway:

$$\sum \text{NADH}_{\text{produced}} = \sum \text{NADH}_{\text{consumed}}$$

2. **No net oxidation of the substrate.** The mean oxidation state of carbon in the products equals that in the substrate. This is why fermentation products still contain most of the chemical energy of glucose.
3. **ATP comes from substrate-level phosphorylation.** Typical yields are 1 to 3 ATP per glucose. Some anaerobes also gain chemiosmotic energy (for example through sodium-pumping decarboxylases, ferredoxin-oxidizing complexes, or $\text{F}_1\text{F}_0$-ATPase running in reverse to build a proton gradient).
4. **High flux compensates for low yield.** Fermenting cells consume sugar rapidly, and the accumulating organic acids or solvents eventually become inhibitory.
5. **The branch point is pyruvate.** Most routes start from pyruvate or its immediate derivatives (acetyl-CoA, acetaldehyde, oxaloacetate, acetolactate).

```mermaid
flowchart TD
    A["Glucose"] --> B["Glycolysis: 2 pyruvate + 2 NADH + net 2 ATP"]
    B --> C{"How is NAD+ regenerated?"}
    C --> D["Lactate dehydrogenase"]
    C --> E["Pyruvate decarboxylase then alcohol dehydrogenase"]
    C --> F["Acetolactate synthase route"]
    C --> G["Pyruvate formate-lyase or pyruvate:ferredoxin oxidoreductase"]
    D --> D1["Lactic acid fermentation: lactate"]
    E --> E1["Alcoholic fermentation: ethanol + CO2"]
    F --> F1["Butanediol fermentation: 2,3-butanediol"]
    G --> G1["Mixed acid, butyrate/ABE, propionate routes"]
    D1 --> N["NAD+ regenerated"]
    E1 --> N
    F1 --> N
    G1 --> N
    N --> B
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 495" width="100%" role="img" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Fermentation Pathways: Pyruvate Fates and NAD+ Regeneration (svg_diagram)</title>
<rect x="0" y="0" width="820" height="495" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Fermentation Pathways: Pyruvate Fates and NAD+ Regeneration (svg_diagram)</text>
<rect x="20" y="195" width="100" height="50" rx="8" fill="#d6eaf8" stroke="#1f618d" stroke-width="2" />
<text x="70" y="225" text-anchor="middle" font-weight="bold" fill="#0b2a40" font-size="13">Glucose</text>
<line x1="120" y1="220" x2="166" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#fpArrow)" />
<rect x="170" y="175" width="150" height="90" rx="8" fill="#fdebd0" stroke="#af601a" stroke-width="2" />
<text x="245" y="200" text-anchor="middle" font-weight="bold" fill="#5a2e00" font-size="13">Glycolysis</text>
<text x="245" y="219" text-anchor="middle" fill="#5a2e00">net 2 ATP (SLP)</text>
<text x="245" y="237" text-anchor="middle" fill="#5a2e00">2 NAD+ → 2 NADH</text>
<line x1="320" y1="220" x2="366" y2="220" stroke="#333333" stroke-width="2" marker-end="url(#fpArrow)" />
<rect x="370" y="195" width="100" height="50" rx="8" fill="#f9e79f" stroke="#7d6608" stroke-width="2" />
<text x="420" y="225" text-anchor="middle" font-weight="bold" fill="#5a4a00" font-size="13">2 Pyruvate</text>
<line x1="470" y1="215" x2="556" y2="86" stroke="#333333" stroke-width="2" marker-end="url(#fpArrow)" />
<line x1="470" y1="219" x2="556" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#fpArrow)" />
<line x1="470" y1="223" x2="556" y2="288" stroke="#333333" stroke-width="2" marker-end="url(#fpArrow)" />
<line x1="470" y1="227" x2="556" y2="394" stroke="#333333" stroke-width="2" marker-end="url(#fpArrow)" />
<rect x="560" y="45" width="250" height="82" rx="8" fill="#d5f5e3" stroke="#1e8449" stroke-width="2" />
<text x="685" y="67" text-anchor="middle" font-weight="bold" fill="#0b3a1d" font-size="13">Lactic acid fermentation</text>
<text x="685" y="87" text-anchor="middle" fill="#0b3a1d">LDH: pyruvate + NADH → lactate</text>
<text x="685" y="105" text-anchor="middle" fill="#0b3a1d">Homolactic: 2 lactate per glucose</text>
<rect x="560" y="145" width="250" height="82" rx="8" fill="#fadbd8" stroke="#922b21" stroke-width="2" />
<text x="685" y="167" text-anchor="middle" font-weight="bold" fill="#641e16" font-size="13">Alcoholic fermentation</text>
<text x="685" y="187" text-anchor="middle" fill="#641e16">PDC: pyruvate → acetaldehyde + CO2</text>
<text x="685" y="205" text-anchor="middle" fill="#641e16">ADH: acetaldehyde + NADH → ethanol</text>
<rect x="560" y="245" width="250" height="82" rx="8" fill="#e8daef" stroke="#6c3483" stroke-width="2" />
<text x="685" y="267" text-anchor="middle" font-weight="bold" fill="#2e0f3d" font-size="13">Butanediol fermentation</text>
<text x="685" y="287" text-anchor="middle" fill="#2e0f3d">2 pyruvate → acetoin + 2 CO2</text>
<text x="685" y="305" text-anchor="middle" fill="#2e0f3d">acetoin + NADH → butanediol</text>
<rect x="560" y="345" width="250" height="100" rx="8" fill="#d4e6f1" stroke="#1f618d" stroke-width="2" />
<text x="685" y="367" text-anchor="middle" font-weight="bold" fill="#0b2a40" font-size="13">Mixed acid / clostridial routes</text>
<text x="685" y="387" text-anchor="middle" fill="#0b2a40">PFL or PFOR: pyruvate → acetyl-CoA</text>
<text x="685" y="405" text-anchor="middle" fill="#0b2a40">Acetate, ethanol, formate, succinate,</text>
<text x="685" y="423" text-anchor="middle" fill="#0b2a40">butyrate, butanol, acetone, H2, CO2</text>
<path d="M 685 445 L 685 470 L 245 470 L 245 268" fill="none" stroke="#1e8449" stroke-width="2.5" stroke-dasharray="6 4" marker-end="url(#fpArrowGreen)" />
<text x="465" y="487" text-anchor="middle" fill="#1e8449" font-weight="bold">NAD+ regenerated by every branch, allowing glycolysis to continue</text>
</svg>

### Energetics of Fermentation

Fermentation releases only a small fraction of the free energy available from glucose, because the products remain highly reduced.

| Process | Overall reaction | Approx. $\Delta G^{\circ\prime}$ (kJ per mol glucose) | ATP per glucose |
| --- | --- | --- | --- |
| Homolactic fermentation | Glucose → 2 lactate | −196 | 2 (SLP) |
| Alcoholic fermentation | Glucose → 2 ethanol + 2 $\text{CO}_2$ | −235 | 2 (SLP) |
| Complete aerobic oxidation | Glucose + 6 $\text{O}_2$ → 6 $\text{CO}_2$ + 6 $\text{H}_2\text{O}$ | −2870 | about 30–32 (consensus, mostly oxidative phosphorylation) |

Tabulated values differ slightly between sources and depend on the conditions assumed. ATP hydrolysis is about −30.5 kJ/mol under standard conditions.

**Standard-state conservation efficiency** can be estimated as the ratio of energy captured in ATP to energy released:

$$\eta_{\text{lactate}} \approx \frac{2 \times 30.5}{196} \approx 0.31 \qquad \eta_{\text{ethanol}} \approx \frac{2 \times 30.5}{235} \approx 0.26 \qquad \eta_{\text{aerobic}} \approx \frac{30 \times 30.5}{2870} \approx 0.32$$

[Inference: these are standard-state estimates. In vivo efficiencies depend on actual metabolite concentrations.] The calculation shows that fermentation is not necessarily inefficient at conserving the energy it releases. The low ATP yield arises because most of the free energy remains in the products (lactate, ethanol), which is why a fermenting cell must consume roughly 15 to 16 times more glucose than a respiring cell to produce the same ATP ($30/2 = 15$, $32/2 = 16$).

**Thermodynamic driving force for $\text{NAD}^+$ regeneration.** The free energy change of a redox step is:

$$\Delta G^{\circ\prime} = -nF\,\Delta E^{\circ\prime}$$

For lactate dehydrogenase, with $E^{\circ\prime}(\text{pyruvate}/\text{lactate}) \approx -0.19\ \text{V}$ and $E^{\circ\prime}(\text{NAD}^+/\text{NADH}) \approx -0.32\ \text{V}$:

$$\Delta E^{\circ\prime} \approx 0.13\ \text{V}, \qquad \Delta G^{\circ\prime} \approx -2 \times 96.485 \times 0.13 \approx -25\ \text{kJ/mol}$$

The reduction of pyruvate by $\text{NADH}$ is therefore strongly favorable, and the equilibrium lies far toward lactate under typical cellular conditions.

### Classification of Fermentation Types

| Type | Key enzyme(s) | Main end products | Representative organisms | ATP per glucose (SLP) |
| --- | --- | --- | --- | --- |
| Homolactic | Lactate dehydrogenase (LDH) | Lactate | *Lactococcus*, *Streptococcus*, many *Lactobacillus*; mammalian muscle and erythrocytes | 2 |
| Heterolactic | Phosphoketolase | Lactate, ethanol or acetate, $\text{CO}_2$ | *Leuconostoc*, *Limosilactobacillus (Lactobacillus) brevis* | 1 (with ethanol) |
| Bifid shunt | Fructose-6-phosphate phosphoketolase | Lactate and acetate (about 2:3) | *Bifidobacterium* | about 2.5 |
| Alcoholic (glycolytic) | Pyruvate decarboxylase (PDC), alcohol dehydrogenase (ADH) | Ethanol, $\text{CO}_2$ | *Saccharomyces cerevisiae*, many fungi, plant roots under hypoxia | 2 |
| Alcoholic (Entner–Doudoroff) | KDPG aldolase, PDC, ADH | Ethanol, $\text{CO}_2$ | *Zymomonas mobilis* | 1 |
| Mixed acid | Pyruvate formate-lyase (PFL) | Lactate, acetate, ethanol, succinate, formate or $\text{H}_2$ + $\text{CO}_2$ | *Escherichia coli*, *Salmonella*, *Shigella* | about 2–3 |
| 2,3-Butanediol | Acetolactate synthase, $\alpha$-acetolactate decarboxylase | 2,3-Butanediol, ethanol, $\text{CO}_2$, $\text{H}_2$ | *Enterobacter*, *Klebsiella*, *Serratia* | about 2 |
| Butyric acid / ABE | Thiolase, butyryl-CoA dehydrogenase, PFOR | Butyrate, acetate, $\text{CO}_2$, $\text{H}_2$; solventogenic: butanol, acetone, ethanol | *Clostridium butyricum*, *C. acetobutylicum* | about 3 (acidogenic phase) |
| Propionic acid | Methylmalonyl-CoA pathway or acrylate pathway | Propionate, acetate, $\text{CO}_2$ | *Propionibacterium* (*Acidipropionibacterium*) | see text |
| Homoacetogenic | Wood–Ljungdahl pathway | Acetate | *Acetobacterium woodii*, *Moorella thermoacetica* | SLP plus chemiosmotic gain |
| Stickland | Amino acid oxidation/reduction pairs | Ammonia, volatile fatty acids | *Clostridium sporogenes* | about 1 per amino acid pair [Inference: varies with the pair] |

### Lactic Acid Fermentation

#### Core reaction

$$\text{Pyruvate} + \text{NADH} + \text{H}^+ \rightleftharpoons \text{L-Lactate} + \text{NAD}^+$$

Net for homolactic fermentation:

$$\text{C}_6\text{H}_{12}\text{O}_6 + 2\,\text{ADP} + 2\,\text{P}_i \rightarrow 2\,\text{C}_3\text{H}_6\text{O}_3 + 2\,\text{ATP} + 2\,\text{H}_2\text{O}$$

The first form of the equation is the cofactor-level reaction. The second is the overall stoichiometry including the ATP and water terms of glycolysis.

#### Lactate dehydrogenase

- LDH is a tetramer built from two subunit types, H (heart) and M (muscle), giving five isozymes: LDH-1 ($\text{H}_4$) through LDH-5 ($\text{M}_4$).
- $\text{M}_4$-rich isozymes predominate in tissues with high glycolytic flux (skeletal muscle, liver) and favor pyruvate reduction.
- $\text{H}_4$-rich isozymes predominate in oxidative tissues (heart) and are inhibited by high pyruvate concentrations, which is consistent with a role in lactate oxidation.
- Many bacteria express stereospecific D-LDH or L-LDH, so lactic acid bacteria may produce D-lactate, L-lactate, or a racemic mixture.

#### Physiological roles in animals

- **Skeletal muscle:** During intense exercise, ATP demand exceeds mitochondrial supply, glycolysis accelerates, and lactate accumulates.
- **Erythrocytes:** Mature red blood cells lack mitochondria and depend on glycolysis, so they continuously convert pyruvate to lactate.
- **Cori cycle:** Lactate exported by muscle is taken up by the liver and converted back to glucose by gluconeogenesis. Gluconeogenesis from two pyruvate costs 6 ATP equivalents (4 ATP and 2 GTP), whereas the muscle gained only 2 ATP, so the cycle shifts metabolic cost to the liver.
- **Lactate shuttle:** Lactate is also an oxidizable fuel for heart, brain, and well-oxygenated muscle fibers, and a signaling molecule [Inference: the quantitative importance varies with tissue and conditions].
- **Lactate/pyruvate ratio:** Because LDH is near equilibrium, the ratio reflects the cytosolic $\text{NADH}/\text{NAD}^+$ ratio. It is roughly 10:1 at rest and rises under hypoxia (values vary).

#### Heterolactic fermentation (phosphoketolase pathway)

Heterolactic bacteria lack fructose-bisphosphate aldolase, so they cannot split fructose-1,6-bisphosphate. Instead:

1. Glucose is phosphorylated to glucose-6-phosphate (1 ATP consumed).
2. Glucose-6-phosphate is oxidized to 6-phosphogluconate and then decarboxylated to ribulose-5-phosphate, releasing $\text{CO}_2$ and producing 2 reduced cofactors.
3. Ribulose-5-phosphate is epimerized to xylulose-5-phosphate.
4. **Phosphoketolase** cleaves xylulose-5-phosphate into glyceraldehyde-3-phosphate and acetyl phosphate.
5. Glyceraldehyde-3-phosphate proceeds through the lower half of glycolysis to pyruvate (2 ATP formed, 1 NADH formed) and is reduced to lactate.
6. Acetyl phosphate is converted to acetyl-CoA, then reduced via acetaldehyde to ethanol, consuming 2 NADH.

Net:

$$\text{Glucose} \rightarrow \text{Lactate} + \text{Ethanol} + \text{CO}_2 \qquad (1\ \text{ATP})$$

The redox balance closes because 3 reduced cofactors are produced (two in the oxidative steps, one at GAPDH) and 3 are consumed (one at LDH, two in the ethanol branch). If an alternative electron acceptor such as fructose (reduced to mannitol) or oxygen is available, acetyl phosphate can instead be converted to acetate, yielding an extra ATP.

#### Bifid shunt

*Bifidobacterium* species use fructose-6-phosphate phosphoketolase to split fructose-6-phosphate into erythrose-4-phosphate and acetyl phosphate. A second phosphoketolase and transaldolase/transketolase reactions complete the pathway:

$$2\,\text{Glucose} \rightarrow 2\,\text{Lactate} + 3\,\text{Acetate} + 5\,\text{ATP}$$

This gives about 2.5 ATP per glucose, higher than classic homolactic fermentation.

#### Applications and effects

- Acidification (pH below about 4.6) and bacteriocin production inhibit spoilage organisms in yogurt, cheese, sauerkraut, kimchi, silage, and sourdough.
- Lactate also contributes to texture (casein coagulation) and flavor (diacetyl from citrate metabolism in some strains).
- Weak organic acids in their undissociated form enter cells, release protons in the cytoplasm, and collapse the pH gradient, which is part of the antimicrobial mechanism.

### Alcoholic Fermentation

#### Reactions

1. **Pyruvate decarboxylase (PDC)**, a thiamine pyrophosphate (TPP)-dependent enzyme, removes $\text{CO}_2$:

$$\text{Pyruvate} \rightarrow \text{Acetaldehyde} + \text{CO}_2$$

2. **Alcohol dehydrogenase (ADH)**, a zinc-containing enzyme in yeast, reduces acetaldehyde:

$$\text{Acetaldehyde} + \text{NADH} + \text{H}^+ \rightleftharpoons \text{Ethanol} + \text{NAD}^+$$

Net (glycolytic route):

$$\text{C}_6\text{H}_{12}\text{O}_6 + 2\,\text{ADP} + 2\,\text{P}_i \rightarrow 2\,\text{C}_2\text{H}_5\text{OH} + 2\,\text{CO}_2 + 2\,\text{ATP} + 2\,\text{H}_2\text{O}$$

The theoretical mass yield is 0.511 g ethanol and 0.489 g $\text{CO}_2$ per gram of glucose (the Gay-Lussac yield). Real fermentations typically reach roughly 90 to 95% of the theoretical ethanol yield because some carbon goes into biomass, glycerol, and by-products (values vary with strain and conditions).

#### Organisms and variants

- **Yeasts (*Saccharomyces*):** Use the glycolytic route. They tolerate ethanol concentrations of roughly 12 to 15% v/v or more depending on the strain, and ethanol toxicity (membrane fluidization, protein denaturation) eventually limits fermentation.
- **Crabtree effect:** Under high glucose, *S. cerevisiae* ferments to ethanol even in the presence of oxygen (overflow metabolism), repressing respiratory capacity.
- **Glycerol formation:** Early in fermentation, and when acetaldehyde is bound by sulfite, yeast reduces dihydroxyacetone phosphate to glycerol-3-phosphate (and then glycerol) to reoxidize $\text{NADH}$.
- ***Zymomonas mobilis*:** Uses the Entner–Doudoroff pathway, producing only 1 ATP per glucose but with high specific rates of sugar uptake and ethanol yields near theoretical, which makes it of interest for bioethanol production.
- **Plants:** Roots under flooding or oxygen deprivation induce PDC and ADH and produce ethanol and $\text{CO}_2$, partly sustaining glycolysis until oxygen returns. Ethanol can accumulate to toxic levels in sensitive species.
- **Animals:** Animals generally lack PDC and do not ferment to ethanol. Some exceptions exist, such as the crucian carp (*Carassius carassius*), which converts lactate to ethanol in muscle during winter anoxia and excretes it across the gills [Inference: the mechanistic details of the pyruvate-to-acetaldehyde step are still being studied].

#### Applications

Brewing, winemaking, distilling, bread leavening (the released $\text{CO}_2$ expands dough, and ethanol largely evaporates during baking), and industrial bioethanol.

### Mixed Acid Fermentation

Facultative enteric bacteria such as *E. coli* ferment glucose to a mixture of acids and ethanol under anaerobic conditions.

#### Key steps

1. **Glycolysis** produces pyruvate and $\text{NADH}$.
2. **Pyruvate formate-lyase (PFL)** cleaves pyruvate:

$$\text{Pyruvate} + \text{CoA} \rightarrow \text{Acetyl-CoA} + \text{Formate}$$

PFL is a glycyl radical enzyme. It is activated by a SAM-dependent activating enzyme and is irreversibly inactivated by oxygen, so it functions only under anaerobic conditions.

3. **Acetyl-CoA** is partitioned:
   - Phosphotransacetylase (Pta) and acetate kinase (AckA) convert it to acetate and generate 1 ATP.
   - Alcohol/aldehyde dehydrogenase (AdhE) reduces it to ethanol, consuming 2 NADH.
4. **Lactate** forms via LDH (LdhA), especially at lower pH.
5. **Succinate** forms through phosphoenolpyruvate carboxylation to oxaloacetate, then malate, fumarate, and finally succinate via fumarate reductase.
6. **Formate** is split by the formate hydrogenlyase (FHL) complex into $\text{H}_2$ and $\text{CO}_2$, which relieves acidification at lower pH:

$$\text{HCOO}^- + \text{H}^+ \rightarrow \text{H}_2 + \text{CO}_2$$

An idealized stoichiometry that balances atoms and redox is:

$$\text{Glucose} + \text{H}_2\text{O} \rightarrow \text{Ethanol} + \text{Acetate} + 2\,\text{Formate} \quad (3\ \text{ATP})$$

Actual product ratios depend on pH, growth rate, and gas partial pressures.

#### Regulation

Anaerobic induction of *pflB* and other fermentation genes depends on the oxygen-sensing transcription factor FNR and the ArcB/ArcA two-component system, which responds to the redox state of the quinone pool.

#### Diagnostic tests

| Test | Principle | Positive result |
| --- | --- | --- |
| Methyl red (MR) | pH indicator detects strong acidification (below about pH 4.4) | Red |
| Voges–Proskauer (VP) | Detects acetoin, a precursor of 2,3-butanediol | Pink to red |

Typical results: *E. coli* and *Salmonella* are MR-positive and VP-negative. *Enterobacter* and *Klebsiella* are MR-negative and VP-positive. Strains vary.

### 2,3-Butanediol Fermentation

Organisms such as *Enterobacter aerogenes* and *Klebsiella pneumoniae* divert pyruvate to neutral products, limiting acidification.

1. **Acetolactate synthase (TPP-dependent):** 2 pyruvate → $\alpha$-acetolactate + $\text{CO}_2$
2. **$\alpha$-Acetolactate decarboxylase:** $\alpha$-acetolactate → acetoin + $\text{CO}_2$
3. **Butanediol dehydrogenase:** acetoin + $\text{NADH}$ + $\text{H}^+$ → 2,3-butanediol + $\text{NAD}^+$

An idealized overall balance is:

$$2\,\text{Glucose} \rightarrow \text{2,3-Butanediol} + 2\,\text{Ethanol} + 4\,\text{CO}_2 + \text{H}_2$$

Real cultures produce additional acids and varying $\text{H}_2$. Because the pathway releases large amounts of $\text{CO}_2$ and produces neutral end products, it favors growth at lower pH. 2,3-Butanediol is studied as a platform chemical for solvents, polymers, and fuel additives.

### Butyric Acid and Acetone–Butanol–Ethanol (ABE) Fermentation

Obligately anaerobic *Clostridium* species oxidize pyruvate with **pyruvate:ferredoxin oxidoreductase (PFOR)** instead of PFL:

$$\text{Pyruvate} + \text{CoA} + \text{Fd}_{\text{ox}} \rightarrow \text{Acetyl-CoA} + \text{CO}_2 + \text{Fd}_{\text{red}}$$

Reduced ferredoxin is reoxidized by hydrogenase, releasing $\text{H}_2$ and providing a route to dispose of electrons without reducing organic compounds.

#### Acidogenic phase (butyrate formation)

1. 2 Acetyl-CoA → acetoacetyl-CoA (thiolase)
2. Acetoacetyl-CoA → 3-hydroxybutyryl-CoA → crotonyl-CoA → butyryl-CoA. The last step is catalyzed by an electron-bifurcating butyryl-CoA dehydrogenase–electron transfer flavoprotein complex.
3. Butyryl-CoA → butyryl phosphate → butyrate, with ATP formed by butyrate kinase.

An idealized stoichiometry is:

$$\text{Glucose} \rightarrow \text{Butyrate} + 2\,\text{CO}_2 + 2\,\text{H}_2 \quad (\approx 3\ \text{ATP})$$

Cultures typically also make acetate.

#### Solventogenic phase (ABE)

As acids accumulate and pH falls, *C. acetobutylicum* shifts toward solvent production, often coinciding with the onset of sporulation:

- Acetoacetyl-CoA:acetate/butyrate CoA-transferase re-assimilates acids, forming acetoacetate, which acetoacetate decarboxylase converts to **acetone**.
- Butyryl-CoA is reduced via butyraldehyde to **butanol**.
- Acetyl-CoA can be reduced to **ethanol**.

The classic product ratio is about 3:6:1 (acetone : butanol : ethanol), although the value varies with strain and conditions. The Weizmann process used this fermentation industrially in the early twentieth century, and it has been revisited for biobutanol.

### Propionic Acid Fermentation

*Propionibacterium* (now often *Acidipropionibacterium* or *Cutibacterium*, depending on the species) ferments lactate or sugars to propionate, acetate, and $\text{CO}_2$:

$$3\,\text{Lactate} \rightarrow 2\,\text{Propionate} + \text{Acetate} + \text{CO}_2 + \text{H}_2\text{O}$$

#### Methylmalonyl-CoA (succinate) pathway

1. Lactate is oxidized to pyruvate.
2. Methylmalonyl-CoA transcarboxylase transfers a carboxyl group from methylmalonyl-CoA to pyruvate, forming oxaloacetate and propionyl-CoA.
3. Oxaloacetate is reduced to malate, then fumarate, then succinate (fumarate reductase).
4. Succinate is activated to succinyl-CoA by CoA transfer from propionyl-CoA, which releases propionate.
5. Succinyl-CoA is isomerized to methylmalonyl-CoA by the vitamin B$_{12}$-dependent methylmalonyl-CoA mutase.

The acrylate pathway in organisms such as *Megasphaera elsdenii* and *Clostridium propionicum* converts lactate through lactyl-CoA and acryloyl-CoA to propionyl-CoA. Propionic fermentation gives Swiss-type cheeses their flavor, and $\text{CO}_2$ forms the characteristic eyes. *Propionibacterium* is also an industrial source of vitamin B$_{12}$.

### Homoacetogenesis and the Stickland Reaction

**Homoacetogens** such as *Acetobacterium woodii* use the **Wood–Ljungdahl pathway** to reduce $\text{CO}_2$ to acetate, so that sugars are fermented almost entirely to acetate:

$$\text{Glucose} \rightarrow 3\,\text{Acetate}$$

Energy conservation includes SLP and ion-motive force (for example through sodium-translocating complexes).

The **Stickland reaction** couples the oxidation of one amino acid (an electron donor such as alanine, leucine, or valine) with the reduction of another (an acceptor such as glycine or proline). It operates in proteolytic clostridia and produces ammonia, volatile fatty acids, and the characteristic odor of putrefaction.

### Fermentation in Animals and Other Eukaryotes

| Organism group | Pathway | End products | Comment |
| --- | --- | --- | --- |
| Vertebrate skeletal muscle, erythrocytes | Lactic | Lactate | Cori cycle returns carbon to glucose in the liver |
| Marine mollusks (for example mussels, oysters) | Opine pathways and succinate/propionate routes | Alanopine, strombine, succinate, propionate | Opine dehydrogenases couple pyruvate, an amino acid, and $\text{NADH}$ |
| Parasitic helminths (for example *Ascaris*) | Malate dismutation | Succinate, propionate, acetate | Fumarate reductase uses rhodoquinone as electron carrier |
| Crucian carp, goldfish | Ethanol formation | Ethanol | Winter anoxia tolerance |
| Yeasts and fungi | Alcoholic | Ethanol, $\text{CO}_2$ | Also ferment under aerobic high-glucose conditions |
| Plants under hypoxia | Alcoholic and lactic | Ethanol, lactate | Cytoplasmic acidification activates PDC |

### Interspecies Hydrogen Transfer and Syntrophy

The $\text{NAD}^+/\text{NADH}$ couple ($E^{\circ\prime} \approx -0.32\ \text{V}$) is less electronegative than $\text{H}^+/\text{H}_2$ at standard conditions ($E^{\circ\prime} \approx -0.41\ \text{V}$), so transfer of electrons from $\text{NADH}$ to protons is thermodynamically unfavorable unless the partial pressure of $\text{H}_2$ is kept very low. In anaerobic communities (rumen, sediments, digesters), hydrogen-consuming partners such as methanogens or sulfate reducers maintain low $\text{H}_2$. This allows fermenters to shift toward more oxidized products (acetate, $\text{H}_2$, $\text{CO}_2$) and produce more ATP. In the rumen, volatile fatty acids (acetate, propionate, butyrate) from microbial fermentation provide a major portion of the host's energy supply (often cited as roughly 70%).

### Regulation and Physiology

- **Pasteur effect:** Lowering oxygen increases glycolytic flux in many cells. Phosphofructokinase-1 is inhibited by ATP and citrate and activated by AMP and ADP, so falling ATP from reduced respiration accelerates glycolysis.
- **Crabtree and Warburg effects:** Crabtree-positive yeasts and many proliferating or cancerous cells convert glucose to ethanol or lactate even when oxygen is available. Proposed explanations include rapid ATP generation, supply of biosynthetic precursors, and redox balance [Inference: the relative importance of these explanations is debated and varies by cell type].
- **Hypoxia response in animals:** The transcription factor HIF-1 upregulates glycolytic enzymes, LDHA, and pyruvate dehydrogenase kinase (which inhibits the pyruvate dehydrogenase complex), diverting pyruvate toward lactate.
- **Acid and solvent stress:** Undissociated acids diffuse into cells and acidify the cytoplasm, and solvents such as ethanol and butanol disrupt membranes. These effects eventually limit fermentation yields.
- **Bacterial regulation:** Oxygen, redox state, pH, and substrate availability control expression of fermentation genes through FNR, ArcA/ArcB, catabolite repression, and pH-responsive systems.

### Industrial and Food Applications

| Product | Fermentation type | Typical organisms |
| --- | --- | --- |
| Yogurt, cheese | Homolactic | *Streptococcus thermophilus*, *Lactobacillus delbrueckii* subsp. *bulgaricus* |
| Sauerkraut, kimchi | Heterolactic and homolactic | *Leuconostoc*, *Lactiplantibacillus* |
| Sourdough | Lactic plus alcoholic | Lactic acid bacteria with yeasts |
| Beer, wine, spirits | Alcoholic | *Saccharomyces cerevisiae*, *S. pastorianus* |
| Bread | Alcoholic | *S. cerevisiae* |
| Bioethanol | Alcoholic | *S. cerevisiae*, *Z. mobilis* |
| Swiss cheese | Propionic | *Propionibacterium freudenreichii* |
| Acetone, butanol | ABE | *Clostridium acetobutylicum* |
| 2,3-Butanediol | Butanediol | *Klebsiella*, *Enterobacter* |
| Polylactic acid (PLA) feedstock | Homolactic | *Lactobacillus*, engineered strains |

**Vinegar note:** Industrial usage often calls vinegar production "acetic acid fermentation," but *Acetobacter* and *Gluconobacter* oxidize ethanol to acetic acid using oxygen as terminal acceptor. By the strict biochemical definition it is an incomplete oxidation, not a fermentation.

### Laboratory Methods

- **Durham tubes:** Inverted small tubes in carbohydrate broth capture gas produced by fermentation ($\text{CO}_2$, $\text{H}_2$).
- **Phenol red or bromocresol purple carbohydrate broths:** Color change from acid production indicates fermentation of a specific sugar.
- **Methyl red and Voges–Proskauer tests:** Distinguish mixed acid from butanediol fermenters (see above).
- **Yeast fermentation respirometers:** Measure $\text{CO}_2$ volume or pressure over time under varied sugar, temperature, or inhibitor conditions.
- **Enzymatic assays:** LDH and ADH activities are followed by absorbance at 340 nm, where $\text{NADH}$ absorbs and $\text{NAD}^+$ does not. The molar absorptivity of $\text{NADH}$ at 340 nm is $\varepsilon \approx 6.22\ \text{mM}^{-1}\text{cm}^{-1}$.
- **HPLC and gas chromatography:** Quantify organic acids, alcohols, and gases in culture supernatants.
- **Redox balance checks:** Compare moles of products with substrate consumed to verify carbon and electron recovery.

The Beer–Lambert relation used for enzyme assays is:

$$A = \varepsilon\, c\, l$$

### Worked Examples

**Example**

**Part 1: Mass yield and ATP from alcoholic fermentation.** Calculate the theoretical ethanol, $\text{CO}_2$, and ATP produced from 100 g glucose, and the values if 92% of the glucose is fermented to ethanol (the remainder going to biomass and by-products).

```python
M_GLC, M_ETOH, M_CO2 = 180.16, 46.07, 44.01   # g/mol

def ethanol_fermentation(glucose_g, fraction=1.0):
    n_glc = glucose_g / M_GLC            # mol glucose supplied
    n_ferm = n_glc * fraction            # mol glucose fermented to ethanol
    ethanol_g = 2 * n_ferm * M_ETOH      # 2 ethanol per glucose
    co2_g = 2 * n_ferm * M_CO2           # 2 CO2 per glucose
    atp_mol = 2 * n_ferm                 # 2 net ATP (substrate-level) per glucose
    return ethanol_g, co2_g, atp_mol

for label, frac in [("Theoretical", 1.0), ("At 92% fermented", 0.92)]:
    e, c, a = ethanol_fermentation(100.0, frac)
    print(f"{label}: ethanol {e:.2f} g, CO2 {c:.2f} g, ATP {a:.2f} mol")
```

**Output**

```text
Theoretical: ethanol 51.14 g, CO2 48.86 g, ATP 1.11 mol
At 92% fermented: ethanol 47.05 g, CO2 44.95 g, ATP 1.02 mol
```

In the theoretical case, ethanol and $\text{CO}_2$ masses sum to 100 g, confirming mass conservation. Real yields vary with strain, medium, and conditions.

**Part 2: Atom balance and substrate-level ATP for fermentation equations.** The script checks that each idealized equation conserves C, H, and O and lists the substrate-level ATP per reaction as written (chemiosmotic contributions excluded).

```python
import re
from collections import Counter

def parse(formula):
    counts = Counter()
    for element, n in re.findall(r"([A-Z][a-z]?)(\d*)", formula):
        counts[element] += int(n) if n else 1
    return counts

def side_total(terms):
    total = Counter()
    for coeff, formula in terms:
        for element, n in parse(formula).items():
            total[element] += coeff * n
    return total

GLC = "C6H12O6"
pathways = [
    ("Homolactic (1 glucose)",
        [(1, GLC)], [(2, "C3H6O3")], 2),
    ("Alcoholic, yeast (1 glucose)",
        [(1, GLC)], [(2, "C2H6O"), (2, "CO2")], 2),
    ("Heterolactic (1 glucose)",
        [(1, GLC)], [(1, "C3H6O3"), (1, "C2H6O"), (1, "CO2")], 1),
    ("Bifid shunt (2 glucose)",
        [(2, GLC)], [(2, "C3H6O3"), (3, "C2H4O2")], 5),
    ("Mixed acid, idealized (1 glucose + 1 H2O)",
        [(1, GLC), (1, "H2O")], [(1, "C2H6O"), (1, "C2H4O2"), (2, "CH2O2")], 3),
    ("Butyrate, Clostridium (1 glucose)",
        [(1, GLC)], [(1, "C4H8O2"), (2, "CO2"), (2, "H2")], 3),
    ("2,3-Butanediol, idealized (2 glucose)",
        [(2, GLC)], [(1, "C4H10O2"), (2, "C2H6O"), (4, "CO2"), (1, "H2")], 4),
    ("Propionate, from lactate (3 lactate)",
        [(3, "C3H6O3")],
        [(2, "C3H6O2"), (1, "C2H4O2"), (1, "CO2"), (1, "H2O")], 1),
]

for name, lhs, rhs, atp in pathways:
    status = "balanced" if side_total(lhs) == side_total(rhs) else "UNBALANCED"
    print(f"{name}: {status}, ATP = {atp}")
```

**Output**

```text
Homolactic (1 glucose): balanced, ATP = 2
Alcoholic, yeast (1 glucose): balanced, ATP = 2
Heterolactic (1 glucose): balanced, ATP = 1
Bifid shunt (2 glucose): balanced, ATP = 5
Mixed acid, idealized (1 glucose + 1 H2O): balanced, ATP = 3
Butyrate, Clostridium (1 glucose): balanced, ATP = 3
2,3-Butanediol, idealized (2 glucose): balanced, ATP = 4
Propionate, from lactate (3 lactate): balanced, ATP = 1
```

The equations are idealized, and real cultures form product mixtures whose ratios vary with organism, pH, and gas pressure. Because the equations are atom-balanced and no external oxidant appears, each also satisfies redox balance.

**Part 3: LDH activity from a spectrophotometric assay.** Pyruvate reduction is followed at 340 nm as $\text{NADH}$ is consumed. The absorbance decreases by 0.311 per minute in a 1 cm cuvette with a total volume of 3.0 mL. The assay contained 50 µL of extract at 2.0 mg protein/mL. One unit (U) is 1 µmol substrate converted per minute.

Rate of $\text{NADH}$ consumption:

$$\frac{\Delta c}{\Delta t} = \frac{0.311\ \text{min}^{-1}}{6.22\ \text{mM}^{-1}\text{cm}^{-1} \times 1\ \text{cm}} = 0.0500\ \text{mM/min} = 0.0500\ \mu\text{mol mL}^{-1}\text{min}^{-1}$$

Activity in the cuvette:

$$0.0500\ \mu\text{mol mL}^{-1}\text{min}^{-1} \times 3.0\ \text{mL} = 0.150\ \text{U}$$

Protein added: $0.050\ \text{mL} \times 2.0\ \text{mg/mL} = 0.10\ \text{mg}$. Specific activity:

$$\frac{0.150\ \text{U}}{0.10\ \text{mg}} = 1.5\ \text{U/mg}$$

Results assume a linear initial rate and saturating substrate. Actual measurements depend on pH, temperature, and buffer.

### Common Misconceptions

- **"Fermentation requires the absence of oxygen."** Many fermentations occur in oxygen's presence (Crabtree effect in yeast, aerobic glycolysis in proliferating cells, aerotolerant lactic acid bacteria). What defines fermentation is the use of an endogenous organic electron acceptor and the absence of an electron transport chain for $\text{NAD}^+$ regeneration.
- **"Converting pyruvate to lactate or ethanol makes ATP."** These steps only regenerate $\text{NAD}^+$. The ATP comes from earlier glycolytic steps.
- **"Fermentation is the same as anaerobic respiration."** Anaerobic respiration uses an electron transport chain with an exogenous terminal acceptor other than oxygen (nitrate, sulfate, fumarate), and generates ATP chemiosmotically.
- **"Lactate causes delayed-onset muscle soreness."** Lactate levels return toward baseline within roughly an hour after exercise (varies with intensity), and delayed-onset soreness appears a day or more later. Current evidence points to muscle microdamage and inflammation instead.
- **"All fermentations release $\text{CO}_2$."** Homolactic fermentation does not.
- **"Fermentation is wasteful because ATP yield is low."** Standard-state energy conservation efficiency is comparable to aerobic respiration. The low yield reflects the large amount of free energy remaining in the products.
- **"Vinegar production is a fermentation."** Acetic acid bacteria oxidize ethanol with oxygen, so the process is a partial oxidation despite the common name.

**Key Points**

- Fermentation regenerates $\text{NAD}^+$ by reducing pyruvate or a derivative using $\text{NADH}$, so that glycolysis can proceed without oxygen or a respiratory chain.
- ATP is produced by substrate-level phosphorylation only (typically 1 to 3 ATP per glucose), with some anaerobes adding chemiosmotic energy conservation.
- Redox balance, $\sum \text{NADH}_{\text{produced}} = \sum \text{NADH}_{\text{consumed}}$, constrains every fermentation pathway.
- Major types are lactic (homo- and heterolactic, bifid shunt), alcoholic, mixed acid, butanediol, butyrate/ABE, propionic, homoacetogenic, and Stickland fermentations. Each is defined by its key enzymes and end products.
- Diagnostic tests (methyl red, Voges–Proskauer) and spectrophotometric enzyme assays at 340 nm are standard tools.
- Regulation integrates oxygen, redox state, pH, and gene expression (Pasteur effect, Crabtree effect, HIF-1, FNR, ArcA).
- Fermentation underlies food preservation and flavor, brewing, bread, biofuels, and bulk chemical production, and operates in animals during hypoxia.

**Conclusion**

Fermentation pathways are variations on a single biochemical solution to the problem of redox balance: reoxidize the $\text{NADH}$ formed in sugar oxidation by reducing an intermediate of the same substrate. Different enzymes at the pyruvate branch point produce lactate, ethanol, mixed acids, butanediol, butyrate and solvents, or propionate, with ATP yields set by the available substrate-level phosphorylation steps. Understanding the stoichiometry, energetics, and regulation of these routes explains both the physiology of anaerobic and hypoxic cells and the wide range of food and industrial processes that depend on them.

**Related Topics**

- Glycolysis, its regulation, and the Pasteur, Crabtree, and Warburg effects
- Lactate dehydrogenase isozymes, the Cori cycle, and the lactate shuttle
- Anaerobic respiration with alternative terminal electron acceptors
- Entner–Doudoroff and pentose phosphate pathways
- Wood–Ljungdahl pathway and acetogenic metabolism
- Syntrophy, interspecies hydrogen transfer, and rumen microbiology
- Industrial fermentation engineering and metabolic engineering of biofuel and chemical production
- Hypoxia signaling (HIF-1) and metabolic reprogramming in disease
- Food microbiology: starter cultures, probiotics, and fermented foods
- Pyruvate dehydrogenase complex regulation and pyruvate metabolism
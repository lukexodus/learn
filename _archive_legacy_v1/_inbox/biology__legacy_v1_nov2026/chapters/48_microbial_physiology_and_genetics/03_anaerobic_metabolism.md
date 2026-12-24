## Anaerobic Metabolism

<syllabot_broad_topic/>

### Introduction and Scope

**Anaerobic metabolism** encompasses the biochemical strategies by which microorganisms (and some eukaryotes) conserve energy and synthesize cellular material in the absence of molecular oxygen (O₂). Without O₂ as terminal electron acceptor, cells rely on three broad solutions:

| Strategy | Terminal electron acceptor | ATP synthesis mainly by | Typical yield |
| --- | --- | --- | --- |
| **Fermentation** | An endogenous organic compound derived from the substrate | Substrate-level phosphorylation (SLP) | Low (about 1-4 ATP per hexose) |
| **Anaerobic respiration** | An exogenous inorganic or organic molecule other than O₂ (NO₃⁻, Fe³⁺, SO₄²⁻, fumarate, CO₂, and others) | Electron transport phosphorylation (PMF-driven ATP synthase) | Moderate to high, depending on acceptor |
| **Anoxygenic photosynthesis / lithotrophic and syntrophic variants** | Light-driven or inorganic redox coupling | Photophosphorylation, PMF, or electron bifurcation and energy-conserving hydrogenases | Variable |

Anaerobic metabolism dominates anoxic habitats such as sediments, flooded soils, the animal gut, wastewater digesters, the deep subsurface, and abscesses. It was also the ancestral mode of life on early Earth, since the atmosphere was anoxic before the rise of oxygenic photosynthesis [Inference: based on geochemical and phylogenomic reconstruction].

**Key Points**

- Anaerobes differ in their oxygen relationship: **obligate anaerobes** (killed or inhibited by O₂), **aerotolerant anaerobes** (grow with or without O₂ but do not use it), and **facultative anaerobes** (switch to aerobic respiration when O₂ is available).
- Energy yield depends on the redox span between donor and acceptor. Lower-potential acceptors give lower yields, which shapes community structure and growth rates.
- Many anaerobic reactions operate close to the thermodynamic limit and require **syntrophic partnerships** to proceed.
- Gene presence suggests metabolic potential only, and activity must be confirmed experimentally.

### Oxygen Relationships and Anaerobiosis

| Category | O₂ effect | Mechanism | Examples |
| --- | --- | --- | --- |
| Obligate aerobe | Required | Respiration requires O₂ | *Micrococcus luteus*, *Mycobacterium tuberculosis* (largely) |
| Facultative anaerobe | Grows with or without; prefers O₂ | Respires O₂ when available, ferments or respires other acceptors otherwise | *Escherichia coli*, *Bacillus subtilis*, *Saccharomyces cerevisiae* |
| Microaerophile | Needs low O₂ (about 2-10%) | Sensitive to high O₂ levels | *Campylobacter jejuni*, *Helicobacter pylori* |
| Aerotolerant anaerobe | Grows regardless of O₂ but does not respire it | Fermentative, with protective enzymes | *Streptococcus pyogenes*, many lactic acid bacteria |
| Obligate anaerobe | Inhibited or killed | Oxygen-sensitive enzymes, lack of protection | *Clostridium* spp., *Bacteroides*, methanogens |

#### Reactive Oxygen Species and Protective Enzymes

Oxygen toxicity arises from partially reduced species formed when O₂ accepts electrons from flavoenzymes and other redox centers:

$$\text{O}_2 \xrightarrow{e^-} \text{O}_2^{\bullet-} \xrightarrow{e^-,\,2\text{H}^+} \text{H}_2\text{O}_2 \xrightarrow{e^-,\,\text{H}^+} \text{HO}^{\bullet} + \text{H}_2\text{O}$$

| Enzyme | Reaction | Distribution |
| --- | --- | --- |
| Superoxide dismutase (SOD) | $2\,\text{O}_2^{\bullet-} + 2\,\text{H}^+ \rightarrow \text{H}_2\text{O}_2 + \text{O}_2$ | Aerobes, facultatives, many aerotolerant anaerobes |
| Catalase | $2\,\text{H}_2\text{O}_2 \rightarrow 2\,\text{H}_2\text{O} + \text{O}_2$ | Most aerobes and facultatives; absent in many strict anaerobes |
| Peroxidase | $\text{H}_2\text{O}_2 + \text{NADH} + \text{H}^+ \rightarrow 2\,\text{H}_2\text{O} + \text{NAD}^+$ | Lactic acid bacteria and others |
| Superoxide reductase (SOR) | $\text{O}_2^{\bullet-} + e^- + 2\,\text{H}^+ \rightarrow \text{H}_2\text{O}_2$ | Many anaerobes (for example *Desulfovibrio*) |

Many strict anaerobes carry oxygen-sensitive enzymes (for example pyruvate:ferredoxin oxidoreductase, [FeFe] hydrogenases, and glycyl radical enzymes) that are irreversibly damaged by O₂, which is one reason oxygen is inhibitory even for organisms with some detoxification capacity.

### Thermodynamic Foundations

Energy conservation requires coupling an electron donor to an electron acceptor. The standard free energy change is:

$$\Delta G^{\circ\prime} = -nF\,\Delta E_0'$$

where $n$ is the number of electrons, $F = 96.485\ \text{kJ}\,\text{V}^{-1}\,\text{mol}^{-1}$, and $\Delta E_0' = E_0'(\text{acceptor}) - E_0'(\text{donor})$. Under non-standard conditions:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

where $Q$ is the reaction quotient.

| Redox couple | Approximate $E_0'$ (V, pH 7) |
| --- | --- |
| O₂ / H₂O | +0.82 |
| NO₃⁻ / N₂ | +0.75 |
| Mn⁴⁺ / Mn²⁺ (as MnO₂) | about +0.4 (varies by mineral phase) |
| NO₃⁻ / NO₂⁻ | +0.43 |
| Fe³⁺ / Fe²⁺ (as Fe(OH)₃ at pH 7) | about −0.05 to +0.2 (strongly depends on mineral and ligands) |
| Fumarate / succinate | +0.03 |
| DMSO / DMS | +0.16 |
| SO₄²⁻ / H₂S | −0.22 |
| CO₂ / CH₄ | −0.24 |
| S⁰ / H₂S | −0.27 |
| CO₂ / acetate | −0.29 |
| NAD⁺ / NADH | −0.32 |
| 2H⁺ / H₂ | −0.41 |
| Ferredoxin (oxidized / reduced) | about −0.40 (range −0.34 to −0.50) |

Values are approximate and vary with pH, speciation, and mineral phase.

**Example: Free Energy of Denitrification Versus Sulfate Reduction with H₂**

For nitrate reduction to N₂ with H₂ as donor ($n = 10$ electrons per N₂ formed):

$$\Delta E_0' = 0.75 - (-0.41) = 1.16\ \text{V}, \qquad \Delta G^{\circ\prime} = -10 \times 96.485 \times 1.16 \approx -1119\ \text{kJ per mol N}_2$$

For sulfate reduction with H₂ ($n = 8$ electrons per SO₄²⁻):

$$\Delta E_0' = -0.22 - (-0.41) = 0.19\ \text{V}, \qquad \Delta G^{\circ\prime} = -8 \times 96.485 \times 0.19 \approx -147\ \text{kJ per mol SO}_4^{2-}$$

(The approximation gives about −147 kJ, compared with a tabulated value of about −152 kJ.) Per electron, nitrate respiration releases roughly six times more energy than sulfate respiration, which explains why denitrifiers outcompete sulfate reducers when nitrate is available.

#### The Redox Tower and Electron Acceptor Succession

Acceptors are used in order of decreasing energy yield when the organism or community can choose:

```mermaid
flowchart TD
    A["O2 (highest energy yield)"] --> B["NO3- (denitrification)"]
    B --> C["Mn(IV) reduction"]
    C --> D["Fe(III) reduction"]
    D --> E["SO4 2- reduction"]
    E --> F["CO2 reduction (methanogenesis, acetogenesis)"]
    F --> G["Fermentation (no external acceptor)"]
```

In stratified sediments, this sequence appears as vertical zones from the oxic surface to deeper methanogenic layers [real profiles vary with organic matter supply, transport, and mineralogy].

### Fermentation

Fermentation is a catabolic process in which an organic substrate serves as both electron donor and (after internal rearrangement) electron acceptor. The key requirement is to **reoxidize NADH** produced in oxidative steps, so that glycolysis can continue.

#### Glycolysis and Redox Balance

In the Embden-Meyerhof-Parnas (EMP) pathway, one glucose yields 2 pyruvate, 2 ATP (net, by SLP), and 2 NADH:

$$\text{C}_6\text{H}_{12}\text{O}_6 + 2\,\text{NAD}^+ + 2\,\text{ADP} + 2\,\text{P}_i \rightarrow 2\,\text{pyruvate} + 2\,\text{NADH} + 2\,\text{H}^+ + 2\,\text{ATP} + 2\,\text{H}_2\text{O}$$

Without an external acceptor, pyruvate (or a derivative) is reduced by NADH, regenerating NAD⁺.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img">
<title>Fermentation Pathways from Pyruvate (svg_diagram)</title>
<rect x="0" y="0" width="720" height="400" fill="#ffffff" stroke="#cbd5e1" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Fermentation Pathways from Pyruvate (svg_diagram)</text>
<rect x="290" y="44" width="140" height="36" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="360" y="67" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">Glucose (EMP)</text>
<line x1="360" y1="80" x2="360" y2="110" stroke="#334155" stroke-width="1.5" marker-end="url(#f1)" />
<rect x="290" y="114" width="140" height="36" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="360" y="137" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#0f172a">2 Pyruvate + 2 NADH</text>
<line x1="300" y1="150" x2="110" y2="200" stroke="#334155" stroke-width="1.5" marker-end="url(#f1)" />
<line x1="330" y1="150" x2="270" y2="200" stroke="#334155" stroke-width="1.5" marker-end="url(#f1)" />
<line x1="390" y1="150" x2="450" y2="200" stroke="#334155" stroke-width="1.5" marker-end="url(#f1)" />
<line x1="420" y1="150" x2="610" y2="200" stroke="#334155" stroke-width="1.5" marker-end="url(#f1)" />
<rect x="30" y="204" width="160" height="50" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="110" y="226" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Homolactic</text>
<text x="110" y="243" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">2 Lactate</text>
<rect x="200" y="204" width="140" height="50" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="270" y="226" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Alcoholic</text>
<text x="270" y="243" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">2 Ethanol + 2 CO2</text>
<rect x="380" y="204" width="150" height="50" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="455" y="226" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Mixed acid</text>
<text x="455" y="243" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">Acids, ethanol, CO2, H2</text>
<rect x="540" y="204" width="150" height="50" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="615" y="226" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#0f172a">Butyric / ABE</text>
<text x="615" y="243" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">Butyrate, butanol, acetone</text>
<rect x="30" y="290" width="660" height="44" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="360" y="310" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">NADH is reoxidized as pyruvate (or a derivative) is reduced; no net oxidation of the substrate beyond</text>
<text x="360" y="326" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">the redox-balanced products, so ATP comes mainly from substrate-level phosphorylation</text>
<text x="360" y="370" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">Product spectrum depends on the organism and on conditions such as pH and H2 partial pressure.</text>
</svg>

#### Fermentation Types

| Type | Key enzymes | Main products | Representative organisms | Approximate $\Delta G^{\circ\prime}$ |
| --- | --- | --- | --- | --- |
| **Homolactic** | Lactate dehydrogenase (LDH) | Lactate | *Lactococcus lactis*, *Streptococcus*, many *Lactobacillus* | about −196 kJ/mol glucose |
| **Heterolactic** (phosphoketolase pathway) | Phosphoketolase, LDH, alcohol dehydrogenase | Lactate, ethanol (or acetate), CO₂ | *Leuconostoc*, some *Lactobacillus* | about −91 kJ/mol glucose [source-dependent] |
| **Alcoholic (EMP)** | Pyruvate decarboxylase, alcohol dehydrogenase | Ethanol, CO₂ | *Saccharomyces cerevisiae* (eukaryote) | about −235 kJ/mol glucose |
| **Alcoholic (Entner-Doudoroff)** | ED enzymes, pyruvate decarboxylase | Ethanol, CO₂ (1 ATP per glucose) | *Zymomonas mobilis* | Variable |
| **Mixed acid** | Pyruvate formate-lyase (PFL), LDH, PTA-AckA, alcohol dehydrogenase | Lactate, acetate, succinate, formate (or CO₂ + H₂), ethanol | *Escherichia coli*, *Salmonella* | Variable |
| **2,3-Butanediol** | α-Acetolactate synthase, acetolactate decarboxylase, acetoin reductase | 2,3-Butanediol, ethanol, CO₂, H₂ | *Enterobacter*, *Klebsiella* | Variable |
| **Butyric acid** | Thiolase, β-hydroxybutyryl-CoA dehydrogenase, butyryl-CoA dehydrogenase (electron-bifurcating) | Butyrate, acetate, CO₂, H₂ | *Clostridium butyricum*, *Clostridium tyrobutyricum* | Variable |
| **Acetone-butanol-ethanol (ABE)** | As above, plus CoA-transferase and acetoacetate decarboxylase | Acetone, butanol, ethanol | *Clostridium acetobutylicum* | Variable |
| **Propionic acid** | Methylmalonyl-CoA transcarboxylase | Propionate, acetate, CO₂ | *Propionibacterium* (now *Acidipropionibacterium*, *Cutibacterium*) | Variable |
| **Homoacetic** | Wood-Ljungdahl pathway | Acetate | *Clostridium thermoaceticum* (*Moorella*), *Acetobacterium* | Variable |
| **Stickland (amino acid pairs)** | Specific dehydrogenases and reductases | Fatty acids, NH₃, CO₂ | *Clostridium sporogenes*, *Clostridioides difficile* | Variable |
| **Succinate / propionate from succinate** | Methylmalonyl-CoA mutase | Propionate | Rumen *Selenomonas*, *Veillonella* | Variable |

#### Mixed-Acid Fermentation and the Voges-Proskauer / Methyl Red Distinction

| Test | Principle | *E. coli* | *Enterobacter / Klebsiella* |
| --- | --- | --- | --- |
| Methyl red (MR) | Detects strong acidification (pH < 4.4) from mixed-acid products | Positive | Negative |
| Voges-Proskauer (VP) | Detects acetoin (a precursor of 2,3-butanediol) | Negative | Positive |

These tests are standard in identification schemes, and results can vary by strain and medium.

#### Substrate-Level Phosphorylation

SLP occurs by direct transfer of a high-energy phosphoryl group to ADP. Two canonical examples are in glycolysis:

$$\text{1,3-Bisphosphoglycerate} + \text{ADP} \rightarrow \text{3-Phosphoglycerate} + \text{ATP}$$



$$\text{Phosphoenolpyruvate} + \text{ADP} \rightarrow \text{Pyruvate} + \text{ATP}$$

A third widespread example is the **acetyl-CoA to acetate** step:

$$\text{Acetyl-CoA} + \text{P}_i \xrightarrow{\text{PTA}} \text{Acetyl-P} + \text{CoA}$$



$$\text{Acetyl-P} + \text{ADP} \xrightarrow{\text{AckA}} \text{Acetate} + \text{ATP}$$

Some archaea and protists use ADP-forming acetyl-CoA synthetase (ACD) for the same overall conversion.

#### Pyruvate Oxidation in Anaerobes

| Enzyme | Reaction | Notes |
| --- | --- | --- |
| Pyruvate dehydrogenase complex (PDH) | $\text{Pyruvate} + \text{CoA} + \text{NAD}^+ \rightarrow \text{Acetyl-CoA} + \text{CO}_2 + \text{NADH}$ | Typical of aerobes and facultatives; often repressed or inhibited by NADH under anaerobic conditions |
| Pyruvate formate-lyase (PFL) | $\text{Pyruvate} + \text{CoA} \rightarrow \text{Acetyl-CoA} + \text{formate}$ | Glycyl radical enzyme, oxygen-sensitive; in *E. coli* anaerobic growth |
| Pyruvate:ferredoxin oxidoreductase (PFOR) | $\text{Pyruvate} + \text{CoA} + \text{Fd}_{ox} \rightarrow \text{Acetyl-CoA} + \text{CO}_2 + \text{Fd}_{red}$ | Oxygen-sensitive; strict anaerobes and some protists |

#### ATP Yield and Growth Yield

Glycolytic fermentations produce about 2 ATP per glucose; the Entner-Doudoroff pathway gives 1 ATP; the phosphoketolase pathway about 1. Compared with about 30-32 ATP per glucose in complete aerobic respiration in mitochondria (bacterial yields vary), fermentation is far less efficient. Typical empirical growth yield per ATP for anaerobic, fermentative growth is:

$$Y_{ATP} \approx 10.5\ \text{g dry cell mass per mol ATP}$$

This is an empirical average that varies with organism and medium.

**Example: Biomass from Homolactic Fermentation**

With 2 ATP per glucose and $Y_{ATP} = 10.5$:

$$Y_{X/S} \approx 2 \times 10.5 = 21\ \text{g cells per mol glucose} \approx 0.12\ \text{g cells per g glucose}$$

### Anaerobic Respiration

Anaerobic respiration uses an electron transport chain (ETC) with a terminal reductase for an acceptor other than O₂. Electron flow from donor to acceptor builds a PMF used by ATP synthase.

#### Acceptors and Terminal Reductases

| Acceptor | Product | Process | Representative organisms | Key enzymes |
| --- | --- | --- | --- | --- |
| NO₃⁻ | NO₂⁻ | Nitrate respiration | *E. coli* | Membrane-bound nitrate reductase (Nar), periplasmic (Nap) |
| NO₃⁻ → N₂ | N₂ (via NO₂⁻, NO, N₂O) | Denitrification | *Paracoccus denitrificans*, *Pseudomonas stutzeri* | Nar/Nap, Nir (NirS or NirK), Nor, Nos |
| NO₃⁻ → NH₄⁺ | NH₄⁺ | DNRA (dissimilatory nitrate reduction to ammonium) | *Shewanella*, *Geobacter*, many fermenters | Nrf, NirB |
| Mn(IV) | Mn(II) | Manganese reduction | *Shewanella oneidensis*, *Geobacter* | Outer-membrane cytochromes (Mtr pathway) |
| Fe(III) | Fe(II) | Iron reduction | *Geobacter sulfurreducens*, *Shewanella* | Cytochromes, pili |
| SO₄²⁻ | H₂S | Dissimilatory sulfate reduction | *Desulfovibrio*, *Desulfobacter*, *Archaeoglobus* | ATP sulfurylase (Sat), APS reductase (Apr), Dsr |
| S⁰ / polysulfide | H₂S | Sulfur respiration | *Desulfuromonas*, *Wolinella* | Sulfur or polysulfide reductases |
| Fumarate | Succinate | Fumarate respiration | *E. coli*, *Wolinella succinogenes* | Fumarate reductase (Frd) |
| CO₂ | CH₄ | Methanogenesis | Methanogenic archaea | Methyl-coenzyme M reductase (Mcr) |
| CO₂ | Acetate | Acetogenesis | *Acetobacterium woodii*, *Moorella* | Wood-Ljungdahl enzymes |
| TMAO | TMA | TMAO respiration | *E. coli*, *Shewanella* | TorA |
| DMSO | DMS | DMSO respiration | *E. coli*, *Rhodobacter* | DmsABC |
| Chlorinated organics | Dechlorinated products + Cl⁻ | Organohalide respiration | *Dehalococcoides*, *Dehalobacter* | Reductive dehalogenases (Rdh) |
| As(V) | As(III) | Arsenate respiration | *Chrysiogenes arsenatis*, *Shewanella* sp. ANA-3 | Arr |
| Se(VI) / Se(IV) | Se(IV) / Se⁰ | Selenate respiration | *Thauera selenatis* | Ser |
| Perchlorate | Cl⁻ + O₂ (O₂ immediately consumed) | Perchlorate respiration | *Dechloromonas*, *Azospira* | Perchlorate reductase, chlorite dismutase |
| U(VI) | U(IV) | Uranium reduction | *Geobacter*, *Shewanella* | Cytochromes (mechanism debated) |

#### Denitrification

Denitrification is the stepwise reduction of nitrate to dinitrogen gas:

$$\text{NO}_3^- \xrightarrow{\text{Nar/Nap}} \text{NO}_2^- \xrightarrow{\text{Nir}} \text{NO} \xrightarrow{\text{Nor}} \text{N}_2\text{O} \xrightarrow{\text{Nos}} \text{N}_2$$

| Step | Enzyme | Gene(s) | Cofactors |
| --- | --- | --- | --- |
| NO₃⁻ → NO₂⁻ | Nitrate reductase | *narG* (membrane), *napA* (periplasmic) | Molybdenum cofactor |
| NO₂⁻ → NO | Nitrite reductase | *nirS* (cytochrome *cd*₁) or *nirK* (copper) | Heme or Cu |
| NO → N₂O | Nitric oxide reductase | *norB* | Heme-Fe |
| N₂O → N₂ | Nitrous oxide reductase | *nosZ* | Copper (CuZ site) |

**Key Points**

- Denitrification is the main biological sink of fixed nitrogen, and a source of N₂O (a potent greenhouse gas) when the final step is incomplete.
- Nos is sensitive to oxygen, copper availability, and low pH, so partial denitrification can release N₂O under such conditions.
- Organisms with only some steps are called partial denitrifiers, and the pathway is often distributed across community members (modular denitrification).
- Facultative denitrifiers prefer O₂ and induce anaerobic nitrate respiration (through regulators such as FNR/NarXL in *E. coli*, and FnrP/NNR/DNR in denitrifiers) only when O₂ is low.

#### Sulfate Reduction

Sulfate is chemically inert and must be **activated** with ATP before reduction:

$$\text{SO}_4^{2-} + \text{ATP} \xrightarrow{\text{Sat}} \text{APS} + \text{PP}_i$$



$$\text{APS} + 2\,e^- \xrightarrow{\text{Apr}} \text{SO}_3^{2-} + \text{AMP}$$



$$\text{SO}_3^{2-} + 6\,e^- + 6\,\text{H}^+ \xrightarrow{\text{Dsr}} \text{H}_2\text{S} + 3\,\text{H}_2\text{O}$$

The inorganic pyrophosphate is hydrolyzed by pyrophosphatase, consuming the equivalent of 2 ATP in activation. Sulfate reducers contain the membrane complexes Qmo (quinone-interacting membrane-bound oxidoreductase) and Dsr-MKJOP, which link electron flow to PMF generation. Electron donors include H₂, lactate, pyruvate, ethanol, acetate, fatty acids, and some aromatic compounds.

| Type | Oxidation | Representative genera |
| --- | --- | --- |
| **Incomplete oxidizers** | Organic substrate to acetate | *Desulfovibrio*, *Desulfobulbus* |
| **Complete oxidizers** | Organic substrate to CO₂ (typically via the Wood-Ljungdahl pathway or a modified TCA cycle) | *Desulfobacter*, *Desulfococcus*, *Desulfosarcina* |

**Overall reaction examples**

$$\text{2 Lactate}^- + \text{SO}_4^{2-} \rightarrow \text{2 Acetate}^- + \text{2 HCO}_3^- + \text{HS}^- + \text{H}^+$$



$$\text{4 H}_2 + \text{SO}_4^{2-} + \text{H}^+ \rightarrow \text{HS}^- + 4\,\text{H}_2\text{O}$$

H₂S is toxic and reacts with iron to form black FeS precipitates, which cause the characteristic black coloration of anoxic sediments and are a cause of microbial-influenced corrosion of pipes and steel [Inference: mechanisms are complex and debated].

#### Iron and Manganese Reduction

Dissimilatory metal reducers face a problem: Fe(III) and Mn(IV) exist mainly as insoluble oxides outside the cell. They solve it by **extracellular electron transfer (EET)**:

| Mechanism | Description | Example |
| --- | --- | --- |
| Direct contact via outer-membrane multiheme cytochromes | Electrons pass across the cell envelope to the mineral | *Shewanella oneidensis* (Mtr pathway: MtrA, MtrB, MtrC, OmcA, CymA) |
| Conductive nanowires | Pili or filaments containing c-type cytochromes transport electrons over micrometers | *Geobacter sulfurreducens* (OmcS filaments; the identity of the conductive pilus material has been revised in recent structural work) |
| Electron shuttles | Soluble redox mediators (flavins, humic substances, phenazines) carry electrons | *Shewanella* (flavins) |
| Chelation | Ligands increase Fe(III) solubility | Various |

Dissimilatory iron reduction is a major route of organic matter oxidation in many freshwater sediments and aquifers. The same machinery underpins **microbial fuel cells** and electrode-respiring biofilms.

#### Fumarate Respiration

Fumarate reductase (Frd) reduces fumarate to succinate using electrons from the quinone pool (menaquinol). Frd in *E. coli* is closely related to succinate dehydrogenase (Sdh), and the two catalyze the reverse reaction of each other:

$$\text{Fumarate} + \text{MKH}_2 \rightleftharpoons \text{Succinate} + \text{MK}$$

In *E. coli*, anaerobic respiration with formate or H₂ as donor and fumarate as acceptor supports growth even without a fermentable sugar.

**Key Points on regulation in facultative anaerobes (*E. coli*)**

- **FNR** (fumarate and nitrate reduction regulator) uses a [4Fe-4S] cluster as an O₂ sensor. Under anoxia the cluster is intact, FNR dimerizes, and it activates genes for anaerobic respiration (*frd*, *nar*, *dms*) while repressing aerobic genes.
- **ArcA/ArcB** is a two-component system that senses the redox state of the quinone pool and represses TCA cycle and aerobic respiration genes.
- **NarXL / NarQP** induce nitrate reductase in the presence of nitrate and give nitrate priority over other anaerobic acceptors such as fumarate.
- The preferred hierarchy is O₂ > NO₃⁻ > fumarate/DMSO/TMAO > fermentation, which mirrors the energy yield from each acceptor.

```mermaid
flowchart TD
    A["Facultative anaerobe (for example E. coli)"] --> B{"O2 available?"}
    B -->|"Yes"| C["Aerobic respiration (terminal oxidases)"]
    B -->|"No"| D{"Nitrate available?"}
    D -->|"Yes"| E["Nitrate respiration (NarXL induces Nar)"]
    D -->|"No"| F{"Fumarate / DMSO / TMAO available?"}
    F -->|"Yes"| G["Anaerobic respiration with alternative acceptor"]
    F -->|"No"| H["Fermentation (mixed acid)"]
```

### Methanogenesis

Methanogenesis is carried out exclusively by **methanogenic archaea** (Euryarchaeota/Methanobacteriota and related lineages). It is the terminal step of anaerobic organic matter degradation in many ecosystems and is the main biological source of atmospheric methane.

#### Pathways

| Pathway | Substrate | Overall reaction | $\Delta G^{\circ\prime}$ (approx.) | Representative organisms |
| --- | --- | --- | --- | --- |
| **Hydrogenotrophic** | H₂ + CO₂ | $4\,\text{H}_2 + \text{CO}_2 \rightarrow \text{CH}_4 + 2\,\text{H}_2\text{O}$ | −131 kJ/mol CH₄ | *Methanococcus*, *Methanobacterium*, *Methanobrevibacter* |
| **Acetoclastic** | Acetate | $\text{CH}_3\text{COO}^- + \text{H}^+ \rightarrow \text{CH}_4 + \text{CO}_2$ | −36 kJ/mol | *Methanosarcina*, *Methanothrix* (*Methanosaeta*) |
| **Methylotrophic** | Methanol, methylamines, methylsulfides | $4\,\text{CH}_3\text{OH} \rightarrow 3\,\text{CH}_4 + \text{CO}_2 + 2\,\text{H}_2\text{O}$ | about −106 kJ/mol CH₄ | *Methanosarcina*, *Methanosphaera*, Methanomassiliicoccales |
| **Alkane-dependent and other** | Higher alkanes (reported) | Varies | [Unverified for general ecological importance] | Reported in specific lineages |

The acetoclastic pathway yields very little energy (about −36 kJ/mol), approaching the lower limit for ATP synthesis, so these organisms have low growth rates and high substrate affinities (especially *Methanothrix*).

#### Coenzymes and Key Enzymes

| Cofactor | Function |
| --- | --- |
| Methanofuran (MFR) | Carries formyl group (C1 carrier) |
| Tetrahydromethanopterin (H₄MPT) | Carries C1 units at several oxidation states |
| Coenzyme M (2-mercaptoethanesulfonate) | Methyl carrier; terminal methyl group donor |
| Coenzyme B (7-mercaptoheptanoylthreonine phosphate) | Electron donor for methyl-coenzyme M reductase |
| Coenzyme F₄₂₀ | Deazaflavin hydride carrier, autofluorescent |
| Cofactor F₄₃₀ | Nickel tetrapyrrole in Mcr |

**Terminal step.** Methyl-coenzyme M reductase (Mcr) catalyzes the reaction that releases methane, forming a heterodisulfide:

$$\text{CH}_3\text{-S-CoM} + \text{HS-CoB} \rightarrow \text{CH}_4 + \text{CoM-S-S-CoB}$$

The heterodisulfide is reduced by heterodisulfide reductase (Hdr), which in hydrogenotrophic methanogens couples to **electron bifurcation** with a hydrogenase (see below) and, in cytochrome-containing methanogens, to PMF generation. Energy conservation also involves a sodium-translocating methyltransferase (Mtr), which pumps Na⁺ and builds a sodium motive force.

#### Anaerobic Oxidation of Methane (AOM)

ANME (anaerobic methanotrophic) archaea oxidize methane using a reversal of the methanogenic pathway, usually in consortia with sulfate-reducing bacteria (SRB), and sometimes with other acceptors (nitrate, Fe(III), Mn(IV)). Overall reaction with sulfate:

$$\text{CH}_4 + \text{SO}_4^{2-} \rightarrow \text{HCO}_3^- + \text{HS}^- + \text{H}_2\text{O}$$

This process consumes a large fraction of methane produced in marine sediments before it reaches the water column.

**Key Points**

- Methanogens depend on a narrow set of substrates and thrive at very low H₂ in syntrophic associations.
- Methanogenesis is inhibited by oxygen, sulfate-reducer competition for H₂ and acetate, and specific inhibitors such as 2-bromoethanesulfonate (BES, a CoM analog).
- Ruminant methane emissions are an important greenhouse gas source, and mitigation strategies target methanogens or hydrogen disposal [effectiveness of specific interventions varies].

### Acetogenesis and the Wood-Ljungdahl Pathway

**Acetogens** (homoacetogens) reduce CO₂ to acetate, using H₂ or organic substrates as electron donors. They use the **Wood-Ljungdahl (reductive acetyl-CoA) pathway**, which is both a carbon fixation and an energy-conserving pathway.

$$4\,\text{H}_2 + 2\,\text{CO}_2 \rightarrow \text{CH}_3\text{COOH} + 2\,\text{H}_2\text{O} \qquad \Delta G^{\circ\prime} \approx -95\ \text{to}\ -105\ \text{kJ/mol}$$

| Branch | Description |
| --- | --- |
| **Methyl (Eastern) branch** | CO₂ is reduced to formate, then step by step to a methyl group on a folate or methanopterin carrier |
| **Carbonyl (Western) branch** | CO₂ is reduced to CO by CO dehydrogenase (CODH) |
| **Condensation** | CODH/acetyl-CoA synthase (ACS) combines the methyl group, CO, and CoA to form acetyl-CoA |

Acetogens differ in how they conserve energy. *Acetobacterium woodii* uses a **Na⁺-dependent Rnf complex** and a Na⁺-ATP synthase. *Moorella thermoacetica* uses an **Ech/Ene-type** or H⁺-based system with cytochromes and menaquinone. Acetate formation by PTA-AckA contributes SLP ATP, but the pathway consumes about 1 ATP in the formyl-tetrahydrofolate synthetase step, so net energy conservation depends on ion-gradient generation.

Acetogens are abundant in termite guts and in the human gut, where they compete with methanogens for H₂.

### Electron Bifurcation, Confurcation, and Energy-Conserving Complexes

Anaerobes often operate near thermodynamic limits, and many use specialized enzymes that squeeze energy from reactions.

| Mechanism | Description | Examples |
| --- | --- | --- |
| **Flavin-based electron bifurcation (FBEB)** | A single flavoprotein couples an endergonic electron transfer to an exergonic one: one electron pair splits into a high-energy and a low-energy electron | Hdr-MvhAGD (methanogens), electron-bifurcating butyryl-CoA dehydrogenase/Etf (clostridia), Nfn, [FeFe] hydrogenase HydABC |
| **Electron confurcation** | Reverse of bifurcation; two electron pairs of different potentials merge | Ferredoxin-dependent processes in some fermenters |
| **Rnf complex** | Ferredoxin:NAD⁺ oxidoreductase that pumps Na⁺ (or H⁺) | *Acetobacterium woodii*, *Clostridium* spp. |
| **Ech and Mbh hydrogenases** | Energy-conserving hydrogenases related to complex I; couple ferredoxin oxidation or H₂ evolution to ion translocation | Methanogens, *Pyrococcus*, *Thermococcus* |
| **Na⁺-translocating NADH:quinone oxidoreductase (Nqr)** | Pumps Na⁺ | *Vibrio* and others |

**Bifurcation in brief.** In FBEB, a flavin cofactor accepts two electrons from a donor (such as NADH) and sends one to a high-potential acceptor (exergonic) and one to a low-potential acceptor (endergonic) such as ferredoxin. The overall free energy change remains negative, yet it produces reduced ferredoxin at a potential around −400 mV, which can drive H₂ evolution or the reduction of CO₂.

### Syntrophy and Interspecies Electron Transfer

In **syntrophy**, two metabolically distinct organisms together perform a conversion that neither can carry out alone, because it is thermodynamically unfavorable under standard conditions and becomes feasible only when the product of one partner is consumed by the other.

#### Interspecies Hydrogen Transfer

Consider fermentative oxidation of butyrate or propionate:

$$\text{Butyrate}^- + 2\,\text{H}_2\text{O} \rightarrow 2\,\text{Acetate}^- + \text{H}^+ + 2\,\text{H}_2 \qquad \Delta G^{\circ\prime} \approx +48\ \text{kJ/mol}$$



$$\text{Propionate}^- + 3\,\text{H}_2\text{O} \rightarrow \text{Acetate}^- + \text{HCO}_3^- + \text{H}^+ + 3\,\text{H}_2 \qquad \Delta G^{\circ\prime} \approx +76\ \text{kJ/mol}$$

These are endergonic at standard conditions ($\text{H}_2$ at 1 atm). A hydrogenotrophic methanogen keeps $p_{\text{H}_2}$ very low (commonly around 1-10 Pa in methanogenic habitats), shifting $\Delta G$ to values just below zero:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln\frac{[\text{products}]}{[\text{reactants}]}$$

Because $p_{\text{H}_2}$ enters raised to the power 2 or 3, small changes in H₂ strongly affect $\Delta G$. The shared free energy is partitioned so that each partner gains a fraction of an ATP equivalent per reaction (the **minimum biological energy quantum**, discussed as about −20 kJ per mole of reaction [context-dependent estimate]).

```mermaid
flowchart LR
    A["Complex organic matter"] --> B["Hydrolysis (extracellular enzymes)"]
    B --> C["Monomers: sugars, amino acids, fatty acids"]
    C --> D["Primary fermenters"]
    D --> E["Acids, alcohols, H2, CO2"]
    E --> F["Syntrophic oxidizers (acetogens)"]
    F --> G["Acetate, H2, CO2"]
    G --> H["Methanogens (acetoclastic and hydrogenotrophic)"]
    H --> I["CH4 + CO2"]
```

#### Other Interspecies Electron Transfer Modes

| Mode | Mechanism | Examples |
| --- | --- | --- |
| **Interspecies formate transfer** | Formate carries electrons between partners | *Syntrophobacter*, *Methanospirillum* |
| **Direct interspecies electron transfer (DIET)** | Direct electron flow through conductive pili, cytochromes, or minerals (such as magnetite) | *Geobacter metallireducens* with *Geobacter sulfurreducens* or *Methanosarcina* |
| **Cross-feeding of amino acids and vitamins** | Metabolite exchange supports obligate dependence | Many gut and aquatic consortia |

#### Syntrophic Examples

- ***Syntrophomonas wolfei*** oxidizes butyrate with a methanogen.
- ***Syntrophobacter fumaroxidans*** oxidizes propionate.
- ***Pelotomaculum thermopropionicum*** is a thermophilic propionate oxidizer.
- **AOM consortia** of ANME archaea and sulfate-reducing bacteria (as discussed above).

### Anaerobic Degradation of Organic Matter

In anoxic habitats, polymer degradation is distributed among functional groups in a food chain.

| Stage | Process | Typical organisms | Main products |
| --- | --- | --- | --- |
| 1. **Hydrolysis** | Extracellular enzymes depolymerize polysaccharides, proteins, lipids | *Clostridium*, *Bacteroides*, *Fibrobacter* (rumen), *Ruminococcus* | Sugars, amino acids, long-chain fatty acids, glycerol |
| 2. **Acidogenesis (primary fermentation)** | Fermentation of monomers | *Clostridium*, *Lactobacillus*, *Enterobacteriaceae* | Volatile fatty acids, alcohols, H₂, CO₂ |
| 3. **Acetogenesis (secondary fermentation)** | Syntrophic oxidation of fatty acids and alcohols | *Syntrophomonas*, *Syntrophobacter* | Acetate, H₂, CO₂ |
| 4. **Methanogenesis** | Terminal conversion | Methanogenic archaea | CH₄, CO₂ |
| (Parallel) **Sulfate reduction, denitrification, metal reduction** | Compete for H₂ and acetate when acceptors present | SRB, denitrifiers, metal reducers | H₂S, N₂, Fe(II) |

#### Anaerobic Degradation of Aromatic and Recalcitrant Compounds

Anaerobes degrade aromatics through a **benzoyl-CoA central pathway**, in which diverse aromatic substrates (benzoate, phenol, toluene, and others) are converted to benzoyl-CoA and the ring is reduced by an ATP-dependent (class I) or ATP-independent (class II) benzoyl-CoA reductase before hydrolytic ring cleavage. Toluene is activated through addition to fumarate by benzylsuccinate synthase, a glycyl radical enzyme. Hydrocarbon activation by fumarate addition is common in sulfate-reducing and denitrifying bacteria and is relevant for bioremediation of fuel spills. Some organisms cannot degrade lignin or highly condensed aromatic polymers anaerobically at appreciable rates [relative rates are system-dependent].

### Anaerobic Phototrophy and Lithotrophy (Overview)

- **Anoxygenic photosynthesis**: purple bacteria, green sulfur bacteria, heliobacteria, and green nonsulfur bacteria use light and electron donors such as H₂S, S⁰, H₂, Fe²⁺, or organic compounds without producing O₂.
- **Anaerobic chemolithotrophy**: includes hydrogenotrophic methanogenesis, acetogenesis, sulfate reduction, anammox, and sulfur or hydrogen oxidation coupled to nitrate or other acceptors.
- **Anammox**: $\text{NH}_4^+ + \text{NO}_2^- \rightarrow \text{N}_2 + 2\,\text{H}_2\text{O}$, performed by Planctomycetota in the specialized anammoxosome, using hydrazine as an intermediate.

### Anaerobic Carbon Fixation

| Pathway | Features | Representative organisms |
| --- | --- | --- |
| Wood-Ljungdahl | Linear, strict anaerobes, energy-conserving | Acetogens, methanogens, sulfate reducers, anammox bacteria |
| Reductive TCA (rTCA) | Reverse of the oxidative TCA, oxygen-sensitive enzymes | Green sulfur bacteria, *Aquifex*, *Desulfurella* |
| Dicarboxylate/4-hydroxybutyrate | Uses PEP carboxylase and pyruvate synthase | *Ignicoccus*, *Thermoproteus* |
| CBB cycle (some purple bacteria and lithoautotrophs) | RubisCO-based | *Rhodobacter*, some sulfur oxidizers |

### Anaerobic Metabolism in Eukaryotes

Some eukaryotes also run anaerobic energy metabolism:

| System | Organelle or pathway | Features |
| --- | --- | --- |
| Yeast (*Saccharomyces*) | Alcoholic fermentation | Pyruvate decarboxylase and alcohol dehydrogenase |
| Animal muscle | Lactate fermentation | LDH regenerates NAD⁺ during intense exercise |
| Hydrogenosomes (for example *Trichomonas vaginalis*, anaerobic fungi) | Double-membraned organelles related to mitochondria | PFOR, [FeFe] hydrogenase, ATP formation by SLP, H₂ production |
| Mitosomes (for example *Giardia*, *Entamoeba*) | Highly reduced mitochondrial remnants | No ATP synthesis in the organelle; iron-sulfur cluster assembly |
| Facultative anaerobes in animals (for example some parasitic helminths, marine invertebrates) | Malate dismutation and rhodoquinone-dependent fumarate reduction | Alternative anaerobic pathways in low-oxygen settings |
| Anaerobic loricifera (*Spinoloricus*, reported in sediments) | Hydrogenosome-like organelles | [Unverified: interpretation remains under discussion] |

### Quantitative Treatment

#### Growth Yield

$$Y_{X/S} = \frac{\Delta X}{\Delta S}$$

Fermentative growth yields are low because ATP formation is limited. Yield coefficients for anaerobic respiration vary with the acceptor in line with the redox span.

#### Monod Kinetics

$$\mu = \mu_{\max}\,\frac{S}{K_s + S} \qquad t_d = \frac{\ln 2}{\mu}$$

Slow-growing syntrophic and methanogenic organisms often have long doubling times (many hours to days), which can limit start-up rates of anaerobic reactors.

#### Energy Available and Biomass Production (Illustrative)

If a reaction releases $|\Delta G|$ per mole and a fraction $\eta$ is conserved as ATP (with about 50 kJ/mol available per ATP under cellular conditions), the ATP generated per mole substrate is approximately:

$$\text{ATP per mol substrate} \approx \frac{\eta\,|\Delta G|}{50}$$

**Example: Acetoclastic Methanogenesis**

With $\Delta G^{\circ\prime} \approx -36\ \text{kJ/mol}$, $\eta = 0.5$ (illustrative):

$$\text{ATP} \approx \frac{0.5 \times 36}{50} = 0.36\ \text{ATP per mol acetate}$$

Less than one ATP per mole of acetate is consistent with the experimentally inferred fractional ATP stoichiometry of such organisms (ion-translocating steps are not tied to integer ATP numbers). The values used are illustrative, not measured constants.

#### Stoichiometry of Complete Anaerobic Digestion

For a generalized organic substrate $\text{C}_n\text{H}_a\text{O}_b$ (Buswell equation):

$$\text{C}_n\text{H}_a\text{O}_b + \left(n - \frac{a}{4} - \frac{b}{2}\right)\text{H}_2\text{O} \rightarrow \left(\frac{n}{2} + \frac{a}{8} - \frac{b}{4}\right)\text{CH}_4 + \left(\frac{n}{2} - \frac{a}{8} + \frac{b}{4}\right)\text{CO}_2$$

**Example: Glucose ($n = 6$, $a = 12$, $b = 6$)**

$$\text{CH}_4: \frac{6}{2} + \frac{12}{8} - \frac{6}{4} = 3 + 1.5 - 1.5 = 3 \qquad \text{CO}_2: 3 - 1.5 + 1.5 = 3$$



$$\text{C}_6\text{H}_{12}\text{O}_6 \rightarrow 3\,\text{CH}_4 + 3\,\text{CO}_2$$

The Buswell equation predicts maximum theoretical methane yield. Real digesters produce less because part of the substrate is converted to biomass and some remains undegraded.

#### Hydrogen Partial Pressure Calculation

For butyrate oxidation:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln\frac{[\text{Acetate}]^2\,p_{\text{H}_2}^2}{[\text{Butyrate}]}$$

At 25 °C ($RT = 2.479\ \text{kJ/mol}$), with $\Delta G^{\circ\prime} = +48\ \text{kJ/mol}$, acetate = 10 mM, butyrate = 10 mM, and $p_{\text{H}_2} = 10^{-5}$ atm (pH and bicarbonate terms ignored, an illustrative simplification):

$$\Delta G \approx 48 + 2.479\,\ln\!\left(\frac{(0.01)^2 (10^{-5})^2}{0.01}\right) = 48 + 2.479\,\ln(10^{-12}) = 48 - 68.5 \approx -20.5\ \text{kJ/mol}$$

(The exact outcome depends on concentration units and the activity convention used. The calculation shows that low $p_{\text{H}_2}$ can make the reaction exergonic.)

### Laboratory Cultivation of Anaerobes

| Technique | Principle | Use |
| --- | --- | --- |
| **Anaerobic chamber (glove box)** | Atmosphere of N₂/H₂/CO₂ (for example 85:10:5) with palladium catalyst that removes traces of O₂ | General handling and plating |
| **Hungate technique** | Pre-reduced medium in sealed, gassed tubes with butyl rubber stoppers | Rumen and gut anaerobes, methanogens |
| **Anaerobic jars (GasPak)** | Chemical generation of H₂ and CO₂ with catalyst | Clinical plates |
| **Reducing agents** | Cysteine, sodium sulfide, dithiothreitol, titanium citrate | Lower redox potential of media |
| **Redox indicators** | Resazurin (pink when oxidized, colorless when reduced) | Visual indication of anaerobiosis |
| **Serum bottles with defined headspace** | H₂/CO₂ (80:20) at overpressure for methanogens | Hydrogenotrophic enrichment |
| **Roll tubes and agar shakes** | Gradient or sealed agar | Isolation and oxygen-relationship testing |

**Thioglycolate broth test.** In a tube of fluid thioglycolate medium, growth patterns reveal oxygen relationship:

| Growth pattern | Interpretation |
| --- | --- |
| Surface only | Obligate aerobe |
| Throughout, densest at top | Facultative anaerobe |
| Bottom only | Obligate anaerobe |
| Uniform throughout | Aerotolerant anaerobe |
| Narrow band just below the surface | Microaerophile |

Safety note: hydrogen-containing gas mixtures and anaerobic chambers require appropriate gas handling and ventilation. H₂S is acutely toxic, and sulfate-reducer cultures must be handled in a fume hood or sealed system.

#### Detection Methods

| Target | Method |
| --- | --- |
| Fermentation products | HPLC (organic acids, alcohols), gas chromatography (volatile fatty acids, ethanol) |
| H₂, CH₄, CO₂ | Gas chromatography (thermal conductivity or flame ionization detector) |
| H₂S | Methylene blue assay (Cline method) |
| NO₃⁻, NO₂⁻ | Ion chromatography, Griess reagent for nitrite |
| Fe(II) | Ferrozine assay |
| Activity in situ | Radiotracer rates, stable isotope probing, microsensors, metatranscriptomics |

### Marker Genes for Genome-Based Inference

| Gene(s) | Function | Indicates |
| --- | --- | --- |
| *narG*, *napA* | Nitrate reductase | Nitrate respiration |
| *nirS*, *nirK*, *norB*, *nosZ* | Denitrification enzymes | Denitrification (individual steps) |
| *nrfA* | Cytochrome *c* nitrite reductase | DNRA |
| *dsrAB*, *aprA*, *sat* | Dissimilatory sulfite reductase, APS reductase, sulfate adenylyltransferase | Sulfate reduction (or reverse for sulfur oxidation) |
| *mcrA* | Methyl-coenzyme M reductase | Methanogenesis or AOM |
| *acsB*, *cooS*, *fhs* | Wood-Ljungdahl pathway | Acetogenesis or reductive acetyl-CoA pathway |
| *pflB* | Pyruvate formate-lyase | Mixed-acid fermentation |
| *frdA* | Fumarate reductase | Fumarate respiration |
| *mtrC*, *omcS* | Outer-membrane cytochromes | Extracellular electron transfer |
| *hydA* | [FeFe] hydrogenase | H₂ production in fermenters |
| *rdhA* | Reductive dehalogenase | Organohalide respiration |
| *bssA* | Benzylsuccinate synthase | Anaerobic toluene degradation |
| *bcrA* | Benzoyl-CoA reductase | Anaerobic aromatic degradation |

Gene presence indicates metabolic potential. Homologous genes can have different functions in different lineages (for example *dsrAB* functions in sulfate reduction in some and sulfur oxidation in others), so phylogenetic placement and expression data should be examined.

### Computational Example

**Example**

```python
F = 96.485  # kJ / (V mol)

# (label, n electrons, E0' donor (V), E0' acceptor (V))
couples = [
    ("H2 -> NO3- (to N2), per 10 e-", 10, -0.41, 0.75),
    ("H2 -> Fe(III) (pH 7, ~0 V), per 2 e-", 2, -0.41, 0.00),
    ("H2 -> fumarate, per 2 e-", 2, -0.41, 0.03),
    ("H2 -> SO4(2-), per 8 e-", 8, -0.41, -0.22),
    ("H2 -> CO2 (to CH4), per 8 e-", 8, -0.41, -0.24),
]

for label, n, e_d, e_a in couples:
    dE = e_a - e_d
    dG = -n * F * dE
    print(f"{label:38s} dE0' = {dE:5.2f} V   dG0' = {dG:9.1f} kJ   per e-: {dG/n:7.1f} kJ")
```

**Output**

```plaintext
H2 -> NO3- (to N2), per 10 e-          dE0' =  1.16 V   dG0' =   -1119.2 kJ   per e-:  -111.9 kJ
H2 -> Fe(III) (pH 7, ~0 V), per 2 e-   dE0' =  0.41 V   dG0' =     -79.1 kJ   per e-:  -39.6 kJ
H2 -> fumarate, per 2 e-               dE0' =  0.44 V   dG0' =     -84.8 kJ   per e-:  -42.4 kJ
H2 -> SO4(2-), per 8 e-                dE0' =  0.19 V   dG0' =    -146.7 kJ   per e-:  -18.3 kJ
H2 -> CO2 (to CH4), per 8 e-           dE0' =  0.17 V   dG0' =    -131.2 kJ   per e-:  -16.4 kJ
```

The per-electron values show why sulfate reduction and methanogenesis, at roughly 16-18 kJ per electron, support far lower growth yields than denitrification at roughly 112 kJ per electron. The Fe(III) result is highly sensitive to the assumed mineral phase and pH.

### Ecological, Medical, and Applied Contexts

#### Ecology and Biogeochemistry

| Environment | Dominant anaerobic processes |
| --- | --- |
| Marine sediments | Sulfate reduction, AOM, methanogenesis below the sulfate zone |
| Freshwater sediments and wetlands | Iron reduction, methanogenesis (major global methane source) |
| Rice paddies | Methanogenesis and methane oxidation interplay |
| Rumen | Fermentation to volatile fatty acids, methanogenesis |
| Termite and human gut | Fermentation, acetogenesis, methanogenesis, sulfate reduction |
| Oxygen minimum zones | Denitrification, anammox |
| Hydrothermal vents | H₂, S⁰, and Fe-based anaerobic metabolisms in hot, reduced fluids |
| Permafrost thaw | Fermentation and methanogenesis of released organic carbon [rates under active study] |
| Deep subsurface | Slow, energy-limited anaerobic metabolism |

#### Medical Relevance

| Organism or condition | Anaerobic feature | Clinical relevance |
| --- | --- | --- |
| *Clostridium tetani*, *C. botulinum*, *C. perfringens*, *Clostridioides difficile* | Obligate anaerobes, spore formers | Tetanus, botulism, gas gangrene, antibiotic-associated colitis |
| *Bacteroides fragilis* | Gut anaerobe | Intra-abdominal abscesses |
| Periodontal anaerobes (*Porphyromonas gingivalis*, *Fusobacterium*) | Anaerobic proteolytic metabolism | Periodontitis |
| *Cutibacterium acnes* | Aerotolerant anaerobe | Acne, device infections |
| Anaerobic infections generally | Low redox in abscesses and necrotic tissue | Often polymicrobial; metronidazole and clindamycin are commonly used [selection depends on susceptibility and guidelines] |
| *Pseudomonas aeruginosa* in cystic fibrosis lung | Anaerobic respiration with nitrate in mucus plugs | Contributes to chronic infection |
| Obligate anaerobes in the gut microbiota | Butyrate production, short-chain fatty acid synthesis | Gut health and host metabolism |

Aminoglycosides are poorly active against strict anaerobes because their uptake depends on an oxygen-linked PMF [a general pattern; exceptions occur].

#### Industrial and Environmental Applications

| Area | Process | Organisms or consortia |
| --- | --- | --- |
| **Biogas** | Anaerobic digestion of waste to CH₄ | Hydrolytic, acidogenic, syntrophic, and methanogenic communities |
| **Food fermentation** | Yogurt, cheese, sauerkraut, kimchi, sourdough, wine, beer | Lactic acid bacteria, yeasts, propionibacteria |
| **Biofuels and chemicals** | Ethanol, butanol (ABE), organic acids, succinate | *Saccharomyces*, *Zymomonas*, *Clostridium*, engineered *E. coli* |
| **Wastewater treatment** | Anaerobic digestion, denitrification, anammox | Mixed communities |
| **Bioremediation** | Reductive dechlorination, hydrocarbon degradation, metal and radionuclide immobilization | *Dehalococcoides*, SRB, *Geobacter* |
| **Gas fermentation** | Syngas (CO, H₂, CO₂) conversion to ethanol or acetate | *Clostridium autoethanogenum*, *C. ljungdahlii* |
| **Microbial electrochemistry** | Fuel cells and electrosynthesis | *Geobacter*, *Shewanella*, acetogens, methanogens |
| **Corrosion** | Microbially influenced corrosion by sulfate reducers | SRB and associated consortia |

### Comparison of Anaerobic Strategies

| Feature | Fermentation | Anaerobic respiration | Methanogenesis / acetogenesis |
| --- | --- | --- | --- |
| Terminal acceptor | Internal organic compound | External inorganic or organic molecule | CO₂ (or methyl compounds) |
| ATP synthesis | SLP | ETP (PMF) | Ion gradients, bifurcation, some SLP |
| Typical ATP yield per hexose | 1-4 | Higher (varies) | Per CO₂ reduced, fractional |
| Electron transport chain | Absent (except H₂ evolution routes) | Present | Present (unusual complexes) |
| Redox span | Small | Moderate to large | Small |
| Example | Lactobacillus | *Paracoccus denitrificans* | *Methanobacterium* |

### Common Misconceptions and Edge Cases

| Misconception | Clarification |
| --- | --- |
| "Anaerobic respiration is fermentation" | Anaerobic respiration uses an ETC and an external terminal acceptor, while fermentation does not |
| "Anaerobes cannot use oxygen at all" | Facultative anaerobes use O₂ when present; aerotolerant anaerobes tolerate it without respiring it |
| "Fermentation always yields lactate or ethanol" | Many other products arise (propionate, butyrate, acetone, succinate, H₂, and others) |
| "Strict anaerobes lack all oxygen defenses" | Many have SOR, rubrerythrin, and related enzymes; sensitivity often arises from specific oxygen-labile enzymes |
| "Methanogens are bacteria" | They are archaea |
| "Denitrification always yields N₂" | Incomplete pathways emit NO or N₂O |
| "Gene presence proves the process" | It shows only potential, and expression or activity must be tested |
| "Sulfate reducers only use H₂ or lactate" | They also use acetate, fatty acids, ethanol, aromatics, and hydrocarbons |
| "Anaerobic means no ATP synthase" | Anaerobic respirers and many fermenters use ATP synthases operating with ion gradients, sometimes in reverse to maintain PMF |

**Conclusion**

Anaerobic metabolism is the collection of energy-conserving strategies that function without O₂: fermentation (internal electron balancing and SLP), anaerobic respiration with alternative acceptors (nitrate, metals, sulfate, fumarate, CO₂), and specialized lithotrophic and syntrophic processes such as methanogenesis, acetogenesis, and anammox. The thermodynamic ladder of acceptors governs community structure, and unusual biochemical tools (electron bifurcation, Rnf and Ech complexes, interspecies electron transfer) let anaerobes survive on very small energy yields. These pathways drive global carbon, nitrogen, sulfur, and iron cycling and underlie food production, bioenergy, wastewater treatment, bioremediation, host-microbe interactions, and many infections.

**Related Topics**

- Fermentation pathways and redox balance in lactic acid bacteria and clostridia
- Electron transport chains and proton motive force in alternative respiration
- Flavin-based electron bifurcation and energy-conserving hydrogenases
- Denitrification, DNRA, and nitrous oxide emissions
- Sulfate-reducing prokaryotes and sulfur cycle biogeochemistry
- Methanogenic archaea, ANME consortia, and anaerobic methane oxidation
- Wood-Ljungdahl pathway and acetogen physiology
- Syntrophy, DIET, and anaerobic digestion engineering
- Extracellular electron transfer in *Geobacter* and *Shewanella*
- Oxygen sensing and regulation (FNR, ArcAB, NarXL) in facultative anaerobes
- Clinical anaerobic infections and anaerobic susceptibility testing
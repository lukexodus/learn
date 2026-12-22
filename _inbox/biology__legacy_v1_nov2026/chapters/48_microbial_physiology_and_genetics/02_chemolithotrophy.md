## Chemolithotrophy


### Introduction and Scope

**Chemolithotrophy** is a mode of energy metabolism in which an organism oxidizes **inorganic compounds** (electron donors) to conserve energy as ATP and to generate reducing power. The prefix *chemo-* denotes a chemical energy source, and *litho-* ("rock") denotes an inorganic electron donor. Typical donors include molecular hydrogen (H₂), reduced sulfur compounds (H₂S, S⁰, S₂O₃²⁻), ferrous iron (Fe²⁺), ammonium (NH₄⁺), nitrite (NO₂⁻), carbon monoxide (CO), and reduced manganese, arsenic, antimony, and selenium species.

Chemolithotrophy is defined by the **electron donor**, not by the carbon source. Most chemolithotrophs are autotrophs (**chemolithoautotrophs**) that fix CO₂, but some use organic carbon while oxidizing an inorganic donor (**chemolithoheterotrophs**), and many are **mixotrophs** (definitions vary among authors).

The domains Bacteria and Archaea both contain chemolithotrophs. Eukaryotes do not carry out chemolithotrophy on their own, although some eukaryotes host chemolithoautotrophic symbionts (for example, hydrothermal vent tubeworms, bivalves, and some marine nematodes).

**Key Points**

- Chemolithotrophs link the geochemical cycles of nitrogen, sulfur, iron, hydrogen, and carbon, and they act as primary producers in dark ecosystems (deep sea vents, subsurface, caves, soils).
- Energy yields from inorganic oxidations are often modest per electron, so cells must oxidize large amounts of substrate per unit of biomass formed.
- Donors more electropositive than NAD⁺/NADH require **reverse electron flow**, an energy-consuming process that links directly to slow growth.
- Presence of marker genes indicates metabolic *potential*, not proven activity.

### Position in the Nutritional Classification

| Axis | Chemolithotroph state |
| --- | --- |
| Energy source | Chemical compounds (chemotroph) |
| Electron donor | Inorganic (lithotroph) |
| Carbon source | Usually CO₂ (autotroph); sometimes organic (heterotroph) |

```mermaid
flowchart TD
    A["Chemolithotroph"] --> B{"Carbon source"}
    B -->|"CO2"| C["Chemolithoautotroph"]
    B -->|"Organic carbon"| D["Chemolithoheterotroph"]
    B -->|"Both, depending on conditions"| E["Mixotroph"]
    C --> C1["Examples: Nitrosomonas, Acidithiobacillus, Hydrogenobacter"]
    D --> D1["Examples: some Paracoccus and Beggiatoa strains"]
    E --> E1["Example: Cupriavidus necator"]
```

### Thermodynamic Foundations

#### Redox Potentials and Energy Yield

Energy conservation requires coupling oxidation of a donor to reduction of an acceptor. The standard free energy change is:

$$\Delta G^{\circ\prime} = -nF\,\Delta E_0'$$

where $n$ is the number of electrons transferred, $F = 96.485\ \text{kJ}\,\text{V}^{-1}\,\text{mol}^{-1}$, and $\Delta E_0' = E_0'(\text{acceptor}) - E_0'(\text{donor})$.

| Redox couple | Approximate $E_0'$ (V, pH 7) | Role in chemolithotrophy |
| --- | --- | --- |
| O₂ / H₂O | +0.82 | Terminal acceptor (aerobic) |
| NO₃⁻ / N₂ | +0.75 | Terminal acceptor (denitrifying lithotrophs) |
| Fe³⁺ / Fe²⁺ (at about pH 2) | +0.77 | Donor (Fe²⁺) in acidophiles |
| Fe³⁺ / Fe²⁺ (at pH 7) | about +0.2 (varies with ligands; poorly defined) | Donor in neutrophiles |
| NO₃⁻ / NO₂⁻ | +0.43 | Donor (NO₂⁻) for nitrite oxidizers |
| SO₄²⁻ / HSO₃⁻ (APS-linked) | about −0.52 | Intermediate in sulfur oxidation |
| SO₄²⁻ / H₂S | −0.22 | Donor (H₂S) |
| S⁰ / H₂S | −0.27 | Donor |
| CO₂ / CO | −0.52 | Donor (CO) |
| NAD⁺ / NADH | −0.32 | Reference carrier |
| 2H⁺ / H₂ | −0.41 | Donor (H₂) |

Values are approximate and depend on pH, ionic strength, and speciation.

**Example: Energy from Ammonia and Nitrite Oxidation**

For nitrite oxidation, $\text{NO}_2^- + \tfrac{1}{2}\text{O}_2 \rightarrow \text{NO}_3^-$, two electrons are transferred ($n = 2$):

$$\Delta E_0' = 0.82 - 0.43 = 0.39\ \text{V}$$



$$\Delta G^{\circ\prime} = -2 \times 96.485 \times 0.39 \approx -75\ \text{kJ/mol}$$

This agrees with the approximate −74 kJ/mol commonly reported. The yield is small, which explains why nitrite oxidizers must process large quantities of nitrite per unit of carbon fixed.

#### Non-Standard Conditions

Actual free energy depends on concentrations:

$$\Delta G = \Delta G^{\circ\prime} + RT\ln Q$$

where $Q$ is the reaction quotient. In environments where products accumulate or substrates are scarce, $\Delta G$ can approach zero, setting a **minimum energy quantum** below which growth is not sustained (commonly discussed as roughly −20 kJ per mole of reaction, a value that is context-dependent).

### Energy Conservation Mechanisms

#### General Scheme

1. A donor is oxidized by a membrane-bound or periplasmic enzyme.
2. Electrons enter a quinone pool or a cytochrome pathway, and protons are translocated to build a **proton motive force (PMF)**.
3. ATP synthase uses the PMF to make ATP.
4. A fraction of electrons is diverted for biosynthetic reducing power (NAD(P)H) through forward or reverse electron flow.

The PMF is:

$$\Delta p = \Delta\psi - \frac{2.3RT}{F}\,\Delta\text{pH}$$

At 25 °C the coefficient $2.3RT/F$ is about 59 mV.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img">
<title>Chemolithotrophic Energy Conservation (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" stroke="#cbd5e1" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Chemolithotrophic Energy Conservation (svg_diagram)</text>
<rect x="20" y="150" width="660" height="22" fill="#fde68a" stroke="#b45309" />
<text x="350" y="166" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Cytoplasmic (inner) membrane</text>
<text x="40" y="70" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#475569">Periplasm / outside</text>
<text x="40" y="400" font-family="Arial, Helvetica, sans-serif" font-size="12" font-weight="bold" fill="#475569">Cytoplasm</text>
<rect x="50" y="85" width="140" height="44" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="120" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Inorganic donor</text>
<text x="120" y="121" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">(H2, Fe2+, NO2-, S)</text>
<rect x="250" y="120" width="170" height="60" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="335" y="143" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Quinone pool and</text>
<text x="335" y="159" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">cytochrome complexes</text>
<text x="335" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">(H+ translocation)</text>
<rect x="500" y="115" width="150" height="70" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="575" y="145" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">ATP synthase</text>
<text x="575" y="162" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">ADP + Pi to ATP</text>
<line x1="190" y1="107" x2="260" y2="135" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<text x="215" y="110" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">e-</text>
<line x1="335" y1="120" x2="335" y2="80" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<text x="345" y="95" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">H+ out</text>
<line x1="575" y1="85" x2="575" y2="115" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<text x="585" y="102" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">H+ in</text>
<rect x="250" y="230" width="170" height="44" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="335" y="250" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Terminal reductase</text>
<text x="335" y="266" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">(O2 to H2O, or NO3-)</text>
<line x1="335" y1="180" x2="335" y2="230" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="60" y="260" width="150" height="50" rx="6" fill="#f1f5f9" stroke="#475569" />
<text x="135" y="282" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">Reverse electron flow</text>
<text x="135" y="298" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">(uses PMF)</text>
<rect x="60" y="330" width="150" height="44" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="135" y="350" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">NAD(P)H</text>
<text x="135" y="366" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">for CO2 fixation</text>
<line x1="135" y1="310" x2="135" y2="330" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="250" y1="165" x2="170" y2="260" stroke="#334155" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#a1)" />
<rect x="500" y="300" width="150" height="60" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="575" y="325" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#0f172a">CO2 fixation</text>
<text x="575" y="342" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#475569">(CBB, rTCA, etc.)</text>
<line x1="575" y1="185" x2="575" y2="300" stroke="#334155" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#a1)" />
<line x1="210" y1="352" x2="500" y2="335" stroke="#334155" stroke-width="1.5" marker-end="url(#a1)" />
</svg>

#### Reverse Electron Flow

Donors with $E_0'$ more positive than NAD⁺/NADH (−0.32 V) cannot reduce NAD⁺ directly. Examples are NO₂⁻ (+0.43 V), Fe²⁺ (about +0.77 V at pH 2), and reduced sulfur species via quinone-linked enzymes. Cells then pass electrons "uphill" through the respiratory complexes in reverse, driven by PMF. The costs are significant:

- A large fraction of the PMF is consumed, lowering ATP production.
- Cell yield per mole of substrate is low.
- Growth is slow (doubling times of many hours to days in many groups).

Hydrogen oxidizers with NAD⁺-reducing soluble hydrogenases bypass this step because H₂ ($-0.41$ V) is a sufficiently strong donor.

**Key Points**

- Hydrogen oxidizers can reduce NAD⁺ directly, which makes them comparatively fast-growing chemolithotrophs.
- Nitrifiers, iron oxidizers at low pH, and many sulfur oxidizers depend on reverse electron flow.
- The proportion of electron flux sent forward (ATP) versus reverse (biosynthesis) varies among species and is regulated.

### Major Chemolithotrophic Groups

| Group | Donor | Typical acceptor | Approximate $\Delta G^{\circ\prime}$ | Representative organisms |
| --- | --- | --- | --- | --- |
| Hydrogen oxidizers | H₂ | O₂, NO₃⁻, SO₄²⁻, S⁰, CO₂ | −237 kJ/mol H₂ (with O₂) | *Cupriavidus necator*, *Hydrogenobacter*, *Aquifex* |
| Sulfur oxidizers | H₂S, S⁰, S₂O₃²⁻ | O₂, NO₃⁻ | about −798 kJ/mol H₂S (to sulfate, with O₂) | *Acidithiobacillus thiooxidans*, *Thiobacillus denitrificans*, *Beggiatoa*, *Sulfolobus* |
| Iron oxidizers | Fe²⁺ | O₂, NO₃⁻ | Small per mole of Fe²⁺; strongly pH-dependent | *Acidithiobacillus ferrooxidans*, *Leptospirillum*, *Gallionella*, *Sideroxydans* |
| Ammonia oxidizers | NH₄⁺ / NH₃ | O₂ | about −275 kJ/mol | *Nitrosomonas*, *Nitrosospira*, *Nitrosopumilus* |
| Nitrite oxidizers | NO₂⁻ | O₂ | about −74 kJ/mol | *Nitrobacter*, *Nitrospira*, *Nitrospina* |
| Comammox | NH₄⁺ to NO₃⁻ | O₂ | n/a | Certain *Nitrospira* |
| Anammox | NH₄⁺ | NO₂⁻ | about −357 kJ/mol | *Candidatus* Kuenenia, *Candidatus* Brocadia |
| Carbon monoxide oxidizers | CO | O₂ | about −257 kJ/mol | *Oligotropha carboxidovorans*, *Carboxydothermus* |
| Hydrogenotrophic methanogens | H₂ | CO₂ | about −131 kJ/mol CH₄ | *Methanococcus*, *Methanobacterium* |
| Hydrogenotrophic acetogens | H₂ | CO₂ | about −105 kJ/mol acetate | *Acetobacterium woodii*, *Moorella thermoacetica* |
| Hydrogenotrophic sulfate reducers | H₂ | SO₄²⁻ | about −152 kJ/mol SO₄²⁻ | *Desulfovibrio*, *Archaeoglobus* |
| Manganese oxidizers | Mn²⁺ | O₂ | Small; function in energy conservation is debated | *Leptothrix*, *Pseudomonas putida* (growth benefit remains debated) |
| Arsenite oxidizers | AsO₃³⁻ | O₂, NO₃⁻ | Small | *Alcaligenes faecalis*, *Rhizobium* sp. NT-26 |

Free energy values are approximate standard-state values and differ among sources. Some groups (hydrogenotrophic methanogens, acetogens, sulfate reducers) are often classified under anaerobic respiration or methanogenesis, yet they are chemolithotrophic whenever H₂ is the donor.

### Hydrogen Oxidation

#### Hydrogenases

Hydrogenases catalyze reversible interconversion of H₂ and protons:

$$\text{H}_2 \rightleftharpoons 2\,\text{H}^+ + 2\,e^-$$

| Class | Active-site metals | Role in lithotrophy |
| --- | --- | --- |
| [NiFe] hydrogenase | Ni, Fe | Most common in aerobic and many anaerobic hydrogen oxidizers |
| [FeFe] hydrogenase | Fe, Fe | Prevalent in fermentative anaerobes (often H₂ evolution) |
| [Fe] hydrogenase (Hmd) | Fe | Specialized in hydrogenotrophic methanogens |

Within [NiFe] enzymes, relevant groups for lithotrophs include:

- **Membrane-bound hydrogenase (MBH)**: passes electrons to the quinone pool and supports PMF generation.
- **Soluble hydrogenase (SH)**: reduces NAD⁺ directly in the cytoplasm of organisms such as *C. necator*.
- **Regulatory hydrogenase (RH)**: senses H₂ and controls gene expression via a signal transduction cascade.
- **Oxygen-tolerant hydrogenases**: required for aerobic hydrogen oxidizers, since oxygen inhibits many hydrogenases. They use accessory features such as extra cyanide/CO ligands or modified proximal iron-sulfur clusters.

#### Knallgas Reaction

$$2\,\text{H}_2 + \text{O}_2 \rightarrow 2\,\text{H}_2\text{O} \qquad \Delta G^{\circ\prime} \approx -474\ \text{kJ per mole of O}_2$$

Knallgas bacteria use this reaction and fix CO₂ via the Calvin-Benson-Bassham (CBB) cycle. Some switch to heterotrophic growth when organic substrates are available, which makes them facultative lithoautotrophs.

**Key Points**

- H₂ is a common, high-energy electron donor in anoxic sediments, hydrothermal systems, the gut, and soils.
- High-affinity hydrogenases that oxidize trace atmospheric H₂ (about 0.5 ppm) have been described in some soil bacteria and are discussed as a survival strategy under energy limitation [Inference: ecological contribution is still being quantified].

### Sulfur Oxidation

#### Substrates and Pathways

Reduced inorganic sulfur compounds (H₂S, HS⁻, polysulfides, S⁰, S₂O₃²⁻, SO₃²⁻) are oxidized stepwise to sulfate.

| Pathway | Key components | Organisms |
| --- | --- | --- |
| **Sox system** (periplasmic, thiosulfate oxidation) | SoxXA, SoxYZ, SoxB, SoxCD | *Paracoccus pantotrophus*, many Alphaproteobacteria |
| **Truncated Sox with S⁰ intermediate** | SoxXA, SoxYZ, SoxB (lacking SoxCD) | *Chlorobaculum tepidum*, *Allochromatium vinosum* (used with reverse Dsr) |
| **Reverse dissimilatory sulfite reductase (rDsr) with Apr/Sat** | DsrAB, DsrC, AprAB, Sat | Phototrophic and chemotrophic sulfur oxidizers |
| **Sulfide:quinone oxidoreductase (SQR)** | SQR, flavocytochrome *c* sulfide dehydrogenase (FCSD) | Widespread; H₂S to S⁰ or polysulfide |
| **S₄I pathway** | Thiosulfate dehydrogenase (TsdA), tetrathionate hydrolase | *Acidithiobacillus* and others |

#### Overall Reactions

$$\text{H}_2\text{S} + 2\,\text{O}_2 \rightarrow \text{SO}_4^{2-} + 2\,\text{H}^+$$



$$\text{S}^0 + \tfrac{3}{2}\,\text{O}_2 + \text{H}_2\text{O} \rightarrow \text{SO}_4^{2-} + 2\,\text{H}^+$$



$$\text{S}_2\text{O}_3^{2-} + 2\,\text{O}_2 + \text{H}_2\text{O} \rightarrow 2\,\text{SO}_4^{2-} + 2\,\text{H}^+$$

Sulfur oxidation acidifies the medium (producing H⁺), so acidophiles such as *Acidithiobacillus thiooxidans* can lower pH below 1.

#### Notable Organisms and Habitats

- ***Beggiatoa* and *Thioploca***: large filamentous sulfide oxidizers that store S⁰ granules and nitrate (in vacuoles in some species); common at sulfidic sediment interfaces and cold seeps.
- ***Thiomargarita namibiensis***: exceptionally large sulfur bacterium.
- ***Candidatus* Thiomargarita magnifica**: a centimeter-scale bacterium reported in 2022 from Caribbean mangroves.
- **Hydrothermal vent symbionts**: *Riftia pachyptila* (giant tubeworm) hosts chemolithoautotrophic Gammaproteobacteria in a specialized organ (trophosome) and supplies them with sulfide, O₂, and CO₂.
- ***Sulfolobus* and relatives**: thermoacidophilic archaea oxidizing S⁰ with O₂.

```mermaid
flowchart LR
    A["H2S (sulfide)"] -->|"SQR"| B["S0 (polysulfide / sulfur globule)"]
    B -->|"rDsr pathway"| C["SO3 2- (sulfite)"]
    C -->|"Apr / Sat"| D["SO4 2- (sulfate)"]
    E["S2O3 2- (thiosulfate)"] -->|"Sox system"| D
```

### Iron Oxidation

#### Acidophilic Iron Oxidation

At low pH, Fe²⁺ is stable against abiotic oxidation and serves as a donor with a high reduction potential (about +0.77 V). Electron transfer to O₂ yields little free energy per mole of Fe²⁺:

$$4\,\text{Fe}^{2+} + \text{O}_2 + 4\,\text{H}^+ \rightarrow 4\,\text{Fe}^{3+} + 2\,\text{H}_2\text{O}$$

In *Acidithiobacillus ferrooxidans*, an electron transport pathway involving the outer-membrane cytochrome Cyc2, the periplasmic copper protein rusticyanin, cytochrome *c*₄, and an *aa*₃ oxidase moves electrons from Fe²⁺ to O₂. A branch carries electrons "uphill" via the *bc*₁ complex and quinone pool to NAD⁺ (reverse electron flow). Pathway details vary among species and are still debated.

Because the energy yield is low, an iron oxidizer must oxidize on the order of 100 or more moles of Fe²⁺ per mole of carbon fixed [Inference: estimates vary with conditions and organism].

#### Neutrophilic Iron Oxidation

At circumneutral pH and in the presence of O₂, Fe²⁺ is oxidized rapidly by abiotic chemistry, so neutrophilic iron oxidizers (*Gallionella*, *Sideroxydans*, *Mariprofundus*) live in microaerobic gradients where biotic oxidation competes with abiotic oxidation. They commonly produce characteristic extracellular iron-oxyhydroxide stalks or sheaths. **Anaerobic** nitrate-dependent iron oxidation has been described, though the relative contributions of enzymatic and abiotic mechanisms remain an area of discussion.

Phototrophic iron oxidation (photoferrotrophy) is not chemolithotrophy, since light is the energy source, but it addresses the same donor.

#### Environmental and Industrial Relevance

- **Acid mine drainage (AMD)**: oxidation of pyrite (FeS₂) produces sulfuric acid and dissolved metals.
- **Bioleaching**: *A. ferrooxidans*, *Leptospirillum*, and thermophiles such as *Sulfolobus* and *Metallosphaera* are used to recover copper, gold, and other metals from sulfide ores.

$$\text{FeS}_2 + 3.5\,\text{O}_2 + \text{H}_2\text{O} \rightarrow \text{Fe}^{2+} + 2\,\text{SO}_4^{2-} + 2\,\text{H}^+$$



$$\text{FeS}_2 + 14\,\text{Fe}^{3+} + 8\,\text{H}_2\text{O} \rightarrow 15\,\text{Fe}^{2+} + 2\,\text{SO}_4^{2-} + 16\,\text{H}^+$$

The second reaction shows that Fe³⁺, regenerated by the microbes, acts as the chemical oxidant of the mineral.

### Nitrification

Nitrification is the aerobic oxidation of ammonia to nitrate, carried out in two or three steps.

#### Ammonia Oxidation

$$\text{NH}_3 + \text{O}_2 + 2\,e^- + 2\,\text{H}^+ \xrightarrow{\text{AMO}} \text{NH}_2\text{OH} + \text{H}_2\text{O}$$



$$\text{NH}_2\text{OH} + \text{H}_2\text{O} \xrightarrow{\text{HAO}} \text{NO}_2^- + 5\,\text{H}^+ + 4\,e^-$$

- **AMO** (ammonia monooxygenase) is membrane-bound and requires O₂ as a co-substrate and two electrons from the quinone pool.
- **HAO** (hydroxylamine oxidoreductase) in ammonia-oxidizing bacteria (AOB) yields four electrons; two return to AMO and two flow to the terminal oxidase and to reverse electron flow.
- Ammonia-oxidizing archaea (AOA; Nitrososphaeria) use a distinct, copper-dependent pathway, and the exact steps for hydroxylamine and NO involvement are still debated.
- AOA often dominate in low-ammonium, acidic, or oligotrophic settings (open ocean, many soils), while AOB often dominate under high ammonium [a general pattern with many exceptions].

#### Nitrite Oxidation

$$\text{NO}_2^- + \text{H}_2\text{O} \xrightarrow{\text{NXR}} \text{NO}_3^- + 2\,\text{H}^+ + 2\,e^-$$

NXR (nitrite oxidoreductase) is a molybdenum-containing enzyme. Its orientation (periplasmic or cytoplasmic) differs among genera and influences proton-motive-force generation.

#### Comammox

Complete ammonia oxidation (comammox) by a single organism was demonstrated in 2015 in *Nitrospira* species. These organisms encode both AMO and NXR and are widespread in engineered and natural systems. A theoretical kinetic argument suggests complete oxidation may be favored under slow, substrate-limited growth [Speculation: the ecological significance remains under investigation].

#### Autotrophy and Yield

Nitrifiers (AOB, AOA, NOB) fix CO₂ through the CBB cycle (AOB and *Nitrobacter*), the reductive TCA cycle (*Nitrospira*), or the 3-hydroxypropionate/4-hydroxybutyrate cycle (AOA). Growth is slow. Doubling times of AOB are often around 8 hours to several days.

**Key Points**

- Nitrification is a rate-limiting step in nitrogen turnover in soils, aquaculture, and wastewater.
- Nitrification inhibitors (for example, nitrapyrin, dicyandiamide) are applied in agriculture to limit loss of nitrogen as nitrate and nitrous oxide.
- Nitrifier activity is sensitive to pH, temperature, oxygen, and inhibitors (heavy metals, high free ammonia).

### Anaerobic Ammonium Oxidation (Anammox)

Anammox bacteria (phylum Planctomycetota) convert ammonium and nitrite to dinitrogen gas.

$$\text{NH}_4^+ + \text{NO}_2^- \rightarrow \text{N}_2 + 2\,\text{H}_2\text{O} \qquad \Delta G^{\circ\prime} \approx -357\ \text{kJ/mol}$$

| Step | Enzyme | Reaction |
| --- | --- | --- |
| 1 | Nitrite reductase (NirS or NirK) | $\text{NO}_2^- + 2\,\text{H}^+ + e^- \rightarrow \text{NO} + \text{H}_2\text{O}$ |
| 2 | Hydrazine synthase (HZS) | $\text{NO} + \text{NH}_4^+ + 2\,\text{H}^+ + 3\,e^- \rightarrow \text{N}_2\text{H}_4 + \text{H}_2\text{O}$ |
| 3 | Hydrazine dehydrogenase (HDH) | $\text{N}_2\text{H}_4 \rightarrow \text{N}_2 + 4\,\text{H}^+ + 4\,e^-$ |

Distinctive features:

- Reactions occur inside an intracellular membrane-bound compartment called the **anammoxosome**.
- Membranes contain unusual **ladderane lipids**, which are thought to reduce membrane permeability to toxic intermediates [Inference].
- Doubling times are long (often 1-2 weeks or more).
- CO₂ is fixed through the Wood-Ljungdahl pathway, with nitrite oxidized to nitrate to supply electrons.
- Applications include energy-efficient nitrogen removal in wastewater (partial nitritation-anammox processes).

### Carbon Monoxide, Methane, and Other Inorganic Donors

- **Aerobic CO oxidizers** use molybdenum-containing CO dehydrogenase (CODH, Mo-Cu type) to oxidize CO to CO₂. They are often facultative, using CO as an energy source at low concentrations.
- **Anaerobic CO oxidizers** use Ni-Fe CODH, often coupled to hydrogenogenic or acetogenic pathways.
- **Methane and methanol oxidizers** (methanotrophs and methylotrophs) are generally classed as chemoorganotrophs/methylotrophs rather than lithotrophs, because their donors are one-carbon organic compounds.
- **Manganese, arsenic, selenium, and antimony** species can serve as donors in specific lineages. Energy conservation for Mn(II) oxidation is not firmly established for most reported organisms.
- **Phosphite (HPO₃²⁻)** oxidation to phosphate has been documented in *Desulfotignum phosphitoxidans* as an energy-yielding lithotrophic reaction.
- **Uranium(IV), thiocyanate, and cyanide** have been reported as unusual substrates in particular consortia or strains [Unverified for general lithotrophic energy conservation].

### Carbon Fixation in Chemolithoautotrophs

| Pathway | Signature enzymes | O₂ sensitivity | Typical chemolithoautotrophs |
| --- | --- | --- | --- |
| Calvin-Benson-Bassham (CBB) | RubisCO (forms I, II), phosphoribulokinase | Tolerant | *Cupriavidus necator*, *Thiobacillus*, *Nitrosomonas*, *Nitrobacter* |
| Reductive TCA (rTCA) | ATP-citrate lyase, 2-oxoglutarate:ferredoxin oxidoreductase | Often sensitive | *Hydrogenobacter*, *Aquifex*, *Sulfurimonas*, *Nitrospira*, *Leptospirillum* |
| Wood-Ljungdahl | CODH/acetyl-CoA synthase | Strictly anaerobic | Hydrogenotrophic acetogens and methanogens, anammox bacteria |
| 3-Hydroxypropionate/4-hydroxybutyrate (3HP/4HB) | Acetyl-/propionyl-CoA carboxylase | Aerobic | *Metallosphaera*, *Sulfolobus*, Nitrososphaeria (AOA) |
| Dicarboxylate/4-hydroxybutyrate (DC/4HB) | Pyruvate synthase, PEP carboxylase | Anaerobic | *Ignicoccus*, *Thermoproteus* |

**Cost.** In the CBB cycle, fixing one CO₂ requires 3 ATP and 2 NADPH; fixing six CO₂ to one hexose therefore requires 18 ATP and 12 NADPH. Chemolithoautotrophs obtain these from a limited-yield donor oxidation, which contributes to slow growth.

**CO₂ concentrating mechanisms.** Many CBB-using chemolithoautotrophs form **carboxysomes**, which are protein microcompartments encapsulating RubisCO and carbonic anhydrase, increasing local CO₂ and suppressing the oxygenase side reaction of RubisCO. Carboxysomes are classified as α-type (with form IA RubisCO) or β-type (with form IB).

**Key Points**

- Pathway choice correlates with oxygen tolerance and energy availability. The rTCA cycle is more energy-efficient, but its oxygen-sensitive enzymes restrict it to anoxic or microoxic niches.
- Marker genes (*cbbL*, *cbbM*, *aclB*, *acsB*) provide genomic evidence for the pathway present.

### Regulation and Physiological Flexibility

- **Substrate sensing**: regulatory hydrogenases and two-component systems adjust hydrogenase expression to H₂ availability.
- **Catabolite control**: *C. necator* represses lithoautotrophic genes when preferred organic substrates (such as fructose or succinate) are available, so it prefers heterotrophic growth when possible.
- **Oxygen response**: iron and sulfur oxidizers regulate terminal oxidases and cytochromes in response to O₂ concentration and pH.
- **Cell-density and stress regulation**: stringent response, quorum sensing, and acid-resistance systems adapt to low-energy, extreme habitats.
- **Dormancy and persistence**: some lithotrophs survive long periods of energy limitation by oxidizing trace substrates, such as atmospheric H₂ or CO, to maintain basal maintenance energy.

### Ecology and Biogeochemistry

#### Habitats

| Habitat | Dominant lithotrophic processes |
| --- | --- |
| Hydrothermal vents and seeps | Sulfide, H₂, and Fe²⁺ oxidation by free-living and symbiotic bacteria |
| Soils and agricultural systems | Ammonia and nitrite oxidation, H₂ and CO oxidation |
| Open ocean | AOA ammonia oxidation, NOB nitrite oxidation, anammox in oxygen minimum zones |
| Acidic mine sites | Fe²⁺ and S⁰ oxidation by acidophiles |
| Caves and subsurface | Fe, S, and Mn oxidizers support chemosynthetic food webs (for example Movile Cave) |
| Wastewater plants | Nitrifiers, anammox, sulfur oxidizers |
| Marine sediments | Sulfide oxidizers, including cable bacteria that couple distant sulfide oxidation and oxygen reduction through long-distance electron transport |

#### Biogeochemical Cycling

```mermaid
flowchart TD
    NH4["NH4+"] -->|"AOB / AOA (chemolithotrophs)"| NO2["NO2-"]
    NO2 -->|"NOB (chemolithotrophs)"| NO3["NO3-"]
    NH4 -->|"Anammox with NO2- (chemolithotroph)"| N2["N2"]
    NO3 -->|"Denitrification (often heterotrophic or S/Fe/H2 lithotrophic)"| N2
    H2S["H2S"] -->|"Sulfur oxidizers"| SO4["SO4 2-"]
    SO4 -->|"Sulfate reducers (including H2-oxidizing)"| H2S
    Fe2["Fe2+"] -->|"Iron oxidizers"| Fe3["Fe3+"]
    Fe3 -->|"Iron reducers"| Fe2
```

#### Symbiosis

Chemosynthetic symbioses allow animals to live in sulfide- or methane-rich settings where photosynthesis-derived food is scarce. Examples are vent tubeworms (*Riftia*), vent mussels (*Bathymodiolus*), deep-sea clams, and gutless marine worms (*Olavius algarvensis*). Host animals provide access to both electron donors (sulfide) and acceptors (oxygen) through specialized circulatory and respiratory adaptations.

#### Early Earth and Astrobiology

Hydrogen- and iron-based chemolithoautotrophy are considered plausible ancient metabolisms [Speculation: inferred from phylogenomic reconstructions of the last universal common ancestor and from geochemical analogs]. Subsurface lithoautotrophic ecosystems are used as analogs when considering life on other planetary bodies.

### Quantitative Treatment

#### Growth Yield and Efficiency

The yield coefficient relates biomass formed to substrate oxidized:

$$Y_{X/S} = \frac{\Delta X}{\Delta S}$$

Growth efficiency for lithoautotrophs is often expressed as the fraction of electron flow that is directed to biomass:

$$\eta = \frac{\text{electrons to biosynthesis}}{\text{total electrons from donor}}$$

For low-energy donors (Fe²⁺, NO₂⁻), $\eta$ is a small fraction. Reported yields for nitrifiers are only on the order of 0.03-0.1 g dry mass per gram of N oxidized, though values vary with species and conditions.

#### Monod Kinetics

Growth rate as a function of donor concentration $S$:

$$\mu = \mu_{\max}\,\frac{S}{K_s + S}$$

Doubling time is $t_d = \ln 2 / \mu$. Chemolithotrophs adapted to nutrient-poor environments (for example, AOA) often show low $K_s$ values, indicating high substrate affinity.

#### Worked Examples

**Example 1: Free energy of hydrogen oxidation**

$$\Delta E_0' = 0.82 - (-0.41) = 1.23\ \text{V}, \qquad \Delta G^{\circ\prime} = -2 \times 96.485 \times 1.23 \approx -237\ \text{kJ/mol H}_2$$

**Example 2: Moles of nitrite oxidized per mole of carbon fixed**

Suppose a nitrite oxidizer must make 6 mol of CO₂ into 1 mol of glucose-equivalent. Using the CBB requirement of 18 ATP and 12 NADPH per glucose, and assuming (illustratively) that 1 mol of nitrite oxidized supports 0.05 mol of ATP-equivalent after reverse-electron-flow losses, supplying the 18 ATP alone needs:

$$\frac{18}{0.05} = 360\ \text{mol nitrite per mol glucose-equivalent}$$

The 0.05 figure is a hypothetical value chosen to demonstrate scale. Real values must be measured for the specific organism and conditions.

**Example 3: Doubling time from Monod kinetics**

For $\mu_{\max} = 0.05\ \text{h}^{-1}$ (a slow-growing nitrifier, illustrative) and $S = K_s$:

$$\mu = \frac{0.05}{2} = 0.025\ \text{h}^{-1}, \qquad t_d = \frac{0.693}{0.025} \approx 27.7\ \text{h}$$

### Methods of Study

| Question | Approach |
| --- | --- |
| Is the isolate autotrophic? | Grow in mineral medium with CO₂/bicarbonate as sole carbon source; track ¹³C or ¹⁴C incorporation |
| Which donor supports growth? | Measure donor depletion (NH₄⁺ by colorimetry, NO₂⁻ with Griess reagent, Fe²⁺ with ferrozine, sulfide with methylene blue, H₂ by gas chromatography) |
| In situ activity | Stable isotope probing (DNA-SIP, RNA-SIP), NanoSIMS, microautoradiography combined with FISH (MAR-FISH), isotopic tracers such as ¹⁵N |
| Community composition | 16S rRNA amplicon sequencing, metagenomics, metatranscriptomics |
| Metabolic potential | Marker-gene screening (table below) |
| Kinetics | Chemostats, batch growth, respirometry, microsensors for O₂, H₂S, pH |
| Enrichment | Selective mineral medium with a single inorganic donor, incubated in the dark under defined gas phase |

**Typical enrichment medium for nitrifiers** (approximate; illustrative): mineral salts with NH₄⁺ (or NO₂⁻), carbonate or bicarbonate as the carbon source, trace elements (Fe, Cu, Mo, Zn), pH buffered near 7.5-8.0, incubated aerobically in the dark.

Hydrogen-oxidizing enrichments require specialized safety-rated gas handling, since H₂/O₂ mixtures within the flammable range are explosive.

#### Marker Genes for Genome-Based Inference

| Gene(s) | Function | Indicates |
| --- | --- | --- |
| *amoA* | Ammonia monooxygenase subunit A | Ammonia oxidation (AOB, AOA, comammox) |
| *hao* | Hydroxylamine oxidoreductase | Hydroxylamine oxidation (AOB) |
| *nxrA*, *nxrB* | Nitrite oxidoreductase | Nitrite oxidation |
| *hzsA* | Hydrazine synthase | Anammox |
| *hdh* | Hydrazine dehydrogenase | Anammox |
| *soxB*, *soxA*, *soxX* | Sox system | Thiosulfate and sulfur oxidation |
| *dsrAB*, *aprA* | Dissimilatory sulfite reductase, APS reductase | Sulfur oxidation or reduction (direction depends on lineage) |
| *sqr*, *fccAB* | Sulfide oxidation enzymes | Sulfide oxidation |
| *cyc2* | Outer-membrane cytochrome | Iron oxidation (some lineages) |
| *hupL*, *hoxH*, *hyaB* | [NiFe] hydrogenase large subunit | Hydrogen oxidation |
| *coxL* (form I) | CO dehydrogenase large subunit (Mo-Cu) | Aerobic CO oxidation |
| *cbbL*, *cbbM* | RubisCO | Calvin cycle |
| *aclB* | ATP-citrate lyase | Reductive TCA cycle |
| *acsB*, *cooS* | Acetyl-CoA synthase, CODH | Wood-Ljungdahl pathway |
| *mcrA* | Methyl-coenzyme M reductase | Methanogenesis |

Presence of a gene indicates potential; homologs may serve different functions in different lineages (for example *dsrAB* operates in reverse in sulfur oxidizers and forward in sulfate reducers), so phylogenetic placement of the gene must be checked.

#### Computational Example

**Example**

```python
import math

F = 96.485  # kJ / (V mol)

# (donor, acceptor, n electrons, E0' donor (V), E0' acceptor (V))
reactions = [
    ("H2 + 1/2 O2",        2, -0.41, 0.82),
    ("NO2- + 1/2 O2",      2,  0.43, 0.82),
    ("Fe2+ + 1/4 O2 (pH 2)", 1,  0.77, 0.82),
    ("H2S -> S0 + 1/2 O2", 2, -0.27, 0.82),
]

for name, n, e_donor, e_acceptor in reactions:
    dE = e_acceptor - e_donor
    dG = -n * F * dE
    print(f"{name:24s} dE0' = {dE:5.2f} V   dG0' = {dG:8.1f} kJ per reaction as written")
```

**Output**

```plaintext
H2 + 1/2 O2              dE0' =  1.23 V   dG0' =   -237.3 kJ per reaction as written
NO2- + 1/2 O2            dE0' =  0.39 V   dG0' =    -75.3 kJ per reaction as written
Fe2+ + 1/4 O2 (pH 2)     dE0' =  0.05 V   dG0' =     -4.8 kJ per reaction as written
H2S -> S0 + 1/2 O2       dE0' =  1.09 V   dG0' =   -210.3 kJ per reaction as written
```

The calculation illustrates why iron oxidation at low pH is energetically meager (about −5 kJ per mole of Fe²⁺ under standard conditions) and why iron oxidizers must process enormous amounts of Fe²⁺. Real $\Delta G$ values depend on the actual concentrations, pH, and speciation, and the Fe²⁺ result is strongly sensitive to the assumed $E_0'$ values.

### Applications

| Area | Application | Organisms or process |
| --- | --- | --- |
| Mining | Bioleaching and biooxidation of sulfidic ores | *Acidithiobacillus*, *Leptospirillum*, *Metallosphaera* |
| Wastewater | Nitrification, partial nitritation-anammox, sulfide control | AOB, NOB, anammox bacteria, sulfur oxidizers |
| Agriculture | Nitrogen turnover, nitrification inhibitors, biofertilizer research | Soil AOB/AOA |
| Gas treatment | Biofiltration of H₂S | Sulfur-oxidizing bacteria (for example *Thiobacillus*) |
| Biotechnology | Single-cell protein and bioplastics from H₂ and CO₂ | *Cupriavidus necator*, other knallgas bacteria |
| Electrosynthesis | Microbial electrosynthesis and bioelectrochemical systems | Hydrogenotrophic acetogens, methanogens, *Geobacter*, *Shewanella* (for extracellular electron transfer) |
| Remediation | Arsenite oxidation (for removal), nitrate removal using sulfur or hydrogen | *Thiobacillus denitrificans*, arsenite oxidizers |
| Environmental problems | Acid mine drainage generation, concrete and pipe corrosion (biogenic sulfuric acid) | Sulfur-oxidizing acidophiles |

### Comparison with Related Metabolic Modes

| Feature | Chemolithotrophy | Chemoorganotrophy | Photolithotrophy |
| --- | --- | --- | --- |
| Energy source | Inorganic chemical oxidation | Organic chemical oxidation | Light |
| Electron donor | Inorganic | Organic | Inorganic (H₂O, H₂S, Fe²⁺) |
| Typical carbon source | CO₂ (often) | Organic compounds | CO₂ |
| Reverse electron flow | Frequent | Rare | Frequent in anoxygenic phototrophs |
| Typical growth rate | Slow to moderate | Moderate to fast | Moderate |
| Environmental role | Primary production in the dark | Decomposition | Primary production in the light |

### Common Misconceptions and Edge Cases

| Misconception | Clarification |
| --- | --- |
| "Chemolithotrophs are always autotrophs" | Lithotrophy refers to the donor. Chemolithoheterotrophs and mixotrophs exist |
| "Chemolithotrophs live only in extreme habitats" | Nitrifiers and hydrogen oxidizers are abundant in ordinary soils, oceans, and wastewater |
| "All energy comes from forward electron flow" | Many lithotrophs spend much of their PMF on reverse electron flow |
| "Methanotrophs are lithotrophs" | Methane is a one-carbon organic compound, so methanotrophs are classed as methylotrophs (chemoorganotrophs) |
| "Sulfate reduction is not lithotrophy" | When H₂ is the donor, sulfate reducers are hydrogenotrophic chemolithotrophs |
| "Presence of *amoA* proves nitrification" | Gene presence shows potential and does not prove expression or activity |
| "Photosynthesis is the only primary production" | Chemosynthesis supports entire ecosystems in the dark |

**Conclusion**

Chemolithotrophy is the oxidation of inorganic electron donors to conserve energy, and it underpins primary production and element cycling in light-independent settings. Its defining physiological features are the thermodynamics of each donor-acceptor pair, the need for reverse electron flow when donors are more electropositive than NAD⁺/NADH, and a coupling to CO₂ fixation that is energetically costly. Hydrogen, sulfur, iron, nitrogen, and carbon monoxide oxidizers each rely on distinct enzymes, regulatory strategies, and habitats. Together they shape nitrogen and sulfur cycles, drive acid mine drainage and bioleaching, enable engineered wastewater treatment, and offer biotechnological routes to convert gases and minerals into biomass and products.

**Related Topics**

- Electron transport chains, quinone pools, and proton motive force
- Reverse electron transport and bioenergetics of low-energy donors
- Carbon fixation pathways (CBB, rTCA, Wood-Ljungdahl, 3HP/4HB) and RubisCO biochemistry
- Nitrogen cycle: nitrification, denitrification, anammox, and comammox
- Sulfur cycle and dissimilatory sulfur metabolism
- Hydrogenase structure, maturation, and oxygen tolerance
- Hydrothermal vent ecosystems and chemosynthetic symbioses
- Bioleaching, acid mine drainage, and biohydrometallurgy
- Extracellular electron transfer and microbial electrochemistry
- Stable isotope probing and metagenomic analysis of uncultured lithotrophs
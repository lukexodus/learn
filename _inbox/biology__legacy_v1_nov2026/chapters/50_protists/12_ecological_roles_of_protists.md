## Ecological Roles of Protists


### Overview

Protists are an informal, paraphyletic assemblage of eukaryotes that are not animals, land plants, or fungi. They occupy nearly every habitat on Earth: open oceans, freshwater lakes, soils, sediments, sea ice, the guts and tissues of animals, and the interiors of other protists. Their ecological influence is out of proportion to their size, because they operate at the base of food webs, drive global biogeochemical cycles, form symbioses that construct entire ecosystems (such as coral reefs), regulate bacterial and algal populations, and, in some cases, cause disease or toxic blooms.

Protists occupy three broad functional categories, though many species cross these boundaries:

- **Photoautotrophs** (algae) fix carbon using light.
- **Heterotrophs** (protozoa) consume bacteria, other protists, or organic matter by phagocytosis or absorption.
- **Mixotrophs** combine photosynthesis with ingestion of prey, and are now recognized as abundant in many aquatic systems.

**Key Points**

- Phytoplankton protists (diatoms, dinoflagellates, haptophytes, green algae) are responsible for roughly half of global photosynthetic carbon fixation, comparable to all land plants [approximate].
- Heterotrophic protists are the main consumers of bacteria and picophytoplankton, and they link microbial production to larger zooplankton through the **microbial loop**.
- Protists mediate nutrient regeneration (nitrogen, phosphorus, iron, silicon) and drive the **biological carbon pump**.
- Symbioses involving protists (zooxanthellae in corals, gut flagellates in termites, plastids acquired by kleptoplasty) are foundational to many ecosystems.
- Blooms of protists can support fisheries or, when harmful, damage ecosystems and human health.
- Protists are sensitive bioindicators and sources of paleoenvironmental records (foraminifera, diatoms, testate amoebae).

### Functional Groups and Trophic Modes

| Trophic mode | Description | Representative protists |
| --- | --- | --- |
| **Photoautotrophy** | Photosynthesis with plastids derived from primary or secondary endosymbiosis | Diatoms, coccolithophores, many dinoflagellates, green algae (*Ostreococcus*, *Chlamydomonas*), red algae, euglenids (some) |
| **Phagotrophic heterotrophy** | Engulfing bacteria, algae, or other protists | Ciliates, heterotrophic nanoflagellates, amoebae, choanoflagellates, radiolarians |
| **Osmotrophy** | Absorption of dissolved organic matter | Many oomycetes, labyrinthulids (thraustochytrids), some flagellates |
| **Mixotrophy** | Photosynthesis plus phagotrophy | Many dinoflagellates (*Karlodinium*), haptophytes (*Prymnesium*), chrysophytes (*Ochromonas*), some ciliates |
| **Kleptoplasty / symbiont-bearing** | Temporary retention of prey plastids or hosting of algal symbionts | *Mesodinium rubrum* (cryptophyte plastids), *Dinophysis*, many foraminifera and radiolarians |
| **Parasitism** | Obtaining resources from a living host | Apicomplexa, many dinoflagellate parasites (*Amoebophrya*), oomycetes, *Perkinsus* |
| **Saprotrophy and decomposition** | Feeding on dead organic matter | Thraustochytrids, slime molds, many soil amoebae |

#### Size Classes

Plankton ecologists classify protists by cell size, which correlates with trophic role and sinking and grazing dynamics.

| Size class | Approximate diameter | Typical protists |
| --- | --- | --- |
| **Picoplankton** | 0.2–2 µm | *Ostreococcus*, *Micromonas*, small heterotrophic flagellates |
| **Nanoplankton** | 2–20 µm | Many flagellates, small diatoms, coccolithophores such as *Emiliania huxleyi* |
| **Microplankton** | 20–200 µm | Large diatoms, dinoflagellates, many ciliates |
| **Mesoplankton and larger** | >200 µm | Colonial forms (*Phaeocystis* colonies), radiolarians and foraminifera at the upper end, chain-forming diatoms |

### Protists as Primary Producers

#### Major Photosynthetic Lineages

| Group | Supergroup | Ecological notes |
| --- | --- | --- |
| **Diatoms** (Bacillariophyta) | SAR (Stramenopiles) | Silica frustules. Dominate nutrient-rich, turbulent waters (upwelling zones, spring blooms). Major exporters of carbon to depth. |
| **Dinoflagellates** | SAR (Alveolata) | Diverse: autotrophs, heterotrophs, mixotrophs, and symbionts. Include bloom-formers and coral symbionts. |
| **Coccolithophores** (Haptophyta) | Haptista | Calcite plates (coccoliths). Form vast blooms visible from space (*Emiliania huxleyi*). Contribute to calcium carbonate sediments. |
| **Green algae** (Chlorophyta) | Archaeplastida | Dominant picoplankton in many waters. Freshwater phytoplankton and benthic mats. |
| **Red algae** (Rhodophyta) | Archaeplastida | Mostly benthic seaweeds, including calcified coralline algae that cement reefs. |
| **Brown algae** (Phaeophyceae) | SAR (Stramenopiles) | Kelp and rockweed forests that provide habitat and structure along temperate coasts. |
| **Cryptophytes, chrysophytes, raphidophytes, euglenids** | Various | Important in freshwater and coastal phytoplankton. |

#### Quantifying Primary Production

Primary productivity is commonly measured as carbon fixed per unit area and time. A simple light-limited model of net production, often used for phytoplankton in a mixed layer, relates the specific growth rate $\mu$ to light and loss:

$$\mu=\mu_{max}\,\frac{I}{I+K_I}-m$$

where $\mu_{max}$ is the maximum specific growth rate, $I$ is irradiance, $K_I$ is the half-saturation irradiance, and $m$ is the specific loss rate (respiration, mortality, grazing, sinking). Nutrient limitation is often described with the Monod form:

$$\mu=\mu_{max}\,\frac{S}{K_S+S}$$

where $S$ is limiting nutrient concentration and $K_S$ is the half-saturation constant. Real communities are limited by several factors at once, so these are simplifications.

**Example**

```python
import numpy as np

mu_max = 1.2   # per day (illustrative)
K_I = 40.0     # umol photons m^-2 s^-1 (illustrative)
m = 0.15       # per day

for I in [5, 20, 40, 100, 300]:
    mu = mu_max * I / (I + K_I) - m
    doubling = np.log(2) / mu if mu > 0 else float('inf')
    print(f"I = {I:3d}: mu = {mu:.3f}/day, doubling time = {doubling:.2f} days")
```

**Output**



```
I =   5: mu = 0.002/day, doubling time = 346.57 days
I =  20: mu = 0.250/day, doubling time = 2.77 days
I =  40: mu = 0.450/day, doubling time = 1.54 days
I = 100: mu = 0.771/day, doubling time = 0.90 days
I = 300: mu = 0.953/day, doubling time = 0.73 days
```

Parameter values are illustrative. Real values vary with species, temperature, acclimation, and nutrient status, and photoinhibition at high light is not captured by this form.

#### Limiting Nutrients

- **Nitrogen** limits production in much of the open subtropical ocean.
- **Iron** limits production in high-nutrient, low-chlorophyll (HNLC) regions such as the Southern Ocean, the subarctic Pacific, and the equatorial Pacific. Iron-fertilization experiments in these regions stimulated diatom blooms.
- **Phosphorus** limits many freshwater lakes and some ocean regions.
- **Silicon** limits diatoms specifically because of their silica frustules.

### Protists in Food Webs: The Microbial Loop

(svg_diagram) The microbial loop and its connections to the classical food chain are summarized below.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" role="img" aria-labelledby="mlTitle">
<title id="mlTitle">Microbial Loop and Classical Food Chain (svg_diagram)</title>
<rect width="900" height="470" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="17" font-weight="bold" fill="#222">Microbial Loop and Classical Food Chain (svg_diagram)</text>
<g font-family="sans-serif" font-size="13" fill="#222">
<rect x="340" y="55" width="220" height="50" rx="8" fill="#d9f0c1" stroke="#4f772d" stroke-width="2" />
<text x="450" y="78" text-anchor="middle">Phytoplankton (large and small)</text>
<text x="450" y="94" text-anchor="middle" font-size="11">primary production</text>
<rect x="40" y="170" width="200" height="50" rx="8" fill="#dbeafe" stroke="#2a6f97" stroke-width="2" />
<text x="140" y="193" text-anchor="middle">Dissolved organic matter</text>
<text x="140" y="209" text-anchor="middle" font-size="11">(DOM)</text>
<rect x="40" y="290" width="200" height="50" rx="8" fill="#fde7c7" stroke="#a65f00" stroke-width="2" />
<text x="140" y="313" text-anchor="middle">Heterotrophic bacteria</text>
<text x="140" y="329" text-anchor="middle" font-size="11">and archaea</text>
<rect x="340" y="290" width="220" height="50" rx="8" fill="#f4a6a6" stroke="#a33" stroke-width="2" />
<text x="450" y="313" text-anchor="middle">Heterotrophic nanoflagellates</text>
<text x="450" y="329" text-anchor="middle" font-size="11">and small ciliates</text>
<rect x="640" y="230" width="220" height="50" rx="8" fill="#e9d8fd" stroke="#6b46c1" stroke-width="2" />
<text x="750" y="253" text-anchor="middle">Microzooplankton</text>
<text x="750" y="269" text-anchor="middle" font-size="11">(ciliates, dinoflagellates)</text>
<rect x="640" y="360" width="220" height="50" rx="8" fill="#fde7c7" stroke="#a65f00" stroke-width="2" />
<text x="750" y="383" text-anchor="middle">Mesozooplankton</text>
<text x="750" y="399" text-anchor="middle" font-size="11">(copepods) and higher trophic levels</text>
<rect x="340" y="400" width="220" height="40" rx="8" fill="#eeeeee" stroke="#666" stroke-width="2" />
<text x="450" y="425" text-anchor="middle">Viruses (lysis releases DOM)</text>
<line x1="340" y1="90" x2="245" y2="170" stroke="#333" stroke-width="2" marker-end="url(#ml)" />
<text x="250" y="125" font-size="11">exudation, lysis</text>
<line x1="140" y1="222" x2="140" y2="288" stroke="#333" stroke-width="2" marker-end="url(#ml)" />
<line x1="242" y1="315" x2="338" y2="315" stroke="#333" stroke-width="2" marker-end="url(#ml)" />
<text x="290" y="305" text-anchor="middle" font-size="11">grazing</text>
<line x1="562" y1="308" x2="638" y2="265" stroke="#333" stroke-width="2" marker-end="url(#ml)" />
<line x1="562" y1="80" x2="740" y2="228" stroke="#333" stroke-width="2" marker-end="url(#ml)" />
<line x1="750" y1="282" x2="750" y2="358" stroke="#333" stroke-width="2" marker-end="url(#ml)" />
<line x1="450" y1="400" x2="450" y2="342" stroke="#333" stroke-width="1.5" stroke-dasharray="5 4" marker-end="url(#ml)" />
<line x1="340" y1="425" x2="140" y2="342" stroke="#333" stroke-width="1.5" stroke-dasharray="5 4" marker-end="url(#ml)" />
</g>
</svg>

#### Roles of Heterotrophic Protists

- **Bacterivory.** Heterotrophic nanoflagellates (HNF, typically 2–20 µm) and small ciliates are the dominant consumers of bacteria in many aquatic systems. Grazing commonly accounts for a large share of bacterial mortality, with the rest attributed to viral lysis. The relative importance varies with environment.
- **Trophic upgrading and linking.** Bacteria and picophytoplankton are too small for most copepods to capture efficiently. Protist grazers repackage this production into larger cells and lipids that mesozooplankton can eat.
- **Microzooplankton grazing on phytoplankton.** Dilution experiments indicate that microzooplankton (mainly ciliates and heterotrophic dinoflagellates) consume a substantial share of daily phytoplankton production in many ocean regions, often reported as a majority [approximate].
- **Nutrient regeneration.** Grazers excrete ammonium, phosphate, and dissolved organic compounds, which support further bacterial and algal growth.
- **Selective feeding and community structure.** Prey size, shape, motility, and chemical cues influence which prey are eaten, shaping bacterial and algal community composition. Grazing resistance (filamentous or aggregated bacteria, spines on algae) is a common evolutionary response.

#### Grazing Dynamics and the Dilution Method

The **dilution technique** estimates phytoplankton growth rate $\mu$ and microzooplankton grazing rate $g$. Seawater is diluted with filtered water in different proportions, which reduces encounter rates between grazers and prey without changing the nutrient environment much. The apparent growth rate $k$ at dilution fraction $D$ (fraction of whole seawater) follows

$$k = \mu - g\,D$$

A linear regression of $k$ against $D$ gives $\mu$ as the intercept and $g$ as the negative of the slope.

**Example**

```python
import numpy as np

D = np.array([0.1, 0.25, 0.5, 0.75, 1.0])   # dilution fraction
k = np.array([0.82, 0.74, 0.60, 0.46, 0.33])  # apparent growth (per day), illustrative

slope, intercept = np.polyfit(D, k, 1)
mu = intercept
g = -slope
print(f"phytoplankton growth mu = {mu:.2f} per day")
print(f"microzooplankton grazing g = {g:.2f} per day")
print(f"fraction of production grazed = {g/mu:.2f}")
```

**Output**



```
phytoplankton growth mu = 0.89 per day
microzooplankton grazing g = 0.55 per day
fraction of production grazed = 0.62
```

The data are illustrative. The method assumes a linear grazing response, no change in prey growth upon dilution, and no nutrient limitation effects. Real experiments can violate these assumptions.

#### Mixotrophy

Mixotrophic protists blur the distinction between producers and consumers. Constitutive mixotrophs (with their own plastids) and non-constitutive mixotrophs (which acquire plastids or algal symbionts from prey) are common. Mixotrophy can:

- Allow growth under low nutrient or low light conditions by supplementing photosynthesis with prey ingestion.
- Shorten food chains by combining producer and consumer roles in one cell.
- Increase the efficiency of carbon transfer in nutrient-poor waters.

Modeling studies and field measurements suggest that mixotrophs make up a substantial share of bacterivory in sunlit oligotrophic waters [approximate], although estimates differ among regions and methods.

### Protists and Global Biogeochemical Cycles

#### The Biological Carbon Pump

The **biological carbon pump** transfers carbon fixed at the sea surface to the deep ocean and sediments.

```mermaid
flowchart TD
    A["Atmospheric CO2 dissolves in surface ocean"] --> B["Phytoplankton photosynthesis: diatoms, coccolithophores, others"]
    B --> C["Grazing by microzooplankton and mesozooplankton"]
    B --> D["Aggregation into marine snow"]
    C --> E["Fecal pellets"]
    D --> F["Sinking particle flux"]
    E --> F
    F --> G["Remineralization in the water column by bacteria and protists"]
    F --> H["Burial in sediments"]
    G --> I["Dissolved inorganic carbon returned to deep water"]
    H --> J["Long-term carbon storage"]
```

- **Diatoms** form large, fast-sinking aggregates and are important exporters, especially after spring blooms. Their silica frustules add ballast.
- **Coccolithophores** produce calcite plates that add ballast to sinking particles, which can enhance export of organic carbon. Calcification also produces CO₂ locally, so the net effect on atmospheric CO₂ is more complex than ballast alone suggests [Inference on net balance].
- **Radiolarians and foraminifera** contribute rapidly sinking tests. Their remains build siliceous and calcareous oozes on the seafloor.
- **Mineralization and the "twilight zone."** Most sinking organic matter is remineralized in the upper ocean, and only a small fraction reaches the deep sea. Protist grazers and bacteria are major agents of this remineralization.

Particle flux with depth is often described empirically by a power law (the Martin curve):

$$F(z)=F(z_0)\left(\frac{z}{z_0}\right)^{-b}$$

where $F$ is particulate organic carbon flux at depth $z$, $z_0$ is a reference depth (commonly about 100 m), and $b$ is an attenuation exponent, often near 0.86 in the original formulation. Observed $b$ varies by region and ecosystem.

**Example**

```python
F0 = 10.0   # flux at 100 m, mg C m^-2 d^-1 (illustrative)
z0 = 100.0
b = 0.86

for z in [100, 200, 500, 1000, 2000]:
    F = F0 * (z / z0) ** (-b)
    print(f"depth {z:4d} m: flux = {F:.2f} mg C m^-2 d^-1 ({100*F/F0:.1f}% of 100 m flux)")
```

**Output**



```
depth  100 m: flux = 10.00 mg C m^-2 d^-1 (100.0% of 100 m flux)
depth  200 m: flux = 5.51 mg C m^-2 d^-1 (55.1% of 100 m flux)
depth  500 m: flux = 2.13 mg C m^-2 d^-1 (21.3% of 100 m flux)
depth 1000 m: flux = 1.17 mg C m^-2 d^-1 (11.7% of 100 m flux)
depth 2000 m: flux = 0.64 mg C m^-2 d^-1 (6.4% of 100 m flux)
```

The reference flux is illustrative, and real attenuation varies with temperature, particle composition, and food web structure.

#### Nitrogen, Phosphorus, Silicon, and Sulfur

- **Nitrogen.** Protists consume nitrate, ammonium, and organic nitrogen. Diatoms in some groups can store nitrate in vacuoles and may perform dissimilatory nitrate reduction to ammonium. Some diatoms host cyanobacterial endosymbionts (for example, *Richelia* in *Rhizosolenia* and *Hemiaulus*) that fix nitrogen, and a nitrogen-fixing cyanobacterial endosymbiont (UCYN-A) of a haptophyte has been shown to be evolving toward an organelle ("nitroplast"), which illustrates protist-bacterium cooperation in the nitrogen cycle.
- **Silicon.** Diatoms take up dissolved silicic acid to build frustules, and their activity strongly influences the global silicon cycle.
- **Sulfur.** Phytoplankton such as *Emiliania huxleyi* and some dinoflagellates produce **dimethylsulfoniopropionate (DMSP)**, which is converted to dimethyl sulfide (DMS). DMS is a volatile sulfur compound that contributes to cloud condensation nuclei, and this link is the basis of the proposed CLAW hypothesis (a climate feedback). The strength of this feedback is debated [Unverified].
- **Phosphorus and iron.** Protist grazing and excretion regenerate dissolved phosphorus and iron, extending the supply for other microbes.

#### Carbonate and Silica Sediments

| Protist | Mineral | Ecological and geological role |
| --- | --- | --- |
| **Coccolithophores** | Calcite (coccoliths) | Chalk deposits (for example, the White Cliffs of Dover) and carbonate ooze |
| **Foraminifera** | Calcite (tests) | Carbonate sediments and paleoclimate proxies |
| **Diatoms** | Opal (amorphous silica) | Diatomaceous earth and siliceous ooze |
| **Radiolarians** | Opal (some use strontium sulfate, as in Acantharea) | Siliceous ooze, chert formation |

**Ocean acidification** reduces carbonate ion availability. Calcifying protists such as coccolithophores and foraminifera are therefore a focus of research, although responses vary strongly between species and strains.

### Protist Symbioses

#### Photosymbiosis

| Symbiosis | Host | Symbiont | Ecological outcome |
| --- | --- | --- | --- |
| **Coral–zooxanthellae** | Corals, anemones, giant clams | Dinoflagellates (Symbiodiniaceae) | Symbionts supply photosynthate to the host, which provides inorganic nutrients and shelter. This supports reef-building in nutrient-poor tropical waters. |
| **Foraminifera and radiolarians with algal symbionts** | Planktonic and benthic foraminifera, radiolarians | Dinoflagellates, diatoms, chlorophytes | Symbionts support growth in oligotrophic waters and contribute to ocean carbon cycling. |
| **Ciliate–*Chlorella*** | *Paramecium bursaria* | Green algae | Photosynthetic products supplement the ciliate's nutrition. |
| **Lichen-like and sponge associations** | Various | Protist algae | Contribute to benthic production. |

**Coral bleaching.** Heat or light stress disrupts the coral–Symbiodiniaceae partnership, and the host loses its symbionts or their pigments. Prolonged bleaching can cause coral death. Thermal tolerance differs among Symbiodiniaceae genera and species, and the symbiont community can shift in some corals.

#### Digestive and Gut Symbioses

- **Termite and wood-roach gut flagellates** (parabasalids and oxymonads such as *Trichonympha*) digest cellulose with the help of bacterial symbionts. The insect host depends on them for energy from wood, and the relationship is an example of obligate mutualism. Many of these flagellates have lost the ability to live without their host.
- **Ruminant ciliates** (entodiniomorphs, holotrich ciliates) live in the rumen. They graze bacteria, ferment starch and plant fiber, and shape the rumen microbiome. Their net contribution to host nutrition and methane output is complex and varies with diet.
- **Anaerobic ciliates with methanogenic endosymbionts** use hydrogenosomes, and archaeal symbionts consume the hydrogen they produce, an example of interspecies hydrogen transfer.

#### Kleptoplasty and Acquired Phototrophy

- ***Mesodinium rubrum*** (a ciliate) retains cryptophyte plastids and nuclei from prey for photosynthesis. *Dinophysis* species acquire plastids from *Mesodinium*, which itself ate a cryptophyte, so this is a chain of acquisitions.
- Several foraminifera retain diatom chloroplasts.
- Some sea slugs retain plastids from ingested algae, though the slugs are animals and the plastids are not maintained indefinitely.

#### Endosymbiosis and Evolution

Primary endosymbiosis of a cyanobacterium created the plastids of Archaeplastida (red algae, green algae, plants). **Secondary** and **tertiary endosymbiosis**, in which one eukaryote engulfed another algal eukaryote, gave rise to the plastids of diatoms, dinoflagellates, haptophytes, cryptophytes, euglenids, and others. This history spread photosynthesis across several eukaryotic supergroups and explains the diversity of plastid pigments and membranes in protist algae.

### Protists as Decomposers and Soil Organisms

- **Soil protists** (amoebae, flagellates, ciliates) are abundant bacterivores and fungivores. They release nitrogen locked in bacterial biomass as ammonium, which plants can take up. This is the "microbial loop in soil" or the **soil protist loop** concept. Their grazing can alter bacterial community composition and root-associated microbiomes, and can help suppress or promote plant pathogens.
- **Slime molds** (*Dictyostelium*, *Physarum*) feed on bacteria and decaying organic matter on forest floors and in litter.
- **Thraustochytrids and labyrinthulids** (Stramenopiles) are common in marine and coastal waters and detritus, where they degrade organic matter and produce polyunsaturated fatty acids that can be passed up food webs.
- **Oomycetes** such as *Saprolegnia* decompose dead organic matter in freshwater, though some are pathogens.

### Interactions with Other Organisms

#### Predator–Prey and Competition

A basic model of predator-prey dynamics between a protist grazer (predator, $P$) and its bacterial prey ($B$) uses a Lotka–Volterra framework, extended here with prey saturation (Holling type II):

$$\frac{dB}{dt}=rB\left(1-\frac{B}{K}\right)-\frac{a\,B}{1+a\,h\,B}\,P$$



$$\frac{dP}{dt}=e\,\frac{a\,B}{1+a\,h\,B}\,P-d\,P$$

where $r$ is prey growth rate, $K$ is prey carrying capacity, $a$ is attack rate, $h$ is handling time, $e$ is conversion efficiency, and $d$ is predator mortality. Classic laboratory experiments with ciliates (such as *Paramecium* and *Didinium*) have been used to study cycles and extinctions in such systems.

**Example**

```python
import numpy as np
from scipy.integrate import solve_ivp

r, K, a, h, e, d = 1.0, 100.0, 0.05, 0.1, 0.4, 0.3

def f(t, y):
    B, P = y
    func = a * B / (1 + a * h * B)
    return [r * B * (1 - B / K) - func * P, e * func * P - d * P]

sol = solve_ivp(f, [0, 200], [20.0, 5.0], t_eval=np.linspace(0, 200, 5))
for t, B, P in zip(sol.t, sol.y[0], sol.y[1]):
    print(f"t = {t:5.1f}: prey = {B:6.2f}, predator = {P:5.2f}")
```

The numerical results depend on parameters, initial conditions, and solver settings, so the model is shown as a template rather than a prediction for any specific system. Parameter values here are illustrative.

#### Parasitism and Top-Down Control

- **Parasitic dinoflagellates** (*Amoebophrya*) infect other dinoflagellates and can terminate blooms.
- **Chytrid fungi and other parasites** infect diatoms and other protists. (Chytrids are fungi, not protists, but they are important regulators of protist populations.)
- **Viruses** infect protists such as *Emiliania huxleyi* (coccolithovirus) and *Micromonas*. Giant viruses infecting amoebae and algae are abundant. Viral lysis releases dissolved organic matter and can cause bloom collapse (the "viral shunt").

#### Defenses

- Spines, colony formation, and silica or calcite armor deter grazers.
- Chemical defenses include toxins (some dinoflagellates and haptophytes) and production of grazer-deterrent compounds.
- Rapid swimming, trichocyst discharge, and cyst formation can reduce predation or infection.

### Blooms and Harmful Algal Events

#### Beneficial Blooms

Spring diatom blooms in temperate and polar waters provide large pulses of food for zooplankton and fish larvae, and they underpin many fisheries. Upwelling regions (such as off Peru, California, and Namibia) support high protist production and large fisheries.

#### Harmful Algal Blooms (HABs)

| Type | Example protist | Effect |
| --- | --- | --- |
| **Toxin-producing** | *Alexandrium* (paralytic shellfish toxins), *Karenia brevis* (brevetoxins), *Pseudo-nitzschia* (domoic acid), *Dinophysis* (okadaic acid) | Poisoning of shellfish consumers, marine mammal and seabird deaths, fish kills |
| **High-biomass** | *Phaeocystis*, *Noctiluca*, various dinoflagellates | Oxygen depletion, foam, gill clogging, disruption of food webs |
| **Fish-killing** | *Prymnesium parvum*, *Karlodinium* | Gill damage and mass fish kills in estuaries and ponds |
| **Freshwater blooms** | Mostly cyanobacteria (not protists), though some protists such as *Prymnesium* and *Ceratium* also bloom | Taste and odor problems, toxin risk |

**Bloom development.** Blooms typically arise when growth exceeds losses (grazing, viral lysis, sinking, dilution). Contributing factors include nutrient supply (including agricultural runoff), stratification, temperature, light, and seed populations from resting cysts. Many dinoflagellates form cysts that overwinter in sediments, so bloom timing can depend on cyst germination.

**Red tides.** The term is informal, since not all blooms are red and not all red water is harmful.

#### Bloom Termination and Ecosystem Effects

Bloom termination by nutrient exhaustion, grazing, parasite or viral infection, and sinking leads to bacterial decomposition. Decomposition can deplete oxygen, creating **hypoxia** ("dead zones"), as in the northern Gulf of Mexico. Nutrient enrichment (eutrophication) from human activity is a major driver of such events.

### Protists as Bioindicators and Paleoecological Archives

| Group | Use |
| --- | --- |
| **Foraminifera** | Oxygen isotope ($\delta^{18}\mathrm{O}$) ratios and trace metals (for example, Mg/Ca) in calcite tests reconstruct past temperature and ice volume. Species assemblages reflect water mass conditions. |
| **Diatoms** | Species assemblages in lake and coastal sediments reconstruct past pH, salinity, nutrient levels, and water quality. Widely used in freshwater biomonitoring. |
| **Testate amoebae** | Peatland assemblages reconstruct past water-table depth and climate. |
| **Dinoflagellate cysts (dinocysts)** | Indicate past surface temperature, salinity, and productivity. |
| **Coccolithophores** | Coccolith assemblages and alkenones (lipids from certain haptophytes) provide sea-surface temperature estimates through the $U^{K'}_{37}$ index. |
| **Radiolarians** | Biostratigraphy and paleoceanographic reconstruction. |
| **Ciliates and other protists in water treatment** | Community composition in activated sludge indicates treatment performance. |

The oxygen isotope ratio is expressed in per mil notation as

$$\delta^{18}\mathrm{O}=\left(\frac{(^{18}\mathrm{O}/^{16}\mathrm{O})_{sample}}{(^{18}\mathrm{O}/^{16}\mathrm{O})_{standard}}-1\right)\times 1000$$

Interpretation of proxy data requires calibration and caution, since species-specific "vital effects," diagenesis, and mixed signals can affect reconstructions.

### Anthropogenic Change and Protists

- **Warming and stratification** can shift phytoplankton community size structure toward smaller cells in some regions, which may reduce carbon export. Projections are uncertain.
- **Ocean acidification** may affect calcifiers such as coccolithophores and foraminifera, with strongly species- and strain-dependent outcomes.
- **Eutrophication** promotes blooms and hypoxia.
- **Coral reef decline** is linked to bleaching of dinoflagellate symbioses.
- **Microplastics and chemical pollutants** can be ingested by or toxic to protists. They may also alter biofilm communities.
- **Range expansion and invasion.** Ship ballast water and aquaculture can introduce cysts and non-native protists.
- **Biotechnology and restoration.** Microalgae are used for wastewater treatment, biofuel research, and aquaculture feed.

### Methods in Protist Ecology

| Method | Application |
| --- | --- |
| **Microscopy and flow cytometry** | Counting and sizing cells, distinguishing pigmented from non-pigmented groups |
| **Pigment analysis (HPLC)** | Estimating community composition using diagnostic pigments (for example, fucoxanthin for diatoms) |
| **Satellite remote sensing** | Estimating surface chlorophyll and bloom extent |
| **Dilution and grazing experiments** | Estimating growth and grazing rates |
| **Radiolabeled or stable isotope incubations ($^{14}$C, $^{13}$C, $^{15}$N)** | Measuring primary production and nutrient uptake |
| **18S rRNA metabarcoding and metagenomics** | Surveying diversity and relative abundance. Gene copy number varies among species, so read counts are not direct measures of biomass |
| **Single-cell genomics and transcriptomics** | Linking function to uncultured lineages |
| **Sediment traps and cores** | Measuring export flux and reconstructing past communities |
| **Mesocosm experiments** | Testing responses to nutrients, temperature, and CO₂ in semi-natural enclosures |

Global surveys, such as the Tara Oceans expedition, have revealed extensive protist diversity and many uncultured lineages, with strong dependence of community composition on environmental gradients.

### Common Misconceptions

- **"Plants produce most of the oxygen we breathe."** Marine phytoplankton, many of them protists, contribute a large share of photosynthetic oxygen production. Net oxygen accumulation in the atmosphere is a more complex balance with respiration and burial.
- **"Protists are only microscopic and unimportant."** Seaweeds such as giant kelp are protists in the broad, traditional sense and form large ecosystems. Microscopic protists also dominate global carbon fixation in the oceans.
- **"All algal blooms are toxic."** Most blooms are harmless or beneficial. Toxicity depends on the species and conditions.
- **"Protists are either producers or consumers."** Many are mixotrophs that do both.
- **"Algae blooms in lakes are always protists."** Many freshwater harmful blooms are caused by cyanobacteria, which are bacteria and not protists.
- **"Heterotrophic protists only eat bacteria."** Many consume algae, other protists, fungi, and even small animals.

**Key Points**

- Protists are major primary producers, grazers, decomposers, symbionts, and parasites across aquatic and terrestrial ecosystems.
- Phytoplankton protists fix a large share of global carbon, and heterotrophic and mixotrophic protists control bacterial and algal populations through the microbial loop.
- Protists shape the carbon, nitrogen, silicon, sulfur, and iron cycles, and the biological carbon pump links their activity to climate.
- Symbioses such as coral–Symbiodiniaceae and termite gut flagellates support entire ecosystems and animal lifestyles.
- Blooms can be beneficial or harmful, and eutrophication and warming influence their frequency and impact.
- Protist remains and assemblages serve as environmental indicators and records of past climate.

**Conclusion**

The ecological importance of protists comes from their diversity of lifestyles and their position at the base and middle of food webs. They fix carbon, recycle nutrients, regulate microbial populations, build reefs and sediments, and form partnerships with animals. Changes in climate, nutrient loading, and ocean chemistry alter protist communities, with consequences that propagate through food webs and biogeochemical cycles. Understanding protist ecology is therefore essential for interpreting ecosystem function and for predicting how aquatic and soil systems respond to environmental change.

**Related Topics**

- Microbial loop and marine food webs
- Biological carbon pump and ocean carbon cycling
- Primary and secondary endosymbiosis
- Coral reef symbioses and bleaching
- Harmful algal blooms and eutrophication
- Mixotrophy and plankton functional types
- Soil microbial communities and protist grazing
- Paleoceanography and microfossil proxies
- Viruses of protists and the viral shunt
- Environmental DNA and metabarcoding of protists
- Climate change and plankton community shifts
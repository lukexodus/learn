## Carnivorous and Parasitic Plants


### Overview

Most land plants are **autotrophs**. They fix carbon by photosynthesis and take up water and minerals through roots. Two groups of flowering plants supplement or replace parts of this strategy by exploiting other organisms.

- **Carnivorous plants** attract, capture, kill, and digest animal prey (mostly arthropods, sometimes protozoa, nematodes, or small vertebrates) and absorb the released nutrients. Their gain is mainly **nitrogen (N), phosphorus (P), and other minerals**. They remain photosynthetic.
- **Parasitic plants** form a specialized organ, the **haustorium**, that connects to the vascular tissue of a **host plant** and withdraws **water, minerals, and often organic carbon**.

Both strategies are major evolutionary departures from standard root-based nutrition. They show how plants can reorganize leaves, roots, secretory glands, and vascular connections to acquire resources from outside the soil solution.

Three concepts are used throughout this topic:

- **Xylem** carries water and dissolved minerals, driven mainly by transpiration-generated tension. **Phloem** carries sugars and other organic solutes from sources to sinks by pressure-driven flow.
- **Water potential** ($\Psi$) is the potential energy of water per unit volume. Water moves toward more negative $\Psi$.
- **Jasmonates (JA)** are lipid-derived hormones that coordinate plant responses to wounding and herbivores. They are central to regulating carnivorous trap secretion.

**Key Points**

- Roughly 800–900 species of flowering plants are carnivorous, and carnivory arose independently about 10–12 times (estimates vary with the criteria used).
- Roughly 4,500–4,750 species (about 1% of angiosperms) are parasitic, with about 12–13 independent origins of parasitism (estimates vary).
- Carnivory is favored in sunny, wet, nutrient-poor habitats, where the benefit of extra nutrients outweighs the cost of building traps.
- Carnivorous plants co-opted defense proteins (chitinases, proteases, phosphatases) and wound-signaling pathways for digestion.
- Parasitic plants must maintain a **lower water potential than the host** to draw xylem sap through the haustorium.
- Holoparasites tap both xylem and phloem and have little or no photosynthesis. Hemiparasites are green and typically tap xylem.
- Physiological details vary among species, populations, and environmental conditions. Numerical values below are representative, not universal.

### Nutritional Strategies Compared

| Strategy | Carbon source | Main nutrient source | Specialized organ | Examples |
| --- | --- | --- | --- | --- |
| Autotroph (typical) | Photosynthesis | Soil via roots, often with mycorrhizal fungi | Roots | Most plants |
| Carnivore | Photosynthesis | Soil plus digested prey | Traps (modified leaves) | *Nepenthes*, *Dionaea*, *Drosera* |
| Hemiparasite | Photosynthesis plus some host carbon | Host xylem | Haustorium | *Striga*, *Viscum*, *Santalum* |
| Holoparasite | Host phloem and xylem | Host | Haustorium (or endophytic body) | *Orobanche*, *Rafflesia*, many *Cuscuta* |
| Mycoheterotroph (distinct strategy) | Fungal partner | Fungal partner | Roots with fungal coils | *Monotropa*, some orchids |

Mycoheterotrophs exploit soil fungi rather than other plants directly. They are noted here only for contrast and are not true haustorial parasites.

### Carnivorous Plants

#### Diversity and Evolutionary Origins

Carnivory is spread across five angiosperm orders: Poales, Caryophyllales, Oxalidales, Ericales, and Lamiales.

| Order | Family | Genera (approx. species) | Trap type |
| --- | --- | --- | --- |
| Caryophyllales | Nepenthaceae | *Nepenthes* (170+) | Pitfall |
| Caryophyllales | Droseraceae | *Drosera* (~250), *Dionaea* (1), *Aldrovanda* (1) | Active flypaper; snap |
| Caryophyllales | Drosophyllaceae | *Drosophyllum* (1) | Passive flypaper |
| Caryophyllales | Dioncophyllaceae | *Triphyophyllum* (1) | Flypaper (juvenile stage) |
| Ericales | Sarraceniaceae | *Sarracenia* (8–11), *Darlingtonia* (1), *Heliamphora* (20+) | Pitfall |
| Ericales | Roridulaceae | *Roridula* (2) | Passive flypaper, no own digestion |
| Oxalidales | Cephalotaceae | *Cephalotus* (1) | Pitfall |
| Lamiales | Lentibulariaceae | *Pinguicula* (~100), *Utricularia* (~250), *Genlisea* (~30) | Flypaper; suction; eel-trap |
| Lamiales | Byblidaceae | *Byblis* (~8) | Passive flypaper |
| Lamiales | Plantaginaceae | *Philcoxia* (few) | Subterranean adhesive leaves (nematodes) |
| Poales | Bromeliaceae | *Brocchinia*, *Catopsis* | Tank/pitfall; evidence strongest for *Brocchinia reducta* |
| Poales | Eriocaulaceae | *Paepalanthus* (putative) | Carnivory status limited [Unverified] |

Genomic findings:

- Whole-genome sequences of *Cephalotus follicularis*, *Utricularia gibba*, *Genlisea*, *Nepenthes*, and Droseraceae show that digestive enzymes of unrelated lineages converged on similar amino acid substitutions (Fukushima et al., 2017).
- *Dionaea* and *Aldrovanda* share a snap-trap-bearing ancestor, and whole-genome duplication is implicated in Droseraceae carnivory (Palfalvi et al., 2020).
- *Utricularia gibba* and *Genlisea* have very small genomes (on the order of 60–100 Mb) with little non-coding DNA, despite a history of genome duplications.

#### Ecological Context and the Cost–Benefit Model

Carnivorous plants occur mainly in **bogs, fens, wet heathlands, seepage slopes, tepui summits, and nutrient-poor sandy or peaty soils**. These habitats combine high light, high moisture, and scarce N and P.

The cost–benefit model (Givnish et al., 1984) states that carnivory evolves when the photosynthetic benefit of prey-derived nutrients exceeds the cost of producing traps:

$$B_{net} = \Delta A_{N} - \left(C_{construction} + C_{maintenance} + \Delta A_{loss}\right)$$

where $\Delta A_N$ is the carbon gain from additional nutrients, $C_{construction}$ is the carbon invested in traps, $C_{maintenance}$ is the respiratory cost of secretion and trap operation, and $\Delta A_{loss}$ is the photosynthesis forgone because trap tissue is less photosynthetic than ordinary leaf blade. The model is conceptual, and the terms are measured in different units in different studies.

Consistent with it, carnivorous plants typically show low photosynthetic rates and low photosynthetic nitrogen-use efficiency relative to many non-carnivores, because of structural investment in traps. Shaded or nutrient-rich conditions reduce the benefit, and many species grow poorly there.

#### Trap Architectures

```mermaid
flowchart TD
    C["Carnivorous plant traps"] --> A["Active traps (movement-dependent)"]
    C --> P["Passive traps (no rapid movement)"]
    A --> S["Snap trap: Dionaea, Aldrovanda"]
    A --> B["Suction bladder: Utricularia"]
    A --> F["Active flypaper: Drosera tentacle bending, Pinguicula leaf curling"]
    P --> PF["Pitfall: Nepenthes, Sarracenia, Darlingtonia, Heliamphora, Cephalotus"]
    P --> SF["Passive flypaper: Drosophyllum, Byblis, Roridula"]
    P --> E["Eel or lobster-pot: Genlisea"]
```

| Trap type | Capture principle | Representative genera | Notes |
| --- | --- | --- | --- |
| Pitfall | Slippery surfaces send prey into a digestive fluid | *Nepenthes*, *Sarracenia*, *Darlingtonia*, *Heliamphora*, *Cephalotus* | Pitchers are modified leaves |
| Adhesive (flypaper) | Mucilage droplets or resin trap prey | *Drosera*, *Drosophyllum*, *Pinguicula*, *Byblis*, *Roridula* | Some move slowly, others are passive |
| Snap | Trigger hairs cause rapid closure of two lobes | *Dionaea*, *Aldrovanda* | Fastest plant movements among carnivores except suction |
| Suction (bladder) | Negative pressure draws prey into a bladder | *Utricularia* | Millisecond-scale capture |
| Eel/lobster-pot | One-way hairs guide prey inward | *Genlisea* | Subterranean traps, often capturing protozoa |

#### Prey Attraction and Capture

- **Attractants** include extrafloral nectar (pitchers), visual signals (color patterns, UV patterns, fluorescence), and volatile compounds. Prey spectra differ among species, from ants and flies to beetles and flying insects.
- **Pitcher surfaces**: the *Nepenthes* peristome is a wettable surface with fine radial ridges. When wetted by nectar, rain, or humidity, insect adhesive pads lose their grip ("aquaplaning"; Bohn & Federle, 2004). Many species also have a waxy inner zone with crystals that reduce adhesion.
- **Viscoelastic fluid**: the digestive fluid of some *Nepenthes* species retains prey better than water of equal volume (Gaume & Forterre, 2007).
- **Lid use**: in *Nepenthes gracilis*, raindrops striking the lid can fling insects into the pitcher (Bauer et al., 2012).
- **Flypaper traps** use mucilage, a hydrated, polysaccharide-rich gel, with stalked glands in *Drosera* and sessile plus stalked glands in *Pinguicula*.

#### Case Studies

**Venus flytrap (*Dionaea muscipula*)**

The snap-trap lobe carries trigger hairs (typically about three per lobe). The mechanism is a counting system:

```mermaid
flowchart TD
    T1["Prey touches a trigger hair"] --> M1["Mechanosensitive channels open, receptor potential"]
    M1 --> AP1["First action potential, Ca2+ rises in sensory cells"]
    AP1 --> W{"Second touch within about 20-30 s?"}
    W -->|"No"| R["Ca2+ decays, trap stays open"]
    W -->|"Yes"| AP2["Second action potential, threshold exceeded"]
    AP2 --> CL["Rapid closure by hydroelastic snap-through, about 0.1-0.3 s"]
    CL --> S["Prey struggles, further action potentials"]
    S --> JA["Jasmonate signaling, gland secretion, acidification, enzymes"]
    JA --> AB["Digestion and nutrient uptake over about 5-12 days"]
    AB --> RE["Trap reopens, indigestible exoskeleton remains"]
```

- Trigger-hair deflection produces **action potentials** that propagate across the lobe. Two within roughly 20–30 s close the trap. Mechanosensitive MscS-like channels (e.g., DmMSL10/FLYC1) are reported to participate in mechanosensing (Procko et al., 2021).
- Closure is a **snap-through buckling** of the bistable lobe curvature, driven by turgor changes and stored elastic energy (Forterre et al., 2005).
- The trap first closes loosely (small prey may escape, which acts as size selection). Continued stimulation seals it into a digestive chamber. Reported thresholds on the order of three to five action potentials trigger jasmonate signaling, sodium uptake (via DmHKT1), and enzyme secretion (Böhm et al., 2016). Thresholds come from controlled experiments and may vary.
- Digestive fluid contains cysteine proteases (e.g., dionain), chitinases, nucleases, phosphatases, and acidifying proton pumps. Ammonium uptake involves the transporter DmAMT1 (Scherzer et al., 2013). A trap generally supports only a limited number of closures before senescence.

**Sundews (*Drosera*)**

- Stalked glandular tentacles secrete mucilage droplets and digestive enzymes (proteases, chitinases, phosphatases, nucleases). Some species contain naphthoquinones such as plumbagin.
- Prey contact and chemical cues trigger tentacle bending and leaf curling within minutes to hours. The movement depends on differential growth and turgor changes. In some species, mechanical stimulation of tentacles or nitrogenous compounds such as ammonium and proteins also induce jasmonate-dependent responses.
- Darwin's *Insectivorous Plants* (1875) first documented these responses experimentally.

**Tropical pitcher plants (*Nepenthes*)**

- Pitchers form at tendril tips and consist of a lid, peristome, waxy zone, and glandular digestive zone. Fluid acidity ranges widely among species (often pH 2–5).
- **Nepenthesins** (aspartic proteases) are the best characterized pitcher enzymes. Chitinases and phosphatases are also present.
- Several species depart from classic carnivory. *N. ampullaria* captures leaf litter, and *N. lowii* and *N. rajah* attract tree shrews or other mammals that defecate into the pitcher. *N. hemsleyana* serves as a roost for bats, whose droppings supply nutrients.

**North American and South American pitcher plants (Sarraceniaceae)**

- *Sarracenia* pitchers collect rainwater. Some species secrete enzymes, whereas *S. purpurea* hosts an extensive **food web** (bacteria, protozoa, midge and mosquito larvae such as *Wyeomyia smithii*) that mineralizes prey.
- *Darlingtonia californica* (cobra lily) and *Heliamphora* (tepui sun pitchers) differ in how much digestion they perform themselves. The contribution of plant versus microbial enzymes varies by species and is still debated.

**Bladderworts (*Utricularia*) and corkscrew plants (*Genlisea*)**

- *Utricularia* traps are tiny bladders, often 0.2–5 mm. Quadrifid and bifid glands pump water out, maintaining negative internal pressure (on the order of −16 kPa; Vincent et al., 2011).
- Prey touching trigger hairs deforms the door, and the bladder fills in roughly a millisecond or less. The trap resets in tens of minutes.
- Many species are rootless and aquatic. Trap-associated microbial communities contribute to nutrient capture.
- *Genlisea* produces subterranean Y-shaped traps with inward-pointing hairs and takes in protozoa and other microorganisms.

**Roridula and other special cases**

- *Roridula* resin traps capture insects but the plant lacks its own digestive enzymes. Predatory bugs (*Pameridea*) feed on the prey, and the plant absorbs nutrients from the bugs' droppings. One study attributed a large share of leaf N (up to about 70%) to this route (Anderson & Midgley, 2003).
- *Triphyophyllum peltatum* produces carnivorous leaves only in a juvenile stage and season.
- *Philcoxia* uses subterranean sticky leaves to capture nematodes (Pereira et al., 2012).

#### Digestion Biochemistry and Regulation

| Enzyme class | Function | Origin |
| --- | --- | --- |
| Aspartic proteases (nepenthesins) | Break down proteins at acidic pH | Co-opted from defense or digestive proteases |
| Cysteine proteases | Protein digestion (e.g., dionain) | Co-opted |
| Chitinases (GH19 family) | Degrade chitin in arthropod cuticles | Pathogenesis-related proteins repurposed |
| Acid phosphatases and nucleases | Release phosphate from organophosphates and nucleic acids | Widespread plant enzymes |
| Peroxidases, glucanases, thaumatin-like proteins | Defense-related, found in fluids | Co-opted PR proteins |

- Many digestive enzymes belong to **pathogenesis-related (PR) protein** families that plants already use for defense. Carnivory thus re-deployed existing proteins, and convergent substitutions help them work in acidic, protease-rich fluids (Fukushima et al., 2017).
- **Jasmonate signaling** links prey detection to gland activation. The wound-response machinery used against herbivores was co-opted to regulate secretion.
- Acidification is driven by plasma membrane H⁺-ATPases in gland cells.

#### Nutrient Absorption and Transport

1. **Gland and epidermal uptake.** Gland cells and trap epidermal cells have cuticular discontinuities and specialized transporters. Ammonium transporters (AMT), amino acid and peptide transporters (including PTR family), and sodium/potassium transporters (e.g., HKT, KUP) are implicated.
2. **Symplastic transport.** Absorbed N, P, and other nutrients move through the symplast to vascular tissue.
3. **Phloem export.** Nutrients are exported to growing tissues (new leaves, flowers). Prey-derived nutrients can increase leaf N and photosynthetic capacity, and many species also resorb nutrients efficiently from senescing traps.
4. **Roots.** Roots are reduced in many carnivorous plants (and absent in *Utricularia*, *Aldrovanda*, some *Genlisea* parts). They mostly anchor and absorb water, and soil uptake of N and P is limited by the habitat.
5. **Respiration.** Secretion and uptake are energetically costly. Increased dark respiration after stimulation has been measured in several species.

#### Quantifying Prey-Derived Nutrition

**Stable isotope notation:**

$$\delta^{15}N = \left(\frac{R_{sample}}{R_{standard}} - 1\right)\times 1000\ \text{‰}$$

where $R = {}^{15}N/{}^{14}N$. Prey (animal tissue) is typically enriched in $^{15}N$ relative to soil N, so the carnivorous plant's $\delta^{15}N$ lies between soil and prey values. A two-source **mixing model** estimates the fraction from prey:

$$f_{prey} = \frac{\delta^{15}N_{carn} - \delta^{15}N_{ref}}{\delta^{15}N_{prey} - \delta^{15}N_{ref}}$$

where $\delta^{15}N_{ref}$ is a co-occurring non-carnivorous plant that represents soil N. Published estimates of prey-derived N range from a few percent to well over half of plant N, depending on species, prey availability, and habitat. Complementary approaches include feeding $^{15}N$-labeled prey (e.g., labeled fruit flies) and measuring label uptake.

#### Ecological Interactions

- **Mutualists.** Tree shrews, bats, and ants form mutualisms with some *Nepenthes*. The ant *Camponotus schmitzi* lives in *N. bicalcarata* and helps maintain pitcher fluid.
- **Inquilines.** Mosquito and midge larvae, mites, protozoa, and bacteria occupy pitcher fluids and often accelerate nutrient release.
- **Pollinator–prey conflict.** Many species separate flowers from traps spatially or temporally (flowers on tall scapes, flowering before traps mature).
- **Fire and disturbance.** Many carnivorous plants depend on periodic fire or other disturbance that suppresses competitors.

### Parasitic Plants

#### Diversity and Classification

Parasitic angiosperms number roughly 4,500–4,750 species in about 290 genera and 28 families, with about 12–13 independent origins (estimates vary). Major lineages include Santalales (~2,000+ species, including mistletoes and root hemiparasites), Orobanchaceae (~2,000 species, including *Striga*, *Orobanche*, and many hemiparasites), Convolvulaceae (*Cuscuta*), Lauraceae (*Cassytha*), and the endoparasitic Rafflesiaceae, Apodanthaceae, Mitrastemonaceae, Hydnoraceae, Balanophoraceae, and Cynomoriaceae.

```mermaid
flowchart TD
    PP["Parasitic angiosperms"] --> LOC["By host organ"]
    PP --> NUT["By photosynthesis"]
    PP --> DEP["By host dependence"]
    LOC --> ST["Stem parasites: Cuscuta, Cassytha, Loranthaceae mistletoes, Viscum, Arceuthobium"]
    LOC --> RT["Root parasites: Striga, Orobanche, Santalum, Castilleja"]
    LOC --> EN["Endoparasites: Rafflesia, Pilostyles"]
    NUT --> HEMI["Hemiparasites: photosynthetic, mainly xylem connection"]
    NUT --> HOLO["Holoparasites: little or no photosynthesis, xylem plus phloem"]
    DEP --> OB["Obligate: cannot complete life cycle without a host"]
    DEP --> FAC["Facultative: can grow alone, e.g., Phtheirospermum, Triphysaria"]
```

The hemiparasite–holoparasite distinction is a continuum. Some *Cuscuta* species retain limited chlorophyll and photosynthesis, and some hemiparasites obtain a large fraction of their carbon from the host.

#### The Haustorium: Structure, Development, and Signals

The haustorium is the defining organ of parasitic plants. It develops from root tissue in root parasites, from stems in *Cuscuta*, and as an endophytic system of cell strands in endoparasites. It performs three functions: attachment, penetration of host tissue, and establishment of a **vascular bridge**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" role="img" aria-labelledby="hpt hpd">
<title id="hpt">Hemiparasite and Holoparasite Haustorial Connections (svg_diagram)</title>
<desc id="hpd">Schematic comparing a hemiparasite that taps only host xylem with a holoparasite that taps both host xylem and phloem.</desc>
<rect x="0" y="0" width="900" height="440" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Hemiparasite and Holoparasite Haustorial Connections (svg_diagram)</text>
<rect x="20" y="44" width="420" height="340" rx="8" fill="#fafafa" stroke="#9e9e9e" />
<text x="230" y="68" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Hemiparasite</text>
<text x="230" y="86" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Example: Striga, mistletoes, Santalum</text>
<text x="313" y="102" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1b5e20">Photosynthetic leaves</text>
<ellipse cx="283" cy="152" rx="34" ry="12" fill="#43a047" stroke="#2e7d32" />
<ellipse cx="343" cy="152" rx="34" ry="12" fill="#43a047" stroke="#2e7d32" />
<ellipse cx="313" cy="132" rx="12" ry="22" fill="#43a047" stroke="#2e7d32" />
<rect x="306" y="152" width="14" height="144" fill="#66bb6a" stroke="#2e7d32" />
<rect x="200" y="262" width="120" height="34" fill="#a5d6a7" stroke="#2e7d32" />
<rect x="40" y="230" width="160" height="120" rx="6" fill="#efe4d3" stroke="#8d6e63" />
<rect x="60" y="268" width="60" height="22" fill="#bbdefb" stroke="#1565c0" />
<rect x="60" y="312" width="60" height="22" fill="#ffe0b2" stroke="#e65100" />
<text x="60" y="262" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0d47a1">Host xylem</text>
<text x="60" y="306" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#bf360c">Host phloem</text>
<text x="128" y="250" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#1b5e20">Haustorium</text>
<text x="128" y="326" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#777777">Phloem not tapped</text>
<polygon points="200,266 200,292 122,290 122,268" fill="#81c784" stroke="#2e7d32" />
<line x1="126" y1="279" x2="196" y2="279" stroke="#0d47a1" stroke-width="3" marker-end="url(#aB)" />
<text x="230" y="372" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Xylem-only connection: water, minerals, some carbon</text>
<g transform="translate(440,0)">
<rect x="20" y="44" width="420" height="340" rx="8" fill="#fafafa" stroke="#9e9e9e" />
<text x="230" y="68" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#4e342e">Holoparasite</text>
<text x="230" y="86" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Example: Orobanche, Cuscuta</text>
<text x="313" y="102" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#4e342e">Non-green shoot and flower</text>
<circle cx="313" cy="130" r="22" fill="#ef9a9a" stroke="#c62828" />
<rect x="306" y="152" width="14" height="110" fill="#bcaaa4" stroke="#6d4c41" />
<rect x="200" y="262" width="120" height="72" fill="#d7ccc8" stroke="#6d4c41" />
<rect x="40" y="230" width="160" height="120" rx="6" fill="#efe4d3" stroke="#8d6e63" />
<rect x="60" y="268" width="60" height="22" fill="#bbdefb" stroke="#1565c0" />
<rect x="60" y="312" width="60" height="22" fill="#ffe0b2" stroke="#e65100" />
<text x="60" y="262" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#0d47a1">Host xylem</text>
<text x="60" y="306" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#bf360c">Host phloem</text>
<text x="128" y="250" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#4e342e">Haustorium</text>
<polygon points="200,262 200,334 122,334 122,268" fill="#bcaaa4" stroke="#6d4c41" />
<line x1="126" y1="279" x2="196" y2="279" stroke="#0d47a1" stroke-width="3" marker-end="url(#aB)" />
<line x1="126" y1="323" x2="196" y2="323" stroke="#e65100" stroke-width="3" marker-end="url(#aO)" />
<text x="230" y="372" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Xylem and phloem connections: full heterotrophy</text>
</g>
<line x1="270" y1="410" x2="300" y2="410" stroke="#0d47a1" stroke-width="3" marker-end="url(#aB)" />
<text x="308" y="414" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Water and minerals (xylem)</text>
<line x1="520" y1="410" x2="550" y2="410" stroke="#e65100" stroke-width="3" marker-end="url(#aO)" />
<text x="558" y="414" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#333333">Sugars and amino acids (phloem)</text>
<text x="450" y="432" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="10" fill="#555555">Schematic only, not to scale</text>
</svg>

**Developmental sequence (root hemiparasite model)**

1. **Germination cue.** Seeds of many root parasites (*Striga*, *Orobanche*, *Phelipanche*) germinate only in response to **strigolactones**, carotenoid-derived hormones that hosts exude into soil under P limitation. They are the same signals that stimulate arbuscular mycorrhizal fungi.
2. **Radicle growth** toward the host root.
3. **Haustorium induction.** Contact with host-derived **haustorium-inducing factors** (HIFs), for example the quinone 2,6-dimethoxy-1,4-benzoquinone (DMBQ, first identified for *Striga asiatica*; Chang & Lynn, 1986), triggers haustorium formation. A receptor-like kinase (CARD1) reported to perceive quinones in *Arabidopsis* is under study for its role in parasite signaling.
4. **Attachment and penetration.** Haustorial hairs adhere, and intrusive cells penetrate the host cortex and endodermis, partly aided by cell-wall-degrading enzymes.
5. **Vascular bridge.** Cells differentiate into a **xylem bridge** that connects to host xylem. In holoparasites, phloem-like connections (e.g., sieve-element contact in *Cuscuta*) also form. Auxin and cytokinin signaling regulate xylem bridge formation in the facultative model *Phtheirospermum japonicum*.

*Cuscuta* differs in details. The stem coils around the host, and haustorium development is triggered by tactile stimulation and far-red light enrichment. Searching hyphae grow into the host vascular tissue. *Cuscuta pentagona* seedlings can orient toward volatile cues of preferred hosts (Runyon et al., 2006).

#### Water, Carbon, and Mineral Transport in Parasitic Plants

**Water.** Flow through the haustorium follows the water-potential gradient. A simple representation is:

$$J_v = K_h\left(\Psi_h - \Psi_p\right)$$

where $J_v$ is volume flow, $K_h$ is the hydraulic conductance of the haustorial connection, $\Psi_h$ is the host xylem water potential, and $\Psi_p$ is the parasite's. Flow into the parasite requires $\Psi_p < \Psi_h$ (more negative). Hemiparasites commonly achieve this by high transpiration rates (often with stomata that remain open) and by accumulating solutes. For example, *Striga hermonthica* is reported to accumulate mannitol. As a result, mistletoes can transpire more than their hosts, and heavy infestation can worsen host drought stress.

**Carbon.** Hemiparasites photosynthesize but may also import host carbon (amino acids, organic acids, and sugars in xylem sap). The share ranges from small to substantial depending on species and host. Holoparasites import carbon through phloem connections and act as strong **sinks**. Sink strength drives sucrose and amino acids toward the parasite.

**Minerals.** Host xylem sap supplies N, P, K, and micronutrients. Mistletoe N status is often higher on N-fixing hosts.

**Carbon isotope mixing.** Differences in $\delta^{13}C$ between host and parasite (for example, a C₃ parasite on a C₄ host) allow estimation of host-derived carbon with the same two-source mixing logic as the $\delta^{15}N$ model:

$$f_{host} = \frac{\delta^{13}C_{p} - \delta^{13}C_{auto}}{\delta^{13}C_{h} - \delta^{13}C_{auto}}$$

where $\delta^{13}C_{auto}$ approximates the parasite's value when fully autotrophic.

#### Representative Taxa

**Dodders (*Cuscuta*, Convolvulaceae)**

- Leafless, twining stem parasites with scale-like leaves and little or no root system after attachment. Most species are strongly heterotrophic.
- The **host–parasite interface** supports transfer of mRNAs, proteins, and small RNAs (Kim et al., 2014). *C. campestris* microRNAs can target host mRNAs (Shahid et al., 2018).
- A tomato receptor-like protein, CuRe1, recognizes a *Cuscuta* glycine-rich protein and triggers defense (Hegenauer et al., 2016).
- Genome and plastome reduction include loss of many photosynthesis- and root-related genes.

**Mistletoes (Loranthaceae, Santalaceae, and related families)**

- Aerial hemiparasites that evolved several times within Santalales. They attach to host branches by a haustorial "holdfast" (a haustorial disc), and the xylem connection supplies water and nutrients.
- Birds disperse the sticky seeds in many lineages. In dwarf mistletoes (*Arceuthobium*), fruits dehisce explosively and expel seeds at speeds on the order of 10–25 m/s.
- *Viscum album* has a very large nuclear genome (tens of gigabases) and has lost mitochondrial complex I genes, an unusual case of respiratory-chain loss in a plant (Skippington et al., 2015).
- Epiparasitic mistletoes parasitize other mistletoes.

**Witchweeds (*Striga*) and broomrapes (*Orobanche*, *Phelipanche*) (Orobanchaceae)**

- *Striga* species (e.g., *S. hermonthica*, *S. asiatica*) are root hemiparasites of cereals (sorghum, maize, millet, rice) in sub-Saharan Africa and Asia. *Orobanche* and *Phelipanche* are holoparasites of legumes, sunflower, tomato, and other crops.
- Seeds are tiny (about 0.2–0.3 mm), produced in huge numbers (tens of thousands per plant in some reports), and can remain viable in soil for many years.
- Horizontal gene transfer from host to parasite has been reported, for example a sorghum gene fragment in *S. hermonthica* (Yoshida et al., 2010).

**Rafflesia and other endoparasites**

- *Rafflesia* (Rafflesiaceae) lives almost entirely as a network of fungus-like cell strands inside *Tetrastigma* vines and emerges only to flower. *R. arnoldii* produces the largest single flower (about 1 m across, mass reported up to several kilograms).
- Studies of *Rafflesia* have found extremely reduced or undetectable plastid genomes and evidence for horizontal gene transfer from hosts. *Pilostyles* (Apodanthaceae) lives within legume stems.

**Santalales root hemiparasites**

- Sandalwood (*Santalum*), *Olax*, *Thesium*, and *Nuytsia floribunda* (Western Australian Christmas tree) attach to host roots. Nuytsia haustoria have been reported to sever buried cables.

#### Genomic Features: The "Parasitic Plant Syndrome"

As reliance on the host increases, convergent changes recur across lineages:

- Reduction or loss of photosynthesis genes and plastid genome shrinkage (*ndh* genes are among the first lost).
- Loss of roots, leaves, and stomatal function in extreme cases.
- Horizontal gene transfer, expansion of genes involved in haustorium development, and changes in secondary metabolism.

#### Host Defenses and Resistance

- **Pre-attachment resistance**: low production of germination stimulants. A sorghum *LGS1* variant produces strigolactones that are weaker germination stimulants and confers reduced *Striga* infection (Gobena et al., 2017).
- **Post-attachment resistance**: lignification and cell-wall reinforcement, hypersensitive-type necrosis, and failure of xylem connection. Cowpea resistance to *Striga gesnerioides* involves an NLR-type gene (*RSG3-301*).
- **Pattern recognition**: receptor-like proteins can recognize parasite-derived factors (e.g., CuRe1 and *Cuscuta*).

#### Agricultural Impact and Management

Root parasites (*Striga*, *Orobanche*, *Phelipanche*, *Alectra*) cause yield losses that affect large areas of cropland and the livelihoods of many smallholder farmers (losses are often estimated in the billions of US dollars annually). Stem parasites (*Cuscuta*) infest legumes, alfalfa, and vegetables. Dwarf mistletoes are significant forestry pests.

```mermaid
flowchart LR
    SB["Seed bank, conditioned by warm moist period"] --> GS["Host strigolactones trigger germination"]
    GS --> RD["Radicle grows toward host root"]
    RD --> HIF["Haustorium-inducing factors, for example DMBQ"]
    HIF --> HA["Haustorium forms and penetrates host cortex"]
    HA --> XB["Xylem bridge connects to host xylem"]
    XB --> UG["Underground growth, resource drain on host"]
    UG --> EM["Shoot emerges, flowers and sets seed"]
    EM --> SB
```

| Approach | Principle | Notes |
| --- | --- | --- |
| Resistant or tolerant varieties | Reduced germination stimulant, post-attachment resistance | Resistance can be race-specific |
| Trap crops and "suicidal germination" | Stimulate germination without a host (e.g., ethylene, synthetic strigolactones, or trap species) | Effects depend on field conditions |
| Push–pull intercropping | *Desmodium* intercropped with maize or sorghum reduces *Striga* | Effective in several East African systems |
| Herbicide-resistant crops | Herbicide-coated seed (e.g., imidazolinone-resistant maize) | Requires correct stewardship |
| Fertility and agronomy | Nitrogen/phosphorus management, crop rotation, hand-weeding before seed set | Often combined in integrated programs |
| Biological control | Pathogens (e.g., certain *Fusarium* strains) | Research stage in many regions |

#### Ecological Roles of Parasitic Plants

- **Keystone resources.** Mistletoes provide food, nesting sites, and nutrient-rich litter in many ecosystems (Watson, 2001).
- **Community regulation.** Hemiparasites can reduce dominant grass or legume growth and thereby increase plant diversity (e.g., in some meadows).
- **Economic uses.** Sandalwood oil (*Santalum*), some medicinal species (*Cistanche*), and traditional uses of mistletoe, though therapeutic claims vary in evidence quality.

### Comparative Synthesis

| Feature | Carnivorous plants | Parasitic plants |
| --- | --- | --- |
| Resource taken | Nutrients (N, P) from animal prey | Water, minerals, and often carbon from plants |
| Carbon source | Own photosynthesis | Own (hemi) or host (holo) |
| Key organ | Trap | Haustorium |
| Key signals | Action potentials, jasmonate, mechanical cues | Strigolactones, HIFs, host exudates, far-red and touch |
| Water/nutrient entry | Gland uptake across trap surface | Vascular bridge to host xylem and phloem |
| Evolutionary origin | Repeated co-option of defense and secretory genes | Repeated evolution of haustoria from roots or stems |
| Typical habitat | Wet, sunny, nutrient-poor | Varied, host-dependent |
| Host or prey impact | Kills prey | Weakens, but does not always kill, hosts |

### Worked Example: Isotope Mixing and Touch-Counting

The script implements the two-source mixing model for prey-derived N and host-derived C, and a leaky-integrator model of Venus flytrap touch counting.

**Example**

For the touch-counting model, each trigger-hair touch adds one unit to a signal $c$ (a stand-in for accumulated Ca²⁺) that decays exponentially with time constant $\tau$:

$$c(t) = \sum_i e^{-(t - t_i)/\tau}$$

The trap closes when $c \ge \theta$. For a second touch after interval $\Delta t$, with $1 < \theta \le 2$, closure requires:

$$\Delta t \le \tau \ln\!\left(\frac{1}{\theta - 1}\right)$$

The parameters $\tau$ and $\theta$ are chosen here to reproduce the roughly 20-s window and are illustrative [Inference]; the real mechanism involves Ca²⁺ dynamics and several action potential thresholds.

```python
import math

def mixing_fraction(delta_mix, delta_a, delta_b):
    """Fraction of end member A in a two-source linear mixing model."""
    return (delta_mix - delta_b) / (delta_a - delta_b)

# 1. Prey-derived nitrogen in a carnivorous plant (illustrative d15N values, per mil)
d15N_carnivore = -0.8
d15N_prey = 4.0
d15N_reference = -4.0   # co-occurring non-carnivorous plant as soil-N proxy
f_prey = mixing_fraction(d15N_carnivore, d15N_prey, d15N_reference)
print(f"Prey-derived N fraction: {100 * f_prey:.1f} %")

# 2. Host-derived carbon in a C3 root hemiparasite on a C4 host (illustrative d13C)
d13C_parasite = -25.6
d13C_host = -12.0
d13C_autotroph = -28.0  # proxy for the parasite's fully autotrophic value
f_host_c = mixing_fraction(d13C_parasite, d13C_host, d13C_autotroph)
print(f"Host-derived carbon fraction: {100 * f_host_c:.1f} %")

# 3. Leaky-integrator model of Venus flytrap touch counting
tau = 30.0        # decay time constant, s
threshold = 1.5   # closure threshold, arbitrary units
print(f"Closure window: {tau * math.log(1 / (threshold - 1)):.1f} s")
for dt in (10, 20, 25, 40):
    c = 1.0 + math.exp(-dt / tau)
    state = "closes" if c >= threshold else "stays open"
    print(f"Second touch after {dt:2d} s: c = {c:.3f} -> trap {state}")
```

**Output**



```
Prey-derived N fraction: 40.0 %
Host-derived carbon fraction: 15.0 %
Closure window: 20.8 s
Second touch after 10 s: c = 1.717 -> trap closes
Second touch after 20 s: c = 1.513 -> trap closes
Second touch after 25 s: c = 1.435 -> trap stays open
Second touch after 40 s: c = 1.263 -> trap stays open
```

All input values are illustrative. Real isotope end members must be measured for the specific site and species.

### Experimental Methods

**Carnivorous plants**

- **Digestive fluid analysis.** Collect fluid from unopened pitchers (often sterile) or secreted fluid from traps. Measure pH, protein content, and enzyme activity with protease substrates (e.g., azocasein, fluorogenic peptides), chitinase, and phosphatase assays.
- **Isotope tracing.** Feed $^{15}N$-labeled prey and measure incorporation into leaves and storage organs. Use natural-abundance $\delta^{15}N$ against non-carnivorous reference plants.
- **Electrophysiology and imaging.** Surface electrodes record action potentials. Genetically encoded calcium sensors have been used in *Dionaea* (Suda et al., 2020).
- **Gas exchange.** Measure net photosynthesis and respiration before and after prey capture or hormone application (e.g., jasmonate).
- **Gene expression.** RNA-seq of traps comparing stimulated and unstimulated tissue identifies prey-responsive genes.

**Parasitic plants**

- **Germination assays.** Precondition *Striga* seeds in moist conditions at about 28–30 °C for 1–2 weeks, then apply synthetic strigolactone analogs such as GR24 (commonly in the sub-micromolar to micromolar range).
- **In vitro haustorium induction.** Apply DMBQ or other HIFs to seedlings of facultative parasites (e.g., *Phtheirospermum*, *Triphysaria*) and score haustorium formation.
- **Rhizotron and co-culture systems** track host–parasite attachment over time.
- **Transport tracers.** Fluorescent dyes (e.g., carboxyfluorescein for phloem transfer) and radiolabeled or stable isotope tracers measure flow from host to parasite.
- **Histology and microscopy.** Serial sectioning and staining visualize the xylem bridge and cell-level contacts.
- **Resistance screening.** Pot and field screens for *Striga* emergence, plus rhizotron assays of attachment and necrosis.

Controls matter: non-fed or non-parasitizing plants, replication across host genotypes, and careful reporting of growth conditions, since outcomes depend on light, nutrition, and microbial context.

### Conservation

- Carnivorous plants are threatened by habitat loss (peatland drainage, agriculture, development), altered fire regimes, and collecting. *Dionaea muscipula* is endemic to a small coastal region of North and South Carolina. Several species are listed in CITES appendices.
- Many parasitic plants (e.g., rare *Rafflesia* species) are also threatened because they depend on specific hosts and habitats.
- Wild collection for the horticultural trade is a recognized pressure, so propagated plants are preferable.

### Common Pitfalls and Misconceptions

- **"Carnivorous plants don't photosynthesize."** They are photosynthetic. Prey mainly supplies N, P, and minerals rather than carbon.
- **"Carnivorous plants need to be fed."** In the wild they typically survive without prey but grow and reproduce better with it. Feeding inappropriate food (e.g., meat) can cause trap decay and microbial overgrowth.
- **"The flytrap closes at any touch."** It requires repeated stimulation within a time window, which prevents energy-wasting responses to raindrops or debris.
- **"All pitcher plants digest with their own enzymes."** Many rely partly or heavily on microbial communities or commensal animals.
- **"All parasitic plants kill their hosts."** Effects range from negligible to lethal depending on parasite load, host vigor, and environmental stress.
- **"Mistletoes and dodders are fungi or epiphytes."** They are flowering plants that form vascular connections to their hosts. Epiphytes do not.
- **"Holoparasites completely lack chlorophyll."** Some retain small amounts and limited photosynthetic activity.
- **"Parasitism and carnivory are the same strategy."** They differ in resource targets, organs, and signaling, although both reflect nutrient-limited ecologies.

**Conclusion**

Carnivorous and parasitic plants show two ways in which flowering plants have re-engineered leaves, roots, secretory systems, and vascular connections to acquire resources beyond the soil solution. Carnivory couples sensory systems (touch, electrical signaling, jasmonate) with convergent repurposing of defense enzymes and nutrient transporters to turn prey into N and P. Parasitism builds a hydraulic and metabolic bridge, the haustorium, into the host vasculature and exploits the water-potential gradient and sink strength to move water, minerals, and carbon. Both depend on habitat context and the balance between cost and benefit, and both have produced groups of ecological, evolutionary, and agricultural importance.

**Related Topics**

- Xylem transport and the cohesion–tension mechanism
- Phloem transport and source–sink relationships
- Mycorrhizal symbiosis and strigolactone signaling
- Plant mineral nutrition: nitrogen and phosphorus uptake
- Jasmonate signaling and plant defense against herbivores
- Plant electrical signaling and action potentials
- Mycoheterotrophy and orchid seed germination
- Horizontal gene transfer in plants
- Plastid genome reduction and loss of photosynthesis
- Integrated management of parasitic weeds
- Peatland and wetland ecology and carnivorous plant conservation
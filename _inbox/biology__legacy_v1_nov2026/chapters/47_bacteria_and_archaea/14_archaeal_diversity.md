## Archaeal Diversity


### Overview

**Archaea** form one of the three domains of life. Their diversity spans cultured extremophiles (hyperthermophiles, extreme halophiles, methanogens) and a vast, largely uncultured majority known only from environmental DNA. Over the past two decades, metagenomics and single-cell genomics have expanded the archaeal tree from two cultured phyla (Euryarchaeota and Crenarchaeota) to more than a dozen major lineages, and genome-based taxonomies recognize still more.

Archaeal diversity is studied at several levels: phylogenetic (which lineages exist), metabolic (what energy and carbon strategies they use), ecological (where they live and what they do), and evolutionary (how they relate to bacteria and eukaryotes).

**Key Points**

- Archaeal classification is in active flux. Four major "superphyla" are widely used in the literature: **Euryarchaeota**, **TACK** (Thaumarchaeota, Aigarchaeota, Crenarchaeota, Korarchaeota), **DPANN**, and **Asgard**.
- Names differ between systems. The **ICNP/LPSN** system uses *-ota* phylum names (for example Methanobacteriota, Halobacteriota, Thermoplasmatota, Thermoproteota, Nanobdellota), while the **GTDB** uses its own phylum set (for example Thermoproteota, Halobacteriota, Methanobacteriota, Thermoplasmatota, Asgardarchaeota, Nanoarchaeota). Always state which system and version is used.
- Cultured diversity is a small fraction of total diversity. Many lineages are known only from metagenome-assembled genomes (MAGs).
- Archaea are not only extremophiles: **Nitrososphaeria** (ammonia oxidizers) are among the most abundant organisms in oceans and soils, and methanogens thrive in moderate anoxic habitats such as wetlands, guts, and landfills.
- **Asgard archaea** are the closest known archaeal relatives of eukaryotes in most phylogenomic analyses, which supports a two-domain tree of life in which eukaryotes emerge from within Archaea. The precise placement is still debated.
- Behavior, gene content, and classification vary by strain and database version.

---

### How Archaeal Diversity Is Measured

| Approach | What it reveals | Caveats |
| --- | --- | --- |
| **16S rRNA gene surveys** | Community composition and novel lineages | Standard "universal" primers can miss archaea or divergent lineages (notably DPANN); intron-containing 16S genes in some archaea complicate amplification |
| **Metagenomics and MAGs** | Genomes of uncultured lineages, metabolic potential | MAG quality varies; contamination and incompleteness must be assessed (CheckM-type metrics) |
| **Single-cell genomics** | Genomes from individual cells, rare lineages | Amplification bias, low coverage |
| **Concatenated marker-protein phylogenies** | Deep relationships (GTDB uses 53 archaeal marker genes) | Sensitive to model choice and long-branch attraction |
| **Lipid biomarkers** | Presence and physiology of archaea (for example GDGTs, archaeol) | Not strictly diagnostic of single groups |
| **Cultivation and enrichment** | Physiology, cell biology, genetics | Many lineages resist cultivation; slow growth |
| **Cryo-electron tomography and imaging** | Cell structure, symbioses | Requires cultures or enrichments |

Species-level delineation commonly uses **average nucleotide identity (ANI)**, with about 95% ANI often used as a species boundary, though this threshold is a convention and is not equally suited to all lineages.

---

### Overview of the Archaeal Tree

```mermaid
flowchart TD
    A["Domain Archaea"] --> B["Euryarchaeota (Euryarchaeota superphylum)"]
    A --> C["TACK"]
    A --> D["DPANN"]
    A --> E["Asgard"]
    B --> B1["Methanogens: Methanobacteriota, Methanosarcinales, Methanomicrobiales"]
    B --> B2["Haloarchaea: Halobacteriota"]
    B --> B3["Thermococci, Archaeoglobi"]
    B --> B4["Thermoplasmatota: Thermoplasma, Marine Group II/III"]
    C --> C1["Thermoproteota: Sulfolobales, Thermoproteales, Desulfurococcales"]
    C --> C2["Nitrososphaeria: ammonia-oxidizing archaea"]
    C --> C3["Korarchaeota, Bathyarchaeia, Aigarchaeota"]
    D --> D1["Nanoarchaeota, Nanohaloarchaeota, Micrarchaeota, Woesearchaeota, Pacearchaeota and others"]
    E --> E1["Lokiarchaeia, Thorarchaeia, Odinarchaeia, Heimdallarchaeia, Helarchaeales and others"]
```

The groupings above are a simplified synthesis. Relationships among DPANN lineages and between DPANN and other archaea are contested, and some analyses place DPANN as an artifact of long-branch attraction. [Inference: the monophyly of DPANN remains unresolved.]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" role="img">
<title>Archaeal Superphyla Overview (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Archaeal Superphyla Overview (svg_diagram)</text>
<rect x="300" y="46" width="180" height="36" rx="8" fill="#ebf4ff" stroke="#2b6cb0" stroke-width="2" />
<text x="390" y="69" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#2a4365">Domain Archaea</text>
<g stroke="#555" stroke-width="2" fill="none">
<line x1="390" y1="82" x2="390" y2="106" />
<line x1="105" y1="106" x2="675" y2="106" />
<line x1="105" y1="106" x2="105" y2="130" />
<line x1="295" y1="106" x2="295" y2="130" />
<line x1="485" y1="106" x2="485" y2="130" />
<line x1="675" y1="106" x2="675" y2="130" />
</g>
<g font-family="sans-serif" font-size="12" text-anchor="middle" fill="#222">
<rect x="20" y="130" width="170" height="150" rx="8" fill="#fef5e7" stroke="#c05621" />
<text x="105" y="152" font-weight="bold">Euryarchaeota</text>
<text x="105" y="174" font-size="11">Methanogens</text>
<text x="105" y="192" font-size="11">Haloarchaea</text>
<text x="105" y="210" font-size="11">Thermococci</text>
<text x="105" y="228" font-size="11">Thermoplasmatota</text>
<text x="105" y="246" font-size="11">Archaeoglobi</text>
<rect x="210" y="130" width="170" height="150" rx="8" fill="#f0fff4" stroke="#2f855a" />
<text x="295" y="152" font-weight="bold">TACK</text>
<text x="295" y="174" font-size="11">Thermoproteota</text>
<text x="295" y="192" font-size="11">Nitrososphaeria (AOA)</text>
<text x="295" y="210" font-size="11">Bathyarchaeia</text>
<text x="295" y="228" font-size="11">Korarchaeota</text>
<text x="295" y="246" font-size="11">Aigarchaeota</text>
<rect x="400" y="130" width="170" height="150" rx="8" fill="#faf5ff" stroke="#6b46c1" />
<text x="485" y="152" font-weight="bold">DPANN</text>
<text x="485" y="174" font-size="11">Nanoarchaeota</text>
<text x="485" y="192" font-size="11">Micrarchaeota</text>
<text x="485" y="210" font-size="11">Woesearchaeota</text>
<text x="485" y="228" font-size="11">Nanohaloarchaeota</text>
<text x="485" y="246" font-size="11">small cells, symbionts</text>
<rect x="590" y="130" width="170" height="150" rx="8" fill="#fff5f5" stroke="#c53030" />
<text x="675" y="152" font-weight="bold">Asgard</text>
<text x="675" y="174" font-size="11">Lokiarchaeia</text>
<text x="675" y="192" font-size="11">Thorarchaeia</text>
<text x="675" y="210" font-size="11">Heimdallarchaeia</text>
<text x="675" y="228" font-size="11">Odinarchaeia</text>
<text x="675" y="246" font-size="11">eukaryote-like proteins</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#444">
<text x="20" y="316">Schematic grouping of widely used superphylum names; relationships among groups are provisional.</text>
<text x="20" y="334">Euryarchaeota and TACK include most cultured archaea; DPANN and Asgard are known mainly from MAGs and enrichments.</text>
<text x="20" y="352">Names follow common literature usage; ICNP and GTDB rename several groups.</text>
</g>
</svg>

---

### Euryarchaeota (and Related Phyla)

Euryarchaeota is the most physiologically diverse archaeal grouping among cultured organisms. In some modern systems it is split into several phyla (for example Methanobacteriota, Halobacteriota, Thermoplasmatota).

#### Methanogens

**Methanogenesis** is the production of methane as a terminal step of anaerobic energy metabolism and is restricted to archaea. It requires unique cofactors (methanofuran, tetrahydromethanopterin, coenzyme M, coenzyme F₄₂₀, coenzyme B) and the nickel enzyme **methyl-coenzyme M reductase (MCR)**.

| Pathway | Substrate | Net reaction (typical) | Example genera |
| --- | --- | --- | --- |
| **Hydrogenotrophic** | CO₂ + H₂ (or formate) | $\text{CO}_2 + 4\,\text{H}_2 \rightarrow \text{CH}_4 + 2\,\text{H}_2\text{O}$ | *Methanobacterium*, *Methanococcus*, *Methanopyrus*, *Methanobrevibacter* |
| **Acetoclastic** | Acetate | $\text{CH}_3\text{COOH} \rightarrow \text{CH}_4 + \text{CO}_2$ | *Methanosarcina*, *Methanothrix* (*Methanosaeta*) |
| **Methylotrophic** | Methanol, methylamines | $4\,\text{CH}_3\text{OH} \rightarrow 3\,\text{CH}_4 + \text{CO}_2 + 2\,\text{H}_2\text{O}$ | *Methanosarcina*, *Methanomassiliicoccus* |

- **Habitats**: wetlands, rice paddies, freshwater and marine sediments, landfills, anaerobic digesters, hot springs and hydrothermal vents, and the digestive tracts of ruminants, termites, and humans (*Methanobrevibacter smithii* is a dominant human gut methanogen).
- **Environmental importance**: Biogenic methane is a major greenhouse gas contributor, so methanogens link microbial ecology to climate. Methane emissions from ruminants and wetlands are active research and mitigation targets.
- **Divergent methanogenic lineages**: Methane metabolism genes (MCR variants) have been found in several additional archaeal phyla (for example Bathyarchaeia, Verstraetearchaeota, Korarchaeota, Hadarchaeota), indicating that methanogenesis and alkane metabolism are more widespread than once thought.
- **Methanopyrus kandleri** grows near 110 °C, while other methanogens occur from psychrophilic to hyperthermophilic.
- **Anaerobic methanotrophic archaea (ANME-1, -2, -3)**: Related to methanogens, they oxidize methane using reverse methanogenesis, often in syntrophy with sulfate-reducing bacteria or, for some lineages, with nitrate or metal oxides as electron acceptors (for example *Candidatus* Methanoperedens). They consume a large share of methane produced in marine sediments.

#### Haloarchaea (Halobacteria, class within Halobacteriota)

- Extreme halophiles that grow optimally at about 3–5 M NaCl and are found in salt lakes, salterns, and salted foods.
- **Salt-in strategy**: Cells accumulate molar concentrations of K⁺ and Cl⁻ in the cytoplasm, with proteins highly enriched in acidic residues (aspartate and glutamate) that stay soluble and active at high salt.
- **Phototrophy without chlorophyll**: **Bacteriorhodopsin** (light-driven proton pump) and **halorhodopsin** (light-driven chloride pump) use retinal as the chromophore. The proton gradient made by bacteriorhodopsin drives ATP synthesis. **Sensory rhodopsins** mediate phototaxis.
- Purple-red coloration comes from **bacterioruberin** carotenoids, which make salterns appear pink to red.
- Representative genera: *Halobacterium*, *Haloferax*, *Haloarcula*, *Halorubrum*, *Haloquadratum* (flat, square cells).
- *Haloferax volcanii* and *Halobacterium salinarum* are genetic model systems.
- Haloarchaea can form **gas vesicles** for buoyancy and show frequent genetic exchange.

#### Thermococci, Archaeoglobi, and Related Hyperthermophiles

- ***Pyrococcus furiosus*** (optimum near 100 °C) and ***Thermococcus*** ferment peptides and sugars, often reducing sulfur to H₂S; *P. furiosus* DNA polymerase (Pfu) is widely used in PCR for its proofreading activity.
- ***Archaeoglobus fulgidus***: sulfate-reducing archaeon found in hydrothermal systems and oil reservoirs.
- ***Methanocaldococcus jannaschii***: first archaeon with a completely sequenced genome (1996); it grows near 85 °C.

#### Thermoplasmatota

- ***Thermoplasma acidophilum*** and *T. volcanium*: thermoacidophiles that lack a cell wall and rely on a tetraether lipid membrane.
- **Marine Group II (MGII)** and **Marine Group III (MGIII)** archaea (Poseidoniales, MGIII) are abundant in marine plankton and many contain proteorhodopsin; they are known mostly from environmental genomes, with few cultured representatives.
- ***Picrophilus***: among the most acid-tolerant organisms known, growing near pH 0.
- **Methanomassiliicoccales**: methylotrophic methanogens found in animal guts and the environment.

---

### TACK Archaea

The name TACK comes from Thaumarchaeota, Aigarchaeota, Crenarchaeota, and Korarchaeota. In several current taxonomies these are classes or orders within the phylum **Thermoproteota**, plus separate phyla such as Bathyarchaeota (sometimes Bathyarchaeia) and Korarchaeota.

#### Crenarchaeota / Thermoproteota (cultured thermophiles)

- **Sulfolobales** (*Sulfolobus*, *Saccharolobus*, *Acidianus*, *Metallosphaera*): aerobic or facultatively anaerobic thermoacidophiles (optimum about 75–80 °C, pH 2–3) found in sulfur-rich hot springs. They oxidize sulfur or reduced iron and sulfur compounds and are genetically tractable models.
- **Thermoproteales** and **Desulfurococcales** (*Pyrolobus*, *Pyrodictium*, *Ignicoccus*): strict anaerobic hyperthermophiles. *Pyrolobus fumarii* grows up to about 113 °C. *Strain 121* (a *Geogemma* relative) was reported to grow at 121 °C, which is near the reported upper limit of life.
- Distinctive cell biology: **Cdv/ESCRT-III** cell division in *Sulfolobus*, eukaryote-like cell cycle phases, and multiple replication origins.

#### Thaumarchaeota / Nitrososphaeria (ammonia-oxidizing archaea, AOA)

- Chemolithoautotrophs that obtain energy by oxidizing ammonia to nitrite:

$$\text{NH}_3 + 1.5\,\text{O}_2 \rightarrow \text{NO}_2^- + \text{H}^+ + \text{H}_2\text{O}$$

- Use the **3-hydroxypropionate/4-hydroxybutyrate (HP/HB) cycle** for carbon fixation, a pathway notably efficient at low energy availability.
- Ammonia monooxygenase (AMO) is related to, but distinct from, the bacterial enzyme; AOA often have a very high affinity for ammonia, which helps explain their success in oligotrophic oceans and acidic soils.
- Typical genera: *Nitrosopumilus maritimus* (marine isolate), *Nitrososphaera*, *Nitrosotalea* (acidophilic).
- Habitats: open ocean (a large share of mesopelagic picoplankton), soils, sediments, hot springs, and sponge symbionts.
- Their **crenarchaeol** (a GDGT with a cyclohexane ring) is used in the **TEX₈₆** paleotemperature proxy; interpretation depends on calibration and context.
- Both AOA and ammonia-oxidizing bacteria contribute to nitrification, and relative contributions depend on environment (for example, AOA often dominate in low-ammonia or acidic conditions). Comammox *Nitrospira* (bacteria) add further complexity.

#### Bathyarchaeia, Korarchaeota, and Others

- **Bathyarchaeia** (formerly Miscellaneous Crenarchaeotal Group): highly abundant in marine and freshwater sediments, with genomes suggesting degradation of detrital proteins, carbohydrates, and aromatic compounds, and in some cases methane metabolism. They are a major component of the deep biosphere.
- **Korarchaeota**: deep-branching thermophiles from hot springs, first detected by 16S sequences and later represented by a few enrichments and genomes (*Candidatus* Korarchaeum cryptofilum).
- **Aigarchaeota** (Caldarchaeales): thermophiles with genomic features intermediate between Thaumarchaeota and Crenarchaeota.

---

### DPANN Archaea

DPANN stands for Diapherotrites, Parvarchaeota, Aenigmarchaeota, Nanoarchaeota, Nanohaloarchaeota, and later-added groups (Micrarchaeota, Woesearchaeota, Pacearchaeota, Huberarchaea, Altiarchaeota in some analyses).

- Cells are very small (some about 200–500 nm), with **small genomes (~0.5–1.5 Mb)** and limited biosynthetic capabilities (often lacking pathways for amino acids, nucleotides, and lipids).
- Many are **obligate symbionts or ectoparasites**. The best-known example is ***Nanoarchaeum equitans***, which grows attached to the crenarchaeon *Ignicoccus hospitalis* and depends on it for lipids, amino acids, and other metabolites; its genome (about 0.49 Mb) was among the smallest known at the time of sequencing.
- Other characterized associations include Micrarchaeota with *Thermoplasmatota* hosts in acidic environments and Nanohaloarchaeota in hypersaline systems with haloarchaea.
- DPANN lineages occur in diverse anoxic environments (sediments, groundwater, hot springs, hypersaline lakes), often as minor members of microbial communities.
- Some DPANN lineages may not be strictly symbiotic, since a few carry broader metabolic repertoires, and their evolutionary position is debated (ancient diverging lineage versus derived, fast-evolving symbionts). [Inference: a final placement will depend on improved taxon sampling and phylogenetic models.]

---

### Asgard Archaea

- First recognized through the discovery of **Lokiarchaeota** at the Loki's Castle hydrothermal field (2015), and later expanded with Thorarchaeota, Odinarchaeota, Heimdallarchaeota, Helarchaeota, and other lineages named after Norse deities. In some taxonomies these are classes or orders within the phylum Asgardarchaeota (or Promethearchaeota in newer proposals).
- **Eukaryotic signature proteins (ESPs)**: Asgard genomes encode homologs of eukaryotic proteins, including actin and actin-regulating proteins (profilin, gelsolin), ubiquitin-like modifiers and components of the ubiquitin system, ESCRT proteins, small GTPases (Ras, Rab, Arf-like), and SNARE-like or vesicle-trafficking components.
- **Phylogenomics**: Many analyses recover eukaryotes branching within or as the sister group to Asgard archaea, with **Heimdallarchaeia** (or a related lineage) often closest, which supports a **two-domain** view of life. Alternative topologies exist, so this relationship is probable but not fully settled.
- **Cultivation and cell biology**: The first cultured Asgard, ***Candidatus* Prometheoarchaeum syntrophicum** (a Lokiarchaeon from deep-sea sediment, isolated after more than a decade of enrichment), is slow-growing (doubling in about 14–25 days), anaerobic, and grows in syntrophy with a hydrogen-consuming partner (a sulfate-reducing bacterium and a methanogen). Cells are small cocci with long, branching membrane protrusions, and it was proposed to engulf or entangle partners.
- **Eukaryogenesis models**: Hypotheses such as the "**entangle–engulf–endogenize (E³)**" model and syntrophy-based scenarios link Asgard archaea to the origin of eukaryotes through interactions with an alphaproteobacterial partner that became the mitochondrion. [Speculation: details of the timing and mechanism of eukaryogenesis remain hypothetical.]
- **Metabolic diversity**: Inferred metabolisms include anaerobic heterotrophy, hydrogen-dependent growth, and, in some lineages, possible aerobic respiration (Heimdallarchaeia), with debate over how widespread these are.
- **Cytoskeleton**: Structural studies of Asgard actin and profilin show eukaryote-like regulation, and Asgard cell biology is an active research area.

---

### Other Notable Lineages and Ecological Groups

| Group | Features | Notes |
| --- | --- | --- |
| **Altiarchaeota (SM1 Euryarchaeon)** | Form biofilms ("string of pearls") in cold sulfidic springs; cells carry hami (hook-like surface appendages) | Autotrophic, anaerobic; position debated (sometimes in DPANN) |
| **Lokiarchaeia / Hodarchaeales** | Closest relatives of eukaryotes in many analyses | Subgroups of Asgard |
| **Marine Group I (MGI)** | Alias for marine Thaumarchaeota/Nitrososphaeria | Abundant in deep oceans |
| **Halobacteriota anaerobic methane oxidizers** | ANME lineages | Methane sinks in sediments |
| **Hadarchaeota** | Deep-biosphere and hot-spring lineages | Include potential carbon monoxide and alkane metabolism |
| **Methanofastidiosa, Methanomethylicia (Verstraetearchaeota), Methanonatronarchaeia** | Divergent methane-metabolizing groups from diverse habitats | Detected mainly through metagenomics |
| **Cenarchaeum symbiosum** | Thaumarchaeon living with the sponge *Axinella mexicana* | Early example of symbiotic archaea |

---

### Habitats and Ecological Roles

| Habitat | Representative archaea | Roles |
| --- | --- | --- |
| **Hydrothermal vents and hot springs** | *Pyrococcus*, *Pyrolobus*, *Sulfolobus*, *Ignicoccus*, Korarchaeota | Sulfur and iron cycling; primary production by chemolithoautotrophs |
| **Hypersaline lakes and salterns** | Haloarchaea, Nanohaloarchaeota | Light-driven proton pumping (rhodopsin) and heterotrophic degradation |
| **Open ocean water column** | Nitrososphaeria (MGI), MGII/MGIII | Nitrification and carbon fixation in the dark ocean |
| **Marine and freshwater sediments** | Bathyarchaeia, Lokiarchaeia, ANME, methanogens | Organic matter degradation, methane production and consumption |
| **Soils** | Nitrososphaeria, methanogens (in waterlogged soils) | Nitrification, greenhouse gas fluxes |
| **Wetlands, rice paddies, landfills** | Methanogens | Methane emission |
| **Animal and human guts** | *Methanobrevibacter smithii*, *Methanosphaera*, Methanomassiliicoccales | Hydrogen consumption that supports fermentation by bacteria |
| **Deep subsurface** | Diverse methanogens, Bathyarchaeia, Asgard, others | Low-energy, slow-growing communities in oil reservoirs and aquifers |
| **Acid mine drainage** | Thermoplasmatales (*Ferroplasma*), Micrarchaeota | Iron oxidation and acid generation |
| **Eukaryotic hosts** | Sponge-associated Thaumarchaeota, protist-associated methanogens | Nitrogen cycling, methane production in symbioses |

Archaea tend to be relatively more prominent in energy-limited and extreme settings, where bacterial competitors are less successful, although in most ecosystems bacteria outnumber archaea.

---

### Diversity of Metabolic Strategies

| Strategy | Representative archaea |
| --- | --- |
| **Methanogenesis** | Methanobacteriota, Methanosarcinales, Methanomassiliicoccales |
| **Anaerobic methane oxidation** | ANME-1, ANME-2, ANME-3, *Ca.* Methanoperedens |
| **Ammonia oxidation** | Nitrososphaeria |
| **Sulfur oxidation and reduction** | Sulfolobales (oxidation); *Archaeoglobus*, *Pyrobaculum*, *Thermococcus* (reduction) |
| **Iron oxidation and reduction** | *Ferroplasma*, *Acidianus*, *Geoglobus* |
| **Phototrophy (rhodopsin-based)** | Haloarchaea, Thermoplasmatota (proteorhodopsin in MGII) |
| **Fermentation and peptide degradation** | *Pyrococcus*, *Thermococcus*, Bathyarchaeia |
| **Carbon fixation pathways** | HP/HB cycle (Nitrososphaeria), dicarboxylate/4-hydroxybutyrate cycle (Thermoproteales, Desulfurococcales), reductive acetyl-CoA pathway (methanogens), Calvin-like and reverse TCA variants in a few lineages |
| **Syntrophy** | Many Asgard lineages, methanogens, ANME consortia |

The Wood–Ljungdahl (reductive acetyl-CoA) pathway is widespread among methanogens and other anaerobic archaea and is considered an ancient carbon fixation route. [Inference: its distribution supports an anaerobic, hydrogen-dependent ancestry for many archaeal lineages.]

---

### Extremes of Growth Conditions

| Parameter | Record-type examples (reported values vary by study) | Representative archaea |
| --- | --- | --- |
| **High temperature** | About 110–122 °C | *Methanopyrus kandleri* (about 122 °C under pressure), *Pyrolobus fumarii* (113 °C), *Geogemma barossii* strain 121 |
| **Low pH** | pH 0 or lower | *Picrophilus oshimae*, *Ferroplasma* |
| **High pH** | pH 9–11 | *Natronomonas*, *Natrialba* |
| **High salinity** | Saturated NaCl (about 5.5 M) | *Halobacterium*, *Haloquadratum* |
| **Low temperature** | Near or below 0 °C | *Methanogenium frigidum*, psychrophilic haloarchaea and others |
| **High pressure** | Hydrostatic pressures in deep trenches and vents | *Thermococcus barophilus*, piezophilic isolates |

Reported temperature and pH limits depend on culture conditions and are subject to revision.

---

### Archaeal Diversity Compared with Bacterial Diversity

| Aspect | Archaea | Bacteria |
| --- | --- | --- |
| Number of recognized phyla (approximate, system-dependent) | Dozens in GTDB-type taxonomies | Well over a hundred |
| Cultured fraction | Very small; most phyla have few or no cultured isolates | Also small, but larger absolute number of isolates |
| Cell size | Many small cells; DPANN are among the smallest | Wide range; some very large |
| Pathogens | No established human pathogens | Many |
| Dominant habitats | Extremes plus energy-limited moderate niches (ocean, soil) | Nearly all habitats |
| Genome size | About 0.5 to 5.8 Mb in most known genomes | About 0.1 to over 14 Mb |
| Evolutionary significance | Ancestry of eukaryotic information-processing machinery; Asgard sister to eukaryotes in many analyses | Source of mitochondria and plastids |

---

### Genomic and Phylogenetic Methods

```mermaid
flowchart TD
    A["Environmental sample (sediment, water, spring)"] --> B["DNA extraction"]
    B --> C["Shotgun sequencing"]
    C --> D["Assembly and binning into MAGs"]
    D --> E["Quality control: completeness and contamination"]
    E --> F["Marker gene identification (for example 53 archaeal markers)"]
    F --> G["Alignment and tree inference"]
    G --> H["Taxonomic assignment (GTDB-Tk, LPSN comparison)"]
    H --> I["Functional annotation: metabolism, ESPs, symbiosis"]
```

---

**Example**

The script below computes common diversity indices for a hypothetical archaeal community from a sediment sample (counts are invented for illustration). It uses the Shannon index $H'$, Simpson's index $D$, Pielou's evenness $J$, and the Chao1 richness estimator:

$$H' = -\sum_{i=1}^{S} p_i \ln p_i, \qquad D = 1 - \sum_{i=1}^{S} p_i^2, \qquad J = \frac{H'}{\ln S}$$



$$\text{Chao1} = S_{obs} + \frac{F_1^2}{2F_2}$$

where $p_i$ is the relative abundance of lineage $i$, $S$ is the number of lineages, and $F_1$ and $F_2$ are the numbers of singletons and doubletons.

```python
import math

# Hypothetical archaeal read counts per lineage in a marine sediment sample
counts = {
    "Bathyarchaeia": 420,
    "Lokiarchaeia": 180,
    "Nitrososphaeria": 150,
    "ANME-2": 90,
    "Methanosarcinales": 60,
    "Thermoplasmatota (MGII)": 45,
    "Woesearchaeota (DPANN)": 30,
    "Heimdallarchaeia": 12,
    "Korarchaeota": 5,
    "Nanohaloarchaeota": 2,
    "Hadarchaeota": 1,
    "Methanonatronarchaeia": 1,
}

N = sum(counts.values())
S = len(counts)
p = [n / N for n in counts.values()]

H = -sum(x * math.log(x) for x in p)
simpson = 1 - sum(x * x for x in p)
J = H / math.log(S)

F1 = sum(1 for n in counts.values() if n == 1)
F2 = sum(1 for n in counts.values() if n == 2)
chao1 = S + (F1 * F1) / (2 * F2) if F2 > 0 else S + F1 * (F1 - 1) / 2

print(f"Total reads: {N}, lineages observed: {S}")
print(f"Shannon H' = {H:.3f}")
print(f"Simpson (1 - D) = {simpson:.3f}")
print(f"Pielou J = {J:.3f}")
print(f"Chao1 = {chao1:.2f}  (F1={F1}, F2={F2})")

print(f"\n{'Lineage':<28}{'Reads':>7}{'Rel. abund. (%)':>18}")
for name, n in sorted(counts.items(), key=lambda kv: kv[1], reverse=True):
    print(f"{name:<28}{n:>7}{100 * n / N:>18.2f}")
```

**Output**



```
Total reads: 996, lineages observed: 12
Shannon H' = 1.711
Simpson (1 - D) = 0.743
Pielou J = 0.689
Chao1 = 12.25  (F1=2, F2=1)

Lineage                      Reads  Rel. abund. (%)
Bathyarchaeia                  420             42.17
Lokiarchaeia                   180             18.07
Nitrososphaeria                150             15.06
ANME-2                          90              9.04
Methanosarcinales               60              6.02
Thermoplasmatota (MGII)         45              4.52
Woesearchaeota (DPANN)          30              3.01
Heimdallarchaeia                12              1.20
Korarchaeota                     5              0.50
Nanohaloarchaeota                2              0.20
Hadarchaeota                     1              0.10
Methanonatronarchaeia            1              0.10
```

**Interpretation**: One lineage (Bathyarchaeia) holds about 42% of reads, so the community is moderately uneven (Pielou $J \approx 0.69$). Chao1 is close to the observed richness, so few additional lineages are predicted at this sampling depth at this taxonomic resolution. Real surveys work at ASV or species level, must account for primer bias and 16S copy number, and should treat these indices as sample-dependent. All numbers here are invented.

---

### Common Pitfalls

- **Equating archaea with extremophiles**: Many dominant archaea (Nitrososphaeria, Marine Group II) live in temperate environments.
- **Mixing taxonomic systems**: ICNP/LPSN and GTDB use different phylum names and ranks, and names such as Euryarchaeota, Crenarchaeota, and Thaumarchaeota are now often classes or lineages within other phyla.
- **Treating DPANN or Asgard as established, uncontested clades**: Both are inferred from phylogenomics, and their monophyly and root positions are debated.
- **Assuming metagenomic presence implies activity or function**: Gene content shows potential, not confirmed physiology; cultivation or expression data are needed.
- **Missing archaea with standard primers**: Bacterial-focused 16S primers can underrepresent archaea, particularly divergent DPANN, so use archaea-aware primers or shotgun metagenomics.
- **Overstating the eukaryote–Asgard relationship**: Support is strong in many analyses, but placement within Asgard and alternative hypotheses remain active topics.
- **Using record growth temperatures as absolute**: Reported maxima depend on pressure, culture conditions, and reproducibility.
- **Assuming all methane-metabolizing archaea are methanogens**: ANME archaea oxidize methane, and several non-methanogen lineages encode MCR-like enzymes.

---

**Conclusion**

Archaeal diversity extends well beyond the cultured thermophiles, halophiles, and methanogens that defined the early picture. Genome-resolved metagenomics has revealed major lineages (TACK, DPANN, Asgard, and divergent euryarchaeal groups) with distinct metabolisms, ecological roles, and evolutionary significance, including ammonia oxidation in the global ocean, methane cycling in sediments, obligate symbioses with reduced genomes, and the closest known relatives of the eukaryotic host cell. Because most lineages remain uncultured and taxonomy is evolving, statements about archaeal diversity should specify the classification system, database version, and level of evidence (culture, genome, or marker gene).

**Related Topics**

- Archaeal membrane lipids, S-layers, and cell envelopes
- Methanogenesis biochemistry and methyl-coenzyme M reductase
- Anaerobic oxidation of methane and syntrophic consortia
- Ammonia-oxidizing archaea and the global nitrogen cycle
- Hyperthermophile adaptations: reverse gyrase, thermostable proteins, and tetraether lipids
- Halophile adaptations and microbial rhodopsins
- DPANN symbioses and genome reduction
- Asgard archaea and eukaryogenesis models
- Archaeal cell division: FtsZ and Cdv/ESCRT-III systems
- Archaeal viruses and CRISPR defense systems
- Genome Taxonomy Database (GTDB) and archaeal nomenclature
- Deep biosphere microbiology and energy limitation
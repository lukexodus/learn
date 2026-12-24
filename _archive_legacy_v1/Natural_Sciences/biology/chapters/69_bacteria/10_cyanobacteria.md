## Cyanobacteria

### Overview

Cyanobacteria (current standardized taxonomic name: Cyanobacteriota) constitute a distinctive bacterial phylum defined by their unique capacity for oxygenic photosynthesis — the sole bacterial lineage possessing this metabolic capability, which is otherwise restricted among prokaryotes to certain photosynthetic eukaryote-derived organelles. Beyond their central ecological role in global primary production and biogeochemical cycling, cyanobacteria hold exceptional evolutionary significance as the direct evolutionary ancestor of the eukaryotic chloroplast and as the organisms whose ancestral photosynthetic activity is considered the principal driver of Earth's Great Oxidation Event.

### General Characteristics

**Key Points**

- Gram-negative cell envelope architecture, though many species possess additional structural features (thick mucilaginous sheaths, specialized differentiated cells) not present in typical Gram-negative bacteria.
- Contain chlorophyll *a* as the primary photosynthetic pigment, supplemented by phycobiliproteins (phycocyanin, phycoerythrin, and allophycocyanin) organized into specialized light-harvesting structures called phycobilisomes, attached to the external surface of internal photosynthetic membranes.
- Possess an internal membrane system, the thylakoid membrane, structurally and functionally analogous to (and evolutionarily ancestral to) the thylakoid membranes of plant and algal chloroplasts, housing the photosynthetic electron transport chain components.
- Exhibit morphological diversity ranging from unicellular (coccoid or rod-shaped) to filamentous forms, with filamentous species in some lineages capable of forming specialized differentiated cell types.
- Broadly distributed across aquatic (marine and freshwater), terrestrial, and extreme environments, and historically referred to by the informal, now largely superseded term "blue-green algae," reflecting their photosynthetic pigmentation despite their definitively prokaryotic (bacterial) cellular organization.

### Photosynthetic Apparatus

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
\<style\>
.lbl { font-family: sans-serif; font-size: 12px; fill: #222; }
.small { font-family: sans-serif; font-size: 10px; fill: #333; }
\</style\>
<text x="300" y="20" text-anchor="middle" class="lbl" font-weight="bold">Cyanobacterial Photosynthetic Membrane System (svg_diagram)</text>
<ellipse cx="300" cy="180" rx="240" ry="110" fill="#eef7ff" stroke="#1a6fbd" stroke-width="2" />
<g stroke="#2e7d32" stroke-width="4">
<line x1="120" y1="140" x2="480" y2="140" />
<line x1="120" y1="170" x2="480" y2="170" />
<line x1="120" y1="200" x2="480" y2="200" />
<line x1="120" y1="230" x2="480" y2="230" />
</g>
<text x="500" y="145" class="small" fill="#2e7d32">Thylakoid membranes</text>
<g fill="#e67e22">
<circle cx="160" cy="140" r="7" />
<circle cx="220" cy="140" r="7" />
<circle cx="280" cy="140" r="7" />
<circle cx="160" cy="170" r="7" />
<circle cx="220" cy="170" r="7" />
<circle cx="160" cy="200" r="7" />
</g>
<text x="500" y="175" class="small" fill="#e67e22">Phycobilisomes</text>
<text x="500" y="188" class="small" fill="#e67e22">(light-harvesting)</text>
<circle cx="300" cy="270" r="32" fill="#c9e0f7" stroke="#1a6fbd" stroke-width="1.5" />
<text x="300" y="274" text-anchor="middle" class="small">Nucleoid</text>
</svg>

### Nitrogen Fixation and Heterocyst Differentiation

**Key Points**

Many filamentous cyanobacterial genera are capable of biological nitrogen fixation, converting atmospheric dinitrogen (N₂) into biologically available ammonia via the nitrogenase enzyme complex, a metabolic capability of substantial ecological and, in some agricultural contexts, direct practical significance.

**The Oxygen-Nitrogenase Incompatibility Problem**: Nitrogenase is irreversibly inactivated by molecular oxygen, presenting a fundamental biochemical conflict for organisms that simultaneously perform oxygenic photosynthesis (generating oxygen) and require nitrogen fixation (requiring an oxygen-free environment). Different cyanobacterial lineages have evolved distinct solutions to this conflict.

- **Heterocyst formation**: In genera such as *Anabaena* and *Nostoc*, a specialized subset of cells along the filament undergo terminal differentiation into heterocysts — thick-walled cells that lose photosystem II activity entirely (eliminating oxygen-generating photosynthesis within that specific cell) while upregulating nitrogenase expression, and possessing a thickened glycolipid-containing cell envelope that substantially restricts oxygen diffusion into the cell, maintaining the low-oxygen intracellular environment required for nitrogenase activity. Heterocysts additionally lack the capacity for independent carbon fixation and instead exchange fixed carbon compounds and fixed nitrogen compounds with adjacent vegetative cells via direct cell-cell connections along the filament, representing a genuine division of metabolic labor between differentiated cell types within a single filament.
- **Temporal separation**: Certain non-heterocystous cyanobacteria (e.g., some *Trichodesmium* populations) instead temporally separate photosynthesis and nitrogen fixation, performing each process during different periods (commonly diurnal cycling, with nitrogen fixation concentrated during specific daytime or nighttime windows depending on the species) within the same undifferentiated cells.

```mermaid
flowchart LR
    A[Filament of<br/>vegetative cells] -->|Nitrogen limitation<br/>signal| B[Differentiation of<br/>select cells]
    B --> C[Heterocyst formation:<br/>thickened envelope,<br/>photosystem II loss]
    C --> D[Nitrogenase active:<br/>N2 to NH3 fixation]
    D -->|Fixed nitrogen<br/>exported| E[Adjacent vegetative<br/>cells: photosynthesis,<br/>carbon fixation]
    E -->|Fixed carbon<br/>exported| C
```

### Evolutionary Significance: Chloroplast Endosymbiosis

**Example**

The endosymbiotic theory, now broadly established through extensive molecular phylogenetic evidence, proposes that the eukaryotic chloroplast originated from an ancient cyanobacterial endosymbiont engulfed by an early eukaryotic host cell, subsequently retained and progressively integrated as a permanent, semi-autonomous organelle. Direct evidence supporting this origin includes chloroplast possession of its own circular genome (phylogenetically nested within cyanobacterial diversity), 70S-type ribosomes structurally distinct from the 80S cytoplasmic ribosomes of the eukaryotic host, and a double-membrane envelope consistent with an endosymbiotic engulfment origin. This single primary endosymbiotic event is considered ancestral to essentially all photosynthetic eukaryotic lineages, including plants, green algae, red algae, and glaucophytes, with subsequent secondary and tertiary endosymbiotic events (involving engulfment of already-established eukaryotic algae by other eukaryotic hosts) accounting for chloroplast acquisition in several additional algal lineages.

### The Great Oxidation Event

**Example**

Ancestral cyanobacterial oxygenic photosynthetic activity is considered the principal biological driver of the Great Oxidation Event, the geological transition occurring approximately 2.4 billion years ago during which atmospheric oxygen concentration rose substantially from near-negligible levels, fundamentally and irreversibly reshaping Earth's atmospheric chemistry and subsequent evolutionary trajectories across all domains of life. This oxygenation event is understood to have initially caused mass extinction among then-dominant obligately anaerobic microbial lineages for which molecular oxygen was directly toxic (sometimes termed the "oxygen catastrophe"), while simultaneously establishing the atmospheric conditions that ultimately enabled the evolution of aerobic respiration and, over subsequent evolutionary time, the emergence of complex multicellular aerobic life.

### Cyanobacterial Toxins

**Key Points**

Certain cyanobacterial species and strains, particularly under nutrient-rich (eutrophic) conditions favoring dense population blooms, produce a range of potent secondary metabolite toxins collectively termed cyanotoxins, of substantial environmental and public health significance.

- **Microcystins**: Hepatotoxic cyclic peptides produced by certain *Microcystis*, *Anabaena*, and related genera, inhibiting host protein phosphatase enzymes and causing liver damage upon sufficient exposure; a recognized concern for drinking water safety during cyanobacterial bloom events.
- **Anatoxins**: Neurotoxic alkaloid compounds produced by certain *Anabaena* and related genera, acting as potent agonists at nicotinic acetylcholine receptors.
- **Saxitoxins**: Potent neurotoxins (also notably produced by certain dinoflagellate species in the context of "red tide" harmful algal blooms) that block voltage-gated sodium channels, associated with paralytic shellfish poisoning when accumulated in filter-feeding shellfish.

Cyanobacterial harmful algal blooms, driven substantially by anthropogenic nutrient (particularly phosphorus and nitrogen) loading of freshwater and coastal marine systems, represent an increasing environmental and public health management concern in many regions.

### Ecological Roles

**Key Points**

- **Primary production**: Marine cyanobacteria, particularly the exceptionally abundant genera *Prochlorococcus* and *Synechococcus*, contribute substantially to global oceanic primary production and, by extension, to the global carbon cycle and atmospheric oxygen maintenance, despite their individually microscopic cell size.
- **Symbiotic relationships**: Certain cyanobacterial species participate in symbiotic partnerships, including the cyanobacterial symbiont component of many lichen associations (a mutualistic partnership between a fungal partner and a photosynthetic algal or cyanobacterial partner) and nitrogen-fixing symbioses with specific plant hosts (e.g., the *Anabaena*-*Azolla* aquatic fern symbiosis, of some agricultural significance as a natural nitrogen-fixing biofertilizer in rice cultivation systems).
- **Biogeochemical cycling**: Nitrogen-fixing cyanobacteria contribute substantially to global biological nitrogen cycling, representing one of relatively few biological mechanisms capable of converting atmospheric N₂ into biologically available nitrogen compounds.

### Gas Vesicles and Buoyancy Regulation

**Example**

Many planktonic cyanobacterial species possess gas vesicles — hollow, gas-permeable, rigid protein-shelled structures that provide cellular buoyancy, enabling active regulation of vertical position within a water column. This buoyancy regulation, achieved through controlled gas vesicle synthesis or collapse (the latter often triggered by accumulated cellular turgor pressure once buoyancy carries the cell toward the water surface), allows cells to optimize vertical positioning relative to light availability and nutrient gradients, and is directly implicated in the characteristic surface scum formation observed during dense cyanobacterial bloom events.

### Conclusion

Cyanobacteria occupy a uniquely significant position within bacterial diversity as the sole bacterial phylum capable of oxygenic photosynthesis, with consequences extending from ancient planetary-scale atmospheric transformation (the Great Oxidation Event) through the endosymbiotic origin of the eukaryotic chloroplast to contemporary global primary production and, in the context of harmful algal blooms, substantial environmental and public health management challenges. Specialized structural and metabolic adaptations, particularly heterocyst-mediated nitrogen fixation and gas vesicle-mediated buoyancy regulation, illustrate the sophisticated cellular differentiation and environmental adaptation strategies present within this ecologically foundational bacterial lineage.

**Related Topics**

- Endosymbiotic theory and chloroplast evolutionary origin
- Heterocyst differentiation and nitrogenase oxygen sensitivity
- Harmful algal blooms and cyanotoxin public health management
- *Prochlorococcus* and marine primary production
- Great Oxidation Event geological and evolutionary consequences
- Lichen symbiosis and cyanobacterial mutualistic partnerships
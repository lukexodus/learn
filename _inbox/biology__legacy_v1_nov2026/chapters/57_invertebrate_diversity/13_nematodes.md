## Nematodes


### Overview and Diversity

**Phylum Nematoda** (roundworms) is among the most abundant and widespread animal groups. About 28,000 species have been formally described, but estimates of total diversity range from several hundred thousand to millions [estimates vary widely and depend on assumptions about host specificity and undersampled habitats]. Nematodes occur in marine and freshwater sediments, soils, polar deserts, hot springs, the deep subsurface, and as parasites of nearly every major group of animals and plants. In many habitats, nematodes make up the bulk of individual animals in the meiofauna (small benthic animals retained on fine sieves). Typical densities are commonly reported in the range of $10^5$ to $10^7$ individuals per square meter in sediments and soils [varies strongly with habitat].

Most free-living nematodes are 0.2–2 mm long. Some parasitic species are much larger: *Ascaris lumbricoides* females reach 20–35 cm, and *Placentonema gigantissima*, found in the placenta of sperm whales, has been reported at roughly 8–9 m [maximum lengths are poorly documented].

Nematodes are **ecdysozoans**, a clade of animals that shed their cuticle during growth. Their closest relatives are generally recovered as the horsehair worms (Nematomorpha), together forming **Nematoida**. Relationships with other ecdysozoan phyla, such as Priapulida and Panarthropoda, remain debated.

Defining features include:

- A **cylindrical, unsegmented, tapered body** covered by a collagenous **cuticle** that is molted four times during development.
- Only **longitudinal body-wall muscle**, working against the cuticle and a pressurized **pseudocoelom**.
- A **complete digestive tract** with a muscular **pharynx** and no circulatory or respiratory organs.
- A nerve ring around the pharynx and nerve cords running along the body.
- Mostly **separate sexes** with sexual dimorphism, though hermaphroditism and parthenogenesis occur.

**Key Points**

- Nematodes are an ecdysozoan phylum characterized by a molting cuticle, a pseudocoelom, and longitudinal-only musculature.
- They are major components of soil and sediment food webs, and include major parasites of humans, livestock, and crops.
- *Caenorhabditis elegans* is one of the most important model organisms in biology.

---

### Phylogeny and Classification

Older classifications divided nematodes into **Adenophorea** and **Secernentea** based on the presence of sensory organs called phasmids and the structure of the excretory system. Molecular phylogenies showed that Adenophorea is not a natural group, and current schemes recognize two classes, **Enoplea** and **Chromadorea**. Blaxter et al. (1998), using small-subunit ribosomal DNA, proposed five major clades (I–V), which remain widely used as a convenient framework.

```mermaid
flowchart TD
    A["Ecdysozoa"] --> B["Nematoida"]
    A --> A2["Other ecdysozoans: Panarthropoda, Priapulida, and others"]
    B --> N["Nematoda"]
    B --> NM["Nematomorpha: horsehair worms"]
    N --> E["Enoplea"]
    N --> C["Chromadorea"]
    E --> E1["Enoplia: Clade II"]
    E --> E2["Dorylaimia: Clade I"]
    C --> C1["Plectida, Monhysterida, Desmodorida, and others"]
    C --> R["Rhabditida"]
    R --> R1["Spirurina: Clade III"]
    R --> R2["Tylenchina: Clade IV"]
    R --> R3["Rhabditina: Clade V"]
```

| Blaxter clade | Higher taxon | Representative nematodes | Typical ecology |
| --- | --- | --- | --- |
| **I** | Dorylaimia | *Trichuris*, *Trichinella*, *Dorylaimus*, mermithids | Mixed: free-living omnivores and predators, animal parasites, insect parasites |
| **II** | Enoplia | *Enoplus*, *Pontonema* | Mostly marine predators and omnivores |
| **III** | Spirurina | *Ascaris*, *Brugia*, *Wuchereria*, *Dracunculus*, *Enterobius* | Almost entirely animal parasites |
| **IV** | Tylenchina | *Meloidogyne*, *Heterodera*, *Strongyloides*, *Cephalobus* | Plant parasites, animal parasites, and free-living bacterivores |
| **V** | Rhabditina | *Caenorhabditis*, *Pristionchus*, *Ancylostoma*, *Haemonchus*, *Steinernema* | Bacterivores, insect-associated and entomopathogenic nematodes, animal parasites |

Placement of some groups within these clades is revised as more genomes become available.

---

### Body Plan and Anatomy

(svg_diagram) The schematic below shows a generalized female nematode in lateral view, anterior to the left.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" font-family="sans-serif" font-size="13">

<title>Generalized female nematode anatomy (svg_diagram)</title>

<rect width="800" height="400" fill="`#ffffff`" />

<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="`#111111`">Generalized Female Nematode Anatomy (svg_diagram)</text>

<path d="M55 190 C55 155 85 140 130 140 L560 140 C650 140 710 175 775 195 C710 212 650 240 560 240 L130 240 C85 240 55 225 55 190 Z" fill="`#fbe9e7`" stroke="`#8d6e63`" stroke-width="3" />

<path d="M62 190 C62 160 90 147 130 147 L560 147 C645 147 700 178 760 195 C700 210 645 233 560 233 L130 233 C90 233 62 220 62 190 Z" fill="none" stroke="`#bcaaa4`" stroke-width="1" />

<line x1="95" y1="153" x2="560" y2="153" stroke="`#ff8a65`" stroke-width="8" stroke-opacity="0.6" />

<rect x="290" y="165" width="255" height="42" rx="10" fill="`#fff59d`" stroke="`#f9a825`" stroke-width="2" />

<path d="M545 190 C570 196 585 218 590 238" fill="none" stroke="`#f9a825`" stroke-width="7" />

<circle cx="590" cy="239" r="4" fill="`#5d4037`" />

<rect x="62" y="183" width="26" height="14" fill="`#ffe082`" stroke="`#f57f17`" stroke-width="2" />

<rect x="88" y="176" width="60" height="28" rx="8" fill="`#ffcc80`" stroke="`#ef6c00`" stroke-width="2" />

<ellipse cx="165" cy="190" rx="20" ry="22" fill="`#ffcc80`" stroke="`#ef6c00`" stroke-width="2" />

<rect x="185" y="182" width="55" height="16" fill="`#ffcc80`" stroke="`#ef6c00`" stroke-width="2" />

<ellipse cx="262" cy="190" rx="24" ry="26" fill="`#ffcc80`" stroke="`#ef6c00`" stroke-width="2" />

<ellipse cx="212" cy="190" rx="8" ry="34" fill="none" stroke="`#6a1b9a`" stroke-width="4" />

<line x1="230" y1="214" x2="230" y2="238" stroke="`#0277bd`" stroke-width="2" />

<circle cx="230" cy="240" r="4" fill="`#0277bd`" />

<line x1="215" y1="229" x2="590" y2="229" stroke="`#6a1b9a`" stroke-width="3" />

<rect x="300" y="212" width="95" height="10" rx="5" fill="`#f48fb1`" stroke="`#ad1457`" stroke-width="1.5" />

<ellipse cx="455" cy="217" rx="55" ry="10" fill="`#f8bbd0`" stroke="`#ad1457`" stroke-width="1.5" />

<ellipse cx="430" cy="217" rx="10" ry="7" fill="`#fffde7`" stroke="`#ad1457`" stroke-width="1" />

<ellipse cx="455" cy="217" rx="10" ry="7" fill="`#fffde7`" stroke="`#ad1457`" stroke-width="1" />

<ellipse cx="480" cy="217" rx="10" ry="7" fill="`#fffde7`" stroke="`#ad1457`" stroke-width="1" />

<circle cx="455" cy="240" r="4" fill="`#ad1457`" />

<g stroke="`#555555`" stroke-width="1">

<line x1="90" y1="86" x2="75" y2="181" />

<line x1="205" y1="86" x2="212" y2="156" />

<line x1="330" y1="86" x2="266" y2="164" />

<line x1="440" y1="86" x2="440" y2="170" />

<line x1="600" y1="86" x2="580" y2="152" />

<line x1="740" y1="86" x2="735" y2="190" />

<line x1="180" y1="312" x2="230" y2="243" />

<line x1="320" y1="312" x2="335" y2="224" />

<line x1="410" y1="312" x2="438" y2="227" />

<line x1="505" y1="312" x2="457" y2="243" />

<line x1="600" y1="312" x2="590" y2="243" />

<line x1="285" y1="358" x2="285" y2="231" />

</g>

<g fill="`#111111`" text-anchor="middle">

<text x="90" y="80">Lips and stoma</text>

<text x="205" y="80">Nerve ring</text>

<text x="330" y="80">Pharynx with bulb</text>

<text x="440" y="80">Intestine</text>

<text x="600" y="80">Longitudinal muscle</text>

<text x="740" y="80">Tail</text>

<text x="180" y="330">Excretory pore</text>

<text x="320" y="330">Ovary</text>

<text x="410" y="330">Uterus with eggs</text>

<text x="505" y="330">Vulva</text>

<text x="600" y="330">Rectum, anus</text>

<text x="285" y="372">Ventral nerve cord</text>

</g>

<text x="400" y="392" text-anchor="middle" font-size="12" fill="`#555555`">Schematic, not to scale. The outer line is the cuticle. Organ proportions vary among species.</text>

</svg>

#### Cuticle and Molting

The cuticle is a flexible, collagen-rich exoskeleton secreted by the underlying epidermis (hypodermis). It is organized into layers (epicuticle, cortex, medial, and basal zones) and often carries rings (annuli) or longitudinal ridges (alae). The cuticle gives the animal its shape, resists the internal pressure of the pseudocoelom, and protects against the environment. It is replaced at each of four **molts**, so development proceeds through four juvenile stages (J1–J4, often L1–L4) before the adult. In *C. elegans*, steroid hormones called dafachronic acids acting through the nuclear receptor DAF-12 are involved in developmental timing, and molting is not controlled by ecdysone in the way characteristic of arthropods [roles of ecdysteroids in other nematodes are less clear].

The epidermis forms four longitudinal cords (dorsal, ventral, and two lateral). The lateral cords often contain the excretory canals and are the site of lateral alae.

#### Body Wall, Pseudocoelom, and Locomotion

Nematodes have a fluid-filled **pseudocoelom**, a body cavity not fully lined by mesoderm. The fluid maintains high internal hydrostatic pressure, which together with the elastic cuticle acts as a hydrostatic skeleton. The body wall contains only **longitudinal muscle** cells. These contract against the cuticle and the pressurized fluid and bend the body in dorsoventral waves. Because there is no antagonistic circular muscle layer, nematodes move by sinusoidal undulation, thrashing in liquid and crawling on surfaces. Unusually, nematode muscle cells send out processes ("muscle arms") to the nerve cords, instead of motor neurons extending to muscles.

**Swimming at low Reynolds number.** The Reynolds number $Re = \rho U L / \mu$ compares inertial to viscous forces. For a nematode of body length $L = 1$ mm swimming at $U = 0.3$ mm/s in water ($\rho = 1000\ \text{kg/m}^3$, $\mu = 10^{-3}\ \text{Pa·s}$):

$$Re = \frac{1000 \times 3 \times 10^{-4} \times 10^{-3}}{10^{-3}} = 0.3$$

This is an approximate order-of-magnitude value. At such low $Re$, viscous forces dominate, and propulsion depends on traveling waves of body bending.

#### Digestive System and Feeding Structures

The digestive tract has three regions:

- **Stomodeum** (mouth, buccal cavity or stoma, and **pharynx**). The mouth is often surrounded by lips bearing sensory structures. The pharynx is a muscular pump with a triradiate lumen and gland cells. In bacterivores such as *C. elegans*, the pharynx has a corpus, isthmus, and terminal grinder bulb.
- **Intestine**, a tube one cell thick that digests and absorbs nutrients.
- **Proctodeum** (rectum and anus).

The stoma shows adaptations to diet. Plant-parasitic nematodes have a hollow, needle-like **stylet** (spear) used to pierce plant cells and inject secretions. Predatory species have teeth or jaws. Animal-parasitic nematodes may have cutting plates (hookworms) or lips.

#### Excretion and Osmoregulation

There are no flame cells or nephridia. Excretion and osmoregulation rely on specialized **excretory cells** (gland cells and canals). In many species, these open at a ventral **excretory pore**. Nitrogenous waste is mainly ammonia, which diffuses across the body surface.

#### Nervous System and Sensory Organs

A **nerve ring** encircles the pharynx and acts as the brain. Dorsal and ventral nerve cords run along the body. Sensory structures include:

- **Amphids**, paired anterior chemosensory organs.
- **Cephalic and labial sensilla** for touch and chemoreception.
- **Phasmids**, paired posterior sensory organs (characteristic of the group formerly called Phasmidia).
- In some species, simple pigmented photoreceptors (ocelli).

*C. elegans* has a hermaphrodite nervous system of **302 neurons**. Its wiring diagram was the first complete animal connectome (White et al., 1986), and whole-animal connectomes of both sexes have since been published (Cook et al., 2019).

#### Reproductive System

- Most species are **dioecious**. Females are generally larger, with one or two **ovaries**, oviducts, a **uterus**, and a ventral **vulva**. Males are smaller, with a tail often curved ventrally. They have one or two **testes** and a cloaca with paired copulatory **spicules**, and sometimes a **bursa**.
- **C. elegans** has **XX hermaphrodites** that make sperm first and then oocytes and can self-fertilize, and **X0 males** that occur at low frequency (about 0.1%) because of spontaneous X-chromosome non-disjunction. Males can mate with hermaphrodites to produce outcrossed progeny.
- Some plant-parasitic species (for example, many *Meloidogyne*) reproduce by **mitotic parthenogenesis**.

---

### Life Cycles and Development

Eggs are enclosed in a chitinous shell, and embryogenesis produces the first-stage juvenile (J1 or L1). In many parasites, an infective stage resists the environment (for example, the egg containing a developed larva, or a third-stage larva with a retained cuticle).

#### *C. elegans* Life Cycle

At 20 °C, development from egg to egg-laying adult takes roughly 3–3.5 days, and a self-fertilizing hermaphrodite produces about 300 progeny (more than 1,000 if mated) [exact values depend on strain and conditions]. Under starvation, crowding, or high temperature, L1 larvae develop through L2d into the **dauer larva**, an alternative non-feeding, stress-resistant third stage. Pheromones called **ascarosides** signal population density. Dauer larvae resume development to L4 when conditions improve.

```mermaid
flowchart TD
    A["Egg"] --> B["L1 larva"]
    B -->|"food plentiful"| C["L2"]
    C --> D["L3"]
    D --> E["L4"]
    E --> F["Adult hermaphrodite or male"]
    F -->|"self-fertilization or mating"| A
    B -->|"starvation, crowding, heat"| G["L2d"]
    G --> H["Dauer larva: non-feeding, stress-resistant"]
    H -->|"conditions improve"| E
```

#### Example Parasite Life Cycle: *Ascaris lumbricoides*

- Eggs pass in the feces of an infected person and **embryonate in soil** over a period of weeks.
- A person ingests embryonated eggs from contaminated hands, food, or water.
- Larvae hatch in the small intestine, penetrate the intestinal wall, and travel through the circulation to the liver and lungs.
- In the lungs the larvae molt and climb the airway, are swallowed, and mature in the small intestine.
- Adult females produce very large numbers of eggs per day (on the order of 200,000), and adults live for about 1–2 years.

```mermaid
flowchart TD
    A["Eggs passed in feces"] --> B["Embryonation in warm moist soil"]
    B --> C["Infective eggs ingested"]
    C --> D["Larvae hatch in small intestine"]
    D --> E["Penetrate gut wall, travel via blood to liver and lungs"]
    E --> F["Larvae ascend airway and are swallowed"]
    F --> G["Adults in small intestine"]
    G --> A
```

---

### Ecology and Functional Groups

#### Feeding Guilds

Soil and sediment nematode communities are often grouped by feeding type:

| Guild | Food | Example |
| --- | --- | --- |
| Bacterivores | Bacteria | *Caenorhabditis*, Cephalobidae |
| Fungivores | Fungi | *Aphelenchoides* |
| Plant feeders (herbivores) | Plant roots | *Meloidogyne*, *Pratylenchus* |
| Omnivores | Algae, fungi, small animals | Dorylaimida |
| Predators | Other nematodes and small invertebrates | Mononchida |

Free-living nematodes drive nutrient mineralization by grazing microbes, and form a link between microbial and larger consumer levels.

#### Colonizer–Persister (c-p) Scale and Maturity Index

Bongers' **colonizer–persister scale** assigns free-living families values from 1 to 5. Low values (c-p 1) are fast-reproducing "colonizers" that thrive in enriched, disturbed conditions. High values (c-p 5) are slow-reproducing "persisters" that are sensitive to disturbance. The **Maturity Index (MI)** is the weighted mean:

$$MI = \sum_{i} v_i f_i$$

where $v_i$ is the c-p value of family $i$ and $f_i$ is its relative frequency. Plant-parasitic nematodes are usually handled separately (as the Plant-Parasitic Index).

**Example:** A free-living community of 100 nematodes has Rhabditidae (c-p 1, 30), Cephalobidae (c-p 2, 40), Dorylaimidae (c-p 4, 20), and Aporcelaimidae (c-p 5, 10):

$$MI = \frac{1(30) + 2(40) + 4(20) + 5(10)}{100} = 2.4$$

Lower MI values generally indicate disturbed or enriched conditions, and higher values indicate more stable conditions [interpretation depends on habitat and should be assessed against reference sites].

#### Extreme Habitats

- *Scottnema lindsayae* dominates soils in the Antarctic Dry Valleys.
- *Halicephalobus mephisto* was found in water from deep subsurface mines (over a kilometer deep), reported as the first multicellular animal known from that environment (Borgonie et al., 2011).
- Some plant-parasitic and fungivorous nematodes enter **anhydrobiosis**, a dehydrated dormant state, and use sugars such as trehalose to survive drying.

#### Predators and Interactions

Nematode-trapping fungi such as *Arthrobotrys oligospora* capture nematodes with adhesive networks or constricting rings. Some bacteria, fungi, mites, and tardigrades also prey on or parasitize nematodes.

---

### Parasitic Nematodes of Animals and Humans

| Parasite | Disease or common name | Transmission | Notes |
| --- | --- | --- | --- |
| *Ascaris lumbricoides* | Ascariasis | Ingestion of eggs | Soil-transmitted helminth |
| *Trichuris trichiura* | Whipworm | Ingestion of eggs | Soil-transmitted helminth |
| *Necator americanus*, *Ancylostoma duodenale* | Hookworm | Skin penetration by infective larvae | Blood loss and anemia |
| *Strongyloides stercoralis* | Strongyloidiasis | Skin penetration | Capable of autoinfection |
| *Enterobius vermicularis* | Pinworm | Ingestion of eggs | Common in children |
| *Trichinella spiralis* | Trichinellosis | Eating undercooked infected meat | Larvae encyst in muscle |
| *Wuchereria bancrofti*, *Brugia malayi* | Lymphatic filariasis | Mosquito bite | Microfilariae in blood; adults in lymphatics |
| *Onchocerca volvulus* | River blindness | Blackfly bite | Skin and eye disease |
| *Dracunculus medinensis* | Guinea worm | Drinking water containing infected copepods | Eradication campaign has reduced cases to a very small number [check current counts] |
| *Toxocara canis* | Visceral or ocular larva migrans | Ingestion of eggs | Zoonosis from dogs |
| *Anisakis* spp. | Anisakiasis | Eating raw or undercooked fish | Larvae in fish |

**Epidemiology.** Soil-transmitted helminths (*Ascaris*, *Trichuris*, and hookworms) infect hundreds of millions of people, mainly in tropical and subtropical regions with limited sanitation, including parts of the Philippines [exact numbers vary by year and survey]. Control combines **mass drug administration**, improved sanitation and hygiene, and health education.

**Anthelmintic drugs and mechanisms.**

- **Benzimidazoles** (for example, albendazole and mebendazole) bind β-tubulin and disrupt microtubules.
- **Macrocyclic lactones** (for example, ivermectin) bind glutamate-gated chloride channels, causing paralysis. The discovery of avermectin was recognized in the 2015 Nobel Prize in Physiology or Medicine (shared by Campbell and Ōmura).
- **Pyrantel** and **levamisole** act as agonists at nicotinic acetylcholine receptors.
- Filarial worms harbor the bacterial endosymbiont ***Wolbachia***, and antibiotics such as doxycycline are used against it in some treatment strategies.
- **Resistance** is widespread in livestock nematodes (for example, *Haemonchus contortus*) and is a concern for human control programs.

**Egg-count intensity thresholds.** WHO classes of infection intensity in eggs per gram of feces (epg), used in surveys, are approximately:

| Parasite | Light | Moderate | Heavy |
| --- | --- | --- | --- |
| *Ascaris lumbricoides* | 1–4,999 | 5,000–49,999 | ≥50,000 |
| *Trichuris trichiura* | 1–999 | 1,000–9,999 | ≥10,000 |
| Hookworms | 1–1,999 | 2,000–3,999 | ≥4,000 |

---

### Plant-Parasitic Nematodes

Plant-parasitic nematodes use a stylet to feed on plant cells. Most are soil-dwelling root parasites. Annual global crop losses are commonly estimated in the range of tens to over a hundred billion US dollars [estimates differ by method and year].

| Group | Genus examples | Habit | Effects |
| --- | --- | --- | --- |
| **Root-knot nematodes** | *Meloidogyne* | Sedentary endoparasites | Induce giant cells and root galls |
| **Cyst nematodes** | *Heterodera*, *Globodera* | Sedentary endoparasites | Female body hardens into a cyst containing eggs |
| **Lesion nematodes** | *Pratylenchus* | Migratory endoparasites | Root lesions and necrosis |
| **Stem and bulb nematodes** | *Ditylenchus* | Migratory | Damage to stems, bulbs, and tubers |
| **Dagger nematodes** | *Xiphinema* | Migratory ectoparasites | Can transmit plant viruses |
| **Pinewood nematode** | *Bursaphelenchus xylophilus* | Vectored by *Monochamus* beetles | Pine wilt disease |

In root-knot nematodes, the infective second-stage juvenile (J2) enters the root, selects a feeding site, and induces specialized **giant cells** that supply nutrients. The female becomes swollen and sedentary and lays eggs in a gelatinous matrix.

**Management** includes crop rotation, resistant cultivars (for example, the *Mi-1* gene in tomato), sanitation, soil solarization, biocontrol agents (for example, *Pasteuria penetrans* and *Purpureocillium lilacinum*), and restricted chemical nematicides or fumigants. Resistance-breaking nematode populations occur, so integrated approaches are recommended.

**Reproduction factor.** The population multiplication on a host is summarized as $R_f = P_f / P_i$, where $P_i$ is the initial population density and $P_f$ is the final density.

**Example:** If $P_i = 2$ J2 per 100 cm³ of soil and $P_f = 150$, then $R_f = 75$. Values above 1 indicate host suitability, and values near or below 1 indicate resistance or non-host status.

---

### Beneficial and Biocontrol Nematodes

**Entomopathogenic nematodes (EPNs)** *Steinernema* and *Heterorhabditis* are lethal insect parasites used in biological control. Each carries a symbiotic bacterium (*Xenorhabdus* in *Steinernema*, *Photorhabdus* in *Heterorhabditis*). The free-living infective juvenile enters an insect host through natural openings and releases the bacteria into the hemocoel. The bacteria kill the host within about 1–2 days and digest tissue, and the nematodes feed and reproduce inside the cadaver. New infective juveniles then emerge. EPNs are applied against soil-dwelling pests such as grubs and weevils.

*Phasmarhabditis hermaphrodita* is used commercially in some regions to control pest slugs.

---

### *Caenorhabditis elegans* as a Model Organism

Sydney Brenner introduced *C. elegans* as a genetic model in the 1960s–70s. Its advantages include a transparent body, a short life cycle, self-fertilization, a small and well-annotated genome (about 100 Mb on six chromosomes, with roughly 20,000 protein-coding genes), and ease of culture.

- **Invariant cell lineage.** John Sulston and colleagues mapped the lineage of every cell. The hermaphrodite generates 1,090 somatic cells, of which 131 undergo programmed cell death, leaving 959 somatic cells in the adult. The genetic pathway of apoptosis (including *egl-1*, *ced-9*, *ced-4*, and *ced-3*) was worked out in this system.
- **Nobel Prizes.** Research with *C. elegans* contributed to Nobel Prizes for organ development and programmed cell death (Brenner, Horvitz, and Sulston, 2002), RNA interference (Fire and Mello, 2006), green fluorescent protein as a tracer (Chalfie, with Shimomura and Tsien, 2008), and microRNA discovery (Ambros and Ruvkun, 2024).
- **Aging.** Mutations in *daf-2* (an insulin/IGF-1-like receptor) extend lifespan, and the effect depends on the transcription factor DAF-16 (FOXO).
- **Neurobiology.** The connectome, optical imaging of neural activity, and genetic dissection of behavior make it a leading system for studying how circuits generate behavior.
- **Tools.** Transgenesis, CRISPR/Cas9 genome editing, and RNAi by feeding (worms fed bacteria expressing double-stranded RNA) are standard.
- ***Pristionchus pacificus*** is a related model for evolutionary developmental biology, notable for its mouth-form plasticity (a predatory or bacterial-feeding form) and its association with scarab beetles.

**Example: Genetics of self-fertilization.** A hermaphrodite heterozygous for a recessive mutation ($+/m$) produces progeny in a 1:2:1 ratio ($+/+ : +/m : m/m$) by selfing. The probability that at least one of $n$ progeny is $m/m$ is $1 - (3/4)^n$. For $n = 10$, this is $1 - 0.0563 \approx 0.944$.

**Example: Chemotaxis index.** A standard behavioral assay places worms between an attractant and a control. The index is:

$$CI = \frac{N_A - N_C}{N_A + N_C}$$

If 62 worms reach the attractant and 18 reach the control, $CI = (62 - 18)/(62 + 18) = 0.55$. A value of 1 indicates full attraction, 0 indicates no preference, and −1 indicates full repulsion.

---

### Quantitative Methods

#### Egg Counts

**McMaster method.** A weighed fecal sample is suspended in flotation solution, and eggs are counted in a chamber of known volume. For 4 g of feces in 56 mL of flotation fluid (total 60 mL) with 0.3 mL examined (both chambers), the multiplication factor is $60/(4 \times 0.3 \cdot (60/60)) $, equivalent to 50. This gives $epg = \text{count} \times 50$.

**Example:** 6 eggs counted gives $6 \times 50 = 300$ epg.

**Kato-Katz method.** A fixed-volume template delivers about 41.7 mg of feces, so the multiplier is 24. A count of 25 eggs gives $25 \times 24 = 600$ epg.

#### Computed Example in Python

```python
# Reynolds number for a swimming nematode
rho, U, L, mu = 1000.0, 3e-4, 1e-3, 1e-3
print("Re =", round(rho * U * L / mu, 2))

# Maturity Index from c-p values and counts
cp = {"Rhabditidae": (1, 30), "Cephalobidae": (2, 40),
      "Dorylaimidae": (4, 20), "Aporcelaimidae": (5, 10)}
N = sum(n for _, n in cp.values())
MI = sum(v * n for v, n in cp.values()) / N
print("MI =", round(MI, 2))

# Reproduction factor
Pi, Pf = 2, 150
print("Rf =", Pf / Pi)

# Egg counts
print("McMaster epg =", 6 * 50, " Kato-Katz epg =", 25 * 24)

# Selfing probability and chemotaxis index
print("P(>=1 m/m in 10 selfed progeny) =", round(1 - 0.75 ** 10, 4))
print("CI =", round((62 - 18) / (62 + 18), 2))

# C. elegans somatic cell count
print("somatic cells =", 1090 - 131)
```

**Output**



```
Re = 0.3
MI = 2.4
Rf = 75.0
McMaster epg = 300  Kato-Katz epg = 600
P(>=1 m/m in 10 selfed progeny) = 0.9437
CI = 0.55
somatic cells = 959
```

---

### Practical Methods

#### Extracting Nematodes from Soil and Plant Tissue

- **Baermann funnel:** Soil or chopped plant tissue is placed on a tissue support in water. Active nematodes migrate out and settle in the stem of the funnel, from which they are collected. It extracts only motile stages.
- **Sieving and decanting (Cobb):** Soil is suspended in water and poured through a series of sieves. Nematodes are retained on fine mesh (for example, 25–45 µm).
- **Sugar or centrifugal flotation:** Nematodes are separated from soil particles by density in a sucrose solution.
- **Plant tissue:** Roots can be stained (for example, with acid fuchsin) to visualize endoparasitic stages, or incubated in a mist chamber.

#### Fixation, Mounting, and Identification

- Kill by gentle heat, then fix in formalin-based solutions (for example, TAF or hot FAA) and transfer to glycerin for permanent mounts. Mount in glycerin on a slide with a wax ring or paraffin support.
- Identify under differential interference contrast (DIC) microscopy using the stoma, pharynx shape, tail shape, vulva position, spicules and gubernaculum in males, and body-wall features.
- Molecular identification commonly uses the small-subunit (18S) rDNA, the 28S D2–D3 region, the internal transcribed spacers (ITS), and mitochondrial COI. DNA barcodes are particularly helpful for cryptic species.

#### Culturing *C. elegans*

- Culture worms on **nematode growth medium (NGM)** agar plates seeded with *E. coli* OP50, usually at 15–25 °C.
- Transfer individual worms with a flattened platinum wire pick.
- **Synchronize** populations by treating gravid adults with alkaline hypochlorite (bleach) to release eggs, then hatching them in buffer.
- For lifespan assays, floxuridine (FUdR) may be used to block progeny production, though it can influence lifespan in some strains.
- Store strains by freezing L1–L2 larvae in glycerol-containing buffer at −80 °C or in liquid nitrogen.
- Follow institutional biosafety rules, and note that some wild isolates and parasitic species require additional containment.

---

### Common Misconceptions

- **Not all nematodes are parasites.** Most species are free-living.
- **"Roundworm" does not mean a single group.** Nematodes (roundworms) are unrelated to annelids (segmented worms) and flatworms, though all are called worms.
- **Nematodes are not segmented,** though their cuticle may have rings that resemble segmentation.
- **Nematodes have no circulatory system.** Pseudocoelomic fluid distributes materials.
- **Nematode muscle is only longitudinal,** which is why nematodes thrash and cannot move by peristalsis like earthworms.
- ***C. elegans* is not representative of all nematode biology.** Its hermaphroditic mating system, rapid life cycle, and microbial diet differ from those of many parasitic and plant-feeding species.

---

**Conclusion**

Nematodes are a numerically dominant and ecologically central animal phylum. A conserved body plan (molting cuticle, pseudocoelom, longitudinal muscle, and pharyngeal feeding) supports an extraordinary range of lifestyles: bacterial grazing, fungal feeding, root parasitism, insect killing, and parasitism of humans and livestock. They also give biology one of its most productive model organisms in *C. elegans*. Applied nematology draws on these insights for soil health monitoring, crop protection, biocontrol, and public health programs against helminth infections. Phylogenetic placement of several lineages and estimates of total diversity remain under active study.

**Related Topics**

- Ecdysozoa and the evolution of molting
- Hydrostatic skeletons and low-Reynolds-number locomotion
- Soil food webs and nematode indicators
- Soil-transmitted helminths and mass drug administration
- Lymphatic filariasis and *Wolbachia* endosymbiosis
- Plant–nematode interactions and giant-cell induction
- Entomopathogenic nematodes and symbiotic bacteria
- *C. elegans* genetics, RNAi, and CRISPR methods
- Connectomics and circuit neuroscience in *C. elegans*
- Dauer formation, aging, and insulin signaling
- Nematomorpha and other ecdysozoan phyla
- Anthelmintic resistance
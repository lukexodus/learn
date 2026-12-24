## Rotifers and Lophophorates


### Overview and Phylogenetic Context

Rotifers and lophophorates are two groups of small to microscopic, mostly aquatic invertebrates that feed on suspended particles using ciliated structures. They are not close relatives.

- **Rotifera** are microscopic animals (typically 100–500 µm) with a ciliated head region called the **corona** and a jaw apparatus called the **mastax**. They belong to **Gnathifera**, an early-branching lineage within **Spiralia** (the clade of animals with spiral cleavage or a related ancestry).
- **Lophophorates** are animals that feed with a **lophophore**, a crown of ciliated tentacles that surrounds the mouth and is supported by an extension of the coelom. The traditional group contains three phyla:
  - Phoronida
  - Brachiopoda
  - Bryozoa (Ectoprocta)
- **Entoprocta (Kamptozoa)** are often discussed alongside them because they also bear a tentacle crown. They are not lophophorates, as explained below.

Lophophorates are placed within **Lophotrochozoa** (also Spiralia). Molecular analyses generally do not support Lophophorata as a single clade, so "lophophorate" is best treated as a descriptive grade (a shared feeding structure) rather than a formal phylogenetic unit. Exact branching orders remain contested.

```mermaid
flowchart TD
    S["Spiralia"] --> G["Gnathifera"]
    S --> L["Lophotrochozoa"]
    G --> R["Rotifera / Syndermata: Bdelloidea, Monogononta, Seisonidea, Acanthocephala"]
    G --> GN["Gnathostomulida and Micrognathozoa"]
    L --> P["Polyzoa (proposed): Bryozoa + Entoprocta (+ Cycliophora)"]
    L --> BR["Brachiozoa (proposed): Brachiopoda + Phoronida"]
    L --> OT["Other lophotrochozoans: annelids, molluscs, nemerteans, and others"]
```

**Key Points**

- Rotifera sit in Gnathifera, and lophophorates sit in Lophotrochozoa. The two groups converge on suspension feeding but are only distantly related.
- Phoronida and Brachiopoda are frequently recovered as sister groups (Brachiozoa). Some analyses nest phoronids within brachiopods [Inference: topology varies by dataset and method].
- Bryozoa are often recovered with Entoprocta (Polyzoa), but support varies between studies.

---

### Rotifers

#### Diversity and Classification

About 2,000 species have been described. Most live in fresh water, a smaller number are marine, and many occupy temporary habitats such as moss, soil films, and leaf litter.

The phylum is usually divided into three classes. Together with the parasitic Acanthocephala, they form the clade **Syndermata**.

| Group | Approx. species | Reproduction | Notable traits |
| --- | --- | --- | --- |
| **Seisonidea** | 4 | Obligately sexual (males and females) | Marine; epizoic on the leptostracan crustacean *Nebalia*; elongate body, reduced corona |
| **Bdelloidea** | ~460 | Obligately asexual (parthenogenesis); no males known | Retractile rotary organs; paired ovaries; extreme desiccation tolerance (anhydrobiosis) |
| **Monogononta** | ~1,500 | Cyclical parthenogenesis with facultative sex | Single ovary; reduced short-lived males; diapausing (resting) eggs |
| **Acanthocephala** | ~1,200 | Sexual | Parasitic "thorny-headed worms"; evolved from within rotifers |

Seisonidea and Acanthocephala are sometimes grouped as Pararotatoria. Bdelloidea and Monogononta are grouped as Eurotatoria. These groupings reflect the current molecular consensus, but resolution is incomplete.

#### Body Plan

(svg_diagram) The schematic below summarizes the main organ systems of a generalized monogonont rotifer.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img" font-family="sans-serif" font-size="13">

<title>Generalized monogonont rotifer body plan (svg_diagram)</title>

<rect width="700" height="420" fill="`#ffffff`" />

<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="`#111111`">Generalized Monogonont Rotifer Body Plan (svg_diagram)</text>

<g stroke="`#1565c0`" stroke-width="2">

<line x1="290" y1="62" x2="286" y2="49" />

<line x1="310" y1="60" x2="308" y2="47" />

<line x1="330" y1="59" x2="329" y2="46" />

<line x1="350" y1="59" x2="350" y2="46" />

<line x1="370" y1="59" x2="371" y2="46" />

<line x1="390" y1="60" x2="392" y2="47" />

<line x1="410" y1="62" x2="414" y2="49" />

</g>

<ellipse cx="350" cy="76" rx="80" ry="16" fill="`#cfe8ff`" stroke="`#1565c0`" stroke-width="2" />

<ellipse cx="350" cy="185" rx="85" ry="95" fill="`#e8f5e9`" stroke="`#2e7d32`" stroke-width="2" />

<rect x="335" y="278" width="30" height="55" fill="`#d7ccc8`" stroke="`#5d4037`" stroke-width="2" />

<polygon points="335,333 348,333 336,358" fill="`#d7ccc8`" stroke="`#5d4037`" stroke-width="2" />

<polygon points="352,333 365,333 364,358" fill="`#d7ccc8`" stroke="`#5d4037`" stroke-width="2" />

<ellipse cx="350" cy="108" rx="20" ry="9" fill="`#e1bee7`" stroke="`#6a1b9a`" stroke-width="2" />

<ellipse cx="350" cy="140" rx="24" ry="17" fill="`#ffe082`" stroke="`#f57f17`" stroke-width="2" />

<line x1="342" y1="134" x2="358" y2="146" stroke="`#f57f17`" stroke-width="2" />

<line x1="358" y1="134" x2="342" y2="146" stroke="`#f57f17`" stroke-width="2" />

<line x1="350" y1="157" x2="350" y2="169" stroke="`#d84315`" stroke-width="3" />

<ellipse cx="350" cy="195" rx="34" ry="26" fill="`#ffccbc`" stroke="`#d84315`" stroke-width="2" />

<line x1="350" y1="221" x2="350" y2="268" stroke="`#d84315`" stroke-width="3" />

<ellipse cx="312" cy="236" rx="17" ry="13" fill="`#f8bbd0`" stroke="`#ad1457`" stroke-width="2" />

<ellipse cx="378" cy="248" rx="13" ry="10" fill="`#b3e5fc`" stroke="`#0277bd`" stroke-width="2" />

<path d="M392 150 C 402 165 382 175 392 190 S 402 212 386 238" fill="none" stroke="`#00838f`" stroke-width="2" />

<circle cx="392" cy="150" r="4" fill="`#00838f`" />

<g stroke="`#555555`" stroke-width="1">

<line x1="230" y1="66" x2="272" y2="72" />

<line x1="230" y1="105" x2="330" y2="108" />

<line x1="230" y1="139" x2="326" y2="140" />

<line x1="230" y1="193" x2="316" y2="195" />

<line x1="230" y1="237" x2="295" y2="236" />

<line x1="230" y1="302" x2="335" y2="305" />

<line x1="475" y1="122" x2="410" y2="125" />

<line x1="475" y1="162" x2="396" y2="152" />

<line x1="475" y1="212" x2="434" y2="200" />

<line x1="475" y1="247" x2="392" y2="248" />

<line x1="475" y1="347" x2="368" y2="350" />

</g>

<g fill="`#111111`">

<text x="225" y="70" text-anchor="end">Corona (ciliated wheel organ)</text>

<text x="225" y="109" text-anchor="end">Cerebral ganglion (brain)</text>

<text x="225" y="143" text-anchor="end">Mastax containing trophi (jaws)</text>

<text x="225" y="197" text-anchor="end">Stomach with gastric glands</text>

<text x="225" y="241" text-anchor="end">Germovitellarium (ovary and yolk)</text>

<text x="225" y="306" text-anchor="end">Foot with pedal glands</text>

<text x="480" y="126">Pseudocoelom (fluid-filled cavity)</text>

<text x="480" y="166">Protonephridium with flame cell</text>

<text x="480" y="216">Cuticle / lorica (some species)</text>

<text x="480" y="251">Bladder and cloaca</text>

<text x="480" y="351">Toes (adhesive cement)</text>

</g>

<text x="350" y="400" text-anchor="middle" font-size="12" fill="`#555555`">Schematic, not to scale. Organ proportions vary among species.</text>

</svg>

Rotifer anatomy is organized into three regions:

- **Head (corona).** The corona is a ciliated field used for feeding and swimming. Two bands of cilia are typical: an outer **trochus** and an inner **cingulum**. The cilia beat in a metachronal wave. This produces the illusion of rotating wheels, which gave the group its name.
- **Trunk.** The trunk is covered by a syncytial epidermis. Beneath it lies an intracytoplasmic lamina, a thickened protein layer. In some species this layer is built up into a rigid or flexible **lorica**.
- **Foot.** The foot ends in one to several toes with **pedal glands**. These glands secrete adhesive cement for temporary or permanent attachment.

Other features:

- **Body cavity.** The cavity is a **pseudocoelom**: a fluid-filled space with no peritoneal lining. Rotifers have no circulatory or respiratory organs, so exchange occurs by diffusion across the body surface.
- **Eutely.** Many rotifers have a fixed (constant) number of somatic cells in adults. Growth occurs mainly by cell enlargement rather than cell division.
- **Excretion and osmoregulation.** **Protonephridia** with **flame cells** (ciliated terminal cells) filter body fluid. The filtrate passes to a bladder and then the cloaca. The bladder pulses at regular intervals to expel excess water, which is essential in hypotonic fresh water.
- **Nervous system.** A dorsal cerebral ganglion (brain) connects to paired ventral nerve cords. Sensory structures include dorsal and lateral antennae, a retrocerebral organ, and sometimes photoreceptive eyespots.

#### Feeding and the Mastax

Food is moved to the mouth by corona currents. The **mastax**, a muscular pharynx, contains hard cuticular jaw elements called **trophi**. The trophi are typically composed of a median fulcrum, paired rami, unci, and manubria. Their shape correlates with feeding mode:

| Trophi type | Function | Example genera |
| --- | --- | --- |
| Malleate | Grinding or chewing | *Brachionus* |
| Ramate | Grinding or scraping | Bdelloids |
| Virgate | Suction or piercing | *Synchaeta* |
| Forcipate | Grasping prey | *Dicranophorus* |
| Incudate | Seizing (predators) | *Asplanchna* |
| Uncinate | Piercing or sucking | *Collotheca* |

The digestive tract continues as esophagus, stomach (with gastric glands), intestine, and cloaca. Some predators, such as *Asplanchna*, lack an anus.

#### Reproduction and Life Cycles

**Monogononta: cyclical parthenogenesis.** The life cycle alternates between asexual and sexual phases:

- **Amictic females** are diploid and produce diploid eggs by ameiotic parthenogenesis. Each egg develops directly into another amictic female (a subitaneous egg).
- Under cues such as crowding, a mixis-inducing signal acts on the amictic female so that her daughters become **mictic females**. In *Brachionus plicatilis*, a high-molecular-weight protein released at high population density has been identified as a mixis cue. Cue identity and strength vary by species.
- **Mictic females** produce haploid eggs by meiosis.
  - Unfertilized haploid eggs develop into **males**. Males are small, short-lived, and lack a functional digestive system.
  - Haploid eggs fertilized by a male's sperm become thick-shelled, diapausing **resting eggs**. A resting egg is diploid and can survive desiccation and freezing. Resting eggs accumulate in sediment "egg banks" and can remain viable for decades.
  - Resting eggs hatch in response to environmental cues (light, temperature, salinity). The hatchling is an amictic female, which restarts the cycle.

```mermaid
flowchart TD
    A["Resting egg: diploid, diapausing"] -->|"hatching cue: light, temperature, salinity"| B["Amictic female: diploid"]
    B -->|"ameiotic parthenogenesis"| C["Diploid subitaneous eggs"]
    C --> B
    B -->|"crowding or mixis cue acts on mother"| D["Mictic female: diploid"]
    D -->|"meiosis, eggs unfertilized"| E["Haploid eggs develop into males"]
    D -->|"meiosis, eggs fertilized"| F["Diploid resting egg"]
    E -->|"sperm transfer"| F
    F --> A
```

**Bdelloidea: obligate asexuality.** No males, hermaphrodites, or meiosis have been observed in bdelloids. Reproduction is by parthenogenesis in which eggs are produced by mitosis. Bdelloids have persisted for tens of millions of years with this system, which has led to them being called an "evolutionary scandal." Research on this question includes:

- The *Adineta vaga* genome has been described as showing a degenerate tetraploid structure with no evidence of recent meiotic recombination (Flot et al., 2013).
- Bdelloid genomes contain an unusually large proportion of genes of apparently foreign (non-metazoan) origin acquired by horizontal gene transfer. Reported figures are roughly 8–10% of genes in some species, but the estimate depends on the species and the method used.
- Desiccation and rehydration are hypothesized to promote DNA damage and repair, and to facilitate uptake of foreign DNA [Inference: causal links are still being tested].

**Seisonidea.** Seisonids are sexual, with both sexes present and no parthenogenetic phase.

#### Anhydrobiosis

Bdelloids can enter a dormant, dehydrated state called a **tun**. They contract the body, retract the head, and lose most of their water. In this state they tolerate desiccation, extreme temperatures, and levels of ionizing radiation that are lethal to most animals. Reported survival of dried bdelloids spans years. A 2021 study reported revival of bdelloids from Siberian permafrost dated to roughly 24,000 years old (Shmakova et al., 2021). Anhydrobiosis differs from the resting-egg strategy of monogononts, in which the adult does not survive drying and the diapausing egg does.

#### Ecology and Applications

- **Trophic role.** Most rotifers are microphagous grazers on bacteria, algae, and protozoa. Some, such as *Asplanchna*, are raptorial predators. Rotifers form a major link between the microbial loop and larger zooplankton and fish larvae.
- **Population dynamics.** Their short generation times (often 1–3 days under favorable conditions) and high fecundity make rotifers r-strategists that can bloom rapidly.
- **Aquaculture.** *Brachionus plicatilis* and related species are the standard live feed for first-feeding marine fish larvae. Because rotifers are naturally low in highly unsaturated fatty acids, they are usually "enriched" with DHA/EPA-rich emulsions or algae before use.
- **Ecotoxicology.** *Brachionus calyciflorus* and *B. plicatilis* are used in standardized acute and chronic toxicity tests (for example, tests built around commercial dormant-egg kits, and guidance such as ISO 20666).
- **Bioindication.** Rotifer species composition shifts with trophic state. Some *Brachionus* species are associated with eutrophic waters, and others with oligotrophic or acidic waters [Inference: associations are region- and context-dependent].

**Key Points**

- The mastax and trophi are the diagnostic feature of Rotifera, and trophi type informs species identification and feeding mode.
- Monogononts use cyclical parthenogenesis with resting eggs, and bdelloids are obligately asexual with anhydrobiotic adults.
- Rotifers have a pseudocoelom, protonephridia, and no circulatory system.

---

### Lophophorates

#### The Lophophore

The **lophophore** is a feeding organ composed of ciliated tentacles borne on an extension of the body wall around the mouth. It is supported by a hydrostatic coelomic space (the mesocoel) and, in some groups, by skeletal elements. Its functions are:

- **Suspension feeding.** Lateral cilia drive water between the tentacles. Frontal and laterofrontal cilia capture particles and move them toward the mouth. Details of the capture mechanism vary among groups.
- **Gas exchange.** The thin, richly vascularized (or coelom-lined) tentacle surface exchanges gases with the surrounding water.
- **Brooding or sensory function** in some groups.

Lophophore shapes include circular (trocholophe), horseshoe-shaped (schizolophe or ptycholophe), and spirally coiled (spirolophe). The shape varies among groups and during development.

**Coelomic organization.** Lophophorates are traditionally described as having a trimeric (tripartite) coelom:

| Region | Coelomic compartment | Associated structure |
| --- | --- | --- |
| Anterior | Protocoel | Epistome (a flap over the mouth) |
| Middle | Mesocoel | Lophophore tentacles |
| Posterior | Metacoel | Trunk |

The protocoel is reduced or absent in some groups, and homology of the compartments across phyla is debated.

**Embryology.** Historically, features such as radial cleavage and enterocoelic coelom formation (in brachiopods) led to speculation about affinities with deuterostomes. Molecular phylogenetics (beginning with 18S rDNA studies in the mid-1990s) placed lophophorates in Lophotrochozoa. Blastopore fate is variable and debated among lophophorate groups.

#### Phoronida (Horseshoe Worms)

Phoronids are worm-like animals with a long, unsegmented trunk. About a dozen species are recognized, in two genera (*Phoronis* and *Phoronopsis*).

- **Habit.** They live in a self-secreted chitinous tube, often with sand grains attached. Tubes are buried in sediment, attached to hard substrates, or (in *Phoronis ovalis*) bored into mollusc shells. Body length ranges from a few millimeters to a few tens of centimeters.
- **Gut.** The gut is U-shaped with the anus opening outside the lophophore, near its base.
- **Circulation.** The circulatory system is closed. Hemoglobin is carried in nucleated blood cells.
- **Excretion.** A single pair of metanephridia doubles as gonoducts.
- **Nervous system.** A single giant nerve fiber lies on one side of the body.
- **Reproduction.** Most are hermaphrodites, though some are dioecious. Asexual reproduction by budding or transverse fission occurs in some species. Fertilized eggs of some species are brooded in the lophophoral region.
- **Larva.** The planktonic **actinotroch** larva feeds on phytoplankton. Metamorphosis is rapid, even sudden: a ventral body sac everts and pulls the gut into the adult U-shaped configuration.

#### Brachiopoda (Lamp Shells)

Brachiopods have two calcareous or phosphatic shell valves enclosing a large lophophore. About 400 living species are known, whereas well over 10,000 fossil species have been described, making them far more diverse in the Paleozoic than today.

**Shell orientation.** Brachiopod valves are **dorsal** and **ventral**, and a plane of symmetry passes through both valves. In contrast, bivalve molluscs have **left** and **right** valves, with a plane of symmetry running between them.

**Subphyla and key traits:**

| Subphylum | Shell composition | Hinge | Representative |
| --- | --- | --- | --- |
| **Linguliformea** | Calcium phosphate with chitin | Inarticulate (no teeth and sockets) | *Lingula*, *Glottidia* |
| **Craniiformea** | Calcite | Inarticulate | *Novocrania* |
| **Rhynchonelliformea** | Low-Mg calcite | Articulate (teeth and sockets) | Terebratulids, rhynchonellids |

- **Attachment.** Most attach to the substrate with a fleshy **pedicle** from the ventral valve. *Lingula* uses its pedicle to anchor in a burrow, and craniiforms cement the ventral valve to hard surfaces.
- **Musculature.** Adductor muscles close the valves. Diductor muscles open the valves in articulates.
- **Lophophore support.** Articulates may carry calcareous supports (brachidia, such as loops or spirals) for the lophophore. The lophophore is typically large and may be coiled.
- **Mantle.** Mantle lobes secrete the shell. The mantle edge bears setae, which have a sensory role.
- **Gut.** The gut is blind in articulates (no anus) and ends in an anus in inarticulates.
- **Circulation.** The circulatory system is open, with a contractile heart dorsal to the gut. One or two pairs of metanephridia are present.
- **Reproduction.** Most species are dioecious with external fertilization. Larvae may be lecithotrophic (the **lobate larva** of rhynchonelliforms) or planktotrophic (linguliform larvae can spend weeks in the plankton).
- **Geologic record.** Brachiopods appear in the Cambrian, dominated Paleozoic marine benthos, and declined sharply in the end-Permian mass extinction (about 252 million years ago). A classic narrative has bivalves replacing brachiopods after the extinction, but this account has been revised and is debated.
- **Paleo-proxies.** Low-Mg calcite shells are relatively resistant to diagenesis. They are used for isotope ($\delta^{18}O$, $\delta^{13}C$) and trace-element studies of past oceans, with caveats about vital effects.
- ***Lingula*.** *Lingula*-like fossils extend back to the Paleozoic. The "living fossil" label applies to general shell morphology, not to a lack of evolutionary change.

#### Bryozoa (Ectoprocta, Moss Animals)

Bryozoans are colonial, mostly sessile animals. Over 6,000 living species are known, most of them marine.

**Zooid structure.** A colony consists of many tiny zooids (typically about 0.5 mm). Each zooid has two parts:

- The **cystid**, which is the body wall and skeleton.
- The **polypide**, which comprises the lophophore, gut, retractor muscles, and nerve ganglion. Retractor muscles pull the lophophore into the cystid, and hydrostatic pressure from body-wall muscles pushes it out.

Bryozoans have no circulatory or excretory organs in most species. Nutrients move between zooids through the coelom and via a funicular system.

**Gut and name.** The gut is U-shaped with the anus opening **outside** the lophophore, which gives the name Ectoprocta ("outside anus").

**Zooid polymorphism.** Many colonies contain specialized zooids:

- **Autozooids** feed and maintain the colony.
- **Avicularia** are modified zooids with a hinged "beak" that defend against settling larvae and fouling.
- **Vibracula** are bristle-like zooids that sweep debris.
- **Kenozooids** form stolons or supporting structures.
- **Gonozooids and ovicells** are used for brooding.

**Classes:**

| Class | Habitat | Skeleton | Notes |
| --- | --- | --- | --- |
| **Stenolaemata** (Cyclostomata) | Marine | Calcified, tubular zooids | Common in the fossil record |
| **Gymnolaemata** | Mostly marine; some brackish | Calcified (Cheilostomata) or uncalcified (Ctenostomata) | Cheilostomes comprise most living species |
| **Phylactolaemata** | Fresh water | Chitinous or gelatinous | Horseshoe-shaped lophophore; epistome present; produce **statoblasts** |

**Statoblasts** are dormant, chitin-encased bud capsules produced by phylactolaemates. They resist freezing and drying and can be dispersed by water currents or animals. Examples include *Plumatella*, *Pectinatella magnifica* (gelatinous colonies), and *Cristatella mucedo* (a motile colony).

**Larvae and colony founding.** Larvae settle and metamorphose into an **ancestrula**, the founding zooid. The colony then grows by asexual budding. Gymnolaemates may have planktotrophic cyphonautes larvae or non-feeding larvae.

**Ecology and human relevance:**

- Bryozoans are significant biofouling organisms (for example, *Bugula* and *Membranipora*). *Membranipora membranacea* forms encrusting colonies on kelp blades and is considered invasive in some regions.
- *Bugula neritina* hosts a symbiotic bacterium reported to produce **bryostatins**, polyketide compounds that have been studied as drug candidates in cancer and neurological research.
- Fossil bryozoans, particularly from the Ordovician onward, are important reef-associated and biostratigraphic fossils. Cambrian bryozoan records are uncertain.

#### Entoprocta (Kamptozoa): A Non-Lophophorate Look-Alike

Entoprocts are small (typically 0.1–5 mm), mostly marine, goblet-shaped animals on a stalk.

- They bear a crown of ciliated tentacles that curls inward when contracted, which gives the name Kamptozoa ("bent animals").
- The **anus opens inside the tentacle ring** (Entoprocta, "inside anus"). This contrasts with Ectoprocta (bryozoans), where it opens outside.
- Their body cavity is filled with mesenchyme rather than a true coelom, so they lack a lophophoral coelom and are not true lophophorates.
- About 190 species are known, including solitary forms (Loxosomatidae) and colonial forms. *Urnatella gracilis* is a freshwater colonial species.
- Their larvae are trochophore-like.

---

### Comparative Summary

| Feature | Rotifera | Phoronida | Brachiopoda | Bryozoa | Entoprocta |
| --- | --- | --- | --- | --- | --- |
| Approx. size | 0.05–2 mm | mm to tens of cm | ~1–10 cm (living) | Zooids ~0.5 mm; colonies mm to cm or more | 0.1–5 mm |
| Approx. species | ~2,000 | ~dozen | ~400 living | >6,000 living | ~190 |
| Habit | Solitary; some colonial | Tube-dwelling | Bivalved, often attached | Colonial, sessile | Stalked, solitary or colonial |
| Feeding organ | Corona | Lophophore | Lophophore | Lophophore | Tentacle crown (not a lophophore) |
| Body cavity | Pseudocoelom | Coelom (trimeric) | Coelom (trimeric) | Coelom | Mesenchyme-filled |
| Gut | Complete (with mastax) | U-shaped; anus outside crown | Blind (articulates) or with anus (inarticulates) | U-shaped; anus outside crown | U-shaped; anus inside crown |
| Circulation | None | Closed (hemoglobin) | Open | None (coelomic transport) | None |
| Excretion | Protonephridia | Metanephridia | Metanephridia | Usually none | Protonephridia |
| Reproduction | Parthenogenesis (bdelloid, monogonont) or sexual | Sexual; some asexual | Mostly dioecious | Sexual and asexual budding | Sexual and asexual budding |
| Typical larva | Direct development | Actinotroch | Lobate or planktotrophic | Cyphonautes or coronate | Trochophore-like |

---

### Quantitative Methods

#### Population Growth Rate

Under exponential growth, the per-capita rate of increase $r$ is estimated from two census counts:

$$N_t = N_0 e^{rt}, \qquad r = \frac{\ln N_t - \ln N_0}{t}, \qquad t_d = \frac{\ln 2}{r}$$

**Example:** A *Brachionus* culture grows from $N_0 = 10$ individuals/mL to $N_t = 160$ individuals/mL in 3 days. Then:

$$r = \frac{\ln 16}{3} \approx 0.924\ \text{d}^{-1}, \qquad t_d = \frac{\ln 2}{0.924} \approx 0.75\ \text{d}$$

This holds only while growth is unconstrained by food, space, or waste accumulation.

#### Life-Table Demography

For age-structured data, the intrinsic rate of increase satisfies the **Euler–Lotka equation**:

$$\sum_{x} e^{-rx}\, l_x\, m_x = 1$$

where $l_x$ is the fraction surviving to age $x$ and $m_x$ is the mean number of female offspring per female at age $x$. The net reproductive rate is $R_0 = \sum l_x m_x$, and generation time is approximately $T \approx \ln R_0 / r$.

**Example** (illustrative values, not measured data):

```python
import math

x  = [1, 2, 3, 4, 5, 6, 7]
lx = [1.0, 0.98, 0.95, 0.90, 0.80, 0.60, 0.30]
mx = [0.0, 2.0, 3.0, 2.5, 2.0, 1.0, 0.5]

R0 = sum(l * m for l, m in zip(lx, mx))
f = lambda r: sum(math.exp(-r * xi) * l * m for xi, l, m in zip(x, lx, mx)) - 1

lo, hi = 0.0, 3.0
for _ in range(100):          # bisection solve for r
    mid = (lo + hi) / 2
    if f(mid) > 0:
        lo = mid
    else:
        hi = mid
r = (lo + hi) / 2
T = math.log(R0) / r
print(f"R0={R0:.3f} r={r:.4f} lambda={math.exp(r):.4f} T={T:.3f} Td={math.log(2)/r:.3f}")
```

**Output**



```
R0=9.410 r=0.7098 lambda=2.0335 T=3.158 Td=0.977
```

This corresponds to a finite rate of increase of about 2.03 per day, a generation time of about 3.2 days, and a doubling time of about 1 day.

#### Clearance Rate of Suspension Feeders

For rotifers, bryozoans, or other lophophore feeders in a closed vessel, the clearance rate $F$ (volume of water cleared of particles per animal per unit time) is commonly estimated as:

$$F = \frac{V}{n\,t}\ln\frac{C_0}{C_t}$$

where $V$ is the volume, $n$ is the number of animals, $t$ is the elapsed time, and $C_0$ and $C_t$ are the initial and final particle concentrations. This assumes a well-mixed vessel and no particle growth or settling, so control vessels without animals are used to correct for these.

**Example:** $V = 10$ mL, $n = 50$ animals, $t = 1$ h, $C_0 = 1.0 \times 10^{5}$ cells/mL, and $C_t = 8.0 \times 10^{4}$ cells/mL:

$$F = \frac{10}{50 \times 1}\ln(1.25) = 0.2 \times 0.2231 \approx 0.0446\ \text{mL animal}^{-1}\ \text{h}^{-1} \approx 44.6\ \mu\text{L animal}^{-1}\ \text{h}^{-1}$$



---

### Practical Methods

#### Collecting and Observing

- **Rotifers.** Collect with a fine plankton net (about 20–50 µm mesh) or from moss or sediment rinsed into water. Observe live on a depression slide under a compound microscope. A drop of narcotizing agent (for example, bupivacaine) can slow swimming for viewing the corona and mastax. Protocols and effective concentrations vary by species.
- **Trophi preparation.** Dissolve soft tissue with dilute sodium hypochlorite (bleach) on a slide, then examine the isolated trophi under high magnification. This is a standard identification step.
- **Bryozoans.** Lophophores are often retracted after disturbance, so allow time for relaxation. Relaxants such as menthol or magnesium chloride can be used before fixation to keep zooids extended.
- **Brachiopods and phoronids.** For burrowing or tube-dwelling forms, hand-collect with sediment cores. Preserve in ethanol or buffered formalin as appropriate to the downstream analysis.

#### Culturing *Brachionus*

Typical conditions for *B. plicatilis* culture are shown below. Actual optima vary by strain and species complex.

- Salinity roughly 10–25 ppt, temperature around 20–28 °C.
- Feed with the microalga *Nannochloropsis* or similar at a controlled density.
- Aerate gently, and harvest regularly to avoid crashes from ammonia buildup.
- Crashes typically follow overcrowding, so monitor density.

---

### Common Misconceptions

- **The "wheels" of rotifers do not rotate.** The effect is produced by a metachronal wave of ciliary beating.
- **Bryozoans are not corals or plants.** They are lophophorate animals, and each zooid is a complete animal with its own gut.
- **Brachiopods are not molluscs.** Their valves are dorsal and ventral, and the lophophore and coelomic organization differ fundamentally from those of molluscs.
- **Entoprocts are not bryozoans.** They are distinguished by anus position inside the tentacle ring and by lacking a true coelom.
- **"Lophophorata" is not a well-supported clade.** The term describes a shared feeding structure, and phylogenetic relationships among the groups remain debated.

---

**Conclusion**

Rotifers and lophophorates illustrate how small body size, ciliary feeding, and diverse reproductive strategies produce ecological success. Rotifers rely on a compact, eutelic body with a mastax, a pseudocoelom, and highly flexible reproduction, ranging from cyclical parthenogenesis to obligate asexuality with anhydrobiosis. Lophophorates (phoronids, brachiopods, bryozoans) use a coelom-supported tentacle crown for suspension feeding and gas exchange. Each group has diversified through different life habits: tube-dwelling worms, bivalved shelled animals with a rich fossil record, and modular colonies with specialized zooids. Their phylogenetic relationships remain an active area of research.

**Related Topics**

- Spiralia and Lophotrochozoa phylogenomics
- Gnathifera: Gnathostomulida, Micrognathozoa, and Acanthocephala
- Anhydrobiosis and DNA repair mechanisms in bdelloid rotifers
- Horizontal gene transfer in metazoans
- Zooplankton ecology and the microbial loop
- Live feed production in marine fish aquaculture
- Brachiopod paleobiology and the end-Permian extinction
- Bryozoan colony integration and zooid polymorphism
- Marine biofouling and invasive epibionts
- Cycliophora, Nemertea, and other lophotrochozoan phyla
- Trochophore and other larval types in Spiralia
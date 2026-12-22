## Pollination Mechanisms


### Overview

**Pollination** is the transfer of pollen from an anther (or male cone) to a receptive stigma (or ovule micropyle in gymnosperms). It precedes **fertilization**, the fusion of gametes, which occurs only after the pollen grain germinates and the pollen tube delivers sperm cells to the female gametophyte. Pollination is therefore a transport and recognition problem: plants are rooted, so they rely on external agents (wind, water, animals) or on internal mechanisms (self-pollination) to bring male gametophytes to female receptive surfaces.

Pollination mechanisms are classified along three axes:

1. **Genetic relationship of donor and recipient:** self-pollination or cross-pollination.
2. **Vector (agent):** abiotic (wind, water) or biotic (insects, birds, bats, other vertebrates).
3. **Floral architecture and timing:** the traits that promote or prevent self-pollination and that match a particular vector (pollination syndromes).

**Key Points**

- **Autogamy** (self-pollination within one flower), **geitonogamy** (between flowers on the same plant), and **xenogamy** (between flowers on different plants) differ in genetic consequences. Only xenogamy is true outcrossing.
- About 87% of flowering plant species are estimated to be animal-pollinated [estimate based on global species surveys; the proportion varies by region and by the method of estimation].
- Floral traits (color, scent, shape, reward, timing) often converge on **pollination syndromes**, but many plants have generalized pollination systems, so syndromes are predictive tendencies, not rules.
- Plants use **temporal separation** (dichogamy), **spatial separation** (herkogamy), **heterostyly**, **dioecy**, and **self-incompatibility** to promote outcrossing.
- Pollen-limited reproduction, inbreeding depression, and pollinator decline make pollination a central topic in ecology, conservation, and agriculture.

---

### Mating Systems and Pollination Types

| Term | Definition | Genetic consequence |
| --- | --- | --- |
| **Autogamy** | Pollen transferred to the stigma of the same flower | Maximum inbreeding |
| **Geitonogamy** | Pollen transferred between different flowers of the same individual | Genetically self, but ecologically cross-pollination (requires a vector) |
| **Xenogamy** | Pollen transferred between flowers on genetically different individuals | Outcrossing, increased heterozygosity |
| **Cleistogamy** | Self-pollination in flowers that never open | Obligate selfing in that flower |
| **Chasmogamy** | Flowers open and allow cross-pollination | Permits outcrossing |

Many plants are **mixed mating**: they produce both chasmogamous and cleistogamous flowers (for example, *Viola* and some grasses), or retain delayed selfing as a **reproductive assurance** mechanism when pollinators are scarce.

#### Costs and Benefits

| Strategy | Benefits | Costs |
| --- | --- | --- |
| **Selfing** | Reproductive assurance, no need for a vector, no mate needed, transmits both gametes of the parent | Inbreeding depression, reduced genetic diversity, accumulation of deleterious alleles |
| **Outcrossing** | Genetic diversity, masking of recessive deleterious alleles, adaptive potential | Requires vector or mate, pollen limitation, resources spent on attraction |

A basic expression for the **outcrossing rate** is

$$t = \frac{\text{number of progeny from outcrossing}}{\text{total number of progeny}}, \qquad s = 1 - t$$

where $s$ is the selfing rate. The **inbreeding coefficient at equilibrium** under partial selfing is approximately

$$F_{eq} = \frac{s}{2 - s}$$

For $s = 0.5$, $F_{eq} = 0.5/1.5 \approx 0.33$. This is an idealized result for a population at mating-system equilibrium, ignoring selection, drift, and biparental inbreeding.

---

### Barriers to Selfing and Mechanisms Promoting Outcrossing

```mermaid
flowchart TD
    A["Mechanisms promoting outcrossing"] --> B["Spatial: herkogamy"]
    A --> C["Temporal: dichogamy"]
    A --> D["Morphological: heterostyly"]
    A --> E["Sexual: monoecy, dioecy"]
    A --> F["Physiological: self-incompatibility"]
    B --> B1["Anther-stigma separation within a flower"]
    C --> C1["Protandry: anthers mature first"]
    C --> C2["Protogyny: stigma matures first"]
    D --> D1["Distyly: pin and thrum"]
    D --> D2["Tristyly"]
    E --> E1["Separate male and female flowers on one plant"]
    E --> E2["Separate male and female plants"]
    F --> F1["Gametophytic SI"]
    F --> F2["Sporophytic SI"]
```

#### Herkogamy

**Herkogamy** is spatial separation of anthers and stigma within a flower, reducing autonomous self-pollination. It can be **approach herkogamy** (stigma positioned above the anthers) or **reverse herkogamy** (anthers above the stigma). Some species show **movement herkogamy**, in which the stigma or stamens move over time and allow delayed selfing if cross-pollination fails.

#### Dichogamy

**Dichogamy** is temporal separation of male and female function in a flower:

- **Protandry:** anthers release pollen before the stigma is receptive (common in Asteraceae, Apiaceae, and Campanulaceae).
- **Protogyny:** the stigma is receptive before pollen is shed (common in Araceae, *Magnolia*, and many Lauraceae).
- **Synchronous dichogamy** in some species involves reciprocal timing among individuals, as in **heterodichogamy** in walnuts (*Juglans*), where two morphs flower in opposite sequences and mate disassortatively.

#### Heterostyly

**Heterostyly** is a polymorphism of style and anther positions.

| Type | Morphs | Description |
| --- | --- | --- |
| **Distyly** | Pin (long-styled, L) and thrum (short-styled, S) | Pin has a long style and low anthers, thrum has a short style and high anthers. Pollen transfer is most efficient between the same height organs of different morphs (**legitimate pollination**). |
| **Tristyly** | Long, mid, short | Three morphs with anthers at two levels in each morph (for example, *Lythrum salicaria*) |

In *Primula*, distyly is controlled by a **supergene**, the *S*-locus, containing several linked genes. In *Primula veris*, genes at this locus include *CYP734A50* (which inactivates brassinosteroids and controls style length) and genes affecting anther position and pollen incompatibility. The genetic basis varies between lineages with independent origins of distyly [mechanisms differ among families].

Heterostylous species are usually also **self-incompatible** (with intramorph incompatibility), reinforcing outcrossing.

#### Monoecy and Dioecy

| System | Description | Example |
| --- | --- | --- |
| **Monoecy** | Separate male (staminate) and female (pistillate) flowers on the same plant | Maize, cucumber, oak, birch |
| **Dioecy** | Male and female flowers on separate individual plants | Date palm, willow, kiwifruit, *Cannabis*, holly |
| **Gynodioecy** | Hermaphrodite and female plants coexist | *Thymus*, *Plantago* |
| **Andromonoecy** | Male and hermaphrodite flowers on one plant | Many Apiaceae |
| **Polygamy** | Combination of unisexual and bisexual flowers | Many tropical trees |

Only about 5–6% of angiosperm species are dioecious, but dioecy has evolved independently many times. In some lineages, plant sex is determined by **sex chromosomes** (as in *Silene latifolia* and *Rumex*), and in others by single loci without heteromorphic chromosomes [the genetic architecture differs among species].

#### Self-Incompatibility (SI)

**Self-incompatibility** is a genetically controlled recognition system by which the pistil rejects pollen from the same genotype (or a genotype sharing *S*-alleles), even when the pollen is viable. It is controlled by the multiallelic **S-locus**.

| System | Controlled by | Recognition components | Example |
| --- | --- | --- | --- |
| **Gametophytic SI (GSI), S-RNase type** | Haploid genotype of the pollen | Pistil **S-RNase**; pollen **SLF/SFBB** F-box proteins that detoxify non-self S-RNases | Solanaceae, Rosaceae, Plantaginaceae |
| **GSI, Papaveraceae type** | Haploid genotype of the pollen | Pistil **PrsS** (secreted peptide) and pollen **PrpS** (membrane receptor); self-interaction triggers Ca²⁺ influx and programmed cell death | *Papaver rhoeas* |
| **Sporophytic SI (SSI)** | Diploid genotype of the pollen parent | **SP11/SCR** ligand in pollen coat; **SRK** receptor kinase in stigma papillae; **SLG** glycoprotein | Brassicaceae (such as *Brassica*) |

In SSI, **dominance relationships** among *S*-alleles influence compatibility. In S-RNase GSI, the **collaborative non-self recognition** model describes how multiple SLF proteins together detoxify all non-self S-RNases except the self one.

---

### Self-Pollination Mechanisms

Autogamy is favored when pollinators or mates are unreliable, in colonizing populations, and in ephemeral habitats (Baker's law, the observation that colonizers are often self-compatible).

**Types of autogamy:**

- **Contact (facilitated) selfing:** anthers touch the stigma in the same flower.
- **Delayed selfing:** the corolla closes or stigma and anthers move together late in the flower's life after cross-pollination fails.
- **Cleistogamy:** flowers remain closed and pollen germinates within the anther or on the stigma in the bud (for example, *Viola* species, *Impatiens*, and some orchids and grasses).
- **Autonomous apomixis with pseudogamy** is not self-pollination per se but may need pollen for endosperm.

Examples of mostly selfing crops: wheat, barley, rice, soybean, pea, tomato (domesticated), and common bean. Mendel's pea experiments relied on the self-pollinating habit of *Pisum sativum*, with artificial cross-pollination used to generate hybrids.

---

### Abiotic Pollination

#### Wind Pollination (Anemophily)

About 10% of angiosperms and nearly all conifers are wind pollinated. Anemophily has evolved repeatedly from animal-pollinated ancestors.

**Characteristic traits (the anemophilous syndrome):**

| Trait | Description |
| --- | --- |
| **Flowers** | Small, inconspicuous, reduced or absent perianth, often green or brown, with no nectar or scent |
| **Pollen** | Produced in very large quantities, small (about 15–50 µm), light, dry, smooth and non-sticky |
| **Anthers** | Pendulous on long filaments (grasses) or catkins that shake in the wind |
| **Stigmas** | Large, feathery, or branched to filter pollen from air |
| **Inflorescence position** | Exposed above or outside the leaf canopy; flowering often before leaf emergence in temperate trees |
| **Pollen-ovule ratio** | High, because of large losses |
| **Flowering synchrony** | Often synchronous within a population |

**Examples:** grasses (maize, wheat, rice), sedges, oaks, birches, hazel, walnut, pines, spruces, ragweed, and many other plants.

**Physics of wind pollination.** Pollen grains are carried by airflow and sediment by gravity. The settling velocity of a spherical grain in air at low Reynolds number follows **Stokes' law**:

$$v_s = \frac{2 (\rho_p - \rho_a) g r^2}{9 \mu}$$

where $\rho_p$ is the grain density, $\rho_a$ is the air density, $g$ is gravitational acceleration, $r$ is the grain radius, and $\mu$ is the dynamic viscosity of air. Because $v_s$ scales with $r^2$, small, low-density grains stay airborne longer.

**Example:** For a grain with $r = 12.5\ \mu\text{m}$ (diameter 25 µm), $\rho_p \approx 1000\ \text{kg/m}^3$, $\rho_a \approx 1.2\ \text{kg/m}^3$, $\mu \approx 1.8\times10^{-5}\ \text{Pa·s}$, and $g = 9.81\ \text{m/s}^2$:

$$v_s = \frac{2 \times 999 \times 9.81 \times (12.5\times10^{-6})^2}{9 \times 1.8\times10^{-5}} \approx 0.019\ \text{m/s}$$

**Output:** a settling velocity of roughly 2 cm/s. At this rate a grain released at 10 m height would take about 500 s (≈ 8 min) to fall in still air, and wind and turbulence can extend its transport considerably. Real grains are not perfectly spherical, may be hydrated, and can aggregate, so measured values differ.

**Pollination efficiency.** Wind pollination relies on the probability that a grain reaches a stigma. Because the capture probability is small, plants offset the low efficiency with huge pollen output, and with high flowering density and synchrony. Capture at the stigma is analyzed through **airflow around the stigma and the aerodynamics of the inflorescence** (the **"pollen-catching" efficiency**), and by **impaction, interception, and sedimentation** onto surfaces.

**Pollen-ovule ratio (P/O).** A classic estimate (Cruden, 1977) links the ratio to breeding system. Typical values are roughly 3–10 for cleistogamous plants, about 100 for facultative autogamous plants, and thousands for xenogamous and wind-pollinated plants [values are general ranges, and vary widely].

#### Water Pollination (Hydrophily)

Hydrophily is rare, occurring in about 2% of aquatic angiosperms or fewer, mainly in monocots (such as Hydrocharitaceae, Zosteraceae, Potamogetonaceae, and Cymodoceaceae).

| Type | Description | Example |
| --- | --- | --- |
| **Surface hydrophily** | Pollen or male flowers float on the water surface | *Vallisneria* (male flowers detach and float to female flowers), *Elodea* |
| **Submarine hydrophily** | Pollen released and transported underwater | Seagrasses (*Zostera*, *Posidonia*, *Thalassia*) |

Submarine pollen is often **filamentous** (thread-like) with no exine and with a high chance of contacting stigmas, an adaptation that increases collision with thin, thread-like stigmas. In *Zostera*, pollen is long and filamentous, and aggregates in strands.

---

### Biotic Pollination

Animal pollination (**zoophily**) involves pollen transport on animals' bodies, and it depends on a **reward** (nectar, pollen, oils, resins, scent compounds, brood sites, or shelter) or on **deception**.

#### Pollination Syndromes

A **pollination syndrome** is a suite of floral traits associated with attraction and use of a specific pollinator group. Syndromes are hypotheses of convergent evolution, and many plants are visited by multiple pollinator types, so field observation is required.

| Syndrome | Vector | Color and visual cues | Scent | Reward | Floral form | Example |
| --- | --- | --- | --- | --- | --- | --- |
| **Melittophily** | Bees | Blue, yellow, UV patterns, nectar guides | Mild, sweet | Nectar and pollen | Zygomorphic or actinomorphic with landing platform | *Salvia*, *Antirrhinum*, clover |
| **Cantharophily** | Beetles | Dull white, cream, green | Strong fruity, spicy, or fermenting | Pollen, floral tissue | Large, bowl-shaped, open | *Magnolia*, *Calycanthus* |
| **Myophily** | Flies | Dull, brown, purple | Carrion or fecal (sapromyophily) | Brood site or deception | Flat or trapping | *Rafflesia*, *Amorphophallus* |
| **Psychophily** | Butterflies | Bright red, orange, pink | Light | Nectar | Landing platform with long, narrow tube | *Buddleja*, *Lantana* |
| **Phalaenophily** | Moths | White or pale | Strong, sweet, nocturnal | Abundant nectar | Long tube, nocturnal opening | *Nicotiana*, *Oenothera*, *Yucca* |
| **Ornithophily** | Birds | Red, orange, yellow | Usually none | Dilute nectar in large volumes | Tubular or brush-like, sturdy | *Fuchsia*, *Aloe*, *Erythrina* |
| **Chiropterophily** | Bats | Dull white or green | Musty, fermenting | Abundant nectar, pollen | Large, robust, open at night | *Agave*, *Ceiba*, baobab |
| **Sapromyiophily** | Carrion flies | Dark red, brown | Rotting flesh | Deception | Trap or chamber | *Stapelia*, *Aristolochia* |

#### Floral Signals and Sensory Biology

**Visual signals:**

- **Color:** bees see ultraviolet, blue, and green but have low sensitivity to long-wavelength red. Birds see red well. Flower colors are interpreted in the visual system of the pollinator and not the human eye.
- **Nectar guides:** UV-absorbing patterns toward the flower center, visible to bees.
- **Floral shape and symmetry:** zygomorphic (bilaterally symmetric) flowers are linked with specialized pollinator interactions and precise pollen placement.
- **Temperature and iridescence:** some flowers provide thermal rewards (for example, thermogenic aroids) or iridescent cuticle patterns.

**Olfactory signals:** floral scent is a complex blend of volatile terpenoids, benzenoids and phenylpropanoids, fatty acid derivatives, and nitrogen- or sulfur-containing compounds. Moth- and bat-pollinated flowers often emit scent at night.

**Tactile and electric cues:** conical epidermal cells on petals give grip to bees. Flowers have weak electric fields detectable by bumblebees [findings are species- and condition-dependent].

**Rewards and costs:**

| Reward | Composition | Use by visitors |
| --- | --- | --- |
| **Nectar** | Sugar solution (sucrose, glucose, fructose; typically 10–60% sugar concentration), amino acids, and secondary compounds | Energy |
| **Pollen** | Protein, lipid, and starch | Protein source for bees |
| **Floral oils** | Lipids (such as free fatty acids and diacetylglycerols) | Larval food and nest lining for oil-collecting bees |
| **Resins** | Terpenoid-rich | Nest material |
| **Brood sites** | Fig inflorescences, *Yucca* ovaries | Obligate mutualisms |

#### Specialized Pollination Interactions

- **Fig and fig wasp mutualism:** each *Ficus* species is typically pollinated by its own species of **agaonid wasp**. Female wasps enter the enclosed inflorescence (syconium), pollinate the flowers, and lay eggs in some ovules. Wasp larvae feed on the galled ovules, and emerging wasps carry pollen to new figs. The relationship shows strong host specificity, although cryptic species and exceptions (such as one fig pollinated by more than one wasp) are known.
- **Yucca and yucca moth:** female *Tegeticula* moths actively collect pollen, deposit it on the stigma, and lay eggs in the ovary, and the larvae consume some seeds.
- **Orchids:** pollen is packaged in **pollinia** (cohesive pollen masses) attached to the pollinator by a sticky pad (viscidium). Some orchids offer no reward and rely on **deception**.
- **Buzz pollination (sonication):** bees (such as bumblebees) grasp poricidal anthers and vibrate their flight muscles to eject pollen. This is common in *Solanum* (tomato, eggplant), *Dodecatheon*, and *Vaccinium*.

#### Deceptive Pollination

| Type | Mimicry | Example |
| --- | --- | --- |
| **Sexual deception** | Flowers mimic female insects in shape, scent, and texture, and males attempt copulation | *Ophrys* (bee orchids), *Chiloglottis*, *Drakaea* |
| **Food deception** | Flowers mimic rewarding species without providing nectar | *Orchis* and *Dactylorhiza* |
| **Brood-site deception** | Flowers resemble oviposition sites (carrion, dung, fungi) | *Aristolochia*, *Arum*, *Stapelia* |
| **Shelter mimicry** | Flowers provide a place for insects to rest or warm up | Some Araceae |

Sexual deception is often mediated by **blends of semiochemicals** that mimic female sex pheromones, such as alkenes and hydroxy-ketones in *Ophrys*. Pollinators of such systems are typically males of one or a few insect species, producing strong reproductive isolation among orchid species.

#### Specialization and Generalization

Pollination systems range from highly specialized (one plant species to one pollinator species, as in fig–wasp pairs) to highly generalized (many plant species share many pollinators). Real networks are typically **nested**, with specialist plants visited by subsets of the pollinators that visit generalist plants. This structure is thought to promote community stability [debated in the literature].

---

### Pollen Transfer Efficiency and Pollinator Behavior

#### Pollen Transfer and Loss

Only a small fraction of pollen produced reaches a conspecific stigma. Pollen is lost to grooming, to deposition on non-conspecific stigmas, to non-target body parts, and to the environment. Plants reduce losses with:

- **Pollen packaging:** in orchids (pollinia), milkweeds (pollinaria), and Mimosoideae (polyads).
- **Precise placement:** anthers positioned to touch a particular body region of the visitor (nototribic placement on the back, sternotribic on the belly), reducing interference between male and female function.
- **Staged pollen presentation:** limited pollen release over time so multiple visitors carry some.
- **Secondary pollen presentation:** pollen deposited on a style or other organ for presentation (Campanulaceae, Asteraceae).

#### Pollen Carryover

A simple model for the **pollen deposition curve** assumes deposition on successive flowers declines geometrically:

$$D_n = D_1 \cdot r^{\,n-1}$$

where $D_n$ is the number of grains deposited on the $n$th flower visited after loading, $D_1$ is the number on the first, and $0<r<1$ is the carryover (retention) coefficient. The total expected deposition on a sequence of $N$ flowers is

$$\sum_{n=1}^{N} D_n = D_1 \cdot \frac{1 - r^{N}}{1 - r}$$

**Example:** With $D_1 = 200$ grains and $r = 0.8$, the second flower receives 160, the third 128, and the tenth about $200 \times 0.8^{9} \approx 26.8$ grains. Total deposition over ten flowers is $200 \times \frac{1 - 0.8^{10}}{0.2} \approx 200 \times 4.46 \approx 892$ grains. Real deposition curves are often more heavy-tailed than a single geometric decay, so this is an idealized illustration.

#### Pollinator Foraging Behavior

- **Floral constancy:** individual bees tend to visit a single plant species during a foraging bout, which increases the probability of conspecific pollen transfer.
- **Optimal foraging:** pollinators balance energy gain against travel and handling costs, and often leave a patch when the marginal value of staying falls to the average rate of intake (the **marginal value theorem**).
- **Learning and memory:** bees learn color, scent, and shape associations and optimize routes between flowers.
- **Geitonogamy:** when a pollinator visits many flowers on one large inflorescence or plant, it increases selfing between flowers. This reduces the male fitness of the plant by pollen discounting (loss of outcross pollen).

(svg_diagram) appears in the label of the following illustration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="Arial, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111">Pollination Mechanisms Classification (svg_diagram)</text>
<rect x="290" y="45" width="180" height="40" rx="8" fill="#e8f4e8" stroke="#2e7d32" />
<text x="380" y="70" text-anchor="middle" fill="#111">Pollination</text>
<rect x="80" y="130" width="180" height="40" rx="8" fill="#e3edf9" stroke="#1565c0" />
<text x="170" y="155" text-anchor="middle" fill="#111">Self-pollination</text>
<rect x="500" y="130" width="180" height="40" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="590" y="155" text-anchor="middle" fill="#111">Cross-pollination</text>
<line x1="380" y1="85" x2="380" y2="105" stroke="#333" stroke-width="1.5" />
<line x1="380" y1="105" x2="170" y2="105" stroke="#333" stroke-width="1.5" />
<line x1="170" y1="105" x2="170" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#pm)" />
<line x1="380" y1="105" x2="590" y2="105" stroke="#333" stroke-width="1.5" />
<line x1="590" y1="105" x2="590" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#pm)" />
<rect x="20" y="215" width="140" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="90" y="240" text-anchor="middle" fill="#111">Autogamy</text>
<text x="90" y="257" text-anchor="middle" fill="#111">same flower</text>
<rect x="180" y="215" width="140" height="60" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="250" y="240" text-anchor="middle" fill="#111">Cleistogamy</text>
<text x="250" y="257" text-anchor="middle" fill="#111">closed flowers</text>
<line x1="170" y1="170" x2="170" y2="195" stroke="#333" stroke-width="1.5" />
<line x1="170" y1="195" x2="90" y2="195" stroke="#333" stroke-width="1.5" />
<line x1="90" y1="195" x2="90" y2="215" stroke="#333" stroke-width="1.5" marker-end="url(#pm)" />
<line x1="170" y1="195" x2="250" y2="195" stroke="#333" stroke-width="1.5" />
<line x1="250" y1="195" x2="250" y2="215" stroke="#333" stroke-width="1.5" marker-end="url(#pm)" />
<rect x="360" y="215" width="130" height="60" rx="8" fill="#ffebee" stroke="#c62828" />
<text x="425" y="240" text-anchor="middle" fill="#111">Abiotic vectors</text>
<text x="425" y="257" text-anchor="middle" fill="#111">wind, water</text>
<rect x="620" y="215" width="130" height="60" rx="8" fill="#e0f7fa" stroke="#00838f" />
<text x="685" y="240" text-anchor="middle" fill="#111">Biotic vectors</text>
<text x="685" y="257" text-anchor="middle" fill="#111">animals</text>
<line x1="590" y1="170" x2="590" y2="195" stroke="#333" stroke-width="1.5" />
<line x1="590" y1="195" x2="425" y2="195" stroke="#333" stroke-width="1.5" />
<line x1="425" y1="195" x2="425" y2="215" stroke="#333" stroke-width="1.5" marker-end="url(#pm)" />
<line x1="590" y1="195" x2="685" y2="195" stroke="#333" stroke-width="1.5" />
<line x1="685" y1="195" x2="685" y2="215" stroke="#333" stroke-width="1.5" marker-end="url(#pm)" />

<text x="425" y="305" text-anchor="middle" fill="#111">Anemophily</text>

<text x="425" y="322" text-anchor="middle" fill="#111">Hydrophily</text>

<text x="685" y="305" text-anchor="middle" fill="#111">Bees, beetles, flies</text>

<text x="685" y="322" text-anchor="middle" fill="#111">Butterflies, moths</text>

<text x="685" y="339" text-anchor="middle" fill="#111">Birds, bats</text>

<text x="380" y="380" text-anchor="middle" font-size="11" fill="#555">Outcrossing is promoted by herkogamy, dichogamy, heterostyly, dioecy, and self-incompatibility.</text>

</svg>

---

### Pollen–Stigma Interactions After Pollen Arrival

Arrival of pollen on a stigma is followed by a series of recognition and growth events:

1. **Capture and adhesion:** pollen coat lipids and proteins mediate adhesion, with **dry stigmas** (such as Brassicaceae and Poaceae) showing selective adhesion and **wet stigmas** (such as Solanaceae and Liliaceae) having secretions at the surface.
2. **Hydration:** water moves from the stigma to the pollen grain in a regulated manner, which is a point of control for compatibility (in Brassicaceae, rapid hydration occurs only with compatible pollen).
3. **Germination:** the pollen tube emerges through an aperture.
4. **Penetration of the stigma and growth through the transmitting tract** of the style, aided by pistil-derived guidance molecules.
5. **Delivery of sperm cells** to the embryo sac (see female gametophyte development).

Stigma receptivity is variable and depends on developmental stage, environmental conditions, and pollination history.

#### Pollen Competition and Mate Choice

When pollen load exceeds the number of ovules, pollen tubes compete for fertilization. The male gametophyte expresses many genes, so selection at the haploid stage can improve progeny vigor (**gametophytic selection**). Mixtures of pollen from several donors lead to **male-male competition** and sometimes **cryptic female choice**.

---

### Floral Evolution and Pollinator Shifts

- **Pollinator shifts** (for example, from bees to hummingbirds) are major drivers of floral diversification and speciation. Evidence includes shifts in *Mimulus* (monkeyflowers), where a small number of loci with large effect (such as *YUP*, affecting carotenoid pigment) control traits that differentiate bee- and hummingbird-pollinated species.
- **Transitions to selfing** are common and are often irreversible [Inference: the apparent "dead end" nature of selfing is debated].
- **Reproductive isolation by pollinator** results when different floral morphs attract different vectors and reduce pollen exchange.
- **Evolution of anemophily** is promoted by low pollinator abundance, dense stands, and open habitats.

---

### Ecology and Conservation of Pollination

#### Pollen Limitation

**Pollen limitation** occurs when seed or fruit production is below the plant's resource-limited capacity, because pollen is insufficient in quantity or quality. It is tested by **supplemental hand-pollination experiments**: if seed set increases with added pollen compared with open pollination, the plant is pollen-limited.

A simple index is

$$PL = 1 - \frac{S_{\text{open}}}{S_{\text{supp}}}$$

where $S_{\text{open}}$ is the seed or fruit set under natural pollination and $S_{\text{supp}}$ is seed or fruit set with supplemental pollen. **Example:** if $S_{\text{open}} = 45$ seeds per fruit and $S_{\text{supp}} = 60$, then $PL = 1 - 0.75 = 0.25$, indicating moderate pollen limitation. Results can be confounded by resource limitation, by the timing of the treatment, and by the plant's capacity to reallocate resources.

#### Pollinator Decline

Declines in some wild bees, honey bees, and other pollinators have been linked to several stressors, including habitat loss, pesticides (notably neonicotinoids), parasites and pathogens (such as *Varroa destructor* in honey bees), climate change, and the interaction of these factors. The relative importance of each stressor differs by region and taxon, and is an area of continuing research.

**Phenological mismatch:** climate change may shift flowering time and pollinator activity at different rates, potentially separating plants from pollinators [effects vary among systems].

#### Ecosystem Services

Animal pollination contributes to the yield or quality of a large share of crop species. Estimates suggest that around 75% of leading global food crop types depend at least partly on animal pollination, but these crops account for a smaller fraction (roughly one third) of global crop production by volume, because major staples such as wheat, rice, and maize are wind- or self-pollinated [figures are approximate and based on published syntheses].

---

### Pollination in Agriculture and Horticulture

#### Crop Pollination Systems

| Crop | Mating system or vector | Notes |
| --- | --- | --- |
| **Wheat, barley, rice** | Mainly self-pollinating | Hybrid seed needs male sterility systems |
| **Maize** | Monoecious, wind pollinated, outcrossing | Tassel (male) and ear (female); detasseling is used for hybrid seed production |
| **Rye** | Wind pollinated, self-incompatible in many types | Obligate outcrosser |
| **Soybean, pea, common bean** | Mainly self-pollinating | Insects can add small increases |
| **Tomato** | Self-compatible, buzz pollination benefits fruit set | Bumblebees used in glasshouses |
| **Almond** | Self-incompatible, needs cross-pollinizer cultivars | Honey bees used in orchards |
| **Apple, pear** | Self-incompatible (GSI), insect pollinated | Orchards include pollinizer cultivars |
| **Kiwifruit** | Dioecious | Male vines needed, bees or mechanical pollen application |
| **Date palm** | Dioecious | Hand pollination of female inflorescences is traditional |
| **Cacao** | Pollinated by midges (Ceratopogonidae), highly dependent on small flies | Hand pollination used in some contexts |
| **Vanilla** | Orchid needing specific pollinators | Hand pollination is standard outside native range |
| **Brassica oilseeds** | Mixed, with SI in many cultivated forms | SI used in hybrid production |

#### Managed Pollination

- **Honey bees (*Apis mellifera*)** are rented for orchards, blueberries, and cucurbits.
- **Bumblebees (*Bombus*)** are used in greenhouse tomatoes and peppers because of buzz pollination.
- **Solitary bees** such as mason bees (*Osmia*) are used for early-season orchards.
- **Hand or mechanical pollination** is used in vanilla, date palm, and some fruit crops.
- **Pollinizer planting** and pollenizer-compatible cultivars are used in self-incompatible fruit crops.

#### Controlled Crosses in Breeding

Plant breeders control pollination by:

1. **Emasculation:** removing anthers before they shed pollen (hand emasculation in wheat, tomato, and others).
2. **Bagging** flowers to exclude unwanted pollen.
3. **Hand pollination:** applying pollen from the chosen male parent to the stigma.
4. **Using male sterility** (cytoplasmic, genic, or chemical hybridizing agents) or **self-incompatibility** in the female parent to avoid emasculation.
5. **Isolation distance** or **border rows** to minimize contamination in open-pollinated seed production.

---

### Experimental Methods

- **Pollinator observations and exclusion experiments:** bagging (excluding all visitors), caging, or netting treatments quantify the contribution of different vectors. Comparing open, bagged, and hand-pollinated flowers distinguishes autonomous selfing, vector dependence, and pollen limitation.
- **Pollen load analysis:** pollen collected from insect bodies identifies visited plants (**palynology** and DNA metabarcoding).
- **Pollen tracking:** fluorescent dyes, quantum dots, and genetic markers (paternity assignment with microsatellites or SNPs) track pollen dispersal and gene flow.
- **Pollen viability tests:** staining (Alexander's stain, FDA/fluorochromatic reaction), in vitro germination, and fertilization success.
- **Aerobiology:** volumetric spore traps (such as Hirst-type samplers) record airborne pollen concentrations for allergy forecasting and anemophily studies.
- **Visual modeling:** reflectance spectrophotometry and bee or bird color-vision models quantify how flowers appear to pollinators.
- **Network analysis:** plant-pollinator interaction matrices analyzed for nestedness, modularity, and specialization indices.
- **Wind-tunnel and computational fluid dynamics** studies examine pollen capture and release.

---

### Practical Examples

**Example: Estimating the outcrossing rate**

A population is genotyped with a marker. In 200 progeny from a mother plant, 150 carry a paternal allele absent from the mother (indicating outcrossing), and 50 are consistent with selfing. The apparent outcrossing rate is

$$t = \frac{150}{200} = 0.75, \qquad s = 0.25$$

The expected equilibrium inbreeding coefficient is

$$F_{eq} = \frac{s}{2-s} = \frac{0.25}{1.75} \approx 0.14$$

**Output**

| Quantity | Value |
| --- | --- |
| Outcrossing rate $t$ | 0.75 |
| Selfing rate $s$ | 0.25 |
| Equilibrium $F$ | ≈ 0.14 |

This is an apparent estimate, because selfing might be undercounted when the paternal allele is shared with the mother. Multi-locus estimators correct for this.

**Example: Interpreting a pollination exclusion experiment**

A self-compatible species is tested with four treatments on 20 plants each:

| Treatment | Mean seed set (%) |
| --- | --- |
| Bagged (no vector) | 12 |
| Open pollination | 58 |
| Hand self-pollination (bagged) | 70 |
| Hand cross-pollination (bagged) | 85 |

Interpretation: bagged flowers set seed, so there is some **autonomous selfing** (12%). The hand-selfed treatment reaches 70%, so the plant is **self-compatible**, and the gap between 12% and 70% suggests that autonomous selfing is limited by pollen transfer (herkogamy or lack of a vector). The higher success from cross-pollination than from self-pollination (85% vs 70%) is consistent with **inbreeding depression** or a mild partial barrier to selfing. The difference between open pollination (58%) and hand cross-pollination (85%) indicates **pollen limitation**, with an index of $PL = 1 - 58/85 \approx 0.32$.

**Example: Distyly and legitimate crosses**

In a distylous *Primula* population, crosses are classified as follows.

| Cross (female × male) | Type | Outcome |
| --- | --- | --- |
| Pin × Thrum | Legitimate | Compatible |
| Thrum × Pin | Legitimate | Compatible |
| Pin × Pin | Illegitimate | Reduced or no seed |
| Thrum × Thrum | Illegitimate | Reduced or no seed |

Under random mating with equal morph frequencies, about half of the pollinations between two random individuals would be legitimate. Negative frequency-dependent selection maintains a roughly 1:1 morph ratio at equilibrium.

---

### Common Misconceptions

- **"Pollination and fertilization are the same."** Pollination is the arrival of pollen on the stigma. Fertilization is the fusion of gametes after pollen tube growth.
- **"Self-pollination is always bad."** Selfing provides reproductive assurance and fixes advantageous genotypes, and it is common in many successful species and crops.
- **"Flowers with bright colors are always insect-pollinated."** Hummingbird-pollinated flowers are often red, and some wind-pollinated plants (such as certain *Thalictrum* species) have showy parts. Colors must be interpreted in the pollinator's vision.
- **"Honey bees are the only important pollinators."** Wild bees, flies, beetles, butterflies, moths, birds, bats, and other animals contribute substantially, and many crops are better pollinated by wild bees or other taxa.
- **"All wind-pollinated plants cause hay fever."** Allergy depends on the allergenicity, abundance, and timing of the pollen. Insect-pollinated plants rarely cause allergy because their pollen is sticky and does not travel far in air.
- **"Self-incompatibility means the plant is sterile."** SI plants are fertile with compatible pollen. They only reject pollen with matching *S*-alleles.
- **"Pollinator syndromes are strict rules."** They are probabilistic patterns, and many flowers are visited by multiple pollinator groups.
- **"Pollination ends once pollen lands."** Pollen must adhere, hydrate, germinate, and grow a tube, and each step can be blocked or selective.

---

### Conclusion

Pollination mechanisms move male gametophytes to receptive stigmas through self-pollination, wind, water, and a wide range of animal vectors. Plants balance reproductive assurance against the genetic benefits of outcrossing using herkogamy, dichogamy, heterostyly, unisexual flowers, dioecy, and self-incompatibility. Wind-pollinated plants rely on abundant, light pollen and exposed, feathery stigmas, while animal-pollinated plants use visual, olfactory, and tactile signals and rewards or deception to attract and direct visitors, producing convergent pollination syndromes and, in extreme cases, tight mutualisms such as figs and fig wasps. The efficiency of pollen transfer is shaped by pollen packaging, floral placement, pollinator behavior, and environmental conditions. Understanding these mechanisms underpins crop breeding, managed pollination services, and the conservation of plant–pollinator interactions under habitat loss and climate change.

**Related Topics**

- Flower structure and development
- Gametophyte development (pollen and embryo sac)
- Pollen–pistil interactions and pollen tube guidance
- Self-incompatibility systems and S-locus genetics
- Double fertilization and endosperm development
- Plant–pollinator networks and coevolution
- Floral scent biosynthesis and volatile signaling
- Pollinator decline and conservation
- Hybrid seed production and male sterility
- Apomixis and clonal seed formation
- Pollen allergy and aerobiology
- Fruit and seed set in crop production
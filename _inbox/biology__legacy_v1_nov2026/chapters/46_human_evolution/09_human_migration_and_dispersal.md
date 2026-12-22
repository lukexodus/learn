## Human Migration and Dispersal


### Overview

**Human migration and dispersal** is the geographic spread of hominin populations out of their ancestral ranges and across the continents. It runs from the first movements of *Homo* out of Africa (more than 1.8 million years ago, Ma) to island colonization and historical population movements in the last millennium. The field combines paleoanthropology, archaeology, geochronology, paleoclimatology, population genetics, and ancient DNA analysis.

Terms used throughout:

- **Dispersal**: the expansion of a species' or population's geographic range.
- **Migration**: movement of individuals or groups. When migrants reproduce in a new population, they cause **gene flow**, the transfer of alleles between populations.
- **Founder effect**: loss of genetic diversity when a new population is established by a small number of individuals. A **serial founder effect** is the repeated version of this along a colonization route.
- **Admixture**: interbreeding between populations that were previously genetically differentiated. **Introgression** is admixture between distinct species or lineages (e.g., modern humans and Neanderthals) that leaves a lasting genetic contribution.
- **Demic diffusion**: spread of a technology or lifestyle by the movement of people. **Cultural diffusion** is spread of ideas without substantial population movement.
- **Refugium**: a region where populations persist during unfavorable climate.
- **ka / Ma**: thousand / million years ago. **BP**: years before present, with "present" fixed at 1950 CE by convention. **cal BP**: calibrated radiocarbon years.
- **Marine Isotope Stages (MIS)**: alternating warm (odd-numbered) and cold (even-numbered) global climate stages. Approximate boundaries are MIS 5 (about 130-71 ka), MIS 4 (about 71-57 ka), MIS 3 (about 57-29 ka), and MIS 2 (about 29-14 ka, including the Last Glacial Maximum, LGM, at about 26.5-19 ka).

**Key Points**

- Hominins left Africa multiple times. Several lineages (early *Homo*, *Homo erectus*, ancestors of Neanderthals and Denisovans, and *Homo sapiens*) expanded into Eurasia in separate waves.
- *Homo sapiens* evolved in Africa, with the oldest widely accepted fossils at about 315 ka. Their ancestry was spread across structured populations in Africa, not concentrated in one small region.
- Most non-African ancestry in living people derives from a dispersal of *H. sapiens* at about 70-50 ka. Earlier, smaller dispersals into western Asia and possibly further are documented but contributed little or nothing to most living populations. [Inference]
- Dispersing humans met other hominins and interbred with them. Non-Africans carry roughly 1-2% Neanderthal ancestry, and some Oceanian populations carry several percent Denisovan ancestry.
- Humans reached Sahul (Australia and New Guinea) by crossing open water, the Americas via the Beringian region, and the remote Pacific islands by deliberate ocean voyaging within the last 3,000 years.
- The spread of agriculture and pastoralism after about 11,500 years ago involved large-scale population movement as well as cultural diffusion.
- Dispersal exposed populations to new environments, and several adaptive traits (high altitude tolerance, skin pigmentation, diet-related genes, pathogen resistance) show signs of selection during or after dispersal.

---

### Theoretical Framework

#### Models of Modern Human Origins and Dispersal

| Model | Core claim | Key predictions | Current status |
| --- | --- | --- | --- |
| Recent African Origin ("Out of Africa") | *H. sapiens* arose in Africa and dispersed to the rest of the world | Highest genetic diversity in Africa; non-African diversity is a subset; deep coalescence in Africa | Strongly supported, with modification for admixture |
| Multiregional Evolution (strong form) | Regional populations evolved from *H. erectus* in parallel, linked by gene flow | Deep regional genetic continuity; no distinctly African origin | Not supported by genomic data in its strong form |
| Assimilation model | African origin with substantial interbreeding with archaic groups | Archaic DNA in living people | Partly supported (small fractions of archaic ancestry) |
| Complete replacement | African dispersers replaced archaic humans with no interbreeding | No archaic DNA in living people | Contradicted by Neanderthal and Denisovan introgression |
| African structured-population ("weakly structured stem") models | *H. sapiens* emerged from interconnected, regionally structured African populations | Morphological mosaic in African fossils; deep divergence times among African lineages | Increasingly supported by fossil and genomic modeling |

#### Population Genetic Principles

**Serial founder effect and heterozygosity.** When each stage of a colonization involves a bottleneck, expected heterozygosity $H$ falls with distance $d$ from the origin. Across human populations it declines approximately linearly with distance along plausible colonization routes from East Africa:

$$H(d) \approx H_0 - \beta d$$

Under pure genetic drift in a diploid population of $N_b$ breeding individuals, heterozygosity is retained at $1 - \frac{1}{2N_b}$ per generation. After $k$ sequential founding events, ignoring mutation, population recovery, and gene flow:

$$H_k = H_0\left(1 - \frac{1}{2N_b}\right)^{k}$$

**Wright's fixation index** measures differentiation between subpopulations:

$$F_{ST} = \frac{H_T - H_S}{H_T}$$

where $H_T$ is expected heterozygosity of the total population and $H_S$ the average within subpopulations.

**Isolation by distance.** In a two-dimensional habitat, genetic differentiation increases approximately with the logarithm of geographic distance:

$$\frac{F_{ST}}{1 - F_{ST}} \approx a + b\ln d$$

**Range expansion (Fisher-KPP model).** Population density $n$ at location and time evolves by dispersal (diffusion coefficient $D$) and logistic growth (rate $r$, carrying capacity $K$):

$$\frac{\partial n}{\partial t} = D\nabla^{2}n + r\,n\left(1 - \frac{n}{K}\right)$$

The asymptotic speed of the advancing front is:

$$c = 2\sqrt{rD}$$

This "wave of advance" model has been applied to the Neolithic spread of farming.

**Coalescent theory.** For a diploid population of long-term effective size $N_e$ and per-site mutation rate $\mu$ per generation, expected nucleotide diversity is $\pi = 4N_e\mu$, so $N_e = \pi/(4\mu)$. The expected time to the most recent common ancestor of two sampled gene copies is $E[T_2] = 2N_e$ generations.

**Admixture statistics.** These use allele frequencies at many single-nucleotide polymorphisms (SNPs):

- $f_4(A,B;C,D) = \mathbb{E}[(a-b)(c-d)]$, where lowercase letters are allele frequencies in populations A-D. It is expected to be zero if the four populations are related by a simple tree with no gene flow between the pairs.
- $f_3(C;A,B) = \mathbb{E}[(c-a)(c-b)]$. A significantly negative value indicates that C is admixed between sources related to A and B.
- **D-statistic (ABBA-BABA test)**, using site-pattern counts for four populations (P1, P2, P3, outgroup):

$$D = \frac{n_{ABBA} - n_{BABA}}{n_{ABBA} + n_{BABA}}$$

A value of $D$ significantly different from zero indicates gene flow between P3 and one of P1 or P2.

- **$f_4$-ratio**: dividing one $f_4$ statistic by another, under a suitable population topology, estimates the proportion of a target population's ancestry contributed by a particular source. Results depend on choosing appropriate reference populations.

---

### Chronological Overview

```mermaid
flowchart TD
    A["Africa: Homo sapiens emerges (≥315 ka)"] --> B["Northeast Africa and Levant"]
    B --> C["Arabia and South Asia (southern route)"]
    B --> D["Western Asia and Europe (northern route)"]
    C --> E["Southeast Asia"]
    E --> F["Sunda to Wallacea to Sahul (~65-50 ka)"]
    E --> G["East Asia"]
    D --> H["Europe (~45 ka)"]
    D --> I["Central and Northern Asia"]
    G --> J["Taiwan to Island Southeast Asia to Pacific (Austronesian expansion)"]
    I --> K["Beringia"]
    G --> K
    K --> L["Americas (≥ ~23-15 ka)"]
    J --> M["Remote Oceania (~3 ka) and Polynesia (~1 ka)"]
    A --> N["Holocene movements within Africa (Bantu expansion)"]
    H --> O["Neolithic farmers and steppe pastoralists"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 446" width="920" height="446" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="920" height="446" fill="#ffffff" />
<text x="460" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Approximate Arrival of Homo sapiens in Major Regions (svg_diagram)</text>
<line x1="270.6" y1="64" x2="270.6" y2="382" stroke="#dddddd" />
<line x1="372.2" y1="64" x2="372.2" y2="382" stroke="#dddddd" />
<line x1="473.8" y1="64" x2="473.8" y2="382" stroke="#dddddd" />
<line x1="575.3" y1="64" x2="575.3" y2="382" stroke="#dddddd" />
<line x1="676.9" y1="64" x2="676.9" y2="382" stroke="#dddddd" />
<line x1="778.4" y1="64" x2="778.4" y2="382" stroke="#dddddd" />
<line x1="880" y1="64" x2="880" y2="382" stroke="#dddddd" />
<rect x="826.2" y="64" width="15.2" height="312" fill="#cfe3f3" opacity="0.7" />
<text x="833.8" y="56" text-anchor="middle" fill="#111111">LGM</text>
<line x1="729.7" y1="62" x2="729.7" y2="376" stroke="#555555" stroke-dasharray="5,4" />
<text x="729.7" y="56" text-anchor="middle" fill="#111111">Toba eruption (~74 ka)</text>
<text x="222" y="98" text-anchor="end" fill="#111111">Africa: H. sapiens (≥315 ka)</text>
<rect x="240.2" y="87" width="639.8" height="14" fill="#e0a458" stroke="#555555" />
<circle cx="240.2" cy="94" r="5" fill="#c0392b" />
<text x="222" y="136" text-anchor="end" fill="#111111">Levant (Misliya-1, ~180 ka)</text>
<rect x="514.4" y="125" width="365.6" height="14" fill="#e0a458" stroke="#555555" />
<circle cx="514.4" cy="132" r="5" fill="#c0392b" />
<text x="222" y="174" text-anchor="end" fill="#111111">East Asia (~75 ka, debated)</text>
<rect x="727.7" y="163" width="152.3" height="14" fill="#9a9a9a" stroke="#555555" />
<circle cx="727.7" cy="170" r="5" fill="#c0392b" />
<text x="222" y="212" text-anchor="end" fill="#111111">Sahul (~65 ka, debated)</text>
<rect x="748.0" y="201" width="132.0" height="14" fill="#9a9a9a" stroke="#555555" />
<circle cx="748.0" cy="208" r="5" fill="#c0392b" />
<text x="222" y="250" text-anchor="end" fill="#111111">Europe (~45 ka)</text>
<rect x="788.6" y="239" width="91.4" height="14" fill="#e0a458" stroke="#555555" />
<circle cx="788.6" cy="246" r="5" fill="#c0392b" />
<text x="222" y="288" text-anchor="end" fill="#111111">Americas (~23 ka, debated)</text>
<rect x="833.3" y="277" width="46.7" height="14" fill="#9a9a9a" stroke="#555555" />
<circle cx="833.3" cy="284" r="5" fill="#c0392b" />
<text x="222" y="326" text-anchor="end" fill="#111111">Remote Oceania (~3 ka)</text>
<rect x="873.9" y="315" width="6.1" height="14" fill="#5b7fa6" stroke="#555555" />
<circle cx="873.9" cy="322" r="5" fill="#c0392b" />
<text x="222" y="364" text-anchor="end" fill="#111111">E. Polynesia, NZ (~0.8 ka)</text>
<rect x="878.4" y="353" width="1.6" height="14" fill="#5b7fa6" stroke="#555555" />
<circle cx="878.4" cy="360" r="5" fill="#c0392b" />
<line x1="230" y1="382" x2="880" y2="382" stroke="#111111" stroke-width="2" />
<line x1="270.6" y1="382" x2="270.6" y2="390" stroke="#111111" />
<line x1="372.2" y1="382" x2="372.2" y2="390" stroke="#111111" />
<line x1="473.8" y1="382" x2="473.8" y2="390" stroke="#111111" />
<line x1="575.3" y1="382" x2="575.3" y2="390" stroke="#111111" />
<line x1="676.9" y1="382" x2="676.9" y2="390" stroke="#111111" />
<line x1="778.4" y1="382" x2="778.4" y2="390" stroke="#111111" />
<line x1="880" y1="382" x2="880" y2="390" stroke="#111111" />
<text x="270.6" y="404" text-anchor="middle" fill="#111111">300</text>
<text x="372.2" y="404" text-anchor="middle" fill="#111111">250</text>
<text x="473.8" y="404" text-anchor="middle" fill="#111111">200</text>
<text x="575.3" y="404" text-anchor="middle" fill="#111111">150</text>
<text x="676.9" y="404" text-anchor="middle" fill="#111111">100</text>
<text x="778.4" y="404" text-anchor="middle" fill="#111111">50</text>
<text x="880" y="404" text-anchor="middle" fill="#111111">0</text>
<text x="555" y="422" text-anchor="middle" fill="#111111">Thousands of years ago (ka), linear scale</text>
<text x="555" y="438" text-anchor="middle" fill="#555555">Grey bars mark dates that are debated. Dates are approximate and may be revised.</text>
</svg>

#### Waves of Hominin Dispersal Out of Africa

| Wave | Approx. age | Taxa | Representative evidence |
| --- | --- | --- | --- |
| First dispersal | About 2.1-1.8 Ma | Early *Homo* and *Homo erectus* | Dmanisi (Georgia); Shangchen stone tools (China, reported at about 2.1 Ma, maker unidentified); Java sites |
| Acheulean-associated dispersals | About 1.5-0.8 Ma | *H. erectus* and descendants | Ubeidiya (Israel); Gesher Benot Ya'aqov (Israel); European sites such as Gran Dolina |
| Neanderthal and Denisovan ancestors | About 765-550 ka (divergence estimate from the *sapiens* lineage; estimates vary with mutation-rate assumptions) | Ancestors of Neanderthals and Denisovans | Sima de los Huesos (Spain, about 430 ka, Neanderthal-lineage nuclear DNA) |
| Early *H. sapiens* excursions | About 210-90 ka | *H. sapiens* | Misliya-1, Skhul, Qafzeh (Levant); contested Apidima 1 (Greece); Arabian sites |
| Main *H. sapiens* dispersal | About 70-50 ka (genomic estimates) | *H. sapiens* | Genomes of living non-Africans; ancient genomes from Eurasia; Sahul sites |
| Holocene movements | Last about 11 ka | *H. sapiens* | Farmer, pastoralist, and maritime expansions; back-migrations into Africa |

---

### Early Hominin Dispersals Before *Homo sapiens*

#### Site Summary

| Site / region | Approx. age | Evidence | Significance |
| --- | --- | --- | --- |
| Dmanisi (Georgia) | About 1.85-1.77 Ma | Multiple crania and postcrania; endocranial volumes about 546-730 cm³; Oldowan-like tools | Earliest well-dated hominin fossils outside Africa; small brains and mixed primitive and derived traits |
| Shangchen, Loess Plateau (China) | About 2.1 Ma (reported) | Stone artifacts in dated loess-paleosol sequence | Would predate Dmanisi; no associated hominin fossils |
| Ubeidiya (Israel) | About 1.5-1.2 Ma | Oldowan and early Acheulean tools; fragmentary hominins | Early Levantine Acheulean |
| Sangiran and Mojokerto (Java) | About 1.8-1.5 Ma (dating revised repeatedly) | *H. erectus* | Early Southeast Asian presence |
| Gongwangling, Lantian (China) | About 1.6 Ma | *H. erectus* calvaria | Early East Asian presence |
| Sima del Elefante (Spain) | About 1.2-1.1 Ma | Mandible fragment and tools | Early western European occupation |
| Gran Dolina, Atapuerca (Spain) | About 0.9-0.8 Ma | *Homo antecessor*; cut-marked human bones | Early Pleistocene Europeans |
| Happisburgh (UK) | About 0.95-0.85 Ma | Footprints and flint tools | Hominins at high latitude in cool conditions |
| Flores (Indonesia) | Tools from about 1.0 Ma; small hominin remains at Mata Menge about 700 ka | Stone artifacts and fossils | Hominins crossed deep-water Wallacean barriers |
| Ngandong (Java) | About 117-108 ka (one dating study) | Late *H. erectus* | Possible late persistence of *H. erectus* |

#### Characteristics of the First Dispersals

- **Anatomy.** Dmanisi hominins had small brains (about 550-730 cm³), body mass similar to or lower than later *H. erectus*, and a mixture of primitive features in the skull and limbs. They were already fully committed to terrestrial bipedal walking, which fits long-distance movement. [Inference regarding the relationship between locomotor anatomy and dispersal ability]
- **Technology.** The earliest dispersers used simple flake technologies. Handaxe-based Acheulean tool traditions, associated with later *H. erectus* and descendants, appear in the Levant by about 1.5-1.4 Ma.
- **Ecology.** Expansion tracked open grassland and woodland corridors. Dispersal probably involved meat acquisition from large herbivore carcasses together with plant foods. [Inference]
- **Place of origin of *H. erectus*.** The oldest fossils assigned to the species include African specimens at about 2.0-1.9 Ma, such as Drimolen DNH 134 (South Africa). This supports an African origin, but whether the lineage emerged in Africa or in Asia remains discussed.

#### Insular Hominins in Southeast Asia

- ***Homo floresiensis*** (Liang Bua, Flores): skeletal remains dated to about 100-60 ka and stone artifacts to about 190-50 ka. The species had a small body (about 1 m tall) and a small brain (about 400 cm³). Hominin remains of about 700 ka from Mata Menge on the same island have a similar small size. Their ancestry remains debated: either a very early dispersing hominin (*Homo erectus*-like or older) or a *H. erectus* descendant that underwent island dwarfism. [Inference]
- ***Homo luzonensis*** (Callao Cave, Luzon): teeth and bones dated to at least about 67 ka. Cut-marked rhinoceros bones at Kalinga (Luzon) at about 709 ka indicate that some hominin reached Luzon much earlier. [Inference regarding the hominin responsible]
- These cases show that hominins crossed sea barriers well before modern humans, with the means of crossing (rafting or boats) unknown.

#### Other Late Pleistocene Hominins

- **Neanderthals**: western Eurasian lineage, persisting until about 41-40 ka based on radiocarbon dating of final occupations (estimates have been revised).
- **Denisovans**: known from Denisova Cave (Siberia) and genomes, plus Xiahe (Tibetan Plateau, about 160 ka, identified by ancient proteins). In 2025, studies reported molecular evidence linking the Harbin cranium (about 146 ka) to Denisovans. [Unverified: check against the latest literature]
- ***Homo naledi*** (Rising Star Cave, South Africa): about 335-236 ka. It shows that small-brained hominins coexisted with early *H. sapiens* in Africa.

**Key Points**

- Dispersal capacity did not require a large brain or modern technology.
- Multiple lineages coexisted in Eurasia and Africa for much of the Middle and Late Pleistocene.
- Dating of early sites (especially Java and China) has been revised repeatedly, and ages should be treated as approximate.

---

### Origin of *Homo sapiens* in Africa

#### Key Fossils and Sites

| Site | Approx. age | Notes |
| --- | --- | --- |
| Jebel Irhoud (Morocco) | About 315 ka (±34, thermoluminescence on burnt flint; ESR on teeth gave about 286 ka) | Modern-looking face with an elongated, less globular braincase; Middle Stone Age tools |
| Florisbad (South Africa) | About 260 ka (estimates vary) | Partial cranium with mixed features |
| Omo Kibish 1 (Ethiopia) | At least 233 ka (revised dating) | Early modern-looking cranium |
| Herto (Ethiopia) | About 160-155 ka | Large-brained *H. sapiens* with some archaic features |

**Interpretation.** Modern traits (a globular braincase, a small face, a chin) appear piecemeal across different African regions over more than 100,000 years. This pattern is consistent with the "African structured-population" models in which gene flow among regionally differentiated groups spread the traits. [Inference]

#### Genetic Evidence for an African Origin

- **Diversity gradient.** Genetic diversity is highest in African populations and declines with distance from Africa.
- **Deep population divergence in Africa.** Khoe-San lineages diverge from other human lineages at about 350-260 ka in some genomic analyses. Modeling studies have suggested a weakly structured stem of African populations with ongoing gene flow in the Middle Pleistocene.
- **Uniparental markers.** The most recent common ancestor (MRCA) of human mitochondrial DNA is estimated at about 100-200 ka, and of the Y chromosome at roughly 120-300 ka depending on the sample and on whether rare divergent lineages are included. These are the ancestors of *specific* non-recombining loci, not the "first humans" or the sole ancestors of the population. [Inference regarding precise dates]
- **Population bottleneck proposals.** One 2023 analysis (the FitCoal method) proposed a severe population reduction about 930-813 ka. Other researchers dispute the method and the inference. [Unverified]

---

### Dispersal of *Homo sapiens* Beyond Africa

#### Early and Pre-Main Dispersals

| Site / evidence | Approx. age | Interpretation |
| --- | --- | --- |
| Misliya-1 (Mount Carmel, Israel) | About 194-177 ka | Maxilla with *H. sapiens* traits; Levantine presence by this time |
| Apidima 1 (Greece) | About 210 ka | Partial cranium interpreted by some as *H. sapiens*; classification contested because of incompleteness |
| Skhul and Qafzeh (Israel) | About 120-90 ka | *H. sapiens* with Middle Palaeolithic tools; the later presence of Neanderthals in the Levant suggests that these populations were later displaced or absorbed |
| Al Wusta (Nefud Desert, Saudi Arabia) | About 85 ka | Finger bone attributed to *H. sapiens*; humid phases opened the desert |
| Jebel Faya (UAE), Nubian Complex tools (Oman) | About 125 ka and about 106 ka | Stone tool sites sometimes attributed to *H. sapiens*; makers not confirmed by fossils |
| Fuyan Cave (China) | About 120-80 ka (teeth) | Interpreted as early *H. sapiens*; dating and taxonomic attribution are debated |

Early excursions are generally thought to have occurred during humid, favorable climate windows (see the climate section). Genomes of living non-Africans show little or no contribution from these dispersals, though a small earlier genetic component has been proposed in some Oceanian populations. [Unverified/contested]

#### The Main Dispersal (about 70-50 ka)

- **Genomic signal.** Present-day non-African populations descend largely from a single lineage that diverged from African populations and passed through a reduction in diversity. Estimates of the effective size of the founding population are on the order of a few thousand individuals and vary with the method.
- **Divergence times.** Genomic estimates place the separation of ancestors of Papuans and Aboriginal Australians from other Eurasians at about 72-50 ka, and the split between West and East Eurasian lineages by about 45-40 ka. [Inference regarding precision]
- **Neanderthal admixture.** The shared Neanderthal ancestry in all non-Africans indicates admixture soon after the dispersal left Africa (see the introgression section).
- **Possible archaeological correlates.** In the Levant and Europe, the Initial Upper Palaeolithic (IUP; about 47-43 ka at Bacho Kiro, Bulgaria) and later industries such as the Aurignacian are associated with *H. sapiens*.

#### Routes Out of Africa

| Route | Description | Climate and sea-level context | Evidence |
| --- | --- | --- | --- |
| Northern (Nile corridor and Sinai) | Crossing from northeast Africa into the Levant | Humid phases lowered desert barriers | Misliya, Skhul, Qafzeh |
| Southern (Bab-el-Mandeb) | Crossing the narrow strait at the southern end of the Red Sea, then along the Arabian and South Asian coasts | Low sea level narrowed the strait but did not remove it | Arabian archaeological sites; coastal dispersal models [Inference] |
| Trans-Arabian | Movement across the Arabian interior during wet phases with lakes and rivers | Humid intervals (e.g., within MIS 5) | Nefud Desert finds (Al Wusta) |

The northern and southern routes are not mutually exclusive, and multiple routes may have been used at different times. [Inference]

#### The Toba Hypothesis

The Youngest Toba Tuff eruption (Sumatra) occurred at about 74 ka and was one of the largest eruptions of the Quaternary. The "Toba catastrophe" hypothesis proposed that it caused a global volcanic winter and a human population bottleneck. Archaeological evidence from India (e.g., Jwalapuram) shows continuity of stone tool industries above and below the ash layer, and genetic estimates do not clearly show a bottleneck at that date. The hypothesis is therefore not widely accepted. [Inference regarding overall impact]

---

### Interbreeding with Archaic Humans

#### Evidence and Estimates

| Archaic source | Present in | Approx. proportion (varies by study) | Notes |
| --- | --- | --- | --- |
| Neanderthal | All non-Africans (slightly higher in East Asians than Europeans) | About 1-2% | Admixture dated to roughly 50-45 ka in the most recent ancient-genome analyses; earlier estimates ranged more widely |
| Denisovan | Oceanians (Papuans, Aboriginal Australians), lower levels in mainland East and South Asians | Up to about 4-6% in Papuans; about 0.1-0.2% in mainland Asia | Multiple distinct Denisovan-related source populations have been proposed (at least two or three). |
| Unknown ("ghost") archaic African lineage | West African populations | Several percent in some model-based estimates | Inferred from statistical modeling, not from archaic DNA. [Inference] |
| Modern human into Neanderthal | Neanderthal genomes | Small but detectable | Earlier gene flow from early *H. sapiens* into Neanderthals; dates reported range from about 250 ka to 100 ka. [Inference regarding timing] |

Additional observations:

- **Individual genomes.** Early European and Siberian genomes (Ust'-Ishim at about 45 ka, Zlatý kůň, Bacho Kiro, Ranis) show recent Neanderthal ancestors and longer Neanderthal segments, indicating admixture a few thousand years earlier. The Oase 1 individual (Romania, about 40 ka) had a Neanderthal ancestor only four to six generations back.
- **First-generation hybrid.** Denisova 11 (about 90 ka) was a female whose mother was Neanderthal and father Denisovan, showing that interbreeding occurred directly.
- **Return gene flow.** Neanderthal-derived DNA in African populations (about 0.3% in one analysis) most likely arrived through later back-migration from Eurasia.

#### Adaptive Introgression

- **EPAS1** (Tibetans): a Denisovan-derived haplotype associated with hemoglobin regulation at high altitude. The Xiahe mandible from the Tibetan Plateau shows that Denisovans occupied high-altitude habitats.
- **Immune genes** (e.g., *OAS1*, *TLR1/6/10*, some HLA alleles): archaic variants affecting immune responses.
- **A chromosome 3 haplotype** of Neanderthal origin is associated with increased risk of severe COVID-19, while a protective Neanderthal haplotype on chromosome 12 has also been reported. This illustrates that archaic variants may be beneficial or harmful depending on environment. [Inference regarding evolutionary history]

#### Selection Against Archaic DNA

Archaic ancestry is depleted in some regions (e.g., near *FOXP2* and across the X chromosome), and its frequency declined in early Eurasian history. One interpretation is that archaic variants were mildly deleterious in modern humans and were removed by natural selection. [Inference]

---

### Peopling of Europe and Northern Eurasia

#### Upper Palaeolithic Settlement

- **Early *H. sapiens* in Europe**: Bacho Kiro (Bulgaria, about 46-43.5 ka), Ranis (Germany, about 45 ka), Zlatý kůň (Czechia, about 45 ka). These populations left descendants only in part, and several early lineages left no clear contribution to later Europeans. [Inference]
- **Coexistence with Neanderthals.** Overlap lasted several thousand years. Late Neanderthals persisted until about 41-40 ka.
- **Glacial refugia.** The LGM pushed populations into southern refugia (Iberia, Italy, the Balkans), followed by recolonization of northern areas as ice retreated after about 19 ka.
- **Ancestry sources of later Europeans.** Western Hunter-Gatherers (WHG), Eastern Hunter-Gatherers (EHG), and Caucasus Hunter-Gatherers (CHG) are distinct pre-agricultural genetic groups.

#### Beringia and Northern Asia

- **Ust'-Ishim** (Siberia, about 45 ka) and **Yana RHS** (Arctic Siberia, about 31 ka) show humans in northern high latitudes during the Pleistocene.
- **Mal'ta (MA-1, about 24 ka)** and Yana belong to a group called **Ancient North Eurasians (ANE)**, which contributed to the ancestry of both Europeans and Native Americans.

---

### Peopling of Island Southeast Asia and Sahul

#### Geography

During glacial low sea level (up to about 120 m below present), the continental shelf of Southeast Asia (**Sunda**) and of Australia plus New Guinea (**Sahul**) were exposed. **Wallacea**, the island region between them, remained separated by deep channels at all times. Reaching Sahul required several sea crossings of tens of kilometers, probably with watercraft.

#### Archaeology

| Site | Approx. age | Significance |
| --- | --- | --- |
| Madjedbebe (northern Australia) | About 65 ka (claimed) | Early occupation with ground-edge axes and pigments; interpretation of the oldest layers is debated |
| Warratyi (South Australia) | About 49 ka | Early occupation in the arid interior |
| Lake Mungo (New South Wales) | About 42-40 ka | Human burials, including Mungo Man and Mungo Lady |
| Niah Cave (Borneo) | About 45-40 ka | Early modern human presence on Sunda |
| Tam Pa Ling (Laos) | About 70-46 ka (fossil dates vary by specimen) | Early *H. sapiens* in mainland Southeast Asia |
| Lida Ajer (Sumatra) | About 73-63 ka (teeth) | Early *H. sapiens* in rainforest; interpretation debated |
| Leang Tedongnge (Sulawesi) | About 45 ka | Oldest dated figurative cave art, a warty pig |

#### Genetic Evidence

- Aboriginal Australian and Papuan genomes indicate separation of their ancestors from other Eurasians at about 58 ka (approximate) and from each other later (about 37 ka in one analysis), followed by long local isolation. [Inference regarding exact dates]
- Denisovan ancestry in Oceanians suggests contact with Denisovans before or during dispersal through Island Southeast Asia.
- Remote Pleistocene occupation of Sahul is associated with the disappearance of many large animals (megafauna) around 45-40 ka. The relative roles of human hunting, vegetation change through fire, and climate are debated.

---

### Peopling of the Americas

#### Routes and Timing

The Americas were occupied by populations that originated in Northeast Asia, reaching Beringia, the now-submerged landmass connecting Siberia and Alaska.

| Model or site | Age | Description |
| --- | --- | --- |
| Clovis-first | About 13,050-12,750 cal BP | Older hypothesis that Clovis was the first widespread culture; no longer sufficient |
| Pre-Clovis sites | Monte Verde (Chile) about 14.5 ka; Cooper's Ferry (Idaho) about 16 ka | Pre-Clovis occupation is widely accepted for these sites |
| White Sands footprints (New Mexico) | About 23-21 ka | Human footprints dated using seeds, pollen, and luminescence; the age is supported by multiple methods but discussed |
| Chiquihuite Cave (Mexico) | About 30 ka (claimed) | Stone tools claimed to be older; widely doubted |
| Coastal ("kelp highway") route | After about 17-16 ka | Migration along the Pacific coast of Beringia and North America |
| Ice-free corridor | Viable after about 13-12 ka | Interior route between ice sheets; likely too late for the first arrivals but available to later groups [Inference] |

#### Genomic Findings

- Native American ancestors descend from East Asian-related and ANE-related ancestry. The ANE contribution is substantial (estimates range between roughly 14% and 38%, depending on the analysis).
- Ancestors diverged from East Asians at about 36-25 ka.
- A population isolated in or near Beringia for several thousand years (the **Beringian Standstill hypothesis**) is supported by mitochondrial and genome-wide data. The duration is uncertain. [Inference]
- Ancient genomes include **Upward Sun River** (Alaska, about 11.5 ka; "Ancient Beringian" lineage) and **Anzick-1** (Montana, about 12.6 ka; Clovis-associated child, belonging to the southern Native American branch).
- Northern and southern Native American branches separated by about 17.5-14.6 ka.
- Later arrivals include Paleo-Eskimo populations (about 5,000-4,500 BP) and ancestors of Inuit (Thule culture, about 1,000 CE).

#### Environmental Context

The Laurentide and Cordilleran ice sheets covered much of northern North America at the LGM. The Beringian land bridge was exposed between roughly 30 ka and about 11 ka and supported steppe-tundra vegetation. Large Pleistocene mammal extinctions in the Americas followed human arrival, and the relative contributions of hunting and of climatic change remain debated.

---

### Neolithic and Later Expansions

#### Agriculture and Demic Diffusion

Farming originated at multiple centers beginning about 11,500 years ago in the Fertile Crescent. Ancient DNA shows that the spread of agriculture into Europe involved substantial movement of people from Anatolia, not only transmission of ideas.

| Event | Approx. age | Genetic and archaeological evidence |
| --- | --- | --- |
| Anatolian farmers to the Aegean and Balkans | About 8,500 BP | Genetic similarity of early European farmers to Anatolian Neolithic farmers |
| Linearbandkeramik (LBK) expansion across central Europe | About 7,500 BP | Farmers with Anatolian-related ancestry plus some local hunter-gatherer admixture |
| Mediterranean (Cardial) expansion | About 7,500 BP | Maritime farmer spread along coasts |
| Farming to Britain | About 6,000 BP | Farmers with continental ancestry |
| Yamnaya-related steppe expansion | About 5,000 BP | Large-scale ancestry contribution to Corded Ware and later groups in Europe; associated with the spread of Indo-European languages (a debated linguistic hypothesis) |
| Bell Beaker in Britain | About 4,500 BP | Replacement of roughly 90% of the gene pool within a few centuries in one study |

Present-day Europeans derive their ancestry mainly from three source groups: Western Hunter-Gatherers, Early European Farmers, and steppe pastoralists. Proportions differ by region.

**Lactase persistence.** The ability to digest lactose in adulthood increased in frequency in several pastoralist populations through selection after dairying began. Different variants occur in European and African populations. This is an example of gene-culture coevolution.

#### Africa

- The **Bantu expansion** began about 5,000-4,000 BP in the Nigeria-Cameroon region. Bantu-speaking agriculturalists spread through the Congo rainforest region and into eastern and southern Africa over the following millennia (by about 2,000-1,500 BP in southern Africa), absorbing or displacing local foragers and herders.
- **Back-migration into Africa.** Eurasian-related ancestry entered East Africa by about 3,000 BP. [Inference regarding the source population]
- **African Humid Period.** The Sahara was green from about 14.8 to 5.5 ka, which facilitated movement across the region before desertification.

---

### Pacific and Indian Ocean Settlement

#### Austronesian Expansion

| Stage | Approx. age | Evidence |
| --- | --- | --- |
| Taiwan to the northern Philippines | About 5,000-4,000 BP | Neolithic archaeology; language family distribution ("Out of Taiwan" model) |
| Marianas | About 3,500 BP | Early direct crossing of open ocean |
| Lapita culture in the Bismarck Archipelago | About 3,350-3,250 BP | Distinctive dentate-stamped pottery; the first expansion into Remote Oceania |
| Vanuatu, Fiji, Tonga, Samoa | About 3,000-2,800 BP | Lapita cemetery at Teouma (Vanuatu); ancient DNA from early Lapita individuals shows mainly East Asian-related ancestry, with Papuan-related ancestry arriving later |
| Pause before Eastern Polynesia | About 1,500-2,000 years | Long gap before reaching the more distant islands |
| Society Islands and Eastern Polynesia | About 1,025-1,120 CE (Wilmshurst-style radiocarbon chronologies; revisions continue) | Rapid dispersal over the following centuries |
| Hawai'i, Rapa Nui, Aotearoa (New Zealand) | About 1000-1300 CE | Aotearoa was settled by about 1250-1300 CE |

**Contact with the Americas.** Genomic analysis has indicated Native American ancestry (similar to some Colombian groups) in several Eastern Polynesian populations, with admixture estimated at about 1200 CE. [Inference regarding the mode of contact]

**Navigation.** Polynesian voyagers used double-hulled and outrigger canoes together with wayfinding based on stars, swells, and bird behavior. Boats themselves rarely survive archaeologically.

#### Indian Ocean

Madagascar was settled by Austronesian and Bantu-speaking populations. Genetic analyses show that present-day Malagasy ancestry is a mixture of Southeast Asian-related and East African-related sources, dating to approximately the first millennium CE. [Inference regarding exact timing]

---

### Historical and Recent Migrations

| Movement | Approx. period | Biological and cultural significance |
| --- | --- | --- |
| Viking expansion | About 8th-11th centuries CE | Genetic contributions across the North Atlantic and the British Isles |
| Mongol expansions | 13th century CE | Spread of Central Asian ancestry; some Y-chromosome lineages show elevated frequency across Eurasia (interpretation debated) |
| Trans-Atlantic slave trade | About 1500-1860 CE | Approximately 12.5 million people embarked from Africa and about 10.7 million disembarked, according to the Slave Voyages database; major African contributions to American gene pools |
| European colonization | From 1492 CE | Population collapse among Indigenous Americans, spread of pathogens, extensive admixture in Latin America |
| Modern labor and refugee migrations | 19th century to present | Increased contemporary global admixture |

---

### Climate and Environmental Drivers

| Driver | Effect on dispersal |
| --- | --- |
| Glacial-interglacial cycles | Altered sea level, vegetation, and habitability across latitudes |
| Sea-level lowstands | Exposed continental shelves (Sunda, Sahul, Beringia); at the LGM sea level was about 120 m below present |
| Humid phases in Africa and Arabia | Opened corridors through the Sahara and Arabian deserts (e.g., within MIS 5 and the early Holocene African Humid Period) |
| Ice sheets | Formed barriers to northward and interior movement in North America and Europe at the LGM |
| Volcanism (e.g., Toba) | Possible local catastrophic effects; global impact on human populations is not supported by current evidence |
| Resource distribution and competition | Determined the speed and direction of advance, together with technology |

**Note:** Correlation between climate windows and archaeological dates can be indirect. Dated records are often sparse, and the absence of sites in the fossil record may reflect preservation bias (for example, sites on drowned coasts).

---

### Biological Adaptation During Dispersal

| Selective pressure | Example trait or gene | Populations | Notes |
| --- | --- | --- | --- |
| High altitude | *EPAS1* (Denisovan-derived haplotype), *EGLN1* | Tibetans, Andeans (different genes in different populations) | Convergent adaptation; Andean and Tibetan responses differ |
| Ultraviolet radiation and vitamin D | *SLC24A5*, *SLC45A2*, *KITLG* and other loci | Eurasians | Skin lightening at higher latitudes involved different loci in different regions [Inference regarding the relative importance of vitamin D synthesis] |
| Pathogens | Hemoglobin S, *G6PD* variants, Duffy-null | Populations in malaria-endemic regions | Balanced polymorphism with costs (e.g., sickle cell disease) |
| Diet | Lactase persistence, *FADS* fatty-acid genes, *AMY1* copy number | Pastoralists, Arctic populations, populations with starch-rich diets | Gene-culture coevolution |
| Cold | Body proportions (Allen's and Bergmann's rules), metabolic changes | High-latitude populations | Partly genetic, partly developmental |
| Morphological traits | *EDAR* V370A | East Asian and Native American populations | Effects on hair, sweat glands, and tooth shape; origin dated to tens of thousands of years ago [Inference regarding timing and selective cause] |

**Ecological consequences.** Human arrival coincided with extinctions of many large animals in Sahul (about 45-40 ka), the Americas (about 13-11 ka), and New Zealand (the moa, within a few centuries of settlement). The relative influence of human hunting, climate change, and habitat alteration varies by region and remains debated.

---

### Research Methods

| Method | Application |
| --- | --- |
| Fossil morphology and cladistics | Species identification; mosaic trait analysis |
| Archaeology (lithic typology, art, burials) | Behavioral inference and cultural affiliation; tool industries include Oldowan, Acheulean, Mousterian/Levallois, Howiesons Poort, Aurignacian |
| Radiocarbon dating | Organic material up to about 50,000 years; conventional age $t = -8033\ln F^{14}C$ (Libby mean life of 8033 years), then calibrated (e.g., with the IntCal20 curve) to calendar years |
| Luminescence (OSL, TL), ESR, U-series, Ar-Ar, cosmogenic nuclides, magnetostratigraphy | Dating of sediments, burnt flint, teeth, speleothems, volcanic layers |
| Stable isotopes (Sr, O, C) | Individual mobility, diet, and environment |
| Ancient DNA | Nuclear and mitochondrial genomes from bones, teeth, and sediments; authentication by damage patterns and contamination estimates |
| Paleoproteomics | Protein sequences from enamel and bone where DNA does not survive (e.g., Xiahe, some Chinese hominins) |
| Sedimentary ancient DNA | Detects human and animal presence without skeletal remains |
| Population-genetic inference (PSMC, MSMC, SFS-based demographic modeling) | Reconstructing population size, split times, and migration rates |
| Admixture and structure analysis (PCA, ADMIXTURE, $f$-statistics, qpAdm, haplotype-based methods) | Ancestry composition and gene flow |
| Paleoclimate proxies and ecological modeling | Reconstructing climate windows, sea level, and habitat |
| Agent-based and least-cost-path modeling | Simulating dispersal speed and route choice |

**Note:** Genetic dates depend on mutation rate assumptions (for example, the per-generation rate in humans is often taken as about $1.25 \times 10^{-8}$ per site, and a slower or faster rate shifts times proportionally) and on generation-time assumptions (commonly 25-30 years).

---

### Worked Quantitative Example

The script below illustrates five calculations used in dispersal research: wave-of-advance speed, a D-statistic, an $f_4$-ratio admixture proportion, long-term effective population size from diversity, and serial founder heterozygosity. All input values are hypothetical or rounded illustrative numbers. They are not measurements from specific studies.

**Example**

```python
import math

# 1. Wave-of-advance speed (Fisher-KPP): c = 2*sqrt(r*D)
r = 0.025          # intrinsic growth rate per year (illustrative)
D = 10.0           # diffusion coefficient, km^2 per year (illustrative)
c = 2.0 * math.sqrt(r * D)
distance_km = 3500.0
print(f"Fisher-KPP wave speed c = {c:.2f} km/yr")
print(f"Time to cover {distance_km:.0f} km = {distance_km / c:.0f} yr")

# 2. ABBA-BABA D-statistic (hypothetical site-pattern counts)
n_abba, n_baba = 10500, 9500
D_stat = (n_abba - n_baba) / (n_abba + n_baba)
se = 0.010         # hypothetical block-jackknife standard error
print(f"D-statistic = {D_stat:.3f}, Z = {D_stat / se:.2f}")

# 3. f4-ratio admixture proportion (hypothetical statistics)
f4_num = 0.00012
f4_den = 0.0060
alpha = f4_num / f4_den
print(f"f4-ratio admixture proportion = {alpha * 100:.2f}%")

# 4. Long-term effective population size and expected pairwise coalescence time
pi = 5.0e-4        # nucleotide diversity per site (illustrative)
mu = 1.25e-8       # mutation rate per site per generation
gen_years = 29     # generation time in years
Ne = pi / (4 * mu)
t2_generations = 2 * Ne
print(f"Long-term Ne = {Ne:.0f}")
print(f"Expected pairwise coalescence time = {t2_generations * gen_years:.0f} years")

# 5. Serial founder effect on heterozygosity
H0 = 0.80
Nb = 50
step_km = 100
retain = 1.0 - 1.0 / (2 * Nb)
print("Serial founder effect (H0=0.80, Nb=50, 100 km per step):")
for k in (10, 20, 50, 100):
    H = H0 * retain ** k
    print(f"  steps={k:>3}  distance={k * step_km:>6} km  H={H:.3f}")
```

**Output**

```text
Fisher-KPP wave speed c = 1.00 km/yr
Time to cover 3500 km = 3500 yr
D-statistic = 0.050, Z = 5.00
f4-ratio admixture proportion = 2.00%
Long-term Ne = 10000
Expected pairwise coalescence time = 580000 years
Serial founder effect (H0=0.80, Nb=50, 100 km per step):
  steps= 10  distance=  1000 km  H=0.724
  steps= 20  distance=  2000 km  H=0.654
  steps= 50  distance=  5000 km  H=0.484
  steps=100  distance= 10000 km  H=0.293
```

**Interpretation:**

- A wave speed of about 1 km per year is of the same order as speeds often inferred for the Neolithic spread of farming across Europe. Actual rates varied by region, and the model assumes a uniform environment. [Inference regarding fit to archaeological data]
- A D-statistic of 0.05 with $Z = 5$ would indicate significant excess allele sharing between one population and the third population tested, which is evidence for gene flow. The $Z$ value in real analyses comes from block jackknife resampling across the genome.
- The $f_4$-ratio of 0.02 corresponds to an ancestry fraction of about 2%, similar in magnitude to published Neanderthal estimates, but the inputs here are invented.
- With $N_e = 10{,}000$ and a 29-year generation time, the expected pairwise coalescence time is about 580,000 years, which is why human genomes retain signals older than the origin of the species.
- Under pure drift with a founding size of 50 breeders, heterozygosity falls to about 37% of its starting value after 10,000 km. The observed decline across the globe is considerably shallower, which suggests that populations recovered in size and that gene flow and mutation partially restored diversity. [Inference]
- Calculations ignore many real-world factors (population structure, selection, variable dispersal). Output formatting and rounding may vary slightly by Python version and platform.

---

### Open Questions and Controversies

1. **Timing of the main dispersal.** Whether the main *H. sapiens* dispersal was a single event at about 70-50 ka or involved several pulses, and how earlier dispersals contributed to living populations.
2. **Early East and Southeast Asian *H. sapiens*.** The dating and species attribution of fossils such as Fuyan Cave are disputed.
3. **Age of occupation of Sahul.** The oldest dates (about 65 ka at Madjedbebe) are debated, and genetic estimates and archaeological dates may not agree.
4. **Peopling of the Americas.** Whether the White Sands footprints and other pre-LGM claims are correct, and what the relative roles of the coastal and interior routes were.
5. **Archaic ancestry in Africa.** The size, timing, and identity of unsampled archaic populations contributing to African genomes.
6. **Denisovan geography and identity.** Where Denisovans lived, how many distinct groups existed, and which fossils (Harbin, Xiahe, others) belong to them. [Unverified for the most recent claims]
7. **Insular hominin origins.** Ancestry of *H. floresiensis* and *H. luzonensis*.
8. **Climatic vs. cultural drivers.** The extent to which dispersal timing was controlled by climate windows rather than by technology and social factors.
9. **Language dispersal.** The relationship between language families and genetic expansions, for example the Indo-European homeland and its link to steppe pastoralists, remains debated.
10. **Megafauna extinctions.** The role of humans compared with climate varies by continent.

---

### Common Misconceptions

- **"There was one Out of Africa migration."** Hominins left Africa repeatedly, and *H. sapiens* dispersals may also have occurred in several pulses.
- **"Neanderthals were a separate species that did not interbreed with us."** Non-African people carry Neanderthal DNA, so interbreeding occurred and left lasting contributions. Whether to call Neanderthals a separate species or subspecies is a matter of definition.
- **"Human populations moved in straight lines and left no relatives behind."** Dispersal involved branching, back-migration, and extensive admixture.
- **"The Americas were first reached about 13,000 years ago by the Clovis people."** Several sites older than Clovis are widely accepted, and the first arrival date is debated.
- **"Mitochondrial Eve and Y-chromosomal Adam were the first humans, or the only ancestors."** They are the most recent common ancestors of single loci and did not live at the same time or place as a single couple. Many other individuals contributed other parts of the genome.
- **"Agriculture spread only by ideas."** Ancient DNA shows large-scale population movement in Europe and elsewhere, though the balance between migration and cultural diffusion varies by region.
- **"Modern humans are genetically uniform because they left Africa recently."** Total genetic diversity is relatively low compared with other great apes, but substantial structure exists, and African populations hold the most diversity.

---

**Conclusion**

Human dispersal is a long, branching process in which hominin populations repeatedly expanded out of Africa and across the planet. Early *Homo* and *H. erectus* reached Eurasia more than 1.8 million years ago. Later lineages gave rise to Neanderthals and Denisovans in Eurasia. *H. sapiens* emerged within structured African populations by about 315 ka, and a dispersal at about 70-50 ka gave rise to most non-African ancestry today, with interbreeding with archaic humans along the way. Subsequent expansions reached Sahul, the Americas, and the remote Pacific islands, and the Holocene brought agricultural, pastoralist, and maritime movements that reshaped regional gene pools. Population genetics provides quantitative tools (serial founder models, coalescent theory, $f$-statistics) that complement fossil and archaeological evidence, while ancient DNA and paleoproteomics continue to revise earlier dates and relationships. Open questions remain about the number and timing of dispersal events, archaic lineages, and the drivers of expansion.

**Related Topics**

- Origin and Early Diversification of the Genus *Homo*
- Neanderthals and Denisovans
- Population Genetics: Genetic Drift, Founder Effects, and Gene Flow
- Ancient DNA and Paleogenomics
- Coalescent Theory and Demographic Inference
- Archaic Introgression and Adaptive Introgression
- Peopling of the Americas
- Austronesian Expansion and Pacific Settlement
- Neolithic Transition and Domestication
- Dating Methods in Paleoanthropology and Archaeology
- Quaternary Climate Change and Sea-Level History
- Human Adaptation to High Altitude, Diet, and Pathogens
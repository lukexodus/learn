## Mass Extinctions


### Overview

A **mass extinction** is a geologically brief interval in which a large fraction of the world's species disappears across many unrelated groups and habitats. Background extinction removes species at a low, steady rate. A mass extinction removes them at a rate far above that baseline. A widely used quantitative criterion is the loss of roughly three-quarters or more of species within about 2.8 million years or less. Most workers apply the term to the "Big Five" events of the **Phanerozoic Eon**, the last ~539 million years, which is divided into the Paleozoic, Mesozoic, and Cenozoic Eras. Two of the Big Five mark era boundaries: the end-Permian (Paleozoic–Mesozoic) and the K–Pg (Mesozoic–Cenozoic).

| Event | Approx. age (Ma) | Setting |
| --- | --- | --- |
| End-Ordovician (Hirnantian) | ~445 | Marine only, mostly |
| Late Devonian (Kellwasser and Hangenberg) | ~372 and ~359 | Marine, with some terrestrial effects |
| End-Permian (Permian–Triassic) | ~252 | Marine and terrestrial |
| End-Triassic (Triassic–Jurassic) | ~201.6 | Marine and terrestrial |
| End-Cretaceous (K–Pg) | ~66 | Marine and terrestrial |

**Key Points**

- Mass extinctions are defined by rate, breadth (taxonomic and ecological), and speed (geologically short). They are not defined by the cause.
- Four of the Big Five coincide in time with large igneous province (LIP) volcanism: the Late Devonian (Viluy Traps, a less certain link [Inference]), the Permian (Siberian Traps), the Triassic (Central Atlantic Magmatic Province, CAMP), and the Cretaceous (Deccan Traps). The Ordovician event is linked mainly to glaciation and sea-level change.
- Only the K–Pg event has strong, direct evidence of a bolide impact as a principal trigger (the Chicxulub crater, an iridium anomaly, shocked minerals).
- Common proximate kill mechanisms are rapid warming, ocean deoxygenation, ocean acidification, and the collapse of photosynthesis. Causes and mechanisms are not the same thing. A single trigger can set off several mechanisms.
- Extinctions are selective. Survival depends on traits such as physiological tolerance, geographic range, diet breadth, and body size, and the traits that matter differ from event to event.
- Recovery usually takes millions of years, and the groups that rebuild ecosystems are often different from those that dominated before.
- Numerical estimates (percent loss, duration, age) differ among compilations and dating methods, so ranges are more reliable than single values.

### Foundational Concepts

| Term | Concise meaning |
| --- | --- |
| **Background extinction** | The low, continuous turnover of species outside crises. Typical species durations for marine invertebrates are of the order of millions of years. |
| **Extinction rate** | Extinctions per unit time, either absolute (per million years) or per capita (per taxon per million years). |
| **Origination** | The appearance of new taxa. Diversity change depends on both origination and extinction. |
| **Standing diversity** | The number of taxa present at a given time. |
| **Lazarus taxon** | A taxon that vanishes from the fossil record across a boundary and reappears later, implying it survived unrecorded. |
| **Signor–Lipps effect** | Because fossils are incomplete, the last recorded occurrence of a taxon is earlier than its true extinction, which makes a sudden event look gradual. |
| **Disaster taxon** | An opportunistic taxon that becomes abundant immediately after a crisis, such as the dicynodont *Lystrosaurus* in the Early Triassic. |
| **Lilliput effect** | A temporary reduction in body size among survivors after an extinction. |
| **Large igneous province (LIP)** | A very large volume of mafic magma erupted or intruded in a short geologic interval, such as the Siberian Traps. |
| **δ13C excursion** | A shift in the ratio of carbon-13 to carbon-12 in rocks, reported in per mil (‰). A negative shift often indicates input of isotopically light carbon. |
| **Kill mechanism** | The proximate environmental stress that actually kills organisms, as distinct from the ultimate trigger. |
| **Ecological severity** | How strongly an event disrupted ecosystem structure and function, which can differ from the percentage of taxa lost. |

### Measuring Extinction

#### Metrics

- **Percent loss:**

$$P_{\text{ext}} = \frac{N_{\text{extinct}}}{N_{\text{total}}} \times 100$$

- **Per-capita rate from range data (boundary-crosser method):** for an interval of duration $\Delta t$, let $N_b$ be the number of taxa crossing the bottom boundary, $N_t$ the number crossing the top boundary, and $N_{bt}$ the number crossing both:

$$\hat{q} = -\frac{\ln(N_{bt}/N_{b})}{\Delta t}$$

- **Mean species duration:** if extinction is a constant-rate (exponential) process with rate $q$, survivorship is $N(t) = N_0 e^{-qt}$ and the mean duration is $1/q$.
- **E/MSY:** extinctions per million species-years, used for comparing fossil and modern rates:

$$\text{E/MSY} = \frac{n_{\text{extinct}}}{n_{\text{species}} \times \text{years}} \times 10^{6}$$

#### Species loss from genus loss (rarefaction)

Fossil compilations are usually at the genus or family level, but extinction is a species-level process. Suppose each species is lost with probability $f_s$ and a genus with $k$ species goes extinct only if all $k$ are lost. Then the genus extinction fraction is approximately:

$$F_g \approx f_s^{k} \quad\Rightarrow\quad f_s \approx F_g^{1/k}$$

For $k=3$, a 50% genus loss implies about 79% species loss. Real species-per-genus distributions are skewed (many genera have one species), so published species estimates use empirical distributions, and they carry large uncertainty.

#### Sampling biases

- **Signor–Lipps effect.** To estimate how far beyond its last fossil a taxon plausibly ranged, the Strauss–Sadler confidence interval can be used. For $H$ fossil horizons spanning an observed range $R$, with uniform recovery assumed:

$$\Delta R_{1-\alpha} = R\left[(1-\alpha)^{-1/(H-1)} - 1\right]$$

- **Pull of the Recent:** younger rocks preserve more taxa, which inflates apparent recent diversity.
- **Lagerstätten and geographic bias:** well-sampled regions (Europe, North America) dominate the data.
- **Taxonomic inflation:** genus counts depend on how finely taxonomists split.
- **Dating uncertainty:** high-precision U–Pb zircon dating (CA-ID-TIMS) can resolve boundaries to tens of thousands of years or better, but many sections lack datable ash beds.

### Causes and Kill Mechanisms

#### Triggers

| Trigger | Mechanism chain | Examples |
| --- | --- | --- |
| **LIP volcanism** | Release of CO2, SO2, halogens, and, when magma intrudes organic-rich sediments, thermogenic methane and CO2 | Siberian Traps (~252 Ma), CAMP (~201.6 Ma), Deccan (~66 Ma) |
| **Bolide impact** | Ejecta, a heat pulse, sulfate aerosols and dust that block sunlight, soot from wildfires, acid rain | Chicxulub (~66 Ma) |
| **Glaciation and sea-level change** | Loss of shallow-sea habitat, cooling, changes in ocean circulation | Hirnantian glaciation (~445 Ma) |
| **Ocean anoxia and eutrophication** | Stratification, oxygen depletion, sulfidic (euxinic) water | Late Devonian, end-Permian |
| **Biotic drivers** | Changes in nutrient flux from evolving land plants, invasive species | Late Devonian hypotheses [Inference] |

#### Proximate kill mechanisms

- **Global warming and heat stress.** Warming reduces oxygen solubility and raises metabolic demand. Thermal limits can be exceeded in tropical waters.
- **Ocean deoxygenation (anoxia) and euxinia.** Poor ventilation and sulfide-rich bottom waters.
- **Ocean acidification.** Falling pH and carbonate saturation reduce calcification, especially for taxa with weak physiological control over calcification.
- **Darkness and cooling (impact winter, volcanic aerosols).** Sunlight reduction collapses photosynthesis and food webs.
- **Ozone depletion and UV-B.** Suggested for the end-Permian, with spore malformations as supporting evidence [Inference].
- **Toxic metals and acid rain.** Mercury anomalies are used as a proxy for volcanism, and their direct toxicity is less clear.

#### Evidence and proxies

| Proxy | What it indicates |
| --- | --- |
| δ13C of carbonate or organic matter | Perturbation of the carbon cycle, often a negative excursion from light carbon input |
| Mercury/total organic carbon (Hg/TOC) | Volcanic emissions |
| Iridium anomaly, shocked quartz, spherules | Bolide impact |
| δ18O of conodont apatite | Seawater temperature |
| δ238U, Mo isotopes, Ce anomalies | Ocean anoxia |
| Biomarkers such as isorenieratane | Photic-zone euxinia (green sulfur bacteria) |
| δ11B, δ44/40Ca | Ocean pH and acidification |
| U–Pb zircon ages | Absolute timing, comparing eruption and extinction horizons |
| Palynology (spore and pollen counts) | Vegetation collapse, fern or fungal "spikes" |

#### Carbon mass balance

A simple mass balance relates a carbon-isotope shift to the mass of carbon added. If added carbon with isotopic value $\delta_{\text{add}}$ mixes into a pool of mass $M_0$ with isotopic value $\delta_0$:

$$\Delta\delta = r\,(\delta_{\text{add}} - \delta_0), \qquad r = \frac{M_{\text{add}}}{M_0 + M_{\text{add}}}$$

Solving for the added mass:

$$M_{\text{add}} = \frac{r\,M_0}{1-r}$$

This closed-system model ignores carbonate buffering, burial, and weathering feedbacks, so it gives only first-order estimates.

```mermaid
flowchart TD
    A["Large igneous province eruption"] --> B["CO2 and CH4 release (volcanic and thermogenic)"]
    A --> C["SO2 and halogen emissions"]
    A --> D["Sill intrusion into organic-rich sediments"]
    D --> B
    B --> E["Rapid global warming"]
    B --> F["Ocean acidification"]
    C --> G["Short-term cooling and acid rain"]
    C --> H["Ozone damage"]
    E --> I["Reduced oxygen solubility and stratification"]
    I --> J["Anoxia and euxinia"]
    E --> K["Heat stress and habitat loss"]
    F --> L["Crisis for calcifying organisms"]
    J --> M["Marine extinction"]
    K --> M
    L --> M
    G --> N["Terrestrial extinction"]
    H --> N
    E --> N
```

```mermaid
flowchart TD
    A["Chicxulub impact"] --> B["Ejecta and thermal pulse"]
    A --> C["Sulfate aerosols and dust"]
    A --> D["Soot from wildfires"]
    A --> E["Tsunamis and seismic shaking"]
    C --> F["Sunlight reduction"]
    D --> F
    F --> G["Photosynthesis shutdown"]
    G --> H["Food web collapse"]
    C --> I["Acid rain and ocean acidification"]
    B --> J["Extinction of large-bodied and specialized taxa"]
    H --> J
    I --> J
    J --> K["Recovery led by small generalists and detritus-based survivors"]
```

### The Big Five

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" role="img" font-family="Arial, Helvetica, sans-serif">
<title>The Big Five Mass Extinctions: Approximate Marine Loss (svg_diagram)</title>
<rect width="800" height="420" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111827">The Big Five Mass Extinctions: Approximate Marine Loss (svg_diagram)</text>
<rect x="540" y="34" width="12" height="12" fill="#93c5fd" />
<text x="558" y="44" font-size="11" fill="#111827">Genera</text>
<rect x="620" y="34" width="12" height="12" fill="#1d4ed8" />
<text x="638" y="44" font-size="11" fill="#111827">Species (estimated)</text>
<line x1="80" y1="60" x2="760" y2="60" stroke="#e5e7eb" />
<line x1="80" y1="130" x2="760" y2="130" stroke="#e5e7eb" />
<line x1="80" y1="200" x2="760" y2="200" stroke="#e5e7eb" />
<line x1="80" y1="270" x2="760" y2="270" stroke="#e5e7eb" />
<line x1="80" y1="340" x2="760" y2="340" stroke="#111827" />
<text x="72" y="64" text-anchor="end" font-size="11" fill="#111827">100%</text>
<text x="72" y="134" text-anchor="end" font-size="11" fill="#111827">75%</text>
<text x="72" y="204" text-anchor="end" font-size="11" fill="#111827">50%</text>
<text x="72" y="274" text-anchor="end" font-size="11" fill="#111827">25%</text>
<text x="72" y="344" text-anchor="end" font-size="11" fill="#111827">0%</text>
<text transform="translate(22,200) rotate(-90)" text-anchor="middle" font-size="11" fill="#111827">Marine loss (% of taxa)</text>
<rect x="100" y="180.4" width="40" height="159.6" fill="#93c5fd" />
<rect x="146" y="102" width="40" height="238" fill="#1d4ed8" />
<rect x="236" y="242" width="40" height="98" fill="#93c5fd" />
<rect x="282" y="130" width="40" height="210" fill="#1d4ed8" />
<rect x="372" y="183.2" width="40" height="156.8" fill="#93c5fd" />
<rect x="418" y="71.2" width="40" height="268.8" fill="#1d4ed8" />
<rect x="508" y="208.4" width="40" height="131.6" fill="#93c5fd" />
<rect x="554" y="116" width="40" height="224" fill="#1d4ed8" />
<rect x="644" y="228" width="40" height="112" fill="#93c5fd" />
<rect x="690" y="127.2" width="40" height="212.8" fill="#1d4ed8" />
<text x="120" y="176.4" text-anchor="middle" font-size="10" fill="#111827">57%</text>
<text x="166" y="98" text-anchor="middle" font-size="10" fill="#111827">85%</text>
<text x="256" y="238" text-anchor="middle" font-size="10" fill="#111827">35%</text>
<text x="302" y="126" text-anchor="middle" font-size="10" fill="#111827">75%</text>
<text x="392" y="179.2" text-anchor="middle" font-size="10" fill="#111827">56%</text>
<text x="438" y="67.2" text-anchor="middle" font-size="10" fill="#111827">96%</text>
<text x="528" y="204.4" text-anchor="middle" font-size="10" fill="#111827">47%</text>
<text x="574" y="112" text-anchor="middle" font-size="10" fill="#111827">80%</text>
<text x="664" y="224" text-anchor="middle" font-size="10" fill="#111827">40%</text>
<text x="710" y="123.2" text-anchor="middle" font-size="10" fill="#111827">76%</text>
<text x="148" y="358" text-anchor="middle" font-size="11" fill="#111827">End-Ordovician</text>
<text x="148" y="372" text-anchor="middle" font-size="10" fill="#374151">~445 Ma</text>
<text x="284" y="358" text-anchor="middle" font-size="11" fill="#111827">Late Devonian</text>
<text x="284" y="372" text-anchor="middle" font-size="10" fill="#374151">~372 Ma</text>
<text x="420" y="358" text-anchor="middle" font-size="11" fill="#111827">End-Permian</text>
<text x="420" y="372" text-anchor="middle" font-size="10" fill="#374151">~252 Ma</text>
<text x="556" y="358" text-anchor="middle" font-size="11" fill="#111827">End-Triassic</text>
<text x="556" y="372" text-anchor="middle" font-size="10" fill="#374151">~201.6 Ma</text>
<text x="692" y="358" text-anchor="middle" font-size="11" fill="#111827">K-Pg</text>
<text x="692" y="372" text-anchor="middle" font-size="10" fill="#374151">~66 Ma</text>
<text x="400" y="404" text-anchor="middle" font-size="10" fill="#374151">Approximate values from classic compilations; species losses are rarefaction-based estimates and later studies revise them.</text>
</svg>

#### Summary table

| Event | Marine genera lost (approx.) | Marine species lost (est.) | Leading hypothesized drivers | Notable victims |
| --- | --- | --- | --- | --- |
| End-Ordovician | ~50–57% | ~85% | Gondwanan glaciation, sea-level fall, then deglaciation and anoxia | Trilobites, brachiopods, graptolites, conodonts, bryozoans, crinoids |
| Late Devonian | ~35–40% | ~75% | Anoxia, climate shifts, possible volcanism, land-plant nutrient effects [Inference] | Reef builders (stromatoporoids, tabulate and rugose corals), placoderms, many trilobites |
| End-Permian | ~56% | ~80–96% | Siberian Traps, warming, anoxia, acidification | Trilobites (final extinction), rugose and tabulate corals, blastoids, many therapsids and insect lineages |
| End-Triassic | ~47% | ~80% | CAMP volcanism, warming, acidification | Conodonts (final extinction), many marine reptiles and bivalves, many non-dinosaur archosaurs |
| K–Pg | ~40% | ~75% | Chicxulub impact, with Deccan volcanism as a contributor of debated importance | Non-avian dinosaurs, pterosaurs, mosasaurs, plesiosaurs, ammonites, rudist bivalves, many plankton |

#### End-Ordovician (~445 Ma)

- **Pattern:** Two pulses, associated with the onset of a Gondwanan ice age (Hirnantian) and with its termination.
- **Mechanisms:** Cooling and sea-level fall eliminated shallow shelf habitat and reduced the tropical zone. Deglaciation brought warming, rising sea level, and widespread anoxia.
- **Biology:** Almost entirely marine. Plankton, benthos, and reef-associated groups were affected.
- **Uncertainty:** Some studies link volcanism or weathering changes. A gamma-ray-burst trigger has been proposed but has little supporting evidence [Speculation].

#### Late Devonian (~372 Ma and ~359 Ma)

- **Pattern:** A protracted biodiversity crisis with pulses, notably the Kellwasser events near the Frasnian–Famennian boundary and the Hangenberg event near the Devonian–Carboniferous boundary.
- **Features:** Low origination rates contributed alongside elevated extinction. Reefs collapsed, and warm-water tropical taxa suffered most.
- **Mechanisms:** Repeated pulses of marine anoxia, climate change, and possible nutrient input from expanding land plants. Volcanism (Viluy Traps) has been proposed [Inference].

#### End-Permian (~252 Ma)

- **Age and duration:** High-precision U–Pb dating places the main marine extinction at about 251.9 Ma, with an estimated duration of tens of thousands of years (about 60 thousand years in one widely cited study). Estimates vary.
- **Trigger:** Siberian Traps volcanism and magma intrusion into sediments rich in coal and carbonate, releasing large volumes of CO2 and other gases.
- **Kill mechanisms:** Extreme warming (several to more than 10 °C in tropical surface waters, estimates vary), deoxygenation, acidification, and euxinia. Physiological selectivity is a leading explanation for the pattern: taxa with heavy calcification and limited ability to ventilate or regulate pH fared worst.
- **Terrestrial effects:** Collapse of the *Glossopteris*-dominated flora, major turnover among synapsids and other tetrapods, and the largest known extinction of insects.
- **Recovery:** Among the slowest. Early Triassic ecosystems show disaster taxa, small body sizes (the Lilliput effect), and absence of metazoan reefs, with full ecological recovery generally estimated at several to about ten million years.

#### End-Triassic (~201.6 Ma)

- **Trigger:** CAMP volcanism, one of the most extensive LIPs, with eruptions in several pulses.
- **Mechanisms:** CO2-driven warming and acidification, with possible anoxia and sea-level changes. Interval estimates differ across studies.
- **Victims:** Conodonts, many marine bivalves, ammonoids, reef-building corals, large amphibians, and most non-crocodylomorph pseudosuchian archosaurs.
- **Aftermath:** Dinosaurs, which were already present, diversified and dominated terrestrial ecosystems through the Jurassic. Scleractinian coral reefs later recovered.

#### End-Cretaceous, K–Pg (~66 Ma)

- **Impact evidence:** A global layer enriched in iridium (the Alvarez hypothesis, 1980), shocked quartz, spherules, and the Chicxulub crater, roughly 180–200 km across, beneath the Yucatán Peninsula. Drilling of the crater's peak ring has supplied direct material for study.
- **Mechanisms:** Atmospheric loading with dust, sulfate aerosols, and soot cut sunlight and shut down photosynthesis. Acid rain and ocean acidification, wildfires, and a short heat pulse have also been invoked. How much each contributed is debated.
- **Deccan Traps:** Large-scale eruptions occurred around the boundary. The consensus is that the impact was the principal driver, with Deccan volcanism contributing to environmental stress and its role in the extinction remaining under debate [Inference].
- **Selectivity:** Large-bodied vertebrates, specialized herbivores, and groups dependent on living photosynthetic food chains suffered most. Taxa feeding on detritus, burrowers, and semi-aquatic or small-bodied species were more likely to survive.
- **Ocean effects:** Planktonic groups (coccolithophores, planktonic foraminifera) lost most species, and ocean carbon export was disrupted for an extended period.
- **Terrestrial recovery:** A post-boundary fern spike in the pollen record reflects early recolonization. Birds, mammals, crocodilians, and turtles continued.

### Selectivity and Ecological Severity

- **Taxonomic selectivity:** Some groups are hit disproportionately, as with the calcifying, sessile Paleozoic fauna at the end-Permian.
- **Physiological selectivity:** Survival is linked to tolerance of high CO2, low oxygen, and heat. Models of oxygen supply and metabolic demand in warming oceans reproduce much of the end-Permian marine selectivity pattern, including its latitudinal gradient (stronger loss at low latitudes).
- **Geographic range:** Wide range is a strong predictor of survival during background times. During mass extinctions its protective value is weaker, because the stress can be global.
- **Body size:** Impact and productivity-collapse events (K–Pg) disfavor large body size. Other events show size reductions among survivors.
- **Ecological severity** is judged by loss of ecosystem functional groups and community structure, and it can rank events differently from taxonomic loss. The end-Permian is generally ranked as the most severe, and the ranking of others depends on the metric used [Inference].
- **Random vs. nonrandom loss:** Extinction in crises often removes whole clades rather than random species, which reduces phylogenetic diversity more than random loss of the same size would.

### Recovery and Macroevolutionary Consequences

#### Phases of recovery

1. **Survival interval:** Surviving taxa are rare, and disaster taxa proliferate.
2. **Recovery interval:** Ecosystem complexity and diversity rebuild. Duration depends on how severe the crisis was and on how long the harmful conditions persisted.
3. **Radiation:** New clades expand into vacated ecospace.

#### Typical patterns

- **Disaster taxa:** *Lystrosaurus* and the bivalve *Claraia* after the end-Permian, the foraminifer *Guembelitria* after the K–Pg, and microbial structures in shallow seas.
- **Lazarus taxa:** Taxa that reappear after apparently missing for millions of years, which highlight the incompleteness of the record.
- **Faunal turnover:** A classic analysis of marine diversity identified three successive "evolutionary faunas" (Cambrian, Paleozoic, Modern). Mass extinctions, especially the end-Permian, accelerated the shift from the Paleozoic to the Modern fauna, which has more motile, infaunal, and predatory forms.
- **Contingency:** Which lineages survive often owes more to traits adaptive in the crisis than to long-term fitness. After the K–Pg, mammals expanded in the absence of non-avian dinosaurs, and after the end-Triassic, dinosaurs expanded in the absence of many competing archosaurs.
- **Recovery duration:** Often estimated at several million years, with a common rule of thumb of about 5–10 million years for full ecosystem recovery after major events. Rates depend on the dataset and the metric.

### Other Crises and Periodicity

| Event | Approx. age | Notes |
| --- | --- | --- |
| Late Ediacaran decline | ~539 Ma | Loss of Ediacaran biota; cause and timing debated [Inference] |
| End-Botomian and other Cambrian events | ~513–490 Ma | Several trilobite and archaeocyath crises; poorly constrained |
| End-Guadalupian (Capitanian) | ~260 Ma | Associated with Emeishan volcanism; sometimes counted as a major event |
| Toarcian (Early Jurassic) | ~183 Ma | Linked to Karoo–Ferrar volcanism and a global oceanic anoxic event |
| Cenomanian–Turonian | ~94 Ma | Oceanic anoxic event OAE2 with marine extinctions |
| Paleocene–Eocene Thermal Maximum | ~56 Ma | Rapid carbon release and warming; severe loss of deep-sea benthic foraminifera, but no mass extinction on land |
| Eocene–Oligocene transition | ~34 Ma | Cooling and ice-sheet growth; faunal turnover in Europe (the "Grande Coupure") |
| Late Quaternary megafaunal extinctions | ~50–10 ka | Extinction of large mammals; relative roles of climate and humans vary by region and are debated |

A proposed ~26-million-year periodicity in extinction has been suggested but is not broadly accepted as established [Speculation]. The Big Five are widely treated as distinct from the extinction-rate distribution's tail, though some analyses interpret the pattern as a continuum.

### The Sixth Extinction Debate

- **Evidence for elevated rates:** Documented extinctions since about 1500 CE are far more frequent than expected at background rates for well-assessed groups (birds, mammals, amphibians). A global assessment by IPBES (2019) estimated that around one million animal and plant species face extinction, many within decades if drivers are not reduced. Such estimates carry high uncertainty.
- **Leading drivers:** Land-use and sea-use change, direct exploitation, climate change, pollution, and invasive species.
- **Comparison with the past:** To reach the magnitude of the Big Five (about 75% of species), the present rate would have to be sustained for a long time. Current documented losses are well below that threshold, so whether the present constitutes a "mass extinction" depends on future trajectories [Inference].
- **Methodological issues:** Rates depend on how many extinctions go undetected, on how "extinct" is defined, and on which background rate is used (estimates of about 0.1 to 1 E/MSY appear in the literature).

### Practical Workflow: Analyzing an Extinction Interval

1. **Build the time framework.** Combine biostratigraphy, radiometric ages, chemostratigraphy, and cyclostratigraphy to place events in absolute time.
2. **Compile occurrence data.** Gather taxon occurrences (for example from the Paleobiology Database) with stratigraphic positions, and standardize taxonomy.
3. **Correct for sampling.** Use rarefaction or coverage-based standardization, and apply range-end confidence intervals such as Strauss–Sadler to mitigate the Signor–Lipps effect.
4. **Estimate rates.** Compute per-capita origination and extinction with boundary-crosser or model-based methods. Compare with the pre-event distribution of rates.
5. **Test selectivity.** Model survival as a function of traits using logistic regression:

$$\operatorname{logit}(P_{\text{survive}}) = \beta_0 + \beta_1\,\log_{10}(\text{range}) + \beta_2\,\text{body size} + \beta_3\,\text{habitat}$$

6. **Add geochemical and climate proxies.** Compare the timing of taxonomic turnover with proxy records (δ13C, Hg/TOC, temperature, redox) to evaluate candidate kill mechanisms.
7. **Evaluate hypotheses.** Check that the proposed mechanism explains the timing, magnitude, and selectivity, not only a coincidence in age.

**Example**

This code uses the carbon mass-balance model to estimate how much carbon would be required to produce a −4‰ shift in the δ13C of a 40,000 PgC ocean–atmosphere pool, for sources of different isotopic composition. It also converts counts to E/MSY. All inputs are illustrative simplifications.

```python
def required_carbon_pgc(delta_shift, delta_source, reservoir_pgc=40000.0, delta_background=0.0):
    """Mass of added carbon (PgC) needed to produce a d13C shift in a closed, well-mixed pool."""
    r = delta_shift / (delta_source - delta_background)  # fraction of final pool that is added carbon
    return r * reservoir_pgc / (1 - r)

sources = {
    "Biogenic methane (-60 permil)": -60.0,
    "Organic carbon (-25 permil)": -25.0,
    "Volcanic CO2 (-6 permil)": -6.0,
}
for label, d_src in sources.items():
    print(f"{label}: {required_carbon_pgc(-4.0, d_src):,.0f} PgC")

def emsy(n_extinct, n_species, years):
    return n_extinct / (n_species * years) * 1e6

print(f"Background-like: {emsy(1, 10_000, 100):.1f} E/MSY")
print(f"Hypothetical elevated: {emsy(100, 10_000, 100):.1f} E/MSY")
```

**Output**



```
Biogenic methane (-60 permil): 2,857 PgC
Organic carbon (-25 permil): 7,619 PgC
Volcanic CO2 (-6 permil): 80,000 PgC
Background-like: 1.0 E/MSY
Hypothetical elevated: 100.0 E/MSY
```

The calculation shows why isotopically light carbon sources (thermogenic methane, organic carbon) are invoked to explain large negative excursions: volcanic CO2 alone would require an implausibly large mass in this simplified model. Real carbon-cycle models include buffering and sinks, so these values are orders of magnitude only.

**Example**

This code converts genus-level loss to species-level loss under a simple uniform species-per-genus assumption, then computes a Strauss–Sadler range extension.

```python
events = [
    ("End-Ordovician", 0.57, 85),
    ("Late Devonian",  0.35, 75),
    ("End-Permian",    0.56, 96),
    ("End-Triassic",   0.47, 80),
    ("K-Pg",           0.40, 76),
]
K = 3  # assumed species per genus (uniform; real distributions are skewed)

for name, fg, cited in events:
    fs = fg ** (1 / K)
    print(f"{name}: genus {fg:.0%} -> model species {fs:.0%} (cited ~{cited}%)")

def range_extension(observed_range, n_horizons, confidence=0.95):
    return observed_range * ((1 - confidence) ** (-1 / (n_horizons - 1)) - 1)

print(f"95% CI extension: {range_extension(10.0, 11):.2f} m")
```

**Output**



```
End-Ordovician: genus 57% -> model species 83% (cited ~85%)
Late Devonian: genus 35% -> model species 70% (cited ~75%)
End-Permian: genus 56% -> model species 82% (cited ~96%)
End-Triassic: genus 47% -> model species 78% (cited ~80%)
K-Pg: genus 40% -> model species 74% (cited ~76%)
95% CI extension: 3.49 m
```

The uniform model approximates most cited values but substantially underestimates the end-Permian figure, which reflects the skewed species-per-genus distribution and the empirical rarefaction used in published estimates. The range extension shows that for a taxon with 11 fossil horizons over 10 m, its true last appearance could plausibly lie about 3.5 m above its last recorded fossil.

### Common Misconceptions

- **"A single cause explains each extinction."** Most events involved a trigger that set off several interacting stresses. Single-cause narratives oversimplify even the K–Pg.
- **"The dinosaurs were the only victims of the K–Pg event."** About three-quarters of species of many groups vanished, including marine reptiles, ammonites, and plankton. Birds are living dinosaurs and survived.
- **"Mass extinctions are always instantaneous."** Durations range from tens of thousands to millions of years, and the Signor–Lipps effect blurs the apparent timing.
- **"Extinction events are purely destructive."** They reset ecological dominance and open evolutionary opportunities, but recovery takes millions of years.
- **"Survival means fitness in a general sense."** Traits favored during the crisis may not be the ones that were advantageous before or afterward.
- **"The present is already equivalent to a Big Five event."** Current losses are serious and rapid, but the magnitude of past events has not yet been reached [Inference].

**Conclusion**

Mass extinctions are episodes of unusually high, rapid, and widespread species loss that repeatedly reorganized life during the Phanerozoic. The Big Five show a recurring theme: environmental perturbations (frequently tied to large volcanic provinces, and in one case an asteroid impact) trigger interacting stresses of warming, anoxia, acidification, or darkness that overwhelm physiological and ecological tolerances. Understanding them depends on high-precision dating, careful correction for fossil sampling bias, geochemical proxies, and quantitative selectivity analysis. Their aftermaths, which can last millions of years, reshaped which groups dominate the biosphere, and they inform current efforts to interpret the present biodiversity crisis.

**Related Topics**

- Siberian Traps volcanism and the Permian–Triassic boundary sections
- Chicxulub crater and the impact record
- Ocean anoxic events and ocean deoxygenation
- Ocean acidification and carbonate chemistry in deep time
- Recovery dynamics, disaster taxa, and the Lilliput effect
- Paleobiology Database methods and sampling standardization
- Sepkoski's evolutionary faunas and Phanerozoic diversity curves
- Origin and radiation of dinosaurs, mammals, and modern reef ecosystems after extinctions
- Late Quaternary megafaunal extinctions
- Present-day extinction risk, the IUCN Red List, and conservation paleobiology
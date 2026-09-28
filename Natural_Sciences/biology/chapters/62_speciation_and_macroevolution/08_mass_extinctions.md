## Mass Extinctions


A mass extinction is a geologically brief interval in which a large proportion of the world's species, genera, and families disappear across multiple ecosystems and taxonomic groups, at rates far above the background level. Mass extinctions are the principal "reset" events of macroevolution: they remove dominant lineages, reorganize ecosystems, and trigger recovery radiations that reshape the tree of life. Five events, the "Big Five," are canonical in the Phanerozoic fossil record, and a sixth extinction driven by human activity is under active debate. This reference covers definitions and measurement, the fossil record, each of the Big Five with its proposed causes and kill mechanisms, selectivity patterns, recovery dynamics, statistical and modeling frameworks, and the modern biodiversity crisis.

---

### Foundations

#### Definitions

| Term | Definition |
| --- | --- |
| Extinction | Permanent loss of a species, or of all members of a taxon |
| Background extinction | Normal, continuous rate of taxon loss occurring throughout geologic time |
| Mass extinction | Elevated extinction rate that eliminates a large fraction of taxa globally over a short geologic interval, across diverse habitats and clades |
| Extinction magnitude | Percentage of taxa (species, genera, or families) lost |
| Extinction rate | Number of extinctions per unit time, often per lineage per million years |
| Origination rate | Rate at which new taxa appear |
| Turnover | Combined extinction and origination |
| Survival interval / recovery interval | Period after extinction before diversity and ecosystem structure rebuild |
| Lazarus taxon | A taxon that disappears from the fossil record and later reappears |
| Elvis taxon | A lookalike lineage (convergent) that is mistaken for a Lazarus taxon |
| Dead clade walking | A lineage that survives an extinction event but is doomed to eventual extinction, with diversity already in irreversible decline |
| Pull of the Recent | Bias that inflates diversity toward the present because recent taxa are better sampled |
| Signor–Lipps effect | Apparent gradual decline before an abrupt extinction because last appearances of rare taxa are recorded earlier than their true extinction time |
| Refugium | Region where taxa survive an extinction |
| Disaster taxon | Opportunistic species that proliferate immediately after an extinction |
| Survival and progenitor taxa | Groups that survive and seed the recovery fauna |

#### Measuring Diversity and Extinction from the Fossil Record

Stratigraphic ranges from the fossil record give **first appearance datums (FADs)** and **last appearance datums (LADs)** for taxa. Compilations such as the Paleobiology Database (PBDB) and Sepkoski's compendia of marine animal genera provide the primary data.

Common metrics:

**Per-capita (per-lineage) extinction rate** (Foote's per-capita rate) in a time interval, with $N_{bt}$ = number of taxa that cross both the bottom and top boundaries and $N_{bL}$ = number that cross the bottom boundary and go extinct within the interval:

$$q = -\ln\left(\frac{N_{bt}}{N_{bt} + N_{bL}}\right)\Big/\,\Delta t$$

**Percent extinction** in a given interval:

$$\%\text{Ext} = \frac{N_{\text{extinct}}}{N_{\text{total}}} \times 100$$

**Rarefaction** standardizes sample sizes to correct for uneven preservation and sampling effort, and **shareholder quorum subsampling (SQS)** standardizes coverage (Alroy et al., 2008).

**Key Points**

- Extinction magnitudes are usually given for **genera** and **families** because species-level data are noisy; estimated species-level losses are extrapolated using rarefaction.
- The fossil record is incomplete and biased (Signor–Lipps effect, sampling heterogeneity, changes in rock outcrop area, Pull of the Recent).
- Taxonomic bias and uneven preservation of soft-bodied organisms mean that most estimates apply to well-fossilized marine invertebrates (shelled benthic taxa), with terrestrial and soft-bodied groups less well covered.

---

### Extinction Rates Through Time

#### Background Versus Mass Extinction

Background extinction typically removes a few percent of taxa per million years. A common heuristic is that a typical marine invertebrate species persists for roughly 1–10 Myr, corresponding to a background extinction rate of about 0.1–1 extinctions per million species-years (E/MSY). Mass extinctions strongly elevate this rate.

Expected lifespan under a constant per-lineage extinction rate $q$ (exponential survivorship):

$$E[\text{duration}] = \frac{1}{q}$$

Survivorship curves on a log scale are approximately linear under Van Valen's **Law of Constant Extinction** (Van Valen, 1973), whereby the probability of extinction of a taxon is roughly independent of its age within an adaptive zone. This pattern was the basis for the **Red Queen hypothesis**, in which biotic interactions maintain a constant extinction risk.

**Key Points**

- Mass extinctions are statistical outliers (or a distinct regime) relative to background rates; whether they are the tail of a continuous distribution or a qualitatively separate phenomenon is debated (Raup, 1991; Bambach et al., 2004).
- Extinction magnitude distributions are heavy-tailed, with many small events and few large ones.

#### The "Big Five" Mass Extinctions

Estimated losses of marine genera (Sepkoski; Raup & Sepkoski, 1982; Bambach, 2006; approximations, and values vary among compilations and by method **[Inference]**):

| Event | Age (Ma) | Approx. marine genera lost (%) | Approx. species lost (%) (rarefaction-based estimates) |
| --- | --- | --- | --- |
| End-Ordovician (Hirnantian) | ~445 | ~57 | ~85 |
| Late Devonian (Kellwasser and Hangenberg) | ~372 and ~359 | ~35–50 | ~75 |
| End-Permian (Permian–Triassic; "Great Dying") | ~252 | ~55–60+ | ~81–96 |
| End-Triassic (Triassic–Jurassic) | ~201.4 | ~47–55 | ~76 |
| End-Cretaceous (K–Pg) | ~66 | ~40–47 | ~76 |

**Key Points**

- The end-Permian event was the most severe, with approximately 81–96% of marine species and a major loss of terrestrial vertebrates and insects.
- Bambach et al. (2004) suggested that the Late Devonian may be better viewed as a prolonged interval of high extinction rather than a single mass extinction, and that the end-Ordovician and Late Devonian intervals show more drawn-out patterns than the classic pulses **[Inference]**.

```mermaid
flowchart LR
    A[Cambrian] --> B[Ordovician<br/>End-Ordovician ~445 Ma]
    B --> C[Silurian]
    C --> D[Devonian<br/>Late Devonian ~372 and 359 Ma]
    D --> E[Carboniferous]
    E --> F[Permian<br/>End-Permian ~252 Ma]
    F --> G[Triassic<br/>End-Triassic ~201 Ma]
    G --> H[Jurassic]
    H --> I[Cretaceous<br/>K-Pg ~66 Ma]
    I --> J[Cenozoic<br/>ongoing biodiversity crisis]
```

---

### Proposed Causes and Kill Mechanisms

A useful distinction is between **triggers** (initiating events, such as volcanism or bolide impact) and **kill mechanisms** (the proximate causes of death, such as anoxia, acidification, or heat).

```mermaid
flowchart TD
    A[Triggers] --> B[Large igneous province volcanism]
    A --> C[Bolide impact]
    A --> D[Glaciation and sea-level change]
    A --> E[Other: gamma-ray burst, supernova<br/>speculative]
    B --> F[CO2 and CH4 release<br/>SO2 aerosols<br/>halogens, Hg, thermogenic gases]
    C --> G[Impact winter, dust and soot<br/>acid rain, wildfires, tsunamis]
    D --> H[Habitat loss, cooling<br/>ocean circulation change]
    F --> I[Kill mechanisms]
    G --> I
    H --> I
    I --> J[Global warming and heat stress]
    I --> K[Ocean acidification]
    I --> L[Ocean anoxia and euxinia]
    I --> M[Ozone loss and UV]
    I --> N[Darkness and photosynthesis collapse]
    I --> O[Habitat loss and food web collapse]
```

#### Major Hypotheses

| Hypothesis | Mechanism | Events invoked |
| --- | --- | --- |
| Large igneous province (LIP) volcanism | Massive eruptions release CO₂, SO₂, CH₄, halogens; contact metamorphism of carbon- and evaporite-rich sediments generates additional greenhouse gases; global warming, ocean acidification, and anoxia | End-Permian (Siberian Traps), end-Triassic (Central Atlantic Magmatic Province, CAMP), end-Cretaceous (Deccan Traps, contributory), Late Devonian (possibly Viluy Traps) **[Inference]**, Toarcian and other smaller events |
| Bolide impact | Impact ejecta, dust, sulfate aerosols, wildfires, "impact winter," acid rain, tsunamis | End-Cretaceous (Chicxulub) |
| Marine anoxia and euxinia | Oxygen-depleted, sulfidic oceans, often driven by warming and nutrient input | End-Permian, Late Devonian, end-Triassic, other events |
| Glaciation and sea-level fall | Habitat loss on shelves, cooling | End-Ordovician |
| Ocean acidification | CO₂-driven drop in carbonate saturation state | End-Permian, end-Triassic, K–Pg (short-term) |
| Global warming | Heat stress, oxygen limitation, lethal temperatures | End-Permian (>10 °C rise in the tropics) **[Inference: estimates vary]** |
| Ozone depletion and UV | Halogen emissions or events degrade the ozone layer, mutagenic effects (malformed spores and pollen) | End-Permian, end-Triassic, Late Devonian (proposed) **[Inference]** |
| Methane hydrate release | Warming destabilizes methane clathrates, adding greenhouse gas | End-Permian (proposed, debated) |
| Astrophysical (supernova, gamma-ray burst) | Radiation damaging ozone | End-Ordovician (proposed, speculative) **[Speculation]** |

**Key Points**

- Most mass extinctions correlate temporally with large igneous provinces, which are now viewed as the most common trigger (Courtillot; Wignall; Bond & Wignall).
- The end-Cretaceous is the clearest example of a bolide impact linked to extinction, although Deccan volcanism also contributed to environmental stress in the preceding interval.
- Multiple causes may act in combination or in sequence ("kill curve" or "press–pulse" models), so single-cause explanations are typically incomplete.

---

### The Big Five in Detail

#### 1. End-Ordovician Extinction (~445–443 Ma)

- **Magnitude:** ~85% of marine species, ~25% of families, ~57% of genera (approximate).
- **Pulses:** two pulses, first at the onset of Hirnantian glaciation, second at deglaciation.
- **Cause:** rapid glaciation on Gondwana (evidence from glacial deposits in North Africa and lowered $\delta^{18}O$), causing sea-level fall, habitat loss on shallow shelves, cooling, and ocean chemistry changes (anoxia and euxinia during deglaciation). Volcanism and weathering of newly uplifted Appalachian mountains (drawing down CO₂) have been proposed as causes of cooling **[Inference]**.
- **Victims:** brachiopods, bryozoans, trilobites, conodonts, graptolites, echinoderms (crinoids, blastoids), and reef-forming corals.
- **Ecosystem effects:** loss of shallow-water tropical faunas; diverse and long-lived communities replaced by "Hirnantia fauna" and later Silurian recovery faunas.
- **Notable:** the second-largest mass extinction by percentage of genera, with no extinction of any major phylum, and had modest long-term ecological restructuring compared with the end-Permian **[Inference]**.

#### 2. Late Devonian Extinction (~372 Ma Kellwasser and ~359 Ma Hangenberg)

- **Magnitude:** ~75% of species lost in a series of pulses over ~20 Myr, mostly marine.
- **Events:** Frasnian–Famennian (Kellwasser, two pulses), and end-Famennian (Hangenberg).
- **Proposed causes:** repeated ocean anoxia and euxinia, likely driven by nutrient influx from the spread of vascular land plants (deep roots increased weathering and soil formation, delivering phosphorus and other nutrients to the oceans and driving eutrophication), plus climatic cooling and sea-level changes; volcanism and possible bolide impacts have also been proposed **[Inference: causal attribution is debated]**.
- **Victims:** reef ecosystems (stromatoporoids and tabulate/rugose corals collapsed), trilobites, brachiopods, placoderms (armored fish), ammonoids, and tropical shallow-water taxa (low-latitude taxa were more affected than high-latitude).
- **Aftermath:** long gap in reef building (~100 Myr before modern-type scleractinian reefs); rise of ray-finned and lobe-finned fishes, early tetrapods (Tournaisian recovery).

#### 3. End-Permian Extinction (Permian–Triassic; ~251.9 Ma)

- **Magnitude:** ~81–96% of marine species (commonly cited as ~90%+), ~70% of terrestrial vertebrate species, and the only known mass extinction of insects; ~57% of marine families and ~83% of genera (approximate).
- **Duration:** geochronology (U–Pb zircon ages; Burgess et al., 2014) constrains the main marine extinction interval to about 60,000 years (± 48,000) **[Inference: estimates vary among studies]**, an extraordinarily short time.
- **Trigger:** eruption of the **Siberian Traps** LIP (about 2–3 million km³ or more of basalt; intrusive sills through coal and evaporite-bearing sediments), releasing CO₂, CH₄, SO₂, halogens, and other volatiles.
- **Kill mechanisms:**
  - **Global warming:** oxygen isotope data from conodont apatite suggest tropical sea-surface temperature increases of ~8–10 °C, reaching lethal levels (Joachimski et al., 2012; Sun et al., 2012) **[Inference: absolute values depend on method]**.
  - **Ocean acidification:** boron and calcium isotope evidence (Clarkson et al., 2015; Hinojosa et al., 2012) supports a rapid acidification pulse.
  - **Ocean anoxia and euxinia:** black shales, pyrite framboids, and biomarker evidence (green sulfur bacteria biomarkers; isorenieratane) indicate photic zone euxinia.
  - **Hypercapnia and hypoxia:** physiological stress from elevated CO₂ and lowered O₂ disproportionately affect organisms with poor respiratory control (Knoll et al., 2007).
  - **Ozone destruction and UV:** deformed pollen and spores.
  - **Terrestrial ecosystem collapse:** a "coal gap" (absence of coal beds in the Early Triassic), loss of forests, soil erosion, and fungal spike (*Reduviasporonites*, disputed identity) **[Inference]**.
- **Victims:** trilobites (final extinction), rugose and tabulate corals, blastoids, eurypterids; reduction of brachiopods (~90% of genera), bryozoans, crinoids, ammonoids, foraminifera (fusulinids), gorgonopsians and many therapsids, pareiasaurs, and diverse insect orders.
- **Selectivity:** taxa with heavily calcified skeletons, low metabolic rates, limited respiratory physiology (e.g., **epifaunal**, sessile, and **calcifying** organisms with low buffering capacity) suffered more than mobile organisms with active circulation (Knoll et al., 2007).
- **Aftermath:** a prolonged recovery of ~5–10 Myr in the Early Triassic (delayed recovery attributed to continued environmental stress: recurring warming, anoxia, and carbon cycle perturbations, although recent work suggests faster recovery in some regions **[Inference]**); a shift from Paleozoic to Modern Evolutionary Fauna dominated by mollusks (gastropods, bivalves) and, on land, the rise of archosaurs, then dinosaurs, along with therapsid survivors (e.g., *Lystrosaurus* as a disaster taxon).

#### 4. End-Triassic Extinction (~201.4 Ma)

- **Magnitude:** ~76% of species, ~47–55% of marine genera (approximate), and terrestrial losses among large amphibians and non-dinosaurian archosaurs.
- **Trigger:** eruption of the **Central Atlantic Magmatic Province (CAMP)**, coinciding with the breakup of Pangaea (Blackburn et al., 2013 used U–Pb dating to link the eruptions to the extinction).
- **Kill mechanisms:** CO₂-driven warming, ocean acidification (a collapse of carbonate production, the "reef gap"), anoxia, and possibly SO₂ aerosol cooling pulses.
- **Victims:** conodonts (final extinction), many bivalves, brachiopods, ammonoids (reduced to a few lineages that seeded Jurassic ammonite radiations), reef-building corals, and marine reptiles (e.g., placodonts, most ichthyosaur families), plus on land crurotarsan archosaurs (pseudosuchians other than crocodylomorphs), large amphibians, and many therapsids.
- **Aftermath:** dinosaurs radiated rapidly in vacated terrestrial ecospace, becoming the dominant land vertebrates for the following ~135 Myr; modern scleractinian coral reefs later expanded.

#### 5. End-Cretaceous Extinction (Cretaceous–Paleogene; K–Pg; ~66.0 Ma)

- **Magnitude:** ~76% of species; ~40–47% of marine genera; non-avian dinosaurs, pterosaurs, mosasaurs, plesiosaurs, ammonites, rudist bivalves, and many planktonic foraminifera and calcareous nannoplankton were lost.
- **Bolide impact evidence:**
  - Iridium anomaly at the K–Pg boundary (Alvarez et al., 1980) and other platinum-group elements
  - Shocked quartz, tektites/spherules, and impact ejecta layers worldwide
  - The **Chicxulub crater** (~180 km diameter) on the Yucatán Peninsula, Mexico, with an age indistinguishable from the boundary (~66.0 Ma)
  - Impactor estimated at ~10–15 km diameter
- **Kill mechanisms:**
  - **Impact winter:** dust, soot from wildfires, and sulfate aerosols block sunlight, shutting down photosynthesis for months to years (Brugger et al., 2017; recent work emphasizes sulfate aerosols and soot).
  - **Acid rain and ocean acidification** from vaporized sulfate-rich target rocks and nitrogen oxides.
  - **Infrared pulse and wildfires** from ejecta re-entry (debated in intensity and extent).
  - **Tsunamis and megatsunamis**, with local effects.
  - **Collapse of food webs** dependent on primary production (marine and terrestrial).
- **Deccan Traps:** LIP volcanism in India began before and extended across the boundary; some studies propose it stressed ecosystems and contributed to the extinction, while others argue the impact was the dominant driver. Recent U–Pb geochronology places the main Deccan eruptive pulses partly before and partly after the boundary **[Inference: the relative contribution is still debated]** (Schoene et al., 2019; Hull et al., 2020).
- **Selectivity:** organisms with small body size, ectothermy in some cases (crocodilians, turtles, and amphibians fared comparatively well, possibly due to aquatic and burrowing refuges and low energetic demands), and detritus-based food webs were more resilient than large-bodied vertebrates and photosynthesis-dependent food chains. Sinking of surface-feeding plankton (planktonic foraminifera and coccolithophores) contrasted with benthic survival.
- **Aftermath:** placental mammals and birds (Neornithes) radiated; angiosperm forests reorganized; "fern spike" after the boundary as opportunistic recolonization; ecosystem recovery in the marine realm took around a million years (the Chicxulub crater recovery of local productivity within ~30,000 years in some estimates **[Inference]**).

```mermaid
flowchart TD
    A[Chicxulub impact ~66.0 Ma] --> B[Immediate effects:<br/>thermal pulse, wildfires, tsunamis]
    A --> C[Atmospheric loading:<br/>dust, soot, sulfate aerosols]
    C --> D[Impact winter:<br/>darkness and cooling]
    C --> E[Acid rain and ocean acidification]
    D --> F[Photosynthesis collapse]
    F --> G[Food web collapse]
    E --> G
    B --> G
    G --> H[Loss of non-avian dinosaurs,<br/>pterosaurs, marine reptiles,<br/>ammonites, planktonic taxa]
    H --> I[Survivors: small, burrowing,<br/>detritus-feeding, aquatic taxa]
    I --> J[Recovery radiation:<br/>mammals, birds, angiosperm forests]
```

---

### Patterns of Extinction Selectivity

Mass extinction selectivity differs from that in background times: the traits favoring survival in normal times may not help in mass extinctions (Jablonski, 1986, 2005).

| Pattern | Description | Examples |
| --- | --- | --- |
| Geographic range | Widely distributed genera survive better at times of both background and mass extinction, but **clade-level** geographic range (many widespread species) buffers against extinction more reliably than species-level range in mass events | Bivalves and gastropods in the end-Cretaceous |
| Body size | Larger-bodied taxa are often more at risk (K–Pg terrestrial vertebrates, no non-avian dinosaur over ~25 kg survived), though patterns vary (Lilliput effect: dwarfing among survivors after extinctions, e.g., end-Permian) | End-Permian, K–Pg |
| Metabolic rate and physiology | Taxa with poor respiratory control, hypercapnia sensitivity, or heavy calcification suffer more in hypoxic and acidified oceans | End-Permian |
| Trophic level and feeding strategy | Specialists, top predators, and suspension feeders dependent on primary production decline; detritus feeders survive | K–Pg |
| Habitat | Shallow tropical reef faunas frequently hit hard; deep-sea and high-latitude refugia may preserve taxa | Late Devonian, end-Triassic |
| Latitude | Tropical taxa often more susceptible, particularly under warming | End-Permian, Late Devonian |
| Reproductive strategy | Planktotrophic larvae (feeding larvae) more affected in some events; direct developers less | End-Cretaceous gastropods |
| Taxon-specific and clade-specific | Some lineages are more vulnerable (e.g., ammonoids, brachiopods vs. bivalves) | Multiple |

**Key Points**

- Mass extinctions can be **non-random** with respect to phylogeny and traits; certain clades are extinction-prone, while others are extinction-resistant.
- "Wanton" extinction (approximately random loss, Raup, 1991) may apply at the extreme of very severe events, whereas "field-of-bullets" scenarios imply that only some taxa are vulnerable. The distinction is an axis, not a binary **[Inference]**.
- **Lilliput effect:** temporary reduction in body size among survivors after extinction (Urbanek, 1993), documented after the end-Permian, end-Triassic, and other events.

---

### Consequences: Recovery and Evolutionary Restructuring

#### Recovery Dynamics

Recovery follows a general sequence:

1. **Survival interval:** low diversity, with disaster taxa dominating (e.g., *Lystrosaurus* on land, *Claraia* bivalves and microbialites in marine settings after the end-Permian).
2. **Recovery interval:** origination rates increase; ecosystems rebuild.
3. **Radiation phase:** diversification of survivors into vacated niches; new clades expand.

Recovery time is typically **several million years** (~5–10 Myr for ecosystem-scale recovery; diversity recovery can take 10+ Myr). Recovery length depends on:

- Severity of the extinction
- Persistence of environmental stress (delayed recovery after end-Permian)
- Availability of surviving lineages (ecological opportunity)
- Trophic complexity to be rebuilt

The recovery of diversity following a mass extinction can be modeled logistically. With $D(t)$ the diversity and $K$ the carrying capacity:

$$\frac{dD}{dt} = rD\left(1 - \frac{D}{K}\right)$$

where $r$ is the intrinsic net diversification rate; recovery time from post-extinction diversity $D_0$ to a fraction $f$ of $K$ is

$$t_f = \frac{1}{r}\ln\left[\frac{f\,(K - D_0)}{D_0\,(1 - f)}\right]$$

**Worked example:** Suppose $K = 1000$ genera, post-extinction diversity $D_0 = 100$, $r = 0.3$ per Myr, and $f = 0.9$:

$$t_{0.9} = \frac{1}{0.3}\ln\left[\frac{0.9 \times 900}{100 \times 0.1}\right] = \frac{1}{0.3}\ln(81) = \frac{4.394}{0.3} \approx 14.6 \text{ Myr}$$

Increasing the severity (smaller $D_0$) or decreasing $r$ lengthens recovery. **[Inference]** This logistic model is a simplification; real diversity dynamics are affected by geographic structure, environmental change, and clade-specific processes.

#### Macroevolutionary Consequences

- **Turnover of dominant groups:** the Paleozoic Evolutionary Fauna (brachiopods, crinoids, trilobites) was replaced by the Modern Evolutionary Fauna (mollusks, malacostracans, teleost fishes) following the end-Permian event (Sepkoski's three-fauna model: Cambrian, Paleozoic, Modern).
- **Vertebrate turnover:** end-Permian reset therapsid dominance in favor of archosaurs; end-Triassic cleared crurotarsans, favoring dinosaurs; K–Pg cleared non-avian dinosaurs, favoring mammals and birds.
- **Ecosystem restructuring:** the Mesozoic Marine Revolution (predation escalation) and shifts in reef builders (rugose and tabulate corals to scleractinians).
- **Decoupling of diversity and disparity:** morphological disparity can be sharply reduced by mass extinction but may recover more rapidly than taxonomic diversity **[Inference]**, and extinction can remove entire body plans (e.g., trilobites, blastoids).
- **Creative role:** mass extinctions can enhance the evolutionary success of surviving clades by opening niches (the "creative destruction" idea; Jablonski). Whether mass extinction increases overall macroevolutionary novelty is debated, because the survivors' traits and the post-extinction environment matter.
- **Decoupled macroevolution:** the traits and clades successful in mass extinctions differ from those that succeed during background times (Jablonski's **"three tiers of extinction"**: background, mass extinction with different rules, and rare catastrophic events).

#### Evolutionary Radiations After Mass Extinctions

- **Placental mammals, birds, and modern angiosperm forest structure** after the K–Pg extinction.
- **Dinosaur radiation** after the end-Triassic (and archosaur rise after the end-Permian).
- **Scleractinian coral, modern reef, and mollusk-dominated benthos** after the end-Permian and end-Triassic events.
- **Ray-finned fishes (teleosts), sharks, and ammonoid diversification** following Devonian and Triassic events.

---

### Data Analysis and Modeling

```mermaid
flowchart TD
    A[Fossil occurrence data<br/>PBDB, literature] --> B[Data cleaning<br/>taxonomic standardization, dating]
    B --> C[Standardize sampling<br/>rarefaction, SQS, coverage]
    C --> D[Estimate diversity<br/>and turnover rates]
    D --> E[Per-capita extinction and origination<br/>Foote's rates, capture-mark-recapture]
    D --> F[Detect extinction events<br/>changepoint, outlier tests]
    E --> G[Selectivity analysis<br/>trait and clade models]
    F --> G
    G --> H[Link to environmental proxies<br/>isotopes, sea level, temperature, LIP ages]
    H --> I[Causal inference and modeling<br/>Earth system, ecological network models]
```

#### Statistical and Computational Tools

| Approach | Purpose |
| --- | --- |
| Foote's per-capita rates | Estimate extinction and origination rates from range-through data |
| Capture–mark–recapture / Bayesian birth–death (PyRate) | Model preservation and estimate origination and extinction times and rates accounting for sampling |
| Rarefaction and SQS | Standardize diversity for sampling differences |
| Range-through vs. occurrence-based counts | Address the Signor–Lipps effect and edge effects |
| Confidence intervals on stratigraphic ranges (Marshall, 1990, 1994) | Estimate uncertainty in true extinction time from last occurrence |
| Phylogenetic comparative methods | Assess extinction selectivity and phylogenetic signal in extinction risk |
| U–Pb radiometric dating of ash beds (CA-ID-TIMS) | High-precision timing of extinction relative to LIP eruption |
| Geochemical proxies | $\delta^{13}C$ (carbon cycle perturbations), $\delta^{18}O$ (temperature), $\delta^{11}B$ (pH), $\delta^{34}S$, U isotopes ($\delta^{238}U$, anoxia extent), Hg and Hg/TOC (volcanism) |
| Earth system and biogeochemical models (e.g., GEOCARB, COPSE, cGENIE) | Simulate CO₂, temperature, oxygen, and ocean chemistry consequences of triggers |
| Ecological network and food web models | Explore cascading (secondary) extinctions after primary losses |
| Physiological modeling (aerobic habitat suitability, Metabolic Index) | Predict distributions of survival given temperature and oxygen changes (Deutsch et al., 2015, 2020) |

**Marshall's confidence interval** for the true extinction time of a taxon given its last occurrence: assuming fossil finds are uniformly distributed over the taxon's range with $n$ horizons and observed range length $R$, the $(1-\alpha)$ confidence interval extension beyond the last occurrence is

$$L_{\alpha} = R\left[(1-\alpha)^{-1/(n-1)} - 1\right]$$

**Worked example:** A taxon has $n = 6$ fossil occurrences spanning a range $R = 10$ m of section; for 95% confidence ($\alpha = 0.05$):

$$L_{0.05} = 10\left[(0.95)^{-1/5} - 1\right] = 10\left[1.0103 - 1\right] \approx 0.10 \times 1.03\ \text{... compute precisely}$$

Compute: $(0.95)^{-1/5} = e^{-\ln(0.95)/5} = e^{0.05129/5} = e^{0.010259} \approx 1.01031$, so

$$L_{0.05} \approx 10 \times 0.01031 = 0.103 \text{ m}$$

Hmm, this small value reflects the classic form with $\alpha$ interpreted as the probability that the true end lies beyond the interval; for a one-sided 95% interval Marshall's formula uses $\alpha$ as the confidence level parameter differently: the interval is $R\left[\alpha^{-1/(n-1)} - 1\right]$ with $\alpha = 0.05$ as the tail probability, giving

$$L = 10\left[(0.05)^{-1/5} - 1\right] = 10\left[e^{0.5991} - 1\right] = 10 \times (1.8206 - 1) = 8.21 \text{ m}$$

The second form is the standard one: the 95% one-sided confidence limit on the true extinction horizon extends about 8.2 m above the last observed occurrence for this sparsely sampled taxon, illustrating that rare taxa can have large uncertainty and can appear to go extinct before a boundary purely because of the Signor–Lipps effect. **[Inference: assumes uniform fossil recovery potential across the range; real preservation varies]**

#### Simulating a Mass Extinction with Selectivity

```python
import numpy as np

def simulate_mass_extinction(n_taxa=1000, kill_fraction=0.7,
                             size_selectivity=0.0, seed=42):
    """
    Simulate a mass extinction over n_taxa taxa, each with body size drawn
    from a lognormal distribution. Survival probability decreases with size
    according to size_selectivity (0 = random / 'wanton' extinction,
    larger = stronger selectivity against large taxa).
    Returns arrays of body sizes for survivors and victims, plus survival status.
    """
    rng = np.random.default_rng(seed)
    size = rng.lognormal(mean=0.0, sigma=1.0, size=n_taxa)

    # Standardize log-size to z-scores for a logistic extinction-probability model
    z = (np.log(size) - np.log(size).mean()) / np.log(size).std()

    # Baseline logit chosen so that overall mean extinction probability ~ kill_fraction
    # Solve numerically for intercept using bisection.
    def mean_ext_prob(intercept):
        p = 1.0 / (1.0 + np.exp(-(intercept + size_selectivity * z)))
        return p.mean()

    lo, hi = -10.0, 10.0
    for _ in range(100):
        mid = 0.5 * (lo + hi)
        if mean_ext_prob(mid) < kill_fraction:
            lo = mid
        else:
            hi = mid
    intercept = 0.5 * (lo + hi)

    p_ext = 1.0 / (1.0 + np.exp(-(intercept + size_selectivity * z)))
    dies = rng.random(n_taxa) < p_ext
    return size, dies

for sel in [0.0, 1.0, 2.0]:
    size, dies = simulate_mass_extinction(size_selectivity=sel)
    surv = ~dies
    print(f"selectivity={sel:.1f}: killed {dies.mean():.2%}, "
          f"median size survivors={np.median(size[surv]):.2f}, "
          f"median size victims={np.median(size[dies]):.2f}")
```

**Output** (illustrative; exact values depend on random draws)



```
selectivity=0.0: killed ~70%, median size survivors=~1.00, median size victims=~1.00
selectivity=1.0: killed ~70%, median size survivors=~0.6, median size victims=~1.3
selectivity=2.0: killed ~70%, median size survivors=~0.3, median size victims=~1.6
```

**Interpretation:** With no selectivity (a "wanton" or random kill), survivors and victims have similar size distributions. With increasing size selectivity, survivors shift toward smaller body sizes, mimicking patterns seen in the K–Pg terrestrial vertebrate record, and the median size of the fauna drops sharply, a possible contributor to post-extinction size reduction (Lilliput effect).

---

### Debates in Mass Extinction Research

| Issue | Positions |
| --- | --- |
| Are mass extinctions distinct or the tail of a continuum? | Raup and others suggest a continuous distribution of extinction magnitudes; others (Bambach) argue for two regimes with mass extinctions as discrete events |
| Single cause vs. multiple stressors | Impact vs. volcanism at the K–Pg; volcanic triggers with multiple kill mechanisms at the end-Permian |
| Speed and tempo | Instantaneous (impact) vs. protracted (volcanic and climate pulses); geochronology continuing to narrow durations |
| Periodicity | Raup & Sepkoski (1984) proposed a ~26-Myr periodicity in extinctions, linked to astronomical cycles (e.g., Nemesis star, Galactic plane crossing); statistical support is weak and the hypothesis is largely regarded as unsupported **[Inference]** |
| Gradual vs. sudden at the K–Pg | Some fossil groups (dinosaurs, ammonites, inoceramids) show decline before the boundary (partly attributable to the Signor–Lipps effect and sampling); the exact pre-boundary dynamics remain debated |
| Role of the Deccan Traps | Contributor to environmental stress vs. secondary to the impact |
| Rate of recovery | Delayed (~5–10 Myr, environmental stress) vs. faster in some regions and taxa (**[Inference]** recent studies of end-Permian recovery show heterogeneous rates) |
| Mass extinction as a creative force | Extinction removes competitors and opens niches, but the diversity of survivors depends on the persistence of clades and the nature of the event |
| Are "dead clade walking" patterns common? | Some lineages appear to be in decline before extinction events and do not recover (e.g., possibly ammonoids and other groups), but detection depends on sampling |

---

### The Sixth Mass Extinction

#### The Holocene/Anthropocene Biodiversity Crisis

Current extinction rates substantially exceed background rates. Estimates vary with the method and taxon set.

| Aspect | Details |
| --- | --- |
| Documented extinctions | Since 1500 CE, hundreds of vertebrate species and several thousand of all species are documented as extinct (IUCN Red List); vertebrate extinction rates are estimated at up to ~100 times the background rate (Ceballos et al., 2015) |
| Threatened species | The IUCN Red List categorizes tens of thousands of species as threatened; e.g., about a quarter of assessed mammal species and about 40% of amphibians are threatened **[Inference: proportions change with each Red List update]** |
| Global assessment | The IPBES (2019) Global Assessment estimated that around 1 million species are threatened with extinction, many within decades, without transformative change |
| Primary drivers | Habitat loss and land-use change, overexploitation (hunting and fishing), invasive species, pollution, and climate change (IPBES, ranked by global impact on land and sea) |
| Late Quaternary megafauna extinctions | Loss of megafauna (mammoths, giant ground sloths, *Diprotodon*, moa, etc.) in the last ~50,000–10,000 years, correlating with human arrival and, in part, with climate change; the relative contribution is debated (overkill vs. climate) |
| Island extinctions | Disproportionately high; birds on Pacific islands suffered massive losses following human colonization (e.g., moa in New Zealand, flightless rails across Polynesia) |
| Ocean effects | Warming, acidification, deoxygenation, overfishing, and coral bleaching |

**Key Points**

- Whether the current crisis qualifies as a "mass extinction" comparable to the Big Five depends on the metric. Current recorded losses (roughly 1–2% of assessed species since 1500) are well below the Big Five (≥75% of species), but the rate is very high, and the trajectory could reach mass extinction thresholds if all currently threatened species are lost (Barnosky et al., 2011).
- **Extinction debt:** many species that persist now are committed to eventual extinction because of past habitat loss; delayed extinction makes present counts underestimate future loss.
- **Comparison with past events:** the current crisis is driven by a single species and involves habitat conversion, overharvest, and invasions in addition to climate, differing from the geologic causes of prior events. Rapid anthropogenic CO₂ release is faster than nearly all past carbon perturbations except possibly the end-Permian and PETM pulses on comparable timescales **[Inference: rate comparisons depend on the time resolution of the geologic record]**.

Barnosky et al. (2011) benchmark: if all currently "critically endangered," "endangered," and "vulnerable" species (in the IUCN categories for the taxa assessed) went extinct within ~1000 years, and this extended to the entire biota, loss would approach the magnitude of the Big Five within a few centuries to millennia, but if only critically endangered and endangered species are lost, the timeline lengthens to several thousand years.

**Modern extinction rate calculation:** the extinction rate in extinctions per million species-years (E/MSY) is

$$E/MSY = \frac{N_{\text{extinct}}}{N_{\text{species}} \times t_{\text{years}}} \times 10^{6}$$

**Worked example:** If 100 of 5,000 mammal species (2%) went extinct over the last 500 years:

$$E/MSY = \frac{100}{5000 \times 500} \times 10^{6} = \frac{100}{2.5\times10^{6}}\times10^{6} = 40$$

so ~40 E/MSY, compared with a background rate estimated in the range of 0.1–1 E/MSY, yielding a factor of roughly 40–400 times background for this hypothetical mammal set **[Inference: illustrative numbers, not actual data]**.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| The dinosaurs' extinction was the largest mass extinction | The end-Permian was the largest; the K–Pg was one of five and is notable for the well-supported impact trigger |
| A single asteroid killed all the dinosaurs | The impact was the main proximate cause of the K–Pg event, but birds are living dinosaurs (Aves), and the extinction affected nearly all large-bodied land animals and many marine taxa |
| Mass extinctions happen instantaneously | Durations range from a few tens of thousands of years (end-Permian marine phase) to several million years for multi-pulse events (Late Devonian) |
| Mass extinctions are random wipeouts | Selectivity by geographic range, physiology, body size, and ecology is well documented, though the effects of selectivity vary among events |
| Recovery is rapid after extinction | Ecosystem and diversity recovery typically takes millions of years |
| The fossil record shows only true extinctions | Pseudoextinction (phyletic transformation), Signor–Lipps effect, and sampling artifacts complicate interpretation |
| Present extinction rates prove we are already in the sixth mass extinction as severe as the Big Five | Rates are extremely high relative to background, but cumulative losses are still smaller than those of the Big Five; the trajectory is what concerns researchers |
| Volcanism only cools the planet | Large igneous provinces can cause both short-term cooling (SO₂ aerosols) and long-term warming (CO₂, CH₄) |
| Extinction is always bad for evolution | Extinction opens ecological space and can promote radiations, but the loss of diversity and function is not compensated on human timescales |

---

### Study Questions

1. Define background extinction and mass extinction, and describe how each is quantified using the fossil record.
2. List the Big Five mass extinctions in order, with approximate ages and the leading proposed trigger for each.
3. Explain the Signor–Lipps effect and describe how Marshall's confidence intervals or Bayesian methods address it.
4. Compare the end-Permian and end-Cretaceous extinctions in terms of trigger, duration, kill mechanisms, selectivity, and recovery.
5. What evidence links the Siberian Traps to the end-Permian extinction, and what kill mechanisms are proposed?
6. Distinguish a "trigger" from a "kill mechanism," and give examples for the K–Pg and end-Triassic events.
7. Describe two patterns of extinction selectivity and explain how they differ between background and mass extinction regimes.
8. Using the logistic recovery model with $K = 500$ genera, $D_0 = 50$, and $r = 0.25$ per Myr, calculate the time for diversity to reach 80% of $K$.
9. Explain the Lilliput effect and Lazarus taxa, and discuss how each complicates interpretation of the fossil record.
10. Evaluate whether the current biodiversity crisis qualifies as a sixth mass extinction, using both rate-based and magnitude-based criteria.

---

**Conclusion**

Mass extinctions are geologically brief, globally significant biodiversity crises that repeatedly reorganized life's history. The Big Five each coincide with major environmental perturbations, most often large igneous province volcanism (end-Permian, end-Triassic, and probably contributing at other boundaries), glaciation and sea-level change (end-Ordovician), or bolide impact (end-Cretaceous), operating through kill mechanisms such as warming, acidification, anoxia, and collapse of primary production. Survival during these events depends on traits such as geographic range, physiology, body size, and trophic ecology, and recovery typically requires millions of years, producing new dominant groups and evolutionary radiations. Modern extinction rates are far above background levels and are driven primarily by human activity, raising the concern that the biosphere is entering a sixth mass extinction if current trajectories continue. **[Inference]** The relative contributions of multiple stressors to individual past extinctions, and the degree to which past events inform projections for the present, remain active areas of research.

**Related Topics**

- Adaptive radiation and post-extinction recovery
- Punctuated equilibrium versus phyletic gradualism
- Large igneous provinces and Earth system feedbacks
- Ocean anoxia, acidification, and geochemical proxies
- Phylogenetic and paleontological methods for diversification analysis
- Species selection and clade selection
- Island biogeography and extinction risk
- Conservation biology: IUCN Red List, extinction debt, and de-extinction debates
- Paleoclimate: greenhouse–icehouse transitions and the carbon cycle
- Macroevolutionary patterns: diversification rates, disparity, and evolutionary faunas
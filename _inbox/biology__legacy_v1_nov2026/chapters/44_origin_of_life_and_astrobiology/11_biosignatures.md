## Biosignatures


### Overview

A **biosignature** is any substance, object, or pattern whose origin requires a biological agent. It can be a gas in a planetary atmosphere, an isotopic ratio in a rock, a molecule with a handedness bias, a layered microbial structure, a mineral produced by metabolism, or a repeating temporal cycle. The term is used for **potential** biosignatures until non-biological explanations have been excluded. A claim is not established merely because a candidate signal has been detected.

Biosignatures are the observable targets of the **search for life beyond Earth**, and they also underlie the interpretation of the oldest traces of life in Earth's rock record. The central difficulty is that Earth provides only one known biosphere with one origin. Predictions for life elsewhere extrapolate from this single example, and every candidate signature has at least one abiotic pathway that can mimic it under some conditions.

**Key Points**

- A useful biosignature must be **reliable** (few abiotic false positives), **survivable** (persists long enough to be observed), and **detectable** (measurable with available instruments).
- Biosignatures are interpreted in **planetary and geologic context**. A single measurement is rarely diagnostic.
- **False positives** (abiotic signals that look biological) and **false negatives** (inhabited worlds with no detectable signal) both occur. Early Earth is a documented false-negative example for oxygen.
- Biosignatures fall into broad classes: atmospheric gases and chemical disequilibrium, surface signatures, isotopic fractionation, molecular patterns (including homochirality), morphological and textural structures, mineral signatures, temporal cycles, and **agnostic** signatures that do not assume Earth-like biochemistry.
- Evidence should be weighed probabilistically and reported with explicit confidence, for example with the **Ladder of Life Detection** and the **Confidence of Life Detection (CoLD) scale**.
- Several landmark claims (ALH84001, Viking, Archean microfossils, Venus phosphine, K2-18 b) were later challenged. This history motivates strict standards of evidence.
- No extraterrestrial biosignature has met the community standard for confirmation as of this writing. Recent claims and mission details are flagged **(verify)** where they may have changed.

### Conceptual Framework

#### Definitions and related terms

| Term | Meaning |
| --- | --- |
| **Biosignature** | Substance, object, or pattern whose origin requires life |
| **Potential biosignature** | A candidate whose biological origin has not been demonstrated |
| **Biomarker** | A molecule (often organic) of biological origin, such as a lipid or pigment, usually used in geochemistry |
| **Technosignature** | A measurable property that provides evidence of technology (for example narrowband radio signals or industrial gases). Distinct from a biosignature |
| **Abiotic (non-biological) false positive** | Signal produced without life that mimics a biosignature |
| **False negative** | Life is present, but its signal is absent or undetectable |
| **Contaminant** | Biological or organic material introduced from Earth, from the instrument, or from the sampling process |
| **Agnostic biosignature** | A signature defined by general properties (such as complexity or abundance patterns) rather than Earth-specific molecules |

#### Classification dimensions

Biosignatures can be classified along several independent axes:

- **Product versus process:** a *static* biosignature is a product (a molecule or fossil), and a *dynamic* biosignature is a process in action (metabolic flux, seasonal cycling).
- **Extant versus extinct life:** gases and temporal cycles reflect living biospheres, while isotopic patterns, biomarkers, and fossils can record past life.
- **Remote versus in situ:** remote signatures are observed by spectroscopy at interstellar distances, and in situ or sample-based signatures are measured by landers, rovers, or laboratory instruments.
- **Earth-centric versus agnostic:** Earth-centric searches target known biochemistry (for example L-amino acids, O₂), while agnostic searches look for general statistical or thermodynamic signs.

#### Criteria for a good biosignature

Following the widely cited NASA astrobiology framework, a signature is judged by:

| Criterion | Question |
| --- | --- |
| **Reliability** | How likely is it that the signal arises abiotically? |
| **Survivability** | Will the signal persist against degradation (radiation, oxidation, geologic processing)? |
| **Detectability** | Is it measurable above the noise, given the instrument and the distance? |

Biological origin cannot be settled by one property. A strong case combines several independent lines of evidence, each with a low abiotic probability, in an environment where life is plausible.

#### Distinguishing life from non-life

Life is a far-from-equilibrium chemical system that builds and maintains order. Typical hallmarks, and the abiotic behaviors that can mimic them, are summarized below.

| Property of life | Biosignature expression | Abiotic mimic |
| --- | --- | --- |
| Sustained **chemical disequilibrium** | Coexisting oxidized and reduced gases | Photochemistry, volcanism, hydrogen escape |
| **Selectivity** | Enantiomeric excess, narrow subset of possible molecules | Mineral surfaces, circularly polarized radiation, meteoritic enantiomeric excess |
| **Metabolic fractionation** | Isotopic depletion in light isotopes | Fischer–Tropsch synthesis, thermal and equilibrium fractionation |
| **Structural complexity** | Cells, biofilms, layered mats | Mineral self-organization (crystal aggregates, silica-carbonate "biomorphs") |
| **Non-random abundance patterns** | Even- or odd-carbon preferences, amino acid distributions | Abiotic distributions can be smooth, but some abiotic processes yield patterns |
| **Periodic activity** | Seasonal or diurnal cycling | Geochemical or atmospheric cycling |

#### Bayesian view of evidence

Evidence for life is probabilistic. With $L$ meaning "life is present" and $D$ the observation:

$$\frac{P(L\mid D)}{P(\neg L\mid D)} = \frac{P(D\mid L)}{P(D\mid \neg L)}\cdot\frac{P(L)}{P(\neg L)}$$

The first factor on the right is the **likelihood ratio**, and the second is the **prior odds**. Two consequences matter in practice:

- When abiotic chemistry in an environment is poorly understood, $P(D\mid\neg L)$ is poorly constrained, so the likelihood ratio is uncertain.
- When the prior probability of life is very low (for example a bare, dry, irradiated surface), even a signal with a high likelihood ratio does not give a high posterior probability.

### Classes of Biosignature

```mermaid
flowchart TD
    A["Biosignatures"] --> B["Remote sensing"]
    A --> C["In situ and sample analysis"]
    B --> B1["Atmospheric gases"]
    B --> B2["Chemical disequilibrium"]
    B --> B3["Surface signatures: red edge, pigments"]
    B --> B4["Temporal cycles"]
    C --> C1["Isotopic fractionation"]
    C --> C2["Molecular: chirality, lipids, abundance patterns"]
    C --> C3["Morphological and textural"]
    C --> C4["Mineralogical"]
    C --> C5["Agnostic: complexity, ML on spectra"]
    B1 --> D["Evaluate in context"]
    B2 --> D
    B3 --> D
    B4 --> D
    C1 --> D
    C2 --> D
    C3 --> D
    C4 --> D
    C5 --> D
    D --> E["Rule out contamination and abiotic sources"]
    E --> F["Independent lines of evidence and replication"]
```

| Class | Example signatures | Detection mode | Principal confounders |
| --- | --- | --- | --- |
| Atmospheric gases | O₂, O₃, CH₄, N₂O, CH₃Cl, DMS | Transmission, emission, reflected-light spectra | Photolysis, volcanism, serpentinization, hydrogen escape |
| Chemical disequilibrium | O₂ + CH₄, O₂ + reduced gases | Same | Model dependence, abiotic sinks and sources |
| Surface | Vegetation red edge, pigments, biofluorescence | Reflected-light spectra, polarization | Minerals with sharp reflectance edges, clouds |
| Isotopic | Light-carbon enrichment in organics, sulfur isotope patterns | Mass spectrometry | Abiotic fractionation, thermal processing |
| Molecular | Homochirality, hopanes and steranes, odd/even patterns | GC-MS, chiral separation | Contamination, meteoritic delivery, racemization |
| Morphological | Stromatolites, microfossils, microbial mats | Imaging, microscopy | Abiotic mineral textures |
| Mineralogical | Biominerals, redox reaction fronts | Raman, X-ray, electron microscopy | Diagenesis, abiotic redox chemistry |
| Temporal | Seasonal gas cycles | Long-baseline monitoring | Seasonal geochemistry, transport |
| Agnostic | Molecular complexity, machine-learned patterns | Mass spectrometry | Abiotic complex chemistry |

### Atmospheric Biosignatures

#### Why atmospheres

An atmosphere integrates the activity of an entire biosphere and is accessible by spectroscopy at interstellar distances. Life on Earth strongly modifies the atmosphere's composition. Photosynthesis,

$$6\,\mathrm{CO_2} + 6\,\mathrm{H_2O} \rightarrow \mathrm{C_6H_{12}O_6} + 6\,\mathrm{O_2}$$

releases oxygen, and microbial methanogenesis releases methane. The modern atmosphere contains about 21% O₂, an amount that would be rapidly consumed by reactions with reduced species if photosynthesis stopped.

#### Principal gases

| Gas | Biological source on Earth | Spectral features (approximate) | Abiotic sources and caveats |
| --- | --- | --- | --- |
| **O₂** | Oxygenic photosynthesis | A-band near 0.76 µm; weaker bands near 0.69 and 1.27 µm | Water photolysis with hydrogen escape; CO₂ photolysis; see below |
| **O₃** | Photochemical product of O₂ | UV Hartley–Huggins bands; 9.6 µm in the mid-infrared | Forms wherever O₂ is present, including abiotic cases. Detectable even at low O₂ because of strong UV absorption [model-dependent] |
| **CH₄** | Methanogenesis (archaea), wetlands, ruminants | Bands near 1.65, 2.3, 3.3, and 7.7 µm | Serpentinization, volcanism, cometary delivery, impact chemistry |
| **N₂O** | Microbial nitrification and denitrification | Bands near 4.5, 7.8, and 17 µm | Largely biological on Earth, with small abiotic sources (lightning, photochemistry), and weak features that are hard to detect |
| **CH₃Cl** | Marine algae, terrestrial plants, fungi | Bands near 3.3, 6.9, and 13.7 µm | Possible abiotic sources from volcanism and chemistry [limited understanding] |
| **Dimethyl sulfide (DMS)** | Marine phytoplankton | Features overlapping with CH₄ and ethane near 3.4 µm | Detected abiotically in a comet (67P/Churyumov–Gerasimenko) and in interstellar chemistry |
| **NH₃** | Nitrogen fixation, decomposition | Mid-infrared bands | Rapidly photolyzed. Difficult to sustain abiotically in oxidizing atmospheres [Inference] |
| **PH₃** (phosphine) | Anaerobic bacterial reduction of phosphate (traces) | Millimeter rotational line; infrared bands | Not known to be produced in significant abundance on rocky planets by abiotic processes, but an upper-atmosphere or volcanic source cannot be fully excluded [debated] |

Band positions are approximate and overlap, so retrievals with high spectral resolution and broad wavelength coverage are required to distinguish species.

The list of candidate gases is much larger. A systematic compilation of small molecules that could be produced by life lists thousands of volatile compounds, but most would not accumulate to detectable levels or would be spectrally indistinct.

#### Chemical disequilibrium

Lovelock proposed that a strongly non-equilibrium atmosphere signals life. Oxygen and methane react,

$$\mathrm{CH_4} + 2\,\mathrm{O_2} \rightarrow \mathrm{CO_2} + 2\,\mathrm{H_2O}$$

so their coexistence at high abundance requires continuous replenishment. Methane in the modern atmosphere has a lifetime of roughly a decade, so the steady-state atmospheric burden $B$ equals the net source flux $F$ times the lifetime $\tau$:

$$B = F\,\tau$$

The thermodynamic driving force of a reaction is the Gibbs free energy change,

$$\Delta G = \Delta G^{\circ} + RT\ln Q$$

where $Q$ is the reaction quotient. An atmosphere in which species coexist far from the equilibrium composition of their reaction network has a large potential free-energy release. Quantitative disequilibrium metrics (the free energy released if the atmosphere and ocean reached equilibrium) have been used to compare Earth through time with other planets. These calculations depend on assumed atmosphere–ocean chemistry [model-dependent].

#### Oxygen and its false positives

Oxygen is the strongest known atmospheric biosignature on Earth, because oxygenic photosynthesis by cyanobacteria and their descendants produced nearly all of it. Earth's atmosphere remained nearly oxygen-free until the **Great Oxidation Event** (about 2.4 Ga) and rose again in the Neoproterozoic (about 0.8 to 0.55 Ga). Abiotic routes to atmospheric O₂ include:

| Abiotic route | Conditions | Spectral discriminators |
| --- | --- | --- |
| **Runaway greenhouse and hydrogen escape** | Planets around young, luminous M dwarfs with a long pre-main-sequence phase lose ocean water by photolysis, leaving O₂ | Presence of dense O₂ with strong O₂–O₂ collisional absorption (O₄ features near 1.06 and 1.27 µm), and no ocean glint or abundant water vapor |
| **CO₂ photolysis** | Low-hydrogen, CO₂-rich atmospheres around stars with high far-UV flux, where reactive-gas sinks are weak | Elevated CO, often accompanying abiotic O₂ |
| **Low non-condensable gas inventory** | Little N₂ or Ar to suppress water-vapor transport to the upper atmosphere, so photolysis proceeds rapidly | Atmosphere composition and surface pressure |
| **Water photolysis, and outgassing of volcanic reductants being too low** | Weak sinks for O₂ | Context (surface liquid water, volcanic gases) |

Planetary context, meaning the stellar UV spectrum and evolutionary history, atmospheric pressure, CO and CO₂ abundance, and evidence of liquid water, is therefore required to interpret O₂. The absence of CO, the presence of O₄ in the right amounts, and independent evidence of an ocean can help identify O₂ as likely biogenic, but they do not give proof.

#### False negatives

Life can exist without producing a detectable signal:

- **Early Earth** hosted life for roughly 1.5 billion years before atmospheric O₂ accumulated, so a distant observer would have seen no O₂ or O₃.
- **Oxygen sinks** (reduced volcanic gases, dissolved ferrous iron in oceans) can consume O₂ and keep it below detection even with active oxygenic photosynthesis.
- **Methane in an anoxic biosphere** can accumulate to large abundances, as in the Archean, but if a hazy atmosphere forms (organic haze), spectral features can be partly masked.
- **Subsurface and ocean-covered biospheres**, such as a hypothetical biosphere beneath an ice shell, produce little or no atmospheric signal.
- **Low biomass or low productivity** may leave the flux of gases below the detection threshold.

An "Earth-like" biosignature therefore corresponds to several spectral states across Earth's history, so exoplanet surveys should consider anoxic, methane-rich, and weakly oxygenated cases as well as modern Earth.

#### Detectability

For a transiting planet, the signal-to-noise ratio of a spectral feature of depth $\Delta\delta$ builds with repeated observations as

$$\mathrm{SNR} = \frac{\Delta\delta}{\sigma_1}\sqrt{N_{\mathrm{transits}}}$$

where $\sigma_1$ is the noise per transit. For small planets, $\Delta\delta$ is of order tens to hundreds of parts per million even for favorable M-dwarf systems, so detecting a terrestrial-planet biosignature gas can require tens to hundreds of transits [approximate; model-dependent]. Instrumental systematic noise floors and stellar contamination (unocculted starspots and faculae) can prevent the noise from decreasing as $1/\sqrt{N}$, which is a main limitation for current telescopes.

#### Recent case: K2-18 b

JWST observations of the sub-Neptune K2-18 b reported methane and carbon dioxide in 2023 and, in 2025, a tentative signal attributed to dimethyl sulfide or dimethyl disulfide. Independent reanalyses did not find robust statistical support for the sulfur-bearing molecules, and the nature of the planet itself (an ocean-covered "hycean" world versus alternatives such as a gas-rich interior without a liquid surface) is debated **(verify latest results)**. It serves as an illustration of why candidate detections must be treated at a low confidence level until replicated.

### Surface and Remote-Sensing Biosignatures

#### Vegetation red edge

Chlorophyll absorbs strongly in the red (near 680 nm), whereas leaf cell structure scatters near-infrared light strongly. This causes a sharp rise in reflectance from the red to the near-infrared near 700 to 750 nm, the **red edge**. Earthshine (light reflected from Earth onto the dark part of the Moon) shows this feature at a few percent level. The standard remote-sensing index is

$$\mathrm{NDVI} = \frac{\rho_{\mathrm{NIR}} - \rho_{\mathrm{Red}}}{\rho_{\mathrm{NIR}} + \rho_{\mathrm{Red}}}$$

where $\rho$ is reflectance. NDVI is calibrated to terrestrial plants and is not a universal metric.

| Aspect | Details |
| --- | --- |
| **Strength** | Strong, global signal on Earth, in principle detectable in disk-integrated light |
| **Detectability limits** | Clouds and ocean cover dilute the signal, so a disk-averaged red edge is only a few percent |
| **Alternative pigments** | Photosynthesis around M dwarfs may use different pigments, with absorption and edges shifted into the near-infrared, so the red edge could appear at other wavelengths [Inference] |
| **Abiotic mimics** | Some minerals produce sharp reflectance edges at other wavelengths |
| **Earth-history caveat** | Land plants appeared only in the last roughly 500 million years, so for most of Earth's history no red edge existed |

#### Pigments, fluorescence, and polarization

- **Pigments** such as chlorophylls, carotenoids, and bacteriochlorophylls absorb at characteristic wavelengths, and spectral libraries of microbial and mineral surfaces are used for comparison.
- **Biofluorescence** in some corals and organisms may produce detectable emission under particular stellar illumination [limited evidence for planetary detectability].
- **Circular polarization** of reflected light can arise from homochiral biomolecules, but the signal is very small and demands high instrument sensitivity.
- **Seasonal variation** in the reflectance of a surface can distinguish a biological cycle from a mineral one, but it requires long monitoring.

### Isotopic Biosignatures

Biological reactions are faster for lighter isotopes, which leads to **kinetic isotope fractionation**. Isotope ratios are reported in delta notation. For carbon, with $R = {}^{13}\mathrm{C}/{}^{12}\mathrm{C}$:

$$\delta^{13}\mathrm{C} = \left(\frac{R_{\mathrm{sample}}}{R_{\mathrm{standard}}} - 1\right)\times 1000\ \text{‰}$$

The reference standard is VPDB, with $R_{\mathrm{standard}} \approx 0.0111802$ (the exact value depends on the reference scale used).

| System | Typical signature | Notes |
| --- | --- | --- |
| **Carbon fixation by RuBisCO** | Organic carbon depleted in ¹³C by roughly 20 to 30‰ relative to the source CO₂ | Typical marine organic matter has $\delta^{13}\mathrm{C}$ near −25‰ while marine carbonate is near 0‰ |
| **Other carbon-fixation pathways** | Different fractionations (for example, acetyl-CoA pathway organisms can show much larger depletions) | Pathway differences complicate interpretation |
| **Biogenic methane** | Strongly depleted in ¹³C, often −50‰ to −110‰ | Overlaps with some thermogenic and abiotic methane |
| **Sulfur** | Microbial sulfate reduction fractionates ${}^{34}\mathrm{S}$ by tens of per mil | Pre-2.4 Ga sulfur mass-independent fractionation records an anoxic atmosphere and is not a direct biosignature |
| **Clumped isotopologues** (for example ${}^{13}\mathrm{CH_3D}$ and ${}^{12}\mathrm{CH_2D_2}$ in methane) | Bond-ordering patterns differ between microbial, thermogenic, and some abiotic methane | Can discriminate formation temperature and mechanism, and is under development |

**Abiotic confounders.** Fischer–Tropsch-type synthesis (gas-phase reduction of CO or CO₂ by H₂ on mineral catalysts) can produce organics with depleted ${}^{13}\mathrm{C}$, and thermal processes alter isotope ratios of organic matter. Isotope data alone therefore support, but do not prove, a biological origin. Isotope patterns are most informative when combined with morphological, molecular, and geologic context.

On Mars, carbon isotope values measured by Curiosity in some samples show strong ${}^{13}\mathrm{C}$ depletion in organic-bearing material, which has been discussed as consistent with several biological and non-biological processes **(verify)**, and no firm conclusion has been drawn.

### Molecular Biosignatures

#### Homochirality

Many biomolecules are chiral, meaning they exist as non-superimposable mirror-image forms (enantiomers). Terrestrial proteins use almost exclusively L-amino acids, and nucleic acids and sugars use D-sugars. Abiotic synthesis normally produces a roughly **racemic** (50:50) mixture. The enantiomeric excess is

$$\mathrm{ee} = \frac{|[L]-[D]|}{[L]+[D]}\times 100\%$$

A large, consistent ee in several amino acids is a classic target of in situ life-detection instruments, but there are caveats:

- **Meteorites** such as Murchison contain amino acids with small L-enantiomer excesses in some non-protein amino acids (for example isovaline, up to roughly 18%), so a small excess alone is not diagnostic.
- **Racemization** gradually erases ee over time at a rate that depends on temperature, pH, and the amino acid. If the interconversion rate constant is $k$ (per year, in each direction), a pure enantiomer decays as

$$\mathrm{ee}(t) = \mathrm{ee}_0\,e^{-2kt}$$

with $k$ strongly temperature-dependent, following $k = A\,e^{-E_a/(RT)}$. On cold, deeply buried material, ee can persist for geologic time, whereas at the warm, irradiated surface it is lost more quickly.

- A homochiral signal on a world with **non-Earth biochemistry** might be present with the opposite handedness or on different monomers, so a strategy that checks for any ee in any chiral monomers is more general than a test only for L-amino acids.
- Samples from the carbonaceous asteroid Bennu reported a wide range of amino acids with essentially racemic distributions, which indicates that abundant amino acids can form abiotically without a chirality bias **(verify)**.

#### Lipid biomarkers

Lipids are stable and can be preserved for billions of years in suitable rocks. Examples:

| Biomarker class | Biological origin | Comment |
| --- | --- | --- |
| **Hopanes** | Diagenetic products of bacteriohopanepolyols in bacterial membranes | Widespread. 2-methylhopanes were once linked to cyanobacteria, but are produced by other bacteria, so their diagnostic value is limited |
| **Steranes** | Diagenetic products of sterols made by eukaryotes | Used to date the origin of eukaryotes. Claims of Archean steranes were later attributed to contamination |
| **Archaeal ether lipids** (for example GDGTs) | Archaeal membranes | Preservable. Can indicate temperature in some settings |
| **n-Alkanes and fatty acids** | Plant waxes, microbial membranes | Show chain-length preferences |
| **Isoprenoids** (for example pristane, phytane) | Derived from chlorophyll phytol and archaeal lipids | Ratios used in geochemistry |

#### Abundance patterns

Life builds molecules from a limited set of building blocks, which McKay called the "Lego principle." A biological sample often shows a **non-random distribution** of related compounds:

- **Amino acids:** life uses about 20 protein amino acids out of hundreds of possible structures, whereas abiotic synthesis (as in meteorites) tends to give a broad mixture dominated by simple, low-mass amino acids such as glycine and alanine, with abundance decreasing with molecular size.
- **Carbon-number preference:** many lipids show an even-over-odd preference (fatty acids) or odd-over-even preference (plant n-alkanes), whereas abiotic synthesis gives a smooth distribution. The odd-over-even preference is quantified by a **carbon preference index**, with values near 1 for smooth distributions.
- **Fatty-acid and amino-acid patterns in ice grains:** laboratory work suggests that impact-ionization mass spectrometers could distinguish biotic from abiotic patterns in plume particles from icy ocean moons, which motivates mission instrumentation **(verify current instrument status)**.

#### Organic detection on Mars

The Curiosity rover has detected organic molecules, including thiophenes, aromatic and aliphatic compounds, in roughly 3-billion-year-old mudstones at Gale crater. A later analysis reported long-chain alkanes (decane, undecane, and dodecane) in a drilled sample, which could be fragments of fatty acids, though non-biological origins remain possible [reported]. Organics preserved in ancient rock show that preservation of organic carbon is possible there. They do not establish a biological source.

### Morphological, Textural, and Mineralogical Biosignatures

#### Stromatolites and microbial mats

**Stromatolites** are layered sedimentary structures formed by microbial mats trapping and binding sediment or precipitating minerals. **Microbially induced sedimentary structures (MISS)** are textures formed when mats interact with sediment. Candidate occurrences from the early Archean include:

| Occurrence | Approximate age | Status |
| --- | --- | --- |
| Strelley Pool Formation (Western Australia) | ~3.43 Ga | Widely discussed as biogenic, with ongoing debate on some features |
| Dresser Formation (Western Australia) | ~3.48 Ga | Stromatolite-like structures and MISS reported, with debate |
| Isua Greenstone Belt (Greenland) | ~3.7 Ga | Claimed stromatolites were challenged on the basis of abiotic deformation features [disputed] |

#### Microfossils

Microscopic filaments and cell-like objects in ancient chert were interpreted in the 1990s as the oldest fossils. Subsequent reanalysis argued that some of the structures could be abiotic carbon-rich mineral textures (a long-running controversy over the Apex chert). The lesson is that **morphology alone is weak evidence**, because mineral growth can generate shapes that resemble cells.

#### Biominerals and redox fronts

- **Biominerals:** organisms produce minerals under biological control, such as magnetite chains in magnetotactic bacteria, which have crystal sizes, shapes, and chain arrangements that are hard to produce abiotically.
- **Redox reaction fronts and "leopard spots":** a 2025 study of the Perseverance rover's "Sapphire Canyon" mudstone sample from Cheyava Falls in Jezero crater described reddish spots with reaction-front rims containing iron phosphate (vivianite) and iron sulfide (greigite) alongside organic carbon. The authors described the features as a **potential biosignature**, because on Earth similar mineral assemblages commonly form through microbial redox reactions, but they did not rule out abiotic explanations [reported]. A decisive test requires returning the sample to Earth for laboratory analysis, and the sample-return program's future has been uncertain **(verify)**.
- **ALH84001:** a 1996 claim that a Martian meteorite contained carbonate globules, polycyclic aromatic hydrocarbons, magnetite grains, and nanostructures as evidence of past life. Most of these features have plausible abiotic explanations, and the claim is not accepted as demonstrated.

### Temporal and Dynamic Biosignatures

A **dynamic biosignature** records activity over time:

- **Seasonal cycles** in atmospheric CO₂ driven by terrestrial photosynthesis, or in CH₄ from wetlands.
- **Diurnal cycles** in gas fluxes driven by light-dependent metabolism.
- **Mars methane:** Curiosity's tunable laser spectrometer reported a low background level of methane with seasonal variation and occasional transient spikes, whereas the ExoMars Trace Gas Orbiter reported very low upper limits in the atmosphere. Reconciling the two datasets is unresolved, and possible explanations involve near-surface processes, localized release, and measurement differences [debated].

Dynamic signatures are potentially strong because few abiotic processes mimic biological cycling, but they require long observation baselines and models of seasonal geochemistry.

### Agnostic Biosignatures

An **agnostic biosignature** is a signature of life that does not depend on Earth-specific chemistry. The motivation is that life elsewhere may use different monomers or solvents.

| Approach | Idea | Status |
| --- | --- | --- |
| **Molecular complexity and assembly theory** | Molecules with a high *molecular assembly index* (a measure of the minimum number of steps needed to construct a molecule) found in abundance are proposed to indicate selection | Proposed as a measurable mass-spectrometry criterion, with ongoing debate about whether the metric is truly diagnostic and whether abiotic processes can produce high-complexity molecules [contested] |
| **Abundance distributions** | Biology produces distinctive, non-random distributions of molecular weights and structures | Supported by laboratory comparisons, with limited testing on non-Earth samples |
| **Machine learning on mass spectra** | Classifiers trained on pyrolysis GC-MS data from biotic and abiotic samples separate them with high accuracy (about 90% reported in one study) | Promising, but generalization to unfamiliar chemistries and non-terrestrial matrices is not demonstrated [reported] |
| **Thermodynamic and network-based metrics** | Look for sustained disequilibrium or autocatalytic chemical network structure | Mostly theoretical |
| **Planetary-scale agnostic metrics** | Energy-use and entropy-production signatures, or atmospheric chemical network structure | Early-stage |

Agnostic methods have the advantage of generality, but they have a higher risk of false positives because they cannot rely on the known specificity of Earth biochemistry.

### Preservation and Taphonomy

A biosignature is useful only if it survives. **Taphonomy** is the study of processes that affect an organism or a signal after production.

| Factor | Effect |
| --- | --- |
| **Ionizing radiation** | Cosmic rays break down organic molecules in the upper meter or two of airless or thin-atmosphere surfaces such as Mars. Estimates indicate that drilling to a depth of order 1.5 to 2 m is needed to reach organics that have survived hundreds of millions of years of exposure, which is the rationale for the 2 m drill on ESA's Rosalind Franklin rover [approximate] |
| **Oxidants** | Perchlorates and peroxides on Mars can degrade organics, especially when heated during analysis |
| **Thermal alteration and burial** | Increases in temperature and pressure convert biomolecules to more stable hydrocarbons (diagenesis, catagenesis) and eventually to graphite |
| **Aqueous alteration** | Fluids can dissolve or replace biological minerals and structures |
| **Mineral hosts** | Fine-grained clays, silica (chert), and evaporite sulfates can protect organics and cell structures |
| **Racemization** | Erases enantiomeric excess over time, strongly temperature-dependent |

The same sites can be both good for habitability and poor for preservation, so mission planners select locations (for example ancient lake sediments and delta deposits) that favor both.

### Contamination

**Forward contamination** (Earth organisms and organics carried by spacecraft) and **terrestrial laboratory contamination** can produce false positives. Historical examples:

- Early Archean "biomarker" hydrocarbons (steranes and hopanes) reported in 2.7 Ga rocks were later shown to have entered the rocks after deposition, through drilling and sample handling.
- Chloromethanes detected by the Viking Mars landers were initially attributed to terrestrial cleaning solvents, and later work showed that Martian organic material heated with perchlorate can also generate such compounds. The question is still debated.

Mitigation includes cleanroom assembly and sterilization, procedural blanks, the use of tracer compounds, analysis of reference standards, and independent confirmation in different laboratories.

### Evaluating the Evidence

#### Ladder of Life Detection and the CoLD scale

The **Ladder of Life Detection** is a conceptual framework that organizes the questions a claim must answer, in order: is there a real signal, is it free of contamination, can abiotic processes be excluded, does it fit a plausible environment for life, and is it supported by independent evidence. The **Confidence of Life Detection (CoLD) scale** provides a seven-level reporting framework running, in outline, from detection of a potential signal, through exclusion of contamination, assessment of non-biological sources, consideration of prior probability, and additional independent lines of evidence, to replication and community-level confirmation. Level wording here is paraphrased.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" role="img">
<title>Evidence Ladder for Biosignature Claims (svg_diagram)</title>
<text x="350" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Evidence Ladder for Biosignature Claims (svg_diagram)</text>
<rect x="30" y="260" width="120" height="70" fill="#4aa3df" fill-opacity="0.45" stroke="currentColor" />
<text x="90" y="284" text-anchor="middle" font-size="11" fill="currentColor">1. Detect</text>
<text x="90" y="300" text-anchor="middle" font-size="11" fill="currentColor">a signal</text>
<rect x="160" y="220" width="120" height="110" fill="#6cc24a" fill-opacity="0.45" stroke="currentColor" />
<text x="220" y="244" text-anchor="middle" font-size="11" fill="currentColor">2. Exclude</text>
<text x="220" y="260" text-anchor="middle" font-size="11" fill="currentColor">contamination</text>
<rect x="290" y="180" width="120" height="150" fill="#f2b134" fill-opacity="0.45" stroke="currentColor" />
<text x="350" y="204" text-anchor="middle" font-size="11" fill="currentColor">3. Rule out</text>
<text x="350" y="220" text-anchor="middle" font-size="11" fill="currentColor">abiotic sources</text>
<rect x="420" y="140" width="120" height="190" fill="#e5a13d" fill-opacity="0.45" stroke="currentColor" />
<text x="480" y="164" text-anchor="middle" font-size="11" fill="currentColor">4. Independent</text>
<text x="480" y="180" text-anchor="middle" font-size="11" fill="currentColor">lines of evidence</text>
<rect x="550" y="100" width="120" height="230" fill="#e5533d" fill-opacity="0.45" stroke="currentColor" />
<text x="610" y="124" text-anchor="middle" font-size="11" fill="currentColor">5. Replication</text>
<text x="610" y="140" text-anchor="middle" font-size="11" fill="currentColor">and consensus</text>
<line x1="30" y1="352" x2="670" y2="352" stroke="currentColor" stroke-width="1.5" />
<polygon points="670,347 681,352 670,357" fill="currentColor" />
<text x="350" y="376" text-anchor="middle" font-size="12" fill="currentColor">Increasing confidence in a biological origin</text>
</svg>

#### Detection standards in practice

| Principle | Practice |
| --- | --- |
| **Multiple independent lines of evidence** | Combine, for example, isotopic, molecular, morphological, and mineral data from one sample |
| **Context first** | Measure geologic setting, temperature, pH, water chemistry, and radiation history before interpreting a signal |
| **Null hypothesis of abiotic origin** | Treat non-biological explanations as the default, and consider them thoroughly |
| **Blinded or independent analysis** | Reduce analyst bias, replicate in separate laboratories |
| **Transparent uncertainty** | State assumptions, prior probabilities, and the confidence level reached |
| **Calibration on Earth** | Test methods on Earth analogue sites and on known abiotic samples, including meteorites and laboratory abiotic syntheses |

### Case Studies: Lessons from Past Claims

| Case | Claim | Outcome | Lesson |
| --- | --- | --- | --- |
| **Viking landers (1976)** | A labeled-release experiment gave a positive response consistent with metabolism | The organic-analysis experiment found no clear organics, and later detection of perchlorate offered abiotic and analytical explanations | A single positive experiment can be misleading, and sample chemistry must be understood |
| **ALH84001 (1996)** | Features in a Martian meteorite claimed as relics of life | Most features have plausible abiotic explanations | Features individually ambiguous remain ambiguous when combined |
| **Apex chert microfossils (1993 onward)** | Filament-like structures claimed as the oldest fossils | Reinterpretation argued for abiotic carbon textures | Morphology alone is weak evidence |
| **Archean steranes (1999)** | Biomarkers reported at 2.7 Ga | Attributed to contamination | Contamination controls are critical |
| **Venus phosphine (2020)** | A millimeter-wave line attributed to PH₃ in the clouds | Data reduction and line identification were disputed, and the detection is not established | Weak signals are sensitive to processing choices |
| **K2-18 b (2023 to 2025)** | Reported CH₄, CO₂, and a tentative sulfur-gas signal | Reanalyses found weak support for the sulfur gas | Low-significance signals need independent replication |
| **Cheyava Falls (2024 to 2025)** | Redox-related minerals and organics reported as a potential biosignature | Abiotic explanations are not excluded, and laboratory analysis on Earth is needed | Potential biosignatures require sample return or in situ confirmation |

### Worked Example

The script below illustrates four quantitative tools: delta notation for carbon isotopes, enantiomeric excess and its racemization timescale, an NDVI-style vegetation index, and a Bayesian update showing how the prior probability of life affects the posterior. All inputs are illustrative and do not represent measured data.

**Example**

```python
import math

R_VPDB = 0.0111802  # approximate 13C/12C of the VPDB reference standard

def delta13c(r_sample, r_std=R_VPDB):
    """delta-13C in per mil."""
    return (r_sample / r_std - 1.0) * 1000.0

def enantiomeric_excess(l, d):
    """Enantiomeric excess in percent."""
    return abs(l - d) / (l + d) * 100.0

def time_to_ee(ee0, ee_target, k):
    """Time for ee to fall from ee0 to ee_target, with ee(t) = ee0 * exp(-2kt)."""
    return math.log(ee0 / ee_target) / (2.0 * k)

def ndvi(nir, red):
    return (nir - red) / (nir + red)

def posterior_probability(prior, likelihood_ratio):
    odds = prior / (1.0 - prior) * likelihood_ratio
    return odds / (1.0 + odds)

print(f"delta13C for R = 0.0109007: {delta13c(0.0109007):.2f} per mil")
print(f"ee for L = 70, D = 30:      {enantiomeric_excess(70, 30):.1f} %")

for k in (1e-6, 1e-9):
    t = time_to_ee(100.0, 1.0, k)
    print(f"k = {k:.0e} /yr: ee falls from 100% to 1% in {t:.2e} yr")

print(f"NDVI, vegetation-like surface: {ndvi(0.50, 0.05):.3f}")
print(f"NDVI, bare-soil-like surface:  {ndvi(0.30, 0.25):.3f}")

for prior, lr in ((0.01, 20), (0.001, 20), (0.001, 1000)):
    p = posterior_probability(prior, lr)
    print(f"prior = {prior:.3f}, LR = {lr:>5}: P(life|data) = {p:.3f}")
```

**Output**

```text
delta13C for R = 0.0109007: -25.00 per mil
ee for L = 70, D = 30:      40.0 %
k = 1e-06 /yr: ee falls from 100% to 1% in 2.30e+06 yr
k = 1e-09 /yr: ee falls from 100% to 1% in 2.30e+09 yr
NDVI, vegetation-like surface: 0.818
NDVI, bare-soil-like surface:  0.091
prior = 0.010, LR =    20: P(life|data) = 0.168
prior = 0.001, LR =    20: P(life|data) = 0.020
prior = 0.001, LR =  1000: P(life|data) = 0.500
```

The rate constants are illustrative, because real racemization rates vary by orders of magnitude with temperature and amino acid. The Bayesian results show that a signal 20 times more likely under life than under abiotic processes raises the probability of life only to about 17% from a 1% prior and to about 2% from a 0.1% prior. Exact output formatting may vary by Python version.

### Instrumentation and Methods

| Technique | Target biosignature | Notes |
| --- | --- | --- |
| **Transmission, emission, and reflected-light spectroscopy** | Atmospheric gases, surface reflectance | Remote. Limited by noise floors, clouds, and stellar contamination |
| **Gas chromatography–mass spectrometry (GC-MS), pyrolysis** | Organics, lipids, amino acids | In situ or laboratory. Oxidants such as perchlorate can destroy organics during heating |
| **Chiral separation (chiral GC, capillary electrophoresis)** | Enantiomeric excess | Requires derivatization or specialized columns |
| **Laser desorption mass spectrometry** | Organics, molecular distributions | Used in flight instruments for in situ analysis |
| **Raman and fluorescence spectroscopy** | Mineral–organic associations at fine scale | Maps organics in rock context |
| **X-ray fluorescence and diffraction** | Elemental and mineral composition | Provides geologic context |
| **Isotope-ratio mass spectrometry and laser spectrometry** | Isotopic fractionation | Sample-based or in situ |
| **Electron microscopy and nanoscale imaging** | Morphology, biominerals | Laboratory analysis of returned samples |
| **Impact-ionization dust analysis** | Organics in ice grains from plumes | Flyby sampling at high speed |

### Common Misconceptions

- **"A biosignature is proof of life."** Most are potential biosignatures. Strength of evidence depends on context and the exclusion of abiotic alternatives.
- **"Oxygen always means photosynthesis."** Abiotic pathways exist, especially around M dwarfs, so context is required.
- **"Organic molecules mean life."** Organics form abiotically and are abundant in meteorites, comets, and asteroid samples.
- **"Methane is a biosignature."** Methane is biological on Earth but also forms by serpentinization, volcanism, and impact chemistry.
- **"No signal means no life."** False negatives are common. Early Earth had life but no oxygen biosignature.
- **"Life elsewhere must look like Earth life."** Searches rely on Earth-based knowledge for tractability, but agnostic approaches aim to relax this.
- **"One strong measurement is enough."** Credible detection needs multiple independent lines of evidence and replication.
- **"Fossil-like shapes are fossils."** Mineral growth can generate cell-like shapes, so morphology needs chemical and isotopic support.
- **"Homochirality is unique to life."** Small enantiomeric excesses occur in meteorites, so the size and pattern of the excess matter.

### Selected Literature

(Verify details before citing.)

- Lovelock, J.E., 1965, "A physical basis for life detection experiments," *Nature*.
- Des Marais, D.J. et al., 2008, "The NASA Astrobiology Roadmap," *Astrobiology*.
- McKay, C.P., 2004, "What is life, and how do we search for it in other worlds?" *PLoS Biology*.
- Kiang, N.Y. et al., 2007, "Spectral signatures of photosynthesis. I. Review of Earth organisms," *Astrobiology*.
- Seager, S., Bains, W. and Petkowski, J.J., 2016, "Toward a list of molecules as potential biosignature gases for the search for life on exoplanets," *Astrobiology*.
- Krissansen-Totton, J., Bergsman, D.S. and Catling, D.C., 2016, "On detecting biospheres from chemical thermodynamic disequilibrium in planetary atmospheres," *Astrobiology*.
- Schwieterman, E.W. et al., 2018, "Exoplanet biosignatures: a review of remotely detectable signs of life," *Astrobiology*.
- Meadows, V.S. et al., 2018, "Exoplanet biosignatures: understanding oxygen as a biosignature in the context of its environment," *Astrobiology*.
- Luger, R. and Barnes, R., 2015, "Extreme water loss and abiotic O₂ buildup on planets throughout the habitable zones of M dwarfs," *Astrobiology*.
- Schwieterman, E.W. et al., 2016, "Identifying planetary biosignature impostors: spectral features of CO and O₄ resulting from abiotic O₂/O₃ production," *The Astrophysical Journal Letters*.
- Reinhard, C.T. et al., 2017, "False negatives for remote life detection on ocean-bearing planets: lessons from the early Earth," *Astrobiology*.
- Neveu, M. et al., 2018, "The Ladder of Life Detection," *Astrobiology*.
- Green, J. et al., 2021, "Call for a framework for reporting evidence for life beyond Earth," *Nature*.
- Marshall, S.M. et al., 2021, "Identifying molecules as biosignatures with assembly theory and mass spectrometry," *Nature Communications*.
- Cleaves, H.J. et al., 2023, "A robust, agnostic molecular biosignature based on machine learning," *PNAS*.
- Brasier, M.D. et al., 2002, "Questioning the evidence for Earth's oldest fossils," *Nature*.
- French, K.L. et al., 2015, "Reappraisal of hydrocarbon biomarkers in Archean rocks," *PNAS*.
- Allwood, A.C. et al., 2006, "Stromatolite reef from the Early Archaean era of Australia," *Nature*.
- Eigenbrode, J.L. et al., 2018, "Organic matter preserved in 3-billion-year-old mudstones at Gale crater, Mars," *Science*.
- Webster, C.R. et al., 2018, "Background levels of methane in Mars' atmosphere show strong seasonal variations," *Science*.
- Klenner, F. et al., 2020, "Discriminating abiotic and biotic fingerprints of amino acids and fatty acids in ice grains relevant to ocean worlds," *Astrobiology*.
- Greaves, J.S. et al., 2020, "Phosphine gas in the cloud decks of Venus," *Nature Astronomy*.
- Madhusudhan, N. et al., 2023, "Carbon-bearing molecules in a possible Hycean atmosphere," *The Astrophysical Journal Letters*.
- Hurowitz, J.A. et al., 2025, "Redox-driven mineral and organic associations in Jezero Crater, Mars," *Nature*.
- Glavin, D.P. et al., 2025, "Abundant ammonia and nitrogen-rich soluble organic matter in samples from asteroid (101955) Bennu," *Nature Astronomy*.

**Conclusion**

Biosignatures are observable consequences of life: gases that reveal sustained chemical disequilibrium, isotopic and molecular patterns that betray selective biochemistry, structures and minerals that record biological activity, and cycles that reflect living processes. Every proposed class has an abiotic mimic, and some inhabited worlds, such as Archean Earth, would not have produced the most familiar signal. A claim therefore rests on context, on multiple independent lines of evidence, on careful exclusion of contamination and non-biological pathways, and on replication, with confidence stated explicitly. The history of claims that did not hold up, together with agnostic approaches that relax Earth-specific assumptions, shapes how current missions and telescopes are designed to test for life while avoiding premature conclusions.

**Related Topics**

- Atmospheric retrieval and transmission spectroscopy
- Chemical disequilibrium and planetary atmosphere modeling
- Abiotic false positives for oxygen and methane
- Isotope geochemistry and carbon fixation pathways
- Homochirality and the origin of biomolecular handedness
- Lipid biomarkers and molecular fossils
- Earliest evidence for life on Earth: stromatolites and microfossils
- Agnostic biosignatures and assembly theory
- Planetary protection and contamination control
- Mars sample return and ancient lakebed organics
- Ocean world life-detection instrumentation
- Technosignatures and SETI
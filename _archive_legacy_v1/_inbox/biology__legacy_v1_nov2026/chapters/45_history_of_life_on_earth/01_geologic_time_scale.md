## Geologic Time Scale


### Overview

The **Geologic Time Scale (GTS)** is the standardized, hierarchical framework that organizes the roughly 4.54-billion-year history of Earth into named intervals. Each interval is defined by rock records, fossil content, and numerical (radiometric) ages. For biology, it is the chronological backbone for placing the origin of life, the diversification of major clades, the mass extinctions, and the environmental conditions that shaped evolution.

The international reference is the **International Chronostratigraphic Chart**, maintained by the **International Commission on Stratigraphy (ICS)**, a body of the International Union of Geological Sciences (IUGS). Boundary ages are revised periodically, so treat the numbers in this document as approximate and version-dependent.

**Key Points**

- The scale has two parallel vocabularies: *chronostratigraphic* units (physical rock bodies) and *geochronologic* units (spans of time).
- Relative dating (ordering events by rock-layer relationships and fossils) and numerical dating (radiometric measurement of absolute ages) are combined to calibrate the scale.
- Most formal boundaries from the Ediacaran onward are fixed by a **Global Boundary Stratotype Section and Point (GSSP)**, informally called a "golden spike". Most older Precambrian boundaries are defined by numerical age (**GSSA**).
- Four eons are used: Hadean (informal), Archean, Proterozoic, and Phanerozoic. The Phanerozoic ("visible life") spans only about 12% of Earth history but holds most of the animal fossil record.
- Five major mass extinctions and numerous smaller crises mark several of the Phanerozoic's major boundaries.

### Why the Time Scale Matters in Biology

| Biological question | How the time scale is used |
| --- | --- |
| When did a clade originate or diversify? | Fossil first-appearance data are placed in numerically calibrated intervals. |
| How fast did evolution proceed? | Rates are computed as change per unit time, which requires calibrated ages. |
| What caused turnover in faunas and floras? | Extinction and origination events are correlated with environmental proxies at the same age. |
| Can molecular phylogenies be dated? | Fossil-calibrated *molecular clocks* use dated fossils as minimum-age constraints. |
| How long did "recovery" take after extinction? | Recovery intervals are measured against boundary ages. |

### Historical Development

| Year / period | Contribution |
| --- | --- |
| 1669 | Nicolas Steno formulates principles of superposition, original horizontality, and lateral continuity. |
| 1788 | James Hutton recognizes unconformities (Siccar Point) and argues for deep time. |
| 1815 | William Smith publishes a geological map of England and Wales and demonstrates faunal succession. |
| 1830–33 | Charles Lyell's *Principles of Geology* popularizes uniformitarianism. |
| 1830s–40s | Many Paleozoic systems are named (Cambrian, Silurian, Devonian, Ordovician, Permian). |
| 1913 | Arthur Holmes publishes *The Age of the Earth* and uses radioactivity to build a numerical time scale. |
| 1956 | Clair Patterson uses lead isotopes in meteorites to date the Earth near 4.55 Ga. |
| 1972 | The first GSSP (Silurian–Devonian boundary, Klonk, Czech Republic) is ratified. |
| 2000s–present | ICS standardizes GSSPs and publishes regularly updated charts. |

### Terminology and Nomenclature

Two parallel hierarchies describe the same divisions. One describes the rocks, the other the time.

| Rank | Chronostratigraphic unit (rocks) | Geochronologic unit (time) | Example |
| --- | --- | --- | --- |
| 1 | Eonothem | Eon | Phanerozoic |
| 2 | Erathem | Era | Mesozoic |
| 3 | System | Period | Cretaceous |
| 4 | Series | Epoch | Late Cretaceous |
| 5 | Stage | Age | Maastrichtian |

**Conventions**

- Units of time use *Early / Middle / Late* (for example, Late Cretaceous Epoch). Rock units use *Lower / Middle / Upper* (for example, Upper Cretaceous Series).
- **Ma** = million years ago (mega-annum), **Ga** = billion years ago, **ka** = thousand years ago. For durations, "Myr" or "Gyr" is often used.
- "Present" is defined as 1950 CE for radiocarbon (BP, "before present") and as 2000 CE for the ICS (b2k) in some datasets, so always check the reference year.
- "Precambrian" is an informal term for everything before the Phanerozoic. "Tertiary" is an obsolete informal term, now replaced by Paleogene and Neogene.

```mermaid
flowchart LR
    subgraph CHRONO["Chronostratigraphy: rock bodies"]
        A1["Eonothem"] --> A2["Erathem"] --> A3["System"] --> A4["Series"] --> A5["Stage"]
    end
    subgraph GEOCHRON["Geochronology: time spans"]
        B1["Eon"] --> B2["Era"] --> B3["Period"] --> B4["Epoch"] --> B5["Age"]
    end
    A1 -.->|"corresponds to"| B1
    A2 -.->|"corresponds to"| B2
    A3 -.->|"corresponds to"| B3
    A4 -.->|"corresponds to"| B4
    A5 -.->|"corresponds to"| B5
```

### Relative Dating Principles

Relative dating determines the *order* of events without giving an absolute age.

| Principle | Statement | Biological relevance |
| --- | --- | --- |
| Superposition | In undisturbed sequences, lower layers are older. | Fossils in lower layers are older than those above. |
| Original horizontality | Sediments are deposited nearly horizontally. | Tilted strata indicate later deformation. |
| Lateral continuity | Layers extend laterally until they thin or meet a barrier. | Allows correlation across valleys and basins. |
| Cross-cutting relationships | A feature that cuts across another is younger. | Dikes or faults bracket the age of fossil-bearing beds. |
| Inclusions | Fragments within a rock are older than the host rock. | Reworked fossils must be identified to avoid age errors. |
| Faunal (floral) succession | Fossil assemblages succeed one another in a definite, recognizable order. | Basis of biostratigraphy. |

**Unconformities** are surfaces representing missing time (erosion or non-deposition). They matter because the fossil record is discontinuous. Apparent abrupt faunal changes can reflect gaps rather than rapid evolution.

#### Index fossils

Good **index fossils** (guide fossils) are:

1. Geographically widespread.
2. Abundant and readily preserved.
3. Short-lived as a species, so they mark narrow time slices.
4. Facies-independent, meaning not restricted to a single environment.

Examples include trilobites (Cambrian), graptolites (Ordovician–Silurian), conodonts (Cambrian–Triassic), ammonites (Devonian–Cretaceous), and planktonic foraminifera (Jurassic–Recent).

### Numerical (Radiometric) Dating

#### Radioactive decay

Unstable parent isotopes ($P$) decay at a constant, statistically predictable rate into daughter isotopes ($D$). For $N$ remaining parent atoms:

$$N(t) = N_0 e^{-\lambda t}$$

where $\lambda$ is the decay constant. The half-life is:

$$t_{1/2} = \frac{\ln 2}{\lambda}$$

If the system started with no daughter and stayed closed, the age follows from the measured daughter-to-parent ratio:

$$t = \frac{1}{\lambda}\ln\left(1 + \frac{D}{P}\right)$$

#### Isochron method

When initial daughter amounts are unknown, multiple cogenetic minerals or rock samples are measured. For the Rb–Sr system:

$$\left(\frac{^{87}\mathrm{Sr}}{^{86}\mathrm{Sr}}\right) = \left(\frac{^{87}\mathrm{Sr}}{^{86}\mathrm{Sr}}\right)_0 + \left(\frac{^{87}\mathrm{Rb}}{^{86}\mathrm{Sr}}\right)\left(e^{\lambda t}-1\right)$$

The data form a line whose slope is $e^{\lambda t}-1$ and whose intercept gives the initial ratio. $^{86}\mathrm{Sr}$ is stable and non-radiogenic, so it serves as the normalizing isotope.

#### K–Ar and Ar–Ar systems

$^{40}\mathrm{K}$ decays by two branches: to $^{40}\mathrm{Ca}$ by beta decay and to $^{40}\mathrm{Ar}$ by electron capture. Only the Ar branch is measured, so the age equation includes the branching fraction:

$$t = \frac{1}{\lambda}\ln\left(1 + \frac{\lambda}{\lambda_e}\cdot\frac{^{40}\mathrm{Ar}}{^{40}\mathrm{K}}\right)$$

where $\lambda$ is the total decay constant and $\lambda_e$ is the electron-capture decay constant. Decay-constant values depend on the calibration used, so published ages may differ slightly.

#### Common methods

| Method | Parent → Daughter | Approx. half-life | Typical materials | Useful range |
| --- | --- | --- | --- | --- |
| U–Pb | $^{238}\mathrm{U}\rightarrow{}^{206}\mathrm{Pb}$ | 4.47 Gyr | Zircon, baddeleyite | ~1 Ma to >4 Ga |
| U–Pb | $^{235}\mathrm{U}\rightarrow{}^{207}\mathrm{Pb}$ | 0.704 Gyr | Zircon | Same, cross-check via concordia |
| $^{40}$Ar/$^{39}$Ar | $^{40}\mathrm{K}\rightarrow{}^{40}\mathrm{Ar}$ | 1.25 Gyr | Sanidine, biotite, hornblende | ~10 ka to >4 Ga |
| Rb–Sr | $^{87}\mathrm{Rb}\rightarrow{}^{87}\mathrm{Sr}$ | ~48.8 Gyr | Micas, whole rock | >10 Ma |
| Sm–Nd | $^{147}\mathrm{Sm}\rightarrow{}^{143}\mathrm{Nd}$ | ~106 Gyr | Garnet, whole rock | Very old rocks |
| Re–Os | $^{187}\mathrm{Re}\rightarrow{}^{187}\mathrm{Os}$ | ~41.6 Gyr | Organic-rich shales | Direct dating of some sedimentary rocks |
| Radiocarbon | $^{14}\mathrm{C}\rightarrow{}^{14}\mathrm{N}$ | 5,730 yr | Wood, bone collagen, shell, charcoal | to ~50 ka |
| U–Th (U-series) | $^{230}\mathrm{Th}$ growth | ~75 kyr | Corals, speleothems | to ~600 ka |

#### Dating the fossil record

Radiometric methods generally date **igneous** (volcanic) minerals that crystallized at a known time. Fossils live in **sedimentary** rocks, so dating usually works by *bracketing*: ash beds or lava flows above and below a fossil layer give maximum and minimum ages.

```plaintext
Younger ash bed (dated: 66.0 Ma)    ← minimum age
───────────────────────────────────
Fossil-bearing sandstone            ← age lies between the two dates
───────────────────────────────────
Older ash bed (dated: 66.5 Ma)      ← maximum age
```

#### Assumptions and pitfalls

- **Closed system:** no gain or loss of parent or daughter after crystallization. Metamorphism and fluid flow can reset or disturb clocks.
- **Closure temperature:** the temperature below which a mineral retains its daughter isotopes. The dated "age" is the time of cooling through that temperature, not necessarily crystallization.
- **Initial daughter:** must be known, corrected for, or eliminated using isochrons or by choosing minerals that exclude the daughter at formation (for example, zircon excludes initial Pb).
- **Inheritance:** older zircon cores can survive in younger magmas, so single-crystal analyses must be interpreted carefully.
- **Calibration:** methods must be cross-calibrated, because decay constants, standards, and intercalibration between systems contribute systematic uncertainty.
- **Radiocarbon:** requires calibration against tree rings, corals, and varved sediments, because atmospheric $^{14}\mathrm{C}$ has varied through time.

**Example: U–Pb age from a zircon**

A zircon yields a measured $^{206}\mathrm{Pb}/^{238}\mathrm{U}$ (daughter-to-parent) ratio of 0.5. With $t_{1/2}=4.468\times10^{9}$ yr:

$$\lambda = \frac{\ln 2}{4.468\times10^{9}} \approx 1.551\times10^{-10}\ \text{yr}^{-1}$$



$$t = \frac{1}{\lambda}\ln(1+0.5) = \frac{0.4055}{1.551\times10^{-10}} \approx 2.61\times10^{9}\ \text{yr}$$

**Output:** about 2.61 Ga, which falls in the late Archean to earliest Paleoproterozoic.

### Complementary Stratigraphic Tools

| Tool | What is measured | Use |
| --- | --- | --- |
| Biostratigraphy | First and last appearances of fossil taxa | Correlating strata across regions, defining many GSSPs |
| Magnetostratigraphy | Polarity reversals of Earth's magnetic field recorded in rocks | Global correlation of marine and terrestrial sequences |
| Chemostratigraphy | Isotope curves, e.g. $\delta^{13}\mathrm{C}$, $\delta^{18}\mathrm{O}$, $^{87}\mathrm{Sr}/^{86}\mathrm{Sr}$ | Correlation, detecting carbon-cycle perturbations |
| Cyclostratigraphy | Orbital (Milankovitch) cycles in sediments | High-resolution "astronomical" time scales |
| Tephrochronology | Chemically fingerprinted volcanic ash layers | Precise regional marker beds |
| Sequence stratigraphy | Patterns of sea-level change | Interpreting depositional history and facies |

The isotope notation used in chemostratigraphy is:

$$\delta^{13}\mathrm{C} = \left(\frac{R_{\text{sample}}}{R_{\text{standard}}}-1\right)\times 1000\ \text{‰}$$

where $R = {}^{13}\mathrm{C}/{}^{12}\mathrm{C}$. Negative excursions at extinction boundaries often indicate disruption of the global carbon cycle and biological productivity.

### Boundary Definition: GSSPs and GSSAs

A **GSSP** is a specific point in a specific rock section that defines the base of a stage or higher unit. Requirements include:

- A continuous, undisturbed, well-exposed section with abundant fossils.
- A primary marker (often a first appearance datum, FAD) plus secondary markers (isotopes, magnetic reversals).
- Accessibility, protection, and formal ratification.

A **GSSA** (Global Standard Stratigraphic Age) defines boundaries by a rounded numerical age, mainly for the Precambrian, where fossils are scarce.

| Boundary | Location | Primary marker |
| --- | --- | --- |
| Base Cambrian (~538.8 Ma) | Fortune Head, Newfoundland, Canada | First appearance of the trace fossil *Treptichnus pedum* |
| Base Ediacaran (~635 Ma) | Flinders Ranges, South Australia | Base of a cap carbonate above Marinoan glacial deposits |
| Base Triassic (~251.9 Ma) | Meishan, China | First appearance of the conodont *Hindeodus parvus* |
| Base Paleogene (66.0 Ma) | El Kef, Tunisia | Iridium anomaly and extinction of many planktonic foraminifera |
| Base Holocene (~11.7 ka) | NGRIP ice core, Greenland | Shift in ice-core deuterium excess and related proxies |

```mermaid
flowchart TD
    A["Measured stratigraphic sections"] --> B["Biostratigraphy: index fossils, FADs and LADs"]
    A --> C["Magneto-, chemo-, cyclostratigraphy"]
    A --> D["Radiometric dating of ash beds and lava flows"]
    B --> E["Global correlation"]
    C --> E
    D --> E
    E --> F["GSSP proposal: section and primary marker"]
    F --> G["Working group and subcommission supermajority votes"]
    G --> H["ICS ratification"]
    H --> I["IUGS ratification"]
    I --> J["Published in the International Chronostratigraphic Chart"]
```

### Structure of the Time Scale

The diagram shows the proportional length of each eon and, below, an expanded view of the Phanerozoic eras. Red lines mark the approximate ages of the five major mass extinctions.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 310" width="800" height="310" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="310" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Geologic Time Scale: Proportional Eon and Era Timeline (svg_diagram)</text>
<text x="20" y="48" font-size="11" fill="#444444">Earth history, 4600 Ma to present (widths proportional to duration)</text>
<rect x="20" y="58" width="99" height="50" fill="#cfa3b8" stroke="#555555" />
<rect x="119" y="58" width="248" height="50" fill="#e9b872" stroke="#555555" />
<rect x="367" y="58" width="324" height="50" fill="#d98c8c" stroke="#555555" />
<rect x="691" y="58" width="89" height="50" fill="#7fc4a0" stroke="#555555" />
<text x="69" y="88" text-anchor="middle" font-size="12" fill="#222222">Hadean</text>
<text x="243" y="88" text-anchor="middle" font-size="12" fill="#222222">Archean</text>
<text x="529" y="88" text-anchor="middle" font-size="12" fill="#222222">Proterozoic</text>
<text x="735" y="88" text-anchor="middle" font-size="11" fill="#222222">Phanerozoic</text>
<line x1="20" y1="108" x2="20" y2="116" stroke="#333333" />
<line x1="119" y1="108" x2="119" y2="116" stroke="#333333" />
<line x1="367" y1="108" x2="367" y2="116" stroke="#333333" />
<line x1="691" y1="108" x2="691" y2="116" stroke="#333333" />
<line x1="780" y1="108" x2="780" y2="116" stroke="#333333" />
<text x="20" y="130" text-anchor="start" font-size="10" fill="#222222">4600</text>
<text x="119" y="130" text-anchor="middle" font-size="10" fill="#222222">4000</text>
<text x="367" y="130" text-anchor="middle" font-size="10" fill="#222222">2500</text>
<text x="691" y="130" text-anchor="middle" font-size="10" fill="#222222">538.8</text>
<text x="780" y="130" text-anchor="end" font-size="10" fill="#222222">0 Ma</text>
<line x1="691" y1="138" x2="20" y2="190" stroke="#888888" stroke-dasharray="4,3" />
<line x1="780" y1="138" x2="780" y2="190" stroke="#888888" stroke-dasharray="4,3" />
<rect x="20" y="190" width="405" height="50" fill="#8fb8de" stroke="#555555" />
<rect x="425" y="190" width="262" height="50" fill="#67c7c1" stroke="#555555" />
<rect x="687" y="190" width="93" height="50" fill="#f2e07a" stroke="#555555" />
<text x="222" y="220" text-anchor="middle" font-size="13" fill="#222222">Paleozoic</text>
<text x="556" y="220" text-anchor="middle" font-size="13" fill="#222222">Mesozoic</text>
<text x="733" y="220" text-anchor="middle" font-size="12" fill="#222222">Cenozoic</text>
<line x1="154" y1="190" x2="154" y2="240" stroke="#c0392b" stroke-width="2" />
<line x1="255" y1="190" x2="255" y2="240" stroke="#c0392b" stroke-width="2" />
<line x1="425" y1="190" x2="425" y2="240" stroke="#c0392b" stroke-width="2" />
<line x1="496" y1="190" x2="496" y2="240" stroke="#c0392b" stroke-width="2" />
<line x1="687" y1="190" x2="687" y2="240" stroke="#c0392b" stroke-width="2" />
<text x="20" y="256" text-anchor="start" font-size="10" fill="#222222">538.8</text>
<text x="425" y="256" text-anchor="middle" font-size="10" fill="#222222">251.9</text>
<text x="687" y="256" text-anchor="middle" font-size="10" fill="#222222">66.0</text>
<text x="780" y="256" text-anchor="end" font-size="10" fill="#222222">0 Ma</text>
<text x="154" y="270" text-anchor="middle" font-size="9" fill="#c0392b">End-Ord.</text>
<text x="255" y="270" text-anchor="middle" font-size="9" fill="#c0392b">Late Dev.</text>
<text x="496" y="270" text-anchor="middle" font-size="9" fill="#c0392b">End-Tr.</text>
<text x="20" y="290" font-size="11" fill="#444444">Phanerozoic Eon expanded (538.8 Ma to present). Red lines: approximate ages of the Big Five mass extinctions.</text>
</svg>

#### Hadean and Precambrian

| Eon / Era | Approx. age range | Key biological and environmental events |
| --- | --- | --- |
| Hadean (informal) | ~4600–4000 Ma | Accretion, differentiation, and Moon-forming impact (~4.5 Ga). Earliest minerals (zircons to ~4.4 Ga) suggest liquid water by ~4.4 Ga. The extent of a "Late Heavy Bombardment" is contested. |
| Archean | 4000–2500 Ma | Earliest widely accepted evidence of life (stromatolites and microfossil claims ~3.5 Ga). Prokaryote-dominated biosphere. Onset of oxygenic photosynthesis is debated, with estimates ranging from the mid-Archean to the late Archean. |
| Paleoproterozoic | 2500–1600 Ma | **Great Oxidation Event (GOE)** (~2.4–2.1 Ga): a rise in atmospheric free oxygen linked to cyanobacterial photosynthesis. Huronian glaciations. Earliest eukaryotic body fossils (~1.9–1.6 Ga). |
| Mesoproterozoic | 1600–1000 Ma | Eukaryote diversification. Red alga *Bangiomorpha* (~1.05 Ga) provides evidence of sexual reproduction and cell differentiation. Oceans widely oxygen-poor at depth. |
| Neoproterozoic | 1000–538.8 Ma | **Cryogenian** glaciations (Sturtian and Marinoan, "Snowball Earth" hypothesis). **Ediacaran** biota (~575–539 Ma): first large, complex soft-bodied organisms. Molecular clocks suggest an earlier origin of animals [Inference]. |

#### Paleozoic Era (538.8–251.9 Ma)

| Period | Age (Ma) | Biological highlights |
| --- | --- | --- |
| Cambrian | 538.8–486.85 | **Cambrian explosion**: rapid appearance of most major animal body plans in the fossil record. Mineralized skeletons, trilobites, exceptional preservation in the Burgess Shale and Chengjiang biotas. |
| Ordovician | 486.85–443.1 | Great Ordovician Biodiversification Event. First land plant spores (~470 Ma). Jawless fishes. Ends with the first Big Five extinction. |
| Silurian | 443.1–419.62 | Vascular plants (e.g., *Cooksonia*). Jawed fishes diversify. Early terrestrial arthropods. |
| Devonian | 419.62–358.86 | "Age of Fishes". First forests (*Archaeopteris*) and seeds. Tetrapodomorph transition (*Tiktaalik* ~375 Ma, *Ichthyostega* ~365 Ma). Late Devonian extinctions. |
| Carboniferous | 358.86–298.9 | Extensive coal-forming swamp forests. Origin of amniotes (~315 Ma). Giant insects, with high atmospheric $\mathrm{O_2}$ often inferred from models (estimates vary) [Inference]. |
| Permian | 298.9–251.902 | Supercontinent Pangaea. Synapsids dominate. Ends with the most severe extinction in the Phanerozoic. |

#### Mesozoic Era (251.9–66.0 Ma)

| Period | Age (Ma) | Biological highlights |
| --- | --- | --- |
| Triassic | 251.902–201.4 | Slow recovery after the end-Permian extinction. Archosaur radiation, earliest dinosaurs (~233 Ma), earliest mammals and mammaliaforms. Ends with the end-Triassic extinction. |
| Jurassic | 201.4–143.1 | Sauropod and theropod dinosaurs diversify. Breakup of Pangaea. Early birds (*Archaeopteryx*, ~150 Ma). Marine reptiles. |
| Cretaceous | 143.1–66.0 | Flowering plants (angiosperms) radiate from the Early Cretaceous. Modern insect groups, teleost fishes, and early placental and marsupial mammals. Ends with the end-Cretaceous (K–Pg) extinction. |

#### Cenozoic Era (66.0 Ma–present)

| Period | Epoch | Age (Ma) | Highlights |
| --- | --- | --- | --- |
| Paleogene | Paleocene | 66.0–56.0 | Mammal recovery and radiation after the K–Pg extinction. |
| Paleogene | Eocene | 56.0–33.9 | Hothouse climate peak. Primates, early whales and bats. Paleocene–Eocene Thermal Maximum (~56 Ma). |
| Paleogene | Oligocene | 33.9–23.04 | Cooling, Antarctic ice sheet growth, grasslands begin to spread. |
| Neogene | Miocene | 23.04–5.333 | Grassland expansion, diversification of apes, hominin divergence from the chimpanzee lineage near the end. |
| Neogene | Pliocene | 5.333–2.58 | Cooling. Australopithecines. |
| Quaternary | Pleistocene | 2.58–0.0117 | Glacial–interglacial cycles. Genus *Homo*. *Homo sapiens* appears (~300 ka). Late Pleistocene megafaunal extinctions. |
| Quaternary | Holocene | 0.0117–present | Interglacial. Agriculture and civilization. |

The proposed **Anthropocene** (an epoch defined by human impact) was considered by the ICS Subcommission on Quaternary Stratigraphy, which voted in early 2024 not to formalize it. It remains in informal use. Check the current ICS chart for any later developments.

### Mass Extinctions

A **mass extinction** is a geologically brief interval in which a large fraction of species and higher taxa disappears globally. Losses are typically quantified as the percentage of marine genera or species lost, and estimates vary by method and dataset.

| Event | Approx. age (Ma) | Approx. marine species loss | Proposed major drivers |
| --- | --- | --- | --- |
| End-Ordovician | ~445–444 | ~85% | Glaciation, sea-level fall, ocean anoxia and chemistry changes |
| Late Devonian | ~372 (Kellwasser), ~359 (Hangenberg) | ~75% | Ocean anoxia, climate change, possible impacts of expanding land plants on nutrient cycling |
| End-Permian | ~251.9 | ~81–96% | Siberian Traps volcanism, warming, anoxia, acidification |
| End-Triassic | ~201.4 | ~76% | Central Atlantic Magmatic Province (CAMP) volcanism, climate and ocean changes |
| End-Cretaceous (K–Pg) | ~66.0 | ~76% | Chicxulub asteroid impact. Contribution of Deccan volcanism is debated. |

Mass extinctions reset ecological structure. Recovery involves adaptive radiation of survivors and the emergence of new dominant groups, such as mammals after the end-Cretaceous.

### The Geologic Clock: Scaling Deep Time

Compressing 4.54 Gyr into a 24-hour day gives intuition about proportion. The elapsed clock time for an event at age $a$ (in Ma) is:

$$t_{\text{clock}} = \frac{4540-a}{4540}\times 24\ \text{h}$$

**Example**

```python
EARTH_AGE_MA = 4540

def clock_time(age_ma: float) -> str:
    elapsed_h = (EARTH_AGE_MA - age_ma) / EARTH_AGE_MA * 24
    h = int(elapsed_h)
    m = int((elapsed_h - h) * 60)
    s = int(round(((elapsed_h - h) * 60 - m) * 60))
    return f"{h:02d}:{m:02d}:{s:02d}"

events = {
    "Origin of life (~3500 Ma)": 3500,
    "Great Oxidation Event (~2400 Ma)": 2400,
    "Eukaryotes (~1600 Ma)": 1600,
    "Cambrian explosion (538.8 Ma)": 538.8,
    "Land plants (~470 Ma)": 470,
    "K-Pg extinction (66 Ma)": 66,
    "Homo sapiens (~0.3 Ma)": 0.3,
}

for name, age in events.items():
    print(f"{name:35s} -> {clock_time(age)}")
```

**Output**

```text
Origin of life (~3500 Ma)           -> 05:29:52
Great Oxidation Event (~2400 Ma)    -> 11:18:46
Eukaryotes (~1600 Ma)               -> 15:32:31
Cambrian explosion (538.8 Ma)       -> 21:09:06
Land plants (~470 Ma)               -> 21:30:56
K-Pg extinction (66 Ma)             -> 23:39:04
Homo sapiens (~0.3 Ma)              -> 23:59:54
```

Output values are derived from the stated approximate ages and a 4540 Ma Earth age. Different dates for events will shift the times accordingly.

**Example: radiometric age calculator**

```python
import math

def decay_constant(half_life_yr: float) -> float:
    return math.log(2) / half_life_yr

def age_from_ratio(daughter_to_parent: float, half_life_yr: float) -> float:
    """Closed-system age (yr) from a measured D/P ratio, assuming no initial daughter."""
    lam = decay_constant(half_life_yr)
    return math.log(1 + daughter_to_parent) / lam

def radiocarbon_age(fraction_remaining: float, half_life_yr: float = 5730) -> float:
    lam = decay_constant(half_life_yr)
    return math.log(1 / fraction_remaining) / lam

print(f"U-Pb age:  {age_from_ratio(0.5, 4.468e9)/1e9:.2f} Ga")
print(f"U-Pb age:  {age_from_ratio(0.25, 4.468e9)/1e9:.2f} Ga")
print(f"14C age:   {radiocarbon_age(0.125):,.0f} yr")
```

**Output**

```text
U-Pb age:  2.61 Ga
U-Pb age:  1.44 Ga
14C age:   17,190 yr
```

Real radiocarbon ages must be calibrated, and real U–Pb ages require corrections for common Pb, decay-constant uncertainty, and concordance checks.

### Limitations and Uncertainties

- **Incomplete record:** unconformities, erosion, and preservation bias mean fossil ranges are minimum estimates. Absence of a fossil is not proof of absence of the organism (the *Signor–Lipps effect* causes last appearances to look earlier than true extinctions).
- **Boundary revision:** numerical ages are updated as dating precision and calibration improve, so the same boundary may differ by small amounts across chart versions.
- **Correlation:** matching rocks between distant regions relies on proxies that may be diachronous (not strictly synchronous).
- **Precambrian resolution:** scarce fossils and fewer volcanic marker beds make correlation less precise than in the Phanerozoic.
- **Molecular clock estimates:** divergence times inferred from genetic data often predate the first fossils, and calibrations depend on assumptions about rate variation [Inference].

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| The Cambrian explosion was instantaneous. | It spanned on the order of 10–25 Myr in the fossil record, and some precursor lineages are Ediacaran or earlier. |
| Radiometric dating of fossils is direct. | Most fossils are dated by bracketing volcanic layers (or by radiocarbon for younger organic remains). |
| Dinosaurs and humans overlapped. | Non-avian dinosaurs went extinct ~66 Ma. Humans appeared ~300 ka. Birds are living dinosaurs. |
| Period lengths are equal. | Durations range from ~2.58 Myr (Quaternary, so far) to ~80 Myr (Cretaceous). |
| The Phanerozoic is when life began. | Life existed for roughly 3 billion years before the Phanerozoic. |
| "Mya" is the standard unit. | ICS prefers Ma, Ga, and ka. |

### Practice Problems

1. A volcanic ash layer above a fossil bed is dated to 252.0 Ma. An ash layer below it is dated to 252.3 Ma. What is the age bracket of the fossil bed?

   *Answer:* Between 252.3 and 252.0 Ma (a ~0.3 Myr interval), near the end-Permian boundary.
2. A bone has 25% of its original $^{14}\mathrm{C}$. Estimate its age.

   *Answer:* Two half-lives, so about $2\times5730 = 11{,}460$ yr (uncalibrated).
3. Why is zircon favored for U–Pb dating?

   *Answer:* It incorporates uranium readily but excludes lead at crystallization, and it resists weathering and metamorphic resetting.
4. Which principle allows an igneous dike that cuts through a fossiliferous bed to give a minimum age for the bed?

   *Answer:* Cross-cutting relationships.
5. What is the main reason GSSPs are rarely used for most Archean boundaries?

   *Answer:* The record lacks the continuous, fossil-rich sections needed, so GSSAs (numerical ages) are used instead.

**Conclusion**

The Geologic Time Scale integrates stratigraphy, paleontology, geochemistry, and physics into a calibrated framework for Earth history. Its hierarchy of eons, eras, periods, epochs, and ages is anchored by GSSPs and numerical dates. For biologists, it turns the fossil record and genetic data into a time series for studying evolutionary tempo, extinction, and the coupled history of life and environment.

**Related Topics**

- Radiometric dating methods and error analysis in detail
- Molecular clocks and divergence-time estimation
- The Great Oxidation Event and Precambrian atmospheric evolution
- Snowball Earth and Ediacaran biota
- The Cambrian explosion and Burgess Shale-type preservation
- Mass extinctions and recovery dynamics
- Adaptive radiation and macroevolutionary patterns
- Plate tectonics and biogeography
- Fossilization and taphonomy
- Origin of eukaryotes and endosymbiosis
- Human evolution timeline and the Quaternary period
- The Anthropocene debate
## Historical Biogeography


### Overview

Historical biogeography is the study of the geographic distribution of organisms through evolutionary and geological time, seeking to explain present-day distribution patterns as the outcome of historical processes — speciation, extinction, dispersal, and the movement of landmasses themselves — rather than solely contemporary ecological factors. It is distinguished from ecological biogeography (which emphasizes present-day environmental determinants of distribution, e.g., climate matching, species interactions) by its explicit focus on deep-time historical causation, though the two approaches are complementary rather than mutually exclusive.

### Core Conceptual Frameworks

```mermaid
flowchart TD
    A[Historical Biogeography] --> B[Dispersalist School]
    A --> C[Vicariance Biogeography]
    A --> D[Phylogeography]
    A --> E[Integrative/Event-Based Approaches]
    B --> B1[Distribution explained by dispersal across pre-existing barriers]
    C --> C1[Distribution explained by fragmentation of ancestral range via geological/climatic barriers]
    D --> D1[Intraspecific genetic lineage distribution and divergence timing]
    E --> E1[Statistical model comparison of dispersal, vicariance, and extinction scenarios]
```

### Dispersalist Biogeography

The historically dominant school (associated with 19th-century naturalists including Darwin and Wallace, and later prominently defended by Ernst Mayr and George Gaylord Simpson in the mid-20th century), positing that species distributions are primarily explained by organisms dispersing across pre-existing geographic barriers (oceans, mountain ranges) from a center of origin, with distribution patterns reflecting differential dispersal ability and chance long-distance colonization events.

**Key Points**

- Dispersalist explanations invoke essentially stochastic, historically contingent long-distance dispersal events (e.g., rafting on floating vegetation, wind transport, transport by other animals) to explain disjunct distributions, and are generally invoked when vicariant (geological) explanations are temporally or geographically inconsistent with the age and distribution of the taxa in question.
- A classic illustrative case is the colonization of oceanic islands (e.g., the Hawaiian archipelago, the Galápagos), which have never been connected to continental landmasses and therefore necessarily owe their biota entirely to dispersal (by definition, vicariance cannot explain colonization of land that has never had a continuous connection to a source region).

### Vicariance Biogeography

Rose to prominence in the 1960s–1980s (associated substantially with Léon Croizat's pioneering "panbiogeography" and subsequently formalized within cladistic biogeography by Gareth Nelson, Norman Platnick, and colleagues), positing that the ranges of many taxon groups were originally continuous, and that present-day disjunct distributions result from the fragmentation of that ancestral continuous range by the emergence of a geological or climatic barrier (e.g., continental rifting, mountain uplift, sea-level change), rather than from active dispersal across a pre-existing barrier.

$$\text{Ancestral continuous range} \xrightarrow{\text{vicariant barrier formation}} \text{Fragmented, disjunct descendant ranges}$$

**Key Points**

- Vicariance biogeography gained substantial support and methodological rigor from the independent development and acceptance of plate tectonic theory, which provided a mechanistic geological basis (continental drift, seafloor spreading) for the ancient barrier-formation events the framework invokes.
- A key methodological signature distinguishing vicariance from dispersal is congruence: if a vicariant event (e.g., the breakup of Gondwana) is the true cause of a disjunct distribution pattern, multiple independent, co-distributed taxon groups sharing the same ancestral range should show congruent (matching) branching patterns and divergence timing consistent with the same historical barrier-formation event — a pattern termed "biogeographic congruence," formalized methodologically in cladistic biogeography approaches (e.g., Brooks Parsimony Analysis).
- Vicariance and dispersal are not mutually exclusive explanations for a given distribution pattern; most contemporary historical biogeographic analyses treat them as alternative, statistically comparable hypotheses to be evaluated against phylogenetic and divergence-time data, rather than as competing schools requiring exclusive allegiance (as was more characteristic of mid-to-late 20th century debates in the field).

### Classic Biogeographic Regions

Historical biogeography traces its origins substantially to Alfred Russel Wallace's 19th-century delineation of major biogeographic realms based on distinctive faunal composition, later refined using quantitative phylogenetic and distributional data:

| Realm | Approximate Region |
| --- | --- |
| Palearctic | Europe, North Africa, most of Asia |
| Nearctic | North America |
| Neotropical | Central and South America |
| Afrotropical (Ethiopian) | Sub-Saharan Africa |
| Indomalayan (Oriental) | South and Southeast Asia |
| Australasian | Australia, New Guinea, and adjacent islands |
| Oceanian | Pacific Islands |
| Antarctic | Antarctica |

**Key Points**

- **Wallace's Line**, separating the Indomalayan and Australasian realms through the Indonesian archipelago (running between Bali and Lombok, and between Borneo and Sulawesi), marks a sharp faunal discontinuity despite the geographically narrow strait separating these landmasses, reflecting the persistent deep-water barrier (Wallace's Line approximates the boundary of the Sunda and Sahul continental shelves) that remained even during Pleistocene sea-level lowstands when much of the surrounding shallow-shelf regions were exposed as dry land.

### Molecular Phylogenetics and Divergence Time Estimation

Contemporary historical biogeography relies heavily on molecular phylogenetic methods to reconstruct evolutionary relationships and estimate divergence times among lineages, enabling direct statistical comparison against the timing of candidate vicariant geological events:

$$T_{\text{divergence}} = \frac{d}{2\mu}$$

where $d$ is genetic distance between lineages and $\mu$ is the molecular substitution rate (molecular clock), calibrated using fossil or known geological event dates.

**Key Points**

- Molecular clock-based divergence estimates carry substantial uncertainty stemming from rate heterogeneity across lineages (addressed via relaxed molecular clock models), calibration point selection and associated fossil dating uncertainty, and model assumptions about substitution rate constancy — meaning divergence time estimates should generally be interpreted with appropriately wide confidence intervals rather than as precise point values. [Inference] The degree of confidence appropriate for any specific divergence time estimate is highly dependent on the quality and density of available calibration data for that particular taxon group.
- If molecular divergence time estimates for a taxon pair substantially predate or postdate the timing of a candidate vicariant barrier-formation event, this constitutes evidence against a simple vicariance explanation for that specific disjunction, potentially favoring dispersal or an alternative, more recent vicariant event instead.

### Ancestral Range Reconstruction Methods

Statistical, model-based approaches for inferring the geographic range of ancestral nodes on a phylogeny and the biogeographic events (dispersal, vicariance, extinction, range expansion) connecting them:

| Method | Approach |
| --- | --- |
| Dispersal-Vicariance Analysis (DIVA) | Parsimony-based, minimizes inferred dispersal and extinction events |
| Dispersal-Extinction-Cladogenesis (DEC) | Likelihood-based model explicitly incorporating dispersal, extinction, and cladogenetic range-inheritance events along branch lengths |
| BioGeoBEARS | Software framework implementing and statistically comparing DEC, DIVA-like, and additional models (including founder-event speciation, "+J" parameter) |

```mermaid
flowchart TD
    A[Molecular Phylogeny with Divergence Times] --> B[Assign Present-Day Geographic Ranges to Tips]
    B --> C[Fit Biogeographic Model - DEC, DIVA, etc.]
    C --> D[Infer Ancestral Range at Each Internal Node]
    D --> E[Reconstruct Historical Dispersal/Vicariance Events]
    E --> F[Compare Timing Against Known Geological Events]
```

**Key Points**

- The addition of a founder-event speciation parameter ("+J") to likelihood-based ancestral range models (Matzke, 2014) generated substantial subsequent methodological controversy regarding statistical model comparison validity and potential overfitting/bias toward inferring dispersal events; this remains a debated methodological issue within the ancestral range reconstruction literature, with published critiques and defenses on both sides. [Unverified: consult current phylogenetic biogeography methods literature for the present state of this specific methodological debate, as positions and consensus may have shifted.]

### Phylogeography

A related, more recent subdiscipline (term coined by John Avise in the late 1980s) focused specifically on the geographic distribution of genetic lineages within and among closely related species, typically at finer spatial and shallower temporal scale than classical historical biogeography, frequently used to reconstruct Pleistocene glacial refugia and subsequent post-glacial recolonization routes.

**Example**

Post-glacial recolonization phylogeography: Many temperate-zone species show genetically distinct lineages corresponding to isolated glacial refugia (areas that remained climatically suitable during Pleistocene glaciation, e.g., southern European peninsular refugia — Iberian, Italian, Balkan — for numerous European temperate species), with contemporary genetic diversity gradients (often decreasing with distance from refugium, reflecting sequential founder effects during post-glacial northward range expansion) providing a documented signature of this specific historical demographic process.

### Integration with Plate Tectonics and Paleogeography

Historical biogeographic hypotheses are increasingly tested against explicit, quantitatively reconstructed paleogeographic models (paleo-continental configurations, paleoclimate reconstructions, and estimated timing of oceanic barrier formation/closure), allowing direct, falsifiable comparison between molecular divergence time estimates and independently dated geological events rather than relying on qualitative geological narrative alone.

**Key Points**

- Notable historical examples frequently invoked in the vicariance biogeography literature include the breakup of Gondwana (explaining certain disjunct Southern Hemisphere plant and animal distributions, e.g., in southern beech *Nothofagus* and certain ratite bird lineages, though the ratite case has itself been substantially revised by more recent molecular divergence dating suggesting a more dispersal-influenced history than classical vicariance interpretations proposed), and the formation of the Isthmus of Panama (explaining the Great American Biotic Interchange between North and South American faunas).

**Related Topics**

- Plate Tectonics and Paleogeographic Reconstruction
- Molecular Clock Methods and Divergence Time Calibration
- Phylogeography and Pleistocene Glacial Refugia
- Wallace's Line and Indo-Australian Faunal Boundaries
- Great American Biotic Interchange
- Island Biogeography Theory and Oceanic Island Colonization
- Ancestral Range Reconstruction Models (DEC, DIVA, BioGeoBEARS)
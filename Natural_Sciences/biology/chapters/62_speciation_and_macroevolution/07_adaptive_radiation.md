## Adaptive Radiation


Adaptive radiation is the rapid diversification of a single ancestral lineage into a variety of species that occupy different ecological niches and display distinct morphological, physiological, or behavioral adaptations. It links **speciation** (the production of many species) with **ecological divergence** (the evolution of many ways of life), and it is a central process in explaining how biological diversity is generated in bursts. Classic examples include Darwin's finches, Caribbean *Anolis* lizards, Hawaiian honeycreepers and silverswords, African Rift Lake cichlids, three-spine sticklebacks, and the post-extinction diversification of mammals. This reference covers definitions, diagnostic criteria, ecological and genetic drivers, models of diversification, landmark case studies, macroevolutionary patterns, quantitative and phylogenetic methods, and current debates.

---

### Foundations

#### Definition and Diagnostic Criteria

Schluter (2000) proposed four criteria for identifying an adaptive radiation:

| Criterion | Meaning | Typical evidence |
| --- | --- | --- |
| Common ancestry | Species descend from a recent common ancestor (monophyly) | Well-supported phylogeny |
| Phenotype–environment correlation | Trait differences correlate with differences in the environment or niche | Comparative analyses, controlling for phylogeny |
| Trait utility | Traits confer fitness advantages in their respective environments | Performance experiments, selection measurements |
| Rapid speciation | Speciation is fast, generating many species over a short interval (often at the start of the radiation) | Lineage-through-time plots, diversification-rate shifts |

**Key Points**

- Not every species-rich clade is an adaptive radiation; radiation requires ecological differentiation, not just species proliferation. Species-rich lineages with little ecological divergence are termed **non-adaptive radiations** (e.g., some land snail radiations where speciation occurs without niche divergence).
- "Rapid" is relative: radiations can unfold within thousands of years (Lake Victoria cichlids) or over tens of millions (mammals after the Cretaceous–Paleogene boundary).
- The concept applies at multiple scales, from populations diverging into ecotypes within a lake to clades diversifying over geological time.

#### Terminology

| Term | Definition |
| --- | --- |
| Ecological opportunity | Availability of ecological niches that can be exploited, with reduced competition or predation |
| Key innovation | A trait that allows a lineage to access new resources or niches, enabling diversification |
| Ecological release | Expansion of a species' niche when competitors are absent |
| Character displacement | Divergence of traits between coexisting species reducing competition |
| Species flock | A monophyletic assemblage of closely related, endemic species in a defined area (e.g., cichlids in a lake) |
| Adaptive zone | A distinct ecological niche or resource base a lineage can occupy (Simpson, 1944) |
| Niche filling | Occupation of available niches until diversification slows (diversity-dependent diversification) |
| Evolutionary "Cambrian-like" burst | Early rapid disparity accumulation (early burst model) |
| Disparity | Morphological diversity among species |
| Diversity | Number of species |
| Replicated (parallel) radiation | Independent radiations that converge on similar ecomorphs in similar environments |
| Ecomorph | A phenotype class associated with a particular ecological niche |

#### Historical Context

- **Darwin (1859):** identified the principle of divergence in the *Origin of Species* through observation of Galápagos finches and mockingbirds.
- **Osborn (1902):** introduced the term "adaptive radiation."
- **Simpson (1944, 1953):** integrated adaptive radiation with paleontology and the concept of adaptive zones.
- **Lack (1947):** Darwin's finches as a model of beak divergence and ecological speciation.
- **Schluter (2000):** *The Ecology of Adaptive Radiation* formalized the modern definition and framework.

---

### The Adaptive Radiation Process

```mermaid
flowchart TD
    A[Ecological opportunity] --> B[Ancestral population colonizes<br/>or exploits open niche space]
    A1[Sources of opportunity:<br/>colonization of islands or lakes,<br/>mass extinction,<br/>key innovation] --> A
    B --> C[Divergent natural selection<br/>competition for resources]
    C --> D[Ecological character divergence]
    D --> E[Reproductive isolation<br/>ecological speciation]
    E --> F[Multiple species<br/>occupying distinct niches]
    F --> G[Niche filling<br/>diversification slows]
    G --> H{Outcome}
    H --> I[Stable species-rich community]
    H --> J[Extinction and turnover]
```

#### Sources of Ecological Opportunity

1. **Colonization of new environments:** islands (Hawaii, Galápagos, Canary Islands), young lakes (Rift Valley lakes, Lake Baikal), and isolated mountains offer vacant niches with few competitors.
2. **Extinction of competitors or predators:** mass extinctions clear niches. The Cretaceous–Paleogene (K–Pg) extinction (~66 Ma) preceded the diversification of placental mammals and modern birds.
3. **Evolution of a key innovation:** a novel trait opens access to new resources (e.g., pharyngeal jaws in cichlids and labrids, flight in birds and insects, nectar spurs in *Aquilegia*).
4. **Environmental change:** climate shifts, formation of new habitats (e.g., uplift of the Andes, spread of grasslands), or creation of new host plants.
5. **Release from enemies:** loss of predators or parasites in a new range can promote niche expansion.

#### Mechanisms of Divergence

| Mechanism | Description |
| --- | --- |
| Divergent natural selection | Different environments or resources favor different traits |
| Competition and character displacement | Competition for shared resources drives species to use different resources |
| Ecological speciation | Reproductive isolation evolves as a consequence of divergent selection (Schluter & Nagel, 1995) |
| Sexual selection | Divergence in mating preferences and signals accelerates isolation (prominent in cichlids and Hawaiian *Drosophila*) |
| Assortative mating by ecotype | Mating preferences linked to habitat or trait (magic traits) |
| Founder events and drift | Small colonizing populations experience rapid frequency shifts (in peripatric island radiations) |
| Hybridization and introgression | Supplies genetic variation (combinatorial mechanism) |

#### The Role of Competition

Diversification frequently follows resource competition, which produces disruptive selection when intermediate phenotypes are at a disadvantage. In models with frequency-dependent competition, a population evolves to an evolutionary branching point and splits into distinct phenotypic clusters.

**Resource competition model.** With a resource distribution $K(x)$ over a trait axis $x$ and competition kernel $\alpha(x, y)$ between individuals of phenotypes $x$ and $y$, per capita growth rate of a phenotype $x$ in a population with density distribution $N(y)$ is

$$\frac{1}{N_x}\frac{dN_x}{dt} = r\left[1 - \frac{\int \alpha(x,y)N(y)\,dy}{K(x)}\right]$$

With Gaussian kernels

$$\alpha(x,y) = \exp\!\left(-\frac{(x-y)^2}{2\sigma_\alpha^2}\right), \quad K(x) = K_0\exp\!\left(-\frac{x^2}{2\sigma_K^2}\right)$$

branching to two or more phenotypic clusters is favored when competition is narrower than the resource distribution ($\sigma_\alpha < \sigma_K$). **[Inference]** Whether real communities meet this condition depends on the system and the shape of the competition kernel.

**Key Points**

- Ecological opportunity is a necessary but not sufficient condition; the lineage must also possess the genetic variation, phenotypic plasticity, or key innovations to exploit it.
- Ecological speciation predicts that reproductive isolation increases with ecological divergence (isolation by adaptation), which has been tested in sticklebacks, *Timema* stick insects, and *Rhagoletis* flies.

---

### Key Innovations

A **key innovation** is a trait whose evolution is associated with an increase in diversification rate relative to sister groups, often because it opens access to new niches.

| Innovation | Lineage | Effect |
| --- | --- | --- |
| Pharyngeal jaw apparatus | Cichlids, wrasses, surfperches | Decouples prey capture from processing, enabling exploitation of many food types |
| Flight | Insects, birds, bats | Access to aerial niches, dispersal, and resources |
| Floral nectar spurs | *Aquilegia* (columbines) | Pollinator specialization drives speciation |
| C4 photosynthesis | Grasses, sedges, some eudicots | Success in hot, arid, low-CO₂ environments |
| Herbivory and plant secondary chemistry | Insects and Brassicales (arms race) | Escape-and-radiate dynamics |
| Adhesive toe pads | *Anolis* lizards | Arboreal niche exploitation |
| Pharyngeal jaws (labrids) | Wrasses | Feeding diversification |
| Hypsodont teeth | Grazing ungulates | Exploitation of abrasive grasses |
| Endothermy | Mammals and birds | Activity in cold and nocturnal niches |
| Pollen tube and seed (angiosperm traits) | Flowering plants | Rapid expansion through the Cretaceous |

**Key Points**

- A key innovation is often identified retrospectively; demonstrating causation is difficult, and an increase in diversification may arise from geographic or ecological factors coinciding with the trait's origin **[Inference]**.
- Key innovations may interact with **ecological opportunity** (the "synnovation" concept: combinations of traits act together).
- The **escape-and-radiate** model (Ehrlich & Raven, 1964) proposes that plant defensive innovations allow escape from herbivores and subsequent radiation, followed by herbivore counter-adaptations and radiation of the herbivore lineage.

---

### Models and Patterns of Diversification

#### Early Burst and Diversity-Dependent Models

The classical expectation is an **early burst**: speciation and morphological disparity are highest early in a radiation when niches are open, then slow as niches fill.

Under a diversity-dependent (logistic-like) model, the per-lineage speciation rate declines with the number of extant lineages $N$:

$$\lambda(N) = \lambda_0\left(1 - \frac{N}{K}\right)$$

where $\lambda_0$ is the initial speciation rate and $K$ is the carrying capacity (number of species that can be supported by the environment). Species accumulation follows an initial rapid rise then plateaus as $N \to K$.

**Lineage-through-time (LTT) plots:** on a log scale, a constant-rate birth–death process shows a straight line, whereas an early burst appears as a steep initial slope that flattens (concave-down curve).

```mermaid
flowchart LR
    A[Time since radiation begins] --> B[Early phase<br/>high speciation, niches open]
    B --> C[Intermediate phase<br/>rate declines as niches fill]
    C --> D[Late phase<br/>near equilibrium diversity<br/>low speciation, turnover]
    B --> E[High morphological disparity accumulation]
    C --> F[Disparity slows]
```

#### Trait Evolution Models

Comparative phylogenetic methods contrast models of trait evolution to test for early burst dynamics.

| Model | Expected pattern |
| --- | --- |
| Brownian motion (BM) | Trait variance accumulates linearly with time: $\text{Var}(x_t) = \sigma^2 t$ |
| Ornstein–Uhlenbeck (OU) | Traits are pulled toward an optimum $\theta$ with strength $\alpha$: $dx = \alpha(\theta - x)dt + \sigma\,dW$ |
| Early burst (EB) | Rate of trait evolution decays exponentially: $\sigma^2(t) = \sigma_0^2\,e^{-rt}$, with $r < 0$ in the fitted parameterization |
| Multi-optima OU | Different adaptive peaks for different niches or regimes |
| Decelerating and accelerating models | Change in rate through time or with diversity |

Rate of trait evolution in the early-burst model:

$$\sigma^2(t) = \sigma_0^2\,e^{rt}, \quad r < 0$$

where a negative $r$ indicates a declining rate through time.

**Key Points**

- Empirical support for early bursts of trait evolution in extant clades is limited: Harmon et al. (2010) found evidence in a small fraction of 49 comparative datasets, which suggests that the early-burst signature is difficult to detect in extant-only phylogenies. **[Inference]** Fossil data may show early bursts more clearly (e.g., Cambrian body plans, early tetrapod and dinosaur radiations), though preservation bias complicates this.
- Adaptive landscape models (e.g., Simpsonian adaptive zones, Lande's adaptive landscapes) inform the distinction between **niche filling** (rapid initial evolution to new peaks) and **ongoing adaptive dynamics**.

#### The Adaptive Landscape and Peak Shifts

The mean fitness surface $\bar{W}(\bar{z})$ over trait space has multiple adaptive peaks. A lineage colonizing new resources can shift among peaks.

Evolution of mean phenotype under selection (Lande's equation):

$$\Delta \bar{z} = G\,\beta = G\,\frac{\partial \ln \bar{W}}{\partial \bar{z}}$$

where $G$ is the additive genetic variance–covariance matrix and $\beta$ is the selection gradient. Constraints in $G$ (e.g., genetic lines of least resistance; Schluter, 1996) bias the direction of divergence, so radiations often proceed along trait combinations with high genetic variance, and divergence is fastest along the axis of greatest genetic variance ($g_{\max}$).

#### Rates of Diversification

Under a pure-birth process with speciation rate $\lambda$ and extinction rate $\mu$, the expected number of species at time $t$ starting from one lineage is

$$E[N(t)] = e^{(\lambda - \mu)t}$$

The net diversification rate is $r = \lambda - \mu$. For a clade with $N$ extant species and crown age $t$ (Magallón & Sanderson, 2001), the method-of-moments estimator (with relative extinction $\epsilon = \mu/\lambda$) is

$$\hat{r} = \frac{1}{t}\left[\ln\left(N(1-\epsilon) + \epsilon\right)\right]$$

**Worked example:** A clade has $N = 100$ species and crown age $t = 5$ Myr; assuming no extinction ($\epsilon = 0$):

$$\hat{r} = \frac{\ln(100)}{5} = \frac{4.605}{5} \approx 0.92 \text{ lineages per lineage per Myr}$$

By comparison, a clade with 10 species in 20 Myr: $\hat{r} = \ln(10)/20 \approx 0.115$, so the first clade diversifies about eight times faster than the second. **[Inference]** Actual estimates depend strongly on the assumed extinction fraction and the accuracy of clade age.

---

### Landmark Case Studies

#### 1. Darwin's Finches (Galápagos Islands)

- **Group:** about 18 species in the subfamily Geospizinae (Thraupidae), descended from a South American ancestor that colonized the Galápagos roughly 1.5–2 Ma **[Inference: estimates vary from ~1 to ~3 Ma]**.
- **Ecomorphs:** ground finches (seed eaters: large- to small-beaked), tree finches (insectivores), warbler finches, cactus finches, vegetarian finch, and the woodpecker finch (tool user).
- **Beak morphology:** beak depth, width, and length correlate with diet; beak shape is controlled by genes including *BMP4*, *CaM*, *ALX1*, and *HMGA2* (Abzhanov et al., 2004, 2006; Lamichhaney et al., 2015).
- **Selection in action:** Peter and Rosemary Grant's long-term study on Daphne Major documented directional natural selection on beak depth in *Geospiza fortis* during the 1977 drought (larger-beaked birds survived as small soft seeds were depleted), and reversed selection after the 1982–83 El Niño. Character displacement was documented when *G. magnirostris* colonized and outcompeted *G. fortis* for large seeds in 2004–2005, leading to beak shift in *G. fortis*.
- **Hybridization and introgression:** occasional hybridization among species contributes variation and produced a new lineage in 1981 (see hybrid speciation).
- **Genomics:** whole-genome sequencing (Lamichhaney et al., 2015) showed extensive gene flow among species and identified a small number of loci (e.g., *ALX1* for beak shape) underlying major morphological differences.

**Key Points**

- The Darwin's finch radiation shows that a small number of regulatory changes can shift beak shape rapidly, illustrating the role of genetic architecture in radiations.
- It exemplifies a radiation with ongoing gene flow, in which species boundaries are semipermeable.

#### 2. Cichlid Fishes of the East African Great Lakes

| Lake | Approx. age | Species | Notes |
| --- | --- | --- | --- |
| Lake Victoria | ~15,000 years since refilling (basin ~400,000 years old) **[Inference]** | ~500 (flock of haplochromines) | Extraordinarily rapid; hybrid origin (Meier et al., 2017) |
| Lake Malawi | ~ 4–5 Ma (with deep-water phases) | ~600–1000 | Predominantly mbuna (rock-dwelling) and utaka |
| Lake Tanganyika | ~9–12 Ma | ~250 | Ancient, morphologically and behaviorally most diverse; multiple tribes |

- Cichlids exhibit a **pharyngeal jaw apparatus** (a key innovation), which decouples prey capture (oral jaws) from food processing (pharyngeal jaws).
- **Diversification axes:** trophic morphology (jaws, teeth), habitat (rock vs. sand vs. open water), and male nuptial coloration (sexual selection).
- **Three-axis model of cichlid radiation (Streelman & Danley, 2003):** habitat divergence first, then trophic divergence, then sexual signal divergence.
- **Genomic features:** the Lake Victoria Region Superflock likely derives from admixture of two ancient riverine lineages; introgression provided variation for rapid radiation (Meier et al., 2017). Explosive radiations are associated with elevated rates of gene duplications, regulatory evolution, and opsin (vision) gene changes.
- **Environmental collapse:** eutrophication of Lake Victoria (turbidity) reduced color-based mate discrimination, leading to hybridization and speciation reversal in some species pairs, and the introduced Nile perch (*Lates niloticus*) caused massive extinctions.

#### 3. *Anolis* Lizards of the Caribbean

- Greater Antillean islands (Cuba, Hispaniola, Jamaica, Puerto Rico) each independently evolved a similar set of six **ecomorphs**: trunk-ground, trunk, trunk-crown, crown-giant, grass-bush, and twig.
- Ecomorphs differ in limb length, toe-pad size, body size, and perch preference; convergence has been documented repeatedly (Losos, 2009).
- **Replicated adaptive radiation:** each island radiation reached similar ecomorph sets independently, indicating that natural selection drives predictable outcomes.
- **Experimental evidence:** introducing *Anolis sagrei* to small Bahamian islands with different vegetation shows rapid evolution of limb length to match perch diameter within a few generations (Losos et al., 1997, 2006).
- **Genomic and developmental data:** *Anolis carolinensis* was the first reptile genome sequenced; recent work shows extensive gene flow and cryptic diversity.

```mermaid
flowchart TD
    A[Mainland Anolis ancestor] --> B[Colonizes Greater Antilles]
    B --> C[Cuba radiation]
    B --> D[Hispaniola radiation]
    B --> E[Jamaica radiation]
    B --> F[Puerto Rico radiation]
    C --> G[Six ecomorphs evolve independently]
    D --> G
    E --> G
    F --> G
    G --> H[Convergent evolution:<br/>trunk-ground, trunk, trunk-crown,<br/>crown-giant, grass-bush, twig]
```

#### 4. Hawaiian Radiations

- **Hawaiian honeycreepers (Drepanidinae):** more than 50 species (about 17 extant, many extinct) from a single finch-like ancestor that arrived ~5–7 Ma **[Inference: date estimates vary]**; bill shapes range from seed-cracking to nectar-probing and insect-gleaning. Many have gone extinct because of introduced avian malaria and habitat loss.
- **Silversword alliance (Asteraceae: *Argyroxiphium*, *Dubautia*, *Wilkesia*):** ~30 species derived from a California tarweed ancestor; diverse growth forms (rosette shrubs, trees, cushion plants, vines) across moist forest, bogs, and alpine desert habitats (Baldwin & Sanderson, 1998).
- **Hawaiian *Drosophila*:** over 1,000 species (nearly a quarter of known *Drosophila* diversity) from one or a few colonizations; elaborate courtship, lek behavior, and host plant specialization. The progression rule: colonization generally follows the island chain from older to younger islands.
- **Hawaiian lobelioids (Campanulaceae):** over 125 species.
- **Hawaiian *Tetragnatha* spiders:** spiny-leg and other ecomorphs repeating on separate islands (Gillespie, 2004).

#### 5. Three-Spine Sticklebacks (*Gasterosteus aculeatus*)

- Marine sticklebacks colonized freshwater lakes and streams after the last glaciation (~10,000–15,000 years ago), repeatedly evolving parallel freshwater forms.
- **Benthic–limnetic species pairs** in British Columbian lakes (e.g., Paxton, Priest) differ in body size, gill raker number, and feeding niche; reproductive isolation (assortative mating and hybrid unfitness) is strong (Schluter & McPhail).
- **Parallel evolution:** repeated loss of armor plates through the *Eda* (Ectodysplasin) gene and pelvic spine loss through *Pitx1* regulatory deletions (Colosimo et al., 2005; Chan et al., 2010).
- Standing genetic variation in the marine population supplies alleles rapidly to freshwater populations ("transporter hypothesis," Schluter & Conte, 2009).

#### 6. Mammalian Radiation After the K–Pg Extinction

- Placental mammals diversified into the vacated ecological space after non-avian dinosaurs and many other lineages went extinct ~66 Ma.
- Rapid appearance of major orders (ungulates, carnivorans, primates, cetaceans, bats) in the Paleocene and Eocene.
- **Debate:** molecular clock analyses suggest that crown placental orders originated in the Cretaceous, while most fossils of modern orders appear after the K–Pg boundary (the "explosive" versus "long fuse" versus "short fuse" models). **[Inference]** Recent large-scale phylogenomic analyses favor a "long-fuse"/intermediate scenario with interordinal divergences before the extinction but significant ordinal-level diversification afterward.

#### 7. Other Well-Studied Radiations

- **Galápagos mockingbirds, tortoises, and *Scalesia* (Asteraceae tree daisies).**
- **Cichlid-like radiation in Cameroon crater lakes** (see sympatric speciation).
- **Lake Baikal amphipods and sculpins:** hundreds of endemic species in the world's deepest lake.
- **Marine iguanas and lava lizards** (Galápagos).
- **Caribbean *Sphaerodactylus* geckos and *Eleutherodactylus* frogs.**
- **Madagascan radiations:** lemurs, tenrecs, mantellid frogs, vangid birds, and chameleons.
- **Australian radiations:** marsupials, *Eucalyptus*, and agamid lizards.
- **Andean radiations:** *Lupinus* (lupines; among the fastest plant diversification rates recorded, Hughes & Eastwood, 2006), Andean hummingbirds, and *Espeletia* (frailejones).
- **Angiosperms:** the "abominable mystery" of rapid Cretaceous flowering plant diversification (Darwin's term).
- **Microbial adaptive radiation:** experimental populations of *Pseudomonas fluorescens* in static microcosms diversify into "smooth," "wrinkly spreader," and "fuzzy spreader" morphotypes within days (Rainey & Travisano, 1998), and *Escherichia coli* long-term evolution experiments show ecological diversification (Lenski) including the Cit⁺ innovation.

---

### Genetic and Genomic Basis of Adaptive Radiation

```mermaid
flowchart TD
    A[Sources of genetic variation<br/>for radiation] --> B[Standing genetic variation]
    A --> C[De novo mutations]
    A --> D[Hybridization and introgression<br/>combinatorial mechanism]
    A --> E[Gene and genome duplication]
    A --> F[Regulatory and developmental evolution]
    B --> G[Rapid response to selection]
    D --> H[Hybrid swarm origin of radiations<br/>e.g., Lake Victoria cichlids]
    F --> I[Modular changes in gene expression<br/>e.g., beak shape, pelvic loss]
    E --> J[Neofunctionalization<br/>e.g., cichlid opsins]
```

#### Standing Variation and the Transporter Hypothesis

Rapid adaptation is easier when alleles already exist at appreciable frequency. Compared with new mutations, standing variation:

- Has a higher chance of escaping loss due to drift
- Is already tested by selection in other environments
- Enables faster response (avoids waiting for new mutations)

The probability that a beneficial allele with selective advantage $s$ from standing variation at initial frequency $p_0$ fixes is approximately

$$P_{\text{fix}} \approx 1 - e^{-2 N_e s\, p_0 \cdot \ldots}$$

Note: the exact formula depends on the model. A simpler approximation for a new mutation is $P_{\text{fix}} \approx 2s$, while alleles present in $k$ copies have roughly $1 - (1-2s)^k$ probability of fixation. **[Inference: simplified single-locus approximation]**

#### Combinatorial Mechanism of Hybridization

The **syngameon** and **hybrid swarm** hypotheses posit that hybridization supplies novel allele combinations that fuel radiation (Seehausen, 2004). Evidence includes:

- Lake Victoria and Lake Malawi cichlids (ancient admixture before radiation)
- *Heliconius* butterflies (introgression of wing-pattern alleles)
- Darwin's finches (introgression at *HMGA2*, *ALX1*)
- Sunflowers (*Helianthus*) hybrid species
- Alpine whitefishes and *Senecio* plants

Seehausen (2004) proposed that hybridization preceding radiation increases the potential for rapid diversification by generating transgressive segregation and new combinations of alleles.

#### Regulatory and Developmental Basis

- **Modular changes in gene expression** often underlie repeated morphological transitions (e.g., *Pitx1* enhancer deletion in stickleback pelvis, *Eda* alleles in armor, *BMP4* and *CaM* expression in finch beaks, *optix* in *Heliconius* wing patterns).
- **Cis-regulatory evolution** provides low-pleiotropy targets for adaptation.
- **Gene duplication** provides raw material (e.g., opsin duplications in cichlids, expansion of gene families under selection).

#### Adaptive Radiation and Genomic Architecture

- **Chromosomal inversions and supergenes** can hold together co-adapted combinations of alleles (e.g., *Heliconius numata* supergene, cichlid sex-determination and inversions).
- **Genomic islands of divergence** within species flocks identify loci under divergent selection amid a background of gene flow.
- **Convergent genomic changes:** parallel adaptation often involves the same genes (e.g., *Eda* in sticklebacks, *MC1R* in pigmentation), though not always.

---

### Ecological Speciation and Reproductive Isolation in Radiations

**Ecological speciation** occurs when reproductive isolation evolves between populations as a consequence of divergent selection between environments.

#### Sources of Reproductive Isolation

| Type | Description | Example |
| --- | --- | --- |
| Habitat isolation | Species occupy different habitats or microhabitats | Benthic and limnetic sticklebacks |
| Immigrant inviability | Migrants are poorly adapted to the other habitat | *Timema* stick insects on different host plants |
| Ecologically dependent hybrid inviability | Hybrids intermediate for a trait perform poorly in either environment | Stickleback hybrids with intermediate feeding morphology |
| Sexual isolation via magic traits | Traits under natural selection also act in mate choice | Beak size and song in Darwin's finches; body size in sticklebacks |
| Sensory drive | Adaptation of signals and sensory systems to the local environment causes mating isolation | Cichlid opsin variation with water clarity |
| Temporal isolation | Divergence in breeding time associated with resource timing | *Rhagoletis* apple and hawthorn races |

**Key Points**

- The strength of reproductive isolation typically increases with divergence time and ecological differences, giving a positive relationship between ecological divergence and isolation (isolation-by-adaptation).
- Experimental studies show that divergent selection between environments can produce reproductive isolation within tens of generations (e.g., *Drosophila* laboratory populations reared on different media, though effect sizes vary).

---

### Macroevolutionary Perspectives

#### Adaptive Radiation, Diversification, and Disparity

- **Morphological disparity** may precede or lag behind taxonomic diversity.
- The **Cambrian explosion** (~540–520 Ma) is often described as an animal adaptive radiation: many major body plans (phyla) appeared within ~20 Myr, driven by ecological opportunity (oxygenation, predation, novel ecological interactions), developmental gene regulatory innovations, and fossilization biases **[Inference: relative importance of each is debated]**.
- **Post-extinction radiations:** the Triassic recovery after the end-Permian extinction (archosaurs, mammaliaforms, modern corals), the Paleogene diversification of mammals and birds, and the Miocene radiation of grasses and grazers.
- **Angiosperm radiation:** rapid diversification through the Cretaceous with co-radiation of pollinators (bees, flies, butterflies) and herbivores.

#### Diversity-Dependence and Limits to Diversification

- Many radiations show **slowdowns** in speciation as niche space is filled (Rabosky & Lovette, 2008; Phillimore & Price, 2008).
- Bounded versus unbounded diversity: whether ecosystems have a carrying capacity for species is debated. Fossil evidence for global diversity suggests expansion through the Phanerozoic, with major extinctions resetting.
- **Red Queen and Court Jester hypotheses:** biotic interactions (Red Queen) versus environmental change (Court Jester) as drivers of diversification. Adaptive radiations emphasize biotic interactions and ecological opportunity.

#### Incumbency and Priority Effects

- The presence of established competitors can inhibit radiation (incumbency effect).
- **Priority effects:** early-arriving lineages may preempt niches and hinder later colonists.
- Adaptive radiation potential is highest for the first colonists of empty archipelagos and lakes.

#### Adaptive Radiation and Extinction

- Radiations are vulnerable to extinction, especially on islands and in lakes (small ranges, specialized species). Hawaiian honeycreepers have lost more than half their species, and cichlids in Lake Victoria have suffered mass extinction from Nile perch introduction and eutrophication.
- **Radiation–extinction balance:** some radiations "boom and bust" and leave depauperate remnants.

---

### Quantitative and Phylogenetic Methods

```mermaid
flowchart TD
    A[Study system] --> B[Phylogeny reconstruction<br/>time-calibrated tree]
    B --> C[Diversification analysis]
    B --> D[Trait evolution analysis]
    C --> E[LTT plots, gamma statistic]
    C --> F[Birth-death models<br/>BAMM, RPANDA, TESS]
    C --> G[State-dependent diversification<br/>BiSSE, HiSSE, MuSSE]
    D --> H[Model comparison<br/>BM, OU, EB]
    D --> I[Disparity through time]
    E --> J[Identify early burst or slowdown]
    F --> J
    G --> K[Test key innovation effects]
    H --> J
    I --> J
    J --> L[Test criteria:<br/>monophyly, correlation,<br/>trait utility, rapid speciation]
```

#### Gamma Statistic

The gamma statistic ($\gamma$; Pybus & Harvey, 2000) tests whether internal nodes are concentrated near the root (early burst) or near the tips of a phylogeny, relative to a constant-rate pure-birth model.

- $\gamma < 0$: nodes are closer to the root than expected (diversification slowdown, consistent with niche filling)
- $\gamma \approx 0$: constant-rate diversification
- $\gamma > 0$: nodes closer to the tips (accelerating diversification)

Under the null (pure birth), $\gamma$ is approximately standard normal; a value below $-1.645$ indicates significant slowdown at the 5% level (one-tailed). Incomplete taxon sampling biases $\gamma$ toward negative values, so corrections (Monte Carlo constant-rate tests with sampling fraction, MCCR) are needed.

#### Diversification Rate Methods

| Method | Purpose |
| --- | --- |
| BAMM | Bayesian identification of rate shifts across a tree (criticized for prior sensitivity and issues in likelihood; see Moore et al., 2016) |
| RPANDA | Time-dependent and diversity-dependent birth–death models |
| TESS | Episodic birth–death models, including mass extinctions |
| BiSSE, MuSSE, HiSSE, QuaSSE | State-dependent speciation and extinction; test whether a trait (key innovation) is associated with diversification rate, with hidden-state variants (HiSSE) to reduce false positives |
| MEDUSA | Stepwise detection of shifts in diversification rate |
| Sister-clade comparisons | Simple test of a key innovation by comparing species richness between a trait-bearing clade and its sister |

Sister clades of equal age allow a direct test of association between a trait and richness (Slowinski & Guyer, 1993): with the null of equal diversification, the probability that a particular clade of a sister pair has $\geq n$ of the total $N$ species is

$$P = \frac{N - n + 1}{N - 1}\text{... (for }n \geq N/2\text{ up to boundary conditions)}$$

**[Inference: the exact expression varies with the null model; see the original Slowinski–Guyer treatment.]** A commonly cited version for a sister pair with total $N$ species: the probability that one clade contains $N - k$ or more species is $2/(N-1) \times (k+1)$ adjusted for the two-tailed case, so the test has low power for small clades.

#### Disparity and Morphospace Analysis

- **Disparity through time (DTT):** compares subclade disparity relative to total clade disparity through time; values below the null indicate that morphological variation is partitioned among subclades early (early burst).
- **Morphospace occupation** (principal component analysis of trait matrices) quantifies niche packing and the volume of morphospace.

$$\text{Sum of variances} = \sum_{i=1}^{p}\text{Var}(PC_i)$$

Sum-of-variances or the sum-of-ranges metrics summarize disparity.

#### Quantifying Divergent Selection

- **QST–FST comparison:** $Q_{ST} > F_{ST}$ suggests divergent selection on the trait; $Q_{ST} \approx F_{ST}$ suggests drift.

$$Q_{ST} = \frac{\sigma^2_{GB}}{\sigma^2_{GB} + 2\sigma^2_{GW}}$$

where $\sigma^2_{GB}$ is the between-population additive genetic variance and $\sigma^2_{GW}$ is the within-population additive genetic variance.

- **Selection gradients** ($\beta$) from field studies of fitness versus trait values.
- **Reciprocal transplant experiments:** local adaptation manifests as higher fitness of natives in their home environment.

---

### Worked Examples

#### Example 1: Diversification Rate

A clade of cichlids in a crater lake has 11 species, is 1.0 Myr old (crown), and the assumed relative extinction fraction $\epsilon = 0.5$.

$$\hat{r} = \frac{1}{t}\ln\left(N(1-\epsilon)+\epsilon\right) = \frac{1}{1.0}\ln\left(11 \times 0.5 + 0.5\right) = \ln(6) \approx 1.79 \text{ per Myr}$$

Compared with a continental sister lineage with 4 species in a 20 Myr crown age at $\epsilon = 0.5$:

$$\hat{r} = \frac{1}{20}\ln(4 \times 0.5 + 0.5) = \frac{\ln(2.5)}{20} \approx 0.0458 \text{ per Myr}$$

The crater lake lineage diversifies roughly 39 times faster, illustrating the explosive rates typical of adaptive radiations into ecological opportunity **[Inference: estimates are highly sensitive to the assumed age and extinction fraction]**.

#### Example 2: QST–FST Test Logic

- Neutral markers give $F_{ST} = 0.05$ between benthic and limnetic populations.
- Common-garden breeding gives $Q_{ST} = 0.62$ for gill raker number.
- Because $Q_{ST} \gg F_{ST}$, divergence in gill raker number exceeds neutral expectation, implying divergent natural selection.

#### Example 3: Simulating Diversity-Dependent Diversification

```python
import numpy as np

def simulate_dd_radiation(lambda0=1.0, mu=0.1, K=50, t_max=20, dt=0.01, seed=1):
    """
    Diversity-dependent diversification (logistic speciation, constant extinction).
    lambda(N) = lambda0 * (1 - N / K), clipped at zero.
    Simulates species number N(t) via a stochastic birth-death process using
    small time steps (tau-leaping approximation).
    """
    rng = np.random.default_rng(seed)
    N = 1
    times = [0.0]
    counts = [N]
    t = 0.0
    while t < t_max and N > 0:
        lam = max(lambda0 * (1 - N / K), 0.0)
        births = rng.poisson(lam * N * dt)
        deaths = rng.poisson(mu * N * dt)
        N = max(N + births - deaths, 0)
        t += dt
        times.append(t)
        counts.append(N)
    return np.array(times), np.array(counts)

def gamma_like_slowdown(times, counts):
    """Crude diagnostic: compare early versus late per-lineage accumulation."""
    mid = len(times) // 2
    early_rate = (np.log(max(counts[mid], 1)) - np.log(max(counts[0], 1))) / times[mid]
    late_rate = (np.log(max(counts[-1], 1)) - np.log(max(counts[mid], 1))) / (times[-1] - times[mid])
    return early_rate, late_rate

t, n = simulate_dd_radiation()
early, late = gamma_like_slowdown(t, n)
print(f"Final species number: {n[-1]}")
print(f"Early log-growth rate: {early:.3f}")
print(f"Late  log-growth rate: {late:.3f}")
```

**Output** (illustrative; the exact values depend on the random seed)



```
Final species number: ~40-48
Early log-growth rate: ~0.3-0.5
Late  log-growth rate: ~0.00-0.05
```

**Interpretation:** Species number rises quickly then plateaus near a carrying capacity below $K$ (reduced by extinction). The early rate substantially exceeds the late rate, the signature of a diversification slowdown consistent with niche filling and negative $\gamma$ in tree-based analyses.

---

### Non-Adaptive and Other Radiation Types

| Type | Definition | Example |
| --- | --- | --- |
| Adaptive radiation | Speciation coupled to ecological divergence | Darwin's finches, cichlids, *Anolis* |
| Non-adaptive radiation | Rapid speciation without ecological differentiation, often via geographic isolation or sexual selection | Some Hawaiian *Laupala* crickets (song-driven), some land snails, *Albinaria* snails |
| Geographic (allopatric) radiation | Diversification from repeated allopatric fragmentation | Montane sky-island lineages |
| Sexual-selection radiation | Divergence in mate choice and signals drives speciation | Hawaiian *Laupala* crickets, some cichlids |
| Habitat-driven radiation | Radiations associated with habitat heterogeneity or new biomes | Cape flora (Fynbos), páramo plants |
| Evolutionary radiation (broad) | Any rapid increase in species number in a clade | Encompasses all of the above |

**Key Points**

- Gittenberger (1991) introduced the concept of **non-adaptive radiation**, and Rundell & Price (2009) reviewed how to distinguish adaptive from nonadaptive radiations using ecological and phenotypic data.
- Ecological and geographic factors can jointly contribute to species accumulation, and classifications can overlap.

---

### Experimental Adaptive Radiation

#### Microbial Evolution Experiments

- ***Pseudomonas fluorescens* SBW25 in static microcosms** (Rainey & Travisano, 1998): the ancestral smooth (SM) morph diversifies within days into "wrinkly spreader" (WS) mats at the air–liquid interface and "fuzzy spreader" (FS) morphs at the bottom. Diversification depends on ecological opportunity (spatially structured environment) and is lost in well-mixed shaken cultures.
- **Genetic basis:** mutations in *wsp*, *aws*, and *mws* pathways (diguanylate cyclase regulation) cause the wrinkly spreader phenotype; a small number of mutational routes repeatedly give the same phenotype (parallel evolution).
- ***Escherichia coli* long-term evolution experiment (LTEE, Lenski):** ecological diversification into coexisting lineages (e.g., the S and L lineages in Ara–2) and evolution of aerobic citrate utilization (Cit⁺) after ~31,000 generations in one population (Blount et al., 2008, 2012), through potentiation, actualization, and refinement.

#### Field Experiments

- ***Anolis sagrei* island introductions** (Losos et al.) show rapid limb-length shifts in response to vegetation.
- **Stickleback mesocosm experiments** show rapid selection on freshwater-adaptive traits.
- **Guppy introduction experiments** (Endler, Reznick) show life history evolution within a few generations in the absence versus presence of predators.

**Key Points**

- Experimental radiations demonstrate that ecological opportunity, competition, and heterogeneity suffice to generate diversification in short time frames.
- Experiments allow direct tests of the role of specific factors (e.g., spatial structure) but may not capture the scale of natural radiations.

---

### Debates and Current Perspectives

| Issue | Positions |
| --- | --- |
| Is ecological opportunity necessary? | Most models say yes, but many species-rich clades diversify without obvious opportunity |
| Are early bursts common? | Fossil radiations often show early bursts; extant-only comparative studies frequently do not detect them |
| Role of key innovations | Difficult to test causally; state-dependent diversification models can yield false positives without hidden-state correction |
| Genetic prerequisites | Standing variation, hybridization (combinatorial), and evolvability may predispose lineages to radiate |
| Predictability | Replicated radiations (*Anolis*, sticklebacks) suggest predictability; contingency (unique historical events) also shapes outcomes |
| Gene flow | Radiations often occur with gene flow; the extent to which gene flow facilitates or hinders radiation is debated |
| Diversity dependence | Evidence for negative diversity-dependence is widespread but debated in relation to extinction and sampling |
| "Adaptive" versus "non-adaptive" | The distinction is a continuum; teasing apart ecological and non-ecological contributions is difficult |

**[Inference]** Rabosky (2013, 2020) argued that many clades may not be bounded by ecological limits and that diversification may often be governed by factors other than niche filling; this remains contested, and empirical answers vary among taxa.

---

### Conservation and Applied Relevance

- **Threats to radiations:** invasive species (Nile perch in Lake Victoria; avian malaria in Hawaii), habitat degradation, eutrophication, and climate change threaten adaptive radiations, many of which occur in island and lake systems with small ranges.
- **Speciation reversal:** environmental degradation can erode reproductive barriers (Lake Victoria cichlids, Lake Constance and Enos Lake sticklebacks).
- **Evolutionary potential:** conservation frameworks increasingly aim to protect the ecological and evolutionary processes that generate diversity, not just extant species.
- **Biotechnology and medicine:** adaptive radiation dynamics inform understanding of antibiotic resistance evolution, pathogen diversification, and cancer clonal diversification in heterogeneous tissue environments **[Inference: analogies are used heuristically and may not map exactly]**.
- **Bioprospecting:** radiated groups produce chemical diversity (cone snail venoms, *Anolis* and honeycreeper adaptations) of value in pharmacology.

---

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| Adaptive radiation always requires islands | It occurs on continents too (mammals after K–Pg, angiosperms, Andean lupines) and in lakes, oceans, and microbial systems |
| Any large clade is an adaptive radiation | Species richness alone is insufficient; ecological divergence linked to speciation is required |
| Radiations are always rapid on human timescales | Timescales range from days (bacterial microcosms) to tens of millions of years |
| Ecological opportunity is enough | The lineage also needs the genetic and developmental capacity to exploit it |
| Key innovations always trigger radiations | Many innovations do not lead to diversification; effects depend on ecological context |
| Radiations proceed without gene flow | Gene flow and hybridization are common and can be creative |
| Darwin's finches show only natural selection | Sexual selection, hybridization, and drift also contribute |
| Adaptive radiation is a process completed once | Radiations can be re-triggered, truncated by extinction, or reversed |
| Diversification always slows as niches fill | Some clades show constant or accelerating diversification rates |

---

### Study Questions

1. State Schluter's four criteria for an adaptive radiation and explain how each can be tested.
2. Explain how ecological opportunity arises, and give examples from islands, lakes, and post-extinction settings.
3. Compare the roles of key innovations and ecological opportunity in triggering radiation, using cichlid pharyngeal jaws as an example.
4. A clade of 60 species has a crown age of 6 Myr. Assuming $\epsilon = 0$, calculate its net diversification rate. How would the estimate change if $\epsilon = 0.9$?
5. Describe how the gamma statistic and lineage-through-time plots are used to detect diversification slowdowns, and discuss the impact of incomplete sampling.
6. Explain the transporter hypothesis and how it accounts for parallel evolution in sticklebacks.
7. What evidence supports the role of hybridization in fueling the Lake Victoria cichlid radiation? What limitations remain?
8. Distinguish adaptive from non-adaptive radiations. How would you design a study to classify a newly discovered species flock?
9. Discuss how QST–FST comparisons are used to infer divergent selection in radiations.
10. How do experimental radiations in *Pseudomonas fluorescens* demonstrate the importance of environmental heterogeneity?

---

**Conclusion**

Adaptive radiation is the coupling of rapid speciation with ecological and phenotypic divergence, typically triggered by ecological opportunity such as colonization of islands and lakes, extinction of competitors, or the evolution of key innovations. Its core mechanisms are divergent natural selection, competition, ecological speciation, and sexual selection, drawing on standing genetic variation, hybridization, and regulatory evolution. Landmark systems (Darwin's finches, cichlids, *Anolis* lizards, Hawaiian lineages, sticklebacks, and post-extinction mammals) demonstrate both replicated, predictable outcomes and historical contingency, while comparative phylogenetic, disparity, and genomic tools are refining tests of early bursts, key innovations, and diversity-dependence. **[Inference]** Whether diversification generally slows as niches fill, and how commonly radiations are limited by ecological carrying capacity, remain actively debated and likely vary among clades.

**Related Topics**

- Ecological speciation and magic traits
- Hybridization and introgression as sources of adaptive variation
- Key innovations and evolutionary novelty
- Character displacement and niche partitioning
- Convergent and parallel evolution
- Mass extinctions and recovery radiations
- Phylogenetic comparative methods (BM, OU, early burst, state-dependent diversification)
- Island biogeography and species–area relationships
- Punctuated equilibrium versus phyletic gradualism
- Macroevolutionary patterns: diversification rates, extinction, and mass extinctions
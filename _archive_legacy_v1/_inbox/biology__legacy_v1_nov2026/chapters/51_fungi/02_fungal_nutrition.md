## Fungal Nutrition


### Overview

Fungi are **chemoheterotrophs** and, with very few exceptions, obtain energy and carbon from pre-formed organic compounds. Their defining nutritional strategy is **external digestion followed by absorption**: hyphae secrete hydrolytic enzymes into the surrounding substrate, break down polymers into soluble monomers, and then import those monomers across the plasma membrane using transporters.

The filamentous body (hyphae and mycelium) is a structural adaptation to this strategy. Thin, branching tubes maximize surface area in contact with the substrate, and tip growth lets the fungus push into new nutrient sources while translocating resources through the existing network.

**Key Points**

- Fungi are absorptive heterotrophs: they digest outside the cell and absorb afterward.
- Nutritional modes include **saprotrophy**, **parasitism**, **mutualistic symbiosis**, and **predation**; many fungi are flexible and shift between modes.
- Fungi are major decomposers of lignocellulose and a central link in global carbon and nutrient cycles.
- Fungi require carbon, nitrogen, phosphorus, sulfur, macro- and micronutrients, and sometimes vitamins, depending on the species.
- Nutrient uptake is driven by proton-coupled transporters powered by the plasma membrane H⁺-ATPase.
- Fungal metabolism is tightly regulated, notably by carbon catabolite repression and nitrogen metabolite repression.

### The Absorptive Nutritional Strategy

#### Stages of Extracellular Digestion and Uptake

1. **Sensing**: the hypha detects substrate cues (sugars, amino acids, pH, ammonium) through membrane receptors and transceptors.
2. **Secretion**: vesicles deliver hydrolytic enzymes to the hyphal tip, where the wall is most permeable. Many enzymes are anchored to or retained within the wall; others diffuse into the substrate.
3. **Extracellular hydrolysis**: polymers (cellulose, hemicellulose, starch, proteins, lipids, chitin) are cleaved into oligomers and monomers.
4. **Uptake**: transporters import sugars, amino acids, peptides, ammonium, phosphate, and other products.
5. **Intracellular metabolism and storage**: nutrients enter glycolysis, the TCA cycle, and biosynthetic pathways, or are stored as glycogen, trehalose, lipid droplets, and polyphosphate.
6. **Translocation**: nutrients move along hyphae through cytoplasmic streaming, vacuolar tubules, and, in some fungi, specialized cords.

```mermaid
flowchart LR
    A["Substrate polymers: cellulose, protein, starch, lignin"] --> B["Hyphal tip secretes hydrolytic enzymes"]
    B --> C["Extracellular hydrolysis to oligomers and monomers"]
    C --> D["Transporters import sugars, amino acids, NH4+, Pi"]
    D --> E["Intracellular metabolism: glycolysis, TCA, biosynthesis"]
    D --> F["Storage: glycogen, trehalose, lipids, polyphosphate"]
    E --> G["Growth and wall synthesis"]
    F --> H["Translocation through mycelium"]
    H --> G
```

#### Why Hyphae Suit Absorption

For a cylindrical hypha of radius $r$, the surface-area-to-volume ratio is:

$$\frac{SA}{V} = \frac{2\pi rL}{\pi r^2 L} = \frac{2}{r}$$

For $r = 2.5\ \mu m$, $SA/V = 0.8\ \mu m^{-1}$. A thin hypha therefore exposes a large membrane surface relative to its cytoplasmic volume, which favors rapid exchange with the substrate.

### Nutritional Modes

| Mode | Source of nutrients | Key features | Examples |
| --- | --- | --- | --- |
| Saprotrophy | Dead organic matter | Secretes extensive enzyme arsenals; drives decomposition and nutrient cycling | *Aspergillus*, *Trichoderma*, *Rhizopus*, wood-decay Basidiomycota |
| Parasitism / pathogenesis | Living host tissue | Specialized penetration structures; may secrete toxins and effectors | Rusts, smuts, powdery mildews, *Candida*, *Magnaporthe oryzae* |
| Mutualism | Exchange with a partner | Trade of fungal-acquired nutrients for host carbon | Mycorrhizae, lichens, endophytes, insect-fungus farming |
| Predation | Small animals such as nematodes | Hyphal traps and adhesive structures | *Arthrobotrys oligospora*, *Pleurotus* spp. (nematode-trapping toxins) |
| Commensalism and others | Host-associated resources without clear harm or benefit | Gut and skin fungal communities | Various yeasts |

Many fungi show **trophic flexibility** (for example, hemibiotrophs such as *Colletotrichum* begin as biotrophs and later become necrotrophs, and some endophytes become saprotrophs after host senescence). Classification of a species into a single mode is therefore often an approximation.

#### Saprotrophic Subtypes

- **Primary decomposers** colonize fresh, labile material (e.g., sugar fungi such as *Mucor*).
- **Secondary and later decomposers** degrade more recalcitrant polymers such as cellulose and lignin.
- **Litter decomposers** and **soil humus decomposers** are distinguished by substrate and depth.
- **Coprophilous fungi** colonize herbivore dung.

#### Parasitic Subtypes

- **Biotrophs** feed on living cells and keep the host alive (e.g., powdery mildews, rusts), often with haustoria.
- **Necrotrophs** kill host tissue, typically using toxins and cell-wall-degrading enzymes, and then feed on the dead cells.
- **Hemibiotrophs** use a biotrophic phase followed by a necrotrophic phase.

### Extracellular Enzymes

Fungi are rich in secreted enzymes, and their repertoire is often reflected in genome content (for instance, expansions of carbohydrate-active enzyme families in wood decayers).

| Enzyme class | Substrate | Notes |
| --- | --- | --- |
| Cellulases (endoglucanases, cellobiohydrolases, $\beta$-glucosidases) | Cellulose ($\beta$-1,4-glucan) | Act synergistically to release glucose and cellobiose |
| Lytic polysaccharide monooxygenases (LPMOs) | Crystalline cellulose and other polysaccharides | Copper-dependent oxidative cleavage that boosts hydrolytic enzymes |
| Hemicellulases (xylanases, mannanases, arabinofuranosidases) | Hemicellulose | Release pentoses and hexoses |
| Pectinases (polygalacturonases, pectate lyases, pectin methylesterases) | Pectin | Important in plant pathogenesis |
| Amylases and glucoamylases | Starch | Used in industrial fermentation |
| Proteases (serine, aspartic, metallo-) | Proteins | Release peptides and amino acids; also virulence factors |
| Lipases and esterases | Lipids | Release fatty acids and glycerol |
| Chitinases | Chitin | Remodel own walls and degrade insect and fungal chitin |
| Phosphatases (acid and alkaline) | Organic phosphate esters | Mobilize phosphorus |
| Phytases | Phytate | Release phosphate from phytic acid |
| Ligninolytic enzymes (lignin peroxidase, manganese peroxidase, versatile peroxidase, laccase) | Lignin | Oxidative, non-hydrolytic depolymerization |
| Cutinases | Cutin | Penetration of plant cuticle |

#### Lignocellulose Degradation

Plant cell walls are composites of cellulose, hemicellulose, and lignin. Lignin is an aromatic polymer that physically shields polysaccharides and resists hydrolysis, so its breakdown requires **oxidative** enzymes and radicals.

| Decay type | Typical fungi | Result |
| --- | --- | --- |
| **White rot** | Many Agaricomycotina (e.g., *Phanerochaete chrysosporium*, *Trametes versicolor*) | Degrades lignin along with cellulose and hemicellulose; wood becomes pale and fibrous |
| **Brown rot** | Certain Agaricomycotina (e.g., *Serpula lacrymans*, *Gloeophyllum trabeum*) | Removes cellulose and hemicellulose using Fenton-type radical chemistry; leaves modified lignin that appears brown and crumbly |
| **Soft rot** | Mostly Ascomycota (e.g., *Chaetomium*) | Cellulose degradation in cell walls under moist conditions, forming cavities in wood |

Brown rot fungi are generally described as having evolved from white rot ancestors with loss of some ligninolytic genes, though detailed evolutionary histories remain an area of active research.

**Example: Fenton-type reaction (brown rot)**

A commonly described mechanism generates hydroxyl radicals that attack polysaccharides:

$$Fe^{2+} + H_2O_2 \rightarrow Fe^{3+} + OH^- + \cdot OH$$

Fungal-produced low-molecular-weight chelators and reductants cycle iron so that radicals form near the wood cell wall rather than at the hypha, which allows radical chemistry to occur beyond the reach of the enzymes themselves. The specific chelator and redox mechanisms differ among species and remain under study.

### Nutrient Uptake and Transport

#### Energy Coupling

Fungal plasma membrane transport is mainly driven by a proton gradient. The **plasma membrane H⁺-ATPase (Pma1)** pumps protons out of the cell, creating an electrochemical gradient (an inside-negative membrane potential and an acidic exterior). Many nutrient transporters then use **H⁺ symport** to import substrates against concentration gradients.

$$\Delta p = \Delta\psi - \frac{2.3RT}{F}\Delta pH$$

Here $\Delta p$ is the proton-motive force, $\Delta\psi$ is the membrane potential, and $\Delta pH$ is the pH difference across the membrane. This expression is standard in bioenergetics and is applied to fungal plasma membranes with the sign conventions of the chosen reference.

#### Transporter Types

| Nutrient | Transporter families / examples | Mechanism |
| --- | --- | --- |
| Hexose sugars | Hxt family (Hxt1–Hxt17 in *S. cerevisiae*), Mfs-type sugar transporters | Facilitated diffusion or H⁺ symport depending on the transporter |
| Disaccharides | Mal11 (maltose), Mph proteins | H⁺ symport |
| Amino acids | Gap1 (general amino acid permease), Agp1, specific permeases | H⁺ symport |
| Peptides | Ptr2 (PTR family), OPT family | H⁺ symport |
| Ammonium | Mep (methylammonium/ammonium permease) family | Ammonium uptake, with sensing roles in some species |
| Nitrate | Nrt2 family | H⁺ symport |
| Phosphate | High-affinity Pho84 (H⁺ symport), low-affinity Pho87/Pho90 | Regulated by the PHO pathway |
| Sulfate | Sul1/Sul2 | H⁺ symport |
| Iron | Ftr1/Fet3 (reductive high-affinity), siderophore-iron transporters (Sit/Arn) | Reductive uptake or chelate-based uptake |
| Zinc | Zrt1, Zrt2 (ZIP family) | High- and low-affinity uptake |
| Copper | Ctr family | High-affinity uptake |

Some transporters double as sensors, called **transceptors** (for example, Gap1 and Mep2 in yeast), linking nutrient availability to signaling.

#### Storage and Internal Distribution

- **Vacuoles** store amino acids (notably arginine), polyphosphate, and ions, and buffer cytoplasmic concentrations.
- **Glycogen and trehalose** are carbohydrate reserves (trehalose also contributes to stress tolerance).
- **Lipid droplets** store triacylglycerols and sterol esters.
- **Siderophores and ferritin-like proteins** manage iron in many species.

#### Long-Distance Translocation

In mycelia, nutrients move from source regions to growing tips, and from sites of uptake to developing fruiting bodies. Mechanisms include cytoplasmic streaming driven by turgor and growth gradients, motor-driven transport along microtubules, and tubular vacuole networks. In many wood- and litter-decomposers, aggregated hyphae form **cords and rhizomorphs** that carry resources across nutrient-poor gaps. Translocation allows fungi to forage across heterogeneous environments, drawing nutrients from rich patches to support growth elsewhere.

### Nutritional Requirements

#### Macro- and Micronutrients

| Element | Typical roles | Typical sources |
| --- | --- | --- |
| Carbon | Backbone of organic molecules; energy | Sugars, organic acids, polysaccharides, lipids, aromatic compounds |
| Nitrogen | Proteins, nucleic acids, chitin | Ammonium, nitrate, amino acids, peptides, urea |
| Phosphorus | Nucleic acids, ATP, phospholipids, polyphosphate | Inorganic phosphate, organic phosphate (via phosphatases and phytases) |
| Sulfur | Cysteine, methionine, glutathione | Sulfate, sulfur amino acids |
| Potassium | Ion homeostasis, turgor | Potassium salts |
| Magnesium | Cofactor for ATP-dependent enzymes | Magnesium salts |
| Iron | Heme, Fe-S cluster proteins | Siderophores, Fe³⁺ reduction |
| Zinc, copper, manganese, molybdenum | Enzyme cofactors | Trace salts |
| Vitamins (thiamine, biotin and others) | Cofactors | Some species are **auxotrophic** and need supplements; others synthesize them |

#### Carbon-to-Nitrogen Considerations

The C:N ratio of a substrate strongly influences fungal growth and decomposition. Wood has a very high C:N ratio and is nitrogen-poor, so wood-decay fungi often scavenge nitrogen, recycle it internally, or rely on associated bacteria. Fungal biomass itself has a relatively low C:N ratio compared with wood. A rough indication of nitrogen demand during growth can be expressed through the carbon use efficiency:

$$CUE = \frac{\text{carbon allocated to biomass}}{\text{carbon assimilated}}$$

Typical values depend strongly on species and substrate, and reported estimates vary across studies.

#### Water and Environmental Conditions

- **Water activity ($a_w$)**: many filamentous fungi tolerate lower water activity than most bacteria, which lets them colonize dry substrates such as stored grain; **xerophiles** can grow at very low $a_w$.
- **pH**: most fungi grow best in slightly acidic conditions (often around pH 4–6), though tolerance ranges are wide.
- **Temperature**: most are mesophilic; some are psychrophilic or thermophilic.
- **Oxygen**: most filamentous fungi are obligate aerobes; many yeasts are **facultative anaerobes** that ferment.

### Central Metabolism

#### Aerobic Respiration and Fermentation

Most fungi oxidize sugars completely through glycolysis, the TCA cycle, and oxidative phosphorylation.

$$C_6H_{12}O_6 + 6\,O_2 \rightarrow 6\,CO_2 + 6\,H_2O$$

Under oxygen limitation, many yeasts ferment sugars to ethanol and carbon dioxide:

$$C_6H_{12}O_6 \rightarrow 2\,C_2H_5OH + 2\,CO_2$$

Some yeasts, including *Saccharomyces cerevisiae*, perform **aerobic fermentation** (the Crabtree effect) at high glucose concentrations, producing ethanol even when oxygen is available. Not all yeasts are Crabtree-positive.

#### Alternative Carbon Sources

When preferred sugars run out, fungi activate pathways for other substrates:

- **Glyoxylate cycle**: allows growth on two-carbon compounds (acetate, ethanol) and fatty acids by bypassing the decarboxylation steps of the TCA cycle.
- **Gluconeogenesis**: regenerates hexoses from non-sugar precursors.
- **$\beta$-oxidation** in peroxisomes: breaks down fatty acids (in fungi, peroxisomes are the major site).
- **Aromatic catabolism**: degradation of lignin-derived aromatics such as through the $\beta$-ketoadipate pathway in many species.

#### Nitrogen Assimilation

Ammonium is incorporated by two main routes:

- **Glutamate dehydrogenase (GDH)**: reductive amination of 2-oxoglutarate:

$$\alpha\text{-ketoglutarate} + NH_4^+ + NADPH \rightarrow \text{glutamate} + NADP^+ + H_2O$$

- **Glutamine synthetase / glutamate synthase (GS-GOGAT)**: higher-affinity ammonium assimilation that is important when ammonium is scarce.

Nitrate is first reduced to nitrite and then to ammonium by nitrate reductase and nitrite reductase before assimilation.

### Regulation of Nutrient Utilization

| Regulatory system | Trigger | Effect | Key components (examples) |
| --- | --- | --- | --- |
| **Carbon catabolite repression (CCR)** | Presence of a preferred sugar such as glucose | Represses genes for utilizing alternative carbon sources | Mig1 in *S. cerevisiae*; CreA in *Aspergillus nidulans*; Snf1 kinase |
| **Nitrogen metabolite repression (NMR)** | Availability of preferred nitrogen (ammonium, glutamine) | Represses genes for utilizing poorer nitrogen sources | GATA factors (Gln3/Gat1 in yeast; AreA in *Aspergillus*) |
| **PHO pathway** | Phosphate limitation | Induces high-affinity phosphate transporters and phosphatases | Pho4, Pho2, Pho80–Pho85 |
| **Iron regulon** | Iron limitation | Induces siderophore synthesis and iron uptake | Aft1/Aft2 (yeast), HapX and SreA (filamentous fungi) |
| **TOR pathway** | Nutrient abundance (especially nitrogen and amino acids) | Promotes growth and ribosome biogenesis, suppresses stress and autophagy responses | TORC1 |
| **cAMP-PKA and Snf3/Rgt2 signaling** | Glucose sensing | Coordinates growth, metabolism, and stress response | Ras, adenylate cyclase, PKA |

**Example: Glucose repression in yeast**

When glucose is abundant, Snf1 kinase is inactive and the transcriptional repressor Mig1 enters the nucleus, repressing genes such as *SUC2* (invertase). When glucose is depleted, Snf1 becomes active and phosphorylates Mig1, which is exported from the nucleus, and the repressed genes are derepressed. This is a standard textbook model; details differ among fungal species.

### Mutualistic Nutrition

#### Mycorrhizae

Mycorrhizae are root-fungus partnerships in which the fungus supplies mineral nutrients and water in exchange for plant-derived carbon (sugars and lipids).

| Type | Fungal groups | Structural features | Main nutritional contributions |
| --- | --- | --- | --- |
| **Arbuscular mycorrhiza (AM)** | Glomeromycota | Arbuscules and vesicles inside root cortical cells; extensive extraradical hyphae | Phosphorus (notably), also nitrogen and trace elements; the fungus relies on plant-supplied carbon, including fatty acids |
| **Ectomycorrhiza (ECM)** | Many Basidiomycota, some Ascomycota | Hyphal mantle around roots and a Hartig net between cells | Nitrogen and phosphorus; some ECM fungi can mobilize organic nitrogen |
| **Ericoid mycorrhiza** | Mainly Ascomycota | Coils within epidermal cells of ericaceous plants | Organic nitrogen and phosphorus from acidic, nutrient-poor soils |
| **Orchid mycorrhiza** | Various Basidiomycota | Hyphal coils (pelotons) inside orchid cells | Carbon delivery to orchid seedlings (which lack stored reserves) |

#### Lichens

A lichen is a symbiosis in which a fungal partner (the mycobiont, mostly Ascomycota) associates with a photosynthetic partner (a green alga or cyanobacterium, the photobiont). The photobiont supplies photosynthetic carbon (often as polyols or glucose), and the fungus provides structure, protection, water retention, and mineral uptake. Some lichens also contain cyanobacteria that fix nitrogen. Lichen symbiosis is now understood to involve additional microbial partners in many species.

#### Endophytes

Endophytic fungi live within plant tissues without causing obvious disease. Some enhance host stress tolerance or deter herbivores (for example, alkaloid-producing grass endophytes), although effects range from mutualistic to neutral to latent-pathogenic depending on context.

#### Insect-Fungus Farming

Leaf-cutter ants, fungus-growing termites, and ambrosia beetles cultivate fungi as food, supplying plant material or wood while the fungus converts it into digestible nutrients.

### Parasitic and Predatory Nutrition

| Strategy | Mechanism | Example |
| --- | --- | --- |
| Haustorial biotrophy | Haustoria invaginate host plasma membrane and absorb sugars and amino acids | Rusts, powdery mildews |
| Appressorium-mediated penetration | Turgor-driven mechanical and enzymatic breach of host cuticle | *Magnaporthe oryzae* |
| Necrotrophy | Toxins and wall-degrading enzymes kill host cells before feeding | *Botrytis cinerea* |
| Animal pathogenesis | Adherence, dimorphic switching, secreted proteases | *Candida albicans*, *Histoplasma capsulatum* |
| Entomopathogeny | Cuticle penetration and hemocoel colonization of insects | *Metarhizium*, *Beauveria*, *Ophiocordyceps* |
| Nematode trapping | Adhesive nets, knobs, and constricting rings | *Arthrobotrys oligospora* |
| Mycoparasitism | Parasitism of other fungi | *Trichoderma* spp. |

### Foraging Strategy and Competition

Fungi forage by adjusting their growth patterns in response to nutrient distribution. In patchy environments, mycelium often grows sparsely and explores widely, then densely proliferates in nutrient-rich patches. Foraging also involves chemical competition and antagonism:

- **Secondary metabolites** (antibiotics, mycotoxins) can inhibit competitors; examples include penicillin and patulin from *Penicillium*.
- **Rapid colonization** and efficient nutrient capture give early colonists priority effects.
- **Interference competition** between wood-decay species can produce visible **zone lines** in decaying wood.

#### Example: Simple Substrate-Limited Growth (Monod Model)

Under a single limiting nutrient, specific growth rate can be modeled as:

$$\mu = \mu_{max}\frac{S}{K_s + S}$$

where $S$ is the limiting substrate concentration, $\mu_{max}$ is the maximum specific growth rate, and $K_s$ is the half-saturation constant. This model is widely used for unicellular yeasts in chemostats and is only a rough approximation for filamentous growth.

```python
import numpy as np

# Illustrative Monod parameters for a yeast on glucose
mu_max = 0.40   # 1/h
Ks = 0.15       # g/L

S = np.array([0.05, 0.15, 0.5, 2.0, 10.0])  # g/L
mu = mu_max * S / (Ks + S)

for s, m in zip(S, mu):
    print(f"S = {s:5.2f} g/L -> mu = {m:.3f} 1/h")

# Doubling time at S = 2.0 g/L
mu_2 = mu_max * 2.0 / (Ks + 2.0)
print(f"Doubling time at S=2.0 g/L: {np.log(2) / mu_2:.2f} h")
```

**Output**

```plaintext
S =  0.05 g/L -> mu = 0.100 1/h
S =  0.15 g/L -> mu = 0.200 1/h
S =  0.50 g/L -> mu = 0.308 1/h
S =  2.00 g/L -> mu = 0.372 1/h
S = 10.00 g/L -> mu = 0.394 1/h
Doubling time at S=2.0 g/L: 1.86 h
```

The parameters are illustrative rather than measured values, and exact printed formatting may vary with the Python and NumPy versions.

### Ecological and Applied Significance

#### Ecological Roles

- **Decomposition**: fungi are principal decomposers of lignin-rich plant material in many terrestrial ecosystems, releasing CO₂ and mineral nutrients.
- **Nutrient cycling**: mycorrhizal networks mobilize phosphorus and nitrogen and influence plant community dynamics.
- **Carbon storage**: fungal biomass and necromass contribute to soil organic matter.
- **Food webs**: fungi are food for invertebrates and recycle nutrients locked in recalcitrant substrates.

#### Applications

| Application | Fungal nutritional capability used |
| --- | --- |
| Baking, brewing, biofuel ethanol | Yeast fermentation of sugars |
| Industrial enzymes (amylases, cellulases, proteases, lipases) | Secreted hydrolases from *Aspergillus* and *Trichoderma* |
| Organic acid production (citric acid) | *Aspergillus niger* overflow metabolism |
| Mycoremediation | Ligninolytic enzymes degrade persistent pollutants (e.g., some polycyclic aromatic hydrocarbons) |
| Mycoprotein and edible fungi | Conversion of low-value substrates to protein-rich biomass |
| Biological control | Mycoparasites and entomopathogens suppress pests |
| Pharmaceuticals | Secondary metabolites (penicillin, statins, cyclosporin) |

#### Negative Impacts

- Crop diseases (rusts, smuts, blasts) cause substantial yield losses.
- Postharvest spoilage and **mycotoxins** (e.g., aflatoxin from *Aspergillus flavus*) threaten food safety.
- Wood decay damages structures.
- Opportunistic and systemic infections pose clinical risks, especially in immunocompromised individuals.

### Laboratory Cultivation of Fungi

**Common Media**

| Medium | Composition and use |
| --- | --- |
| Potato dextrose agar (PDA) | Potato infusion and glucose; general-purpose growth of many molds |
| Sabouraud dextrose agar | High glucose, acidic pH; isolation of pathogenic fungi and yeasts |
| Malt extract agar | Malt-based nutrients; yeasts and molds |
| Czapek-Dox (minimal) medium | Defined: sucrose, nitrate, salts; useful for nutritional studies |
| Yeast extract–peptone–dextrose (YPD) | Rich medium for yeast |
| Synthetic complete / minimal media | Defined media for auxotrophy and metabolic studies |

**Practical Protocol: Testing Carbon Source Utilization**

1. Prepare a defined minimal medium lacking carbon.
2. Add a single carbon source (glucose, cellulose, xylan, starch, etc.) to separate plates or wells at a standard concentration.
3. Inoculate each with equal spore or mycelial inoculum.
4. Incubate under controlled temperature.
5. Record colony diameter, dry biomass, or optical density at regular intervals.
6. Compare growth across sources to estimate substrate preference.

**Practical Protocol: Plate Assay for Secreted Enzymes**

- **Cellulase**: grow on carboxymethylcellulose agar and flood with Congo red; clear halos indicate cellulose hydrolysis.
- **Amylase**: grow on starch agar and flood with iodine; clear zones indicate starch breakdown.
- **Protease**: grow on skim milk or gelatin agar; clearing indicates proteolysis.
- **Lipase**: grow on tributyrin agar; clear zones indicate lipase activity.
- **Laccase**: add ABTS or guaiacol; colored oxidation products indicate activity.

### Common Misconceptions

- **Fungi do not "eat" by ingestion.** They absorb dissolved nutrients after external digestion (in contrast with animals, which ingest then digest).
- **Fungi are not plants.** They cannot photosynthesize, they store glycogen rather than starch, and they depend on organic carbon.
- **Mushrooms are not the feeding body.** The mycelium does the feeding; fruiting bodies are reproductive structures supplied with resources from the mycelium.
- **Decomposers are not all alike.** White rot, brown rot, and soft rot fungi use quite different chemistry and affect the wood differently.
- **Mycorrhizal exchange is not a simple, symmetrical trade.** Reported benefits vary with species, environment, and nutrient status, and the extent of "reciprocal rewards" remains an active research topic.

**Conclusion**

Fungal nutrition rests on one organizing principle: secrete enzymes, digest externally, and absorb the products. This approach, combined with the exploratory power of hyphae, supports diverse lifestyles including decomposition, parasitism, mutualism, and predation. Secreted hydrolases and oxidative enzymes break down complex polymers such as lignocellulose, proton-coupled transporters import the products, regulatory networks such as carbon catabolite repression and nitrogen metabolite repression prioritize resources, and translocation moves nutrients across the mycelium. These capacities make fungi central to ecosystem nutrient cycling and valuable to biotechnology, while also underlying their roles in disease and spoilage.

**Related Topics**

- Fungal Structure and Hyphae
- Fungal Reproduction and Life Cycles
- Mycorrhizal Symbioses (arbuscular and ectomycorrhizal)
- Lichens and Fungal-Algal Associations
- Fungal Pathogenesis of Plants and Animals
- Lignocellulose Degradation and Carbohydrate-Active Enzymes (CAZymes)
- Fungal Secondary Metabolism and Mycotoxins
- Fungal Carbon and Nitrogen Regulation
- Industrial and Applied Mycology
## Major Bacterial Phyla


### Overview

A **phylum** (plural *phyla*; also called a division) is a high-level rank in bacterial classification, above class, order, family, genus, and species. Bacterial phyla group lineages that share a very deep common ancestry and usually share broad features of cell envelope structure, metabolism, and genome organization.

Bacterial classification rests on **16S rRNA gene phylogeny** (the small-subunit ribosomal RNA gene, used as a universal marker) and, increasingly, on **whole-genome phylogenies** built from concatenated conserved proteins. Because a great deal of bacterial diversity has never been cultured, many phyla are known mainly from metagenome-assembled genomes (MAGs).

**Key Points**

- Bacterial phylum names changed substantially after 2021, when the International Code of Nomenclature of Prokaryotes (ICNP) began validly publishing phylum names with the suffix *-ota* (for example Firmicutes became **Bacillota**). Older and newer names are both common in the literature.
- Two naming and classification systems are in wide use: the **LPSN/ICNP** system (nomenclature of validly published names) and the **GTDB** (Genome Taxonomy Database, which is genome-based and normalizes ranks by relative evolutionary divergence). They disagree in places, so always state which one is used.
- A handful of phyla (Pseudomonadota, Bacillota, Actinomycetota, Bacteroidota) account for most cultured bacteria and most human-associated and clinically relevant species.
- Cell envelope architecture (monoderm versus diderm) is a useful first-pass guide to phylum, but the Gram stain result does not map perfectly onto phylogeny.
- Deep relationships among phyla are contested, and groupings above the phylum level (such as Terrabacteria or Gracilicutes) vary between analyses. [Inference: current deep-branching topologies are provisional.]

---

### How Phyla Are Defined

| Approach | Basis | Notes |
| --- | --- | --- |
| **16S rRNA phylogeny** | Sequence divergence of the ~1,500 bp gene | Historic standard; Yarza et al. (2014) proposed approximate median identity thresholds, roughly 75% for phylum, 78.5% for class, 82% for order, 86.5% for family, 94.5% for genus, and 98.7% for species. These are guidelines, not absolute rules. |
| **Concatenated marker proteins** | ~120 single-copy bacterial genes (GTDB uses 120) | Higher resolution than 16S for deep nodes |
| **Relative evolutionary divergence (RED)** | Normalizes rank by branch-length distance from the root | Used by GTDB to make ranks comparable across lineages |
| **Phenotypic and chemotaxonomic traits** | Gram stain, cell wall chemistry, lipid and quinone profiles, GC content | Historically central; now supporting evidence |
| **Environmental genomics (MAGs, single-cell genomes)** | Genomes recovered without culture | Revealed many candidate phyla; the Candidate Phyla Radiation (CPR, now often grouped as Patescibacteria) is the main example |

#### Name Equivalences

| Traditional name | Current ICNP/LPSN name | Notes |
| --- | --- | --- |
| Proteobacteria | **Pseudomonadota** | GTDB uses Proteobacteria (and treats Betaproteobacteria within Gammaproteobacteria) |
| Firmicutes | **Bacillota** |  |
| Actinobacteria | **Actinomycetota** |  |
| Bacteroidetes | **Bacteroidota** |  |
| Cyanobacteria | **Cyanobacteriota** |  |
| Spirochaetes | **Spirochaetota** |  |
| Chlamydiae | **Chlamydiota** |  |
| Planctomycetes | **Planctomycetota** |  |
| Verrucomicrobia | **Verrucomicrobiota** |  |
| Chloroflexi | **Chloroflexota** |  |
| Acidobacteria | **Acidobacteriota** |  |
| Fusobacteria | **Fusobacteriota** |  |
| Deinococcus–Thermus | **Deinococcota** |  |
| Tenericutes | **Mycoplasmatota** (or within Bacillota in some schemes) | Class Mollicutes; wall-less |
| Thermotogae | **Thermotogota** |  |
| Aquificae | **Aquificota** |  |
| Chlorobi | **Chlorobiota** |  |
| Epsilonproteobacteria | **Campylobacterota** | Elevated to phylum |
| Deltaproteobacteria (polyphyletic) | Split into **Desulfobacterota**, **Myxococcota**, **Bdellovibrionota**, and others |  |

---

### Cell Envelope Architecture as an Organizing Principle

A **monoderm** cell has one membrane (the cytoplasmic membrane) surrounded by a thick peptidoglycan wall. A **diderm** cell has an inner membrane, a thin peptidoglycan layer in the periplasm, and an **outer membrane** whose outer leaflet commonly carries lipopolysaccharide (LPS).

| Envelope type | Typical Gram result | Typical phyla |
| --- | --- | --- |
| Monoderm with thick peptidoglycan | Gram-positive | Bacillota, Actinomycetota |
| Diderm with LPS outer membrane | Gram-negative | Pseudomonadota, Bacteroidota, Spirochaetota, Chlamydiota, Fusobacteriota, Campylobacterota, Planctomycetota (modified), Verrucomicrobiota |
| Wall-less | Gram-negative staining or unstained | Mycoplasmatota (*Mycoplasma*) |
| Atypical diderm | Often Gram-positive staining | Deinococcota (thick peptidoglycan plus outer membrane); some Cyanobacteriota and Chloroflexota vary |

(*Exceptions are numerous: Gram reaction depends on wall thickness and cross-linking, not directly on phylogeny, and some diderm lineages stain Gram-positive and vice versa.*)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" role="img">
<title>Major Bacterial Phyla by Envelope Type (svg_diagram)</title>
<rect x="0" y="0" width="780" height="360" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Major Bacterial Phyla by Envelope Type (svg_diagram)</text>
<rect x="20" y="50" width="230" height="250" rx="10" fill="#fef5e7" stroke="#c05621" stroke-width="2" />
<text x="135" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#7b341e">Monoderm</text>
<text x="135" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#7b341e">one membrane + thick peptidoglycan</text>
<g font-family="sans-serif" font-size="12" fill="#222" text-anchor="middle">
<rect x="45" y="112" width="180" height="32" rx="6" fill="#ffffff" stroke="#c05621" />
<text x="135" y="133">Bacillota (low GC)</text>
<rect x="45" y="154" width="180" height="32" rx="6" fill="#ffffff" stroke="#c05621" />
<text x="135" y="175">Actinomycetota (high GC)</text>
<rect x="45" y="196" width="180" height="32" rx="6" fill="#ffffff" stroke="#c05621" />
<text x="135" y="217">Mycoplasmatota (no wall)</text>
</g>
<text x="135" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Mostly Gram-positive</text>
<text x="135" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Endospores: Bacillota (Bacilli, Clostridia)</text>
<rect x="270" y="50" width="490" height="250" rx="10" fill="#ebf4ff" stroke="#2b6cb0" stroke-width="2" />
<text x="515" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#2a4365">Diderm</text>
<text x="515" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#2a4365">inner membrane + thin peptidoglycan + outer membrane</text>
<g font-family="sans-serif" font-size="12" fill="#222" text-anchor="middle">
<rect x="290" y="112" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="360" y="133">Pseudomonadota</text>
<rect x="445" y="112" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="515" y="133">Bacteroidota</text>
<rect x="600" y="112" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="670" y="133">Cyanobacteriota</text>
<rect x="290" y="154" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="360" y="175">Spirochaetota</text>
<rect x="445" y="154" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="515" y="175">Chlamydiota</text>
<rect x="600" y="154" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="670" y="175">Fusobacteriota</text>
<rect x="290" y="196" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="360" y="217">Campylobacterota</text>
<rect x="445" y="196" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="515" y="217">Planctomycetota</text>
<rect x="600" y="196" width="140" height="32" rx="6" fill="#ffffff" stroke="#2b6cb0" />
<text x="670" y="217">Verrucomicrobiota</text>
</g>
<text x="515" y="256" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Mostly Gram-negative; LPS in the outer leaflet of most</text>
<text x="515" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Planctomycetota and Chlamydiota have unusual wall chemistry</text>
<text x="20" y="330" font-family="sans-serif" font-size="11" fill="#444">Schematic grouping only. Deinococcota (thick wall plus outer membrane) and Chloroflexota (variable) are atypical and omitted.</text>
</svg>

---

### Overview Map of Major Phyla

```mermaid
flowchart TD
    A["Domain Bacteria"] --> B["Mainly monoderm lineages (Terrabacteria in some analyses)"]
    A --> C["Mainly diderm lineages (Gracilicutes in some analyses)"]
    A --> D["Deep-branching thermophiles"]
    A --> E["PVC superphylum"]
    A --> F["Candidate phyla radiation (Patescibacteria)"]
    B --> B1["Bacillota"]
    B --> B2["Actinomycetota"]
    B --> B3["Cyanobacteriota"]
    B --> B4["Chloroflexota"]
    B --> B5["Deinococcota"]
    C --> C1["Pseudomonadota"]
    C --> C2["Bacteroidota"]
    C --> C3["Spirochaetota"]
    C --> C4["Campylobacterota"]
    C --> C5["Fusobacteriota"]
    D --> D1["Aquificota"]
    D --> D2["Thermotogota"]
    E --> E1["Planctomycetota"]
    E --> E2["Verrucomicrobiota"]
    E --> E3["Chlamydiota"]
```

The groupings above summarize how several published phylogenies cluster phyla. The exact membership of these higher groupings differs between studies and is not settled.

---

### Detailed Phylum Profiles

#### Pseudomonadota (formerly Proteobacteria)

The most diverse and best-studied phylum, defined by 16S rRNA and conserved by Gram-negative envelopes with LPS. Subgroups (classes) have historically been named with Greek letters.

| Class (traditional) | Representative genera | Notable features |
| --- | --- | --- |
| **Alphaproteobacteria** | *Rhizobium*, *Bradyrhizobium*, *Rickettsia*, *Caulobacter*, *Agrobacterium*, *Rhodobacter*, *Wolbachia* | Symbiotic nitrogen fixation, intracellular parasitism, stalked and budding forms; mitochondria arose from an alphaproteobacterial ancestor |
| **Betaproteobacteria** | *Neisseria*, *Bordetella*, *Burkholderia*, *Nitrosomonas*, *Thiobacillus* | Often nutritionally versatile; ammonia oxidizers; in GTDB placed inside Gammaproteobacteria |
| **Gammaproteobacteria** | *Escherichia*, *Salmonella*, *Vibrio*, *Pseudomonas*, *Haemophilus*, *Legionella*, *Yersinia* | Many clinically important Enterobacterales and pathogens; also sulfur oxidizers and methanotrophs |
| **Deltaproteobacteria (historical)** | *Desulfovibrio*, *Myxococcus*, *Bdellovibrio* | Polyphyletic; sulfate reducers, gliding predators with fruiting bodies, predatory bacteria. Now split into separate phyla. |
| **Epsilonproteobacteria (historical)** | *Helicobacter*, *Campylobacter* | Now Campylobacterota |
| Others | Zetaproteobacteria (iron oxidizers), Acidithiobacillia |  |

- Metabolisms span photoheterotrophy (purple non-sulfur bacteria), photoautotrophy (purple sulfur bacteria; anoxygenic photosynthesis), chemolithotrophy, and fermentation.
- Pseudomonadota carry many classically defined "enteric" and "non-enteric" pathogens, and the group includes the largest number of cultured species of any phylum.

#### Bacillota (formerly Firmicutes)

- **Gram-positive** (generally), thick peptidoglycan, usually **low GC content** (roughly under 50% in many members; Clostridia vary).
- Major classes: **Bacilli** (*Bacillus*, *Staphylococcus*, *Streptococcus*, *Listeria*, *Lactobacillus* and relatives, *Enterococcus*) and **Clostridia** (*Clostridium*, *Clostridioides*, *Ruminococcus*, *Faecalibacterium*, *Eubacterium*).
- **Endospore formation** occurs in *Bacillus*, *Clostridium*, and many relatives; endospores are metabolically dormant structures resistant to heat, desiccation, and radiation.
- Lactic acid bacteria ferment sugars to lactic acid and are central to dairy and fermented foods.
- Human gut: Bacillota and Bacteroidota commonly dominate; many Clostridia produce butyrate, a short-chain fatty acid fueling colonocytes.
- Medically important: *Staphylococcus aureus*, *Streptococcus pyogenes*, *S. pneumoniae*, *Clostridioides difficile*, *Clostridium botulinum*, *C. tetani*, *Bacillus anthracis*.

#### Actinomycetota (formerly Actinobacteria)

- **Gram-positive**, typically **high GC content** (often above 55%, up to about 75%).
- Morphology ranges from cocci and rods to branching filaments (hyphae). **Streptomyces** form mycelium and spores, and produce a large fraction of clinically used antibiotics (streptomycin, tetracyclines, erythromycin).
- *Mycobacterium* has a waxy, mycolic-acid-rich outer layer, which makes cells **acid-fast** and gives intrinsic resistance to many drugs; *M. tuberculosis* and *M. leprae* are major pathogens.
- Others: *Corynebacterium diphtheriae*, *Bifidobacterium* (beneficial infant gut commensals), *Propionibacterium* (now *Cutibacterium*), *Actinomyces*, *Frankia* (nitrogen-fixing symbiont of actinorhizal plants).

#### Bacteroidota (formerly Bacteroidetes)

- Gram-negative, anaerobic or aerobic rods, with strong capacity to degrade complex polysaccharides.
- Gut *Bacteroides* and related genera use **polysaccharide utilization loci (PULs)**, such as the starch utilization system (Sus), to degrade dietary fiber and host glycans.
- Includes **Flavobacteria** and gliding bacteria (*Flavobacterium*, *Cytophaga*) that degrade cellulose, chitin, and algal polysaccharides in soil and marine environments.
- Clinical: *Bacteroides fragilis* (anaerobic abscesses), *Porphyromonas gingivalis* (periodontitis).

#### Cyanobacteriota (Cyanobacteria)

- Gram-negative-type envelope; the only bacteria that perform **oxygenic photosynthesis**, using chlorophyll *a* and phycobiliproteins (phycocyanin, phycoerythrin).
- Evolution of oxygenic photosynthesis led to the **Great Oxidation Event** (about 2.4 billion years ago), and an ancestral cyanobacterium gave rise to the plastid by endosymbiosis.
- Forms: unicellular (*Synechocystis*, *Prochlorococcus*, *Synechococcus*), filamentous with heterocysts for N₂ fixation (*Nostoc*, *Anabaena*), and colonial or multicellular. *Prochlorococcus* is among the smallest and most abundant photosynthetic organisms in the oceans.
- Carbon fixation via the Calvin–Benson cycle and carboxysomes; bloom-forming species can produce toxins (microcystins, cylindrospermopsin, anatoxins).

#### Spirochaetota (Spirochetes)

- Helical, highly motile, Gram-negative-like cells. **Periplasmic flagella (endoflagella)** run between the outer membrane and the cell cylinder, producing corkscrew or flexing motion that helps move through viscous media and tissue.
- Pathogens: *Treponema pallidum* (syphilis), *Borrelia burgdorferi* (Lyme disease; tick-borne), *Leptospira* (leptospirosis).
- Free-living and symbiotic members occur in termite hindguts and marine sediments.

#### Chlamydiota (Chlamydiae)

- **Obligate intracellular** bacteria with a distinctive **developmental cycle**: infectious, metabolically inactive **elementary bodies (EBs)** enter host cells, differentiate into replicative **reticulate bodies (RBs)** inside a membrane-bound inclusion, then re-condense into EBs for release.
- Traditional peptidoglycan is hard to detect except at the division septum, so these cells have unusual wall features.
- Pathogens: *Chlamydia trachomatis* (genital infection; trachoma), *Chlamydia pneumoniae*, *Chlamydia psittaci*.
- Many environmental chlamydiae infect amoebae.

#### Planctomycetota and Verrucomicrobiota (PVC superphylum members)

- **Planctomycetota**: Unusual cell plan with internal membrane-bounded compartments (the nature of these compartments is debated, and whether they represent true organelles is not settled). Many reproduce by budding. **Anammox** bacteria (for example *Candidatus* Brocadia, *Kuenenia*) oxidize ammonium anaerobically with nitrite in a specialized compartment (the anammoxosome), forming N₂ and playing a major role in the marine nitrogen cycle.
- **Verrucomicrobiota**: Includes *Akkermansia muciniphila*, a mucin-degrading gut commensal, and acidophilic methanotrophs (*Methylacidiphilum*) from geothermal habitats.

#### Chloroflexota (Green non-sulfur bacteria)

- Diverse, with a mix of envelope types, filamentous forms and photosynthetic members. *Chloroflexus* performs **anoxygenic photosynthesis** with chlorosomes.
- Other lineages include *Dehalococcoides* (reductive dehalogenation of chlorinated solvents) and many uncultured lineages abundant in sediments and soils.

#### Deinococcota (*Deinococcus–Thermus*)

- *Deinococcus radiodurans* is extremely resistant to ionizing radiation, desiccation, and oxidative damage, owing to efficient DNA repair, multiple genome copies, and a strong antioxidant system (including manganese complexes). It stains Gram-positive but has an outer membrane.
- *Thermus aquaticus* is the source of Taq polymerase for PCR.

#### Acidobacteriota

- Abundant in soils; often slow-growing and oligotrophic. Many are difficult to culture, and genomic data have revealed broad polysaccharide-degrading capacity. [Inference: many functional roles remain unconfirmed.]

#### Campylobacterota (formerly Epsilonproteobacteria)

- Curved or spiral microaerophiles: *Campylobacter jejuni* (leading cause of bacterial gastroenteritis), *Helicobacter pylori* (gastric ulcers; urease buffers stomach acid).
- Also abundant chemolithoautotrophs in deep-sea hydrothermal vents.

#### Fusobacteriota

- Anaerobic Gram-negative rods; *Fusobacterium nucleatum* is a common oral organism and has been associated with periodontal disease and colorectal cancer tissue (association is documented; causal mechanisms are under investigation).

#### Mycoplasmatota (Mollicutes; formerly Tenericutes)

- **No cell wall**, so cells are pleomorphic, resistant to β-lactam antibiotics, and stain poorly with Gram stain; membranes often contain **sterols** acquired from the host.
- Among the smallest known self-replicating cells, with genomes of about 0.58–1.4 Mb. *Mycoplasma pneumoniae* causes atypical pneumonia; *Mycoplasma genitalium* has been used in minimal-genome research.

#### Aquificota and Thermotogota (deep-branching thermophiles)

- **Aquificota** (*Aquifex*, *Hydrogenobacter*): hyperthermophilic, chemolithoautotrophic hydrogen oxidizers, growing near 85–95 °C.
- **Thermotogota** (*Thermotoga*): rods with an outer sheath-like "toga", growing up to about 80 °C; fermentative.
- Their deep position on 16S trees led to hypotheses of a thermophilic last common ancestor, which remains debated. [Speculation: whether the root of Bacteria was thermophilic.]

#### Chlorobiota (Green sulfur bacteria)

- Obligate anaerobic anoxygenic phototrophs using bacteriochlorophyll and chlorosomes; oxidize sulfide and sulfur compounds and fix CO₂ through the reverse (reductive) TCA cycle.

#### Other Lineages Worth Knowing

| Phylum | Examples / features |
| --- | --- |
| **Myxococcota** | *Myxococcus xanthus*: social gliding cells, fruiting bodies, predation |
| **Bdellovibrionota** | *Bdellovibrio bacteriovorus*: predator that invades the periplasm of Gram-negative prey |
| **Desulfobacterota** | Sulfate- and sulfur-reducing bacteria (*Desulfovibrio*, *Desulfobacter*) |
| **Nitrospirota** | Nitrite oxidizers (*Nitrospira*), including complete ammonia oxidizers (comammox) |
| **Synergistota, Elusimicrobiota, Armatimonadota, Gemmatimonadota, Caldisericota** | Environment- and host-associated lineages with growing genomic characterization |
| **Patescibacteria (CPR)** | Very small cells and reduced genomes lacking many biosynthetic pathways; often episymbionts or dependent on partners. A lineage of candidate phyla known mostly from MAGs. |

---

### Comparative Summary Table

| Phylum | Envelope | GC content (typical) | Hallmark trait | Representative organism |
| --- | --- | --- | --- | --- |
| Pseudomonadota | Diderm, LPS | Varies widely | Metabolic diversity; many pathogens | *Escherichia coli* |
| Bacillota | Monoderm | Mostly low | Endospores; lactic acid fermentation | *Bacillus subtilis* |
| Actinomycetota | Monoderm (mycolic acid in some) | High | Filaments, antibiotics, acid-fastness | *Streptomyces coelicolor* |
| Bacteroidota | Diderm | Moderate | Polysaccharide degradation | *Bacteroides thetaiotaomicron* |
| Cyanobacteriota | Diderm-type | Varies | Oxygenic photosynthesis | *Synechocystis* |
| Spirochaetota | Diderm | Varies | Periplasmic flagella | *Borrelia burgdorferi* |
| Chlamydiota | Diderm, atypical wall | Low | Obligate intracellular; EB/RB cycle | *Chlamydia trachomatis* |
| Planctomycetota | Atypical, compartmentalized | Varies | Budding; anammox | *Candidatus* Kuenenia |
| Verrucomicrobiota | Diderm-type | Varies | Mucin degradation; methanotrophy | *Akkermansia muciniphila* |
| Chloroflexota | Varies | Varies | Filamentous anoxygenic phototrophy | *Chloroflexus aurantiacus* |
| Deinococcota | Thick wall + outer membrane | High | Extreme radiation resistance | *Deinococcus radiodurans* |
| Mycoplasmatota | No wall | Low | Smallest free-living genomes | *Mycoplasma pneumoniae* |

---

### Ecological and Medical Significance

- **Gut microbiome**: In healthy adults, Bacillota and Bacteroidota usually dominate, with smaller proportions of Pseudomonadota, Actinomycetota (notably *Bifidobacterium*), and Verrucomicrobiota (*Akkermansia*). The ratio of Bacillota to Bacteroidota has been widely reported but is a crude metric, and its association with health outcomes is inconsistent across studies and methods.
- **Soil**: Often dominated by Pseudomonadota, Acidobacteriota, Actinomycetota, Bacillota, Verrucomicrobiota, and Chloroflexota.
- **Oceans**: Cyanobacteriota (*Prochlorococcus*, *Synechococcus*), Pseudomonadota (SAR11 clade, an alphaproteobacterial group), and Bacteroidota are abundant.
- **Biogeochemical cycles**: Nitrogen fixation (Pseudomonadota, Cyanobacteriota), nitrification (Pseudomonadota, Nitrospirota), anammox (Planctomycetota), sulfate reduction (Desulfobacterota), and oxygenic photosynthesis (Cyanobacteriota).
- **Medicine and biotechnology**: Antibiotic discovery (Actinomycetota), fermented foods and probiotics (Bacillota, Actinomycetota), bioremediation (Chloroflexota, Pseudomonadota), and heat-stable enzymes (Deinococcota, Aquificota).

---

### Identification and Classification Workflow

```mermaid
flowchart TD
    A["Isolate or sample"] --> B["Gram stain and morphology"]
    B --> C{"Gram result?"}
    C -->|"Positive"| D["Catalase, spores, GC content, acid-fast stain"]
    C -->|"Negative"| E["Oxidase, motility, oxygen requirement"]
    C -->|"No wall or atypical"| F["Check sterol requirement, cell wall absence"]
    D --> G["16S rRNA gene or genome sequencing"]
    E --> G
    F --> G
    G --> H["Phylogenetic placement: SILVA, RDP, GTDB-Tk"]
    H --> I["Assign phylum and lower ranks"]
```

---

**Example**

The script below converts a toy 16S rRNA amplicon table (read counts per phylum, using older names) to current ICNP names, then computes relative abundances, the Shannon diversity index, Pielou's evenness, and a Bacillota-to-Bacteroidota ratio. The abundance data are invented for illustration.

Relative abundance $p_i$ for phylum $i$ with $n_i$ reads out of $N$ total:

$$p_i = \frac{n_i}{N}$$

Shannon diversity and Pielou's evenness for $S$ phyla:

$$H' = -\sum_{i=1}^{S} p_i \ln p_i, \qquad J = \frac{H'}{\ln S}$$

```python
import math

# Toy gut-like community (illustrative reads per phylum, traditional names)
reads = {
    "Firmicutes": 4200,
    "Bacteroidetes": 3900,
    "Proteobacteria": 900,
    "Actinobacteria": 600,
    "Verrucomicrobia": 250,
    "Fusobacteria": 150,
}

# Traditional name -> current ICNP/LPSN name
rename = {
    "Firmicutes": "Bacillota",
    "Bacteroidetes": "Bacteroidota",
    "Proteobacteria": "Pseudomonadota",
    "Actinobacteria": "Actinomycetota",
    "Verrucomicrobia": "Verrucomicrobiota",
    "Fusobacteria": "Fusobacteriota",
}

current = {rename[k]: v for k, v in reads.items()}
total = sum(current.values())

print(f"{'Phylum (current name)':<26}{'Reads':>6}{'Rel. abund (%)':>16}")
for name, n in sorted(current.items(), key=lambda kv: kv[1], reverse=True):
    pct = 100 * n / total
    print(f"{name:<26}{n:>6}{pct:>16.2f}")

p = [n / total for n in current.values()]
H = -sum(x * math.log(x) for x in p)
J = H / math.log(len(p))
ratio = current["Bacillota"] / current["Bacteroidota"]

print(f"Shannon H' = {H:.3f}")
print(f"Pielou J   = {J:.3f}")
print(f"Bacillota/Bacteroidota ratio = {ratio:.2f}")
```

**Output**



```
Phylum (current name)      Reads  Rel. abund (%)
Bacillota                   4200           42.00
Bacteroidota                3900           39.00
Pseudomonadota               900            9.00
Actinomycetota               600            6.00
Verrucomicrobiota            250            2.50
Fusobacteriota               150            1.50
Shannon H' = 1.272
Pielou J   = 0.710
Bacillota/Bacteroidota ratio = 1.08
```

**Interpretation**: Two phyla account for 81% of reads, so the community is moderately uneven (evenness of about 0.71 out of a maximum of 1). Real 16S studies typically work at genus or ASV level, apply copy-number correction and rarefaction or compositional methods, and treat ratios such as Bacillota/Bacteroidota cautiously. Real values vary by individual, sampling site, primer choice, and database version.

---

### Common Pitfalls

- **Mixing naming systems**: "Firmicutes" and "Bacillota", or "Proteobacteria" and "Pseudomonadota", refer to the same groups but may differ in membership between LPSN and GTDB. Always record which database and version produced the assignment.
- **Equating Gram stain with phylum**: Gram reaction reflects wall structure; Deinococcota, some Chloroflexota, and wall-less Mycoplasmatota break the simple pattern.
- **Treating Greek-letter proteobacterial classes as phylogenetically rigid**: Deltaproteobacteria was polyphyletic, and Epsilonproteobacteria were elevated to a phylum.
- **Assuming a phylum has uniform physiology**: Phyla such as Pseudomonadota or Chloroflexota contain wide metabolic diversity, so phylum does not predict lifestyle on its own.
- **Overreading phylum-level ratios in microbiome data**: Phylum-level shifts hide opposing changes at lower ranks and are sensitive to methodology.
- **Assuming cultured diversity represents total diversity**: Most phyla are known primarily from MAGs, and uncultured lineages dominate many environments.

---

**Conclusion**

The domain Bacteria is organized into dozens of validly named phyla (and well over a hundred in genome-based taxonomies), with a few, namely Pseudomonadota, Bacillota, Actinomycetota, and Bacteroidota, covering most cultured and clinically relevant species. Phyla differ in envelope architecture, metabolism, ecology, and genome features, from the photosynthetic Cyanobacteriota to the obligately intracellular Chlamydiota and the wall-less Mycoplasmatota. Phylum-level classification rests on rRNA and genome phylogenies and continues to change with new genomic data, so names and boundaries depend on the taxonomic system and database version used.

**Related Topics**

- 16S rRNA phylogeny and the SILVA, RDP, and Greengenes databases
- Genome Taxonomy Database (GTDB) and relative evolutionary divergence
- ICNP rules for naming prokaryotic phyla
- Gram-positive and Gram-negative cell envelope structure
- Endospore formation in Bacillota
- Actinomycete natural products and antibiotic discovery
- Cyanobacteria, oxygenic photosynthesis, and the Great Oxidation Event
- Candidate Phyla Radiation and metagenome-assembled genomes
- Human gut microbiome composition
- Anammox, nitrification, and the nitrogen cycle
- Obligate intracellular bacteria (Rickettsia, Chlamydia)
- Bacterial genome size and GC content
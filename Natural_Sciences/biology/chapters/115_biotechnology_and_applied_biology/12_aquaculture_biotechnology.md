## Aquaculture Biotechnology


### Overview

Aquaculture biotechnology applies biological and genetic tools to the farming of aquatic organisms — finfish, crustaceans, mollusks, and algae — to improve growth performance, disease resistance, reproductive control, feed efficiency, and environmental sustainability. It integrates genetics, reproductive physiology, microbiology, immunology, and water chemistry.

### Selective Breeding and Genetic Improvement

**Key Points**

- Traditional selective breeding programs select broodstock with superior performance traits (growth rate, feed conversion ratio, disease resistance, flesh quality) across successive generations
- Genomic selection uses genome-wide marker data (typically single nucleotide polymorphisms, SNPs) to estimate breeding values, allowing selection decisions before traits are fully expressed and improving selection accuracy over pedigree-based methods alone
- Family-based selection, common in aquaculture due to high fecundity, tracks performance across full- and half-sibling family groups, using DNA-based pedigree assignment (via microsatellite or SNP markers) since juveniles of different families are often reared together in shared tanks
- Heritability estimates for key traits (e.g., growth rate in salmonids) guide breeding program design and expected genetic gain per generation

$$\Delta G = i \cdot r \cdot \sigma_A$$

where $\Delta G$ is the genetic gain per generation, $i$ is the selection intensity, $r$ is the accuracy of selection, and $\sigma_A$ is the additive genetic standard deviation of the trait.

```mermaid
flowchart TD
    A[Broodstock population] --> B[Phenotypic and/or genomic evaluation]
    B --> C[Estimate breeding values]
    C --> D[Select top-performing individuals]
    D --> E[Controlled crosses]
    E --> F[Progeny reared and evaluated]
    F --> A
```

### Genetic Modification and Chromosome Set Manipulation

**Key Points**

- Triploidy induction produces sterile organisms carrying three chromosome sets instead of the normal diploid two, typically achieved by applying pressure, temperature, or chemical shock (e.g., cytochalasin B) shortly after fertilization to block extrusion of the second polar body
- Triploid animals divert energy from gonadal development to somatic growth and reduce risk of genetic introgression into wild populations if escapees occur, making the approach relevant to both production efficiency and environmental containment
- Monosex populations are produced in species where one sex grows faster or is otherwise commercially preferable (e.g., all-female populations in some fish species), achieved through hormonal sex reversal of broodstock combined with controlled breeding, since directly treating food-destined animals with hormones is generally avoided or regulated
- Transgenic approaches have introduced genes such as growth hormone constructs under the control of alternative promoters to accelerate growth rate; such genetically modified fish are subject to specific regulatory review distinct from conventionally bred or selectively bred stock [Unverified: commercial availability and regulatory status of specific transgenic aquaculture products vary by country and change over time]

### Reproductive Biotechnology

**Key Points**

- Hormone-induced spawning uses gonadotropin-releasing hormone (GnRH) analogs or pituitary extracts to synchronize and trigger reproductive maturation and spawning in captive broodstock, particularly important for species that do not readily reproduce under farm conditions
- Cryopreservation of milt (fish sperm) allows long-term genetic material storage, facilitating genetic exchange between geographically separated facilities without live animal transport and supporting genetic diversity conservation programs
- Photoperiod and temperature manipulation control the timing of sexual maturation, used to desynchronize natural seasonal spawning cycles and enable more continuous production scheduling

### Disease Management and Health Biotechnology

**Key Points**

- Vaccines, primarily injectable or immersion-based, are developed against major bacterial and viral pathogens affecting farmed species; DNA vaccines encoding pathogen antigens have been developed and deployed for specific viral diseases in finfish aquaculture
- Probiotics (beneficial live microorganisms added to feed or water) compete with pathogenic bacteria for attachment sites and nutrients, and may stimulate host immune response, offering an alternative or complement to antibiotic use
- PCR-based and, increasingly, portable isothermal amplification diagnostics enable rapid pathogen detection directly at farm sites, supporting faster outbreak response compared to traditional culture-based diagnostic methods
- Selective breeding for disease resistance uses challenge testing (controlled pathogen exposure of related family groups) combined with genomic markers to identify resistance-associated genetic variants, which can then inform marker-assisted selection

```mermaid
flowchart LR
    A[Pathogen challenge on family groups] --> B[Record survival/resistance phenotype]
    B --> C[Genotype survivors and non-survivors]
    C --> D[Identify resistance-associated markers]
    D --> E[Marker-assisted selection in breeding program]
```

### Feed Biotechnology

**Key Points**

- Enzyme supplementation (e.g., phytase to release phosphorus bound in plant-based feed ingredients, proteases to improve protein digestibility) improves nutrient utilization and reduces nutrient waste discharge into surrounding water
- Alternative protein sources developed to reduce reliance on wild-caught fishmeal include single-cell protein from cultured yeast or bacteria, insect meal, and microalgae-derived protein and lipid concentrates
- Microalgae and genetically engineered yeast strains are used to produce omega-3 long-chain polyunsaturated fatty acids (EPA and DHA) as a fishmeal/fish oil substitute, since these fatty acids are otherwise concentrated through the marine food web rather than synthesized de novo by most finfish
- Gut microbiome modulation through prebiotics and probiotics is an active area of feed formulation research aimed at improving digestive efficiency and disease resistance [Inference: specific mechanistic outcomes are strain- and species-dependent and generalize only partially across aquaculture species]

### Environmental and Sustainability Biotechnology

**Key Points**

- Biofilters in recirculating aquaculture systems (RAS) rely on nitrifying bacteria (e.g., *Nitrosomonas* and *Nitrobacter* genera) to convert toxic ammonia excreted by farmed animals into nitrite and then into less toxic nitrate through sequential oxidation reactions

$$\text{NH}_4^+ \xrightarrow{\text{Nitrosomonas}} \text{NO}_2^- \xrightarrow{\text{Nitrobacter}} \text{NO}_3^-$$

- Integrated multi-trophic aquaculture (IMTA) co-cultures species at different trophic levels (e.g., finfish, filter-feeding shellfish, and seaweed) so that waste products of one species serve as a nutrient input for another, reducing net environmental nutrient loading
- Environmental DNA (eDNA) monitoring detects trace genetic material shed into surrounding water to assess pathogen presence, biodiversity, or escapee detection without requiring direct animal sampling

```mermaid
flowchart TD
    A[Finfish cage: uneaten feed and waste] --> B[Dissolved nutrients and particulates]
    B --> C[Filter-feeding shellfish: consume particulates]
    B --> D[Seaweed/algae: absorb dissolved nutrients]
    C --> E[Harvested shellfish product]
    D --> F[Harvested seaweed product]
```

### Biosecurity and Containment

**Key Points**

- Biosecurity protocols aim to prevent introduction and spread of pathogens between facilities and into wild populations, encompassing quarantine procedures, equipment disinfection, and controlled water intake/discharge management
- Genetic containment strategies (triploidy induction, physical containment barriers, land-based closed-containment systems) reduce risk of genetic interaction between farmed and wild conspecific populations
- Traceability systems increasingly use genetic marker-based verification alongside conventional record-keeping to confirm product origin and support regulatory compliance and supply chain transparency

### Aquaculture Species Comparison

| Species Group | Key Biotech Application | Example |
| --- | --- | --- |
| Salmonids (salmon, trout) | Genomic selection, triploidy, vaccines | Disease-resistant salmon breeding lines |
| Shrimp | Family-based selection, PCR pathogen screening | Specific pathogen-free (SPF) shrimp broodstock |
| Bivalve mollusks (oysters) | Triploidy for year-round market quality, selective breeding | Triploid oysters avoiding summer spawning-related quality decline |
| Tilapia | Monosex (all-male) population production | Hormonally sex-reversed male fingerlings |
| Microalgae | Strain engineering for lipid/pigment yield | Omega-3 fatty acid production strains |

### Limitations and Challenges

**Key Points**

- Genetic diversity management is critical in breeding programs to avoid inbreeding depression, requiring careful pedigree tracking and controlled mating designs, particularly challenging given the high fecundity and large family sizes typical of many aquaculture species
- Escapee risk from genetically improved, transgenic, or non-native farmed stock raises ecological concerns regarding genetic introgression into wild populations and competitive interactions, driving interest in genetic and physical containment technologies
- Cost and infrastructure requirements for genomic selection, RAS biofiltration, and advanced diagnostics can be substantial, creating adoption disparities between large-scale industrial operations and smallholder aquaculture producers [Inference: economic accessibility varies considerably by region, species, and production scale]
- Regulatory pathways for genetically modified aquaculture organisms are often more stringent and slower than for conventionally or selectively bred stock, reflecting both ecological risk assessment requirements and public perception considerations

### Related Topics

- Quantitative genetics and breeding value estimation
- Genome editing applications in livestock and aquaculture
- Microbiome engineering and probiotics
- Recirculating aquaculture system (RAS) engineering
- Environmental DNA (eDNA) methodology
- Sustainable protein sources and alternative feed development
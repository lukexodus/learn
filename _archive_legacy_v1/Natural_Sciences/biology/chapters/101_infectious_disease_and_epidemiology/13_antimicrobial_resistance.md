## Antimicrobial Resistance


### Overview

Antimicrobial resistance (AMR) is the capacity of a microorganism to survive and proliferate in the presence of a drug concentration that would normally inhibit or kill it. AMR arises through evolutionary selection pressure and is recognized by the World Health Organization as one of the most significant global public-health threats. This entry covers the genetic and biochemical basis of resistance, its population-level dynamics, and priority-pathogen classification, complementing (rather than duplicating) the mechanism-specific resistance notes covered under individual drug classes.

### Genetic Basis of Resistance

#### Intrinsic Resistance

A species-wide, naturally occurring trait that predates antibiotic exposure, arising from inherent structural or biochemical features. Example: gram-negative bacteria possess an outer membrane that intrinsically excludes vancomycin, independent of any acquired resistance gene.

#### Acquired Resistance

Arises through genetic change in an organism that was previously susceptible.

**Mutation:**

Spontaneous chromosomal mutations can alter drug targets, efflux regulation, or membrane permeability. Under antibiotic selection pressure, resistant mutants that arise randomly gain a survival advantage and proliferate, a process termed selection (not induction — the antibiotic does not cause the mutation, it selects for pre-existing variants).

**Horizontal Gene Transfer (HGT):**

The dominant mechanism for the rapid spread of resistance genes across bacterial populations, including across species boundaries.

```mermaid
flowchart TD
    A[Horizontal Gene Transfer Mechanisms] --> B[Conjugation]
    A --> C[Transformation]
    A --> D[Transduction]
    B --> B1[Direct cell-to-cell contact via pilus]
    B --> B2[Plasmid or transposon transfer]
    C --> C1[Uptake of free extracellular DNA]
    C --> C2[Naturally competent species, e.g. Streptococcus pneumoniae]
    D --> D1[Bacteriophage-mediated DNA transfer]
    D --> D2[Generalized or specialized transduction]
```

- **Conjugation:** Transfer of genetic material (often plasmid-borne) through direct cell-to-cell contact via a conjugative pilus. Plasmids frequently carry multiple resistance genes together, meaning selection by one antibiotic can co-select for resistance to several unrelated drugs simultaneously.
- **Transformation:** Uptake of free DNA released into the environment by lysed bacteria, requiring the recipient cell to be naturally competent.
- **Transduction:** Transfer of DNA between bacteria via a bacteriophage vector, either incidentally (generalized transduction) or through a phage-specific mechanism (specialized transduction).

**Mobile Genetic Elements:**

- **Plasmids:** extrachromosomal, self-replicating DNA elements; the principal vehicle for conjugative resistance gene spread.
- **Transposons ("jumping genes"):** DNA segments capable of relocating within or between genomes (including between chromosome and plasmid), facilitating the assembly of multidrug-resistance gene clusters.
- **Integrons:** genetic platforms capable of capturing and expressing gene cassettes, frequently encoding multiple resistance determinants under a single promoter.

### Biochemical Mechanisms of Resistance

These four categories represent the biochemical strategies underlying the resistance phenomena described under individual drug classes:

| Mechanism | Description | Representative Example |
| --- | --- | --- |
| Enzymatic drug inactivation | Enzyme chemically modifies or degrades the antibiotic | Beta-lactamases hydrolyzing the beta-lactam ring |
| Target site modification | Mutation or enzymatic alteration reduces drug binding affinity to its target | Altered PBP (PBP2a) in MRSA; ribosomal methylation (*erm* genes) reducing macrolide binding |
| Reduced drug accumulation | Decreased uptake (porin loss) or increased efflux (pump overexpression) lowers intracellular drug concentration | Porin mutations in *Pseudomonas aeruginosa*; multidrug efflux pump overexpression |
| Metabolic bypass | Organism acquires or upregulates an alternative enzyme insensitive to the drug, bypassing the inhibited step | Acquisition of an alternative dihydrofolate reductase insensitive to trimethoprim |

**Key Points:**

- A single organism can harbor multiple resistance mechanisms simultaneously, compounding overall resistance and sometimes producing resistance to multiple unrelated drug classes through one biochemical strategy (e.g., a broad-specificity efflux pump).

### Population-Level Resistance Dynamics

**Selection pressure** refers to the survival advantage conferred on resistant organisms whenever an antibiotic is present in the environment, whether in a treated patient, agricultural setting, or environmental reservoir. Selection pressure is proportional to the extent and consistency of antibiotic exposure across a population — greater and more sustained exposure drives more rapid enrichment of resistant strains.

**Key contributing factors (WHO/CDC-recognized drivers):**

- Overuse and misuse of antibiotics in human medicine (including inappropriate prescribing for viral infections)
- Incomplete treatment courses, allowing partially resistant subpopulations to survive and expand
- Extensive agricultural use of antibiotics, including for growth promotion in livestock
- Poor infection prevention and control practices in healthcare settings, facilitating nosocomial transmission of resistant organisms
- Inadequate sanitation infrastructure, facilitating environmental spread
- International travel and trade, facilitating global dissemination of resistant clones

```mermaid
flowchart LR
    A[Antibiotic exposure] --> B[Selection pressure]
    B --> C[Survival of resistant subpopulation]
    C --> D[Clonal expansion]
    D --> E[Horizontal gene transfer to other species]
    E --> F[Spread within healthcare / community / environment]
    F --> G[Endemic resistant strain circulation]
```

### Priority Pathogens

The WHO Bacterial Priority Pathogens List categorizes resistant organisms by urgency of need for new antibiotics/interventions. [Unverified: exact list composition and tier assignments are periodically revised by WHO, so the specific groupings below should be checked against the current published list for precise current classification.]

Representative organisms of significant clinical concern include:

- **Carbapenem-resistant Enterobacterales (CRE)** — including carbapenem-resistant *Klebsiella pneumoniae* and *Escherichia coli*
- **Carbapenem-resistant *Acinetobacter baumannii***
- **Carbapenem-resistant *Pseudomonas aeruginosa***
- **Methicillin-resistant *Staphylococcus aureus* (MRSA)**
- **Vancomycin-resistant *Enterococcus* (VRE)**
- **Multidrug-resistant *Mycobacterium tuberculosis***
- **Extended-spectrum beta-lactamase (ESBL)-producing Enterobacterales**

**"ESKAPE" pathogens** is a widely used mnemonic grouping organisms noted for their propensity to "escape" the effects of antibacterial agents: ***E**nterococcus faecium*, ***S**taphylococcus aureus*, ***K**lebsiella pneumoniae*, ***A**cinetobacter baumannii*, ***P**seudomonas aeruginosa*, and ***E**nterobacter* species.

### Laboratory Detection of Resistance

- **Minimum Inhibitory Concentration (MIC):** the lowest antibiotic concentration that visibly inhibits bacterial growth in vitro, determined via broth microdilution or gradient diffusion methods (e.g., Etest).
- **Kirby-Bauer disk diffusion:** antibiotic-impregnated disks are placed on an inoculated agar plate; the diameter of the resulting zone of inhibition is compared against standardized breakpoints to categorize the organism as susceptible, intermediate, or resistant.
- **Molecular methods:** PCR-based or sequencing-based detection of specific resistance genes (e.g., *mecA*, *bla*<sub>KPC</sub>, *vanA*), offering faster turnaround than phenotypic culture-based methods but detecting only genes included in the assay's target panel.

### Antimicrobial Stewardship

Antimicrobial stewardship refers to coordinated interventions designed to promote appropriate antibiotic use — the correct drug, dose, duration, and route — to optimize clinical outcomes while minimizing selection pressure for resistance and other adverse consequences (toxicity, *C. difficile* infection, cost).

**Core stewardship strategies:**

- Restriction or pre-authorization requirements for broad-spectrum or reserve-tier agents
- Prospective audit and feedback on prescribing patterns
- De-escalation from broad-spectrum empiric therapy to narrow-spectrum targeted therapy once culture and susceptibility results are available
- Dose and duration optimization based on pharmacokinetic/pharmacodynamic principles and evidence-based duration guidelines
- Rapid diagnostic testing to enable earlier targeted therapy

### One Health Approach

The **One Health** framework recognizes that AMR emergence and spread span human, animal, and environmental domains, and that effective mitigation requires coordinated action across all three:

```mermaid
flowchart TD
    A[One Health Framework] --> B[Human Health]
    A --> C[Animal Health / Agriculture]
    A --> D[Environmental Health]
    B --> B1[Clinical antibiotic stewardship]
    B --> B2[Infection prevention and control]
    C --> C1[Reduced agricultural antibiotic use]
    C --> C2[Veterinary stewardship programs]
    D --> D1[Wastewater and sanitation management]
    D --> D2[Environmental resistance gene surveillance]
    B1 -.shared resistance gene pool.-> C1
    C1 -.shared resistance gene pool.-> D1
```

**Key Points:**

- Resistant organisms and resistance genes circulate across these domains via shared ecological pathways (e.g., agricultural runoff, food chain contamination, direct animal-human contact), meaning interventions confined to human clinical settings alone are generally considered insufficient to fully address AMR at a population level.

### Strategies to Mitigate Resistance Development

- Rational, evidence-based antibiotic prescribing (avoiding use for non-bacterial infections)
- Completion of prescribed treatment courses as directed, and avoidance of unnecessary prolongation
- Combination therapy for pathogens prone to rapid single-agent resistance development (e.g., multidrug regimens for tuberculosis)
- Infection prevention measures (hand hygiene, isolation precautions, vaccination) that reduce overall infection incidence and thus overall antibiotic demand
- Ongoing surveillance programs to track resistance trends and inform empiric treatment guidelines
- Investment in novel antibiotic and non-antibiotic antimicrobial development (e.g., bacteriophage therapy, antimicrobial peptides)

**Related Topics:**

- Antimicrobial Susceptibility Testing Methodologies in Detail
- Bacteriophage Therapy as an Alternative to Antibiotics
- Global AMR Surveillance Systems (e.g., GLASS)
- Antibiotic Pharmacokinetics/Pharmacodynamics and Dosing Optimization
- Nosocomial Infection Control and Multidrug-Resistant Organism Screening
- Novel Antibiotic Development Pipelines and Regulatory Incentives
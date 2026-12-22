## Binary Fission


### Overview

**Binary fission** is the asexual reproduction process by which a single prokaryotic cell (bacteria and archaea) divides into two genetically near-identical daughter cells. It is the prokaryotic counterpart to the eukaryotic cell cycle, but it differs fundamentally: there is no nucleus, no spindle, no condensed chromosomes in the eukaryotic sense, and no discrete mitotic phase. Chromosome replication, chromosome segregation, and cell division (cytokinesis) are tightly coordinated yet partly overlapping in time.

Binary fission also occurs in some unicellular eukaryotes (for example, amoebae and some flagellates divide by a form of binary fission that includes mitosis), and in the division of mitochondria and chloroplasts, which descend from bacterial ancestors. This entry focuses on bacterial binary fission, with notes on archaea and organelles.

**Key Points**

- A typical bacterium has a **single circular chromosome** with one **origin of replication (*oriC*)** and one **terminus (*ter*)**. Many bacteria carry additional plasmids, and some have multiple or linear chromosomes (for example, *Vibrio cholerae* has two circular chromosomes; *Borrelia* has a linear chromosome).
- Division is driven by the **divisome**, a multiprotein machine organized by the tubulin homolog **FtsZ**, which polymerizes into the **Z-ring** at midcell.
- Chromosome segregation uses the **ParABS** system in many bacteria, along with **SMC/condensin** complexes, **MukBEF** in some Gammaproteobacteria, and entropic and replication-driven forces. Bacteria lack a mitotic spindle.
- Placement of the division site is controlled by **negative regulators** (Min system, nucleoid occlusion) so that division occurs at midcell and over cleared DNA.
- Cell wall synthesis at the septum is carried out by peptidoglycan synthases (FtsW–FtsI/PBP3 and related enzymes), and daughter cell separation requires **peptidoglycan hydrolases** (amidases).
- Under fast growth, cells can initiate new rounds of replication before the previous one finishes (**multifork replication**), so generation times can be shorter than the time to replicate the chromosome.

### Stages of Binary Fission

```mermaid
flowchart TD
    A["Newborn cell: one chromosome, oriC near one pole region"] --> B["Cell elongation and growth: mass increases"]
    B --> C["Replication initiation: DnaA binds oriC, DNA unwinds, replisome loads"]
    C --> D["Bidirectional replication: two replisomes move toward ter"]
    D --> E["Origin segregation: ParABS and SMC separate duplicated origins"]
    E --> F["Z-ring assembly at midcell: FtsZ polymerizes, positioned by Min and nucleoid occlusion"]
    F --> G["Divisome maturation: recruitment of FtsA, ZipA, FtsEX, FtsK, FtsQLB, FtsW, FtsI, FtsN"]
    G --> H["Termination and decatenation: Tus-ter, topoisomerase IV, XerCD-dif with FtsK"]
    H --> I["Septum constriction: septal peptidoglycan synthesis and membrane invagination"]
    I --> J["Cell separation: amidases split septal wall"]
    J --> K["Two daughter cells"]
```

#### 1. Growth and elongation

The cell grows in length (rod-shaped bacteria) or volume (cocci) through insertion of new cell envelope material. In rod-shaped bacteria such as *E. coli* and *B. subtilis*, the **elongasome**, a complex organized around the actin homolog **MreB** and including RodA–PBP2, inserts peptidoglycan along the lateral wall. Cell size at division is controlled by regulatory mechanisms; many bacteria follow an **adder** behavior, in which a cell adds a roughly constant length (or volume) between birth and division regardless of its birth size [Inference: the underlying molecular mechanism is still debated, and different models exist].

#### 2. Chromosome replication

Replication proceeds in three phases: initiation, elongation, termination.

**Initiation**

- The initiator protein **DnaA** (in its ATP-bound form) binds DnaA boxes at *oriC* and oligomerizes. This unwinds the AT-rich DNA unwinding element (DUE).
- The helicase loader (**DnaC** in *E. coli*; DnaB/DnaI in *B. subtilis*) delivers the replicative helicase **DnaB** to each single strand.
- Initiation is tightly regulated so that it occurs once per cell cycle (per origin). In *E. coli* regulatory mechanisms include **SeqA** sequestration of hemimethylated origins, **DDAH** and **datA**-dependent inactivation of DnaA–ATP, **RIDA** (regulatory inactivation of DnaA, via the Hda–clamp complex), and DnaA titration at the **DARS** and **datA** sites. Details differ among species.
- In *Caulobacter crescentus*, the master regulator **CtrA** represses replication initiation in swarmer cells, and cell cycle progression depends on a regulatory cascade (CtrA, GcrA, DnaA, CcrM).

**Elongation**

- The replisome includes the helicase (DnaB), primase (DnaG), DNA polymerase III holoenzyme (the core is α, ε, θ), the β sliding clamp, and the clamp loader (DnaX complex).
- Two replisomes move bidirectionally from *oriC*. Leading-strand synthesis is continuous and lagging-strand synthesis is discontinuous (Okazaki fragments).
- Replication speed is on the order of roughly 500 to 1000 nucleotides per second per fork in *E. coli* under fast growth [Inference: rates vary with species, temperature, and growth conditions].

**Termination**

- Forks converge in the terminus region. In *E. coli* the **Tus protein** bound to *ter* sites acts as a polar replication fork trap. *B. subtilis* uses the analogous **RTP** (replication terminator protein) system.
- The two replicated chromosomes are interlinked (catenated). **Topoisomerase IV** removes the catenanes, and chromosome dimers (from homologous recombination) are resolved by **XerCD** recombinases acting at the *dif* site, aided by the DNA translocase **FtsK** at the septum.

#### 3. Chromosome segregation

Bacteria lack a spindle, and segregation mechanisms are diverse and still an active research area.

| Mechanism | Components | Function |
| --- | --- | --- |
| **ParABS system** | ParA (Walker-type ATPase), ParB (CTP-dependent DNA-binding protein), *parS* sites near *oriC* | ParB spreads on DNA around *parS* to form a nucleoprotein complex (partition complex). ParA-ATP forms gradients on the nucleoid and drives movement of the partition complex (diffusion-ratchet type models). Present in many bacteria (for example, *Caulobacter*, *Bacillus*, *Vibrio*); absent from *E. coli* chromosome, which uses other systems |
| **SMC/condensin** | SMC–ScpAB (many bacteria), MukBEF (*E. coli* and relatives) | Organize and compact the chromosome, supporting loop extrusion and arm alignment |
| **MatP–matS** | Terminus macrodomain organization in *E. coli* | Organizes *ter* and links it to the divisome (via ZapB) |
| **Entropic and replication-driven forces** | Polymer exclusion, replisome movement | Help separate sister nucleoids [Inference: the relative contributions are debated] |
| **SpoIIIE/FtsK (SftA)** | DNA translocases | Pump DNA across the septum into daughter compartments when segregation is incomplete at constriction (also central to sporulation in *B. subtilis*) |
| **Plasmid segregation** | ParMRC (actin-like ParM filaments), TubZRC, ParABS-like systems | Active segregation of low-copy plasmids |

The nucleoid is organized by **nucleoid-associated proteins (NAPs)** such as HU, IHF, Fis, and H-NS. The overall structure is organized into macrodomains (Ori, Ter, Left, Right in *E. coli*).

#### 4. Division site selection

The division site must be at midcell and avoid bisecting DNA. Two negative regulatory systems act.

**Min system** (*E. coli*)

- **MinC** inhibits FtsZ polymerization. **MinD** (ATPase) binds the membrane when ATP-bound and recruits MinC. **MinE** stimulates MinD ATPase activity and releases it from the membrane.
- The result is a pole-to-pole oscillation of MinCD with a period of about 1 to 2 minutes, so the time-averaged MinC concentration is lowest at midcell, allowing FtsZ assembly there.
- *B. subtilis* uses a non-oscillating variant based on **MinJ**, **DivIVA**, and a static polar gradient.

**Nucleoid occlusion**

- **Noc** (*B. subtilis*) and **SlmA** (*E. coli*) are DNA-binding proteins that bind specific sequences on the chromosome and inhibit Z-ring formation over the nucleoid.
- Combined with Min, this ensures the division septum forms between sister nucleoids at midcell.

Some species position the division site by positive cues instead (for example, **MapZ** in *Streptococcus pneumoniae*, **PomZ** in *Myxococcus xanthus*, **PomXYZ**), and *Caulobacter* uses **MipZ**, a gradient-forming FtsZ inhibitor.

#### 5. Divisome assembly and Z-ring formation

**FtsZ** is a GTPase homologous to eukaryotic tubulin. It polymerizes in a GTP-dependent manner into protofilaments that assemble into a ring-like structure (the Z-ring) beneath the cytoplasmic membrane at midcell.

**Anchoring and stabilization**

- **FtsA** (an actin homolog) and **ZipA** (in *E. coli*) tether FtsZ filaments to the membrane. FtsA can also act as a signal to recruit downstream proteins.
- **ZapA–ZapE** proteins crosslink and stabilize the ring. **ZapB** links to MatP at *ter*.
- **SepF** serves a membrane-anchoring role in Gram-positive bacteria (for example, *B. subtilis*) and archaea.

**Divisome maturation (E. coli, simplified order)**

| Stage | Proteins | Role |
| --- | --- | --- |
| Early (proto-ring) | FtsZ, FtsA, ZipA, ZapA, ZapB | Ring formation and membrane anchoring |
| Intermediate | FtsEX, FtsK | Regulation of hydrolases, DNA translocation, link to chromosome segregation |
| Late | FtsQ–FtsL–FtsB (FtsQLB subcomplex), FtsW (SEDS glycosyltransferase), FtsI (PBP3, transpeptidase), FtsN | Activation of septal peptidoglycan synthesis; FtsN acts as a trigger signal |

- **Treadmilling dynamics:** FtsZ filaments treadmill (subunits add at one end and detach at the other) around the ring circumference. This moves septal peptidoglycan synthases around the septum (demonstrated in *E. coli* and *B. subtilis*), so the Z-ring coordinates, but does not directly generate, most of the constrictive force [Inference: the force-generation model is debated; peptidoglycan synthesis is considered the main driver of constriction].

**Cell wall remodeling and separation**

- Septal peptidoglycan is built by the FtsW–FtsI complex, regulated by FtsQLB and FtsN.
- **Amidases** (AmiA, AmiB, AmiC in *E. coli*) are activated by **EnvC** and **NlpD** and cleave the septal wall to separate daughter cells. Failure results in chains of connected cells.
- In Gram-negative bacteria, the **Tol–Pal system** helps coordinate outer membrane invagination at the septum.

### Cell Cycle Timing and Growth Rate

#### Cooper–Helmstetter model

In *E. coli*, bacterial doubling can occur faster than the time needed to replicate the chromosome. The Cooper–Helmstetter model describes this:

- $C$ = time needed to replicate the chromosome (about 40 min for *E. coli* K-12 at 37°C under many conditions, roughly constant at moderate-to-fast growth rates).
- $D$ = time between completion of replication and cell division (about 20 min).
- $\tau$ = doubling time.

Initiation of replication occurs at a time $C + D$ before the division it enables. When $C + D > \tau$, new rounds of replication begin before the previous round ends (**multifork replication**), so newborn cells inherit partially replicated chromosomes.

The average number of origins per cell (and hence gene-dosage effects) follows approximately:

$$\frac{\text{ori}}{\text{ter}} = 2^{C/\tau}$$

and the average DNA content per cell is approximately:

$$\bar{G} \propto \frac{\tau}{C \ln 2}\left(2^{(C+D)/\tau} - 2^{D/\tau}\right)$$

Because of this, genes near *oriC* are present in higher copy number than genes near *ter* in fast-growing cells (a genome-wide gradient that is measurable by sequencing).

**Example calculation**

For $C = 40$ min and $\tau = 25$ min:

$$\frac{\text{ori}}{\text{ter}} = 2^{40/25} = 2^{1.6} \approx 3.03$$

So an origin-proximal gene is present at about 3 times the copy number of a terminus-proximal gene, averaged across a population.

#### Exponential growth

For a population growing by binary fission with doubling time $\tau$ and no death:

$$N(t) = N_0\, 2^{t/\tau}$$

The specific growth rate is:

$$\mu = \frac{\ln 2}{\tau}$$

**Example: bacterial growth calculation (Python)**

```python
import numpy as np

def population(N0: float, t_min: float, doubling_min: float) -> float:
    """Population size after t_min minutes of unrestricted exponential growth."""
    return N0 * 2 ** (t_min / doubling_min)

def growth_rate(doubling_min: float) -> float:
    """Specific growth rate mu in 1/min."""
    return np.log(2) / doubling_min

def ori_ter_ratio(C: float, tau: float) -> float:
    """Average origin-to-terminus ratio from the Cooper-Helmstetter model."""
    return 2 ** (C / tau)

N0 = 1_000          # starting cells
tau = 20.0          # doubling time (min)

print(f"mu = {growth_rate(tau):.4f} per min")
for hours in (1, 2, 4, 8):
    N = population(N0, hours * 60, tau)
    print(f"{hours} h: {N:,.0f} cells")

print(f"ori/ter at C=40, tau=25: {ori_ter_ratio(40, 25):.2f}")
```

**Output**



```
mu = 0.0347 per min
1 h: 8,000 cells
2 h: 64,000 cells
4 h: 4,096,000 cells
8 h: 16,777,216,000 cells
ori/ter at C=40, tau=25: 3.03
```

Each hour is three doublings at $\tau = 20$ min, so the population multiplies by 8 per hour. This unrestricted exponential growth is an idealization. Real cultures enter lag, exponential, stationary, and death phases as nutrients are depleted and wastes accumulate.

#### Bacterial growth curve

The population growth in a closed (batch) culture typically shows four phases:

| Phase | Description |
| --- | --- |
| **Lag** | Adaptation to the medium; synthesis of enzymes and ribosomes; little or no division |
| **Exponential (log)** | Maximum constant growth rate; balanced growth |
| **Stationary** | Growth and death balance because of nutrient limitation or toxic accumulation; changes in gene expression (for example, RpoS-dependent general stress response in *E. coli*) |
| **Death (decline)** | Net loss of viable cells; some cells persist or survive long term |

### Diagram of Binary Fission

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 440" width="900" height="440" font-family="Arial, Helvetica, sans-serif">
<title>Stages of Bacterial Binary Fission (svg_diagram)</title>
<rect x="0" y="0" width="900" height="440" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Stages of Bacterial Binary Fission (svg_diagram)</text>

<text x="85" y="64" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">1. Newborn cell</text>

<rect x="20" y="84" width="130" height="64" rx="32" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="85" cy="116" rx="34" ry="18" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<circle cx="70" cy="116" r="5" fill="`#b03030`" />

<text x="85" y="170" text-anchor="middle" font-size="10" fill="`#444444`">One chromosome</text>

<text x="260" y="64" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">2. Replication</text>

<rect x="190" y="84" width="140" height="64" rx="32" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="245" cy="116" rx="26" ry="18" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<ellipse cx="282" cy="116" rx="20" ry="16" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<circle cx="232" cy="110" r="4" fill="`#b03030`" />

<circle cx="296" cy="112" r="4" fill="`#b03030`" />

<text x="260" y="170" text-anchor="middle" font-size="10" fill="`#444444`">Bidirectional from oriC</text>

<text x="440" y="64" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">3. Segregation + Z-ring</text>

<rect x="360" y="84" width="160" height="64" rx="32" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="402" cy="116" rx="22" ry="17" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<ellipse cx="478" cy="116" rx="22" ry="17" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<line x1="440" y1="86" x2="440" y2="146" stroke="`#2a8a2a`" stroke-width="4" stroke-dasharray="4,2" />

<text x="440" y="170" text-anchor="middle" font-size="10" fill="`#444444`">FtsZ ring at midcell</text>

<text x="640" y="64" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">4. Constriction</text>

<path d="M 560 116 C 560 90, 580 84, 600 84 L 620 84 C 628 84, 634 90, 640 98 C 646 90, 652 84, 660 84 L 680 84 C 700 84, 720 90, 720 116 C 720 142, 700 148, 680 148 L 660 148 C 652 148, 646 142, 640 134 C 634 142, 628 148, 620 148 L 600 148 C 580 148, 560 142, 560 116 Z" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="600" cy="116" rx="20" ry="16" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<ellipse cx="680" cy="116" rx="20" ry="16" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<text x="640" y="170" text-anchor="middle" font-size="10" fill="`#444444`">Septal wall synthesis</text>

<text x="810" y="64" text-anchor="middle" font-size="12" font-weight="bold" fill="`#222222`">5. Separation</text>

<rect x="760" y="84" width="60" height="64" rx="30" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="790" cy="116" rx="16" ry="16" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<rect x="830" y="84" width="60" height="64" rx="30" fill="`#eaf4ff`" stroke="`#3a6db5`" stroke-width="2" />

<ellipse cx="860" cy="116" rx="16" ry="16" fill="`#cfe0ff`" stroke="`#6a86b5`" />

<text x="825" y="170" text-anchor="middle" font-size="10" fill="`#444444`">Two daughter cells</text>

<line x1="152" y1="116" x2="188" y2="116" stroke="#333333" stroke-width="1.6" marker-end="url(#b1)" />
<line x1="332" y1="116" x2="358" y2="116" stroke="#333333" stroke-width="1.6" marker-end="url(#b1)" />
<line x1="522" y1="116" x2="558" y2="116" stroke="#333333" stroke-width="1.6" marker-end="url(#b1)" />
<line x1="722" y1="116" x2="758" y2="116" stroke="#333333" stroke-width="1.6" marker-end="url(#b1)" />
<rect x="20" y="210" width="860" height="200" rx="10" fill="#f7f7f7" stroke="#cccccc" />
<text x="40" y="234" font-size="12" font-weight="bold" fill="#222222">Key regulators by stage</text>
<text x="40" y="258" font-size="11" fill="#333333">Stage 2: DnaA, DnaB, DnaG, Pol III; SeqA, Hda restrain re-initiation</text>
<text x="40" y="280" font-size="11" fill="#333333">Stage 3: ParABS, SMC/MukBEF segregate origins; Min and nucleoid occlusion (Noc, SlmA) position the Z-ring</text>
<text x="40" y="302" font-size="11" fill="#333333">Stage 3-4: FtsZ, FtsA, ZipA, ZapA-ZapE form the proto-ring; FtsQLB, FtsW, FtsI, FtsN activate septal peptidoglycan synthesis</text>
<text x="40" y="324" font-size="11" fill="#333333">Termination: Tus-ter fork trap, topoisomerase IV decatenation, FtsK and XerCD-dif resolve chromosome dimers</text>
<text x="40" y="346" font-size="11" fill="#333333">Stage 5: AmiA/B/C amidases (activated by EnvC, NlpD) split the septal wall; Tol-Pal coordinates outer membrane constriction</text>
<text x="40" y="378" font-size="10" fill="#666666">Red dots: replication origins (oriC). Blue ovals: nucleoids. Green dashed line: Z-ring. Diagram is schematic and not to scale.</text>
</svg>

### Variations Across Organisms

| Organism / system | Features |
| --- | --- |
| ***E. coli* (Gram-negative rod)** | Central Min oscillation; nucleoid occlusion by SlmA; divisome with FtsA/ZipA; Tol–Pal for outer membrane; MukBEF |
| ***B. subtilis* (Gram-positive rod)** | Polar DivIVA–MinJ; Noc; SepF and FtsA; thick septum formed before separation; sporulation uses asymmetric division |
| ***Caulobacter crescentus*** | Asymmetric division produces a stalked cell and a swarmer cell; CtrA-controlled cycle; MipZ gradient |
| ***Staphylococcus aureus* (coccus)** | Divides in successive orthogonal planes (three planes) to give grape-like clusters; MapZ-independent; septum formed prior to splitting |
| ***Streptococcus pneumoniae* (ovococcus)** | MapZ marks the division site; peripheral and septal peptidoglycan synthesis; chains or diplococci |
| ***Mycobacterium* species** | Polar growth; asymmetric division; lacks canonical Min system; slow doubling (for example, many hours for *M. tuberculosis*) |
| ***Streptomyces*** | Mycelial growth; sporulation septa form in aerial hyphae without FtsZ being essential for vegetative growth |
| ***Chlamydia*** | Lacks FtsZ in many species; division relies on a polarized process with MreB [Inference: mechanism still being characterized] |
| **Archaea** | Many Euryarchaeota use FtsZ-based division. Crenarchaeota such as *Sulfolobus* use the **CDV (Cdv) system** with homology to eukaryotic **ESCRT-III**, and other archaea (some Thaumarchaeota) use either. |
| **Mitochondria and chloroplasts** | Divide by fission using dynamin-related proteins (Drp1 in mitochondria) and, in many plastids, FtsZ-derived machinery; inherited bacterial features |

### Comparison with Mitosis

| Feature | Binary fission (bacteria) | Mitosis (eukaryotes) |
| --- | --- | --- |
| Genome | Usually one circular chromosome | Multiple linear chromosomes |
| Nucleus | None (nucleoid) | Nuclear envelope present (breaks down in open mitosis) |
| Replication timing | Can overlap with growth and division; multifork replication | Restricted to S phase |
| Chromosome condensation | Compaction by NAPs and SMC; not mitotic condensation | Mitotic condensation by condensins |
| Segregation machinery | ParABS, SMC, entropic forces | Microtubule spindle, kinetochores, motors |
| Division machinery | FtsZ-based divisome (tubulin homolog); septum | Actomyosin contractile ring (animals), cell plate (plants) |
| Cell cycle checkpoints | Regulatory control (SOS response, replication-division coordination) but not eukaryotic-type checkpoints | Multiple checkpoints (G1/S, G2/M, spindle assembly) controlled by cyclin–CDK |
| Genetic outcome | Clonal daughters (mutations, horizontal gene transfer can add variation) | Genetically identical daughters, barring mutation |
| Cell cycle control | Initiation via DnaA; growth-coupled | Cyclin–CDK oscillator |

### Genetic Consequences

- **Clonal reproduction:** Binary fission produces genetically near-identical offspring. Variation arises from **mutation** (with a mutation rate on the order of $10^{-10}$ to $10^{-9}$ per base pair per generation in *E. coli*; the value varies with strain and conditions [Inference]) and from **horizontal gene transfer** (transformation, transduction, conjugation).
- **Stress-induced mutagenesis:** The **SOS response** (induced by DNA damage; LexA cleavage promoted by RecA filaments) increases expression of repair and error-prone polymerases and also delays division through the **SulA** inhibitor of FtsZ in *E. coli*, allowing time for repair.
- **Phenotypic heterogeneity:** Genetically identical cells differ in protein levels and growth state because of stochastic gene expression, producing **persister cells**, a small subpopulation that survives antibiotic exposure without being genetically resistant.
- **Aging in bacteria:** Asymmetrically inherited old poles accumulate damage in some species. Although binary fission appears symmetric, evidence suggests that old-pole cells may show slower growth or higher death rates in some conditions [Inference: findings differ between studies and species].

### Antibiotic Targets and Clinical Relevance

Many antibiotics target processes in binary fission.

| Process | Antibiotic class / agent | Mechanism |
| --- | --- | --- |
| Cell wall synthesis | β-lactams (penicillins, cephalosporins, carbapenems) | Inhibit transpeptidases (PBPs), including FtsI/PBP3 at the septum, causing filamentation or lysis |
| Cell wall synthesis | Glycopeptides (vancomycin) | Bind D-Ala-D-Ala termini of peptidoglycan precursors |
| DNA replication | Fluoroquinolones | Inhibit DNA gyrase and topoisomerase IV, blocking replication and decatenation |
| DNA synthesis | Nitroimidazoles, others | DNA damage after reductive activation |
| Protein synthesis | Aminoglycosides, macrolides, tetracyclines | Impair translation, indirectly arresting growth and division |
| FtsZ (experimental) | PC190723 and analogs, zantrin, others | Inhibit or stabilize FtsZ polymers; investigated against *S. aureus* [Inference: clinical development status varies] |

Inhibition of division with preserved growth commonly produces **filaments** (long, undivided cells). For example, β-lactams that target PBP3 produce filamentous *E. coli*.

### Experimental Approaches

| Question | Method | Readout |
| --- | --- | --- |
| Visualize division and Z-ring | Fluorescent fusions (FtsZ–GFP), time-lapse microscopy, super-resolution (PALM, STORM, SIM) | Ring localization, constriction dynamics |
| Measure growth and division | Mother machine microfluidics, agar pad time-lapse | Cell size, doubling time, adder behavior |
| Replication timing | Marker frequency analysis (deep sequencing of ori/ter ratio), flow cytometry with replication run-out | Ori/ter ratio, replication initiation timing |
| Chromosome organization | Hi-C, chromosome conformation capture, fluorescent repressor-operator systems (FROS) | Contact maps, locus positioning |
| Protein dynamics | Single-molecule tracking, FRAP, FRET | Binding and diffusion |
| Essential gene function | Conditional alleles, CRISPRi, temperature-sensitive mutants (for example, *ftsZ84*) | Filamentation, anucleate cells |
| Cell wall synthesis | Fluorescent D-amino acids (FDAAs), electron cryotomography | Sites of active peptidoglycan synthesis, septal structure |
| Population growth | Optical density (OD600), colony-forming units (CFU) | Growth curves, viable counts |

**Typical phenotypes of mutants**

- **ftsZ loss/inhibition:** filamentous cells without septa.
- **min mutants:** minicells (small anucleate cells from polar division) and filaments with aberrant septa.
- **Mutations in chromosome segregation (for example, *parAB*, *smc*, *mukB*):** anucleate cells and abnormal nucleoid positioning.
- **Amidase deficiency:** chains of unseparated cells.

### Common Pitfalls and Misconceptions

- **Binary fission is not simply "mitosis for bacteria."** It has no spindle, no nuclear envelope, and no discrete phases, and its control mechanisms differ.
- **"One chromosome per cell" is a simplification.** Fast-growing cells can have multiple copies of origin regions, and many bacteria have multipartite genomes.
- **Division is not always symmetric.** Asymmetric division occurs in *Caulobacter*, sporulating *Bacillus*, and others.
- **The Z-ring is not a constrictive "muscle."** Peptidoglycan synthesis is thought to supply much of the force and drive, with FtsZ treadmilling guiding where synthases act [Inference: the exact mechanical contributions remain under active study].
- **Not all prokaryotes use FtsZ.** Some archaea use ESCRT-III-related systems, and some bacteria (such as certain *Chlamydiae* and *Planctomycetes*) lack canonical FtsZ [Inference: alternative mechanisms are still characterized].
- **Doubling times vary widely.** Some bacteria double in about 10 to 20 minutes under ideal conditions, while others (such as *Mycobacterium tuberculosis*) take roughly a day. Values depend on species and conditions.
- **Exponential growth calculations are idealizations.** They ignore lag, nutrient depletion, and cell death.

### Conclusion

Binary fission is a tightly coordinated process that combines chromosome replication, segregation, cell envelope growth, and septum formation to produce two daughter cells. Its core machinery includes DnaA-controlled initiation, ParABS and SMC-mediated segregation, Min and nucleoid occlusion systems for division site placement, and the FtsZ-based divisome that coordinates septal peptidoglycan synthesis and cell separation. Growth-rate-dependent replication timing (the Cooper–Helmstetter framework) explains how bacteria can double faster than they can replicate their genome. Because these processes are essential and distinct from eukaryotic equivalents, they are major targets of antibiotics and a continuing focus of research.

### Related Topics

**Next Steps**

- Bacterial chromosome organization and nucleoid-associated proteins
- DNA replication initiation and the DnaA regulatory network
- FtsZ and the divisome: structure, treadmilling, and septal peptidoglycan synthesis
- Peptidoglycan biosynthesis and the bacterial cell wall
- Archaeal cell division: FtsZ versus the Cdv/ESCRT-III system
- Sporulation and asymmetric division in *Bacillus subtilis*
- Caulobacter crescentus as a model for cell cycle regulation
- SOS response and DNA damage-induced division inhibition
- Persister cells, bacterial heterogeneity, and antibiotic tolerance
- Mitochondrial and chloroplast division
- Comparison of prokaryotic and eukaryotic cell cycle control (cyclin–CDK)
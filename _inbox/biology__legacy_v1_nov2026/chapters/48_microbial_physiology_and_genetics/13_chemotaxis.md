## Chemotaxis


### Definition and Scope

**Chemotaxis** is the directed movement of a cell or organism in response to a chemical gradient. Movement toward higher concentrations of a favorable chemical (an **attractant**) is positive chemotaxis. Movement away from a harmful chemical (a **repellent**) is negative chemotaxis. Related terms:

| Term | Meaning |
| --- | --- |
| **Taxis** | Directed movement along a gradient of a stimulus |
| **Chemokinesis** | Change in speed or turning frequency that depends on the chemical level but is not directed along its gradient |
| **Klinokinesis** | Modulation of turning (tumbling) frequency, the strategy used by *Escherichia coli* |
| **Chemotropism** | Directed growth rather than whole-cell movement (for example, fungal hyphae or yeast mating projections following pheromone) |
| **Aerotaxis, phototaxis, thermotaxis, pH-taxis** | Taxis toward oxygen, light, temperature, or pH, often using the same signaling machinery |

The best-characterized model is *E. coli* and *Salmonella enterica*, where swimming is driven by rotating flagella and steered by a **biased random walk** controlled by a phosphorylation-based signaling pathway with sensory adaptation. The system illustrates principles that recur across microbiology and systems biology: signal amplification, memory, robust adaptation, and noise.

**Key Points**

- Small bacteria cannot reliably compare concentration across their own body length, so they sense concentration **over time** while swimming and compare the present to the recent past.
- Receptor signaling modulates the probability of a **tumble**, which randomly reorients the cell. Runs up the gradient are extended and runs down are shortened.
- **Adaptation** by receptor methylation resets the system to a baseline, so cells respond to *changes* in concentration over a very wide range.
- Chemotaxis-type signaling systems also regulate non-flagellar behaviors (twitching, gliding, second messenger levels).

---

### Historical Development

- **1880s:** Wilhelm Pfeffer used capillary tubes filled with test chemicals to show that motile bacteria accumulate toward certain compounds. Theodor Engelmann documented bacterial aerotaxis and phototaxis around the same period.
- **1966:** Julius Adler revived the capillary assay and introduced genetic dissection, showing that chemotaxis toward specific compounds required specific components and that motile but non-chemotactic mutants could be isolated.
- **1972:** Howard Berg and Douglas Brown built a three-dimensional tracking microscope and showed that *E. coli* swims in straight "runs" interrupted by abrupt "tumbles," biasing the run length with the gradient. Macnab and Koshland used rapid-mixing experiments to show that cells respond to temporal changes in concentration, not to spatial differences across the cell.
- **1970s:** Larsen, Reader, Kort, Tso, and Adler, and independently Silverman and Simon, linked behavior to flagellar rotation: counterclockwise (CCW) rotation produces runs and clockwise (CW) rotation produces tumbles. Springer, Goy, and Adler (1979) identified receptor methylation as the basis of adaptation.
- **1980s–1990s:** Biochemical reconstitution of the phosphorylation pathway (CheA, CheY, CheB) by Stock, Koshland, Simon, and colleagues. Barkai and Leibler (1997) proposed a network mechanism for robust (precise) adaptation, and Alon et al. (1999) tested it experimentally.
- **2000s–present:** Fluorescence resonance energy transfer (FRET) measurements of pathway activity in living cells (Sourjik and Berg), cryo-electron tomography of receptor arrays, and single-cell studies of noise and phenotypic diversity.

---

### Flagellar Motility Basis

Chemotaxis steers motility, so the mechanics determine what the signaling must control.

#### Flagellar Architecture

- **Filament:** a helical polymer of flagellin (FliC in *E. coli*) that acts as a propeller.
- **Hook:** a flexible universal joint (FlgE) that couples the motor to the filament.
- **Basal body:** a rotary motor embedded in the cell envelope, with the MS ring (FliF), the rod, the L and P rings (outer membrane and peptidoglycan), and the cytoplasmic **C ring** (FliG, FliM, FliN) that sets rotation direction.
- **Stators:** MotA/MotB complexes that conduct ions across the cytoplasmic membrane and generate torque. In *E. coli* and *Salmonella* the motor is driven by **proton motive force (PMF)**, the electrochemical gradient of protons across the membrane. Some species (for example, *Vibrio*) use sodium-motive force.
- **Export apparatus:** a type III secretion-like system (FlhA, FlhB, FliP/Q/R, and others) that exports hook and filament subunits.

#### Run and Tumble Mechanics

*E. coli* is **peritrichous** (several flagella emerge around the cell body).

- **Run:** when most motors rotate **CCW**, the left-handed helical filaments bundle and push the cell forward.
- **Tumble:** when one or more motors switch to **CW**, those filaments undergo polymorphic transformations (conformational changes in helix shape), the bundle flies apart, and the cell reorients randomly.
- **Reorientation:** the mean angle between successive runs is roughly 60–70° in *E. coli*, so a tumble does not fully randomize direction.

| Parameter | Typical value for *E. coli* | Note |
| --- | --- | --- |
| Swimming speed | about 20–30 µm/s | Varies with strain, medium, temperature |
| Mean run duration | about 1 s | In the absence of a gradient |
| Mean tumble duration | about 0.1–0.2 s |  |
| Motor rotation frequency | on the order of 100 Hz | Load- and PMF-dependent |
| Baseline CW bias (fraction of time CW) | roughly 0.1–0.3 | Varies by strain and conditions |

These are representative values and vary with strain, temperature, and growth conditions.

---

### Signaling Pathway in *Escherichia coli*

The pathway is a **two-component signaling** system, in which a histidine kinase autophosphorylates and transfers the phosphoryl group to a response regulator, which then changes cellular behavior. It is augmented by a methylation-based adaptation module.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img">
<title>E. coli Chemotaxis Signaling Pathway (svg_diagram)</title>
<rect width="780" height="420" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">E. coli Chemotaxis Signaling Pathway (svg_diagram)</text>

<text x="20" y="62" font-family="Arial, sans-serif" font-size="13" fill="`#555555`">Periplasm</text>

<rect x="20" y="95" width="740" height="26" fill="`#d9e4f0`" stroke="`#7a95b5`" stroke-width="1.5" />

<text x="600" y="113" font-family="Arial, sans-serif" font-size="12" fill="`#333333`">Inner membrane</text>

<text x="20" y="145" font-family="Arial, sans-serif" font-size="13" fill="`#555555`" opacity="0">Cytoplasm</text>

<circle cx="150" cy="50" r="11" fill="#e07b39" stroke="#a04f17" stroke-width="1.5" />
<text x="170" y="54" font-family="Arial, sans-serif" font-size="12" fill="#222222">Attractant</text>
<line x1="150" y1="63" x2="150" y2="91" stroke="#333333" stroke-width="2" marker-end="url(#chemoarrow)" /> <rect x="135" y="90" width="30" height="105" rx="4" fill="#9cc0e8" stroke="#2a5d9f" stroke-width="2" />
<text x="150" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#10294d">MCP</text>
<ellipse cx="150" cy="215" rx="34" ry="14" fill="#f2d16b" stroke="#a88a1c" stroke-width="1.5" />
<text x="150" y="219" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">CheW</text>
<rect x="105" y="245" width="90" height="34" rx="5" fill="#9bd19b" stroke="#2e6b2e" stroke-width="2" />
<text x="150" y="267" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#14301a">CheA kinase</text> <rect x="20" y="135" width="75" height="28" rx="4" fill="#cfe8f3" stroke="#3a7b94" stroke-width="1.5" />
<text x="57" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">CheR</text>
<line x1="95" y1="149" x2="133" y2="149" stroke="#333333" stroke-width="1.8" marker-end="url(#chemoarrow)" />
<rect x="20" y="175" width="75" height="28" rx="4" fill="#f3d3d3" stroke="#a04a4a" stroke-width="1.5" />
<text x="57" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">CheB-P</text>
<line x1="95" y1="189" x2="133" y2="189" stroke="#333333" stroke-width="1.8" marker-end="url(#chemoarrow)" />
<line x1="105" y1="258" x2="58" y2="205" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#chemoarrow)" />
<text x="62" y="240" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#222222">P</text>
<line x1="195" y1="262" x2="324" y2="262" stroke="#333333" stroke-width="2" marker-end="url(#chemoarrow)" />
<text x="260" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">phosphotransfer</text>
<circle cx="360" cy="262" r="34" fill="#eba9bc" stroke="#a04a66" stroke-width="2" />
<text x="360" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#3a1020">CheY-P</text>
<line x1="394" y1="262" x2="576" y2="262" stroke="#333333" stroke-width="2" marker-end="url(#chemoarrow)" />
<text x="485" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">binds FliM</text>
<rect x="578" y="232" width="170" height="60" rx="6" fill="#cdbdea" stroke="#5e4a8f" stroke-width="2" />
<text x="663" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#241a40">Flagellar motor</text>
<text x="663" y="277" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#241a40">CW rotation → tumble</text>
<rect x="290" y="332" width="140" height="30" rx="4" fill="#f6c8a0" stroke="#a5642a" stroke-width="1.5" />
<text x="360" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">CheZ phosphatase</text>
<line x1="360" y1="332" x2="360" y2="299" stroke="#333333" stroke-width="2" marker-end="url(#chemoarrow)" />
<text x="372" y="319" font-family="Arial, sans-serif" font-size="11" fill="#222222">dephosphorylates</text>

<text x="240" y="150" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Attractant ↑ → CheA activity ↓ → CheY-P ↓ → CCW rotation → run</text>

<text x="240" y="168" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">Attractant ↓ or repellent → CheA activity ↑ → CheY-P ↑ → CW → tumble</text>

<text x="240" y="186" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">CheR adds methyl groups to the receptor (kinase activity ↑)</text>

<text x="240" y="204" font-family="Arial, sans-serif" font-size="12" fill="`#222222`">CheB-P removes methyl groups (kinase activity ↓)</text>

<text x="390" y="398" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="`#222222`">Fast excitation (about 100 ms) and slow adaptation by methylation (seconds to minutes)</text>

</svg>

#### Components

| Protein | Role |
| --- | --- |
| **MCPs** (methyl-accepting chemotaxis proteins) | Transmembrane receptors that bind ligands (directly or via periplasmic binding proteins) and control CheA activity |
| **CheW** | Adaptor that couples receptors to CheA in arrays |
| **CheA** | Histidine kinase with several domains (P1 phosphotransfer, P2 binding of CheY/CheB, P3 dimerization, P4 catalytic, P5 regulatory/receptor-coupling). Phosphorylation occurs between the subunits of a dimer |
| **CheY** | Response regulator. Phosphorylated CheY (CheY-P) binds the motor protein FliM (and contacts FliN), increasing the probability of CW rotation |
| **CheZ** | Phosphatase that accelerates CheY-P dephosphorylation to a sub-second lifetime. CheZ is recruited to receptor arrays by the short form of CheA |
| **CheR** | Constitutive S-adenosylmethionine (SAM)-dependent methyltransferase that adds methyl groups to specific receptor glutamates |
| **CheB** | Methylesterase (and deamidase) that removes methyl groups and converts specific glutamines to glutamates. It is activated by phosphorylation by CheA |

#### Receptors

| Receptor | Main stimuli | Notes |
| --- | --- | --- |
| **Tar** | Aspartate (directly); maltose (via maltose-binding protein); repellents such as Ni²⁺ and Co²⁺ | Abundant, high-copy receptor |
| **Tsr** | Serine (directly); repellents such as weak acids; contributes to pH and temperature sensing | Abundant, high-copy receptor |
| **Trg** | Ribose and galactose (via periplasmic binding proteins) | Lower copy number |
| **Tap** | Dipeptides (via a dipeptide-binding protein) | Lower copy number |
| **Aer** | Oxygen, redox state, cellular energy (via a flavin cofactor in a PAS domain) | Cytoplasmic sensing domain, membrane-associated; mediates **energy taxis** |

Sugars transported by the **phosphotransferase system (PTS)** can also trigger chemotaxis through receptor-independent coupling to the pathway.

**Receptor architecture:**

- Each receptor is a homodimer with a periplasmic ligand-binding domain, two transmembrane helices, a HAMP domain (a signal-relay module), methylation helices, and a kinase-control signaling domain.
- Ligand binding causes a small piston-like displacement of a transmembrane helix (on the order of a ligand-dependent ångström-scale shift), which is converted into a change in CheA activity.
- Tar and Tsr end in a conserved **NWETF pentapeptide** that tethers CheR and CheB, which allows them to act on neighboring low-abundance receptors (assistance neighborhoods).
- Methylation sites are glutamate residues; some are encoded as glutamine and become substrates after CheB-catalyzed deamidation.
- Receptors assemble with CheW and CheA into **hexagonal arrays** of trimers of dimers (a lattice with roughly 12 nm spacing observed by cryo-electron tomography) concentrated at the cell poles and in lateral clusters.

#### Excitation and Adaptation Logic

1. **Excitation (fast):** binding of an attractant **decreases** CheA kinase activity. CheY-P falls within a fraction of a second, motors favor CCW, and runs lengthen. A decrease in attractant concentration or addition of a repellent **increases** kinase activity and produces tumbles.
2. **Adaptation (slow):** reduced kinase activity lowers CheB-P, so less demethylation occurs. Meanwhile CheR continues to methylate. Increased methylation raises kinase activity back toward the prestimulus level, even though the attractant is still present.
3. **Result:** the steady-state kinase activity, and therefore the tumble frequency, returns to nearly the same baseline regardless of the ambient concentration, which is called **perfect adaptation**. The cell therefore reports *changes* in concentration.

```mermaid
flowchart TD
    L["Attractant binds MCP receptor"] --> S["Receptor array: CheA activity decreases"]
    S --> Y["CheY-P level falls"]
    Y --> M["Motor rotates CCW: run"]
    S --> B["CheB-P level falls"]
    B --> D["Less demethylation"]
    R["CheR methylation continues"] --> ME["Receptor methylation rises"]
    D --> ME
    ME --> A["CheA activity recovers to baseline: adaptation"]
    A --> Y
```

#### Motor Output and Adaptation

- The motor responds to CheY-P in a highly **ultrasensitive** way. Measurements in individual motors report a Hill coefficient of approximately 10 with a half-maximal CheY-P concentration of a few micromolar:

$$B_{CW} = \frac{[Y_p]^{H}}{K_M^{H} + [Y_p]^{H}}, \quad H \approx 10$$

- The motor also **adapts** to sustained CheY-P levels by remodeling the number of FliM subunits in the C ring, which shifts the effective midpoint of the response curve.

---

### Quantitative Models

#### Receptor Cluster Activity and Methylation

A widely used two-state (Monod–Wyman–Changeux-type) model treats a signaling unit of $N$ cooperating receptors as being in an active (kinase-on) or inactive state. The free-energy difference $F$ between states combines methylation and ligand binding:

$$F = N\left[\alpha\,(m_0 - m) + \ln\frac{1 + c/K_I}{1 + c/K_A}\right], \qquad a = \frac{1}{1 + e^{F}}$$

where $a$ is the probability that the unit is active (kinase activity), $m$ the average methylation level, $\alpha$ the free-energy change per methyl group (of order $k_BT$), $c$ the ligand concentration, and $K_I$ and $K_A$ the ligand dissociation constants of the inactive and active states. For an attractant, $K_I < K_A$, so ligand binding stabilizes the inactive state. Because the response depends on the logarithm of concentration, sensitivity is greatest for concentrations between $K_I$ and $K_A$ (peaking near their geometric mean). This logarithmic response underlies **Weber–Fechner-like** behavior: the cell responds to the relative change in concentration (fold-change detection), not the absolute change.

#### Adaptation Dynamics and Perfect Adaptation

If CheR acts preferentially on inactive receptors and CheB acts on active receptors, the methylation level obeys:

$$\frac{dm}{dt} = k_R(1 - a) - k_B\,a$$

At steady state:

$$a^{*} = \frac{k_R}{k_R + k_B}$$

The adapted activity $a^{*}$ is independent of ligand concentration. This is **integral feedback** control: the methylation level integrates the error between the current activity and the set point. The mechanism depends on assumptions (activity-dependent action of CheB and enzyme kinetics that are close to saturated) and is a model of the system, not a complete description of every molecular detail.

Linearizing around $a^*$ gives an exponential recovery with a rate that scales with $(k_R + k_B)\,N\alpha\,a^*(1-a^*)$. When activity is driven near zero by a large stimulus, the methylation rate is limited to about $k_R$, so recovery from a large step is slower than from a small one.

#### Temporal Sensing and Memory

The cell's response to a brief pulse of attractant is **biphasic**: a positive lobe over roughly the first second, followed by a negative lobe lasting several seconds. The cell effectively compares recent signal (excitation) with a lagging average (adaptation), i.e. a temporal derivative.

#### Biased Random Walk and Cell Diffusion

Without a gradient, run-and-tumble swimming produces an effective diffusion coefficient in three dimensions:

$$D = \frac{v^{2}\,\tau}{3\,\bigl(1 - \langle\cos\theta\rangle\bigr)}$$

where $v$ is swimming speed, $\tau$ is mean run duration, and $\langle\cos\theta\rangle$ is the mean cosine of the tumble angle (about 0.3). For $v = 20$ µm/s, $\tau = 1$ s, and $\langle\cos\theta\rangle \approx 0.33$, this gives $D \approx 200$ µm²/s, much larger than the diffusion of a passive micron-sized particle.

#### Physical Limits of Sensing

Berg and Purcell (1977) showed that the relative precision of a concentration measurement by a small cell scales as:

$$\frac{\delta c}{c} \sim \frac{1}{\sqrt{D_s\,a\,c\,T}}$$

where $D_s$ is the ligand's diffusion coefficient, $a$ the cell (or receptor cluster) size, $c$ the concentration, and $T$ the averaging time. Averaging over a few seconds while swimming across tens of micrometers provides much better signal than comparing two points a micrometer apart.

#### Population-Level Model (Keller–Segel)

For cell density $\rho(\mathbf{x},t)$ in a concentration field $c(\mathbf{x},t)$:

$$\frac{\partial \rho}{\partial t} = \nabla\cdot\bigl(D_\rho\,\nabla\rho\bigr) - \nabla\cdot\bigl(\rho\,\chi(c)\,\nabla c\bigr)$$

where $D_\rho$ is the cell motility (diffusion) coefficient and $\chi(c)$ the chemotactic sensitivity. For logarithmic sensing, $\chi(c) = \chi_0/c$. When cells consume the attractant, this model produces **traveling bands** of bacteria that chase a self-generated gradient (observed by Adler in capillary and column experiments).

---

### Genetics and Regulation

#### Genes and Operons

Chemotaxis genes are embedded in the flagellar regulatory network, which links their expression to flagellar assembly:

- **Class I:** *flhDC* encodes the master regulator FlhD₄C₂. Global inputs (cAMP–CRP, H-NS, stress, temperature) modulate *flhDC*.
- **Class II:** hook–basal body genes, *fliA* (encoding the alternative sigma factor σ²⁸), *flgM* (anti-σ²⁸), and the **mocha** operon (*motA motB cheA cheW*).
- **Class III:** genes needed after hook–basal body completion, including *fliC* (flagellin) and the **meche** operon (*tar tap cheR cheB cheY cheZ*), as well as *tsr*. Class III expression requires free σ²⁸. FlgM is exported through the completed hook–basal body, which acts as a checkpoint coupling chemotaxis gene expression to flagellar assembly.

Operon organization and regulation can differ between strains and species.

```mermaid
flowchart TD
    FlhDC["Class I: flhDC master regulator FlhD4C2"] --> C2["Class II: hook-basal body genes, fliA sigma 28, flgM, mocha operon motA motB cheA cheW"]
    C2 --> HBB["Hook-basal body assembly completes"]
    HBB -->|"FlgM exported"| Sig["Free sigma 28 FliA"]
    Sig --> C3["Class III: fliC flagellin, meche operon tar tap cheR cheB cheY cheZ, tsr"]
    G["Global inputs: cAMP-CRP, H-NS, stress, temperature"] -.-> FlhDC
```

#### Mutant Phenotypes in *E. coli*

| Mutation | Typical swimming phenotype | Interpretation |
| --- | --- | --- |
| Δ*cheA*, Δ*cheW*, Δ*cheY* | Smooth swimming (no tumbles); non-chemotactic | No CheY-P, motors stay CCW |
| Δ*cheR* | Smooth or tumble-suppressed; non-chemotactic | Receptors unmethylated, low kinase activity |
| Δ*cheB* | Tumbly; non-chemotactic | Receptors hypermethylated, high kinase activity |
| Δ*cheZ* | Tumbly; poorly chemotactic | CheY-P not dephosphorylated efficiently |
| Δ*motA* or Δ*motB* | Non-motile (paralyzed flagella) | No torque generation |
| Δ*fliC* | Non-motile (no filament) | No propeller |
| CheY gain-of-function alleles | Tumbly | Constitutively active response regulator |

Phenotypes are for standard laboratory *E. coli* K-12 strains and may vary with genetic background and growth conditions.

**Example: Epistasis analysis**

Because CheY is required to drive tumbling, a Δ*cheY* Δ*cheZ* double mutant is **smooth swimming**, not tumbly. The Δ*cheY* phenotype is epistatic to Δ*cheZ*, which places CheZ upstream of CheY activity (CheZ acts by modulating CheY-P). This logic can order components of a pathway from the phenotypes of double mutants.

---

### Diversity of Chemotaxis Systems

#### Other Bacterial Strategies

| Organism | Distinctive feature |
| --- | --- |
| ***Bacillus subtilis*** | Attractant binding **increases** CheA activity and CheY-P produces CCW (run) rotation, the opposite of *E. coli*. Adaptation uses methylation and additional proteins (CheC, CheD, CheV) |
| ***Sinorhizobium meliloti*** | Flagella rotate in one direction only; cells modulate rotation speed. Lacks CheZ and uses alternative phosphate sinks (for example, auxiliary CheY proteins and reverse phosphotransfer) |
| ***Rhodobacter sphaeroides*** | A single subpolar flagellum that stops and restarts; reorientation by Brownian motion during stops. Has both membrane-associated and cytoplasmic chemosensory arrays |
| ***Vibrio*** species | Polar flagellum driven by sodium-motive force. Some species use a run–reverse–flick pattern |
| ***Helicobacter pylori*** | Chemotaxis (for example, toward urea and away from acid) supports colonization of the stomach lining |
| ***Pseudomonas aeruginosa*** | Multiple chemosensory systems with distinct outputs, including flagellar chemotaxis, type IV pilus-based twitching (the Pil–Chp system), and regulation of the second messenger **cyclic di-GMP** (a nucleotide signal that promotes sessile, biofilm-associated lifestyles) via the Wsp system |
| ***Myxococcus xanthus*** | The Frz chemosensory system controls reversal frequency during gliding motility |

Chemosensory systems fall into more than a dozen classes, including those controlling flagellar motility, type IV pili, and "alternative cellular functions" (for example, second messenger levels or gene expression).

#### Archaea and Eukaryotes

- ***Halobacterium salinarum*** (archaeon) uses CheA/CheY-like signaling to control the archaellum (an archaeal swimming motor structurally distinct from the bacterial flagellum). Its **phototaxis** uses sensory rhodopsins linked to transducer proteins (a pigment-based sensory pathway feeding the same type of kinase cascade).
- ***Dictyostelium discoideum*** responds to cyclic AMP gradients through G protein-coupled receptors and signaling involving Ras, PI3K, and PTEN, and can detect spatial differences across the cell. This is a different strategy from bacterial temporal sensing.
- **Neutrophils** use related spatial sensing and polarization pathways to follow chemoattractant gradients.
- **Yeast** (*Saccharomyces cerevisiae*) grow toward mating partners along pheromone gradients (chemotropism).

---

### Noise, Variability, and Robustness

- **Behavioral variability:** Even genetically identical cells differ in tumble bias. Slow fluctuations in pathway activity (for example, CheY-P levels) produce cell-to-cell differences and temporal fluctuations in individual cells.
- **Expression noise:** Variation in the levels of Che proteins affects the pathway's output, but the adaptation set point is robust to this variation because it depends on rate ratios and feedback.
- **Trade-offs:** Phenotypic diversity may let a population hedge between exploiting a local gradient and exploring [Inference, supported by theoretical and experimental studies but dependent on conditions].
- **Dynamic range:** *E. coli* can respond to attractant concentrations over several orders of magnitude (approximately nanomolar to millimolar for some ligands), with adaptation extending the working range [approximate and ligand-dependent].

---

### Ecological and Applied Significance

- **Nutrient foraging:** Marine bacteria follow gradients of phytoplankton exudates and other organic patches. Chemotaxis toward dimethylsulfoniopropionate (DMSP) has been documented in marine microbial communities.
- **Host colonization and pathogenesis:** Chemotaxis directs bacteria toward host-derived signals and tissues. Chemotaxis mutants are attenuated in some animal models, though the effect varies with species and infection route.
- **Plant–microbe interaction:** Root exudates attract beneficial and pathogenic bacteria (for example, rhizobia, *Azospirillum*, and *Pseudomonas* species).
- **Aerotaxis and magnetotaxis:** *Magnetospirillum* species align with magnetic field lines through magnetosomes (intracellular magnetic nanocrystals) and use aerotaxis along the field to find a preferred oxygen level.
- **Bioremediation:** Bacteria can be attracted to pollutants such as naphthalene, improving contact with degradable contaminants.
- **Biotechnology:** Chemotaxis assays inform biosensor design, microfluidic separation, and research on motile biohybrid micro-devices and engineered tumor-targeting bacteria [research-stage applications].

---

### Experimental Methods

| Method | Principle | Readout |
| --- | --- | --- |
| **Capillary assay** | A capillary with test chemical is inserted into a cell suspension | Cells accumulating in the capillary (colony counts) |
| **Soft agar swarm plate** | Motile cells spread through low-concentration agar (about 0.25–0.35%), consuming nutrients and generating gradients | Swarm ring diameter and shape |
| **Tethered cell assay** | A single flagellum is attached to glass and the cell body rotates | Fraction of time rotating CW vs CCW (bias) |
| **Bead assay** | A bead is attached to a flagellar stub | Rotation speed and switching of individual motors |
| **3D or 2D cell tracking** | Microscopy tracks individual swimming cells | Run lengths, tumble frequency, turning angles, drift velocity |
| **FRET** | CheY and CheZ fused to a fluorescent protein pair report pathway activity (the interaction depends on CheY-P) | Real-time kinase activity in populations or single cells |
| **Microfluidic gradient devices** | Stable, defined gradients in channels | Population distributions and single-cell responses |
| **Methylation analysis** | Radioactive methyl labeling or immunoblotting, with separation of receptor methylation states by SDS-PAGE | Receptor methylation levels |

**Example: Soft agar swarm assay**

1. Prepare tryptone-based or minimal medium with 0.25–0.3% agar, and a defined carbon source if testing a specific attractant. Pour plates and let them set.
2. Spot 2–5 µL of a late exponential culture onto the center of each plate (stab or spot without disturbing the agar).
3. Incubate (for example, at 30–37 °C) for 6–12 h, and measure the diameter of the expanding colony or rings.
4. Include controls: wild type, a non-chemotactic motile mutant (for example, Δ*cheA*), and a non-motile mutant (for example, Δ*motA*).

**Output (interpretation):**

| Strain | Expected outcome |
| --- | --- |
| Wild type | Large expanding rings; chemotaxis toward locally consumed nutrients |
| Δ*cheA* (or another non-chemotactic motile mutant) | Small, diffuse spread (motile but cannot climb gradients) |
| Δ*motA* (non-motile) | Compact colony, no spread |

**Pitfalls:**

- Swarm diameter depends on growth rate as well as chemotaxis, so compare with controls and consider capillary or tracking assays to isolate chemotaxis.
- Agar concentration, medium, temperature, and strain background strongly influence results.
- For tracking or tethering, use a motility buffer lacking a carbon source to avoid confounding stimuli, and verify motor function.
- FRET experiments require careful calibration of fluorescent protein expression and photobleaching.

---

### Computational Example

The following Python script implements the receptor-activity and methylation model and a run-and-tumble population simulation in a one-dimensional exponential gradient. The parameters are illustrative, not fitted to any strain, and results depend on parameter choices and random seeds.

```python
import numpy as np

# ---------- Model parameters (illustrative) ----------
Nc      = 6.0          # receptors cooperating in a signaling unit
alpha   = 1.7          # free-energy change per methyl group (kBT)
KI, KA  = 0.02, 0.5    # ligand dissociation constants, inactive / active (mM)
kR, kB  = 0.03, 0.07   # methylation / demethylation rate constants (1/s)
a0      = kR / (kR + kB)   # adapted kinase activity (0.3)
lam0, H = 1.0, 10.0    # baseline tumble rate (1/s), motor steepness
v       = 20.0         # swimming speed (um/s)

def L(c):
    return np.log((1 + c / KI) / (1 + c / KA))

def activity(m, c):
    F = Nc * (-alpha * m + L(c))
    return 1.0 / (1.0 + np.exp(F))

def adapted_m(c):
    F_star = np.log((1 - a0) / a0)
    return (L(c) - F_star / Nc) / alpha

# ---------- Part 1: step response of one receptor unit ----------
def step_response(c1, c2, kR_, kB_, t_end=60.0, dt=0.01):
    m = adapted_m(c1)
    out, t = {}, 0.0
    checkpoints = [0, 1, 2, 5, 10, 20, 40, 60]
    out[-1] = activity(m, c1)
    while t <= t_end + 1e-9:
        a = activity(m, c2)
        if any(abs(t - cp) < dt / 2 for cp in checkpoints):
            out[round(t)] = a
        m += (kR_ * (1 - a) - kB_ * a) * dt
        t += dt
    return out

print("Step response (activity a; adapted level = %.3f)" % a0)
for c1, c2 in [(0.05, 0.10), (0.05, 0.50)]:
    r = step_response(c1, c2, kR, kB)
    print(f" {c1}->{c2} mM, adapting:", {k: round(float(x), 3) for k, x in r.items()})
r = step_response(0.05, 0.10, 0.0, 0.0)
print(" 0.05->0.10 mM, no adaptation:", {k: round(float(x), 3) for k, x in r.items()})

# ---------- Part 2: run-and-tumble in a 1D exponential gradient ----------
def simulate(ell, n_cells=2000, T=600.0, dt=0.05, seed=1, Lbox=3000.0, c_mid=0.05):
    rng = np.random.default_rng(seed)
    x = np.full(n_cells, Lbox / 2)
    d = rng.choice([-1.0, 1.0], n_cells)
    def conc(xx):
        if ell is None:
            return np.full_like(xx, c_mid)
        return c_mid * np.exp((xx - Lbox / 2) / ell)
    m = adapted_m(conc(x))
    rec = {}
    for s in range(int(T / dt) + 1):
        t = s * dt
        if s % int(60 / dt) == 0:
            rec[int(t)] = x.mean() - Lbox / 2
        c = conc(x)
        a = activity(m, c)
        m += (kR * (1 - a) - kB * a) * dt
        lam = np.minimum(lam0 * (a / a0) ** H, 20.0)   # tumble rate
        tumble = rng.random(n_cells) < lam * dt
        d = np.where(tumble, rng.choice([-1.0, 1.0], n_cells), d)
        x += v * d * dt
        x = np.where(x < 0, -x, x)                      # reflecting walls
        x = np.where(x > Lbox, 2 * Lbox - x, x)
    return rec

ctrl = simulate(None)
grad = simulate(1500.0)
print("\nMean displacement from start (um) vs time (s)")
print(" t(s)   no gradient   gradient (ell = 1500 um)")
for t in sorted(ctrl):
    print(f" {t:4d}   {ctrl[t]:9.1f}   {grad[t]:9.1f}")
```

**Output**

Representative results from one run (numerical values may vary with library version and random seed):

```text
Step response (activity a; adapted level = 0.300)
 0.05->0.1 mM, adapting:  {-1: 0.3, 0: 0.028, 1: 0.036, 2: 0.046, 5: 0.09, 10: 0.185, 20: 0.283, 40: 0.3, 60: 0.3}
 0.05->0.5 mM, adapting:  {-1: 0.3, 0: 0.0, 1: 0.0, 2: 0.0, 5: 0.0, 10: 0.002, 20: 0.036, 40: 0.286, 60: 0.3}
 0.05->0.10 mM, no adaptation: {-1: 0.3, 0: 0.028, 1: 0.028, 2: 0.028, 5: 0.028, 10: 0.028, 20: 0.028, 40: 0.028, 60: 0.028}

Mean displacement from start (um) vs time (s)
 t(s)   no gradient   gradient (ell = 1500 um)
    0         0.0         0.0
   60        -8.7       413.9
  120       -19.1       874.5
  180       -12.7      1204.9
  240        -3.7      1359.5
  300         3.0      1419.2
  360         5.3      1436.4
  420        -0.1      1441.9
  480         5.7      1439.9
  540         2.5      1442.1
  600        -1.2      1444.5
```

**Interpretation:**

- **Excitation:** A step increase in attractant drops activity from 0.3 to about 0.03 almost instantly, which would suppress tumbling.
- **Perfect adaptation:** With feedback, activity recovers to exactly the adapted value (0.3) regardless of the final concentration. Without adaptation (rates set to zero), activity stays suppressed.
- **Adaptation time depends on stimulus size:** The larger (10-fold) step takes longer to recover because, when activity is near zero, the methylation rate is limited to $k_R$ (saturated enzyme kinetics).
- **Population drift:** In the gradient, the cloud of cells moves up the gradient at an initial speed of roughly 7 µm/s (about 414 µm in the first 60 s), while the no-gradient control shows no net displacement. The mean displacement levels off near +1450 µm because the cells accumulate against the reflecting upper boundary of the simulated domain. The drift speed in this illustrative model is large because the motor steepness ($H = 10$) and the receptor parameters were chosen for clarity, not fitted to measured values.

**Suggested experiments with the model:** reduce $H$ to see weaker chemotaxis, increase $k_R + k_B$ to speed adaptation (and observe the loss of memory), and use a shallower gradient (larger $\ell$) to approach the sensitivity limit.

---

### Common Misconceptions

- **"Bacteria sense a spatial gradient across their body."** *E. coli* measures concentration changes over time while swimming; spatial differences across a micrometer-sized cell are too small to detect reliably.
- **"Attractants cause cells to swim faster."** Chemotaxis in *E. coli* changes the **tumbling frequency**, not swimming speed. Speed changes would be chemokinesis.
- **"All bacteria run and tumble like *E. coli*."** Other species use reversals, stops, flicks, or speed modulation, and the signaling logic (for example, the effect of attractant on CheA) can be inverted.
- **"Adaptation means the cell stops responding."** Cells adapt to the *level* of a stimulus but continue to respond to further *changes*, which is what allows climbing a gradient over many orders of magnitude.
- **"The CheY-P level alone encodes concentration."** CheY-P reports the recent *rate of change*, and its steady-state level is nearly independent of ambient concentration.

---

**Key Points**

- Chemotaxis in *E. coli* uses temporal sensing, with a fast kinase-inhibition response to attractants and a slow methylation-based adaptation that resets the signal.
- The pathway comprises receptors (MCPs), CheW, CheA, CheY, CheZ, CheR, and CheB, whose genes are coordinated with flagellar assembly.
- Receptor arrays provide cooperativity and amplification; the motor adds a second ultrasensitive step.
- Models based on receptor free energy and integral feedback explain precise adaptation, logarithmic sensing, and fold-change detection.
- Chemotaxis systems are diverse across bacteria, archaea, and eukaryotes, and homologous chemosensory systems regulate pili, gliding, and second messengers.

**Conclusion**

Chemotaxis is a compact sensory-motor system in which a cell integrates chemical information over time, amplifies small signals, adapts to the ambient background, and steers by adjusting the probability of reorientation. Its molecular simplicity and quantitative tractability make it a model for signal transduction, systems biology, and the physics of sensing, while its ecological roles span nutrient foraging, symbiosis, and pathogenesis.

**Related Topics**

- Bacterial flagellar assembly and the type III export apparatus
- Two-component signal transduction systems
- Cyclic di-GMP signaling and biofilm regulation
- Type IV pili and twitching motility
- Gliding motility in *Myxococcus xanthus*
- Aerotaxis, energy taxis, and magnetotaxis
- Archaeal motility and phototaxis (archaellum and sensory rhodopsins)
- Eukaryotic chemotaxis (*Dictyostelium* and neutrophils)
- Biological noise and phenotypic heterogeneity
- Microfluidic and single-cell tracking methods
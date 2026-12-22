## Bacterial Growth and Binary Fission


### Overview

In microbiology, **growth** means an increase in cell *number* (population growth), not just an increase in the size of one cell. Most bacteria and many archaea reproduce asexually by **binary fission**: a cell elongates, replicates and segregates its chromosome, builds a division septum at midcell, and splits into two genetically near-identical daughter cells.

Because each division doubles the population, growth is **exponential** while resources are not limiting. Under favorable conditions this makes bacteria some of the fastest-reproducing organisms known.

**Key Points**

- Binary fission couples three coordinated processes: DNA replication, chromosome segregation, and cytokinesis (septum formation and cell separation).
- The tubulin homolog **FtsZ** forms the Z-ring, the scaffold of the divisome (the division machinery) in most bacteria.
- Population growth in batch culture follows four classical phases: lag, exponential (log), stationary, and death.
- Generation time ($g$) and specific growth rate ($\mu$) are related by $g = \ln 2/\mu$.
- Cell size is maintained by control mechanisms, most often described as an "adder" (a constant size increment between birth and division).
- Not all prokaryotes divide by FtsZ-based binary fission. Examples include budding, multiple fission, sporulation septation, and the ESCRT-III-like Cdv system in some archaea.

---

### The Bacterial Cell Cycle

#### B, C and D Periods (Cooper–Helmstetter Model)

The bacterial cell cycle is described by three intervals:

| Period | Definition | Typical *E. coli* value (rich medium, 37 °C) |
| --- | --- | --- |
| **B** | Birth to initiation of chromosome replication | Variable; can be zero or negative-equivalent in fast growth |
| **C** | Duration of chromosome replication (initiation to termination) | ~40 min |
| **D** | Termination of replication to cell division | ~20 min |

The C period is roughly consistent with the replication machinery. The *E. coli* chromosome is about 4.6 Mb, and each replisome moves at roughly 1000 nt/s at 37 °C. With two forks traveling in opposite directions from the single origin (*oriC*):

$$C \approx \frac{4.6\times10^{6}\ \text{bp}}{2 \times 1000\ \text{bp/s}} = 2300\ \text{s} \approx 38\ \text{min}$$

When the doubling time $\tau$ is shorter than $C+D$, the cell starts new rounds of replication before the previous round finishes. This is called **multifork replication**, and fast-growing cells carry several overlapping replication forks and multiple origins. A newborn cell is then born with partially replicated DNA.

The average DNA content per cell, in genome equivalents, is given by the Cooper–Helmstetter relation:

$$\bar{G} = \frac{\tau}{C\ln 2}\left(2^{(C+D)/\tau} - 2^{D/\tau}\right)$$

The average cell mass in balanced growth also depends on the growth rate (the Schaechter–Maaløe–Kjeldgaard relationship):

$$\langle m \rangle = m_0\, 2^{(C+D)/\tau}$$

where $m_0$ is a constant related to the mass per origin at replication initiation. Mass per cell therefore increases exponentially with growth rate, so cells grown in rich medium are larger than cells in poor medium.

#### Replication Initiation

- **DnaA** (an AAA+ ATPase) binds DnaA boxes at *oriC* in its ATP-bound form, oligomerizes, and unwinds the DNA unwinding element (DUE). It then recruits the helicase loader (DnaC in *E. coli*) and the replicative helicase DnaB.
- Initiation is tightly controlled so that each origin fires once per cell cycle. Regulatory mechanisms in *E. coli* include:
  - **SeqA** sequestering newly replicated, hemimethylated origin DNA.
  - **RIDA** (regulatory inactivation of DnaA), mediated by Hda, which stimulates DnaA-ATP hydrolysis.
  - **DARS** sites, which regenerate active DnaA-ATP, and the *datA* locus, which titrates and inactivates DnaA.
- Initiation tracks cell mass: initiation occurs at an approximately constant mass per origin across growth rates (Donachie's initiation mass concept).

#### Chromosome Segregation

- Newly replicated origins move to opposite cell halves while the replication forks are still progressing.
- **ParABS** systems, present in many bacteria (for example *Bacillus subtilis*, *Caulobacter crescentus*, and *Vibrio cholerae* chromosome I), use a ParA ATPase gradient to move ParB-bound *parS* centromere-like sites.
- **SMC–ScpAB** (*B. subtilis*) and **MukBEF** (*E. coli*) are condensin-like complexes that organize and compact the chromosome.
- In *E. coli*, **MatP** binds *matS* sites in the terminus (Ter) macrodomain and links it to the divisome.
- **FtsK** is a DNA translocase at the septum. It pumps trailing DNA out of the closing septum, guided by KOPS sequences. Together with the recombinases **XerC/XerD** acting at the *dif* site, it resolves chromosome dimers formed by homologous recombination, so that both daughters receive an intact chromosome.

---

### Cytokinesis: The Divisome

#### FtsZ and the Z-Ring

**FtsZ** is a GTPase and tubulin homolog. In its GTP-bound state it polymerizes into protofilaments that cluster into a dynamic ring (the **Z-ring**) at the future division site at midcell. The cell contains several thousand FtsZ molecules, depending on strain and growth conditions.

- FtsZ filaments **treadmill** (subunits are added at one end and lost at the other). This movement guides the circumferential motion of septal peptidoglycan synthases rather than acting as a "contractile ring" that squeezes the cell.
- The Z-ring is anchored to the inner membrane by **FtsA** (an actin-like protein) and, in many Gram-negatives, **ZipA**.
- **ZapA–ZapD** (Z-associated proteins) bundle and stabilize filaments.

#### Divisome Assembly

In *E. coli* the divisome is built in two broad stages, involving dozens of proteins:

| Stage | Components | Role |
| --- | --- | --- |
| Early | FtsZ, FtsA, ZipA, ZapA–D | Form and stabilize the Z-ring and its membrane anchor |
| Late | FtsK, FtsQ–FtsL–FtsB (FtsQLB) complex, FtsW, FtsI (PBP3), FtsN | Recruit and regulate septal peptidoglycan synthesis; coordinate chromosome clearance |
| Regulators | FtsEX, EnvC, NlpD, amidases (AmiA/B/C) | Control cell-wall splitting at the septum |

**FtsN** arrives late and acts as a trigger. It signals through FtsA and FtsQLB to activate the septal peptidoglycan synthase pair **FtsW** (a SEDS glycosyltransferase) and **FtsI/PBP3** (a transpeptidase), starting septal constriction.

#### Positioning the Division Site

Cells avoid division near the poles or over an unsegregated nucleoid using several systems:

- **Min system** (*E. coli*): MinC inhibits FtsZ polymerization. MinD (an ATPase) binds the membrane and recruits MinC, and MinE triggers MinD release. Together these cause a pole-to-pole oscillation (period on the order of one to two minutes) that gives a time-averaged concentration of MinC that is lowest at midcell.
- **Static Min variants** (*B. subtilis*): MinCD are recruited to the poles by DivIVA/MinJ rather than oscillating.
- **Nucleoid occlusion**: **SlmA** (*E. coli*) and **Noc** (*B. subtilis*) bind specific DNA sequences and inhibit FtsZ assembly over the nucleoid.
- **SOS-induced SulA**: DNA damage induces SulA, which inhibits FtsZ polymerization and causes filamentation until repair is complete.

#### Septal Peptidoglycan Synthesis and Daughter Cell Separation

1. The septal synthase complex (FtsW–FtsI, with PBP1b and its activators) inserts new peptidoglycan inward at the division site.
2. In Gram-negative bacteria, constriction must also coordinate the outer membrane, which is aided by the **Tol-Pal** system.
3. Peptidoglycan **amidases** (activated by EnvC via FtsEX, and by NlpD) split the shared septal wall, separating the two daughter cells.
4. If separation fails, cells stay attached as **chains** (for example in many streptococci and *Bacillus* species) or as filaments.

Gram-positive species typically build a thick septum before splitting it. In *Staphylococcus aureus*, the pre-built septum has been reported to split rapidly at the end of the cycle.

---

### Process Diagrams

```mermaid
flowchart TD
    A["Newborn cell: one chromosome, DnaA-ATP accumulates"] --> B["Initiation at oriC: helicase loading"]
    B --> C["Bidirectional replication: C period"]
    C --> D["Origin segregation: ParABS / SMC / MukBEF"]
    D --> E["Z-ring assembly at midcell: Min and nucleoid occlusion"]
    E --> F["Divisome maturation: FtsN triggers FtsW-FtsI"]
    F --> G["Termination and dimer resolution: FtsK + XerCD at dif"]
    G --> H["Septal constriction and wall splitting by amidases"]
    H --> I["Two daughter cells"]
    I --> A
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Stages of Binary Fission (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Stages of Binary Fission (svg_diagram)</text>
<g stroke="#2b6cb0" stroke-width="2" fill="#ebf4ff">
<rect x="30" y="80" width="120" height="60" rx="30" />
<rect x="200" y="75" width="160" height="70" rx="35" />
<rect x="410" y="75" width="160" height="70" rx="35" />
<rect x="620" y="75" width="60" height="70" rx="30" />
<rect x="690" y="75" width="60" height="70" rx="30" />
</g>
<path d="M60 110 C80 90 100 130 120 110" stroke="#c05621" stroke-width="3" fill="none" />
<path d="M230 100 C250 85 260 125 280 110" stroke="#c05621" stroke-width="3" fill="none" />
<path d="M290 110 C310 95 320 125 335 110" stroke="#c05621" stroke-width="3" fill="none" />
<path d="M435 100 C450 90 460 125 475 110" stroke="#c05621" stroke-width="3" fill="none" />
<path d="M505 110 C520 95 530 125 545 110" stroke="#c05621" stroke-width="3" fill="none" />
<line x1="490" y1="77" x2="490" y2="143" stroke="#2f855a" stroke-width="4" stroke-dasharray="6 4" />
<line x1="280" y1="77" x2="280" y2="143" stroke="#2f855a" stroke-width="2" stroke-dasharray="2 4" />
<path d="M645 110 C650 95 660 125 668 110" stroke="#c05621" stroke-width="3" fill="none" />
<path d="M715 110 C720 95 730 125 738 110" stroke="#c05621" stroke-width="3" fill="none" />
<g font-family="sans-serif" font-size="12" fill="#222" text-anchor="middle">
<text x="90" y="170">1. Newborn cell</text>
<text x="90" y="186">single chromosome</text>
<text x="280" y="170">2. Elongation</text>
<text x="280" y="186">replication + origin segregation</text>
<text x="490" y="170">3. Z-ring + septum</text>
<text x="490" y="186">constriction at midcell</text>
<text x="685" y="170">4. Two daughter cells</text>
<text x="685" y="186">after wall splitting</text>
</g>
<g stroke="#555" stroke-width="2" fill="#555">
<line x1="155" y1="110" x2="195" y2="110" />
<line x1="365" y1="110" x2="405" y2="110" />
<line x1="575" y1="110" x2="615" y2="110" />
</g>
<g font-family="sans-serif" font-size="11" fill="#444">
<text x="30" y="240">Orange curves: nucleoid DNA. Green dashed line: Z-ring / septum.</text>
<text x="30" y="258">Gram-negative cells also constrict the outer membrane (Tol-Pal) during step 3.</text>
</g>
</svg>

---

### Growth Kinetics

#### Exponential Growth Equations

If a population starts with $N_0$ cells and undergoes $n$ generations without death, then:

$$N_t = N_0 \cdot 2^{n}, \qquad n = \frac{t}{g}$$

Taking logarithms:

$$n = \frac{\log_{10}N_t - \log_{10}N_0}{\log_{10}2} \approx \frac{\log_{10}N_t - \log_{10}N_0}{0.301}$$

The **generation time (doubling time)** is $g = t/n$. In continuous form:

$$N_t = N_0\, e^{\mu t}, \qquad \mu = \frac{\ln N_t - \ln N_0}{t}, \qquad g = \frac{\ln 2}{\mu}$$

where $\mu$ is the **specific growth rate** (units of time⁻¹). Plotting $\ln N$ against time during exponential growth gives a straight line of slope $\mu$.

#### Substrate-Limited Growth (Monod Equation)

The Monod equation describes how the growth rate depends on a single limiting nutrient concentration $S$:

$$\mu = \mu_{max}\frac{S}{K_s + S}$$

where $\mu_{max}$ is the maximum specific growth rate and $K_s$ is the half-saturation constant (the $S$ at which $\mu = \mu_{max}/2$). The **yield coefficient** is:

$$Y_{X/S} = \frac{\Delta X}{\Delta S}$$

the biomass formed per unit substrate consumed.

#### Continuous Culture (Chemostat)

A chemostat is fed medium at flow rate $F$ into a vessel of volume $V$, giving a dilution rate $D = F/V$. Biomass obeys:

$$\frac{dX}{dt} = (\mu - D)X$$

At steady state $\mu = D$, so the experimenter sets the growth rate through the dilution rate. The steady-state limiting substrate concentration is:

$$\bar{S} = \frac{K_s D}{\mu_{max} - D}$$

If $D$ exceeds the critical value $D_{crit} = \mu_{max}S_0/(K_s + S_0)$, where $S_0$ is the inflowing substrate concentration, cells are washed out.

#### Logistic Model

For a population approaching a carrying capacity $K$:

$$\frac{dN}{dt} = rN\left(1 - \frac{N}{K}\right)$$

This is a simple descriptive model for the transition from exponential to stationary phase. Real batch cultures often deviate from it (for example through diauxie or lag).

#### Representative Generation Times

These are approximate and depend strongly on strain, medium, and temperature.

| Organism | Approximate generation time (favorable conditions) |
| --- | --- |
| *Vibrio natriegens* | ~10 min |
| *Escherichia coli* | ~20 min (rich medium, 37 °C) |
| *Bacillus subtilis* | ~20–30 min |
| *Staphylococcus aureus* | ~30 min |
| *Mycobacterium tuberculosis* | ~15–24 h |
| *Treponema pallidum* | ~30 h or longer (in vivo estimates) |

---

### Phases of the Batch Growth Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Bacterial Batch Growth Curve (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222">Bacterial Batch Growth Curve (svg_diagram)</text>
<line x1="70" y1="320" x2="600" y2="320" stroke="#333" stroke-width="2" />
<line x1="70" y1="50" x2="70" y2="320" stroke="#333" stroke-width="2" />
<text x="335" y="355" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222">Time</text>
<text x="20" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222" transform="rotate(-90 20 185)">log10 viable cells</text>
<path d="M70 285 C120 285 150 283 185 275 C230 215 270 130 310 95 C340 80 400 78 440 80 C480 85 520 120 590 190" fill="none" stroke="#2b6cb0" stroke-width="4" />
<g stroke="#999" stroke-width="1" stroke-dasharray="4 4">
<line x1="185" y1="50" x2="185" y2="320" />
<line x1="310" y1="50" x2="310" y2="320" />
<line x1="440" y1="50" x2="440" y2="320" />
</g>
<g font-family="sans-serif" font-size="13" fill="#222" text-anchor="middle">
<text x="127" y="65">Lag</text>
<text x="247" y="65">Exponential</text>
<text x="375" y="65">Stationary</text>
<text x="520" y="65">Death</text>
</g>
<g font-family="sans-serif" font-size="11" fill="#555" text-anchor="middle">
<text x="127" y="80">adaptation</text>
<text x="247" y="80">balanced growth</text>
<text x="375" y="80">growth = death</text>
<text x="520" y="80">net loss of viability</text>
</g>
</svg>

| Phase | Characteristics | Underlying biology |
| --- | --- | --- |
| **Lag** | No net increase in cell number; cells may increase in size | Adaptation to new medium; synthesis of enzymes, ribosomes, and cofactors; repair of damage. Length depends on the previous growth state and the new medium. |
| **Exponential (log)** | Constant $\mu$; $\ln N$ is linear in time | Balanced growth; cell composition is approximately constant; cells are most uniform and most susceptible to many antibiotics |
| **Stationary** | Net growth ceases; viable count plateaus | Nutrient limitation, waste accumulation, or crowding. Stress regulators engage (for example RpoS/σˢ in *E. coli*, the ppGpp stringent response), and cells shrink and become more stress-resistant. Quorum sensing can influence physiology. |
| **Death/decline** | Viable count falls, often exponentially | Loss of viability from starvation and toxic products; autolysis may occur. A subpopulation often survives for long periods (long-term stationary phase, where mutants with a growth advantage in stationary phase can emerge). |

**Diauxic growth** occurs when two carbon sources are present. Cells consume the preferred sugar first (for example glucose), then pause during a secondary lag while enzymes for the second sugar (for example lactose) are induced. This is mediated in part by catabolite repression (cAMP–CRP).

**Persisters and VBNC cells**: A small fraction of cells can enter a transient, non-growing state that tolerates antibiotics (persisters). Some species can enter a "viable but non-culturable" state in which they are metabolically active but do not form colonies on standard media.

---

### Cell Size Homeostasis and Growth Laws

- **Adder model**: In single-cell studies of species such as *E. coli* and *B. subtilis*, cells add a roughly constant length $\Delta$ between birth and division, regardless of their birth size:

  $$L_d = L_b + \Delta$$

  Cells born small add the same absolute amount as cells born large, so size deviations are corrected within a few generations. The adder behavior can arise from, for example, accumulation of a division-initiator protein. Variants and exceptions have been reported in other species and conditions.
- **Bacterial growth laws**: The ribosomal protein mass fraction increases linearly with growth rate in nutrient-limited growth:

  $$\phi_R = \phi_0 + \frac{\mu}{\kappa_t}$$

  where $\phi_0$ is a growth-rate-independent offset and $\kappa_t$ is the translational capacity. Faster growth requires proportionally more ribosomes.

---

### Environmental Factors Affecting Growth

| Factor | Categories / effect |
| --- | --- |
| **Temperature** | Psychrophiles (low optimum), mesophiles (moderate, ~20–45 °C), thermophiles, hyperthermophiles. Each organism has cardinal temperatures: minimum, optimum, maximum. |
| **pH** | Neutrophiles, acidophiles, alkaliphiles; internal pH is usually kept near neutral by proton pumping and buffering. |
| **Oxygen** | Obligate aerobes, obligate anaerobes, facultative anaerobes, aerotolerant anaerobes, microaerophiles. Differences reflect the capacity to use O₂ and detoxify reactive oxygen species (catalase, superoxide dismutase). |
| **Water activity / osmolarity** | Halotolerant and halophilic organisms accumulate compatible solutes or salts to balance osmotic pressure. |
| **Nutrients** | Carbon, nitrogen, phosphorus, sulfur, trace metals (for example iron), and growth factors. Limitation of any one slows growth. |
| **Pressure** | Barophiles/piezophiles grow optimally at high hydrostatic pressure. |

---

### Measuring Bacterial Growth

| Method | Measures | Notes |
| --- | --- | --- |
| **Viable plate count (CFU)** | Culturable cells | Serial dilution and plating; count plates with roughly 30–300 colonies. Chains or clumps give one colony from many cells. |
| **Optical density (OD₆₀₀)** | Turbidity (total biomass, live and dead) | Fast and non-destructive. Linear only at low density; calibrate against counts for each organism and instrument. For *E. coli*, an OD₆₀₀ of 1 is often cited as on the order of $10^{8}$–$10^{9}$ cells/mL, but this varies. |
| **Direct microscopic count** | Total cells | Counting chamber (for example Petroff–Hausser); does not distinguish live from dead without stains. |
| **Flow cytometry** | Cell number, size, viability stains | High throughput, single-cell resolution. |
| **Most probable number (MPN)** | Statistical estimate of viable cells | Useful for samples with low density or in liquid media. |
| **Dry weight / protein assay** | Biomass | Reflects mass rather than number. |
| **qPCR / metabolic assays** | DNA copies or activity (for example ATP) | Indirect proxies for growth. |

**Worked dilution calculation**: Suppose 0.1 mL of a $10^{-6}$ dilution is plated and 168 colonies are counted:

$$\text{CFU/mL} = \frac{168}{(10^{-6})(0.1\ \text{mL})} = 1.68\times10^{9}\ \text{CFU/mL}$$



---

### Variations on Binary Fission

| Organism / group | Division mode |
| --- | --- |
| *Staphylococcus* | Division in successive, roughly perpendicular planes, producing grape-like clusters |
| *Streptococcus* | Ovococci dividing in one plane with incomplete separation, giving chains; division involves both septal and peripheral peptidoglycan synthesis. *S. pneumoniae* uses MapZ to help position the Z-ring. |
| *Mycobacterium* | Elongation at the poles (polar growth) with frequently asymmetric growth and division |
| *Caulobacter crescentus* | Asymmetric division yielding a stalked cell and a motile swarmer cell with different fates; a model for cell cycle control by CtrA |
| *Bacillus subtilis* sporulation | Asymmetric (polar) septum forms the forespore and mother cell |
| *Streptomyces* | Vegetative growth by tip extension of hyphae; developmental septation of aerial hyphae into spores using FtsZ ladders |
| *Bdellovibrio* | Grows as a filament inside prey, then divides by multiple (non-binary) septation into several progeny |
| *Hyphomicrobium* and Planctomycetes | Budding, where a daughter cell grows from a parent |
| *Epulopiscium* (giant bacteria) | Offspring develop inside the mother cell |
| Some bacteria lacking FtsZ (for example Chlamydiae) | Use alternative division mechanisms [Inference: details and generality are still under study] |

---

### Archaeal Cell Division

Archaea reproduce by fission but use different or additional machinery:

- **Euryarchaea** (for example *Haloferax volcanii*, methanogens) largely use **FtsZ** (often two paralogs, FtsZ1 and FtsZ2) and the Z-ring-associated protein SepF.
- **Crenarchaea** (for example *Sulfolobus acidocaldarius*) lack FtsZ and use the **Cdv system**: CdvA binds DNA and membrane, **CdvB** is an ESCRT-III homolog that forms the constricting ring, and **CdvC** is a Vps4-like ATPase. Regulated degradation of CdvB by the proteasome is involved in the final steps.
- *Sulfolobus* has a eukaryote-like cell cycle with distinct G1, S, and G2 phases, and uses multiple replication origins. This contrasts with the single origin of *E. coli*.

---

### Clinical and Applied Relevance

- **β-Lactam antibiotics** inhibit penicillin-binding proteins, including the division-specific transpeptidase FtsI/PBP3. Targeting PBP3 (for example with aztreonam or cephalexin) typically causes filamentation, because cells keep elongating without septating.
- **FtsZ inhibitors** are an active area of antibacterial research (for example benzamide-class compounds such as PC190723 against *S. aureus*).
- **Bacteriostatic vs. bactericidal** drugs differ in whether they stop growth or kill cells; many antibiotics kill best against actively growing cells, so slowly growing or persister cells are often less susceptible.
- **Predictive microbiology** uses growth models (for example Gompertz and Baranyi models) to estimate how quickly foodborne pathogens multiply under given temperature and pH.
- **Industrial fermentation** uses fed-batch or chemostat control to hold cells in exponential growth for product formation.

---

**Example**

Calculate the generation time and specific growth rate of a culture that grows from $2.0\times10^{5}$ cells/mL to $1.6\times10^{8}$ cells/mL in 4 hours of exponential growth. Compute the average DNA content (genome equivalents) per cell from the Cooper–Helmstetter model for $C=40$ min and $D=20$ min at doubling times of 20 min and 60 min.

```python
import math

# --- Part 1: generation time and growth rate ---
N0 = 2.0e5        # cells/mL at start
Nt = 1.6e8        # cells/mL after t minutes
t_min = 240       # minutes

n = math.log2(Nt / N0)            # number of generations
g = t_min / n                     # generation time (min)
mu = math.log(2) / g * 60         # specific growth rate (per hour)

print(f"Generations: {n:.3f}")
print(f"Generation time: {g:.2f} min")
print(f"Specific growth rate: {mu:.3f} per hour")

# --- Part 2: Cooper-Helmstetter average DNA per cell ---
def genome_equivalents(tau, C=40.0, D=20.0):
    return tau / (C * math.log(2)) * (2 ** ((C + D) / tau) - 2 ** (D / tau))

for tau in (20, 60):
    print(f"tau = {tau} min -> {genome_equivalents(tau):.3f} genome equivalents per cell")
```

**Output**



```
Generations: 9.644
Generation time: 24.89 min
Specific growth rate: 1.671 per hour
tau = 20 min -> 4.328 genome equivalents per cell
tau = 60 min -> 1.602 genome equivalents per cell
```

The faster-growing culture (τ = 20 min) carries more than twice as much DNA per cell as the slower-growing one (τ = 60 min), consistent with multifork replication. These numbers are model outputs; measured values vary with strain and conditions.

---

### Common Pitfalls

- **Confusing OD with viability**: turbidity counts dead and live cells alike, and loses linearity at high density.
- **Mixing up units**: $\mu$ is per unit time and uses the natural logarithm, while $g$ is a time. Always use $g=\ln 2/\mu$.
- **Assuming exponential growth everywhere**: lag, diauxie, and nutrient limitation produce deviations; only fit the linear portion of $\ln N$ versus time.
- **Treating generation time as fixed**: it changes with medium, temperature, and physiology.
- **Equating division with binary fission only**: many bacteria and archaea divide by other mechanisms.
- **Colony counts from clumped cells**: chains and aggregates make one CFU out of many cells.

---

**Conclusion**

Bacterial growth is the population-level outcome of a tightly coordinated cell cycle: DnaA-controlled replication initiation, chromosome segregation, FtsZ-based divisome assembly, septal peptidoglycan synthesis, and wall splitting. Mathematically, balanced growth follows exponential kinetics characterized by $\mu$ and $g$, with resource limitation producing the familiar lag, exponential, stationary, and death phases. Understanding these mechanisms and models underlies antibiotic design, fermentation, food safety, and the study of cell-size control. Behavior and numerical values vary by organism, strain, and conditions.

**Related Topics**

- FtsZ structure, polymerization dynamics, and treadmilling
- Peptidoglycan synthesis and SEDS–bPBP enzymes (RodA–PBP2, FtsW–FtsI)
- Bacterial cytoskeleton (MreB, crescentin, ParM)
- DNA replication initiation and the DnaA regulatory network
- Bacterial chromosome organization (SMC, MukBEF, macrodomains)
- Endospore formation and asymmetric division in *Bacillus*
- Cell cycle control in *Caulobacter crescentus* (CtrA)
- Quorum sensing and stationary-phase physiology (RpoS, ppGpp)
- Persister cells, antibiotic tolerance, and resistance
- Chemostats, continuous culture, and Monod kinetics
- Predictive microbiology models (Gompertz, Baranyi)
- Archaeal cell division (Cdv/ESCRT-III) and eukaryotic cell cycle parallels
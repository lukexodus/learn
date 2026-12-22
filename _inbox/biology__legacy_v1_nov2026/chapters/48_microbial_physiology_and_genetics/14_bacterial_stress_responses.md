## Bacterial Stress Responses


**Scope note:** The molecular detail below comes mainly from two model organisms, *Escherichia coli* K-12 (Gram-negative) and *Bacillus subtilis* (Gram-positive). Regulatory wiring, gene names, and response magnitudes vary across species, strains, growth media, and stress intensity. Treat specific mechanisms as organism-dependent unless stated otherwise.

---

### Learning Roadmap and Prerequisites

We need the following building blocks first, because every stress response is built from them. Each has a short refresher.

| Prerequisite | Concise refresher |
| --- | --- |
| **RNA polymerase (RNAP) and sigma factors** | Bacterial RNAP is a core enzyme (subunits $\alpha_2\beta\beta'\omega$) that can make RNA but cannot find promoters alone. A **sigma factor (σ)** binds the core, forming the **holoenzyme**, and directs it to specific promoter sequences. Different σ factors recognize different promoter sets. Names often encode size, e.g., σ70 is about 70 kDa. |
| **Operon, regulon, stimulon** | An **operon** is a set of genes transcribed together. A **regulon** is all genes controlled by one regulator, even if scattered. A **stimulon** is all genes whose expression changes in response to one stimulus, regardless of regulator. |
| **Repressors and activators** | Transcription factors that bind DNA near promoters to lower or raise transcription. |
| **Two-component system (TCS)** | A sensor **histidine kinase** autophosphorylates on a histidine when it detects a signal, then transfers the phosphate to an aspartate on a **response regulator**, which usually binds DNA. |
| **Chaperones and proteases** | **Chaperones** help proteins fold or refold and prevent aggregation. **Proteases** (e.g., Lon, ClpXP, FtsH) degrade proteins, including regulators, so they set how long a signal lasts. |
| **Small regulatory RNAs (sRNAs)** | Short non-coding RNAs that base-pair with target mRNAs to block or enhance translation or alter mRNA stability, often with the RNA chaperone **Hfq**. |
| **Second messengers / alarmones** | Small intracellular molecules (cAMP, (p)ppGpp, c-di-GMP) that transmit a condition (starvation, surface contact) to many targets at once. |
| **Measuring survival** | Colony-forming units per mL (CFU/mL) estimate viable cells. Survival is often shown as $N/N_0$ or as log reductions. |

**Checkpoint (before continuing):** Can you explain, in your own words, why a cell would want a *different* sigma factor for emergencies rather than simply turning up the normal one? If not, reread the sigma factor row. The answer is the foundation for most of what follows.

---

### Concrete Starting Point: A Heat Shock Experiment

Start with a specific experiment, then extract principles.

**Example:** *E. coli* is grown at 30 °C to mid-exponential phase, then shifted quickly to 42 °C. Newly made proteins are labeled with a radioactive amino acid and separated on a gel.

**Observed result (historically established):** Within minutes, synthesis of a defined set of proteins, the **heat shock proteins (HSPs)**, increases sharply while most other proteins slow. After this burst, synthesis declines toward a new, somewhat higher steady state. This is **adaptation**: the response is transient and self-limiting.

**Questions this raises:**

1. How does the cell *sense* heat? (Not by a thermometer on the membrane. The signal is largely **unfolded proteins** and, in some cases, RNA structure.)
2. How does the signal get to *specific genes*? (Via a **specialized sigma factor**, σ32.)
3. Why does the response *turn itself off*? (**Negative feedback**: the HSPs are chaperones and proteases that remove the signal.)

These three questions (sense, transduce, respond with feedback) organize all bacterial stress responses.

---

### Core Principle: Sense, Transduce, Respond

**Key Points**

- A **stress** is any change in the environment or the cell's internal state that reduces growth, damages macromolecules, or threatens survival.
- Every response has the same architecture: a **sensor** detects a signal, a **transducer** converts it into a change in a regulator's activity, and **effectors** (repair enzymes, chaperones, transporters, metabolic shifts) restore homeostasis or promote survival.
- Responses are of two broad types:
  - **Specific responses** address one stress with tailored effectors (e.g., OxyR for hydrogen peroxide).
  - **General (cross-protective) responses** switch the cell into a broadly resistant, slow-growth state (e.g., RpoS in *E. coli*, σB in *B. subtilis*).
- Response speed depends on the layer of regulation. Post-translational control (phosphorylation, proteolysis, sequestration) is fastest, translational control is intermediate, and new transcription is slowest but most sustained.
- Stress responses trade **growth for survival**. Resources spent on repair and protection are not spent on proliferation.

---

### The Regulatory Toolkit

#### Alternative sigma factors

*E. coli* encodes seven sigma factors. One housekeeping factor handles most transcription and the rest are specialized.

| Sigma factor | Gene | Primary role |
| --- | --- | --- |
| σ70 | *rpoD* | Housekeeping (exponential growth) |
| σ38 (σS) | *rpoS* | General stress / stationary phase |
| σ32 | *rpoH* | Cytoplasmic heat shock / protein misfolding |
| σ24 (σE) | *rpoE* | Envelope (outer membrane) stress |
| σ54 | *rpoN* | Nitrogen limitation and other specialized functions (needs an enhancer-binding activator) |
| σ28 | *fliA* | Flagellar genes |
| σ19 | *fecI* | Iron-citrate uptake |

Because only a limited pool of core RNAP exists, sigma factors **compete** for it. A simplified equilibrium model (an idealization that ignores anti-sigma factors and other regulators) gives the fraction of core bound to sigma factor $i$:

$$f_i = \frac{[\sigma_i]/K_i}{1 + \sum_j [\sigma_j]/K_j}$$

where $K_i$ is the dissociation constant of $\sigma_i$ for core RNAP and the sum runs over all competing sigma factors.

**Worked example (hypothetical, normalized units):** Let $[\sigma^{70}]/K = 10$, $[\sigma^{S}]/K = 2$, $[\sigma^{32}]/K = 0.5$, $[\sigma^{E}]/K = 0.5$.

$$f_S = \frac{2}{1 + 10 + 2 + 0.5 + 0.5} = \frac{2}{14} \approx 0.14$$

Under stress, if the effective $[\sigma^{S}]/K$ rises to 8 with others unchanged:

$$f_S = \frac{8}{1 + 10 + 8 + 0.5 + 0.5} = \frac{8}{20} = 0.40$$

**Output:** The σS-RNAP fraction rises from about 14% to 40%, even though σ70 has not decreased. Increasing a stress sigma factor's *effective* concentration or affinity reallocates RNAP.

#### Two-component systems (TCSs)

The sensor kinase–response regulator pairs described above are the dominant bacterial signaling architecture. Stress-related examples:

- **EnvZ/OmpR**: osmolarity
- **PhoR/PhoB**: phosphate starvation
- **CpxA/CpxR**: envelope protein misfolding
- **KdpD/KdpE**: potassium limitation and osmotic stress
- **NtrB/NtrC**: nitrogen limitation
- **DesK/DesR** (*B. subtilis*): membrane fluidity at low temperature

#### Anti-sigma factors, anti-anti-sigma factors, and partner switching

Many stress sigma factors are held inactive by a partner:

- An **anti-sigma factor** binds and inhibits a σ (e.g., RseA holds σE at the inner membrane).
- An **anti-anti-sigma factor** binds the anti-sigma factor to free the σ. In *B. subtilis* σB, **partner switching** works as follows: the anti-sigma kinase RsbW binds σB and also phosphorylates the anti-anti-sigma factor RsbV. Stress-activated phosphatases (RsbU for environmental stress, RsbP for energy stress) dephosphorylate RsbV, which then binds RsbW and releases σB.

#### Regulated proteolysis

Proteolysis is a regulatory switch, not only disposal:

- **Regulated intramembrane proteolysis (RIP)** in the σE pathway: sequential cuts of the anti-sigma factor RseA release σE.
- **Adaptor-mediated degradation:** RssB delivers σS to the ClpXP protease. During stress, "anti-adaptors" (IraP, IraM, IraD) inhibit RssB and σS accumulates.
- **Fast turnover of σ32:** FtsH degrades σ32, which keeps the heat shock response quickly reversible.

#### Small RNAs and Hfq

- **DsrA, RprA, ArcZ** base-pair with the *rpoS* mRNA 5′ region, opening an inhibitory hairpin so translation increases. Different sRNAs respond to different signals (e.g., low temperature for DsrA, envelope stress via the Rcs system for RprA).
- **RyhB** is made when iron is low (the iron-sensing repressor Fur stops repressing it) and degrades mRNAs for non-essential iron-using proteins, "sparing" iron.
- **MicF** reduces OmpF porin synthesis and is induced by several stresses, including via SoxS.

#### Second messengers and alarmones

- **(p)ppGpp** (guanosine tetra- and pentaphosphate): nutrient limitation; reprograms transcription, translation, and metabolism.
- **cAMP** with CRP: carbon source limitation.
- **c-di-GMP**: lifestyle switch. In many species high levels promote biofilm formation and low levels favor motility.

#### RNA-based sensors

- **RNA thermometers**: mRNA structures that melt at higher temperature, exposing the ribosome-binding site (the *rpoH* 5′ region contributes to heat-responsive translation).
- **Riboswitches**: mRNA elements that bind metabolites directly and change expression.

---

### Specific Stress Responses

#### Heat shock and protein misfolding

**Sensing:** Heat denatures proteins. The accumulating unfolded proteins compete for chaperones. Heat also changes mRNA structure in the *rpoH* transcript.

**Circuit in *E. coli* (σ32/RpoH):**

1. **Translational control:** At normal temperature the *rpoH* mRNA structure limits translation. Heat increases translation.
2. **Chaperone titration:** DnaK (with its co-chaperones DnaJ and GrpE) binds σ32, keeping it inactive and promoting its degradation. When unfolded proteins accumulate, they compete for DnaK, freeing σ32.
3. **Proteolysis:** FtsH degrades σ32, so its half-life at normal temperature is short.
4. **Output:** σ32-RNAP transcribes genes for chaperones (DnaK, DnaJ, GrpE, GroEL/GroES, ClpB), proteases (Lon, FtsH, ClpXP), and repair factors.
5. **Feedback:** Newly made chaperones reduce unfolded proteins and rebind σ32, shutting the response down.

(Heat Shock Feedback Circuit diagram follows.)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 430" width="860" height="430" role="img">
<title>Heat Shock Feedback Circuit (svg_diagram)</title>
<rect x="0" y="0" width="860" height="430" fill="#ffffff" />
<text x="430" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Heat Shock Feedback Circuit (svg_diagram)</text>
<rect x="30" y="50" width="180" height="50" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="120" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Heat shift (30 to 42 C)</text>
<rect x="30" y="160" width="180" height="50" rx="8" fill="#fde8d0" stroke="#555555" />
<text x="120" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Unfolded proteins rise</text>
<rect x="340" y="160" width="200" height="50" rx="8" fill="#d8e8fb" stroke="#555555" />
<text x="440" y="190" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">DnaK / DnaJ / GrpE</text>
<rect x="340" y="280" width="200" height="50" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="440" y="310" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">sigma-32 (RpoH)</text>
<rect x="620" y="280" width="150" height="50" rx="8" fill="#e3f3d9" stroke="#555555" />
<text x="695" y="310" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">RNAP + sigma-32</text>
<rect x="620" y="160" width="150" height="50" rx="8" fill="#d8e8fb" stroke="#555555" />
<text x="695" y="181" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Heat shock genes</text>
<text x="695" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">dnaK, groEL, ftsH, clpB</text>
<rect x="340" y="370" width="200" height="44" rx="8" fill="#eeeeee" stroke="#555555" />
<text x="440" y="397" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">FtsH protease</text>
<line x1="120" y1="100" x2="120" y2="158" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="210" y1="185" x2="338" y2="185" stroke="#aa0000" stroke-width="2" marker-end="url(#inh)" />
<text x="274" y="150" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">titrate chaperones away</text>
<line x1="440" y1="210" x2="440" y2="278" stroke="#aa0000" stroke-width="2" marker-end="url(#inh)" />
<text x="452" y="248" font-family="sans-serif" font-size="11" fill="#111111">binds sigma-32, keeps it inactive</text>
<line x1="540" y1="305" x2="618" y2="305" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="580" y="297" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">+ core</text>
<line x1="695" y1="280" x2="695" y2="212" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="705" y="250" font-family="sans-serif" font-size="11" fill="#111111">transcription</text>
<line x1="620" y1="185" x2="542" y2="185" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="581" y="177" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">feedback</text>
<line x1="440" y1="330" x2="440" y2="368" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="452" y="353" font-family="sans-serif" font-size="11" fill="#111111">sigma-32 degraded</text>
<text x="30" y="300" font-family="sans-serif" font-size="12" fill="#111111">Arrow = promotes</text>
<text x="30" y="320" font-family="sans-serif" font-size="12" fill="#aa0000">Red bar = inhibits</text>
</svg>

**Gram-positive contrast:** *B. subtilis* uses the repressor **HrcA** (binding the CIRCE operator, controlling *dnaK* and *groE* operons) and the repressor **CtsR** (controlling Clp protease genes), in addition to σB.

#### Cold shock

- A sudden drop in temperature stiffens membranes, stabilizes RNA secondary structure (impairing translation), and slows growth, producing a lag called the acclimation phase.
- **Cold shock proteins (CspA family)** bind RNA and act as RNA chaperones that prevent inhibitory secondary structure. They are induced strongly after a downshift.
- **Homeoviscous adaptation:** membrane lipid composition changes to restore fluidity (altered unsaturated fatty acid content in *E. coli*; the DesK/DesR system inducing a desaturase in *B. subtilis*).

#### Envelope stress (Gram-negative)

The envelope (outer membrane, periplasm, inner membrane) faces misfolded outer membrane proteins (OMPs), pH, and detergents.

- **σE pathway:** Unfolded OMPs expose C-terminal motifs that activate the periplasmic protease DegS. DegS cuts RseA (the anti-sigma factor); RseP then cuts its transmembrane region; the cytoplasmic fragment is degraded by ClpXP, and σE is released. σE induces OMP assembly factors and periplasmic proteases/chaperones, and promotes sRNAs that reduce OMP synthesis.
- **Cpx pathway (TCS):** CpxA senses misfolded inner-membrane and periplasmic proteins; CpxR induces folding and degradation factors (e.g., DegP).
- **Rcs phosphorelay:** responds to peptidoglycan/outer membrane perturbation; regulates capsule synthesis.
- **Psp (phage shock protein) system:** responds to loss of proton motive force and inner membrane damage.

#### Oxidative stress

Reactive oxygen species (ROS) arise as by-products of aerobic respiration and from the host immune system. Three representative reactions:

$$2\,\mathrm{O_2^{\cdot-}} + 2\,\mathrm{H^+} \xrightarrow{\text{SOD}} \mathrm{H_2O_2} + \mathrm{O_2}$$



$$2\,\mathrm{H_2O_2} \xrightarrow{\text{catalase}} 2\,\mathrm{H_2O} + \mathrm{O_2}$$



$$\mathrm{Fe^{2+}} + \mathrm{H_2O_2} \rightarrow \mathrm{Fe^{3+}} + \mathrm{OH^-} + \mathrm{\cdot OH}\quad\text{(Fenton reaction)}$$

The Fenton reaction generates the highly damaging hydroxyl radical, which is why iron homeostasis and oxidative stress are tightly linked.

| System | Sensed signal | Mechanism | Representative targets |
| --- | --- | --- | --- |
| **OxyR** (LysR-type regulator) | H2O2 | Oxidation of conserved cysteines forms an intramolecular disulfide, converting OxyR to an activating form | *katG* (catalase), *ahpCF* (peroxiredoxin), *dps*, *grxA*, *oxyS* (sRNA) |
| **SoxR/SoxS** | Superoxide and redox-cycling compounds | Oxidation of SoxR's [2Fe-2S] cluster activates *soxS* transcription; SoxS then activates the regulon | *sodA* (superoxide dismutase), *zwf*, *micF*, *acrAB* |
| **PerR** (*B. subtilis*) | H2O2 | Metal-catalyzed oxidation of a metal-binding site releases repression | *katA*, *ahpCF*, *mrgA* |

**Dps** is a DNA-binding protein that compacts the nucleoid and sequesters iron, protecting DNA in stressed or starved cells.

#### Osmotic stress

- **Hyperosmotic shock** draws water out of the cell. Cells respond by accumulating **compatible solutes**, small molecules that raise internal osmolarity without disrupting protein function:
  - Rapid: import of **K+** (Kdp, Trk, Kup systems), balanced by glutamate.
  - Longer term: uptake or synthesis of **glycine betaine** (transporters ProP and ProU), proline, and **trehalose** (OtsAB, partly σS-dependent).
- **EnvZ/OmpR** shifts the balance of porins (OmpF/OmpC) in response to osmolarity.
- **Hypoosmotic shock** causes water influx. **Mechanosensitive channels** (MscL, MscS) open under membrane tension and release solutes to prevent lysis.

#### Acid stress

Enteric bacteria must survive stomach-range pH. Mechanisms include:

- **Amino acid decarboxylase systems** that consume a proton and export the product through an antiporter. Glutamate decarboxylase (GadA/GadB) converts glutamate to γ-aminobutyrate (GABA) with the GadC antiporter. The arginine system (AdiA, AdiC) and lysine system (CadA, CadB) work similarly.
- Membrane and protein protection, proton pumping, and RpoS-dependent general stress functions.

#### Nutrient limitation and the stringent response

**Concrete trigger:** amino acid starvation leaves tRNAs without their amino acids ("uncharged").

**Mechanism in *E. coli*:**

1. Uncharged tRNA enters the ribosomal A site. The ribosome-associated enzyme **RelA** synthesizes (p)ppGpp from ATP and GTP/GDP.
2. **SpoT** is bifunctional, with both synthesis and hydrolysis activity, and responds to other limitations (carbon, fatty acids, iron, and others).
3. (p)ppGpp binds RNAP (at two sites, one involving the cofactor **DksA**) and reshapes promoter selection: transcription of ribosomal RNA and tRNA genes is strongly reduced, while amino acid biosynthesis and stress genes are favored.
4. Outcome: growth slows, resources shift from making ribosomes to biosynthesis and survival, and RpoS levels rise.

**Gram-positive contrast:** In *B. subtilis*, (p)ppGpp acts mainly by lowering GTP (inhibiting GTP-synthesis enzymes), which also relieves the CodY repressor. Direct binding to RNAP as in *E. coli* is not the principal mechanism.

**Other limitations:**

- **Phosphate:** low external phosphate activates PhoR/PhoB, inducing the Pho regulon (high-affinity phosphate uptake, alkaline phosphatase).
- **Nitrogen:** NtrB/NtrC with σ54 drives glutamine synthetase and nitrogen scavenging.
- **Carbon:** cAMP-CRP activates alternative carbon catabolism genes.
- **Iron:** Fur derepresses iron uptake; RyhB spares iron.

```mermaid
flowchart TD
    A["Amino acid starvation"] --> B["Uncharged tRNA enters ribosomal A site"]
    B --> C["RelA synthesizes (p)ppGpp"]
    X["Carbon, iron, or fatty acid limitation"] --> Y["SpoT synthesis activity"]
    Y --> D
    C --> D["(p)ppGpp accumulates"]
    D --> E["(p)ppGpp + DksA bind RNAP"]
    E --> F["rRNA and tRNA transcription decreases"]
    E --> G["Amino acid biosynthesis and stress genes increase"]
    E --> H["RpoS level and activity increase"]
    F --> I["Growth slows"]
    G --> J["Nutritional competence restored"]
    H --> K["General stress resistance"]
```

#### General stress response and stationary phase (RpoS / σB)

When growth stops (nutrient exhaustion or other stresses), *E. coli* enters stationary phase and switches on **σS (RpoS)**. The regulon is large (hundreds of genes) and confers broad cross-resistance (to heat, acid, oxidants, osmotic stress).

**Multi-layer regulation of RpoS:**

| Layer | Mechanism |
| --- | --- |
| Transcription | Influenced by (p)ppGpp and other signals |
| Translation | Hfq-dependent sRNAs (DsrA, RprA, ArcZ) open an inhibitory hairpin in the *rpoS* mRNA |
| Proteolysis | RssB delivers σS to ClpXP; anti-adaptors (IraP, IraM, IraD) block RssB under stress |
| Activity | Competition with σ70 for core RNAP; modulated by (p)ppGpp/DksA |

Stationary-phase effectors include catalases (*katE*), trehalose synthesis, Dps, cyclopropane fatty acids, and osmotically induced genes.

**Trade-off (the SPANC balance, "self-preservation and nutritional competence"):** Strong RpoS activity improves survival but reduces the ability to scavenge scarce nutrients. Laboratory strains frequently carry *rpoS* variants, which can affect reproducibility between laboratories.

**Gram-positive counterpart:** *B. subtilis* σB, controlled by the partner-switching system and a signaling complex called the **stressosome** (RsbR/RsbS/RsbT), responds to environmental and energy stress.

#### DNA damage: the SOS response

**Concrete trigger:** UV light or fluoroquinolone antibiotics damage DNA or stall replication, exposing stretches of single-stranded DNA (ssDNA).

**Circuit:**

1. **RecA** binds ssDNA, forming an active nucleoprotein filament (RecA*).
2. RecA* stimulates **self-cleavage (autoproteolysis) of LexA**, a repressor that binds "SOS box" operators.
3. Loss of LexA derepresses dozens of genes, including nucleotide excision repair genes (*uvrA*, *uvrB*), *recA* and *lexA* themselves, *sulA* (inhibits the division protein FtsZ, causing filamentation and buying time to repair), and error-prone **translesion polymerases** (Pol IV encoded by *dinB*; Pol V encoded by *umuDC*).
4. When damage is repaired, RecA* disappears, LexA accumulates, and the response shuts off.

```mermaid
flowchart TD
    A["DNA damage (UV, fluoroquinolones)"] --> B["Single-stranded DNA exposed"]
    B --> C["RecA forms RecA* filament"]
    C --> D["RecA* triggers LexA autocleavage"]
    D --> E["SOS box genes derepressed"]
    E --> F["uvrA / uvrB: excision repair"]
    E --> G["sulA: FtsZ inhibited, filamentation"]
    E --> H["umuDC / dinB: error-prone polymerases"]
    E --> I["recA / lexA: amplification and feedback"]
    F --> J["Damage repaired"]
    J --> K["RecA* declines, LexA re-accumulates, SOS off"]
```

**Consequences beyond repair:** Error-prone polymerases raise mutation rates, which can accelerate evolution of resistance. In some bacteria SOS also induces prophages and some mobile genetic elements.

#### Metal and toxic compound stress

- **Metal-sensing regulators:** Fur (iron), Zur (zinc), CueR (copper), ZntR (zinc excess), and MerR-family regulators generally. MerR-family activators remodel suboptimal promoter DNA to activate transcription.
- **Efflux and detoxification:** CopA (copper export), ZntA (zinc/cadmium export), CusCFBA (copper/silver efflux), Ars systems (arsenic).
- **Multidrug and oxidative cross-talk:** MarA, SoxS, and Rob activate efflux pumps (e.g., AcrAB-TolC) and reduce outer membrane permeability (MicF).

#### Antibiotic stress, tolerance, and persistence

Three distinct concepts are often confused:

| Term | Definition | Heritable? |
| --- | --- | --- |
| **Resistance** | Ability to grow at higher drug concentrations (higher minimum inhibitory concentration, MIC) | Yes (genetic) |
| **Tolerance** | Ability of a population to survive a lethal drug exposure for longer, without a change in MIC | Can be genetic or phenotypic |
| **Persistence** | A small subpopulation that survives killing, producing a **biphasic kill curve**; survivors regrow as drug-sensitive | No (phenotypic) |

Stress-response elements implicated in tolerance and persistence include (p)ppGpp, toxin–antitoxin modules, SOS (for DNA-damaging drugs), and efflux. [Unverified] The relative contribution of specific molecular pathways (for example, toxin–antitoxin modules versus ATP depletion) to persister formation remains debated in the literature, so treat claims about any single dominant mechanism cautiously.

#### Sporulation: a last-resort developmental stress response

Some Gram-positive bacteria (*Bacillus*, *Clostridium*) form **endospores**, dormant forms resistant to heat, desiccation, radiation, and chemicals.

**Regulation in *B. subtilis*:**

1. Multiple sensor kinases (KinA–KinE) feed a **phosphorelay** (Spo0F → Spo0B → Spo0A). When phosphorylated Spo0A (Spo0A~P) reaches a sufficient level, sporulation is initiated.
2. An **asymmetric division** creates a smaller forespore and a larger mother cell.
3. A cascade of compartment-specific sigma factors drives development: **σF** (forespore, early) and **σE** (mother cell, early), followed by **σG** (forespore, late) and **σK** (mother cell, late). Each is activated only after a signal from the other compartment.
4. Spore resistance comes from a dehydrated core with dipicolinic acid and calcium, small acid-soluble spore proteins (SASPs) that bind and protect DNA, a thick peptidoglycan cortex, and a protein coat.
5. **Germination** returns the spore to vegetative growth when nutrient signals are detected.

---

### Summary Table of Representative Responses

| Stress | Sensor / signal | Central regulator | Key effectors |
| --- | --- | --- | --- |
| Heat / misfolding | Unfolded proteins; RNA thermometer | σ32 (RpoH); HrcA, CtsR (Gram+) | DnaK/DnaJ/GrpE, GroEL/ES, Lon, FtsH, ClpB |
| Cold | Membrane rigidity; RNA structure | DesK/DesR (*B. subtilis*); CspA family | RNA chaperones; fatty acid remodeling |
| Envelope | Misfolded OMPs; periplasmic perturbation | σE; CpxA/CpxR; Rcs; Psp | DegP, OMP assembly factors, sRNAs |
| Oxidative | H2O2, superoxide | OxyR, SoxR/SoxS, PerR | Catalase, SOD, peroxiredoxin, Dps |
| Osmotic | Turgor/membrane tension; K+ | EnvZ/OmpR; KdpD/KdpE | K+/glutamate, betaine, trehalose, MscL/MscS |
| Acid | External/internal pH | RpoS; Gad regulators | Decarboxylase/antiporter systems |
| Starvation | Uncharged tRNA; nutrient signals | RelA/SpoT/(p)ppGpp; RpoS; CRP; PhoB; NtrC | Metabolic reprogramming, scavenging |
| DNA damage | ssDNA | RecA, LexA | UvrABC, SulA, Pol IV, Pol V |
| Metals | Metal ions | Fur, Zur, CueR, ZntR | Efflux pumps, metallochaperones |
| Nutrient exhaustion (extreme) | Spo0A~P level | Spo0A, σF/σE/σG/σK | Endospore formation |

---

### Systems-Level Principles

**Key Points**

- **Cross-protection:** Cells exposed to one stress often become more resistant to others, largely through shared regulators such as RpoS and σB.
- **Hierarchical timing:** Fast post-translational responses buy time for slower transcriptional programs.
- **Feedback:** Most stress circuits include negative feedback (chaperone production reduces the unfolding signal; LexA re-accumulates after repair), producing transient, self-limiting responses.
- **Cross-talk:** Regulators interact. For example, sigma factors compete for core RNAP, (p)ppGpp affects RpoS, and sRNAs connect envelope and general stress pathways.
- **Phenotypic heterogeneity and bet hedging:** Genetically identical cells can differ in stress-response activity because of gene-expression noise. A small subpopulation in a protective state (as in persistence or the decision to sporulate) can ensure survival of the lineage if conditions worsen.
- **Cost of protection:** Maintaining high stress resistance slows growth. This tension shapes how strongly responses are induced and why mutations in stress regulators arise in some environments.
- **Stress-induced mutagenesis:** Error-prone repair and reduced fidelity under stress can increase the supply of genetic variation. [Inference] Whether this is an evolved strategy or an incidental by-product is debated, and likely differs between systems.

---

### Quantitative Tools

#### Thermal death kinetics (D-value and z-value)

For many populations exposed to a constant lethal temperature, survivors decline approximately log-linearly with time. The **decimal reduction time** $D$ is the time to reduce the population tenfold:

$$D = \frac{t}{\log_{10} N_0 - \log_{10} N_t}$$

The **z-value** is the temperature increase needed to reduce $D$ tenfold:

$$z = \frac{T_2 - T_1}{\log_{10} D_1 - \log_{10} D_2}$$

**Worked example (hypothetical numbers):**

- $N_0 = 1\times10^{8}$ CFU/mL; after 10 min at 55 °C, $N_t = 1\times10^{5}$ CFU/mL.

$$D_{55} = \frac{10}{8 - 5} \approx 3.33\ \text{min}$$

- A six-log reduction needs $6 \times D_{55} \approx 20$ min.
- At 60 °C, suppose $D_{60} = 0.5$ min:

$$z = \frac{60 - 55}{\log_{10}(3.33) - \log_{10}(0.5)} = \frac{5}{0.5229 - (-0.3010)} \approx 6.1\ {}^\circ\text{C}$$

**Output:** $D_{55} \approx 3.3$ min and $z \approx 6.1$ °C. Real survival curves can show shoulders or tails (for example, tails from heat-adapted or persister-like subpopulations), so log-linearity is an approximation.

#### Reporter-gene activity (Miller units)

For promoter–*lacZ* fusions measured with ONPG, activity is commonly expressed as:

$$\text{Miller units} = 1000 \times \frac{OD_{420} - 1.75\,OD_{550}}{t \cdot v \cdot OD_{600}}$$

where $t$ is reaction time (min), $v$ is culture volume assayed (mL), and $OD_{600}$ reflects cell density.

#### Illustrative simulation of a chaperone feedback loop

The following toy model (arbitrary parameters, not fitted to data) captures the logic of the heat shock circuit: heat raises the unfolding rate, unfolded proteins sequester chaperones, and freed σ32 raises chaperone synthesis.

```python
def simulate(t_end=60.0, dt=0.001, shift_time=10.0):
    # State: C = chaperone level, U = unfolded-protein load (arbitrary units)
    a_normal, a_stress = 1.0, 8.0   # unfolding input rate before/after heat
    r = 1.0                          # chaperone-mediated refolding rate
    b = 6.0                          # max chaperone synthesis (sigma-32 fully active)
    d = 1.0                          # chaperone dilution/degradation rate
    Kc, Ku = 1.0, 1.0                # binding constants (arbitrary)
    C, U = 1.0, 1.0
    t, history = 0.0, []
    while t < t_end:
        a = a_stress if t >= shift_time else a_normal
        c_free = C / (1.0 + U / Ku)           # chaperones not titrated away
        sigma_activity = Kc / (Kc + c_free)   # more free chaperone -> less active sigma-32
        dU = a - r * C * U
        dC = b * sigma_activity - d * C
        U += dU * dt
        C += dC * dt
        t += dt
        history.append((t, C, U))
    return history

h = simulate()
print("Final chaperone level:", round(h[-1][1], 3))
print("Final unfolded load  :", round(h[-1][2], 3))
```

[Inference] Based on the model structure, chaperone levels should rise after the heat step and the unfolded load should be reduced by the rising chaperone pool. Whether the response overshoots before settling depends on parameter values, and this code has not been executed here. Quantitative claims about real cells would require fitting to experimental data.

---

### Practical Experimental Approaches

**Example workflow: testing the role of a regulator in surviving oxidative stress**

1. **Strains:** Wild type and an in-frame deletion of the regulator of interest (for *E. coli* K-12, single-gene deletion collections such as the Keio collection are widely used), plus a complemented strain.
2. **Condition control:** Grow cultures to defined phase (mid-exponential or stationary), since stress resistance depends strongly on growth phase.
3. **Challenge:** Add H2O2 at a defined concentration; remove samples at time points; neutralize (e.g., with catalase) and dilute.
4. **Readout:** Plate dilutions and count CFU; compute $N_t/N_0$ or log reduction.
5. **Mechanism:** Use promoter–*gfp*/*lacZ* fusions, qRT-PCR, or RNA-seq to see which genes are induced, and Western blots or reporters to measure sigma factor or regulator levels.
6. **Interpretation:** Compare survival and expression between strains; a defect restored by complementation supports a causal role.

**Other methods:**

- **(p)ppGpp measurement:** Cells are labeled with radioactive phosphate and nucleotides separated by thin-layer chromatography; mass-spectrometry methods are also used.
- **Single-cell methods:** Microfluidic time-lapse microscopy and flow cytometry reveal heterogeneity and persisters.
- **ChIP-seq and transcriptomics:** Map regulator binding sites and define regulons.
- **Genome-wide screens:** Transposon sequencing (Tn-seq) identifies genes required for survival under a given stress.

---

### Common Misconceptions

- **"Bacteria have one stress response."** They have many specific systems plus general responses, and these interact.
- **"Stress responses are always induced by the stress molecule itself."** Often the cell senses *damage* (unfolded proteins, ssDNA, uncharged tRNA) rather than the stressor directly.
- **"More stress resistance is always better."** Resistance costs growth capacity, which is why regulation is tight and reversible.
- **"Persisters are resistant mutants."** Persisters are phenotypically tolerant cells whose progeny are sensitive again.
- **"The model organism's circuit applies everywhere."** Wiring differs between Gram-negative and Gram-positive bacteria and among species.

---

### Checkpoints

Try to answer before reading the answers.

1. Why does titration of DnaK by unfolded proteins make the heat shock response self-limiting?
2. What distinguishes a regulon from a stimulon?
3. How does RecA* lead to derepression of SOS genes?
4. In a mixed population, how can bet hedging help survival even if only a few cells enter a protective state?
5. If $D_{55} = 4$ min, how long to achieve a 5-log reduction at 55 °C?

**Checkpoint Answers**

1. When unfolded proteins are abundant they occupy DnaK, freeing σ32 to induce more chaperones. As chaperones reduce unfolded protein, DnaK is released and again binds σ32, which lowers the signal. This is negative feedback.
2. A regulon is all genes under one regulator; a stimulon is all genes responding to one stimulus, possibly via several regulators.
3. RecA* stimulates LexA to cleave itself. With less repressor, SOS box genes are transcribed.
4. If conditions become lethal, the protected subpopulation survives and can regrow, while a population that all invested in growth would be lost. The cost is borne only by the minority in the protective state.
5. $5 \times 4 = 20$ min.

---

### Conclusion

Bacterial stress responses follow a shared logic: sensing damage or environmental change, signaling through sigma factors, phosphorelays, second messengers, and regulated proteolysis, and deploying effectors such as chaperones, repair enzymes, transporters, and developmental programs. Negative feedback makes most responses transient, while general stress regulators trade growth for broad survival. Understanding these circuits explains how bacteria persist in hosts, food, soil, and antibiotic treatment.

---

### Related Topics

- Sigma factor structure and promoter recognition
- Two-component signal transduction mechanisms
- Bacterial small RNAs and Hfq-mediated regulation
- The stringent response and (p)ppGpp targets
- Toxin–antitoxin systems
- Endospore formation and germination
- Biofilms, quorum sensing, and c-di-GMP signaling
- Antibiotic tolerance, persistence, and resistance evolution
- Bacterial DNA repair and mutagenesis
- Host–pathogen interactions and bacterial responses to the immune system (oxidative and nitrosative burst)
- Single-cell heterogeneity and bet hedging in microbial populations
- Mathematical modeling of gene regulatory networks
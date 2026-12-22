## Plant Nitrogen Acquisition


**Plant nitrogen (N) acquisition** is the set of processes by which plants obtain nitrogen from their environment and convert it into the organic forms needed for growth. Although dinitrogen ($N_2$) makes up about 78% of the atmosphere, plants cannot use it directly. They depend on **inorganic N** (nitrate, $NO_3^-$, and ammonium, $NH_4^+$), **organic N** (amino acids, small peptides, urea), and **biologically fixed N** supplied by symbiotic or associative microbes. Acquisition spans soil N supply, root foraging, membrane transport, symbiosis, long-distance transport, assimilation, and regulation by whole-plant N status.

**Refresher: essential mineral nutrients.** Plants require six macronutrients (N, P, K, Ca, Mg, S) and several micronutrients, absorbed mostly as ions from the soil solution. Nitrogen is required in the largest amount among the mineral nutrients, because it is part of amino acids, proteins, nucleotides, chlorophyll, and many coenzymes.

**Refresher: proton-motive force.** The plasma membrane $H^+$-ATPase pumps protons out of root cells, creating a pH gradient and a strongly negative membrane potential (commonly about $-120$ to $-200$ mV in root cells). Secondary active transporters use this gradient to move ions such as nitrate against their concentration gradients.

### Core Concept Summary

**Key Points**

- Plants take up N mainly as $NO_3^-$ (dominant in well-aerated, neutral-to-alkaline agricultural soils) and $NH_4^+$ (dominant in acidic, waterlogged, or cold soils), with organic N contributing in many natural ecosystems.
- Uptake uses **high-affinity transport systems (HATS)** and **low-affinity transport systems (LATS)**, mediated by the **NRT1/NPF**, **NRT2**, **AMT**, and related transporter families.
- Nitrate is reduced to ammonium by **nitrate reductase (NR)** and **nitrite reductase (NiR)**, and ammonium is assimilated through the **GS–GOGAT cycle** into glutamine and glutamate.
- Legumes (and a few other plants) obtain N through **biological nitrogen fixation** by **rhizobia** or **Frankia** in root nodules, catalyzed by the oxygen-sensitive enzyme **nitrogenase**.
- Roots **forage** for N by changing architecture (for example, lateral root proliferation in nitrate-rich patches) and by forming **mycorrhizal associations**.
- Nitrate also acts as a **signal**, triggering gene expression, root development changes, and hormone responses (the "nitrate response").
- N uptake and assimilation are tightly regulated by **local** (external nitrate) and **systemic** (shoot N status) signals.
- Agricultural **nitrogen use efficiency (NUE)** is often low (a commonly cited global average for cereals is roughly 33–50% of applied N recovered in the crop, varying with conditions), with large losses to leaching, volatilization, and denitrification.

### Soil Nitrogen Pools and Availability

#### Forms of Soil Nitrogen

| Pool | Form | Plant Availability |
| --- | --- | --- |
| **Soil organic matter (SOM)** | Proteins, humus, amino sugars (more than 90% of total soil N) | Not directly available; must be mineralized |
| **Microbial biomass N** | N held in living microbes | Turns over relatively quickly |
| **Dissolved organic N (DON)** | Amino acids, peptides, urea | Directly available to some plants and mycorrhizal fungi |
| **Exchangeable ammonium** | $NH_4^+$ on clay and organic colloids | Readily available |
| **Soil solution nitrate** | $NO_3^-$ (weakly retained, mobile) | Immediately available; leaches easily |
| **Fixed ammonium** | $NH_4^+$ trapped between clay layers (for example, in illite and vermiculite) | Slowly available |
| **Atmospheric** | $N_2$ | Available only to N-fixing organisms |

#### Nitrogen Transformations in Soil

| Process | Description | Conditions |
| --- | --- | --- |
| **Mineralization (ammonification)** | Organic N → $NH_4^+$ by heterotrophic microbes | Warm, moist, aerated soil; residues with low C:N |
| **Immobilization** | Mineral N taken up into microbial biomass | High C:N residues (above about 25–30) |
| **Nitrification** | $NH_4^+\rightarrow NO_2^-\rightarrow NO_3^-$ by ammonia and nitrite oxidizers | Aerobic, near-neutral pH |
| **Denitrification** | $NO_3^-\rightarrow NO_2^-\rightarrow NO\rightarrow N_2O\rightarrow N_2$ | Anaerobic conditions, available carbon |
| **Biological N₂ fixation** | $N_2\rightarrow NH_3$ | Symbiotic, associative, or free-living diazotrophs |
| **Leaching** | Loss of mobile $NO_3^-$ in drainage | Sandy soils, high rainfall |
| **Ammonia volatilization** | Loss of $NH_3$ gas | High pH, surface-applied urea or manure |

$$2NH_4^++3O_2\rightarrow2NO_2^-+4H^++2H_2O\quad(\text{ammonia oxidizers})$$



$$2NO_2^-+O_2\rightarrow2NO_3^-\quad(\text{nitrite oxidizers})$$

```mermaid
flowchart TD
    A["Atmospheric N2"] -->|"Biological fixation"| B["Ammonium NH4+"]
    A -->|"Industrial fixation: Haber-Bosch"| B
    C["Organic N: residues and SOM"] -->|"Mineralization"| B
    B -->|"Nitrification"| D["Nitrate NO3-"]
    B -->|"Microbial immobilization"| C
    B -->|"Plant uptake via AMT"| E["Plant N pool"]
    D -->|"Plant uptake via NRT"| E
    D -->|"Denitrification"| A
    D -->|"Leaching"| F["Groundwater and runoff"]
    E -->|"Litter and residues"| C
```

#### Soil Solution Concentrations and Movement to Roots

- Nitrate in soil solution typically ranges from about 0.1 to over 10 mM, varying strongly with season, fertilization, and rainfall. Ammonium is usually lower (often 10–100 µM in aerobic soils).
- Nitrate moves mainly by **mass flow** (carried with the transpiration stream) because it is mobile and weakly adsorbed. Ammonium is held on exchange sites and moves mainly by **diffusion**, so it can form depletion zones around roots.

**Example**

A crop transpires $4\ \text{L m}^{-2}\text{day}^{-1}$ (4 mm day⁻¹) from soil solution containing $2\ \text{mM}$ $NO_3^-$. Estimate the maximum nitrate delivery by mass flow.

$$\text{Mass flow}=4\ \text{L m}^{-2}\text{day}^{-1}\times2\ \text{mmol L}^{-1}=8\ \text{mmol m}^{-2}\text{day}^{-1}$$



$$8\ \text{mmol}\times14.01\ \text{mg mmol}^{-1}=112\ \text{mg N m}^{-2}\text{day}^{-1}$$

**Output**

Mass flow can deliver about $1.1\ \text{kg N ha}^{-1}\text{day}^{-1}$ ($112\ \text{mg m}^{-2}\text{day}^{-1}\times10{,}000\ \text{m}^2\text{ha}^{-1}=1.12\ \text{kg ha}^{-1}$). Over a 100-day season this is about $110\ \text{kg N ha}^{-1}$. When crop demand exceeds this, nitrate must also reach roots by diffusion or root interception, and the figure is illustrative because actual solution concentration and transpiration vary.

### Nitrate Uptake and Transport

#### Transporter Families

| Family | Examples (*Arabidopsis*) | Affinity | Notes |
| --- | --- | --- | --- |
| **NRT1/NPF** (Nitrate transporter 1 / peptide transporter family) | NRT1.1 (NPF6.3), NRT1.2 (NPF4.6), NRT1.5 (NPF7.3), NRT1.8 (NPF7.2) | Mostly low-affinity; NRT1.1 is dual-affinity | NRT1.1 is also a nitrate sensor ("transceptor"); NRT1.5 loads nitrate into xylem; NRT1.8 retrieves it from xylem |
| **NRT2** | NRT2.1, NRT2.2, NRT2.4, NRT2.5 | High-affinity | Many require the partner protein **NAR2 (NRT3.1)** for function |
| **CLC** (chloride channel family) | CLCa, CLCb | Vacuolar | CLCa is a $NO_3^-/H^+$ exchanger for vacuolar nitrate storage |
| **SLAC/SLAH** | SLAH3, SLAC1 | Anion channels | Efflux, guard cell nitrate handling |
| **NPF2.3, NPF7.3** |  |  | Nitrate loading into xylem |

Nitrate enters root cells by $2H^+/NO_3^-$ **symport** (high-affinity) energized by the proton gradient. The net stoichiometry is commonly reported as 2 $H^+$ per $NO_3^-$. Because the cell interior is negatively charged and the nitrate anion is negatively charged, active uptake is thermodynamically required.

#### Energetics of Nitrate Uptake

The Nernst equation gives the equilibrium potential for nitrate:

$$E_{NO_3}=\frac{RT}{zF}\ln\frac{[NO_3^-]_{out}}{[NO_3^-]_{in}}$$

where $z=-1$, $R=8.314\ \text{J mol}^{-1}\text{K}^{-1}$, $F=96{,}485\ \text{C mol}^{-1}$, and $T$ is absolute temperature.

**Example**

External $[NO_3^-]=0.1\ \text{mM}$, cytosolic $[NO_3^-]=3\ \text{mM}$ at 25 °C, and measured membrane potential $E_m=-140\ \text{mV}$. Is passive uptake possible?

$$E_{NO_3}=\frac{(8.314)(298.15)}{(-1)(96485)}\ln\frac{0.1}{3}=(-0.02569)(-3.401)=+0.0874\ \text{V}=+87\ \text{mV}$$

**Output**

$E_{NO_3}\approx+87\ \text{mV}$, whereas $E_m=-140\ \text{mV}$. Passive inward flux of an anion requires $E_m$ to be **more positive** than $E_{NO_3}$. Here $E_m$ is far more negative, so nitrate cannot enter passively and must be driven by $H^+$ symport. The driving force for a coupled system with a stoichiometry of $n=2$ $H^+$ per $NO_3^-$ can be estimated by comparing $E_m$ with the combined equilibrium potential of the proton and the anion. This is why nitrate uptake consumes metabolic energy and depends on respiration and $H^+$-ATPase activity.

#### Kinetics: HATS and LATS

Uptake over a range of external concentrations often follows a combination of Michaelis–Menten systems:

$$V=\frac{V_{max}^{H}[S]}{K_m^{H}+[S]}+\frac{V_{max}^{L}[S]}{K_m^{L}+[S]}$$

**Example**

Take HATS with $V_{max}^H=6\ \mu\text{mol g}^{-1}\text{h}^{-1}$ and $K_m^H=50\ \mu\text{M}$, and LATS with $V_{max}^L=40\ \mu\text{mol g}^{-1}\text{h}^{-1}$ and $K_m^L=10{,}000\ \mu\text{M}$ (10 mM). Compute the total uptake at $[NO_3^-]=100\ \mu\text{M}$ and $5000\ \mu\text{M}$.

At $100\ \mu\text{M}$:

$$V_H=\frac{6\times100}{50+100}=4.0,\qquad V_L=\frac{40\times100}{10{,}000+100}=0.40$$



$$V_{total}=4.4\ \mu\text{mol g}^{-1}\text{h}^{-1}$$

At $5000\ \mu\text{M}$:

$$V_H=\frac{6\times5000}{50+5000}=5.94,\qquad V_L=\frac{40\times5000}{10{,}000+5000}=13.3$$



$$V_{total}=19.3\ \mu\text{mol g}^{-1}\text{h}^{-1}$$

**Output**

At low nitrate the HATS dominates (about 91% of uptake at $100\ \mu\text{M}$), while at high nitrate the LATS contributes most of the uptake (about 69% at $5\ \text{mM}$). The HATS saturates, but the LATS continues to rise. The parameter values are illustrative and differ among species, tissues, and conditions.

#### Inducible and Constitutive Components

- **cHATS (constitutive HATS)**: Active even without prior nitrate exposure, with low capacity (NRT2.4 and NRT2.5 contribute under N starvation in *Arabidopsis*).
- **iHATS (inducible HATS)**: Induced within hours of nitrate exposure (NRT2.1 and NAR2.1), with higher capacity.
- **LATS**: Low-affinity, active at high nitrate (NRT1.1 in low-affinity mode, NRT1.2).

Nitrate transporters are subject to **feedback inhibition** by N-metabolites (glutamine and other amino acids) and by high shoot N status, so high-affinity transcription is reduced when plants are N-replete. **Post-translational regulation** also occurs. For example, NRT1.1 switches between low- and high-affinity modes by phosphorylation of Thr101 by the kinase **CIPK23** (with CBL1/9 calcium sensors), and NRT2.1 activity is affected by phosphorylation at Ser28 and by protease processing [Inference: the exact set of regulatory phosphorylation events continues to be refined].

### Ammonium Uptake and Toxicity

#### AMT Transporters

- **AMT1 family** (for example, AMT1;1, AMT1;2, AMT1;3, AMT1;5): High-affinity, with $K_m$ values in the low micromolar range. Transport occurs through **electrogenic uniport** of $NH_4^+$ (or, in some models, $NH_3/H^+$ cotransport).
- **AMT2 family**: Lower affinity, less well characterized.
- **Low-affinity pathways**: Non-selective cation channels (including some $K^+$ channels) and aquaporins (certain PIPs and TIPs) can transport $NH_3$ or $NH_4^+$.

AMT1 activity is regulated by phosphorylation. At high external $NH_4^+$, phosphorylation of a conserved threonine residue in the C terminus (for example, T460 of AMT1;1) closes the transporter and acts as a **trimer-based allosteric feedback**, which limits excess uptake [Inference: details differ among AMT isoforms and species].

```mermaid
flowchart LR
    A["High external NH4+"] --> B["AMT1 transporter activity"]
    B --> C["Cytosolic NH4+ accumulation"]
    C --> D["C-terminal phosphorylation of AMT1 trimer"]
    D --> E["Transporter inhibited: uptake reduced"]
    C --> F["GS assimilation into glutamine"]
    F --> G["Detoxification and N storage"]
```

#### Ammonium Toxicity

Plants grown with ammonium as the sole N source often show **ammonium toxicity** symptoms, including chlorosis, stunted root and shoot growth, and reduced cation uptake. Contributing mechanisms include:

- **Rhizosphere acidification** from $H^+$ release during $NH_4^+$ uptake and assimilation.
- **Futile cycling** of $NH_4^+$ and $NH_3$ across the plasma membrane, which consumes energy.
- **Dissipation of proton gradients** and uncoupling of photophosphorylation by $NH_3$.
- **Competition** with $K^+$, $Ca^{2+}$, and $Mg^{2+}$ uptake.
- **Carbon skeleton drain** to assimilate $NH_4^+$ into amino acids.

Sensitivity differs greatly among species. Rice and many plants of acidic soils are ammonium-tolerant, whereas tomato, potato, and many crops are more sensitive. Supplying a **mixed nitrate and ammonium** nutrition often gives better growth than either alone.

**Example**

Compare the proton release per N assimilated for different N forms. Assimilation of $NH_4^+$ releases one proton per $NH_4^+$ taken up (net), while uptake of $NO_3^-$ via $2H^+/NO_3^-$ symport consumes protons from the rhizosphere, with later reduction in the cell consuming protons as well.

**Output**

In practice, plants supplied with $NH_4^+$ **acidify** the rhizosphere and plants supplied with $NO_3^-$ tend to **alkalinize** it. The magnitude depends on the plant's overall cation–anion balance and on the amount of organic acid anion produced. This is why long-term use of ammonium-based fertilizers lowers soil pH.

### Organic Nitrogen Uptake

- **Amino acids**: Taken up by **amino acid permeases (AAPs, LHTs)** and **ProT** transporters. Plants in cold, acidic, or N-poor ecosystems (tundra, boreal forest, alpine meadows) can obtain a notable fraction of N as amino acids, although the quantitative importance remains debated.
- **Peptides**: Transported by **PTR/NPF family** peptide transporters.
- **Urea**: Taken up by **DUR3**, a high-affinity $H^+$-coupled urea transporter, and by aquaporins; hydrolyzed by the nickel-dependent enzyme **urease**. Urea is commonly applied as fertilizer and rapidly converted to ammonium in soil by microbial ureases.
- **Mycorrhizal pathways**: Ectomycorrhizal and ericoid fungi secrete proteases and take up amino acids and peptides, transferring N to host plants.

**Key Points**

- Organic N uptake competes with soil microbes, which are typically superior competitors for amino acids over short time scales. Plants can still gain N over longer periods through microbial turnover and mycorrhizal intermediaries [Inference: relative contributions vary with ecosystem and method].
- Carnivorous plants (for example, *Dionaea*, *Nepenthes*, *Drosera*) obtain N and P from captured animals by secreting digestive enzymes and absorbing the products through specialized transporters.

### Nitrate Reduction and Ammonium Assimilation

#### Nitrate Reduction

Nitrate must be reduced to ammonium before incorporation into organic compounds.

**Step 1 (cytosol): nitrate reductase (NR)**

$$NO_3^-+NAD(P)H+H^+\rightarrow NO_2^-+NAD(P)^++H_2O$$

NR is a homodimeric enzyme requiring **FAD, heme-Fe, and molybdenum cofactor (Moco)**. Molybdenum deficiency therefore limits nitrate assimilation.

**Step 2 (plastid or chloroplast): nitrite reductase (NiR)**

$$NO_2^-+6Fd_{red}+8H^+\rightarrow NH_4^++6Fd_{ox}+2H_2O$$

NiR uses reduced **ferredoxin** (from photosynthetic electron transport in leaves, or from NADPH via the oxidative pentose phosphate pathway in roots) and contains a siroheme and an Fe–S cluster. Nitrite is toxic, so NiR is typically present at high activity to prevent accumulation.

#### Regulation of Nitrate Reductase

- **Transcriptional**: Induced by nitrate and light, repressed by glutamine and other N metabolites.
- **Post-translational**: In the dark or under stress, NR is phosphorylated at a conserved serine (Ser534 in *Arabidopsis*) and bound by **14-3-3 proteins**, which inhibits its activity and promotes degradation. Light and high photosynthesis lead to dephosphorylation by protein phosphatases (PP2A-type) and reactivation.

#### Where Does Reduction Occur?

| Location | Relative Importance | Notes |
| --- | --- | --- |
| **Roots** | Larger share in many woody species, in plants with low external nitrate, and in cool conditions | Costs reductant from root respiration |
| **Shoots (leaves)** | Larger share in many herbaceous crops with abundant nitrate | Uses photosynthetic reductant; may be cheaper energetically in light |
| **Xylem transport of nitrate vs. amino acids** | Species-specific | Many legumes of tropical origin (cowpea, soybean) export fixed N as **ureides** (allantoin, allantoic acid) or amides |

#### The GS–GOGAT Cycle

$$Glu+NH_4^++ATP\xrightarrow{GS}Gln+ADP+P_i$$



$$Gln+2\text{-oxoglutarate}+2Fd_{red}\xrightarrow{Fd\text{-}GOGAT}2Glu$$

- **GS1** (cytosolic isoforms) functions in roots, phloem, and during remobilization (for example, senescence).
- **GS2** (plastidic) assimilates $NH_4^+$ from nitrate reduction and from photorespiration in leaves.
- **Fd-GOGAT** (leaves, using ferredoxin) and **NADH-GOGAT** (roots and non-photosynthetic tissues) regenerate glutamate.
- **Glutamate dehydrogenase (GDH)** can operate in either direction but is thought mainly to catabolize glutamate under carbon limitation, with a minor role in assimilation [Inference: the physiological importance of GDH is debated].

#### Transamination and Amide Formation

Glutamate donates its amino group to produce other amino acids through **aminotransferases** (for example, aspartate aminotransferase, AspAT):

$$Glu+\text{oxaloacetate}\rightleftharpoons2\text{-oxoglutarate}+Asp$$

**Asparagine synthetase (AS)** converts aspartate and glutamine to asparagine, an important N-transport and storage compound with a high N:C ratio (2N:4C for asparagine, versus 1N:5C for glutamate and 2N:5C for glutamine).

| Transport Compound | N:C Ratio | Typical Use |
| --- | --- | --- |
| **Glutamine** | 2:5 (0.40) | Widely used |
| **Asparagine** | 2:4 (0.50) | Temperate legumes, many other plants |
| **Allantoin** | 4:4 (1.00) | Tropical legumes (ureide exporters) |
| **Allantoic acid** | 4:4 (1.00) | Tropical legumes |
| **Citrulline** | 3:6 (0.50) | Some trees (alder, birch) |

Efficient N-transport molecules (high N:C ratio) reduce the carbon cost of moving N.

#### Energetic Cost of N Assimilation

**Example**

Estimate the reducing equivalents required to convert one $NO_3^-$ to $NH_4^+$ and then to glutamate.

- NR: 2 electrons (NADH → NAD⁺) for $NO_3^-\rightarrow NO_2^-$.
- NiR: 6 electrons (6 $Fd_{red}$) for $NO_2^-\rightarrow NH_4^+$.
- GS: 1 ATP per $NH_4^+$ incorporated.
- Fd-GOGAT: 2 electrons (2 $Fd_{red}$) per net glutamate formed from Gln + 2-OG, though overall net is one Glu per assimilated $NH_4^+$ and the cycle regenerates the other.

Total electrons for nitrate to ammonium: $2+6=8$.

**Output**

Reducing $NO_3^-$ to $NH_4^+$ requires 8 electrons, and assimilation into glutamate adds about 1 ATP and 2 more electrons (as ferredoxin), so the total cost is about 10 reducing equivalents plus 1 ATP per N atom assimilated [Inference: costs differ by pathway, tissue, and counting convention]. In leaves, a substantial fraction of electrons from photosynthetic electron transport can be diverted to nitrate assimilation, linking N and C metabolism.

### Biological Nitrogen Fixation

#### Nitrogenase

Nitrogenase catalyzes:

$$N_2+8H^++8e^-+16\,ATP\rightarrow2NH_3+H_2+16\,ADP+16\,P_i$$

The enzyme is a two-component complex:

- **Fe protein (dinitrogenase reductase, NifH)**: Hydrolyzes ATP and delivers electrons.
- **MoFe protein (dinitrogenase, NifDK)**: Contains the FeMo-cofactor, the site of $N_2$ reduction. Alternative nitrogenases use V or only Fe instead of Mo, in some bacteria.

Nitrogenase is **irreversibly inactivated by oxygen**, so fixing organisms need strategies to protect it, and it is energetically expensive (16 ATP per $N_2$ at minimum, and often more in vivo).

#### Legume–Rhizobium Symbiosis

**Stages**

1. **Signal exchange**: Roots exude **flavonoids** (for example, luteolin, daidzein) that activate bacterial *nod* genes. Rhizobia produce **Nod factors** (lipochitooligosaccharides).
2. **Perception and signaling**: Nod factors are perceived by plant **LysM receptor-like kinases** (NFR1/NFR5 in *Lotus japonicus*, LYK3/NFP in *Medicago truncatula*). The **common symbiosis signaling pathway** involves SYMRK/DMI2, nuclear **calcium spiking** decoded by CCaMK/DMI3 and CYCLOPS, and transcription factors such as NSP1, NSP2, and NIN.
3. **Root hair curling and infection thread formation**: Bacteria are enclosed in curled root hairs and enter via tubular infection threads.
4. **Nodule organogenesis**: Cortical cell division generates the nodule primordium, regulated by cytokinin signaling.
5. **Bacteroid differentiation**: Bacteria are released into plant cells, surrounded by a plant-derived **symbiosome membrane** (peribacteroid membrane), and differentiate into nitrogen-fixing **bacteroids**.
6. **Nitrogen fixation and exchange**: The plant supplies dicarboxylates (malate, succinate) as carbon and energy sources, and receives ammonium (and amino acids in some systems).

| Nodule Type | Features | Examples |
| --- | --- | --- |
| **Indeterminate** | Persistent meristem, elongated shape, zones of development | Pea, alfalfa, clover, *Medicago* |
| **Determinate** | Transient meristem, spherical shape | Soybean, common bean, *Lotus* |

#### Oxygen Management: Leghemoglobin

Nitrogenase needs a low free-oxygen environment, but bacteroid respiration needs oxygen. Nodules solve this by:

- A variable **oxygen diffusion barrier** in the nodule cortex.
- **Leghemoglobin**, a plant hemoglobin that binds oxygen with very high affinity ($K_d$ in the nanomolar range), buffering free $O_2$ at about 5–50 nM while maintaining a flux to bacteroids. It gives active nodules a characteristic pink or red color. Heme is supplied partly by the bacteroid and the globin by the plant.

#### Autoregulation of Nodulation

Plants limit nodule number through **autoregulation of nodulation (AON)**. Root-derived **CLE peptides** (for example, CLE-RS1/2 in *Lotus*, induced by rhizobia, and nitrate-induced CLE peptides) travel to the shoot, where they are perceived by the receptor kinase **HAR1 (SUNN in *Medicago*, NARK in soybean)**, which triggers a shoot-derived inhibitor signal that suppresses further nodulation. **High soil nitrate** also inhibits nodulation and nitrogen fixation, mediated in part by NIN-LIKE PROTEINS (NLPs) and CLE peptides.

```mermaid
flowchart TD
    A["Root flavonoids"] --> B["Rhizobial nod genes activated"]
    B --> C["Nod factors secreted"]
    C --> D["LysM receptor kinases perceive Nod factors"]
    D --> E["Common symbiosis pathway: SYMRK, Ca2+ spiking, CCaMK, CYCLOPS"]
    E --> F["NIN and NSP1/NSP2 transcription factors"]
    F --> G["Root hair curling and infection thread"]
    F --> H["Cortical cell division: nodule primordium"]
    G --> I["Bacteria released into symbiosomes"]
    H --> I
    I --> J["Bacteroids fix N2 with nitrogenase"]
    J --> K["NH4+ exported to plant, assimilated by GS"]
    L["Plant supplies malate and succinate"] --> J
    M["High nitrate or many nodules"] --> N["CLE peptides, HAR1/SUNN/NARK"]
    N --> O["Nodulation suppressed"]
```

#### Actinorhizal and Other Symbioses

| System | Partners | Notes |
| --- | --- | --- |
| **Actinorhizal** | *Frankia* with alder, *Casuarina*, *Ceanothus*, sea buckthorn | Nodules on non-legume woody plants in about 25 genera; important in early succession and poor soils |
| ***Parasponia*–rhizobia** | The only non-legume known to nodulate with rhizobia | Evolutionary evidence of shared signaling |
| **Cyanobacterial** | *Nostoc* with cycads, *Gunnera*; *Anabaena* in *Azolla* fern | *Azolla–Anabaena* used as a green manure in rice paddies |
| **Associative and endophytic** | *Azospirillum*, *Herbaspirillum*, *Gluconacetobacter* | Smaller contributions to cereals and sugarcane; effects partly due to hormone production [Inference: the extent of N contribution is variable and debated] |
| **Free-living** | *Azotobacter*, *Clostridium*, cyanobacteria in soil crusts | Contribute N to ecosystems |

**Example**

Estimate the carbon cost of fixation. Fixing 1 mol $N_2$ (2 mol N) requires at least 16 ATP plus 8 reducing equivalents. Suppose each ATP costs about 0.17 mol of glucose-C equivalent...

Instead, use an empirical figure: legume nodules commonly consume roughly 4–12 g of carbon per gram of N fixed.

**Output**

At a mid-range cost of 6 g C per g N, a soybean crop fixing $150\ \text{kg N ha}^{-1}$ spends about $900\ \text{kg C ha}^{-1}$ on nodule activity. This is why legumes can be less responsive in yield to extra N under high photosynthate limitation, and why symbiotic N is generally more costly per unit N than nitrate assimilation under comparable conditions [Inference: reported costs vary substantially among species and methods].

**Example**

A soybean crop fixes $200\ \text{kg N ha}^{-1}$ in a season and removes $150\ \text{kg N ha}^{-1}$ in harvested grain. Estimate the net N balance.

$$200-150=+50\ \text{kg N ha}^{-1}$$

**Output**

A net positive balance of about $50\ \text{kg N ha}^{-1}$ in this illustration, which is why legumes are valued in rotations. Real balances depend on the proportion of plant N derived from fixation (often 30–80% in the field) and on how much N is returned through residues. In many soybean systems the net balance is near zero or negative because of high grain N removal.

#### Quantifying Fixation

| Method | Principle |
| --- | --- |
| **Acetylene reduction assay (ARA)** | Nitrogenase also reduces $C_2H_2$ to $C_2H_4$, which is measured by gas chromatography |
| **$^{15}N$ natural abundance** | Fixed N has a $\delta^{15}N$ near 0‰ (the atmosphere), whereas soil N is usually enriched |
| **$^{15}N$ isotope dilution** | Plants take up enriched labeled soil N, and fixation dilutes the label |
| **Ureide assay** | Proportion of ureides in xylem sap of ureide-exporting legumes |
| **N difference** | Compare total N in a legume with a non-fixing reference plant |

The proportion of N derived from the atmosphere (%Ndfa) from $^{15}N$ natural abundance is calculated as:

$$\%Ndfa=\frac{\delta^{15}N_{ref}-\delta^{15}N_{legume}}{\delta^{15}N_{ref}-B}\times100$$

where $B$ is the $\delta^{15}N$ of the legume when wholly dependent on fixation.

**Example**

Reference plant $\delta^{15}N=+4.0$‰, test legume $\delta^{15}N=+1.0$‰, and $B=-1.0$‰.

$$\%Ndfa=\frac{4.0-1.0}{4.0-(-1.0)}\times100=\frac{3.0}{5.0}\times100=60\%$$

**Output**

About 60% of the legume's N is derived from fixation. The result depends on a suitable reference species and a correct $B$ value.

### Mycorrhizal Contributions to Nitrogen Acquisition

| Type | Typical Hosts | N-Related Role |
| --- | --- | --- |
| **Arbuscular mycorrhiza (AM)** | Most herbaceous plants, many tropical trees | Hyphae extend root reach, take up $NH_4^+$ and $NO_3^-$, and transfer N to roots (via arginine-based transport in the fungal hyphae, and AMT transporters at the periarbuscular membrane) |
| **Ectomycorrhiza (ECM)** | Pine, spruce, oak, birch, eucalyptus | Produce extracellular enzymes (proteases, chitinases) to access organic N; take up amino acids and ammonium |
| **Ericoid** | Heathland shrubs (Ericaceae) | Degrade organic N in acidic, N-poor soils |
| **Orchid** | Orchidaceae | Seed germination and organic N supply |

In exchange, the plant supplies the fungus with sugars and lipids. The proportion of host N supplied by mycorrhizae can be high in N-limited forest ecosystems (some estimates suggest a substantial majority in boreal and temperate forests, though quantification is difficult and the figure is system dependent).

### Root Foraging and Architecture

Plants respond to nitrogen heterogeneity through developmental plasticity.

- **Local nitrate stimulation**: A patch of moderate nitrate stimulates lateral root elongation and proliferation. This response involves **NRT1.1** (acting as a sensor and auxin-transport modulator), the transcription factor **ANR1** (a MADS-box factor), and auxin signaling.
- **High uniform nitrate or high plant N status**: Inhibits lateral root elongation (the "systemic repression" pathway), mediated by shoot-derived and root-derived signals.
- **N starvation**: Promotes increased root-to-shoot ratio, enhanced root hair length and density, and sometimes deeper rooting for mobile nitrate.
- **Root hair and architecture modifications** improve capture of immobile ammonium and organic N by increasing absorptive surface area.

$$\text{Root:shoot ratio}=\frac{\text{Root dry mass}}{\text{Shoot dry mass}}$$

Under low N, the optimal partitioning shifts toward roots (a **functional equilibrium** model).

### Nitrate Signaling and Regulatory Networks

#### The Primary Nitrate Response

Nitrate triggers rapid transcriptional changes (hundreds of genes within minutes) independent of its metabolism.

**Key components**

| Component | Role |
| --- | --- |
| **NRT1.1 (NPF6.3)** | Transporter and sensor ("transceptor") |
| **NLP6 and NLP7** (NIN-LIKE PROTEINS) | Transcription factors that, on nitrate sensing, accumulate in the nucleus and activate nitrate-responsive genes (including NRT2.1, NIA1, NIR) |
| **Calcium signaling (CPK10, CPK30, CPK32)** | Nitrate-triggered Ca²⁺ signals phosphorylate NLP7 and other targets |
| **LBD37/38/39, TGA1/4, SPL9** | Transcriptional regulators that modulate responses and repress some genes |
| **NRG2** | A regulator that acts in the nitrate pathway (including with NLP7) |
| **HRS1/HHO transcription factors** | Link N and P starvation signaling |
| **BT1/BT2 (BTB proteins)** | Modulate nitrate and N use efficiency |
| **miR393/AFB3** | Controls root architectural response through auxin signaling |

#### Systemic N Signaling

- **Shoot-to-root signals** convey whole-plant N status. In *Arabidopsis*, **CEP peptides (C-terminally encoded peptides)** produced by N-starved roots are perceived by shoot receptor kinases (CEPR1/2), leading to shoot-derived polypeptides (**CEPD**) that move to roots and upregulate nitrate transporters (for example, NRT2.1) in N-rich regions, enabling **compensatory uptake**.
- **Glutamine and other amino acids** act as phloem-borne feedback signals of N sufficiency.
- **Cytokinins** (trans-zeatin, produced in roots in response to nitrate by IPT3 and CYP735A) travel in the xylem to the shoot to promote growth and adjust N-responsive gene expression.
- **Sugars and the trehalose-6-phosphate (T6P)/TOR/SnRK1 pathways** integrate carbon and nitrogen status.
- **Hormones** (auxin, ABA, ethylene, strigolactones) modulate root response to N.

[Inference: the complete network of nitrate signaling, particularly the integration among local and systemic components, continues to be refined, and many details have been shown mainly in *Arabidopsis*.]

```mermaid
flowchart TD
    A["External nitrate"] --> B["NRT1.1 transceptor and nitrate-triggered Ca2+ signal"]
    B --> C["CPK kinases phosphorylate NLP7"]
    C --> D["NLP6/7 in nucleus"]
    D --> E["Induced: NRT2.1, NIA1, NIR, assimilatory genes"]
    D --> F["Root architecture changes via auxin"]
    D --> G["Cytokinin biosynthesis (IPT3)"]
    G --> H["Trans-zeatin to shoot: growth coordination"]
    I["N-starved root region"] --> J["CEP peptides to shoot"]
    J --> K["CEPR1/2 receptors, CEPD shoot signals"]
    K --> L["Upregulation of NRT2.1 in roots with nitrate"]
    M["Shoot N sufficiency: glutamine"] --> N["Phloem feedback: reduced uptake"]
```

### Long-Distance Transport and Remobilization

#### Xylem Transport

Nitrogen moves from roots to shoots in the xylem as $NO_3^-$ (in nitrate-transporting species), amino acids and amides (glutamine, asparagine), or ureides. Nitrate loading into xylem uses **NRT1.5/NPF7.3** and anion channels such as **SLAH1/SLAH3**, and unloading from xylem into leaf cells uses **NRT1.4** and other transporters. Transpiration drives the bulk flow of xylem sap (by cohesion–tension).

#### Phloem Transport and Remobilization

- N is redistributed in the phloem, mainly as amino acids (glutamine, asparagine, glutamate) in phloem sap.
- During **leaf senescence** and **grain filling**, proteins (especially Rubisco, which can comprise a large share of leaf N) are degraded, and the released amino acids are exported in the phloem to developing seeds and young leaves. This **remobilization** can supply a large proportion of grain N in cereals (often cited at 50–90%, depending on species and conditions).
- **Amino acid transporters** (AAPs, UMAMITs, LHTs) and **GS1** (which regenerates glutamine in senescing leaves) are key.

**Example**

A wheat crop has total above-ground N at anthesis of $140\ \text{kg N ha}^{-1}$ and grain N at harvest of $160\ \text{kg N ha}^{-1}$, with post-anthesis N uptake of $50\ \text{kg N ha}^{-1}$. Estimate the contribution of remobilized N to the grain.

$$\text{Remobilized}=160-50=110\ \text{kg N ha}^{-1}$$



$$\text{Share of grain N}=\frac{110}{160}\times100=68.75\%$$

**Output**

About 69% of grain N comes from remobilization of N stored before anthesis, and 31% from post-anthesis uptake. This illustrates the importance of N storage and remobilization in yield and grain protein.

#### Storage

Excess nitrate is stored in **vacuoles** (via CLCa and NRT1.x family members), forming a buffer that can be remobilized during N shortage. Storage proteins (vegetative storage proteins, VSPs) and Rubisco serve as N reserves, and seeds accumulate storage proteins.

### Plant Nitrogen Use Efficiency (NUE)

#### Definitions

| Metric | Formula | Interpretation |
| --- | --- | --- |
| **N uptake efficiency (NUpE)** | $\dfrac{N_{plant}}{N_{supply}}$ | Fraction of available N captured |
| **N utilization efficiency (NUtE)** | $\dfrac{\text{Yield}}{N_{plant}}$ | Yield produced per unit N in the plant |
| **NUE** | $NUpE\times NUtE=\dfrac{\text{Yield}}{N_{supply}}$ | Overall efficiency |
| **Agronomic efficiency (AE)** | $\dfrac{Y_N-Y_0}{N_{applied}}$ | Extra yield per unit fertilizer N |
| **Apparent recovery efficiency (ARE)** | $\dfrac{N_{up,N}-N_{up,0}}{N_{applied}}\times100$ | Percent of applied N recovered |
| **Partial factor productivity (PFP)** | $\dfrac{Y_N}{N_{applied}}$ | Yield per unit N applied |

Here $Y_N$ and $Y_0$ are yields with and without N fertilizer, and $N_{up,N}$ and $N_{up,0}$ are the plant N uptake with and without N.

**Example**

A maize field yields $9.5\ \text{t ha}^{-1}$ with $180\ \text{kg N ha}^{-1}$ fertilizer and $5.0\ \text{t ha}^{-1}$ with no N. Plant N uptake is $170\ \text{kg N ha}^{-1}$ (fertilized) and $75\ \text{kg N ha}^{-1}$ (unfertilized). Compute AE, ARE, and PFP.

$$AE=\frac{9500-5000}{180}=25\ \text{kg grain per kg N}$$



$$ARE=\frac{170-75}{180}\times100=52.8\%$$



$$PFP=\frac{9500}{180}=52.8\ \text{kg grain per kg N}$$

**Output**

Agronomic efficiency is $25\ \text{kg kg}^{-1}$, apparent recovery is about 53%, and partial factor productivity is about $53\ \text{kg kg}^{-1}$. Values in this range are within commonly reported ranges for good management, although regional averages are often lower.

#### Where Does Applied N Go?

**Example**

Of $200\ \text{kg N ha}^{-1}$ applied, 90 kg is taken up by the crop, 50 kg stays in soil organic and mineral pools, and the rest is lost.

$$\text{Lost}=200-90-50=60\ \text{kg N ha}^{-1}$$



$$\text{Crop recovery}=\frac{90}{200}=45\%,\qquad\text{Loss fraction}=\frac{60}{200}=30\%$$

**Output**

The crop recovers 45%, 25% is retained in soil, and 30% is lost to leaching, runoff, volatilization, and denitrification. These losses contribute to **nitrate contamination of water**, **eutrophication**, and emissions of $N_2O$ (a greenhouse gas with a global warming potential roughly 270–300 times that of $CO_2$ over 100 years in recent assessments) and $NH_3$. The percentages are illustrative.

#### Strategies to Improve NUE

- **Agronomic**: The 4R framework (right source, rate, time, place), split applications, banding, nitrification inhibitors (for example, nitrapyrin, DCD), urease inhibitors (NBPT), controlled-release fertilizers, precision application, cover crops, and legume rotations.
- **Genetic**: Selecting or engineering cultivars with improved root architecture, N transporters (for example, rice NRT1.1B variants that enhance nitrate use, **DEP1**, **GRF4** and **DELLA** regulation of N–C balance in semi-dwarf cereals), improved remobilization, and enhanced N assimilation (for example, alanine aminotransferase overexpression in some studies) [Inference: field-scale effects of transgenic traits often differ from greenhouse results].
- **Biological**: Optimizing legume–rhizobia pairs, mycorrhizal management, and plant growth-promoting rhizobacteria.
- **Biological nitrification inhibition (BNI)**: Some plants (for example, *Brachiaria* grasses, sorghum) exude compounds that suppress soil nitrifiers, reducing nitrate losses [Inference: field significance is still being established].

### Plant Nitrogen Acquisition Pathway Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 560" width="780" height="560" font-family="Arial, Helvetica, sans-serif">
<title>Plant Nitrogen Acquisition Pathways (svg_diagram)</title>
<rect x="0" y="0" width="780" height="560" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Plant Nitrogen Acquisition Pathways (svg_diagram)</text>

<rect x="20" y="360" width="740" height="180" rx="8" fill="#e8dcd0" stroke="#5d4037" stroke-width="2" />
<text x="390" y="385" text-anchor="middle" font-size="14" font-weight="bold" fill="#3e2723">Soil nitrogen sources</text>
<text x="140" y="420" text-anchor="middle" font-size="12" fill="#3e2723">NO₃⁻ (mass flow)</text>
<text x="300" y="420" text-anchor="middle" font-size="12" fill="#3e2723">NH₄⁺ (diffusion)</text>
<text x="470" y="420" text-anchor="middle" font-size="12" fill="#3e2723">Amino acids, urea</text>
<text x="650" y="420" text-anchor="middle" font-size="12" fill="#3e2723">N₂ (fixing microbes)</text>
<text x="390" y="520" text-anchor="middle" font-size="11" fill="#555555">Mineralization, nitrification, denitrification, and leaching shape soil N availability</text>

<rect x="60" y="445" width="150" height="50" rx="6" fill="#d7ccc8" stroke="#5d4037" />
<text x="135" y="466" text-anchor="middle" font-size="11" fill="#3e2723">NRT1/NPF, NRT2</text>
<text x="135" y="482" text-anchor="middle" font-size="11" fill="#3e2723">2H⁺/NO₃⁻ symport</text>
<rect x="230" y="445" width="150" height="50" rx="6" fill="#d7ccc8" stroke="#5d4037" />
<text x="305" y="466" text-anchor="middle" font-size="11" fill="#3e2723">AMT1 transporters</text>
<text x="305" y="482" text-anchor="middle" font-size="11" fill="#3e2723">NH₄⁺ uniport</text>
<rect x="400" y="445" width="150" height="50" rx="6" fill="#d7ccc8" stroke="#5d4037" />
<text x="475" y="466" text-anchor="middle" font-size="11" fill="#3e2723">AAP, DUR3, PTR</text>
<text x="475" y="482" text-anchor="middle" font-size="11" fill="#3e2723">organic N uptake</text>
<rect x="570" y="445" width="160" height="50" rx="6" fill="#d7ccc8" stroke="#5d4037" />
<text x="650" y="466" text-anchor="middle" font-size="11" fill="#3e2723">Rhizobia in nodules</text>
<text x="650" y="482" text-anchor="middle" font-size="11" fill="#3e2723">nitrogenase → NH₃</text>

<line x1="135" y1="440" x2="135" y2="335" stroke="#2874a6" stroke-width="2" />
<polygon points="135,328 128,342 142,342" fill="#2874a6" />
<line x1="305" y1="440" x2="305" y2="335" stroke="#2874a6" stroke-width="2" />
<polygon points="305,328 298,342 312,342" fill="#2874a6" />
<line x1="475" y1="440" x2="475" y2="335" stroke="#2874a6" stroke-width="2" />
<polygon points="475,328 468,342 482,342" fill="#2874a6" />
<line x1="650" y1="440" x2="650" y2="335" stroke="#2874a6" stroke-width="2" />
<polygon points="650,328 643,342 657,342" fill="#2874a6" />

<rect x="60" y="215" width="670" height="110" rx="8" fill="#e9f7ef" stroke="#1e8449" stroke-width="2" />
<text x="395" y="240" text-anchor="middle" font-size="14" font-weight="bold" fill="#145a32">Assimilation</text>
<text x="395" y="262" text-anchor="middle" font-size="12" fill="#145a32">NO₃⁻ → (NR, cytosol) → NO₂⁻ → (NiR, plastid) → NH₄⁺</text>
<text x="395" y="284" text-anchor="middle" font-size="12" fill="#145a32">NH₄⁺ + Glu + ATP → (GS) → Gln; Gln + 2-OG → (GOGAT) → 2 Glu</text>
<text x="395" y="306" text-anchor="middle" font-size="12" fill="#145a32">Transamination → other amino acids; asparagine, ureides for transport</text>

<line x1="395" y1="210" x2="395" y2="150" stroke="#a04000" stroke-width="3" />
<polygon points="395,142 387,158 403,158" fill="#a04000" />
<text x="410" y="185" font-size="11" fill="#7e5109">xylem and phloem transport</text>

<ellipse cx="395" cy="95" rx="270" ry="45" fill="#a9dfbf" stroke="#1e8449" stroke-width="2" />
<text x="395" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#145a32">Shoot: proteins, chlorophyll, nucleic acids</text>
<text x="395" y="110" text-anchor="middle" font-size="11" fill="#145a32">Remobilization from senescing leaves to seeds and young organs</text>


<text x="390" y="548" text-anchor="middle" font-size="11" fill="`#555555`">Mycorrhizal hyphae extend all root uptake routes; signaling coordinates uptake with N status</text>

</svg>

### Regulation by Environment and Plant Status

| Factor | Effect on N Acquisition | Mechanism |
| --- | --- | --- |
| **Light and photosynthesis** | Increases NR activity and nitrate uptake | Supplies reductant, sugars, and transcriptional signals |
| **Temperature** | Low temperatures reduce uptake and assimilation; extreme heat also decreases uptake | Slower enzyme and transporter kinetics, reduced root growth, reduced mineralization |
| **Soil pH** | Affects nitrification, availability of Mo, and rhizosphere processes | Nitrifiers decline below about pH 5.5, so ammonium may dominate in acidic soils |
| **Soil water and oxygen** | Drought limits mass flow; waterlogging inhibits nitrification and promotes denitrification | Oxygen limitation suppresses respiration and $H^+$-ATPase activity |
| **Salinity** | Chloride competes with nitrate uptake | Shared anion transport routes |
| **Carbon supply** | High sugar status increases uptake and assimilation | Sugar signaling via T6P, TOR, and SnRK1 |
| **Plant developmental stage** | Demand peaks during rapid vegetative growth and grain fill | Sink strength and remobilization |
| **Elevated atmospheric $CO_2$** | Often reduces tissue N concentration and may inhibit shoot nitrate assimilation under some conditions [Inference: findings remain debated] | Altered photorespiration and source–sink balance |
| **Molybdenum, iron, and sulfur supply** | Required for NR, NiR, nitrogenase, and N-assimilatory enzymes | Cofactor availability |

#### Photorespiration and Ammonium Recycling

In C3 leaves, photorespiration releases large amounts of $NH_4^+$ (in the glycine decarboxylase reaction), often an order of magnitude more than primary nitrate reduction. This ammonium is reassimilated by **GS2/GOGAT** in the chloroplast, an important but energetically costly cycle.

### Measurement Techniques

| Technique | Purpose | Notes |
| --- | --- | --- |
| **Hydroponic depletion assay** | Measure uptake kinetics ($V_{max}$, $K_m$) | Monitor solution concentration over time using spectrophotometric or ion-chromatography methods |
| **$^{15}N$ labeling** ($^{15}NO_3^-$, $^{15}NH_4^+$) | Uptake rates, partitioning, and fate | Mass spectrometry (IRMS) |
| **Ion-selective microelectrodes (MIFE)** | Net fluxes of $NO_3^-$, $NH_4^+$, and $H^+$ at root surfaces | Non-invasive, spatially resolved |
| **Electrophysiology and Xenopus oocyte assays** | Characterize transporters | Two-electrode voltage clamp, $^{15}N$ uptake |
| **Nitrate reductase in vivo assay** | Estimate NR activity | Measures nitrite production in intact tissue |
| **Enzyme assays** (GS, GOGAT, NR) | Activity of assimilatory enzymes | Spectrophotometric |
| **Tissue and sap analysis** | Nitrate, amino acids, total N | Kjeldahl, Dumas combustion, HPLC |
| **SPAD meters and canopy sensing** | Estimate leaf chlorophyll and N status in the field | Calibration needed per crop |
| **Gene expression and reporter lines** | Study regulation of transporters and signaling genes | qPCR, RNA-seq, promoter::reporter fusions |
| **Acetylene reduction and $^{15}N$ abundance** | Quantify symbiotic fixation | See nitrogen fixation section |

#### Kjeldahl and Dumas Methods

- **Kjeldahl**: Digests organic N to ammonium with concentrated sulfuric acid and a catalyst, followed by distillation and titration. It does not quantify nitrate N unless modified.
- **Dumas (combustion)**: Complete combustion converts all N forms to $N_2$, which is measured by thermal conductivity. It is faster and includes nitrate N.

Protein is often estimated by multiplying total N by a conversion factor (commonly 6.25, which assumes about 16% N in protein, but with species- and tissue-specific variation, such as 5.7 for wheat).

**Example**

A wheat grain sample has $2.1\%$ N. Estimate crude protein using the factor 5.7.

$$\text{Protein}=2.1\times5.7=11.97\%$$

**Output**

Crude protein is about 12.0%. The same sample using 6.25 would give 13.1%, which illustrates why the factor must be stated.

### Computational Example: Nitrate Uptake and Assimilation Model

The following Python script models (1) dual-system nitrate uptake kinetics with feedback inhibition by internal N, and (2) the depletion of a hydroponic solution over time, using simple assumptions. All parameters are illustrative.

```python
import numpy as np
import matplotlib.pyplot as plt

# ---------------- Parameters (illustrative) ----------------
VMAX_H, KM_H = 6.0, 50.0        # HATS: umol g-1 h-1, uM
VMAX_L, KM_L = 40.0, 10000.0    # LATS: umol g-1 h-1, uM
ROOT_MASS = 2.0                 # g fresh root mass
VOLUME = 5.0                    # L of solution
C0 = 1000.0                     # initial nitrate, uM
K_FEEDBACK = 500.0              # internal N pool (umol/g) at half-inhibition of HATS
ASSIM_RATE = 0.15               # fraction of internal pool assimilated per hour
DT = 0.01                       # hours
T_END = 24.0                    # hours


def uptake_rate(c_ext, internal_pool):
    """Total uptake (umol g-1 h-1) with feedback inhibition of the HATS."""
    inhibition = 1.0 / (1.0 + internal_pool / K_FEEDBACK)
    v_h = VMAX_H * c_ext / (KM_H + c_ext) * inhibition
    v_l = VMAX_L * c_ext / (KM_L + c_ext)
    return v_h + v_l, v_h, v_l


def simulate():
    steps = int(T_END / DT)
    c = C0               # uM (= umol/L)
    pool = 0.0           # internal unassimilated N, umol per g root
    t_list, c_list, pool_list, vh_list, vl_list = [], [], [], [], []
    for i in range(steps):
        v_tot, v_h, v_l = uptake_rate(c, pool)
        removed = v_tot * ROOT_MASS * DT                  # umol removed from solution
        c = max(c - removed / VOLUME, 0.0)                # uM
        pool += v_tot * DT - ASSIM_RATE * pool * DT       # accumulation minus assimilation
        if i % 50 == 0:
            t_list.append(i * DT)
            c_list.append(c)
            pool_list.append(pool)
            vh_list.append(v_h)
            vl_list.append(v_l)
    return map(np.array, (t_list, c_list, pool_list, vh_list, vl_list))


t, c, pool, vh, vl = simulate()

fig, ax = plt.subplots(1, 3, figsize=(14, 4))
ax[0].plot(t, c)
ax[0].set_xlabel("Time (h)")
ax[0].set_ylabel("External nitrate (uM)")
ax[0].set_title("Solution depletion")

ax[1].plot(t, vh, label="HATS")
ax[1].plot(t, vl, label="LATS")
ax[1].set_xlabel("Time (h)")
ax[1].set_ylabel("Uptake (umol g-1 h-1)")
ax[1].set_title("Transport system contributions")
ax[1].legend()

ax[2].plot(t, pool)
ax[2].set_xlabel("Time (h)")
ax[2].set_ylabel("Internal N pool (umol g-1)")
ax[2].set_title("Internal pool (feedback signal)")

plt.tight_layout()
plt.show()

print(f"Final external nitrate: {c[-1]:.1f} uM")
print(f"Final internal pool: {pool[-1]:.1f} umol/g")
```

**Output**

In this simplified model, external nitrate falls from 1000 µM toward low values as the roots deplete the solution. Early uptake is dominated by the LATS because the external concentration is high relative to the LATS $K_m$ only partly (the LATS saturates slowly), while as the concentration falls toward the HATS $K_m$ the HATS accounts for a larger share of the remaining uptake. The internal pool rises and then declines as assimilation catches up, and the feedback term reduces HATS activity when the pool is large. The printed final values depend on the illustrative parameters and on the finite solution volume. The model omits efflux, nitrate reduction details, root growth, and regulation by shoot signals, so it demonstrates qualitative behavior only [Inference: quantitative predictions would require calibrated parameters].

### Agricultural and Ecological Implications

**Key Points**

- **Fertilizer production**: The Haber–Bosch process converts $N_2$ and $H_2$ to $NH_3$ at high temperature and pressure ($N_2+3H_2\rightleftharpoons2NH_3$) and supports a large fraction of global food production. It consumes substantial fossil energy and results in significant greenhouse gas emissions.
- **Environmental N cascade**: Reactive N lost from agriculture contributes to nitrate in groundwater, eutrophication, hypoxic zones, $N_2O$ emissions, and atmospheric $NH_3$ and $NO_x$ pollution.
- **Crop rotations and intercropping** with legumes reduce fertilizer needs and improve soil health.
- **Cereal nitrogen fixation engineering**: Efforts include transferring nitrogenase genes to plant organelles, engineering nodulation signaling into cereals, and enhancing associative fixation [Inference: these remain research goals and are not yet commercial].
- **Ecosystem N limitation**: Many terrestrial ecosystems are N-limited, so plant N acquisition strategies (mycorrhizae, N fixation, root foraging, organic N uptake) shape community composition and productivity. Atmospheric N deposition can shift species composition and reduce diversity.
- **Climate change interactions**: Elevated $CO_2$, warming, and altered precipitation modify N supply, plant demand, and N losses.

### Common Misconceptions

- **"Plants can use atmospheric nitrogen directly."** Only certain prokaryotes (alone or in symbiosis with plants) can reduce $N_2$. Plants rely on fixed N from soil, fertilizer, or symbiotic partners.
- **"Nitrate and ammonium are interchangeable for plants."** They differ in transport, energetics, rhizosphere effects, signaling, and toxicity risk, so plant responses differ.
- **"All N is reduced in the leaves."** The site of nitrate reduction depends on species, N supply, and conditions, and roots can carry out much of it.
- **"Legumes always enrich soil with nitrogen."** Net benefit depends on the share of N from fixation and how much N is removed in the harvested product. Residues and rotations determine the return.
- **"More N fertilizer always increases yield."** Yield follows a diminishing-returns curve, and excess N causes lodging, disease susceptibility, delayed maturity, and environmental losses.
- **"Plants take up only inorganic N."** Many plants take up amino acids, peptides, and urea, especially in N-limited ecosystems, directly or through mycorrhizal fungi.
- **"Nodules fix N regardless of conditions."** Nodulation and fixation are regulated by plant N status, nitrate, drought, oxygen supply, carbon availability, and autoregulation.
- **"Nitrate uptake is passive."** Nitrate is an anion entering a negatively charged cell, so uptake against the electrochemical gradient requires $H^+$ symport and metabolic energy.

### Conclusion

Plant nitrogen acquisition integrates soil biogeochemistry, root foraging, membrane transport, microbial symbiosis, and metabolic assimilation under tight regulation by local and systemic signals. Nitrate and ammonium are absorbed through specialized high- and low-affinity transporters energized by the proton gradient, then converted to amino acids through NR, NiR, and GS–GOGAT. Legumes and a few other plants supplement soil N with symbiotic fixation by nitrogenase in nodules, which requires careful oxygen management and is controlled by autoregulation. Mycorrhizal fungi extend access to inorganic and organic N, and long-distance transport and remobilization allocate N to growing tissues and seeds. Because crop N use efficiency is limited and N losses cause serious environmental harm, improving acquisition through management, breeding, and biological strategies remains a central objective in plant biology and sustainable agriculture.

### Related Topics

- **Essential mineral nutrients and nutrient deficiencies**
- **Soil properties, pH, and cation exchange capacity**
- **Biological nitrogen fixation and nodulation signaling**
- **Nitrate transporters and nitrate sensing** (NRT1.1, NRT2, NLP7)
- **Ammonium transporters and ammonium toxicity**
- **Nitrate reductase, nitrite reductase, and GS–GOGAT**
- **Mycorrhizal symbiosis and nutrient exchange**
- **Phloem transport and nutrient remobilization**
- **Cohesion–Tension theory and xylem transport**
- **Root system architecture and foraging**
- **Nitrogen use efficiency and precision fertilization**
- **Nitrogen cycle, denitrification, and greenhouse gas emissions**
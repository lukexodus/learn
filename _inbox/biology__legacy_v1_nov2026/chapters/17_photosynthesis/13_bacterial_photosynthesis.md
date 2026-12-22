## Bacterial Photosynthesis


### Learning Roadmap and Prerequisites

Bacterial photosynthesis is the conversion of light energy into chemical energy by prokaryotes. It includes the oxygenic photosynthesis of cyanobacteria and several anoxygenic types that do not produce O₂. The prerequisites below are refreshed first because each one explains a component or a design choice in the systems that follow.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| Redox potential | $E^{\circ\prime}$ (in volts) measures a molecule's tendency to accept electrons. More negative means a stronger electron donor. The free energy change is $\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$. | Every bacterial photosystem is described by where its electron donors and acceptors sit on this scale. |
| Chemiosmosis | Electron transport pumps protons across a membrane, and ATP synthase uses the resulting proton motive force to make ATP. | Bacterial photosynthetic membranes make ATP this way. |
| Photon energy | $E = hc/\lambda$. Longer wavelengths carry less energy per photon. | Bacteriochlorophylls absorb in the near-infrared, where photons carry less energy. |
| Chlorophyll structure | Chlorophylls are tetrapyrrole rings with a central Mg²⁺ ion and a phytyl or related tail. Small changes to the ring shift the absorption spectrum. | Bacteriochlorophylls are chemically modified chlorophylls. |
| Reaction center and antenna concept | Most pigments harvest light and funnel excitation energy to a small number of reaction center pigments, where charge separation occurs. | Every phototroph uses this division of labor, but the architecture differs among bacteria. |
| Quinones and cytochromes | Quinones carry electrons and protons within membranes. Cytochromes carry single electrons through heme groups. | These are the mobile and fixed carriers in cyclic electron transport. |
| Carbon fixation pathways | Autotrophs fix CO₂ by the Calvin–Benson cycle or by alternative pathways. | Anoxygenic phototrophs use several different routes. |
| Prokaryotic membrane organization | Bacteria have no chloroplasts. Photosynthetic membranes are infoldings of the plasma membrane or specialized structures. | Explains where the machinery sits in the cell. |

We need these first because bacterial photosynthesis is not a single pathway. It is a group of related solutions to one problem: how to use light to build a proton gradient and, in many cases, a supply of reducing power.

### Concrete Starting Point: Solar Panels of Different Designs

| Analogy | Biological counterpart |
| --- | --- |
| Panels that charge a battery only (no external fuel needed) | Cyclic photophosphorylation in purple bacteria: light makes ATP by recycling electrons |
| A second, separate input needed to make a different product | External electron donors (sulfide, organic acids, H₂) needed to make reducing power |
| Large collector dishes that feed a small central receiver | Antenna complexes feeding a reaction center |
| Panels tuned to different colors of light | Pigments absorbing in different spectral regions (visible, near-infrared) |
| A design that draws power from water itself | Cyanobacterial oxygenic photosynthesis |
| A simple pump powered by light with no wiring at all | Retinal-based proton pumps (proteorhodopsin) |

**Principle extracted:** All bacterial phototrophs convert light into a membrane potential and a proton gradient. They differ in the type of reaction center, the source of electrons, the products made, and whether O₂ is evolved.

### Definition and Overview

**Bacterial photosynthesis** is the use of light energy by prokaryotes to drive electron transport and ATP synthesis, usually coupled to carbon fixation.

#### Types of bacterial phototrophy

| Type | Reaction centers | Chlorophyll pigment | Electron donor | O₂ evolved | Examples |
| --- | --- | --- | --- | --- | --- |
| **Oxygenic photosynthesis** | PSII and PSI in series | Chlorophyll *a* (some also *b*, *d*, *f*) | H₂O | Yes | Cyanobacteria (*Synechocystis*, *Prochlorococcus*) |
| **Anoxygenic, type II reaction center** | One (quinone type, related to PSII) | Bacteriochlorophyll *a* or *b* | H₂S, organic compounds, Fe²⁺, H₂ and others | No | Purple bacteria, filamentous anoxygenic phototrophs (Chloroflexota), Gemmatimonadota |
| **Anoxygenic, type I reaction center** | One (iron–sulfur type, related to PSI) | Bacteriochlorophyll *a* and chlorophyll *a*-like (in Chl *a* derivatives), plus bacteriochlorophylls *c*, *d*, *e* in antennas | H₂S, S⁰, thiosulfate, H₂, Fe²⁺ | No | Green sulfur bacteria (Chlorobiaceae), heliobacteria, Chloracidobacteria |
| **Rhodopsin-based phototrophy** | None (a retinal protein pump) | Retinal (not a tetrapyrrole) | None (energy conversion only) | No | Proteorhodopsin-bearing marine bacteria, halobacteria (archaea) |
| **Aerobic anoxygenic phototrophy (AAP)** | Type II | Bacteriochlorophyll *a* | Organic compounds (photoheterotrophy) | No | Marine *Roseobacter* group, *Erythrobacter* |

**Key Points**

- Reaction centers fall into two families: **type II** (quinone-type, related to PSII) and **type I** (iron–sulfur-type, related to PSI). Cyanobacteria are the only bacteria known to use both in series.
- Anoxygenic phototrophs generally have only one reaction center, so they cannot extract electrons from water.
- Rhodopsin-based phototrophy is a separate evolutionary solution that does not involve chlorophyll.

```mermaid
flowchart TD
    BP["Bacterial phototrophy"] --> CHL["Chlorophyll-based"]
    BP --> RET["Retinal-based"]
    CHL --> OXY["Oxygenic: PSII + PSI in series"]
    CHL --> ANOXY["Anoxygenic: one reaction center"]
    ANOXY --> T2["Type II: purple bacteria, Chloroflexota, AAP"]
    ANOXY --> T1["Type I: green sulfur bacteria, heliobacteria"]
    RET --> PR["Proteorhodopsin and relatives: light-driven H+ pump"]
```

### Historical Background

| Experiment or discovery | Finding |
| --- | --- |
| Engelmann (1883) | Using motile bacteria as oxygen sensors along an illuminated algal filament, showed that O₂ release is localized to chloroplasts and depends on wavelength. He also described purple bacteria that moved toward light and responded to infrared wavelengths |
| Winogradsky (1880s–1890s) | Described chemolithotrophic and phototrophic sulfur bacteria and their ecological role |
| van Niel (1930s) | Compared purple sulfur bacteria and green plants and proposed that photosynthesis is a light-driven transfer of hydrogen from a donor ($H_2A$) to $CO_2$, with water as one possible donor. This predicted that O₂ in plants comes from water |
| Frenkel (1954) and Arnon and colleagues (1954–1955) | Showed light-dependent ATP formation (photophosphorylation) in preparations from photosynthetic bacteria and chloroplasts |
| Deisenhofer, Huber, Michel (1984–1985) | Determined the first high-resolution crystal structure of a membrane protein complex, the reaction center of *Blastochloris viridis*; Nobel Prize in Chemistry 1988 |
| Oesterhelt and Stoeckenius (1971–1973) | Identified bacteriorhodopsin as a light-driven proton pump in *Halobacterium* |
| Béjà and colleagues (2000) | Discovered proteorhodopsin in marine bacteria by metagenomic analysis |
| Kiang, Zhang and colleagues (late 1990s–2000s) | Characterized aerobic anoxygenic phototrophs in the ocean |
| Chen and colleagues (2010) and later | Described chlorophyll *f* and far-red light photosynthesis in cyanobacteria |

### Light Harvesting: Pigments and Antenna Systems

#### Bacteriochlorophylls

Bacteriochlorophylls (BChl) differ from chlorophyll *a* by modifications to the tetrapyrrole ring, which shift absorption toward longer wavelengths.

| Pigment | Approximate absorption maxima (in vivo, nm) | Organisms |
| --- | --- | --- |
| Chlorophyll *a* | About 430 and 680 | Cyanobacteria |
| Chlorophyll *d* | About 710 | *Acaryochloris marina* |
| Chlorophyll *f* | Up to about 720–750 (far-red) | Some cyanobacteria grown in far-red light |
| Bacteriochlorophyll *a* | About 800–810 and 850–870 (in LH2); about 870–890 (in LH1) | Purple bacteria, green sulfur bacteria (reaction center), others |
| Bacteriochlorophyll *b* | About 1020–1040 | *Blastochloris viridis* and a few purple bacteria |
| Bacteriochlorophylls *c*, *d*, *e* | About 720–760 (chlorosome antenna) | Green sulfur bacteria and green filamentous bacteria |
| Bacteriochlorophyll *g* | About 670–790 | Heliobacteria |

In vivo, the protein environment and pigment–pigment interactions shift these peaks by many nanometers from values in organic solvent. The numbers above are approximate.

Absorbing in the near-infrared allows bacteria to use wavelengths that are not absorbed by oxygenic phototrophs growing above them, which is an ecological advantage in stratified water columns and microbial mats.

**Worked Example 1: Photon energy at bacteriochlorophyll wavelengths**

At 870 nm:

$$E = \frac{hc}{\lambda} = \frac{(6.626\times10^{-34}\,\text{J s})(2.998\times10^{8}\,\text{m/s})}{870\times10^{-9}\,\text{m}} \approx 2.28\times10^{-19}\,\text{J}$$

Multiplying by Avogadro's number gives about 137 kJ/mol, or about 1.43 eV per photon. For comparison, a 680 nm photon carries about 176 kJ/mol. A bacterial reaction center therefore works with photons that carry about 22% less energy than those used by photosystem II.

**Interpretation:** The lower photon energy explains why purple bacteria use a single reaction center with a modest electron-transfer span, rather than the two-step boost used to reach NADP⁺ in oxygenic photosynthesis.

#### Antenna complexes in purple bacteria

| Complex | Description |
| --- | --- |
| **LH1** | A ring (often 16 αβ-subunit pairs) surrounding the reaction center, with BChl *a* absorbing near 870–890 nm. In some species, LH1 forms a closed ring; in others, an open ring that has a gap for quinone exchange (often through the protein PufX or related proteins) |
| **RC–LH1 core complex** | The reaction center enclosed by LH1. Some species have a dimeric core complex |
| **LH2** | Peripheral ring complexes (often 8 or 9 αβ pairs) with two BChl *a* rings absorbing near 800 nm (B800) and 850 nm (B850). LH2 transfers energy to LH1 |
| **LH3** | A variant of LH2 with different absorption (for example at about 820 nm), expressed at low light in some species |

**Energy flow:** carotenoid and B800 → B850 (LH2) → B875 (LH1) → reaction center special pair. Each transfer step moves to a lower-energy excited state, which funnels the excitation inward. Transfer times between rings are on the order of picoseconds, and the overall trapping time at the reaction center is typically in the range of tens of picoseconds. These values vary with species and conditions.

#### Antennas in green sulfur bacteria: chlorosomes

| Feature | Description |
| --- | --- |
| **Chlorosome** | A large, oblong, lipid-monolayer-bound body attached to the cytoplasmic side of the plasma membrane. It contains tens of thousands of BChl *c*, *d*, or *e* molecules |
| **Self-assembled pigment aggregates** | Pigments are organized largely by pigment–pigment interactions into rod-like or lamellar structures with relatively little protein, in contrast to the protein-bound pigments of other antennas |
| **Baseplate** | A BChl *a*-protein layer connecting the chlorosome to the membrane |
| **FMO protein** | The Fenna–Matthews–Olson protein is a water-soluble trimer, each subunit binding seven or eight BChl *a* molecules, that conducts energy from the baseplate to the reaction center in the membrane |
| **Ecological meaning** | Chlorosomes allow growth at very low light intensities, for example at depth in stratified lakes and in the Black Sea chemocline |

**Energy flow in green sulfur bacteria:** chlorosome (BChl *c/d/e*) → baseplate (BChl *a*) → FMO → reaction center. The FMO complex is a classic system for studies of quantum coherence in energy transfer. The functional significance of coherence at physiological conditions is debated. [Unverified]

#### Phycobilisomes in cyanobacteria

Cyanobacteria use phycobilisomes, large extramembrane complexes of phycobiliproteins (phycocyanin, allophycocyanin, and in some species phycoerythrin) that harvest light in the 500–650 nm region, where chlorophyll absorbs relatively weakly, and pass the energy to PSII and PSI.

| Antenna system | Pigments | Location | Organisms |
| --- | --- | --- | --- |
| LH1, LH2 | BChl *a*, carotenoids | Integral membrane | Purple bacteria |
| Chlorosome plus FMO | BChl *c/d/e* and *a* | Attached to membrane (chlorosome); soluble (FMO) | Green sulfur bacteria |
| Chlorosome (no FMO) | BChl *c/d/e* and *a* | Attached to membrane | Chloroflexota (green non-sulfur bacteria) |
| Phycobilisome | Phycobilins | Surface of thylakoid membrane | Most cyanobacteria |
| Chlorophyll-binding proteins (IsiA, Pcb, others) | Chlorophylls | Integral membrane | Some cyanobacteria under iron stress, *Prochlorococcus* |
| Core antenna (in the reaction center itself) | BChl *g* | Integral membrane | Heliobacteria |

### Type II Reaction Centers: Purple Bacteria

#### Structure of the reaction center

The purple bacterial reaction center (for example from *Rhodobacter sphaeroides* or *Blastochloris viridis*) is a membrane protein complex with three main subunits.

| Subunit | Role |
| --- | --- |
| **L and M** | Homologous transmembrane proteins forming the core and binding the cofactors in two pseudo-symmetric branches |
| **H** | A cytoplasmic subunit with a single transmembrane helix |
| **Cytochrome subunit (in some species, such as *B. viridis*)** | A tetraheme cytochrome *c* on the periplasmic side |

| Cofactor | Description |
| --- | --- |
| **Special pair (P870 or P960)** | A dimer of two BChl *a* (P870 in *R. sphaeroides*) or BChl *b* (P960 in *B. viridis*) molecules. It is the primary electron donor |
| **Accessory bacteriochlorophyll (B$_A$)** | Positioned between the special pair and bacteriopheophytin |
| **Bacteriopheophytin (H$_A$)** | A BChl lacking the central Mg²⁺ ion; the first stable acceptor |
| **Quinone Q$_A$** | A tightly bound one-electron acceptor (ubiquinone or menaquinone) |
| **Quinone Q$_B$** | A mobile, two-electron acceptor at the second site |
| **Non-heme Fe²⁺** | Located between Q$_A$ and Q$_B$; its role is thought to be structural and in modulating electron transfer |

Electron transfer proceeds mainly down one of the two pseudo-symmetric branches (the A branch). Why one branch is used and the other is largely inactive is a long-standing question in the field.

#### Primary photochemistry (stepwise)

1. An excitation arrives at the special pair (P), giving P*.
2. P* transfers an electron to the bacteriopheophytin (H$_A$) in about 3 ps, possibly through the accessory BChl as a transient intermediate. The exact mechanism (a superexchange or a sequential route) has been debated.
3. The electron moves from H$_A^-$ to Q$_A$ in about 200 ps.
4. The oxidized special pair (P⁺) is reduced by a cytochrome (a *c*-type cytochrome, either bound or a soluble cytochrome *c*$_2$) in microseconds.
5. From Q$_A^-$, the electron moves to Q$_B$ in about 100 µs.
6. After two photons have each delivered an electron, and with two protons taken up from the cytoplasm, Q$_B$ becomes quinol (Q$_B$H$_2$) and leaves the site.

$$Q_B + 2e^- + 2H^+_{cytoplasm} \longrightarrow Q_BH_2$$

The overall quantum yield of charge separation is close to 1 under ideal conditions, as nearly every absorbed photon that reaches the special pair produces stable charge separation.

**Worked Example 2: Energy stored in the primary charge separation**

For *R. sphaeroides*, the special pair has a midpoint potential of roughly +0.5 V (P⁺/P), and the excited state P*/P⁺ is about −0.7 V. The quinone Q$_A$ has $E^{\circ\prime}$ of about −0.05 to −0.1 V.

Energy stored in the state P⁺Q$_A^-$ relative to the ground state:

$$\Delta E \approx E_{P^+/P} - E_{Q_A/Q_A^-} \approx 0.5 - (-0.07) \approx 0.57\ \text{V}$$



$$\Delta G \approx -nF\Delta E \to \text{energy stored} \approx (1)(96{,}485)(0.57) \approx 55\ \text{kJ/mol}$$

Compared with a photon energy of about 137 kJ/mol at 870 nm:

$$\frac{55}{137} \approx 0.40$$

About 40% of the photon energy is stored in the first stable charge-separated state under these approximate values. Published estimates differ because they depend on the potentials assumed. The remainder is dissipated mainly in the rapid electron-transfer steps that make charge separation irreversible.

#### Cyclic electron transport in purple bacteria

Because there is only one reaction center, electrons are returned to the reaction center through the cytochrome *bc*₁ complex rather than being sent to a final acceptor.

| Component | Function |
| --- | --- |
| Reaction center | Light-driven reduction of ubiquinone to ubiquinol |
| **Ubiquinone pool (Q/QH₂)** | Mobile carriers in the membrane |
| **Cytochrome *bc*₁ complex** | Oxidizes ubiquinol, pumps protons through a Q cycle, passes electrons to cytochrome *c*₂ |
| **Cytochrome *c*₂ (or a membrane-bound cytochrome)** | Carries electrons to the reaction center special pair |
| **ATP synthase** | Uses the proton gradient to make ATP |

```mermaid
flowchart LR
    LIGHT["Light"] --> RC["Reaction center special pair P870"]
    RC -->|"e-"| QB["Quinone pool: Q to QH2 (takes 2 H+ from cytoplasm)"]
    QB --> BC1["Cytochrome bc1 (Q cycle pumps H+ to periplasm)"]
    BC1 -->|"e-"| C2["Cytochrome c2"]
    C2 -->|"e-"| RC
    BC1 -.->|"H+ gradient"| ATPS["ATP synthase makes ATP"]
```

The cycle gives a net transfer of protons across the membrane with no net electron consumption, so the process produces ATP but not reducing power. The cytochrome *bc*₁ complex is homologous to the cytochrome *bc*₁ complex of mitochondria, and the Q cycle follows the same logic as that of cytochrome *b*₆*f* in chloroplasts.

#### Making reducing power: reverse electron transport

Purple bacteria growing on electron donors with potentials more positive than NAD⁺/NADH (such as succinate, sulfide, thiosulfate, or Fe²⁺) must spend energy to make NAD(P)H.

| Strategy | Description |
| --- | --- |
| **Reverse electron transport** | Electrons from the donor enter the quinone pool, then flow "uphill" to NAD⁺ through NADH dehydrogenase (Complex I-like), driven by the proton motive force |
| **Transhydrogenase** | Converts NADH to NADPH using the proton gradient |
| **Direct reduction by low-potential donors** | Used when the donor is already strongly reducing, such as H₂ in some cases |

This means the ATP formed by cyclic photophosphorylation is also used to make reducing power, and explains why purple bacteria rely heavily on the quinone pool and the proton gradient for their entire energy economy.

**Worked Example 3: Free energy needed for reverse electron transport**

Reducing NAD⁺ ($E^{\circ\prime} = -0.32$ V) with electrons from the quinone pool ($E^{\circ\prime} \approx 0$ V for ubiquinone/ubiquinol):

$$\Delta E^{\circ\prime} = -0.32 - 0 = -0.32\ \text{V}$$



$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime} = -(2)(96{,}485)(-0.32) \approx +62\ \text{kJ/mol NADH}$$

If the proton motive force is 0.15 V and, as an illustration, 4 protons are required to be translocated per pair of electrons in Complex I running in reverse:

$$\text{Energy supplied} \approx 4 \times F \times 0.15 = 4(96{,}485)(0.15) \approx 58\ \text{kJ}$$

[Inference] This is close to the 62 kJ needed, which is consistent with the idea that the proton motive force can drive the uphill reaction. The proton stoichiometry and the pmf are assumed values for illustration, and measured values vary among organisms and conditions.

#### Photosynthetic membrane architecture in purple bacteria

| Feature | Description |
| --- | --- |
| **Intracytoplasmic membrane (ICM)** | The plasma membrane invaginates into vesicles (chromatophores), tubes, or stacked lamellae that increase surface area and house the photosynthetic machinery |
| **Chromatophore vesicles** | In *R. sphaeroides*, roughly spherical vesicles with a diameter of about 50 nm contain several RC–LH1 cores, many LH2 rings, cytochrome *bc*₁, and ATP synthase. Atomic-force microscopy and cryo-EM have given detailed pictures of this arrangement |
| **Orientation** | The inside of the vesicle corresponds to the periplasmic side, so protons are pumped into the vesicle interior |
| **Regulation of synthesis** | Pigment and protein synthesis are induced at low oxygen and modulated by light intensity (for example via the PrrA/PrrB and AppA/PpsR systems in *Rhodobacter*) |

### Type I Reaction Centers: Green Sulfur Bacteria and Heliobacteria

#### Green sulfur bacteria reaction center

| Feature | Description |
| --- | --- |
| Core | A homodimer of PscA proteins (in contrast to the PsaA/PsaB heterodimer of plant PSI) |
| Primary donor | P840, a dimer of BChl *a* and a chlorophyll *a*-like derivative (Chl *a* isomer, 8¹-hydroxy-Chl *a*) |
| Acceptors | A₀ (chlorophyll *a* derivative), then iron–sulfur clusters F$_X$, F$_A$, and F$_B$ (the last two on PscB) |
| Terminal acceptor | Ferredoxin |
| Donor to P840⁺ | Cytochrome *c*-551 (PscC, bound) and soluble cytochromes, fed by quinol oxidation through the cytochrome *bc* complex and by sulfur oxidation systems |

The low potential of the excited state (P840*, about −1.0 V or lower) means that electrons can be donated directly to ferredoxin ($E^{\circ\prime} \approx -0.5$ V or lower), which can reduce NAD⁺ via ferredoxin–NAD⁺ reductase and also drive reductive carboxylation reactions.

#### Electron flow

1. Light excites P840 to P840*.
2. The electron passes through A₀ and the iron–sulfur clusters to ferredoxin.
3. P840⁺ is re-reduced by cytochrome *c*-551.
4. Electrons for cytochrome *c*-551 come from the oxidation of sulfide, thiosulfate, or sulfur through sulfur-oxidizing enzymes (for example sulfide:quinone oxidoreductase, SQR, and the Dsr and Sox systems, depending on species), the quinone pool, and the cytochrome *bc* complex.
5. Reduced ferredoxin supplies electrons for NAD(P)H formation and for the reductive tricarboxylic acid cycle.

Green sulfur bacteria can operate in **linear** mode (electrons from sulfide to ferredoxin) and in **cyclic** mode (from ferredoxin back to the quinone pool, cytochrome *bc*, and P840⁺), which adds ATP formation.

```mermaid
flowchart LR
    SULF["H2S, S2O3(2-), S0"] --> SQR["Sulfur oxidation (SQR, Dsr, Sox)"]
    SQR --> Q["Quinone pool"]
    Q --> BC["Cytochrome bc complex (pumps H+)"]
    BC --> C551["Cytochrome c-551"]
    C551 --> P840["P840 reaction center (type I)"]
    LIGHT["Light via chlorosome and FMO"] --> P840
    P840 -->|"e-"| FD["Ferredoxin"]
    FD --> NADH["NAD(P)H and reductive TCA cycle"]
    FD -.->|"cyclic"| Q
```

#### Heliobacteria

Heliobacteria (Firmicutes, such as *Heliobacterium modesticaldum*) have the simplest known photosynthetic reaction center.

| Feature | Description |
| --- | --- |
| Core | A homodimer of PshA, which also binds the core antenna pigments (BChl *g*), so there is no separate antenna complex |
| Primary donor | P800, a BChl *g* dimer |
| Acceptors | Chlorophyll *a*-like (8¹-hydroxy-Chl *a* in the A₀ position) and iron–sulfur clusters |
| Pigment | Bacteriochlorophyll *g* |
| Lifestyle | Strict anaerobes that grow photoheterotrophically on simple organic acids; many are found in soils, including rice paddies |
| Special point | They do not fix CO₂ through the Calvin–Benson cycle and are generally considered not to be photoautotrophs. [Unverified: the extent of any CO₂ fixation capacity varies in the literature] |

### Oxygenic Photosynthesis in Cyanobacteria

Cyanobacteria are the only bacteria with both PSII and PSI and the ability to oxidize water. Their light reactions closely resemble those of chloroplasts, and chloroplasts are widely accepted to have originated from a cyanobacterial endosymbiont.

| Feature | Description |
| --- | --- |
| Thylakoids | Internal membrane sheets in the cytoplasm that house PSII, PSI, cytochrome *b*₆*f*, and ATP synthase. Thylakoid architecture varies among species (peripheral, parallel, or radial arrangements). Some basal lineages (for example *Gloeobacter*) lack thylakoids and have photosystems in the plasma membrane |
| Phycobilisomes | Peripheral antennas attached to the cytoplasmic face of the thylakoid membrane |
| Photosystems | PSII oxidizes water through a Mn₄CaO₅ cluster. PSI is mainly trimeric in many species, while it is monomeric in plants |
| Cyclic flow | Occurs around PSI through NDH-1 complexes and PGR5-like proteins |
| Respiratory electron transport | Shares thylakoid membrane components (plastoquinone pool, cytochrome *b*₆*f*) with photosynthesis |
| State transitions | Rebalance excitation between PSII and PSI according to the redox state of the plastoquinone pool |
| Non-photochemical quenching | The **orange carotenoid protein (OCP)** senses strong blue-green light and binds to phycobilisomes to dissipate excess energy as heat |
| Carbon concentrating mechanism | Carboxysomes and inorganic carbon transporters raise CO₂ at RuBisCO |
| Nitrogen fixation (some species) | Heterocysts or temporal separation protect nitrogenase from O₂ produced by photosynthesis |

#### Variants of cyanobacterial photosynthesis

| Variant | Description |
| --- | --- |
| **Far-red light photoacclimation (FaRLiP)** | Some cyanobacteria synthesize chlorophylls *d* and *f* and remodel their photosystems and phycobilisomes when grown in far-red light, extending the usable range beyond 700 nm |
| ***Acaryochloris marina*** | Contains mainly chlorophyll *d* and uses it in both photosystems, absorbing around 710 nm |
| ***Prochlorococcus*** | A marine cyanobacterium with divinyl chlorophylls and chlorophyll-binding antennas instead of phycobilisomes; one of the most abundant photosynthetic organisms in the oceans |
| **Facultative anoxygenic photosynthesis** | Some cyanobacteria can use sulfide as an electron donor to PSI when PSII is inhibited by sulfide, for example in microbial mats (for example *Oscillatoria limnetica*) |

Cyanobacterial photosynthesis is described in detail in the topics on the light-dependent reactions and photophosphorylation. This section is a comparison point for the anoxygenic systems.

### Type II Reaction Centers in Other Anoxygenic Phototrophs

#### Filamentous anoxygenic phototrophs (Chloroflexota)

| Feature | Description |
| --- | --- |
| Example | *Chloroflexus aurantiacus* |
| Reaction center | Type II, similar in organization to purple bacteria (L and M subunits) |
| Antenna | Chlorosomes (like green sulfur bacteria) and a membrane-bound B808–866 complex |
| Carbon fixation | The **3-hydroxypropionate bicycle**, an alternative pathway that does not use RuBisCO. It converts acetyl-CoA and bicarbonate into glyoxylate and then into cell material |
| Lifestyle | Thermophilic mats; photoheterotrophic or photoautotrophic |

#### Aerobic anoxygenic phototrophs

| Feature | Description |
| --- | --- |
| Example | *Roseobacter* clade, *Erythrobacter* |
| Pigment | Bacteriochlorophyll *a* synthesized in the presence of O₂ and often in the light-dependent period of growth, with little or no accompanying RuBisCO |
| Strategy | Photoheterotrophy: light supplements energy from organic carbon, which can improve growth efficiency or survival, though the extent varies by strain and conditions |
| Abundance | Estimated to be a significant fraction of bacterial cells in ocean surface waters (commonly cited at up to a few percent to around 10% of cells in some regions) [Unverified: estimates vary with method and region] |
| Ecological role | Contribution to the carbon cycle in the oceans is debated |

#### Other reaction center-bearing phyla

Photosynthetic reaction centers are found in phyla including Pseudomonadota (formerly Proteobacteria), Chlorobiota, Chloroflexota, Bacillota (heliobacteria), Acidobacteriota (*Chloracidobacterium thermophilum*, which has type I RCs), Gemmatimonadota (*Gemmatimonas phototrophica*, with type II RCs), and Cyanobacteriota. The scattered distribution is generally explained by a mix of vertical inheritance and horizontal gene transfer. [Inference: the relative importance of these processes remains under discussion]

### Rhodopsin-Based Phototrophy

#### Proteorhodopsin

| Feature | Description |
| --- | --- |
| Structure | A seven-transmembrane-helix protein with a covalently bound retinal chromophore (attached through a Schiff base to a conserved lysine) |
| Function | Light-driven outward proton pump in most characterized cases |
| Spectral tuning | Green-absorbing forms (about 520–530 nm) are common in surface waters, and blue-absorbing forms (about 490 nm) in deeper waters; a single amino acid (at position 105, leucine or glutamine) is a well-known tuning residue |
| Distribution | Found in a large fraction of marine bacterial cells, with abundance varying by region and depth |
| Retinal | Made from carotenoid precursors by a small set of enzymes (including a β-carotene cleavage enzyme) |

#### Mechanism of the light-driven proton pump

1. A photon isomerizes retinal from all-*trans* to 13-*cis*.
2. The Schiff base proton is transferred to an acceptor residue (an aspartate), and a proton is released to the outside.
3. The Schiff base is reprotonated from an internal donor residue.
4. The retinal returns to all-*trans* and the protein returns to the ground state, completing a photocycle that is typically in the range of milliseconds.

Each photon moves roughly one proton across the membrane. The proton motive force then drives ATP synthesis, flagellar rotation, or transport.

**Worked Example 4: Proton and ATP yield of a rhodopsin pump**

Assume one proton is pumped per absorbed photon, and the ATP synthase has 4 to 5 protons per ATP (the value depends on the c-ring size, with 10 c subunits giving 3.33 H⁺/ATP).

$$\text{ATP per photon} \approx \frac{1}{4} \approx 0.25$$

If a green photon at 530 nm carries about 226 kJ/mol and about 50 kJ/mol is required per mole of ATP:

$$\text{Maximum thermodynamic fraction} = \frac{0.25 \times 50}{226} \approx 0.055$$

[Inference] Under these assumptions, roughly 5% of photon energy would be conserved as ATP-equivalent, which is low compared with a reaction-center system. The advantage of rhodopsin is its simplicity and low biosynthetic cost: one protein and a small chromophore, rather than a multi-subunit system with many pigments. The numbers use illustrative stoichiometry and energy values.

#### Archaeal systems

*Halobacterium salinarum* contains bacteriorhodopsin, a purple-membrane outward proton pump, and halorhodopsin, a light-driven chloride pump that moves Cl⁻ into the cell. Sensory rhodopsins mediate phototaxis. Because halobacteria are archaea, they are not bacteria in the strict sense, but their system is included here for comparison with proteorhodopsin.

### Carbon Fixation in Phototrophic Bacteria

| Pathway | Organisms | Key features |
| --- | --- | --- |
| **Calvin–Benson–Bassham cycle** | Cyanobacteria, purple bacteria (both sulfur and non-sulfur), some others | RuBisCO and phosphoribulokinase; costs 3 ATP and 2 NAD(P)H per CO₂ |
| **Reductive (reverse) tricarboxylic acid cycle** | Green sulfur bacteria (Chlorobiaceae), some others | Uses reduced ferredoxin to drive carboxylation steps (for example with 2-oxoglutarate synthase and pyruvate synthase); thought to be energetically efficient, with about 2 ATP-equivalents per CO₂ fixed |
| **3-Hydroxypropionate bicycle** | *Chloroflexus* | Does not use RuBisCO; two linked cycles that fix bicarbonate with acetyl-CoA and propionyl-CoA carboxylases |
| **Photoheterotrophy (no net autotrophic fixation)** | Heliobacteria, aerobic anoxygenic phototrophs, many purple non-sulfur bacteria when growing on organic compounds | Light provides ATP; organic carbon provides the cell carbon. Some purple non-sulfur bacteria use the Calvin cycle as an electron sink to dispose of excess reducing equivalents |

In purple non-sulfur bacteria growing photoheterotrophically on reduced organic substrates (for example malate or butyrate), the Calvin cycle and hydrogen production by nitrogenase serve as **electron sinks** that maintain redox balance. This explains why mutants lacking RuBisCO may fail to grow on some substrates under photoheterotrophic conditions.

**Worked Example 5: ATP and reductant cost of CO₂ fixation, Calvin cycle versus reductive TCA cycle**

| Pathway | ATP per CO₂ | Reductant per CO₂ | Notes |
| --- | --- | --- | --- |
| Calvin–Benson | 3 | 2 NAD(P)H | Standard values |
| Reductive TCA cycle | About 2 | About 2 reduced ferredoxin or NAD(P)H equivalents, with several steps using ferredoxin | Reported as energetically cheaper per CO₂ in the literature; the figure depends on how the pathway is written and on the variant [Unverified] |

At the cost of 3 ATP and 2 NAD(P)H, the Calvin cycle needs an ATP/reductant ratio of 1.5. Cyclic photophosphorylation in purple bacteria supplies ATP but not reductant, so purple bacteria must also produce reductant by reverse electron transport or from donors. Green sulfur bacteria, whose type I reaction center produces reduced ferredoxin directly, are well placed to run a ferredoxin-dependent pathway like the reductive TCA cycle. [Inference: this match between reaction center type and carbon-fixation route is commonly noted in the literature, but it is not a rigid rule]

### Comparison of Bacterial Photosynthetic Systems

| Feature | Cyanobacteria | Purple bacteria | Green sulfur bacteria | Heliobacteria | Chloroflexota | Aerobic anoxygenic | Rhodopsin-based |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Reaction center type | II + I (in series) | II | I | I | II | II | None |
| Main pigment | Chl *a* (also *b*, *d*, *f* in some) | BChl *a* or *b* | BChl *a* (RC), *c*/*d*/*e* (chlorosome) | BChl *g* | BChl *a*, *c* | BChl *a* | Retinal |
| Antenna | Phycobilisome (most) | LH1, LH2 | Chlorosome, FMO | Core only | Chlorosome | LH1 (and LH2 in some) | None |
| Electron donor | H₂O | H₂S, organic acids, H₂, Fe²⁺ | H₂S, S⁰, S₂O₃²⁻, H₂ | Organic acids | H₂S, organic acids, H₂ | Organic compounds | None |
| O₂ evolved | Yes | No | No | No | No | No | No |
| Oxygen relation | Aerobic | Mostly anaerobic (phototrophy repressed by O₂) | Strict anaerobes | Strict anaerobes | Mostly anaerobic | Aerobic | Aerobic |
| Main product of light reactions | ATP, NADPH | ATP (cyclic), reductant via reverse flow | ATP, reduced ferredoxin | ATP | ATP | ATP | Proton gradient |
| Typical carbon fixation | Calvin–Benson | Calvin–Benson | Reductive TCA | Mostly photoheterotrophic | 3-Hydroxypropionate bicycle | Mostly photoheterotrophic | None |
| Typical habitat | Oceans, freshwater, soils, mats | Ponds, sediments, mats | Anoxic sulfide-rich waters | Soils, rice paddies, hot springs | Hot-spring mats | Ocean surface waters | Ocean surface waters, hypersaline lakes |

### Regulation and Ecology

#### Control of pigment synthesis and the photosynthetic apparatus

| Mechanism | Description |
| --- | --- |
| **Oxygen repression in purple bacteria** | In *Rhodobacter*, the PrrB/PrrA two-component system and FnrL activate photosynthesis genes at low O₂ and repress them at high O₂ |
| **Light and redox control** | AppA senses blue light and redox state and regulates the repressor PpsR, linking light and oxygen to gene expression |
| **Bacteriochlorophyll synthesis and tetrapyrrole control** | BChl and heme synthesis share early steps, so the two branches are coordinated. Free BChl in the presence of light and O₂ generates singlet oxygen, which is toxic |
| **Photoprotection** | Carotenoids quench triplet-state bacteriochlorophyll and singlet oxygen. Anaerobic growth reduces the risk. Aerobic phototrophs rely on carotenoids and tight regulation |
| **Light intensity acclimation** | Purple bacteria change the amount of LH2 relative to reaction centers depending on light intensity |
| **Cyanobacterial acclimation** | Chromatic adaptation adjusts phycobilisome composition to ambient light color; OCP-mediated quenching handles excess light |

#### Ecological roles

| Context | Bacterial phototroph | Role |
| --- | --- | --- |
| Open ocean | *Prochlorococcus*, *Synechococcus* | A large share of marine primary production |
| Stratified lakes and the Black Sea chemocline | Green sulfur bacteria | Photosynthesis at very low light intensities using sulfide |
| Microbial mats | Cyanobacteria, purple bacteria, Chloroflexota | Layered communities with oxygenic phototrophs above anoxygenic phototrophs |
| Hot springs | *Chloroflexus*, *Synechococcus*, heliobacteria | Thermophilic photosynthesis |
| Ocean surface | Aerobic anoxygenic phototrophs, proteorhodopsin-bearing bacteria | Supplementary light-derived energy in an otherwise heterotrophic lifestyle |
| Early Earth | Anoxygenic phototrophs | Widely thought to have preceded oxygenic photosynthesis [Unverified: the exact timing and order of events are still debated] |

### Evolution

| Observation | Interpretation |
| --- | --- |
| Type I and type II reaction centers are homologous | A common ancestral reaction center is generally inferred, with divergence into the two families [Unverified: the ancestral state and sequence of events are debated] |
| Cyanobacteria uniquely carry both types | A merger of the two types is often proposed, through horizontal gene transfer or gene duplication and fusion of lineages. The mechanism is unresolved [Unverified] |
| Chloroplasts derive from cyanobacterial endosymbiosis | Supported by gene sequences, structure, and cell biology |
| Photosynthesis genes are scattered across phyla | Suggests horizontal gene transfer, losses, and, possibly, early origins in multiple lineages |
| Great Oxidation Event, about 2.4 billion years ago | Widely linked to cyanobacterial oxygen production, although estimates of the date of origin of oxygenic photosynthesis differ [Unverified] |
| Rhodopsins and chlorophyll-based systems are unrelated | The two are independent evolutionary solutions |

### Experimental Methods

| Method | Principle |
| --- | --- |
| **Absorption and fluorescence spectroscopy** | Reveals pigment composition and energy transfer between antenna complexes |
| **Ultrafast (femtosecond to picosecond) spectroscopy** | Resolves the primary events of energy transfer and charge separation |
| **X-ray crystallography and cryo-EM** | Atomic structures of reaction centers, LH complexes, FMO, and photosystems |
| **Atomic force microscopy** | Images native membranes and the arrangement of complexes in chromatophores |
| **Flash photolysis and transient absorption** | Tracks electron transfer through cofactors after a brief light pulse (for example in cytochrome oxidation kinetics) |
| **Electrochromic shift** | Carotenoid bandshift of about 520 nm reports the membrane potential in purple bacteria |
| **Chromatophore preparation** | Vesicles from broken cells, used for measuring photophosphorylation and electron transport |
| **Genetic mutants and knockouts** | Test the function of reaction center, antenna, and regulatory genes (for example *Rhodobacter* mutants lacking LH2) |
| **Metagenomics and single-cell genomics** | Identify uncultured phototrophs and rhodopsin diversity |
| **Isotope labeling** | Tracks carbon fixation pathways (for example ¹³C labeling for the 3-hydroxypropionate bicycle) |
| **Oxygen electrodes, gas exchange, and PAM fluorometry** | Quantify photosynthetic activity in cyanobacteria |

**Output (illustrative values constructed for teaching, not experimental data):**

| Condition in a *Rhodobacter*-type chromatophore preparation | ATP synthesis (relative) | Interpretation |
| --- | --- | --- |
| Light, ADP + P$_i$ | 100 | Coupled cyclic photophosphorylation |
| Dark | 3 | No driving force |
| Light + antimycin A (cytochrome *bc*₁ inhibitor) | 8 | Cyclic electron flow blocked |
| Light + uncoupler (for example FCCP) | 5 | Proton gradient dissipated |
| Light + DCCD | 4 | ATP synthase blocked |
| Light, no electron mediator, reaction center only | 10 | Without the cyclic return path, only a few turnovers |

### Biotechnological Relevance

| Topic | Details |
| --- | --- |
| **Biohydrogen production** | Purple non-sulfur bacteria produce H₂ through nitrogenase under nitrogen-limited, photoheterotrophic conditions. Cyanobacteria produce H₂ through hydrogenases or nitrogenases |
| **Wastewater treatment and resource recovery** | Purple non-sulfur bacteria are used in photobioreactors for treating wastewater and for producing single-cell protein, polyhydroxyalkanoates, and other products |
| **Cyanobacterial biofuels and chemicals** | Engineered cyanobacteria are used to convert CO₂ to products such as ethanol, fatty acid derivatives, and sugars |
| **Synthetic biology** | Transfer of rhodopsin genes into heterotrophs such as *Escherichia coli* to test light-driven energy supply; engineering of carboxysomes for crops |
| **Biophotovoltaics and bio-electrochemical systems** | Photosynthetic bacteria and isolated complexes are studied in photoelectrodes and solar cells |
| **Optogenetics and bio-imaging** | Microbial rhodopsins and bacterial phytochromes provide light-controlled tools |
| **Model systems for energy transfer and charge separation** | Reaction centers and antennas serve as models for artificial photosynthesis |
| **Pigment and natural product extraction** | Carotenoids, bacteriochlorophylls, and phycobiliproteins have uses in research and industry |

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "All bacterial photosynthesis produces oxygen." | Only cyanobacteria do. All other bacterial chlorophyll-based phototrophs are anoxygenic. |
| "Purple bacteria are always purple." | Many are red, orange, brown, or green, depending on their carotenoids and bacteriochlorophylls. |
| "Anoxygenic phototrophs use water as the electron donor." | They use other donors (sulfide, organic acids, hydrogen, ferrous iron), because their single reaction center cannot oxidize water. |
| "Bacteria have chloroplasts." | Bacteria have no chloroplasts. Photosynthetic machinery is in the plasma membrane or in internal thylakoid or chromatophore membranes. |
| "All photosynthetic bacteria fix CO₂." | Heliobacteria and aerobic anoxygenic phototrophs are generally photoheterotrophs. |
| "All photosynthetic bacteria use the Calvin cycle." | Green sulfur bacteria use the reductive TCA cycle, and *Chloroflexus* uses the 3-hydroxypropionate bicycle. |
| "Proteorhodopsin-based phototrophy is photosynthesis in the same sense as chlorophyll-based." | It generates a proton gradient from light but does not involve electron transport or direct carbon fixation, so it is a form of phototrophy more than classical photosynthesis. |
| "Cyclic electron flow in purple bacteria makes NADPH." | It makes ATP only. Reductant is made by reverse electron transport or from low-potential donors. |
| "Bacteriochlorophyll is the same as chlorophyll." | They are related tetrapyrroles with modified rings and different absorption spectra. |
| "Photosynthesis in bacteria is a primitive or simple version of plant photosynthesis." | Bacterial systems are diverse and highly optimized. Plant photosynthesis descends from a cyanobacterial ancestor. |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **What are the two families of photosynthetic reaction centers, and which bacteria use each?** Answer: Type II (quinone-type, related to PSII) in purple bacteria, Chloroflexota, and aerobic anoxygenic phototrophs; type I (iron–sulfur-type, related to PSI) in green sulfur bacteria, heliobacteria, and Chloracidobacteria. Cyanobacteria have both, in series.
2. **Why can purple bacteria not extract electrons from water?** Answer: They have only one reaction center, which does not generate an oxidant strong enough to oxidize water. Oxidizing water requires the P680-type reaction center with a Mn₄CaO₅ cluster and, in practice, the two-step boost of two photosystems to reduce NADP⁺.
3. **How do purple bacteria make NADH if cyclic flow produces only ATP?** Answer: By reverse electron transport, in which the proton motive force drives electrons from the quinone pool (which receives electrons from a donor such as succinate or sulfide) uphill to NAD⁺, or through transhydrogenase for NADPH.
4. **What is the function of the FMO protein?** Answer: It is a water-soluble trimer of bacteriochlorophyll *a*-binding subunits that conducts excitation energy from the chlorosome baseplate to the reaction center in the membrane of green sulfur bacteria.
5. **Why do green sulfur bacteria suit a ferredoxin-dependent carbon fixation pathway?** Answer: Their type I reaction center directly produces reduced ferredoxin, which drives the carboxylation steps of the reductive TCA cycle. This match is commonly noted but is not a strict rule.
6. **How does a proteorhodopsin differ from a reaction-center-based system?** Answer: Proteorhodopsin is a single protein with a retinal chromophore that pumps protons in response to light. It has no electron transport chain, no chlorophyll, and no direct reducing power output, but it supplies a proton motive force for ATP synthesis and other work.
7. **Why can chlorosomes support growth at very low light?** Answer: They contain tens of thousands of self-assembled pigment molecules and so collect light very efficiently, which allows photosynthesis at light intensities that would not support other phototrophs.

If any answer was unclear, revisit the corresponding prerequisite: reaction center and antenna concept for questions 1 and 4, redox potential for questions 2, 3, and 5, and chemiosmosis for question 6.

**Conclusion**

Bacterial photosynthesis is a diverse set of light-energy conversion systems. Cyanobacteria run oxygenic photosynthesis with two photosystems in series and are the ancestors of chloroplasts. Anoxygenic phototrophs use a single type I or type II reaction center, with antennas such as LH1/LH2 complexes or chlorosomes with the FMO protein, and electron donors other than water. Purple bacteria rely on cyclic electron flow through the cytochrome *bc*₁ complex for ATP and on reverse electron transport for reductant, while green sulfur bacteria produce reduced ferredoxin directly and fix carbon through the reductive TCA cycle. Aerobic anoxygenic phototrophs and rhodopsin-based bacteria use light as a supplement to organic carbon metabolism. The distribution of these systems across the bacterial tree reflects a mix of ancient divergence, gene loss, and horizontal transfer, and their study underpins work in bioenergy, wastewater treatment, synthetic biology, and artificial photosynthesis.

**Related Topics**

- Structure and mechanism of the purple bacterial reaction center
- Light-harvesting complexes LH1 and LH2: structure and energy transfer
- Chlorosomes and the Fenna–Matthews–Olson protein
- Cyanobacterial thylakoid organization and phycobilisomes
- Reverse electron transport and quinone-pool redox poise
- Reductive TCA cycle and the 3-hydroxypropionate bicycle
- Microbial rhodopsins: proteorhodopsin, bacteriorhodopsin, and channelrhodopsin
- Evolution of reaction centers and the origin of oxygenic photosynthesis
- Photosynthetic bacteria in biohydrogen and wastewater biotechnology
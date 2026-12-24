## Control of Microbial Growth


### Overview

**Control of microbial growth** covers the physical, chemical, and biological measures that destroy, remove, inhibit, or prevent the multiplication of microorganisms on objects, in materials, in the environment, and within hosts. The goals are to prevent infection, prevent spoilage, assure the sterility of products, and protect pure cultures from contamination.

Every control measure can be viewed through the net population balance. Growth with specific growth rate $\mu$ (per hour) and first-order death with rate constant $k_d$ (per hour) give:

$$\frac{dN}{dt} = (\mu - k_d)\,N$$

- **Inhibition** (static action) lowers $\mu$ toward or below zero. Examples are refrigeration, drying, weak-acid preservatives, and bacteriostatic agents.
- **Inactivation** (cidal action) raises $k_d$ so that $k_d > \mu$. Examples are heat, radiation, and disinfectants.
- **Removal** lowers $N$ without necessarily killing, as in filtration and washing.
- **Exclusion** prevents $N_0$ from ever becoming non-zero, as in aseptic technique, packaging, and clean air.

**Key Points**

- The target organism, its physiological state, the surrounding matrix, and the intensity and duration of treatment jointly determine the outcome.
- Death under most lethal treatments follows approximately first-order kinetics, which allows quantitative design with D-values, z-values, and log reductions. Real survivor curves often deviate.
- Bacterial endospores and prions anchor the top of the resistance hierarchy, so sterilization processes are validated against spores.
- Cleaning must precede disinfection, because organic soil and biofilms shield microbes and consume chemical agents.
- Microbes respond actively to stress (heat shock, general stress response, SOS response), so sublethal treatment can select for or induce tolerance.
- Numerical parameters in this reference are representative and vary with organism, strain, matrix, and guideline. Product labeling and current regulatory standards govern actual practice.

### Terminology and Levels of Control

| Term | Definition | Notes |
| --- | --- | --- |
| Sterilization | Destruction or removal of all viable microorganisms, including bacterial endospores | Expressed probabilistically as a sterility assurance level (SAL) |
| Disinfection | Destruction of most or all pathogenic or undesirable microorganisms on inanimate objects, without necessarily killing spores | Divided into low, intermediate, and high levels |
| Antisepsis | Application of an antimicrobial agent to living tissue to reduce microbial load | The agent is an antiseptic |
| Sanitization | Reduction of microbial counts on surfaces or utensils to levels judged safe by public-health standards | Typical for food-contact surfaces |
| Decontamination | Removal or neutralization of microbial or other hazards so an item is safe to handle | Often a preliminary step before cleaning or sterilization |
| Asepsis | Absence of contaminating organisms, maintained by aseptic technique | Applies to surgery, tissue culture, and pharmaceutical manufacturing |
| Preservation | Delaying spoilage and growth in foods, drugs, and cosmetics | Mostly inhibition rather than killing |
| Bioburden | Number and type of viable organisms on or in an item before treatment | Determines required lethality |
| Static action | Reversible inhibition of growth (bacteriostatic, fungistatic) | Growth may resume when the agent is removed |
| Cidal action | Irreversible killing (bactericidal, fungicidal, virucidal, sporicidal, germicidal) | Quantified by MBC or log reduction |

**Levels of disinfection:**

| Level | Kills or inactivates | Does not reliably kill |
| --- | --- | --- |
| High | All microbial pathogens except large numbers of bacterial spores; spores are killed with extended contact | Large spore loads in short exposures |
| Intermediate | Vegetative bacteria, *Mycobacterium tuberculosis*, most fungi, most viruses | Bacterial spores |
| Low | Most vegetative bacteria, some fungi, enveloped viruses | Mycobacteria, spores, some non-enveloped viruses |

### Principles of Microbial Killing and Inhibition

#### Growth Refresher

In balanced exponential growth, $N(t) = N_0 e^{\mu t}$, with doubling time $t_d = \dfrac{\ln 2}{\mu}$. Growth is limited by temperature, pH, water availability, redox potential, nutrients, and inhibitors. Control measures work by pushing one or more of these factors beyond the organism's tolerance range.

#### Kinetics of Microbial Death

For a homogeneous population exposed to a constant lethal condition, the death rate is proportional to the number of survivors (first-order kinetics):

$$\frac{dN}{dt} = -kN \quad\Rightarrow\quad \log_{10}N(t) = \log_{10}N_0 - \frac{t}{D}$$

**Definitions:**

- **Decimal reduction time (D-value):** time at a fixed condition to reduce the population by 90% (one $\log_{10}$ unit):

$$D = \frac{t}{\log_{10}N_0 - \log_{10}N} \qquad k = \frac{\ln 10}{D}$$

- **z-value:** the temperature increase that reduces $D$ by a factor of ten:

$$z = \frac{T_2 - T_1}{\log_{10}D_1 - \log_{10}D_2} \qquad D_T = D_{ref}\,10^{(T_{ref}-T)/z}$$

- **F-value:** equivalent exposure time at a reference temperature, integrating a changing temperature profile:

$$F_z^{T_{ref}} = \int_0^{t} 10^{\,(T(\tau)-T_{ref})/z}\,d\tau$$

$F_0$ denotes $T_{ref}=121.1\,^\circ\text{C}$ and $z=10\,^\circ\text{C}$ (the convention for steam sterilization and canning).

- **Log reduction value (LRV):** $LRV = \log_{10}\dfrac{N_0}{N}$.
- **Sterility assurance level (SAL):** the probability that a single unit is non-sterile after processing. A SAL of $10^{-6}$ is the common target for terminally sterilized medical products.
- **Required exposure for a target:**

$$t = D\,\bigl(\log_{10}N_0 - \log_{10}N_f\bigr)$$

**Example**

A product has a bioburden of $10^3$ spores of an organism with $D_{121}=1.5$ min. The target is $N_f=10^{-6}$ survivors per unit. The required log reduction is $3-(-6)=9$, so the exposure is $9\times1.5=13.5$ min at 121 °C. Processes validated by the "overkill" approach instead apply a fixed 12 log reduction of a resistant biological indicator, regardless of the actual bioburden.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 440" width="760" height="440" role="img" aria-labelledby="mcg-title">
<title id="mcg-title">Microbial Survivor Curves and the D-value (svg_diagram)</title>
<rect width="760" height="440" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Microbial Survivor Curves and the D-value (svg_diagram)</text>
<g stroke="#dddddd" stroke-width="1">
<line x1="80" y1="60" x2="680" y2="60" />
<line x1="80" y1="100" x2="680" y2="100" />
<line x1="80" y1="140" x2="680" y2="140" />
<line x1="80" y1="180" x2="680" y2="180" />
<line x1="80" y1="220" x2="680" y2="220" />
<line x1="80" y1="260" x2="680" y2="260" />
<line x1="80" y1="300" x2="680" y2="300" />
<line x1="80" y1="340" x2="680" y2="340" />
</g>
<line x1="80" y1="60" x2="80" y2="340" stroke="#333333" stroke-width="2" />
<line x1="80" y1="340" x2="680" y2="340" stroke="#333333" stroke-width="2" />
<g font-family="Arial, sans-serif" font-size="12" fill="#333333" text-anchor="end">
<text x="72" y="64">10⁷</text>
<text x="72" y="104">10⁶</text>
<text x="72" y="144">10⁵</text>
<text x="72" y="184">10⁴</text>
<text x="72" y="224">10³</text>
<text x="72" y="264">10²</text>
<text x="72" y="304">10¹</text>
<text x="72" y="344">10⁰</text>
</g>
<g font-family="Arial, sans-serif" font-size="12" fill="#333333" text-anchor="middle">
<text x="80" y="358">0</text>
<text x="180" y="358">2</text>
<text x="280" y="358">4</text>
<text x="380" y="358">6</text>
<text x="480" y="358">8</text>
<text x="580" y="358">10</text>
<text x="680" y="358">12</text>
<text x="380" y="388" font-size="13">Exposure time (min)</text>
<text x="24" y="200" font-size="13" transform="rotate(-90 24 200)">Surviving organisms (CFU/mL)</text>
</g>
<line x1="80" y1="60" x2="680" y2="300" stroke="#3b5b94" stroke-width="3" />
<path d="M80 60 C140 60 170 62 200 85 S330 190 380 218 S500 238 680 246" fill="none" stroke="#c0612b" stroke-width="3" />
<line x1="80" y1="100" x2="180" y2="100" stroke="#5b7f3a" stroke-width="2" stroke-dasharray="5 4" />
<line x1="180" y1="100" x2="180" y2="340" stroke="#5b7f3a" stroke-width="2" stroke-dasharray="5 4" />
<circle cx="180" cy="100" r="5" fill="#5b7f3a" />
<text x="192" y="138" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2f4a1c">D = 2 min</text>
<text x="192" y="153" font-family="Arial, sans-serif" font-size="11" fill="#2f4a1c">(one log₁₀ reduction)</text>
<rect x="440" y="68" width="232" height="58" rx="6" fill="#ffffff" stroke="#999999" />
<line x1="452" y1="88" x2="486" y2="88" stroke="#3b5b94" stroke-width="3" />
<text x="494" y="92" font-family="Arial, sans-serif" font-size="12" fill="#222222">First-order (log-linear)</text>
<line x1="452" y1="110" x2="486" y2="110" stroke="#c0612b" stroke-width="3" />
<text x="494" y="114" font-family="Arial, sans-serif" font-size="12" fill="#222222">Shoulder, then tailing</text>
<text x="380" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Illustrative curves, not measured data</text>
</svg>

**Deviations from first-order kinetics:**

- **Shoulder:** an initial lag in killing, caused by cell clumping, the need to accumulate damage, or repair capacity.
- **Tailing:** a resistant subpopulation, protective soil, heterogeneity in cell resistance, or a persister-like state.
- **Biphasic behavior:** mixed populations, spore activation, or two distinct targets.
- A flexible description is the Weibull model, where $\delta$ is the time for the first decimal reduction and $p$ is a shape parameter:

$$\log_{10}\frac{N}{N_0} = -\left(\frac{t}{\delta}\right)^{p}$$

$p<1$ gives an upward-concave (tailing) curve, $p>1$ gives a downward-concave (shoulder) curve, and $p=1$ recovers first-order kinetics.

#### Factors That Modify Efficacy

| Factor | Effect |
| --- | --- |
| Initial bioburden | More cells require longer exposure to reach the same endpoint |
| Organism type and growth phase | Spores, mycobacteria, and stationary-phase or biofilm cells are generally more tolerant |
| Concentration or intensity | Higher concentration or dose generally speeds killing; the relationship is agent-specific |
| Exposure time | Must be adequate for the agent to penetrate and act |
| Temperature | Higher temperature accelerates most chemical and enzymatic processes |
| pH | Alters agent ionization (for example, hypochlorous acid versus hypochlorite) and cell susceptibility |
| Organic matter (blood, soil, protein) | Consumes oxidants, binds cationic agents, and physically shields cells |
| Material and surface | Porous, rough, or lumened items shelter organisms; clumps protect inner cells |
| Water activity and humidity | Required for protein denaturation by moist heat and by many chemicals, and for ethylene oxide action |
| Biofilm | Matrix and altered physiology raise tolerance, often by orders of magnitude |

#### Intrinsic Resistance Hierarchy

The following order of decreasing resistance to chemical disinfectants is a widely used generalization. Exceptions are common and depend on the agent.

| Rank | Group | Basis of resistance |
| --- | --- | --- |
| 1 | Prions | Highly stable protein aggregates with no nucleic acid to damage |
| 2 | Bacterial endospores | Dehydrated core, cortex, protein coat, DNA-protective proteins |
| 3 | Protozoan oocysts (for example, *Cryptosporidium*) | Robust wall; notably chlorine-resistant |
| 4 | Mycobacteria | Lipid-rich, mycolic-acid-containing envelope |
| 5 | Small non-enveloped viruses | Protein capsid without a lipid envelope to disrupt |
| 6 | Fungal spores and protozoan cysts | Thick walls |
| 7 | Vegetative fungi | Cell wall |
| 8 | Gram-negative bacteria | Outer membrane barrier and efflux |
| 9 | Gram-positive bacteria | Thick but permeable peptidoglycan |
| 10 | Enveloped viruses | Lipid envelope readily disrupted |

#### Bacterial Endospore Refresher

An **endospore** is a dormant cell formed by *Bacillus*, *Clostridium*, *Geobacillus*, and related genera. Sporulation is controlled by the master regulator Spo0A and a cascade of sigma factors ($\sigma^F$, $\sigma^E$, $\sigma^G$, $\sigma^K$) that act in the forespore and mother cell. Resistance features:

- **Dehydrated core** with a low water content, which limits protein denaturation and enzymatic damage.
- **Calcium dipicolinate (Ca-DPA)** accumulated in the core.
- **Small acid-soluble spore proteins (SASPs)** that coat and protect DNA from UV, heat, and chemicals.
- **Cortex** (modified peptidoglycan), a **protein coat**, and a low-permeability **inner membrane**.
- **DNA repair systems** that act during germination.

Spores germinate in response to nutrient germinants (sensed by receptors such as GerA) or other triggers, and heat "activation" can increase germination. Germination is the basis of intermittent sterilization and the reason spore survivors can later outgrow in nutrient-rich products.

### Physical Methods of Control

#### Heat

Heat damages proteins (denaturation), membranes, ribosomes, and nucleic acids. Moist heat is more effective than dry heat at the same temperature because water facilitates protein unfolding and carries latent heat on condensation.

| Method | Typical conditions (representative) | Mechanism | Common uses | Limitations |
| --- | --- | --- | --- | --- |
| Saturated steam (autoclave) | 121 °C at about 103 kPa gauge for 15 to 30 min; 132 to 134 °C for 3 to 10 min | Irreversible protein denaturation and hydrolysis | Media, instruments, glassware, liquids, biohazard waste | Unsuitable for heat- or moisture-labile items; trapped air prevents sterilization |
| Boiling | 100 °C, 10 to 30 min | Kills vegetative cells and many viruses | Emergency water treatment | Not sporicidal |
| Intermittent steaming (tyndallization) | 100 °C for 30 min on three successive days, with incubation between | Spores germinate between exposures and are killed | Heat-labile nutrient media | Slow; not guaranteed |
| Pasteurization, LTLT | 63 °C for 30 min (milk) | Destroys non-spore-forming pathogens | Dairy, beverages | Not sterilizing |
| Pasteurization, HTST | 72 °C for 15 s (milk) | As above | Dairy | Not sterilizing |
| UHT | About 135 to 150 °C for a few seconds | Greatly reduces spores | Shelf-stable milk and drinks | Flavor changes; needs aseptic packaging |
| Dry heat oven | 160 to 180 °C, roughly 30 min to 2 h depending on temperature | Oxidation and protein denaturation | Glassware, metal, oils, powders | Slow; damages plastics and rubber |
| Flaming and incineration | Direct flame | Combustion | Loops, waste | Surface only |
| Depyrogenation | Typically 250 °C or higher | Destroys bacterial endotoxin (lipopolysaccharide), which survives normal sterilization | Glassware for injectables | Needs high temperature |

**Autoclave operation:**

- Saturated steam at 121.1 °C has a gauge pressure of about 15 psi (about 103 kPa). The temperature reflects the steam, so trapped air lowers the achieved temperature at a given pressure (total pressure equals steam pressure plus air partial pressure). Air removal, by gravity displacement or pre-vacuum, is critical.
- Cycle time starts when the load, not the chamber, reaches temperature. Large or dense loads and liquids in bulk heat slowly.
- Liquids need slow exhaust to avoid boil-over, and containers must be vented.
- Monitoring uses physical records (temperature, pressure, time), chemical indicators (tape, strips), the Bowie–Dick test for pre-vacuum air removal, and **biological indicators** (spores of *Geobacillus stearothermophilus*).
- Prion-contaminated materials need harsher measures than standard cycles, such as extended 134 °C exposure or alkali treatment, according to current national guidance.

#### Commercial Sterility and Canning

Low-acid canned foods (pH above 4.6) must be processed to protect against *Clostridium botulinum* spores. The "botulinum cook" is a 12-log reduction. With $D_{121.1}\approx0.2$ min, this is about $12\times0.21\approx2.5$ min at 121.1 °C (an $F_0$ of roughly 2.5 to 3 min). Spoilage thermophiles often require a longer $F_0$ than the minimum botulinum cook.

#### Low Temperature

| Condition | Effect | Notes |
| --- | --- | --- |
| Refrigeration (0 to 5 °C) | Slows growth and enzymatic activity; mostly static | Psychrotrophs such as *Listeria monocytogenes*, *Yersinia enterocolitica*, *Pseudomonas* spp., and non-proteolytic *C. botulinum* can still grow |
| Freezing (−18 °C or lower) | Stops growth, with some reduction in viable counts | Ice-crystal and osmotic damage kill a fraction of cells; freezing is not sterilizing, and organisms resume growth on thawing |
| Cryopreservation | Long-term storage at −80 °C or in liquid nitrogen with cryoprotectants (glycerol, dimethyl sulfoxide) | Preserves cultures for storage rather than controlling growth |
| Lyophilization | Freeze-drying under vacuum | Preserves cultures and biologicals |

#### Filtration

| Type | Mechanism | Use |
| --- | --- | --- |
| Membrane filter, 0.22 µm (sterilizing grade) | Sieving and adsorption | Sterilizing heat-labile liquids (media, vaccines, drug solutions) |
| 0.1 µm membrane | Tighter retention of small bacteria | Mycoplasma-grade filtration |
| Depth filter | Entrapment in a fibrous matrix | Clarification and prefiltration |
| Ultrafilter and nanofilter | Size-based retention | Viral clearance in biologics |
| HEPA filter | Interception, impaction, diffusion | Air for biosafety cabinets, operating rooms, cleanrooms; at least 99.97% efficiency at 0.3 µm (the most penetrating particle size) |

Filtration removes organisms without killing them. Viruses, mycoplasma, and endotoxin may pass 0.22 µm membranes, and filter integrity is verified by tests such as the bubble point. Filter performance is expressed as:

$$LRV = \log_{10}\frac{C_{feed}}{C_{filtrate}}$$

#### Radiation

| Property | Ultraviolet (UV-C, about 254 nm) | Ionizing radiation (gamma, electron beam, X-ray) |
| --- | --- | --- |
| Primary lesion | Cyclobutane pyrimidine dimers and 6-4 photoproducts between adjacent pyrimidines, which block replication and transcription | Direct DNA strand breaks, and hydroxyl radicals from water radiolysis |
| Penetration | Very low; surfaces, air, and clear thin liquids only; shadowing blocks it | High; penetrates packaged products |
| Dose unit | Fluence, mJ/cm² | Gray (1 Gy = 1 J/kg) |
| Typical uses | Air and water disinfection, biosafety cabinet surfaces | Single-use medical devices (commonly a dose near 25 kGy), spices, some foods |
| Hazards | Skin and eye injury | Requires shielded facilities |

For UV, dose equals irradiance times time, $H = I\,t$ (with $I$ in mW/cm² and $t$ in s giving mJ/cm²). Survival often follows $\dfrac{N}{N_0}=e^{-k_{UV}H}$ beyond an initial shoulder region.

**Repair of radiation damage.** Bacteria counter UV damage through **photoreactivation** (photolyase uses visible light to reverse dimers), **nucleotide excision repair** (UvrABC), and the **SOS response** (RecA-stimulated cleavage of the LexA repressor, inducing repair and error-prone polymerases). *Deinococcus radiodurans* tolerates very high ionizing doses through efficient DNA repair and protection of proteins from oxidation.

Far-UVC (about 222 nm) is under investigation as a lower-hazard option for occupied spaces. Real-world performance and safety evidence is still developing [Unverified for routine use].

#### Other Physical Approaches

- **Desiccation** inhibits growth but does not reliably kill; many organisms survive dried for long periods.
- **Osmotic stress** (salting, sugaring) withdraws water from cells by lowering water activity (see the preservation section).
- **High-pressure processing (HPP)** at roughly 400 to 600 MPa inactivates vegetative cells and preserves flavor, but spores are largely resistant.
- **Ultrasound, pulsed electric fields, cold plasma, and microwave heating** are used or studied in specific applications. Microwave effects are largely thermal, and efficacy varies with the matrix.

### Chemical Methods of Control

#### Selecting Treatment by Item Risk (Spaulding Classification)

The classification assigns the required level of microbial control according to the risk of infection from the item.

| Category | Contact | Required process |
| --- | --- | --- |
| Critical | Sterile tissue or the vascular system (surgical instruments, implants, needles) | Sterilization |
| Semicritical | Mucous membranes or non-intact skin (endoscopes, respiratory equipment) | High-level disinfection at minimum, sterilization if heat-stable |
| Noncritical | Intact skin only, or no patient contact (bed rails, stethoscopes, floors) | Low- or intermediate-level disinfection |

```mermaid
flowchart TD
    A["Item or surface to be treated"] --> B{"Enters sterile tissue or vascular system?"}
    B -->|"Yes: critical"| C["Sterilization"]
    B -->|"No"| D{"Contacts mucous membranes or non-intact skin?"}
    D -->|"Yes: semicritical"| E["High-level disinfection, or sterilization if heat-stable"]
    D -->|"No"| F{"Contacts intact skin only or no patient contact?"}
    F -->|"Yes: noncritical"| G["Low- or intermediate-level disinfection"]
    C --> H["Always clean first to remove soil and biofilm"]
    E --> H
    G --> H
```

#### Major Classes of Chemical Agents

| Class | Examples | Principal mechanism | Spectrum and level | Notes |
| --- | --- | --- | --- | --- |
| Alcohols | Ethanol, isopropanol (about 60 to 90% v/v; around 70% commonly used) | Protein denaturation (requires water), membrane disruption | Bactericidal, fungicidal, tuberculocidal, active against enveloped viruses; not sporicidal; variable against non-enveloped viruses | Intermediate level; evaporates rapidly; flammable |
| Chlorine compounds | Sodium hypochlorite, chlorine dioxide, chloramines | Oxidation of thiols and amino acids; hypochlorous acid is the more active form | Broad; sporicidal at high concentration | Rapidly consumed by organic matter; corrosive; activity depends on pH |
| Iodine compounds | Tincture of iodine, povidone-iodine (iodophors) | Iodination and oxidation of proteins, lipids, and nucleotides | Broad; sporicidal only with prolonged exposure | Skin antisepsis; needs drying time; staining |
| Phenolics | Phenol, cresols, chloroxylenol; triclosan | Membrane damage and protein denaturation; triclosan inhibits the enoyl-ACP reductase FabI | Bactericidal, fungicidal; weaker against spores and non-enveloped viruses | Retain activity in organic soil; toxicity concerns |
| Biguanides | Chlorhexidine | Cationic binding to the negatively charged envelope, membrane leakage, cytoplasmic precipitation at higher concentrations | Gram-positive more susceptible than Gram-negative; not sporicidal | Skin antisepsis with residual activity |
| Quaternary ammonium compounds (QACs) | Benzalkonium chloride, cetylpyridinium chloride | Cationic surfactant disrupting membranes | Low-level; weaker against Gram-negative bacteria, mycobacteria, spores | Inactivated by anionic soaps and hard water; diluted solutions can become contaminated |
| Aldehydes | Glutaraldehyde, ortho-phthalaldehyde (OPA), formaldehyde | Alkylation and cross-linking of amino and sulfhydryl groups | High-level disinfectants; glutaraldehyde can be a sterilant with long exposure | Irritant and sensitizer; ventilation and monitoring required |
| Oxidizing agents | Hydrogen peroxide, peracetic acid, ozone | Reactive oxygen species damage lipids, proteins, DNA | Broad; sporicidal at higher concentration or longer time | Break down to benign products; corrosive; catalase can degrade dilute peroxide |
| Alkylating gas | Ethylene oxide | Alkylation of nucleic acids and proteins | Sterilant for heat- and moisture-labile devices | Toxic and carcinogenic; requires humidity control and aeration |
| Heavy metals | Silver, copper, mercury compounds | Binding of thiol groups, enzyme inhibition, membrane damage, ROS generation | Oligodynamic (active at low concentrations); mostly static | Toxicity and environmental concerns; copper surfaces reduce bioburden as a supplement to cleaning |
| Soaps and detergents | Soaps, surfactants | Emulsification and mechanical removal | Degerming rather than killing | Foundational to hygiene; limited intrinsic microbicidal activity |
| Organic acids and alkalis | Peracetic acid, lactic acid, sodium hydroxide | pH extremes, weak-acid cytoplasmic acidification | Variable | Sodium hydroxide is used for some prion decontamination protocols |

Contact times, concentrations, and sporicidal claims vary by product and regulatory labeling. The manufacturer's validated conditions govern use.

#### Concentration and Time Relationships

The **Chick–Watson law** relates log reduction to disinfectant concentration $C$ and contact time $t$:

$$\log_{10}\frac{N}{N_0} = -\Lambda\,C^{n}\,t$$

where $\Lambda$ is a lethality coefficient and $n$ is the **concentration exponent** (dilution coefficient). For water disinfection, the product $C\cdot t$ (the "CT value") is used when $n\approx1$.

The exponent determines sensitivity to dilution. To reach the same effect, halving the concentration lengthens the required time by $2^{n}$. Phenol has a large exponent (about 6), so halving the concentration needs roughly 64 times the exposure. Chlorine has an exponent near or below one, so dilution has a much smaller effect.

**Example**

For $n=1$, $\Lambda=0.8$ L/(mg·min) (illustrative), and a 3-log target at $C=2$ mg/L:

$$t=\frac{3}{0.8\times2}=1.875\ \text{min}$$

#### Cellular Targets of Antimicrobial Agents

| Target | Examples of agents | Consequence |
| --- | --- | --- |
| Cell envelope and membranes | QACs, chlorhexidine, phenolics, alcohols, polymyxin-like cationic agents | Loss of permeability barrier, leakage of ions and metabolites |
| Proteins and enzymes | Heat, aldehydes, oxidants, alcohols, heavy metals | Denaturation, cross-linking, loss of catalytic function |
| Nucleic acids | UV, ionizing radiation, ethylene oxide, nitroimidazole-like prodrugs | Mutation, strand breaks, replication arrest |
| Specific biosynthetic enzymes | Triclosan (FabI), weak-acid preservatives (cytoplasmic acidification) | Targeted inhibition at low concentration |
| Cell wall | Lysozyme, cell-wall-active agents | Lysis |

#### Resistance and Tolerance to Biocides

| Mechanism | Description |
| --- | --- |
| Intrinsic barriers | Gram-negative outer membrane (LPS stabilized by divalent cations), mycobacterial mycolate layer, spore coat and cortex |
| Efflux | Pumps such as QacA/B (*Staphylococcus aureus*), Smr and QacE∆1 (frequently linked to class 1 integrons with *sul1*), and multidrug RND pumps (AcrAB-TolC, MexAB-OprM) |
| Target mutation | For example, *fabI* mutations that reduce triclosan susceptibility |
| Envelope remodeling | Changes in membrane composition and surface charge after exposure |
| Biofilm and organic soil | Reduced penetration, neutralization of agent |
| Physiological tolerance | Slow-growing or stationary-phase cells survive exposure |
| Contamination of products | Use-dilution disinfectants and antiseptics can become contaminated with *Pseudomonas*, *Burkholderia*, or *Serratia* when diluted incorrectly or stored improperly |

Shared efflux systems and regulatory pathways can give laboratory-observed cross-resistance between biocides and antibiotics. For example, chlorhexidine exposure has been reported to select for reduced colistin susceptibility in some *Klebsiella pneumoniae* isolates. The clinical significance is debated [Unverified in general]. In-use biocide concentrations normally far exceed the MIC, so practical failures usually reflect incorrect dilution, short contact time, or inadequate cleaning rather than true resistance.

#### Efficacy Testing and Validation

- **Suspension tests** expose a defined inoculum to the agent in solution and neutralize at set times. **Carrier tests** (for example, the use-dilution method) test surface-dried organisms on a carrier. A validated **neutralizer** (such as Dey–Engley broth) must stop agent action at sampling to avoid underestimating survivors.
- The historical **phenol coefficient** compares the highest effective dilution of a test agent with that of phenol under the same conditions.
- **Biological indicators** are standardized spore preparations matched to the process: *G. stearothermophilus* for steam, *Bacillus atrophaeus* for dry heat and ethylene oxide, and *Bacillus pumilus* for radiation (according to the standard used).
- Sterilization processes undergo installation, operational, and performance qualification, and are re-validated after changes to load or equipment.

### Control in Foods and Products: Preservation

#### Water Activity

Water activity measures the availability of water for microbial growth:

$$a_w = \frac{p}{p_0}=\frac{\%\,\text{ERH}}{100}$$

where $p$ is the vapor pressure of water in the material, $p_0$ is that of pure water, and ERH is equilibrium relative humidity. For ideal solutions, $a_w\approx\dfrac{n_{water}}{n_{water}+n_{solute}}$.

| Organism group | Approximate minimum $a_w$ for growth |
| --- | --- |
| Most Gram-negative bacteria | About 0.97 |
| *C. botulinum* type E | About 0.97 |
| *C. botulinum* types A and B | About 0.94 |
| Most bacteria | About 0.91 |
| *Staphylococcus aureus* (aerobic) | About 0.86 |
| Most yeasts | About 0.88 |
| Most molds | About 0.80 |
| Halophilic bacteria | About 0.75 |
| Xerophilic molds | About 0.65 |
| Osmophilic yeasts | About 0.60 |

Reducing $a_w$ through drying, salting, or sugaring inhibits growth, but survivors persist and resume growth when water returns.

#### Acidity and Weak-Acid Preservatives

Weak acids (sorbic, benzoic, propionic, lactic, acetic) inhibit growth mainly in their undissociated form, which crosses the membrane, dissociates in the near-neutral cytoplasm, and acidifies the cell and accumulates the anion. The undissociated fraction follows the Henderson–Hasselbalch relationship:

$$f_{HA}=\frac{1}{1+10^{\,pH-pK_a}}$$

**Example**

```python
pka = 4.2  # benzoic acid

for ph in (4.0, 5.0, 6.0, 7.0):
    frac = 1 / (1 + 10 ** (ph - pka))
    print(f"pH {ph:.1f}: undissociated fraction = {frac*100:.1f}%")
```

**Output**

```plaintext
pH 4.0: undissociated fraction = 61.3%
pH 5.0: undissociated fraction = 13.7%
pH 6.0: undissociated fraction = 1.6%
pH 7.0: undissociated fraction = 0.2%
```

This explains why benzoate and sorbate are effective in acidic foods and nearly ineffective near neutral pH.

**Other chemical preservation agents:**

- **Nitrite** (cured meats) inhibits *Clostridium* and interferes with iron-sulfur enzymes.
- **Sulfites** inhibit yeasts, molds, and some bacteria.
- **Bacteriocins**, such as nisin, a lantibiotic that binds Lipid II and forms pores in Gram-positive bacteria, are used as food preservatives.
- **Natamycin** is an antifungal applied to cheese surfaces.
- **Fermentation** by lactic acid bacteria lowers pH and produces organic acids and bacteriocins.
- **Plant-derived essential oils** show antimicrobial activity in vitro, but efficacy in complex foods varies and is often lower [Unverified for general use].

#### Atmosphere and Redox Potential

Modified-atmosphere packaging, vacuum packaging, and oxygen scavengers restrict aerobic spoilers but may favor anaerobes or facultative organisms. Combined control of atmosphere and temperature is needed for risks such as non-proteolytic *C. botulinum* and *Listeria*.

#### Hurdle Technology

**Hurdle technology** combines several sub-lethal barriers (temperature, $a_w$, pH, redox potential, preservatives, competitive microflora) so that no single treatment must be severe. Multiple hurdles can act synergistically by exhausting the cell's homeostatic capacity. Examples are shelf-stable cured meats and intermediate-moisture foods.

#### Predictive Microbiology

Predictive models describe growth, survival, or inactivation as a function of environment.

- **Primary models** describe population versus time (for example, Gompertz and Baranyi–Roberts models, which include lag).
- **Secondary models** relate parameters such as $\mu_{max}$ to conditions.
- **Tertiary models** are software tools and databases that implement them (for example, ComBase).

**Ratkowsky square-root model** for the temperature dependence of growth below the optimum:

$$\sqrt{\mu}=b\,(T-T_{min})$$

**Gamma concept.** Environmental factors act multiplicatively on the optimal growth rate, each factor $\gamma$ taking a value between 0 and 1:

$$\mu_{max}=\mu_{opt}\,\gamma_T\,\gamma_{pH}\,\gamma_{a_w}\cdots$$

**Cardinal temperature model** (Rosso form) for $T_{min}<T<T_{max}$:

$$\gamma_T=\frac{(T-T_{max})(T-T_{min})^2}{(T_{opt}-T_{min})\left[(T_{opt}-T_{min})(T-T_{opt})-(T_{opt}-T_{max})(T_{opt}+T_{min}-2T)\right]}$$

**Example**

```python
import math

b, t_min = 0.03, -2.0   # illustrative parameters for a psychrotroph

for t in (4, 10, 25, 37):
    mu = (b * (t - t_min)) ** 2        # 1/h
    td = math.log(2) / mu              # h
    print(f"{t:>3d} C  mu = {mu:.4f} 1/h  td = {td:6.2f} h")
```

**Output**

```plaintext
  4 C  mu = 0.0324 1/h  td =  21.39 h
 10 C  mu = 0.1296 1/h  td =   5.35 h
 25 C  mu = 0.6561 1/h  td =   1.06 h
 37 C  mu = 1.3689 1/h  td =   0.51 h
```

The parameters are illustrative, and the square-root model is valid only in the sub-optimal temperature range. Models should be validated against challenge tests for the specific product, and extrapolation outside the fitted range can mislead.

### Worked Example: Thermal Process Design

```python
def d_at_temperature(d_ref, t_ref, z, t):
    return d_ref * 10 ** ((t_ref - t) / z)

d_ref, t_ref, z = 0.21, 121.1, 10.0   # C. botulinum spores (representative)

for temp in (121.1, 111.1, 101.1):
    d = d_at_temperature(d_ref, t_ref, z, temp)
    print(f"{temp:6.1f} C  D = {d:8.3f} min  12D = {12*d:8.2f} min")
```

**Output**

```plaintext
 121.1 C  D =    0.210 min  12D =     2.52 min
 111.1 C  D =    2.100 min  12D =    25.20 min
 101.1 C  D =   21.000 min  12D =   252.00 min
```

Each 10 °C reduction in temperature (one $z$ unit) increases the required time tenfold. This relationship explains why high-temperature, short-time processing preserves quality while achieving the same lethality as long, low-temperature processing. Real processes must also account for heat penetration into the slowest-heating point of the container.

### Biological Control

| Approach | Principle | Examples and notes |
| --- | --- | --- |
| Competitive exclusion and colonization resistance | Established commensal microbiota occupy niches, consume nutrients, and produce inhibitors | Gut microbiota limit pathogen overgrowth; defined competitive-exclusion cultures have been used in poultry; microbiota restoration for recurrent *Clostridioides difficile* infection |
| Probiotics and protective cultures | Live beneficial organisms inhibit pathogens or spoilers | Lactic acid bacteria in foods; efficacy is strain- and context-specific |
| Bacteriocins | Ribosomally synthesized antimicrobial peptides | Nisin, pediocin; narrow-spectrum |
| Bacteriophages and endolysins | Lytic phages or phage-derived enzymes lyse host cells | Phage preparations are authorized in some jurisdictions to reduce *Listeria* and *Salmonella* on foods; host range is narrow and phage resistance can arise |
| Predatory bacteria | *Bdellovibrio* and relatives invade Gram-negative hosts | Experimental for control applications |
| Host innate defenses | Lysozyme, complement, antimicrobial peptides, and nutritional immunity (sequestration of iron and zinc by transferrin, lactoferrin, calprotectin) | Limit growth in tissues; pathogens counter with siderophores and other uptake systems |

### Aseptic Technique and Controlled Environments

- **Aseptic technique** includes sterilizing loops and needles by flaming or using single-use sterile tools, working near a flame or in a clean enclosure, minimizing exposure of sterile surfaces, and sterilizing media and reagents in advance.
- **Biological safety cabinets** (Class II) use HEPA-filtered air to protect the product, the worker, and the environment. They differ from simple laminar-flow clean benches, which protect the product only and push air toward the user.
- **Cleanrooms** are classified by permitted particle counts (for example, ISO classes), with the strictest zones used for aseptic filling of sterile drugs.
- **Selective and differential media** control growth in culture by including inhibitors (bile salts, dyes, antibiotics, high salt) that suppress non-target organisms.
- **Atmosphere control** (anaerobic chambers, microaerophilic gas mixtures) selects for organisms by oxygen tolerance. Oxygen toxicity reflects reactive oxygen species and the presence or absence of superoxide dismutase and catalase.

### Biofilms and Their Control

A **biofilm** is a surface-attached community embedded in a self-produced extracellular matrix of polysaccharides, proteins, and extracellular DNA. Biofilm cells tolerate disinfectants and antibiotics at concentrations far above those that kill planktonic cells, in some cases by orders of magnitude. The degree varies with species and agent. Contributing factors are limited penetration, chemical neutralization in the matrix, nutrient and oxygen gradients that create slow-growing cells, and persister formation.

**Control strategies:**

1. **Prevention:** smooth, cleanable surfaces, avoidance of dead legs and stagnant water, and regular flushing.
2. **Mechanical removal:** scrubbing, high-velocity flushing, and brushing of lumens. Chemical action alone seldom removes mature biofilm.
3. **Cleaning-before-disinfection sequence:** remove soil, rinse, then sanitize or disinfect.
4. **Matrix-targeting agents:** enzymes (proteases, DNases, glycoside hydrolases), chelators, and strong oxidants.
5. **Investigational:** quorum-sensing interference and anti-adhesion surface coatings, whose clinical benefit remains limited [Unverified].

### Microbial Stress Responses and Physiological State

Microorganisms sense and respond to many of the stresses used for control, so the outcome of a treatment depends on prior history as well as intensity.

| Stress | Representative responses | Consequence |
| --- | --- | --- |
| Heat | Sigma factor $\sigma^{32}$ (RpoH) in *E. coli*; chaperones DnaK/DnaJ/GrpE and GroEL/GroES; proteases such as Lon and ClpXP; HrcA and $\sigma^B$ in Gram-positive bacteria | Pre-exposure to mild heat raises later heat tolerance |
| Cold | Cold-shock proteins (CspA family), membrane fatty acid remodeling | Growth continues at low temperature in psychrotrophs |
| Oxidative | OxyR (peroxide), SoxRS (superoxide); catalases and superoxide dismutases | Tolerance to peroxide and oxidant-based disinfectants |
| DNA damage | SOS response (RecA, LexA), UvrABC, photolyase | Repair of UV and radiation damage; increased mutagenesis |
| Osmotic | Compatible solute uptake and synthesis (glycine betaine, proline, trehalose), K⁺ transport, EnvZ/OmpR | Growth at reduced $a_w$ |
| Acid | Glutamate and arginine decarboxylase systems, acid tolerance response | Survival of acidic foods and the stomach |
| Starvation and stationary phase | General stress sigma factors ($\sigma^S$ or RpoS in *E. coli*; $\sigma^B$ in *Bacillus* and *Staphylococcus*); stringent response ((p)ppGpp) | Broad cross-protection against heat, oxidants, and disinfectants |
| Nutrient limitation in Gram-positive spore formers | Spo0A-controlled sporulation | Spore formation and extreme resistance |

**Practical implications:**

- **Cross-protection:** exposure to one sublethal stress (for example, mild acid) can increase resistance to another (for example, heat), which affects process design.
- **Sublethal injury:** stressed cells may fail to grow on selective media but recover on non-selective media, so enumeration methods can underestimate survivors. Recovery steps and appropriate media are needed in validation.
- **Persisters and tolerance:** a small fraction of cells survive lethal exposure without genetic resistance and regrow afterward.
- **Viable but non-culturable (VBNC) state:** some species enter a state in which cells retain metabolic activity but do not form colonies on standard media. Its role in infection and the reversibility of the state are debated [Unverified in generality].

### Selecting a Method

```mermaid
flowchart TD
    A["What must be controlled?"] --> B{"Solid item or instrument"}
    A --> C{"Liquid"}
    A --> D{"Air or gas"}
    A --> E{"Skin or tissue"}
    B -->|"Heat and moisture stable"| F["Steam autoclave"]
    B -->|"Heat stable, moisture sensitive"| G["Dry heat"]
    B -->|"Heat labile"| H["Ethylene oxide, hydrogen peroxide gas plasma, radiation, or liquid chemical sterilant"]
    B -->|"Surface only"| I["Chemical disinfectant or UV exposure"]
    C -->|"Heat stable"| F
    C -->|"Heat labile"| J["Sterilizing filtration at 0.22 micrometers"]
    C -->|"Food or beverage"| K["Pasteurization, UHT, HPP, or hurdle preservation"]
    D --> L["HEPA filtration, UV, or ventilation control"]
    E --> M["Antiseptic such as alcohol, chlorhexidine, or povidone-iodine"]
```

### Representative Parameters Quick Reference

| Quantity | Representative value | Comment |
| --- | --- | --- |
| Steam sterilization | 121 °C about 15 to 30 min; 134 °C about 3 to 10 min | Depends on load and cycle type |
| $D_{121.1}$, *C. botulinum* proteolytic spores | About 0.2 min | $z\approx10$ °C |
| $D_{121}$, *G. stearothermophilus* spores | About 1.5 to 3 min | Strain dependent; used in biological indicators |
| $z$ for vegetative bacteria | About 4 to 8 °C | Matrix dependent |
| Sterility assurance level target | $10^{-6}$ | Terminally sterilized medical products |
| Sterilizing-grade membrane | 0.22 µm | Retains bacteria; not viruses or mycoplasma reliably |
| HEPA efficiency | At least 99.97% at 0.3 µm | Standard definition |
| Radiation sterilization dose (medical devices) | Commonly near 25 kGy | Dose set by validation |
| Minimum $a_w$ for most bacteria | About 0.91 | Molds tolerate lower $a_w$ |
| Safe-handling temperature range in food service | Roughly 5 °C to 60 °C is the "danger zone" | Exact limits vary by jurisdiction |
| Alcohol disinfection | About 60 to 90% v/v | Needs water; not sporicidal |
| Pasteurization of milk | 72 °C for 15 s (HTST); 63 °C for 30 min (LTLT) | Not sterilization |

### Conclusion

Control of microbial growth rests on shifting the balance between growth and death through inhibition, inactivation, removal, and exclusion. Quantitative tools such as the D-value, z-value, F-value, log reduction, and sterility assurance level turn first-order death kinetics into process design. Chemical, physical, and biological methods each attack different cellular targets and carry distinct strengths and limits: heat and radiation damage macromolecules, filtration removes organisms, antimicrobials disrupt membranes and enzymes, and preservation relies on limiting water, acidity, and oxygen. Spores, mycobacteria, and biofilms define the demanding end of the resistance range, and microbial stress responses and cross-protection mean that sublethal treatment can backfire. Effective control therefore combines cleaning, validated lethal steps, appropriate monitoring, and layered barriers, while respecting the uncertainties of organism, matrix, and context.

**Related Topics**

- Microbial growth kinetics and environmental limits (temperature, pH, osmolarity, oxygen)
- Bacterial sporulation and germination genetics
- Antibiotic mechanisms of action and antibiotic resistance
- Biocide resistance, efflux systems, and cross-resistance
- Bacterial stress responses (heat shock, SOS, RpoS, stringent response)
- DNA repair pathways (photoreactivation, nucleotide excision repair, recombinational repair)
- Biofilm formation and quorum sensing
- Persisters, tolerance, and the viable but non-culturable state
- Predictive microbiology and quantitative microbial risk assessment
- Food microbiology, preservation, and HACCP
- Bacteriophage therapy and bacteriocins
- Sterilization validation and biological indicators
- Infection prevention and hospital hygiene
- Prion biology and decontamination
## Photophosphorylation

### Learning Roadmap and Prerequisites

Photophosphorylation is the light-driven synthesis of ATP. It depends on five ideas, which are refreshed below before they are used.

| Prerequisite | Concise refresher | Why it is needed first |
| --- | --- | --- |
| Chloroplast and thylakoid anatomy | A chloroplast contains a fluid **stroma** and an internal membrane system of flattened sacs called **thylakoids**. The thylakoid interior is the **lumen**. Stacks of thylakoids are **grana**. | ATP is made at a membrane that separates two compartments (lumen and stroma). |
| ATP and phosphorylation | ATP is made by attaching inorganic phosphate (P$_i$) to ADP. This reaction requires energy input: $ADP + P_i \rightarrow ATP + H_2O$. | Photophosphorylation is a specific way of supplying that energy. |
| Redox reactions and electron carriers | Oxidation is loss of electrons, reduction is gain. Carriers such as plastoquinone, cytochromes, plastocyanin, and ferredoxin pass electrons in sequence. | Electron flow is what powers proton movement. |
| Electrochemical gradients | Ions concentrated on one side of a membrane store potential energy. The energy is released when they flow back through a channel. | ATP synthase harvests a proton gradient. |
| pH | $pH = -\log_{10}[H^+]$. A drop of one unit means a tenfold increase in proton concentration. | The gradient is measured in pH units. |

We need these first because photophosphorylation is not a single reaction. It is a coupling of three processes: light-driven electron transport, proton pumping, and proton-driven ATP synthesis.

### Concrete Starting Point: A Hydroelectric Dam

| Dam analogy | Biological counterpart |
| --- | --- |
| Pumps lifting water into a reservoir behind the dam | Electron transport chain moving protons into the lumen |
| Energy source for the pumps (solar power) | Light absorbed by photosystems |
| Water level difference between reservoir and river | Proton gradient (pH difference and electrical potential) across the thylakoid membrane |
| Turbine spinning as water flows through it | ATP synthase rotor turning as protons flow through it |
| Electricity generated | ATP generated |
| Dam wall (water cannot leak around the turbine) | Thylakoid membrane, which is impermeable to protons except through channels |

**Principle extracted:** Light does not make ATP directly. Light drives electrons through a chain, the chain builds a proton gradient across a sealed membrane, and the gradient drives ATP synthase. This is the **chemiosmotic mechanism** proposed by Peter Mitchell.

### Definition and Overview

**Photophosphorylation** is the formation of ATP from ADP and P$_i$ using energy from light, coupled to electron transport in the thylakoid membrane (or the photosynthetic membranes of bacteria).

Three modes exist in oxygenic organisms:

| Mode | Electron path | Photosystems involved | Products | O₂ evolved |
| --- | --- | --- | --- | --- |
| **Non-cyclic** (linear) | H₂O → PSII → b6f → PSI → NADP⁺ | PSII and PSI | ATP + NADPH | Yes |
| **Cyclic** | Ferredoxin → PQ pool → b6f → plastocyanin → PSI → ferredoxin | PSI only | ATP | No |
| **Pseudo-cyclic** (water–water cycle) | H₂O → PSII → b6f → PSI → O₂ → H₂O | PSII and PSI | ATP | Net none (O₂ is re-consumed) |

The overall coupled reaction is:

$$n\,ADP + n\,P_i + \text{light} \longrightarrow n\,ATP + n\,H_2O$$

```mermaid
flowchart TD
    L["Light absorbed by PSII and PSI"] --> ETC["Electron transport"]
    ETC --> H1["Water oxidation releases H+ into lumen"]
    ETC --> H2["Cytochrome b6f pumps H+ into lumen via Q cycle"]
    H1 --> PMF["Proton motive force across thylakoid membrane"]
    H2 --> PMF
    PMF --> ATPS["ATP synthase CF1CF0"]
    ATPS --> ATP["ATP formed from ADP + Pi in stroma"]
    ATP --> CBC["Used mainly by Calvin-Benson cycle"]
```

**Key Points**

- Photophosphorylation is chemiosmotic: electron transport and ATP synthesis are linked only through the proton gradient, not by a direct chemical intermediate.
- The membrane must be intact. If the membrane is made leaky to protons, electron transport can continue but ATP synthesis stops (uncoupling).

### The Chemiosmotic Mechanism

#### Historical evidence

| Experiment | Result | Significance |
| --- | --- | --- |
| Mitchell (1961) proposal | Proposed that a proton gradient across a membrane couples electron transport to ATP synthesis | Replaced the idea of a high-energy chemical intermediate |
| Jagendorf and Uribe (1966), the **acid-bath experiment** | Thylakoids were equilibrated in acidic buffer (about pH 4), then rapidly moved to pH 8 buffer containing ADP and P$_i$. ATP formed in complete darkness. | An artificial pH gradient alone is sufficient for ATP synthesis |
| Arnon and colleagues (1954) | Isolated chloroplasts formed ATP in light | First demonstration of photophosphorylation in a cell-free system |
| Racker and Stoeckenius (1974) | Reconstituted vesicles containing bacteriorhodopsin and ATP synthase made ATP in light | Showed that a proton pump plus ATP synthase is a complete minimal system |

#### Proton motive force

The proton motive force (pmf, $\Delta p$) across the thylakoid membrane has two components:

$$\Delta p = \Delta\psi + \frac{2.303RT}{F}\,\Delta pH$$

Here:

- $\Delta\psi$ is the electrical potential difference (lumen positive relative to stroma).
- $\Delta pH = pH_{stroma} - pH_{lumen}$.
- $R$ is the gas constant, $T$ is absolute temperature, and $F$ is the Faraday constant.
- At 25 °C, $2.303RT/F \approx 59$ mV per pH unit.

**Chloroplast-specific feature:** In chloroplasts, counter-ion fluxes (for example Mg²⁺, K⁺, and Cl⁻) dissipate much of $\Delta\psi$ during steady illumination, so the pmf is stored mostly as $\Delta pH$. This differs from mitochondria, where $\Delta\psi$ usually dominates. Under illumination, the stromal pH is commonly reported near 7.8–8.0 and the lumen pH near 5.8–6.5, although measured values vary with method and conditions.

### Sources of Protons for the Gradient

All protons are moved into the lumen (or taken up from the stroma) by three processes:

| Source | Mechanism | H⁺ per O₂ (4 electrons, linear flow) |
| --- | --- | --- |
| Water oxidation at PSII | $2H_2O \rightarrow O_2 + 4H^+_{lumen} + 4e^-$ | 4 |
| Cytochrome b6f (Q cycle) | 2 H⁺ translocated per electron | 8 |
| **Total** |  | **12** |

Plastoquinone reduction at PSII also takes protons from the stroma, which contributes to the gradient indirectly: 2 H⁺ are consumed from the stroma per PQH₂ formed.

#### The Q cycle

Cytochrome b6f contains two quinone-binding sites: **Q$_p$** (lumen side) and **Q$_n$** (stroma side).

1. A plastoquinol (PQH₂) binds at Q$_p$ and is oxidized. One electron goes to the high-potential chain (Rieske iron-sulfur protein → cytochrome f → plastocyanin). The other goes to the low-potential chain (heme b$_p$ → heme b$_n$ → heme c$_i$). Both protons from PQH₂ are released into the lumen.
2. After a second PQH₂ is oxidized in the same way, two electrons have accumulated at the low-potential chain. They reduce one plastoquinone (PQ) to PQH₂ at Q$_n$, taking up two protons from the stroma.

**Net reaction per PQH₂ oxidized:**

$$PQH_2 + 2PC_{ox} + 2H^+_{stroma} \rightarrow PQ + 2PC_{red} + 4H^+_{lumen}$$

Without the Q cycle, the H⁺/e⁻ ratio would be 1. With it, the ratio is 2 for this complex.

### ATP Synthase (CF₁CF₀)

#### Architecture

| Component | Subunits | Location | Function |
| --- | --- | --- | --- |
| **CF₀** | a, b, b′, c-ring | Embedded in thylakoid membrane | Proton channel; the c-ring rotates as protons pass |
| **CF₁** | α₃β₃γδε | Stromal side | Catalytic head; contains three catalytic sites on the β subunits |
| **γ subunit** | Central stalk | Connects c-ring to α₃β₃ | Rotates, driving conformational changes in the catalytic sites |
| **Peripheral stalk** (b, b′, δ) | Stator | Side | Holds α₃β₃ in place so the rotor can turn relative to it |

The c-ring in spinach chloroplast ATP synthase contains 14 c subunits (c₁₄). Other organisms have different ring sizes, which changes the proton cost of ATP.

```mermaid
flowchart LR
    LUM["Lumen: high H+"] -->|"H+ enters CF0 at a-c interface"| CRING["c-ring rotates"]
    CRING -->|"H+ exits to stroma"| STR["Stroma: low H+"]
    CRING --> GAMMA["Gamma subunit rotates"]
    GAMMA --> BETA["Three catalytic beta subunits change conformation"]
    BETA --> OUT["ADP + Pi becomes ATP"]
```

#### The binding change mechanism

Proposed by Paul Boyer, this model describes each of the three catalytic β subunits cycling through three states as the γ subunit rotates:

| State | Description |
| --- | --- |
| **Open (O)** | Low affinity for nucleotides; ATP is released and ADP + P$_i$ can enter |
| **Loose (L)** | ADP and P$_i$ bind loosely |
| **Tight (T)** | Substrates are bound tightly and ATP forms spontaneously; the energy input is used mainly to release the tightly bound ATP |

At any moment the three sites are in different states. Each 120° rotation of γ moves every site to the next state and releases one ATP, so one full 360° rotation yields 3 ATP.

#### Proton cost per ATP

Because one full rotation moves $c$ protons (one per c subunit) and yields 3 ATP:

$$\frac{H^+}{ATP} = \frac{c}{3}$$

For $c = 14$: $14/3 \approx 4.67$ H⁺ per ATP.

#### Regulation of chloroplast ATP synthase

The γ subunit of chloroplast CF₁ carries a regulatory disulfide in a unique insert. In light, ferredoxin reduces thioredoxin (via ferredoxin–thioredoxin reductase), which reduces this disulfide and activates the enzyme at a lower pmf threshold. In the dark, the oxidized form requires a higher pmf, which helps prevent ATP hydrolysis when no gradient is present.

### Non-Cyclic Photophosphorylation

#### Step-by-step

1. Light is absorbed by PSII, and P680* donates an electron toward plastoquinone.
2. The Mn₄CaO₅ cluster oxidizes water, releasing O₂ and 4 H⁺ into the lumen (per O₂).
3. Electrons reduce plastoquinone to PQH₂, which diffuses to cytochrome b6f.
4. The Q cycle at b6f moves additional H⁺ into the lumen and passes electrons to plastocyanin.
5. Plastocyanin delivers electrons to PSI, where a second photon boosts them to a very negative potential.
6. Electrons reach ferredoxin and then FNR, which reduces NADP⁺ to NADPH.
7. The lumen-to-stroma proton gradient drives ATP synthase.

#### Worked Example 1: ATP yield and ATP/NADPH ratio

Per O₂ evolved, 4 electrons pass through the chain, producing 2 NADPH and 12 H⁺ in the lumen.

$$\text{ATP per O}_2 = \frac{12\ H^+}{4.67\ H^+/ATP} \approx 2.57$$



$$\text{NADPH per O}_2 = 2$$



$$\frac{ATP}{NADPH} \approx \frac{2.57}{2} \approx 1.29$$

The Calvin–Benson cycle consumes 3 ATP and 2 NADPH per CO₂ fixed (ratio 1.5). Linear flow alone therefore supplies slightly less ATP than needed, and cyclic or other flows are thought to make up the difference.

#### Worked Example 2: Effect of c-ring size

| c-ring size ($c$) | H⁺/ATP ($c/3$) | ATP per O₂ (12 H⁺) | ATP/NADPH |
| --- | --- | --- | --- |
| 14 | 4.67 | 2.57 | 1.29 |
| 15 | 5.00 | 2.40 | 1.20 |
| 13 | 4.33 | 2.77 | 1.38 |
| 12 | 4.00 | 3.00 | 1.50 |

**Interpretation:** A smaller c-ring needs fewer protons per ATP, so more ATP is made from the same gradient. This shows how a structural feature of the enzyme sets the energetic stoichiometry. The table is a calculation from the formula above, not a set of measured values for specific species, apart from the c₁₄ case for spinach.

### Cyclic Photophosphorylation

#### Pathway

Electrons from reduced ferredoxin are returned to the plastoquinone pool instead of reducing NADP⁺. They then pass through cytochrome b6f and plastocyanin back to P700.

```mermaid
flowchart LR
    PSI["PSI (P700)"] -->|"e- after photon"| FD["Ferredoxin"]
    FD -->|"e- return"| PQ["Plastoquinone pool"]
    PQ --> B6F["Cytochrome b6f (H+ pumped)"]
    B6F --> PC["Plastocyanin"]
    PC --> PSI
    B6F -.->|"H+ gradient"| ATPS["ATP synthase makes ATP"]
```

#### Two described routes

| Route | Key proteins | Notes |
| --- | --- | --- |
| PGR5/PGRL1-dependent pathway | PGR5, PGRL1 | Commonly described as sensitive to antimycin A |
| NDH-dependent pathway | Chloroplast NADH dehydrogenase-like complex | Contributes proton pumping in addition to cytochrome b6f |

The relative contributions of the two routes under different conditions, and the exact molecular mechanism of electron return from ferredoxin, remain debated in the literature.

#### Features

- **Only PSI** is involved, so there is no water oxidation, no O₂, and no net NADPH.
- ATP is produced from proton pumping at cytochrome b6f (and via NDH where it operates).
- Photons are used with no net electron export, so the process is energetically a way to convert light into ATP only.

#### Functions of cyclic flow

| Function | Explanation |
| --- | --- |
| Adjusting the ATP/NADPH ratio | Supplies extra ATP when linear flow gives too little for the Calvin–Benson cycle |
| Lumen acidification | Triggers energy-dependent quenching (qE) and slows PQH₂ oxidation at b6f (photosynthetic control) |
| PSI protection | Prevents over-reduction of the PSI acceptor side |
| Support for C₄ metabolism | Bundle sheath cells of C₄ plants have high ATP demand and rely heavily on cyclic flow |

[Inference] How much of the ATP deficit in C₃ plants is actually closed by cyclic flow, as opposed to other mechanisms, is still under investigation, so the relative importance of the ATP-balancing role versus the protective role is not settled.

#### Worked Example 3: Proton accounting in cyclic flow

For each electron that cycles, cytochrome b6f translocates 2 H⁺ (with the Q cycle operating). If one electron cycles per photon absorbed by PSI:

$$\text{H}^+ \text{ per photon at PSI} = 2$$



$$\text{ATP per photon at PSI} = \frac{2}{4.67} \approx 0.43$$

**Interpretation:** Cyclic flow yields roughly 0.43 ATP per absorbed PSI photon in this idealized calculation, which ignores any extra proton pumping by NDH and any proton leak. Extra pumping by NDH (where active) would raise this number.

### Pseudo-Cyclic Photophosphorylation (Water–Water Cycle)

Electrons from PSI are passed to molecular oxygen instead of NADP⁺ (the **Mehler reaction**), forming superoxide:

$$O_2 + e^- \rightarrow O_2^{\bullet-}$$

The reactive oxygen species are then removed:

$$2O_2^{\bullet-} + 2H^+ \xrightarrow{\text{SOD}} H_2O_2 + O_2$$



$$H_2O_2 + 2\,\text{ascorbate} \xrightarrow{\text{APX}} 2H_2O + 2\,\text{monodehydroascorbate}$$

SOD is superoxide dismutase and APX is ascorbate peroxidase. The net result is electron flow from water (at PSII) to water (formed at APX), with proton pumping that generates ATP but no net NADPH or O₂ production.

**Role:** This pathway safely dissipates excess electrons and adds to ATP supply under high light or when NADP⁺ is scarce. In other organisms, flavodiiron proteins (found in cyanobacteria, algae, and some non-flowering plants) provide a related route of electron transfer to O₂.

### Comparison of the Three Modes

| Feature | Non-cyclic | Cyclic | Pseudo-cyclic |
| --- | --- | --- | --- |
| Photosystems | PSII + PSI | PSI | PSII + PSI |
| Electron source | H₂O | Ferredoxin (recycled) | H₂O |
| Final electron acceptor | NADP⁺ | P700 (returns) | O₂ |
| ATP | Yes | Yes | Yes |
| NADPH | Yes | No | No |
| O₂ release | Yes | No | No net |
| Approximate ATP/NADPH contribution | About 1.29 (c₁₄) | ATP only | ATP only |

### Energetics and Thermodynamics

#### Worked Example 4: Minimum proton motive force for ATP synthesis

Assume a phosphorylation potential of about 50 kJ/mol ATP (an illustrative value used for chloroplasts; estimates vary with conditions) and 4.67 H⁺ per ATP.

$$\Delta p_{\min} = \frac{\Delta G_p}{nF} = \frac{50{,}000\ \text{J/mol}}{(4.67)(96{,}485\ \text{C/mol})} \approx 0.111\ \text{V}$$

If $\Delta\psi \approx 0$, the required pH difference is

$$\Delta pH \approx \frac{111\ \text{mV}}{59\ \text{mV/unit}} \approx 1.9\ \text{units}$$

[Inference] This is consistent with the roughly two-unit pH gradients reported for illuminated chloroplasts, but the true value depends on the actual phosphorylation potential in vivo.

#### Worked Example 5: Relating pH difference to proton concentration ratio

A $\Delta pH$ of 2 means

$$\frac{[H^+]_{lumen}}{[H^+]_{stroma}} = 10^{2} = 100$$

The lumen has 100 times the free proton concentration of the stroma.

#### Worked Example 6: Free energy stored per proton

$$\Delta G_{H^+} = F\Delta p = (96{,}485\ \text{C/mol})(0.111\ \text{V}) \approx 10.7\ \text{kJ/mol H}^+$$

For 4.67 protons this is about 50 kJ, matching the assumed phosphorylation potential in Worked Example 4. This is a consistency check on the arithmetic, not an independent measurement.

### Relationship to Other Photosynthetic Steps

| Process | Role of photophosphorylation |
| --- | --- |
| NADPH formation | Occurs alongside ATP in non-cyclic flow; both are inputs to carbon fixation |
| Calvin–Benson cycle | Consumes ATP (3 per CO₂ fixed) and NADPH (2 per CO₂ fixed) |
| Photoprotection | The gradient built by phosphorylation also signals light stress via lumen acidification |
| Regulation | Light-dependent thioredoxin reduction activates both ATP synthase and Calvin–Benson enzymes |

### Comparison with Oxidative Phosphorylation

| Feature | Photophosphorylation | Oxidative phosphorylation |
| --- | --- | --- |
| Energy source | Light | Oxidation of reduced carriers (NADH, FADH₂) by O₂ |
| Location | Thylakoid membrane (or bacterial photosynthetic membrane) | Inner mitochondrial membrane (or bacterial plasma membrane) |
| Electron source | H₂O (non-cyclic) | NADH, FADH₂ |
| Final electron acceptor | NADP⁺ (non-cyclic) | O₂ |
| Proton movement | Into the lumen | Into the intermembrane space |
| Dominant pmf component | ΔpH (in steady light) | Δψ (typically) |
| ATP synthase orientation | Catalytic head in the stroma | Catalytic head in the mitochondrial matrix |
| Net outcome | ATP and NADPH | ATP and H₂O |

Both are chemiosmotic, and both use an F-type ATP synthase. In each case, protons flow back through the ATP synthase to the compartment where the catalytic head sits (stroma or matrix).

### Experimental Methods and Inhibitors

#### Measuring photophosphorylation

| Method | Principle |
| --- | --- |
| Luciferase assay | Firefly luciferase emits light in proportion to ATP concentration |
| ³²P$_i$ incorporation | Radioactive phosphate is incorporated into ATP; ATP is separated and counted |
| pH electrode or pH-sensitive dyes | Light-induced alkalinization of the outside medium indicates proton uptake into thylakoids |
| 9-Aminoacridine fluorescence quenching | The dye accumulates in acidified compartments and its fluorescence is quenched, providing a relative measure of $\Delta pH$ |
| Electrochromic shift (ECS) | Carotenoid absorption shift at about 515 nm reports on $\Delta\psi$ |

#### Inhibitors and uncouplers

| Compound | Effect | Result on photophosphorylation |
| --- | --- | --- |
| DCMU (diuron) | Blocks Q$_B$ site of PSII | Stops non-cyclic flow; cyclic can continue |
| DBMIB | Blocks plastoquinol oxidation at Q$_p$ of b6f | Stops electron flow and proton pumping at b6f |
| Antimycin A | Commonly used to inhibit PGR5-dependent cyclic flow (exact target debated) | Reduces cyclic ATP supply |
| Nigericin | K⁺/H⁺ exchanger | Collapses $\Delta pH$; ATP synthesis falls |
| Valinomycin | K⁺ ionophore | Collapses $\Delta\psi$ |
| Ammonium chloride | Weak base | Dissipates $\Delta pH$ (uncoupler) |
| DCCD | Modifies the CF₀ proton channel | Blocks ATP synthase |
| Oligomycin | Strongly inhibits mitochondrial and many bacterial F₀ channels | Chloroplast ATP synthase is largely insensitive to it |
| Tentoxin | Binds CF₁ | Inhibits ATP synthase in sensitive species |

**Example (illustrative values constructed for teaching, not experimental data):**

| Condition | Relative ATP formed | Interpretation |
| --- | --- | --- |
| Light, no additions | 100 | Control, coupled photophosphorylation |
| Dark | 2 | No driving force |
| Light + DCMU (no artificial donor) | 10 | Linear flow blocked, small residual cyclic activity |
| Light + DCMU + artificial PSI electron donor and mediator | 60 | Electron flow around PSI restores ATP formation |
| Light + nigericin | 5 | $\Delta pH$ collapsed, ATP synthase driven poorly |
| Light + DCCD | 3 | ATP synthase blocked |
| Acid-bath (dark, pH 4 → pH 8, ADP + P$_i$) | 40 | Artificial gradient drives ATP formation |

#### Coupling and the P/O-type ratio

The ratio of ATP formed to electrons transported (or O₂ evolved) is a measure of coupling efficiency:

$$\frac{ATP}{2e^-} = \frac{2 \times (H^+/e^-)}{H^+/ATP} = \frac{2 \times 3}{4.67} \approx 1.29$$

In this calculation, each electron pair moves 6 H⁺ in linear flow (2 from water oxidation and 4 from the Q cycle). Measured values depend on conditions and are often lower because of proton leak and other losses.

### Photophosphorylation in Bacteria

| Organism | Mode | Notes |
| --- | --- | --- |
| Cyanobacteria | Non-cyclic, cyclic, and pseudo-cyclic | Same two photosystems as plants; ATP synthase in thylakoid membranes |
| Purple bacteria | Cyclic only | A single quinone-type reaction center; anoxygenic, no water splitting |
| Green sulfur bacteria | Cyclic and a non-cyclic variant using external electron donors such as sulfide | Iron-sulfur-type reaction center |
| Halobacteria | **Bacteriorhodopsin-based** | A retinal-containing light-driven proton pump makes a proton gradient without a chlorophyll electron transport chain; ATP synthase then makes ATP |

The halobacterial system shows that the chemiosmotic principle does not require a chlorophyll-based photosystem: a light-driven proton pump plus ATP synthase is sufficient.

### Regulation and Balancing

| Mechanism | Trigger | Effect on ATP production |
| --- | --- | --- |
| Thioredoxin activation of ATP synthase | Light, reduced ferredoxin | Activates the enzyme at lower pmf |
| Photosynthetic control | Low lumen pH | Slows PQH₂ oxidation at b6f, limiting electron flow when the gradient is high |
| qE quenching | Low lumen pH | Dissipates excess light energy as heat, protecting photosystems |
| Ion transport (for example KEA3 antiporter) | Changing light | Adjusts the split of pmf between $\Delta pH$ and $\Delta\psi$ |
| Cyclic flow regulation | Redox state of stroma | Tunes ATP/NADPH ratio |

**Key Points**

- When the Calvin–Benson cycle slows (low ADP supply or low NADP⁺), the proton gradient builds up and slows electron flow through feedback.
- A larger fraction of the pmf stored as $\Delta pH$ strengthens photoprotective signaling; a larger fraction as $\Delta\psi$ allows ATP synthesis with less lumen acidification.

### Common Misconceptions

| Misconception | Correction |
| --- | --- |
| "Light directly provides the energy to join ADP and P$_i$." | Light drives electron transport and proton pumping. ATP synthase uses the gradient. |
| "Protons are pumped through ATP synthase into the lumen." | Protons flow through ATP synthase from lumen to stroma, down the gradient. |
| "PSII pumps protons." | PSII releases protons into the lumen when water is oxidized. Cytochrome b6f pumps additional protons through the Q cycle. |
| "Cyclic photophosphorylation produces NADPH." | It produces ATP only. |
| "Cyclic flow involves PSII." | Only PSI participates. |
| "ATP synthesis happens in the lumen." | ATP is formed in the stroma, where the catalytic CF₁ head is located. |
| "The pmf in chloroplasts is mainly electrical." | In steady light it is stored mostly as $\Delta pH$, because counter-ion movements reduce $\Delta\psi$. |
| "The three modes occur in separate cells." | In most oxygenic organisms they can occur in the same thylakoid membrane, with the balance shifting depending on conditions. |

### Comprehension Checkpoints

Try answering before reading the answers.

1. **Why does the acid-bath experiment support the chemiosmotic hypothesis?** Answer: ATP formed in darkness with no electron transport, driven only by an artificial pH gradient. This shows the gradient is sufficient for ATP synthesis.
2. **How many protons enter the lumen per O₂ in linear flow, and what is the ATP yield with a c₁₄ ring?** Answer: 12 H⁺ (4 from water oxidation, 8 from the Q cycle). With 4.67 H⁺ per ATP, this gives about 2.57 ATP.
3. **What happens to ATP and NADPH production if DCMU blocks PSII but cyclic flow remains active?** Answer: Linear flow stops (no O₂, no NADPH from water), but cyclic flow around PSI can still pump protons and make ATP.
4. **Why does a smaller c-ring increase ATP yield per proton?** Answer: One rotation yields 3 ATP regardless of ring size. A ring with fewer c subunits uses fewer protons per rotation, so fewer protons are needed per ATP.
5. **Why is the proton gradient in chloroplasts mostly $\Delta pH$ rather than $\Delta\psi$?** Answer: Counter-ion movements (such as Mg²⁺, K⁺, and Cl⁻) across the thylakoid membrane neutralize most of the electrical potential, leaving the concentration difference of protons as the main stored component.

If any answer was unclear, revisit the corresponding prerequisite: pH and gradients for questions 1 and 5, redox carriers and the Q cycle for question 2 and 3, and the ATP synthase stoichiometry formula for question 4.

**Conclusion**

Photophosphorylation converts light energy into the chemical energy of ATP through chemiosmosis. Light-driven electron transport (non-cyclic, cyclic, or pseudo-cyclic) moves protons into the thylakoid lumen, building a proton motive force that is stored mainly as a pH difference. ATP synthase (CF₁CF₀) harvests this gradient through rotary catalysis, producing ATP in the stroma. The c-ring size sets the proton cost per ATP, and the balance between the three modes lets the chloroplast match its ATP/NADPH output to the needs of carbon fixation and photoprotection.

**Related Topics**

- Light dependent reactions and the Z-scheme
- Calvin–Benson cycle energetics (ATP and NADPH demand)
- Structure and mechanism of F-type ATP synthases
- Oxidative phosphorylation and mitochondrial chemiosmosis
- Cyclic electron flow regulation (PGR5/PGRL1 and NDH)
- Non-photochemical quenching and photosynthetic control
- Ion transport across the thylakoid membrane (KEA3, counter-ions)
- Bacterial photophosphorylation and bacteriorhodopsin
- Engineering of ATP/NADPH balance in synthetic photosynthesis
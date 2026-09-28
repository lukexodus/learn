## Electron Transport Chain Complexes


### Overview

The electron transport chain (ETC) is a series of four multi-subunit protein complexes (plus two mobile electron carriers) embedded in the inner mitochondrial membrane that oxidizes NADH and FADH₂, passing their electrons through a sequence of redox centers of progressively increasing reduction potential, ultimately reducing $O_2$ to $H_2O$. The free energy released during this electron transfer is used to pump protons across the inner membrane, generating the electrochemical gradient that drives ATP synthase (Complex V) — the process of oxidative phosphorylation.

### Thermodynamic Basis

Electron flow proceeds down a redox potential gradient, from carriers with more negative standard reduction potential ($E^{\circ\prime}$) toward those with more positive potential, terminating at $O_2$ ($E^{\circ\prime} = +0.82\ V$), the terminal electron acceptor with the highest affinity for electrons in the chain.

$$\Delta G^{\circ\prime} = -nF\Delta E^{\circ\prime}$$

where $n$ is the number of electrons transferred and $F$ is the Faraday constant. The large, favorable $\Delta E^{\circ\prime}$ between NADH ($E^{\circ\prime} = -0.32\ V$) and $O_2$ accounts for the substantial free energy available for proton pumping.

### Complex I — NADH:Ubiquinone Oxidoreductase

- Largest of the four complexes (~45 subunits in mammals); L-shaped, spanning the membrane with a matrix-facing arm
- Oxidizes NADH, passing electrons through **FMN** (flavin mononucleotide) and a series of **iron-sulfur clusters** to ubiquinone (Q), reducing it to ubiquinol ($QH_2$)

$$NADH + H^+ + Q + 4H^+_{matrix} \rightarrow NAD^+ + QH_2 + 4H^+_{intermembrane}$$

- Pumps 4 protons per NADH oxidized (per 2 electrons transferred)
- A major site of reactive oxygen species (ROS) generation due to electron leakage to $O_2$ at the FMN site

### Complex II — Succinate:Ubiquinone Oxidoreductase (Succinate Dehydrogenase)

- The smallest complex; unique in being entirely membrane-embedded without pumping any protons
- Simultaneously functions as a TCA cycle enzyme (oxidizing succinate to fumarate) and an ETC complex, directly feeding electrons into the Q pool via **FAD** and iron-sulfur clusters

$$\text{Succinate} + Q \rightarrow \text{Fumarate} + QH_2$$

- Because Complex II bypasses Complex I entirely, FADH₂-derived electrons yield fewer protons pumped (and thus less ATP) than NADH-derived electrons — the biochemical basis for the standard 2.5 ATP/NADH vs. 1.5 ATP/FADH₂ yield convention
- Other flavoprotein dehydrogenases (e.g., glycerol-3-phosphate dehydrogenase, electron-transferring flavoprotein from fatty acid β-oxidation) also feed electrons into the Q pool at this same entry level, independent of Complex II itself

### Coenzyme Q (Ubiquinone) — Mobile Carrier

- A small, lipid-soluble benzoquinone derivative that diffuses freely within the hydrophobic core of the inner membrane
- Accepts electrons from Complexes I and II (and other flavoprotein dehydrogenases), shuttling them to Complex III
- Can exist in three redox states: fully oxidized (Q), semiquinone radical ($Q^{\bullet-}$), and fully reduced (ubiquinol, $QH_2$) — this two-electron/one-electron flexibility is mechanistically important for the Q cycle at Complex III

### Complex III — Cytochrome bc1 Complex (Ubiquinol:Cytochrome c Oxidoreductase)

- Oxidizes ubiquinol and reduces cytochrome c via the **Q cycle**, a mechanism that allows a two-electron carrier ($QH_2$) to sequentially reduce two molecules of the one-electron carrier cytochrome c
- Contains cytochrome b (two heme groups, $b_L$ and $b_H$), cytochrome $c_1$, and a Rieske iron-sulfur protein

$$QH_2 + 2\ \text{cytochrome } c_{(ox)} + 2H^+_{matrix} \rightarrow Q + 2\ \text{cytochrome } c_{(red)} + 4H^+_{intermembrane}$$

- The Q cycle's bifurcated electron pathway (one electron proceeds directly to the Rieske center/cytochrome c, the other recycles through cytochrome b to partially reduce a second Q molecule) results in net translocation of 4 protons per $QH_2$ oxidized, despite only 2 electrons ultimately reaching cytochrome c
- **[Inference]** The precise mechanistic details of the Q cycle (particularly the "leaky" semiquinone intermediate at the $Q_o$ site) remain an area of ongoing biophysical refinement in some respects, though the overall stoichiometry is well established

### Cytochrome c — Mobile Carrier

- A small, water-soluble heme protein loosely associated with the outer face of the inner membrane (intermembrane space side)
- Shuttles single electrons from Complex III to Complex IV
- Notably, cytochrome c release from mitochondria into the cytosol is a key trigger of the intrinsic apoptosis pathway (forming the apoptosome with Apaf-1 and caspase-9), linking ETC architecture directly to programmed cell death signaling

### Complex IV — Cytochrome c Oxidase

- Terminal complex of the chain; catalyzes the four-electron reduction of molecular oxygen to water
- Contains **cytochrome a, cytochrome a3, and two copper centers ($Cu_A$, $Cu_B$)**; the binuclear cytochrome a3-$Cu_B$ center is where $O_2$ reduction actually occurs

$$4\ \text{cytochrome } c_{(red)} + O_2 + 8H^+_{matrix} \rightarrow 4\ \text{cytochrome } c_{(ox)} + 2H_2O + 4H^+_{intermembrane}$$

- Pumps 4 protons per $O_2$ reduced (in addition to consuming 4 additional matrix protons in forming water, sometimes distinguished as "scalar" vs. "vectorial" protons)
- **Cyanide, azide, and carbon monoxide** are classic inhibitors, binding the heme a3-$Cu_B$ center and blocking terminal electron transfer — explaining cyanide's rapid lethality via near-total shutdown of oxidative ATP production

### Diagram: Electron Transport Chain and Proton Pumping (svg_diagram)

```mermaid
flowchart LR
    NADH[NADH] -->|oxidized by| C1["Complex I<br/>(4H+ pumped)"]
    SUCC[Succinate] -->|oxidized by| C2["Complex II<br/>(0H+ pumped)"]
    C1 --> Q["Ubiquinone Q pool"]
    C2 --> Q
    Q -->|Q cycle| C3["Complex III<br/>(4H+ pumped)"]
    C3 --> CytC["Cytochrome c"]
    CytC --> C4["Complex IV<br/>(4H+ pumped)"]
    C4 -->|reduces| O2["O2 to H2O"]
    C1 -.->|pumps H+ to| IMS["Intermembrane space H+ gradient"]
    C3 -.->|pumps H+ to| IMS
    C4 -.->|pumps H+ to| IMS
    IMS -->|drives| CV["Complex V: ATP synthase"]
    CV --> ATP["ATP"]
```

### Complex V — ATP Synthase (F1F0-ATPase)

Though not formally one of the four "electron transport" complexes (it conducts no redox chemistry), ATP synthase is the functional endpoint of the chain, mechanistically coupled to it via the proton-motive force.

- **$F_0$ subunit**: membrane-embedded, forms the proton channel; proton flux drives rotation of the c-ring
- **$F_1$ subunit**: matrix-facing catalytic head (three αβ catalytic pairs plus central γ stalk); rotation of the γ subunit (driven by $F_0$) induces cyclical conformational changes in the β subunits (binding change mechanism: open → loose → tight states) that catalyze ADP + Pi → ATP condensation and release

$$ADP + P_i \xrightarrow{\text{ATP synthase, driven by H}^+ \text{gradient}} ATP + H_2O$$

- The stoichiometry of protons required per ATP synthesized depends on the c-ring subunit number (species-variable, typically 8-14 c-subunits), underlying the fractional P/O ratios (2.5 ATP/NADH, 1.5 ATP/FADH₂) used in modern energy accounting

### The Proton-Motive Force

The energy stored in the proton gradient (proton-motive force, PMF) has two components:

$$\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta pH$$

- $\Delta\psi$: the electrical membrane potential (chemical charge separation, matrix negative)
- $\Delta pH$: the chemical concentration gradient (matrix more alkaline)
- Both components contribute to the driving force for proton re-entry through ATP synthase; in mitochondria, $\Delta\psi$ typically dominates over $\Delta pH$

### Uncoupling and Inhibitors

| Agent | Site of Action | Effect |
| --- | --- | --- |
| Rotenone | Complex I | Blocks electron transfer from Fe-S clusters to Q |
| Antimycin A | Complex III | Blocks electron transfer at the Q cycle |
| Cyanide, azide, CO | Complex IV | Blocks terminal electron transfer to $O_2$ |
| Oligomycin | ATP synthase ($F_0$) | Blocks proton flow through the channel, halting ATP synthesis |
| 2,4-Dinitrophenol (DNP), FCCP | Inner membrane (protonophores) | Dissipate the proton gradient without ATP synthesis, uncoupling electron transport from phosphorylation |
| UCP1 (thermogenin, brown adipose tissue) | Inner membrane | Physiological uncoupling protein; dissipates PMF as heat (non-shivering thermogenesis) rather than pathological uncoupling |

### Worked Example: Predicting Effect of Complex III Inhibition on Complex I and IV Redox States

**Example**

Administration of antimycin A blocks electron flow at Complex III.

Prediction: Upstream of the block (Complex I, Complex II, the Q pool) becomes maximally **reduced**, since electrons continue flowing in from NADH/succinate but cannot exit forward. Downstream of the block (cytochrome c, Complex IV) becomes maximally **oxidized**, since no further electrons arrive from Complex III, while Complex IV continues passing any residual electrons to $O_2$. This "upstream reduced, downstream oxidized" logic is the general diagnostic principle for localizing any ETC inhibitor's site of action from redox-state measurements (e.g., via spectrophotometric monitoring of cytochrome absorbance changes).

### Conclusion

The electron transport chain comprises four sequentially arranged redox complexes (plus two mobile carriers, Q and cytochrome c) that channel electrons from NADH and FADH₂ toward oxygen, using the released free energy to establish a proton-motive force across the inner mitochondrial membrane. This gradient is the direct energetic link to ATP synthase, making the ETC and oxidative phosphorylation mechanistically inseparable (chemiosmotic coupling) — a relationship exploitable both by natural regulatory uncoupling (thermogenesis) and pharmacological/toxicological inhibition at specific complexes.

**Related Topics**

- Chemiosmotic theory (Peter Mitchell) and proton-motive force
- Oxidative phosphorylation and ATP synthase mechanism (binding change model)
- Reactive oxygen species generation and mitochondrial oxidative stress
- Mitochondrial DNA-encoded ETC subunits and mitochondrial disease
- Brown adipose tissue thermogenesis and UCP1 physiology
- Cyanide toxicity: mechanism and clinical management
- NADH shuttle systems (malate-aspartate, glycerol-3-phosphate) linking cytosolic to mitochondrial NADH
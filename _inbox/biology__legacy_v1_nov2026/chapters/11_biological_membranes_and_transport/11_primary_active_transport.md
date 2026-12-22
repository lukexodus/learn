## Primary Active Transport


### Overview

**Primary active transport** is the movement of a solute across a biological membrane against its electrochemical gradient, powered directly by a primary energy source coupled to the transport protein. The energy source is most often the hydrolysis of ATP, but it can also be light absorption, electron transport (redox) energy, decarboxylation, or pyrophosphate hydrolysis. The transport proteins that perform this work are called **pumps**.

Primary active transport differs from secondary active transport, in which a solute is driven uphill by the downhill movement of a second solute (typically Na$^+$ or H$^+$) and the energy is supplied indirectly by a pre-existing ion gradient. The gradients created by primary pumps are the energy currency that secondary transporters, channels, and signaling processes then use.

**Key Points**

- Primary pumps couple a conformational cycle of the protein directly to an exergonic reaction (e.g., ATP hydrolysis, $\Delta G^{\circ\prime} \approx -30.5$ kJ·mol$^{-1}$ under standard conditions; the actual cellular value is considerably more negative, commonly about $-50$ to $-65$ kJ·mol$^{-1}$, and varies with conditions).
- Transport is vectorial: the pump has a defined orientation in the membrane, so substrate is moved in one direction.
- Pumps generate and maintain ion gradients, membrane potential, and the ionic composition of cytosol and organelles.
- Many pumps are electrogenic, contributing directly to membrane potential.
- Pumps exhibit saturable, specific, inhibitor-sensitive kinetics, like enzymes.

### Thermodynamic Foundation

The free-energy cost of moving a solute $X$ of charge $z$ from compartment 1 to compartment 2 is:

$$\Delta G_{transport} = RT\ln\frac{[X]_2}{[X]_1} + zF\Delta\psi$$

where $\Delta\psi = \psi_2 - \psi_1$, $F$ is the Faraday constant (96,485 C·mol$^{-1}$), $R$ is the gas constant, and $T$ is absolute temperature.

For uphill transport, $\Delta G_{transport} > 0$. A pump can drive it if the coupled reaction is sufficiently exergonic:

$$n\,\Delta G_{transport} + \Delta G_{ATP} < 0$$

where $n$ is the number of transported ions (or solute molecules) per ATP hydrolyzed. The actual ATP hydrolysis free energy depends on the phosphorylation potential:

$$\Delta G_{ATP} = \Delta G^{\circ\prime} + RT\ln\frac{[ADP][P_i]}{[ATP]}$$

The maximum gradient a pump can sustain at thermodynamic equilibrium (zero net flux) is reached when $n\,\Delta G_{transport} = -\Delta G_{ATP}$. Real pumps operate below this limit because of leak pathways and kinetic constraints.

### Energy Sources for Primary Active Transport

| Energy Source | Pump Class | Example | Transported Species |
| --- | --- | --- | --- |
| ATP hydrolysis (phosphorylated intermediate) | P-type ATPase | Na$^+$/K$^+$-ATPase, SERCA, PMCA, H$^+$/K$^+$-ATPase | Na$^+$, K$^+$, Ca$^{2+}$, H$^+$ |
| ATP hydrolysis (rotary) | V-type ATPase | Lysosomal and vacuolar H$^+$-ATPase | H$^+$ |
| ATP hydrolysis (rotary, reversible) | F-type ATP synthase/ATPase | Mitochondrial F$_1$F$_o$ | H$^+$ (usually runs in synthesis direction) |
| ATP hydrolysis (nucleotide-binding domains) | ABC transporter | P-glycoprotein (ABCB1), CFTR (channel exception), TAP | Drugs, lipids, peptides, ions |
| Light | Light-driven pump | Bacteriorhodopsin, halorhodopsin | H$^+$, Cl$^-$ |
| Electron transport (redox) | Respiratory complexes | Complex I, III, IV | H$^+$ |
| Decarboxylation | Decarboxylase-coupled pump | Oxaloacetate decarboxylase Na$^+$ pump (some bacteria) | Na$^+$ |
| Pyrophosphate hydrolysis | H$^+$-PPase | Plant vacuolar H$^+$-pyrophosphatase | H$^+$ |

### Classification Overview

```mermaid
flowchart TD
    A["Primary Active Transport"] --> B["ATP-driven pumps"]
    A --> C["Light-driven pumps"]
    A --> D["Redox-driven pumps"]
    A --> E["Decarboxylation-driven pumps"]
    A --> F["Pyrophosphate-driven pumps"]
    B --> B1["P-type: phosphorylated Asp intermediate"]
    B --> B2["V-type: rotary, acidify organelles"]
    B --> B3["F-type: rotary, ATP synthase"]
    B --> B4["ABC: ATP-binding cassette"]
    C --> C1["Bacteriorhodopsin: H+ out"]
    C --> C2["Halorhodopsin: Cl- in"]
    D --> D1["Respiratory complexes I, III, IV"]
    D --> D2["Photosynthetic cytochrome b6f"]
    E --> E1["Oxaloacetate decarboxylase Na+ pump"]
    F --> F1["Plant vacuolar H+-PPase"]
```

### P-Type ATPases

#### Defining Features

**P-type ATPases** form a covalent **phosphoaspartyl intermediate** during their catalytic cycle. The conserved signature motif surrounding the phosphorylated aspartate is DKTGT. They are inhibited by vanadate, which mimics the transition state of phosphate transfer.

Structurally, the catalytic $\alpha$-subunit (or equivalent single polypeptide) contains:

- **Transmembrane (M) domain:** typically 10 helices (M1–M10) forming the ion-binding sites and translocation pathway.
- **A (actuator) domain:** acts as a built-in phosphatase and transmits conformational changes.
- **P (phosphorylation) domain:** contains the aspartate that is transiently phosphorylated.
- **N (nucleotide-binding) domain:** binds ATP and positions it for phosphoryl transfer.

#### The Post–Albers (E1/E2) Cycle

P-type ATPases cycle between two principal conformations:

- **E1:** ion-binding sites open to the cytosol, with high affinity for the ion transported outward (e.g., Na$^+$), and ATP-sensitive.
- **E2:** ion-binding sites open to the extracellular side (or lumen), with low affinity for the outward-transported ion and high affinity for the inward-transported ion (e.g., K$^+$).

```mermaid
flowchart LR
    S1["E1: sites open to cytosol, ATP bound"] -->|"3 Na+ bind"| S2["E1-ATP-3Na+: occluded"]
    S2 -->|"Asp phosphorylated, ADP released"| S3["E1P-3Na+: ADP-sensitive, occluded"]
    S3 -->|"conformational transition"| S4["E2P: open to extracellular side"]
    S4 -->|"3 Na+ released, 2 K+ bind"| S5["E2P-2K+"]
    S5 -->|"dephosphorylation, Pi released"| S6["E2-2K+: occluded"]
    S6 -->|"ATP binds, 2 K+ released to cytosol"| S1
```

#### Na$^+$/K$^+$-ATPase (Sodium–Potassium Pump)

**Stoichiometry and net reaction**

$$3\,Na^+_{in} + 2\,K^+_{out} + ATP + H_2O \rightarrow 3\,Na^+_{out} + 2\,K^+_{in} + ADP + P_i$$

The pump is **electrogenic**: each cycle moves a net charge of +1 outward. Subunit composition:

- **$\alpha$-subunit:** catalytic, ion-binding, ATP-binding, 10 TM helices. Four isoforms ($\alpha$1–$\alpha$4) with tissue-specific distribution.
- **$\beta$-subunit:** required for correct folding, plasma membrane targeting, and stability. Three isoforms.
- **FXYD proteins:** small regulatory subunits (e.g., phospholemman in heart) that tune affinity and kinetics.

**Physiological roles**

- Maintains the high intracellular K$^+$ and low intracellular Na$^+$ typical of animal cells.
- Contributes directly to the resting membrane potential through its electrogenic action (a smaller contribution than K$^+$ leak channels).
- Establishes the Na$^+$ gradient that drives secondary active transport (SGLT, NKCC, NHE, NCX, neurotransmitter transporters).
- Controls cell volume by countering the colloid-osmotic (Donnan) tendency of cells to swell.
- Consumes a large fraction of cellular ATP in many tissues. [Inference: commonly cited estimates range from roughly 20–40% of resting ATP expenditure in many cell types, and higher in neurons and renal tubule cells; exact values vary by tissue and conditions.]

**Inhibitors and clinical relevance**

- **Cardiac glycosides (ouabain, digoxin):** bind the extracellular face of the E2P state and block the pump. In cardiac muscle, the resulting rise in intracellular Na$^+$ reduces Ca$^{2+}$ extrusion through the Na$^+$/Ca$^{2+}$ exchanger, raising intracellular Ca$^{2+}$ and increasing contractility.
- **Vanadate:** a general P-type inhibitor.

#### Sarcoplasmic/Endoplasmic Reticulum Ca$^{2+}$-ATPase (SERCA)

SERCA transports **2 Ca$^{2+}$ per ATP** from the cytosol into the lumen of the sarcoplasmic or endoplasmic reticulum, and counter-transports H$^+$ (commonly reported as 2–3 H$^+$ per cycle).

- Lowers cytosolic Ca$^{2+}$ to approximately 100 nM in resting cells, against luminal concentrations in the high micromolar to low millimolar range.
- Enables muscle relaxation after contraction.
- **Phospholamban** inhibits cardiac SERCA2a in its dephosphorylated state. Phosphorylation of phospholamban (by PKA or CaMKII) relieves inhibition, which accelerates relaxation after $\beta$-adrenergic stimulation.
- Inhibited by the plant-derived **thapsigargin** (highly specific), cyclopiazonic acid, and 2,5-di-tert-butylhydroquinone (BHQ).
- SERCA was the first P-type ATPase crystallized in multiple conformational states, which defined the structural basis of the E1/E2 cycle.

#### Plasma Membrane Ca$^{2+}$-ATPase (PMCA)

- Extrudes **1 Ca$^{2+}$ per ATP** across the plasma membrane.
- High affinity for Ca$^{2+}$ and regulated by **calmodulin**, which relieves autoinhibition by the C-terminal tail.
- Provides fine control of resting cytosolic Ca$^{2+}$, whereas the Na$^+$/Ca$^{2+}$ exchanger provides high-capacity extrusion during large Ca$^{2+}$ loads.

#### Gastric H$^+$/K$^+$-ATPase

- Located in the apical (secretory canalicular) membrane of gastric parietal cells.
- Exchanges **1 H$^+$ (out) for 1 K$^+$ (in)** per ATP (electroneutral under physiological conditions), acidifying the stomach lumen to a pH near 1.
- Inhibited by **proton-pump inhibitors** (omeprazole, esomeprazole, pantoprazole), which are prodrugs activated in acid and then covalently modify cysteine residues. Potassium-competitive acid blockers (e.g., vonoprazan) inhibit reversibly.

#### Other P-Type Subfamilies

| Subfamily | Substrate | Representative Role |
| --- | --- | --- |
| P1B | Cu$^+$, Zn$^{2+}$, other heavy metals | ATP7A and ATP7B; mutations cause Menkes disease and Wilson disease |
| P4 | Phospholipids (flippases) | Maintain phosphatidylserine asymmetry in the inner leaflet |
| P3A | H$^+$ | Plant and fungal plasma membrane H$^+$-ATPase (AHA, Pma1) |
| P5 | Polyamines, other substrates | ATP13A2 (mutations linked to Kufor–Rakeb syndrome) |

### V-Type ATPases

**V-type (vacuolar) ATPases** are large, multisubunit **rotary** complexes that hydrolyze ATP to pump protons into organelles or across plasma membranes.

- **V$_1$ domain (peripheral, cytosolic):** catalytic subunits (A$_3$B$_3$) arranged around a central stalk. ATP hydrolysis drives rotation of the central rotor.
- **V$_o$ domain (membrane-embedded):** a ring of c-subunits and the a-subunit forming the proton path. Rotation of the c-ring relative to the a-subunit translocates protons.
- Operate by a **rotary mechanism** analogous to that of F-type ATP synthase, but run in the ATP-hydrolysis direction.
- **Regulation:** reversible disassembly of V$_1$ from V$_o$, regulated by glucose availability, pH, and signaling.

**Functions**

- Acidification of lysosomes, endosomes, Golgi, and secretory vesicles. This supports hydrolase activity, receptor–ligand dissociation, and coupled uptake of neurotransmitters into synaptic vesicles.
- Plasma membrane V-ATPases in osteoclasts (bone resorption), renal intercalated cells (urinary acidification), and some tumor cells (extracellular acidification).
- Plant vacuolar acidification and the proton-motive force used to drive vacuolar secondary transport.
- Inhibited by **bafilomycin A1** and **concanamycin A**.

### F-Type ATPases (ATP Synthase)

**F$_1$F$_o$ ATP synthase** is a rotary enzyme that normally runs in the direction of **ATP synthesis**, using the proton-motive force (PMF) to make ATP. It is included in this discussion because it operates by the same rotary principles as V-ATPases and can run in reverse to hydrolyze ATP and pump protons under conditions of collapsed PMF.

- **F$_o$ (membrane):** c-ring and a-subunit form the proton channel. Proton flow turns the c-ring.
- **F$_1$ (catalytic):** $\alpha_3\beta_3$ hexamer with a central $\gamma$ subunit. Rotation of $\gamma$ induces conformational changes in the three $\beta$ subunits (the binding-change mechanism).
- Approximately 3 to 4 H$^+$ are translocated per ATP, depending on the c-ring size of the species. [Inference: values vary with organism; for example, commonly cited ratios are near 2.7 H$^+$ per ATP in vertebrate mitochondria plus an additional proton for phosphate/ADP import.]

### ABC Transporters

**ATP-binding cassette (ABC) transporters** use ATP binding and hydrolysis to move substrates across membranes. A minimal functional unit contains two transmembrane domains (TMDs) and two nucleotide-binding domains (NBDs).

**Mechanism (ATP-switch model)**

1. In the nucleotide-free state, the NBDs are separated and the TMDs are open to the cytosol (inward-facing) for exporters.
2. Substrate binds in the TMD cavity.
3. ATP binds both NBDs, which dimerize ("sandwich" dimer) and drive TMDs to an outward-facing conformation.
4. Substrate is released to the extracellular side or into the outer leaflet.
5. ATP hydrolysis and release of $P_i$ and ADP reset the transporter.

**Selected members**

| Transporter | Gene | Direction | Substrates | Clinical Relevance |
| --- | --- | --- | --- | --- |
| P-glycoprotein (MDR1) | ABCB1 | Export | Broad hydrophobic compounds, many drugs | Multidrug resistance in cancer; blood–brain barrier function |
| TAP1/TAP2 | ABCB2/ABCB3 | Export from cytosol into ER lumen | Peptides for MHC class I loading | Antigen presentation; viral evasion |
| BSEP | ABCB11 | Export | Bile salts | Progressive familial intrahepatic cholestasis |
| CFTR | ABCC7 | Gated Cl$^-$ channel | Cl$^-$, HCO$_3^-$ | Cystic fibrosis |
| ABCA1 | ABCA1 | Export | Cholesterol, phospholipids | Tangier disease |
| ABCG2 (BCRP) | ABCG2 | Export | Drugs, urate | Drug resistance; gout susceptibility |
| MalFGK$_2$ (bacterial) | malFGK | Import | Maltose via periplasmic binding protein | Model bacterial importer |

**CFTR is a notable exception:** it is a member of the ABC family that functions as an ATP-gated anion channel rather than as an active pump. [Inference: its pore opens and closes through the NBD dimerization cycle, which illustrates that the ABC fold can support channel as well as pump function.]

### Light-Driven Pumps

**Bacteriorhodopsin** (from *Halobacterium salinarum*) is a seven-transmembrane-helix protein containing a covalently bound **retinal** chromophore.

- Absorption of a photon isomerizes retinal from all-*trans* to 13-*cis*.
- The isomerization drives a photocycle in which a proton is transferred from the retinal Schiff base to an acceptor aspartate, released to the extracellular side, and then reprotonation occurs from the cytoplasmic side.
- Net result: one H$^+$ pumped outward per photon, which generates a PMF used by ATP synthase.

**Halorhodopsin** pumps Cl$^-$ inward. Both families are widely used as **optogenetic tools** (e.g., archaerhodopsin, halorhodopsin variants) to control neuronal membrane potential with light.

### Redox-Driven Pumps (Respiratory Chain)

Electron transport complexes couple exergonic electron transfer to proton translocation:

| Complex | Electron Donor → Acceptor | H$^+$ Translocated per 2 e$^-$ (commonly cited) |
| --- | --- | --- |
| Complex I (NADH:ubiquinone oxidoreductase) | NADH → ubiquinone | 4 |
| Complex III (cytochrome $bc_1$) | Ubiquinol → cytochrome $c$ | 4 (Q-cycle; net of 2 charge-translocated per $e^-$ pair beyond scalar protons) |
| Complex IV (cytochrome $c$ oxidase) | Cytochrome $c$ → O$_2$ | 2 |

Complex II (succinate dehydrogenase) does not pump protons. These stoichiometries are commonly cited values and some details (especially for Complex III and IV) remain areas of active research. [Inference: exact proton-pumping stoichiometries can be reported differently depending on how scalar versus vectorial protons are counted.]

### Kinetics and Experimental Characterization

Pump turnover, like enzyme catalysis, can be described by Michaelis–Menten kinetics for each substrate (ATP, transported ions):

$$v = \frac{V_{max}[S]}{K_m + [S]}$$

For ion activation that shows cooperativity, the Hill equation is more appropriate:

$$v = \frac{V_{max}[S]^{h}}{K_{0.5}^{h} + [S]^{h}}$$

where $h$ is the Hill coefficient and $K_{0.5}$ is the concentration producing half-maximal activation. For example, cytosolic Na$^+$ activation of the Na$^+$/K$^+$-ATPase is typically cooperative, with $h$ near 3, consistent with three binding sites.

Typical turnover numbers for pumps are low (on the order of $10^{1}$–$10^{2}$ s$^{-1}$; values vary by pump, temperature, and conditions), far lower than ion channels.

**Common experimental approaches**

- **ATPase activity assays:** measure $P_i$ release (e.g., malachite green) or use coupled enzyme assays (pyruvate kinase/lactate dehydrogenase linked to NADH oxidation) to quantify hydrolysis.
- **Ion flux measurements:** radioisotopes ($^{22}$Na$^+$, $^{86}$Rb$^+$ as a K$^+$ analog, $^{45}$Ca$^{2+}$) or ion-sensitive fluorescent dyes.
- **Proteoliposome reconstitution:** insert purified pump into vesicles of defined lipid composition to demonstrate that a single protein couples ATP hydrolysis to transport.
- **Electrophysiology:** pump currents measured by whole-cell patch clamp or in *Xenopus* oocytes using two-electrode voltage clamp.
- **Structural biology:** X-ray crystallography and cryo-EM trap pumps in E1, E1P, E2P, and E2 states using ATP analogs (AMPPCP), transition-state analogs (AlF$_4^-$, MgF$_4^{2-}$), or inhibitors.

### Worked Example: Energetics of the Na$^+$/K$^+$-ATPase

Assume 37 °C ($RT \approx 2.577$ kJ·mol$^{-1}$) and illustrative values:

- $[Na^+]_{out} = 145$ mM, $[Na^+]_{in} = 12$ mM
- $[K^+]_{out} = 4$ mM, $[K^+]_{in} = 140$ mM
- $\Delta\psi = \psi_{in} - \psi_{out} = -70$ mV
- Cellular $\Delta G_{ATP} \approx -55$ kJ·mol$^{-1}$

**Step 1: Na$^+$ export (3 Na$^+$ out), uphill**

Chemical term per Na$^+$:

$$RT\ln\frac{145}{12} = 2.577 \times 2.49 = 6.42\ \text{kJ·mol}^{-1}$$

Electrical term for moving $+1$ charge from inside to outside, against an inside-negative potential:

$$zF(\psi_{out} - \psi_{in}) = (96.485)(+0.070) = +6.75\ \text{kJ·mol}^{-1}$$

Per Na$^+$: $6.42 + 6.75 = 13.2$ kJ·mol$^{-1}$. For 3 Na$^+$: $\approx 39.5$ kJ·mol$^{-1}$.

**Step 2: K$^+$ import (2 K$^+$ in), uphill chemically but favored electrically**

Chemical term per K$^+$:

$$RT\ln\frac{140}{4} = 2.577 \times 3.56 = 9.16\ \text{kJ·mol}^{-1}$$

Electrical term for moving $+1$ charge into an inside-negative cell:

$$zF(\psi_{in} - \psi_{out}) = (96.485)(-0.070) = -6.75\ \text{kJ·mol}^{-1}$$

Per K$^+$: $9.16 - 6.75 = 2.41$ kJ·mol$^{-1}$. For 2 K$^+$: $\approx 4.8$ kJ·mol$^{-1}$.

**Step 3: Total cost versus ATP energy**

$$\Delta G_{transport} \approx 39.5 + 4.8 = 44.3\ \text{kJ·mol}^{-1}$$



$$\Delta G_{total} = 44.3 + (-55) = -10.7\ \text{kJ·mol}^{-1}$$

**Output**



```
Energy required for transport : +44.3 kJ/mol per cycle
Energy released by ATP        : -55.0 kJ/mol
Net                           : -10.7 kJ/mol  (pump is thermodynamically favorable)
```

**Conclusion (Worked Example)**

Under these illustrative conditions the pump has about 10.7 kJ·mol$^{-1}$ of thermodynamic margin. If the cytosolic ATP:ADP ratio falls or the Na$^+$ gradient becomes steeper, the margin shrinks, and in the limiting case the pump stalls. These figures are illustrative and vary with cell type and conditions.

```python
import math

R = 8.314e-3       # kJ/(mol*K)
T = 310.15         # K
F = 96.485         # kJ/(mol*V)
RT = R * T

Na_out, Na_in = 145.0, 12.0
K_out, K_in = 4.0, 140.0
dpsi = -0.070      # V, psi_in - psi_out
dG_ATP = -55.0     # kJ/mol (illustrative cellular value)

# Na+ exported (in -> out): chemical term + electrical term (+1 charge going out)
dG_Na = RT * math.log(Na_out / Na_in) + F * (-dpsi)
# K+ imported (out -> in): chemical term + electrical term (+1 charge going in)
dG_K = RT * math.log(K_in / K_out) + F * dpsi

total = 3 * dG_Na + 2 * dG_K
print(f"Na+ per ion : {dG_Na:6.2f} kJ/mol")
print(f"K+  per ion : {dG_K:6.2f} kJ/mol")
print(f"Transport   : {total:6.2f} kJ/mol")
print(f"Net w/ ATP  : {total + dG_ATP:6.2f} kJ/mol")
```

**Output**



```
Na+ per ion :  13.17 kJ/mol
K+  per ion :   2.41 kJ/mol
Transport   :  44.33 kJ/mol
Net w/ ATP  : -10.67 kJ/mol
```

### Comparison of Major Primary Active Transporter Classes

| Feature | P-type | V-type | F-type | ABC |
| --- | --- | --- | --- | --- |
| Mechanism | E1/E2 conformational cycle with phosphoenzyme | Rotary | Rotary | NBD dimerization (ATP switch) |
| Covalent intermediate | Yes (aspartyl phosphate) | No | No | No |
| Typical substrates | Na$^+$, K$^+$, Ca$^{2+}$, H$^+$, metals, lipids | H$^+$ | H$^+$ | Drugs, lipids, peptides, sugars, ions |
| Subunit complexity | Usually 1–3 subunits | ~13+ subunits | ~8+ subunits (varies) | Two TMDs plus two NBDs |
| Vanadate sensitive | Yes | No | No | Often (trapping ADP-vanadate in the NBDs) |
| Characteristic inhibitor | Ouabain, thapsigargin, omeprazole | Bafilomycin | Oligomycin | Verapamil/tariquidar (P-gp modulators) |
| Typical location | Plasma membrane, ER/SR | Endomembranes, some plasma membranes | Inner mitochondrial, thylakoid, bacterial plasma membranes | Plasma membrane, ER, mitochondria |

### Physiological and Clinical Significance

- **Nerve and muscle excitability:** the Na$^+$/K$^+$-ATPase maintains the ion gradients that underlie action potentials.
- **Cardiac function:** SERCA, PMCA, and Na$^+$/K$^+$-ATPase jointly control Ca$^{2+}$ cycling, contraction, and relaxation.
- **Digestion:** gastric H$^+$/K$^+$-ATPase generates stomach acid, and Na$^+$/K$^+$-ATPase drives intestinal and renal secondary transport.
- **Metal homeostasis:** ATP7B mutations cause Wilson disease (copper accumulation); ATP7A mutations cause Menkes disease (copper deficiency).
- **Drug disposition and resistance:** ABC transporters limit oral drug absorption, brain penetration, and chemotherapy efficacy.
- **Lysosomal and bone biology:** V-ATPase dysfunction can cause renal tubular acidosis (ATP6V1B1, ATP6V0A4) and osteopetrosis (TCIRG1).
- **Energy conversion:** redox-driven and light-driven pumps create the proton-motive force that powers ATP synthesis.

Clinical outcomes vary with genotype, tissue, and context.

### Common Misconceptions

- **"Primary active transport always uses ATP."** ATP is the most common source, but light, redox reactions, decarboxylation, and pyrophosphate can also directly drive pumps.
- **"The Na$^+$/K$^+$-ATPase sets the resting membrane potential."** It contributes directly through electrogenic transport but its larger role is maintaining the Na$^+$ and K$^+$ gradients that K$^+$ leak channels then convert into the resting potential.
- **"ATP is transferred to the transported ion."** In P-type pumps, the phosphate is transferred to the protein (an aspartate), not to the ion. The phosphorylation changes protein conformation and ion affinity.
- **"Pumps and channels differ only in speed."** Pumps are gated by a coupled energy-releasing reaction and can move solutes uphill. Channels only allow downhill flux.

### Summary

**Key Points**

- Primary active transport couples uphill solute movement directly to an energy source, most commonly ATP hydrolysis.
- P-type ATPases use a phosphorylated aspartate intermediate and E1/E2 cycling; V-type and F-type ATPases are rotary; ABC transporters use NBD dimerization.
- The Na$^+$/K$^+$-ATPase (3 Na$^+$ out, 2 K$^+$ in) establishes the gradients that power much of cellular physiology.
- Thermodynamic feasibility is determined by comparing the electrochemical work to the free energy of the driving reaction.
- Pumps are the targets of many drugs, including cardiac glycosides, proton-pump inhibitors, and diuretic-related pathways.

**Conclusion**

Primary active transport converts chemical, electrical, or light energy into stored electrochemical gradients across membranes. These gradients drive secondary transport, electrical signaling, volume regulation, calcium signaling, and ATP synthesis. A quantitative understanding of pump stoichiometry, kinetics, and thermodynamics explains both normal physiology and the mechanisms of many diseases and therapies.

**Related Topics**

- Secondary active transport and ion-gradient coupling
- Carrier proteins and alternating access
- Channel proteins and gating
- Membrane potential and the Nernst and Goldman–Hodgkin–Katz equations
- Oxidative phosphorylation and chemiosmotic theory
- Photosynthetic electron transport and photophosphorylation
- Structural biology of P-type ATPases (E1/E2 conformational states)
- ABC transporter structure and multidrug resistance
- Calcium signaling and excitation–contraction coupling
- Optogenetics with microbial rhodopsins
- Pharmacology of pump inhibitors
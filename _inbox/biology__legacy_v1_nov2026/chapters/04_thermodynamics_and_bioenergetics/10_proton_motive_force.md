## Proton Motive Force

The proton motive force (PMF, symbol $\Delta p$) is the electrochemical potential difference of protons across an energy-transducing membrane, expressed in volts. It has two components: an electrical potential difference ($\Delta\psi$) and a proton concentration difference ($\Delta\text{pH}$). Redox reactions, light-driven pumps, and ATP-driven pumps build it, and ATP synthesis, solute transport, flagellar rotation, protein translocation, and thermogenesis consume it. It is the intermediate "energy currency" of chemiosmotic coupling in mitochondria, chloroplasts, bacteria, and archaea. Its two components can be converted into each other, so the cell can use whichever form a given process requires.

**Key Points**

- $\Delta p = \Delta\psi + \dfrac{2.303RT}{F}\Delta\text{pH}$ when $\Delta\psi$ and $\Delta\text{pH}$ are defined with the positive (P) side as reference. The conversion factor is about 59.2 mV per pH unit at 25 °C and 61.5 mV per pH unit at 37 °C.
- The free energy released when 1 mol of protons flows down the gradient is $-F\Delta p$. At $\Delta p = 0.2\ \text{V}$ this is about $19.3\ \text{kJ/mol}$ of H⁺.
- The P side is the positively charged, more acidic side (intermembrane space, bacterial periplasm, thylakoid lumen). The N side is the negatively charged, more alkaline side (mitochondrial matrix, bacterial cytoplasm, chloroplast stroma).
- Mitochondria and most neutrophilic bacteria hold most of their PMF as $\Delta\psi$. Chloroplast thylakoids in light hold most of it as $\Delta\text{pH}$.
- Respiratory complexes I, III, and IV pump about 10 H⁺ per NADH oxidized. Complex II does not pump, so succinate gives about 6 H⁺ per electron pair.
- ATP synthase uses about $c/3$ protons per ATP, where $c$ is the number of c-subunits in its rotor ring (8 in mammalian mitochondria, 14 in spinach chloroplasts). The consensus figure for ATP export from mitochondria is about 3.7 H⁺ per ATP.
- Because $\Delta p$ is shared by all producers and consumers, it couples them. Respiratory control, proton leak, and uncouplers all act by changing $\Delta p$.
- Other ions, notably Na⁺, can serve the same coupling role as a sodium motive force in some bacteria and archaea.

### Conceptual Foundations

#### Chemiosmotic coupling

Peter Mitchell proposed in 1961 that oxidation and ATP synthesis are coupled not by a chemical intermediate but by a proton gradient across a closed, ion-impermeable membrane. The chemiosmotic hypothesis has four components:

1. A membrane that is intrinsically impermeable to H⁺, OH⁻, and most ions.
2. Vectorial proton pumps (or redox loops) that translocate protons across it, driven by electron transfer, light, or ATP hydrolysis.
3. A reversible proton-translocating ATP synthase.
4. Specific exchange and symport carriers that move metabolites without collapsing the gradient.

Mitchell received the 1978 Nobel Prize in Chemistry for this work.

**Key experimental evidence**

| Experiment | Finding |
| --- | --- |
| Jagendorf and Uribe, 1966 | Thylakoids equilibrated at pH 4 and then moved abruptly to pH 8 with ADP and phosphate made ATP in the dark. An artificial $\Delta\text{pH}$ was sufficient. |
| Racker and Stoeckenius, 1974 | Liposomes containing bacteriorhodopsin (a light-driven proton pump) and mitochondrial ATP synthase made ATP when illuminated. No other components were needed. |
| Uncoupler studies | Lipophilic weak acids that carry protons across membranes abolish ATP synthesis without inhibiting electron transfer. |
| Rotation of F₁, Noji et al., 1997 | Single-molecule imaging showed that the γ subunit rotates during ATP hydrolysis, supporting the rotary mechanism of the synthase. |
| Artificial potentials | An imposed $\Delta\psi$ (K⁺ diffusion potential via valinomycin) also drives ATP synthesis in vesicles. |

#### Sides of the membrane

| Term | Meaning | Examples |
| --- | --- | --- |
| P side (positive) | The side that receives pumped protons; lower pH; positive potential | Intermembrane space, bacterial periplasm, thylakoid lumen |
| N side (negative) | The side from which protons are taken up; higher pH; negative potential | Matrix, bacterial cytoplasm, chloroplast stroma |
| Vectorial (pumped) protons | Protons moved across the membrane by a pump, transport step, or conformational mechanism | Complex I and IV pumping |
| Scalar (chemical) protons | Protons consumed or released by a reaction on one side, without crossing the membrane | H⁺ taken up on the N side to form $\text{H}_2\text{O}$ at Complex IV |

### Thermodynamic Definition

The electrochemical potential of protons in a compartment is

$$\tilde{\mu}_{\text{H}^+} = \mu^{\circ}_{\text{H}^+} + RT\ln[\text{H}^+] + F\psi$$

where $\psi$ is the electrical potential of the compartment. Using $\ln[\text{H}^+] = -2.303\,\text{pH}$ and taking the difference between the P and N sides:

$$\Delta\tilde{\mu}_{\text{H}^+} = \tilde{\mu}^{P}_{\text{H}^+} - \tilde{\mu}^{N}_{\text{H}^+} = F\Delta\psi + 2.303RT\,\Delta\text{pH}$$

Dividing by $F$ gives the PMF in volts:

$$\Delta p = \frac{\Delta\tilde{\mu}_{\text{H}^+}}{F} = \Delta\psi + Z\,\Delta\text{pH}, \qquad Z = \frac{2.303RT}{F}$$

with $\Delta\psi = \psi_P - \psi_N$ and $\Delta\text{pH} = \text{pH}_N - \text{pH}_P$. The free energy released when one mole of protons moves from P to N is

$$\Delta G = -F\Delta p$$

**Sign conventions**

Mitchell's original formulation defines $\Delta\psi = \psi_{\text{in}} - \psi_{\text{out}}$ and $\Delta\text{pH} = \text{pH}_{\text{in}} - \text{pH}_{\text{out}}$ and writes $\Delta p = \Delta\psi - Z\Delta\text{pH}$. For a respiring mitochondrion this gives a negative number (about $-0.2\ \text{V}$) with the same magnitude as the P/N convention above. Always check which convention a source uses, and compare magnitudes.

| Temperature | $Z$ (mV per pH unit) |
| --- | --- |
| 25 °C | 59.2 |
| 30 °C | 60.1 |
| 37 °C | 61.5 |

#### Equilibrium accumulation driven by the PMF

At equilibrium, a solute moved by a symporter (n H⁺ per solute molecule, uncharged solute) accumulates until

$$\frac{[S]_N}{[S]_P} = 10^{\,n\Delta p/Z}$$

A cation of charge $z$ that moves only in response to $\Delta\psi$ distributes according to the Nernst relationship, $[X]_N/[X]_P = 10^{\,z\Delta\psi/Z}$. These are thermodynamic limits. Real accumulation is lower because of leaks, regulation, and finite transport rates.

### Components and Their Interconversion

$\Delta\psi$ and $\Delta\text{pH}$ are thermodynamically equivalent as energy stores but differ in how cells use them.

| Property | $\Delta\psi$ | $\Delta\text{pH}$ |
| --- | --- | --- |
| Nature | Charge separation across the membrane | Concentration difference of H⁺ |
| Number of H⁺ needed to build it | Very small (membrane capacitance is low) | Large (limited by buffering capacity of the compartment) |
| Drives | Movement of charged species: electrogenic carriers, Ca²⁺ uptake, protein import, ADP/ATP exchange | Movement of electroneutral H⁺-coupled exchange, such as phosphate/H⁺ symport |
| Dissipated by | Movement of any permeant ion (K⁺, Mg²⁺, Cl⁻, anions) | Proton–anion symport, H⁺/cation antiport, buffering |

The two components exchange through ion movements. In mitochondria, phosphate/H⁺ symport lowers $\Delta\text{pH}$ and leaves a larger fraction of $\Delta p$ as $\Delta\psi$. Valinomycin with K⁺ lowers $\Delta\psi$, and the cell compensates by building a larger $\Delta\text{pH}$. Nigericin (a K⁺/H⁺ exchanger) lowers $\Delta\text{pH}$, and $\Delta\psi$ rises. In thylakoids, rapid movement of Mg²⁺ and Cl⁻ dissipates $\Delta\psi$, so most of the light-driven PMF is stored as $\Delta\text{pH}$.

#### Typical values

All values are approximate and depend on metabolic state, organism, growth conditions, and measurement method.

| System | $\Delta\psi$ (mV) | $\Delta\text{pH}$ (N − P) | $\Delta p$ (mV) | Comments |
| --- | --- | --- | --- | --- |
| Isolated mitochondria, resting state | 150 to 180 | 0.5 to 1.0 | 180 to 220 | $\Delta\psi$ dominates |
| Mitochondria in intact cells | About 100 to 140 | About 0.3 to 0.8 | Lower than isolated values | [Inference: values are strongly method-dependent] |
| *E. coli*, neutral external pH | About 100 to 140 | 0 to 1 | About 150 to 200 | Cytoplasm held near pH 7.6 to 7.8; periplasm tracks external pH |
| *E. coli*, acidic external pH | Falls | Rises | Roughly maintained | $\Delta\text{pH}$ replaces $\Delta\psi$ as pH falls |
| Acidophile (external pH about 2) | Inside positive (reversed) | 3 to 5 | Often estimated at 200 to 250 | [Inference: wide variation] |
| Alkaliphile (external pH about 10.5) | About 180 | Reversed (inside more acidic than a simple gradient would predict) | Roughly 50 to 100 | Low total PMF; Na⁺ cycling contributes [Inference: strain- and method-dependent] |
| Thylakoid, in light | 10 to 40 (transient) | 1.5 to 3 (lumen about pH 5.8 to 6.5, stroma about 7.8 to 8) | About 120 to 200 | $\Delta\text{pH}$ dominates |

### Electrical Circuit View

The membrane behaves like a capacitor in parallel with a set of conductances, driven by current sources (the pumps):

- **Pumps** (respiratory complexes, photosystems, bacteriorhodopsin) act as current sources, driving H⁺ flux $J_{\text{pump}}$ toward the P side.
- **Consumers** (ATP synthase, carriers, flagellar stators) and **leaks** act as parallel conductances.
- **In steady state**, $J_{\text{pump}} = J_{\text{ATP synthase}} + J_{\text{carriers}} + J_{\text{leak}}$, and $\Delta p$ takes the value that balances these fluxes.
- **Capacitance** of a lipid membrane is about $1\ \mu\text{F/cm}^2$, so very few protons need to move to build or change $\Delta\psi$.

This explains why $\Delta p$ responds almost instantaneously to a change in demand, and why a modest rise in leak conductance lowers $\Delta p$ and stimulates respiration.

**Example: Charges needed to build $\Delta\psi$**

For an idealized smooth sphere of radius $0.5\ \mu\text{m}$ with $C = 1\ \mu\text{F/cm}^2$:

- Area $= 4\pi(0.5\times10^{-4}\ \text{cm})^2 \approx 3.1\times10^{-8}\ \text{cm}^2$
- $C \approx 3.1\times10^{-14}\ \text{F}$
- $Q = C\Delta\psi = (3.1\times10^{-14})(0.15) \approx 4.7\times10^{-15}\ \text{C}$, which is about $2.9\times10^{4}$ elementary charges.

Cristae greatly increase the real membrane area, so the true number is larger, but it remains tiny compared with the millions of protons in the matrix volume. Building a $\Delta\text{pH}$ requires many more protons because of the buffering capacity of the matrix.

### Generation

#### Respiratory chain

The mitochondrial and bacterial respiratory chains move electrons from NADH or succinate to $\text{O}_2$ through membrane-bound complexes. Each large exergonic step is coupled to proton translocation.

| Complex | Reaction | H⁺ moved to P side per 2 e⁻ | Mechanism notes |
| --- | --- | --- | --- |
| I (NADH:ubiquinone oxidoreductase) | NADH + Q + H⁺ → NAD⁺ + QH₂ | 4 | Proton pump; coupling through conformational changes along the membrane arm |
| II (succinate dehydrogenase) | Succinate + Q → fumarate + QH₂ | 0 | Small free-energy drop; no pumping |
| III (cytochrome $bc_1$) | QH₂ + 2 cyt $c_{\text{ox}}$ → Q + 2 cyt $c_{\text{red}}$ + 2 H⁺ | 4 released, 2 taken up from N | Q cycle: electron bifurcation at $Q_o$, electron recycling to $Q_i$ |
| IV (cytochrome $c$ oxidase) | 2 cyt $c_{\text{red}}$ + ½O₂ + 2 H⁺(N) → 2 cyt $c_{\text{ox}}$ + H₂O | 2 pumped (plus 2 scalar H⁺ consumed from N) | Heme–copper oxidase; proton pumping |

Totals commonly used in textbooks: about **10 H⁺ per NADH** (I + III + IV) and **6 H⁺ per succinate or other Q-linked donor** (III + IV). These are accepted consensus values, and true stoichiometries can vary with counting convention and conditions.

#### Redox loops and Q cycle

- A **redox loop** (Mitchell's original model) places a hydrogen carrier and an electron carrier on opposite sides of the membrane so that H⁺ is released on the P side and taken up on the N side as electrons cross.
- The **Q cycle** at Complex III is a modified version. Quinol oxidation at the $Q_o$ site on the P side releases 2 H⁺ there. The first electron goes to the high-potential Rieske iron–sulfur cluster, then to cytochrome $c_1$ and onward. The second electron goes through hemes $b_L$ and $b_H$ across the membrane to reduce quinone at the $Q_i$ site on the N side, which takes up H⁺ from the N side.

#### Photosynthesis

- **Linear electron flow** from water to NADP⁺ releases protons into the lumen at two points: water oxidation at photosystem II (about 1 H⁺ per electron) and plastoquinol oxidation at the cytochrome $b_6f$ complex (about 2 H⁺ per electron, through a Q cycle). The commonly cited total is about 3 H⁺ per electron.
- With an ATP synthase c-ring of 14 subunits, $14/3 \approx 4.67$ H⁺ per ATP gives roughly 1.3 ATP per NADPH from linear flow. The Calvin–Benson cycle needs about 1.5, so cyclic electron flow and other pathways supply the difference.
- The light-induced $\Delta\text{pH}$ also regulates photoprotection: protonation of PsbS and activation of violaxanthin de-epoxidase trigger energy-dependent non-photochemical quenching. Acidification of the lumen also slows plastoquinol oxidation at $b_6f$ ("photosynthetic control").

#### Other primary pumps

| Pump | Energy source | Ion moved | Notes |
| --- | --- | --- | --- |
| Bacteriorhodopsin | Light (retinal isomerization) | H⁺ | About 1 H⁺ per photon, quantum yield about 0.6 (approximate) |
| Na⁺-translocating NADH:quinone oxidoreductase (Na⁺-NQR) | NADH oxidation | Na⁺ | Found in *Vibrio* and other bacteria |
| Rnf complex | Ferredoxin oxidation | H⁺ or Na⁺ | Anaerobic energy conservation |
| Reversed F₁F₀ ATP synthase | ATP hydrolysis | H⁺ | Maintains $\Delta\psi$ when respiration is impaired |
| H⁺-pyrophosphatase | PPi hydrolysis | H⁺ | Plants, some bacteria and protists |
| V-type H⁺-ATPase | ATP hydrolysis | H⁺ | Acidifies vacuoles, lysosomes, and endosomes |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" width="100%" role="img" aria-labelledby="pmfTitle">
<title id="pmfTitle">Generation and Use of the Proton Motive Force (svg_diagram)</title>
<rect x="0" y="0" width="900" height="480" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Generation and Use of the Proton Motive Force (svg_diagram)</text>
<text x="450" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">P side (positive, acidic): intermembrane space, periplasm, or thylakoid lumen</text>
<text x="450" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#444444">High [H⁺], positive potential</text>
<rect x="50" y="190" width="800" height="50" fill="#f3e6c8" stroke="#b58900" stroke-width="1.5" />
<text x="58" y="219" font-family="Arial, sans-serif" font-size="11" fill="#444444">Inner membrane</text>
<rect x="165" y="160" width="100" height="110" rx="10" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="1.5" />
<text x="202" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Complex I</text>
<rect x="325" y="160" width="100" height="110" rx="10" fill="#fff2c2" stroke="#b58900" stroke-width="1.5" />
<text x="360" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Complex III</text>
<rect x="485" y="160" width="100" height="110" rx="10" fill="#d9f2d9" stroke="#2e7d32" stroke-width="1.5" />
<text x="520" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">Complex IV</text>
<rect x="690" y="185" width="70" height="60" rx="6" fill="#f6d6e0" stroke="#a8325e" stroke-width="1.5" />
<text x="716" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">F₀</text>
<ellipse cx="725" cy="280" rx="42" ry="32" fill="#f6d6e0" stroke="#a8325e" stroke-width="1.5" />
<text x="725" y="284" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#111111">F₁</text>
<line x1="250" y1="255" x2="250" y2="128" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrH)" />
<text x="250" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#c0392b">4 H⁺</text>
<line x1="410" y1="255" x2="410" y2="128" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrH)" />
<text x="410" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#c0392b">4 H⁺</text>
<line x1="570" y1="255" x2="570" y2="128" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrH)" />
<text x="570" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#c0392b">2 H⁺</text>
<line x1="745" y1="128" x2="745" y2="250" stroke="#c0392b" stroke-width="2.5" marker-end="url(#arrH)" />
<text x="745" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#c0392b">≈2.7 H⁺ per ATP (c₈)</text>
<text x="295" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c0392b">+ + +</text>
<text x="455" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c0392b">+ + +</text>
<text x="637" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#c0392b">+ + +</text>
<text x="295" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f5fa8">− − −</text>
<text x="455" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f5fa8">− − −</text>
<text x="637" y="262" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1f5fa8">− − −</text>
<text x="215" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">NADH → NAD⁺ + H⁺</text>
<text x="375" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Q/QH₂ → cyt c</text>
<text x="535" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">½O₂ + 2H⁺ → H₂O</text>
<text x="725" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ADP + Pi → ATP</text>
<text x="450" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">N side (negative, alkaline): mitochondrial matrix, bacterial cytoplasm, or chloroplast stroma</text>
<text x="450" y="380" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#444444">Low [H⁺], negative potential</text>
<text x="450" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Δp = Δψ + (2.303RT/F)·ΔpH ; ΔG = −FΔp per mole of H⁺ flowing P → N</text>
<text x="450" y="455" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Respiratory pumps export H⁺ to the P side; ATP synthase lets H⁺ return to the N side and drives ADP + Pi → ATP.</text>
</svg>

### Consumption

#### ATP synthase

ATP synthase (F₁F₀ or F-type ATP synthase) is a rotary machine with two coupled motors.

- **F₀** is the membrane-embedded proton channel. It contains the **c-ring** (the rotor) and the **a subunit**, which provides two offset half-channels.
- **F₁** is the catalytic head, an $\alpha_3\beta_3$ hexagon around a central $\gamma$ stalk, held against rotation by the peripheral stalk (b subunits and $\delta$/OSCP).
- **Proton path**: protons enter through the P-side half-channel and protonate a conserved acidic residue (Asp or Glu) on a c-subunit. The protonated c-subunit moves out of the interface with subunit a into the lipid, and the ring turns. A conserved arginine in subunit a helps release the proton from the c-subunit into the N-side half-channel. Each full turn of the ring moves $c$ protons.
- **Catalysis**: the rotating $\gamma$ subunit drives the three catalytic sites through the binding-change cycle (open, loose, tight), and each 360° rotation of $\gamma$ releases 3 ATP.
- **Stoichiometry**: the number of H⁺ per ATP at the synthase is $c/3$.

| Source | c-ring size ($c$) | H⁺ per ATP ($c/3$) |
| --- | --- | --- |
| Bovine mitochondria | 8 | 2.67 |
| *E. coli*, yeast mitochondria | 10 | 3.33 |
| *Ilyobacter tartaricus* (Na⁺-coupled) | 11 | 3.67 |
| Spinach chloroplast | 14 | 4.67 |
| *Spirulina* (cyanobacterium) | 15 | 5.00 |

A larger ring means more protons per ATP, so the enzyme works at lower $\Delta p$ but gives a lower ATP yield per proton. Species with small PMFs (alkaliphiles, light-limited chloroplasts) tend to have larger rings [Inference: adaptive interpretation of the observed correlation].

#### Thermodynamic coupling to ATP synthesis

The phosphorylation potential is

$$\Delta G_p = \Delta G^{\circ\prime} + RT\ln\frac{[\text{ATP}]}{[\text{ADP}][\text{P}_i]}, \qquad \Delta G^{\circ\prime}_{\text{synthesis}} \approx +30.5\ \text{kJ/mol}$$

(a textbook standard value; it depends on pH, $\text{Mg}^{2+}$, and ionic strength). In a cell $\Delta G_p$ is typically about 50 to 65 kJ/mol. At thermodynamic equilibrium (static head), the synthase satisfies

$$n F\Delta p = \Delta G_p, \qquad n_{\min} = \frac{\Delta G_p}{F\Delta p}$$

The consensus figure for the mitochondrial system is $n \approx 8/3 + 1 \approx 3.7$ H⁺ per ATP exported to the cytosol, where the extra "+1" accounts for phosphate and ADP/ATP transport (accounting conventions vary).

- **Reversal**: when $\Delta p$ falls below $\Delta G_p/(nF)$, the synthase runs in reverse and hydrolyzes ATP to pump protons. At $\Delta G_p = 60\ \text{kJ/mol}$ and $n = 3.67$, the threshold is about 0.17 V (illustrative). In ischemia, and in cells lacking mitochondrial DNA, reversal of the synthase and the ADP/ATP carrier maintains $\Delta\psi$.
- **Regulation of reversal**: the inhibitor protein IF₁ limits wasteful ATP hydrolysis by the mitochondrial enzyme.

#### Other consumers

| Consumer | How it uses the PMF |
| --- | --- |
| H⁺-coupled symporters and antiporters (e.g., LacY lactose permease; multidrug H⁺ antiporters) | Substrate accumulates to about $10^{n\Delta p/Z}$ at equilibrium |
| ADP/ATP carrier (mitochondria) | Electrogenic exchange of $\text{ADP}^{3-}$ in for $\text{ATP}^{4-}$ out; uses $\Delta\psi$ |
| Phosphate carrier | Electroneutral $\text{P}_i$/H⁺ symport (or $\text{P}_i$/OH⁻ antiport); uses $\Delta\text{pH}$ |
| Glutamate/aspartate carrier | Electrogenic; uses both $\Delta\psi$ and $\Delta\text{pH}$ |
| Mitochondrial Ca²⁺ uniporter | Ca²⁺ enters down $\Delta\psi$; the extent of accumulation is limited by kinetics and regulation, not equilibrium |
| TIM23 presequence import (mitochondria) | $\Delta\psi$ drives import of positively charged presequences across the inner membrane |
| Nicotinamide nucleotide transhydrogenase (NNT) | About 1 H⁺ per hydride transferred; the forward reaction produces NADPH from NADH using $\Delta p$ |
| Twin-arginine translocation (Tat) | Folded-protein export driven by $\Delta p$; the relative role of $\Delta\psi$ versus $\Delta\text{pH}$ differs among systems |
| Bacterial flagellar motor | H⁺ (MotA/MotB stators) or Na⁺ (PomA/PomB) flow through stator units generates torque; classical estimates for *E. coli* are on the order of 10³ ions per revolution [Inference: approximate] |
| UCP1 (brown adipose tissue) | Provides a regulated H⁺ leak that converts PMF energy to heat; activated by free fatty acids, inhibited by purine nucleotides |

```mermaid
flowchart TD
    subgraph GEN["Generation of the proton motive force"]
        R["Respiratory chain: NADH or succinate to O2"]
        P["Photosynthetic chain: water to NADP+"]
        L["Light-driven pumps: bacteriorhodopsin"]
        H["Reversed ATP synthase or H+-pyrophosphatase"]
    end
    GEN --> PMF["Proton motive force: Δp = Δψ + Z·ΔpH"]
    PMF --> ATP["ATP synthase: ADP + Pi to ATP"]
    PMF --> TR["Secondary transport: symporters, antiporters, ADP/ATP carrier, Ca2+ uniporter"]
    PMF --> MOT["Flagellar rotation: H+ or Na+ stators"]
    PMF --> IMP["Protein translocation: TIM23, Tat"]
    PMF --> NNT["Transhydrogenase: NADPH formation"]
    PMF --> LEAK["Dissipation: proton leak, UCP1 thermogenesis, uncouplers"]
    ATP -.->|"reverses when Δp falls below threshold"| PMF
```

### Sodium Motive Force and Related Gradients

Some prokaryotes use Na⁺ instead of, or in addition to, H⁺ as the coupling ion. The sodium motive force is

$$\Delta\mu_{\text{Na}^+}/F = \Delta\psi + Z\log_{10}\frac{[\text{Na}^+]_P}{[\text{Na}^+]_N}$$

with the same sign convention as above. Examples:

- **Na⁺-NQR** in *Vibrio* pumps Na⁺ during respiration. The resulting gradient drives the polar flagellar motor and some solute uptake.
- **Na⁺-ATP synthases** (for example in *Ilyobacter tartaricus* and *Propionigenium modestum*) use Na⁺ in the c-ring binding site instead of H⁺.
- **Na⁺/H⁺ antiporters** convert between H⁺- and Na⁺-based gradients and are central to pH homeostasis, especially in alkaliphiles.
- **Methanogenic archaea** use Na⁺ translocation by the tetrahydromethanopterin methyltransferase (Mtr) as a primary energy-conserving step.

### Regulation and Dissipation

#### Respiratory control

Isolated mitochondria with excess substrate respire slowly until ADP is added (state 4 → state 3). The mechanism is feedback through $\Delta p$:

- When ATP demand is low, ADP is scarce and ATP synthase flux falls. $\Delta p$ rises, and the large back-pressure slows proton pumping and therefore electron flow.
- When ADP rises, ATP synthase draws protons, $\Delta p$ falls slightly, and respiration accelerates. The ratio of state 3 to state 4 rates (the respiratory control ratio) is a standard index of mitochondrial coupling quality, commonly several-fold in well-coupled preparations.

#### Proton leak and uncoupling

- **Basal leak** through the lipid bilayer and through proteins (for example, the ADP/ATP carrier) dissipates some $\Delta p$ without making ATP. Its dependence on $\Delta\psi$ is steeply non-linear, rising sharply at high $\Delta\psi$.
- In resting rats, leak has been estimated to account for roughly 20% to 25% of oxygen consumption (estimates vary with tissue and species).
- **Inducible leak** through UCP1 in brown adipose tissue produces heat for non-shivering thermogenesis. Other UCP isoforms and the ADP/ATP carrier also contribute to regulated leak.
- **Mild uncoupling** lowers $\Delta p$ slightly and can reduce reactive oxygen species production. At high $\Delta p$ with a reduced Q pool, reverse electron transport at Complex I can generate large amounts of superoxide.

#### Chemical agents

| Agent | Class | Effect on $\Delta\psi$ | Effect on $\Delta\text{pH}$ | Respiration | ATP synthesis |
| --- | --- | --- | --- | --- | --- |
| FCCP, CCCP, 2,4-dinitrophenol | Protonophore (lipophilic weak acid) | Falls | Falls | Stimulated | Inhibited |
| Valinomycin (with K⁺) | K⁺ uniport ionophore | Falls | Rises (compensatory) | Stimulated | Reduced |
| Nigericin | K⁺/H⁺ exchanger | Rises | Falls | Stimulated | Reduced, depends on $\Delta\psi$ available |
| Oligomycin | F₀ inhibitor | Rises | Rises | Inhibited (state 4-like) | Blocked |
| Rotenone (Complex I), antimycin A (Complex III), cyanide (Complex IV) | Electron transfer inhibitors | Falls | Falls | Inhibited | Inhibited; synthase may reverse |
| Bedaquiline | Inhibitor of mycobacterial ATP synthase c-ring | Variable | Variable | Variable | Blocked |

2,4-Dinitrophenol was used historically as a weight-loss drug, and its fatal hyperthermia illustrates the physiological role of coupling.

### Measurement

| Quantity | Method | Principle | Cautions |
| --- | --- | --- | --- |
| $\Delta\psi$ | Lipophilic cations: tetraphenylphosphonium (TPP⁺) with an ion-selective electrode; TMRM or TMRE; rhodamine 123; safranin O | Nernstian accumulation on the negative side | Probe binding, plasma-membrane potential, and probe toxicity require calibration |
| $\Delta\psi$ (photosynthetic membranes) | Electrochromic shift of carotenoids or chlorophylls (about 515 nm) | Pigment spectra respond to the local electric field | Needs calibration |
| $\Delta\text{pH}$ | Distribution of weak acids or bases (DMO, methylamine, acetate); $^{31}\text{P}$ NMR of inorganic phosphate; 9-aminoacridine fluorescence quenching (thylakoids) | Uncharged form equilibrates across the membrane; ionized form is trapped according to pH | Binding and metabolism of probes |
| $\Delta\text{pH}$ (live cells) | Ratiometric fluorescent dyes (BCECF, SNARF) or protein sensors (pHluorin, mitochondria-targeted variants) | pH-dependent fluorescence | Compartment targeting and calibration |
| $\Delta p$ (indirect) | Rates of ATP synthesis, oxygen consumption, and carrier-coupled transport | Functional readout | Not a direct measurement |

**Nernstian probe distribution**

$$|\Delta\psi| = Z\log_{10}\frac{[\text{probe}]_N}{[\text{probe}]_P}$$

For a monovalent cation probe, a 100-fold accumulation at 37 °C corresponds to $2\times61.5 = 123\ \text{mV}$.

### Physiological and Clinical Relevance

| Context | Role of the PMF |
| --- | --- |
| Mitochondrial disease | Defects in respiratory complexes or ATP synthase lower $\Delta p$, reduce ATP output, and raise lactate through increased NADH. |
| Mitophagy | Loss of $\Delta\psi$ stabilizes the kinase PINK1 on the outer mitochondrial membrane, recruiting Parkin and marking the damaged organelle for removal. |
| Cell death | Opening of the mitochondrial permeability transition pore collapses $\Delta\psi$ and ends ATP production by the organelle. |
| Reactive oxygen species | High $\Delta p$ with a reduced quinone pool favors superoxide production, so mild uncoupling can be protective in some settings [Inference: context-dependent]. |
| Thermogenesis | UCP1-mediated leak in brown fat converts the PMF to heat. |
| Antibiotics | Aminoglycoside uptake requires $\Delta\psi$, which helps explain the intrinsic resistance of anaerobes and low-PMF persister cells. Bedaquiline inhibits the mycobacterial ATP synthase. Ionophore antibiotics collapse ion gradients directly. |
| Photoprotection | Thylakoid $\Delta\text{pH}$ triggers non-photochemical quenching and photosynthetic control. |

### Computational Example

```python
import math

F = 96485.0            # C/mol
R = 8.314              # J/(mol K)
QE = 1.602177e-19      # elementary charge, C

def z_mV(t_c):
    """2.303RT/F in mV."""
    return 1000 * math.log(10) * R * (t_c + 273.15) / F

def pmf_mV(dpsi_mV, d_ph, t_c=37.0):
    """dp = dpsi + Z*dpH (P side positive; dpH = pH_N - pH_P)."""
    return dpsi_mV + z_mV(t_c) * d_ph

def f_dp_kj(dp_mV):
    """Free energy released per mol H+ flowing down the gradient (kJ/mol)."""
    return F * (dp_mV / 1000.0) / 1000.0

# 1. PMF, energy per proton, and minimum H+/ATP (dG_p = 58 kJ/mol assumed)
cases = [("Mitochondrion (37 C)", 160, 0.6, 37.0),
         ("Chloroplast thylakoid, light (25 C)", 20, 2.0, 25.0)]
for name, dpsi, dph, t in cases:
    dp = pmf_mV(dpsi, dph, t)
    e = f_dp_kj(dp)
    print(f"{name:<38} dp = {dp:6.1f} mV   F*dp = {e:5.1f} kJ/mol   min H+/ATP = {58 / e:4.2f}")

# 2. Nernstian probe distribution (TPP+)
for ratio in (100, 1000):
    print(f"TPP+ accumulation {ratio:>4}-fold -> |dpsi| = {z_mV(37.0) * math.log10(ratio):.1f} mV")

# 3. Electrophoretic accumulation at 160 mV, 37 C
fold1 = 10 ** (160 / z_mV(37.0))
print(f"Monovalent cation at 160 mV: {fold1:.0f}-fold; divalent: {fold1 ** 2:.1e}-fold")

# 4. Charge needed to polarize an idealized smooth sphere (1 uF/cm^2)
r_cm = 0.5e-4
area = 4 * math.pi * r_cm ** 2
n_charges = (1e-6 * area) * 0.15 / QE
print(f"Elementary charges to polarize a 0.5 um sphere to 150 mV: {n_charges:.1e}")

# 5. H+ per ATP at the synthase from c-ring size
print("c-ring size -> H+ per ATP at the synthase:", {c: round(c / 3, 2) for c in (8, 10, 11, 14, 15)})

# 6. Static head and cellular phosphorylation potential (37 C)
RT = R * 310.15 / 1000           # kJ/mol
DG0 = 30.5                        # kJ/mol, textbook dG0' of ATP synthesis
n_total = 8 / 3 + 1               # H+ per exported ATP (c8 + ~1 for transport)
dg_max = n_total * f_dp_kj(200)
ratio_max = math.exp((dg_max - DG0) / RT)
dg_cell = DG0 + RT * math.log(1e5)
print(f"Static-head [ATP]/([ADP][Pi]) = {ratio_max:.1e} M^-1 (dG_p limit {dg_max:.1f} kJ/mol)")
print(f"Cellular ratio 1e5 M^-1 -> dG_p = {dg_cell:.1f} kJ/mol ({dg_cell / dg_max:.0%} of limit)")

# 7. Energy conservation, NADH -> O2 (10 H+ per 2 e-)
dg_nadh = 219.2
stored = 10 * f_dp_kj(200)
atp = 10 / n_total
print(f"10 H+ against 200 mV store {stored:.1f} of {dg_nadh} kJ/mol ({stored / dg_nadh:.0%}); "
      f"via ATP ({atp:.2f} ATP x {dg_cell:.1f} kJ): {atp * dg_cell / dg_nadh:.0%}")
```

**Output**



```
Mitochondrion (37 C)                   dp =  196.9 mV   F*dp =  19.0 kJ/mol   min H+/ATP = 3.05
Chloroplast thylakoid, light (25 C)    dp =  138.3 mV   F*dp =  13.3 kJ/mol   min H+/ATP = 4.35
TPP+ accumulation  100-fold -> |dpsi| = 123.1 mV
TPP+ accumulation 1000-fold -> |dpsi| = 184.6 mV
Monovalent cation at 160 mV: 398-fold; divalent: 1.6e+05-fold
Elementary charges to polarize a 0.5 um sphere to 150 mV: 2.9e+04
c-ring size -> H+ per ATP at the synthase: {8: 2.67, 10: 3.33, 11: 3.67, 14: 4.67, 15: 5.0}
Static-head [ATP]/([ADP][Pi]) = 6.0e+06 M^-1 (dG_p limit 70.8 kJ/mol)
Cellular ratio 1e5 M^-1 -> dG_p = 60.2 kJ/mol (85% of limit)
10 H+ against 200 mV store 193.0 of 219.2 kJ/mol (88%); via ATP (2.73 ATP x 60.2 kJ): 75%
```

These calculations use illustrative values for $\Delta\psi$, $\Delta\text{pH}$, $\Delta G^{\circ\prime}$, and stoichiometry. Real values vary with tissue, species, metabolic state, pH, $\text{Mg}^{2+}$, and measurement method.

### Worked Practice Problems

**Example 1: PMF from components**

A bacterial membrane at 25 °C has $\Delta\psi = 150\ \text{mV}$ and the cytoplasm is 0.8 pH units more alkaline than the periplasm. Calculate $\Delta p$ and the free energy per mole of H⁺.

$\Delta p = 150 + (59.16)(0.8) = 150 + 47.3 \approx 197\ \text{mV}$, and $F\Delta p = 96.485 \times 0.197 \approx 19.0\ \text{kJ/mol}$.

**Example 2: Thylakoid PMF**

Illuminated thylakoids have $\Delta\psi = 15\ \text{mV}$, lumen pH 6.0, stroma pH 7.8 (25 °C). With a 14-subunit c-ring, how much ATP-synthesis free energy can the PMF support?

$\Delta\text{pH} = 1.8$, so $\Delta p = 15 + (59.16)(1.8) \approx 121.5\ \text{mV}$ and $F\Delta p \approx 11.7\ \text{kJ/mol}$. With $14/3 = 4.67$ H⁺ per ATP, the maximum $\Delta G_p$ is about $4.67 \times 11.7 \approx 54.7\ \text{kJ/mol}$.

**Example 3: Lactose accumulation**

A lactose permease couples 1 H⁺ to each lactose. At $\Delta p = 180\ \text{mV}$ and 37 °C, what is the maximum accumulation ratio?

$[\text{lac}]_N/[\text{lac}]_P = 10^{180/61.5} = 10^{2.93} \approx 840$-fold, as a thermodynamic upper limit.

**Example 4: TPP⁺ measurement**

A TPP⁺ electrode shows that mitochondria accumulate the probe 250-fold at 37 °C. Estimate $\Delta\psi$.

$\Delta\psi = 61.5\log_{10}(250) = 61.5 \times 2.398 \approx 148\ \text{mV}$ (probe binding is ignored).

**Example 5: Static-head limit**

At $\Delta p = 0.18\ \text{V}$ with $n = 3.67$ and $\Delta G^{\circ\prime} = 30.5\ \text{kJ/mol}$ (37 °C), what is the maximum $[\text{ATP}]/([\text{ADP}][\text{P}_i])$?

$nF\Delta p = 3.67 \times 96.485 \times 0.18 \approx 63.7\ \text{kJ/mol}$. Then $\ln(\text{ratio}) = (63.7 - 30.5)/2.579 \approx 12.87$, so the ratio is about $3.9\times10^{5}\ \text{M}^{-1}$.

**Example 6: Predict the effect of nigericin**

Isolated mitochondria in a K⁺-containing medium are treated with nigericin. Predict the changes in $\Delta\text{pH}$, $\Delta\psi$, and respiration rate.

Nigericin exchanges K⁺ for H⁺ electroneutrally, so it collapses $\Delta\text{pH}$. The system compensates by raising $\Delta\psi$. Because the combined $\Delta p$ is reduced, respiration is stimulated.

### Common Pitfalls

- Mixing sign conventions. Always define $\Delta\psi$ and $\Delta\text{pH}$ with respect to the same side, and compare magnitudes.
- Treating the PMF as a pH gradient only. In mitochondria and many bacteria, $\Delta\psi$ is the larger component.
- Forgetting that 1 pH unit equals about 59 to 62 mV, depending on temperature.
- Reporting "ATP per NADH" as fixed constants. They derive from H⁺ stoichiometries (10 H⁺ per NADH, 3.7 H⁺ per exported ATP) and are approximations that vary with c-ring size and conditions.
- Confusing scalar and vectorial protons. Protons consumed in $\text{O}_2$ reduction do not cross the membrane, but they still contribute to the charge separation.
- Treating thermodynamic accumulation limits as actual values. Leaks, kinetics, and regulation keep real gradients below the equilibrium limit.
- Assuming probe-based $\Delta\psi$ values are absolute. Probe binding, plasma-membrane potential, and dye self-quenching all require correction.
- Assuming that all consumers need the same component. Electrogenic carriers need $\Delta\psi$, while electroneutral H⁺ exchange depends on $\Delta\text{pH}$.
- Assuming the ATP synthase always makes ATP. It reverses when $\Delta p$ drops below its reversal threshold.
- Equating "uncoupled" with "inhibited." Uncouplers stimulate respiration while eliminating ATP synthesis.

**Conclusion**

The proton motive force is the shared thermodynamic intermediate of oxidative phosphorylation, photophosphorylation, and bacterial bioenergetics. It stores free energy as a combined electrical and chemical gradient, $\Delta p = \Delta\psi + Z\Delta\text{pH}$, with each proton returning down the gradient releasing about 17 to 20 kJ/mol. Because pumps and consumers are coupled only through $\Delta p$, it gives the system feedback control: ADP availability governs respiration, leak sets baseline heat production, and the ratio of $\Delta\psi$ to $\Delta\text{pH}$ is tuned to the transport demands of each organism. Quantitatively, H⁺ stoichiometries and the Nernst and Gibbs relationships together predict ATP yields, solute accumulation limits, and the conditions under which the ATP synthase reverses.

**Related Topics**

- Chemiosmotic theory and the history of oxidative phosphorylation
- ATP synthase structure, binding-change mechanism, and c-ring stoichiometry
- Mitochondrial electron transport chain complexes and the Q cycle
- Respiratory control, P/O ratios, and mitochondrial coupling assays
- Uncoupling proteins, brown fat thermogenesis, and proton leak
- Photosynthetic electron transport, the Z-scheme, and non-photochemical quenching
- Sodium motive force and ion-coupled transporters in bacteria and archaea
- Redox potential, Gibbs free energy, and the Nernst equation
- Mitochondrial membrane potential, mitophagy, and permeability transition
- Bacterial flagellar motors and stator ion flow
- Membrane transporters: symporters, antiporters, and secondary active transport
- Antibiotics and drugs that target bioenergetic gradients
## ATP Synthase and Oxidative Phosphorylation


### Overview

**Oxidative phosphorylation (OXPHOS)** is the process by which cells make most of their ATP. Electrons from reduced cofactors (NADH, FADH₂-linked substrates) pass through the respiratory electron transport chain to oxygen. The released energy is used to pump protons across a membrane, building a **proton motive force** (pmf, $\Delta p$). **ATP synthase** (F₁Fₒ-ATP synthase, also called Complex V or F-type ATPase) is a rotary molecular machine that lets protons flow back down this gradient and uses the energy to phosphorylate ADP.

- **Location (eukaryotes):** inner mitochondrial membrane (IMM), concentrated at the curved edges (ridges) of the cristae. In chloroplasts it sits in thylakoid membranes.
- **Location (bacteria and archaea):** plasma membrane. Archaea use a related enzyme, the A-type ATP synthase.
- **Oxygen requirement:** oxygen is the terminal electron acceptor. When electron flow stops, the gradient dissipates and ATP synthesis ceases.
- **Quantitative importance:** OXPHOS supplies the large majority of the ATP from complete glucose oxidation (about 26–28 of roughly 30–32 ATP per glucose in the usual estimates).
- **Reversibility:** ATP synthase is a reversible machine. When the pmf collapses it can hydrolyze ATP and pump protons backward.

**Net reaction of ATP synthase** ($n$ = protons moved per ATP, $P$ = intermembrane space side, $N$ = matrix side):

$$ADP + P_i + n\,H^+_P \rightarrow ATP + H_2O + n\,H^+_N$$

**Overall OXPHOS reaction for NADH** (using the consensus P/O ratio of about 2.5):

$$NADH + H^+ + \tfrac{1}{2}O_2 + 2.5\,ADP + 2.5\,P_i \rightarrow NAD^+ + 2.5\,ATP + 3.5\,H_2O$$

Values in this reference are approximate textbook figures. Actual numbers vary with species, tissue, temperature, pH, and experimental conditions.

### Prerequisite Concepts (Refreshers)

- **Electron transport chain (ETC):** a series of membrane complexes (I, II, III, IV) and mobile carriers (ubiquinone, cytochrome *c*) that pass electrons from NADH and succinate to $O_2$. Complexes I, III, and IV pump protons from the matrix to the intermembrane space.
- **Proton motive force:** the combined electrical and chemical potential of protons across a membrane, $\Delta p = \Delta\psi - \frac{2.303RT}{F}\Delta pH$. In respiring mitochondria it is typically about 180–220 mV, dominated by the membrane potential $\Delta\psi$ (matrix negative).
- **P side and N side:** the intermembrane space is the positive (P) side with higher proton concentration. The matrix is the negative (N) side.
- **Free energy of ATP synthesis:** the standard value is $\Delta G^{\circ\prime} \approx +30.5\ kJ/mol$. Under cellular conditions the actual value (the *phosphorylation potential*, $\Delta G_p$) is about +50 to +65 kJ/mol, because ATP is held far above its equilibrium ratio to ADP and $P_i$.
- **Substrate-level phosphorylation:** direct transfer of a phosphoryl group from a high-energy substrate to ADP by a kinase. It needs no gradient. OXPHOS is different: ATP formation is coupled to a transmembrane gradient.
- **Chemiosmotic coupling:** Peter Mitchell's 1961 proposal (Nobel Prize in Chemistry, 1978) that electron transport and ATP synthesis are linked by a proton gradient across an ion-impermeable membrane, not by a chemical high-energy intermediate.
- **Rotary catalysis:** an enzyme mechanism in which proton flow turns a rotor, and the rotor drives conformational changes in catalytic sites.
- **Mitochondrial carriers:** inner-membrane transporters (SLC25 family) that move metabolites between matrix and cytosol, including the adenine nucleotide translocase (ANT) and the phosphate carrier.

### The Proton Circuit

The ETC and ATP synthase form a closed **proton circuit**, comparable to an electrical circuit.

| Circuit element | Biological counterpart |
| --- | --- |
| Battery charger | ETC complexes I, III, IV pumping $H^+$ out of the matrix |
| Stored potential (voltage) | $\Delta p$ across the IMM |
| Useful load | ATP synthase (and ion/metabolite transport driven by the gradient) |
| Leak resistor | Proton leak, uncoupling proteins, protonophores |
| Switch/regulator | ADP availability, which sets how fast the load draws current |

```mermaid
flowchart LR
    Sub["NADH and FADH2 from catabolism"] --> ETC["Electron transport chain: complexes I, III, IV"]
    O2["O2"] --> ETC
    ETC -->|"H+ pumped to intermembrane space"| PMF["Proton motive force"]
    PMF -->|"H+ flows back into matrix"| ATPS["ATP synthase"]
    ADPm["ADP and Pi in matrix"] --> ATPS
    ATPS --> ATPm["ATP in matrix"]
    ATPm --> ANT["Adenine nucleotide translocase: ATP out, ADP in"]
    ANT --> ATPc["ATP in cytosol"]
    ATPc -->|"ATP use by cell"| ADPc["ADP in cytosol"]
    ADPc --> ANT
    PiC["Phosphate carrier: Pi and H+ in"] --> ADPm
    PMF -.->|"leak, uncouplers"| Heat["Heat"]
```

### Architecture Diagram (Raw SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 540" width="800" height="540" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="540" fill="#ffffff" />
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a202c">ATP Synthase Architecture (svg_diagram)</text>
<rect x="20" y="40" width="760" height="110" fill="#fff7ec" />
<rect x="20" y="150" width="760" height="80" fill="#f3f4f6" />
<rect x="20" y="230" width="760" height="290" fill="#eef5fc" />
<line x1="20" y1="150" x2="780" y2="150" stroke="#a0aec0" stroke-dasharray="4 3" />
<line x1="20" y1="230" x2="780" y2="230" stroke="#a0aec0" stroke-dasharray="4 3" />
<text x="30" y="58" font-size="12" fill="#1a202c">Intermembrane space: high H⁺ (P side, positive)</text>
<text x="30" y="175" font-size="12" font-weight="bold" fill="#1a202c">Fₒ sector</text>
<text x="30" y="192" font-size="11" fill="#4a5568">Inner mitochondrial membrane</text>
<text x="30" y="300" font-size="12" font-weight="bold" fill="#1a202c">F₁ headpiece (matrix)</text>
<text x="30" y="508" font-size="12" fill="#1a202c">Matrix: low H⁺ (N side, negative)</text>
<rect x="300" y="158" width="120" height="64" rx="8" fill="#e6fffa" stroke="#319795" stroke-width="1.5" />
<text x="360" y="188" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">c-ring</text>
<text x="360" y="206" text-anchor="middle" font-size="10" fill="#1a202c">8–15 subunits</text>
<rect x="430" y="158" width="90" height="64" rx="8" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="475" y="188" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">a</text>
<text x="475" y="206" text-anchor="middle" font-size="10" fill="#1a202c">(MT-ATP6)</text>
<line x1="475" y1="70" x2="475" y2="156" stroke="#c05621" stroke-width="2" marker-end="url(#so)" />
<text x="485" y="100" font-size="12" fill="#c05621">H⁺ from IMS</text>
<line x1="475" y1="224" x2="475" y2="262" stroke="#c05621" stroke-width="2" marker-end="url(#so)" />
<text x="465" y="250" text-anchor="end" font-size="12" fill="#c05621">H⁺ to matrix</text>
<path d="M288,214 C262,198 262,182 288,166" fill="none" stroke="#4a5568" stroke-width="1.5" marker-end="url(#sa)" />
<text x="252" y="192" text-anchor="end" font-size="11" fill="#4a5568">rotation</text>
<rect x="265" y="300" width="190" height="110" rx="12" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="1.5" />
<rect x="350" y="222" width="20" height="110" fill="#fffbea" stroke="#b7791f" stroke-width="1.5" />
<text x="340" y="266" text-anchor="end" font-size="11" fill="#1a202c">γ, δ, ε (central stalk)</text>
<circle cx="305" cy="358" r="26" fill="#cfe2f7" stroke="#2b6cb0" />
<circle cx="360" cy="358" r="26" fill="#9cc3ee" stroke="#2b6cb0" />
<circle cx="415" cy="358" r="26" fill="#cfe2f7" stroke="#2b6cb0" />
<text x="305" y="363" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">α</text>
<text x="360" y="363" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">β</text>
<text x="415" y="363" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a202c">α</text>
<text x="360" y="402" text-anchor="middle" font-size="11" fill="#1a202c">α₃β₃ hexamer</text>
<text x="255" y="338" text-anchor="end" font-size="11" fill="#1a202c">3 catalytic sites</text>
<text x="255" y="352" text-anchor="end" font-size="11" fill="#1a202c">(β subunits):</text>
<text x="255" y="366" text-anchor="end" font-size="11" fill="#1a202c">L, T, O states</text>
<rect x="300" y="414" width="120" height="24" rx="6" fill="#f1ebfa" stroke="#6b46c1" stroke-width="1.5" />
<text x="360" y="430" text-anchor="middle" font-size="12" font-weight="bold" fill="#1a202c">OSCP</text>
<path d="M520,222 L520,426 L420,426" fill="none" stroke="#6b46c1" stroke-width="10" stroke-opacity="0.55" stroke-linejoin="round" />
<text x="534" y="300" font-size="11" fill="#1a202c">b, d, F6</text>
<text x="534" y="314" font-size="11" fill="#1a202c">peripheral stalk</text>
<text x="534" y="328" font-size="11" fill="#1a202c">(stator)</text>
<text x="560" y="390" font-size="12" fill="#2f855a">ADP + Pᵢ → ATP + H₂O</text>
<text x="560" y="450" font-size="11" fill="#1a202c">One 360° turn = 3 ATP</text>
<text x="560" y="466" font-size="11" fill="#1a202c">(c protons cross Fₒ per turn)</text>
<text x="560" y="482" font-size="11" fill="#1a202c">Synthesis: H⁺ flows IMS → matrix</text>
</svg>

### Structure of ATP Synthase

ATP synthase has two coupled motors joined by a rotor and a stator:

- **F₁ (catalytic head):** a soluble, matrix-facing complex that binds nucleotides and makes ATP. Isolated F₁ works as an ATPase because, without Fₒ, it hydrolyzes ATP. This is why the enzyme is also called the F₁Fₒ-ATPase. F₁ was originally purified as "coupling factor 1" and seen as knobs on the cristae by electron microscopy (Efraim Racker and colleagues, 1960s).
- **Fₒ (membrane sector):** the proton-conducting portion embedded in the IMM. The "o" originally denoted oligomycin sensitivity.
- **Rotor:** the c-ring plus the central stalk (γ, δ, ε in mammals).
- **Stator:** the α₃β₃ hexamer, the peripheral stalk (OSCP, b, d, F6), and subunit *a*, which are held stationary relative to the rotating parts.

#### Subunit inventory (mammalian mitochondrial enzyme)

The mammalian enzyme has about 17 different subunit types and roughly 28 polypeptide chains per monomer (counting 3 α, 3 β, and 8 c). Its mass is on the order of 600 kDa. Counts and names vary slightly by source and species.

| Module | Subunit (gene) | Copies | Role |
| --- | --- | --- | --- |
| F₁ | α (*ATP5F1A*) | 3 | Non-catalytic nucleotide binding; forms the hexamer with β |
| F₁ | β (*ATP5F1B*) | 3 | Catalytic sites (ATP synthesis and hydrolysis) |
| F₁ | γ (*ATP5F1C*) | 1 | Asymmetric coiled-coil rotor shaft inside the α₃β₃ hexamer |
| F₁ | δ (*ATP5F1D*) | 1 | Central stalk foot, binds the c-ring |
| F₁ | ε (*ATP5F1E*) | 1 | Central stalk foot (no bacterial counterpart) |
| Peripheral stalk | OSCP (*ATP5PO*) | 1 | Oligomycin sensitivity-conferring protein; anchors the stalk to the α₃β₃ apex |
| Peripheral stalk | b (*ATP5PB*), d (*ATP5PD*), F6 (*ATP5PF*) | 1 each | Stator rod that resists the rotor torque |
| Fₒ | a (*MT-ATP6*) | 1 | Proton half-channels; conserved arginine |
| Fₒ | A6L (*MT-ATP8*) | 1 | Stator-associated membrane subunit |
| Fₒ | c (*ATP5MC1–3*) | 8 | Ring-forming rotor; carries the proton-binding carboxylate |
| Fₒ accessory | e, f, g, DAPIT, 6.8PL (*ATP5ME*, *ATP5MF*, *ATP5MG*, *ATP5MD*, *ATP5MPL*) | 1 each | Dimerization and stability |
| Regulatory | IF1 (*ATP5IF1*) | variable | Inhibitor of ATP hydrolysis |

**Nomenclature trap:** mitochondrial and bacterial δ/ε labels differ. The mitochondrial δ is homologous to the bacterial ε, and the mitochondrial OSCP is homologous to the bacterial δ.

**Genetic origin:** human mtDNA encodes only two ATP synthase subunits (a and A6L, genes *MT-ATP6* and *MT-ATP8*). All other subunits are nuclear-encoded, imported into mitochondria, and assembled with the help of dedicated factors (for example ATPAF1, ATPAF2, and TMEM70).

#### The F₁ hexamer and central stalk

- The three α and three β subunits alternate in a ring around the γ shaft. Catalytic sites lie mainly on the β subunits at the α–β interfaces. The α subunits bind nucleotide but are not catalytic.
- The first atomic structure of bovine F₁ (John Walker and colleagues, 1994) showed the three β subunits in different nucleotide states (one with ADP, one with ATP or an analog, and one empty). This confirmed a key prediction of the binding change mechanism (see below).
- The γ subunit is an asymmetric coiled coil that passes through the central cavity of the hexamer and pushes the β subunits into different conformations as it turns.

#### The Fₒ sector and the c-ring

- Each c subunit is a hairpin of two transmembrane α-helices. Multiple copies form a ring, and the ring size is species-specific (see the table below).
- Each c subunit carries a **conserved carboxylate** (an aspartate or glutamate, for example Asp61 in *E. coli* and Glu58 in the bovine enzyme) halfway across the membrane. This carboxylate is the proton-binding site.
- Subunit *a* sits against the ring and contains two offset aqueous half-channels, an inlet from the P side and an outlet to the N side. A **conserved arginine** on *a* (for example Arg210 in *E. coli*) lies between the two channels.

| Organism or organelle | c-ring size | Protons per ATP (synthase only, $c/3$) |
| --- | --- | --- |
| Mammals (bovine, human), various | 8 | 2.67 |
| Yeast, *E. coli*, *Bacillus* PS3 | 10 | 3.33 |
| *Ilyobacter tartaricus*, *Propionigenium modestum* (Na⁺-driven) | 11 | 3.67 (Na⁺) |
| *Bacillus pseudofirmus* OF4 (alkaliphile) | 13 | 4.33 |
| Spinach chloroplast | 14 | 4.67 |
| *Arthrospira (Spirulina) platensis* | 15 | 5.00 |

**Key Points**

- The c-ring size fixes the ratio between rotation and proton translocation: one full 360° turn moves $c$ protons and produces 3 ATP.
- Larger rings need more protons per ATP but work with a lower pmf, which suits organisms such as chloroplasts and alkaliphiles. [Inference] Smaller rings, as in mammals, trade proton economy for higher ATP output per proton.

#### Dimers, cristae, and supercomplex context

- In many eukaryotes ATP synthase assembles into **dimers**, and dimers line up in rows along the highly curved cristae ridges. The dimer angle varies by species.
- Dimer rows help shape the cristae, and cristae shape in turn influences local proton and substrate concentrations. Cardiolipin, the MICOS complex, and OPA1 also contribute to cristae architecture.
- [Inference] The curved ridge positions the synthase near the proton pumps at the cristae sides, which may help proton delivery. This is a plausible but not fully tested view.

### Catalytic Mechanism: The Binding Change Model

Paul Boyer proposed the **binding change mechanism** (Nobel Prize in Chemistry 1997, shared with John Walker). Its central insight is that on the enzyme, the formation of the ATP phosphoanhydride bond from tightly bound ADP and $P_i$ is nearly energy-neutral. Energy from the proton gradient is used chiefly to change the *binding affinity* of the sites, that is, to bring substrates in and to release the tightly bound ATP.

Each of the three β catalytic sites cycles through three conformations at the same time:

| Conformation | Nucleotide status | Function |
| --- | --- | --- |
| **Open (O)** | Low affinity, empty or releasing product | Releases ATP; accepts new substrates |
| **Loose (L)** | ADP + $P_i$ bound loosely | Substrate binding |
| **Tight (T)** | ATP bound tightly | ATP forms spontaneously from ADP + $P_i$ held close together |

At any moment the three sites are in three different states. Each 120° rotation of γ advances every site to the next state, so three ATP are made per full turn.

```mermaid
flowchart LR
    O["Open site O: ATP released, ADP and Pi enter"] -->|"gamma turns 120 degrees"| L["Loose site L: ADP and Pi bound loosely"]
    L -->|"gamma turns 120 degrees: site compresses"| T["Tight site T: ADP and Pi condense to ATP"]
    T -->|"gamma turns 120 degrees: site opens"| O
```

#### Direct observation of rotation

- In 1997, Noji, Yasuda, Yoshida, and Kinosita attached a fluorescent actin filament to the γ subunit of immobilized F₁ and watched it rotate during ATP hydrolysis. The rotation was counterclockwise as viewed from the membrane side, and ATP synthesis turns the shaft in the opposite direction.
- Each ATP hydrolyzed produced a 120° step. In experiments with thermophilic *Bacillus* PS3 F₁, each 120° step resolves into substeps of roughly 80° (associated with ATP binding and ADP release) and roughly 40° (associated with product release after hydrolysis). Substep details differ between species and experimental conditions.
- **Torque and efficiency:** the torque produced by F₁ is on the order of 40 pN·nm. Single-molecule studies reported efficiencies approaching 100% for conversion of chemical to mechanical work. [Inference] Other groups have reported lower efficiencies with different methods and load conditions, so the exact value is debated.
- **Operating speed:** rotation rates in living cells are on the order of tens to a few hundred revolutions per second, depending on species and load.

#### The Fₒ proton-driven rotor

Protons drive rotation of the c-ring through a **Brownian ratchet-like mechanism** that couples proton binding to unidirectional rotation:

1. A proton enters the inlet half-channel of subunit *a* from the P side and protonates the carboxylate of a c subunit located at the *a*–ring interface. The protonated, neutral carboxylate can move into the hydrophobic lipid environment.
2. The ring rotates. The protonated c subunit moves away from *a* through the membrane lipid, while a deprotonated, charged carboxylate cannot enter the lipid and so is kept from rotating backward past the interface.
3. When the protonated subunit completes nearly a full circle and returns to *a*, the conserved arginine and the local electrostatic environment promote release of its proton into the outlet half-channel, which opens to the matrix.
4. The newly deprotonated carboxylate is available to accept another proton from the inlet channel, and the cycle repeats.

The pmf biases the random thermal motion of the ring so that it turns in the synthesis direction. Rotation of the c-ring turns the attached central stalk, which forces the sequence of conformational changes in the β subunits.

```mermaid
flowchart TD
    IMS["High proton concentration in intermembrane space"] --> Inlet["Proton enters inlet half-channel of subunit a"]
    Inlet --> Prot["Conserved c-subunit carboxylate is protonated and becomes neutral"]
    Prot --> Rot["c-ring rotates, moving protonated c subunits through the lipid"]
    Rot --> Arg["At the matrix half-channel the conserved arginine of a favors proton release"]
    Arg --> Rel["Proton released to the matrix"]
    Rel --> Next["Next c subunit is protonated"]
    Rot --> Shaft["Rotor and central stalk turn gamma inside alpha3beta3"]
    Shaft --> Cycle["Beta sites cycle through O, L, T states"]
    Cycle --> ATP["3 ATP per 360 degree turn"]
```

### Quantitative Relationships

#### Phosphorylation potential

The free energy required to make ATP under cellular conditions is:

$$\Delta G_p = \Delta G^{\circ\prime} + RT\ln\frac{[ATP]}{[ADP][P_i]}$$

with $\Delta G^{\circ\prime} \approx +30.5\ kJ/mol$. Because the cell maintains $[ATP]/[ADP]$ far above equilibrium, $\Delta G_p$ is about +50 to +65 kJ/mol.

#### Thermodynamic coupling to the pmf

Each mole of protons crossing back to the matrix releases $F\Delta p$ of free energy, where $F = 96.485\ kJ\,V^{-1}mol^{-1}$ and $\Delta p$ is in volts. If $n$ protons are consumed per ATP, then at thermodynamic equilibrium (the *static head* condition, with no net flux):

$$\Delta G_p = nF\Delta p$$

When the cell's actual $\Delta G_p$ is below $nF\Delta p$, net synthesis proceeds. If it is above, the enzyme runs in reverse and hydrolyzes ATP.

#### Total protons per exported ATP

The synthase itself uses $c/3$ protons per ATP. Exporting the ATP to the cytosol requires additional transport (see the next section), adding roughly one more proton equivalent:

$$n_{total} \approx \frac{c}{3} + 1$$

For the mammalian $c_8$ ring this is about 3.67, and for a $c_{10}$ ring about 4.33. This is the source of the older "4 $H^+$ per ATP" textbook convention that gives P/O ratios of about 2.5 for NADH and 1.5 for succinate.

#### P/O ratio

$$\frac{P}{O} = \frac{H^+ \text{ pumped per 2 } e^-}{H^+ \text{ per ATP}}$$

With the usual convention of 10 $H^+$ per NADH and 6 per succinate, and 4 $H^+$ per ATP, the values are 2.5 and 1.5. Measurements in isolated mitochondria generally fall near these values with some scatter. The numbers depend on proton leak, c-ring size, and the carriers' stoichiometry, so they are consensus estimates and not universal constants.

### Transport Across the Inner Membrane

ATP made in the matrix must reach the cytosol, and ADP and $P_i$ must enter. Two carriers couple this exchange to the gradient.

| Carrier | Gene family | Reaction | Energetic note |
| --- | --- | --- | --- |
| **Adenine nucleotide translocase (ANT)** | *SLC25A4/5/6/31* (ANT1–4) | $ATP^{4-}_{matrix} + ADP^{3-}_{cytosol} \rightleftharpoons ATP^{4-}_{cytosol} + ADP^{3-}_{matrix}$ | Electrogenic: one net negative charge leaves the matrix per exchange, so it is driven by $\Delta\psi$ |
| **Phosphate carrier (PiC)** | *SLC25A3* | $H_2PO_4^-$ moves in with $H^+$ (or in exchange for $OH^-$) | Electroneutral, driven by $\Delta pH$ |

**Key Points**

- ANT lets the ATP/ADP ratio in the cytosol be considerably higher than in the matrix, because the exchange uses part of $\Delta\psi$.
- The combined cost of the two carriers is about one proton equivalent per ATP exported. This is why ATP made by the synthase costs about $c/3 + 1$ protons.
- ANT is one of the most abundant proteins in the IMM. Its two conformations are locked by its inhibitors: carboxyatractyloside (and atractyloside) bind the cytosol-facing state, and bongkrekic acid binds the matrix-facing state.

### Worked Examples

**Example 1: Equilibrium ATP/ADP ratio from the phosphorylation potential**

Assume a cell maintains $\Delta G_p = 60\ kJ/mol$ at 310 K with $[P_i] = 5\ mM$. Find the corresponding $[ATP]/[ADP]$.

```python
import math

R = 8.314e-3      # kJ/(mol*K)
T = 310.0         # K
RT = R * T
dG0 = 30.5        # kJ/mol, standard free energy of ATP synthesis
dG_p = 60.0       # kJ/mol, assumed phosphorylation potential
Pi = 5e-3         # M

Q = math.exp((dG_p - dG0) / RT)   # [ATP]/([ADP][Pi]) in M^-1
ratio = Q * Pi                    # [ATP]/[ADP]
print(f"RT = {RT:.3f} kJ/mol")
print(f"[ATP]/([ADP][Pi]) = {Q:.2e} M^-1")
print(f"[ATP]/[ADP] = {ratio:.0f}")
```

**Output**



```
RT = 2.577 kJ/mol
[ATP]/([ADP][Pi]) = 9.35e+04 M^-1
[ATP]/[ADP] = 468
```

**Conclusion:** the cell keeps ATP/ADP hundreds of times higher than the standard-state ratio would allow. The synthase therefore must supply enough energy per ATP to overcome a large positive $\Delta G_p$. The numbers are illustrative, and measured free cytosolic ATP/ADP ratios vary with tissue and state.

**Example 2: Maximum phosphorylation potential supported by the pmf**

Take $\Delta p = 200\ mV$ and use $\Delta G_p^{max} = nF\Delta p$.

```python
F = 96.485      # kJ/(V*mol)
dp = 0.200      # V

cases = [
    ("c8 ring, synthase only", 8 / 3),
    ("c8 ring, incl. carriers", 8 / 3 + 1),
    ("c10 ring, synthase only", 10 / 3),
    ("c10 ring, incl. carriers", 10 / 3 + 1),
]
for label, n in cases:
    print(f"{label}: n = {n:.2f}, dG_p max = {n * F * dp:.1f} kJ/mol")
```

**Output**



```
c8 ring, synthase only: n = 2.67, dG_p max = 51.5 kJ/mol
c8 ring, incl. carriers: n = 3.67, dG_p max = 70.8 kJ/mol
c10 ring, synthase only: n = 3.33, dG_p max = 64.3 kJ/mol
c10 ring, incl. carriers: n = 4.33, dG_p max = 83.6 kJ/mol
```

**Conclusion:** a 200 mV gradient with the $c_8$ ring can maintain matrix ATP synthesis at about 51 kJ/mol. With the cost of carriers counted, the system can maintain the cytosolic phosphorylation potential of about 60 kJ/mol from Example 1 with some margin. The drive is lower for ATP in the cytosol than the raw numbers suggest, because a fraction of $\Delta p$ is spent on carriers.

**Example 3: Torque and power of a single ATP synthase**

Estimate the mechanical output if each ATP (at $\Delta G_p = 60\ kJ/mol$) is made with 100% efficiency per 120° of rotation, and the enzyme turns at 100 revolutions per second.

```python
import math

N_A = 6.02214e23
dG = 60e3                      # J/mol
E_atp = dG / N_A               # J per ATP
E_pNnm = E_atp / 1e-21         # pN*nm (1 pN*nm = 1e-21 J)
torque = E_pNnm / (2 * math.pi / 3)   # pN*nm per 120 degrees (2*pi/3 rad)

rot_hz = 100
atp_per_s = 3 * rot_hz
h_per_s = 8 * rot_hz           # c8 ring
power_aW = atp_per_s * E_atp * 1e18

print(f"energy per ATP = {E_pNnm:.1f} pN*nm")
print(f"torque at 100% efficiency = {torque:.1f} pN*nm")
print(f"ATP per second = {atp_per_s}, protons per second = {h_per_s}")
print(f"power = {power_aW:.1f} aW")
```

**Output**



```
energy per ATP = 99.6 pN*nm
torque at 100% efficiency = 47.6 pN*nm
ATP per second = 300, protons per second = 800
power = 29.9 aW
```

**Conclusion:** the calculated maximum torque of about 48 pN·nm is close to the roughly 40 pN·nm measured for F₁ rotation, which is consistent with the very high efficiency reported for the F₁ motor. [Inference] The agreement depends on the assumed $\Delta G_p$ and the rotation rate, so it is best treated as an order-of-magnitude check.

**Example 4: ADP/O ratio, respiratory control ratio, and ATP production rate**

An isolated mitochondria experiment uses glutamate plus malate (NADH-linked substrates).

- 125 nmol ADP is added, and 50 natoms of oxygen (25 nmol $O_2$) are consumed while the ADP is phosphorylated (state 3).
- State 3 respiration is 120 natom O/min/mg protein. After ADP is exhausted (state 4), respiration falls to 20 natom O/min/mg.
- In a cell-based assay, ATP-linked oxygen consumption is 70 pmol $O_2$/min.

```python
adp_nmol = 125.0
o_natom = 50.0
adp_o = adp_nmol / o_natom

state3, state4 = 120.0, 20.0
rcr = state3 / state4

atp_linked_ocr = 70.0      # pmol O2 / min
p_o = 2.5
atp_rate = atp_linked_ocr * 2 * p_o   # 2 O atoms per O2

print(f"ADP/O = {adp_o:.2f}")
print(f"RCR = {rcr:.1f}")
print(f"OXPHOS ATP production = {atp_rate:.0f} pmol ATP/min")
```

**Output**



```
ADP/O = 2.50
RCR = 6.0
OXPHOS ATP production = 350 pmol ATP/min
```

**Conclusion:** the ADP/O of 2.5 matches the consensus P/O for NADH-linked substrates, and an RCR of 6 indicates well-coupled mitochondria. Both values are illustrative. Real values vary with preparation quality and substrate.

**Example 5: ATP per glucose under different stoichiometries**

Complete oxidation of glucose yields 10 NADH and 2 FADH₂ reaching the chain (2 NADH from glycolysis, 2 from pyruvate oxidation, 6 from the citric acid cycle, and 2 FADH₂). Use 10 $H^+$ per NADH and 6 per FADH₂, plus 4 ATP/GTP from substrate-level phosphorylation. This calculation ignores shuttle costs for cytosolic NADH and proton leak, so it is an upper bound.

```python
nadh, fadh2 = 10, 2
h_nadh, h_fadh2 = 10, 6
slp = 4

cases = [
    ("c8 + carriers (3.67 H+/ATP)", 11 / 3),
    ("textbook convention (4 H+/ATP)", 4.0),
    ("c10 + carriers (4.33 H+/ATP)", 13 / 3),
]
for label, n in cases:
    ox = (nadh * h_nadh + fadh2 * h_fadh2) / n
    print(f"{label}: OXPHOS {ox:.1f}, total {ox + slp:.1f}")
```

**Output**



```
c8 + carriers (3.67 H+/ATP): OXPHOS 30.5, total 34.5
textbook convention (4 H+/ATP): OXPHOS 28.0, total 32.0
c10 + carriers (4.33 H+/ATP): OXPHOS 25.8, total 29.8
```

**Conclusion:** the theoretical yield depends on the assumed proton stoichiometry. Shuttle costs, proton leak, and incomplete coupling bring real yields down to the often-quoted 30–32 ATP, so those figures are best treated as consensus estimates.

### Regulation and Respiratory Control

**Respiratory control** (also called acceptor control) means that the rate of oxygen consumption is set by the availability of ADP, not by dedicated allosteric switches on the chain. Chance and Williams defined states for isolated mitochondria: state 3 (ADP and substrate plentiful, maximal coupled respiration), state 4 (ADP exhausted, slow respiration), and state 5 (oxygen exhausted). The **respiratory control ratio (RCR)** is the state 3 rate divided by the state 4 rate. Well-coupled mitochondria have RCRs of several-fold, and damaged or uncoupled ones have low RCRs.

**Mechanism:** when ATP demand is high, ADP rises and ATP synthase runs faster. More protons flow back into the matrix, which lowers $\Delta p$, and the lowered back-pressure lets the ETC speed up and consume more oxygen. When ATP demand is low, ADP falls, synthase slows, $\Delta p$ rises, and electron flow slows.

#### Additional layers of control

- **Substrate and ADP/$P_i$ supply:** transport by ANT and PiC, and the NADH supply from the citric acid cycle and β-oxidation, all help determine the flux. [Inference] The share of control held by each step differs between tissues and between metabolic states.
- **IF1 (ATPase inhibitory factor 1):** a small protein that binds to F₁ in the hydrolysis direction when matrix pH drops (for example during ischemia) and blocks ATP hydrolysis. The N-terminal part of IF1 inserts into the interface between α and β subunits. It limits wasteful ATP consumption.
- **Calcium and covalent modifications:** matrix $Ca^{2+}$ and phosphorylation or acetylation of subunits (acetylation is reversed by the mitochondrial sirtuin SIRT3) have been reported to change activity. [Inference] The physiological importance of each modification is still being worked out.
- **Biogenesis:** PGC-1α, AMPK, and thyroid hormone signaling increase the number of mitochondria and expression of OXPHOS genes in response to exercise or cold.
- **Chloroplast enzyme:** light-driven reduction of a disulfide in the γ subunit (through thioredoxin) activates the chloroplast ATP synthase, and the enzyme is inactivated in the dark to avoid hydrolyzing ATP.

```mermaid
flowchart LR
    Isch["Ischemia or hypoxia: electron flow stops"] --> Collapse["Proton motive force collapses"]
    Collapse --> Rev["ATP synthase runs in reverse: hydrolyzes ATP and pumps H+ out"]
    Rev --> Drain["ATP depletion"]
    Collapse --> Acid["Matrix pH falls"]
    Acid --> IF1["IF1 binds F1 at the alpha-beta interface"]
    IF1 -.->|"blocks hydrolysis"| Rev
    Reox["Oxygen returns: electron flow resumes"] --> Rebuild["Proton motive force rebuilt"]
    Rebuild --> Forward["ATP synthase resumes ATP synthesis"]
```

### Proton Leak and Uncoupling

Some protons return to the matrix without passing through ATP synthase. This **proton leak** dissipates energy as heat and decouples oxygen consumption from ATP synthesis.

- **Basal leak:** occurs through the lipid bilayer and through carriers such as ANT. It is commonly estimated to account for a fifth or more of resting oxygen consumption in some tissues (a figure that varies widely).
- **UCP1:** uncoupling protein 1 in brown and beige adipose tissue provides a regulated proton conductance, activated by free fatty acids and inhibited by purine nucleotides (ATP, GDP). It drives non-shivering heat production. [Inference] The functions of UCP2 and UCP3 are less clear and may include control of reactive oxygen species and metabolite transport.
- **Chemical uncouplers:** lipid-soluble weak acids that shuttle protons across the membrane, such as 2,4-dinitrophenol (DNP), FCCP, and CCCP. They collapse $\Delta p$, stimulate respiration (the chain is no longer restrained), and reduce ATP synthesis.
- **Physiological and clinical significance:** DNP was briefly used as a weight-loss drug but causes dangerous hyperthermia and is not approved for human use.

### Inhibitors of ATP Synthase and Related Targets

| Target | Compound | Mode of action |
| --- | --- | --- |
| Fₒ (c-ring/a interface) | Oligomycin, venturicidin | Block proton flow through Fₒ; oligomycin binds the c-ring and requires OSCP for full sensitivity |
| Fₒ (c subunit carboxylate) | Dicyclohexylcarbodiimide (DCCD) | Covalently modifies the proton-binding carboxylate, blocking rotation |
| F₁ (β subunit) | Aurovertin, citreoviridin | Bind β subunits and inhibit catalysis |
| F₁ (central cavity) | Efrapeptin | Binds in the cavity around γ and blocks rotation |
| F₁ (trapped ADP) | Azide | Inhibits hydrolysis by stabilizing a catalytic site with ADP bound (it also inhibits Complex IV) |
| Mycobacterial c-ring | Bedaquiline | Blocks the c-ring of mycobacterial ATP synthase; used against multidrug-resistant tuberculosis |
| ANT | Carboxyatractyloside, atractyloside, bongkrekic acid | Lock ANT in cytosol-facing or matrix-facing states, stopping ATP/ADP exchange |
| Gradient dissipation | DNP, FCCP, CCCP (protonophores); valinomycin and nigericin (ionophores) | Collapse $\Delta p$ or its components without blocking the synthase directly |

Sequential use of oligomycin (ATP synthase), an uncoupler (maximal respiration), and rotenone plus antimycin A (shut down the chain) is the standard basis for respirometry assays that partition oxygen use into ATP-linked, leak, maximal, and non-mitochondrial components.

### Variants Across Organisms and Related Enzymes

| Enzyme type | Where found | Function and features |
| --- | --- | --- |
| **F-type (F₁Fₒ)** | Mitochondria, chloroplasts, bacteria | ATP synthesis driven by $H^+$ (or $Na^+$) flow; in some fermenting bacteria it runs in reverse to generate a pmf |
| **A-type (A₁Aₒ)** | Archaea and some bacteria | ATP synthesis; structurally related to V-type enzymes with a different, larger peripheral stalk arrangement |
| **V-type (V₁Vₒ)** | Eukaryotic endomembranes (lysosomes, vacuoles, synaptic vesicles), some bacteria | ATP-driven proton pumps that acidify organelles; evolutionarily related to A-type enzymes |

- **Chloroplast ATP synthase (CF₁Fₒ):** has a $c_{14}$ ring (4.67 $H^+$ per ATP). In thylakoids the pmf is dominated by $\Delta pH$ instead of $\Delta\psi$, and the enzyme is regulated by thiol modulation of γ.
- **Sodium-coupled enzymes:** *Ilyobacter tartaricus* and *Propionigenium modestum* use $Na^+$ instead of $H^+$ and have $c_{11}$ rings.
- **Alkaliphilic bacteria:** [Inference] *Bacillus pseudofirmus* OF4 has a $c_{13}$ ring and synthesizes ATP at high external pH where the bulk pmf is low. How the enzyme achieves this is still debated.
- **Yeast and bacterial enzymes:** have $c_{10}$ rings and different accessory subunit sets, which is why their H⁺/ATP stoichiometry is higher than in mammals.
- **Endosymbiotic origin:** [Inference] The strong similarity between mitochondrial and bacterial F₁Fₒ supports the view that mitochondria derive from an alphaproteobacterial ancestor, although details of that history remain debated.

### Genetics, Assembly, and Disease

- **Assembly:** F₁ assembles first on the matrix side with help from the chaperones ATPAF1 and ATPAF2. It then joins the c-ring and the stator. *MT-ATP6* and *MT-ATP8* subunits are added late. TMEM70 is among the best-characterized assembly factors for the enzyme.
- **mtDNA mutations in *MT-ATP6* and *MT-ATP8*:** the m.8993T>G and m.8993T>C variants in *MT-ATP6* cause NARP (neuropathy, ataxia, retinitis pigmentosa) at moderate heteroplasmy (roughly 70–90% mutant mtDNA) and maternally inherited Leigh syndrome (MILS) at higher levels (roughly above 90%). These thresholds are approximate. Mitochondrial DNA is maternally inherited, and the proportion of mutant genomes (heteroplasmy) determines severity.
- **Nuclear gene defects:** mutations in *ATP5F1A*, *ATP5F1D*, *ATP5F1E*, *TMEM70*, and *ATPAF2* cause ATP synthase deficiency with neonatal or early-onset encephalopathy, cardiomyopathy, lactic acidosis, and (with *TMEM70*) 3-methylglutaconic aciduria.
- **Ischemia–reperfusion injury:** during ischemia, a collapsing pmf makes ATP synthase hydrolyze ATP, accelerating energy depletion. IF1 limits this. On reperfusion, ROS bursts and calcium overload can open the mitochondrial permeability transition pore (mPTP). [Speculation] Some proposals place ATP synthase dimers or the c-ring in the pore structure. This remains controversial.
- **Antimicrobial target:** bedaquiline exploits structural differences between mycobacterial and human c-rings.
- **Cancer and cell-surface ATP synthase:** many tumors show altered mitochondrial ATP synthase expression and IF1 levels. [Unverified] Reports of ectopic ATP synthase on the plasma membrane remain debated.
- **Mitochondrial disease in general:** tissues with the highest oxidative demand (brain, heart, skeletal muscle, retina) are affected first.

**Key Points**

- A defect in ATP synthase reduces ATP output while the respiratory chain may still run. Cells compensate with increased glycolysis, so lactic acidosis is a frequent biochemical sign.
- Because both mtDNA and nuclear genes contribute, the same clinical syndrome can arise from either source, with different inheritance patterns.

### Experimental Approaches

- **Single-molecule rotation assays:** F₁ (often from thermophilic *Bacillus* PS3) is immobilized on a glass surface through histidine tags on β. A probe (actin filament, gold nanorod, or bead) attached to γ reports rotation by microscopy, resolving 120° steps and substeps. Magnetic tweezers can force the shaft to turn backward and drive ATP synthesis.
- **Cryo-electron microscopy and crystallography:** structures are available for mammalian, yeast, bacterial, chloroplast, and mycobacterial enzymes, including dimers and different rotational states.
- **Reconstitution in proteoliposomes:** purified F₁Fₒ inserted into liposomes together with a light-driven proton pump (such as bacteriorhodopsin) makes ATP on illumination. This was a classic demonstration of chemiosmotic coupling (Racker and Stoeckenius).
- **Submitochondrial particles:** sonicated inside-out IMM vesicles expose F₁ to the medium, so ATP synthesis and hydrolysis can be measured directly.
- **ATP assays:** firefly luciferase luminescence measures ATP production in real time. Coupled enzyme assays (pyruvate kinase and lactate dehydrogenase, followed by NADH at 340 nm) measure ATP hydrolysis.
- **Respirometry:** Clark-type electrodes, high-resolution respirometry, and plate-based extracellular flux analyzers measure state 3/state 4 respiration, ADP/O ratios, and the oligomycin-sensitive fraction.
- **Membrane potential probes:** cationic fluorescent dyes (TMRM, TMRE, JC-1) accumulate in polarized mitochondria and report $\Delta\psi$.
- **Native electrophoresis:** blue native PAGE with in-gel ATPase activity staining resolves ATP synthase monomers, dimers, and oligomers.
- **Genetic and pharmacological tools:** CRISPR knockouts of subunits or assembly factors, mutagenesis of the c-ring carboxylate or the *a* arginine, and ρ⁰ cells (lacking mtDNA) to study nuclear-encoded effects.

### Common Misconceptions

- **"The electron transport chain makes ATP."** The chain builds the proton gradient. ATP synthase makes ATP from that gradient.
- **"ATP synthase uses energy to form the ATP bond."** On the enzyme, the condensation of tightly bound ADP and $P_i$ is nearly energy-neutral. The proton-driven rotation mainly changes site affinity to bind substrates and release ATP.
- **"One proton makes one ATP."** About $c/3$ protons are needed in the synthase alone (2.67 for the mammalian ring), plus about one more for substrate carriers. The ratio is not an integer in general.
- **"Each NADH gives exactly 3 ATP and each FADH₂ exactly 2."** These older values overestimate. Consensus figures are about 2.5 and 1.5 and depend on c-ring size and leak.
- **"ATP synthase only runs in one direction."** It is reversible and hydrolyzes ATP when the pmf is too low. IF1 and the cell's metabolic state limit this.
- **"The proton gradient is only a pH difference."** In mitochondria the electrical potential $\Delta\psi$ contributes most of $\Delta p$. In chloroplasts the $\Delta pH$ component is relatively larger.
- **"Oxygen is needed by ATP synthase."** ATP synthase does not use oxygen. Oxygen is needed to keep the ETC pumping protons.
- **"The synthase and the respiratory complexes are one enzyme."** They are physically separate machines linked through the proton gradient. [Inference] Some partial physical associations of ATP synthase with other IMM proteins have been proposed, but the coupling itself is chemiosmotic.
- **"The c-ring size is the same in all organisms."** It ranges from 8 to at least 15 subunits, which sets the bioenergetic cost per ATP.

### Summary

**Conclusion:** oxidative phosphorylation couples the exergonic flow of electrons from NADH and succinate to oxygen with the endergonic synthesis of ATP through a transmembrane proton gradient of about 200 mV. ATP synthase converts that gradient into ATP using a rotary mechanism. Proton flow through the Fₒ c-ring turns the central stalk, and the rotating γ subunit drives the three catalytic β sites of F₁ through open, loose, and tight conformations (the binding change mechanism) to make 3 ATP per revolution. The c-ring size sets the proton cost (about 2.67 $H^+$ per ATP in mammals, plus about 1 for nucleotide and phosphate transport), which underlies the consensus P/O ratios of about 2.5 for NADH and 1.5 for succinate. ADP availability sets the rate of the whole system through respiratory control. Proton leak, uncoupling proteins, inhibitors, and the IF1 protein modulate or stop it. Defects in ATP synthase, whether genetic, toxic, or ischemic, have major consequences in high-energy tissues.

**Related Topics**

- Electron transport chain complexes and the Q cycle
- Chemiosmosis and the proton motive force
- Citric acid cycle and pyruvate oxidation
- Malate–aspartate and glycerol 3-phosphate shuttles
- Mitochondrial carriers (SLC25 family) and the ADP/ATP translocase
- Cristae architecture, MICOS, and mitochondrial dynamics
- Uncoupling proteins and non-shivering thermogenesis
- Reactive oxygen species and the mitochondrial permeability transition
- V-type and A-type ATPases
- Photophosphorylation in chloroplasts
- Single-molecule biophysics of molecular motors
- Inborn errors of oxidative phosphorylation and mtDNA genetics
## Actin Filaments and Dynamics


Actin is one of the most abundant and evolutionarily conserved proteins in eukaryotic cells. Globular actin monomers (G-actin) assemble into helical, polarized, ATP-hydrolyzing polymers called filamentous actin (F-actin), or microfilaments. These filaments are roughly 7–9 nm in diameter. They are continuously assembled, remodeled, and disassembled under control of dozens of actin-binding proteins (ABPs) and signaling pathways. This turnover underlies cell shape, cortical mechanics, migration, cytokinesis, endocytosis, phagocytosis, muscle contraction, and pathogen motility.

**Key Points**

- G-actin (about 375 amino acids, about 42 kDa) binds ATP and a divalent cation (Mg²⁺ in cells) in a central cleft. It assembles into a two-stranded, right-handed, polar filament with a barbed (plus) end and a pointed (minus) end.
- Spontaneous nucleation is kinetically unfavorable (the smallest stable nucleus is about a trimer), so cells control *where* and *when* filaments form with dedicated nucleators (Arp2/3 complex, formins, tandem-WH2 nucleators).
- Both ends of a filament can grow, but the barbed end has about 10-fold faster subunit association than the pointed end. ATP hydrolysis and phosphate release convert the filament into an aging "clock" that other proteins read.
- At steady state, net addition at the barbed end balances net loss at the pointed end (treadmilling), consuming ATP.
- Monomer-binding proteins (profilin, thymosin-β4), capping proteins, severing/depolymerizing proteins (ADF/cofilin, gelsolin), and crosslinkers sculpt filament networks and bundles.
- Polymerization against a barrier generates force (Brownian ratchet mechanisms), which drives membrane protrusion.
- Rho-family GTPases (Rac1, Cdc42, RhoA), phosphoinositides, and Ca²⁺ are the major upstream regulators.

---

### Actin Monomer (G-Actin)

#### Domain architecture

G-actin folds into two lobes, each divided into two subdomains (SD1–SD4):

- **Small lobe:** SD1 and SD2. SD1 contains the N- and C-termini (Cys374 near the C-terminus is the classic labeling site). SD2 carries the D-loop (DNase I-binding loop), which inserts into the adjacent subunit in the filament.
- **Large lobe:** SD3 and SD4.
- **Nucleotide cleft:** a deep cleft between the lobes binds ATP or ADP plus one divalent cation (Mg²⁺ in cells, Ca²⁺ in many in vitro preparations). The cleft opening faces the barbed end of the filament.
- **Hydrophobic cleft (target-binding cleft):** between SD1 and SD3, at the barbed face. It is the docking site for many ABPs (for example WH2 domains, gelsolin segment 1, and formin FH2 contacts) and for the D-loop of the adjacent subunit.

#### Isoforms

Mammals have six actin genes. Amino-acid sequences are more than 90% identical, yet isoforms are functionally non-redundant.

| Gene | Isoform | Primary tissue/context |
| --- | --- | --- |
| *ACTA1* | α-skeletal | Skeletal muscle thin filaments |
| *ACTC1* | α-cardiac | Cardiac muscle |
| *ACTA2* | α-smooth muscle | Vascular smooth muscle |
| *ACTG2* | γ-smooth muscle | Enteric smooth muscle |
| *ACTB* | β-cytoplasmic | Non-muscle cells; cortex, leading edge |
| *ACTG1* | γ-cytoplasmic | Non-muscle cells; stress fibers, stereocilia |

Bacterial relatives such as MreB (cell shape) and ParM (plasmid segregation) share the actin fold. They assemble into filaments with different architecture and nucleotide dependence.

#### Post-translational modifications

- N-terminal acetylation, and N-terminal arginylation of β-actin.
- Methylation of His73 (by SETD3), which modulates nucleotide exchange and polymerization behavior.
- Oxidation of Met44 and Met47 by MICAL enzymes, which promotes filament disassembly.
- Tyrosine and serine/threonine phosphorylation at various sites, modulating assembly in a context-dependent manner.
- Bacterial toxins can ADP-ribosylate actin (for example, the *Clostridium botulinum* C2 toxin modifies Arg177 of G-actin, blocking polymerization).

---

### Filament Architecture and Polarity

F-actin is best described as a single left-handed "genetic" helix of subunits, equivalently two right-handed long-pitch strands twisting around each other. Approximate structural parameters are:

- Axial rise per subunit: about 2.7–2.75 nm.
- Rotation per subunit: about 166–167°.
- Crossover repeat (half-pitch of the long-pitch helix): about 36–37 nm, containing about 13 subunits per 6 left-handed turns.
- Filament diameter: about 7–9 nm.

**Polarity** was first revealed by decorating filaments with myosin subfragment-1 (S1), which produces a pointed "arrowhead" pattern. By convention:

- **Barbed end (+):** the fast-growing end, where the nucleotide cleft of the terminal subunit is exposed.
- **Pointed end (−):** the slow-growing end, exposing the SD2/SD4 face.

Longitudinal contacts along each strand involve the D-loop inserting into the hydrophobic cleft of the adjacent subunit. Lateral (interstrand) contacts are weaker and are modulated by the nucleotide state of the subunits.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 300" width="800" height="300" role="img">
<rect width="800" height="300" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Actin Filament Polarity and Nucleotide Gradient (svg_diagram)</text>
<circle cx="140" cy="120" r="17" fill="#4a7fc1" stroke="#333333" />
<circle cx="174" cy="150" r="17" fill="#4a7fc1" stroke="#333333" />
<circle cx="208" cy="120" r="17" fill="#4a7fc1" stroke="#333333" />
<circle cx="242" cy="150" r="17" fill="#4a7fc1" stroke="#333333" />
<circle cx="276" cy="120" r="17" fill="#4a7fc1" stroke="#333333" />
<circle cx="310" cy="150" r="17" fill="#4a7fc1" stroke="#333333" />
<circle cx="344" cy="120" r="17" fill="#9ec5e8" stroke="#333333" />
<circle cx="378" cy="150" r="17" fill="#9ec5e8" stroke="#333333" />
<circle cx="412" cy="120" r="17" fill="#9ec5e8" stroke="#333333" />
<circle cx="446" cy="150" r="17" fill="#9ec5e8" stroke="#333333" />
<circle cx="480" cy="120" r="17" fill="#9ec5e8" stroke="#333333" />
<circle cx="514" cy="150" r="17" fill="#f0a04b" stroke="#333333" />
<circle cx="548" cy="120" r="17" fill="#f0a04b" stroke="#333333" />
<circle cx="582" cy="150" r="17" fill="#f0a04b" stroke="#333333" />
<circle cx="616" cy="120" r="17" fill="#f0a04b" stroke="#333333" />
<circle cx="650" cy="150" r="17" fill="#f0a04b" stroke="#333333" />
<text x="140" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Pointed (−) end</text>
<text x="650" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Barbed (+) end</text>
<circle cx="750" cy="135" r="17" fill="#f0a04b" stroke="#333333" />
<text x="750" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">ATP-G-actin</text>
<line x1="725" y1="135" x2="676" y2="135" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<text x="700" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">fast addition</text>
<circle cx="55" cy="135" r="15" fill="#4a7fc1" stroke="#333333" />
<text x="55" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">ADP-G-actin</text>
<line x1="118" y1="135" x2="76" y2="135" stroke="#222222" stroke-width="2" marker-end="url(#arr)" />
<text x="97" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">slow loss</text>
<rect x="140" y="215" width="16" height="16" fill="#4a7fc1" stroke="#333333" />
<text x="164" y="228" font-family="Arial, sans-serif" font-size="13" fill="#222222">ADP-F-actin (oldest, pointed-end region)</text>
<rect x="140" y="239" width="16" height="16" fill="#9ec5e8" stroke="#333333" />
<text x="164" y="252" font-family="Arial, sans-serif" font-size="13" fill="#222222">ADP-Pi-F-actin (intermediate)</text>
<rect x="140" y="263" width="16" height="16" fill="#f0a04b" stroke="#333333" />
<text x="164" y="276" font-family="Arial, sans-serif" font-size="13" fill="#222222">ATP-F-actin (newest, barbed-end region)</text>
</svg>

---

### Nucleotide Hydrolysis and Filament Aging

Actin is an ATPase whose catalytic activity is strongly stimulated by incorporation into the filament. Hydrolysis proceeds in two kinetically separable steps:

1. **ATP hydrolysis:** ATP-F-actin → ADP-Pi-F-actin (rate constant about 0.3 s⁻¹; half-time of seconds).
2. **Phosphate release:** ADP-Pi-F-actin → ADP-F-actin + Pi (about 0.002 s⁻¹; half-time of several minutes).

This produces a spatial gradient along a growing filament: young, ATP- or ADP-Pi-rich subunits near the barbed end, and older ADP subunits toward the pointed end. The nucleotide state acts as a molecular timer, because ADF/cofilin binds and severs ADP-actin preferentially, whereas the ADP-Pi state is relatively resistant to cofilin and promotes stability.

Free ADP-G-actin exchanges ADP for ATP slowly on its own. Profilin catalyzes this exchange, as does CAP (cyclase-associated protein). Because cellular ATP concentrations (millimolar) greatly exceed ADP, recharged monomers are overwhelmingly ATP-bound.

Unlike microtubule dynamic instability, which involves stochastic switching between growth and rapid shrinkage governed by a GTP cap, actin filaments do not show catastrophe and rescue switching in the same sense. Actin turnover is instead governed by treadmilling, severing, and capping.

---

### Polymerization Kinetics

#### Three phases of bulk assembly

1. **Nucleation (lag phase):** Dimers are unstable. The first stable nucleus is about a trimer, which makes spontaneous nucleation rate-limiting at physiological concentrations.
2. **Elongation:** Monomers add rapidly to existing filament ends. Net growth is roughly linear with time per filament and rapidly accelerates in bulk as the number of ends increases.
3. **Steady state (plateau):** The free monomer concentration equals the critical concentration; polymer mass is constant while subunits still exchange.

#### Key equations

For a single filament end, the net elongation rate in subunits per second is

$$v = k_+[G] - k_-$$

where $k_+$ is the association rate constant (µM⁻¹ s⁻¹), $k_-$ is the dissociation rate constant (s⁻¹), and $[G]$ is the free monomer concentration. The critical concentration of that end is

$$C_c = \frac{k_-}{k_+}$$

Above $C_c$ the end grows; below $C_c$ it shrinks. For a filament population containing equal numbers of barbed (B) and pointed (P) ends, the overall steady-state monomer concentration is

$$[G]_{ss} = \frac{k_-^{B} + k_-^{P}}{k_+^{B} + k_+^{P}}$$

and the steady-state treadmilling flux per filament is

$$J = \frac{k_+^{B}k_-^{P} - k_-^{B}k_+^{P}}{k_+^{B} + k_+^{P}}$$

#### Representative rate constants

The following values are approximate literature values for Mg-ATP-actin or ADP-actin in vitro near physiological ionic strength. Actual values vary with temperature, ionic conditions, Mg²⁺/Ca²⁺ state, and labeling.

| Parameter | Barbed end | Pointed end |
| --- | --- | --- |
| ATP-actin $k_+$ (µM⁻¹ s⁻¹) | about 11.6 | about 1.3 |
| ATP-actin $k_-$ (s⁻¹) | about 1.4 | about 0.8 |
| ATP-actin $C_c$ (µM) | about 0.12 | about 0.6 |
| ADP-actin $k_+$ (µM⁻¹ s⁻¹) | about 3.8 | about 0.16 |
| ADP-actin $k_-$ (s⁻¹) | about 7.2 | about 0.27 |
| ADP-actin $C_c$ (µM) | about 1.8 | about 1.7 |

Two features stand out. First, ATP-actin has different critical concentrations at the two ends, which is thermodynamically possible only because ATP hydrolysis drives the system out of equilibrium. Second, ADP-actin has nearly equal critical concentrations at both ends, as expected for a polymer without a driven nucleotide cycle.

**Example**

Elongation at the barbed end at 1 µM free ATP-actin:

$$v = (11.6)(1) - 1.4 = 10.2\ \text{subunits s}^{-1}$$

At about 2.7 nm per subunit this is about 27.5 nm s⁻¹. Predicted barbed-end rates at other concentrations:

| Free ATP-G-actin (µM) | Rate (subunits s⁻¹) | Rate (nm s⁻¹) |
| --- | --- | --- |
| 0.12 | 0 | 0 |
| 0.5 | 4.4 | 11.9 |
| 1.0 | 10.2 | 27.5 |
| 2.0 | 21.8 | 58.9 |

In single-filament TIRF experiments, plotting elongation rate against monomer concentration gives a line whose slope is $k_+$, whose y-intercept is $-k_-$, and whose x-intercept is $C_c$.

#### Why cells hold a large unpolymerized pool

Cells contain roughly 100 µM or more total actin, with a substantial fraction unpolymerized, even though the pure-actin $C_c$ is only about 0.1–0.2 µM. Thymosin-β4 binds ATP-G-actin and prevents it from adding to either filament end, while profilin-actin can add only to barbed ends, since profilin sterically blocks the pointed-end face. The result is a large buffered monomer reservoir that is channeled toward barbed-end growth. [Inference] Exact cellular elongation rates depend on the local concentrations of profilin-actin and free barbed ends and are difficult to measure directly.

---

### Treadmilling and Steady-State Flux

At steady state, subunits add at the barbed end and are lost from the pointed end while filament length stays roughly constant. Each cycle consumes one ATP per subunit: ATP-actin adds, hydrolyzes, ages, and ADP-actin dissociates and is recharged.

**Example**

Using the ATP-actin constants from the table (a simplification, since in real filaments the pointed-end loss is of ADP-subunits):

```python
def steady_state(kpB, kmB, kpP, kmP):
    G_ss = (kmB + kmP) / (kpB + kpP)          # µM
    J = (kpB * kmP - kmB * kpP) / (kpB + kpP)  # subunits/s per filament
    return G_ss, J

print(steady_state(11.6, 1.4, 1.3, 0.8))
```

**Output**



```
(0.1705426356589147, 0.5782945736434108)
```

This indicates $[G]_{ss} \approx 0.17$ µM and a treadmilling flux of about 0.6 subunits s⁻¹ per filament. Pure-actin treadmilling is very slow. In cells, ADF/cofilin, Aip1, coronin, and profilin accelerate turnover by orders of magnitude, giving filament lifetimes from seconds to minutes in dynamic structures.

---

### Actin-Binding Proteins

Several hundred ABPs are known. The main functional classes follow.

#### Monomer pool regulators

| Protein | Mechanism | Notes |
| --- | --- | --- |
| Profilin | Binds ATP-G-actin (1:1), catalyzes ADP→ATP exchange, blocks pointed-end addition, and suppresses spontaneous nucleation; delivers monomers to barbed ends, formins (via FH1 polyproline), and Ena/VASP | Also binds PIP₂ and polyproline motifs |
| Thymosin-β4 | Sequesters ATP-G-actin, buffering the monomer pool | Intrinsically disordered; sub- to low-micromolar affinity |
| CAP (cyclase-associated protein) | Recycles actin monomers; promotes nucleotide exchange and cooperates with cofilin | Works with profilin |

#### Nucleators

| Protein/complex | Architecture generated | Key features |
| --- | --- | --- |
| Arp2/3 complex | Branched (dendritic) networks | Seven subunits (Arp2, Arp3, ARPC1–5). Binds the side of a mother filament and nucleates a daughter filament at about 70°, with its pointed end anchored at the complex. Needs a nucleation-promoting factor (NPF) plus a preformed filament |
| Formins (for example mDia1, mDia2, FMNL, INF2) | Long, unbranched filaments | Homodimeric FH2 domains nucleate and remain processively bound to the growing barbed end; FH1 domains recruit profilin-actin, accelerating elongation severalfold. Formins also protect barbed ends from capping protein |
| Spire, Cobl, Leiomodin | Linear filaments | Tandem WH2 domains organize monomers into nucleation-competent arrangements |
| SPIN90 | Linear filaments | Activates Arp2/3 to nucleate without a preexisting mother filament |

**NPFs** that activate Arp2/3 include WASP/N-WASP, the WAVE/Scar regulatory complex, WASH, WHAMM, and JMY. Class I NPFs use a WCA region (WH2, Central, Acidic) that delivers an actin monomer and engages Arp2/3. Cortactin stabilizes branches, and GMF (glia maturation factor) promotes debranching.

#### Elongation promoters

- **Formins** (processive elongation, described above).
- **Ena/VASP proteins** are anti-capping, processive barbed-end elongation factors enriched at filopodial tips and focal adhesions.

#### Capping proteins

- **Capping protein (CP, heterodimer CPα/CPβ; CapZ in muscle)** binds barbed ends with nanomolar-or-tighter affinity. In vitro, capped ends can remain bound for tens of minutes. It focuses growth onto fewer ends and increases network branching density. CARMIL and V-1/myotrophin regulate it.
- **Gelsolin** is a six-domain, Ca²⁺-activated protein that severs filaments and caps the new barbed end. PIP₂ binding releases the cap. Villin and adseverin are family members.
- **Tropomodulin** caps pointed ends (for example in sarcomeres and red-cell membrane skeletons), and **leiomodin** acts as a pointed-end nucleator and elongation regulator in muscle.

#### Severing and depolymerization

- **ADF/cofilin** binds cooperatively along ADP-F-actin, increasing filament twist (by about 5° per subunit) and shortening the helical half-pitch by roughly 25%. Severing occurs preferentially at boundaries between cofilin-decorated and bare filament segments, producing new ends. It also accelerates pointed-end depolymerization.
- **Regulation of cofilin:** LIM kinase (LIMK) and TESK phosphorylate Ser3 and inactivate it; Slingshot phosphatases reactivate it. PIP₂ binding and pH also modulate activity.
- **Aip1, coronin, twinfilin, and GMF/GMFγ** cooperate with cofilin to disassemble networks and debranch.

#### Crosslinkers and bundlers

| Protein | Geometry | Typical structure |
| --- | --- | --- |
| Fascin | Tight parallel bundles (about 8–9 nm spacing) | Filopodia |
| Fimbrin/plastin | Tight, parallel/mixed bundles | Microvilli, stereocilia, actin patches |
| α-Actinin | Antiparallel bundles with wider spacing (about 35–40 nm) | Stress fibers, Z-discs |
| Filamin | Flexible V-shaped dimers; orthogonal networks | Cortex, lamellipodium |
| Spectrin | Tetrameric crosslinker | Membrane skeleton |
| Espin, villin | Bundles | Stereocilia, microvilli |

#### Stabilizers, regulators, motors, and membrane linkers

- **Tropomyosin** coats filaments, regulates myosin and cofilin access, and defines distinct actin populations.
- **Myosins** (for example non-muscle myosin II) generate contractile force on filaments.
- **Membrane linkers** include ERM proteins (ezrin, radixin, moesin), talin, vinculin, and α-catenin, which couple filaments to the plasma membrane and adhesion complexes.

---

### Dendritic Nucleation Model

The dendritic nucleation (dendritic nucleation/array-treadmilling) model explains steady protrusion of the lamellipodium. A refresher on the central components: the Arp2/3 complex is a seven-subunit nucleator that creates branched filaments from the side of an existing filament, and capping protein terminates barbed-end growth.

```mermaid
flowchart TD
    A["Extracellular cue activates receptor"] --> B["Rac1 / Cdc42 loaded with GTP"]
    B --> C["NPF activation (WAVE complex or N-WASP)"]
    C --> D["Arp2/3 binds mother filament side and nucleates a 70 degree branch"]
    D --> E["Barbed ends elongate with profilin-ATP-actin"]
    E --> F["Capping protein terminates growth"]
    F --> G["ATP hydrolysis and Pi release age the network"]
    G --> H["ADF/cofilin severs and depolymerizes ADP-actin"]
    H --> I["Profilin and CAP recharge ADP-G-actin to ATP-G-actin"]
    I --> E
```

The cycle is self-reinforcing at the leading edge. Newly nucleated branches push the membrane forward, older regions disassemble toward the cell body, and recharged monomers recirculate to the front.

---

### Force Generation and Motility

#### Brownian ratchet

A growing filament tip can add subunits only when thermal fluctuations of the barrier (membrane) or filament open a gap of about one subunit length. A simplified force-dependent elongation rate is

$$v(F) = \delta\left(k_{on}[G]\,e^{-F\delta/k_BT} - k_{off}\right)$$

where $\delta$ is the effective length gained per subunit addition along the force axis, $F$ is the opposing load, and $k_BT \approx 4.1$ pN·nm at physiological temperature. Setting $v = 0$ gives the stall force:

$$F_s = \frac{k_BT}{\delta}\ln\frac{k_{on}[G]}{k_{off}}$$

**Example**

For $[G] = 2$ µM, $k_{on} = 11.6$ µM⁻¹ s⁻¹, $k_{off} = 1.4$ s⁻¹, and $\delta = 2.7$ nm:

$$F_s = \frac{4.1}{2.7}\ln\frac{23.2}{1.4} \approx 1.52 \times 2.81 \approx 4.3\ \text{pN}$$

This is a theoretical upper bound for one filament in an idealized model. Real stall forces depend on filament angle, geometry, and elastic or tethered mechanisms, so treat the number as an estimate. Networks of many filaments sum their contributions, and Arp2/3 networks have been shown to adapt branch density to load.

#### Cellular motility mechanisms

- **Lamellipodia:** sheet-like protrusions with branched Arp2/3 networks at the leading edge. Retrograde flow (rearward movement of the network, typically tens of nm s⁻¹) is driven by polymerization against the membrane and by myosin II contractility.
- **Filopodia:** finger-like protrusions with parallel fascin-bundled filaments. Two models are discussed: convergent elongation (Arp2/3-derived filaments converge and are bundled) and tip nucleation (formin-driven filaments elongate directly).
- **Molecular clutch:** transient coupling of retrograde-flowing actin to adhesion receptors (for example integrins via talin and vinculin) converts rearward flow into forward protrusion and traction.
- **Comet tails:** pathogens such as *Listeria* use surface proteins (ActA) that recruit and activate Arp2/3, creating actin tails that propel bacteria at speeds on the order of 0.1 µm s⁻¹.
- **Cell body translocation and rear retraction:** driven by actomyosin contractility, stress fibers, and adhesion disassembly.

---

### Signaling Control of Actin Dynamics

Rho-family GTPases are small GTPases that cycle between an active GTP-bound state and an inactive GDP-bound state, regulated by GEFs (activators) and GAPs (inactivators). Three members organize most actin structures.

```mermaid
flowchart LR
    Rac["Rac1-GTP"] --> WAVE["WAVE complex"] --> Arp["Arp2/3 branching"] --> Lamelli["Lamellipodia"]
    Cdc["Cdc42-GTP"] --> NW["N-WASP"] --> Arp
    Cdc --> Fil["Formins / Ena-VASP / fascin"] --> Filo["Filopodia"]
    Rho["RhoA-GTP"] --> mDia["mDia formin"] --> SF["Stress fibers"]
    Rho --> ROCK["ROCK"] --> MLC["Myosin II activation"] --> SF
    ROCK --> LIMK["LIM kinase"] --> Cof["Cofilin Ser3 phosphorylation (inactive)"]
    Rac --> PAK["PAK"] --> LIMK
```

Other major regulatory inputs:

- **PIP₂ and phosphoinositide signaling:** PIP₂ recruits and modulates N-WASP, profilin, gelsolin, cofilin, and ERM proteins, linking membrane lipid state to actin assembly.
- **Ca²⁺:** activates gelsolin and influences other severing and bundling proteins.
- **Mechanical inputs:** tension and substrate stiffness feed back on formin activity, adhesion maturation, and cofilin binding through mechanosensitive pathways.

---

### Cellular Actin Structures

| Structure | Organization | Key ABPs | Function |
| --- | --- | --- | --- |
| Lamellipodium | Branched dendritic network | Arp2/3, WAVE, capping protein, cofilin | Protrusion, migration |
| Filopodium | Parallel bundle | Fascin, formins, Ena/VASP | Sensing, guidance |
| Stress fibers | Contractile antiparallel bundles | α-Actinin, myosin II, mDia, tropomyosin | Adhesion, contractility |
| Cortex | Crosslinked meshwork under membrane | Filamin, spectrin, ERM, myosin II | Cell shape, mechanics |
| Contractile ring | Circumferential actomyosin | Formins (for example mDia2), myosin II, anillin | Cytokinesis |
| Microvilli/stereocilia | Highly ordered parallel bundles | Fimbrin/plastin, villin, espin | Absorption, mechanosensation |
| Muscle thin filament | Regular filaments, fixed length | Tropomyosin, troponin, nebulin, CapZ, tropomodulin | Contraction |
| Endocytic site/phagocytic cup | Arp2/3-based branched networks | N-WASP, WASH, WIP, cortactin | Membrane remodeling |
| Podosomes/invadopodia | Core of branched actin with ring | Arp2/3, cortactin, WASP | Matrix degradation, invasion |

---

### Pharmacological and Genetic Tools

| Reagent | Target/effect | Notes |
| --- | --- | --- |
| Phalloidin | Binds between subunits, stabilizes F-actin | Fluorescent conjugates stain fixed, permeabilized cells; not cell-permeant in live cells |
| Jasplakinolide | Stabilizes F-actin and promotes nucleation | Cell-permeant; can distort native dynamics |
| Cytochalasin D | Caps barbed ends | Cell-permeant; blocks barbed-end elongation |
| Latrunculin A/B | Binds ATP-G-actin and sequesters monomers | Cell-permeant; depletes polymer by blocking assembly |
| CK-666 / CK-869 | Inhibit Arp2/3 complex | Efficacy varies with species and Arp2/3 isoform composition |
| SMIFH2 | Inhibits formin FH2 activity | Reported off-target effects (for example on myosins); interpret with controls |
| Lifeact, F-tractin | Live-cell F-actin probes | Can perturb dynamics at high expression |
| SiR-actin | Live-cell probe based on jasplakinolide | Can perturb actin at higher concentrations |
| Blebbistatin | Inhibits myosin II ATPase | Used to separate polymerization from contractility |

Always titrate inhibitors, since effects are dose- and cell-type-dependent, and verify specificity with orthogonal approaches (genetic knockdown or knockout, rescue).

---

### Experimental Methods

#### Pyrene-actin assembly assay

Pyrene-labeled actin (labeled at Cys374) shows roughly a 20-fold increase in fluorescence on incorporation into filaments, enabling bulk kinetics measurements.

1. Prepare G-actin in G-buffer (for example 2 mM Tris-HCl pH 8.0, 0.2 mM ATP, 0.2 mM CaCl₂, 0.5 mM DTT) and clarify by high-speed ultracentrifugation (for example about 100,000 × g, 30–60 min, 4 °C) to remove aggregates.
2. Mix unlabeled actin with 5–10% pyrene-labeled actin.
3. Exchange Ca²⁺ for Mg²⁺ by adding about 50 µM MgCl₂ and 0.2 mM EGTA for about 2 min.
4. Initiate polymerization with 10× KMEI (500 mM KCl, 10 mM MgCl₂, 10 mM EGTA, 100 mM imidazole pH 7.0), giving final concentrations of about 50 mM KCl, 1 mM MgCl₂, 1 mM EGTA, and 10 mM imidazole.
5. Record fluorescence (excitation about 365 nm, emission about 407 nm).
6. Analyze lag, maximum slope, and half-time. The number concentration of filament ends can be estimated from the maximum polymerization rate:

$$N_{ends} \approx \frac{(dP/dt)_{max}}{k_+[G]_{50\%} - k_-}$$

where $[G]_{50\%}$ is the free monomer concentration at half-maximal polymerization. This is an approximation that treats all elongation as occurring at barbed ends.

#### Other core techniques

- **TIRF microscopy of single filaments:** directly measures elongation, capping, severing, and branching events.
- **High-speed co-sedimentation:** F-actin pellets in ultracentrifugation, so binding of ABPs to filaments and critical concentration can be measured.
- **Low-speed sedimentation:** distinguishes bundled/crosslinked actin from single filaments.
- **DNase I inhibition and fluorescence anisotropy assays:** quantify G-actin pools.
- **Cryo-EM:** resolves F-actin structure in different nucleotide states and with bound ABPs.
- **FRAP and speckle microscopy:** measure turnover and retrograde flow in living cells.
- **Super-resolution and expansion microscopy:** reveal nanoscale filament organization.

---

### Computational Example

A minimal ODE model of bulk assembly: nucleation by a trimer-sized nucleus and barbed-end elongation/dissociation. Parameters are illustrative, and the model omits pointed ends, ATP hydrolysis, fragmentation, and annealing.

```python
import numpy as np
from scipy.integrate import solve_ivp

k_plus  = 11.6    # µM^-1 s^-1, barbed-end association (ATP-actin)
k_minus = 1.4     # s^-1, barbed-end dissociation
k_nuc   = 1.0e-7  # µM^-2 s^-1, effective nucleation constant (hypothetical)
n_nuc   = 3       # nucleus size
C_total = 5.0     # µM total actin

def rhs(t, y):
    G, N = y                              # free monomer (µM), filament concentration (µM)
    nucleation = k_nuc * G**n_nuc         # µM filaments / s
    elongation = (k_plus * G - k_minus) * N
    dN = nucleation
    dG = -n_nuc * nucleation - elongation
    return [dG, dN]

t_eval = np.linspace(0, 3000, 3001)
sol = solve_ivp(rhs, (0, 3000), [C_total, 0.0], method="LSODA",
                t_eval=t_eval, rtol=1e-8, atol=1e-12)

G, N = sol.y
P = C_total - G                           # polymerized actin (µM)
Cc = k_minus / k_plus
half = np.argmax(P >= 0.5 * (C_total - Cc))
print(f"Cc = {Cc:.3f} uM; t_half ~ {sol.t[half]:.0f} s; final polymer ~ {P[-1]:.2f} uM")
```

**Output**

The exact printed numbers depend on the solver, but the qualitative behavior is a sigmoidal polymer curve (lag, rapid growth, plateau) that plateaus at about $C_{total} - C_c \approx 4.88$ µM, with $C_c \approx 0.12$ µM. With these hypothetical parameters the half-time is expected to be on the order of 1–2 minutes. Increasing `k_nuc` shortens the lag, and adding a barbed-end capper (modeled by reducing the number of active ends) lowers the polymerization rate.

---

### Pathology and Clinical Relevance

- **Skeletal muscle disease:** mutations in *ACTA1* cause nemaline myopathy and other congenital myopathies; *ACTC1* mutations are linked to cardiomyopathies.
- **Wiskott–Aldrich syndrome:** loss of WASP impairs hematopoietic cell actin dynamics, causing immunodeficiency and thrombocytopenia.
- **Hearing loss:** mutations in *ACTG1* and stereocilia-bundling genes (for example espin) disrupt cochlear hair-cell stereocilia.
- **Cancer invasion:** dysregulated Rho GTPase signaling, Arp2/3, cortactin, and fascin contribute to invasive migration and invadopodia formation.
- **Pathogens:** *Listeria*, *Shigella*, and vaccinia virus hijack Arp2/3 or formins for intracellular motility. Some toxins (for example C2 toxin ADP-ribosylation of actin, and MARTX toxins that crosslink actin) disrupt the cytoskeleton.

---

### Common Pitfalls

- Treadmilling is not dynamic instability. Actin filaments exhibit treadmilling and stochastic severing, not catastrophe/rescue switching.
- There is not one single critical concentration. It differs by nucleotide state, end, ionic conditions, and ABP presence.
- The barbed end is the "fast" end, not necessarily the only end that grows. Both ends can add or lose subunits depending on monomer concentration.
- Phalloidin does not penetrate live cells, so use fixed/permeabilized samples or live-cell probes instead.
- Actin probes and inhibitors (Lifeact, jasplakinolide-based dyes, SMIFH2, CK-666) can perturb dynamics or have off-target effects; include appropriate controls.
- In vitro kinetic constants vary with buffer, temperature, Mg²⁺/Ca²⁺ state, and labeling, so quantitative comparisons across studies should be made cautiously.

**Conclusion**

Actin filament dynamics arise from the interplay of intrinsic polymer biophysics (polar assembly, nucleotide hydrolysis, treadmilling, critical concentrations) and extensive cellular regulation (nucleators, capping, severing, crosslinking, and Rho GTPase/phosphoinositide signaling). This combination lets cells build diverse, rapidly remodeled architectures, such as branched lamellipodial networks, parallel filopodial bundles, and contractile stress fibers, from a single protein. Understanding these dynamics is essential for explaining cell migration, morphogenesis, muscle function, and numerous disease mechanisms.

**Related Topics**

- Arp2/3 complex structure and activation by WASP/WAVE family NPFs
- Formin mechanisms and processive elongation
- Cofilin-mediated severing and cooperative binding mechanics
- Actomyosin contractility and non-muscle myosin II
- Muscle thin filament regulation (tropomyosin, troponin, nebulin)
- Rho GTPase signaling networks (GEFs, GAPs, GDIs)
- Focal adhesions and the molecular clutch
- Cell migration modes (mesenchymal, amoeboid, collective)
- Cytokinesis and the contractile ring
- Cryo-EM structural biology of F-actin and ABP complexes
- Microtubule and intermediate filament crosstalk with actin
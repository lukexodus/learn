## Motor Proteins


Motor proteins are enzymes that convert chemical energy, principally from ATP hydrolysis, into directed mechanical work along cytoskeletal filaments or nucleic acid tracks. In the cytoskeletal context, three superfamilies dominate: **myosins** (which move on actin filaments), **kinesins** (which move on microtubules, mostly toward plus ends), and **dyneins** (which move on microtubules toward minus ends). They power muscle contraction, vesicle and organelle transport, mitotic spindle assembly and chromosome segregation, ciliary and flagellar beating, cytokinesis, cell migration, and tissue morphogenesis. Each superfamily has a conserved catalytic "motor domain" coupled to a mechanical element (lever arm, neck linker, or linker domain) and to variable tail domains that specify cargo, oligomerization, and regulation.

**Key Points**

- Motors are **nucleotide-driven, track-bound mechanochemical enzymes**. A cycle of ATP binding, hydrolysis, product release, and track-affinity changes produces a discrete step.
- **Myosins** (about 12 or more classes in humans, with 38 or more genes) use a lever-arm swing. **Kinesins** (about 45 genes in humans, grouped into 14 families) use a neck-linker docking mechanism. **Dyneins** (AAA+ ATPases with a heavy chain of about 500 kDa) use a linker swing driven by an AAA+ ring.
- Most transport motors are **processive** (take many steps per encounter with the track), whereas muscle myosin II is **non-processive** and works in ensembles.
- Key performance metrics are **step size, stall force, velocity, run length, duty ratio, and ATPase rate**. Typical stall forces are a few piconewtons (pN) per motor.
- Motor activity is controlled by **autoinhibition, adaptors and cargo binding, phosphorylation, Ca²⁺, and regulatory light chains**.
- Teams of motors (including opposite-polarity teams) coordinate cargo movement, a behavior often described as a "tug-of-war" or coordinated regulation.
- Motor mutations cause diseases including cardiomyopathies, deafness, neurodegeneration, ciliopathies, and developmental disorders.

---

### General Principles of Motor Mechanochemistry

#### Core functional elements

| Element | Role | Examples |
| --- | --- | --- |
| Catalytic (motor) domain | Binds and hydrolyzes ATP; contacts the track | Myosin head, kinesin head, dynein AAA+ ring |
| Mechanical amplifier | Converts small nucleotide-dependent changes into large displacements | Myosin lever arm (converter plus light-chain-binding neck), kinesin neck linker, dynein linker |
| Track-binding interface | Nucleotide-state-dependent affinity for filament | Actin-binding cleft of myosin; microtubule-binding domain (MTBD) of kinesin and dynein |
| Tail / cargo-binding domain | Oligomerization, regulation, cargo or adaptor binding | Coiled-coil tails, light chains, adaptors |

#### Quantitative descriptors

- **Step size (d):** displacement per mechanochemical cycle (for example about 8 nm for kinesin-1, about 36 nm for myosin V, variable 8 to 32 nm for dynein).
- **Velocity (v):** $v = d \cdot k_{cat}$ for a motor taking one step per ATP, where $k_{cat}$ is the steady-state ATPase rate per head (in s⁻¹).
- **Duty ratio (r):** the fraction of the ATPase cycle during which a head is strongly bound to the track:

$$r = \frac{t_{bound}}{t_{cycle}}$$

- **Processivity and run length:** a motor with $N$ heads or head pairs working in a hand-over-hand manner must keep at least one head bound at all times. For an ensemble of independent non-processive heads, the minimum number needed for continuous movement is roughly $N \approx 1/r$.
- **Run length (L):** the mean distance traveled before detachment, $L = v / k_{off}$, where $k_{off}$ is the detachment rate. Kinesin-1 typically has run lengths of about 1 µm, and myosin V of about 1 to 2 µm.
- **Stall force (F_s):** the load at which net movement ceases. Thermodynamic efficiency can be estimated by comparing mechanical work to free energy of ATP hydrolysis:

$$\eta = \frac{F \cdot d}{\Delta G_{ATP}}$$

with $\Delta G_{ATP} \approx 80$ to $100$ pN·nm per ATP under physiological conditions.

**Example**

Kinesin-1 steps $d = 8$ nm per ATP. At a stall force $F_s \approx 6$ pN, the work per step is $6 \times 8 = 48$ pN·nm. Using $\Delta G_{ATP} \approx 90$ pN·nm gives

$$\eta \approx \frac{48}{90} \approx 0.53$$

which suggests efficiency at stall on the order of 50% under these assumptions. Reported efficiencies depend on the stall-force definition, ATP concentration, and the value taken for the free energy of hydrolysis, so treat this as an estimate.

#### Brownian ratchet and power stroke viewpoints

Two limiting conceptual models describe motor stepping:

- **Power stroke:** a nucleotide-dependent conformational change in a mechanical element directly drives displacement (classical picture for myosin lever-arm swing and the dynein linker swing).
- **Biased diffusion (Brownian ratchet):** thermal motion explores positions, and nucleotide-dependent binding energetics rectify the motion in one direction. Real motors combine elements of both. [Inference] The relative weighting of power stroke versus diffusive search differs between motor families and is still debated for some motors.

---

### Myosin Superfamily

#### Structure

A typical myosin has three regions:

- **Motor (head) domain:** contains the ATP-binding pocket (with switch I, switch II, and P-loop motifs, related to small G-protein and kinesin folds), the actin-binding interface, and the converter.
- **Neck (lever arm) domain:** an α-helix stabilized by bound **essential and regulatory light chains** (or calmodulin in unconventional myosins). Longer lever arms (more IQ motifs) generally yield longer steps.
- **Tail domain:** variable. In class II myosins, the tail forms a coiled coil that assembles into bipolar thick filaments. Other classes have tails with cargo-binding domains such as FERM, MyTH4, and PH.

#### Classes and functions

| Myosin class | Examples | Direction on actin | Main functions |
| --- | --- | --- | --- |
| II | Skeletal, cardiac, smooth muscle myosin II; non-muscle myosin IIA, IIB, IIC | Plus (barbed) end (toward the + end) | Muscle contraction, stress fibers, cytokinetic ring, cortical tension |
| I | Myo1a–h | Plus end (most) | Membrane–cortex linkage, endocytosis, membrane tension |
| V | Myo5a, 5b, 5c | Plus end | Organelle and vesicle transport, melanosome transport, recycling endosomes |
| VI | Myo6 | **Minus (pointed) end** | Endocytosis, stereocilia maintenance, Golgi morphology |
| VII | Myo7a | Plus end | Stereocilia, melanosomes |
| X | Myo10 | Plus end | Filopodia formation and transport |
| XV | Myo15 | Plus end | Stereocilia elongation |
| XVIII | Myo18 | Uncertain; reported low or no motor activity in some forms | Golgi and cytoskeletal scaffolding |

Myosin VI is the main exception to plus-end movement among well-characterized myosins, because of a unique insert and a repositioned lever arm that reverse the direction of the swing.

#### The actomyosin cross-bridge cycle (myosin II)

```mermaid
flowchart TD
    A["Rigor: myosin (no nucleotide) strongly bound to actin"] -->|"ATP binds"| B["Myosin-ATP: low affinity, detaches from actin"]
    B -->|"ATP hydrolysis (cocking of lever arm)"| C["Myosin-ADP-Pi: weakly bound or detached, primed"]
    C -->|"Rebinding to actin"| D["Actin-myosin-ADP-Pi: weak to strong transition"]
    D -->|"Pi release: power stroke"| E["Actin-myosin-ADP: strongly bound, lever arm swings"]
    E -->|"ADP release"| A
```

Key features:

1. **ATP binding** to the nucleotide pocket rapidly dissociates myosin from actin.
2. **Hydrolysis** to ADP·Pi recocks the lever arm into the pre-power-stroke position.
3. **Rebinding** to actin accelerates **Pi release**, which is coupled to the **power stroke** (lever-arm rotation producing about 5 to 10 nm of displacement in muscle myosin II).
4. **ADP release** (the often rate-limiting step in slow, high-duty-ratio myosins) leaves the head in the rigor state until ATP binds again.

Muscle myosin II has a **low duty ratio** (about 0.05), so many heads act in parallel in a thick filament. Myosin V has a high duty ratio (about 0.5 or higher), enabling processive hand-over-hand movement with a step close to the 36 nm helical pitch of actin.

#### Muscle contraction (sliding filament model)

In sarcomeres, thick filaments (myosin II, bipolar, with heads projecting from the tail-assembled backbone) interdigitate with thin filaments (actin, tropomyosin, troponin) anchored at Z-discs. Heads pull thin filaments toward the sarcomere center (M-line), shortening the sarcomere without shortening either filament type.

- **Excitation–contraction coupling:** Action potentials trigger Ca²⁺ release from the sarcoplasmic reticulum (via ryanodine receptors).
- **Thin filament regulation (striated muscle):** Ca²⁺ binds **troponin C**, shifting tropomyosin on the actin filament and exposing myosin-binding sites. This is the steric/"three-state" blocking model (blocked, closed, open).
- **Smooth muscle and non-muscle regulation:** Ca²⁺–calmodulin activates **myosin light chain kinase (MLCK)**, which phosphorylates the regulatory light chain (Ser19) and activates myosin II. **Myosin light chain phosphatase (MLCP)**, inhibited by Rho-kinase (ROCK), reverses it.
- **Force–velocity relationship:** the Hill equation describes the hyperbolic decline of shortening velocity with load:

$$(F + a)(v + b) = (F_0 + a)\,b$$

where $F_0$ is isometric force, $v$ is shortening velocity, and $a$ and $b$ are empirical constants.

**Example**

Take $F_0 = 1$ (normalized), $a = 0.25$, $b = 0.25$ (in units where maximal velocity is $v_{max} = b F_0 / a = 1$). At $F = 0.5$:

$$v = \frac{(F_0 + a)\,b}{F + a} - b = \frac{1.25 \times 0.25}{0.75} - 0.25 \approx 0.167$$

So at half-maximal load the velocity is about 17% of $v_{max}$, illustrating the strongly nonlinear force–velocity curve of muscle. The constants $a$ and $b$ vary by muscle type and temperature.

#### Myosin V: a model processive motor

Myosin V has two heads, each with a long lever arm (six IQ motifs binding calmodulin), joined by a coiled-coil tail. It walks hand-over-hand along actin with a step of about 36 nm. Gating (strain-dependent kinetics between the two heads) keeps the leading head from releasing ADP until the trailing head detaches, which maintains processivity. Tail-domain binding of the globular tail to the head autoinhibits the motor, and cargo adaptors (for example melanophilin and Rab27a for melanosomes) relieve this inhibition.

---

### Kinesin Superfamily

#### Structure and families

Kinesins share a conserved ~350-residue **motor domain** with a P-loop nucleotide-binding site and microtubule-binding interface. Domain organization depends on family:

- **N-terminal motors** (kinesin-1, -2, -3, -4, -5, -6, -7, -8, -10 and others) generally move toward the **plus end**.
- **Internal motor domain** (kinesin-13) members depolymerize microtubules and do not move directionally in the classical sense.
- **C-terminal motors** (kinesin-14) generally move toward the **minus end**.

| Family | Representative members | Direction | Functions |
| --- | --- | --- | --- |
| Kinesin-1 | KIF5A/B/C (conventional kinesin heavy chain) with kinesin light chains (KLC) | Plus | Axonal transport of vesicles, mitochondria, mRNP granules |
| Kinesin-2 | KIF3A/B/KAP (heterotrimeric), KIF17 | Plus | Intraflagellar transport (IFT), melanosome dispersal |
| Kinesin-3 | KIF1A, KIF1B, KIF13 | Plus | Fast synaptic vesicle precursor transport; superprocessive when dimerized |
| Kinesin-4 | KIF4, KIF21 | Plus | Chromosome arm positioning, midzone length control |
| Kinesin-5 | Eg5 (KIF11) | Plus | Antiparallel microtubule sliding in spindle |
| Kinesin-6 | MKLP1, MKLP2 | Plus | Cytokinesis (centralspindlin) |
| Kinesin-7 | CENP-E | Plus | Kinetochore capture and chromosome congression |
| Kinesin-8 | KIF18A, Kip3 | Plus | Length-dependent microtubule depolymerization |
| Kinesin-13 | MCAK (KIF2C), KIF2A | Non-directional | Microtubule depolymerization at ends |
| Kinesin-14 | KIFC1 (HSET), Ncd | Minus | Spindle pole focusing, microtubule crosslinking |

#### Kinesin-1 stepping mechanism

Kinesin-1 is a homodimer in which each motor domain is joined to a coiled-coil stalk by a short **neck linker** (about 14 residues).

```mermaid
flowchart TD
    A["Both heads bound: trailing head ADP-free, leading head ADP-bound? (one-head-bound waiting state: ATP-free head on microtubule)"] -->|"ATP binds to microtubule-bound head"| B["Neck linker docks along motor core, throws partner head forward ~16 nm"]
    B --> C["Tethered head binds next tubulin site ahead, releases ADP"]
    C --> D["Trailing head hydrolyzes ATP and releases Pi, detaches"]
    D --> A
```

A simplified description of the cycle (details vary between models and experiments):

1. A head in the **nucleotide-free (or apo)** state is strongly bound to the microtubule. The partner head is bound to ADP and weakly associated with the track or detached.
2. **ATP binding** to the microtubule-attached head causes the **neck linker to dock** onto its own motor domain. This swings the partner head forward by about 16 nm toward the next binding site.
3. The forward head binds the microtubule and **releases ADP**, which returns the pair to a two-heads-bound intermediate.
4. The rear head hydrolyzes ATP, releases phosphate, and detaches. Its detachment resets the cycle.

Net effect: the dimer advances 8 nm per ATP, with each head alternating between lead and trail positions (**hand-over-hand**). Single-molecule experiments report that kinesin-1 takes about 100 steps per encounter on average at saturating ATP, giving a run length of about 0.8 to 1 µm.

**Example**

With $k_{cat} \approx 100\ \text{s}^{-1}$ (about 100 steps per second per dimer) and $d = 8$ nm:

$$v = d \cdot k_{cat} = 8\ \text{nm} \times 100\ \text{s}^{-1} = 800\ \text{nm s}^{-1} = 0.8\ \mu\text{m s}^{-1}$$

This matches typical kinesin-1 gliding speeds in vitro (about 0.5 to 1 µm s⁻¹ at saturating ATP and room temperature to 25 °C, depending on conditions).

Under load, the motor's velocity falls approximately linearly with force until stall, and kinesin-1 backsteps rarely below stall, although backsteps and detachment increase near stall. A simple load-dependent model of the forward stepping rate is

$$k(F) = k_0 \exp\left(-\frac{F \delta}{k_B T}\right)$$

where $\delta$ is a characteristic distance (the position of the load-sensitive transition state), $k_B T \approx 4.1$ pN·nm, and $k_0$ is the unloaded rate. This is a Bell-type phenomenological description. Real kinesin shows a more complex, nonlinear force dependence.

```python
import numpy as np

def velocity(F, k0=100.0, d=8.0, delta=3.0, kBT=4.1):
    """
    Bell-type load-dependent stepping rate.
    F in pN, d and delta in nm, k0 in 1/s -> velocity in nm/s.
    """
    return d * k0 * np.exp(-F * delta / kBT)

for F in (0, 1, 2, 4, 6):
    print(f"F = {F} pN -> v ~ {velocity(F):.0f} nm/s")
```

**Output**



```
F = 0 pN -> v ~ 800 nm/s
F = 1 pN -> v ~ 385 nm/s
F = 2 pN -> v ~ 185 nm/s
F = 4 pN -> v ~ 43 nm/s
F = 6 pN -> v ~ 10 nm/s
```

This toy model never reaches exactly zero velocity and does not include backstepping or detachment, so it should be used only as an illustration. Real kinesin-1 stalls near 5 to 7 pN.

#### Regulation of kinesins

- **Autoinhibition:** in kinesin-1, the C-terminal tail folds back to bind the motor domains, and the KLC further stabilizes the folded conformation. Cargo adaptors (for example JIP1, JIP3, and TRAK/Milton for mitochondria) and MAPs relieve inhibition.
- **MAP-based regulation:** tau, MAP7, and doublecortin differentially affect kinesin-1 and kinesin-3 landing and motility. Tau acts as a roadblock for kinesin-1 under many conditions, while MAP7 recruits and promotes kinesin-1.
- **Tubulin code:** tyrosination, detyrosination, acetylation, and polyglutamylation of the microtubule lattice modulate motor selectivity and processivity.
- **Phosphorylation:** kinases (for example CDK1, Aurora, JNK, and others) alter motor binding or cargo release.

#### Specialized kinesin mechanisms

- **Kinesin-5 (Eg5):** a homotetramer with two pairs of motor domains at opposite ends of a bipolar minifilament, able to crosslink and slide antiparallel microtubules apart.
- **Kinesin-8 and kinesin-13:** act as length-regulating depolymerases at plus ends. MCAK uses ATP to peel protofilaments and promote catastrophe.
- **Kinesin-14 (Ncd/HSET):** moves toward the minus end through a neck-based power stroke, focusing spindle poles.
- **Kinesin-3 (KIF1A):** a monomer that dimerizes upon cargo binding and can be highly processive. Its lysine-rich "K-loop" enhances electrostatic interactions with the microtubule and supports rapid reattachment.

---

### Dynein Family

#### Structure

Cytoplasmic dynein-1 is a large complex (about 1.4 MDa for the full complex) containing:

- Two **heavy chains** (DYNC1H1, about 530 kDa each), each with an N-terminal tail for dimerization and light/intermediate chain binding, a **linker**, a six-membered **AAA+ ring** (AAA1 to AAA6) that hydrolyzes ATP, a **coiled-coil stalk** ending in the **microtubule-binding domain (MTBD)**, and a **buttress/strut**.
- **Intermediate chains** (DYNC1I), **light intermediate chains** (DYNC1LI), and **light chains** (LC8, Tctex, roadblock).
- Requirement for the multi-subunit cofactor **dynactin** (including the Arp1 mini-filament and p150<sup>Glued</sup>) and a **cargo adaptor** (BICD2, HOOK3, NINL, TRAK1/2, Spindly, and others) for activation into a fast, processive complex.

**Axonemal dyneins** (outer and inner arm dyneins) power ciliary and flagellar beating. **Cytoplasmic dynein-2** drives retrograde intraflagellar transport.

#### Mechanism

ATP hydrolysis at AAA1 is the principal driver. Nucleotide-dependent changes in the AAA+ ring propagate to the linker (swinging between straight and bent conformations, a power stroke of about 10 to 15 nm) and, through the stalk, to MTBD affinity (high versus low). A "registry" shift in the coiled-coil stalk toggles the MTBD between high and low affinity states.

Dynein's stepping is variable: 8 nm steps dominate at high load, whereas at low load steps of 16, 24, and 32 nm occur and the motor can step sideways and backward. Under physiological conditions, dynein, dynactin, and an adaptor (the "activated dynein–dynactin–adaptor" complex, often with two dynein dimers) show processive movement with velocities near 1 µm s⁻¹ in vitro. Stall force per dynein dimer is typically about 1 to 7 pN depending on the system, with multi-motor complexes generating greater forces.

**Example**

For a team of $N$ dyneins sharing load equally, the approximate stall force of the team is $F_{team} \approx N F_s$ if motors do not interfere. With $F_s \approx 1.5$ pN per dynein and $N = 4$, $F_{team} \approx 6$ pN. This is an idealization, since real teams show sublinear force summation due to unequal load sharing and detachment kinetics.

#### Regulatory factors

- **Lis1:** binds the AAA+ ring, stabilizing a "phi" autoinhibited conformation under some conditions, and promotes assembly of the active complex. Its precise mechanism is an active research topic.
- **NudE/NudEL:** adaptors that link Lis1 to dynein.
- **Cargo adaptors:** activate the dynein–dynactin complex by recruiting two dyneins and aligning them for fast, unidirectional motility.
- **Dynein in mitosis:** pulls on astral microtubules via cortical NuMA–LGN–Gαi, helps focus spindle poles, and transports checkpoint proteins away from kinetochores ("stripping").

---

### Comparative Summary of Motor Properties

| Property | Myosin II (muscle) | Myosin V | Kinesin-1 | Kinesin-3 (KIF1A) | Cytoplasmic dynein |
| --- | --- | --- | --- | --- | --- |
| Track | Actin | Actin | Microtubule | Microtubule | Microtubule |
| Direction | Plus end of actin | Plus end of actin | Plus end of MT | Plus end of MT | Minus end of MT |
| Step size | about 5–10 nm (power stroke) | about 36 nm | 8 nm | about 8 nm | 8–32 nm (variable) |
| Duty ratio | low (about 0.05) | high (≥ 0.5) | high (about 0.5 to 0.9) | high | variable; high when activated |
| Processive | No | Yes | Yes | Yes (dimeric/clustered) | Yes (with dynactin + adaptor) |
| Stall force (approx.) | about 3–4 pN per head | about 2–3 pN | about 5–7 pN | about 3–6 pN | about 1–7 pN |
| Velocity (approx., in vitro) | 1–10 µm s⁻¹ (gliding, varies by isoform) | about 0.3–0.5 µm s⁻¹ | about 0.5–1 µm s⁻¹ | up to about 1–2 µm s⁻¹ | about 0.5–1.5 µm s⁻¹ (activated) |

All values are approximate, depend on temperature, buffer, ATP concentration, and the construct used, and should be taken as typical orders of magnitude rather than fixed constants.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img">
<rect width="820" height="400" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Motors on Cytoskeletal Tracks (svg_diagram)</text>
<text x="20" y="70" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Microtubule track</text>
<rect x="150" y="60" width="600" height="14" rx="7" fill="#4a7fc1" stroke="#333333" />
<text x="150" y="52" font-family="Arial, sans-serif" font-size="12" fill="#222222">Minus (−) end</text>
<text x="750" y="52" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Plus (+) end</text>
<circle cx="520" cy="112" r="14" fill="#e4a853" stroke="#333333" />
<circle cx="552" cy="112" r="14" fill="#e4a853" stroke="#333333" />
<line x1="522" y1="98" x2="522" y2="76" stroke="#333333" stroke-width="2" />
<line x1="550" y1="98" x2="550" y2="76" stroke="#333333" stroke-width="2" />
<line x1="536" y1="126" x2="536" y2="165" stroke="#333333" stroke-width="3" />
<rect x="516" y="165" width="40" height="22" rx="6" fill="#9ec5e8" stroke="#333333" />
<text x="536" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">cargo</text>
<text x="536" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Kinesin (to +)</text>
<line x1="580" y1="112" x2="660" y2="112" stroke="#222222" stroke-width="2" marker-end="url(#arrmo)" />
<circle cx="260" cy="112" r="16" fill="#c0504d" stroke="#333333" />
<circle cx="296" cy="112" r="16" fill="#c0504d" stroke="#333333" />
<line x1="262" y1="96" x2="262" y2="76" stroke="#333333" stroke-width="2" />
<line x1="294" y1="96" x2="294" y2="76" stroke="#333333" stroke-width="2" />
<line x1="278" y1="128" x2="278" y2="165" stroke="#333333" stroke-width="3" />
<rect x="258" y="165" width="40" height="22" rx="6" fill="#9ec5e8" stroke="#333333" />
<text x="278" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">cargo</text>
<text x="278" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Dynein (to −)</text>
<line x1="240" y1="112" x2="170" y2="112" stroke="#222222" stroke-width="2" marker-end="url(#arrmo)" />
<text x="20" y="270" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Actin track</text>
<rect x="150" y="260" width="600" height="10" rx="5" fill="#7a9a3a" stroke="#333333" />
<text x="150" y="252" font-family="Arial, sans-serif" font-size="12" fill="#222222">Pointed (−) end</text>
<text x="750" y="252" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Barbed (+) end</text>
<circle cx="480" cy="300" r="14" fill="#8064a2" stroke="#333333" />
<circle cx="520" cy="300" r="14" fill="#8064a2" stroke="#333333" />
<line x1="482" y1="286" x2="482" y2="272" stroke="#333333" stroke-width="2" />
<line x1="518" y1="286" x2="518" y2="272" stroke="#333333" stroke-width="2" />
<line x1="500" y1="314" x2="500" y2="350" stroke="#333333" stroke-width="3" />
<rect x="480" y="350" width="40" height="22" rx="6" fill="#9ec5e8" stroke="#333333" />
<text x="500" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">cargo</text>
<text x="500" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Myosin V (to +)</text>
<line x1="545" y1="300" x2="625" y2="300" stroke="#222222" stroke-width="2" marker-end="url(#arrmo)" />
<circle cx="300" cy="300" r="14" fill="#d98b3a" stroke="#333333" />
<circle cx="340" cy="300" r="14" fill="#d98b3a" stroke="#333333" />
<line x1="302" y1="286" x2="302" y2="272" stroke="#333333" stroke-width="2" />
<line x1="338" y1="286" x2="338" y2="272" stroke="#333333" stroke-width="2" />
<line x1="320" y1="314" x2="320" y2="350" stroke="#333333" stroke-width="3" />
<rect x="300" y="350" width="40" height="22" rx="6" fill="#9ec5e8" stroke="#333333" />
<text x="320" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">cargo</text>
<text x="320" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Myosin VI (to −)</text>
<line x1="280" y1="300" x2="200" y2="300" stroke="#222222" stroke-width="2" marker-end="url(#arrmo)" />
</svg>

---

### Cargo Transport and Coordination

#### Adaptors, scaffolds, and cargo linkage

Motors do not bind most cargoes directly. Instead, cargo membranes carry **small GTPases** (Rab, Arf/Arl) and **adaptor/scaffold proteins** that recruit and activate motors.

| Cargo | Motor(s) | Adaptor/regulator examples |
| --- | --- | --- |
| Synaptic vesicle precursors | Kinesin-3 (KIF1A) | Rab3, Arl8, liprins |
| Mitochondria | Kinesin-1, dynein, myosin XIX | Miro1/2 (Ca²⁺-sensing GTPases), TRAK1/2 (Milton) |
| Melanosomes | Kinesin-2, dynein, myosin Va | Rab27a, melanophilin |
| Endosomes and lysosomes | Kinesin-1, -3, dynein | Rab5, Rab7, RILP, FYCO1, BORC–Arl8 |
| Golgi-derived carriers | Kinesin-1, -3, KIF5, dynein, myosin II | Rab6, BICD2 |
| mRNP granules | Kinesin-1, dynein | Staufen, FMRP, Egalitarian |
| Viruses | Dynein, kinesin-1 | Direct capsid binding, adaptors |

#### Multi-motor and bidirectional transport

Most cargoes carry both plus-end and minus-end motors, and display bidirectional movement with frequent reversals. Competing models include:

- **Tug-of-war:** stochastic competition between opposing motor teams in which the stronger team dominates until detachment.
- **Coordination models:** regulators (for example scaffold proteins, Lis1, JIP1) switch one team on while inhibiting the other. [Inference] In living cells, both stochastic competition and active regulation likely contribute, and the relative importance varies by cargo.
- **Actin–microtubule handoff:** long-range microtubule transport delivers cargo to the periphery, where myosins (for example myosin V) take over for short-range actin-based delivery.

Collective force from $N$ identical motors sharing load has the simplified forms

$$F_{stall}^{team} = N F_s \qquad (\text{perfect load sharing})$$

though measured team forces are often lower.

---

### Other Cytoskeleton-Associated Motors and Related Concepts

- **Axonemal dyneins and ciliary beating:** sliding of adjacent outer-doublet microtubules powered by dynein arms is converted into bending by nexin links and radial spokes. Primary ciliary dyskinesia arises from defects in dynein arm components.
- **Bacterial flagellar motor:** not a cytoskeletal motor, but a rotary motor powered by ion gradients (proton or sodium motive force), with torque generated by stator units (MotA/MotB) acting on the rotor. It is included here as a contrast: rotary, ion-driven, and membrane-embedded rather than filament-walking.
- **F₁F₀-ATP synthase:** another rotary molecular machine, driven by proton flow, structurally unrelated to myosin, kinesin, and dynein.
- **Nucleic acid motors:** helicases, polymerases, and packaging motors are track-based nucleotide-driven machines that share the same general mechanochemical principles but work on DNA or RNA rather than cytoskeletal filaments.
- **Polymerization-driven force:** actin polymerization and microtubule depolymerization generate force without motors per se, and can cooperate with motors (for example kinetochore coupling).

---

### Experimental Methods

#### In vitro motility assays

- **Gliding (surface) assay:** motors are adsorbed on a coverslip and filaments glide over them. Velocity is measured from tracked filament movement.
- **Bead assay and optical trapping:** a motor-coated bead is held in a laser trap, and the displacement and force of single motors are measured with nanometer and sub-piconewton precision. Stall force and step size are determined directly.
- **Single-molecule TIRF:** fluorescently labeled motors on surface-immobilized microtubules or actin filaments, with measurements of landing rate, velocity, and run length from kymographs.
- **FIONA and MINFLUX-type localization:** nanometer tracking of single heads to resolve individual steps and hand-over-hand movement (FIONA: fluorescence imaging with one-nanometer accuracy).
- **ATPase assays:** malachite green or NADH-coupled (pyruvate kinase/lactate dehydrogenase) assays measure basal and track-activated ATPase rates, from which $k_{cat}$ and $K_{M,ATPase}$ are derived.
- **Cryo-EM:** structures of motor domains bound to microtubules or actin in defined nucleotide states, and of full dynein–dynactin–adaptor complexes.

**Example**

Run length from kymograph data: if a motor travels a total of 120 µm over 150 independent landing events (with detachment as the only termination), the mean run length is

$$\bar{L} = \frac{120}{150} = 0.8\ \mu\text{m}$$

In practice, run lengths are fit with an exponential (cumulative distribution), because the mean of a truncated distribution (limited by filament length) underestimates the true value.

```python
import numpy as np

def mean_run_length(run_lengths_um):
    """Maximum-likelihood estimate of the exponential mean run length."""
    return np.mean(run_lengths_um)

def run_length_cdf_fit(run_lengths_um):
    """
    Fit cumulative distribution 1 - exp(-x/L) by least squares in log space.
    Returns the characteristic run length L (µm).
    """
    x = np.sort(run_lengths_um)
    cdf = np.arange(1, len(x) + 1) / len(x)
    surv = 1.0 - cdf[:-1]                 # drop final point to avoid log(0)
    slope = np.polyfit(x[:-1], np.log(surv), 1)[0]
    return -1.0 / slope

rng = np.random.default_rng(1)
data = rng.exponential(scale=0.9, size=300)   # synthetic data, true L = 0.9 µm
print(f"mean = {mean_run_length(data):.2f} um; CDF-fit L = {run_length_cdf_fit(data):.2f} um")
```

**Output**



```
mean = 0.9 um; CDF-fit L = 0.9 um
```

Exact values vary with the random seed (typically within about 0.05 to 0.1 µm of the true value for n = 300).

#### Cellular approaches

- **Live-cell imaging of cargo trajectories** with single-particle tracking (kymographs, mean-squared displacement analysis).
- **Optogenetic and chemically induced recruitment** (for example rapamycin-induced dimerization) of motors to organelles to test sufficiency.
- **Knockout/knockdown, auxin-inducible degrons, and rigor or dominant-negative mutants.**
- **Inhibitors:** blebbistatin (myosin II ATPase), ML-7 and ML-9 (MLCK), Y-27632 (ROCK), monastrol and S-trityl-L-cysteine (Eg5), ciliobrevin and dynapyrazole (dynein ATPase), and BMS-345541 or nonspecific agents with caveats. Off-target effects are common, so controls and orthogonal approaches are essential.

---

### Diseases Involving Motor Proteins

| Gene(s) | Condition | Mechanism or tissue |
| --- | --- | --- |
| *MYH7*, *MYBPC3*, *MYH6* | Hypertrophic and dilated cardiomyopathies | Altered force, ATPase, or sarcomere regulation |
| *MYH9* | MYH9-related disorders (macrothrombocytopenia, deafness, nephritis) | Non-muscle myosin IIA defects |
| *MYO7A*, *MYO15A*, *MYO6* | Usher syndrome type 1B, DFNB3, deafness | Stereocilia and hair cell defects |
| *MYO5A* | Griscelli syndrome type 1 | Pigment dilution and neurological defects |
| *KIF5A* | Hereditary spastic paraplegia (SPG10); ALS-linked variants | Axonal transport impairment |
| *KIF1A* | KIF1A-associated neurological disorder (KAND), hereditary spastic paraplegia, neuropathy | Altered motility of synaptic vesicle precursor transport |
| *KIF1B*, *KIF21A* | Neuropathy (CMT2A in some reports); congenital fibrosis of extraocular muscles (CFEOM1) | Variable mechanisms |
| *KIF11* | Microcephaly with or without chorioretinopathy, lymphedema, or mental retardation (MCLMR) | Spindle function defect |
| *DYNC1H1* | Malformations of cortical development, spinal muscular atrophy with lower extremity predominance (SMA-LED), CMT2O | Impaired dynein motility and regulation |
| *DNAH5*, *DNAI1* | Primary ciliary dyskinesia | Axonemal dynein defects |
| *DYNC2H1* | Short-rib thoracic dysplasia, skeletal ciliopathies | Retrograde IFT defect |
| *LIS1* (*PAFAH1B1*) | Lissencephaly | Defective neuronal migration through dynein regulation |

The table is representative, not exhaustive, and genotype–phenotype relationships are often complex, with phenotypes varying between mutations and individuals. Therapeutic strategies under development include myosin modulators for cardiomyopathy (for example mavacamten, a cardiac myosin inhibitor, and omecamtiv mecarbil, a cardiac myosin activator) and kinesin-5 inhibitors in oncology, where clinical benefit has been limited.

---

### Common Pitfalls

- **Direction conventions differ:** most kinesins move toward microtubule plus ends and dynein toward minus ends, but kinesin-14 moves toward minus ends, kinesin-13 depolymerizes without directional stepping, and myosin VI moves toward actin pointed ends. Do not assume direction from superfamily alone.
- **Processivity is not universal:** muscle myosin II is non-processive and works in ensembles. Many kinesins and dyneins are processive only when dimerized, clustered, or activated by adaptors and cofactors.
- **Dynein alone is not the fully active motor:** isolated mammalian cytoplasmic dynein is largely autoinhibited and slow. Robust, fast motility requires dynactin and a cargo adaptor.
- **Step size is not constant for all motors:** dynein's step size varies with load and nucleotide, and myosin step sizes depend on lever-arm length.
- **Stall force depends on the experimental definition** (for example, the force at which velocity is zero versus the force at which detachment dominates) and on assay geometry. Compare values only when conditions match.
- **In vitro velocities exceed or differ from in vivo transport rates**, because of crowding, MAPs, cargo drag, motor teams, and regulation.
- **Motor domains of different superfamilies share structural ancestry:** myosin and kinesin share a core fold related to small G proteins, whereas dynein is an AAA+ protein unrelated to them in fold. Avoid claiming a common mechanism across all three.
- **Inhibitors are rarely perfectly specific:** blebbistatin is photolabile and phototoxic under blue light and some analogs are used for this reason, and ciliobrevins show off-target effects.
- **Single-molecule values vary with construct design** (truncations, tags, dimerization domains), which can artificially alter processivity and autoinhibition.

**Conclusion**

Motor proteins convert the chemical energy of ATP into directed motion along actin filaments and microtubules, using conserved principles: a nucleotide-state-dependent track affinity cycle, a mechanical amplifier that translates small conformational changes into steps of several to tens of nanometers, and regulatory domains that adjust activity to cellular need. Myosins, kinesins, and dyneins differ in track, direction, stepping mechanism, and force, and they are organized by adaptors, scaffolds, and post-translational and cytoskeletal cues. Together they drive muscle contraction, intracellular transport, mitosis, and ciliary motility. Quantitative descriptors such as step size, stall force, duty ratio, and run length, together with single-molecule and structural methods, provide the framework for analyzing how motors work and why their dysfunction causes disease.

**Related Topics**

- Sliding filament theory and sarcomere regulation (troponin–tropomyosin)
- Myosin II assembly and non-muscle actomyosin contractility
- Kinesin-1 autoinhibition and cargo adaptors
- Dynein–dynactin–adaptor complex structure and Lis1 regulation
- Intraflagellar transport and ciliary motility
- Mitotic spindle assembly and chromosome segregation motors
- Axonal transport and neurodegeneration
- Microtubule post-translational modifications and motor selectivity
- Optical tweezers and single-molecule biophysics
- Stochastic models of molecular motors (Brownian ratchets, tug-of-war)
- Cardiac myosin modulators in pharmacology
- Bacterial flagellar motor and rotary ATPases
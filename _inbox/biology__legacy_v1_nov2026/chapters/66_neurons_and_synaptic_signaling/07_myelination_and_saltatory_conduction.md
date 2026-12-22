## Myelination and Saltatory Conduction


### Overview

**Myelination** is the process by which glial cells wrap axons in a multilamellar, lipid-rich sheath of compacted plasma membrane called **myelin**. **Saltatory conduction** (Latin *saltare*, "to leap") is the mode of action potential (AP) propagation that results: the spike is regenerated only at short, unmyelinated gaps called **nodes of Ranvier**, while the insulated **internodes** carry current passively and rapidly. Together they give vertebrate nervous systems fast, energy-efficient, compact signaling.

**Key Points**

- Myelin raises transmembrane resistance ($R_m$) and lowers transmembrane capacitance ($C_m$), so little current leaks out of the internode and little charge is needed to change its voltage.
- Voltage-gated Na⁺ channels (Nav) are clustered at nodes at very high density (roughly 1,000–2,000 per µm²), and the AP is regenerated there.
- Conduction velocity scales approximately linearly with fiber diameter in myelinated axons ($v \propto d$) versus $\sqrt{d}$ in unmyelinated axons.
- CNS myelin is made by **oligodendrocytes**; PNS myelin by **Schwann cells**.
- Myelin also provides metabolic support to axons and contributes to circuit plasticity.
- Quantitative values are approximate and vary by species, fiber type, and temperature.

---

### Prerequisites: Concepts Used Here

- **Action potential**: An all-or-none, regenerative depolarization driven by Nav channel activation and terminated by Nav inactivation and Kv channel opening.
- **Passive cable properties**: The length constant $\lambda = \sqrt{r_m/r_i}$ (distance over which a subthreshold voltage falls to $1/e$) and the time constant $\tau_m = R_m C_m$.
- **Local circuit current**: Inward Na⁺ current at an active site spreads axially through the axoplasm and depolarizes neighboring membrane to threshold.

---

### The Biophysics of Myelin

#### Myelin as an Electrical Insulator

A myelin sheath with $N$ compact wraps behaves like $N$ membrane capacitors in series and $N$ resistors in series:

$$R_{myelinated} \approx N \cdot R_m, \qquad C_{myelinated} \approx \frac{C_m}{N}$$

Myelin therefore increases effective resistance and decreases effective capacitance by roughly the number of wraps. In mammalian fibers, the sheath may contain tens to well over a hundred lamellae, depending on axon caliber (the sheath is thicker around large axons).

#### Consequences for the Cable Equation

The cable equation for the axon is:

$$\lambda^2\frac{\partial^2 V}{\partial x^2} = \tau_m\frac{\partial V}{\partial t} + V$$

with the length constant, $\lambda = \sqrt{\dfrac{R_m d}{4R_i}}$ (for an unmyelinated cylinder, where $d$ is the diameter and $R_i$ is the axoplasmic resistivity).

- Larger $R_m$ (myelin) increases $\lambda$, so depolarization spreads farther along the internode before decaying.
- Smaller $C_m$ decreases the charge needed to change the voltage, so the signal spreads faster. The time constant of the internodal membrane is $\tau_m = R_m C_m$, which stays approximately constant if resistance rises by the same factor that capacitance falls, so the speed gain arises mainly from the reduced capacitance that must be charged and the larger $\lambda$ [Inference: simplified; exact treatment depends on the sheath model].

#### Why Speed Increases

In continuous conduction, the velocity is limited by how quickly the entire membrane capacitance of each patch can be charged. In saltatory conduction, only the small nodal capacitance must be charged by current delivered across a long, low-capacitance internode. The node-to-node delay is on the order of tens of microseconds in large mammalian fibers.

For a myelinated fiber with a constant g-ratio and an internodal length proportional to diameter:

$$v \propto d$$

A frequently cited empirical rule for mammalian myelinated fibers is $v \approx 6\ \text{m/s per µm}$ of total fiber diameter (axon plus myelin) [Inference: rough rule of thumb, varies with fiber type and temperature].

#### The g-ratio

$$g = \frac{d_{axon}}{d_{fiber}} = \frac{d_{axon}}{d_{axon} + 2\,t_{myelin}}$$

where $t_{myelin}$ is the sheath thickness. Thicker myelin lowers $g$ and increases insulation, but it also uses more space and materials. Theoretical optimization of conduction speed per unit fiber size predicts $g \approx 0.6$–$0.7$ for CNS axons; measured values are around 0.6–0.8 in many tracts and nerves [Inference: the optimum depends on model assumptions].

---

### Myelin Structure and Composition

#### Ultrastructure

- Myelin is a spiral of the glial plasma membrane that wraps repeatedly around the axon, with cytoplasm squeezed out to form **compact myelin**.
- On electron micrographs, compact myelin appears as alternating dense lines: the **major dense line** (fused cytoplasmic leaflets) and the **intraperiod line** (apposed extracellular leaflets).
- Cytoplasm is retained in **non-compact regions**: inner and outer tongues, paranodal loops, and **Schmidt–Lanterman incisures** (cytoplasmic channels in PNS myelin).
- Periodicity of compact myelin is approximately 12–18 nm per repeat depending on tissue and preparation.

#### Molecular Composition

Myelin is roughly 70–80% lipid and 20–30% protein by dry weight (compared with about 50% lipid in typical plasma membranes).

| Component | Role |
| --- | --- |
| Cholesterol | Essential for membrane compaction and myelin growth; about 40% of myelin lipid |
| Galactocerebroside and sulfatide | Glycosphingolipids that stabilize and adhere myelin membranes |
| Phospholipids (including plasmalogens) | Structural membrane lipids |
| **MBP** (myelin basic protein) | CNS and PNS; mediates compaction at the cytoplasmic surfaces |
| **PLP/DM20** (proteolipid protein) | Major CNS integral protein; stabilizes intraperiod line |
| **P0 (MPZ)** | Major PNS protein; homophilic adhesion at the intraperiod line |
| **PMP22** | PNS compact myelin protein; dosage-sensitive |
| **MAG** (myelin-associated glycoprotein) | Axon–glia interaction; periaxonal space |
| **MOG** | CNS surface protein; autoimmune target in some conditions |
| **CNP** | Enzyme in non-compact regions; keeps cytoplasmic channels open |
| Claudin-11 / connexins | Tight and gap junctions within the sheath |

---

### CNS versus PNS Myelination

| Feature | CNS (Oligodendrocyte) | PNS (Schwann Cell) |
| --- | --- | --- |
| Axon segments per cell | One cell myelinates internodes on multiple axons (often ~10–50, region dependent) | One cell myelinates a single internode of one axon |
| Origin | Oligodendrocyte precursor cells (OPCs; NG2+, PDGFRα+) from neuroectoderm | Neural crest–derived Schwann cell precursors |
| Basal lamina | Absent | Present (laminin-based) |
| Major proteins | PLP, MBP, MOG, MAG, CNP | P0, PMP22, MBP, MAG |
| Key regulators | Olig1/2, Sox10, Myrf, Nkx2.2 | Sox10, Krox20 (Egr2), Oct6 (Pou3f1), Sox10 |
| Axonal signal driving myelination | Axon diameter and electrical activity (partly) | **Neuregulin-1 type III** acting on ErbB2/ErbB3 receptors, strongly dependent on axon diameter (threshold ≈ 1 µm) |
| Regeneration after injury | Limited | Robust (Schwann cells dedifferentiate and remyelinate) |
| Non-myelinating counterpart | Unmyelinated axons remain unensheathed | **Remak bundles** (non-myelinating Schwann cells enclosing groups of small axons) |

---

### Development of Myelin (Myelinogenesis)

```mermaid
flowchart TD
    A[Neural progenitor or neural crest precursor] --> B[Glial precursor<br/>OPC or Schwann cell precursor]
    B --> C[Migration and axon contact]
    C --> D[Axonal signals<br/>diameter, activity, Neuregulin-1]
    D --> E[Differentiation program<br/>Sox10, Myrf, Krox20]
    E --> F[Ensheathment of axon]
    F --> G[Spiral wrapping of membrane]
    G --> H[Compaction via MBP and cytoplasm extrusion]
    H --> I[Mature myelin internode<br/>with nodes and paranodes]
```

1. **Precursor specification and migration**: OPCs proliferate and migrate throughout the CNS; Schwann cell precursors migrate along developing peripheral nerves.
2. **Axon selection**: Glia contact axons and, in the PNS, "sort" large axons (≳ 1 µm) for 1:1 myelination.
3. **Ensheathment and wrapping**: The inner tongue advances at the axon–glia interface, and the leading edge extends laterally and underneath existing layers.
4. **Compaction**: MBP (and PLP/P0) squeeze out cytoplasm, forming compact lamellae.
5. **Maturation**: The sheath thickens, internodes lengthen with axon growth, and nodes assemble.

Timing in humans: myelination begins prenatally, peaks in the first two years of life, and continues into the third decade, particularly in prefrontal association regions [Inference: figures vary by method and region].

#### Activity-Dependent and Adaptive Myelination

Neuronal activity can bias which axons are myelinated and how thick the sheaths become, and OPCs receive synaptic input from neurons. Experiments in rodents (for example, motor learning) and imaging studies in humans suggest that myelin changes accompany learning [Inference: causal mechanisms and the magnitude of effects remain under investigation].

---

### Domains of a Myelinated Axon

```mermaid
flowchart LR
    A[Internode<br/>compact myelin] --> B[Juxtaparanode<br/>Kv1.1 and Kv1.2, Caspr2]
    B --> C[Paranode<br/>septate-like junctions<br/>Caspr, contactin, NF155]
    C --> D[Node of Ranvier<br/>Nav1.6, Kv7.2 and Kv7.3,<br/>ankyrin-G, NF186]
    D --> E[Paranode]
    E --> F[Juxtaparanode]
    F --> G[Next internode]
```

| Domain | Length (approx.) | Key Components | Function |
| --- | --- | --- | --- |
| **Node of Ranvier** | ~1–2 µm | Nav1.6 (mature CNS and PNS nodes; Nav1.2 in immature nodes), Kv7.2/7.3 (KCNQ2/3), ankyrin-G, βIV-spectrin, neurofascin-186, NrCAM; Na⁺/K⁺-ATPase; in the PNS, Schwann cell microvilli | AP regeneration |
| **Paranode** | ~5–10 µm | Axonal Caspr and contactin binding glial neurofascin-155 (NF155) at septate-like junctions | Seals myelin to axolemma; diffusion barrier separating node from juxtaparanode |
| **Juxtaparanode** | ~10–20 µm | Kv1.1/Kv1.2 channels, Caspr2, TAG-1 | Stabilizes conduction; dampens re-excitation of the internode |
| **Internode** | 0.2–2 mm (scales with axon diameter) | Compact myelin; few channels | Low-capacitance, high-resistance passive conductor |

**Node assembly** proceeds by two complementary mechanisms:

- In the **PNS**, glial-derived cues (Schwann cell microvilli, gliomedin, NrCAM) cluster NF186 and ankyrin-G at the node.
- In the **CNS**, paranodal junction formation and a diffusion barrier, together with extracellular matrix and cytoskeletal scaffolds, direct Nav channel clustering; nodes can form prior to or alongside myelin.
- In both systems, the **axon initial segment** employs the same ankyrin-G and βIV-spectrin scaffold, so nodes and the AIS are molecularly related.

---

### Mechanism of Saltatory Conduction

1. A spike at node $n$ opens Nav channels; large inward Na⁺ current flows.
2. Because the internode has high resistance and low capacitance, most of this current flows along the axoplasm to node $n+1$ rather than leaking out.
3. Node $n+1$ has a small capacitance and a high Nav density, so its voltage rises past threshold quickly.
4. Nav channels at node $n+1$ open, regenerating the spike. Kv7 at nodes and Kv1 at juxtaparanodes contribute to repolarization and stabilize the sequence.
5. Nodes behind the wavefront are refractory, so conduction is unidirectional.

The charge does not "jump" through the myelin; the apparent jumping is the very rapid passive spread of depolarization along the internode, followed by active regeneration at nodes.

#### Safety Factor

$$SF = \frac{\text{current delivered by the active node}}{\text{current required to bring the next node to threshold}}$$

In healthy myelinated axons the safety factor is typically about 5–7, meaning that conduction can continue even if one or more nodes are compromised. Conduction fails when $SF$ falls below 1.

#### Optimal Internodal Distance

Internodal length $L$ is tied to diameter, typically $L \approx 100$–$150\times d$ in many PNS fibers [Inference: varies by system and species]. If $L$ is too short, the delay from regenerating at many nodes dominates; if too long, the current delivered across the internode is too small to reach threshold at the next node (and attenuates). Conduction velocity peaks at intermediate $L$.

---

### Velocity and Energetics

| Property | Unmyelinated | Myelinated |
| --- | --- | --- |
| Regeneration sites | Every membrane patch | Nodes only |
| Velocity vs. diameter | $v \propto \sqrt{d}$ | $v \propto d$ |
| Typical velocity (mammal) | 0.5–2 m/s (C fibers) | 5–120 m/s |
| Membrane area exchanging ions per spike | Entire axolemma | Nodes (~0.1% or less of the surface) |
| Metabolic cost per spike | High | Substantially lower (Na⁺ load greatly reduced) [Inference: depends on geometry] |

**Example (fiber comparison)**

A squid giant axon (diameter ~500 µm, unmyelinated) conducts at approximately 20–25 m/s at 18–20 °C. A cat or human myelinated Aα fiber of only ~15–20 µm diameter conducts at roughly 80–120 m/s at body temperature, with a cross-sectional area roughly 1,000 times smaller.

**Output**

Myelination permits similar or higher conduction speeds with axons about 25–30 times narrower in diameter (and ~1,000 times smaller in cross-sectional area), enabling the dense wiring of vertebrate brains. These comparisons mix species and temperatures, so they are illustrative only.

**Example (conduction time)**

A human motor axon of length 1.0 m conducting at 60 m/s:

$$t = \frac{L}{v} = \frac{1.0}{60} \approx 16.7\ \text{ms}$$

If the same distance were covered by a 1 m/s unmyelinated fiber, $t \approx 1\ \text{s}$.

---

### Fiber Types

| Fiber | Myelin | Diameter (µm) | Velocity (m/s) | Function |
| --- | --- | --- | --- | --- |
| Aα | Thick | 13–20 | 80–120 | Motor neurons; proprioception |
| Aβ | Thick | 6–12 | 35–75 | Touch, pressure |
| Aγ | Medium | 3–8 | 15–35 | Muscle spindle motor |
| Aδ | Thin | 1–5 | 5–30 | Fast pain, cold |
| B | Thin | ≤ 3 | 3–15 | Preganglionic autonomic |
| C | None | 0.2–1.5 | 0.5–2 | Slow pain, warmth, postganglionic autonomic |

Values are approximate.

---

### Beyond Insulation: Other Roles of Myelin and Oligodendrocytes

- **Metabolic coupling**: Oligodendrocytes supply lactate and pyruvate to axons via monocarboxylate transporters (MCT1 on glia, MCT2 on axons), supporting axonal ATP production, particularly in long axons [Inference: relative importance remains debated].
- **Conduction timing**: Variation in myelin thickness and internode length tunes conduction delays, which is important for coincidence detection (for example, auditory brainstem sound localization circuits) and oscillatory synchrony.
- **Ion homeostasis**: Periaxonal and paranodal compartments help buffer K⁺ released during activity.
- **Axonal integrity**: Loss of myelin proteins such as PLP or CNP can produce secondary axonal degeneration even when insulation is partly preserved.

---

### Diagram: Myelinated Axon and Saltatory Conduction

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 440" width="860" height="440" font-family="sans-serif" font-size="12">

<title>Myelinated Axon Domains and Saltatory Conduction (svg_diagram)</title>

<rect width="860" height="440" fill="white" />

<text x="430" y="24" text-anchor="middle" font-size="15" font-weight="bold">Myelinated Axon Domains and Saltatory Conduction (svg_diagram)</text>



<line x1="30" y1="170" x2="830" y2="170" stroke="`#c05621`" stroke-width="5" />



<g fill="`#f6e05e`" stroke="`#b7791f`" stroke-width="2">

<rect x="50" y="145" width="250" height="50" rx="18" />

<rect x="360" y="145" width="250" height="50" rx="18" />

<rect x="670" y="145" width="150" height="50" rx="18" />

</g>



<g fill="`#e53e3e`" stroke="`#9b2c2c`" stroke-width="2">

<rect x="300" y="160" width="60" height="20" />

<rect x="610" y="160" width="60" height="20" />

</g>



<g text-anchor="middle" font-size="11">

<text x="175" y="135">Internode (compact myelin)</text>

<text x="485" y="135">Internode (compact myelin)</text>

<text x="745" y="135">Internode</text>

<text x="330" y="212">Node of Ranvier</text>

<text x="640" y="212">Node of Ranvier</text>

</g>

<text x="330" y="226" text-anchor="middle" font-size="10">Nav1.6, Kv7</text>

<text x="640" y="226" text-anchor="middle" font-size="10">Nav1.6, Kv7</text>



<g stroke="`#2b6cb0`" stroke-width="2" fill="none">

<path d="M262 110 L262 105 L298 105 L298 110" />

<path d="M225 100 L225 95 L262 95 L262 100" />

</g>

<text x="280" y="88" text-anchor="middle" font-size="10" fill="`#2b6cb0`">Paranode</text>

<text x="215" y="78" text-anchor="middle" font-size="10" fill="`#2b6cb0`">Juxtaparanode (Kv1)</text>



<line x1="330" y1="260" x2="330" y2="190" stroke="`#9b2c2c`" stroke-width="3" />

<polygon points="330,184 322,200 338,200" fill="`#9b2c2c`" />

<text x="330" y="280" text-anchor="middle" fill="`#9b2c2c`">Na+ influx at active node</text>



<path d="M345 310 L600 310" stroke="`#2b6cb0`" stroke-width="3" fill="none" />

<polygon points="608,310 592,302 592,318" fill="`#2b6cb0`" />

<text x="475" y="334" text-anchor="middle" fill="`#2b6cb0`">Fast passive axial current (high Rm, low Cm)</text>



<line x1="640" y1="260" x2="640" y2="190" stroke="`#2f855a`" stroke-width="3" stroke-dasharray="5,4" />

<polygon points="640,184 632,200 648,200" fill="`#2f855a`" />

<text x="640" y="280" text-anchor="middle" fill="`#2f855a`">Regeneration at next node</text>



<line x1="60" y1="395" x2="780" y2="395" stroke="black" stroke-width="2" />

<polygon points="788,395 772,387 772,403" fill="black" />

<text x="420" y="420" text-anchor="middle">Direction of propagation</text>

</svg>

---

### Remyelination and Regeneration

- **CNS**: After demyelination, OPCs proliferate, migrate to the lesion, and differentiate into new oligodendrocytes. Remyelinated internodes are typically **shorter and thinner** than original ones (sometimes called "shadow plaques"), and remyelination efficiency declines with age and chronic disease.
- **PNS**: After nerve injury, Schwann cells undergo **dedifferentiation** (re-expressing c-Jun and repair programs), clear myelin debris with macrophages, form **bands of Büngner** to guide axon regrowth, and then remyelinate. Remyelinated internodes are also shorter than the originals.
- Therapeutic strategies under investigation include promoting OPC differentiation (for example, antagonists of muscarinic receptors or LINGO-1, clemastine, and other compounds). Clinical results have been mixed and are still developing [Unverified].

---

### Disorders of Myelin

| Disorder | System | Mechanism | Functional Consequence |
| --- | --- | --- | --- |
| **Multiple sclerosis** | CNS | Autoimmune attack on myelin and oligodendrocytes; inflammatory plaques; incomplete remyelination; secondary axonal loss | Slowed or blocked conduction; relapsing or progressive neurologic deficits; heat-sensitive symptoms (Uhthoff's phenomenon) |
| **Neuromyelitis optica spectrum disorder** | CNS | Autoantibodies (AQP4 or MOG) | Optic neuritis, myelitis |
| **Guillain–Barré syndrome** | PNS | Acute immune-mediated demyelination (AIDP form) or axonal damage | Ascending weakness, areflexia |
| **Chronic inflammatory demyelinating polyneuropathy (CIDP)** | PNS | Chronic immune-mediated demyelination | Progressive or relapsing weakness and sensory loss |
| **Charcot–Marie–Tooth disease** (for example, CMT1A: PMP22 duplication) | PNS | Inherited myelin gene defects | Slowed conduction, distal weakness, foot deformities |
| **Hereditary neuropathy with liability to pressure palsies (HNPP)** | PNS | PMP22 deletion | Episodic focal neuropathies |
| **Leukodystrophies** (Pelizaeus–Merzbacher disease: *PLP1*; metachromatic leukodystrophy: *ARSA*; Krabbe disease: *GALC*) | CNS (and PNS in some) | Genetic defects in myelin proteins or lipid metabolism | Progressive neurologic deterioration |
| **Central pontine myelinolysis (osmotic demyelination)** | CNS | Rapid correction of hyponatremia | Quadriparesis, dysarthria, altered consciousness |
| **Vitamin B12 deficiency** | CNS/PNS | Impaired myelin maintenance | Subacute combined degeneration |
| **Diphtheria toxin** and certain toxins | PNS | Schwann cell or myelin injury | Demyelinating neuropathy |

Presentation and prevalence vary between individuals and populations.

#### Pathophysiology of Demyelinated Conduction

When internodal myelin is lost:

1. The internodal membrane becomes **leaky and capacitive**, so axial current is lost and the safety factor falls.
2. Conduction slows, and at high firing rates, **frequency-dependent conduction block** appears.
3. Nav channels (notably Nav1.2 and Nav1.6) may redistribute along the demyelinated segment, which can partially restore **continuous conduction** at low velocity [Inference: observed in experimental models; details differ between systems].
4. Exposed juxtaparanodal **Kv1 channels** shunt current. Blocking them with **4-aminopyridine** (dalfampridine) can improve conduction and walking in some people with multiple sclerosis.
5. Increased energy demand and Na⁺ overload in demyelinated axons promote reverse operation of the Na⁺/Ca²⁺ exchanger, Ca²⁺ overload, and axonal degeneration, which is considered a major contributor to permanent disability in progressive disease [Inference: mechanistic details are still being studied].

---

### Clinical and Experimental Assessment

| Method | What It Measures |
| --- | --- |
| Nerve conduction studies (NCS) | Conduction velocity, distal latency, amplitude, and conduction block in peripheral nerves |
| Evoked potentials (visual, somatosensory, brainstem auditory) | Conduction through CNS pathways; delayed latency suggests demyelination |
| MRI (T2/FLAIR lesions, gadolinium enhancement, magnetization transfer ratio, myelin water fraction, diffusion MRI) | Lesion burden and indirect myelin content |
| Electron microscopy | Myelin thickness, lamellae number, g-ratio |
| Immunohistochemistry (MBP, PLP, MOG, Caspr, Nav1.6, ankyrin-G) | Myelin and node/paranode organization |
| Cerebrospinal fluid analysis (oligoclonal bands) | Intrathecal immune activity in multiple sclerosis |
| Genetic testing | Inherited neuropathies and leukodystrophies |

In NCS, velocity between two stimulation sites separated by distance $\Delta x$ with latencies $t_1$ and $t_2$ is:

$$v = \frac{\Delta x}{t_2 - t_1}$$

Demyelinating neuropathies typically slow conduction velocity (often to below ~70–75% of the lower limit of normal), whereas axonal neuropathies typically reduce response amplitude with relatively preserved velocity [Inference: clinical generalization with exceptions].

---

### Worked Problem

**Example**

A myelinated fiber has axon diameter $d_{axon} = 8\ \mu\text{m}$ and total fiber diameter $d_{fiber} = 12\ \mu\text{m}$. Estimate (a) the g-ratio, (b) myelin thickness, and (c) conduction velocity using $v \approx 6\ \text{m/s per µm}$ of fiber diameter, and (d) the time to conduct along a 0.5 m nerve.

(a) $g = \dfrac{8}{12} = 0.67$

(b) $t_{myelin} = \dfrac{d_{fiber} - d_{axon}}{2} = \dfrac{12 - 8}{2} = 2\ \mu\text{m}$

(c) $v \approx 6 \times 12 = 72\ \text{m/s}$

(d) $t = \dfrac{0.5\ \text{m}}{72\ \text{m/s}} \approx 6.9\ \text{ms}$

**Output**

The fiber has $g \approx 0.67$ (close to the theoretical optimum), a 2 µm sheath, and an estimated velocity of ~72 m/s, giving a conduction time of ~7 ms over 0.5 m. This corresponds to an Aβ/Aα-range fiber. The 6 m/s per µm rule is a rough approximation; measured velocities vary with species, temperature, and fiber type.

**Example (effect of demyelination on conduction)**

If conduction velocity drops from 72 m/s to 20 m/s over the same 0.5 m path:

$$t = \frac{0.5}{20} = 25\ \text{ms}$$

The delay increases from ~7 ms to 25 ms (roughly 3.6-fold), which would register as a markedly prolonged latency on NCS or evoked potentials.

---

### Common Misconceptions

- **"The action potential jumps over the myelin."** Depolarization spreads passively and almost instantly across the internode; the spike itself is regenerated at nodes.
- **"Myelin is a perfect insulator."** It reduces but does not eliminate current leakage; the high resistance and low capacitance are what matter.
- **"Myelin is made by the neuron."** It is made by glial cells (oligodendrocytes in the CNS, Schwann cells in the PNS).
- **"One oligodendrocyte wraps one axon segment, like a Schwann cell."** One oligodendrocyte myelinates internodes on many axons.
- **"Myelin covers the entire axon."** Nodes, the axon initial segment, and terminals are unmyelinated.
- **"More myelin is always better."** Excess thickness increases space and metabolic requirements, and an optimal g-ratio exists.
- **"Myelinated axons have no energetic cost for conduction."** Nodes still require Na⁺/K⁺-ATPase activity, and glia provide metabolic support.
- **"Invertebrates never myelinate."** Some invertebrates (for example, certain crustaceans such as shrimp and copepods) have myelin-like sheaths, although the molecular basis differs from vertebrate myelin.

---

**Conclusion**

Myelination reorganizes the axon into specialized domains: low-capacitance, high-resistance internodes and nodes densely packed with Nav channels. This architecture produces saltatory conduction, which is fast, energy-efficient, and space-saving. Myelin is formed by oligodendrocytes in the CNS and Schwann cells in the PNS, is tuned by axonal signals and activity, and supports axonal health. Disruption of myelin or nodal organization reduces the safety factor and impairs conduction, which underlies diseases such as multiple sclerosis, Guillain–Barré syndrome, and Charcot–Marie–Tooth disease.

**Related Topics**

- Cable theory and passive membrane properties
- Action potential propagation and the safety factor
- Oligodendrocyte and Schwann cell biology
- Node of Ranvier and axon initial segment molecular organization
- Voltage-gated sodium and potassium channel subtypes
- Demyelinating diseases and remyelination therapies
- Neuregulin signaling and PNS development
- Nerve conduction studies and evoked potentials
- Activity-dependent myelination and learning
- Axon–glia metabolic coupling
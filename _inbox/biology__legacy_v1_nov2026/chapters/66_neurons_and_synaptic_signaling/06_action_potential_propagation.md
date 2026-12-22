## Action Potential Propagation


### Overview

**Action potential (AP) propagation** is the regenerative conduction of a spike along an axon (or other excitable membrane) from its site of initiation to the presynaptic terminals, without loss of amplitude. A neuron's axon is a poor passive conductor: the axoplasm has high resistance and the membrane is leaky, so a purely passive voltage signal decays within about a millimeter. Propagation overcomes this limit by **regenerating** the spike at successive membrane patches (or nodes) using voltage-gated Na⁺ channels (Nav), with local circuit currents carrying depolarization to the next region.

Two mechanisms of conduction exist:

- **Continuous conduction** in unmyelinated axons: the spike is regenerated at every adjacent patch of membrane.
- **Saltatory conduction** in myelinated axons: the spike is regenerated only at the nodes of Ranvier, with passive electrotonic spread across the insulated internodes.

**Key Points**

- Propagation relies on **local circuit currents**: inward Na⁺ current at the active zone drives axial current that depolarizes the neighboring membrane to threshold.
- Conduction is **unidirectional** under normal conditions because the region just traversed is refractory (Nav channels inactivated).
- Conduction velocity depends on **axon diameter**, **myelination**, **membrane properties**, and **temperature**.
- Unmyelinated velocity scales approximately as $\sqrt{d}$; myelinated velocity scales approximately linearly with $d$.
- A **safety factor** greater than 1 ensures reliable propagation; it is reduced in demyelination, cold, and by Na⁺ channel blockers.
- Values given here are approximate and vary by species, cell type, and temperature.

---

### Prerequisites: Concepts Used Here

- **Action potential**: A rapid, all-or-none depolarization (about −70 mV to +30/+40 mV) driven by Nav channel activation, then terminated by Nav inactivation and Kv channel opening.
- **Nav channel states**: Closed (available), open (conducting), and inactivated (refractory until repolarization).
- **Passive cable properties**: The length constant $\lambda$ (distance over which a subthreshold voltage decays to $1/e$) and the time constant $\tau_m = R_m C_m$.
- **Refractory period**: The interval after a spike during which a second spike is impossible (absolute) or requires a larger stimulus (relative).

---

### Mechanism: Local Circuit Currents

At the active region, Na⁺ enters the axon through open Nav channels. The positive charge spreads in two ways:

1. **Axial (longitudinal) current** flows through the axoplasm in both directions, away from the active site.
2. **Capacitive and ionic current** flows out across the neighboring membrane, charging its capacitance and depolarizing it.

When the neighboring membrane reaches threshold, its Nav channels open and the process repeats. The wave advances because the downstream membrane is available (Nav channels in the closed, activatable state), while the upstream membrane is refractory.

```mermaid
flowchart TD
    A[Nav channels open at active site] --> B[Inward Na+ current]
    B --> C[Axial current through axoplasm]
    C --> D[Depolarizes adjacent membrane]
    D --> E{Reaches threshold?}
    E -- Yes --> F[Nav channels open in next segment]
    F --> A
    E -- No --> G[Propagation fails]
    A --> H[Nav inactivation and Kv opening<br/>behind the wavefront]
    H --> I[Refractory region<br/>ensures forward direction]
```

#### Spatial Profile of a Propagating Spike

At any instant, the AP occupies a stretch of axon (spatial extent = velocity × duration). For a 1 ms spike traveling at 1 m/s, the wave spans about 1 mm; for a myelinated fiber at 100 m/s, about 10 cm. Ahead of the peak, the membrane is being depolarized; at the peak, Na⁺ conductance is maximal; behind it, K⁺ conductance is elevated and Nav channels are inactivated.

---

### Cable Theory and Passive Spread

The passive electrical behavior of an axon is described by the **cable equation**:

$$\lambda^2\frac{\partial^2 V}{\partial x^2} = \tau_m\frac{\partial V}{\partial t} + V$$

with

$$\lambda = \sqrt{\frac{r_m}{r_i}} = \sqrt{\frac{R_m\,d}{4R_i}}, \qquad \tau_m = R_m C_m$$

where:

- $r_m$ is membrane resistance for a unit length (Ω·cm); $r_i$ is axial resistance per unit length (Ω/cm).
- $R_m$ is specific membrane resistance (Ω·cm²), $R_i$ is axoplasmic resistivity (Ω·cm), and $C_m$ is specific capacitance (≈ 1 µF/cm²).
- $d$ is axon diameter.

For a steady subthreshold depolarization $V_0$ applied at $x = 0$, the voltage decays as:

$$V(x) = V_0\,e^{-x/\lambda}$$

**Implications**

- Larger $d$ lowers axial resistance ($r_i \propto 1/d^2$) faster than it lowers membrane resistance ($r_m \propto 1/d$), so $\lambda \propto \sqrt{d}$.
- Higher $R_m$ (for example, by myelin) increases $\lambda$.
- Lower $C_m$ (myelin thickens the effective dielectric) reduces the charge needed to depolarize, which speeds $V$ changes.

---

### Conduction Velocity

#### Determinants

| Factor | Effect on Velocity | Mechanism |
| --- | --- | --- |
| Axon diameter ↑ | ↑ | Lower axial resistance; larger $\lambda$ |
| Myelination | ↑↑ | Raises $R_m$, lowers $C_m$; saltatory conduction |
| Internodal distance (optimal ratio) | Optimal at intermediate values | Too short wastes node time; too long fails to reach the next node |
| Nav channel density and kinetics | ↑ with higher density and faster activation | Faster regeneration at each site |
| Temperature ↑ | ↑ | Faster gating kinetics ($Q_{10}$ ≈ 2–3) |
| Membrane capacitance ↑ | ↓ | More charge needed per unit voltage change |
| Axoplasmic resistivity ↑ | ↓ | Slows axial current |

#### Scaling Relations

For unmyelinated axons:

$$v \propto \sqrt{d}$$

For myelinated axons (with approximately constant g-ratio and internodal length proportional to diameter):

$$v \propto d$$

A frequently cited empirical approximation is $v \approx 6\ \text{m/s per µm}$ of **total** fiber diameter (including myelin) for mammalian myelinated fibers [Inference: a rough rule of thumb; actual values vary by fiber type and temperature].

#### Theoretical Origin of the Square-Root Scaling

In the Hodgkin–Huxley framework, a traveling wave of constant shape and velocity $\theta$ obeys:

$$\frac{d}{4R_i}\frac{d^2V}{d x^2} = C_m\frac{d^2V}{dt^2}\cdot\frac{1}{\theta^2}\cdot\theta^2 + I_{ion}\quad\Rightarrow\quad \frac{d}{4R_i\theta^2}\frac{d^2V}{dt^2} = C_m\frac{dV}{dt} + I_{ion}$$

Because the wave satisfies $V(x,t) = V(t - x/\theta)$, the spatial derivative can be replaced using $\partial/\partial x = -(1/\theta)\partial/\partial t$. The equation shows that $\theta^2 \propto d/(4R_iC_m\tau_{ion})$, where $\tau_{ion}$ reflects ionic kinetics, so $\theta \propto \sqrt{d}$ when all other properties stay fixed [Inference: simplified derivation].

---

### Continuous Conduction (Unmyelinated Axons)

- Nav channels are distributed along the axon at moderate density (roughly 100–200 channels/µm² in some unmyelinated fibers [Inference: varies]).
- Each patch of membrane must charge its full capacitance, and the entire axolemma is active, which makes this approach **slow** and **energetically expensive** (all of the membrane exchanges Na⁺ and K⁺ during each spike).
- **Squid giant axon**: Diameter of ~0.5–1 mm gives ~20–25 m/s at 18–20 °C. Giant axons in invertebrates evolved as an alternative to myelination for fast escape responses.
- **Mammalian C fibers**: Diameter 0.2–1.5 µm, velocity 0.5–2 m/s.

---

### Saltatory Conduction (Myelinated Axons)

#### Anatomy of the Myelinated Axon

| Region | Features | Channels |
| --- | --- | --- |
| **Node of Ranvier** (~1 µm) | Unmyelinated gap; exposed axolemma | Very high Nav density (~1,000–2,000/µm²; Nav1.6 in mature nodes), Kv7 (KCNQ2/3), Na⁺/K⁺-ATPase |
| **Paranode** | Axo-glial junctions seal myelin loops to the axolemma | Few channels; junctional proteins (contactin, Caspr, neurofascin-155) |
| **Juxtaparanode** | Beneath the compact myelin edge | Kv1.1 and Kv1.2 channels (Caspr2, TAG-1) |
| **Internode** (0.2–2 mm) | Compact myelin | Low channel density; high resistance, low capacitance |

#### How It Works

1. Nav channels open at node $n$, generating a large inward Na⁺ current.
2. Because the internode has high membrane resistance and low capacitance, little current leaks out; most flows axially to node $n+1$.
3. The current rapidly charges the nodal membrane at node $n+1$ to threshold (little capacitance to charge at the node itself).
4. Nav channels at node $n+1$ open, regenerating the spike. The cycle continues.

The apparent "jump" is **not** a physical jump of charge but a rapid electrotonic spread across the internode followed by active regeneration at each node.

#### Advantages

- **Speed**: Up to ~100–120 m/s in large mammalian fibers.
- **Energy efficiency**: Na⁺ entry and K⁺ exit occur only at nodes, so less ATP is needed to restore gradients (on the order of 100-fold less ion exchange per spike than a comparable unmyelinated fiber [Inference: depends on geometry]).
- **Compactness**: A 1 µm myelinated axon can conduct as fast as an unmyelinated fiber hundreds of times wider.

#### Optimal Geometry: the g-ratio

$$g = \frac{\text{axon diameter}}{\text{total fiber diameter (axon + myelin)}}$$

Theoretical analyses predict an optimum for conduction speed near $g \approx 0.6$–$0.7$; measured values in many CNS and PNS fibers are around 0.6–0.8 [Inference: optimum depends on assumptions in the model].

#### Safety Factor

$$SF = \frac{\text{current available from the active node}}{\text{current required to bring the next node to threshold}}$$

Typical $SF$ in healthy myelinated fibers is about 5–7, which means that several nodes could be blocked before conduction fails. In demyelination, internodal membrane becomes leaky and capacitive, so current is lost and $SF$ falls below 1, causing **conduction block**. Cooling, hyperkalemia, and Na⁺ channel blockers also reduce the safety factor. Specific values vary between studies and fiber types.

---

### Comparison of Conduction Types

| Feature | Unmyelinated (Continuous) | Myelinated (Saltatory) |
| --- | --- | --- |
| Regeneration sites | Every membrane patch | Nodes of Ranvier |
| Velocity–diameter relation | $v \propto \sqrt{d}$ | $v \propto d$ |
| Typical velocity | 0.5–2 m/s (mammalian C fibers) | 5–120 m/s |
| Metabolic cost | High | Lower |
| Nav density | Moderate, uniform | Very high at nodes; low in internodes |
| Vulnerability | Affected by diameter limits | Vulnerable to demyelination |

---

### Fiber Classification

| Fiber | Myelin | Diameter (µm) | Velocity (m/s) | Typical Function |
| --- | --- | --- | --- | --- |
| **Aα** | Thick | 13–20 | 80–120 | Motor to skeletal muscle; proprioception (Ia, Ib) |
| **Aβ** | Thick | 6–12 | 35–75 | Touch, pressure |
| **Aγ** | Medium | 3–8 | 15–35 | Motor to muscle spindles |
| **Aδ** | Thin | 1–5 | 5–30 | Fast pain, temperature |
| **B** | Thin | ≤ 3 | 3–15 | Preganglionic autonomic |
| **C** | None | 0.2–1.5 | 0.5–2 | Slow pain, warmth, postganglionic autonomic |

Sensory fibers are also classified as Ia/Ib/II/III/IV (Lloyd–Hunt scheme). Values are approximate.

---

### Directionality and Refractoriness

- **Orthodromic** propagation moves from the AIS toward the axon terminal. After the spike passes, Nav channels in the traversed region are inactivated (absolute refractory period of ~1–2 ms), preventing back-propagation of the same spike.
- **Antidromic** propagation (toward the soma) occurs when a stimulus is applied at an axon terminal or mid-axon experimentally; the spike travels both directions from the stimulation site, and the segment that carries it antidromically typically invades the soma.
- **Collision**: Orthodromic and antidromic spikes that meet annihilate each other, because the regions behind each wavefront are refractory. This is used experimentally to identify neurons.
- **Maximum firing frequency** is limited by the refractory period, so very high-rate trains can fail at points of low safety factor (branch points, regions of changing diameter).

---

### Propagation Failure and Modulation

#### Branch Points and Geometry Changes

At a branch point, a spike must supply current for a larger combined membrane area, so the **impedance mismatch** lowers the safety factor. Propagation can fail into one daughter branch when the geometry is unfavorable or when firing frequency is high (**frequency-dependent conduction block**). Likewise, a sudden increase in diameter (such as at a bouton or swelling) can slow or block conduction. This provides a mechanism for dynamic filtering of information in axonal arbors [Inference: the functional relevance in vivo varies by cell type].

#### Modulation of Spike Shape and Conduction

- **Kv channel activity**: Kv1 channels at juxtaparanodes and the AIS stabilize conduction; blocking them with 4-aminopyridine (4-AP) broadens spikes and can restore conduction in demyelinated axons (the basis of dalfampridine, used to improve walking in multiple sclerosis).
- **Extracellular K⁺**: Raised extracellular K⁺ depolarizes the axon, inactivates Nav channels, and can block conduction.
- **Temperature**: Cooling slows kinetics, lengthens spike duration, and reduces safety factor; warming accelerates conduction until channel kinetics produce failure at high temperature (Uhthoff's phenomenon in multiple sclerosis, where heat worsens symptoms).
- **GABA-A receptors and other axonal receptors** can modulate axonal excitability in some axons [Inference: details are cell-type specific].

---

### Back-Propagating Action Potentials (Dendrites)

A spike initiated at the AIS can also spread **retrogradely** into the soma and dendrites. Dendritic Nav and Kv channel densities determine how far and how well the **back-propagating action potential (bAP)** penetrates:

- Amplitude typically decays with distance from the soma, shaped by Kv4 (A-type) channels and dendritic geometry.
- bAPs provide a retrograde signal that, when paired with synaptic input, relieves the Mg²⁺ block of NMDA receptors and supports **spike-timing-dependent plasticity** and dendritic Ca²⁺ influx.

---

### Diagram: Saltatory Conduction

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 380" width="820" height="380" font-family="sans-serif" font-size="12">

<title>Saltatory Conduction (svg_diagram)</title>

<rect width="820" height="380" fill="white" />

<text x="410" y="24" text-anchor="middle" font-size="15" font-weight="bold">Saltatory Conduction (svg_diagram)</text>



<line x1="40" y1="170" x2="780" y2="170" stroke="`#c05621`" stroke-width="5" />



<g fill="`#f6e05e`" stroke="`#b7791f`" stroke-width="2">

<rect x="70" y="150" width="170" height="40" rx="14" />

<rect x="270" y="150" width="170" height="40" rx="14" />

<rect x="470" y="150" width="170" height="40" rx="14" />

<rect x="670" y="150" width="100" height="40" rx="14" />

</g>



<g fill="`#e53e3e`" stroke="`#9b2c2c`" stroke-width="2">

<rect x="240" y="162" width="30" height="16" />

<rect x="440" y="162" width="30" height="16" />

<rect x="640" y="162" width="30" height="16" />

</g>

<g text-anchor="middle" font-size="11">

<text x="255" y="205">Node 1</text>

<text x="455" y="205">Node 2</text>

<text x="655" y="205">Node 3</text>

<text x="155" y="140">Internode (myelin)</text>

<text x="355" y="140">Internode (myelin)</text>

<text x="555" y="140">Internode (myelin)</text>

</g>



<line x1="255" y1="95" x2="255" y2="155" stroke="`#9b2c2c`" stroke-width="3" />

<polygon points="255,160 247,144 263,144" fill="`#9b2c2c`" />

<text x="255" y="85" text-anchor="middle" fill="`#9b2c2c`">Na+ influx (active node)</text>



<path d="M265 240 L430 240" stroke="`#2b6cb0`" stroke-width="3" fill="none" />

<polygon points="436,240 420,232 420,248" fill="`#2b6cb0`" />

<text x="350" y="262" text-anchor="middle" fill="`#2b6cb0`">Axial (electrotonic) current</text>

<path d="M465 240 L630 240" stroke="`#2b6cb0`" stroke-width="3" fill="none" stroke-dasharray="6,4" />

<polygon points="636,240 620,232 620,248" fill="`#2b6cb0`" />

<text x="550" y="262" text-anchor="middle" fill="`#2b6cb0`">Next regeneration</text>



<line x1="60" y1="320" x2="760" y2="320" stroke="black" stroke-width="2" />

<polygon points="768,320 752,312 752,328" fill="black" />

<text x="410" y="345" text-anchor="middle">Direction of propagation</text>

<text x="410" y="368" text-anchor="middle" font-size="11">Spike is regenerated only at nodes; internodes conduct passively</text>

</svg>

---

### Worked Problems

**Example 1: Conduction time**

A motor axon (Aα, velocity 100 m/s) runs 1.2 m from the spinal cord to a foot muscle. A C fiber (velocity 1 m/s) of the same length carries pain information.

$$t = \frac{L}{v}: \qquad t_{A\alpha} = \frac{1.2}{100} = 12\ \text{ms}, \qquad t_{C} = \frac{1.2}{1} = 1.2\ \text{s}$$

**Output**

The motor signal arrives in about 12 ms, and the C-fiber signal in about 1.2 s. This difference explains why a stubbed toe produces a fast sharp sensation (Aδ) followed by a delayed dull ache (C) [Inference: simplified; central processing adds delay].

**Example 2: Length constant versus diameter**

An unmyelinated axon has $R_m = 10{,}000\ \Omega\cdot\text{cm}^2$ and $R_i = 100\ \Omega\cdot\text{cm}$. Compare $\lambda$ for $d = 1\ \mu\text{m}$ and $d = 16\ \mu\text{m}$.

$$\lambda = \sqrt{\frac{R_m d}{4 R_i}}$$

For $d = 10^{-4}$ cm: $\lambda = \sqrt{\dfrac{10{,}000 \times 10^{-4}}{400}} = \sqrt{0.0025} = 0.05\ \text{cm} = 500\ \mu\text{m}$

For $d = 16\times10^{-4}$ cm: $\lambda = \sqrt{\dfrac{10{,}000 \times 16\times10^{-4}}{400}} = \sqrt{0.04} = 0.2\ \text{cm} = 2000\ \mu\text{m}$

**Output**

A 16-fold increase in diameter gives a 4-fold increase in $\lambda$, consistent with $\lambda \propto \sqrt{d}$.

**Example 3: Simulating propagation with a cable model**

```python
import numpy as np
import matplotlib.pyplot as plt

# Simple Hodgkin-Huxley cable (unmyelinated axon), forward Euler
C_m, g_Na, g_K, g_L = 1.0, 120.0, 36.0, 0.3
E_Na, E_K, E_L = 50.0, -77.0, -54.387
a_um, R_i = 238.0, 35.4  # squid: radius (um), ohm*cm

def am(V): return 0.1*(V+40)/(1-np.exp(-(V+40)/10))
def bm(V): return 4.0*np.exp(-(V+65)/18)
def ah(V): return 0.07*np.exp(-(V+65)/20)
def bh(V): return 1.0/(1+np.exp(-(V+35)/10))
def an(V): return 0.01*(V+55)/(1-np.exp(-(V+55)/10))
def bn(V): return 0.125*np.exp(-(V+65)/80)

N, dx, dt, T = 400, 0.01, 0.005, 12.0   # dx in cm, dt/T in ms
a = a_um * 1e-4                          # cm
D = a / (2 * R_i * C_m) * 1e-3 * 1e3     # axial coupling, units arranged for mS/uF/ms scaling
V = np.full(N, -65.0)
m = am(V)/(am(V)+bm(V)); h = ah(V)/(ah(V)+bh(V)); n = an(V)/(an(V)+bn(V))
V[:10] = 0.0                              # brief local depolarization to start a spike

steps = int(T/dt)
snapshots = []
for k in range(steps):
    lap = np.zeros_like(V)
    lap[1:-1] = (V[2:] - 2*V[1:-1] + V[:-2]) / dx**2
    lap[0] = (V[1]-V[0])/dx**2; lap[-1] = (V[-2]-V[-1])/dx**2
    I_ion = g_Na*m**3*h*(V-E_Na) + g_K*n**4*(V-E_K) + g_L*(V-E_L)
    V = V + dt*(D*lap - I_ion/C_m)
    m += dt*(am(V)*(1-m)-bm(V)*m)
    h += dt*(ah(V)*(1-h)-bh(V)*h)
    n += dt*(an(V)*(1-n)-bn(V)*n)
    if k % int(2.0/dt) == 0:
        snapshots.append(V.copy())

x = np.arange(N)*dx
for i, s in enumerate(snapshots):
    plt.plot(x, s, label=f"t = {2*i} ms")
plt.xlabel("Position (cm)"); plt.ylabel("V (mV)"); plt.legend()
plt.title("Traveling action potential (HH cable)")
plt.show()
```

**Output**

Successive snapshots show a stable pulse that translates along the axon at roughly constant velocity and shape. [Inference: the coupling constant `D` and units are simplified for illustration; to obtain quantitatively accurate velocities, compute the axial term as $\frac{a}{2R_i C_m}\frac{\partial^2 V}{\partial x^2}$ with consistent unit conversions, and verify against published values (≈ 20 m/s for the squid axon at ~18 °C, depending on the temperature correction applied).] Forward Euler with a coarse grid can introduce numerical error or instability, so the step sizes should be checked.

---

### Pathology of Propagation

| Condition | Mechanism | Consequence |
| --- | --- | --- |
| **Multiple sclerosis** | Autoimmune demyelination of CNS axons; Nav redistribution; leaky internodes | Slowed conduction, conduction block, temperature-sensitive symptoms |
| **Guillain–Barré syndrome** | Immune attack on peripheral myelin (and sometimes axons) | Ascending weakness, areflexia |
| **Charcot–Marie–Tooth disease** | Inherited myelin or axonal defects (e.g., PMP22 duplication in CMT1A) | Slowed nerve conduction velocity, distal weakness |
| **Diabetic neuropathy** | Metabolic and vascular damage to axons and Schwann cells | Reduced velocity, sensory loss |
| **Local anesthesia** (lidocaine) | Nav block | Reversible conduction block; small fibers are often blocked early [Inference: differential sensitivity depends on fiber properties and drug application] |
| **Tetrodotoxin poisoning** | Nav pore block | Paralysis, respiratory failure |
| **Hyperkalemia** | Depolarization and Nav inactivation | Conduction slowing or block |
| **Nerve compression (ischemia)** | Altered axonal excitability and conduction | Paresthesia, numbness |

Clinical diagnosis uses **nerve conduction studies (NCS)**: stimulating a nerve at two sites and measuring the latency difference to calculate velocity,

$$v = \frac{\Delta x}{t_2 - t_1}$$

Demyelinating neuropathies tend to produce slowed velocity, whereas axonal neuropathies tend to reduce response amplitude with relatively preserved velocity [Inference: a useful clinical generalization with exceptions].

---

### Experimental Methods

| Method | Purpose |
| --- | --- |
| Extracellular compound action potential (CAP) recording | Measure conduction velocity and fiber-class composition of a nerve |
| Paired intracellular or patch recordings along the axon (including axonal blebs/boutons) | Measure spike shape and failure |
| Voltage imaging (voltage-sensitive dyes, GEVIs) | Visualize propagation through branches |
| Collision testing and antidromic activation | Identify projection neurons |
| Nerve conduction studies and electromyography (clinical) | Diagnose neuropathy |
| Computational modeling (NEURON, Brian2) | Predict velocity, safety factor, and effects of geometry |
| Optogenetics | Evoke spikes at defined sites and study propagation |

---

### Common Misconceptions

- **"The AP travels like electricity in a wire."** The signal is a regenerating wave of channel openings; passive spread alone decays within about a millimeter.
- **"The action potential physically jumps over the myelin."** Charge spreads passively and rapidly across the internode; regeneration occurs at nodes.
- **"Myelin prevents ion flow, so nodes only matter for Na⁺."** Nodes also contain K⁺ channels (Kv7) and pumps, and juxtaparanodal Kv1 channels contribute to stability.
- **"Larger stimuli make faster or larger spikes."** Velocity and amplitude are properties of the axon, not stimulus strength.
- **"Spikes can propagate backward along an axon after normal initiation."** The refractory region behind the wavefront prevents it.
- **"Propagation is always reliable."** Branch points, geometry changes, high firing frequencies, and disease reduce the safety factor.

---

**Conclusion**

Action potential propagation combines passive cable spread with active regeneration by voltage-gated Na⁺ channels. Local circuit currents bring neighboring membrane to threshold, and refractoriness enforces forward conduction. Axon diameter and myelination determine velocity, with saltatory conduction providing fast, energy-efficient signaling in vertebrate nerves. The safety factor ensures reliability under normal conditions, while demyelination, geometry, temperature, and channel blockade can reduce it and cause conduction failure.

**Related Topics**

- Cable theory and passive membrane properties
- Hodgkin–Huxley model and traveling-wave solutions
- Myelination, oligodendrocytes, and Schwann cells
- Node of Ranvier and axon initial segment organization
- Axonal branch-point failure and spike filtering
- Back-propagating action potentials and dendritic integration
- Synaptic transmission at the axon terminal
- Demyelinating and axonal neuropathies
- Nerve conduction studies and electrodiagnosis
- Optimal axon design and energy efficiency
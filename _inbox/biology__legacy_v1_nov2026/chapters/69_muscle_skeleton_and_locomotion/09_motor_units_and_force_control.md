## Motor Units and Force Control


### Overview

A **motor unit** is the smallest functional unit of voluntary muscle contraction. It consists of one **alpha (α) motor neuron** in the spinal cord or brainstem plus all the skeletal muscle fibers that neuron innervates. Every action potential in the motor neuron normally produces a one-to-one action potential in each of its muscle fibers, so the fibers of a unit contract together. The nervous system grades whole-muscle force by controlling **which** motor units are active (recruitment) and **how fast** each one discharges (rate coding). Muscle mechanics, sensory feedback, and descending commands shape this control.

Skeletal muscle fibers contain sarcomeres, the repeating actin–myosin contractile units. Ca²⁺ released from the sarcoplasmic reticulum after a muscle fiber action potential triggers cross-bridge cycling. This process is called excitation–contraction coupling.

**Key Points**

- The motor neuron and its muscle fibers form a single functional entity: if the neuron fires, all of its fibers are activated.
- Motor units differ in size, force, speed, and fatigability. They are grouped into S (slow), FR (fast, fatigue-resistant), FI (fast, intermediate), and FF (fast, fatigable) types.
- Recruitment is generally **orderly**, from small, slow, fatigue-resistant units to large, fast, fatigable ones (Henneman's size principle).
- The principal intrinsic property behind the ordering is that small motor neurons have higher input resistance, so the same synaptic current depolarizes them more.
- Force is graded by recruitment plus rate coding. Small muscles complete recruitment at a lower fraction of maximal force than large muscles, and rate coding continues beyond that point.
- Because twitches summate, a firing rate of roughly 10–50 Hz converts discrete twitches into smooth force.
- Force steadiness reflects common synaptic input to the motor neuron pool, neural noise, and muscle properties.
- Loss of motor neurons, as in ALS, aging, or polio, causes characteristic reorganization of motor units that can be detected electrophysiologically.

### Anatomy of the Motor Unit

A motor unit has four structural components:

1. **Alpha motor neuron soma and dendrites:** located in the ventral horn of the spinal cord (for limb and trunk muscles) or in cranial motor nuclei (for head and neck muscles). The dendrites receive thousands of synaptic contacts.
2. **Axon:** a large-diameter, myelinated fiber that leaves through the ventral root. It branches within the muscle into terminal twigs.
3. **Neuromuscular junctions (NMJs):** one per muscle fiber, usually at a localized endplate region near the middle of the fiber.
4. **Muscle fibers:** typically hundreds, with fibers of a single unit distributed across a portion of the muscle rather than clustered.

A **motor neuron pool** (motor nucleus) is the set of all motor neurons innervating one muscle. These neurons are arranged in a roughly columnar cluster in the spinal cord, and the pool is the final common path of the motor system.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="100%" role="img" aria-labelledby="mu-title">
<title id="mu-title">Structure of a Motor Unit (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Structure of a Motor Unit (svg_diagram)</text>
<g stroke="currentColor" stroke-width="1.5" fill="none" opacity="0.7">
<line x1="70" y1="168" x2="40" y2="140" /><line x1="72" y1="178" x2="36" y2="176" /><line x1="72" y1="204" x2="36" y2="214" /><line x1="78" y1="214" x2="52" y2="244" /><line x1="96" y1="162" x2="90" y2="126" /><line x1="110" y1="170" x2="128" y2="136" />
</g>
<circle cx="92" cy="190" r="28" fill="#8e44ad" fill-opacity="0.75" stroke="currentColor" stroke-width="1.5" />
<text x="92" y="262" text-anchor="middle" font-size="12" fill="currentColor">Soma and dendrites</text>
<text x="92" y="278" text-anchor="middle" font-size="12" fill="currentColor">(ventral horn)</text>
<line x1="120" y1="190" x2="262" y2="190" stroke="currentColor" stroke-width="3" />
<g fill="#f1c40f" fill-opacity="0.85" stroke="currentColor" stroke-width="1">
<rect x="136" y="183" width="26" height="14" rx="6" /><rect x="170" y="183" width="26" height="14" rx="6" /><rect x="204" y="183" width="26" height="14" rx="6" />
</g>
<text x="190" y="170" text-anchor="middle" font-size="12" fill="currentColor">Myelinated axon</text>
<g stroke="currentColor" stroke-width="1" fill="#95a5a6" fill-opacity="0.3" stroke-dasharray="4 3">
<rect x="420" y="104" width="270" height="26" rx="13" /><rect x="420" y="184" width="270" height="26" rx="13" /><rect x="420" y="264" width="270" height="26" rx="13" />
</g>
<g stroke="currentColor" stroke-width="1.2" fill="#e74c3c" fill-opacity="0.55">
<rect x="420" y="64" width="270" height="26" rx="13" /><rect x="420" y="144" width="270" height="26" rx="13" /><rect x="420" y="224" width="270" height="26" rx="13" /><rect x="420" y="304" width="270" height="26" rx="13" />
</g>
<g fill="none" stroke="#2471a3" stroke-width="2.5">
<path d="M262,190 C350,190 400,77 480,77" /><path d="M262,190 C350,190 400,157 480,157" /><path d="M262,190 C350,190 400,237 480,237" /><path d="M262,190 C350,190 400,317 480,317" />
</g>
<g fill="#2471a3"><circle cx="480" cy="77" r="6" /><circle cx="480" cy="157" r="6" /><circle cx="480" cy="237" r="6" /><circle cx="480" cy="317" r="6" /></g>
<circle cx="262" cy="190" r="4" fill="#2471a3" />
<text x="340" y="360" text-anchor="middle" font-size="12" fill="currentColor">Axon branches (terminal twigs)</text>
<rect x="60" y="352" width="14" height="14" fill="#e74c3c" fill-opacity="0.55" stroke="currentColor" />
<text x="82" y="364" font-size="12" fill="currentColor">Fibers of this unit (contract together)</text>
<rect x="60" y="374" width="14" height="14" fill="#95a5a6" fill-opacity="0.3" stroke="currentColor" stroke-dasharray="3 2" />
<text x="82" y="386" font-size="12" fill="currentColor">Intermingled fibers of other units</text>
<circle cx="440" cy="364" r="6" fill="#2471a3" />
<text x="454" y="368" font-size="12" fill="currentColor">Neuromuscular junction</text>
</svg>

### Innervation Ratio and Motor Unit Size

The **innervation ratio** is the number of muscle fibers per motor neuron:

$$IR = \frac{N_{fibers}}{N_{motor\ neurons}}$$

A low ratio indicates fine control, while a high ratio indicates coarse, powerful control. The mean ratio varies by more than two orders of magnitude between muscles. The ratio also varies widely **within** a single muscle, because the largest units can contain many times more fibers than the smallest.

| Muscle (human, classical estimates) | Approximate fibers per motor unit | Functional implication |
| --- | --- | --- |
| Extraocular (e.g., lateral rectus) | About 3–10 | Very fine positional control |
| Platysma | About 25 | Fine control |
| Lumbricals (hand) | About 100 | Fine manipulation |
| First dorsal interosseous | About 300–400 | Precision grip |
| Tibialis anterior | About 500–600 | Moderate |
| Medial gastrocnemius | About 1,600–2,000 | Powerful, coarse |

These values come from histological and electrophysiological estimates. They vary by method, subject, and muscle region, so treat them as orders of magnitude.

Motor unit force is the product of fiber number and fiber force:

$$F_{0,unit} = \sigma \cdot n \cdot A_{fiber}$$

Here $\sigma$ is the **specific tension** of muscle (force per cross-sectional area, roughly 20–30 N/cm² in mammalian skeletal muscle, with the exact value depending on method), $n$ is the number of fibers, and $A_{fiber}$ is mean fiber cross-sectional area. Because larger motor neurons tend to innervate more and larger fibers, unit force correlates with motor neuron size. Peak twitch force across units in a muscle commonly spans about two orders of magnitude, from the smallest to the largest.

### Motor Unit Territory and Fiber Distribution

- A unit's fibers occupy a **territory** that is a sizable fraction of the muscle cross-section. Estimates range from roughly 10% to 30% or more depending on muscle and species.
- Within the territory, fibers of a unit are **intermingled** with fibers of many other units. A given region of muscle may contain fibers from dozens of different units, in a mosaic pattern.
- All fibers of a unit share a similar phenotype (fiber type), so the mosaic pattern reflects mixed fiber types among neighboring fibers.
- Intermingling spreads the force of each unit over a wider area of the muscle and its tendon. It also means that a single unit's fibers act in parallel with, and are mechanically coupled to, fibers of other units through connective tissue.
- In long muscles, fibers may not span the entire muscle length. Force from short fibers in series is transmitted laterally through the extracellular matrix to neighboring fibers and to the tendon.

### Neuromuscular Transmission

1. A motor neuron action potential propagates down the axon at roughly 50–120 m/s, depending on diameter, species, and nerve.
2. Depolarization of the presynaptic terminal opens voltage-gated Ca²⁺ channels, and acetylcholine (ACh) is released from synaptic vesicles by exocytosis.
3. ACh binds postsynaptic **nicotinic acetylcholine receptors** (nAChRs), a ligand-gated cation channel. The resulting **endplate potential (EPP)** depolarizes the muscle fiber.
4. The EPP normally exceeds the threshold for a muscle fiber action potential. The ratio of EPP amplitude to threshold depolarization is the **safety factor**, usually estimated at about 3–5 in healthy mammalian muscle. This explains the one-to-one transmission.
5. The muscle action potential spreads along the sarcolemma and into the T-tubules. In skeletal muscle, voltage-sensing DHPR (Cav1.1) is mechanically coupled to the ryanodine receptor RyR1 on the sarcoplasmic reticulum, releasing Ca²⁺ and initiating contraction.
6. ACh is removed by acetylcholinesterase in the synaptic cleft.

Pathologies that reduce the safety factor (for example, myasthenia gravis, with fewer functional nAChRs) cause transmission failure in some fibers, which produces fatigable weakness. Under repetitive firing, the effect becomes more evident as presynaptic ACh release declines.

### Motor Unit Types

Motor units are classified by their mechanical properties, most commonly using the **Burke classification** from studies on cat hindlimb muscles. It uses twitch speed, tetanic force, and resistance to a standardized fatigue test. Human motor units fit the same general pattern, though their numerical values differ and the classification is often applied with histochemical or myosin-heavy-chain (MHC) analysis.

| Property (mammalian, approximate) | S (slow) | FR (fast, fatigue-resistant) | FI (fast, intermediate) | FF (fast, fatigable) |
| --- | --- | --- | --- | --- |
| Typical muscle fiber type | Type I (MHC-I, gene *MYH7*) | Type IIa (*MYH2*) | Intermediate IIa/IIx | Type IIx (*MYH1*); IIb (*MYH4*) in many rodents |
| Metabolic profile | Oxidative | Oxidative–glycolytic | Mixed | Glycolytic |
| Twitch contraction time | Long (roughly 60–110 ms) | Short (roughly 20–50 ms) | Short | Shortest (roughly 20–40 ms) |
| Peak twitch and tetanic force | Smallest | Intermediate | Intermediate–large | Largest |
| Fatigue resistance | Very high | High | Intermediate | Low |
| Fibers per unit | Fewest | Intermediate | Intermediate–many | Most |
| Motor neuron soma / axon size | Smallest | Intermediate | Intermediate–large | Largest |
| Axonal conduction velocity | Slowest | Intermediate | Intermediate–fast | Fastest |
| Motor neuron input resistance | Highest | Intermediate | Intermediate–low | Lowest |
| Motor neuron rheobase | Lowest | Intermediate | Intermediate–high | Highest |
| Afterhyperpolarization (AHP) | Longest | Intermediate | Short | Shortest |
| Recruitment threshold | Lowest | Low–moderate | Moderate–high | Highest |

The correspondence between Burke types and histochemical fiber types is approximate. Muscles also differ in their composition. For example, human soleus is predominantly type I (often cited as about 70–90%), whereas vastus lateralis is a mixed muscle with roughly equal proportions of slow and fast fibers (variable between individuals).

```mermaid
flowchart LR
    S["S: slow, fatigue-resistant"] -->|"increasing force demand"| FR["FR: fast, fatigue-resistant"]
    FR --> FI["FI: fast, intermediate"]
    FI --> FF["FF: fast, fatigable"]
    S -.-> P1["Low threshold, small, endurance tasks"]
    FF -.-> P2["High threshold, large, brief powerful tasks"]
```

**Motor neuron control of muscle phenotype.** Fiber type is partly set by the motor neuron. In cross-innervation experiments on cats (Buller, Eccles, and Eccles, 1960), switching the nerve supply between fast and slow muscles shifted contractile properties toward those of the donor nerve's original target. Chronic low-frequency electrical stimulation of a fast muscle drives conversion toward a slower, more oxidative phenotype (Salmons and Vrbová, 1969). The mechanism is an activity-dependent regulation of gene expression, with prolonged firing patterns of the motor neuron as a key signal. The ranges of conversion are species- and protocol-dependent.

### Contractile Properties of a Motor Unit

#### The Twitch

A single action potential in the motor neuron produces a **twitch**, a brief contraction. Twitch parameters include:

- **Peak twitch force** ($P_t$)
- **Contraction time (time-to-peak, $T_{c}$)**
- **Half-relaxation time**

A convenient mathematical description of the twitch uses a critically damped impulse response with time-to-peak $T$:

$$h(t) = \frac{t}{T}\exp\left(1 - \frac{t}{T}\right), \quad t \ge 0$$

This function peaks at $h(T) = 1$. For a train of spikes at times $t_k$, force is the linear sum of scaled, time-shifted twitches:

$$F_{unit}(t) = P_t \sum_k h(t - t_k)$$

This linear model is a useful approximation. Real units show **nonlinear** summation, in which higher stimulation frequencies yield a proportionally larger force than linear summation predicts.

#### Summation, Unfused and Fused Tetanus

When the interval between successive action potentials is shorter than the twitch duration, twitches overlap and add.

| Firing regime | Description | Mechanical result |
| --- | --- | --- |
| Low rate | Interspike interval longer than twitch duration | Distinct, separate twitches (force oscillates fully) |
| Intermediate rate | Interval shorter than twitch duration | **Unfused tetanus**, with ripple on top of a mean force |
| High rate | Interval much shorter than twitch duration | **Fused tetanus**, smooth force near the unit's maximum |

Slow units have long twitches and fuse at low rates (roughly 10–20 Hz). Fast units have shorter twitches and require higher rates (often 40–80 Hz or more in animal preparations). Human units in voluntary contractions typically operate in a partially fused regime, and the summation of many asynchronously discharging units smooths whole-muscle force.

#### Force–Frequency Relationship

The relationship between steady stimulation rate $f$ and force is sigmoidal. A common empirical description is the Hill-type equation:

$$\frac{F}{F_{max}} = \frac{f^{h}}{f^{h} + f_{50}^{h}}$$

Here $f_{50}$ is the rate giving half-maximal force and $h$ is the steepness. The steep midrange means force is most sensitive to rate in the mid-frequency region. Slow units have a leftward-shifted curve (low $f_{50}$) compared with fast units. The curve also depends on muscle length, temperature, fatigue state, and potentiation.

#### Other Mechanical Phenomena

- **Catch-like property:** a brief high-frequency burst (a doublet with an interval of about 5–10 ms at the start of a train) can enhance force and rate of force development beyond what a constant-rate train yields. This effect is observed in animal preparations and in human muscle, and it is believed to be linked to Ca²⁺ handling and cross-bridge dynamics.
- **Post-activation potentiation:** twitch force increases after a brief prior contraction, a result of phosphorylation of myosin regulatory light chains (sensitizing the thin-filament activation to Ca²⁺) and other mechanisms.
- **Sag:** in some fast units, force declines during an unfused tetanus at a constant low stimulation rate. It was historically used in unit classification.
- **Latch-like and length dependence:** force depends on sarcomere length, which changes with joint angle and tendon compliance (see the mechanics section).

### Motor Neuron Properties

The electrical properties of motor neurons determine recruitment order and firing patterns.

#### Input Resistance and Rheobase

By Ohm's law, a synaptic current $I_{syn}$ produces a steady-state depolarization:

$$\Delta V = I_{syn} \cdot R_{in}$$

To reach spike threshold, a depolarization of $\Delta V_{th} = V_{th} - V_{rest}$ (typically on the order of 10–20 mV) is needed. The minimal steady current that does this is the **rheobase current**:

$$I_{rheo} = \frac{V_{th} - V_{rest}}{R_{in}}$$

Small motor neurons have a small membrane area and therefore high $R_{in}$ and low $I_{rheo}$, whereas large motor neurons have low $R_{in}$ and high $I_{rheo}$. A shared synaptic drive therefore brings small neurons to threshold first.

#### Afterhyperpolarization (AHP)

After each spike, K⁺ conductances (including Ca²⁺-activated K⁺ channels) produce an afterhyperpolarization. Its duration sets how long before the next spike can occur. A long AHP (slow-type motor neurons) limits the maximal firing rate and yields a low-frequency match to the slow twitch. A short AHP (fast-type motor neurons) permits high firing rates matched to short twitches. This correspondence between neuron and muscle fiber properties is sometimes called **motor unit matching**.

#### Frequency–Current (f–I) Relationship

When injected with a slowly increasing current, a motor neuron begins to fire at a minimal rate (often near 5–10 Hz in humans), and its rate increases approximately linearly with current in a **primary range**. In many motor neurons, a steeper **secondary range** follows, and **spike-frequency adaptation** causes the rate to decline over time during constant drive.

#### Persistent Inward Currents (PICs)

Voltage-gated persistent Na⁺ channels and L-type Ca²⁺ channels (Cav1.3) in dendrites generate **persistent inward currents** (PICs). These:

- Amplify and prolong synaptic input (gain increases of a few-fold).
- Cause **hysteresis** in the f–I relationship: a motor neuron recruited by a rising input continues firing at a lower input level on the way down.
- Are strongly facilitated by brainstem monoamines (serotonin and norepinephrine) and shaped by inhibition.

PIC magnitude is often estimated in humans using the paired motor unit analysis method ($\Delta F$), which measures the difference in the firing rate of a lower-threshold unit at the recruitment and de-recruitment of a higher-threshold unit. These estimates carry methodological assumptions.

### Recruitment

#### Henneman's Size Principle

In the 1950s and 1960s, Elwood Henneman and colleagues showed in cats that increasing reflex or voluntary drive recruits motor neurons in order of increasing size. The **size principle** states that, for a given synaptic input, motor neurons are recruited from smallest to largest. This corresponds approximately to the order S → FR → FI → FF. In human voluntary contractions, single-unit recordings (starting in the 1970s) confirmed orderly recruitment, with unit force and twitch speed correlated to recruitment threshold.

**Functional consequences:**

- Low force tasks (posture, slow walking) use the smallest, most fatigue-resistant units, which minimizes metabolic cost and fatigue.
- Units are recruited in the order that matches the increasing force requirements.
- The control signal can be simple: the central nervous system does not need to select individual motor neurons, since a common descending command to the pool suffices and the pool's own properties set the order.
- The relative force increment due to each newly recruited unit is approximately a constant fraction of the current force, which supports a roughly constant resolution of force control (a Weber-like property).

**Recruitment threshold distribution.** Most units in a pool have low thresholds, and thresholds rise approximately exponentially with rank. Many units are recruited at low force, with the few largest units recruited near maximal force. The classical description is:

$$RTE_i = \exp\left(\frac{i}{n}\ln RR\right), \quad i = 1, \ldots, n$$

Here $RTE_i$ is the recruitment threshold excitation of the $i$-th unit, $n$ is the pool size, and $RR$ is the recruitment range (ratio between highest and lowest thresholds, with values of about 30–100 used in modeling).

#### Recruitment Range Differs Between Muscles

| Muscle (classical estimates) | Approximate force at which recruitment is complete |
| --- | --- |
| Hand and small muscles (e.g., adductor pollicis, first dorsal interosseous) | About 50–70% of maximal voluntary contraction (MVC) |
| Large proximal muscles (e.g., biceps brachii, deltoid, quadriceps) | About 80–90% of MVC |

Smaller muscles therefore rely more on rate coding at high forces. These figures vary with the method, subject, and task.

#### Exceptions and Task Dependence

The size principle is a robust average rule, but variations exist:

- **Cutaneous stimulation:** in some hand muscles, stimulating skin afferents has been reported to produce a reversal or reorganization of the normal recruitment order.
- **Ballistic contractions:** units are recruited quickly with very high initial firing rates and may have lower apparent recruitment thresholds in terms of force.
- **Lengthening (eccentric) contractions and different muscle lengths:** altered recruitment thresholds have been reported, though findings are debated and task-specific.
- **Compartmentalized muscles:** different parts of a muscle (neuromuscular compartments) may be selectively activated by different tasks or joint angles.
- **Electrical nerve stimulation (clinical and functional):** recruitment is typically in **reverse** order (larger axons have lower thresholds to external stimuli), so large, fast, fatigable units activate first. Because they are synchronized and non-physiological, this contributes to rapid fatigue with functional electrical stimulation.

**Locomotion.** In animal studies of walking, trotting, and galloping, recruitment of different units in ankle extensors increases with locomotor speed. Slow-type units are recruited at slow speeds, and fast-type units are added at faster speeds and in the burst demand of jumping.

### Rate Coding

**Rate coding** (frequency modulation) is the variation of the discharge rate of already-recruited motor units.

- In human voluntary contractions, motor units usually begin firing at about 5–10 Hz when recruited.
- Rate increases with force. Maximal sustained rates are typically about 20–50 Hz (varying by muscle, with higher values in small hand muscles and lower in large limb muscles).
- During rapid or ballistic contractions, brief initial rates may exceed 60–100 Hz. Doublets (two spikes at short intervals) exploit the catch-like property to increase the rate of force development.
- The relationship between force and mean discharge rate is approximately linear over a wide range, with later-recruited units showing lower rates at a given force than earlier-recruited ones.

**Onion-skin phenomenon.** At any given force, the earliest-recruited (low-threshold) units fire fastest, and later-recruited units fire more slowly. When the discharge-rate traces for units of increasing threshold are plotted against force, they appear in layers like an onion. This ordering is consistent with the properties of motor neuron pools receiving a shared drive. The long-twitch, low-threshold units reach fused force at lower rates, while high-threshold fast units reach high force at higher rates but spend little of their range in a low-rate regime.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="100%" role="img" aria-labelledby="rc-title">
<title id="rc-title">Recruitment and Rate Coding Schematic (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Recruitment and Rate Coding Schematic (svg_diagram)</text>
<line x1="80" y1="60" x2="80" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="80" y1="330" x2="670" y2="330" stroke="currentColor" stroke-width="1.5" />
<g stroke="currentColor" stroke-width="1" opacity="0.5">
<line x1="76" y1="330" x2="80" y2="330" /><line x1="76" y1="265" x2="80" y2="265" /><line x1="76" y1="200" x2="80" y2="200" /><line x1="76" y1="135" x2="80" y2="135" /><line x1="76" y1="70" x2="80" y2="70" />
<line x1="80" y1="330" x2="80" y2="335" /><line x1="225" y1="330" x2="225" y2="335" /><line x1="370" y1="330" x2="370" y2="335" /><line x1="515" y1="330" x2="515" y2="335" /><line x1="660" y1="330" x2="660" y2="335" />
</g>
<g font-size="12" fill="currentColor" text-anchor="end">
<text x="72" y="334">0</text><text x="72" y="269">10</text><text x="72" y="204">20</text><text x="72" y="139">30</text><text x="72" y="74">40</text>
</g>
<g font-size="12" fill="currentColor" text-anchor="middle">
<text x="80" y="350">0</text><text x="225" y="350">25</text><text x="370" y="350">50</text><text x="515" y="350">75</text><text x="660" y="350">100</text>
</g>
<text x="370" y="376" text-anchor="middle" font-size="12" fill="currentColor">Muscle force (% of maximal voluntary contraction)</text>
<text transform="rotate(-90 26 195)" x="26" y="195" text-anchor="middle" font-size="12" fill="currentColor">Motor unit firing rate (Hz)</text>
<polyline points="109,278 660,102" fill="none" stroke="#1f77b4" stroke-width="3" />
<polyline points="196,278 660,148" fill="none" stroke="#2ca02c" stroke-width="3" />
<polyline points="341,278 660,187" fill="none" stroke="#ff7f0e" stroke-width="3" />
<polyline points="515,278 660,226" fill="none" stroke="#d62728" stroke-width="3" />
<g fill="currentColor"><circle cx="109" cy="278" r="4" /><circle cx="196" cy="278" r="4" /><circle cx="341" cy="278" r="4" /><circle cx="515" cy="278" r="4" /></g>
<text x="112" y="298" font-size="12" fill="currentColor">Unit 1 recruited</text>
<text x="199" y="262" font-size="12" fill="currentColor">Unit 2 recruited</text>
<text x="344" y="298" font-size="12" fill="currentColor">Unit 3 recruited</text>
<text x="518" y="298" font-size="12" fill="currentColor">Unit 4 recruited</text>
<text x="560" y="84" font-size="12" fill="#1f77b4">Unit 1: lowest threshold</text>
<text x="560" y="130" font-size="12" fill="#2ca02c">Unit 2</text>
<text x="560" y="170" font-size="12" fill="#ff7f0e">Unit 3</text>
<text x="590" y="214" font-size="12" fill="#d62728">Unit 4: highest threshold</text>
<text x="370" y="52" text-anchor="middle" font-size="12" fill="currentColor">Schematic onion-skin pattern (linear idealization, values illustrative)</text>
</svg>

### Combining Recruitment and Rate Coding

Whole-muscle force is the sum of the forces of the active units:

$$F_{muscle}(t) = \sum_{i=1}^{N} F_i(t)$$

The linear sum is an approximation. Fibers are coupled mechanically, and force transmission occurs through connective tissue, so real muscles show deviations.

**Relative contributions.** At low force, force increases mainly from recruitment. At higher force in large muscles, recruitment completes at a high fraction of MVC, and the final increments come from rate coding. In small muscles, rate coding carries a larger share across the whole range.

#### A Simplified Population Model

A widely used computational framework (a family of models including the Fuglevand–Winter–Patla model) represents the pool using a small number of parameters. A simplified formulation:

1. **Recruitment thresholds:** exponentially distributed, as in $RTE_i$ above.
2. **Peak twitch forces:** $P_i = \exp\left(\frac{i}{n}\ln RP\right)$, where $RP$ is the range of peak twitch forces (for example, 100).
3. **Contraction times:** inversely related to twitch force, so that the weakest unit has the longest contraction time $T_L$ and the strongest has $T_L / RT$. One form is $T_i = T_L \, P_i^{-\ln(RT)/\ln(RP)}$, where $RT$ is the range of contraction times (for example, 3).
4. **Firing rate:** for a common excitatory drive $E(t)$, a unit with $E \ge RTE_i$ fires at

$$FR_i = MFR + g\,(E - RTE_i)$$

where $MFR$ is the minimum firing rate and $g$ is the gain, up to a peak firing rate limit $PFR_i$.

5. **Interspike interval variability:** stochastic, with a coefficient of variation of about 20%.

6. **Force:** a nonlinear sum of twitches shaped by the twitch function.

These models are used to study force steadiness, EMG–force relations, and the effects of motor neuron loss. Parameter values are illustrative and vary between studies.

**Example: threshold and twitch-force distribution (Python)**

```python
import math

n = 120        # number of motor units in the pool
RR = 30.0      # recruitment range
RP = 100.0     # range of peak twitch forces

print(f"{'unit':>4}  {'thr (%max)':>10}  {'rel twitch':>10}")
for i in (1, 30, 60, 90, 120):
    rte = math.exp(math.log(RR) * i / n)   # recruitment threshold excitation
    thr = 100 * rte / RR                   # as % of the last unit's threshold
    p = math.exp(math.log(RP) * i / n)     # relative peak twitch force
    print(f"{i:>4}  {thr:>10.2f}  {p:>10.2f}")
```

**Output**



```
unit  thr (%max)  rel twitch
   1        3.43        1.04
  30        7.80        3.16
  60       18.26       10.00
  90       42.73       31.62
 120      100.00      100.00
```

The output shows the characteristic skew: half the pool (units 1 to 60) is recruited by about 18% of the maximal drive, and the top quarter of the pool is recruited only in the upper part of the range. The strongest units are about 100 times stronger than the weakest.

### Neural Circuits and Descending Control

The motor neuron pool receives convergent input from many sources:

```mermaid
flowchart TD
    CX["Motor cortex: corticospinal tract"] --> MN["Alpha motor neuron pool"]
    BS["Brainstem: reticulospinal, vestibulospinal, rubrospinal"] --> MN
    MOD["Monoaminergic neuromodulation: serotonin, norepinephrine"] -.->|"adjusts excitability and PICs"| MN
    INT["Spinal interneurons and central pattern generators"] --> MN
    MN --> MU["Muscle fibers of the motor unit"]
    MU --> MS["Muscle spindle: Ia and II afferents"]
    MU --> GTO["Golgi tendon organ: Ib afferents"]
    MS -->|"monosynaptic excitation"| MN
    MS --> IaIN["Ia inhibitory interneuron"]
    IaIN -->|"reciprocal inhibition of antagonist pool"| ANT["Antagonist motor neurons"]
    GTO --> IbIN["Ib interneurons"]
    IbIN --> MN
    MN -->|"recurrent collateral"| REN["Renshaw cell"]
    REN -->|"recurrent inhibition"| MN
```

| Source | Main role in force control |
| --- | --- |
| Corticospinal tract | Voluntary command, especially for fine distal movements. Includes monosynaptic projections to motor neurons of hand muscles in primates |
| Reticulospinal and vestibulospinal tracts | Posture, locomotion, gross limb and trunk control, anticipatory adjustments |
| Rubrospinal tract | Limb movement (more prominent in non-human mammals) |
| Muscle spindle Ia and II afferents | Report muscle length and rate of change. Ia afferents monosynaptically excite homonymous motor neurons (stretch reflex) |
| Golgi tendon organs (Ib afferents) | Report muscle force through in-series tendon tension. They can inhibit (autogenic inhibition) or excite, depending on the task, for example during locomotion |
| Renshaw cells | Recurrent inhibition by motor axon collaterals, limiting motor neuron discharge and shaping the pool's output |
| Reciprocal Ia inhibitory interneurons | Relax antagonists during agonist activation |
| Presynaptic inhibition | Modulates sensory transmission and gain |
| Neuromodulators | Regulate motor neuron excitability and PIC amplitude |

**Gamma motor neurons** innervate intrafusal fibers of muscle spindles and maintain spindle sensitivity during contraction. They are usually coactivated with alpha motor neurons (**alpha–gamma coactivation**) so that spindles keep signaling when the muscle shortens. Beta motor neurons innervate both intrafusal and extrafusal fibers.

**Common drive and shared input.** Motor neurons of a pool receive highly overlapping synaptic input, which results in correlated low-frequency modulation of discharge rates ("common drive"). This correlation allows the pool to behave nearly as a single controlled element, with force determined largely by the shared input, while independent noise components are filtered by the muscle.

### Force Variability and Steadiness

Even during an intended constant force, force fluctuates. Quantification uses the **coefficient of variation** of force:

$$CV_F = \frac{\sigma_F}{\mu_F} \times 100\%$$

Typical values for isometric contractions are on the order of 1–5% and often decline with force up to moderate levels. This depends on muscle, task, and age.

**Sources of variability:**

- **Motor unit discharge variability:** the interspike intervals show a coefficient of variation of about 15–25% in steady human contractions.
- **Common low-frequency drive (below about 5 Hz):** the main determinant of force fluctuations, since it modulates all units together.
- **Independent noise:** averaged out in large pools. For $N$ independent, identical units, the relative variability of summed force is approximately:

$$CV_F \approx \frac{CV_{ISI}}{\sqrt{N}}$$

- **Oscillatory components:** physiological tremor (roughly 8–12 Hz, from mechanical resonance and reflex loop contributions) and corticomuscular coherence in the beta band (roughly 15–30 Hz).
- **Signal-dependent noise:** the standard deviation of motor commands increases with command amplitude.

Aging, neuropathy, and some neurological diseases increase force fluctuations. Reduced motor unit number and altered common input are among the proposed contributors, and the relative contributions are still being studied.

### Muscle Mechanics that Shape Force Output

Neural drive determines activation, but force output is also shaped by muscle properties.

- **Force–length relationship:** active force depends on sarcomere length because of filament overlap. Maximal active force occurs near an optimal sarcomere length of about 2.2–2.5 µm in human skeletal muscle.
- **Force–velocity relationship:** force falls as shortening velocity rises, and is higher for lengthening. The classical Hill relation is

$$(F + a)(v + b) = (F_0 + a)\,b$$

where $F_0$ is isometric force, $v$ is shortening velocity, and $a$ and $b$ are constants. Fast units have a higher maximal shortening velocity than slow units.

- **Architecture:** pennation angle, physiological cross-sectional area (PCSA), and fascicle length determine force capacity and excursion. Larger PCSA yields greater force and longer fibers yield greater excursion and velocity.
- **Series elasticity:** tendon compliance stores and releases energy and decouples fiber length changes from joint motion.
- **Force transmission:** forces transmitted through intramuscular connective tissue (myofascial transmission) coupled with the intermingled organization means unit force is not simply additive at the tendon.
- **Activation dynamics:** Ca²⁺ release and uptake and cross-bridge kinetics create a low-pass filter between neural command and force, with a time constant of tens of milliseconds.

### Fatigue

**Fatigue** is a reduction in the ability to generate force or power during sustained activity. Causes are divided into **central** (reduced voluntary activation from the nervous system) and **peripheral** (failure at or distal to the NMJ).

| Level | Examples of mechanisms |
| --- | --- |
| Central | Decreased cortical output or motor neuron excitability, reduced firing rates, inhibitory feedback from group III and IV afferents |
| Neuromuscular transmission | Reduced ACh release or sarcolemmal excitability (for example, K⁺ accumulation) |
| Excitation–contraction coupling | Impaired SR Ca²⁺ release |
| Cross-bridges and metabolism | Accumulation of inorganic phosphate and H⁺, reduced force per cross-bridge, depletion of substrates |

**Motor unit adaptations during sustained submaximal contractions:**

- Fatigue-prone units lose force, and the nervous system recruits additional, higher-threshold units to maintain the target force.
- Firing rates of active units often decline (consistent with the concept of "muscle wisdom," in which firing rate matches the slowing of muscle contractile properties), though this is not universal.
- S and FR units resist fatigue because of oxidative metabolism, whereas FF units fatigue quickly. The size principle therefore preserves fatigable units for brief, high-force demands.

### Adaptation, Training, Aging, and Disuse

**Resistance training.** Early strength gains (first weeks) occur before substantial hypertrophy and are attributed largely to neural adaptations: increased voluntary activation, increased motor unit firing rates, more doublets, changes in agonist–antagonist coordination, and altered motor unit synchronization. The relative importance of each factor is debated. Later gains involve muscle fiber hypertrophy, increasing the force per unit.

**Endurance training.** Increases oxidative capacity and capillary density and shifts fibers from IIx toward IIa. Whole-muscle fiber-type shifts between type I and II are smaller and more variable in humans.

**Disuse and immobilization.** Decrease voluntary activation, firing rates, and muscle mass, and may impair NMJ function.

**Aging.** After roughly the sixth decade, motor neurons and motor units are progressively lost in many muscles (the reported magnitudes vary, and substantial losses in some muscles by the eighth to ninth decade have been described). Surviving motor neurons reinnervate orphaned fibers by collateral sprouting, producing fewer, larger units with fiber-type grouping. Fast units, which lose connectivity more readily, may be preferentially affected [Inference: supported by several human and animal studies but variable across muscles]. Net consequences include reduced strength and power, slower force development, and increased force variability.

### Clinical and Diagnostic Aspects

#### Electromyography (EMG)

The extracellular **motor unit action potential (MUAP)** is the spatial and temporal sum of action potentials of the unit's fibers near the electrode.

| MUAP feature | Meaning |
| --- | --- |
| Amplitude | Related to the number and proximity of fibers near the electrode, and to fiber diameter |
| Duration | Related to the spatial spread of fibers' endplates and the territory |
| Phases / turns | Increased with desynchronized fiber firing |
| Firing pattern | Recruitment order, rate, and interference pattern |

**Neuropathic versus myopathic patterns (typical):**

| Feature | Neurogenic (e.g., ALS, nerve injury) | Myopathic (e.g., muscular dystrophy) |
| --- | --- | --- |
| MUAP size | Large amplitude and long duration (reinnervated, enlarged units) | Small amplitude and short duration |
| Recruitment | Reduced (few units firing rapidly) | Early (many units for little force) |
| Spontaneous activity | Fibrillation potentials and positive sharp waves (from denervated fibers), fasciculations | Occasionally present in inflammatory or severe myopathies |
| Histology | Fiber-type grouping and grouped atrophy | Fiber size variation, necrosis, fibrosis |

#### Other Tests and Methods

| Method | Application |
| --- | --- |
| Needle EMG | Individual MUAP morphology and recruitment |
| High-density surface EMG decomposition | Noninvasive identification of many individual motor unit spike trains, firing rates, and recruitment thresholds |
| Motor unit number estimation (MUNE) | Estimates the number of functioning units, used for tracking progression in motor neuron diseases |
| Nerve conduction studies | Axonal conduction velocity, amplitude, and latency |
| Repetitive nerve stimulation | Detects NMJ transmission defects (decrement or increment) |
| H-reflex and M-wave | Tests Ia–motor neuron pathway excitability. The ratio $H_{max}/M_{max}$ is a rough index of the fraction of the pool recruited reflexively |
| Twitch interpolation | Estimates voluntary activation by superimposing electrical stimulation on voluntary effort |
| Muscle biopsy and histochemistry | Fiber types, grouping, atrophy |

#### Representative Disorders

| Condition | Site of pathology | Effect on motor units |
| --- | --- | --- |
| Amyotrophic lateral sclerosis (ALS) | Upper and lower motor neurons | Progressive motor neuron death, reinnervation, fasciculations. Weakness may appear only after substantial compensatory sprouting, whose extent varies |
| Spinal muscular atrophy | Lower motor neurons (*SMN1* deficiency) | Motor neuron loss and proximal weakness |
| Poliomyelitis and post-polio syndrome | Lower motor neurons | Loss of motor neurons, large reinnervated units, later decline in surviving enlarged units |
| Peripheral neuropathy | Motor axons or myelin | Slowed conduction, denervation, reinnervation |
| Myasthenia gravis | Postsynaptic NMJ (anti-AChR antibodies) | Reduced safety factor, fatigable weakness |
| Lambert–Eaton myasthenic syndrome | Presynaptic Ca²⁺ channels | Reduced ACh release, facilitation with repeated activity |
| Muscular dystrophies (e.g., Duchenne) | Muscle fiber membrane | Myopathic units with fiber loss |
| Spasticity after upper motor neuron lesion | Descending control | Altered motor neuron excitability, reflex hyperexcitability, abnormal recruitment |

### Worked Examples

**Example 1: Force of a single motor unit**

A unit has 600 fibers, each with a mean cross-sectional area of 4,000 µm² ($4 \times 10^{-9}$ m²). Specific tension is 25 N/cm² ($2.5 \times 10^{5}$ N/m²).

$$F_{0,unit} = 2.5\times10^{5} \times 600 \times 4\times10^{-9} = 0.6\ \text{N}$$

This is the maximal tetanic force. A single twitch is typically a fraction of this, depending on unit type and conditions.

**Example 2: Input resistance and rheobase**

Suppose a small, slow motor neuron has $R_{in} = 3\ \text{M}\Omega$ and a large, fast one has $R_{in} = 0.75\ \text{M}\Omega$. Both need a 15 mV depolarization to reach threshold.

$$I_{rheo,small} = \frac{15\ \text{mV}}{3\ \text{M}\Omega} = 5\ \text{nA}$$



$$I_{rheo,large} = \frac{15\ \text{mV}}{0.75\ \text{M}\Omega} = 20\ \text{nA}$$

The large neuron needs four times more current. A common synaptic input that increases gradually therefore recruits the small neuron first. These are illustrative values within the range reported for mammalian motor neurons.

**Example 3: Axonal conduction latency**

Using a rule of thumb that myelinated axon conduction velocity in m/s is about 6 times the fiber diameter in µm:

- A 12 µm axon conducts at about 72 m/s. Over 0.36 m: $t = 0.36 / 72 = 5.0$ ms.
- A 16 µm axon conducts at about 96 m/s. Over 0.36 m: $t = 0.36 / 96 = 3.75$ ms.

Larger axons (typically of fast motor units) deliver the command earlier.

**Example 4: Force–frequency relation**

For illustrative parameters $f_{50} = 15$ Hz and $h = 3$:

$$\frac{F}{F_{max}}\Big|_{8\ \text{Hz}} = \frac{8^3}{8^3 + 15^3} = \frac{512}{3887} \approx 0.13$$



$$\frac{F}{F_{max}}\Big|_{15\ \text{Hz}} = 0.50$$



$$\frac{F}{F_{max}}\Big|_{30\ \text{Hz}} = \frac{27000}{27000 + 3375} \approx 0.89$$

Doubling the rate from 15 to 30 Hz raises force from 50% to about 89% of maximum, so rate coding is most effective in the mid-frequency range.

**Example 5: Variability of summed force**

For $N = 100$ independent, identical units with $CV_{ISI} = 0.20$:

$$CV_F \approx \frac{0.20}{\sqrt{100}} = 0.02 = 2\%$$

Real force variability is usually larger because of shared low-frequency input, so this value is a lower bound under the independence assumption.

**Example 6: Interpreting an H-reflex measurement**

If $H_{max} = 3$ mV and $M_{max} = 10$ mV:

$$\frac{H_{max}}{M_{max}} = 0.30$$

About 30% of the motor neuron pool, loosely speaking, is activated by the Ia afferent volley at the best stimulus intensity. This is a coarse index, since afferent conduction, inhibitory inputs, and synchronization also influence it.

### Conclusion

The motor unit links the nervous system to muscle force. Each unit pairs a motor neuron with fibers of matched contractile properties. Orderly recruitment, grounded in the biophysics of motor neuron size, and rate coding, shaped by twitch summation and the force–frequency relationship, allow smooth force over a wide dynamic range with low metabolic cost. Common synaptic drive, spinal reflex circuits, neuromodulation, and muscle mechanics together determine precision, speed, and endurance. Damage to the motor neuron, axon, NMJ, or muscle produces recognizable changes in unit structure and firing that underpin clinical electrodiagnosis.

**Related Topics**

- Sliding filament theory and cross-bridge cycling
- Skeletal muscle fiber types and myosin heavy chain isoforms
- Excitation–contraction coupling in skeletal muscle
- Muscle spindles, Golgi tendon organs, and spinal reflexes
- Neuromuscular junction physiology and disorders
- Muscle mechanics: force–length and force–velocity relationships
- Central pattern generators and the neural control of locomotion
- Electromyography and motor unit decomposition techniques
- Motor neuron diseases and motor unit remodeling
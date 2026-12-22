## Grounding, Shielding and Isolation


### Purpose and Scope

Grounding, shielding and isolation are the three primary tools for controlling **electromagnetic interference (EMI)** and ensuring **electrical safety** in robotic and automated systems. A modern robot cell combines high-power switching (servo drives, PWM at tens of kHz with edge rates of several kV/µs), low-level analog sensing (strain gauges, thermocouples, encoders, current shunts), fast digital links (EtherCAT, CAN, USB, camera interfaces) and human-accessible metal frames. Left uncontrolled, the power stage corrupts the sensing and communication layers.

| Technique | Primary function | Addresses |
| --- | --- | --- |
| **Grounding** | Defines reference potentials and provides controlled return and fault paths | Common-impedance coupling, ground loops, safety, ESD discharge paths |
| **Shielding** | Confines or excludes electric, magnetic and radiated fields | Capacitive, inductive and radiative coupling |
| **Isolation** | Breaks conductive (galvanic) paths while still transferring information or power | Ground loops, common-mode transients, safety barriers, fault propagation |

**Key Points**

- Noise needs a **source**, a **coupling path** and a **victim**. Each technique attacks the coupling path.
- Grounding is about controlling *where currents flow*, not merely "connecting to earth".
- Shielding is only effective if the shield is terminated correctly. A badly terminated shield can become an antenna.
- Isolation is a *barrier*, and its parasitic capacitance is a coupling path of its own.

---

### Noise Coupling Mechanisms

#### Coupling Paths

| Mechanism | Governing relation | Dominant when | Primary countermeasure |
| --- | --- | --- | --- |
| Common-impedance (conductive) | $V_n = I\,Z_{shared}$ | Shared return paths, long ground wires | Separate returns, star grounding, ground planes |
| Capacitive (electric field) | $I_n = C_c\,\dfrac{dV}{dt}$ | High-$dV/dt$ aggressor, high-impedance victim | Shielding, spacing, lower victim impedance |
| Inductive (magnetic field) | $V_n = M\,\dfrac{dI}{dt}$ | High-$dI/dt$ aggressor, large loop area | Twisted pairs, reduced loop area, magnetic shielding |
| Radiated (far field) | Field strength $\propto \dfrac{I\,A\,f^2}{r}$ for small loops | Cable or trace length approaching $\lambda/10$ or more | Enclosures, filtering, shield terminations |

#### Ground Impedance Is Not Zero

A conductor has both resistance and inductance:

$$Z = R + j\omega L$$

A rule of thumb for a straight round wire or PCB trace is about 1 nH/mm (roughly 10 nH/cm). At high frequencies, the inductive term dominates.

**Example**

A 10 cm ground lead ($L \approx 100\ \text{nH}$) carries a logic return current that changes by 1 A in 10 ns ($dI/dt = 10^8\ \text{A/s}$):

$$V = L\frac{dI}{dt} = (100\times10^{-9})(10^{8}) = 10\ \text{V}$$

This "ground bounce" is induced across the lead itself. Even if the lead is "grounded", the two ends are at different potentials during switching. The figure is approximate because real loops include mutual inductance and current spreading.

---

### Grounding

#### Ground Types

| Ground type | Role | Typical connection |
| --- | --- | --- |
| **Protective Earth (PE)** | Fault-current path so protective devices trip and touch voltage stays safe | Green/yellow conductor to mains earth, bonded to every exposed conductive part |
| **Chassis / frame ground** | Metal enclosure, robot frame, cable shield collection point | Bonded to PE at low impedance |
| **Signal (0 V) ground** | Reference for analog and digital signals | Star-connected to a single reference point |
| **Power (return) ground** | High-current return for motors, brakes, actuators | Kept on separate heavy conductors; joined at the star point |
| **Functional earth** | Non-safety earth connection used for EMC, for example filter capacitors to frame | Short, wide bonds to frame |

**Key Points**

- Safety earth and signal ground have different jobs. Never use the PE conductor as a signal return carrying operating current.
- The bond between frame and PE must be low-resistance and durable (star washers, removal of paint or anodizing at contact points, no painted hinges as the only path).
- Whether the signal ground is tied to PE at all is a *design decision*. A floating ground (isolated) and a ground-referenced system behave differently and must be analyzed separately.

#### Grounding Topologies

**1. Single-point (series and parallel) grounding**

- *Series (daisy-chain)*: Simplest, but each stage shares impedance with all others. Acceptable only when all circuits have similar current levels.
- *Parallel (star)*: Each circuit has its own return to a common star point. It eliminates shared impedance, but the leads grow long and inductive at high frequency.
- Best for low frequencies (roughly below 1 MHz is a common rule of thumb [Inference: the exact crossover depends on cable length and layout]).

**2. Multipoint grounding**

- Each circuit connects to the nearest point of a low-inductance reference plane.
- Best for high frequencies and digital boards, where plane inductance is very low.

**3. Hybrid grounding**

- Capacitors or ferrite beads make a connection look single-point at low frequency and multipoint at high frequency. For example, a shield tied directly at one end and through a capacitor at the other.

| Topology | Best frequency range | Advantage | Drawback |
| --- | --- | --- | --- |
| Series single-point | DC to kHz | Simple wiring | Common-impedance coupling |
| Parallel (star) single-point | DC to about 1 MHz | No shared impedance | Long leads, inductive at high frequency |
| Multipoint | Above about 1 MHz | Low inductance via planes | Loop currents at low frequency |
| Hybrid | Wideband | Combines the benefits | Needs careful component choice |

#### Ground Loops

A ground loop forms when two or more ground connections create a closed conductive path. Two mechanisms matter:

1. **Conductive loop**: A potential difference $\Delta V_{gnd}$ between two ground points (from return currents or safety earth leakage) drives current through signal shields or returns and appears in series with the signal.
2. **Magnetic induction**: A time-varying flux $\Phi$ through the loop area $A$ induces

$$V_{loop} = -\frac{d\Phi}{dt} = -A\frac{dB}{dt}$$

**Example (Output)**

An analog sensor measured at a remote controller sees a 50 Hz ground offset of 50 mV between the sensor and controller grounds. With a differential input of CMRR = 80 dB (a factor of $10^4$):

$$V_{err} = \frac{50\ \text{mV}}{10^{4}} = 5\ \mu\text{V}$$

For a 10 mV full-scale strain-bridge signal, that is 0.05% of full scale. With a single-ended input, the full 50 mV appears as error. Ground loops are a major source of "mystery" 50/60 Hz noise in sensor systems. Real CMRR degrades with frequency and source-impedance imbalance, so treat the 80 dB figure as a best case.

**Mitigations**

- Use a differential or instrumentation amplifier input with good CMRR.
- Use galvanic isolation to break the loop.
- Reference the signal at one point only (shield terminated at one end).
- Reduce loop area by routing signal and return together.

#### Return Current Behavior

- At DC and low frequency, current takes the **lowest-resistance** path.
- At high frequency, current takes the **lowest-inductance** path, which is directly beneath the signal trace on an unbroken reference plane.
- Cutting or slotting a reference plane forces the return current to detour, which increases loop area, radiation and crosstalk.

#### Analog/Digital Partitioning

A common guideline for mixed-signal boards:

- Keep one unbroken ground plane and *partition by placement and routing*, rather than splitting the plane (splits are a common cause of EMC failures).
- Place the ADC/DAC across the boundary between analog and digital zones so its ground pin connects to the plane at one location.
- Route digital signals away from analog input areas. Never route a digital trace across a split.
- Decouple each supply pin with a low-inductance capacitor placed at the pin.

#### Robotics-Specific Grounding

| Subsystem | Grounding practice |
| --- | --- |
| Servo drive and motor | Motor PE conductor returned to the drive PE terminal; motor cable shield terminated 360° at both the drive and the motor housing (high-frequency currents need a direct return) |
| Encoder and feedback | Shield to connector backshell at the controller end; signal returns kept inside the twisted pairs |
| Control electronics | Logic ground tied to the chassis at one point via a short wide strap |
| Mobile robot (battery-powered) | Battery negative may float relative to the chassis. Decide explicitly whether to bond to the frame and verify ESD and touch-voltage behavior |
| Robot arm frame | All links bonded by dedicated bonding straps, because bearings and grease are not reliable electrical conductors |
| End-effector tooling | Isolate tool-mounted welding or high-voltage equipment from the robot sensing electronics |
| Sensors (F/T, strain, thermocouples) | Isolated or differential front ends; shield single-point referenced |

---

### Shielding

#### Principle

A shield is a conductive (or magnetic) barrier that reduces field coupling between a source region and a victim region.

- **Electric-field shielding**: A conductive enclosure diverts displacement currents to ground or the shield's reference. It works even with thin metal, *provided the shield is properly connected*.
- **Magnetic-field shielding**: At low frequency it requires either a **high-permeability** material (mu-metal, steel) that redirects flux, or at higher frequency **eddy-current** losses in a good conductor.
- **Electromagnetic (far-field) shielding**: Effective against plane waves via reflection and absorption losses.

#### Shielding Effectiveness

$$SE\ (\text{dB}) = A + R + B$$

where $A$ is absorption loss, $R$ is reflection loss and $B$ is a multiple-reflection correction (negative and usually negligible when $A > 10\ \text{dB}$).

Skin depth of a good conductor:

$$\delta = \sqrt{\frac{1}{\pi f \mu \sigma}}$$

Absorption loss for thickness $t$:

$$A = 8.686\,\frac{t}{\delta}\ \text{dB}$$

**Example**

For copper ($\sigma = 5.8\times10^{7}\ \text{S/m}$, $\mu \approx \mu_0$) and $t = 1\ \text{mm}$:

| Frequency | Skin depth $\delta$ | Absorption $A$ |
| --- | --- | --- |
| 60 Hz | about 8.5 mm | about 1 dB |
| 1 MHz | about 66 µm | about 131 dB |

**Conclusion**: Thin copper excels at blocking high-frequency fields but does almost nothing against 60 Hz *magnetic* fields. Low-frequency magnetic interference (for example, from a transformer or a motor's stray field) requires high-permeability materials or increased distance, or both.

#### Apertures and Seams

Enclosure leakage is usually dominated by **openings**, not by wall material. An approximation for a slot of longest dimension $l$ at wavelength $\lambda$ (valid for $l \le \lambda/2$):

$$SE_{slot} \approx 20\log_{10}\!\left(\frac{\lambda}{2l}\right)\ \text{dB}$$

**Example**

At 1 GHz ($\lambda \approx 300\ \text{mm}$), a 30 mm slot gives $SE \approx 20\log_{10}(300/60) \approx 14\ \text{dB}$. Even a perfectly conductive enclosure gives poor shielding with this slot. This is an approximation, and real behavior varies with slot geometry, cavity resonances and nearby components.

**Mitigation Practices**

- Use conductive gaskets (fingerstock, knitted mesh, conductive elastomer) on seams and doors.
- Keep fastener spacing small relative to $\lambda/20$ of the highest frequency of concern.
- Use many small holes (honeycomb vents) instead of one large opening.
- Filter every cable entering the enclosure at the penetration point (feedthrough filters, common-mode chokes).
- Bond connector shells to the enclosure 360°.

#### Cable Shielding and Twisting

**Twisted pairs** cancel magnetic coupling because the induced EMF in adjacent twist loops alternates in sign. Tighter twist generally gives better rejection at higher frequency. Twisting does little for electric-field coupling, so pair it with a foil or braid shield where needed.

**Shield types**

| Type | Coverage | Best for |
| --- | --- | --- |
| Foil (aluminum-polyester) with drain wire | About 100% | High-frequency electric-field coupling, low cost |
| Braid (tinned copper) | About 70–95% | Lower DC resistance, better low-frequency and mechanical durability |
| Foil plus braid | High | Drive/servo cables, demanding environments |
| Spiral/serve | Variable | Flexible audio, poor at high frequency |

Shield quality is characterized by **transfer impedance** $Z_T$: the voltage induced along the inner conductor per unit current on the shield, per unit length. Lower $Z_T$ is better. Braid has a lower $Z_T$ at low frequency, while foil has lower $Z_T$ at high frequency because of better skin-effect coverage, and foil-plus-braid gives good wideband performance.

#### Shield Termination

| Situation | Recommended termination |
| --- | --- |
| Low-frequency analog (audio, strain gauge, thermocouple, below about 100 kHz) | Terminate at **one end** (the source-side or receiver-side reference) to avoid ground-loop current in the shield |
| High-frequency digital, RF, motor power cables | Terminate at **both ends** with 360° connections |
| Mixed needs | **Hybrid**: direct at one end, small capacitor (for example 10 nF, high-voltage-rated) at the other |
| Multi-shield cables | Separate inner shields and overall shield; terminate inner shields at one end only |

**Key Points**

- Avoid "pigtail" terminations (a wire twisted from the shield to a pin). The pigtail's inductance (about 10 nH/cm) degrades shield effectiveness at high frequency and can reduce it substantially.
- Use 360° clamps or shielded backshells so the shield connects to the enclosure wall around its full circumference.
- A shield used as a signal return carries noise currents into the signal and defeats its purpose.
- These crossover frequencies are rules of thumb and [Inference] depend on cable length relative to wavelength.

**Example (Capacitive Coupling Countermeasure)**

A motor-drive phase conductor swings 5 V/ns ($5\times10^{9}\ \text{V/s}$) and couples to a sensor cable through $C_c = 5\ \text{pF}$:

$$I_n = C_c\frac{dV}{dt} = (5\times10^{-12})(5\times10^{9}) = 25\ \text{mA}$$

During each edge, up to 25 mA is injected into a high-impedance victim, which can exceed the input's normal range by orders of magnitude. A grounded shield intercepts this displacement current and sends it to the shield's return path instead of into the signal conductor, so the signal conductor sees only the small residual $C_{c,residual}$.

---

### Isolation

#### Why Isolate

- **Break ground loops** between separately grounded subsystems.
- **Survive common-mode transients** (motor PWM edges, relay kick, ESD, surge).
- **Protect people and low-voltage electronics** from hazardous voltages (safety isolation).
- **Allow level shifting** between subsystems at different potentials (for example, a half-bridge gate driver floating at the switching node).

#### Isolation Technologies

| Technology | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| **Optocoupler** | LED and photodetector across an insulating gap | Mature, inexpensive, wide range of ratings | LED aging (CTR degradation), slower, limited CMTI in many parts |
| **Capacitive digital isolator** | High-voltage oxide/polymer capacitor barrier with modulation | High speed, high CMTI, long lifetime, low power | Barrier capacitance couples common-mode edges (small) |
| **Magnetic (transformer) digital isolator** | Micro-scale coupled inductors | High speed, good CMTI, integrated isolated DC-DC options | Sensitive to strong external magnetic fields [Inference: depends on the product] |
| **Isolation transformer / pulse transformer** | Magnetic coupling | Bidirectional, high isolation voltage, inherent to Ethernet magnetics | Bulky, bandwidth-limited, needs AC |
| **Isolation amplifier** | Modulated analog signal across a barrier | Accurate analog isolation for current/voltage sensing | Cost, bandwidth, offset/gain drift |
| **Isolated DC-DC converter** | Transformer-coupled switching converter | Provides isolated supply for the far side | Adds switching noise and interwinding capacitance |
| **Fiber optics** | Light through a dielectric fiber | Near-perfect isolation, immune to EMI | Transceiver cost, conversion at both ends |
| **Mechanical relay** | Coil-operated contacts | High isolation, handles load currents directly | Wear, bounce, slow, coil transients |

#### Key Isolation Specifications

| Parameter | Meaning |
| --- | --- |
| **Working voltage** | Maximum continuous voltage across the barrier in operation |
| **Isolation (withstand) voltage** | Short-duration test voltage the barrier survives (for example, expressed in $V_{rms}$ for 60 s) |
| **Surge rating** | Peak transient voltage survived (for example, a 1.2/50 µs impulse) |
| **Creepage** | Shortest distance **along a surface** between conductors on opposite sides |
| **Clearance** | Shortest distance **through air** between conductors on opposite sides |
| **CMTI** | Common-mode transient immunity: the maximum $dV/dt$ across the barrier without erroneous output (kV/µs) |
| **Barrier capacitance $C_{iso}$** | Parasitic capacitance across the isolator, typically in the low-pF range |
| **Insulation class** | Functional, basic, supplementary, double or reinforced, per the governing standard |

Creepage and clearance requirements depend on working voltage, pollution degree, material group (CTI), altitude and insulation class. Consult the applicable standard tables (for example, IEC 60664-1 and the product-family standard such as IEC 61010-1 for measurement and control equipment or IEC 62368-1 for information technology equipment). The required values depend on jurisdiction and product category.

#### The Isolation Barrier Is Also a Capacitor

Common-mode transients across the barrier drive a displacement current:

$$I_{cm} = C_{iso}\,\frac{dV_{cm}}{dt}$$

**Example**

For $C_{iso} = 2\ \text{pF}$ and a CMTI-level transient of 100 kV/µs ($10^{11}\ \text{V/s}$):

$$I_{cm} = (2\times10^{-12})(10^{11}) = 0.2\ \text{A}$$

The isolator must tolerate this injected current without glitching its receiver. This is why CMTI is rated explicitly, and why the isolated DC-DC's interwinding capacitance and the layout around the barrier matter. Place a slot or keep-out beneath the isolator, and do not route copper or planes through the isolation gap.

#### Isolated Interfaces in Robotics

| Interface | Isolation practice |
| --- | --- |
| **CAN / CAN FD** | Isolated transceiver (digital isolator plus transceiver or integrated part) and isolated transceiver supply |
| **RS-485 / RS-422 (encoders, fieldbus)** | Isolated transceivers, with a common-mode reference wire or bias resistors as needed |
| **Ethernet (EtherCAT, PROFINET)** | Magnetics (pulse transformers) inside the RJ45 or PHY module provide galvanic isolation, commonly rated 1500 V |
| **USB** | Digital USB isolators for programming or diagnostic ports exposed to the field |
| **24 V industrial digital I/O** | Optoisolated or digital-isolator input/output stages, with input filtering per the industrial I/O standard |
| **Analog inputs (current loop, thermocouple, bridge)** | Isolated front ends or isolation amplifiers |
| **Motor current sensing** | Isolated delta-sigma modulators or isolation amplifiers across a shunt, or Hall-effect sensors |
| **Gate drivers** | Isolated gate drivers with high CMTI and isolated bias supplies (bootstrap only where appropriate) |
| **Safety circuits (e-stop, safe torque off)** | Isolation and redundancy determined by the applicable functional-safety standard and risk assessment |

---

### Integrated Architecture

#### Zone-Based Partitioning

A robust layout segments the system into **EMC zones**, each with its own ground regime, and controls every crossing at a defined boundary.

```mermaid
flowchart TD
    MAINS["Mains Input and EMI Filter"] --> PE["PE Bonding Point (Star Reference)"]
    MAINS --> PWR["Power Zone: Servo Drives and Motor Cables"]
    PWR -->|"360-degree shielded cable"| MOT["Motors and Brakes"]
    PE --> CHS["Chassis and Robot Frame"]
    PE --> CTRL["Control Zone: Controller and Logic 0 V"]
    CTRL -->|"Digital isolator"| FIELD["Field Interface Zone: CAN, RS-485, Digital I/O"]
    CTRL -->|"Isolated front end"| SENSE["Sensor Zone: Strain, Thermocouple, Encoder"]
    FIELD --> EXT["External Devices and Cables"]
    SENSE --> EXT
    CHS -.->|"Bonding straps"| PWR
    CHS -.->|"Shield 360-degree termination"| FIELD
```

#### Star Grounding with Isolation Barrier

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" role="img" aria-label="Star grounding with isolation barrier">
<title>Star Grounding with Isolation Barrier (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">Star Grounding with Isolation Barrier (svg_diagram)</text>
<rect x="290" y="170" width="140" height="44" rx="6" fill="#e6f0ff" stroke="#1f4e9c" stroke-width="2" />
<text x="360" y="197" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Star Point / PE Bond</text>
<rect x="40" y="60" width="170" height="56" rx="6" fill="#fff3e0" stroke="#b36b00" stroke-width="2" />
<text x="125" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Power Zone</text>
<text x="125" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Drives, motor return</text>
<rect x="40" y="280" width="170" height="56" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="125" y="304" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Control Zone</text>
<text x="125" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Logic 0 V, controller</text>
<rect x="510" y="60" width="170" height="56" rx="6" fill="#fce4ec" stroke="#ad1457" stroke-width="2" />
<text x="595" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Chassis / Frame</text>
<text x="595" y="102" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Shield terminations</text>
<rect x="510" y="280" width="170" height="56" rx="6" fill="#ede7f6" stroke="#5e35b1" stroke-width="2" />
<text x="595" y="304" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#000000">Isolated Field Side</text>
<text x="595" y="322" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Own reference ground</text>
<line x1="210" y1="100" x2="290" y2="182" stroke="#000000" stroke-width="2" />
<line x1="210" y1="300" x2="290" y2="204" stroke="#000000" stroke-width="2" />
<line x1="430" y1="182" x2="510" y2="100" stroke="#000000" stroke-width="2" />
<line x1="360" y1="214" x2="360" y2="250" stroke="#000000" stroke-width="2" />
<line x1="340" y1="250" x2="380" y2="250" stroke="#000000" stroke-width="2" />
<line x1="348" y1="257" x2="372" y2="257" stroke="#000000" stroke-width="2" />
<line x1="355" y1="264" x2="365" y2="264" stroke="#000000" stroke-width="2" />
<text x="360" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">Protective Earth</text>
<line x1="210" y1="308" x2="510" y2="308" stroke="#5e35b1" stroke-width="2" stroke-dasharray="8,5" />
<line x1="360" y1="294" x2="360" y2="322" stroke="#d32f2f" stroke-width="3" stroke-dasharray="4,3" />
<text x="360" y="346" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#d32f2f">Isolation Barrier (signal + power cross here only)</text>
</svg>

#### Design Flow

1. **Identify zones and their sensitivity**: power (noisy), control (moderate), sensing (sensitive), external I/O (exposed).
2. **Choose the grounding regime** per zone: single-point for low-frequency analog, multipoint or plane-based for high-speed digital.
3. **Define boundaries and crossings**: every conductor crossing a zone boundary gets a filter, a shield termination, an isolator, or a combination.
4. **Specify shields and terminations** per cable, including connector backshell type.
5. **Specify isolation** per interface, including barrier rating, CMTI and isolated supply strategy.
6. **Verify** by measurement, both for compliance and for functional margin.

---

### Worked Design Example: Isolated CAN Node on a Robot Joint

**Requirements**: A joint controller (24 V supply) communicates over CAN FD to a central controller. The joint contains a servo drive with PWM edges of roughly 5 kV/µs on the bus-referenced side, and the CAN cable runs alongside the motor cable for part of its length.

**Design decisions**

1. **Isolation**: Place an isolated CAN transceiver at the joint, with barrier CMTI rated well above the expected PWM $dV/dt$ (choose a part with at least 50 kV/µs [Inference: the margin is a design judgment, verify against measured transients]).
2. **Isolated supply**: Use an isolated DC-DC to power the bus-side transceiver. Choose low interwinding capacitance and place a common-mode choke on the isolated output if needed.
3. **Cable**: Shielded twisted pair (120 Ω nominal) for CAN_H/CAN_L, with an overall braid or foil-plus-braid shield.
4. **Shield termination**: 360° at the chassis at each node's connector. If ground-loop current in the shield is excessive, use a hybrid termination with a small high-voltage capacitor at one end.
5. **Routing**: Separate the CAN cable from motor cables by spacing, or cross them at 90° where they must cross.
6. **Layout**: Keep-out beneath the isolator, with no copper crossing the barrier. Place decoupling capacitors on both sides of the barrier close to the isolator pins.
7. **Protection**: Add TVS diodes and a common-mode choke on the bus side sized for the expected surge and ESD environment.

**Output (Verification Plan)**

| Test | Purpose |
| --- | --- |
| Oscilloscope with a differential probe on CAN_H/CAN_L during full PWM load | Check for noise-induced bit errors or eye-diagram degradation |
| Current probe around the shield | Measure shield current at both ends, which reveals ground-loop problems |
| Bonding resistance (milliohm meter) | Confirm frame and shield bonds stay low-resistance |
| Hipot / dielectric withstand | Confirm barrier rating per the applicable standard (performed in controlled conditions) |
| Pre-compliance emissions and immunity scans | Catch issues before formal testing |

---

### Testing, Standards and Verification

| Domain | Typical references |
| --- | --- |
| Electrostatic discharge immunity | IEC 61000-4-2 |
| Radiated RF immunity | IEC 61000-4-3 |
| Electrical fast transient (burst) | IEC 61000-4-4 |
| Surge | IEC 61000-4-5 |
| Conducted RF immunity | IEC 61000-4-6 |
| Generic industrial immunity and emissions | IEC 61000-6-2 and IEC 61000-6-4 |
| Emissions (industrial, scientific, medical and multimedia) | CISPR 11 and CISPR 32 |
| Electrical equipment of machines (including protective bonding) | IEC 60204-1 |
| Insulation coordination | IEC 60664-1 |

The standards that apply depend on product type, market and jurisdiction, so confirm applicability for each product.

**Bench Tools**

- **LISN** (line impedance stabilization network) for conducted emissions.
- **Near-field probes** and a spectrum analyzer to localize radiators.
- **Current probes** to find common-mode current on cables (common-mode current is the primary driver of cable radiation).
- **Milliohm meter** to verify bonding.
- **Differential probes** and high-bandwidth oscilloscopes to observe ground bounce and isolator glitches.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Shield pigtail to a connector pin | Loss of high-frequency shielding, radiation | 360° backshell termination |
| Shield connected at both ends on low-level analog cable without consideration | Ground-loop current in the shield couples into the signal | Single-end or hybrid termination |
| Split ground plane crossed by high-speed signals | Large return loop, emissions, crosstalk | Unbroken plane with partitioned placement |
| Ignoring isolator barrier capacitance | Common-mode transient leaks through, glitches | Select higher-CMTI parts, reduce $C_{iso}$ and $dV/dt$ |
| Painted or anodized frame contact | High-resistance bond, unsafe and noisy | Bare-metal contact area, star washers, bonding straps |
| Long ground lead to a decoupling capacitor | Inductance defeats decoupling | Place capacitor at the pin, use via-in-pad or short wide traces |
| Routing motor and sensor cables together | Capacitive and inductive coupling | Separation, shielding, perpendicular crossing |
| Unfiltered cable entering the shielded enclosure | Noise bypasses the shield | Filter at the penetration |
| Assuming the isolated side is "safe" without checking creepage | Safety non-compliance | Verify creepage and clearance against the applicable standard |

---

### Design Checklist

- Every zone has a defined ground strategy and a named reference point.
- Safety earth bonds are low-resistance, redundant where required, and verified by measurement.
- Motor and power cables are shielded, with 360° terminations at both ends.
- Low-level analog paths are differential, shielded and single-point referenced, or isolated.
- Each interface crossing a zone boundary has a documented filter, shield or isolator.
- Isolation barriers are rated for working voltage, withstand voltage, creepage and clearance, and CMTI.
- Return paths under high-speed signals are continuous.
- Pre-compliance measurements are planned early, and not only at the end of the project.

**Conclusion**

Grounding, shielding and isolation are not independent tricks but a single system of controlled paths. Grounding decides where currents flow, shielding limits the fields that couple between circuits, and isolation removes conductive paths that would otherwise carry noise or hazard. Systems that work reliably are zoned deliberately, have well-defined boundaries, and are verified by measurement.

**Related Topics**

- Electromagnetic compatibility (EMC) design and compliance testing
- EMI filtering: common-mode chokes, feedthrough capacitors, X/Y capacitors
- PCB layout for mixed-signal and high-speed design (stack-ups, return paths, decoupling)
- Power supply design: isolated flyback and LLC converters
- Functional safety for robot circuits (safe torque off, emergency stop architectures)
- Servo drive and motor cable design (common-mode currents, bearing currents)
- Differential signaling standards: CAN FD, RS-485, LVDS, EtherCAT physical layer
- Protective devices: TVS diodes, varistors, gas discharge tubes, fuses
- Sensor signal conditioning: instrumentation amplifiers, isolation amplifiers, delta-sigma modulators
- ESD protection design and test methodology
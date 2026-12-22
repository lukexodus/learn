## Piezoelectric, Shape Memory Alloy, and Soft Actuators


### Introduction and Role in CPS and Industry 4.0

Piezoelectric, shape memory alloy (SMA), and soft actuators belong to the family of **smart-material** and **compliant** actuators. They produce motion directly from a material property instead of from a rotating machine, a fluid-power circuit, or a gear train. Each occupies a niche that conventional electromagnetic actuators serve poorly.

- **Piezoelectric actuators** use the inverse piezoelectric effect: an electric field strains a polar ceramic, crystal, or polymer. They deliver sub-nanometer resolution, kilohertz-to-megahertz bandwidth, and very high force, but only for tiny strokes (typically about 0.1% of the active length).
- **Shape memory alloy actuators** exploit a reversible solid-state phase transformation, most commonly in nickel-titanium (NiTi, "Nitinol"). They deliver very high force and work per unit volume in a compact, silent package, but they are driven by heat, so they are slow and inefficient.
- **Soft actuators** are made of highly deformable materials (elastomers, gels, fabrics, liquid crystal polymers) and deform continuously under pneumatic, hydraulic, electrostatic, thermal, chemical, or magnetic stimuli. They offer large strains, inherent compliance, and safe contact with people and delicate objects, at the cost of low stiffness, difficult modeling, and limited precision.

In Cyber-Physical Systems (CPS) and Industry 4.0 plants, these actuators appear in:

- nanopositioning stages, fast steering mirrors, inkjet and dosing heads, precision valves, and active vibration control (piezoelectric);
- compact latches, thermal valves, small grippers, safety release devices, and medical instruments (SMA);
- soft grippers for food and logistics handling, collaborative-robot end effectors, wearable assistive devices, and haptic interfaces (soft).

Smart-material actuators are increasingly paired with embedded sensing (strain, capacitance, resistance, pressure), so they report their own state over fieldbuses and feed condition monitoring and digital twins.

**Key Points**

- The three technologies span opposite ends of the performance space: piezo is small, fast, and stiff; SMA is compact, forceful, and slow; soft actuators are large-strain, compliant, and low-force.
- Piezo and dielectric-elastomer actuators are capacitive, high-voltage loads. SMA is a resistive, thermally driven load. Fluidic soft actuators need pressure sources and valves.
- Nonlinearity (hysteresis, creep, thermal lag, hyperelasticity) is the main control challenge for all three, so feedback or model-based compensation is usually required for precision.
- Reliability is governed by material limits (depolarization, functional fatigue, elastomer tear, dielectric breakdown), not only by electronics.

```mermaid
flowchart TD
    A["Actuation requirement"] --> B{"Dominant need"}
    B -->|"Nanometer precision, kHz bandwidth, high force, tiny stroke"| C["Piezoelectric"]
    B -->|"Compact, silent, high force per volume, slow cycling"| D["Shape memory alloy"]
    B -->|"Compliance, safe contact, large deformation"| E["Soft actuators"]
    C --> C1["Stack, bender, amplified, inertial, ultrasonic motor"]
    D --> D1["Wire, spring, torque tube, antagonistic pair"]
    E --> E1["Fluidic, dielectric elastomer, ionic, responsive materials"]
```

---

### Comparison of the Three Actuator Families

| Criterion | Piezoelectric (PZT) | SMA (NiTi) | Soft: fluidic | Soft: dielectric elastomer |
| --- | --- | --- | --- | --- |
| Actuation energy | Electric field (charge) | Heat (usually Joule) | Pressure (air or liquid) | Electric field (kV) |
| Typical strain | About 0.1% to 0.2% | About 2% to 5% in design use | 10% to 40% (contractile) or large bending | 10% to 100% or more |
| Typical stress | Tens of MPa (blocking) | Hundreds of MPa | Below about 1 MPa effective | About 0.1 to 1 MPa |
| Bandwidth | kHz to MHz | Sub-Hz to a few Hz (faster with thin wires and forced cooling) | Sub-Hz to tens of Hz | 10 Hz to kHz |
| Efficiency | High electrically; drive losses dominate | Low (about 1% to 5%) | Low (system level) | Potentially high; system dependent |
| Resolution | Sub-nanometer | Modest, depends on control | Low to moderate | Moderate |
| Drive voltage | 10 V to about 1 kV | 1 V to 12 V at amperes | Pneumatic source | 1 kV to 10 kV at microamperes to milliamperes |
| Compliance | Very stiff | Stiff | Very soft | Soft |
| Main weakness | Tiny stroke, fragile in tension | Slow cooling, fatigue, hysteresis | Nonlinear, needs pumps or valves | High voltage, breakdown |

The table gives order-of-magnitude values from typical literature ranges. Real performance varies widely with material, geometry, and operating conditions.

---

### Piezoelectric Actuators

#### Physical Principle

Piezoelectricity occurs in crystals that lack a center of symmetry. The **direct effect** produces charge under mechanical stress (sensing and energy harvesting), and the **inverse effect** produces strain under an electric field (actuation). Most actuators use polycrystalline ferroelectric ceramics, principally lead zirconate titanate (PZT), which are **poled** with a strong field to align their domains.

The one-dimensional strain-charge constitutive equations are:

$$S_3 = s_{33}^{E}\,T_3 + d_{33}\,E_3$$



$$D_3 = d_{33}\,T_3 + \varepsilon_{33}^{T}\,E_3$$

where $S$ is strain, $T$ is stress (Pa), $E$ is electric field (V/m), $D$ is electric displacement (C/m²), $s^{E}$ is compliance at constant field, $\varepsilon^{T}$ is permittivity at constant stress, and $d$ is the piezoelectric charge (strain) constant. The first equation is the actuator law, and the second is the sensor law. The electromechanical coupling factor measures the fraction of electrical energy converted to mechanical energy:

$$k_{33}^{2} = \frac{d_{33}^{2}}{s_{33}^{E}\,\varepsilon_{33}^{T}}$$

#### Common Materials

| Material | Approximate $d_{33}$ | Characteristics |
| --- | --- | --- |
| Soft PZT (for example PZT-5H type) | About 400 to 600 pm/V | High strain and permittivity, higher loss and hysteresis, suited to quasi-static actuation |
| Hard PZT (for example PZT-4 and PZT-8 types) | About 250 to 300 pm/V | Low loss, tolerates high drive, suited to resonant and ultrasonic use |
| Relaxor single crystals (PMN-PT) | About 1000 to 2500 pm/V | Very high strain and coupling, more temperature sensitive, costly |
| PVDF and copolymers | About −20 to −30 pm/V | Flexible, low force, widely used in sensors |
| Aluminum nitride (AlN) and zinc oxide | A few pm/V | Thin-film MEMS, CMOS compatible |
| Quartz | About 2 pm/V | Extremely stable, used in resonators and sensors, not for actuation strokes |

Values are typical ranges and vary by manufacturer and composition.

#### Actuator Architectures

| Architecture | Principle | Stroke and Force | Typical Use |
| --- | --- | --- | --- |
| Multilayer stack | Many thin ceramic layers wired electrically in parallel, strain adds mechanically in series | About 0.1% of length; force up to kN | Nanopositioning, valves, injectors, vibration control |
| Bender (unimorph, bimorph) | Bending of a layered beam | Large tip deflection (hundreds of µm), low force | Valves, pumps, haptics, textile machines |
| Tube | Radial, axial, or bending strain of a piezo cylinder | Sub-µm to tens of µm | Scanning probe microscopy, fiber positioning |
| Flexure-amplified actuator | Stack inside a lever or elliptical flexure frame | Stroke multiplied by amplification factor $A$, force and stiffness reduced | Fast steering, dosing, micro-gripping |
| Inertial (stick-slip) drive | Sawtooth drive moves a slider in steps | Long travel (mm to cm), steps of nm to µm | Microscope stages, optical alignment |
| Inchworm and walking drives | Clamp and extend sequence | Long travel, high holding force | Semiconductor and precision stages |
| Ultrasonic motor | Resonant vibration generates elliptical surface motion, friction drives a rotor | Unlimited rotation or travel | Camera lenses, compact robotic joints, non-magnetic applications |

**Ultrasonic motors** (traveling-wave and standing-wave types) are driven by two sinusoidal phases in quadrature at a frequency close to a structural resonance, typically tens of kHz. Speed is adjusted through drive amplitude, frequency offset from resonance, or the phase difference. They have high torque at low speed, hold position without power because of friction preload, run quietly, and are insensitive to magnetic fields. Friction wear limits life.

#### Fundamental Relationships for a Stack

For a stack of $n$ layers, each driven with voltage $V$, the **free (unloaded) stroke** is independent of the layer thickness:

$$\Delta L_{free} = n\,d_{33}\,V$$

The **stack stiffness** for cross-section $A$ and length $L$ is:

$$k_a = \frac{A}{s_{33}^{E}\,L}$$

and the **blocking force** (force at which the stroke is fully suppressed) is:

$$F_b = k_a\,\Delta L_{free}$$

The force-stroke relation is approximately linear. Against a spring load of stiffness $k_L$, the achieved stroke is:

$$\Delta L = \Delta L_{free}\,\frac{k_a}{k_a + k_L}$$

Maximum mechanical work transfer occurs when the load stiffness roughly matches the actuator stiffness.

For a bimorph cantilever of length $L$ with two equal layers of thickness $t$ each, wired in parallel (voltage $V$ across each layer), an idealized analysis (equal layers, negligible electrodes) gives the tip deflection:

$$\delta_{tip} = \frac{3\,d_{31}\,V\,L^{2}}{4\,t^{2}}$$

and a tip stiffness $k_{tip} = \dfrac{Y\,w\,h^{3}}{4\,L^{3}}$ with total thickness $h = 2t$, width $w$, and modulus $Y$. Bender deflection scales with $L^2/t^2$, which is why long, thin benders move far but push gently.

The stack behaves as a capacitor, and its first axial resonance depends on the load. For a stack fixed at one end and loaded with a tip mass $m$:

$$f_0 \approx \frac{1}{2\pi}\sqrt{\frac{k_a}{m + m_{stack}/3}}$$

For quasi-static, low-distortion tracking, the drive bandwidth is typically kept at a fraction (often 10% to 30%) of $f_0$.

The capacitive current and dielectric heating follow from the electrical model. For a sinusoidal drive between 0 and $V_{pp}$ at frequency $f$ with capacitance $C$:

$$I_{pk} = \pi\,f\,C\,V_{pp} \qquad P_{d} = \frac{\pi}{4}\,f\,C\,V_{pp}^{2}\tan\delta$$

**Example**

A multilayer stack has $n = 100$ layers of thickness $t = 100\ \mu\text{m}$, length $L = 10$ mm, cross-section $5 \times 5$ mm, $d_{33} = 500\ \text{pm/V}$, $s_{33}^{E} = 20\ \text{pm}^2/\text{N}$, relative permittivity $\varepsilon_r = 2000$, loss tangent $\tan\delta = 0.02$, and is driven from 0 to 100 V (field 1 kV/mm).

- Free stroke: $\Delta L_{free} = 100 \times 500\times10^{-12} \times 100 = 5\ \mu\text{m}$
- Stiffness: $k_a = \dfrac{25\times10^{-6}}{20\times10^{-12}\times 0.01} = 1.25\times10^{8}$ N/m (125 N/µm)
- Blocking force: $F_b = 1.25\times10^{8}\times5\times10^{-6} = 625$ N
- Small-signal capacitance: $C = n\,\varepsilon_r\varepsilon_0 A/t = 100\times2000\times8.854\times10^{-12}\times25\times10^{-6}/10^{-4} \approx 0.44\ \mu\text{F}$
- Peak current at 1 kHz with $V_{pp} = 100$ V: $I_{pk} = \pi \times 1000 \times 0.44\times10^{-6}\times100 \approx 0.14$ A
- Dielectric heating: $P_d = \dfrac{\pi}{4}\times1000\times0.44\times10^{-6}\times100^{2}\times0.02 \approx 0.07$ W
- Stroke against a spring of 10% of the stack stiffness: $5/(1+0.1) \approx 4.5\ \mu\text{m}$
- Resonance with a 10 g tip mass (stack mass about 1.95 g): $f_0 \approx \dfrac{1}{2\pi}\sqrt{\dfrac{1.25\times10^{8}}{0.01065}} \approx 17$ kHz

**Output**

The stack moves 5 µm with up to 625 N of force, but the amplifier must supply about 0.14 A peak at 1 kHz even though only about 0.07 W is dissipated in the stack, because the load is almost purely reactive. With a 10 g payload the usable quasi-static bandwidth is roughly 1.7 to 5 kHz. Real capacitance under large-signal drive is typically higher than the small-signal value, and losses rise with field and frequency.

#### Drive Electronics

| Drive Type | Principle | Characteristics |
| --- | --- | --- |
| Linear voltage amplifier | High-voltage op-amp style amplifier, output follows command | Low noise, sub-nanometer resolution possible; power dissipation grows with frequency and capacitance |
| Charge amplifier (charge drive) | Controls charge delivered instead of voltage | Substantially less hysteresis; drift at low frequency and DC, needs care |
| Switching (PWM) amplifier with output filter | Class-D style with energy recovery | High efficiency for large capacitive loads and high frequency; more output ripple |
| Resonant driver | Drives at mechanical or electrical resonance | High amplitude at low power, for ultrasonic motors, atomizers, and cleaning |
| Unipolar versus bipolar supply | 0 to $V_{max}$ versus symmetric | Bipolar limited by reverse-field rating of the ceramic |

- Amplifier noise sets positioning resolution. A stack with a sensitivity of 50 nm/V driven from a 1 mV rms noise source moves about 0.05 nm rms.
- The amplifier must source and sink the capacitive current, which is approximately $C\,dV/dt$. Slew rate and current limits determine the maximum speed of large steps.
- Stacks are usually rated for unipolar operation with only a small reverse voltage allowed (often a small fraction of the rated positive voltage, per the datasheet).
- Energy recovery (charge returned to the supply on the falling edge) reduces dissipation in dynamic and multi-axis systems.

#### Nonlinearity, Sensing, and Control

**Hysteresis.** The strain-versus-voltage relation is a loop. Open-loop hysteresis of soft PZT is often on the order of 10% to 15% of full stroke, lower for charge drive and for hard ceramics.

**Creep.** After a step command, the displacement continues to drift slowly, approximately logarithmically with time, often by 1% to 3% of the step per decade of time.

**Vibration.** The lightly damped first resonance of the stage and flexure limits closed-loop bandwidth and causes ringing on fast steps.

**Sensing options:**

| Sensor | Characteristics |
| --- | --- |
| Strain gauge (on stack or flexure) | Compact, moderate resolution, thermal drift |
| Capacitive sensor | Sub-nanometer resolution, high linearity, short range |
| Optical (interferometer, linear encoder) | Long range, high accuracy, environment sensitive |
| Eddy-current and inductive | Robust, lower resolution |
| Self-sensing (charge or voltage across the actuator) | No extra sensor, limited bandwidth and accuracy |

**Control methods:**

- **Feedforward hysteresis compensation** with a Prandtl-Ishlinskii (play-operator) or Preisach model and its inverse, which removes most open-loop nonlinearity at modest cost.
- **Feedback** with PI or PID control, usually combined with a notch filter at the first resonance.
- **Damping and input shaping** (for example positive position feedback, inverse-filter shaping) to suppress ringing.
- **Charge control** as a hardware alternative to model-based compensation.
- **Repetitive and iterative learning control** for periodic trajectories such as raster scanning.

#### Mounting, Preload, and Limits

- Ceramic is strong in compression and weak in tension and shear. Stacks need a **mechanical preload** (spring or flexure), typically some tens of percent of the blocking force or more per the datasheet, and must be loaded axially without bending or shear.
- Ball-tipped or flexure-coupled interfaces prevent side loads.
- Operating temperature is typically limited to about half the Curie temperature (in °C), above which depolarization risk increases. Soft PZT has a lower limit than hard PZT.
- Excess reverse field, high temperature, or high AC drive can depolarize the ceramic and permanently reduce $d_{33}$.
- Humidity and condensation can cause leakage and electrode migration, so stacks are commonly encapsulated or sealed.
- Dynamic operation at high drive and frequency produces dielectric self-heating, which can limit continuous duty more than the amplifier does.
- Pyroelectric and piezoelectric generation can produce voltages on floating leads from temperature changes or mechanical shock.

**Key Points**

- Free stroke is proportional to voltage and number of layers. Blocking force is stroke times stiffness.
- The drive electronics must be sized for reactive current, not only for dissipated power.
- Hysteresis, creep, and resonance are the dominant limitations for precision work, and compensation or feedback is needed.
- Preload and axial loading are essential to protect the ceramic.

#### Applications

- Nanopositioning stages for microscopy, lithography, metrology, and fiber alignment
- Fast steering mirrors and adaptive optics
- Fuel injectors and inkjet and dispensing heads
- Active vibration isolation and structural damping
- Precision valves, micropumps, and piezo-bender relay and braille displays
- Ultrasonic motors, cleaning, welding, and atomization
- Non-magnetic actuation in MRI-compatible equipment

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" font-family="sans-serif" font-size="12">
<text x="10" y="18" fill="currentColor" font-weight="bold">Closed-Loop Piezo Nanopositioning Architecture (svg_diagram)</text>
<rect x="20" y="60" width="110" height="50" rx="4" fill="none" stroke="#888" />
<text x="75" y="80" text-anchor="middle" fill="currentColor">Controller</text>
<text x="75" y="96" text-anchor="middle" fill="currentColor">FF + PID + notch</text>
<rect x="160" y="60" width="80" height="50" rx="4" fill="none" stroke="#888" />
<text x="200" y="89" text-anchor="middle" fill="currentColor">DAC</text>
<rect x="270" y="60" width="110" height="50" rx="4" fill="none" stroke="#888" />
<text x="325" y="80" text-anchor="middle" fill="currentColor">High-voltage</text>
<text x="325" y="96" text-anchor="middle" fill="currentColor">amplifier</text>
<rect x="410" y="60" width="110" height="50" rx="4" fill="none" stroke="#888" />
<text x="465" y="80" text-anchor="middle" fill="currentColor">Piezo stack</text>
<text x="465" y="96" text-anchor="middle" fill="currentColor">in flexure</text>
<rect x="550" y="60" width="110" height="50" rx="4" fill="none" stroke="#888" />
<text x="605" y="89" text-anchor="middle" fill="currentColor">Stage and load</text>
<rect x="550" y="150" width="110" height="40" rx="4" fill="none" stroke="#888" />
<text x="605" y="175" text-anchor="middle" fill="currentColor">Position sensor</text>
<rect x="270" y="150" width="110" height="40" rx="4" fill="none" stroke="#888" />
<text x="325" y="175" text-anchor="middle" fill="currentColor">Conditioner + ADC</text>
<line x1="130" y1="85" x2="160" y2="85" stroke="#888" marker-end="url(#arr3)" />
<line x1="240" y1="85" x2="270" y2="85" stroke="#888" marker-end="url(#arr3)" />
<line x1="380" y1="85" x2="410" y2="85" stroke="#888" marker-end="url(#arr3)" />
<line x1="520" y1="85" x2="550" y2="85" stroke="#888" marker-end="url(#arr3)" />
<line x1="605" y1="110" x2="605" y2="150" stroke="#888" marker-end="url(#arr3)" />
<line x1="550" y1="170" x2="380" y2="170" stroke="#888" marker-end="url(#arr3)" />
<polyline points="270,170 75,170 75,110" fill="none" stroke="#888" marker-end="url(#arr3)" />
</svg>

---

### Shape Memory Alloy Actuators

#### Physical Principle

SMAs undergo a reversible, diffusionless solid-state transformation between two crystal structures:

- **Austenite** (high-temperature phase, B2 cubic in NiTi): stiff, single well-defined shape.
- **Martensite** (low-temperature phase, monoclinic B19' in NiTi): softer, can form self-accommodated twins and is easily deformed by detwinning.

Four characteristic temperatures describe the transformation: $M_s$ and $M_f$ (martensite start and finish on cooling), and $A_s$ and $A_f$ (austenite start and finish on heating). The heating and cooling paths do not coincide, so there is a **thermal hysteresis** (typically 20 to 40 K for standard binary NiTi, narrower for some ternary alloys and for the intermediate R-phase transformation).

```mermaid
stateDiagram-v2
    [*] --> Martensite
    Martensite --> Austenite: Heating, As to Af
    Austenite --> Martensite: Cooling, Ms to Mf
    Martensite --> DetwinnedMartensite: Applied stress
    DetwinnedMartensite --> Austenite: Heating recovers shape
```

**Behaviors:**

| Behavior | Description |
| --- | --- |
| One-way shape memory effect | Deform in the martensite state, heat above $A_f$ to recover the shape. Cooling alone does not restore the deformation, so a bias force is needed to reset |
| Two-way shape memory effect | The material remembers both a hot and a cold shape after training, with smaller recoverable strain and reduced stability |
| Superelasticity (pseudoelasticity) | Above $A_f$, stress induces martensite and the material recovers large strains (several percent) on unloading, with a stress plateau and hysteresis. Used for springs, guidewires, stents, and compliant elements |
| R-phase transformation | A small-strain (about 1%), low-hysteresis transformation with faster response and longer life, used in some actuators |

The transformation temperatures depend on stress. A higher applied stress raises them approximately linearly:

$$T_{trans}(\sigma) \approx T_{trans}(0) + \frac{\sigma}{C}$$

where the stress-influence coefficient $C$ is typically about 5 to 8 MPa/K for NiTi. A wire carrying a 150 MPa bias stress therefore needs roughly 20 K more heating than the stress-free datasheet temperature suggests.

#### Materials

- **Binary NiTi (near-equiatomic Ni 50 to 51 at%):** the workhorse alloy, with excellent strain recovery and corrosion resistance. Transformation temperatures are extremely composition-sensitive, and a change of about 0.1 at% Ni shifts them by roughly 10 K.
- **Ternary NiTi alloys:** Cu additions narrow the hysteresis, and Hf, Pd, or Pt raise transformation temperatures for high-temperature SMAs.
- **Copper-based (CuAlNi, CuZnAl):** lower cost, less fatigue-resistant and less stable.
- **Iron-based SMAs and magnetic SMAs (for example Ni-Mn-Ga):** niche alternatives, with magnetic SMAs driven by a magnetic field and with faster response.

Typical NiTi properties (approximate): density 6.45 g/cm³, Young's modulus about 70 to 83 GPa in austenite and 28 to 41 GPa in martensite, specific heat about 0.32 to 0.5 kJ/(kg·K), latent heat about 20 to 25 kJ/kg, electrical resistivity about 0.8 to 1.0 µΩ·m.

#### Actuator Configurations

| Configuration | Comment |
| --- | --- |
| Straight wire | Highest force per cross-section, stroke about 3% to 5% of length, simple, needs long length for large stroke |
| Coil spring | Converts small shear strain into large stroke. Shear strain $\gamma = \dfrac{d\,\delta}{\pi\,n_a\,D^{2}}$ for wire diameter $d$, deflection $\delta$, active coils $n_a$, and mean diameter $D$. Lower force than wire |
| Antagonistic pair | Two SMA elements pull against each other, giving bidirectional motion without a bias spring |
| Bias-spring (one-way with return spring) | Simplest design, the spring stretches the SMA in the martensite state |
| Torque tube and rotary actuators | Twisting of tubes or wires for rotary output |
| Strip, film, and sputtered thin-film SMA | MEMS microactuators, with fast response due to high surface-to-volume ratio |
| Wire bundles and braids | Higher force and faster cooling than a single thick wire |
| Hybrid SMA-spring or SMA-bistable mechanisms | Latching and snap-through designs for one-shot and low-duty applications |

#### Thermal Dynamics and Electrical Drive

SMA wires are usually heated directly by **Joule heating** (current through the wire) and cooled by convection, conduction, or forced cooling. The lumped thermal model including latent heat is:

$$m\,c_p\,\frac{dT}{dt} = I^{2}R - h\,A_s\,(T - T_{\infty}) + m\,\Delta H\,\dot{\xi}$$

where $m$ is wire mass, $c_p$ is specific heat, $R$ is the wire resistance, $h$ is the convection coefficient, $A_s$ is the lateral surface area, $T_{\infty}$ is the ambient temperature, $\Delta H$ is the latent heat (J/kg), and $\xi$ is the martensite fraction. The term with $\dot\xi$ is negative (absorbing heat) on heating and positive on cooling.

For a long wire of diameter $d$, the thermal time constant is approximately:

$$\tau_{th} \approx \frac{\rho_m\,c_p\,d}{4\,h}$$

It scales linearly with wire diameter, which is why thin wires respond faster, and the slow step is almost always **cooling**.

A widely used simplified transformation model describes the martensite fraction with cosine functions between the transformation temperatures. On heating, for $A_s \le T \le A_f$:

$$\xi = \frac{1}{2}\left[1 + \cos\!\left(\pi\,\frac{T - A_s}{A_f - A_s}\right)\right]$$

and on cooling, for $M_f \le T \le M_s$:

$$\xi = \frac{1}{2}\left[1 + \cos\!\left(\pi\,\frac{T - M_f}{M_s - M_f}\right)\right]$$

with the transformation temperatures shifted by $\sigma/C$ under load. More complete constitutive models include the Tanaka, Liang-Rogers, and Brinson formulations and Preisach-type hysteresis models.

**Example**

An SMA wire of diameter 150 µm and length 200 mm carries a bias stress of 150 MPa and is designed for 4% contraction. Assume resistivity 0.9 µΩ·m, $h = 150\ \text{W/(m}^2\text{K)}$ (assumed, still air), and a heating current of 0.41 A for 1.5 s.

- Cross-section: $A = \pi(150\times10^{-6})^{2}/4 = 1.767\times10^{-8}$ m²
- Force: $F = \sigma A = 150\times10^{6}\times1.767\times10^{-8} \approx 2.65$ N
- Stroke: $0.04\times200\ \text{mm} = 8$ mm
- Mechanical work: $W = F\,\delta = 2.65\times0.008 \approx 0.021$ J
- Resistance: $R = \rho L/A = 0.9\times10^{-6}\times0.2/1.767\times10^{-8} \approx 10.2\ \Omega$
- Electrical power: $I^{2}R = 0.41^{2}\times10.2 \approx 1.7$ W, so the energy in a 1.5 s pulse is about 2.6 J
- Wire mass: $m = 6450\times1.767\times10^{-8}\times0.2 \approx 2.3\times10^{-5}$ kg
- Thermal time constant: $\tau_{th} \approx \dfrac{6450\times450\times150\times10^{-6}}{4\times150} \approx 0.73$ s
- Steady-state temperature rise at this current: $\Delta T = \dfrac{P}{h\,\pi d L} = \dfrac{1.7}{150\times\pi\times150\times10^{-6}\times0.2} \approx 120$ K

**Output**

The wire can pull about 2.65 N through 8 mm, but uses roughly 2.6 J of electrical energy per pulse to do about 0.02 J of work, an efficiency near 1%. Heating takes about 1 s and natural cooling a further 1 to 3 s in still air, so the cycle time is of the order of several seconds. The constant-temperature estimate shows the current would overheat the wire if held, so current limiting or feedback is essential. The values are approximate because resistivity, convection, and transformation temperatures vary with conditions.

#### Control

- **Open-loop pulsed heating:** a fixed current pulse, simple but sensitive to ambient temperature, airflow, and load.
- **PWM current control:** the duty cycle sets average power. An initial overdrive pulse followed by a lower hold level shortens response time while limiting overheating.
- **Resistance (self-sensing) feedback:** wire resistance changes with phase and strain, so a calibrated resistance-to-strain relation lets the wire act as its own sensor. The relationship is hysteretic and depends on alloy and load, and it must be calibrated for each wire type.
- **Position or temperature feedback:** external sensors (encoders, LVDTs, thermocouples, or infrared sensing) with PID, sliding-mode, or model-based control. Gain scheduling is common because the plant gain and time constant change with phase.
- **Antagonistic pairs** are controlled by heating one wire at a time, sometimes with a stiffness (co-contraction) command.
- **Speeding cooling:** use thinner wires, bundles, forced air, liquid cooling, or heat sinks, or accept a longer cycle.

#### Design Guidelines

- **Strain and cycle life:** recoverable strain in a single cycle can reach several percent, but fatigue life falls sharply as strain and stress increase. A design range of about 2% to 4% strain is typical for thousands to hundreds of thousands of cycles, and lower strain is used for very long life.
- **Stress:** operating stresses on the order of 100 to 200 MPa are typical for repeated cycling, well below the maximum recovery stress.
- **Functional fatigue:** repeated cycling changes transformation temperatures, causes drift in the baseline strain, and reduces stroke. Training and stabilization cycles are applied during manufacturing.
- **Overheating and overstrain:** excessive temperature degrades the actuator, and overstrain causes permanent deformation.
- **Terminations:** NiTi forms a stable oxide and cannot be soldered in the ordinary way. Mechanical crimps or screw clamps are standard, and the termination must not create stress concentrations or bend radii that are too small.
- **Bias elements:** a constant-force bias spring keeps the operating stress more constant than a linear spring.
- **Ambient temperature:** the wire must cool below $M_f$ (shifted by load) for full reset, so the operating ambient range is an important specification.

**Key Points**

- Force and work density are very high, but energy efficiency is low and cycle speed is limited by cooling.
- Transformation temperatures shift with stress and composition, so they must be taken at the operating load.
- Thermal protection (current limit, timeout, temperature monitoring) is essential to avoid overheating.
- Design strain and stress determine fatigue life.

#### Applications

- Compact thermal valves, latches, locks, and release mechanisms
- Small grippers, micro-robots, and biomimetic actuators
- Automotive and appliance actuators (mirror folding, vent flaps, dispensing)
- Medical devices (guidewires, stents, orthodontic wires, surgical tools)
- Aerospace deployment and morphing structures
- Self-adaptive vibration absorbers and thermal safety devices

---

### Soft Actuators

#### Definition and Characteristics

Soft actuators are made of materials with low elastic modulus (typically from kPa to a few MPa, compared with GPa for metals) and deform continuously. Their main characteristics are:

- Large deformation and continuous bending, twisting, extension, or contraction
- Inherent compliance and lower risk to people, products, and the robot itself in contact
- Conformal grasping of irregular objects with simple control
- Low mass and often low cost
- Nonlinear, hysteretic, and viscoelastic behavior that complicates modeling, control, and sensing
- Limited force, bandwidth, and precision compared with rigid actuators

Soft actuators are classified by the stimulus and mechanism:

| Family | Stimulus | Typical Mechanism |
| --- | --- | --- |
| Fluidic elastomer actuators (FEA) | Pressurized air or liquid | Chambers, fiber reinforcement, bellows |
| Fluid-driven artificial muscles (McKibben and relatives) | Pressure | Braided sleeve converts radial expansion to axial contraction |
| Dielectric elastomer actuators (DEA) | High electric field | Maxwell stress compresses and expands a soft film |
| Hydraulically amplified electrostatic actuators (for example HASEL) | High voltage | Electrostatic zipping pushes liquid to deform a pouch |
| Ionic electroactive polymers (IPMC, conducting polymers, ionic gels) | Low voltage, ion transport | Ion migration produces bending or volume change |
| Stimuli-responsive materials | Heat, light, humidity, pH, magnetic field | Liquid crystal elastomers (LCE), hydrogels, shape memory polymers, magnetic soft composites |
| Thermally driven coiled polymer fibers | Heat | Twisted and coiled polymer fibers (for example nylon) contract on heating |
| Tendon- and cable-driven soft structures | Motor-pulled cables | Soft body with external rigid drive |

#### Fluidic Elastomer Actuators

**Designs:**

- **Pneumatic networks (PneuNets):** a series of small chambers in an elastomer body with a stiffer strain-limiting layer. Pressurization inflates the chambers and bends the body.
- **Fiber-reinforced actuators:** fibers wrapped at chosen angles constrain radial expansion, so the actuator elongates, twists, or bends depending on the winding.
- **Bellows and origami actuators:** folded structures (often vacuum-driven) that contract along an axis.
- **Vacuum-driven actuators:** collapse under negative pressure, which gives some protection from bursting.
- **Soft hydraulic actuators:** liquids are almost incompressible, which improves force transfer and position control at the cost of weight and leakage risk.

**Materials and fabrication:** platinum-cure silicone elastomers, polyurethanes, TPU for 3D printing, and fabric-reinforced films. Processes include molding and casting, lamination, heat sealing, stereolithography and direct ink writing, and fused-filament printing of flexible filaments.

**McKibben pneumatic artificial muscle.** A rubber bladder inside a braided sleeve contracts axially when inflated. An ideal (lossless, thin-wall, inextensible braid) model by Chou and Hannaford gives the axial force at gauge pressure $p$:

$$F = \frac{\pi D_0^{2}\,p}{4}\left(3\cos^{2}\theta - 1\right)$$

with $D_0 = b/(n\pi)$, where $b$ is the braid thread length, $n$ is the number of thread turns, and $\theta$ is the braid angle relative to the axis. The length is $L = b\cos\theta$, and the contraction ratio is $\varepsilon = 1 - L/L_0$. The force falls to zero at the braid angle $\theta = \arccos(1/\sqrt{3}) \approx 54.7°$, which sets the maximum theoretical contraction. Real muscles reach smaller contraction (often about 20% to 30%) and lower force because of bladder elasticity, friction, and end effects. They also show significant hysteresis and strong nonlinearity.

**Example**

A McKibben muscle has $D_0 = 20$ mm, $n = 3$ turns (so $b = n\pi D_0 = 0.1885$ m), an initial braid angle $\theta_0 = 20°$ (so $L_0 = 0.177$ m), and operates at 400 kPa gauge.

| Braid angle | Contraction $\varepsilon$ | Force (ideal) |
| --- | --- | --- |
| 20° | 0% | about 207 N |
| 30° | about 7.9% | about 157 N |
| 40° | about 18.5% | about 96 N |
| 50° | about 31.6% | about 30 N |

The maximum theoretical contraction is $1 - \cos(54.7°)/\cos(20°) \approx 38.6\%$.

**Output**

The muscle produces about 207 N at zero contraction, which falls to zero near 39% contraction in the ideal model. The force-contraction relation is steeply falling, unlike a rigid actuator with constant force. Real data shows lower force and contraction and a hysteresis loop between inflation and deflation.

#### Dielectric Elastomer Actuators

A DEA is a compliant capacitor: a soft dielectric film (for example silicone or acrylic) between two compliant electrodes. The applied voltage attracts opposite charges on the electrodes and compresses the film in thickness, so it expands in area. The effective electrostatic (Maxwell) pressure is:

$$p = \varepsilon_0\,\varepsilon_r\,E^{2} = \varepsilon_0\,\varepsilon_r\left(\frac{V}{z}\right)^{2}$$

where $z$ is the film thickness. The factor is twice the classical parallel-plate pressure $\tfrac12\varepsilon E^{2}$ because the compliant electrodes stretch with the film. For a linear-elastic material of modulus $Y$, the thickness strain is approximately:

$$s_z \approx -\frac{p}{Y}$$

**Example**

A silicone DEA film has $\varepsilon_r = 2.8$, thickness $z = 50\ \mu\text{m}$, modulus $Y = 0.5$ MPa, and is driven at 2 kV.

- Electric field: $E = 2000/(50\times10^{-6}) = 40$ MV/m
- Maxwell pressure: $p = 8.854\times10^{-12}\times2.8\times(4\times10^{7})^{2} \approx 4.0\times10^{4}$ Pa (about 40 kPa)
- Thickness strain: $s_z \approx -0.04/0.5 \approx -8\%$, corresponding to an area expansion of roughly 8.6% if the film is incompressible

**Output**

A 2 kV drive gives about 40 kPa of actuation pressure and about 8% thickness strain in this small-strain estimate. Real DEAs have nonlinear hyperelastic behavior, prestretch, and an electromechanical pull-in instability, so the actual strain can differ substantially.

**Key DEA considerations:**

- Drive voltages are high (kV) but currents are very low, so the power supply is small. Stored energy and insulation still require safety design.
- Prestretch increases breakdown strength and strain, but needs a frame.
- Failure modes include dielectric breakdown, electromechanical instability, electrode degradation, and viscoelastic creep.
- Stacked and rolled DEAs raise force. Multilayer architectures multiply the output but need reliable fabrication.
- They can also operate as sensors and generators, since their capacitance changes with deformation.

#### Ionic and Stimuli-Responsive Actuators

| Type | Characteristics |
| --- | --- |
| Ionic polymer-metal composites (IPMC) | Bend at 1 to 5 V, low force, need hydration or encapsulation, slow and with drifting response |
| Conducting polymer actuators (polypyrrole, PEDOT) | Low voltage, volumetric change by ion exchange, stress of a few MPa, slow |
| Liquid crystal elastomers (LCE) | Anisotropic contraction on heating or light as the order-disorder transition occurs, strains of tens of percent |
| Hydrogels | Swelling and deswelling by temperature, pH, or ions, large strain, slow (diffusion-limited) |
| Shape memory polymers | Shape recovery above the glass transition, large deformation, low force, often one-shot |
| Magnetic soft composites | Magnetized particles embedded in elastomers deform under external fields, enabling remote and untethered operation |
| Twisted and coiled polymer fibers (for example nylon) | Low cost, large contraction on heating, slow cooling and modest efficiency |

#### Variable Stiffness and Tendon-Driven Soft Structures

Many soft systems combine compliance with **stiffness modulation** to balance safety with load capacity:

- **Granular and layer jamming:** vacuum around a granular medium or layered sheets raises stiffness by orders of magnitude.
- **Low-melting-point alloys and thermoplastics:** heating softens the structure, cooling stiffens it.
- **Antagonistic pneumatic pairs:** co-contraction raises stiffness without changing position.
- **Tendon-driven soft bodies:** conventional motors pull cables through a soft body, combining compliance with precise actuation.

#### Modeling, Sensing, and Control of Soft Actuators

**Modeling:**

- **Hyperelastic constitutive models** (neo-Hookean, Mooney-Rivlin, Ogden, Yeoh) for elastomers, often with viscoelastic extensions.
- **Finite element analysis** for design of chamber geometries and strain-limiting layers.
- **Piecewise constant curvature (PCC)** kinematics, which represent a soft arm section as a circular arc. This is the most widely used reduced-order model for control.
- **Cosserat rod models** for slender soft structures.
- **Data-driven and learned models** (neural networks, Koopman operators) for systems too complex to model analytically.

**Sensing:** soft systems cannot rely on rigid encoders, so they use embedded soft sensors: liquid-metal and conductive-elastomer strain sensors, capacitive sensors, optical waveguides, fiber Bragg gratings, pressure sensors in chambers, and external vision or motion capture.

**Control:** pressure or voltage control with closed-loop regulators (proportional valves, PID), model-based PCC controllers, feedforward with hysteresis compensation, and learning-based methods. Bandwidth is limited by fluid flow, valve response, and material viscoelasticity.

**Key Points**

- Soft actuators trade precision and bandwidth for compliance and safe interaction.
- Hyperelasticity and viscoelasticity make force-deformation relations nonlinear and rate-dependent.
- Reduced-order models (PCC) enable practical control, and embedded sensing provides the feedback.
- Variable stiffness techniques extend the load capacity of soft structures.

#### Applications

- Soft grippers for food, produce, bags, and irregular parts
- Collaborative-robot end effectors and safe physical interaction
- Wearable assistive and rehabilitation devices, exosuits, and haptic gloves
- Minimally invasive medical instruments and catheters
- Inspection robots for confined and irregular spaces
- Biomimetic and underwater robots
- Tunable optics, adaptive surfaces, and haptic displays (DEA)

---

### Implementation Examples

#### Piezo Stack Sizing Calculator (Python)

```python
import math

EPS0 = 8.854e-12

def stack_params(n, t, area, length, s33E, eps_r, rho=7800.0):
    k_a = area / (s33E * length)                 # stiffness, N/m
    C = n * eps_r * EPS0 * area / t              # small-signal capacitance, F
    m_stack = rho * area * length                # kg
    return k_a, C, m_stack

def stack_performance(n, d33, V, k_a, k_load=0.0):
    free = n * d33 * V                           # free stroke, m
    blocking = k_a * free                        # N
    stroke = free * k_a / (k_a + k_load)         # stroke against a spring, m
    return free, blocking, stroke

def drive_requirements(C, f, v_pp, tan_d):
    i_pk = math.pi * f * C * v_pp                # A
    p_loss = (math.pi / 4.0) * f * C * v_pp**2 * tan_d   # W
    return i_pk, p_loss

def resonance(k_a, m_load, m_stack):
    return math.sqrt(k_a / (m_load + m_stack / 3.0)) / (2.0 * math.pi)

n, t = 100, 100e-6
area, length = 25e-6, 10e-3
d33, s33E, eps_r = 500e-12, 20e-12, 2000.0
V = 100.0

k_a, C, m_st = stack_params(n, t, area, length, s33E, eps_r)
free, F_b, s_load = stack_performance(n, d33, V, k_a, k_load=0.1 * k_a)
i_pk, p_d = drive_requirements(C, f=1000.0, v_pp=V, tan_d=0.02)
f0 = resonance(k_a, m_load=0.010, m_stack=m_st)

print(f"Free stroke:        {free * 1e6:.2f} um")
print(f"Blocking force:     {F_b:.0f} N")
print(f"Stiffness:          {k_a * 1e-6:.0f} N/um")
print(f"Capacitance:        {C * 1e6:.3f} uF")
print(f"Stroke (k_L=0.1ka): {s_load * 1e6:.2f} um")
print(f"Peak current 1 kHz: {i_pk:.3f} A")
print(f"Dielectric heating: {p_d:.3f} W")
print(f"Resonance (10 g):   {f0 / 1000:.1f} kHz")
```

**Output**

The script should report a free stroke of 5.00 µm, a blocking force of 625 N, a stiffness of 125 N/µm, a capacitance of about 0.44 µF, a loaded stroke of about 4.55 µm, a peak current of about 0.14 A, dielectric heating of about 0.07 W, and a 10 g-loaded resonance of about 17 kHz. These match the hand calculation. The model is linear and ignores hysteresis, preload effects, large-signal capacitance increase, and temperature dependence.

#### Prandtl-Ishlinskii Hysteresis Model for a Piezo Actuator (Python)

```python
import numpy as np

class PlayOperator:
    """Play (backlash) operator with threshold r."""
    def __init__(self, r):
        self.r = r
        self.y = 0.0

    def step(self, x):
        self.y = max(x - self.r, min(x + self.r, self.y))
        return self.y

class PrandtlIshlinskii:
    def __init__(self, radii, weights):
        self.ops = [PlayOperator(r) for r in radii]
        self.w = np.asarray(weights, dtype=float)

    def step(self, x):
        return float(sum(w * op.step(x) for w, op in zip(self.w, self.ops)))

# Normalized input voltage 0..1, normalized displacement out
radii   = [0.00, 0.06, 0.12, 0.18, 0.24, 0.30]
weights = [0.60, 0.12, 0.10, 0.08, 0.06, 0.04]
model = PrandtlIshlinskii(radii, weights)

up   = np.linspace(0.0, 1.0, 501)
down = np.linspace(1.0, 0.0, 501)
y_up   = np.array([model.step(x) for x in up])
y_down = np.array([model.step(x) for x in down])

full_scale = y_up[-1]
gap = y_down[250] - y_up[250]                # both at input = 0.5
print(f"Full-scale output:          {full_scale:.3f}")
print(f"Hysteresis at mid-range:    {100 * gap / full_scale:.1f} % of full scale")
```

**Output**

The script should report a mid-range hysteresis gap of roughly 12% of full scale, typical of open-loop soft PZT. In practice, radii and weights are identified by fitting the model to a measured voltage-displacement loop, and the inverse Prandtl-Ishlinskii model (itself of the same form) is placed in series before the amplifier as a feedforward compensator. The model is rate-independent, so it does not capture creep or dynamics, which require additional elements.

#### SMA Wire Thermal and Hysteresis Simulation (Python)

```python
import numpy as np

# Wire and material (approximate NiTi values)
d, L = 150e-6, 0.200
A = np.pi * d**2 / 4.0
A_side = np.pi * d * L
rho_m, cp, dH = 6450.0, 450.0, 2.4e4          # kg/m^3, J/(kg K), J/kg
rho_e = 0.9e-6                                 # ohm m
R = rho_e * L / A
m = rho_m * A * L

h, T_inf = 150.0, 25.0                         # W/(m^2 K) (assumed), ambient C
sigma, C_sigma = 150e6, 7e6                    # bias stress (Pa), Pa/K
eps_max = 0.04                                 # design recoverable strain

shift = sigma / C_sigma                        # stress shift of transformation temps
As, Af = 68.0 + shift, 78.0 + shift
Ms, Mf = 58.0 + shift, 40.0 + shift

def xi_heat(T):
    if T <= As: return 1.0
    if T >= Af: return 0.0
    return 0.5 * (1.0 + np.cos(np.pi * (T - As) / (Af - As)))

def xi_cool(T):
    if T >= Ms: return 0.0
    if T <= Mf: return 1.0
    return 0.5 * (1.0 + np.cos(np.pi * (T - Mf) / (Ms - Mf)))

I_on, t_pulse = 0.41, 1.5
dt, t_end = 1e-3, 6.0
n = int(t_end / dt)

T, xi = T_inf, 1.0
T_log = np.empty(n)
xi_log = np.empty(n)

for k in range(n):
    t = k * dt
    I = I_on if t < t_pulse else 0.0
    dT = (I**2 * R - h * A_side * (T - T_inf)) / (m * cp) * dt
    xi_prev = xi
    if dT > 0.0:
        xi = min(xi, xi_heat(T + dT))          # heating branch: martensite fraction only falls
    else:
        xi = max(xi, xi_cool(T + dT))          # cooling branch: martensite fraction only rises
    T += dT + dH * (xi - xi_prev) / cp         # latent heat: absorbed on heating, released on cooling
    T_log[k], xi_log[k] = T, xi

contraction_mm = eps_max * (1.0 - xi_log) * L * 1e3
time = np.arange(n) * dt
peak = contraction_mm.max()
i_peak = int(contraction_mm.argmax())
t90 = time[np.argmax(contraction_mm >= 0.9 * peak)]
t_rel = time[i_peak + np.argmax(contraction_mm[i_peak:] <= 0.1 * peak)]

e_elec = I_on**2 * R * t_pulse
w_mech = sigma * A * peak * 1e-3

print(f"Wire resistance:          {R:.1f} ohm")
print(f"Peak contraction:         {peak:.2f} mm")
print(f"Time to 90% contraction:  {t90:.2f} s")
print(f"Time to release to 10%:   {t_rel:.2f} s")
print(f"Peak temperature:         {T_log.max():.0f} C")
print(f"Electrical energy:        {e_elec:.2f} J")
print(f"Mechanical work:          {w_mech:.3f} J  (efficiency {100 * w_mech / e_elec:.1f} %)")
```

**Output**

The script should show a wire resistance near 10 Ω, a peak contraction near 8 mm (4% of 200 mm), contraction reaching 90% within about a second of the start of heating, and release after the pulse over a further one to three seconds. The efficiency should come out near 1%. The model uses a lumped temperature, a fixed resistivity and convection coefficient, a simple cosine hysteresis, and no inner minor-loop behavior, so it is useful for trends such as the effect of current, diameter, and ambient temperature, and should be calibrated against measured data before quantitative use.

#### SMA Drive Protection Logic (C)

```c
#include <stdint.h>
#include <stdbool.h>

typedef struct {
    float    duty_limit;     /* hard cap on PWM duty, 0..1 */
    float    i_max_A;        /* over-current trip level */
    float    r_stop_ohm;     /* calibrated resistance at which heating stops */
    uint32_t max_on_ms;      /* maximum continuous heating time */
    uint32_t cool_ms;        /* mandatory cool-down after a timeout */
    uint32_t on_ms;          /* running heating time */
    uint32_t lock_ms;        /* remaining lockout time */
    bool     fault;          /* latched fault */
} sma_guard_t;

/* Call once per control tick. v_meas_V and i_meas_A must be averaged over
   the PWM period. Returns the duty cycle that may actually be applied. */
float sma_guard_step(sma_guard_t *g, float duty_cmd,
                     float i_meas_A, float v_meas_V, uint32_t dt_ms)
{
    if (g->fault) return 0.0f;

    if (i_meas_A > g->i_max_A) {           /* over-current: latch a fault */
        g->fault = true;
        return 0.0f;
    }

    if (g->lock_ms > 0) {                  /* cool-down lockout */
        g->lock_ms = (g->lock_ms > dt_ms) ? (g->lock_ms - dt_ms) : 0;
        g->on_ms = 0;
        return 0.0f;
    }

    float duty = duty_cmd;
    if (duty < 0.0f) duty = 0.0f;
    if (duty > g->duty_limit) duty = g->duty_limit;

    if (duty > 0.0f && i_meas_A > 0.05f) { /* resistance-based end-of-contraction */
        float r = v_meas_V / i_meas_A;
        if (r < g->r_stop_ohm) duty = 0.0f;
    }

    if (duty > 0.0f) {
        g->on_ms += dt_ms;
        if (g->on_ms >= g->max_on_ms) {    /* heating timeout */
            g->lock_ms = g->cool_ms;
            g->on_ms = 0;
            duty = 0.0f;
        }
    } else {
        g->on_ms = 0;
    }
    return duty;
}
```

**Output**

The function caps the duty, trips on over-current, stops heating when the calibrated resistance threshold signals that contraction is complete, and enforces a maximum heating time followed by a cool-down lockout. Near the resistance threshold it acts as a bang-bang hold, so the wire cycles between heating and cooling around the target, and a hysteresis band on the threshold reduces chatter. The resistance threshold must be calibrated for each wire, load, and temperature range, and the software limits should be backed by a hardware current limit and, where hazardous, an independent over-temperature device.

---

### Protection, Safety, and Reliability

**Piezoelectric systems**

- Amplifiers operate from tens to about a thousand volts. Capacitive loads store charge, so disconnected stacks can remain hazardous. Bleed resistors and discharge procedures are required.
- Mechanical shock, temperature change, or pressure on a disconnected piezo can generate a dangerous voltage (direct and pyroelectric effects).
- Over-voltage, reverse voltage, over-temperature, and excessive AC drive can depolarize or crack the ceramic. Current limiting, voltage limits, and temperature monitoring protect the actuator.
- Brittle ceramics fail by cracking under tension, shear, impact, or poor preload. Cracks cause localized heating and eventually short circuits.
- In high-power ultrasonic devices, hot surfaces and acoustic noise or ultrasonic exposure are hazards.

**SMA systems**

- Wires and springs can reach temperatures above 100 °C, which is a burn and ignition hazard in flammable atmospheres.
- Wire fracture and snap-back can release stored energy. Guards or containment are appropriate for higher forces.
- Failure to cool or overdriving leads to overheating and permanent degradation.
- Pinch points: SMA forces can be large relative to their size.
- Nickel release is a biocompatibility consideration in medical and wearable uses, so surface treatment and regulatory requirements apply.

**Soft actuators**

- Pneumatic and hydraulic soft actuators store energy, and rupture can release fluid or cause a sudden motion. Pressure regulators and relief valves limit maximum pressure.
- DEAs and electrostatic soft actuators operate at kV, with insulation, current-limited supplies, and discharge paths.
- Materials in contact with food or patients need compatible, certified materials.
- Soft systems are inherently safer for contact, but collaborative-robot safety still requires a risk assessment under applicable standards (for example ISO 10218 and ISO/TS 15066 for collaborative robot applications, and IEC 60601 series for medical devices where relevant).

**Reliability and failure modes**

| Actuator | Failure Mode | Typical Causes | Indicators |
| --- | --- | --- | --- |
| Piezo | Depolarization | Excess temperature, reverse or excessive field | Falling stroke and capacitance |
| Piezo | Cracking or delamination | Tension, shear, impact, over-drive | Reduced stiffness, leakage current, arcing |
| Piezo | Humidity failure | Moisture ingress, condensation | Rising leakage current |
| SMA | Functional fatigue | Cycling, high strain or stress | Drifting baseline, reduced stroke, shifted transformation temperatures |
| SMA | Overheating damage | Excess current, blocked cooling | Permanent deformation, loss of memory |
| SMA | Termination failure | Crimp slip, stress concentration | Broken wire at the clamp |
| Soft fluidic | Leakage or rupture | Material fatigue, tears, over-pressure | Pressure loss, change in pressure-deflection curve |
| Soft fluidic | Viscoelastic drift | Creep, hysteresis, temperature change | Shifting response, calibration loss |
| DEA | Dielectric breakdown | Defects, over-field, contamination | Arcing, short circuit, puncture |
| DEA | Electromechanical instability | Too high voltage for prestretch | Sudden collapse of film thickness |

---

### Industry 4.0 Integration

**Interfaces and communication**

- Piezo controllers and nanopositioning systems typically accept analog setpoints (for example ±10 V) and provide digital interfaces (Ethernet, EtherCAT, USB, serial) for position commands, waveforms, and diagnostics. Integration with PLC motion systems uses standard fieldbuses and sometimes PLCopen motion function blocks.
- SMA drivers are usually PWM or current-controlled power stages with analog or digital command input, and compact devices can use IO-Link or CAN for parameterization and monitoring.
- Soft-robot systems use proportional pressure regulators and valve terminals on fieldbuses (PROFINET, EtherNet/IP, EtherCAT, IO-Link), plus analog and digital sensor interfaces for embedded soft sensors.
- OPC UA and MQTT gateways publish actuator state, cycle counts, and diagnostics to MES, SCADA, and cloud analytics. Feature availability and semantic models vary by vendor.

**Condition monitoring and predictive maintenance**

- **Piezo:** track capacitance, leakage current, resonance frequency, loss tangent, and stroke-per-volt over time. A fall in capacitance or stroke indicates depolarization or cracking, a rise in leakage indicates moisture or insulation damage, and a shift in resonance indicates a changed mechanical interface or preload.
- **SMA:** track cycle count, wire resistance, stroke at fixed current, time-to-contraction, and baseline drift. A decrease in stroke or a shift in heating time flags functional fatigue. Ambient temperature logging helps separate environmental effects from degradation.
- **Soft fluidic:** monitor pressure-volume curves, inflation time, leak rate, and embedded sensor drift. Changes in response at constant pressure indicate material fatigue, leaks, or creep.
- **DEA:** monitor capacitance, leakage current, and electrical response. Partial discharge or rising leakage signals impending breakdown.
- Edge devices extract features from high-rate signals, and summary metrics are forwarded to MES or cloud analytics. Thresholds and model accuracy must be tuned per installation and may vary.

**Digital twin and virtual commissioning.** The electromechanical model of the piezo stack with a Prandtl-Ishlinskii hysteresis element, the thermal and transformation model of the SMA, and PCC or finite element models of soft actuators can be combined with the plant model. They support controller tuning, trajectory planning, and fault injection before hardware is built, and parameter identification from measured data keeps the twin aligned with the physical device as it ages.

**Energy management.** Piezo and DEA actuators hold position with almost no power (only leakage), and energy-recovering amplifiers reduce dissipation in dynamic operation. SMA holding and cycling draw continuous electrical power, so latching mechanisms and duty-cycle limiting reduce energy use. Pneumatic soft actuators consume compressed air that must be budgeted like any pneumatic system.

**Typical applications**

- Semiconductor, optics, and metrology positioning (piezo)
- Dosing, inkjet, and precision valve systems (piezo bender, stack)
- Compact latches, thermal safety devices, and appliance actuators (SMA)
- Food, logistics, and e-commerce picking with soft grippers
- Collaborative-robot end effectors and assistive wearables (soft)
- Medical instruments, catheters, and surgical tools (SMA, soft)
- Haptic and tactile feedback interfaces

---

### Troubleshooting Guide

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Piezo stage drifts after a move | Creep | Use feedback or creep compensation, allow settling time |
| Piezo position does not track command linearly | Hysteresis | Add hysteresis compensation, use sensor feedback or charge drive |
| Piezo stage rings after a step | Lightly damped resonance | Add a notch filter, input shaping, or damping feedback, slow the command |
| Piezo stroke falls over time | Depolarization or cracking | Check temperature, drive limits, capacitance, and preload |
| Piezo amplifier overheats or limits | Reactive current at high frequency and capacitance | Reduce amplitude or frequency, use a higher-current or energy-recovering amplifier |
| Piezo leakage current rising | Humidity, contamination, insulation damage | Dry and inspect, check sealing and cable insulation |
| Ultrasonic motor loses speed or stalls | Off-resonance drive, worn friction layer, changed preload | Retune frequency tracking, check wear and preload |
| SMA does not contract fully | Current too low, too much load, high ambient or cooling, stress shift of $A_f$ | Verify heating current and wire temperature, compare load stress to design |
| SMA does not return fully | Insufficient bias force, incomplete cooling, ambient above $M_f$ | Add bias spring force, allow cooling time, check ambient temperature |
| SMA stroke decays over cycles | Functional fatigue from high strain or stress | Reduce design strain and stress, retrain, replace wire |
| SMA breaks at the terminal | Crimp stress concentration, bending at clamp | Use proper crimps, add strain relief, avoid sharp bends |
| SMA overheats or smells | Excess current, no timeout, blocked cooling | Add current limit, timeout, and temperature feedback |
| Soft actuator does not reach full deflection | Leak, insufficient pressure or flow, high load | Test for leaks, check pressure at the actuator and regulator response |
| Soft actuator response drifts | Viscoelastic creep, temperature change | Use feedback from embedded sensors, recalibrate |
| Soft actuator bulges or bursts locally | Weak spot, over-pressure, inadequate strain-limiting layer | Reduce pressure, inspect the wall and reinforcement |
| DEA fails suddenly | Dielectric breakdown or instability | Reduce voltage, increase prestretch or thickness, inspect for defects |
| DEA response weakens over time | Electrode degradation, viscoelastic creep | Check electrode conductivity, use proper frame and prestretch |

---

### Conclusion

Piezoelectric, shape memory alloy, and soft actuators extend actuation beyond conventional motors and fluid power. Piezoelectric actuators convert an electric field into a tiny but extremely precise and fast strain, and require high-voltage reactive drive, preload, and compensation of hysteresis, creep, and resonance. SMA actuators convert heat into large force and work through a reversible phase transformation, and their speed, efficiency, and life are governed by thermal management, stress-dependent transformation temperatures, and functional fatigue. Soft actuators exchange stiffness and precision for large deformation and safe compliance, and depend on hyperelastic modeling, embedded sensing, and variable stiffness techniques to perform useful work. In CPS and Industry 4.0 systems, instrumented and networked versions of these actuators support precision manufacturing, compact mechanisms, and safe human-robot interaction, while digital twins and condition monitoring of capacitance, resistance, pressure, and cycle counts turn material-level degradation into maintainable, predictable behavior.

**Related Topics**

- Nanopositioning stage design and flexure mechanisms
- Hysteresis modeling and compensation (Preisach, Prandtl-Ishlinskii, Bouc-Wen)
- Charge drive and energy-recovering piezo amplifiers
- Ultrasonic and inertial piezo motors
- Piezoelectric sensing, self-sensing, and energy harvesting
- Constitutive modeling of shape memory alloys (Tanaka, Liang-Rogers, Brinson)
- Magnetic shape memory alloys and high-temperature SMAs
- Fatigue and training of NiTi actuators
- Dielectric elastomer and HASEL actuator design
- Soft robot modeling: hyperelasticity, piecewise constant curvature, Cosserat rods
- Soft sensors and proprioception (liquid metal, optical waveguides, capacitive)
- Variable stiffness mechanisms and jamming
- Liquid crystal elastomers, hydrogels, and magnetic soft materials
- Safety standards for collaborative and medical robotics (ISO 10218, ISO/TS 15066, IEC 60601)
## Electrohydrostatic Actuators


### Overview

Electrohydrostatic Actuators (EHAs) are self-contained, power-by-wire linear or rotary actuators that combine a local hydraulic circuit with an electric variable-speed motor-pump unit, eliminating the need for a centralized hydraulic power distribution system (long runs of high-pressure supply and return lines from a central pump). Each EHA carries its own reservoir, pump, and, in most implementations, its own hydraulic fluid loop, and is controlled purely through the electrical signal driving the motor. EHAs are a core "more electric" architecture actuator, most prominently deployed in aerospace flight control surfaces, but increasingly used in industrial and mobile hydraulics.

### Fundamental Operating Principle

An EHA replaces the conventional hydraulic servo-valve (which throttles flow from a constant-pressure central supply to modulate actuator motion) with direct speed/torque control of a small, dedicated pump. A variable-speed electric motor (typically a brushless DC or permanent magnet synchronous motor) drives a fixed- or variable-displacement hydraulic pump, which directly pressurizes and displaces fluid to and from the two chambers of a hydraulic cylinder (or hydraulic motor for rotary output). Motor speed and direction set flow rate and direction, which in turn set actuator velocity and direction; motor torque sets the achievable force/pressure.

Because there is no throttling valve dissipating energy across a pressure drop (as in a conventional valve-controlled hydraulic actuator), EHAs are fundamentally more energy-efficient at partial load and idle conditions — the pump only consumes power proportional to the actual flow and pressure demanded by the load, rather than continuously supplying a constant system pressure that is throttled down as needed.

**Key Points**

- EHAs are a subclass of the broader Power-By-Wire (PBW) actuator family, which also includes Electromechanical Actuators (EMAs); EHAs retain hydraulic fluid as the force-transmission medium, while EMAs use a mechanical transmission (ballscrew, roller screw) directly coupled to the motor.
- Most EHA designs use a closed-loop hydraulic circuit (fluid recirculates only between the pump and the two actuator chambers) rather than an open-loop circuit drawing from and returning to a large reservoir, minimizing fluid volume and reservoir size.
- A small compensation/makeup reservoir with a low-pressure accumulator is typically included to account for the differential fluid volume between actuator chambers when using an asymmetric (single-rod) cylinder, and to accommodate thermal expansion and internal leakage makeup.

### System Architecture

```mermaid
flowchart LR
    A[Flight Control Computer / Controller] --> B[Motor Drive Electronics]
    B --> C[Variable-Speed Electric Motor]
    C --> D[Fixed or Variable Displacement Pump]
    D --> E[Chamber A - Hydraulic Cylinder]
    D --> F[Chamber B - Hydraulic Cylinder]
    E --> G[Actuator Rod / Output]
    F --> G
    H[Compensation Reservoir + Accumulator] --> D
    G --> I[Position Sensor - LVDT/RVDT]
    I --> A
    C --> J[Motor Speed/Position Sensor - Resolver]
    J --> A
```

### Core Subsystems

**Electric Motor and Drive Electronics**

Typically a brushless DC (BLDC) or permanent magnet synchronous motor (PMSM), selected for high power density, absence of brushes (reliability, no arcing/sparking risk relevant in fuel-adjacent aerospace environments), and precise closed-loop speed/torque control via field-oriented control (FOC) commutation.

**Hydraulic Pump**

- **Fixed-displacement pump** (most common in modern EHA designs): flow rate is controlled entirely by motor speed. Simpler, but pump (and thus motor) must operate across the full speed range including near-zero-speed high-torque conditions, which stresses motor thermal design at sustained high-force, low-velocity operating points.
- **Variable-displacement pump**: adds a second control axis (swash-plate angle or equivalent), allowing the motor to operate closer to a constant, efficient speed while displacement modulates flow — increases mechanical complexity but can improve efficiency and dynamic response across the operating envelope.

**Hydraulic Cylinder / Actuator**

Conventional double-acting hydraulic cylinder (linear EHA) or hydraulic motor (rotary EHA), converting hydraulic pressure/flow into mechanical force/torque and displacement/velocity output.

**Sensing and Control Loop**

Closed-loop position (and often velocity/force) control is implemented via feedback from a Linear/Rotary Variable Differential Transformer (LVDT/RVDT) or equivalent position sensor on the actuator output, combined with a motor-mounted resolver or encoder for commutation and motor-speed feedback. Control law is typically a nested-loop architecture: an inner motor current/torque loop, a velocity loop, and an outer position loop.

### Comparison to Related Actuator Architectures

| Property | EHA | Conventional Valve-Controlled Hydraulic | EMA (Electromechanical) |
| --- | --- | --- | --- |
| Power source | Local electric + local hydraulics | Central hydraulic supply | Local electric only |
| Central hydraulic lines required | No | Yes | No |
| Energy efficiency at partial load | High | Low (throttling losses) | High |
| Force/power density | High | Very high | Moderate |
| Failure mode on jam | Hydraulic fluid can still flow around a jammed pump path in some designs | Total loss of that circuit typically affects all valve-controlled actuators on it | Mechanical jam can lock the actuator entirely (no bypass path) |
| Single-point hydraulic leak impact | Localized to one actuator | Can affect entire hydraulic circuit | Not applicable (no hydraulic fluid) |
| Typical application maturity | Aerospace-proven, growing industrial adoption | Legacy standard in aerospace/industrial | Growing, especially at lower force levels |

**[Inference]** The relative efficiency and reliability comparisons above reflect well-documented, widely cited trade-offs from aerospace "more electric aircraft" literature; specific numeric efficiency percentages and MTBF figures are platform- and vendor-specific and are not included here as fixed values.

### Illustration: Electrohydrostatic Actuator Functional Schematic (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360">
<rect width="700" height="360" fill="#ffffff" />
<text x="350" y="28" font-size="18" text-anchor="middle" font-family="sans-serif" font-weight="bold">Electrohydrostatic Actuator (EHA) — Functional Schematic (svg_diagram)</text>

<circle cx="100" cy="150" r="40" fill="none" stroke="#333333" stroke-width="2" />
<text x="100" y="145" font-size="12" text-anchor="middle" font-family="sans-serif">Electric</text>
<text x="100" y="160" font-size="12" text-anchor="middle" font-family="sans-serif">Motor</text>

<rect x="30" y="60" width="140" height="40" fill="none" stroke="#333333" stroke-width="1.5" />
<text x="100" y="83" font-size="11" text-anchor="middle" font-family="sans-serif">Motor Drive Electronics</text>
<line x1="100" y1="100" x2="100" y2="110" stroke="#333333" stroke-width="1.5" />

<rect x="160" y="130" width="60" height="40" fill="none" stroke="#333333" stroke-width="2" />
<text x="190" y="153" font-size="11" text-anchor="middle" font-family="sans-serif">Pump</text>
<line x1="140" y1="150" x2="160" y2="150" stroke="#333333" stroke-width="2" />

<rect x="330" y="120" width="220" height="60" fill="none" stroke="#333333" stroke-width="2" />
<line x1="440" y1="120" x2="440" y2="180" stroke="#333333" stroke-width="3" />
<rect x="440" y="135" width="10" height="30" fill="#888888" />
<line x1="450" y1="150" x2="520" y2="150" stroke="#555555" stroke-width="6" />
<text x="390" y="115" font-size="11" text-anchor="middle" font-family="sans-serif">Chamber A</text>
<text x="490" y="115" font-size="11" text-anchor="middle" font-family="sans-serif">Chamber B</text>
<text x="530" y="145" font-size="11" font-family="sans-serif">Rod</text>

<path d="M220,140 L330,140" stroke="#3366cc" stroke-width="3" fill="none" />
<path d="M220,160 L330,160" stroke="#3366cc" stroke-width="3" fill="none" />
<text x="275" y="132" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#3366cc">to A</text>
<text x="275" y="178" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#3366cc">to B</text>

<rect x="160" y="230" width="60" height="50" fill="none" stroke="#333333" stroke-width="1.5" />
<text x="190" y="250" font-size="10" text-anchor="middle" font-family="sans-serif">Compensation</text>
<text x="190" y="263" font-size="10" text-anchor="middle" font-family="sans-serif">Reservoir</text>
<path d="M190,230 L190,190 L190,170" stroke="#3366cc" stroke-width="2" fill="none" stroke-dasharray="4,3" />

<rect x="560" y="130" width="90" height="40" fill="none" stroke="#cc3333" stroke-width="1.5" />
<text x="605" y="153" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#cc3333">LVDT Position</text>
<line x1="550" y1="150" x2="560" y2="150" stroke="#cc3333" stroke-width="1.5" stroke-dasharray="3,2" />
<rect x="60" y="200" width="80" height="30" fill="none" stroke="#cc3333" stroke-width="1.5" />
<text x="100" y="219" font-size="10" text-anchor="middle" font-family="sans-serif" fill="#cc3333">Resolver</text>
<line x1="100" y1="190" x2="100" y2="200" stroke="#cc3333" stroke-width="1.5" stroke-dasharray="3,2" />

<text x="350" y="330" font-size="11" text-anchor="middle" font-family="sans-serif" fill="`#555555`">Motor speed/direction directly sets pump flow rate/direction — no throttling valve in the primary power path</text>

</svg>

### Governing Relationships

Actuator velocity is set directly by pump flow rate, which is a function of pump displacement and motor speed:

$$Q = D_p \cdot \omega_m \cdot \eta_v$$

Where $Q$ is volumetric flow rate, $D_p$ is pump displacement per revolution, $\omega_m$ is motor angular speed, and $\eta_v$ is volumetric efficiency (accounting for internal leakage losses).

Actuator linear velocity follows from flow rate and the effective piston area:

$$v = \frac{Q}{A_p}$$

Where $A_p$ is the effective piston area on the active side of the cylinder (differing between the rod-side and cap-side chambers in a single-rod cylinder, which is why compensation volume management matters).

Output force is a function of differential pressure across the piston and effective area:

$$F = \Delta P \cdot A_p$$

Motor torque required to sustain a given pressure follows from pump displacement and mechanical/hydraulic efficiency:

$$T_m = \frac{\Delta P \cdot D_p}{\eta_m}$$

Where $\eta_m$ is the combined mechanical-hydraulic efficiency of the pump.

### Thermal Management

A key design constraint distinguishing EHAs from centrally-supplied hydraulic systems: because the EHA's hydraulic fluid volume is small and localized, and the pump/motor unit is compact, waste heat from pump inefficiency and motor I²R losses is concentrated in a small thermal mass with limited convective surface area. Thermal management (heat sinking of motor drive electronics, sizing of the compensation reservoir for heat capacity, and sometimes dedicated cooling circuits) is a significant part of EHA design, particularly for duty cycles involving sustained high-force, low-velocity ("stall-like") operation where motor current is high but mechanical power output is low, and nearly all input energy is dissipated as heat.

**[Inference]** This thermal constraint is a well-established design driver in EHA literature; the specific duty-cycle thresholds at which thermal limits become binding are application- and design-specific rather than governed by a universal figure.

### Failure Modes and Redundancy

**Key Points**

- **Internal leakage / seal degradation**: reduces volumetric efficiency over time, manifesting as reduced maximum velocity and increased position-hold drift under load.
- **Pump cavitation**: can occur if the compensation reservoir cannot supply makeup fluid fast enough during rapid direction reversals or at low ambient pressure/altitude (a specific aerospace design concern), causing noise, reduced efficiency, and accelerated pump wear.
- **Motor drive electronics failure**: a common single-point-failure concern; safety-critical EHA installations (e.g., primary flight control surfaces) typically use redundant motor windings, dual drive electronics channels, or multiple independent EHA units per control surface to meet fault-tolerance requirements.
- **Loss of electrical power**: unlike a centrally-supplied hydraulic actuator (which can remain operational if the electrical system fails but hydraulic supply is intact), an EHA's actuation is entirely dependent on electrical power to the motor drive — redundant/independent electrical power supply architecture is therefore a system-level requirement in safety-critical applications.
- **[Unverified]** Specific fault-tolerant architectures (e.g., number of redundant channels, specific failure-mode-and-effects allocations) vary substantially by aircraft/platform certification requirements and are not summarized here as fixed values.

### Applications

- **Aerospace primary and secondary flight control surfaces**: ailerons, spoilers, rudders, and increasingly primary flight control actuation on "more electric aircraft" platforms, replacing centralized hydraulic systems to reduce aircraft weight (eliminating long hydraulic line runs) and improve maintainability.
- **Unmanned Aerial Vehicles (UAVs)**: EHAs provide high force density without the weight and complexity of a centralized hydraulic system, suited to smaller airframes.
- **Industrial and mobile hydraulics**: excavators, injection molding machines, and press applications where energy efficiency gains from eliminating valve throttling losses provide substantial operating cost reduction, particularly in duty cycles with significant idle/partial-load time.
- **Marine and offshore actuation**: localized, self-contained actuation reducing the need for long hydraulic runs in vessels.

### Advantages and Limitations Summary

**Key Points**

- **Advantages**: eliminates centralized hydraulic distribution (reduced weight, reduced leak-path exposure, improved maintainability via line-replaceable units), higher energy efficiency at partial load versus valve-controlled hydraulics (no throttling losses), precise closed-loop electrical control, modular/self-contained installation.
- **Limitations**: fully dependent on electrical power availability (requires redundant electrical architecture in safety-critical use), thermal management challenges under sustained high-force/low-speed duty cycles, higher unit cost and complexity than a simple valve-controlled actuator sharing a central supply, motor and pump must be sized for peak transient demand (no shared central reservoir/accumulator to buffer peak flow across multiple actuators).

### Related Topics

- Electromechanical Actuators (EMA) — comparison of transmission-based vs hydraulic-based power-by-wire actuation
- More Electric Aircraft (MEA) Architecture
- Field-Oriented Control (FOC) for Brushless DC/PMSM Motors
- Fixed vs Variable Displacement Hydraulic Pump Design
- Redundancy and Fault-Tolerant Actuator Architectures in Safety-Critical Systems
- Hydraulic Servo-Valve Control (comparison baseline)
- Actuator Thermal Modeling and Duty-Cycle Rating
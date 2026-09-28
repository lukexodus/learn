## Piezoelectric Actuator Types and Applications


### Overview

Piezoelectric actuators translate the converse piezoelectric effect — material strain induced by an applied electric field — into usable mechanical displacement or force through several distinct structural configurations. Each configuration trades off displacement magnitude, force output, response bandwidth, and mechanical complexity differently, making the choice of actuator type dependent on the specific balance of stroke, force, and speed the application demands.

### Stack Actuators

**Key Points**

- Constructed from multiple thin piezoceramic layers (or discs) stacked and electrically connected in parallel (mechanically in series), each layer poled and driven such that individual layer strains sum along the stack axis
- Displacement per layer is small (a fraction of a percent of layer thickness), but stacking many thin layers achieves usable total displacement (typically tens to a few hundred micrometers for practical stack lengths) while keeping drive voltage per layer low, since thinner layers require less voltage to achieve a given field strength ($E = V/t$)
- Produce the highest force output and stiffness among common piezoelectric actuator configurations, since strain acts directly along the stack's compressive axis without geometric amplification or bending
- Require mechanical preload (typically via an external spring or preload mechanism, sometimes integrated into a stack actuator housing) because piezoceramic material is weak in tension; preload ensures the stack remains in compression throughout the full actuation cycle, including during dynamic operation where inertial forces could otherwise induce tensile stress

Stack actuators are the standard choice where high force, high stiffness, high bandwidth, and moderate (micrometer-scale) displacement are required.

### Bender / Bimorph Actuators

**Key Points**

- Constructed from two thin piezoceramic layers bonded to opposite sides of a central shim (or to each other directly, in a true bimorph), such that applying opposite-polarity fields (or oppositely poled layers with a common field) causes one layer to expand while the other contracts, producing a net bending moment
- The bending geometry amplifies small in-plane strains into much larger out-of-plane tip displacement (potentially millimeters), at the cost of substantially reduced force output and stiffness compared to stack actuators — a direct displacement-versus-force trade-off inherent to the bending geometry
- **Unimorph** configurations use a single active piezoceramic layer bonded to a passive elastic substrate, producing bending through differential strain between the active and passive layers, offering a simpler and often lower-cost construction than true bimorphs at generally lower displacement/force output

Bender actuators are favored where relatively large displacement is needed but force requirements are modest — the inverse application profile from stack actuators.

### Tube (Cylindrical) Actuators

**Key Points**

- A cylindrical piezoceramic tube with segmented outer electrodes (commonly four quadrant electrodes) and a continuous inner electrode; applying differential voltage across opposing outer quadrants induces bending, while applying common voltage across all quadrants (relative to the inner electrode) induces axial extension/contraction
- Enables combined multi-axis motion (lateral bending in two axes plus axial extension) from a single monolithic element, valuable in applications requiring compact multi-degree-of-freedom fine positioning
- Widely used in scanning probe microscopy (atomic force microscopy, scanning tunneling microscopy) for precise XYZ sample or probe scanning at the nanometer scale

### Amplified (Flexure-Amplified) Actuators

**Key Points**

- Combine a piezoelectric stack actuator with an external mechanical lever or flexure amplification mechanism, trading a proportional reduction in force output and stiffness for a multiplied displacement output (amplification ratios commonly in the range of 3x to 20x, though this varies by specific mechanical design)
- The flexure mechanism itself introduces some compliance and potential resonance frequency reduction compared to a bare stack, since the added mechanical linkage reduces overall system stiffness
- Useful where a stack actuator's inherent displacement range is insufficient for the application but its high force/bandwidth characteristics relative to bender actuators are still desired

### Comparison Summary

| Actuator Type | Displacement | Force/Stiffness | Bandwidth | Typical Use |
| --- | --- | --- | --- | --- |
| Stack | Low (µm range) | Very High | Very High | Precision positioning, injection valves, active vibration control |
| Bender/Bimorph | High (mm range) | Low | Moderate | Speakers, buzzers, low-force positioning |
| Tube | Low–Moderate, multi-axis | Moderate | High | Scanning probe microscopy, nanopositioning |
| Amplified/Flexure | Moderate–High (amplified) | Reduced vs. bare stack | Reduced vs. bare stack | Extended-stroke precision stages |

### Driving Electronics

**Key Points**

- Piezoelectric actuators behave electrically as capacitive loads; driving them requires an amplifier capable of sourcing and sinking the reactive current demanded by the actuator's capacitance at the required voltage slew rate, particularly for high-bandwidth or high-frequency operation
- **Charge drive** (as opposed to conventional voltage drive) is sometimes used specifically to reduce the effect of hysteresis on the strain-versus-input relationship, since strain correlates more linearly with accumulated charge than with applied voltage in the presence of ferroelectric hysteresis, at the cost of more complex driving electronics [Inference: the degree of hysteresis linearization achieved by charge drive varies by material and specific driver implementation, so its benefit should be evaluated against the specific actuator and application's precision requirements.]
- Recovered/regenerative energy considerations: because piezoelectric actuators are largely reactive (capacitive) loads, energy delivered during the charging portion of a drive cycle can partially be recovered during discharge, a factor in amplifier design for energy-efficient high-frequency operation (e.g., ultrasonic transducer driving)

### System Architecture (Stack Actuator Example)

```mermaid
flowchart LR
    A[High-Voltage Amplifier] --> B[Piezo Stack Actuator]
    B --> C[Mechanical Preload Mechanism]
    B --> D[Output Displacement/Force]
    E[Strain Gauge / Capacitive Sensor] -.position feedback.-> A
    F[Thermal Sensor] -.thermal monitoring.-> A
    G[Hysteresis/Feedforward Compensation] -.command shaping.-> A
```

- **Position feedback**: high-precision applications commonly integrate a strain gauge bonded to the stack or an external capacitive/optical displacement sensor to close a position control loop, compensating for hysteresis, creep, and thermal drift that would otherwise limit open-loop accuracy
- **Creep**: piezoelectric actuators exhibit a slow, logarithmic-in-time displacement drift following a step voltage change (particularly pronounced in soft PZT formulations), relevant for applications requiring long-term position stability after a commanded move, and typically compensated via closed-loop feedback rather than open-loop timing compensation alone

### Applications

**Stack Actuators**

- Fuel injector actuation in automotive direct-injection systems, prized for extremely fast response time enabling precise injection timing
- Active vibration cancellation and isolation systems
- Nanopositioning stages for semiconductor lithography and metrology
- Adaptive optics deformable mirror actuation

**Bender/Bimorph Actuators**

- Piezoelectric buzzers and audio transducers
- Inkjet printer droplet ejection mechanisms
- Low-force micro-positioning and micro-pump diaphragm actuation
- Energy harvesting from ambient vibration (operating in reverse, direct-effect mode)

**Tube Actuators**

- Atomic force microscopy (AFM) and scanning tunneling microscopy (STM) scan stages
- Precision fiber-optic alignment systems

**Amplified/Flexure Actuators**

- Extended-stroke precision stages in optical alignment and semiconductor equipment
- Active damping systems requiring larger stroke than a bare stack can provide

### Design Considerations

- **Preload verification**: for stack actuators subject to dynamic loading (particularly high-acceleration or impact applications), preload must be sufficient to prevent the stack from entering tension at any point in the operating cycle, since tensile stress can rapidly damage or destroy piezoceramic stacks
- **Resonant frequency and bandwidth**: an actuator's usable bandwidth is fundamentally limited by its mechanical resonant frequency, which decreases with added mass (external load, amplification mechanisms) or reduced stiffness; applications requiring high-speed response should evaluate the actuator's loaded resonant frequency, not just its unloaded specification
- **Voltage supply requirements**: stack actuators for a given displacement generally require higher drive voltage than an equivalent-displacement bender actuator constructed from thinner layers, an important system-level power supply and safety consideration
- **Self-heating**: at high drive frequency, dielectric losses in the piezoceramic material generate internal heat; sustained high-frequency operation (e.g., ultrasonic applications) may require thermal management to avoid approaching the material's Curie temperature margin

**Next Steps**

- Hysteresis Compensation and Closed-Loop Piezo Control
- Ultrasonic Motors and Piezoelectric Transducers
- Nanopositioning Stage Design
- Piezoelectric Energy Harvesting (direct effect applications)
- Shape Memory Alloy Actuators
- Electrostrictive and Magnetostrictive Actuators
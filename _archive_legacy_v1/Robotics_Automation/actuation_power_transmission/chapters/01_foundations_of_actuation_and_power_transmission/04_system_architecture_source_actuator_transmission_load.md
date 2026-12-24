## System Architecture: Source, Actuator, Transmission, Load


### Overview

Every actuation and power transmission system can be decomposed into a canonical four-stage architecture: an **energy source**, an **actuator** (prime mover), a **transmission** stage, and a **load**. This framework provides a consistent way to analyze, design, and troubleshoot systems regardless of energy domain (electrical, hydraulic, pneumatic, or mechanical), since power flows sequentially through these stages, with each stage transforming the power's form or its speed/force characteristics.

```mermaid
flowchart LR
    S[Energy Source] --> A[Actuator / Prime Mover]
    A --> T[Transmission]
    T --> L[Load]
    L -.disturbance/reaction force.-> T
    subgraph Feedback Path
        Sensor[Sensor] 
    end
    L -.measured.-> Sensor
    Sensor -.signal.-> C[Controller]
    C -.command.-> A
```

### Stage 1: Energy Source

The energy source supplies the raw power that the actuator converts into mechanical output. Its characteristics (capacity, stability, response time) directly bound the performance of every downstream stage.

- **Electrical source**: battery, grid supply, generator, or power electronics (rectifiers, inverters) delivering voltage and current.
- **Hydraulic source**: pump (gear, vane, or piston type) driven by an electric motor or engine, drawing fluid from a reservoir and delivering it at regulated pressure and flow rate.
- **Pneumatic source**: compressor and receiver tank delivering compressed air at regulated pressure.
- **Mechanical source**: a rotating shaft, flywheel, or spring providing stored or continuously supplied mechanical energy directly.

Key source-level parameters include available power ($P = VI$ electrically, or $P = Q \times \Delta P$ for fluid systems where $Q$ is flow rate), source impedance/stiffness, and transient response (how quickly the source can respond to sudden demand changes).

### Stage 2: Actuator (Prime Mover)

The actuator is the energy-conversion device that transforms source energy into mechanical motion or force, as established under the formal definition of actuation systems (the device converting an input energy form into controlled mechanical motion or force). This stage is characterized by its native torque-speed or force-velocity curve, which describes the maximum output the actuator can sustain across its operating range.

- For electric motors, this is typically a linear torque-speed relationship bounded by stall torque (zero speed) and no-load speed (zero torque).
- For hydraulic/pneumatic cylinders, output force is nominally constant with velocity (set by pressure and area) until flow-rate limits are reached, at which point achievable velocity plateaus.

The actuator stage interfaces with the source via a **drive/control element** (motor driver, servo valve, proportional valve) that modulates power delivery according to a command signal, distinguishing open-loop actuation (no feedback verification) from closed-loop actuation (sensor-corrected).

### Stage 3: Transmission

The transmission stage adapts the actuator's native output characteristics to match what the load requires, as covered under the formal scope of power transmission (the mechanical chain that reconciles prime-mover torque-speed characteristics with load requirements). This stage may include gear trains, belts, chains, screws, or linkages, and is governed by the ideal power-conservation relation:

$$T_{in} \omega_{in} = T_{out} \omega_{out} \quad \text{(lossless case)}$$

with real transmissions incurring efficiency losses, $P_{out} = \eta \times P_{in}$, where $\eta < 1$.

The transmission stage is also where **mechanical impedance matching** occurs — selecting a reduction ratio such that the reflected inertia and torque requirements of the load are well-matched to the actuator's most efficient and controllable operating region.

### Stage 4: Load

The load is the mechanical element that ultimately absorbs the transmitted power, performing useful work (moving a mass, applying a clamping force, overcoming friction or gravity, etc.). Loads are typically characterized by:

- **Inertial loads**: requiring torque/force to accelerate mass or rotational inertia, $F = ma$ or $T = I\alpha$.
- **Gravitational loads**: requiring force/torque to counteract weight, constant regardless of velocity (e.g., lifting applications).
- **Frictional loads**: requiring force/torque proportional to a friction coefficient and normal force, often velocity-dependent (viscous friction) or constant (Coulomb friction).
- **Elastic/compliant loads**: requiring force/torque proportional to displacement, as in spring-loaded mechanisms.
- **Reactive/process loads**: loads whose resistance depends on an external process (e.g., cutting force in a machining operation, fluid resistance in a pump load).

The load's reflected inertia and torque, referred back through the transmission ratio to the actuator shaft, determine actual dynamic performance (acceleration capability, settling time) independent of the actuator's unloaded specifications.

### Feedback and Control Integration

Although sensing and control are formally distinct from the actuation hardware chain, closed-loop architectures overlay a feedback path across all four stages: a sensor measures load-side or actuator-side state (position, velocity, force, pressure), and a controller adjusts the command to the actuator's drive stage accordingly. This closes the loop between commanded and actual output, compensating for disturbances, friction, and modeling uncertainty that an open-loop source-actuator-transmission-load chain cannot self-correct.

### System-Level Framing

**Key Points**

- The source-actuator-transmission-load architecture applies uniformly across electrical, hydraulic, pneumatic, and mechanical energy domains, providing a domain-agnostic framework for system analysis.
- Power (not just force or speed alone) flows through the chain, and each stage can be analyzed via its own efficiency and dynamic response characteristics.
- The transmission stage's primary engineering role is impedance matching — reconciling the actuator's native operating point with the load's actual torque-speed or force-velocity requirements.
- Reflected load inertia and torque (referred through the transmission ratio) — not the load's raw values — determine the actuator's actual required capacity and achievable dynamic response.
- Feedback control is a layer overlaid on this architecture rather than a fifth physical stage, though it is essential for precision and disturbance rejection in most practical systems.

### Illustrative Example

A conveyor belt system: the **source** is a 3-phase electrical supply; the **actuator** is an AC induction motor with a native curve of 5 N·m stall torque at 1750 RPM; the **transmission** is a 20:1 worm gearbox (efficiency $\eta = 0.65$) driving a belt-pulley system; the **load** is the conveyor belt and transported material, requiring 60 N·m at 80 RPM to overcome friction and accelerate the belt.

Checking whether the transmission is adequate:

$$T_{out} = T_{in} \times N \times \eta = 5 \times 20 \times 0.65 = 65\ \text{Nm}$$

This exceeds the 60 N·m requirement, confirming the gearbox is adequately sized, with roughly 8% torque margin. [Inference] Whether this margin is sufficient in practice depends on additional factors not specified here, such as starting torque transients, expected load variability, and desired service life/safety factor conventions for the specific industry application.

**Related Topics**

- Torque-Speed Curves and Actuator Operating Points
- Reflected Inertia and Impedance Matching
- Open-Loop vs. Closed-Loop Control Architectures
- Load Classification (Inertial, Gravitational, Frictional, Elastic)
- Drive Electronics and Servo Valve Fundamentals
- Efficiency Chains and Cumulative Power Losses
- Sensor Feedback and Control Loop Integration
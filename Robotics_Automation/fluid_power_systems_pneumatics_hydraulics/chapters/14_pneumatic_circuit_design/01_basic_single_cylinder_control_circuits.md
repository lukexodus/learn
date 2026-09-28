## Basic Single Cylinder Control Circuits

### Overview

Basic single cylinder control circuits form the foundation of pneumatic system design, controlling the extension and retraction of a single-acting or double-acting pneumatic cylinder using directional control valves (DCVs). These circuits establish the fundamental building blocks — direct actuation, pilot actuation, and speed control — that scale up into more complex multi-actuator pneumatic systems.

### Single-Acting Cylinder Control

#### Operating Principle

A single-acting cylinder is extended by compressed air and returned by a spring (internal return spring) or external force (gravity, load). Control requires only a single air supply port, making the simplest possible DCV configuration a 3/2-way valve (3 ports, 2 positions).

**Key Points**

- 3/2-way valve: one port connects to the pressure supply, one to the cylinder, and one exhausts to atmosphere.
- Normally-closed (NC) configuration: in the de-energized/unactuated position, the cylinder port is connected to exhaust (cylinder retracted by spring); actuating the valve connects supply to the cylinder.
- Suitable for applications with limited stroke and light retraction force requirements, such as clamps, stampers, and simple push-type actuators.

#### Circuit Example: Manually Actuated Single-Acting Cylinder

**Example**

1. A 3/2-way, spring-return, push-button actuated valve sits between the compressed air supply and the cylinder.
2. Pressing the button shifts the valve, connecting supply air to the cylinder, causing it to extend.
3. Releasing the button allows the valve's internal spring to return it to the normal position, exhausting the cylinder and allowing its internal spring to retract the piston.

```mermaid
flowchart LR
    Supply[Compressed Air Supply] --> Valve[3/2-Way Valve - Push Button]
    Valve --> Cyl[Single-Acting Cylinder]
    Valve -.exhaust when unactuated.-> Atm[Atmosphere]
```

### Double-Acting Cylinder Control

#### Operating Principle

A double-acting cylinder is powered pneumatically in both directions (extend and retract), requiring a valve with two working ports in addition to supply and exhaust. The standard valve for this is a 5/2-way valve (5 ports, 2 positions) or, less commonly, a 4/2-way valve.

**Key Points**

- 5/2-way valve ports: one pressure supply (P), two working ports (A, B) to the cylinder's cap and rod sides, and two exhaust ports (one dedicated per working port, allowing independent flow control on each exhaust path).
- Provides positive, powered force in both extend and retract directions, unlike single-acting designs that rely on spring or gravity return.
- Standard choice for most industrial pneumatic cylinder applications due to full bidirectional control and force capability.

#### Circuit Example: Solenoid-Controlled Double-Acting Cylinder

**Example**

1. A 5/2-way, single-solenoid, spring-return valve connects supply air to one working port by default (spring-biased position), extending or retracting the cylinder to its normal state.
2. Energizing the solenoid shifts the valve, reversing the air paths: supply now feeds the opposite working port, reversing cylinder motion, while the previously pressurized side exhausts.
3. De-energizing the solenoid returns the valve to its spring-biased position via the internal return spring, reversing the cylinder motion again.

```mermaid
flowchart LR
    Supply[Compressed Air Supply] --> Valve[5/2-Way Valve - Single Solenoid]
    Valve -->|Port A| CylCap[Cylinder Cap Side]
    Valve -->|Port B| CylRod[Cylinder Rod Side]
    Valve -.exhaust A.-> Atm1[Atmosphere]
    Valve -.exhaust B.-> Atm2[Atmosphere]
```

### Double-Solenoid (Detented) Valve Control

#### Operating Principle

A double-solenoid 5/2-way valve has no spring return; instead, each solenoid, when momentarily energized, shifts the valve to its corresponding position and it remains there (mechanically detented) until the opposite solenoid is energized. This provides memory — the valve retains its last commanded state even if power is lost or the solenoid signal is only momentary.

**Key Points**

- Useful where maintaining cylinder position through a momentary signal loss or brief power interruption is required, since the valve does not default to a spring-biased position on power loss.
- Requires careful control logic (typically in a PLC) to ensure both solenoids are never energized simultaneously and that a defined valve state exists at system startup, since the valve's position is otherwise unknown after a power cycle if a physical reference/homing is not established.
- Commonly used in circuits where cylinder position must be actively maintained across intermittent control signals, such as sequenced multi-station automation.

### Pilot-Operated Valve Actuation

#### Operating Principle

For larger valves or where the main air supply and control signal circuits are kept separate (e.g., low-pressure electrical pilot signal controlling a higher-flow/pressure main air valve), a pilot-operated valve uses a small pilot air signal (from a smaller pilot valve, often solenoid-actuated) to shift the larger main valve's spool, which handles the full working flow to the cylinder.

**Key Points**

- Reduces the electrical/solenoid power needed to actuate large valves, since the solenoid only needs to shift a small pilot valve rather than overcome the spring and friction forces of a large main spool directly.
- Common in industrial applications with larger cylinder bore sizes requiring higher flow capacity valves.
- Requires a separate, filtered pilot air supply, which must be verified as always available for the main valve to shift reliably. [Inference] Loss of pilot air supply pressure while maintaining main supply pressure is a common but often overlooked failure mode in pilot-operated systems.

### Speed Control on Single Cylinder Circuits

#### Meter-Out Speed Control (Standard Practice for Pneumatics)

**Key Points**

- Meter-out (restricting exhaust flow from the cylinder) is the standard and strongly preferred method for pneumatic speed control, in contrast to hydraulic systems where meter-in is also common.
- Compressed air's compressibility makes meter-in control prone to erratic, jerky motion, since the cylinder can be pushed by expanding upstream air even when the metering valve restricts inlet flow; meter-out avoids this by controlling the cylinder's own stored energy release on the exhaust side.
- Implemented using flow control valves with an integral check valve (free flow in one direction, metered flow in the other), installed directly at each cylinder port so that flow is metered on exhaust regardless of direction of motion.

#### Circuit Example: Meter-Out Speed Control on Double-Acting Cylinder

**Example**

1. A flow control valve with integral check valve is installed at the cylinder's cap-side port, oriented to restrict flow exiting the cylinder (exhaust) while allowing free flow into the cylinder.
2. An identical flow control valve is installed at the rod-side port, similarly oriented for exhaust metering.
3. Regardless of extend or retract direction, the exhausting side is always metered, providing smooth, controlled speed in both directions.

```mermaid
flowchart LR
    Valve[5/2-Way Valve] -->|Port A| FCV1[Flow Control Valve - Meter Exhaust]
    FCV1 --> CylCap[Cylinder Cap Side]
    Valve -->|Port B| FCV2[Flow Control Valve - Meter Exhaust]
    FCV2 --> CylRod[Cylinder Rod Side]
```

### Cushioning and End-of-Stroke Considerations

**Key Points**

- Cylinders without internal cushions can experience significant impact forces at the end of stroke, especially at higher speeds; internally cushioned cylinders use a tapered plunger to progressively restrict exhaust flow near stroke end, decelerating the piston.
- Meter-out flow control settings directly affect impact severity: excessively high speed settings combined with no internal cushioning risk premature cylinder or mounting hardware wear.
- Adjustable cushioning (needle-adjustable cushion screws) is a common feature on industrial cylinders, allowing fine-tuning of end-of-stroke deceleration independent of the main speed control setting.

### Common Design Pitfalls

**Key Points**

- Using meter-in flow control on pneumatic cylinders is a frequent design error carried over from hydraulic circuit habits; it produces unstable, jerky motion due to air compressibility and should be avoided in standard practice.
- Omitting a lockout/exhaust circuit for maintenance safety leaves stored energy in the cylinder or supply lines, creating a hazard during service — a manually operated shutoff/exhaust valve should be included per applicable lockout-tagout practices.
- Double-solenoid valve circuits without defined startup logic can result in unpredictable cylinder position on initial power-up, since the valve retains whatever state it was last in, which may not match the assumed "home" position in the control program.
- Undersized supply tubing or fittings restrict flow and reduce achievable cylinder speed independent of flow control valve settings, a common oversight when troubleshooting slow cylinder response.

### Conclusion

Basic single cylinder control circuits establish the foundational logic of pneumatic actuation: valve type selection (3/2 for single-acting, 5/2 for double-acting) matched to cylinder type, appropriate use of single- or double-solenoid actuation based on position-retention needs, and meter-out speed control as the standard practice for smooth, stable motion given air's compressibility. These principles extend directly into multi-cylinder sequencing and more complex pneumatic automation.

**Related Topics**

- Multi-cylinder sequencing circuits in pneumatic systems
- Pneumatic logic control (AND/OR functions using valves)
- Air preparation: filters, regulators, and lubricators (FRL units)
- PLC-based pneumatic control and sensor feedback integration
- Quick-exhaust valves for increased cylinder speed
- Cylinder cushioning design and end-of-stroke impact mitigation
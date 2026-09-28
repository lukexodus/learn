## Sequencing Circuits

### Overview

Sequencing circuits are hydraulic control schemes that force actuators to move in a predetermined order, ensuring one motion completes (or reaches a defined point) before the next begins. This is essential in applications like clamp-then-drill machining fixtures, multi-stage presses, and tailgate/dump mechanisms where out-of-order actuation could cause equipment damage, part misalignment, or safety hazards.

Sequencing can be achieved through several methods: pressure-based sequence valves, mechanically actuated valves (limit switches or trip valves), and electronic/PLC-based control using position sensors. Each approach has distinct reliability, cost, and precision trade-offs.

### Pressure Sequence Valves

#### Operating Principle

A sequence valve is a normally-closed, pressure-actuated two-way valve. It remains closed until pilot pressure (usually sensed at its inlet) exceeds a preset spring setting, at which point it opens and allows flow to the next circuit branch.

The core logic: the first actuator moves under system pressure until it reaches the end of its stroke (or meets a mechanical stop/load). Once motion stops, pressure at that branch rises because the pump continues delivering flow with nowhere to go. This pressure rise trips the sequence valve, diverting flow to the second actuator.

$$P_{trip} > P_{setting}$$

Where $P_{trip}$ is the pressure required to unseat the sequence valve's poppet against its spring force.

#### Circuit Example: Clamp-Then-Drill Fixture

**Example**

1. Directional control valve (DCV) shifts, sending flow to Cylinder A (clamp cylinder) and, in parallel, to a sequence valve blocking flow to Cylinder B (drill feed cylinder).
2. Cylinder A extends and clamps the workpiece. Once fully extended, it stalls against the part — flow has nowhere to go, so line pressure rises.
3. Pressure rise exceeds the sequence valve's cracking pressure (typically set 150-300 psi above the clamping pressure requirement), the valve opens, and flow now diverts to Cylinder B.
4. Cylinder B extends to perform the drilling feed stroke.

```mermaid
flowchart LR
    P[Pump] --> DCV[Directional Control Valve]
    DCV --> CylA[Cylinder A - Clamp]
    DCV --> SV[Sequence Valve]
    SV -->|Opens at set pressure| CylB[Cylinder B - Drill Feed]
    CylA -.stall pressure rise.-> SV
```

#### Sizing and Setting Sequence Valves

The sequence valve's cracking pressure must be set comfortably above the maximum working pressure required to complete the first operation, with margin to avoid nuisance tripping from pressure spikes or friction variation.

**Key Points**

- Typical margin: 100-300 psi (7-20 bar) above the first actuator's required working pressure.
- Sequence valve must be rated for full system flow to avoid excessive pressure drop once open.
- A check valve is often integrated in reverse-flow paths (or added externally) to allow free return flow when the circuit reverses, bypassing the sequence valve's pressure logic on retraction.
- Sequence valves are remote-pilot capable in some designs, sensing pressure from a location other than their own inlet — useful when the actuator generating the trip signal is physically distant from the valve.

[Inference] In circuits with highly variable friction or load (e.g., a clamp on parts with inconsistent surface finish), pressure-based sequencing can be unreliable because the trip pressure may be reached prematurely or not at all; mechanical or electronic sequencing is often preferred in these cases.

### Mechanically Actuated Sequencing (Trip/Limit Valves)

#### Operating Principle

Rather than relying on pressure buildup, a trip valve (cam-operated or roller-lever directional valve) is physically actuated when the first cylinder's piston rod or an attached dog/cam reaches a specific position. The trip valve then opens a pilot line or main flow path to the second actuator.

**Key Points**

- More positionally reliable than pressure sequencing since it is triggered by actual mechanical position, not inferred from pressure rise.
- Requires physical mounting of the trip mechanism along the actuator's travel path, adding mechanical complexity.
- Common in older or purely hydraulic-mechanical machines without electronic controls.

### Electronic Sequencing (Sensor/PLC-Based)

#### Operating Principle

Position sensors (limit switches, proximity sensors, or linear transducers) on each cylinder feed signals to a PLC or relay logic system, which then energizes solenoid-operated directional control valves in the required sequence.

#### Circuit Example: Two-Cylinder Sequence with Solenoid DCVs

**Example**

1. PLC energizes solenoid A1, extending Cylinder A.
2. A limit switch at Cylinder A's extended position sends a signal to the PLC.
3. PLC energizes solenoid B1, extending Cylinder B.
4. Process repeats in reverse order (or a defined retract sequence) for the return stroke.

```mermaid
flowchart TD
    PLC[PLC Controller] -->|Energize A1| DCVA[DCV A - Solenoid]
    DCVA --> CylA[Cylinder A]
    CylA -->|Limit Switch LS1| PLC
    PLC -->|Energize B1| DCVB[DCV B - Solenoid]
    DCVB --> CylB[Cylinder B]
    CylB -->|Limit Switch LS2| PLC
```

**Key Points**

- Highly flexible: sequence logic can be changed in software without re-plumbing.
- Enables additional interlocks, timers, and fault detection (e.g., timeout if a limit switch is not reached within an expected time).
- Requires electrical infrastructure (sensors, wiring, controller) not present in purely hydraulic circuits.
- Standard approach in modern industrial machinery and injection molding equipment.

### Comparison of Sequencing Methods

| Method | Reliability | Cost | Flexibility | Typical Use |
| --- | --- | --- | --- | --- |
| Pressure sequence valve | Moderate (load-dependent) | Low | Low (fixed by valve setting) | Simple clamp/press circuits |
| Mechanical trip valve | High (position-based) | Moderate | Low (requires re-mounting to change) | Legacy machinery |
| Electronic/PLC | High | Higher (sensors + controls) | High (software-configurable) | Modern automated systems |

### Diagram: Pressure Sequence Valve Symbol (svg_diagram)

<ns0:svg xmlns:ns0="[http://www.w3.org/2000/svg" viewBox="0 0 300 180">](http://www.w3.org/2000/svg%22%3E)

<ns0:rect x="10" y="10" width="280" height="160" fill="none" stroke="black" stroke-width="1" />

<ns0:text x="150" y="25" font-size="12" text-anchor="middle" font-weight="bold">Sequence Valve Symbol (svg_diagram)</ns0:text>

<ns0:rect x="100" y="60" width="60" height="40" fill="none" stroke="black" stroke-width="2" />

<ns0:line x1="100" y1="60" x2="160" y2="100" stroke="black" stroke-width="1.5" />

<ns0:line x1="70" y1="80" x2="100" y2="80" stroke="black" stroke-width="2" />

<ns0:line x1="160" y1="80" x2="190" y2="80" stroke="black" stroke-width="2" />

<ns0:line x1="130" y1="60" x2="130" y2="40" stroke="black" stroke-width="1" stroke-dasharray="3,2" />

<ns0:line x1="130" y1="40" x2="130" y2="60" stroke="black" stroke-width="1" />

<ns0:path d="M 122 45 L 138 45 L 130 30 Z" fill="black" />

<ns0:line x1="130" y1="100" x2="130" y2="115" stroke="black" stroke-width="1.5" />

<ns0:polygon points="120,115 140,115 130,130" fill="none" stroke="black" stroke-width="1.5" />

<ns0:line x1="130" y1="130" x2="130" y2="140" stroke="black" stroke-width="1.5" />

<ns0:text x="150" y="135" font-size="10">Spring bias (adjustable)</ns0:text>

<ns0:text x="60" y="75" font-size="10">Inlet</ns0:text>

<ns0:text x="195" y="75" font-size="10">Outlet</ns0:text>

<ns0:text x="100" y="30" font-size="10">Pilot sense</ns0:text>

</ns0:svg>

### Common Design Pitfalls

**Key Points**

- Undersized sequence valve flow rating causes excessive pressure drop and heat generation once the valve opens.
- Pressure spikes from other circuit elements (e.g., cylinder deceleration) can cause premature or erratic tripping of pressure sequence valves.
- Relying purely on pressure sequencing when loads vary significantly between cycles introduces sequencing unreliability; a position-based method should be used instead.
- Reverse flow through a sequence valve must be provided for (via integral check valve) or the circuit will not retract properly.

### Conclusion

Sequencing circuits enforce ordered actuator motion critical to safe and functional multi-step hydraulic operations. Pressure sequence valves offer a simple, low-cost solution suitable for consistent, predictable loads, while mechanical trip valves and electronic PLC-based sequencing provide higher positional reliability and flexibility, respectively, at increased complexity or cost. Selection depends on load consistency, required precision, and whether the system already incorporates electronic controls.

**Related Topics**

- Pressure reducing valves and their role in multi-pressure-zone circuits
- Counterbalance valves for controlling overrunning loads
- Meter-in vs. meter-out flow control in cylinder speed regulation
- PLC ladder logic fundamentals for hydraulic automation
- Regenerative circuits for rapid cylinder advance
- Interlock circuits and safety-rated hydraulic control (Category 3/4 per ISO 13849)
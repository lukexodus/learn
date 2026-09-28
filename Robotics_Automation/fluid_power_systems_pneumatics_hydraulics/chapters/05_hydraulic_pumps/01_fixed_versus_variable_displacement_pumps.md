## Fixed Versus Variable Displacement Pumps

### Overview

Hydraulic pumps convert mechanical input (typically from an electric motor or engine) into hydraulic energy by displacing fluid, and every positive-displacement pump falls into one of two fundamental categories: fixed displacement, which outputs a constant fluid volume per revolution regardless of operating conditions, or variable displacement, which allows the output volume per revolution to be adjusted, either manually or through automatic control, while the pump is running. This distinction is one of the most consequential design decisions in hydraulic system architecture, directly affecting energy efficiency, control complexity, cost, and achievable performance.

### Fixed Displacement Pumps

#### Operating Principle

A fixed displacement pump has an internal geometry — gear mesh, vane ring, or piston stroke — that is mechanically constant. For a given pump, the volume of fluid displaced per shaft revolution is fixed by design and cannot be altered during operation. Flow output is therefore directly proportional to shaft speed:

$$Q = D \times N \times \eta_v$$

Where $Q$ is flow rate, $D$ is the fixed displacement per revolution, $N$ is shaft speed, and $\eta_v$ is volumetric efficiency.

#### Common Fixed Displacement Pump Types

- **External gear pumps**: Two meshing gears create expanding and contracting volumes between gear teeth and the housing; simple, low-cost, robust, but generally lower efficiency and higher noise than piston designs.
- **Vane pumps**: Spring- or pressure-loaded vanes sliding in a rotor track against a cam ring create displacement chambers; moderate efficiency, quieter than gear pumps.
- **Fixed (gerotor/internal gear) pumps**: An internal gear rotor set creates displacement chambers; common in lower-pressure or lubrication-oriented applications.
- **Fixed displacement piston pumps**: Axial or radial piston designs with a fixed stroke length; used where higher pressure capability and efficiency are needed but variable flow is not required.

#### Flow Control with Fixed Displacement Pumps

Since a fixed displacement pump cannot change its own output, matching flow to varying actuator demand requires external methods:

- **Relief valve with bypass**: Excess flow beyond actuator demand is diverted back to tank through a relief or bypass valve, at the cost of wasted energy (the pump continues generating full flow at system pressure, with the surplus dumped as heat).
- **Flow control valves (meter-in/meter-out)**: Throttle flow to the actuator, again diverting excess flow to tank, with similar inherent energy loss.
- **Variable speed drive (VSD) on the prime mover**: Rather than varying pump displacement, the electric motor driving the pump is speed-controlled, directly varying flow output ($Q \propto N$) without wasting excess flow — an increasingly common efficiency strategy for fixed displacement pumps in industrial applications.

**Key Points**

- A fixed displacement pump always produces the same flow per revolution at a given speed; any flow mismatch to actual demand must be managed externally (bypass, throttling, or motor speed control).
- Bypass and throttling methods both waste energy as heat, since the pump continues doing full work on fluid that is not used productively.
- Pairing a fixed displacement pump with a variable speed drive is a common modern strategy to gain flow-matching efficiency without the mechanical complexity of a variable displacement pump.

### Variable Displacement Pumps

#### Operating Principle

A variable displacement pump has an internal mechanism that allows the effective displacement per revolution to be changed while the pump is running, altering output flow independently of shaft speed. This is most commonly achieved in piston pump designs:

- **Axial piston, swashplate design**: Pistons reciprocate in a rotating cylinder block against an angled swashplate; changing the swashplate angle changes piston stroke length and therefore displacement per revolution. A swashplate angle of zero produces zero flow even while the pump continues rotating.
- **Axial piston, bent-axis design**: The cylinder block is angled relative to the drive shaft; varying this angle varies displacement, similarly to the swashplate design.
- **Radial piston, variable eccentricity design**: Pistons arranged radially around a rotor stroke against an eccentric ring; shifting the eccentricity relative to the rotor center changes stroke length and displacement.
- **Vane pumps, variable displacement**: The cam ring position relative to the rotor is adjustable, changing the eccentricity and therefore vane stroke and displacement, in a manner conceptually similar to varying piston stroke.

```mermaid
flowchart TD
    A[Variable Displacement Pump] --> B{Control Mechanism}
    B --> C[Manual Control: Fixed Operator-Set Displacement]
    B --> D[Pressure-Compensated Control]
    B --> E[Load-Sensing Control]
    B --> F[Electrohydraulic Proportional Control]
    D --> G[Maintains Constant Output Pressure by Adjusting Displacement]
    E --> H[Matches Flow to Actual Actuator Demand via Load Feedback Signal]
    F --> I[Electronic Command Sets Displacement per External Control Signal]
```

#### Control Strategies

- **Pressure compensation**: A control mechanism automatically reduces pump displacement as system pressure approaches a preset maximum, effectively limiting flow to just what is needed to maintain the compensator setpoint, and reducing displacement toward zero once actuators stop moving (at "standby" or "deadhead" pressure) — significantly reducing wasted energy compared to a fixed displacement pump with relief-valve bypass.
- **Load sensing (LS)**: An additional control signal, sensing actual downstream load pressure, adjusts pump displacement to supply only the flow and pressure margin actually required by the active actuator, further improving efficiency in multi-actuator circuits with varying simultaneous demand.
- **Electrohydraulic proportional control**: An electronic controller commands displacement directly via a proportional solenoid or torque motor acting on the swashplate/stroke mechanism, allowing integration with digital control systems and more sophisticated, programmable control strategies (including power limiting, remote setpoint adjustment, and closed-loop feedback control).
- **Manual/mechanical control**: A hand wheel or lever mechanically sets and locks a fixed displacement position, used where dynamic adjustment during operation is not required but occasional manual flow adjustment is useful.

**Key Points**

- Variable displacement pumps can adjust flow output independently of shaft speed, allowing the pump to supply only the flow actually demanded by the circuit at any moment.
- Pressure compensation and load sensing are the most common automatic control strategies, both aimed at minimizing wasted hydraulic energy compared to fixed displacement designs.
- Electrohydraulic control enables integration with programmable logic controllers and more advanced closed-loop system behavior.

### Comparative Analysis

| Characteristic | Fixed Displacement | Variable Displacement |
| --- | --- | --- |
| Flow output | Constant per revolution; varies only with speed | Adjustable during operation, independent of speed |
| Typical cost | Lower initial cost | Higher initial cost (more complex mechanism) |
| Energy efficiency (variable demand) | Lower — excess flow bypassed/throttled and wasted as heat | Higher — displacement matched to actual demand |
| Mechanical complexity | Lower — fewer moving control components | Higher — requires stroke/angle control mechanism |
| Typical applications | Simple single-actuator circuits, constant-demand systems, cost-sensitive applications | Multi-actuator circuits, variable-demand systems, mobile equipment, energy-sensitive industrial systems |
| Common pump types | Gear, vane (fixed), fixed piston | Axial piston (swashplate/bent-axis), variable vane, radial piston |
| Response to standby (no actuator movement) | Continues full flow output (bypassed at relief valve) unless paired with VSD or unloading valve | Automatically strokes toward zero displacement, minimal standby power draw |

**Example**

A mobile excavator uses multiple simultaneous hydraulic functions (boom, arm, bucket, swing) with continuously varying demand as the operator works. A variable displacement, load-sensing piston pump adjusts its output in real time to match the combined instantaneous demand of whichever functions are active, avoiding the substantial energy waste that a fixed displacement pump sized for worst-case simultaneous demand would incur during the much more common partial-demand operating conditions. By contrast, a simple hydraulic press performing a single repetitive clamp-and-release cycle at constant flow may be adequately and more economically served by a fixed displacement gear pump, since the flow demand does not vary enough during normal operation to justify the added cost and complexity of variable displacement control.

### Standby Power and Energy Efficiency Implications

```mermaid
flowchart LR
    A[Fixed Displacement Pump: Actuators Idle] --> B[Pump Continues Full Flow Output]
    B --> C[Excess Flow Diverted via Relief Valve]
    C --> D[Energy Wasted as Heat]
    E[Variable Displacement Pump: Actuators Idle] --> F[Pressure Compensator Strokes Pump Toward Zero Displacement]
    F --> G[Minimal Flow, Minimal Wasted Energy]
```

This standby behavior difference is one of the most significant practical distinctions between the two pump types in systems with substantial idle or partial-demand time: a fixed displacement pump without a variable speed drive or unloading circuit continues consuming near-full input power even when no useful work is being done, while a pressure-compensated variable displacement pump naturally reduces its power draw to near-idle levels under the same condition.

**Key Points**

- The efficiency advantage of variable displacement pumps is most pronounced in systems with significant idle time or highly variable multi-actuator demand; the advantage is smaller in simple, constant-demand single-actuator applications.
- Fixed displacement pumps can approach similar efficiency benefits when paired with a variable speed drive, though this shifts the flow-matching mechanism from the pump itself to the electric motor control.
- System designers weigh the higher capital and maintenance cost of variable displacement pumps against the energy savings and control flexibility gained, with the decision typically favoring variable displacement in higher-duty-cycle, variable-demand industrial and mobile applications.

### Related Topics

- Pressure-compensated and load-sensing pump control theory
- Axial piston pump construction: swashplate vs. bent-axis design
- Pump efficiency: volumetric, mechanical, and overall efficiency calculations
- Variable speed drive (VSD) integration with fixed displacement pumps
- Hydraulic circuit design: open-center vs. closed-center systems
- Pump noise, cavitation, and inlet condition requirements
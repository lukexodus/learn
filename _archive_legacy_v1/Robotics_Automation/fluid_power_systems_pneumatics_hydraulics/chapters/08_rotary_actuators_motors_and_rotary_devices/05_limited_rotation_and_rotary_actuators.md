## Limited Rotation and Rotary Actuators


### Overview

Limited rotation (rotary) actuators produce oscillating angular motion over a fixed range, typically less than 360°, rather than continuous rotation like a motor. They convert linear fluid pressure into torque output across a defined arc — commonly 90°, 180°, or up to about 270–360° in specialized designs — making them suited to applications like valve actuation, indexing, clamping, and positioning where full continuous rotation is unnecessary and a compact, direct-mounted solution is preferred over a motor-plus-mechanism approach.

**Key Points**

- Limited rotation actuators are distinct from full rotary motors: they do not rotate indefinitely, and their internal construction is optimized for torque output over a specific angular range rather than continuous shaft speed.
- Available in both hydraulic and pneumatic versions, with pneumatic types dominating valve automation and pneumatic indexing applications, and hydraulic types used where higher torque density is required.
- Common terminology includes "rotary actuator," "quarter-turn actuator" (90° types, especially common for valve operation), and "rack-and-pinion actuator."

---

### Vane-Type Rotary Actuators

#### Construction

A vane-type rotary actuator uses one or more vanes fixed to a central output shaft, rotating within a chambered housing. Pressurized fluid enters one side of a vane chamber, pushing the vane (and attached shaft) through its angular travel until it reaches a mechanical stop or the opposite port is pressurized for return travel.

**Single-vane vs. double-vane:**

- **Single-vane**: One vane provides up to approximately 280–300° of rotation (limited by the need for inlet/outlet porting and a mechanical stop), producing a given torque for a given pressure and vane area.
- **Double-vane**: Two vanes mounted 180° apart on the shaft share the pressure load, roughly doubling torque output for the same housing size and pressure but reducing maximum rotation to approximately 90–100°, since each vane's chamber occupies proportionally more of the housing's angular space.

**Key Points**

- Provides a direct, compact rotary output without requiring conversion linkage (e.g., no rack-and-pinion or scotch yoke mechanism), reducing moving parts.
- Torque output is generally not perfectly constant across the full rotation angle in some designs, depending on chamber geometry, though many modern designs achieve nominally constant torque through the stroke.
- Sealing between the vane tip and housing bore, and between the vane sides and housing walls, is critical; wear or damage at these seal points causes internal leakage and reduced holding torque, similar in principle to slippage in continuous vane motors.
- Common applications: valve operation (butterfly and ball valves), damper control, and other applications requiring moderate torque over a defined arc, often under 180°.

```mermaid
flowchart LR
    subgraph Vane Rotary Actuator Housing
    Vane[Vane Fixed to Output Shaft] --- Chamber[Chambered Housing]
    end
    PortA[Pressure Port A] --> Vane
    PortB[Pressure Port B - Return] --> Vane
    Shaft[Output Shaft] --- Vane
```

---

### Rack-and-Pinion Rotary Actuators

#### Construction

A rack-and-pinion actuator uses one or two linear pistons, each with an integral gear rack machined into (or attached to) the piston rod. The rack teeth mesh with a pinion gear mounted on the output shaft. As the piston(s) move linearly under fluid pressure, the rack drives the pinion to rotate, converting linear piston motion into rotary shaft motion.

**Configurations:**

- **Single rack**: One piston/rack drives the pinion; simpler but produces asymmetric loading on the pinion and shaft bearings.
- **Dual rack (opposed pistons)**: Two pistons on opposite sides of the pinion move in opposing directions simultaneously, both engaging the pinion; this balances radial (side) loading on the shaft bearings and can increase torque output for a given housing size, since both piston forces contribute to pinion torque.

**Key Points**

- Very widely used in industrial valve automation (quarter-turn ball and butterfly valves) due to robust construction, high torque capability, and design maturity.
- Torque output can be tailored across the rotation angle by using a non-circular pinion or variable rack tooth geometry, allowing torque output to be shaped to match a specific valve's torque requirement curve (e.g., higher torque at the start and end of a butterfly valve's travel, where seating friction is highest).
- Generally more tolerant of side loading and provides more consistent torque across the full rotation angle than single-vane designs, particularly in dual-rack configurations.
- Available in a wide range of sizes from small (hand-tool-sized valve actuators) to very large (pipeline and power plant valve actuators).
- Typically available in double-acting (pressure drives both directions) and spring-return (pressure drives one direction, spring drives the fail-safe return) configurations, the latter important for safety-critical valve applications requiring a defined fail position.

```mermaid
flowchart LR
    P1[Piston 1 with Rack] --> Pinion[Pinion Gear on Output Shaft]
    P2[Piston 2 with Rack - Opposed] --> Pinion
    Pinion --> Shaft[Rotary Output Shaft]
    Shaft --> Valve[Connected Valve or Load]
```

---

### Scotch Yoke Rotary Actuators

#### Construction

A scotch yoke actuator converts linear piston motion to rotary motion using a slotted yoke mechanism: a pin fixed to the piston rod engages a slot in a yoke connected to the output shaft. As the piston travels linearly, the pin slides within the yoke slot, converting linear force into rotary torque about the shaft.

**Key Points**

- Produces a distinctive **non-linear torque output curve**: torque is typically highest at the beginning and end of the stroke (near 0° and 90°) and lowest at mid-travel (near 45°), because the mechanical advantage of the pin-and-slot geometry varies through the stroke.
- This torque curve is often well-matched to quarter-turn valve applications, where breakaway torque (highest at the very start of valve movement, when the seat is still engaged) and end-of-travel seating torque are typically the highest demands, while mid-travel torque requirements are lower.
- Compact axial length compared to some rack-and-pinion designs for equivalent torque, since the mechanism does not require a full linear rack length matching a large gear diameter.
- Common in heavy-duty valve automation, particularly large ball and plug valves in oil, gas, and pipeline applications, where the torque profile advantage is most valued.

```mermaid
flowchart LR
    Piston[Linear Piston with Pin] --> Slot[Yoke Slot Engagement]
    Slot --> Yoke[Yoke Connected to Output Shaft]
    Yoke --> Shaft[Rotary Output Shaft]
```

---

### Comparative Summary

| Type | Max Rotation | Torque Curve | Typical Application |
| --- | --- | --- | --- |
| Single-vane | Up to ~280–300° | Nominally constant (design-dependent) | Dampers, moderate-torque valves |
| Double-vane | ~90–100° | Nominally constant (design-dependent), higher torque than single-vane | Compact high-torque valve actuation |
| Rack-and-pinion | Typically 90–180°, extendable | Consistent, tailorable via gearing | General valve automation, wide size range |
| Scotch yoke | Typically 90° | Higher at start/end, lower at mid-travel | Heavy-duty valves, pipeline applications |

---

### Fail-Safe and Spring-Return Considerations

**Key Points**

- **Double-acting** actuators require pressure to drive rotation in both directions and hold a fixed position only as long as pressure is maintained (or trapped via valving); loss of supply pressure can leave the actuator in an uncontrolled or last-held position depending on circuit design.
- **Spring-return** actuators use fluid pressure to drive rotation against a spring in one direction, and spring force alone to return the actuator to a defined fail-safe position upon loss of supply pressure — critical for safety valve applications (e.g., emergency shutdown valves) requiring a guaranteed fail-open or fail-closed position.
- Spring-return designs produce less torque in the spring-driven direction than the pressure-driven direction (since the spring must overcome both the load and its own preload characteristics), an important sizing consideration.

---

### Selection Considerations

**Key Points**

- Valve automation applications with high breakaway/seating torque demands and lower mid-travel torque needs often favor scotch yoke actuators for the natural torque curve match.
- Applications requiring consistent, predictable torque across the full rotation angle, or requiring rotation beyond 180°, often favor rack-and-pinion designs.
- Compact space envelopes with moderate torque requirements and rotation under 180° may favor vane-type actuators for their simplicity and direct output.
- Safety-critical isolation valve applications typically require spring-return configurations to guarantee a fail-safe position on loss of air/hydraulic supply or electrical signal (via a de-energized solenoid valve).
- Required rotation angle, torque profile matching the connected valve or mechanism, and fail-safe requirements should be evaluated together rather than independently, since the optimal actuator type depends on the interaction of all three factors.

---

**Related Topics**

- Quarter-turn valve types (ball, butterfly, plug) and their torque requirements
- Spring-return actuator sizing and spring preload calculations
- Solenoid valve fail-safe configurations for emergency shutdown systems
- Pneumatic and hydraulic actuator positioners and limit switch integration
- Actuator sizing standards and valve torque curve matching
- Double-acting vs. single-acting circuit design for rotary actuators
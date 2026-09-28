## End-of-arm tooling and grippers


### Overview

End-of-arm tooling (EOAT), also called an end effector, is the device attached to a robot's wrist flange that physically interacts with the workpiece. EOAT design directly determines what a robotic work cell can grasp, how reliably it can do so, and at what cycle time—making it frequently the most application-specific and highest-risk component of a robotic system, since a general-purpose robot arm can serve many tasks but the gripper is typically purpose-built.

### Gripper Categories

| Category | Actuation Principle | Typical Payload Range | Common Applications |
| --- | --- | --- | --- |
| Mechanical/parallel gripper | Pneumatic or servo-driven jaws | Light to heavy | General part handling, machine tending |
| Vacuum gripper | Negative pressure via venturi or vacuum pump | Light to medium | Flat/non-porous parts (sheet metal, cardboard, glass) |
| Magnetic gripper | Electromagnet or permanent magnet with pneumatic release | Medium to heavy | Ferrous metal sheets, stamped parts |
| Needle gripper | Fine needles pierce soft material | Light | Textiles, foam, composites |
| Bernoulli/non-contact gripper | Airflow creates lift without contact | Light | Delicate or contamination-sensitive surfaces (wafers, food) |
| Soft/compliant gripper | Elastomeric or pneumatically inflated fingers | Light | Irregular, fragile, or variable-geometry parts (produce, packaging) |
| Adhesive gripper | Gecko-inspired or tacky surface | Very light | Textiles, thin films |

### Mechanical Grippers

**Key Points**

- Parallel (two-jaw) grippers are the most common industrial gripper type, moving two opposing jaws symmetrically toward or away from a centerline.
- [Confirmed] Pneumatic grippers are actuated by compressed air acting on a piston, providing fast open/close cycles and simple binary (open/closed) control, but generally lack fine force or position feedback unless equipped with additional sensors.
- Servo-electric grippers use a motor (often with integrated encoder) to drive the jaws, enabling programmable grip force, position, and speed, along with feedback for part-presence verification and part-width sensing.

#### Jaw Configuration Types



```
Two-jaw parallel:      [<--  -->]     (jaws move symmetrically inward/outward)
Two-jaw angular:        <  >          (jaws pivot about a hinge point)
Three-jaw centric:    concentric      (self-centers cylindrical parts)
```

**Example**

A three-jaw centric gripper is commonly used in CNC machine tending because it self-centers a cylindrical workpiece (e.g., a turned shaft) regardless of minor diameter variation, ensuring consistent part presentation to the machine spindle without requiring a separate centering fixture.

#### Gripper Force Calculation

For a parallel gripper holding a part vertically via friction, the required gripping force must overcome the part's weight with an appropriate safety factor accounting for acceleration:

$$F_{grip} \geq \frac{m \cdot (g + a) \cdot S_f}{\mu \cdot n}$$

Where $m$ is part mass, $g$ is gravitational acceleration, $a$ is the maximum robot acceleration the part experiences, $S_f$ is a safety factor (commonly 2-4 for industrial applications), $\mu$ is the coefficient of friction between jaw and part surface, and $n$ is the number of contact points/fingers.

[Inference] The safety factor $S_f$ is typically selected based on the criticality of a dropped part (cost, safety risk, cycle disruption) and the confidence in the friction coefficient estimate, since $\mu$ can vary significantly with surface contamination, wear, or material variation—actual factory-floor practice often uses higher factors for parts with expensive downstream consequences if dropped.

### Vacuum Grippers

**Key Points**

- Vacuum is generated either by a venturi ejector (compressed air passed through a nozzle to create suction via the Venturi effect) or by an electric vacuum pump.
- [Confirmed] Multiple suction cups are often arranged in an array to distribute holding force across a large or flexible part (e.g., a sheet metal panel), preventing localized deformation or drop due to a single cup losing seal.
- Suction cup material (silicone, nitrile, urethane) is selected based on part surface texture, temperature, and chemical compatibility (e.g., oil-resistant nitrile for machined metal parts).

#### Vacuum Lift Force Calculation

$$F_{lift} = \Delta P \cdot A \cdot n_{cups}$$

Where $\Delta P$ is the pressure differential (vacuum level) generated, $A$ is the effective area of a single suction cup, and $n_{cups}$ is the number of active cups. As with mechanical grippers, a safety factor is applied to account for acceleration loads and potential partial seal loss.

**Example**

A cardboard case-handling application might use a bank of eight suction cups distributed across the top surface of the case; if the case has surface irregularities (tape, printing, dents), individual cup check valves allow cups without full seal to isolate without collapsing vacuum pressure to the remaining cups—[Unverified] the exact number of cups and layout required depends on case weight, surface condition, and cycle acceleration, and is typically validated through application testing rather than calculation alone.

### Tool Changers (Quick-Disconnect Couplings)

- A tool changer consists of a robot-side "master" plate and a tool-side "tool" plate that mate and lock (typically via a pneumatically or manually actuated locking mechanism), allowing a single robot to switch between multiple EOATs during a program.
- [Confirmed] Tool changers commonly route pneumatic lines, electrical signals/power, and sometimes fieldbus communication (e.g., an IO-Link or Ethernet pass-through) through the coupling, so the swapped tool has full functionality immediately after connection.

#### Tool Change Sequence

```mermaid
sequenceDiagram
    participant Rob as Robot Controller
    participant TC as Tool Changer
    participant Stand as Tool Stand
    Rob->>Stand: Move to tool stand position
    Rob->>TC: Command unlock (release current tool)
    TC-->>Rob: Unlock confirmed
    Rob->>Stand: Place current tool in stand
    Rob->>Stand: Move to next tool position
    Rob->>TC: Engage new tool plate
    Rob->>TC: Command lock
    TC-->>Rob: Lock confirmed (sensor feedback)
    Rob->>Rob: Verify tool ID (if RFID/coded)
```

[Inference] Many industrial tool changers incorporate a lock-sensing feedback signal (and sometimes RFID-based tool identification) so that the cell controller can confirm the correct tool is securely attached before proceeding, since attempting a process step with an unlocked or wrong tool is a common source of cell faults or part damage if undetected.

### Compliance Devices

- **Remote Center Compliance (RCC)**: A passive mechanical device inserted between the robot wrist and gripper that allows small lateral and angular deflection, used to accommodate minor misalignment during peg-in-hole or shaft insertion assembly tasks without requiring the robot to have perfect positional accuracy.
- **Active compliance / force control**: Uses a force/torque sensor at the wrist combined with real-time robot controller adjustments to modulate applied force during contact-based tasks (e.g., polishing, deburring, precision insertion).

#### RCC Operating Principle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 400 220">
<text x="70" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Remote Center Compliance (svg_diagram)</text>
<rect x="170" y="35" width="60" height="20" fill="#4a90d9" />
<text x="200" y="49" font-size="9" text-anchor="middle" fill="white">Wrist</text>
<rect x="180" y="55" width="40" height="30" fill="#7fbf7f" />
<text x="200" y="74" font-size="8" text-anchor="middle">RCC</text>
<line x1="200" y1="85" x2="200" y2="115" stroke="#333" stroke-width="3" />
<circle cx="200" cy="130" r="10" fill="#333" />
<text x="200" y="150" font-size="9" text-anchor="middle">Peg</text>
<rect x="150" y="160" width="100" height="40" fill="none" stroke="#333" stroke-width="2" />
<circle cx="200" cy="180" r="12" fill="white" stroke="#333" stroke-width="2" />
<text x="200" y="215" font-size="9" text-anchor="middle">Hole (with slight misalignment tolerance)</text>
</svg>

The RCC's virtual center of compliance is positioned at the tip of the peg (rather than at the device itself), so lateral or angular misalignment causes the peg to pivot and self-correct into the hole rather than jamming against its edge.

### Sensing Integration in EOAT

| Sensor Type | Function |
| --- | --- |
| Part-presence sensor (photoelectric/inductive) | Confirms part is grasped before robot moves away |
| Pressure/vacuum switch | Confirms adequate vacuum level for lift |
| Force/torque sensor | Enables force-controlled assembly, collision detection |
| Load cell in gripper jaw | Measures actual grip force for closed-loop control |
| RFID tag reader | Tool identification at tool changer |

[Confirmed] Part-presence verification is a standard practice before a robot proceeds to its next motion, since attempting to place a part that was never successfully grasped (a "dropped part" undetected mid-cycle) is a common source of downstream process faults, collisions, or scrap in industrial cells.

### Gripper Selection Decision Factors

- **Part geometry and surface**: Flat/sealed surfaces favor vacuum; irregular rigid parts favor mechanical jaws; delicate/variable geometry favors soft or Bernoulli grippers.
- **Cycle time requirements**: Pneumatic actuation is generally faster to cycle than servo-electric for simple open/close tasks; servo grippers add value when variable force/position control across multiple part variants is needed.
- **Environmental conditions**: Washdown environments (food/pharma) require IP-rated, corrosion-resistant materials; high-temperature environments (foundry, welding) require heat-resistant gripper materials and possibly water-cooling.
- **Part variability**: High-mix production favors either a tool-changer-based multi-gripper approach or a single adaptive/servo gripper capable of handling a range of part sizes, over multiple dedicated fixed grippers.

[Inference] The trade-off between a single adaptive gripper and a tool-changer with multiple dedicated grippers is generally decided based on how frequently the part mix changes relative to the tool-change cycle-time overhead, and on the capital cost difference—an assessment specific to each production line's SKU mix and volume.

**Related Topics**

- Robotic work cell design and cell-level safety integration
- Machine vision systems for grasp-point detection and part orientation
- Force/torque sensing and compliant robotic assembly
- Pneumatic system design (venturi ejectors, valve manifolds, air preparation)
- Industrial network protocols (Profinet, Modbus, EtherNet/IP) for gripper I/O and tool-changer signal pass-through
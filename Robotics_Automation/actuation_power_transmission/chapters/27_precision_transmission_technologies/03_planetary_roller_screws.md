## Planetary Roller Screws

### Overview

A planetary roller screw (PRS) is a mechanical linear actuation device that converts rotary motion into linear motion (or vice versa) using a set of helical planetary rollers arranged between a central screw shaft and a surrounding nut, rather than a single-point ball or thread contact as in ball screws or lead screws. The roller screw's large multi-point rolling contact area gives it substantially higher load capacity, stiffness, and service life for a given diameter than a ball screw, at the cost of higher complexity and cost. Planetary roller screws are standard in high-force, high-precision, or long-duty-cycle linear actuation applications such as electromechanical actuators (EMAs) replacing hydraulic cylinders.

### Core Components

1. **Screw shaft:** the central shaft with a multi-start helical thread (typically a specific profile such as ACME-like or a proprietary rolling profile) that acts as the "sun" element.
2. **Planetary rollers:** a set of cylindrical, threaded rollers arranged circumferentially around the screw shaft, each acting as a small "planet" gear, threaded to match the screw pitch (or, in some designs, a slightly different helix angle to control axial travel per rotation).
3. **Nut (ring/outer housing):** the surrounding "ring gear" equivalent, internally threaded, that the rollers also roll against.
4. **Ring gears / synchronization gears (at each end of the rollers):** small spur gears at the roller ends that mesh with corresponding internal ring gears in the nut, keeping all rollers synchronized in orbital position and preventing them from drifting axially or slipping in phase.
5. **Cage/spacer:** maintains even angular spacing between the planetary rollers.

```mermaid
graph TD
    Screw["Screw Shaft (sun, central threaded shaft)"] -->|rolling contact| Rollers["Planetary Rollers (multiple, threaded)"]
    Rollers -->|rolling contact| Nut["Nut (ring, internally threaded)"]
    Rollers -->|synchronizing gear mesh| RingGear["End Ring Gears (synchronization)"]
    RotaryIn["Rotary Input (motor)"] --> Screw
    Nut --> LinearOut["Linear Output Motion"]
```

### Operating Principle

The planetary rollers are positioned in continuous, distributed helical rolling contact with both the central screw shaft and the surrounding nut simultaneously — analogous in geometric arrangement to a planetary gear train, but engaging via helical thread rolling contact rather than gear tooth meshing. As the screw shaft rotates relative to the nut (or vice versa, depending on which element is held fixed), each roller both spins about its own axis and orbits around the screw shaft, and the synchronizing end gears ensure all rollers move in phase.

The **linear travel per revolution** is governed by the lead of the screw thread, similar to a ball screw:

$$x = n \cdot L$$

where $x$ is linear displacement, $n$ is the number of screw revolutions, and $L$ is the lead (linear travel per revolution). Because multiple rollers are in continuous helical rolling contact around the full circumference — rather than a finite train of recirculating balls — a roller screw distributes axial load across dramatically more simultaneous contact points than a ball screw of comparable size.

### Roller Screw Types

| Type | Roller Thread Pitch vs. Screw Pitch | Axial Travel Mechanism | Notes |
| --- | --- | --- | --- |
| **Standard (recirculating) planetary roller screw** | Same helix angle as screw and nut | Direct thread engagement, rollers orbit without recirculating | Highest load capacity; most common industrial type |
| **Inverted planetary roller screw** | — | Nut rotates, screw shaft is the linear output | Used when it's preferable to keep the screw stationary/non-rotating |
| **Recirculating roller screw** | — | Rollers recirculate similar to ball recirculation in ball screws | Used to extend travel length without proportionally lengthening the roller set |

### Key Points

- Load capacity and stiffness are substantially higher than ball screws of the same diameter, because the number of simultaneous rolling contact points is far greater (many rollers, each engaging the full thread helix continuously) versus a finite recirculating ball train.
- Planetary roller screws tolerate significantly higher axial loads and shock loading, and typically achieve longer service life under continuous high-duty-cycle operation, which is why they are the dominant screw technology in electromechanical actuators (EMAs) replacing hydraulic cylinders in aerospace, industrial press, and injection molding applications.
- Efficiency is generally somewhat lower than a comparable ball screw due to the additional rolling/sliding friction at the roller-to-screw and roller-to-nut interfaces and the synchronizing gear mesh, though still substantially higher than a plain (sliding-contact) lead screw. [Inference] Exact efficiency figures (commonly cited in the 80–90% range for planetary roller screws versus 90%+ for precision ball screws) vary meaningfully by manufacturer, preload class, and lubrication condition, so datasheet values should be consulted for any specific design.
- Higher manufacturing precision and part count relative to ball screws generally result in higher unit cost, which is the primary tradeoff against their superior load/stiffness/life characteristics.

### Preload and Backlash Control

As with ball screws, planetary roller screws can be manufactured with controlled **preload** (an internal compressive contact force between rollers, screw, and nut) to eliminate backlash and increase axial stiffness, at the cost of slightly increased friction and heat generation. Preload classes are typically specified by the manufacturer (e.g., light, medium, heavy preload) based on the target application's stiffness/backlash requirements versus efficiency/heat tradeoffs. [Unverified] Specific preload class naming conventions and numeric preload values differ by manufacturer and are documented in the applicable product catalog rather than standardized industry-wide.

### Performance Comparison vs. Ball Screws and Lead Screws

| Property | Planetary Roller Screw | Ball Screw | Lead Screw (Acme/trapezoidal) |
| --- | --- | --- | --- |
| Contact type | Multi-roller distributed rolling contact | Recirculating ball rolling contact | Sliding (friction) contact |
| Load capacity (per diameter) | Very high | Moderate–high | Low |
| Stiffness | Very high | Moderate–high | Low–moderate |
| Efficiency | Moderate–high (~80–90%, typical) | High (~90%+, typical) | Low (~20–50%, typical) |
| Max linear speed | High | High | Low–moderate |
| Backlash (with preload) | Near-zero | Near-zero | Present unless anti-backlash nut used |
| Shock load tolerance | High | Moderate | Low |
| Cost | High | Moderate | Low |
| Typical service life | Long (high-duty-cycle rated) | Moderate | Short under heavy duty cycle |

### Failure Modes and Design Considerations

- **Rolling contact fatigue (surface spalling):** the dominant long-term wear mechanism at the roller-screw and roller-nut interfaces, analogous to bearing fatigue; manufacturers publish dynamic load rating and $L_{10}$ life calculations similar to rolling-element bearing life theory.
- **Synchronization gear wear:** wear or damage to the small end-gear teeth that keep rollers phased can cause roller drift, uneven load sharing, and accelerated wear across the roller set.
- **Contamination sensitivity:** as with all precision rolling-contact linear actuators, particulate contamination between rolling surfaces accelerates wear; sealed/boot-protected designs are standard in industrial and aerospace applications.
- **Thermal effects under continuous duty:** friction heating during sustained high-speed or high-load operation can affect lubricant viscosity and preload (via thermal expansion of the screw shaft), requiring thermal management in continuous-duty EMA designs.
- **Lubrication regime:** requires either grease or oil lubrication maintained per the manufacturer's schedule; lubrication breakdown is a leading cause of premature rolling-contact fatigue.

### Typical Applications in Actuation Systems

- Electromechanical actuators (EMAs) replacing hydraulic cylinders in aerospace flight control surfaces, landing gear, and industrial presses, where high force density and long service life under continuous cyclic loading are required.
- Injection molding machine clamping and injection units.
- Heavy-duty CNC machine tool axes requiring high stiffness and load capacity beyond typical ball screw ratings.
- Test and simulation equipment (e.g., structural fatigue test rigs) requiring high-force, high-precision linear actuation with long service life.

**Related Topics**

- Ball screw design and recirculation mechanisms (comparison of contact geometry and efficiency)
- Rolling-element bearing $L_{10}$ life theory applied to roller screw fatigue life prediction
- Electromechanical actuator (EMA) architecture for hydraulic cylinder replacement
- Preload classes and stiffness/backlash tradeoffs in precision linear motion components
- Lubrication and sealing strategies for contamination-sensitive precision linear actuators
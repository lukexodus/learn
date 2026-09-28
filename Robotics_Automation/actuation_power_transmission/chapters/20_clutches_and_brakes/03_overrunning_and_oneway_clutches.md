## Overrunning and One-Way Clutches

### Overview

An overrunning (one-way) clutch transmits torque in only one relative rotational direction between two members, automatically engaging when the driving member attempts to rotate the driven member in the designated direction, and freewheeling (disengaging) when the driven member rotates faster than or opposite to the driver. Unlike the friction and electromagnetic clutches discussed under Friction Clutch Types and Operation and Electromagnetic Clutches, engagement and disengagement occur automatically based purely on relative rotational direction and speed, without external actuation.

### Fundamental Operating Principle

**Key Points**

- The clutch engages (locks) when the inner and outer races are driven such that relative rotation attempts to occur in the "engage" direction, wedging or ratcheting elements between the races to create a rigid mechanical connection.
- The clutch freewheels (overruns) when the outer race attempts to rotate faster than the inner race in the engage direction, or when relative rotation occurs in the opposite direction, allowing the two races to spin independently with minimal drag.
- This behavior makes one-way clutches inherently passive and automatic: no external signal, actuator, or control system is required to switch between engaged and freewheeling states, distinguishing them fundamentally from the actively-actuated clutches discussed elsewhere in this chapter.

### Common Overrunning Clutch Types

**Key Points**

- **Roller ramp clutch**: Cylindrical rollers sit in tapered (ramped) pockets between the inner and outer races; relative rotation in the engage direction wedges the rollers into the narrowing gap, locking the races together, while rotation in the free direction allows rollers to roll into the wider part of the ramp, disengaging.
- **Sprag clutch**: Uses asymmetrically shaped sprags (figure-eight cross-section wedging elements) between the races instead of cylindrical rollers; sprags tilt to wedge and lock in the engage direction and tilt to release in the free direction, generally offering higher torque capacity and more engagement points (sprags) around the circumference than roller designs of comparable size.
- **Ratchet-and-pawl clutch**: A toothed ratchet wheel engages spring-loaded pawls that catch in the engage direction and ratchet freely (with characteristic clicking) in the free direction; simple, robust, and tolerant of contamination, but produces more noise and is generally limited to lower speeds than roller or sprag designs due to pawl impact loading at each tooth engagement.
- **Wrap-spring clutch**: A helically wound spring wraps around a shaft or hub; torque in the engage direction tightens the spring's grip (increasing friction/wedging contact), while torque in the free direction unwinds the spring slightly, reducing grip and allowing free rotation.

### Diagram — Sprag Clutch Engagement Concept

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 280" font-family="sans-serif">
<text x="260" y="24" font-size="16" text-anchor="middle" font-weight="bold">Sprag Clutch — Engage vs. Free Direction (svg_diagram)</text>
<circle cx="140" cy="160" r="80" fill="none" stroke="#333" stroke-width="2" />
<circle cx="140" cy="160" r="40" fill="none" stroke="#333" stroke-width="2" />
<g stroke="#e67e22" stroke-width="4">
<line x1="140" y1="90" x2="150" y2="112" transform="rotate(15 140 160)" />
<line x1="140" y1="90" x2="150" y2="112" transform="rotate(105 140 160)" />
<line x1="140" y1="90" x2="150" y2="112" transform="rotate(195 140 160)" />
<line x1="140" y1="90" x2="150" y2="112" transform="rotate(285 140 160)" />
</g>
<text x="140" y="255" font-size="12" text-anchor="middle" fill="#e67e22">Engaged: sprags wedge, locks</text>
<circle cx="380" cy="160" r="80" fill="none" stroke="#333" stroke-width="2" />
<circle cx="380" cy="160" r="40" fill="none" stroke="#333" stroke-width="2" />
<g stroke="#2980b9" stroke-width="4">
<line x1="380" y1="95" x2="388" y2="110" transform="rotate(15 380 160)" />
<line x1="380" y1="95" x2="388" y2="110" transform="rotate(105 380 160)" />
<line x1="380" y1="95" x2="388" y2="110" transform="rotate(195 380 160)" />
<line x1="380" y1="95" x2="388" y2="110" transform="rotate(285 380 160)" />
</g>
<text x="380" y="255" font-size="12" text-anchor="middle" fill="#2980b9">Free: sprags tilt clear, overruns</text>
</svg>

### Type Comparison

| Attribute | Roller Ramp | Sprag | Ratchet-and-Pawl | Wrap-Spring |
| --- | --- | --- | --- | --- |
| Torque capacity (relative) | Moderate-high | High | Low-moderate | Low-moderate |
| Max overrun speed | High | High | Low-moderate (impact limited) | Moderate |
| Engagement smoothness | Smooth | Smooth | Abrupt (audible click) | Smooth-moderate |
| Backlash on engagement | Low | Low | Higher (tooth pitch dependent) | Low |
| Contamination tolerance | Moderate | Moderate | Good | Moderate |
| Typical cost | Moderate | Moderate-high | Low | Low-moderate |

[Inference] Relative rankings reflect commonly cited general characterizations of each mechanism type; specific manufacturer designs vary, so application-specific torque, speed, and cycle-life ratings should be verified against the selected product's catalog data.

### Key Applications

**Key Points**

- **Automotive automatic transmissions**: One-way clutches (often sprag or roller type) lock specific gear elements in one rotational direction while allowing overrun in the other, enabling smooth gear-ratio transitions without a separate synchronized shift clutch for that function.
- **Bicycle freewheel/freehub mechanisms**: A ratchet-and-pawl (or similar) mechanism allows the rider to stop pedaling while the bicycle continues moving, since the rear wheel can overrun the drive sprocket freely.
- **Backstop (anti-reversal) devices**: Installed on inclined conveyors, bucket elevators, and similar equipment to prevent the driven load from running backward (under gravity) if drive power is lost, engaging automatically to lock the shaft against reverse rotation without needing a powered brake.
- **Engine starter drives**: A one-way clutch (historically a Bendix drive, now commonly a roller or sprag design in modern starters) allows the starter motor to drive the engine's flywheel during cranking, then automatically disengages once the engine starts and the flywheel overruns the starter motor speed, protecting the starter from damaging overspeed.
- **Indexing and feed mechanisms**: Used in some mechanical indexing drives where a reciprocating or oscillating input is converted to intermittent one-directional rotary output, with the one-way clutch preventing back-rotation during the return stroke.
- **Dual-input drive systems**: Allow two different power sources (e.g., a primary motor and a backup/auxiliary drive) to be connected to a common output shaft, with the one-way clutch automatically allowing whichever source is spinning faster to drive the load while the slower source's connection freewheels.

### Backstop (Anti-Reversal) Application Detail

**Key Points**

- On an inclined or vertical conveyor, gravity acting on the loaded belt or chain creates a torque that would reverse-drive the system if the motor stopped or lost power without a holding mechanism.
- A backstop one-way clutch mounted on the drive shaft (often integrated into a gear reducer or as a standalone unit) engages automatically the instant reverse rotation is attempted, providing a mechanical, power-independent safeguard against runback.
- [Inference] Backstop devices are generally sized with a torque rating well above the maximum static reverse torque the loaded system could apply, consistent with the safety-margin principle applied to torque-transmitting component selection generally, though the specific required margin is application- and code/standard-dependent.
- Backstops are typically a supplementary safety device and are not usually intended as the sole means of load holding during maintenance; separate lockout/mechanical blocking procedures are commonly still required per applicable safety standards during service work.

### Sizing and Selection Considerations

**Key Points**

- Torque capacity must exceed the maximum expected engage-direction torque with an appropriate design margin, similar in principle to the service-factor approach used for the other torque-transmitting components in this material.
- Maximum overrunning speed rating must not be exceeded, since excessive overrun speed in some designs (particularly ratchet-and-pawl types) can cause impact damage or accelerated wear at each engagement cycle, or in extreme cases prevent proper freewheeling behavior.
- Engagement frequency (cycles per unit time) affects wear life, particularly for ratchet-and-pawl designs where each engagement is a discrete impact event; high-cycle-rate applications generally favor roller or sprag designs for their smoother, wedge-based engagement.
- Lubrication requirements vary by type: sprag and roller clutches commonly require specific lubricant viscosity and cleanliness to maintain correct wedging friction behavior, and using an incorrect lubricant can degrade engagement reliability; manufacturer lubrication specifications should be followed closely.

### Selection Workflow

```mermaid
flowchart TD
    A[Define required engage-direction<br/>torque and max overrun speed] --> B{Primary application type}
    B -- Anti-reversal/backstop --> C[Size for max static<br/>reverse torque + margin]
    B -- Automatic dual-input<br/>or overrun function --> D[Size for max drive torque<br/>and expected cycle rate]
    C --> E{High cycle rate<br/>or high overrun speed?}
    D --> E
    E -- Yes --> F[Favor sprag or<br/>roller ramp design]
    E -- No --> G[Ratchet-and-pawl or<br/>wrap-spring may suffice]
    F --> H[Verify lubrication<br/>compatibility]
    G --> H
    H --> I[Confirm mounting/bore<br/>fit and torque rating]
```

### Example — Backstop Sizing Scenario

An inclined belt conveyor, loaded with bulk material, is calculated to impose a maximum static reverse torque of 1200 N·m at the gear reducer's low-speed shaft in the event of a power loss with the belt fully loaded.

1. A backstop one-way clutch (sprag type, selected for smooth engagement and good torque density) is chosen for integration with the gear reducer's low-speed shaft.
2. A design margin (per the manufacturer's application guidance for backstop duty) is applied to the 1200 N·m static reverse torque to establish the minimum required clutch torque rating.
3. Maximum forward (overrunning) speed corresponds to the conveyor's normal operating shaft speed, confirmed to be within the selected clutch model's rated overrun speed limit.
4. Lubrication is specified per the gear reducer manufacturer's requirements, since the backstop is commonly integrated within the same oil-filled housing as the reduction gearing.

### Conclusion

Overrunning (one-way) clutches provide automatic, direction-dependent torque transmission without external actuation, engaging to lock two rotating members together in one relative direction while freewheeling in the other. Roller ramp and sprag designs offer smooth, high-capacity, high-speed-tolerant engagement suited to automotive and industrial drivetrain applications, while ratchet-and-pawl and wrap-spring designs suit lower-speed, lower-cost, or contamination-tolerant needs. Common applications span automatic transmissions, backstop anti-reversal protection, starter drives, and dual-input drive systems, with selection governed by required torque capacity, maximum overrun speed, cycle frequency, and lubrication compatibility.

**Related Topics**

- Friction Clutch Types and Operation
- Electromagnetic Clutches
- Mechanical Brake Types and Operation
- Overload Protection Devices (Shear Pins, Slip Clutches)
- Gear Types and Tooth Geometry
- Conveyor Drive System Design
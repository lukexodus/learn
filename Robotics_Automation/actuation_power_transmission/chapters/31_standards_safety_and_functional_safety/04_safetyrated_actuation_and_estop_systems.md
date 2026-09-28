## Safety-Rated Actuation and E-Stop Systems


### Overview

Safety-rated actuation and E-stop systems are the concrete implementation of the functional safety principles covered under functional safety standards: ISO 13849 and IEC 61508 within the actual motor drive, transmission, and control hardware that performs a safety function. This item covers the specific safety-rated functions built into modern servo drives (Safe Torque Off, Safely Limited Speed, and related functions), emergency stop system architecture, and how these functions interact with the mechanical actuation and transmission design decisions made throughout this curriculum.

### Safety Functions Implemented in Servo Drives

Modern integrated servo drives increasingly implement safety functions directly within the drive electronics itself, rather than relying solely on external safety relays or contactors to remove power — a category of functionality generally referred to under the IEC 61800-5-2 standard for adjustable speed electrical power drive systems.

| Safety Function | Behavior | Typical Use Case |
| --- | --- | --- |
| Safe Torque Off (STO) | Prevents the drive from generating torque-producing energy to the motor, without necessarily removing electrical power to the drive itself | Most fundamental and widely implemented drive safety function; prevents unexpected motor torque/motion |
| Safe Stop 1 (SS1) | Initiates a controlled deceleration of the motor, then triggers STO once the motor is stopped or after a defined time delay | Preferred over immediate STO for applications where an uncontrolled/immediate stop could itself be hazardous (e.g., certain gravity-loaded or high-inertia axes) |
| Safe Stop 2 (SS2) | Initiates a controlled deceleration, then maintains standstill monitoring (Safely Limited Speed at zero) while keeping the drive in closed-loop control | Used where continued active position holding is preferred over fully removing torque-generating capability at standstill |
| Safely Limited Speed (SLS) | Monitors and limits motor speed to a safety-rated maximum, triggering a safety reaction if exceeded | Collaborative robot operation, maintenance/teach modes requiring reduced-speed operation near personnel |
| Safe Direction (SDI) | Monitors and restricts motion to a single permitted direction | Applications where motion in one direction is hazardous but the opposite direction is not (e.g., certain lift/press mechanisms) |
| Safely Limited Position (SLP) / Safe Operating Range | Monitors and restricts position to within a defined safe range | Restricting a joint's range of motion to a verified-safe subset of its full mechanical range |
| Safe Brake Control (SBC) | Safety-rated control of an integrated holding brake, ensuring correct brake engagement/release coordinated with the safety state | Directly relevant to the holding brake discussion under joint design for robotic manipulators, particularly for gravity-loaded axes |

### Safe Torque Off (STO) in Detail

**Key Points**

- STO is generally considered the most fundamental drive-integrated safety function because it directly and reliably prevents the drive's power stage from generating torque, typically by removing the gate drive signals to the power semiconductor switches through a safety-rated, independently monitored hardware path — this is distinct from simply commanding zero torque through the normal control software, since STO is designed to remain effective even if the drive's control processor or software has faulted.
- STO does not necessarily remove electrical power from the drive or motor entirely, which distinguishes it from a full electrical disconnect — this allows for faster re-enabling after a safety condition clears (since the drive does not need to fully re-initialize) compared to a hard power removal, though it also means STO alone does not address hazards requiring complete electrical isolation (e.g., for electrical maintenance work, where lockout/tagout procedures per machine safety fundamentals remain necessary).
- STO alone does not arrest existing motion — on a gravity-loaded or high-inertia axis (as discussed under joint design for robotic manipulators), triggering STO removes the ability to generate further torque but does not itself apply a stopping force, meaning STO is frequently combined with Safe Brake Control or a mechanical holding brake specifically for axes where uncontrolled coasting or falling after STO activation would itself be hazardous.

### Relationship to Performance Level and SIL Ratings

**Key Points**

- Each of these drive-integrated safety functions is independently rated to a specific Performance Level (per ISO 13849-1) or Safety Integrity Level (per IEC 61508/IEC 62061), as introduced under functional safety standards: ISO 13849 and IEC 61508 — a specific servo drive product's STO function might be certified to PLe/Category 3 or 4, for example, while a less critical function on the same drive might carry a lower rating, meaning the safety documentation for a specific drive must be consulted function-by-function rather than assuming a single blanket rating applies to every safety function the drive offers.
- Achieving a higher Performance Level for these functions generally requires the dual-channel, cross-monitored architecture discussed under functional safety standards: ISO 13849 and IEC 61508 — many modern safety-rated drives implement STO via two independent, cross-checked hardware paths specifically to achieve Category 3 or 4 architecture and the corresponding higher PL/SIL rating, rather than relying on a single control path.
- [Unverified] Specific PL/SIL certification claims, architecture category, and diagnostic coverage figures for any particular commercial servo drive's safety functions are product- and certification-specific and must be verified against that product's own safety manual and certification documentation rather than assumed from general drive safety function descriptions, since actual achieved ratings vary substantially between products and are not implied by the mere presence of a named safety function like "STO."

### Emergency Stop (E-Stop) System Architecture

Building on the emergency stop concept introduced under machine safety fundamentals as a complementary (not primary) protective measure, a complete E-stop system architecture typically includes:

```mermaid
graph TD
    EstopDevice["E-Stop Device (pushbutton, pull-cord, etc.)"] --> SafetyRelay["Safety Relay / Safety PLC (monitors E-stop circuit)"]
    SafetyRelay -->|safety-rated output| STO["Drive STO Input"]
    SafetyRelay -->|safety-rated output| Contactor["Main Power Contactor (optional, for full disconnect)"]
    SafetyRelay -->|feedback monitoring| Diagnostics["Cross-monitoring / Fault Detection"]
    STO --> Motor["Motor (torque removed)"]
    Contactor --> Motor
```

**Key Points**

- E-stop devices themselves (pushbuttons, pull-cords, foot switches) are typically simple, robust, positively-actuated mechanical/electrical devices, but the safety *system* around them — the safety relay or safety-rated PLC that monitors the E-stop circuit and translates activation into a safety-rated output — is what actually determines the overall Performance Level/SIL achieved by the complete E-stop function, since the E-stop device itself is only one component (and often not the limiting factor) in the overall safety function's architecture and diagnostic coverage.
- A complete E-stop safety function's overall achieved PL/SIL is determined by combining the individual PL/SIL contributions of every component in the safety chain (E-stop device, safety relay/PLC, safety-rated wiring, and the final actuating element such as STO or a contactor) — following the "combination of subsystems to achieve an overall performance level" methodology specified in ISO 13849-1, meaning a high-PL-rated drive STO function can still result in a lower overall achieved PL if paired with a lower-rated E-stop device or monitoring relay, analogous to the series-compliance-stacking principle (where the weakest link dominates) discussed under backlash, compliance, and stiffness in drivetrains, though the underlying mathematics of combining PL ratings is distinct from mechanical stiffness combination.
- Redundant, cross-monitored wiring (dual-channel E-stop circuits with discrepancy checking) is standard practice for achieving higher-category E-stop architectures, directly paralleling the dual-channel architecture requirements for drive-integrated safety functions discussed above.

### Integration with Mechanical Actuation Design

**Key Points**

- The choice of whether an axis requires SS1 (controlled stop before torque removal) versus immediate STO depends directly on the mechanical actuation architecture — a direct-drive or low-ratio geared axis (per direct drive vs. geared actuation) with low reflected inertia might safely tolerate immediate STO, while a high-inertia or gravity-loaded axis may require a controlled deceleration (SS1) or an engaged holding brake (Safe Brake Control) specifically because immediate torque removal alone would not adequately arrest hazardous motion.
- Series elastic actuators, as covered earlier in this curriculum, introduce a specific consideration for safety-rated stopping: the compliant element between the transmission output and load means that even after STO removes motor-side torque, stored energy in the deflected spring can continue to move the load briefly — this interaction between designed compliance and safety-rated stopping behavior is a system-level consideration that must be evaluated as part of the safety function's design and validation rather than assuming a rigid-drivetrain stopping model applies unchanged.
- Backlash and compliance in the drivetrain (as discussed under backlash, compliance, and stiffness in drivetrains) can also affect the achievable diagnostic coverage of certain safety functions — for example, a Safely Limited Position function relying on motor-side (rather than load-side) encoder feedback may have reduced diagnostic accuracy in the presence of significant transmission backlash, since the motor-side encoder does not directly observe the true load-side position, reinforcing the dual-loop feedback architecture rationale introduced under backlash-free transmission design and joint design for robotic manipulators.
- Collaborative robot force/speed limiting (introduced under machine safety fundamentals) is frequently implemented as a certified Safely Limited Speed function combined with safety-rated torque/force monitoring, directly connecting the torque sensing methods discussed under series elastic actuators and joint design for robotic manipulators to a formally certified safety function rather than treating collision-avoidance sensing as a purely performance-oriented control feature.

### Validation and Documentation

**Key Points**

- Safety-rated actuation functions require documented verification and validation per the ISO 13849-2 companion standard (or the equivalent verification/validation provisions within IEC 61508/IEC 62061), including confirming that the achieved PL/SIL (calculated from the combined architecture, MTTFD, diagnostic coverage, and CCF measures per functional safety standards: ISO 13849 and IEC 61508) actually meets the required PLr/SIL determined during risk assessment — this is a formal documentation and testing requirement, not merely a design-intent claim.
- Integration of a safety-rated drive's certified safety functions into a specific machine or robotic system does not automatically confer the drive's certified rating onto the complete machine-level safety function — the complete safety chain (sensors, logic, wiring, final actuating elements, and their interaction with the specific mechanical system) must be assessed and validated as an integrated whole, consistent with the "combination of subsystems" principle noted above.

**Related Topics**

- Functional safety standards ISO 13849 and IEC 61508 (the rating methodology underlying these safety functions)
- Machine safety fundamentals and the hierarchy of controls (E-stop as a complementary, not primary, protective measure)
- Holding brake design and Safe Brake Control for gravity-loaded robotic joints
- Series elastic actuators and their interaction with safety-rated stopping behavior
- Dual-loop (motor-side/load-side) feedback architecture and its relevance to safety function diagnostic coverage
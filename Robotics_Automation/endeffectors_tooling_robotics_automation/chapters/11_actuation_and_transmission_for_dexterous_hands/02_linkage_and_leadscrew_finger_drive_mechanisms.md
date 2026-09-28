## Linkage and Lead-Screw Finger Drive Mechanisms


### Overview

This item covers the two principal rigid-transmission alternatives to tendon/cable routing for driving dexterous hand joints: multi-bar linkage mechanisms, which convert an actuator's motion into joint rotation through pin-connected rigid links, and lead-screw (or ball-screw) mechanisms, which convert an actuator's rotary motion into precise linear displacement subsequently coupled to joint rotation. Both approaches were referenced earlier in this chapter's underactuated-mechanism discussion as the rigid-linkage alternative to tendon-pulley coupling; here they are developed as transmission systems in their own right, including the lead-screw drive type not previously detailed.

### Key Points — Linkage Mechanisms as Direct-Drive Transmission

- **Rigid, geometrically fixed motion relationship**: as established when comparing mechanism types for underactuated fingers, a multi-bar linkage produces a fixed, purely geometric relationship between actuator input and joint output motion (unless a compliant element is deliberately introduced at a specific joint), in contrast to tendon systems where friction, tendon stretch, and routing-path compliance introduce some non-ideal, load-dependent behavior — this rigidity is the core advantage linkages offer wherever precise, repeatable motion transmission independent of load history is required.
- **Four-bar linkage as the foundational building block**: the four-bar linkage (a closed chain of four rigid links connected by four pin joints, one link typically fixed as the "ground" reference) is the most common elementary linkage unit in finger drive design, capable of producing a wide range of coupled input-output motion curves depending on the four link lengths chosen, including motions such as a fingertip trajectory that stays roughly parallel to a reference surface through part of its travel — a capability noted earlier as achievable more precisely via linkage than via tendon coupling.
- **Multi-bar (six-bar, eight-bar) linkages extend achievable motion complexity**: chaining additional four-bar linkage stages, or using more complex closed-chain topologies, allows more elaborate coupled-motion profiles (e.g., a specific desired relationship between MCP and PIP joint angles across the full range of motion) than a single four-bar stage can produce, at the cost of increased design complexity (more parameters to solve for during linkage synthesis) and more pin joints, each a potential source of backlash and wear.
- **Actuator placement flexibility**: because linkage mechanisms transmit motion through rigid links rather than flexible tendons, the driving actuator can in principle be positioned at various points along the linkage chain without the routing-path constraints (bend radius, friction accumulation) that govern tendon routing — though this flexibility is bounded by the linkage's own kinematic geometry and available packaging space within the finger.

### Key Points — Lead-Screw Mechanisms as Precision Linear-to-Rotary Transmission

- **Rotary-to-linear conversion as the core function**: a lead screw (or the lower-backlash ball-screw variant, which uses recirculating ball bearings between screw and nut to reduce friction and wear relative to a plain-thread lead screw) converts a rotating actuator's angular motion into precise linear displacement of a nut riding along the screw's threads, which is then typically coupled to a joint through a short linkage arm or direct push-rod connection to produce joint rotation.
- **High mechanical advantage and self-locking potential**: lead screws with a sufficiently fine thread pitch provide substantial mechanical advantage (converting modest actuator torque into significant linear force) and, depending on thread geometry and friction, can be self-locking — meaning an external load applied to the joint cannot back-drive the screw and rotate the actuator, providing passive position-holding without requiring continuous actuator power, a characteristic distinct from most tendon-driven or linkage-driven designs, which generally require the actuator or a separate brake to maintain a held position against external load.
- **Precision and repeatability advantages**: because linear displacement is directly and precisely related to actuator rotation angle (via the screw's thread pitch, a fixed geometric constant with minimal load-dependent variation, particularly for ball-screw variants), lead-screw driven joints generally achieve high positioning precision and repeatability, comparable to or exceeding rigid linkage transmission, making this approach attractive wherever independent, precisely-commandable joint actuation (as established for precision-grasp and in-hand-manipulation-capable joints) is required.
- **Speed and compactness trade-offs**: lead-screw mechanisms are generally slower per unit actuator rotation than tendon or simple linkage drives with a favorable mechanical-advantage ratio chosen for speed, since achieving high force/precision via fine thread pitch inherently limits linear travel per actuator revolution; the screw and nut assembly's axial length also typically requires more finger-segment packaging volume than an equivalently-capable tendon routing, a compactness trade-off relevant to anthropomorphic hand-scale packaging constraints noted earlier in this chapter.

### Comparative Positioning Against Tendon Routing

| Transmission type | Positioning precision | Load-dependent compliance | Self-locking / passive hold | Packaging compactness | Backlash source |
| --- | --- | --- | --- | --- | --- |
| Tendon/cable routing | Moderate (friction, stretch-dependent) | Present (friction, tendon stretch) | No, generally requires active hold | High (thin, flexible routing) | Tendon stretch, pulley wear |
| Rigid multi-bar linkage | High (geometry-fixed) | Minimal (rigid links) | No, unless combined with self-locking drive | Moderate (link/pivot volume) | Pin joint wear/tolerance |
| Lead-screw / ball-screw | Very high | Minimal | Yes, if thread geometry is self-locking | Lower (axial screw length) | Screw-nut backlash (lower for ball-screw) |

### Design and Application Constraints

- **Linkage synthesis is a specialized design problem, not a simple parameter lookup**: achieving a specific desired coupled-motion curve from a four-bar or multi-bar linkage requires solving an inverse kinematic synthesis problem (determining link lengths and pivot locations that produce the desired motion relationship), a design step generally requiring dedicated linkage-synthesis methods or software rather than intuitive geometric estimation, particularly as linkage complexity increases beyond a simple four-bar stage.
- **Lead-screw self-locking is a double-edged design property**: while self-locking provides passive position-holding without continuous actuator power (a potential energy/reliability advantage), it also means the joint cannot be back-driven or passively yield under external load — directly conflicting with the passive, contact-adaptive compliance that underactuated tendon mechanisms provide by design, meaning self-locking lead-screw joints are generally better suited to applications requiring precise, held positioning (independent, precision-grasp joints) than to applications wanting passive object-conforming adaptation.
- **Backlash management differs by mechanism type**: rigid linkages accumulate backlash primarily at pin joints (managed through tight manufacturing tolerances or preloaded bearing elements), while lead-screw systems accumulate it primarily at the screw-nut interface (substantially reduced by ball-screw designs relative to plain-thread lead screws, at increased component cost) — meaning backlash mitigation strategy and cost are transmission-type-specific design decisions rather than a single universal solution.
- **Mixed transmission architectures within a single hand are common**: consistent with the general principle that coupling/actuation decisions are made joint-by-joint rather than uniformly across a whole hand, a practical dexterous hand design may use lead-screw drive at joints requiring precise, held, high-force positioning (e.g., an independently-actuated thumb CMC joint), rigid linkage at joints requiring a specific but not necessarily load-holding coupled motion curve, and tendon routing elsewhere for compactness and adaptive grasping — the transmission choice is a per-joint design decision within the same overall framework established for actuation coupling generally.

### Example

A precision assembly-task dexterous hand requires its independently-actuated thumb and index finger (established as the priority allocation for precision grasping and in-hand manipulation in earlier items) to hold a precisely commanded pinch position against a persistent external load (e.g., maintaining grip on a part being pressed into an assembly) without continuously drawing actuator power to resist back-driving, a requirement that plain tendon routing cannot satisfy without either continuous motor torque or a separate mechanical brake.

The thumb and index finger's MCP joints are each driven by a self-locking lead-screw mechanism, selected specifically for its passive position-holding property under sustained external load without continuous power draw — directly addressing the assembly task's requirement — accepting the reduced packaging compactness and slower per-revolution motion this transmission type entails relative to tendon routing, since the precision-grasp task prioritizes held-position reliability over rapid, compact motion. The remaining, underactuated fingers continue to use tendon-pulley routing (as established in the underactuated-mechanism item) for their passive, adaptive power-grasp support role, illustrating the mixed-transmission-architecture principle applied per joint according to each digit's specific functional requirement.

### Diagram: Transmission Type Selection by Joint Requirement (svg_diagram)

```mermaid
flowchart TD
    A[Joint functional requirement identified] --> B{Primary need?}
    B -->|Passive adaptive grasping, compact routing| C[Tendon/cable routing]
    B -->|Precise fixed coupled-motion curve, no load-holding need| D[Rigid multi-bar linkage]
    B -->|Precise position + passive load-holding without power| E[Self-locking lead-screw / ball-screw drive]
    C --> F[Apply capstan-based friction analysis]
    D --> G[Perform linkage synthesis for desired motion curve]
    E --> H[Select thread pitch for self-locking + required speed/force balance]
    F --> I[Integrate into joint-by-joint transmission architecture]
    G --> I
    H --> I
```

### Related Topics

- Four-bar and multi-bar linkage synthesis methods for desired coupled-motion curves
- Ball-screw versus plain lead-screw backlash and efficiency comparison
- Self-locking thread geometry criteria and passive load-holding design
- Pin-joint tolerance and preload strategies for backlash reduction in rigid linkages
- Mixed transmission architecture design across joints within a single dexterous hand
- Actuator torque and speed sizing for lead-screw-driven precision joints
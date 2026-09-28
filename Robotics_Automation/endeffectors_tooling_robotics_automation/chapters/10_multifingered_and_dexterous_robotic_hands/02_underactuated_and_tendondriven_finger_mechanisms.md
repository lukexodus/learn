## Underactuated and Tendon-Driven Finger Mechanisms


### Overview

This item develops in mechanical depth the underactuation concept introduced at the architectural level for anthropomorphic hands: the specific linkage, tendon-routing, and coupling designs that allow a single actuator to drive multiple finger joints while producing useful, adaptive grasping behavior rather than an unconstrained, uncontrollable mechanism. Underactuation in robotic fingers refers specifically to a mechanism with fewer independently controllable inputs than kinematic degrees of freedom, where the "missing" control authority is resolved not arbitrarily but through a designed mechanical coupling — a tendon routing pattern, a linkage geometry, or an elastic element — that produces a specific, intentional relationship between the joints as the finger closes.

### Key Points — Why Underactuation Is Used

- **Actuator count reduction is the primary driver**: a fully-actuated multi-joint finger requires one motor (or equivalent) per joint; underactuation allows a single actuator to drive an entire finger's multi-joint curling motion, which is the enabling factor for packing many DOF into a human-hand-scale form factor without an impractical number of actuators, as established at the architectural level.
- **Passive shape adaptation without sensing or control**: a well-designed underactuated finger will automatically adjust its final joint configuration to match an unknown object's geometry as it closes — proximal joints stop moving once they contact the object, while tendon tension or linkage force is automatically redirected to continue closing the more distal joints — achieving adaptive grasping through mechanical design alone, without requiring tactile sensing or real-time control feedback to detect contact and adjust joint targets.
- **Grasp force distribution follows mechanism geometry, not independent control**: because joint-to-joint force distribution in an underactuated finger is set by the specific tendon routing (pulley radii) or linkage geometry (link lengths, spring constants) rather than by independently commanded motor torques, achieving a desired grasp force distribution across joints is a mechanical design problem solved at the mechanism-geometry stage, not a control-software problem solved at runtime.

### Primary Mechanism Types

**Key Points — Tendon-Pulley Mechanisms:**

- **Series (whiffletree-style) tendon routing**: a single tendon runs from the actuator through pulleys at each successive joint (MCP, then PIP, then DIP), with each joint's rotation reducing tendon slack available to more distal joints. Under free motion (no object contact), tension is distributed according to the pulley radii at each joint, producing a characteristic curling sequence; when a proximal joint's motion is blocked by object contact, tendon tension automatically increases at the remaining, still-free distal joints, continuing to close them around the object — this proximal-to-distal-then-redistribute behavior is the mechanical basis of adaptive grasping described above.
- **Pulley radius ratio as the primary tuning parameter**: the relative pulley radii at each joint set the default (pre-contact) joint velocity ratio, allowing designers to bias the finger toward, for example, more proximal curling before distal joints engage (useful for enveloping larger objects) versus more even joint coordination (useful for more uniform fingertip trajectory in free space).

**Key Points — Linkage-Based Mechanisms:**

- **Four-bar and multi-bar linkage fingers**: rather than tendons, a rigid linkage mechanism mechanically couples joint rotations through pin-connected links, producing a fixed, purely geometric (not tension-dependent) relationship between joint angles during free motion. Linkage mechanisms can be designed to produce specific desired coupled-motion curves (e.g., a fingertip trajectory that stays roughly parallel to the palm through part of the closing motion, useful for certain grasp types) more precisely and repeatably than tendon-based coupling, at the cost of generally requiring more rigid structural elements and joints than an equivalent tendon routing.
- **Compliant/elastic linkage elements**: many linkage-based underactuated fingers incorporate a spring or elastic joint element specifically at the point where adaptive behavior is desired — allowing the mechanism to behave as a rigid, predictable linkage during free motion, but to yield elastically at a specific joint once that joint's motion is blocked by object contact, providing a linkage-based analog to the tendon mechanism's automatic force redistribution.

### Force Transmission Model

For a series tendon-pulley finger, the torque delivered to each joint under a given tendon tension $T$ is set by the pulley radius at that joint:

$$\tau_i = T \cdot r_i$$

where $\tau_i$ is the torque at joint $i$ and $r_i$ is the effective pulley radius at that joint. During free (pre-contact) motion, all joints move simultaneously according to their relative radii; once joint $k$'s motion is blocked by contact, the geometric constraint changes and, for an ideal frictionless, inextensible tendon, the tension $T$ redistributes so that all remaining tendon displacement is taken up by the still-free distal joints — effectively increasing the torque delivered to those joints for the same actuator input force, since the blocked joint no longer consumes any of the actuator's stroke. [Inference: this idealized frictionless-tendon model captures the qualitative mechanism of automatic force redistribution; real tendon systems have friction at each pulley redirection, meaning actual torque redistribution efficiency is somewhat lower than the ideal case, and is typically characterized empirically for a specific tendon-pulley implementation rather than assumed to match the ideal relation exactly.]

### Comparison of Mechanism Types

| Mechanism type | Coupling basis | Free-motion joint relationship | Adaptive contact response | Typical complexity |
| --- | --- | --- | --- | --- |
| Series tendon-pulley | Tendon tension + pulley radii | Set by radii ratio, tension-dependent | Automatic tension redistribution to free joints | Moderate (routing, pulley fabrication) |
| Rigid multi-bar linkage | Pin-jointed rigid links | Fixed geometric relationship | None, unless combined with compliant element | Moderate-high (precision linkage fabrication) |
| Compliant/elastic linkage | Rigid links + spring element at key joint | Fixed until spring-joint yields under contact | Yes, via localized elastic yielding | Moderate-high |
| Fully actuated (reference) | Independent actuator per joint | Independently commanded | Requires active sensing/control | High (actuator count, control) |

### Design and Application Constraints

- **Tendon friction and stretch accumulate over the routing path**: each pulley redirection introduces friction losses, and tendon material (commonly high-strength synthetic fiber cord) exhibits some elastic stretch under load, both of which reduce force transmission efficiency and introduce a degree of positioning compliance/backlash not present in rigid linkage designs — a design trade-off between tendon routing's compactness/flexibility advantages and its transmission-fidelity disadvantages relative to linkages.
- **Linkage mechanisms require more precise fabrication tolerances**: because the coupled-motion behavior of a rigid linkage depends on exact link lengths and pivot locations, manufacturing tolerance stack-up has a more direct effect on achieved motion accuracy than in tendon systems, where some routing-path flexibility can be tolerated.
- **Underactuated grasp force is not independently tunable per joint at runtime**: because joint force distribution is fixed by the mechanism's geometry (pulley radii or linkage/spring parameters) at design time, an underactuated finger cannot be commanded to apply more force at the fingertip while less at a proximal segment for a specific grasp — a limitation directly motivating hybrid architectures (fully actuating specific fingers, as discussed at the architectural level) where such runtime tunability is required.
- **Predictability versus adaptivity trade-off restated at the mechanism level**: linkage-based fingers without compliant elements offer highly repeatable, predictable free-space motion (useful for precision positioning tasks) but sacrifice the automatic object-conforming behavior that makes tendon-pulley or compliant-linkage designs well suited to grasping unknown or irregular objects — reinforcing, at the specific mechanism-design level, the general power-grasp-versus-precision-grasp trade-off introduced at the kinematic architecture level.

### Example

A general-purpose warehouse-picking robotic hand must grasp a wide variety of unknown object shapes and sizes reliably using a small number of low-cost actuators, without requiring per-object grasp planning or tactile sensing to detect contact and adjust joint targets in real time.

A series tendon-pulley underactuated finger design is selected for each of the hand's fingers, with pulley radii tuned so that, in free motion, the MCP joint closes first (initiating a wrapping motion around larger objects) before the PIP and DIP joints engage. Because the mechanism automatically redistributes tendon tension to whichever joints remain free once contact is made at any joint, the same finger design successfully wraps around both a large cylindrical object (where the MCP joint contacts first and PIP/DIP continue closing around the remaining surface) and a small object (where the finger curls further before any joint contacts, engaging more distal joints predominantly) without requiring the control system to distinguish between these cases in advance.

### Diagram: Series Tendon-Pulley Adaptive Closing Sequence (svg_diagram)

```mermaid
flowchart TD
    A[Actuator applies tendon tension T] --> B[Tendon routed through MCP pulley, radius r1]
    B --> C[Tendon routed through PIP pulley, radius r2]
    C --> D[Tendon routed through DIP pulley, radius r3]
    D --> E[All joints begin closing per radii ratio]
    E --> F{MCP joint contacts object?}
    F -->|Yes, MCP blocked| G[Tension redistributes to PIP and DIP]
    G --> H{PIP joint contacts object?}
    H -->|Yes, PIP blocked| I[Remaining tension concentrates at DIP]
    H -->|No| E
    F -->|No| E
    I --> J[Finger conforms fully around object without active control]
```

### Related Topics

- Whiffletree tendon-routing design principles borrowed from mechanical linkage history
- Four-bar linkage synthesis methods for desired coupled fingertip trajectories
- Tendon material selection (synthetic fiber cords) for friction and stretch minimization
- Compliant joint/spring-element design for localized adaptive yielding in linkage fingers
- Hybrid fully-actuated/underactuated hand architectures for runtime force tunability
- Grasp force distribution analysis for tendon-pulley radius optimization
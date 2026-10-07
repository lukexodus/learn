## Commercial Adaptive Gripper Architectures


### Overview

A commercial adaptive gripper is a production-grade end-effector that conforms to object shape through mechanical means (linkages, tendons, compliant structures, soft fluidic bodies, or jamming media) rather than through per-joint control. These grippers are sold with defined payload ratings, standardized mounting flanges, controller interfaces, documentation, and support. Their architecture determines which objects they handle well, how they fail, and how they integrate with a robot cell.

Commercial products differ from research prototypes in several ways: they are designed for cycle life (often millions of cycles), sealed against dust and contamination, packaged with electronics and fieldbus interfaces, and rated under defined load cases. Their datasheet numbers assume specific conditions, so interpreting them correctly is part of the engineering task.

This reference classifies the main commercial architectures, explains the operating principle and typical trade-offs of each, shows how to read and translate datasheet ratings into a payload check, and provides a selection method. Product families and specifications change over time. Specific model names below are given as representative examples of each architecture, and any figures should be confirmed against the current manufacturer datasheet. Numerical values in calculations are illustrative.

**Key Points**

- Commercial adaptive grippers fall into a small number of architecture families: linkage-based underactuated fingers, tendon-driven fingers, compliant (Fin Ray-type) fingers, soft pneumatic fingers, granular or layer jamming, and hybrid suction-plus-finger designs.
- Underactuated linkage grippers (single motor, adaptive fingers) dominate general-purpose industrial and collaborative use because of their mechanical robustness and simple control.
- Payload ratings usually distinguish **friction grip** (object held by friction alone) from **form-fit grip** (object enveloped so geometry contributes to holding). Form-fit ratings are higher and apply only when the fingers actually wrap the object.
- Integration effort (mounting, power, communication, software) often decides a purchase as much as the mechanical architecture.
- Selection should start from the object set and task, then check stroke, force, payload, speed, environment, and lifetime, and finally validate with physical trials.

---

### Classification of Commercial Architectures

```mermaid
flowchart TD
    A[Commercial Adaptive Grippers] --> B[Underactuated rigid-link fingers]
    A --> C[Tendon-driven fingers]
    A --> D[Compliant structure fingers]
    A --> E[Soft fluidic fingers]
    A --> F[Jamming grippers]
    A --> G[Hybrid suction and finger]
    A --> H[Multi-motor adaptive hands]
    B --> B1[Single motor, linkage phalanges]
    B --> B2[Parallel-pinch and enveloping modes]
    C --> C1[Tendon plus spring return]
    D --> D1[Fin Ray effect fingers]
    D --> D2[Monolithic flexure fingers]
    E --> E1[Pneumatic bellows or chambers]
    E --> E2[Fabric-reinforced bladders]
    F --> F1[Granular jamming membrane]
    F --> F2[Layer jamming]
    G --> G1[Suction cup plus pinch fingers]
    H --> H1[Motor per finger with adaptive joints]
    H --> H2[Clutch or lock-based mode selection]
```

| Architecture | Actuators | Adaptation Mechanism | Typical Representatives (verify current lines) |
| --- | --- | --- | --- |
| Underactuated linkage fingers | 1 (often electric) | Coupled four-bar or multi-bar phalanges | Robotiq 2F-series, Kinova two- and three-finger grippers |
| Multi-motor adaptive hand | 3 to 5 (one per finger or mode) | Underactuated fingers plus mode-selection motors | Robotiq 3-Finger, Barrett BarrettHand |
| Tendon-driven adaptive fingers | 1 per hand or per finger | Tendon with pulleys and return springs | Many prosthetic hands, open-source hand families |
| Fin Ray compliant fingers | 1 (pneumatic or electric jaw) | Structural deformation toward the load | Festo adaptive gripper fingers, aftermarket Fin Ray finger sets |
| Soft pneumatic fingers | 1 pneumatic supply | Elastomer bellows conform to shape | Soft Robotics gripper systems, Piab soft-gripper lines, Schmalz soft options |
| Jamming grippers | 1 pneumatic pressure or vacuum | Membrane conforms then hardens | Granular-jamming universal grippers |
| Hybrid suction and finger | 1 to 3 | Suction seals, fingers add pinch or pickup of otherwise unsealable objects | Piece-picking cells from logistics automation vendors |

Additional note: many "adaptive" claims in marketing refer only to compliant finger pads on a rigid parallel jaw. Whether a product is truly adaptive (conforms to shape through the mechanism) or merely compliant (yielding pads) should be judged from its kinematics.

---

### Architecture 1: Underactuated Linkage Fingers (Single-Motor)

#### Principle

A single electric motor drives a linkage that distributes force to multiple phalanges per finger. When a proximal phalanx meets the object, the linkage continues driving the distal phalanx until it also makes contact. Force is distributed by the fixed transmission ratios of the linkage. Many designs offer two behaviors: a **parallel (pinch) mode**, in which the finger pads stay parallel for grasping small or thin objects, and an **encompassing (enveloping) mode**, in which the fingers wrap around larger or rounded objects. The mode depends on where the first contact occurs.

#### Typical Features

- Stroke on the order of tens to well over one hundred millimetres, depending on the model (for example, a small-stroke and a large-stroke variant in a single product family).
- Electric actuation with a self-locking or geared drive, so grip force can be held without continuous power in many designs.
- Adjustable grip force and speed through controller parameters.
- Object-detection feedback from motor current and position.
- Flange compatible with common robot mounting standards, plus tool-flange power (for example 24 V) and serial or fieldbus communication.
- Optional finger-pad materials and replaceable fingertips.

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Passive adaptation without vision or planning | Contact-force distribution is fixed by the linkage |
| Simple control (position, speed, force) | Thin or very small objects may be hard to pinch on a flat surface |
| Robust, sealed, long cycle life | Larger mass than simple parallel jaws |
| Good payload for the size | Object ejection possible when the first contact pushes light objects |
| Broad object range | Force accuracy limited by current-based estimation |

#### Payload Rating Interpretation

Manufacturers often publish two payload numbers:

- **Friction-grip payload**: Mass the gripper can hold when the object is supported only by friction at the contacts.
- **Form-fit payload**: Higher mass rating when the fingers wrap the object so that geometry supports it.

A friction-grip check for two opposing contact surfaces is:

$$m_{max} = \frac{2\,\mu\,F_{grip}}{S_f\,(g + a)}$$

where $F_{grip}$ is the normal force per contact, $\mu$ is the friction coefficient of the pad and object pair, $S_f$ is a safety factor, $g$ is gravitational acceleration, and $a$ is the peak vertical acceleration of the robot.

**Example**

A gripper holds a plastic housing with $F_{grip}=100$ N per contact, $\mu=0.6$, safety factor $S_f=2$, and peak upward acceleration $a=5$ m/s$^2$.

$$m_{max} = \frac{2\times0.6\times100}{2\times(9.81+5)} = \frac{120}{29.62} \approx 4.05 \text{ kg}$$

**Output**

About 4.0 kg is the maximum friction-grip payload under these assumptions. If the object is oily, so that $\mu$ falls to 0.2, the limit drops to about 1.35 kg. This is why the datasheet payload alone is not a sufficient check, and the friction coefficient of the actual pad and object pair is a required input. Direction of acceleration and off-centre loads reduce the margin further.

---

### Architecture 2: Multi-Motor Adaptive Hands

#### Principle

Some commercial hands combine underactuated fingers with a small number of additional actuators that select the grasp mode or spread the fingers. In a typical three-finger design, each finger closes adaptively while extra motors set finger spread to switch among basic, wide, pinch, and scissor-style grasp modes. Other designs use one motor per finger with a clutch or torque-switching element that locks proximal joints when contact occurs, enabling both adaptation and controlled force.

#### Characteristics

- Three to five actuators in total.
- Mode selection gives both precision pinch and power grasp on the same hand.
- Multiple contact points and a thumb-like opposing finger increase enveloping stability.
- More parts and wiring than a single-motor gripper, and higher cost.
- Software must select modes, so integration is more involved than open and close.

#### Trade-Off Summary

| Aspect | Single-Motor Linkage | Multi-Motor Adaptive Hand |
| --- | --- | --- |
| Grasp modes | Passive pinch or wrap | Selectable (spread, pinch, wide) |
| Cost and mass | Lower | Higher |
| Control | Simple | Mode and per-finger parameters |
| Object range | Wide | Wider, especially for odd shapes |
| Reliability | High | More failure points |

---

### Architecture 3: Tendon-Driven Adaptive Fingers

#### Principle

A tendon routed over pulleys or through guides pulls the phalanges closed while return springs open them. The tendon acts as a differential: joints move according to the ratio of moment arms and spring stiffness, and blocked joints let the tendon continue to close the remaining ones. The closing sequence is set by each joint's threshold:

$$r_i\,F_t > k_i\,\theta_i + \tau_{0,i}$$

where $r_i$ is the pulley radius, $F_t$ the tendon tension, $k_i$ the spring stiffness, $\theta_i$ the joint angle, and $\tau_{0,i}$ the spring preload.

#### Commercial Context

Tendon-driven adaptive fingers are found mainly in prosthetic hands, low-cost service-robot hands, and certain compact grippers. Tendon friction, stretch, and wear are the maintenance concerns. Sheathed routing adds friction losses that follow the capstan relation:

$$\frac{T_{high}}{T_{low}} = e^{\mu\phi}$$

with wrap angle $\phi$ and friction coefficient $\mu$.

| Strengths | Limits |
| --- | --- |
| Light, compact fingers with remotely located motors | Friction and tendon stretch reduce force accuracy |
| Smooth passive wrapping | Wear and re-tensioning in service |
| Easy to package many joints | Lower stiffness than rigid linkages |

---

### Architecture 4: Compliant Structure Fingers (Fin Ray Type)

#### Principle

A Fin Ray finger has two outer ribbons connected by inclined transverse ribs. A lateral load on one ribbon makes the finger bend toward the load, so it wraps around the object instead of being pushed away. The fingers are passive: any parallel jaw (pneumatic or electric) can drive them.

#### Commercial Context

Fin Ray-style fingers are sold as finger sets for parallel grippers and as integrated adaptive grippers, often 3D-printed in thermoplastic polyurethane or cast in polyurethane. They are widely used in food handling, packaging, and mixed-item pick-and-place.

| Strengths | Limits |
| --- | --- |
| Very simple, low cost, hygienic options | Moderate force, limited to lighter loads |
| Gentle, distributed contact | Precision positioning of held object is reduced |
| Easy to replace | Elastomer creep and fatigue set finger life |
| Works on existing jaw actuators | Stiffness fixed by geometry and material |

The rotational stiffness of a monolithic flexure hinge is approximately:

$$k_\theta \approx \frac{E\,w\,t^{3}}{12\,\ell}$$

with modulus $E$, width $w$, thickness $t$, and length $\ell$. The cubic dependence on thickness makes stiffness very sensitive to manufacturing tolerance, which is a source of unit-to-unit variation in printed fingers.

---

### Architecture 5: Soft Pneumatic Fingers

#### Principle

Elastomeric fingers with internal chambers bend when pressurized, conforming to the object. A single pneumatic supply drives multiple fingers. Commercial systems include a controller or valve manifold, replaceable finger modules (often food-grade), and a mounting interface.

#### Commercial Context

Soft pneumatic systems target delicate and irregular items such as produce, bakery, and packaged goods, and are often supplied as complete systems with washdown-rated options.

| Strengths | Limits |
| --- | --- |
| Very gentle conformal contact | Lower force and stiffness |
| Tolerance to placement error | Positional accuracy of held object is low |
| Food-safe materials available | Elastomer fatigue, puncture, and wear |
| Simple pneumatic control | Needs compressed air, pressure regulation |

The fingertip force scales with supply pressure and chamber area, but the relation is nonlinear because of elastomer behavior, so force is calibrated experimentally per finger design.

---

### Architecture 6: Jamming Grippers

#### Principle

A flexible membrane filled with granular material (or layered sheets) conforms around an object at atmospheric pressure. Vacuum extracted from the membrane makes the medium rigid, locking the shape and gripping the object through a combination of friction, geometric interlock, and suction at the seal.

| Strengths | Limits |
| --- | --- |
| Handles highly irregular objects with one actuation | Grip force relatively low unless the object is well enclosed |
| No finger design per object | Release can be slow, and membrane wear is a concern |
| Simple pneumatic circuit | Object size range limited by membrane size |

---

### Architecture 7: Hybrid Suction and Finger Grippers

Commercial piece-picking systems often combine a suction cup with fingers or a pinch element. Suction acquires objects with flat sealable faces, and the fingers stabilize or acquire objects on which suction is unreliable (porous, bagged, or irregular). These designs use one to a few actuators and rely on software choices between modes, often driven by vision.

The suction holding force for a cup of effective diameter $D$ and vacuum level $\Delta P$ is:

$$F_{suction} = \Delta P\,\frac{\pi D^{2}}{4}$$

A safety factor is applied for orientation and acceleration, and for the leak that occurs on non-ideal surfaces.

---

### Comparison of Architectures

| Attribute | Linkage Fingers | Multi-Motor Hand | Tendon | Fin Ray | Soft Pneumatic | Jamming | Hybrid Suction-Finger |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Force capacity | High | High | Medium | Low to medium | Low to medium | Low to medium | Medium |
| Shape adaptation | Good | Very good | Good | Good | Excellent | Excellent | Situational |
| Gentleness | Medium | Medium | Medium | High | Very high | High | Medium |
| Precision pinch | Good (parallel mode) | Very good | Fair | Fair | Poor | Poor | Fair |
| Control complexity | Low | Medium | Low | Very low | Low | Low | Medium to high |
| Cost | Medium | High | Low to medium | Low | Medium | Medium | High |
| Cycle life | High | Medium to high | Medium | Medium (elastomer) | Medium | Medium | Medium to high |
| Hygiene and washdown | Some models | Rarely | Rarely | Yes (with materials) | Yes | Possible | Depends |
| Air needed | No (electric) | No | No | Depends on jaw | Yes | Yes | Yes |

---

### Reading a Commercial Datasheet

| Datasheet Item | Meaning | Common Pitfall |
| --- | --- | --- |
| Stroke | Total jaw or finger opening range | Confirm whether the value is total or per finger |
| Grip force (range) | Force at the fingertips or at a reference point | The reference point may differ from the actual contact location on the finger |
| Payload (friction grip) | Rated mass with friction only | Assumes a specific friction coefficient and safety factor |
| Payload (form fit) | Rated mass with enveloping contact | Valid only when fingers wrap the object |
| Closing time or speed | Time to move through a defined stroke | Not including approach or force build-up |
| Repeatability | Position repeatability of the fingers | Does not equal object placement accuracy |
| Weight and center of gravity | Mass added to the robot | Counts against the robot's payload, together with the object |
| Moment ratings | Allowed static and dynamic moments at the flange | Long custom fingers increase moment |
| Ingress protection (IP) rating | Dust and water protection | Rating applies to the assembled unit with connectors fitted |
| Supply and communication | Voltage, current draw, fieldbus or serial | Peak current during closing can exceed nominal values |
| Operating temperature | Ambient range | Duty cycle may derate at high temperature |
| Cycle life | Rated number of cycles | Depends on load conditions and maintenance |

**Fingertip force versus reference force.** Many datasheets quote force at a specific distance from the finger base. If custom fingers move the contact point outward by a factor, the effective grip force at the contact drops roughly in inverse proportion to that moment-arm ratio for a torque-limited drive:

$$F_{contact} \approx F_{rated}\,\frac{d_{ref}}{d_{contact}}$$

**Example**

A gripper is rated at 100 N at a reference distance of 40 mm from the finger pivot. A custom fingertip places the contact at 90 mm.

$$F_{contact} \approx 100 \times \frac{40}{90} \approx 44 \text{ N}$$

**Output**

The usable grip force is about 44 N, less than half of the headline value. Long fingers, offset loads, and off-axis accelerations also add moment to the flange, so the moment ratings should be checked together with the grip force.

---

### Integration Considerations

| Area | Considerations |
| --- | --- |
| Mechanical | Flange pattern, dowel pins, interface plates, mass, center of gravity, tool changer compatibility |
| Electrical | Supply voltage, peak current, tool-flange power limits on collaborative robots, cable routing, connector types |
| Communication | Digital I/O, serial (for example RS-485), fieldbus (EtherCAT, PROFINET, EtherNet/IP), or IO-Link |
| Software | Vendor plugin, URCap-style packages, ROS drivers, or direct register access; verify current support for the robot brand |
| Pneumatic (where used) | Supply pressure, flow, filtration, valve manifold, tubing diameters |
| Safety | Force and speed limits for collaborative operation, part-drop behavior on power loss, pinch-point analysis of fingers and linkages |
| Environment | Washdown, dust, coolant, temperature, cleanroom particle generation |
| Maintenance | Finger replacement, lubrication, seal service, and firmware updates |

Regarding collaborative use: the gripper, the object, and the task together determine the hazard, so a risk assessment for the whole application is required rather than relying on a gripper being described as collaborative-ready. Standards and guidelines such as ISO 10218 and ISO/TS 15066 should be consulted at their current editions. [Unverified] The specific force and pressure limits that apply depend on the body region and the task and must be taken from the applicable standard.

---

### Selection Method

1. **Characterize the object set**: dimensions (min and max), mass, surface friction, fragility, temperature, and cleanliness needs.
2. **Determine the task profile**: cycle time, robot acceleration, orientation (vertical or side grasp), placement accuracy.
3. **Choose candidate architectures** from the comparison table using force, gentleness, and precision needs.
4. **Check stroke and force**: Confirm that the smallest and largest objects fit within the stroke (with custom fingers, if any), and that force at the contact point meets requirements.
5. **Check payload**: Apply the friction-grip formula with realistic friction and acceleration values. Use form-fit ratings only if enveloping is guaranteed.
6. **Check moments and robot payload budget**: Include gripper mass, fingers, and object.
7. **Verify integration**: Mounting, power, communication, software support.
8. **Check environment and lifetime**: IP rating, material compatibility, expected cycles, maintenance interval.
9. **Trial**: Run a representative object set, including worst cases, and record success rate, cycle time, and failure modes.
10. **Compute cost of ownership** over the intended service life.

```mermaid
flowchart TD
    A[Object set and task profile] --> B{Fragile or highly irregular objects?}
    B -- Yes --> C{Air available and washdown needed?}
    C -- Yes --> D[Soft pneumatic or jamming]
    C -- No --> E[Fin Ray or compliant fingers]
    B -- No --> F{Need both power and precision pinch?}
    F -- Yes --> G{Large budget and mode selection acceptable?}
    G -- Yes --> H[Multi-motor adaptive hand]
    G -- No --> I[Single-motor linkage gripper with parallel and wrap modes]
    F -- No --> J{Objects sealable by suction?}
    J -- Yes --> K[Suction or hybrid suction-finger]
    J -- No --> I
    D --> L[Check force, payload, moments, integration]
    E --> L
    H --> L
    I --> L
    K --> L
    L --> M[Trial on representative object set]
```

#### Selection Screening Script

```python
import numpy as np

def friction_payload(F_grip, mu, S_f, a, n_contacts=2, g=9.81):
    """Maximum friction-grip mass (kg). F_grip in N per contact."""
    return n_contacts * mu * F_grip / (S_f * (g + a))

def contact_force(F_rated, d_ref, d_contact):
    """Approximate grip force when the fingertip contact point moves."""
    return F_rated * d_ref / d_contact

def screen(candidates, obj):
    """candidates: list of dicts with stroke_mm, F_rated, d_ref, mu_pad, name.
       obj: dict with width_min, width_max, mass, d_contact, a, S_f."""
    results = []
    for c in candidates:
        fits = (c["stroke_mm"] >= obj["width_max"]) and (obj["width_min"] > 0)
        Fc = contact_force(c["F_rated"], c["d_ref"], obj["d_contact"])
        mu_eff = min(c["mu_pad"], obj.get("mu_obj", c["mu_pad"]))
        m_cap = friction_payload(Fc, mu_eff, obj["S_f"], obj["a"])
        ok = fits and (m_cap >= obj["mass"])
        results.append((c["name"], fits, round(Fc, 1), round(m_cap, 2), ok))
    return results

candidates = [
    {"name": "Linkage-A", "stroke_mm": 85,  "F_rated": 150, "d_ref": 40, "mu_pad": 0.7},
    {"name": "FinRay-B",  "stroke_mm": 100, "F_rated": 40,  "d_ref": 40, "mu_pad": 0.8},
]
obj = {"width_min": 30, "width_max": 80, "mass": 1.5,
       "d_contact": 60, "a": 4.0, "S_f": 2.0, "mu_obj": 0.5}

for r in screen(candidates, obj):
    print(r)  # (name, stroke_ok, contact_force_N, payload_kg, passes)
```

The script screens candidates against stroke and friction payload. It is a first filter only: it omits moments, dynamic effects, finger flexibility, and ejection risk, so physical trials remain necessary. Data values above are placeholders, to be replaced with datasheet values.

---

### Worked Selection Example

**Example**

A packaging cell handles rigid retail boxes and rounded bottles between 40 and 85 mm wide, mass up to 1.2 kg, with robot accelerations up to 4 m/s$^2$. Requirements: 0.5 s closing time, no dropped parts, moderate cost, 24 V collaborative-robot flange.

Reasoning:

1. The object set has mixed flat and round shapes and moderate mass, so an underactuated linkage gripper with encompassing and parallel modes is a natural candidate. A soft pneumatic gripper would be gentle but has less force margin for bottles, and requires an air supply.
2. Stroke of 85 mm covers the largest object with little margin, so a variant with a larger stroke is considered.
3. Friction check with $F_{contact}=60$ N, $\mu=0.5$, $S_f=2$, $a=4$ m/s$^2$: $m_{max}=2\times0.5\times60/(2\times13.81)\approx2.17$ kg, above 1.2 kg, so friction grip alone is adequate.
4. Payload plus gripper mass is checked against the robot payload rating, and moments are checked for offset picks.
5. A trial run on the full set, including slippery bottle surfaces (where $\mu$ may fall to 0.3, giving about 1.3 kg capacity), identifies whether textured pads are needed.

**Output**

An underactuated linkage gripper with a larger stroke and textured pads is the shortlisted choice. The slip margin on wet bottles is thin, which the trial should verify. Values are illustrative.

---

### Failure Modes and Maintenance

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Object drops during acceleration | Payload rating used without friction and acceleration check | Apply the friction-grip formula, use higher-friction pads, reduce acceleration |
| Object ejected during closing | First contact pushes a light or unsupported object | Slower closing, high-friction pads, palm or support surface |
| Grip force lower than expected | Long custom fingers, worn pads, current-based force drift | Recompute moment arm, replace pads, calibrate |
| Finger wear and elastomer fatigue | High cycle count, abrasion | Scheduled replacement, wear-resistant materials |
| Linkage backlash growth | Pin wear and contamination | Inspection, lubrication, sealed designs |
| Tendon stretch (tendon designs) | Long-term tension and wear | Re-tensioning, replacement |
| Supply-related faults | Undervoltage from peak current, air pressure loss | Verify supply headroom, add pressure switches and check valves |
| Communication faults | EMI, cable fatigue | Shielded, flex-rated cable, strain relief |
| Loss of grip on power failure | Non-self-locking drive without brake | Choose self-locking or brake-equipped models when the application requires it |

Routine maintenance includes cleaning, inspecting finger pads and linkages, verifying grip force with a calibrated sensor, checking cable condition, and applying firmware updates according to the manufacturer.

---

### Market and Product-Lifecycle Considerations

- Product lines are revised, renamed, or discontinued, so support horizon and spare parts availability should be checked at purchase.
- Vendor-specific software plugins may support only certain robot brands and versions.
- Third-party finger designs and printable fingers extend the usable object range but shift responsibility for safety and ratings to the integrator.
- Certification and compliance requirements (for example food-contact materials and washdown ratings) apply to the whole assembly, including custom fingers.
- Independent benchmarking of grasp performance across vendors is limited, so vendor performance claims should be verified with trials on the actual object set. [Inference] Datasheet figures typically reflect favorable test conditions.

**Conclusion**

Commercial adaptive grippers realize the same mechanical ideas found in the underactuation literature (linkage differentials, tendon differentials, compliant structures, soft fluidic bodies, and jamming) in packaged, supported products. Single-motor linkage grippers offer the strongest all-around balance of force, adaptation, and integration simplicity, multi-motor hands add grasp-mode flexibility at higher cost and complexity, compliant and soft grippers excel at gentle handling of delicate or irregular items with lower force, and hybrid suction-finger systems extend coverage in logistics. Selection should begin with the object set and task, use datasheet values with attention to reference points, friction assumptions, and moment limits, and end with physical trials. Since product specifications and lineups change, all figures and product claims should be confirmed against current manufacturer documentation.

**Related Topics**

- Underactuation principles and differential mechanisms
- Adaptive finger linkage design
- Passive compliance and shape adaptation
- Grasp stability and object envelopment
- Fin Ray and compliant-structure finger design
- Soft pneumatic gripper systems for food handling
- Suction and hybrid suction-finger piece-picking systems
- Tool changers and quick-change integration for adaptive grippers
- Collaborative-robot gripper safety and risk assessment
- Gripper benchmarking, object sets, and total cost of ownership
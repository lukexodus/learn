## Grippers: Mechanical, Vacuum, Soft, and Adaptive


### Overview

Grippers are the class of end-effector dedicated specifically to grasping and holding objects, distinguished from other end-of-arm tooling (dispensing, fastening, sensing tools) by their core function of establishing and releasing a physical grasp. This item provides a comparative technical treatment of the four dominant gripper families used in collaborative robotics — mechanical (rigid, actuated), vacuum, soft, and adaptive — covering their actuation principles, grasp physics, and suitability for human-adjacent operation.

### Mechanical (Rigid Jaw) Grippers

#### Actuation Principles

- **Parallel jaw grippers** move two (or more) rigid fingers along linear guides, typically driven by a lead screw, rack-and-pinion, or ball screw coupled to a servo or stepper motor; pneumatic parallel grippers use a piston-driven wedge or rack mechanism instead.
- **Angular/pivoting grippers** rotate fingers about a fixed pivot, often via a toggle-link or cam mechanism, producing a grasp force profile that varies with jaw angle rather than remaining constant across the stroke.
- Actuation force is transmitted through a mechanical transmission (lead screw pitch, lever arm ratio) that determines the relationship between motor torque and jaw force:

$$F_{jaw} = \frac{2\pi \cdot \tau_{motor} \cdot \eta}{p}$$

where $\tau_{motor}$ is motor output torque, $\eta$ is transmission efficiency, and $p$ is the lead screw pitch.

#### Key Points

- Mechanical grippers offer the highest positional repeatability and grasp force consistency of the four families, making them well suited to precision assembly and consistent-geometry part handling.
- Electric mechanical grippers used in collaborative contexts typically expose a configurable maximum force/current limit and a compliant motion profile (slower approach velocity, force-limited final closing) to satisfy PFL contact requirements at the fingertip.
- Rigid jaws inherently concentrate contact force over a small area; collaborative-rated mechanical grippers often add compliant fingertip pads or elastomeric overmolds specifically to increase contact area and reduce peak pressure, independent of the underlying rigid actuation.

### Vacuum Grippers

#### Actuation Principles

- A vacuum generator (venturi ejector or vacuum pump) creates a pressure differential between a suction cup's internal cavity and atmospheric pressure, and the resulting force holds the workpiece against the cup.
- Holding force is governed by:

$$F_{hold} = \Delta P \cdot A_{cup} \cdot n$$

where $\Delta P$ is the pressure differential, $A_{cup}$ is the effective sealed area of a single cup, and $n$ is the number of cups engaged.

- Cup material (silicone, nitrile, urethane) and bellows configuration (flat, single-bellows, multi-bellows) are selected based on surface conformity needs — bellows cups accommodate curved or angled surfaces at the cost of positional stiffness once engaged.

#### Key Points

- Vacuum grippers exert grasp force purely through suction pressure rather than mechanical pinching, which eliminates pinch-point hazards but introduces a distinct fail-safe requirement: loss of vacuum (power failure, air supply interruption, cup damage) results in immediate release rather than a locked grasp, so collaborative cells using vacuum EOAT for overhead handling must address dropped-object risk through redundant valving or physical catch features.
- Multi-zone vacuum arrays (independently valved cup groups) allow handling of porous or perforated materials (e.g., cardboard with holes) by isolating leaking zones, but each added zone increases system complexity and potential failure points.
- Vacuum grippers are generally limited to flat or gently curved, non-porous, clean surfaces; surface contamination (dust, oil) directly degrades achievable seal pressure and holding force.

### Soft (Compliant/Pneumatic) Grippers

#### Actuation Principles

- Soft grippers use elastomeric structures (silicone, TPU) that deform under internal pressurization (pneumatic soft actuators) or external tendon tension to conform around an object's geometry, rather than applying force through rigid contact surfaces.
- Common actuator topologies include **pneumatic networks (PneuNets)**, where asymmetric internal chambers cause a finger to curl under pressure, and **fiber-reinforced actuators**, where helical or axial fiber wrapping constrains expansion direction to produce bending or elongation motion.
- Grasp is typically achieved through **form closure** (the compliant structure wraps around the object's shape) rather than **force closure** (rigid jaws pinching at discrete contact points), meaning soft grippers can secure irregular or delicate geometries without precise pre-grasp positioning.

#### Key Points

- The inherent mechanical compliance of soft grippers provides passive force limiting at the point of contact — since the actuator itself deforms rather than transmitting full actuation force rigidly, peak contact pressure on a human hand or delicate object is naturally bounded by the material's stiffness, independent of any control-level force limiting.
- This passive compliance makes soft grippers a natural fit for direct HRC tasks (e.g., handing objects to or from a human) since failure modes tend toward gentle deformation rather than rigid pinching.
- Soft grippers generally sacrifice payload capacity and grasp precision relative to mechanical grippers; grasp force is fundamentally limited by achievable pneumatic pressure and the material's failure strain, constraining use to lighter payloads. [Inference: exact payload ceilings are highly design- and material-specific and not treated as a fixed figure here.]

### Adaptive (Underactuated) Grippers

#### Actuation Principles

- Adaptive grippers use **underactuation** — fewer actuators than degrees of freedom — typically implemented via tendon-driven linkages or differential mechanisms, so that a single motor input can produce a finger that first closes to contact the object, then automatically distributes force across multiple contact points (phalanges) as it continues closing, conforming to the object's shape without explicit shape-sensing or trajectory planning.
- A common implementation uses a four-bar or multi-bar linkage per finger with a compliant joint (spring-loaded or elastomeric) that yields once a proximal phalanx contacts an obstacle, allowing the distal phalanx to continue closing independently.

#### Key Points

- Adaptive grippers occupy a middle ground between rigid mechanical grippers and fully soft grippers: they retain a mechanical (often metal or rigid polymer) structure for durability and moderate payload capacity, while gaining shape-conforming behavior similar to soft grippers through underactuated kinematics rather than material compliance alone.
- Because grasp force distribution emerges automatically from the mechanism's kinematics rather than requiring precise force-controlled actuation per finger, adaptive grippers can achieve robust grasps on varied or unknown object geometries with simple open-loop closing commands.
- Underactuated linkages introduce more moving joints and wear points than a simple parallel jaw, which can increase maintenance requirements over high-cycle industrial duty cycles. [Inference: maintenance interval comparisons are design- and duty-cycle-specific.]

### Comparative Summary

| Property | Mechanical | Vacuum | Soft | Adaptive |
| --- | --- | --- | --- | --- |
| Grasp mechanism | Force closure (rigid) | Suction/pressure differential | Form closure (compliant) | Form closure (underactuated) |
| Positional repeatability | High | Moderate | Low–Moderate | Moderate |
| Payload capacity | High | Moderate–High (multi-cup) | Low–Moderate | Moderate |
| Inherent contact safety | Low (needs added compliance) | Moderate (no pinch, but drop risk) | High (passive compliance) | Moderate–High |
| Object geometry tolerance | Low (needs known geometry) | Low (needs flat/curved surface) | High | High |
| Typical failure mode | Pinch / crush | Sudden drop on vacuum loss | Tear / over-extension | Linkage wear / jam |

### Illustration: Grasp Mechanism Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Grasp Mechanism Comparison (svg_diagram)</text>

<text x="105" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Mechanical</text>

<rect x="60" y="90" width="16" height="70" fill="`#3b82f6`" transform="rotate(15 68 125)" />

<rect x="140" y="90" width="16" height="70" fill="`#3b82f6`" transform="rotate(-15 148 125)" />

<circle cx="105" cy="125" r="18" fill="`#10b981`" />

<path d="M 80 110 L 95 118" stroke="`#ef4444`" stroke-width="2" marker-end="url(#a4)" />

<path d="M 130 110 L 115 118" stroke="`#ef4444`" stroke-width="2" marker-end="url(#a4)" />

<text x="280" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Vacuum</text>

<rect x="255" y="70" width="50" height="20" fill="`#9ca3af`" />

<path d="M 260 90 Q 280 110 260 130 L 300 130 Q 280 110 300 90 Z" fill="`#f59e0b`" opacity="0.7" />

<rect x="255" y="130" width="50" height="12" fill="`#f59e0b`" />

<ellipse cx="280" cy="160" rx="40" ry="16" fill="`#10b981`" />

<path d="M 280 100 L 280 130" stroke="`#1f2937`" stroke-width="1" stroke-dasharray="2,2" />

<text x="280" y="180" text-anchor="middle" font-size="9" fill="black">suction seal</text>

<text x="455" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Soft (PneuNet)</text>

<path d="M 420 90 Q 400 110 410 140 Q 420 160 440 155 Q 460 148 465 120 Q 468 100 455 90 Z" fill="`#f472b6`" opacity="0.8" />

<circle cx="450" cy="150" r="18" fill="`#10b981`" />

<text x="450" y="185" text-anchor="middle" font-size="9" fill="black">conforms to shape</text>

<text x="620" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Adaptive</text>

<rect x="590" y="90" width="12" height="30" fill="`#6b7280`" transform="rotate(10 596 105)" />

<rect x="595" y="115" width="12" height="30" fill="`#6b7280`" transform="rotate(35 601 130)" />

<rect x="650" y="90" width="12" height="30" fill="`#6b7280`" transform="rotate(-10 656 105)" />

<rect x="645" y="115" width="12" height="30" fill="`#6b7280`" transform="rotate(-35 639 130)" />

<circle cx="623" cy="140" r="18" fill="`#10b981`" />

<text x="623" y="185" text-anchor="middle" font-size="9" fill="black">phalanges yield</text>

<text x="623" y="197" text-anchor="middle" font-size="9" fill="black">to contact</text>

<text x="350" y="250" text-anchor="middle" font-size="11" fill="`#374151`">Force closure (rigid pinch) ←──────────────→ Form closure (shape conforming)</text>

<line x1="90" y1="265" x2="610" y2="265" stroke="`#1f2937`" stroke-width="1" />

</svg>

### Gripper Selection Decision Flow

```mermaid
flowchart TD
    A[Characterize Object: Geometry, Fragility, Surface] --> B{Flat, Non-Porous Surface?}
    B -- Yes --> C{Overhead / Drop-Sensitive?}
    C -- Yes --> D[Vacuum with Redundant Valve / Catch Feature]
    C -- No --> E[Vacuum Gripper Suitable]
    B -- No --> F{Fragile or Irregular Geometry?}
    F -- Yes --> G{Direct Human Handoff Required?}
    G -- Yes --> H[Soft Gripper]
    G -- No --> I[Adaptive Underactuated Gripper]
    F -- No --> J{High Precision / High Payload Needed?}
    J -- Yes --> K[Mechanical Gripper + Compliant Fingertips]
    J -- No --> I
```

### Practical Example: Sizing a Vacuum Gripper for a Collaborative Cell

A collaborative cell must lift a flat cardboard box weighing 4 kg using suction cups, with a required safety factor of 4 (common practice to account for acceleration loads and imperfect seals), and available vacuum pressure differential of 60 kPa.

Required holding force:

$$F_{required} = m \cdot g \cdot SF = 4\,\text{kg} \times 9.81\,\text{m/s}^2 \times 4 \approx 157\,\text{N}$$

Required total cup area:

$$A_{total} = \frac{F_{required}}{\Delta P} = \frac{157\ \text{N}}{60{,}000\ \text{Pa}} \approx 0.00262\ \text{m}^2 = 26.2\ \text{cm}^2$$

For circular cups of 4 cm diameter ($A_{cup} = \pi r^2 \approx 12.6\ \text{cm}^2$ each), at least 3 cups would be needed to exceed the required total area with margin, though final cup count and layout should also account for torque loading from the box's center of mass relative to the cup pattern. [Inference: this calculation uses ideal sealed-area assumptions; real-world seal efficiency, surface texture, and cup wear reduce effective holding force below this theoretical value.]

### Trade-offs and Constraints

**Key Points**

- **Precision vs. compliance:** Mechanical grippers give the best repeatability but require the most precise pre-grasp positioning and pose the highest pinch risk without added compliance features.
- **Versatility vs. payload:** Soft and adaptive grippers handle a wider range of unknown geometries but generally at lower payload ceilings than rigid mechanical designs.
- **Fail-safe behavior varies by type:** Vacuum grippers fail by dropping the object; mechanical grippers can fail by either dropping (motor/power loss with no brake) or over-gripping (stuck closing command); this must inform hazard analysis independent of PFL force limiting.
- **Integration complexity:** Vacuum systems require pneumatic/vacuum supply infrastructure at the cell level, while soft pneumatic grippers similarly require compressed air or a dedicated pump, adding infrastructure not needed by purely electric mechanical or adaptive grippers.

### Related Topics / Next Steps

- End-of-Arm Tooling for Collaborative Tasks (broader EOAT safety context)
- Soft Robotics Actuation Principles (PneuNets, Fiber-Reinforced Actuators)
- Underactuated Grasping Mechanisms and Tendon-Driven Linkages
- Force/Torque Sensing at the Wrist for Grasp Verification
- Vacuum System Design: Venturi Ejectors vs. Electric Vacuum Pumps
- Grasp Planning Algorithms for Unknown Object Geometries
- ISO/TS 15066 Pinch Point and Contact Pressure Requirements for EOAT
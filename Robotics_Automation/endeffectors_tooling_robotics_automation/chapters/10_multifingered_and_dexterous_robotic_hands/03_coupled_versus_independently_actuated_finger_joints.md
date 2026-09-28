## Coupled versus Independently Actuated Finger Joints


### Overview

This item isolates and formalizes a distinction that has run through both preceding items in this chapter — kinematic architecture selection and specific tendon/linkage mechanism design — into its own explicit design axis: for any given joint in a multi-fingered hand, is its motion **coupled** (mechanically linked to another joint's motion, moving in a fixed or contact-dependent relationship to it) or **independent** (driven by its own dedicated actuator with a control system capable of commanding it to any position regardless of other joints' states)? This is a joint-level (not whole-finger or whole-hand-level) design decision, meaning a single hand — or even a single finger — can mix coupled and independent joints deliberately, and doing so is a common practical strategy rather than an edge case.

### Key Points — Defining the Distinction

- **Coupled joints** move according to a mechanism-determined relationship (tendon-pulley ratio, linkage geometry, or a direct mechanical link such as a shared shaft) — their relative motion is fixed by hardware design, not by independent commands, though the relationship can be contact-dependent (as in the underactuated tendon mechanisms) rather than strictly fixed-ratio at all times.
- **Independent joints** each have a dedicated actuator and can be commanded to any achievable angle without reference to any other joint's position, at the cost of one additional actuator (and typically one additional sensor and control channel) per independent joint.
- **Coupling is a spectrum, not a binary**: a joint pair can be rigidly coupled (fixed ratio at all times, as in a simple gear or rigid linkage), tension-coupled with contact-dependent redistribution (as in series tendon-pulley underactuation), or loosely/elastically coupled (spring-coupled joints that move together under low load but decouple under higher differential load) — the specific coupling type determines how much of each joint's individual behavior can still be influenced by external conditions (contact, load) versus being strictly fixed by geometry.
- **This is the same underactuation-versus-full-actuation trade-off, generalized to joint-pair granularity**: whole-finger underactuation (covered in the previous item) is the case where every joint within a finger is coupled to a single actuator; the present distinction generalizes this down to the level of asking the question independently for every joint pair in the hand, which is what enables the hybrid architectures already introduced (e.g., fully-actuated thumb and index, underactuated remaining fingers) and extends it further to within-finger mixed coupling.

### Design Rationale for Each Choice, Per Joint

**Key Points — When to Choose Coupling:**

- **Joint pairs where independent control provides little functional benefit**: the PIP-to-DIP relationship in many human-inspired fingers is often coupled (a fixed or near-fixed ratio, mimicking the human finger's own PIP-DIP coupling via the flexor digitorum profundus tendon, which similarly drives both joints), since most grasp types do not require independently commanding these two joints to unrelated angles — coupling here saves an actuator with minimal functional loss.
- **Joint pairs central to adaptive grasping**: as established in the underactuated-mechanism item, coupling (specifically tension-coupling with contact-dependent redistribution, rather than rigid fixed-ratio coupling) is deliberately chosen where passive shape adaptation to unknown object geometry is the priority, since independent control would require real-time contact sensing and control logic to achieve the same adaptive behavior that coupling provides for free through mechanism design.
- **Cost, mass, and packaging constraints**: every independent joint adds an actuator, typically a position/force sensor, and a control channel; coupling reduces this count directly, which is often the dominant practical driver in cost- or mass-constrained applications (prosthetics, low-cost research hands) even where some independent-control capability would be functionally desirable.

**Key Points — When to Choose Independent Actuation:**

- **Joint pairs central to precision grasping**: as established at the kinematic-architecture level, the thumb-index fingertip relationship is the most common candidate for independent actuation, since precision pinch grasping requires commanding a specific relative fingertip position between these two digits that is generally incompatible with a fixed or purely contact-dependent coupling relationship.
- **Joints requiring specific held postures independent of contact state**: any task requiring a joint to hold a commanded angle regardless of whether contact has occurred elsewhere in the finger (e.g., holding the MCP joint at a fixed splay angle while the PIP/DIP joints separately curl around an object) requires independent actuation of that joint, since coupled mechanisms by design do not support this kind of contact-independent, per-joint command.
- **Applications requiring precise, repeatable in-hand manipulation**: tasks involving deliberately repositioning an object within the hand after initial grasp (in-hand manipulation, covered as its own topic) generally require independent control of enough joints to execute the specific finger-gaiting or rolling motions such manipulation demands, which fixed or contact-dependent coupling cannot provide.

### Comparative Framework

| Design factor | Coupled joint | Independently actuated joint |
| --- | --- | --- |
| Actuator/sensor count | Shared across coupled joints (lower) | One per joint (higher) |
| Passive adaptive grasping | Excellent (automatic, no sensing needed) | Requires active sensing + control to replicate |
| Precise, contact-independent posture control | Not achievable | Achievable |
| Precision pinch / in-hand manipulation suitability | Poor | Good |
| Mechanical complexity (routing, linkage precision) | Present but often lower actuator-side complexity | Lower mechanism complexity, higher actuator/control-side complexity |
| Typical application | Power-grasp-oriented fingers, cost/mass-constrained hands | Thumb-index precision pair, dexterous manipulation joints |

### A Formal View: Degrees of Freedom versus Degrees of Actuation

The distinction can be stated compactly using the terminology introduced with underactuation: a hand (or finger) has a certain number of kinematic **degrees of freedom (DOF)** — the number of independent ways its joints can move — and a certain, generally smaller or equal, number of **degrees of actuation (DOA)** — the number of independently controllable actuator inputs. Every joint coupling decision in the hand is, in aggregate, the specific choice of how the gap between total DOF and total DOA is distributed across the hand's joints:

$$DOA \leq DOF$$

with equality only in a fully independently-actuated design. The practical hand-design question this item addresses is not simply "what is the aggregate DOA/DOF ratio" (a whole-hand-level question already touched on in the architecture item) but "for this *specific* joint or joint pair, does the target application's grasp/manipulation requirement justify allocating one of the limited DOA budget to it independently, or can it be satisfactorily served by coupling to a neighboring joint's actuation?" — a joint-by-joint budget allocation exercise rather than a single global ratio decision.

### Design and Application Constraints

- **Coupling choice is difficult to change post-fabrication**: because coupling is typically realized through fixed hardware (pulley radii, tendon routing paths, linkage geometry, gear ratios), changing which joints are coupled versus independent generally requires a mechanical redesign rather than a control-software change — making this a decision that should be validated against the full target grasp/manipulation task set early in the design process, in contrast to control-parameter decisions that can be more readily adjusted after fabrication.
- **Partial/elastic coupling adds tunable middle ground at increased mechanism complexity**: spring-coupled or elastically-coupled joint designs can provide behavior intermediate between rigid coupling and full independence (moving together under light load, decoupling under higher differential load), but require additional design and characterization effort (spring constant selection, load-transition point tuning) beyond either pure alternative.
- **Sensing burden shifts with the coupling decision**: coupled joints generally require little or no individual position sensing (their state is inferable from the shared actuator's state and the known coupling relationship, at least outside contact-dependent redistribution events), while independent joints typically require dedicated per-joint sensing to support closed-loop control — meaning the coupling decision has direct downstream consequences for the hand's sensing architecture, not just its actuation architecture.

### Example

A dexterous manipulation research hand must support both passive power grasping of everyday objects and precise in-hand reorientation of a small tool (e.g., rotating a screwdriver within the grasp to align it with a screw), a combination of requirements that a purely underactuated hand cannot satisfy (no independent joint control for reorientation) and that a fully independently-actuated hand can satisfy but only at high actuator count and cost.

The design allocates independent actuation specifically to the thumb's CMC and MCP joints and the index finger's MCP and PIP joints — the joint set primarily responsible for precision pinch positioning and small in-hand reorientation motions — while coupling each of these two digits' remaining distal joint (DIP) via a fixed-ratio linkage to its neighboring PIP joint, and fully underactuating the middle, ring, and little fingers via series tendon-pulley mechanisms for passive power-grasp support. This distributes the hand's limited actuator/DOA budget toward the specific joints where the target task (in-hand tool reorientation) requires independent control, while accepting coupling elsewhere where the task set (power grasping with the remaining fingers) does not require it.

### Diagram: Joint-by-Joint Coupling Allocation Decision (svg_diagram)

```mermaid
flowchart TD
    A[For each joint or joint pair in the hand] --> B{Does target task require independent, contact-free posture control at this joint?}
    B -->|Yes - e.g. precision pinch, in-hand manipulation| C[Allocate independent actuation + dedicated sensing]
    B -->|No - passive adaptive grasp sufficient| D{Is passive contact-dependent adaptation desired?}
    D -->|Yes| E[Tendon-pulley or compliant-linkage coupling]
    D -->|No, fixed relationship acceptable| F[Rigid fixed-ratio coupling - e.g. linkage or gear]
    C --> G[Aggregate DOA allocated across hand]
    E --> G
    F --> G
    G --> H{DOA budget - cost, mass, control complexity - satisfied?}
    H -->|No, over budget| B
    H -->|Yes| I[Finalize joint coupling architecture]
```

### Related Topics

- Degrees of freedom versus degrees of actuation formalism in robotic hand design
- Spring-coupled and elastically-decoupling joint mechanism design
- In-hand manipulation and finger-gaiting control strategies requiring independent joints
- Sensing architecture implications of coupled versus independent joint design
- Human finger PIP-DIP tendon coupling (flexor digitorum profundus) as a biological reference
- Cost/mass-constrained prosthetic hand design trade-offs in actuator allocation
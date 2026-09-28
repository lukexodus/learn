## Reference Terminology and Classification Standards

### Overview

This reference consolidates the formal terminology, definitions, and applicable standards governing end-effector and end-of-arm tooling (EOAT) classification, synthesizing the vocabulary introduced across the preceding taxonomy sections into a single normative glossary and standards map. Consistent terminology matters practically: procurement specifications, safety documentation, and cross-vendor integration all depend on unambiguous shared definitions rather than each engineer's informal usage.

### Core Terminology Glossary

| Term | Definition |
| --- | --- |
| **End-effector** | The terminal device attached to a manipulator's wrist that physically interacts with the task environment (grasping, processing, sensing) |
| **End-of-arm tooling (EOAT)** | The end-effector plus its full interface stack: quick-change couplers, compliance devices, sensors, and utility routing |
| **Tool center point (TCP)** | The reference frame at the tool's functional tip against which robot motion commands are resolved, related to the flange frame by a calibrated offset transform |
| **Prehension** | The general act of seizing or grasping an object |
| **Force closure** | A grasp stability condition in which contact forces and friction cones can resist arbitrary disturbance wrenches up to the design payload |
| **Form closure** | A grasp stability condition in which geometric arrangement of contacts mechanically prevents object motion, independent of friction |
| **Prehensile** | Functional category: establishes a sustained, stable grasp in which the object moves rigidly with the tool |
| **Non-prehensile** | Functional category: manipulates an object via transient contact (pushing, tipping, rolling) without a sustained grasp |
| **Remote center compliance (RCC)** | A passive compliant device enabling controlled elastic deflection about a virtual pivot point, used to absorb misalignment during insertion tasks |
| **Automatic tool changer (ATC)** | A master/tool-side coupler pair enabling a manipulator to physically decouple from one end-effector and couple to another without manual intervention |

### Classification Axes Summary

The preceding chapter material established five largely independent classification axes for end-effectors; this section names each formally for reference consistency:

```mermaid
flowchart TD
    A[End-Effector Classification Axes (svg_diagram)] --> B[Actuation Principle]
    A --> C[Functional Grasp Type]
    A --> D[Structural Stiffness]
    A --> E[Contact Mode]
    A --> F[Flexibility / Power-Sensing]
    B --> B1[Impactive, Ingressive, Astrictive, Contigutive]
    C --> C1[Prehensile vs Non-Prehensile]
    D --> D1[Rigid, Compliant, Soft]
    E --> E1[Contact vs Contactless]
    F --> F1[Dedicated/General-Purpose/Adaptive; Passive/Active/Sensorized]
```

- **Actuation principle** — impactive, ingressive, astrictive, contigutive (physics of force transmission to the object)
- **Functional grasp type** — prehensile versus non-prehensile (sustained grasp versus transient contact)
- **Structural stiffness** — rigid, compliant, soft (where and how mechanical give is distributed)
- **Contact mode** — contact versus contactless (whether a load-bearing element touches the object surface)
- **Flexibility and power/sensing architecture** — dedicated/general-purpose/adaptive (object-range coverage) and passive/active/sensorized (power source and control sophistication)

**[Inference]** these five axes are largely independent in principle — a single real-world gripper is typically describable by selecting one point on each axis simultaneously (e.g., "impactive, prehensile, rigid, contact-based, active") — though not every combination is equally common or practical; some combinations (e.g., ingressive plus contactless) are essentially mutually exclusive by definition, since ingressive prehension specifically requires physical penetration.

### Applicable Standards

**Mechanical interface standards:**

- **ISO 9409-1** — Manipulating industrial robots: mechanical interfaces, Part 1: Plates (circular flange with spigot register)
- **ISO 9409-2** — Manipulating industrial robots: mechanical interfaces, Part 2: Shafts (bolt-hole pattern variant)

**Safety standards relevant to end-effector design and application:**

- **ISO 10218-1 / ISO 10218-2** — Robots and robotic devices: safety requirements for industrial robots (Part 1: robots; Part 2: robot systems and integration), governing overall safety requirements that extend to end-effector hazard analysis
- **ISO/TS 15066** — Robots and robotic devices: collaborative robots, providing force/pressure limit guidance directly relevant to end-effector design when the tool operates in a shared human workspace
- **ANSI/RIA R15.06** — American national standard for industrial robots and robot systems safety requirements, the U.S. counterpart referencing end-effector hazard analysis obligations

**Sector-specific and material compliance standards (where applicable):**

- **FDA / EC 1935/2004** — food-contact material compliance, relevant to food and beverage sector end-effector material selection as discussed in the industries overview
- **USP Class VI** (or regional equivalents) — biocompatibility/material compliance standard commonly referenced for pharmaceutical and medical-sector end-effector materials
- **IP69K** — ingress protection rating for washdown-resistant construction, relevant to food/beverage and pharmaceutical sector tooling

**[Unverified]** the specific edition/revision status of any standard listed above should be confirmed against the current publication before being cited in a formal specification or compliance document, since standards are periodically revised and this reference reflects general awareness of the standard's scope and title rather than a verified current-edition citation.

### Terminology Notes and Common Ambiguities

**"Gripper" versus "end-effector":** in casual industry usage, "gripper" is frequently used interchangeably with "end-effector," but formally a gripper is specifically a *prehensile* end-effector — a process tool such as a welding torch or dispensing nozzle is an end-effector but is not, in the strict sense, a gripper, since it does not grasp.

**"EOAT" scope creep:** as established in the foundational definition-and-scope material, "EOAT" formally includes the tool-changer coupler, utility routing, and compliance devices alongside the end-effector itself — informal usage sometimes conflates "EOAT" with "end-effector" alone, omitting this broader interface-stack scope, which can cause ambiguity in procurement specifications or BOM classification if not clarified.

**"Smart gripper" as a marketing term:** vendors frequently use "smart gripper" to describe any sensorized/active tooling, without necessarily distinguishing degrees of onboard local control logic versus simple sensor pass-through to the main robot controller — **[Inference]** when precision matters (e.g., in a technical specification), it is preferable to describe the specific sensing and control architecture present (grip-force feedback, embedded local processor, fieldbus diagnostics reporting) rather than relying on the "smart" label alone, since its usage is not standardized across vendors.

### Cross-Reference Table: Terms to Governing Concept

| Term Encountered | Governing Concept/Section |
| --- | --- |
| TCP offset, $T_{flange}^{tool}$ | Tool center point definition and calibration |
| Force closure, $F_c \geq mg/2\mu$ | Impactive prehension physics |
| $\Delta P \cdot A \cdot S$ | Astrictive (vacuum) prehension physics |
| RCC, virtual pivot/remote center | Compliant end-effector category |
| Form closure vs. force closure | Prehensile grasp stability |
| ISO 9409-1 / -2 | Wrist flange mechanical interfacing |
| ISO/TS 15066 | Force/pressure limits for collaborative EOAT |

### Illustrative Example

A procurement specification for a new gripper states only "smart adaptive gripper, ISO 9409-1 compatible." Applying the terminology and classification framework above, a rigorous specification would instead state the actuation principle (e.g., impactive, servo-electric), the functional/grasp category (prehensile), the stiffness category (rigid jaws with compliant finger pads), the sensing architecture (integrated force sensing with local grip-force regulation, reporting via a named fieldbus protocol), the flexibility category (general-purpose across a stated part dimension range, or adaptive with stated sensing basis), and the exact mechanical interface standard and size code (ISO 9409-1 Type 50) — replacing informal marketing terminology with the specific, unambiguous classification vocabulary established across this taxonomy.

**Key Points**

- End-effector, EOAT, TCP, prehension, force closure, and form closure are foundational terms with specific formal definitions that differ from their sometimes looser colloquial usage
- Five largely independent classification axes — actuation principle, functional grasp type, structural stiffness, contact mode, and flexibility/power-sensing architecture — together specify a given end-effector's full classification profile
- ISO 9409-1/-2 govern mechanical interfacing; ISO 10218 and ISO/TS 15066 govern safety requirements relevant to end-effector design and application; sector-specific standards (FDA/EC 1935, USP Class VI, IP69K) govern material and hygiene compliance in specific industries
- Informal terms like "gripper" (strictly, a prehensile end-effector) and "smart gripper" (an unstandardized marketing term) benefit from being replaced with precise classification-axis terminology in formal specifications

**Related Topics**

- ISO 10218 industrial robot safety requirements in full
- Formal procurement specification templates for end-effector and EOAT sourcing
- Cross-vendor terminology mapping for tool-changer and gripper catalog comparison
- Standards revision tracking and compliance documentation practices
- BOM (bill of materials) classification conventions for EOAT versus manipulator components
- Industry-specific compliance certification processes (FDA, USP, IP rating verification)
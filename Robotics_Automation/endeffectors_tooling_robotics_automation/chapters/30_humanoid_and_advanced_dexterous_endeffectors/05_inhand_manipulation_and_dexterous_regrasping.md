## In-Hand Manipulation and Dexterous Re-Grasping


### Overview

In-hand manipulation and dexterous re-grasping refers to the capability of a robotic hand to reposition, reorient, or adjust its grip on an already-grasped object without releasing it entirely and without relying on external surfaces or a second manipulator for support. This includes rotating an object to a more favorable orientation, sliding fingers along an object's surface to shift the grip point, and transitioning between different grasp types (such as from a power grasp to a precision grasp) entirely through coordinated finger motion — capabilities that extend well beyond the initial grasp-acquisition problem addressed by grasp planning and represent one of the more mechanically and algorithmically demanding aspects of dexterous manipulation.

### Key Points

- **Distinction from grasp acquisition**: Grasp planning and execution address how to initially pick up an object from a starting configuration; in-hand manipulation addresses what happens *after* the object is already held, when the task requires a different orientation, position, or grasp type than the one initially achieved.
- **Three primary manipulation strategies**: Finger gaiting (sequentially releasing and re-establishing contact with individual fingers while others maintain hold), rolling contact (fingers rolling along the object surface while maintaining continuous contact), and controlled sliding (deliberately allowing partial slip at a contact point to reposition the object while other contacts prevent complete loss of grip).
- **Heavy dependence on tactile and proprioceptive sensing**: Because in-hand manipulation involves continuously changing contact conditions by design (unlike a static grasp), reliable execution depends heavily on the whole-hand tactile sensing and proprioceptive joint feedback capabilities discussed elsewhere, arguably more so than any other dexterous manipulation task.
- **Underactuation trade-off resurfaces here**: Hands with highly underactuated, tendon-coupled finger designs that excel at passive conformance for initial grasping often face greater difficulty performing controlled in-hand manipulation, since the coupled joint motion that provides passive grasp adaptability can limit the independent finger control needed for precise repositioning maneuvers.

### Manipulation Strategy Taxonomy

**Finger gaiting**: Analogous to how a walking gait sequentially lifts and replants individual feet while others maintain ground contact, finger gaiting sequentially releases one finger's contact with the object, repositions it to a new contact point, and re-establishes contact — all while the remaining fingers maintain sufficient grip to prevent the object from falling or significantly shifting during the maneuver. This strategy is particularly relevant for larger reorientation changes that cannot be achieved through continuous rolling or sliding alone.

**Rolling contact manipulation**: Fingers maintain continuous surface contact with the object while rolling along its surface, gradually changing the object's orientation relative to the hand without ever fully breaking contact at any point. This generally requires less abrupt force transitions than finger gaiting but is more limited in the total range of reorientation achievable in a single continuous motion, and depends on the object surface having suitable geometry (generally smoother, more continuously curved surfaces are more amenable to rolling than sharply faceted objects).

**Controlled sliding**: Deliberately permitting a degree of slip at one or more contact points — for example, allowing an object to slide slightly within the grip to shift its position relative to the hand — while other contact points maintain sufficient grip to prevent the object from being fully dropped. This strategy requires particularly precise force control and reliable slip detection, since the boundary between controlled, useful sliding and uncontrolled, unwanted slip leading to a dropped object can be narrow and object-dependent.

```mermaid
flowchart TD
    A[Object Already Grasped] --> B{Reorientation/Regrasp Needed}
    B --> C{Manipulation Strategy Selection}
    C -->|Large reorientation| D[Finger Gaiting: Sequential Release/Reposition]
    C -->|Moderate, continuous reorientation| E[Rolling Contact: Continuous Surface Contact]
    C -->|Small positional shift| F[Controlled Sliding: Partial Slip at Selected Contacts]
    D --> G[Tactile/Proprioceptive Monitoring Throughout]
    E --> G
    F --> G
    G --> H{Grasp Stability Maintained?}
    H -->|Yes| I[Continue/Complete Manipulation]
    H -->|No, Instability Detected| J[Abort or Corrective Adjustment]
```

### Force and Contact Constraints During Manipulation

In-hand manipulation must satisfy force-closure or form-closure conditions throughout the maneuver to avoid dropping the object — meaning the combination of contact forces from all fingers currently engaged must be sufficient to resist gravity and any other external disturbance forces at every point during the motion, not merely at the initial and final grasp configurations.

- **Force-closure maintenance during finger gaiting**: While one finger is disengaged and repositioning, the remaining fingers must independently provide adequate grip force and geometric constraint to maintain force closure, meaning finger gaiting sequences must be carefully planned so that no intermediate configuration during the sequence leaves the object under-constrained.
- **Friction cone considerations**: The maximum tangential (shear) force a contact point can sustain before slipping is bounded by the product of the normal force and the coefficient of friction between the finger surface and object material (informally, the "friction cone" constraint), meaning controlled sliding strategies must operate within this constraint at the contacts intended to remain fixed while permitting it to be exceeded, deliberately, at the contact intended to slide.

$$F_{tangential} \leq \mu F_{normal}$$

Where $F_{tangential}$ is the tangential (shear) force at a contact point, $F_{normal}$ is the normal force at that same point, and $\mu$ is the coefficient of friction between the finger surface material and the object surface. [Inference] Because $\mu$ depends on the specific material pairing and surface condition (which can vary with contamination, wear, or moisture), reliable in-hand manipulation control generally benefits from either directly estimating $\mu$ for the specific object being handled or maintaining a conservative safety margin relative to an assumed or measured value, rather than relying on a single fixed friction coefficient assumption across all objects and conditions.

### Sensing Requirements for Reliable Execution

In-hand manipulation's dependence on continuously changing, intentionally uncertain contact conditions makes it particularly demanding on sensing infrastructure:

- **Real-time slip detection**: Distinguishing between intended controlled sliding at a designated contact point and unintended slip at a contact meant to remain fixed requires reliable, spatially localized slip detection across multiple simultaneous contact points — a capability directly dependent on the whole-hand tactile sensing infrastructure and its shear-force and vibration-sensing elements.
- **Contact force distribution monitoring**: Verifying that force-closure conditions remain satisfied throughout a manipulation sequence requires ongoing awareness of the force distribution across all active contact points, not just confirmation that contact exists.
- **Proprioceptive joint feedback**: Accurate knowledge of each finger joint's current position (and, where available, torque) supports both the execution of the planned manipulation trajectory and the detection of unexpected deviations that might indicate the object has shifted unexpectedly relative to the planned motion.

### Object Model Dependence

Effective in-hand manipulation generally depends on some degree of knowledge or estimation of the object's physical properties, distinguishing it from simpler grasp-and-transport tasks that can sometimes succeed with looser object model assumptions:

| Object Property | Relevance to In-Hand Manipulation |
| --- | --- |
| Geometry/shape | Determines feasible rolling contact paths and finger gaiting sequence planning |
| Mass and center of mass | Affects the force-closure requirements throughout the manipulation and the disturbance forces that must be resisted |
| Surface friction characteristics | Directly bounds the achievable controlled sliding behavior and the risk of unintended slip |
| Surface compliance/rigidity | Rigid objects behave more predictably under contact force than compliant or deformable objects, which can shift shape during the manipulation itself |

[Inference] Because precise a priori knowledge of these object properties is not always available, particularly for previously unencountered objects, many practical in-hand manipulation approaches incorporate some degree of online estimation or adaptive control that adjusts behavior based on sensed contact response during the manipulation itself, rather than relying entirely on a pre-specified object model — though the sophistication and reliability of this online adaptation varies considerably across different implementations and remains an active area of development.

### Applications and Motivating Use Cases

- **Tool re-orientation for use**: Repositioning a grasped tool (such as adjusting a screwdriver's grip from a transport-oriented power grasp to a task-oriented precision grasp) without setting it down and re-grasping from scratch, which can be significantly faster and more practical than a release-and-regrasp sequence, particularly in confined workspaces where setting an object down is inconvenient or impossible.
- **Assembly task grip adjustment**: Shifting grip position on a component partway through an assembly sequence, where the grasp orientation needed for initial pickup differs from the orientation needed for insertion or placement.
- **Recovery from suboptimal initial grasps**: Correcting an initially imperfect or suboptimal grasp (perhaps necessitated by constrained approach angles during initial pickup) into a more stable or task-appropriate configuration without a full release-and-regrasp cycle.

### Common Pitfalls

- **Planning manipulation sequences without continuous force-closure verification**, assuming a planned finger gaiting or rolling sequence remains stable throughout without accounting for intermediate configurations where fewer active contacts may leave the object under-constrained.
- **Assuming a fixed, known friction coefficient across all objects and conditions**, when actual friction characteristics vary by object material, surface condition, and contamination, potentially causing controlled sliding strategies to behave unpredictably when applied to an object with different frictional properties than assumed.
- **Underestimating sensing latency requirements for slip-dependent strategies**, where controlled sliding and gaiting sequences that depend on rapid slip detection and correction can fail if the tactile sensing and control loop cannot respond quickly enough to prevent an intended controlled slip from becoming an uncontrolled drop.
- **Applying in-hand manipulation strategies uniformly regardless of hand actuation architecture**, attempting finger-gaiting sequences requiring independent joint control on a highly underactuated hand design whose coupled joint motion may not support the necessary degree of independent finger repositioning.
- **Neglecting object property estimation for novel objects**, applying manipulation strategies tuned for previously encountered object geometries or friction characteristics directly to new objects without any online adaptation, risking manipulation failure when the new object's properties diverge meaningfully from prior assumptions.

### Related Topics

- Embedded tactile skin for whole-hand sensing
- Grasp taxonomy and grasp planning algorithms
- Tendon-driven versus linkage-driven humanoid hand architectures
- Force/torque sensing integration for adaptive grip control
- Imitation learning and learning-from-demonstration methods for robotic manipulation
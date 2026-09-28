## Granular and Layer Jamming Universal Gripper Mechanisms


### Physical Principle

Jamming grippers generate holding force through a phase-change-like stiffness transition rather than through bending, expansion, or a surface force field. A flexible membrane enclosing either a granular medium (coffee grounds, small beads, ground rice — the classic and widely cited demonstration medium — or engineered granular fill) or a stack of thin overlapping sheets/layers is pressed against an object while in a soft, conformable, low-friction internal state. The membrane and its contents deform around the object's specific geometry, achieving intimate, shape-matched contact regardless of the object's irregularity. A vacuum is then drawn on the interior, evacuating air (or interstitial gas) from between the granules or layers. This removes the lubricating gas gap, forcing the granules into direct frictional contact with one another (granular jamming) or forcing the stacked layers into direct frictional contact against each other (layer jamming), dramatically increasing the internal medium's effective stiffness and shear resistance — the aggregate transitions from a fluid-like, freely-conforming state to a rigid, solid-like state that mechanically locks around the object's contours.

This is the defining conceptual distinction from every pressure/vacuum-based gripper elsewhere in this domain: **the vacuum in a jamming gripper is not the primary lifting force** (as it is in a conventional vacuum cup); it is a *stiffening trigger* that locks a passively-conforming shape into a rigid grasp, after which lifting force is provided by mechanical interlock and friction against the object's now-encased geometry, not by a pressure differential acting directly on the object's surface.

### Key Points

- **Universal, shape-agnostic gripping**: because the medium conforms to essentially any object geometry before jamming, a single jamming gripper can grasp objects varying widely in shape, size, and surface texture without gripper reconfiguration or part-specific tooling — a capability not shared by rigid parallel-jaw grippers (fixed grasp geometry) or by most other principles in this chapter, which each favor a comparatively narrow class of object shapes.
- **Two-phase operating cycle**: (1) soft/conforming phase — membrane pressed onto object with interior at or near ambient pressure, granules/layers free to flow and match contours; (2) jammed/rigid phase — vacuum drawn, medium locks, grasp becomes rigid and load-bearing. Release simply reverses phase 2 by venting the vacuum, returning the medium to its free-flowing state and dropping the object.
- **Granular jamming favors complex 3D contours**; the granular medium can flow around protrusions, concavities, and irregular surfaces in three dimensions, making it well suited to organic or highly irregular object shapes.
- **Layer jamming favors controllable stiffness gradients and structural (non-gripping) applications**; because the stacked-sheet structure lends itself to being formed into elongated shapes (e.g., a continuous strip or robotic arm segment), layer jamming is also used beyond gripping, for variable-stiffness structural elements and continuum robot arms, in addition to jamming-based end-effectors.
- **Grip strength scales with jammed medium stiffness and object engagement depth**: the more deeply an object's geometry is embedded into the conforming membrane before jamming (greater contact area and interlocking depth), the higher the resulting holding force, making pre-jamming press-in depth an important process parameter, not merely the vacuum level itself.

### Mechanical Model

The jamming transition is fundamentally a granular/frictional mechanics phenomenon rather than a simple pressure-force relation. A widely used simplified engineering model treats the jammed aggregate's effective shear strength via a Mohr-Coulomb-type friction relation:

$$\tau_{max} = \mu \cdot \sigma_n$$

where $\tau_{max}$ is the maximum shear stress the jammed medium can sustain before slipping, $\sigma_n$ is the normal (confining) stress on the granule-to-granule or layer-to-layer contacts (set by the applied vacuum level), and $\mu$ is an effective inter-particle or inter-layer friction coefficient. Total holding force against an embedded object is then approximately the integral of this shear resistance over the object's engaged contact surface area within the jammed medium. [Inference: this simplified friction-based model captures the qualitative dependence of grip strength on vacuum level and engagement depth; real granular jamming behavior involves additional effects — particle size distribution, packing density, inter-particle cohesion, and layer surface roughness/texture — that are typically characterized empirically for a specific granular fill or layer material rather than derived purely from this relation.]

The practically important design implication: holding force increases with applied vacuum level (up to the point where the medium is fully jammed and further vacuum yields diminishing returns) and with the depth/area of object engagement into the medium before jamming — meaning a shallow, glancing contact with an object will jam less effectively than a deep, well-enveloped contact, independent of vacuum level.

### Comparison with Related Compliant/Conformable Gripping Principles

| Principle | Conformance mechanism | Stiffness state change | Object shape versatility | Primary force source |
| --- | --- | --- | --- | --- |
| Granular/layer jamming | Free-flowing medium before jamming | Yes — soft to rigid phase transition | Very high (near-universal) | Friction/interlock in jammed state |
| PneuNet bending actuator | Programmed bending curvature | No — remains compliant throughout | Moderate (favors convex, graspable shapes) | Elastomer contact + curl force |
| Fiber-reinforced actuator | Constrained directional bending | No — remains compliant throughout | Moderate | Elastomer/fiber contact + curl force |
| Dry adhesive (gecko-inspired) | Fixed micro-structure, no bulk conformance | No | Low (favors flat, smooth surfaces) | Van der Waals adhesion |

### Design and Application Constraints

- **Membrane durability and puncture risk**: the enclosing membrane must withstand repeated deformation cycles and contact with potentially sharp or abrasive object features; membrane material selection and thickness trade off flexibility (needed for good conformance) against puncture resistance.
- **Vacuum system response time**: the speed of the soft-to-jammed transition depends on how quickly air can be evacuated from the granular/layer interior, which is influenced by medium permeability (granule size and packing, or layer surface texture) and vacuum pump capacity — coarser granular media generally evacuate faster than fine media but may conform less precisely to small surface features.
- **Residual deformability limits precision placement**: because the gripper's shape is determined by whatever object it last conformed to, jamming grippers are generally less suited to tasks requiring precise, repeatable fingertip positioning independent of the grasped object, in contrast to rigid or precisely-actuated soft actuators.
- **Medium settling and packing consistency over many cycles**: granular fill can gradually settle, segregate by particle size, or compact unevenly over extended use, potentially affecting jamming consistency; layer jamming is comparatively less prone to this specific degradation mode since layers do not redistribute internally the way loose granules can.

### Example

A logistics/warehouse automation cell must handle a highly heterogeneous stream of parcels and irregular objects — varying in size, shape, rigidity, and surface texture — without object-specific gripper changeover, a scenario where rigid parallel-jaw grippers, vacuum cups (inconsistent on non-planar or porous packaging), and dry-adhesive pads (require smooth surfaces) would each require frequent tooling changes or fail on a significant fraction of the object stream.

A granular jamming universal gripper is pressed down onto each item, allowing the granular-filled membrane to passively conform around the object's specific contours regardless of shape; vacuum is then drawn to jam the medium, locking a rigid, shape-matched grasp sufficient to lift and transfer the item. Because the same gripper handles cylindrical containers, irregular polybagged items, and rigid boxes alike without reconfiguration, it addresses the shape heterogeneity that would otherwise require multiple specialized end-effectors and a tool-changing system.

### Diagram: Jamming Gripper Two-Phase Cycle (svg_diagram)

```mermaid
flowchart TD
    A[Gripper approaches object, interior at ambient pressure] --> B[Membrane pressed onto object]
    B --> C[Granular/layer medium flows, conforms to object contours]
    C --> D{Sufficient engagement depth/area achieved?}
    D -->|No| B
    D -->|Yes| E[Vacuum drawn on interior]
    E --> F[Air evacuated from between granules/layers]
    F --> G[Medium transitions to jammed, rigid state]
    G --> H[Rigid shape-matched grasp locks around object]
    H --> I[Object lifted via friction/interlock in jammed medium]
    I --> J[At placement: vacuum vented]
    J --> K[Medium returns to free-flowing state]
    K --> L[Object released]
```

### Related Topics

- Mohr-Coulomb friction modeling of granular material shear strength
- Granular medium selection (particle size, shape, material) for jamming performance tuning
- Layer jamming applications in variable-stiffness continuum robot arms
- Membrane material selection for puncture resistance versus conformance flexibility
- Vacuum system sizing and evacuation-rate design for jamming transition speed
- Comparative universal-gripper benchmarking across heterogeneous object test sets
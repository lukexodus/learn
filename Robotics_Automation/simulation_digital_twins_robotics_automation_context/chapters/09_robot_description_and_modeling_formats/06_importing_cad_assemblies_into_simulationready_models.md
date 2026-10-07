## Importing CAD Assemblies into Simulation-Ready Models


### Overview

CAD assemblies (authored in SolidWorks, Fusion 360, OnShape, CATIA, and similar tools) are the typical starting point for a physical robot's geometric definition, but a CAD assembly and a simulation-ready robot description (URDF, SDF, MJCF, or USD) are fundamentally different artifacts serving different purposes. A CAD assembly encodes exact manufacturing geometry, mates/constraints for assembly validation, and often thousands of small features irrelevant to simulation; a simulation-ready model needs a kinematic tree, simplified collision geometry, and correct mass/inertial properties. This item covers the conversion pipeline and the recurring pitfalls in bridging that gap.

### Key Points

- The core conversion challenge is translating CAD's **assembly mates/constraints** (fully-constrained geometric relationships used to validate that parts fit together) into a physics simulator's **kinematic joints** (revolute, prismatic, fixed) — these are related but not identical concepts, and an automated or semi-automated mapping step is required rather than a direct one-to-one translation.
- CAD assemblies typically define far more rigid bodies (individual fasteners, brackets, small structural parts) than a simulation needs as independent dynamic links — **link consolidation** (merging rigidly-connected CAD parts into a single simulated link) is standard practice, mirroring the same fixed-joint consolidation principle already implicit in URDF's `fixed` joint type.
- CAD-native geometry (exact, often high-polygon-count surfaces/solids) is well suited to `<visual>` geometry but is precisely the kind of detailed mesh that URDF/SDF/MJCF best practices, as covered under their respective format items, recommend *against* using directly for `<collision>` geometry — collision geometry simplification is a mandatory, not optional, step in any CAD-to-simulation pipeline.
- **Mass and inertial properties are frequently the most error-prone part of the conversion** if not handled carefully — CAD tools can compute accurate mass properties from material density and exact geometry, but this information is easy to lose, approximate incorrectly, or fail to propagate correctly into the target format's units and reference-frame conventions during conversion.

### The General Conversion Pipeline

```mermaid
flowchart TD
    A["CAD assembly: parts, mates, materials, exact geometry"] --> B["Identify rigid groupings: which parts move together vs. relative to each other"]
    B --> C["Consolidate rigidly-connected parts into single simulated links"]
    C --> D["Map assembly mates to simulation joint types (revolute, prismatic, fixed)"]
    D --> E["Extract or recompute mass, center of mass, inertia tensor per link"]
    E --> F["Generate simplified collision geometry per link"]
    F --> G["Export/author visual geometry (often the original CAD mesh, decimated/optimized)"]
    G --> H["Assemble into target format: URDF/Xacro, SDF, MJCF, or USD"]
    H --> I["Validate: joint limits, mass sanity, collision behavior in simulator"]
```

### Identifying Rigid Groupings and Consolidating Links

A CAD assembly's part count is driven by manufacturing and assembly-validation needs, not simulation needs — a single "arm segment" in the robot's functional kinematics might be modeled in CAD as a dozen separate parts (a machined tube, several brackets, fasteners, a cable clip) that never move relative to one another once assembled. The first and most consequential conversion decision is determining which CAD parts should become **one simulated link** (because they're rigidly, permanently connected) versus which represent genuinely independent degrees of freedom.

- **Fastener and small-part elimination**: bolts, washers, and similar fasteners are almost always irrelevant to simulation and should be excluded from the simulated model entirely rather than either consolidated in (adding needless mass-property complexity) or represented as separate links (adding needless simulation overhead) — their mass, if non-negligible, is typically folded into the mass of the consolidated link they help fasten.
- **Rigid sub-assembly consolidation**: multiple CAD parts connected by non-moving mates (coincident, fixed, or otherwise permanently-constrained relationships) are merged into a single simulated link, with the combined link's mass and inertia computed from the union of the constituent parts (most CAD tools can export this directly for a selected sub-assembly, since they already compute assembly-level mass properties for engineering purposes).
- **Identifying genuine joints**: only mates that correspond to actual designed relative motion (a pin joint, a linear slide, a pivot) become simulation joints — this requires domain knowledge of the robot's intended kinematics, since a CAD assembly's mate set alone doesn't distinguish "this mate represents a functional revolute joint" from "this mate is just how the parts happen to be constrained during assembly modeling" without that context.

```mermaid
flowchart TD
    A["CAD assembly: 40+ individual parts"] --> B{"Part moves independently relative to neighbors?"}
    B -- No, rigidly fixed --> C["Consolidate into parent link's geometry and mass"]
    B -- Yes, via designed joint --> D["Becomes its own simulated link, connected by a joint"]
    C --> E["Simulated model: ~6-8 links"]
    D --> E
```

### Mapping CAD Mates to Simulation Joints

| CAD Mate Type | Typical Simulation Joint Equivalent |
| --- | --- |
| Coincident / Fixed / Rigid | `fixed` joint (or full link consolidation, per above) |
| Concentric + one rotational DOF (pin joint) | `revolute` (bounded) or `continuous` (unbounded) |
| Concentric + linear slide | `prismatic` |
| Concentric with both rotation and translation permitted | `cylindrical`-equivalent — not natively a single URDF joint type; may require a dummy intermediate link with two stacked joints, or a native multi-DOF joint in formats that support one directly (e.g., MJCF's multiple-joints-per-body or USD's D6 joint) |
| Ball/socket-style mate | Spherical motion — again not a single URDF joint type; commonly approximated by three orthogonal revolute joints (with the associated dummy-body overhead URDF requires, versus MJCF's native multi-joint-per-body support or USD's spherical joint type) |

This table highlights a recurring format-capability gap already touched on under URDF, MJCF, and USD's respective format items: URDF's one-joint-per-connection structure requires dummy intermediate links to compose multi-DOF joints from CAD ball/socket or cylindrical mates, while MJCF's multiple-joints-per-body and USD's native joint type variety can represent some of these more directly — a genuine consideration when choosing which target format to convert into, not merely a stylistic preference.

**Joint limits**: CAD mates often include explicit travel limits (a slot's length, a pin joint's allowed rotation range) that should be carried over directly into the corresponding simulation joint's `limit` element — a frequent omission in hasty conversions is dropping these limits and leaving a simulation joint unconstrained (or defaulting to some arbitrary placeholder range) even though the CAD source already specifies the physically correct bound.

### Collision Geometry Simplification

As established under URDF best practices and reinforced across every format-specific item since, using detailed CAD-derived meshes directly as collision geometry is a significant, well-documented source of simulation slowdown and instability. CAD-to-simulation pipelines require an explicit simplification step:

- **Primitive fitting**: where a link's shape is reasonably close to a box, cylinder, or sphere, fitting a simple primitive is the cheapest and most stable collision representation — a bracket approximated as a box, a shaft as a cylinder.
- **Convex hull generation**: for shapes too irregular for a single primitive but still reasonably convex, a convex hull (computed from the CAD mesh's vertices) provides a good stability/cost trade-off, since convex-convex narrow-phase collision tests (GJK/EPA, SAT) are well-behaved and efficient, as established under collision detection fundamentals.
- **Convex decomposition**: for genuinely non-convex, functionally-important shapes (a gripper with a concave grasping profile, a chassis with cutouts a cable or another part needs to pass through), automated convex decomposition (V-HACD and similar tools, as referenced under self-collision handling) splits the shape into several convex pieces, preserving the concavities that matter for correct contact behavior while keeping each individual piece cheap to test.
- **Manual authoring for critical contact surfaces**: for links where precise contact behavior is functionally important (a gripper's fingertip, a foot's sole), hand-authoring a purpose-built simplified collision shape — rather than relying purely on automated decomposition of the CAD source — is often worth the additional authoring effort, since automated decomposition tools don't inherently know which surface features are functionally significant for the task versus incidental to the manufactured part's shape.

### Mass, Center of Mass, and Inertia Extraction

CAD tools generally compute accurate mass properties directly from assigned material densities and exact solid geometry — this computed data should be **extracted and carried through the conversion**, not discarded and re-estimated, since CAD's mass-property computation is generally far more accurate than any post-hoc approximation.

Common pitfalls specific to this step:

- **Unit mismatches**: CAD tools frequently work in millimeters and grams (or other CAD-conventional units) while simulation formats and physics engines typically expect SI units (meters, kilograms) — a missed unit conversion here doesn't just scale the model wrong, it can produce control-relevant deficiencies as bad as wrong. Silent unit-mismatch errors (all correctly converted lengths, but a forgotten mass-unit conversion) are a well-known category of subtle simulation bug, since the model can still "look correct" visually while behaving with the wrong dynamics.
- **Reference frame mismatch**: the inertia tensor CAD computes is typically relative to the part's own center of mass and the CAD tool's own default axis alignment, while the target format expects the inertia tensor expressed relative to the link's joint-defined frame (as emphasized under URDF's inertial-property best practices) — a coordinate transform (translation to the correct origin, rotation to the correct frame axes) is generally required, not merely a copy-paste of CAD's reported values.
- **Consolidated-link recomputation**: when several CAD parts are merged into one simulated link (per the consolidation step above), the combined mass and inertia must be recomputed for the merged body (via the parallel axis theorem for combining several point/rigid-body inertias about a common reference frame) — most CAD tools can compute this directly if the consolidation grouping is selected within the CAD assembly itself before export, which is generally more reliable than attempting to recombine per-part inertial data manually after export.

$$I_{\text{combined}} = \sum_i \left( I_i + m_i \left( \|d_i\|^2 \mathbf{1} - d_i d_i^T \right) \right)$$

where $I_i$ is part $i$'s own inertia tensor about its center of mass, $m_i$ its mass, and $d_i$ the offset vector from the combined link's reference frame to part $i$'s center of mass — the standard parallel axis theorem generalized to a full tensor, used whenever multiple sub-parts' inertial contributions must be summed into one link's effective inertia.

### Visual Geometry Considerations

While collision geometry demands simplification, visual geometry can generally retain more of CAD's original fidelity, though not always without modification:

- **Mesh decimation**: extremely high-polygon CAD export meshes (common from tools optimized for manufacturing precision rather than real-time rendering) often benefit from decimation/simplification for rendering performance, particularly in scenes with many instances of the same robot or in resource-constrained real-time visualization contexts.
- **Format conversion**: CAD-native export formats (STEP, IGES, native SolidWorks/Fusion formats) are generally not directly usable as URDF/SDF/MJCF visual mesh references, which typically expect `.dae` (Collada), `.stl`, or `.obj` — an intermediate mesh-format conversion step (via CAD export options or third-party conversion tools) is standard.
- **Material/texture preservation**: CAD assemblies often carry material/color/texture assignments that can be preserved through export to formats like Collada (`.dae`), which supports material definitions, whereas simpler formats like raw `.stl` discard this information entirely, requiring materials to be re-specified separately in the target robot description format if visual fidelity matters for the use case (e.g., synthetic data generation for perception training, where object appearance fidelity is directly relevant to downstream model performance).

### Validation After Conversion

A converted model should be validated in the target simulator before being trusted, since several classes of error only become apparent under actual simulation rather than static inspection:

- **Joint limit and range-of-motion sanity checks**: verifying the robot can move through its full intended range without unexpected self-collision or joint-limit violations that weren't apparent from the static CAD assembly.
- **Mass/inertia plausibility**: checking that the robot doesn't exhibit the instability symptoms discussed under contact simulation failure modes (unexpected jitter, sinking, or explosive behavior) that would indicate a unit-conversion or reference-frame error in the inertial properties.
- **Self-collision matrix generation and review**: since a freshly-converted model is a new robot description as far as the self-collision tooling is concerned, the Allowed Collision Matrix generation process discussed under self-collision handling for articulated robots needs to be (re-)run against the converted model, not assumed to carry over from any prior version of the robot's description.
- **Visual-collision alignment spot-check**: confirming that simplified collision geometry actually approximates the visual geometry reasonably well at each link — an automated decomposition or primitive-fitting step can occasionally produce a collision shape that's a poor fit (too loose, too tight, or misaligned) for a particular link's actual shape, especially for unusual or highly asymmetric parts.

### Comparison: Manual vs. Automated Conversion Tooling

| Aspect | Manual/Semi-Manual Authoring | Automated CAD-Export Tooling (e.g., CAD-native URDF/SDF exporters) |
| --- | --- | --- |
| Link consolidation accuracy | High (human judgment on functional groupings) | Variable — depends on tool's ability to infer intended rigid groupings from CAD mate structure |
| Collision geometry quality | High if hand-authored per link | Often requires a post-processing simplification pass regardless of tool |
| Mass/inertia accuracy | High if CAD data is carefully extracted and transformed | High if the tool correctly propagates CAD's native mass-property computation |
| Time investment | Higher, scales with robot complexity | Lower initial effort, but often still requires manual review/correction |
| Best fit | Complex, safety- or fidelity-critical robots | Rapid prototyping, simple mechanisms, first-pass conversions requiring subsequent manual refinement |

[Inference] The specific automated tooling available for a given CAD platform and target simulation format changes frequently and varies significantly in maturity and fidelity; the general pipeline and pitfalls described here apply regardless of which specific tool is used, but tool selection and current capability should be verified against up-to-date documentation for the specific CAD platform and target format in use.

### Related Topics

- URDF structure and best practices (target format and inertial-property conventions)
- SDF world and model description files, MJCF format for MuJoCo-based models (alternative target formats with different joint/geometry capabilities)
- OpenUSD and Universal Scene Description for robotics (target format for large-scale/multi-vendor pipelines)
- Self-collision handling for articulated robots (post-conversion ACM generation requirement)
- Convex decomposition techniques (V-HACD) for collision geometry generation
- Inertial parameter estimation and identification for robot links
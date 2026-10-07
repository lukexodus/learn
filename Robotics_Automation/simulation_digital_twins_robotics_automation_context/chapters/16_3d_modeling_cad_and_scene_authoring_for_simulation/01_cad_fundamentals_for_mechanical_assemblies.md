## CAD fundamentals for mechanical assemblies


### Overview

Computer-Aided Design (CAD) for mechanical assemblies is the discipline of modeling individual parts and combining them into constrained, functional structures that represent how a real mechanism is built, moves, and interacts. For simulation and robotics work specifically, assembly CAD is the foundation from which downstream artifacts — collision geometry, joint definitions, mass properties, and ultimately robot description formats like URDF or MJCF — are derived. A well-structured CAD assembly is not merely a visual model; it encodes the kinematic and physical relationships a simulator will later need to reproduce accurately.

### Core Building Blocks

**Parts (components).** The base unit of any assembly is the individual part — a single solid or surface model representing one physical piece (a link, a bracket, a fastener). Parts are typically authored as parametric solid models, where geometry is driven by dimensioned features (extrusions, revolves, fillets, holes) rather than fixed dumb geometry, allowing later dimensional changes to propagate automatically.

**Assemblies.** An assembly is a collection of parts (and often sub-assemblies) positioned and related to one another through mating relationships. Assemblies can be nested hierarchically — a robot arm assembly may contain a gripper sub-assembly, which itself contains multiple fastener and finger-part sub-assemblies.

**Mates/constraints.** Mates (also called constraints or joints, depending on the CAD system) define the geometric and kinematic relationships between parts:

- **Coincident/mate** — aligns two faces, edges, or points.
- **Concentric** — aligns two cylindrical axes (common for shafts, pins, bearings).
- **Parallel/perpendicular** — constrains relative orientation between faces or axes.
- **Distance/angle** — fixes a specific offset or angular relationship.
- **Tangent** — constrains curved surfaces to touch without overlap.
- **Mechanical mates** (gear, cam, rack-and-pinion, screw) — encode motion-coupling relationships directly, useful for previewing mechanism behavior before it's translated into a simulator's joint/actuator model.

### Assembly Structure and Hierarchy

```mermaid
flowchart TD
    A[Top-Level Assembly] --> B[Sub-Assembly: Arm Base]
    A --> C[Sub-Assembly: Gripper]
    B --> D[Part: Base Plate]
    B --> E[Part: Shoulder Joint Housing]
    B --> F[Fastener Set: Bolts/Nuts]
    C --> G[Part: Gripper Body]
    C --> H[Sub-Assembly: Finger Mechanism]
    H --> I[Part: Finger Link 1]
    H --> J[Part: Finger Link 2]
    H --> K[Mate: Revolute Joint - Finger Pivot]
    B --> L[Mate: Revolute Joint - Shoulder]
    A --> M[Mate: Fixed - Base to World]
```

**Key Points**

- Hierarchical structuring (top-level assembly → sub-assemblies → parts) mirrors how a robot's kinematic tree is later expressed in simulation, where each link corresponds to a rigid body and each mate/joint corresponds to a simulated joint.
- Consistent, descriptive naming of parts and mates at authoring time significantly reduces friction when the assembly is later exported to a robot description format, since automated conversion tools often rely on naming conventions to infer joint roles.
- Flattening an assembly too early (e.g., merging all parts into one solid) destroys the ability to later assign per-link mass properties, individual collision geometry, or independent joint motion — a common irreversible mistake when preparing CAD for simulation.

### Degrees of Freedom and Kinematic Intent

Each mate removes degrees of freedom (DOF) from the parts it constrains. A fully defined part in an assembly has zero remaining DOF relative to its constraints; an intentionally underconstrained part (e.g., one connected only by a concentric + coincident mate pair forming a revolute joint) retains exactly the DOF needed for its intended motion — typically one rotational DOF for a hinge, one translational DOF for a slider.

**Example**

- A single-axis robot elbow joint is commonly modeled with a concentric mate (aligning the pin/bore axis) plus a coincident/distance mate (fixing axial position), deliberately leaving one rotational DOF free — this is the CAD-level representation of what becomes a revolute joint in a simulator's URDF/MJCF/USD description.
- Over-constraining a joint (adding a redundant mate that also removes the intended rotational freedom) is a common CAD authoring error that produces a rigid, non-articulating assembly, only detected once someone tries to animate or simulate the mechanism.

### Mass Properties and Physical Realism

For simulation purposes, CAD assemblies must carry accurate physical properties beyond pure geometry:

- **Material assignment** — each part should have a defined material (or explicit density override) so the CAD system can compute mass, center of mass, and moment of inertia.
- **Mass properties propagation** — assembly-level mass properties are computed from the aggregate of all constituent parts' materials and geometry; these values are what typically get exported into a robot description's `<inertial>` (URDF) or equivalent physics block.
- **Simplified vs. visual geometry** — production CAD parts often contain fine detail (chamfers, small fillets, fastener threads) that is unnecessary and computationally expensive for simulation; a common workflow authors both a high-detail "visual" geometry and a simplified "collision" geometry (convex hulls, primitive shapes, or decimated meshes) from the same source assembly.

### Assembly Authoring Workflow for Simulation Readiness

**Example**

```plaintext
1. Model individual parts with correct materials/density assigned.
2. Build the assembly using mates that reflect intended joint DOF
   (not just visual correctness).
3. Verify DOF at each joint by dragging/animating the mate in the
   CAD tool before export.
4. Generate simplified collision geometry per part (primitives or
   convex decomposition) separate from visual/render geometry.
5. Name parts, sub-assemblies, and mates consistently and
   descriptively (e.g., "link_shoulder", "joint_elbow_revolute").
6. Export to an intermediate or target format (STEP for CAD
   interchange; URDF/SDF/MJCF/USD for simulation) using an
   appropriate exporter or plugin.
7. Validate exported joint axes, limits, and mass properties
   against the original CAD intent before use in simulation.
```

### CAD-to-Simulation Export Considerations

- **Coordinate frame consistency** — CAD systems and simulators may use different default up-axes (Y-up vs. Z-up) and units (mm vs. m); mismatches here are a frequent, easy-to-miss source of broken imports.
- **Joint axis extraction** — automated exporters (e.g., ROS-oriented CAD-to-URDF plugins) typically infer joint type and axis from the mate/constraint structure, so mates that were authored loosely "for visual purposes only" rather than with correct kinematic intent often produce incorrect joint axes on export.
- **Fastener and small-part explosion** — assemblies with large numbers of individual fasteners (bolts, washers, nuts) are usually simplified or merged into parent parts before simulation export, since simulating each fastener as an independent rigid body adds negligible fidelity at significant computational cost.
- **STEP as a CAD-interchange bridge** — when moving an assembly between different CAD packages (not directly into simulation), the STEP (ISO 10303) format is a common neutral interchange standard, preserving solid geometry and assembly structure, though not simulation-specific data like joint types or mass overrides.

### Common Pitfalls

- **Modeling parts without kinematic intent** — building visually correct geometry with mates chosen only to "make it look right" rather than to reflect the actual desired DOF leads to assemblies that must be substantially rebuilt before they are simulation-ready.
- **Neglecting material/density assignment** — CAD assemblies authored purely for visualization often leave default or unset material properties, producing meaningless (or default/unit) mass and inertia values that silently propagate into simulation if not corrected.
- **Using full-fidelity render geometry as collision geometry** — importing high-polygon-count visual meshes directly as simulation collision shapes causes severe physics-engine performance degradation and can introduce unstable contact behavior; simplified collision proxies are essential.
- **Inconsistent or missing naming conventions** — parts and mates named generically (e.g., "Part1", "Mate12") by default CAD auto-naming make automated or semi-automated export to robot description formats error-prone and hard to debug.
- **Ignoring unit and coordinate-frame mismatches on export** — silently importing an assembly authored in millimeters into a simulator expecting meters (or vice versa) produces a model that is off by a factor of 1000 in scale, mass, and inertia — a subtle but common source of broken early-stage simulations.

**Related Topics**

- Parametric modeling and feature-based part design fundamentals
- Collision geometry generation and convex decomposition for simulation
- Mass property calculation and inertia tensor fundamentals for rigid-body simulation
- CAD-to-URDF/SDF/MJCF/USD export pipelines and plugin tooling
- Cross-simulator model portability and benchmarking
- Kinematic chains, joint types, and degrees-of-freedom analysis for robot mechanisms
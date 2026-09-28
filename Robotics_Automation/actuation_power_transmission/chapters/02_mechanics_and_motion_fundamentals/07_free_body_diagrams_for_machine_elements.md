## Free Body Diagrams for Machine Elements


### Overview

A free body diagram (FBD) is the foundational analytical tool for determining forces, torques, and reactions acting on individual machine elements within an actuation or power transmission system. By isolating a single component and representing every external force and moment acting on it, an FBD converts a complex interconnected mechanism into a series of solvable static or dynamic equilibrium problems, forming the essential first step before applying Newton's laws, sizing shafts, selecting bearings, or verifying structural adequacy.

### Purpose and General Procedure

The purpose of an FBD is to make every force and moment acting on a component explicit and visible, eliminating ambiguity about what is and is not included in an equilibrium analysis. The general construction procedure is:

```mermaid
flowchart TD
    A[Select and Isolate the Component] --> B[Remove All Surrounding Bodies and Supports]
    B --> C[Replace Removed Supports with Equivalent Reaction Forces/Moments]
    C --> D[Add All Applied External Loads]
    D --> E[Add Body Weight if Significant]
    E --> F[Assign a Consistent Coordinate System]
    F --> G[Apply Equilibrium or Equation of Motion]
```

1. **Isolate the component**: mentally or graphically separate the machine element of interest from everything it contacts or connects to.
2. **Replace constraints with reactions**: every support, joint, bearing, or connection removed during isolation must be replaced with the force(s) and/or moment(s) it was providing, according to the type of constraint.
3. **Add applied loads**: include all externally applied forces (actuator output, process loads, weight) at their correct points of application and directions.
4. **Establish sign convention and coordinate system**: define positive directions consistently to avoid sign errors in subsequent equilibrium equations.
5. **Apply equilibrium (statics) or equation of motion (dynamics)**: solve using $\sum F = 0$, $\sum M = 0$ for static cases, or $\sum F = ma$, $\sum M = I\alpha$ for dynamic cases.

### Support and Constraint Reaction Types

Different joint and support types constrain different combinations of translational and rotational freedom, and the reactions they produce in an FBD depend directly on which degrees of freedom they restrict:

- **Pin/hinge joint**: restricts translation in two directions but allows free rotation; produces two reaction force components (no reaction moment).
- **Fixed support**: restricts all translation and rotation; produces two reaction force components plus a reaction moment.
- **Roller support**: restricts translation in one direction only (typically perpendicular to the rolling surface); produces a single reaction force.
- **Rolling-element bearing (radial)**: restricts translation perpendicular to the shaft axis but allows rotation about the shaft axis and (for most bearing types) some axial freedom; produces radial reaction force components.
- **Thrust bearing**: specifically restricts axial translation along the shaft; produces an axial reaction force.
- **Slider/prismatic joint**: restricts rotation and translation perpendicular to the sliding axis, but allows translation along the sliding axis; produces a reaction force perpendicular to sliding motion plus a reaction moment resisting rotation.

### FBDs for Common Machine Elements

**Shafts**: An FBD of a power transmission shaft typically shows applied torque at the input (from a coupling or gear), resisting torque at the output (from the load or another gear), bearing reaction forces at each support location, and often a distributed or point transverse load from gear meshing forces (which produce both a tangential force component contributing to torque and a radial component contributing to bending).

**Gears**: An FBD of a single gear isolates the gear from its mating gear and shaft, showing the tooth contact force (typically resolved into tangential and radial/separating components based on the pressure angle), the reaction torque/force from the shaft it is keyed or splined to, and its own weight if significant relative to other forces.

**Levers and linkage members**: An FBD of a two-force or multi-force linkage member shows pin reaction forces at each connection point and any directly applied external load; for a true two-force member (forces applied only at two points, no distributed load), equilibrium requires the net force at each end to be collinear with the line connecting the two points.

**Belt/pulley systems**: An FBD of a pulley shows the tension forces on the tight and slack sides of the belt (generally unequal due to friction transmitting torque), the shaft reaction force (approximately the vector sum of both belt tension forces), and the resisting torque from the shaft.

**Brackets and mounting structures**: An FBD of an actuator mounting bracket must include the reaction force and reaction moment (case torque, per Newton's third law) transmitted from the actuator, plus the bracket's own weight and any external process loads, with reactions distributed across the mounting bolt pattern.

### Distinguishing Internal and External Forces in FBDs

A critical principle in FBD construction is that only external forces and moments acting on the isolated body are shown — internal forces (those between two elements that are both included within the isolated boundary) cancel by Newton's third law and do not appear. When a system of multiple connected machine elements (e.g., an entire gear train) is analyzed as a single isolated free body, only forces crossing the isolation boundary (bearing reactions, external loads, applied torque) appear; the internal gear-mesh forces between gears fully contained within the boundary do not appear, since each is matched by an equal and opposite reaction within the same isolated system.

### Equilibrium Equations from an FBD

Once constructed, an FBD is analyzed using the equilibrium equations (statics) or equations of motion (dynamics):

$$\sum F_x = 0, \quad \sum F_y = 0, \quad \sum F_z = 0 \quad \text{(3D force equilibrium)}$$



$$\sum M_x = 0, \quad \sum M_y = 0, \quad \sum M_z = 0 \quad \text{(3D moment equilibrium)}$$

For a component undergoing acceleration rather than remaining in static equilibrium, these are replaced with the dynamic (D'Alembert) forms:

$$\sum F = ma, \qquad \sum M = I\alpha$$

The number of independent equilibrium equations available (up to six in general 3D analysis, fewer in planar 2D problems) determines how many unknown reaction components can be solved for a **statically determinate** system; systems with more unknown reactions than available equations are **statically indeterminate** and require additional compatibility (deformation) equations to solve.

### System-Level Framing

**Key Points**

- Free body diagrams are the essential analytical bridge between a physical mechanism and the mathematical equilibrium or dynamic equations used to solve for unknown forces, torques, and reactions.
- The type of support or joint (pin, fixed, roller, bearing) directly determines which reaction force and moment components appear in an FBD — correctly identifying joint type is as important as correctly identifying applied loads.
- Only external forces crossing the isolation boundary appear in an FBD; internal forces between elements both contained within the isolated system cancel by Newton's third law and are correctly omitted.
- A statically determinate FBD has exactly as many unknowns as available independent equilibrium equations; a statically indeterminate FBD has more unknowns than equations and requires supplementary deformation-based analysis.
- Applying an FBD to a machine element is the standard prerequisite step before shaft sizing, bearing selection, or structural verification of mounting brackets in actuation system design.

### Illustrative Example

A horizontal shaft is supported by two radial bearings (at points A and B, 0.5 m apart) and carries a spur gear at its midpoint that experiences a tangential mesh force of 400 N (vertical, downward) from the mating gear.

Isolating the shaft as a free body: two unknown vertical bearing reactions ($R_A$, $R_B$) and the 400 N applied gear force. Taking moments about point A:

$$\sum M_A = 0: \quad R_B \times 0.5 - 400 \times 0.25 = 0$$



$$R_B = \frac{400 \times 0.25}{0.5} = 200\ \text{N}$$

From vertical force equilibrium:

$$\sum F_y = 0: \quad R_A + R_B - 400 = 0 \implies R_A = 400 - 200 = 200\ \text{N}$$

Both bearing reactions are 200 N, as expected by symmetry since the gear force is applied at the shaft's midpoint. [Inference] This simplified example considers only the tangential gear-mesh force component in a single plane; a complete shaft design analysis would also need to include the radial (separating) force component from the gear mesh, any axial thrust component depending on gear type, and torque reaction, typically requiring a full three-dimensional FBD rather than the planar simplification shown here.

**Related Topics**

- Static Determinacy and Equilibrium Equation Counting
- Shaft Design and Bearing Reaction Calculation
- Gear Mesh Force Resolution (Tangential, Radial, Axial)
- Two-Force Member Analysis in Linkages
- Statically Indeterminate Systems and Compatibility Equations
- Bearing Types and Constraint Reaction Characteristics
- Mounting Bracket Design and Reaction Torque Analysis
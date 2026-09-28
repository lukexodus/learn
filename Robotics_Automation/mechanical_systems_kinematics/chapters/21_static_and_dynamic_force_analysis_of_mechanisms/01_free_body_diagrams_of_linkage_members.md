## Free body diagrams of linkage members

### Overview and Purpose

A free body diagram (FBD) isolates a single link (or a sub-assembly of links) from the rest of a mechanism, replacing every connection to the surrounding structure — pin joints, sliding joints, ground supports, and applied external loads — with explicit force and moment vectors. FBDs are the foundational analytical tool for both static and dynamic force analysis of linkages: every subsequent force/torque calculation in a mechanism (bearing reaction loads, required actuator torque, internal stress in a link) traces back to correctly constructed free body diagrams for each member.

### Isolating a Link from a Mechanism

To construct an FBD for a given link:

1. **Draw the link alone**, disconnected from all neighboring links and ground, retaining only its own geometry (pin locations, center of mass, relevant dimensions).
2. **Replace every joint connection with the appropriate reaction force/moment** consistent with that joint type's degrees of freedom (see below).
3. **Add all externally applied loads** acting directly on this link — weight (acting at the center of mass), any external force or torque applied by an actuator, spring, or process load.
4. **Add inertial terms** for dynamic analysis (D'Alembert force and inertia torque, discussed below) — omitted entirely for static analysis.

### Joint Reaction Forces by Joint Type

**Pin (revolute) joint:** permits relative rotation only, transmits force in any direction within the plane of motion but **no moment** (an ideal frictionless pin cannot transmit torque about its own axis). The reaction is therefore represented as two orthogonal force components (or equivalently, a single force of unknown magnitude and direction) at the pin location — two unknowns per pin joint in planar analysis.

**Sliding (prismatic) joint:** permits relative translation along one axis only, transmits force **perpendicular to the sliding direction** plus a moment (since a slider constrained in a guideway resists rotation about an axis perpendicular to the plane of motion, unlike a pin), but transmits **no force component along the sliding direction** (assuming frictionless/ideal conditions) — one force component and one moment, or equivalently two unknowns, per prismatic joint in planar analysis.

**Fixed (rigid) joint or ground attachment:** transmits both force (any direction) and moment — three unknowns (two force components, one moment) in planar analysis, representing a joint that permits no relative motion at all.

**Rolling contact / cam-follower contact:** transmits force along the common normal to the contacting surfaces at the contact point (no friction assumed in idealized analysis, or a friction force component along the common tangent if friction is explicitly modeled), typically **no moment** transmitted through the point contact itself.

### Static Equilibrium Equations for a Rigid Link

For a link in static equilibrium (or in dynamic equilibrium once inertial terms are properly included, per D'Alembert's principle below), each isolated link must satisfy the planar rigid-body equilibrium equations:

$$\sum F_x = 0 \qquad \sum F_y = 0 \qquad \sum M_{\text{(about any point)}} = 0$$

These three scalar equations are available **per link** in a planar mechanism. For a mechanism with $n$ links (excluding ground) connected by $j$ pin joints (each contributing 2 unknown reaction components) and any external loads/torques, the total system of equations (3 per link) must be solved simultaneously for all unknown joint reactions and any unknown applied/required force or torque (commonly the required input/actuator torque, which is often the ultimate quantity of interest in mechanism force analysis).

**Two-force members:** a critically useful simplification arises when a link has forces applied at **only two points** (typically two pin joints) with no other load or moment applied to that link. Static equilibrium then requires the two forces to be equal, opposite, and **collinear along the line joining the two points** — the link behaves as a simple tension/compression member regardless of its actual shape, reducing what would otherwise be a full three-equation link analysis to a single unknown (the magnitude of the force along that known line of action). Connecting rods, coupler links with loads only at their two end pins, and similar members are frequently modeled this way to substantially simplify the overall force analysis.

### Superposition and Solution Order in Multi-Link Mechanisms

For a mechanism with multiple links, free body diagrams are typically constructed for **each link individually**, and the resulting equilibrium equations are solved as a coupled system, since the reaction force at a shared pin joint appears (as an equal-and-opposite pair, per Newton's third law) in the FBDs of both links meeting at that joint. A common and effective solution strategy:

1. **Identify any two-force members first** — their line of action is known immediately from geometry, reducing the unknowns before the general system is assembled.
2. **Start the analysis at the link with the fewest unknowns** — often the output link (e.g., the link directly connected to ground and carrying the known external/process load), since ground reactions plus a two-force-member connection may leave only one or two unknowns to solve directly.
3. **Propagate solved joint forces (as equal-and-opposite reactions) into the FBD of the adjacent link**, progressively working through the mechanism until the input link (and its required actuator torque) is reached.

[Inference] This sequential, link-by-link solution order is a standard and efficient approach for simple planar four-bar and slider-crank mechanisms with a small number of links, though for more complex mechanisms with multiple closed loops or redundant constraints, a full simultaneous matrix solution of all link equilibrium equations together (rather than sequential propagation) is often necessary and is the approach typically implemented in computational kinematic/force analysis software.

### Dynamic Force Analysis via D'Alembert's Principle

For a link undergoing acceleration (linear acceleration of its center of mass $a_G$ and angular acceleration $\alpha$), D'Alembert's principle converts the dynamic problem into an equivalent static equilibrium problem by adding **inertial force and inertial torque** terms directly onto the free body diagram, applied at (or referenced to) the link's center of mass:

$$\mathbf{F}_{\text{inertia}} = -m\mathbf{a}_G$$



$$M_{\text{inertia}} = -I_G \alpha$$

where $m$ is the link's mass, $I_G$ is its mass moment of inertia about its own center of mass, and the negative signs indicate these are **reversed-effective forces** — acting opposite to the actual acceleration direction — which is the convention that allows the standard static equilibrium equations ($\sum F = 0$, $\sum M = 0$) to be applied directly to the augmented FBD (link forces plus applied loads plus these inertial terms) exactly as in a static problem, rather than requiring the different form $\sum F = ma$.

**Practical significance:** this is precisely why dynamic force analysis of a linkage (e.g., determining actual bearing loads and required motor torque in a high-speed mechanism, where link accelerations are significant) can reuse the *same* FBD construction and equilibrium-equation-solving methodology developed for static analysis — the only addition is including the D'Alembert inertial force/torque terms on each moving link's diagram, computed from a prior kinematic (velocity/acceleration) analysis of the mechanism at the position of interest.

### Worked Example — FBD of a Connecting Rod as a Two-Force Member

Consider a simple slider-crank mechanism's connecting rod, pinned at one end to the crank (point A) and at the other end to a sliding piston/slider (point B), with **no other force applied to the rod itself** (its own weight is neglected for this illustrative static case, or alternatively assumed negligible compared to the transmitted forces).

Because the only two forces on this link act at pins A and B, static equilibrium requires:

$$F_A = F_B \quad \text{(equal magnitude)}$$

directed along the line **A-B** (the rod's own axis), and opposite in sense (one pin pushes/pulls the rod, the other pin experiences the equal and opposite reaction). If the piston is known to require a force $F_B = 1{,}200\text{ N}$ along the cylinder axis to overcome the process load at this instant, and the rod happens to make an angle of 15° with the cylinder axis at this crank position, the force transmitted through the rod (along its own axis, per the two-force-member rule) has magnitude:

$$F_{\text{rod}} = \frac{F_B}{\cos(15°)} = \frac{1{,}200}{0.9659} \approx 1{,}242\text{ N}$$

with the **component perpendicular to the cylinder axis** — $F_{\text{rod}}\sin(15°) \approx 321\text{ N}$ — reacted by the slider's guideway (a prismatic joint reaction, per the joint-type reaction rule above), illustrating how the two-force-member simplification directly produces the slider side-load, a quantity of direct practical importance in slider-crank mechanism bearing/guideway design.

### Illustration — FBD Construction for a Three-Link Mechanism

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" font-family="sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Free Body Diagram Isolation (svg_diagram)</text>

<g>
<text x="140" y="55" text-anchor="middle" font-size="12" font-weight="bold">Assembled Mechanism</text>
<circle cx="100" cy="150" r="5" fill="#333" />
<line x1="100" y1="150" x2="170" y2="110" stroke="#2b5d8a" stroke-width="4" />
<circle cx="170" cy="110" r="4" fill="#333" />
<line x1="170" y1="110" x2="230" y2="180" stroke="#a84300" stroke-width="4" />
<circle cx="230" cy="180" r="4" fill="#333" />
<rect x="220" y="180" width="40" height="24" fill="#90a4ae" stroke="#333" />
<line x1="100" y1="150" x2="60" y2="150" stroke="#333" stroke-width="2" />
<text x="100" y="170" text-anchor="middle" font-size="9">O</text>
<text x="170" y="100" text-anchor="middle" font-size="9">A</text>
<text x="230" y="200" text-anchor="middle" font-size="9">B</text>
</g>

<g>
<text x="480" y="55" text-anchor="middle" font-size="12" font-weight="bold">Isolated Coupler (Two-Force Member)</text>
<line x1="420" y1="150" x2="540" y2="150" stroke="#a84300" stroke-width="4" />
<circle cx="420" cy="150" r="4" fill="#333" />
<circle cx="540" cy="150" r="4" fill="#333" />
<line x1="400" y1="150" x2="420" y2="150" stroke="#333" stroke-width="2" marker-end="url(#farr1)" />
<text x="390" y="140" font-size="10">F_A</text>
<line x1="560" y1="150" x2="540" y2="150" stroke="#333" stroke-width="2" marker-end="url(#farr2)" />
<text x="565" y="140" font-size="10">F_B</text>
<text x="480" y="200" text-anchor="middle" font-size="10">F_A = F_B, collinear along A-B</text>
</g>
</svg>

### Analysis Procedure Flow

```mermaid
flowchart TD
    A[Identify all links, joints, and externally applied loads in the mechanism] --> B[Classify each joint: pin, prismatic, fixed, or contact]
    B --> C[Identify any two-force members: forces at exactly two points, no other load]
    C --> D[Draw isolated FBD for each link with appropriate joint reaction unknowns]
    D --> E{Dynamic analysis required?}
    E -->|Yes| F[Perform kinematic analysis: obtain a_G and alpha for each link]
    F --> G[Add D'Alembert inertial force -m*a_G and inertia torque -I_G*alpha to each FBD]
    E -->|No| H[Proceed with static FBDs only]
    G --> I[Apply sum Fx=0, sum Fy=0, sum M=0 per link]
    H --> I
    I --> J[Solve system starting from fewest-unknown link, propagate to remaining links]
    J --> K[Extract required actuator torque and all joint bearing reaction loads]
```

**Related Topics**

- D'Alembert's principle and inertial force/torque formulation
- Two-force and three-force member simplifications in mechanism analysis
- Kinematic velocity and acceleration analysis (prerequisite for dynamic FBDs)
- Slider-crank mechanism force analysis and piston side-load calculation
- Matrix methods for simultaneous multi-link equilibrium solution
- Shaking force and shaking moment transmitted to the mechanism's ground/frame
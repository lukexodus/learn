## Definitions of Machines, Mechanisms, and Structures

### Overview

Mechanical systems are classified according to their function, degrees of freedom, and the nature of relative motion between their constituent parts. The three foundational categories—machines, mechanisms, and structures—form the conceptual basis of kinematic and dynamic analysis in mechanical engineering.

### Definitions

#### Structure

A structure is an assembly of resistant bodies connected by joints, designed to carry loads without producing any useful relative motion between its members. The degrees of freedom (DOF) of a structure is zero or negative (over-constrained).

$$DOF = 0$$

**Key Points**

- No relative motion is intended between links
- Purpose is load-bearing and force transmission, not motion transmission
- Examples: bridge trusses, building frames, machine bases

#### Mechanism

A mechanism is a kinematic chain in which at least one link is fixed (the frame), and the remaining links are constrained such that they can move relative to one another with a determinate, predictable motion. A mechanism has a positive number of degrees of freedom, typically $DOF = 1$ for a single-input system.

**Key Points**

- Transmits or transforms motion (and force) from an input link to an output link
- Concerned primarily with motion, not with power capacity
- Examples: four-bar linkage, cam-follower system, gear train, slider-crank mechanism

#### Machine

A machine is a mechanism, or a combination of mechanisms, that transmits or modifies force and motion to perform useful mechanical work. A machine incorporates one or more mechanisms but is distinguished by its capacity to do work against a resistance (i.e., it handles significant forces/torques, not just motion).

**Key Points**

- Performs work: transforms input energy into useful output work
- Built from one or more mechanisms as its motion-generating substructure
- Examples: internal combustion engine, lathe, robotic manipulator, punch press

### Comparative Distinction

| Criterion | Structure | Mechanism | Machine |
| --- | --- | --- | --- |
| Degrees of Freedom | $DOF \leq 0$ | $DOF \geq 1$ | $DOF \geq 1$ |
| Relative motion between links | None (rigid assembly) | Yes, constrained/determinate | Yes, constrained/determinate |
| Primary function | Resist loads, maintain shape | Transmit/transform motion | Transmit/transform motion **and** force to do work |
| Energy transformation | Not applicable | Motion only, negligible work | Converts input energy into useful output work |
| Example | Roof truss | Four-bar linkage | Internal combustion engine |

### Degrees of Freedom: The Gruebler Criterion

The classification above is formalized using the planar mobility equation (Gruebler's equation), which computes the number of degrees of freedom $DOF$ for a planar kinematic chain:

$$DOF = 3(n-1) - 2j_1 - j_2$$

Where:

- $n$ = total number of links (including the fixed/ground link)
- $j_1$ = number of lower pairs (full joints, 1 DOF constraint each, e.g., revolute or prismatic joints)
- $j_2$ = number of higher pairs (half joints, e.g., cam-follower or gear contact, allowing 2 DOF of relative motion)

**Example**

Consider a four-bar linkage: $n = 4$ links, all four joints are revolute (lower pairs), so $j_1 = 4$, $j_2 = 0$.

$$DOF = 3(4-1) - 2(4) - 0 = 9 - 8 = 1$$

A single degree of freedom confirms this is a mechanism: one input (e.g., rotation of the crank) fully determines the motion of every other link.

If an additional link and joint were added such that $n = 4$ became fully triangulated (e.g., a triangular truss bracket with $n=3$, $j_1=3$):

$$DOF = 3(3-1) - 2(3) = 6 - 6 = 0$$

$DOF = 0$ indicates a structure — the assembly is rigid, and no member can move relative to another without deforming or breaking a joint.

### Kinematic Chain as the Underlying Concept

Both mechanisms and machines are built upon a kinematic chain, an interconnected series of rigid bodies (links) joined by kinematic pairs (joints) that permit relative motion. A kinematic chain becomes:

- A mechanism when one link is designated as fixed (the frame) and $DOF \geq 1$
- A structure when the connectivity yields $DOF \leq 0$

**Diagram: Classification Flow**

```mermaid
flowchart TD
    A[Assembly of Rigid Links + Joints] --> B{Compute DOF via Gruebler's Equation}
    B -->|DOF <= 0| C[Structure]
    B -->|DOF >= 1| D{Fix one link as frame}
    D --> E[Mechanism: transmits motion]
    E --> F{Designed to transmit significant force/perform work?}
    F -->|No, motion only| E
    F -->|Yes| G[Machine: transmits motion AND does useful work]
```

### Illustrative Comparison (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 260">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Structure vs. Mechanism vs. Machine (svg_diagram)</text>

<g>
<text x="110" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="#333">Structure (DOF = 0)</text>
<polygon points="60,200 160,200 110,110" fill="none" stroke="#2b6cb0" stroke-width="4" />
<circle cx="60" cy="200" r="6" fill="#2b6cb0" />
<circle cx="160" cy="200" r="6" fill="#2b6cb0" />
<circle cx="110" cy="110" r="6" fill="#2b6cb0" />
<text x="110" y="225" text-anchor="middle" font-size="11" fill="#555">Rigid, no relative motion</text>
</g>

<g>
<text x="380" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="#333">Mechanism (DOF = 1)</text>
<line x1="320" y1="200" x2="320" y2="140" stroke="#c05621" stroke-width="4" />
<line x1="320" y1="140" x2="400" y2="110" stroke="#c05621" stroke-width="4" />
<line x1="400" y1="110" x2="440" y2="200" stroke="#c05621" stroke-width="4" />
<line x1="320" y1="200" x2="440" y2="200" stroke="#999" stroke-width="4" stroke-dasharray="6,4" />
<circle cx="320" cy="200" r="6" fill="#c05621" />
<circle cx="320" cy="140" r="6" fill="#c05621" />
<circle cx="400" cy="110" r="6" fill="#c05621" />
<circle cx="440" cy="200" r="6" fill="#c05621" />
<text x="380" y="225" text-anchor="middle" font-size="11" fill="#555">Four-bar: input crank drives output</text>
</g>

<g>
<text x="640" y="55" text-anchor="middle" font-size="13" font-weight="bold" fill="#333">Machine (DOF = 1, does work)</text>
<rect x="600" y="150" width="20" height="50" fill="#2f855a" />
<line x1="610" y1="150" x2="660" y2="120" stroke="#2f855a" stroke-width="4" />
<line x1="660" y1="120" x2="690" y2="200" stroke="#2f855a" stroke-width="4" />
<circle cx="610" cy="150" r="5" fill="#1a3d29" />
<circle cx="660" cy="120" r="5" fill="#1a3d29" />
<circle cx="690" cy="200" r="5" fill="#1a3d29" />
<rect x="675" y="195" width="30" height="15" fill="#4a5568" />
<text x="650" y="225" text-anchor="middle" font-size="11" fill="#555">Slider-crank: converts motion to work output</text>
</g>
</svg>

### Practical Classification Examples

- **Bicycle frame**: structure ($DOF = 0$); it maintains rider and component geometry with no intended relative link motion.
- **Bicycle steering linkage (handlebar–fork–frame)**: mechanism; transmits rotational input to change wheel direction with negligible load-bearing role in the classification sense.
- **Bicycle drivetrain (crank–chain–sprocket–wheel)**: machine; converts pedaling force and motion into propulsive work against rolling resistance and load.
- **Scissor jack**: mechanism when unloaded (pure kinematic analysis), reclassified functionally as a machine when actively lifting a load, since it is then doing work against a resistive force.

[Inference] This last example illustrates that the machine/mechanism boundary is partly functional and contextual: the same kinematic chain can be analyzed purely kinematically (as a mechanism) or in terms of force transmission and work (as a machine), depending on the analysis objective.

### Related Topics

- Degrees of freedom and Gruebler's/Kutzback's equation in planar and spatial linkages
- Kinematic pairs: lower pairs vs. higher pairs classification
- Link, joint, and kinematic chain terminology
- Grashof's criterion for four-bar linkage mobility
- Statically determinate vs. indeterminate structures
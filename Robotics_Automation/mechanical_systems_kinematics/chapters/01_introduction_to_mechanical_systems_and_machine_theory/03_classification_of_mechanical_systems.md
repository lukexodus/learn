## Classification of Mechanical Systems


### Overview

Mechanical systems can be classified along multiple independent axes: by the nature of constituent links, by the type of motion produced, by degrees of freedom and spatial extent, by the number of independent inputs, and by whether motion is achieved through rigid-body kinematics or elastic deformation. A single mechanism is typically described using several of these axes simultaneously.

### Classification by Link Rigidity

#### Rigid-Body Mechanisms

Rigid-body mechanisms consist of links assumed to be non-deformable under load, with all relative motion occurring exclusively at discrete joints (kinematic pairs).

**Key Points**

- Motion analysis relies on rigid-body kinematics: fixed distances between points on the same link
- Dominant paradigm in classical mechanism design (linkages, gear trains, cam systems)

#### Compliant Mechanisms

Compliant mechanisms achieve some or all of their motion through elastic deformation of flexible members rather than through discrete joints.

**Key Points**

- Eliminate friction, backlash, and wear associated with pin joints
- Motion and force transmission are coupled to material stiffness, requiring combined kinematic and structural (finite-element) analysis
- Examples: flexure hinges in precision instruments, compliant grippers in MEMS devices

### Classification by Motion Domain

#### Planar Mechanisms

All points on all links move in parallel planes. Planar mechanisms are the most extensively studied class due to tractable graphical and analytical synthesis methods.

$$DOF = 3(n-1) - 2j_1 - j_2 \quad \text{(Gruebler's equation)}$$

- Examples: four-bar linkage, slider-crank mechanism, planar cam-follower systems

#### Spherical Mechanisms

All points on all links move on concentric spherical surfaces; all joint axes intersect at a single common point (the center of the sphere).

- Example: universal (Hooke's) joint, spherical four-bar linkage

#### Spatial Mechanisms

Points on links move through general three-dimensional space with no planar or spherical constraint. Spatial mechanisms require the general mobility equation:

$$DOF = 6(n-1) - \sum_{i=1}^{j}(6-f_i)$$

- Examples: robotic manipulator arms, Stewart platform (6-DOF parallel spatial mechanism), spatial slider-crank mechanisms

### Classification by Degrees of Freedom

| Class | DOF | Description |
| --- | --- | --- |
| Structure | $DOF \leq 0$ | No relative motion possible; over- or exactly-constrained |
| Constrained mechanism | $DOF = 1$ | Single input fully determines all link positions (most common industrial case) |
| Multi-DOF mechanism | $DOF \geq 2$ | Requires multiple independent inputs to fully determine configuration (e.g., robotic manipulators) |
| Underconstrained/unconstrained chain | Excess mobility without control | Motion is indeterminate absent additional inputs or constraints |

### Classification by Kinematic Chain Topology

#### Open Kinematic Chains

Links are connected in a serial sequence with at least one link connected to only a single neighboring link (an open end).

- Example: robotic serial manipulator arm, human arm (as a kinematic analogy)
- **Key Points**: large workspace, but lower structural stiffness and accumulated positioning error along the chain

#### Closed Kinematic Chains

Every link connects to at least two other links, forming one or more closed loops.

- Example: four-bar linkage, slider-crank mechanism
- **Key Points**: higher stiffness and load capacity than open chains of comparable size; motion often more constrained per input

#### Parallel Mechanisms

A specific closed-chain topology in which the end effector is connected to the fixed base by multiple independent kinematic chains (limbs) acting in parallel.

- Example: Stewart platform, Delta robot
- **Key Points**: high stiffness-to-weight ratio and precision; smaller and more complex workspace geometry compared to serial manipulators

### Classification by Function (Motion Transformation Type)

Following Robert Willis's original 19th-century classification framework, mechanisms are categorized by the type of motion conversion performed:

| Input Motion | Output Motion | Example Mechanism |
| --- | --- | --- |
| Rotary | Rotary | Gear train, belt-and-pulley drive |
| Rotary | Reciprocating (translating) | Slider-crank (piston) mechanism |
| Reciprocating | Rotary | Crank mechanism (reverse of above) |
| Rotary | Oscillating | Cam-follower with oscillating follower, crank-rocker four-bar |
| Rotary (continuous) | Rotary (intermittent) | Geneva mechanism, ratchet-and-pawl |

### Classification by Number of Inputs

- **Single-DOF (single-input) mechanisms**: one actuator fully determines system configuration; dominant in classical machine design (e.g., automotive valve trains, four-bar linkages)
- **Multi-input mechanisms**: require coordinated control of multiple independent actuators; dominant in robotics and modern automated machinery (e.g., 6-axis industrial robot arms)

### Classification by Joint (Kinematic Pair) Type

Mechanisms are also distinguished by whether their constituent joints are lower pairs (surface contact, 1 DOF constraint per joint in planar analysis — e.g., revolute, prismatic) or higher pairs (point/line contact, 2 DOF of relative motion — e.g., cam-follower, meshing gear teeth). This distinction directly affects the $j_1$ and $j_2$ terms in Gruebler's equation and is treated in detail under kinematic pair classification.

### Classification Diagram

```mermaid
flowchart TD
    A[Mechanical System] --> B{Link deformation?}
    B -->|Rigid links only| C[Rigid-Body Mechanism]
    B -->|Elastic deformation| D[Compliant Mechanism]
    C --> E{Motion domain}
    E -->|Parallel planes| F[Planar Mechanism]
    E -->|Concentric spheres| G[Spherical Mechanism]
    E -->|General 3D space| H[Spatial Mechanism]
    C --> I{Chain topology}
    I -->|Serial, open ends| J[Open Kinematic Chain]
    I -->|Closed loop| K[Closed Kinematic Chain]
    K --> L{Multiple limbs to end effector?}
    L -->|Yes| M[Parallel Mechanism]
    L -->|No| N[Single-Loop Mechanism e.g. four-bar]
```

### Practical Example: Multi-Axis Classification

A robotic Delta parallel pick-and-place arm illustrates simultaneous classification across axes: it is a rigid-body mechanism (assuming negligible link flexibility), operating in the spatial motion domain, structured as a parallel closed kinematic chain, with multi-DOF (typically 3 translational DOF), requiring three coordinated rotary inputs — a categorization distinct from a serial 6-axis industrial arm, which is an open-chain spatial multi-DOF mechanism.

[Inference] Because these classification axes are independent, a comprehensive engineering description of any mechanical system generally requires specifying its position along each axis rather than assigning it to a single category label.

### Related Topics

- Kinematic pair classification: lower pairs vs. higher pairs
- Degrees-of-freedom analysis via Gruebler/Kutzbach criteria
- Serial vs. parallel manipulator kinematics in robotics
- Compliant mechanism design and flexure hinges
- Denavit-Hartenberg parameterization for spatial open chains
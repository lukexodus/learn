## Mechanism Analysis and Synthesis


### Overview and Distinction

Mechanism analysis and mechanism synthesis represent the two complementary directions of mechanism engineering. Analysis takes a fully defined mechanism (known link lengths, joint types, and configuration) and determines its resulting motion, forces, or dynamic behavior. Synthesis works in the opposite direction: starting from a desired motion, path, or function, it determines the link lengths, joint locations, and mechanism topology required to produce that behavior. Both disciplines rely on the same underlying kinematic and dynamic theory but are applied at different stages of the design process — synthesis typically precedes analysis, since a mechanism must first be dimensioned before its detailed motion and forces can be verified.

### Mechanism Analysis

**Position (Displacement) Analysis**

- Determines the location and orientation of every link in a mechanism for a given input position, typically the crank or driving link angle.
- Performed via graphical construction, analytical vector-loop equations (using complex number or matrix notation), or numerical iterative solution for mechanisms too complex for closed-form solutions.
- Forms the necessary first step before velocity, acceleration, or force analysis, since those depend on the instantaneous geometric configuration.

**Velocity and Acceleration Analysis**

- Obtained by successive differentiation of the position (vector loop) equations with respect to time, or through graphical velocity/acceleration polygon construction.
- Provides the instantaneous velocity and acceleration of every link and point of interest (such as a coupler point) as a function of input crank angle, essential for downstream dynamic force calculations and for verifying the mechanism meets required output speed/acceleration specifications.

**Force and Torque Analysis**

- **Static Force Analysis**: Determines the forces and torques in each link and joint assuming negligible inertial effects (valid for slow-moving or heavily loaded low-speed mechanisms), typically solved using free-body diagrams of each link and the principle of superposition or matrix methods for the full linkage system.
- **Dynamic Force Analysis**: Incorporates inertial forces and moments (from each link's mass, mass moment of inertia, and center-of-mass acceleration) using D'Alembert's principle or the Newton-Euler equations, essential for mechanisms operating at speeds where inertial loading is significant relative to static/external loads (most high-speed machinery).
- **Shaking Force and Shaking Moment Analysis**: Determines the net unbalanced force and moment transmitted from the moving mechanism into its frame/foundation, critical for vibration and mounting design; mechanisms can be partially or fully balanced by adding counterweights to reduce shaking forces.

**Mobility Analysis**

- Confirms the number of degrees of freedom of a mechanism using Grübler's/Kutzbach's equation before detailed kinematic analysis proceeds, ensuring the mechanism is neither overconstrained (statically indeterminate, $M<1$, potentially locking or requiring compliant members) nor underconstrained (mechanism with excess freedom, $M>$ intended input count, producing unpredictable motion).

### Mechanism Synthesis

**Type Synthesis**

- The selection of the mechanism category and topology (number of links, joint types, and their arrangement) best suited to achieve a required motion characteristic, performed before any specific dimensions are assigned.
- Involves choosing, for example, between a four-bar linkage, a cam-follower mechanism, a six-bar linkage, or a geared mechanism, based on the required motion type (continuous rotation, oscillation, dwell requirements, path complexity) and practical constraints (space, cost, manufacturing complexity, precision).

**Dimensional Synthesis**

- Given a chosen mechanism type, determines the specific link lengths, pivot locations, and other dimensional parameters required to achieve a specified motion objective. Dimensional synthesis is generally categorized into three classical problem types:
  - **Function Generation**: Designing the mechanism so the output link's motion (angle or displacement) follows a specified mathematical relationship to the input link's motion across a defined range (e.g., output angle proportional to the logarithm of input angle, for an analog computing or instrument-linkage application).
  - **Path Generation**: Designing the mechanism so a specific point (typically a coupler point) traces a prescribed path or curve, without regard to the timing or correspondence between input position and path position.
  - **Motion Generation**: Designing the mechanism so a specific rigid body (often the coupler link itself) passes through a prescribed sequence of positions and orientations, controlling both the path and the orientation of the moving body at each point — the most constrained and generally most complex of the three synthesis problem types.

**Precision Point (Precision Position) Methods**

- Classical analytical synthesis technique in which the mechanism is designed to satisfy the desired output exactly at a limited number of discrete "precision points" (positions), typically 3 to 5, accepting some deviation from the ideal output between those points.
- For three-position function or motion generation, closed-form analytical solutions exist (e.g., via the standard-form synthesis equations solving for link lengths given three precision positions); higher numbers of precision points generally require iterative or graphical methods, or accept an approximate (least-squares) fit rather than an exact match at every point.
- Chebyshev spacing of precision points (points spaced according to Chebyshev polynomial roots rather than uniformly) is commonly used to minimize the maximum structural error (deviation from the ideal continuous curve) between precision points.

**Optimization-Based Synthesis**

- Formulates dimensional synthesis as a numerical optimization problem: define an objective function (e.g., minimize the sum of squared deviation between the actual and desired output over the full motion range, or minimize mechanism size, or maximize the minimum transmission angle) subject to constraints (Grashof condition, transmission angle limits, link length ratios, space envelope).
- Solved using nonlinear programming, genetic algorithms, or other numerical optimization techniques, particularly valuable when more than the small number of precision points solvable in closed form must be satisfied, or when multiple competing objectives (accuracy, transmission angle, compactness) must be balanced simultaneously.
- Increasingly the dominant approach in modern computer-aided mechanism design, since it allows the designer to directly target a continuous desired motion curve rather than a handful of discrete precision points.

**Coupler Curve Atlas / Database Methods**

- For path generation problems, catalogs (atlases) of coupler curves generated from a systematic range of four-bar link length ratios can be searched or matched against a desired target path shape, historically compiled as printed atlases (e.g., the Hrones and Nelson atlas) and now implemented as searchable computational databases, providing an initial candidate linkage design that can subsequently be refined through optimization.

### The Analysis-Synthesis Design Loop

In practice, mechanism design proceeds iteratively rather than as a single one-directional synthesis step:

1. Type synthesis selects a candidate mechanism topology based on functional requirements.
2. Dimensional synthesis (precision-point or optimization-based) produces an initial set of link dimensions.
3. Full kinematic analysis (position, velocity, acceleration) verifies the resulting motion against the complete design specification, not just the discrete precision points used in synthesis.
4. Force and dynamic analysis checks bearing loads, shaking forces, and required actuator torque.
5. If any check fails (excessive structural error between precision points, unacceptable transmission angle, excessive shaking force, or Grashof condition violated), the dimensions (or occasionally the mechanism type) are revised and the analysis repeated.

This iterative loop reflects that closed-form dimensional synthesis solutions typically guarantee exact behavior only at the chosen precision points; full-range performance verification through analysis remains essential even after a synthesis solution has been obtained.

### Example

A function-generation mechanism is required so a four-bar linkage's output rocker angle $\theta_4$ approximates $\theta_4 = 2\theta_2$ (double the input crank angle) across a 60° input range. The designer selects three precision points across this range (using Chebyshev spacing to minimize structural error), applies the standard three-position analytical synthesis equations to solve for the link lengths and pivot locations, and then performs full-range kinematic analysis at 1° increments across the entire 60° input sweep. This analysis reveals the actual output deviates from the ideal $2\theta_2$ relationship by up to 1.5° between precision points — the expected structural error inherent to a three-precision-point synthesis solution — which the designer judges acceptable against the application's tolerance, avoiding the need for a higher-order optimization-based re-synthesis.

### Mechanism Design Process Flow

```mermaid
flowchart TD
    A[Define Functional Requirement: Function, Path, or Motion Generation] --> B[Type Synthesis: Select Mechanism Topology]
    B --> C{Dimensional Synthesis Method}
    C -->|Few Precision Points| D[Closed-Form Precision-Point Synthesis]
    C -->|Continuous Target Curve| E[Optimization-Based Synthesis]
    C -->|Path Generation| F[Coupler Curve Atlas / Database Search]
    D --> G[Perform Full-Range Position, Velocity, Acceleration Analysis]
    E --> G
    F --> G
    G --> H{Meets Full Specification?}
    H -->|No| I[Revise Dimensions or Mechanism Type]
    I --> C
    H -->|Yes| J[Dynamic Force and Shaking Force Analysis]
    J --> K[Finalize Mechanism Design]
```

### Key Points

- Analysis determines the motion, velocity, acceleration, and forces of a fully defined mechanism; synthesis determines the mechanism dimensions or topology required to achieve a desired motion.
- Dimensional synthesis problems are classified as function generation, path generation, or motion generation, each with progressively more constrained design requirements.
- Precision-point synthesis provides closed-form solutions matching a small number of discrete positions exactly, while optimization-based synthesis targets a continuous desired curve at the cost of requiring numerical solution methods.
- Real mechanism design proceeds as an iterative loop: synthesize dimensions, then fully analyze across the entire motion range, then revise as needed.
- Structural error (deviation between precision points) is an inherent characteristic of classical precision-point synthesis and must be checked against application tolerances during the analysis phase.

**Related Topics**

- Four-bar and planar linkage fundamentals
- Precision point synthesis and Chebyshev spacing methods
- Optimization algorithms for mechanism dimensional synthesis
- Dynamic force analysis and mechanism balancing (shaking force/moment reduction)
- Coupler curve atlases and path generation databases
- Cam-follower system fundamentals as an alternative synthesis approach
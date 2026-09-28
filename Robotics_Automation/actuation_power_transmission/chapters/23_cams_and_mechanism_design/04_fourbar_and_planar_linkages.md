## Four-Bar and Planar Linkages


### Definition and Role in Mechanism Design

A planar linkage is an assembly of rigid links connected by joints, all constrained to move in parallel planes, used to transform an input motion (typically rotation of a crank) into a desired output motion at another point in the mechanism. The four-bar linkage is the simplest and most fundamental closed-loop planar linkage capable of producing complex, non-uniform motion from simple rotational input, and serves as the basis from which many more elaborate linkage mechanisms are derived or analyzed.

### Basic Four-Bar Linkage Components

A planar four-bar linkage consists of four rigid links connected in a closed loop by four revolute (pin) joints:

- **Frame (Ground Link)**: The fixed link, providing the two fixed pivot points about which the mechanism operates.
- **Crank (Input Link)**: The link connected to the frame that is driven, often capable of full rotation.
- **Coupler (Floating Link)**: The link connecting the crank to the follower/rocker; it does not connect directly to the frame and undergoes complex planar motion (both translation and rotation).
- **Follower/Rocker (Output Link)**: The link connected to the frame on the opposite side from the crank, delivering the output motion.

### Degrees of Freedom (Grübler's Equation)

The mobility (number of independent degrees of freedom) of a planar linkage is determined using Grübler's equation (also called the Kutzbach criterion for planar mechanisms):

$$M = 3(n-1) - 2j_1 - j_2$$

Where:

- $n$ = total number of links, including the fixed frame
- $j_1$ = number of full (single-degree-of-freedom) joints, such as revolute (pin) or prismatic (sliding) joints
- $j_2$ = number of half (two-degree-of-freedom) joints, such as a cam-follower rolling/sliding contact or a pin-in-slot joint

For the standard four-bar linkage: $n=4$, $j_1=4$ (four revolute joints), $j_2=0$:

$$M = 3(4-1) - 2(4) - 0 = 9 - 8 = 1$$

A mobility of 1 confirms the classic four-bar linkage is a single-degree-of-freedom mechanism — a single input (rotation of the crank) fully determines the position of every other link in the mechanism, which is precisely why it is useful as a motion-generating device driven by a single motor or actuator.

### Grashof's Criterion

Grashof's law determines whether a four-bar linkage permits any link to complete a full revolution relative to another link, based purely on the link lengths, independent of which link is chosen as frame, input, or output. Let $s$, $l$, $p$, $q$ denote the shortest, longest, and two intermediate link lengths respectively. The linkage is **Grashof** if:

$$s + l \leq p + q$$

**Grashof Linkage Classifications** (when $s+l < p+q$ strictly, i.e., a true Grashof linkage):

- **Crank-Rocker**: The shortest link is adjacent to the frame and becomes the crank, capable of full rotation, while the link opposite the frame oscillates (rocks) through a limited arc as output. This is the most common configuration for continuous-rotation-input, oscillating-output applications (e.g., windshield wiper mechanisms).
- **Double-Crank (Drag-Link)**: The shortest link is the frame itself; both links adjacent to the frame can rotate fully, producing a non-uniform rotational output from a uniform rotational input.
- **Double-Rocker (Rocker-Rocker)**: The shortest link is the coupler (opposite the frame); neither link connected to the frame can complete a full rotation, and both oscillate, while the coupler itself may complete a full rotation relative to the other links.

**Non-Grashof Linkage** (when $s+l > p+q$): No link can complete a full revolution relative to any other link; all relative motions are oscillatory. Such linkages are termed triple-rocker mechanisms.

**Special (Change-Point) Case** ($s+l = p+q$ exactly): The linkage reaches a configuration where all four links become collinear (a "change point"), at which the mechanism's behavior can become indeterminate or transition between Grashof configurations; special design attention (or an auxiliary link) is typically required to reliably control behavior through this configuration.

### Kinematic Analysis Methods

**Graphical (Position) Analysis**

- Uses geometric construction (compass-and-straightedge or CAD-based equivalent) to determine coupler and follower position for a given crank angle, by intersecting circles of known radius (link lengths) centered at known pivot points.
- Useful for quick visualization and verification but limited in precision and impractical for generating full-cycle velocity/acceleration data by hand.

**Analytical (Vector Loop) Method**

The linkage is represented as a closed vector loop, with each link expressed as a position vector at its instantaneous angle:

$$\vec{r_2} + \vec{r_3} = \vec{r_1} + \vec{r_4}$$

Resolving into real and imaginary (or x-y) components using complex number notation (each link $i$ represented as $r_i e^{j\theta_i}$) yields two scalar equations that can be solved for the two unknown angles (coupler angle $\theta_3$ and follower angle $\theta_4$) given the known crank angle $\theta_2$ and fixed link lengths — typically resulting in a closed-form or semi-closed-form solution via the tangent half-angle substitution, yielding up to two valid assembly configurations (open and crossed) for any given crank angle.

**Velocity and Acceleration Analysis**

Differentiating the vector loop equation with respect to time yields the velocity loop equation, and a second differentiation yields the acceleration loop equation. These are typically solved as a system of linear equations (in the unknown angular velocities $\dot\theta_3$, $\dot\theta_4$, then angular accelerations $\ddot\theta_3$, $\ddot\theta_4$) once position analysis has been completed for a given crank angle, and are repeated incrementally across a full crank rotation to generate complete motion, velocity, and acceleration profiles for the coupler and follower.

### Coupler Curves and Motion Generation

Every point fixed to the coupler link traces a distinct closed curve (the **coupler curve**) as the crank completes a full rotation, and the shape of this curve depends on the specific point's location on the coupler and the overall link length ratios. Coupler curves can range from simple ovals to curves with cusps, near-straight-line segments, or figure-eight-like loops, making the coupler point a versatile source of complex output motion for a single rotary input.

- **Straight-Line Mechanisms**: Certain classical four-bar (and related six-bar) linkage proportions produce a coupler point that traces an approximately straight line over a portion of its path (e.g., the Watt's linkage, Chebyshev linkage, and Hoekens linkage), historically significant for guiding motion without a sliding joint before precision linear bearings were widely available, and still used where a compact approximate-straight-line motion is preferred over a true prismatic joint.
- **Parallel-Motion Mechanisms**: Linkage proportions (such as a parallelogram four-bar) designed so the coupler link maintains a constant orientation throughout its motion, useful for applications requiring a platform or tool to translate without rotating (e.g., some drafting mechanisms and pantograph-based devices).

### Other Common Planar Linkage Forms

- **Slider-Crank Mechanism**: A four-bar linkage variant in which one revolute joint is replaced by a prismatic (sliding) joint, converting rotary crank motion into linear reciprocating output (or vice versa); the fundamental mechanism underlying internal combustion engine piston-connecting-rod-crankshaft assemblies and many reciprocating pumps and compressors.
- **Scotch Yoke**: A specialized slider-crank variant producing pure simple harmonic linear output motion from constant rotary input, using a pin-in-slot (half) joint rather than a connecting rod.
- **Six-Bar Linkages (Watt and Stephenson types)**: Formed by combining two four-bar loops (sharing a common link), providing additional design freedom to achieve dwell characteristics, extended straight-line motion, or more complex coupler curves than a simple four-bar can produce alone.
- **Pantograph**: A parallelogram-based linkage used to reproduce a traced motion at a scaled size (enlarged or reduced) and/or inverted orientation, historically used for engraving, drafting duplication, and in some robotic and surgical manipulator designs.

### Transmission Angle

The transmission angle $\mu$ is the angle between the coupler link and the follower (output) link at any instant; it is a key indicator of the mechanical advantage and smoothness of force transmission through the linkage. A transmission angle close to 90° indicates efficient force transfer with low bearing side loads, while a transmission angle approaching 0° or 180° indicates the mechanism is near a locked (dead-center-like) configuration, where a large input force produces little useful output force/torque and bearing loads become excessive.

[Inference] As a general design guideline, many practitioners aim to keep the transmission angle within roughly 40°–140° throughout the full range of motion to maintain acceptable force transmission efficiency, though the specific acceptable range depends on the required output torque, the friction present in the joints, and the criticality of smooth operation for a given application.

### Example

A crank-rocker windshield wiper linkage uses link lengths of: frame (fixed) = 100 mm, crank = 30 mm, coupler = 90 mm, follower = 80 mm. Checking Grashof's criterion with $s=30$ (crank, shortest), $l=100$ (frame, longest), $p=90$, $q=80$:

$$s + l = 30 + 100 = 130 \qquad p + q = 90+80 = 170$$

Since $130 < 170$, the linkage is Grashof, and since the shortest link (crank) is adjacent to the frame, this confirms a crank-rocker configuration: the crank can rotate fully (driven continuously by the wiper motor) while the follower oscillates through a limited arc, producing the back-and-forth wiping motion at the output link.

### Four-Bar Linkage Configuration (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 260">
<text x="250" y="20" font-size="14" text-anchor="middle" fill="black">Crank-Rocker Four-Bar Linkage (svg_diagram)</text>
<line x1="80" y1="220" x2="380" y2="220" stroke="black" stroke-width="2" />
<text x="230" y="240" font-size="11" text-anchor="middle">Frame (Ground Link)</text>
<circle cx="80" cy="220" r="4" fill="black" />
<circle cx="380" cy="220" r="4" fill="black" />
<line x1="80" y1="220" x2="150" y2="140" stroke="black" stroke-width="2" />
<text x="100" y="175" font-size="10">Crank</text>
<circle cx="150" cy="140" r="4" fill="black" />
<line x1="150" y1="140" x2="330" y2="110" stroke="black" stroke-width="2" />
<text x="240" y="115" font-size="10">Coupler</text>
<circle cx="330" cy="110" r="4" fill="black" />
<line x1="330" y1="110" x2="380" y2="220" stroke="black" stroke-width="2" />
<text x="375" y="170" font-size="10">Follower</text>
</svg>

### Kinematic Analysis Sequence

```mermaid
flowchart TD
    A[Define Link Lengths and Frame Pivots] --> B[Apply Grubler Equation: Confirm Mobility = 1]
    B --> C[Apply Grashof Criterion: Classify Linkage Type]
    C --> D[Vector Loop Position Analysis at Given Crank Angle]
    D --> E[Solve for Coupler and Follower Angles]
    E --> F[Velocity Loop Analysis]
    F --> G[Acceleration Loop Analysis]
    G --> H[Repeat Across Full Crank Rotation]
    H --> I[Generate Coupler Curve and Check Transmission Angle]
```

### Key Points

- The four-bar linkage is the fundamental single-degree-of-freedom planar mechanism, confirmed via Grübler's equation ($M=1$), built from a frame, crank, coupler, and follower connected by four revolute joints.
- Grashof's criterion ($s+l \leq p+q$) determines whether any link can fully rotate, classifying the linkage as crank-rocker, double-crank, double-rocker, or (if violated) triple-rocker.
- Vector loop analysis using complex-number notation is the standard analytical method for position, velocity, and acceleration analysis across a full crank rotation.
- The coupler point traces a unique, often complex curve; specific link proportions yield useful special behaviors such as approximate straight-line or parallel motion.
- Transmission angle indicates force-transfer efficiency and should be kept within an acceptable range throughout the motion cycle to avoid near-locked, high-load configurations.

**Related Topics**

- Slider-crank kinematics and internal combustion engine mechanisms
- Six-bar linkage synthesis (Watt and Stephenson configurations)
- Coupler curve atlas methods and linkage type synthesis
- Transmission angle optimization in linkage design
- Cam-follower system fundamentals as an alternative motion-generation approach
- Dynamic force and torque analysis of linkage mechanisms
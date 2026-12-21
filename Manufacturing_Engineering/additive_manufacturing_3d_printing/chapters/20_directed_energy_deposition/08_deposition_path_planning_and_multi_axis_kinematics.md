## Deposition Path Planning and Multi Axis Kinematics


### Overview

In **Directed Energy Deposition (DED)**, a deposition head delivers material (powder or wire) into a melt pool created by a laser, electron beam, or arc, and a motion system moves the head or the part along a programmed path. Two coupled problems decide whether a part is built successfully:

1. **Path planning**: converting a CAD model into an ordered sequence of deposition paths. This includes slicing the geometry into layers, choosing a fill pattern, spacing the beads, sequencing the paths, and attaching process parameters (power, feed rate, travel speed) to each segment.
2. **Multi-axis kinematics**: determining how the machine's axes must move so that the **tool center point (TCP)** follows that path with the required orientation and speed. This covers forward and inverse kinematics, the choice of machine configuration, singularities, joint limits, and collision avoidance.

Unlike powder-bed fusion, DED has no powder bed supporting the part and no fixed layer height, so the toolpath determines geometry, heat distribution, and defect risk directly. Multi-axis motion also removes two of the limits of planar layering: the need for support structures under overhangs, and the staircase error on inclined surfaces.

**Key Points**

- **Bead geometry drives the plan**: bead width, height, and cross-sectional area (set by feed rate and travel speed) determine layer height and the spacing between neighboring beads.
- **Constant TCP speed is the real requirement**: the process needs a steady speed along the deposit, not steady axis speeds, so the controller must coordinate all axes, including rotary axes.
- **Orientation matters**: the head axis relative to the surface normal, and the part orientation relative to gravity, affect catchment, melt pool shape, and bead profile.
- **Path pattern controls heat and defects**: start/stop points, corners, and turnarounds are where height errors and heat accumulation concentrate.
- **Redundant systems (robot plus positioner) need a resolution strategy**: the extra degrees of freedom can be used to avoid singularities, joint limits, and collisions.
- **Planning must be process-aware**: layer time, interpass temperature, residual stress, and sensor feedback all influence the best path.

### Planning Workflow

```mermaid
flowchart TD
    A[CAD model<br/>STEP or STL] --> B[Orientation and<br/>decomposition planning]
    B --> C[Slicing<br/>planar or non-planar layers]
    C --> D[Toolpath generation<br/>contours, infill, bead spacing]
    D --> E[Process parameter assignment<br/>power, feed rate, speed per segment]
    E --> F[Kinematic solution<br/>inverse kinematics, redundancy resolution]
    F --> G{Reachable, collision-free,<br/>no singularity?}
    G -->|No| H[Modify orientation, sequence,<br/>or split into regions]
    H --> C
    G -->|Yes| I[Process and thermal simulation<br/>optional]
    I --> J[Post-processor<br/>G-code or robot program]
    J --> K[Deposition with<br/>in-process monitoring]
    K --> L[Height and temperature feedback]
    L --> D
```

### Slicing Strategies

Slicing converts the 3D model into a stack of layers, and each layer into a set of closed contours.

| Strategy | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Uniform planar slicing | Parallel planes at constant layer height | Simple, robust, supported by most software | Staircase error on inclined surfaces, overhangs need support or are limited by angle |
| Adaptive planar slicing | Layer height varies with local geometry or required accuracy | Fewer layers in vertical regions, finer layers where surface slope is shallow | Layer height changes are limited by the bead height range the process can produce |
| Non-planar (curved) slicing | Layers follow a curved surface, such as the substrate or part skin | Removes staircase effect, builds on curved substrates, can improve strength along load paths | Requires multi-axis motion, and the process must tolerate changing orientation |
| Conformal (surface-following) slicing | Layers offset from an existing surface, as in cladding or repair | Uniform thickness over complex surfaces | Needs an accurate scan of the surface |
| Multi-directional (decomposition) slicing | Part is split into regions, each sliced along its own build direction | Support-free overhangs, branches built along their axes | Region boundaries need planned interfaces, and re-orienting adds complexity |
| Voxel or volumetric planning | Space is divided into voxels and deposition order planned over them | Handles complex topology | Computationally heavy, not yet universal |

**Staircase error.** For planar slicing with layer thickness $t$, the worst-case cusp height (perpendicular deviation) on a surface whose normal makes angle $\phi$ with the build direction is:

$$c = t\,\lvert\cos\phi\rvert$$

It vanishes on vertical walls ($\phi = 90^\circ$) and is largest on near-horizontal surfaces. Multi-axis deposition reduces it by aligning the layers with the surface.

**Layer height from the process.** For a bead with cross-sectional area $A_b$ laid at center-to-center spacing $d$, the layer height is:

$$t_{layer} = \frac{A_b}{d}$$

and for a parabolic bead profile of width $w$ and height $h$:

$$A_b = \frac{2}{3}\,w\,h$$

### Toolpath Patterns

The schematic below compares three common fill strategies for a square region.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" role="img" font-family="sans-serif">
<title>Deposition Fill Patterns Comparison (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Deposition Fill Patterns (svg_diagram)</text>

<rect x="30" y="50" width="200" height="200" fill="none" stroke="currentColor" stroke-width="2.5" />
<rect x="50" y="70" width="160" height="160" fill="none" stroke="currentColor" stroke-width="2.5" />
<rect x="70" y="90" width="120" height="120" fill="none" stroke="currentColor" stroke-width="2.5" />
<rect x="90" y="110" width="80" height="80" fill="none" stroke="currentColor" stroke-width="2.5" />
<rect x="110" y="130" width="40" height="40" fill="none" stroke="currentColor" stroke-width="2.5" />
<text x="130" y="275" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Contour-parallel</text>
<text x="130" y="293" text-anchor="middle" font-size="11" fill="currentColor">Good edge quality</text>
<text x="130" y="308" text-anchor="middle" font-size="11" fill="currentColor">Gaps at the center</text>

<rect x="280" y="50" width="200" height="200" fill="none" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<polyline points="280,60 480,60 480,85 280,85 280,110 480,110 480,135 280,135 280,160 480,160 480,185 280,185 280,210 480,210 480,235 280,235" fill="none" stroke="orange" stroke-width="2.5" />
<circle cx="280" cy="60" r="5" fill="green" />
<circle cx="280" cy="235" r="5" fill="red" />
<text x="380" y="275" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Zigzag raster</text>
<text x="380" y="293" text-anchor="middle" font-size="11" fill="currentColor">Simple, full coverage</text>
<text x="380" y="308" text-anchor="middle" font-size="11" fill="currentColor">Heat builds at turnarounds</text>

<polyline points="530,60 730,60 730,240 550,240 550,80 710,80 710,220 570,220 570,100 690,100 690,200 590,200 590,120 670,120 670,180 610,180 610,140 650,140" fill="none" stroke="orange" stroke-width="2.5" />
<circle cx="530" cy="60" r="5" fill="green" />
<circle cx="650" cy="140" r="5" fill="red" />
<text x="630" y="275" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Inward spiral</text>
<text x="630" y="293" text-anchor="middle" font-size="11" fill="currentColor">Continuous, no arc stops</text>
<text x="630" y="308" text-anchor="middle" font-size="11" fill="currentColor">Many corners, gap at center</text>
</svg>

Green dots mark path starts and red dots mark path ends in the raster and spiral panels.

| Pattern | Typical use | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Contour-parallel (offset) | Walls, shells, perimeters | Accurate outer boundary, follows geometry | Center voids where offsets collapse, self-intersections need clean-up |
| Zigzag / raster | Solid fill, cladding of flat areas | Simple and predictable coverage | Many start-stop or turnaround points, and bead end effects repeat in the same places |
| Spiral | Cylinders, tubes, axisymmetric parts | No start/stop per layer, steady heat input | Needs a continuous closed path, so it suits few geometries |
| Medial-axis (skeleton) | Thin or variable-width walls | Single bead tracks the center line, width can be varied by speed or power | Width control is limited by the process window |
| Continuous / Eulerian path | Lattices and thin-wall networks | Minimizes arc-on/arc-off events | Graph traversal can force bead overlap at junctions |
| Fractal or space-filling (for example Hilbert-type curves) | Residual stress and heat distribution studies | Short, locally confined segments reduce stress accumulation | Many sharp turns, and deposition speed must drop at corners |
| Hybrid (contour plus infill) | General solid parts | Quality perimeter with efficient interior | Interface between perimeter and infill needs overlap control |

#### Bead spacing and overlap

Adjacent beads must overlap so that no valley between them is left unfilled. With a parabolic bead and a **flat-top (area-conservation) assumption**, each bead contributes a rectangle of width $d$ and height $h$ to the layer, so equating areas gives:

$$d\,h = \frac{2}{3}\,w\,h \quad\Rightarrow\quad d = \frac{2}{3}\,w \approx 0.667\,w$$

Other bead-overlap models in the literature (for example tangent or arc-profile models) report spacings in the range of roughly 0.65 to 0.75 of the bead width. [Inference: the best value depends on bead profile, wetting, and alloy, so it must be validated experimentally.]

To fill a region of width $W$ exactly, the number of beads and the adjusted spacing are:

$$N = \left\lceil \frac{W - w}{d} \right\rceil + 1, \qquad d_{adj} = \frac{W - w}{N - 1}$$

Rounding up the bead count shrinks the spacing slightly, which raises the layer height. The process should be re-tuned (or the parameters adjusted) so the actual layer height matches the planned one.

#### Corners, starts, stops, and junctions

- **Corners**: the head slows at a corner while material feed would otherwise continue, which overfills the corner. Slowing the TCP below the programmed speed without adjusting the feed rate raises the bead area locally.
- **Feed synchronization**: to keep the deposited cross-section constant while the speed $v(t)$ changes, scale the feed rate (or modulate the energy) with speed:

$$\dot{m}(t) = \dot{m}_0\,\frac{v(t)}{v_0}$$

- **Start and stop points**: arc or laser starts tend to produce a dip (cold start) or hump, and stops tend to produce a crater. Staggering start and stop positions between layers prevents errors from stacking at the same location.
- **T-junctions and crossings**: material accumulates where paths cross, so the plan may include speed boosts, power reduction, or skipping one pass over the shared region.
- **Sharp corner blending**: replacing sharp corners with a small radius allows smoother motion. The maximum speed through an arc of radius $R_c$ is limited by the machine's acceleration capability $a_{max}$:

$$v_c = \sqrt{a_{max}\,R_c}$$

### Orientation and Overhang Planning

For planar layers, an overhang is possible only if each new layer is offset from the one below by a distance the melt pool can bridge. A common rule of thumb limits the per-layer offset $\Delta$ to a fraction of the bead width (often around 0.3 to 0.5 of $w$). [Unverified: the allowed fraction depends on the process, alloy, and energy input.] The resulting maximum overhang angle from vertical is:

$$\theta_{max} = \arctan\left(\frac{\Delta}{t_{layer}}\right)$$

Beyond this angle, planar deposition fails or needs supports. Multi-axis machines avoid the limit in three ways:

- **Tilting the part** so the local surface normal points along the build direction (and ideally along gravity), turning an overhang into a flat deposition.
- **Tilting the head** so the deposition axis follows the local normal.
- **Decomposing the part** into regions built along different axes, with interface planning between regions.

**Build orientation selection** considers:

- Minimizing the volume that needs support or tilting.
- Keeping features reachable by the head (no collision with the nozzle, hoses, or fixture).
- Placing critical surfaces so their stair-stepping and anisotropy are acceptable.
- Reducing total path length and the number of orientation changes.
- Directing high-stress directions along the bead direction, since columnar grains and layer interfaces cause anisotropic properties.

### Multi-Axis Kinematics

#### Machine configurations

| Configuration | Axes | Description | Typical use |
| --- | --- | --- | --- |
| Gantry / Cartesian (3-axis) | X, Y, Z | Head moves in a plane and height | Large planar builds, simple geometries |
| 3+2 axis (indexed) | X, Y, Z plus two rotary axes locked per layer | Orientation changes between regions, but not during deposition | Region-by-region multi-direction builds |
| Continuous 5-axis, tilt-rotate table | X, Y, Z plus A (tilt) and C (rotation) on the table | Part tilts and rotates beneath a fixed vertical head | Support-free overhangs with a vertical head and gravity-aligned deposition |
| Continuous 5-axis, tilting head | X, Y, Z plus two rotary axes on the head | Head tilts around the part | Large or heavy parts that should not move |
| Articulated 6-axis robot | Six revolute joints | Flexible reach and orientation, low cost for large volumes | Large structures, repair, arc-based deposition |
| Robot plus positioner (8-axis) | Six robot joints plus two positioner axes | Robot holds the head, positioner re-orients the part | Large complex parts, with gravity-aligned deposition and redundancy |
| Parallel / hybrid kinematic | Parallel links plus serial axes | High stiffness over a limited workspace | Specialized machines [Unverified: limited adoption in DED] |

The schematic below shows a robot arm with a tilt-rotate positioner.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 390" role="img" font-family="sans-serif">
<title>Robot and Tilt-Rotate Positioner Kinematic Chain (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Robot Plus Tilt-Rotate Positioner (svg_diagram)</text>

<rect x="90" y="335" width="60" height="30" fill="gray" fill-opacity="0.4" stroke="currentColor" stroke-width="2" />
<line x1="120" y1="335" x2="120" y2="240" stroke="currentColor" stroke-width="7" />
<line x1="120" y1="240" x2="230" y2="150" stroke="currentColor" stroke-width="7" />
<line x1="230" y1="150" x2="400" y2="160" stroke="currentColor" stroke-width="7" />
<circle cx="120" cy="335" r="8" fill="orange" stroke="currentColor" />
<circle cx="120" cy="240" r="8" fill="orange" stroke="currentColor" />
<circle cx="230" cy="150" r="8" fill="orange" stroke="currentColor" />
<circle cx="400" cy="160" r="8" fill="orange" stroke="currentColor" />
<text x="80" y="332" text-anchor="end" font-size="11" fill="currentColor">J1 base rotation</text>
<text x="108" y="236" text-anchor="end" font-size="11" fill="currentColor">J2 shoulder</text>
<text x="230" y="134" text-anchor="middle" font-size="11" fill="currentColor">J3 elbow</text>
<text x="400" y="142" text-anchor="middle" font-size="11" fill="currentColor">J4 to J6 wrist</text>

<line x1="400" y1="160" x2="528" y2="226" stroke="red" stroke-width="5" />
<circle cx="528" cy="228" r="5" fill="red" />
<text x="545" y="220" font-size="11" fill="currentColor">TCP at deposition point</text>

<rect x="420" y="340" width="220" height="28" fill="gray" fill-opacity="0.4" stroke="currentColor" stroke-width="2" />
<rect x="440" y="290" width="20" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<rect x="600" y="290" width="20" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="430" y1="300" x2="630" y2="300" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<ellipse cx="530" cy="285" rx="70" ry="14" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="530" y1="190" x2="530" y2="285" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<polygon points="500,284 560,284 550,232 510,232" fill="orange" fill-opacity="0.4" stroke="currentColor" stroke-width="2" />
<text x="640" y="304" font-size="11" fill="currentColor">A axis (tilt)</text>
<text x="540" y="190" font-size="11" fill="currentColor">C axis (rotation)</text>
<text x="530" y="262" text-anchor="middle" font-size="11" fill="currentColor">Workpiece</text>

<text x="390" y="385" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Schematic only, not to scale</text>

</svg>

#### Forward kinematics

The pose of the TCP in the base frame is the product of the homogeneous transforms of each joint. Using the Denavit-Hartenberg convention, the transform from link $i-1$ to link $i$ is:

$${}^{i-1}T_i = R_z(\theta_i)\,T_z(d_i)\,T_x(a_i)\,R_x(\alpha_i)$$

and the full chain is:

$${}^{0}T_{n} = {}^{0}T_1\,{}^{1}T_2\cdots{}^{n-1}T_n$$

where $\theta_i$ is the joint angle, $d_i$ the link offset, $a_i$ the link length, and $\alpha_i$ the link twist. A tool transform ${}^{n}T_{tcp}$ then places the TCP at the deposition point, with the tool axis normally set along the beam, wire, or nozzle axis.

#### Inverse kinematics

Inverse kinematics finds joint values $\mathbf{q}$ that realize a desired TCP pose. Important properties:

- **Multiple solutions**: a 6-axis arm usually has several configurations (elbow up or down, wrist flip) for the same pose, and the planner must pick one and keep it consistent along the path, since switching configuration mid-deposition is not possible.
- **Joint limits**: the reachable range of each axis restricts feasible orientations.
- **Tool symmetry**: for beam- or wire-axis deposition, rotation about the tool axis does not change the process. The task is therefore described by **five** degrees of freedom (three position, two orientation), which leaves one free degree of freedom on a 6-axis robot.

#### Velocity kinematics and singularities

The Jacobian $J(\mathbf{q})$ relates joint rates to TCP velocity:

$$\dot{\mathbf{x}} = J(\mathbf{q})\,\dot{\mathbf{q}}$$

At a **singularity**, $J$ loses rank, so some TCP directions cannot be generated, and the joint rates needed for a finite TCP speed grow without bound. Near a singularity, the TCP cannot hold a constant speed, which directly corrupts the deposit. A standard measure of closeness to singularity is the **manipulability**:

$$w = \sqrt{\det\left(J J^{T}\right)}$$

For a planar two-link arm with equal link lengths $l$, $w = l^2\lvert\sin\theta_2\rvert$, which goes to zero as the elbow straightens ($\theta_2 \to 0$). A common remedy is **damped least squares**, which trades accuracy for bounded joint rates near singularities:

$$\dot{\mathbf{q}} = J^{T}\left(J J^{T} + \lambda^{2} I\right)^{-1}\dot{\mathbf{x}}$$

where $\lambda$ is a damping factor. Damping reduces tracking accuracy near the singularity, which for DED can cause speed errors, so it is better to plan paths that stay away from singular poses.

#### Redundancy resolution

A robot plus positioner has more degrees of freedom than the five the task needs. The extra freedom can be used to optimize secondary objectives. A common formulation is:

$$\dot{\mathbf{q}} = J^{+}\dot{\mathbf{x}} + \left(I - J^{+}J\right)\dot{\mathbf{q}}_0$$

where $J^{+}$ is the pseudo-inverse and $\dot{\mathbf{q}}_0$ is a secondary motion, for example the gradient of manipulability, a joint-limit penalty, or a collision-clearance measure. Typical secondary objectives are:

- Keep the surface normal at the deposition point aligned with gravity (flat or "downhand" deposition).
- Stay away from singularities and joint limits.
- Minimize joint motion between path points.
- Maintain collision clearance for the head, hoses, and cables.

#### Tilt-rotate positioner (A-C table) solution

For a table with tilt axis $A$ (about the machine $x$-axis) and rotation axis $C$ (about the table's vertical axis), the transform from part coordinates to machine coordinates is:

$$\mathbf{p}_m = R_x(A)\,R_z(C)\,\mathbf{p}_p$$

To make a surface normal $\mathbf{n}$ point straight up in the machine frame (so the deposition is "flat"), write the normal using its tilt $\phi$ from vertical and azimuth $\psi$ in the part frame:

$$\mathbf{n} = \left(\sin\phi\cos\psi,\; \sin\phi\sin\psi,\; \cos\phi\right)$$

Choosing $C = 90^\circ - \psi$ rotates the horizontal component of $\mathbf{n}$ into the $y$-$z$ plane, and choosing $A = \phi$ then tilts it to vertical. A second solution exists with $C = -90^\circ - \psi$ and $A = -\phi$, and the choice depends on axis travel limits. Every point of a path requires its own $(A, C)$ pair, and the path must be smooth in $A$ and $C$ to avoid sudden table motion that disturbs the melt pool.

#### TCP speed with rotary axes

A point at radius $r$ from a rotary axis moves at speed $v = \omega r$. For deposition on a part carried by a rotating axis (for example a cylinder or a circular contour of radius $R$ on a table), the table rate required for TCP speed $v$ is:

$$\omega = \frac{v}{R}$$

If the path changes radius, $\omega$ must change in step. Machine controllers handle this with **TCP control** (also called RTCP or tool-center-point management), which converts programmed Cartesian TCP motion and tool orientation into coordinated axis motion, and with inverse-time or path-speed feed modes. Without TCP control, the programmed feed rate applies to the axes and not to the deposit, and the bead cross-section varies. [Inference: the exact feed modes and naming depend on the controller vendor.]

### Process-Aware Path Planning

- **Thermal management**: layer time, interpass temperature, and heat accumulation depend on path length and sequence. Short paths and thin features can overheat, while long paths allow cooling. Planners add dwell time, interleave regions (building different islands in alternating order), or reorder paths so adjacent material is not deposited in quick succession.
- **Residual stress and distortion**: path direction changes between layers (for example alternating by 90° or by a rotation angle) distribute stress more evenly than unidirectional paths, and shorter deposition segments reduce stress build-up. [Inference: the benefit depends on the geometry and material, and results in the literature vary.]
- **Standoff maintenance**: as the part builds, the head must rise by the layer height so the nozzle-to-surface distance stays constant. For powder DED, the powder focus and the beam focus must stay aligned with the deposit surface. For arc-based processes, arc length (and voltage) depends on the tip-to-work distance.
- **Closed-loop correction**: measured layer height $h_k$ against the target $h^{*}$ can adjust the next layer's travel speed with the proportional correction:

$$v_{t,k+1} = v_{t,k}\,\frac{h_k}{h^{*}}$$

in combination with feed-rate or power adjustment, while staying inside the stable process window.

- **Process maps per segment**: each path segment carries its own parameters, such as lower power on thin walls, higher feed at straight sections, and speed reduction before corners. The planner assigns these before post-processing.
- **Alloy-specific constraints**: reactive alloys such as titanium need continuous shielding, which restricts orientations and tilts. Alloys prone to cracking benefit from controlled heat input and avoided stress concentrations.

### Collision Avoidance and Reachability

- **Collision checking**: the head, nozzle, hoses, cables, and robot links are checked against the part, fixture, and positioner. Because the part grows, the model must be updated layer by layer, or the whole built geometry must be included in the simulation.
- **Head clearance**: powder nozzles and wire feeders are bulky. The allowable tilt angle depends on the distance to neighboring walls, and deep pockets limit access.
- **Reach and workspace**: large parts or tall builds can move the deposition point outside the robot's reach. Positioner motion, base relocation, or rails can extend the workspace.
- **Cable and hose wrap**: continuous rotation of wrist or table axes winds cables, which limits total rotation. Planners add unwinding moves between layers.
- **Orientation continuity**: the tool orientation must change smoothly. Abrupt flips cause the melt pool to move, so orientation interpolation (for example spherical interpolation of the tool vector) is used between points.

### Software and Output

| Stage | Typical content |
| --- | --- |
| Geometry preparation | Repair of the CAD model, selection of build orientation, region decomposition |
| Slicing and path generation | Layers, contours, infill, bead spacing, start and stop placement |
| Kinematic simulation | Inverse kinematics, joint limit and singularity checks, collision detection |
| Process simulation (optional) | Thermal and distortion prediction, bead-height prediction |
| Post-processing | Output of G-code (with TCP control commands and process on/off codes) or native robot programs, with synchronized positioner motion |
| Execution and feedback | Machine controller, process monitoring, and correction of subsequent layers |

Offline programming environments and commercial CAM packages with additive modules exist for this purpose, and research tools also provide slicing and non-planar path generation. [Unverified: capabilities differ between products and versions.]

A fragment of a typical multi-axis program with process control codes looks as follows (syntax varies by controller):

```plaintext
; Layer 12, region 2, TCP control on
G54
M3 S0              ; process enable (laser or arc standby)
G43.4 H1           ; tool center point control on (controller dependent)
G1 X10.0 Y5.0 Z32.4 A45.0 C60.0 F480
M7                 ; powder or wire feed on
G1 X40.0 Y5.0 Z32.4 A45.0 C60.0 F480
G1 X40.0 Y7.0 Z32.4 A45.0 C60.0 F480
M8                 ; process off at path end
G49                ; tool center point control off
```

### Defects and Mitigation

| Defect | Cause | Mitigation |
| --- | --- | --- |
| Overfilled corners | Speed drops at corners while feed continues | Synchronize feed or power with speed, blend corners, reduce energy near turns |
| Underfill or voids between beads | Bead spacing too wide, or wrong overlap model | Use a validated spacing, adjust the bead count so beads fit the region exactly |
| Height accumulation at starts and stops | Arc or laser start/stop effects repeated at the same location | Stagger starts and stops between layers, use ramp-in and ramp-out |
| Layer height drift | Heat accumulation, feed instability, standoff error | Use interpass temperature limits, closed-loop height control, stable feeder |
| Speed errors during orientation changes | No TCP control, or axis speed limits | Enable TCP control, reduce path speed where rotary axes are fast, smooth orientation changes |
| Singularity-induced pauses or jerk | Robot passes near a singular pose | Reposition the part or base, use redundancy to move away, change wrist configuration |
| Collision or nozzle impact | Part growth not included in simulation, tilted head too close to walls | Update the geometry layer by layer in simulation, restrict tilt, use longer nozzle |
| Sagging or collapse on overhangs | Overhang angle too large for planar deposition | Tilt the part, use multi-directional slicing, reduce energy |
| Surface staircase | Large layer thickness on inclined surface | Use adaptive or non-planar slicing, machine after deposition |
| Distortion and residual stress | Long unidirectional paths and heat accumulation | Interleave regions, alternate path directions, add interpass dwell, use stress-relief treatment |
| Interface defects between regions | Re-orientation between decomposed regions | Plan overlap at interfaces, match parameters across region boundaries |

### Example

**Example**: plan the fill of a 20 mm wide region, check overhang and staircase limits, compute positioner angles for an inclined surface, and estimate table speed and corner speed.

Assumptions: parabolic bead of width 3.0 mm and height 1.2 mm, flat-top spacing model, planar layer thickness 1.0 mm for the staircase check, per-layer overhang offset equal to 0.3 of the bead width, a surface whose normal is tilted 45° from vertical at an azimuth of 30° in the part frame, a TCP speed of 8 mm/s on a circular contour of radius 40 mm, a machine acceleration limit of 200 mm/s², and a corner blend radius of 0.2 mm. The manipulability values use a planar two-link arm with equal link lengths of 1 (unitless).

```python
import math

# 1. Bead overlap and layer height (parabolic bead profile)
w, h = 3.0, 1.2                      # single-bead width and height, mm
A_b = 2/3*w*h                        # bead area, mm^2
d_flat = 2*w/3                       # flat-top (area-conservation) spacing, mm
W = 20.0                             # pocket width to fill, mm
N = math.ceil((W - w)/d_flat) + 1    # number of parallel beads
d_adj = (W - w)/(N - 1)              # adjusted spacing so beads fit exactly, mm
t_layer = A_b/d_adj                  # resulting layer height, mm

# 2. Staircase cusp height for planar slicing
t, phi_deg = 1.0, 60.0               # layer thickness (mm), angle between normal and build direction
cusp = t*abs(math.cos(math.radians(phi_deg)))

# 3. Overhang limit for planar layers (offset per layer = 0.3 * bead width)
delta = 0.3*w
theta_max = math.degrees(math.atan(delta/t_layer))

# 4. Tilt-rotate (A-C) positioner angles to make a surface normal vertical
def Rx(a):
    c, s = math.cos(a), math.sin(a)
    return [[1,0,0],[0,c,-s],[0,s,c]]
def Rz(a):
    c, s = math.cos(a), math.sin(a)
    return [[c,-s,0],[s,c,0],[0,0,1]]
def mm(M, v):
    return [sum(M[i][j]*v[j] for j in range(3)) for i in range(3)]

phi, psi = math.radians(45.0), math.radians(30.0)     # normal tilt from vertical, azimuth
n = [math.sin(phi)*math.cos(psi), math.sin(phi)*math.sin(psi), math.cos(phi)]
A_ang = phi                           # A = phi
C_ang = math.radians(90.0) - psi      # C = 90 deg - psi
n_m = mm(Rx(A_ang), mm(Rz(C_ang), n))

# 5. Table speed for a circular contour and corner speed limit
v_tcp, R = 8.0, 40.0                  # mm/s, mm
omega = v_tcp/R                       # rad/s
a_max, R_c = 200.0, 0.2               # mm/s^2, corner blend radius (mm)
v_corner = min(v_tcp, math.sqrt(a_max*R_c))
feed_scale = v_corner/v_tcp

# 6. Manipulability of a planar 2-link arm (l1 = l2 = 1): w = |sin(theta2)|
manip = {th: abs(math.sin(math.radians(th))) for th in (90, 30, 5)}

print(f"Bead area:               {A_b:.2f} mm^2")
print(f"Flat-top spacing:        {d_flat:.2f} mm")
print(f"Beads to fill {W:.0f} mm:      {N}")
print(f"Adjusted spacing:        {d_adj:.3f} mm")
print(f"Resulting layer height:  {t_layer:.3f} mm")
print(f"Staircase cusp height:   {cusp:.2f} mm")
print(f"Max overhang angle:      {theta_max:.1f} deg from vertical")
print(f"A, C angles:             {math.degrees(A_ang):.1f}, {math.degrees(C_ang):.1f} deg")
print(f"Normal after rotation:   [{n_m[0]:.3f}, {n_m[1]:.3f}, {n_m[2]:.3f}]")
print(f"Table speed:             {math.degrees(omega):.2f} deg/s")
print(f"Corner speed limit:      {v_corner:.2f} mm/s (feed scale {feed_scale:.2f})")
print("Manipulability w:        " + ", ".join(f"theta2={k} deg -> {v:.3f}" for k, v in manip.items()))
```

**Output**



```
Bead area:               2.40 mm^2
Flat-top spacing:        2.00 mm
Beads to fill 20 mm:      10
Adjusted spacing:        1.889 mm
Resulting layer height:  1.271 mm
Staircase cusp height:   0.50 mm
Max overhang angle:      35.3 deg from vertical
A, C angles:             45.0, 60.0 deg
Normal after rotation:   [-0.000, 0.000, 1.000]
Table speed:             11.46 deg/s
Corner speed limit:      6.32 mm/s (feed scale 0.79)
Manipulability w:        theta2=90 deg -> 1.000, theta2=30 deg -> 0.500, theta2=5 deg -> 0.087
```

Interpretation: the flat-top spacing of 2.0 mm does not divide the 20 mm region evenly, so ten beads are used at an adjusted spacing of 1.889 mm. The tighter spacing raises the layer height from the single-bead value of 1.2 mm to about 1.27 mm, so the next layer's start height (or the feed and speed settings) must account for it. A 1 mm planar layer on a surface 60° from the build direction leaves a worst-case 0.5 mm cusp, which is the motivation for aligned (non-planar or tilted) deposition. Rotating the part by $A = 45^\circ$ and $C = 60^\circ$ brings the inclined surface normal to vertical, as the printed vector confirms. The corner speed limit of 6.3 mm/s is below the 8 mm/s path speed, so the feed rate should be scaled to about 79% through the corner to keep the bead cross-section constant. The manipulability values show how quickly dexterity collapses as the elbow approaches full extension. The overhang and spacing figures follow simplified models and assumed ratios, so measured bead geometry will differ and the plan must be validated with test deposits.

**Conclusion**

Deposition path planning and multi-axis kinematics determine whether a DED process can reproduce the intended geometry with consistent material quality. Good plans start from validated bead geometry, use overlap and spacing consistent with it, handle corners and start-stop points deliberately, and keep process parameters synchronized with the actual TCP speed. Multi-axis motion extends what can be built by removing the staircase effect and the planar overhang limit, but it requires careful treatment of inverse kinematics, singularities, redundancy, orientation continuity, and collision checking. The most reliable practice is to plan with a process-aware model, simulate the full kinematic chain on the growing part, and use sensor feedback to correct layer height and thermal drift.

**Related Topics**

- Bead geometry modeling and overlap optimization
- Non-planar and conformal slicing algorithms
- Support-free multi-directional build planning and part decomposition
- Inverse kinematics solvers and redundancy resolution for robot-positioner systems
- Singularity avoidance and trajectory smoothing
- Thermal modeling and interpass temperature control
- Residual stress and distortion-aware toolpath design
- Collision detection for growing geometries
- Closed-loop layer height and melt pool control
- Hybrid additive-subtractive toolpath integration
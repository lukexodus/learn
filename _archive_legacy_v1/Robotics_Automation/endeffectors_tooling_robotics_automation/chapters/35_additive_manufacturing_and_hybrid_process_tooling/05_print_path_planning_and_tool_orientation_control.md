## Print Path Planning and Tool Orientation Control


### Introduction

Print path planning converts a 3D model into an ordered sequence of **tool poses** (position plus orientation) and **process commands** (extrusion rate, wire feed speed, laser power, arc on/off) that a robot or multi-axis machine executes to deposit material. **Tool orientation control** decides how the end-effector axis is oriented relative to the part, the layer surface, the travel direction, and gravity at every point along that path.

In robotic additive manufacturing, the end-effector is typically one of the following:

- A fused filament or pellet extruder
- A wire-arc torch (WAAM, wire arc additive manufacturing)
- A powder or wire-fed laser nozzle (DED, directed energy deposition)
- A continuous-fiber placement head
- A concrete or paste nozzle
- A hybrid head or tool changer that adds a milling spindle

Each tool has its own geometry, feed mechanism, and process window. Path planning must respect all three.

**Key Points**

- A deposition path is a sequence of poses in $SE(3)$, not just XYZ points. Orientation is a first-class planning variable once the process leaves the 3-axis planar regime.
- Bead geometry (width, height, stepover) couples directly to travel speed and feed rate through mass conservation. Path speed variations without matching feed changes produce geometric defects.
- Orientation serves several objectives at once: process stability, overhang support-free building, collision avoidance, stand-off control, and fiber or feed-direction alignment.
- Tool-axis rotation about its own symmetry axis is a redundant degree of freedom for axisymmetric tools. It can be exploited for singularity and joint-limit avoidance.
- Orientation errors amplify TCP (Tool Center Point) calibration errors. Reorienting the tool moves the true tip if the TCP offset is wrong.
- Planning is iterative. Reachability, collision, kinematic, and process-quality checks feed back into orientation and sequencing decisions.

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| Pose | Position $\mathbf{p}\in\mathbb{R}^3$ and orientation $\mathbf{R}\in SO(3)$ of a frame |
| TCP (Tool Center Point) | Reference point on the tool, usually at the nozzle tip or arc/beam focus, about which commanded poses are defined |
| Tool axis $\mathbf{a}$ | Unit vector along the nozzle or beam axis, defined here as pointing from the TCP back into the tool body |
| Build direction $\mathbf{d}$ | Direction in which successive layers are stacked; may vary locally in multi-axis printing |
| Layer normal $\mathbf{n}$ | Unit normal to the current deposition surface, pointing away from the part |
| Travel tangent $\mathbf{t}$ | Unit direction of motion of the TCP along the bead |
| Stand-off | Distance from the nozzle tip (or contact tip in WAAM) to the deposition surface |
| Stepover $s$ | Center-to-center distance between adjacent beads in a layer |
| Layer height $h$ | Thickness of one deposited layer, measured along $\mathbf{n}$ |
| Lead angle $\alpha$ | Tilt of the tool axis about the binormal, toward or away from travel |
| Side tilt $\beta$ | Tilt of the tool axis about the travel tangent |
| Redundant DOF $\psi$ | Rotation about the tool axis, free for axisymmetric tools |

### Pose and Frame Representation

A homogeneous transform represents a tool pose:

$$\mathbf{T}=\begin{bmatrix}\mathbf{R}&\mathbf{p}\\\mathbf{0}^{\top}&1\end{bmatrix}\in SE(3)$$

where $\mathbf{R}$ is a $3\times3$ rotation matrix. Three orientation representations appear in practice:

- **Rotation matrices** are unambiguous and convenient for frame construction, but they carry nine numbers for three degrees of freedom.
- **Unit quaternions** $\mathbf{q}$ are compact and interpolate well. Note that $\mathbf{q}$ and $-\mathbf{q}$ encode the same rotation.
- **Euler angles** are what most robot programs and G-code axes expose. They suffer from gimbal singularities and wrap-around discontinuities, so they are best used only at the output stage.

For an axisymmetric tool such as a coaxial laser nozzle, a round-wire torch, or a round extruder nozzle, only the direction of $\mathbf{a}$ matters for the process. The task is therefore 5-dimensional (3 position plus 2 for axis direction), while a 6-axis robot provides 6 joints. The leftover rotation about $\mathbf{a}$ is a free parameter $\psi$ that the planner can choose.

### Deposition Geometry and Process-Parameter Coupling

#### Bead Cross-Section Models

The planner needs a model of the bead cross-section area $A_b$ to relate speed to feed rate and to choose stepover.

- **Rounded-rectangle (stadium) model**, common in filament slicers, with width $w$ and height $h$:

$$A_b = h\,(w-h)+\frac{\pi h^{2}}{4}$$

- **Parabolic model**, common for weld-based processes:

$$A_b\approx\frac{2}{3}\,w\,h$$

#### Mass Conservation

For wire or filament feedstock with feed cross-section $A_f$, feed speed $v_f$, and TCP travel speed $v$, assuming full material transfer:

$$A_f\,v_f = A_b\,v$$

For powder DED with mass flow $\dot m_p$, catchment efficiency $\eta_c$, and material density $\rho$:

$$\eta_c\,\dot m_p=\rho\,A_b\,v$$

Consequently, if the actual TCP speed drops (at corners, in tight orientation changes, or during acceleration), the feed rate must drop proportionally or the bead overfills.

#### Stepover from Area Conservation

If the valley between two adjacent parabolic beads is to be filled so that the layer top is flat, equating the bead area $\tfrac{2}{3}wh$ to the area of a flat-topped strip $s\,h$ gives:

$$s=\frac{2}{3}\,w$$

Published overlap models for weld beads give stepover factors in roughly the range 0.67 to 0.74 of $w$ depending on the assumed profile, and the correct value is process- and material-dependent. [Inference] Treat these as starting values to be calibrated by test walls and cross-sectioned samples.

#### Layer Height Limits

For filament extrusion, a common rule of thumb is a layer height between about 25% and 80% of the nozzle diameter. [Inference] For melt-pool processes the usable range depends on heat input, wire diameter, and stand-off tolerance. Some powder DED processes show partial self-regulation of layer height through defocus effects, but this behavior varies with the process and should not be assumed.

### Slicing Strategies

Slicing decomposes the solid into layers that the tool will deposit one after another.

#### Planar Uniform Slicing

The model is intersected with planes $z=z_k$ at constant spacing. This is simple and robust, but the **stair-step error** appears on inclined surfaces. For layer thickness $t$ and a surface whose normal makes angle $\theta$ with the build direction, the approximate cusp height normal to the surface is:

$$c=t\cos\theta$$

(svg_diagram) of this geometry follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 300" width="480" height="300" font-family="sans-serif" font-size="14">
<title>Stair-Step Cusp Geometry (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Stair-Step Cusp Geometry (svg_diagram)</text>
<polygon points="80,260 80,230 132,230 132,200 184,200 184,170 236,170 236,140 288,140 288,110 340,110 340,260" fill="currentColor" fill-opacity="0.08" />
<polyline points="80,260 80,230 132,230 132,200 184,200 184,170 236,170 236,140 288,140 288,110 340,110" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="80" y1="260" x2="340" y2="110" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<line x1="132" y1="200" x2="145" y2="222.5" stroke="currentColor" stroke-width="3" />
<line x1="80" y1="260" x2="165" y2="260" stroke="currentColor" stroke-width="1" stroke-dasharray="3 3" />
<path d="M 140 260 A 60 60 0 0 0 132 230" fill="none" stroke="currentColor" stroke-width="1.5" />
<line x1="118" y1="230" x2="118" y2="200" stroke="currentColor" stroke-width="1.5" marker-start="url(#ah2)" marker-end="url(#ah2)" />
<text x="112" y="219" text-anchor="end" fill="currentColor">t</text>
<text x="152" y="214" fill="currentColor">c</text>
<text x="148" y="250" fill="currentColor">θ</text>
<line x1="380" y1="260" x2="380" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#ah2)" />
<text x="390" y="205" fill="currentColor">build</text>
<text x="390" y="222" fill="currentColor">direction</text>
<text x="20" y="288" font-size="12" fill="currentColor">c = t · cos θ (θ: angle between surface normal and build direction)</text>
</svg>

Flat faces perpendicular to the build direction are handled by aligning layer boundaries with them rather than by the cusp formula, which only describes inclined surfaces.

#### Adaptive Layer Height

Choose each layer thickness so the cusp stays below a tolerance $c_{\max}$, within process limits:

$$t_k=\operatorname{clip}\!\left(\frac{c_{\max}}{\cos\theta_k},\;t_{\min},\;t_{\max}\right)$$

Here $\theta_k$ is the largest normal-to-build-direction angle over the surface patch spanned by layer $k$. $t_{\min}$ and $t_{\max}$ come from the bead process window, since the feed and speed must still produce a stable bead at the chosen height.

#### Non-Planar and Conformal Slicing

Layers are defined as level sets of a scalar field $\phi(\mathbf{x})$ instead of planes, so $\phi(\mathbf{x})=k\,\Delta\phi$. Typical fields are the distance to a base surface, a geodesic or heat-method distance, or a field shaped by stress directions. The local layer thickness and the layer normal follow from the gradient:

$$t_{\text{local}}=\frac{\Delta\phi}{\lVert\nabla\phi\rVert},\qquad
\mathbf{n}=\frac{\nabla\phi}{\lVert\nabla\phi\rVert}$$

Because $t_{\text{local}}$ varies, the feed rate and speed must be modulated along the path. Non-planar layers reduce stair-stepping on curved surfaces and can align layers with load paths, but they increase the risk of nozzle-part collision and require true multi-axis motion.

#### Multi-Direction Decomposition

Complex parts can be split into sub-volumes that are each printed with their own build direction, with a tilting positioner or reoriented robot between them. The usual goals are to eliminate supports and keep surfaces within the overhang limit. The decomposition order must also guarantee the nozzle, hoses, and robot links can reach each sub-volume without hitting material already deposited.

#### Overhang Criterion

A commonly used heuristic limits unsupported overhangs to about 45° from vertical for filament processes. [Inference] Weld-based and powder DED processes have their own, often stricter, limits. With outward face normal $\mathbf{n}_s$, build direction $\mathbf{d}$, and limit angle $\gamma_{\max}$, a face is printable without support if:

$$\mathbf{n}_s\cdot\mathbf{d}\;\ge\;-\sin\gamma_{\max}$$

Multi-axis printing exploits this by choosing a local $\mathbf{d}$ per region so the inequality holds everywhere.

### In-Layer Toolpath Patterns

Within each layer, the region to fill is covered by beads using one or more patterns.

| Pattern | Strengths | Weaknesses | Typical use |
| --- | --- | --- | --- |
| Contour-parallel (offset) | Follows boundary, good surface quality, intuitive wall thickness | Leaves gaps or overlaps in narrow regions, offset curves split into many segments | Perimeters, walls, general fill |
| Zigzag raster | Simple, constant stepover on convex regions | Many turnarounds, over/under-fill at turns, many start/stop events | Large flat infill |
| Spiral or Fermat spiral | Continuous path with few or no start/stop events | Curvature varies, harder to generate for complex shapes | Continuous infill, vase-style single-wall shells |
| Medial-axis based (MAT) | Gap-free with variable bead width | Needs process control over width, limited width range | Thin features, variable-width perimeters |
| Space-filling curves (e.g., Hilbert) | Continuous, fairly isotropic | Many sharp turns | Isotropic infill |
| Single-pass wall | Minimal path, minimal arc starts | Wall thickness limited to bead width | Thin-walled WAAM structures |

Several practical notes apply:

- Connected Fermat spirals generate a single continuous path covering a region, which removes start/stop events that are especially harmful in arc and laser processes.
- Variable-width perimeter generation based on the medial axis (the idea behind Arachne-style algorithms in several open-source slicers) fills thin regions without gaps by modulating bead width along the path.
- Alternating the raster angle between layers (for example 0° and 90°, or ±45°) balances anisotropy and bonding between layers.
- Polygon offsetting libraries such as Clipper are commonly used to compute contour-parallel offsets robustly.

### Travel, Sequencing, and Start/Stop Management

- **Travel minimization.** Ordering the separate bead segments of a layer is a traveling-salesman-type problem, usually solved with nearest-neighbor construction followed by 2-opt or similar local improvement.
- **Start/stop cost.** Every arc ignition, laser on/off, or extruder retraction creates a local defect risk (humps, craters, stringing). The planner should minimize start/stop events and place them in non-critical locations.
- **Seam placement.** The point where a closed loop begins and ends is a defect location. Seams are commonly staggered between layers or hidden in corners or non-visible regions.
- **Inter-layer dwell.** For heat-sensitive processes (WAAM, DED), interpass temperature limits can force dwell time or alternate-region sequencing between layers. The required temperature behavior is material- and geometry-dependent.
- **Corners.** Sharp corners force speed reduction. Planners often insert corner rounding, slow the feed rate in sync with speed, or reduce lead angle to zero near corners (see the orientation section).

**Pipeline Overview**

```mermaid
flowchart TD
    A["CAD / mesh model"] --> B["Build direction and decomposition"]
    B --> C["Slicing: planar, adaptive, or conformal"]
    C --> D["In-layer pattern: contour, raster, MAT, Fermat spiral"]
    D --> E["Process parameters: bead width, height, feed"]
    E --> F["Tool orientation assignment: normal, lead, tilt, psi"]
    F --> G{"Reachable and collision-free?"}
    G -- No --> H["Adjust orientation, positioner, or sequence"]
    H --> F
    G -- Yes --> I["Inverse kinematics and redundancy resolution"]
    I --> J["Time parameterization with constant TCP speed"]
    J --> K["Post-processing: G-code, RAPID, KRL, URScript"]
    K --> L["Execution with in-process monitoring"]
    L --> M{"Height or geometry error?"}
    M -- Yes --> N["Replan next layer"]
    N --> C
    M -- No --> O["Next layer or finish"]
```

### Tool Orientation Control

#### Why Orientation Matters

| Objective | Mechanism |
| --- | --- |
| Process stability | Melt-pool shape, gravity effects, and powder or wire capture depend on tool angle relative to the surface and gravity |
| Support-free overhangs | Tilting the local build direction keeps each face within the overhang limit |
| Collision avoidance | Tilting moves the nozzle body away from walls and previously printed features |
| Stand-off consistency | Axis alignment with the layer normal keeps the nozzle-to-surface distance uniform |
| Feed-direction alignment | Off-axis wire or fiber feeders must stay aligned with the travel direction |
| Optical/thermal control | Beam incidence angle changes spot size, absorbed intensity, and back-reflection risk |

For a laser at incidence angle $\theta_i$ from the surface normal, the spot footprint elongates and the surface irradiance falls:

$$a_{\text{major}}=\frac{d_{\text{spot}}}{\cos\theta_i},\qquad I\approx I_0\cos\theta_i$$

Absorptivity also varies with angle and material, so these are first-order geometric effects only.

#### Local Frame Construction

At each path point, build a right-handed frame from the travel tangent $\mathbf{t}$ and layer normal $\mathbf{n}$. After projecting $\mathbf{t}$ onto the plane perpendicular to $\mathbf{n}$, define the binormal as:

$$\mathbf{b}=\mathbf{n}\times\mathbf{t},\qquad
\mathbf{R}_{\text{loc}}=\begin{bmatrix}\mathbf{t}&\mathbf{b}&\mathbf{n}\end{bmatrix},\qquad
\mathbf{t}\times\mathbf{b}=\mathbf{n}$$

The tool axis is then offset from the normal by a lead angle $\alpha$ (rotation about $\mathbf{b}$) and a side tilt $\beta$ (rotation about $\mathbf{t}$):

$$\mathbf{a}=\sin\alpha\cos\beta\;\mathbf{t}\;-\;\sin\beta\;\mathbf{b}\;+\;\cos\alpha\cos\beta\;\mathbf{n}$$

With $\alpha=\beta=0$ the tool axis equals the layer normal. A positive $\alpha$ tilts the tool body toward the travel direction, so the tip trails. Terminology for this ("push", "pull", "drag", "leading") varies between processes and vendors, so verify the sign convention against the target controller and process documentation.

(svg_diagram) of the frame, viewed from the side, follows.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="640" height="340" font-family="sans-serif" font-size="14">
<title>Tool Orientation Frame, Side View (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Tool Orientation Frame, Side View (svg_diagram)</text>
<polygon points="64,295 576,205 576,340 64,340" fill="currentColor" fill-opacity="0.08" stroke="none" />
<line x1="64" y1="295" x2="576" y2="205" stroke="currentColor" stroke-width="2" />
<g transform="translate(320,250) rotate(10)">
<polygon points="0,0 -12,-50 -20,-50 -20,-150 20,-150 20,-50 12,-50" fill="currentColor" fill-opacity="0.15" stroke="currentColor" stroke-width="1.5" />
<line x1="0" y1="0" x2="0" y2="-190" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
</g>
<line x1="320" y1="250" x2="299" y2="132" stroke="currentColor" stroke-width="2" marker-end="url(#ah1)" />
<line x1="320" y1="250" x2="458" y2="226" stroke="currentColor" stroke-width="2" marker-end="url(#ah1)" />
<path d="M 304.4 161.4 A 90 90 0 0 1 335.6 161.4" fill="none" stroke="currentColor" stroke-width="1.5" />
<circle cx="320" cy="250" r="4" fill="currentColor" />
<text x="292" y="128" text-anchor="end" fill="currentColor">n (layer normal)</text>
<text x="466" y="226" fill="currentColor">t (travel)</text>
<text x="362" y="70" fill="currentColor">a (tool axis)</text>
<text x="372" y="156" fill="currentColor">α (lead angle)</text>
<text x="328" y="272" fill="currentColor">TCP</text>
<text x="70" y="262" fill="currentColor">layer surface</text>
<text x="20" y="324" font-size="12" fill="currentColor">a = sin α cos β · t − sin β · b + cos α cos β · n</text>
</svg>

#### Orientation Strategies

1. **Fixed orientation.** The tool axis stays along the global build direction, which is equivalent to 3-axis printing. It is simple and robust but cannot print steep overhangs without support.
2. **Surface-normal following.** The tool axis follows $\mathbf{n}$ at each point. Stand-off and incidence angle stay constant, but the motion can demand large wrist rotations and may collide with neighboring geometry.
3. **Normal plus lead/tilt offset.** A small $\alpha$ or $\beta$ is superimposed for process reasons, such as stabilizing the melt pool or avoiding back-reflection. A few degrees of beam tilt is commonly used with highly reflective materials, with the magnitude being process-specific.
4. **Gravity-relative orientation via positioner.** For weld-based processes, a tilt-rotate positioner reorients the part so the active bead is always deposited in a favorable position relative to gravity. The relevant quantity is the relative orientation of tool, part, and gravity, so the robot-plus-positioner system is planned jointly.
5. **Optimization-based orientation.** Orientation is selected per waypoint by minimizing a cost that includes deviation from the preferred orientation, joint motion, distance to joint limits, manipulability, and collision margin.

#### Rotation About the Tool Axis

For axisymmetric tools, $\psi$ is free and should be chosen to keep the arm away from singularities and joint limits. For non-axisymmetric tools, $\psi$ is constrained:

- **Side-fed wire or powder nozzles** need the feed direction aligned with $\mathbf{t}$ (or a fixed angle to it) for isotropic bead quality. The tool must rotate about its axis as the path turns.
- **Rectangular or slotted nozzles** (common in paste and concrete printing) must keep their long axis perpendicular to $\mathbf{t}$.
- **Fiber placement and cutter heads** align the feed and cutter direction with $\mathbf{t}$.

Following $\mathbf{t}$ around a closed contour accumulates a full $360^\circ$ of rotation per loop, so the wrist or last joint winds up. Planners handle this with a continuous-rotation rotary axis, with cable unwinding between layers, or by alternating contour direction on successive layers. Unlimited rotation also makes hose and cable management a design constraint.

#### Corners and Tangent Discontinuities

At a sharp polygon corner the tangent $\mathbf{t}$ jumps, so any frame that depends on $\mathbf{t}$ (nonzero $\alpha$, or constrained $\psi$) jumps with it. Two standard remedies:

- Blend the orientation change over a corner region by rotating gradually about $\mathbf{n}$, with the blend length set by the available angular rate.
- Set $\alpha=0$ near corners so the tool axis equals $\mathbf{n}$ regardless of $\mathbf{t}$, leaving only $\psi$ to rotate for tools that need it.

#### Orientation Interpolation and Smoothing

Normals computed from faceted meshes or sliced contours are noisy. The planner should low-pass filter the orientation field along the path before converting it to joint motion.

To interpolate between orientations given as unit quaternions $\mathbf{q}_0$ and $\mathbf{q}_1$, spherical linear interpolation (SLERP) gives a constant angular rate:

$$\mathbf{q}(u)=\frac{\sin\big((1-u)\Omega\big)}{\sin\Omega}\,\mathbf{q}_0+\frac{\sin(u\Omega)}{\sin\Omega}\,\mathbf{q}_1,\qquad
\Omega=\arccos(\mathbf{q}_0\cdot\mathbf{q}_1)$$

If $\mathbf{q}_0\cdot\mathbf{q}_1<0$, negate one quaternion first so the interpolation takes the shorter arc.

#### Angular-Rate Limits

If the orientation changes by $\Delta\theta$ over an arc length $\Delta s$, the orientation change per unit length is $\kappa_\theta=\Delta\theta/\Delta s$. At TCP speed $v$ the required angular velocity is:

$$\omega=v\,\kappa_\theta\;\le\;\omega_{\max}
\quad\Longrightarrow\quad
v\le\frac{\omega_{\max}}{\kappa_\theta}$$

Where this inequality is violated, either slow the TCP (and scale feed accordingly) or smooth the orientation field more aggressively.

#### Collision-Free Tilt

For a quick feasibility check, model the nozzle as a cone with half-angle $\delta$ whose apex lies at the TCP. A tool tilted by angle $\phi$ toward a vertical wall of height $H$ at horizontal distance $D$ from the tip clears the wall if the cone's nearest generatrix passes the wall top:

$$H\tan(\phi+\delta)<D
\quad\Longrightarrow\quad
\phi<\arctan\!\left(\frac{D}{H}\right)-\delta$$

This is a first-order criterion valid for $\phi+\delta<90^\circ$ with the apex-at-TCP assumption. Real planning requires mesh-based collision checking (for example with an FCL-class library) that includes the full nozzle, torch, wire feeder, hoses, and robot links against the in-process part geometry, updated layer by layer.

#### Effect of TCP Calibration Error

If the true tip is offset from the programmed TCP by a vector $\mathbf{e}$, rotating the tool by angle $\Delta\theta$ about an axis perpendicular to $\mathbf{e}$ displaces the true tip by:

$$\lVert\Delta\mathbf{p}\rVert=2\,\lVert\mathbf{e}\rVert\sin\!\left(\frac{\Delta\theta}{2}\right)$$

This is why orientation-heavy paths demand careful TCP calibration (for example multi-pose touch-up or vision-based calibration) and re-calibration after every tool change or collision.

### Kinematics, Redundancy, and Motion Execution

#### Inverse Kinematics and Configurations

Inverse kinematics (IK) maps a Cartesian pose to joint values. A typical 6-axis industrial arm has up to 8 IK solutions per pose (shoulder, elbow, and wrist configurations). Switching configuration mid-path requires passing through a singularity, so the planner should keep a single configuration along each continuous bead, or switch only between beads.

#### Singularities and Manipulability

A singularity occurs when the Jacobian $\mathbf{J}(\mathbf{q})$, which maps joint rates to TCP velocity, loses rank. For the common spherical-wrist industrial arm, the wrist singularity occurs when the fifth joint is near zero, aligning the fourth and sixth joint axes. A scalar manipulability measure is:

$$\mu(\mathbf{q})=\sqrt{\det\!\big(\mathbf{J}\mathbf{J}^{\top}\big)}$$

Near singularities, damped least-squares IK trades accuracy for bounded joint rates:

$$\Delta\mathbf{q}=\mathbf{J}^{\top}\big(\mathbf{J}\mathbf{J}^{\top}+\lambda^{2}\mathbf{I}\big)^{-1}\Delta\mathbf{x}$$

Printing paths should avoid regions where $\mu$ is small, because a tool speed that must remain constant cannot be guaranteed there.

#### Exploiting Redundancy

For a 5-DOF process task on a 6-DOF arm, the extra DOF $\psi$ (and, with a positioner, additional axes) gives a null space that can be used to optimize a secondary objective $H(\mathbf{q})$:

$$\dot{\mathbf{q}}=\mathbf{J}^{+}\dot{\mathbf{x}}+\big(\mathbf{I}-\mathbf{J}^{+}\mathbf{J}\big)\dot{\mathbf{q}}_0,\qquad
\dot{\mathbf{q}}_0=-k\,\nabla H(\mathbf{q})$$

Gradient-based null-space methods are local and can get stuck. A more global approach discretizes the redundant parameter and searches a layered graph (see the implementation example below). Planners such as the ROS-Industrial Descartes library use this approach for semi-constrained Cartesian trajectories.

A typical cost for each waypoint transition combines:

$$J=\sum_i\Big(w_1\lVert\Delta\mathbf{q}_i\rVert^{2}+w_2\,D_{\text{lim}}(\mathbf{q}_i)+w_3\,\theta_{\text{dev},i}^{2}+\frac{w_4}{\mu(\mathbf{q}_i)}\Big)$$

where $D_{\text{lim}}$ penalizes proximity to joint limits and $\theta_{\text{dev},i}$ is the deviation from the preferred tool orientation.

#### Positioners and Added Axes

A 2-axis tilt-rotate positioner plus a 6-axis robot gives an 8-DOF system. Coordinated motion keeps the TCP path relative to the part unchanged while the extra axes reposition the part. The additional DOF can be used to keep the active bead in a favorable gravity orientation, to improve reach, or to avoid singularities. Controllers must support synchronized multi-axis motion with a shared part frame.

#### Time Parameterization and Constant TCP Speed

Bead geometry depends on $v$, so the time-optimal parameterization is not the goal. The planner instead holds $v$ at the process value and checks that joint velocity, acceleration, and jerk limits permit it. Where the limits are violated, the planner reduces $v$ locally. Time-optimal path parameterization algorithms (for example TOPP-RA) can compute feasible speed profiles under joint limits, but the result must still be mapped to feed commands.

Process-parameter synchronization matters here: the feed rate command should follow the actual TCP speed. Many robot controllers offer speed-proportional process outputs for this purpose, with behavior varying by controller.

#### Controller Interface and Output Formats

- **Robot languages** (for example RAPID, KRL, URScript) take linear or joint moves with blend zones. Pose targets are usually given in a part frame plus a calibrated tool frame.
- **G-code on multi-axis machines** needs a rotation-about-TCP (RTCP) mode so the commanded XYZ refers to the tool tip and not the pivot. Controller-specific names include tool-center-point control on Fanuc-style controllers, TRAORI on Siemens, and TCPM on Heidenhain. Syntax and behavior differ by controller and firmware.
- **ROS/MoveIt** offers Cartesian path computation that interpolates between waypoints. Function signatures and parameters differ between versions.

An illustrative multi-axis G-code fragment (syntax is controller-specific):

```gcode
; Illustrative 5-axis deposition block, verify against controller documentation
G43.4 H1                                   ; enable tool center point control (name varies)
G1 X120.0 Y40.0 Z15.0 A-12.5 C35.0 E0.84 F1800
```

### Process-Specific Guidelines

| Process | Orientation preference | Path planning concerns |
| --- | --- | --- |
| Robotic FFF / pellet extrusion | Normal to layer for non-planar layers, nozzle clear of printed features | Nozzle cone collision, flow modulation at speed changes, ooze at travel |
| WAAM | Torch near normal to the bead with a small lead angle, part positioned for favorable gravity orientation | Arc start/stop humps, interpass temperature, constant contact-tip-to-work distance, wire feed direction |
| Powder DED | Coaxial nozzle near normal, side-fed nozzles aligned to travel | Catchment efficiency changes with tilt, powder stream shadowing, stand-off tolerance |
| Wire-laser DED | Wire direction controlled relative to travel (often front feeding) | Wire-to-beam alignment, rotation about tool axis, cable winding |
| Continuous fiber | Head tangent to fiber path | Minimum bend radius (curvature limit $\kappa\le1/r_{\min}$), cut-and-restart positions, compaction pressure |
| Concrete/paste | Mostly vertical, rectangular nozzles rotated to follow travel | Layer cold joints, speed-flow matching, sag of unsupported layers |

All entries are general guidance. [Inference] Actual optimal angles and limits depend on the machine, feedstock, and part geometry and should be established through process trials.

### Closed-Loop Correction and Monitoring

Open-loop planning assumes ideal bead geometry. In practice, thermal accumulation and process drift cause height and width errors that compound layer by layer. A closed-loop scheme measures the deposited surface (for example with a laser line profile scanner) and corrects the next layer.

```mermaid
sequenceDiagram
    participant P as Path Planner
    participant C as Robot Controller
    participant S as Profile Scanner
    participant X as Process Unit
    P->>C: Layer k toolpath (poses, speeds)
    C->>X: Enable arc or extrusion, set feed
    C->>C: Execute layer k
    S->>P: Measured height map for layer k
    P->>P: Compare to target height, update Z offset and speed
    P->>C: Layer k+1 toolpath (corrected)
```

If bead height scales inversely with travel speed at constant feed, so $h\propto 1/v$ with constant width, a simple correction rule is:

$$v_{k+1}=v_k\,\frac{h_k^{\text{meas}}}{h^{*}}$$

where $h^{*}$ is the target height. This assumes bead width stays constant as speed changes, which is only approximately true. [Inference] Clamp the correction to the process window and prefer small steps to avoid oscillation.

Other useful measurements:

- Layer-by-layer Z offset updates from the height map keep stand-off constant for the next layer.
- Melt-pool or arc-voltage monitoring can flag orientation-related instabilities.
- Interpass temperature sensing can gate the start of the next layer.

### Hybrid Additive–Subtractive Considerations

In hybrid cells, the same robot or machine alternates between deposition and machining, often by changing the end-effector or by using a combined head.

- **Datum continuity.** Deposited features must be registered to the machining frame. Re-measure the part after deposition and before machining, since thermal distortion shifts the surface.
- **Stock allowance.** Add machining allowance to deposited surfaces based on expected waviness (related to the cusp height $c$) and distortion.
- **Tool changes.** After any end-effector exchange, re-verify the TCP. Mechanical interface repeatability and standard flange definitions (for example ISO 9409-1) help, but calibration remains necessary.
- **Reachability for machining.** Orientation constraints for milling (spindle axis relative to the surface, cutter clearance) usually differ from deposition orientation, so the sequencing of deposit and machine steps must account for access to internal features before they are enclosed.

### Implementation Examples

#### Building Tool Poses from Path Points and Normals

```python
import numpy as np
from scipy.spatial.transform import Rotation as Rot


def unit(v, eps=1e-12):
    n = np.linalg.norm(v)
    if n < eps:
        raise ValueError("zero-length vector")
    return v / n


def Rx(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[1, 0, 0], [0, c, -s], [0, s, c]])


def Ry(a):
    c, s = np.cos(a), np.sin(a)
    return np.array([[c, 0, s], [0, 1, 0], [-s, 0, c]])


def tool_rotation(t, n, lead_deg=0.0, side_deg=0.0):
    """Tool-frame rotation matrix; tool z points from the tip toward the part.

    t: travel direction (need not be perpendicular to n)
    n: layer normal pointing away from the part
    lead_deg: lead angle alpha (rotation about b, tilts axis toward t)
    side_deg: side tilt beta (rotation about t)
    """
    n = unit(n)
    t = unit(t - np.dot(t, n) * n)       # remove the normal component
    b = np.cross(n, t)
    frame = np.column_stack((t, b, n))   # right-handed: t x b = n
    al, be = np.radians(lead_deg), np.radians(side_deg)
    return frame @ Ry(al) @ Rx(be) @ Rx(np.pi)


def build_poses(points, normals, lead_deg=0.0, side_deg=0.0):
    """points, normals: (N, 3) arrays. Returns positions and rotation matrices."""
    points = np.asarray(points, float)
    normals = np.asarray(normals, float)
    tang = np.gradient(points, axis=0)   # finite-difference tangents
    mats = np.empty((len(points), 3, 3))
    for i in range(len(points)):
        mats[i] = tool_rotation(tang[i], normals[i], lead_deg, side_deg)
    return points, mats


def smooth_rotations(mats, window=5):
    """Sliding-window chordal-mean smoothing of orientations."""
    rots = Rot.from_matrix(mats)
    half = window // 2
    out = []
    for i in range(len(rots)):
        lo, hi = max(0, i - half), min(len(rots), i + half + 1)
        out.append(rots[lo:hi].mean().as_matrix())
    return np.array(out)


def orientation_speed_limit(points, mats, v_nom, omega_max):
    """Per-segment TCP speed so that angular rate stays below omega_max (rad/s)."""
    ds = np.linalg.norm(np.diff(points, axis=0), axis=1)
    rots = Rot.from_matrix(mats)
    dtheta = (rots[:-1].inv() * rots[1:]).magnitude()
    kappa = np.divide(dtheta, ds, out=np.zeros_like(ds), where=ds > 1e-9)
    v_lim = np.where(kappa > 1e-9, omega_max / np.maximum(kappa, 1e-9), np.inf)
    return np.minimum(v_nom, v_lim)
```

The tool axis (pointing back into the tool body) is `-mats[i][:, 2]`. Closed loops and the first and last points need special handling, because `np.gradient` uses one-sided differences at the ends. Library behavior can vary between versions.

#### Graph Search over Redundant Parameters

```python
import numpy as np


def plan_redundant_dof(ik_candidates, cost):
    """Dynamic programming over per-waypoint joint candidates.

    ik_candidates[i]: list of joint vectors valid at waypoint i
                      (all IK solutions times sampled psi values,
                      already filtered for limits and collisions)
    cost(qa, qb): transition cost between consecutive candidates
    Complexity is O(N * K^2) for N waypoints and K candidates each.
    """
    n = len(ik_candidates)
    if any(len(c) == 0 for c in ik_candidates):
        raise RuntimeError("a waypoint has no feasible candidate")
    best = [np.full(len(c), np.inf) for c in ik_candidates]
    parent = [np.full(len(c), -1, dtype=int) for c in ik_candidates]
    best[0][:] = 0.0
    for i in range(1, n):
        for j, qj in enumerate(ik_candidates[i]):
            costs = [best[i - 1][k] + cost(qk, qj)
                     for k, qk in enumerate(ik_candidates[i - 1])]
            k_min = int(np.argmin(costs))
            best[i][j] = costs[k_min]
            parent[i][j] = k_min
    j = int(np.argmin(best[-1]))
    if not np.isfinite(best[-1][j]):
        raise RuntimeError("no continuous path found")
    path = []
    for i in range(n - 1, -1, -1):
        path.append(ik_candidates[i][j])
        j = parent[i][j]
    return path[::-1]
```

Setting `cost` to infinity for configuration switches or joint jumps larger than a threshold enforces continuity.

**Example 1: Tool Axis for an Inclined Layer**

Given a layer surface tilted $20^\circ$ about the X axis, a travel direction along $+X$, and a lead angle $\alpha=10^\circ$ with $\beta=0$:

- $\mathbf{n}=(0,\;0.3420,\;0.9397)$ and $\mathbf{t}=(1,\;0,\;0)$
- $\mathbf{b}=\mathbf{n}\times\mathbf{t}=(0,\;0.9397,\;-0.3420)$
- Check: $\mathbf{t}\times\mathbf{b}=(0,\;0.3420,\;0.9397)=\mathbf{n}$

Applying the tool-axis formula:

$$\mathbf{a}=\sin10^\circ\,\mathbf{t}+\cos10^\circ\,\mathbf{n}\approx(0.1736,\;0.3368,\;0.9254)$$

This is a unit vector (norm $\approx1$, values rounded) that leans $10^\circ$ from the layer normal toward the travel direction.

**Example 2: Filament Feed Rate from Path Speed**

Filament diameter 1.75 mm, bead width $w=0.48$ mm, layer height $h=0.20$ mm, TCP speed $v=60$ mm/s:

$$A_b=0.20\,(0.48-0.20)+\frac{\pi(0.20)^2}{4}\approx0.0874\ \text{mm}^2$$



$$A_f=\frac{\pi(1.75)^2}{4}\approx2.405\ \text{mm}^2$$



$$v_f=\frac{A_b\,v}{A_f}\approx\frac{0.0874\times60}{2.405}\approx2.18\ \text{mm/s}$$

**Example 3: WAAM Wire Feed Speed and Stepover**

Wire diameter 1.2 mm, bead width $w=6$ mm, bead height $h=2.5$ mm, travel speed $v=6$ mm/s, parabolic bead model:

$$A_b\approx\frac{2}{3}(6)(2.5)=10\ \text{mm}^2,\qquad
A_f=\frac{\pi(1.2)^2}{4}\approx1.131\ \text{mm}^2$$



$$v_f=\frac{10\times6}{1.131}\approx53.1\ \text{mm/s}\approx3.18\ \text{m/min}$$

The area-conservation stepover is $s=\tfrac{2}{3}w=4$ mm. [Inference] The usable values must be calibrated experimentally for the specific wire, shielding gas, and power source, since real bead profiles and transfer efficiency deviate from the idealized model.

**Example 4: Allowable Tilt Next to a Wall**

Nozzle cone half-angle $\delta=15^\circ$, wall height $H=20$ mm, horizontal distance from tip to wall $D=15$ mm:

$$\phi_{\max}=\arctan\!\left(\frac{15}{20}\right)-15^\circ\approx36.9^\circ-15^\circ\approx21.9^\circ$$

The tool may tilt up to about $22^\circ$ toward the wall under the simplified cone model. A full mesh collision check should confirm this.

**Example 5: TCP Error Amplified by Reorientation**

With a $0.5$ mm TCP offset error perpendicular to the rotation axis and a $30^\circ$ reorientation:

$$\lVert\Delta\mathbf{p}\rVert=2(0.5)\sin(15^\circ)\approx0.26\ \text{mm}$$

A bead-placement error of about a quarter millimeter appears from the reorientation alone.

### Common Pitfalls and Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Bead height or width varies at corners | TCP slows without matching feed reduction | Synchronize feed with actual TCP speed, add corner blending |
| Tool "jumps" or wrist flips mid-layer | Passing near a wrist singularity or switching IK configuration | Use redundancy ($\psi$, positioner), constrain configuration, reroute |
| Position error grows when tilting | TCP calibration error amplified by rotation | Recalibrate the TCP and verify with multi-pose touch-up |
| Cable or hose winding after a few layers | Continuous rotation about the tool axis around closed loops | Alternate direction, unwind between layers, use rotary joint with unlimited travel |
| Collision with previously printed wall | Orientation chosen from normal only | Add collision-aware orientation selection and per-layer collision updates |
| Rough staircase on inclined surface | Layer thickness too large for the local slope | Adaptive layer height or conformal slicing |
| Humps or craters at seams | Arc or laser start/stop events | Use continuous paths, move seams, tune ramp-up and ramp-down |
| Jittery motion along curved path | Noisy normals from faceted geometry | Filter the orientation field and limit angular rate |
| Progressive height drift | Heat accumulation or process drift | Closed-loop height measurement and speed or Z correction, interpass dwell |

### Validation Checklist

- Verify the right-handedness and sign conventions of the tool frame against the controller (lead sign, tool z direction, Euler convention).
- Dry-run the full path with the process off and check collision, reach, joint limits, and cable behavior.
- Plot the joint velocity, acceleration, and manipulability along the whole path.
- Print a test wall and cross-section it to calibrate $w$, $h$, and stepover.
- Compare the measured TCP speed to the programmed value at corners and orientation changes.
- Measure geometric deviation from CAD, surface roughness, and the count of start/stop events.

**Conclusion**

Print path planning and tool orientation control form a single coupled problem. The path defines where material goes, the orientation defines how the tool meets the surface, and the kinematics and process physics decide whether that combination is executable and produces sound material. A robust planner builds poses from the slicing geometry, sets process parameters from mass conservation, assigns orientations that satisfy process, overhang, and collision constraints, resolves redundancy to keep the arm well-conditioned, and closes the loop with measurement. Behavior details vary with the process, controller, and tooling, so every limit and starting value here should be confirmed with trials on the actual system.

**Related Topics**

- Tool Center Point calibration methods and verification
- Inverse kinematics solvers and redundancy resolution for 6R manipulators
- Time-optimal path parameterization and jerk-limited motion
- Non-planar and conformal slicing algorithms
- Wire arc additive manufacturing process control and interpass thermal management
- Directed energy deposition nozzle design (coaxial, side-fed, wire-fed)
- In-process monitoring: melt-pool sensing, laser line scanning, thermal imaging
- Collision checking and swept-volume analysis for evolving part geometry
- Positioner kinematics and coordinated external axes
- Hybrid additive–subtractive cell design and end-effector changers
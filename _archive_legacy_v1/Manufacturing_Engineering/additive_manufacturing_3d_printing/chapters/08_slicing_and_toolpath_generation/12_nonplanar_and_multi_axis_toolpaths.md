## Nonplanar and Multi Axis Toolpaths


### Overview

Conventional slicing for material extrusion (FDM/FFF) decomposes a model into stacked planar layers of constant orientation (the build direction is always $+Z$) and deposits material with a nozzle that stays vertical. This is called **2.5D planar slicing**. It is simple and robust, but it imposes limitations:

- **Stair-stepping** on any surface that is not vertical or horizontal.
- **Anisotropy**: interlayer bonds are weaker than in-layer bonds, so strength depends on the load direction relative to $Z$.
- **Support requirements** for overhangs beyond the printable angle.
- **Poor alignment** between toolpaths and load paths or surface curvature.

**Nonplanar toolpaths** relax the planar-layer assumption by varying the nozzle $Z$ coordinate within a layer (curved layers) while keeping the nozzle orientation fixed (3-axis machine). **Multi-axis toolpaths** add rotational degrees of freedom (4-, 5-, or 6-axis kinematics, via a tilting/rotating bed, a tilting head, or a robot arm), so the deposition direction and nozzle orientation can change relative to the part.

**Key Points**

- Nonplanar slicing reshapes the layer surfaces; multi-axis printing reorients the nozzle or the part.
- The two are complementary and often combined (for example, curved layers deposited with a tilted nozzle).
- The principal gains are surface quality, mechanical performance, and reduced supports. The principal costs are collision risk, slicer and kinematic complexity, calibration burden, and limited tooling support.
- This is a fast-moving area with a mix of research code, open-source experiments, and commercial products. Behavior, parameter names, and availability vary by tool, firmware, and hardware, so the values and workflows below are starting points rather than guarantees.

---

### Taxonomy of Approaches

| Category | Axes | Nozzle Orientation | Layer Geometry | Typical Hardware |
| --- | --- | --- | --- | --- |
| Planar (baseline) | 3 (X, Y, Z) | Fixed vertical | Flat | Cartesian, CoreXY, delta |
| Nonplanar top surfaces / ironing | 3 | Fixed vertical | Flat interior, curved top | Standard 3-axis printer |
| Fully nonplanar (curved layers) | 3 | Fixed vertical | Curved throughout | Standard 3-axis printer with clearance mods |
| Conical slicing | 3 | Fixed vertical | Cone-shaped shells | Standard 3-axis printer, steep nozzle geometry |
| 4-axis (rotary) | 4 (XYZ + A or B) | Fixed or tilted | Planar or helical | Rotating mandrel or tilting bed |
| 5-axis (bed or head tilt) | 5 (XYZ + two rotations) | Variable | Curved or reoriented planar | Trunnion bed, tilting gantry |
| Robotic 6-axis | 6 | Variable | Arbitrary | Industrial arm with extruder end effector |
| Conformal / wrapped printing | 4–6 | Variable | Following an existing surface | Robot or multi-axis printer |

---

### Motivation and Benefits

#### Surface Quality

For a surface inclined at angle $\alpha$ from the horizontal, the cusp height of a planar layer stack is approximately:

$$c = h \cos\alpha$$

where $h$ is the layer height. Nonplanar layers conform to the surface so the effective $\alpha$ approaches zero relative to the local layer surface, which reduces the cusp height on curved faces [Inference: real reduction depends on bead shape, nozzle geometry, and overlap].

#### Mechanical Strength

In planar printing, the weakest direction is normal to the layers. If layers can be aligned so that bond planes are not perpendicular to the principal stress, strength improves. A simple orientation model uses the angle $\phi$ between the principal stress direction and the deposited bead direction:

$$\sigma_{eff}(\phi) \approx \sigma_{\parallel}\cos^2\phi + \sigma_{\perp}\sin^2\phi$$

This is an illustrative interpolation between along-bead strength $\sigma_{\parallel}$ and across-bead strength $\sigma_{\perp}$ and is not a validated constitutive law [Inference]. It captures the point that aligning deposition with load paths raises effective strength.

#### Reduced Supports

Tilting the build direction (or the nozzle) relative to an overhanging face lets that face be printed as if it were a supported or shallow-angle surface. If the effective overhang angle relative to the local build direction is reduced below the printable threshold, supports can be eliminated for that region.

#### Other Benefits

- Printing onto curved or existing substrates (conformal printing).
- Continuous fiber orientation control in composite printing.
- Seamless helical or spiral walls on tubular parts.
- Reduced print time for some parts when fewer, larger-scale curved layers replace many small planar layers [Inference].

---

### Nonplanar Slicing (3-Axis, Curved Layers)

#### Core Idea

Instead of slicing with the plane $z = z_k$, the slicer slices with a family of surfaces $z = f_k(x, y)$ that vary in height across the layer. The nozzle follows the surface in $Z$ while moving in $XY$.

#### Layer Surface Definition

A common formulation defines a deformation of the planar layer stack. For example, a height-offset field $\Delta z(x, y)$ is blended in progressively:

$$z_k(x, y) = z_k^{0} + w_k\, \Delta z(x, y), \qquad w_k = \text{blend}(k)$$

where $z_k^{0}$ is the nominal planar height of layer $k$ and $w_k$ transitions from 1 (layers closely follow the target surface) near the top to 0 (flat layers) deeper in the part. The blend must keep consecutive layers from intersecting and keep layer spacing within a feasible range.

#### Layer Thickness Constraint

For consecutive layer surfaces $z_k$ and $z_{k+1}$, the local layer thickness is:

$$h_k(x, y) = z_{k+1}(x, y) - z_k(x, y)$$

and must remain within the nozzle's printable range:

$$h_{min} \le h_k(x, y) \le h_{max}$$

Typical practical bounds are a fraction to about 80% of the nozzle diameter $d_n$, though exact limits depend on the nozzle, material, and flow [Inference]. Variable $h_k$ means volumetric flow must vary along the path.

#### Slope Limit and Nozzle Collision

On a 3-axis machine with a vertical nozzle, the nozzle body, heater block, and fan duct can strike already-printed material if the surface slope is too steep. The collision-free condition depends on the nozzle's outer cone angle $\beta$ measured from vertical. A conservative slope limit is:

$$\alpha_{max} \lesssim 90^\circ - \beta - \epsilon$$

where $\epsilon$ is a safety margin. Standard nozzles with large heater blocks may permit only shallow slopes, so specialized slender or conical nozzles are used for steeper surfaces [Inference: exact numbers depend on hardware geometry].

#### Flow Compensation

The extruded volume per unit path length depends on layer thickness $h$, line width $w$, and path length element $ds$. For a path along a surface with slope, the true 3D path length element is:

$$ds = \sqrt{dx^2 + dy^2 + dz^2}$$

and the filament length to extrude is:

$$dE = \frac{A_{bead}(h, w)}{A_{fil}}\, ds, \qquad A_{fil} = \pi \left(\frac{d_f}{2}\right)^2$$

where $A_{bead}$ is the bead cross-sectional area and $d_f$ is the filament diameter. Planar slicers compute $ds$ in the $XY$ plane only, so nonplanar slicers must use the 3D length. A common mistake is leaving the extrusion computed from the $XY$ length, which under-extrudes on steep slopes.

**Example**

For $h = 0.2\,\text{mm}$, $w = 0.45\,\text{mm}$, $d_f = 1.75\,\text{mm}$, using the stadium approximation $A_{bead} \approx h(w-h) + \pi (h/2)^2$:

$$A_{bead} \approx 0.2(0.25) + \pi(0.1)^2 = 0.05 + 0.0314 = 0.0814\,\text{mm}^2$$



$$A_{fil} = \pi (0.875)^2 \approx 2.405\,\text{mm}^2$$



$$\frac{dE}{ds} = \frac{0.0814}{2.405} \approx 0.0338$$

so a 10 mm 3D path segment requires about $0.338\,\text{mm}$ of filament.

#### Common Nonplanar Strategies

**Nonplanar top surfaces.** Only the top few layers are bent to follow the model's curved upper surface, while the interior remains planar. This is the most robust variant and reduces stair-stepping on domes and ramps.

**Z-anti-aliasing.** Rather than moving the nozzle in $Z$ across a full layer, the slicer slightly varies $Z$ and flow at the layer boundary to approximate a sloped surface and smooth the stair-step. It trades some dimensional precision for improved appearance [Inference].

**Conical slicing.** Layers are shells of cones rather than planes. For a cone half-angle $\gamma$ about the build axis, layer surfaces are:

$$z = z_0 + k\,h + \rho \tan\gamma$$

where $\rho = \sqrt{x^2 + y^2}$ is the radial distance from the axis. Each layer then tilts outward by angle $\gamma$ relative to horizontal, so a face that is a steep overhang in planar slicing becomes a shallow-angle surface relative to the local layer. This can print overhangs of angle up to roughly $\gamma$ beyond the normal limit without supports, within the nozzle collision constraint [Inference: usable $\gamma$ is bounded by nozzle clearance].

**Sinusoidal and wavy layers.** Layers follow a sinusoidal height field (for example, $z = z_k + A\sin(2\pi x/\lambda)$) to improve interlayer interlocking and strength through increased bond area. This is an active research topic and results vary by material and geometry [Inference].

**Field-based (scalar-field) slicing.** The slicer defines a scalar field $\phi(\mathbf{x})$ over the model volume and extracts iso-surfaces $\phi(\mathbf{x}) = c_k$ as layers. The field can be optimized to align layers with stress, curvature, or support-free requirements. Toolpaths are then generated on each iso-surface.

---

### Multi-Axis Printing

#### Kinematic Configurations

| Configuration | Description | Notes |
| --- | --- | --- |
| Tilting/rotating bed (trunnion) | Bed rotates about two axes while the head moves in XYZ | Part orientation changes; gravity acts along different part directions |
| Tilting head | Nozzle tilts while the bed stays level | Gravity relative to the part stays fixed; collision risk with the bed |
| Rotary (4th-axis) | Part rotates about a horizontal axis, nozzle fixed | Good for tubes and cylindrical parts |
| Robotic arm | 6 DOF end effector | Large workspace, complex calibration |
| Gantry plus tilt | Hybrid gantry with a tilting extruder | Used in some research and commercial machines |

A critical distinction: with a rotating bed, the printed part's orientation changes relative to gravity during deposition, so partially solidified material can sag or shift. With a tilting head, gravity stays aligned with the part's original build direction.

#### Pose Representation

A tool pose is a position and orientation:

$$\mathbf{T} = \begin{bmatrix} \mathbf{R} & \mathbf{p} \\ \mathbf{0} & 1 \end{bmatrix}, \qquad \mathbf{R} \in SO(3),\ \mathbf{p} \in \mathbb{R}^3$$

The slicer outputs a sequence of tool-tip positions $\mathbf{p}_i$ and tool axis directions $\mathbf{a}_i$ (unit vectors), where $\mathbf{a}_i$ is typically the nozzle's axis pointing from the heater block toward the tip. Orientations are commonly encoded as Euler angles, quaternions, or the vector $(i, j, k)$ and later converted to machine axis angles.

#### Inverse Kinematics

The controller or post-processor converts a desired tool-tip pose into machine axis values. For a two-axis tilting-bed machine with rotations about $A$ and $C$, the transform maps part coordinates to machine coordinates:

$$\mathbf{p}_{machine} = \mathbf{R}_C(c)\,\mathbf{R}_A(a)\,\mathbf{p}_{part} + \mathbf{t}$$

and the tool axis direction in the part frame $\mathbf{a}_{part}$ determines $(a, c)$. Solutions are generally non-unique: two angle pairs can produce the same tool orientation, and the post-processor must select one, avoiding discontinuities and joint limits.

**Singularities.** When the tool axis aligns with a rotary axis (for example, vertical on a $C$-axis machine), the angle $c$ becomes undefined and small changes in direction cause large changes in $c$. Toolpath planners must avoid or smooth around these regions.

#### Feed Rate and Inverse-Time Feed

With rotary axes, a constant linear feed rate $F$ at the tool tip does not correspond to constant axis speeds. Some controllers support **inverse-time feed mode** (G93 in some G-code dialects), where $F$ specifies the reciprocal of the time to complete a move:

$$F_{inv} = \frac{1}{\Delta t}$$

Using inverse time ensures that the tool-tip speed is controlled even when large rotary motions are involved. Support depends on firmware, and many hobby firmwares lack it, so rotary-axis feed handling can be a limitation [Inference: varies by firmware and version].

For a move of tool-tip length $\Delta s$ at desired speed $v$:

$$\Delta t = \frac{\Delta s}{v}, \qquad F_{inv} = \frac{v}{\Delta s}$$

#### Extrusion Under Rotation

The extruded volume must be computed from the true tool-tip path in the part frame, not from the machine-axis motion. A post-processor that converts part-frame paths to machine-frame G-code must preserve the extrusion per unit of part-frame path length. Any resampling of the path (to keep rotary motion linear in joint space, for example) also requires recomputing $E$.

#### Reorienting the Build Direction

A multi-axis slicer can assign different build directions to different regions of a model:

1. **Segmentation**: divide the model into regions where a single build direction yields acceptable overhangs and surface quality.
2. **Build-direction assignment**: choose a direction $\mathbf{d}_r$ for each region $r$ to minimize support volume, stair-stepping, or stress misalignment.
3. **Ordering**: sequence regions so that each can be printed on top of already-completed material without collisions.
4. **Transitions**: ensure smooth bonding where regions meet.

A support-minimizing objective for a region with surface normals $\mathbf{n}_j$ and area $A_j$ can be written as:

$$\min_{\mathbf{d}}\ \sum_j A_j \cdot \max\left(0,\ \theta_j(\mathbf{d}) - \theta_{max}\right), \qquad \theta_j(\mathbf{d}) = \arccos(\mathbf{n}_j \cdot (-\mathbf{d}))$$

where $\theta_j$ is the overhang angle of facet $j$ relative to the build direction $\mathbf{d}$ and $\theta_{max}$ is the maximum self-supporting angle. This is an illustrative formulation, since real planners also include collision, ordering, and bonding constraints.

---

### Toolpath Planning Algorithms

#### Surface-Following Path Generation

On a curved layer surface $\mathcal{S}_k$, toolpaths are generated by:

1. **Offsetting**: computing geodesic or iso-contour offsets of the boundary curve on the surface to produce perimeters.
2. **Iso-parametric or iso-scalar curves**: extracting infill lines as level sets of a scalar field on the surface.
3. **Geodesic or constant-spacing patterns**: spacing adjacent paths evenly measured along the surface to avoid gaps or overlaps on curved geometry.

Because distances on a curved surface differ from planar distances, naive projection of a planar infill pattern onto the surface distorts line spacing. Line spacing error grows with slope.

#### Constant Spacing Under Slope

Projecting parallel lines of planar spacing $s$ onto a surface inclined at $\alpha$ preserves spacing in the direction perpendicular to the slope gradient but stretches the path length along it. Lines running across the slope remain spaced $s$ apart in $XY$, but their on-surface perpendicular spacing becomes:

$$s_{surf} = s \sqrt{1 + \tan^2\alpha\,\cos^2\psi}$$

where $\psi$ is the angle between the line's normal and the slope direction. Lines that run uphill are spaced more closely on the surface than their $XY$ projection suggests in the cross-slope direction [Inference: exact expression depends on parameterization]. Surface-aware planners compensate by spacing paths in the surface metric.

#### Collision Avoidance

For a vertical nozzle, collision checks compare the nozzle cone and heater block geometry with the already-printed mesh and the deposition-surface slope. For a tilted nozzle, full 3D collision checking is needed between:

- Nozzle, heater block, and fan duct vs. the part.
- Printhead vs. the bed and frame.
- Part vs. the machine as the bed rotates.

Common techniques include signed distance fields of the printed state, voxel occupancy grids updated layer by layer, and conservative swept-volume tests. Tools fail in practice from incomplete collision models, so a safety margin and a dry-run simulation are standard practice.

#### Path Continuity and Smoothing

Rotary axis motion should be smooth. Planners apply:

- **Angular rate limits** on tool orientation change per unit path length.
- **Orientation smoothing** (for example, spherical linear interpolation between consecutive orientations):

$$\mathbf{q}(t) = \frac{\sin((1-t)\Omega)}{\sin\Omega}\mathbf{q}_0 + \frac{\sin(t\Omega)}{\sin\Omega}\mathbf{q}_1$$

where $\mathbf{q}_0, \mathbf{q}_1$ are unit quaternions and $\Omega$ is the angle between them.

- **Resampling** so segments are short enough that linearly interpolated rotary motion approximates the intended curve.

#### Layer Ordering and Time Between Layers

Nonplanar layers and reoriented regions change the time interval between neighboring depositions. Interlayer temperature at the bond interface influences adhesion, so planners may add dwell times, cooling control, or ordering that avoids depositing on material that has become too cold or is still molten [Inference: effect magnitude varies by material].

---

### Slicer and Software Landscape

The tooling in this area is a mix of research projects, community plugins, and commercial offerings. Capabilities, maintenance status, and interfaces change frequently, so verify against current documentation.

| Tool Type | Examples (non-exhaustive) | Role |
| --- | --- | --- |
| General slicers with partial nonplanar features | Z anti-aliasing and nonplanar-top plugins or forks of Cura/PrusaSlicer-family tools | Limited, usually top-surface only |
| Parametric / node-based CAM | Grasshopper-based workflows (for example, with robot-control plugins), Blender scripting | Custom curved and multi-axis paths |
| Research multi-axis slicers | Academic open-source projects for curved-layer and 5-axis slicing | Algorithmic prototypes |
| Robot programming environments | Vendor robot controllers, ROS-based pipelines | Execute 6-axis deposition with path planning |
| Commercial multi-axis AM software | Dedicated multi-axis printer vendors' proprietary slicers | Integrated slicing, simulation, and control |

For specifics on a given project, inspect its documentation and repository, since interfaces and supported hardware change.

#### Typical Workflow

```mermaid
flowchart TD
    A[Input mesh / CAD] --> B[Analyze geometry: overhangs, curvature, load paths]
    B --> C{Strategy}
    C -- Nonplanar 3-axis --> D[Define layer surfaces: height field, cone, or scalar field]
    C -- Multi-axis --> E[Segment model and assign build directions]
    D --> F[Generate toolpaths on layer surfaces]
    E --> F
    F --> G[Plan tool orientation and smooth rotary motion]
    G --> H[Collision check against printed state and machine]
    H --> I{Collision-free?}
    I -- No --> J[Adjust slope limits, orientation, or ordering]
    J --> F
    I -- Yes --> K[Compute 3D-length extrusion and feed]
    K --> L[Post-process to machine G-code with inverse kinematics]
    L --> M[Simulate and dry-run]
    M --> N[Print]
```

---

### G-code and Firmware Considerations

#### Axis Words and Kinematics Modes

Multi-axis G-code adds rotary axis words, for example:

```gcode
G1 X50.0 Y30.0 Z12.5 A15.0 C90.0 E0.842 F1200
```

Here `A` and `C` are rotary axes in degrees. Whether the controller interprets `X Y Z` as part coordinates (with the controller applying the kinematic transform, often called tool-center-point control or TCP) or as machine coordinates depends on the firmware and configuration.

| Mode | Behavior | Implication |
| --- | --- | --- |
| Machine-coordinate output | Post-processor performs inverse kinematics; controller moves axes directly | Works on simple firmware; paths must be finely resampled to avoid tool-tip deviation between points |
| TCP / RTCP / tool-center-point control | Controller keeps the tool tip on the commanded path while rotating | Higher fidelity; requires advanced controllers or custom firmware |

Without TCP, linear interpolation in joint space makes the tool tip trace a curve that deviates from the intended straight line, with deviation growing with segment length and rotation. The slicer must therefore subdivide moves so that the deviation stays below a tolerance.

#### Firmware Support

- **Klipper**: supports extra axes and custom kinematics through configuration and extras, and community projects implement 4- and 5-axis kinematics. Support is experimental and varies by version [Inference].
- **Marlin**: supports additional axes (I, J, K, U, V, W) in certain builds, with limited kinematic transforms.
- **RepRapFirmware**: supports custom kinematics and additional axes, with documented configuration for some multi-axis setups.
- **LinuxCNC and industrial controllers**: have mature TCP and kinematics support, used in some research and industrial systems.

Check the documentation for your firmware version for axis limits, kinematics, and inverse-time feed support.

#### Pressure Advance and Extrusion Dynamics

Pressure advance and linear advance are tuned for planar motion and nominal speeds. With variable layer thickness, steep slopes, and rotary motion, effective volumetric flow rate changes continuously, so a single pressure advance coefficient may be suboptimal. Mitigation includes limiting volumetric flow rate and slowing down in regions of rapid thickness change.

The volumetric flow rate is:

$$Q = A_{bead}\, v$$

and nonplanar paths with variable $h$ should respect a maximum $Q_{max}$ set by the hotend.

---

### Calibration

Multi-axis and nonplanar printing depends heavily on calibration accuracy.

| Calibration Item | Purpose |
| --- | --- |
| Nozzle tip position (tool-center-point offset) | Keeps the tip at the commanded point as axes rotate; errors cause path distortion |
| Rotary axis center offsets | Aligns the rotation axis with the model's coordinate frame |
| Rotary axis zero angles | Defines the axis angle of the reference orientation |
| Bed or part reference frame | Establishes where the part sits relative to the rotation axes |
| Z-offset across tilt | Ensures consistent first-layer height on a tilted bed |
| Extrusion flow vs. layer thickness | Verifies flow across the thickness range used |
| Tool length | Needed for accurate TCP when the nozzle is swapped |

A small tool-tip offset error $\delta$ produces tool-tip position error that grows with rotation: for a rotation by angle $\theta$ about an axis at distance $r$ from the tip, the position error is approximately:

$$\epsilon \approx 2 r \sin\left(\frac{\theta}{2}\right) \cdot \frac{\delta}{r} = 2\delta\sin\left(\frac{\theta}{2}\right)$$

for an offset of magnitude $\delta$ perpendicular to the rotation direction. Even sub-millimeter offsets can produce visible defects at large rotations [Inference: simplified planar model].

---

### Material and Process Considerations

- **Gravity and sagging**: with a rotating bed, the orientation of the part relative to gravity changes, so molten material can droop in directions that planar slicing never encounters.
- **Cooling airflow**: fan ducts are designed for a vertical nozzle. Tilting changes where air lands relative to the bead, and the airflow may blow onto the part's other surfaces or fail to reach the deposition point.
- **Adhesion on angled surfaces**: deposition onto steep or inverted surfaces relies more on bead adhesion and cooling than on squish against a flat layer.
- **Layer-thickness variation**: wide thickness ranges alter heat transfer and bonding, so interlayer strength may vary across the part.
- **Material choice**: materials with fast solidification and low shrinkage (for example, PLA) are common in demonstrations, while high-shrinkage materials add warping complexity on curved geometry [Inference].
- **Continuous fiber and composite deposition**: multi-axis motion allows fiber orientation control, but fiber cannot be bent sharply, imposing a minimum radius of curvature on paths.

---

### Failure Modes

| Symptom | Likely Cause | Mitigation |
| --- | --- | --- |
| Nozzle or heater block strikes the part | Slope or tilt exceeds clearance; incomplete collision model | Reduce slope limit; use a slender nozzle; simulate the full machine |
| Under-extrusion on slopes | Extrusion computed from XY length instead of 3D length | Compute $E$ from the true 3D path |
| Gaps or ridges on curved surfaces | Planar spacing projected onto the surface | Use surface-metric spacing |
| Tool-tip drift during rotation | Wrong tool offset or missing TCP | Recalibrate offsets; subdivide moves |
| Visible bands at orientation changes | Abrupt tool-axis changes; flow transients | Smooth orientation; slow down near transitions |
| Sagging on rotated parts | Gravity direction changed relative to the part | Prefer tilting head, add cooling, or change orientation |
| Layer separation between regions | Poor bonding at region boundaries | Overlap regions; adjust temperature and ordering |
| Axis limit or singularity errors | Tool axis near a rotary axis alignment | Reroute orientation; choose an alternate inverse solution |
| Inconsistent flow at thickness extremes | Pressure advance tuned for planar motion | Limit $Q$; retune; narrow the thickness range |

---

### Practical Design and Process Guidance

- **Start with nonplanar top surfaces** on a standard 3-axis printer to build experience before moving to full curved-layer or multi-axis printing.
- **Verify clearance** of the nozzle and heater block before attempting steep slopes, and consider a conical or slender nozzle design.
- **Simulate everything**: use a kinematic and collision simulation before printing, particularly with tilted heads or robot arms.
- **Print slowly at first**: limit speed and acceleration while validating calibration.
- **Isolate variables**: calibrate flow, then tool offset, then rotary axes, before combining them.
- **Keep paths smooth**: avoid sharp orientation changes and rotary reversals mid-path.
- **Document the coordinate conventions**: part frame, machine frame, axis sign conventions, and units (degrees vs. radians) differ across tools and are a common source of errors.
- **Design for the process**: model parts with surfaces that suit the chosen strategy, such as gently curved shells for nonplanar tops or tubular forms for rotary printing.

---

### Applications

| Application | Benefit |
| --- | --- |
| Domed or curved cosmetic surfaces | Smooth surface without stair-stepping |
| Pipes, elbows, and tubular structures | Support-free printing by reorienting the build direction or rotating the part |
| Lightweight shells and lattice structures | Continuous curved paths with aligned deposition |
| Structural parts under known load | Deposition aligned with load paths for improved strength |
| Conformal electronics and printing on existing objects | Deposition onto non-flat substrates |
| Large-scale and architectural printing | Robotic arms with curved layers and fewer supports |
| Composite and continuous-fiber parts | Fiber orientation control along load paths |
| Medical and custom-fit devices | Printing on or around curved, patient-specific geometry |

---

### Limitations and Open Challenges

- **Software maturity**: much of the tooling is experimental, with limited support and documentation compared with planar slicers.
- **Hardware availability**: multi-axis machines are less common and more expensive, and retrofitting involves mechanical, electrical, and firmware work.
- **Process predictability**: material behavior on tilted or curved deposition is less characterized, and strength outcomes vary [Inference].
- **Computation**: collision checking and field optimization are computationally demanding for complex models.
- **Standards and validation**: few established standards exist for qualifying nonplanar or multi-axis parts.
- **Interoperability**: G-code dialects and kinematic conventions are not standardized across machines.

---

### Conclusion

Nonplanar and multi-axis toolpaths extend extrusion-based additive manufacturing beyond stacked flat layers. By curving the layer surfaces, tilting the nozzle, or reorienting the part, they reduce stair-stepping, lessen support needs, and allow deposition to follow geometry and load paths. These benefits come at the cost of more complex slicing mathematics, 3D-length extrusion calculation, kinematic transforms, collision avoidance, and demanding calibration. A pragmatic path starts with nonplanar top surfaces on a conventional printer, then progresses to curved layers and finally multi-axis motion as simulation, calibration, and hardware capabilities mature.

**Related Topics**

- Support generation and self-supporting angle analysis
- Variable layer height and adaptive slicing
- Scalar-field and iso-surface based slicing
- Robotic additive manufacturing and robot path planning
- Inverse kinematics and tool-center-point control
- Continuous fiber composite printing and fiber path planning
- Collision detection and swept-volume simulation
- Pressure advance and volumetric flow limiting
- Conformal printing and printing on curved substrates
- Multi-axis firmware configuration (Klipper, Marlin, RepRapFirmware, LinuxCNC)
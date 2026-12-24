## Bin Picking Workflows and Collision-Free Approach Planning


### Introduction and Problem Definition

**Bin picking** is the task of using a robot with an end-effector (a parallel-jaw gripper, suction cup, or hybrid tool) to remove items one at a time from a container in which they lie in unstructured poses. The robot must perceive a cluttered scene, choose a pick, reach into a confined volume bounded by walls without striking anything, and deliver the item to a place location. **Collision-free approach planning** is the part of this task that produces a motion bringing the end-effector to the chosen grasp pose and back out of the bin without contacting the bin, neighboring items, or the robot itself, other than the intended contact with the target item.

Bin-picking scenarios are commonly classified along two axes:

| Axis | Easier end | Harder end |
| --- | --- | --- |
| Object variety | Single known part type (homogeneous) | Mixed SKUs or unknown objects |
| Arrangement | Structured (layered, fixtured, partially ordered) | Random (tangled, interlocked, stacked) |
| Object knowledge | CAD model and known grasp database | Model-free, learned grasp detection |
| Object properties | Rigid, opaque, matte | Deformable, transparent, reflective, bagged |
| Throughput demand | Relaxed cycle time | Hundreds of picks per hour |

Characteristic difficulties include:

- **Occlusion and partial views**: items under other items are invisible, and the depth sensor sees only the top layer.
- **Confined workspace**: bin walls restrict approach directions and gripper orientations, especially near corners.
- **Entanglement and interlocking**: hooks, springs, and bent parts lift together or resist extraction.
- **Sensor artifacts**: specular, transparent, and dark surfaces produce missing or wrong depth.
- **Cycle-time pressure**: perception, planning, and motion must be overlapped to meet throughput targets.

The planning problem can be stated as choosing a grasp $g^{*}$ and a motion $\xi^{*}$ such that:

$$g^{*} = \arg\max_{g \in \mathcal{G}} S(g) \quad \text{s.t.} \quad \exists\, \xi:\; \xi(0)=q_{\text{start}},\; \xi(1)\in \mathrm{IK}(g),\; d\big(\text{robot}(\xi(t)),\, \mathcal{O}_{\text{scene}}\big) \ge \delta\;\; \forall t$$

where $\mathcal{G}$ is the set of grasp candidates, $S$ is a composite score, $\mathrm{IK}(g)$ is the set of joint configurations (solutions of **inverse kinematics**, the mapping from a desired end-effector pose to joint angles) that realize $g$, $\mathcal{O}_{\text{scene}}$ is the observed scene geometry, and $\delta$ is a safety margin.

**Key Points**

- Bin picking is a closed pipeline of perception, candidate generation, feasibility filtering, motion planning, guarded execution, and verification, and failures in any stage are handled by recovery behaviors.
- Collision checking enters twice: as a filter on candidate grasps (is the gripper body free at the grasp pose?) and as a constraint on the motion (is the whole approach path free?).
- Most of the engineering effort in production cells goes into calibration, robust filtering, and recovery, not into any single algorithm.
- Reported performance depends strongly on gripper, object set, sensor, and cell layout. Behavior may vary across installations.

### End-to-End Workflow

#### Stage Overview

| Stage | Purpose | Main outputs |
| --- | --- | --- |
| 1. Cell readiness | Verify calibration, bin presence, robot out of camera view | Go/no-go flag |
| 2. Acquisition | Capture depth (and optionally RGB) of the bin | Point cloud or depth image |
| 3. Preprocessing | Crop to bin interior, remove outliers, fill holes, segment | Cleaned scene cloud |
| 4. Detection | Estimate object poses or detect grasps directly | Object instances or raw grasp proposals |
| 5. Candidate generation | Produce grasp poses and gripper openings | Candidate list with quality scores |
| 6. Feasibility filtering | Reject grasps that collide or are unreachable | Filtered candidate list |
| 7. Ranking | Combine quality, clearance, reachability, and motion cost | Ordered candidates |
| 8. Approach planning | Plan pre-grasp, linear approach, retreat, and transit | Trajectory set |
| 9. Execution | Move with speed limits and guarded contact | Grasp attempt |
| 10. Verification | Confirm that the item is held | Success/failure |
| 11. Place | Transport and release | Item delivered |
| 12. Recovery | Re-scan, agitate, nudge, or blacklist regions | Next attempt |

```mermaid
flowchart TD
    A["Trigger: bin present and robot clear of camera view"] --> B["Acquire 3D scan"]
    B --> C["Preprocess: crop bin ROI, filter noise"]
    C --> D{"Bin empty?"}
    D -- Yes --> Z["Signal bin empty and request new bin"]
    D -- No --> E["Detect objects and estimate poses, or detect grasps"]
    E --> F["Generate grasp candidates"]
    F --> G["Filter: gripper collision, bin walls, reachability"]
    G --> H{"Feasible candidates?"}
    H -- No --> R["Recovery: re-scan, agitate bin, or nudge items"]
    R --> B
    H -- Yes --> I["Rank by composite score"]
    I --> J["Plan: pre-grasp, linear approach, retreat, transit"]
    J --> K{"Plan found?"}
    K -- No --> L["Take next ranked candidate"]
    L --> J
    K -- Yes --> M["Execute guarded approach and close gripper"]
    M --> N{"Grasp verified?"}
    N -- No --> O["Release, log failure, mask region"]
    O --> B
    N -- Yes --> P["Retreat, transport, place"]
    P --> B
```

#### Pipelining

A naive sequential cycle spends the robot's idle time on perception and planning. Because the camera needs an unobstructed view of the bin, the robot is usually parked outside the field of view during the scan. A common optimization overlaps stages:

- Scan and plan the next pick while the robot is still transporting or placing the previous item, as soon as the arm has left the camera's view.
- Plan several ranked candidates in parallel threads, and start execution with the first one that returns a valid plan.
- Precompute the transit segment between the place pose and a fixed over-bin waypoint offline, since both ends are known.

The cycle time with no overlap is:

$$T_{\text{cycle}} = T_{\text{scan}} + T_{\text{perc}} + T_{\text{plan}} + T_{\text{approach}} + T_{\text{grasp}} + T_{\text{retreat}} + T_{\text{transport}} + T_{\text{place}} + T_{\text{return}}$$

With perception and planning fully hidden behind robot motion, the cycle approaches:

$$T_{\text{cycle}} \approx \max\big(T_{\text{scan}} + T_{\text{perc}} + T_{\text{plan}},\; T_{\text{motion}}\big), \qquad T_{\text{motion}} = T_{\text{approach}} + T_{\text{grasp}} + T_{\text{retreat}} + T_{\text{transport}} + T_{\text{place}} + T_{\text{return}}$$

Overlap is only possible when the scan can be taken while the arm is out of view. If the arm is visible, the scan must wait.

**Key Points**

- Overlapping perception with motion is typically the largest single cycle-time improvement that needs no hardware change [Inference: gain depends on the ratio of compute time to motion time].
- A scene that changes during overlap (a neighboring item shifted by the previous pick) can invalidate a precomputed plan. Systems either rescan after each pick or verify candidate validity against a short post-pick rescan.

### Cell Design and Calibration

#### Coordinate Frames

A bin-picking cell has at least four frames: the robot base $\{B\}$, the camera $\{C\}$, the object or grasp target, and the tool center point (TCP) frame of the gripper $\{G\}$. A grasp detected in the camera frame is converted to the robot base frame by composing rigid transforms:

$$T_{B,G}^{\text{target}} = T_{B,C}\; T_{C,\text{obj}}\; T_{\text{obj},G}$$

where $T_{B,C}$ comes from **hand-eye calibration**, $T_{C,\text{obj}}$ is the estimated object pose, and $T_{\text{obj},G}$ is the grasp pose stored relative to the object. For model-free detectors that output grasps directly in the camera frame, the chain reduces to $T_{B,G} = T_{B,C}\,T_{C,G}$.

**Hand-eye calibration** estimates the fixed transform between a camera and the robot. For a camera mounted on the robot flange (eye-in-hand), the classical formulation is:

$$A_i X = X B_i$$

where $A_i$ is the relative robot motion between two poses, $B_i$ is the corresponding relative camera motion observed from a calibration target, and $X$ is the unknown flange-to-camera transform. For a fixed overhead camera (eye-to-hand), an analogous equation yields the camera-to-base transform. Several standard solvers exist, such as Tsai-Lenz and Park-Martin, and robust calibration uses many diverse poses.

#### Camera Placement

| Configuration | Advantages | Disadvantages |
| --- | --- | --- |
| Fixed overhead camera | Constant extrinsics, scan possible during robot motion, simple calibration | Single viewpoint, occlusions and depth shadows near walls |
| Eye-in-hand camera | Multiple viewpoints, closer range, can scan inside the bin | Scan requires motion and time, calibration errors depend on arm pose |
| Hybrid (fixed plus wrist camera) | Coarse detection plus close-range refinement | More calibration and integration effort |
| Multiple fixed cameras | Reduced occlusion | Extrinsic calibration between sensors, fusion complexity |

Common 3D sensing technologies are structured light, stereo (active or passive), and time-of-flight. Each has different failure behavior on specular, transparent, dark, and multi-reflective surfaces, and the choice should be validated on the actual parts. Ambient light, sensor warm-up, and temperature drift affect accuracy, so cells often include shielding or controlled lighting.

#### Bin Model

The bin is a static, known obstacle that should be modeled explicitly rather than inferred from depth data:

- Calibrate the bin pose (for example, by touching or scanning corners) and represent walls and floor as boxes or a signed-distance field.
- Apply a safety inflation to the walls, because bin placement tolerance and wall flex are usually larger than the robot's repeatability.
- Model the rim height, since the gripper body above the rim can extend beyond the walls while the part below the rim cannot.
- Account for bin-to-bin variation (stacked crates, flexible liners) and re-localize the bin per cycle or per bin exchange when tolerance is loose.

#### End-Effector Choice and Its Planning Consequences

| End-effector | Approach constraint | Collision geometry concern |
| --- | --- | --- |
| Parallel-jaw gripper | Needs finger clearance on both sides of the target | Finger width and opening define the required free corridor |
| Suction cup or cup array | Needs normal alignment, tolerates a tilted approach within a limit | Small footprint, but cup bellows and hoses deform |
| Hybrid gripper | Two tool modes with different approach axes | Multiple collision models, tool-change logic |
| Soft or underactuated gripper | Compliance tolerates small pose errors | Deformed shape under load is hard to model |

**Key Points**

- Calibration error directly reduces the usable clearance margin. A millimeter-level systematic offset consumes part of the finger gap in tight clutter.
- Re-validate calibration periodically (after collisions, tool changes, or thermal drift) with a known target.
- The collision model of the gripper must match the physical tool, including cables, cup bellows, and any attached sensors.

### Perception for Bin Picking

#### Preprocessing

1. **Region-of-interest crop**: keep points inside the calibrated bin interior, excluding walls and rim.
2. **Outlier and noise removal**: statistical or radius-based filters, and edge filtering to remove flying pixels at depth discontinuities.
3. **Hole handling**: depth holes on dark or reflective surfaces are unknown, not free, and should be marked as such (see the section on unknown space).
4. **Downsampling**: voxel-grid filtering to bound compute, balanced against the thinnest feature that must be preserved.
5. **Floor and wall removal**: subtract the modeled bin geometry so it is not treated as clutter.
6. **Empty-bin detection**: if the point count above the floor falls below a threshold, signal bin empty. This must be robust to sensor noise on the floor.

#### Detection Strategies

| Strategy | Input | Output | Suitable when |
| --- | --- | --- | --- |
| Model-based 6D pose estimation | Scene cloud plus CAD model | Object pose per instance | Known parts, repeatable geometry |
| Model-free grasp detection (learned) | Depth image or point cloud | Scored grasp poses | Mixed or unknown items |
| Instance segmentation plus grasp sampling | RGB-D | Masks, then grasps per instance | Need per-item reasoning or target selection |
| Suction-point detection | Depth or RGB-D | Surface points with normals and seal scores | Flat or smooth surfaces, boxes, bagged goods |

Model-based pose estimation commonly uses point-pair-feature voting or template matching for the initial pose, followed by **ICP (Iterative Closest Point)**, an algorithm that refines a rigid alignment between a model and the scene by minimizing:

$$\min_{R \in SO(3),\; t \in \mathbb{R}^3} \sum_{i} \big\| R\, p_i + t - q_{\pi(i)} \big\|^2$$

where $p_i$ are model points, $q_{\pi(i)}$ are their nearest scene points, and the correspondence $\pi$ is re-estimated each iteration. ICP converges to a local minimum, so the initial pose must be close. Symmetric objects produce multiple equivalent poses, and the planner should treat symmetry-equivalent grasps as one set rather than as distinct hypotheses.

For model-free detection, learned grasp detectors (sample-and-score networks, dense per-point 6-DoF detectors, volumetric networks, and pixel-wise maps) output grasps directly from sensor data. They do not guarantee collision-free gripper placement, so explicit filtering remains necessary.

#### Top-Layer Preference

Items on top of the pile are easier to reach and less likely to drag neighbors. Many systems favor candidates with greater height above the floor, and some enforce a rule such as "only consider grasps whose approach corridor is clear above the target." This is a heuristic, not a guarantee, and a fully filled bin may require picking at intermediate depth.

**Key Points**

- Missing depth is unknown space, and it must not be silently interpreted as free space by collision checking.
- A perception confidence value (pose-fit residual, inlier ratio, or network confidence) should be carried forward into ranking, because a poorly fitted pose can produce a grasp that looks valid but misses.
- Pose error is not uniform: depth (range) error and lateral error have different magnitudes, and candidates whose success depends on tight lateral tolerance deserve a penalty.

### Grasp Candidate Generation and Ranking

#### Candidate Sources

- **Precomputed grasp database** (model-based): grasps computed offline on a CAD model, stored in the object frame, and transformed by the estimated pose at run time.
- **Sampled antipodal grasps**: a two-contact parallel-jaw grasp is **antipodal** if the line joining the contacts lies inside both friction cones, meaning the angle between that line and each inward surface normal is at most $\arctan(\mu)$, with $\mu$ the friction coefficient. Samplers draw surface point pairs satisfying this test.
- **Learned proposals**: networks output grasp poses and scores directly from observations.
- **Suction candidates**: surface points where the local patch is flat enough for the cup to seal, with an approach along the surface normal.

#### Composite Score

Candidates are ranked with a weighted combination of factors. One common form is:

$$S(g) = w_g\, Q_{\text{grasp}} + w_p\, Q_{\text{percep}} + w_c\, \min\!\Big(\frac{d_{\text{clear}}}{d_{\text{ref}}},\, 1\Big) + w_h\, \frac{h}{H_{\text{bin}}} - w_m\, C_{\text{motion}}$$

where $Q_{\text{grasp}}$ is the grasp quality (analytic or learned), $Q_{\text{percep}}$ is the perception confidence, $d_{\text{clear}}$ is the minimum distance from the gripper volume to clutter (capped at a reference clearance $d_{\text{ref}}$), $h$ is the grasp height above the floor, $H_{\text{bin}}$ is the bin depth, $C_{\text{motion}}\in[0,1]$ is a normalized motion cost (joint travel, distance from the current configuration, closeness to singularities), and $w_\bullet$ are tuned weights. The weights are site-specific and should be tuned on logged outcomes.

#### Suction-Specific Criteria

- **Seal quality**: local flatness and curvature within the cup footprint, and absence of holes or seams.
- **Normal alignment**: angle between the surface normal and the approach axis, bounded by the cup's tilt tolerance.
- **Load direction**: suction resists pull-off well but shear less well, so picks that load the cup in shear need stricter thresholds.
- **Payload check**: vacuum flow and force limits against estimated mass and acceleration during transport.

**Key Points**

- Precomputing offline and ranking online separates expensive analytic work from the latency-critical path.
- Keep the ranking transparent. Logging the individual terms makes it possible to diagnose why a pick failed and to retune weights.

### Collision Checking

#### Scene Representations

| Representation | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Raw point cloud plus KD-tree | Points stored with a nearest-neighbor index | No discretization, direct from sensor | Surface-only, no notion of free versus unknown |
| Voxel grid or octree (for example OctoMap) | Occupancy per cell (occupied, free, unknown) | Explicit unknown space, fast queries | Resolution versus memory, discretization error |
| **TSDF** (truncated signed distance field) | Per-voxel signed distance to the nearest surface, truncated near the surface | Multi-view fusion, smooth surfaces | Memory, limited range |
| **SDF/ESDF** (signed or Euclidean distance field) | Distance to the nearest obstacle for every cell | Gives distances and gradients for optimization | Costly to build and update |
| Meshes or primitives | Known static geometry (bin, fixtures, robot links) | Exact for CAD geometry | Not available for unknown clutter |

The **signed distance** $d(x)$ of a point $x$ to the obstacle set is positive outside obstacles, zero on the surface, and negative inside. Distance fields let a planner ask "how far is this robot sphere from everything?" in constant time and obtain a gradient to push away from obstacles.

#### Robot and Gripper Collision Models

- Approximate each robot link and the gripper with spheres, capsules, boxes, or convex hulls. Sphere sets make distance queries against an SDF fast.
- Use a hierarchy: a coarse check (bounding volume) for early rejection, and a finer one near contact.
- Include the gripper fingers at the commanded opening, palm, cable harness, and any camera or sensor mounted on the tool.
- **Allowed-collision handling**: the target item is expected to touch the fingers at the grasp pose. It is excluded from collision checks for the final closing motion and then treated as part of the tool (attached) during retreat and transport, so the carried item is also kept clear of the bin walls.

#### Unknown Space

A depth sensor sees only surfaces. Everything behind or beneath them is unobserved. Two conservative conventions are common:

- **Treat unknown as occupied** for the gripper's swept volume. This is safe but can reject feasible grasps, especially in depth shadows beside tall items.
- **Treat unknown as free only where physically implied** (for example, inside the target's own body, or within a region confirmed empty by a second viewpoint).

Depth shadows along bin walls and beneath overhanging items are a frequent source of hidden obstacles. A margin inflation around observed points is a cheap partial mitigation, and a second viewpoint is a stronger one.

#### Margin and Sensor Uncertainty

A practical clearance budget combines independent error sources, for example:

$$\delta_{\text{margin}} \gtrsim \sqrt{\sigma_{\text{calib}}^2 + \sigma_{\text{depth}}^2 + \sigma_{\text{repeat}}^2} \cdot k$$

where $\sigma_{\text{calib}}$ is hand-eye and bin calibration error, $\sigma_{\text{depth}}$ is sensor depth and lateral noise at the working distance, $\sigma_{\text{repeat}}$ is robot repeatability, and $k$ is a safety factor (often 2 to 3). [Inference: this root-sum-of-squares form assumes independent, roughly Gaussian errors, which real cells may not satisfy.]

#### Static Check versus Swept Check

A **static check** tests the gripper at one pose, for example the grasp pose. A **swept check** tests the gripper along the whole path, so it detects obstacles that are free at the endpoint but blocked en route (an overhanging item above the target, or a bin wall that clips a finger during descent). Bin picking needs both.

### Approach Planning

#### Decomposition into Segments

Planning the whole pick as a single motion-planning query is expensive and can give unpredictable paths near the clutter. Production systems decompose the pick into segments with different planners:

1. **Transit (free-space) motion** from the current configuration (home, place pose, or over-bin waypoint) to a **pre-grasp pose**, using a collision-aware planner.
2. **Linear approach** from the pre-grasp pose to the grasp pose, along the gripper's approach axis, at reduced speed.
3. **Grasp actuation**: close fingers or apply vacuum.
4. **Linear retreat** back out along a known-clear path (typically the reverse of the approach).
5. **Transport** to the place pose, with the held item attached to the collision model.

The pre-grasp pose is the grasp pose offset backward along the approach axis by a standoff distance $d_{\text{app}}$:

$$T_{\text{pre}} = T_{\text{grasp}}\, \mathrm{Trans}(0,0,-d_{\text{app}})$$

where the gripper frame's $z$-axis is the approach direction. The standoff is chosen so the pre-grasp pose is above the clutter (and preferably above the bin rim), and the approach corridor is then a straight tube whose clearance is verified in advance. Retreat follows the same axis with its own distance $d_{\text{ret}}$, typically long enough to clear the tallest neighboring item and the rim before any lateral motion.

#### Approach Direction Selection

The preferred approach is often vertical, but the optimal direction depends on the situation:

- **Vertical (top-down)**: simplest, robust against the bin walls, and consistent with gravity loading.
- **Tilted approach**: needed when a vertical corridor is blocked or the target lies against a wall. Tilt is limited by the bin wall, reachability, and (for suction) the cup's normal tolerance.
- **Approach-cone sampling**: rather than a single axis, sample several approach directions within a cone around the preferred axis and keep the clear ones. This gives the planner more candidates for a modest cost.
- **Wrist orientation redundancy**: a parallel-jaw gripper's grasp is symmetric under a $180^\circ$ rotation about the approach axis, so both orientations should be tried to find an IK solution without a wrist flip.

#### Inverse Kinematics Considerations

- A pose typically has several IK solutions (elbow up or down, wrist flip). Select by continuity with the current configuration, joint-limit margin, and distance to singularities.
- A common dexterity indicator is the **manipulability measure**, where $J(q)$ is the manipulator Jacobian (the matrix relating joint velocities to end-effector velocity):

$$w(q) = \sqrt{\det\big(J(q)\,J(q)^{\top}\big)}$$

It approaches zero near singularities, so candidates whose approach passes near small $w$ are penalized.

- Along the linear approach, joint velocities are computed from Cartesian velocity with a damped pseudoinverse, which stays well behaved near singularities:

$$\dot q = J^{\top}\big(J J^{\top} + \lambda^{2} I\big)^{-1}\dot x$$

where $\lambda$ is a damping factor and $\dot x$ is the commanded end-effector twist.

- Checking that IK solutions at consecutive path samples are on the same branch (no large joint jump between samples) is essential. Two individually valid IK solutions can lie on different branches and imply an infeasible motion between them.

#### Free-Space Planners

| Planner family | Examples | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Sampling-based | RRT, RRT-Connect, PRM, BiTRRT (as in OMPL) | Probabilistically complete in principle, handles complex obstacles | Jerky paths needing smoothing, variable planning time |
| Optimization-based | CHOMP, STOMP, TrajOpt | Smooth trajectories, cost shaping | Local minima, needs a reasonable initialization |
| Hybrid (sample then optimize) | RRT followed by shortcutting and smoothing | Robust and smooth | More stages to tune |
| GPU-parallel motion generation | Batched trajectory optimization on GPUs (for example cuRobo) | Very low planning latency [Inference: depends on hardware and scene] | Requires GPU integration and a matching collision representation |
| Precomputed roadmaps or cached paths | Fixed waypoints, lookup of known transit segments | Deterministic, fast | Inflexible to new obstacles |

For fixed cells, a precomputed path between the over-bin waypoint and the place pose is often the most reliable choice, and online planning is reserved for the in-bin segment.

A typical optimization-based formulation minimizes a smoothness cost plus an obstacle cost over a trajectory $\xi = (q_1,\dots,q_T)$:

$$\min_{\xi}\;\; \sum_{t}\big\|\ddot q_t\big\|^{2} \;+\; \lambda \sum_{t}\sum_{i} \max\big(0,\; \epsilon - d_i(q_t)\big)$$

where $d_i(q_t)$ is the signed distance of the $i$-th collision sphere of the robot at configuration $q_t$ from the nearest obstacle (read from an SDF), and $\epsilon$ is the clearance margin. The hinge term activates only when a sphere is closer than $\epsilon$.

#### Validating the Linear Approach

The linear approach should be validated by discretized sweeping with a step small enough not to tunnel through thin obstacles. If $\Delta s$ is the translation between samples, $\Delta\theta$ the rotation between samples, and $r_{\max}$ the largest distance from the TCP to any point on the gripper, then a conservative bound on the maximum displacement of any gripper point between samples is $\Delta s + r_{\max}\Delta\theta$. To avoid missing a collision, require:

$$\Delta s + r_{\max}\,\Delta\theta \;\le\; \delta_{\text{margin}}$$

For example, with $\delta_{\text{margin}} = 5\,\text{mm}$, $r_{\max} = 80\,\text{mm}$, and $\Delta\theta = 2^\circ \approx 0.035\,\text{rad}$, the rotational term is about $2.8\,\text{mm}$, leaving $\Delta s \lesssim 2.2\,\text{mm}$. For a pure translation ($\Delta\theta = 0$), steps up to $5\,\text{mm}$ satisfy the bound. Continuous collision checking or swept-volume construction avoids the discretization issue at extra computational cost.

#### Trajectory Time Parameterization

A geometric path becomes a trajectory by assigning timing under velocity, acceleration, and jerk limits (for example, with time-optimal path parameterization methods such as TOPP-RA, or the controller's own blending). Inside the bin, speed is deliberately capped, since perception uncertainty and contact risk are highest there, and the speed is raised again after the retreat clears the rim.

#### Fallback and Parallel Planning

Planning succeeds for only a fraction of the ranked candidates. A robust loop:

1. Iterate through candidates in descending score.
2. For each, run cheap rejection tests first (IK at the pre-grasp and grasp poses, joint-limit margins), then the Cartesian-path validation, and only then the expensive free-space plan.
3. Stop at the first candidate with a complete plan, or plan several in parallel and take the best-scoring success.
4. If no candidate succeeds, trigger a recovery action instead of repeating the same failing plan.

```mermaid
flowchart LR
    A["Ranked candidate"] --> B{"IK at pre-grasp and grasp?"}
    B -- No --> X["Reject"]
    B -- Yes --> C{"Linear approach swept check clear?"}
    C -- No --> X
    C -- Yes --> D{"Linear retreat clear?"}
    D -- No --> X
    D -- Yes --> E{"Free-space plan to pre-grasp?"}
    E -- No --> X
    E -- Yes --> F["Accept and execute"]
    X --> G["Next candidate or recovery"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="sans-serif" font-size="11">
<title>Side View of Bin, Approach Corridor and Pre-Grasp Pose (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Bin Cross-Section and Approach Corridor (svg_diagram)</text>
<rect x="200" y="140" width="12" height="172" fill="none" stroke="currentColor" />
<rect x="548" y="140" width="12" height="172" fill="none" stroke="currentColor" />
<rect x="200" y="300" width="360" height="12" fill="none" stroke="currentColor" />
<line x1="170" y1="140" x2="590" y2="140" stroke="currentColor" stroke-dasharray="3,3" />
<text x="596" y="144" fill="currentColor">bin rim</text>
<rect x="230" y="270" width="70" height="30" rx="4" fill="none" stroke="currentColor" />
<rect x="340" y="250" width="60" height="50" rx="4" fill="none" stroke="currentColor" />
<text x="370" y="279" text-anchor="middle" fill="currentColor">target</text>
<rect x="420" y="262" width="60" height="38" rx="4" fill="none" stroke="currentColor" />
<text x="450" y="284" text-anchor="middle" fill="currentColor">neighbor</text>
<rect x="326" y="105" width="88" height="185" fill="none" stroke="currentColor" stroke-dasharray="6,4" />
<text x="332" y="98" fill="currentColor">swept corridor</text>
<rect x="362" y="50" width="16" height="55" fill="none" stroke="currentColor" stroke-dasharray="4,3" />
<rect x="326" y="105" width="88" height="20" fill="none" stroke="currentColor" stroke-dasharray="4,3" />
<rect x="330" y="125" width="6" height="65" fill="none" stroke="currentColor" stroke-dasharray="4,3" />
<rect x="404" y="125" width="6" height="65" fill="none" stroke="currentColor" stroke-dasharray="4,3" />
<text x="250" y="150" text-anchor="end" fill="currentColor">pre-grasp pose</text>
<line x1="256" y1="147" x2="324" y2="125" stroke="currentColor" marker-end="url(#arr3)" />
<rect x="362" y="150" width="16" height="55" fill="none" stroke="currentColor" />
<rect x="326" y="205" width="88" height="20" fill="none" stroke="currentColor" />
<rect x="330" y="225" width="6" height="65" fill="none" stroke="currentColor" />
<rect x="404" y="225" width="6" height="65" fill="none" stroke="currentColor" />
<text x="250" y="240" text-anchor="end" fill="currentColor">grasp pose</text>
<line x1="256" y1="237" x2="324" y2="250" stroke="currentColor" marker-end="url(#arr3)" />
<line x1="500" y1="110" x2="500" y2="230" stroke="currentColor" marker-end="url(#arr3)" />
<text x="508" y="170" fill="currentColor">approach axis (z)</text>
<line x1="410" y1="336" x2="420" y2="336" stroke="currentColor" />
<text x="426" y="340" fill="currentColor">finger-to-neighbor gap</text>
<text x="380" y="366" text-anchor="middle" fill="currentColor">The corridor must be free of clutter and walls for the open gripper from pre-grasp to grasp.</text>
</svg>

**Key Points**

- Splitting the pick into transit, linear approach, and retreat turns a hard in-clutter planning problem into a constrained straight-line problem that can be validated exhaustively.
- Order the checks from cheapest to most expensive, so the costly free-space planner runs only for candidates that already passed everything else.
- The retreat path should be checked before committing to the grasp, since an item that cannot be extracted is a failed pick even if the approach succeeded.

### Execution

#### Guarded Motion

Despite careful planning, the real scene differs from the model. Execution therefore includes safeguards:

- **Speed reduction** within a slowdown zone above the clutter and inside the bin.
- **Contact detection** during the approach using joint torque or current monitoring, a force-torque sensor at the wrist, or the gripper's own contact signals. A contact above a threshold stops the motion, and the controller triggers recovery.
- **Compliance**: passive compliance in the tool (spring-loaded or flexible cups) or active compliance (impedance or admittance control) absorbs small pose errors.
- **Stop-at-depth logic**: for suction, descend until vacuum pressure changes or a force threshold is reached, rather than to a fixed depth from perception alone.

#### Grasp Verification

| Signal | Applies to | What it indicates |
| --- | --- | --- |
| Finger width or closing position | Parallel-jaw | Object present (width greater than fully closed) and approximately expected size |
| Gripper motor current or force | Parallel-jaw | Adequate grip force reached |
| Vacuum pressure or flow | Suction | Seal formed, leak rate acceptable |
| Wrist force/torque (weight) | Both | An item of plausible mass is held, and a second item was not dragged along |
| Vision after lift | Both | Item visible in the gripper, or bin inspected for a dropped item |

Verify after a short lift above the floor and again after transport starts, so a marginal grasp is caught before it drops the item over the bin or the conveyor. A single verification is weaker than two, because a grasp can pass static checks and fail under acceleration.

#### Motion During Transport

The carried item changes the collision geometry (attach its model or swept bounding volume to the tool) and the dynamics (payload mass and center of mass affect allowed acceleration). Transport accelerations should respect the grasp's holding capacity, which is lower for suction in shear and for pinch grasps of smooth or slippery items [Inference: limits must be determined experimentally for each item class].

### Recovery and Failure Handling

#### Escalating Recovery

Recovery is an escalation ladder, not a single fallback:

1. Re-scan and recompute, since the scene may have shifted.
2. Try the next ranked candidate, or a candidate with a different approach direction.
3. Mask a region that has failed repeatedly for some number of cycles (a blacklist with expiry).
4. **Nudge or push** an item with the closed gripper or a dedicated tool to break up a tangled pile or expose a graspable surface.
5. **Agitate** the bin (shake, tilt, or vibrate) to redistribute items, if the cell has that capability.
6. Escalate to a human operator or signal a stuck condition.

```mermaid
flowchart TD
    A["No feasible pick or repeated failure"] --> B["Re-scan from same pose"]
    B --> C{"Feasible pick now?"}
    C -- Yes --> Z["Resume normal cycle"]
    C -- No --> D["Re-scan from alternate viewpoint"]
    D --> E{"Feasible pick now?"}
    E -- Yes --> Z
    E -- No --> F["Nudge or push items to break clusters"]
    F --> G{"Feasible pick now?"}
    G -- Yes --> Z
    G -- No --> H["Agitate or tilt bin"]
    H --> I{"Feasible pick now?"}
    I -- Yes --> Z
    I -- No --> J{"Bin actually empty?"}
    J -- Yes --> K["Request new bin"]
    J -- No --> L["Alert operator"]
```

#### Failure Modes

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Finger strikes neighbor during descent | Depth noise, calibration offset, unknown space beside a tall item | Larger margin, swept-corridor check, second viewpoint, guarded descent |
| Gripper body hits bin wall | Bin pose error, wall inflation too small | Re-localize bin, explicit wall model with margin, rim-aware gripper check |
| Grasp misses the target | Pose estimation error, hand-eye error | Pose refinement, calibration validation, wider finger opening |
| Item slips during transport | Overestimated friction or held at a poor location | Lower acceleration, better grasp quality threshold, force verification |
| Multiple items picked | Interlocking or entangled parts | Weight check, shake-off, lower grip force for singulation |
| Suction fails to seal | Porous or uneven surface, wrong normal, dust | Seal-quality threshold, alternative cup, re-try at a flatter spot |
| Planner returns no path | Tight wall clearance, unreachable orientation, IK branch issue | Approach-cone sampling, alternative IK branch, tilt approach, recovery |
| Repeated failure on the same item | Item is unpickable from its current pose | Blacklist region, nudge, agitate, or escalate |
| Unexpected stop from contact detection | Sensitive threshold, real obstacle | Tune threshold, verify scene, retreat and re-plan |
| Phantom obstacle in the planner | Sensor noise, reflections, stale scene | Filtering, temporal consistency, decay of old observations |

### Throughput and Cycle-Time Analysis

The effective throughput combines raw cycle speed with success rate. If $T_{\text{cycle}}$ is the average time per attempt and $p_s$ is the probability that an attempt yields a verified pick:

$$\text{PPH}_{\text{eff}} = \frac{3600}{T_{\text{cycle}}}\; p_s$$

For example, with $T_{\text{cycle}} = 6\,\text{s}$ and $p_s = 0.95$, the effective rate is $600 \times 0.95 = 570$ picks per hour. Failed attempts still consume a full cycle, so raising $p_s$ from $0.90$ to $0.98$ increases effective throughput by about $9\%$ without any speed change. Recovery actions add time to the average cycle and are best modeled as an additional term weighted by their frequency.

Main levers for improving throughput:

- Overlap perception and planning with robot motion.
- Shorten motion with well-chosen standoff distances and minimal retreat.
- Precompute transit paths and cache repeatable segments.
- Improve $p_s$ with better candidate ranking, margin tuning, and verification.
- Speed up the collision check with spatial indexing and sphere-based robot models.

[Inference: the example cycle times and success rates above are illustrative and not benchmarks for any specific system.]

### Worked Example 1: Gripper Collision Check and Swept Approach Corridor

This example builds a parallel-jaw collision model, a bin-wall check, and a swept approach validation against a scene point cloud. The gripper frame convention is: origin at the fingertip center between the pads, $x$ along the closing direction, $z$ along the approach direction toward the object, fingers extending along $-z$ from the tips, and the palm behind them. The world frame has $z$ up, the bin floor at $z = 0$, and a top-down grasp has the gripper's approach axis pointing along world $-z$. Library behavior (NumPy random generation) may vary by version, and the outputs below are expected results for this geometry rather than measured benchmarks.

```python
import numpy as np

class Gripper:
    """Parallel-jaw collision model in the gripper frame."""
    def __init__(self, finger_t=0.010, finger_w=0.020, finger_len=0.060, tip=0.005,
                 palm_t=0.020, palm_half_y=0.040, margin=0.003):
        self.ft, self.fw, self.fl, self.tip = finger_t, finger_w, finger_len, tip
        self.pt, self.py, self.m = palm_t, palm_half_y, margin

    def boxes(self, opening):
        """Axis-aligned boxes (x0, x1, y0, y1, z0, z1) in the gripper frame.
        The margin inflates every face except the inner finger faces, so the
        grasped object between the fingers is not flagged."""
        hw, m = opening / 2.0, self.m
        left = (hw, hw + self.ft + m, -self.fw / 2 - m, self.fw / 2 + m,
                -self.fl - m, self.tip + m)
        right = (-hw - self.ft - m, -hw, -self.fw / 2 - m, self.fw / 2 + m,
                 -self.fl - m, self.tip + m)
        palm = (-hw - self.ft - m, hw + self.ft + m, -self.py - m, self.py + m,
                -self.fl - self.pt - m, -self.fl + m)
        return [left, right, palm]

class Bin:
    """Axis-aligned bin interior; walls matter only below the rim."""
    def __init__(self, x_range, y_range, floor_z, rim_z, margin=0.005):
        self.x0, self.x1 = x_range
        self.y0, self.y1 = y_range
        self.floor_z, self.rim_z, self.m = floor_z, rim_z, margin

    def violates(self, P_w):
        below_rim = P_w[:, 2] < self.rim_z
        outside = ((P_w[:, 0] < self.x0 + self.m) | (P_w[:, 0] > self.x1 - self.m) |
                   (P_w[:, 1] < self.y0 + self.m) | (P_w[:, 1] > self.y1 - self.m) |
                   (P_w[:, 2] < self.floor_z + self.m))
        return bool(np.any(below_rim & outside))

def to_gripper_frame(P_w, T_w_g):
    R, t = T_w_g[:3, :3], T_w_g[:3, 3]
    return (P_w - t) @ R                       # row-wise R^T (p - t)

def points_in_boxes(P_g, boxes):
    hit = np.zeros(len(P_g), dtype=bool)
    for (x0, x1, y0, y1, z0, z1) in boxes:
        hit |= ((P_g[:, 0] >= x0) & (P_g[:, 0] <= x1) &
                (P_g[:, 1] >= y0) & (P_g[:, 1] <= y1) &
                (P_g[:, 2] >= z0) & (P_g[:, 2] <= z1))
    return hit

def box_volume_samples(box, n=4):
    x0, x1, y0, y1, z0, z1 = box
    X, Y, Z = np.meshgrid(np.linspace(x0, x1, n), np.linspace(y0, y1, n),
                          np.linspace(z0, z1, n), indexing="ij")
    return np.c_[X.ravel(), Y.ravel(), Z.ravel()]

def top_down_pose(center, yaw):
    """Gripper approaches along world -z; closing axis at angle yaw about world z."""
    c, s = np.cos(yaw), np.sin(yaw)
    x = np.array([c, s, 0.0])
    z = np.array([0.0, 0.0, -1.0])
    y = np.cross(z, x)
    T = np.eye(4)
    T[:3, :3] = np.column_stack([x, y, z])
    T[:3, 3] = center
    return T

def approach_is_clear(P_w, bin_, grip, T_grasp, opening, d_app=0.12, step=0.005):
    """Sweep the open gripper backward along its approach axis from the grasp pose."""
    boxes = grip.boxes(opening)
    samples = np.vstack([box_volume_samples(b) for b in boxes])
    for s in np.arange(0.0, d_app + 1e-9, step):
        T = T_grasp.copy()
        T[:3, 3] = T_grasp[:3, 3] - s * T_grasp[:3, 2]     # back off along -approach
        if np.any(points_in_boxes(to_gripper_frame(P_w, T), boxes)):
            return False, s, "scene"
        S_w = samples @ T[:3, :3].T + T[:3, 3]
        if bin_.violates(S_w):
            return False, s, "bin"
    return True, None, None

# --- Scene: a target block, a neighbor 10 mm away in +x, and an optional overhanging plate ---
rng = np.random.default_rng(0)
def block(lo, hi, n=3000):
    return rng.uniform(lo, hi, size=(n, 3))

target   = block((-0.02, -0.02, 0.0), (0.02, 0.02, 0.04))
neighbor = block((0.03, -0.02, 0.0), (0.07, 0.02, 0.04))
plate    = block((-0.05, -0.05, 0.110), (0.05, 0.05, 0.115), n=4000)
cloud          = np.vstack([target, neighbor])
cloud_overhang = np.vstack([cloud, plate])

bin_ = Bin((-0.15, 0.15), (-0.10, 0.10), floor_z=0.0, rim_z=0.15)
grip = Gripper()

cases = [
    ("A (yaw 90)",      cloud,          top_down_pose([0.00, 0.0, 0.02], np.pi / 2), 0.06),
    ("B (yaw 0)",       cloud,          top_down_pose([0.00, 0.0, 0.02], 0.0),       0.06),
    ("C (near wall)",   cloud,          top_down_pose([0.12, 0.0, 0.02], 0.0),       0.06),
    ("A with overhang", cloud_overhang, top_down_pose([0.00, 0.0, 0.02], np.pi / 2), 0.06),
]
for name, P, T, w in cases:
    ok, s, why = approach_is_clear(P, bin_, grip, T, w)
    print(f"{name}: clear={ok}" + ("" if ok else f", first hit at s={s:.3f} m ({why})"))
```

**Output**

```text
A (yaw 90): clear=True
B (yaw 0): clear=False, first hit at s=0.000 m (scene)
C (near wall): clear=False, first hit at s=0.000 m (bin)
A with overhang: clear=False, first hit at s=0.010 m (scene)
```

Case A closes along world $y$, so the fingers straddle the target while the neighbor, offset in $x$, stays outside the finger footprint. Case B closes along world $x$, so one finger lands inside the neighbor block. Case C places a finger beyond the bin's inner wall. The last case shows why a static check is not enough. The grasp pose itself is free, but as the open gripper retreats upward, the palm meets a plate that overhangs the target, which only the swept check detects. The scene uses volume-sampled points for brevity. A real pipeline uses surface points from the sensor, and treats unknown space conservatively.

### Worked Example 2: Candidate Ranking, Waypoints, and Fallback Planning Loop

This example shows the composite score, pre-grasp and retreat waypoint generation, and the cheap-first fallback loop. The IK, Cartesian-path check, and free-space planner are supplied as callables, since they depend on the robot and planning library in use.

```python
from dataclasses import dataclass
import numpy as np

@dataclass
class Candidate:
    name: str
    T: np.ndarray          # 4x4 grasp pose in the robot base frame (z axis = approach)
    q_grasp: float         # grasp quality in [0, 1]
    q_percep: float        # perception confidence in [0, 1]
    clearance: float       # minimum gripper-to-clutter distance in meters
    height: float          # grasp height above the bin floor in meters
    motion_cost: float     # normalized motion cost in [0, 1]

CFG = dict(w_g=0.40, w_p=0.20, w_c=0.15, w_h=0.15, w_m=0.10,
           clearance_ref=0.020, bin_depth=0.200)

def score(c, cfg=CFG):
    clear = min(c.clearance / cfg["clearance_ref"], 1.0)
    height = float(np.clip(c.height / cfg["bin_depth"], 0.0, 1.0))
    return (cfg["w_g"] * c.q_grasp + cfg["w_p"] * c.q_percep + cfg["w_c"] * clear
            + cfg["w_h"] * height - cfg["w_m"] * c.motion_cost)

def waypoints(T_grasp, d_app, d_ret):
    """Pre-grasp and retreat poses are offsets backward along the approach axis."""
    z = T_grasp[:3, 2]
    T_pre, T_ret = T_grasp.copy(), T_grasp.copy()
    T_pre[:3, 3] = T_grasp[:3, 3] - d_app * z
    T_ret[:3, 3] = T_grasp[:3, 3] - d_ret * z
    return T_pre, T_grasp, T_ret

def plan_pick(ranked, ik, cart_check, free_space_plan, q_start, d_app=0.10, d_ret=0.15):
    """Return the first fully planned pick, testing the cheapest conditions first.
    ik(T, q_seed) -> joint vector or None
    cart_check(q_a, T_a, T_b) -> joint path or None   # linear segment with IK continuation
                                                      # and collision checks
    free_space_plan(q_a, q_b) -> joint path or None   # collision-aware planner
    """
    for c in ranked:
        T_pre, T_g, T_ret = waypoints(c.T, d_app, d_ret)
        q_pre = ik(T_pre, q_start)
        if q_pre is None:
            continue
        approach = cart_check(q_pre, T_pre, T_g)
        if approach is None:
            continue
        retreat = cart_check(approach[-1], T_g, T_ret)
        if retreat is None:
            continue
        transit = free_space_plan(q_start, q_pre)       # most expensive step goes last
        if transit is None:
            continue
        return {"candidate": c, "transit": transit, "approach": approach, "retreat": retreat}
    return None

def topdown(p):
    T = np.eye(4)
    T[:3, :3] = np.diag([1.0, -1.0, -1.0])             # approach axis = base -z
    T[:3, 3] = p
    return T

cands = [
    Candidate("c1", topdown([0.25, 0.05, 0.05]), 0.90, 0.80, 0.010, 0.05, 0.4),
    Candidate("c2", topdown([0.30, 0.10, 0.12]), 0.85, 0.90, 0.030, 0.15, 0.2),
    Candidate("c3", topdown([0.35, -0.05, 0.02]), 0.95, 0.60, 0.004, 0.02, 0.9),
]
ranked = sorted(cands, key=score, reverse=True)
for c in ranked:
    print(c.name, f"{score(c):.4f}")

T_pre, T_g, T_ret = waypoints(ranked[0].T, d_app=0.10, d_ret=0.15)
print(f"pre-grasp z = {T_pre[2, 3]:.2f}")
print(f"grasp z     = {T_g[2, 3]:.2f}")
print(f"retreat z   = {T_ret[2, 3]:.2f}")
```

**Output**

```text
c2 0.7625
c1 0.5925
c3 0.4550
pre-grasp z = 0.22
grasp z     = 0.12
retreat z   = 0.27
```

Candidate c3 has the highest raw grasp quality but ranks last, because of low perception confidence, tight clearance, a low position in the pile, and a costly motion. This shows why the ranking should combine several factors rather than rely on grasp quality alone. The waypoints lie on the approach axis, which for a top-down pose is vertical, so the pre-grasp and retreat poses sit above the grasp.

### Implementation and Tooling Notes

- **Motion planning frameworks**: MoveIt 2 (with OMPL sampling planners, and optimization-based planners such as CHOMP, STOMP, and TrajOpt-style plugins), plus its Cartesian-path interface for linear segments, and industrial motion planners that provide linear (LIN) and point-to-point primitives. Available planners and their configuration change between versions, so consult the current documentation.
- **Collision checking libraries**: FCL and similar libraries for mesh and primitive geometry, octree-based maps for occupancy, and SDF-based approaches for gradient-friendly distances.
- **Perception and geometry**: Open3D and PCL for point-cloud processing, and trimesh for mesh operations.
- **Vendor bin-picking packages** exist and bundle calibration, detection, and path planning. Their internal algorithms and supported hardware vary, and they should be evaluated against the actual parts and cell.
- **Logging**: record the scan, the ranked candidates with their score terms, the chosen plan, and the outcome of every attempt. Logged failures are the primary input for retuning margins and weights.
- **Safety**: bin-picking cells require a risk assessment and appropriate guarding or monitoring under the applicable robot and machinery safety standards (for example, the ISO 10218 and ISO 12100 families, [Unverified: check current editions and regional requirements]). Motion planning does not replace safety-rated functions.

### Commissioning and Validation

1. **Calibrate and verify**: validate hand-eye and bin calibration with a known target, and record residual error to set margins.
2. **Validate the collision model**: jog the robot to touch-off points and compare against the model, including the gripper geometry.
3. **Characterize perception**: measure depth noise, missing-data rates on the actual parts, and pose error at several bin depths.
4. **Dry-run planning**: execute plans with no parts and reduced speed, to check IK branches, joint limits, and clearances.
5. **Staged pick tests**: start with well-separated items, then increase clutter, then run with production fill levels and mixed orientation.
6. **Measure**: pick success rate, cycle time distribution, recovery frequency, and failure categories, using long runs rather than short demonstrations.
7. **Regression-test**: store representative scans and replay them offline when the planner, ranking weights, or gripper model changes.

**Conclusion**

Bin picking combines perception, grasp selection, collision checking, motion planning, and guarded execution into a single closed loop that must run repeatedly, quickly, and with recovery when parts of it fail. The central design idea for collision-free approach planning is decomposition: a validated straight-line approach and retreat along the gripper's approach axis, joined to the rest of the cell by a collision-aware free-space plan, with each candidate screened by cheap geometric checks before any expensive planning. Explicit bin modeling, conservative treatment of unknown space, margins sized from calibration and sensor error, swept-volume validation, and guarded motion together compensate for imperfect perception. Throughput then depends on overlapping perception and planning with motion, ranking candidates on more than grasp quality, and handling failures with an escalating recovery ladder rather than repeating a failing plan.

**Related Topics**

- Hand-eye calibration methods and calibration validation
- 6D object pose estimation and ICP refinement
- Learning-based grasp detection for cluttered scenes
- Suction grasp quality and seal modeling
- Signed distance fields and TSDF fusion for collision checking
- Sampling-based and optimization-based motion planning
- Inverse kinematics, singularities, and redundancy resolution
- Time-optimal path parameterization
- Force-torque sensing and impedance control for guarded motion
- Singulation, nudging, and bin agitation strategies
- Active perception and next-best-view selection
- Robot cell safety design and risk assessment

**Next Steps**

- Extend the collision check to use a true surface point cloud with a KD-tree for distance queries, and measure how margin size changes the fraction of feasible candidates.
- Add an approach-cone sampler that tries tilted directions when the vertical corridor is blocked, and evaluate the gain in feasible picks near walls.
- Implement continuous or finely discretized swept-volume checking and compare it with the step-size bound for missed collisions.
- Build a replay harness that stores scans, candidates, and outcomes, and use it to tune the composite-score weights.
- Integrate a planner from a motion-planning framework into the fallback loop and log per-stage rejection counts to locate the bottleneck.
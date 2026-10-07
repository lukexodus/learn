## Vision-Guided Grasping and Pick Point Detection


### Overview and Purpose

Vision-guided grasping converts sensor data (RGB, depth, point clouds, or tactile-augmented imagery) into an executable **grasp**: a pose for the end-effector, a gripper opening or suction configuration, and an approach direction that lets the tool acquire and hold an object. **Pick point detection** is the perception subproblem of selecting *where* on an object or scene the tool should make contact.

A grasp pipeline usually chains perception, grasp synthesis, ranking, motion planning, and execution with feedback:

$$\text{sensor data} \rightarrow \text{segmentation / pose} \rightarrow \text{grasp candidates} \rightarrow \text{scoring} \rightarrow \text{IK + planning} \rightarrow \text{execute} \rightarrow \text{verify}$$

The result must be expressed in the robot base frame using a calibrated camera-to-robot transform and a correct TCP definition:

$$T_{b,g} = T_{b,c}\, T_{c,g}$$

where $T_{c,g}$ is the grasp pose in the camera frame and $T_{b,c}$ is the camera pose in the base frame (from hand-eye calibration, composed with forward kinematics for an eye-in-hand setup).

**Key Points**

- Grasp quality depends on the gripper type. A good parallel-jaw grasp differs fundamentally from a good suction grasp.
- Perception errors, calibration errors, and kinematic errors add up at the tool tip. Compliant grippers and suction cups tolerate more error than rigid fingers.
- Modern systems combine learned grasp detectors (data-driven) with analytic checks (collision, reachability, force closure).
- Verification after the grasp (weight, vacuum pressure, finger position, or a second image) is as important as detection.

### Grasp Representations

| Representation | Parameters | Gripper | Notes |
| --- | --- | --- | --- |
| Planar (rectangle) grasp | Center $(x, y)$, angle $\theta$, width $w$, height $h$ | Parallel jaw, top-down | Image-space 5D rectangle; fast, limited to top-down approach |
| 4-DoF grasp | $(x, y, z, \theta)$ | Parallel jaw, top-down | Approach direction fixed; common in bin picking |
| 6-DoF grasp | $SE(3)$ pose + width | Parallel jaw, general | Handles arbitrary approach directions and clutter |
| Contact-point pair | Two points $p_1, p_2$ with normals $n_1, n_2$ | Parallel jaw | Derived from geometry; antipodal check |
| Suction point | Point $p$, surface normal $n$ | Vacuum | Requires local surface flatness and seal area |
| Multi-finger / dexterous grasp | Wrist pose + finger joint configuration | Anthropomorphic hands | High-dimensional; often learned or sampled |
| Affordance heatmap | Per-pixel or per-point score | Any | Dense output; grasp extracted by peak selection |

A 6-DoF parallel-jaw grasp is commonly parameterized as:

$$g = \left(R_g,\; t_g,\; w\right), \quad R_g \in SO(3),\ t_g \in \mathbb{R}^3,\ w \in \mathbb{R}_{>0}$$

with the approach axis usually the gripper $z$ axis, the closing axis the $y$ axis, and $w$ the commanded jaw opening.

### Sensing Modalities

| Sensor | Output | Strengths | Limitations |
| --- | --- | --- | --- |
| RGB camera | Color image | High resolution, cheap, good for learned segmentation | No metric depth without priors |
| Stereo (passive) | Depth from disparity | Works outdoors, no active emitter | Fails on textureless surfaces |
| Structured light | Dense depth map | High accuracy at short range | Sensitive to ambient light, reflective objects |
| Time-of-flight | Depth map | Fast, compact | Multipath error, lower resolution |
| Laser line / industrial 3D scanner | Point cloud | Very high accuracy | Needs motion or a scanning stage; slower |
| RGB-D | Aligned color and depth | Convenient for learned methods | Depth holes on transparent or specular objects |
| Tactile / force sensing | Contact data | Verifies grasp, refines pose | Local; not used for initial detection |

Depth data is noisy at object edges and on reflective, transparent, or dark surfaces. Missing depth pixels should be handled explicitly (masking, inpainting, or multi-view fusion) rather than treated as zero range.

### Pipeline Architecture

```mermaid
flowchart TD
    A[Acquire RGB / depth / point cloud] --> B[Preprocess: undistort, filter, crop workspace]
    B --> C{Known objects?}
    C -- Yes --> D[Object detection and 6D pose estimation]
    C -- No --> E[Class-agnostic segmentation or direct grasp detection]
    D --> F[Transform grasps from object frame to camera frame]
    E --> G[Generate grasp candidates from scene]
    F --> H[Filter candidates]
    G --> H
    H --> I[Score and rank grasps]
    I --> J[Transform to base frame via hand-eye + FK]
    J --> K[Check IK, reachability, collisions]
    K --> L{Feasible grasp found?}
    L -- No --> M[Re-plan: new view, disturb pile, or flag operator]
    L -- Yes --> N[Plan approach, grasp, and retreat motions]
    N --> O[Execute and close gripper]
    O --> P[Verify grasp: force, vacuum, vision]
    P --> Q{Success?}
    Q -- No --> A
    Q -- Yes --> R[Place / deliver]
```

### Approaches to Pick Point Detection

#### Model-Based (Known Objects)

When object geometry is known, a CAD model is registered to the scene to obtain the 6D pose $T_{c,o}$, and pre-defined grasps stored in the object frame are transformed into the scene:

$$T_{c,g} = T_{c,o}\; T_{o,g}$$

Pose estimation methods include:

- **Feature-based matching:** Point-pair features (PPF) with voting on a hash table of oriented point pairs, or local descriptors such as FPFH, followed by RANSAC.
- **Template matching:** Rendered views of the model compared to the image or depth map.
- **Learned pose estimators:** Networks that regress or refine pose from RGB-D input, often refined with ICP.
- **ICP refinement:** Iteratively minimizes point-to-point or point-to-plane distance between the model and the observed points.

Point-to-plane ICP minimizes:

$$\min_{R,\,t} \sum_i \left( \left(R\, p_i + t - q_i\right)\cdot n_i \right)^2$$

where $p_i$ are model points, $q_i$ their correspondences in the scene, and $n_i$ the target normals. ICP converges only to a local optimum and needs a reasonable initial pose.

**Strengths:** Precise, deterministic grasp choice, supports placing and assembly that need known orientation. **Weaknesses:** Needs a model per object, and pose estimation degrades under heavy occlusion or symmetric shapes.

#### Analytic (Geometry-Driven) Grasp Synthesis

For a parallel-jaw gripper, an **antipodal grasp** is a pair of contact points whose normals oppose each other within the friction cone. For contact points $p_1, p_2$ with inward-pointing normals $n_1, n_2$ and friction coefficient $\mu$, with the contact axis $d = p_2 - p_1$, the grasp is antipodal (force closure with two contacts) if:

$$\angle\!\left(n_1,\; d\right) \le \arctan\mu \quad \text{and} \quad \angle\!\left(n_2,\; -d\right) \le \arctan\mu$$

Analytic pipelines sample point pairs on the surface, check the friction-cone condition, check the gripper closing region for collisions with the point cloud, and rank by a quality metric such as the **Ferrari-Canny** metric, which measures the largest disturbance wrench ball that a grasp can resist, or by simpler heuristics (distance to the object's center of mass, contact normal alignment).

**Strengths:** Interpretable, no training data needed. **Weaknesses:** Sensitive to noisy or incomplete point clouds, and friction and mass are assumed rather than measured.

#### Learning-Based Grasp Detection

Data-driven methods predict grasp quality directly from perception, without an object model.

| Family | Idea | Output |
| --- | --- | --- |
| Grasp-rectangle regression (2D) | CNN predicts oriented rectangles in the image | Planar grasp (top-down) |
| Dense pixel-wise heatmaps (for example GG-CNN style) | Fully convolutional network outputs per-pixel quality, angle, and width maps | Fast planar grasps |
| Grasp quality CNNs (for example Dex-Net style) | Score sampled candidates from depth-image crops trained on synthetic analytic labels | Ranked grasps |
| Point-cloud sampling and evaluation (for example PointNetGPD, 6-DOF GraspNet style) | Sample or generate candidates, classify grasp success from local point sets | 6-DoF grasps |
| Point-cloud dense prediction (for example Contact-GraspNet style) | Predict grasp contacts and orientation per scene point | 6-DoF grasps |
| Implicit / volumetric (for example GIGA, VGN style) | Predict grasp affordances in a TSDF volume, jointly with shape completion | 6-DoF grasps |
| Large-scale benchmark methods (for example GraspNet-1Billion baselines) | Trained on large annotated cluttered-scene datasets | 6-DoF grasps |
| Vision-language grasping | Language-conditioned selection using foundation models | Task-relevant grasps |

Specific architectures, benchmark numbers, and open-source availability change often, so consult the current papers and repositories for exact behavior and performance [Unverified for any specific model version].

**Training data sources**

- Synthetic data generated by physics simulation and domain randomization, with grasp labels from analytic metrics.
- Real-world self-supervised trial-and-error data collection, where success is measured by a sensor or a follow-up image.
- Human-annotated grasp datasets (for example Cornell, Jacquard, GraspNet-1Billion), which differ in scale, gripper assumptions, and label quality.

**Strengths:** Handle novel objects and clutter. **Weaknesses:** Depend on training distribution. Performance can degrade on transparent, reflective, or very small objects, or under sensor noise that differs from training conditions.

#### Suction Grasp Detection

Suction grasp quality depends on finding a locally smooth, sufficiently large patch that allows a vacuum seal.

| Criterion | Check |
| --- | --- |
| Surface flatness | Fit a plane to points within the cup radius $r$; residual (RMS) below a threshold |
| Surface normal alignment | Angle between the local normal and the cup axis (approach direction) below a limit |
| Seal area | Enough contiguous valid depth points to cover the cup lip |
| Center of mass proximity | Point close to the estimated center of mass to limit torque |
| Surface material | Non-porous, dry, non-textured surfaces seal best |
| Reachability | Approach vector free of collisions with neighboring objects and the bin |

The required holding force must exceed the object's weight plus dynamic loads:

$$F_{hold} = \Delta P \cdot A_{cup} \cdot \eta \;\geq\; m\,(g + a)\cdot SF$$

where $\Delta P$ is the vacuum differential pressure, $A_{cup}$ the effective seal area, $\eta$ an efficiency factor for seal quality, $m$ the object mass, $g$ gravitational acceleration, $a$ the peak acceleration of the motion, and $SF$ a safety factor. Manufacturer-recommended safety factors are commonly 2 or higher for horizontal lifts and higher for side or vertical mounting, but confirm with the vendor's data.

Learned suction detectors output a per-pixel affinity map, and the best grasp is the local maximum that passes geometric and reachability checks.

### Geometric Post-Processing

#### Point Cloud Preprocessing

1. **Crop** to the workspace using the calibrated base-frame bounds.
2. **Remove background and support planes**, for example with RANSAC plane fitting.
3. **Denoise**, for example with statistical outlier removal or voxel downsampling.
4. **Estimate normals** by local PCA. For a neighborhood covariance matrix $C$, the normal is the eigenvector with the smallest eigenvalue.
5. **Segment** into object instances with Euclidean clustering, region growing, or a learned instance segmenter.

**Example: Suction point selection from a point cloud**

```python
import numpy as np
import open3d as o3d

def suction_candidates(pcd, cup_radius=0.015, max_tilt_deg=30.0,
                       flatness_tol=0.002, min_points=40):
    """
    pcd: Open3D point cloud in the base frame (z up), with normals estimated.
    Returns a list of (point, normal, score), best first.
    Units: meters. Thresholds are illustrative and must be tuned
    for the specific cup, sensor noise, and objects.
    """
    pts = np.asarray(pcd.points)
    nrm = np.asarray(pcd.normals)
    tree = o3d.geometry.KDTreeFlann(pcd)
    up = np.array([0.0, 0.0, 1.0])
    cos_limit = np.cos(np.radians(max_tilt_deg))

    results = []
    for i in range(len(pts)):
        n = nrm[i]
        if n[2] < 0:                         # orient normals toward the sensor/up
            n = -n
        if n @ up < cos_limit:               # too tilted for the approach axis
            continue

        k, idx, _ = tree.search_radius_vector_3d(pts[i], cup_radius)
        if k < min_points:                   # not enough surface for a seal
            continue

        patch = pts[idx]
        centered = patch - patch.mean(axis=0)
        # Distance of each point to the local plane through pts[i]
        dist = np.abs(centered @ n)
        flatness = dist.std()
        if flatness > flatness_tol:          # surface not flat enough
            continue

        score = (n @ up) * (1.0 - flatness / flatness_tol) * min(1.0, k / (2 * min_points))
        results.append((pts[i], n, score))

    results.sort(key=lambda r: r[2], reverse=True)
    return results
```

Evaluating every point is slow for large clouds. Downsample first or evaluate only a stride of candidates in production code.

#### Antipodal Grasp Sampling

**Example: Sampling and filtering parallel-jaw candidates**

```python
import numpy as np

def antipodal_grasps(points, normals, max_width=0.08, mu=0.5,
                     n_samples=2000, seed=0):
    """
    points, normals: Nx3 arrays (normals point outward from the surface).
    Returns a list of (p1, p2, width) tuples passing the friction-cone test.
    """
    rng = np.random.default_rng(seed)
    cone = np.arctan(mu)
    out = []
    N = len(points)
    for _ in range(n_samples):
        i, j = rng.integers(0, N, size=2)
        if i == j:
            continue
        d = points[j] - points[i]
        w = np.linalg.norm(d)
        if w < 1e-4 or w > max_width:
            continue
        d /= w
        # Inward normals are the negatives of the outward normals.
        a1 = np.arccos(np.clip(np.dot(-normals[i], d), -1, 1))
        a2 = np.arccos(np.clip(np.dot(-normals[j], -d), -1, 1))
        if a1 <= cone and a2 <= cone:
            out.append((points[i], points[j], w))
    return out
```

Candidates that pass the friction-cone test must still be checked for gripper-body collisions with the surrounding point cloud, and ranked by a quality metric.

### Grasp Scoring and Ranking

A composite score is common in practice:

$$S = w_1\, q_{grasp} + w_2\, q_{reach} + w_3\, q_{clear} + w_4\, q_{task}$$

| Term | Meaning |
| --- | --- |
| $q_{grasp}$ | Predicted or analytic grasp quality (network score, force-closure metric) |
| $q_{reach}$ | Kinematic feasibility: joint-limit margin, manipulability, distance from singularities |
| $q_{clear}$ | Clearance of the gripper and approach path from obstacles (bin walls, neighbors) |
| $q_{task}$ | Task suitability: the pose is compatible with placement or the next operation |

The weights are tuned per application. Grasps on top of the pile, near the bin center, and with approach directions close to vertical are often preferred in bin picking because they reduce collision risk and disturbance to neighbors [Inference; verify for specific layouts].

### Coordinate Transform Chain

```python
import numpy as np

def grasp_in_base(T_b_e, X_e_c, T_c_g):
    """
    T_b_e : flange pose in base frame (from FK), eye-in-hand
    X_e_c : camera pose in flange frame (hand-eye result)
    T_c_g : grasp pose in camera frame
    Returns the grasp pose in the base frame.
    """
    return T_b_e @ X_e_c @ T_c_g

def tool_command(T_b_g, T_tcp_gripper=np.eye(4)):
    """
    The flange pose to command so that the TCP lands on the grasp:
        T_b_e_cmd @ T_e_tcp = T_b_g   ->   T_b_e_cmd = T_b_g @ inv(T_e_tcp)
    """
    return T_b_g @ np.linalg.inv(T_tcp_gripper)
```

The commanded flange pose must account for the TCP offset. If the controller already applies a TCP, avoid applying it twice. The image and joint state used for the transform chain must come from the same instant.

### Motion Planning Around the Grasp

A typical grasp trajectory has three waypoints in the grasp frame:

| Waypoint | Definition |
| --- | --- |
| Pre-grasp | Grasp pose offset backward along the approach axis by a standoff distance $d_{app}$ |
| Grasp | Final contact pose |
| Retreat | Grasp pose offset upward or back along the approach axis after closing |

$$T_{pre} = T_{b,g}\, \text{Trans}(0, 0, -d_{app})$$

The final approach is usually a straight-line Cartesian move so that the fingers or cup enter the object along the planned axis. Collision checking should include the gripper geometry, the grasped object after pickup, and the bin walls.

### Handling Uncertainty

Sources of error and their common mitigations:

| Source | Effect | Mitigation |
| --- | --- | --- |
| Hand-eye or camera calibration error | Systematic offset at the tool | Recalibrate; use eye-in-hand refinement near the object |
| Depth noise | Wrong contact position or normal | Multi-frame averaging; use of a closer view |
| Segmentation error | Grasp on the wrong object or background | Confidence thresholds; instance-level verification |
| Pose estimation error (symmetry, occlusion) | Misaligned pre-defined grasp | Refine with ICP; consider symmetry groups in scoring |
| Robot kinematic error | Offset in flange pose | Kinematic calibration; work in a calibrated volume |
| Object motion | Stale grasp pose | Re-observe just before grasping; track the object |
| Gripper compliance | Absorbs small errors | Use compliant fingers, suction bellows, or force-limited closure |

Two practical strategies reduce the impact of calibration and perception errors:

- **Look-then-move versus visual servoing:** Look-then-move plans once from a single observation. Closed-loop visual servoing (or a two-stage approach with a coarse pick point followed by a fine, close-range re-detection from a wrist camera) reduces the error that accumulates in open-loop execution.
- **Eye-in-hand refinement:** A first view from a distance selects a candidate. The robot moves near the target, a wrist camera captures a closer, higher-resolution view, and the grasp is re-estimated before contact.

### Grasp Verification and Recovery

| Check | Signal | Indicates |
| --- | --- | --- |
| Vacuum pressure (suction) | Pressure or flow sensor | Seal established or leaking |
| Finger position or width (parallel jaw) | Encoder reading at close | Object present and correct size |
| Gripper current or force | Motor current, force/torque sensor | Contact and holding force |
| Weight change | Force/torque sensor at the wrist | Object mass and load consistency |
| Post-lift image | Camera view of the gripper | Object visible in the gripper, correct count (avoids double picks) |
| Tactile array | Contact map | Contact location and slip |

Recovery actions on failure include re-observing and re-planning, selecting the next-ranked grasp, shaking or disturbing the pile for better exposure, and escalating to an operator after a configurable number of failures. Log each attempt (grasp candidates, scores, outcome) for later analysis and retraining.

### Gripper-Specific Considerations

| Gripper Type | Detection Focus | Notes |
| --- | --- | --- |
| Parallel jaw | Antipodal points, jaw clearance, width | Check the finger footprint for collisions with neighbors, not only the object |
| Suction cup | Flat patch, normal, seal area | Bellows cups tolerate tilt and roughness; multi-cup arrays need patch layout matching |
| Soft or fin-ray fingers | Envelope around the object | Tolerate pose error but reduce positioning precision after grasp |
| Magnetic | Ferromagnetic surface contact | Vision identifies location and orientation; verify with sensor |
| Needle or adhesive | Surface texture and area | Special cases such as textiles or composites |
| Dexterous hand | Contact points per finger, hand pose | High-dimensional; often uses learned or optimized synergies |

### Evaluation Metrics

| Metric | Definition |
| --- | --- |
| Grasp success rate | Successful grasps divided by attempts |
| Completion rate | Fraction of objects cleared from a scene before failure or stall |
| Picks per hour (PPH) | Throughput, including motion time |
| Detection precision and recall | Fraction of detected grasps that succeed, and fraction of feasible grasps found |
| Cycle time breakdown | Perception, planning, motion, and verification times |
| Pose error (position, orientation) | Difference between the estimated and ground-truth object pose |
| Double-pick / drop rate | Fraction of picks with multiple objects or lost objects in transit |

$$\text{Success Rate} = \frac{N_{successful}}{N_{attempts}}$$

Reporting statistics with the number of trials and the object set is important because success rates are strongly dependent on the object set, clutter density, and gripper. Benchmarks in the literature are not directly comparable unless the protocols match.

### ROS 2 Integration Pattern

A common integration splits responsibilities into nodes:

| Node | Role |
| --- | --- |
| Camera driver | Publishes images, depth, and camera info |
| Perception node | Segmentation, pose estimation, grasp detection |
| Grasp filter/ranker | Applies collision and reachability checks |
| Motion planner (for example MoveIt 2) | Plans pre-grasp, grasp, retreat |
| Gripper controller | Executes open/close and reports state |
| Task coordinator (state machine or behavior tree) | Sequences detection, grasp, verification, and recovery |

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Sense: trigger
    Sense --> Detect: image + depth ready
    Detect --> Plan: candidates found
    Detect --> Recover: none found
    Plan --> Approach: feasible plan
    Plan --> Recover: no IK / collision
    Approach --> Grasp
    Grasp --> Verify
    Verify --> Place: success
    Verify --> Recover: failure
    Place --> Idle
    Recover --> Sense: retry
    Recover --> [*]: escalate to operator
```

Use the TF tree to publish the calibrated camera frame, and set the camera optical frame correctly. Topic names, message types, and MoveIt 2 APIs change between distributions, so check the documentation for the installed release.

### Design Guidelines

- Choose the grasp representation to match the gripper and workspace. Top-down 4-DoF grasps are simpler and faster, while 6-DoF grasps handle clutter and side approaches.
- Match the sensor to the objects. Use structured light or high-quality stereo for small, matte parts, and consider polarization or specialized imaging for shiny or transparent items.
- Control the lighting where possible. Diffuse, consistent illumination and matte backgrounds improve both segmentation and depth quality.
- Keep calibration current. Re-verify hand-eye and TCP calibration after collisions, remounting, or tool changes.
- Filter grasps by a collision check against the actual gripper geometry, including finger width and the bin walls.
- Prefer compliant end-effectors when perception accuracy is limited.
- Build verification and recovery into the workflow from the start.
- Collect failure logs and retrain or retune periodically.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Consistent offset between the target and the grasp | Hand-eye or TCP calibration error | Re-run hand-eye and tool calibration; verify with a touch test |
| Grasps fail on shiny or transparent objects | Missing or corrupted depth | Use RGB-based methods, polarization, or a different sensor; add multi-view fusion |
| Frequent collisions with bin walls or neighbors | Gripper geometry not modeled in the check | Add the full gripper and finger footprint to collision checking |
| Grasp is good in the image but fails physically | Friction, mass, or compliance not modeled | Add verification, adjust force or vacuum, use compliant contact surfaces |
| Learned detector works in simulation but not in the cell | Domain gap between synthetic and real data | Domain randomization, real-data fine-tuning, sensor-noise modeling |
| Suction seals leak | Patch not flat enough or cup size mismatch | Tighten flatness thresholds, select a larger or bellows cup, verify surface material |
| Orientation of the pick is wrong for symmetric objects | Pose ambiguity | Include symmetry handling in scoring and pose refinement |
| Slow cycle time | Heavy detection or planning per pick | Overlap perception with motion, reduce point-cloud size, cache reachable regions |
| Double picks | Objects stuck together | Weight and image checks after lift; adjust cup position or vibration |

**Conclusion**

Vision-guided grasping turns sensor data into executable grasp poses through a chain of segmentation or pose estimation, grasp candidate generation, scoring, kinematic and collision checking, and closed-loop verification. Model-based methods offer precision for known objects, analytic methods give interpretable geometric grasps, and learned detectors generalize to novel objects in clutter. Reliable performance depends on gripper-specific pick point criteria, accurate calibration of the camera and tool, careful handling of sensor noise, and verification and recovery logic that catches the failures that any perception system will eventually produce.

**Related Topics**

- Hand-eye calibration methods and tool calibration using vision
- 6D object pose estimation (PPF, template matching, learned estimators)
- Point cloud processing (filtering, normals, registration, segmentation)
- Grasp quality metrics (force closure, Ferrari-Canny, wrench space analysis)
- Learned grasp detection (rectangle, dense, and 6-DoF approaches)
- Suction and vacuum gripper design and sizing
- Bin picking cell design, lighting, and sensor placement
- Visual servoing for fine alignment before grasping
- Tactile and force feedback for grasp verification and slip detection
- Sim-to-real transfer and domain randomization for grasp learning
- Motion planning and collision checking for pick-and-place
- Language-conditioned and task-oriented grasping
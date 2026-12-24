## Grasp Planning Software Integration


Grasp planning software integration is the engineering work of connecting grasp generation (analytic, sampling-based, simulation-based, or learned) to the rest of a manipulation stack: perception, coordinate frames, kinematics, collision checking, motion planning, gripper drivers, and task orchestration. The algorithms are well studied. In practice, most deployment failures come from frame-convention mismatches, ill-defined interfaces, latency, infeasible candidates reaching the planner, and missing recovery logic.

**Key Points**

- A grasp planner is one stage in a pipeline. Integration quality (frames, interface contracts, filtering, verification, recovery) often matters more than the choice of grasp algorithm [Inference].
- Standardize one grasp representation across all backends: TCP pose, `z` as approach axis, `y` as closing axis, opening width, a score with a named metric, and an explicit `frame_id`.
- Keep the grasp pipeline core ROS-free (pure Python or C++) and wrap it thinly in ROS 2 nodes, so it is unit-testable without a robot.
- Filter candidates cheapest-first (workspace, gripper-envelope collision, IK, then full motion planning) and log the candidate count after every stage (the "funnel").
- Inverse kinematics (IK) existence does not imply a feasible collision-free path. Treat IK as a filter, not a guarantee.
- Scores from different backends are not comparable. Carry a `score_metric` and calibrate against logged outcomes.
- Always verify grasps after closing (width and effort) and again after lifting, and wire failures into a bounded recovery loop.
- Hand-eye calibration, depth noise, and pose-estimation error combine into a positional error budget that must fit inside the gripper's clearance.

---

### Grasp Planning Fundamentals Needed for Integration

#### Grasp Representation

A parallel-jaw grasp is a tuple

$$g = (\,{}^{F}T_{G},\; w,\; s\,)$$

where ${}^{F}T_{G}\in SE(3)$ is the tool center point (TCP) pose of the gripper in frame $F$, $w$ is the opening width in meters, and $s$ is a quality score. Other end-effectors extend this:

- **Multi-finger hand:** $g=(T, q_{hand})$, with a full hand joint configuration (pre-grasp and grasp postures).
- **Suction:** $g=(T, \text{cup id}, \text{seal estimate})$.

#### Quality Metrics

Under Coulomb friction, each contact force must lie in a friction cone:

$$\lVert f_t \rVert \le \mu f_n, \qquad f_n \ge 0$$

The cone half-angle is $\alpha=\arctan\mu$. Linearizing the cone with $m$ edges gives primitive wrenches

$$w_{i,k}=\begin{bmatrix} f_{i,k} \\ (p_i-c)\times f_{i,k} \end{bmatrix}$$

where $p_i$ is the contact point and $c$ the object reference point. The Grasp Wrench Space (GWS) is the convex hull of these primitives. The Ferrari-Canny metric is the radius of the largest origin-centered ball contained in the GWS:

$$\epsilon(g)=\min_{w\in\partial\,\mathrm{GWS}}\lVert w\rVert$$

A grasp achieves force closure if and only if $\epsilon(g)>0$.

For a two-finger gripper with contacts $p_i,p_j$, outward surface normals $n_i,n_j$, and $u=(p_j-p_i)/\lVert p_j-p_i\rVert$, the antipodal condition is

$$-n_i\cdot u\ \ge\ \cos\alpha \quad\text{and}\quad n_j\cdot u\ \ge\ \cos\alpha$$

Many practical samplers use this cheap geometric test instead of computing the full GWS.

#### Algorithm Families

| Family | Input | Output | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Analytic (force closure, GWS) | Full object model, contact model | Grasps with $\epsilon$ | Interpretable, hand-agnostic | Needs accurate models; slow |
| Geometric sampling (antipodal) | Point cloud + normals | Parallel-jaw candidates | Fast, no training | Partial views limit contact pairs; crude scoring |
| Simulation-based / database | CAD mesh, hand model | Offline grasp set in object frame | Reproducible, can validate in physics | Requires known objects and pose estimation |
| Learned (classify, regress, generate) | Depth image or point cloud | 6-DoF grasps + confidence | Handles novel objects | GPU, data/licensing, distribution shift |
| Task-oriented | Cloud + task/semantic context | Constrained grasps | Respects function (e.g., handle choice) | Needs semantics, more integration surface |

---

### Software Landscape

Versions, maintenance status, and licenses change. Verify them before adoption.

| Component | Role | Integration notes |
| --- | --- | --- |
| MoveIt 2 | Kinematics, planning scene, collision checking, motion planning | Services such as `/compute_ik` and `/check_state_validity`; planning scene API for collision objects and allowed collision matrix (ACM) |
| MoveIt Task Constructor (MTC) | Staged pick/place task planning | The monolithic MoveIt 1 pick/place pipeline is not part of MoveIt 2 (version-dependent); MTC is the usual replacement |
| GraspIt! | Simulator and planner for many hand models, quality metrics, eigengrasps | Common for offline grasp databases and multi-finger hands |
| GPD (Grasp Pose Detection) | Samples candidates from point clouds and ranks with a CNN classifier | ROS wrappers exist; check the repo's frame convention |
| Dex-Net / GQ-CNN | Depth-image grasp quality for parallel-jaw and suction | Check maintenance status of the repository [Unverified] |
| Contact-GraspNet | 6-DoF grasp generation from a single-view point cloud | Camera-frame input; research license terms apply [Unverified] |
| AnyGrasp / GraspNet-1Billion | Learned 6-DoF grasping and a large benchmark with an evaluation API | SDK licensing may restrict commercial use [Unverified] |
| Open3D / PCL | Point-cloud filtering, normals, segmentation | Used in the preprocessing stage |
| FCL / Bullet (via MoveIt) | Collision checking | Replace the simplified finger-box check below with meshes in production |
| Gazebo / MuJoCo / PyBullet / Isaac Sim | Physics validation and regression testing | Grasp success in simulation depends on contact-model tuning |
| BehaviorTree.CPP / py_trees / SMACC2 | Task orchestration | Retry and fallback logic |

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 430" width="920" height="430" role="img" aria-label="Grasp Planning Integration Pipeline (svg_diagram)">
<title>Grasp Planning Integration Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="920" height="430" fill="#ffffff" />
<text x="460" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#212121">Grasp Planning Integration Pipeline (svg_diagram)</text>
<rect x="30" y="60" width="250" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="155" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d47a1">1. Sensing</text>
<text x="155" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">RGB-D camera, hand-eye calibration</text>
<text x="155" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">timestamps, TF tree, sim time</text>
<rect x="335" y="60" width="250" height="90" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="460" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">2. Perception</text>
<text x="460" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">segmentation, crop, normals</text>
<text x="460" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">object pose or clean point cloud</text>
<rect x="640" y="60" width="250" height="90" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="1.5" />
<text x="765" y="88" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#e65100">3. Grasp Generation</text>
<text x="765" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">sampler, learned detector, database</text>
<text x="765" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">output: common Grasp candidates</text>
<rect x="640" y="230" width="250" height="90" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="765" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#4a148c">4. Filter and Rank</text>
<text x="765" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">workspace, finger collision, IK</text>
<text x="765" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">score fusion, funnel metrics</text>
<rect x="335" y="230" width="250" height="90" rx="8" fill="#e0f7fa" stroke="#00838f" stroke-width="1.5" />
<text x="460" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#006064">5. Motion Planning</text>
<text x="460" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">MoveIt 2 / MTC: approach, grasp, lift</text>
<text x="460" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">planning scene and ACM updates</text>
<rect x="30" y="230" width="250" height="90" rx="8" fill="#fce4ec" stroke="#ad1457" stroke-width="1.5" />
<text x="155" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#880e4f">6. Execution and Verify</text>
<text x="155" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">gripper action, width/effort check</text>
<text x="155" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#263238">recovery state machine</text>
<line x1="280" y1="105" x2="335" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="585" y1="105" x2="640" y2="105" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="765" y1="150" x2="765" y2="230" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="640" y1="275" x2="585" y2="275" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="335" y1="275" x2="280" y2="275" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<path d="M155,320 L155,390 L905,390 L905,105 L890,105" fill="none" stroke="#c62828" stroke-width="2" stroke-dasharray="7,5" marker-end="url(#arr)" />
<text x="530" y="381" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">retry: next ranked candidate, or re-perceive</text>
</svg>

#### Backend Selection Logic

```mermaid
flowchart TD
    A[Object CAD model available?] -->|Yes| B[6-DoF pose estimation + grasp database]
    A -->|No| C{End-effector type}
    C -->|Parallel jaw| D[Antipodal sampler or learned 6-DoF detector]
    C -->|Suction| E[Suction detector on depth image]
    C -->|Multi-finger| F[Simulation-based planner or learned dexterous policy]
    B --> G[Filter and rank]
    D --> G
    E --> G
    F --> G
    G --> H[Motion planning handoff]
```

#### Runtime Interaction

```mermaid
sequenceDiagram
    participant ORCH as Orchestrator
    participant PER as Perception
    participant GP as Grasp Planner Node
    participant MV as MoveIt
    participant GR as Gripper Driver
    ORCH->>PER: request segmented cloud
    PER-->>ORCH: cloud and object ids
    ORCH->>GP: PlanGrasp goal
    GP-->>ORCH: feedback stage generate
    GP->>MV: compute_ik and validity checks
    MV-->>GP: feasible or infeasible
    GP-->>ORCH: ranked candidates
    ORCH->>MV: plan approach grasp lift
    MV-->>ORCH: trajectory
    ORCH->>GR: close command
    GR-->>ORCH: width and effort
    ORCH->>ORCH: verify and lift check
```

---

### Frames, Conventions, and Error Budget

#### Frame Chain

A detector working in the camera frame produces a grasp in that frame. The robot needs it in the planning frame:

$${}^{B}T_{G}={}^{B}T_{C}\;{}^{C}T_{G}\;{}^{G}T_{TCP}$$

Here $B$ is the robot base, $C$ the camera, $G$ the detector's hand frame, and $TCP$ the robot's tool frame. ${}^{G}T_{TCP}$ is a fixed adapter, because libraries disagree on which hand axis is the approach direction. For a model-based pipeline with an object pose estimate:

$${}^{B}T_{G}={}^{B}T_{C}\;{}^{C}T_{O}\;{}^{O}T_{G}$$

where ${}^{O}T_{G}$ comes from the stored grasp database. The pre-grasp pose backs off along the approach axis by distance $d$:

$$T_{pre}=T_{G}\,\mathrm{Trans}(0,0,-d)$$

#### Convention Adapter

Adopt one internal convention: TCP origin at the finger-pad center, `z` = approach, `y` = closing axis, `x = y × z`. The adapter below is illustrative for a detector whose hand frame uses `x` as approach and `y` as closing axis. Verify each library's documented convention before use [Unverified for specific libraries].

```python
import numpy as np
from scipy.spatial.transform import Rotation
from geometry_msgs.msg import Pose, PoseStamped

# Columns are the TCP axes expressed in the detector hand frame D:
# TCP.z (approach) = D.x, TCP.y (closing) = D.y, TCP.x = TCP.y x TCP.z = -D.z
R_D_TCP = np.array([[0, 0, 1],
                    [0, 1, 0],
                    [-1, 0, 0]], dtype=float)

def adapt_detector_frame(T_B_D: np.ndarray) -> np.ndarray:
    T = np.eye(4)
    T[:3, :3] = R_D_TCP
    return T_B_D @ T

def pregrasp_transform(d: float) -> np.ndarray:
    T = np.eye(4)
    T[2, 3] = -d            # back off along TCP -z (opposite the approach)
    return T

def tf_to_matrix(tf_stamped) -> np.ndarray:
    q = tf_stamped.transform.rotation
    p = tf_stamped.transform.translation
    T = np.eye(4)
    T[:3, :3] = Rotation.from_quat([q.x, q.y, q.z, q.w]).as_matrix()
    T[:3, 3] = [p.x, p.y, p.z]
    return T

def matrix_to_pose(T: np.ndarray) -> Pose:
    qx, qy, qz, qw = Rotation.from_matrix(T[:3, :3]).as_quat()  # x, y, z, w
    p = Pose()
    p.position.x, p.position.y, p.position.z = map(float, T[:3, 3])
    p.orientation.x, p.orientation.y = float(qx), float(qy)
    p.orientation.z, p.orientation.w = float(qz), float(qw)
    return p

def matrix_to_pose_stamped(T: np.ndarray, frame_id: str) -> PoseStamped:
    ps = PoseStamped()
    ps.header.frame_id = frame_id
    ps.pose = matrix_to_pose(T)
    return ps
```

The flange-to-TCP offset belongs in the robot description (a `tcp_link` in the URDF/SRDF), not in application code. That way the IK link, the grasp convention, and the planning scene agree.

#### Positional Error Budget

Independent error sources combine approximately as a root-sum-square:

$$\sigma_{tot}=\sqrt{\sigma_{calib}^2+\sigma_{depth}^2+\sigma_{pose}^2+\sigma_{ctrl}^2}$$

Illustrative numbers (not measurements): $\sigma_{calib}=2$ mm, $\sigma_{depth}=2$ mm, $\sigma_{pose}=3$ mm, $\sigma_{ctrl}=0.5$ mm give $\sigma_{tot}\approx4.2$ mm, so $3\sigma\approx12.5$ mm. If the per-side clearance between the open fingers and the object is smaller than $3\sigma$ along the closing axis, expect frequent finger-object collisions. Fix this by widening the pre-grasp opening, improving calibration, or adding a wrist-camera refinement step.

---

### Interface Contracts

#### Messages and Actions

Use an action, not a service, for planning. Planning is variable-latency, benefits from feedback, and must be cancellable. The message below also supports multi-finger hands.



```
# grasp_interfaces/msg/GraspCandidate.msg
std_msgs/Header header                   # frame_id = frame in which pose is expressed
geometry_msgs/Pose pose                  # TCP pose; z axis = approach direction
float32 width                            # expected contact separation in meters (parallel jaw)
sensor_msgs/JointState pregrasp_posture  # optional, multi-finger hands
sensor_msgs/JointState grasp_posture     # optional, multi-finger hands
float32 score                            # normalized to [0, 1]
string score_metric                      # e.g. "ferrari_canny", "gq_cnn", "backend_confidence"
string object_id                         # optional planning-scene association
string source                            # backend name and version
```



```
# grasp_interfaces/action/PlanGrasp.action
# Goal
std_msgs/Header header
sensor_msgs/PointCloud2 cloud
string object_id
uint32 max_candidates
float32 timeout_s
---
# Result
bool success
grasp_interfaces/GraspCandidate[] candidates
string message
uint32[] funnel_counts      # candidates remaining after each stage
string[] funnel_stages
---
# Feedback
string stage
float32 progress
```

#### Parameters

```yaml
grasp_planner:
  ros__parameters:
    backend: antipodal_sampler
    base_frame: base_link
    tcp_frame: tcp_link
    move_group: arm
    max_candidates: 20
    timeout_s: 1.5
    gripper:
      min_width: 0.0
      max_width: 0.085
      finger_width: 0.02
      finger_thickness: 0.01
      finger_length: 0.05
      clearance: 0.005
      pregrasp_distance: 0.10
    filters: [workspace, finger_collision, ik]
    ranking:
      weights:
        quality: 0.5
        motion: 0.2
        manipulability: 0.2
        clearance: 0.1
```

Contract rules worth enforcing:

- Every candidate carries its own `header.frame_id`. Never rely on an implicit frame.
- Scores are in $[0,1]$ and accompanied by `score_metric`.
- The planner returns an ordered list and never mutates the planning scene.
- Cancellation and timeouts return the best candidates found so far or an explicit failure, never a hang.

---

### Grasp Generation Backends

#### ROS-Free Core and Plugin Interface

Define a common data type and a strategy interface. Backends (sampler, learned model, database) implement only `generate`.

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass
import numpy as np

@dataclass(frozen=True)
class Grasp:
    T: np.ndarray        # 4x4 TCP pose in the input cloud's frame (z = approach, y = closing axis)
    width: float         # contact separation in meters
    score: float         # normalized [0, 1]
    source: str          # backend identifier

class GraspGenerator(ABC):
    name: str

    @abstractmethod
    def generate(self, points: np.ndarray, normals: np.ndarray | None) -> list[Grasp]:
        """points: (N,3); normals: (N,3) outward-facing or None. Returns unfiltered candidates."""
```

#### Model-Free Backend: Antipodal Sampler

This is a minimal geometric sampler. It requires outward-oriented normals, for example from `open3d` normal estimation with `orient_normals_towards_camera_location`. With a single view, only surfaces facing the camera are observed, so true antipodal pairs across the object are often missing. Multi-view fusion or shape completion mitigates this. The loop is written for clarity, so vectorize it for production.

```python
import numpy as np
from scipy.spatial import cKDTree

def _rodrigues(axis: np.ndarray, angle: float) -> np.ndarray:
    axis = axis / np.linalg.norm(axis)
    K = np.array([[0, -axis[2], axis[1]],
                  [axis[2], 0, -axis[0]],
                  [-axis[1], axis[0], 0]])
    return np.eye(3) + np.sin(angle) * K + (1 - np.cos(angle)) * (K @ K)

def sample_antipodal(points, normals, *, min_width=0.005, max_width=0.08,
                     friction_deg=20.0, n_seeds=300, n_roll=8, seed=0):
    rng = np.random.default_rng(seed)
    cos_t = np.cos(np.deg2rad(friction_deg))
    tree = cKDTree(points)
    grasps = []
    seeds = rng.choice(len(points), size=min(n_seeds, len(points)), replace=False)
    for i in seeds:
        p_i, n_i = points[i], normals[i]
        for j in tree.query_ball_point(p_i, r=max_width):
            if j == i:
                continue
            d_vec = points[j] - p_i
            width = float(np.linalg.norm(d_vec))
            if not (min_width <= width <= max_width):
                continue
            u = d_vec / width                      # closing axis
            c_i = float(np.dot(n_i, -u))           # antipodal conditions
            c_j = float(np.dot(normals[j], u))
            if c_i < cos_t or c_j < cos_t:
                continue
            score = min(c_i, c_j)                  # crude alignment proxy
            center = 0.5 * (p_i + points[j])
            ref = np.array([0., 0., 1.]) if abs(u[2]) < 0.9 else np.array([1., 0., 0.])
            a0 = np.cross(u, ref)
            a0 /= np.linalg.norm(a0)
            for k in range(n_roll):                # roll about the closing axis
                a = _rodrigues(u, 2 * np.pi * k / n_roll) @ a0   # approach direction
                x = np.cross(u, a)                 # x = y × z
                T = np.eye(4)
                T[:3, 0], T[:3, 1], T[:3, 2], T[:3, 3] = x, u, a, center
                grasps.append(Grasp(T, width, score, "antipodal_sampler"))
    return grasps
```

The sampler emits all roll angles, including approaches from below the table. The collision and IK filters remove these.

#### Learned Backend Wrapper

Learned detectors are typically GPU-bound and framework-specific. Wrap them behind the same interface and isolate the heavy dependency (container or separate process).

```python
class LearnedBackend(GraspGenerator):
    name = "learned_6dof"

    def __init__(self, weights_path, device="cuda", conf_thresh=0.3):
        self.conf_thresh = conf_thresh
        self.model = self._load(weights_path, device)  # framework-specific loading
        self._warmup()                                  # run one dummy inference at startup

    def generate(self, points, normals=None):
        cloud = self._preprocess(points)                # crop, voxel-downsample, frame expected by the model
        poses, widths, conf = self.model.predict(cloud) # API differs per repository [Unverified]
        keep = conf >= self.conf_thresh
        out = [Grasp(adapt_detector_frame(T), float(w), float(c), self.name)
               for T, w, c in zip(poses[keep], widths[keep], conf[keep])]
        return self._nms(out)                           # suppress near-duplicate poses
```

Integration checklist for learned detectors:

- **Input frame:** many models expect the camera frame. Transform grasps back to the planning frame afterwards.
- **Preprocessing:** crop to the workspace, remove the support plane (e.g., RANSAC), voxel-downsample (a few millimeters), and drop statistical outliers. Match the model's training distribution.
- **Startup cost:** load weights and warm up at node configure time (a ROS 2 lifecycle node fits), not on the first request.
- **Determinism:** pin framework and CUDA versions. Results may vary across hardware and library versions.
- **Licensing:** verify licenses of pretrained weights and datasets before commercial use.

#### Model-Based Backend: Grasp Database

For known objects, generate and validate grasps offline (analytic metric, then physics simulation), store them in the object frame, and transform them at runtime using the estimated object pose.

```yaml
schema_version: 1
object: m8_bolt_box
mesh_sha256: "<hash of the mesh used for generation>"
gripper: parallel_2f85
frame: object
grasps:
  - id: g0001
    T_obj_grasp:
      position: [0.0, 0.0, 0.02]
      quaternion_xyzw: [0.0, 0.7071, 0.0, 0.7071]
    width: 0.036
    quality: 0.82
    quality_metric: ferrari_canny_epsilon
    friction_mu: 0.5
    sim_success_rate: 0.94
    sim_trials: 200
```

Version the database against the gripper model and mesh hash. A silent mesh or gripper change otherwise invalidates stored grasps.

---

### Filtering and Ranking

#### Funnel Order

Order stages by cost per candidate, discarding as many as possible early:

1. Workspace and orientation limits (microseconds).
2. Gripper-envelope collision against the point cloud (sub-millisecond, vectorized).
3. Pre-grasp and grasp IK with collision checking (milliseconds each, usually the dominant cost).
4. Full motion planning for the top-ranked few (hundreds of milliseconds).

#### Gripper-Envelope Collision (Simplified)

This checks two finger boxes against the cloud. It ignores the palm, and the geometry is simplified. Use real gripper meshes with FCL for production.

```python
def fingers_collide(points_B, T_B_G, width, *, finger_w=0.02, finger_t=0.01,
                    finger_len=0.05, clearance=0.005) -> bool:
    """TCP at the fingertip plane; fingers extend backward along -z. Returns True on collision."""
    R, t = T_B_G[:3, :3], T_B_G[:3, 3]
    p = (points_B - t) @ R                    # rows are R^T (p - t): points in the TCP frame
    opening = width + 2 * clearance           # open wider than the object
    ay = np.abs(p[:, 1])
    in_finger = (ay >= opening / 2) & (ay <= opening / 2 + finger_t)
    in_box = (np.abs(p[:, 0]) <= finger_w / 2) & (p[:, 2] >= -finger_len) & (p[:, 2] <= 0.0)
    return bool(np.any(in_finger & in_box))
```

#### IK Reachability Filter

This calls MoveIt's `/compute_ik` for both the grasp pose and the pre-grasp pose. It assumes a `MultiThreadedExecutor` with a reentrant callback group, so the response callback can run while the caller polls.

```python
import time
from builtin_interfaces.msg import Duration
from moveit_msgs.srv import GetPositionIK
from moveit_msgs.msg import MoveItErrorCodes
from rclpy.callback_groups import ReentrantCallbackGroup

class IKReachabilityFilter:
    name = "ik"

    def __init__(self, node, group, ik_link, frame, pregrasp_dist=0.10, timeout=0.05):
        self.group, self.link, self.frame = group, ik_link, frame
        self.pre_d, self.timeout = pregrasp_dist, timeout
        self.client = node.create_client(GetPositionIK, "/compute_ik",
                                         callback_group=ReentrantCallbackGroup())

    def _ik_ok(self, T) -> bool:
        req = GetPositionIK.Request()
        r = req.ik_request
        r.group_name = self.group
        r.ik_link_name = self.link
        r.avoid_collisions = True
        r.pose_stamped = matrix_to_pose_stamped(T, self.frame)
        r.timeout = Duration(sec=0, nanosec=int(self.timeout * 1e9))
        # Optionally set r.robot_state as the IK seed (e.g., the current state)
        fut = self.client.call_async(req)
        t_end = time.monotonic() + 1.0
        while not fut.done() and time.monotonic() < t_end:
            time.sleep(0.001)
        return fut.done() and fut.result().error_code.val == MoveItErrorCodes.SUCCESS

    def __call__(self, grasps):
        return [g for g in grasps
                if self._ik_ok(g.T) and self._ik_ok(g.T @ pregrasp_transform(self.pre_d))]
```

Each service round trip adds latency. Common mitigations are to pre-rank and check only the top-$K$, issue calls concurrently, or use an in-process IK solver (for example, `moveit_py` or a plugin-based solver) [version-dependent].

#### Ranking

Fuse normalized terms into one score:

$$S(g)=\sum_k w_k\,\hat{s}_k(g),\qquad \sum_k w_k=1,\quad \hat{s}_k\in[0,1]$$

Typical terms are:

- **Backend quality** $\hat{s}_{quality}$ (calibrated, see below).
- **Motion cost** $\hat{s}_{motion}=\exp(-\lVert q_{ik}-q_{cur}\rVert_2/\sigma)$, which favors solutions near the current configuration.
- **Manipulability** via the Yoshikawa measure $m(q)=\sqrt{\det(J(q)J(q)^{T})}$, normalized.
- **Clearance** to neighboring objects.

```python
def make_ranker(weights):
    def rank(g):
        t = g.terms   # dict of normalized terms, attached by earlier stages
        return sum(weights[k] * t.get(k, 0.0) for k in weights)
    return rank
```

#### Score Calibration

Raw scores are not comparable across backends and are rarely true probabilities. Log `(score, outcome)` pairs from real attempts and fit a monotone mapping (for example, isotonic regression) per backend. Then the ranker consumes calibrated success probabilities, and backends can be swapped or ensembled without retuning weights.

---

### Pipeline Core and ROS 2 Node

#### Testable Core

```python
import time

def run_pipeline(points, normals, generator, filters, ranker, max_candidates, deadline):
    stats = {}
    cands = generator.generate(points, normals)
    stats["generated"] = len(cands)
    for f in filters:
        if time.monotonic() > deadline:
            raise TimeoutError(f"deadline exceeded before stage {f.name}")
        cands = f(cands)
        stats[f.name] = len(cands)
        if not cands:
            break
    ranked = sorted(cands, key=ranker, reverse=True)[:max_candidates]
    stats["ranked"] = len(ranked)
    return ranked, stats
```

Each filter exposes a `name` and is a callable on a list of grasps. The returned `stats` is the candidate funnel.

#### ROS 2 Action Server (Skeleton)

```python
import numpy as np
import rclpy
from rclpy.action import ActionServer, CancelResponse, GoalResponse
from rclpy.callback_groups import ReentrantCallbackGroup
from rclpy.executors import MultiThreadedExecutor
from rclpy.node import Node
from tf2_ros import Buffer, TransformListener
from sensor_msgs_py import point_cloud2 as pc2
from grasp_interfaces.action import PlanGrasp
from grasp_interfaces.msg import GraspCandidate

class GraspPlannerNode(Node):
    def __init__(self):
        super().__init__("grasp_planner")
        self.declare_parameter("base_frame", "base_link")
        self.declare_parameter("max_candidates", 20)
        self.declare_parameter("timeout_s", 1.5)
        self.tf_buffer = Buffer()
        self.tf_listener = TransformListener(self.tf_buffer, self)
        self.generator = AntipodalBackend()          # wraps sample_antipodal; implements GraspGenerator
        self.filters = self._build_filters()         # workspace, finger_collision, ik
        self.ranker = make_ranker({"quality": 0.5, "motion": 0.2,
                                   "manipulability": 0.2, "clearance": 0.1})
        self._server = ActionServer(
            self, PlanGrasp, "plan_grasp",
            execute_callback=self.execute,
            goal_callback=lambda g: GoalResponse.ACCEPT,
            cancel_callback=lambda g: CancelResponse.ACCEPT,
            callback_group=ReentrantCallbackGroup())

    def execute(self, goal_handle):
        goal, result, fb = goal_handle.request, PlanGrasp.Result(), PlanGrasp.Feedback()
        base = self.get_parameter("base_frame").value
        try:
            fb.stage = "preprocess"
            goal_handle.publish_feedback(fb)
            tf = self.tf_buffer.lookup_transform(base, goal.cloud.header.frame_id,
                                                 goal.cloud.header.stamp)
            T_BC = tf_to_matrix(tf)
            pts = pc2.read_points_numpy(goal.cloud, field_names=("x", "y", "z"), skip_nans=True)
            pts = (T_BC[:3, :3] @ pts.T).T + T_BC[:3, 3]   # cloud into the planning frame
            normals = estimate_outward_normals(pts, T_BC[:3, 3])  # Open3D-based helper

            fb.stage = "plan"
            goal_handle.publish_feedback(fb)
            deadline = time.monotonic() + (goal.timeout_s or self.get_parameter("timeout_s").value)
            ranked, stats = run_pipeline(pts, normals, self.generator, self.filters,
                                         self.ranker, goal.max_candidates or 20, deadline)
            if goal_handle.is_cancel_requested:
                goal_handle.canceled()
                return result
            result.success = bool(ranked)
            result.candidates = [self._to_msg(g, base) for g in ranked]
            result.funnel_stages = list(stats.keys())
            result.funnel_counts = [int(v) for v in stats.values()]
            result.message = "ok" if ranked else "no feasible grasp"
            goal_handle.succeed()
        except Exception as e:                       # report; never leave the client hanging
            result.success, result.message = False, f"{type(e).__name__}: {e}"
            goal_handle.abort()
        return result

    def _to_msg(self, g, frame):
        m = GraspCandidate()
        m.header.frame_id, m.header.stamp = frame, self.get_clock().now().to_msg()
        m.pose, m.width, m.score = matrix_to_pose(g.T), float(g.width), float(g.score)
        m.score_metric, m.source = "backend_confidence", g.source
        return m

def main():
    rclpy.init()
    node = GraspPlannerNode()
    ex = MultiThreadedExecutor(num_threads=4)
    ex.add_node(node)
    ex.spin()
```

Use `SensorDataQoS` (best-effort) for subscriptions to camera clouds. If the planner subscribes to a live topic instead of receiving the cloud in the goal, set `use_sim_time` consistently when running in simulation. TF lookups may fail if timestamps drift, so use a small timeout or a latest-available fallback.

---

### Motion Planning Handoff

#### Mapping to the MoveIt `Grasp` Message

Some tooling consumes `moveit_msgs/Grasp` directly, mainly MoveIt 1 deployments or third-party tools [version-dependent]. The mapping from the internal convention:

```python
from moveit_msgs.msg import Grasp, GripperTranslation
from trajectory_msgs.msg import JointTrajectory, JointTrajectoryPoint
from builtin_interfaces.msg import Duration
from geometry_msgs.msg import Vector3Stamped, PoseStamped

def _posture(joints, width):
    traj = JointTrajectory(joint_names=list(joints))
    pt = JointTrajectoryPoint(positions=[width / 2.0] * len(joints),   # per-finger travel (hardware-specific)
                              time_from_start=Duration(sec=1))
    traj.points = [pt]
    return traj

def to_moveit_grasp(c, gid, finger_joints, base_frame, tcp_frame,
                    pre_d=0.10, lift=0.12, open_w=0.08, squeeze=0.004):
    g = Grasp()
    g.id = gid
    g.grasp_pose = PoseStamped(header=c.header, pose=c.pose)
    g.grasp_quality = float(c.score)
    g.pre_grasp_posture = _posture(finger_joints, open_w)
    g.grasp_posture = _posture(finger_joints, max(c.width - squeeze, 0.0))  # close slightly past contact
    g.pre_grasp_approach = GripperTranslation()
    g.pre_grasp_approach.direction = Vector3Stamped()
    g.pre_grasp_approach.direction.header.frame_id = tcp_frame
    g.pre_grasp_approach.direction.vector.z = 1.0         # approach along TCP +z
    g.pre_grasp_approach.desired_distance = pre_d
    g.pre_grasp_approach.min_distance = 0.5 * pre_d
    g.post_grasp_retreat = GripperTranslation()
    g.post_grasp_retreat.direction = Vector3Stamped()
    g.post_grasp_retreat.direction.header.frame_id = base_frame
    g.post_grasp_retreat.direction.vector.z = 1.0         # lift along base +z
    g.post_grasp_retreat.desired_distance = lift
    g.post_grasp_retreat.min_distance = 0.5 * lift
    return g
```

The finger-joint mapping depends on the hardware. For example, a gripper with two prismatic fingers commands `width/2` per finger, while a linkage gripper uses a single joint with a nonlinear width-to-angle map. Check the driver documentation.

#### MoveIt Task Constructor Pick with External Candidates

MTC composes a pick as a serial container: open hand, connect to pre-grasp, approach, IK on the candidate poses, allow hand-object collisions, close, attach, lift. The stage names and signatures below follow the common tutorial structure but vary across MTC releases [Unverified against a specific release]. Check the installed headers.

```cpp
#include <moveit/task_constructor/task.h>
#include <moveit/task_constructor/stages.h>
#include <moveit/task_constructor/solvers.h>
namespace mtc = moveit::task_constructor;

mtc::Task buildPick(const rclcpp::Node::SharedPtr& node, const std::string& object_id,
                    const std::vector<geometry_msgs::msg::PoseStamped>& ranked_poses)
{
  mtc::Task task;
  task.stages()->setName("pick_external_grasps");
  task.loadRobotModel(node);
  const std::string arm = "arm", hand = "hand", hand_frame = "tcp_link";
  task.setProperty("group", arm);
  task.setProperty("eef", hand);
  task.setProperty("ik_frame", hand_frame);

  auto sampling = std::make_shared<mtc::solvers::PipelinePlanner>(node);
  auto interp   = std::make_shared<mtc::solvers::JointInterpolationPlanner>();
  auto cartesian = std::make_shared<mtc::solvers::CartesianPath>();
  cartesian->setStepSize(0.01);

  mtc::Stage* current = nullptr;
  { auto s = std::make_unique<mtc::stages::CurrentState>("current");
    current = s.get(); task.add(std::move(s)); }
  { auto s = std::make_unique<mtc::stages::MoveTo>("open hand", interp);
    s->setGroup(hand); s->setGoal("open"); task.add(std::move(s)); }
  { auto s = std::make_unique<mtc::stages::Connect>("move to pre-grasp",
        mtc::stages::Connect::GroupPlannerVector{{arm, sampling}});
    s->setTimeout(5.0); s->properties().configureInitFrom(mtc::Stage::PARENT);
    task.add(std::move(s)); }

  auto pick = std::make_unique<mtc::SerialContainer>("pick object");
  task.properties().exposeTo(pick->properties(), {"eef", "group", "ik_frame"});
  pick->properties().configureInitFrom(mtc::Stage::PARENT, {"eef", "group", "ik_frame"});

  { auto s = std::make_unique<mtc::stages::MoveRelative>("approach", cartesian);
    s->properties().set("marker_ns", "approach");
    s->properties().configureInitFrom(mtc::Stage::PARENT, {"group"});
    s->setMinMaxDistance(0.05, 0.15);
    s->setIKFrame(hand_frame);
    geometry_msgs::msg::Vector3Stamped v; v.header.frame_id = hand_frame; v.vector.z = 1.0;
    s->setDirection(v); pick->insert(std::move(s)); }

  { // external candidates, best first, wrapped by IK
    auto gen = std::make_unique<mtc::stages::FixedCartesianPoses>("external candidates");
    for (const auto& p : ranked_poses) gen->addPose(p);
    gen->setMonitoredStage(current);
    auto ik = std::make_unique<mtc::stages::ComputeIK>("grasp IK", std::move(gen));
    ik->setMaxIKSolutions(8);
    ik->setMinSolutionDistance(1.0);
    ik->setIKFrame(hand_frame);
    ik->properties().configureInitFrom(mtc::Stage::PARENT, {"eef", "group"});
    ik->properties().configureInitFrom(mtc::Stage::INTERFACE, {"target_pose"});
    pick->insert(std::move(ik)); }

  { auto s = std::make_unique<mtc::stages::ModifyPlanningScene>("allow hand-object collision");
    s->allowCollisions(object_id,
        task.getRobotModel()->getJointModelGroup(hand)->getLinkModelNamesWithCollisionGeometry(), true);
    pick->insert(std::move(s)); }
  { auto s = std::make_unique<mtc::stages::MoveTo>("close hand", interp);
    s->setGroup(hand); s->setGoal("close"); pick->insert(std::move(s)); }
  { auto s = std::make_unique<mtc::stages::ModifyPlanningScene>("attach object");
    s->attachObject(object_id, hand_frame); pick->insert(std::move(s)); }
  { auto s = std::make_unique<mtc::stages::MoveRelative>("lift", cartesian);
    s->properties().configureInitFrom(mtc::Stage::PARENT, {"group"});
    s->setMinMaxDistance(0.10, 0.25); s->setIKFrame(hand_frame);
    geometry_msgs::msg::Vector3Stamped v; v.header.frame_id = "base_link"; v.vector.z = 1.0;
    s->setDirection(v); pick->insert(std::move(s)); }

  task.add(std::move(pick));
  return task;
}

// Usage: task.init(); if (task.plan(5)) task.execute(*task.solutions().front());
```

Handoff rules:

- The planning-scene object (mesh, primitive, or octomap region) must match what the grasp planner assumed. Otherwise the planner chooses a grasp the scene believes is in collision.
- Allow collisions between hand links and the target object only at the grasp stage, and re-enable them after placement or release.
- Keep the candidate ordering. MTC solution cost ranking may reorder, so decide whether score or path cost has priority.

---

### Execution, Verification, and Recovery

#### Recovery State Machine

```mermaid
stateDiagram-v2
    [*] --> Perceive
    Perceive --> Plan: cloud ok
    Perceive --> Perceive: empty or stale cloud
    Plan --> Execute: candidate found
    Plan --> Recover: no feasible candidate
    Execute --> Verify: gripper closed and lifted
    Execute --> Recover: motion or IK failure
    Verify --> [*]: object held
    Verify --> Recover: empty grasp or slip
    Recover --> Perceive: retry budget left
    Recover --> [*]: budget exhausted and escalate
```

#### Grasp Verification

After closing, compare the measured gripper width to the planned contact width. Check again after lifting to catch slip.

```python
def verify_grasp(width_meas, width_expected, *, empty_thresh=0.004, tol=0.006):
    if width_meas <= empty_thresh:
        return False, "empty_grasp"           # fingers closed on nothing
    if abs(width_meas - width_expected) > tol:
        return False, f"width_mismatch(meas={width_meas:.3f}, exp={width_expected:.3f})"
    return True, "ok"
```

For suction, replace width with a vacuum-pressure threshold and a pressure-drop check after lift. For multi-finger hands, check contact or tactile signals and joint-effort profiles. Thresholds depend on the gripper, so tune on the target hardware. Gripper commands typically go through a driver action, such as `control_msgs/GripperCommand` or a vendor-specific grasp action [vendor-dependent].

#### Orchestration with a Behavior Tree

```xml
<root BTCPP_format="4">
  <BehaviorTree ID="PickObject">
    <Sequence>
      <CapturePointCloud cloud="{cloud}"/>
      <RetryUntilSuccessful num_attempts="3">
        <Sequence>
          <PlanGrasp cloud="{cloud}" candidates="{candidates}"/>
          <ExecutePick candidates="{candidates}" executed_width="{width}"/>
          <VerifyGrasp width="{width}"/>
        </Sequence>
      </RetryUntilSuccessful>
      <PlaceObject/>
    </Sequence>
  </BehaviorTree>
</root>
```

Design recovery in tiers:

1. Try the next ranked candidate (cheap, no new sensing).
2. Re-perceive, because a failed grasp may have disturbed the scene.
3. Reposition the object or change viewpoint (push, shake, move camera).
4. Escalate to an operator after the retry budget is exhausted.

---

### Testing and Benchmarking

#### Unit Tests for the Core

Test geometric invariants rather than exact outputs, since sampling is stochastic.

```python
import numpy as np

def make_cylinder(r=0.03, h=0.10, n=4000, seed=1):
    rng = np.random.default_rng(seed)
    th, z = rng.uniform(0, 2 * np.pi, n), rng.uniform(0, h, n)
    pts = np.stack([r * np.cos(th), r * np.sin(th), z], axis=1)
    nrm = np.stack([np.cos(th), np.sin(th), np.zeros(n)], axis=1)   # outward normals
    return pts, nrm

def test_antipodal_cylinder_invariants():
    pts, nrm = make_cylinder()
    grasps = sample_antipodal(pts, nrm, n_seeds=100)
    assert grasps
    for g in grasps:
        R = g.T[:3, :3]
        assert np.allclose(R.T @ R, np.eye(3), atol=1e-6)      # orthonormal
        assert np.isclose(np.linalg.det(R), 1.0, atol=1e-6)    # right-handed
        assert abs(R[:, 1] @ R[:, 2]) < 1e-6                   # approach perpendicular to closing axis
        assert 0.05 <= g.width <= 0.07                          # near the 0.06 m diameter

def test_frame_adapter_is_proper_rotation():
    assert np.isclose(np.linalg.det(R_D_TCP), 1.0)
    assert np.allclose(R_D_TCP.T @ R_D_TCP, np.eye(3))
```

Other test layers:

- **Contract tests:** serialize a recorded `PlanGrasp` goal and assert the result schema (frames set, scores in $[0,1]$, finite poses).
- **Frame-convention tests:** place a known object in simulation with a hand-computed expected grasp pose and assert the transform chain reproduces it.
- **Integration tests:** `launch_testing` to bring up the planner, a mock `/compute_ik` server, and a fake gripper action server.
- **Simulation regression:** replay fixed scenes in Gazebo, MuJoCo, or Isaac Sim and track success rate. Sim results depend on contact parameters and may not transfer to hardware.
- **Hardware-in-the-loop:** a fixed object set and placement protocol, with logged outcomes.

#### Metrics

| Metric | Definition |
| --- | --- |
| Grasp success rate (GSR) | successful lifts / attempts |
| Planning success rate | scenes yielding at least one feasible candidate / scenes |
| Funnel retention | candidates surviving each stage / generated |
| Time to first feasible grasp | action latency distribution (p50/p95) |
| Pick cycle time | perceive to verified lift |

Report GSR with a confidence interval. The Wilson score interval for $n$ trials, observed rate $\hat p$, and $z=1.96$ (95%) is

$$\frac{\hat p+\frac{z^2}{2n}\ \pm\ z\sqrt{\frac{\hat p(1-\hat p)}{n}+\frac{z^2}{4n^2}}}{1+\frac{z^2}{n}}$$

For 47 successes in 50 attempts ($\hat p=0.94$), the interval is roughly 0.84 to 0.98, which shows why small trial counts cannot separate close configurations. For public benchmarking of learned detectors, GraspNet-1Billion with its evaluation API is a common reference [verify the current protocol].

---

### Observability

- **Funnel logging:** record counts after every stage, as in the result message above. A sudden drop at the finger-collision stage usually means a calibration or normal-orientation issue. A drop at the IK stage points to workspace placement or the wrong IK link.
- **Visualization:** publish candidates as `visualization_msgs/MarkerArray` arrows or gripper meshes in RViz, colored by calibrated score. Publish the filtered and rejected sets on separate topics to see why candidates died.
- **Recording:** `ros2 bag record` the cloud, TF, candidates, selected grasp, and gripper feedback for every attempt, indexed by attempt id.
- **Outcome dataset:** persist `(scene id, backend version, candidate, score, plan result, execution result, verification reason)` per attempt. This feeds score calibration and regression analysis.

---

### Deployment, Performance, and Safety

#### Latency Budget

Illustrative orders of magnitude only [Inference]. Measure on target hardware.

| Stage | Typical range | Main levers |
| --- | --- | --- |
| Perception and preprocessing | tens to low hundreds of ms | Crop early, downsample, GPU segmentation |
| Candidate generation | 10 ms to a few hundred ms | Batch inference, limit seeds |
| Collision pre-filter | under 10 ms vectorized | NumPy or C++ vectorization |
| IK filtering | tens of ms to seconds | Top-$K$ only, concurrent calls, in-process IK |
| Motion planning | 100 ms to a few seconds | Cartesian approaches, planner choice |
| Execution | seconds | Velocity scaling, shorter approach distances |

Total cycle time is the sum of these. Overlap them where possible, for example by planning the next grasp while the previous object is being placed.

#### Deployment Practices

- Run GPU inference in a pinned container or process with fixed framework and CUDA versions. Export to an optimized runtime (for example ONNX/TensorRT) only after verifying that outputs stay within tolerance [version-dependent].
- Use lifecycle nodes so model loading, warmup, and failure states are explicit.
- Set deadlines at every layer (action timeout, per-IK timeout, planner timeout) so a stuck component cannot stall the cell.
- Keep calibration files under version control and tied to a camera serial and mount. Recalibrate after any mechanical change.
- Check licenses of weights, datasets, and SDKs before commercial deployment.

#### Safety

- Enforce joint, velocity, and force limits in the controller and driver layers, not only in planning.
- Plan approach and retreat motions at reduced speed near the workspace and objects.
- Treat the planning scene as a safety-relevant model. A stale scene produces collisions.
- Collaborative or fenced cells need a formal risk assessment against the applicable standards (for example ISO 10218 and ISO/TS 15066 for collaborative operation). Software verification alone does not substitute for it.

---

### Common Failure Modes

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| Gripper approaches from the wrong side or rotated 90° | Hand-frame convention mismatch between detector and TCP | Adapter transform plus a frame-convention regression test |
| Consistent offset of 1 to 2 cm | Hand-eye calibration error or wrong TCP offset | Recalibrate; verify `tcp_link`; check with a calibration target |
| Many IK-feasible grasps but planning fails | Collision with unmodeled objects, or ACM misconfigured | Sync the scene with perception; test planning on the top candidates early |
| Fingers hit the object during approach | Pre-grasp opening too tight for the error budget | Increase clearance; add wrist-camera refinement |
| High score, frequent empty grasps | Uncalibrated or out-of-distribution scores | Log outcomes and calibrate; retrain or add geometric checks |
| Planner latency spikes | Sequential IK service calls on many candidates | Pre-rank, top-$K$ limit, concurrent calls, in-process IK |
| Antipodal sampler returns few grasps | Single-view cloud lacks opposing surfaces, or inconsistent normal orientation | Multi-view fusion, shape completion, fix normal orientation |
| Object slips after lift | Insufficient force or contact area; fast acceleration | Lift verification, lower lift acceleration, adjust grasp depth and force |
| Intermittent TF extrapolation errors | Clock or timestamp mismatch, mixed sim/wall time | Consistent `use_sim_time`; use a small lookup timeout |

---

**Example**

A bin-picking cell uses a wrist-mounted RGB-D camera, a 6-axis arm planned with MoveIt 2, and a parallel-jaw gripper. The launch file starts the planner with the parameter file above.

```python
# launch/grasp_planner.launch.py
import os
from ament_index_python.packages import get_package_share_directory
from launch import LaunchDescription
from launch_ros.actions import Node

def generate_launch_description():
    cfg = os.path.join(get_package_share_directory("grasp_planner"), "config", "grasp_planner.yaml")
    return LaunchDescription([
        Node(package="grasp_planner", executable="grasp_planner_node", name="grasp_planner",
             parameters=[cfg, {"use_sim_time": False}], output="screen"),
    ])
```

The orchestrator captures a cloud, sends a `PlanGrasp` goal, passes the ranked poses to the MTC pick task, executes, and verifies.

**Output**

The log below is illustrative, not measured.



```
[grasp_planner]: goal accepted: max_candidates=20 timeout=1.50s
[grasp_planner]: cloud: 48213 pts in base_link -> 9120 after crop+voxel(3mm)
[grasp_planner]: funnel generated=2400 workspace=1712 finger_collision=1105 ik=212 ranked=20
[grasp_planner]: best: score=0.81 width=0.041 source=antipodal_sampler
[pick_executor]: attempt 1/3 plan=0.42s exec=3.8s
[pick_executor]: verify after close: width_meas=0.040 width_exp=0.041 -> ok
[pick_executor]: verify after lift: width_meas=0.040 -> ok
```

---

**Conclusion**

Reliable grasping comes from treating grasp planning as an integrated system. Standardize the grasp representation and frame conventions, keep the planning core testable and separate from ROS, filter candidates in cost order with funnel visibility, hand off to motion planning with a consistent planning scene, and verify every grasp with a bounded recovery loop. Error budgets, calibrated scores, and logged outcomes turn tuning from guesswork into measurement. Exact APIs, message definitions, and defaults vary across ROS 2 distributions, MoveIt and MTC versions, and gripper drivers, so confirm them against the installed versions.

**Related Topics**

- Hand-eye calibration and calibration drift monitoring
- Shape completion and multi-view fusion for partial point clouds
- 6-DoF object pose estimation for known-object grasping
- Task-oriented and semantic grasping
- Suction and vacuum grasp planning
- Dexterous multi-finger grasping and eigengrasps
- Clutter handling: push-grasp synergy and collision-aware bin picking
- Visual servoing and closed-loop grasp refinement
- Tactile sensing and in-hand slip detection
- Grasp quality learning from real-world outcome data
- Behavior trees and robot task orchestration
- Simulation-to-real transfer for grasp validation
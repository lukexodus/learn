## Model-Based versus Data-Driven Grasp Planning


### Introduction and Problem Formulation

**Grasp planning** is the problem of choosing where and how an end-effector (gripper, suction cup, or multi-fingered hand) should contact an object so the object can be lifted and held against disturbances such as gravity, inertial loads, and contact slip. A grasp is commonly parameterized as:

$$g = (T, q), \quad T \in SE(3), \; q \in \mathbb{R}^{d}$$

where $T$ is the end-effector pose in a reference frame and $q$ is the gripper configuration (for a parallel-jaw gripper, the jaw width; for a hand, the joint angles).

Two paradigms dominate modern practice:

- **Model-based planning** assumes explicit knowledge of object geometry, pose, and physical parameters (friction, mass, center of mass). It evaluates candidate grasps with mechanics, such as force-closure analysis or physics simulation.
- **Data-driven planning** learns a mapping from sensor observations (depth images, point clouds, RGB-D, tactile signals) to grasps or grasp-quality scores. It learns from datasets or robot experience and needs no object model at test time.

Both paradigms can be written as the same optimization with different sources of the quality function. Model-based:

$$g^{*} = \arg\max_{g \in \mathcal{G}_{\text{feasible}}} Q(g;\, \mathcal{O}, \theta)$$

where $\mathcal{O}$ is a known object model, $\theta$ are physical parameters, and $Q$ is an analytic or simulated quality metric. Data-driven:

$$g^{*} = \arg\max_{g \in \mathcal{G}_{\text{feasible}}} Q_{\phi}(g;\, o)$$

where $o$ is an observation (for example, a depth image) and $Q_{\phi}$ is a learned function with parameters $\phi$. It is trained to approximate the expected grasp success $\mathbb{E}[S \mid g, o]$ over a distribution of objects, poses, and sensor noise.

**Key Points**

- Model-based methods trade perception burden (they need an object model and pose) for interpretability and physical guarantees.
- Data-driven methods trade guarantees for generalization to unseen objects and clutter.
- Real systems frequently combine both: learned proposals, analytic or simulated scoring, and geometric filtering.
- Reported results for both families depend strongly on gripper, objects, sensor, and calibration. Behavior may vary across setups.

### Grasp Mechanics Refresher

Model-based planning rests on a small set of contact-mechanics concepts. They are summarized here so the section is self-contained.

#### Friction Cone and Contact Models

A **point contact with friction** can apply any force inside the Coulomb friction cone:

$$FC = \{ f \in \mathbb{R}^3 : f_n \ge 0, \; \|f_t\| \le \mu f_n \}$$

where $f_n$ is the component along the inward contact normal, $f_t$ is the tangential component, and $\mu$ is the friction coefficient. A **soft-finger contact** adds a torsional friction moment about the normal, which matters for suction and compliant pads. In practice the cone is linearized into a pyramid with $m$ edge vectors (commonly 4 to 8).

#### Grasp Map and Wrench Space

A contact force $f_i$ at contact point $p_i$ produces a **wrench** (a 6D force-torque vector) about the object's reference point $c$:

$$w_i = G_i f_i, \qquad G_i = \begin{bmatrix} I_3 \\ [r_i]_{\times} \end{bmatrix}, \qquad r_i = p_i - c$$

where $[r_i]_{\times}$ is the skew-symmetric cross-product matrix. The **grasp wrench space (GWS)** is the set of all wrenches the contacts can apply under a bound on contact force magnitude.

#### Force Closure and the Ferrari-Canny Metric

A grasp has **force closure** if the contacts can resist any external wrench, that is, the origin lies strictly inside the GWS. The **Ferrari-Canny epsilon metric** quantifies how robust the closure is:

$$\epsilon = \min_{w \in \partial \mathcal{W}} \|w\|$$

where $\mathcal{W}$ is the convex hull of the primitive wrenches and $\partial\mathcal{W}$ is its boundary. Geometrically, $\epsilon$ is the radius of the largest origin-centered ball that fits inside the GWS. Forces bounded in total normal magnitude (an $L_1$ bound) give a convex hull of the union of primitive wrenches. Forces bounded per contact (an $L_\infty$ bound) give a Minkowski sum. Torques are typically divided by a characteristic length so force and torque components are commensurate.

#### Antipodal Grasps

For a two-contact parallel-jaw grasp, force closure (for planar/antipodal reasoning) holds when the line joining the two contacts lies inside both friction cones. Equivalently, the angle between that line and each inward normal is at most $\arctan(\mu)$. This is the geometric test behind most parallel-jaw grasp samplers.

**Key Points**

- Force closure is a binary property, and $\epsilon$ is a continuous robustness score.
- Two point contacts with friction cannot resist torque about the line joining them, so full 6D closure fails unless torsional (soft-finger) friction is modeled.
- Quality metrics assume known geometry, friction, and center of mass. Errors in any of these erode the guarantee.

### Model-Based Grasp Planning

#### Required Inputs

- A 3D object model (CAD mesh, scanned mesh, or primitive fit).
- The object's 6D pose in the robot frame (from pose estimation, fiducials, or fixtures).
- Physical parameters: friction coefficients, mass, and center of mass.
- A gripper model covering finger geometry, maximum opening, kinematics, and force limits.

#### Pipeline

1. **Pose estimation**: register the model to sensor data (ICP, feature-based, or learned 6D pose estimators).
2. **Grasp sampling**: generate candidates on the mesh, such as antipodal pairs, surface-normal-aligned suction points, or hand pre-shapes.
3. **Quality evaluation**: compute force closure, the Ferrari-Canny $\epsilon$, or a simulated hold test.
4. **Feasibility filtering**: reject candidates that collide with the environment or table, or lack an inverse-kinematics solution.
5. **Ranking and execution**: pick the highest-scoring feasible grasp and hand it to a motion planner.

Steps 1 to 3 can often be done offline for each known object. The result is a **grasp database** that is looked up and transformed by the estimated pose at run time.

#### Main Techniques

- **Analytic force-closure synthesis**: searches for contact points satisfying force-closure conditions, or for independent contact regions (areas where each finger may land independently while preserving closure).
- **Simulation-based evaluation**: tools such as GraspIt! (a grasp simulator and planner for hands) evaluate grasps in rigid-body physics. Physics engines such as MuJoCo, PyBullet, and Isaac Sim serve the same role for shake-test or lift-test labeling.
- **Optimization-based synthesis**: poses grasp generation as constrained optimization over hand pose and joint angles. Differentiable force-closure estimators enable gradient-based synthesis for dexterous hands.
- **Eigengrasp / synergy subspaces**: reduce the search space of multi-fingered hands to a few low-dimensional posture subspaces.
- **Robust (uncertainty-aware) metrics**: sample pose, friction, and center-of-mass perturbations $\xi$ and compute an expected or probabilistic quality:

$$Q_{\text{robust}}(g) = \mathbb{E}_{\xi}\left[ \mathbb{1}\{\text{force closure}(g;\xi)\} \right]$$

Dex-Net 1.0-style pipelines used this kind of Monte Carlo robustness to rank grasps.

#### Example

The following Python code computes an $L_1$-style Ferrari-Canny epsilon from linearized friction cones and provides an antipodal test and a mesh-based antipodal sampler. Library behavior (especially `trimesh` ray-intersection backends and `scipy` Qhull error types) may vary by version.

```python
import numpy as np
import trimesh
from scipy.spatial import ConvexHull

def tangent_basis(n):
    n = n / np.linalg.norm(n)
    a = np.array([1.0, 0, 0]) if abs(n[0]) < 0.9 else np.array([0, 1.0, 0])
    t1 = np.cross(n, a); t1 /= np.linalg.norm(t1)
    t2 = np.cross(n, t1)
    return t1, t2

def friction_cone_edges(n_in, mu, m=8):
    """Edge forces with unit normal component; n_in is the INWARD unit normal."""
    n_in = n_in / np.linalg.norm(n_in)
    t1, t2 = tangent_basis(n_in)
    edges = []
    for k in range(m):
        th = 2 * np.pi * k / m
        edges.append(n_in + mu * (np.cos(th) * t1 + np.sin(th) * t2))
    return np.array(edges)

def primitive_wrenches(points, inward_normals, mu, com, char_len, m=8):
    W = []
    for p, n in zip(points, inward_normals):
        for f in friction_cone_edges(n, mu, m):
            tau = np.cross(p - com, f) / char_len   # normalize torque by length
            W.append(np.hstack([f, tau]))
    return np.array(W)

def ferrari_canny_epsilon(W):
    """Radius of the largest origin-centered ball inside conv(W); 0 if no closure."""
    try:
        hull = ConvexHull(W)          # fails if W does not span 6D
    except Exception:
        return 0.0
    offsets = hull.equations[:, -1]   # interior satisfies n.x + offset <= 0
    if np.any(offsets > -1e-9):       # origin on/outside the hull
        return 0.0
    return float(np.min(-offsets))

def is_antipodal(p1, n1_in, p2, n2_in, mu):
    d = p2 - p1
    d = d / np.linalg.norm(d)
    half = np.arctan(mu)
    a1 = np.arccos(np.clip(np.dot(d, n1_in), -1, 1))
    a2 = np.arccos(np.clip(np.dot(-d, n2_in), -1, 1))
    return a1 <= half and a2 <= half

def sample_antipodal_grasps(mesh, n_samples, mu, max_width, seed=0):
    rng = np.random.default_rng(seed)
    pts, face_idx = trimesh.sample.sample_surface(mesh, n_samples)
    half_angle = np.arctan(mu)
    grasps = []
    for p1, f in zip(pts, face_idx):
        n1 = -mesh.face_normals[f]                       # inward normal
        t1, t2 = tangent_basis(n1)
        alpha = rng.uniform(0, half_angle)               # direction inside the cone
        phi = rng.uniform(0, 2 * np.pi)
        d = np.cos(alpha) * n1 + np.sin(alpha) * (np.cos(phi) * t1 + np.sin(phi) * t2)
        loc, _, tri = mesh.ray.intersects_location([p1 + 1e-5 * d], [d])
        if len(loc) == 0:
            continue
        p2 = loc[0]
        w = np.linalg.norm(p2 - p1)
        if w < 1e-4 or w > max_width:
            continue
        n2 = -mesh.face_normals[tri[0]]
        if is_antipodal(p1, n1, p2, n2, mu):
            grasps.append((p1, n1, p2, n2, w))
    return grasps

def grasp_pose(p1, p2, rng):
    """4x4 gripper pose: x = closing axis, z = approach axis (random, orthogonal to x)."""
    x = (p2 - p1) / np.linalg.norm(p2 - p1)
    a0 = rng.normal(size=3)
    z = a0 - np.dot(a0, x) * x; z /= np.linalg.norm(z)
    y = np.cross(z, x)
    T = np.eye(4)
    T[:3, :3] = np.column_stack([x, y, z])
    T[:3, 3] = 0.5 * (p1 + p2)
    return T

# --- Demonstration on a sphere (radius 30 mm), mu = 0.5 ---
mu, r = 0.5, 0.03
com = np.zeros(3)

pts2 = np.array([[r, 0, 0], [-r, 0, 0]])
nrm2 = np.array([[-1.0, 0, 0], [1.0, 0, 0]])            # inward normals
print("two contacts :", ferrari_canny_epsilon(primitive_wrenches(pts2, nrm2, mu, com, r)))

ang = np.deg2rad([0, 120, 240])
pts3 = r * np.stack([np.cos(ang), np.sin(ang), np.zeros(3)], axis=1)
nrm3 = -pts3 / r
print("three contacts:", ferrari_canny_epsilon(primitive_wrenches(pts3, nrm3, mu, com, r)))
```

**Output**

```text
two contacts : 0.0
three contacts: a small positive value (exact number depends on mu, cone discretization m, and char_len)
```

The two-contact grasp returns $0$ because point contacts cannot resist torque about the line joining them, so the wrench set is rank-deficient. The three-contact grasp on the equator yields a positive $\epsilon$, which indicates force closure.

#### Strengths

- Interpretable: a rejected grasp can be explained by a violated friction cone or a collision.
- Needs no training data, and adapting to a new gripper mostly means changing the gripper model.
- Offline computation moves the expensive work out of the run-time loop.
- Gives explicit, tunable physical margins such as $\epsilon$, friction assumptions, and required clearance.

#### Limitations

- Needs a model and a pose for every object, which is impractical for unstructured bins or unknown objects.
- Sensitive to pose error, friction misestimate, and unmodeled compliance. Force-closure guarantees hold only under the model's assumptions.
- Rigid-body contact models poorly capture deformable, soft, or articulated objects and compliant grippers.
- Large grasp sets over complex meshes or high-DoF hands make the search costly.

### Data-Driven Grasp Planning

#### Core Idea

Instead of hand-deriving a quality function, the system learns one from data. At run time it consumes raw sensor data, so there is no CAD model or explicit pose estimate. Because the network sees the observation directly, it can generalize to novel shapes that resemble its training distribution.

#### Sources of Training Data

| Source | Description | Representative examples |
| --- | --- | --- |
| Real robot trial-and-error | Self-supervised success/failure labels from physical attempts | Large-scale self-supervised grasping studies (tens to hundreds of thousands of attempts); QT-Opt |
| Synthetic with analytic labels | Simulated depth images labeled with analytic robust metrics | Dex-Net 2.0 (millions of synthetic point clouds paired with grasps and robust quality labels) |
| Synthetic with physics labels | Grasps labeled by simulated lift/shake tests | ACRONYM (millions of simulated parallel-jaw grasps over thousands of objects) |
| Annotated real scenes | Real RGB-D cluttered scenes with dense grasp annotation | GraspNet-1Billion (on the order of a billion annotated grasp poses) |
| Human annotation | Hand-labeled grasp rectangles | Cornell Grasping Dataset (small, planar) |
| Dexterous-hand synthesis | Optimization-generated multi-finger grasps | DexGraspNet (over a million grasps for a simulated multi-finger hand) |

Dataset sizes above are approximate and recalled from publications. Verify against the original release before citing specific figures.

#### Output Representations

1. **Planar grasp rectangles or maps**: predict $(x, y, \theta, w)$ in the image plane for top-down grasps.
   - Rectangle regression from RGB-D images.
   - Pixel-wise maps (GG-CNN style) output per-pixel quality, angle, and width. The angle is encoded as $(\cos 2\theta, \sin 2\theta)$ because a parallel-jaw grasp at $\theta$ and $\theta + \pi$ is physically identical.
2. **Sample-and-score**: generate candidate grasps with a heuristic sampler, then score each candidate with a learned quality network. Grasp Quality CNN (GQ-CNN) scores candidates from depth-image crops aligned to the grasp axis. Grasp Pose Detection (GPD) scores candidate grasps from local point-cloud volume representations.
3. **Generative 6-DoF proposals**: sample grasps directly from a learned distribution. 6-DOF GraspNet uses a variational autoencoder sampler, a learned evaluator, and gradient refinement. More recent work uses diffusion models over $SE(3)$.
4. **Per-point or per-voxel prediction**: predict contact-centric grasps for every point in the cloud (Contact-GraspNet-style) or for every voxel in a fused volume (Volumetric Grasping Network, VGN, using a TSDF).
5. **Reinforcement-learning critics**: learn a value function over (image, action) pairs and optimize actions with the cross-entropy method, as in QT-Opt.
6. **Dexterous-hand generators**: predict hand pose plus joint configuration, often trained on synthesized multi-finger datasets.

#### Training Objectives

For grasp-success classification with label $y \in \{0,1\}$ and predicted probability $\hat{y}$:

$$\mathcal{L}_{\text{CE}} = -\big[\, y \log \hat{y} + (1-y)\log(1-\hat{y}) \,\big]$$

For a generative sampler based on a variational autoencoder, the evidence lower bound is:

$$\mathcal{L}_{\text{VAE}} = \mathbb{E}_{q(z|g,o)}\big[\log p(g|z,o)\big] - \beta\, D_{KL}\big(q(z|g,o)\,\|\,p(z)\big)$$

For pixel-wise map networks, regression losses (for example, smooth L1) are applied to the quality, angle-encoding, and width maps.

#### Run-Time Inference with Cross-Entropy Method Refinement

A common inference loop for sample-and-score methods is:

1. Sample $N$ candidate grasps from a heuristic (for example, antipodal edges in the depth image).
2. Score all candidates with $Q_\phi$.
3. Fit a Gaussian mixture to the top-$k$ candidates.
4. Resample $N$ candidates from that mixture and repeat for a few iterations.
5. Return the highest-scoring feasible grasp.

#### Example

A compact pixel-wise grasp network in the GG-CNN style (PyTorch) and a decoder that turns its output into a 3D grasp position. This is a simplified teaching model, not a tuned reference implementation.

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F

class TinyGGCNN(nn.Module):
    """Input: (B,1,300,300) depth. Output: quality, cos2t, sin2t, width maps (B,1,300,300)."""
    def __init__(self):
        super().__init__()
        self.enc1 = nn.Conv2d(1, 32, 9, stride=3, padding=3)    # 300 -> 100
        self.enc2 = nn.Conv2d(32, 16, 5, stride=2, padding=2)   # 100 -> 50
        self.enc3 = nn.Conv2d(16, 8, 3, stride=2, padding=1)    # 50 -> 25
        self.dec1 = nn.ConvTranspose2d(8, 8, 3, stride=2, padding=1, output_padding=1)    # 25 -> 50
        self.dec2 = nn.ConvTranspose2d(8, 16, 5, stride=2, padding=2, output_padding=1)   # 50 -> 100
        self.dec3 = nn.ConvTranspose2d(16, 32, 9, stride=3, padding=3)                    # 100 -> 300
        self.q = nn.Conv2d(32, 1, 1)
        self.cos = nn.Conv2d(32, 1, 1)
        self.sin = nn.Conv2d(32, 1, 1)
        self.wid = nn.Conv2d(32, 1, 1)

    def forward(self, x):
        x = F.relu(self.enc1(x)); x = F.relu(self.enc2(x)); x = F.relu(self.enc3(x))
        x = F.relu(self.dec1(x)); x = F.relu(self.dec2(x)); x = F.relu(self.dec3(x))
        return (torch.sigmoid(self.q(x)),   # grasp quality in [0,1]
                torch.tanh(self.cos(x)),    # cos(2*theta)
                torch.tanh(self.sin(x)),    # sin(2*theta)
                torch.sigmoid(self.wid(x))) # normalized jaw width

def grasp_loss(pred, target):
    return sum(F.smooth_l1_loss(p, t) for p, t in zip(pred, target))

def decode_grasp(q, cos2, sin2, width, depth, fx, fy, cx, cy, max_width_m):
    """numpy maps (H,W) -> camera-frame grasp position, in-plane angle, jaw width (m)."""
    v, u = np.unravel_index(np.argmax(q), q.shape)
    theta = 0.5 * np.arctan2(sin2[v, u], cos2[v, u])   # recover angle from 2*theta encoding
    z = depth[v, u]
    X = (u - cx) * z / fx
    Y = (v - cy) * z / fy
    return np.array([X, Y, z]), theta, width[v, u] * max_width_m

net = TinyGGCNN()
out = net(torch.randn(1, 1, 300, 300))
print([o.shape for o in out])
```

**Output**

```text
[torch.Size([1, 1, 300, 300]), torch.Size([1, 1, 300, 300]),
 torch.Size([1, 1, 300, 300]), torch.Size([1, 1, 300, 300])]
```

The decoded camera-frame grasp must still be transformed into the robot base frame using hand-eye calibration, then checked for collisions and reachability before execution.

#### Sim-to-Real Transfer

When training data is simulated, the gap between synthetic and real sensor data is a principal failure source. Common mitigations include:

- Domain randomization of object shapes, textures, lighting, camera pose, and friction.
- Realistic depth-noise and dropout models (missing returns on reflective or transparent surfaces).
- Training on real-sensor data (annotated real scenes) or fine-tuning with a small real dataset.
- Rendering with physically based depth simulation, then filtering with real-scene validation.

#### Strengths

- Generalizes to novel objects without CAD models or pose estimation.
- Handles clutter and partial observability, since it reasons on the actual sensor data.
- Fast inference once trained, often tens to hundreds of milliseconds on a GPU [Inference: dependent on model size and hardware].
- Adapts to new end-effectors by retraining, including compliant grippers whose mechanics are hard to model analytically.

#### Limitations

- Requires substantial data, and labels are only as good as the labeling method (analytic labels inherit model-based assumptions).
- Performance degrades under distribution shift: new sensors, lighting, object categories, or gripper geometry.
- Sensors struggle with transparent, specular, and thin objects, which corrupts the input.
- Limited interpretability and no formal guarantee of stability for any single grasp.
- Learned proposals may not respect kinematic or collision constraints unless filtered.

### Side-by-Side Comparison

| Criterion | Model-Based | Data-Driven |
| --- | --- | --- |
| Object knowledge at run time | CAD model and 6D pose required | Observation only (depth, RGB-D, point cloud) |
| Novel objects | Poor unless a model is obtained | Good within training distribution |
| Data requirement | None (models and parameters) | Large datasets or many robot trials |
| Interpretability | High (friction cones, $\epsilon$, collisions) | Low to moderate |
| Formal guarantees | Conditional on model assumptions | Statistical only |
| Sensitivity to perception error | High (pose error breaks the plan) | Learned robustness, but failure under shift |
| Clutter handling | Needs segmentation and pose per object | Natural (reasons on the scene) |
| Compute | Heavy offline, light online (with a database) | Heavy training, moderate online inference |
| Soft or compliant hardware | Hard to model | Can be learned from data [Inference] |
| Typical failure modes | Pose error, wrong friction, unmodeled compliance | Out-of-distribution inputs, sensor artifacts, label bias |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" font-family="sans-serif" font-size="11">
<title>Model-Based vs Data-Driven Grasp Planning Pipelines (svg_diagram)</title>
<text x="380" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Pipelines Compared (svg_diagram)</text>
<text x="10" y="48" font-weight="bold" fill="currentColor">Model-based</text>
<rect x="10" y="58" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="65" y="80" text-anchor="middle" fill="currentColor">CAD model +</text>
<text x="65" y="95" text-anchor="middle" fill="currentColor">physical params</text>
<rect x="136" y="58" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="191" y="80" text-anchor="middle" fill="currentColor">6D pose</text>
<text x="191" y="95" text-anchor="middle" fill="currentColor">estimation</text>
<rect x="262" y="58" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="317" y="80" text-anchor="middle" fill="currentColor">Sample grasps</text>
<text x="317" y="95" text-anchor="middle" fill="currentColor">on mesh</text>
<rect x="388" y="58" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="443" y="80" text-anchor="middle" fill="currentColor">Score: force</text>
<text x="443" y="95" text-anchor="middle" fill="currentColor">closure, epsilon</text>
<rect x="514" y="58" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="569" y="80" text-anchor="middle" fill="currentColor">Collision + IK</text>
<text x="569" y="95" text-anchor="middle" fill="currentColor">filtering</text>
<rect x="640" y="58" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="695" y="80" text-anchor="middle" fill="currentColor">Motion plan</text>
<text x="695" y="95" text-anchor="middle" fill="currentColor">+ execute</text>
<line x1="120" y1="83" x2="134" y2="83" stroke="currentColor" marker-end="url(#arr)" />
<line x1="246" y1="83" x2="260" y2="83" stroke="currentColor" marker-end="url(#arr)" />
<line x1="372" y1="83" x2="386" y2="83" stroke="currentColor" marker-end="url(#arr)" />
<line x1="498" y1="83" x2="512" y2="83" stroke="currentColor" marker-end="url(#arr)" />
<line x1="624" y1="83" x2="638" y2="83" stroke="currentColor" marker-end="url(#arr)" />
<text x="10" y="168" font-weight="bold" fill="currentColor">Data-driven</text>
<rect x="10" y="178" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="65" y="200" text-anchor="middle" fill="currentColor">RGB-D / point</text>
<text x="65" y="215" text-anchor="middle" fill="currentColor">cloud</text>
<rect x="136" y="178" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="191" y="200" text-anchor="middle" fill="currentColor">Segment +</text>
<text x="191" y="215" text-anchor="middle" fill="currentColor">preprocess</text>
<rect x="262" y="178" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="317" y="200" text-anchor="middle" fill="currentColor">Network</text>
<text x="317" y="215" text-anchor="middle" fill="currentColor">proposes grasps</text>
<rect x="388" y="178" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="443" y="200" text-anchor="middle" fill="currentColor">Learned quality</text>
<text x="443" y="215" text-anchor="middle" fill="currentColor">score Q(g, o)</text>
<rect x="514" y="178" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="569" y="200" text-anchor="middle" fill="currentColor">Collision + IK</text>
<text x="569" y="215" text-anchor="middle" fill="currentColor">filtering</text>
<rect x="640" y="178" width="110" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="695" y="200" text-anchor="middle" fill="currentColor">Motion plan</text>
<text x="695" y="215" text-anchor="middle" fill="currentColor">+ execute</text>
<line x1="120" y1="203" x2="134" y2="203" stroke="currentColor" marker-end="url(#arr)" />
<line x1="246" y1="203" x2="260" y2="203" stroke="currentColor" marker-end="url(#arr)" />
<line x1="372" y1="203" x2="386" y2="203" stroke="currentColor" marker-end="url(#arr)" />
<line x1="498" y1="203" x2="512" y2="203" stroke="currentColor" marker-end="url(#arr)" />
<line x1="624" y1="203" x2="638" y2="203" stroke="currentColor" marker-end="url(#arr)" />
<text x="380" y="266" text-anchor="middle" fill="currentColor">Both paradigms share the same geometric filtering and motion-planning tail.</text>
</svg>

### Hybrid Approaches

Most deployed systems blend the two paradigms:

- **Learning from model-based labels**: Dex-Net 2.0 and GraspNet-1Billion label grasps with analytic force-closure metrics, then train networks to predict those labels from sensor data. The network amortizes expensive analytic computation and removes the need for a model at run time.
- **Learned perception plus model-based planning**: a learned 6D pose estimator or shape-completion network supplies the object pose or full geometry, and a classical grasp database or analytic planner selects the grasp.
- **Learned proposals plus analytic or simulated verification**: a network proposes many 6-DoF grasps, then collision checking, inverse kinematics, and optionally a physics-based refinement or re-scoring step filter them.
- **Learned residual correction**: an analytic grasp is used as a starting point, and a learned policy or tactile controller adjusts it online after contact.
- **Vision-language conditioning** [Speculation: rapidly evolving and results vary]: language or semantic constraints select task-appropriate grasp regions (for example, grasping a mug by the handle), combined with geometric grasp generators.

**Key Points**

- Hybrid systems inherit the model-based guarantees only for the parts that remain analytic. Learned components reintroduce statistical uncertainty.
- Label quality matters: a network trained on analytic labels inherits the friction and pose assumptions used to generate them.

### End-Effector-Specific Considerations

#### Parallel-Jaw Grippers

- Model-based: antipodal sampling with friction-cone checks, plus gripper-mesh collision checks.
- Data-driven: planar pixel-wise maps for top-down picking, or 6-DoF contact-based generators for cluttered scenes.
- Gripper width limits and finger thickness must enter both candidate generation and collision filtering.

#### Suction Grippers

- Quality depends on seal formation: local surface flatness, curvature, surface normal alignment with the approach axis, and cup compliance, plus wrench resistance from a suction-force model.
- Dex-Net 3.0 scored suction grasps with a compliant spring model of the cup and learned a quality network from synthetic data.
- Porous, textured, or contaminated surfaces violate seal assumptions, which favors learned estimators trained on real-world outcomes [Inference].

#### Multi-Fingered Hands

- The configuration space is high-dimensional (often 16 or more joints), so exhaustive search is impractical.
- Model-based: eigengrasp subspaces, hand pre-shape libraries, and differentiable force-closure optimization.
- Data-driven: datasets synthesized by optimization (such as DexGraspNet) train generators or conditional policies, often followed by physics-based refinement.
- Contact modeling must include finger-link collisions and joint limits.

#### Soft and Underactuated Grippers

- Compliance, passive adaptation, and large contact patches violate the rigid point-contact assumptions underlying force-closure analysis.
- Data-driven or simulation-in-the-loop (finite-element or soft-body) evaluation is often preferred [Inference], and success is frequently measured empirically.

### Method Selection

```mermaid
flowchart TD
    A["Start: grasping task"] --> B{"Object CAD models and reliable 6D pose available?"}
    B -- Yes --> C{"Need explainable or certifiable grasps?"}
    B -- No --> D{"Training data or simulator available?"}
    C -- Yes --> E["Model-based planning: analytic or simulation-scored"]
    C -- No --> F["Hybrid: model-based labels plus learned proposals"]
    D -- Yes --> G["Data-driven planning: learned grasp proposals"]
    D -- No --> H["Pretrained grasp network plus heuristics"]
    E --> I["Collision and IK filtering"]
    F --> I
    G --> I
    H --> I
    I --> J["Motion planning and execution"]
    J --> K{"Grasp succeeded?"}
    K -- No --> L["Log failure, re-perceive, re-plan"]
    K -- Yes --> M["Continue task"]
```

Practical heuristics:

- **Structured cells** (fixed part set, fixtures, known CAD): model-based with a precomputed grasp database is typically the most predictable choice.
- **Unstructured bins and mixed SKUs**: data-driven or hybrid approaches dominate because objects are unknown or change frequently.
- **Safety-critical or certifiable handling**: prefer model-based margins, or add analytic verification to learned proposals.
- **Novel or soft hardware**: data-driven with real-world fine-tuning is usually more tractable than deriving a mechanics model.

### Evaluation Metrics and Benchmarking

- **Grasp success rate**: fraction of attempts that lift and hold the object. This is the ground-truth metric, but it is sensitive to setup (objects, placement, gripper, calibration), so cross-paper comparisons should be made cautiously.
- **Clutter clearance rate**: fraction of objects removed from a cluttered scene, often with a cap on attempts.
- **Average precision under friction thresholds**: GraspNet-1Billion-style benchmarks score predicted grasps against annotated grasps at several friction coefficients.
- **Coverage and diversity**: how well the proposal set covers feasible grasps, which matters because downstream filtering removes many candidates.
- **Planning time and throughput**: end-to-end latency and picks per hour.
- **Offline quality metrics**: Ferrari-Canny $\epsilon$, simulated shake or perturbation tests, and robust probability of force closure.
- **Sim-versus-real consistency**: correlation between offline scores and physical success, which directly measures how much model error is present.

### Failure Modes and Mitigation

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Grasp slips after lift | Friction overestimated, center of mass error | Conservative $\mu$, robust quality over sampled parameters, tactile or force feedback |
| Collision with bin or neighbors | Coarse gripper model, perception noise | Accurate gripper mesh, padding margins, swept-volume checks |
| Wrong grasp location | Pose estimation error (model-based) | Pose refinement, multi-view fusion, grasp regions rather than points |
| Network predicts grasps on phantom geometry | Depth holes on transparent or reflective surfaces | Depth completion, multi-modal input, real-data fine-tuning |
| Out-of-distribution failure | New object category or sensor | Domain randomization, continual data collection, uncertainty estimation |
| Unreachable grasps | Proposals ignore kinematics | Reachability and IK filtering, or kinematic-aware training |
| Calibration error | Hand-eye or camera extrinsics drift | Periodic recalibration, closed-loop visual servoing before closing |

### Implementation Notes and Tooling

- **Perception and geometry**: Open3D and trimesh for point-cloud and mesh processing, and PyBullet, MuJoCo, or Isaac Sim for physics-based evaluation.
- **Grasp software**: GraspIt! (model-based simulation), Dex-Net tooling and GQ-CNN (analytic labels plus learned scoring), GPD, Contact-GraspNet, 6-DOF GraspNet, and the GraspNet API for benchmarking. Repository layouts, dependencies, and supported framework versions change frequently, so check each project's documentation.
- **Integration**: in ROS 2-based systems, a typical arrangement is a perception node producing a point cloud, a grasp-generation node returning ranked grasp poses, a filtering stage, and MoveIt for motion planning. Pre-grasp approach poses and post-grasp retreat motions should be planned explicitly.
- **Closed-loop execution**: re-perceive after approach (visual servoing) and use gripper-width or force signals to confirm grasp acquisition. This reduces sensitivity to open-loop pose errors in both paradigms.

**Conclusion**

Model-based planning offers physical interpretability and explicit robustness margins but depends on accurate object knowledge. Data-driven planning removes that dependency and handles clutter and novel objects, at the cost of data requirements and weaker guarantees. The strongest practical systems usually combine them: learned perception or proposals for generalization, and analytic or simulated verification plus geometric filtering for reliability. The choice depends on object variability, available models or data, end-effector type, and the cost of failure.

**Related Topics**

- Grasp wrench space computation and robust force-closure metrics
- Antipodal grasp sampling and contact-point optimization
- Dex-Net, GQ-CNN, and synthetic grasp dataset generation
- 6-DoF grasp generation: GPD, 6-DOF GraspNet, Contact-GraspNet, AnyGrasp
- Volumetric and TSDF-based grasp detection
- Diffusion and generative models for grasp synthesis on $SE(3)$
- Dexterous hand grasping: eigengrasps, synergies, differentiable force closure, DexGraspNet
- Suction grasp quality modeling and selection
- Sim-to-real transfer and domain randomization for grasping
- 6D object pose estimation for model-based grasping
- Tactile sensing and in-hand slip detection

**Next Steps**

- Implement antipodal sampling on a mesh and compare the Ferrari-Canny ranking against simulated shake-test success.
- Train a small pixel-wise grasp network on a public planar grasp dataset, then evaluate on held-out objects.
- Build a hybrid pipeline: learned proposals, collision and IK filtering, and analytic re-scoring.
- Study closed-loop grasp refinement using tactile or visual feedback.
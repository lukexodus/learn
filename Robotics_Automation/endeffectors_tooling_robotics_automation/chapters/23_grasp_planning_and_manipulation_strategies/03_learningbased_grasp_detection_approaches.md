## Learning-Based Grasp Detection Approaches


### Introduction and Scope

**Grasp detection** is the problem of predicting, from sensor observations alone, a set of end-effector configurations that are likely to lift and hold an object. **Learning-based grasp detection** fits the mapping from observation to grasp (or to grasp quality) with a parametric model trained on data, instead of deriving it from an explicit object model and contact mechanics.

Two terms are used throughout:

- **Antipodal grasp**: a two-contact parallel-jaw grasp whose contact normals and connecting line lie inside the friction cones at both contacts. It is the geometric basis for most parallel-jaw grasp labels.
- **Grasp quality** $Q$: a scalar that estimates the probability (or robustness) of grasp success for a grasp $g$ given an observation $o$.

The general formulation is:

$$\hat g = \arg\max_{g \in \mathcal{G}(o)} Q_\phi(g, o), \qquad \phi^{*} = \arg\min_{\phi} \sum_{(o,g,y)\in\mathcal{D}} \mathcal{L}\big(Q_\phi(g,o),\, y\big)$$

where $\mathcal{G}(o)$ is the set of candidate grasps (feasible given the observation), $\mathcal{D}$ is a dataset of observation-grasp-label triples, $y$ is a success label or robustness score, and $\mathcal{L}$ is a loss function. Different approaches differ in how they construct $\mathcal{G}(o)$, how they represent $g$, and where the labels $y$ come from.

**Key Points**

- Learning-based detectors operate on raw or lightly processed observations (depth images, RGB-D, point clouds, TSDF volumes), so they do not require a CAD model or a 6D object pose at run time.
- Generalization is bounded by the training distribution of objects, sensors, scenes, and gripper geometry.
- Output grasps must still pass kinematic feasibility and collision checks before execution. Most learned detectors do not guarantee these.
- Reported success rates depend heavily on the gripper, object set, sensor, calibration, and trial protocol. Behavior may vary between setups.

### Grasp Representations

The choice of output representation determines the network head, the loss, and the set of grasps the robot can express.

#### Planar (Top-Down) Representations

- **Oriented grasp rectangle**: a 5-parameter tuple $(x, y, \theta, w, h)$ in the image plane, where $(x,y)$ is the center, $\theta$ the in-plane orientation, $w$ the opening width, and $h$ the jaw-plate height. It assumes the gripper approaches along the camera optical axis.
- **Pixel-wise grasp maps**: per-pixel quality $Q$, angle $\Theta$, and width $W$ maps. The angle is typically encoded as $(\cos 2\theta, \sin 2\theta)$ because a parallel-jaw grasp at angle $\theta$ is physically identical to one at $\theta + \pi$. The decoded angle is:

$$\theta = \tfrac{1}{2}\operatorname{atan2}(\sin 2\theta,\; \cos 2\theta)$$

#### 6-DoF Representations

A 6-DoF parallel-jaw grasp is usually written $g = (R, t, w)$ with $R \in SO(3)$, $t \in \mathbb{R}^3$, and jaw width $w$. Common parameterizations:

- **Full pose**: rotation (quaternion, 6D continuous representation, or axis-angle) plus translation and width.
- **Contact-anchored**: the grasp is tied to an observed surface point, with an approach direction, a baseline (closing) direction, and a width. This reduces the output space because the translation is determined by the anchor point.
- **Approach-vector plus in-plane rotation plus depth**: factorizes the pose into a viewpoint direction, a rotation about the approach axis, and a depth along it. This factorization is used by several per-point and cascaded detectors.

#### Other End-Effectors

- **Suction grasp**: a contact point, a surface normal (approach axis), and a seal-quality score.
- **Multi-fingered hand**: wrist pose $T \in SE(3)$ plus joint angles $q \in \mathbb{R}^{d}$, often with $d \ge 16$.

| Representation | DoF | Typical input | Strength | Limitation |
| --- | --- | --- | --- | --- |
| Oriented rectangle | 5 (planar) | RGB-D image | Simple labels, fast | Top-down only |
| Pixel-wise maps | 4 channels per pixel | Depth or RGB-D | Dense, real-time, closed-loop capable | Top-down only, no approach-direction variety |
| Sampled 6-DoF + scorer | 6 + width | Point cloud or depth crops | Works with any candidate sampler | Cost scales with candidate count |
| Generative 6-DoF | 6 + width | Point cloud | Diverse, multimodal proposals | Needs filtering, sampling noise |
| Contact-anchored per-point | ~4 to 6 per point | Point cloud | Dense, efficient, cluttered scenes | Anchored to visible surface |
| Volumetric (TSDF) | 6 + width per voxel | Fused depth volume | Uses multi-view geometry | Memory and resolution limits |
| Hand pose + joints | 6 + $d$ | Point cloud or shape | Dexterous grasping | High-dimensional, scarce real data |

### Taxonomy of Approaches

#### 1. Planar Detectors (Image-Space)

Early deep-learning detectors treated grasping as rectangle detection. A cascade of two networks (a fast candidate filter followed by a slower scorer) and direct CNN regression of rectangle parameters were early demonstrations on the Cornell dataset. Later models regress pixel-wise maps with fully convolutional networks. Generative Grasping CNN (GG-CNN) is a small network (under roughly 100k parameters) that runs fast enough for closed-loop control, and the Generative Residual Convolutional Network family uses residual blocks for higher accuracy.

**Strengths**: fast inference, simple labels, suitable for bin picking from a fixed overhead camera.

**Limitations**: no side or oblique grasps, and the rectangle metric used on small benchmarks is an imperfect proxy for physical success.

#### 2. Sample-and-Score Methods

A heuristic sampler produces candidate grasps, and a learned classifier scores each one.

- **Grasp Quality CNN (GQ-CNN, Dex-Net 2.0)**: takes a depth-image crop aligned to the candidate grasp axis plus the gripper depth, and predicts a grasp-success probability. It was trained on millions of synthetic depth images labeled by an analytic robust-quality metric.
- **Grasp Pose Detection (GPD)**: samples 6-DoF candidates from a point cloud and classifies each from a multi-channel local surface representation (projected views of the points inside the gripper closing volume).
- **PointNetGPD**: replaces image-like projections with a point-set network applied to points inside the closing region.
- **Suction variants**: Dex-Net 3.0 and later ambidextrous extensions score suction and parallel-jaw candidates with analytic labels and learned networks.

**Strengths**: modular, interpretable scoring stage, easy to change the sampler.

**Limitations**: inference time grows with candidate count, and quality depends on the sampler covering good grasps.

#### 3. Generative 6-DoF Proposal Methods

A conditional generative model samples grasps given an observation.

- **Conditional VAE samplers** (for example, 6-DOF GraspNet): a VAE produces diverse grasps conditioned on an object point cloud, and a separate evaluator network scores and refines them, using either the evaluator's gradient or sampling-based perturbation.
- **Diffusion models over $SE(3)$** (for example, SE(3)-DiffusionFields and later diffusion-based grasp generators): learn a score function on the manifold of poses and sample by iterative denoising.

The conditional VAE objective is:

$$\mathcal{L}_{\text{VAE}} = \mathbb{E}_{q_\psi(z \mid g, o)}\big[\log p_\phi(g \mid z, o)\big] - \beta\, D_{KL}\big(q_\psi(z \mid g, o)\,\|\, p(z)\big)$$

For denoising diffusion, the standard noise-prediction objective is:

$$\mathcal{L}_{\text{diff}} = \mathbb{E}_{t,\, g_0,\, \epsilon}\Big[\big\| \epsilon - \epsilon_\phi(g_t, t, o) \big\|^2\Big]$$

where $g_t$ is the noised grasp at step $t$. On $SE(3)$ the noising and denoising must respect the manifold structure (for example, separate handling of rotation and translation), and implementations vary.

**Strengths**: multimodal output (many valid grasps per object), natural fit for shape-conditioned grasping.

**Limitations**: sampling can produce invalid or colliding grasps, and diffusion sampling is slower than a single forward pass [Inference: depends on the number of denoising steps and hardware].

#### 4. Dense Per-Point and Cascaded 6-DoF Detectors

These predict grasps for every point (or a set of sampled points) in a scene cloud in one or a few forward passes.

- **Contact-GraspNet**: predicts, for each point, whether it is a contact point and the associated grasp parameters (approach, baseline, width), trained largely on synthetic scenes.
- **GraspNet-1Billion baseline**: a cascade that predicts an approach direction per point (ApproachNet), then in-plane rotation and depth (OperationNet), then a tolerance score (ToleranceNet).
- **AnyGrasp**: extends dense grasp detection with robustness to noise and adds temporal association of grasps across frames for dynamic scenes.
- **Single-shot and region-based variants** (for example, S4G and region-proposal-style detectors): generate grasps directly from single-view point clouds.

These methods typically use point-set or sparse 3D convolution backbones (PointNet++, sparse convolutional networks) and are well suited to cluttered bin scenes.

#### 5. Volumetric and Implicit Methods

- **Volumetric Grasping Network (VGN)**: fuses depth images into a TSDF (truncated signed distance field) volume and outputs, for each voxel, a grasp quality, an orientation, and a width.
- **Implicit-function approaches** (for example, Grasp Implicit Geometry and Affordance): jointly learn scene geometry and grasp affordance with a shared implicit representation, so geometric supervision helps grasp prediction.
- **Shape-completion pipelines**: a network completes partial geometry from a single view, then a grasp detector operates on the completed shape.

**Strengths**: exploit multi-view fusion, and geometry supervision can improve robustness.

**Limitations**: memory grows with volume resolution, and workspace extents are bounded.

#### 6. Self-Supervised and Reinforcement-Learning Grasping

Instead of offline labels, the robot learns from its own trial and error.

- **Large-scale self-supervised grasping**: training on tens to hundreds of thousands of physical grasp attempts (Pinto and Gupta-style data collection; Levine and colleagues' hand-eye coordination work with many robots).
- **QT-Opt**: a distributed Q-learning system that learns a value function over (image, action) pairs and selects actions with the cross-entropy method (CEM), closing the loop on observations during the reach.

**Strengths**: labels come from the true physical outcome, including unmodeled effects.

**Limitations**: expensive data collection, engineering for safety and resets, and sample inefficiency.

#### 7. Dexterous-Hand Grasp Detection

Learned generators predict wrist pose plus finger joint configuration from object or scene point clouds. Training data is often synthesized by optimization (for example, DexGraspNet-style datasets of over a million grasps on thousands of objects for a simulated multi-finger hand), then refined in physics simulation. Real-hand transfer remains difficult because of contact-model mismatch and actuation differences.

#### 8. Semantics- and Language-Conditioned Detection

[Speculation: rapidly evolving area; specific methods and benchmarks change quickly.] A common pattern pairs a vision-language model (to pick the target object or part, such as a handle) with a geometric grasp generator (to produce the actual pose). The semantic module constrains which region to grasp, and the geometric module ensures physical plausibility.

| Family | Input | Output | Examples |
| --- | --- | --- | --- |
| Planar detectors | RGB-D / depth image | Rectangle or pixel maps | Lenz et al., GG-CNN, GR-ConvNet |
| Sample-and-score | Depth crops / local points | Score per candidate | GQ-CNN, GPD, PointNetGPD |
| Generative | Point cloud | Sampled 6-DoF grasps | 6-DOF GraspNet, SE(3)-DiffusionFields |
| Dense per-point | Scene point cloud | Grasps per point | Contact-GraspNet, GraspNet baseline, AnyGrasp |
| Volumetric / implicit | TSDF / fused depth | Grasps per voxel or query | VGN, GIGA |
| Self-supervised / RL | Images (+ action) | Value over actions | QT-Opt, Pinto and Gupta |
| Dexterous | Point cloud | Hand pose + joints | DexGraspNet-trained models |

### Observation Encoders and Network Design

| Input modality | Typical encoder | Notes |
| --- | --- | --- |
| Single depth image | 2D CNN (fully convolutional, U-Net-style) | Fast, top-down picking, sensitive to depth noise |
| RGB-D | Two-stream CNN or early fusion | RGB helps with texture and segmentation, may hurt sim-to-real transfer |
| Point cloud | PointNet / PointNet++, sparse 3D CNN, point transformer | Permutation-invariant, handles 6-DoF candidates |
| TSDF / voxel grid | 3D CNN, sparse convolution | Integrates multi-view data |
| Multi-view | Fusion before encoding or view-wise features aggregated | Reduces occlusion failures |
| Gripper-aligned local patch | Small CNN or point network | Gripper-specific invariances are baked in |

Design decisions that recur across approaches:

- **Class imbalance**: good grasps are a tiny fraction of candidates or pixels, so losses use positive weighting, focal loss, or hard-negative mining.
- **Symmetry handling**: parallel-jaw symmetry (rotation by $\pi$ about the approach axis gives the same grasp) means losses should be invariant to it or the encoding should remove it.
- **Gripper conditioning**: a network trained for one jaw geometry does not transfer to another unless gripper parameters are an input or the model is retrained.
- **Resolution versus speed**: higher input resolution improves thin-object grasps but increases latency.

### Training Data and Labeling

#### Data Sources

| Source | Approximate scale (verify against original release) | Label type |
| --- | --- | --- |
| Cornell Grasping Dataset | About 885 images of about 240 objects | Human-annotated rectangles |
| Jacquard | About 54k images of about 11k synthetic objects | Simulated rectangle success labels |
| Dex-Net 2.0 | About 6.7 million synthetic depth images | Analytic robust quality |
| ACRONYM | About 17.7 million simulated grasps over about 8.9k objects | Physics-simulation success |
| GraspNet-1Billion | About 97k RGB-D images, 190 scenes, over 1 billion grasp poses | Analytic force-closure with friction thresholds |
| DexGraspNet | About 1.3 million hand grasps over about 5.4k objects | Optimization + simulation validation |
| Real-robot self-collected | Tens of thousands to hundreds of thousands of attempts | Physical success/failure |

#### Label Generation Strategies

1. **Analytic labels**: compute force closure or the Ferrari-Canny metric on object meshes, often averaged over perturbations of pose and friction to produce a *robust* label:

$$y = \mathbb{E}_{\xi}\big[\mathbb{1}\{\text{force closure}(g;\xi)\}\big]$$

where $\xi$ samples pose, friction, and center-of-mass uncertainty.

2. **Simulation labels**: execute the grasp in a physics engine (lift and shake test) and record success.

3. **Real-world labels**: the physical outcome of executed grasps.

4. **Human labels**: hand-annotated rectangles or demonstrations.

Analytic and simulated labels inherit the assumptions of the mechanics model and simulator (rigid contacts, known friction). A network trained on them learns those assumptions along with the data.

#### Loss Functions

For grasp-success classification:

$$\mathcal{L}_{\text{CE}} = -\big[\, y \log \hat{y} + (1-y)\log(1-\hat{y}) \,\big]$$

For pixel-wise map networks, a combined objective is common:

$$\mathcal{L} = \mathcal{L}_{Q} + \lambda_\theta\, \mathcal{L}_{\cos 2\theta,\, \sin 2\theta} + \lambda_w\, \mathcal{L}_{w}$$

where the angle and width terms are usually applied only at pixels labeled as positive grasps.

#### Augmentation and Sim-to-Real

- Randomize object shapes, poses, textures, lighting, camera extrinsics, and friction.
- Inject realistic depth noise, holes, and edge artifacts, and simulate missing returns on transparent or reflective surfaces.
- Fine-tune on a small amount of real data or use real-sensor annotated scenes.
- Use depth completion or multi-modal input for transparent objects.

### Inference Pipeline

```mermaid
flowchart TD
    A["Sensor: RGB-D or point cloud"] --> B["Preprocess: crop workspace, denoise, optional segmentation"]
    B --> C{"Detector family"}
    C --> D["Dense or pixel-wise prediction"]
    C --> E["Sample then score"]
    C --> F["Generative sampling"]
    D --> G["Candidate grasps with scores"]
    E --> G
    F --> G
    G --> H["Score threshold and grasp NMS"]
    H --> I["Gripper collision check against scene"]
    I --> J["Reachability and IK filtering"]
    J --> K{"Any feasible grasp left?"}
    K -- Yes --> L["Rank, select, transform to robot frame, plan motion"]
    K -- No --> M["Re-perceive from new viewpoint or resample"]
    L --> N["Execute with closed-loop checks"]
    N --> O{"Grasp confirmed?"}
    O -- Yes --> P["Continue task"]
    O -- No --> Q["Log failure and retry"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" font-family="sans-serif" font-size="11">
<title>Learning-Based Grasp Detection: Inference and Training Loops (svg_diagram)</title>
<text x="390" y="20" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Inference and Training Loops (svg_diagram)</text>
<text x="10" y="48" font-weight="bold" fill="currentColor">Inference (run time)</text>
<rect x="10" y="58" width="108" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="64" y="80" text-anchor="middle" fill="currentColor">Sensor</text>
<text x="64" y="95" text-anchor="middle" fill="currentColor">depth / cloud</text>
<rect x="134" y="58" width="108" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="188" y="80" text-anchor="middle" fill="currentColor">Encoder</text>
<text x="188" y="95" text-anchor="middle" fill="currentColor">CNN / PointNet++</text>
<rect x="258" y="58" width="108" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="312" y="80" text-anchor="middle" fill="currentColor">Grasp head</text>
<text x="312" y="95" text-anchor="middle" fill="currentColor">maps / samples</text>
<rect x="382" y="58" width="108" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="436" y="80" text-anchor="middle" fill="currentColor">Score + NMS</text>
<text x="436" y="95" text-anchor="middle" fill="currentColor">top-k grasps</text>
<rect x="506" y="58" width="108" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="560" y="80" text-anchor="middle" fill="currentColor">Collision + IK</text>
<text x="560" y="95" text-anchor="middle" fill="currentColor">filtering</text>
<rect x="630" y="58" width="108" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="684" y="80" text-anchor="middle" fill="currentColor">Motion plan</text>
<text x="684" y="95" text-anchor="middle" fill="currentColor">+ execute</text>
<line x1="118" y1="83" x2="132" y2="83" stroke="currentColor" marker-end="url(#arr2)" />
<line x1="242" y1="83" x2="256" y2="83" stroke="currentColor" marker-end="url(#arr2)" />
<line x1="366" y1="83" x2="380" y2="83" stroke="currentColor" marker-end="url(#arr2)" />
<line x1="490" y1="83" x2="504" y2="83" stroke="currentColor" marker-end="url(#arr2)" />
<line x1="614" y1="83" x2="628" y2="83" stroke="currentColor" marker-end="url(#arr2)" />
<text x="10" y="178" font-weight="bold" fill="currentColor">Training (offline or online)</text>
<rect x="10" y="188" width="128" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="74" y="210" text-anchor="middle" fill="currentColor">Data source</text>
<text x="74" y="225" text-anchor="middle" fill="currentColor">sim / real / human</text>
<rect x="162" y="188" width="128" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="226" y="210" text-anchor="middle" fill="currentColor">Labels</text>
<text x="226" y="225" text-anchor="middle" fill="currentColor">analytic / sim / trial</text>
<rect x="314" y="188" width="128" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="378" y="210" text-anchor="middle" fill="currentColor">Loss</text>
<text x="378" y="225" text-anchor="middle" fill="currentColor">CE / L1 / ELBO / diffusion</text>
<rect x="466" y="188" width="128" height="50" rx="6" fill="none" stroke="currentColor" />
<text x="530" y="210" text-anchor="middle" fill="currentColor">Update params</text>
<text x="530" y="225" text-anchor="middle" fill="currentColor">optimizer step</text>
<line x1="138" y1="213" x2="160" y2="213" stroke="currentColor" marker-end="url(#arr2)" />
<line x1="290" y1="213" x2="312" y2="213" stroke="currentColor" marker-end="url(#arr2)" />
<line x1="442" y1="213" x2="464" y2="213" stroke="currentColor" marker-end="url(#arr2)" />
<path d="M530,188 C530,150 250,150 250,110" fill="none" stroke="currentColor" stroke-dasharray="5,4" marker-end="url(#arr2)" />
<text x="400" y="146" text-anchor="middle" fill="currentColor">trained weights</text>
<path d="M684,108 C684,160 690,265 330,268 C240,270 120,270 74,240" fill="none" stroke="currentColor" stroke-dasharray="5,4" marker-end="url(#arr2)" />
<text x="400" y="290" text-anchor="middle" fill="currentColor">executed outcomes (optional, for self-supervised / online learning)</text>
<text x="390" y="318" text-anchor="middle" fill="currentColor">Training produces the weights used by the encoder and head at run time.</text>
</svg>

#### Grasp Non-Maximum Suppression

Dense and generative detectors output many near-duplicate grasps. **Grasp NMS** keeps the highest-scoring grasp and discards neighbors that are close in both translation and rotation:

$$\text{suppress } g_j \iff \|t_i - t_j\| < \tau_t \;\;\text{and}\;\; \angle(R_i, R_j) < \tau_\theta$$

where the rotation angle is $\angle(R_i,R_j) = \arccos\big(\tfrac{\operatorname{tr}(R_i^{\top}R_j) - 1}{2}\big)$.

#### Collision and Feasibility Filtering

A learned score does not guarantee the gripper body fits. Practical pipelines test the gripper geometry (fingers, palm, and approach corridor) against the observed point cloud, then test inverse kinematics and reachability. Some detectors fold collision information into training labels or network inputs, which reduces but does not remove the need for an explicit check.

### Worked Examples

#### Example 1: Pixel-Wise Planar Detector with Training Step and Grasp Extraction

This PyTorch example defines a small fully convolutional network, a masked multi-term loss, and a decoder that extracts peak grasps and converts them into a camera-frame gripper pose. It is a simplified teaching model, not a tuned reference implementation. Library behavior may vary by version.

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from scipy.ndimage import gaussian_filter, maximum_filter

def block(i, o, s):
    return nn.Sequential(nn.Conv2d(i, o, 3, s, 1), nn.BatchNorm2d(o), nn.ReLU(inplace=True))

class GraspFCN(nn.Module):
    """Input (B,1,H,W) depth with H,W divisible by 4.
    Output maps: quality, cos(2*theta), sin(2*theta), normalized width."""
    def __init__(self, in_ch=1, base=16):
        super().__init__()
        self.e1 = nn.Sequential(block(in_ch, base, 1), block(base, base, 1))
        self.e2 = nn.Sequential(block(base, 2 * base, 2), block(2 * base, 2 * base, 1))
        self.e3 = nn.Sequential(block(2 * base, 4 * base, 2), block(4 * base, 4 * base, 1))
        self.up = nn.Upsample(scale_factor=2, mode="bilinear", align_corners=False)
        self.d2 = block(4 * base + 2 * base, 2 * base, 1)
        self.d1 = block(2 * base + base, base, 1)
        self.head = nn.Conv2d(base, 4, 1)

    def forward(self, x):
        f1 = self.e1(x)
        f2 = self.e2(f1)
        f3 = self.e3(f2)
        d2 = self.d2(torch.cat([self.up(f3), f2], dim=1))
        d1 = self.d1(torch.cat([self.up(d2), f1], dim=1))
        o = self.head(d1)
        return (torch.sigmoid(o[:, 0:1]),   # quality in [0,1]
                torch.tanh(o[:, 1:2]),      # cos(2*theta)
                torch.tanh(o[:, 2:3]),      # sin(2*theta)
                torch.sigmoid(o[:, 3:4]))   # width / max_width

def grasp_loss(pred, tgt, pos_weight=5.0, lam=1.0):
    q, c, s, w = pred
    tq, tc, ts, tw = tgt
    # up-weight rare positive pixels
    l_q = F.binary_cross_entropy(q, tq, weight=1.0 + (pos_weight - 1.0) * tq)
    # regress angle and width only where a positive grasp is labeled
    m = (tq > 0.5).float()
    denom = m.sum().clamp(min=1.0)
    l_c = (F.smooth_l1_loss(c, tc, reduction="none") * m).sum() / denom
    l_s = (F.smooth_l1_loss(s, ts, reduction="none") * m).sum() / denom
    l_w = (F.smooth_l1_loss(w, tw, reduction="none") * m).sum() / denom
    return l_q + lam * (l_c + l_s + l_w)

def extract_grasps(q, c2, s2, w, depth, intr, max_width_m, n=5, thresh=0.5, nms_px=10):
    """q,c2,s2,w,depth: (H,W) numpy arrays. intr = (fx, fy, cx, cy)."""
    q, c2, s2, w = (gaussian_filter(a, 1.0) for a in (q, c2, s2, w))
    peaks = (q == maximum_filter(q, size=2 * nms_px + 1)) & (q > thresh)
    vs, us = np.nonzero(peaks)
    order = np.argsort(-q[vs, us])[:n]
    fx, fy, cx, cy = intr
    out = []
    for i in order:
        v, u = vs[i], us[i]
        z = depth[v, u]
        if not np.isfinite(z) or z <= 0:
            continue
        theta = 0.5 * np.arctan2(s2[v, u], c2[v, u])      # decode 2*theta encoding
        p = np.array([(u - cx) * z / fx, (v - cy) * z / fy, z])
        x_axis = np.array([np.cos(theta), np.sin(theta), 0.0])   # closing axis (camera frame)
        z_axis = np.array([0.0, 0.0, 1.0])                        # approach along optical axis
        y_axis = np.cross(z_axis, x_axis)
        T = np.eye(4)
        T[:3, :3] = np.column_stack([x_axis, y_axis, z_axis])
        T[:3, 3] = p
        out.append({"T_cam_grasp": T, "width": float(w[v, u] * max_width_m),
                    "score": float(q[v, u])})
    return out

# Forward and backward smoke test on random data
net = GraspFCN()
x = torch.randn(2, 1, 224, 224)
pred = net(x)
tgt = (torch.zeros(2, 1, 224, 224), torch.zeros(2, 1, 224, 224),
       torch.zeros(2, 1, 224, 224), torch.zeros(2, 1, 224, 224))
tgt[0][:, :, 100:104, 100:104] = 1.0                 # one labeled positive patch
loss = grasp_loss(pred, tgt)
loss.backward()
print([tuple(p.shape) for p in pred], float(loss) > 0)
```

**Output**

```text
[(2, 1, 224, 224), (2, 1, 224, 224), (2, 1, 224, 224), (2, 1, 224, 224)] True
```

The decoded pose is in the camera frame and assumes a top-down camera. To execute it, multiply by the hand-eye calibration transform: $T_{\text{base,grasp}} = T_{\text{base,cam}}\, T_{\text{cam,grasp}}$.

#### Example 2: Grasp NMS and Gripper Collision Check for 6-DoF Candidates

This example post-processes 6-DoF candidates from any detector. The gripper frame convention is: origin at the fingertip center between the pads, $x$ along the closing direction, $z$ along the approach direction toward the object, and the palm at negative $z$.

```python
import numpy as np

def grasp_nms(Ts, scores, trans_thresh=0.02, rot_thresh_deg=30.0):
    """Ts: list of 4x4 poses. Returns indices kept, best score first."""
    order = np.argsort(-np.asarray(scores))
    keep = []
    for i in order:
        suppressed = False
        for j in keep:
            dt = np.linalg.norm(Ts[i][:3, 3] - Ts[j][:3, 3])
            R = Ts[i][:3, :3].T @ Ts[j][:3, :3]
            ang = np.degrees(np.arccos(np.clip((np.trace(R) - 1.0) / 2.0, -1.0, 1.0)))
            if dt < trans_thresh and ang < rot_thresh_deg:
                suppressed = True
                break
        if not suppressed:
            keep.append(i)
    return keep

def gripper_collision_free(points_w, T, width, finger_t=0.01, finger_w=0.02,
                           finger_len=0.06, tip=0.005, palm_t=0.01):
    """points_w: (N,3) scene points in the same frame as T. Returns True if no point
    lies inside the finger or palm volumes. Points between the fingers are allowed
    (that is the object being grasped)."""
    P = (np.linalg.inv(T) @ np.c_[points_w, np.ones(len(points_w))].T).T[:, :3]
    x, y, z = P[:, 0], P[:, 1], P[:, 2]
    hw = width / 2.0
    in_y = np.abs(y) <= finger_w / 2.0
    in_z = (z > -finger_len) & (z < tip)
    left = in_y & in_z & (x > hw) & (x < hw + finger_t)
    right = in_y & in_z & (x < -hw) & (x > -hw - finger_t)
    palm = in_y & (np.abs(x) < hw + finger_t) & (z > -finger_len - palm_t) & (z <= -finger_len)
    return not np.any(left | right | palm)

# Demonstration: points on a sphere of radius 30 mm, grasp at its center along x
rng = np.random.default_rng(0)
v = rng.normal(size=(5000, 3))
pts = 0.03 * v / np.linalg.norm(v, axis=1, keepdims=True)
T = np.eye(4)
print("width 80 mm:", gripper_collision_free(pts, T, 0.08))
print("width 50 mm:", gripper_collision_free(pts, T, 0.05))

# NMS demonstration
T1 = np.eye(4); T2 = np.eye(4); T2[0, 3] = 0.005; T3 = np.eye(4); T3[0, 3] = 0.10
print("kept:", grasp_nms([T1, T2, T3], [0.9, 0.8, 0.7]))
```

**Output**

```text
width 80 mm: True
width 50 mm: False
kept: [0, 2]
```

With an 80 mm opening the fingers clear the 60 mm sphere, so the grasp is collision-free. With a 50 mm opening the finger volumes intersect the sphere surface points, so the check fails (the outcome of the second line relies on the dense random sample and is expected, not guaranteed, for every seed). In the NMS test, the second pose is within 2 cm and 30° of the first and is suppressed, while the third is far away and kept.

### Closed-Loop and Temporal Grasp Detection

Open-loop pipelines detect once and execute blindly, so errors in calibration, depth, or object motion translate directly into failures. Closed-loop strategies reduce this sensitivity:

- **Visual servoing with fast detectors**: a small, fast network (such as a pixel-wise map network) re-detects grasps during the approach and updates the target.
- **Temporal association**: tracking grasp candidates across frames (as in AnyGrasp) to handle moving objects and stabilize selection.
- **Learned value functions**: Q-function approaches (QT-Opt) re-evaluate candidate actions at each control step.
- **Tactile and force verification**: use gripper width, motor current, or tactile signals to confirm a successful grasp before lifting [Inference: benefit depends on sensor quality and object type].

### Uncertainty, Robustness, and Failure Modes

#### Uncertainty Estimation

- **Deep ensembles** and **Monte Carlo dropout** give variance estimates over predicted quality. They can be used to reject low-confidence grasps or to trigger re-perception.
- **Calibration**: raw network scores are not necessarily calibrated probabilities. Calibrate against held-out physical outcomes before using a threshold as a success probability.
- **Active perception**: move the camera to reduce uncertainty in the region of a candidate grasp.

#### Common Failure Modes

| Failure mode | Typical cause | Mitigation |
| --- | --- | --- |
| Grasp on phantom or missing geometry | Depth holes on transparent, specular, or dark surfaces | Depth completion, multi-modal input, real-data fine-tuning |
| Out-of-distribution failure | New object category, sensor, lighting, or gripper | Domain randomization, continual data collection, uncertainty-based rejection |
| Colliding or unreachable grasp | Detector ignores gripper body and robot kinematics | Explicit collision and IK filtering, collision-aware training |
| Slip after lift | Overestimated friction or unmodeled mass distribution in labels | Robust labels, force feedback, conservative thresholds |
| Duplicate or unstable selection between frames | No temporal consistency | Temporal tracking, NMS, hysteresis in grasp selection |
| Offset from target | Hand-eye calibration error or depth bias | Recalibration, closed-loop refinement before closing |
| Label bias | Analytic or simulated labels encode simplified physics | Mix real-world outcomes, evaluate against physical trials |
| Sim-to-real gap | Synthetic depth lacks real noise patterns | Realistic sensor noise models, real-image fine-tuning |

### Evaluation Metrics and Benchmarking

- **Rectangle metric (planar detectors)**: a predicted rectangle is correct if its angle is within 30° of a ground-truth rectangle and the Jaccard index (IoU) exceeds 0.25. It is cheap to compute but is an imperfect proxy for physical success, because a prediction can pass while being physically infeasible and vice versa.
- **Physical success rate**: fraction of attempts that lift and hold the object. It is the ground-truth measure but depends strongly on setup.
- **Clutter clearance rate**: fraction of objects removed from a cluttered scene, often under an attempt budget.
- **Average precision under friction thresholds**: GraspNet-style benchmarks check each predicted grasp for force closure against the ground-truth mesh at several friction coefficients, after collision filtering.
- **Coverage and diversity**: how well the proposal set covers the space of feasible grasps, which matters because downstream filtering discards many candidates.
- **Latency and throughput**: per-frame detection time and end-to-end picks per hour.
- **Sim-versus-real correlation**: how well offline scores predict physical success.

Cross-paper comparisons of success rates should be made cautiously because object sets, sensors, grippers, and trial protocols differ.

### Approach Selection Guidance

| Situation | Suitable approach | Reasoning |
| --- | --- | --- |
| Fixed overhead camera, top-down picking, tight latency | Pixel-wise planar detector | Fast, simple, closed-loop capable |
| Cluttered bin, arbitrary object orientations | Dense per-point 6-DoF detector or sample-and-score | Handles varied approach directions |
| Need diverse candidates for downstream planning | Generative (VAE or diffusion) plus evaluator and filters | Multimodal proposals |
| Multi-view or moving camera, occlusion-heavy | Volumetric / implicit | Fuses geometry across views |
| Soft, unusual, or novel gripper | Self-supervised training on real trials, or retraining with gripper-specific data | Mechanics hard to model analytically [Inference] |
| Suction end-effector | Suction-quality networks | Seal formation depends on local surface and normal |
| Multi-fingered hand | Generative hand-pose models plus physics refinement | High-dimensional configuration space |
| Safety-critical handling | Learned proposals plus explicit verification and closed-loop checks | Adds checks the network cannot guarantee |

### Implementation and Tooling Notes

- **Frameworks and libraries**: PyTorch for models, Open3D and trimesh for point-cloud and mesh processing, sparse-convolution libraries for 3D backbones, and PyBullet, MuJoCo, or Isaac Sim for physics-based label generation and evaluation. Supported versions and dependency requirements change often, so consult each project's documentation.
- **Benchmarks and code**: the GraspNet API for benchmarking, and released codebases for GQ-CNN / Dex-Net, GPD, 6-DOF GraspNet, Contact-GraspNet, VGN, and AnyGrasp. Availability and licensing vary.
- **System integration (ROS 2 pattern)**: a perception node publishes a point cloud, a grasp-detection node returns scored grasp poses, a filtering stage applies NMS, collision checks, and IK, and a motion planner (for example, MoveIt) executes pre-grasp approach, grasp, and retreat.
- **Calibration hygiene**: hand-eye calibration error is a leading cause of systematic offset. Recalibrate periodically and validate with a known target.
- **Logging for continual learning**: store observation, selected grasp, scores, and physical outcome for every attempt. This enables fine-tuning and failure analysis.

**Conclusion**

Learning-based grasp detection replaces hand-derived quality functions and mandatory object models with networks trained on simulated, annotated, or self-collected data. The main families are planar detectors, sample-and-score methods, generative proposal models, dense per-point and cascaded 6-DoF detectors, volumetric and implicit methods, and reinforcement-learning or self-supervised systems. Each trades speed, expressiveness, and data needs differently. Their shared limitations are dependence on the training distribution, the gap between simulated and real sensing, and the lack of per-grasp guarantees. Practical systems therefore pair a learned detector with grasp NMS, explicit gripper collision checks, reachability filtering, calibrated uncertainty, and closed-loop execution. The best choice depends on the gripper, the clutter level, the available data, the latency budget, and the cost of failure.

**Related Topics**

- Grasp wrench space, force closure, and robust quality metrics
- Model-based grasp planning and grasp databases
- 6D object pose estimation for grasping
- Point-cloud backbones (PointNet++, sparse convolution, point transformers)
- TSDF fusion and implicit scene representations
- Diffusion and flow-based generative models on $SE(3)$
- Sim-to-real transfer and domain randomization for perception
- Depth completion for transparent and reflective objects
- Suction grasp quality modeling
- Dexterous hand grasp synthesis and in-hand manipulation
- Tactile sensing and slip detection
- Language- and affordance-conditioned grasping
- Hand-eye calibration and visual servoing

**Next Steps**

- Implement the pixel-wise detector on a public planar grasp dataset and evaluate with both the rectangle metric and a simulated physical success test to compare them.
- Add a gripper collision check and grasp NMS to a point-cloud grasp detector, and measure how many raw candidates survive filtering.
- Generate a small synthetic dataset with analytic robust labels, train a sample-and-score network, and examine how label assumptions (friction, pose noise) affect real-world transfer.
- Add ensemble-based uncertainty and evaluate whether rejecting high-variance grasps improves physical success rate.
- Compare open-loop and closed-loop execution on the same detector to quantify sensitivity to calibration error.
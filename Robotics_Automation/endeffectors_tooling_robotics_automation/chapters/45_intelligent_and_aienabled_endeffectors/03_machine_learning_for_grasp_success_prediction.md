## Machine Learning for Grasp Success Prediction


### Overview

Grasp success prediction is the task of estimating, before or during execution, the probability that a candidate grasp will lift and hold an object. A learned model maps sensory observations (depth images, point clouds, tactile signals) and a grasp hypothesis to a scalar score. Planners rank thousands of candidate grasps with that score and execute the best one.

**Key Points**

- The model replaces or augments analytic grasp quality metrics, which depend on exact object geometry, pose, friction, and mass.
- Labels come from analytic computation in simulation, from physics simulation rollouts, or from real robot trials (self-supervised).
- The output is usually a calibrated probability $\hat{p} \in [0,1]$, not just a rank.
- Predictions are used in three ways: ranking candidates (pre-grasp), gating execution (go/no-go), and monitoring after contact (in-grasp, tactile).
- Performance depends on the end-effector type (parallel-jaw, suction, multi-finger), because each defines a different grasp parameterization and failure physics.

---

### Problem Formulation

Let $o$ be an observation of the scene (for example, a depth image), $g$ a grasp hypothesis (pose, gripper width, or suction point), and $S \in \{0,1\}$ the binary outcome (1 = object held after lift and transport). The learning problem is to estimate

$$Q_\theta(o, g) \approx P(S = 1 \mid o, g)$$

Training minimizes the binary cross-entropy over a dataset $\{(o_i, g_i, y_i)\}_{i=1}^{N}$:

$$\mathcal{L}(\theta) = -\frac{1}{N}\sum_{i=1}^{N}\left[y_i \log \hat{p}_i + (1-y_i)\log(1-\hat{p}_i)\right], \quad \hat{p}_i = Q_\theta(o_i, g_i)$$

At inference, the planner solves

$$g^* = \arg\max_{g \in \mathcal{G}} Q_\theta(o, g)$$

where $\mathcal{G}$ is a set of sampled or generated candidates. Because $\mathcal{G}$ is continuous (planar: $x, y, \theta, z$; spatial: $SE(3)$ plus width), the maximization is done by sampling, by iterative refinement (Cross-Entropy Method), or by a network that generates grasps directly.

---

### Background: Analytic Grasp Quality

Learned predictors are usually trained against, or compared with, analytic metrics. A grasp wrench is a 6D vector combining force and torque, $w = [f, \tau]$. The set of wrenches a grasp can resist is the Grasp Wrench Space (GWS), the convex hull of the primitive wrenches generated at each contact under a friction cone approximation.

- **Force closure:** the origin lies strictly inside the GWS convex hull, so the grasp can resist arbitrary external wrenches.
- **Ferrari-Canny metric ($\epsilon$-quality):** the radius of the largest ball centered at the origin contained in the GWS.

$$Q_{FC} = \min_{w \in \partial\,\mathrm{GWS}} \lVert w \rVert$$

- **Robust force closure probability:** the expectation of force closure under uncertainty in pose, friction coefficient $\mu$, and gripper position.

$$P_F(g, o) = \mathbb{E}_{\xi}\left[\mathbb{1}\left(\mathrm{FC}(g, o, \xi)\right)\right]$$

Here $\xi$ denotes the sampled noise and parameter uncertainty. Monte Carlo sampling over $\xi$ gives training labels for models such as the Grasp Quality Convolutional Neural Network (GQ-CNN), which learns to predict robust force closure from a depth image.

Analytic metrics assume a known object model, rigid contacts, and a Coulomb friction model. Real deployments violate these assumptions (sensor noise, compliance, unknown mass distribution), which motivates data-driven prediction.

---

### Taxonomy of Approaches

| Axis | Options | Notes |
| --- | --- | --- |
| Label source | Analytic (simulated), physics rollout, real robot trials, human annotation | Analytic labels are cheap but idealized; real labels are expensive but match deployment |
| Grasp space | Planar (4-DoF), spatial (6-DoF) | Planar assumes top-down approach |
| Input modality | Depth, RGB-D, point cloud, voxel/TSDF, tactile, force/torque | Depth is the most common for pre-grasp scoring |
| Prediction time | Pre-grasp (vision), in-grasp (tactile), post-lift (verification) | Tactile models predict slip or failure after contact |
| Model role | Evaluator (scores given grasps), generator (proposes grasps), joint (generate and score) | Evaluators pair with samplers |
| End-effector | Parallel-jaw, suction, multi-fingered | Each needs different features and labels |

---

### Representative Methods

| Method | Year | Input | Output | Label Source |
| --- | --- | --- | --- | --- |
| Rectangle-based grasp detection (Jiang et al., Lenz et al.) | 2011, 2015 | RGB-D | Oriented grasp rectangle score | Human annotation (Cornell dataset) |
| Supersizing Self-supervision (Pinto & Gupta) | 2016 | RGB patch | Success per angle bin | Real robot trials |
| Hand-eye coordination (Levine et al.) | 2016 | RGB + motor command | Success probability of a motion | Real robot trials (multiple robots) |
| Dex-Net 2.0 GQ-CNN (Mahler et al.) | 2017 | Depth crop + gripper depth | Robust force closure probability | Analytic, simulated |
| Dex-Net 3.0 (Mahler et al.) | 2018 | Depth crop | Suction seal success probability | Analytic suction model, simulated |
| GG-CNN (Morrison et al.) | 2018 | Depth image | Per-pixel grasp quality, angle, width | Dataset-derived |
| QT-Opt (Kalashnikov et al.) | 2018 | RGB + action | Q-value (success return) | Real robot trials, off-policy RL |
| 6-DoF GraspNet (Mousavian et al.) | 2019 | Point cloud | Generated 6-DoF grasps + evaluator score | Simulated physics |
| PointNetGPD (Liang et al.) | 2019 | Points in gripper closing region | Grasp quality class | Analytic and simulated |
| Volumetric Grasping Network (Breyer et al.) | 2020 | TSDF volume | Per-voxel quality, orientation, width | Simulated physics |
| Contact-GraspNet (Sundermeyer et al.) | 2021 | Point cloud | Per-point contact grasps and scores | Simulated (ACRONYM) |
| Visuotactile regrasping (Calandra et al.) | 2017 | RGB + GelSight image | Success of initial and regrasp | Real robot trials |

Dataset scale and success rates quoted in these papers are specific to their object sets, hardware, and protocols. Treat them as indicative rather than transferable to a different setup.

---

### System Architecture

The following diagram shows a typical pre-grasp scoring pipeline with a feedback loop for self-supervised label collection.

```mermaid
flowchart LR
    A[RGB-D Sensor] --> B[Segmentation and Point Cloud]
    B --> C[Grasp Candidate Sampler]
    C --> D[Grasp Quality Network]
    D --> E[Ranker / CEM Refinement]
    E --> F{Score above threshold?}
    F -- Yes --> G[Motion Planner and Execution]
    F -- No --> H[Resample or Re-observe]
    H --> C
    G --> I[Lift and Verify]
    I --> J[Outcome Label y]
    J --> K[(Replay / Training Dataset)]
    K --> D
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" font-family="sans-serif" font-size="12">
<title>Grasp Quality Network Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="780" height="250" fill="#ffffff" />
<text x="390" y="22" text-anchor="middle" font-size="14" font-weight="bold">Grasp Quality Network Data Flow (svg_diagram)</text>
<rect x="20" y="60" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="85" y="86" text-anchor="middle">Depth crop</text>
<text x="85" y="104" text-anchor="middle">(grasp-aligned)</text>
<rect x="20" y="150" width="130" height="50" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="85" y="170" text-anchor="middle">Gripper depth z</text>
<text x="85" y="188" text-anchor="middle">(scalar)</text>
<rect x="210" y="60" width="140" height="60" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="280" y="86" text-anchor="middle">Conv encoder</text>
<text x="280" y="104" text-anchor="middle">(feature map)</text>
<rect x="210" y="150" width="140" height="50" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="280" y="180" text-anchor="middle">Linear embedding</text>
<rect x="410" y="100" width="120" height="60" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="470" y="126" text-anchor="middle">Fusion</text>
<text x="470" y="144" text-anchor="middle">(concat + FC)</text>
<rect x="590" y="100" width="150" height="60" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="665" y="126" text-anchor="middle">Sigmoid head</text>
<text x="665" y="144" text-anchor="middle">p(success)</text>
<line x1="150" y1="90" x2="210" y2="90" stroke="#333" stroke-width="1.5" />
<line x1="150" y1="175" x2="210" y2="175" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="90" x2="410" y2="120" stroke="#333" stroke-width="1.5" />
<line x1="350" y1="175" x2="410" y2="140" stroke="#333" stroke-width="1.5" />
<line x1="530" y1="130" x2="590" y2="130" stroke="#333" stroke-width="1.5" />
<text x="390" y="235" text-anchor="middle" fill="#555">Two-stream design: image branch plus low-dimensional grasp parameter branch</text>
</svg>

---

### Grasp Parameterization

**Planar (top-down) parallel-jaw grasp:** $g = (x, y, z, \theta, w)$, where $(x,y)$ is the image-plane center, $z$ the gripper depth along the camera axis, $\theta$ the in-plane rotation, and $w$ the jaw opening. A depth image crop is rotated by $\theta$ and centered on $(x, y)$, so the network sees a canonical view and only needs to learn quality, not rotation.

**Spatial (6-DoF) grasp:** $g \in SE(3)$ plus width. Contact-based parameterizations anchor the grasp at a point on the observed surface, which reduces the search space compared with sampling arbitrary poses.

**Suction grasp:** $g = (p, n)$, where $p$ is a surface point and $n$ the approach axis, usually aligned with the surface normal. Success depends on seal formation, so local surface curvature and flatness are important features.

**Multi-finger grasp:** $g$ includes wrist pose and a joint configuration (or a low-dimensional synergy embedding). The space is much higher dimensional, so generative models (VAEs, diffusion models) often propose candidates and an evaluator scores them. [Inference] Data requirements generally grow with the dimensionality of the grasp space, so multi-finger evaluators typically rely more heavily on simulation data.

---

### Data Collection and Labeling

#### Simulation with analytic labels

1. Gather 3D object meshes (for example, a few thousand models).
2. Sample antipodal grasp candidates on each mesh.
3. Compute a quality metric (force closure, $\epsilon$-quality, or robust force closure under noise).
4. Render depth images of the object under random stable poses and camera viewpoints.
5. Threshold the metric to produce binary labels, or train on the continuous value.

#### Simulation with physics rollouts

Execute each grasp in a physics engine (lift, shake, hold), and label by whether the object remains in the gripper. This captures dynamics and compliance better than static analysis but depends on simulator contact fidelity.

#### Real-world self-supervised collection

The robot attempts grasps, and a verification signal produces the label. Typical verifiers are gripper aperture after closing (a fully closed gripper implies a miss), a weight sensor, a drop test, or an overhead camera comparing the bin before and after the lift. This yields labels that match the real distribution, including sensor and contact effects, at the cost of robot time and hardware wear.

#### Practical labeling rules

- Define success precisely: held after lift, held after a shake, or placed at the target.
- Record the full context (object ID, pose, gripper state, timestamps) so labels can be audited.
- Keep a held-out set of objects that the model never sees, not just held-out grasps.

**Key Points**

- Class imbalance is typical. Random grasp samples are mostly failures, while planner-selected grasps are mostly successes. Match the training distribution to the deployment distribution.
- Selection bias arises when only planner-chosen grasps are executed. The model never sees failures from low-scoring regions, so it may be overconfident there. Exploration (random or epsilon-greedy grasps) mitigates this.
- Label noise from real trials (a successful grasp that slipped during verification) sets an accuracy ceiling.

---

### Network Design

#### Two-stream evaluator (GQ-CNN style)

- Image stream: a convolutional encoder over a depth crop (for example, 32x32 pixels), normalized relative to the gripper depth $z$.
- Parameter stream: a small fully connected branch for scalar grasp parameters such as $z$.
- Fusion: concatenation followed by fully connected layers and a sigmoid output.

#### Point-cloud evaluator

Extract the points inside the gripper closing region (expressed in the gripper frame), then apply a permutation-invariant encoder (PointNet-style) and a classification head. Expressing points in the gripper frame gives translation and rotation invariance with respect to the grasp.

#### Volumetric dense predictor

A 3D convolutional network over a TSDF volume outputs a per-voxel quality score, an orientation, and a width, enabling real-time scoring of all positions in one forward pass.

#### Q-function formulation (QT-Opt style)

The model estimates the expected return $Q(s,a)$ of an action. With a sparse reward (1 for a successful grasp at episode end), the Bellman target is

$$y = r + \gamma \max_{a'} Q_{\bar{\theta}}(s', a')$$

and the maximization over $a'$ is computed by sampling-based optimization (CEM) rather than a closed form. This allows closed-loop correction during the approach, not just a single pre-grasp decision.

#### Tactile in-grasp predictor

Inputs are tactile images (for example, from a gel-based optical sensor), force/torque readings, and gripper width. The output is the probability that the grasp holds under a subsequent lift or disturbance. A positive prediction allows lifting, and a negative prediction triggers a regrasp.

---

### Implementation Example

**Example**

The following PyTorch example implements a two-stream grasp quality network with a training loop, evaluation, and a Cross-Entropy Method (CEM) refinement routine. The dataset is synthetic placeholder data. Replace it with real grasp-aligned depth crops and labels.

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import Dataset, DataLoader
from sklearn.metrics import roc_auc_score, average_precision_score


class GraspQualityNet(nn.Module):
    """Two-stream evaluator: depth crop + scalar gripper depth -> success logit."""

    def __init__(self):
        super().__init__()
        self.conv = nn.Sequential(
            nn.Conv2d(1, 16, kernel_size=5, padding=2), nn.ReLU(),
            nn.MaxPool2d(2),                      # 32 -> 16
            nn.Conv2d(16, 32, kernel_size=3, padding=1), nn.ReLU(),
            nn.MaxPool2d(2),                      # 16 -> 8
            nn.Conv2d(32, 64, kernel_size=3, padding=1), nn.ReLU(),
            nn.AdaptiveAvgPool2d(4),              # 8 -> 4
        )
        self.fc_img = nn.Sequential(nn.Flatten(), nn.Linear(64 * 4 * 4, 128), nn.ReLU())
        self.fc_z = nn.Sequential(nn.Linear(1, 32), nn.ReLU())
        self.head = nn.Sequential(
            nn.Linear(128 + 32, 64), nn.ReLU(),
            nn.Dropout(p=0.2),
            nn.Linear(64, 1),                     # logit; apply sigmoid for probability
        )

    def forward(self, depth_crop, z):
        f_img = self.fc_img(self.conv(depth_crop))
        f_z = self.fc_z(z)
        return self.head(torch.cat([f_img, f_z], dim=1)).squeeze(1)


class GraspDataset(Dataset):
    """Placeholder dataset. Replace with grasp-aligned crops, z values, and labels."""

    def __init__(self, n=4000, seed=0):
        rng = np.random.default_rng(seed)
        self.crops = rng.normal(size=(n, 1, 32, 32)).astype(np.float32)
        self.z = rng.uniform(0.0, 1.0, size=(n, 1)).astype(np.float32)
        # Synthetic rule so the model has something learnable (for demonstration only)
        center_flatness = -self.crops[:, 0, 12:20, 12:20].std(axis=(1, 2))
        logits = 3.0 * center_flatness + 0.5 * (0.5 - np.abs(self.z[:, 0] - 0.5))
        probs = 1.0 / (1.0 + np.exp(-logits))
        self.y = (rng.uniform(size=n) < probs).astype(np.float32)

    def __len__(self):
        return len(self.y)

    def __getitem__(self, i):
        return self.crops[i], self.z[i], self.y[i]


def train(model, loader, epochs=10, lr=1e-3, pos_weight=None, device="cpu"):
    model.to(device)
    opt = torch.optim.Adam(model.parameters(), lr=lr, weight_decay=1e-5)
    pw = torch.tensor([pos_weight], device=device) if pos_weight else None
    loss_fn = nn.BCEWithLogitsLoss(pos_weight=pw)
    for ep in range(epochs):
        model.train()
        total = 0.0
        for crop, z, y in loader:
            crop, z, y = crop.to(device), z.to(device), y.to(device)
            opt.zero_grad()
            loss = loss_fn(model(crop, z), y)
            loss.backward()
            opt.step()
            total += loss.item() * len(y)
        print(f"epoch {ep + 1:02d}  loss {total / len(loader.dataset):.4f}")


@torch.no_grad()
def evaluate(model, loader, device="cpu"):
    model.eval()
    ps, ys = [], []
    for crop, z, y in loader:
        p = torch.sigmoid(model(crop.to(device), z.to(device))).cpu().numpy()
        ps.append(p)
        ys.append(y.numpy())
    p, y = np.concatenate(ps), np.concatenate(ys)
    return {
        "auc": roc_auc_score(y, p),
        "ap": average_precision_score(y, p),
        "acc@0.5": float(((p > 0.5) == (y > 0.5)).mean()),
    }


def cem_refine(score_fn, mean, std, n_samples=200, n_elite=20, iters=4, rng=None):
    """Cross-Entropy Method over grasp parameters (e.g., [x, y, theta, z]).
    score_fn: maps an (n, d) array of grasp parameters to an (n,) array of scores."""
    rng = rng or np.random.default_rng(0)
    mean, std = np.asarray(mean, float), np.asarray(std, float)
    for _ in range(iters):
        samples = rng.normal(mean, std, size=(n_samples, mean.size))
        scores = score_fn(samples)
        elite = samples[np.argsort(scores)[-n_elite:]]
        mean, std = elite.mean(axis=0), elite.std(axis=0) + 1e-6
    return mean


if __name__ == "__main__":
    torch.manual_seed(0)
    train_set, val_set = GraspDataset(4000, seed=0), GraspDataset(1000, seed=1)
    train_loader = DataLoader(train_set, batch_size=64, shuffle=True)
    val_loader = DataLoader(val_set, batch_size=256)

    model = GraspQualityNet()
    pos_frac = float(train_set.y.mean())
    train(model, train_loader, epochs=8, pos_weight=(1 - pos_frac) / max(pos_frac, 1e-6))
    print(evaluate(model, val_loader))
```

**Output**

Illustrative console output (the numbers depend on the random seed, the placeholder data, and the hardware, and do not reflect real grasp performance):

```text
epoch 01  loss 0.9012
epoch 02  loss 0.8455
...
epoch 08  loss 0.7210
{'auc': 0.71, 'ap': 0.74, 'acc@0.5': 0.66}
```

---

### Handling Class Imbalance

If grasp success is rare in the sampled candidates, three common remedies apply:

- **Weighted loss:** set `pos_weight` to the ratio of negatives to positives (shown above).
- **Focal loss:** down-weights easy examples.

$$\mathcal{L}_{focal} = -\alpha_t (1 - p_t)^{\gamma} \log p_t, \quad p_t = \begin{cases} \hat{p} & y = 1 \\ 1-\hat{p} & y = 0 \end{cases}$$

- **Resampling:** balance mini-batches or oversample hard negatives, such as grasps near edges or on thin features.

Weighting shifts the model's output probabilities away from true frequencies. If calibrated probabilities are needed afterward, recalibrate on an unweighted validation set.

---

### Uncertainty and Calibration

A grasp planner often thresholds on predicted probability (for example, execute only if $\hat{p} > 0.9$), so the score must be meaningful. Neural networks tend to be overconfident, and calibration should be checked, not assumed.

**Expected Calibration Error (ECE)** partitions predictions into $M$ bins $B_m$:

$$\mathrm{ECE} = \sum_{m=1}^{M} \frac{|B_m|}{n} \left| \mathrm{acc}(B_m) - \mathrm{conf}(B_m) \right|$$

where $\mathrm{acc}(B_m)$ is the empirical success rate in bin $m$ and $\mathrm{conf}(B_m)$ is the mean predicted probability.

**Methods to improve reliability:**

- **Temperature scaling:** divide logits by a scalar $T$ fit on a validation set.
- **Deep ensembles:** average predictions of several independently trained networks. The variance across members serves as an epistemic uncertainty signal.
- **Monte Carlo dropout:** keep dropout active at inference and average over stochastic passes.
- **Conformal or threshold-based gating:** choose the execution threshold from a held-out set to meet a target precision.

```python
def fit_temperature(logits, labels, iters=200, lr=0.05):
    """logits, labels: 1D torch tensors from a held-out validation set."""
    log_T = torch.zeros(1, requires_grad=True)
    opt = torch.optim.Adam([log_T], lr=lr)
    for _ in range(iters):
        opt.zero_grad()
        loss = F.binary_cross_entropy_with_logits(logits / log_T.exp(), labels)
        loss.backward()
        opt.step()
    return log_T.exp().item()
```

---

### Evaluation Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Accuracy | Fraction of correct binary predictions at a threshold | Quick check, misleading under imbalance |
| Precision | $TP/(TP+FP)$ | Cost of a failed grasp (damage, cycle time) |
| Recall | $TP/(TP+FN)$ | Avoiding missed feasible grasps |
| AUC-ROC | Ranking quality across thresholds | Threshold-free comparison |
| Average Precision | Area under precision-recall curve | Better than AUC under imbalance |
| ECE / Brier score | Calibration quality | Probability-based decisions |
| Grasp success rate | Successful lifts / physical attempts | The deployment metric |
| Clutter clearance rate | Objects removed / objects in bin | Whole-task performance |
| Picks per hour | Throughput | Industrial relevance |

Offline metrics (AUC, AP) do not guarantee physical success. A model can rank well but still choose unreachable or collision-prone grasps if the motion planner is not part of the evaluation. Always validate with physical trials on objects excluded from training.

**Example**

A worked metric calculation on 200 physical grasp trials, with the model's decision threshold set at $\hat{p} \ge 0.5$:

|  | Actual success | Actual failure |
| --- | --- | --- |
| Predicted success | TP = 120 | FP = 10 |
| Predicted failure | FN = 20 | TN = 50 |

- Base success rate: $(120 + 20)/200 = 0.70$
- Accuracy: $(120 + 50)/200 = 0.85$
- Precision: $120/130 \approx 0.923$
- Recall: $120/140 \approx 0.857$

Executing only grasps predicted as successes yields a success rate of about 92.3% over the executed set, compared with 70% for random selection. The cost is that roughly 14.3% of feasible grasps (the FN fraction of true successes) are skipped, which matters when candidates are scarce.

---

### Sim-to-Real Transfer

Models trained on simulated depth often degrade on real sensors. Common countermeasures:

- **Sensor noise modeling:** inject Gaussian noise, multiplicative speckle, missing-depth dropout (holes), and edge artifacts into synthetic depth maps.
- **Domain randomization:** vary object scale, friction, mass, camera pose, lighting (for RGB), and clutter density.
- **Depth-only inputs:** depth often transfers better than RGB because it is less sensitive to texture and lighting. [Inference] This holds mainly for opaque, diffusely reflecting objects.
- **Fine-tuning on a small real dataset:** collect a few thousand real grasps and adapt the final layers.
- **Domain adaptation:** adversarial or self-supervised alignment of feature distributions between simulated and real data.
- **Hybrid labels:** pre-train on analytic labels and fine-tune on real outcomes.

Physical effects that typically remain unmodeled include object deformation, internal mass distribution, surface contamination, and finger compliance. These are principal sources of residual error.

---

### End-Effector-Specific Considerations

#### Parallel-jaw grippers

- Key features: local surface normals at the two contact points, the antipodality angle with respect to the friction cone, and clearance for finger insertion.
- Common failure modes: slip due to low friction, rotation about the grasp axis (the object pivots between pads), and collision of fingers with neighboring objects.
- Input choice: grasp-aligned depth crops that include the finger footprint help the network detect collisions.

#### Suction cups

- Key features: surface flatness within the cup footprint, normal alignment, and absence of holes or fine texture.
- Common failure modes: leakage at seal edges, porous or deformable surfaces, and insufficient holding force for heavy items.
- Labels often derive from a spring-based seal model plus a wrench resistance check. A vacuum pressure sensor reading provides a direct real-world success signal.

#### Multi-fingered hands

- Key features: wrist pose, finger joint configuration, and contact distribution.
- Sampling methods include learned generative models and grasp synergies.
- Evaluator inputs may include the hand's kinematic state in addition to the object representation.

#### Tactile feedback

- Tactile prediction targets slip and stability after contact, enabling a regrasp or force adjustment before lift.
- Data collection requires physical contact trials, so datasets are usually smaller than simulated ones.

---

### Integration into a Robot Stack

**Typical ROS-style data flow:**

1. Perception node publishes a segmented point cloud or depth image.
2. Candidate generator publishes a list of grasp hypotheses.
3. Scoring service (batched GPU inference) returns probabilities.
4. Selection logic filters by threshold, reachability (inverse kinematics), and collision.
5. Motion planner executes the approach, grasp, and lift.
6. Verification node returns the outcome, which is logged for retraining.

**Engineering practices:**

- Batch all candidate crops into a single forward pass to keep latency low.
- Export the model to an optimized runtime (for example, ONNX or TensorRT) and measure latency on the target hardware.
- Version the model, data snapshot, and calibration parameters together.
- Log the predicted probability alongside the outcome for each executed grasp, since this enables continuous monitoring of calibration drift.
- Define a fallback policy (for example, a heuristic grasp or human assistance) for cases where no candidate exceeds the threshold.

---

### Common Failure Modes and Pitfalls

- **Distribution shift:** novel object categories, new lighting, or a different bin or gripper pad material. Monitor input statistics and prediction entropy.
- **Transparent and specular objects:** depth sensors often return missing or incorrect values, so the network sees corrupted geometry.
- **Label leakage:** if the same object appears in training and test splits under different poses, the reported metrics overstate generalization.
- **Selection bias:** models trained only on planner-selected grasps are poorly informed about low-scoring regions.
- **Over-reliance on a single metric:** high AUC does not imply that the top-ranked grasp is safe to execute.
- **Ignoring kinematics:** a high-scoring grasp that is unreachable or in collision wastes the planner's candidate budget. Scoring and feasibility filtering should be evaluated together.
- **Threshold drift after retraining:** recalibrate the execution threshold whenever the model or data changes.

Behavior of these systems varies with sensors, hardware, object sets, and implementation details, so results from published work should be validated in the target environment.

---

### Design Checklist

1. Define success (lift, hold, shake, place) and the verification method.
2. Choose the grasp parameterization that matches the end-effector and task.
3. Select the label source: analytic, simulated physics, real trials, or a hybrid.
4. Build splits that hold out objects, not just grasps.
5. Train with an imbalance-aware loss and appropriate data augmentation (sensor noise, rotations aligned to the grasp frame).
6. Calibrate probabilities on a held-out set and report ECE alongside AUC and AP.
7. Evaluate on physical trials with unseen objects, reporting success rate with confidence intervals.
8. Deploy with a fallback strategy, outcome logging, and a retraining loop.

---

**Conclusion**

Machine learning for grasp success prediction turns raw perception and a grasp hypothesis into an actionable probability. It lets a planner choose among many candidates without an exact object model. Simulation-trained evaluators offer scale and low cost, real-world self-supervised models capture deployment-specific physics, and tactile models extend prediction into the contact phase. Reliable deployment depends on careful label definition, held-out object evaluation, calibration, and integration with reachability and collision checks.

**Related Topics**

- Grasp pose generation with generative models (VAEs, diffusion models)
- Antipodal grasp sampling and analytic grasp quality metrics
- Tactile sensing and slip detection for in-hand stability
- Reinforcement learning for closed-loop grasping (off-policy Q-learning)
- Sim-to-real transfer and domain randomization for manipulation
- Suction grasp modeling and seal quality estimation
- Uncertainty estimation and out-of-distribution detection in robot learning
- Self-supervised data collection and active learning for grasping
- Multi-fingered dexterous grasp synthesis
- Integration of grasp scoring with motion planning and bin-picking cell design
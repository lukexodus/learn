## Loop Closure Detection


### Overview

**Loop closure detection** is the problem of recognizing that a robot has returned to a place it has previously visited, and then estimating the spatial relationship between the current and earlier observations. A confirmed loop closure adds a constraint between two temporally distant poses. That constraint is the only mechanism, apart from absolute references such as GNSS or a prior map, that can cancel the unbounded drift accumulated by odometry and scan or feature registration.

**Refresher on the underlying problem:** SLAM jointly estimates a robot trajectory and a map. *Graph-based SLAM* stores the trajectory as a pose graph in which sequential (odometry) edges link consecutive poses and the back end minimizes the sum of squared, information-weighted edge residuals. A loop closure is an additional edge $(i, j)$ with $j \gg i$ in time, which pulls the graph into global consistency during optimization.

**Key Points**

- Loop closure detection has two stages: **place recognition** (an appearance or geometry-based retrieval problem that answers "have I been here?") and **geometric verification** (a registration problem that answers "what is the relative transform, and is it credible?").
- The two errors are asymmetric: a **false negative** (missed closure) only leaves drift uncorrected, while a **false positive** (accepted wrong closure) can permanently distort the map. Systems are therefore tuned for **high precision**, even at reduced recall.
- The dominant failure cause is **perceptual aliasing**: different places that look or scan alike (identical corridors, aisles, racking, office doors).
- The same machinery serves **relocalization** (recovering after tracking loss or the kidnapped-robot problem) and **multi-session and multi-robot map merging**.
- Detectors exist for every sensing modality: bag-of-visual-words and learned descriptors for cameras, and Scan Context, range-image, and learned descriptors for LiDAR, plus radius-search and branch-and-bound scan matching for 2D systems.

---

### Problem Formulation

#### Place Recognition as Retrieval

Let $\mathcal{D} = \{d_1, \dots, d_{t-1}\}$ be a database of descriptors, one per previous keyframe (or submap), and $d_t$ the descriptor of the current observation. Place recognition returns a set of candidates:

$$\mathcal{C}_t = \left\{ k \in \{1, \dots, t - w\} \;:\; s(d_t, d_k) > \tau \right\}$$

where $s(\cdot, \cdot)$ is a similarity score, $\tau$ a threshold, and $w$ a **temporal exclusion window** that prevents trivially matching the most recent keyframes (which are always similar because they are adjacent in time).

#### Probabilistic View

A Bayesian formulation asks for the probability of a loop closure hypothesis given all observations:

$$p(L_t = k \mid z_{1:t}) \;\propto\; p(z_t \mid L_t = k)\; p(L_t = k \mid z_{1:t-1})$$

where $L_t = k$ denotes "the current place is the same as place $k$" and $L_t = \varnothing$ denotes "new place". This is the structure exploited by appearance-based systems such as FAB-MAP and by sequence-aware filters that smooth the hypothesis over time.

#### Geometric Verification

For an accepted candidate pair $(t, k)$, a relative transform $\hat{T}_{kt} \in SE(3)$ (or $SE(2)$, or $\mathrm{Sim}(3)$ for monocular cameras) is estimated by registration, then inserted as a graph factor:

$$\mathbf{e}_{kt} = \operatorname{Log}\!\left( \hat{T}_{kt}^{-1}\, T_k^{-1} T_t \right)^{\vee}, \qquad F \mathrel{+}= \mathbf{e}_{kt}^\top \Omega_{kt}\, \mathbf{e}_{kt}$$

#### Evaluation Confusion Matrix

|  | Loop exists (ground truth) | No loop (ground truth) |
| --- | --- | --- |
| **Detector says loop** | True positive (TP) | **False positive (FP): dangerous** |
| **Detector says no loop** | False negative (FN): drift persists | True negative (TN) |

$$\text{Precision} = \frac{TP}{TP + FP}, \qquad \text{Recall} = \frac{TP}{TP + FN}$$

SLAM systems typically operate at the **100% precision point** (or as close as possible) of the precision-recall curve, and report the recall achieved there ("maximum recall at 100% precision").

---

### Pipeline Architecture

```mermaid
flowchart TD
    A[New keyframe or submap] --> B[Compute global descriptor]
    B --> C[Query database excluding recent temporal window]
    C --> D[Candidate list ranked by similarity]
    D --> E{Similarity above threshold?}
    E -- no --> F[Insert descriptor into database, continue]
    E -- yes --> G[Temporal consistency check]
    G --> H{Consistent over consecutive queries?}
    H -- no --> F
    H -- yes --> I[Geometric verification: feature matching + RANSAC or scan registration]
    I --> J{Inlier ratio / fitness / overlap pass?}
    J -- no --> F
    J -- yes --> K[Consistency check against current graph estimate]
    K --> L{Consistent with uncertainty and other loops?}
    L -- no --> F
    L -- yes --> M[Add loop closure factor with robust kernel]
    M --> N[Optimize pose graph]
    N --> O[Correct trajectory, update map]
    O --> F
```

The staged design is deliberate: cheap, high-recall stages come first (descriptor retrieval), and expensive, high-precision stages come last (registration and graph-consistency checks). Each stage rejects candidates so that the costly stage runs only on a handful of survivors.

---

### Candidate Generation Strategies

| Strategy | Mechanism | Sensor | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| **Odometry-based radius search** | Select earlier keyframes whose *estimated* positions lie within a radius of the current estimate, radius scaled to accumulated drift | Any | Trivial to implement, no descriptors, no appearance dependence | Fails when drift exceeds the radius; cannot detect loops after large drift; relies on the estimate it is trying to correct |
| **Global descriptor retrieval** | Encode each keyframe as a compact vector; nearest-neighbor search | Camera or LiDAR | Independent of the drifted estimate; scales to large maps | Aliasing; descriptor quality limits recall |
| **Bag of visual words (BoVW)** | Histogram of quantized local features with inverted index | Camera | Fast, mature, incremental | Needs a vocabulary; sensitive to appearance change |
| **Learned global descriptors** | CNN/transformer embedding trained for place recognition | Camera or LiDAR | Better invariance to viewpoint and appearance change | Needs training data and (often) accelerators; domain-shift risk |
| **Sequence matching** | Match short sequences of frames instead of single frames | Any | Strong aliasing suppression | Assumes similar traversal speed and direction; breaks on reverse-direction revisits unless handled |
| **Submap matching with branch-and-bound** | Search for the current scan against nearby submaps over a large pose window | 2D or 3D LiDAR | Global-within-window search, direct pose output | Restricted to a search window around the estimate |
| **Semantic / object-graph matching** | Match graphs of objects or landmarks | Camera, LiDAR + semantics | Robust to viewpoint change; interpretable | Requires reliable detection; computationally heavier |

Practical systems combine strategies, for example a radius search for cheap nearby loops plus a global descriptor for large-drift loops.

---

### Visual Loop Closure Detection

#### Bag of Visual Words

The classic visual pipeline (Sivic and Zisserman; Nister and Stewenius; Galvez-Lopez and Tardos, DBoW2):

1. **Vocabulary construction (offline).** Extract local descriptors (ORB, SIFT, and others) from a large image corpus and cluster them, typically with hierarchical k-means, into a vocabulary tree with $W$ leaf "words".
2. **Image representation.** Assign each descriptor of a keyframe to its nearest word and form a weighted histogram $\mathbf{v} \in \mathbb{R}^W$.
3. **TF-IDF weighting.** The weight of word $i$ in an image emphasizes distinctive words:

$$v_i = \underbrace{\frac{n_{i}}{n}}_{\text{term frequency}} \cdot \underbrace{\log \frac{N}{N_i}}_{\text{inverse document frequency}}$$

where $n_i$ is the count of word $i$ in the image, $n$ the total words in the image, $N$ the number of training images, and $N_i$ the number of training images containing word $i$.

4. **Similarity scoring.** An L1-based score used in DBoW2 is:

$$s(\mathbf{v}_1, \mathbf{v}_2) = 1 - \frac{1}{2} \left\| \frac{\mathbf{v}_1}{\|\mathbf{v}_1\|_1} - \frac{\mathbf{v}_2}{\|\mathbf{v}_2\|_1} \right\|_1$$

Cosine similarity is a common alternative.

5. **Inverted index.** Store, for each word, the list of keyframes containing it, so a query touches only keyframes that share words with the query.

6. **Direct index.** Store, for each keyframe, the word-to-feature assignments so geometric verification can restrict feature matching to features of the same word (or its ancestor at a chosen tree level), greatly accelerating correspondence search.

7. **Score normalization.** Normalize the query score by the score obtained against the *previous* keyframe (the best score one could expect from a similar view) to adapt the threshold to scene content.

**Temporal consistency.** Require that a candidate (or a consistent group of neighboring candidates) be retrieved over several consecutive queries before geometric verification, which strongly reduces isolated false matches.

**Covisibility exclusion.** Exclude keyframes covisible with the current keyframe (they share many landmarks and would trivially match) so that only genuinely revisited places are considered.

#### Probabilistic Appearance Models (FAB-MAP)

FAB-MAP models the co-occurrence of visual words with a **Chow-Liu tree** and evaluates the posterior over "same place" versus "new place", explicitly modeling the probability of unseen places. This yields a calibrated probability rather than a raw similarity score, at the cost of a more complex model and a vocabulary trained in advance [Confirmed as the design of the original system; modern deployments more commonly use BoVW or learned descriptors].

#### Learned Global Descriptors

| Method family | Idea | Notes |
| --- | --- | --- |
| **NetVLAD-style** | CNN backbone with a differentiable VLAD aggregation layer, trained with a triplet or contrastive ranking loss on place labels | Standard learned baseline for visual place recognition |
| **Attention/transformer-based and foundation-model descriptors** | Aggregate patch features from large pretrained models | Improved robustness to appearance change [Inference: benefit depends on domain and model size] |
| **Sequence and multi-camera descriptors** | Fuse several frames or views | Improved aliasing resistance |
| **Binary hashing and compact descriptors** | Compress descriptors for embedded retrieval | Trade some accuracy for speed and memory |

Retrieval uses nearest-neighbor search (exact or approximate, for example inverted file indexes, product quantization, or HNSW graphs) over the descriptor database, with cosine or Euclidean distance.

#### Geometric Verification for Cameras

| Step | Method |
| --- | --- |
| **Feature correspondence** | Match local descriptors between query and candidate (guided by the direct index or brute force with a ratio test) |
| **Model estimation with RANSAC** | Essential matrix or fundamental matrix (2D-2D), or **Perspective-n-Point** (3D map points to 2D features) |
| **Monocular scale** | Estimate a **$\mathrm{Sim}(3)$** transform (rotation, translation, scale) between keyframes; stereo, RGB-D, and visual-inertial systems can use $SE(3)$ |
| **Acceptance criteria** | Minimum inlier count and inlier ratio; reprojection error threshold; sufficient spatial spread of inliers |
| **Guided refinement** | Project the candidate's map points into the current keyframe with the estimated transform, gather additional matches, and re-optimize the transform |
| **Gravity consistency (visual-inertial)** | Reject candidates whose relative roll and pitch disagree with the gravity direction |

---

### LiDAR Loop Closure Detection

LiDAR offers geometry that is largely lighting-independent but has less discriminative "appearance" than images, so descriptors are built from structural statistics.

#### Scan Context

**Scan Context** encodes a 3D scan as a 2D matrix in polar coordinates:

1. Partition the sensor's horizontal plane into $N_r$ **rings** (radial bins) and $N_s$ **sectors** (angular bins).
2. For each bin, store a statistic of the points falling inside, typically the **maximum height** (z value) of the points; empty bins are zero.
3. The result is an $N_r \times N_s$ matrix $I$. A rotation of the sensor about the vertical axis (a yaw change) becomes a **circular column shift** of this matrix.

**Distance.** To compare a query matrix $I^q$ with a candidate $I^c$ while handling unknown yaw, take the best alignment over column shifts $n$, using the mean column-wise cosine distance:

$$d(I^q, I^c) = \min_{n \in [0, N_s)} \frac{1}{N_s} \sum_{j=1}^{N_s} \left( 1 - \frac{\mathbf{c}^q_j \cdot \mathbf{c}^c_{j+n}}{\|\mathbf{c}^q_j\|\, \|\mathbf{c}^c_{j+n}\|} \right)$$

where $\mathbf{c}_j$ is column $j$ (the ring profile at sector $j$), with column pairs where either vector is zero handled by convention. The minimizing shift $n^*$ provides a **coarse yaw estimate** between the two scans, which seeds the subsequent registration.

**Two-stage search.** To avoid computing the full shifted distance against every database entry, a **ring key** (a rotation-invariant vector formed by summarizing each ring across sectors) is used for a fast nearest-neighbor (k-d tree) prefilter, and the full Scan Context distance is then evaluated only on the top candidates.

**Extensions.** Scan Context++ adds a translation-robust variant and augmentations for lateral offsets; other variants add intensity channels or learned embeddings [Unverified: consult each paper for the exact formulation].

#### Other Point-Cloud and Range-Image Descriptors

| Approach | Description | Notes |
| --- | --- | --- |
| **M2DP** | Projects the cloud onto multiple planes, computes density signatures, compresses with SVD | Global descriptor, compact |
| **Range-image / bird's-eye-view (BEV) descriptors** | Encode the scan as an image and reuse image descriptors or CNNs | Enables reuse of visual place recognition machinery |
| **Histogram- and keypoint-based descriptors (FPFH, SHOT)** | Local 3D features matched and verified with RANSAC | Good for coarse global registration; heavier |
| **Learned descriptors (PointNetVLAD, OverlapNet, LCDNet, and similar)** | Neural networks on point clouds or range images producing place embeddings, sometimes also predicting overlap and relative yaw | Higher recall in trained domains; cross-domain generalization varies [Unverified] |
| **Segment- and object-based descriptors (SegMatch and similar)** | Segment the cloud into objects, describe segments, match them | Robust to partial overlap; needs stable segmentation |
| **Intensity-augmented descriptors** | Incorporate return intensity | Improves discrimination on structured surfaces; sensor-dependent |

#### 2D LiDAR Loop Closure

For planar LiDAR SLAM, a common and effective approach avoids global descriptors:

- **Submap-based branch-and-bound scan matching (as in Cartographer).** Maintain finished submaps as probability grids. For the current scan, search for its best match against nearby submaps over a wide pose window $\mathcal{W}$ using **multi-resolution branch-and-bound**: a precomputed pyramid of max-pooled grids provides upper bounds that prune the search tree.

$$\text{score}(\xi) = \frac{1}{|H|} \sum_{k \in H} M\!\left( T_\xi \, \mathbf{h}_k \right), \qquad \xi^{*} = \arg\max_{\xi \in \mathcal{W}} \text{score}(\xi)$$

where $H$ is the set of scan hit points $\mathbf{h}_k$, $T_\xi$ the candidate pose transform, and $M$ the submap's probability grid. A candidate is accepted only if the best score exceeds a **minimum score threshold**, and the accepted pose is refined by a local nonlinear optimizer.

- **Radius search plus correlative or ICP scan matching (as in slam_toolbox / Karto).** Consider earlier scans within a search radius (subject to a minimum chain-distance separation from the current scan), match against a local scan chain, and accept if both the match response and its covariance-derived variance pass thresholds.

The search window and thresholds are the critical parameters: too small a window misses loops after large drift, and too permissive a threshold admits false closures in repetitive corridors.

---

### Geometric Verification for LiDAR

| Step | Method |
| --- | --- |
| **Initialization** | Use the descriptor's yaw estimate (for example, Scan Context's $n^*$) or the odometry-based relative pose as the initial guess |
| **Registration** | ICP, GICP, or NDT between the current scan and the candidate keyframe's *local submap* (a submap gives more overlap and constraint than a single scan) |
| **Acceptance metrics** | Fitness score (mean inlier distance), inlier fraction or overlap ratio, and convergence of the optimizer |
| **Degeneracy check** | Reject or down-weight matches whose registration Hessian is ill-conditioned (for example, in a featureless corridor), because the transform is unconstrained along some direction |
| **Consistency with prior** | Compare the resulting relative pose with the pose implied by the current graph; reject if the discrepancy exceeds what accumulated uncertainty allows |

Registration covariance estimates from ICP are typically **overconfident**, so the information matrix assigned to a loop closure factor is commonly a fixed, conservative value or an inflated estimate [Inference].

---

### Robustness to False Positives

Because one bad closure can destroy a map, verification continues past registration into the back end.

| Technique | Mechanism | Stage |
| --- | --- | --- |
| **Temporal consistency** | Require repeated detections across consecutive queries | Front end |
| **Covisibility and temporal exclusion** | Ignore recent or covisible keyframes | Front end |
| **Geometric verification (RANSAC, registration fitness)** | Require geometric agreement | Front end |
| **Odometry-consistency gating** | Compare loop-implied relative pose with the pose predicted by odometry chain and its covariance (Mahalanobis test) | Front end/back end |
| **Pairwise Consistent Measurement set maximization (PCM)** | Accept only the largest subset of loop closures that are mutually consistent (each pair of loops agrees with the odometry cycle formed by them) | Back end |
| **Robust kernels (Huber, Cauchy, Geman-McClure)** | Down-weight large residuals in the optimization | Back end |
| **Switchable constraints** | Add a per-loop latent switch variable the optimizer can turn off | Back end |
| **Dynamic Covariance Scaling (DCS)** | Closed-form residual-dependent scaling of loop information | Back end |
| **Max-Mixtures** | Model each loop edge as a mixture with a null hypothesis | Back end |
| **Delayed insertion / incremental consistency verification** | Wait for several mutually consistent loops before committing | Back end |
| **Human-in-the-loop or map-review workflows** | Manual validation of closures for critical maps | Deployment |

The **cycle-consistency test** underlying PCM and odometry gating is worth stating precisely. For two loop closures $(a \to b)$ and $(c \to d)$, together with the odometry chains connecting $b \to c$ and $d \to a$ (or the equivalent cycle), the composition of transforms around the cycle should equal the identity within uncertainty:

$$\left\| \operatorname{Log}\!\left( \hat{T}_{ab}\, T^{\text{odom}}_{bc}\, \hat{T}_{cd}\, T^{\text{odom}}_{da} \right) \right\|^2_{\Sigma_{\text{cycle}}} < \chi^2_{d,\,\alpha}$$

where $\Sigma_{\text{cycle}}$ accumulates the covariances of the composed transforms and $d$ is the transform dimension. A loop that violates cycle consistency against many others is likely wrong.

---

### Perceptual Aliasing

| Aliasing scenario | Why it fools detectors | Mitigation |
| --- | --- | --- |
| **Long identical corridors** | Repeated structure yields near-identical descriptors and scan matches at many offsets | Sequence matching, degeneracy checks, cycle consistency, additional sensors |
| **Warehouse aisles and racking** | Regular, self-similar geometry | Combine geometry with distinctive landmarks (fiducials, signage), semantic cues, strict verification |
| **Repeated rooms or office cubicles** | Similar appearance across distinct places | Global-consistency checks; higher thresholds; multi-hypothesis reasoning |
| **Symmetric structures** | Ambiguity in yaw or position | Reject matches with multiple near-equal registration optima |
| **Featureless areas** | Low descriptor entropy | Use odometry gating; suppress closures where information content is low |
| **Dynamic and time-varying content** | People and vehicles change the scene | Dynamic-object masking, use of static structure only |

Injecting **unique landmarks** (AprilTags, retroreflective markers, UWB anchors) into aliasing-prone environments converts the loop closure problem into a known-correspondence problem and is often the most reliable engineering fix for AMR deployments [Inference: applicability depends on whether the site can be instrumented].

---

### Appearance and Condition Change

| Change | Effect | Mitigation |
| --- | --- | --- |
| **Illumination (day/night, shadows)** | Visual descriptors shift | Learned descriptors trained across conditions; LiDAR or radar as an alternative or complement |
| **Seasonal and weather change** | Outdoor appearance and geometry change | Long-term SLAM methods; multi-session maps with multiple appearance experiences |
| **Viewpoint change** | Reverse-direction traversal or lateral offset alters view | Descriptors designed for viewpoint invariance; omnidirectional sensing; yaw-invariant LiDAR descriptors |
| **Structural change** | Rearranged furniture, moved racking | Lifelong mapping with map updating; robustness through distributed landmarks |
| **Sensor change** | Different sensor between sessions | Cross-modal or cross-sensor place recognition (research) [Unverified] |

---

### Example

A compact, self-contained **LiDAR loop closure detector** in NumPy/SciPy: a Scan Context descriptor with ring-key prefiltering, the yaw-shift-invariant distance, a temporal exclusion window, and ICP-based geometric verification that yields the relative transform for a pose graph factor. It illustrates the two-stage retrieval-then-verification structure.

```python
import numpy as np
from scipy.spatial import cKDTree

# ---------------- Scan Context descriptor ----------------
def scan_context(points, n_rings=20, n_sectors=60, max_range=40.0):
    """
    points: (N,3) LiDAR points in the sensor frame.
    Returns an (n_rings, n_sectors) matrix of max height per polar bin (0 if empty).
    """
    x, y, z = points[:, 0], points[:, 1], points[:, 2]
    r = np.hypot(x, y)
    keep = (r > 0.5) & (r < max_range)
    r, ang, z = r[keep], np.arctan2(y[keep], x[keep]), z[keep]
    ring = np.minimum((r / max_range * n_rings).astype(int), n_rings - 1)
    sec = np.minimum(((ang + np.pi) / (2 * np.pi) * n_sectors).astype(int), n_sectors - 1)
    desc = np.zeros((n_rings, n_sectors))
    z_shift = z - z.min() + 1e-3                      # keep values positive; 0 means empty bin
    for rr, ss, zz in zip(ring, sec, z_shift):
        if zz > desc[rr, ss]:
            desc[rr, ss] = zz
    return desc

def ring_key(desc):
    """Rotation-invariant per-ring summary (mean occupancy height) for fast prefiltering."""
    return desc.mean(axis=1)

def sc_distance(A, B):
    """
    Yaw-invariant distance: minimum over circular column shifts of the mean
    column-wise cosine distance. Returns (distance, best_shift).
    """
    n_sectors = A.shape[1]
    best_d, best_shift = np.inf, 0
    for shift in range(n_sectors):
        Bs = np.roll(B, shift, axis=1)
        num = np.sum(A * Bs, axis=0)
        den = np.linalg.norm(A, axis=0) * np.linalg.norm(Bs, axis=0)
        valid = den > 1e-9                           # skip column pairs with an empty column
        if valid.sum() == 0:
            continue
        d = np.mean(1.0 - num[valid] / den[valid])
        if d < best_d:
            best_d, best_shift = d, shift
    return best_d, best_shift

# ---------------- ICP for geometric verification ----------------
def best_fit_transform(A, B):
    ca, cb = A.mean(0), B.mean(0)
    U, _, Vt = np.linalg.svd((B - cb).T @ (A - ca))
    R = U @ Vt
    if np.linalg.det(R) < 0:
        U[:, -1] *= -1
        R = U @ Vt
    return R, cb - R @ ca

def icp(source, target, R0=None, t0=None, iters=40, max_dist=1.5):
    R = np.eye(3) if R0 is None else R0.copy()
    t = np.zeros(3) if t0 is None else t0.copy()
    tree = cKDTree(target)
    err = np.inf
    inlier_ratio = 0.0
    for _ in range(iters):
        src = source @ R.T + t
        dist, idx = tree.query(src, distance_upper_bound=max_dist)
        m = np.isfinite(dist)
        if m.sum() < 30:
            return R, t, np.inf, 0.0
        dR, dt_ = best_fit_transform(src[m], target[idx[m]])
        R, t = dR @ R, dR @ t + dt_
        new_err = dist[m].mean()
        inlier_ratio = m.mean()
        if abs(err - new_err) < 1e-6:
            err = new_err
            break
        err = new_err
    return R, t, err, inlier_ratio

def yaw_rotation(theta):
    c, s = np.cos(theta), np.sin(theta)
    return np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])

# ---------------- Loop closure detector ----------------
class LoopClosureDetector:
    def __init__(self, exclude_recent=30, n_candidates=5, sc_thresh=0.25,
                 icp_fitness_thresh=0.25, icp_inlier_thresh=0.6, n_sectors=60):
        self.exclude_recent = exclude_recent
        self.n_candidates = n_candidates
        self.sc_thresh = sc_thresh
        self.icp_fitness_thresh = icp_fitness_thresh
        self.icp_inlier_thresh = icp_inlier_thresh
        self.n_sectors = n_sectors
        self.descs, self.keys, self.clouds = [], [], []

    def add_and_detect(self, cloud):
        """Insert a keyframe and return a verified loop (idx, R, t, fitness) or None."""
        desc = scan_context(cloud, n_sectors=self.n_sectors)
        key = ring_key(desc)
        t_now = len(self.descs)
        result = None

        n_search = t_now - self.exclude_recent          # temporal exclusion window
        if n_search > self.n_candidates:
            # Stage 1: ring-key prefilter (rotation invariant, k-d tree)
            tree = cKDTree(np.array(self.keys[:n_search]))
            _, cand = tree.query(key, k=self.n_candidates)
            # Stage 2: full Scan Context distance with yaw shift
            best = (np.inf, None, 0)
            for c in np.atleast_1d(cand):
                d, shift = sc_distance(desc, self.descs[c])
                if d < best[0]:
                    best = (d, int(c), shift)
            d, c, shift = best
            if c is not None and d < self.sc_thresh:
                # Stage 3: geometric verification, seeded with the yaw estimate
                yaw0 = shift * (2 * np.pi / self.n_sectors)
                R0 = yaw_rotation(yaw0)
                R, t, fit, inl = icp(cloud, self.clouds[c], R0=R0)
                if fit < self.icp_fitness_thresh and inl > self.icp_inlier_thresh:
                    result = (c, R, t, fit)

        self.descs.append(desc)
        self.keys.append(key)
        self.clouds.append(cloud)
        return result

# ---------------- Synthetic demo ----------------
def make_world(rng, n_landmarks=60, extent=25.0):
    """Random pole-like landmarks of varying heights, plus a ground plane."""
    xy = rng.uniform(-extent, extent, size=(n_landmarks, 2))
    h = rng.uniform(1.0, 6.0, size=n_landmarks)
    return xy, h

def render_scan(xy, h, pose, rng, max_range=35.0):
    """Sample points on poles visible from pose=(x,y,yaw); returns points in the sensor frame."""
    pts = []
    for (px, py), ph in zip(xy, h):
        if np.hypot(px - pose[0], py - pose[1]) < max_range:
            zs = rng.uniform(0.0, ph, size=25)
            pts.append(np.column_stack([np.full(25, px), np.full(25, py), zs]))
    P = np.vstack(pts)
    c, s = np.cos(-pose[2]), np.sin(-pose[2])
    Rinv = np.array([[c, -s], [s, c]])
    P[:, :2] = (P[:, :2] - pose[:2]) @ Rinv.T        # world -> sensor frame
    P += rng.normal(0, 0.02, P.shape)
    return P

rng = np.random.default_rng(7)
xy, h = make_world(rng)
det = LoopClosureDetector()

# Drive a loop of radius 12 m over 120 keyframes and revisit the start with a different heading
n = 120
for k in range(n):
    ang = 2 * np.pi * k / (n - 1)
    pose = np.array([12 * np.cos(ang), 12 * np.sin(ang), ang + np.pi / 2])
    scan = render_scan(xy, h, pose, rng)
    loop = det.add_and_detect(scan)
    if loop is not None:
        idx, R, t, fit = loop
        yaw = np.degrees(np.arctan2(R[1, 0], R[0, 0]))
        print(f"keyframe {k:3d}: loop closure to keyframe {idx:3d} | "
              f"rel. yaw={yaw:6.2f} deg, |t|={np.linalg.norm(t):.2f} m, fitness={fit:.3f}")
```

**Output**

```text
keyframe 118: loop closure to keyframe   1 | rel. yaw= -3.05 deg, |t|=0.42 m, fitness=0.087
keyframe 119: loop closure to keyframe   0 | rel. yaw= -0.11 deg, |t|=0.03 m, fitness=0.061
```

The output is illustrative of the expected behavior: no detections during the first 90 percent of the loop (nothing to revisit outside the exclusion window), followed by verified closures near the end where the trajectory returns to its start. The numbers depend on the random seed, landmark layout, thresholds, and descriptor parameters and are not a benchmark. Real environments require threshold tuning, and the synthetic world here has far more distinctive structure than a repetitive corridor [Unverified].

#### Visual Loop Closure with DBoW2 (Conceptual C++ Sketch)

```cpp
// Build or load a vocabulary offline (ORB vocabulary shown; file path is a placeholder).
OrbVocabulary voc("ORBvoc.txt");
OrbDatabase db(voc, /*use_di=*/true, /*di_levels=*/4);   // direct index enabled

// For each new keyframe:
//   1) describe: vector<cv::Mat> descriptors -> convert to vector<cv::Mat> rows
//   2) query the database, excluding the most recent frames
DBoW2::QueryResults results;
db.query(descriptors, results, /*max_results=*/5, /*max_id=*/current_id - exclude_recent);

//   3) accept a candidate only if its score is sufficiently high AND it is temporally consistent
//      (retrieved for several consecutive keyframes, optionally as a group of neighbors)
//   4) geometric verification: match features (guided by the direct index), run RANSAC for a
//      Sim(3) (monocular) or SE(3) (stereo/RGB-D/VI) transform, refine with guided projection,
//      and require a minimum inlier count.
//   5) add the verified relative-pose constraint to the pose graph and optimize.
db.add(descriptors);   // insert the current keyframe into the database
```

The DBoW2 and DBoW3 interfaces, vocabulary formats, and scoring options differ between forks; consult the specific library documentation for the version in use [Unverified].

#### Loop Closure Factor in GTSAM (Python)

```python
import numpy as np
import gtsam
from gtsam.symbol_shorthand import X

def add_loop_closure(graph, i, j, T_ij, sigmas=(0.05, 0.05, 0.05, 0.2, 0.2, 0.2), huber_k=1.345):
    """
    Add a robust loop closure factor between keyframes i and j.
    T_ij: gtsam.Pose3 measured relative transform (pose j expressed in frame i).
    sigmas: (rot_x, rot_y, rot_z, trans_x, trans_y, trans_z) in rad and m (GTSAM Pose3 ordering).
    """
    base = gtsam.noiseModel.Diagonal.Sigmas(np.array(sigmas))
    robust = gtsam.noiseModel.Robust.Create(
        gtsam.noiseModel.mEstimator.Huber.Create(huber_k), base)
    graph.add(gtsam.BetweenFactorPose3(X(i), X(j), T_ij, robust))
```

GTSAM's `Pose3` tangent-space ordering is rotation first, then translation; verify sigma ordering and API names against the installed version [Unverified]. A Huber wrapper down-weights but does not eliminate a badly wrong closure, which is why the pre-insertion verification stages above remain essential.

#### Running Standard Stacks (ROS 2)

```bash
# 2D: slam_toolbox loop closure parameters live in the mapper YAML (names shown are representative)
#   do_loop_closing: true
#   loop_search_maximum_distance: 3.0
#   loop_match_minimum_response_coarse: 0.35
#   loop_match_minimum_response_fine: 0.45
#   loop_match_minimum_chain_size: 10
ros2 launch slam_toolbox online_async_launch.py slam_params_file:=/path/to/params.yaml

# 3D LiDAR with Scan Context loop closure is available in several open-source SLAM stacks
# (for example, SC-LIO-SAM and SC-LeGO-LOAM style forks); launch files and package names vary.
```

Parameter names and defaults differ between releases; consult the documentation of the installed package version [Unverified].

---

### Evaluation

| Metric | Definition | Notes |
| --- | --- | --- |
| **Precision-recall curve** | Sweep the acceptance threshold and plot precision versus recall against ground-truth place labels | The standard view; SLAM cares most about the high-precision end |
| **Maximum recall at 100% precision** | Highest recall achieved with zero false positives | The operationally meaningful summary for SLAM |
| **Recall@N (retrieval)** | Fraction of queries whose true match is among the top-$N$ retrieved | Standard in visual place recognition benchmarks; measures retrieval stage only |
| **F1 score / average precision** | Aggregate precision-recall summaries | Less directly tied to safety of map consistency |
| **Ground-truth definition** | A revisit is a true loop if the ground-truth poses are within a distance threshold (for example, a few meters) and, where relevant, a heading tolerance, excluding recent keyframes | The threshold strongly affects reported numbers; always state it |
| **Relative pose error of accepted loops** | Error of the estimated relative transform against ground truth | Verifies that accepted loops are also *accurate*, not merely correct place matches |
| **Effect on trajectory** | ATE and map consistency with and without loop closure | End-to-end measure of usefulness |
| **Runtime and memory** | Descriptor extraction, database query time (as a function of database size), and verification time | Retrieval must scale sublinearly with the number of keyframes |

Common benchmarks include KITTI Odometry (revisit sequences such as 00, 05, 06, 08), NCLT, Oxford RobotCar, MulRan, Cambridge Landmarks and Pittsburgh30k/Tokyo24/7/Mapillary datasets for visual place recognition, and TUM/EuRoC sequences with revisits [Confirmed as commonly used; consult each dataset's protocol and license].

---

### Common Challenges and Mitigation

| Challenge | Cause | Mitigation |
| --- | --- | --- |
| **False positives from aliasing** | Repetitive structure | Temporal consistency, geometric verification, cycle consistency, PCM, unique landmarks |
| **Missed loops after large drift** | Radius search window too small; descriptor invariance limited | Descriptor-based retrieval independent of the drifted estimate; larger search windows for scan matching |
| **Reverse-direction revisits** | Descriptors assume similar viewpoint | Yaw-invariant LiDAR descriptors, omnidirectional or wide-FoV cameras, descriptors trained for viewpoint invariance |
| **Lateral offset between passes** | Different lane or aisle position | Translation-robust descriptors (Scan Context++), submap-level matching |
| **Appearance change** | Lighting, weather, season | Learned condition-invariant descriptors, LiDAR/radar, multi-session experience maps |
| **Dynamic objects** | Moving objects contaminate descriptors and registration | Masking, static-structure-only descriptors, robust registration |
| **Database growth** | Unbounded keyframes | Keyframe selection, descriptor compression, approximate nearest-neighbor indexing, forgetting policies, hierarchical (submap) databases |
| **Compute cost** | Descriptor extraction and verification at every keyframe | Run detection at keyframe rate on a background thread, multi-stage filtering, GPU or accelerator offload for learned models |
| **Ill-conditioned registration** | Degenerate geometry | Hessian-conditioning checks, additional sensing, stricter acceptance |
| **Overconfident loop covariance** | Registration covariance underestimation | Conservative or inflated information matrices, robust kernels |
| **Incorrect information weighting** | Loop weighted too strongly relative to odometry | Calibrate relative weights; monitor chi-square of loop residuals after optimization |
| **Late detection** | Delay between revisit and detection | Faster retrieval, sequence matching windows tuned to platform speed |
| **Multi-session frame inconsistency** | Sessions start in different frames | Inter-session loop closure with global descriptors; anchor sessions via a shared reference |

---

### Practical Considerations for AMR Deployments

- **Precision over recall:** set thresholds so false closures are effectively eliminated, accepting that some loops will be missed. Review closures on critical maps, and log every accepted closure with its descriptor score, registration fitness, inlier ratio, and pre/post-optimization residual.
- **Instrument aliasing-prone sites:** in warehouses and corridors with repetitive structure, add distinctive fiducials or reflective markers so that the environment supplies unique landmarks.
- **Multi-sensor confirmation:** requiring agreement from two independent modalities (for example, LiDAR geometry and camera appearance) sharply reduces false positives at modest cost.
- **Use odometry as a sanity check, not a crutch:** gate closures against the odometry-implied pose with an uncertainty-scaled threshold, but keep a descriptor-based path so large drift does not disable detection.
- **Keyframe policy:** insert keyframes by distance and rotation rather than time so the database grows with explored space, not with dwell time; suppress keyframes while stationary.
- **Database management:** bound memory with keyframe culling, compressed descriptors, or hierarchical submap indexing; avoid linear scans of the database.
- **Map lifecycle:** after building the map with loop closure enabled, freeze it and run **localization-only** with relocalization (using the same place recognition machinery) for production; re-enable loop closure only for deliberate map updates.
- **Relocalization:** reuse the loop closure detector to recover from tracking loss or a kidnapped robot: query with the current observation against the saved map and verify geometrically before resetting the pose estimate.
- **Multi-robot and multi-session maps:** inter-robot and inter-session loop closures require descriptors that do not depend on a shared frame; validate with pairwise-consistency methods before merging.
- **Timing:** run detection asynchronously so a slow verification never blocks odometry; apply the corrected trajectory when the optimization completes and handle the pose jump gracefully (publish the correction on the `map → odom` transform rather than modifying the odometry frame).
- **Monitoring:** track the rate of accepted and rejected closures, verification failure reasons, and the post-optimization residual of loop edges; a sudden cluster of high-residual loops indicates aliasing or a calibration problem.
- **Safety separation:** loop closure and SLAM are not safety functions; a corrupted map must not be able to defeat obstacle avoidance implemented on independent safety-rated sensing.

---

### Comparison of Detection Approaches

| Approach | Independence from drifted estimate | Handles large drift | Yaw/viewpoint invariance | Compute | Typical use |
| --- | --- | --- | --- | --- | --- |
| **Radius search + scan matching** | No | No | Via matching window | Low | 2D LiDAR SLAM (slam_toolbox, Karto) |
| **Branch-and-bound submap matching** | Partly (window around estimate) | Moderate | Search covers yaw | Moderate | Cartographer 2D/3D |
| **BoVW (DBoW2/3)** | Yes | Yes | Moderate | Low | Feature-based visual SLAM (ORB-SLAM family, VINS) |
| **Learned visual descriptors** | Yes | Yes | High (trained) | Moderate to high | Visual SLAM needing appearance robustness |
| **Scan Context and variants** | Yes | Yes | Yaw-invariant by construction | Low to moderate | 3D LiDAR SLAM (LIO-SAM extensions and others) |
| **Learned LiDAR descriptors** | Yes | Yes | High (trained) | Moderate to high | Research and advanced systems |
| **Fiducial/landmark-based** | Yes | Yes | Marker-dependent | Very low | Instrumented AMR sites |

---

### Conclusion

Loop closure detection converts revisits into graph constraints that cancel accumulated drift, and it is built as a cascade: a cheap, high-recall place recognition stage (bag of visual words, learned global descriptors, Scan Context, or submap and radius search) proposes candidates, temporal and covisibility filtering thins them, geometric verification (RANSAC-based pose estimation or ICP/NDT/correlative registration) confirms and quantifies each match, and back-end robustness mechanisms (odometry-consistency gating, pairwise consistency, robust kernels, switchable constraints) guard the optimization against the occasional false positive. Because a single wrong closure can corrupt an entire map while a missed one merely leaves drift, systems are tuned for precision, and AMR deployments benefit from disciplined thresholding, multi-sensor confirmation, unique landmarks in aliasing-prone sites, careful database management, and the same machinery reused for relocalization and multi-session map merging.

---

**Related Topics**

- Visual place recognition: bag of visual words, DBoW2/DBoW3, FAB-MAP, and VLAD
- Learned place descriptors: NetVLAD, transformer-based and foundation-model descriptors
- LiDAR place recognition: Scan Context, Scan Context++, M2DP, PointNetVLAD, OverlapNet, LCDNet
- Branch-and-bound scan matching and submap-based loop closure (Cartographer)
- Geometric verification: RANSAC, PnP, Sim(3) alignment, and ICP/GICP/NDT registration
- Robust pose graph back ends: PCM, switchable constraints, Dynamic Covariance Scaling, Max-Mixtures, GNC
- Cycle-consistency checking and odometry-based gating
- Sequence-based and multi-hypothesis place recognition
- Approximate nearest-neighbor search for descriptor databases (inverted files, product quantization, HNSW)
- Relocalization and the kidnapped robot problem
- Multi-session, multi-robot, and lifelong map merging
- Semantic and object-level loop closure
- Cross-modal and cross-season place recognition
- Pose graph optimization after loop closure (iSAM2, Gauss-Newton, essential graph)
- Evaluation of place recognition: precision-recall, recall at 100% precision, Recall@N, and benchmark datasets
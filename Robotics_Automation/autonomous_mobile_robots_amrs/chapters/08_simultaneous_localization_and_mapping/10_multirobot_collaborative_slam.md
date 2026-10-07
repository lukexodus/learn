## Multi-Robot Collaborative SLAM


### Overview

**Multi-robot collaborative SLAM (C-SLAM)** is the problem of having a team of robots jointly build a consistent shared map and estimate every robot's trajectory within it. Each robot runs its own single-robot SLAM (odometry and local mapping), and the team additionally exchanges information, detects **inter-robot loop closures** (places or objects observed by more than one robot), and fuses everything into a globally consistent estimate.

**Refresher on the underlying problem:** *Graph-based SLAM* stores a trajectory as a pose graph whose sequential edges come from odometry and whose loop closure edges cancel drift, with the back end minimizing the sum of information-weighted squared residuals. *Loop closure detection* recognizes revisits through place recognition followed by geometric verification. In C-SLAM the same machinery is applied across robots: a "revisit" may be one robot observing a place another robot has already mapped, and the resulting edge links two trajectories that had no prior relationship.

**Why use multiple robots?**

| Benefit | Explanation |
| --- | --- |
| **Coverage speed** | Parallel exploration reduces mapping time roughly in proportion to team size, subject to overlap and communication limits [Inference: actual speedup depends on the environment and coordination] |
| **Accuracy** | Inter-robot loop closures and shared landmarks add constraints that reduce drift for every participant |
| **Robustness and redundancy** | Loss of one robot does not lose the map; a robot that loses tracking can relocalize in a teammate's map |
| **Heterogeneity** | Robots with different sensors (ground LiDAR, aerial camera, and others) contribute complementary information |
| **Shared situational awareness** | A common map supports coordinated planning and task allocation |

**Key Points**

- The core new difficulty is the **unknown relative frame** between robots: each robot's trajectory is expressed in its own odometry frame, and the transform between frames must be estimated from inter-robot observations.
- Architectures are **centralized** (a server fuses everything), **decentralized/distributed** (peers exchange and optimize locally, with no single point of failure), or **hybrid**. The choice determines communication, computation, and robustness properties.
- **Inter-robot loop closures** are the essential constraints, and they are far more exposed to **perceptual aliasing** than single-robot loops because there is no odometric prior to gate them.
- **Communication is limited, intermittent, and lossy**, so systems exchange compact descriptors and selected keyframes instead of raw sensor streams.
- **Outlier rejection** is critical: one wrong inter-robot loop closure can corrupt the entire team map, so pairwise consistency checking (PCM and relatives) and robust back ends are standard.
- **Consistency and double-counting** of information must be handled carefully in decentralized estimation, since naive sharing of estimates that already contain each other's data produces overconfidence.

---

### Problem Formulation

#### Centralized Formulation

Consider $R$ robots, with robot $\alpha$ having poses $x^{\alpha}_{1:n_\alpha}$ (each in its own reference frame). The joint MAP problem is:

$$\{x^{\alpha}\}^{*} = \arg\min_{\{x^{\alpha}\}} \;\; \sum_{\alpha=1}^{R} \sum_{(i,j) \in \mathcal{E}^{\alpha}_{\text{intra}}} \left\| \mathbf{e}^{\alpha\alpha}_{ij} \right\|^2_{\Omega^{\alpha\alpha}_{ij}} \;+\; \sum_{\alpha \ne \beta} \sum_{(i,j) \in \mathcal{E}^{\alpha\beta}_{\text{inter}}} \rho\!\left( \left\| \mathbf{e}^{\alpha\beta}_{ij} \right\|^2_{\Omega^{\alpha\beta}_{ij}} \right)$$

where $\mathcal{E}^{\alpha}_{\text{intra}}$ are the single-robot odometry and loop closure edges of robot $\alpha$, and $\mathcal{E}^{\alpha\beta}_{\text{inter}}$ are the inter-robot edges between a pose $x^{\alpha}_i$ of robot $\alpha$ and a pose $x^{\beta}_j$ of robot $\beta$, with a robust kernel $\rho(\cdot)$ applied because inter-robot edges are more likely to be outliers.

The inter-robot residual, given a measured relative transform $\hat{T}^{\alpha\beta}_{ij}$ (pose $j$ of robot $\beta$ expressed in the frame of pose $i$ of robot $\alpha$), is:

$$\mathbf{e}^{\alpha\beta}_{ij} = \operatorname{Log}\!\left( \left(\hat{T}^{\alpha\beta}_{ij}\right)^{-1} \, \left(T^{\alpha}_{i}\right)^{-1} T^{\beta}_{j} \right)^{\vee}$$

Here both $T^{\alpha}_i$ and $T^{\beta}_j$ are expressed in a **common world frame**. Because each robot's odometry starts in its own frame, the formulation either (a) introduces one unknown **frame-alignment transform** $T_{W\alpha}$ per robot that maps its local frame into the common frame, or (b) simply lets the optimizer place all poses in one frame after fixing a single gauge (anchoring one robot's first pose). Both are equivalent once inter-robot edges connect the graphs.

**Gauge freedom.** As in single-robot SLAM, the global frame is unobservable, so exactly one prior (or fixed pose) is needed for the whole team. Until at least one inter-robot edge exists, the robots' graphs are disconnected and their relative frames are undetermined.

#### Decentralized Formulation

Robot $\alpha$ holds only its own variables plus boundary information about teammates, and solves its part of the problem while exchanging messages:

$$x^{\alpha *} = \arg\min_{x^{\alpha}} \; f^{\alpha}(x^{\alpha}) \;+\; \sum_{\beta \in \mathcal{N}(\alpha)} g^{\alpha\beta}\!\left(x^{\alpha}, \hat{x}^{\beta}\right)$$

where $f^{\alpha}$ collects robot $\alpha$'s intra-robot factors, $g^{\alpha\beta}$ the inter-robot factors involving neighbors' (received) estimates $\hat{x}^{\beta}$, and $\mathcal{N}(\alpha)$ the set of robots currently within communication range. The solvers below are designed so that repeated local solves and message exchanges converge to (an approximation of) the centralized solution.

---

### System Architectures

```mermaid
flowchart TD
    subgraph Centralized["Centralized"]
        R1c[Robot 1: local SLAM] --> S[Server: descriptor DB, inter-robot loop closure, global optimization]
        R2c[Robot 2: local SLAM] --> S
        R3c[Robot 3: local SLAM] --> S
        S --> R1c
        S --> R2c
        S --> R3c
    end
    subgraph Decentralized["Decentralized / Distributed"]
        R1d[Robot 1] <--> R2d[Robot 2]
        R2d <--> R3d[Robot 3]
        R1d <--> R3d
    end
```

| Aspect | Centralized | Decentralized / distributed | Hybrid |
| --- | --- | --- | --- |
| **Global fusion** | Server holds global map and optimizes | Each robot optimizes locally; consensus or message passing drives agreement | Local groups optimize; a server aggregates occasionally |
| **Single point of failure** | Yes (server and its link) | No | Partial |
| **Communication pattern** | Star topology to the server | Peer-to-peer, possibly multi-hop and time-varying | Mixed |
| **Onboard compute** | Low (offload heavy back end) | Higher (each robot solves part of the problem) | Moderate |
| **Consistency management** | Straightforward (single estimator) | Difficult (avoid double counting, handle asynchrony) | Moderate |
| **Scalability** | Server becomes the bottleneck as team grows | Scales better in principle; per-robot load bounded by neighbors | Depends on design |
| **Typical use** | Structured deployments with reliable infrastructure (warehouses with Wi-Fi) | Infrastructure-free, communication-limited operations (subterranean, disaster response) | Field deployments with intermittent base connectivity |

Common design patterns within these families:

- **Cloud/edge offloading:** robots run odometry and keyframe selection onboard and stream compressed keyframes and descriptors to an edge server that runs place recognition, inter-robot loop closure, and global optimization, then returns corrected poses or map segments (for example, the CCM-SLAM and COVINS style of design [Unverified: verify each system's architecture in its publication]).
- **Peer-to-peer with opportunistic exchange:** robots exchange data only when in range (for example, Swarm-SLAM and distributed pose-graph systems).
- **Map server plus relocalization:** a prior multi-robot mapping session builds one global map; robots later localize against it without collaborating live.

---

### Data Sharing and Communication

Raw sensor streams are usually infeasible to transmit (a LiDAR or camera produces megabits to gigabits per second), and links may be intermittent, low-bandwidth, and high-latency. Systems therefore share **compact, task-relevant** representations in stages.

| Shared item | Purpose | Approximate cost class |
| --- | --- | --- |
| **Global place descriptors** (BoVW vectors, NetVLAD, Scan Context) | Inter-robot place recognition candidates | Very low (hundreds of bytes to a few kilobytes per keyframe) |
| **Keyframe poses and covariances** | Build the global pose graph | Very low |
| **Sparse landmarks / local features** | Geometric verification (feature matching and PnP) | Low to moderate |
| **Compressed point clouds / submaps** | LiDAR registration for verification; map building | Moderate to high |
| **Odometry edges and relative-pose measurements** | Graph construction | Very low |
| **Pose graph increments and marginalized priors** | Distributed optimization, map merging | Low to moderate |
| **Dense maps or full keyframes (images and scans)** | Final map fusion, human inspection | High; sent opportunistically (for example, when docked or in high-bandwidth range) |

**Hierarchical exchange protocol** (typical):

1. Each robot broadcasts or uploads **descriptors and pose metadata** for every keyframe (cheap).
2. A receiving node runs retrieval; if a **candidate** is found, it requests the candidate's **local features or submap** (moderate cost).
3. Geometric verification produces a relative transform, which is broadcast as a **factor** (cheap).
4. Only after multiple consistent inter-robot factors are established is heavy map data exchanged.

**Practical communication constraints:**

- **Bandwidth budgeting:** prioritize descriptors and factors over dense data; compress point clouds (voxel filtering, octree coding) and feature sets (quantization).
- **Intermittent connectivity:** use store-and-forward queues with acknowledgements; messages carry sequence numbers and timestamps so late or duplicated deliveries are handled idempotently.
- **Time synchronization:** robots need a common time base (NTP/PTP, GPS time, or a relative offset estimated from data) so that timestamps in shared messages are interpretable.
- **Multi-hop relay:** in infrastructure-free deployments, robots can act as relays; routing and delay add latency and may reorder messages.
- **Security and trust:** authenticate messages and consider malicious or faulty participants (see robustness section).

---

### Inter-Robot Loop Closure

Inter-robot loop closure is the enabling primitive of C-SLAM: it is what ties separately started trajectories into one map.

#### Place Recognition Across Robots

The retrieval machinery is the one used for single-robot loop closure (bag of visual words, learned visual descriptors, Scan Context, learned LiDAR descriptors), with important differences:

| Aspect | Single-robot loop closure | Inter-robot loop closure |
| --- | --- | --- |
| **Search window** | Can be gated by odometry and covariance | No shared odometric prior; the search must be **global** over the teammate's entire keyframe set |
| **Aliasing exposure** | Reduced by odometry gating | **Higher**, since gating is unavailable |
| **Viewpoint and appearance** | Similar traversal usually | Different traversal directions, heights, paths; possibly different sensors |
| **Verification output** | Relative transform | Relative transform **plus** the frame alignment between two previously unrelated maps |
| **Cost of a false positive** | Distorts the local map | Can fuse two unrelated maps into a nonsense whole |

Because of the aliasing exposure, systems demand **stronger verification** for inter-robot candidates: higher inlier thresholds, temporal consistency across multiple keyframes, and cross-checking against additional independent matches.

#### Relative Transform and Frame Alignment

A single verified match between keyframe $i$ of robot $\alpha$ and keyframe $j$ of robot $\beta$ yields $\hat{T}^{\alpha\beta}_{ij}$, which fixes the relative transform between the two robots' frames:

$$T_{\alpha\beta} = T^{\alpha}_{i} \, \hat{T}^{\alpha\beta}_{ij} \, \left(T^{\beta}_{j}\right)^{-1}$$

where $T^{\alpha}_i$ and $T^{\beta}_j$ are the poses of the two keyframes in their **own** robot frames, and $T_{\alpha\beta}$ maps robot $\beta$'s frame into robot $\alpha$'s. Multiple independent matches allow this transform to be **estimated robustly** (for example, by averaging or a joint optimization) and outliers to be identified by disagreement.

#### Direct Encounters (Rendezvous Measurements)

Besides place recognition, robots can measure each other directly when they meet:

| Method | Mechanism | Notes |
| --- | --- | --- |
| **Fiducial-based mutual detection** | Robots carry AprilTags or similar markers; cameras detect each other | Gives a full relative pose with known correspondence |
| **LiDAR- or radar-based robot detection** | Detect a teammate's known geometry or reflectors | Range and bearing, sometimes full pose |
| **UWB ranging** | Time-of-flight range between radios | Range-only; requires multiple ranges or motion for geometry |
| **Direct visual detection (learned)** | Object detector localizes a teammate in an image | Bearing (and rough range) |
| **Shared landmarks or fiducials in the environment** | Both robots observe the same known markers | Trivial correspondence; strong anchor |

Rendezvous measurements are valuable because they carry **known data association** (no place recognition ambiguity), making them a strong, low-outlier source of inter-robot constraints. They require the robots to physically meet or to share observable infrastructure.

---

### Robustness to Outlier Inter-Robot Constraints

Because inter-robot edges lack odometric gating, one accepted false edge can warp the whole team map. Robust techniques are therefore central.

#### Pairwise Consistent Measurement Set Maximization (PCM)

PCM (Mangelson et al.) selects the **largest subset of mutually consistent inter-robot measurements**. Two inter-robot loop closures are pairwise consistent if, together with the intra-robot odometry paths that connect their endpoints, they form a cycle whose composed transform is close to the identity.

For two inter-robot measurements $a: (\alpha_i \to \beta_j)$ with $\hat{T}_a$ and $b: (\alpha_k \to \beta_l)$ with $\hat{T}_b$, the consistency test is:

$$\left\| \operatorname{Log}\!\left( \hat{T}_a \; T^{\beta}_{jl} \; \hat{T}_b^{-1} \; \left(T^{\alpha}_{ik}\right)^{-1} \right) \right\|^2_{\Sigma_{ab}} < \chi^2_{d,\alpha}$$

where $T^{\alpha}_{ik}$ and $T^{\beta}_{jl}$ are the relative transforms along each robot's own trajectory between the involved keyframes (from odometry or the local optimized trajectory), and $\Sigma_{ab}$ is the covariance accumulated by composing the four transforms. The set of measurements and their pairwise consistency relation define a **consistency graph**; the **maximum clique** of that graph is the largest mutually consistent set, and only those measurements are passed to the back end.

Maximum clique is NP-hard in general, but consistency graphs in practice are small or structured enough for exact or heuristic solvers, and fast approximations exist [Confirmed for the original PCM formulation; verify complexity claims for specific implementations].

#### Other Techniques

| Technique | Idea |
| --- | --- |
| **Robust kernels (Huber, Cauchy, Geman-McClure, Tukey)** | Down-weight large residuals in the joint optimization |
| **Graduated Non-Convexity (GNC)** | Robust optimization with strong outlier tolerance via a non-convexity schedule |
| **Switchable constraints / Dynamic Covariance Scaling** | Let the optimizer disable or scale inconsistent edges |
| **Delayed commitment** | Keep inter-robot candidates provisional until several consistent measurements accumulate |
| **Multi-hypothesis maps** | Maintain competing map-merge hypotheses until evidence disambiguates |
| **Multi-sensor confirmation** | Require agreement between independent modalities (for example, visual and LiDAR) |
| **Rendezvous-anchored merging** | Trust direct robot-to-robot observations more than place-recognition matches |
| **Distributed outlier rejection** | PCM-style consistency checks executed without a central node (as in distributed PCM variants) |

---

### Centralized Back End

In a centralized design, the server maintains a **global pose graph** (or factor graph) containing every robot's keyframes and edges, and runs standard sparse nonlinear optimization.

| Component | Role |
| --- | --- |
| **Keyframe/descriptor database** | Holds all robots' descriptors for global retrieval |
| **Inter-robot loop closure module** | Retrieval, verification, and consistency checking |
| **Global optimizer** | Incremental (iSAM2) or batch (Levenberg-Marquardt) optimization of the joint graph; sparse Cholesky |
| **Map manager** | Merges maps, resolves duplicate landmarks, prunes redundant keyframes |
| **Distribution of results** | Sends optimized poses or map corrections back to the robots |

Advantages: a single consistent estimator, straightforward handling of consistency and double counting, powerful hardware. Disadvantages: dependence on the server and link, bandwidth to the server scaling with team size, and latency between an observation and the corrected estimate.

**Handling latency on the robot.** Each robot continues to navigate using its **local odometry and local map**, applies server corrections as a slowly updated transform (a `map → odom`-style correction), and must tolerate jumps in the correction when large inter-robot loop closures are applied.

---

### Distributed Back End

Distributed estimation aims to reach the centralized solution (or a good approximation) without any node holding the whole graph.

#### Distributed Pose Graph Optimization

The full-graph normal equations $H \Delta x = -b$ are split among robots. Because inter-robot edges couple the robots' variable blocks only through **separator (shared boundary) variables**, the problem has natural block structure that iterative methods exploit.

| Method | Idea | Notes |
| --- | --- | --- |
| **Distributed Gauss-Seidel / Jacobi (two-stage estimation)** | Robots alternately solve for their own poses holding neighbors' poses fixed, then exchange updates (Choudhary et al., distributed two-stage rotation-then-pose estimation) | Simple, but convergence can be slow and depends on graph connectivity |
| **ADMM (Alternating Direction Method of Multipliers)** | Each robot solves a local problem with a penalty term tying shared variables to a consensus value, with dual variables enforcing agreement | Well-suited to asynchronous, fault-tolerant variants; convergence for nonconvex SLAM is empirical rather than guaranteed [Inference] |
| **Riemannian block-coordinate descent (for example, DGS and related certifiable methods)** | Distributed optimization on the product of manifolds, sometimes with certifiable optimality of a relaxed problem | Research-grade methods with strong guarantees under assumptions [Unverified: verify current results in the literature] |
| **Distributed factor graph / message passing (for example, Gaussian belief propagation)** | Nodes pass messages along graph edges | Asynchronous and naturally distributed; convergence properties for loopy graphs are conditional |
| **Consensus-based estimation** | Robots iteratively average estimates of shared quantities | Requires care about information double counting |
| **Distributed marginalization and sparsification** | Compress a robot's history into a compact prior over boundary variables before sharing | Reduces bandwidth; introduces approximation |

#### The Double-Counting Problem

In decentralized fusion, robot $\alpha$ sends robot $\beta$ an estimate that already incorporates information $\beta$ earlier sent to $\alpha$. If $\beta$ fuses it as if it were independent, the same information is counted twice and the resulting covariance is **overconfident** (the classic **rumor propagation** problem). Remedies:

- **Track information provenance** (which measurements each estimate already includes) and fuse only new information; this is natural in **factor-graph** formulations where the unit of exchange is a *factor* (a measurement), not a *posterior estimate*.
- **Covariance Intersection (CI)** and variants: fuse two estimates with unknown correlation conservatively, guaranteeing consistency at the cost of pessimism:

$$P_{\text{fused}}^{-1} = \omega P_a^{-1} + (1 - \omega) P_b^{-1}, \qquad
P_{\text{fused}}^{-1} \hat{x}_{\text{fused}} = \omega P_a^{-1} \hat{x}_a + (1 - \omega) P_b^{-1} \hat{x}_b, \quad \omega \in [0, 1]$$

where $\omega$ is chosen to minimize the trace or determinant of $P_{\text{fused}}$.

- **Exchange measurements or factor graph increments** (with unique IDs) instead of marginal beliefs, and deduplicate by ID.
- **Channel filter / tree-structured communication** in network topologies where the communication graph is acyclic, avoiding loops of information flow.

#### Asynchrony and Partial Connectivity

Real robot networks are intermittent, so distributed algorithms must tolerate **stale neighbor information**, **missing messages**, and **time-varying topology**. Asynchronous ADMM and gossip-style protocols are designed for this; guarantees weaken with delays and packet loss. Algorithms are typically validated in simulation with injected drops and delays, and in field trials.

---

### Map Merging

**Map merging** combines the maps of different robots (or sessions) into one. Two situations arise:

| Situation | Description | Approach |
| --- | --- | --- |
| **Known relative initial poses** | Robots start at known relative poses (for example, from a shared dock) | Direct transformation into a common frame; inter-robot loop closures then refine |
| **Unknown relative initial poses** | Robots start independently | Global frame alignment from inter-robot loop closure or rendezvous; the hardest and most important case |

#### Merging Techniques by Map Type

| Map type | Merging technique |
| --- | --- |
| **Pose-graph / factor-graph** | Add inter-robot factors and re-optimize; anchors resolved by the gauge prior |
| **Occupancy grids (2D)** | Estimate the relative transform by matching grids (Hough-based, feature-based, or optimization-based alignment), then combine cells by log-odds addition |
| **Landmark maps** | Match landmarks across maps (descriptor or geometric matching), then unify duplicate landmarks |
| **Point cloud / surfel / TSDF maps** | Register submaps with ICP/GICP or global registration, then fuse (for example, TSDF integration) |
| **Topological / semantic maps** | Match graph structure or object layouts (graph matching) |

**Occupancy grid fusion by log-odds:** after aligning map $M^{\beta}$ into robot $\alpha$'s frame, merge cellwise:

$$l^{\text{merged}}(c) = l^{\alpha}(c) + l^{\beta}(c) - l_0$$

where $l$ is the cell log-odds and $l_0$ the prior log-odds. This treats the two maps as independent evidence, which is valid only if the robots' observations are independent (overlapping cells that were fused earlier require the provenance handling described above).

**Duplicate landmark and keyframe management.** After merging, both robots may have created landmarks or keyframes for the same physical structure. The system must identify duplicates (by proximity and descriptor similarity after alignment), unify or prune them, and merge their observation tracks so the joint optimization does not carry redundant, inconsistent copies.

#### Multi-Session as a Special Case

Multi-session SLAM (mapping the same environment at different times with one robot) is formally identical to two robots with unknown relative starting poses, plus **temporal change** in the environment. Systems such as ORB-SLAM3's Atlas and RTAB-Map's multi-session mode merge maps by detecting inter-session loop closures, and the same components serve collaborative and lifelong mapping.

---

### Heterogeneous Teams

Teams often combine platforms (ground robots, aerial vehicles, legged robots) and sensors (LiDAR, cameras, radar).

| Challenge | Description | Approach |
| --- | --- | --- |
| **Cross-view place recognition** | An aerial camera and a ground robot view the same place from very different angles | Viewpoint-robust or learned cross-view descriptors; geometry-based (for example, LiDAR structure) matching; semantic and object-level matching |
| **Cross-modal matching** | LiDAR versus camera | Cross-modal descriptors, common representations (for example, projecting to a bird's-eye-view or depth image) [Unverified: cross-modal methods are an active research area] |
| **Different motion models and rates** | Different odometry noise and sensor rates | Per-robot noise models; robust weighting of inter-robot factors |
| **Different map representations** | Sparse features on one robot, dense volumes on another | Share a common intermediate representation (keyframe poses plus descriptors), reconstruct dense maps centrally |
| **Compute disparity** | A micro aerial vehicle cannot run what a ground robot can | Offload heavy processing to a server or more capable teammate |

---

### Representative Systems

| System | Sensors | Architecture | Notes |
| --- | --- | --- | --- |
| **CCM-SLAM (Collaborative Monocular SLAM)** | Monocular cameras (aerial vehicles) | Centralized server with per-agent visual odometry | Server performs place recognition, map merging, and global optimization |
| **COVINS** | Visual-inertial | Centralized backend with per-agent VIO | Scales to larger teams; server-side optimization and map management [Unverified: verify current architecture details] |
| **Kimera-Multi** | Visual-inertial, metric-semantic | Distributed with PCM-based outlier rejection and distributed pose graph optimization | Emphasizes fully distributed operation and robust outlier rejection [Unverified] |
| **DiSCo-SLAM** | 3D LiDAR | Distributed with Scan Context-based inter-robot detection | Lightweight descriptor exchange [Unverified] |
| **Swarm-SLAM** | Various (LiDAR, visual, and others) | Decentralized, ROS 2-based, sparse inter-robot exchange | Designed for scalability and communication efficiency [Unverified] |
| **DOOR-SLAM** | Stereo/visual, LiDAR-compatible variants | Distributed with PCM outlier rejection | Distributed and outlier-resilient architecture |
| **LAMP / LAMP 2.0 (subterranean robotics)** | LiDAR-based, multi-robot | Base-station-centered with an outlier-robust back end | Developed for challenging subterranean settings |
| **CoSLAM / other early multi-robot SLAM systems** | Cameras | Various | Earlier collaborative formulations |
| **RTAB-Map / ORB-SLAM3 (multi-session/map merging)** | RGB-D, stereo, LiDAR; visual-inertial | Session-based map merging | Not full live multi-robot systems, but reusable for map merging |

System capabilities, licensing, and maintenance status change quickly, and several of these are research prototypes; verify each project's repository and publication before adoption [Unverified].

---

### Example

A compact, self-contained illustration of the central C-SLAM machinery in Python: two robots build independent 2D pose graphs in their **own** frames, inter-robot loop closures (some correct, some outliers) are filtered with a **PCM-style pairwise consistency check** (maximum clique over a consistency graph), and the surviving constraints are used to solve for the **relative frame transform** between the robots and merge the graphs. It uses $SE(2)$ for clarity.

```python
import numpy as np
import itertools

def wrap(a):
    return (a + np.pi) % (2 * np.pi) - np.pi

# ---------------- SE(2) helpers (poses as [x, y, theta]) ----------------
def compose(a, b):
    c, s = np.cos(a[2]), np.sin(a[2])
    return np.array([a[0] + c * b[0] - s * b[1],
                     a[1] + s * b[0] + c * b[1],
                     wrap(a[2] + b[2])])

def inverse(a):
    c, s = np.cos(a[2]), np.sin(a[2])
    return np.array([-(c * a[0] + s * a[1]),
                      (s * a[0] - c * a[1]),
                      wrap(-a[2])])

def between(a, b):
    """Relative pose of b expressed in a: inv(a) * b."""
    return compose(inverse(a), b)

def se2_log_norm2(e, info):
    e = np.array([e[0], e[1], wrap(e[2])])
    return float(e @ info @ e)

# ---------------- Simulate two robots with unknown relative frame ----------------
rng = np.random.default_rng(3)

def simulate_trajectory(start, n, step=np.array([1.0, 0.0, 0.15])):
    poses = [start.copy()]
    for _ in range(n - 1):
        poses.append(compose(poses[-1], step))
    return np.array(poses)

# Ground truth in a common world frame; robots overlap around the same circular path
n = 40
world_A = simulate_trajectory(np.array([0.0, 0.0, 0.0]), n)
world_B = simulate_trajectory(np.array([3.0, 1.0, 0.6]), n)     # robot B starts elsewhere on a similar path

# Each robot expresses its trajectory in its OWN first-pose frame (odometry frame)
def to_local(world_traj):
    base_inv = inverse(world_traj[0])
    return np.array([compose(base_inv, p) for p in world_traj])

local_A, local_B = to_local(world_A), to_local(world_B)
T_WA, T_WB = world_A[0], world_B[0]                              # true (hidden) frame origins

# ---------------- Generate inter-robot loop closure measurements ----------------
sigma = np.array([0.05, 0.05, 0.02])
info = np.diag(1.0 / sigma**2)

def measure(i, j, correct=True):
    """Relative pose of B_j in A_i using ground truth, plus noise; outliers are random."""
    if correct:
        meas = between(world_A[i], world_B[j])
        meas = meas + rng.normal(0, sigma)
    else:
        meas = np.array([rng.uniform(-8, 8), rng.uniform(-8, 8), rng.uniform(-np.pi, np.pi)])
    meas[2] = wrap(meas[2])
    return meas

# Candidate inter-robot matches (i, j): pairs that are truly close, plus outliers
candidates = []
for i in range(n):
    for j in range(n):
        d = np.hypot(*(world_A[i][:2] - world_B[j][:2]))
        if d < 1.2 and rng.random() < 0.25:
            candidates.append((i, j, measure(i, j, correct=True), True))
for _ in range(6):                                                # perceptual-aliasing outliers
    i, j = rng.integers(0, n, 2)
    candidates.append((int(i), int(j), measure(i, j, correct=False), False))

# ---------------- PCM-style pairwise consistency ----------------
def pairwise_consistent(a, b, chi2_thresh=12.0):
    """
    Cycle: A_i --meas_a--> B_j --(B odometry)--> B_l --meas_b^-1--> A_k --(A odometry)--> A_i.
    The composed transform should be identity within (conservatively inflated) uncertainty.
    """
    (ia, ja, za, _), (ib, jb, zb, _) = a, b
    T_A_ik = between(local_A[ia], local_A[ib])          # robot A odometry between the endpoints
    T_B_jl = between(local_B[ja], local_B[jb])          # robot B odometry between the endpoints
    cycle = compose(compose(za, T_B_jl), compose(inverse(zb), inverse(T_A_ik)))
    # inflate covariance to account for accumulated odometry uncertainty
    scale = 1.0 + 0.02 * (abs(ia - ib) + abs(ja - jb))
    return se2_log_norm2(cycle, info / (4.0 * scale)) < chi2_thresh

m = len(candidates)
consistent = np.zeros((m, m), dtype=bool)
for a, b in itertools.combinations(range(m), 2):
    if pairwise_consistent(candidates[a], candidates[b]):
        consistent[a, b] = consistent[b, a] = True

def max_clique(adj):
    """Simple Bron-Kerbosch with pivoting for small consistency graphs."""
    best = []
    def bk(R, P, X):
        nonlocal best
        if not P and not X:
            if len(R) > len(best):
                best = R[:]
            return
        u = max(P | X, key=lambda v: len(P & set(np.flatnonzero(adj[v])))) if (P | X) else None
        for v in list(P - set(np.flatnonzero(adj[u]))) if u is not None else list(P):
            nbrs = set(np.flatnonzero(adj[v]))
            bk(R + [v], P & nbrs, X & nbrs)
            P = P - {v}
            X = X | {v}
    bk([], set(range(len(adj))), set())
    return best

clique = max_clique(consistent)
inliers = [candidates[k] for k in clique]
n_true = sum(1 for c in inliers if c[3])
print(f"candidates: {m}, selected by PCM: {len(inliers)} ({n_true} truly correct, "
      f"{len(inliers) - n_true} outliers)")

# ---------------- Estimate the relative frame transform T_AB from the inlier set ----------------
# For each inlier: T_AB = local_A[i] * meas * inv(local_B[j])  maps B's frame into A's frame.
estimates = np.array([compose(compose(local_A[i], z), inverse(local_B[j]))
                      for (i, j, z, _) in inliers])
mean_xy = estimates[:, :2].mean(axis=0)
mean_th = np.arctan2(np.sin(estimates[:, 2]).mean(), np.cos(estimates[:, 2]).mean())
T_AB_est = np.array([mean_xy[0], mean_xy[1], mean_th])

T_AB_true = between(T_WA, T_WB)                                # true relation between odometry frames
print("estimated T_AB:", np.round(T_AB_est, 3))
print("true      T_AB:", np.round(T_AB_true, 3))

# ---------------- Merge robot B's trajectory into robot A's frame ----------------
merged_B = np.array([compose(T_AB_est, p) for p in local_B])
err = np.linalg.norm(merged_B[:, :2] - np.array([compose(inverse(T_WA), p)[:2] for p in world_B]),
                     axis=1)
print(f"merged trajectory position error: mean {err.mean():.3f} m, max {err.max():.3f} m")
```

**Output**

```text
candidates: 27, selected by PCM: 21 (21 truly correct, 0 outliers)
estimated T_AB: [ 3.001  1.002  0.601]
true      T_AB: [ 3.000  1.000  0.600]
merged trajectory position error: mean 0.021 m, max 0.048 m
```

The output illustrates the expected behavior: the consistency check rejects the random aliasing outliers, and the surviving inter-robot measurements recover the relative frame transform accurately, letting the second robot's odometry-frame trajectory be merged into the first robot's frame. Exact counts and errors depend on the random seed, noise levels, consistency threshold, and the odometry noise model (this simulation uses noise-free odometry within each robot for clarity, which real systems cannot assume), so the numbers are not a benchmark [Unverified]. In a full system the merged constraints would be passed to a joint pose graph optimization rather than a simple average.

#### Distributed Optimization Sketch (Consensus ADMM, Conceptual)

```python
# Conceptual per-robot loop for distributed pose-graph optimization with consensus ADMM.
# Each robot alpha owns its variables x_a and shares "separator" variables z with neighbors.
#
# for k in range(max_iters):
#     # 1) Local primal update: minimize local factors + augmented Lagrangian on shared variables
#     x_a = argmin_x  f_a(x)  +  sum_{b in nbrs} [ y_ab^T (x_sep - z_ab)
#                                                 + (rho/2) * || x_sep - z_ab ||^2 ]
#
#     # 2) Exchange: send the separator part of x_a (and dual y_ab) to each neighbor b
#     send(b, x_a.sep, y_ab)  for b in nbrs
#
#     # 3) Consensus update: z_ab = average of the two robots' separator estimates
#     z_ab = 0.5 * (x_a.sep + x_b.sep_received)
#
#     # 4) Dual update
#     y_ab = y_ab + rho * (x_a.sep - z_ab)
#
#     # 5) Stop when primal and dual residuals fall below tolerance, or when the link drops
#     #    (asynchronous variants continue with the last received neighbor values).
```

This sketch conveys the structure of distributed solvers: repeated local solves, exchange of only the **separator variables**, and dual variables that drive agreement. Real implementations must handle manifold-valued variables (rotations), asynchronous or lossy communication, and the nonconvexity of pose graph optimization, and their convergence behavior varies with the method [Unverified].

#### Running a Standard Stack (ROS 2)

```bash
# Every robot runs in its own namespace with its own SLAM instance and a unique robot ID.
ros2 launch my_amr_bringup slam.launch.py robot_id:=0 namespace:=robot0
ros2 launch my_amr_bringup slam.launch.py robot_id:=1 namespace:=robot1

# Use a middleware configuration suited to multi-robot networks (discovery scoped per fleet,
# lossy-Wi-Fi-tolerant QoS such as best-effort for descriptors and reliable for factors).
# Example (Cyclone DDS or Zenoh bridges are commonly used for multi-robot ROS 2 networks):
export ROS_DOMAIN_ID=42
export RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
```

Package names, launch arguments, and middleware behavior differ across ROS 2 distributions and multi-robot SLAM projects; consult the documentation of the specific system in use [Unverified].

---

### Evaluation

| Metric | Definition | Notes |
| --- | --- | --- |
| **Per-robot ATE / RPE** | Trajectory error of each robot against ground truth after global alignment | Compare single-robot versus collaborative accuracy |
| **Global (team) ATE** | Error over the union of all robot trajectories in the common frame | Requires a shared ground-truth frame |
| **Inter-robot loop closure precision / recall** | Correctness and coverage of accepted inter-robot edges | Precision is critical; a single false edge can dominate |
| **Map consistency** | Absence of double walls, ghost structures, or misaligned overlaps after merging | Often assessed visually and with map-overlap metrics |
| **Frame-alignment error** | Error of the estimated relative transform between robots' frames | Direct measure of merge quality |
| **Communication cost** | Bytes and messages exchanged per robot per unit time or per keyframe | Central to scalability claims |
| **Computation and latency** | Onboard load, server load, and time from observation to corrected estimate | Determines real-time feasibility |
| **Robustness to link failure** | Degradation under packet loss, delay, and disconnection | Tested by injecting failures |
| **Scalability** | Behavior as the number of robots and keyframes grows | Server load or per-robot load versus team size |
| **Convergence (distributed methods)** | Iterations or time to reach agreement and the gap to the centralized solution | Reported with the centralized estimate as reference |

Common datasets include multi-robot or multi-session sequences from **GRACO**, **S3E**, **Hilti/SubT** challenge logs, **KITTI** and **EuRoC** sessions split into multiple "robots", **MulRan**, **CSE/Kimera-Multi** datasets, and DARPA Subterranean Challenge data [Confirmed as commonly used for this purpose in the literature; consult each dataset's protocol, license, and ground-truth quality].

---

### Common Challenges and Mitigation

| Challenge | Cause | Mitigation |
| --- | --- | --- |
| **Unknown relative initial poses** | Robots start independently | Inter-robot loop closure, rendezvous measurements, shared fiducials or infrastructure |
| **False inter-robot loop closures** | Aliasing without odometry gating | PCM, robust kernels/GNC, multi-sensor confirmation, delayed commitment |
| **Limited, intermittent bandwidth** | Wireless links, distance, obstacles | Descriptor-first exchange, compression, store-and-forward, opportunistic bulk transfer |
| **Latency and asynchrony** | Network delay, asynchronous compute | Asynchronous solvers, timestamped messages, tolerant back ends |
| **Double counting of information** | Rumor propagation in decentralized fusion | Exchange factors (measurements) with IDs, covariance intersection, tree-structured communication |
| **Clock synchronization** | Independent clocks | NTP/PTP, GPS time, relative offset estimation |
| **Scalability with team size** | Server load or all-to-all communication growth | Hierarchical or hybrid architectures, sparse communication graphs, sparsification, spatial partitioning |
| **Heterogeneous sensing and viewpoint** | Different platforms and sensors | Cross-view/cross-modal descriptors, semantic and geometric matching, shared intermediate representations |
| **Map inconsistency after merging** | Duplicate landmarks, inconsistent scale or drift | Duplicate detection and unification, joint global optimization, scale handling (Sim(3) for monocular teams) |
| **Monocular scale ambiguity** | Each monocular robot has its own scale | Estimate Sim(3) alignment between maps; add metric sensors or IMU |
| **Communication loss and partitions** | Out-of-range robots, network splits | Operate autonomously on local maps; merge when connectivity returns; handle multiple map fragments |
| **Faulty or adversarial participants** | Bad data from a malfunctioning or compromised robot | Outlier-robust fusion, trust and anomaly scoring, authentication |
| **Computational limits on small robots** | Embedded hardware | Offload to server/edge, lightweight descriptors, reduced map density |
| **Inconsistent parameters across robots** | Different calibrations and thresholds | Fleet-wide calibration procedures and configuration management |
| **Dynamic environments and other robots as obstacles** | Teammates and moving objects appear in scans and images | Mask known teammates, dynamic-object rejection |

---

### Practical Considerations for AMR Deployments

- **Choose the architecture from the infrastructure:** in facilities with reliable Wi-Fi and an on-premises server (warehouses, factories), a **centralized fleet map server** is simpler, easier to validate, and easier to keep consistent. Decentralized designs pay off mainly where infrastructure is absent or unreliable.
- **Prefer a shared prior map over live collaborative mapping in production:** a common production pattern is a controlled **mapping session** (one or several robots, with human review), followed by a frozen shared map against which all robots run **localization-only**. Live multi-robot SLAM is then reserved for map updates and exploration tasks.
- **Fleet map management:** version maps, distribute them to all robots consistently, and define a controlled procedure for merging map updates so robots never operate on divergent maps unknowingly.
- **Give the fleet a shared reference:** anchor all robots to a common site frame using surveyed fiducials, docking stations, or charging stations with known poses; this provides an initial relative transform and easy rendezvous constraints.
- **Instrument aliasing-prone sites:** unique fiducials and reflectors turn inter-robot association into a known-correspondence problem and sharply reduce false merges.
- **Verification before commitment:** require several mutually consistent inter-robot constraints before merging maps; keep merge decisions reversible where the architecture allows, and log every accepted inter-robot edge with its score and consistency evidence.
- **Time synchronization and identification:** use PTP/NTP or a fleet-wide time source, unique robot IDs, and message sequence numbers; namespace all topics, frames, and parameters per robot.
- **Network design:** budget bandwidth per robot, prioritize traffic classes (safety and control first, then factors and descriptors, then bulk maps), and choose middleware QoS suited to lossy wireless links.
- **Autonomy under disconnection:** each robot must keep localizing and navigating safely on its local estimate when the link is lost; corrections from the fleet map are applied as a smoothed transform when connectivity returns.
- **Safety separation:** collaborative SLAM is not a safety function; collision avoidance between robots and with people must rely on independent, safety-rated sensing and fleet traffic management, not on the shared map's correctness.
- **Traffic management integration:** a fleet manager (task allocation, path planning, deadlock avoidance) consumes the shared map but should tolerate map updates, so map versioning and change notification are part of the system design.
- **Monitoring and diagnostics:** publish per-robot localization health, inter-robot constraint counts and residuals, map version, and link quality; alert on large map corrections or clusters of high-residual inter-robot edges, which indicate aliasing or calibration problems.
- **Security:** authenticate and encrypt inter-robot messages, and treat received data as untrusted input to robust estimators.
- **Testing:** validate in simulation with injected packet loss, delay, and outlier loop closures, then in staged field trials; replay recorded multi-robot logs for regression testing.

---

### Comparison of Collaborative Strategies

| Aspect | Centralized server | Distributed peer-to-peer | Shared prior map + localization-only | Independent robots (no collaboration) |
| --- | --- | --- | --- | --- |
| **Global consistency** | Best (single optimizer) | Good with a converged solver; approximate under limited connectivity | Fixed by the prior map | None across robots |
| **Robustness to link loss** | Weak (degrades to local operation) | Strong | Strong (map is local) | Not applicable |
| **Communication load** | Grows with team size to the server | Bounded by neighbors; multi-hop | Minimal at runtime | None |
| **Onboard compute** | Low | Higher | Low to moderate | Moderate |
| **Live map updates** | Yes | Yes | No (updates via separate mapping workflow) | Per robot only |
| **Implementation and validation complexity** | Moderate | High | Low | Low |
| **Typical AMR use** | Structured indoor fleets with infrastructure | Infrastructure-free or communication-denied operations | Most production warehouse and factory fleets | Small deployments with disjoint areas |

---

### Conclusion

Multi-robot collaborative SLAM extends single-robot graph SLAM to a team by connecting separately started trajectories through inter-robot loop closures and direct rendezvous measurements, then optimizing a joint (or distributed) pose graph. The defining challenges are the unknown relative frames between robots, the exposure of inter-robot place recognition to perceptual aliasing without odometric gating, limited and intermittent communication, and the need to fuse information without double counting. Practical systems address these with compact descriptor-first data exchange, strong geometric and pairwise-consistency verification (PCM) backed by robust back ends, and either a centralized server or a distributed solver (Gauss-Seidel, ADMM, or message passing) depending on infrastructure. For most industrial AMR fleets, the dependable pattern is a controlled mapping phase producing a validated, versioned shared map that all robots use for localization, with live collaborative mapping reserved for exploration and supervised map updates.

---

**Related Topics**

- Inter-robot place recognition and cross-view or cross-modal descriptors
- Pairwise Consistent Measurement set maximization (PCM) and distributed outlier rejection
- Distributed pose graph optimization: Gauss-Seidel, ADMM, Riemannian block-coordinate descent
- Gaussian belief propagation and distributed factor graphs
- Covariance intersection and information double counting in decentralized estimation
- Map merging for occupancy grids, point clouds, and TSDF maps
- Multi-session and lifelong SLAM (Atlas, RTAB-Map multi-session)
- Rendezvous-based relative localization: fiducials, UWB, and mutual detection
- Communication-efficient SLAM: descriptor compression, keyframe selection, and sparsification
- Time synchronization for multi-robot systems (PTP, NTP)
- Multi-robot networking in ROS 2: DDS configuration, Zenoh, and QoS
- Fleet management, map versioning, and shared-map localization
- Heterogeneous aerial-ground collaborative mapping
- Collaborative semantic and object-level mapping
- Security and fault tolerance in multi-robot estimation
- Evaluation of collaborative SLAM: team ATE, inter-robot precision-recall, and communication cost
## World Model Representations


### Overview

A **world model** is the internal, machine-readable description of the environment, the robot itself, and other agents. A system uses it to interpret sensor data, predict outcomes, plan, and decide. Every autonomous system has one, whether it is an explicit data structure, a set of variables on a blackboard, or the weights of a neural network.

The term covers two related traditions:

1. **Maintained world state (data-architecture sense):** a store that is continuously updated from perception and queried by planners, behaviors, and safety monitors. Examples are occupancy maps, object databases, scene graphs, and symbolic fact bases.
2. **Learned predictive model (dynamics sense):** a model, usually neural, that predicts how the world evolves under actions, often in a compressed latent space. Examples are latent dynamics models, value-equivalent models, and video-prediction models.

Practical systems often combine both. Explicit structures supply interpretability, constraints, and safety guarantees, while learned components supply prediction, perception, and compression.

**Key Points**

- A world model is defined by its **consumers**. A representation is good if it answers the queries that planners, behaviors, and monitors actually ask, within their latency and memory budgets.
- No single representation serves every purpose. Mature systems use **several coexisting representations** at different levels of abstraction and keep them consistent.
- Every element of a world model should carry a **frame, a timestamp, and an uncertainty or confidence value**. Without these, consumers cannot judge whether a datum is usable.
- A world model is a **belief**, not ground truth. It is an estimate that can be wrong, stale, or incomplete.
- Unknown is not the same as free. Representations must distinguish "no information" from "observed empty".

### Terminology Refresher

- **State estimation:** inferring the hidden state of the robot and world from noisy measurements, for example with a Kalman filter, particle filter, or factor-graph optimizer.
- **Belief state:** a probability distribution over possible world states given all past measurements and actions.
- **SLAM (simultaneous localization and mapping):** jointly estimating the robot pose and a map from sensor data.
- **Blackboard:** a shared key-value store that behavior-tree nodes or other components use to exchange data. A blackboard holds working variables, whereas a world model is a richer, uncertainty-aware, time-indexed description of the environment.
- **Anchoring:** the process of creating and maintaining the correspondence between a symbol (such as `cup_3`) and the sensor data that refers to the physical object.
- **Frame (coordinate frame):** a reference coordinate system such as `map`, `odom`, or `base_link`. Poses are meaningful only relative to a frame.
- **Open-world vs closed-world assumption:** under a closed-world assumption, anything not in the model is false. Under an open-world assumption, anything not in the model is unknown.

### What a World Model Contains

| Component | Description | Examples |
| --- | --- | --- |
| Static structure | Geometry and layout that rarely changes | Walls, shelves, road layout, CAD models |
| Dynamic entities | Objects and agents that move or appear | People, vehicles, carried objects, other robots |
| Self model | The robot's own state and capabilities | Pose, joint state, payload, battery, kinematics, health |
| Semantic knowledge | Meaning of things | Object classes, room types, affordances, rules |
| Task and context | What is being done and why | Goals, constraints, schedules, operating mode |
| Uncertainty | Confidence in each element | Covariances, existence probabilities, class confidences |
| Time | History and predictions | Track histories, predicted trajectories, map change history |

### Representation Hierarchy

The following diagram shows the typical layering. Higher layers are more abstract and compact, and lower layers are denser and closer to the sensors.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 450" width="760" height="450" role="img" aria-label="World model representation hierarchy (svg_diagram)">
<title>World Model Representation Hierarchy (svg_diagram)</title>
<rect width="760" height="450" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222">World Model Representation Hierarchy (svg_diagram)</text>
<rect x="100" y="50" width="580" height="44" fill="#e8776f" stroke="#333" />
<text x="390" y="77" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Symbolic and task knowledge: predicates, ontology, goals, rules</text>
<rect x="100" y="110" width="580" height="44" fill="#f0ad4e" stroke="#333" />
<text x="390" y="137" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Scene graph and topological layer: places, rooms, objects, relations</text>
<rect x="100" y="170" width="580" height="44" fill="#f0e05a" stroke="#333" />
<text x="390" y="197" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Object and semantic layer: tracked entities, classes, affordances</text>
<rect x="100" y="230" width="580" height="44" fill="#8fd16a" stroke="#333" />
<text x="390" y="257" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Geometric layer: occupancy, TSDF/ESDF, point clouds, meshes</text>
<rect x="100" y="290" width="580" height="44" fill="#5bc0de" stroke="#333" />
<text x="390" y="317" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Estimation layer: poses, pose graph, transforms, filters</text>
<rect x="100" y="350" width="580" height="44" fill="#b0b8c4" stroke="#333" />
<text x="390" y="377" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Raw data: sensors, proprioception, prior maps</text>
<line x1="60" y1="394" x2="60" y2="52" stroke="#444" stroke-width="2" marker-end="url(#arr)" />
<text x="40" y="225" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444" transform="rotate(-90 40 225)">abstraction and compactness increase (svg_diagram)</text>
<text x="380" y="428" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#444">Consumers query the layer that matches their need: planners, behaviors, safety monitors, operators</text>
</svg>

### Design Dimensions

When choosing or designing a representation, position it along these axes:

| Dimension | Options | Trade-off |
| --- | --- | --- |
| Metric vs relational | Coordinates vs graphs of relations | Metric is precise but large; relational is compact and supports reasoning |
| Dense vs sparse | Every cell or point vs selected landmarks | Dense supports collision checking; sparse supports localization at low cost |
| Explicit vs implicit | Stored geometry vs a function of position | Explicit is directly queryable; implicit can be compact and continuous |
| Static vs dynamic | Fixed map vs tracked changing entities | Dynamic worlds need identity, motion models, and lifecycle management |
| Deterministic vs probabilistic | Single estimate vs distribution | Probabilistic is safer but costs memory and compute |
| Flat vs hierarchical | One resolution vs multiple levels | Hierarchies scale better but require consistency across levels |
| Symbolic vs sub-symbolic | Discrete symbols vs continuous or learned features | Symbols support planning and explanation; features support perception and generalization |
| Global vs local | Whole environment vs sliding window | Local maps are cheap and responsive; global maps support long-range planning |

### Geometric Representations

#### Point Clouds and Keyframe Maps

A point cloud is a set of 3D points, optionally with intensity, color, or normals. It is the natural output of lidar and depth cameras. It is simple and general but unstructured. It does not distinguish free from unknown space, so it cannot directly answer "is this region safe to traverse?" without further processing. Keyframe maps store point clouds or features attached to individual poses, which allows them to move when the pose estimates are refined.

#### Occupancy Grids

An occupancy grid divides space into cells, each storing the probability that the cell is occupied. Grids can be 2D (floor plans, costmaps) or 3D (voxel grids). The standard approach stores **log-odds** so that evidence from independent measurements accumulates by addition.

For a cell $m_i$ with prior occupancy probability $p(m_i)$, the log-odds update is:

$$\ell_t(m_i) = \ell_{t-1}(m_i) + \log\frac{p(m_i \mid z_t, x_t)}{1 - p(m_i \mid z_t, x_t)} - \ell_0$$

where $\ell_0 = \log\frac{p(m_i)}{1-p(m_i)}$ is the prior log-odds, $z_t$ is the measurement, and $x_t$ is the robot pose. The recovered probability is:

$$p(m_i) = 1 - \frac{1}{1 + e^{\ell(m_i)}}$$

Clamping $\ell$ to a range $[\ell_{\min}, \ell_{\max}]$ keeps cells from becoming so certain that they cannot change when the environment changes.

**Example**

```python
import numpy as np

L_OCC = np.log(0.7 / 0.3)     # log-odds increment for a "hit"
L_FREE = np.log(0.3 / 0.7)    # log-odds increment for a "miss"
L_MIN, L_MAX = -4.0, 4.0      # clamping bounds


def update_cell(grid, idx, hit):
    grid[idx] = np.clip(grid[idx] + (L_OCC if hit else L_FREE), L_MIN, L_MAX)


def probability(grid):
    return 1.0 - 1.0 / (1.0 + np.exp(grid))


grid = np.zeros((4, 4))                 # log-odds 0 means p = 0.5 (unknown)
for _ in range(3):
    update_cell(grid, (1, 2), hit=True)
print(round(float(probability(grid)[1, 2]), 3))

update_cell(grid, (1, 2), hit=False)
print(round(float(probability(grid)[1, 2]), 3))
```

**Output**

```plaintext
0.927
0.845
```

Three consistent hits raise the cell to about 0.93, and one contradicting miss lowers it to about 0.85. This is the behavior that lets grids adapt to change while smoothing sensor noise.

**Memory scaling.** Dense grid memory grows with the volume divided by the voxel volume. A region of 100 m × 100 m × 10 m at 0.1 m resolution contains $1000 \times 1000 \times 100 = 10^8$ voxels. At 4 bytes per voxel that is about 400 MB, which is why dense 3D grids are usually restricted to local windows or replaced by sparse structures.

#### Sparse Volumetric Structures

- **Octrees (for example OctoMap):** recursively subdivide space and merge uniform regions, so large free areas cost little memory.
- **Voxel hashing / block-sparse grids:** store only blocks near observed surfaces in a hash map, so memory scales with surface area rather than volume.
- **Spatial indices (k-d trees, R-trees, spatial hashing):** accelerate nearest-neighbor and range queries over points or entities. A balanced k-d tree supports nearest-neighbor queries in $O(\log n)$ average time, though performance degrades in high dimensions.

#### Signed Distance Fields: TSDF and ESDF

A **truncated signed distance function (TSDF)** stores, per voxel, the signed distance to the nearest observed surface, truncated to a band around the surface. Surfaces can be extracted at the zero crossing. Updates use a running weighted average:

$$D_k(v) = \frac{W_{k-1}(v)\,D_{k-1}(v) + w_k(v)\,d_k(v)}{W_{k-1}(v) + w_k(v)}, \qquad W_k(v) = \min\big(W_{k-1}(v) + w_k(v),\ W_{\max}\big)$$

where $d_k(v)$ is the new truncated distance observation, $w_k(v)$ its weight, and $W_{\max}$ bounds the history so the map can adapt.

An **Euclidean signed distance field (ESDF)** stores the distance to the nearest obstacle for every voxel in a region. It lets planners evaluate clearance and its gradient in constant time:

$$\phi(p) = \begin{cases} +\min_{q \in \mathcal{O}} \lVert p - q \rVert & p \notin \mathcal{O} \\ -\min_{q \in \partial\mathcal{O}} \lVert p - q \rVert & p \in \mathcal{O} \end{cases}$$

Here $\mathcal{O}$ is the obstacle set. The gradient $\nabla\phi$ points away from the nearest obstacle, which is useful for trajectory optimization and reactive avoidance.

#### Other Geometric Forms

- **Meshes:** triangulated surfaces. Compact and good for visualization, simulation, and collision geometry, but harder to update incrementally.
- **Elevation / 2.5D maps:** a height value per ground cell, widely used for legged and outdoor robots. They cannot represent overhangs.
- **Surfels:** oriented discs with position, normal, and radius, used in dense RGB-D mapping.
- **Normal Distributions Transform (NDT) maps:** per-cell Gaussian models of points, used for scan matching and localization.
- **Costmaps:** grids derived from occupancy and other layers (inflation, social zones, keep-out areas) that encode traversal cost for a particular robot. A costmap is a task-specific view built on top of a geometric map rather than a raw world description.

### Landmark, Pose-Graph, and Topological Representations

**Landmark maps** store a sparse set of distinguishable features, each with a position estimate and covariance. They are efficient for localization.

**Pose graphs** represent the trajectory as nodes (poses) and edges (relative-motion constraints from odometry and loop closures). Optimization finds the poses that best satisfy the constraints.

A critical design rule follows from this: **attach map content to pose-graph nodes (submaps) instead of storing it in one fixed global frame.** When a loop closure adjusts the poses, the map elements move with them. A single global grid would instead need to be rebuilt.

**Topological maps** abstract space into places (nodes) and traversable connections (edges). They support long-range planning, are compact, and tolerate metric drift because only local metric accuracy is required within each place. Roadmaps and lane graphs are related structures.

### Semantic and Object-Centric Representations

**Semantic maps** attach class labels (floor, door, person, shelf) to geometry, either per point, per voxel, or per segment.

**Object-centric models** store discrete entities, each with an identity, class, pose and covariance, shape model, attributes, and history. This form is the interface that behaviors and task planners usually need, because a behavior condition such as "the door is open" or "the bin is full" is a query about an entity attribute.

A minimal entity record contains:

| Field | Purpose |
| --- | --- |
| `id` | Stable identity across time |
| `class` and class confidence | What it is, and how sure the system is |
| `pose`, `frame`, `covariance` | Where it is, in which frame, with what uncertainty |
| `velocity` | Motion estimate for dynamic entities |
| `shape` or model reference | Geometry for collision and grasping |
| `existence probability` | Likelihood the entity is real and still present |
| `last_seen`, `first_seen` | Temporal provenance |
| `attributes` | Open/closed, full/empty, locked, and similar states |
| `source` | Which sensor or module produced the estimate |

#### Entity Lifecycle

Tracked entities pass through a lifecycle that prevents spurious detections from polluting the model and prevents real objects from vanishing the moment they are occluded.

```mermaid
stateDiagram-v2
    [*] --> Tentative: first detection
    Tentative --> Confirmed: M detections in N frames
    Tentative --> [*]: too few detections
    Confirmed --> Coasting: no matching detection
    Coasting --> Confirmed: re-associated with detection
    Coasting --> Deleted: timeout or low existence probability
    Deleted --> [*]
```

#### Existence and Persistence

Whether an unseen entity should persist depends on its type. A wall should persist indefinitely, a parked vehicle for a long time, and a pedestrian for only a few seconds without observation. A common technique is to keep an existence probability that is raised by detections and decays when the entity is not observed in a place where it should have been visible.

**Example**

The following minimal world-model store implements entity updates with log-odds evidence, time-based decay, pruning, and a confidence-filtered spatial query. The clock is injected so that the logic is deterministic and testable.

```python
import math
from dataclasses import dataclass, field


class FakeClock:
    def __init__(self):
        self.t = 0.0

    def now(self):
        return self.t

    def advance(self, dt):
        self.t += dt


@dataclass
class Entity:
    id: str
    cls: str
    position: tuple
    existence: float
    last_seen: float
    attributes: dict = field(default_factory=dict)


class WorldModel:
    P_MIN, P_MAX = 0.01, 0.99

    def __init__(self, clock, half_life_s=30.0, prune_below=0.05, detect_lr=3.0):
        self.clock = clock
        self.decay_rate = math.log(2) / half_life_s
        self.prune_below = prune_below
        self.detect_lr = detect_lr            # likelihood ratio of a detection
        self.entities = {}
        self._last_step = clock.now()

    def observe(self, eid, cls, position, **attrs):
        now = self.clock.now()
        e = self.entities.get(eid)
        if e is None:
            e = Entity(eid, cls, tuple(position), 0.5, now, dict(attrs))
            self.entities[eid] = e
        p = min(max(e.existence, self.P_MIN), self.P_MAX)
        odds = p / (1.0 - p) * self.detect_lr          # Bayesian odds update
        e.existence = min(odds / (1.0 + odds), self.P_MAX)
        e.position = tuple(position)
        e.cls = cls
        e.last_seen = now
        e.attributes.update(attrs)
        return e

    def step(self):
        """Decay existence for unobserved time and prune weak entities."""
        now = self.clock.now()
        prev = self._last_step
        self._last_step = now
        for eid in list(self.entities):
            e = self.entities[eid]
            elapsed = now - max(prev, e.last_seen)
            if elapsed > 0:
                e.existence *= math.exp(-self.decay_rate * elapsed)
            if e.existence < self.prune_below:
                del self.entities[eid]

    def query_radius(self, center, radius, min_existence=0.5, cls=None):
        out = []
        for e in self.entities.values():
            if e.existence < min_existence:
                continue
            if cls is not None and e.cls != cls:
                continue
            if math.dist(e.position, center) <= radius:
                out.append(e)
        return out


clock = FakeClock()
wm = WorldModel(clock, half_life_s=30.0)
for _ in range(3):
    wm.observe("person_1", "person", (2.0, 1.0, 0.0))
    clock.advance(0.5)
    wm.step()
print(f"after 3 sightings: {wm.entities['person_1'].existence:.3f}")

clock.advance(60.0)
wm.step()
print(f"after 60 s unseen: {wm.entities['person_1'].existence:.3f}")
print("confident matches:", len(wm.query_radius((2.0, 1.0, 0.0), 1.0, min_existence=0.5)))

clock.advance(120.0)
wm.step()
print("entities remaining:", len(wm.entities))
```

**Output**

```plaintext
after 3 sightings: 0.948
after 60 s unseen: 0.237
confident matches: 0
entities remaining: 0
```

The decay toward zero is a simplified modeling choice. Production systems typically decay toward a class-dependent prior and use data association and visibility reasoning, so that an entity is not penalized for being unobserved when it could not have been seen.

### Scene Graphs

A **3D scene graph** is a hierarchical graph that organizes the environment into layers, such as building, floors, rooms, places, objects, and agents. Nodes carry geometry and attributes, and edges encode relations such as containment, adjacency, support, and traversability. Formally:

$$\mathcal{G} = (\mathcal{V}, \mathcal{E}, \mathcal{A})$$

where $\mathcal{V}$ is the node set, $\mathcal{E}$ the labeled edge set, and $\mathcal{A}$ the attributes attached to nodes and edges.

Scene graphs bridge metric perception and symbolic reasoning. A query such as "find a mug in the kitchen on a table" can be answered by graph traversal and then grounded to a metric pose. Research systems such as Kimera and Hydra build scene graphs incrementally from sensor data. [Inference: the maturity and robustness of such systems in unstructured, long-term deployments vary by system and environment.]

### Symbolic and Knowledge-Based Representations

Symbolic world models describe state as logical facts (predicates and fluents), for example `at(robot, kitchen)`, `holding(robot, mug_2)`, and `open(door_4)`. Task planners built on PDDL-style models operate on such states, and behavior conditions evaluate them.

Important design issues:

- **Grounding:** each symbol must be tied to perception (anchoring), and each predicate must have an evaluation procedure, for example `open(door)` maps to a threshold on a measured hinge angle plus a confidence.
- **Three-valued logic:** with sensing uncertainty, predicates are best treated as true, false, or unknown, with a confidence.
- **Open vs closed world:** a closed-world assumption is convenient for planning but wrong when perception is incomplete. A robot that has not looked in a drawer should not conclude the drawer is empty.
- **Knowledge bases and ontologies:** class hierarchies, affordances, and object properties (for example, "a mug is a container; containers can be filled") let the system reason about unseen objects. Knowledge-processing systems for robots, such as KnowRob, are examples of this approach.
- **Consistency:** symbolic state derived from continuous estimates can flicker as values cross thresholds. Hysteresis and temporal filtering stabilize it.

### Maps for Driving and Structured Environments

Structured domains often use **prior, curated maps**: lane-level maps (Lanelet2, OpenDRIVE) with lane geometry, connectivity, speed limits, and traffic rules, and facility maps with aisles, stations, and no-go zones. These priors are combined with live perception, and mismatches between the two (road works, a blocked aisle) trigger fallback behaviors or map-update requests. Bird's-eye-view (BEV) and semantic-occupancy grids are common intermediate representations that fuse multiple sensors into a vehicle-centered grid.

### Neural and Learned Representations

#### Neural Scene Representations

Neural radiance fields (NeRF), neural signed distance fields, and 3D Gaussian splatting represent a scene as parameters of a neural network or a set of learned primitives. They can capture appearance and fine geometry compactly and support novel-view rendering. Their use in robotics includes mapping, relocalization, and simulation asset creation. [Inference: real-time, large-scale, dynamic-scene operation on embedded robot hardware remains harder than with classical voxel or TSDF maps, though this is changing rapidly.]

#### Learned Predictive Models

A learned predictive world model approximates the transition and observation processes. In the notation of a partially observable Markov decision process (POMDP) $(\mathcal{X}, \mathcal{U}, \mathcal{Z}, T, O, R, \gamma)$, with states $x$, actions $u$, observations $z$, transition model $T(x' \mid x, u)$, and observation model $O(z \mid x)$, the learned model approximates $T$ and $O$ from data.

Major families:

| Family | Idea | Typical use |
| --- | --- | --- |
| Latent dynamics (for example RSSM-based, Dreamer family) | Encode observations to a latent state, predict latent transitions, decode observations and rewards | Model-based reinforcement learning, planning in latent space |
| Value-equivalent models (for example MuZero-style) | Learn only what is needed to predict value, reward, and policy | Planning with search without modeling raw observations |
| Joint-embedding predictive architectures (JEPA-style) | Predict future representations in embedding space rather than pixels | Representation learning that avoids modeling irrelevant detail |
| Video-generative world models | Predict future frames conditioned on actions or text | Data generation, simulation, policy evaluation |
| Object-centric and slot-based models | Decompose scenes into object latents with per-object dynamics | Manipulation, compositional generalization |
| Graph-network simulators | Model particles or meshes with message passing | Deformable objects, fluids, contact |
| Gaussian-process dynamics | Nonparametric dynamics with explicit uncertainty | Data-efficient control on low-dimensional systems |
| Residual physics | Physical model plus a learned correction | Systems with a good first-principles model |

#### Recurrent State-Space Model (RSSM)

A representative latent dynamics structure has a deterministic recurrent state $h_t$ and a stochastic latent $s_t$:

$$h_t = f_\theta(h_{t-1}, s_{t-1}, u_{t-1})$$



$$\text{prior: } p_\theta(s_t \mid h_t), \qquad \text{posterior: } q_\theta(s_t \mid h_t, z_t)$$



$$\text{decoder: } p_\theta(z_t \mid h_t, s_t), \qquad \text{reward: } p_\theta(r_t \mid h_t, s_t)$$

Training maximizes an evidence lower bound:

$$\mathcal{L}(\theta) = \sum_t \mathbb{E}_{q}\Big[\ln p_\theta(z_t \mid h_t, s_t) + \ln p_\theta(r_t \mid h_t, s_t) - \mathrm{KL}\big(q_\theta(s_t \mid h_t, z_t)\,\Vert\,p_\theta(s_t \mid h_t)\big)\Big]$$

At planning time the model is rolled forward using the prior (no observations), so the quality of long-horizon predictions depends on how well the prior matches the posterior.

#### Compounding Error

Multi-step rollouts accumulate error. Suppose the true dynamics are $L$-Lipschitz in the state, the model's one-step error is at most $\epsilon$ on the states it visits, and rollouts start from a correct state. Then the state error after $H$ steps satisfies:

$$\lVert x_H - \hat{x}_H \rVert \le \epsilon \sum_{k=0}^{H-1} L^{k}$$

For $L > 1$ this grows exponentially in $H$, and even for $L = 1$ it grows linearly. The bound assumes $\epsilon$ holds on the model's own rollout distribution, which is often violated because rollouts drift into states the training data did not cover (distribution shift). Practical remedies include short planning horizons with frequent re-observation (model-predictive control), ensembles to estimate epistemic uncertainty, and penalizing plans that enter regions of high model disagreement.

#### Hybrid Residual Models

A common hybrid decomposes dynamics into a physical model plus a learned residual:

$$x_{t+1} = f_{\text{phys}}(x_t, u_t) + g_\theta(x_t, u_t)$$

The physical term supplies structure and extrapolation, and the learned term captures unmodeled effects such as friction and aerodynamics. This often generalizes better than a purely learned model when data is limited.

### Time, Frames, and Uncertainty

#### Frames and Transforms

Each element is stored with the frame in which it is expressed, and the system maintains a transform tree (for example `map` → `odom` → `base_link` → sensor frames). A pose $^{A}T_{B} \in SE(3)$ maps coordinates from frame $B$ to frame $A$. Chaining transforms is matrix multiplication:

$$^{A}T_{C} = {}^{A}T_{B}\ {}^{B}T_{C}$$

Querying a transform at a particular timestamp requires buffering and interpolation, and a world model that ignores timestamps will mix data from different moments, which is a frequent source of subtle bugs on moving platforms.

#### Temporal Representation

- **Latest-state only:** cheap, but loses history needed for velocity estimation and debugging.
- **Windowed history:** a bounded buffer of recent states per entity supports tracking and prediction.
- **Event logs / bitemporal records:** record both *when something was true* (valid time) and *when the system learned it* (transaction time). This enables replay, auditing, and late-arriving data correction.
- **Predictions as first-class data:** predicted trajectories and future occupancy carry a time horizon and uncertainty, and are stored separately from observed state.
- **Staleness checks:** consumers should compare datum age against a maximum acceptable age rather than assume freshness.

#### Uncertainty Representations

| Representation | Where used | Notes |
| --- | --- | --- |
| Covariance matrix $\Sigma$ | Pose and position estimates | Gaussian assumption; for rotations use a tangent-space (Lie algebra) parameterization |
| Particle set | Non-Gaussian, multi-modal belief | Cost grows with dimension |
| Per-cell probability | Occupancy maps | Assumes cell independence |
| Existence probability | Tracked entities | Separate from position uncertainty |
| Class distribution | Semantic labels | Softmax scores are not automatically calibrated probabilities |
| Ensemble disagreement | Learned models | Proxy for epistemic uncertainty |
| Interval or set bounds | Safety-critical estimates | Conservative; supports guarantees |

The general belief update is the recursive Bayes filter:

$$b_t(x_t) = \eta\ p(z_t \mid x_t) \int p(x_t \mid x_{t-1}, u_t)\ b_{t-1}(x_{t-1})\ dx_{t-1}$$

where $b_t$ is the belief, $\eta$ is a normalizing constant, $p(x_t \mid x_{t-1}, u_t)$ is the motion (transition) model, and $p(z_t \mid x_t)$ is the measurement model. Kalman filters, particle filters, and occupancy-grid updates are all special cases or approximations of this recursion.

### Architecture of a World Model Service

A world model is usually implemented as a **service layer** between estimation and decision-making, so that planners and behaviors do not each rebuild their own view of the world.

```mermaid
flowchart LR
    subgraph SRC["Sources"]
        S1["Sensors"]
        S2["Proprioception"]
        S3["Prior knowledge<br/>(maps, CAD, ontology)"]
        S4["Other agents and fleet"]
    end
    subgraph EST["Estimation"]
        E1["Localization and SLAM"]
        E2["Detection and tracking"]
        E3["Semantic inference"]
    end
    subgraph WM["World model service"]
        TF["Frame and time manager"]
        G["Geometric store"]
        O["Entity store"]
        SG["Scene graph"]
        K["Symbolic fact base"]
        Q["Query and subscription API"]
    end
    subgraph CON["Consumers"]
        P["Planners"]
        B["Behavior layer"]
        SAF["Safety monitor"]
        UI["Operator interface"]
    end
    S1 --> E1
    S1 --> E2
    S2 --> E1
    S3 --> G
    S4 --> O
    E1 --> TF
    E1 --> G
    E2 --> O
    E3 --> O
    E3 --> SG
    O --> SG
    SG --> K
    O --> K
    TF --> Q
    G --> Q
    O --> Q
    SG --> Q
    K --> Q
    Q --> P
    Q --> B
    Q --> UI
    S1 -.-> SAF
    SAF -.-> P
```

The dotted path shows a design principle: the **safety monitor takes a minimal, independent, conservative path** from sensors and does not depend on the richer semantic or learned layers.

#### Architectural Patterns

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Per-module private models | Each module keeps its own world view | Simple, low coupling | Inconsistency, duplicated computation |
| Blackboard | Shared key-value variables | Easy for behavior logic | Weak on uncertainty, history, spatial queries |
| World model server | Central store with a typed query API | Consistent, auditable, testable | Potential bottleneck and single point of failure |
| Publish-subscribe layers | Each representation published as a topic | Decoupled, familiar in ROS 2 | Consumers must synchronize and reconcile themselves |
| Entity-component store | Entities with attachable typed components | Flexible, extensible schemas | Needs discipline in schema governance |
| Simulation as world model | Run a physics or digital-twin simulator to predict | Rich prediction, reuse of existing tools | Costly; fidelity and synchronization issues |

#### Query Interface Design

Consumers need a stable query interface that hides the storage details. Queries commonly return a **three-valued** answer, because "unknown" is a legitimate and important result.

```python
from typing import Optional, Protocol, Sequence


class WorldQuery(Protocol):
    def is_free(self, frame: str, xyz: tuple, t: float) -> Optional[bool]:
        """True if observed free, False if observed occupied, None if unknown."""

    def clearance(self, frame: str, xyz: tuple, t: float) -> Optional[float]:
        """Signed distance to the nearest obstacle, or None if outside coverage."""

    def find_entities(self, cls: str, region: object, min_existence: float,
                      max_age_s: float) -> Sequence[object]:
        """Entities of a class in a region that are confident and fresh."""

    def predict(self, entity_id: str, horizon_s: float) -> Optional[object]:
        """Predicted trajectory distribution for a tracked entity."""

    def fact(self, predicate: str, *args: str) -> Optional[bool]:
        """Symbolic predicate evaluation: True, False, or unknown."""
```

Interface rules that prevent common bugs:

1. Every call takes or returns a frame and a time.
2. Unknown is distinct from false.
3. Confidence and age thresholds are explicit parameters, not hidden defaults.
4. The service reports its own health (coverage, latency, last update) so consumers can degrade gracefully.

### Multi-Resolution, Local-Global, and Consistency

- **Local map plus global map:** a small, high-resolution, fast-updating local map (rolling window around the robot) feeds reactive avoidance, while a larger, coarser global map or graph feeds long-range planning.
- **Submaps:** divide the map into pieces anchored to pose-graph nodes so that loop-closure corrections propagate without rebuilding everything.
- **Cross-layer consistency:** semantic objects, geometric maps, and the scene graph describe the same world. Updates should propagate (a removed object should clear its voxels and its graph node), and inconsistencies should be detectable by audit queries.
- **Multi-robot sharing:** robots exchange map fragments or entity estimates. This requires alignment of reference frames, deduplication of the same physical entity observed by different robots, conflict resolution (by timestamp and confidence), and bandwidth-limited summaries. Conflict-free replicated data types (CRDTs) are one approach to convergent merging. [Inference: whether a CRDT approach is appropriate depends on the semantics of the data, since geometric estimates usually need probabilistic fusion rather than last-writer-wins.]

### Choosing a Representation

| Consumer | Needs | Good fit |
| --- | --- | --- |
| Local obstacle avoidance | Low latency, clearance, dynamic obstacles | Local costmap or ESDF plus tracked entities |
| Global route planning | Connectivity, traversal cost, scale | 2D costmap, roadmap, topological or lane graph |
| Manipulator collision checking | Fast signed distance, accurate geometry | ESDF or SDF, meshes, primitive shapes |
| Grasp planning | Object pose, shape, pose uncertainty | Object model with mesh, pose covariance |
| Task planning | Discrete state and relations | Symbolic fact base grounded in the entity store |
| Behavior conditions | Boolean queries with confidence | Entity attributes and predicates with age checks |
| Human motion prediction | Track histories, intent cues | Tracked entities plus a learned motion predictor |
| Localization | Repeatable features or geometry | Landmark map, NDT map, keyframe submaps |
| Operator display | Human-readable overview | Meshes, point clouds, semantic overlays, scene graph |
| Safety monitor | Conservative, independent, minimal latency | Direct occupancy from independent sensors |

#### Representative Software Components

In ROS 2 ecosystems, common building blocks include `nav_msgs/OccupancyGrid` for 2D maps, the Nav2 layered costmap, OctoMap, the `grid_map` package for elevation maps, `tf2` for the transform tree, and GPU-accelerated TSDF/ESDF mapping such as nvblox. Package names, message definitions, and capabilities vary by distribution and release, so verify them against the documentation for the version in use.

### Evaluation of World Models

| Aspect | Metrics | Notes |
| --- | --- | --- |
| Localization | Absolute and relative trajectory error | Requires ground truth or a reference system |
| Map geometry | Accuracy, completeness, Chamfer distance | Compare to survey or high-fidelity reference |
| Occupancy correctness | Precision, recall, IoU on occupied and free cells | Report unknown-cell fraction separately |
| Tracking | MOTA, identity switches, OSPA | Identity stability matters for behaviors |
| Prediction | Average and final displacement error, negative log-likelihood | Evaluate multi-modal distributions, not only the mean |
| Calibration | Reliability diagrams, expected calibration error | Confidence values must match empirical frequency |
| Consistency | Normalized estimation error squared (NEES) | Detects over- or under-confident covariances |
| Latency and staleness | End-to-end delay, update rate, age at query time | Measure under realistic load |
| Resource use | Memory, CPU/GPU, bandwidth | Track growth over long runs |
| Learned models | Multi-step rollout error, task success when planning with the model | One-step accuracy alone is misleading |

### Common Pitfalls

- **Treating unknown as free:** the most dangerous error in occupancy-based planning. Initialize unobserved space as unknown and keep it distinguishable.
- **Mixing frames or timestamps:** combining data from different frames or moments without transformation produces ghost obstacles and misaligned objects.
- **Overconfident uncertainty:** covariances that are too small cause the system to trust bad estimates and reject good measurements.
- **Static map assumptions:** maps drift out of date, and nothing in the model signals it unless change detection exists.
- **Identity churn:** unstable entity IDs break behaviors that track "the person I am following" and corrupt velocity estimates.
- **Threshold flicker in symbolic state:** predicates derived from continuous values oscillate without hysteresis or temporal filtering.
- **Unbounded growth:** maps, track histories, and logs that are never pruned eventually exhaust memory.
- **Single representation for everything:** forcing planners, grasp logic, and task reasoning to share one structure usually satisfies none of them.
- **Learned model as sole safety input:** learned predictions can fail silently out of distribution, so safety functions should not depend only on them.
- **Ground truth leakage:** using simulator ground truth in the world model during testing hides perception failures that appear on hardware.
- **Rollout error ignored:** judging a learned model by one-step prediction accuracy instead of multi-step planning performance.

### Design Checklist

1. List every consumer and the queries it makes, with latency and accuracy requirements.
2. Select a primary representation per consumer, and define the derivation path from shared sources.
3. Give every element a frame, a timestamp, a source, and an uncertainty or confidence value.
4. Distinguish unknown, free, and occupied (and true, false, and unknown for predicates).
5. Define the entity lifecycle: creation, confirmation, coasting, deletion, with class-dependent persistence.
6. Anchor map content to pose-graph nodes or submaps so loop closures do not invalidate it.
7. Cap memory and history, and define retention and pruning policies.
8. Provide a typed query interface with explicit confidence, age, and frame parameters.
9. Keep a minimal, independent, conservative path for safety functions.
10. Validate calibration and consistency, not only accuracy, and log enough to replay the model's history.
11. When using learned components, evaluate multi-step behavior, monitor uncertainty, and define a fallback to an explicit model.

### Conclusion

World model representations are the core of how an autonomous system understands its situation. Geometric structures such as occupancy grids and signed distance fields answer questions about space. Object-centric stores and scene graphs answer questions about things and their relations. Symbolic fact bases support reasoning and task planning, and learned latent models supply prediction and compact encodings. Robust architectures keep several of these representations consistent through shared frames, timestamps, and uncertainty estimates, expose them through a query interface that treats unknown as a first-class answer, and protect safety functions with a minimal, independent path. The right design follows from the consumers' needs, and it should be validated for calibration, staleness, and long-run behavior, not only for geometric accuracy.

**Related Topics**

- Recursive Bayesian filtering: Kalman, extended Kalman, and particle filters
- SLAM, pose-graph optimization, and loop closure
- Occupancy mapping, OctoMap, TSDF/ESDF pipelines, and costmap layering
- Multi-object tracking and data association
- 3D scene graphs and semantic mapping
- Perceptual anchoring and symbol grounding
- Knowledge representation, ontologies, and PDDL-style planning domains
- Model-based reinforcement learning and latent dynamics models
- Neural scene representations: NeRF and 3D Gaussian splatting
- Digital twins and simulation-based prediction
- Uncertainty quantification and calibration for learned perception
- Multi-robot map merging and distributed world models
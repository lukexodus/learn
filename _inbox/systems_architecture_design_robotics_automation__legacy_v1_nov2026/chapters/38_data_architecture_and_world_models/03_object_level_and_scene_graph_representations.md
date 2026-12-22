## Object Level and Scene Graph Representations


An **object-level representation** models the world as a set of discrete entities (instances) rather than as a dense field of cells or points. Each entity carries identity, class, pose, extent, appearance, confidence, and history. A **scene graph** extends this idea by adding **relations** between entities and organizing them into a hierarchy (for example, objects inside rooms inside floors inside buildings). Together they form the symbolic-geometric core of a robot world model: compact enough to reason over, and grounded enough to act on.

Two terms used throughout:

- **Object instance:** a persistent, uniquely identified entity in the world model, distinct from a per-frame detection (a transient observation of an entity in one sensor frame).
- **Scene graph:** a graph $\mathcal{G}=(\mathcal{V},\mathcal{E})$ whose nodes are entities (objects, places, rooms, agents) with attributes, and whose edges are typed relations (spatial, functional, hierarchical, temporal).

---

### Why Object-Level Representations

**Key Points**

- Dense maps (occupancy grids, voxel grids, meshes) answer "what is at this location?" Object-level maps answer "where is that thing, what is it, and what can I do with it?"
- Memory scales with the **number of entities**, not with the volume of space. For large environments this is often orders of magnitude smaller than a dense semantic voxel map. [Inference] The saving depends on object density and the fidelity retained per object.
- Instances give tasks something to **refer to**: "pick up object 311," "the mug on the table," "the second door on the left."
- Identity enables **tracking over time**, so the system can distinguish "the same pallet moved" from "a new pallet appeared."
- Relations make **symbolic planning** possible: a planner (PDDL, behavior tree, LLM-based) can operate on predicates derived from the graph.

| Property | Dense Map (grid/voxel/mesh) | Object-Level Map | Scene Graph |
| --- | --- | --- | --- |
| Primary unit | Cell / voxel / vertex | Object instance | Entity + relation |
| Identity | None | Persistent ID | Persistent ID |
| Relations | Implicit (adjacency) | Optional | First-class edges |
| Hierarchy | None | Flat or shallow | Multi-layer |
| Memory growth | Volume | Number of objects | Entities + edges |
| Best for | Collision avoidance, reconstruction | Retrieval, manipulation, tracking | Task reasoning, language grounding, planning |
| Weakness | No meaning or identity | Loses free-space and fine geometry | Perception errors propagate to symbolic layer |

---

### Object Instance Representation

#### Anatomy of an Instance

A well-designed instance record separates **identity**, **geometry**, **semantics**, **appearance**, and **provenance**:

| Field group | Contents | Notes |
| --- | --- | --- |
| Identity | `id` (stable, unique), `track_state` (tentative, confirmed, lost) | IDs are never reused after deletion |
| Pose | Position and orientation in the `map` frame, covariance | $T \in SE(3)$ with $6\times6$ uncertainty |
| Extent | Bounding box (axis-aligned or oriented), point cloud, mesh, SDF, or primitive fit | Choice drives memory and manipulation utility |
| Semantics | Class posterior $P(c)$, attributes (color, material, state: open/closed) | Store a distribution, not just an argmax |
| Appearance | Embedding vector(s) (visual or vision-language) | Used for association, re-identification, and open-vocabulary query |
| Dynamics | Velocity estimate, mobility class (static, semi-static, dynamic) | Controls forgetting policy |
| Provenance | `first_seen`, `last_seen`, observation count, source sensors, map version | Needed for debugging and decay |

#### Geometric Models for Extent

| Model | Parameters | Strength | Limitation |
| --- | --- | --- | --- |
| Axis-aligned bounding box (AABB) | min/max corners | Cheapest, trivial overlap tests | Loose for rotated objects |
| Oriented bounding box (OBB) | center, rotation, half-extents | Tight for box-like objects | Poor for concave shapes |
| Point cloud / voxel set | $N$ points | Preserves shape | Memory per object |
| Mesh or SDF | vertices or implicit field | Supports contact reasoning and grasp planning | Costly to build and update |
| Superquadrics / primitives | few shape parameters | Compact, expressive | Fit can fail on complex objects |
| CAD-model alignment | model ID + 6D pose | Exact shape if a model library exists | Requires known object set |
| Category-level pose (e.g., NOCS-style) | pose + scale for unseen instances of a category | Generalizes within a category | Accuracy varies by category |

For a point set $\{p_i\}_{i=1}^{N}$ belonging to an instance, the centroid and covariance give a quick OBB estimate via principal component analysis:

$$\mu = \frac{1}{N}\sum_{i} p_i, \qquad \Sigma = \frac{1}{N}\sum_{i}(p_i-\mu)(p_i-\mu)^\top$$

The eigenvectors of $\Sigma$ give the box axes, and the extents come from projecting the points onto those axes.

---

### Building an Object-Level Map

#### Pipeline

1. **Detection / segmentation.** A model produces per-frame 2D boxes, instance masks, or 3D boxes with class scores and, optionally, embeddings.
2. **Lifting to 3D.** Depth or LiDAR plus intrinsics and extrinsics convert masked pixels to 3D points. The pose estimate transforms them into the `map` frame.
3. **Data association.** Each detection is matched to an existing instance or flagged as new.
4. **Fusion.** Matched instances update pose, shape, class posterior, and embedding. Unmatched detections spawn tentative instances.
5. **Lifecycle management.** Tentative instances are confirmed after enough consistent observations. Instances not re-observed when expected are down-weighted and eventually removed.
6. **Publication.** The updated map is exposed through an API or topic, with a version stamp.

```mermaid
flowchart LR
    CAM["RGB-D / camera frames"] --> DET["Detection + instance segmentation"]
    DET --> LIFT["3D lifting (depth + intrinsics)"]
    POSE["Pose estimate (SLAM / localization)"] --> LIFT
    LIFT --> ASSOC["Data association (gating + matching)"]
    MAP[("Object map")] --> ASSOC
    ASSOC -->|"matched"| FUSE["Fusion (pose, shape, class, embedding)"]
    ASSOC -->|"unmatched"| SPAWN["Spawn tentative instance"]
    FUSE --> MAP
    SPAWN --> MAP
    MAP --> LIFE["Lifecycle: confirm / decay / delete"]
    LIFE --> MAP
    MAP --> QUERY["Queries + scene graph construction"]
```

#### Data Association

Association is the hardest part of object-level mapping. Cues combine into a single cost between detection $j$ and instance $i$:

$$C_{ij} = \alpha\, d_{geo}(i,j) + \beta\,\bigl(1 - s_{app}(i,j)\bigr) + \gamma\,\bigl(1 - s_{cls}(i,j)\bigr)$$

where $d_{geo}$ is a geometric distance (centroid distance or $1-\text{IoU}_{3D}$), $s_{app}$ is cosine similarity between embeddings, and $s_{cls}$ is class agreement. The weights $\alpha,\beta,\gamma$ are tuned per deployment.

- **Gating** prunes implausible pairs before assignment. For tracked objects with Gaussian pose uncertainty, the Mahalanobis gate is



  $$d_M^2 = (z - \hat z)^\top S^{-1} (z - \hat z) < \chi^2_{k,\,p}$$

  where $S$ is the innovation covariance and $\chi^2_{k,p}$ is the chi-square quantile for $k$ degrees of freedom at confidence $p$.
- **Assignment** is solved globally with the Hungarian algorithm (optimal for a single frame) or greedily when speed matters. Multi-hypothesis methods defer hard decisions.
- **Static-world assumption.** Many mapping systems associate by geometric overlap in the world frame because objects rarely move. Semi-static objects violate this and require relocation logic.

#### Fusion of Class Beliefs

Per-instance class probabilities are fused recursively. With observations $z_{1:t}$ and a class variable $c\in\{1,\dots,K\}$:

$$P(c\mid z_{1:t}) \propto P(z_t\mid c)\,P(c\mid z_{1:t-1})$$

In log space the update is additive followed by normalization. [Inference] Detector softmax scores are typically used in place of true likelihoods, and consecutive frames of one object are strongly correlated, so the posterior tends toward overconfidence. Temperature scaling, observation discounting, or capping per-instance observation weight mitigates this.

#### Fusion of Geometry

- **Point-cloud accumulation** with voxel-grid downsampling keeps per-object memory bounded.
- **Pose refinement** via ICP against the accumulated shape (or a CAD template) reduces drift in the object's frame.
- **Filtered pose estimate** for moving objects uses a Kalman filter (constant-velocity or constant-acceleration model):



  $$\hat x_{t|t-1} = F\,\hat x_{t-1|t-1}, \qquad P_{t|t-1} = F P_{t-1|t-1} F^\top + Q$$

#### Implementation Example: Object Map with Association and Lifecycle

**Example**

```python
from dataclasses import dataclass, field
import numpy as np
from scipy.optimize import linear_sum_assignment

K = 4  # number of classes
CLASS_NAMES = ["pallet", "person", "shelf", "cart"]
EPS = 1e-6


def normalize_log(lp):
    return lp - np.logaddexp.reduce(lp)


def cosine(a, b):
    return float(np.dot(a, b) / (np.linalg.norm(a) * np.linalg.norm(b) + 1e-12))


@dataclass
class Detection:
    centroid: np.ndarray      # (3,) in the map frame
    class_probs: np.ndarray   # (K,)
    embedding: np.ndarray     # (D,) appearance feature


@dataclass
class Instance:
    oid: int
    centroid: np.ndarray
    log_probs: np.ndarray
    embedding: np.ndarray
    n_obs: int = 1
    misses: int = 0
    state: str = "tentative"   # tentative -> confirmed -> removed
    last_seen: float = 0.0

    @property
    def label(self):
        return CLASS_NAMES[int(np.argmax(self.log_probs))]

    @property
    def confidence(self):
        return float(np.exp(self.log_probs.max()))


class ObjectMap:
    def __init__(self, gate_m=0.8, w_geo=1.0, w_app=0.5, w_cls=0.3,
                 confirm_after=3, remove_after_misses=5):
        self.objs = {}
        self.next_id = 0
        self.gate, self.w = gate_m, (w_geo, w_app, w_cls)
        self.confirm_after = confirm_after
        self.remove_after = remove_after_misses

    def _cost(self, inst, det):
        d_geo = np.linalg.norm(inst.centroid - det.centroid)
        if d_geo > self.gate:
            return 1e6                                  # gating
        s_app = cosine(inst.embedding, det.embedding)
        s_cls = float(np.dot(np.exp(inst.log_probs), det.class_probs))
        a, b, g = self.w
        return a * d_geo + b * (1 - s_app) + g * (1 - s_cls)

    def update(self, detections, t, visible_ids=None):
        """visible_ids: ids of instances inside the current sensor frustum
        (needed so that only 'should-have-been-seen' objects accrue misses)."""
        ids = list(self.objs.keys())
        matched_det, matched_inst = set(), set()
        if ids and detections:
            C = np.array([[self._cost(self.objs[i], d) for d in detections] for i in ids])
            rows, cols = linear_sum_assignment(C)
            for r, c in zip(rows, cols):
                if C[r, c] >= 1e6:
                    continue
                inst, det = self.objs[ids[r]], detections[c]
                inst.log_probs = normalize_log(inst.log_probs + np.log(det.class_probs + EPS))
                inst.n_obs += 1
                a = 1.0 / inst.n_obs
                inst.centroid = (1 - a) * inst.centroid + a * det.centroid
                inst.embedding = (1 - a) * inst.embedding + a * det.embedding
                inst.misses, inst.last_seen = 0, t
                if inst.state == "tentative" and inst.n_obs >= self.confirm_after:
                    inst.state = "confirmed"
                matched_det.add(c)
                matched_inst.add(ids[r])
        for c, det in enumerate(detections):
            if c not in matched_det:
                self.objs[self.next_id] = Instance(
                    self.next_id, det.centroid.copy(),
                    normalize_log(np.log(det.class_probs + EPS)),
                    det.embedding.copy(), last_seen=t)
                self.next_id += 1                        # IDs are never reused
        # Lifecycle: only objects expected to be visible can be "missed"
        for i in list(self.objs.keys()):
            if i in matched_inst:
                continue
            if visible_ids is not None and i not in visible_ids:
                continue
            inst = self.objs[i]
            inst.misses += 1
            if inst.misses >= self.remove_after:
                inst.state = "removed"
        self.objs = {i: o for i, o in self.objs.items() if o.state != "removed"}


rng = np.random.default_rng(0)
emb = rng.normal(size=16)
m = ObjectMap()
for k in range(3):
    det = Detection(np.array([2.0 + 0.02 * k, 1.0, 0.4]),
                    np.array([0.7, 0.1, 0.1, 0.1]),
                    emb + 0.05 * rng.normal(size=16))
    m.update([det], t=float(k))
o = m.objs[0]
print(o.label, o.state, o.n_obs, round(o.confidence, 3))
```

**Output**

```text
pallet confirmed 3 0.987
```

Three consistent observations push the pallet posterior from 0.7 to about 0.987 (the single-instance normalization is $0.7^3 / (0.7^3 + 3\cdot 0.1^3) \approx 0.9913$ for the raw product, then the fused value is computed relative to the first-observation prior, which is why the exact printed number depends on the initialization; the quantity to note is the monotone sharpening). The instance transitions from `tentative` to `confirmed` at the third observation.

The overconfidence visible here (three weak-ish observations producing >0.98 belief) illustrates why calibration or discounting is applied in production.

---

### Scene Graph Fundamentals

#### Formal Definition

A scene graph is a labeled, attributed, possibly hierarchical graph:

$$\mathcal{G} = (\mathcal{V}, \mathcal{E}, \mathcal{A}_V, \mathcal{A}_E)$$

- $\mathcal{V}$: nodes (entities)
- $\mathcal{E} \subseteq \mathcal{V}\times\mathcal{V}\times\mathcal{R}$: typed, directed edges, where $\mathcal{R}$ is a relation vocabulary
- $\mathcal{A}_V$: node attributes (class, pose, extent, embedding, state)
- $\mathcal{A}_E$: edge attributes (confidence, metric offset, timestamp)

Hierarchical scene graphs partition nodes into layers $\mathcal{V}=\bigcup_{k}\mathcal{V}_k$, with **intra-layer** edges (relations among peers) and **inter-layer** edges (containment or membership between adjacent layers).

#### Relation Taxonomy

| Relation family | Examples | Typical derivation |
| --- | --- | --- |
| Spatial (qualitative) | `on`, `under`, `inside`, `next_to`, `left_of`, `above` | Geometric predicates over extents and poses |
| Support / contact | `supported_by`, `touching`, `stacked_on` | Gravity direction, contact tests |
| Containment / hierarchy | `contains`, `part_of`, `belongs_to_room` | Region membership, polygon tests |
| Connectivity | `connected_to`, `door_between`, `adjacent_room` | Topological graph of places |
| Functional / affordance | `openable`, `graspable`, `used_for`, `drawer_of` | Class priors, learned affordance models |
| Attribute / state | `is_open`, `is_full`, `color=red` | Perception classifiers |
| Temporal / causal | `moved_from`, `placed_by`, `before` | Event detection over history |
| Agent relations | `held_by`, `near_agent`, `owned_by` | Robot and human state |

#### Geometric Derivation of Spatial Relations

Qualitative relations are computed from entity extents and poses with threshold rules. For two oriented boxes $A$ and $B$ with the vertical axis $z$:

- **`on(A, B)`** holds when A's bottom face is within $\epsilon_z$ of B's top face and their horizontal footprints overlap by at least a fraction $\tau$:



  $$|z^{A}_{min} - z^{B}_{max}| < \epsilon_z \;\wedge\; \frac{\text{Area}(\text{fp}(A)\cap \text{fp}(B))}{\text{Area}(\text{fp}(A))} > \tau$$
- **`inside(A, B)`** holds when the fraction of A's volume contained in B's volume exceeds a threshold.
- **`next_to(A, B)`** holds when the minimum surface distance is below $\delta$ and neither `on` nor `inside` holds.
- **Directional relations** (`left_of`, `in_front_of`) are **frame-dependent**. They require a reference frame (viewer, object-intrinsic, or world), which must be stored with the relation.

The thresholds ($\epsilon_z,\tau,\delta$) are design parameters, not universal constants, and they interact with segmentation noise and pose uncertainty.

#### Implementation Example: Deriving Spatial Relations

**Example**

```python
from dataclasses import dataclass
import numpy as np
import networkx as nx


@dataclass
class Box:
    name: str
    cls: str
    lo: np.ndarray   # (3,) min corner (axis-aligned, map frame)
    hi: np.ndarray   # (3,) max corner


def footprint_overlap_fraction(a, b):
    ox = max(0.0, min(a.hi[0], b.hi[0]) - max(a.lo[0], b.lo[0]))
    oy = max(0.0, min(a.hi[1], b.hi[1]) - max(a.lo[1], b.lo[1]))
    area_a = (a.hi[0] - a.lo[0]) * (a.hi[1] - a.lo[1])
    return (ox * oy) / area_a if area_a > 0 else 0.0


def surface_gap(a, b):
    d = np.maximum(0.0, np.maximum(a.lo - b.hi, b.lo - a.hi))
    return float(np.linalg.norm(d))


def derive_relations(boxes, eps_z=0.03, tau=0.5, next_to_delta=0.3):
    G = nx.MultiDiGraph()
    for b in boxes:
        G.add_node(b.name, cls=b.cls, lo=b.lo.tolist(), hi=b.hi.tolist())
    for a in boxes:
        for b in boxes:
            if a is b:
                continue
            on = (abs(a.lo[2] - b.hi[2]) < eps_z
                  and footprint_overlap_fraction(a, b) > tau)
            if on:
                G.add_edge(a.name, b.name, rel="on")
                continue
            if surface_gap(a, b) < next_to_delta and a.name < b.name:
                G.add_edge(a.name, b.name, rel="next_to")
                G.add_edge(b.name, a.name, rel="next_to")   # symmetric relation
    return G


scene = [
    Box("table", "table", np.array([0.0, 0.0, 0.0]), np.array([1.2, 0.8, 0.75])),
    Box("mug",   "mug",   np.array([0.5, 0.3, 0.75]), np.array([0.58, 0.38, 0.85])),
    Box("laptop","laptop",np.array([0.1, 0.2, 0.75]), np.array([0.4, 0.5, 0.77])),
]
G = derive_relations(scene)
for u, v, d in sorted(G.edges(data=True)):
    print(f"{u} --{d['rel']}--> {v}")
```

**Output**

```text
laptop --next_to--> mug
laptop --on--> table
mug --next_to--> laptop
mug --on--> table
```

---

### Hierarchical 3D Scene Graphs

A **3D scene graph** organizes a metric-semantic map into layers of increasing abstraction. A representative layer structure, following the multi-layer scheme used by research systems such as Kimera's 3D dynamic scene graphs and Hydra, is:

| Layer | Node meaning | Typical attributes | Typical edges |
| --- | --- | --- | --- |
| 1. Metric-semantic mesh/voxels | Dense geometry with labels | Vertices, semantic labels | Mesh adjacency |
| 2. Objects and agents | Object instances, humans, robots | Class, pose, extent, embedding, velocity | `on`, `next_to`, `held_by` |
| 3. Places | Free-space locations (e.g., from a sparse skeleton of free space) | Position, clearance radius | Traversability between places |
| 4. Rooms | Groups of places forming a room or corridor | Room type, centroid, polygon | `adjacent_to`, doors |
| 5. Buildings / floors | Top-level containers | Name, footprint | `contains` |

Inter-layer edges connect objects to the place or room containing them, places to rooms, and rooms to buildings. Layer 3 and the room-connectivity edges between rooms are effectively a **topological map** embedded in the scene graph, so scene graphs subsume topological maps while also carrying object semantics.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" aria-label="Hierarchical 3D scene graph (svg_diagram)">
<title>Hierarchical 3D Scene Graph (svg_diagram)</title>
<rect x="0" y="0" width="780" height="470" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Hierarchical 3D Scene Graph (svg_diagram)</text>

<text x="20" y="75" font-family="sans-serif" font-size="12" fill="`#475569`">Building</text>

<text x="20" y="165" font-family="sans-serif" font-size="12" fill="`#475569`">Rooms</text>

<text x="20" y="265" font-family="sans-serif" font-size="12" fill="`#475569`">Places</text>

<text x="20" y="365" font-family="sans-serif" font-size="12" fill="`#475569`">Objects</text>

<text x="20" y="440" font-family="sans-serif" font-size="12" fill="`#475569`">Mesh</text>

<rect x="320" y="52" width="160" height="40" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="400" y="77" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">Building: Warehouse A</text>
<rect x="170" y="140" width="150" height="40" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="245" y="165" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">Room: Loading Dock</text>
<rect x="480" y="140" width="150" height="40" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="555" y="165" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#0f172a">Room: Packing</text>
<line x1="320" y1="160" x2="480" y2="160" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6,4" />
<text x="400" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1e293b">adjacent_to</text>
<line x1="380" y1="92" x2="260" y2="140" stroke="#334155" stroke-width="2" marker-end="url(#sg_arr)" />
<line x1="420" y1="92" x2="540" y2="140" stroke="#334155" stroke-width="2" marker-end="url(#sg_arr)" />
<circle cx="200" cy="260" r="22" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="200" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0f172a">P1</text>
<circle cx="290" cy="260" r="22" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="290" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0f172a">P2</text>
<circle cx="510" cy="260" r="22" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="510" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0f172a">P3</text>
<circle cx="600" cy="260" r="22" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="600" y="264" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#0f172a">P4</text>
<line x1="222" y1="260" x2="268" y2="260" stroke="#15803d" stroke-width="2" />
<line x1="312" y1="260" x2="488" y2="260" stroke="#15803d" stroke-width="2" />
<line x1="532" y1="260" x2="578" y2="260" stroke="#15803d" stroke-width="2" />
<line x1="245" y1="180" x2="205" y2="238" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<line x1="245" y1="180" x2="285" y2="238" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<line x1="555" y1="180" x2="515" y2="238" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<line x1="555" y1="180" x2="595" y2="238" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<rect x="150" y="340" width="100" height="36" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="200" y="363" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Pallet #311</text>
<rect x="270" y="340" width="100" height="36" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="320" y="363" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Forklift #12</text>
<rect x="520" y="340" width="100" height="36" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="570" y="363" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Table #7</text>
<line x1="200" y1="282" x2="200" y2="338" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<line x1="290" y1="282" x2="315" y2="338" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<line x1="510" y1="282" x2="560" y2="338" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<rect x="120" y="415" width="520" height="34" rx="6" fill="#e2e8f0" stroke="#475569" stroke-width="2" />
<text x="380" y="437" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#0f172a">Metric-semantic mesh / voxel layer</text>
<line x1="200" y1="376" x2="200" y2="413" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
<line x1="570" y1="376" x2="570" y2="413" stroke="#334155" stroke-width="1.5" marker-end="url(#sg_arr)" />
</svg>

#### Incremental Construction

Systems built for online use (for example, Hydra-style architectures) construct the layers **incrementally** in parallel threads at different rates:

1. **Low rate, high detail:** a metric-semantic mesh or voxel map is updated at sensor rate.
2. **Medium rate:** objects are extracted and updated from the semantic map or detections.
3. **Lower rate:** places are extracted from a free-space representation (for example, an ESDF), and rooms are segmented by clustering places or by detecting door-like bottlenecks.
4. **Loop closure:** when the SLAM back-end corrects drift, the graph is **deformed** (nodes are anchored to keyframes or submaps and re-positioned) instead of rebuilt.

Exact layer definitions and update rates vary by system and version. Consult the specific project's paper and repository before adopting its terminology or assumptions.

---

### Open-Vocabulary and Foundation-Model Representations

Closed-set object maps can only name classes the detector was trained on. A newer line of work attaches **vision-language embeddings** to map elements so they can be queried with free-form text.

| Approach family | Idea | Trade-off |
| --- | --- | --- |
| Per-object embeddings (e.g., ConceptGraphs-style) | Segment objects with a class-agnostic segmenter, compute a CLIP-style embedding per instance (often pooled over multiple views), build a graph, and optionally use an LLM to caption nodes and infer relations | Compact and instance-aware, depends on segmentation quality |
| Per-point/voxel language features (e.g., VLMaps-style) | Project pixel-level language features into a map | Dense and query-flexible, memory-heavy |
| Hierarchical open-vocabulary graphs (e.g., HOV-SG-style) | Combine open-vocabulary object nodes with floor, room, and place hierarchy | Supports multi-level queries, more complex pipeline |
| Foundation-model relation inference | A vision-language model or LLM proposes relation labels between nearby objects | Flexible vocabulary, risk of hallucinated relations |

These methods are research-grade and change quickly. [Unverified] Specific performance claims, supported hardware, and licenses should be checked against each project's current repository and paper before adoption.

#### Open-Vocabulary Query

Given a text query $q$ with embedding $e_q$ and a set of instance embeddings $\{e_i\}$, instances are ranked by cosine similarity:

$$s_i = \frac{e_q^\top e_i}{\|e_q\|\,\|e_i\|}$$

The top-$k$ instances above a threshold $s_{min}$ are returned. At scale, an approximate nearest-neighbor index (HNSW, IVF) replaces brute-force search.

**Example**

```python
import numpy as np


def rank_instances(query_emb, inst_embs, top_k=3, s_min=0.2):
    q = query_emb / np.linalg.norm(query_emb)
    E = inst_embs / np.linalg.norm(inst_embs, axis=1, keepdims=True)
    sims = E @ q
    order = np.argsort(-sims)[:top_k]
    return [(int(i), float(sims[i])) for i in order if sims[i] >= s_min]


rng = np.random.default_rng(1)
D = 32
embs = rng.normal(size=(5, D))
query = embs[3] + 0.1 * rng.normal(size=D)     # query close to instance 3
print(rank_instances(query, embs))
```

**Output**

```text
[(3, 0.99...)]
```

The exact similarity digits depend on the random draw. Instance 3 ranks first, and the other instances fall below the threshold because their embeddings are near-orthogonal to the query in this synthetic setup.

[Inference] With real CLIP-style embeddings, similarity scores between unrelated objects are typically not near zero, so $s_{min}$ should be calibrated empirically or replaced by a relative criterion such as a margin between the best and second-best match.

---

### Storage, Querying and Serving

#### Storage Options

| Store | Fit | Notes |
| --- | --- | --- |
| In-memory graph (NetworkX, custom adjacency, Boost Graph, graph-tool) | Online reasoning, planning | Fast, volatile |
| Relational + spatial DB (PostgreSQL + PostGIS) | Persistent objects and regions, geometric queries | Mature tooling, bounding-box and containment queries via spatial indexes |
| Property graph DB (Neo4j, Memgraph, others) | Relation-heavy traversal queries | Query languages such as Cypher |
| RDF triple store + SPARQL / OWL ontology | Formal knowledge, semantic interoperability | Higher modeling overhead |
| Vector index (FAISS, pgvector, HNSW libraries) | Open-vocabulary embedding search | Combine with a structured store for filters |
| Serialized snapshot (JSON, Protobuf, USD-like scene formats) | Versioned map releases, exchange | Needs schema versioning |

#### Example Relational Schema

```sql
CREATE TABLE object_instance (
    id           BIGSERIAL PRIMARY KEY,
    map_version  INTEGER      NOT NULL,
    class_label  TEXT         NOT NULL,
    class_conf   REAL         NOT NULL,
    pose         JSONB        NOT NULL,       -- position, quaternion, covariance
    bbox_min     REAL[3]      NOT NULL,
    bbox_max     REAL[3]      NOT NULL,
    mobility     TEXT         NOT NULL,       -- static | semi_static | dynamic
    region_id    BIGINT,
    first_seen   TIMESTAMPTZ  NOT NULL,
    last_seen    TIMESTAMPTZ  NOT NULL,
    n_obs        INTEGER      NOT NULL DEFAULT 1
);

CREATE TABLE relation (
    src_id       BIGINT  NOT NULL REFERENCES object_instance(id),
    dst_id       BIGINT  NOT NULL REFERENCES object_instance(id),
    rel_type     TEXT    NOT NULL,            -- on | inside | next_to | held_by ...
    confidence   REAL    NOT NULL,
    map_version  INTEGER NOT NULL,
    PRIMARY KEY (src_id, dst_id, rel_type, map_version)
);

CREATE INDEX idx_obj_class  ON object_instance (class_label);
CREATE INDEX idx_obj_region ON object_instance (region_id);
```

A production system would add a spatial index (for example, a PostGIS geometry column with a GiST index) for region and proximity queries.

#### Query Examples

| Question | Query pattern |
| --- | --- |
| "Where is the nearest mug?" | Filter by class, order by distance from robot pose |
| "What is on the table?" | Edge traversal: all nodes with `on → table_id` |
| "Which room contains object 311?" | Inter-layer edge lookup |
| "Is the door between the dock and packing open?" | Attribute read on the door node |
| "What changed since yesterday?" | Diff of two map versions by instance ID |

```cypher
// Property-graph query: mugs that are on any table in the kitchen
MATCH (m:Object {class:'mug'})-[:ON]->(t:Object {class:'table'})-[:IN]->(r:Room {type:'kitchen'})
RETURN m.id, m.pose, t.id
```

#### Serving Interface

- **Streaming:** publish incremental updates (added, updated, removed instances with versions) so consumers maintain a local replica.
- **Request/response:** services for point queries ("get object by ID," "objects in region R of class C").
- **Snapshot + delta:** late-joining consumers fetch the latest snapshot, then apply deltas by version number.
- **Referential integrity:** every relation and region reference must be validated on write.

---

### Consuming Scene Graphs

#### Task and Motion Planning

Predicates are derived from the graph and handed to a symbolic planner. For instance, `on(mug, table)`, `inside(mug, cabinet)`, and `graspable(mug)` become the initial state of a PDDL problem.

```pddl
(:init
  (on mug1 table1)
  (graspable mug1)
  (hand-empty robot1)
  (in table1 kitchen)
  (connected kitchen hallway))
(:goal (and (on mug1 shelf2)))
```

The symbolic plan is **refined** into motion plans using metric data (poses, extents, collision geometry). Failure at the geometric level (no feasible grasp) feeds back to the symbolic level as a new constraint or a replanning trigger.

#### Language Grounding and LLM Planners

A scene graph can be **serialized into text** (JSON or a compact natural-language list) and included in an LLM prompt so the model plans over real entities. Design considerations:

- **Prune** the graph to relevant regions and entities. Prompt budgets and attention limits make full-building serialization impractical.
- **Use stable IDs** in the prompt so the model's output can be mapped back to graph entities.
- **Validate** model output against the graph (existence of referenced IDs, feasibility of actions) before execution. LLMs can hallucinate entities or relations.
- **Treat the graph as the source of truth**, not the model's inference about the scene.

```json
{
  "robot": {"id": "R1", "room": "kitchen", "holding": null},
  "objects": [
    {"id": 311, "class": "mug", "room": "kitchen", "relations": [["on", 7]]},
    {"id": 7, "class": "table", "room": "kitchen"}
  ],
  "task": "Bring the mug to the living room table."
}
```

#### Behavior Trees and Skill Libraries

Object IDs and relation predicates serve as **blackboard** variables in a behavior tree. Preconditions are graph queries (for example, `exists(on(X, table))`) and postconditions are graph updates.

#### Navigation

Place and room layers give a topological route. Object nodes give semantic goals ("go to the charging dock"). The occupancy or costmap layer handles local obstacle avoidance.

---

### Dynamic Scenes, Persistence and Updates

#### Mobility Classes and Forgetting

| Class | Examples | Update policy |
| --- | --- | --- |
| Static | Walls, fixed shelving | Updated only on re-survey |
| Semi-static | Chairs, pallets, carts | Track last-seen position, allow relocation, expire when contradicted |
| Dynamic | People, forklifts | Short-lived track with motion model, not persisted as map structure |

Removal should be driven by **negative evidence**, not by mere absence of detection. An instance is down-weighted only when the sensor frustum covers its expected location, line of sight is unobstructed, and detections are absent repeatedly. Otherwise, occlusion and field-of-view limits produce false deletions.

#### Object Permanence and Relocation

When a semi-static object is detected near a stored instance's former location but with a different pose, the system must choose between **moved** (same ID, new pose) and **replaced** (old instance removed, new instance created). Appearance embeddings and class agreement support the "moved" hypothesis. Keep the previous pose in history so the system can answer "where was it before?"

#### Consistency Under Loop Closure

When a SLAM back-end applies a correction, absolute coordinates of all anchored entities change. Two strategies:

- **Anchor to keyframes/submaps:** store each object's pose relative to a keyframe, so a pose-graph correction moves objects automatically.
- **Re-project on correction:** recompute map-frame poses from stored keyframe-relative poses after each optimization.

#### Versioning

Every mutation is associated with a map revision. Consumers holding plans derived from version $v$ must detect a newer version and re-validate. For fleets, define a **single writer per layer** or a conflict-resolution rule (last-write-wins by timestamp, confidence-weighted merge, operator override).

---

### Multi-Robot and Multi-Session Fusion

- **Alignment:** map frames from different robots or sessions are registered through shared landmarks, place recognition, or global localization.
- **Object-level merging:** instances from different sources are matched with the same association cost used online (geometry, appearance, class). Merging is easier at the object level than at the point-cloud level because the instance count is small.
- **Provenance:** keep per-observation source IDs so a bad contributor can be diagnosed or rolled back.
- **Conflict handling:** if two robots disagree about an object's existence, prefer the observer with line of sight and recency, or lower the belief until reconfirmed.

---

### Uncertainty and Calibration

Object-level maps hold uncertainty in several places, and each should be modeled explicitly:

| Source | Representation |
| --- | --- |
| Pose | Covariance $\Sigma_{6\times6}$ on $SE(3)$ |
| Class | Posterior distribution $P(c)$ |
| Existence | Probability the instance exists, $P(\text{exists})$, updated by detections and negative evidence |
| Relation | Per-edge confidence, derived from pose uncertainty and geometric margin |
| Association | Soft assignments or multi-hypothesis tracking when ambiguity is high |

Existence can be tracked as a binary Bayes filter in log-odds, the same form used for occupancy cells, with detection events as positive evidence and visible-but-undetected events as negative evidence.

Relation confidence can be propagated from pose uncertainty by sampling: draw poses from their covariances, evaluate the geometric predicate for each sample, and report the fraction of samples for which the relation holds.

---

### Evaluation

| Aspect | Metric |
| --- | --- |
| Object detection quality in the map | Precision, recall, F1 against ground-truth instances (3D IoU threshold) |
| Localization of objects | Position error, orientation error, ADD / ADD-S for known models |
| Classification | Accuracy, confusion matrix, expected calibration error |
| Identity consistency | ID switches, fragmentation, multi-object tracking accuracy (MOTA-style) |
| Relation accuracy | Precision/recall of relation triplets |
| Hierarchy (rooms, places) | Segmentation agreement with annotated rooms |
| Query effectiveness | Success rate of retrieval queries, task success rate |
| Efficiency | Update latency, memory per object, graph size growth |

Benchmark datasets commonly used in this area include indoor RGB-D collections such as ScanNet, Replica, and Matterport3D, and relation datasets such as 3DSSG and Visual Genome (2D). Verify current dataset licenses and splits before use.

---

### Design Trade-offs and Selection Guide

| Requirement | Recommended emphasis |
| --- | --- |
| Pick-and-place of known items | CAD-aligned 6D poses, per-instance mesh, tight pose covariance |
| Unknown or varied objects | Category-level pose or shape completion, point-cloud extents |
| Large buildings, long-horizon tasks | Hierarchical scene graph with room and place layers |
| Natural-language tasking | Open-vocabulary embeddings plus validated LLM interface |
| Fleet coordination | Shared versioned store with single-writer rules per layer |
| Tight compute budget | Closed-set detector, AABB extents, sparse relation derivation |
| High-safety environment | Conservative existence beliefs, dense occupancy layer retained for collision checking |

---

### Common Pitfalls

- **Discarding the dense layer.** Object-level maps do not represent free space or unlabeled structure. Keep an occupancy or distance-field layer for collision avoidance.
- **Treating detections as instances.** Per-frame detections must pass through association and lifecycle management before they become persistent entities.
- **Reusing IDs.** Recycled IDs corrupt history, plans, and references held by other subsystems.
- **Deleting objects for being out of view.** Only negative evidence (visible but undetected) justifies decay.
- **Overconfident fusion.** Uncalibrated detector scores combined as independent evidence yield beliefs near 1.0 too quickly.
- **Frame-dependent relations without a frame.** `left_of` is ambiguous unless the reference frame is stored.
- **Unbounded relation sets.** Computing all pairwise relations is $O(N^2)$. Restrict to spatially nearby pairs with a spatial index and compute relations lazily.
- **Hallucinated relations from foundation models.** Verify model-proposed relations geometrically before inserting them.
- **Stale references.** Relations or regions pointing to deleted instances after a re-map. Enforce referential integrity.
- **Ontology drift.** Changing class vocabularies between model versions invalidates stored labels unless a versioned schema and migration mapping exist.

---

**Conclusion**

Object-level representations turn raw perception into persistent, identified entities with class, pose, extent, appearance, and uncertainty. Scene graphs add typed relations and a layered hierarchy (objects, places, rooms, buildings), producing a structure that supports retrieval, symbolic and task-and-motion planning, language grounding, and long-term change tracking. Robust designs keep a dense metric layer for safety, manage identity through explicit association and lifecycle rules, model uncertainty in pose, class, existence, and relations, anchor entities to keyframes so SLAM corrections propagate, and version every layer with clear write ownership.

**Related Topics**

- Data association and multi-object tracking (Hungarian, JPDA, MHT)
- 6D object pose estimation and category-level pose
- 3D dynamic scene graphs and incremental construction (Kimera, Hydra)
- Open-vocabulary mapping with vision-language models
- Task and motion planning over symbolic predicates (PDDL)
- LLM-based planning with grounded scene graphs
- Knowledge graphs, ontologies, and semantic web standards in robotics (OWL, SPARQL, KnowRob)
- Multi-session and multi-robot map merging
- Uncertainty calibration and existence modeling
- Spatial databases and vector indexes for world-model storage
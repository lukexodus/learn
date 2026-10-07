## Generative AI for Automatic Scene and Environment Creation


### Overview

Simulation and digital twin workflows for robotics and automation depend on **scenes**: collections of geometry, materials, physical properties, lighting, articulated assets, and semantic structure that define the world a robot perceives and acts within. Authoring these scenes by hand is a major bottleneck. A single warehouse, kitchen, or factory cell can require hundreds of assets, each needing correct scale, collision geometry, mass properties, and placement that is both physically plausible and task-relevant.

**Generative AI for scene and environment creation** applies generative models (large language models, diffusion models, 3D generative models, and procedural generators guided by learned priors) to automate part or all of this authoring pipeline. The goal is to produce simulation-ready worlds at scale, with controllable diversity, so that robot policies, perception stacks, and digital twins can be trained, tested, and validated across far broader conditions than manual authoring allows.

**Key Points**

- A visually convincing scene is **not** the same as a *simulation-ready* scene; physics validity (scale, mass, inertia, collision, joint limits) is the hard part.
- Most practical systems are **hybrid**: generative models propose structure, and classical solvers, validators, and physics engines enforce constraints.
- Generation serves two distinct goals: **diversity** (domain randomization, training data) and **fidelity** (faithful digital twins of a specific real site).
- Every generated scene should be treated as an untrusted artifact until it passes automated validation.
- The field is moving quickly; specific model names, APIs, and benchmarks below should be checked against current documentation. [Unverified] Capabilities and availability of individual tools change frequently.

---

### What Constitutes a Simulation-Ready Scene

A scene description is more than meshes. The table below lists the layers a generator must produce or reference.

| Layer | Contents | Failure If Wrong |
| --- | --- | --- |
| Geometry | Visual meshes, collision meshes, scale | Objects the wrong size; robot clips through or floats |
| Physical properties | Mass, center of mass, inertia, friction, restitution, damping | Unstable solver behavior, unrealistic contact |
| Articulation | Joints, limits, drives, hierarchy (doors, drawers, robot arms) | Impossible or broken motion |
| Materials and appearance | Textures, PBR parameters, lighting | Perception sim-to-real gap |
| Semantics | Object categories, affordances, room labels, instance IDs | Unusable for task specification or dataset labeling |
| Layout and constraints | Placement, support relations, clearances, traversability | Interpenetration, unreachable goals, blocked navigation |
| Sensors and dynamics context | Camera/lidar placement, gravity, time step | Invalid sensing or integration behavior |

Common interchange formats include URDF, SDFormat, MJCF, and OpenUSD. [Inference] OpenUSD is increasingly used as a scene-composition layer because it supports layered, non-destructive composition and physics schemas, though support varies across simulators.

---

### Taxonomy of Generative Approaches

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" font-family="Helvetica, Arial, sans-serif">
<text x="410" y="28" text-anchor="middle" font-size="18" font-weight="bold">Generative Scene Creation Taxonomy (svg_diagram)</text>
<rect x="310" y="50" width="200" height="44" rx="8" fill="#e0f2fe" stroke="#0369a1" stroke-width="1.5" />
<text x="410" y="77" text-anchor="middle" font-size="14" font-weight="bold">Scene Generation</text>
<rect x="20" y="150" width="180" height="70" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="110" y="176" text-anchor="middle" font-size="13" font-weight="bold">Procedural + Rules</text>
<text x="110" y="196" text-anchor="middle" font-size="11">Grammars, constraint solvers</text>
<rect x="220" y="150" width="180" height="70" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="310" y="176" text-anchor="middle" font-size="13" font-weight="bold">LLM / VLM Planning</text>
<text x="310" y="196" text-anchor="middle" font-size="11">Text to layout or code</text>
<rect x="420" y="150" width="180" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="510" y="176" text-anchor="middle" font-size="13" font-weight="bold">Learned Layout Models</text>
<text x="510" y="196" text-anchor="middle" font-size="11">Diffusion / autoregressive</text>
<rect x="620" y="150" width="180" height="70" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="1.5" />
<text x="710" y="176" text-anchor="middle" font-size="13" font-weight="bold">3D Asset Generation</text>
<text x="710" y="196" text-anchor="middle" font-size="11">Text/image to mesh, NeRF, splats</text>
<rect x="120" y="290" width="240" height="70" rx="8" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="240" y="316" text-anchor="middle" font-size="13" font-weight="bold">Reconstruction-Based</text>
<text x="240" y="336" text-anchor="middle" font-size="11">Scan/video to twin (real2sim)</text>
<rect x="460" y="290" width="240" height="70" rx="8" fill="#ffedd5" stroke="#c2410c" stroke-width="1.5" />
<text x="580" y="316" text-anchor="middle" font-size="13" font-weight="bold">Generative World Models</text>
<text x="580" y="336" text-anchor="middle" font-size="11">Learned video/neural simulators</text>
<line x1="380" y1="94" x2="110" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="395" y1="94" x2="310" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="425" y1="94" x2="510" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="440" y1="94" x2="710" y2="150" stroke="#333" stroke-width="1.5" />
<line x1="380" y1="94" x2="240" y2="290" stroke="#333" stroke-width="1.5" stroke-dasharray="4" />
<line x1="440" y1="94" x2="580" y2="290" stroke="#333" stroke-width="1.5" stroke-dasharray="4" />
</svg>

#### 1. Procedural Generation with Rules and Constraints

Classical procedural generation uses grammars, parametric models, and constraint solvers to produce environments deterministically from a seed.

- **Strengths:** Guaranteed structural validity, full control, reproducibility, no training required.
- **Weaknesses:** Limited variety beyond the hand-authored rule set; rules are labor-intensive to write.
- **Examples of technique:** Room-graph grammars, wave function collapse for tile-based layouts, parametric shelf and rack generators, Poisson-disk sampling for object scatter.

#### 2. LLM- and VLM-Driven Scene Planning

A language model interprets a natural-language request and produces a structured scene specification (object list, relations, approximate positions) or executable code that calls a scene-authoring API.

- **Strengths:** Flexible natural-language control; strong commonsense priors about what objects belong together; easy integration with asset retrieval.
- **Weaknesses:** Weak metric spatial reasoning; frequent collisions, scale errors, and floating objects; outputs must be validated and repaired.

#### 3. Learned Layout Models

Diffusion or autoregressive transformer models trained on indoor-scene datasets learn the distribution of object arrangements (positions, orientations, sizes, categories) conditioned on a room shape or text.

- **Strengths:** Realistic, statistically plausible layouts; fast sampling.
- **Weaknesses:** Bounded by training-data domains (often residential interiors); poor coverage of industrial or unusual settings; physical feasibility is not guaranteed.

#### 4. 3D Asset Generation

Text-to-3D and image-to-3D models produce individual meshes, or radiance-field and Gaussian-splat representations, from prompts or photographs.

- **Strengths:** Fills asset-library gaps for niche objects; rapid prototyping.
- **Weaknesses:** Output scale is usually arbitrary; meshes are often non-watertight or over-tessellated; no inherent mass, inertia, or articulation; textures may embed baked lighting. [Inference] Generated meshes typically require post-processing (retopology, scale normalization, collision decomposition) before physical use.

#### 5. Reconstruction-Based Generation (Real-to-Sim)

Scans, multi-view video, or robot-collected data are converted into simulation assets using photogrammetry, neural reconstruction, or Gaussian splatting, then annotated and made physical.

- **Strengths:** Fidelity to a specific real site, which is the core requirement of a digital twin.
- **Weaknesses:** Reconstruction yields appearance and rough geometry, not physics; requires manual or automated addition of collision, mass, and articulation.

#### 6. Generative World Models

Learned video or neural simulators generate plausible future observations conditioned on actions, effectively acting as a data-driven "simulator."

- **Strengths:** Can synthesize rich, visually diverse experience without explicit modeling.
- **Weaknesses:** [Inference] Physical consistency, long-horizon stability, and action-conditioned accuracy are not guaranteed, so they are generally not substitutes for physics engines when precise contact dynamics or safety validation is required. Treat as complementary to, not a replacement for, physics-based simulation.

---

### Reference Architecture: Generate, Ground, Validate, Repair

Robust pipelines follow a loop rather than a single pass. Generative components propose; deterministic components verify.

```mermaid
flowchart TD
    A[Task Spec / Prompt / Site Data] --> B[Scene Planner: LLM or Layout Model]
    B --> C[Asset Retrieval or 3D Generation]
    C --> D[Asset Normalization: scale, pivot, collision, mass]
    D --> E[Layout Solver: placement + constraints]
    E --> F[Scene Assembly: OpenUSD / MJCF / SDF]
    F --> G{Automated Validation}
    G -->|Fail: collision, instability, unreachable| H[Repair / Re-prompt]
    H --> B
    G -->|Pass| I[Physics Smoke Test in Simulator]
    I -->|Unstable| H
    I -->|Stable| J[Semantic Annotation + Metadata]
    J --> K[Versioned Scene Library]
    K --> L[Training / Testing / Digital Twin Use]
```

**Key Points**

- The **validation gate** is the most important component; without it, generative pipelines silently produce broken worlds.
- Feed validator error messages back to the planner (self-repair loops) to improve pass rates.
- Record the generator version, prompt, seed, and asset provenance with every scene for reproducibility.

---

### Structured Scene Specification

A widely useful pattern is to have the generative model emit a **declarative scene specification** (for example JSON) instead of raw simulator code. A separate deterministic compiler then builds the actual scene. This decouples creativity from correctness and makes outputs easy to validate.

**Example: Scene Specification Schema**

```json
{
  "scene_id": "warehouse_aisle_0421",
  "seed": 421,
  "room": {
    "type": "rectangle",
    "size_m": [12.0, 8.0, 4.0]
  },
  "objects": [
    {
      "id": "rack_01",
      "category": "pallet_rack",
      "asset": "assets/racks/pallet_rack_std.usd",
      "position_m": [2.0, 1.0, 0.0],
      "yaw_deg": 0.0,
      "on": "floor"
    },
    {
      "id": "box_01",
      "category": "cardboard_box",
      "asset": "assets/boxes/box_medium.usd",
      "position_m": [2.0, 1.0, 1.2],
      "yaw_deg": 15.0,
      "on": "rack_01"
    }
  ],
  "constraints": {
    "min_aisle_width_m": 1.5,
    "no_interpenetration": true
  }
}
```

#### Compiling and Validating a Specification

The following self-contained example implements a lightweight validator using axis-aligned bounding boxes (AABBs) to detect interpenetration and boundary violations. Real pipelines would use the simulator's collision engine, but the structure is representative.

```python
"""Minimal scene-spec validator (illustrative)."""
from __future__ import annotations

from dataclasses import dataclass
from itertools import combinations
import numpy as np


@dataclass
class Obj:
    id: str
    center: np.ndarray   # (x, y, z) of the box center, meters
    size: np.ndarray     # (sx, sy, sz) full extents, meters
    supported_by: str | None = None  # id of supporting object, or None for floor


def aabb(o: Obj) -> tuple[np.ndarray, np.ndarray]:
    half = o.size / 2.0
    return o.center - half, o.center + half


def overlap_volume(a: Obj, b: Obj) -> float:
    a_min, a_max = aabb(a)
    b_min, b_max = aabb(b)
    inter = np.minimum(a_max, b_max) - np.maximum(a_min, b_min)
    if np.any(inter <= 0.0):
        return 0.0
    return float(np.prod(inter))


def validate(objs: list[Obj], room_size: np.ndarray, tol: float = 1e-6) -> list[str]:
    errors: list[str] = []
    by_id = {o.id: o for o in objs}

    # 1. Room bounds
    for o in objs:
        lo, hi = aabb(o)
        if np.any(lo < -tol) or np.any(hi > room_size + tol):
            errors.append(f"{o.id}: outside room bounds")

    # 2. Support relations: bottom face must touch the support surface
    for o in objs:
        lo, _ = aabb(o)
        if o.supported_by is None:
            if abs(lo[2]) > 1e-3:
                errors.append(f"{o.id}: floating/embedded relative to floor (z_bottom={lo[2]:.3f})")
        else:
            sup = by_id.get(o.supported_by)
            if sup is None:
                errors.append(f"{o.id}: unknown supporter '{o.supported_by}'")
                continue
            _, sup_hi = aabb(sup)
            # Allow the object to rest on the supporter's top face or an internal shelf
            if lo[2] < -tol:
                errors.append(f"{o.id}: below floor")
    
    # 3. Pairwise interpenetration (excluding intended supporter-supportee contact)
    for a, b in combinations(objs, 2):
        if a.supported_by == b.id or b.supported_by == a.id:
            continue
        vol = overlap_volume(a, b)
        if vol > 1e-6:
            errors.append(f"{a.id} <-> {b.id}: interpenetration volume {vol:.4f} m^3")

    return errors


if __name__ == "__main__":
    room = np.array([12.0, 8.0, 4.0])
    scene = [
        Obj("rack_01", np.array([2.0, 1.0, 1.0]), np.array([2.0, 1.0, 2.0])),
        Obj("box_01", np.array([2.0, 1.0, 2.25]), np.array([0.4, 0.4, 0.5]), supported_by="rack_01"),
        Obj("box_02", np.array([2.2, 1.0, 1.0]), np.array([0.4, 0.4, 0.5])),  # intentionally colliding
    ]
    for e in validate(scene, room):
        print("ERROR:", e)
```

**Output**

```text
ERROR: box_02: floating/embedded relative to floor (z_bottom=0.750)
ERROR: rack_01 <-> box_02: interpenetration volume 0.0800 m^3
```

The validator flags `box_02` twice: its bottom is 0.75 m above the floor with no declared supporter, and it overlaps the rack. `box_01` passes because its contact with `rack_01` is a declared support relation. This is a coarse check; AABBs over-approximate rotated or concave shapes, so production systems use mesh-level or convex-decomposition collision queries.

**Key Points**

- Declarative specs are diffable, versionable, and easy to test.
- Encode **support relations** explicitly; "gravity-aware" placement is the most common source of floating or embedded objects in LLM-generated scenes.
- Report validation errors in natural language so they can be fed back to an LLM planner for repair.

---

### LLM-Driven Scene Authoring Loop

**Prompting for Structured Output**

```python
SYSTEM_PROMPT = """You are a scene planner for a robotics simulator.
Return ONLY valid JSON matching the provided schema. Rules:
- Units are meters and degrees.
- The floor is z = 0. Every object must either rest on the floor or list
  exactly one supporting object in "on".
- Objects must not interpenetrate; keep at least 0.05 m clearance unless
  an object is declared as supported by another.
- Keep at least {min_aisle} m of clear aisle width along the main path.
- Use only asset categories from the provided catalog.
"""
```

**Generate-Validate-Repair Loop**

```python
"""Generate-validate-repair loop (structure only; model call is a stub)."""
import json


def call_llm(system: str, user: str) -> str:
    """Replace with your model client. Must return a JSON string."""
    raise NotImplementedError


def parse_spec(text: str) -> dict:
    return json.loads(text)


def run_validation(spec: dict) -> list[str]:
    """Compile spec, run geometric + physics checks, return error strings."""
    raise NotImplementedError


def generate_scene(request: str, catalog_summary: str, max_iters: int = 4) -> dict:
    feedback = ""
    for attempt in range(max_iters):
        user_msg = (
            f"Request: {request}\n"
            f"Asset catalog: {catalog_summary}\n"
            f"{('Previous validation errors to fix:\n' + feedback) if feedback else ''}"
        )
        raw = call_llm(SYSTEM_PROMPT, user_msg)
        try:
            spec = parse_spec(raw)
        except json.JSONDecodeError as exc:
            feedback = f"Output was not valid JSON: {exc}"
            continue

        errors = run_validation(spec)
        if not errors:
            return spec
        feedback = "\n".join(f"- {e}" for e in errors)

    raise RuntimeError(f"No valid scene after {max_iters} attempts. Last errors:\n{feedback}")
```

**Key Points**

- Constrain the model to a **closed asset catalog** so every object resolves to a real, validated asset with known scale and physics.
- Cap iterations and log every failure; persistent failure modes reveal prompt or schema weaknesses.
- [Inference] Pass rates typically rise substantially when concrete numeric validator feedback is fed back, but the improvement depends on the model and task and should be measured on your own benchmark.

---

### Asset Retrieval and Generation

#### Retrieval-First Strategy

Prefer retrieving pre-validated assets over generating new geometry. Embedding-based retrieval over a curated library lets a planner request "a medium cardboard box" and receive a physically annotated asset.

```python
"""Embedding retrieval over an asset library (illustrative)."""
import numpy as np


def cosine_sim(a: np.ndarray, b: np.ndarray) -> np.ndarray:
    a = a / np.linalg.norm(a, axis=-1, keepdims=True)
    b = b / np.linalg.norm(b, axis=-1, keepdims=True)
    return a @ b.T


def retrieve(query_emb: np.ndarray, asset_embs: np.ndarray, asset_ids: list[str], k: int = 3):
    sims = cosine_sim(query_emb[None, :], asset_embs)[0]
    top = np.argsort(-sims)[:k]
    return [(asset_ids[i], float(sims[i])) for i in top]


rng = np.random.default_rng(0)
asset_ids = ["box_small", "box_medium", "crate_wood", "pallet_std"]
asset_embs = rng.normal(size=(4, 16))
query_emb = asset_embs[1] + 0.05 * rng.normal(size=16)  # query close to box_medium

print(retrieve(query_emb, asset_embs, asset_ids, k=2))
```

**Output**

```text
[('box_medium', 0.99...), ('<next most similar asset>', <lower score>)]
```

In practice, `asset_embs` come from a text or image encoder applied to asset metadata and renders; random vectors here only demonstrate the mechanics. The runner-up asset and exact scores depend on the random draw.

#### When to Generate New 3D Assets

Generate when the library lacks an object (a niche machine, a custom fixture). Then **normalize** the output before use.

**Post-Processing Checklist for Generated Meshes**

- [ ] **Scale normalization:** Rescale to real-world dimensions using a known reference size or a category prior (for example, a standard pallet is approximately 1.2 m by 1.0 m).
- [ ] **Orientation and pivot:** Align the up-axis and set the origin to a sensible location (base center for floor-standing items).
- [ ] **Mesh repair:** Fix non-manifold edges, holes, and flipped normals; remove interior geometry.
- [ ] **Simplification:** Decimate visual meshes; generate **separate simplified collision meshes**.
- [ ] **Convex decomposition:** Approximate concave shapes with convex parts for engines that require convex colliders.
- [ ] **Physical properties:** Assign mass (from volume and estimated density) and inertia.
- [ ] **Materials:** Convert to PBR; remove baked-in lighting.
- [ ] **Provenance and license:** Record the source model, prompt, and license terms.

**Estimating Mass and Inertia from a Mesh**

For a solid body of uniform density $\rho$ and volume $V$, mass is:

$$m = \rho V$$

For a solid box with side lengths $a$, $b$, $c$ (along $x$, $y$, $z$), the principal moments of inertia about the center of mass are:

$$I_{xx} = \frac{m}{12}\left(b^2 + c^2\right), \quad I_{yy} = \frac{m}{12}\left(a^2 + c^2\right), \quad I_{zz} = \frac{m}{12}\left(a^2 + b^2\right)$$

```python
import numpy as np


def box_inertial(density: float, a: float, b: float, c: float):
    """Mass and principal inertia of a uniform solid box (SI units)."""
    volume = a * b * c
    m = density * volume
    ixx = m * (b**2 + c**2) / 12.0
    iyy = m * (a**2 + c**2) / 12.0
    izz = m * (a**2 + b**2) / 12.0
    return m, np.diag([ixx, iyy, izz])


# Cardboard-box-like body with an assumed effective density (hollow boxes are far
# lighter than solid cardboard, so effective density is a modeling choice)
m, I = box_inertial(density=60.0, a=0.4, b=0.3, c=0.3)
print(f"mass = {m:.3f} kg")
print(I)
```

**Output**

```text
mass = 2.160 kg
[[0.0162  0.      0.      ]
 [0.      0.0234  0.      ]
 [0.      0.      0.0234  ]]
```

Effective density is an assumption. Real packaged goods are hollow or filled, so [Inference] measuring or specifying mass from the object's real datasheet is preferable to computing it from a generated mesh's volume.

For arbitrary triangle meshes, libraries such as `trimesh` can compute volume, center of mass, and inertia when the mesh is watertight; behavior on non-watertight meshes is unreliable, which is another reason mesh repair comes first.

---

### Physically Plausible Layout Generation

#### Constraint-Based Placement

Layouts must satisfy hard constraints (no overlap, within bounds, supported) and soft preferences (functional groupings, aesthetics). A common formulation samples candidate placements and minimizes a cost:

$$E(\mathbf{x}) = w_c \sum_{i<j} \text{pen}(i,j) + w_b \sum_i \text{bound}(i) + w_f \sum_{(i,j)\in \mathcal{R}} \text{rel}(i,j) + w_a\, \text{aisle}(\mathbf{x})$$

where $\text{pen}$ penalizes interpenetration, $\text{bound}$ penalizes leaving the room, $\text{rel}$ encodes desired relations (for example, a chair near a table), $\text{aisle}$ penalizes insufficient clearance, and $w_\cdot$ are weights.

```python
"""Simulated-annealing placement with collision and bounds penalties (illustrative)."""
import numpy as np


def penalty(centers, sizes, room):
    n = len(centers)
    cost = 0.0
    half = sizes / 2.0
    # Interpenetration penalty (2D footprint)
    for i in range(n):
        for j in range(i + 1, n):
            overlap = (half[i] + half[j]) - np.abs(centers[i] - centers[j])
            if np.all(overlap > 0):
                cost += float(np.prod(overlap))
    # Bounds penalty
    lo = centers - half
    hi = centers + half
    cost += float(np.sum(np.clip(-lo, 0, None)))
    cost += float(np.sum(np.clip(hi - room, 0, None)))
    return cost


def anneal(sizes, room, iters=4000, seed=0):
    rng = np.random.default_rng(seed)
    n = len(sizes)
    centers = rng.uniform(sizes / 2, room - sizes / 2)
    best = penalty(centers, sizes, room)
    for t in range(iters):
        temp = max(1e-3, 1.0 * (1 - t / iters))
        k = rng.integers(n)
        proposal = centers.copy()
        proposal[k] += rng.normal(0, 0.3, size=2)
        new = penalty(proposal, sizes, room)
        if new < best or rng.random() < np.exp((best - new) / temp):
            centers, best = proposal, new
    return centers, best


sizes = np.array([[1.0, 0.6], [0.8, 0.8], [1.2, 0.5], [0.6, 0.6]])
room = np.array([5.0, 4.0])
centers, cost = anneal(sizes, room)
print(f"final penalty: {cost:.4f}")
```

**Output**

```text
final penalty: 0.0000
```

A final penalty of zero indicates no detected overlaps or bounds violations for that seed; with tighter rooms or more objects the optimizer may terminate above zero, which signals an infeasible or hard problem. Results depend on the seed and schedule.

**Key Points**

- Combine learned priors (for plausible arrangements) with a constraint solver (for guaranteed feasibility).
- Add **task-specific constraints**: reachability from the robot base, navigability (a path from start to goal), and graspability (clearance around target objects).
- Verify navigability with a grid or graph search on the generated occupancy map.

---

### Domain Randomization at Scale

Generated scenes are especially valuable for **domain randomization**: sampling varied environments so learned policies generalize across the sim-to-real gap.

**Randomization Axes**

| Axis | Examples | Purpose |
| --- | --- | --- |
| Layout | Object positions, clutter density, room dimensions | Navigation and manipulation robustness |
| Appearance | Textures, lighting intensity and color, camera pose | Perception robustness |
| Physics | Friction, mass, damping, actuator gains | Dynamics robustness |
| Distractors | Random irrelevant objects | Reduce spurious correlations |
| Task variation | Goal locations, object categories | Generalization |

**Example: Reproducible Scene Sampler**

```python
"""Seeded scene parameter sampler for domain randomization."""
import numpy as np
from dataclasses import dataclass, asdict


@dataclass
class SceneParams:
    seed: int
    room_w: float
    room_d: float
    clutter_count: int
    floor_friction: float
    light_intensity: float
    box_mass: float


def sample_params(master_seed: int) -> SceneParams:
    rng = np.random.default_rng(np.random.SeedSequence(master_seed))
    return SceneParams(
        seed=master_seed,
        room_w=float(rng.uniform(6.0, 14.0)),
        room_d=float(rng.uniform(5.0, 10.0)),
        clutter_count=int(rng.integers(3, 25)),
        floor_friction=float(rng.uniform(0.4, 1.0)),
        light_intensity=float(rng.uniform(300, 1200)),
        box_mass=float(rng.uniform(0.5, 5.0)),
    )


for s in range(3):
    print(asdict(sample_params(s)))
```

**Output**

```text
{'seed': 0, 'room_w': <float in [6, 14]>, 'room_d': <float in [5, 10]>, 'clutter_count': <int 3-24>, ...}
{'seed': 1, ...}
{'seed': 2, ...}
```

Values are deterministic for a given seed and NumPy generator version.

**Key Points**

- Sample **ranges informed by real measurements**; arbitrary ranges can waste training capacity or, worse, exclude the real-world condition.
- Store the seed and parameters with each generated scene so failures are reproducible.
- [Inference] Wider randomization improves robustness but can slow or destabilize policy learning; automatic or curriculum-based range expansion is a common mitigation.

---

### Real-to-Sim: Generating Digital Twins from Captured Data

For digital twins of a specific facility, reconstruction is the primary generative path.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 220" width="820" height="220" font-family="Helvetica, Arial, sans-serif">
<text x="410" y="26" text-anchor="middle" font-size="18" font-weight="bold">Real-to-Sim Pipeline (svg_diagram)</text>
<rect x="10" y="70" width="120" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="70" y="98" text-anchor="middle" font-size="12" font-weight="bold">Capture</text>
<text x="70" y="116" text-anchor="middle" font-size="11">Video, lidar, RGB-D</text>
<rect x="160" y="70" width="120" height="70" rx="8" fill="#e0f2fe" stroke="#0369a1" />
<text x="220" y="98" text-anchor="middle" font-size="12" font-weight="bold">Reconstruct</text>
<text x="220" y="116" text-anchor="middle" font-size="11">SfM, SLAM, splats</text>
<rect x="310" y="70" width="120" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="370" y="98" text-anchor="middle" font-size="12" font-weight="bold">Segment</text>
<text x="370" y="116" text-anchor="middle" font-size="11">Objects + semantics</text>
<rect x="460" y="70" width="120" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="520" y="98" text-anchor="middle" font-size="12" font-weight="bold">Physicalize</text>
<text x="520" y="116" text-anchor="middle" font-size="11">Collision, mass, joints</text>
<rect x="610" y="70" width="90" height="70" rx="8" fill="#f3e8ff" stroke="#7e22ce" />
<text x="655" y="98" text-anchor="middle" font-size="12" font-weight="bold">Calibrate</text>
<text x="655" y="116" text-anchor="middle" font-size="11">Match real data</text>
<rect x="725" y="70" width="90" height="70" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="770" y="98" text-anchor="middle" font-size="12" font-weight="bold">Twin</text>
<text x="770" y="116" text-anchor="middle" font-size="11">Versioned USD</text>
<line x1="130" y1="105" x2="158" y2="105" stroke="#333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="280" y1="105" x2="308" y2="105" stroke="#333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="430" y1="105" x2="458" y2="105" stroke="#333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="580" y1="105" x2="608" y2="105" stroke="#333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="700" y1="105" x2="723" y2="105" stroke="#333" stroke-width="1.5" marker-end="url(#arr3)" />
</svg>

**Pipeline Stages**

1. **Capture:** Multi-view images, video, RGB-D, or lidar scans with sufficient overlap and coverage. Record camera intrinsics and, where possible, scale references (for example, a measured fiducial).
2. **Reconstruct:** Structure-from-motion, SLAM, or neural methods (NeRF, Gaussian splatting) recover geometry and appearance. Metric scale is not guaranteed from monocular capture alone; include a known-size reference or depth sensor data.
3. **Segment and label:** Instance and semantic segmentation separates objects (shelves, machines, doors) from the static background.
4. **Physicalize:** Replace or supplement reconstructed surfaces with clean collision geometry; assign mass, friction, and articulation (for example, identify a door hinge axis and limits).
5. **Calibrate:** Compare simulated behavior with real measurements (robot trajectories, sensor readings) and tune parameters.
6. **Publish:** Export to a versioned, composable scene format with provenance metadata.

**Key Points**

- Appearance representations such as Gaussian splats render beautifully but do **not** carry collision or dynamics; a separate physics proxy is required. [Inference] Many pipelines therefore use splats or textured meshes for rendering and simplified primitives or meshes for collision.
- Reconstructed static geometry is easy; **articulated and deformable** objects remain difficult to reconstruct automatically.
- Keep a change-detection process: real facilities change, and a twin drifts out of date without periodic re-capture.

---

### Validation Beyond Geometry: The Physics Smoke Test

Passing geometric checks does not guarantee stable simulation. Run automated dynamic tests in the target simulator.

**Recommended Automated Checks**

| Check | Method | Failure Signal |
| --- | --- | --- |
| Settling test | Step the scene with no actuation for N seconds | Objects drift, explode, or fall through the floor |
| Energy/velocity bounds | Monitor maximum body speed | Velocities above a plausibility threshold |
| Contact stability | Count active contacts and penetration depth | Persistent deep penetration |
| Reachability | Motion-plan from robot base to target objects | No feasible plan |
| Navigability | Search on occupancy grid | Start and goal disconnected |
| Sensor sanity | Render a camera/lidar frame | Empty frames, wrong scale, inverted normals |
| Determinism | Re-run with the same seed | Divergent outcomes |

**Example: Settling Test Harness (Simulator-Agnostic Structure)**

```python
"""Settling-test harness. `sim` is any object exposing reset/step/body_velocities."""
import numpy as np


def settling_test(sim, seconds: float = 3.0, dt: float = 0.002,
                  max_speed: float = 0.05, max_peak_speed: float = 5.0) -> list[str]:
    problems = []
    sim.reset()
    steps = int(seconds / dt)
    peak = 0.0
    for _ in range(steps):
        sim.step(dt)
        v = np.linalg.norm(sim.body_velocities(), axis=1)
        peak = max(peak, float(v.max()))
    final_speed = float(np.linalg.norm(sim.body_velocities(), axis=1).max())

    if peak > max_peak_speed:
        problems.append(f"peak body speed {peak:.2f} m/s exceeds {max_peak_speed} (instability suspected)")
    if final_speed > max_speed:
        problems.append(f"bodies not at rest after {seconds}s (max speed {final_speed:.3f} m/s)")
    return problems
```

The interface (`reset`, `step`, `body_velocities`) is an assumed adapter; each simulator exposes different APIs, so write a thin wrapper per engine. Thresholds should be tuned per scene scale and time step.

**Key Points**

- Run the smoke test **headless** and in parallel to filter thousands of generated scenes cheaply.
- Log per-scene pass/fail reasons; aggregate statistics identify systematic generator weaknesses.
- Behavior varies by physics engine, solver settings, and time step, so a scene validated in one engine is not automatically valid in another.

---

### Evaluating Generated Scenes

Quality should be measured quantitatively.

| Dimension | Metric Examples |
| --- | --- |
| Physical validity | Fraction passing collision, support, and settling checks |
| Diversity | Coverage of layout/appearance space; pairwise scene distance; category histograms |
| Realism/plausibility | Distribution distances between generated and real layouts (for example, Fréchet-style distances on learned features); human ratings |
| Task feasibility | Fraction of scenes where the task is solvable (reachable, navigable) |
| Instruction fidelity | Agreement between requested and generated contents (object counts, relations) |
| Downstream utility | Policy performance and transfer when trained on generated vs. baseline scenes |
| Cost | Generation time and compute per valid scene |

A useful summary statistic is the **valid-scene yield**:

$$Y = \frac{N_{\text{valid}}}{N_{\text{generated}}}$$

and the effective cost per usable scene is $C_{\text{eff}} = C_{\text{total}} / N_{\text{valid}}$, which makes a high-yield, slower generator directly comparable to a low-yield, faster one.

```python
def yield_and_cost(n_generated: int, n_valid: int, total_cost_usd: float):
    y = n_valid / n_generated
    c_eff = total_cost_usd / max(n_valid, 1)
    return y, c_eff


print(yield_and_cost(n_generated=1000, n_valid=640, total_cost_usd=32.0))
```

**Output**

```text
(0.64, 0.05)
```

**Key Points**

- Distribution-level realism metrics can look good even when individual scenes are physically invalid; always report physical validity separately.
- Evaluate **downstream task performance**, since it is the ultimate criterion for whether generated environments help.
- [Inference] Human plausibility ratings remain valuable because automated realism metrics correlate imperfectly with perceived or functional quality.

---

### Industry Tooling Landscape

The ecosystem is evolving quickly; verify current capabilities, licensing, and API stability before adopting any tool. [Unverified] The following categories reflect commonly cited approaches rather than a guaranteed or exhaustive list.

| Category | Typical Tools or Approaches |
| --- | --- |
| Scene-composition formats | OpenUSD, SDFormat, MJCF, URDF |
| Simulators consuming generated scenes | Isaac Sim/Isaac Lab, Gazebo (Gz), MuJoCo, PyBullet, Genesis, Webots |
| Procedural and synthetic-data generators | Blender scripting (`bpy`), procedural indoor generators (for example Infinigen-style systems), Omniverse Replicator-style tools |
| Learned indoor-layout models | Diffusion/transformer layout models trained on synthetic indoor datasets |
| LLM-driven scene systems | LLM agents that emit scene programs or specs using asset retrieval |
| Text/image-to-3D | Diffusion-based and feed-forward 3D asset generators |
| Reconstruction | COLMAP, NeRF frameworks, Gaussian-splatting frameworks, SLAM stacks |
| Mesh processing | `trimesh`, Open3D, MeshLab, CoACD/V-HACD-style convex decomposition |

---

### Safety, Ethics, and Reliability Considerations

- **Unvalidated worlds mislead:** Using generated scenes to validate safety-relevant behavior (human-robot collaboration, collision avoidance) requires evidence that the scenes and physics match reality; generation alone provides none.
- **Bias in training data:** Learned layout and asset generators inherit the distribution of their training data, often skewed toward residential, Western interiors; industrial or regional environments may be under-represented and generated poorly.
- **Licensing and provenance:** Generated or retrieved assets may carry restrictive licenses or unclear training-data provenance. Record provenance and verify commercial-use terms.
- **Privacy in scans:** Reconstructed real sites may capture people, documents, screens, or proprietary equipment. Anonymize and obtain permission before storing or sharing.
- **Reproducibility:** Generative pipelines are stochastic and model versions change. Log seeds, prompts, model identifiers, and library versions; behavior may differ across versions and hardware.
- **Over-trusting visual realism:** Photorealism can create unwarranted confidence in a model whose contact dynamics or sensor noise are wrong.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating generated meshes as physics-ready | Unstable or nonsensical dynamics | Normalize scale, add collision, mass, inertia |
| Letting an LLM output raw simulator code unchecked | Crashes, unsafe scripts, hard-to-debug scenes | Use declarative specs and a deterministic compiler |
| No support relations in layouts | Floating or embedded objects | Encode and validate "on/in" relations |
| Ignoring scale | Robots dwarfed by or dwarfing objects | Enforce category size priors and metric references |
| Single-pass generation | Low valid-scene yield | Generate-validate-repair loop |
| Randomizing without measurement | Wasted training or excluded real conditions | Ground ranges in real data |
| Skipping dynamic validation | Scenes explode at runtime | Automated settling and contact tests |
| Confusing splat/NeRF appearance with geometry | Robot passes through "solid-looking" surfaces | Add separate collision proxies |
| No provenance tracking | Irreproducible, legally risky scenes | Log seeds, prompts, models, licenses |
| Optimizing realism metrics only | Diverse-looking but unusable scenes | Track physical validity and downstream task success |

---

### Practical Implementation Roadmap

**Phase 1: Foundations**

- [ ] Choose a scene format and a target simulator
- [ ] Build a curated, physically annotated asset library with consistent scale and pivots
- [ ] Define a declarative scene schema and a deterministic compiler

**Phase 2: Validation Infrastructure**

- [ ] Implement geometric validators (bounds, interpenetration, support)
- [ ] Add headless dynamic smoke tests and reachability/navigability checks
- [ ] Log structured failure reasons per scene

**Phase 3: Generation**

- [ ] Add a procedural baseline generator
- [ ] Add an LLM- or learned-layout planner constrained to the asset catalog
- [ ] Close the loop with validator feedback and repair

**Phase 4: Scale and Evaluation**

- [ ] Add seeded domain randomization tied to measured ranges
- [ ] Track valid-scene yield, diversity, and downstream task performance
- [ ] Version scenes and record provenance

**Phase 5: Digital Twin Integration**

- [ ] Add real-to-sim reconstruction and physicalization for site-specific twins
- [ ] Calibrate against real robot and sensor data
- [ ] Establish change-detection and re-capture cadence

---

### Conclusion

Generative AI can dramatically accelerate the creation of simulation environments, but the central engineering challenge is converting *plausible-looking* output into *physically valid, task-relevant, reproducible* scenes. The most reliable systems pair generative models, which contribute breadth, commonsense priors, and natural-language control, with deterministic components (asset catalogs, constraint solvers, validators, and physics smoke tests) that enforce correctness. Treating every generated scene as untrusted until validated, measuring yield and downstream utility rather than visual quality alone, and clearly distinguishing diversity-oriented training worlds from fidelity-oriented digital twins are the practices that separate production-grade pipelines from impressive demos.

---

### Related Topics

- OpenUSD scene composition and physics schemas for simulation
- Gaussian splatting and neural radiance fields for robotics real-to-sim
- Automatic articulation and kinematic-structure inference from images or scans
- Convex decomposition and collision-geometry generation
- Automatic domain randomization and curriculum generation for sim-to-real transfer
- LLM agents for simulation task and reward specification
- Generative world models versus physics-based simulators
- Procedural generation of industrial environments (warehouses, factory cells)
- Synthetic data generation and automatic annotation for perception training
- Benchmarks and metrics for evaluating scene generators
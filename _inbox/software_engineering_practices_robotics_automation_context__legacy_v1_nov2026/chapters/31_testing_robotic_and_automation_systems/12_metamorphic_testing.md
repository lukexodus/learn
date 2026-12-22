## Metamorphic Testing


### Overview

**Metamorphic Testing (MT)** is a software testing technique that checks **relations between the outputs of multiple executions** of a program, instead of checking each output against a known correct answer. It was introduced to address the **test oracle problem**: for many programs, especially numerical, simulation, perception, planning, and machine-learning software, nobody can state the exact correct output for an arbitrary input.

The central idea is a **metamorphic relation (MR)**: a necessary property that must hold between a *source* (original) input and a *follow-up* input derived from it, along with their corresponding outputs. If the relation is violated, the program has a defect (or the relation was specified incorrectly).

A classic illustration: you may not know the exact value of $\sin(x)$ for an arbitrary $x$, but you know that $\sin(\pi - x) = \sin(x)$. Running the program on $x$ and on $\pi - x$ and comparing the outputs reveals bugs without ever knowing the true value.

Robotics and automation systems are strong candidates for MT because:

- Ground truth is often unavailable (What is the "correct" path through a cluttered room? What is the "correct" map of a new building?).
- Many components are **physical-world transformations** with natural invariances (rotating a scene should rotate the estimated pose).
- Behavior is stochastic, so exact reproducibility is not possible and relations must be tolerance-based.
- Field and bench testing are expensive, so cheap simulation-based checks that find defects without labels are valuable.

**Key Points**

- MT replaces "is this output correct?" with "do these related outputs satisfy the expected relation?"
- An MR is a **necessary** condition, not a sufficient one. Passing all MRs does not prove correctness.
- MT generates **new test cases automatically** from existing ones (follow-up generation), which multiplies test volume without manual labeling.
- Good MRs come from domain knowledge: physics, geometry, symmetry, monotonicity, and conservation laws.
- Tolerances are essential for floating-point and stochastic systems, and a poorly chosen tolerance causes false alarms or missed bugs.

### The Test Oracle Problem

A **test oracle** is the mechanism that decides whether an output is correct. Oracles are hard to obtain when:

| Situation | Example in robotics |
| --- | --- |
| Expected output unknown | Optimal trajectory from a motion planner |
| Output costly to verify | Full SLAM map quality without surveyed ground truth |
| Output non-deterministic | Sampling-based planners (RRT*), particle filters |
| Output approximate | Numerical integrators, optimizers, learned models |
| Specification is a property, not a value | "The robot shall not collide" |

Alternatives to MT include comparison with a reference implementation (differential testing), human inspection, and property-based assertions on a single output. MT complements these: it is useful precisely when none of them is available or affordable.

### Formal Definition

Let $f$ be the program under test, $x$ a source input, and $x'$ a follow-up input produced from $x$ by a transformation $T$:

$$x' = T(x)$$

An MR is a relation $R$ over the inputs and outputs:

$$R\big(x, x', f(x), f(x')\big)$$

A common special case expresses the relation on outputs only, via an output relation $R_o$:

$$R_o\big(f(x), f(x')\big) \quad \text{whenever} \quad x' = T(x)$$

Examples of simple output relations:

- **Equality:** $f(x') = f(x)$ (invariance)
- **Equivariance:** $f(T(x)) = T_o\big(f(x)\big)$, where $T_o$ is the corresponding transformation on the output
- **Monotonic:** $f(x') \ge f(x)$
- **Bounded difference:** $\lVert f(x') - f(x)\rVert \le \varepsilon$

**Test procedure**

1. Choose a source input $x$ (from existing tests, random generation, logged field data, or simulation).
2. Run $f(x)$.
3. Construct $x' = T(x)$.
4. Run $f(x')$.
5. Check whether the MR holds. A violation signals a failure.

```mermaid
flowchart LR
    A["Source input x"] --> B["Run program: f(x)"]
    A --> C["Transform: x' = T(x)"]
    C --> D["Run program: f(x')"]
    B --> E{"Metamorphic relation R holds?"}
    D --> E
    E -->|yes| F["No violation detected"]
    E -->|no| G["Failure: defect or incorrect MR"]
```

### Workflow for Applying MT

1. **Identify the property space.** List symmetries, invariances, scaling laws, ordering properties, and physical constraints of the function.
2. **Define candidate MRs.** Express each as a transformation $T$ plus an expected output relation.
3. **Define tolerances.** Use numerical tolerances (absolute and relative) and statistical tests for stochastic outputs.
4. **Generate source inputs.** Use diverse inputs, including edge cases and logged real data.
5. **Implement follow-up generation and relation checks.**
6. **Run and triage violations.** A violation means either a bug in the program, a bug in the MR (relation not truly necessary), or an unmodeled effect such as discretization.
7. **Evaluate MR effectiveness.** Use mutation analysis or historical defects to see which MRs actually detect faults, and refine.

### Families of Metamorphic Relations

| Family | Transformation $T$ | Expected relation | Robotics example |
| --- | --- | --- | --- |
| **Invariance** | Apply a change that should not matter | Output unchanged (within tolerance) | Changing the world-frame origin should not change relative obstacle distances |
| **Equivariance** | Apply a geometric transformation | Output transforms accordingly | Rotating a point cloud by $R$ rotates the estimated pose by $R$ |
| **Scaling** | Scale inputs by a factor | Output scales by a known law | Doubling all map dimensions and speeds scales path length by 2 |
| **Monotonicity** | Increase one input | Output moves in a known direction | Larger payload should not shorten stopping distance |
| **Additivity / composition** | Combine or split inputs | Outputs compose | Pose of A→C equals composition of A→B and B→C |
| **Permutation** | Reorder unordered inputs | Output unchanged | Reordering the sensor measurement list should not change the estimate |
| **Inversion / round trip** | Apply an operation and its inverse | Original recovered | Forward then inverse kinematics returns the original joint configuration (up to branch choice) |
| **Redundancy / inclusion** | Add irrelevant data | Output unchanged or bounded change | Adding a distant, unreachable obstacle should not change a path |
| **Consistency across modalities** | Same scene through different sensing | Outputs agree within bounds | LiDAR-based and camera-based obstacle distance agree |

### Metamorphic Relations for Robotics Components

#### Kinematics

**Round trip.** For a manipulator with forward kinematics $FK$ and an inverse kinematics solver $IK$:

$$FK\big(IK(p)\big) \approx p$$

**Base-frame invariance.** If the base is moved by a rigid transform $T_b$ and the target pose is moved by the same $T_b$, the joint solution should not change:

$$IK\big(T_b\, p\,;\ T_b\big) = IK(p\,;\ I)$$

**Composition.** With homogeneous transforms,

$$T_{A}^{C} = T_{A}^{B}\, T_{B}^{C}$$

Rigid transform composition is a rich source of relations for testing pose libraries and frame managers (such as `tf2` in ROS).

**Example**

```python
import numpy as np


def rot_z(theta):
    c, s = np.cos(theta), np.sin(theta)
    return np.array([[c, -s, 0.0],
                     [s,  c, 0.0],
                     [0.0, 0.0, 1.0]])


def planar_2link_fk(q, l1=1.0, l2=0.8):
    """Forward kinematics of a planar 2-link arm: returns (x, y)."""
    x = l1 * np.cos(q[0]) + l2 * np.cos(q[0] + q[1])
    y = l1 * np.sin(q[0]) + l2 * np.sin(q[0] + q[1])
    return np.array([x, y])


def planar_2link_ik(p, l1=1.0, l2=0.8, elbow_up=True):
    """Analytical inverse kinematics for the planar 2-link arm."""
    x, y = p
    d2 = x * x + y * y
    c2 = (d2 - l1 * l1 - l2 * l2) / (2 * l1 * l2)
    if abs(c2) > 1.0 + 1e-9:
        raise ValueError("Target unreachable")
    c2 = np.clip(c2, -1.0, 1.0)
    s2 = np.sqrt(1.0 - c2 * c2) * (1.0 if elbow_up else -1.0)
    q2 = np.arctan2(s2, c2)
    q1 = np.arctan2(y, x) - np.arctan2(l2 * s2, l1 + l2 * c2)
    return np.array([q1, q2])


def test_mr_ik_fk_round_trip():
    rng = np.random.default_rng(seed=42)
    for _ in range(500):
        q = rng.uniform([-3.0, 0.1], [3.0, 3.0])   # avoid the singular q2 = 0 or pi
        p = planar_2link_fk(q)
        q_rec = planar_2link_ik(p, elbow_up=(q[1] > 0))
        p_rec = planar_2link_fk(q_rec)
        assert np.linalg.norm(p - p_rec) < 1e-9


def test_mr_ik_rotation_equivariance():
    """Rotating the target about the base by alpha shifts q1 by alpha, leaves q2."""
    rng = np.random.default_rng(seed=7)
    for _ in range(500):
        q = rng.uniform([-1.5, 0.2], [1.5, 2.5])
        p = planar_2link_fk(q)
        alpha = rng.uniform(-1.0, 1.0)
        p_rot = rot_z(alpha)[:2, :2] @ p

        q_src = planar_2link_ik(p)
        q_fup = planar_2link_ik(p_rot)

        # Wrap angle difference to (-pi, pi] before comparing.
        dq1 = np.arctan2(np.sin(q_fup[0] - q_src[0] - alpha),
                         np.cos(q_fup[0] - q_src[0] - alpha))
        assert abs(dq1) < 1e-9
        assert abs(q_fup[1] - q_src[1]) < 1e-9
```

Note how the second test needs **angle wrapping** and a fixed elbow branch. These are typical places where an MR must be stated carefully, otherwise the test raises false alarms.

#### Localization and SLAM

| MR | Transformation | Expected relation |
| --- | --- | --- |
| Global rigid transform | Apply a rigid transform $T$ to all landmarks and the initial pose | Estimated trajectory is transformed by $T$ (up to tolerance) |
| Time reversal (where valid) | Run data in reverse order for an offline smoother | Reconstructed map is approximately the same |
| Sensor-order permutation | Permute the order of simultaneous measurements | Same estimate |
| Added distant noise landmark | Add a landmark far outside the sensor range | Estimate unchanged |
| Duplicate data | Repeat a measurement with a covariance adjusted accordingly | Estimate consistent with the adjusted information |
| Scale | Scale the world and all measurements by $s$ (monocular systems excluded) | Trajectory scales by $s$ |

Filters such as the Kalman filter or particle filter have known relations too. For a linear Kalman filter, scaling the state units and the covariance accordingly must give an identically scaled result. For a particle filter, relations must be **statistical**: compare distributions over many runs instead of single outputs.

**Statistical MR check.** For a stochastic system, run $n$ trials on the source and follow-up inputs and compare output distributions, for instance with a two-sample test. With sample means $\bar{y}$, $\bar{y}'$, variances $s^2$, $s'^2$, and sizes $n$, $n'$, the Welch statistic is:

$$t = \frac{\bar{y}' - \bar{y}}{\sqrt{\dfrac{s^2}{n} + \dfrac{s'^2}{n'}}}$$

The test is one tool among several, and the choice of test should match the output's distribution. Because a violation threshold is statistical, set the significance level with the multiple-comparison problem in mind when running many MRs, or false alarms will accumulate.

#### Motion Planning

| MR | Transformation | Expected relation |
| --- | --- | --- |
| Rigid transform of the whole scene | Rotate or translate world, start, goal, obstacles | Path transforms identically (deterministic planners) |
| Remove an obstacle | Delete an obstacle not on the path | Cost does not increase, path remains valid |
| Add an obstacle far from the path | Insert an obstacle with clearance | Path remains valid, cost unchanged for optimal planners |
| Swap start and goal | Reverse query | Path length approximately equal, for symmetric cost on a static map |
| Subpath optimality | Plan from an intermediate waypoint to the goal | Cost of subpath not greater than the corresponding portion (for optimal planners) |
| Inflate obstacles | Increase obstacle radius | Cost does not decrease, and the result is feasible or reports failure |
| Increase robot speed limit | Raise the maximum velocity | Traversal time does not increase |

Sampling-based planners are non-deterministic, so use fixed seeds for exact relations, or compare cost statistics across many seeds with tolerances. [Inference] Asymptotically optimal planners converge only in the limit, so finite-time costs may violate strict monotonic relations with small probability. Define tolerances accordingly.

**Example**

```python
import numpy as np
from heapq import heappush, heappop


def astar_grid(grid, start, goal):
    """4-connected A* on a binary grid (1 = obstacle). Returns path length or None."""
    h = lambda a: abs(a[0] - goal[0]) + abs(a[1] - goal[1])
    open_set = [(h(start), 0, start)]
    best = {start: 0}
    while open_set:
        _, g, cur = heappop(open_set)
        if cur == goal:
            return g
        if g > best.get(cur, np.inf):
            continue
        for dx, dy in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            nx, ny = cur[0] + dx, cur[1] + dy
            if 0 <= nx < grid.shape[0] and 0 <= ny < grid.shape[1] and grid[nx, ny] == 0:
                ng = g + 1
                if ng < best.get((nx, ny), np.inf):
                    best[(nx, ny)] = ng
                    heappush(open_set, (ng + h((nx, ny)), ng, (nx, ny)))
    return None


def random_grid(rng, n=20, density=0.2, start=(0, 0), goal=None):
    goal = goal or (n - 1, n - 1)
    grid = (rng.random((n, n)) < density).astype(int)
    grid[start] = 0
    grid[goal] = 0
    return grid, start, goal


def test_mr_rotate_scene_preserves_cost():
    rng = np.random.default_rng(1)
    for _ in range(200):
        grid, s, g = random_grid(rng)
        base = astar_grid(grid, s, g)

        k = int(rng.integers(1, 4))
        rot_grid = np.rot90(grid, k)
        n = grid.shape[0]

        def rot_point(p):
            x, y = p
            for _ in range(k):
                x, y = n - 1 - y, x    # 90-degree rotation matching np.rot90 (counter-clockwise)
            return (x, y)

        # np.rot90 maps index (i, j) -> (n-1-j, i) for k = 1
        followup = astar_grid(rot_grid, rot_point(s), rot_point(g))
        assert base == followup, "Optimal cost changed under grid rotation"


def test_mr_removing_obstacle_never_increases_cost():
    rng = np.random.default_rng(2)
    for _ in range(300):
        grid, s, g = random_grid(rng)
        base = astar_grid(grid, s, g)

        obstacles = np.argwhere(grid == 1)
        if len(obstacles) == 0:
            continue
        i, j = obstacles[rng.integers(len(obstacles))]
        relaxed = grid.copy()
        relaxed[i, j] = 0
        new_cost = astar_grid(relaxed, s, g)

        if base is None:
            continue                   # a path may newly appear: no constraint here
        assert new_cost is not None and new_cost <= base


def test_mr_swap_start_goal_symmetric_cost():
    rng = np.random.default_rng(3)
    for _ in range(200):
        grid, s, g = random_grid(rng)
        assert astar_grid(grid, s, g) == astar_grid(grid, g, s)
```

The rotation test depends on the correct coordinate mapping, so the helper is derived from `np.rot90`'s convention. Check the mapping once on a tiny grid before relying on it, because an error in the MR implementation itself yields false violations.

#### Perception (Learned and Classical)

Perception outputs (detections, segmentations, depth, optical flow) lack cheap labels in new environments, making MT attractive.

| MR | Transformation | Expected relation |
| --- | --- | --- |
| Geometric equivariance | Flip, rotate, or translate the image | Detections flip, rotate, or translate correspondingly |
| Photometric invariance | Mild brightness, contrast, or color-temperature change | Same detections (within tolerance) |
| Irrelevant-region insertion | Paste an object-free patch into the background | Existing detections unchanged |
| Object insertion | Insert a rendered or cut-out object | The new object is detected, and other detections persist |
| Sensor noise | Add small Gaussian noise | Labels stable, confidence changes bounded |
| Point cloud rigid transform | Rotate or translate a LiDAR scan | 3D boxes transform accordingly |
| Point ordering | Shuffle the points within a scan | Same output (for permutation-invariant architectures) |
| Weather simulation | Add synthetic fog, rain, or snow | Degradation bounded, no new false positives of a dangerous class |
| Temporal consistency | Consecutive video frames | Object identities and positions change smoothly |

**Caution.** Many perception MRs are **approximate** and only hold within a domain of plausibility. A brightness change that is too large violates the assumption that the object remains visible, and a rotation can push an object across the image boundary. State the validity range of each MR. Also, learned models are not guaranteed invariant to the transformations they were not trained for, so a violation might indicate a genuine robustness weakness (which is the point of the test) rather than a coding bug. Triage accordingly.

**Example**

```python
import numpy as np


def iou(a, b):
    """IoU of boxes (x1, y1, x2, y2)."""
    ix1, iy1 = max(a[0], b[0]), max(a[1], b[1])
    ix2, iy2 = min(a[2], b[2]), min(a[3], b[3])
    inter = max(0.0, ix2 - ix1) * max(0.0, iy2 - iy1)
    area = lambda r: (r[2] - r[0]) * (r[3] - r[1])
    union = area(a) + area(b) - inter
    return inter / union if union > 0 else 0.0


def flip_box_horizontal(box, width):
    x1, y1, x2, y2 = box
    return (width - x2, y1, width - x1, y2)


def match_detections(src_boxes, fup_boxes, iou_thr=0.5):
    """Greedy matching. Returns (number matched, number unmatched in either set)."""
    unused = list(range(len(fup_boxes)))
    matched = 0
    for sb in src_boxes:
        best, best_iou = None, 0.0
        for j in unused:
            v = iou(sb, fup_boxes[j])
            if v > best_iou:
                best, best_iou = j, v
        if best is not None and best_iou >= iou_thr:
            matched += 1
            unused.remove(best)
    return matched, (len(src_boxes) - matched) + len(unused)


def check_flip_equivariance(detector, image, iou_thr=0.5, max_mismatch=1):
    """`detector(image)` returns a list of (x1, y1, x2, y2). Image is an HxWxC array."""
    width = image.shape[1]
    src = detector(image)
    fup = detector(image[:, ::-1, :].copy())
    expected = [flip_box_horizontal(b, width) for b in src]
    _, mismatches = match_detections(expected, fup, iou_thr)
    return mismatches <= max_mismatch, mismatches
```

Here `max_mismatch` encodes the tolerance. A strict zero-tolerance equivariance check on a learned detector can produce many violations, which is informative at the aggregate level (for example, the **violation rate** over a dataset) even if individual violations require manual review.

#### Control Systems

| MR | Transformation | Expected relation |
| --- | --- | --- |
| Linearity (for LTI plants/controllers) | Scale the reference by $\alpha$ | Output scales by $\alpha$ (superposition) |
| Time-shift invariance | Delay the reference by $\tau$ | Response delayed by $\tau$ |
| Unit-change invariance | Express quantities in different consistent units | Physical behavior unchanged |
| Sign symmetry | Negate reference and initial state (symmetric plant) | Output negated |
| Disturbance monotonicity | Increase disturbance magnitude | Tracking error does not decrease (typically) |

For a linear time-invariant closed loop with response $y[k]$ to reference $r[k]$:

$$y_{\alpha r_1 + \beta r_2} = \alpha\, y_{r_1} + \beta\, y_{r_2}$$

Violations of this linear relation in a system presumed linear can reveal unmodeled saturation, anti-windup logic, or deadband behavior. Whether that is a bug depends on the specification, because saturation is often intended.

### Metamorphic Testing of Autonomous Driving and Mobile Robots

For end-to-end behavior in simulation, MRs apply to **scenarios**:

- **Weather and lighting variation:** The steering command should not change drastically when only the weather rendering changes.
- **Irrelevant actor insertion:** Adding a stationary object far outside the planned corridor should not alter the trajectory.
- **Mirror symmetry:** Mirroring the scene laterally should mirror the steering response (for symmetric vehicle and rules; right-of-way conventions and driving side can break this symmetry, so choose scenarios carefully).
- **Speed scaling of a distant actor:** A slower lead vehicle should not reduce following distance below the safe-gap model.
- **Map shift:** Translating the whole map and the robot start together should not change the behavior.

These are typically executed in a simulator (such as CARLA, Gazebo, or Isaac Sim), where scenarios are parameterized and follow-ups are cheap to generate. Rendering differences between source and follow-up must be controlled, otherwise nuisance variation inflates violations.

### Designing Good Metamorphic Relations

**Sources of MRs**

- **Physics:** Conservation laws, symmetry, dimensional analysis, and Newton's laws.
- **Geometry:** Rigid transform equivariance, scale laws, reflection symmetry.
- **Mathematics:** Monotonicity, linearity, idempotence, commutativity, inverse operations.
- **Specification clauses:** "Adding unrelated data shall not change the result."
- **Domain heuristics:** Hypotheses from engineers about expected qualitative behavior.
- **Historical bugs:** Convert past defects into relations that would have caught them.

**Qualities of an effective MR**

| Quality | Meaning |
| --- | --- |
| **Necessary** | Must hold for every correct implementation, or false alarms result |
| **Sensitive** | Likely to be violated if a defect is present |
| **Diverse** | Covers different code paths and defect types |
| **Cheap** | Follow-up generation and relation check are inexpensive |
| **Well-scoped** | Has a stated validity domain (input ranges, assumptions) |
| **Tolerance-aware** | Accounts for numerical and statistical variation |

**Composite and chained MRs.** Applying several transformations in sequence produces follow-ups from follow-ups, which expands coverage. Combined relations should be derived carefully, because the composite expectation is only valid if each step's relation and the combined effect are justified.

**Tolerances.** For floating-point computations, a relative-plus-absolute tolerance is common:

$$\lvert a - b \rvert \le \text{atol} + \text{rtol}\cdot\lvert b \rvert$$

NumPy's `np.isclose` implements this form. Choose values from the numerical conditioning of the algorithm, not by trial and error until tests pass. An algorithm with iterative convergence criteria, for example, has an intrinsic error floor set by its stopping threshold. A tolerance tighter than that floor produces spurious failures.

### Evaluating the Effectiveness of MRs

- **Mutation analysis:** Inject artificial faults (mutants) into the code and measure the fraction detected by each MR set (mutation score). Differences identify weak or redundant MRs. Tools exist for many languages, such as `mutmut` for Python.
- **Real defect corpora:** Check whether MRs detect documented historical bugs.
- **Coverage measurement:** Code and branch coverage achieved by source plus follow-up executions. [Inference] MT tends to raise coverage most when follow-ups reach alternative branches (rotations, scaling extremes) that source inputs miss.
- **Violation analysis:** Rank MRs by the proportion of violations that were true defects (precision), to prune MRs that cause noise.

**Mutation score:**

$$MS = \frac{\text{killed mutants}}{\text{total mutants} - \text{equivalent mutants}}$$

Equivalent mutants (behaviorally identical to the original) cannot be killed, and identifying them is generally undecidable, so reported scores are estimates.

### Property-Based Testing and MT

Metamorphic relations are a natural fit for **property-based testing** frameworks, which generate many random source inputs and shrink counterexamples. In Python, `hypothesis` can express an MR as a property:

```python
import numpy as np
from hypothesis import given, settings, strategies as st


@st.composite
def poses(draw):
    x = draw(st.floats(-100, 100, allow_nan=False, allow_infinity=False))
    y = draw(st.floats(-100, 100, allow_nan=False, allow_infinity=False))
    th = draw(st.floats(-3.0, 3.0, allow_nan=False, allow_infinity=False))
    return np.array([x, y, th])


def compose(a, b):
    """SE(2) composition: a * b."""
    c, s = np.cos(a[2]), np.sin(a[2])
    return np.array([a[0] + c * b[0] - s * b[1],
                     a[1] + s * b[0] + c * b[1],
                     a[2] + b[2]])


def inverse(a):
    c, s = np.cos(a[2]), np.sin(a[2])
    return np.array([-(c * a[0] + s * a[1]),
                     -(-s * a[0] + c * a[1]),
                     -a[2]])


def wrap(angle):
    return np.arctan2(np.sin(angle), np.cos(angle))


@settings(max_examples=500)
@given(poses(), poses(), poses())
def test_mr_associativity(a, b, c):
    left = compose(compose(a, b), c)
    right = compose(a, compose(b, c))
    assert np.allclose(left[:2], right[:2], atol=1e-6)
    assert abs(wrap(left[2] - right[2])) < 1e-9


@settings(max_examples=500)
@given(poses())
def test_mr_inverse_round_trip(a):
    ident = compose(a, inverse(a))
    assert np.allclose(ident[:2], 0.0, atol=1e-6)
    assert abs(wrap(ident[2])) < 1e-9
```

The advantage is automatic **shrinking**: when a violation is found, the framework reduces it to a minimal failing input, which shortens debugging.

### Integration into the Robotics Test Strategy

**Where MT fits**

- **SIL level:** Fast MR checks on algorithms (kinematics, planners, estimators) in unit and integration tests.
- **Simulation level:** Scenario-level MRs with parameterized simulators.
- **HIL / bench level:** MRs on hardware responses, such as repeating a motion at a scaled speed and checking time scaling. Physical noise requires statistical tolerances.
- **Field testing:** MRs applied to **logged data**. Replaying a recorded sensor log with a rigid transform or with added irrelevant data creates follow-ups from real data without new field time.
- **Regression:** Violating cases become permanent regression tests.

**CI integration.** MR tests run like any other test, with fixed seeds for reproducibility and a separate nightly job for large randomized sweeps. Record the seed, the source input, and the follow-up for every violation so that it can be replayed.

**Metadata for violation reports**

```python
def report_violation(mr_name, src_input_id, fup_params, src_output, fup_output,
                     tolerance, seed, build_id):
    return {
        "mr": mr_name,
        "source": src_input_id,
        "followup_params": fup_params,
        "source_output": src_output,
        "followup_output": fup_output,
        "tolerance": tolerance,
        "seed": seed,
        "build": build_id,
    }
```

### Triage of Violations

A violated MR does not automatically mean a product bug.

| Cause | Indicators | Action |
| --- | --- | --- |
| Defect in the program | Violation is reproducible and persistent as the tolerance is relaxed within reason | Fix, add a regression test |
| Defect in the follow-up generator | Follow-up input is invalid, malformed, or out of the program's domain | Fix the MR implementation |
| MR not truly necessary | Domain experts conclude the relation need not hold (for instance, a legitimate discretization effect) | Refine or remove the MR, document the reason |
| Tolerance too tight | Differences are at numerical noise or stochastic scale | Re-derive the tolerance from the algorithm's conditioning or variance |
| Nondeterminism | Result differs across identical runs | Fix seeds, or move to statistical checks |
| Environmental / simulation artifact | Rendering or physics engine difference between runs | Control the simulator state (seeds, time step, assets) |

### Limitations and Challenges

- **Necessary, not sufficient.** A program can satisfy every MR and still be wrong. For example, a function that returns a constant satisfies many invariance relations. MT should be combined with other test techniques (example-based tests, requirements-based tests, property assertions on single outputs).
- **MR discovery requires expertise.** There is no universal algorithm for finding good MRs, though research explores automated inference and templates. [Unverified] Reports of effectiveness for automatic MR inference vary by domain and benchmark.
- **Same-bug blind spot.** A defect that affects source and follow-up executions identically (a consistent sign error in a symmetric computation, say) will not violate the relation.
- **Tolerance setting is difficult** for stochastic and learned systems.
- **Oracle for relation still needed.** Output comparisons may require matching logic (for example, associating detections between runs), which can itself introduce errors.
- **Cost of follow-up execution.** Each MR execution costs at least one extra run, and expensive simulations make large MR suites slow.
- **Limited coverage of requirements.** MRs capture a subset of the specified behavior, and some safety requirements are not expressible as relations.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating a passing MR suite as proof of correctness | Defects remain undetected | Combine with other techniques, report MR coverage |
| Incorrect coordinate or angle conventions in the follow-up | Spurious violations | Unit-test follow-up generators on tiny, hand-checkable cases |
| Ignoring angle wraparound and branch choices | False alarms in kinematics and orientation | Normalize angles, fix IK branch |
| Tolerances chosen by trial and error | Masked bugs or noise | Derive from conditioning, variance, or stopping criteria |
| Applying strict equality to stochastic systems | Flaky results | Fix seeds or use statistical tests |
| Using only one MR family | Narrow defect coverage | Combine invariance, equivariance, monotonicity, and composition |
| Follow-ups outside the valid input domain | False failures | State and enforce validity ranges |
| Not recording the seed and inputs | Violations cannot be reproduced | Log all generation parameters |
| Many simultaneous statistical MRs without correction | Accumulating false alarms | Adjust the significance level or use aggregate violation rates |
| Ignoring that a learned model may legitimately be non-invariant | Confusing robustness weaknesses with coding bugs | Triage violations and track the violation rate as a robustness metric |

### Worked Mini-Example: Metamorphic Test of an Odometry Integrator

Consider a differential-drive odometry function that integrates wheel velocities into a pose. The exact trajectory for random velocity sequences is not known independently, but several relations hold.

**Relations**

1. **Time-shift invariance:** Prepending $m$ zero-velocity steps leaves the final pose unchanged.
2. **Frame equivariance:** Rotating the initial pose by $\alpha$ rotates the final displacement by $\alpha$ and adds $\alpha$ to the final heading.
3. **Reversal:** Driving the commands in reverse order with negated velocities approximately returns to the starting pose (for exact integrators, within numerical error; for first-order approximations, within a discretization bound).

```python
import numpy as np


def integrate_odometry(pose0, v_seq, w_seq, dt):
    """Unicycle model with exact arc integration for each step."""
    x, y, th = pose0
    for v, w in zip(v_seq, w_seq):
        if abs(w) < 1e-9:
            x += v * dt * np.cos(th)
            y += v * dt * np.sin(th)
        else:
            x += (v / w) * (np.sin(th + w * dt) - np.sin(th))
            y += (v / w) * (-np.cos(th + w * dt) + np.cos(th))
            th += w * dt
    return np.array([x, y, th])


def wrap(a):
    return np.arctan2(np.sin(a), np.cos(a))


def test_mr_zero_prefix_invariance():
    rng = np.random.default_rng(10)
    for _ in range(200):
        n = int(rng.integers(5, 50))
        v = rng.uniform(-1, 1, n)
        w = rng.uniform(-1, 1, n)
        p0 = rng.uniform(-5, 5, 3)
        base = integrate_odometry(p0, v, w, 0.05)
        m = int(rng.integers(1, 10))
        fup = integrate_odometry(p0, np.r_[np.zeros(m), v], np.r_[np.zeros(m), w], 0.05)
        assert np.allclose(base[:2], fup[:2], atol=1e-9)
        assert abs(wrap(base[2] - fup[2])) < 1e-9


def test_mr_initial_rotation_equivariance():
    rng = np.random.default_rng(11)
    for _ in range(200):
        n = int(rng.integers(5, 50))
        v = rng.uniform(-1, 1, n)
        w = rng.uniform(-1, 1, n)
        alpha = rng.uniform(-3.0, 3.0)
        base = integrate_odometry(np.zeros(3), v, w, 0.05)
        rot = integrate_odometry(np.array([0.0, 0.0, alpha]), v, w, 0.05)

        R = np.array([[np.cos(alpha), -np.sin(alpha)],
                      [np.sin(alpha),  np.cos(alpha)]])
        assert np.allclose(R @ base[:2], rot[:2], atol=1e-9)
        assert abs(wrap(rot[2] - (base[2] + alpha))) < 1e-9


def test_mr_reverse_negated_returns_to_start():
    rng = np.random.default_rng(12)
    for _ in range(200):
        n = int(rng.integers(5, 50))
        v = rng.uniform(-1, 1, n)
        w = rng.uniform(-1, 1, n)
        p0 = rng.uniform(-5, 5, 3)
        fwd = integrate_odometry(p0, v, w, 0.05)
        # Undo each step in reverse order: the inverse of a step with (v, w)
        # is a step with (-v, -w) applied from the arrived-at pose when the
        # arc integration is exact.
        back = integrate_odometry(fwd, -v[::-1], -w[::-1], 0.05)
        assert np.allclose(back[:2], p0[:2], atol=1e-8)
        assert abs(wrap(back[2] - p0[2])) < 1e-9
```

**Output**

An illustrative (not measured) result when a defect is present, such as the heading update being applied before the position update in the arc branch:

```plaintext
test_odometry_mr.py::test_mr_zero_prefix_invariance PASSED
test_odometry_mr.py::test_mr_initial_rotation_equivariance PASSED
test_odometry_mr.py::test_mr_reverse_negated_returns_to_start FAILED
  AssertionError: position did not return to start (max error 0.31)
```

The first two relations pass because the defect is symmetric under those transformations (the **same-bug blind spot** in action). Only the reversal relation exposes it. This shows why a diverse set of MRs is needed.

**Conclusion**

Metamorphic testing makes systems with no practical oracle testable by verifying necessary relations between related executions. In robotics and automation, geometric equivariance, scaling laws, monotonicity, composition, and round-trip properties give a rich supply of relations for kinematics, localization, planning, perception, and control. Effectiveness depends on well-scoped relations, carefully derived tolerances, correct follow-up generators, and disciplined triage of violations. Used alongside example-based, property-based, simulation, HIL, and field testing, MT adds low-cost, automatically scalable defect detection, including on logged real-world data.

**Related Topics**

- Test oracle problem and oracle-free testing techniques
- Property-based testing with Hypothesis
- Differential and back-to-back testing
- Mutation testing and MR effectiveness evaluation
- Scenario-based testing and parameterized simulation
- Statistical hypothesis testing for stochastic software
- Robustness testing of learned perception models
- Automatic inference and generation of metamorphic relations
- Replay-based testing with recorded sensor logs
- Rigid transform libraries and frame management testing (`tf2`)
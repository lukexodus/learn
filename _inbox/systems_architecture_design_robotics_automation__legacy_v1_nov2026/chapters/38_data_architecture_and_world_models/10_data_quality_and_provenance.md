## Data Quality and Provenance


**Data quality** is the degree to which a dataset is fit for its intended use: correct, complete, consistent, timely, and representative of the situations the robot will face. **Provenance** (also called lineage) is the recorded history of where data came from and how it was transformed: which robot, sensor, calibration, software build, operator, and processing steps produced each value. Quality answers "can this data be trusted?" and provenance answers "how do we know, and how can we reproduce or correct it?"

A **world model** is a learned predictive model of environment dynamics, for example $\hat{o}_{t+1} = f_\theta(o_{\le t}, a_{\le t})$. It cannot distinguish a physical effect from a logging artifact. A dropped frame, a wrong unit, a mis-synchronized timestamp, or a stale calibration is learned as if it were physics. Quality controls prevent that corruption, and provenance makes it traceable and reversible when it slips through.

**Key Points**

- Define quality along explicit dimensions (accuracy, completeness, consistency, timeliness, validity, uniqueness, representativeness) and attach a measurable check and threshold to each.
- Robotics adds domain-specific failure modes: clock skew, calibration drift, sensor degradation, action-label misalignment, and embodiment mismatch.
- Validate at every boundary (edge, ingestion, standardization, curation, training) and fail closed into a quarantine path with machine-readable reasons.
- Record provenance as a graph of entities, activities, and agents. Every dataset version should be traceable to raw logs, code, configuration, calibration, and labelers.
- Use content hashes and signed manifests so integrity can be verified and tampering detected.
- Treat quality as a monitored quantity over time, with drift detection on both data statistics and pipeline health.
- Representativeness is a quality dimension. A clean dataset that omits the deployment distribution is still unfit.
- Deletion, correction, and relabeling must propagate through lineage to derived datasets and trained models.

---

### Quality Dimensions for Robotics Data

| Dimension | Definition | Robotics example | Typical check |
| --- | --- | --- | --- |
| **Accuracy** | Values reflect the true physical quantity | Joint encoder offset, biased IMU | Compare to ground truth or redundant sensor |
| **Completeness** | Required data is present | Missing camera stream, dropped frames | Topic presence, frame-drop rate |
| **Consistency** | Data agrees across sources and time | Image timestamps disagree with joint state timeline | Cross-sensor timing and geometry checks |
| **Validity** | Values conform to schema, units, and ranges | Joint angle outside limits, NaN, wrong frame convention | Schema and range validation |
| **Timeliness** | Data is current and timestamped correctly | Clock jump, stale calibration | Clock-source audit, calibration validity window |
| **Uniqueness** | No unintended duplicates | Same episode ingested twice | Hash and near-duplicate detection |
| **Integrity** | Bytes are uncorrupted and unaltered | Truncated file after power loss | Checksum, container structure check |
| **Representativeness** | Coverage matches the target distribution | Only daytime scenes, only successes | Coverage statistics, distribution comparison |
| **Label quality** | Annotations are correct and consistent | Wrong success flag, ambiguous instruction | Inter-annotator agreement, audits |

#### Typical Robotics Failure Modes

| Failure mode | Symptom | Effect on a world model |
| --- | --- | --- |
| Clock skew between sensors | Image appears to lag or lead joint motion | Learns wrong action-to-effect latency |
| Variable or unrecorded latency | Jittery alignment | Noisy dynamics, unstable rollouts |
| Dropped or duplicated frames | Gaps or frozen video | Spurious "teleporting" or zero-motion transitions |
| Calibration drift or wrong calibration | Geometry errors, misregistered depth | Biased spatial predictions |
| Unit or frame convention mismatch | Silent scale or axis errors | Systematically wrong dynamics |
| Sensor degradation (dirty lens, thermal drift) | Gradual signal change | Covariate shift hidden inside "one dataset" |
| Action mislabeling | Commanded vs measured action confusion | Wrong causal mapping |
| Compression artifacts | Blocking, banding, temporal smear | Model learns artifacts, then fails on raw frames |
| Frozen or looping teleoperation device | Repeated identical actions | Degenerate trajectories |
| Mixed embodiments without tags | Different kinematics pooled | Confounded dynamics |
| Truncated episodes | Missing end state or success signal | Wrong outcome labels |
| Simulation data not tagged | Sim artifacts treated as real | Sim-to-real gap becomes invisible |

---

### Quality Architecture: Gates at Every Boundary

Quality control is a pipeline of gates, not a single cleaning step. Each gate emits a pass, warn, or fail result with a reason code. Failures go to quarantine and never silently disappear.

```mermaid
flowchart LR
    A["Edge capture<br/>self-checks"] --> B["Ingest gate<br/>integrity and schema"]
    B -->|fail| Q1[("Quarantine")]
    B -->|pass| C["Standardize gate<br/>timing and units"]
    C -->|fail| Q1
    C -->|pass| D["Curate gate<br/>semantic and coverage"]
    D -->|fail| Q1
    D -->|pass| E["Dataset version<br/>quality report attached"]
    E --> F["Train gate<br/>leakage and stats checks"]
    F --> G["Model with lineage record"]
    G --> H["Deployment monitoring<br/>drift and feedback"]
    H --> A
    Q1 --> R["Triage and remediation"]
    R --> B
```

| Gate | Checks | Action on failure |
| --- | --- | --- |
| **Edge** | Sensor heartbeat, clock sync status, disk health, calibration validity | Flag the segment, alert operations |
| **Ingest** | Checksum, container integrity, schema, required topics | Quarantine, request re-upload |
| **Standardize** | Timestamp monotonicity, alignment tolerance, units, frames | Quarantine or repair with logged transformation |
| **Curate** | Label validity, physical plausibility, duplicates, privacy flags | Exclude with recorded reason |
| **Train** | Split leakage, statistics computed on the train split, class balance | Block the training run |
| **Deploy** | Input drift, prediction-error drift, sensor health | Trigger targeted collection or rollback |

---

### Checks by Category

#### Structural and Integrity Checks

- File checksum matches the value recorded at the edge.
- Container is readable end to end. For MCAP, `mcap doctor` reports structural problems [version-dependent CLI].
- Required topics, schemas, and message counts are present.
- Message types match the declared schema version.

#### Temporal Checks

For a stream with timestamps $t_i$ and nominal rate $f_{\text{nom}}$:

- **Monotonicity:** $t_{i+1} > t_i$ for all $i$.
- **Gap detection:** flag when $\Delta t_i = t_{i+1} - t_i > \kappa / f_{\text{nom}}$ for a tolerance factor $\kappa$ (commonly 2 to 3).
- **Jitter:** the standard deviation of $\Delta t_i$ relative to $1/f_{\text{nom}}$.
- **Drop rate** over duration $T$ with $N_{\text{recv}}$ received messages:

$$r_{\text{drop}} = 1 - \frac{N_{\text{recv}}}{f_{\text{nom}}\,T + 1}$$

- **Cross-sensor skew:** for matched samples from sensors $a$ and $b$, $\delta_j = t^{(a)}_j - t^{(b)}_j$. Report the maximum and a robust spread.

A more direct test of effective latency between two signals, such as commanded velocity $u(t)$ and measured velocity $v(t)$, is the lag that maximizes their cross-correlation:

$$\tau^\* = \arg\max_{\tau}\ \sum_{t} u(t)\, v(t+\tau)$$

If $\tau^\*$ differs between episodes or robots, the dataset mixes different latencies, and a world model should either receive the latency as context or the data should be corrected.

#### Physical Plausibility Checks

- Joint positions within limits from the robot description. Velocities and accelerations within actuator bounds.
- No NaN or Inf. No exactly constant signals for implausibly long windows (frozen sensor).
- Quaternions normalized: $\left|\,\lVert q \rVert - 1\,\right| < \epsilon$.
- Kinematic consistency: end-effector pose from forward kinematics matches the logged pose within tolerance.
- Contact plausibility: force readings near zero in free space, bounded under load.
- Energy or momentum sanity checks for mobile bases where applicable.

#### Cross-Modal Consistency

- Image motion (optical-flow magnitude) correlates with joint velocity during arm motion.
- Depth values are within the sensor's range and consistent with proprioceptive geometry.
- Extrinsic calibration reprojection error stays below a threshold. For intrinsics $K$ and extrinsics $[R\,|\,t]$, the reprojection error of known points $X_i$ with observations $x_i$ is:

$$e = \frac{1}{N}\sum_{i=1}^{N}\left\lVert x_i - \pi\!\left(K\,[R\,|\,t]\,X_i\right)\right\rVert_2$$

where $\pi$ is the perspective division. A rise in $e$ across a time period signals calibration drift.

#### Media Checks

- Video decodes fully, and decoded frame count matches the timestamp count.
- No long runs of identical frames: for frame difference $d_i = \lVert I_{i+1} - I_i \rVert$, a run of $d_i \approx 0$ beyond a threshold indicates a frozen camera.
- Exposure and blur statistics within expected ranges (for example variance of the Laplacian as a blur proxy).

#### Semantic and Label Checks

- Task label belongs to the declared taxonomy.
- Success flag agrees with the final-state check (for example object-in-goal detection).
- Instruction text is non-empty and in a supported language.
- Episode length is within plausible bounds for the task.

#### Duplicates

- Exact duplicates by content hash.
- Near duplicates by perceptual hash or embedding distance. For embeddings $z_a, z_b$, cosine similarity above a threshold flags candidates for review:

$$\cos(z_a, z_b) = \frac{z_a \cdot z_b}{\lVert z_a \rVert\,\lVert z_b \rVert}$$



---

### Implementation: A Composable Validation Framework

The following Python module defines checks that return structured, machine-readable issues. It uses only NumPy.

```python
from __future__ import annotations

from dataclasses import dataclass, field
from enum import Enum
import numpy as np


class Severity(Enum):
    WARN = "warn"
    FAIL = "fail"


@dataclass(frozen=True)
class Issue:
    code: str
    severity: Severity
    detail: str


@dataclass
class EpisodeData:
    episode_id: str
    ts_ns: np.ndarray            # (N,) int64 timestamps of the joint-state stream
    joint_pos: np.ndarray        # (N, J) radians
    joint_limits: np.ndarray     # (J, 2) lower, upper
    nominal_hz: float
    image_ts_ns: np.ndarray      # (M,) int64
    meta: dict = field(default_factory=dict)


def check_timestamps(ep: EpisodeData, max_gap_factor=2.5, max_drop=0.02) -> list[Issue]:
    issues: list[Issue] = []
    if ep.ts_ns.size < 2:
        return [Issue("too_few_samples", Severity.FAIL, f"{ep.ts_ns.size} samples")]
    dt = np.diff(ep.ts_ns) / 1e9
    if np.any(dt <= 0):
        issues.append(Issue("non_monotonic_time", Severity.FAIL,
                            f"{int(np.sum(dt <= 0))} non-increasing steps"))
    nominal_dt = 1.0 / ep.nominal_hz
    n_gaps = int(np.sum(dt > max_gap_factor * nominal_dt))
    if n_gaps:
        issues.append(Issue("timestamp_gap", Severity.WARN,
                            f"{n_gaps} gaps > {max_gap_factor}x nominal"))
    duration = (ep.ts_ns[-1] - ep.ts_ns[0]) / 1e9
    drop = max(0.0, 1.0 - ep.ts_ns.size / (duration * ep.nominal_hz + 1))
    if drop > max_drop:
        issues.append(Issue("high_drop_rate", Severity.FAIL, f"drop_rate={drop:.3f}"))
    return issues


def check_joint_validity(ep: EpisodeData) -> list[Issue]:
    issues: list[Issue] = []
    if not np.all(np.isfinite(ep.joint_pos)):
        issues.append(Issue("non_finite_values", Severity.FAIL, "NaN or Inf in joint_pos"))
        return issues
    lo, hi = ep.joint_limits[:, 0], ep.joint_limits[:, 1]
    viol = np.sum((ep.joint_pos < lo) | (ep.joint_pos > hi))
    if viol:
        issues.append(Issue("joint_limit_violation", Severity.FAIL, f"{int(viol)} samples"))
    return issues


def check_frozen_signal(ep: EpisodeData, window_s=1.0, eps=1e-9) -> list[Issue]:
    w = int(window_s * ep.nominal_hz)
    if w < 2 or ep.joint_pos.shape[0] < w:
        return []
    d = np.abs(np.diff(ep.joint_pos, axis=0)).max(axis=1) < eps
    run = best = 0
    for flag in d:
        run = run + 1 if flag else 0
        best = max(best, run)
    if best >= w:
        return [Issue("frozen_signal", Severity.WARN, f"longest static run {best} samples")]
    return []


def check_sync(ep: EpisodeData, tol_ms=15.0) -> list[Issue]:
    # Nearest joint-state sample for each image timestamp
    idx = np.searchsorted(ep.ts_ns, ep.image_ts_ns)
    idx = np.clip(idx, 1, len(ep.ts_ns) - 1)
    left, right = ep.ts_ns[idx - 1], ep.ts_ns[idx]
    nearest = np.where(np.abs(ep.image_ts_ns - left) <= np.abs(ep.image_ts_ns - right),
                       left, right)
    skew_ms = np.abs(ep.image_ts_ns - nearest) / 1e6
    bad = int(np.sum(skew_ms > tol_ms))
    if bad:
        return [Issue("sync_tolerance_exceeded", Severity.FAIL,
                      f"{bad} images > {tol_ms} ms from nearest joint sample")]
    return []


CHECKS = [check_timestamps, check_joint_validity, check_frozen_signal, check_sync]


def validate(ep: EpisodeData) -> dict:
    issues = [i for chk in CHECKS for i in chk(ep)]
    failed = any(i.severity is Severity.FAIL for i in issues)
    return {
        "episode_id": ep.episode_id,
        "status": "quarantine" if failed else "pass",
        "issues": [(i.code, i.severity.value, i.detail) for i in issues],
    }


# Demonstration: a 30 Hz, 3 s episode with one injected 150 ms gap
n = 90
ts = (np.arange(n) / 30.0 * 1e9).astype(np.int64)
ts[45:] += int(0.15 * 1e9)
rng = np.random.default_rng(0)
ep = EpisodeData(
    episode_id="ep_demo_001",
    ts_ns=ts,
    joint_pos=0.1 * np.cumsum(rng.standard_normal((n, 2)), axis=0) * 0.1,
    joint_limits=np.array([[-3.0, 3.0], [-3.0, 3.0]]),
    nominal_hz=30.0,
    image_ts_ns=ts[::3],
)
print(validate(ep))
```

**Output** (illustrative; exact detail strings depend on the random data)

```text
{'episode_id': 'ep_demo_001', 'status': 'pass', 'issues': [('timestamp_gap', 'warn', '1 gaps > 2.5x nominal')]}
```

The gap triggers a warning, not a failure, because the drop rate stays below the threshold. Treating a warning versus a failure is a policy decision that should be documented and versioned.

---

### Statistical Quality Monitoring and Drift

Per-episode checks catch gross faults. Subtler problems appear as shifts in distributions across batches, robots, or time.

#### Robust Outlier Detection

The median absolute deviation (MAD) is less sensitive to outliers than the standard deviation. The modified z-score is

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\text{MAD}}, \qquad \text{MAD} = \operatorname{median}\left(\lvert x_i - \tilde{x}\rvert\right)$$

where $\tilde{x}$ is the median. A common rule of thumb flags $\lvert M_i\rvert > 3.5$, though the threshold should be validated against your data.

#### Distribution Shift Between Batches

Given reference distribution $P$ and new batch distribution $Q$, useful measures include:

- **Kolmogorov–Smirnov statistic** for a one-dimensional feature: $D = \sup_x \lvert F_P(x) - F_Q(x)\rvert$.
- **Population Stability Index** over $B$ bins with proportions $p_b$ and $q_b$:

$$\text{PSI} = \sum_{b=1}^{B} (q_b - p_b)\ln\frac{q_b}{p_b}$$

A commonly cited heuristic treats PSI below 0.1 as stable and above 0.25 as a significant shift. These thresholds originate in credit-risk practice and are only a starting point for robotics data. [Inference]

- **KL divergence** $D_{\mathrm{KL}}(P\,\Vert\,Q)=\sum_x P(x)\ln\frac{P(x)}{Q(x)}$, which is asymmetric and undefined where $Q(x)=0$ but $P(x)>0$. Jensen–Shannon divergence is a symmetric, bounded alternative.

```python
import numpy as np


def psi(reference: np.ndarray, new: np.ndarray, bins: int = 10, eps: float = 1e-6) -> float:
    edges = np.quantile(reference, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    p, _ = np.histogram(reference, bins=edges)
    q, _ = np.histogram(new, bins=edges)
    p = p / p.sum() + eps
    q = q / q.sum() + eps
    return float(np.sum((q - p) * np.log(q / p)))


rng = np.random.default_rng(1)
ref = rng.normal(0.0, 1.0, 20_000)
same = rng.normal(0.0, 1.0, 5_000)
shifted = rng.normal(0.6, 1.2, 5_000)    # simulated sensor-offset drift
print(f"PSI same distribution : {psi(ref, same):.4f}")
print(f"PSI drifted batch     : {psi(ref, shifted):.4f}")
```

**Output** (illustrative; values vary with the seed and sample)

```text
PSI same distribution : 0.0012
PSI drifted batch     : 0.2733
```

#### Control Charts for Pipeline Health

Track scalar quality metrics (drop rate, rejection rate, median skew) with a control chart. For a metric with historical mean $\mu$ and standard deviation $\sigma$, flag batches beyond $\mu \pm 3\sigma$. Slow drifts are better detected with an exponentially weighted moving average:

$$z_t = \lambda x_t + (1-\lambda)\,z_{t-1}, \qquad 0 < \lambda \le 1$$

#### Representativeness and Coverage

Quality also asks whether the data covers the deployment distribution. Compute coverage statistics per task, scene type, lighting condition, embodiment, object set, and outcome (success, failure, recovery). Compare the dataset's empirical distribution $\hat{P}_{\text{data}}$ against a target $P_{\text{deploy}}$ (from fleet telemetry or a specification). Large divergence on any axis is a quality finding even if every episode is individually valid.

#### Label Quality

Cohen's kappa for two annotators:

$$\kappa = \frac{p_o - p_e}{1 - p_e}$$

where $p_o$ is observed agreement and $p_e$ is the agreement expected by chance. For more than two annotators or missing labels, Krippendorff's alpha is a common alternative. Maintain a small gold-standard subset to audit annotators and automatic labelers. When labels come from a model (for example a success classifier or a vision-language model), record the labeler's identity and version, because a model change invalidates earlier labels the same way a guideline change does.

---

### Provenance Fundamentals

Provenance answers four questions about every data item: **where did it come from, what happened to it, who or what did it, and with which code and configuration.**

#### The W3C PROV Model

The W3C PROV family of specifications defines a standard vocabulary built on three core concepts:

| PROV concept | Meaning | Robotics example |
| --- | --- | --- |
| **Entity** | A thing with fixed aspects (data, file, model) | `raw_segment_0412.mcap`, `dataset_v2.1.0`, `world_model_ckpt_88` |
| **Activity** | Something that occurs over time and acts on entities | `decode`, `time_align`, `blur_faces`, `train_run_17` |
| **Agent** | Something responsible for an activity | `robot arm-07`, `annotator op_14`, `pipeline@a1f09c2` |

Key relations: an entity `wasGeneratedBy` an activity, an activity `used` an entity, an entity `wasDerivedFrom` another entity, an entity `wasAttributedTo` an agent, and an activity `wasAssociatedWith` an agent.

```mermaid
flowchart LR
    R(["Entity: raw_segment.mcap"]) -->|used| A1["Activity: time_align"]
    CAL(["Entity: calibration cal-2026-10-01"]) -->|used| A1
    CODE(["Agent: pipeline@a1f09c2"]) -->|wasAssociatedWith| A1
    A1 -->|wasGeneratedBy| S(["Entity: aligned_episode"])
    S -->|used| A2["Activity: blur_faces"]
    A2 -->|wasGeneratedBy| S2(["Entity: anonymized_episode"])
    S2 -->|used| A3["Activity: curate_and_split"]
    LAB(["Entity: labels v3"]) -->|used| A3
    A3 -->|wasGeneratedBy| D(["Entity: dataset v2.1.0"])
    D -->|used| A4["Activity: train_run_17"]
    A4 -->|wasGeneratedBy| M(["Entity: world_model_ckpt_88"])
```

#### Three Granularities of Provenance

| Granularity | Scope | Cost | Use |
| --- | --- | --- | --- |
| **Dataset-level** | Which sources, versions, and pipeline built this dataset | Low | Reproducibility, audit |
| **Episode-level** | Robot, operator, site, calibration, software, conditions for each episode | Moderate | Filtering, bias analysis, debugging |
| **Sample-level** | Source segment and transformation for each frame or window | Higher | Fine-grained deletion, root-cause analysis |

Most systems record dataset-level and episode-level provenance fully and derive sample-level provenance through deterministic indexing (episode ID plus frame index) rather than storing a record per sample.

---

### What to Record: A Provenance Schema

#### Episode Provenance Record

```yaml
episode_id: ep_2026-10-12_site03_000417
raw:
  blob_sha256: 4be1a9...c90
  capture_start_utc: 2026-10-12T05:21:09Z
  ingest_time_utc: 2026-10-12T22:03:41Z
  uploader: svc-uploader@v1.8.2
robot:
  id: arm-07
  embodiment: 7dof-arm-parallel-gripper
  urdf_sha256: 91d3f0...a27
  firmware: 3.2.1
  controller_git_sha: a1f09c2
sensors:
  - {name: wrist_cam, model: "vendor-x cam", serial: "A12", fw: "2.0.4", rate_hz: 30, codec: h264}
  - {name: joint_state, rate_hz: 500}
calibration:
  intrinsics_id: cal-2026-10-01-wrist
  extrinsics_id: cal-2026-10-01-he
  reprojection_error_px: 0.41
time:
  base: CLOCK_REALTIME
  sync: PTP
  max_offset_ms_estimate: 0.8
collection:
  mode: teleoperation               # teleoperation | autonomous | scripted | simulation
  operator_id: op_14                # pseudonymous
  capture_rule: near_miss           # which trigger or sampler selected this segment
  inclusion_probability: 1.0
  logging_policy_version: 3.2.0
processing:
  - {step: decode,     code: pipeline@a1f09c2, params_sha256: 17ac..., out_sha256: 6d02...}
  - {step: time_align, code: pipeline@a1f09c2, params_sha256: 8e5b..., out_sha256: c3f1...}
  - {step: blur_faces, code: anonymizer@2.3.0, params_sha256: 02aa..., out_sha256: b91e...}
labels:
  task_label: pick_place
  success: true
  labeler: {type: human, id: ann_22, guideline_version: 4}
quality:
  report_sha256: d4c8...
  status: pass
  warnings: [timestamp_gap]
license_and_consent:
  consent_basis: site-agreement-17
  allowed_uses: [internal_training, evaluation]
```

Recording the **capture rule and inclusion probability** matters because event-triggered logging over-represents anomalies. Without it, downstream analysis cannot correct for selection bias.

#### Dataset Version Record

```yaml
dataset: robot-pickplace
version: 2.1.0
root_hash: 9f2c4d5e...            # Merkle root over episode hashes
parent_version: 2.0.0
pipeline_commit: a1f09c2
container_image_digest: sha256:77ab...
params_sha256: 3be0...
split: {rule: group_hash, salt: split-v1}
episodes: 1612
excluded: {total: 233, by_reason: {sync_tolerance_exceeded: 91, joint_limit_violation: 37, privacy_hold: 12, duplicate: 93}}
quality_summary_sha256: 5a19...
label_versions: {task: 3.0.0, success: 1.2.0}
```

The `excluded` field with per-reason counts is itself provenance. Silent filtering is a common source of undocumented bias.

#### Model Lineage Record

Every trained checkpoint should reference the dataset version and root hash, split definition, normalization statistics version, preprocessing version, code commit, container digest, hyperparameters, random seed, and hardware. If the data, code, configuration, and seed are all pinned, the trained artifact becomes a function of them: $\theta = \mathcal{T}(\mathcal{D}_v, c, \xi)$. Exact bitwise reproducibility may still fail because of GPU non-determinism and library versions, so treat reproducibility as approximate unless the stack is configured for determinism. [Inference]

---

### Integrity, Authenticity, and Tamper Evidence

| Mechanism | Guarantees | Limits |
| --- | --- | --- |
| **Content hash (SHA-256)** | Detects accidental or malicious change to bytes | Does not prove who produced the data |
| **Merkle tree over episodes** | One root verifies the whole dataset, and changes localize to leaves | Needs careful construction (domain separation, leaf count) |
| **Digital signatures on manifests** | Authenticates the signer and detects tampering | Depends on key management |
| **Hash-chained audit log** | Detects after-the-fact edits to history | Detection, not prevention. Anchor the latest hash externally |
| **Device attestation / per-device credentials** | Ties data to a specific authenticated robot | Compromised devices can still emit false data |
| **Trusted timestamps** | Evidence that data existed at a time | Requires an external timestamp authority |

A hash chain links entries as $h_i = H(h_{i-1} \Vert e_i)$. Altering any earlier entry changes all later hashes. Integrity controls prove the data is unchanged since signing, but they do not prove the data was correct when captured. A miscalibrated sensor can produce perfectly signed bad data, which is why quality checks and provenance metadata are complementary.

```python
import hashlib
import json


def canonical(obj) -> bytes:
    return json.dumps(obj, sort_keys=True, separators=(",", ":")).encode()


def lineage_hash(parent_hashes: list[str], activity: dict) -> str:
    """Content-address a derived artifact from its inputs and the activity that made it."""
    h = hashlib.sha256()
    for p in sorted(parent_hashes):
        h.update(bytes.fromhex(p))
    h.update(canonical(activity))
    return h.hexdigest()


raw = hashlib.sha256(b"raw-segment-bytes").hexdigest()
cal = hashlib.sha256(b"calibration-v1").hexdigest()

aligned = lineage_hash([raw, cal], {"step": "time_align", "code": "a1f09c2", "tol_ms": 15})
aligned_new_tol = lineage_hash([raw, cal], {"step": "time_align", "code": "a1f09c2", "tol_ms": 10})

print("same inputs   :", aligned == lineage_hash([cal, raw], {"step": "time_align", "code": "a1f09c2", "tol_ms": 15}))
print("changed param :", aligned == aligned_new_tol)
```

**Output**

```text
same inputs   : True
changed param : False
```

Because the identifier of a derived artifact depends on its inputs and the activity that produced it, any change to inputs, code version, or parameters yields a new identifier. That property lets caches and datasets detect staleness automatically.

---

### Lineage Graphs and Their Uses

Store provenance as a directed acyclic graph (DAG) of entities and activities. Common queries:

| Query | Direction | Example |
| --- | --- | --- |
| **Impact analysis** | Downstream | "Calibration cal-2026-10-01 was wrong. Which episodes, datasets, and models used it?" |
| **Root-cause analysis** | Upstream | "This model fails on shiny objects. Which data and labelers shaped it?" |
| **Reproduction** | Upstream | "Rebuild dataset 2.1.0 exactly." |
| **Deletion propagation** | Downstream | "A site revoked consent. What derived artifacts contain its data?" |
| **Coverage audit** | Both | "Which robots and sites contributed to this training mixture?" |

A downstream traversal is a reachability computation. If $G=(V,E)$ is the lineage graph and $S\subseteq V$ is the set of defective source entities, the impacted set is

$$I = \{\, v \in V \mid \exists\, s \in S : s \leadsto v \,\}$$

where $s \leadsto v$ means a directed path exists from $s$ to $v$.

```python
from collections import defaultdict, deque


class Lineage:
    def __init__(self):
        self.children = defaultdict(set)   # entity -> entities derived from it

    def add_derivation(self, parents, child):
        for p in parents:
            self.children[p].add(child)

    def impacted(self, defective):
        seen, q = set(), deque(defective)
        while q:
            node = q.popleft()
            for c in self.children[node]:
                if c not in seen:
                    seen.add(c)
                    q.append(c)
        return seen


g = Lineage()
g.add_derivation(["raw_001", "cal_A"], "aligned_001")
g.add_derivation(["raw_002", "cal_A"], "aligned_002")
g.add_derivation(["raw_003", "cal_B"], "aligned_003")
g.add_derivation(["aligned_001", "aligned_002", "aligned_003"], "dataset_v2")
g.add_derivation(["dataset_v2"], "model_ckpt_88")

print(sorted(g.impacted({"cal_A"})))
```

**Output**

```text
['aligned_001', 'aligned_002', 'dataset_v2', 'model_ckpt_88']
```

Only episodes aligned with `cal_A` and everything downstream of them are flagged, while `aligned_003` is unaffected. Without lineage, the safe response to a bad calibration is to distrust everything.

---

### Standards and Tooling

| Tool or standard | Role | Notes |
| --- | --- | --- |
| **W3C PROV (PROV-DM, PROV-O, PROV-N)** | Vocabulary for provenance graphs | Interchange standard, not a storage engine |
| **OpenLineage** | Open standard for emitting lineage events from jobs | Integrates with orchestrators and catalogs [version-dependent] |
| **Marquez / DataHub / OpenMetadata** | Metadata catalogs and lineage stores | Choose by ecosystem fit |
| **DVC, lakeFS, table formats (Delta, Iceberg, Lance)** | Dataset versioning with reproducible snapshots | Provide the versions that lineage records point to |
| **MLflow / Weights & Biases / ClearML** | Experiment and model lineage | Log dataset ID and root hash with every run |
| **Great Expectations, Pandera, Soda, Deequ** | Declarative data validation for tabular data | Best for tabular metadata and episode indexes |
| **MCAP tools (`mcap doctor`)** | Structural validation of recordings | Version-dependent CLI |
| **Datasheets for Datasets** | Human-readable documentation practice | Complements machine-readable metadata |
| **Data Cards / Model Cards** | Structured documentation for datasets and models | Link to lineage records |
| **C2PA (Content Credentials)** | Cryptographically signed media provenance | Primarily for media authenticity [Inference on robotics applicability] |
| **in-toto / SLSA** | Software supply-chain attestations | Useful for proving which pipeline code built a dataset |

Declarative tabular checks can be expressed in code. This Pandera example validates an episode index table. [Version-dependent] Import paths and options differ between Pandera releases.

```python
import pandas as pd
import pandera as pa
from pandera import Column, Check, DataFrameSchema

schema = DataFrameSchema({
    "episode_id": Column(str, unique=True),
    "robot_id": Column(str),
    "duration_s": Column(float, Check.in_range(1.0, 600.0)),
    "n_frames": Column(int, Check.ge(10)),
    "success": Column(bool),
    "task_label": Column(str, Check.isin(["pick_place", "pour", "wipe", "open_drawer"])),
    "sync_p99_ms": Column(float, Check.le(15.0)),
    "calibration_id": Column(str, nullable=False),
}, strict=False)

df = pd.DataFrame({
    "episode_id": ["e1", "e2"],
    "robot_id": ["arm-07", "arm-07"],
    "duration_s": [12.4, 700.0],            # second row violates the range
    "n_frames": [372, 21000],
    "success": [True, False],
    "task_label": ["pick_place", "wipe"],
    "sync_p99_ms": [4.2, 6.1],
    "calibration_id": ["cal-1", "cal-1"],
})

try:
    schema.validate(df, lazy=True)
except pa.errors.SchemaErrors as err:
    print(err.failure_cases[["column", "check", "failure_case"]])
```

**Output** (illustrative; formatting varies by version)

```text
     column                 check  failure_case
0  duration_s  in_range(1.0, 600.0)         700.0
```

---

### Provenance Capture at Source

Provenance is cheapest and most reliable when captured automatically at the point of creation.

**On the robot**

- Stamp each segment with robot ID, embodiment identifier, software and firmware versions, parameter-set hash, calibration IDs, clock source and sync status, and the trigger that caused capture.
- Embed provenance in the container metadata (MCAP supports attachments and metadata records) in addition to storing it in a catalog, so a file remains interpretable if separated from its database.
- Record environment context when available: site, map version, lighting conditions, payload, and operating mode.

**In the pipeline**

- Every transformation emits a lineage event: inputs (by hash), outputs (by hash), code version, parameter hash, runtime environment, start and end time, and status.
- Run pipelines from pinned container images, and record the image digest.
- Make steps pure and deterministic where possible, so identical inputs produce identical outputs. Where randomness is used (augmentation, sampling), record the seed.

**In labeling**

- Record annotator identity (pseudonymous), tool version, guideline version, timestamp, and confidence or review status. Keep the guideline text versioned with the labels.

An OpenLineage-style run event illustrates the shape of pipeline lineage. Field names follow the project's published spec, but verify against the current version. [Version-dependent]

```json
{
  "eventType": "COMPLETE",
  "eventTime": "2026-10-24T04:11:09Z",
  "run": {"runId": "0d9e2c1a-6b0f-4a7e-9c11-3f1f8a2b9d10"},
  "job": {"namespace": "robot-data", "name": "time_align"},
  "inputs": [
    {"namespace": "s3://robot-datasets", "name": "raw/ep_000417.mcap"},
    {"namespace": "s3://robot-datasets", "name": "calibration/cal-2026-10-01"}
  ],
  "outputs": [
    {"namespace": "s3://robot-datasets", "name": "aligned/ep_000417.mcap"}
  ],
  "producer": "https://example.org/pipelines/time_align@a1f09c2"
}
```

---

### Data-Quality Considerations Specific to World Models

1. **Action-observation alignment is the core quality property.** A world model learns the mapping from actions to consequences. If observations lag actions by an unrecorded and variable delay, the model learns the wrong causal structure. Measure effective latency per robot and episode (for example with the cross-correlation lag $\tau^\*$ above), and either correct it or provide it as an input.
2. **Action semantics must be explicit.** Record the control mode (joint position, joint velocity, end-effector delta, torque), controller rate, and normalization. The same numeric vector means different physics under different controllers.
3. **Failures and recoveries are valuable, but only if labeled correctly.** A world model trained only on clean successes cannot predict off-nominal dynamics. Mislabeled failures, however, teach wrong outcomes. Preserve failures and attach reliable outcome labels.
4. **Compression artifacts propagate.** Models trained on heavily compressed frames can learn codec artifacts. Record codec, bitrate, and keyframe interval, and keep decode and preprocessing consistent between training and deployment.
5. **Sequence integrity.** Training windows must be contiguous. Dropped frames inside a window produce false discontinuities. Either exclude windows with gaps or mark them with a validity mask.
6. **Simulation and real data differ in quality dimensions.** Simulated data has perfect labels and timing but may have unrealistic contact, rendering, or sensor noise. Tag the source, simulator and asset versions, randomization ranges, and seeds, and report results separately for real and simulated subsets.
7. **Selection bias from logging triggers.** Data selected by triggers is not a random sample of experience. Retain capture rules and inclusion probabilities so statistics can be reweighted. If each observation is captured with probability $\pi(x_i)$, an unbiased estimate of a population mean uses inverse-probability weighting:

$$\hat{\mu} = \frac{1}{N}\sum_{i=1}^{N} \frac{f(x_i)}{\pi(x_i)}$$

which requires $\pi(x_i) > 0$ everywhere you want to estimate, and can have high variance when $\pi$ is small.

8. **Derived caches inherit provenance.** Latent codes or tokens from a frozen encoder are valid only for that encoder and preprocessing. Key caches by $k = H(h_{\text{raw}} \Vert \text{enc} \Vert h_{\text{pre}})$ so stale caches cannot be silently reused.

9. **Embodiment and calibration changes create hidden covariate shift.** Include embodiment ID and calibration ID as metadata, and consider conditioning the model on them or stratifying evaluation by them.

10. **Evaluation data deserves stricter quality control.** Errors in a frozen benchmark corrupt every comparison made against it. Review, audit, and sign evaluation sets under a separate, stricter process.

---

### Quality Reports and Scorecards

Attach a machine-readable quality report to each dataset version, and keep a human-readable summary in the dataset card.

```yaml
quality_report:
  dataset: robot-pickplace
  version: 2.1.0
  generated_by: pipeline@a1f09c2
  counts: {ingested: 1845, passed: 1612, quarantined: 233}
  quarantine_reasons: {sync_tolerance_exceeded: 91, joint_limit_violation: 37, privacy_hold: 12, duplicate: 93}
  timing:
    drop_rate_p50: 0.001
    drop_rate_p99: 0.014
    sync_skew_ms_p99: 6.8
  calibration:
    reprojection_error_px_p95: 0.62
    episodes_with_expired_calibration: 0
  labels:
    cohens_kappa_success: 0.91
    gold_subset_agreement: 0.95
  coverage:
    by_site: {site01: 0.31, site02: 0.28, site03: 0.41}
    by_outcome: {success: 0.78, failure: 0.14, recovery: 0.08}
    lighting: {bright: 0.62, dim: 0.27, mixed: 0.11}
  drift_vs_previous:
    psi_joint_velocity: 0.04
    psi_gripper_width: 0.07
  thresholds_version: q-thresholds-5
```

**Release gating:** define explicit thresholds and let CI block a release when metrics violate them (for example `quarantine_rate <= 0.15`, `sync_skew_ms_p99 <= 15`, `kappa >= 0.85`). All numbers here are illustrative placeholders. Real thresholds come from the sensitivity of the downstream model and the safety case.

---

### Worked Example: Tracing a Silent Calibration Fault

**Situation.** A world model for a tabletop arm shows degraded long-horizon prediction on episodes recorded in the past three weeks. Aggregate training loss looked normal.

**Step 1: Detect.** A drift report shows the population stability index for end-effector position error (forward-kinematics pose versus camera-detected pose) rose from about 0.03 to 0.31 starting on a specific date. The reprojection-error metric for the wrist camera extrinsics rose from 0.4 px to 2.3 px over the same period.

**Step 2: Localize.** Provenance queries on `robot_id` and `calibration_id` show that all affected episodes came from robots `arm-05` and `arm-07`, and all used `cal-2026-10-01-he`. The calibration record shows it was captured before a gripper-mount replacement that happened on the date the drift began. The calibration became invalid, but the system continued stamping it as current.

**Step 3: Assess impact.** A downstream lineage traversal from the calibration entity returns 412 episodes, three dataset versions (`2.0.0`, `2.0.1`, `2.1.0`), and two model checkpoints.

**Step 4: Remediate.**

- Quarantine the 412 episodes with reason `calibration_invalid`, and tombstone them in the dataset manifests.
- Recalibrate, register `cal-2026-10-24-he` with a validity interval, and re-run alignment for recoverable episodes (the raw data is retained), emitting new derived entities.
- Publish dataset `2.1.1` with a corrected manifest, a new quality report, and a changelog entry.
- Retrain, and mark the two old checkpoints as trained on defective data.

**Step 5: Prevent recurrence.**

- Add a hardware-change event that invalidates the active calibration and blocks logging with the stale ID.
- Add an automated reprojection-error gate at ingest, with a fail threshold.
- Add a per-robot, per-day drift monitor on forward-kinematics-versus-vision pose error.

Without recorded provenance, step 3 would be a guess, and the remediation would be to discard or distrust whole datasets. With lineage, the blast radius is exactly identified and the fix is targeted.

---

### Governance, Privacy, and Compliance Aspects

- **Consent and purpose:** record consent basis and allowed uses with the data. Propagate restrictions to derived datasets and mixtures through lineage.
- **Licensing:** track licenses of external datasets and the compatibility of combining them. Record them in the dataset version record.
- **Privacy transformations are provenance events:** face blurring, audio redaction, and region masking are versioned activities. Record the tool version and parameters, and keep redaction-quality audits (for example sampled manual review) as part of the quality report.
- **Right to erasure:** lineage turns "delete everything derived from this subject or site" into a graph traversal. Use tombstones in manifests, delete derived caches, and decide and document how trained models are handled. This is a legal and technical question to settle in advance, and applicable obligations vary by jurisdiction.
- **Access control and audit:** log who read, exported, or modified data. Use tamper-evident audit logs.
- **Ownership:** assign a data owner for each dataset family who is accountable for its quality thresholds, documentation, and remediation.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating cleaning as one-time | Quality regresses silently as hardware changes | Continuous monitoring and gates at every boundary |
| Dropping bad episodes without records | Hidden bias, unexplainable datasets | Quarantine with reason codes and per-reason counts |
| Fixing data in place | Lost history, irreproducible results | Immutable raw data, derived versions with lineage |
| Missing calibration validity windows | Stale calibration stamped on new data | Validity intervals and invalidation events |
| Not recording capture rules | Selection bias cannot be corrected | Store trigger name and inclusion probability |
| Relying on aggregate loss | Faults hidden inside averages | Slice metrics by robot, site, calibration, and time |
| Wall-clock-only timestamps | Misordering after clock jumps | Log monotonic and synchronized time, and record sync status |
| Unversioned labels and guidelines | Label drift undetected | Version labels, guidelines, and labelers |
| Provenance only in a database | Files become uninterpretable when separated | Embed key metadata in the container as well |
| Hashes without signatures | Integrity but no authenticity | Sign manifests and protect keys |
| Assuming valid means representative | Clean data that misses deployment conditions | Coverage analysis against a target distribution |
| Provenance without queryability | Lineage exists but cannot answer impact questions | Store as a graph with indexed traversal |
| Ignoring derived-cache staleness | Training on mismatched latents | Cache keys include encoder and preprocessing hashes |
| Unstated thresholds | Inconsistent decisions across teams | Version thresholds and apply them in CI |
| Unreviewed evaluation sets | Meaningless benchmarks | Separate, stricter lineage and review |

---

### Implementation Checklist

1. Define quality dimensions and measurable checks per data class, with documented thresholds and severities.
2. Add edge self-checks (clock sync, sensor health, calibration validity) and stamp the results on each segment.
3. Implement gated validation at ingest, standardization, curation, and training with a quarantine path and reason codes.
4. Measure effective action-observation latency and cross-sensor skew, and record them as metadata.
5. Embed provenance metadata in containers, and mirror it in a catalog.
6. Record episode-, dataset-, and model-level lineage, including code commit, container digest, parameter hashes, calibration IDs, labeler versions, and capture rules.
7. Use content hashes, Merkle roots, and signed manifests, and anchor audit logs.
8. Build a queryable lineage graph that supports impact analysis, root-cause analysis, and deletion propagation.
9. Attach a quality report and dataset card to every version, with CI gates on key metrics.
10. Monitor drift on data statistics and pipeline health, sliced by robot, site, and calibration.
11. Measure coverage and representativeness against a target deployment distribution.
12. Run periodic audits: label audits against a gold set, redaction audits, restore and reproduction drills.
13. Define ownership, escalation paths, and a remediation playbook for quality incidents.

---

**Conclusion**

Data quality determines whether a robot's recorded experience reflects physical reality, and provenance determines whether that claim can be verified, reproduced, and corrected. For world models, both are structural requirements, because the model treats every timing error, calibration fault, and labeling mistake as a feature of the world. Effective practice combines layered validation gates, statistical drift monitoring, explicit coverage analysis, immutable raw data, rich metadata captured at the source, content-addressed and signed artifacts, and a queryable lineage graph that connects raw logs to datasets and trained models. When a defect is discovered, lineage reduces the response from distrusting everything to repairing exactly what was affected.

**Related Topics**

- Dataset management and versioning (manifests, content addressing, reproducible splits)
- Logging policy and retention (event triggers, inclusion probabilities, tiered retention)
- Time synchronization, sensor fusion, and latency compensation
- Sensor calibration lifecycle and drift detection
- Annotation platforms, guideline management, and inter-annotator agreement
- Data drift, covariate shift, and out-of-distribution detection
- Selection bias correction and inverse-probability weighting for logged data
- Software supply-chain attestation for data pipelines (in-toto, SLSA)
- Privacy-preserving data processing and consent management
- Evaluation benchmark design and governance for robot learning
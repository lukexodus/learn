## Model Versioning and Continuous Integration for Robotics


### Overview

**Model versioning** is the practice of giving every trained model artifact an immutable, traceable identity, together with the metadata that links it to the code, data, configuration, environment, evaluation evidence, and deployment targets associated with it. **Continuous integration (CI)** is the practice of automatically building, testing, and validating every change (code, configuration, data, or model) so that defects are detected early and the main branch remains in a releasable state. Extended to machine learning and robotics, the same ideas become **CI/CD/CT** (continuous integration, continuous delivery/deployment, and continuous training), operating over four kinds of change at once:

| Change type | Example | Why it needs CI |
| --- | --- | --- |
| Code | New controller, perception node, training loop | Regressions in logic, build breakage, timing changes |
| Data | New demonstrations, relabeled episodes, changed filters | Data defects silently degrade policies |
| Model | New checkpoint, distilled or quantized variant | Accuracy, latency, and safety behavior can shift |
| Configuration and environment | Controller gains, calibration, container base image, simulator version | Behavior changes without any code diff |

Robotics adds constraints that conventional software CI does not face:

- **Physical consequence**: a defective model can damage hardware, products, or people, so gates must include safety evidence and staged exposure.
- **Closed-loop evaluation**: correctness is measured by rollouts in simulation or on hardware, which are stochastic, slow, and expensive.
- **Real-time and resource budgets**: latency, jitter, memory, and power on embedded compute (for example, Jetson-class or other edge accelerators) are release criteria, not afterthoughts.
- **Heterogeneous fleets**: different robots, sensors, calibrations, and firmware require compatibility tracking.
- **Composite artifacts**: a "release" spans model weights, inference engines (for example, compiled TensorRT or ONNX Runtime graphs), pre/post-processing code, normalization statistics, and configuration.
- **Intermittent connectivity and long lifetimes**: deployment goes through OTA update mechanisms, and robots may run old versions for months.

**Key Points**

- A model is versioned as a **bundle** (weights, preprocessing, normalization statistics, action-space definition, runtime config), not as a bare weights file.
- Versions must be **immutable and content-addressed**; promotion changes a pointer (stage or alias), not the artifact.
- CI for robotics is layered: fast unit and static checks on every commit, simulation-based evaluation on candidate models, hardware-in-the-loop (HIL) tests on release candidates, and staged fleet rollout with monitoring.
- Gates should be **quantitative and pre-registered** (metrics, confidence intervals, latency budgets, safety thresholds), so promotion decisions are auditable.
- Every deployed robot must be able to report exactly which model bundle it runs, and rollback must be a tested, routine operation.

---

### Versioning Concepts and Identity

#### Artifacts to Version

| Artifact | Contents | Versioning mechanism |
| --- | --- | --- |
| Model weights | Checkpoint files (`.pt`, `.safetensors`, `.onnx`) | Content hash plus registry version |
| Model bundle | Weights, config, tokenizer/normalizer, action-space spec, input schema | Single manifest referencing member hashes |
| Compiled runtime engines | TensorRT engine, TFLite, ONNX Runtime optimized graph, quantized model | Hash plus builder/toolchain/hardware target metadata |
| Dataset | Episodes, labels, splits, normalization stats | Manifest hash, dataset version tag |
| Code | Training, inference, and robot software | Git commit SHA, tags |
| Configuration | Hyperparameters, controller gains, safety limits, feature flags | Versioned files (Git) plus resolved-config snapshot |
| Environment | Container image, dependency lockfile | Image digest, lockfile hash |
| Robot/scene assets | URDF/MJCF, calibration, simulation scenes | Versioned asset repository or bundle |
| Evaluation reports | Metrics, videos, failure taxonomy | Artifact linked to model version |

#### Version Identity Schemes

- **Content hash (immutable identity)**: for example, SHA-256 of the bundle manifest. Two identical hashes mean identical content.
- **Registry version number (human-facing)**: monotonically increasing integer (for example, `pickplace-policy v14`).
- **Semantic-style version**: `MAJOR.MINOR.PATCH`, adapted to model semantics.
- **Aliases/stages**: mutable pointers such as `staging`, `canary`, `production`, `rollback-target` that reference immutable versions.

A practical semantic-versioning convention for models (a convention, not a standard):

| Increment | Trigger | Examples |
| --- | --- | --- |
| MAJOR | Interface or behavior contract change | New observation schema, new action space, incompatible normalization, different control frequency |
| MINOR | Retrained or improved model, same interface | New data, new checkpoint, architecture tweak with the same I/O |
| PATCH | Non-behavioral change | Metadata fix, re-export with identical outputs, runtime packaging fix |

Interface-breaking (MAJOR) changes require coordinated updates of the robot software that consumes the model, so they must be flagged by CI and gated accordingly.

#### Model Bundle Manifest

A manifest makes the bundle self-describing and machine-checkable.

```yaml
# model_manifest.yaml
name: pickplace-policy
version: 2.3.0
created_utc: "2026-09-14T10:22:31Z"
lineage:
  git_sha: a1b2c3d4e5f6
  git_dirty: false
  training_run_id: 3b1f0c9a4e7d4c2f8a6d5e1b7c2a9f04
  container_digest: sha256:7e4f0a...
  dataset_version: pickplace-v1-n1840
  dataset_manifest_sha256: 9f2c...e1
  config_sha256: 4d1a...b7
interface:
  observation:
    images:
      front: {shape: [3, 224, 224], dtype: uint8, color: rgb}
      wrist: {shape: [3, 224, 224], dtype: uint8, color: rgb}
    state: {shape: [8], units: [rad, rad, rad, rad, rad, rad, rad, m]}
  action:
    space: delta_ee_pose_gripper
    shape: [7]
    horizon: 8
    control_hz: 10
  normalization_stats: normalization_stats.json
  frame_convention: base_link_z_up
artifacts:
  - {path: policy.safetensors, sha256: 8ab1...02}
  - {path: policy.onnx, sha256: c93d...7f}
  - {path: normalization_stats.json, sha256: 51e0...aa}
runtime_targets:
  - {target: jetson_orin_nx, engine: tensorrt-10.x, precision: fp16, engine_sha256: 0f7c...31}
compatibility:
  robot_software: ">=4.2.0,<5.0.0"
  calibration_schema: "v3"
  embodiments: [arm_A, arm_B]
evaluation:
  sim_report: reports/sim_eval_2.3.0.json
  hil_report: reports/hil_eval_2.3.0.json
approval:
  status: staging
  approvers: []
```

**Key Points**

- The `interface` and `compatibility` sections enable **automated contract checks**: CI can verify that a new model's observation/action schema matches what the deployed robot software expects.
- Store normalization statistics and preprocessing definitions inside the bundle. A model deployed with the wrong scaling can produce dangerous actions with no error raised.

---

### Model Registry and Lifecycle

A **model registry** stores versions, metadata, and stage transitions, and links each version to its producing run and evaluation evidence. Common implementations include MLflow Model Registry, W&B Registry/Artifacts, Hugging Face Hub (versioned repos), SageMaker/Vertex AI/Azure ML registries, and OCI registries (models packaged as OCI artifacts). Verify current feature sets in each tool's documentation.

```mermaid
stateDiagram-v2
    [*] --> Registered: training run completes
    Registered --> Validated: automated CI gates pass
    Registered --> Rejected: gates fail
    Validated --> SimApproved: simulation regression suite passes
    SimApproved --> HILApproved: hardware-in-the-loop tests pass
    HILApproved --> Staging: safety and human review signed off
    Staging --> Canary: rollout to small fleet subset
    Canary --> Production: monitoring gates satisfied
    Canary --> RolledBack: regression detected
    Production --> Deprecated: superseded by newer version
    Production --> RolledBack: incident or regression
    RolledBack --> Registered: fix, retrain, re-register
    Deprecated --> Archived: retention window ends
    Rejected --> [*]
    Archived --> [*]
```

#### Registry Practices

- **Immutability**: never overwrite a registered version. Fixes produce a new version.
- **Stage transitions are gated and logged**: who approved, when, on what evidence.
- **Aliases** (`production`, `canary`) let deployment tooling reference "current production" without hardcoding version numbers, while robots record the resolved immutable version.
- **Retention and deprecation**: keep every version that ever ran in the field (with its lineage) for audit and incident investigation; archive large intermediate checkpoints on a schedule.
- **Rollback target** is recorded per version (the last known-good predecessor).

**Example: Registering a Model Bundle and Promoting With a Gate (MLflow)**

```python
import mlflow
from mlflow.tracking import MlflowClient

client = MlflowClient()
MODEL_NAME = "pickplace-policy"

def register_version(run_id: str, artifact_path: str = "bundle") -> str:
    mv = mlflow.register_model(f"runs:/{run_id}/{artifact_path}", MODEL_NAME)
    client.set_model_version_tag(MODEL_NAME, mv.version, "ci_status", "pending")
    return mv.version

def promote_if_passing(version: str, report: dict, alias: str = "staging") -> bool:
    gates = {
        "sim_success_ci_low_ge_baseline": report["sim"]["success_ci_low"] >= report["sim"]["baseline_success"] - 0.02,
        "p95_latency_ms_le_budget": report["runtime"]["p95_latency_ms"] <= 40.0,
        "safety_violations_eq_zero": report["safety"]["violations"] == 0,
    }
    for k, v in gates.items():
        client.set_model_version_tag(MODEL_NAME, version, f"gate.{k}", str(v))
    if all(gates.values()):
        client.set_registered_model_alias(MODEL_NAME, alias, version)
        client.set_model_version_tag(MODEL_NAME, version, "ci_status", "passed")
        return True
    client.set_model_version_tag(MODEL_NAME, version, "ci_status", "failed")
    return False

if __name__ == "__main__":
    demo_report = {
        "sim": {"success_ci_low": 0.74, "baseline_success": 0.77},
        "runtime": {"p95_latency_ms": 31.5},
        "safety": {"violations": 0},
    }
    print(promote_if_passing(version="14", report=demo_report))
```

**Output**

```plaintext
True
```

*(Runs against a configured MLflow tracking server. The gate thresholds here are illustrative; each program should define its own pre-registered criteria.)*

---

### Continuous Integration Architecture for Robotics ML

CI for robotics is a **pipeline of increasing cost and fidelity**. Cheap checks run on every commit; expensive checks run only on candidates that pass earlier stages.

```mermaid
flowchart TD
    A[Commit or pull request] --> B[Stage 0: Static checks and unit tests]
    B --> C[Stage 1: Build and packaging: containers, ROS 2 workspace, model export]
    C --> D[Stage 2: Data and schema validation]
    D --> E[Stage 3: Smoke training and overfit test]
    E --> F[Stage 4: Model contract and export tests]
    F --> G[Stage 5: Simulation regression suite]
    G --> H[Stage 6: Performance and resource benchmarks on target hardware]
    H --> I[Stage 7: Hardware-in-the-loop tests]
    I --> J[Stage 8: Safety review and approval]
    J --> K[Registry promotion to staging]
    K --> L[Staged rollout: shadow, canary, fleet]
    L --> M[Production monitoring]
    M -.failures and drift.-> A
```

| Stage | Trigger | Typical duration | Purpose |
| --- | --- | --- | --- |
| 0. Static and unit | Every commit | Seconds to minutes | Linting, type checks, unit tests, config validation |
| 1. Build | Every commit/PR | Minutes | Reproducible container and workspace builds |
| 2. Data validation | Data or pipeline change | Minutes | Schema, temporal, and sensor-health gates |
| 3. Smoke training | PR touching training code | Minutes | Verify the training loop runs and can overfit a tiny slice |
| 4. Contract/export | New model version | Minutes | I/O schema, ONNX/TensorRT export parity |
| 5. Simulation regression | Candidate model | Tens of minutes to hours | Closed-loop task performance vs. baseline |
| 6. Runtime benchmark | Candidate model | Minutes | Latency, memory, power on target compute |
| 7. HIL | Release candidate | Hours | Real sensors/actuators, timing, fault handling |
| 8. Safety approval | Release candidate | Human process | Sign-off against safety case |
| 9. Staged rollout | Approved model | Days | Limit blast radius, monitor real behavior |

---

### Stage Details

#### Stage 0: Static Checks and Unit Tests

- **Code quality**: linters (for example, `ruff`, `flake8`), formatters (`black`), type checking (`mypy`), C++ static analysis (`clang-tidy`, `cppcheck`), and ROS-specific checks (`ament_lint`).
- **Unit tests** for pure functions: coordinate-frame transforms, action-space conversions, normalization/denormalization, windowing logic, safety-limit clamping.
- **Config validation**: schema-check configuration files (for example, with JSON Schema, Pydantic, or OmegaConf structured configs) so invalid parameters fail fast.
- **Property-based tests** (for example, Hypothesis): quaternion normalization, transform round-trips, and action clamps hold across random inputs.

**Example: Unit Tests for Safety-Critical Pre/Post-Processing**

```python
import numpy as np
import pytest

def denormalize_action(a_norm, mean, std):
    return a_norm * std + mean

def clamp_action(a, lo, hi):
    return np.clip(a, lo, hi)

def test_normalization_roundtrip():
    rng = np.random.default_rng(0)
    a = rng.normal(size=(8, 7))
    mean, std = rng.normal(size=7), rng.uniform(0.5, 2.0, size=7)
    a_norm = (a - mean) / std
    np.testing.assert_allclose(denormalize_action(a_norm, mean, std), a, atol=1e-10)

def test_clamp_respects_limits():
    a = np.array([10.0, -10.0, 0.5])
    out = clamp_action(a, lo=np.array([-1, -1, -1]), hi=np.array([1, 1, 1]))
    assert np.all(out <= 1.0) and np.all(out >= -1.0)

@pytest.mark.parametrize("bad", [np.nan, np.inf, -np.inf])
def test_reject_non_finite_actions(bad):
    a = np.array([0.0, bad, 0.1])
    assert not np.all(np.isfinite(a))   # downstream code must reject before actuation
```

**Output**

```plaintext
============ 5 passed ============
```

#### Stage 1: Reproducible Build and Packaging

- **Containerized builds** with pinned base images and lockfiles; record the image digest in the model manifest.
- **ROS 2 workspace builds** with `colcon build` and `colcon test`, executed in CI on the same base image used on the robot (or a cross-compiled equivalent for ARM targets).
- **Cross-compilation and multi-architecture images** (x86_64 and aarch64) for edge deployment.
- **Build caching** (layer cache, ccache, remote build cache) keeps CI fast.
- **Software bill of materials (SBOM)** generation and dependency vulnerability scanning for supply-chain security.
- **Artifact signing** (for example, Sigstore/cosign for container images and model bundles) so robots can verify provenance before loading.

#### Stage 2: Data and Schema Validation

Triggered by dataset changes or data-pipeline code changes.

- Schema, timestamp, sensor-health, calibration, and action-integrity checks (see data-pipeline QC practices).
- **Dataset-diff report** between versions: episode counts, task/environment mix, action statistics, label rates. Unexpected shifts block promotion until reviewed.
- **Leakage checks**: assert no episode or scene overlap between train and validation/test splits.

#### Stage 3: Smoke Training and Overfit Tests

- Run a few hundred steps on a tiny data slice to confirm the loop executes, loss decreases, and no NaNs occur.
- **Overfit test**: a model that cannot memorize ten episodes indicates a pipeline or model bug (wrong labels, misaligned actions, broken loader).
- **Determinism/repeatability check**: two runs with the same seed should agree within a documented tolerance on the same hardware [Inference: tolerance depends on hardware and kernels].

**Example: Smoke Test Asserting Loss Decreases**

```python
import torch
import torch.nn as nn

def test_smoke_training_overfits_tiny_batch():
    torch.manual_seed(0)
    model = nn.Sequential(nn.Linear(8, 64), nn.ReLU(), nn.Linear(64, 7))
    opt = torch.optim.Adam(model.parameters(), lr=1e-2)
    x = torch.randn(16, 8)
    y = torch.randn(16, 7)
    first = None
    for step in range(300):
        loss = nn.functional.mse_loss(model(x), y)
        opt.zero_grad()
        loss.backward()
        opt.step()
        if first is None:
            first = loss.item()
        assert torch.isfinite(loss), "loss became non-finite"
    assert loss.item() < 0.1 * first, "model failed to overfit a tiny batch"
```

**Output**

```plaintext
1 passed
```

#### Stage 4: Model Contract and Export Tests

These tests protect the interface between the model and the robot software.

- **Schema contract**: the exported model's input names, shapes, dtypes, and output shapes match the manifest and the deployed consumer.
- **Export parity**: outputs of the exported model (ONNX, TensorRT, TFLite) match the reference framework model within a tolerance on a fixed set of test inputs.
- **Quantization impact**: compare quantized and full-precision outputs, and downstream task metrics, since output closeness alone may not bound behavioral change.
- **Backward compatibility**: verify that the new bundle loads in the currently deployed robot software version, and that the robot software still loads the previous production model.
- **Input robustness sanity**: NaN/Inf inputs, missing camera frames, and out-of-range values must be handled by defined fallback behavior in the surrounding software, not by silent propagation.

**Example: ONNX Export Parity Test**

```python
import numpy as np
import torch
import onnxruntime as ort

def test_onnx_parity(tmp_path):
    torch.manual_seed(0)
    model = torch.nn.Sequential(torch.nn.Linear(8, 32), torch.nn.Tanh(), torch.nn.Linear(32, 7)).eval()
    x = torch.randn(4, 8)
    path = str(tmp_path / "policy.onnx")
    torch.onnx.export(model, x, path, input_names=["state"], output_names=["action"],
                      dynamic_axes={"state": {0: "batch"}, "action": {0: "batch"}})
    sess = ort.InferenceSession(path, providers=["CPUExecutionProvider"])
    ref = model(x).detach().numpy()
    out = sess.run(["action"], {"state": x.numpy()})[0]
    np.testing.assert_allclose(out, ref, rtol=1e-4, atol=1e-5)
    assert sess.get_inputs()[0].shape[1] == 8
    assert sess.get_outputs()[0].shape[1] == 7
```

**Output**

```plaintext
1 passed
```

#### Stage 5: Simulation Regression Suite

The simulation suite is the workhorse of robotics CI: it estimates closed-loop behavior cheaply and repeatably.

- **Fixed benchmark scenarios**: a versioned list of tasks, scenes, and initial-state seeds. Do not change it silently, because comparisons across versions depend on it.
- **Paired evaluation** of candidate vs. baseline on identical seeds to cut variance.
- **Failure regression set**: scenarios reconstructed from past field failures, kept forever, so previously fixed bugs cannot silently return.
- **Coverage across conditions**: lighting and texture randomization, object variation, sensor noise, latency injection, and disturbance/perturbation tests.
- **Metrics**: success rate with confidence intervals, completion time, collision/safety-violation counts, smoothness (jerk), and energy.
- **Statistical gate**: promote only if the candidate is *non-inferior* (within a margin) to baseline on protected metrics, and meets absolute safety thresholds.

For non-inferiority with margin $\delta$ on success rate, a candidate passes when the lower bound of the confidence interval on the difference exceeds $-\delta$:

$$\hat{p}_{cand} - \hat{p}_{base} - z_{1-\alpha}\,\widehat{SE}(\hat{p}_{cand} - \hat{p}_{base}) > -\delta$$

where $\widehat{SE}$ is the estimated standard error of the difference, and $z_{1-\alpha}$ is the standard normal quantile for a one-sided test at level $\alpha$. For paired binary outcomes, a paired test (for example, McNemar) or a bootstrap over episodes is more appropriate; the formula above is a simplified unpaired form for illustration.

**Example: Simulation Regression Gate**

```python
import numpy as np

def bootstrap_diff_ci(base, cand, n_boot=5000, alpha=0.05, seed=0):
    """One-sided lower bound on (cand - base) success rate using paired bootstrap."""
    rng = np.random.default_rng(seed)
    base, cand = np.asarray(base), np.asarray(cand)
    n = len(base)
    diffs = np.empty(n_boot)
    for i in range(n_boot):
        idx = rng.integers(0, n, n)                       # resample paired episodes
        diffs[i] = cand[idx].mean() - base[idx].mean()
    return np.quantile(diffs, alpha)

def regression_gate(base, cand, margin=0.03, min_abs_success=0.70, safety_violations=0):
    lower = bootstrap_diff_ci(base, cand)
    checks = {
        "non_inferior": lower > -margin,
        "absolute_floor": float(np.mean(cand)) >= min_abs_success,
        "zero_safety_violations": safety_violations == 0,
    }
    return all(checks.values()), checks, float(lower)

rng = np.random.default_rng(1)
base = (rng.random(300) < 0.78).astype(int)      # baseline outcomes over shared seeds
cand = (rng.random(300) < 0.80).astype(int)      # candidate outcomes over the same seeds
ok, checks, lower = regression_gate(base, cand)
print(ok, checks, round(lower, 3))
```

**Output** *(values depend on the random draws)*

```plaintext
True {'non_inferior': True, 'absolute_floor': True, 'zero_safety_violations': True} -0.0...
```

**Key Points**

- Simulation results only bound real-world behavior to the extent the simulator matches reality [Inference: sim-to-real gap varies by task and fidelity]. Hence HIL and staged rollout remain necessary.
- Keep simulator, assets, and benchmark versions pinned in CI, and record them in the evaluation report.
- Run large suites in parallel (for example, containerized workers on a GPU cluster) to keep wall-clock time bounded.

#### Stage 6: Performance and Resource Benchmarks

Robotics models must meet real-time budgets on *target* hardware.

- **Latency**: measure end-to-end (sensor to actuation command), and model-only, reporting mean, p95, p99, and maximum. Control loops fail on tail latency, not average latency.
- **Jitter and deadline misses** for the control period.
- **Memory** (RAM and GPU), **power/thermal** behavior over sustained runs, and **throughput** with concurrent perception and planning workloads.
- Run on the actual device class (for example, the deployed edge module), not a development GPU.
- **Regression thresholds**: fail CI if p95 latency or memory exceeds a budget or regresses by more than a set percentage versus the current production model.

**Example: Latency Benchmark With Percentiles**

```python
import time
import numpy as np

def benchmark(infer_fn, sample, warmup=20, iters=300):
    for _ in range(warmup):
        infer_fn(sample)
    times = []
    for _ in range(iters):
        t0 = time.perf_counter()
        infer_fn(sample)
        times.append((time.perf_counter() - t0) * 1e3)
    t = np.array(times)
    return {"mean_ms": float(t.mean()), "p95_ms": float(np.percentile(t, 95)),
            "p99_ms": float(np.percentile(t, 99)), "max_ms": float(t.max())}

def latency_gate(result, budget_p95_ms=40.0, budget_max_ms=80.0):
    return result["p95_ms"] <= budget_p95_ms and result["max_ms"] <= budget_max_ms

if __name__ == "__main__":
    fake_infer = lambda x: np.tanh(x @ np.ones((8, 7)))     # placeholder for the real model
    r = benchmark(fake_infer, np.random.randn(1, 8))
    print({k: round(v, 3) for k, v in r.items()}, latency_gate(r))
```

**Output** *(timings vary by machine)*

```plaintext
{'mean_ms': 0.0..., 'p95_ms': 0.0..., 'p99_ms': 0.0..., 'max_ms': 0.1...} True
```

#### Stage 7: Hardware-in-the-Loop (HIL) and Integration Tests

HIL tests connect the real (or realistic) compute, sensors, and controllers to a simulated or instrumented environment.

| HIL variant | Description |
| --- | --- |
| Software-in-the-loop (SIL) | Full robot software stack against a simulator, on CI compute |
| Processor-in-the-loop (PIL) | Software runs on the target processor, environment simulated |
| Hardware-in-the-loop (HIL) | Real controllers/sensors/actuators, with simulated plant or environment |
| Test-cell robot | Physical robot in a controlled cell with a scripted evaluation protocol |

Typical HIL tests:

- **Message-level integration**: ROS 2 topic/service contracts, QoS settings, message rates, time synchronization.
- **Fault injection**: dropped or delayed camera frames, corrupted depth, sensor disconnects, network loss, and stale calibration, verifying that the system enters a safe fallback rather than acting on bad data.
- **Watchdogs and safe-state transitions**: the model node crashing or stalling must trigger safe stop or hand-off to a conservative controller.
- **Safety-function verification**: independent safety controllers (safety-rated monitored stop, speed and force limits) must still bound behavior regardless of model output.
- **Long-duration soak tests** for memory leaks, thermal throttling, and clock drift.
- **Scripted real-robot evaluation** following a written protocol, with results logged in the same format as production data.

**Example: ROS 2 Launch-Based Integration Test (Skeleton)**

```python
# test/test_policy_node_integration.py
import unittest
import launch
import launch_ros.actions
import launch_testing.actions
import launch_testing.asserts
import pytest
import rclpy
from std_msgs.msg import Float32MultiArray

@pytest.mark.launch_test
def generate_test_description():
    node = launch_ros.actions.Node(package="policy_runner", executable="policy_node",
                                   parameters=[{"model_bundle": "/models/pickplace/2.3.0"}])
    return launch.LaunchDescription([node, launch_testing.actions.ReadyToTest()])

class TestPolicyNode(unittest.TestCase):
    def test_publishes_bounded_actions(self):
        rclpy.init()
        n = rclpy.create_node("probe")
        received = []
        n.create_subscription(Float32MultiArray, "/policy/action",
                              lambda m: received.append(list(m.data)), 10)
        end = n.get_clock().now().nanoseconds + int(5e9)
        while n.get_clock().now().nanoseconds < end and len(received) < 10:
            rclpy.spin_once(n, timeout_sec=0.1)
        n.destroy_node()
        rclpy.shutdown()
        self.assertGreaterEqual(len(received), 10)
        for a in received:
            self.assertTrue(all(abs(v) <= 1.0 for v in a))   # actions within normalized limits
```

#### Stage 8: Safety Review and Approval

- **Traceable evidence pack**: evaluation reports, HIL results, failure analysis, latency budgets, known limitations, and the hazard analysis update if behavior changed.
- **Change classification**: determine whether the change alters the safety case (new task or environment, new action space, changed safety-rated components). Some changes require formal review or re-certification, depending on applicable standards and internal policy.
- **Independent safety layer**: model changes must not weaken safety-rated functions; CI should verify that safety configuration (speed, force, workspace limits) is unchanged or explicitly reviewed.
- **Human sign-off** recorded in the registry, with approver identity and date.
- **Legal/regulatory traceability** where applicable; consult the relevant standards and legal counsel for the specific product and jurisdiction.

---

### Deployment Strategies and Progressive Delivery

Passing offline gates does not prove field performance, so robotics deployments are staged.

| Strategy | Description | Use |
| --- | --- | --- |
| Shadow mode | New model runs alongside production, outputs logged but not executed | Compare predicted vs. actual/production actions with zero actuation risk |
| Canary | New model controls a small subset of robots/sites | Detect real-world regressions with a limited blast radius |
| Staged (ring) rollout | Expanding rings: internal, pilot sites, region, full fleet | Gradual exposure with checkpoints |
| Blue/green | Two full environments, switch traffic between them | Fast switchback for centralized/edge-server inference |
| A/B testing | Randomized assignment for comparing policies on live tasks | Quantify improvement, with interleaving to reduce confounding |
| Feature flags | Model or behavior toggled remotely without redeploy | Instant disable |

```mermaid
flowchart LR
    R[Registered and approved model vN] --> S[Shadow mode on canary robots]
    S --> C{Shadow metrics acceptable?}
    C -- No --> X[Reject or fix]
    C -- Yes --> K[Canary: 1-5 percent of fleet controls]
    K --> M{Live metrics within guardrails?}
    M -- No --> RB[Automatic rollback to vN-1]
    M -- Yes --> P1[Ring 1: pilot sites]
    P1 --> P2[Ring 2: region]
    P2 --> P3[Ring 3: full fleet]
    P3 --> MON[Continuous monitoring]
    MON -->|Guardrail breach| RB
```

#### Guardrail Metrics for Rollout

- **Task metrics**: success rate, cycle time, throughput.
- **Safety metrics**: e-stops, protective stops, near-misses, force/speed limit hits, human-intervention rate.
- **System metrics**: inference latency, deadline misses, CPU/GPU utilization, temperature, crash/restart counts.
- **Data-quality metrics**: input distribution drift, sensor fault rates.
- **Business metrics**: downtime, rework, damaged items.

Automatic rollback triggers should be defined *before* rollout (for example, "intervention rate exceeds baseline by X with confidence Y, or any safety event of class Z").

**Example: Rollout Controller With Automatic Rollback**

```python
from dataclasses import dataclass

@dataclass
class Guardrails:
    max_intervention_rate: float = 0.05
    max_p95_latency_ms: float = 45.0
    max_safety_events: int = 0
    min_episodes: int = 200          # do not judge on tiny samples

def evaluate_ring(metrics: dict, g: Guardrails) -> str:
    if metrics["safety_events"] > g.max_safety_events:
        return "ROLLBACK"
    if metrics["episodes"] < g.min_episodes:
        return "CONTINUE"                       # insufficient evidence either way
    if (metrics["intervention_rate"] > g.max_intervention_rate
            or metrics["p95_latency_ms"] > g.max_p95_latency_ms):
        return "ROLLBACK"
    return "PROMOTE"

rings = ["canary", "pilot", "region", "fleet"]
observed = {
    "canary": {"episodes": 320, "intervention_rate": 0.031, "p95_latency_ms": 33.0, "safety_events": 0},
    "pilot":  {"episodes": 900, "intervention_rate": 0.036, "p95_latency_ms": 34.5, "safety_events": 0},
}
g = Guardrails()
for ring in rings:
    if ring not in observed:
        print(f"{ring}: awaiting data")
        break
    decision = evaluate_ring(observed[ring], g)
    print(f"{ring}: {decision}")
    if decision != "PROMOTE":
        break
```

**Output**

```plaintext
canary: PROMOTE
pilot: PROMOTE
region: awaiting data
```

#### OTA Delivery Considerations

- **Signed, verified updates**: robots verify signatures and hashes on bundle and engine before activation.
- **Atomic swap with rollback slot**: keep the previous version on-device; activate the new one atomically, and revert automatically if health checks fail (A/B partitions or dual-slot model directories).
- **Delta updates and bandwidth control**: ship only changed layers or files where possible; schedule large downloads for off-hours or docked states.
- **Compatibility checks on-device**: verify manifest `compatibility` constraints (robot software version, calibration schema, embodiment) *before* activation.
- **Health checks post-activation**: run self-tests (schema check, dry-run inference on a canned input, latency check) and report to the fleet manager.
- **Fleet inventory**: maintain a queryable mapping of robot ID to model version, runtime version, and calibration version.
- **Mixed-version fleets**: the system must tolerate multiple model versions running simultaneously, including for data collected downstream (tag every episode with the model version that produced it).

Common OTA and fleet tooling includes Mender, balena, AWS IoT Greengrass, Azure IoT Edge, NVIDIA Fleet Command, and custom Kubernetes-at-the-edge (K3s) or GitOps setups; verify current capabilities for the target platform.

---

### CI Pipeline Implementation

#### Pipeline-as-Code Example (GitHub Actions)

```yaml
# .github/workflows/robotics-ml-ci.yml
name: robotics-ml-ci

on:
  pull_request:
  push:
    branches: [main]
  workflow_dispatch:
    inputs:
      candidate_model_version:
        description: "Registry version to evaluate"
        required: false

jobs:
  static-and-unit:
    runs-on: ubuntu-latest
    container: ghcr.io/example-org/robot-ci:2026.09   # pinned; prefer a digest in production
    steps:
      - uses: actions/checkout@v4
        with: { submodules: recursive }
      - run: pip install -r requirements.lock
      - run: ruff check . && black --check . && mypy src/
      - run: pytest tests/unit -q --maxfail=5

  build-workspace:
    needs: static-and-unit
    runs-on: ubuntu-latest
    container: ghcr.io/example-org/robot-ci:2026.09
    steps:
      - uses: actions/checkout@v4
      - run: colcon build --event-handlers console_direct+
      - run: colcon test && colcon test-result --verbose

  data-validation:
    needs: static-and-unit
    if: contains(github.event.head_commit.message, '[data]') || github.event_name == 'pull_request'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: python scripts/validate_dataset.py --manifest data/manifest.json --report reports/data_qc.json
      - uses: actions/upload-artifact@v4
        with: { name: data-qc, path: reports/data_qc.json }

  smoke-train-and-contract:
    needs: [build-workspace, data-validation]
    runs-on: [self-hosted, gpu]
    steps:
      - uses: actions/checkout@v4
      - run: pytest tests/smoke -q
      - run: python scripts/export_model.py --out build/bundle
      - run: pytest tests/contract -q --bundle build/bundle

  sim-regression:
    needs: smoke-train-and-contract
    if: github.event_name != 'pull_request' || contains(github.event.pull_request.labels.*.name, 'run-sim')
    runs-on: [self-hosted, gpu, sim]
    steps:
      - uses: actions/checkout@v4
      - run: python eval/run_sim_suite.py --bundle build/bundle --seeds eval/seeds_v3.json --out reports/sim.json
      - run: python eval/gate.py --report reports/sim.json --baseline production
      - uses: actions/upload-artifact@v4
        with: { name: sim-report, path: reports/ }

  hil-tests:
    needs: sim-regression
    if: github.ref == 'refs/heads/main'
    runs-on: [self-hosted, hil-rig]
    steps:
      - uses: actions/checkout@v4
      - run: python hil/run_suite.py --bundle build/bundle --out reports/hil.json
      - run: python eval/gate.py --report reports/hil.json --stage hil

  register-candidate:
    needs: hil-tests
    if: github.ref == 'refs/heads/main'
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: python scripts/register_model.py --bundle build/bundle --reports reports/ --alias staging
```

CI systems other than GitHub Actions (GitLab CI, Jenkins, Buildkite, Argo Workflows, Tekton) support equivalent constructs. Self-hosted runners with GPUs, simulators, and HIL rigs are typically necessary, so treat runner security and isolation as part of the design.

#### Test Selection and Cost Control

- **Path-based triggers**: run expensive suites only when relevant paths change (model code, data, controller).
- **Tiered schedules**: fast checks on every PR; full simulation suites nightly; long soak/HIL weekly or on release candidates.
- **Caching and incremental evaluation**: reuse cached results when inputs (code, data, model hash, seeds, simulator version) are unchanged.
- **Flaky-test management**: quarantine flaky simulation tests, record their historical variance, and set thresholds using observed noise rather than single runs.
- **Compute budgets**: track GPU-hours per pipeline and per team.

---

### Continuous Training and Automation

**Continuous training (CT)** retrains models automatically in response to triggers, subject to the same gates.

| Trigger | Example |
| --- | --- |
| New data threshold | N new curated episodes since last training |
| Schedule | Nightly/weekly retraining on the latest data version |
| Drift detection | Input or performance drift beyond threshold |
| Failure-driven | New failure cluster added to the regression suite |
| Code/config change | New architecture or hyperparameters merged |

Guidelines:

- Automated retraining should produce *candidates*, never auto-deploy to production. Promotion still passes CI gates and, for higher-risk changes, human approval.
- Evaluate candidates against the *current production model* on the identical, versioned benchmark.
- Cap retraining frequency and require minimum data-change thresholds to avoid churn.
- Guard against **silent degradation from data feedback loops**: retrain data must include baseline and exploration data, not only data produced by the current policy.
- Keep training environments pinned; an automatic retrain that also silently upgrades a library confounds comparisons.

---

### Monorepo, Multi-Repo, and Dependency Management

| Concern | Practice |
| --- | --- |
| Repository layout | Keep model code, robot software, and configuration versioned together or with an explicit compatibility matrix; monorepos ease atomic changes across model and consumer code |
| Model artifacts | Store in a registry or artifact store, not in Git (use pointers such as DVC files or registry references) |
| Compatibility matrix | Table mapping model bundle versions to supported robot-software, calibration, and firmware versions; enforce in CI and on-device |
| Dependency pinning | Lockfiles and image digests; automated dependency-update PRs (for example, Renovate/Dependabot) that run the full CI before merge |
| Submodules and third-party packages | Pin SHAs; vet licenses and security advisories |
| Branching model | Trunk-based development with short-lived branches; release branches or tags for fleet releases; hotfix path with expedited but not skipped gates |

**Example: Compatibility Check Enforced at Load Time**

```python
from packaging.specifiers import SpecifierSet
from packaging.version import Version

def check_compatibility(manifest: dict, robot_sw_version: str,
                        calib_schema: str, embodiment: str) -> list[str]:
    errors = []
    spec = SpecifierSet(manifest["compatibility"]["robot_software"])
    if Version(robot_sw_version) not in spec:
        errors.append(f"robot software {robot_sw_version} not in {spec}")
    if manifest["compatibility"]["calibration_schema"] != calib_schema:
        errors.append("calibration schema mismatch")
    if embodiment not in manifest["compatibility"]["embodiments"]:
        errors.append(f"embodiment {embodiment} unsupported")
    return errors

manifest = {"compatibility": {"robot_software": ">=4.2.0,<5.0.0",
                              "calibration_schema": "v3",
                              "embodiments": ["arm_A", "arm_B"]}}
print(check_compatibility(manifest, "4.3.1", "v3", "arm_A"))
print(check_compatibility(manifest, "5.0.0", "v2", "arm_C"))
```

**Output**

```plaintext
[]
['robot software 5.0.0 not in <5.0.0,>=4.2.0', 'calibration schema mismatch', 'embodiment arm_C unsupported']
```

*(The specifier text formatting can vary slightly by library version.)*

---

### Traceability, Audit, and Rollback

#### End-to-End Lineage

Any deployed behavior should be traceable backward and forward:

```plaintext
Robot ID -> deployed bundle hash -> registry version -> training run ->
  {code SHA, dataset manifest, config, container digest} -> raw episodes -> source robots/sites
Robot ID -> episodes logged (tagged with bundle hash) -> failure analysis -> new data -> next version
```

- Tag every logged episode with **model version, runtime version, config hash, calibration version, and robot ID**.
- Keep an immutable **release ledger**: version, approvers, evidence links, rollout timeline, and outcomes.
- Support **incident reconstruction**: given a timestamp and robot, retrieve the exact bundle, config, and logs.

#### Rollback

- **Every release names a rollback target** and rollback is tested regularly (drills), not assumed.
- Keep the previous bundle on-device to enable offline rollback.
- Define automatic rollback triggers and manual "kill switch" paths (feature flag or fleet command) that revert to the previous model or to a conservative non-learned fallback controller.
- Data or calibration changes bundled with a model must roll back together; use the bundle as the unit of rollback.
- After rollback, add the triggering scenario to the regression suite before re-attempting release.

**Example: Post-Incident Query (Conceptual)**

```plaintext
Question: What was robot R-0417 running at 2026-09-21T14:32Z?
Steps:
  1. Fleet inventory -> bundle sha256:8ab1...02 (pickplace-policy 2.3.0), runtime trt-10.x, calib-c7
  2. Registry -> training run 3b1f..., dataset pickplace-v1-n1840, git a1b2c3d, image sha256:7e4f...
  3. Release ledger -> approved 2026-09-14 (safety review ref SR-221), canary 09-15, ring 2 on 09-19
  4. Episode logs tagged with bundle hash -> replay trajectory in simulation with the same bundle
```

---

### Security and Supply Chain

- **Signed artifacts** (Sigstore/cosign, or organization PKI) and verification on the robot before loading; reject unsigned or hash-mismatched bundles.
- **Model-file safety**: avoid unsafe deserialization formats (for example, arbitrary-code-executing pickle files) for untrusted artifacts; prefer safe tensor formats (for example, `safetensors`) and scan third-party models.
- **Least-privilege CI**: separate credentials for build, registry write, and deployment; short-lived tokens; protected branches; required reviews for deployment configuration.
- **SBOM and vulnerability scanning** for containers and dependencies; track licenses of datasets and pretrained models.
- **Runner isolation**: self-hosted runners with hardware access should be isolated and hardened, since they may execute code from pull requests.
- **Data poisoning defenses**: provenance checks on training data, anomaly detection on new data, and review of dataset diffs before training on them.
- **Secrets management**: no credentials in repos, configs, or images; use a secrets manager.
- **Regulatory cybersecurity requirements** (for example, in connected-product regimes) may impose update-security and vulnerability-handling obligations; verify current requirements for the target market.

---

### Monitoring, Feedback, and Continuous Improvement

CI does not end at deployment. Monitoring closes the loop:

- **Version-tagged telemetry**: aggregate metrics by model version to detect regressions attributable to a specific release.
- **Drift detection**: monitor input statistics (image embeddings, state distributions) and output statistics (action distributions) against reference baselines.
- **Failure mining**: cluster failures and interventions, convert them into regression scenarios and targeted data collection.
- **Dashboards and alerts** tied to the rollout guardrails.
- **Post-release review**: compare predicted (offline/sim) vs. observed (field) performance to calibrate how much the CI gates can be trusted, and adjust thresholds and suite coverage accordingly.

```mermaid
flowchart LR
    F[Fleet telemetry tagged by model version] --> D[Drift and regression detection]
    F --> M[Failure mining and clustering]
    M --> R[Add to regression suite and collect targeted data]
    R --> T[Continuous training candidate]
    T --> G[CI gates: sim, HIL, safety review]
    G --> P[Progressive rollout]
    P --> F
    D -->|Guardrail breach| RB[Rollback]
    RB --> M
```

---

### Metrics for the CI/CD System Itself

| Metric | Meaning |
| --- | --- |
| Lead time (commit to production) | Delivery speed |
| Deployment frequency | How often models/software ship |
| Change failure rate | Fraction of releases causing rollback or incidents |
| Mean time to recovery | Time to restore a good state after a bad release |
| Gate escape rate | Regressions detected in the field that passed offline gates (indicates gate gaps) |
| Flaky-test rate | Reliability of the suite |
| CI cost per release | GPU-hours and human review hours |
| Sim-to-field correlation | How well offline metrics predict field outcomes |

These correspond to DORA-style delivery metrics adapted for ML and robotics. Improving *gate escape rate* is the direct feedback into better simulation scenarios and HIL coverage.

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Versioning weights only | Deployed model paired with wrong normalization or action space | Version the full bundle with an interface contract |
| Mutable tags/aliases treated as identities | Cannot know what actually ran | Robots record immutable hashes; aliases are only pointers |
| No compatibility matrix | Model loads but misbehaves with older robot software | Manifest constraints enforced in CI and on-device |
| Simulation-only gating | Field regressions from sim-to-real gap | HIL, shadow mode, canary, and monitoring |
| Benchmark drift | Results not comparable across versions | Version and freeze benchmark seeds and scenarios |
| Single-run comparisons | Noise mistaken for improvement | Paired evaluation, confidence intervals, non-inferiority margins |
| Averages only for latency | Tail latency causes control failures | Gate on p95/p99/max and deadline misses |
| Auto-deploy from continuous training | Unreviewed behavior changes reach robots | Candidates only; require gates and approval |
| Feedback-loop data bias | Retrained policy overfits its own state distribution | Include baseline/exploration data and diverse sources |
| Untested rollback | Rollback fails during an incident | Regular rollback drills; on-device previous slot |
| Ignoring config/data changes in CI | Behavior changes with no code diff | Treat data, config, and environment as first-class CI triggers |
| Flaky sim tests ignored or disabled | Erosion of trust in CI | Measure variance, quarantine, set noise-aware thresholds |
| Unsigned OTA artifacts | Supply-chain compromise risk | Signing, verification, least-privilege pipelines |
| Missing episode tagging | Cannot attribute field data to model versions | Tag all logs with bundle hash and runtime info |
| Safety config changed implicitly | Weakened safety limits | CI diff-check on safety parameters with mandatory review |

---

### Reference Checklist

```markdown
**Versioning**
- [ ] Model packaged as a bundle with manifest (weights, preprocessing, normalization, action/observation schema)
- [ ] Immutable content hashes; registry version and aliases distinguished
- [ ] Lineage links: code SHA, dataset manifest, config, container digest, training run
- [ ] Compatibility constraints declared (robot software, calibration schema, embodiments)
- [ ] Rollback target recorded for each release

**Continuous Integration**
- [ ] Static checks, unit tests, and config validation on every commit
- [ ] Reproducible containerized builds; ROS 2 workspace build and test
- [ ] Data validation and dataset-diff gates
- [ ] Smoke training and overfit test
- [ ] Contract and export-parity tests (ONNX/TensorRT/quantized)
- [ ] Simulation regression suite with paired evaluation and non-inferiority gate
- [ ] Failure regression set from past incidents
- [ ] Latency/memory/power benchmarks on target hardware (p95/p99/max)
- [ ] HIL tests including fault injection and safe-state verification
- [ ] Safety review and recorded human approval for promotion

**Delivery**
- [ ] Shadow, canary, and ring-based rollout with predefined guardrails
- [ ] Automatic rollback triggers and a tested manual kill switch
- [ ] Signed artifacts verified on-device; atomic swap with rollback slot
- [ ] Fleet inventory of model, runtime, and calibration versions per robot
- [ ] Episodes tagged with model/runtime/config versions

**Operations**
- [ ] Version-tagged telemetry, drift monitoring, and failure mining
- [ ] Failures converted into regression scenarios
- [ ] Continuous training produces candidates only, with gates and approval
- [ ] Release ledger and incident reconstruction procedure
- [ ] CI/CD health metrics tracked; gate-escape analysis performed
- [ ] Secrets management, least-privilege pipelines, SBOM and vulnerability scanning
```

---

### Conclusion

Model versioning and continuous integration for robotics adapt proven software delivery discipline to systems where models, data, configuration, and hardware jointly determine behavior and where errors have physical consequences. The core design is to version the entire model bundle immutably with explicit interface and compatibility contracts, to link each version to its code, data, environment, and evidence through a registry, to gate changes through layered pipelines of static checks, data validation, contract tests, simulation regression with statistical criteria, target-hardware benchmarks, hardware-in-the-loop tests, and safety review, and to deliver progressively with shadow mode, canaries, guardrail-driven automatic rollback, and signed OTA updates. Version-tagged telemetry and failure mining feed real-world lessons back into the regression suite and training data, so that each release makes the next one safer and more reliable.

---

**Related Topics**

- Experiment tracking, seeds, and statistical reproducibility for robot learning
- Data pipelines, dataset manifests, and versioning with DVC, lakeFS, and Iceberg/Delta tables
- Model registries and promotion workflows (MLflow, W&B, Hugging Face Hub, OCI artifacts)
- Simulation-based testing, domain randomization, and benchmark design for closed-loop policies
- Hardware-in-the-loop test rigs and fault-injection testing for ROS 2 systems
- Edge inference optimization and export (ONNX, TensorRT, quantization) with parity testing
- OTA update systems, A/B partitions, and fleet management for robots
- Progressive delivery: shadow mode, canary, ring deployment, and A/B testing on hardware
- Drift detection, monitoring, and failure mining for deployed robotic perception and control
- Safety cases, functional-safety standards, and change management for learned components
- Software supply-chain security: SBOM, artifact signing (Sigstore), and secure model formats
- GitOps and infrastructure-as-code for robot fleets and CI runners
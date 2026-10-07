## Experiment Tracking and Reproducibility


### Overview

**Experiment tracking** is the systematic recording of everything that defines and results from a training or evaluation run: code version, data version, hyperparameters, environment, random seeds, hardware, metrics, artifacts (checkpoints, videos, plots), and the decisions made from them. **Reproducibility** is the ability to re-obtain equivalent results from the same recorded inputs. In practice, it comes in graded forms:

| Level | Definition | Typical goal |
| --- | --- | --- |
| Repeatability | Same team, same setup, same code and data produce the same result | Debugging and regression testing |
| Reproducibility | Different team or machine, same specification produces statistically consistent results | Collaboration, audits, handover |
| Replicability | Independent implementation or new data confirms the finding | Scientific validity of a claim |
| Bitwise determinism | Identical outputs down to the last bit | Rarely required; costly and often impossible on GPUs |

For robotics AI, tracking and reproducibility are harder than in static-dataset ML for several reasons:

- **Closed-loop evaluation**: policies are judged by rollouts in simulation or on hardware, where small perturbations compound over time and metrics are high-variance.
- **Physical nondeterminism**: real robots vary with wear, temperature, calibration drift, lighting, and object placement, so "same setup" is never exactly the same.
- **Simulator nondeterminism**: physics engines, parallel GPU simulation, and floating-point ordering can introduce run-to-run divergence.
- **Heterogeneous artifacts**: data includes video, point clouds, calibration, URDF and scene files, and controller configuration, in addition to model weights.
- **Long-lived systems**: fleets run many model versions, and incident investigation may require reconstructing exactly what a robot was running months earlier.
- **Safety and regulatory traceability**: models influencing physical behavior often need an auditable lineage from data to deployed binary.

**Key Points**

- Track *inputs* (code, data, config, environment, seeds), *process* (hardware, timing, logs), and *outputs* (metrics, artifacts, evaluation reports).
- Perfect determinism is usually unattainable and unnecessary; aim for **statistical reproducibility** with documented variance across seeds.
- A run is reproducible only if its data version is pinned, so experiment tracking must be integrated with dataset versioning and a model registry.
- Automate capture. Manual notes drift, and undisclosed differences between runs are a major source of irreproducible claims.

---

### The Reproducibility Stack

A reproducible run depends on five layers, each of which must be captured.

```mermaid
flowchart TD
    A[Run specification] --> B[Code layer: git commit, diff, dependencies]
    A --> C[Data layer: dataset version, manifest hash, normalization stats]
    A --> D[Config layer: hyperparameters, seeds, model and sim config]
    A --> E[Environment layer: container image, drivers, CUDA, hardware]
    A --> F[Robot and scene layer: URDF, calibration, simulator assets, firmware]
    B --> G[Experiment record]
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H[Metrics and artifacts]
    G --> I[Model registry entry]
    I --> J[Deployment and monitoring]
    J -.lineage query.-> G
```

| Layer | What to capture | Common mechanism |
| --- | --- | --- |
| Code | Git commit SHA, branch, dirty-tree diff, submodule SHAs | Auto-logged by tracker; enforce clean-tree or store patch |
| Dependencies | Lockfile or resolved package list, Python version | `pip freeze`, `uv.lock`, `poetry.lock`, conda-lock, container digest |
| Data | Dataset version ID, manifest hash, split definition, normalization statistics, label version | DVC, lakeFS, Delta/Iceberg tables, Hugging Face Hub revision |
| Configuration | Full resolved config (after overrides), seeds | Hydra/OmegaConf, dataclass configs, YAML snapshots |
| Environment | Container image digest, OS, GPU model, driver, CUDA/cuDNN, library versions | Docker/OCI digest, environment capture script |
| Robot / scene | URDF/MJCF version, sensor calibration version, simulator version and assets, firmware and controller gains | Versioned asset repository, calibration IDs stored per episode |
| Outputs | Metrics time series, checkpoints, evaluation videos, rollouts, plots, logs | Tracker artifact store, object storage |

---

### Experiment Tracking: Data Model

Most tracking systems share a common conceptual model:

- **Project**: a collection of related experiments (for example, "pick-place-policy").
- **Experiment / Group**: a logical question or comparison (for example, "image-encoder ablation").
- **Run**: one execution with a unique ID, holding parameters, metrics, tags, and artifacts.
- **Parameters**: immutable inputs (hyperparameters, config, seed).
- **Metrics**: time series (per step or epoch) and summary values.
- **Artifacts**: versioned files (checkpoints, datasets, evaluation outputs) with lineage links between runs.
- **Tags and notes**: searchable labels (for example, `baseline`, `sim`, `real-robot`, `reviewed`).
- **Model registry**: named model versions with stage/status (for example, `staging`, `production`) and links back to the producing run.

```mermaid
erDiagram
    PROJECT ||--o{ EXPERIMENT : contains
    EXPERIMENT ||--o{ RUN : groups
    RUN ||--o{ PARAM : has
    RUN ||--o{ METRIC : logs
    RUN ||--o{ ARTIFACT : produces
    RUN }o--|| DATASET_VERSION : trained_on
    RUN }o--|| CODE_VERSION : executed_at
    RUN }o--|| ENVIRONMENT : ran_in
    ARTIFACT ||--o| MODEL_VERSION : registered_as
    MODEL_VERSION ||--o{ EVALUATION : evaluated_by
    MODEL_VERSION ||--o{ DEPLOYMENT : deployed_as
```

---

### What to Track for Robot Learning

#### Training Runs

- Algorithm and architecture identifiers (policy class, backbone, action head, horizon lengths).
- Full hyperparameters: learning rate schedule, batch size, optimizer, weight decay, augmentations, loss weights, EMA settings, gradient clipping.
- Data recipe: dataset version, source mixture weights, filters, splits, action space and normalization statistics.
- Seeds: global seed and component seeds (data shuffle, initialization, augmentation, simulator).
- Compute: GPU type and count, precision (fp32/bf16/fp16), distributed strategy, wall-clock time, throughput.
- Training curves: losses, gradient norms, learning rate, validation metrics, and data-loading timing.
- Checkpoints with step numbers and the metric used for selection.

#### Evaluation Runs

Evaluation for robotics is a first-class tracked activity, not an afterthought.

- Evaluation protocol: task list, number of episodes, initial-state distribution, scene randomization, success criterion, timeout, and episode seeds.
- Metrics: success rate with confidence intervals, task completion time, path length, collision or safety-violation counts, intervention rate, energy, smoothness (jerk).
- Rollout artifacts: videos, trajectories, failure-mode labels, and sensor logs for failed episodes.
- Simulator or robot identity: simulator version and physics parameters, or robot serial number, calibration version, firmware, and site/lab.
- Comparison targets: baseline model ID, and the paired evaluation protocol used for both.

#### Reinforcement Learning Specifics

- Environment ID and version, reward function version, observation and action space definitions, number of parallel environments, and simulation timestep.
- Episode return distributions, success rate over training, and policy-entropy or exploration statistics.
- Replay buffer composition and any curriculum schedule.

#### Deployment and Field Runs

- Model version and artifact hash running on each robot, runtime and inference-engine version (for example, TensorRT engine build), quantization settings, and latency measurements.
- Configuration overrides pushed to the fleet and rollout stage.

---

### Sources of Nondeterminism

| Source | Mechanism | Mitigation |
| --- | --- | --- |
| Random initialization and shuffling | Different seeds yield different weights and data order | Fix and record seeds; run multiple seeds |
| Data-loading order and multi-worker races | Worker scheduling changes batch composition | Seeded samplers and worker init functions; deterministic shard order |
| GPU kernel nondeterminism | Atomic operations, non-associative floating-point reductions, autotuned algorithms | Deterministic-mode flags (with performance cost); accept small variance |
| Mixed precision and hardware differences | Different GPUs/drivers produce different rounding | Record hardware and precision; compare within tolerance |
| Distributed training | Reduction order and gradient accumulation vary with world size | Record world size and strategy; keep global batch size consistent |
| Augmentation randomness | Random crops, jitter, noise | Seed augmentation RNGs; log augmentation config |
| Simulator physics | Solver iteration ordering, GPU parallel simulation, contact resolution | Fix simulator seed and timestep; record engine version; expect divergence over long horizons |
| Environment/scene randomization | Domain randomization draws | Seed and log episode initial states; store the randomization parameters |
| Library and driver updates | Behavior changes across versions | Pin versions and use container digests |
| Wall-clock dependence | Time-based logic, asynchronous processes | Avoid wall-clock in logic; log timing |
| Real-world variation | Lighting, object placement, wear, human operator variability | Randomize and record; use repeated trials and statistical tests |

**Example: Seeding Utility for Python, NumPy, and PyTorch**

```python
import os
import random
import numpy as np
import torch

def seed_everything(seed: int, deterministic: bool = False) -> None:
    """Seed common RNGs. Full determinism may reduce performance and is not
    guaranteed across hardware, drivers, or library versions."""
    random.seed(seed)
    np.random.seed(seed)
    torch.manual_seed(seed)
    torch.cuda.manual_seed_all(seed)
    os.environ["PYTHONHASHSEED"] = str(seed)
    if deterministic:
        # Required by some CUDA ops when deterministic algorithms are enabled.
        os.environ.setdefault("CUBLAS_WORKSPACE_CONFIG", ":4096:8")
        torch.backends.cudnn.benchmark = False
        torch.backends.cudnn.deterministic = True
        torch.use_deterministic_algorithms(True, warn_only=True)

def seed_worker(worker_id: int) -> None:
    """Deterministic per-worker seeding for DataLoader."""
    worker_seed = torch.initial_seed() % 2**32
    np.random.seed(worker_seed)
    random.seed(worker_seed)

def make_loader(dataset, batch_size, seed):
    g = torch.Generator()
    g.manual_seed(seed)
    return torch.utils.data.DataLoader(
        dataset, batch_size=batch_size, shuffle=True, num_workers=4,
        worker_init_fn=seed_worker, generator=g,
    )

if __name__ == "__main__":
    seed_everything(42, deterministic=True)
    a = torch.rand(3)
    seed_everything(42, deterministic=True)
    b = torch.rand(3)
    print(bool(torch.equal(a, b)))
```

**Output**

```plaintext
True
```

**Key Points**

- Seeding gives repeatability on the *same* hardware and software stack. Cross-hardware bitwise equality is generally not guaranteed [Inference: behavior varies by GPU architecture, driver, and library version].
- Deterministic modes can slow training and some operations lack deterministic implementations; `warn_only=True` surfaces these rather than failing.

---

### Statistical Reproducibility for Robotics

Because closed-loop metrics are noisy, a single run is weak evidence. Robust practice includes multiple seeds, adequate evaluation episodes, and uncertainty estimates.

#### Success Rate Confidence Intervals

For $n$ evaluation episodes with $k$ successes, the empirical success rate is $\hat{p} = k/n$. The **Wilson score interval** is better behaved than the normal approximation at small $n$ or extreme $\hat{p}$:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

where $z$ is the standard normal quantile (for example, $z \approx 1.96$ for 95% confidence).

**Example: Wilson Interval and Two-Policy Comparison**

```python
import math
import numpy as np

def wilson_interval(k: int, n: int, z: float = 1.96):
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (center - half, center + half)

def bootstrap_diff(success_a, success_b, n_boot=10_000, seed=0):
    """Bootstrap CI for difference in success rate (B - A) over binary outcomes."""
    rng = np.random.default_rng(seed)
    a, b = np.asarray(success_a), np.asarray(success_b)
    diffs = []
    for _ in range(n_boot):
        diffs.append(rng.choice(b, len(b)).mean() - rng.choice(a, len(a)).mean())
    return np.percentile(diffs, [2.5, 97.5])

print([round(x, 3) for x in wilson_interval(k=38, n=50)])

a = np.array([1] * 30 + [0] * 20)   # baseline: 60% over 50 episodes
b = np.array([1] * 38 + [0] * 12)   # candidate: 76% over 50 episodes
lo, hi = bootstrap_diff(a, b)
print(f"diff 95% CI: [{lo:.2f}, {hi:.2f}]")
```

**Output** *(bootstrap values vary slightly with seed and sample)*

```plaintext
[0.626, 0.857]
diff 95% CI: [-0.02, 0.34]
```

In this illustration, a 16-point difference over 50 episodes each has a confidence interval that includes zero, so the evidence for improvement is inconclusive. This is exactly the kind of conclusion that recorded evaluation counts and intervals make explicit.

#### Multi-Seed Reporting

- Train with several seeds (commonly 3 to 10, depending on cost and variance) and report mean and spread (standard deviation, standard error, or bootstrap intervals).
- Use **paired evaluation** (same initial states and episode seeds for both policies) to reduce comparison variance.
- For heavy-tailed metrics (returns, completion time), report medians and interquartile ranges, and consider robust aggregate measures.
- Beware of **checkpoint cherry-picking** and **seed cherry-picking**: define selection rules before evaluation, and keep a held-out test protocol untouched by tuning.
- Correct for **multiple comparisons** when testing many variants, or treat exploratory results as hypotheses to confirm on a fresh evaluation set.

#### Sample Size Planning

To detect a difference in success probability with a two-sided test, the approximate number of episodes per policy for two proportions $p_1$ and $p_2$ is:

$$n \approx \frac{\left(z_{1-\alpha/2}\sqrt{2\bar{p}(1-\bar{p})} + z_{1-\beta}\sqrt{p_1(1-p_1)+p_2(1-p_2)}\right)^2}{(p_1-p_2)^2}$$

with $\bar{p} = (p_1+p_2)/2$, significance level $\alpha$, and power $1-\beta$. Small improvements require many episodes, which is a strong argument for simulation-based evaluation to supplement expensive real-robot trials.

---

### Experiment Tracking Tools

| Tool | Type | Notable capabilities |
| --- | --- | --- |
| MLflow | Open-source platform | Tracking API, artifact store, model registry, projects; self-hostable |
| Weights & Biases (W&B) | Hosted/self-hosted | Rich dashboards, sweeps, artifacts with lineage, media (video) logging, reports |
| Neptune | Hosted | Metadata store and comparison dashboards |
| ClearML | Open-source and hosted | Experiment tracking, orchestration, data management, remote execution |
| Comet | Hosted | Tracking, model registry, visualization |
| DVC (with DVC Experiments) | Open-source | Git-based data and pipeline versioning, experiment comparison, `dvc.yaml` pipelines |
| TensorBoard | Open-source | Local/visual metric logging and profiling; limited registry and lineage features |
| Aim | Open-source | Lightweight tracker with query UI |
| Sacred + Omniglot/Hydra-based stacks | Open-source | Config capture; typically paired with other tools |
| Hugging Face Hub | Hosted | Versioned model and dataset repos, model cards, commit-based revisions |
| Foxglove / rerun | Visualization | Robot-log and multimodal-data visualization complementing metric trackers |

Selection depends on scale, privacy requirements (on-premises vs. hosted), integration with the training stack, and video/3D media handling. Verify current feature sets against each tool's documentation.

**Example: MLflow Tracking for a Robot-Policy Training Run**

```python
import subprocess
import json
import platform
import mlflow
import torch

def git_info():
    def run(cmd):
        return subprocess.check_output(cmd, text=True).strip()
    try:
        return {
            "git_sha": run(["git", "rev-parse", "HEAD"]),
            "git_dirty": bool(run(["git", "status", "--porcelain"])),
        }
    except Exception:
        return {"git_sha": "unknown", "git_dirty": None}

config = {
    "policy": "diffusion_policy",
    "backbone": "resnet18",
    "lr": 3e-4,
    "batch_size": 64,
    "obs_horizon": 2,
    "act_horizon": 8,
    "seed": 42,
    "dataset_version": "pickplace-v1-n1840",
    "dataset_manifest_sha256": "9f2c...e1",   # from the dataset manifest
    "norm_stats_version": "ns-v1",
}

mlflow.set_experiment("pick-place-policy")
with mlflow.start_run(run_name="dp-resnet18-seed42") as run:
    mlflow.log_params(config)
    mlflow.set_tags({**git_info(), "stage": "training", "embodiment": "arm_A"})
    mlflow.log_dict({
        "python": platform.python_version(),
        "torch": torch.__version__,
        "cuda": torch.version.cuda,
        "gpu": torch.cuda.get_device_name(0) if torch.cuda.is_available() else "cpu",
    }, "environment.json")

    for step in range(1, 101):
        loss = 1.0 / step                      # placeholder
        mlflow.log_metric("train/loss", loss, step=step)
        if step % 50 == 0:
            mlflow.log_metric("val/action_mse", 0.5 / step, step=step)

    # Log an artifact (in practice: checkpoint file, config YAML, eval videos)
    with open("config_resolved.json", "w") as f:
        json.dump(config, f, indent=2)
    mlflow.log_artifact("config_resolved.json")

    print("run_id:", run.info.run_id)
```

**Output** *(run ID varies)*

```plaintext
run_id: 3b1f0c9a4e7d4c2f8a6d5e1b7c2a9f04
```

**Example: Hydra-Style Config With Automatic Snapshot**

```yaml
# conf/config.yaml
defaults:
  - _self_
  - policy: diffusion
  - data: pickplace

seed: 42
train:
  lr: 3.0e-4
  batch_size: 64
  max_steps: 200000
eval:
  episodes: 100
  seeds: [0, 1, 2, 3, 4]
tracking:
  project: pick-place-policy
```

Hydra writes the fully resolved configuration (including command-line overrides) into each run's output directory (`.hydra/config.yaml`), which should be uploaded to the tracker as an artifact. This avoids the common failure where the intended config differs from the one actually executed.

---

### Data and Model Versioning Integration

Tracking metrics alone is insufficient; a run must reference **immutable data and model versions**.

- **Dataset manifests**: a manifest lists episode IDs with content hashes, filters, label versions, split definitions, and normalization statistics. Training runs record the manifest hash so the exact data can be reconstructed.
- **Data versioning tools**: DVC (Git-tracked pointers to remote storage), lakeFS (Git-like branching for object storage), Delta Lake/Iceberg (time-travel tables), Hugging Face Hub revisions, and W&B/MLflow artifact versions.
- **Model registry**: stores versions with metadata (producing run ID, dataset version, evaluation report, approval status). Promotion between stages (for example, `staging`, `canary`, `production`) is gated by recorded evaluation results.
- **Content addressing**: identify artifacts by cryptographic hash (for example, SHA-256), so identical content is deduplicated and tampering or corruption is detectable.

**Example: Computing and Recording an Artifact Hash and Manifest**

```python
import hashlib
import json
from pathlib import Path

def sha256_file(path: str, chunk: int = 1 << 20) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()

def build_manifest(episode_dir: str, filters: dict, labels_version: str) -> dict:
    files = sorted(Path(episode_dir).glob("*.npz"))
    entries = [{"file": p.name, "sha256": sha256_file(str(p))} for p in files]
    body = {"episodes": entries, "filters": filters, "labels_version": labels_version}
    manifest_hash = hashlib.sha256(json.dumps(body, sort_keys=True).encode()).hexdigest()
    return {"manifest_sha256": manifest_hash, **body}

if __name__ == "__main__":
    Path("demo_eps").mkdir(exist_ok=True)
    for i in range(3):
        Path(f"demo_eps/ep_{i}.npz").write_bytes(bytes([i]) * 128)
    m = build_manifest("demo_eps", {"min_len": 10}, "labels-v2")
    print(len(m["episodes"]), m["manifest_sha256"][:12])
```

**Output** *(hash prefix shown is deterministic for this input)*

```plaintext
3 <12-hex-character manifest hash>
```

---

### Environment Reproducibility

- **Containers**: build images from pinned base images, record the **image digest** (immutable) rather than a mutable tag. Include CUDA, cuDNN, and system libraries.
- **Dependency locking**: use lockfiles (`uv.lock`, `poetry.lock`, `conda-lock`, pinned `requirements.txt` with hashes) rather than loose version ranges.
- **Hardware recording**: GPU model, driver version, CPU, memory, and interconnect for distributed jobs.
- **Simulator pinning**: record simulator version, physics-engine settings (timestep, solver iterations), asset revisions, and any GPU-specific modes.
- **Robot software stack**: record ROS 2 distribution, package versions, controller parameters, URDF/MJCF revision, firmware versions, and sensor calibration IDs.
- **Build reproducibility**: for deployed inference (for example, TensorRT engines), record builder version, precision, calibration dataset, and optimization profile, since engines can differ across builds and GPUs.

**Example: Environment Snapshot Capture**

```python
import json
import platform
import subprocess
import sys

def capture_environment() -> dict:
    def sh(cmd):
        try:
            return subprocess.check_output(cmd, shell=True, text=True,
                                           stderr=subprocess.DEVNULL).strip()
        except Exception:
            return None
    return {
        "python": sys.version.split()[0],
        "platform": platform.platform(),
        "pip_freeze": (sh(f"{sys.executable} -m pip freeze") or "").splitlines(),
        "nvidia_smi": sh("nvidia-smi --query-gpu=name,driver_version --format=csv,noheader"),
        "git_sha": sh("git rev-parse HEAD"),
        "git_dirty": bool(sh("git status --porcelain")),
        "container_digest": sh("echo $IMAGE_DIGEST") or None,
    }

if __name__ == "__main__":
    env = capture_environment()
    with open("environment_snapshot.json", "w") as f:
        json.dump(env, f, indent=2)
    print(sorted(env.keys()))
```

**Output**

```plaintext
['container_digest', 'git_dirty', 'git_sha', 'nvidia_smi', 'pip_freeze', 'platform', 'python']
```

---

### Reproducible Pipelines and Workflow Definition

Encode the workflow as code, so experiments are executed by the same defined path each time.

- **Pipeline definitions**: DVC `dvc.yaml`, Kubeflow, Argo, Flyte, Dagster, Airflow, or Metaflow DAGs with declared inputs and outputs. Stages are cached by input hash, and re-run only when inputs change.
- **Parameter files** separate from code (`params.yaml`) for clean diffs.
- **Idempotent steps** that write outputs to versioned locations.
- **CI for experiments**: run small smoke experiments on every commit to catch breakage; run scheduled full regression evaluations against a fixed benchmark.

**Example: DVC Pipeline Definition**

```yaml
# dvc.yaml
stages:
  prepare:
    cmd: python scripts/prepare_dataset.py --raw data/raw --out data/prepared
    deps:
      - scripts/prepare_dataset.py
      - data/raw
    params:
      - data.filters
      - data.split_seed
    outs:
      - data/prepared

  train:
    cmd: python train.py --data data/prepared --out models/policy
    deps:
      - train.py
      - data/prepared
    params:
      - train
      - seed
    outs:
      - models/policy
    metrics:
      - metrics/train_summary.json:
          cache: false

  evaluate:
    cmd: python evaluate.py --model models/policy --out metrics/eval.json
    deps:
      - evaluate.py
      - models/policy
    params:
      - eval
    metrics:
      - metrics/eval.json:
          cache: false
```

```mermaid
flowchart LR
    G[Git commit: code, params.yaml, dvc.yaml] --> P[prepare stage]
    D[(Raw data pointer)] --> P
    P --> PD[(Prepared data, hashed)]
    PD --> T[train stage]
    G --> T
    T --> M[(Model artifact, hashed)]
    M --> E[evaluate stage]
    G --> E
    E --> EM[Eval metrics JSON]
    EM --> REG[Model registry and report]
    T --> TM[Train metrics]
    TM --> REG
```

---

### Simulation and Real-Robot Evaluation Tracking

#### Simulation Evaluation

- Fix and record **environment seeds** and per-episode initial-state seeds; store the list so that any episode can be replayed.
- Record simulator and asset versions and physics parameters.
- Run **paired comparisons** on identical seed sets across candidate models.
- Store rollout videos and state trajectories, particularly for failures, so failure modes can be classified and revisited.
- Expect that long-horizon rollouts may diverge even under identical seeds because of floating-point and solver effects [Inference: severity depends on simulator, hardware, and task dynamics]. Prefer statistical comparison over trajectory-level equality.

#### Real-Robot Evaluation

Real-world tests are costly and noisy, so protocol discipline is essential.

- **Written protocol**: object set, initial placement distribution (for example, a randomized grid or marked positions), lighting conditions, success definition, reset procedure, and episode budget.
- **Blind and randomized ordering**: interleave or randomize the order of evaluated policies (A/B/A/B) to avoid confounding from drift, wear, or operator fatigue.
- **Record context**: robot ID, calibration version, firmware, site, time, operator, and any anomalies (for example, e-stops, sensor faults).
- **Log everything**: full sensor and action logs for each trial, in the same format as training data, so failures can be analyzed and folded back into datasets.
- **Human-scored outcomes**: use written rubrics; where feasible, use independent scorers or record video for later review.

| Protocol element | Purpose |
| --- | --- |
| Fixed initial-condition set | Paired comparison, repeatable difficulty |
| Interleaved policy order | Control for drift and fatigue |
| Pre-registered success criterion | Prevents post hoc redefinition of success |
| Episode count with confidence interval | Quantify uncertainty |
| Failure taxonomy | Enables targeted data collection |

---

### Model Cards, Evaluation Reports, and Lineage

Every registered model should carry a structured record.

**Example: Model Card and Lineage Record Template**

```markdown
### Model Record

- **Model ID / version:** pickplace-policy v14
- **Produced by run:** mlflow run 3b1f0c9a...
- **Code:** git SHA a1b2c3d (clean tree)
- **Container digest:** sha256:7e4f...
- **Dataset version / manifest hash:** pickplace-v1-n1840 / 9f2c...e1
- **Normalization stats version:** ns-v1
- **Embodiment / sensors / calibration version:** arm_A / wrist+front RGB / calib-c7
- **Training config:** conf snapshot (artifact) — seed 42, lr 3e-4, 200k steps
- **Hardware:** 4x GPU, bf16
- **Intended use:** tabletop pick-and-place of rigid objects in listed environments
- **Out-of-scope use:** deformable objects, unmarked novel environments, human-adjacent operation without safety-rated sensing
- **Sim eval:** 500 paired episodes, success 0.81 (Wilson 95% CI reported), baseline v13 0.77
- **Real eval:** protocol RP-3, 60 trials interleaved with baseline, success 0.72 vs 0.68 (CI overlapping)
- **Known failure modes:** transparent objects, strong specular glare, occluded initial grasp
- **Safety review:** passed / reference ID
- **Approval status:** staging -> canary (approver, date)
- **Rollback target:** v13
```

Structured lineage answers the auditor's question "what exactly is running on robot 17, and how was it produced?" without manual archaeology.

---

### Hyperparameter Search and Ablation Tracking

- **Sweeps**: use a search framework (Optuna, Ray Tune, W&B Sweeps, or grid/random search) and record the search space, sampler, and every trial, including failed and pruned trials, to avoid survivorship bias.
- **Separate tuning from final evaluation**: tune on a validation protocol, then evaluate the chosen configuration once on a held-out test protocol.
- **Report the search budget**: the number of configurations tried affects how much of an apparent gain is due to optimization on evaluation noise.
- **Ablations**: change one factor at a time, hold seeds and data constant, and tag runs with the ablation axis (for example, `ablate=augmentation`).
- **Compute accounting**: log GPU-hours per run so that comparisons account for cost, and so budgets are visible.

**Example: Optuna Study with Logged Trials**

```python
import optuna

def objective(trial: optuna.Trial) -> float:
    lr = trial.suggest_float("lr", 1e-5, 1e-2, log=True)
    horizon = trial.suggest_categorical("act_horizon", [4, 8, 16])
    # Placeholder for train+validate; returns validation failure rate to minimize.
    return abs(lr - 3e-4) * 100 + abs(horizon - 8) * 0.01

sampler = optuna.samplers.TPESampler(seed=0)
study = optuna.create_study(direction="minimize", sampler=sampler,
                            study_name="pickplace-hpo",
                            storage="sqlite:///hpo.db", load_if_exists=True)
study.optimize(objective, n_trials=20)
print(study.best_params)
```

**Output** *(best parameters depend on the sampler and objective)*

```plaintext
{'lr': 0.0003..., 'act_horizon': 8}
```

---

### Monitoring Reproducibility Over Time

- **Golden runs**: keep a small, fixed training configuration and dataset slice that runs on a schedule. Its metrics should stay within expected bounds; drift signals environment or dependency changes.
- **Regression benchmarks**: a fixed evaluation suite (simulated and, where feasible, real) run against every candidate to detect regressions.
- **Determinism checks**: periodically run the same seed twice and compare; record the observed variance so teams know the floor of run-to-run noise.
- **Dependency drift alerts**: detect when base images, drivers, or simulator versions change.
- **Reproduction drills**: periodically re-run an archived experiment from its record, to verify the record is sufficient. Failed drills expose missing metadata.

---

### Practices for Collaboration and Governance

- **Naming and tagging conventions**: consistent run names, tags for stage (`dev`, `sim-eval`, `real-eval`, `release-candidate`), embodiment, and task.
- **Immutability**: completed runs, dataset versions, and registered models are not edited; corrections create new versions with references.
- **Access control and audit logs** on the tracker, registry, and data stores.
- **Retention policy**: define how long to keep checkpoints, videos, and raw logs, balancing storage cost against audit requirements; retain full lineage for anything deployed.
- **Review process**: require linked evidence (run IDs, evaluation reports, confidence intervals) for model promotion; peer review of experiment design for high-stakes changes.
- **Negative results**: record failed experiments and dead ends, since they prevent duplicated effort and reduce publication-style bias in internal decisions.
- **Privacy and security**: tracked artifacts (videos, logs) may contain personal or proprietary content; apply the same governance as the underlying data.

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Data version not recorded | Cannot reconstruct training set | Log manifest hash; use immutable dataset versions |
| Dirty git tree at run time | Code differs from recorded SHA | Enforce clean tree or auto-log diff/patch |
| Config overrides not captured | Run differs from intended config | Snapshot resolved config as artifact |
| Single-seed conclusions | Spurious wins from noise | Multiple seeds, confidence intervals, paired evaluation |
| Test-set leakage through tuning | Overoptimistic results | Separate validation and held-out test protocols |
| Checkpoint cherry-picking | Biased reporting | Pre-define selection rule; report final and best consistently |
| Unrecorded normalization stats | Wrong scaling at inference | Version stats with model and dataset |
| Mutable container tags | Environment silently changes | Use image digests |
| Evaluation protocol drift | Incomparable results over time | Version protocols; keep fixed benchmark suites |
| Simulator or asset updates | Behavior changes between runs | Pin simulator and assets; record versions |
| Real-world confounds | Order/lighting effects mistaken for model effects | Interleave and randomize; record context |
| Missing failed runs | Survivorship bias | Log all trials, including failures and pruned runs |
| Metrics without artifacts | Cannot inspect why a result occurred | Store rollout videos and trajectories for evaluations |
| Tracker as sole source of truth | Loss if tracker is unavailable | Back up metadata; store key records in version control and object storage |

---

### Reproducibility Checklist

```markdown
**Code and Environment**
- [ ] Git SHA recorded; working tree clean or diff stored
- [ ] Dependency lockfile and container image digest recorded
- [ ] Hardware, driver, CUDA/cuDNN versions recorded
- [ ] Simulator, physics settings, and asset versions recorded

**Data**
- [ ] Dataset version and manifest hash recorded
- [ ] Split definition and seed recorded (split by episode/scene/environment)
- [ ] Normalization statistics and label version versioned with the model

**Configuration and Randomness**
- [ ] Fully resolved config saved as artifact
- [ ] Global and component seeds recorded; DataLoader workers seeded
- [ ] Determinism settings and known nondeterminism documented

**Training and Evaluation**
- [ ] Multiple seeds run; mean and uncertainty reported
- [ ] Evaluation protocol versioned; episode seeds/initial states stored
- [ ] Paired comparison against a recorded baseline
- [ ] Confidence intervals reported for success rates
- [ ] Rollouts (especially failures) stored for inspection
- [ ] Held-out test protocol untouched by tuning

**Registry and Lineage**
- [ ] Checkpoint and final model hashed and registered with producing run ID
- [ ] Model card with intended use, limitations, and evaluation summary
- [ ] Approval status and rollback target recorded
- [ ] Deployment record links robot IDs to model versions

**Process**
- [ ] Failed and pruned trials retained
- [ ] Periodic reproduction drill performed
- [ ] Access control, retention, and privacy policies applied to artifacts
```

---

### Conclusion

Experiment tracking and reproducibility turn robotics ML from an artisanal activity into an auditable engineering process. The essentials are to capture code, data, configuration, environment, and robot or simulator identity for every run; to link runs to immutable dataset versions and a model registry with lineage into deployment; to acknowledge unavoidable nondeterminism and manage it statistically with multiple seeds, paired evaluations, and confidence intervals; to treat evaluation protocols, especially for real robots, as versioned, controlled experiments; and to automate capture and verify it through reproduction drills. Teams that do this can debug regressions faster, make defensible promotion decisions, satisfy traceability requirements, and diagnose what a robot in the field is actually running.

---

**Related Topics**

- Dataset versioning and lineage with DVC, lakeFS, and Iceberg/Delta tables
- Model registries, promotion gates, and staged rollout (shadow, canary, fleet)
- Hydra/OmegaConf configuration management for ML experiments
- Statistical testing and confidence intervals for closed-loop robot evaluation
- Hyperparameter optimization frameworks (Optuna, Ray Tune, W&B Sweeps)
- Containerization and environment pinning for GPU workloads
- Simulation determinism, seeding, and paired-evaluation design
- Real-robot evaluation protocol design and A/B testing on hardware
- Model cards, datasheets, and audit-ready documentation
- Continuous integration and regression benchmarking for robot policies
- Deterministic training on GPUs and floating-point reproducibility
- Monitoring drift and post-deployment performance tracking for deployed policies
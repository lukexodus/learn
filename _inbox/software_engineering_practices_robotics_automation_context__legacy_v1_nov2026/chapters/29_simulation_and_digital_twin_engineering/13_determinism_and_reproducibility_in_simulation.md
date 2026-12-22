## Determinism and Reproducibility in Simulation


### Scope and Motivation

A simulation is **deterministic** if, given identical inputs, initial state, and configuration, it produces identical outputs. It is **reproducible** if an independent party (or the same party later) can rerun the experiment and obtain the same results, either bitwise or within a defined tolerance. The two ideas are related but not identical: a simulator can be deterministic on one machine and still not reproducible across machines, compilers, or library versions.

In robotics and automation, reproducibility underpins several engineering activities:

| Activity | Why determinism/reproducibility matters |
| --- | --- |
| Regression testing | A failing test must fail again on rerun so it can be debugged; a passing test must not pass by luck |
| Bug triage | Replaying the exact failing scenario isolates root causes in planners, controllers, and perception |
| Reinforcement learning | Comparing algorithms requires separating algorithmic variance from environment variance |
| Safety evidence and certification | Test results must be traceable and repeatable to be credible |
| Digital twin validation | Divergence between twin and asset must be attributable to modeling error, not to run-to-run noise |
| Scientific comparison | Benchmarks must be rerunnable by other teams |

**Key distinction between levels of reproducibility:**

| Level | Definition | Typical achievability |
| --- | --- | --- |
| Bitwise identical | Every output byte matches | Same binary, same hardware, same thread configuration; sometimes not even then |
| Trajectory-equivalent within tolerance | State trajectories agree within $\epsilon$ | Often achievable across hardware for short horizons |
| Statistically reproducible | Distributions of metrics (mean, percentiles, failure rate) agree within confidence bounds | The practical target for large scenario suites |
| Qualitatively reproducible | Same pass/fail conclusions | Minimum bar for CI |

Choosing the target level explicitly is the first design decision. Demanding bitwise reproducibility everywhere is expensive and often unnecessary; accepting only qualitative agreement may hide real regressions.

### Core Concepts

#### Deterministic Dynamics vs. Chaos

Even a perfectly deterministic simulator can be hard to reproduce because contact-rich robotic systems are often **sensitive to initial conditions**. If two trajectories start a distance $\delta_0$ apart, their separation can grow approximately as

$$\delta(t) \approx \delta_0 \, e^{\lambda t}$$

where $\lambda$ is the largest Lyapunov exponent. For $\lambda > 0$, tiny floating-point differences (on the order of machine epsilon) are amplified until trajectories visibly diverge. Many systems with impacts, friction (stick-slip), and grasping behave this way [Inference: the degree depends on the specific scene and solver]. Consequences:

- Bitwise differences that look harmless at step 1 can produce different outcomes at step 100,000.
- Comparing long trajectories point by point is fragile; comparing **aggregate metrics** over many runs is more robust.
- Short-horizon trajectory comparison is a sensitive test for detecting unintended simulator or build changes.

#### Floating-Point Arithmetic

Most simulators use IEEE 754 floating-point numbers. Key facts relevant to reproducibility:

- Floating-point addition is **not associative**: $(a + b) + c \neq a + (b + c)$ in general, because of rounding. Any change in the order of summation can change the last bits of a result.
- Machine epsilon for double precision is approximately $2.2 \times 10^{-16}$ and for single precision approximately $1.2 \times 10^{-7}$.
- Fused multiply-add (FMA) instructions compute $a \cdot b + c$ with a single rounding. Whether a compiler emits FMA changes results.
- Compiler optimizations (such as `-ffast-math`, auto-vectorization, and reassociation) can reorder operations. Different compilers, versions, and target instruction sets (SSE, AVX2, AVX-512, ARM NEON) may produce different bits from identical source.
- Math library functions (`sin`, `exp`, `pow`) are not required by IEEE 754 to be correctly rounded, so different libm implementations (glibc, musl, vendor libraries) may differ in the last bit.

**Example**: Non-associativity of floating-point addition

```python
a, b, c = 1e16, -1e16, 1.0

print((a + b) + c)   # 1.0
print(a + (b + c))   # 0.0  (c is absorbed when added to -1e16)
```

**Output**

```text
1.0
0.0
```

This is why parallel reductions, where thread scheduling determines summation order, are a classic source of nondeterminism.

#### Sources of Nondeterminism: Taxonomy

```mermaid
flowchart TD
    N[Sources of Nondeterminism] --> A[Randomness]
    N --> B[Time and Scheduling]
    N --> C[Numerical]
    N --> D[Environment]
    N --> E[Data and Configuration]
    A --> A1[Unseeded RNGs]
    A --> A2[Shared RNG across components]
    A --> A3[Seed derived from time or PID]
    B --> B1[Wall-clock coupling]
    B --> B2[Thread and process scheduling]
    B --> B3[Asynchronous message delivery]
    C --> C1[Parallel reduction order]
    C --> C2[FMA and compiler flags]
    C --> C3[GPU atomics and kernels]
    D --> D1[Different CPU or GPU model]
    D --> D2[Library and driver versions]
    D --> D3[Unordered container iteration]
    E --> E1[Unpinned assets and models]
    E --> E2[Implicit defaults changing between versions]
    E --> E3[File system ordering]
```

| Category | Concrete example | Mitigation |
| --- | --- | --- |
| Unseeded RNG | Sensor noise generated from a default-seeded generator | Seed all RNGs from one recorded master seed |
| Shared RNG | Controller and sim both draw from one generator; call order changes the sequence | Give each component its own independent stream |
| Wall-clock coupling | `time.sleep(0.1)` in a test or controller timer on system time | Use simulated time and event-driven waits |
| Thread scheduling | Multithreaded collision detection merges results in arbitrary order | Fixed thread count, deterministic merge order, or a single thread |
| Asynchronous messaging | Sensor message arrives before or after a control tick depending on load | Lockstep co-simulation, or tolerate jitter in assertions |
| Parallel reduction | Summing contact forces across threads in arrival order | Fixed-order or tree reductions |
| GPU nondeterminism | Atomic additions in force accumulation | Deterministic kernels where offered; statistical validation otherwise |
| Hash-ordered containers | Iterating an unordered set of bodies or contacts | Use ordered containers or sort by stable IDs |
| Unpinned dependencies | Physics engine upgrade changes default solver iterations | Pin versions, record them in a run manifest |
| Environment variability | Different SIMD instruction path chosen at runtime based on CPU | Force a fixed instruction path where possible |

### Time Management

Time handling is the most common practical cause of non-reproducible robotics tests.

#### Simulated Time

Every component (simulator, controller, planner, logger) should read time from a single **simulation clock** rather than the system clock. Under ROS 2 (Robot Operating System 2), this means setting the `use_sim_time` parameter on every node and publishing `/clock` from the simulator. A node that silently uses wall-clock time becomes a hidden source of nondeterminism, because its behavior then depends on host load.

```bash
# Run a node on simulated time
ros2 run my_pkg my_node --ros-args -p use_sim_time:=true
```

#### Fixed vs. Variable Time Steps

A **fixed time step** $\Delta t$ makes the sequence of states a function only of inputs and seeds. Variable (adaptive) steps tied to wall-clock or render rate make results depend on machine speed.

The state update for a simple explicit scheme is

$$x_{k+1} = f(x_k, u_k, \Delta t)$$

For reproducibility, $\Delta t$ must be the same in every run, and the number of sub-steps per control tick must be a fixed integer. A common design is a **physics step** of $\Delta t_p$ (for example 1 ms) with a **control period** $T_c = n \cdot \Delta t_p$ for integer $n$, which avoids fractional-step ambiguity.

#### Lockstep vs. Free-Running Co-simulation

| Mode | Description | Determinism | Cost |
| --- | --- | --- | --- |
| Free-running | Simulator advances continuously; controller reacts when messages arrive | Depends on scheduling and load | Fast, simple |
| Lockstep | Simulator advances N steps, then blocks until the controller responds | High (input arrival is tied to simulation step) | Synchronization overhead |

**Example**: Minimal lockstep loop pattern

```python
def run_episode(sim, controller, n_ticks, steps_per_tick):
    obs = sim.reset()
    for tick in range(n_ticks):
        action = controller.act(obs, sim.time)   # uses simulated time only
        for _ in range(steps_per_tick):          # fixed integer sub-steps
            sim.step(action)
        obs = sim.observe()
    return sim.metrics()
```

In this structure, the controller always sees observations from the same simulation instant regardless of host speed, so the loop's behavior does not depend on wall-clock timing.

### Random Number Management

#### Principles

1. **One master seed per run**, recorded in the run manifest.
2. **Independent streams per consumer** (sensor noise, scenario generation, controller exploration, domain randomization), derived from the master seed, so that adding a random call in one component does not shift the sequence in another.
3. **Never derive seeds from time, process ID, or memory addresses** in a test that must be repeatable.
4. **Avoid adjacent integer seeds** for statistically independent replicates when the generator's initialization correlates nearby seeds; use a seed-sequence mechanism.

#### Example: Independent Streams with NumPy SeedSequence

```python
import numpy as np

master_seed = 20261005
ss = np.random.SeedSequence(master_seed)

# Spawn independent child sequences, one per consumer
sensor_ss, scenario_ss, policy_ss = ss.spawn(3)

sensor_rng = np.random.default_rng(sensor_ss)
scenario_rng = np.random.default_rng(scenario_ss)
policy_rng = np.random.default_rng(policy_ss)

print(sensor_rng.normal(size=3))
print(scenario_rng.uniform(size=3))
```

Because each stream is derived from the master seed through `spawn`, rerunning with the same `master_seed` reproduces all streams, and the streams are designed to be statistically independent of each other.

#### Example: Per-Replicate Seeds for a Sweep

```python
import numpy as np

def replicate_generators(master_seed: int, n_replicates: int):
    children = np.random.SeedSequence(master_seed).spawn(n_replicates)
    return [np.random.default_rng(c) for c in children]

gens = replicate_generators(master_seed=7, n_replicates=1000)
# Replicate i always receives the same stream for a given master_seed,
# regardless of execution order or parallelism.
```

Index-based spawning makes the stream for replicate $i$ independent of **which worker runs it and when**, which is essential for parallel sweeps.

#### Framework-Specific Seeding

Seeding conventions differ across libraries, and a single call rarely covers everything.

```python
import os, random
import numpy as np

def seed_everything(seed: int):
    random.seed(seed)                     # Python stdlib
    np.random.seed(seed)                  # legacy NumPy global state
    os.environ["PYTHONHASHSEED"] = str(seed)  # only effective if set before interpreter start
    try:
        import torch
        torch.manual_seed(seed)           # CPU and CUDA generators
        torch.use_deterministic_algorithms(True)   # raises on nondeterministic ops
    except ImportError:
        pass
```

Notes:

- `PYTHONHASHSEED` affects string hashing, which influences set and dict-of-set iteration in some scenarios. It must be set in the environment **before** the interpreter starts to take effect, so it is best set in the container or launcher.
- In PyTorch, `torch.use_deterministic_algorithms(True)` makes operations either use deterministic implementations or raise an error. Some CUDA operations additionally require the environment variable `CUBLAS_WORKSPACE_CONFIG` (for example `:4096:8`). Performance may drop. Behavior varies by version.
- Gymnasium environments take a seed through `env.reset(seed=...)` and then maintain an internal generator; `action_space.seed(...)` seeds action sampling separately.

```python
import gymnasium as gym

env = gym.make("Pendulum-v1")
obs, info = env.reset(seed=123)      # seeds the environment's RNG
env.action_space.seed(123)           # seeds action sampling independently
```

### Simulator-Level Determinism

Specific guarantees differ between engines and versions. The table below summarizes common considerations; verify against the documentation of the release in use.

| Simulator or engine | Determinism considerations |
| --- | --- |
| MuJoCo | Single-threaded stepping of one `MjData` is deterministic for identical inputs on identical builds/hardware; state is fully captured in `MjData` (including warm-start values), so restoring it requires restoring warm-start fields too |
| PyBullet | Deterministic for identical sequences of calls on the same build; reproducibility requires identical step sizes, solver settings, and call ordering; resetting the world fully (`resetSimulation`) matters |
| Gazebo | Physics is driven by a configurable engine (such as DART or Bullet variants); multithreading and engine plugins can introduce variation; seed sensor noise through the simulator's configuration where available; real-time pacing should be disabled for reproducibility tests |
| NVIDIA Isaac Sim / Isaac Lab (PhysX) | GPU physics may not be bitwise deterministic; some deterministic settings exist and may reduce performance; seeding is exposed through the task or environment configuration |
| Webots | Supports deterministic stepping in synchronous mode when the controller and simulation are stepped together; sensor noise and random elements need explicit seeding |
| CARLA | Synchronous mode with a fixed delta time and a seeded Traffic Manager is the standard route to repeatable scenarios; asynchronous mode is not repeatable |
| JAX-based (MJX, Brax) | Pure functional design with explicit PRNG keys makes randomness reproducible by construction; GPU floating-point differences across devices can still occur |

**Example**: CARLA synchronous mode with fixed step and seeded traffic

```python
import carla

client = carla.Client("localhost", 2000)
world = client.get_world()

settings = world.get_settings()
settings.synchronous_mode = True
settings.fixed_delta_seconds = 0.05      # fixed physics step
world.apply_settings(settings)

tm = client.get_trafficmanager()
tm.set_synchronous_mode(True)
tm.set_random_device_seed(42)            # seeded Traffic Manager
```

API names can change between CARLA releases; confirm for the version in use.

**Example**: MuJoCo state capture and restoration

```python
import mujoco
import numpy as np

m = mujoco.MjModel.from_xml_path("scene.xml")
d = mujoco.MjData(m)

spec = mujoco.mjtState.mjSTATE_INTEGRATION   # full state needed to resume integration

def snapshot(m, d):
    s = np.empty(mujoco.mj_stateSize(m, spec))
    mujoco.mj_getState(m, d, s, spec)
    return s

def restore(m, d, s):
    mujoco.mj_setState(m, d, s, spec)
    mujoco.mj_forward(m, d)               # recompute derived quantities

for _ in range(200):
    mujoco.mj_step(m, d)
saved = snapshot(m, d)

for _ in range(500):
    mujoco.mj_step(m, d)
end_a = d.qpos.copy()

restore(m, d, saved)
for _ in range(500):
    mujoco.mj_step(m, d)
end_b = d.qpos.copy()

print(np.array_equal(end_a, end_b))
```

**Output** (expected for single-threaded stepping on a fixed build)

```text
True
```

The integration-state specification includes warm-start values, so replaying from a snapshot continues the same trajectory. The exact set of fields captured by a given state specification depends on the library version.

### Parallelism and Determinism

Parallel execution interacts with determinism at two levels.

**Between runs (inter-run parallelism).** Running many independent simulator instances concurrently does not itself threaten reproducibility, provided each run is isolated (separate process, separate middleware domain, own seed) and results do not depend on which worker or in what order runs execute. Seed each run from its **index**, not from a worker-local counter.

**Within a run (intra-run parallelism).** Multithreaded physics, parallel collision detection, and GPU kernels can reorder floating-point operations. Strategies:

- Fix the thread count explicitly (and in containers, keep CPU limits consistent).
- Prefer algorithms with deterministic reduction trees.
- Use engine-provided deterministic modes where they exist, accepting some performance cost.
- For GPU engines, validate statistically rather than assuming bitwise equality.
- Limit BLAS and OpenMP thread pools in worker processes (`OMP_NUM_THREADS=1`, `MKL_NUM_THREADS=1`) to prevent run-to-run variation from oversubscription.

**Order-independent aggregation.** When aggregating results from parallel workers, sort by run index before computing statistics. Summing values as they arrive makes the aggregate itself nondeterministic in its last bits.

```python
# Deterministic aggregation: order by run index first
results.sort(key=lambda r: r["index"])
mean_ttg = sum(r["time_to_goal"] for r in results) / len(results)
```

### Environment Capture

Reproducibility across time and machines requires recording what the run was built from and executed on.

#### Containers and Pinning

- Pin container images by digest (`image@sha256:...`) rather than by mutable tag.
- Commit lock files for language dependencies (`requirements.txt` with hashes, `poetry.lock`, `uv.lock`, `package-lock.json`) and, for C++ workspaces, pin the ROS distribution snapshot and vendored repositories.
- Version-control simulation worlds, robot models (URDF, SDF, MJCF), and configuration files alongside code. Pin external assets (meshes, textures, maps) by content hash.
- Record compiler version and relevant flags for any natively compiled component.

#### Run Manifest

Write a machine-readable manifest with every run so the exact conditions can be reconstructed.

```python
import json, platform, subprocess, hashlib, pathlib, time

def file_sha256(path):
    return hashlib.sha256(pathlib.Path(path).read_bytes()).hexdigest()

def git_sha():
    return subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()

manifest = {
    "run_id": "run_00042",
    "master_seed": 20261005,
    "git_sha": git_sha(),
    "image_digest": "sha256:<digest>",
    "world_sha256": file_sha256("worlds/warehouse.sdf"),
    "physics": {"dt": 0.001, "solver": "<engine-specific>", "threads": 1},
    "control_period_s": 0.01,
    "scenario": {"payload_kg": 10, "friction": 0.6},
    "host": {
        "machine": platform.machine(),
        "cpu": platform.processor(),
        "gpu": "<model>", "driver": "<version>",
    },
    "created_utc": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
}
pathlib.Path("manifest.json").write_text(json.dumps(manifest, indent=2, sort_keys=True))
```

Using `sort_keys=True` yields a canonical serialization, which makes manifests diffable and hashable.

### Verifying Determinism

Determinism should be tested, not assumed. Several complementary techniques are used.

#### 1. Replay Test (Same Seed, Same Result)

Run the same scenario twice in identical environments and compare outputs.

```python
import numpy as np

def run(seed):
    sim = make_sim(seed=seed)           # user-defined factory
    traj = []
    for _ in range(2000):
        sim.step()
        traj.append(sim.state().copy())
    return np.array(traj)

a = run(seed=1)
b = run(seed=1)
c = run(seed=2)

assert np.array_equal(a, b), "Same seed must reproduce the trajectory exactly"
assert not np.array_equal(a, c), "Different seeds should differ (otherwise the seed is unused)"
```

The second assertion matters: it catches the case where a seed parameter is accepted but never actually wired into the simulator.

#### 2. State Hashing for Divergence Localization

Hash the simulation state at every step (or every $k$ steps). Two runs that should agree can then be compared by finding the **first step where hashes differ**, which localizes the source of divergence.

```python
import hashlib
import numpy as np

def state_hash(state: np.ndarray) -> str:
    return hashlib.sha256(np.ascontiguousarray(state, dtype=np.float64).tobytes()).hexdigest()

def first_divergence(hashes_a, hashes_b):
    for step, (ha, hb) in enumerate(zip(hashes_a, hashes_b)):
        if ha != hb:
            return step
    return None
```

Once the first diverging step is known, inspect which subsystem's state differs first (positions, contacts, sensor buffers) to find the origin.

#### 3. Tolerance-Based Trajectory Comparison

When bitwise equality is not expected (different hardware, deliberate version upgrade), compare within a tolerance and over a bounded horizon:

$$\max_{k \le K} \lVert x_k^{A} - x_k^{B} \rVert_\infty \le \epsilon$$

```python
def trajectories_close(a, b, atol=1e-6, horizon=500):
    k = min(horizon, len(a), len(b))
    return np.allclose(a[:k], b[:k], atol=atol, rtol=0.0)
```

Because divergence can grow exponentially in chaotic regimes, the horizon $K$ should be chosen so that the tolerance is meaningful, and tolerance values are typically calibrated empirically [Inference].

#### 4. Cross-Run Variability Measurement

To quantify nondeterminism, run the identical scenario $n$ times without changing anything and measure the spread of a metric $m$:

$$\hat{\sigma}_m = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(m_i - \bar{m})^2}$$

An observed $\hat{\sigma}_m$ of exactly zero across many runs indicates (but does not prove) deterministic behavior for that metric. A nonzero $\hat{\sigma}_m$ gives a **noise floor**: regressions smaller than that floor cannot be detected reliably with a single run.

#### 5. Golden-Run Regression

Store a reference ("golden") trajectory or metric set from a known-good build, with its manifest. On each build, rerun and compare under the chosen tolerance. Update the golden artifact only through a reviewed, intentional change.

### Statistical Reproducibility

When bitwise determinism is infeasible, the goal shifts to **statistically stable conclusions**.

#### Confidence Intervals for Success Rates

For $n$ independent scenario runs with $s$ successes, the observed success rate is $\hat{p} = s/n$. The Wilson score interval is preferable to the naive normal approximation for small $n$ or rates near 0 or 1:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

with $z = 1.96$ for 95% confidence.

```python
import math

def wilson_interval(successes, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p = successes / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return (center - half, center + half)

print(wilson_interval(95, 100))
```

**Output** (approximate)

```text
(0.8883, 0.9784)
```

#### Sample Size and Rare Failures

To estimate a mean metric with margin $\epsilon$ and standard deviation $\sigma$:

$$n \ge \left(\frac{z\,\sigma}{\epsilon}\right)^2$$

For rare events, if $n$ independent runs show zero failures, the 95% upper bound on the failure probability is approximately $3/n$ (the "rule of three"). Showing a failure probability below $10^{-3}$ therefore needs about 3,000 independent failure-free runs. This reasoning assumes runs are truly independent, which requires properly separated seeds and scenario draws, and requires that the scenario distribution represents the conditions of interest.

#### Comparing Two Builds

To decide whether a new build changed behavior, compare distributions of a metric between the baseline and candidate with a two-sample test (for example, Mann–Whitney U for non-normal data), or use bootstrapped confidence intervals on the difference of means. Pair runs by seed where determinism allows, which reduces variance because the same scenario draws are used on both builds (a **paired comparison**).

```python
import numpy as np

def paired_bootstrap_ci(base, cand, n_boot=10000, alpha=0.05, seed=0):
    rng = np.random.default_rng(seed)
    diffs = np.asarray(cand) - np.asarray(base)     # paired by seed index
    boots = np.array([
        rng.choice(diffs, size=len(diffs), replace=True).mean()
        for _ in range(n_boot)
    ])
    lo, hi = np.quantile(boots, [alpha / 2, 1 - alpha / 2])
    return diffs.mean(), (lo, hi)
```

If the confidence interval for the mean difference excludes zero, the change is statistically distinguishable at the chosen confidence level, subject to the assumptions of the test.

### Record and Replay

Where re-simulation cannot be made fully deterministic, **recording inputs** and **replaying** them offers an alternative route to reproducibility for the component under test.

| Technique | What is recorded | Replays |
| --- | --- | --- |
| Sensor/topic recording (rosbag2, MCAP) | Timestamped messages from sensors and system topics | Perception, estimation, and planning stacks against fixed inputs |
| Action/command logs | Controller outputs per tick | The simulator's response to a fixed action sequence |
| Scenario descriptors | Full scenario parameters and seeds | Regeneration of the same scenario from specification |
| Event logs / deterministic replay engines | Sources of nondeterminism (thread schedule, I/O results) | Exact execution replay of a program |

**Example**: Replaying a recorded bag against a node under simulated time

```bash
# Record selected topics
ros2 bag record -o run_00042_bag /camera/image_raw /imu/data /odom /clock

# Replay deterministically with the recorded clock published
ros2 bag play run_00042_bag --clock
```

Replaying a bag exercises the **software under test** with identical inputs, but the receiving node's own scheduling and processing time may still vary. Replay is open-loop: the recorded data does not react to the new outputs of the system under test, so it validates perception and estimation well but cannot validate closed-loop behavior.

### Reproducibility in Reinforcement Learning

RL adds several layers of randomness: environment resets, action sampling, network initialization, minibatch ordering, and (on GPU) nondeterministic kernels.

Practical guidance:

- Seed environment, action space, policy network initialization, and data-loading order separately and record all seeds.
- Report results over **multiple seeds** (commonly five or more, more for high-variance tasks) with confidence intervals rather than single-run curves.
- Distinguish **training determinism** (identical learning curves from identical seeds) from **evaluation determinism** (identical rollouts from a fixed policy checkpoint). Evaluation determinism is usually easier and more valuable for regression testing.
- For vectorized environments, ensure each sub-environment receives a distinct seed derived from the master seed; passing a single integer to the vector environment's `reset(seed=...)` typically expands into per-environment seeds, but confirm for the installed version.
- With GPU-batched physics, expect run-to-run differences even with identical seeds unless the engine's deterministic mode is enabled; evaluate by aggregate metrics.

```python
from gymnasium.vector import SyncVectorEnv
import gymnasium as gym

def make(i):
    def _thunk():
        return gym.make("Pendulum-v1")
    return _thunk

envs = SyncVectorEnv([make(i) for i in range(8)])
obs, info = envs.reset(seed=1234)   # per-env seeds derived from 1234
```

### Digital Twin Considerations

In a digital twin, the simulation is coupled to a physical asset through telemetry. Determinism and reproducibility take on additional meanings:

- **Run-to-run determinism of the model** is a prerequisite for attributing twin–asset discrepancy to modeling error rather than simulator noise. Measure the simulator's own noise floor first.
- **Input provenance.** The twin's inputs (telemetry, commands, environment state) must be logged with timestamps so a past twin run can be replayed exactly. Log the *exact* data the twin consumed, including late or dropped messages, not a cleaned version.
- **Clock policy.** Define which clock is authoritative (asset time, ingestion time, or simulation time), how out-of-order and late samples are treated, and how drift between clocks is bounded. Inconsistent clock policy produces results that cannot be replayed.
- **State initialization.** Initializing the twin from a measured state involves estimation noise; record the estimate and its covariance, and where randomized ensembles are used, record the ensemble seeds.
- **Model versioning.** Calibrated parameters (friction, inertia, latency) change over time. Version them and store the version alongside every prediction, so a historical prediction can be re-derived with the parameters in force at that time.
- **Ensembles for uncertainty.** Run parallel simulations over sampled parameter sets with seeded generators; reproducibility here means the same ensemble can be regenerated and the same distribution of outcomes recovered.

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-label="Reproducible simulation pipeline">
<title>Reproducible Simulation Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="780" height="420" fill="#fafafa" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Reproducible Simulation Pipeline (svg_diagram)</text>
<rect x="30" y="50" width="210" height="110" rx="6" fill="#dbe9ff" stroke="#3366aa" />
<text x="135" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Pinned Inputs</text>
<text x="135" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Image digest, lock files</text>
<text x="135" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">World + model (hashed)</text>
<text x="135" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Scenario spec + master seed</text>
<text x="135" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Physics dt, solver, threads</text>
<rect x="285" y="50" width="210" height="110" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="390" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Controlled Execution</text>
<text x="390" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Simulated clock, fixed step</text>
<text x="390" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Lockstep co-simulation</text>
<text x="390" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Independent seeded RNG streams</text>
<text x="390" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Isolated middleware instance</text>
<rect x="540" y="50" width="210" height="110" rx="6" fill="#fff2d9" stroke="#b07a1a" />
<text x="645" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Captured Outputs</text>
<text x="645" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Metrics + exit code</text>
<text x="645" y="112" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">State hashes per step</text>
<text x="645" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">rosbag2 / MCAP recording</text>
<text x="645" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Run manifest (JSON)</text>
<line x1="240" y1="105" x2="285" y2="105" stroke="#444444" stroke-width="1.5" marker-end="url(#a1)" />
<line x1="495" y1="105" x2="540" y2="105" stroke="#444444" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="150" y="215" width="480" height="70" rx="6" fill="#f3e8ff" stroke="#7a4aaa" />
<text x="390" y="238" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Verification</text>
<text x="390" y="258" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Replay test, first-divergence search, golden-run comparison</text>
<text x="390" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Tolerance checks, statistical comparison across seeds</text>
<line x1="645" y1="160" x2="540" y2="215" stroke="#444444" stroke-width="1.5" marker-end="url(#a1)" />
<rect x="150" y="330" width="480" height="60" rx="6" fill="#ffe4e4" stroke="#aa4444" />
<text x="390" y="354" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#222222">Decision</text>
<text x="390" y="374" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">Pass/fail gate, noise-floor-aware regression report</text>
<line x1="390" y1="285" x2="390" y2="330" stroke="#444444" stroke-width="1.5" marker-end="url(#a1)" />
</svg>

The following sequence shows how a divergence investigation proceeds:

```mermaid
sequenceDiagram
    participant D as Developer
    participant H as Harness
    participant A as Run A
    participant B as Run B
    D->>H: Report non-reproducible result (seed, manifest)
    H->>A: Run scenario with recorded seed
    H->>B: Run same scenario, same seed
    A-->>H: Per-step state hashes
    B-->>H: Per-step state hashes
    H->>H: Find first differing step
    H->>D: Step index and differing subsystem
    D->>H: Fix source (clock, RNG, thread, ordering)
    H->>H: Rerun replay test to confirm
```

### Worked Example: Hunting a Nondeterministic Test

**Scenario.** A navigation regression test passes on 97 of 100 CI runs, with a fixed scenario and a fixed seed.

**Step 1: Establish the noise floor.** Run the identical test 200 times in the same container on the same hardware. Record time-to-goal and pass/fail. If outcomes still vary, the pipeline contains nondeterminism that the seed does not control.

**Step 2: Check time coupling.** Inspect for wall-clock timers, `sleep` calls, or nodes missing `use_sim_time`. Replace wall-clock waits with simulated-time waits.

```python
# Fragile: wall-clock timeout, sensitive to CI load
import time
time.sleep(5.0)
assert robot_reached_goal()

# Robust: simulated-time timeout with a condition
def wait_until(cond, sim_clock, timeout_sim_s):
    t0 = sim_clock.now()
    while sim_clock.now() - t0 < timeout_sim_s:
        if cond():
            return True
        sim_clock.wait_step()          # blocks until the next simulation step
    return False

assert wait_until(robot_reached_goal, sim_clock, timeout_sim_s=60.0)
```

**Step 3: Check message ordering.** If the controller reacts to an asynchronous stream, switch the harness to lockstep stepping and observe whether variance disappears.

**Step 4: Check thread and reduction effects.** Fix the simulator and BLAS thread counts to 1; if variance disappears, the cause is an order-dependent reduction or a race in multithreaded code.

**Step 5: Localize with state hashes.** Record per-step state hashes across several failing and passing runs and find the earliest divergence. Examine which quantity (for example, a contact force or sensor sample) differs first.

**Step 6: Lock in the fix.** Add the replay test (same seed twice, exact equality) as a permanent check, so any regression of determinism is detected directly instead of through a flaky navigation outcome.

**Conclusion of the example.** The test moves from "flaky at 3%" to either fully deterministic (replay equality holds) or to a measured, documented noise floor with statistically grounded pass criteria.

### CI Integration

Determinism checks work well as a dedicated, fast CI tier:

```yaml
name: determinism
on: [pull_request]

jobs:
  replay-equality:
    runs-on: ubuntu-24.04
    timeout-minutes: 20
    container:
      image: ghcr.io/example-org/robot-sim@sha256:<digest>
    steps:
      - uses: actions/checkout@v4
      - name: Run scenario twice with the same seed
        shell: bash
        run: |
          source /opt/ros/jazzy/setup.bash
          colcon build --merge-install
          source install/setup.bash
          export OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 PYTHONHASHSEED=0
          python3 tools/run_scenario.py --scenario nominal --seed 42 --out out_a/
          python3 tools/run_scenario.py --scenario nominal --seed 42 --out out_b/
      - name: Compare state hashes
        run: python3 tools/compare_hashes.py out_a/hashes.txt out_b/hashes.txt
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: determinism-artifacts
          path: |
            out_a/
            out_b/
```

Guidelines:

- Run the replay-equality tier on the **same runner type** for both executions, since cross-hardware bitwise equality is not expected.
- Keep a separate tolerance-based or statistical tier for cross-hardware and cross-version comparisons.
- Treat any replay-equality failure as a defect in the pipeline or simulator configuration, not as an acceptable flake.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Seed accepted but never used | Different seeds give identical output | Include a "different seed differs" assertion |
| Single global RNG shared by components | Adding an unrelated random call changes all results | Independent streams from a seed sequence |
| Seeding after objects are constructed | Early random draws are unseeded | Seed at process start, before any construction |
| Wall-clock timeouts in tests | Flaky failures under CI load | Simulated-time timeouts |
| Real-time pacing left on | Results depend on host speed | Disable real-time factor limits for tests |
| Adaptive or render-linked time step | Machine-dependent trajectories | Fixed physics step |
| Free-running asynchronous co-simulation | Message timing varies with load | Lockstep stepping |
| Order-dependent parallel reductions | Last-bit differences that amplify | Deterministic reduction order or engine deterministic mode |
| Unordered container iteration | Order of contacts or bodies differs per run | Sort by stable IDs |
| Mutable image tags or unpinned dependencies | Results change with no code change | Pin digests and lock files |
| Comparing long chaotic trajectories point by point | Spurious failures | Compare aggregate metrics or limit the horizon |
| Cross-hardware bitwise comparison | Fails on CPU or GPU model change | Use tolerance or statistical criteria |
| Aggregating results in arrival order | Statistics differ in last digits | Sort by run index before aggregating |
| Resetting only part of the state | Hidden carry-over between episodes | Reset or restore the complete state, including solver warm-starts |
| Reporting single-run results | Noise mistaken for improvement | Multiple seeds with confidence intervals |

### Practical Checklist

1. Decide the required reproducibility level (bitwise, tolerance, or statistical) per test tier.
2. Use simulated time everywhere and a fixed physics step with an integer number of sub-steps per control period.
3. Prefer lockstep co-simulation for closed-loop tests.
4. Derive all randomness from one recorded master seed with independent per-consumer streams.
5. Seed every library (language runtime, NumPy, deep learning framework, environment, action space), at process start.
6. Fix thread counts and enable deterministic modes where available; know their performance cost.
7. Pin container digests, dependency lock files, models, worlds, and assets by content hash.
8. Write a run manifest for every run and store it with the results.
9. Add a replay-equality test and a "different seed differs" test.
10. Record per-step state hashes to localize divergence quickly.
11. Measure the noise floor by repeating identical runs, and set regression thresholds above it.
12. Use paired, seed-matched statistical comparisons between builds, and report confidence intervals.
13. Aggregate results in a fixed order.
14. Record raw inputs (bags, command logs) so failures can be replayed offline.

**Key Points**

- Determinism means identical inputs produce identical outputs; reproducibility is the broader ability to obtain the same (bitwise, toleranced, or statistical) results again, and the target level should be chosen explicitly.
- Floating-point non-associativity, compiler and library differences, and parallel reduction order mean bitwise results are generally tied to a specific build and hardware.
- Contact-rich and chaotic dynamics amplify tiny numerical differences, so long-horizon point-by-point trajectory comparison is fragile; aggregate metrics are more robust.
- Use simulated time, fixed time steps, and lockstep co-simulation to remove timing as a source of variation.
- Manage randomness through one master seed and independent derived streams, seeded at process start for every library involved.
- Capture the environment (image digest, lock files, asset hashes) and write a run manifest with every run.
- Verify determinism with replay tests, state hashing, golden-run comparisons, and measured noise floors, rather than assuming it.
- When determinism cannot be guaranteed, rely on statistically sound comparisons: multiple seeds, confidence intervals, and paired tests.
- Behavior of specific simulators, drivers, and libraries varies by version and hardware, so confirm guarantees against the documentation of the release in use.

**Conclusion**

Determinism and reproducibility turn simulation results from anecdotes into evidence. The engineering approach has four parts: remove avoidable nondeterminism (wall-clock coupling, unseeded or shared RNGs, unordered iteration, free-running message timing), control the unavoidable parts (floating-point and parallel-reduction effects) through fixed configurations and deterministic modes, capture enough provenance (seeds, versions, hashes, manifests, recordings) to replay any run, and verify the result continuously through replay tests, divergence localization, and noise-floor measurement. Where exact repeatability is not attainable, such as across hardware or on GPU-batched engines, statistically grounded comparisons keep regression detection and scientific claims defensible. Applied consistently, these practices make CI regression suites trustworthy, RL comparisons meaningful, and digital twin validation attributable to modeling error rather than simulator noise.

**Related Topics**

- Scenario generation, domain randomization, and coverage metrics
- Headless, containerized, and parallel simulation execution
- Co-simulation standards and time synchronization (FMI/FMU, HLA)
- Deterministic replay and record-replay debugging tools
- Floating-point error analysis and numerical stability of integrators
- Contact modeling, solver settings, and their effect on sensitivity
- Statistical testing and uncertainty quantification for simulation outputs
- Experiment tracking, artifact versioning, and data lineage
- Sim-to-real transfer and sim-to-sim gap analysis
- Digital twin state estimation, calibration, and model versioning
- Reproducible builds and supply-chain integrity for robotics software
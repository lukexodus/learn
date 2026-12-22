## Headless, Containerized, and Parallel Simulation


### Scope and Motivation

Robotics simulation starts as an interactive tool: a developer opens a GUI, watches a robot move, and tweaks parameters. Production engineering needs simulation to run unattended, repeatably, and at scale. Three techniques make that possible, and they are usually combined:

- **Headless simulation** runs the simulator without an on-screen window or interactive GUI. Physics always runs; rendering (cameras, depth, GPU lidar) is either disabled or performed off-screen.
- **Containerized simulation** packages the simulator, middleware, robot software, assets, and dependencies into an OCI container image (Docker, Podman, containerd) so every run starts from an identical, versioned environment.
- **Parallel simulation** runs many simulation instances or many environments at once, for scenario sweeps, Monte Carlo testing, reinforcement learning (RL), and regression suites.

Typical use cases:

| Use case | Why headless/containerized/parallel matters |
| --- | --- |
| CI regression tests for navigation or manipulation | No display on build agents; identical environment per commit |
| Reinforcement learning | Thousands of environment steps per second needed |
| Scenario coverage (edge cases, fault injection) | Thousands of parameterized runs |
| Digital twin what-if analysis | Many forked futures evaluated concurrently from a state snapshot |
| Cloud/cluster execution | Scheduling on Kubernetes, Slurm, or Ray without per-machine setup |

### Core Concepts and Metrics

**Simulation time vs. wall-clock time.** Simulation time is the clock inside the simulated world, advanced by the solver in fixed or variable steps. Wall-clock time is real elapsed time. Headless simulators can often run faster than real time because no frame pacing or display sync is needed.

**Real-Time Factor (RTF)** measures how fast simulation advances relative to the wall clock:

$$RTF = \frac{\Delta t_{sim}}{\Delta t_{wall}}$$

An RTF of 1.0 means real time, 5.0 means five simulated seconds per wall-clock second, and below 1.0 means slower than real time.

**Throughput** for step-based environments (common in RL) is measured in environment steps per second:

$$\text{SPS} = N_{env} \cdot f_{step}$$

where $N_{env}$ is the number of environments stepped concurrently and $f_{step}$ is the per-environment step rate.

**Wall-clock estimate for a batch of scenarios:**

$$T_{wall} \approx \frac{N_{scen} \cdot T_{sim}}{N_{par} \cdot RTF}$$

For example, 10,000 scenarios of 60 simulated seconds each, run 100 at a time at RTF 5, take $\frac{10000 \cdot 60}{100 \cdot 5} = 1200$ s, or 20 minutes. Real systems deviate because of startup time, scheduling overhead, and contention.

**Middleware refresher.** ROS 2 (Robot Operating System 2) uses DDS (Data Distribution Service) for publish/subscribe transport. Gazebo uses its own transport layer (Gazebo Transport) for simulator-internal messaging. Both affect how isolated parallel instances must be.

### Headless Simulation

#### Physics-only vs. Rendering Sensors

Headless does not automatically mean "no graphics." Two distinct cases exist:

1. **Physics-only headless.** No rendering context at all. This is the fastest mode and is suitable for proprioceptive controllers (joint encoders, IMU, force/torque), planners using ground truth, and most RL on state observations.
2. **Headless with off-screen rendering.** Camera, depth, segmentation, and GPU-based lidar sensors need a graphics context (OpenGL or Vulkan). Without a window, this is provided by:
   - **EGL** (GPU off-screen context, no X server required)
   - **OSMesa** (software rasterization on the CPU; slow but needs no GPU)
   - **A virtual X server** such as Xvfb (X Virtual Framebuffer)

Choosing the right mode early matters because rendering often dominates cost. Disabling or reducing rendering frequently yields the largest speedup, though the magnitude depends on scene complexity and hardware [Unverified for any specific scene].

#### Simulator-Specific Mechanisms

Flags and variables vary by version, so verify against the documentation for the release in use.

| Simulator | Headless mechanism | Off-screen rendering for sensors |
| --- | --- | --- |
| Gazebo (`gz sim`, Garden/Harmonic and later) | `-s` (server only, no GUI) | `--headless-rendering` (EGL) |
| Gazebo Classic | `gzserver` (no GUI client) | Typically requires a virtual display for camera sensors |
| MuJoCo (Python bindings) | No window unless the viewer is launched | `MUJOCO_GL=egl` or `osmesa` before import |
| PyBullet | `p.connect(p.DIRECT)` | Built-in CPU renderer works in DIRECT mode; hardware GL needs a context |
| Webots | `--batch --mode=fast --no-rendering` | Rendering needs a display; commonly paired with Xvfb |
| CARLA | `-RenderOffScreen` (render without a window); `-nullrhi` disables rendering | Camera sensors need rendering enabled |
| NVIDIA Isaac Sim | `headless=True` in `SimulationApp` | RTX renderer runs off-screen; remote viewing via streaming |
| Unity / Unreal-based | `-batchmode -nographics` (Unity), `-RenderOffScreen` (Unreal) | Depends on whether sensor rendering is required |

#### Examples

**Example**: Gazebo headless server with ROS 2 clock bridge

```bash
# Start Gazebo server only, running immediately, with EGL rendering for sensors
gz sim -s -r --headless-rendering -v 2 /worlds/warehouse.sdf &

# Bridge the simulation clock into ROS 2 so nodes can use simulated time
ros2 run ros_gz_bridge parameter_bridge \
  "/clock@rosgraph_msgs/msg/Clock[gz.msgs.Clock" &

# Run the robot stack on simulated time
ros2 launch my_robot_bringup navigation.launch.py use_sim_time:=true
```

The `use_sim_time` parameter makes ROS 2 nodes read time from the `/clock` topic rather than the system clock. Without it, timers, TF (transform) lookups, and timeouts desynchronize from the simulation, especially when RTF differs from 1.0.

**Example**: Gazebo with a bounded number of iterations (batch run)

```bash
gz sim -s -r --headless-rendering --iterations 60000 /worlds/warehouse.sdf
```

The simulator exits after the requested iterations, which is useful for fixed-length scenarios. Flag availability may vary by release.

**Example**: MuJoCo off-screen rendering via EGL

```python
import os
os.environ["MUJOCO_GL"] = "egl"   # must be set BEFORE importing mujoco

import mujoco

model = mujoco.MjModel.from_xml_path("scene.xml")
data = mujoco.MjData(model)
renderer = mujoco.Renderer(model, height=480, width=640)

for _ in range(500):
    mujoco.mj_step(model, data)

renderer.update_scene(data, camera="front")
rgb = renderer.render()   # numpy array (H, W, 3), uint8
print(rgb.shape)
```

**Output**

```text
(480, 640, 3)
```

**Example**: Isaac Sim in headless mode

```python
# Import path depends on version; recent releases use the `isaacsim` package,
# older releases use `omni.isaac.kit`.
from isaacsim import SimulationApp

simulation_app = SimulationApp({"headless": True})

# Isaac Sim extensions must be imported AFTER SimulationApp is created.
# ... build the scene, step the world ...

simulation_app.close()
```

**Example**: Running a GUI-dependent tool under a virtual display

```bash
# -a picks a free display number automatically
xvfb-run -a -s "-screen 0 1280x720x24" ros2 launch my_pkg sim_with_rviz.launch.py
```

#### Debugging Without a Display

- **Record, don't watch.** Log sensor and state data with rosbag2 (the ROS 2 recording format; the MCAP storage plugin is common) and replay it offline in RViz or Foxglove.
- **Dump frames.** Save camera images or short videos at a low rate on failure.
- **Remote streaming.** Some simulators offer built-in streaming (for example, WebRTC in Isaac Sim), and VNC or noVNC can expose a virtual display for ad-hoc inspection.
- **Reproduce locally.** Because the container is identical, run the same image with a GUI (X11 forwarding or a streaming client) and the same seed to reproduce a CI failure.

### Containerized Simulation

#### Why Containers

- **Reproducibility:** pinned OS, ROS distribution, simulator version, and libraries.
- **Isolation:** per-run filesystem, process tree, and (optionally) network namespace.
- **Portability:** the same image runs on a laptop, CI runner, and GPU cluster.
- **Scalability:** orchestrators schedule thousands of identical containers.

Containers share the host kernel and, for GPU work, the host driver. They do not provide full hardware abstraction, so GPU and driver compatibility is still a hard constraint.

#### Image Design Principles

1. **Layer by change frequency.** System packages first, then third-party dependencies, then your workspace source, so rebuilds are cheap.
2. **Use multi-stage builds.** Compile in a build stage and copy only install artifacts into a slim runtime stage.
3. **Pin versions.** Reference base images by digest (`image@sha256:...`) for strict reproducibility; tags are mutable.
4. **Run as a non-root user** where possible.
5. **Use a proper init process** (`docker run --init`, or `tini` as the entrypoint) so signals are forwarded and zombie processes are reaped. Simulators often spawn child processes.
6. **Separate concerns.** Prefer one image for the simulator and one for the robot software when they have different dependency stacks, linked by the network.

**Example**: Multi-stage Dockerfile for a ROS 2 + Gazebo headless runtime

```dockerfile
# ---------- build stage ----------
FROM ros:jazzy-ros-base AS build
SHELL ["/bin/bash", "-c"]
RUN apt-get update && apt-get install -y --no-install-recommends \
      python3-colcon-common-extensions python3-rosdep \
    && rm -rf /var/lib/apt/lists/*
WORKDIR /ws
COPY src ./src
RUN source /opt/ros/jazzy/setup.bash \
 && rosdep install --from-paths src --ignore-src -y \
 && colcon build --merge-install --cmake-args -DCMAKE_BUILD_TYPE=Release

# ---------- runtime stage ----------
FROM ros:jazzy-ros-base AS runtime
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
      ros-jazzy-ros-gz \
      libegl1 libglvnd0 libgl1 libgl1-mesa-dri libegl-mesa0 \
      xvfb tini \
    && rm -rf /var/lib/apt/lists/*

# NVIDIA runtime hints (used only when the NVIDIA Container Toolkit is present)
ENV NVIDIA_VISIBLE_DEVICES=all \
    NVIDIA_DRIVER_CAPABILITIES=compute,utility,graphics

RUN useradd -m -u 1000 sim
COPY --from=build /ws/install /opt/robot
COPY worlds /worlds
COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
USER sim
WORKDIR /home/sim
ENTRYPOINT ["/usr/bin/tini", "--", "/usr/local/bin/entrypoint.sh"]
CMD ["gz", "sim", "-s", "-r", "--headless-rendering", "/worlds/warehouse.sdf"]
```

```bash
#!/usr/bin/env bash
# entrypoint.sh
set -eo pipefail
source /opt/ros/jazzy/setup.bash
source /opt/robot/setup.bash
exec "$@"
```

Package names and distribution pairings (for example, ROS 2 Jazzy with Gazebo Harmonic) are version-dependent. Confirm them for the target release.

#### GPU Access

For GPU-accelerated physics or rendering inside containers on NVIDIA hardware:

- Install the **NVIDIA Container Toolkit** on the host and run with `--gpus all` (or `--gpus device=N`).
- Set `NVIDIA_DRIVER_CAPABILITIES` to include `graphics` for EGL/OpenGL/Vulkan rendering and `compute` for CUDA. The default capability set may omit graphics.
- The host driver version must be compatible with the CUDA and graphics libraries the container expects.

```bash
docker run --rm --gpus all \
  -e NVIDIA_DRIVER_CAPABILITIES=compute,utility,graphics \
  registry.example.com/robotics/sim:1.4.2 \
  gz sim -s -r --headless-rendering /worlds/warehouse.sdf
```

#### Networking and Middleware Isolation

Parallel instances must not accidentally talk to each other.

- **Default bridge networking** gives each container its own network namespace, so DDS and Gazebo Transport discovery traffic does not leak between containers. It may also prevent legitimate discovery between a simulator container and a controller container, because multicast behavior varies by network driver and platform.
- **Shared network namespace** (Docker `--network container:<name>`, Compose `network_mode: "service:<name>"`, or containers in the same Kubernetes pod) lets a simulator and controller communicate over localhost robustly.
- **Host networking** (`--network host`) shares the host's namespace, so concurrent runs can collide. Isolate them with:
  - `ROS_DOMAIN_ID` (integer domain partitioning for ROS 2 DDS; keep values within the range your DDS vendor and OS permit, commonly 0 to 101)
  - `GZ_PARTITION` (partition name for Gazebo Transport)
  - Automatic-discovery restrictions such as localhost-only discovery, where the ROS 2 distribution supports it
- **Shared memory.** Some DDS implementations use shared-memory transports. Across containers this may require `--ipc=host` or a shared `/dev/shm`; otherwise they fall back to UDP. Behavior varies by vendor and version.

**Example**: Docker Compose with a simulator and a controller sharing a network namespace

```yaml
services:
  sim:
    image: registry.example.com/robotics/sim:1.4.2
    init: true
    command: ["gz", "sim", "-s", "-r", "--headless-rendering", "/worlds/warehouse.sdf"]
    environment:
      GZ_PARTITION: run1
      NVIDIA_DRIVER_CAPABILITIES: compute,utility,graphics
    deploy:
      resources:
        reservations:
          devices:
            - driver: nvidia
              count: 1
              capabilities: [gpu]
    volumes:
      - ./results:/results

  controller:
    image: registry.example.com/robotics/controller:1.4.2
    init: true
    depends_on: [sim]
    network_mode: "service:sim"    # share the simulator's network namespace
    environment:
      GZ_PARTITION: run1
      ROS_DOMAIN_ID: "7"
      USE_SIM_TIME: "true"
    volumes:
      - ./results:/results
```

#### Lifecycle and Hardening

- **Resource limits:** `--cpus`, `--memory`, and `--cpuset-cpus` prevent one run from starving others and make timing more predictable.
- **Read-only root filesystem** with explicit writable volumes (`--read-only`, `--tmpfs /tmp`) limits side effects.
- **Timeouts and kill policy:** every run needs a wall-clock deadline. Simulations can hang on deadlocks, asset-loading failures, or runaway physics.
- **Cleanup:** use `--rm` and, in orchestrators, TTL policies so finished containers do not accumulate.
- **Licensing:** commercial simulators may require license servers reachable from the container network, and some have redistribution restrictions on container images. Verify each product's terms.

### Parallel Simulation

#### Taxonomy of Parallelism

```mermaid
flowchart TD
    P[Parallel Simulation] --> A[Process-level: many independent simulator instances]
    P --> B[Vectorized environments: N envs per worker process]
    P --> C[GPU-batched physics: thousands of envs in one process]
    P --> D[Distributed: cluster scheduling across nodes]
    A --> A1[Scenario sweeps, regression tests]
    B --> B1[Gymnasium AsyncVectorEnv, SubprocVecEnv]
    C --> C1[Isaac Lab, MuJoCo MJX, Brax, ManiSkill]
    D --> D1[Kubernetes Jobs, Ray, Slurm]
```

| Level | Unit of parallelism | Strengths | Limits |
| --- | --- | --- | --- |
| Process-level | Whole simulator instance (container) | Works with any simulator; strong isolation | Startup overhead; high memory per instance |
| Vectorized envs | Env objects in subprocesses | Simple API for RL | Inter-process communication (IPC) overhead; CPU-bound |
| GPU-batched | Environment batch on the accelerator | Highest throughput for supported physics | Limited to engines and models supported; less flexible for custom middleware |
| Distributed | Many nodes | Scales beyond one machine | Scheduling, networking, data aggregation complexity |

#### Performance Models

**Amdahl's law** bounds speedup from parallelizing a fraction $p$ of a workload across $N$ workers:

$$S(N) = \frac{1}{(1 - p) + \frac{p}{N}}$$

Parallel efficiency is $E(N) = S(N)/N$. With $p = 0.95$ and $N = 16$, $S \approx 9.1$ and $E \approx 0.57$. Serial portions such as image pull, world load, result aggregation, and a shared GPU limit scaling.

**Resource-bound concurrency.** The number of simultaneous instances on one host is bounded by the scarcest resource:

$$N_{max} = \min\left(\left\lfloor \frac{C}{c} \right\rfloor,\ \left\lfloor \frac{M}{m} \right\rfloor,\ \left\lfloor G \cdot s \right\rfloor\right)$$

where $C$ and $M$ are host cores and memory, $c$ and $m$ are per-instance cores and memory, $G$ is the GPU count, and $s$ is the number of instances each GPU can sustain (a measured value). Beyond the physical core count, throughput commonly plateaus or declines from contention [Inference]. Benchmark on your own hardware.

**Statistical sizing for scenario sweeps.** To estimate a mean metric (for example, time-to-goal) with margin $\epsilon$ at confidence given by $z$ (1.96 for 95%), with standard deviation $\sigma$:

$$N \ge \left(\frac{z \sigma}{\epsilon}\right)^2$$

For rare failures, the "rule of three" says that if $N$ independent runs show zero failures, the 95% upper bound on the failure probability is approximately $3/N$. Demonstrating a failure rate below $10^{-3}$ therefore needs roughly 3,000 independent failure-free runs. Independence requires properly randomized seeds and scenario parameters.

#### Process-Level Orchestration

The following orchestrator launches containers across multiple GPUs. Each run gets a unique seed, an isolated Gazebo partition, resource limits, a timeout, and its own output directory. A queue of GPU "slots" keeps load balanced even when runs finish at different times.

**Example**: Python orchestrator for a scenario sweep

```python
#!/usr/bin/env python3
import json
import pathlib
import queue
import subprocess
import uuid
from concurrent.futures import ThreadPoolExecutor, as_completed

IMAGE = "registry.example.com/robotics/sim@sha256:<digest>"
OUT = pathlib.Path("results").resolve()
N_GPUS = 4
SLOTS_PER_GPU = 3          # measured, not guessed: benchmark first
TIMEOUT_S = 900
BASE_SEED = 20260101

# A pool of "slots"; each slot is the GPU index it occupies.
slots: "queue.Queue[int]" = queue.Queue()
for gpu in range(N_GPUS):
    for _ in range(SLOTS_PER_GPU):
        slots.put(gpu)

def run_one(idx: int, scenario: dict) -> dict:
    gpu = slots.get()                       # blocks until a slot is free
    name = f"sim-{idx:05d}-{uuid.uuid4().hex[:6]}"
    run_dir = OUT / f"run_{idx:05d}"
    run_dir.mkdir(parents=True, exist_ok=True)
    scenario = {**scenario, "seed": BASE_SEED + idx}
    (run_dir / "scenario.json").write_text(json.dumps(scenario))

    cmd = [
        "docker", "run", "--rm", "--init", "--name", name,
        "--gpus", f"device={gpu}",
        "--cpus", "4", "--memory", "8g",
        "-e", f"SEED={scenario['seed']}",
        "-e", f"GZ_PARTITION={name}",
        "-e", "NVIDIA_DRIVER_CAPABILITIES=compute,utility,graphics",
        "-v", f"{run_dir}:/results",
        IMAGE, "run_scenario", "--config", "/results/scenario.json",
    ]
    status = "unknown"
    try:
        proc = subprocess.run(cmd, timeout=TIMEOUT_S,
                              capture_output=True, text=True)
        status = "passed" if proc.returncode == 0 else "failed"
        (run_dir / "stdout.log").write_text(proc.stdout)
        (run_dir / "stderr.log").write_text(proc.stderr)
    except subprocess.TimeoutExpired:
        subprocess.run(["docker", "kill", name], capture_output=True)
        status = "timeout"
    finally:
        slots.put(gpu)                      # release the slot
    return {"index": idx, "seed": scenario["seed"], "status": status}

def main():
    scenarios = [{"payload_kg": kg, "friction": mu}
                 for kg in (0, 5, 10, 20) for mu in (0.3, 0.6, 0.9)]
    scenarios *= 10                         # replicate with different seeds
    results = []
    with ThreadPoolExecutor(max_workers=N_GPUS * SLOTS_PER_GPU) as pool:
        futures = [pool.submit(run_one, i, s) for i, s in enumerate(scenarios)]
        for f in as_completed(futures):
            results.append(f.result())
    OUT.mkdir(exist_ok=True)
    with open(OUT / "summary.jsonl", "w") as fh:
        for r in sorted(results, key=lambda r: r["index"]):
            fh.write(json.dumps(r) + "\n")
    counts = {}
    for r in results:
        counts[r["status"]] = counts.get(r["status"], 0) + 1
    print(counts)

if __name__ == "__main__":
    main()
```

**Output** (illustrative)

```text
{'passed': 117, 'failed': 2, 'timeout': 1}
```

Key design points:

- **One seed per run, derived deterministically** (`BASE_SEED + idx`) so any failure is reproducible by re-running that index.
- **Failures are data.** Write logs and exit status for every run and aggregate afterward.
- **Always enforce timeouts**, and always kill by container name on timeout, because killing only the client process may leave the container running.

For stronger statistical independence, derive seeds with a seed-sequence generator (for example, NumPy's `SeedSequence.spawn`) rather than adjacent integers.

#### Vectorized Environments for Reinforcement Learning

Vectorized environments wrap $N$ environments behind a batched interface: `step(actions)` takes an array of $N$ actions and returns batched observations, rewards, and termination flags.

**Example**: Gymnasium asynchronous vector environment (one subprocess per env)

```python
import gymnasium as gym
from gymnasium.vector import AsyncVectorEnv

def make_env():
    return gym.make("Ant-v5")   # requires the MuJoCo extra for Gymnasium

if __name__ == "__main__":
    envs = AsyncVectorEnv([make_env for _ in range(16)])
    obs, info = envs.reset(seed=1234)   # int seed is expanded per sub-environment
    for _ in range(1000):
        actions = envs.action_space.sample()
        obs, rew, terminated, truncated, info = envs.step(actions)
    envs.close()
```

The `if __name__ == "__main__":` guard is required on platforms that use the "spawn" multiprocessing start method. Environment IDs and versions (such as `Ant-v5`) depend on the installed library version.

Practical notes:

- Set `OMP_NUM_THREADS=1` (and similar for MKL/BLAS) in worker processes to prevent each worker from spawning its own thread pool and oversubscribing cores.
- Autoreset behavior at episode boundaries differs between library versions. Check the documentation for the installed version when computing returns.
- Subprocess IPC overhead grows with observation size. For image observations, shared-memory buffers (supported by some vector-env implementations) reduce copies.

#### GPU-Batched Simulation

GPU-batched engines hold the state of thousands of environments as tensors on the accelerator and step them together, avoiding per-environment process overhead and CPU–GPU transfers for state.

**Example**: Batched MuJoCo rollouts with MJX (JAX backend)

```python
import jax
import mujoco
from mujoco import mjx

m = mujoco.MjModel.from_xml_path("robot.xml")
d = mujoco.MjData(m)
mx = mjx.put_model(m)
dx = mjx.put_data(m, d)

def randomize(rng):
    noise = 0.01 * jax.random.normal(rng, dx.qpos.shape)
    return dx.replace(qpos=dx.qpos + noise)

rngs = jax.random.split(jax.random.PRNGKey(0), 4096)
batch = jax.vmap(randomize)(rngs)                # 4096 independent states

# Vectorize the step over the batch dimension; the model is shared (in_axes=None)
step = jax.jit(jax.vmap(mjx.step, in_axes=(None, 0)))

for _ in range(1000):
    batch = step(mx, batch)

print(batch.qpos.shape)
```

**Output**

```text
(4096, <nq>)
```

Here `<nq>` stands for the number of generalized position coordinates in the model. For longer rollouts, `jax.lax.scan` compiles the loop and avoids Python overhead per step. Isaac Lab (built on Isaac Sim and PhysX) follows the same principle with many environments per GPU process, typically launched in headless mode:

```bash
# Script path and task names vary by Isaac Lab release; consult its documentation
./isaaclab.sh -p <path-to-training-script> --task <TaskName> --headless --num_envs 4096
```

Trade-offs of GPU batching:

- Supported physics features, contact models, and sensors are narrower than in general-purpose simulators, and some features may have different fidelity [verify per engine].
- Custom middleware integration (for example, running the full ROS 2 stack per environment) is generally impractical at this scale. Training environments therefore usually use simplified interfaces, and a final validation stage runs the full stack in process-level parallel simulation.
- Differences between the training physics and the validation simulator are a common source of sim-to-sim gaps.

#### Distributed Execution on Kubernetes

Kubernetes Jobs with **indexed completion** give each pod a stable index (exposed as the `JOB_COMPLETION_INDEX` environment variable), which maps cleanly to a scenario ID and seed.

**Example**: Indexed Job for a 500-scenario sweep

```yaml
apiVersion: batch/v1
kind: Job
metadata:
  name: sim-sweep
spec:
  completions: 500
  parallelism: 50
  completionMode: Indexed
  backoffLimit: 20
  activeDeadlineSeconds: 7200
  ttlSecondsAfterFinished: 3600
  template:
    spec:
      restartPolicy: Never
      containers:
        - name: sim
          image: registry.example.com/robotics/sim@sha256:<digest>
          command: ["/bin/bash", "-lc"]
          args:
            - >
              run_scenario
              --index "$JOB_COMPLETION_INDEX"
              --seed $((20260101 + JOB_COMPLETION_INDEX))
              --out "/results/$JOB_COMPLETION_INDEX"
          env:
            - name: NVIDIA_DRIVER_CAPABILITIES
              value: compute,utility,graphics
          resources:
            requests: { cpu: "4", memory: 8Gi }
            limits:   { cpu: "4", memory: 8Gi, nvidia.com/gpu: 1 }
          volumeMounts:
            - { name: results, mountPath: /results }
      volumes:
        - name: results
          persistentVolumeClaim: { claimName: sim-results }
```

Notes:

- GPU scheduling requires the NVIDIA device plugin (or GPU Operator) in the cluster.
- To place multiple simulation pods on one physical GPU, options include time-slicing, NVIDIA MPS (Multi-Process Service), and MIG (Multi-Instance GPU) partitioning on supported hardware. They differ in isolation and performance. Time-slicing typically gives no memory isolation, and its throughput impact should be benchmarked [Inference].
- Per-index retry policies (such as `backoffLimitPerIndex`) depend on the Kubernetes version.
- Higher-level frameworks such as Ray or Slurm job arrays are alternatives when the cluster is not Kubernetes-based.

#### Resource Contention

- **CPU pinning and NUMA.** Pinning each instance to dedicated cores (`--cpuset-cpus`) reduces jitter and cache contention, which matters for both throughput and determinism.
- **Memory.** Simulators with large assets or RTX rendering can consume several GB each. Out-of-memory kills appear as unexplained container exits, so check exit code 137.
- **Disk and logging I/O.** High-rate rosbag recording from many instances can saturate storage. Record only needed topics, compress, and write to local scratch before uploading.
- **Image pulls.** Pre-pull images on nodes or use a local registry cache so startup is not dominated by downloads.

### Architecture Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" role="img" aria-label="Parallel containerized simulation architecture">
<title>Parallel Containerized Simulation Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="390" fill="#fafafa" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#222222">Parallel Containerized Simulation Architecture (svg_diagram)</text>
<rect x="290" y="44" width="180" height="50" rx="6" fill="#dbe9ff" stroke="#3366aa" />
<text x="380" y="66" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#222222">Orchestrator / Scheduler</text>
<text x="380" y="84" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">CI, K8s Job, Ray, Slurm</text>
<line x1="350" y1="94" x2="150" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="94" x2="380" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="410" y1="94" x2="610" y2="150" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="150" width="220" height="130" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="150" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Container 0 (seed = s + 0, GPU 0)</text>
<rect x="55" y="182" width="190" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="150" y="206" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Headless sim server</text>
<rect x="55" y="228" width="190" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="150" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Controller / agent under test</text>
<rect x="270" y="150" width="220" height="130" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="380" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Container 1 (seed = s + 1, GPU 1)</text>
<rect x="285" y="182" width="190" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="380" y="206" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Headless sim server</text>
<rect x="285" y="228" width="190" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="380" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Controller / agent under test</text>
<rect x="500" y="150" width="220" height="130" rx="6" fill="#eef7ee" stroke="#4a8a4a" />
<text x="610" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Container N (seed = s + N, GPU k)</text>
<rect x="515" y="182" width="190" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="610" y="206" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Headless sim server</text>
<rect x="515" y="228" width="190" height="38" rx="4" fill="#ffffff" stroke="#4a8a4a" />
<text x="610" y="252" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Controller / agent under test</text>
<line x1="150" y1="280" x2="320" y2="326" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="280" x2="380" y2="326" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="610" y1="280" x2="440" y2="326" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="240" y="326" width="280" height="44" rx="6" fill="#fff2d9" stroke="#b07a1a" />
<text x="380" y="346" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#222222">Artifact store</text>
<text x="380" y="362" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#222222">metrics, rosbag2 (MCAP), logs, exit codes</text>
</svg>

The following sequence shows the lockstep interaction between a simulator and a controller inside one run:

```mermaid
sequenceDiagram
    participant O as Orchestrator
    participant S as Sim Server
    participant C as Controller
    O->>S: start(world, seed, limits)
    O->>C: start(config, use_sim_time)
    loop every control tick
        S->>C: sensor data and clock
        C->>S: actuator commands
        S->>S: advance physics by fixed dt
    end
    S->>O: metrics, artifacts, exit code
```

### Determinism and Reproducibility

Parallel and containerized runs are only useful for regression testing if results are reproducible, or at least statistically stable. Sources of nondeterminism:

| Source | Mitigation |
| --- | --- |
| Unseeded random number generators (sim, controller, scenario generator) | Seed every RNG from a single recorded run seed |
| Wall-clock coupling (`sleep`, system-time timers) | Use simulation time everywhere (`use_sim_time`, simulated clock) |
| Asynchronous message delivery (DDS, threads) | Use lockstep stepping or tolerate bounded jitter in assertions |
| Multithreaded physics and floating-point reduction order | Fix thread counts; accept that bitwise reproducibility across hardware is generally not guaranteed |
| GPU atomics and nondeterministic kernels | Enable deterministic modes where offered; otherwise validate statistically |
| Variable step sizes | Use a fixed physics step |
| Unpinned dependencies and assets | Pin image digests, asset versions, and lock files |

Identical results across different CPU or GPU models are generally not guaranteed. Treat bitwise reproducibility as a property of a fixed image on fixed hardware, and rely on statistical thresholds for cross-hardware checks.

**Lockstep stepping.** Instead of letting the simulator free-run, a harness can advance it a fixed number of steps per control tick. In Gazebo, world control is available as a service:

```bash
# Pause-step: advance 100 physics iterations, then wait (behavior and message
# fields can vary by Gazebo release)
gz service -s /world/default/control \
  --reqtype gz.msgs.WorldControl --reptype gz.msgs.Boolean \
  --timeout 3000 --req 'multi_step: 100'
```

**Run manifest.** Record the following alongside each run's results so any outcome can be traced and replayed:

```json
{
  "image_digest": "sha256:...",
  "git_sha": "a1b2c3d",
  "world": "warehouse.sdf",
  "seed": 20260117,
  "physics_dt": 0.001,
  "scenario": {"payload_kg": 10, "friction": 0.6},
  "host": {"gpu": "<model>", "driver": "<version>"}
}
```

### CI/CD Integration

**Testing tiers for robotics software:**

1. **Unit tests** with no simulator.
2. **Headless physics-only software-in-the-loop (SIL)**, which is fast and runs on any CPU runner.
3. **Headless with off-screen rendering**, which needs EGL, Xvfb, or a GPU runner.
4. **Large scenario sweeps** on a cluster, typically nightly or pre-release.
5. **Hardware-in-the-loop** and field tests.

Standard hosted CI runners typically have no GPU. GPU-dependent stages usually need self-hosted or GPU-enabled runners.

**Example**: GitHub Actions matrix over scenarios

```yaml
name: sim-regression
on: [pull_request]

jobs:
  sim:
    runs-on: ubuntu-24.04
    timeout-minutes: 30
    container:
      image: ghcr.io/example-org/robot-sim:1.4.2
    strategy:
      fail-fast: false
      matrix:
        scenario: [nominal, sensor_dropout, slippery_floor, crowded_aisle]
    steps:
      - uses: actions/checkout@v4
      - name: Build
        shell: bash
        run: |
          source /opt/ros/jazzy/setup.bash
          colcon build --merge-install
      - name: Run scenario
        shell: bash
        run: |
          source /opt/ros/jazzy/setup.bash
          source install/setup.bash
          xvfb-run -a python3 tools/run_scenario.py \
            --scenario ${{ matrix.scenario }} --seed 42 --out out/
      - name: Evaluate metrics
        run: python3 tools/check_metrics.py out/metrics.json --thresholds ci/thresholds.yaml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: sim-${{ matrix.scenario }}
          path: out/
```

Guidelines for stable simulation tests:

- **Assert on simulated time and conditions, not wall-clock sleeps.** Wait for "robot reached the goal region" with a simulated-time timeout.
- **Define quantitative pass criteria** (collision count, path deviation, time-to-goal percentile) with tolerances, rather than comparing exact trajectories.
- **Keep failing artifacts** (logs, bag files, video frames, the run manifest) via `if: always()` uploads.
- **Quarantine flaky scenarios** and track their failure rate, because a flake in a headless run often signals real nondeterminism or a timing assumption.

### Observability

Monitor both the simulation's health and the infrastructure:

- **Per-run metrics:** RTF, step time, sensor publish rates, controller loop latency, simulated-time duration, and termination reason.
- **Infrastructure metrics:** container CPU and memory (`docker stats`, cAdvisor), GPU utilization and memory (`nvidia-smi`, DCGM exporter), disk throughput, and queue depth.
- **Alerting on stalls:** if simulated time does not advance for a threshold period, kill and mark the run `stalled` rather than waiting for the global timeout.
- **Structured logs:** emit JSON lines with run ID, seed, and image version so that logs from thousands of runs can be filtered and joined.
- **Exit-code discipline:** map distinct outcomes (`0` pass, `1` assertion failure, `2` simulator crash, `3` timeout) so aggregation does not require log parsing.

### Digital Twin Considerations

In a digital twin workflow, a simulation mirrors a physical asset (for example, a robotic cell or a fleet) and is kept aligned with telemetry. Headless, containerized, parallel execution enables several patterns:

- **What-if forks.** Snapshot the twin's current state (some engines provide state get/set APIs, such as MuJoCo's `mj_getState`/`mj_setState`), then launch many parallel containers, each applying a different candidate action or fault, and compare predicted outcomes.
- **Always-on cloud twins.** A containerized headless twin consumes telemetry streams, runs continuously, and exposes metrics. Its clock handling must be explicit: it either follows real time (RTF near 1.0, synchronized to incoming data) or runs in accelerated mode for predictions.
- **Calibration sweeps.** Run parallel simulations over uncertain parameters (friction, payload, latency) and fit them to observed data.
- **Time synchronization.** Mixing real telemetry timestamps with simulated time requires a clear policy: which clock is authoritative, how late or out-of-order data is handled, and how drift is bounded.
- **Fidelity management.** A cheaper headless physics-only twin can screen many candidates, with a higher-fidelity rendered simulation reserved for the finalists.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Camera sensors silently produce no data in headless mode | Empty image topics, perception tests fail | Enable off-screen rendering (EGL, Xvfb) and confirm the container has `graphics` capability |
| Missing `use_sim_time` | TF extrapolation errors, timers fire at the wrong rate | Set simulated time on every node and bridge `/clock` |
| Parallel runs interfering | Cross-talk between instances, phantom messages | Isolate with separate network namespaces, `ROS_DOMAIN_ID`, `GZ_PARTITION` |
| Thread oversubscription | Throughput drops when adding workers | Limit BLAS/OpenMP threads per worker, pin CPUs, match worker count to cores |
| GPU memory exhaustion | Sporadic crashes at high concurrency | Cap instances per GPU based on measured peak memory |
| Zombie simulators | Leaked processes or containers after timeouts | `--init`/`tini`, kill by container name, TTL cleanup |
| Using mutable tags | Results change between runs with no code change | Pin image digests |
| Reporting only averages | Rare failures hidden | Report failure counts, percentiles, and confidence bounds |
| Treating GPU-batched training physics as ground truth | Policies fail when moved to the full simulator | Validate in the full-stack simulator before deployment |
| Large result volumes | Slow aggregation, full disks | Record selectively, compress, and upload from local scratch |

### Practical Checklist

1. Decide whether the test needs rendered sensors; if not, run physics-only.
2. Build a pinned, multi-stage image with a proper init process and a non-root user.
3. Choose the rendering path (EGL, OSMesa, Xvfb) and verify it inside the container.
4. Use simulated time throughout and a fixed physics step.
5. Seed every RNG from one recorded seed; write a run manifest.
6. Isolate concurrent instances (network namespace, domain ID, partition).
7. Set CPU, memory, GPU, and wall-clock limits per run.
8. Benchmark instances per GPU and per host before scaling out.
9. Emit structured metrics and map outcomes to distinct exit codes.
10. Upload artifacts even on failure, and gate merges on quantitative thresholds.

**Key Points**

- Headless means no GUI; it does not necessarily mean no rendering. Sensor rendering needs EGL, OSMesa, or a virtual display.
- Real-Time Factor ($RTF = \Delta t_{sim}/\Delta t_{wall}$) and steps per second are the primary throughput metrics, and headless operation often raises both.
- Containers provide reproducible environments, but GPU and driver compatibility with the host remains a constraint.
- Parallelism exists at several levels (process-level, vectorized, GPU-batched, distributed). Choose based on simulator support, fidelity needs, and middleware requirements.
- Amdahl's law and resource-bound concurrency limit scaling, so measure rather than assume.
- Isolation of middleware (DDS domain, Gazebo partition, network namespace) is essential when many instances share a host.
- Determinism requires simulated time, fixed steps, controlled seeds, and pinned dependencies. Cross-hardware bitwise reproducibility is generally not guaranteed.
- Treat timeouts, cleanup, and structured result capture as part of the design.

**Conclusion**

Headless, containerized, and parallel execution turns a simulator from an interactive visualization tool into a scalable test and training platform. Headless operation removes the dependency on a display and cuts rendering cost; containers make each run reproducible and portable; parallelism converts hours of serial testing into minutes and provides the statistical power needed to measure rare failures. Reliable results depend on the surrounding engineering: simulated-time discipline, seed management, isolation between instances, resource limits, observability, and explicit pass/fail criteria. Combined, these practices support CI regression testing, large-scale RL, scenario coverage analysis, and digital twin what-if evaluation.

**Related Topics**

- Software-in-the-loop (SIL) and hardware-in-the-loop (HIL) testing strategies
- Scenario generation, domain randomization, and coverage metrics
- Sim-to-real transfer and sim-to-sim gap analysis
- GPU-accelerated physics engines (PhysX, MJX, Warp-based simulators)
- ROS 2 `launch_testing` and simulation-based integration tests
- Kubernetes GPU scheduling (device plugins, MIG, MPS, time-slicing)
- Rosbag2 and MCAP data pipelines, Foxglove-based offline analysis
- Time synchronization and co-simulation (FMI/FMU, HLA)
- Telemetry ingestion and state estimation for digital twins
- Experiment tracking and artifact management (run manifests, metrics stores)
- Container supply-chain security and image signing
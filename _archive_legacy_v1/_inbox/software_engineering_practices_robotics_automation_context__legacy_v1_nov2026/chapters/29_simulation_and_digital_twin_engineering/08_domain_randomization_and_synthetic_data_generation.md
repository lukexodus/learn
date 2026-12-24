## Domain Randomization and Synthetic Data Generation


### Scope and Motivation

**Domain randomization (DR)** is a family of techniques that deliberately varies simulator parameters (appearance, physics, sensing, timing, scene layout) across training episodes or generated samples, so that a learned model or controller sees a *distribution* of simulated worlds instead of one fixed world. The intent is that the real world looks, to the model, like one more sample from that distribution. **Synthetic data generation (SDG)** is the broader practice of producing labeled training, validation, and test data from simulation or procedural pipelines, typically for perception models (detection, segmentation, pose estimation, depth) but also for learned dynamics, grasping, and navigation.

The two are tightly linked. SDG supplies the volume and the free ground-truth labels (bounding boxes, masks, depth, 6-DoF poses, contact states) that real data collection makes expensive. DR supplies the diversity that stops a model trained on that data from overfitting to the simulator's particular look and behavior.

**Key Points**

- Randomization is a *robustness* strategy: it widens the training distribution so the real domain is covered. It does not remove the sim-to-real gap, it makes the learner tolerant of it.
- Randomization applies along several axes: **visual** (textures, lighting, camera, distractors), **geometric** (object shapes, scale, placement), **physical** (mass, friction, damping, actuator gains), **sensor** (noise, latency, dropouts), and **task** (initial states, goals, disturbances).
- Ranges are the central design variable. Too narrow misses reality, too wide makes the problem infeasible or yields overly conservative policies. Ranges should be grounded in measurements of the real system, not guessed.
- Two main philosophies exist: **photorealism-driven** pipelines that try to match real appearance, and **randomization-driven** pipelines that rely on diversity and structured variation. Practical systems combine both, often with a small amount of real data.
- Procedural and structured scene generation (physically plausible object placement, context-aware layouts) usually outperforms unstructured random pasting for downstream accuracy.
- Curriculum and adaptive methods (automatic domain randomization, learned sampling distributions) adjust ranges during training based on performance.
- Labels from simulation are exact only with respect to the simulated scene. Annotation conventions (occlusion handling, truncation, amodal vs visible masks) must match how the real evaluation labels are defined.
- Evaluate on **real held-out data**. Synthetic validation scores alone are not evidence of real-world performance.
- Simulator features, randomization APIs, and defaults vary by tool and version, so verify against current documentation.

### Conceptual Framework

#### Formal View

Let a simulator be parameterized by $\xi$ (a vector of appearance, physics, sensor, and scene parameters). A standard training objective optimizes performance in one fixed simulator $\xi_0$. Domain randomization instead optimizes expected performance over a distribution $p(\xi)$:

$$\theta^{*} = \arg\max_{\theta}\; \mathbb{E}_{\xi \sim p(\xi)}\Big[ J(\pi_\theta; \xi) \Big]$$

where $J(\pi_\theta;\xi)$ is the task performance (return, accuracy) of the model or policy $\pi_\theta$ in simulator instance $\xi$. If the real world corresponds to some parameter $\xi_{\text{real}}$ with $p(\xi_{\text{real}})>0$ (the real world is "inside" the support of the distribution), the trained model is expected to perform reasonably there.

A robust variant optimizes the worst case over an uncertainty set $\Xi$:

$$\theta^{*} = \arg\max_{\theta}\; \min_{\xi \in \Xi} J(\pi_\theta; \xi)$$

Average-case DR is usually easier to optimize and less conservative. Worst-case or risk-sensitive objectives (for example, optimizing a lower quantile of $J$) protect against rare bad draws but produce more cautious behavior.

#### Why It Works (and When It Does Not)

- **Invariance learning:** If a nuisance factor (texture, lighting) varies randomly and independently of the label, the model is pushed to ignore it.
- **Coverage:** If the real world lies within the randomized support, the model has effectively seen it.
- **Failure modes:** If a real factor is *outside* the support, or if randomization destroys information the task needs (for example, randomizing the color of an object whose color is the label), performance drops. Randomizing a factor that is truly constant in deployment spends capacity and can hurt.

A useful practical rule: randomize what you are **uncertain** about and what **varies** in deployment, and keep fixed what you **know** and what carries task information.

### Randomization Taxonomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 520" width="940" height="520" font-family="sans-serif" font-size="13">
<title>Randomization Axes and Data Pipeline (svg_diagram)</title>
<text x="470" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Randomization Axes and Data Pipeline (svg_diagram)</text>
<rect x="300" y="46" width="340" height="56" rx="8" fill="#e8eaf6" stroke="#3949ab" />
<text x="470" y="70" text-anchor="middle" font-weight="bold" fill="#1a237e">Parameter distribution p(ξ)</text>
<text x="470" y="90" text-anchor="middle" fill="#1a237e">ranges grounded in real measurements</text>
<line x1="470" y1="102" x2="95" y2="150" stroke="#555" marker-end="url(#arr5)" />
<line x1="470" y1="102" x2="280" y2="150" stroke="#555" marker-end="url(#arr5)" />
<line x1="470" y1="102" x2="470" y2="150" stroke="#555" marker-end="url(#arr5)" />
<line x1="470" y1="102" x2="660" y2="150" stroke="#555" marker-end="url(#arr5)" />
<line x1="470" y1="102" x2="845" y2="150" stroke="#555" marker-end="url(#arr5)" />
<rect x="10" y="150" width="170" height="86" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="95" y="176" text-anchor="middle" font-weight="bold" fill="#0d47a1">Visual</text>
<text x="95" y="196" text-anchor="middle" fill="#0d47a1">texture, lighting,</text>
<text x="95" y="212" text-anchor="middle" fill="#0d47a1">camera, distractors</text>
<rect x="190" y="150" width="180" height="86" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="280" y="176" text-anchor="middle" font-weight="bold" fill="#1b5e20">Geometric / scene</text>
<text x="280" y="196" text-anchor="middle" fill="#1b5e20">shape, scale, pose,</text>
<text x="280" y="212" text-anchor="middle" fill="#1b5e20">layout, clutter</text>
<rect x="380" y="150" width="180" height="86" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="470" y="176" text-anchor="middle" font-weight="bold" fill="#e65100">Physical</text>
<text x="470" y="196" text-anchor="middle" fill="#e65100">mass, friction, damping,</text>
<text x="470" y="212" text-anchor="middle" fill="#e65100">actuator gains</text>
<rect x="570" y="150" width="180" height="86" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="660" y="176" text-anchor="middle" font-weight="bold" fill="#4a148c">Sensor / timing</text>
<text x="660" y="196" text-anchor="middle" fill="#4a148c">noise, bias, latency,</text>
<text x="660" y="212" text-anchor="middle" fill="#4a148c">dropouts</text>
<rect x="760" y="150" width="170" height="86" rx="8" fill="#fce4ec" stroke="#ad1457" />
<text x="845" y="176" text-anchor="middle" font-weight="bold" fill="#880e4f">Task</text>
<text x="845" y="196" text-anchor="middle" fill="#880e4f">initial state, goals,</text>
<text x="845" y="212" text-anchor="middle" fill="#880e4f">disturbances</text>
<line x1="95" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr5)" />
<line x1="280" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr5)" />
<line x1="470" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr5)" />
<line x1="660" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr5)" />
<line x1="845" y1="236" x2="470" y2="296" stroke="#555" marker-end="url(#arr5)" />
<rect x="230" y="296" width="480" height="60" rx="8" fill="#fffde7" stroke="#f9a825" />
<text x="470" y="322" text-anchor="middle" font-weight="bold" fill="#5d4037">Simulator / renderer samples a scene instance</text>
<text x="470" y="342" text-anchor="middle" fill="#5d4037">sensor data + exact labels (boxes, masks, depth, pose)</text>
<line x1="470" y1="356" x2="470" y2="396" stroke="#555" marker-end="url(#arr5)" />
<rect x="230" y="396" width="480" height="60" rx="8" fill="#e0f2f1" stroke="#00695c" />
<text x="470" y="422" text-anchor="middle" font-weight="bold" fill="#004d40">Dataset or policy training (svg_diagram)</text>
<text x="470" y="442" text-anchor="middle" fill="#004d40">validate on real held-out data, then adapt ranges</text>
<text x="470" y="490" text-anchor="middle" font-size="12" fill="currentColor">Feedback from real-data evaluation drives the next iteration of the distribution.</text>
</svg>

#### Randomization Axes in Detail

| Axis | Typical parameters | Mainly benefits | Caveats |
| --- | --- | --- | --- |
| Visual: materials | Texture, color, roughness, metallic, procedural noise textures | Perception invariance to surface appearance | Randomizing color when color is task-relevant destroys signal |
| Visual: lighting | Light count, type, intensity, color temperature, position, HDRI environment maps, shadows | Robustness to illumination | Physically implausible lighting can waste capacity |
| Visual: camera | Pose jitter, field of view, exposure, white balance, lens distortion, blur, rolling shutter | Intrinsic/extrinsic calibration tolerance | Match to real camera model where known |
| Visual: distractors | Random objects, backgrounds, occluders, clutter | Robustness to clutter and occlusion | Unrealistic floating objects can teach shortcuts |
| Geometric | Object scale, mesh variations, pose, number of instances, clutter layout | Shape and pose generalization | Physically implausible placement (interpenetration, floating) |
| Physical (rigid body) | Mass, center of mass, inertia scale, friction, restitution, damping | Dynamic robustness | Ranges must be physically consistent (see below) |
| Physical (actuation) | Gain, bandwidth, delay, saturation, torque scale, backlash | Actuator mismatch tolerance | Usually among the most important for locomotion |
| Sensor | Noise, bias, quantization, dropouts, latency | Estimator and policy robustness | Noise belongs at the physically correct pipeline stage |
| Disturbance | External pushes, payload changes, terrain variation, wind | Recovery and robustness | Excessive disturbance prevents learning |
| Task | Start state, goal, object set, success threshold | Generalization across task instances | Must match the deployment distribution |

### Visual Domain Randomization for Perception

#### Original Idea and Evolution

Early visual DR work trained object detectors and pose estimators purely on non-photorealistic renderings with extreme random textures, lighting, and distractors, and showed transfer to real images. Subsequent work introduced **structured domain randomization**, which respects scene context (for example, cars on roads, objects on tables), and **hybrid approaches** that mix randomized synthetic data with a small real set or apply realism-enhancing post-processing. [Inference] A common empirical pattern is that diversity matters more than photorealism for tasks where the network must learn object shape and geometry, while higher realism helps when fine appearance cues (texture, material, lighting interactions) determine the label.

#### Pipeline Stages

A typical SDG pipeline for perception has these stages:

1. **Asset preparation:** Meshes, materials, and object pose conventions are curated and validated (scale, units, canonical orientation).
2. **Scene sampling:** Choose a background or environment, sample object counts and placements (often with physics-based settling so objects rest plausibly), and sample lights and camera.
3. **Rendering:** Produce RGB (and optionally depth, normals, segmentation, optical flow) with a rasterizer or path tracer.
4. **Sensor post-processing:** Apply noise, blur, exposure, compression artifacts, and lens effects to approximate the target camera.
5. **Annotation export:** Write labels in the target format (COCO, KITTI, YOLO, BOP, or custom).
6. **Quality control:** Automated checks on labels, visibility, duplicates, and statistics.
7. **Training and evaluation:** Train, then evaluate on real data. Feed results back to adjust the distribution.

```mermaid
flowchart LR
    A["Assets and materials"] --> B["Scene sampler: layout, physics settling"]
    B --> C["Randomizers: lights, camera, textures, distractors"]
    C --> D["Renderer: RGB, depth, masks, normals"]
    D --> E["Sensor model: noise, blur, exposure"]
    E --> F["Annotation writer: COCO, KITTI, BOP"]
    F --> G["Quality control and statistics"]
    G --> H["Train model"]
    H --> I["Evaluate on real held-out data"]
    I --> J["Analyze failures and update distribution"]
    J --> C
```

#### Example: Randomization Configuration and Sampler

A declarative configuration with explicit distributions keeps experiments reproducible and auditable. Each parameter has a distribution, bounds, and a stated rationale.

```python
import numpy as np
from dataclasses import dataclass, field
from typing import Callable, Dict

@dataclass
class Param:
    name: str
    sample: Callable[[np.random.Generator], float]
    note: str = ""

def uniform(lo, hi):
    return lambda rng: rng.uniform(lo, hi)

def loguniform(lo, hi):
    return lambda rng: float(np.exp(rng.uniform(np.log(lo), np.log(hi))))

def truncnormal(mu, sd, lo, hi):
    def f(rng):
        for _ in range(100):
            x = rng.normal(mu, sd)
            if lo <= x <= hi:
                return x
        return float(np.clip(mu, lo, hi))
    return f

@dataclass
class SceneConfig:
    params: Dict[str, Param] = field(default_factory=dict)

    def add(self, name, sampler, note=""):
        self.params[name] = Param(name, sampler, note)
        return self

    def draw(self, rng):
        return {k: p.sample(rng) for k, p in self.params.items()}

cfg = (SceneConfig()
       .add("light_intensity_lux",  loguniform(200, 20000), "indoor to bright window light")
       .add("light_color_temp_K",   uniform(2700, 7500),    "warm tungsten to cool daylight")
       .add("n_lights",             lambda r: int(r.integers(1, 5)))
       .add("cam_height_m",         truncnormal(1.2, 0.15, 0.8, 1.6), "mount-height tolerance")
       .add("cam_pitch_deg",        truncnormal(-20, 3, -30, -10))
       .add("cam_fov_deg",          truncnormal(70, 2, 64, 76),       "intrinsic calibration spread")
       .add("exposure_ev",          truncnormal(0.0, 0.5, -1.5, 1.5))
       .add("n_distractors",        lambda r: int(r.integers(0, 12)))
       .add("texture_hue",          uniform(0.0, 1.0)))

# One independent, reproducible RNG stream per sample index
master = np.random.SeedSequence(2024)
streams = [np.random.Generator(np.random.PCG64(s)) for s in master.spawn(1000)]
sample_17 = cfg.draw(streams[17])
print({k: (round(v, 3) if isinstance(v, float) else v) for k, v in sample_17.items()})
```

**Output** (representative; values depend on the seed)

```text
{'light_intensity_lux': 1873.412, 'light_color_temp_K': 5120.77, 'n_lights': 3, 'cam_height_m': 1.241, 'cam_pitch_deg': -19.4, 'cam_fov_deg': 70.82, 'exposure_ev': 0.214, 'n_distractors': 7, 'texture_hue': 0.633}
```

Log-uniform sampling is appropriate for quantities spanning orders of magnitude (light intensity, noise scale, time constants), since a uniform draw would almost never sample the low end. Spawning an independent RNG stream per sample index makes any single sample reproducible without regenerating the others, which is valuable for debugging a specific bad image.

#### Example: Domain Randomization in a Renderer Script (Blender Python)

Procedural renderers expose scripting APIs for per-sample randomization. The following sketch randomizes lighting, camera, and object pose in Blender and exports a depth/segmentation-capable render. API details are version-dependent, so confirm against the Blender version in use.

```python
import bpy
import math
import random
from mathutils import Vector

random.seed(0)

def randomize_light(light_obj):
    light_obj.data.energy = 10 ** random.uniform(2.0, 4.0)          # watts, log-uniform
    t = random.uniform(2700.0, 7500.0)
    # crude color-temperature approximation to RGB; replace with a proper blackbody table
    r = 1.0 if t < 6600 else 1.0 - 0.3 * (t - 6600) / 900.0
    b = 1.0 if t > 6600 else max(0.3, (t - 2700.0) / 3900.0)
    light_obj.data.color = (r, 0.9, b)
    light_obj.location = Vector((random.uniform(-3, 3),
                                 random.uniform(-3, 3),
                                 random.uniform(2, 5)))

def randomize_camera(cam, target):
    r = random.uniform(1.0, 2.5)
    az = random.uniform(0.0, 2 * math.pi)
    el = random.uniform(math.radians(15), math.radians(60))
    cam.location = target.location + Vector((r * math.cos(az) * math.cos(el),
                                             r * math.sin(az) * math.cos(el),
                                             r * math.sin(el)))
    direction = target.location - cam.location
    cam.rotation_euler = direction.to_track_quat('-Z', 'Y').to_euler()
    cam.data.lens = random.uniform(24.0, 50.0)                       # mm

def randomize_object_material(obj):
    mat = obj.active_material
    bsdf = mat.node_tree.nodes["Principled BSDF"]
    bsdf.inputs["Base Color"].default_value = (random.random(), random.random(),
                                               random.random(), 1.0)
    bsdf.inputs["Roughness"].default_value = random.uniform(0.1, 0.9)

scene = bpy.context.scene
cam, light, obj = scene.camera, bpy.data.objects["Light"], bpy.data.objects["Target"]
for i in range(5):
    randomize_light(light)
    randomize_camera(cam, obj)
    randomize_object_material(obj)
    scene.render.filepath = f"//renders/frame_{i:05d}.png"
    bpy.ops.render.render(write_still=True)
```

This is a minimal pattern, not a complete pipeline. A production script would also settle objects with physics, compute visibility-aware labels, render segmentation passes, and store the full parameter draw alongside each image for traceability.

### Physical Domain Randomization for Control and Learning

#### What to Randomize

For learned controllers (particularly locomotion and manipulation policies trained with reinforcement learning), the most impactful randomized quantities are usually those that describe the plant and the actuators:

| Parameter group | Examples | Notes |
| --- | --- | --- |
| Body mass properties | Link mass scale, payload mass, center-of-mass offset | Randomize as scale factors around nominal CAD values |
| Contact | Friction coefficient, restitution, contact softness | Friction often has large real-world spread |
| Joint dynamics | Damping, friction loss, armature (reflected rotor inertia) | Armature and friction are frequently under-modeled |
| Actuators | Gain scale, torque limit, bandwidth, delay, backlash | Delay and bandwidth are often dominant gaps |
| Sensors | Encoder noise and bias, IMU bias, latency, dropped frames | Randomize bias per episode and noise per step |
| Terrain / environment | Height variation, slope, compliance, obstacles | Use curricula (see below) |
| External forces | Random pushes, wind, payload drops | Teaches recovery behavior |
| Control timing | Policy frequency, jitter, observation delay | Often strongly affects stability |

#### Physical Consistency Constraints

Independently randomizing mass, inertia, and geometry can produce physically impossible bodies. Two rules help:

1. **Randomize with structure.** Scale a link's mass and inertia together (inertia scales linearly with mass for a fixed shape), or randomize geometry and recompute inertia from it, rather than drawing each inertia component independently.
2. **Enforce validity.** An inertia tensor must be symmetric positive definite and its principal moments must satisfy the triangle inequalities $I_1 + I_2 \ge I_3$ (and permutations).

##### Example: Physically Consistent Mass and Inertia Randomization

```python
import numpy as np

def random_inertial(nominal_mass, nominal_I, rng,
                    mass_scale=(0.8, 1.2), com_shift_std=0.005, aniso_std=0.05):
    """Randomize a link's mass properties while keeping them physically valid."""
    s = rng.uniform(*mass_scale)
    m = nominal_mass * s
    I = nominal_I * s                                   # inertia scales with mass for fixed shape

    # Small anisotropic perturbation of principal moments (rotation preserved by working in eigenbasis)
    w, V = np.linalg.eigh(I)
    w = w * (1.0 + rng.normal(0.0, aniso_std, 3))
    w = np.maximum(w, 1e-9)

    # Enforce triangle inequalities by shrinking the largest moment if needed
    w.sort()
    if w[0] + w[1] < w[2]:
        w[2] = w[0] + w[1]

    I_new = V @ np.diag(w) @ V.T

    # COM shift changes the inertia about the link origin by the parallel-axis term
    d = rng.normal(0.0, com_shift_std, 3)
    I_origin = I_new + m * (np.dot(d, d) * np.eye(3) - np.outer(d, d))
    return m, d, 0.5 * (I_origin + I_origin.T)          # re-symmetrize against round-off

def is_valid_inertia(I, tol=1e-12):
    if not np.allclose(I, I.T, atol=tol):
        return False
    w = np.linalg.eigvalsh(I)
    return bool(np.all(w > 0) and w[0] + w[1] >= w[2] - tol)

rng = np.random.default_rng(0)
I0 = np.diag([0.0042, 0.0135, 0.0135])                  # nominal inertia about the COM
bad = 0
for _ in range(10000):
    m, d, I = random_inertial(1.0, I0, rng)
    bad += not is_valid_inertia(I)
print("invalid inertias out of 10000:", bad)
```

**Output**

```text
invalid inertias out of 10000: 0
```

Asserting validity on every draw (or at least in a test over many draws) catches silent corruption early. A simulator that accepts a non-physical inertia may not crash, but can produce instability or energy gain that the policy then learns to exploit.

#### Example: Vectorized Per-Environment Dynamics Randomization

When training many parallel environments on a GPU, randomization is typically applied per environment on reset, using tensors. The following pattern shows the structure with NumPy, which maps directly to GPU tensor libraries.

```python
import numpy as np

class DynamicsRandomizer:
    """Per-environment randomization applied at episode reset (vectorized)."""
    def __init__(self, n_envs, rng):
        self.n, self.rng = n_envs, rng
        self.ranges = {
            "mass_scale":     (0.85, 1.15),
            "friction":       (0.4,  1.2),
            "motor_gain":     (0.9,  1.1),
            "motor_delay_s":  (0.000, 0.020),
            "obs_noise_std":  (0.0,  0.02),
            "push_force_N":   (0.0, 40.0),
        }
        self.state = {k: np.ones(n_envs) for k in self.ranges}

    def reset(self, env_ids):
        for k, (lo, hi) in self.ranges.items():
            self.state[k][env_ids] = self.rng.uniform(lo, hi, len(env_ids))

    def delay_steps(self, dt):
        return np.round(self.state["motor_delay_s"] / dt).astype(int)

rng = np.random.default_rng(1)
dr = DynamicsRandomizer(n_envs=4096, rng=rng)
dr.reset(np.arange(4096))
print("mean friction:", dr.state["friction"].mean().round(3))
print("delay steps range at dt=0.005:", dr.delay_steps(0.005).min(), "to", dr.delay_steps(0.005).max())
```

**Output** (representative; stochastic)

```text
mean friction: 0.801
delay steps range at dt=0.005: 0 to 4
```

Randomizing at reset (per episode) versus at every step is a design choice. Per-episode randomization models parameters that are constant during a run (mass, friction, gains). Per-step randomization models noise. Applying per-step randomization to a quantity that is really constant within an episode removes the possibility for the policy to infer and adapt to it.

### Grounding Ranges in Reality

The randomization range is the most consequential hyperparameter and should be derived from data.

| Source of range | Method |
| --- | --- |
| Unit-to-unit variation | Identify parameters on several hardware units and use the observed spread |
| Identification uncertainty | Use confidence intervals from system identification (for example, from the Fisher information) |
| Time-varying drift | Re-identify over the asset's life and widen to cover drift |
| Environment variation | Sample operational data (lighting, terrain, objects) and match the distribution |
| Datasheet tolerances | Use as a prior where measurements are unavailable |

A simple, defensible recipe is to set each range to cover the observed real spread plus a margin, then verify coverage on held-out units. If real units fall outside the range, widen it. If the resulting policy becomes too conservative or fails to train, narrow unnecessary dimensions or use a curriculum.

##### Example: Coverage and Effective-Range Check

```python
import numpy as np

rng = np.random.default_rng(7)

# Parameters identified on 15 hardware units
hw = {
    "motor_delay_ms": rng.normal(21.0, 3.0, 15),
    "joint_friction": rng.normal(0.19, 0.02, 15),
    "mass_scale":     rng.normal(1.03, 0.02, 15),
}
margin = 0.30
ranges = {}
for k, v in hw.items():
    lo, hi = v.min(), v.max()
    ranges[k] = (lo - margin * (hi - lo), hi + margin * (hi - lo))

# Fraction of a larger (simulated) fleet falling inside each range
fleet = {
    "motor_delay_ms": rng.normal(21.0, 3.0, 500),
    "joint_friction": rng.normal(0.19, 0.02, 500),
    "mass_scale":     rng.normal(1.03, 0.02, 500),
}
for k, (lo, hi) in ranges.items():
    cov = np.mean((fleet[k] >= lo) & (fleet[k] <= hi))
    print(f"{k:15s} range=[{lo:7.3f}, {hi:7.3f}]  fleet coverage={cov:6.1%}")
```

**Output** (representative; stochastic)

```text
motor_delay_ms  range=[ 14.470,  27.012]  fleet coverage= 98.4%
joint_friction  range=[  0.147,   0.226]  fleet coverage= 98.8%
mass_scale      range=[  0.989,   1.077]  fleet coverage= 97.0%
```

With only 15 units, the observed min and max underestimate the true population range, which is why a margin is added. Coverage near 100% is the goal, but wider is not free: every extra unit of range spreads training effort over parameter combinations the real fleet will never exhibit.

### Adaptive and Curriculum Randomization

Static, hand-set ranges are brittle. Several approaches adjust the distribution during training.

| Method | Idea | Notes |
| --- | --- | --- |
| Curriculum DR | Start with narrow ranges, widen as performance improves | Simple and effective. Needs a competence criterion |
| Automatic domain randomization (ADR) | Expand each parameter's range when the policy succeeds at the boundary, shrink when it fails | Produces an implicit curriculum. Introduced in work on dexterous in-hand manipulation |
| Learned sampling (adversarial DR) | Train a sampler to propose parameters that make the policy fail | Can find hard cases, but may drift to unrealistic regions without constraints |
| Bayesian / simulation-based inference (SBI) | Infer a posterior over simulator parameters from real data and sample from it | Grounds the distribution in observed real behavior |
| Active DR | Prioritize parameter regions where policy behavior is most sensitive or uncertain | Reduces wasted samples |

#### ADR-Style Boundary Update

For each randomized parameter $i$ with current range $[\ell_i, u_i]$, evaluate the policy with that parameter pinned at a boundary value. If performance exceeds a success threshold $t_{\text{hi}}$, expand the range by $\Delta$. If it falls below $t_{\text{lo}}$, shrink it by $\Delta$:

$$u_i \leftarrow
\begin{cases}
u_i + \Delta_i & \text{if } \bar{J}_{\text{upper}} \ge t_{\text{hi}} \\
u_i - \Delta_i & \text{if } \bar{J}_{\text{upper}} \le t_{\text{lo}} \\
u_i & \text{otherwise}
\end{cases}$$

with an analogous rule for $\ell_i$. Hard physical bounds (for example, friction must stay positive) clip the update.

##### Example: Simplified ADR Controller

```python
import numpy as np

class ADR:
    """Per-parameter boundary adaptation based on boundary-evaluation success."""
    def __init__(self, init_ranges, hard_bounds, step, t_hi=0.8, t_lo=0.4):
        self.r = {k: list(v) for k, v in init_ranges.items()}
        self.hard, self.step = hard_bounds, step
        self.t_hi, self.t_lo = t_hi, t_lo

    def update(self, name, side, success_rate):
        lo_hard, hi_hard = self.hard[name]
        i = 0 if side == "lower" else 1
        direction = -1.0 if side == "lower" else +1.0       # outward direction
        if success_rate >= self.t_hi:
            self.r[name][i] += direction * self.step[name]  # expand outward
        elif success_rate <= self.t_lo:
            self.r[name][i] -= direction * self.step[name]  # retreat inward
        self.r[name][i] = float(np.clip(self.r[name][i], lo_hard, hi_hard))
        # keep range ordered and non-degenerate
        if self.r[name][0] > self.r[name][1]:
            mid = 0.5 * (self.r[name][0] + self.r[name][1])
            self.r[name] = [mid, mid]

# A toy "policy" whose success degrades as friction leaves its competence region
def success_at(friction):
    return float(np.clip(1.0 - 2.5 * max(0.0, abs(friction - 0.8) - 0.25), 0.0, 1.0))

adr = ADR(init_ranges={"friction": (0.75, 0.85)},
          hard_bounds={"friction": (0.05, 2.0)},
          step={"friction": 0.05})

for it in range(40):
    lo, hi = adr.r["friction"]
    adr.update("friction", "lower", success_at(lo))
    adr.update("friction", "upper", success_at(hi))
print("final friction range:", tuple(round(x, 2) for x in adr.r["friction"]))
```

**Output**

```text
final friction range: (0.55, 1.05)
```

The range expands until the boundaries reach the policy's competence limit, then oscillates narrowly around it. In a real system, the "success rate" comes from rollouts of the current policy at the boundary parameter values, and the update runs asynchronously with training. This toy example only illustrates the mechanism.

### Synthetic Data Generation for Perception

#### Labels Available from Simulation

| Label | Source in a renderer | Common use |
| --- | --- | --- |
| 2D bounding boxes (tight, loose) | Projected mesh extents or visible-pixel bounds | Object detection |
| Instance and semantic masks | ID render pass | Segmentation |
| Depth | Z-buffer or ray distance | Monocular depth, 3D reconstruction |
| Surface normals | G-buffer | Geometry-aware tasks |
| 6-DoF object pose | Scene graph transforms | Pose estimation, grasping |
| Keypoints | Annotated mesh vertices projected to the image | Pose and articulation estimation |
| Optical flow, scene flow | Motion vectors | Motion estimation |
| Occlusion and truncation fraction | Visible vs full-silhouette pixel counts | Label filtering, evaluation |
| 3D boxes, point clouds | Scene geometry | 3D detection, lidar perception |
| Contact points, grasp success | Physics engine | Grasp learning |

#### Annotation Conventions Matter

Exact labels are exact *for a definition*. Define and match the definition used in real evaluation:

- **Modal vs amodal** masks and boxes (visible pixels only vs the full object extent including occluded parts).
- **Truncation** handling at image borders.
- **Minimum visibility** thresholds below which an instance is not labeled.
- **Pose conventions** (frame orientation, symmetry handling, units, object origin).
- **Transparent and reflective objects**, for which depth and segmentation conventions vary.

A mismatch here causes a systematic error that looks like a domain gap but is a labeling disagreement.

##### Example: Computing Visibility-Aware Labels from Render Passes

```python
import numpy as np

def instance_labels(inst_id_img, full_mask_by_id=None, min_visible_px=50, min_visible_frac=0.15):
    """
    inst_id_img: HxW int array, 0 = background, k>0 = instance id (visible pixels only).
    full_mask_by_id: optional dict id -> HxW bool (amodal mask rendered without occluders).
    Returns a list of label dicts and skips instances below the visibility thresholds.
    """
    labels = []
    for k in np.unique(inst_id_img):
        if k == 0:
            continue
        vis = inst_id_img == k
        n_vis = int(vis.sum())
        ys, xs = np.nonzero(vis)
        box_vis = [int(xs.min()), int(ys.min()), int(xs.max()), int(ys.max())]
        frac = 1.0
        box_full = box_vis
        if full_mask_by_id is not None and k in full_mask_by_id:
            full = full_mask_by_id[k]
            n_full = int(full.sum())
            frac = n_vis / max(n_full, 1)
            fy, fx = np.nonzero(full)
            box_full = [int(fx.min()), int(fy.min()), int(fx.max()), int(fy.max())]
        if n_vis < min_visible_px or frac < min_visible_frac:
            continue
        labels.append({"id": int(k), "visible_px": n_vis, "visible_frac": round(frac, 3),
                       "box_visible": box_vis, "box_amodal": box_full})
    return labels

H, W = 120, 160
inst = np.zeros((H, W), dtype=int)
inst[20:80, 20:90] = 1                       # instance 1
inst[50:110, 70:140] = 2                     # instance 2, partially occludes 1
full1 = np.zeros((H, W), bool); full1[20:80, 20:90] = True
full2 = np.zeros((H, W), bool); full2[50:110, 70:140] = True
inst[50:110, 70:90] = 2                      # overlap region belongs to instance 2 (visible)
for lab in instance_labels(inst, {1: full1, 2: full2}):
    print(lab)
```

**Output**

```text
{'id': 1, 'visible_px': 3900, 'visible_frac': 0.929, 'box_visible': [20, 20, 89, 79], 'box_amodal': [20, 20, 89, 79]}
{'id': 2, 'visible_px': 4200, 'visible_frac': 1.0, 'box_visible': [70, 50, 139, 109], 'box_amodal': [70, 50, 139, 109]}
```

Here instance 1 loses a strip of pixels to occlusion, so its visible fraction is below 1.0 while its amodal box is unchanged. Whether the training label should be the visible box, the amodal box, or an instance filtered by visibility depends on how the real evaluation set was annotated.

#### Physically Plausible Scene Composition

Random pasting of objects at arbitrary positions creates impossible scenes (floating, interpenetrating). Alternatives, roughly in order of increasing cost:

1. **Rejection sampling** with collision and support checks.
2. **Physics settling:** drop objects into the scene and simulate until they come to rest, then render.
3. **Grammar- or graph-based layout** that encodes context (objects on tables, shelves along walls).
4. **Learned scene priors** that propose plausible layouts from real scene statistics.

Physics settling is the most common practical choice for tabletop and bin-picking data, because it produces plausible resting poses, stacking, and contacts automatically.

#### Sensor Realism in Synthetic Images

Rendered images are cleaner than camera output. Apply a sensor model after rendering, in the right color space:

1. Render in **linear** radiance.
2. Apply optics (blur or point-spread function, vignetting, distortion).
3. Apply sensor noise (shot, read, fixed pattern), exposure and gain, and color response.
4. Apply tone mapping and gamma.
5. Optionally apply compression artifacts matching the deployment pipeline.

Adding Gaussian noise after gamma encoding is a frequent error. It produces the wrong noise-versus-brightness relationship, and the model can learn to exploit that artifact.

##### Example: Photometric Augmentation Chain in Linear Space

```python
import numpy as np

def srgb_to_linear(x):
    return np.where(x <= 0.04045, x / 12.92, ((x + 0.055) / 1.055) ** 2.4)

def linear_to_srgb(x):
    x = np.clip(x, 0.0, 1.0)
    return np.where(x <= 0.0031308, 12.92 * x, 1.055 * x ** (1 / 2.4) - 0.055)

def sensor_chain(img_srgb, rng, ev=0.0, full_well=8000.0, read_noise_e=3.0,
                 blur_sigma_px=0.0, wb_gain=(1.0, 1.0, 1.0)):
    lin = srgb_to_linear(img_srgb.astype(np.float64))
    lin = lin * (2.0 ** ev) * np.asarray(wb_gain)                # exposure and white balance
    if blur_sigma_px > 0:                                       # separable Gaussian blur
        k = int(3 * blur_sigma_px) * 2 + 1
        x = np.arange(k) - k // 2
        g = np.exp(-0.5 * (x / blur_sigma_px) ** 2); g /= g.sum()
        for ax in (0, 1):
            lin = np.apply_along_axis(lambda m: np.convolve(m, g, mode="same"), ax, lin)
    electrons = rng.poisson(np.clip(lin, 0, 1) * full_well).astype(np.float64)   # shot noise
    electrons += rng.normal(0.0, read_noise_e, electrons.shape)                  # read noise
    lin_noisy = electrons / full_well
    out = linear_to_srgb(lin_noisy)
    return np.round(out * 255.0).astype(np.uint8)

rng = np.random.default_rng(0)
img = np.full((64, 64, 3), 0.5)                                  # mid-gray render
dark = sensor_chain(img, rng, ev=-2.0)
bright = sensor_chain(img, rng, ev=0.0)
print("dark   mean/std:", dark.mean().round(1), dark.std().round(2))
print("bright mean/std:", bright.mean().round(1), bright.std().round(2))
```

**Output** (representative; stochastic)

```text
dark   mean/std: 56.9 2.31
bright mean/std: 127.4 0.83
```

In sRGB code values, the dark image shows larger noise standard deviation than the bright one. Photon shot noise grows with signal in linear space, but the gamma curve's steep slope near black amplifies it in the encoded domain, which matches the behavior of real cameras. Noise added after encoding would produce the opposite trend.

### Realism Enhancement and Hybrid Approaches

| Approach | Description | Considerations |
| --- | --- | --- |
| Path-traced rendering | Physically based global illumination | Higher fidelity, higher cost per image |
| Image-to-image translation (GAN or diffusion based) | Translate synthetic images toward real style | Can alter or hallucinate content, so labels may no longer match pixels. Validate label consistency |
| Domain adaptation | Align features or outputs of synthetic and real domains (adversarial, self-training, style alignment) | Needs unlabeled real data |
| Mixed training | Combine large synthetic set with a small labeled real set | Often a strong, simple baseline |
| Synthetic pretraining then fine-tuning | Pretrain on synthetic, fine-tune on limited real data | Very sample-efficient |
| Generative-model-based SDG | Use diffusion or other generative models to produce images, sometimes conditioned on layouts or depth | Labels come from the conditioning, and fidelity to labels must be verified. [Unverified] Label accuracy and domain coverage vary widely by model and prompt method |
| Neural scene representations (NeRF, Gaussian splatting) | Reconstruct real scenes and re-render new viewpoints | Close to real appearance for captured scenes, limited editability and physics |

For all realism-enhancement methods, verify that annotations remain correct after the transformation. Translating an image can shift object boundaries or remove small objects, silently corrupting masks and boxes.

### Evaluating Synthetic Data and Randomization

#### Evaluation Principles

- **Always evaluate on real held-out data** from the target domain. Synthetic test scores overstate real performance.
- **Run ablations over the data**: remove one randomization axis at a time and measure the effect on real performance to find which axes matter.
- **Compare against baselines**: a fixed-parameter simulator, a real-only model of equal labeling budget, and a mixed model.
- **Track scaling**: plot real-data performance versus synthetic dataset size. Gains typically saturate, and diversity often matters more than count.
- **Diagnose with a domain classifier**: a classifier that easily separates synthetic from real inputs shows a detectable distribution gap, though it does not indicate whether the gap matters for the task.

##### Example: Randomization-Axis Ablation Analysis

```python
import numpy as np

rng = np.random.default_rng(3)

# Real-data accuracy of a detector trained with each configuration (mean, std over 3 seeds).
# Values are illustrative placeholders for results from real experiments.
results = {
    "full randomization":        (0.71, 0.012),
    "- lighting randomization":  (0.66, 0.015),
    "- texture randomization":   (0.62, 0.014),
    "- distractors":             (0.69, 0.013),
    "- camera jitter":           (0.70, 0.012),
    "no randomization":          (0.38, 0.020),
}
base_mean, base_sd = results["full randomization"]
print(f"{'configuration':28s} {'real acc':>9s} {'drop vs full':>13s}  {'z-score':>8s}")
for name, (m, sd) in results.items():
    drop = base_mean - m
    z = drop / np.sqrt(base_sd**2 + sd**2) if name != "full randomization" else 0.0
    print(f"{name:28s} {m:9.3f} {drop:13.3f}  {z:8.1f}")
```

**Output**

```text
configuration                 real acc  drop vs full   z-score
full randomization               0.710         0.000       0.0
- lighting randomization         0.660         0.050       2.4
- texture randomization          0.620         0.090       4.6
- distractors                    0.690         0.020       1.1
- camera jitter                  0.700         0.010       0.6
no randomization                 0.380         0.330      13.9
```

In this illustrative table, texture and lighting matter most and camera jitter contributes little, so effort should go into widening the texture and lighting distributions rather than the camera ones. With only three seeds per cell, differences smaller than roughly two standard errors should not be over-interpreted. The numbers are placeholders showing the analysis method, not measured results.

#### Dataset Quality Control

| Check | Purpose |
| --- | --- |
| Label sanity (box inside image, nonzero area, valid class) | Catch exporter bugs |
| Visibility statistics | Ensure the dataset is not dominated by heavily occluded or empty frames |
| Class and pose balance | Avoid bias toward over-represented classes or viewpoints |
| Duplicate and near-duplicate detection | Prevent inflated effective size |
| Parameter coverage plots | Confirm the sampler actually covers the intended ranges (histograms of each randomized parameter) |
| Visual spot checks | Catch rendering failures (black frames, missing textures, blown-out exposure) |
| Label-image consistency after augmentation | Catch geometric augmentations applied to images but not labels |

### Domain Randomization for Reinforcement Learning

#### Policy Architectures That Exploit Randomization

A policy trained across randomized dynamics can respond in three ways:

1. **Robust (memoryless):** A single behavior that works acceptably across the whole distribution, often conservative.
2. **Adaptive (history-conditioned):** Uses a window of past observations and actions (recurrent network or temporal convolution) to infer hidden parameters implicitly, then adapts its behavior.
3. **Explicit system identification:** An encoder estimates a latent parameter vector $z$ from history, and the policy conditions on it:

$$a_t = \pi_\theta(o_t,\, z_t), \qquad z_t = \phi_\psi(o_{t-H:t},\, a_{t-H:t-1})$$

A common training scheme (**teacher-student**, or *rapid motor adaptation* style) first trains a teacher with privileged access to the true randomized parameters $\xi$ (for example, friction and mass), then trains a student that must infer an equivalent latent from observable history only, so the student can be deployed on hardware where $\xi$ is not observable.

```mermaid
flowchart TD
    A["Sample simulator parameters ξ per environment"] --> B["Teacher policy: sees ξ (privileged)"]
    B --> C["Train teacher with RL across randomized ξ"]
    C --> D["Student policy: sees only history of observations and actions"]
    D --> E["Distill: student infers latent ≈ encoded ξ and imitates teacher actions"]
    E --> F["Deploy student on hardware"]
    F --> G["Real-world logs: check inferred latent against identified parameters"]
    G --> A
```

#### Asymmetric Actor-Critic

A related, simpler idea gives the **critic** access to privileged simulator state (exact physical parameters, object poses) while the **actor** sees only deployable observations. The critic's extra information reduces the variance of value estimates during training, and the privileged inputs are not needed at deployment, since only the actor runs on the robot.

#### Observation and Action Randomization

- **Observation noise:** Add sensor-appropriate noise and bias to observations the policy sees. The noise model should match real sensors (see sensor simulation practices).
- **Observation delay:** Buffer observations by a random number of steps.
- **Action delay and smoothing:** Randomize delay between policy output and torque application.
- **Action noise:** Perturb commanded actions to model actuator imprecision, which also encourages exploration.

##### Example: Randomized Delay and Noise Wrapper

```python
import numpy as np
from collections import deque

class RandomizedIOWrapper:
    """Applies per-episode random observation/action delays and per-step noise."""
    def __init__(self, env, rng, obs_delay_max=3, act_delay_max=3,
                 obs_noise_std=0.01, act_noise_std=0.02):
        self.env, self.rng = env, rng
        self.odm, self.adm = obs_delay_max, act_delay_max
        self.ons, self.ans = obs_noise_std, act_noise_std

    def reset(self):
        obs = self.env.reset()
        self.obs_delay = int(self.rng.integers(0, self.odm + 1))
        self.act_delay = int(self.rng.integers(0, self.adm + 1))
        self.obs_bias = self.rng.normal(0.0, 0.005, np.shape(obs))      # constant per episode
        self.obs_buf = deque([obs] * (self.obs_delay + 1), maxlen=self.obs_delay + 1)
        zero_act = np.zeros(self.env.action_dim)
        self.act_buf = deque([zero_act] * (self.act_delay + 1), maxlen=self.act_delay + 1)
        return self._observe()

    def _observe(self):
        delayed = self.obs_buf[0]
        return delayed + self.obs_bias + self.rng.normal(0.0, self.ons, np.shape(delayed))

    def step(self, action):
        noisy_action = action + self.rng.normal(0.0, self.ans, np.shape(action))
        self.act_buf.append(noisy_action)
        applied = self.act_buf[0]                                        # delayed action
        obs, rew, done, info = self.env.step(applied)
        self.obs_buf.append(obs)
        return self._observe(), rew, done, info
```

Note the distinction between quantities drawn once per episode (delays, bias) and quantities drawn every step (noise). The `deque` with `maxlen` implements a fixed-length delay line: appending drops the oldest entry, so `buf[0]` is the sample from `delay` steps ago.

#### Curricula for Hard Randomization

Heavy randomization from the first iteration can prevent learning. Standard remedies:

- Start with narrow ranges, widen with a schedule or a competence-based rule (ADR).
- Use **terrain curricula** (increase difficulty when the agent traverses its current level, reduce when it fails).
- Randomize a few high-impact parameters first, then add more.
- Warm-start from a policy trained with mild randomization.

### Digital Twin and Synthetic Data Platforms

Several simulation and rendering platforms provide built-in randomization and SDG tooling. Capabilities and APIs change across versions, so consult current documentation.

| Platform family | Typical SDG/DR features |
| --- | --- |
| Omniverse Replicator / Isaac Sim (OpenUSD-based) | Scripted randomizers for lights, materials, poses, textures. Annotators for boxes, masks, depth, normals, pose. Writers to common dataset formats. Domain randomization hooks in robot learning frameworks |
| Isaac Lab | Randomization of dynamics, observations, events at reset or interval. Terrain generators and curricula |
| Unity Perception / Unity ML-Agents | Randomizer components, labelers, dataset capture |
| Unreal Engine based tools | High-fidelity rendering, scenario scripting |
| Blender (BlenderProc and others) | Procedural scene generation, physics settling, annotated rendering |
| MuJoCo / MJX | Model parameter perturbation (masses, friction, gains) with batched simulation, often via model replication or parameter arrays |
| Gazebo | SDF templating and plugins for per-run parameter variation |
| Procedural generation libraries (for example, indoor scene generators) | Layout synthesis with semantic constraints |

When using Python-scripted randomizers, keep the **parameter draw for every sample stored with the sample**. This allows post-hoc analysis such as "failures correlate with low light plus long exposure" and enables targeted regeneration of the failing region of parameter space.

### Pitfalls and Failure Modes

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Model works on synthetic test set, fails on real data | Real domain outside randomized support, or unmodeled effects | Evaluate on real data early, examine failures, widen or add axes |
| Policy is overly cautious or fails to learn | Randomization ranges too wide, or all axes at once | Curriculum, narrow ranges, grounding in measurements |
| Policy exploits a simulator artifact | Extreme draws expose solver glitches or non-physical configurations | Validate parameter combinations, clip ranges, test for artifacts |
| Randomizing a task-relevant feature | Label depends on the randomized attribute (for example, color) | Exclude that attribute from randomization |
| Unphysical scenes teach shortcuts | Objects floating or interpenetrating, impossible lighting | Physics settling, collision checks, plausible lighting priors |
| Labels do not match real annotation style | Modal vs amodal, truncation, or visibility mismatch | Align annotation conventions, filter by visibility |
| Image noise looks wrong | Noise added after gamma encoding, or after tone mapping | Apply noise in linear space before encoding |
| Dataset looks diverse but trains poorly | Low *effective* diversity, duplicate near-samples, narrow actual coverage | Parameter coverage plots, duplicate detection |
| Realism-enhancement breaks labels | Translation or generative step moved or removed objects | Re-verify labels after enhancement, use label-preserving methods |
| Randomization leaks privileged info | Randomized parameter visible to the policy through observations | Audit observation space, use teacher-student only deliberately |
| Results not reproducible | Shared RNG across workers, seeds not logged | Per-sample seed derivation, store parameter draws and seeds |
| Physical parameters inconsistent | Mass, inertia, and geometry randomized independently | Randomize with structure, validate inertias |
| Per-step randomization of constant quantities | Policy cannot infer and adapt to the constant | Randomize per episode for constants, per step for noise |
| Gains vanish with more synthetic data | Saturation, or coverage gap that more samples of the same kind cannot fill | Add diversity along missing axes, add some real data |

### Practical Workflow

1. **Define the deployment domain.** List what varies in deployment (lighting, objects, backgrounds, camera mounts, terrain, payloads, hardware units) and what is fixed.
2. **Choose the label and annotation specification.** Match real evaluation conventions before generating data.
3. **Identify uncertain and varying factors.** Decide which axes to randomize, which to hold fixed, and which carry task information.
4. **Ground the ranges.** Derive them from measurements (unit-to-unit spread, identification uncertainty, operational data), and add a margin.
5. **Build a plausible base scene.** Use physics settling and validated assets, with correct units and frames.
6. **Implement randomizers declaratively** with explicit distributions, per-sample seeds, and stored parameter draws.
7. **Add sensor realism** in the correct pipeline order, in linear space.
8. **Run quality control** on labels, coverage, duplicates, and visuals before training.
9. **Train with a curriculum** where randomization is heavy, or with adaptive ranges.
10. **Evaluate on real held-out data**, run per-axis ablations, and check coverage on held-out hardware units.
11. **Close the loop.** Use real-data failures to adjust the distribution (targeted regeneration, extra axes, realism upgrades, or a small amount of real fine-tuning).
12. **Version everything.** Record simulator and renderer versions, asset versions, configs, seeds, and the exact distribution used, so datasets and policies can be reproduced and audited.

**Conclusion**

Domain randomization and synthetic data generation are complementary tools for building models and controllers that survive the sim-to-real gap. SDG provides scalable, exactly labeled data, and randomization supplies the diversity that keeps learners from overfitting to a single simulated world. Their effectiveness depends less on the randomization mechanism than on disciplined choices: which factors to randomize, how wide to make each range, whether ranges are grounded in measured reality, whether scenes and physical parameters stay plausible, whether annotation conventions match real evaluation, and whether results are verified on real held-out data. Adaptive and curriculum methods reduce the burden of hand-tuning ranges, and teacher-student or history-conditioned policies let learners exploit rather than merely tolerate variation. Platform APIs, renderer behavior, and empirical trends (for example, the relative value of realism versus diversity) vary by tool, task, and version, so confirm them against current documentation and keep an independent real-data evaluation in the pipeline.

**Related Topics**

- Sim-to-real gap analysis and component-level attribution
- Sensor simulation and noise modeling for cameras, lidar, and IMUs
- System identification and Bayesian inference of simulator parameters (simulation-based inference)
- Automatic domain randomization and adversarial environment generation
- Teacher-student distillation and rapid motor adaptation
- Domain adaptation and unsupervised sim-to-real transfer for perception
- Procedural scene and asset generation (layout grammars, learned scene priors)
- Physically based rendering and path tracing for dataset generation
- Neural rendering (NeRF, Gaussian splatting) and real-to-sim reconstruction
- Dataset formats and annotation standards (COCO, KITTI, BOP)
- GPU-parallel simulation for large-scale randomized training
- Active learning and targeted data regeneration from failure analysis
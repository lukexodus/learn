## Sim-to-Real Transfer for Grasping


### Overview

Sim-to-real transfer is the practice of training or tuning a grasping system in simulation and deploying it on physical hardware. It is attractive because simulation provides cheap, parallel, perfectly labeled grasp attempts, including destructive or rare events. It can generate millions of grasps across thousands of object models without wearing out a gripper or needing an operator to reset the scene.

The difficulty is the reality gap: any simulator differs from the real cell in how it renders sensor data, resolves contacts, models actuators, and represents calibration. A grasp policy or quality predictor that is accurate in simulation can fail on hardware if it learned to exploit simulator-specific artifacts. Practical sim-to-real grasping is therefore a pipeline of gap-reduction techniques: realistic sensor modeling, randomization of uncertain parameters, adaptation of features, identification of physical parameters from real data, and fine-tuning on a small real dataset.

**Key Points**

- The reality gap has four main sources: perception (sensor noise, rendering), physics (friction, contact, compliance), actuation and timing (controller dynamics, latency, backlash), and system calibration (camera extrinsics, tool-center-point offsets).
- Domain randomization trains on a distribution of simulators so the real world looks like one more sample. Domain adaptation and system identification narrow the gap from the other side by making simulation or features more realistic.
- Depth-based and geometry-based inputs generally transfer better than raw RGB, because their statistics are easier to model. [Inference] This advantage is largest for opaque, diffusely reflecting objects.
- Grasp-specific physics (friction cone, suction seal, finger compliance) is hard to simulate precisely, so quality predictors benefit from calibrated uncertainty and conservative execution thresholds.
- Evaluate with physical trials on held-out objects, report confidence intervals, and diagnose failures by gap category.

---

### Sources of the Reality Gap in Grasping

| Category | Simulator assumption | Real-world behavior | Typical grasp symptom |
| --- | --- | --- | --- |
| Depth sensing | Clean, dense, metric depth | Range-dependent noise, holes on specular or dark surfaces, edge artifacts, quantization | Quality network misjudges flat surfaces, picks grasps on invalid regions |
| RGB sensing | Fixed lighting, ideal textures | Lighting variation, reflections, motion blur, white balance | Segmentation and detection errors |
| Object geometry | Exact mesh, rigid | Scan error, deformation, unmodeled features | Contacts land on edges that do not exist |
| Friction and contact | Coulomb friction with fixed coefficient, rigid contacts | Coefficient varies with surface, humidity, wear, contamination, pad compliance | Slip during lift or shake |
| Mass and inertia | Uniform density from mesh volume | Non-uniform mass, hidden contents | Rotation about the grasp axis, drop during transport |
| Gripper compliance | Rigid or nominally compliant fingers | Finger flex, pad deformation, backlash, force-dependent width | Actual grip force and closing width differ from commanded |
| Actuation | Perfect tracking | Controller lag, saturation, thermal effects | Overshoot at contact, inconsistent closing speed |
| Timing | Zero or fixed latency | Variable camera and compute latency | Object moves between observation and grasp |
| Calibration | Exact hand-eye transform and TCP | Millimeter to centimeter errors | Systematic miss offset |
| Suction physics | Idealized seal | Leakage, porous surfaces, cup deformation | Dropped objects, failed seal |

---

### Formulation

Let $M_\xi$ denote a simulator parameterized by physical and sensor parameters $\xi$ (friction, mass, noise level, camera pose, and so on). The real world corresponds to an unknown parameter value $\xi^*$, and possibly to dynamics outside the simulator's model class. For a policy $\pi$, define the expected return in a simulator and in reality as $J_{\xi}(\pi)$ and $J_{real}(\pi)$. The sim-to-real gap is

$$\Delta(\pi) = J_{sim}(\pi) - J_{real}(\pi)$$

For grasping, $J$ is usually the grasp success probability, so $\Delta$ is the drop in success rate between simulation and hardware.

**Domain randomization** optimizes the expected return over a distribution $p_\phi(\xi)$ of simulator parameters:

$$\theta^* = \arg\max_\theta\ \mathbb{E}_{\xi \sim p_\phi(\xi)}\ \mathbb{E}_{\tau \sim \pi_\theta,\, M_\xi}\left[\sum_{t=0}^{T}\gamma^t r_t\right]$$

If $\xi^*$ lies inside the support of $p_\phi$ and the policy has enough capacity or memory to cope with the variation, the policy is trained on conditions that cover reality. If $p_\phi$ is too narrow, reality falls outside the training distribution. If it is too wide, the policy becomes conservative or fails to learn, because some sampled simulators make the task infeasible.

**Grasp quality prediction** is a supervised variant. A network $Q_\theta(o, g)$ estimates the probability that grasp $g$ succeeds given observation $o$, trained on labels from simulated physics or analytic metrics under randomized parameters:

$$\mathcal{L}(\theta) = -\mathbb{E}_{\xi\sim p_\phi,\ (o,g,y)\sim M_\xi}\left[y\log Q_\theta(o,g) + (1-y)\log\big(1-Q_\theta(o,g)\big)\right]$$

When the physical parameters are hidden from the network (it sees only $o$ and $g$), the optimal output is the success probability averaged over $p_\phi(\xi)$. Randomization therefore makes the predicted probability reflect uncertainty over friction, noise, and similar factors, which is why it tends to produce more conservative, better-calibrated scores.

---

### Strategy Overview

| Strategy | Idea | What it addresses | Cost |
| --- | --- | --- | --- |
| Realistic sensor simulation | Add measured noise, holes, and artifacts to rendered depth or RGB | Perception gap | Needs sensor characterization |
| Domain randomization | Randomize visuals, physics, and sensing during training | Unknown or varying parameters | More training data, risk of over-conservatism |
| Automatic domain randomization | Expand parameter ranges adaptively as performance allows | Manual range tuning | Needs a performance signal per boundary |
| Domain adaptation | Align simulated and real features or translate images | Perception gap, appearance | Needs unlabeled real data |
| System identification | Fit simulator parameters to real measurements | Physics and actuation gap | Needs instrumented real experiments |
| Residual or learned dynamics | Learn a correction to simulator dynamics from real data | Unmodeled effects | Needs real transition data |
| Teacher-student distillation | Train with privileged simulator state, then distill to deployable sensors | Partial observability | Two-stage training |
| Real-data fine-tuning | Adapt a pretrained model on a small set of real grasps | Residual gap of any source | Real robot time |
| Analytic or geometric labels with real-world filtering | Use physics-agnostic geometric criteria and conservative thresholds | Contact modeling uncertainty | Lower label fidelity |

```mermaid
flowchart TD
    A[Characterize Real Cell<br/>robot, gripper, camera, objects] --> B[Build Simulator<br/>gripper model, objects, sensor model]
    A --> C[Measure Real Parameters<br/>friction, mass, calibration, latency]
    C --> B
    B --> D[Randomize Parameters<br/>visual, physics, sensing, calibration]
    D --> E[Generate Grasp Data or Rollouts]
    E --> F[Train Policy or Quality Network]
    F --> G[Evaluate in Simulation]
    G --> H{Sim performance sufficient?}
    H -- No --> D
    H -- Yes --> I[Deploy with Safety Layer]
    I --> J[Real Trials on Held-Out Objects]
    J --> K{Gap acceptable?}
    K -- Yes --> L[Monitor and Log]
    K -- No --> M[Diagnose Gap Category]
    M --> C
    M --> N[Fine-Tune on Real Grasps]
    N --> F
    L --> O[(Real Outcome Data)]
    O --> N
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 360" width="840" height="360" font-family="sans-serif" font-size="12">
<title>Sim-to-Real Gap Sources and Countermeasures (svg_diagram)</title>
<rect x="0" y="0" width="840" height="360" fill="#ffffff" />
<text x="420" y="22" text-anchor="middle" font-size="14" font-weight="bold">Sim-to-Real Gap Sources and Countermeasures (svg_diagram)</text>
<rect x="30" y="50" width="220" height="130" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="140" y="74" text-anchor="middle" font-weight="bold">Simulator</text>
<text x="140" y="100" text-anchor="middle">Clean rendered depth</text>
<text x="140" y="120" text-anchor="middle">Rigid contacts, fixed friction</text>
<text x="140" y="140" text-anchor="middle">Ideal actuators</text>
<text x="140" y="160" text-anchor="middle">Perfect calibration</text>
<rect x="590" y="50" width="220" height="130" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="700" y="74" text-anchor="middle" font-weight="bold">Real Grasping Cell</text>
<text x="700" y="100" text-anchor="middle">Noisy depth with holes</text>
<text x="700" y="120" text-anchor="middle">Variable friction, compliance</text>
<text x="700" y="140" text-anchor="middle">Latency, backlash</text>
<text x="700" y="160" text-anchor="middle">Calibration error</text>
<line x1="250" y1="115" x2="590" y2="115" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrow4)" />
<text x="420" y="104" text-anchor="middle" fill="#b91c1c" font-weight="bold">reality gap</text>
<text x="420" y="134" text-anchor="middle" fill="#b91c1c" font-size="11">success drops from sim to hardware</text>
<rect x="30" y="230" width="180" height="90" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="120" y="254" text-anchor="middle" font-weight="bold">Randomize</text>
<text x="120" y="276" text-anchor="middle">Domain randomization</text>
<text x="120" y="294" text-anchor="middle">Automatic ranges</text>
<rect x="235" y="230" width="180" height="90" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="325" y="254" text-anchor="middle" font-weight="bold">Adapt</text>
<text x="325" y="276" text-anchor="middle">Pixel-level translation</text>
<text x="325" y="294" text-anchor="middle">Feature alignment</text>
<rect x="440" y="230" width="180" height="90" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="530" y="254" text-anchor="middle" font-weight="bold">Identify</text>
<text x="530" y="276" text-anchor="middle">System identification</text>
<text x="530" y="294" text-anchor="middle">Residual dynamics</text>
<rect x="645" y="230" width="165" height="90" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="727" y="254" text-anchor="middle" font-weight="bold">Fine-tune</text>
<text x="727" y="276" text-anchor="middle">Small real grasp</text>
<text x="727" y="294" text-anchor="middle">dataset</text>
<line x1="120" y1="230" x2="360" y2="136" stroke="#333" stroke-width="1.3" marker-end="url(#arrow4)" />
<line x1="325" y1="230" x2="400" y2="140" stroke="#333" stroke-width="1.3" marker-end="url(#arrow4)" />
<line x1="530" y1="230" x2="460" y2="140" stroke="#333" stroke-width="1.3" marker-end="url(#arrow4)" />
<line x1="727" y1="230" x2="500" y2="136" stroke="#333" stroke-width="1.3" marker-end="url(#arrow4)" />
<text x="420" y="345" text-anchor="middle" fill="#555">Countermeasures reduce the gap from both sides and are usually combined</text>
</svg>

---

### Perception Gap

#### Depth sensor modeling

Rendered depth is noise-free and dense, while real depth cameras (structured light, active stereo, time-of-flight) show characteristic artifacts. A realistic model typically includes:

- **Range-dependent noise:** the standard deviation grows with distance, roughly quadratically for triangulation-based sensors. A common form is $\sigma(z) = \sigma_0 + \sigma_2 z^2$.
- **Multiplicative speckle:** a relative perturbation $d' = d\,(1 + s\,n)$ with $n \sim \mathcal{N}(0,1)$.
- **Missing data (holes):** invalid pixels on specular, transparent, very dark, or steeply inclined surfaces, and out-of-range regions.
- **Edge artifacts:** dropout or flying pixels at depth discontinuities caused by projector-camera baseline shadows.
- **Quantization:** discrete depth steps.
- **Stereo or projector shadows:** invalid regions adjacent to tall objects.

Parameters should be fit to measurements from the actual sensor (for example, by imaging a flat wall at several distances and fitting noise versus range, and counting hole rates on representative materials), then randomized around those values to cover sensor-to-sensor and condition-to-condition variation.

#### RGB and appearance

Visual domain randomization varies textures, colors, lighting (direction, intensity, color temperature), camera intrinsics, backgrounds, distractor objects, and image noise. Related techniques:

- **Segmentation or depth as an intermediate representation:** a perception module converts RGB to an appearance-invariant form (object masks, depth), which the grasp network consumes.
- **Image-to-canonical translation:** a network maps randomized simulated images to a canonical simulated rendering, and the same network is applied to real images at deployment.
- **Pixel-level domain adaptation:** a generative model translates simulated images to look real, while preserving the geometry that determines grasp success. Unpaired translation methods and task-consistency losses are common choices. Published results report that adding such adaptation can reduce the amount of real data needed substantially. [Unverified] Magnitudes depend on the task, sensors, and baseline.
- **Pretrained visual encoders:** frozen or lightly tuned representations from large-scale pretraining can reduce overfitting to simulator textures.

#### Feature-level adaptation

A domain-adversarial setup trains a feature extractor $f_\theta$, a label predictor $c_\psi$, and a domain classifier $d_\omega$. A gradient reversal layer makes $f_\theta$ confuse the domain classifier:

$$\min_{\theta,\psi}\ \max_{\omega}\ \ \mathcal{L}_{task}(c_\psi(f_\theta(x_{sim})), y_{sim}) - \lambda\, \mathcal{L}_{domain}(d_\omega(f_\theta(x)), \text{domain})$$

This needs unlabeled real observations but no real grasp labels. It aligns marginal feature distributions, which does not guarantee that the decision boundary is correct for real physics. [Inference] Feature alignment helps most when the gap is perceptual and least when it is physical.

#### Geometry and point-cloud inputs

Point clouds and depth-derived crops let the model focus on local geometry around the gripper. Common augmentations include random point dropout, Gaussian jitter, partial-view masks (to mimic occlusion), and simulated multi-view fusion error. Transparent and highly reflective objects remain hard because the sensor returns invalid or wrong depth, and no amount of simulation randomization recovers information the sensor never provides.

---

### Physics Gap

#### Contact and friction

*Refresher: a friction cone bounds the tangential contact force by the normal force through Coulomb's law $\lVert f_t \rVert \le \mu f_n$, and an antipodal parallel-jaw grasp resists slip when the line connecting the two contacts lies inside both friction cones, which for a flat contact means the angle $\alpha$ between the contact normal and that line satisfies $\tan\alpha \le \mu$.*

Simulators approximate this continuum behavior. Notable modeling choices:

- **Friction cone approximation:** pyramidal cones are common, and they overestimate or underestimate friction depending on direction.
- **Contact model:** rigid-body engines resolve contacts with constraint solvers or penalty methods, with parameters (stiffness, damping, solver iterations, time step) that change grasp stability. Soft-contact formulations and compliant-contact models (for example, hydroelastic contact in some engines) can better represent finger pads.
- **Torsional and rolling friction:** many default contacts omit them, but they resist rotation about the grasp axis and object rolling. Enable the appropriate contact dimensionality or parameters in the chosen engine.
- **Time step and solver settings:** too coarse a time step or too few solver iterations produces jitter, penetration, or spurious stability, and a policy may learn to exploit it.
- **Collision geometry:** simulators use convex or decomposed collision meshes, which can differ from the visual mesh. Contacts then land on surfaces that do not match what the camera sees.

#### Typical randomization parameters

| Parameter | Randomization approach | Notes |
| --- | --- | --- |
| Friction coefficient | Uniform or log-uniform around a measured nominal, per object and per finger | Real coefficients vary with material, wear, and contamination |
| Torsional and rolling friction | Scaled relative to sliding friction | Affects rotation about the grasp axis |
| Object mass | Scale factor around mesh-derived mass | Hidden contents cause real mass to deviate |
| Center of mass | Random offset within the object bounds | Drives rotation under gravity |
| Object scale and shape | Small anisotropic scaling, mesh perturbation | Covers scanning error and manufacturing variation |
| Finger pad stiffness and damping | Randomized contact softness | Affects effective grip and slip |
| Gripper force and speed | Randomize commanded force, closing speed, and applied-force error | Models regulator inaccuracy |
| Gripper width calibration | Offset on the commanded and measured opening | Models encoder and backlash error |
| Controller gains and delay | Randomize PD gains and action latency | Models actuation lag |
| Camera extrinsics | Small rotation and translation perturbation | Models hand-eye calibration error |
| Camera intrinsics | Focal length and principal point jitter | Models calibration drift |
| Observation latency | Random delay of observations | Models transport and compute delay |
| Object initial pose | Random stable poses and clutter | Covers scene variation |

These ranges are starting points and should be set from measurements of the real cell. [Inference] Ranges derived from measurement tend to generalize better than arbitrarily wide ranges, because very wide ranges include simulators with no feasible grasp.

#### System identification

System identification fits simulator parameters to real measurements. Given real trajectories $\{(s_i^{real}, a_i)\}$ and a simulator rollout $s_i^{sim}(\xi; a_i)$ under the same actions, solve

$$\hat{\xi} = \arg\min_{\xi}\ \sum_{i}\left\lVert W\left(s_i^{real} - s_i^{sim}(\xi; a_i)\right)\right\rVert^2$$

where $W$ weights state components. Typical measurements for grasping:

- **Friction:** inclined-plane or pull tests with the actual finger pad material and objects.
- **Mass and center of mass:** scale measurements and balance tests.
- **Gripper dynamics:** record commanded versus measured width, force, and closing time.
- **Camera and hand-eye calibration:** calibration targets and residual analysis.
- **Latency:** timestamped loopback tests across sensing, compute, and actuation.

Optimization can use black-box methods (CMA-ES, Bayesian optimization), gradient-based fitting through differentiable simulators where available, or simulation-based inference that returns a posterior over parameters. The posterior can then define the randomization distribution $p_\phi(\xi)$, which links identification to randomization.

#### Learned residual dynamics

A neural network corrects the simulator's prediction using real transition data:

$$s_{t+1} = f_{sim}(s_t, a_t) + g_\psi(s_t, a_t)$$

Actuator networks (learning the mapping from commanded to achieved joint response from real logs) are a common example. Residual models are useful when a specific effect (gripper backlash, finger compliance) is systematic but hard to model analytically. They need real data covering the operating range, and they can extrapolate poorly outside it.

---

### Automatic Domain Randomization

Choosing randomization ranges by hand is time-consuming. Automatic domain randomization (ADR) widens each parameter's range progressively while the policy keeps performing well. For each parameter, maintain a lower bound $\phi^-$ and upper bound $\phi^+$ starting at the nominal value. Periodically pin one parameter to a boundary, evaluate the policy, and compare the mean performance to thresholds:

$$\phi^{\pm} \leftarrow \begin{cases}
\phi^{\pm} \pm \delta & \text{if } \bar{P}_{boundary} > P_{high}\ \text{(widen the range)}\\[2pt]
\phi^{\pm} \mp \delta & \text{if } \bar{P}_{boundary} < P_{low}\ \text{(shrink the range)}\\[2pt]
\phi^{\pm} & \text{otherwise}
\end{cases}$$

Ranges that grow automatically produce a curriculum from easy to hard simulators. This approach underpinned simulation-trained dexterous in-hand manipulation on a physical hand, where a memory-equipped policy adapted to the variation it experienced. The code example below implements a compact version.

---

### Privileged Information and Teacher-Student Training

In simulation, exact state is available (object pose, mass, friction, contact forces), while the deployed system observes only noisy sensors.

1. **Teacher:** trained with reinforcement learning or optimization using privileged state, which makes learning faster and more stable.
2. **Student:** trained to imitate the teacher using only deployable observations (cropped depth, proprioception, tactile), often with a history encoder that infers hidden parameters such as friction or mass from recent interaction.
3. **Deployment:** the student runs on hardware.

An adaptation module that estimates an environment-parameter latent from recent observations and actions lets the policy adjust to the real friction or mass without explicit identification. [Inference] History-based adaptation works best when the information needed (for example, slip) is visible in the observation stream during the first moments of contact.

---

### Data Generation Approaches for Grasp Quality Models

| Approach | Label source | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Analytic metrics on meshes | Force closure, Ferrari-Canny, robust force closure under sampled noise | Fast, no physics engine, large scale | Assumes rigid contacts and Coulomb friction, ignores dynamics |
| Physics rollouts | Simulated lift, shake, and hold | Captures dynamics, compliance, inertia | Depends on contact-model fidelity, slower |
| Rollouts with randomized physics | Same, over randomized $\xi$ | Labels reflect parameter uncertainty | Noisier labels, needs more data |
| Real self-supervised trials | Physical lift verification | Matches deployment exactly | Slow, wears hardware |
| Hybrid | Pretrain on simulation labels, fine-tune on real outcomes | Combines scale and fidelity | Needs both pipelines |

Analytic-label pipelines have shown that a quality network trained only on synthetic depth images can transfer to real hardware for parallel-jaw and suction grasping, especially when depth noise is modeled and robust (noise-averaged) labels are used. Physics-rollout datasets extend this to 6-DoF grasps, and they depend on how well the simulator's contacts match reality.

**Practical rules**

- Generate labels under randomized friction and pose noise so the label reflects robustness, not just nominal feasibility.
- Render depth with a calibrated sensor model, not clean z-buffers.
- Split by object, not by grasp, when validating generalization.
- Keep a record of the simulator version, contact parameters, and randomization ranges with the dataset.

---

### End-Effector-Specific Considerations

#### Parallel-jaw grippers

- **Pad friction and compliance:** model the real pad material, and randomize the coefficient over a measured range. Compliance changes the contact patch and torsional resistance.
- **Grip force regulation:** commanded and achieved forces differ, so randomize force error and closing speed.
- **Finger geometry:** simulate the actual finger shape and the clearance needed for insertion, since fingertip collisions with neighbors are a frequent real failure.
- **Width calibration:** an offset between commanded and actual jaw opening shifts contact points, which matters for thin objects.
- **Grasp-aligned depth crops:** keep the crop alignment, scale, and gripper-depth convention identical between simulation and deployment.

#### Suction grippers

- The seal depends on local surface flatness, curvature, porosity, and cup deformation, which are hard to simulate faithfully. Analytic spring-based seal models and wrench-resistance checks are common label sources.
- A vacuum pressure reading gives a direct real-world success signal for fine-tuning and monitoring.
- Real failure modes include leakage on textured or porous surfaces and insufficient hold on heavy items. Calibrate success predictions against real seal outcomes before trusting simulated labels.

#### Multi-fingered hands

- High-dimensional contact-rich interaction magnifies contact-model error, so identification of finger friction, joint stiffness, tendon or gear backlash, and actuator dynamics matters more.
- Large-scale randomization combined with teacher-student training and memory-equipped policies has been the main route to hardware transfer.
- Retargeted human hand data and teleoperated demonstrations can supplement simulation when contact physics is the dominant gap.

#### Soft and compliant grippers

- Finite-element or reduced-order soft-body models improve realism at high computational cost.
- Learned or data-driven models of finger deformation (fitted to real measurements) can substitute for full simulation.
- Because soft-gripper behavior is difficult to simulate, real-data fine-tuning typically carries more of the transfer burden. [Inference]

#### Tactile sensing

- Tactile images from gel-based sensors have a large sim-to-real gap, since simulating gel deformation and optics accurately is hard.
- Pipelines often use low-dimensional contact features (contact location, normal force estimates) that simulate more reliably, or they collect tactile data on the real robot.

---

### Control and Calibration

- **Compliant execution:** run the grasp approach and closing under a compliant controller, so small pose errors lead to bounded contact force instead of collision. Compliance reduces sensitivity to calibration error that randomization cannot fully absorb.
- **Hand-eye calibration:** residual calibration error (millimeters to a centimeter) produces systematic grasp offsets. Randomize it in training, and recalibrate regularly on hardware.
- **Tool-center-point calibration:** an error in the TCP offset shifts the grasp location, and it is amplified by gripper orientation.
- **Closed-loop correction:** wrist cameras and visual servoing during the approach reduce dependence on open-loop calibration.
- **Latency handling:** include observation and action delay in simulation, or use state prediction to compensate.
- **Action smoothing and limits:** the real robot's velocity, acceleration, and jerk limits should be present in simulation so that trajectories remain feasible.

---

### Implementation Example

**Example**

The following three Python snippets illustrate (1) a depth-sensor noise model, (2) an automatic domain randomization controller, and (3) a toy experiment that shows how randomization changes the behavior of a grasp-success predictor when the real friction differs from the nominal simulator. All of them are self-contained and use placeholder physics. Replace them with a real simulator, a measured sensor model, and recorded grasp data for practical work.

#### 1. Depth sensor corruption model

```python
import numpy as np
from scipy import ndimage as ndi


def corrupt_depth(depth, rng,
                  sigma_base=0.0005, sigma_quad=0.0015,
                  speckle=0.005, hole_density=0.002, hole_radius=2,
                  edge_thresh=0.02, edge_drop=0.7, quantum=0.001):
    """Apply a simple structured-light / stereo-style noise model to a metric depth map.

    depth: (H, W) array in meters, with 0 marking invalid pixels.
    Returns a corrupted copy. Parameters should be fit to the real sensor and then
    randomized around the fitted values for each training sample.
    """
    d = depth.astype(np.float64).copy()
    valid = d > 0

    # 1) Range-dependent additive noise: std grows roughly quadratically with distance
    sigma = sigma_base + sigma_quad * d ** 2
    d = d + rng.normal(size=d.shape) * sigma

    # 2) Multiplicative speckle
    d = d * (1.0 + speckle * rng.normal(size=d.shape))

    # 3) Random hole blobs (specular, absorbing, or out-of-range patches)
    seeds = rng.random(d.shape) < hole_density
    holes = ndi.binary_dilation(seeds, structure=np.ones((3, 3)), iterations=hole_radius)

    # 4) Dropout at depth discontinuities (projector shadow, mixed pixels)
    gy, gx = np.gradient(depth)
    edges = ndi.binary_dilation(np.hypot(gx, gy) > edge_thresh, iterations=1)
    edges &= rng.random(d.shape) < edge_drop

    # 5) Quantization
    d = np.round(d / quantum) * quantum

    d[~valid | holes | edges] = 0.0
    d[d < 0] = 0.0
    return d.astype(np.float32)


def randomized_depth(depth, rng):
    """Sample noise parameters per image so the network sees varied sensor conditions."""
    return corrupt_depth(
        depth, rng,
        sigma_base=rng.uniform(0.0002, 0.001),
        sigma_quad=rng.uniform(0.0005, 0.003),
        speckle=rng.uniform(0.0, 0.01),
        hole_density=rng.uniform(0.0, 0.006),
        edge_drop=rng.uniform(0.3, 0.9),
    )


if __name__ == "__main__":
    rng = np.random.default_rng(0)
    depth = np.full((120, 160), 0.60)      # table plane at 0.60 m
    depth[40:80, 60:110] = 0.55            # box top, 5 cm tall
    noisy = randomized_depth(depth, rng)
    valid = noisy > 0
    print(f"invalid fraction: {(~valid).mean():.3f}")
    print(f"mean abs error on valid pixels (mm): {1000 * np.abs(noisy - depth)[valid].mean():.2f}")
```

**Output**

Illustrative console output. Actual values depend on the random seed and library versions:

```text
invalid fraction: 0.047
mean abs error on valid pixels (mm): 0.92
```

#### 2. Automatic domain randomization controller

```python
import numpy as np


class RandParam:
    """One randomized simulator parameter with an adaptive range [lo, hi]."""

    def __init__(self, name, nominal, lo_limit, hi_limit, delta):
        self.name, self.nominal = name, nominal
        self.lo_limit, self.hi_limit, self.delta = lo_limit, hi_limit, delta
        self.lo = self.hi = nominal            # start with no randomization
        self.buf = {"lo": [], "hi": []}

    def sample(self, rng):
        return float(rng.uniform(self.lo, self.hi))

    def report(self, side, perf, m=16, p_high=0.8, p_low=0.4):
        self.buf[side].append(perf)
        if len(self.buf[side]) < m:
            return
        mean, self.buf[side] = float(np.mean(self.buf[side])), []
        if side == "hi":
            if mean > p_high:
                self.hi = min(self.hi + self.delta, self.hi_limit)      # widen
            elif mean < p_low:
                self.hi = max(self.hi - self.delta, self.nominal)       # shrink
        else:
            if mean > p_high:
                self.lo = max(self.lo - self.delta, self.lo_limit)
            elif mean < p_low:
                self.lo = min(self.lo + self.delta, self.nominal)


class ADR:
    def __init__(self, params, boundary_prob=0.5, seed=0):
        self.params = {p.name: p for p in params}
        self.p_boundary = boundary_prob
        self.rng = np.random.default_rng(seed)

    def sample_episode(self):
        """Sample all parameters inside their ranges, optionally pinning one to a boundary."""
        values = {n: p.sample(self.rng) for n, p in self.params.items()}
        pinned = None
        if self.rng.random() < self.p_boundary:
            name = str(self.rng.choice(list(self.params)))
            side = str(self.rng.choice(["lo", "hi"]))
            p = self.params[name]
            values[name] = p.lo if side == "lo" else p.hi
            pinned = (name, side)
        return values, pinned

    def report(self, pinned, perf):
        if pinned is not None:
            self.params[pinned[0]].report(pinned[1], perf)


def toy_performance(v):
    """Stand-in for 'evaluate the current policy in a simulator with parameters v'."""
    stress = (abs(v["friction"] - 0.6) / 0.6
              + abs(v["mass_scale"] - 1.0)
              + abs(v["cam_shift_cm"]) / 2.0)
    return float(np.clip(1.0 - 0.35 * stress, 0.0, 1.0))


if __name__ == "__main__":
    adr = ADR([
        RandParam("friction", nominal=0.6, lo_limit=0.2, hi_limit=1.2, delta=0.02),
        RandParam("mass_scale", nominal=1.0, lo_limit=0.5, hi_limit=2.0, delta=0.05),
        RandParam("cam_shift_cm", nominal=0.0, lo_limit=-2.0, hi_limit=2.0, delta=0.1),
    ])
    for _ in range(20000):
        values, pinned = adr.sample_episode()
        adr.report(pinned, toy_performance(values))
    for name, p in adr.params.items():
        print(f"{name:13s} range [{p.lo:.2f}, {p.hi:.2f}]")
```

**Output**

Illustrative console output. The final ranges depend on the performance function, thresholds, and seed:

```text
friction      range [0.34, 0.86]
mass_scale    range [0.70, 1.45]
cam_shift_cm  range [-0.90, 0.90]
```

#### 3. Toy experiment: nominal simulator vs. randomized simulator

A grasp succeeds when the contact misalignment angle $\alpha$ satisfies the friction-cone condition $\tan\alpha < \mu$ and the grasp-center offset is small enough for friction to resist the gravity torque. The predictor sees only a noisy estimate of $\alpha$ and the offset, not the friction coefficient. The nominal simulator uses a fixed $\mu = 0.5$, while the real cell has lower friction and noisier angle estimates.

```python
import numpy as np
from sklearn.ensemble import HistGradientBoostingClassifier
from sklearn.metrics import roc_auc_score


def physics_success(alpha, offset, mu):
    cone_ok = np.tan(alpha) < mu                 # antipodal / friction-cone condition
    torque_ok = offset < (0.005 + 0.04 * mu)     # offset limit grows with friction
    return (cone_ok & torque_ok).astype(int)


def make_split(n, rng, mu_fn, sigma_fn):
    alpha = rng.uniform(0, np.deg2rad(45), n)
    offset = rng.uniform(0, 0.03, n)
    mu, sigma = mu_fn(rng, n), sigma_fn(rng, n)
    y = physics_success(alpha, offset, mu)
    X = np.c_[np.rad2deg(alpha + rng.normal(size=n) * sigma),      # noisy angle estimate (deg)
              offset + rng.normal(size=n) * 0.002]                 # noisy offset estimate (m)
    return X, y


def ece(p, y, bins=10):
    idx = np.minimum((p * bins).astype(int), bins - 1)
    return sum(abs(y[idx == b].mean() - p[idx == b].mean()) * (idx == b).mean()
               for b in range(bins) if (idx == b).any())


nominal_sim = (lambda r, n: np.full(n, 0.5),
               lambda r, n: np.full(n, np.deg2rad(0.5)))
domain_rand = (lambda r, n: r.uniform(0.15, 0.85, n),
               lambda r, n: r.uniform(0.0, np.deg2rad(4.0), n))
real_world = (lambda r, n: r.uniform(0.2, 0.4, n),
              lambda r, n: np.full(n, np.deg2rad(2.5)))

rng = np.random.default_rng(0)
X_real, y_real = make_split(20000, rng, *real_world)
print(f"real-world base success rate: {y_real.mean():.2f}")

for name, cfg in [("nominal simulator", nominal_sim), ("randomized simulator", domain_rand)]:
    X, y = make_split(60000, rng, *cfg)
    clf = HistGradientBoostingClassifier(max_iter=200, learning_rate=0.1, random_state=0).fit(X, y)
    p = clf.predict_proba(X_real)[:, 1]
    sel = p >= 0.8                                   # execute only confident grasps
    print(f"{name:21s} AUC {roc_auc_score(y_real, p):.2f}  ECE {ece(p, y_real):.2f}  "
          f"selected {sel.mean():.2f}  success|selected {y_real[sel].mean():.2f}")
```

**Output**

Illustrative console output. Exact numbers depend on the seed and library version, but the pattern is the point: the nominal-simulator model is overconfident on the real cell, while the randomized-simulator model is better calibrated and executes fewer, safer grasps:

```text
real-world base success rate: 0.21
nominal simulator     AUC 0.84  ECE 0.30  selected 0.46  success|selected 0.43
randomized simulator  AUC 0.85  ECE 0.15  selected 0.21  success|selected 0.86
```

This toy model has a known structure, so it exaggerates cleanly what happens in practice: ranking quality (AUC) can look similar for both models while calibration and the success rate of confidently selected grasps differ substantially. Real systems should also verify that the randomization range actually contains the real parameter values.

---

### Evaluation and Gap Measurement

| Metric | Description |
| --- | --- |
| Real grasp success rate | Successful lifts divided by physical attempts, with confidence intervals |
| Sim-to-real gap $\Delta$ | Simulated success minus real success on matched conditions |
| Selected-grasp precision | Success rate among grasps above the execution threshold |
| Calibration (ECE, Brier score) | Whether predicted probabilities match real frequencies |
| Held-out object performance | Success on objects excluded from training |
| Clutter clearance rate | Fraction of objects removed from a bin |
| Picks per hour | Throughput including failed attempts and retries |
| Sim-real rank agreement | Whether policy rankings in simulation match rankings on hardware |

Simulation is also used to compare candidate policies before real testing. A useful property of an evaluation simulator is that it ranks policies in the same order as reality, and rank correlation and rank-violation measures quantify this. [Inference] A simulator with a moderate absolute gap can still be valuable for policy selection if the ranking is preserved.

**Example**

A policy achieves 475 successes in 500 simulated grasps (95.0%) and 38 successes in 50 real grasps (76.0%).

- Sim-to-real gap: $\Delta = 0.95 - 0.76 = 0.19$, or 19 percentage points.
- The Wilson 95% interval for the real success rate is approximately $[0.63, 0.86]$, and the simulated interval is narrow, roughly $[0.93, 0.96]$.
- The gap is therefore somewhere between about 9 and 32 percentage points. Fifty real trials leave wide uncertainty, so deciding whether an intervention (for example, adding friction randomization) helped requires more trials or a paired design with matched object and pose sets.

**Key Points**

- Evaluate on objects, scenes, and poses that were not used for training or tuning.
- Record each real failure with a category (perception, calibration, slip, collision, seal failure, reach) so that the gap can be attributed.
- Use a fixed evaluation protocol, including the object set, bin layout, and success definition (held after lift, held after shake, placed at target).

---

### Diagnosing the Gap

| Observation on hardware | Likely cause | Check |
| --- | --- | --- |
| Grasps consistently miss in one direction | Hand-eye or TCP calibration error | Place a known target and measure systematic offset |
| Many predicted grasps land on invalid or empty pixels | Depth holes or noise unmodeled | Compare invalid-pixel statistics between real and simulated depth |
| Gripper closes properly but object slips during lift | Friction overestimated, grip force lower than commanded | Measure real friction, log achieved force |
| Object rotates about the grasp axis | Offset from center of mass, low torsional friction | Randomize center of mass, enable torsional friction, check pad geometry |
| Success drops on transparent or shiny objects | Sensor returns invalid or wrong depth | Test with sensor-specific materials, consider alternate sensing |
| Policy hesitates or oscillates | Latency or controller lag not modeled | Measure end-to-end delay, add to simulation |
| Fingers collide with neighboring objects | Finger geometry or clutter model inaccurate | Verify collision geometry, add clearance margin |
| Good ranking but poor absolute precision | Overconfident scores | Recalibrate on real data, raise the threshold |
| Performance varies day to day | Wear, lighting change, calibration drift | Log environment conditions, schedule recalibration |

Attribution works best when ablations isolate one gap category at a time, for example by replaying real depth images through the simulator-trained network to test perception separately from physics.

---

### Fine-Tuning on Real Data

A few hundred to a few thousand real grasps can close much of the remaining gap. [Unverified] The required amount depends on the size of the gap, the model, and the object variety.

- **Full or partial fine-tuning:** adapt the final layers, or all layers with a low learning rate, on real outcomes.
- **Mixed training:** combine simulated and real batches, with real samples upweighted, to avoid forgetting simulated diversity.
- **Calibration on real data:** fit a temperature or a monotone mapping on a held-out real set, which corrects overconfidence cheaply.
- **Active collection:** choose real trials that the model finds uncertain, or that fall in underrepresented regions, instead of random grasps.
- **Selection bias:** if only the model's top-scored grasps are executed, real data covers a narrow region. Include exploratory grasps to learn about low-score regions.
- **Safeguards:** real self-supervised collection needs force limits, reset procedures, and verification signals (gripper aperture, weight, vision).

---

### Common Pitfalls

- **Exploiting simulator artifacts:** policies can rely on unrealistic contact stability or solver quirks. Inspect rollouts, vary solver settings, and test across more than one physics configuration.
- **Over-wide randomization:** includes unsolvable simulators, producing conservative or unstable policies. Use measured ranges or ADR.
- **Under-wide randomization:** real parameters fall outside the training distribution. Validate that real measurements lie inside the ranges.
- **Randomizing the wrong things:** time spent randomizing textures does not help if the dominant gap is friction or calibration. Diagnose first.
- **Inconsistent preprocessing:** differences in depth cropping, resizing, normalization, or coordinate conventions between simulation and deployment cause silent failures.
- **Label noise from randomized physics:** noisy labels need more data and calibrated outputs, not only higher accuracy.
- **Object-level leakage:** reporting metrics on objects seen during training overstates generalization.
- **Ignoring kinematics and collisions:** a high-quality grasp that is unreachable or collides wastes the candidate budget, so evaluate grasp scoring together with reachability and collision checks.
- **Model and hardware drift:** pad wear, camera shifts, and lighting changes degrade performance over time. Monitor calibration and success statistics continuously.

Behavior varies with the simulator, sensor, gripper, and software versions, so published transfer results should be validated in the target cell.

---

### Safety Considerations

- Enforce joint, velocity, workspace, and force limits in the low-level controller, independent of the learned model.
- Begin real trials with reduced speed and a conservative execution threshold, and raise them as real success statistics accumulate.
- Use compliant control and force-threshold termination during approach and closing.
- Treat model outputs as proposals. Filter by reachability, collision, and a confidence threshold, with a defined fallback (heuristic grasp, re-observation, or human assistance) when no candidate qualifies.
- Keep an emergency stop within reach during all real-world data collection and testing.

---

### Design Checklist

1. Define the target cell: robot, gripper, sensor, object set, and success criterion.
2. Characterize the real sensor (noise versus range, hole rates, edge behavior) and model it in simulation.
3. Measure real friction, mass, center of mass, gripper force and width behavior, latency, and calibration residuals.
4. Build accurate gripper and object models, with collision geometry that matches the visible shape.
5. Choose label sources: analytic robust labels, physics rollouts, or both, generated under randomized parameters.
6. Set randomization ranges from measurements, or use adaptive ranges, and confirm that real values fall inside them.
7. Train with an imbalance-aware loss and calibrate outputs on held-out data.
8. Evaluate in simulation on held-out objects, then on hardware with confidence intervals.
9. Attribute failures by gap category and fix the dominant source first.
10. Fine-tune on a small real dataset with exploratory grasps and real-data calibration.
11. Deploy with compliant control, a conservative threshold, a safety layer, and continuous logging.
12. Re-validate after changes in hardware, calibration, objects, or software versions.

---

**Conclusion**

Sim-to-real transfer for grasping succeeds when each source of the reality gap is addressed with the technique that targets it: calibrated sensor models and adaptation for perception, measured and randomized physics for contact and actuation, calibration and compliant control for system error, and a small amount of real data to close the remainder. Randomization trades peak simulated performance for robustness and calibrated confidence, and adaptive ranges and system identification keep that trade-off grounded in measurements. End-effector type determines which gaps dominate, with friction and finger compliance critical for parallel-jaw grippers, seal physics for suction, and contact-rich dynamics for multi-fingered hands. Rigorous held-out evaluation with confidence intervals and categorized failure analysis keeps the process honest and shows where to invest next.

**Related Topics**

- Machine learning for grasp success prediction and calibration
- Domain randomization and automatic domain randomization for manipulation
- System identification and differentiable simulation for contact-rich tasks
- Depth sensor noise modeling and simulation of structured-light and stereo cameras
- Hand-eye calibration and tool-center-point calibration
- Teacher-student distillation and adaptation modules for dexterous manipulation
- Digital twins and real-to-sim scene reconstruction for grasp evaluation
- Contact modeling, friction identification, and soft-contact simulation
- Suction seal modeling and vacuum gripper characterization
- Self-supervised real-world grasp data collection and active learning
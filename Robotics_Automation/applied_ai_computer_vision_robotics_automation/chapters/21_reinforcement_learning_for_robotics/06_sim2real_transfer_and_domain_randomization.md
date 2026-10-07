## Sim2Real Transfer and Domain Randomization


### Overview

Sim2Real transfer refers to the practice of training reinforcement learning policies in simulation and deploying them on physical robots, motivated by the fact that simulated environments allow massively parallel, fast, cheap, and safe data collection compared to real-world robot interaction. The central obstacle is the **reality gap**: discrepancies between simulated and real dynamics, sensing, and visual appearance that cause policies trained purely in simulation to perform poorly or fail entirely when deployed on hardware. Domain randomization is the most widely used technique for closing this gap, alongside system identification, domain adaptation, and residual physics correction.

### The Reality Gap

#### Sources of Discrepancy

**Key Points**

- **Dynamics mismatch**: simulators approximate friction, contact forces, actuator response, motor backlash, and cable/tendon dynamics imperfectly; real robots exhibit behaviors (stiction, compliance, delay) that are difficult to model exactly.
- **Sensor mismatch**: simulated cameras, depth sensors, and force-torque sensors lack real-world noise characteristics, lens distortion, motion blur, and lighting variation unless explicitly modeled.
- **Visual mismatch**: simulated rendering (textures, lighting, shadows, reflections) differs systematically from real camera images, which is especially damaging for vision-based policies trained end-to-end on RGB input.
- **Unmodeled physical effects**: cable drag, thermal effects on motors, wear-induced backlash, and other slow-varying or hard-to-simulate physical phenomena accumulate over a robot's operational life and are essentially never present in simulation.

A policy trained to exploit precise, deterministic simulated dynamics (a form of overfitting to the simulator) will frequently fail when those exact dynamics do not hold on hardware — this failure mode motivates most sim2real techniques.

### Domain Randomization

#### Core Idea

Domain randomization (DR) trains a policy across a distribution of simulated environments with randomized physical and/or visual parameters, rather than a single fixed simulation configuration. The intuition is that if a policy performs well across a sufficiently wide distribution of simulated variations, the real world — assumed to lie within or near that distribution — becomes just another sample the policy has effectively already seen during training.

$$\theta^* = \arg\max_\theta \, \mathbb{E}_{\xi \sim p(\xi)} \left[\mathbb{E}_{\tau \sim \pi_\theta, \xi}\left[\sum_t \gamma^t r_t\right]\right]$$

where $\xi$ represents randomized environment parameters (friction coefficients, masses, sensor noise, visual textures) sampled from a distribution $p(\xi)$ at the start of each training episode, and the outer expectation is estimated by randomizing $\xi$ across training rollouts.

```mermaid
flowchart TD
    A["Define randomization ranges: friction, mass, damping, visuals, latency"] --> B["Sample env parameters ξ per episode"]
    B --> C["Roll out policy π_θ in randomized simulated env"]
    C --> D["Aggregate experience across many randomized envs"]
    D --> E["Update policy θ via RL algorithm"]
    E --> B
    D --> F["Deploy π_θ on real robot"]
```

#### Dynamics Randomization

Physical simulation parameters are randomized per episode or per rollout, commonly including:

- Link masses and inertias
- Friction and restitution coefficients at contact surfaces
- Motor gains, torque limits, and actuator delay
- Joint damping and stiffness
- Sensor noise magnitude and bias
- Observation and action latency

#### Visual Domain Randomization

For vision-based policies, visual properties of the simulated scene are randomized to prevent the policy (or its perception module) from overfitting to simulator-specific rendering artifacts:

- Textures and colors of objects, robot links, background, and floor
- Lighting position, intensity, and color temperature
- Camera position, field of view, and intrinsic parameters
- Distractor objects placed randomly in the scene
- Post-processing noise (blur, compression artifacts, sensor noise)

This approach, sometimes distinguished as **visual domain randomization**, was notably used in early sim2real manipulation work (e.g., OpenAI's Dactyl in-hand manipulation system) to train vision-based policies entirely in simulation with randomized rendering, without requiring photorealistic simulation.

#### Domain Randomization Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 300">
<text x="370" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Domain Randomization Across Parallel Envs (svg_diagram)</text>
<rect x="30" y="60" width="130" height="90" rx="6" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="95" y="90" text-anchor="middle" font-size="11" fill="#1a1a1a">Env 1</text>
<text x="95" y="108" text-anchor="middle" font-size="10" fill="#555">friction=0.3</text>
<text x="95" y="123" text-anchor="middle" font-size="10" fill="#555">mass=1.2x</text>
<rect x="190" y="60" width="130" height="90" rx="6" fill="#fef7e0" stroke="#f9ab00" stroke-width="1.5" />
<text x="255" y="90" text-anchor="middle" font-size="11" fill="#1a1a1a">Env 2</text>
<text x="255" y="108" text-anchor="middle" font-size="10" fill="#555">friction=0.8</text>
<text x="255" y="123" text-anchor="middle" font-size="10" fill="#555">texture=wood</text>
<rect x="350" y="60" width="130" height="90" rx="6" fill="#e6f4ea" stroke="#34a853" stroke-width="1.5" />
<text x="415" y="90" text-anchor="middle" font-size="11" fill="#1a1a1a">Env 3</text>
<text x="415" y="108" text-anchor="middle" font-size="10" fill="#555">latency=40ms</text>
<text x="415" y="123" text-anchor="middle" font-size="10" fill="#555">light=dim</text>
<rect x="510" y="60" width="130" height="90" rx="6" fill="#f3e8fd" stroke="#a142f4" stroke-width="1.5" />
<text x="575" y="90" text-anchor="middle" font-size="11" fill="#1a1a1a">Env N</text>
<text x="575" y="108" text-anchor="middle" font-size="10" fill="#555">noise=high</text>
<text x="575" y="123" text-anchor="middle" font-size="10" fill="#555">damping=0.1</text>
<line x1="95" y1="150" x2="330" y2="210" stroke="#333" stroke-width="1" />
<line x1="255" y1="150" x2="330" y2="210" stroke="#333" stroke-width="1" />
<line x1="415" y1="150" x2="380" y2="210" stroke="#333" stroke-width="1" />
<line x1="575" y1="150" x2="430" y2="210" stroke="#333" stroke-width="1" />
<rect x="290" y="210" width="180" height="60" rx="6" fill="#fce8e6" stroke="#ea4335" stroke-width="1.5" />
<text x="380" y="235" text-anchor="middle" font-size="12" fill="#1a1a1a">Single robust policy π_θ</text>
<text x="380" y="253" text-anchor="middle" font-size="11" fill="#555">deployed on real hardware</text>
</svg>

### Automatic Domain Randomization (ADR)

Manually specifying randomization ranges requires guessing appropriate bounds — too narrow, and the reality gap remains uncovered; too wide, and the task can become unsolvable or the resulting policy overly conservative. **Automatic Domain Randomization (ADR)**, introduced in OpenAI's Dactyl / Rubik's Cube work, addresses this by starting with a narrow randomization range and automatically expanding it over training as the policy demonstrates competence at the current difficulty level, using performance thresholds to decide when to widen each parameter's range. This removes much of the manual tuning burden and has been reported to produce policies that transfer to physical hardware with emergent robustness to effects not explicitly modeled, including robustness to perturbations the training distribution did not explicitly include. [Unverified: this emergent generalization result is as reported by the original authors on their specific manipulation task; the extent to which it generalizes to arbitrary robotic tasks is not established.]

### System Identification

Rather than randomizing broadly across a wide parameter distribution, **system identification (sysID)** estimates the real robot's actual physical parameters (mass, friction, motor characteristics) through calibration experiments, then either configures the simulator to closely match the identified real system or narrows the domain randomization range around the identified values. This produces simulations closer to a single accurate real-world match rather than covering a broad distribution, trading off robustness (the policy is not tested against a wide range of possible dynamics) against fidelity (the simulation more closely reflects the actual deployment target).

#### Online System Identification

Some approaches identify system parameters online, at deployment or even during a rollout, by observing recent state trajectories and adjusting the internal model or policy conditioning accordingly. This connects to model-based reinforcement learning's ensemble uncertainty concepts, since online identification can be viewed as continually refining an estimate of true dynamics parameters as new real data becomes available.

### Domain Adaptation

Distinct from domain randomization, **domain adaptation** techniques explicitly attempt to align or bridge the simulated and real domains rather than training robustness across a wide simulated distribution.

#### Feature-Level Domain Adaptation

Adversarial domain adaptation trains a feature extractor such that a discriminator cannot distinguish whether extracted features originated from simulated or real observations, encouraging the policy's perception module to learn domain-invariant representations.

#### Pixel-Level Domain Adaptation (CycleGAN-style)

Image-to-image translation networks (e.g., CycleGAN-based approaches) can translate simulated rendered images toward a more photorealistic, real-like appearance (or vice versa, translating real images toward the simulator's rendering style), reducing the visual mismatch a vision-based policy encounters at deployment without requiring the policy itself to be retrained on real images.

### Residual Physics and Hybrid Approaches

Rather than relying purely on simulation, hybrid approaches combine simulation-trained policies with a **residual correction** learned from limited real-world data:

$$a_{\text{real}} = \pi_{\text{sim}}(s) + \Delta\pi_\phi(s)$$

The base policy $\pi_{\text{sim}}$ is trained entirely in simulation (potentially with domain randomization), and a small residual policy $\Delta\pi_\phi$ is fine-tuned on real robot data to correct for whatever the simulator failed to capture — requiring far less real data than training a policy from scratch on hardware, since the bulk of the behavior is already learned in simulation.

### Application to Robotics

#### Locomotion

Domain randomization is standard practice in legged robot locomotion research (quadrupeds, bipeds), where dynamics randomization over friction, terrain, payload mass, and motor characteristics — combined with massively parallel GPU simulation (Isaac Gym-style environments) — has enabled policies trained purely in simulation to walk, trot, and recover from pushes on physical hardware without additional real-world fine-tuning in many published results.

#### Manipulation

In-hand manipulation and grasping tasks commonly combine dynamics randomization (object mass, friction, hand-object contact parameters) with visual domain randomization (textures, lighting, distractor objects) when policies operate from camera input, since manipulation tasks are especially sensitive to contact dynamics mismatch and to vision-side domain gap when grasp success depends on precise pose estimation.

#### Sensor Modeling for Sim2Real

**Key Points**

- Accurately modeling sensor noise characteristics (camera exposure noise, depth sensor dropout near reflective or transparent surfaces, IMU drift) is often as important as modeling dynamics randomization, since a policy that has never seen realistic sensor noise during training may misinterpret noisy real sensor readings as meaningful state changes.
- Action and observation latency randomization (simulating the real control loop's communication and processing delay) is commonly included in dynamics randomization, since real robotic control loops rarely have zero-latency actuation or sensing.

#### Curriculum and Progressive Randomization

Rather than exposing the policy to the full randomization range from the start of training, curricula that gradually widen randomization ranges (as in ADR) or gradually increase task difficulty alongside randomization are commonly used to improve training stability and final policy robustness, since a policy exposed to overly wide randomization early in training can struggle to learn any competent baseline behavior at all.

### Evaluating Sim2Real Transfer Quality

| Evaluation Approach | What It Measures | Limitation |
| --- | --- | --- |
| Sim-only success rate | Policy competence within training distribution | Does not measure actual transfer |
| Held-out simulation parameters | Generalization within simulated distribution | Still simulation, not real dynamics |
| Real-world deployment trials | Actual sim2real transfer success | Expensive, limited sample size, safety risk |
| System identification residual error | How well simulation matches real dynamics | Doesn't directly measure policy performance |

**Key Points**

- Real-world evaluation trial counts are typically far smaller than simulation evaluation counts due to cost and time, so reported real-world success rates often carry wider uncertainty than simulated benchmark numbers suggest.
- A policy's real-world performance may vary depending on wear, calibration drift, and environmental conditions (lighting, surface texture) not present during the specific evaluation trials reported in a given study.

### Worked Example: Domain Randomization Configuration (Pseudocode)

```python
# Example randomization ranges for a quadruped locomotion sim2real setup
randomization_config = {
    "friction": {"low": 0.4, "high": 1.25},          # ground friction coefficient
    "link_mass_scale": {"low": 0.8, "high": 1.2},     # per-link mass multiplier
    "motor_strength_scale": {"low": 0.85, "high": 1.15},
    "joint_damping": {"low": 0.3, "high": 3.0},
    "observation_noise_std": {"low": 0.0, "high": 0.02},
    "action_latency_steps": {"low": 0, "high": 2},     # simulated control delay
    "push_force_magnitude": {"low": 0.0, "high": 50.0}  # random external perturbation, Newtons
}

def randomize_episode(sim_env, config):
    for param, bounds in config.items():
        value = random.uniform(bounds["low"], bounds["high"])
        sim_env.set_parameter(param, value)
    return sim_env
```

**Key Points**

- Randomization ranges are typically chosen based on rough estimates of real-world parameter uncertainty combined with iterative tuning against real deployment results, rather than derived analytically.
- Overly wide ranges (e.g., `friction` spanning near-zero to very high) can make the task unsolvable by any policy, while overly narrow ranges may fail to cover the true real-world parameter value — this tuning tradeoff is a primary motivation for automatic approaches like ADR.

### Limitations

- **No formal transfer guarantee**: domain randomization provides no theoretical guarantee that the real world lies within (or sufficiently near) the randomization distribution used during training; it is an empirical robustness heuristic rather than a provably correct method.
- **Conservative policies**: training across a wide randomization distribution can push the policy toward overly cautious, averaged behavior that sacrifices peak performance compared to a policy fit tightly to accurate real dynamics.
- **Computational cost**: broad randomization typically requires more training samples and more diverse parallel simulation to cover the randomized distribution adequately, compared to training on a single fixed simulated environment.
- **Residual real-world dependence**: even well-randomized policies frequently exhibit some performance degradation on real hardware relative to simulation, and some tasks retain a nontrivial reality gap despite randomization efforts. [Inference: the degree of remaining gap after randomization is task- and setup-specific and is not eliminated as a matter of course.]

### Related Topics

- Model-based reinforcement learning and learned dynamics models
- Actor-critic algorithms and policy gradient methods used within sim2real training pipelines
- Massively parallel GPU simulation platforms (Isaac Gym, MuJoCo, Brax) for domain-randomized training
- System identification techniques for robotic dynamics calibration
- Residual reinforcement learning and real-world fine-tuning
- Visual domain adaptation (CycleGAN-based sim-to-real image translation)
- Robustness and adversarial training in robot policy learning
- Automatic Domain Randomization (ADR) and curriculum learning for RL
- Sensor noise modeling and multi-modal perception for robotic sim2real transfer
## Foundation Models and Vision-Language-Action Models for Manipulation


### Overview

A foundation model is a large model pretrained on broad data, then adapted to many downstream tasks. In manipulation, the relevant foundation models are vision-language models (VLMs), which are pretrained on web-scale image-text data, and their robot-specific descendants, vision-language-action (VLA) models. A VLA takes camera images, a natural-language instruction, and usually the robot's proprioceptive state, and outputs motor actions that the robot can execute. VLAs aim to replace hand-coded perception, planning, and control pipelines with one data-driven policy that follows open-ended instructions and generalizes across objects, scenes, and robot bodies.

The motivation is a data asymmetry: the internet holds enormous quantities of text and images but almost no robot action data, so robot manipulation datasets are orders of magnitude smaller than language or vision corpora. VLAs address this by inheriting semantic knowledge from VLM pretraining and then learning actions from comparatively small robot datasets. [metavert](https://www.metavert.io/vision-language-action-models)

**Key Points**

- A VLA maps $(\text{images}, \text{language}, \text{proprioception}) \rightarrow \text{action chunk}$, typically by fine-tuning a pretrained VLM and attaching an action output mechanism.
- Three design axes dominate: how actions are represented (discrete tokens vs. continuous generative heads), how the system is partitioned (single model, dual-system, or hierarchical planner plus controller), and what data is used (web, cross-embodiment robot data, target-robot data).
- Semantic generalization (new objects, new phrasings) comes mostly from the VLM backbone. Physical precision (contact, timing, force) comes mostly from robot data, the action head, and the low-level controller.
- The end-effector matters because action dimensionality, gripper semantics, and available sensing (force, tactile) differ across robots, and most generalist VLAs are vision- and proprioception-centric.
- Deployment is constrained by inference latency, control-rate mismatch, and safety, so a conventional compliant low-level controller and safety layer remain necessary.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Foundation model | Large model pretrained on broad data and adapted to downstream tasks |
| VLM | Vision-language model that maps images and text to text (captioning, VQA, grounding) |
| VLA | VLM-derived or VLM-initialized policy whose output is robot actions |
| Embodiment | A specific robot body: arm, end-effector, cameras, kinematics, control interface |
| Cross-embodiment training | Training one policy on data from multiple robots |
| Action chunk | A short sequence of future actions $a_{t:t+H}$ predicted at once |
| Action expert | A (usually smaller) network dedicated to generating actions, conditioned on VLM features |
| Post-training | Fine-tuning a pretrained VLA on task- or robot-specific demonstrations |
| World-action model | A model that jointly predicts future observations (or latents) and actions |

---

### Problem Formulation

Let $o_t$ be the multi-camera observation, $\ell$ the language instruction, and $q_t$ the proprioceptive state. A VLA parameterizes a conditional distribution over an action chunk of horizon $H$:

$$\pi_\theta\big(a_{t:t+H} \mid o_t, \ell, q_t\big)$$

Training on a demonstration dataset $\mathcal{D}$ (see the Imitation Learning refresher below) maximizes the likelihood of expert chunks:

$$\mathcal{L}(\theta) = -\mathbb{E}_{(o,\ell,q,a)\sim\mathcal{D}}\left[\log \pi_\theta(a_{t:t+H} \mid o_t, \ell, q_t)\right]$$

*Refresher: imitation learning (behavior cloning) trains a policy by supervised learning on expert observation-action pairs, and action chunking predicts several future actions at once to reduce compounding error.*

Different action heads implement this likelihood differently. Discrete-token models factorize it autoregressively over action tokens. Diffusion and flow-matching heads optimize a surrogate objective for the same conditional distribution. Regression heads optimize an L1 or L2 loss, which corresponds to a unimodal likelihood.

---

### Architecture Taxonomy

#### Components

1. **Vision encoder.** A pretrained image encoder (for example, ViT variants trained with contrastive or self-supervised objectives) converts each camera image into patch tokens.
2. **Language backbone.** A pretrained transformer decoder (LLM) processes the concatenation of visual tokens, instruction tokens, and optionally state tokens.
3. **Action interface.** Either text-like action tokens, an attached action expert, or a separate low-level policy.
4. **Low-level controller.** A conventional high-rate controller (joint PD, impedance, or operational-space) that tracks the model's targets.

#### Design patterns

| Pattern | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Monolithic, single-system | One network maps inputs directly to actions | Simple, end-to-end trainable | Slow backbone limits control rate unless chunking is used |
| Monolithic, dual-system | A slow VLM (reasoning) feeds a fast action module (control), trained together | Decouples semantic reasoning rate from control rate | Interface between systems must be learned and kept consistent |
| Hierarchical | A high-level model emits interpretable intermediate outputs (subtask text, waypoints, keypoints, affordances), and a low-level policy executes them | Interpretable, modular, easier to debug | Errors at the interface (bad subtask, bad waypoint) propagate |
| Unified autoregressive | Vision, language, and action are all discrete token streams in one sequence model | Natural use of video and multimodal data | Long token sequences, tokenization quality matters |

Recent surveys of large-VLM-based VLAs organize the field into monolithic models (single-system and dual-system designs with differing levels of integration) and hierarchical models that decouple planning from execution through interpretable intermediate representations. [takara](https://tldr.takara.ai/p/2508.13073)

```mermaid
flowchart TD
    A[Web Image-Text Data] --> B[Pretrained VLM Backbone]
    C[Cross-Embodiment Robot Data] --> D[VLA Pretraining<br/>action head + backbone]
    B --> D
    D --> E[Post-Training on Target Robot<br/>demos, teleoperation]
    E --> F[Deployed VLA Policy]
    F --> G[Action Chunk]
    G --> H[Safety Layer<br/>limits, clipping, OOD checks]
    H --> I[Low-Level Controller<br/>impedance / joint PD]
    I --> J[Robot + End-Effector]
    J --> K[Sensors<br/>cameras, proprioception, optional F/T, tactile]
    K --> F
    J --> L[(Deployment Logs and Interventions)]
    L --> E
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" font-family="sans-serif" font-size="12">
<title>Dual-System VLA Architecture (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="14" font-weight="bold">Dual-System VLA Architecture (svg_diagram)</text>
<rect x="20" y="50" width="140" height="44" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="90" y="77" text-anchor="middle">Camera images</text>
<rect x="20" y="110" width="140" height="44" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="90" y="137" text-anchor="middle">Language instruction</text>
<rect x="20" y="170" width="140" height="44" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="90" y="197" text-anchor="middle">Proprioception</text>
<rect x="230" y="70" width="190" height="130" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="325" y="96" text-anchor="middle" font-weight="bold">System 2: VLM backbone</text>
<text x="325" y="118" text-anchor="middle">Vision encoder + LLM</text>
<text x="325" y="136" text-anchor="middle">Semantic grounding,</text>
<text x="325" y="154" text-anchor="middle">task reasoning</text>
<text x="325" y="180" text-anchor="middle" font-size="11">(lower update rate)</text>
<rect x="490" y="70" width="150" height="130" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="565" y="96" text-anchor="middle" font-weight="bold">System 1: Action</text>
<text x="565" y="112" text-anchor="middle" font-weight="bold">expert</text>
<text x="565" y="136" text-anchor="middle">Flow / diffusion /</text>
<text x="565" y="154" text-anchor="middle">regression head</text>
<text x="565" y="180" text-anchor="middle" font-size="11">(chunked actions)</text>
<rect x="690" y="70" width="115" height="130" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="747" y="100" text-anchor="middle" font-weight="bold">Controller</text>
<text x="747" y="124" text-anchor="middle">Impedance /</text>
<text x="747" y="142" text-anchor="middle">joint PD</text>
<text x="747" y="168" text-anchor="middle" font-size="11">(highest rate)</text>
<line x1="160" y1="72" x2="230" y2="110" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="160" y1="132" x2="230" y2="135" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="160" y1="192" x2="230" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="420" y1="135" x2="490" y2="135" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<text x="455" y="126" text-anchor="middle" font-size="11">features</text>
<line x1="640" y1="135" x2="690" y2="135" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<path d="M90,214 L90,260 L565,260 L565,200" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<text x="330" y="276" text-anchor="middle" font-size="11">fresh proprioception to the fast module</text>
<text x="410" y="312" text-anchor="middle" fill="#555">Update rates differ: reasoning is slow, chunk generation is moderate, tracking is fast</text>
</svg>

---

### Action Representations

How actions leave the model is the most consequential VLA design choice.

#### Discretized action tokens

Each action dimension is normalized and quantized into $N$ bins (commonly 256), and each bin index is mapped to a token in the language model vocabulary. For a normalized value $\tilde{a}_i \in [-1, 1]$:

$$b_i = \mathrm{round}\!\left(\frac{\tilde{a}_i + 1}{2}(N-1)\right), \qquad \hat{a}_i = \frac{2 b_i}{N-1} - 1$$

The maximum quantization error per dimension is $\frac{1}{N-1}$ in normalized units. The model then predicts action tokens autoregressively using the standard cross-entropy next-token loss. Advantages are simplicity and full reuse of the language-model training stack. Drawbacks are that a 7-dimensional action over a 50-step chunk becomes 350 sequentially decoded tokens, and that per-dimension independent binning ignores the strong temporal correlation between neighboring actions.

#### Compressed action tokenization

Frequency-space tokenization (for example, a discrete cosine transform of each action dimension over the chunk, followed by byte-pair encoding of quantized coefficients) shortens token sequences for high-frequency control. The idea is that smooth trajectories concentrate energy in a few low-frequency coefficients. [Inference] Compression benefits are largest for smooth, dense, high-rate action streams and smaller for abrupt, discontinuous motions.

#### Continuous generative heads (diffusion and flow matching)

An action expert generates a continuous chunk by iterative denoising conditioned on VLM features. Using the rectified-flow convention, let $\epsilon \sim \mathcal{N}(0, I)$ and $\tau \in [0,1]$:

$$x_\tau = (1-\tau)\,\epsilon + \tau\, a_{t:t+H}, \qquad u = a_{t:t+H} - \epsilon$$

The network $v_\theta$ is trained with

$$\mathcal{L}_{FM}(\theta) = \mathbb{E}_{\tau,\epsilon,(o,\ell,q,a)}\left[\big\lVert v_\theta(x_\tau, \tau \mid o, \ell, q) - u \big\rVert^2\right]$$

At inference, an Euler integrator starting from noise ($\tau = 0$) takes $K$ steps:

$$x_{\tau + 1/K} = x_\tau + \tfrac{1}{K}\, v_\theta(x_\tau, \tau \mid o, \ell, q), \qquad \tau \in \{0, \tfrac{1}{K}, \dots, \tfrac{K-1}{K}\}$$

Flow-matching heads typically need few integration steps (on the order of 10), and the VLM prefix is computed once and cached across steps, so the extra cost is mainly the small action expert. Diffusion heads follow the same structure with a stochastic noise schedule and often more steps.

#### Regression heads

An MLP or transformer head regresses the chunk directly with an L1 or L2 loss. It is fast and simple, but it averages multimodal demonstrations. Many fine-tuning recipes find that L1 regression with chunking is competitive for narrow tasks. [Unverified] Relative rankings between regression, diffusion, and discrete heads vary across benchmarks and are sensitive to training details.

#### Autoregressive action experts

An autoregressive action module generates actions as a continuous causal sequence with its own memory, which addresses the frequency mismatch between fast control and slow reasoning. One recent RSS 2026 proposal, AR-VLA, uses a standalone autoregressive action expert that conditions on refreshable vision-language prefixes and keeps a long-lived history, reporting smoother trajectories than chunk-based heads at comparable success rates. [roboticsproceedings](https://roboticsproceedings.org/rss22/p085.html)

| Representation | Output type | Multimodality | Inference cost | Notes |
| --- | --- | --- | --- | --- |
| Binned tokens | Discrete, autoregressive | Yes (categorical) | High for long chunks | Simplest reuse of LLM stack |
| Compressed tokens | Discrete, autoregressive | Yes | Medium | Shorter sequences for dense control |
| Flow / diffusion expert | Continuous | Yes | Medium (few steps) | Common for dexterous, high-rate control |
| Regression head | Continuous | No | Low | Strong baseline for narrow tasks |
| Autoregressive expert | Continuous, causal | Yes | Low per step | Maintains temporal context |

---

### Action Space and Normalization

Action semantics depend on the robot and its end-effector:

| Embodiment | Typical action dimension | Components |
| --- | --- | --- |
| Single arm, parallel-jaw gripper | 7 | 6-DoF end-effector delta or pose, 1 gripper command |
| Single arm, joint space | 8 | 7 joint targets, 1 gripper |
| Bimanual | 14 or more | Two arms and two grippers |
| Arm with multi-fingered hand | 20+ | Arm pose plus finger joints |
| Mobile manipulator or humanoid | Variable | Base velocity, torso, arms, hands |

**Normalization.** Per-dimension statistics from the training set convert actions to a bounded range. Quantile normalization is robust to outliers:

$$\tilde{a}_i = \mathrm{clip}\!\left(\frac{2\,(a_i - q^{01}_i)}{q^{99}_i - q^{01}_i} - 1,\ -1,\ 1\right)$$

where $q^{01}_i$ and $q^{99}_i$ are the 1st and 99th percentiles of dimension $i$. Statistics must be stored with the checkpoint and applied identically at inference, and each embodiment generally needs its own statistics.

**Cross-embodiment handling.** Common practices are padding actions and states to a maximum dimension with a validity mask, using per-embodiment normalization, and providing embodiment identifiers or camera-set descriptors as conditioning. Mixing action conventions (absolute vs. delta, end-effector vs. joint) without labeling them produces conflicting supervision.

**Gripper channel.** Gripper commands are often nearly binary. Regression and flow heads can produce intermediate values at the open/close transition, so many systems threshold or smooth the gripper output and verify the result against measured gripper width.

---

### Training Recipe

#### Data sources

| Source | Role | Scale | Caveat |
| --- | --- | --- | --- |
| Web image-text and video | Semantic grounding, language understanding | Very large | No actions |
| Cross-embodiment robot datasets | Action priors across robots and tasks | Large for robotics, small relative to web | Heterogeneous action spaces and camera setups |
| Target-robot teleoperated demonstrations | Precision and embodiment-specific control | Tens to thousands of episodes | Costly, operator-dependent |
| Simulated or synthetic data | Coverage and cheap variation | Potentially very large | Sim-to-real gap |
| Deployment logs and interventions | Failure-driven improvement | Grows over time | Needs curation |

The Open X-Embodiment dataset aggregates robot data from 22 robot platforms and is a common basis for cross-embodiment pretraining. [metavert](https://www.metavert.io/vision-language-action-models)

#### Stages

1. **VLM pretraining** (usually inherited from a released checkpoint).
2. **Robot pretraining.** Train the backbone and action head on a large mixture of robot data, often co-trained with web vision-language data so that language and visual capabilities are not forgotten.
3. **Post-training.** Fine-tune on demonstrations from the target robot and tasks. Parameter-efficient methods (low-rank adaptation) reduce memory and storage, while full fine-tuning can achieve higher task performance at higher cost. [Unverified] Which is better depends on data volume and task.
4. **Optional improvement.** Reinforcement learning fine-tuning, intervention-based data collection (human-gated corrections), or reward-weighted behavior cloning.

#### Co-training

Mixing web data with robot data during robot training reduces catastrophic forgetting of VLM capabilities. A related practice is training on auxiliary targets (subtask text, bounding boxes, object keypoints, or trajectory sketches) alongside actions so the backbone retains grounding useful for manipulation.

#### Typical configuration choices

| Choice | Common options | Notes |
| --- | --- | --- |
| Camera views | Wrist plus one or two external | Wrist views help fine alignment |
| Image resolution | 224 to 448 pixels per side | Higher resolution raises token count |
| Chunk length $H$ | 10 to 50 steps | Longer chunks reduce replanning but reduce reactivity |
| Executed steps per chunk $K$ | A fraction of $H$ | Receding-horizon execution |
| Denoising steps | About 5 to 10 for flow | Fewer steps lower latency |
| Proprioception input | Joint or end-effector state | Over-reliance on state can cause copying of past actions |

These values vary widely between published systems and should be treated as starting points, not specifications.

**Example**

A token-budget and memory calculation for a hypothetical 7-billion-parameter VLA with three cameras:

- Visual tokens per image at 224x224 resolution with 14x14 patches: $(224/14)^2 = 256$
- Visual tokens for three cameras: $3 \times 256 = 768$
- Add roughly 20 instruction tokens and 1 state token, giving about 790 prefix tokens per control query
- Weights in 16-bit precision: $7 \times 10^{9} \times 2 \text{ bytes} = 14$ GB
- Full fine-tuning with Adam, with 16-bit weights and gradients and 32-bit optimizer moments: roughly $14 + 14 + (2 \times 28) = 84$ GB before activations
- Weights quantized to 4 bits: about $3.5$ GB, plus overhead for activations and caches

These are order-of-magnitude estimates. Real memory also depends on activation checkpointing, optimizer implementation, sequence length, and framework overhead.

---

### Representative Model Families

The table summarizes public model families. Details are drawn from published descriptions and may have changed in later versions, so verify against current model cards and papers.

| Family | Backbone and action output | Notable idea |
| --- | --- | --- |
| RT-1 (2022) | Transformer over images and language, discretized actions | Large-scale real-robot data, tokenized control |
| RT-2 (2023) | Large VLM co-fine-tuned on web and robot data, actions as text tokens | Transfer of web semantics to robot control |
| Octo (2024) | Transformer policy with diffusion action head, trained on a cross-embodiment mixture | Open generalist policy, flexible observation and task inputs |
| OpenVLA (2024) | 7B-parameter VLM with fused visual encoders, 256-bin discrete actions | Open-weight VLA, parameter-efficient fine-tuning |
| Pi-zero family (2024 to 2025) | VLM backbone plus a separate flow-matching action expert; later variants add compressed-token autoregression and open-world co-training | Continuous high-rate chunks, large multi-robot data |
| GR00T N-series (2025 to 2026) | Dual-system: VLM plus diffusion-transformer action module, humanoid focus | Open foundation model for humanoids |
| Gemini Robotics (2025) | Large multimodal model adapted for robot control | Embodied reasoning plus action |
| SmolVLA (2025) | Compact VLM-based VLA trained on community-collected data | Low-cost training and inference |
| Helix (2025) | Dual-system humanoid control | Fast-slow decomposition for whole-upper-body control |

#### Recent developments (2026)

- NVIDIA's GR00T N1.7 was released in March 2026 with generalized skills including advanced dexterous control, and GR00T N2, previewed at GTC 2026, builds on world-model research for action planning. [metavert](https://www.metavert.io/vision-language-action-models)
- A March 2026 analysis across several action-generation paradigms found that sensitivity to visual tokens decreases in deeper layers during action generation, motivating DeepVision-VLA, which injects multi-level visual features from a vision foundation model into deeper VLA layers.
- UniVLA (ICLR 2026) models vision, language, and action as discrete token sequences in one autoregressive model, which allows learning from large-scale video and adding world modeling during post-training to capture causal dynamics. [mlanthology](https://mlanthology.org/iclr/2026/wang2026iclr-unified/)
- World Pilot (June 2026) augments a VLA with priors from a world-action model through latent steering of perception and action steering with an anticipated trajectory, and reports gains on a zero-shot out-of-distribution benchmark and in real-robot tests.

The trend across these results is a move from pure imitation of actions toward models that also predict how the scene evolves, motivated by the observation that web pretraining captures static semantics but not the dynamics of contact-rich manipulation. [Inference] Whether world-model priors consistently improve real-world robustness remains an active research question, and reported numbers depend on benchmark and protocol.

---

### Hierarchical and Reasoning-Augmented Designs

In hierarchical designs the high-level model produces an intermediate representation that a lower-level policy consumes.

| Intermediate representation | Example content | Benefit | Risk |
| --- | --- | --- | --- |
| Subtask language | "pick up the screwdriver" | Interpretable, reuses language-conditioned low-level policy | Language is lossy for geometry |
| Bounding boxes or keypoints | Object or grasp-point locations | Grounds language in image space | Needs reliable detector and calibration |
| 2D or 3D waypoints and trajectory sketches | Path for the end-effector | Embodiment-agnostic motion hint | Needs reachability and collision checking |
| Affordance maps | Per-pixel graspability or contact regions | Directly usable for grasp selection | Static, ignores dynamics |
| Code or tool calls | Program invoking perception and motion primitives | Verifiable, composable | Depends on primitive library |

Embodied reasoning (generating a short chain of thought about the scene or plan before acting) can improve long-horizon behavior, but it adds latency. [Inference] Systems usually run reasoning at a lower rate than control and cache its output between updates.

---

### Role of the End-Effector

#### Embodiment coupling

A VLA's action head is tied to an action space. Changing the gripper (for example, from a parallel-jaw gripper to a suction cup or a multi-finger hand) changes the meaning and dimensionality of the final action channels. Practical consequences:

- **Gripper swaps:** retrain or fine-tune the action head, update normalization statistics, and verify the gripper channel semantics (width vs. open/close vs. vacuum on/off).
- **Multi-fingered hands:** 16 to 24+ joint targets increase output dimension and make high-rate, smooth control harder. Flow or diffusion experts and low-dimensional hand-action embeddings are commonly used. Retargeted human hand data can supplement robot demonstrations, with retargeting error as a limitation.
- **Suction and soft grippers:** the action includes vacuum state, and seal quality is partly observable through a pressure reading that is often not part of the default input.
- **Tool use:** the effective control point moves to the tool tip, so the policy benefits from wrist-camera views and calibrated tool-frame transforms.

#### Sensing beyond vision

Most generalist VLAs consume cameras and proprioception. Contact-rich tasks (insertion, wiping, screwdriving) benefit from force/torque and tactile signals, which are rarely present in large cross-embodiment datasets. Approaches to integrate them:

| Approach | Mechanism | Trade-off |
| --- | --- | --- |
| Add force or tactile tokens to the prefix | A small encoder maps wrench or tactile images to tokens alongside vision tokens | Requires target-robot data with that sensing |
| Pair with an impedance controller | The VLA outputs target poses (optionally with stiffness), and the controller handles contact compliance | Robust and common, limited by controller structure |
| Residual or reflex layer | A fast force-based policy corrects the VLA's output in contact | Needs a separate design and tuning |
| Language-level force cues | Instructions or subtask text indicate force regime | Coarse, not a substitute for sensing |

[Inference] Because large pretraining corpora lack force and tactile data, adding these modalities usually relies on post-training with target-robot demonstrations, and gains are task-specific.

#### Low-level control interface

The VLA runs at a modest rate, while contact stability needs a controller in the hundreds of hertz to kilohertz range. A common interface sends target poses to an impedance controller:

$$F_{ext} = K\,(x_d - x) + D\,(\dot{x}_d - \dot{x})$$

where $x_d$ is the model's target pose, $K$ the stiffness, and $D$ the damping. Lower stiffness along the contact normal tolerates the positioning noise typical of learned policies.

---

### Inference and Deployment

#### Rate mismatch and chunk execution

Let the control rate be $f_c$ (for example, 50 Hz), the chunk length $H$, and the inference latency $L$ seconds. A chunk covers $H / f_c$ seconds of motion. For continuous operation without pauses, the system must produce the next chunk before the current one is consumed:

$$L \le \frac{K}{f_c}$$

where $K \le H$ is the number of steps executed before replanning.

**Example**

Take $f_c = 50$ Hz, $H = 50$, and measured inference latency $L = 120$ ms.

- A full chunk covers $50/50 = 1.0$ s of motion.
- Executing $K = 25$ steps covers $0.5$ s, which satisfies $0.12 \le 0.5$, so replanning with margin is feasible.
- The replanning period of $0.5$ s means the policy reacts to new observations at about 2 Hz, with up to $0.12$ s additional staleness from latency.

If latency rose to 600 ms, the condition $L \le K/f_c$ would require $K \ge 30$, reducing reactivity further. This trade-off motivates asynchronous inference, smaller models, fewer denoising steps, and quantization.

#### Asynchronous inference

Inference runs in a separate thread or process while the robot executes the current chunk. When a new chunk arrives, it is aligned to the current time (discarding the portion already executed during computation) and blended with the remaining old chunk to avoid discontinuities.

```python
import threading, time
import numpy as np

class AsyncChunkRunner:
    """Executes the current action chunk while the next one is computed."""

    def __init__(self, policy_fn, get_obs, send_action, hz=50, replan_after=25):
        self.policy_fn, self.get_obs, self.send_action = policy_fn, get_obs, send_action
        self.dt, self.replan_after = 1.0 / hz, replan_after
        self.lock = threading.Lock()
        self.chunk, self.idx = None, 0
        self.inflight = False

    def _infer(self):
        obs = self.get_obs()
        t0 = time.monotonic()
        new_chunk = self.policy_fn(obs)                    # (H, action_dim)
        elapsed_steps = int((time.monotonic() - t0) / self.dt)
        with self.lock:
            # Drop the steps that elapsed while inferring (they are already stale)
            new_chunk = new_chunk[elapsed_steps:]
            if self.chunk is not None and self.idx < len(self.chunk):
                old_rest = self.chunk[self.idx:]
                n = min(len(old_rest), len(new_chunk), 5)  # short linear cross-fade
                if n > 0:
                    w = np.linspace(0, 1, n)[:, None]
                    new_chunk[:n] = (1 - w) * old_rest[:n] + w * new_chunk[:n]
            self.chunk, self.idx = new_chunk, 0
            self.inflight = False

    def run(self, seconds=30):
        end, next_tick = time.monotonic() + seconds, time.monotonic()
        while time.monotonic() < end:
            with self.lock:
                need = (self.chunk is None or
                        self.idx >= self.replan_after or
                        self.idx >= len(self.chunk))
                if need and not self.inflight:
                    self.inflight = True
                    threading.Thread(target=self._infer, daemon=True).start()
                have = self.chunk is not None and self.idx < len(self.chunk)
                action = self.chunk[self.idx] if have else None
                if have:
                    self.idx += 1
            if action is not None:
                self.send_action(action)   # goes through the safety layer in practice
            next_tick += self.dt
            time.sleep(max(0.0, next_tick - time.monotonic()))
```

#### Efficiency techniques

- Quantization (8-bit or 4-bit weights) and compiled inference runtimes.
- Smaller backbones or distilled variants for edge hardware.
- Caching the VLM prefix and running only the action expert across denoising steps.
- Reducing visual token count through pooling or pruning. Recent work proposes pruning irrelevant visual tokens using shallow-layer attention while retaining task-relevant ones. [arxiv](https://arxiv.org/abs/2603.15618)
- Fewer flow steps or consistency-style distillation.

---

### Implementation Example

**Example**

The following PyTorch example is a self-contained miniature VLA. A small transformer prefix encodes image patches, an instruction token, and proprioception. A separate action expert generates a chunk with a flow-matching objective and cross-attends to the prefix. The toy task has three colored targets in a rendered image and an instruction naming one color, so the model must ground language in vision to reach the correct target. There are no pretrained weights, so this illustrates the structure and training objective, not real-world performance. Replace the renderer, encoder, and data with a pretrained VLM and recorded demonstrations for practical use.

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F

H, ACT_DIM, ACT_SCALE = 8, 2, 0.08      # chunk length, action dim, normalization scale
IMG, PATCH = 16, 4                       # 16x16 image, 4x4 patches -> 16 tokens
COLORS = ["red", "green", "blue"]


# ------------------------------ Toy environment ------------------------------
def render(grid):
    """grid: (3, 2) int pixel centers (x, y) in [1, 14]. One color channel per target."""
    img = np.zeros((3, IMG, IMG), np.float32)
    for c in range(3):
        x, y = grid[c]
        img[c, y - 1:y + 2, x - 1:x + 2] = 1.0
    return img


def pix_to_world(grid):
    return grid / 15.0 * 2.0 - 1.0       # pixel coords -> [-1, 1] world coords


def expert_chunk(tip, goal):
    """Proportional controller rolled out for H steps (stands in for a human operator)."""
    out, p = [], tip.copy()
    for _ in range(H):
        d = np.clip(0.3 * (goal - p), -ACT_SCALE, ACT_SCALE)
        out.append(d)
        p = p + d
    return np.array(out, np.float32)


def make_data(n, seed):
    rng = np.random.default_rng(seed)
    imgs, cmds, tips, acts = [], [], [], []
    for _ in range(n):
        grid = rng.integers(1, 15, size=(3, 2))
        cmd = int(rng.integers(0, 3))
        tip = rng.uniform(-1, 1, 2)
        goal = pix_to_world(grid[cmd].astype(np.float64))
        imgs.append(render(grid)); cmds.append(cmd)
        tips.append(tip.astype(np.float32)); acts.append(expert_chunk(tip, goal))
    return (torch.tensor(np.array(imgs)), torch.tensor(cmds),
            torch.tensor(np.array(tips)), torch.tensor(np.array(acts)) / ACT_SCALE)


# ------------------------------ Model ------------------------------
class TinyVLA(nn.Module):
    def __init__(self, d=64, heads=4, layers=2):
        super().__init__()
        n_patches = (IMG // PATCH) ** 2
        self.patch = nn.Linear(3 * PATCH * PATCH, d)           # vision tokens
        self.txt = nn.Embedding(len(COLORS), d)                # instruction token
        self.prop = nn.Linear(ACT_DIM, d)                      # proprioception token
        self.pos = nn.Parameter(torch.randn(n_patches + 2, d) * 0.02)
        self.prefix = nn.TransformerEncoder(
            nn.TransformerEncoderLayer(d, heads, 4 * d, dropout=0.0, batch_first=True), layers)
        # Action expert: noisy chunk tokens cross-attend to the prefix
        self.act_in = nn.Linear(ACT_DIM, d)
        self.act_pos = nn.Parameter(torch.randn(H, d) * 0.02)
        self.time = nn.Sequential(nn.Linear(1, d), nn.SiLU(), nn.Linear(d, d))
        self.expert = nn.TransformerDecoder(
            nn.TransformerDecoderLayer(d, heads, 4 * d, dropout=0.0, batch_first=True), layers)
        self.out = nn.Linear(d, ACT_DIM)

    def encode(self, img, cmd, tip):
        B = img.shape[0]
        p = img.unfold(2, PATCH, PATCH).unfold(3, PATCH, PATCH)    # B,C,ph,pw,kh,kw
        p = p.permute(0, 2, 3, 1, 4, 5).reshape(B, -1, 3 * PATCH * PATCH)
        tokens = torch.cat([self.patch(p), self.txt(cmd).unsqueeze(1),
                            self.prop(tip).unsqueeze(1)], dim=1) + self.pos
        return self.prefix(tokens)

    def velocity(self, memory, x, tau):
        h = self.act_in(x) + self.act_pos + self.time(tau[:, None]).unsqueeze(1)
        return self.out(self.expert(h, memory))


def fm_loss(model, img, cmd, tip, act):
    memory = model.encode(img, cmd, tip)
    eps = torch.randn_like(act)
    tau = torch.rand(act.shape[0])
    x = (1 - tau)[:, None, None] * eps + tau[:, None, None] * act
    return F.mse_loss(model.velocity(memory, x, tau), act - eps)


@torch.no_grad()
def sample_chunk(model, img, cmd, tip, steps=10):
    memory = model.encode(img, cmd, tip)
    x = torch.randn(img.shape[0], H, ACT_DIM)
    for i in range(steps):                                   # Euler integration, tau: 0 -> 1
        tau = torch.full((img.shape[0],), i / steps)
        x = x + model.velocity(memory, x, tau) / steps
    return x * ACT_SCALE                                      # de-normalize


# ------------------------------ Closed-loop evaluation ------------------------------
@torch.no_grad()
def rollout(model, rng, K=4, max_steps=48, tol=0.08):
    grid = rng.integers(1, 15, size=(3, 2))
    cmd = int(rng.integers(0, 3))
    goal = pix_to_world(grid[cmd].astype(np.float64))
    tip, t = rng.uniform(-1, 1, 2), 0
    img = torch.tensor(render(grid))[None]
    while t < max_steps:
        chunk = sample_chunk(model, img, torch.tensor([cmd]),
                             torch.tensor(tip, dtype=torch.float32)[None])[0].numpy()
        for a in chunk[:K]:                                   # receding-horizon execution
            tip = np.clip(tip + np.clip(a, -0.1, 0.1), -1, 1)  # safety clip before "actuation"
            t += 1
            if np.linalg.norm(tip - goal) < tol:
                return True
    return False


if __name__ == "__main__":
    torch.manual_seed(0)
    img, cmd, tip, act = make_data(8000, seed=0)
    model = TinyVLA()
    opt = torch.optim.AdamW(model.parameters(), lr=1e-3, weight_decay=1e-4)
    n, bs = len(cmd), 128
    for epoch in range(40):
        perm, total = torch.randperm(n), 0.0
        for i in range(0, n, bs):
            idx = perm[i:i + bs]
            loss = fm_loss(model, img[idx], cmd[idx], tip[idx], act[idx])
            opt.zero_grad(); loss.backward(); opt.step()
            total += loss.item() * len(idx)
        if (epoch + 1) % 10 == 0:
            print(f"epoch {epoch + 1:02d}  flow-matching loss {total / n:.4f}")

    model.eval()
    rng = np.random.default_rng(123)
    trials = 100
    wins = sum(int(rollout(model, rng)) for _ in range(trials))
    print(f"success rate: {wins / trials:.0%}")
```

**Output**

Illustrative console output. Actual values depend on the seed, library versions, and hardware, and this toy task does not reflect real-robot performance:

```text
epoch 10  flow-matching loss 0.2140
epoch 20  flow-matching loss 0.1385
epoch 30  flow-matching loss 0.1021
epoch 40  flow-matching loss 0.0874
success rate: 93%
```

#### Action discretization utilities

The following utilities show quantile normalization and binning, as used for token-based action heads.

```python
import numpy as np

def fit_quantile_stats(actions):
    """actions: (N, D) array. Returns 1st/99th percentile per dimension."""
    return np.percentile(actions, 1, axis=0), np.percentile(actions, 99, axis=0)

def normalize(a, q01, q99):
    return np.clip(2.0 * (a - q01) / np.maximum(q99 - q01, 1e-8) - 1.0, -1.0, 1.0)

def denormalize(a_norm, q01, q99):
    return (a_norm + 1.0) / 2.0 * (q99 - q01) + q01

def to_bins(a_norm, n_bins=256):
    return np.rint((a_norm + 1.0) / 2.0 * (n_bins - 1)).astype(np.int64)

def from_bins(bins, n_bins=256):
    return 2.0 * bins / (n_bins - 1) - 1.0

# Round-trip check: max error is bounded by 1/(n_bins-1) in normalized units
acts = np.random.default_rng(0).normal(size=(10_000, 7))
q01, q99 = fit_quantile_stats(acts)
a_n = normalize(acts, q01, q99)
err = np.abs(from_bins(to_bins(a_n)) - a_n).max()
print(f"max normalized quantization error: {err:.5f}  (bound {1/255:.5f})")
```

---

### Evaluation

| Metric or setting | What it tests |
| --- | --- |
| Task success rate | Fraction of trials meeting a defined success criterion |
| Instruction following | Correct behavior for novel or paraphrased instructions |
| Object and scene generalization | Unseen objects, backgrounds, lighting, distractors |
| Viewpoint and pose robustness | Camera shifts, initial-pose changes |
| Cross-embodiment transfer | Performance after adapting to a different robot or gripper |
| Long-horizon completion | Success across multi-stage tasks |
| Latency and throughput | Inference time, control-loop stability |
| Safety metrics | Peak force, limit violations, interventions per hour |

Common public simulation benchmarks include LIBERO and its out-of-distribution variants, which stress language-conditioned generalization. Simulation benchmark scores correlate only partially with real-robot performance, so real trials with held-out objects and scenes remain necessary. [Inference] Benchmark saturation and differences in evaluation protocol make direct cross-paper comparisons unreliable unless the setup is identical.

**Example**

A fine-tuned VLA succeeds in 38 of 50 real trials, so $\hat{p} = 0.76$. A Wilson 95% interval for a binomial proportion is approximately $[0.63, 0.86]$. With only 50 trials, a competing policy at 82% (41 of 50) is statistically indistinguishable from this one. Comparing policies reliably needs more trials or a paired design with matched initial conditions.

**Key Points**

- Report the number of trials, initial-condition randomization, number of human interventions, and confidence intervals.
- Hold out objects and scenes, not only initial poses.
- Separate semantic failures (wrong object, misunderstood instruction) from motor failures (missed grasp, collision, slip) when diagnosing, since they call for different fixes.

---

### Common Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Wrong object or instruction misgrounding | Weak language-vision binding after fine-tuning | Co-train with grounding data, keep a held-out language test set |
| Catastrophic forgetting | Robot fine-tuning erodes VLM knowledge | Co-training with web data, low-rank adaptation, lower learning rates |
| Imprecise motion | Coarse visual features, quantization, action noise | Wrist camera, higher resolution, continuous heads, lower-level compliance |
| Reduced visual reliance | Policy leans on proprioception or action history | Reduce state dependence, augment, ablate state input, ensure visual features reach action layers |
| Out-of-distribution brittleness | Limited robot data diversity | More diverse collection, augmentation, intervention data |
| Control-rate mismatch | Slow inference vs. fast dynamics | Chunking, asynchronous inference, smaller models, fewer denoising steps |
| Chunk discontinuities | Switching between independently sampled chunks | Cross-fading, temporal ensembling, autoregressive experts |
| Gripper chatter | Near-binary channel predicted continuously | Thresholding with hysteresis, verification against gripper state |
| Action-space mismatch | Mixed or mislabeled action conventions in data | Standardize action definitions, embodiment tags, per-embodiment statistics |
| Embodiment gap | Different cameras, kinematics, or end-effector | Post-train on target robot, validate camera placement and calibration |
| Unsafe contact | Policy output exceeds safe forces | Impedance control, force limits, clipping, emergency stop |
| Hallucinated task completion | Policy outputs plausible actions without scene-grounded success | External success checks, state verification, reward classifiers |

Behavior varies with model version, data mixture, sensors, and hardware, so published findings should be validated in the target setup.

---

### Safety and Reliability

- Treat the model output as an untrusted proposal. Enforce joint, velocity, acceleration, workspace, and force limits in a layer independent of the learned policy.
- Use compliant low-level control so that positioning error produces bounded contact force.
- Add out-of-distribution and anomaly checks (input statistics, ensemble disagreement, flow or diffusion sample variance) and fall back to a safe stop or a human handover.
- Constrain language interfaces: validate instructions against allowed task sets for safety-critical cells, since a general model will attempt arbitrary instructions.
- Log observations, instructions, predicted chunks, and interventions for audit and retraining.
- Begin hardware trials at reduced speed and stiffness, with a physical emergency stop within reach.
- Account for privacy and data governance when cameras capture people or sensitive environments.

---

### Design Checklist

1. Define the task set, instruction vocabulary, and success criteria.
2. Select the embodiment's action space and confirm the gripper semantics, control interface, and camera set.
3. Choose a base model (open weights, appropriate size, license suitable for deployment) and check its expected observation and action formats.
4. Decide the action representation: discrete tokens for simplicity, continuous flow or diffusion experts for dexterous and high-rate control.
5. Collect or assemble target-robot demonstrations with standardized operators, calibrated cameras, and logged metadata.
6. Compute per-embodiment normalization statistics and store them with the checkpoint.
7. Post-train with parameter-efficient or full fine-tuning, co-training on auxiliary data if language and perception must be preserved.
8. Measure inference latency on the target hardware, then set chunk length, executed steps, and denoising steps accordingly.
9. Integrate compliant control and a safety layer independent of the policy.
10. Evaluate with held-out objects, scenes, and instructions, and report confidence intervals.
11. Deploy with logging and a human-gated intervention path, and feed failures back into targeted data collection.
12. Re-validate after any change in camera placement, gripper pads, calibration, or model version.

---

**Conclusion**

Foundation models and VLAs give manipulation systems a route to open-vocabulary, instruction-following behavior by combining web-scale semantic knowledge with robot demonstration data. Their performance depends on the whole stack: a capable pretrained backbone, a well-matched action representation (discrete tokens or continuous generative experts), diverse and correctly normalized cross-embodiment and target-robot data, and a deployment design that respects latency limits and keeps a compliant low-level controller and safety layer between the model and the hardware. The end-effector defines the action space, the available sensing, and the physics of failure, so adapting a VLA to a new gripper or hand requires re-grounding the action head, not just changing instructions. Current research directions emphasize better visual grounding in action layers, world-model priors for contact-rich dynamics, hierarchical reasoning, and efficient on-robot inference.

**Related Topics**

- Imitation learning and teleoperated demonstration for tool use
- Reinforcement learning fine-tuning of VLA policies
- Action chunking, diffusion, and flow-matching policy heads
- Cross-embodiment transfer and action-space standardization
- World models and world-action models for manipulation
- Tactile and force sensing integration in learned policies
- Impedance and admittance control for learned contact-rich skills
- Embodied reasoning and hierarchical planning with VLMs
- Efficient edge inference: quantization, distillation, and asynchronous execution
- Safety, monitoring, and out-of-distribution detection for learned manipulation policies
## Humanoid Foundation Models and Dual-System Architectures


### Overview

A **humanoid foundation model** is a large, pretrained, multimodal neural model intended to serve as a general-purpose "brain" for humanoid robots. It maps perception (camera images, proprioception, sometimes touch), language instructions, and task context to robot behavior, and can be adapted (post-trained) to new embodiments, tasks, and environments with comparatively little robot-specific data.

The dominant architectural pattern is the **dual-system architecture**, borrowed as a metaphor from Kahneman's "System 1 / System 2" account of cognition:

- **System 2 (S2)**: a slow, deliberate, internet-pretrained **vision-language model (VLM)** that understands scenes and language, reasons, decomposes tasks, and produces high-level intent or latent conditioning.
- **System 1 (S1)**: a fast, reactive **visuomotor policy** (commonly a diffusion or flow-matching transformer "action head") that converts S2's output plus live sensor state into continuous, high-frequency motor commands.

Some recent systems add a third, faster layer, **System 0 (S0)**, a learned whole-body controller running at kilohertz rates that handles balance, contact, and coordination beneath the S1 policy.

For Human-Robot Collaboration (HRC), this architecture is significant because it separates **what a robot understands and intends** (language-grounded, semantic, slow) from **how it moves** (reactive, physical, fast). That separation makes it possible to give a humanoid co-worker natural-language instructions while keeping motion smooth and responsive to a worker who moves unpredictably nearby.

**Key Points**

- Foundation-model-based humanoid control is a **rapidly evolving field**. Model names, versions, licensing, and reported specifications change frequently; figures below were collected from public vendor and repository documentation available at the time of writing and should be re-verified.
- Reported control rates are typically: S2 at roughly 7 to 10 Hz, S1 at 50 to 200+ Hz, and S0 (where present) at about 1 kHz.
- These learned stacks generally do **not** replace certified safety functions. [Inference] In collaborative deployments, learned policies would sit above an independent safety layer (safety PLC, protective stops, speed-and-separation monitoring).

### Conceptual Foundations

#### From Task-Specific Policies to Foundation Models

| Generation | Description | Limitation |
| --- | --- | --- |
| Classical pipeline | Hand-engineered perception, planning, and control modules with state machines | Brittle to novelty; high engineering cost per task |
| Task-specific learned policies | Behavior cloning or RL on one task or embodiment | Poor generalization; needs new data per task |
| VLA (Vision-Language-Action) models | A VLM backbone fine-tuned to emit actions | Slow inference; discretized actions limit dexterity |
| VLA with continuous action expert | VLM plus diffusion/flow-matching head for smooth actions | Balancing backbone knowledge preservation and control precision |
| Dual-system / hierarchical VLA | Separate slow reasoning and fast control loops | Interface design between the systems; end-to-end training complexity |
| Full-body, three-layer stacks | Adds learned whole-body controller for locomotion/balance | Safety validation and interpretability of learned low-level control |

#### Why Two (or Three) Systems?

Figure AI's Helix announcement framed the core trade-off: **VLM backbones are general but slow, while robot visuomotor policies are fast but not general**. A dual-system design resolves this by running each component at its natural timescale.

The timing constraint can be expressed as follows. If S2 runs at rate $f_2$ and S1 at rate $f_1$, then S1 executes roughly

$$N = \frac{f_1}{f_2}$$

control steps per S2 update. For an S2 at 8 Hz and S1 at 200 Hz, $N = 25$ S1 steps per S2 latent. S1 therefore treats the S2 output as a **slowly varying conditioning signal** while reacting to fresh sensor data every cycle.

The overall control latency budget is bounded by the S1 loop for reactive behavior, but the **semantic latency** (time to react to a new instruction or a changed scene interpretation) is bounded by the S2 loop:

$$t_{semantic} \approx \frac{1}{f_2} + t_{transport} + t_{S1\ adapt}$$

#### Cognitive Analogy and Its Limits

The System 1 / System 2 analogy is a **design metaphor**, not a claim about neural equivalence. [Inference] In practice the split is a pragmatic engineering decision driven by compute, latency, and data considerations rather than a validated model of human cognition.

### Reference Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 560" width="800" height="560" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Dual-System Humanoid Foundation Model Stack (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-size="16" font-weight="bold">Dual-System Humanoid Foundation Model Stack (svg_diagram)</text>
<rect x="30" y="45" width="740" height="60" fill="#e8f0fe" stroke="#1a56db" stroke-width="1.5" rx="6" />
<text x="400" y="68" text-anchor="middle" font-weight="bold">Inputs: Language Instruction, Head/Palm Cameras, Tactile, Proprioception</text>
<text x="400" y="90" text-anchor="middle" font-size="12">Human speech or text, task context, robot state</text>
<rect x="30" y="125" width="740" height="100" fill="#e6f4ea" stroke="#188038" stroke-width="1.5" rx="6" />
<text x="400" y="148" text-anchor="middle" font-weight="bold">System 2 (slow, ~7-10 Hz): Vision-Language Model</text>
<text x="400" y="170" text-anchor="middle" font-size="12">Scene understanding, language grounding, task decomposition, progress estimation</text>
<text x="400" y="190" text-anchor="middle" font-size="12">Outputs: latent semantic conditioning vector / subtask tokens / high-level action tokens</text>
<text x="400" y="210" text-anchor="middle" font-size="12">Internet-pretrained backbone (e.g., Eagle, Cosmos-Reason, PaliGemma, Qwen-VL class)</text>
<rect x="30" y="245" width="740" height="100" fill="#fef7e0" stroke="#b06000" stroke-width="1.5" rx="6" />
<text x="400" y="268" text-anchor="middle" font-weight="bold">System 1 (fast, ~50-200 Hz): Visuomotor Action Policy</text>
<text x="400" y="290" text-anchor="middle" font-size="12">Diffusion Transformer or flow-matching action expert, cross-attends to S2 latent</text>
<text x="400" y="310" text-anchor="middle" font-size="12">Consumes live sensor state; emits action chunks (joint targets or end-effector deltas)</text>
<text x="400" y="330" text-anchor="middle" font-size="12">Embodiment-specific encoders/decoders map to a particular robot body</text>
<rect x="30" y="365" width="740" height="70" fill="#f3e8fd" stroke="#7b1fa2" stroke-width="1.5" rx="6" />
<text x="400" y="388" text-anchor="middle" font-weight="bold">System 0 (very fast, ~1 kHz, optional): Learned Whole-Body Controller</text>
<text x="400" y="410" text-anchor="middle" font-size="12">Balance, contact, coordination; trained with human motion data and sim-to-real RL</text>
<rect x="30" y="455" width="360" height="60" fill="#fce8e6" stroke="#c5221f" stroke-width="1.5" rx="6" />
<text x="210" y="478" text-anchor="middle" font-weight="bold">Independent Safety Layer</text>
<text x="210" y="498" text-anchor="middle" font-size="12">Limits, protective stops, SSM, e-stop (not learned)</text>
<rect x="410" y="455" width="360" height="60" fill="#f1f3f4" stroke="#5f6368" stroke-width="1.5" rx="6" />
<text x="590" y="478" text-anchor="middle" font-weight="bold">Actuators and Body</text>
<text x="590" y="498" text-anchor="middle" font-size="12">Legs, torso, arms, hands, head</text>
<line x1="400" y1="105" x2="400" y2="125" stroke="#333" stroke-width="1.5" />
<line x1="400" y1="225" x2="400" y2="245" stroke="#333" stroke-width="1.5" />
<line x1="400" y1="345" x2="400" y2="365" stroke="#333" stroke-width="1.5" />
<line x1="400" y1="435" x2="400" y2="455" stroke="#333" stroke-width="1.5" />
</svg>

**Key Points**

- The S2-to-S1 interface is typically a **latent vector or token sequence**, not a symbolic plan, and is trained end-to-end with S1 so that S2's representation carries the information S1 needs.
- S1 usually takes **proprioception and fresh camera frames directly**, allowing it to correct for motion that occurred since S2's last update.
- The optional S0 layer provides a **stable, learned motion prior** under S1's commands, analogous to whole-body control in classical stacks (see Related Topics).

### Representative Systems

The following summaries are drawn from publicly available vendor documentation, technical blogs, and repositories reviewed at the time of writing. Specifications, versions, and licensing can change.

#### Figure Helix and Helix 02

- **Helix (announced February 2025)**: a generalist VLA described as a "System 1, System 2" model for high-rate control of the entire humanoid **upper body**, including wrists, torso, head, and individual fingers.
  - **S2**: an onboard, internet-pretrained VLM operating at about 7 to 9 Hz for scene understanding and language comprehension.
  - **S1**: a fast reactive visuomotor policy translating S2's latent representation into continuous actions at 200 Hz.
  - Publicly reported figures: an S2 of roughly 7B parameters and an S1 of roughly 80M parameters, controlling a 35-DoF upper body. [Unverified] These parameter counts were reported by secondary sources based on the announcement.
  - Demonstrated multi-robot collaboration, with two robots running the same model on a shared, long-horizon task.
- **Helix 02 (announced January 2026)**: extends control to the **entire robot** (walking, manipulating, balancing) as one continuous system.
  - Adds **System 0**, a learned whole-body controller reported as trained on over 1,000 hours of human motion data plus sim-to-real reinforcement learning, replacing a large body of hand-engineered C++ control code.
  - Reported rates: S2 for semantic reasoning, S1 at 200 Hz producing full-body joint targets, S0 at about 1 kHz for balance and contact.
  - Connects head cameras, palm cameras, fingertip tactile sensing, and proprioception to all actuators through a unified visuomotor network.
  - Vendor-reported demo: a roughly four-minute autonomous dishwasher-loading task with 61 loco-manipulation actions and no resets. [Unverified] as an independent benchmark; this is a vendor demonstration.

#### NVIDIA Isaac GR00T (N1 through N1.7)

- **GR00T N1 (announced at GTC, March 2025)**: described as an open, customizable humanoid foundation model with a dual-system architecture.
  - **System 2**: a VLM (a version of NVIDIA's Eagle-2) reported at about 10 Hz.
  - **System 1**: a **Diffusion Transformer (DiT)** that cross-attends to S2 output and generates motor commands, reported at about 120 Hz.
  - **Embodiment-specific encoders/decoders** (small MLPs) map robot-specific states and actions into and out of a shared model.
  - Trained using a **"data pyramid"**: web-scale data and human video at the base, synthetic simulation data in the middle, and real-robot data at the top.
- **GR00T N1.6**: uses a Cosmos-Reason-2B-class VLM variant with native-resolution support; NVIDIA describes pairing the VLA with a **whole-body controller trained via reinforcement learning in Isaac Lab** for locomotion and coordinated multi-contact behavior, transferred zero-shot to hardware.
- **GR00T N1.7 (Early Access April 2026, later General Availability)**: an open, commercially licensable (Apache 2.0) VLA, described as approximately 3B parameters.
  - **Action Cascade architecture**: S2 is a Cosmos-Reason2-2B VLM backbone (Qwen3-VL architecture) producing high-level action tokens; S1 is a 32-layer DiT that denoises actions conditioned on the VLM output and live robot state.
  - Uses a **relative end-effector action space** (action deltas) to improve generalization across robot and human embodiments.
  - Pretraining includes roughly **20K hours of egocentric human video** ("EgoScale"), positioned as evidence that more human data improves dexterity without mass teleoperation.
- **GR00T N2** was previewed at GTC 2026 and is described by secondary sources as integrating world-model capabilities. [Unverified] Details should be checked against NVIDIA's documentation.

#### Google DeepMind Gemini Robotics 1.5

An **agentic two-model split** rather than a single fused network:

- **Gemini Robotics-ER 1.5 (embodied reasoning)**: a multimodal "thinking" model that acts as a high-level orchestrator. It performs spatial reasoning, multi-step planning, progress and success estimation, and can call external tools, including VLA models or user-defined functions. It does not directly drive actuators. A configurable **thinking budget** trades latency for reasoning accuracy.
- **Gemini Robotics 1.5 (VLA)**: a multi-embodiment VLA for low-level control, introducing **Motion Transfer** to learn from heterogeneous robot data (including a humanoid) and **Embodied Thinking**, in which the VLA interleaves actions with internal natural-language reasoning.
- The paper reports embodiments including ALOHA, bi-arm Franka, and the Apptronik Apollo humanoid.

#### Physical Intelligence π0 / π0.5 Family

Not humanoid-exclusive (cross-embodiment), but architecturally influential:

- A **VLM backbone** (PaliGemma family) plus a smaller **flow-matching action expert** that generates continuous action chunks.
- **π0.5** performs hierarchical inference within a single model: the trunk first autoregressively decodes a subtask string (e.g., "pick up the plate"), then the flow-matching expert decodes a continuous action chunk conditioned on it, at a reported 50 Hz control rate.
- **Knowledge insulation**: trains the VLM backbone on discretized (FAST-tokenized) actions while the action expert learns continuous actions **without propagating its gradients back into the backbone**, preserving pretrained knowledge.
- **Real-Time Chunking (RTC)**: an inference strategy that runs generation asynchronously and treats the unexecuted part of the previous action chunk as a prefix constraint (inpainting), avoiding pauses ("action waiting") and discontinuities ("action jumping").

#### Boston Dynamics and Toyota Research Institute Large Behavior Models

- Announced August 2025: a **Large Behavior Model (LBM)** giving Atlas whole-body manipulation and locomotion with a single model controlling the entire robot, "treating the hands and the feet almost identically" per the announcement.
- New skills are described as added through demonstration rather than by writing new code.
- This is presented as a whole-body behavior model rather than an explicitly labeled System 1 / System 2 stack. [Inference] The public material does not detail an S1/S2 partition.

#### Comparison Table

| System | High-Level (S2-like) | Low-Level (S1-like) | Whole-Body Layer | Openness (as reported) |
| --- | --- | --- | --- | --- |
| Figure Helix | ~7B-class VLM, 7 to 9 Hz | ~80M visuomotor policy, 200 Hz | Upper body only | Proprietary |
| Figure Helix 02 | S2 semantic reasoning | S1, 200 Hz, full-body targets | S0 learned controller, ~1 kHz | Proprietary |
| NVIDIA GR00T N1.x | Eagle / Cosmos-Reason VLM | DiT action head (~120 Hz reported for N1) | RL whole-body controllers via Isaac Lab (N1.6 workflow) | Open weights; N1.7 Apache 2.0 |
| Gemini Robotics 1.5 | GR-ER 1.5 orchestrator | GR 1.5 VLA | Not the focus | Proprietary; ER via API preview |
| π0 / π0.5 | VLM trunk (subtask decoding) | Flow-matching action expert, ~50 Hz | Not humanoid-specific | Partially open (openpi) |
| BD + TRI LBM | Not detailed | Single whole-body LBM | Integrated | Proprietary |

### Design Patterns for Dual-System Architectures

#### Pattern 1: Latent-Conditioned Fast Policy (Helix-style)

S2 emits a **continuous latent vector** at low frequency; S1 conditions on it and on fresh observations to produce actions at high frequency. The interface is learned end-to-end.

- Strength: no hand-designed symbolic interface; preserves rich semantic information.
- Risk: the latent is not human-interpretable, which complicates debugging and safety argumentation.

#### Pattern 2: Cross-Attention Coupling (GR00T-style)

S1's DiT **cross-attends** to S2's token-level output at each denoising step, so S1 reads a richer, sequence-shaped representation rather than a single vector.

- Strength: finer-grained conditioning; well-suited to post-training with a shared backbone.
- Risk: heavier per-step compute than a single conditioning vector.

#### Pattern 3: Backbone plus Action Expert (π0-style)

A single transformer stack shares attention between a large VLM backbone and a smaller action expert that produces continuous actions via flow matching, with training strategies (e.g., knowledge insulation) to avoid damaging the backbone.

#### Pattern 4: Agentic Orchestrator plus Skill Executor (Gemini Robotics-style)

A reasoning model plans and **calls tools**, where the tools include a VLA that executes short-horizon instructions. Planning and execution are separate models with a text or structured interface.

- Strength: interpretable, inspectable plans; easy to add verification and safety checks between planner and executor.
- Risk: information bottleneck at the language interface; slower reaction to fast physical events.

#### Pattern 5: Three-Layer Hierarchy with Learned Whole-Body Controller (Helix 02-style)

S2 (semantics) → S1 (perception-to-joint-targets) → S0 (balance and contact at kHz). Each layer is learned and runs at its own rate.

| Pattern | Interface | Interpretability | Reaction Speed | Typical Use |
| --- | --- | --- | --- | --- |
| Latent-conditioned | Continuous latent | Low | High | Dexterous upper-body manipulation |
| Cross-attention | Token sequence | Medium | High | Cross-embodiment post-training |
| Backbone + action expert | Shared attention | Low to medium | Medium to high | Generalist manipulation |
| Agentic orchestrator | Language / function calls | High | Lower | Long-horizon tasks with verification |
| Three-layer | Latent + joint targets | Low | Very high at S0 | Full-body loco-manipulation |

### Mathematical Formulation

#### The Policy Factorization

A dual-system policy factorizes as:

$$\pi(\mathbf{a}_{t:t+H} \mid \mathbf{o}_t, \ell) = \pi_{S1}\!\left(\mathbf{a}_{t:t+H} \mid \mathbf{o}_t,\, \mathbf{z}_{k}\right), \qquad \mathbf{z}_{k} = \pi_{S2}(\mathbf{o}_{\tau_k}, \ell)$$

where $\mathbf{o}_t$ is the current observation (images, proprioception, touch), $\ell$ is the language instruction, $\mathbf{a}_{t:t+H}$ is an **action chunk** of horizon $H$, and $\mathbf{z}_k$ is the S2 output computed at the most recent S2 update time $\tau_k \le t$. Because $\tau_k \le t$, S1 sees **stale semantics but fresh physical state**, which is the key design trade-off.

#### Flow-Matching / Diffusion Action Head

Flow-matching action experts learn a velocity field $v_\theta$ that transports noise to an action chunk. With noise $\boldsymbol{\epsilon} \sim \mathcal{N}(\mathbf{0},\mathbf{I})$, data action chunk $\mathbf{a}$, and interpolation parameter $s \in [0,1]$ (where $s=0$ is noise and $s=1$ is data in one common convention; papers differ):

$$\mathbf{a}^{s} = s\,\mathbf{a} + (1-s)\,\boldsymbol{\epsilon}$$



$$\mathcal{L}_{FM}(\theta) = \mathbb{E}_{s,\,\mathbf{a},\,\boldsymbol{\epsilon}}\left[\,\left\| v_\theta(\mathbf{a}^{s},\, s,\, \mathbf{o},\, \mathbf{z}) - (\mathbf{a}-\boldsymbol{\epsilon}) \right\|^2\right]$$

At inference, actions are generated by integrating the learned ODE from noise, commonly with a small number of Euler steps (e.g., 10 steps has been reported for π0.5-style inference):

$$\mathbf{a}^{s+\Delta s} = \mathbf{a}^{s} + \Delta s\; v_\theta(\mathbf{a}^{s}, s, \mathbf{o}, \mathbf{z})$$

Diffusion-based heads (such as the DiT in GR00T) use a denoising objective instead, but play the same architectural role.

#### Knowledge Insulation Objective

A combined loss trains the backbone on discrete action tokens while the action expert trains on the continuous objective with a **stop-gradient** into the backbone:

$$\mathcal{L} = \underbrace{\mathcal{L}_{CE}(\text{backbone};\ \text{discrete actions, language})}_{\text{updates backbone}} + \alpha\,\underbrace{\mathcal{L}_{FM}(\text{expert};\ \text{sg}[\text{backbone features}])}_{\text{updates expert only}}$$

where $\text{sg}[\cdot]$ denotes stop-gradient and $\alpha$ balances the two losses (a value of $\alpha=10$ has been reported in one public description of a related setup).

#### Action Chunking and Temporal Execution

The policy outputs a chunk of $H$ future actions, but only the first $n \le H$ are executed before re-planning, giving a receding-horizon behavior. With inference latency $\delta$ (in control steps), asynchronous execution must handle the fact that the new chunk begins $\delta$ steps in the future relative to when inference started. **Real-Time Chunking** treats the already-committed portion $\mathbf{a}_{t:t+\delta}$ as a fixed prefix and inpaints the remainder:

$$\mathbf{a}^{new}_{t+\delta:t+H} \sim \pi\!\left(\,\cdot \mid \mathbf{o}_t,\ \text{prefix} = \mathbf{a}^{old}_{t:t+\delta}\right)$$

This prevents discontinuities between consecutive chunks.

#### Timescale Separation and Stability

Treat S2 as a slowly varying parameter for S1. For cascaded loops to remain well-behaved, S1 should be robust to abrupt changes in $\mathbf{z}_k$ when a new S2 output arrives. A practical (heuristic) requirement is that S1's action output changes smoothly across S2 updates, often enforced by training with S2 outputs sampled at stale delays and by blending or inpainting at chunk boundaries. [Inference] Formal stability guarantees for learned cascades are generally not available.

### Training Recipes and Data

#### The Data Pyramid

Because real robot data is scarce and expensive, training commonly draws on a layered mixture:

| Layer | Source | Role |
| --- | --- | --- |
| Base (broadest) | Web text, images, video, human videos (including egocentric) | General semantic and physical world knowledge; task priors |
| Middle | Synthetic data from simulation and neural world models (e.g., generated trajectories, augmented demonstrations) | Scale and diversity; rare or dangerous scenarios |
| Top (narrowest, highest fidelity) | Real robot demonstrations (teleoperation, kinesthetic teaching) | Embodiment-specific grounding; final performance |

#### Common Training Stages

1. **VLM pretraining** (typically by a third party or the same vendor): internet-scale image-text and video data.
2. **Embodied reasoning fine-tuning**: adapts the VLM to spatial reasoning, pointing, affordances, and task-progress estimation (e.g., Gemini Robotics-ER).
3. **Cross-embodiment robot pretraining**: mixture of multiple robot datasets, humanoid data, and human video; embodiment-specific encoders/decoders or motion-transfer techniques handle differing action spaces.
4. **Human video pretraining**: extracts manipulation priors from egocentric human video, sometimes using relative end-effector action spaces to bridge human and robot embodiments.
5. **Post-training / fine-tuning** on task- and embodiment-specific demonstrations.
6. **Whole-body controller training** (where applicable): reinforcement learning in simulation plus human motion imitation, then sim-to-real transfer.
7. **Self-improvement and RL from experience** (emerging): learning from deployment corrections and autonomous rollouts. [Inference] This is an active research direction; production maturity varies.

#### Action Representation Choices

| Choice | Description | Trade-offs |
| --- | --- | --- |
| Absolute joint targets | Direct joint position commands | Precise on a known embodiment; poor transfer across bodies |
| Absolute end-effector poses | Cartesian targets solved by IK | Embodiment-agnostic to some degree; needs reliable IK |
| **Relative end-effector deltas** | Motion increments relative to the current pose | Better generalization across embodiments and human video; drift accumulates without feedback |
| Discrete action tokens (e.g., FAST tokenization via DCT) | Actions quantized as tokens | Trains fast with language-style losses; limited precision unless paired with a continuous head |
| Latent action / skill tokens | Learned abstract actions | Compact; interpretability and grounding are open issues |

### Example: Dual-System Control Loop

The following educational sketch shows an asynchronous S2/S1 loop with stale-latent handling. It is not tied to any vendor implementation.

**Example**

```python
import threading
import time
from dataclasses import dataclass, field
from collections import deque
import numpy as np

@dataclass
class SharedLatent:
    z: np.ndarray = field(default_factory=lambda: np.zeros(256))
    stamp: float = 0.0
    lock: threading.Lock = field(default_factory=threading.Lock)

    def write(self, z, stamp):
        with self.lock:
            self.z, self.stamp = z, stamp

    def read(self):
        with self.lock:
            return self.z.copy(), self.stamp

def system2_loop(shared, get_images, get_instruction, vlm_encode, hz=8.0, stop=None):
    """Slow loop: scene + language -> latent conditioning vector."""
    period = 1.0 / hz
    while not stop.is_set():
        t0 = time.time()
        z = vlm_encode(get_images(), get_instruction())   # heavy VLM forward pass
        shared.write(z, time.time())
        time.sleep(max(0.0, period - (time.time() - t0)))

def system1_loop(shared, get_obs, action_head, send_action,
                 hz=200.0, chunk_len=50, exec_len=25,
                 max_stale=0.5, stop=None):
    """Fast loop: (obs, latent) -> action chunk; execute a prefix, then re-plan."""
    period = 1.0 / hz
    buffer = deque()
    while not stop.is_set():
        t0 = time.time()
        obs = get_obs()
        z, stamp = shared.read()
        stale = time.time() - stamp

        if stale > max_stale:
            # Semantic conditioning too old: fall back to a safe, conservative behavior
            send_action(hold_posture(obs))
        else:
            if len(buffer) == 0:
                chunk = action_head(obs, z, horizon=chunk_len)    # flow/diffusion sampling
                buffer.extend(chunk[:exec_len])                   # execute only a prefix
            send_action(buffer.popleft())

        time.sleep(max(0.0, period - (time.time() - t0)))

def hold_posture(obs):
    # Placeholder: command current joint positions (zero motion)
    return obs["joint_positions"]

# Wiring (pseudo):
# shared = SharedLatent(); stop = threading.Event()
# threading.Thread(target=system2_loop, args=(shared, cams, instr, vlm_encode), kwargs={"stop": stop}).start()
# threading.Thread(target=system1_loop, args=(shared, obs_fn, head, actuators), kwargs={"stop": stop}).start()
```

**Key Points**

- The **staleness guard** (`max_stale`) illustrates a practical safeguard: if S2 stalls or the network drops, S1 should degrade to a conservative behavior rather than continue acting on outdated semantics.
- Python threading is shown for clarity; production systems use real-time-capable runtimes, GPU inference servers, and deterministic scheduling. [Inference] Timing jitter in general-purpose OS threads is generally unacceptable for the fastest control layers.

### Example: Language-to-Skill Orchestration with Verification (Agentic Pattern)

A simple planner-executor with a **verification gate**, applicable when the high-level model is a separate reasoning service:

**Example**

```python
import json

ALLOWED_SKILLS = {"walk_to", "pick", "place", "handover", "open_container"}
MAX_PAYLOAD_KG = 10.0

def plan_with_llm(reasoner, instruction, scene_summary):
    prompt = f"""Instruction: {instruction}
Scene: {scene_summary}
Return JSON list of steps: [{{"skill": str, "target": str, "params": dict}}].
Use only these skills: {sorted(ALLOWED_SKILLS)}."""
    return json.loads(reasoner(prompt))

def verify_plan(plan, world):
    issues = []
    for i, step in enumerate(plan):
        if step["skill"] not in ALLOWED_SKILLS:
            issues.append(f"step {i}: disallowed skill {step['skill']}")
        if step["skill"] == "pick":
            obj = world.objects.get(step["target"])
            if obj is None:
                issues.append(f"step {i}: unknown object {step['target']}")
            elif obj["mass_kg"] > MAX_PAYLOAD_KG:
                issues.append(f"step {i}: payload {obj['mass_kg']} kg exceeds limit")
        if step["skill"] in ("walk_to", "handover") and world.human_in_zone(step["target"]):
            issues.append(f"step {i}: human occupancy conflict at {step['target']}")
    return issues

def run(reasoner, vla_execute, world, instruction):
    plan = plan_with_llm(reasoner, instruction, world.summary())
    issues = verify_plan(plan, world)
    if issues:
        return {"status": "rejected", "issues": issues}
    for step in plan:
        ok = vla_execute(step)           # low-level VLA/S1 executes each subtask
        if not ok:
            return {"status": "failed", "step": step}
    return {"status": "done"}
```

**Output**

For an instruction to pick a 14 kg crate with a 10 kg payload limit, `run(...)` returns:



```
{'status': 'rejected', 'issues': ['step 1: payload 14.0 kg exceeds limit']}
```

The verifier is **deterministic and outside the learned model**, which is the important design point: symbolic checks catch infeasible or unsafe plans before they reach the executor. This is the same idea reported for Gemini Robotics-ER's built-in feasibility safeguards, but implemented here as an external gate.

### Deployment and Systems Engineering

#### Compute Placement

| Deployment | Description | Considerations |
| --- | --- | --- |
| Fully onboard | S2, S1, (S0) run on robot GPUs (e.g., embedded Jetson-class or dual onboard GPUs) | Lowest latency, no network dependency; power, thermal, and weight budgets |
| Split (S2 remote, S1 onboard) | Slow VLM runs on a nearby server; fast policy stays on the robot | Exploits large GPUs for reasoning; needs graceful degradation on network loss |
| Policy server-client | Inference runs on a cluster (e.g., H100-class) while the robot streams observations | Useful for development and evaluation; adds round-trip latency |
| Fully cloud | Everything remote | Generally unsuitable for safety-relevant, fast loops |

#### Latency Budget

| Stage | Typical Target |
| --- | --- |
| Sensor capture and preprocessing | few ms to tens of ms |
| S2 VLM forward | ~100 to 140 ms (for 7 to 10 Hz loops) |
| S1 action-chunk generation | must fit within one S1 cycle or be handled asynchronously (e.g., via chunking and RTC-like inpainting) |
| S0 whole-body loop | ~1 ms |
| Actuator command to torque | sub-millisecond to a few ms |

#### Inference Optimization Techniques

- Quantization (INT8, FP8, FP4 where supported), operator fusion, and TensorRT-class compilation.
- **KV caching** and reuse of S2 features across S1 cycles.
- Fewer denoising or flow-integration steps (e.g., 4 to 10) with distillation.
- **Asynchronous chunked execution** with prefix guidance to hide inference latency.
- Smaller distilled variants for onboard use, with larger models for offline planning.

#### Data and MLOps Pipeline

```mermaid
flowchart TD
    A[Data Sources: Teleop, Human Video, Simulation, Deployment Logs] --> B[Curation and Labeling: Language Annotation, Quality Filtering]
    B --> C[Pretraining: VLM + Cross-Embodiment Robot Data]
    C --> D[Post-Training: Task and Embodiment Specific Fine-Tuning]
    D --> E[Offline Evaluation: Sim Benchmarks, Held-Out Real Tasks]
    E --> F{Meets Acceptance Criteria?}
    F -- No --> B
    F -- Yes --> G[Safety Validation: Runtime Monitors, Independent Safety Layer Tests]
    G --> H[Staged Deployment: Shadow Mode, Restricted Zones, Pilot Cells]
    H --> I[Fleet Operation]
    I --> J[Telemetry: Interventions, Failures, Near-Misses]
    J --> A
```

### Use in Human-Robot Collaboration

#### Capabilities Enabled

| Capability | How the Architecture Helps |
| --- | --- |
| Natural-language tasking | S2 grounds instructions such as "hand me the torque wrench" in the visual scene |
| Generalization to new parts and tools | Internet-scale pretraining gives object and affordance priors |
| Reactive physical interaction | S1 continues to run at high rate, adapting to human motion and disturbances |
| Handover and cooperative carrying | Whole-body S0/S1 layers maintain balance while arms interact; [Inference] this remains an active research area |
| Multi-robot coordination | Helix demonstrated two robots running one model on a shared task; fleet-level coordination is broader (see Related Topics) |
| Explanation and progress reporting | Language-capable S2 can report state and estimate task progress |
| Fast onboarding of new tasks | Post-training from a modest number of demonstrations replaces manual programming |

#### Collaborative Interaction Loop

```mermaid
flowchart TD
    A[Worker Speaks or Gestures] --> B[S2: Ground Language in Scene]
    B --> C{Instruction Ambiguous or Unsafe?}
    C -- Yes --> D[Ask Clarifying Question or Decline]
    D --> A
    C -- No --> E[S2: Subtask / Latent to S1]
    E --> F[S1: Action Chunks from Live Perception]
    F --> G[S0 + Actuators: Balance and Execution]
    G --> H[Independent Safety Layer Monitors Human Proximity]
    H --> I{Human in Protective Zone?}
    I -- Yes --> J[Slow / Stop / Retreat]
    J --> F
    I -- No --> K[Progress Estimation by S2]
    K --> L{Task Complete?}
    L -- No --> F
    L -- Yes --> M[Report Completion to Worker or MES]
```

### Safety, Assurance, and Governance

#### Key Concerns for Learned Dual-System Stacks

| Concern | Description | Mitigation Approaches |
| --- | --- | --- |
| **Non-determinism and opacity** | Latent interfaces and neural policies are hard to inspect and formally verify | Runtime monitors, behavior logging, restricted operational design domain (ODD) |
| **Out-of-distribution behavior** | Novel objects, lighting, or human motion may trigger unpredictable actions | Confidence estimation, anomaly detection, conservative fallback, human-in-the-loop escalation |
| **Language ambiguity and misinterpretation** | Instruction grounding errors can cause wrong or unsafe actions | Confirmation for consequential actions, structured command vocabularies, verification gates |
| **Adversarial or injected instructions** | Text in the scene (signs, labels, screens) or hostile prompts might influence the VLM | Input provenance controls, separation between instruction channel and scene text, instruction authorization |
| **Latency and staleness** | Delayed S2 output leads S1 to act on outdated semantics | Staleness timeouts, safe-hold behaviors, bounded action magnitude |
| **Low-level failure** | Loss of balance or excessive force from a learned controller | Independent limits on torque, speed, and force; certified stop functions; fall-zone management |
| **Cybersecurity** | Model weights, update channels, and remote inference endpoints are attack surfaces | Signed models, network segmentation, IEC 62443-aligned practices |
| **Data governance** | Video and audio of workers used for training raise privacy and labor-relations issues | Consent, anonymization, retention limits, compliance with local regulations |

#### Layered Safety Principle

A widely applicable engineering principle is that the **learned stack is treated as untrusted with respect to safety** and is wrapped by:

1. **Deterministic verification** of plans (feasibility, payload, workspace, human-occupancy checks).
2. **Runtime action filtering** (joint, velocity, torque, and workspace limits enforced outside the network).
3. **An independent, certified safety controller** implementing protective stops and separation monitoring per applicable standards (e.g., ISO 10218, ISO/TS 15066, ISO 13849).
4. **Operational limits**: restricted zones, payload caps, and supervised modes during early deployment.

The standards landscape for humanoid and AI-driven behavior is still evolving; applicability of existing standards to learned humanoid controllers should be established through a documented risk assessment (e.g., per ISO 12100), and current publications and working-group outputs should be consulted. [Unverified]

### Evaluation and Benchmarking

| Aspect | Metrics and Methods |
| --- | --- |
| Task success | Success rate over many trials, per-task and aggregate; report trial counts and confidence intervals |
| Generalization | Performance on unseen objects, layouts, lighting, and instructions; paraphrase robustness of language conditioning |
| Long-horizon reliability | Success over multi-step sequences; mean steps to failure; recovery rate |
| Latency | S2 and S1 inference times, end-to-end reaction time, jitter |
| Dexterity | Fine-manipulation success (small parts, deformable objects); tactile-conditioned tasks |
| Data efficiency | Demonstrations needed to reach a target success rate on a new task or embodiment |
| Intervention rate | Human assists or teleoperation takeovers per hour or per shift |
| Safety metrics | Protective stops, near-misses, contact forces, fall frequency |
| Embodied reasoning | Benchmarks for pointing, spatial reasoning, and progress estimation (e.g., ER-oriented suites) |
| Simulation benchmarks | Manipulation suites such as LIBERO-style benchmarks; [Inference] simulation success does not guarantee real-world reliability |

**Key Points**

- Vendor demonstrations are usually **selected, optimized examples**; independent, repeated, statistically reported trials are more informative for deployment decisions.
- Long-horizon demos (e.g., minutes-long autonomous sequences) show capability but do not by themselves establish industrial uptime or MTBF.

### Limitations and Open Challenges

- **Reliability at industrial duty cycles**: continuous operation over full shifts, with high success rates and minimal intervention, remains an open engineering question. [Inference]
- **Interpretability**: latent S2-to-S1 interfaces make root-cause analysis of failures difficult.
- **Sim-to-real and embodiment gaps**: cross-embodiment transfer works better for some skills than others; contact-rich and force-controlled tasks remain hard.
- **Data bottlenecks**: high-quality teleoperated data is expensive; human video helps but needs retargeting and grounding.
- **Precision**: learned policies typically trail purpose-built, calibrated industrial systems in repeatability and cycle time for high-precision repetitive tasks. [Inference]
- **Energy and compute budgets**: running large VLMs onboard competes with the robot's power and thermal budget.
- **Standards and certification**: no widely accepted pathway yet for certifying end-to-end learned humanoid control in close human collaboration. [Unverified]
- **Long-term memory and context**: maintaining task state across long, interrupted workflows is still evolving.
- **World models**: emerging designs aim to let robots predict consequences of actions before executing them; maturity in production is limited. [Speculation]

### Practical Adoption Workflow

1. **Define the operational design domain**: tasks, objects, environments, humans present, allowed speeds and payloads.
2. **Choose a model family** based on licensing, embodiment support, on-robot compute, and required openness (open-weight models permit fine-tuning and on-premises deployment; proprietary stacks come bundled with vendor hardware and support).
3. **Set up data collection**: teleoperation rig, synchronized multi-camera and proprioceptive logging, language annotation, and (where available) tactile data.
4. **Post-train and evaluate in simulation** first, using a digital twin of the workcell where possible.
5. **Build the safety wrapper**: deterministic plan verification, action filters, independent safety controller, and zone design.
6. **Pilot in a restricted area** with human supervision; log interventions and failures.
7. **Iterate**: retrain on failure cases and corrections; expand the ODD gradually.
8. **Monitor in production**: drift detection, versioning of models and datasets, rollback procedures, and periodic re-validation after any model update.

**Example**

A minimal fine-tuning invocation pattern (conceptual; verify commands against the repository documentation for your model version):

```bash
# Conceptual workflow for post-training an open humanoid VLA on custom demonstrations.
# 1. Convert demonstrations to a supported dataset format (e.g., LeRobot-style).
python tools/convert_to_lerobot.py \
    --input ./raw_demos \
    --output ./datasets/my_workcell \
    --instruction_key "language_instruction"

# 2. Fine-tune for a specific embodiment and task set.
python scripts/finetune.py \
    --base_model nvidia/GR00T-N1.7 \
    --dataset_path ./datasets/my_workcell \
    --embodiment_tag my_humanoid \
    --output_dir ./checkpoints/my_workcell_v1 \
    --max_steps 20000

# 3. Serve the policy for evaluation (server-client mode keeps inference off the robot).
python scripts/serve_policy.py \
    --checkpoint ./checkpoints/my_workcell_v1 \
    --port 5555
```

[Inference] Script names, flags, and model identifiers above are illustrative of the typical workflow; consult the current repository documentation for exact commands and supported dataset formats.

### Conclusion

Humanoid foundation models and dual-system architectures combine internet-scale semantic knowledge with fast, embodiment-specific motor control by running a slow vision-language reasoner (System 2), a fast visuomotor action policy (System 1), and, in the newest designs, a learned whole-body controller (System 0), each at its own timescale. Public examples such as Figure's Helix and Helix 02, NVIDIA's open Isaac GR00T family, Google DeepMind's Gemini Robotics 1.5 (an agentic reasoner-plus-VLA pair), Physical Intelligence's π0.5 family, and the Boston Dynamics and Toyota Research Institute Large Behavior Model work show converging design ideas: pretrained VLM backbones, diffusion or flow-matching action heads, cross-embodiment training, human-video and synthetic-data pyramids, and increasingly whole-body learned control.

For collaborative deployments, the central engineering practice is to treat the learned stack as a powerful but **non-certified** capability layer, wrapped by deterministic verification, runtime action limits, and an independent safety system, while measuring real-world reliability through rigorous, repeated evaluation rather than demonstration footage. Specifications, versions, and vendor claims cited here were drawn from public documentation and change quickly, and real-world behavior varies with hardware, data, environment, and integration quality.

### Related Topics

- Vision-Language-Action Model Training and Fine-Tuning
- Diffusion Policies and Flow-Matching for Robot Control
- Action Chunking and Real-Time Chunking for Asynchronous Inference
- Embodied Reasoning Models and Agentic Robot Planning
- Cross-Embodiment Learning and Motion Transfer
- Learning from Human Egocentric Video and Motion Retargeting
- Whole-Body Control and Sim-to-Real Reinforcement Learning for Humanoids
- Large Behavior Models and Imitation Learning at Scale
- World Foundation Models and Synthetic Data Generation (Cosmos, Isaac Sim/Lab)
- Teleoperation Systems and Data Collection Pipelines for Humanoids
- Runtime Monitoring, Out-of-Distribution Detection, and Safety Shielding for Learned Policies
- Safety Standards and Assurance for AI-Driven Collaborative Robots
- Edge AI Compute for Humanoids (Onboard Inference, Quantization, Latency Budgeting)
- Multi-Robot and Fleet-Level Coordination with Foundation Models
- Tactile Sensing and Visuo-Tactile Policies for Dexterous Manipulation
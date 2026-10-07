## Fine-tuning foundation models for specific robot embodiments

### Overview

Robot foundation models — Vision-Language-Action (VLA) models such as OpenVLA, $\pi_0$, and GR00T N1 — are pretrained on large, heterogeneous cross-embodiment datasets like Open X-Embodiment, which aggregates hundreds of thousands to millions of trajectories across dozens of robot platforms. This pretraining yields broad visual and semantic priors (object recognition, language grounding, general manipulation affordances) but rarely produces a policy that performs well out-of-the-box on a specific robot, gripper, sensor suite, and task distribution. Fine-tuning adapts this generalist prior into a specialist policy for a target embodiment — matching its action space (joint velocities, end-effector deltas, gripper commands), control frequency, camera configuration, and workspace geometry.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" font-family="sans-serif">
<text x="450" y="25" font-size="16" font-weight="bold" text-anchor="middle">Foundation Model to Embodiment-Specific Policy (svg_diagram)</text>
<rect x="20" y="60" width="200" height="90" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="120" y="90" font-size="13" text-anchor="middle" font-weight="bold">Pretrained VLA</text>
<text x="120" y="110" font-size="11" text-anchor="middle">(Open X-Embodiment,</text>
<text x="120" y="126" font-size="11" text-anchor="middle">970K+ trajectories)</text>
<rect x="270" y="60" width="200" height="90" rx="8" fill="#fff3e0" stroke="#ef6c00" />
<text x="370" y="90" font-size="13" text-anchor="middle" font-weight="bold">Target-Robot Dataset</text>
<text x="370" y="110" font-size="11" text-anchor="middle">Teleop / kinesthetic</text>
<text x="370" y="126" font-size="11" text-anchor="middle">demos, own action space</text>
<rect x="520" y="60" width="200" height="90" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="620" y="90" font-size="13" text-anchor="middle" font-weight="bold">Fine-Tuning Stage</text>
<text x="620" y="110" font-size="11" text-anchor="middle">LoRA / full FT /</text>
<text x="620" y="126" font-size="11" text-anchor="middle">action head retraining</text>
<rect x="770" y="60" width="110" height="90" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="825" y="90" font-size="12" text-anchor="middle" font-weight="bold">Specialist</text>
<text x="825" y="106" font-size="12" text-anchor="middle" font-weight="bold">Policy</text>
<text x="825" y="126" font-size="10" text-anchor="middle">deployed</text>
<line x1="220" y1="105" x2="265" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="470" y1="105" x2="515" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<line x1="720" y1="105" x2="765" y2="105" stroke="#333" stroke-width="2" marker-end="url(#arrow)" />
<rect x="60" y="200" width="780" height="150" rx="8" fill="#fafafa" stroke="#999" />
<text x="450" y="225" font-size="13" font-weight="bold" text-anchor="middle">Adaptation Choices That Define the Fine-Tuning Recipe</text>

<text x="90" y="255" font-size="12" font-weight="bold">1. Action Head</text>

<text x="90" y="272" font-size="11">Discrete tokens vs.</text>

<text x="90" y="287" font-size="11">continuous regression</text>

<text x="90" y="302" font-size="11">vs. diffusion head</text>

<text x="320" y="255" font-size="12" font-weight="bold">2. Parameter Scope</text>

<text x="320" y="272" font-size="11">Full FT vs. LoRA</text>

<text x="320" y="287" font-size="11">vs. frozen backbone +</text>

<text x="320" y="302" font-size="11">new head only</text>

<text x="550" y="255" font-size="12" font-weight="bold">3. Action Chunking</text>

<text x="550" y="272" font-size="11">Single-step vs.</text>

<text x="550" y="287" font-size="11">multi-step (e.g. 8-25</text>

<text x="550" y="302" font-size="11">timestep) prediction</text>

<text x="750" y="255" font-size="12" font-weight="bold">4. Sim/Real</text>

<text x="750" y="272" font-size="11">Sim pretrain +</text>

<text x="750" y="287" font-size="11">real-world fine-tune</text>

<text x="750" y="302" font-size="11">(domain gap mgmt)</text>

</svg>

### Why Embodiment-Specific Fine-Tuning Is Necessary

- **Action space mismatch**: A model pretrained across grippers, quadrupeds, and multi-fingered hands must learn the target robot's degrees of freedom (DoF), joint limits, and control convention (position vs. velocity vs. torque).
- **Control frequency mismatch**: Pretraining data spans multiple control rates; deployment on a bimanual manipulator such as ALOHA often requires 25–50 Hz control, well above what naive autoregressive decoding supports.
- **Sensor/camera configuration**: Camera pose, number of viewpoints, and image resolution during pretraining rarely match a new robot cell exactly.
- **Distribution shift in visual appearance**: Lab backgrounds, lighting, and object sets differ from pretraining sources, producing covariate shift.
- **Task specialization**: General manipulation priors need narrowing toward the target task distribution (e.g., precise insertion, cable routing, dexterous bimanual coordination).

### Core Fine-Tuning Strategies

#### 1. Parameter-Efficient Fine-Tuning (LoRA)

Low-Rank Adaptation (LoRA) freezes the pretrained backbone weights and injects trainable low-rank decomposition matrices into attention and/or MLP projection layers. For a weight matrix $W_0 \in \mathbb{R}^{d \times k}$, LoRA parameterizes the update as:

$$\Delta W = BA, \quad B \in \mathbb{R}^{d \times r}, \, A \in \mathbb{R}^{r \times k}, \, r \ll \min(d,k)$$

The forward pass becomes:

$$h = W_0 x + \Delta W x = W_0 x + BA x$$

Only $A$ and $B$ are updated, drastically reducing trainable parameter count (often to under 2% of the base model) and GPU memory footprint. OpenVLA's original fine-tuning approach relies on efficient fine-tuning and low-bit quantization to enable practical deployment on consumer-grade GPUs. LoRA is the default choice when target-robot data is limited (hundreds to a few thousand demonstrations) and compute is constrained to a small number of GPUs. [emergentmind](https://www.emergentmind.com/papers/2406.09246)

**Trade-offs**:

- Faster convergence, lower VRAM usage, reduced risk of catastrophic forgetting of pretrained visual-language priors.
- May underperform full fine-tuning when the target domain diverges substantially from pretraining data or when abundant target-robot data is available.

#### 2. Full Fine-Tuning

All backbone and action-head parameters are updated. This is appropriate when:

- A large, high-quality target-robot dataset exists (tens of thousands of trajectories).
- The target task distribution differs substantially from pretraining data (e.g., novel dexterous manipulation, deformable object handling).
- Maximum task performance is prioritized over training/deployment efficiency.

Full fine-tuning of a 7B-parameter VLA requires multi-GPU setups with techniques such as gradient checkpointing, mixed-precision (bf16/fp16) training, and often ZeRO-stage data/optimizer sharding (e.g., via DeepSpeed or FSDP) to fit within available memory.

#### 3. Action Head Redesign (Discrete vs. Continuous vs. Diffusion)

The original vision-language-action model design decisions being examined for adapting VLAs to novel robots and tasks include action decoding scheme (autoregressive vs. parallel generation), action representation (discrete vs. continuous), and learning objective (next-token prediction vs. L1 regression vs. diffusion). A widely cited optimized recipe, OpenVLA-OFT, demonstrates that integrating parallel decoding and action chunking, continuous action representations, and an L1 regression objective enhances inference efficiency, task performance, and model input-output flexibility while maintaining algorithmic simplicity. This recipe enables the base model to successfully execute dexterous, high-frequency control tasks on a bimanual robot, outperforming other VLA baselines fine-tuned with their default recipes as well as strong imitation-learning policies trained from scratch by up to 15 percentage points absolute in average success rate. [Fine-Tuning Vision-Language-Action Models: Optimizing Speed and Success +2](https://arxiv.org/html/2502.19645v2)

Key implication for embodiment-specific fine-tuning: the choice of action decoding/representation is not a fixed architectural detail — it should be re-evaluated per target embodiment. High-frequency, dexterous, bimanual robots benefit from continuous action chunking with regression losses; simpler, lower-frequency single-arm tasks can perform adequately with the original discrete-token, autoregressive decoding.

#### 4. Layer-Selective / Partial Fine-Tuning

Emerging work indicates that updating a smaller subset of transformer layers — rather than the full stack — can match full fine-tuning performance for many embodiment-adaptation tasks at reduced compute cost. [Inference] The optimal layer subset (e.g., later vision-language fusion layers vs. early perceptual layers) is likely task- and embodiment-dependent, and practitioners should validate via ablation rather than assuming a universal layer-selection rule.

### Typical Fine-Tuning Pipeline

```mermaid
flowchart TD
    A[Select base foundation model] --> B[Collect target-embodiment demonstrations]
    B --> C[Normalize action space to model's expected format]
    C --> D[Choose adaptation strategy: LoRA / full FT / partial layers]
    D --> E[Configure action head: discrete tokens / continuous / diffusion]
    E --> F[Train with mixed precision + gradient checkpointing]
    F --> G[Evaluate in simulation benchmark]
    G --> H{Sim performance acceptable?}
    H -- No --> D
    H -- Yes --> I[Real-robot rollout evaluation]
    I --> J{Success rate meets threshold?}
    J -- No --> B
    J -- Yes --> K[Deploy specialist policy]
```

### Data Collection for Target Embodiment

- **Teleoperation**: Human operators control the physical robot via leader-follower arms, VR controllers, or haptic devices; produces in-distribution action data but is labor-intensive.
- **Kinesthetic teaching**: Human physically guides the robot arm; records joint trajectories directly.
- **Scripted/procedural generation**: For simulation-based fine-tuning, procedurally generated trajectories with domain randomization can supplement scarce real demonstrations.
- **Dataset size guidance**: LoRA-based fine-tuning can produce usable policies with as few as 50–150 demonstrations per task for narrow pick-and-place behaviors; more complex dexterous or long-horizon tasks typically require several hundred to a few thousand demonstrations. [Inference] These figures vary considerably by task complexity, visual diversity, and base model quality, and should be treated as starting-point heuristics rather than guarantees.

### Action Space Normalization

Before fine-tuning, target-robot actions must be mapped into the format the pretrained model expects (or the model's action head must be replaced to match the new space). Typical steps:

1. **Statistics computation**: Compute per-dimension mean/std or min/max of the target robot's action dataset.
2. **Normalization**: Scale actions to $[-1, 1]$ or zero-mean/unit-variance, matching the convention used during pretraining.
3. **Un-normalization at inference**: Model outputs are de-normalized back into the robot's native control units (e.g., meters, radians, Newtons) before being sent to the low-level controller.
4. **Gripper encoding**: Binary gripper states (open/close) are typically encoded as an added action dimension, discretized or thresholded appropriately for the target gripper's controller.

### Example: LoRA Fine-Tuning Workflow (OpenVLA-style)

```python
import torch
from transformers import AutoModelForVision2Seq, AutoProcessor
from peft import LoraConfig, get_peft_model

# Load pretrained VLA and processor
base_model = AutoModelForVision2Seq.from_pretrained(
    "openvla/openvla-7b",
    torch_dtype=torch.bfloat16,
    trust_remote_code=True,
)
processor = AutoProcessor.from_pretrained("openvla/openvla-7b", trust_remote_code=True)

# Configure LoRA adapters on attention + MLP projections
lora_config = LoraConfig(
    r=32,
    lora_alpha=64,
    lora_dropout=0.05,
    target_modules=["q_proj", "k_proj", "v_proj", "o_proj", "gate_proj", "up_proj", "down_proj"],
    task_type="CAUSAL_LM",
)
model = get_peft_model(base_model, lora_config)
model.print_trainable_parameters()  # typically well under 2% of total params

# Training loop (conceptual; wraps target-embodiment dataloader)
optimizer = torch.optim.AdamW(model.parameters(), lr=2e-4)

for batch in target_embodiment_dataloader:
    images, instructions, actions = batch["image"], batch["instruction"], batch["action"]
    inputs = processor(instructions, images, return_tensors="pt").to("cuda", dtype=torch.bfloat16)

    outputs = model(**inputs, labels=actions)
    loss = outputs.loss
    loss.backward()
    optimizer.step()
    optimizer.zero_grad()
```

**Key Points**:

- `target_modules` list determines which weight matrices receive LoRA adapters; attention projections are the most common targets, with MLP projections added for greater capacity.
- Rank $r$ trades off adaptation capacity against parameter count and overfitting risk; typical values range from 8 to 64 depending on dataset size.
- Behavior of specific library versions (PEFT, Transformers) may change across releases; consult current library documentation before deployment. [Unverified]

### Handling Catastrophic Forgetting

Fine-tuning on a narrow, embodiment-specific dataset risks eroding the broad visual-language grounding acquired during pretraining — a phenomenon known as catastrophic forgetting. Mitigation strategies include:

- **LoRA/adapter-based methods**: Naturally resistant, since base weights remain frozen.
- **Prior-preserving regularization**: Auxiliary losses that keep fine-tuned representations close to pretrained ones, or that replay a subset of pretraining-domain data alongside target data. Recent work in this direction focuses on adaptation methods designed explicitly to preserve pretrained priors while adapting to new embodiments and tasks.
- **Elastic weight consolidation / selective layer freezing**: Freezing early perceptual layers (shared visual grounding) while allowing later layers or the action head to adapt.
- **Small learning rates + short fine-tuning schedules**: Reduces the magnitude of weight drift from the pretrained solution.

### Reinforcement-Learning-Based Post-Training

Beyond supervised (behavior cloning) fine-tuning, several recent approaches apply reinforcement learning (RL) or RL-flavored objectives to refine VLA policies after initial imitation-based fine-tuning:

- **Consistency-policy reinforced fine-tuning**: Combines a consistency-model action head with RL refinement for improved sample efficiency.
- **Chunked offline RL fine-tuning**: Applies offline RL over action chunks rather than single timesteps, improving credit assignment for long-horizon tasks.
- **Interactive post-training**: Incorporates online rollouts and human or automated feedback signals during fine-tuning to correct failure modes not captured by static demonstration data.

[Inference] RL-based post-training generally requires more infrastructure (reward specification, safe exploration policies, rollout logging) than supervised fine-tuning, and is typically applied only after a supervised baseline policy already achieves moderate task success, since RL from scratch on real hardware is sample-inefficient and can be unsafe.

### Evaluation Protocol

1. **Simulation benchmarks**: Standardized suites such as LIBERO provide reproducible, embodiment-matched evaluation before committing to real-hardware trials.
2. **Real-robot rollout evaluation**: Success rate measured over repeated trials (typically 10–50 per task) under varied initial object poses, lighting, and distractor conditions.
3. **Generalization probes**: Held-out object instances, novel language instructions, and background variation test whether fine-tuning preserved the pretrained model's generalization rather than overfitting narrowly to the collected demonstrations.
4. **Control-frequency and latency benchmarking**: For high-frequency dexterous tasks, measure end-to-end inference latency against the robot's required control loop rate; a policy with high task accuracy but insufficient inference speed cannot be deployed on a fast bimanual system.

### Sim-to-Real Considerations

When target-embodiment data is scarce, a common pattern is to pretrain or fine-tune first in simulation (using domain randomization over textures, lighting, physics parameters, and camera pose) and then perform a smaller-scale real-world fine-tuning pass to close the residual sim-to-real gap. This two-stage approach reduces the number of costly real-robot demonstrations required while still adapting the policy to real-world sensor noise and dynamics. Behavior of sim-to-real transfer quality varies substantially by task contact-richness and simulator fidelity, so real-world validation remains necessary even after extensive simulated fine-tuning.

### Common Pitfalls

- **Mismatched normalization statistics**: Using pretraining-derived action normalization statistics instead of recomputing them for the target robot silently degrades performance.
- **Insufficient action chunking for high-frequency control**: Naive single-step autoregressive decoding can be too slow for dexterous, high-Hz tasks; chunked/parallel decoding is often required.
- **Overfitting to a narrow camera viewpoint**: Fine-tuning on a single fixed camera pose can make the policy brittle to minor camera recalibration or robot-cell changes.
- **Ignoring gripper-state representation differences**: Binary vs. continuous gripper encodings must match between pretraining and fine-tuning data formats.
- **Underestimating compute for full fine-tuning**: 7B+ parameter VLAs require substantial multi-GPU infrastructure for full fine-tuning; LoRA is the more accessible default for most robotics labs.

### Related Topics

- Vision-Language-Action model architectures (OpenVLA, $\pi_0$, GR00T N1, CogACT)
- Open X-Embodiment dataset and cross-embodiment pretraining
- Action tokenization schemes (discrete tokens, FAST tokenizer, continuous regression, diffusion heads)
- Domain randomization for sim-to-real transfer
- Teleoperation systems for demonstration data collection
- Reinforcement learning post-training for robot policies (offline RL, consistency policies)
- Latent action representations for cross-embodiment transfer (e.g., task-centric latent actions)
- Evaluation benchmarks for manipulation policies (LIBERO and related simulation suites)
- Quantization and efficient inference for on-robot VLA deployment
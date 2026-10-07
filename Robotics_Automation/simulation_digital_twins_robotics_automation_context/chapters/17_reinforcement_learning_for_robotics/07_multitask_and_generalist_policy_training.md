## Multi-Task and Generalist Policy Training


### Problem Formulation

Multi-task and generalist policy training targets a single parametric policy $\pi_\theta(a \mid s, z)$ that performs competently across a distribution of tasks $z \sim \mathcal{Z}$, rather than the single-task policies typical of classical locomotion or manipulation RL. The task identifier $z$ may be a discrete task ID, a language instruction embedding, a goal state, or an implicit context inferred from a few demonstration frames. The objective generalizes single-task RL to:

$$J(\theta) = \mathbb{E}_{z \sim \mathcal{Z}} \, \mathbb{E}_{\tau \sim \pi_\theta(\cdot \mid z)}\left[\sum_{t=0}^{T} \gamma^t r_t(z)\right]$$

This reframes robot learning from "train a policy per task" to "train a policy over a task distribution," with the explicit goal of positive transfer between tasks and, ideally, zero-shot or few-shot generalization to unseen tasks at deployment time.

**Key Points**

- Multi-task/generalist training is motivated by the observation that single-task RL policies do not transfer, so scaling to many real-world tasks by training separate policies does not scale economically or in engineering effort.
- The field has increasingly converged toward large-scale imitation learning (behavior cloning on diverse teleoperated data) as the primary substrate for generalist policies, with RL used for fine-tuning, refinement, or specific robustness objectives rather than as the sole training signal. [Inference/field trend — reflects the dominant published pattern in generalist robot policy work through the training data window, not a claim that RL-only approaches are obsolete.]

---

### Task Representation and Conditioning

| Conditioning Type | Mechanism | Example |
| --- | --- | --- |
| Task ID (one-hot) | Discrete embedding lookup | Fixed, closed task set (e.g., 10 known manipulation tasks) |
| Goal-conditioned | Target state/image appended to observation | "Reach this goal image/pose" |
| Language-conditioned | Instruction embedded via pretrained language encoder (e.g., CLIP text encoder, T5) | "Pick up the red block and place it in the bin" |
| Demonstration-conditioned (few-shot) | Encode a short demo trajectory into a context vector | One-shot imitation, meta-RL |

Language conditioning has become the dominant interface for generalist robot policies because natural language provides a compositional, open-vocabulary task space that scales far better than enumerated task IDs, and it allows reuse of large pretrained vision-language models as the conditioning encoder.

$$\pi_\theta(a_t \mid o_t, \ell), \quad \ell = \text{encode}(\text{"instruction text"})$$



---

### Goal-Conditioned Reinforcement Learning (GCRL)

GCRL formalizes multi-task learning as reaching arbitrary goal states $g \in \mathcal{G}$, with reward typically defined as negative distance-to-goal or a sparse indicator:

$$r_t = \mathbb{1}[\|s_t - g\| < \epsilon] \quad \text{or} \quad r_t = -\|s_t - g\|$$

**Hindsight Experience Replay (HER)** is the canonical technique for sample-efficient GCRL under sparse rewards: failed trajectories that did not reach the intended goal are relabeled in hindsight as successful trajectories toward whatever state they *did* reach, extracting learning signal from otherwise-wasted rollouts.

$$\text{Relabel: } (s_t, a_t, g, r_t) \rightarrow (s_t, a_t, g' = s_{t+k}, r_t')$$

This is particularly valuable in manipulation and navigation, where sparse task success under a fixed goal produces near-zero reward signal early in training, but relabeling against achieved states provides dense pseudo-supervision from the same data.

**Key Points**

- HER converts an otherwise catastrophically sparse-reward problem into one with substantial usable gradient signal without any additional environment interaction.
- Goal-conditioning generalizes naturally to manipulation (goal = object/end-effector pose) and navigation (goal = target location), but is less natural for locomotion gait-style tasks, which explains why GCRL is more prominent in manipulation-focused generalist work.

---

### Multi-Task RL: Shared Architecture Patterns

**1. Shared backbone, task-specific heads**

A shared perception/state encoder feeds multiple task-specific policy or value heads, allowing feature reuse while preserving task-specific specialization at the output layer.

**2. Fully shared policy with task conditioning**

A single network processes $(o_t, z)$ jointly (concatenation, FiLM conditioning, or cross-attention), with no task-specific parameters — this is the dominant pattern in transformer-based generalist policies.

**3. Mixture-of-Experts (MoE)**

A gating network routes each input to a sparse subset of expert sub-networks, allowing capacity specialization without a full per-task parameter set — increasingly used in large-scale generalist policies to scale model capacity without proportional inference cost.

```mermaid
flowchart TD
    A[Observation o_t] --> B[Shared Encoder<br/>Vision + Proprioception]
    Z[Task Conditioning z<br/>Language/Goal/ID] --> C[Conditioning Fusion<br/>FiLM / Cross-Attention]
    B --> C
    C --> D{Architecture Choice}
    D --> E[Task-Specific Heads]
    D --> F[Fully Shared Output Head]
    D --> G[Mixture-of-Experts Router]
    E --> H[Action a_t]
    F --> H
    G --> H
```

**Key Points**

- Negative transfer (performance degradation on a task due to interference from other tasks in the shared parameters) is a well-documented failure mode in multi-task RL, motivating gradient-conflict mitigation techniques (e.g., PCGrad, gradient surgery) and MoE-style capacity isolation. [Fact — negative transfer is a documented phenomenon in multi-task learning literature; the specific mitigation technique's effectiveness varies by setting.]

---

### Meta-Reinforcement Learning

Meta-RL targets rapid adaptation to new tasks from a small number of trials, rather than zero-shot generalization, by explicitly optimizing for post-adaptation performance.

**Model-Agnostic Meta-Learning (MAML)** formulates a bi-level optimization: an inner loop adapts policy parameters via a few gradient steps on a new task, and an outer loop optimizes initial parameters $\theta$ such that this inner-loop adaptation is maximally effective:

$$\theta^* = \arg\min_\theta \sum_{\mathcal{T}_i} \mathcal{L}_{\mathcal{T}_i}\left(\theta - \alpha \nabla_\theta \mathcal{L}_{\mathcal{T}_i}(\theta)\right)$$

**Context-based meta-RL** (e.g., RL², PEARL) instead encodes recent trajectory history into a latent context vector via a recurrent or attention-based encoder, conditioning the policy on this inferred context rather than performing explicit gradient adaptation:

$$z_t = f_{encoder}(\tau_{1:t}), \quad a_t \sim \pi_\theta(a_t \mid s_t, z_t)$$

**Key Points**

- MAML-style gradient-based meta-RL is computationally expensive (second-order gradients through the inner loop) and comparatively less used in large-scale robotics generalist policies than context-based approaches or, increasingly, in-context learning via large sequence models.
- Meta-RL's core assumption — a well-defined distribution of related tasks sampled during meta-training — is a significant practical constraint; generalist policies trained on broad, heterogeneous real-world data increasingly bypass explicit meta-RL formalism in favor of scale (large models, large diverse datasets) as the mechanism for generalization. [Inference — reflects an observed shift in research emphasis, not a claim that meta-RL is deprecated.]

---

### Generalist Policies via Large-Scale Imitation (Transformer/Diffusion-Based)

The dominant recent (2023–2025) paradigm for "generalist robot policies" is large transformer or diffusion architectures trained via behavior cloning on large, diverse, cross-embodiment demonstration datasets, with RL playing a secondary refinement role:

- **RT-1 / RT-2 (Google DeepMind)**: transformer policies mapping images + language instruction directly to discretized action tokens, with RT-2 co-training on web-scale vision-language data to inherit semantic generalization from a pretrained VLM backbone.
- **Open X-Embodiment / OpenVLA**: cross-embodiment datasets and models aggregating demonstrations across many robot morphologies, aiming for a single policy that transfers across hardware platforms, not just tasks.
- **Diffusion Policy / Octo**: diffusion-based action generation conditioned on observation history and task, modeling the multimodal action distribution inherent in human demonstration data more faithfully than single-mode regression (plain behavior cloning MSE loss).

**Architecture pattern (Vision-Language-Action, VLA):**

```mermaid
flowchart LR
    A[RGB Observation] --> D[Vision Encoder<br/>Pretrained ViT/CLIP]
    B[Language Instruction] --> E[Language Encoder<br/>Pretrained LLM/Text Encoder]
    D --> F[Multimodal Fusion Transformer]
    E --> F
    C[Proprioceptive State] --> F
    F --> G[Action Decoder<br/>Discretized Tokens or Diffusion Head]
    G --> H[Robot Action a_t]
```

**Key Points**

- These VLA-style generalist policies are trained predominantly with supervised imitation objectives (cross-entropy over discretized action tokens, or diffusion denoising loss), not classical RL reward maximization — RL enters primarily via subsequent fine-tuning stages (e.g., RLHF-style preference fine-tuning, or online RL fine-tuning for robustness on a narrower deployment task).
- Co-training on internet-scale vision-language data alongside robot demonstration data is reported to improve semantic generalization (e.g., recognizing novel objects/instructions never seen in robot data) — this is a documented finding from RT-2 but the magnitude of benefit is task- and dataset-dependent. [Fact with dataset-dependent magnitude — treat specific reported numbers as tied to their original benchmark.]

---

### RL Fine-Tuning of Generalist Policies

Once a generalist policy is pretrained via imitation, RL fine-tuning is used to:

1. **Improve robustness** beyond demonstration coverage (recover from states the demonstrator never visited).
2. **Optimize a task-specific metric** not directly captured in demonstration quality (e.g., speed, energy efficiency).
3. **Align with preferences** via reward-model-based fine-tuning (RLHF-style pipelines adapted to robotics), where a learned reward model scores rollouts and a policy-gradient method optimizes against it.

This typically uses PPO or offline/hybrid RL algorithms (e.g., Implicit Q-Learning, Advantage-Weighted Regression) rather than training RL from scratch, since the imitation-pretrained policy provides a strong initialization that keeps online exploration safe and sample-efficient.

---

### Offline RL for Generalist Policy Training

Because collecting new online rollouts on physical robots is expensive, **offline RL** — learning purely from a fixed, previously collected dataset without further environment interaction — is a common substrate for generalist policy training at scale:

- **Conservative Q-Learning (CQL)**: penalizes Q-values for out-of-distribution actions to avoid extrapolation error from the fixed dataset.
- **Implicit Q-Learning (IQL)**: avoids querying the Q-function on unseen actions entirely by using expectile regression, sidestepping the distributional shift problem more directly.
- **Decision Transformer**: reframes offline RL as sequence modeling, conditioning action prediction on a target return-to-go, collapsing RL into a supervised sequence-prediction objective.

$$a_t \sim \pi_\theta(a_t \mid R_{t:T}, s_{1:t}, a_{1:t-1})$$

where $R_{t:T}$ is the return-to-go, allowing the same architecture used for imitation (causal transformer) to also express reward-conditioned behavior.

**Key Points**

- Offline RL avoids the safety and cost concerns of online exploration on physical hardware, but is fundamentally limited by dataset coverage — it cannot discover behaviors far outside the support of the collected data, unlike online RL.
- Decision Transformer-style approaches blur the historical RL/imitation-learning boundary, which is part of why "generalist policy training" increasingly draws techniques from both fields rather than treating them as separate pipelines.

---

### Evaluation of Generalist Policies

- **In-distribution task success rate**: performance on tasks/objects seen during training.
- **Held-out generalization**: success rate on novel object instances, novel instructions (paraphrases), or novel task compositions.
- **Cross-embodiment transfer**: performance when deployed on a robot morphology not seen (or underrepresented) during training.
- **Compositional generalization**: success on novel combinations of previously seen skills/objects (e.g., "put the never-paired object A into container B").

**Key Points**

- Generalization evaluation is substantially harder to standardize than single-task RL benchmarks, since "novelty" must be carefully controlled (visual novelty vs. semantic novelty vs. dynamics novelty), and current published generalist-policy benchmarks vary considerably in methodology. [Inference — reflects an acknowledged measurement challenge in the field rather than a settled standard.]

---

**Next Steps**

- Vision-Language-Action (VLA) model architectures in depth: RT-2, OpenVLA, Octo comparative analysis
- Offline RL algorithms: Conservative Q-Learning, Implicit Q-Learning, Decision Transformer internals
- Hindsight Experience Replay and goal-relabeling strategies for sparse-reward manipulation/navigation
- Cross-embodiment learning and the Open X-Embodiment dataset architecture
- RLHF-style preference fine-tuning adapted to robot policy alignment
- Mixture-of-Experts architectures for scalable multi-task policy capacity
- Meta-RL algorithms: MAML, RL², PEARL comparative formulation and use cases
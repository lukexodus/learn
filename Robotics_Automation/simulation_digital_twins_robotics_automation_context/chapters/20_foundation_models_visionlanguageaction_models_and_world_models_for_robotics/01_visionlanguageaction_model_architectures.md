## Vision-Language-Action Model Architectures


### Definition and Core Architectural Premise

Vision-Language-Action (VLA) models are a class of generalist robot policies built by extending a pretrained vision-language model (VLM) backbone with an action-generation output, enabling a single network to map camera images and natural-language instructions directly to robot actions. The core architectural premise is transfer: by initializing from a VLM already pretrained on internet-scale image-text data, a VLA inherits broad semantic and visual grounding (recognizing novel objects, understanding varied instruction phrasing) that would be prohibitively expensive to learn from robot demonstration data alone, and then specializes this backbone toward action prediction via robot-specific fine-tuning.

$$\pi_\theta(a_t \mid o_t, \ell) = f_{action}\big(f_{VLM}(o_t, \ell)\big)$$

where $f_{VLM}$ is a pretrained (and typically further fine-tuned) vision-language backbone and $f_{action}$ is an action-generation head appended to or integrated with that backbone.

**Key Points**

- VLA models sit at the convergence of several threads covered elsewhere in this curriculum: multi-task/generalist policy training's language-conditioning approach, behavior cloning's supervised training objective, and diffusion policy's/other generative architectures' action-representation choices — a VLA is best understood as a specific architectural instantiation combining these elements around a large pretrained vision-language core.
- The field has diversified rapidly since RT-2 established the basic paradigm in 2023: current (2025–2026) VLA architectures span a wide range of model scales (from under 500 million to multiple billions of parameters), action-generation strategies (discrete tokenization, continuous regression, flow matching, diffusion), and target embodiments (single-arm, bimanual, humanoid, cross-embodiment).

---

### Foundational Architecture: RT-2 and Discrete Action Tokenization

**RT-2** established the foundational VLA recipe: demonstrating that web-pretrained VLMs can be fine-tuned for manipulation via tokenized actions, treating action prediction as a text-generation problem within the VLM's existing architecture.

**OpenVLA**, an influential open-source successor, follows this discretization recipe directly: each continuous action dimension is mapped to one of 256 bins spanning the 1st to 99th percentile of that action dimension's range in the training data, producing a discrete action-token vector. These action tokens overwrite the least-used tokens in the underlying language model's vocabulary, allowing the language model to emit action tokens using its ordinary next-token generation mechanism, trained with a standard cross-entropy objective computed only on the action-token positions.

**OpenVLA's specific architecture**: a 7-billion-parameter model pairing a fused visual encoder — combining SigLIP and DINOv2 features — with a Llama-2 7B language backbone, built on the Prismatic VLM framework, and trained on over 907,000 demonstrations spanning the Open X-Embodiment dataset.

```mermaid
flowchart LR
    A[RGB Image] --> B[Fused Visual Encoder<br/>SigLIP + DINOv2]
    C[Language Instruction] --> D[LLM Tokenizer]
    B --> E[Visual Tokens]
    D --> F[Instruction Tokens]
    E --> G[Llama-2 7B Backbone]
    F --> G
    G --> H[Next-Token Prediction<br/>over Action-Token Vocabulary]
    H --> I[Discretized Action Vector<br/>256 bins per dimension]
```

**Key Points**

- Discrete action tokenization's key architectural advantage is reuse: it requires no new output head or loss function beyond what the underlying language model already supports, since action prediction is reframed entirely as next-token classification — this made it the natural first approach for adapting existing VLM architectures to robot control.
- Discrete tokenization's known limitation is quantization error and, in autoregressive multi-dimensional action prediction, a tendency toward the same multimodal-averaging concerns relevant to naive behavior cloning, motivating the continuous and flow-matching alternatives described below.

---

### Continuous and Flow-Matching Action Generation: $\pi_0$ and Successors

**$\pi_0$** (Physical Intelligence) represents a distinct architectural family, employing a **flow-matching** architecture layered over a pretrained vision-language model, paired with a dedicated action-expert module rather than reusing the language model's token-prediction head directly. $\pi_0$ was trained on roughly 903 million timesteps (approximately 10,000 hours of robotic manipulation data) spanning 68 diverse tasks across 7 distinct robot configurations, and predicts continuous actions via flow matching rather than discretized tokens.

**$\pi_0$-FAST**, a variant, instead uses autoregressive decoding with DCT (Discrete Cosine Transform)-based action tokenization — a compression-based tokenization scheme distinct from OpenVLA's uniform binning — illustrating that even within the "tokenized action" family, meaningfully different tokenization strategies exist and produce different generalization and out-of-distribution behavior.

**OpenVLA-OFT**, a further evolution of the OpenVLA line, replaced discrete tokenization with continuous L1 regression, reporting substantially improved benchmark performance (97.1% success on the LIBERO benchmark) relative to the original discrete-tokenization OpenVLA, illustrating a broader trend toward continuous action representations as the field has matured.

$$a_t = a_0 + \int_0^1 v_\theta(a_\tau, \tau, o_t, \ell) \, d\tau \quad \text{(flow-matching generative process, conceptually analogous to continuous-time diffusion)}$$

**Key Points**

- Decoding strategy — diffusion/flow-matching sampling versus autoregressive token generation — has been documented to fundamentally shape a VLA's prediction behavior under distribution shift, including differing patterns of prediction collapse and overconfidence on out-of-distribution inputs, making action-representation choice a substantive architectural decision with downstream robustness implications, not merely an implementation detail. [Fact, drawn from direct comparative evaluation work — the specific magnitude and character of these differences is tied to the particular models and benchmarks compared.]
- The trend from RT-2/OpenVLA's discrete tokenization toward $\pi_0$'s flow matching and OpenVLA-OFT's continuous regression reflects the same underlying motivation covered in diffusion policy architectures: continuous, expressive action representations better capture the multimodal, high-precision action distributions manipulation tasks require, relative to discretized/binned alternatives.

---

### Scale and Efficiency Variants

The VLA landscape has diversified substantially beyond the original large-backbone (7B+ parameter) designs, driven by deployment latency and computational cost concerns:

| Model | Approximate Scale | Distinguishing Characteristic |
| --- | --- | --- |
| OpenVLA | 7B | Discrete tokenization, LLaMA-2 backbone, foundational open-source reference |
| $\pi_0$ / $\pi_{0.5}$ | Not fully disclosed; VLM-backbone-scale | Flow matching with dedicated action expert; $\pi_{0.5}$ emphasizes open-world generalization |
| SmolVLA | ~450M | Compact design targeting affordable, efficient robotics deployment |
| GR00T N1 / N1.5 | Foundation-model scale | Targets generalist humanoid robot control specifically |
| CogACT | Foundation-model scale | Emphasizes synergizing cognition (VLM reasoning) with action generation |
| X-VLA | Foundation-model scale | Soft-prompted transformer architecture explicitly designed for cross-embodiment scalability |

**Key Points**

- The emergence of sub-billion-parameter VLAs (e.g., SmolVLA) alongside multi-billion-parameter foundation-scale models reflects a genuine architectural bifurcation in the field: larger models pursue maximal generalization and semantic transfer from web-scale pretraining, while smaller models trade some generalization capacity for inference-latency and deployment-cost advantages relevant to real-time control loops. [Inference — reflects an observed diversification pattern in the current VLA literature, not a claim about which end of this trade-off is preferable for a given application.]
- A substantial and active body of recent work focuses specifically on VLA inference acceleration and compression (pruning, quantization, layer-skipping, speculative decoding) — this reflects that inference latency remains a genuine practical constraint for deploying large VLM-backbone-based architectures within real-time robot control loops, distinct from the training-time considerations that dominated earlier VLA research emphasis.

---

### Humanoid-Specific and Cross-Embodiment Architectures

**GR00T N1/N1.5** (NVIDIA) targets generalist humanoid robot control specifically, reflecting the broader field's extension of VLA architectures beyond the single-arm tabletop manipulation setting that dominated early RT-2/OpenVLA-era work.

**X-VLA** uses a soft-prompted transformer architecture explicitly designed to scale across different robot embodiments within a single model, addressing the practical challenge that different robots have different action spaces, degrees of freedom, and sensor configurations — a soft-prompting or embodiment-conditioning mechanism allows a shared backbone to adapt its action output structure per-embodiment without requiring entirely separate models.

**Key Points**

- Cross-embodiment architectures directly extend the multi-task/generalist policy training principle of shared-backbone-with-conditioning (covered earlier in this curriculum) to the embodiment dimension specifically, treating "which robot" as an additional conditioning signal analogous to task or goal conditioning.
- Humanoid-targeted VLAs (GR00T) must additionally contend with substantially higher-dimensional action spaces (20–40+ DoF) and the whole-body coordination challenges specific to bipedal humanoid control, layering the humanoid-specific challenges covered in locomotion policy training on top of the standard VLA architecture design space.

---

### World-Model-Integrated and Reasoning-Augmented Variants

Recent architectural directions integrate VLA models more tightly with explicit world-modeling or reasoning components:

- **WorldVLA**: an autoregressive action world model approach, integrating action prediction with an explicit learned world model that predicts future observations, rather than treating action generation and world dynamics prediction as fully separate concerns.
- **Chain-of-thought and latent reasoning variants** (e.g., approaches incorporating latent spatio-temporal chain-of-thought): extend the VLA's language-model heritage by having the model produce intermediate reasoning steps (explicit or latent) before committing to an action, aiming to leverage the backbone's language-reasoning capability more directly in the action-decision process rather than treating it purely as a feature extractor.
- **Joint visuomotor prediction approaches** (e.g., FutureVLA-style architectures): jointly predict future visual observations alongside actions, using the future-prediction objective as an auxiliary training signal intended to improve the quality of the learned visual representations feeding action generation.

**Key Points**

- These reasoning-augmented and world-model-integrated variants represent an active and rapidly evolving research direction as of the current training window; specific architectures, naming, and reported benefits should be treated as reflecting a fast-moving subfield rather than settled, stable terminology, and should be verified against current sources for any specific deployment decision. [Unverified/recent-tech caveat — this specific subarea is evolving quickly and terminology/architecture choices are not yet fully stabilized.]

---

### Training Objectives and Fine-Tuning Considerations

**Pretraining/base training**: VLA backbones are typically initialized from web-pretrained VLM weights, then trained (or continually pretrained) on large, diverse robot demonstration datasets (e.g., Open X-Embodiment) via a supervised imitation objective — cross-entropy for discrete tokenization, L1/L2 regression or flow-matching loss for continuous action heads.

**Fine-tuning for downstream deployment**: rather than training a VLA from scratch for each new task or robot, the dominant pattern fine-tunes a pretrained VLA backbone on a smaller, task/robot-specific demonstration set. Recent work has specifically investigated fine-tuning efficiency, finding that meaningful task adaptation can be achieved by fine-tuning substantially fewer layers than the full backbone, reducing the computational cost of adapting a large pretrained VLA to a new deployment scenario.

**RL fine-tuning of VLAs**: building on the imitation-pretrained VLA, several RL-based fine-tuning approaches have been explored — including preference-based alignment (DPO-style), group-relative policy optimization (GRPO), and standard actor-critic PPO with GAE — as ways to further improve VLA robustness or task-specific performance beyond what supervised fine-tuning on demonstrations alone achieves, directly extending the RL-fine-tuning-of-generalist-policies pattern covered in multi-task and generalist policy training.

**Key Points**

- The finding that fewer layers require fine-tuning than might be assumed has direct practical significance for deployment cost: it suggests VLA adaptation to new tasks/robots can be substantially cheaper computationally than full-backbone fine-tuning would imply, though the specific number of layers and generalizability of this finding across different VLA architectures should be treated as an active empirical question rather than a fixed rule. [Fact with architecture-dependent specifics — drawn from direct comparative fine-tuning research, though generalization across all VLA families is not established.]
- A separate line of work has found that a VLA's performance on general VLM benchmarks (visual question answering, language understanding) does not reliably predict its downstream robot task success, indicating that language understanding and visuomotor control competence are, to a meaningful degree, decoupled capabilities within these architectures — a finding with direct implications for how VLA architectures should be evaluated (task success on manipulation benchmarks, not solely inherited VLM benchmark scores). [Fact, drawn from direct comparative evaluation work.]

---

### Comparison Summary

| Architecture Family | Action Representation | Backbone Approach | Representative Models |
| --- | --- | --- | --- |
| Discrete tokenization | Uniformly binned action tokens, autoregressive | Reuses LLM token-generation mechanism directly | RT-2, OpenVLA |
| Compressed/transform-based tokenization | DCT-compressed action tokens, autoregressive | LLM token-generation with alternative tokenization | $\pi_0$-FAST |
| Continuous regression | Direct continuous action regression (e.g., L1 loss) | Dedicated regression head appended to backbone | OpenVLA-OFT |
| Flow matching / diffusion | Iterative generative process over continuous actions | Dedicated action-expert module alongside VLM backbone | $\pi_0$, $\pi_{0.5}$, RDT-1B, Dita |
| Compact/efficient | Varies (often continuous) | Smaller backbone prioritizing inference speed | SmolVLA, Nora |
| Cross-embodiment/humanoid | Varies, embodiment-conditioned | Shared backbone with embodiment-specific conditioning | X-VLA, GR00T N1/N1.5 |

**Key Points**

- No single architecture family is universally dominant across all reported benchmarks and deployment contexts; the appropriate choice depends on the specific trade-off priorities (inference latency, action precision/multimodality, cross-embodiment generalization, available compute) relevant to a given deployment, consistent with the broader pattern of benchmark- and task-dependent architecture comparison established for action-generation architectures generally.
- Given the pace of publication in this specific subfield (multiple new named architectures appearing within short intervals as of the current training window), any specific architecture comparison should be treated as a snapshot of a fast-evolving landscape rather than a stable, final taxonomy — current documentation and benchmark leaderboards should be consulted for the most up-to-date comparative standing of specific named models.

---

**Next Steps**

- Diffusion Policy and action-generation architectures as the technical foundation for flow-matching/diffusion-based VLA action heads
- Multi-task and generalist policy training: language-conditioning and shared-backbone architecture patterns underlying VLA design
- Open X-Embodiment and cross-embodiment dataset design, as the training data foundation for models like X-VLA and OpenVLA
- RL fine-tuning approaches for VLA models: DPO, GRPO, and PPO-based post-training methodologies
- World models for robotics and their integration with VLA architectures (WorldVLA and joint visuomotor prediction approaches)
- Evaluation and benchmarking of learned policies, applied specifically to VLA generalization and out-of-distribution robustness claims
- VLA inference acceleration techniques: pruning, quantization, and speculative decoding for real-time deployment
## Open-Source VLA Models


### Overview

Open-source vision-language-action (VLA) models provide publicly available pretrained weights and, typically, associated training and fine-tuning code, allowing researchers and practitioners to build on established robot foundation models rather than training from scratch (refer to Foundation Models Across Robot Embodiments for the broader foundation model paradigm these systems instantiate). OpenVLA and Octo are the two most-cited open-weight vision-language-action models released in 2024, and both trained on the Open X-Embodiment dataset, establishing an early standard that subsequent open-source models such as SmolVLA and various LeRobot-integrated policies have built upon or offered alternatives to. As of 2026, the ecosystem has matured to the point that structured evaluation infrastructure exists specifically to compare these models: one community evaluation harness aggregates results across 2,456 models and 18 benchmarks, drawn from over 2,000 papers, reflecting substantial growth in the number of open and openly-evaluated VLA systems since the original OpenVLA and Octo releases.

### OpenVLA

#### Architecture

OpenVLA is fundamentally a Llama-2 7B language model that has been taught to emit action tokens, built on top of Prismatic VLMs, with images encoded by a fused DINOv2 and SigLIP visual stack and projected into the LLM's token stream. This architecture directly extends a pretrained large language model's token-prediction mechanism to robot control, representing continuous robot actions as discretized tokens predicted autoregressively in the same manner the underlying language model predicts text tokens.

#### Training Data and Access

OpenVLA was trained on the Open X-Embodiment dataset (refer to Demonstration Learning Across Robot Embodiments for details on this large-scale cross-embodiment dataset). The project provides a lightweight interface leveraging Hugging Face `transformers` AutoClasses for loading and running pretrained checkpoints with minimal dependencies, along with documented paths for LoRA-based fine-tuning, full fine-tuning, and training VLA models from scratch.

**Key Points**

- OpenVLA models are trained specifically to generate actions rather than language; attempting to generate free-form language output from a standard OpenVLA checkpoint is not supported, since training was restricted to action-token generation despite the underlying Llama-2 backbone's original language modeling capability.
- An Optimized Fine-Tuning (OFT) recipe was subsequently released for OpenVLA, intended to produce faster and more successful fine-tuned policies compared to the original fine-tuning approach, reflecting ongoing refinement of best practices for adapting the base model to new tasks after the initial release.

### Octo

#### Architecture and Design Philosophy

Octo is described as an open-source generalist robot policy, implemented as a transformer-based diffusion policy trained from scratch on a large corpus of Open X-Embodiment trajectories (on the order of 800,000 trajectories in representative training configurations), rather than being built on top of a pretrained large language model backbone as OpenVLA is. Octo is available in multiple parameter-count configurations (commonly cited on the order of tens of millions of parameters, substantially smaller than OpenVLA's 7-billion-parameter scale), positioning it as a comparatively lightweight and fast alternative.

#### Comparative Positioning

**Key Points**

- Octo's substantially smaller parameter count relative to OpenVLA generally translates to faster fine-tuning and lower inference compute requirements, at a tradeoff frequently characterized as reduced language-grounding capability compared to OpenVLA's large language-model-derived backbone. [Inference: this specific capability tradeoff characterization reflects a commonly repeated comparison in secondary sources rather than a claim independently verified here against primary benchmark data.]
- Reported practical fine-tuning time differs substantially between the two: representative guidance cites Octo fine-tuning on the order of 30 minutes on a single GPU, compared to OpenVLA fine-tuning requiring several hours across multiple GPUs (or a reduced timeframe on one to two GPUs using LoRA), illustrating the practical compute-cost gap between the two architectures. [Unverified: these specific timing figures are drawn from secondary comparison sources and represent one team's reported configuration rather than a universally reproducible benchmark.]

### SmolVLA

#### Architecture

SmolVLA is a vision-language-action model for affordable and efficient robotics, using SmolVLM — a compact vision-language model based on Idefics-3 — as its backbone, combined with a chunked action prediction head. This design explicitly targets a substantially smaller model footprint than OpenVLA while retaining a vision-language-model-derived architecture, in contrast to Octo's from-scratch diffusion transformer approach.

#### Training Data and LeRobot Integration

SmolVLA is trained on a curated subset of Open X-Embodiment plus LeRobot community datasets, and is tightly integrated with the Hugging Face LeRobot framework, using LeRobot's native Parquet-plus-video dataset format on the Hugging Face Hub. On the LIBERO simulation benchmark, SmolVLA has been reported to achieve success rates in the 82-90% range, within roughly 5% of OpenVLA's reported performance despite having on the order of 16 times fewer parameters, illustrating a favorable performance-per-parameter tradeoff relative to the larger model on this specific benchmark. [Unverified: this specific benchmark comparison figure is reported in secondary comparison sources; independent reproduction and the exact evaluation protocol used should be checked against primary sources before treating it as a settled performance ranking.]

**Key Points**

- Community-reported evaluation issues have surfaced for SmolVLA, including a documented GitHub issue describing difficulty reproducing published LIBERO evaluation results using official checkpoints — explicitly noted by its reporters as documenting evaluation sensitivity rather than constituting a peer-reviewed result, illustrating that reported benchmark figures for actively developed open-source models can be sensitive to evaluation configuration and may not always reproduce exactly across setups. [Unverified: this specific reproducibility concern reflects a community-reported issue rather than an independently confirmed systematic finding.]
- Deployment characteristics of SmolVLA, including how inference latency and closed-loop task success interact across different runtime backends (e.g., PyTorch versus ONNX export), have been the subject of dedicated analysis, reflecting practical attention to real-time deployment performance beyond simulated benchmark success rate alone.

### The LeRobot Ecosystem

#### Role as a Unifying Framework

Hugging Face's LeRobot functions as an open framework for end-to-end imitation learning and reinforcement learning policy training, covering datasets, training, and deployment, built on PyTorch and the Hugging Face Hub. LeRobot serves as a native integration point for several policies — including ACT (refer to Action Chunking Transformer Policies) and SmolVLA — and, more broadly, as a bridge serving other pretrained policy checkpoints (such as $\pi_0$, $\pi_{0.5}$, GR00T variants, and X-VLA) through a single unified serving configuration in evaluation tooling built on top of it.

```mermaid
flowchart TD
    A["LeRobot framework"] --> B["Native policies: ACT, SmolVLA"]
    A --> C["Dataset format: Parquet + video, Hugging Face Hub"]
    A --> D["Bridge to external checkpoints"]
    D --> E["π0 / π0.5"]
    D --> F["GR00T N1.x"]
    D --> G["X-VLA, MolmoAct2, others"]
```

#### Ecosystem Growth and Evaluation Infrastructure

The scale of the open VLA ecosystem has driven dedicated evaluation infrastructure: community evaluation harnesses now maintain leaderboards spanning thousands of model checkpoints across many benchmarks (LIBERO, CALVIN, SimplerEnv, ManiSkill, and others), specifically addressing the practical problem that each benchmark has its own dependencies, observation format, and evaluation protocol, which previously made fair cross-model comparison difficult without standardized tooling.

### Open X-Embodiment Family Models

#### RT-X and Related Models

Models trained directly as part of or building on the original Open X-Embodiment collaboration's RT-X model release represent an earlier generation of open cross-embodiment VLA models, serving as a reference point against which subsequent models such as OpenVLA and Octo are frequently compared, given their shared reliance on the same underlying Open X-Embodiment dataset foundation discussed in Demonstration Learning Across Robot Embodiments.

### Comparative Summary of Major Open-Source VLA Models

| Model | Backbone Approach | Approx. Scale | Native Data Format | Primary Strength |
| --- | --- | --- | --- | --- |
| OpenVLA | Llama-2 7B + DINOv2/SigLIP vision | ~7B parameters | RLDS | Strong language grounding, broad capability |
| Octo | Transformer diffusion policy (from scratch) | ~27M-93M parameters | HDF5 (also RLDS-compatible) | Fast fine-tuning, lightweight, quick iteration |
| SmolVLA | SmolVLM (Idefics-3-based) + chunked action head | ~450M parameters | LeRobot (Parquet + video) | Affordable, efficient, native LeRobot integration |
| ACT (via LeRobot) | CVAE + transformer (not a VLA per se) | Task-specific, small | LeRobot / HDF5 | Precise, fine-grained single-task imitation |

**Key Points**

- There is no universal best VLA; model choice depends on practical constraints including available compute, desired language-grounding capability, dataset format compatibility, and whether the deployment target benefits more from a large, broadly capable backbone or a smaller, faster-to-iterate model.
- A commonly cited practical pattern in 2026 guidance combines a foundation VLA as the language-to-task front end with a narrower, more precise imitation learning policy as the action head — for example, OpenVLA paired with Diffusion Policy, or Octo paired with ACT — rather than relying on a single monolithic model to handle both broad task understanding and fine-grained precise execution. [Inference: this combination pattern reflects commonly repeated practical guidance in secondary sources rather than a claim independently verified against a specific controlled study here.]

### Practical Fine-Tuning Workflow

#### General Decision Process

Representative practical guidance for adopting an open-source VLA suggests choosing a base model according to priorities (e.g., Octo for speed, OpenVLA for capability, SmolVLA for native LeRobot integration), collecting on the order of 50 to 200 demonstrations of the target task on the specific target robot platform (connecting directly to Teleoperation-Based Demonstration Collection), converting collected data to the chosen model's expected format, fine-tuning, and evaluating via a batch of held-out evaluation episodes with failure mode analysis.

```mermaid
flowchart TD
    A["Choose base model by priority: speed, capability, or ecosystem fit"] --> B["Collect 50-200 target-task demonstrations"]
    B --> C["Convert to model's expected data format"]
    C --> D["Fine-tune on target hardware"]
    D --> E["Evaluate: ~50 episodes, measure success rate"]
    E --> F["Analyze failure modes, iterate"]
```

#### Data Format Considerations

**Key Points**

- Different open-source models expect different native data formats: RLDS is generally required for OpenVLA-style pretraining-compatible data, HDF5 is standard for ACT and Diffusion Policy and direct Octo consumption, and the LeRobot format (Parquet plus video files hosted on the Hugging Face Hub) is native for SmolVLA and increasingly used as a general interchange format across the LeRobot-integrated ecosystem.
- Action representation choices also vary by model: some models (such as Octo and $\pi_0$) can consume end-effector-space actions directly, while gripper state is commonly represented either as a binary open/closed signal or as a continuous gripper position value, and matching the fine-tuning dataset's action representation to what the base model expects is a necessary practical step.
- Language instruction diversity during fine-tuning data collection — varying phrasing across episodes describing the same underlying task rather than using one fixed instruction string — is commonly recommended practice to improve the fine-tuned policy's language generalization, rather than overfitting to one exact instruction phrasing.

### Application to Robotics

#### When an Open-Source VLA Is (and Is Not) the Right Choice

**Key Points**

- Open-source VLAs are generally best suited to tasks requiring some degree of language-conditioned generalization or multi-task capability; for a narrowly scoped, single fixed task where language conditioning provides little benefit, dedicated imitation learning architectures such as ACT or Diffusion Policy (refer to Action Chunking Transformer Policies and Diffusion Policies for Manipulation) are commonly recommended instead, avoiding the added complexity and compute cost of a full VLA backbone when it is not needed for the task at hand.
- Training a VLA-scale model entirely from scratch (rather than fine-tuning an existing open checkpoint) requires substantially more data and compute than fine-tuning — representative guidance cites on the order of 100,000+ demonstrations and hundreds to over a thousand GPU-hours depending on model scale — reinforcing that fine-tuning an existing open-source checkpoint is the practical default for most teams rather than training from scratch.

#### Licensing and Access Considerations

**Key Points**

- Open-weight availability, license terms, and the degree of accompanying open training code vary across models and should be checked directly against each project's own repository and documentation before adoption, since terms can differ meaningfully between projects and may change over time as projects evolve.
- Some prominent VLA models referenced for comparison (such as certain $\pi_0$ variants) are closed-source, with commercial access available only through partnership arrangements rather than open weights, distinguishing them from the fully open-weight models discussed in this section.

### Worked Example: Simplified Fine-Tuning Configuration Pattern (Pseudocode)

```python
# Illustrative fine-tuning configuration selection based on target constraints
def select_and_configure_vla(compute_budget_gpu_hours, need_language_grounding, ecosystem):
    if ecosystem == "lerobot" and compute_budget_gpu_hours < 5:
        return {"model": "SmolVLA", "finetune_method": "full", "expected_hours": "1-2 (1 GPU)"}
    elif compute_budget_gpu_hours < 2:
        return {"model": "Octo", "finetune_method": "full", "expected_hours": "~0.5 (1 GPU)"}
    elif need_language_grounding:
        return {"model": "OpenVLA", "finetune_method": "LoRA", "expected_hours": "several (1-2 GPUs)"}
    else:
        return {"model": "OpenVLA", "finetune_method": "full", "expected_hours": "4-8 (8 GPUs)"}
```

**Key Points**

- This illustrative selection logic reflects commonly cited practical tradeoffs (compute budget, ecosystem fit, language-grounding need) drawn from secondary comparison guidance rather than a formal, benchmarked decision procedure; actual model selection should weigh task-specific requirements and should be validated against each project's current documentation.
- Reported fine-tuning time figures for any specific model checkpoint and hardware configuration should be verified against current official documentation, since compute requirements and recommended recipes (such as OpenVLA's OFT update) continue to evolve as these open-source projects are actively maintained.

### Limitations

- **Benchmark and reproducibility variability**: as illustrated by the documented SmolVLA LIBERO reproduction issue, reported benchmark figures for actively developed open-source models can be sensitive to evaluation configuration, checkpoint version, and evaluation protocol, and independent verification is advisable before treating a single reported figure as definitive.
- **Fragmented evaluation protocols**: differing benchmarks (LIBERO, CALVIN, SimplerEnv, ManiSkill) have historically used different dependencies, observation formats, and evaluation protocols, complicating direct cross-model comparison without standardized evaluation tooling.
- **No single universally superior model**: as reflected in practical guidance, model choice depends on the specific deployment context (compute budget, language-grounding needs, ecosystem integration), and claims of a single "best" open-source VLA should be treated as context-dependent rather than absolute.
- **Rapid ecosystem evolution**: given the pace of new model releases and evaluation infrastructure growth evident in this space, specific model rankings, benchmark scores, and recommended practices are likely to continue evolving, and current documentation and leaderboards should be consulted for up-to-date comparisons rather than relying solely on a fixed snapshot. [Inference: this general expectation of continued rapid change reflects the observed pace of activity in this area rather than a specific forecast.]

### Related Topics

- Foundation models across robot embodiments and the broader generalist pretraining paradigm
- Dual-system VLA architecture principles for reasoning/control decoupling
- Demonstration learning across robot embodiments and the Open X-Embodiment dataset
- Action chunking transformer policies and diffusion policies as narrower alternatives or complementary action heads
- Teleoperation-based demonstration collection for VLA fine-tuning datasets
- LIBERO, CALVIN, SimplerEnv, and ManiSkill as standard VLA evaluation benchmarks
- Action tokenization schemes for autoregressive VLA action generation
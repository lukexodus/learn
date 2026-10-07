## Internet Scale Co-Training Approaches


### Conceptual Foundation

Internet-scale co-training is the practice of jointly training a robot control policy on two structurally different data sources within a single optimization loop: (1) large corpora of internet-derived vision-language data (image-text pairs, visual question answering, captioning datasets) and (2) comparatively scarce robot teleoperation trajectories (observation-action sequences collected on physical hardware). The technique underlies the Vision-Language-Action (VLA) model family, most notably RT-2, RT-2-X, and OpenVLA.

The motivating problem is a severe data asymmetry. The entire Open X-Embodiment dataset — over 1M trajectories across 22 robot platforms from 21 institutions — is roughly 1,673 times smaller than Common Crawl, the text corpus used to train large language models. Robot action data is expensive to collect (it requires physical hardware, human teleoperators, and real time), while internet vision-language data is abundant. Co-training is the mechanism by which a policy can inherit the semantic and visual generalization of an internet-pretrained backbone while still learning the low-level motor mapping that only robot demonstrations can supply. [Medium](https://medium.com/@datajournal/training-openvla-at-scale-34515ebb4314)

### The Action-as-Language Formulation

The technical trick that makes co-training tractable is representing robot actions as text tokens so that both data types share one output space and one loss function.

- **Action tokenization**: A continuous robot action — typically a 7-DoF vector of end-effector pose deltas $(x, y, z, \text{roll}, \text{pitch}, \text{yaw}, \text{gripper})$ — is discretized into a fixed number of bins per dimension (commonly 256).
- **Vocabulary overloading**: Each discrete bin is mapped onto an existing (rarely used) token ID in the language model's vocabulary, so the model literally emits action tokens as if they were words.
- **Unified objective**: Both models use a standard categorical cross-entropy objective over their output space (discrete buckets for RT-1 and all possible language tokens for RT-2). [arxiv](https://arxiv.org/pdf/2310.08864)

Because actions and language now live in the same token space, a single autoregressive decoder — with no architectural modification — can be trained on batches that interleave VQA examples, image-captioning examples, and robot-trajectory examples. This approach mitigates the need to modify the original architecture of the foundation models, while leveraging the foundation VLM as a backbone and co-training on both vision-language and robot action data. [arxiv](https://arxiv.org/pdf/2507.01925)

### Why Co-Training Is Necessary: Catastrophic Forgetting

Fine-tuning a pretrained VLM exclusively on narrow robot trajectory data destroys the general capabilities of the backbone.

A critical and often overlooked phenomenon of many VLAs is catastrophic forgetting, where the rich, general-purpose knowledge of the base VLM is lost during fine-tuning on narrow robotics data. By compromising the visual and semantic understanding of the base VLM, existing VLAs often fail to generalize when prompted with scenarios outside the scope of their robot fine-tuning data. [arxiv](https://arxiv.org/pdf/2509.22195)

This is not a mild degradation. In an empirical study on Qwen-family VLM backbones, standard VLA training exclusively on robotic trajectory data led to a complete collapse of general visual understanding — the POPE benchmark score dropped from 88.87% to near-zero (0.04%). [arxiv](https://arxiv.org/pdf/2601.14133)

Co-training is the standard countermeasure. The most common effective strategy has been large-scale co-training, which involves mixing robot teleoperation data with large, non-robotic datasets such as VQA and image captioning. Co-training effectively regularizes the VLA fine-tuning process, whereby the VLM is continuously trained on data drawn from its pretraining distribution to preserve general reasoning and visual understanding. [arxiv](https://arxiv.org/pdf/2509.22195)

**[Inference]** Because the forgetting is measured at the level of held-out perception benchmarks (e.g., POPE) rather than downstream manipulation success directly, the practical severity for a specific deployed task may vary depending on how far that task's visual distribution lies from the pretraining distribution.

### Mixture Ratio: The Central Hyperparameter

Co-training does not eliminate the distribution-shift problem between web data and robot data — it manages it via a mixing ratio.

Co-training does not fundamentally resolve the underlying distribution shift problem between the VLM's pretraining corpus and the VLA's robotic fine-tuning data. Instead, it attempts to mitigate the effects of this mismatch by introducing an additional hyperparameter: the mixture ratio of robotics and web data. This ratio is non-trivial to tune, requiring numerous training runs and real-world evaluations to find an effective setting for both VQA performance and dexterous robotic control. The difficulty of this search is compounded by the substantial computational cost of training even a single VLA, often billions of parameters, making a thorough hyperparameter sweep impractical in many settings. [arxiv](https://arxiv.org/pdf/2509.22195)

Published systems have converged on similar heuristics rather than a rigorously derived optimum:

| System | Backbone | Mixture ratio (web : robot) | Notes |
| --- | --- | --- | --- |
| RT-2 / RT-2-X | PaLI-X (55B), PaLM-E | Approximately one to one split of the original VLM data and the robotics data mixture | Co-fine-tuning, not co-training from scratch |
| Recent Qwen-based VLAs | Qwen2.5-VL / Qwen3-VL | 1:1 ratio of general visual-QA data to robotic data during fine-tuning | Explicitly aimed at preserving conversational visual capability |
| OpenVLA | Prismatic (Llama-2 + DINOv2 + SigLIP) | Data reweighting rather than a fixed global ratio | To balance task- and embodiment-specific distributions, data reweighting inspired by the Octo policy is implemented |

**[Inference]** The recurrence of a 1:1 split across independent systems suggests it functions as a reasonable, empirically robust default rather than a value derived from first principles — teams appear to anchor near parity and adjust from there rather than sweeping broadly.

### Reference Architecture

```mermaid
flowchart TB
    subgraph WebData["Internet-Scale Vision-Language Data"]
        A1[Image-Text Pairs]
        A2[Visual Question Answering]
        A3[Captioning Datasets]
    end

    subgraph RobotData["Robot Trajectory Data"]
        B1[Open X-Embodiment: 22+ embodiments]
        B2[Teleoperated demonstrations]
        B3[observation, language_instruction, action tuples]
    end

    A1 --> C[Batch Sampler / Mixture Ratio Controller]
    A2 --> C
    A3 --> C
    B1 --> D[Action Tokenizer: continuous action to discrete bins to vocab tokens]
    B2 --> D
    B3 --> D
    D --> C

    C --> E[Pretrained VLM Backbone: e.g. PaLI-X, PaLM-E, Llama-2 + DINOv2/SigLIP]
    E --> F[Autoregressive Next-Token Prediction: Cross-Entropy Loss]
    F --> G{Output token type}
    G -->|Language tokens| H[Text response / VQA answer]
    G -->|Action tokens| I[Detokenize to continuous action]
    I --> J[Robot Controller: 3-10 Hz]
```

### Reference Implementation: Dataset Registration and Mixture Config (OpenVLA-style)

```python
# In prismatic/vla/datasets/rlds/oxe/configs.py
# Registering a custom robot dataset alongside Open X-Embodiment sources
OXE_DATASET_CONFIGS = {
    "your_custom_dataset": {
        "image_obs_keys": {"primary": "image"},
        "action_space": "continuous",
        "action_encoding": "eef_pos_delta",  # e.g. dx, dy, dz, droll, dpitch, dyaw, gripper
    }
}

# Mixture weights combine custom data with existing OXE datasets
# to prevent catastrophic forgetting of prior embodiments/skills
OXE_MIXTURE_WEIGHTS = {
    "your_custom_dataset": 0.15,
    "bridge_data_v2": 0.20,
    "fractal20220817_data": 0.20,   # RT-1 Google robot data
    "taco_play": 0.10,
    "language_table": 0.10,
    # remaining weight distributed across other OXE constituents
}
```

Combining custom data with existing Open X-Embodiment datasets in a mixture configuration is the standard mechanism used to prevent catastrophic forgetting when adding new robot data to a co-trained policy. [Medium](https://medium.com/@datajournal/training-openvla-at-scale-34515ebb4314)

### Action Token Discretization (Illustrative)

$$\text{bin}(a_i) = \left\lfloor \frac{a_i - a_{\min}}{a_{\max} - a_{\min}} \times (N_{\text{bins}} - 1) \right\rfloor, \quad N_{\text{bins}} = 256$$

Each of the 7 action dimensions $a_i$ is discretized independently into one of $N_{\text{bins}}$ tokens, and these are appended to the vocabulary the language model already predicts over via `argmax` at each decoding step.

### Empirical Effects of Co-Training

Co-training on a robotics data mixture has been shown to improve raw manipulation success rate, not merely retain unrelated VQA capability.

RT-1-X mean success rate is 50% higher than that of either the Original Method or RT-1. RT-1 and RT-1-X have the same network architecture, so the performance increase can be attributed to co-training on the robotics data mixture. [arxiv](https://arxiv.org/pdf/2310.08864)

At larger scale, cross-embodiment co-training with a web-pretrained VLM backbone yields further gains: RT-2-X builds on a VLM backbone by representing actions as another language and training action text tokens together with vision-language data, and is evaluated on out-of-distribution skills to assess transfer between embodiments. OpenVLA reports outperforming the much larger closed RT-2-X by a wide margin on aggregate manipulation benchmarks, attributed largely to curated, broader OXE data coverage combined with reweighted co-training rather than architectural novelty. **[Unverified]** Exact head-to-head success-rate deltas are benchmark- and task-suite-dependent and should be checked against the specific evaluation protocol before being cited as a general performance claim. [ResearchGate](https://www.researchgate.net/publication/382982173_Open_X-Embodiment_Robotic_Learning_Datasets_and_RT-X_Models)

### Downstream Emergent Capabilities

Because the backbone retains web-scale semantic knowledge, co-trained VLAs exhibit behaviors never explicitly demonstrated in robot data:

Co-fine-tuning enables emergent capabilities including significantly improved generalization to novel objects, the ability to interpret commands not present in the robot training data, such as placing an object onto a particular number or icon, and the ability to perform rudimentary reasoning in response to user commands, such as picking up the smallest or largest object. Incorporating chain-of-thought reasoning further allows multi-stage semantic reasoning, such as figuring out which object to use as an improvised hammer, or which type of drink suits someone who is tired. [Robotics-transformer2](https://robotics-transformer2.github.io/)[Hugging Face](https://huggingface.co/papers/2307.15818)

### Known Failure Modes and Mitigations

Even with co-training, forgetting is not fully eliminated — it is shifted from catastrophic to partial, and it concentrates in specific subsystems.

- **Vision-backbone degradation**: Catastrophic forgetting in vision backbones during fine-tuning can limit out-of-distribution performance. OpenVLA's DINO-v2 vision encoder performs poorly on tasks it should handle correctly due to catastrophic forgetting during OpenVLA training. [Emergent Mind](https://www.emergentmind.com/topics/openvla)[arXiv](https://arxiv.org/pdf/2409.15250)
- **Reversal strategies**: Gradual backbone reversal (ReVLA) restores robust visual representation, improving out-of-distribution manipulation metrics by 77% on grasp and 66% on lift tasks. ReVLA's method reverts the vision foundation model back toward its original pretrained state, after first quantifying where catastrophic forgetting is present in the backbone. [Emergent Mind](https://www.emergentmind.com/topics/openvla)[arXiv](https://arxiv.org/pdf/2409.15250)
- **Mixture-ratio brittleness**: as noted above, the ratio must be searched per model/backbone combination, and the search is expensive because it requires full training runs plus physical robot evaluation.

### Architectural Variants for Co-Training

| Approach | Core Idea | Representative System |
| --- | --- | --- |
| **Single-tower co-fine-tuning** | One shared transformer; action tokens folded into existing vocabulary | RT-2, RT-2-X |
| **Weighted RLDS mixture sampling** | Sampler draws from independently weighted embodiment/task datasets each step | OpenVLA, Octo |
| **Asymmetric Mixture-of-Transformers** | Separate expert pathways for "language/VQA" vs. "action" processing sharing a backbone, reducing interference | TwinBrainVLA |
| **Post-hoc backbone reversal** | Train normally, then selectively revert vision-encoder weights toward pretrained values | ReVLA |

**[Speculation]** Mixture-of-Experts-style architectural separation (as opposed to purely data-level mixing) is likely to see continued research interest, since it directly targets gradient interference between the two data regimes rather than relying solely on ratio-tuning to prevent it — though as of current published work this remains an active rather than settled area.

### Practical Design Checklist

1. Curate robot trajectory data with explicit filtering of degenerate transitions (e.g., all-zero actions), stratified sampling across embodiments, and episode-level quality control.
2. Select or construct a discretization scheme for the action space (bin count, per-dimension normalization bounds).
3. Choose an initial mixture ratio (1:1 web:robot is a documented, reproducible starting point) and treat it as a hyperparameter requiring physical evaluation, not just held-out loss.
4. Monitor both axes of performance during training: task success rate on real/simulated robot rollouts *and* a general VQA/perception benchmark (e.g., POPE) to detect forgetting early.
5. If forgetting is detected in the vision backbone specifically, consider post-hoc reversal techniques (ReVLA-style) rather than only adjusting the mixture ratio.
6. For fine-tuning to new tasks after pretraining, note that fine-tuning with just 10 to 150 demonstrations can achieve strong performance on new tasks, and parameter-efficient methods like LoRA fine-tuning only 1.4% of parameters can match full fine-tuning results. [Medium](https://medium.com/@datajournal/training-openvla-at-scale-34515ebb4314)

**Related Topics / Next Steps:**

- Action tokenization schemes and discretization bin design
- Open X-Embodiment dataset structure and RLDS data format
- OpenVLA architecture: Prismatic VLM, DINOv2 + SigLIP dual vision encoders
- Chain-of-thought reasoning in VLA inference
- Parameter-efficient fine-tuning (LoRA) for robot policy adaptation
- Catastrophic forgetting mitigation: ReVLA and gradual backbone reversal
- Cross-embodiment generalization and RT-2-X transfer evaluation
- Mixture-of-Experts architectures for multi-modal VLA training (e.g., TwinBrainVLA)
## Foundation Models for Robot Perception and Planning


### Scope and Motivation

A foundation model is a large model pretrained on broad, internet-scale or multi-robot data that can be adapted to many downstream tasks with prompting, light fine-tuning, or adapter heads. In robotics, foundation models enter the Autonomous Mobile Robot (AMR) stack in three ways:

- **Perception**: open-vocabulary detection, segmentation, depth, and scene understanding that recognize objects never seen in a robot-specific training set.
- **Planning and reasoning**: language models and vision-language models (VLMs) that decompose instructions, ground them in the scene, and sequence skills.
- **Action and navigation**: Vision-Language-Action (VLA) models and navigation foundation models that map observations and instructions directly to actions or trajectories.

Why this matters for AMRs:

- Classical perception needs a labeled dataset per object class, site, and sensor. Open-vocabulary models reduce that cost, since a new pallet type or sign can be named instead of relabeled.
- Natural-language interfaces let operators specify goals ("bring the blue tote to the charging bay near door 3") without route editing.
- Generalist policies promise cross-embodiment and cross-task transfer, which is the main scaling limit of per-task learned controllers.

The central engineering tension is that these models are **statistically powerful but not formally verifiable, slow relative to control loops, and capable of confident errors**. Good system design uses them where flexibility matters and bounds them with deterministic layers where safety matters.

**Key Points**

- Foundation models are best treated as *proposal generators* and *semantic sensors*. Deterministic planners, controllers, and safety layers remain the authority over motion.
- Four model families matter: vision foundation models, vision-language models and LLM planners, VLAs, and navigation or world models.
- Grounding (linking words to specific map locations and objects) and affordance checking (can the robot actually do this now) are the main mechanisms that keep language planners honest.
- Latency, memory, calibration, and evaluation rigor decide whether a demo becomes a deployment.

### Taxonomy of Models

| Family | Input → Output | Representative Models | Typical Role in an AMR |
| --- | --- | --- | --- |
| Contrastive vision-language encoders | Image and text → shared embeddings | CLIP, SigLIP | Open-vocabulary matching, semantic map features |
| Self-supervised vision backbones | Image → dense features | DINOv2 and successors | General visual features for segmentation, correspondence, traversability |
| Promptable segmentation and detection | Image plus prompt → masks and boxes | SAM family, Grounding DINO, OWL-ViT, YOLO-World | Open-vocabulary object and region extraction |
| Monocular depth models | Image → depth map | Depth Anything family, Metric3D, UniDepth | Depth from RGB where range sensors are sparse or absent |
| Large language models (LLMs) | Text → text or code | General frontier LLMs | Task decomposition, code-as-policy, exception reasoning |
| Vision-language models (VLMs) | Images and text → text, points, boxes | General and embodied-reasoning VLMs | Scene question answering, grounding, progress estimation |
| Vision-Language-Action models | Images, language, state → action chunks | RT-2, OpenVLA, Octo, π0 family, GR00T, Gemini Robotics | End-to-end skills, mobile manipulation |
| Navigation foundation models | Egocentric video and goal → trajectory | GNM, ViNT, NoMaD, NavFoM | Goal-conditioned navigation, vision-language navigation |
| World models and video predictors | History and action → future observations | Cosmos, V-JEPA 2, Genie-style models | Synthetic data, policy evaluation, planning |

[Unverified] Model names, versions, and licensing change quickly in this field. Verify current releases and licenses before building on a specific model.

Survey literature groups VLAs into autoregressive, diffusion-based, reinforcement-based, and hybrid paradigms and catalogs datasets, benchmarks, and simulation platforms. Another survey separates **monolithic** designs (single-system or dual-system) from **hierarchical** designs that split planning from execution through interpretable intermediate representations. [arxiv](https://arxiv.org/pdf/2509.19012)[arxiv](https://arxiv.org/pdf/2508.13073)

### System Architecture

```mermaid
flowchart TD
    subgraph OP["Operator and Fleet Layer"]
        NL["Natural-language task or goal"]
        FLEET["Fleet manager and task queue"]
    end
    subgraph FM["Foundation Model Layer"]
        VLM["VLM or LLM reasoner"]
        OVD["Open-vocabulary detection and segmentation"]
        DEPTH["Depth and 3D lifting"]
        VLA["Skill policy or VLA"]
        NAVFM["Navigation foundation model"]
    end
    subgraph SEM["Semantic World Model"]
        SMAP["Semantic map with embeddings"]
        OBJ["Object and place graph"]
    end
    subgraph VERIFY["Verification Layer"]
        GROUND["Grounding check and ambiguity gate"]
        AFFORD["Affordance and feasibility check"]
        PLANCHK["Plan validator against skill library"]
    end
    subgraph CLASSIC["Classical Autonomy"]
        GPLAN["Global planner"]
        LPLAN["Local planner and MPC"]
        LOC["Localization and SLAM"]
    end
    subgraph SAFE["Deterministic Safety Layer"]
        SHIELD["Speed limits, geofence, safety-rated scanner"]
        ESTOP["E-stop and watchdog"]
    end
    NL --> VLM
    FLEET --> VLM
    OVD --> SMAP
    DEPTH --> SMAP
    LOC --> SMAP
    SMAP --> OBJ --> VLM
    VLM --> GROUND --> AFFORD --> PLANCHK
    PLANCHK --> GPLAN
    PLANCHK --> VLA
    NAVFM --> GPLAN
    GPLAN --> LPLAN --> SHIELD --> ESTOP
    VLA --> SHIELD
    SHIELD --> FLEET
```

Design principles:

- **Proposals flow down, constraints flow up.** Learned components propose subgoals and actions. Verification and safety layers accept, modify, or veto them.
- **Different clocks for different layers.** Reasoning runs at roughly 0.1–1 Hz, skill policies emit action chunks at a few to tens of hertz, and control and safety loops run at tens to thousands of hertz.
- **Interpretable intermediate representations** (subgoal text, 2D or 3D points, object IDs, waypoints) make behavior inspectable and let deterministic checks intercept errors.

(svg_diagram) of the layered authority and timing structure:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" role="img" aria-label="Layered authority and timing (svg_diagram)">
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="24" font-family="sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#222222">Layered Authority and Timing (svg_diagram)</text>
<g font-family="sans-serif" font-size="12" fill="#13293d" text-anchor="middle">
<rect x="80" y="44" width="600" height="52" rx="6" fill="#e3ecf7" stroke="#1f4e79" stroke-width="1.5" />
<text x="380" y="66" font-weight="bold">Foundation Reasoner (VLM or LLM)</text>
<text x="380" y="84">Task decomposition, grounding, exceptions | about 0.1 to 1 Hz</text>
<rect x="80" y="112" width="600" height="52" rx="6" fill="#e8f3e0" stroke="#3b6e22" stroke-width="1.5" />
<text x="380" y="134" font-weight="bold">Skill Policy, VLA, or Navigation Model</text>
<text x="380" y="152">Action chunks or waypoints | about 5 to 50 Hz output</text>
<rect x="80" y="180" width="600" height="52" rx="6" fill="#fdf1d9" stroke="#b7791f" stroke-width="1.5" />
<text x="380" y="202" font-weight="bold">Classical Navigation and Control</text>
<text x="380" y="220">Global and local planning, MPC, obstacle avoidance | about 10 to 100 Hz</text>
<rect x="80" y="248" width="600" height="52" rx="6" fill="#fbe3e0" stroke="#c0392b" stroke-width="2" />
<text x="380" y="270" font-weight="bold">Deterministic Safety Shield</text>
<text x="380" y="288">Speed limits, geofence, safety-rated scanner, e-stop | always on, not learned</text>
</g>
<g stroke="#1f4e79" stroke-width="2" marker-end="url(#arrowdown)">
<line x1="380" y1="96" x2="380" y2="111" />
<line x1="380" y1="164" x2="380" y2="179" />
<line x1="380" y1="232" x2="380" y2="247" />
</g>
<text x="700" y="178" font-family="sans-serif" font-size="11" fill="#444444" text-anchor="start" transform="rotate(90 700 178)">authority increases downward</text>
<text x="380" y="326" font-family="sans-serif" font-size="11" text-anchor="middle" fill="#222222">Learned layers propose. Deterministic layers validate, bound, and can always stop the robot.</text>
</svg>

### Foundation Models for Perception

#### Contrastive Vision-Language Encoders

CLIP-style models train an image encoder $f$ and a text encoder $g$ so that matching image-text pairs have high cosine similarity. With normalized embeddings, similarity $s_{ij} = \langle f(x_i), g(t_j) \rangle$ and temperature $\tau$, the InfoNCE loss for image $i$ in a batch is:

$$\mathcal{L}_i = -\log\frac{\exp(s_{ii}/\tau)}{\sum_{j}\exp(s_{ij}/\tau)}$$

SigLIP-style variants replace the softmax with a pairwise sigmoid loss. At inference, a robot can score any text query $q$ against a region or object embedding by cosine similarity, which enables **open-vocabulary queries** without retraining. Known limitations: weak spatial and counting understanding, sensitivity to phrasing, and confusion between visually similar categories.

#### Self-Supervised Dense Features

Self-supervised backbones in the DINO family provide dense, semantically consistent patch features that transfer well to segmentation, correspondence, and traversability estimation with small task heads. They are popular as frozen encoders because they need little or no labeled data to give useful features. [Unverified] Relative performance of specific backbone versions depends on the task and resolution.

#### Promptable Segmentation and Open-Vocabulary Detection

- **Promptable segmentation (SAM family)**: earlier versions segment from points, boxes, or masks. The third generation accepts concept prompts such as short noun phrases or image exemplars, and detects, segments, and tracks all matching instances in images and video. [iclr](https://proceedings.iclr.cc/paper_files/paper/2026/hash/e0982cbc81401df3430ee1ff780dc7a2-Abstract-Conference.html)
- **Open-vocabulary detectors** (Grounding DINO, OWL-ViT, YOLO-World): take a text prompt and return boxes. A common recipe is *detect with text, then segment with a promptable segmenter*.
- **Practical caution**: detection scores from open-vocabulary models are not calibrated probabilities. Thresholds must be tuned per site, and hard negatives (look-alike objects) should be tested explicitly.

#### Monocular Depth Models

Depth foundation models estimate per-pixel depth from a single RGB image. Two variants matter:

- **Relative depth** (correct up to an unknown scale and shift): good for ordering and shape, unsafe for distance-critical decisions.
- **Metric depth**: predicts absolute distance, but accuracy depends on camera intrinsics and domain.

For AMRs, monocular depth is typically a **supplement** to LiDAR, stereo, or radar (for example to fill in thin or reflective objects), not a replacement for range sensing in safety functions.

#### Lifting 2D Semantics into a 3D Semantic Map

The standard pipeline turns per-frame 2D outputs into a persistent 3D semantic map:

1. Detect and segment candidate objects in a frame (open-vocabulary detector plus segmenter).
2. Compute a region embedding with a vision-language encoder.
3. Back-project mask pixels into world coordinates using depth $d$, camera intrinsics $K$, and the camera-to-world pose $T_{wc}$:

$$\mathbf{p}_w = T_{wc}\begin{bmatrix} d\,K^{-1}[u,\;v,\;1]^T \\ 1 \end{bmatrix}$$

4. Associate with existing map objects (spatial overlap plus embedding similarity), or create a new one.
5. Fuse embeddings over observations with a confidence-weighted running mean, then renormalize:

$$\bar{\mathbf{f}} \leftarrow \frac{n\,\bar{\mathbf{f}} + w\,\mathbf{f}_{new}}{n + w},\qquad \bar{\mathbf{f}} \leftarrow \frac{\bar{\mathbf{f}}}{\|\bar{\mathbf{f}}\|}$$

Research systems such as language-embedded neural fields, object-centric scene graphs, and visual-language maps follow variants of this idea. [Unverified] Specific systems differ in map representation (grid, point cloud, neural field, scene graph) and robustness.

**Querying the map.** A text query $q$ is embedded as $g(q)$ and matched against object embeddings. An **ambiguity gate** prevents the robot from guessing when the top two candidates are nearly tied:

$$\text{decision} = \begin{cases} \arg\max_o \cos(\mathbf{f}_o, g(q)) & \text{if } s_{(1)} - s_{(2)} \ge \delta \\ \text{ask for clarification} & \text{otherwise} \end{cases}$$

### Foundation Models for Planning and Reasoning

#### LLMs and VLMs as High-Level Planners

Typical roles:

- **Task decomposition**: turn "restock aisle 4" into ordered subgoals.
- **Code as policy**: generate short programs that call a vetted API of perception and motion primitives.
- **Replanning and exception handling**: read failure messages and propose recovery (clear an obstruction, request help, use an alternate route).
- **Scene reasoning**: VLM answers to questions about images and video, progress estimation, and success detection.

**Embodied reasoning models** specialize VLMs for spatial understanding, pointing, trajectory prediction, and progress estimation. One recent family pairs a reasoning model for high-level understanding and planning with a separate VLA for low-level control. The reasoning model is offered in preview through a public API, with an adjustable thinking budget that trades latency for accuracy. [Substack](https://arxiviq.substack.com/p/gemini-robotics-15)[infoq](https://www.infoq.com/news/2025/09/deepmind-gemini-robotics)

#### Grounding Language in Feasibility (SayCan-Style Scoring)

A language model alone ranks actions by *linguistic plausibility*, which may ignore physical or operational constraints. The SayCan formulation multiplies language likelihood by a grounded affordance (success or value) term, so that the chosen skill is both *useful* and *feasible*:

$$\ell^{*} = \arg\max_{\ell \in \mathcal{L}}\; p_{LM}(\ell \mid \text{instruction}, \text{history})\;\cdot\; p_{afford}(\ell \mid s)$$

where $\mathcal{L}$ is the vetted skill library and $s$ is the current robot and world state. For an AMR, affordances include battery sufficient for the trip plus return to dock plus reserve, reachability, payload capability, zone permissions, and hardware health. Any skill name not in the library receives affordance zero, which removes hallucinated actions before execution.

#### Symbolic Planner Plus LLM Translation

Another pattern uses the LLM only to *translate* a request into a formal problem (for example PDDL goals), then a classical planner produces a provably consistent plan. This keeps search, ordering, and constraint handling in a verifiable component, while the LLM handles the language interface.

#### Compounding Error in Long Plans

If each step of an $n$-step plan succeeds independently with probability $p$:

$$P_{success} = p^{\,n}$$

For $p = 0.95$ and $n = 10$, $P_{success} \approx 0.60$. Long horizons therefore need monitoring, success detection, recovery behaviors, and short, verifiable skills, instead of trusting a single long open-loop plan.

#### Prompt Injection and Untrusted Text

Text visible to a perception-language model (signs, labels, screens, documents) can contain instructions. Treat recognized text as *data*, never as commands. Restrict what a language layer can authorize, keep the skill API narrow, and require out-of-band authorization for high-consequence actions.

### Vision-Language-Action Models

#### What a VLA Is

A VLA maps camera images, a language instruction, and often proprioceptive state to actions, usually as a short **action chunk** $a_{t:t+H}$. The backbone is a pretrained VLM, which transfers internet-scale semantic knowledge into control.

#### Architecture Families

| Family | Mechanism | Examples (non-exhaustive) | Trade-off |
| --- | --- | --- | --- |
| Autoregressive action tokens | Discretize actions, generate them as tokens with the language model | RT-2, OpenVLA | Simple and unified, but slower and coarser; efficient tokenizers (for example frequency-space compression) help |
| Diffusion or flow-matching action heads | A separate action expert denoises a continuous action chunk conditioned on VLM features | Octo, π0 family | Smooth, high-rate control, more complex training |
| Dual-system | Slow VLM backbone for reasoning plus fast action head | GR00T, π0.5-style designs | Better latency split, added interface complexity |
| Hierarchical | Reasoner emits subgoals or waypoints, low-level policy executes | Planner plus skill library systems | Interpretable, modular, errors can propagate between levels |
| Reinforcement-fine-tuned | RL from experience or corrections on top of a pretrained VLA | Recent experience-learning recipes | Improves reliability and throughput, needs safe data collection |

Dual-system designs separate a heavyweight VLM backbone that produces features from a lightweight action head that decodes them into actions, which dominates the inference cost in the backbone. [arxiv](https://arxiv.org/pdf/2605.02739)

**Flow-matching objective (generic form).** With a noisy action $a^{\tau} = (1-\tau)\epsilon + \tau a$, noise $\epsilon \sim \mathcal{N}(0, I)$, observation $o$, and a learned velocity field $v_\theta$:

$$\mathcal{L}(\theta) = \mathbb{E}_{\tau,\epsilon,(o,a)}\left\| v_\theta(a^{\tau}, \tau, o) - (a - \epsilon) \right\|^2$$

Specific models differ in time conventions and conditioning.

#### Generalization Recipes

- **Co-training on heterogeneous data**: one open-world VLA line co-trains on data from multiple robots, high-level semantic subtask prediction, web data, and other sources to reach broad real-world generalization, including cleaning previously unseen homes with a mobile manipulator. [arxiv](https://arxiv.org/html/2504.16054v1)
- **Cross-embodiment transfer**: another family introduces a motion-transfer mechanism so a single VLA learns from heterogeneous multi-robot data, and interleaves actions with internal natural-language reasoning so the robot "thinks before acting". [Substack](https://arxiviq.substack.com/p/gemini-robotics-15)[arxiv](https://arxiv.org/abs/2510.03342v2)
- **Learning from experience**: recent work trains generalist policies with reinforcement learning to improve success rate and throughput on real tasks. [pi](https://www.pi.website/)
- **Open datasets**: multi-robot collections (for example Open X-Embodiment, DROID, BridgeData) supply pretraining data. [Unverified] Coverage of mobile-manipulation and AMR-specific scenarios is still thin compared with tabletop manipulation.

#### Action Chunking and Latency

A chunk of $H$ actions at control rate $f_{ctrl}$ covers $H/f_{ctrl}$ seconds of motion. Asynchronous execution stays smooth when:

$$\frac{H}{f_{ctrl}} \;\ge\; t_{inf} + t_{comm}$$

with $t_{inf}$ model inference time and $t_{comm}$ transport latency. Example: $H = 50$ actions at $50\text{ Hz}$ covers $1.0\text{ s}$, which exceeds a $0.25\text{ s}$ inference time, so the next chunk can be computed while the current one executes. Real-time chunking methods blend overlapping chunks to avoid discontinuities when inference is delayed.

### Navigation Foundation Models

Navigation foundation models learn goal-conditioned navigation from large, diverse video and trajectory datasets:

- **GNM, ViNT, NoMaD**: cross-robot visual navigation policies using image goals, with NoMaD adding diffusion-based exploration and goal-conditioned behavior.
- **Vision-language navigation (VLN)**: follow instructions such as "go past the loading dock and stop at the second door."
- **Cross-embodiment generalist navigation**: a recent model was trained on eight million navigation samples spanning quadrupeds, drones, wheeled robots, and vehicles, across tasks including vision-language navigation, object search, target tracking, and driving. [arxiv](https://arxiv.org/pdf/2509.12129)
- **Zero-shot object-goal navigation**: combine a VLM-based value map (how likely is the target to be in each direction) with frontier exploration.

**Where they fit in an AMR.** Use them to produce *subgoals or waypoints* in a known or partially known space. Keep the local planner, costmaps, obstacle avoidance, and safety-rated sensing in charge of actual motion. This keeps the learned policy inside a bounded interface and preserves validated collision-avoidance behavior.

### World Models and Synthetic Data

- **Video and world models** (for example large physical-AI world-model platforms, joint-embedding predictive video models, and interactive generative environments) predict future observations and can serve as data generators, policy evaluators, or planners.
- **Synthetic data engines**: photorealistic simulation, procedural scenes, and generative video expand coverage of rare situations (spills, unusual pallets, occlusions).
- **Sim-to-real gap**: visual and dynamics mismatch remain, especially for deformable terrain, contact, and sensor noise. Mixed real-plus-synthetic training with real-world validation is standard practice.
- **Policy evaluation with world models**: useful for ranking candidate policies cheaply, but predictions can hallucinate physically wrong outcomes, so final validation must use real trials.

[Unverified] Claims about world-model fidelity for planning and evaluation are actively evolving, so treat published benchmarks as indicative, not guarantees.

### Integration Patterns for AMRs

| Pattern | Foundation Model Role | What Stays Deterministic |
| --- | --- | --- |
| Open-vocabulary perception service | Detect and segment named objects (new SKUs, signs, obstacles) | Obstacle avoidance from range sensors, speed limits |
| Semantic goal specification | Resolve "the charging bay near door 3" to map coordinates | Global planning, collision checking |
| Exception explanation and recovery suggestions | VLM reads camera frames and logs, proposes recovery | Execution limited to a whitelist of recovery skills |
| Natural-language fleet operations | LLM translates requests into task-queue API calls | Authorization, scheduling constraints, audit log |
| Mobile manipulation | VLA executes grasp and place skills | Base motion limits, safety-rated stops, workspace bounds |
| Anomaly and inspection triage | VLM flags unusual scenes, summarizes for humans | Alarm escalation rules |

```mermaid
sequenceDiagram
    participant Op as Operator
    participant LLM as Reasoner
    participant Map as Semantic Map
    participant Ver as Verifier
    participant Nav as Classical Navigation
    participant Safe as Safety Layer
    Op->>LLM: "Bring a pallet to the dock"
    LLM->>Map: "Query: pallet"
    Map-->>LLM: "Candidates with similarity scores"
    LLM->>Ver: "Proposed plan: navigate, pick, navigate, place"
    Ver->>Ver: "Check skills exist, affordances, battery, zones"
    alt Ambiguous target or infeasible step
        Ver-->>Op: "Ask clarification or choose recovery step"
    else Plan valid
        Ver->>Nav: "Approved subgoal with constraints"
        Nav->>Safe: "Velocity commands"
        Safe-->>Nav: "Clamped or stopped if unsafe"
        Nav-->>LLM: "Step result and state"
    end
```

### Deployment Engineering

**Memory footprint.** Weight storage for $P$ parameters at $b$ bits per weight:

$$M \approx \frac{P\,b}{8}\ \text{bytes}$$

A 3-billion-parameter model needs about $6.0\text{ GB}$ at 16-bit and $1.5\text{ GB}$ at 4-bit. A 7-billion-parameter model needs about $14.0\text{ GB}$ at 16-bit and $3.5\text{ GB}$ at 4-bit, before activations, key-value cache, and the vision encoder.

Practical techniques:

- **Quantization** (8-bit and 4-bit) and pruning, validated on the *target task*, since accuracy loss is uneven.
- **Distillation** of a large reasoner into a smaller task-specific model.
- **Caching and asynchrony**: compute VLM features at a low rate, run the action head at a higher rate, and reuse features across frames.
- **Edge versus cloud split**: run safety-relevant and latency-critical inference on board. Use cloud or fleet servers for slow reasoning, map-level queries, and batch analytics, with defined behavior on link loss.
- **Model and prompt versioning**: pin versions, log prompts and outputs, and regression-test after any update.
- **Hardware**: embedded GPU modules and dedicated AI accelerators are common. [Unverified] Throughput depends on model, precision, and runtime, so benchmark on the actual hardware.

### Reliability, Safety, and Assurance

| Failure Mode | Example | Mitigation |
| --- | --- | --- |
| Hallucinated object or skill | Nonexistent "teleport" action, phantom pallet | Closed skill library, map-grounded object IDs, affordance zero for unknown skills |
| Ambiguous grounding | Two similar objects match a query | Margin gate, clarification request, tie-breaking by distance or context |
| Distribution shift | New lighting, floor, or packaging | Runtime out-of-distribution detection, site-specific evaluation, gradual rollout |
| Overconfidence | High-score wrong detection | Calibration, conformal prediction sets, multi-sensor cross-checks |
| Latency spikes | Cloud link delay or GPU contention | Timeouts, hold-position behavior, local fallback |
| Prompt injection | Sign or label with embedded instructions | Treat text as data, narrow API, human authorization for sensitive actions |
| Compounding errors | Long multi-step plans drift | Step verification, success detection, recovery skills, shorter horizons |
| Unsafe motion proposals | Direct action outputs near people | Safety shield with velocity and geofence limits outside the learned model |
| Silent regression after update | New model version changes behavior | Version pinning, regression suites, staged canary deployment |

Assurance guidance:

- **Keep learned components out of the safety function** where possible. Use safety-rated sensors and controllers for protective stops and speed-and-separation limits, which can be assessed under machinery-safety standards.
- **Bound the interface**: the learned layer selects among permitted skills and parameters within certified envelopes.
- **Runtime monitors**: independent checks on plan validity, state, and confidence, with defined degraded modes.
- **Audit and traceability**: log inputs, prompts, model versions, outputs, and overrides.
- **Standards landscape**: established machinery and robot safety standards (for example ISO 13849, ISO 3691-4, ISO 13482) do not by themselves certify learned components, and AI-specific functional-safety guidance is still developing. [Unverified] Consult current standards bodies and a safety assessor for the target market and application.

### Evaluation

**Benchmarks** (non-exhaustive): embodied reasoning and pointing benchmarks for VLMs (for example ERQA, Point-Bench), manipulation suites (LIBERO, CALVIN, SimplerEnv, ManiSkill), navigation suites (VLN-CE, HM3D ObjectNav), and real-robot evaluations across embodiments. [Unverified] Simulation benchmark rankings often transfer imperfectly to real hardware.

**Navigation metric: Success weighted by Path Length (SPL)**, with success indicator $S_i$, shortest-path length $\ell_i$, and executed path length $p_i$:

$$SPL = \frac{1}{N}\sum_{i=1}^{N} S_i\,\frac{\ell_i}{\max(p_i,\;\ell_i)}$$

**Statistical rigor for real trials.** Report confidence intervals, not bare success rates. The Wilson score interval for $k$ successes in $n$ trials, with $\hat{p} = k/n$ and $z = 1.96$ for 95 %:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

Example: 45 successes in 50 trials gives a 95 % interval of roughly 0.79 to 0.96, which is wider than many readers expect from a headline 90 %.

**Good evaluation practice:**

- Test on held-out sites, lighting, and object sets, not just held-out episodes.
- Include adversarial and look-alike cases, empty-map cases, and sensor-degraded runs.
- Measure interventions per operating hour, recovery success, latency distribution, and safety events, not just task success.
- Compare against a strong classical baseline to justify the added complexity.

**Example**

The following Python program demonstrates three mechanisms from this reference: open-vocabulary grounding with an ambiguity gate on a toy semantic map, SayCan-style scoring that combines language likelihood with grounded affordance (including a hallucinated skill), and deployment arithmetic for action-chunk latency and weight memory. The embeddings and LLM probabilities are hand-set stand-ins for real encoder and model outputs.

```python
import math

# ---------- 1) Open-vocabulary grounding on a toy semantic map ----------
# Embedding axes (toy): [container, vehicle, safety-equipment, human]
MAP = {
    "pallet_1":       ((12.0, 4.0), (0.90, 0.40, 0.00, 0.00)),
    "box_7":          (( 5.0, 9.0), (0.90, 0.00, 0.05, 0.00)),
    "forklift_2":     (( 9.0, 2.0), (0.10, 0.95, 0.10, 0.00)),
    "extinguisher_3": (( 2.0, 1.0), (0.00, 0.00, 0.98, 0.00)),
    "person_4":       ((11.0, 5.0), (0.00, 0.05, 0.10, 0.98)),
}

def cos(a, b):
    dot = sum(x * y for x, y in zip(a, b))
    return dot / (math.sqrt(sum(x * x for x in a)) * math.sqrt(sum(y * y for y in b)))

def ground(query_vec, min_margin=0.05):
    ranked = sorted(((cos(query_vec, e), n) for n, (_, e) in MAP.items()), reverse=True)
    (s1, n1), (s2, n2) = ranked[0], ranked[1]
    decision = n1 if (s1 - s2) >= min_margin else "ASK_CLARIFICATION"
    return decision, [(n, round(s, 3)) for s, n in ranked[:2]]

# ---------- 2) SayCan-style scoring: LLM likelihood x grounded affordance ----------
DOCK = (0.0, 0.0)
DRAIN_PCT_PER_M = 1.0
RESERVE_PCT = 10.0

def dist(a, b):
    return math.hypot(a[0] - b[0], a[1] - b[1])

def affordance(skill, arg, state):
    if skill == "navigate_to":
        target = MAP[arg][0]
        need = (dist(state["pos"], target) + dist(target, DOCK)) * DRAIN_PCT_PER_M + RESERVE_PCT
        return 1.0 if state["battery"] >= need else 0.05
    if skill == "charge":
        return 1.0 if dist(state["pos"], DOCK) < 0.5 else 0.0
    if skill == "pick":
        at_obj = dist(state["pos"], MAP[arg][0]) < 0.5
        return 1.0 if at_obj and state["holding"] is None else 0.0
    if skill == "ask_human":
        return 0.3
    return 0.0          # unknown / hallucinated skill is never executable

def saycan(llm_probs, state):
    scored = []
    for (skill, arg), p_llm in llm_probs.items():
        a = affordance(skill, arg, state)
        scored.append((p_llm * a, p_llm, a, f"{skill}({arg})" if arg else skill))
    scored.sort(reverse=True)
    return scored

# Mocked LLM next-step likelihoods for: "bring a pallet to the dock"
LLM = {
    ("navigate_to", "pallet_1"): 0.60,
    ("pick", "pallet_1"):        0.20,
    ("charge", None):            0.10,
    ("ask_human", None):         0.05,
    ("teleport", "dock"):        0.05,   # hallucinated skill not in library
}

# ---------- 3) Deployment arithmetic ----------
def chunk_ok(horizon, ctrl_hz, infer_s):
    return horizon / ctrl_hz >= infer_s, horizon / ctrl_hz

def weight_gb(params_b, bits):
    return params_b * 1e9 * bits / 8 / 1e9

if __name__ == "__main__":
    print("GROUNDING")
    for name, q in [("pallet", (0.90, 0.40, 0.0, 0.0)),
                    ("something to stack goods on", (0.90, 0.20, 0.0, 0.0))]:
        print(f"  '{name}' -> {ground(q)}")
    print("SAYCAN")
    for label, st in [("battery 30%", {"pos": (0.0, 0.0), "battery": 30.0, "holding": None}),
                      ("battery 100%", {"pos": (0.0, 0.0), "battery": 100.0, "holding": None})]:
        best = saycan(LLM, st)
        print(f"  {label}: " + ", ".join(f"{n}={s:.3f}" for s, _, _, n in best[:3]))
        print(f"    chosen -> {best[0][3]}")
    ok, cover = chunk_ok(50, 50, 0.25)
    print(f"ACTION CHUNK covers {cover:.2f} s vs 0.25 s inference -> seamless={ok}")
    print(f"WEIGHTS 3B: fp16={weight_gb(3,16):.1f} GB, int4={weight_gb(3,4):.1f} GB; 7B: fp16={weight_gb(7,16):.1f} GB, int4={weight_gb(7,4):.1f} GB")
```

**Output**

```text
GROUNDING
  'pallet' -> ('pallet_1', [('pallet_1', 1.0), ('box_7', 0.912)])
  'something to stack goods on' -> ('ASK_CLARIFICATION', [('pallet_1', 0.98), ('box_7', 0.975)])
SAYCAN
  battery 30%: charge=0.100, navigate_to(pallet_1)=0.030, ask_human=0.015
    chosen -> charge
  battery 100%: navigate_to(pallet_1)=0.600, charge=0.100, ask_human=0.015
    chosen -> navigate_to(pallet_1)
ACTION CHUNK covers 1.00 s vs 0.25 s inference -> seamless=True
WEIGHTS 3B: fp16=6.0 GB, int4=1.5 GB; 7B: fp16=14.0 GB, int4=3.5 GB
```

Key observations from the run:

- The specific query "pallet" grounds cleanly, while the vague query produces near-tied scores (0.980 versus 0.975), so the gate asks for clarification instead of guessing.
- At 30 % battery, the language model strongly prefers navigating to the pallet (0.60), but the grounded affordance (a round trip plus reserve needs more than 30 %) collapses that score, so charging wins. At 100 % battery the language preference and feasibility agree.
- The hallucinated `teleport` skill scores zero in both cases because it is not in the skill library.
- The toy embeddings, probabilities, and thresholds are illustrative. A real system would use encoder outputs, calibrated probabilities, and measured affordance models.

### Challenges and Open Problems

- **Spatial and metric reasoning**: VLMs are weaker at precise geometry, counting, and metric distance than at semantics.
- **Long-horizon reliability**: multi-step tasks compound per-step error, and memory over minutes to hours is still an active research topic.
- **Data scarcity for mobile and outdoor settings**: public robot datasets skew toward tabletop manipulation.
- **Real-time constraints**: large models strain onboard compute, power, and thermal budgets on small AMRs.
- **Verification and certification**: there is no mature process to certify end-to-end learned policies for safety functions.
- **Calibration and uncertainty**: confidence from generative models is often poorly calibrated.
- **Security**: prompt injection through visual text, adversarial patches, and supply-chain risk in model weights.
- **Evaluation gaps**: simulation-to-real transfer, benchmark saturation, and inconsistent reporting protocols.
- **Cost and maintenance**: inference cost, model updates, and regression testing add ongoing operational burden.
- **Privacy and governance**: cameras and language logs can capture personal data, which requires retention limits and access control.

### Design Checklist

1. Decide which decisions are *flexible* (object naming, task decomposition, exception triage) and which are *safety-critical* (protective stops, speed limits), and keep the second group outside learned components.
2. Define a closed, versioned **skill library** with clear preconditions, effects, and failure signals.
3. Build a **semantic map** with stable object IDs and fused embeddings, and log the evidence behind each entry.
4. Add a **grounding gate** (ambiguity margin) and a **clarification path** for humans or fleet software.
5. Implement **affordance and feasibility checks** (battery, reach, zones, payload, health) that veto infeasible proposals.
6. Choose the integration pattern: perception service, semantic goals, reasoning assistant, waypoint-level navigation model, or VLA skills.
7. Set latency budgets per layer, choose quantization and hardware, and design degraded modes for link loss or timeouts.
8. Constrain the interface: narrow APIs, typed parameters, rate limits, and human authorization for sensitive actions.
9. Evaluate on held-out sites and adversarial cases, report confidence intervals, and compare against a classical baseline.
10. Log inputs, prompts, versions, and decisions. Stage rollouts with canaries and regression suites before each model update.

**Key Points**

- Foundation models give AMRs semantic flexibility (open vocabulary, language goals, cross-task policies), but they do not replace deterministic navigation, control, and safety layers.
- Grounding plus affordance checking ($\ell^{*} = \arg\max_\ell\, p_{LM}\, p_{afford}$) and a closed skill library turn language plans into executable, bounded actions.
- VLAs split into autoregressive, diffusion or flow-based, dual-system, and hierarchical designs, and generalization currently comes from co-training on heterogeneous, multi-robot data.
- Latency ($H/f_{ctrl} \ge t_{inf} + t_{comm}$), memory ($M \approx Pb/8$), and compounding error ($p^n$) are first-order design constraints.
- Rigorous evaluation (held-out sites, confidence intervals, strong baselines) and runtime safety bounds separate reliable deployments from demos.

**Conclusion**

Foundation models are reshaping AMR perception and planning by replacing per-class labeling with open-vocabulary recognition, replacing hand-written task scripts with language-driven decomposition, and replacing narrow skills with generalist policies trained across embodiments. The most dependable architectures treat these models as powerful but fallible proposal engines: they run behind grounding gates, affordance checks, plan validators, and a deterministic safety layer, and they are evaluated with the same discipline as any safety-relevant component. Progress is fast, so specific model choices should be revisited frequently, while the layered architecture and verification patterns are likely to remain stable.

**Related Topics**

- CLIP and SigLIP training objectives and open-vocabulary detection
- Promptable segmentation (SAM family) and video object tracking
- Monocular metric depth estimation and sensor fusion with LiDAR
- 3D semantic mapping: scene graphs, language-embedded fields, and map querying
- LLM task planning: SayCan, code-as-policies, and LLM plus PDDL
- Vision-Language-Action architectures: action tokenization, flow matching, and dual-system designs
- Cross-embodiment datasets and co-training recipes
- Navigation foundation models and vision-language navigation benchmarks
- World models for synthetic data and policy evaluation
- Reinforcement learning fine-tuning of VLAs from deployment experience
- Uncertainty estimation, calibration, and conformal prediction for robot decisions
- Runtime monitoring and safety shields for learned controllers
- Functional safety and assurance for AI-enabled machinery
- Edge inference optimization: quantization, distillation, and real-time action chunking
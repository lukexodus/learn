## Dual-System Generalist Policies Combining Deliberation and Reactive Control


### Motivating Problem: The Speed-Generality Trade-off

Monolithic Vision-Language-Action models built on large pretrained VLM backbones face a documented architectural tension: the large multimodal backbones needed for broad semantic generalization (recognizing novel objects, interpreting varied natural-language instructions) are computationally expensive, typically running inference at only 1–5 Hz for models in the 7B–55B parameter range. Robot control, however, particularly for dexterous or dynamic tasks, generally requires much higher control frequencies (tens to hundreds of Hz) to produce smooth, stable, and safe motion — low-frequency control leads to jerky, unsafe, and unnatural movements. Dual-system architectures resolve this tension by explicitly splitting the policy into two components operating at different frequencies and serving different functional roles, rather than requiring a single network to satisfy both the generality and the speed requirement simultaneously.

**Key Points**

- This architectural pattern is directly inspired by dual-process theory from cognitive psychology, which distinguishes **System 1** (fast, automatic, intuitive processing) from **System 2** (slower, deliberate, analytical reasoning) — the robotics community has adopted this framing explicitly, naming the fast reactive-control component "System 1" and the slower deliberative-reasoning component "System 2" across multiple independently developed architectures.
- The core architectural insight is a division of labor by timescale and function: System 2 handles what changes slowly and requires broad reasoning (task understanding, sub-goal decomposition, scene-level semantic interpretation), while System 1 handles what must respond quickly and requires precise, high-frequency execution (moment-to-moment motor control, reactive correction to disturbances).

---

### General Dual-System Architecture Pattern

```mermaid
flowchart TD
    A[Natural Language Instruction] --> B[System 2: VLM<br/>Slow, Deliberate Reasoning]
    C[Visual Scene Observation] --> B
    B --> D[Latent Semantic Representation<br/>or Sub-task Decomposition]
    D --> E[System 1: Reactive Visuomotor Policy<br/>Fast, High-Frequency Control]
    F[Low-Latency Current Observation] --> E
    E --> G[Continuous Robot Actions<br/>High Control Frequency]
    G --> H[Robot/Environment]
    H --> F
    D -.periodic update.-> E
```

**Key Points**

- The two systems operate at asynchronous frequencies: System 2 updates its latent representation or sub-task guidance relatively infrequently, while System 1 generates executable actions continuously at a much higher rate, consuming System 2's most recent output as a conditioning signal rather than waiting for System 2 to run on every control cycle.
- This asynchronous coupling is the specific mechanism that resolves the speed-generality trade-off: System 2's computational cost is amortized over many System 1 control cycles, since System 2 need not run at the same frequency as the control loop it informs.

---

### Case Study: Figure AI's Helix

**Helix**, introduced by Figure AI, is described as a first-of-its-kind "System 1, System 2" VLA model for high-rate, dexterous control of an entire humanoid upper body.

**Architecture:**

- **System 2 (S2)**: an open-source, open-weight VLM responsible for scene understanding and language comprehension, operating in a "thinking slow" mode to interpret high-level goals from natural-language instructions and visual context.
- **System 1 (S1)**: a fast, reactive visuomotor control unit with approximately 80 million parameters, translating the latent semantic representations produced by S2 into precise, continuous robot actions at 200 Hz.
- The two systems are deployed on separate GPUs for parallel inference, allowing System 2's heavier computation to proceed independently of System 1's tight control loop.

**Reported capabilities:**

- Helix is reported as the first VLA to output high-rate continuous control of the entire humanoid upper body, including wrists, torso, head, and individual fingers simultaneously.
- Figure AI reports that robots equipped with Helix can pick up a very wide range of small household objects, including many never encountered during training, by following natural-language prompts.
- Helix is reported to run entirely onboard embedded, low-power-consumption GPUs, distinguishing it from architectures that depend on cloud-based inference for the System 2 component.
- Figure AI explicitly frames Helix's architectural simplicity as a deliberate design choice: using standard, already-established architectures (an open-source VLM for System 2, a comparatively simple transformer-based visuomotor policy for System 1) rather than novel bespoke components for either subsystem.

**Key Points**

- Helix's explicit framing of prior approaches' failure mode is instructive for understanding the motivation behind dual-system design generally: VLM-based approaches were reported as universal but not fast, while learned visuomotor policies for robots were reported as fast but not universal — Helix's dual structure is presented as directly resolving this dichotomy rather than compromising between the two extremes.
- The use of separate GPUs for parallel System 1/System 2 inference in Helix is a specific hardware-architecture choice that later work (see Fast-in-Slow below) explicitly notes is not always feasible, motivating alternative single-GPU asynchronous-frequency designs when separate parallel hardware is unavailable.

---

### Case Study: Fast-in-Slow (FiS-VLA)

**FiS-VLA** explicitly frames itself as a dual-system foundation model unifying fast manipulation within slow reasoning, structured around a slow System 2 and fast System 1 inspired directly by Kahneman's dual-system theory.

**Key architectural distinctions from Helix:**

- **Asynchronous frequency design without separate hardware**: because the target robot hardware does not support deploying the two systems on separate GPUs for parallel inference (unlike Helix's implementation), FiS-VLA instead sets an explicit operating-frequency ratio between System 2 and System 1 (a 1:n ratio), running both systems on shared hardware but at different effective update rates.
- **Latent conditioning across a temporal horizon**: System 2's intermediate output serves as a latent condition that temporally guides System 1's action generation across the following $H$ time steps, rather than System 2 producing output that is consumed only once per its own update cycle.
- **Asynchronous sampling during training**: to ensure System 1 can effectively interpret latent conditions produced by System 2 from earlier horizon steps, training deliberately reduces System 2's effective operating frequency during the training process itself, encouraging System 1 to maintain temporal consistency in task understanding across the gap between System 2 updates.
- **Heterogeneous modality input**: the two systems are designed for fundamentally distinct purposes and correspondingly consume different input modalities — System 1 specifically requires low-latency 2D images of the current scene for fast reactive control, while System 2 handles high-level task understanding and scene reasoning from potentially richer or less time-critical input. System 1's execution module ultimately integrates multiple input modalities together with the periodically updated latent feature from System 2, jointly conditioning diffusion-based action generation.

**Key Points**

- FiS-VLA's single-GPU, frequency-ratio-based coordination mechanism represents a distinct engineering solution to the same dual-system problem Helix addresses via dedicated parallel hardware, illustrating that the core dual-system principle (frequency-separated deliberation and reaction) can be instantiated through different specific coordination mechanisms depending on available deployment hardware.
- FiS-VLA's use of diffusion-based action generation for System 1 directly connects this architecture to the diffusion policy techniques covered earlier in this curriculum, illustrating how dual-system design and action-generation architecture choice are largely orthogonal, composable design decisions.

---

### Case Study: DP-VLA (Dual Process VLA)

**DP-VLA** implements a two-tier hierarchy explicitly inspired by System 1/System 2 cognitive theory, specifically targeting the computational bottleneck of large monolithic VLMs.

**Architecture:**

- **Large System 2 Model (L-Sys2)**: utilizes a heavy-duty VLM (the paper specifically references OpenVLA as an example) for high-level reasoning.
- **Small System 1 Model (S-Sys1)**: a lightweight behavior-cloning transformer handling real-time motor control.

**Reported performance:**

- DP-VLA achieved an average inference time of approximately 0.030 seconds (roughly 33 Hz), reported as approximately 8.4 times faster than the monolithic OpenVLA baseline's 0.253-second inference time.
- The paper reports this dual-process approach achieves an 8x speedup over monolithic models while simultaneously improving task success rates in complex simulated environments, rather than trading task performance for speed.

**Key Points**

- DP-VLA's explicit performance comparison against a monolithic large-VLM baseline provides direct, quantified evidence for the core dual-system value proposition: decoupling high-level reasoning from real-time motor control can yield substantial inference-speed improvements without a performance penalty, and in this reported case with an accompanying performance improvement. [Fact with source-specific figures — these speedup and success-rate figures are tied to DP-VLA's specific evaluation setup and should not be generalized as a universal dual-system speedup magnitude.]

---

### Case Study: G0 (Galaxea) — System 2 as Explicit Task Decomposer

The **G0** dual-system VLA model frames System 2 specifically as a planner: while the System 1 VLA handles reactive control, it requires high-level guidance on what to do, and this directive role is fulfilled by a System 2 planner (typically a large VLM) that understands a user's complex, open-ended command and decomposes it into a sequence of simpler sub-tasks passed to the System 1 executor.

**Key Points**

- This framing emphasizes a specific functional role for System 2 distinct from continuous latent conditioning (as in FiS-VLA): explicit sub-task decomposition, where System 2's output is a discrete plan or sequence of sub-goals rather than (or in addition to) a continuous latent feature vector — illustrating that "System 2's output format" is itself a meaningful architectural design axis within the broader dual-system paradigm.
- The G0 research specifically notes that poorly designed System 2 output can even degrade System 1's performance, underscoring that the interface between the two systems — not merely their individual capability — is a critical and non-trivial design element requiring careful engineering rather than being a straightforward or automatic integration.

---

### Case Study: StreamVLA — Dynamic Switching Between Modes

**StreamVLA** addresses a specific limitation noted in earlier dual-system designs: existing approaches typically rely on fixed-interval switching, textual preconditions, or heuristic thresholds to govern the transition between planning (System 2) and execution (System 1) modes, rather than a principled, adaptive switching mechanism.

**Architectural innovation:**

- StreamVLA integrates Slow Thinking (planning and future imagination) and Fast Action (continuous control) within a single shared backbone, rather than using two entirely separate networks.
- The system dynamically determines whether to persist in "Fast Action" mode or trigger "Slow Thinking" for re-planning based on the semantic discrepancy between the current observation and an imagined goal state generated during a prior planning phase — a form of completion-state gating that adaptively decides when re-planning is actually needed, rather than switching at fixed intervals.

```mermaid
flowchart TD
    A[Current Observation] --> B{Compare to<br/>Imagined Goal State}
    B -->|Discrepancy Low<br/>On Track| C[Continue Fast Action Mode<br/>System 1 Execution]
    B -->|Discrepancy High<br/>Off Track| D[Trigger Slow Thinking<br/>System 2 Re-planning]
    D --> E[Generate New Sub-goal<br/>and Imagined Future State]
    E --> C
    C --> A
```

**Key Points**

- StreamVLA's completion-state gating mechanism represents a more principled alternative to fixed-interval or heuristic-threshold switching, directly addressing the practical question of *when* System 2 should be re-invoked — an important design question left comparatively under-specified in earlier dual-system architectures that primarily focused on establishing the basic two-system split.
- Sharing a single backbone between the slow and fast processing paths (as opposed to fully separate networks, as in Helix or DP-VLA) represents a distinct architectural choice trading some of the clean modularity of fully separate systems for potentially more efficient parameter sharing and unified representation learning across both timescales.

---

### Comparison Across Dual-System Architectures

| Architecture | System 2 Role | System 1 Role | Coordination Mechanism | Hardware Assumption |
| --- | --- | --- | --- | --- |
| Helix (Figure AI) | Open-source VLM, scene/language understanding | 80M-parameter transformer, 200 Hz continuous control | Latent semantic representation passed continuously | Separate GPUs, parallel inference |
| Fast-in-Slow (FiS-VLA) | Slow reasoning module | Diffusion-based fast action generation | Fixed frequency ratio (1:n), latent conditioning over horizon $H$ | Single shared GPU |
| DP-VLA | Heavy VLM (e.g., OpenVLA) | Lightweight BC-Transformer | Hierarchical decoupling | Not specified as requiring separate hardware |
| G0 (Galaxea) | Explicit sub-task decomposition planner | Reactive VLA executor | Discrete sub-task sequence | Not specified |
| StreamVLA | Adaptive planning + future imagination | Continuous reactive control | Completion-state gating (dynamic, not fixed-interval) | Shared backbone |

**Key Points**

- Across all these architectures, the underlying System 1/System 2 conceptual split is consistent, but the specific engineering choices — separate versus shared hardware, separate versus shared backbone, continuous latent conditioning versus discrete sub-task decomposition, fixed versus adaptive switching — vary considerably, indicating that "dual-system architecture" describes a design pattern family rather than a single standardized architecture.
- This is an active and fast-moving research area as of the current training window, with multiple independently developed architectures (Helix, FiS-VLA, DP-VLA, G0, StreamVLA, and others) converging on the same cognitive-theory-inspired framing within a short publication timeframe — specific architectural details, naming conventions, and reported performance figures for newer entrants in this space should be verified against current sources given the pace of development. [Unverified/recent-tech caveat — this subfield is evolving rapidly and the specific comparative standing of these architectures may have shifted.]

---

### Relationship to Broader Robotics AI Patterns

**Key Points**

- Dual-system architectures directly extend the hierarchical policy pattern noted in humanoid-specific challenges within locomotion policy training (a high-level policy setting commands, a low-level policy executing joint targets), generalizing that same slow-planning/fast-execution split from locomotion specifically to the broader class of generalist, language-conditioned manipulation and whole-body control tasks.
- The teacher-student privileged learning architecture (covered in locomotion policy training) and dual-system VLA architectures share a structural similarity — both involve a "richer" component (privileged-information teacher; VLM-based System 2) informing a "leaner" component (proprioceptive-only student; fast System 1) — though the two patterns differ in purpose: teacher-student addresses the sim-to-real privileged-observation gap, while dual-system VLA addresses the speed-generality trade-off within a single deployed system rather than a training-time-versus-deployment-time distinction.

---

**Next Steps**

- Vision-Language-Action model architectures as the technical foundation underlying System 2 components in dual-system designs
- Diffusion Policy and action-generation architectures, relevant to System 1 execution modules using diffusion-based control (e.g., FiS-VLA)
- Hierarchical reinforcement learning and locomotion policy training's high-level/low-level control split as a conceptual precursor
- World models for robotics, particularly relevant to System 2 designs incorporating future-state imagination (e.g., StreamVLA)
- VLA inference acceleration techniques as an alternative or complementary approach to dual-system decomposition for addressing latency constraints
- Multi-task and generalist policy training's language-conditioning mechanisms underlying System 2 task interpretation
- Evaluation and benchmarking methodology for assessing dual-system architectures' speed/generality trade-off claims
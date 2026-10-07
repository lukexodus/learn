## Dual-System VLA Architecture Principles


### Overview

Dual-system Vision-Language-Action (VLA) architectures decouple a robot foundation model into two cooperating subsystems operating at different timescales, inspired by the idea that different parts of intelligence operate at different timescales — a "System 2" component performing slower, semantic, deliberative reasoning, and a "System 1" component performing fast, reactive, high-frequency motor control. This design directly addresses a fundamental tension identified across prior VLA approaches: the use of a large vision-language model is universal (broadly capable, language-grounded, generalizable) but not fast, while the use of dedicated visuomotor control policies is fast but not universal, lacking the broad semantic generalization a large pretrained model provides. Dual-system architectures resolve this dichotomy by assigning each requirement to a separately optimized subsystem rather than demanding a single network satisfy both simultaneously.

### The Core Architectural Split

#### System 2: Slow, Semantic Reasoning

System 2 is typically a multimodal vision-language model, often built on a pretrained, internet-scale-trained backbone, responsible for high-level scene understanding, language grounding, and task planning. In representative implementations, System 2 operates at a comparatively low frequency — for example, one prominent implementation runs System 2 as a 7-billion-parameter multimodal language model operating at roughly 7-9 Hz, reflecting that semantic reasoning about a scene and task does not need to be recomputed at the same rate as motor commands.

#### System 1: Fast, Reactive Control

System 1 is a smaller, fast, reactive visuomotor control module, receiving high-frequency sensory input (proprioception, images, sometimes point clouds) and producing continuous low-level actions at a rate suited to real-time robot control. In the same representative implementation, System 1 is substantially smaller in parameter count than System 2 — on the order of 80 million parameters — and runs at a much higher control frequency, reflecting the design principle that this component must prioritize speed and responsiveness over broad semantic reasoning capacity.

```mermaid
flowchart TD
    A["Camera images, language instruction"] --> B["System 2: multimodal VLM, low frequency"]
    B -->|"latent conditioning features"| C["System 1: fast visuomotor policy, high frequency"]
    D["Proprioception, high-frequency sensors"] --> C
    C --> E["Continuous low-level robot actions"]
    E -->|"executed on robot"| F["Environment"]
    F -->|"new observations"| A
    F -->|"new high-frequency sensor state"| D
```

**Key Points**

- This decoupled architecture allows each system to operate at its optimal timescale, avoiding the need for a single network to simultaneously satisfy both the broad generalization demands of semantic reasoning and the tight latency demands of closed-loop motor control.
- The frequency and parameter-count asymmetry between the two systems is a defining characteristic across dual-system implementations, though specific numeric values vary by system: System 2 is consistently the larger, slower, more semantically general component, while System 1 is consistently the smaller, faster, more control-specialized component.

### Inter-System Communication

#### Latent Conditioning

System 2 handles low-frequency inputs such as 2D images and language instructions and produces intermediate latent features that serve as conditioning information for System 1, rather than System 2 directly outputting robot actions itself. System 1, instead of being conditioned solely on these periodically updated high-level representations, additionally processes its own high-frequency inputs (which may include 3D point clouds, 2D images, and robot proprioceptive state) to produce stable and responsive actions — meaning System 1 combines a slowly-updated semantic conditioning signal from System 2 with its own continuously-updated sensory stream, rather than relying purely on System 2's periodic output.

#### Decoupling Enables Specialization

Decoupling enables each system to specialize: System 2 can focus on broad semantic and task-level reasoning without being constrained by real-time control latency requirements, while System 1 can be optimized purely for fast, precise, closed-loop motor execution conditioned on whatever semantic guidance System 2 has most recently provided.

### System 0: Extending the Dual-System Concept

#### Motivation for a Foundation Layer

At least one prominent implementation has extended the original two-system design with an additional foundation layer, System 0, situated beneath System 1 and System 2, with each system operating at its natural timescale. In this extended architecture, System 1 is reframed as an "all sensors in, all joints out" visuomotor policy: where the original two-system design had System 1 controlling only a subset of the robot (e.g., upper body only, reading from joint state and images), the extended version connects System 1 to all sensors and controls the entire robot, allowing this pixels-to-whole-body architecture to reason about the complete state of the robot and environment as a single coupled system, extending control to the entire robot — walking, manipulating, and balancing as one continuous system — rather than treating locomotion and manipulation as separately coordinated subsystems.

**Key Points**

- This three-layer extension (System 0, System 1, System 2) illustrates that the dual-system principle is not fixed at exactly two components; specific implementations have added additional layers to handle whole-body coordination or other capabilities the original two-tier split did not directly address.
- Extended full-body implementations have been reported to enable new classes of dexterity — extracting individual objects, performing precise fine manipulation despite self-occlusion, and similar capabilities — attributed to the unified pixels-to-whole-body control formulation. [Unverified: these specific capability claims are as reported by the developing organization in their own release materials, and independent verification of the described dexterity benchmarks is not established here.]

### Alternative Dual-System Implementations

#### Repurposed Transformer Blocks (Fast-in-Slow)

Rather than using entirely separate networks for System 1 and System 2, some approaches retain an intact vision-language model for System 2 reasoning while repurposing its final transformer blocks into a System 1 execution module — sharing underlying network weights between the two systems' early layers rather than training two fully independent networks from scratch, and using a dual-aware co-training strategy that combines a diffusion denoising objective (for continuous action generation in System 1) with an autoregressive objective (for discrete language/reasoning generation in System 2), enabling the shared architecture to support fast action generation while retaining System 2's multimodal reasoning capabilities.

```mermaid
flowchart TD
    A["Shared VLM backbone (early layers)"] --> B["System 2: intact VLM reasoning path"]
    A --> C["System 1: repurposed final transformer blocks"]
    B -->|"latent features, low frequency"| C
    D["High-frequency sensor input: point clouds, images, robot state"] --> C
    C -->|"diffusion denoising objective"| E["Continuous robot actions"]
    B -->|"autoregressive objective"| F["Language / discrete reasoning output"]
```

#### Value-Guided System-2 Thinking

Some dual-system approaches equip System 2 with more deliberate reasoning capability beyond a single forward pass, using mechanisms such as value-guided repeat sampling — generating multiple candidate high-level plans or action-chunk proposals and using a learned value estimate to select among them — combined with cascaded action denoising in System 1, aiming to give System 2 something closer to genuine deliberative "thinking" rather than a single fixed-latency semantic pass, connecting conceptually to embodied chain-of-thought reasoning approaches that have separately been shown to enable a VLA model to predict helpful intermediate reasoning text before choosing robot actions, improving generalization and performance.

#### Dual-System Architectures for Navigation

The dual-system principle has also been applied beyond manipulation to vision-language navigation, where System 2 (a large foundation model) performs grounding and high-level target selection while System 1 (a lightweight, diffusion-based or RGB-only policy model) transforms grounded targets into continuous low-level navigation control, connected through latent representations passed between the two systems — illustrating that the fast/slow decoupling principle generalizes across different robotic control domains (manipulation and navigation) rather than being specific to a single task category.

### Dual-System VLA Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 320">
<text x="370" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Dual-System VLA: Timescale Decoupling (svg_diagram)</text>
<rect x="60" y="60" width="260" height="100" rx="8" fill="#e8f0fe" stroke="#4285f4" stroke-width="2" />
<text x="190" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">System 2</text>
<text x="190" y="110" text-anchor="middle" font-size="11" fill="#555">Multimodal VLM</text>
<text x="190" y="127" text-anchor="middle" font-size="11" fill="#555">Low frequency (~Hz)</text>
<text x="190" y="144" text-anchor="middle" font-size="11" fill="#555">Semantic reasoning, planning</text>
<rect x="420" y="60" width="260" height="100" rx="8" fill="#fce8e6" stroke="#ea4335" stroke-width="2" />
<text x="550" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#1a1a1a">System 1</text>
<text x="550" y="110" text-anchor="middle" font-size="11" fill="#555">Reactive visuomotor policy</text>
<text x="550" y="127" text-anchor="middle" font-size="11" fill="#555">High frequency (~100s Hz)</text>
<text x="550" y="144" text-anchor="middle" font-size="11" fill="#555">Fast, precise motor control</text>
<line x1="320" y1="100" x2="420" y2="100" stroke="#333" stroke-width="2" marker-end="url(#ds1)" />
<text x="370" y="90" text-anchor="middle" font-size="10" fill="#666">latent</text>
<text x="370" y="118" text-anchor="middle" font-size="10" fill="#666">conditioning</text>
<rect x="230" y="220" width="280" height="50" rx="6" fill="#fff8e1" stroke="#f9ab00" stroke-width="1.5" />
<text x="370" y="250" text-anchor="middle" font-size="12" fill="#333">Each system operates at its own natural timescale</text>
<line x1="190" y1="160" x2="300" y2="220" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
<line x1="550" y1="160" x2="440" y2="220" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
</svg>

### Comparison to Single-System Generalist Policies

| Property | Dual-System VLA | Single-System Generalist Policy |
| --- | --- | --- |
| Representative examples | Helix, GR00T N1, Hume, FiS-VLA | $\pi_0$-style unified flow/diffusion policy |
| Reasoning/control separation | Explicit, architecturally separate subsystems | Implicit within a single network |
| Control frequency handling | High-frequency System 1 decoupled from low-frequency System 2 | Single network must satisfy both semantic and control-latency demands |
| Training complexity | Requires coordinating two objectives (e.g., autoregressive + diffusion) | Single training objective, potentially simpler to optimize end-to-end |
| Architectural inspiration | Explicit analogy to fast/slow cognitive processing | Not necessarily organized around this analogy |

**Key Points**

- As of published comparisons, state-of-the-art VLA models have employed either dual-system expert architectures combining a VLM and a diffusion or action decoder, or a single foundational generalist policy trained end-to-end without an explicit two-tier split; both design philosophies are actively pursued in current robot foundation model research rather than one having superseded the other. [Inference: the relative merits of dual-system versus unified single-system designs remain an active area of comparison across the field, and neither approach has been established as categorically superior across all tasks and deployment settings.]
- Dual-system architectures are explicitly motivated as a way to reconcile universality and speed, which prior single-component approaches (either a slow, universal VLM or a fast, narrow visuomotor policy alone) were understood to trade off against each other.

### Application to Robotics

#### Multi-Robot and Whole-Body Control

Dual-system architectures have been demonstrated operating a single set of model weights simultaneously across multiple physical robots collaborating on a shared long-horizon task, illustrating that the semantic reasoning captured in System 2 can generalize across robot instances of the same embodiment without per-robot retraining, since both robots share identical model weights while coordinating through their own local System 1 execution.

#### Onboard, Low-Power Deployment

At least one dual-system implementation has been reported to run entirely on embedded, low-power-consumption GPUs onboard the robot itself, without requiring continuous cloud connectivity — relevant to commercial deployment, latency, and privacy considerations, and made more tractable by System 1's comparatively small parameter count relative to System 2, since the high-frequency control loop does not need to repeatedly invoke the larger, more computationally expensive semantic reasoning component at the same rate.

#### Full-Body Dexterity and Long-Horizon Autonomy

Extended dual/triple-system implementations incorporating a System 0 foundation layer have been demonstrated performing continuous, multi-minute long-horizon tasks — such as walking to an appliance, manipulating objects, navigating across a room, and completing a multi-step household task — entirely from onboard sensors without human intervention, illustrating the architecture's application to extended autonomous operation rather than single, short manipulation episodes alone. [Unverified: this specific multi-minute autonomous task demonstration is as reported by the developing organization's own release materials.]

### Worked Example: Simplified Dual-System Inference Loop (Pseudocode)

```python
class DualSystemVLA:
    def __init__(self, system2_vlm, system1_policy, s2_update_interval_steps):
        self.system2 = system2_vlm
        self.system1 = system1_policy
        self.s2_interval = s2_update_interval_steps
        self.latent_conditioning = None
        self.step_count = 0

    def step(self, images, language_instruction, proprioception, high_freq_sensors):
        # System 2 runs at a much lower frequency than System 1
        if self.step_count % self.s2_interval == 0:
            self.latent_conditioning = self.system2.encode(images, language_instruction)

        # System 1 runs every control step, combining slow conditioning with fresh sensor data
        action = self.system1.predict_action(
            latent_conditioning=self.latent_conditioning,
            proprioception=proprioception,
            high_freq_sensors=high_freq_sensors
        )

        self.step_count += 1
        return action
```

**Key Points**

- `s2_update_interval_steps` illustrates the frequency asymmetry between the two systems: System 2's `encode` call is invoked only periodically, while System 1's `predict_action` call is invoked every control timestep, reflecting the general dual-system design principle rather than any single implementation's exact numeric frequencies.
- This simplified loop omits training-time details such as the dual-aware co-training strategy combining diffusion and autoregressive objectives discussed above; the inference-time structure shown here is illustrative of the general conditioning pattern across dual-system implementations rather than a specific published system's exact interface.
- Actual latency, update frequency, and conditioning mechanism details vary substantially across specific dual-system implementations and are generally not fully disclosed for closed-source systems.

### Limitations

- **Coordination complexity**: training two subsystems with different objectives (e.g., autoregressive language/reasoning loss for System 2, diffusion denoising loss for System 1) to work coherently together adds optimization complexity relative to a single unified training objective.
- **Latency of System 2 updates**: because System 2 operates at a comparatively low frequency, System 1 must operate correctly using semantic conditioning that may be several control steps stale, which could be relevant for tasks requiring rapid changes in high-level task understanding.
- **Limited independent verification for closed-source systems**: several prominent dual-system implementations (such as Helix) are closed-source without a publicly available research paper providing full architectural and training detail, meaning claims about their specific capabilities and performance rely on the developing organization's own released materials rather than independently reproducible published results. [Unverified: this is a general limitation of evaluating claims about closed-source commercial systems rather than a criticism specific to any one implementation.]
- **No settled consensus on optimal system count or split**: the field has explored two-system, three-system (with System 0), and fully unified single-system designs, and the relative advantages of each remain an active area of comparison rather than a converged architectural standard.

### Related Topics

- Diffusion policies for manipulation and action chunking transformer policies as System 1-style fast action-generation components
- Vision-language-action models and generalist robot foundation models more broadly
- Demonstration learning across robot embodiments and cross-embodiment co-training for VLA pretraining
- Embodied chain-of-thought reasoning for improving VLA generalization
- Behavior cloning fundamentals as the underlying imitation learning paradigm for training action-generation modules
- Sim2Real transfer considerations for deploying dual-system architectures on physical hardware
- Humanoid whole-body control and full-body autonomy architectures
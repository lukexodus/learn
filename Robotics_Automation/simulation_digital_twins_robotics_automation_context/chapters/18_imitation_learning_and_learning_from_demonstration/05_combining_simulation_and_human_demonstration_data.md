## Combining Simulation and Human Demonstration Data


### Motivation for Hybrid Data Pipelines

Real-world human demonstrations and simulation-generated data offer complementary strengths and weaknesses that neither source alone resolves: human teleoperation data captures realistic, natural strategies and genuine hardware/perception characteristics but is expensive and slow to collect at scale, while simulation data can be generated cheaply and at massive scale with automatic labeling but suffers from the sim-to-real gap in dynamics, perception, and contact modeling. Combining both sources into a unified training pipeline aims to inherit simulation's scale and automation while grounding the policy in real-world data characteristics that simulation cannot fully replicate.

**Key Points**

- This is fundamentally a data-engineering and domain-adaptation problem layered on top of the imitation learning and RL techniques covered elsewhere in this curriculum, rather than a distinct algorithm family — the same behavior cloning, diffusion policy, or RL fine-tuning methods apply, but operate over a carefully constructed mixed or bridged dataset.
- The specific combination strategy chosen depends heavily on task type: strategies effective for bridging visual domain gaps (relevant to vision-based manipulation) differ substantially from strategies for bridging dynamics gaps (relevant to contact-rich or locomotion tasks).

---

### Categories of Combination Strategies

| Strategy | Core Idea | Primary Use Case |
| --- | --- | --- |
| Co-training (mixed-batch training) | Train jointly on both sim and real data in the same training loop | Generalist policies, VLA-style models |
| Sim-to-real transfer + real fine-tuning | Pretrain in simulation, fine-tune on smaller real demonstration set | Manipulation/locomotion with limited real data |
| Real-to-sim + simulation-based RL refinement | Reconstruct real scenes/objects in simulation, refine via RL, deploy | Object-specific manipulation, digital twin pipelines |
| Domain randomization as a bridging mechanism | Randomize simulation to cover real-world variation implicitly | Any sim-trained policy intended for real deployment |
| Domain adaptation (visual/dynamics) | Explicitly transform sim data toward real appearance/dynamics, or vice versa | Vision-based policies with severe visual domain gap |
| Simulation as demonstration augmentation | Generate synthetic demonstrations to augment a smaller real dataset | Data-scarce tasks with a reasonably accurate simulator |

---

### Co-Training on Mixed Simulation and Real Data

Co-training trains a single policy jointly on batches drawn from both simulation and real demonstration datasets within the same training loop, rather than treating them as sequential pretraining/fine-tuning stages.

$$\mathcal{L}(\theta) = \lambda \cdot \mathbb{E}_{(s,a)\sim\mathcal{D}_{sim}}\left[\mathcal{L}_{BC}(\theta; s,a)\right] + (1-\lambda) \cdot \mathbb{E}_{(s,a)\sim\mathcal{D}_{real}}\left[\mathcal{L}_{BC}(\theta; s,a)\right]$$

where $\lambda$ is a mixing ratio controlling the relative weight/sampling frequency of simulation vs. real data batches, typically tuned as a hyperparameter or scheduled over training.

**Key design considerations:**

- **Domain labeling/conditioning**: some architectures explicitly condition on a domain indicator (sim vs. real) as an auxiliary input, allowing the shared network to learn domain-invariant features while still permitting domain-specific adjustments where needed.
- **Sampling ratio scheduling**: a common pattern samples predominantly from simulation early in training (leveraging its scale for broad feature learning) and shifts toward a higher real-data proportion later in training (grounding the policy in real-world specifics) — analogous in spirit to curriculum learning.
- **Batch composition**: mixed-domain batches (both sim and real examples in every training batch) versus alternating pure-domain batches represent different gradient-noise and domain-interference trade-offs, with mixed batches generally providing more stable gradient estimates.

```mermaid
flowchart TD
    A[Simulation Dataset<br/>Large-scale, automated] --> C[Mixed Training Batch]
    B[Real Demonstration Dataset<br/>Smaller, teleoperated] --> C
    C --> D[Shared Policy Network]
    D --> E[Behavior Cloning / RL Loss]
    E --> D
    E --> F[Domain-Conditioning Signal<br/>optional]
```

**Key Points**

- Co-training is reported to improve generalization specifically by exposing the policy to a broader distribution of visual and dynamics variation than either data source alone would provide, though the magnitude of benefit is dataset- and task-composition-dependent and should not be treated as a fixed universal gain. [Fact with dataset-dependent magnitude — this pattern is documented in RT-2-style co-training work, though specific reported improvements are tied to their original evaluation setup.]
- A risk of naive co-training is **negative transfer** from simulation artifacts (unrealistic textures, simplified contact dynamics) leaking into real-world policy behavior if the mixing ratio or domain-conditioning is not carefully managed — this mirrors the negative-transfer concern in multi-task RL, applied here across data domains rather than task identities.

---

### Sequential Sim-Pretrain, Real-Fine-Tune Pipelines

A common and comparatively simpler pattern trains a policy predominantly in simulation (leveraging cheap, large-scale rollout generation), then fine-tunes on a smaller real demonstration dataset to correct for residual sim-to-real gaps.

**Pipeline stages:**

1. **Simulation pretraining**: train via RL (with domain randomization) or BC on simulation-generated demonstrations, establishing broad task competence at low cost.
2. **Real-world fine-tuning**: continue training (typically at a reduced learning rate) on a smaller set of real teleoperated demonstrations, adapting the policy to real sensor characteristics, actuator dynamics, and any residual visual domain gap.
3. **Validation**: evaluate on held-out real trials to confirm the fine-tuning stage improved rather than degraded real-world performance (catastrophic forgetting of simulation-learned competence is a known risk of naive fine-tuning).

**Key Points**

- This sequential pattern is architecturally simpler to implement than joint co-training (no need for careful batch-mixing or domain-conditioning design), but carries a risk of **catastrophic forgetting**, where fine-tuning on a small real dataset degrades capabilities learned broadly during simulation pretraining — mitigated via techniques such as a reduced fine-tuning learning rate, partial layer freezing, or interleaving a small amount of simulation data during the fine-tuning stage (effectively a lightweight form of co-training).
- The relative dataset size asymmetry (large simulation dataset, small real dataset) makes this setting structurally similar to standard transfer learning in computer vision (large-scale pretraining followed by small-dataset fine-tuning), and analogous best practices (lower fine-tuning learning rates, careful learning-rate scheduling) are commonly applied.

---

### Real-to-Sim Reconstruction

Rather than relying on generic simulated environments, **real-to-sim** pipelines reconstruct specific real-world scenes, objects, or robot configurations within simulation (via 3D scanning, photogrammetry, or neural reconstruction techniques such as NeRF/3D Gaussian Splatting), enabling simulation-based RL refinement or synthetic demonstration generation that closely matches a specific deployment scenario rather than a generic randomized environment.

**Pipeline pattern:**

1. Capture the real object/scene geometry and appearance (multi-view imaging, depth sensing, or neural scene reconstruction).
2. Import the reconstructed asset into a physics simulator, calibrating mass/friction/contact parameters where possible.
3. Generate synthetic demonstrations or run RL refinement within this scene-specific simulation.
4. Deploy the resulting policy (or use it to generate additional synthetic training data) targeting the specific real scenario the simulation was built to match.

```mermaid
flowchart LR
    A[Real Scene/Object<br/>3D Scan or Neural Reconstruction] --> B[Simulated Asset<br/>Geometry + Estimated Physical Params]
    B --> C[Simulation-based RL/Demo Generation]
    C --> D[Scene-Specific Policy or<br/>Synthetic Demonstration Dataset]
    D --> E[Deploy or Merge with Real Dataset]
```

**Key Points**

- Real-to-sim reconstruction trades the generality of randomized simulation (which aims to cover a wide distribution of possible real-world conditions) for higher fidelity to one specific real scenario, making it well-suited to tasks with a narrower, well-characterized deployment target (e.g., a fixed warehouse pick station) rather than broad open-world generalization.
- Neural scene reconstruction techniques (NeRF, 3D Gaussian Splatting) for generating simulation-ready assets from real captures are an active and rapidly evolving area; specific tooling and fidelity benchmarks should be verified against current documentation given the pace of development in this subfield. [Unverified/recent — this is an actively evolving technical area; treat specific tool capabilities as needing verification against current sources.]

---

### Domain Randomization as an Implicit Bridging Mechanism

Domain randomization (covered in depth in locomotion and manipulation RL contexts) can itself be understood as a strategy for combining simulation and real-world data *implicitly*: rather than explicitly mixing real data into training, DR trains the policy to be robust across a distribution of simulated conditions wide enough to (hopefully) contain the true real-world configuration as one sample from that distribution.

$$\phi \sim \mathcal{U}(\phi_{min}, \phi_{max}), \quad \text{trained such that } \pi_\theta \text{ performs well } \forall \phi \in [\phi_{min}, \phi_{max}]$$

**Key Points**

- DR and explicit sim+real data combination (co-training, fine-tuning) are complementary rather than mutually exclusive strategies: a policy can be trained with DR in simulation *and* subsequently fine-tuned on real demonstrations, combining the implicit robustness of DR with explicit real-world grounding from actual demonstration data.
- DR's implicit bridging approach requires no real data collection at all (a significant practical advantage), but its effectiveness is bounded by how well the randomization ranges actually cover true real-world variation — a gap that explicit real-data incorporation directly addresses by construction.

---

### Explicit Domain Adaptation Techniques

When the visual or dynamics gap between simulation and reality is severe enough that randomization alone is insufficient, explicit domain adaptation techniques transform data from one domain toward the other:

- **Visual domain adaptation (image translation)**: GAN-based approaches (e.g., CycleGAN-style unpaired image translation) transform simulated rendered images toward a more photorealistic, real-camera-like appearance (or vice versa), reducing the visual distribution gap a vision-based policy must generalize across.
- **System identification for dynamics adaptation**: real-world trajectory data is used to estimate simulation physical parameters (mass, friction, actuator characteristics) that best explain observed real robot behavior, narrowing the simulator's dynamics gap in a targeted, measurement-driven way rather than relying purely on wide randomization.
- **Feature-level domain adaptation**: rather than transforming raw sensory input, an adversarial domain-confusion loss encourages the policy's learned feature representations to be domain-invariant (indistinguishable between sim and real), a technique adapted from broader domain adaptation literature in computer vision.

**Key Points**

- System identification directly informs domain randomization design: rather than guessing plausible randomization ranges, real-world measurement narrows and centers those ranges around empirically validated parameter values, improving the efficiency of the randomization (narrower ranges around correct values, rather than wide ranges attempting to blindly cover unknown true parameters).
- Visual domain adaptation via image translation carries its own risk: a GAN-based translator can introduce its own artifacts or fail to generalize to novel scene configurations not represented in its own training data, meaning the domain-adaptation step itself requires validation rather than being treated as a fully solved preprocessing utility.

---

### Simulation as Demonstration Augmentation

When real demonstration data is scarce (a common constraint given the cost of teleoperation), simulation can generate synthetic demonstrations to augment a small real dataset, using either a scripted/planner-based expert or a policy already trained on the available real data to bootstrap additional simulated trajectories.

**Pattern:**

1. Collect a small set of real teleoperated demonstrations.
2. Train an initial policy or reward model from this small dataset.
3. Use this initial competence to generate additional demonstrations in simulation, either via the trained policy itself (self-generated data, filtered for quality/success) or via a scripted expert calibrated to match the real demonstration style.
4. Combine the augmented synthetic dataset with the original real data for final policy training.

**Key Points**

- This bootstrapping pattern is conceptually related to semi-supervised learning (using a model trained on limited labeled data to generate additional pseudo-labeled data), applied here to the demonstration-collection problem rather than classification.
- Quality filtering of self-generated synthetic demonstrations is essential, since a policy-generated demonstration is only as good as the current policy's competence — including low-quality or failed synthetic trajectories in the augmented dataset risks reinforcing the very weaknesses the augmentation was intended to correct.

---

### Evaluation Considerations for Hybrid Pipelines

Evaluating policies trained on combined sim+real data requires care to avoid conflating genuine generalization improvement with dataset-composition artifacts:

- **Ablation across data sources**: comparing sim-only, real-only, and combined training explicitly isolates the marginal contribution of each data source, following the same ablation rigor (multi-seed, consistent evaluation protocol) applicable to any RL/IL ablation study.
- **Real-world-only final evaluation**: regardless of training data composition, final evaluation should be conducted on real hardware trials (or, at minimum, held-out real data) to avoid the confound of a policy appearing to generalize well within simulation-heavy training data while failing to transfer to genuine real-world deployment.
- **Domain-stratified reporting**: reporting success rate separately for sim-like conditions versus genuinely novel real-world conditions helps distinguish memorization of the simulation distribution from true cross-domain generalization.

**Key Points**

- The evaluation rigor requirements established for general RL/IL policy benchmarking (multi-seed statistics, held-out condition specification, failure mode breakdown) apply directly to hybrid sim+real pipelines, with the additional requirement of explicitly reporting the training data composition (sim/real ratio, dataset sizes per source) as part of the methodology, since this composition is itself a key experimental variable.

---

**Next Steps**

- Domain randomization design and Automatic Domain Randomization (ADR) as covered in manipulation and locomotion RL
- System identification techniques for narrowing simulation-to-real dynamics gaps
- Neural scene reconstruction (NeRF, 3D Gaussian Splatting) for real-to-sim asset generation
- Vision-Language-Action model co-training methodology (Open X-Embodiment, RT-2 style pipelines)
- GAN-based visual domain adaptation (CycleGAN-style sim-to-real image translation)
- Behavior cloning fundamentals and covariate shift as it applies to mixed-domain training data
- Evaluation and benchmarking methodology for cross-domain generalization claims
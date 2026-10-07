## Diffusion Policies for Manipulation

### Overview

Diffusion policies formulate a robot's visuomotor control policy as a conditional denoising diffusion process, representing the action (or a short sequence of future actions) as the output of an iterative denoising procedure conditioned on observed state, rather than as a single direct regression or classification output as in standard behavior cloning. Introduced by Chi et al., Diffusion Policy consistently outperformed existing state-of-the-art robot learning methods across 15 tasks from four different robot manipulation benchmarks, with an average success-rate improvement of 46.9%. This approach directly addresses the multimodality limitations of simpler behavior cloning architectures (refer to Behavior Cloning Fundamentals, which discusses how deterministic policy heads can poorly average over multiple valid demonstrated behaviors), while also improving training stability relative to some alternative generative formulations. [arXiv](https://arxiv.org/html/2303.04137v5)

### Core Formalism

#### Diffusion Models as Policies

Diffusion Policy formulates visuomotor robot policies as Denoising Diffusion Probabilistic Models (DDPMs). Rather than directly outputting an action, the network is trained to model the conditional distribution over actions (or action sequences) given the current observation, by learning to reverse a gradual noising process applied to expert-demonstrated actions during training. [Sage Journals](https://journals.sagepub.com/doi/full/10.1177/02783649241273668)

#### The Denoising Process

During training, a demonstrated action sequence $a_0$ has Gaussian noise progressively added across $K$ diffusion timesteps, producing increasingly noisy versions $a_1, a_2, \ldots, a_K$. The network $\epsilon_\theta$ is trained to predict the noise that was added at each step, conditioned on the current observation $o$ and diffusion timestep $k$:

$$\mathcal{L} = \mathbb{E}_{a_0, k, \epsilon}\left[\left\|\epsilon - \epsilon_\theta(a_k, o, k)\right\|^2\right]$$

At inference time, the process runs in reverse: starting from pure Gaussian noise, the network iteratively denoises across $K$ steps conditioned on the current observation, converging on a predicted action sequence:

$$a_{k-1} = \alpha_k \left(a_k - \gamma_k \, \epsilon_\theta(a_k, o, k)\right) + \sigma_k \, \mathcal{N}(0, I)$$

where $\alpha_k$, $\gamma_k$, and $\sigma_k$ are schedule-dependent coefficients from the underlying DDPM formulation. This formulation yields powerful advantages when used for robot policies, including gracefully handling multimodal action distributions and being suitable for high-dimensional action spaces. [arXiv](https://arxiv.org/html/2303.04137v5)

```mermaid
flowchart TD
    A["Start: sample pure Gaussian noise a_K"] --> B["Condition on current observation o and timestep k"]
    B --> C["Network ε_θ predicts noise at step k"]
    C --> D["Denoise: a_k-1 = f(a_k, predicted noise)"]
    D --> E{"k = 0?"}
    E -->|No| B
    E -->|Yes| F["Output final denoised action sequence a_0"]
    F --> G["Execute first actions via receding horizon control"]
```

### Why Diffusion Handles Multimodality Well

#### The Multimodal Demonstration Problem

Manipulation demonstrations frequently contain genuinely multiple valid behaviors for the same observed state — for example, approaching an object from either the left or right side to avoid an obstacle. Compared to other policy learning methods, diffusion policy learns multi-modal policies very well; in a pushing task, diffusion policy successfully learns to push an object in two directions, while other methods struggle, since a deterministic regression head tends to output an average of the two valid modes — often corresponding to no valid action at all (e.g., pushing straight through an obstacle rather than committing to either side). [Medium](https://medium.com/correll-lab/diffusion-policy-applying-diffusion-model-to-policy-learning-8ee16fc056bb)

#### Comparison to Other Generative Policy Heads

**Key Points**

- Mixture Density Networks can represent multimodal distributions but are known to suffer training instability with a moderate-to-large number of modes, a limitation diffusion models largely avoid due to their iterative refinement formulation rather than direct parametric mixture prediction.
- Relative to more recent single-step generative alternatives (e.g., Implicit Maximum Likelihood Estimation-based or flow-matching-based policies), Diffusion Policy tends to bias towards one mode when near a decision boundary, while some alternative approaches such as Flow Matching can collapse modes entirely, producing averaged and unimodal trajectories — indicating that multimodality handling quality varies meaningfully across generative policy architectures rather than being a property automatically guaranteed by any generative formulation. [Inference: this specific mode-collapse comparison is drawn from one benchmark study and may not generalize identically across all manipulation task distributions.] [arXiv](https://arxiv.org/html/2502.12371v2)

### Architectural Components

#### Network Backbone: Temporal U-Net

The most frequently employed architecture for diffusion-based manipulation policies is a Temporal U-Net, first introduced by Janner et al. in the Diffuser algorithm for robotics tasks, adapting the U-Net architecture originally developed for image generation by replacing two-dimensional spatial convolutions with one-dimensional temporal convolutions. Chi et al. further adapted this temporal U-Net specifically for their CNN-based Diffusion Policy formulation for robotic manipulation. [arXiv](https://arxiv.org/html/2504.08438v1)[arXiv](https://arxiv.org/html/2504.08438v1)

#### Observation Conditioning via FiLM

To ensure temporal consistency, the diffusion process is conditioned on a history of observations using feature-wise linear modulation (FiLM). This conditioning mechanism injects observation features into the denoising network at multiple layers by modulating intermediate activations, allowing the network to condition its noise prediction on visual and proprioceptive context throughout the denoising process rather than only at the input layer. [arXiv](https://arxiv.org/html/2504.08438v1)

#### Alternative Backbone: Transformer-Based Diffusion

Chi et al. also incorporated techniques such as receding horizon control and time-series diffusion transformers to adapt the policy for high-dimensional action spaces, resulting in more stable training. A transformer-based denoising network offers an alternative to the CNN-based temporal U-Net, potentially better suited to capturing longer-range temporal dependencies in the action sequence, at the cost of different training stability and compute characteristics. [arxiv](https://arxiv.org/pdf/2408.11537)

#### Diffusion Policy Architecture Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 340">
<text x="370" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Diffusion Policy Training and Inference (svg_diagram)</text>
<rect x="30" y="60" width="160" height="60" rx="6" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="110" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">Observation history</text>
<text x="110" y="103" text-anchor="middle" font-size="11" fill="#555">image + proprioception</text>
<rect x="230" y="60" width="160" height="60" rx="6" fill="#fef7e0" stroke="#f9ab00" stroke-width="1.5" />
<text x="310" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">Visual encoder</text>
<text x="310" y="103" text-anchor="middle" font-size="11" fill="#555">CNN feature extractor</text>
<rect x="430" y="60" width="180" height="60" rx="6" fill="#e6f4ea" stroke="#34a853" stroke-width="1.5" />
<text x="520" y="85" text-anchor="middle" font-size="12" fill="#1a1a1a">FiLM conditioning</text>
<text x="520" y="103" text-anchor="middle" font-size="11" fill="#555">injected into denoising net</text>
<rect x="230" y="180" width="180" height="60" rx="6" fill="#fce8e6" stroke="#ea4335" stroke-width="1.5" />
<text x="320" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Temporal U-Net /</text>
<text x="320" y="223" text-anchor="middle" font-size="11" fill="#555">Transformer denoiser ε_θ</text>
<rect x="450" y="180" width="180" height="60" rx="6" fill="#f3e8fd" stroke="#a142f4" stroke-width="1.5" />
<text x="540" y="205" text-anchor="middle" font-size="12" fill="#1a1a1a">Iterative denoising</text>
<text x="540" y="223" text-anchor="middle" font-size="11" fill="#555">K steps, noise → action</text>
<line x1="190" y1="90" x2="230" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#dp1)" />
<line x1="390" y1="90" x2="430" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#dp1)" />
<line x1="520" y1="120" x2="520" y2="180" stroke="#333" stroke-width="1.5" marker-end="url(#dp1)" />
<line x1="450" y1="210" x2="410" y2="210" stroke="#333" stroke-width="1.5" marker-end="url(#dp1)" />
<rect x="30" y="270" width="580" height="50" rx="6" fill="#fff8e1" stroke="#f9ab00" stroke-width="1" />
<text x="320" y="300" text-anchor="middle" font-size="12" fill="#333">Output: action chunk, executed via receding horizon control</text>
<line x1="540" y1="240" x2="320" y2="270" stroke="#333" stroke-width="1.5" marker-end="url(#dp1)" />
</svg>

### Action Sequence Prediction and Receding Horizon Control

#### Predicting Chunks Rather Than Single Actions

Trajectories are mostly predicted in subsequences, with a receding horizon, an approach used by Diffusion Policy among other methods. Rather than predicting a single next action, the network outputs a short sequence of future actions (an "action chunk"), of which only the first several are executed on the robot before replanning with a fresh denoising pass conditioned on the newly observed state. [arXiv](https://arxiv.org/html/2504.08438v1)

**Key Points**

- Predicting action chunks rather than single-step actions reduces high-frequency compounding error, following the same rationale discussed for Action Chunking with Transformers in Behavior Cloning Fundamentals, since committing to a smoother multi-step sequence is less prone to per-step jitter that can push the robot off the training distribution.
- Receding horizon execution (executing only a prefix of the predicted chunk before replanning) allows the policy to incorporate updated observations relatively frequently, balancing the smoothness benefit of chunk prediction against the responsiveness benefit of frequent replanning.
- The specific chunk length and execution horizon are tunable hyperparameters that trade off computational cost (denoising is run less frequently with longer chunks) against responsiveness to new observations.

### Training Data Requirements

**Key Points**

- Diffusion Policy is trained via behavior cloning on collected demonstration data (typically teleoperated), inheriting the same demonstration collection considerations discussed in Behavior Cloning Fundamentals, but with a generative denoising objective in place of direct regression or classification loss.
- On a bimanual egg-beater manipulation task, Diffusion Policy achieved a 55% success rate over 20 trials when trained using 210 demonstrations, illustrating that dataset sizes in the low hundreds of demonstrations are a representative order of magnitude for moderately complex bimanual manipulation tasks, though required dataset size varies by task complexity. [Inference: this single reported figure is task-specific and should not be treated as a general rule for required demonstration counts across all manipulation tasks.] [Sage Journals](https://journals.sagepub.com/doi/full/10.1177/02783649241273668)

### Extensions and Variants

#### 3D Diffusion Policies

Point-cloud or other 3D-representation-conditioned variants of diffusion policy (3D Diffusion Policy, Equivariant Diffusion Policy) condition the denoising process on 3D scene representations rather than 2D RGB images, aiming for improved spatial generalization and, in some variants, built-in equivariance to spatial transformations of the scene.

#### Hierarchical and Language-Conditioned Diffusion Policies

HDP integrates diffusion policies into a high-level planning agent for multi-task robotic manipulation, while other approaches such as MDT and related methods advance multimodal policy learning by incorporating language instructions alongside visual and proprioceptive conditioning, extending the policy to follow varied natural-language task specifications rather than being trained for a single fixed task. [arxiv](https://arxiv.org/pdf/2408.11537)

#### Diffusion Policies in Offline Reinforcement Learning

Decision Diffuser and Diffusion-QL pioneered the integration of diffusion policies into offline reinforcement learning, revealing that this approach yields a highly expressive policy representation that surpasses traditional policy formats, extending the diffusion policy concept beyond pure imitation learning into settings where a reward signal from a fixed offline dataset is also available for policy improvement. [arxiv](https://arxiv.org/pdf/2408.11537)

#### Faster Inference Alternatives

Because standard DDPM-based sampling requires many iterative denoising steps at inference time, several works target inference speed: BESO facilitates rapid inference in diffusion policies by decoupling score model learning from the sampling process, and consistency-model-based approaches aim to collapse the iterative denoising process into fewer steps. More recent single-step generative approaches report substantially improved inference speed compared to Diffusion Policy — for example, one generator-based architecture reports a 97.3% inference speed improvement over Diffusion Policy while outperforming single-step Flow Matching alternatives, illustrating that inference latency is an active area of improvement relative to the original multi-step DDPM formulation. [Inference: specific speedup percentages are reported by individual papers under their own benchmark conditions and may not transfer identically to all deployment settings.] [arxiv](https://arxiv.org/pdf/2408.11537)[arXiv](https://arxiv.org/html/2502.12371v2)

### Application to Robotics

#### Suitability for Fine-Grained Manipulation

Diffusion policies have been demonstrated on manipulation tasks requiring fine motor precision and handling of deformable or granular materials — the original paper designs a sauce pouring and spreading task, where diffusion policy handles complex sauce manipulation robustly, illustrating applicability beyond simple rigid-object pick-and-place to tasks with continuous, hard-to-specify success criteria. [Medium](https://medium.com/correll-lab/diffusion-policy-applying-diffusion-model-to-policy-learning-8ee16fc056bb)

#### Role in Robotics Foundation Models

Diffusion policy serves as a building block for robotics foundation models, with diffusion-based action heads increasingly adopted as the action-generation component within larger vision-language-action model architectures that combine large pretrained visual and language backbones with a diffusion-based policy head for final action output. [arxiv](https://arxiv.org/pdf/2505.05787)

#### Real-World Deployment Considerations

**Key Points**

- Inference-time computational cost from iterative denoising is a relevant deployment consideration for robots with high control-frequency requirements, motivating the faster-inference variants discussed above when low-latency control is needed.
- As with behavior cloning generally, diffusion policies trained purely via imitation remain bounded by demonstration quality and can still exhibit distribution shift outside the demonstrated state distribution, since the generative denoising formulation improves multimodal action representation but does not by itself solve the compounding-error problem discussed in Dataset Aggregation Methods.

### Comparative Summary: Diffusion Policy vs. Other Manipulation Policy Architectures

| Property | Deterministic MLP/CNN | Mixture Density Network | Diffusion Policy |
| --- | --- | --- | --- |
| Multimodal action handling | Poor (averages modes) | Moderate (can be unstable with many modes) | Strong |
| Inference cost | Low (single forward pass) | Low (single forward pass) | Higher (iterative denoising, unless accelerated) |
| Training stability | High | Moderate | Generally high |
| Typical demonstration scale | Low-to-moderate | Moderate | Moderate-to-high, task-dependent |

### Worked Example: Simplified Diffusion Policy Training Step (Pseudocode)

```python
import torch
import torch.nn as nn

class DiffusionPolicyNet(nn.Module):
    def __init__(self, action_dim, obs_feature_dim, horizon):
        super().__init__()
        # Simplified stand-in for a temporal U-Net or transformer denoiser
        self.denoiser = TemporalUNet(action_dim, obs_feature_dim, horizon)

    def forward(self, noisy_actions, obs_features, diffusion_timestep):
        # Predict the noise added at this diffusion timestep, conditioned on observation
        return self.denoiser(noisy_actions, obs_features, diffusion_timestep)


def training_step(policy_net, obs_encoder, batch, noise_scheduler):
    obs_features = obs_encoder(batch["observations"])   # FiLM-style conditioning features
    clean_actions = batch["action_sequences"]

    noise = torch.randn_like(clean_actions)
    timesteps = torch.randint(0, noise_scheduler.num_steps, (clean_actions.shape[0],))
    noisy_actions = noise_scheduler.add_noise(clean_actions, noise, timesteps)

    predicted_noise = policy_net(noisy_actions, obs_features, timesteps)
    loss = nn.functional.mse_loss(predicted_noise, noise)
    return loss
```

**Key Points**

- `noise_scheduler.add_noise` implements the forward diffusion process (progressively corrupting the clean expert action sequence), following standard DDPM training procedure.
- At inference, this trained network is used in the reverse direction (iterative denoising from pure noise) rather than in this forward training configuration; the two use the same network weights but different computational graphs.
- Actual training stability, sample efficiency, and resulting manipulation success rate from this pattern will vary depending on visual encoder choice, action chunk horizon, noise schedule, and dataset size and quality, consistent with the benchmark-dependent results discussed above.

### Limitations

- **Inference latency**: standard multi-step DDPM sampling is computationally heavier at inference time than a single forward pass through a deterministic or simple generative policy head, a limitation actively addressed by faster-sampling variants (BESO, consistency models, single-step generative alternatives).
- **Still bounded by demonstration data**: as a behavior-cloning-based method, diffusion policy inherits the fundamental ceiling of demonstration quality and coverage; it improves multimodal representation but does not eliminate distribution shift.
- **Implementation and tuning complexity**: relative to a simple MLP regression head, diffusion policies require tuning of the noise schedule, number of diffusion steps, network backbone (U-Net vs. transformer), and action chunk horizon, adding design surface area compared to simpler behavior cloning architectures.
- **Benchmark-specific performance claims**: reported success-rate improvements and comparative advantages over alternative architectures are measured on specific published benchmarks and task sets; the magnitude of improvement on a novel, unbenchmarked robotic task is not guaranteed to match published figures.

### Related Topics

- Behavior cloning fundamentals and the distribution shift problem
- Action Chunking with Transformers (ACT) as an alternative multimodal-capable policy architecture
- Dataset aggregation methods (DAgger) for addressing distribution shift in generative policies
- Inverse reinforcement learning and adversarial imitation learning as alternative demonstration-based paradigms
- Vision-language-action models and robotics foundation models
- Offline reinforcement learning with diffusion-based policy representations (Decision Diffuser, Diffusion-QL)
- 3D scene representation learning for manipulation (point clouds, 3D diffusion policies)
- Sim2Real transfer considerations for generative visuomotor policies
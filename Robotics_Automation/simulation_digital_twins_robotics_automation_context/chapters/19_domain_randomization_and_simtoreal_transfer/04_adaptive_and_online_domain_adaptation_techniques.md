## Adaptive and Online Domain Adaptation Techniques


### Motivation and Distinction from Static Approaches

Adaptive and online domain adaptation techniques address a limitation shared by both fixed-range domain randomization and one-time offline system identification: neither approach accounts for conditions that change *during deployment* or that were not anticipated at training time. Where domain randomization trains robustness to a pre-specified distribution and offline SysID calibrates simulation parameters once before training, adaptive and online techniques adjust the policy's behavior, its internal state estimate, or the underlying simulation parameters **during actual operation**, in response to real-time evidence about the current deployment conditions.

$$\hat{\phi}_t = g_\psi(\tau_{1:t}), \quad a_t \sim \pi_\theta(a_t \mid o_t, \hat{\phi}_t)$$

where $\hat{\phi}_t$ is an online estimate of relevant context/dynamics parameters inferred from the trajectory observed so far, rather than a fixed value assumed throughout deployment.

**Key Points**

- This category directly addresses a structural limitation of static domain randomization: a policy trained to be robust across a wide *fixed* distribution may be more conservative than necessary at any given deployment instant, since it cannot specialize to the specific (unknown but potentially inferable) conditions actually present — online adaptation aims to recover some of this lost specialization without sacrificing the safety net of trained-in robustness.
- Adaptive techniques are particularly relevant for real-world deployment scenarios involving genuinely time-varying conditions (actuator wear over a robot's operational lifetime, changing payload across different task instances, seasonal/environmental variation in outdoor robotics) that a single fixed randomization distribution or one-time SysID calibration cannot fully capture.

---

### Rapid Motor Adaptation (RMA) and Implicit Context Inference

**Rapid Motor Adaptation** is a widely adopted architectural pattern (originally demonstrated in legged locomotion, e.g., Kumar et al.'s RMA for quadruped locomotion) that trains a policy to implicitly infer environment/dynamics context from a short history of proprioceptive observations, adapting its behavior online without any explicit parameter estimation module.

**Two-phase training pattern:**

1. **Phase 1 — Base policy training with privileged encoder**: train a policy conditioned on both proprioceptive observations and a privileged environment encoding $z = \mu(\phi)$ (a learned compressed representation of the true, simulation-only randomized parameters $\phi$), using standard RL with domain randomization.
2. **Phase 2 — Adaptation module training**: train a separate adaptation module $\hat{z} = f_\psi(\tau_{1:t}^{prop})$ to predict the privileged encoding $z$ from a window of recent proprioceptive history alone, via supervised regression against the Phase 1 encoder's output — at deployment, this adaptation module substitutes for the privileged encoder, which is unavailable on real hardware.

$$\mathcal{L}_{adapt}(\psi) = \mathbb{E}\left[\left\| f_\psi(\tau_{1:t}^{prop}) - \mu(\phi) \right\|^2\right]$$

```mermaid
flowchart TD
    subgraph Phase 1: Privileged Training
    A[Privileged Parameters φ] --> B[Environment Encoder μ]
    B --> C[Latent Context z]
    D[Proprioceptive Obs] --> E[Base Policy]
    C --> E
    E --> F[Action]
    end
    subgraph Phase 2: Adaptation Module Training
    G[Proprioceptive History τ_1:t] --> H[Adaptation Module f_ψ]
    H --> I[Predicted Context ẑ]
    C --> J[Supervised Loss]
    I --> J
    end
    subgraph Deployment
    K[Real Proprioceptive History] --> H
    H --> L[ẑ substitutes for z]
    L --> E
    end
```

**Key Points**

- RMA-style architectures allow a policy to adapt to unseen or out-of-training-distribution terrain/dynamics conditions within a fraction of a second (a handful of control timesteps) by inferring context implicitly from recent proprioceptive history, without requiring any explicit online optimization loop or additional sensing — this near-instantaneous adaptation is a specific advantage over slower, optimization-based online SysID.
- This pattern is directly analogous to the teacher-student privileged learning architecture used for locomotion sim-to-real transfer, extended with an explicit intermediate latent context representation and framed specifically around *online adaptation* to varying conditions rather than solely bridging the privileged-observation availability gap.

---

### Context-Based Meta-Reinforcement Learning for Online Adaptation

As introduced in the multi-task/generalist policy training context, context-based meta-RL approaches (e.g., RL², PEARL) encode a trajectory history into a latent context vector via a recurrent or attention-based encoder, conditioning the policy on this inferred context.

$$z_t = f_{encoder}(\tau_{1:t}), \quad a_t \sim \pi_\theta(a_t \mid s_t, z_t)$$

Applied specifically to online domain adaptation, this same mechanism allows the policy to implicitly infer which "task" (interpreted here as which region of the dynamics/environment parameter space) it is currently operating in, and adjust behavior accordingly, without requiring an explicit gradient-based adaptation step at deployment time.

**Key Points**

- The distinction between RMA-style adaptation and context-based meta-RL is largely one of framing and training procedure rather than a fundamental architectural difference: both rely on a learned encoder mapping trajectory history to an implicit context representation that conditions policy behavior, differing primarily in whether the context target is derived from explicit privileged simulation parameters (RMA) or emerges implicitly from the meta-RL training procedure across a task distribution (context-based meta-RL).
- Both approaches share a common limitation: they can only adapt within the space of variation represented during training (whether via domain randomization for RMA or the meta-training task distribution for context-based meta-RL) — genuinely novel conditions entirely outside this training-time variation are not guaranteed to be handled gracefully by either approach. [Inference — a direct consequence of both methods relying on interpolation within a learned representation space shaped by training-time variation.]

---

### Online System Identification and Recursive Estimation

Distinct from the implicit, policy-internal adaptation of RMA and context-based meta-RL, online SysID maintains an explicit, updatable estimate of physical parameters during deployment, using classical estimation theory.

**Common estimation techniques:**

- **Recursive Least Squares (RLS)**: incrementally updates a linear parameter estimate as new (input, output) data arrives, without needing to store or reprocess the full historical dataset — computationally efficient for online use.
- **Extended/Unscented Kalman Filtering (EKF/UKF) with augmented state**: treats unknown physical parameters as part of an augmented state vector alongside the robot's normal state, jointly estimating both via the standard predict-update Kalman filtering cycle, naturally incorporating sensor noise characteristics into the estimation process.
- **Particle filtering**: represents the parameter estimate as a distribution over particles (sampled parameter hypotheses), useful when the parameter posterior is multimodal or non-Gaussian in ways that Kalman-filter-style Gaussian approximations cannot capture.

$$\hat{\phi}_{t+1} = \hat{\phi}_t + K_t \left(y_t - h(\hat{\phi}_t)\right)$$

(generic recursive update form, where $K_t$ is a gain term, $y_t$ is the new observation, and $h(\hat\phi_t)$ is the predicted observation under the current parameter estimate)

**Key Points**

- Explicit online SysID provides an interpretable, inspectable parameter estimate (useful for diagnostics, safety monitoring, or downstream use in a model-based controller), in contrast to the implicit latent context representations of RMA/meta-RL approaches, which are typically not directly interpretable as physical quantities.
- Online estimation techniques require the underlying estimation problem to be observable given available sensors — a parameter that does not measurably affect any observable quantity within the achievable excitation of normal operation cannot be reliably estimated online, regardless of the estimator's sophistication, echoing the persistence-of-excitation concern relevant to offline SysID as well.

---

### Adaptive Control Approaches

Beyond RL-specific adaptation mechanisms, classical **adaptive control** theory offers established techniques for online adjustment of control parameters in response to changing plant dynamics, and is increasingly integrated with or compared against learning-based adaptation:

- **Model Reference Adaptive Control (MRAC)**: adjusts controller parameters online to make the closed-loop system track a desired reference model's behavior despite unknown or changing plant parameters, using Lyapunov-stability-based adaptation laws with formal convergence guarantees under specified conditions.
- **$\mathcal{L}_1$ adaptive control**: a specific adaptive control framework emphasizing fast adaptation with guaranteed transient performance bounds, used in several robotics and aerospace applications requiring both rapid adaptation and formal robustness guarantees.
- **Gain-scheduled control**: pre-computed controller gains scheduled as a function of an estimated or measured operating condition (e.g., payload, speed), representing a simpler, lookup-table-style form of adaptation distinct from continuously-updated adaptive laws.

**Key Points**

- Classical adaptive control approaches typically offer formal stability and convergence guarantees (under specified assumptions about the plant and disturbance structure) that learning-based adaptation methods (RMA, context-based meta-RL) generally do not provide, making them attractive for safety-critical applications where formal guarantees are required — though this comes at the cost of typically requiring more restrictive structural assumptions about the plant dynamics than a learned approach requires. [Fact — the guarantee/assumption trade-off is a well-established distinction in control theory versus learning-based adaptation literature.]
- Hybrid approaches combining a learned policy with a classical adaptive control outer loop, or using adaptive control theory to inform the design of learned adaptation modules, represent an active area of integration between the two traditions, though the maturity and specific architecture of such hybrids varies considerably by application domain. [Inference — reflects an observed area of cross-disciplinary integration, not a single standardized architecture.]

---

### Comparison of Adaptation Approaches

| Approach | Adaptation Mechanism | Interpretability | Guarantees | Adaptation Speed |
| --- | --- | --- | --- | --- |
| Fixed domain randomization | None (static robustness) | N/A | Empirical only | N/A (no runtime adaptation) |
| Rapid Motor Adaptation (RMA) | Implicit, learned encoder from proprioceptive history | Low (latent representation) | Empirical only | Fast (sub-second, within training distribution) |
| Context-based meta-RL | Implicit, learned encoder from trajectory history | Low (latent representation) | Empirical only | Fast (within meta-training task distribution) |
| Online SysID (RLS, EKF/UKF) | Explicit recursive parameter estimation | High (interpretable physical parameters) | Statistical (under estimator assumptions) | Moderate (depends on excitation and convergence rate) |
| Classical adaptive control (MRAC, $\mathcal{L}_1$) | Explicit adaptation law updating controller parameters | High (interpretable control parameters) | Formal (under structural assumptions) | Fast to moderate (design-dependent) |

**Key Points**

- These approaches are not mutually exclusive and are increasingly combined in practice: a policy might use RMA-style implicit adaptation for fast, within-distribution robustness, while an online SysID module runs in parallel to provide interpretable diagnostics and inform periodic recalibration of the training-time randomization ranges — treating implicit and explicit adaptation as complementary layers rather than competing alternatives.
- The choice among these approaches depends heavily on deployment requirements: safety-critical applications may require the formal guarantees of classical adaptive control or the interpretability of explicit online SysID, while applications prioritizing raw closed-loop task performance across diverse conditions may favor the empirically strong but less interpretable RMA/meta-RL approaches.

---

### Practical Deployment Considerations

- **Adaptation module validation**: because adaptation modules (RMA-style or online estimators) operate continuously during deployment, their failure modes (e.g., an adaptation module producing a poor context estimate under conditions outside its training distribution) require explicit testing, not just the base policy's nominal-condition performance.
- **Safety monitoring during adaptation**: online adaptation introduces a runtime process that could itself malfunction; safety monitors independent of the adaptation mechanism (e.g., hard joint/torque limits, fall/failure detectors) remain necessary as a backstop, consistent with the general principle that learned components require supplementary safety infrastructure rather than being trusted as sole safeguards.
- **Adaptation latency vs. task timescale**: the adaptation mechanism's effective response time must be fast relative to the timescale of the conditions it is meant to track — an adaptation module that takes longer to converge than the duration over which conditions remain approximately constant provides limited practical benefit.

**Key Points**

- Online adaptation mechanisms, precisely because they operate at runtime rather than being fully validated and fixed at training time, introduce an additional class of deployment risk that requires its own testing and safety-monitoring discipline, distinct from (and additional to) the validation applied to the base trained policy.

---

**Next Steps**

- Rapid Motor Adaptation (RMA) architecture details and two-phase training implementation for legged locomotion
- Context-based meta-RL (RL², PEARL) formulation and its relationship to online adaptation
- System identification for simulation calibration: offline foundations underlying online estimation extensions
- Classical adaptive control theory: Model Reference Adaptive Control and $\mathcal{L}_1$ adaptive control formulations
- Teacher-student privileged learning as the architectural precursor to RMA-style adaptation
- Safety monitoring and runtime verification for policies with online adaptation components
- Domain randomization strategies as the training-time foundation that bounds online adaptation's effective coverage
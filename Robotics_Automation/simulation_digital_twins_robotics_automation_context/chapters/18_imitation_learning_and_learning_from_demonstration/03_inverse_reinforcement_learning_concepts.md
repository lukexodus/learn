## Inverse Reinforcement Learning Concepts


### Problem Formulation

Inverse Reinforcement Learning (IRL) inverts the standard RL problem: rather than assuming a reward function is given and computing an optimal policy, IRL assumes access to expert demonstrations $\mathcal{D} = \{\tau_1, \tau_2, \ldots, \tau_N\}$ (state-action trajectories) and seeks to recover a **reward function** $R^*(s, a)$ under which the expert's behavior is optimal or near-optimal.

$$R^* = \arg\max_{R} \left[ \text{likelihood that } \pi^* = \arg\max_\pi \mathbb{E}_{\pi}\left[\sum_t \gamma^t R(s_t, a_t)\right] \text{ produced } \mathcal{D} \right]$$

This differs fundamentally from behavior cloning, which directly regresses a policy $\pi_\theta(a \mid s)$ from demonstrations without ever recovering an explicit reward. IRL instead recovers the *underlying objective* the expert appears to be optimizing, from which a policy can subsequently be derived via standard RL (forward RL on the recovered reward).

**Key Points**

- The motivation for IRL over direct behavior cloning is that a reward function is often a more compact, transferable, and generalizable representation of "what the task requires" than a cloned policy — a recovered reward can, in principle, be re-optimized under different dynamics, embodiments, or environment configurations, whereas a cloned policy is tied to the specific state distribution it was trained on.
- IRL is fundamentally more computationally expensive than behavior cloning because most IRL algorithms require solving or approximating a forward RL problem as an inner loop (to evaluate candidate reward functions), whereas BC requires only supervised regression.

---

### The Ill-Posedness Problem

IRL is fundamentally **ill-posed**: many reward functions are consistent with the same observed expert behavior, including degenerate solutions such as the all-zero reward function (under which every policy, including the expert's, is trivially optimal). This ambiguity is the central theoretical challenge that essentially all IRL algorithms must address through additional structural assumptions or regularization.

$$R(s,a) = 0 \ \forall (s,a) \implies \text{every policy is optimal, including } \pi^*$$

**Common approaches to resolving ill-posedness:**

- **Maximum margin formulations** (e.g., Apprenticeship Learning): seek a reward function under which the expert's policy outperforms all other policies by the largest possible margin, providing a well-defined optimization criterion instead of an arbitrary degenerate solution.
- **Maximum entropy formulations**: among all reward functions consistent with the data, prefer the one corresponding to the least additional structure beyond what is needed to explain the demonstrations (formalized via the maximum entropy principle, described below).
- **Bayesian IRL**: place a prior over reward functions and compute a posterior given demonstration data, treating reward inference as probabilistic inference rather than a single point estimate.

**Key Points**

- The ill-posedness of IRL is not a minor technical caveat but the defining theoretical characteristic of the problem, and essentially every named IRL algorithm (Apprenticeship Learning, MaxEnt IRL, GAIL, AIRL) is best understood as a distinct strategy for resolving this ambiguity via a specific structural or probabilistic assumption.

---

### Apprenticeship Learning via Feature Matching

An early influential formulation (Abbeel & Ng, 2004) assumes the reward function is linear in a feature vector $\phi(s)$: $R(s) = w^T \phi(s)$. The algorithm seeks weights $w$ such that the expected feature counts under the learned policy match those under the expert policy:

$$\mathbb{E}_{\pi_\theta}\left[\sum_t \gamma^t \phi(s_t)\right] \approx \mathbb{E}_{\pi^*}\left[\sum_t \gamma^t \phi(s_t)\right]$$

**Algorithm sketch:**

1. Initialize a policy (e.g., randomly).
2. Compute feature expectations for current policy vs. expert demonstrations.
3. Solve a max-margin optimization (structurally similar to an SVM) to find reward weights $w$ that make the expert's feature expectations maximally distinguishable from all previously found policies.
4. Solve forward RL under the current reward estimate to obtain a new candidate policy.
5. Repeat until feature expectations converge.

**Key Points**

- Feature matching guarantees that the learned policy achieves *at least as good* true expected return as the expert under the true (unknown) reward, *provided* the true reward is indeed linear in the specified feature vector $\phi(s)$ — this guarantee is conditional on a correctly specified feature representation, which is itself a significant practical limitation.
- The requirement to hand-design an informative feature vector $\phi(s)$ is a major practical bottleneck of this approach, directly analogous to the reward-shaping burden in classical RL, motivating later approaches that learn feature/reward representations directly from raw state via neural networks.

---

### Maximum Entropy Inverse Reinforcement Learning

**MaxEnt IRL** (Ziebart et al., 2008) resolves ill-posedness via the principle of maximum entropy: among all trajectory distributions consistent with matching the expert's observed feature expectations, prefer the distribution with maximum entropy (i.e., the least additional assumption beyond what the data requires). This yields a well-defined probabilistic model over trajectories:

$$P(\tau) = \frac{1}{Z} \exp\left(\sum_t R_\theta(s_t, a_t)\right)$$

where $Z$ is a normalizing partition function summing over all possible trajectories, and higher-reward trajectories are exponentially more probable under the expert's implied behavior distribution. The reward parameters $\theta$ are then optimized to maximize the likelihood of the observed expert demonstrations under this trajectory distribution.

$$\mathcal{L}(\theta) = \sum_{\tau \in \mathcal{D}} \log P(\tau) = \sum_{\tau \in \mathcal{D}} \left[\sum_t R_\theta(s_t, a_t)\right] - \log Z(\theta)$$

**Key Points**

- The MaxEnt formulation naturally models expert *suboptimality* (humans are rarely perfectly optimal), since it defines a soft, probabilistic preference for higher-reward trajectories rather than assuming the expert always takes the single strictly optimal action — this is a meaningful advantage over max-margin approaches when demonstrations are noisy or inconsistent.
- Computing the partition function $Z(\theta)$ exactly requires summing over all possible trajectories, which is generally intractable for continuous or high-dimensional state-action spaces, motivating approximate methods (dynamic-programming-based approaches for small discrete MDPs, or sampling-based approximations for larger/continuous spaces) — this tractability challenge is precisely what motivates the adversarial reformulations described next.

---

### Adversarial and Generative IRL Formulations

Reformulating IRL as an adversarial game (drawing on the structure of Generative Adversarial Networks) sidesteps the intractable partition-function estimation problem of classical MaxEnt IRL by learning a discriminator that implicitly represents the reward signal.

#### Generative Adversarial Imitation Learning (GAIL)

GAIL trains a policy (generator) to produce trajectories indistinguishable from expert demonstrations, as judged by a discriminator $D_\phi$ trained to distinguish expert state-action pairs from policy-generated ones:

$$\min_\theta \max_\phi \ \mathbb{E}_{\pi^*}[\log D_\phi(s,a)] + \mathbb{E}_{\pi_\theta}[\log(1 - D_\phi(s,a))]$$

The discriminator's output is used to construct a reward signal for policy-gradient RL training of the generator policy:

$$r_t = -\log(1 - D_\phi(s_t, a_t))$$

**Key Points**

- GAIL notably does **not** recover an explicit, reusable reward function in the way classical IRL formulations do — the discriminator serves as an implicit, policy-training-time reward proxy rather than a standalone artifact intended for reuse under different dynamics, which is a meaningful distinction from the original IRL motivation of recovering a transferable reward.
- GAIL requires alternating discriminator and policy updates (an adversarial training loop), inheriting the training instability challenges characteristic of GAN-style adversarial optimization, including potential mode collapse and sensitivity to the relative update frequency between generator and discriminator.

#### Adversarial Inverse Reinforcement Learning (AIRL)

AIRL extends GAIL by structuring the discriminator to explicitly disentangle a reward function from dynamics-dependent shaping terms, enabling the recovered reward to remain valid and reusable under different transition dynamics — directly addressing GAIL's inability to recover a transferable reward:

$$D_\phi(s,a,s') = \frac{\exp(f_\phi(s,a,s'))}{\exp(f_\phi(s,a,s')) + \pi_\theta(a|s)}, \quad f_\phi(s,a,s') = g_\phi(s,a) + \gamma h_\phi(s') - h_\phi(s)$$

where $g_\phi(s,a)$ is interpreted as the recovered reward function and $h_\phi$ is a learned shaping term that absorbs dynamics-dependent effects, leaving $g_\phi$ approximately dynamics-invariant.

**Key Points**

- AIRL's key claimed advantage over GAIL is reward transferability across changed dynamics (e.g., a policy trained in one simulated environment configuration, with the recovered reward reused to train a new policy under altered dynamics) — this is the specific property that restores IRL's original motivation (a reusable, transferable reward) within an adversarial, GAN-style training framework.

---

### Comparison: IRL vs. Behavior Cloning vs. GAIL-style Adversarial Imitation

| Property | Behavior Cloning | Classical IRL (MaxEnt/Apprenticeship) | GAIL / AIRL |
| --- | --- | --- | --- |
| Recovers explicit reward | No | Yes | No (GAIL) / Partially (AIRL) |
| Requires environment interaction during training | No | Yes (forward RL inner loop) | Yes (policy-gradient RL inner loop) |
| Robust to covariate shift | No (fundamental limitation) | Better (reward-based, evaluated over policy's own rollouts) | Better (adversarial training exposes policy to its own distribution) |
| Computational cost | Low | High | High |
| Sample complexity (expert demonstrations needed) | Can be low with rich data | Often lower than BC in demonstration count, higher in environment interaction | Comparable to classical IRL |

**Key Points**

- A frequently cited advantage of IRL-family methods (classical IRL and GAIL/AIRL alike) over behavior cloning is implicit robustness to covariate shift, since these methods train the policy against its own visited-state distribution via an RL inner loop, rather than only ever training on the fixed expert state distribution as in naive BC.
- This robustness advantage comes at a substantial computational cost — an RL (or adversarial RL-like) inner loop is generally far more expensive than direct supervised regression, which is why behavior cloning remains preferred in settings where sufficient demonstration coverage is available and covariate shift can be otherwise mitigated (e.g., via DAgger or action chunking).

---

### Practical Considerations for Robotics Applications

- **Reward transferability motivation**: IRL is particularly attractive in robotics when the goal is to transfer a learned objective across embodiments or dynamics variations (e.g., learning "what constitutes good grasping" from demonstrations on one robot, then re-optimizing under a different robot's dynamics) — a use case behavior cloning cannot directly serve, since a cloned policy is tied to the specific action space it was trained on.
- **Sim-to-real considerations**: because most IRL/GAIL/AIRL algorithms require an RL inner loop, they are typically trained in simulation (where environment interaction is cheap) rather than directly on physical hardware, mirroring the simulation-heavy training pattern common across locomotion and manipulation RL.
- **Reward model reuse for RL fine-tuning**: a reward function recovered via IRL can serve as the reward signal for subsequent standard RL fine-tuning, functioning similarly to a learned reward model in RLHF-style pipelines, but derived from demonstrations rather than explicit human preference comparisons.

**Key Points**

- IRL's practical adoption in large-scale robot learning has historically been more limited than behavior cloning's, primarily due to the computational cost of the RL inner loop and the comparative simplicity/scalability of direct behavior cloning, particularly as demonstration datasets have grown large enough that BC's data-hunger limitation is less binding. [Inference — reflects observed adoption patterns in published robot learning research, not a claim about IRL's intrinsic theoretical merit.]

---

**Next Steps**

- Generative Adversarial Imitation Learning (GAIL) implementation details and training stability techniques
- Adversarial Inverse Reinforcement Learning (AIRL) reward disentanglement and transfer experiments
- Maximum Entropy IRL: dynamic programming solutions for tractable small-scale MDPs
- Behavior cloning fundamentals and covariate shift as a point of comparison to IRL's robustness claims
- Reward model learning for RLHF-style fine-tuning as a conceptual extension of IRL to human preference data
- Apprenticeship learning and feature engineering for linear reward function recovery
- Combining IRL-recovered rewards with downstream RL fine-tuning pipelines for cross-embodiment transfer
## Multi-Agent Reinforcement Learning


### Overview

Multi-Agent Reinforcement Learning (MARL) extends the single-agent reinforcement learning formulation — introduced in this curriculum's coverage of learned locomotion via reinforcement learning — to settings where multiple learning agents interact within a shared environment, each learning a policy that must account for the presence and behavior of other learning agents. This introduces fundamental challenges absent from single-agent RL: the environment is no longer stationary from any single agent's perspective (since other agents' policies are simultaneously changing during training), and the appropriate learning objective depends on whether agents are cooperative, competitive, or some mixture of both.

### From Single-Agent to Multi-Agent RL

**Key Points**

- Single-agent RL formulates the problem as a Markov Decision Process (MDP): an agent observes state, takes action, receives reward, and the environment's transition dynamics depend only on the agent's own action.
- Multi-agent settings are more naturally formulated as a **Markov Game** (also called a stochastic game), where the environment's next state and each agent's reward depend on the *joint* action of all agents, not any single agent's action alone.

**The Non-Stationarity Problem**

From the perspective of any single agent $i$, the effective environment dynamics are:

$$P(s' \mid s, a_i) = \sum_{a_{-i}} \pi_{-i}(a_{-i} \mid s) \, P(s' \mid s, a_i, a_{-i})$$

where $a_{-i}$ denotes the joint action of all *other* agents and $\pi_{-i}$ their joint policy. Because $\pi_{-i}$ changes as other agents learn, the effective transition dynamics experienced by agent $i$ are non-stationary throughout training — a violation of the standard MDP assumption of fixed environment dynamics that single-agent RL convergence guarantees (including for algorithms like Proximal Policy Optimization, introduced for locomotion) generally rely upon. [Inference] This non-stationarity is the single most distinguishing technical challenge of MARL relative to single-agent RL, and much of the field's algorithmic development can be understood as different strategies for managing or mitigating its destabilizing effect on training.

```mermaid
flowchart TD
    A[Multiple Agents in Shared Environment] --> B[Each Agent Observes State]
    B --> C[Each Agent Selects Action per Its Current Policy]
    C --> D[Joint Action Determines Next State and Rewards]
    D --> E[Each Agent Updates Its Policy from Its Own Experience]
    E --> F{Other Agents' Policies Also Changed?}
    F -->|Yes| G[Environment Dynamics Now Non-Stationary from Each Agent's View]
    G --> B
    F -->|No: Converged| H[Stable Joint Policy Reached]
```

### Task Structure Taxonomy

**Key Points**

- MARL problems are commonly categorized by the relationship between agents' reward functions, since this fundamentally determines what "success" even means for the learning process and which algorithmic approaches are appropriate.

| Structure | Reward Relationship | Representative Robotics Example |
| --- | --- | --- |
| Fully cooperative | All agents share an identical reward signal | A robot swarm jointly maximizing area coverage |
| Fully competitive (zero-sum) | One agent's gain is exactly another's loss | Adversarial pursuit-evasion between robot teams |
| Mixed (general-sum) | Agents have partially aligned, partially conflicting rewards | Multiple delivery robots competing for shared road/aisle space while each pursuing individual delivery goals |

[Inference] Most practical multi-robot applications discussed elsewhere in this chapter — distributed coordination, formation control, task allocation — are naturally fully cooperative in structure (the team shares a common mission objective), making cooperative MARL the most directly relevant category for robotics applications, though mixed and competitive settings become relevant in scenarios involving genuinely independent robot operators or explicitly adversarial multi-robot scenarios (e.g., security/pursuit applications).

### Centralized Training with Decentralized Execution (CTDE)

**Key Points**

- The dominant paradigm for cooperative MARL in robotics is **Centralized Training with Decentralized Execution (CTDE)**, which resolves a key tension: fully centralized control (a single policy observing and controlling the entire team) does not respect the decentralized execution constraints of most real multi-robot deployments (communication limits, as discussed in communication-constrained multi-robot systems), while fully independent, decentralized training suffers acutely from the non-stationarity problem described above.
- **Training phase (centralized):** During training (typically in simulation, where full team state is available), a centralized value function or critic can observe the joint state and joint action of all agents, providing each agent's policy update with information about how its action affects overall team performance in the context of what other agents are doing — directly addressing non-stationarity by giving each agent's learning signal visibility into the other agents' current behavior.
- **Execution phase (decentralized):** After training, each agent's learned policy operates using only its own local observations, with the centralized critic discarded — a policy that was trained with awareness of joint behavior but only requires local information to execute, matching the practical deployment constraint that real robots typically cannot access a centralized full-team state at execution time.
- [Inference] CTDE is particularly well-matched to robotics applications specifically because simulation-based training (already the dominant approach for single-robot learned locomotion and manipulation, as discussed earlier in this curriculum) naturally provides the full joint-state visibility CTDE requires during training, while the resulting decentralized policies respect the same communication and computation constraints that motivate distributed coordination approaches more broadly.

### Representative CTDE Algorithms

**Multi-Agent Deep Deterministic Policy Gradient (MADDPG)**

Extends the single-agent Deep Deterministic Policy Gradient algorithm by giving each agent's critic access to the observations and actions of *all* agents during training, while each agent's actor (policy) uses only its own local observation:

$$\nabla_{\theta_i} J(\theta_i) = \mathbb{E}\left[\nabla_{\theta_i}\pi_i(a_i|o_i) \, \nabla_{a_i} Q_i(o_1,...,o_N, a_1,...,a_N) \big|_{a_i=\pi_i(o_i)}\right]$$

where $Q_i$ is agent $i$'s centralized critic, taking all agents' observations $o_1,...,o_N$ and actions $a_1,...,a_N$ as input during training, while the actor $\pi_i$ depends only on agent $i$'s own local observation $o_i$ — directly implementing the CTDE pattern described above.

**Value Decomposition Approaches (VDN, QMIX)**

For fully cooperative settings with a single shared team reward, an alternative to per-agent centralized critics decomposes a single joint action-value function into per-agent components that can be learned and executed independently:

- **Value Decomposition Networks (VDN):** Approximates the joint team action-value as a simple sum of per-agent value functions, $Q_{tot} = \sum_i Q_i$, a simple decomposition that works well when agents' contributions to the team reward are approximately additive but can be a poor approximation otherwise.
- **QMIX:** Generalizes VDN by combining per-agent value functions through a learned, more flexible monotonic mixing function rather than simple summation, requiring only that $Q_{tot}$ be monotonically non-decreasing in each per-agent $Q_i$ (a constraint, called the **Individual-Global-Max (IGM)** property, ensuring that each agent greedily maximizing its own local $Q_i$ is consistent with maximizing the team's joint $Q_{tot}$) — [Inference] this monotonicity constraint is what allows fully decentralized execution (each agent independently selecting its locally-best action) while still being consistent with team-optimal joint behavior, at the cost of restricting the class of joint value functions the mixing network can represent.

### Communication Learning in MARL

**Key Points**

- Beyond CTDE's training-time information sharing, a distinct and complementary line of MARL research addresses learning *what and when to communicate* during execution itself, directly relevant to the communication-constrained multi-robot systems challenges discussed earlier in this chapter.
- **Learned communication protocols:** Rather than hand-designing a fixed message format (as in the explicit consensus or auction-bid messages used in classical distributed coordination algorithms), some MARL architectures allow agents to learn a differentiable communication channel end-to-end alongside their action policies, discovering what information is useful to share and in what form, without this being manually specified.
- **Attention-based communication:** More recent architectures use attention mechanisms (allowing each agent to learn which other agents' messages are most relevant to attend to, rather than uniformly incorporating all received messages) to scale learned communication to larger teams without every agent needing to process every other agent's message with equal weight.
- [Unverified] The practical maturity and real-world (as opposed to simulation-only) deployment of learned communication protocols for physical multi-robot systems is considerably less established than the classical, hand-designed communication protocols (consensus messages, auction bids) covered under distributed coordination algorithms; learned communication remains a more actively evolving research area than a widely deployed production technique as of this writing.

### Credit Assignment

**Key Points**

- A recurring challenge specific to cooperative MARL with a shared team reward is **credit assignment**: determining which agent's actions were actually responsible for a given team-level outcome, since a single shared reward signal does not directly indicate each individual agent's contribution.
- [Inference] Value decomposition approaches (VDN, QMIX) address credit assignment implicitly, by decomposing the team value into per-agent components during training even though only a joint team reward is observed; other approaches use explicit counterfactual reasoning (estimating what the team reward would have been had a specific agent taken a different, default action, and attributing credit based on the difference) to more directly isolate individual contribution.
- This problem intensifies as team size grows, since a larger team means each individual agent's marginal contribution to a shared team-level outcome becomes proportionally smaller and harder to disentangle from the collective effect of all other agents' simultaneous actions.

### Sim-to-Real Considerations for MARL

**Key Points**

- MARL policies intended for physical multi-robot deployment inherit the same sim-to-real gap challenges discussed for single-agent learned locomotion and manipulation, compounded by the additional complexity of multiple interacting learned agents.
- **Domain randomization at team scale:** Randomizing not only individual robot dynamics parameters but also team-level factors (team size variation during training, communication delay/dropout randomization) to improve robustness of the resulting decentralized policies to real-world team composition and communication variability.
- **Emergent multi-agent behaviors not present in simulation:** [Inference] Because MARL policies are trained against other *learning* agents (rather than a fixed environment), subtle simulation inaccuracies can compound across multiple interacting agents in ways that are harder to anticipate than in single-agent sim-to-real transfer, since each agent's policy has effectively co-adapted to the specific (and imperfect) dynamics of every other agent's simulated behavior during training.

### Practical Considerations for Robotics Applications

- **Scalability with team size:** Training cost and coordination complexity generally grow with the number of learning agents; CTDE and value-decomposition approaches partially address this by keeping *execution* decentralized and scalable even when *training* cost grows with team size, but very large teams (hundreds or more agents) still generally require additional scalability techniques (e.g., parameter sharing across homogeneous agents, mean-field approximations treating the effect of many other agents as an aggregate rather than individually) beyond the base algorithms described above.
- **Relationship to classical, non-learned coordination:** [Inference] MARL is generally most valuable, relative to the classical coordination algorithms covered earlier in this chapter (consensus, explicit formation control, auction-based allocation), in scenarios where the desired coordination behavior is difficult to hand-specify explicitly (e.g., highly dynamic, contact-rich, or environment-dependent cooperative behaviors) — for well-understood coordination objectives with established closed-form or auction-based solutions, classical distributed algorithms generally remain preferable for their interpretability, formal guarantees, and reduced training/deployment complexity relative to MARL.
- **Evaluation and safety validation:** As with single-agent learned locomotion policies, MARL policies generally lack the formal stability or convergence guarantees available for classical distributed coordination algorithms, making empirical, extensive testing across representative team compositions and scenarios the primary practical validation approach prior to physical deployment.

### Related Topics

- Learned locomotion via reinforcement learning (single-agent RL foundations extended here to multiple interacting agents)
- Distributed coordination algorithms (classical, non-learned coordination as a comparison point and complementary approach)
- Communication-constrained multi-robot systems (learned communication protocols as an alternative to hand-designed messaging)
- Multi-robot task allocation (credit assignment parallels in distributing team reward/value across contributing agents)
- Swarm intelligence principles (emergent behavior design as a non-learned alternative achieving some similar scalability goals)
- Domain randomization and sim-to-real transfer techniques
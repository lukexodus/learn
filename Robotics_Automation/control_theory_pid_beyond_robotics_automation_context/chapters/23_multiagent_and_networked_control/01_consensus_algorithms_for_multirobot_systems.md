## Consensus Algorithms for Multi-Robot Systems


### Overview

Consensus algorithms enable a group of robots or agents, each with only local information and local communication, to converge on a shared value — such as a common heading, formation reference point, or agreement on some measured quantity — without centralized coordination. This underpins distributed formation control, flocking, distributed estimation, and coordinated decision-making in multi-robot systems.

### The Consensus Problem

**Formal Setup**

Given $N$ agents, each holding a state value $x_i$, the consensus objective is for all agents to converge to a common value:

$$\lim_{t \to \infty} x_i(t) = x_j(t) \quad \forall i, j$$

Agents can only exchange information with their neighbors, as defined by a communication graph/topology — not with all other agents globally.

### Graph-Theoretic Foundations

A multi-robot communication network is modeled as a graph $G = (V, E)$, where $V$ is the set of robots (nodes) and $E$ is the set of communication links (edges).

**Key Graph Properties:**

- **Adjacency matrix ($A$)**: Encodes which agents can communicate with which; $A_{ij} = 1$ if agent $j$'s information reaches agent $i$
- **Degree matrix ($D$)**: Diagonal matrix where $D_{ii}$ is the number of neighbors of agent $i$
- **Graph Laplacian ($L = D - A$)**: Central to consensus dynamics; its eigenvalue structure determines whether and how fast consensus is achieved
- **Connectivity**: The graph must be connected (or, for time-varying topologies, "jointly connected" over time) for consensus to be achievable across the whole network

```mermaid
graph TD
    R1[Robot 1] --- R2[Robot 2]
    R2 --- R3[Robot 3]
    R3 --- R4[Robot 4]
    R1 --- R4
    R2 --- R4
```

**Key Points:**

- A connected graph guarantees that information (directly or indirectly) can propagate from any agent to any other agent
- The **algebraic connectivity** (second-smallest eigenvalue of the Laplacian, $\lambda_2$, also called the Fiedler value) determines convergence speed: larger $\lambda_2$ means faster consensus
- Directed graphs (where communication is not necessarily bidirectional) require additional conditions (e.g., the existence of a spanning tree rooted at some node) for consensus to be guaranteed

### The Basic Linear Consensus Protocol

The most fundamental consensus algorithm updates each agent's state based on the weighted difference with its neighbors:

**Continuous-time form:**

$$\dot{x}_i(t) = \sum_{j \in N_i} a_{ij}(x_j(t) - x_i(t))$$

Where $N_i$ is the set of neighbors of agent $i$, and $a_{ij}$ are edge weights (often uniform, e.g., $a_{ij}=1$ for connected pairs).

**Discrete-time form (common for digital/networked robotic implementation):**

$$x_i[k+1] = x_i[k] + \epsilon\sum_{j \in N_i} a_{ij}(x_j[k] - x_i[k])$$

Where $\epsilon$ is a small step size ensuring stability.

In matrix form across all agents:

$$\dot{x} = -Lx$$

Where $L$ is the graph Laplacian. This compact form is why the Laplacian's eigenstructure directly governs convergence behavior.

```mermaid
flowchart TD
    A[Agent i reads own state] --> B[Receive neighbor states via communication]
    B --> C[Compute weighted difference sum]
    C --> D[Update own state: xi += epsilon * sum of differences]
    D --> E[Broadcast updated state to neighbors]
    E --> A
```

**Key Points:**

- Convergence to a common value is guaranteed for a connected, undirected graph with an appropriately small step size $\epsilon$
- The final consensus value for the simple averaging protocol above is the average of initial states, assuming a connected undirected graph with symmetric weights: $x_i(\infty) = \frac{1}{N}\sum_i x_i(0)$
- Convergence rate is governed by $\lambda_2$ (algebraic connectivity) of the Laplacian — sparser or more "chain-like" topologies converge more slowly than densely connected ones

### Discrete-Time Stability Condition

For the discrete-time update to converge, the step size must satisfy a bound related to the maximum node degree:

$$0 < \epsilon < \frac{1}{\max_i(d_i)}$$

Where $d_i$ is the degree (number of neighbors) of agent $i$. [Unverified] Exact stability bounds can vary depending on the specific weighting scheme used (e.g., Metropolis-Hastings weights vs. uniform weights); this is a commonly cited general condition for basic uniform-weight consensus rather than a universal guarantee across all weighting variants.

### Applications in Multi-Robot Systems

**Rendezvous / Position Consensus**

Agents converge to a common meeting point by treating position as the consensus variable, using the same linear protocol on each spatial dimension.

**Formation Control**

Rather than converging to identical values, agents converge to values that differ by a desired offset, achieving a formation shape:

$$\dot{x}_i = \sum_{j \in N_i} a_{ij}\big((x_j - x_i) - (d_j - d_i)\big)$$

Where $d_i$ is agent $i$'s desired offset within the formation.

**Heading/Orientation Consensus**

Used in flocking behaviors, where robots align their heading direction with neighbors — a discrete/networked analog of the continuous flocking rules in models like Reynolds' boids or the Vicsek model.

**Distributed Estimation**

Agents with different noisy local measurements of the same quantity use consensus to converge toward a shared, improved estimate — often combined with local filtering (e.g., each agent runs a local Kalman filter, then consensus-averages estimates with neighbors).

```mermaid
flowchart LR
    A[Rendezvous] --> E[Common Consensus Protocol Core]
    B[Formation Control] --> E
    C[Heading Alignment] --> E
    D[Distributed Estimation] --> E
```

### Time-Varying and Switching Topologies

In real multi-robot deployments, communication links can appear/disappear due to range limits, obstacles, or packet loss, producing a time-varying graph $G(t)$.

**Key Points:**

- Consensus can still be achieved under a switching topology if the union of graphs over any sufficiently long time window remains connected — a condition often termed "joint connectivity"
- Practical robotic systems must handle asynchronous updates (agents update at different times, not in perfect lockstep) and communication delays, both of which can slow convergence or, in poorly designed protocols, threaten stability
- [Unverified] Formal stability guarantees under arbitrary switching and delay conditions require more advanced analysis (e.g., using common Lyapunov functions across the family of possible topologies); specific guarantees depend on the assumptions made about switching rate and delay bounds, which vary by system.

### Discrete Consensus vs. Continuous Consensus

| Aspect | Continuous-time | Discrete-time |
| --- | --- | --- |
| Update model | Differential equation, continuous state flow | Iterative update at discrete steps |
| Practical implementation | Approximated in digital systems via small time steps | Directly matches typical robot control loop execution |
| Stability condition | Depends on Laplacian eigenvalues | Depends on step size relative to max degree |
| Common use | Theoretical analysis | Real robot implementations (networked control loops) |

### Practical Example: Discrete Consensus Update Pseudocode

**Example:**

```python
# Simplified discrete-time consensus update for one robot's local state
def consensus_update(my_state, neighbor_states, epsilon):
    """
    my_state: this robot's current scalar state (e.g., estimated heading)
    neighbor_states: list of most recently received neighbor states
    epsilon: step size, must satisfy 0 < epsilon < 1/max_degree
    """
    weighted_diff_sum = sum(neighbor_state - my_state 
                             for neighbor_state in neighbor_states)
    updated_state = my_state + epsilon * weighted_diff_sum
    return updated_state

# Executed periodically by each robot in the network, using its
# most recently received neighbor state messages
```

[Unverified] This pseudocode illustrates the core algorithmic structure only; a deployed multi-robot implementation must additionally handle message staleness/timeouts, asynchronous arrival of neighbor updates, and network topology changes, all of which are application- and platform-specific concerns not captured in this simplified snippet.

### Common Pitfalls

- **Disconnected communication graph**: If the graph is not connected (and not even jointly connected over time for switching topologies), some agents can never reach consensus with the rest of the network
- **Step size too large (discrete-time)**: Violating the stability bound relative to maximum node degree can cause oscillation or divergence rather than convergence
- **Ignoring communication delay**: Treating received neighbor states as perfectly current when they are actually delayed can degrade convergence speed or, in aggressive tunings, destabilize the protocol
- **Assuming static topology in dynamic deployments**: Real multi-robot systems often have range-limited or intermittent communication; protocols validated only under a fixed, always-connected graph assumption may not perform as expected under realistic communication dropout

### Related Topics

- Graph Laplacian spectral analysis and algebraic connectivity
- Distributed Kalman filtering and sensor fusion across robot teams
- Formation control architectures (leader-follower, virtual structure, behavior-based)
- Flocking models (Reynolds' boids, Vicsek model) and their relation to consensus
- Byzantine-resilient consensus for adversarial or faulty agent scenarios
- Event-triggered and asynchronous consensus for bandwidth-constrained networks
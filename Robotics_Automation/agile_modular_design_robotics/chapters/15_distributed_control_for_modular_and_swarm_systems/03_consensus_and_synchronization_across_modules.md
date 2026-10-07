## Consensus and Synchronization Across Modules

### Overview

Consensus and synchronization address a core requirement of distributed modular robot control: even though individual modules act on local information, certain decisions and state values must become globally consistent across the whole system—everyone must agree on the same shared goal identifier, the same coordinate frame origin, the same execution phase, or the same leader—despite no module having direct access to every other module's state. Consensus algorithms provide the formal mechanisms by which a set of distributed agents converge on agreement despite only local, neighbor-to-neighbor communication (matching the configuration graph's edge structure), while synchronization mechanisms coordinate the *timing* of when modules act relative to one another.

**Key Points**

- Consensus = agreement on a shared value or decision; synchronization = agreement on shared timing
- Both operate strictly over the local connectivity graph (module-to-module docked links), not an all-to-all channel
- Consensus algorithms trade convergence speed, message complexity, and fault tolerance against each other
- Synchronization models (synchronous lock-step vs. asynchronous event-driven) fundamentally shape which consensus protocols are viable

### Why Consensus Is Needed

Several coordination tasks in modular robotics require globally consistent state that cannot be derived from purely local rules alone (in contrast to the gradient-following and threshold-based behaviors covered in local rules producing global behavior, which achieve coordination without requiring exact agreement on a shared value):

- **Leader election**: Exactly one module must be uniquely selected as coordinator/seed, requiring all modules to agree on which module won
- **Shared coordinate frame**: All modules must agree on a common origin and axis orientation to interpret lattice positions consistently when forming a target shape
- **Goal/shape identifier agreement**: When a new reconfiguration or locomotion goal is issued, all participating modules must agree they are executing the *same* goal, not stale or conflicting instructions
- **Phase/round synchronization**: In synchronous protocols, all modules must agree on which logical round or phase of execution is currently active
- **Failure agreement**: Modules must reach consistent agreement on which peers are considered failed/disconnected, to avoid some modules treating a peer as alive while others treat it as failed (a split-brain condition)

### Consensus Algorithm Classes

**Leader Election Protocols**

Given a set of modules connected via the local configuration graph, leader election protocols determine a unique coordinator through local message exchange:

- **ID-comparison flooding**: Each module broadcasts its unique hardware ID to neighbors; each module forwards the maximum (or minimum) ID it has seen so far; after propagation stabilizes across the graph diameter, all modules agree on the same extremal ID as leader. Message complexity is $O(|E|)$ per round, and convergence requires a number of rounds proportional to the graph's diameter.
- **Ring-based election (Chang-Roberts style)**: Classically defined for ring topologies, adaptable to modular robot chain-type configurations where the configuration graph is close to a path/ring structure
- **Bully-algorithm variants**: A module that detects the absence of a higher-priority peer declares itself leader and broadcasts this claim, with higher-ID modules able to override; more naturally suited to systems with an expected mostly-stable leader and occasional re-election on failure

```mermaid
graph LR
    M1["ID=12 (svg_diagram)"] -->|forwards max seen| M2["ID=47"]
    M2 -->|forwards max seen: 47| M3["ID=8"]
    M3 -->|forwards max seen: 47| M4["ID=47 confirmed leader"]
    M4 -->|leader announcement propagates back| M1
```

**Value Consensus Protocols**

Beyond electing a single leader, modules may need to agree on an arbitrary shared value (a coordinate origin, a goal shape ID):

- **Flooding/gossip consensus**: Each module repeatedly adopts the most recently received value from any neighbor (with a tiebreaking rule, e.g., highest timestamp or highest proposing-module ID wins), propagating until the value stabilizes across the whole connected graph
- **Averaging consensus**: For numeric values (useful for distributed estimation, e.g., averaging locally-sensed calibration offsets), each module iteratively updates its value to a weighted average of its own and its neighbors' values; under standard graph connectivity conditions this provably converges to the network-wide average
- **Byzantine fault-tolerant consensus**: Protocols such as Practical Byzantine Fault Tolerance (PBFT)-style multi-round voting handle not just silent module failure but modules reporting incorrect or conflicting values, at significantly higher message complexity (typically requiring $O(n^2)$ messages per decision in classical formulations); given this overhead, Byzantine-tolerant consensus is more relevant to safety-critical coordination decisions than routine locomotion or shape-formation control [Inference: adoption in published modular robotics systems is comparatively rare relative to simpler crash-fault-tolerant schemes, given the hardware and bandwidth constraints typical of small embedded module controllers]

**Convergence Time and Message Complexity**

For a configuration graph with diameter $D$ (the longest shortest-path between any two modules) and $|E|$ edges, flooding-based consensus protocols typically require $O(D)$ communication rounds to guarantee full propagation, with total message complexity on the order of $O(D \times |E|)$ in the worst case for repeated-round flooding. This directly ties consensus cost to the physical shape of the configuration graph: a long thin chain-type configuration (large diameter, small $|E|$) converges more slowly in rounds than a compact, densely-connected lattice block (small diameter) of the same module count $n$.

### Synchronization Models

**Synchronous / Lock-Step Execution**

All modules execute their local control cycle in coordinated rounds, typically driven by a distributed clock synchronization protocol (e.g., periodic beacon messages from an elected timing leader, or a physically shared clock signal carried over the connector bus). Advantages include substantially simplified correctness reasoning, since every module's state at the start of round $t$ is well-defined relative to every other module's state at round $t$, which is what makes many consensus convergence proofs tractable in the first place. The primary cost is the overhead of clock distribution and the requirement that all modules wait for the slowest participant each round (straggler effect).

**Asynchronous / Event-Driven Execution**

Modules act independently upon receiving messages or sensor triggers, with no shared global clock or enforced round structure. This better tolerates heterogeneous module hardware, variable communication latency, and partial failures, but requires consensus and synchronization protocols specifically designed for asynchronous message-passing models (as opposed to synchronous-round models), since arbitrary interleaving of message delivery must be tolerated without violating agreement guarantees. Classical distributed systems theory (the FLP impossibility result) establishes that deterministic consensus cannot be guaranteed in a fully asynchronous system with even one faulty process, which is why practical asynchronous modular robot protocols typically rely on timeouts, partial synchrony assumptions, or randomization to circumvent this limit in practice. [Unverified: whether a specific published modular robotics platform's asynchronous protocol formally addresses the FLP result, versus relying on empirically-tuned timeouts, is implementation-specific and should be checked against that platform's documentation.]

**Hybrid Phase-Synchronous Models**

Many practical systems adopt a middle ground: individual local actions (sensing, small movements) execute asynchronously, but the system enforces synchronization barriers at coarser phase boundaries (e.g., "all modules must complete phase 1 gradient propagation before any module begins phase 2 movement"), using a lightweight barrier-synchronization protocol (each module signals phase completion to neighbors, propagating a "phase complete" wave analogous to the gradient propagation described for local rules).

```mermaid
graph TD
    P1["Phase 1: Gradient Propagation (svg_diagram)"] -->|barrier: all modules signal complete| P2["Phase 2: Local Movement"]
    P2 -->|barrier: all modules signal complete| P3["Phase 3: Reattachment"]
```

### Worked Example: Distributed Goal-ID Consensus Before Reconfiguration

Consider a 10-module system where a human operator issues a new reconfiguration goal to a single "entry point" module, and all 10 modules must agree they are executing this specific goal (not a stale prior goal) before any module begins moving, to avoid partial execution against inconsistent instructions.

1. **Proposal**: The entry-point module generates a unique goal identifier (timestamp + entry-module ID) and broadcasts it, along with the goal shape descriptor, to its immediate neighbors
2. **Flooding**: Each receiving module compares the incoming goal ID's timestamp against any goal ID it currently holds; if newer, it adopts the new ID and descriptor and rebroadcasts to its own neighbors (excluding the sender)
3. **Convergence**: After a number of rounds proportional to the graph diameter $D$, all 10 modules hold an identical goal ID and descriptor
4. **Acknowledgment wave**: Each module, upon adopting the new goal ID, sends a local acknowledgment back toward the entry point; the entry point (or an elected aggregator) collects acknowledgments and confirms full-system agreement once acknowledgments from all known modules have been received
5. **Execution gate**: Only after full-system acknowledgment does any module begin executing reconfiguration actions under the new goal, preventing a scenario where some modules act on the new goal while others are still mid-execution on a stale one

This combines flooding-based value consensus (steps 1–3) with an explicit synchronization barrier (steps 4–5) gating the transition into execution.

### Trade-offs Summary

| Dimension | Synchronous | Asynchronous |
| --- | --- | --- |
| Correctness reasoning | Simpler (well-defined rounds) | Harder (arbitrary interleaving) |
| Fault tolerance | Straggler-sensitive | More robust to variable latency/partial failure |
| Infrastructure requirement | Clock distribution needed | No shared clock required |
| Consensus feasibility | Deterministic consensus achievable | Deterministic consensus limited by FLP-type results; timeouts/partial synchrony typically required |
| Typical use case | Tightly coordinated gaits, safety-critical phases | Loosely coupled background coordination, heterogeneous hardware |

### Related Topics

- Distributed control architectures for modular robots
- Leader election protocols (Bully, ring-based, ID-flooding)
- FLP impossibility result and partial synchrony models
- Byzantine fault-tolerant consensus (PBFT and variants)
- Barrier synchronization and phase-gated execution
- Clock synchronization protocols for embedded distributed systems
- Split-brain and failure-agreement handling in robot networks
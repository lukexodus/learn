## Distributed Consensus and Coordination Verification


### Overview

Distributed consensus and coordination verification addresses the correctness of algorithms that let a group of robots agree on a shared value, state, or decision — leader election, task allocation, formation assignment, shared map merging, synchronized start/stop — despite asynchronous communication, message loss, and partial failures. Unlike the general multi-robot verification challenges of state explosion and emergent behavior, this item focuses specifically on the formal correctness properties that consensus and coordination *protocols* must satisfy, and the techniques used to verify that a given implementation actually satisfies them.

### Core Correctness Properties of Consensus Protocols

**Key Points**

- **Agreement**: No two correct (non-faulty) robots decide on different values. This is the defining safety property of consensus.
- **Validity**: If all correct robots propose the same value, the decided value must be that value (prevents a trivial "always decide 0" protocol from satisfying agreement vacuously).
- **Termination**: Every correct robot eventually decides some value. This is the defining liveness property.
- **Integrity**: A robot decides at most once, and only on a value that was actually proposed by some robot (not fabricated).
- A verification claim for a consensus-based coordination system should explicitly state which of these properties it verifies and under which fault/network model — a system verified only for agreement (safety) may still hang forever (failing termination) under the same fault conditions.

### The FLP Impossibility Result and Its Verification Implications

**Key Points**

- The Fischer-Lynch-Paterson (FLP) result is a foundational theorem in distributed computing stating that in a fully asynchronous system (no bound on message delay), no deterministic consensus protocol can guarantee both safety and termination if even a single robot may crash. [Inference — this is a well-established formal result in distributed systems theory; it is stated here as established theory, not an inference about this specific system, but is flagged because it is a strong, easily-misstated claim worth citing precisely.]
- The practical implication for MRS verification is that any real deployed consensus protocol must relax one of the model's assumptions to be implementable and verifiable — typically by assuming **partial synchrony** (message delay is bounded but the bound is unknown or only eventually holds), using **randomization**, or accepting **probabilistic termination** instead of guaranteed termination.
- A verification plan should identify which relaxation the deployed protocol relies on, since this determines what must be verified about the underlying network (e.g., "eventually synchronous" networks require verifying that the real deployment environment actually achieves bounded delay after some unknown point, which is itself a testable network property).

### Common Consensus and Coordination Protocol Families in Robotics

| Protocol Family | Typical Use in MRS | Key Property Focus |

<br>

| Leader election | Selecting a coordinator robot for centralized sub-tasks | Agreement + eventual uniqueness of leader |

| Raft / Paxos-style consensus | Shared state replication (e.g., shared map, shared task queue) | Agreement, validity, termination under crash faults |

| Auction/market-based task allocation | Assigning tasks to robots based on bids | Convergence to a valid (often near-optimal) assignment, no double-assignment |

| Rendezvous / synchronization protocols | Getting robots to a shared location/time | Agreement on meeting point/time, bounded convergence time |

| Distributed map merging | Combining partial maps from multiple robots into a consistent shared map | Consistency (no contradictory map states), eventual convergence |

### Verification Techniques

#### 1. Formal Proof of the Abstract Protocol

Before any implementation exists, the protocol's pseudocode or specification is proven correct against the target properties using mathematical proof techniques (invariant proofs, refinement proofs).

**Key Points**

- This level of verification establishes that the *algorithm* is correct under stated assumptions — it says nothing about whether the *implementation* correctly realizes the algorithm, which is a separate verification step.
- Well-known consensus protocols (Paxos, Raft) have published correctness proofs; when reusing such a protocol, the relevant verification task shifts from re-proving the algorithm to verifying that the implementation faithfully matches the proven specification and that the deployment's fault/network model matches the assumptions under which the proof holds.

#### 2. Model Checking of Protocol Specifications

Tools like TLA+, SPIN, or UPPAAL allow protocol specifications (often at a level of abstraction above the full implementation) to be exhaustively or bounded-model-checked against temporal logic properties.

```mermaid
flowchart TD
    A[Abstract Protocol Specification: TLA+/PlusCal, Promela, etc.] --> B[Define Safety Property: e.g. Agreement]
    B --> C[Define Liveness Property: e.g. Termination]
    C --> D[Model Checker Exhaustive/Bounded Exploration]
    D --> E{Counterexample Found?}
    E -->|Yes| F[Protocol Flaw or Missing Assumption Identified]
    E -->|No, within explored bound| G[Property Holds Within Model Scope]
    G --> H[Gap Remains: Does Implementation Match Model?]
```

**Key Points**

- Model checking a protocol specification is powerful for catching subtle logical errors (e.g., a race condition in leader election that only manifests under a specific message interleaving) that are extremely difficult to find through testing alone, since testing samples only a small fraction of possible interleavings.
- Bounded model checking (exploring only up to N robots, or up to K rounds/steps) is common when full exhaustive checking is intractable; verification reports must state the bound explored, since a "no counterexample found" result only rules out violations within that bound, not in general.
- This technique verifies the *specification*, not the deployed code — a specification-implementation gap (a known general software V&V concern) remains a distinct verification step, typically addressed through code-level testing, static analysis, or, less commonly, formal refinement proofs linking implementation to specification.

#### 3. Runtime Verification / Monitoring

Rather than proving correctness in advance, runtime verification instruments the deployed system to check specification compliance during actual execution, flagging violations as they occur.

**Key Points**

- Runtime verification is particularly valuable for consensus/coordination systems because some properties (e.g., agreement across the whole fleet at a given moment) are only observable by collecting and cross-checking state from multiple robots — this is naturally suited to a monitoring approach layered over the deployed system rather than in-code assertions on a single robot.
- Runtime monitors are typically synthesized automatically from the same formal temporal-logic specification used for offline model checking, providing consistency between the pre-deployment verification artifact and the deployment-time safety net.
- Runtime verification detects violations after they occur (or as they occur) rather than proving their absence in advance — it is a complementary safety net, not a substitute for prior formal or statistical verification.

#### 4. Fault and Network Injection Testing

Deliberately introducing message delay, loss, reordering, and robot crashes into a test environment to check whether the protocol maintains its claimed properties under the fault model it was designed for — and, importantly, to check its behavior once that fault model is exceeded.

**Key Points**

- A key testing goal is characterizing **failure behavior beyond the verified fault bound** — e.g., if a protocol is designed to tolerate up to $f$ crash faults, testing with $f+1$ faults verifies that the system fails safely (e.g., halts/blocks) rather than violating agreement (e.g., silently producing an incorrect but "decided" result), which is a materially different and more dangerous failure mode.
- Chaos-engineering-style fault injection (randomly and continuously injecting network/robot faults during extended test runs) is increasingly used to surface rare timing-dependent consensus bugs that deterministic test cases miss.

### Verifying Task Allocation as a Coordination Problem

**Key Points**

- Market-based and auction-based task allocation protocols require verification of properties distinct from classical consensus: **no double-assignment** (no task assigned to two robots simultaneously), **no orphaned tasks** (every task is eventually assigned, if allocatable), and often **bounded suboptimality** (the resulting allocation is within some factor of optimal, since many practical protocols trade global optimality for decentralization and speed).
- Verifying bounded suboptimality typically requires comparing the distributed protocol's output against a centralized optimal solver's output over a representative task/environment distribution — this is inherently a statistical/empirical verification exercise, not a pure formal proof, because the theoretical worst-case bound (if one exists for the protocol) may be far looser than typical-case performance.

### Example Verification Case: Leader Election Under Partial Synchrony

```plaintext
Protocol: Bully-variant leader election, 8-robot fleet
Verified Properties:
  - Safety (Agreement): At most one leader active at any time
  - Liveness (Termination): A leader is elected within bounded time
    after network stabilizes (eventual synchrony assumption)
Model Checking:
  Tool: TLA+ / TLC model checker
  Bound: Exhaustive for fleet size <= 5, bounded exploration (10,000 states)
    for fleet size 6-8
  Result: No agreement violation found within explored state space;
    termination verified under eventual-synchrony assumption
Fault Injection Testing (implementation-level):
  Injected faults: up to 3 simultaneous robot crashes (f=3, fleet size 8,
    protocol tolerance threshold f_max=3)
  At f=3: Agreement maintained in all 500 trial runs; election completed
    within 4.2s (mean), 7.8s (p99)
  At f=4 (beyond tolerance): System correctly detected quorum loss and
    entered safe-halt state in 500/500 trials (no agreement violation,
    no silent incorrect election)
Disposition: PASS within stated fault bound; safe-degradation behavior
  confirmed beyond stated bound
```

### Network Model Verification as a Prerequisite

**Key Points**

- Because consensus correctness proofs are conditional on network model assumptions (synchronous, partially synchronous, or asynchronous with specific relaxations), a verification program must include validating that the actual deployment network satisfies the assumed model — this is sometimes overlooked because it sits at the boundary between "algorithm verification" and "systems/network engineering" and can fall through organizational gaps.
- Techniques include empirical measurement of message delay distributions in the target deployment environment (e.g., warehouse RF conditions) compared against the bound the protocol's correctness proof assumes, and explicit test coverage of the boundary/edge conditions (e.g., delay just above the assumed bound).

### Common Pitfalls

**Key Points**

- Verifying agreement (safety) and assuming termination (liveness) follows automatically, when the two properties often require separate proofs and can fail independently, especially under different fault severities.
- Reusing a published, proven-correct consensus algorithm (e.g., Raft) but implementing it with subtle deviations (e.g., different timeout handling) that invalidate the original correctness proof, then treating the citation to the original proof as sufficient verification evidence for the actual implementation.
- Treating model checking results as covering the implementation, when the model checker was run only against an abstract specification with a stated exploration bound.
- Never empirically validating that the real network environment satisfies the synchrony/timing assumptions the protocol's correctness proof depends on.
- Testing fault tolerance only up to the protocol's designed threshold and never checking behavior just beyond that threshold, missing dangerous silent-failure modes versus safe-halt modes.

### Related Topics

- TLA+ and Model Checking Tooling for Distributed Robot Protocols
- FLP Impossibility and Practical Consensus Relaxations (Partial Synchrony, Randomization)
- Runtime Verification and Monitor Synthesis from Temporal Logic
- Fault Injection and Chaos Engineering for Distributed Robot Coordination
- Market-Based and Auction-Based Task Allocation Verification
- Byzantine Fault Tolerance Bounds in Robot Fleet Consensus
- Network Delay and Synchrony Model Validation in Deployment Environments
- Distributed Map Merging Consistency Verification
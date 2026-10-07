## Communication Reliability and Network Partition Testing


### Overview

Communication reliability and network partition testing verifies that a multi-robot system behaves correctly — or at minimum, safely — under realistic and adversarial network conditions: message delay, loss, reordering, bandwidth constraints, and full or partial network partitions that split the fleet into isolated groups. Where distributed consensus verification focuses on protocol correctness given stated network assumptions, this item focuses on empirically and systematically validating that the deployed communication infrastructure actually behaves within those assumptions, and on characterizing what happens when it does not.

### Why This Is a Distinct Verification Concern

**Key Points**

- Protocol-level verification (e.g., proving a consensus algorithm correct under "partial synchrony") is conditional on network behavior — it verifies "if the network behaves this way, the protocol is correct," not "the network behaves this way." Communication reliability testing closes that gap by validating the network side of the conditional.
- Real robot networks (Wi-Fi, mesh radio, cellular, acoustic underwater, optical) exhibit failure characteristics that differ significantly from the idealized models used in protocol proofs: multipath fading, interference, mobility-induced handoff, bandwidth contention under load, and physical obstruction are common in deployed fleets and often absent from simulation-only testing.
- Network partitions are a particularly important failure class because they can silently violate assumptions (like "eventual message delivery") that many coordination protocols depend on — a partition doesn't necessarily look like an error, it can look like normal operation from within each isolated sub-group, making it a failure mode prone to being missed by naive testing.

### Taxonomy of Network Fault Conditions to Test

| Fault Type | Description | Typical Real-World Cause |
| --- | --- | --- |
| Message delay | Increased but bounded latency | Congestion, distance, retransmission |
| Message loss | Packets dropped, never delivered | Interference, signal attenuation, buffer overflow |
| Message reordering | Packets arrive out of send order | Multi-path routing, retransmission |
| Message duplication | Same message delivered multiple times | Retransmission without deduplication |
| Bandwidth throttling | Reduced available throughput | Contention among many robots sharing spectrum |
| Full partition | Two or more subgroups cannot communicate at all | Physical obstruction, range limits, jamming |
| Partial/asymmetric partition | A can reach B, but B cannot reach A | Directional antenna effects, differing transmit power |
| Intermittent connectivity | Connectivity flickers on/off rapidly | Mobile robots moving through variable-signal zones |
| Clock skew/drift | Robots' local clocks diverge over time | Independent hardware clocks without reliable sync |

### Network Fault Injection Test Architecture

```mermaid
flowchart TD
    A[Robot Fleet Under Test] --> B[Network Emulation Layer]
    B --> C{Fault Injection Controller}
    C --> D[Delay Injection]
    C --> E[Packet Loss Injection]
    C --> F[Partition Injection]
    C --> G[Bandwidth Throttle Injection]
    D --> H[Observed System Behavior]
    E --> H
    F --> H
    G --> H
    H --> I[Property Checker: Safety/Liveness/Consistency Violations?]
    I --> J[Test Report: Pass/Fail per Fault Scenario]
```

### Test Techniques and Tooling Approaches

#### 1. Network Emulation

Software tools intercept and manipulate network traffic between simulated or real robots to reproduce specific fault conditions in a controlled, repeatable way.

**Key Points**

- Linux traffic control (`tc`/`netem`) is a widely used tool for injecting delay, loss, reordering, duplication, and bandwidth limits at the OS network-stack level, and is commonly used in robotics test environments running Linux-based robot middleware (e.g., ROS/ROS 2 nodes communicating over standard IP networking).
- Network emulation enables **deterministic, repeatable fault scenarios**, which is essential because real-world RF testing (see below) is often difficult to reproduce exactly, making emulation the primary tool for regression testing of network-related fixes.

**Example** (`netem` packet loss and delay injection, Linux):

```bash
# Inject 150ms +/- 20ms delay and 5% packet loss on eth0
sudo tc qdisc add dev eth0 root netem delay 150ms 20ms loss 5%

# Simulate a full partition by dropping all traffic to a peer's IP
sudo iptables -A OUTPUT -d 192.168.1.42 -j DROP
sudo iptables -A INPUT -s 192.168.1.42 -j DROP

# Remove the injected fault after test
sudo tc qdisc del dev eth0 root
sudo iptables -D OUTPUT -d 192.168.1.42 -j DROP
sudo iptables -D INPUT -s 192.168.1.42 -j DROP
```

#### 2. RF-Level / Physical-Layer Testing

Testing actual radio behavior using RF-shielded environments, attenuators, or controlled physical distance/obstruction, to validate real wireless behavior rather than relying solely on network-stack emulation.

**Key Points**

- RF-level testing captures failure modes that pure network-stack emulation cannot, such as interference from other 2.4/5GHz devices, multipath effects from physical environment geometry, and real hardware radio behavior under marginal signal strength — none of which are visible if faults are only injected in software above the radio layer.
- Anechoic chambers or RF-shielded test cells with programmable attenuators allow controlled, repeatable degradation of signal strength to characterize the actual range/reliability curve of the fleet's radio hardware, which then informs realistic parameters for higher-level emulation and simulation.

#### 3. Chaos Engineering for Robot Fleets

Continuous, often randomized, fault injection during extended test runs (rather than isolated single-scenario tests), intended to surface rare or compound failure modes that scripted individual test cases miss.

**Key Points**

- Chaos-style testing for MRS typically randomizes the timing, duration, and combination of network faults (e.g., simultaneously injecting a partition on one subnet while degrading bandwidth on another) across long-duration runs, which is effective at surfacing interaction bugs between independently-designed fault-handling mechanisms.
- This approach complements, rather than replaces, targeted scenario-based testing: targeted tests verify specific known-risk scenarios with clear pass/fail criteria; chaos testing is exploratory and aims at discovering unknown failure modes.

#### 4. Partition Scenario Testing (Split-Brain Testing)

Specifically constructing network partitions that split the fleet into two or more groups, each of which continues operating, to verify the system's designed behavior for this scenario — often called "split-brain" testing by analogy with the same term in distributed database systems.

**Key Points**

- Split-brain scenarios are high-value tests because they can expose a specific dangerous failure mode: each partition believing it has quorum/authority and taking contradictory actions (e.g., two sub-groups both electing a leader and issuing conflicting commands), which directly violates the agreement/safety properties that consensus verification is meant to guarantee.
- A well-designed system should have an explicit, verifiable partition-handling policy — e.g., "the minority partition (by robot count or by connectivity to a fixed reference point) enters a safe-halt state" — and testing must confirm this policy is actually what the implementation does under a real induced partition, not merely what the design document claims.

### Partition Test Case Example

```plaintext
Test ID: NETPART-07
Scenario: 10-robot fleet split into groups of 6 and 4 via induced partition
  (iptables DROP between group subnets), sustained for 120 seconds
Property Under Test: No two robots simultaneously believe they are the
  active fleet leader during or after the partition
Fault Injection Method: iptables rule pair applied at t=30s, held for 120s,
  removed at t=150s
Expected Behavior (per design spec):
  - Majority partition (6 robots) elects/retains a leader after quorum-loss
    detection timeout (spec: 15s)
  - Minority partition (4 robots) detects quorum loss and enters safe-halt
    within 15s of partition onset
  - Upon partition healing (t=150s), minority robots rejoin under the
    majority's leader without duplicate leadership claim
Result:
  - Majority partition retained leader correctly (0 violations, 20 trials)
  - Minority partition entered safe-halt at mean 14.1s (max 16.8s across
    20 trials) -- 2/20 trials exceeded the 15s spec threshold
  - Rejoin after healing: correct in 20/20 trials, no duplicate leadership
Disposition: MARGINAL FAIL on minority safe-halt timing (2/20 trials
  exceeded spec) -- root-cause timeout configuration before re-test
```

### Recovery and Reconciliation Testing

**Key Points**

- Verification must cover not just behavior *during* a partition or degraded-network period, but also correct **reconciliation** behavior when connectivity is restored — e.g., merging divergent state (shared maps, task queues) that evolved independently in isolated sub-groups without introducing inconsistency.
- State reconciliation testing should specifically probe conflicting-update scenarios: what happens if both isolated groups made contradictory updates to shared state during the partition (e.g., two groups both mark the same task as "assigned" to different robots) — the reconciliation policy (e.g., timestamp-based, vector-clock-based, or manual conflict flagging) must be explicitly tested against constructed conflict scenarios, not just the trivial no-conflict case.

### Metrics and Acceptance Criteria for Communication Reliability

| Metric | Description | Example Acceptance Criterion |
| --- | --- | --- |
| Message delivery ratio | Fraction of sent messages successfully delivered under nominal load | ≥ 99% under specified interference profile |
| Partition detection latency | Time from actual partition onset to system-level detection | ≤ specified timeout, e.g., 15s, at defined percentile (e.g., p99) |
| Safe-degradation compliance | Fraction of trials where minority/degraded partition correctly enters designed safe state | 100% (safety-critical properties typically require zero tolerance, unlike performance metrics) |
| Reconciliation correctness | Fraction of trials where post-partition state merge produces no inconsistency | 100% for safety-relevant state; documented tolerance for non-critical state |
| Recovery time | Time from connectivity restoration to full normal operation | ≤ specified bound, application-dependent |

[Inference] The specific numeric thresholds above are illustrative; actual acceptance criteria must be derived from the application's safety case and mission requirements rather than assumed as universal defaults, since appropriate values vary enormously between, e.g., a warehouse AMR fleet and a safety-critical search-and-rescue swarm.

### Distinguishing Delay-Tolerant vs Safety-Critical Communication Requirements

**Key Points**

- Not all robot communication has the same reliability requirement — telemetry/logging traffic may tolerate significant loss and delay, while safety-relevant messages (e.g., collision-avoidance broadcasts, e-stop propagation) typically require much stronger delivery guarantees or fallback behaviors (e.g., local autonomous safety action if the expected safety message is not received within a bounded window).
- Verification plans should classify message types by criticality and set differentiated test acceptance criteria accordingly, rather than applying a single blanket reliability target across all traffic — a system that meets a 99% delivery target for telemetry but silently applies that same tolerance to safety-critical messages can be systematically unsafe.

### Common Pitfalls

**Key Points**

- Testing communication reliability only through network-stack emulation, never validating with real RF hardware in a representative physical environment, missing interference and multipath effects specific to real radios.
- Treating a network partition as a rare edge case tested once, rather than a normal operating condition that should be tested repeatedly across varied timing, duration, and fleet-composition scenarios.
- Verifying partition detection and safe-halt behavior but never testing the reconciliation/rejoin behavior after connectivity is restored, leaving a significant class of state-consistency bugs undetected.
- Applying a single uniform reliability target across all message types instead of differentiating safety-critical from best-effort traffic, which can mask insufficient guarantees on the messages that matter most.
- Relying solely on scripted, single-scenario fault tests and never conducting extended chaos-style testing, missing compound or rare-timing failure modes.

### Related Topics

- Linux Traffic Control (tc/netem) for Robot Network Fault Injection
- RF Testing Environments and Anechoic Chamber Validation for Robot Fleets
- Split-Brain and Quorum-Loss Handling Verification
- Vector Clocks and State Reconciliation After Network Partition
- Chaos Engineering Practices for Distributed Robot Systems
- Message Criticality Classification and Differentiated QoS Verification
- Distributed Consensus and Coordination Verification
- Clock Synchronization Testing in Distributed Robot Fleets
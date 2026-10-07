## Integration Testing Strategies for Multi-Module Systems


### Overview

Integration testing verifies that independently-developed modules correctly cooperate when composed into a working system — the layer of verification specifically concerned with interfaces, timing, and emergent behavior between modules rather than any single module's internal logic. Where unit testing (covered earlier) isolates components behind mocks and SIL testing validates the full software stack against a simulated plant, integration testing occupies a distinct, narrower concern: does module A's actual output correctly satisfy module B's actual input assumptions, when both run together as real, un-mocked components. This is the layer where interface mismatches, timing assumptions, and contract violations between teams surface — defects invisible to both unit tests (which mock the very boundary in question) and full-system simulation (which may mask a two-module interface bug behind compensating behavior elsewhere in the stack).

### Why Integration Testing Is a Distinct Concern

A multi-module robotic system can have every module pass its unit tests in complete isolation while still failing catastrophically when composed, because unit tests validate a module's behavior against its *own* assumptions about its collaborators — assumptions that may not match what those collaborators actually do.

```mermaid
flowchart TD
    A[Module A - Passes Unit Tests] --> C[Composed System]
    B[Module B - Passes Unit Tests] --> C
    C --> D{Interface Assumptions Actually Match?}
    D -- Yes --> E[Integration Succeeds]
    D -- No --> F[Integration Failure - Invisible to Either Module's Unit Tests]
```

The canonical example: module A publishes a pose estimate assuming a right-handed coordinate frame; module B consumes it assuming left-handed. Each module's unit tests pass, because each tests its own logic against its own internally consistent assumption — only integration testing, which runs both together, exposes the mismatch.

### Interface Contract Testing

The most direct integration testing technique is validating that a module's actual published interface conforms to its documented/agreed contract, independent of the actual consuming module:

```python
def test_localization_node_publishes_conformant_pose_message():
    node = launch_node("localization_node")
    received = subscribe_and_capture(node, topic="/pose_estimate", timeout_s=5.0)
    assert received is not None
    # Contract checks: message structure, units, coordinate frame convention
    assert received.header.frame_id == "map"
    assert -1.0 <= received.pose.orientation.w <= 1.0  # valid quaternion component range
    assert is_normalized_quaternion(received.pose.orientation, tolerance=1e-3)
```

This pattern — testing a module's output against its *contract* rather than against a specific consuming module — allows contract violations to be caught even before a second module exists to consume the message, and lets producer and consumer teams test against a shared, versioned contract rather than against each other's current implementation.

### Pairwise and Bus-Level Integration Testing

For middleware-based systems (e.g., ROS 2), integration tests typically bring up a real subset of the node graph — the actual nodes, communicating over the actual message bus — rather than mocking either side:

```python
def test_perception_to_planning_integration():
    # Bring up BOTH real nodes, communicating over the real message bus
    perception_node = launch_node("object_detector")
    planning_node = launch_node("path_planner")
    inject_synthetic_sensor_data(scenario="static_obstacle_in_corridor")

    planned_path = subscribe_and_capture(planning_node, "/planned_path", timeout_s=3.0)
    assert planned_path is not None
    assert path_avoids_region(planned_path, obstacle_region_from_scenario())
```

This differs from SIL testing in scope: rather than running the entire software stack against a simulated plant, a pairwise integration test deliberately narrows focus to a specific two-or-three-node interaction, injecting synthetic input at the boundary immediately upstream of the pair under test — trading full-system realism for a faster, more targeted test that isolates exactly which module pairing is responsible when it fails.

### Integration Test Topology Strategies

```mermaid
flowchart TD
    A[Full Node Graph - All Modules] --> B[Bottom-Up Integration]
    A --> C[Top-Down Integration]
    A --> D[Pairwise/Targeted Integration]
    B --> E[Start with Lowest-Level Modules, Add Upward]
    C --> F[Start with Top-Level Orchestration, Stub Lower Modules Progressively]
    D --> G[Test Specific Module Pairs in Isolation from Rest of Graph]
```

- **Bottom-up integration**: lower-level modules (drivers, estimators) are integrated and tested first, then progressively composed with higher-level modules (planning, mission logic) — catches foundational interface issues early, but delays testing of top-level orchestration logic until much of the stack is assembled.
- **Top-down integration**: top-level orchestration/mission logic is integrated first, with lower-level modules initially stubbed and progressively replaced by real implementations — validates high-level coordination logic early, at the cost of stubs potentially masking lower-level interface issues until later replacement.
- **Pairwise/targeted integration**: specific module pairs suspected or known to have complex interaction (e.g., perception-to-planning handoff) are tested in isolation from the rest of the graph — efficient for known high-risk interfaces, but does not by itself provide broad coverage of the full graph.

Most mature robotics integration testing practice combines these: pairwise targeted tests for known high-risk interfaces (developed early and run frequently), supplemented by periodic full-graph integration tests that provide broader, if less granular, coverage.

### Timing and Synchronization Testing

A class of integration defects specific to distributed, asynchronous robotic systems involves message timing and synchronization rather than message content correctness:

- **Message ordering assumptions**: verifying that a downstream module correctly handles messages arriving out of the order an upstream module's internal logic might assume, given that middleware transport does not always guarantee strict ordering across topics.
- **Staleness/synchronization tolerance**: verifying that time-sensitive fusion logic (e.g., combining a camera frame with a synchronized IMU reading) correctly handles realistic inter-message timing skew rather than assuming perfectly synchronized arrival.
- **Deadline/latency budget verification**: for real-time-sensitive chains (sensor read → perception → planning → control command), integration testing verifies the *end-to-end* latency budget is met, since each module's individually-measured latency can sum to a violation even when no single module exceeds its own local latency target.

$$L_{total} = \sum_{i=1}^{n} L_i + \sum_{i=1}^{n-1} L_{transport,i}$$

The end-to-end latency $L_{total}$ includes not only each module's own processing latency $L_i$ but the inter-module transport latency $L_{transport,i}$ at each hop — a quantity that is structurally invisible to any single module's unit tests and is a defining reason integration testing must exist as a distinct verification layer.

### Fault Propagation Testing

Integration testing should verify not only nominal-path cooperation between modules but how a fault in one module propagates to (or is correctly contained from) its collaborators:

```mermaid
flowchart TD
    A[Inject Fault in Module A] --> B{Module B's Observed Behavior}
    B -- Correctly Detects Stale/Invalid Input --> C[Enters Defined Safe Fallback]
    B -- Silently Continues on Invalid Input --> D[Fault Propagation Defect]
    C --> E[Integration Test Passes]
    D --> F[Integration Test Fails - Missing Fault Containment]
```

A common integration test pattern deliberately stops publishing from an upstream node (or publishes clearly invalid data) mid-test and asserts the downstream module transitions to a defined degraded/safe state within a bounded time, rather than silently consuming stale or invalid data as if it were current — this connects directly to the fault-handling state machine testing described under unit testing strategies, but here verifies the *actual cross-module* fault response rather than a mocked one.

### Contract Versioning and Backward Compatibility

As modules evolve independently under modular, agile development, integration testing must also verify that interface changes remain compatible across the versions actually deployed together, particularly relevant to systems with rolling or partial fleet updates (as covered under fleet-wide deployment strategies):

- **Schema compatibility testing**: verifying that a newer message schema version remains parseable (or gracefully rejected, never silently misinterpreted) by a consumer still running a previous compatible version.
- **Contract regression testing on interface changes**: any change to a shared message definition or service interface triggers integration tests against all currently-supported consumer versions, not just the latest, to catch breaking changes before they reach a fleet with mixed software versions.

### Integration Test Environment Design

Integration tests occupy a middle ground in execution environment complexity — heavier than unit tests (real middleware processes, real inter-process communication) but typically lighter than full SIL (not necessarily requiring a full plant simulation, often using synthetic/injected data at module boundaries instead):

| Aspect | Unit Test | Integration Test | SIL Test |
| --- | --- | --- | --- |
| Modules under test | One, mocked collaborators | Two or more, real implementations | Full stack |
| Plant/environment | None | Often synthetic/injected data | Full simulation |
| Primary concern | Internal logic correctness | Interface/contract/timing correctness | End-to-end behavioral correctness |
| Typical execution speed | Milliseconds | Seconds | Seconds to minutes |

### Common Pitfalls

- **Assuming full unit test coverage implies integration correctness**: as illustrated at the outset, this is the central misconception integration testing exists to correct — unit test coverage says nothing about whether modules' mutual assumptions actually align.
- **Testing only nominal-path module cooperation**: covering only the happy-path handoff between modules while neglecting fault propagation and timing-edge-case testing leaves exactly the failure modes most likely to cause field incidents unverified.
- **Full-graph-only integration testing with no targeted pairwise tests**: relying solely on full-system integration tests makes failure localization slow and difficult, since a full-graph test failure does not by itself indicate which module pairing is at fault — targeted pairwise tests exist specifically to make this localization fast.
- **Neglecting cross-version contract testing in rolling-update fleets**: verifying interface compatibility only against the latest module versions, while the actual fleet may run mixed versions during a staged rollout, can miss compatibility regressions that only manifest in that intermediate, mixed-version state.

**Related Topics:**

- Interface contract definition and versioned schema compatibility testing
- Bottom-up, top-down, and targeted pairwise integration topology strategies
- End-to-end latency budget verification for real-time sensor-to-actuation chains
- Fault propagation and containment testing across module boundaries
- Cross-version compatibility testing for rolling fleet deployment scenarios
- Relationship between integration testing, unit testing, and SIL verification tiers
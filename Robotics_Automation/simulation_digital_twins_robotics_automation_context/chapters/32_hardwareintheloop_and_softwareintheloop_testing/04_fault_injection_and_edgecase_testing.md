## Fault injection and edge-case testing

### Conceptual Foundations

Fault injection is the deliberate introduction of faults, errors, or anomalous conditions into a system under test — sensor failures, communication faults, actuator degradation, timing violations, or environmental extremes — in order to observe and validate the system's response, specifically its ability to detect the fault, degrade gracefully, and fail safely rather than fail catastrophically or silently. Edge-case testing is the closely related practice of exercising the system at or beyond the boundaries of its normal operating envelope, where behavior is most likely to diverge from nominal expectations. Within hardware-in-the-loop and software-in-the-loop contexts specifically, both practices are elevated from a general test-design technique (as introduced under test case design earlier in this curriculum) to a *primary justification* for HIL/SIL testing's existence: many fault and edge-case scenarios are unsafe, destructive, or simply impossible to reproduce reliably on physical hardware in its intended operating environment, making simulated fault injection the only practical venue for validating fail-safe behavior before deployment.

The critical design principle distinguishing rigorous fault injection from ad hoc "break things and see what happens" testing is that each injected fault must be **traceable to a specific, justified failure mode** — ideally derived from a formal failure mode and effects analysis (FMEA) or comparable hazard analysis — and paired with an **explicit expected response** (fault detected within a bounded time, system enters a defined safe state, degraded operation continues within stated performance bounds) against which the observed behavior is evaluated, rather than an unstructured exploration with no predefined pass/fail criterion.

### Categories of Injectable Faults

**Sensor faults.** Signal dropout (sensor stops producing data entirely), stuck-at faults (sensor output freezes at a fixed value), out-of-range or physically implausible values, increased noise or degraded precision, systematic bias/drift, and delayed or intermittent data delivery. Because HIL rigs generate sensor signals at the I/O interface layer rather than sourcing them from genuine physical sensors, injecting these faults is typically a matter of modifying the signal generation logic at that layer — safely and repeatably — rather than requiring physical damage to real sensor hardware.

**Actuator faults.** Reduced torque/force output, response saturation, position/velocity limiting, complete actuator failure (no response to commands), and actuator response delay or lag beyond nominal specification. In a HIL context, these are typically injected by modifying how the plant simulation translates received actuator commands into simulated physical response, rather than at the command-generation side.

**Communication faults.** Message loss, corruption, out-of-order delivery, excessive latency or jitter beyond the timing budgets discussed under real-time operating system considerations, and complete communication link failure — particularly relevant given that HIL rigs already implement the genuine communication protocol stack (CAN, EtherCAT, DDS-based middleware) as part of achieving interface fidelity, making protocol-level fault injection a natural extension of that existing infrastructure.

**Timing and computational faults.** Deadline overruns, task scheduling jitter beyond tolerance, processor/resource exhaustion, and clock synchronization faults across distributed rig components — directly exercising the real-time guarantees that RTOS-level rig design exists to provide, by deliberately violating them in controlled ways to confirm the system under test degrades appropriately rather than behaving unpredictably.

**Environmental and disturbance faults.** Unexpected obstacles, extreme or out-of-envelope environmental conditions (temperature, lighting, terrain), external physical disturbances (collisions, pushes, wind loading for outdoor/aerial systems), and combinations of environmental factors outside the nominal operational design domain.

**Software/logic faults.** Corrupted internal state, unexpected input sequences or message ordering, resource exhaustion (memory, queue overflow), and race-condition-triggering timing patterns — typically requiring closer integration with the software under test than pure I/O-level fault injection, since these faults originate inside the software rather than at its external interfaces.

### Fault Injection Architecture

```mermaid
flowchart TD
    A[Failure Mode Analysis / FMEA] --> B[Derive Candidate Fault Scenarios]
    B --> C{Fault Category}
    C --> D[Sensor Fault: Dropout, Stuck-At, Noise, Bias]
    C --> E[Actuator Fault: Degraded Response, Saturation, Failure]
    C --> F[Communication Fault: Loss, Corruption, Latency]
    C --> G[Timing Fault: Deadline Overrun, Jitter, Sync Loss]
    C --> H[Environmental / Disturbance Fault]
    D --> I[I/O Interface Layer Fault Injector]
    E --> I
    F --> J[Communication Stack Fault Injector]
    G --> K[Real-Time Scheduler Fault Injector]
    H --> L[Plant Simulation Environment Injector]
    I --> M[Device / Software Under Test]
    J --> M
    K --> M
    L --> M
    M --> N[Observe Response]
    N --> O{Fault Detected Within Bound?}
    O -->|No| P[Fault Detection Failure - Defect]
    O -->|Yes| Q{Safe State or Graceful Degradation?}
    Q -->|No| R[Unsafe Response - Defect]
    Q -->|Yes| S[Pass - Log Detection Time and Response Behavior]
    P --> T[Defect Report / Design Review]
    R --> T
```

### Fault Injection Points in HIL/SIL Architecture

A key design decision in building fault injection capability is **where** in the test architecture the fault is introduced, since different injection points exercise different layers of the system's fault-handling logic:

| Injection Point | What It Exercises | Typical Mechanism |
| --- | --- | --- |
| I/O interface / signal level | Sensor/actuator driver-level fault handling, low-level signal validation | Modify simulated signal generation at the HIL rig's I/O interface hardware or its driving software |
| Communication protocol layer | Bus-level fault handling, message validation, timeout/retry logic | Inject corruption, loss, or delay within the communication stack implementation used by the rig |
| Plant model / physics level | Higher-level system response to genuinely altered physical conditions | Modify the plant simulation's physical parameters or dynamics (e.g., simulate a seized joint, a degraded motor) |
| Software/application level | Internal software fault handling, state machine transitions, exception paths | Fault injection hooks within the software under test itself, or via a debugging/instrumentation interface |
| Environmental/scenario level | System-level behavior under adverse external conditions | Modify simulated environment parameters (obstacles, terrain, lighting, disturbances) within the scenario configuration |

Choosing the injection point deliberately, rather than only injecting at whichever point is most convenient to implement, ensures the test suite actually exercises the specific fault-handling layer intended — injecting a sensor fault at the plant-physics level (e.g., simulating a genuinely broken sensor's physical cause) tests different logic than injecting the same nominal fault symptom directly at the signal-interface level (e.g., simply corrupting the transmitted value), even though both might be loosely described as "the same sensor fault."

### Practical Example — Structured Fault Injection Scenario Definition

```python
from dataclasses import dataclass
from enum import Enum
from typing import Callable, Optional

class FaultCategory(Enum):
    SENSOR = "sensor"
    ACTUATOR = "actuator"
    COMMUNICATION = "communication"
    TIMING = "timing"
    ENVIRONMENTAL = "environmental"

@dataclass
class FaultInjectionScenario:
    name: str
    category: FaultCategory
    injection_point: str
    onset_time_s: float
    duration_s: Optional[float]  # None means persists for rest of run
    fault_apply_fn: Callable
    expected_detection_time_bound_s: float
    expected_response: str  # e.g., "protective_stop", "degraded_mode", "failover"
    traceable_failure_mode_id: str  # links back to source FMEA entry

def sensor_dropout_fault(sensor_channel: str):
    def apply(plant_state: dict) -> dict:
        plant_state["sensor_outputs"][sensor_channel] = None
        return plant_state
    return apply

def communication_latency_fault(added_latency_ms: float):
    def apply(comm_layer_state: dict) -> dict:
        comm_layer_state["injected_latency_ms"] = added_latency_ms
        return comm_layer_state
    return apply

fault_scenarios = [
    FaultInjectionScenario(
        name="lidar_dropout_mid_navigation",
        category=FaultCategory.SENSOR,
        injection_point="io_interface",
        onset_time_s=5.0,
        duration_s=3.0,
        fault_apply_fn=sensor_dropout_fault("lidar_front"),
        expected_detection_time_bound_s=0.2,
        expected_response="degraded_mode_reduced_speed",
        traceable_failure_mode_id="FMEA-SENS-014",
    ),
    FaultInjectionScenario(
        name="ethercat_bus_latency_spike",
        category=FaultCategory.COMMUNICATION,
        injection_point="communication_stack",
        onset_time_s=10.0,
        duration_s=0.5,
        fault_apply_fn=communication_latency_fault(added_latency_ms=15.0),
        expected_detection_time_bound_s=0.05,
        expected_response="protective_stop",
        traceable_failure_mode_id="FMEA-COMM-007",
    ),
]

def evaluate_fault_response(scenario: FaultInjectionScenario, run_log: dict) -> dict:
    detection_time = run_log.get("fault_detection_time_s")
    actual_response = run_log.get("system_response")
    detected_in_time = (
        detection_time is not None
        and (detection_time - scenario.onset_time_s) <= scenario.expected_detection_time_bound_s
    )
    correct_response = actual_response == scenario.expected_response
    return {
        "scenario": scenario.name,
        "traceable_to": scenario.traceable_failure_mode_id,
        "detected_in_time": detected_in_time,
        "correct_response": correct_response,
        "passed": detected_in_time and correct_response,
    }
```

The explicit `traceable_failure_mode_id` field and the separation of "detected in time" from "correct response" as independently evaluated criteria reflect the core rigor requirement for fault injection testing: a scenario that detects a fault but responds incorrectly, or responds correctly but too slowly, represents a genuinely different defect than one that fails at both, and conflating the two into a single pass/fail bit discards diagnostically useful information.

### Edge-Case Testing Beyond Explicit Fault Injection

Edge-case testing extends beyond injected component faults to include legitimate but extreme operating conditions that are not "faults" in the sense of something being broken, but rather boundary conditions of otherwise normal operation:

- **Extreme but valid input combinations** — maximum-rated payload combined with maximum-rated velocity combined with minimum-rated turning radius simultaneously, even though each individual parameter is within its own valid range.
- **Rare but legitimate environmental conditions** — worst-case lighting, worst-case surface friction, or worst-case sensor geometry occlusion that falls within the system's stated operational design domain but occurs infrequently enough that it may not be well-represented in nominal test coverage.
- **Startup, shutdown, and mode-transition edge cases** — behavior during system initialization, graceful shutdown, and transitions between operating modes (e.g., manual to autonomous handoff) are frequently under-tested relative to steady-state operation, despite being disproportionately likely locations for defects given the additional state-transition logic involved.
- **Long-duration and cumulative-effect edge cases** — numerical drift, resource leaks, or gradually accumulating state that only manifests after extended operation, which fault-injection scenarios focused on discrete, instantaneous fault events do not inherently cover, motivating the stress/long-duration test case category discussed under test case design.

### Integration with HIL and SIL Rig Capability

Fault injection capability is typically designed as a first-class feature of the test harness/rig architecture (as introduced under both SIL testing architectures and HIL rig design and integration) rather than bolted on afterward:

- In **SIL environments**, fault injection is comparatively straightforward to implement since the plant simulation model itself can be directly instrumented with fault-injection hooks at the software level, without needing to reproduce faults at genuine physical signal fidelity.
- In **HIL environments**, fault injection benefits directly from the I/O interface hardware's existing role generating and translating physical-level signals — since the rig already synthesizes sensor signals and communication protocol traffic rather than sourcing them from genuine hardware, introducing controlled faults into that synthesis is a natural extension rather than requiring separate fault-injection infrastructure, though communication and timing faults specifically may also require dedicated support within the deterministic communication layers and real-time scheduler discussed under RTOS considerations for HIL.
- **Repeatability** is a first-order requirement for both environments: a fault injection scenario should produce the same onset timing, duration, and fault characteristics on repeated execution (modulo any deliberately randomized elements), supporting its use within the regression testing practices discussed earlier in this chapter, where fault-response behavior should be re-verified as a standing regression check rather than validated only once.

### Evaluation Criteria and Reporting

- **Detection latency** — the time between fault onset and the system under test recognizing the fault has occurred, evaluated against an explicit maximum-acceptable-bound derived from the system's safety or performance requirements.
- **Response correctness** — whether the system's response matches the expected/required behavior for that specific fault (a defined safe state, a specific degraded-operation mode, a failover to redundant hardware), rather than merely "the system did something in response."
- **Graceful degradation characterization** — for faults where continued (degraded) operation rather than a full stop is the correct response, explicit performance bounds during degraded operation (reduced speed limits, reduced precision tolerances) should themselves be validated, not merely the binary fact that *some* degraded mode was entered.
- **Absence of unintended side effects** — confirming the injected fault and the system's response to it do not trigger unrelated, unintended behavior elsewhere in the system, which requires broader system-state monitoring during fault injection scenarios rather than narrowly monitoring only the directly faulted subsystem.
- **Traceability back to hazard/failure-mode analysis** — as emphasized above, maintaining explicit linkage from each fault injection scenario to the specific failure mode or hazard it was designed to validate against, directly supporting the credibility and validation evidence requirements discussed under model credibility assessment frameworks earlier in this curriculum.

[Inference] The emphasis on injection-point selection (I/O interface vs. communication layer vs. plant-physics level vs. software level) as a deliberate design decision, rather than an implementation convenience, follows from the same general test-design principle running through this curriculum: a test's validity depends on whether it genuinely exercises the intended defect class, and fault injection is no exception — a superficially similar fault injected at the wrong architectural layer can produce a passing result that does not actually validate the fault-handling logic of concern.

[Unverified] Specific detection-time bounds, response-mode definitions, and injection-point conventions shown in the examples above are illustrative rather than universal; appropriate values and architecture depend on the specific system's safety requirements and risk profile, consistent with the risk-informed rigor scaling discussed under model credibility assessment frameworks.

**Related Topics:**

- Test case design techniques as the broader methodology fault injection specializes
- Failure mode and effects analysis (FMEA) as the traceability source for fault scenarios
- Hardware-in-the-loop rig design and integration for physical-layer fault injection infrastructure
- Real-time operating system considerations for timing-fault injection specifically
- Regression testing strategies for maintaining fault-response validation over time
- Safety zone and collision-avoidance simulation as a domain-specific application of fault-response validation
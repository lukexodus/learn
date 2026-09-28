## Fault Injection and Edge Case Testing

<syllabot_broad_topic/>

### Overview

Fault injection is the deliberate introduction of errors, faults, or abnormal conditions into a system to verify that it detects, tolerates, or fails safely in response — rather than only verifying nominal behavior under expected conditions. Edge case testing is closely related: it targets boundary conditions and rare-but-valid inputs that sit at the extremes of a system's designed operating envelope. Together, these techniques address the failure modes that dominate real-world incidents in robotic and cyber-physical systems, where nominal-path testing alone provides limited assurance about behavior under sensor failure, communication loss, actuator saturation, or unanticipated input combinations.

### Key Points

- Fault injection targets **abnormal or failure conditions** (a sensor dies, a bus drops a frame, power sags); edge case testing targets **valid but extreme conditions** within the normal operating envelope (maximum payload, minimum turning radius, boundary timestamps) — the two are complementary, not synonymous.
- Faults can be injected at multiple levels: **software** (mocked exceptions, corrupted data structures), **signal/electrical** (open circuits, shorts, voltage sag, via HIL fault injection hardware), and **network/communication** (dropped packets, message reordering, bus-off conditions).
- The goal is not merely to observe a crash, but to verify a **specific, correct fault response**: detection, diagnostic reporting, graceful degradation, or transition to a defined safe state.
- Edge cases in robotics commonly arise from **physical/kinematic limits, numerical boundaries, and timing boundaries**, and are a disproportionate source of field defects relative to their apparent rarity because they are systematically under-tested by nominal-path test suites.

### Fault Injection Taxonomy

```mermaid
flowchart TB
    FI["Fault Injection"]
    SW["Software-Level
(mocked exceptions,
corrupted memory/state,
API error injection)"]
    SIG["Signal/Electrical-Level
(open circuit, short circuit,
voltage sag, noise injection)"]
    NET["Network/Communication-Level
(dropped frames, reordering,
latency injection, bus-off)"]
    TIME["Timing-Level
(clock skew, scheduling
jitter, deadline violation)"]

    FI --> SW
    FI --> SIG
    FI --> NET
    FI --> TIME
```

### Software-Level Fault Injection

Software-level fault injection substitutes real dependencies with test doubles that deliberately return errors, exceptions, or malformed data, typically applied at the unit and integration test levels.

**Example** — injecting a sensor read failure to verify a state estimator's fault-handling path:

```python
from unittest.mock import MagicMock
import pytest

class SensorReadError(Exception):
    pass

class StateEstimator:
    def __init__(self, imu_driver, fallback_estimate=None):
        self.imu_driver = imu_driver
        self.fallback_estimate = fallback_estimate
        self.consecutive_failures = 0

    def update(self):
        try:
            reading = self.imu_driver.read()
            self.consecutive_failures = 0
            return reading
        except SensorReadError:
            self.consecutive_failures += 1
            if self.consecutive_failures >= 3:
                raise RuntimeError("IMU failure threshold exceeded — entering safe state")
            return self.fallback_estimate  # degrade gracefully for transient faults

def test_estimator_tolerates_transient_sensor_faults():
    mock_imu = MagicMock()
    mock_imu.read.side_effect = [SensorReadError(), SensorReadError(), {"accel": 0.0}]
    estimator = StateEstimator(mock_imu, fallback_estimate={"accel": None})

    result1 = estimator.update()  # fault 1
    result2 = estimator.update()  # fault 2
    result3 = estimator.update()  # recovers

    assert result1 == {"accel": None}
    assert result2 == {"accel": None}
    assert result3 == {"accel": 0.0}
    assert estimator.consecutive_failures == 0

def test_estimator_enters_safe_state_after_persistent_fault():
    mock_imu = MagicMock()
    mock_imu.read.side_effect = SensorReadError()
    estimator = StateEstimator(mock_imu, fallback_estimate={"accel": None})

    with pytest.raises(RuntimeError, match="safe state"):
        for _ in range(3):
            estimator.update()
```

This verifies two distinct required behaviors: graceful degradation under a transient fault (fault 1 and 2), and escalation to a defined failure response once a persistence threshold is crossed (fault 3+) — both are meaningful correctness properties that nominal-path testing alone would never exercise.

### Signal and Electrical-Level Fault Injection

At the hardware/HIL level, fault injection is performed via relay or switch matrices capable of applying real electrical faults to signal lines under test-script control, verifying that the controller's real hardware fault-detection circuitry and firmware behave correctly against real electrical anomalies rather than simulated exceptions.

| Fault Type | Electrical Description | Typical Verification Target |
| --- | --- | --- |
| Open circuit | Signal line disconnected | Controller detects "sensor missing" / stuck-at condition |
| Short-to-ground | Signal line shorted to 0V | Controller detects out-of-range low reading, avoids false actuation |
| Short-to-supply | Signal line shorted to supply voltage | Controller detects out-of-range high reading |
| Voltage sag/brownout | Supply voltage reduced below nominal | Controller maintains safe behavior or triggers defined brownout response |
| Intermittent connection | Rapidly toggling connection (simulates a loose connector) | Controller does not oscillate between fault/no-fault states without hysteresis or debouncing |
| Signal noise injection | Superimposed noise on an otherwise valid signal | Filtering/plausibility-check logic rejects implausible transients |

This category of fault is a primary reason HIL rigs retain fault injection hardware even after extensive software-level fault injection has been performed at the unit level — an open circuit or short cannot be meaningfully represented by a mocked exception, since it also exercises the real analog front-end circuitry's response, not just the firmware's software logic.

### Network and Communication-Level Fault Injection

Robotic systems built on distributed middleware (ROS 2/DDS, CAN, EtherCAT) are vulnerable to communication-layer faults distinct from either software logic or electrical faults.

**Example** — a network fault injection test using a CAN bus tool to verify a controller's timeout-handling logic:

```python
import can
import time

def test_controller_handles_dropped_can_frames(can_bus):
    """Verifies the controller enters a defined fault state when its
    expected periodic status frame is not received within the timeout."""
    # Establish nominal operation
    can_bus.send(can.Message(arbitration_id=0x100, data=[0x01], is_extended_id=False))
    time.sleep(0.1)

    # Simulate dropped frames: stop sending expected periodic frame entirely
    # (in a real rig, this is done via a network fault injector or bus interruption)
    time.sleep(0.5)  # exceeds the controller's expected 200ms timeout

    status_frame = can_bus.recv(timeout=0.1)
    assert status_frame is not None, "No fault-status frame received"
    assert status_frame.data[0] == 0xFE, "Controller did not report communication timeout fault"
```

Common network fault categories: dropped/lost frames, frame reordering, injected latency, malformed/corrupted frames (invalid checksums), and bus-off conditions (CAN controller disconnects after excessive error frames) — each targets a distinct piece of a controller's communication fault-handling logic that nominal traffic never exercises.

### Edge Case Testing: Categories in Robotics

```mermaid
flowchart LR
    EDGE["Edge Case Categories"]
    KIN["Kinematic/Physical Limits
(joint limits, max payload,
min turning radius, singularities)"]
    NUM["Numerical Boundaries
(zero/near-zero denominators,
integer overflow, floating-point
precision limits)"]
    TIMEB["Timing Boundaries
(startup/shutdown transients,
clock rollover, race conditions
at state transitions)"]
    INPUT["Input Boundaries
(empty sensor arrays, maximum
sensor range, malformed messages)"]

    EDGE --> KIN
    EDGE --> NUM
    EDGE --> TIMEB
    EDGE --> INPUT
```

**Example** — an edge case test targeting a kinematic singularity in an inverse kinematics solver:

```python
import numpy as np
import pytest

def test_ik_solver_handles_near_singular_configuration(ik_solver):
    """Near a kinematic singularity, the Jacobian becomes near-singular;
    the solver must not return NaN, infinite, or discontinuous joint commands."""
    # Target pose that places the arm near full extension (a common singularity)
    near_singular_pose = np.array([0.999 * ik_solver.max_reach, 0.0, 0.0])

    joint_angles = ik_solver.solve(near_singular_pose)

    assert np.all(np.isfinite(joint_angles)), "Solver returned non-finite joint commands near singularity"
    assert np.all(np.abs(joint_angles) <= ik_solver.joint_limits), "Solver exceeded joint limits near singularity"

def test_ik_solver_rejects_unreachable_pose():
    """Beyond maximum reach is an edge case that must be explicitly rejected,
    not silently clamped or extrapolated."""
    unreachable_pose = np.array([ik_solver.max_reach * 1.5, 0.0, 0.0])

    with pytest.raises(ValueError, match="unreachable"):
        ik_solver.solve(unreachable_pose)
```

Kinematic singularities are a well-known source of numerically unstable behavior in inverse kinematics (the Jacobian matrix loses rank, and naive matrix inversion can produce extremely large or NaN joint velocity commands); an explicit test at the boundary of the reachable workspace verifies the solver degrades safely rather than merely working correctly for typical, well-conditioned poses.

### Combining Fault Injection with Edge Cases

The two techniques compound: an edge-case condition combined with a simultaneous fault often reveals defects that neither technique alone would surface, because fault-handling logic is frequently only validated under otherwise-nominal conditions.

**Example scenario**: a mobile robot operating at maximum rated payload (edge case) experiences a wheel encoder fault (fault injection) simultaneously — does the fault-handling logic's assumed dynamic response model still hold when the robot's effective inertia is at its rated maximum, or was the fault threshold tuned only against nominal-payload dynamics?

[Inference] This combinatorial approach is generally considered higher-value per test than either technique in isolation, since production incidents frequently involve a coincidence of a rare fault and an unusual operating condition rather than either alone, though the combinatorial space grows quickly and typically requires risk-based prioritization (e.g., FMEA-derived scenario selection) rather than exhaustive combination testing.

### Systematic Identification: FMEA as a Source of Test Cases

Failure Mode and Effects Analysis (FMEA) is commonly used as the upstream systematic process for identifying which faults and edge cases warrant dedicated test coverage, rather than relying solely on engineer intuition or ad hoc brainstorming.

| FMEA Element | Testing Implication |
| --- | --- |
| Failure mode (e.g., "speed sensor open circuit") | Becomes a specific fault injection test case |
| Effect (e.g., "uncontrolled overspeed") | Becomes the pass/fail criterion the test verifies is prevented |
| Severity/Occurrence/Detection ratings | Used to prioritize which failure modes receive dedicated automated test coverage vs. manual/periodic review |
| Existing controls | Cross-referenced against actual test coverage to identify untested "existing controls" — a common gap where a documented mitigation lacks a corresponding test |

### Common Pitfalls

- **Testing only single, isolated faults**: real incidents often involve fault combinations or a fault coinciding with an edge-case operating condition; a suite that only injects one fault at a time under otherwise-nominal conditions systematically under-tests this compound-failure space.
- **Verifying detection but not the complete response**: a test that confirms "a diagnostic trouble code was set" without also verifying the system reached and remained in the intended safe state leaves the more safety-relevant half of the fault response unverified.
- **Edge cases defined by intuition rather than the actual specified operating envelope**: edge case tests should be derived from documented limits (rated payload, joint limits, sensor range specifications) rather than informal assumptions about what "extreme" means, to ensure the boundary tested matches the boundary the system is actually specified against.
- **Fault injection hardware/software drifting from the real fault population**: [Unverified] the specific fault types and rates a fault injection suite covers should ideally be periodically reviewed against real field failure data, where available, so injected fault types remain representative of actual failure modes rather than a fixed set defined once at design time.

### Conclusion

Fault injection and edge case testing together address the portion of a robotic system's behavior space that nominal-path testing structurally cannot reach: abnormal conditions the system must detect and handle correctly, and valid-but-extreme conditions at the boundary of its designed operating envelope. Because both categories are disproportionately represented in real-world incidents relative to how often they occur in nominal operation, systematically deriving test cases from FMEA, combining faults with edge-case conditions rather than testing each in isolation, and verifying complete fault responses rather than mere detection are what separate a genuinely protective test suite from one that only demonstrates correct behavior under the conditions engineers happened to anticipate.

**Related Topics**

- Failure Mode and Effects Analysis (FMEA) as a systematic test-case source
- HIL fault injection hardware and relay/switch matrix design
- Kinematic singularity handling in inverse kinematics solvers
- Network fault injection tooling for CAN, EtherCAT, and DDS/ROS 2 systems
- Safe-state design and verification for cyber-physical systems
- Combinatorial and risk-based test case prioritization strategies
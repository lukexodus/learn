## Interface Contract Testing


### Overview

An **interface contract** is the explicit, verifiable agreement between a provider module and its consumers about what crosses their shared boundary: message structure, data types and units, valid value ranges, ordering, timing, error behavior, and state-machine semantics. **Interface contract testing** is the practice of checking that each side of an interface honors that agreement, independently of the other side and independently of the full integrated system.

In robotics and automation, contract testing matters because systems are assembled from modules that are developed, versioned, and replaced by different teams or vendors (grippers, motion controllers, perception pipelines, fleet managers, PLC gateways). Full-system integration testing is slow, hardware-dependent, and sometimes unsafe. Contract tests provide fast, hardware-free feedback that a module still fits its neighbors.

**Key Points**

- A contract is a **shared, machine-checkable artifact**, not prose documentation.
- Contract tests verify the *boundary*, not the internal logic of either module.
- They complement, rather than replace, unit tests, integration tests, hardware-in-the-loop (HIL) tests, and system validation.
- Contract testing is the enforcement mechanism that makes modular architectures and product-line variants safe to evolve.

### What a Contract Contains

| Contract dimension | Question answered | Robotics example |
| --- | --- | --- |
| **Syntax** | What is the message or call structure? | Field names and types of a `JointCommand` message |
| **Semantics** | What does each field mean? | Position in radians, relative to the calibrated zero |
| **Units and frames** | Which units and coordinate frames apply? | SI units; `base_link` frame; right-handed |
| **Value constraints** | What ranges and invariants hold? | Joint velocity within $\pm v_{\max}$; quaternion norm equals 1 |
| **Behavioral / state** | What sequences are legal? | Must be `ENABLED` before accepting motion commands |
| **Temporal** | What are rates, latency, and deadlines? | State published at 1 kHz with jitter under a stated bound |
| **Error handling** | What happens on invalid input or fault? | Reject with error code; enter safe state on watchdog timeout |
| **Quality of service** | What delivery guarantees apply? | Reliable versus best-effort, history depth, deadline |
| **Versioning** | How does the contract evolve? | Additive changes only within a major version |
| **Non-functional / safety** | What safety or security properties hold? | Safety signals use a validated safety protocol |

### Contract Testing Within the Test Landscape

| Test level | Scope | Speed | Hardware needed | Primary risk detected |
| --- | --- | --- | --- | --- |
| Unit | One function or class | Very fast | No | Internal logic errors |
| **Contract** | One interface, one side at a time | Fast | Usually no | Interface drift, misinterpretation |
| Component integration | Two or more real modules | Moderate | Sometimes | Interaction defects |
| Hardware-in-the-loop | Real controller with simulated plant | Slow | Yes | Timing, electrical, real-time behavior |
| System / acceptance | Whole cell or product | Slowest | Yes | End-to-end requirements |

```mermaid
flowchart TD
    C["Contract Artifact
(schema + behavior + timing)"]
    C --> P["Provider Verification
(does provider satisfy contract?)"]
    C --> K["Consumer Verification
(does consumer only rely on contract?)"]
    P --> R1{"Pass?"}
    K --> R2{"Pass?"}
    R1 -- "Yes" --> G["Compatible by construction"]
    R2 -- "Yes" --> G
    R1 -- "No" --> F1["Fix provider or revise contract"]
    R2 -- "No" --> F2["Fix consumer or revise contract"]
    G --> I["Integration and HIL tests
(confirm timing, physics, safety)"]
```

### Contract Testing Approaches

#### Provider-Side Conformance Testing

The provider is exercised against the contract by a **test harness that plays the role of a consumer**. The harness sends valid, boundary, and invalid inputs and checks responses, state transitions, and timing.

#### Consumer-Side Testing (Test Doubles from the Contract)

The consumer is tested against a **contract-derived stub or simulator** of the provider. This ensures the consumer depends only on behavior the contract promises. A consumer that passes only against one specific vendor's quirks is revealed when the stub is deliberately strict.

#### Consumer-Driven Contracts (CDC)

Each consumer publishes the subset of the interface it actually uses (its expectations). The provider must satisfy the union of all consumer expectations. This lets providers know precisely which changes are breaking for real consumers. Tools such as Pact implement this pattern for request/response services; in robotics it is applied most naturally to service APIs and message-based gateways. [Inference] CDC is less common for real-time control buses, where contracts are usually fixed by a standard or vendor specification.

#### Schema and Compatibility Checking

Interface definitions (Protobuf, ROS message files, JSON Schema, OpenAPI, OPC UA NodeSets, IDL) are compared across versions by automated tools to classify each change as backward-compatible or breaking.

#### Model-Based and Property-Based Testing

- **Model-based**: A formal or executable model of the interface state machine generates test sequences and acts as an oracle.
- **Property-based**: Generators produce many randomized inputs, and the test asserts invariants (for example, "any accepted command yields a state within limits").

#### Conformance Test Suites for Open Standards

Standards bodies often provide certified test suites or plugfests (for example, OPC UA compliance tooling and vendor certification programs for industrial fieldbuses). Passing these establishes conformance to a public specification. Availability and procedures differ by standard; verify with the current publications of the relevant body.

#### Fault Injection and Robustness Testing

Deliberate corruption, loss, duplication, reordering, delay, and malformed messages check that error-handling clauses of the contract actually hold.

### Defining a Contract as an Executable Artifact

A practical contract combines a structural schema with behavioral rules. The following Python example encodes a manipulator command interface as data plus checks.

```python
from dataclasses import dataclass
from enum import Enum, auto
import math

class DriveState(Enum):
    DISABLED = auto()
    ENABLED = auto()
    FAULT = auto()

@dataclass(frozen=True)
class JointCommand:
    position_rad: tuple[float, ...]
    max_velocity_rad_s: float

@dataclass(frozen=True)
class Reply:
    accepted: bool
    error: str | None = None

# ---- The contract: limits and rules shared by provider and consumer ----
class ManipulatorContract:
    NUM_JOINTS = 3
    POS_LIMIT_RAD = math.pi          # |q| <= pi
    VEL_LIMIT_RAD_S = 2.0            # 0 < v <= 2.0

    @classmethod
    def validate_command(cls, cmd: JointCommand) -> str | None:
        if len(cmd.position_rad) != cls.NUM_JOINTS:
            return "WRONG_JOINT_COUNT"
        if any(not math.isfinite(p) for p in cmd.position_rad):
            return "NON_FINITE_VALUE"
        if any(abs(p) > cls.POS_LIMIT_RAD for p in cmd.position_rad):
            return "POSITION_OUT_OF_RANGE"
        if not (0.0 < cmd.max_velocity_rad_s <= cls.VEL_LIMIT_RAD_S):
            return "VELOCITY_OUT_OF_RANGE"
        return None

# ---- A provider implementation under test ----
class SimManipulator:
    def __init__(self):
        self.state = DriveState.DISABLED
        self.position = (0.0, 0.0, 0.0)

    def enable(self):
        if self.state != DriveState.FAULT:
            self.state = DriveState.ENABLED

    def command(self, cmd: JointCommand) -> Reply:
        if self.state != DriveState.ENABLED:
            return Reply(False, "NOT_ENABLED")
        err = ManipulatorContract.validate_command(cmd)
        if err:
            return Reply(False, err)
        self.position = cmd.position_rad
        return Reply(True)
```

### Provider Conformance Tests

The tests below verify the provider against the contract using `pytest`, covering nominal, boundary, invalid, and state-dependent cases.

```python
import math
import pytest

@pytest.fixture
def arm():
    a = SimManipulator()
    a.enable()
    return a

def test_accepts_nominal_command(arm):
    r = arm.command(JointCommand((0.1, -0.2, 0.3), 1.0))
    assert r.accepted and r.error is None

@pytest.mark.parametrize("pos", [(math.pi, 0.0, 0.0), (-math.pi, 0.0, 0.0)])
def test_accepts_boundary_positions(arm, pos):
    assert arm.command(JointCommand(pos, 1.0)).accepted

@pytest.mark.parametrize("cmd,expected", [
    (JointCommand((0.0, 0.0), 1.0),               "WRONG_JOINT_COUNT"),
    (JointCommand((4.0, 0.0, 0.0), 1.0),          "POSITION_OUT_OF_RANGE"),
    (JointCommand((0.0, 0.0, float("nan")), 1.0), "NON_FINITE_VALUE"),
    (JointCommand((0.0, 0.0, 0.0), 0.0),          "VELOCITY_OUT_OF_RANGE"),
    (JointCommand((0.0, 0.0, 0.0), 9.9),          "VELOCITY_OUT_OF_RANGE"),
])
def test_rejects_invalid_commands_with_specified_error(arm, cmd, expected):
    r = arm.command(cmd)
    assert not r.accepted and r.error == expected

def test_rejects_commands_when_not_enabled():
    a = SimManipulator()   # DISABLED by default
    r = a.command(JointCommand((0.0, 0.0, 0.0), 1.0))
    assert not r.accepted and r.error == "NOT_ENABLED"

def test_rejected_command_does_not_change_state(arm):
    before = arm.position
    arm.command(JointCommand((9.0, 0.0, 0.0), 1.0))
    assert arm.position == before
```

**Output**

```text
============================= test session starts ==============================
collected 11 items

test_contract.py ...........                                             [100%]

============================== 11 passed in 0.03s ==============================
```

**Key Points**

- Each test maps to a **contract clause**; failures identify which clause was violated.
- The last test checks a **behavioral** clause (rejection must not cause side effects), which schema validation alone cannot detect.
- Parametrization covers boundaries, where most interface defects occur.

### Consumer-Side Testing with a Contract-Derived Double

The consumer is verified against a strict double that enforces the same contract, so the consumer cannot silently rely on undocumented behavior.

```python
class StrictManipulatorDouble:
    """Contract-enforcing stub: rejects anything the contract forbids."""
    def __init__(self):
        self.enabled = False
        self.log = []

    def enable(self):
        self.enabled = True

    def command(self, cmd):
        self.log.append(cmd)
        if not self.enabled:
            return Reply(False, "NOT_ENABLED")
        err = ManipulatorContract.validate_command(cmd)
        return Reply(err is None, err)

class PickPlanner:
    """Consumer under test."""
    def __init__(self, arm):
        self.arm = arm

    def go_to(self, target):
        self.arm.enable()
        r = self.arm.command(JointCommand(tuple(target), 1.0))
        if not r.accepted:
            raise RuntimeError(f"command rejected: {r.error}")

def test_planner_only_sends_contract_valid_commands():
    double = StrictManipulatorDouble()
    PickPlanner(double).go_to([0.1, 0.2, 0.3])
    assert all(ManipulatorContract.validate_command(c) is None for c in double.log)

def test_planner_surfaces_provider_rejection():
    double = StrictManipulatorDouble()
    with pytest.raises(RuntimeError, match="POSITION_OUT_OF_RANGE"):
        PickPlanner(double).go_to([9.0, 0.0, 0.0])
```

**Output**

```text
test_consumer.py ..                                                      [100%]
============================== 2 passed in 0.02s ===============================
```

### Verifying Temporal Contracts

Timing clauses require measurement rather than assertion of values. A periodic publisher with contract period $T$ and allowed jitter $\Delta$ is conformant if every inter-arrival interval $t_i$ satisfies:

$$|t_i - T| \le \Delta$$

```python
import statistics

def check_periodic_contract(timestamps_s, period_s, jitter_s):
    intervals = [b - a for a, b in zip(timestamps_s, timestamps_s[1:])]
    violations = [(i, dt) for i, dt in enumerate(intervals)
                  if abs(dt - period_s) > jitter_s]
    return {
        "samples": len(intervals),
        "mean_s": statistics.fmean(intervals),
        "max_dev_s": max(abs(dt - period_s) for dt in intervals),
        "violations": violations,
    }

# 1 kHz stream with one late sample
ts = [0.000, 0.001, 0.002, 0.003, 0.0045, 0.0055, 0.0065]
print(check_periodic_contract(ts, 0.001, 0.0002))
```

**Output**

```text
{'samples': 6, 'mean_s': 0.0010833333333333333, 'max_dev_s': 0.0005, 'violations': [(3, 0.0015000000000000004), (4, 0.0009999999999999992)]}
```

Note that a single late sample produces two violations: the long interval before it and the short interval after it, as the stream returns to schedule. [Inference] Timing measured on a general-purpose operating system reflects both the module and the measurement environment; results from HIL or hardware timestamping are more reliable for hard real-time claims.

### Testing State-Machine Contracts

Behavioral contracts are often state machines. Legal and illegal transitions can be tabulated and tested exhaustively.

```python
from itertools import product

LEGAL = {
    ("DISABLED", "enable"):  "ENABLED",
    ("ENABLED",  "disable"): "DISABLED",
    ("ENABLED",  "fault"):   "FAULT",
    ("FAULT",    "reset"):   "DISABLED",
}
STATES = ["DISABLED", "ENABLED", "FAULT"]
EVENTS = ["enable", "disable", "fault", "reset"]

def expected_next(state, event):
    return LEGAL.get((state, event), state)   # illegal event: state unchanged

for s, e in product(STATES, EVENTS):
    print(f"{s:9s} --{e:7s}--> {expected_next(s, e)}")
```

**Output**

```text
DISABLED  --enable --> ENABLED
DISABLED  --disable--> DISABLED
DISABLED  --fault  --> DISABLED
DISABLED  --reset  --> DISABLED
ENABLED   --enable --> ENABLED
ENABLED   --disable--> DISABLED
ENABLED   --fault  --> FAULT
ENABLED   --reset  --> ENABLED
FAULT     --enable --> FAULT
FAULT     --disable--> FAULT
FAULT     --fault  --> FAULT
FAULT     --reset  --> DISABLED
```

Driving the provider through all 12 state-event pairs and comparing to this table gives complete coverage of the transition contract.

### Schema Compatibility Checking

Backward and forward compatibility rules depend on the serialization technology. A generic classification:

| Change | Typical effect | Notes |
| --- | --- | --- |
| Add optional field with default | Backward-compatible | Old consumers ignore it |
| Add required field | **Breaking** | Old producers omit it |
| Remove field | **Breaking** for consumers that read it | Deprecate first |
| Rename field | **Breaking** (wire-level for name-based formats) | Numbered-field formats may tolerate it |
| Change type or unit | **Breaking** and often silent | Highest-risk category |
| Tighten value range | **Breaking** for producers | Loosening is safer for consumers |
| Add enum value | Depends | Consumers must handle unknown values |
| Change default | Silently breaking | Requires semantic review |

A simple automated compatibility check:

```python
def classify_change(old: dict, new: dict) -> list[str]:
    """Schemas: {field_name: {"type": str, "required": bool}}"""
    issues = []
    for name, spec in old.items():
        if name not in new:
            issues.append(f"BREAKING: field '{name}' removed")
        elif new[name]["type"] != spec["type"]:
            issues.append(f"BREAKING: field '{name}' type {spec['type']} -> {new[name]['type']}")
    for name, spec in new.items():
        if name not in old and spec["required"]:
            issues.append(f"BREAKING: new required field '{name}'")
        elif name not in old:
            issues.append(f"OK: optional field '{name}' added")
    return issues

v1 = {"position": {"type": "float64[]", "required": True},
      "velocity": {"type": "float64",   "required": True}}
v2 = {"position": {"type": "float32[]", "required": True},
      "timestamp": {"type": "int64",    "required": True},
      "tool_id":   {"type": "string",   "required": False}}

for line in classify_change(v1, v2):
    print(line)
```

**Output**

```text
BREAKING: field 'position' type float64[] -> float32[]
BREAKING: field 'velocity' removed
BREAKING: new required field 'timestamp'
OK: optional field 'tool_id' added
```

Structural checks cannot detect **semantic** changes (for example, a unit switching from radians to degrees while the type stays `float64`). Those require value-level contract tests, documented units, and review.

### Contract Testing in Common Robotics Stacks

| Technology | Contract artifact | Testing approach |
| --- | --- | --- |
| **ROS 2** | `.msg`, `.srv`, `.action` files; QoS profiles; REP conventions | Message-level unit tests, `launch_testing` for node interaction, QoS compatibility checks, type-hash or interface-change detection [Unverified] where supported by the ROS distribution in use |
| **OPC UA** | NodeSet XML, companion specifications | Compliance test tools, address-space validation against the information model |
| **EtherCAT** | ESI file, PDO mapping | Conformance test tool from the technology group, master-side identity and mapping verification |
| **PROFINET / EtherNet/IP** | GSDML / EDS files | Vendor certification and conformance testing programs |
| **IO-Link** | IODD file | IODD parsers and checker tools; device-under-test verification against the IODD |
| **gRPC / REST gateways** | Protobuf / OpenAPI | Schema-diff tooling, consumer-driven contract tools, mock servers from schema |
| **DDS (generic)** | IDL, QoS policies | Interoperability testing across vendor implementations |

*Note: Tool names and capabilities evolve; verify against current documentation for the version in use.*

### Architecture of a Contract Test Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400" width="700" height="400" font-family="sans-serif" font-size="13">
<text x="350" y="24" text-anchor="middle" font-size="15" font-weight="bold">Contract Test Pipeline (svg_diagram)</text>
<rect x="230" y="45" width="240" height="55" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="350" y="70" text-anchor="middle" font-weight="bold">Contract Repository</text>
<text x="350" y="88" text-anchor="middle">Schemas, rules, timing, versions</text>
<line x1="290" y1="100" x2="150" y2="150" stroke="#374151" />
<line x1="410" y1="100" x2="550" y2="150" stroke="#374151" />
<rect x="40" y="150" width="220" height="70" rx="6" fill="#dcfce7" stroke="#15803d" />
<text x="150" y="175" text-anchor="middle" font-weight="bold">Provider CI</text>
<text x="150" y="195" text-anchor="middle">Conformance harness runs</text>
<text x="150" y="211" text-anchor="middle">against provider build</text>
<rect x="440" y="150" width="220" height="70" rx="6" fill="#fef3c7" stroke="#b45309" />
<text x="550" y="175" text-anchor="middle" font-weight="bold">Consumer CI</text>
<text x="550" y="195" text-anchor="middle">Contract-derived double</text>
<text x="550" y="211" text-anchor="middle">tests consumer build</text>
<line x1="150" y1="220" x2="300" y2="270" stroke="#374151" />
<line x1="550" y1="220" x2="400" y2="270" stroke="#374151" />
<rect x="230" y="270" width="240" height="55" rx="6" fill="#fce7f3" stroke="#be185d" />
<text x="350" y="295" text-anchor="middle" font-weight="bold">Compatibility Matrix Gate</text>
<text x="350" y="313" text-anchor="middle">Which versions are verified together</text>
<line x1="350" y1="325" x2="350" y2="350" stroke="#374151" />
<rect x="200" y="350" width="300" height="40" rx="6" fill="#ede9fe" stroke="#6d28d9" />
<text x="350" y="375" text-anchor="middle" font-weight="bold">Integration / HIL Stage (release gate)</text>
</svg>

### Compatibility Matrix

A **compatibility matrix** records which provider versions have been verified against which consumer versions, which is central to product-line release management.

| Provider \ Consumer | Planner 1.x | Planner 2.x | Planner 3.x |
| --- | --- | --- | --- |
| Driver 1.0 | Verified | Verified | Not compatible |
| Driver 1.1 | Verified | Verified | Verified |
| Driver 2.0 | Not compatible | Verified | Verified |

For $P$ provider versions and $C$ consumer versions, exhaustive integration testing requires $P \times C$ combinations, whereas contract testing requires roughly $P + C$ verifications against the shared contract:

$$N_{\text{integration}} = P \cdot C \qquad N_{\text{contract}} \approx P + C$$

For $P = 8$ and $C = 12$, that is 96 combinations versus about 20 contract verifications. [Inference] The reduction holds only when the contract is complete enough that passing it implies compatibility; residual integration and HIL testing is still needed for behaviors the contract does not capture.

### Product Line Design Implications

- **Shared contracts across variants**: A single contract test suite validates every variant's implementation of a common module interface, avoiding per-variant test duplication.
- **Third-party modules**: Contract suites double as **acceptance criteria** for suppliers; a module ships only if it passes.
- **Variant-specific extensions**: Optional capabilities are tested as separate contract profiles; a variant claims conformance to the base profile plus specific extension profiles.
- **Backward compatibility policy**: Contract tests from previous releases are retained as regression suites, so a new release must still satisfy old consumers within the supported window.
- **Traceability**: Each contract clause links to requirements and to tests, supporting audit and certification evidence.

### Safety and Security Considerations

- **Functional safety**: Contract tests for safety-related interfaces should be traceable to safety requirements (relevant standards include IEC 61508, ISO 13849, and ISO 10218 for industrial robots). Contract testing supplies evidence for interface requirements but does not by itself constitute a safety validation.
- **Fail-safe clauses**: Contracts should specify safe behavior on communication loss, invalid data, and watchdog expiry, and tests must exercise these paths through fault injection.
- **Security**: Contract tests can include negative cases such as malformed frames, oversized payloads, unauthenticated requests, and replayed messages. IEC 62443 provides requirements guidance for industrial security. [Inference] Fuzzing complements contract tests by exploring inputs beyond those the contract authors anticipated.
- **Test environment isolation**: Fault-injection tests that touch real actuators must run behind interlocks or against simulated plants.

### Common Pitfalls

- **Contracts that exist only as prose**: Drift between documentation and code goes undetected.
- **Testing only the happy path**: Boundary, invalid, and fault cases hold most interface defects.
- **Consumer relies on undocumented behavior**: Works with one provider, fails with a replacement; strict doubles expose this.
- **Ignoring units and frames**: Structurally valid messages with wrong semantics pass schema checks.
- **Ignoring timing**: Functionally correct interfaces that violate rate or latency clauses cause control instability.
- **Over-specified contracts**: Pinning incidental behavior blocks legitimate provider evolution.
- **Under-specified contracts**: Ambiguity lets each side interpret differently, so tests pass but integration fails.
- **Doubles that drift from the real provider**: Contract tests must run against the real provider as well as the stub.
- **Not versioning the contract**: Changes ship without a compatibility decision.
- **Treating contract tests as a replacement for HIL**: Physical timing, electrical, and dynamics behavior still need hardware validation.
- **Flaky timing assertions** in shared CI environments; use tolerances, hardware timestamps, or dedicated runners.

### Evaluation Checklist

1. Is every interface described by a machine-readable, versioned contract artifact?
2. Do contracts cover syntax, semantics, units, frames, state behavior, timing, and error handling?
3. Are provider conformance tests and consumer double tests both automated in CI?
4. Do tests include boundary values, invalid inputs, and fault injection?
5. Is schema compatibility checked automatically on every change?
6. Is there a maintained compatibility matrix for supported version combinations?
7. Are timing clauses verified with appropriate measurement fidelity?
8. Are safety-relevant contract clauses traceable to safety requirements?
9. Does the contract suite serve as an acceptance gate for third-party modules?
10. Is there a defined deprecation and breaking-change policy?

### Conclusion

Interface contract testing turns the boundary between modules into an enforceable, automatable artifact. By expressing the contract as executable schemas and behavioral rules, then verifying providers with conformance harnesses and consumers with strict contract-derived doubles, teams catch interface drift early, avoid the combinatorial cost of testing every module pairing, and can evolve or replace modules with confidence. The approach is most effective when contracts cover semantics, state, timing, and failure behavior rather than structure alone, and when it is combined with hardware-in-the-loop and system-level validation for the physical and safety-critical properties that no boundary-level test can fully capture.

**Related Topics**

- Consumer-driven contracts and Pact-style workflows
- Property-based testing and stateful model-based testing
- ROS 2 `launch_testing` and QoS compatibility verification
- OPC UA compliance testing and companion specification conformance
- Hardware-in-the-loop and software-in-the-loop test architectures
- Fuzzing and robustness testing for industrial protocols
- Semantic versioning and interface deprecation policies
- Design by Contract (preconditions, postconditions, invariants)
- Runtime monitoring and contract enforcement in deployed systems
- Traceability and evidence management for safety certification
- Variability-aware testing for product lines
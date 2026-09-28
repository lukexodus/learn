## Software Design for Actuator Safety Interlocks


### Overview

Actuator safety interlocks are software (and often complementary hardware) mechanisms that prevent an actuator from moving, or force it to a safe state, when specified safety conditions are not met — a guard door open, an e-stop pressed, a workspace occupied by a person, or a system fault detected. Software design for these interlocks requires deliberate architectural choices distinct from ordinary application logic, because interlock software failures can directly result in physical harm; the design goal is that the interlock reliably prevents unsafe motion even in the presence of software bugs elsewhere in the system, not merely that it works correctly under nominal conditions. This topic covers interlock architecture, implementation patterns, and the relationship between software interlocks and certified safety systems.

### Software Interlocks vs. Certified Safety Systems

- **Key Points**
  - A software interlock implemented in ordinary (non-safety-certified) application code can reduce risk and improve operational safety, but generally cannot be credited with a quantified risk reduction in a formal functional safety analysis, for the same reasons discussed under Safety PLCs and Safety-Rated Logic: standard software/hardware lacks the certified diagnostic coverage and development lifecycle rigor required for that credit.
  - Where a hazard's risk assessment requires a specific Safety Integrity Level (SIL) or Performance Level (PL), the actual safety function must be implemented using certified safety hardware/software (a safety PLC, safety-rated I/O, a robot controller's certified safety inputs) — software interlocks in standard application code should be understood as a supplementary or convenience layer, not a substitute for the certified safety function where one is formally required.
  - This distinction is frequently misunderstood in practice: a well-written software interlock that "usually works" is not equivalent to, and should not be represented as, a certified safety function — the difference lies in certified diagnostic coverage, verified failure behavior, and a documented safety lifecycle, not merely in whether the logic is correct under nominal testing.

### Layered Interlock Architecture

```mermaid
flowchart TD
    subgraph SafetyLayer["Certified Safety Layer (svg_diagram omitted - text label)"]
        SPLC["Safety PLC / Safety-Rated I/O"]
    end
    subgraph AppLayer["Application Software Layer"]
        INTERLOCK["Software Interlock Logic"]
        SUPERVISOR["Mode/State Supervisor"]
    end
    subgraph MotionLayer["Motion Control Layer"]
        CTRL["Motion Controller"]
        ACT["Actuator"]
    end

    SPLC -->|"independent safe-state authority"| ACT
    SPLC -->|"status (monitoring only)"| SUPERVISOR
    SUPERVISOR --> INTERLOCK
    INTERLOCK -->|"permits/inhibits motion commands"| CTRL
    CTRL --> ACT
```

- **Key Points**
  - Certified safety-layer authority over the actuator's final safe state should remain architecturally independent of application-layer interlock logic — a bug in the application-layer interlock should not be able to defeat the certified safety function, consistent with the safety architecture principles discussed for safety PLCs and for PLC/SCADA integration with robotic cells.
  - Application-layer software interlocks operate as an additional, earlier-in-the-chain layer — for example, refusing to issue a motion command at all when a non-safety-rated condition (e.g., "workpiece not detected," "recipe not selected") is not met — providing useful operational safety and error prevention without claiming certified safety credit.
  - This layered approach follows a general defense-in-depth principle: multiple independent layers each reduce risk, with the certified safety layer providing the quantified, relied-upon risk reduction and the application-layer interlocks providing additional, valuable but not formally credited protection.

### Common Interlock Conditions and Patterns

| Interlock Type | Example Condition | Typical Response |
| --- | --- | --- |
| Presence/position interlock | Part not detected in fixture | Inhibit cycle start |
| Guarding interlock | Guard door open, light curtain broken | Inhibit or stop motion |
| Sequence interlock | Prerequisite step not completed | Inhibit next step |
| Envelope/limit interlock | Commanded position exceeds safe workspace | Reject/clamp command |
| Mode interlock | System not in expected operating mode | Inhibit conflicting commands |
| Health/fault interlock | Sensor fault or actuator fault detected | Inhibit motion, or trigger safe stop |

- **Key Points**
  - Each interlock type addresses a distinct failure/hazard scenario, and a robust actuator safety design typically layers several interlock types rather than relying on a single check — this connects to the fault-response-tier concept discussed for sensor failure handling, where the appropriate response depends on the specific condition and its associated risk.
  - Interlocks should fail toward the safe condition by design — if an interlock's underlying sensor or status signal itself fails or becomes unavailable, the interlock should default to inhibiting motion (fail-safe) rather than defaulting to permitting motion, a standard and important design principle sometimes summarized as "absence of a permit is not a permit."

### Implementing Interlock Logic in Software

```python
from enum import Enum, auto

class InterlockStatus(Enum):
    SATISFIED = auto()
    NOT_SATISFIED = auto()
    UNKNOWN = auto()  # e.g., sensor not yet reporting, or communication fault

class MotionInterlockManager:
    def __init__(self):
        self._interlocks: dict[str, InterlockStatus] = {}

    def update_interlock(self, name: str, status: InterlockStatus) -> None:
        self._interlocks[name] = status

    def motion_permitted(self) -> bool:
        """Motion is permitted ONLY if every registered interlock is
        explicitly SATISFIED. Missing or UNKNOWN interlocks block motion
        by default (fail-safe)."""
        if not self._interlocks:
            return False  # no interlocks registered yet — do not assume safe
        return all(
            status == InterlockStatus.SATISFIED
            for status in self._interlocks.values()
        )

    def blocking_interlocks(self) -> list[str]:
        """Return names of interlocks currently preventing motion, for diagnosis."""
        return [
            name for name, status in self._interlocks.items()
            if status != InterlockStatus.SATISFIED
        ]
```

- **Key Points**
  - The explicit `InterlockStatus.UNKNOWN` state, and the fail-safe default of `motion_permitted()` returning `False` both when no interlocks are registered and when any interlock is unknown, directly implements the fail-safe-by-default principle — an interlock manager that only tracks a boolean `True`/`False` per condition risks defaulting to an unintentionally permissive state before a sensor has reported valid data for the first time (e.g., at startup).
  - Providing a `blocking_interlocks()` diagnostic method supports operator/maintenance troubleshooting — a system that simply reports "motion not permitted" without indicating which specific condition is unmet creates unnecessary diagnostic difficulty and can encourage frustrated operators to bypass interlocks entirely, which is itself a safety concern.
  - This pattern should be applied consistently: every distinct hazard-relevant condition identified during the system's risk assessment should map to an explicit, individually tracked interlock rather than being informally combined into ad hoc conditional logic scattered through the motion command code.

### Interlock Bypass and Override Handling

- **Key Points**
  - Legitimate operational needs sometimes require deliberately bypassing certain interlocks (e.g., maintenance mode requiring motion with a guard open, under reduced speed and additional precautions) — where this is required, the bypass mechanism itself should be a deliberately designed, access-controlled, and logged capability, not an informal workaround discovered and used ad hoc by operators frustrated with an interlock blocking their work.
  - Bypassed/overridden interlock states should be clearly and persistently indicated (e.g., on the HMI, discussed under HMI development practices) so operators and other personnel remain aware the normal protection is not currently active, since an unindicated bypass creates a situation where personnel may reasonably but incorrectly assume normal protections remain in effect.
  - Any bypass of a certified safety function specifically (as opposed to an application-layer interlock) is a significantly more serious action, typically requiring rigorous procedural controls, and in many regulatory/standard contexts is tightly restricted or requires specific certified bypass/muting functionality rather than being achievable through ordinary application software at all — this should not be conflated with bypassing a non-safety-rated application-layer interlock.

### Interlock State Visibility and Diagnostics

- **Key Points**
  - Real-time visibility into current interlock status — which conditions are satisfied, which are blocking motion — should be available both to the control software (for its own logic) and to human operators/maintenance personnel (via HMI or diagnostic interface), consistent with the operator-facing transparency principles discussed under HMI development practices.
  - Logging interlock state transitions (when a condition became satisfied/unsatisfied, and any resulting motion inhibition) supports post-incident analysis and pattern identification (e.g., a specific interlock condition triggering unusually frequently, suggesting an underlying process or equipment issue worth investigating) — following the same fault-logging principles discussed for sensor failure handling.
  - Interlock logic itself should be periodically validated (e.g., through commissioning tests or periodic functional testing, particularly for safety-relevant interlocks) to confirm it behaves as designed under actual triggering conditions, rather than assuming correctness based solely on code review or logical analysis without physical verification.

### Interaction with Motion Control and Trajectory Execution

- **Key Points**
  - Interlock checking should occur at the point closest to actual motion command issuance (e.g., within or immediately before the motion controller interface layer discussed separately) to minimize the window between an interlock condition changing and the corresponding motion response, rather than only being checked once at the start of a longer motion sequence.
  - Where a trajectory is already executing when an interlock becomes unsatisfied, the interlock manager's response should connect to the trajectory execution fault-handling discussed under trajectory generation and execution pipelines — ideally transitioning to a safe stopping trajectory rather than an uncontrolled abrupt halt, where the specific hazard and timing constraints permit a controlled stop rather than requiring an immediate hard stop.
  - Interlock evaluation latency (the time between a condition changing and the interlock logic responding) should be validated against the actual timing requirements of the hazard being protected against — an interlock that is logically correct but evaluated too infrequently (e.g., only once per second in a fast-cycling application) may not provide adequate protection against a fast-developing hazard.

### Related Topics

- Safety PLCs and Safety-Rated Logic
- Software Interfaces for Motion Controllers
- Trajectory Generation and Execution Pipelines
- Handling Sensor Failure and Degraded Data Quality
- Integrating PLC and SCADA Layers with Robotic Cells
- HMI Development Practices for Industrial Operators
- Closed-Loop Control Software Structuring
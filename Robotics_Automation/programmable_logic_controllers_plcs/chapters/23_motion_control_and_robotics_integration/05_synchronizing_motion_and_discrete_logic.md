## Synchronizing Motion and Discrete Logic


### Overview

Synchronizing motion and discrete logic addresses how continuous, time-dependent motion control (servo/motion axes executing profiles, coordinated moves, or camming relationships) is coordinated with the discrete, event-driven logic that governs the rest of a PLC program — sensors, actuators, sequencing, and interlocks. Motion control and discrete logic operate on fundamentally different timing paradigms, and reliable machine behavior depends on establishing clear, deterministic handshaking between the two rather than treating motion instructions as simply another rung of discrete logic.

### Why This Synchronization Is Non-Trivial

**Key Points**

- **Different execution models**: Discrete logic in a standard PLC scan evaluates instantaneously against the current scan's input state, while motion instructions initiate a profile that executes over many scan cycles (or, in some architectures, within a separate motion task running at a different rate than the main program scan).
- **Asynchronous completion**: A motion command issued in one scan does not complete within that same scan; discrete logic depending on the motion's completion must explicitly monitor status/done bits rather than assuming sequential completion as it would with an instantaneous discrete instruction.
- **Separate task/scan rates**: Many platforms execute motion control in a dedicated, often faster and more deterministic task (to maintain smooth servo control) separate from the main discrete logic program scan, meaning discrete logic reads motion status data that may be one or more main-scan cycles "behind" the motion task's actual real-time state.
- **Physical consequence of desynchronization**: Unlike a purely logical timing mismatch in discrete-only logic, a synchronization error between motion and discrete logic can result in a physical action (gripper close, clamp engage, product transfer) occurring at the wrong physical position or before motion has actually reached a safe/intended state.

### Status and Handshaking Signals

Motion function blocks (per the PLCopen model referenced in motion control instructions) expose status outputs that discrete logic must monitor to coordinate sequencing correctly:

| Status Output | Meaning | Typical Discrete Logic Use |
| --- | --- | --- |
| Done | The commanded motion has completed successfully | Gate to advance sequencer to next step |
| Busy | The axis is actively executing a commanded motion | Interlock preventing a conflicting new command |
| Active | The function block's command is currently controlling the axis (relevant when multiple motion instructions may contend for control) | Arbitration logic in multi-instruction sequences |
| Error / ErrorID | The motion command encountered a fault | Trigger fault-handling/alarm logic, halt sequence |
| InPosition (or equivalent) | The axis is within the configured position tolerance of its target | Gate for position-critical discrete actions (e.g., clamp engagement) |
| CommandAborted | The motion was interrupted by another command before completing | Distinguish a deliberate abort from a fault condition in sequence logic |

### Common Synchronization Patterns

#### 1. Sequential Handshake (Move-Then-Act)

- Discrete logic issues a motion command, waits for the Done (or InPosition) status bit, then proceeds to the next discrete action (e.g., energize a clamp, trigger a vision inspection) only after confirming motion completion.
- Simplest and most robust pattern for applications where cycle time is not the dominant constraint, since it strictly serializes motion and discrete actions.

#### 2. Position-Triggered Discrete Action (On-The-Fly)

- A discrete action is triggered not by waiting for full motion completion, but by the axis reaching a specific intermediate position during an ongoing move — commonly implemented via a position-compare/registration function (cam switch emulation, MC_TouchProbe-style capture, or a dedicated position-compare output) rather than polling a simple Done bit.
- Used in high-speed applications (e.g., triggering a print head, glue dispenser, or pick action at a precise position on a continuously moving axis) where stopping to complete a full discrete handshake would be too slow.

#### 3. Continuous Synchronization via Gearing/Camming

- Rather than discrete start/stop events, the discrete logic layer manages higher-level state (engage/disengage gearing, select cam profile) while the underlying axis relationship (per MC_GearIn/MC_CamIn, covered in motion control instructions) maintains continuous synchronization without per-cycle discrete intervention once engaged.
- Discrete logic's role shifts from moment-to-moment control to supervisory engagement/disengagement and fault monitoring of an otherwise self-sustaining synchronized motion relationship.

#### 4. Interlocked State Machine

- A discrete sequencer (state machine) explicitly represents each phase of a combined motion/discrete cycle as a distinct state, with transitions gated by the appropriate combination of motion status bits and discrete I/O conditions — the most common pattern for multi-step automated cycles combining several motion and discrete actions in sequence.

### State Machine Synchronization Flow (Illustrative Pick-Place-Clamp Cycle)

```mermaid
flowchart TD
    A["State: Idle"] --> B{"Part Present AND Axis Homed?"}
    B -- No --> A
    B -- Yes --> C["State: Move to Pick Position - MC_MoveAbsolute"]
    C --> D{"Move.Done = TRUE?"}
    D -- No --> C
    D -- Yes --> E["State: Engage Gripper - Discrete Output"]
    E --> F{"Gripper Confirmed Closed - Discrete Input?"}
    F -- No --> E
    F -- Yes --> G["State: Move to Place Position - MC_MoveAbsolute"]
    G --> H{"Move.Done AND InPosition = TRUE?"}
    H -- No --> G
    H -- Yes --> I["State: Release Gripper - Discrete Output"]
    I --> J["State: Return Home - MC_MoveAbsolute"]
    J --> A
```

### Handling Motion Faults Within Discrete Sequences

**Key Points**

- **Fault-aware state transitions**: Every state in a combined motion/discrete sequence that waits on a motion Done/InPosition condition should also monitor the corresponding Error output, transitioning to a defined fault-handling state rather than remaining indefinitely stuck waiting for a Done bit that a faulted axis will never set.
- **Fault state discrete actions**: A motion fault mid-sequence may require discrete logic to take a specific safe action (e.g., do not release a gripper mid-transfer just because the sequence logic reached a timeout), meaning fault-handling logic must be tailored to what physical state the discrete outputs were in when the fault occurred, not treated generically across all sequence states.
- **Watchdog/timeout supervision**: In addition to explicit Error status, discrete logic supervising a motion command should generally include an independent timeout, guarding against a motion command that neither completes nor reports an error within an expected time window (e.g., due to an unexpected mechanical obstruction not severe enough to trigger a following-error fault).

### Task/Scan Rate Considerations

- **Motion task priority and rate**: On platforms with a separate motion task (common in integrated motion architectures), the motion task typically executes at a faster, fixed rate than the main discrete program scan to maintain servo loop stability; discrete logic reading motion status data should account for this rate difference rather than assuming status updates are synchronized to the main scan's exact timing.
- **Status bit latching considerations**: Some transient motion status conditions (e.g., a brief Active pulse during an internal transition between chained motion commands) may need to be latched or edge-detected in discrete logic if the condition could occur and clear within a single main-scan cycle, to avoid the discrete logic missing a transition entirely.
- **Registration/position-compare latency**: On-the-fly position-triggered actions (pattern 2 above) depend on the underlying registration/position-compare function's own response latency, which is typically implemented in fast, dedicated hardware/firmware rather than the main discrete scan specifically to minimize this latency — discrete logic consuming the resulting trigger should not assume main-scan-level timing precision for the triggered event itself.

### Example: Position-Triggered Discrete Action (Conceptual Pseudocode)

```plaintext
// Illustrative structured text pattern, not tied to a specific vendor's exact syntax
MC_TouchProbe(
    Axis := ConveyorAxis,
    TriggerInput := PartPresenceSensor,
    Execute := TRUE
);

IF MC_TouchProbe.Done THEN
    CapturedPosition := MC_TouchProbe.RecordedPosition;
    TargetDispensePosition := CapturedPosition + DispenseOffset;

    MC_MoveAbsolute(
        Axis := ConveyorAxis,   // or a synchronized secondary axis
        Position := TargetDispensePosition,
        Execute := TRUE
    );
END_IF;

// Discrete dispense output triggered by position-compare, not by MC_MoveAbsolute.Done,
// to achieve the required triggering precision at the captured position.
```

### Common Pitfalls

- **Key Points**
  - Advancing a discrete sequence based only on a motion command's Execute or Active bit rather than its Done/InPosition status, causing subsequent discrete actions to occur before motion has actually completed.
  - Omitting fault/error monitoring within a state waiting on motion completion, leaving the sequence indefinitely stalled if the axis faults rather than transitioning to a defined fault-handling state.
  - Using a full stop-and-handshake pattern for a high-speed application that actually requires on-the-fly position-triggered actions, resulting in unacceptable cycle time.
  - Assuming discrete logic status reads are perfectly synchronized to a separate, faster-running motion task's real-time state, without accounting for the inherent rate/latency difference between the two.
  - Designing fault-handling logic generically across all sequence states rather than tailoring the safe response to the specific physical state (e.g., gripper open/closed, part in transit) at the moment a motion fault occurs.

### Related Topics

- Motion Control Instructions and Profiles
- Coordinated Multi-Axis Motion Control
- Integrating Industrial Robots with PLCs
- Machine Vision System Integration
- Safety Instrumented Systems and IEC 61511
- PID Control Loop Tuning and Diagnostics
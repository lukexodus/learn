## Handshaking and Cycle Coordination


### Overview

**Handshaking** is the exchange of signals that lets two independently running controllers agree on each other's state before either acts. **Cycle coordination** is the sequencing of several machines (PLC, robot, CNC or press, conveyor, vision system, fixtures, grippers) so that they run as one process at a target cycle time. In a typical robot cell, the PLC owns the cell-level sequence and the robot controller owns motion. Handshakes are the contract between them.

This reference covers:

- Why handshakes are needed and the design principles behind them.
- Signal types and handshake patterns: level, pulse, four-phase, sequence-with-echo, toggle, mailbox, heartbeat.
- Timing and latency analysis, with formulas for pulse width, settle time, handshake overhead, and timeouts.
- Equipment-level handshakes: actuators, doors, clamps, vision, conveyors.
- Cycle coordination: architectures, cell states, step sequencers, shared zones, overlap, and throughput.
- Illustrative IEC 61131-3 Structured Text and robot-side pseudo-code.
- Fault handling, restart and recovery, the boundary with safety functions, commissioning tests, and troubleshooting.

Signal names, update rates, and robot-side features vary by controller, firmware, and option package. PLC code behavior (timer semantics, integer overflow, bit packing) may vary by platform. Confirm details against the manuals of every device in the cell.

### Why Handshaking Is Needed

Two controllers have no shared clock and no shared memory. Each runs its own cyclic task, and data crosses between them through an I/O image, a fieldbus, or a message link.

| Problem | Cause | Consequence without a handshake |
| --- | --- | --- |
| Asynchronous sampling | Each side reads inputs at its own period | A short pulse can fall between two samples and be missed |
| Transport delay and jitter | Network update time, switch queuing, input filters | The sender cannot know when the receiver saw the signal |
| Torn data | A multi-word block is not necessarily read atomically | The receiver acts on half-old, half-new values |
| Independent failure | Either side can stop, restart, or lose the link | One side acts on stale state |
| Physical duration | Moving, clamping, and machining take time | Completion is not instantaneous, so "command sent" is not "action done" |
| Shared resources | Zones, fixtures, and machines can serve only one party at a time | Collisions, double use, deadlock |

A handshake converts "I assume the other side did it" into "the other side told me it did it."

### Design Principles

1. **Single writer per signal.** Exactly one side writes any given bit or word. The other side only reads it. Shared writers create races that cannot be debugged.
2. **Every request gets an observable response, and every wait has a timeout.** A request with no acknowledgment is a hang waiting to happen. Each timeout maps to a specific alarm.
3. **Prefer state over events.** A level, a sequence number, or a toggle survives a missed sample, while a pulse does not.
4. **Interlock on observed state, not assumed state.** Open a door when the door-closed feedback and machine-idle status say it is safe, not because a timer expired.
5. **Commit the payload with the trigger.** Write the data first, hold it stable, then change the trigger. The receiver latches the data when it accepts the trigger.
6. **Make restart behavior explicit.** Define what each side does at power-up, on reconnect, after a fault, and after a stop. Never resume motion automatically on a reconnect.
7. **Derive outputs from the step or state.** Outputs computed from the current step cannot be left stuck on by a skipped transition.
8. **Handshakes coordinate equipment and process. They do not protect people.** Protective functions use a separate, safety-rated path.
9. **Choose the command granularity deliberately.** Coarse jobs such as "exchange part" reduce the number of handshakes. Fine-grained commands give the PLC more control but multiply crossings and coupling.
10. **Use fail-safe polarity.** Hold, stop, and permit signals should be wired and defined so that a broken wire or a dead sender produces the cautious state (for example, "run permit" must be present to run).

### Signal Types and Roles

| Type | Description | Typical use | Pitfall |
| --- | --- | --- | --- |
| Level | Stays set while a condition holds | Hold request, run permit, door-open request | Left asserted after the condition ended |
| Pulse | Set briefly, then cleared | Fault reset | Shorter than the sampling chain, so it is missed |
| Strobe | Pulse that says "data is valid now" | Program select with a parallel code | Data not settled when the strobe is read |
| Toggle | Bit that inverts per event | Event notification, heartbeat | A missed toggle is silent unless counted |
| Sequence number | Counter that changes per request | Job triggers, result matching | Wrap-around and initial-state rules are overlooked |
| Echo | Receiver copies a value back | Acknowledging a sequence number | Echo set before data is latched |
| Permissive | Continuous "OK to proceed" | Fixture clamped, zone clear | Treated as a one-time event |
| Status | State reported by the owner | Ready, busy, fault, mode | Read without checking link health |

Two roles appear in every handshake:

- **Requester (initiator):** starts the exchange. In a PLC-driven cell, this is usually the PLC.
- **Responder:** accepts and executes. This is usually the robot, a machine tool, or a gripper.

A device can be requester in one handshake and responder in another, as when a robot asks the PLC for permission to enter a shared zone.

### Handshake Patterns

#### Pattern A: Level Permissive

The sender holds a signal true for as long as an action is allowed. The receiver acts only while the signal is true.

- **Cost:** 1 crossing.
- **Use for:** hold/run permit, fixture clamped, door open request, zone granted.
- **Strength:** after a lost message, the next sample corrects it.
- **Weakness:** it carries no event information and no completion.

#### Pattern B: Pulse with Completion Status

The requester pulses "start" and later reads a "done" status.

- **Cost:** 2 crossings, plus supervision.
- **Weakness:** pulse width must exceed the worst-case sampling chain (see the timing section). The requester also cannot distinguish "command lost" from "command accepted but slow" without a timeout.

#### Pattern C: Four-Phase (Return-to-Zero) Request/Acknowledge

1. The requester places data and raises Request.
2. The responder latches the data and raises Acknowledge.
3. The requester sees Acknowledge and drops Request.
4. The responder sees Request low and drops Acknowledge.

- **Cost:** 4 crossings per exchange.
- **Strength:** both signals return to a known idle state, and every transition is confirmed by the other side. It is simple to reason about and to test.
- **Weakness:** it is the slowest pattern on a cyclic link.
- **Two flavors:** in an *acceptance* handshake, Acknowledge means "I latched the request," and completion is reported separately. In a *request/complete* handshake, Acknowledge means "the action is complete," and it suits short equipment actions such as a door or clamp.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 430" width="900" height="430" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Four-Phase Request/Acknowledge Handshake (svg_diagram)</title>
<rect width="900" height="430" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Four-Phase Request/Acknowledge Handshake (svg_diagram)</text>
<text x="450" y="44" text-anchor="middle" font-size="11" fill="#555555">Idealized timing, not to scale</text>
<g stroke="#bbbbbb" stroke-width="1" stroke-dasharray="4 4">
<line x1="200" y1="82" x2="200" y2="318" />
<line x1="300" y1="82" x2="300" y2="318" />
<line x1="400" y1="82" x2="400" y2="318" />
<line x1="520" y1="82" x2="520" y2="318" />
<line x1="620" y1="82" x2="620" y2="318" />
<line x1="700" y1="82" x2="700" y2="318" />
</g>
<circle cx="300" cy="68" r="11" fill="#1f6fb2" />
<text x="300" y="72" text-anchor="middle" font-weight="bold" fill="#ffffff">1</text>
<circle cx="400" cy="68" r="11" fill="#d68910" />
<text x="400" y="72" text-anchor="middle" font-weight="bold" fill="#ffffff">2</text>
<circle cx="520" cy="68" r="11" fill="#1f6fb2" />
<text x="520" y="72" text-anchor="middle" font-weight="bold" fill="#ffffff">3</text>
<circle cx="620" cy="68" r="11" fill="#d68910" />
<text x="620" y="72" text-anchor="middle" font-weight="bold" fill="#ffffff">4</text>
<text x="20" y="112" font-weight="bold">Data valid</text>
<text x="20" y="127" font-size="11" fill="#555555">(requester)</text>
<text x="20" y="192" font-weight="bold">Request</text>
<text x="20" y="207" font-size="11" fill="#555555">(requester)</text>
<text x="20" y="272" font-weight="bold">Acknowledge</text>
<text x="20" y="287" font-size="11" fill="#555555">(responder)</text>
<polyline points="160,130 200,130 200,90 700,90 700,130 860,130" fill="none" stroke="#2e7d32" stroke-width="3" />
<polyline points="160,210 300,210 300,170 520,170 520,210 860,210" fill="none" stroke="#1f6fb2" stroke-width="3" />
<polyline points="160,290 400,290 400,250 620,250 620,290 860,290" fill="none" stroke="#d68910" stroke-width="3" />
<text x="250" y="108" text-anchor="middle" font-size="11" fill="#2e7d32">settle</text>
<line x1="304" y1="192" x2="396" y2="268" stroke="#8e44ad" stroke-width="1.5" marker-end="url(#hsArrow)" />
<line x1="404" y1="266" x2="516" y2="194" stroke="#8e44ad" stroke-width="1.5" marker-end="url(#hsArrow)" />
<line x1="524" y1="194" x2="616" y2="266" stroke="#8e44ad" stroke-width="1.5" marker-end="url(#hsArrow)" />
<text x="780" y="112" text-anchor="middle" font-size="11" fill="#555555">data may change</text>
<text x="780" y="127" text-anchor="middle" font-size="11" fill="#555555">after phase 4</text>
<text x="40" y="350"><tspan font-weight="bold" fill="#1f6fb2">1</tspan> Requester places data, waits for it to settle, then raises Request.</text>
<text x="40" y="371"><tspan font-weight="bold" fill="#d68910">2</tspan> Responder latches the data and raises Acknowledge.</text>
<text x="40" y="392"><tspan font-weight="bold" fill="#1f6fb2">3</tspan> Requester sees Acknowledge and drops Request.</text>
<text x="40" y="413"><tspan font-weight="bold" fill="#d68910">4</tspan> Responder sees Request low and drops Acknowledge. The interface is idle and a new request may start.</text>
</svg>

*Figure: the four phases. Each transition is caused by an observed transition on the other side (purple arrows).*

#### Pattern D: Sequence-with-Echo (Two Echo Fields)

The requester changes a sequence number to issue a job. The responder reports back two echoes: one when it accepts the job and one when it completes the job.

| Direction | Field | Meaning |
| --- | --- | --- |
| Requester → Responder | `ReqSeq` | Changed (typically incremented) to issue a new job |
| Requester → Responder | Payload | Command code, recipe, target data, written before `ReqSeq` changes |
| Responder → Requester | `AckSeq` | Set to `ReqSeq` when the payload is latched and the job accepted |
| Responder → Requester | `DoneSeq` | Set to `ReqSeq` when the job finishes |
| Responder → Requester | `Result` | Result code, written **before** `DoneSeq` |

Interpretation rules:

- **Idle:** `AckSeq = DoneSeq = ReqSeq`.
- **Pending (not yet accepted):** `ReqSeq ≠ AckSeq`.
- **Running:** `AckSeq = ReqSeq` and `DoneSeq ≠ ReqSeq`.
- **Complete:** `DoneSeq = ReqSeq`.

Advantages:

- Only 2 crossings per job (command out, completion back).
- No pulse is ever missed, because the value persists.
- No "Done" flag has to be cleared, so a stale Done cannot be mistaken for the new job's completion.
- Duplicate delivery is harmless, since a repeated `ReqSeq` equal to `AckSeq` is ignored (idempotent).

**Resynchronization rule.** When either side starts or reconnects, a stale mismatch must not trigger a phantom job:

- The responder adopts the requester's current `ReqSeq` into `AckSeq` and `DoneSeq` at start-up.
- The requester adopts the responder's `AckSeq` into `ReqSeq` at start-up, then waits for `DoneSeq = AckSeq` before issuing a job. If a job was running when the requester restarted, the requester waits for it to finish or fault.

Sequence numbers wrap around naturally. Only equality and inequality are tested, so no value needs to be reserved.

#### Pattern E: Toggle Handshake

A single-bit version of the same idea: the requester toggles a `Req` bit, and the responder copies it into an `Ack` bit when it has accepted the job. A job is pending while `Req ≠ Ack`.

- **Cost:** 2 crossings.
- **Strength:** minimal signal count, with no return-to-zero.
- **Weakness:** no result field and no distinction between accepted and complete unless a second pair of bits is used. The initial-state rule applies: at start-up the responder sets `Ack := Req`.

#### Pattern F: Mailbox with Job ID

For job queues, a command block (job ID, command, parameters) and a status block (current job ID, state, result) are exchanged. A queue index or a "buffer free" flag prevents overwriting a job that has not been consumed. This costs more design and test effort but supports pipelined jobs and traceability (each job carries a part or batch identifier).

#### Pattern G: Heartbeat (Liveness)

Each side toggles a bit at a fixed period, and the other side raises a fault if the bit stops changing. This detects a frozen application on a healthy link, which cyclic connection supervision alone does not see.

$$T_{timeout} = N \cdot T_{hb}$$

where $T_{hb}$ is the toggle period and $N$ is the number of missed toggles tolerated (typically 3 or more). The timeout must exceed the worst-case link latency plus jitter.

#### Pattern Comparison

| Pattern | Crossings per exchange | Survives a missed sample | Carries completion/result | Typical use |
| --- | --- | --- | --- | --- |
| A. Level permissive | 1 | Yes | No | Hold, permits, equipment requests |
| B. Pulse + done status | 2 | No (pulse) | Yes | Simple, short-link, hardwired signals |
| C. Four-phase | 4 | Yes | Only in the "complete" flavor | Equipment actions, strobe-based selects |
| D. Sequence-with-echo | 2 | Yes | Yes | Robot jobs, vision results |
| E. Toggle | 2 | Yes | Limited | Event notification |
| F. Mailbox | 2 or more | Yes | Yes | Queues, traceable jobs |
| G. Heartbeat | Continuous | Yes | No | Liveness |

#### Robot Interface State Model

```mermaid
stateDiagram-v2
    [*] --> Offline
    Offline --> Resync: Link established
    Resync --> Idle: Sequence values adopted
    Idle --> Accepting: ReqSeq differs from AckSeq and robot ready
    Accepting --> Busy: Payload latched and AckSeq updated
    Busy --> Idle: Result written then DoneSeq updated
    Busy --> Aborting: Abort request or robot fault
    Aborting --> Idle: Motion stopped and DoneSeq updated with aborted result
    Idle --> Offline: Link or heartbeat lost
    Busy --> Offline: Link or heartbeat lost
```

### Timing and Latency Analysis

A signal passes through three asynchronous samplers: the PLC's task that writes the output image, the network's update cycle, and the robot's input scan or communication task.

$$L_{max} = T_{PLC} + T_{net} + T_{rob}$$

- $T_{PLC}$: period of the PLC task that runs the handshake logic.
- $T_{net}$: network update interval (for example a fieldbus update time or requested packet interval).
- $T_{rob}$: period of the robot's input scan or communication task.

Each stage samples asynchronously, so the worst case is the sum of the periods and the average is roughly half of it.

**Example**

$T_{PLC} = 10$ ms, $T_{net} = 8$ ms, $T_{rob} = 8$ ms:

- $L_{max} = 10 + 8 + 8 = 26$ ms per crossing, and about 13 ms on average.

#### Handshake Overhead

For a handshake that crosses the link $n$ times between consecutive actions:

$$T_{hs,max} = n \cdot L_{max}$$

- Four-phase: $n = 4$, so $T_{hs,max} = 4 \times 26 = 104$ ms.
- Sequence-with-echo: $n = 2$, so $T_{hs,max} = 2 \times 26 = 52$ ms.

**Example (machine tending)**

A cell cycle has 6 handshakes (door open, robot job, door close, machine start, and two more equipment actions), a machine cycle of 40 s, and a robot exchange of 12 s.

| Handshake style | Crossings per cycle | Worst-case overhead | Cycle time | Parts per hour |
| --- | --- | --- | --- | --- |
| Ideal (no overhead) | 0 | 0 s | 52.000 s | 69.23 |
| All four-phase | $6 \times 4 = 24$ | $24 \times 26 = 624$ ms | 52.624 s | 68.41 |
| All two-crossing patterns | $6 \times 2 = 12$ | $12 \times 26 = 312$ ms | 52.312 s | 68.82 |

**Output:** the worst-case overhead is about 1.2% of the cycle for four-phase and 0.6% for two-crossing patterns. The effect is small for long cycles, but it dominates short ones: a 4 s pick-and-place cycle with the same 624 ms overhead loses roughly 14% of its throughput.

#### Minimum Pulse Width

A pulse must remain true long enough to be captured by every sampler in the chain:

$$t_{pulse} \ge T_{PLC} + T_{net} + T_{rob}$$

This is a conservative design rule, not a standard requirement [Inference]. With the example values it gives 26 ms. Use a margin (50 ms here) and verify by test. The receiver's input filter time must also be shorter than the pulse.

#### Payload Settle Time

If the payload and the trigger travel in the same cyclic frame, the receiver usually sees them together, but confirm this for your platform and for multi-connection or multi-word transfers. If they can arrive with skew (separate connections, group I/O across several scans, multiple Modbus writes), hold the payload stable before changing the trigger:

$$t_{settle} \ge t_{skew,max} + T_{rob}$$

where $t_{skew,max}$ is the largest possible arrival difference between payload and trigger [Inference]. A fixed settle of 20 to 50 ms is common practice and must be validated.

#### Status Hold Time

A status bit that the other side must see (for example a short "gripper closed" indication) must either be held for at least $L_{max}$ or be latched until acknowledged. Latched status with a defined clearing rule is more robust than timed status.

#### Timeout Selection

- **Accept timeout:** several multiples of $L_{max}$ plus the responder's maximum acceptance delay (for example the time for the robot to finish a background task).
- **Completion timeout:** the measured worst-case action time plus margin. Values of 1.5 to 3 times the nominal action time are common starting points [Inference].
- **Heartbeat timeout:** $N \cdot T_{hb}$ with $N \ge 3$. For $T_{hb} = 250$ ms and $N = 4$, $T_{timeout} = 1$ s, far above $L_{max} = 26$ ms.

### Equipment-Level Handshakes

#### Command with Feedback (Actuators)

Every actuator command is a handshake with its sensors: the output is the request, and the position or state sensor is the acknowledge.

| Element | Rule |
| --- | --- |
| Command | Hold the output while the state is required (level), not a pulse, unless the actuator has memory |
| Feedback | Use a sensor that proves the end state (closed, open, retracted), not only a timer |
| Timeout | Nominal travel time plus margin, with a distinct alarm for "did not reach position" |
| Plausibility | Both end sensors true at once, or both false after the timeout, is a fault (sensor failure or wiring) |
| Part check | After a gripper closes, confirm that a part is present before moving (a closed gripper with no part is a pick failure) |
| Power loss | Define the safe state of each actuator (spring return, lock-in-position valves) and make grippers hold the part on loss of air or power |

#### Request/Complete with a Machine (Door, Clamp, Chuck)

- The PLC holds the request level (for example `DoorOpenReq`) for as long as the state is needed.
- The machine reports the resulting state (`DoorOpen`), not just "command received."
- Requests that conflict (open and close together) are rejected by interlock logic.
- Outputs are derived from the sequence step, so leaving the step removes the request.

#### Vision-Guided Pick

| Step | From → To | Content |
| --- | --- | --- |
| 1 | PLC → Camera | Trigger with a sequence ID (hardwired pulse for timing-critical capture, or a message with the ID) |
| 2 | Camera → PLC | Acknowledge and busy status |
| 3 | Camera → PLC | Result: sequence ID, found flag, target offsets, confidence |
| 4 | PLC | Checks that the ID matches the last trigger, checks ranges, discards stale or duplicate results |
| 5 | PLC → Robot | Pick job with the validated target data (sequence-with-echo) |
| 6 | Robot → PLC | Accept, then done with a result code |

Key rules:

- **Tie every result to its trigger.** Without an ID, a late result from an earlier part can be applied to the next part.
- **Time-bound the data.** Targets measured before the part moved (conveyor, shuttle) are only valid with tracking or a short age limit.
- **Define "not found" and "low confidence" results** as first-class outcomes with a defined recovery (retrigger, reject, operator call).

#### Conveyor and Pallet Handshakes

- **Part-in-position:** a sensor plus a stop gate confirm presence. The robot's pick permissive requires both.
- **Pallet exchange:** the PLC signals "pallet full," the conveyor takes it away, and a new pallet signals "in position and clamped" before the robot resumes. The robot never starts picking from a pallet whose position is not confirmed.
- **Upstream/downstream flow:** use *part available* from upstream and *space available* from downstream to coordinate. The cell is **starved** when upstream has nothing to give and **blocked** when downstream cannot accept. Both are normal states, not faults, and the sequencer needs explicit waits for them.

### Cycle Coordination

#### Coordination Architectures

| Architecture | Who sequences | Interface style | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| PLC-driven, job-oriented | PLC cell sequencer issues jobs | Sequence-with-echo jobs plus status | Central visibility, one place for interlocks and recovery | Robot is a passive executor, coarse jobs limit flexibility |
| Robot-driven | Robot main program runs the cycle | Robot requests permissions and data from the PLC with request/complete handshakes | Natural for robot programmers, short reaction inside motion | Cell logic is split across two programs, harder to diagnose |
| Peer / event-driven | Each device runs its own cycle and exchanges events | Request/grant and state signals | Loose coupling, good for multi-robot cells | Harder to prove deadlock-freedom and to recover |
| PLC-integrated motion | PLC commands the robot's motion directly | Motion function blocks over a deterministic network | One program, tight synchronization | Needs a motion runtime and tighter timing |

The PLC-driven architecture is the most common starting point and is used in the examples below.

#### Cell State Model

The cell-level state machine governs when cycles are allowed to run, independent of the individual steps.

| State | Meaning | New robot jobs | Typical exit |
| --- | --- | --- | --- |
| Initializing | Power-up, link up, sequence values resynchronized | No | All devices online and in a known state |
| Standby | Safe and idle | No | Operator start with permissives satisfied |
| Ready | All permissives satisfied, waiting for start or parts | No | Start command |
| Running | Sequencer active | Yes | Hold, finish-cycle request, fault |
| Holding | Paused with state preserved | No new, current motion held | Resume or stop |
| Finishing | Complete the current cycle, then stop | Current only | Cycle done → Standby |
| Faulted | Alarm active, outputs in the safe configuration | No | Reset plus recovery |
| Recovering | Steps to a verified known state | Restricted | Home and clear verified → Standby |
| Manual / Teach | Operator control in a reduced-speed mode | Per mode rules | Mode selector back to Automatic, then an explicit restart |

**Stop semantics must be distinct:**

| Request | Behavior | Resume |
| --- | --- | --- |
| Hold (pause) | Motion paused, program position kept | Resume continues the interrupted motion |
| Finish cycle | No new job is issued, the current one completes, the robot parks | Normal start |
| Cycle stop (non-safety) | The robot controller stops the current job in a defined manner | Requires re-start decision |
| Emergency stop | Safety-rated removal of hazardous energy | Reset, recovery, explicit restart |

A hold or stop request should be a level with fail-safe polarity.

#### Step Sequencer Design

A cycle sequencer is a sequential function chart or a `CASE` state machine in which every step has an entry condition, active outputs, a wait condition, a timeout, and an alarm code.

Guidelines:

- **One step, one purpose.** A step waits for one clear condition.
- **Outputs derived from the step**, computed in one place at the end of the scan.
- **Per-step timeout** with the step number as the alarm identifier, so the HMI can say exactly which handshake failed.
- **No blind restart from a retained step.** After a fault or power cycle, decide the entry step from the *physical state* (door position, robot position, part presence). If the state is ambiguous, require manual recovery.
- **Guard transitions with link health** (communication OK, robot not faulted, mode Automatic).
- **Idempotent actions.** Re-entering a step must not repeat an action with side effects.

#### Shared Resources and Deadlock

When two parties (two robots, or a robot and a turntable) share a zone, use request/grant:

1. The requester raises a request and waits for a grant.
2. The arbiter grants one party at a time and alternates when both request, to avoid starvation.
3. The requester drops the request only when it is completely clear of the zone.
4. If a link is lost while a grant is active, the holder may still be inside. The arbiter must treat the zone as **unknown** and refuse new grants until an operator confirms that the zone is empty.

**Deadlock** occurs when party A holds zone 1 and waits for zone 2 while party B holds zone 2 and waits for zone 1. Prevention methods:

- Acquire resources in a fixed global order.
- Request all required zones at once, so that they are granted together or not at all.
- Use timeouts that release and retry with a back-off.

Request/grant between machines prevents equipment collisions. If a zone protects people, the function must be implemented with safety-rated devices, not with this handshake.

#### Overlapping Operations and Throughput

The largest cycle-time gains usually come from overlapping operations rather than from faster motion.

Sequential station (operator loads, then the robot works):

$$T_{seq} = T_{load} + T_{robot}$$

Overlapped (a shuttle or dual-fixture arrangement, where the operator loads one fixture while the robot works on the other):

$$T_{ovl} = \max(T_{robot},\, T_{load}) + T_{index}$$

**Example**

$T_{load} = 6$ s, $T_{robot} = 20$ s (handling plus process), $T_{index} = 2$ s:

- $T_{seq} = 6 + 20 = 26$ s, giving $3600 / 26 = 138.5$ parts per hour.
- $T_{ovl} = \max(20, 6) + 2 = 22$ s, giving $3600 / 22 = 163.6$ parts per hour.

**Output:** the overlapped arrangement produces about 18% more parts per hour. It needs a handshake for the shuttle index (request/complete), a "fixture ready" permissive for each side, and a check that the fixture being loaded is not inside the robot's work area.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Sequential vs Overlapped Cell Cycle (svg_diagram)</title>
<rect width="900" height="330" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Sequential vs Overlapped Cell Cycle (svg_diagram)</text>
<text x="450" y="44" text-anchor="middle" font-size="11" fill="#555555">Time scale: 12 px per second, two cycles shown</text>
<text x="20" y="76" font-weight="bold">Sequential station</text>
<rect x="160" y="82" width="72" height="30" fill="#fdebd0" stroke="#b9770e" />
<text x="196" y="101" text-anchor="middle" font-size="11">Load 6 s</text>
<rect x="232" y="82" width="240" height="30" fill="#d6eaf8" stroke="#1f4e79" />
<text x="352" y="101" text-anchor="middle" font-size="11">Robot handling + process 20 s</text>
<rect x="472" y="82" width="72" height="30" fill="#fdebd0" stroke="#b9770e" />
<text x="508" y="101" text-anchor="middle" font-size="11">Load 6 s</text>
<rect x="544" y="82" width="240" height="30" fill="#d6eaf8" stroke="#1f4e79" />
<text x="664" y="101" text-anchor="middle" font-size="11">Robot handling + process 20 s</text>
<text x="796" y="101" font-size="11" font-weight="bold">26 s per part</text>
<text x="20" y="146" font-weight="bold">Overlapped (two fixtures)</text>
<text x="20" y="178" font-size="11">Robot</text>
<text x="20" y="216" font-size="11">Operator</text>
<rect x="160" y="158" width="240" height="30" fill="#d6eaf8" stroke="#1f4e79" />
<text x="280" y="177" text-anchor="middle" font-size="11">Work on fixture A 20 s</text>
<rect x="400" y="158" width="24" height="30" fill="#e8daef" stroke="#6c3483" />
<text x="412" y="177" text-anchor="middle" font-size="10">2 s</text>
<rect x="424" y="158" width="240" height="30" fill="#d6eaf8" stroke="#1f4e79" />
<text x="544" y="177" text-anchor="middle" font-size="11">Work on fixture B 20 s</text>
<rect x="664" y="158" width="24" height="30" fill="#e8daef" stroke="#6c3483" />
<text x="676" y="177" text-anchor="middle" font-size="10">2 s</text>
<rect x="160" y="196" width="72" height="30" fill="#fdebd0" stroke="#b9770e" />
<text x="196" y="215" text-anchor="middle" font-size="11">Load B 6 s</text>
<rect x="424" y="196" width="72" height="30" fill="#fdebd0" stroke="#b9770e" />
<text x="460" y="215" text-anchor="middle" font-size="11">Load A 6 s</text>
<text x="704" y="177" font-size="11" font-weight="bold">22 s per part</text>
<line x1="160" y1="252" x2="784" y2="252" stroke="#333333" stroke-width="1.5" />
<g stroke="#333333" stroke-width="1.5">
<line x1="160" y1="248" x2="160" y2="256" />
<line x1="280" y1="248" x2="280" y2="256" />
<line x1="400" y1="248" x2="400" y2="256" />
<line x1="520" y1="248" x2="520" y2="256" />
<line x1="640" y1="248" x2="640" y2="256" />
<line x1="760" y1="248" x2="760" y2="256" />
</g>
<g font-size="11" text-anchor="middle">
<text x="160" y="272">0</text>
<text x="280" y="272">10</text>
<text x="400" y="272">20</text>
<text x="520" y="272">30</text>
<text x="640" y="272">40</text>
<text x="760" y="272">50</text>
</g>
<text x="800" y="256" font-size="11">time (s)</text>
<rect x="160" y="298" width="14" height="14" fill="#fdebd0" stroke="#b9770e" />
<text x="182" y="310" font-size="11">Operator load/unload</text>
<rect x="340" y="298" width="14" height="14" fill="#d6eaf8" stroke="#1f4e79" />
<text x="362" y="310" font-size="11">Robot work</text>
<rect x="480" y="298" width="14" height="14" fill="#e8daef" stroke="#6c3483" />
<text x="502" y="310" font-size="11">Shuttle index</text>
</svg>

*Figure: the overlapped arrangement hides operator time behind robot time, so two cycles take 44 s instead of 52 s.*

#### Takt Time and Throughput Budget

$$T_{takt} = \frac{T_{available}}{N_{demand}}$$

**Example**

A line has 7.5 h (27 000 s) of planned production time and a demand of 450 parts, so $T_{takt} = 27000 / 450 = 60$ s. The cell cycle time, including worst-case handshake overhead, must stay below 60 s with enough margin for minor stops. Track the actual cycle time and flag cycles above the takt (see the cycle monitor below).

### Machine Tending Walkthrough

A robot unloads a finished part from a CNC machine and loads a blank. The PLC sequences the cell, the machine controller reports its state, and the robot executes the exchange job.

```mermaid
sequenceDiagram
    participant M as Machine tool
    participant P as Cell PLC
    participant R as Robot
    M->>P: CycleComplete and spindle stopped
    P->>M: DoorOpenReq
    M->>P: DoorOpen
    P->>R: ReqSeq = N with EXCHANGE and recipe
    R->>P: AckSeq = N
    R->>R: Enter, unload, load, retreat
    R->>P: Result then DoneSeq = N and ClearOfMachine
    P->>M: DoorCloseReq
    M->>P: DoorClosed and ClampOk
    P->>M: StartReq
    M->>P: InCycle
    P->>M: StartReq released
```

#### Interlock Table

These interlocks protect equipment and process quality. Personnel protection is a separate, safety-rated function.

| Action | Required observed state |
| --- | --- |
| Open the machine door | Cycle complete, spindle stopped, coolant off, blank available |
| Start the robot exchange job | Door open, machine reports safe-to-enter, robot ready and in Automatic, link healthy |
| Close the door | Robot reports clear of the machine envelope, job complete with a success result |
| Start the machine | Door closed, clamp confirmed, robot clear, program loaded for the current recipe |
| Next robot entry | Machine back to cycle-complete state, not a stale flag from the previous cycle |

A stale "cycle complete" flag is a common defect: the sequencer must also require that the machine is not in cycle before treating the flag as new.

### Programming Examples

The code is illustrative IEC 61131-3 Structured Text. Timer and edge-detect behavior, integer overflow handling, and how fieldbus data is mapped into variables vary by platform and must be verified. Run handshake logic in a periodic task with a guaranteed cycle time.

#### Pulse of Guaranteed Minimum Width

```iecst
FUNCTION_BLOCK FB_Pulse
VAR_INPUT
    xTrigger : BOOL;
    tWidth   : TIME := T#50MS;   // choose from the minimum-width rule plus margin
END_VAR
VAR_OUTPUT
    xOut : BOOL;
END_VAR
VAR
    rtTrig : R_TRIG;
    tonP   : TON;
END_VAR

rtTrig(CLK := xTrigger);
IF rtTrig.Q THEN
    xOut := TRUE;
END_IF;

tonP(IN := xOut, PT := tWidth);
IF tonP.Q THEN
    xOut := FALSE;
END_IF;
```

#### Four-Phase Requester

```iecst
FUNCTION_BLOCK FB_FourPhaseRequester
VAR_INPUT
    xStart      : BOOL;            // keep TRUE until xDone or xError is reported
    xAck        : BOOL;            // acknowledge from the responder
    tAckTimeout : TIME := T#2S;
    tRelTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    xReq   : BOOL;                 // request to the responder
    xBusy  : BOOL;
    xDone  : BOOL;
    xError : BOOL;
    uiErr  : UINT;                 // 1 acknowledge timeout, 2 release timeout, 3 stale acknowledge at start
END_VAR
VAR
    iState : INT := 0;
    tonA   : TON;
    tonR   : TON;
END_VAR

tonA(IN := (iState = 1), PT := tAckTimeout);
tonR(IN := (iState = 2), PT := tRelTimeout);

CASE iState OF
    0:  // IDLE: the responder must be idle (Ack low) before a new request
        xReq := FALSE;  xBusy := FALSE;  xDone := FALSE;  xError := FALSE;
        IF xStart THEN
            IF xAck THEN
                uiErr := 3;  xError := TRUE;  iState := 9;
            ELSE
                uiErr := 0;  xReq := TRUE;  xBusy := TRUE;  iState := 1;
            END_IF;
        END_IF;

    1:  // PHASE 1 DONE: wait for Acknowledge
        IF xAck THEN
            xReq := FALSE;  iState := 2;               // phase 3
        ELSIF tonA.Q THEN
            xReq := FALSE;  uiErr := 1;  xError := TRUE;  xBusy := FALSE;  iState := 9;
        END_IF;

    2:  // wait for the responder to drop Acknowledge (phase 4)
        IF NOT xAck THEN
            xBusy := FALSE;  xDone := TRUE;  iState := 9;
        ELSIF tonR.Q THEN
            uiErr := 2;  xError := TRUE;  xBusy := FALSE;  iState := 9;
        END_IF;

    9:  // report the result until the caller releases xStart
        IF NOT xStart THEN
            iState := 0;
        END_IF;
END_CASE;
```

After a timeout the two sides may disagree about the handshake state. The caller should treat that as a resynchronization event and not simply retry.

**Example**

With a responder that acknowledges after 120 ms and releases 40 ms after the request drops, the block reports `xDone` after about 160 ms plus link latency. A responder that never acknowledges produces `uiErr = 1` after 2 s, and a responder whose Acknowledge never drops produces `uiErr = 2`.

#### Sequence-with-Echo Job Requester

```iecst
FUNCTION_BLOCK FB_SeqJob
VAR_INPUT
    xExecute      : BOOL;           // level: start a job, keep TRUE until xDone or xError
    uiAckSeq      : UINT;           // from robot: last accepted sequence
    uiDoneSeq     : UINT;           // from robot: last completed sequence
    uiRobotResult : UINT;           // from robot: result of the last completed job
    xCommOk       : BOOL;           // link and heartbeat healthy
    xRobotFault   : BOOL;
    tSettle       : TIME := T#30MS; // payload stable this long before the trigger
    tAckTimeout   : TIME := T#2S;
    tDoneTimeout  : TIME := T#60S;
END_VAR
VAR_OUTPUT
    uiReqSeq : UINT;                // to robot
    xBusy    : BOOL;
    xDone    : BOOL;
    xError   : BOOL;
    uiResult : UINT;
    uiErr    : UINT;                // 1 not idle, 2 accept timeout, 3 completion timeout, 4 link lost, 5 robot fault
END_VAR
VAR
    iState    : INT := 10;          // power-up in resynchronization
    tonSettle : TON;
    tonAck    : TON;
    tonDone   : TON;
END_VAR

tonSettle(IN := (iState = 1), PT := tSettle);
tonAck   (IN := (iState = 2), PT := tAckTimeout);
tonDone  (IN := (iState = 3), PT := tDoneTimeout);

// Abort while a job is in progress
IF (iState >= 1) AND (iState <= 3) THEN
    IF NOT xCommOk THEN
        uiErr := 4;  xError := TRUE;  xBusy := FALSE;  iState := 9;
    ELSIF xRobotFault THEN
        uiErr := 5;  xError := TRUE;  xBusy := FALSE;  iState := 9;
    END_IF;
END_IF;

CASE iState OF
    0:  // IDLE
        xBusy := FALSE;  xDone := FALSE;  xError := FALSE;
        IF NOT xCommOk THEN
            iState := 10;
        ELSIF xExecute THEN
            uiResult := 0;  uiErr := 0;
            IF (uiAckSeq = uiReqSeq) AND (uiDoneSeq = uiReqSeq) AND NOT xRobotFault THEN
                xBusy := TRUE;  iState := 1;
            ELSE
                uiErr := 1;  xError := TRUE;  iState := 9;
            END_IF;
        END_IF;

    1:  // SETTLE: the caller has already written the payload
        IF tonSettle.Q THEN
            IF uiReqSeq = 65535 THEN uiReqSeq := 0; ELSE uiReqSeq := uiReqSeq + 1; END_IF;
            iState := 2;                                   // trigger committed
        END_IF;

    2:  // WAIT FOR ACCEPT
        IF uiAckSeq = uiReqSeq THEN
            iState := 3;
        ELSIF tonAck.Q THEN
            uiErr := 2;  xError := TRUE;  xBusy := FALSE;  iState := 9;
        END_IF;

    3:  // WAIT FOR COMPLETION
        IF uiDoneSeq = uiReqSeq THEN
            uiResult := uiRobotResult;
            xBusy := FALSE;  xDone := TRUE;  iState := 8;
        ELSIF tonDone.Q THEN
            uiErr := 3;  xError := TRUE;  xBusy := FALSE;  iState := 9;
        END_IF;

    8:  // REPORT DONE until the caller releases xExecute
        IF NOT xExecute THEN
            xDone := FALSE;  iState := 0;
        END_IF;

    9:  // REPORT ERROR, then resynchronize before any new job
        IF NOT xExecute THEN
            xError := FALSE;  iState := 10;
        END_IF;

    10: // RESYNC (a): adopt the robot's accepted sequence
        xBusy := FALSE;
        IF xCommOk THEN
            uiReqSeq := uiAckSeq;
            iState := 11;
        END_IF;

    11: // RESYNC (b): wait until the robot is idle
        IF NOT xCommOk THEN
            iState := 10;
        ELSIF uiDoneSeq = uiReqSeq THEN
            iState := 0;
        END_IF;
END_CASE;
```

**Output**

Normal operation: the caller writes the payload, raises `xExecute`, and after the settle time the block increments `uiReqSeq`. The robot echoes `uiAckSeq`, later writes the result and `uiDoneSeq`, and the block raises `xDone` with `uiResult`. After an error or link loss, the block adopts the robot's accepted sequence number and waits for the robot to be idle, so a stale pending job can never start.

#### Robot-Side Pseudo-Code

This is vendor-neutral pseudo-code. On a real controller, the communication logic usually runs in a background or cyclic task that is independent of the motion program.

```plaintext
// start-up or reconnect: adopt the PLC's sequence so nothing stale executes
AckSeq  := Cmd.ReqSeq
DoneSeq := Cmd.ReqSeq
Result  := 0

LOOP every 8 ms (communication task)
    Status.Heartbeat := toggle every 250 ms
    CommLost := (Cmd.Heartbeat unchanged for 1000 ms)

    IF Cmd.ReqSeq <> AckSeq AND Ready AND NOT CommLost AND Mode = AUTO THEN
        job    := COPY(Cmd.JobCommand, Cmd.RecipeNo, Cmd.TargetX, Cmd.TargetY, Cmd.TargetZ, Cmd.TargetRz)
        reqSeq := Cmd.ReqSeq             // private copy, the live block may change
        IF job is out of range THEN
            Result  := ERR_RANGE
            AckSeq  := reqSeq
            DoneSeq := reqSeq            // result is written before DoneSeq
        ELSE
            AckSeq := reqSeq             // payload latched: accept
            StartJob(job)                // non-blocking for this task
        END
    END

    ON job finished:
        Result  := job result code
        DoneSeq := AckSeq                // result first, then DoneSeq

    ON abort request or fault:
        stop the job safely
        Result  := ERR_ABORTED
        DoneSeq := AckSeq
END
```

If the robot is not ready when `ReqSeq` changes, the request simply waits. The PLC's accept timeout reports the problem.

#### Shared Zone Arbiter

```iecst
FUNCTION_BLOCK FB_ZoneArbiter
VAR_INPUT
    xReqA, xReqB       : BOOL;   // level: held while the party wants or occupies the zone
    xCommOkA, xCommOkB : BOOL;
    xReset             : BOOL;   // operator confirms that the zone is empty
END_VAR
VAR_OUTPUT
    xGrantA, xGrantB : BOOL;
    xZoneUnknown     : BOOL;     // occupancy cannot be trusted
END_VAR
VAR
    xLastWasA : BOOL;
END_VAR

// 1. Link lost while a grant was active: the holder may still be inside
IF (xGrantA AND NOT xCommOkA) OR (xGrantB AND NOT xCommOkB) THEN
    xZoneUnknown := TRUE;
END_IF;

// 2. Only an explicit reset (with both links healthy and no requests) clears the unknown state
IF xZoneUnknown AND xReset AND xCommOkA AND xCommOkB AND NOT xReqA AND NOT xReqB THEN
    xZoneUnknown := FALSE;
END_IF;

// 3. Release when the holder drops its request or its link
IF NOT xReqA OR NOT xCommOkA THEN xGrantA := FALSE; END_IF;
IF NOT xReqB OR NOT xCommOkB THEN xGrantB := FALSE; END_IF;

// 4. Grant a free, trusted zone, alternating when both are waiting
IF NOT xGrantA AND NOT xGrantB AND NOT xZoneUnknown THEN
    IF xReqA AND xCommOkA AND xReqB AND xCommOkB THEN
        IF xLastWasA THEN
            xGrantB := TRUE;  xLastWasA := FALSE;
        ELSE
            xGrantA := TRUE;  xLastWasA := TRUE;
        END_IF;
    ELSIF xReqA AND xCommOkA THEN
        xGrantA := TRUE;  xLastWasA := TRUE;
    ELSIF xReqB AND xCommOkB THEN
        xGrantB := TRUE;  xLastWasA := FALSE;
    END_IF;
END_IF;
```

Protocol obligations for the requesters: do not enter before the grant is observed, and drop the request only after being completely clear. A hold-off of one or two update cycles after a request drops, before granting the other party, adds margin against skewed signals. A physical zone-occupied sensor is a useful independent check.

#### Machine Tending Sequencer

```iecst
PROGRAM Prg_TendingCycle
VAR
    iStep       : INT := 0;
    iStepPrev   : INT := -1;
    tonStep     : TON;
    tStepTmo    : TIME;
    uiAlarmStep : UINT;
    xCycleDone  : BOOL;
    fbJob       : FB_SeqJob;
    fbCycMon    : FB_CycleMonitor;
END_VAR
// Mapped elsewhere: xCellAuto, xAlarmReset, xCommOk, xRobotFault, xRobotClearOfMachine,
//   xMachCycleDone, xMachInCycle, xMachDoorOpen, xMachDoorClosed, xMachClampOk, xBlankAvailable,
//   stToRobot (ReqSeq, JobCommand, RecipeNo), stFromRobot (Ready, AckSeq, DoneSeq, Result),
//   uiRecipeNo. Outputs: xMachDoorOpenReq, xMachDoorCloseReq, xMachStartReq

xCycleDone := FALSE;

// Step timeouts: measured worst-case times plus margin
CASE iStep OF
    10: tStepTmo := T#180S;   // machine cycle plus allowance
    20: tStepTmo := T#8S;
    30: tStepTmo := T#40S;
    40: tStepTmo := T#8S;
    50: tStepTmo := T#5S;
ELSE
    tStepTmo := T#10S;
END_CASE;

// The timer restarts whenever the step changes (IN is FALSE for one scan)
tonStep(IN := (iStep = iStepPrev) AND (iStep <> 0) AND (iStep <> 90), PT := tStepTmo);
iStepPrev := iStep;

// Payload is written well before the trigger and is never changed while a job is active
IF NOT fbJob.xBusy THEN
    stToRobot.JobCommand := 1;            // 1 = EXCHANGE
    stToRobot.RecipeNo   := uiRecipeNo;
END_IF;

fbJob(xExecute      := (iStep = 30),
      uiAckSeq      := stFromRobot.AckSeq,
      uiDoneSeq     := stFromRobot.DoneSeq,
      uiRobotResult := stFromRobot.Result,
      xCommOk       := xCommOk,
      xRobotFault   := xRobotFault);
stToRobot.ReqSeq := fbJob.uiReqSeq;

// Global guards while a cycle is active
IF (iStep <> 0) AND (iStep <> 90) THEN
    IF NOT xCellAuto OR NOT xCommOk OR xRobotFault OR tonStep.Q OR fbJob.xError THEN
        uiAlarmStep := INT_TO_UINT(iStep);
        iStep := 90;
    END_IF;
END_IF;

CASE iStep OF
    0:  // WAIT FOR PERMISSIVES
        // A real design inspects the physical state here (door, robot position, part presence)
        // and chooses the entry step, or demands manual recovery if the state is ambiguous.
        IF xCellAuto AND xCommOk AND NOT xRobotFault AND stFromRobot.Ready THEN
            iStep := 10;
        END_IF;

    10: // WAIT FOR THE MACHINE TO FINISH AND A BLANK TO BE AVAILABLE
        IF xMachCycleDone AND NOT xMachInCycle AND xBlankAvailable THEN
            iStep := 20;
        END_IF;

    20: // DOOR OPEN (request is held while the step is active)
        IF xMachDoorOpen THEN
            iStep := 30;
        END_IF;

    30: // ROBOT EXCHANGE
        IF fbJob.xDone THEN
            IF (fbJob.uiResult = 0) AND xRobotClearOfMachine THEN
                iStep := 40;
            ELSE
                uiAlarmStep := 30;  iStep := 90;
            END_IF;
        END_IF;

    40: // DOOR CLOSE
        IF xMachDoorClosed AND xMachClampOk THEN
            iStep := 50;
        END_IF;

    50: // START MACHINE
        IF xMachInCycle THEN
            xCycleDone := TRUE;
            iStep := 10;
        END_IF;

    90: // ALARM: outputs fall to the idle configuration below
        IF xAlarmReset THEN
            iStep := 0;
        END_IF;
END_CASE;

// Outputs derived from the step, in one place
xMachDoorOpenReq  := (iStep = 20) OR (iStep = 30);
xMachDoorCloseReq := (iStep = 40) OR (iStep = 50);
xMachStartReq     := (iStep = 50);

fbCycMon(xCycleDone := xCycleDone, tTarget := T#60S);
```

An alarm in step 30 can leave the robot inside the machine with the door open. Restarting blindly at step 0 and then step 20 would issue a new exchange from an unknown robot position. This is why the recovery entry must be based on observed state.

#### Cycle Time Monitor

```iecst
FUNCTION_BLOCK FB_CycleMonitor
VAR_INPUT
    xCycleDone : BOOL;           // asserted for one scan at each completed cycle
    tTarget    : TIME;           // takt target
END_VAR
VAR_OUTPUT
    tLast       : TIME;
    udiCount    : UDINT;
    xOverTarget : BOOL;
END_VAR
VAR
    rtDone   : R_TRIG;
    tonWatch : TON;
    xRestart : BOOL;
END_VAR

rtDone(CLK := xCycleDone);
tonWatch(IN := NOT xRestart, PT := T#24H);   // used as a stopwatch
xRestart := FALSE;

IF rtDone.Q THEN
    tLast       := tonWatch.ET;
    udiCount    := udiCount + 1;
    xOverTarget := (tLast > tTarget);
    xRestart    := TRUE;                     // IN is FALSE on the next call, which resets ET
END_IF;
```

#### Heartbeat Watchdog

```iecst
FUNCTION_BLOCK FB_Heartbeat
VAR_INPUT
    xPeerBit : BOOL;                 // heartbeat bit received from the peer
    tPeriod  : TIME := T#250MS;      // toggle period of our own heartbeat
    tTimeout : TIME := T#1S;         // loss timeout, several periods plus latency
END_VAR
VAR_OUTPUT
    xOwnBit : BOOL;                  // heartbeat bit sent to the peer
    xAlive  : BOOL;
END_VAR
VAR
    tonTx     : TON;
    tonRx     : TON;
    xPeerLast : BOOL;
END_VAR

tonTx(IN := NOT tonTx.Q, PT := tPeriod);
IF tonTx.Q THEN
    xOwnBit := NOT xOwnBit;
END_IF;

// Any change of the peer's bit restarts the loss timer
tonRx(IN := (xPeerBit = xPeerLast), PT := tTimeout);
xPeerLast := xPeerBit;
xAlive    := NOT tonRx.Q;
```

Combine `xAlive` with the fieldbus device's connection status to produce the single `xCommOk` that the sequencer and job blocks use.

### Fault Handling and Recovery

#### Every Wait Has a Timeout

| Wait | Typical alarm | Typical cause |
| --- | --- | --- |
| Accept (`AckSeq` follows `ReqSeq`) | Robot did not accept | Not ready, wrong mode, link problem, program not running |
| Completion (`DoneSeq` follows `ReqSeq`) | Job timeout | Blocked motion, waiting on a permit, stuck gripper |
| Equipment state (door, clamp) | Feedback not reached | Mechanical, air supply, sensor |
| Zone grant | Zone wait timeout | Other party stuck inside, deadlock |
| Upstream/downstream | Starved or blocked beyond threshold | Not a fault immediately, but escalate to an alert |

#### Behavior on Communication Loss

| Event | Requester response | Responder response |
| --- | --- | --- |
| Link lost | Stop issuing jobs, alarm, drop level requests to the idle state | Hold or finish the current motion and stop, per configuration, with no new job accepted |
| Heartbeat lost, link up | Treat the peer's application as failed | Same |
| Reconnect | Resynchronize sequence values, require a deliberate restart | Never resume motion on reconnect alone |
| Power cycle of either side | Rebuild state from the peer's status and the physical state, not from stale memory | Report state honestly and clear stale busy or done indications |

#### Retry Policy

Retry only when the action is idempotent or the protocol can tell a duplicate from a new request. With sequence numbers, a repeated identical `ReqSeq` is harmless. Without them, a blind retry of "close gripper then lift" might execute twice. Limit retries (for example one or two), log each, and escalate to an alarm afterward.

#### Abort Handshake

Provide an explicit abort: a level signal from the requester that makes the responder stop its job in a defined way and complete the handshake (`DoneSeq := AckSeq` with an "aborted" result). Without it, the only way to cancel a job is to drop the link or fault the robot, which loses state.

#### Recovery Principles

1. **Stop to a safe configuration:** outputs fall to the idle state, and no request remains asserted.
2. **Resynchronize:** adopt the peer's sequence and state values.
3. **Verify the physical state:** door, clamp, robot position, part presence.
4. **Choose the restart point from the physical state**, or require manual recovery.
5. **Require an explicit, edge-triggered restart** (a deliberate operator action) before any motion resumes.

### Safety Boundary

Handshake signals travel over standard (non-safety) I/O or standard fieldbus data, and they must not be the only means of implementing a protective function.

- Signals such as "robot clear of machine" or "door closed" used in sequencing are equipment and process interlocks.
- If a hazard to a person depends on a condition (for example, releasing a guard lock only when the robot is at a monitored standstill), that condition must come from a safety-rated source, such as dual-channel safe outputs or a certified safety protocol, evaluated by a safety-rated logic device.
- A standard PLC may *request* a safety-related action (for example, "request guard unlock"), but the safety logic decides, using safe inputs.
- Label which signals are safety-rated and which are not. Treating a standard signal as safe is a serious integration error.
- A restart after a stop that involved a safeguard needs a deliberate reset from a position with a view of the hazard zone, in addition to any sequencing handshake.

### Commissioning and Testing

#### Procedure

1. **Freeze the interface specification:** signals, types, scaling, handshake patterns, timeouts, and fault responses, reviewed by both the PLC and robot programmers.
2. **Verify the link without motion:** status bits valid, heartbeats toggling in both directions.
3. **Test each handshake in a no-motion or simulation mode** with known test values and forced signals.
4. **Run each handshake at reduced speed** in a mode with the appropriate safeguards active.
5. **Inject faults** (below) and verify the documented behavior.
6. **Measure timing:** worst-case latency, handshake durations, actual step durations, and cycle time.
7. **Run at production speed** and record margins.
8. **Back up** all programs and configurations with version identifiers.

#### Fault-Injection Matrix

| Fault | How to inject | Expected behavior |
| --- | --- | --- |
| Responder never acknowledges | Disable the robot program or block the acceptance condition | Accept timeout alarm, no motion, clean resynchronization afterward |
| Responder very slow | Insert a delay in the robot task | No false timeout within the margin, correct alarm beyond it |
| Duplicate request | Force `ReqSeq` to the same value twice | Second request ignored |
| Request during busy | Change `ReqSeq` while a job runs | Rejected or queued as designed, never a corrupted job |
| Link cable pulled mid-job | Unplug the cable | Both sides detect loss, current motion handled per configuration, no automatic resume |
| Heartbeat stopped on one side | Freeze one side's task | The other side raises a fault within $T_{timeout}$ |
| Power cycle of the PLC mid-job | Cycle the PLC | The robot holds or finishes and stops, the PLC resynchronizes and does not restart the job |
| Power cycle of the robot mid-job | Cycle the robot controller | The PLC reports a link loss, no phantom job after the reconnect |
| Out-of-range payload | Send an invalid target | Rejected with a defined result code |
| Stuck-at-1 or stuck-at-0 signal | Force the signal | Detected by plausibility or timeout |
| Swapped or shifted data | Use known test patterns | Mismatch visible, layout corrected |
| Mode change mid-cycle | Switch the robot to manual | Sequencer stops issuing jobs, no restart on return to Automatic without an explicit start |

#### Measuring

Use the PLC's trace or data-logging function, a protocol analyzer on a mirrored switch port, or digital I/O captured on a logic analyzer to measure the real latency of each handshake step. Compare the measurements with the cycle-time budget.

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| The robot ignores a pulse | Pulse shorter than the sampling chain or the input filter | Lengthen the pulse, or move to sequence-with-echo |
| The job runs twice | Pulse seen on two samples, or a retry with no duplicate rejection | Use sequence numbers, make the receiver idempotent |
| The job never starts, no alarm | No timeout on the accept wait | Add the timeout and alarm |
| A stale Done is treated as new completion | Done flag not cleared on accept, no sequence comparison | Use `DoneSeq` equality with the current `ReqSeq` |
| Wrong target data used | Trigger committed before the payload was stable, or a non-atomic read | Write the payload first, add a settle time, latch on the receiver |
| Robot starts unexpectedly after a reconnect or reset | A level start signal remained asserted, no edge requirement | Require an edge-triggered, deliberate restart after any fault or reconnect |
| The cycle is slower than calculated | Four-phase handshakes on a slow link, jitter, a long-scan task | Measure $L_{max}$, switch to two-crossing patterns, run handshakes in a periodic task |
| Occasional random alarms | Timeouts too tight, EMC, a duplicate address, link errors | Compare the timeouts with measured worst cases, check link counters |
| Door closes with the robot inside | Interlock uses an assumed state or a stale flag | Interlock on the observed clear-of-machine status, and put personnel protection in the safety path |
| Deadlock between two robots | Zones acquired one at a time in different orders | Fixed acquisition order, or request all zones at once, with timeouts |
| After recovery the cycle starts in the wrong place | The sequencer restarted from a retained step number | Choose the entry from the physical state |

### Common Design Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Using a pulse where a state is needed | Missed events | Use level, sequence number, or toggle |
| Changing the payload and the trigger at the same time without settle | Torn or stale data | Payload first, then the trigger after a settle time, latch on the receiver |
| Four-phase handshakes for everything | Needless cycle-time loss | Reserve four-phase for equipment actions, and use two-crossing patterns for jobs |
| No timeout on a wait | The cell hangs silently | Timeout and distinct alarm for every wait |
| Assuming completion from a timer | Acting on a state that is not real | Use feedback sensors and status |
| Two writers to one signal | Races, unexplained states | Single-writer rule |
| No application heartbeat | A frozen program goes unnoticed on a healthy link | Bidirectional heartbeat with a defined timeout |
| Automatic restart after reconnect or fault reset | Unexpected motion | Resynchronize, verify state, require an explicit start |
| Restart from a retained step | Wrong action from the wrong place | State-based recovery entry |
| Outputs left stuck when a step is skipped | Conflicting requests | Derive outputs from the current step |
| Zone grant retained after a link loss | Two parties in one zone | Unknown-occupancy latch, operator confirmation |
| Treating handshake signals as safety functions | Unprotected hazards | Safety-rated path for protective functions |
| Undocumented interface | Integration and maintenance errors | Versioned interface specification reviewed by both sides |

**Key Points**

- A handshake lets two asynchronous controllers agree on state. Every request needs an observable response and every wait needs a timeout.
- One writer per signal, payload before trigger, and outputs derived from the step.
- Prefer state-based patterns (level, sequence number with echo, toggle) over pulses. Sequence-with-echo with separate accept and done echoes needs only two crossings per job and avoids stale-flag races.
- Resynchronize on start-up, reconnect, and after every error by adopting the peer's sequence values, so a stale request never executes.
- Estimate $L_{max} = T_{PLC} + T_{net} + T_{rob}$, size pulses, settle times, and timeouts from it, and measure the real values.
- Use a heartbeat on both sides and define documented, tested behavior for link loss with no automatic motion restart.
- Cycle time is improved most by overlapping operations (for example $T_{ovl} = \max(T_{robot}, T_{load}) + T_{index}$) and by reducing handshake crossings, not only by faster motion.
- Share zones through request/grant with an unknown-occupancy latch, and prevent deadlock with fixed ordering or atomic acquisition.
- Recover from the physical state, not from a retained step number.
- Handshakes coordinate equipment and process. Protective functions belong on a separate, safety-rated path.

**Conclusion**

Handshaking and cycle coordination turn separate controllers into one predictable process. The design work is in the details: choosing patterns that survive missed samples and restarts, giving every wait a timeout and an alarm, keeping payload and trigger consistent, resynchronizing after every disturbance, and recovering from the physical state of the cell instead of a remembered step. A cell built this way is easier to commission, diagnose, and keep running, and its cycle time can be calculated from measured latencies and then confirmed on the machine.

**Related Topics**

- PLC-to-robot fieldbus configuration and data mapping
- Sequential function charts and state-machine design in IEC 61131-3
- Vision-guided robotics: calibration, coordinate frames, and result exchange
- Conveyor tracking and encoder sharing
- Multi-robot coordination, collision avoidance, and zone management
- Palletizing and machine-tending cell design
- Cycle-time analysis, takt planning, and OEE
- Alarm management and fault recovery strategies
- Safety-rated communication and the separation of safety from standard logic
- Network timing, jitter measurement, and industrial Ethernet diagnostics
- Interface specification and change management for integrated cells
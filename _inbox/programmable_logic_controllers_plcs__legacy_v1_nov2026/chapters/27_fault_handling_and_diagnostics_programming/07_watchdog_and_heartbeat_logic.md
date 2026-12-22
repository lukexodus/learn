## Watchdog and Heartbeat Logic


### Overview

A **watchdog** is a supervisory timer that must be periodically *retriggered* ("kicked", "serviced") by the function it supervises. If the retrigger does not arrive within the allowed time, the watchdog expires and forces a defined reaction, such as raising an alarm, switching to a fallback, de-energizing outputs or stopping the CPU.

A **heartbeat** is a periodic *liveness signal* a device or program emits so that a peer can tell it is still running. Typical forms are a toggling bit, a rolling counter or an echoed value. The receiving side usually runs a watchdog on the heartbeat, so the two concepts work together: the heartbeat is the evidence of life, and the watchdog is the rule for what to do when the evidence stops.

A PLC, a network link or a supervisory system can fail *silently*. A CPU can hang in a loop, a task can be starved, a cable can be unplugged, a SCADA application can freeze while its process stays up, or a gateway can keep serving stale values. In all of these cases the last data remain in memory and look perfectly normal. Watchdog and heartbeat logic converts "no news" into a detected, annunciated and handled fault.

**Key Points**

- A watchdog detects the **absence of progress**; it does not diagnose the cause. Pair it with specific diagnostic codes.
- The kick must prove **real progress** of the supervised function, not merely that some timer is running.
- Kick on an **event or change** (toggle, counter increment), not on a held level, so a stuck signal is detected.
- Supervision time must cover worst-case legitimate delay plus margin, and detection plus reaction must fit inside the process safety time.
- Use **layers**: hardware watchdog, scan-cycle watchdog, per-task supervision, program-flow checks, communication heartbeats and, where required, an external watchdog device.
- Define the **reaction** (warn, degrade, controlled stop, safe state) before choosing the timeout.
- Recovery should use **hysteresis** (several consecutive good beats) and, for hazardous equipment, **operator acknowledgment**.
- Standard PLC watchdog logic is not a certified safety function. Safety-rated supervision requires safety-rated hardware and logic.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Watchdog timer (WDT) | Timer that expires unless retriggered within its timeout |
| Kick / retrigger / service | Action by the supervised function that restarts the timer |
| Scan-cycle (cycle-time) watchdog | CPU-level monitor of the maximum program scan time |
| Task watchdog | Per-task monitor of execution time or missed cycles |
| Window watchdog | Watchdog that also faults if the kick comes *too early* |
| Heartbeat | Periodic liveness indicator (toggle, counter, echo) |
| Keep-alive | Protocol-level liveness message (often generic, with long default timers) |
| Alive supervision | Checking that a function reports in at the expected rate |
| Deadline supervision | Checking that a function completes within a time limit |
| Logical (program-flow) supervision | Checking that code sections execute in the expected order |
| Safe state | Defined output and process configuration in which the machine poses minimal hazard |
| Fail-safe | Design so that a failure leads to the safe state |
| Fail-freeze (hold last) | Failure leaves outputs or values unchanged, which is risky when the held value is hazardous |
| Fail-soft / degraded mode | Reduced function continues with clear indication |
| Stale data | Data that look valid but are no longer being refreshed |

The words *validity* and *liveness* are different. A value can be electrically valid yet stale. Liveness checks (watchdogs, heartbeats) address the second case.

---

### Failure Scenarios Addressed

| Scenario | Typical cause | Detected by |
| --- | --- | --- |
| CPU hang / infinite loop | Programming error, unbounded loop, firmware fault | Hardware watchdog, scan-cycle watchdog |
| Scan-time overrun | Heavy computation, online edits, large data operations, comms bursts | Scan-cycle watchdog, scan-time monitor |
| Task starvation | High-priority task monopolizes the CPU | Per-task heartbeat supervised from another task |
| Program-flow corruption | Skipped or mis-ordered logic, memory corruption | Logical supervision, window watchdog |
| Peer PLC stopped | Peer in STOP, crashed, power loss | Heartbeat monitor on peer counter |
| Network cable / switch fault | Disconnection, switch failure, congestion | Communication watchdog, heartbeat timeout |
| SCADA/HMI application frozen | Application hang with driver still polling | Heartbeat written by the application logic |
| Gateway serving stale data | Gateway keeps last values after downstream loss | Heartbeat generated at the *source*, echo check |
| Remote I/O or drive link loss | Fieldbus fault, device reset | Fieldbus watchdog, station-failure diagnostics, drive timeout |
| Peer restarted | Peer reboot mid-operation | Counter reset marker, discontinuity detection |
| Stale commands | Setpoints from a supervisor that is no longer refreshing them | Command validity timeout |
| Stuck kick signal | Forced bit, latched output, frozen variable | Change-based (edge) kick detection |
| Split-brain in redundancy | Sync-link failure with both units active | Multi-link heartbeat plus arbitration |

---

### Layered Supervision Architecture

Each layer catches faults the layer below cannot, and a software layer cannot supervise failures of the hardware it runs on.

```mermaid
flowchart TD
    A["Layer 1: CPU hardware watchdog on independent time base"] --> B["Layer 2: Scan-cycle watchdog: maximum cycle time"]
    B --> C["Layer 3: Per-task supervision: alive and deadline checks"]
    C --> D["Layer 4: Program-flow supervision: checkpoints and window watchdog"]
    D --> E["Layer 5: Communication heartbeats: PLC to PLC, SCADA, drives, remote I/O"]
    E --> F["Layer 6: External watchdog relay or safety relay on a toggling output"]
    F --> G{"Any layer expired?"}
    G -->|No| H["Normal operation"]
    G -->|Yes| I["Qualified fault: latch, code, alarm"]
    I --> J["Reaction: fallback, controlled stop, safe state, CPU stop"]
```

| Layer | Supervises | Time base | Reaction typically available |
| --- | --- | --- | --- |
| Hardware watchdog | CPU and firmware execution | Independent oscillator | CPU reset or stop |
| Scan-cycle watchdog | Maximum cycle time | CPU timer | Time-error handler or CPU stop |
| Task supervision | Each task's alive rate and deadline | CPU timer | Program-defined |
| Program-flow checks | Order and timing of code sections | CPU timer | Program-defined |
| Communication heartbeat | Peer liveness and link | CPU timer plus peer counter | Program-defined |
| External watchdog relay | Whole PLC (including its software) | Independent in the relay | Hardware de-energization |

**Design principle:** supervision that shares a failure source with the supervised function can fail together with it. A software watchdog running inside a hung CPU does not run. Hazard-relevant supervision therefore needs an independent time base and an independent reaction path.

---

### Timing Design

#### Scan-Cycle Watchdog Sizing

The watchdog time must exceed the worst legitimate scan time with margin:

$$T_{wd} \ge k \cdot T_{scan,max}$$

where $T_{scan,max}$ is the longest scan observed under worst-case load (including online edits, communication bursts and alarm floods) and $k$ is a margin factor. Typical factors are two to five or more depending on how variable the load is [Inference: engineering rule of thumb]. Default watchdog values differ between platforms (values such as 150 ms or 500 ms are common), so check the platform documentation and set the value deliberately.

A pre-warning threshold gives early notice of creeping scan time:

$$T_{warn} \approx 0.5 \ldots 0.7 \cdot T_{wd} \quad \text{[Inference: practical heuristic]}$$

#### Heartbeat Timeout

For a heartbeat with period $T_{hb}$, allowing $N$ consecutive missed beats and a jitter allowance $J$:

$$T_{timeout} \ge N \cdot T_{hb} + J, \qquad J = T_{scan,tx} + T_{net} + T_{scan,rx}$$

Worst-case detection time, measured from the moment the peer actually fails to the moment the receiver declares a timeout, is approximately:

$$T_{detect,max} \approx T_{timeout} + T_{scan,rx}$$

#### Aliasing and Sampling

A receiver only sees the heartbeat at its own sampling instants (its scan or the network update). If the heartbeat changes faster than the receiver samples, changes are missed, and a toggle bit can even appear constant:

$$T_{hb} \ge m \cdot \max\left(T_{scan,rx},\, T_{net}\right), \qquad m \ge 2$$

A margin of two to three times is a practical choice [Inference].

#### Choosing the Number of Tolerated Misses

If beats are lost independently with probability $p$ each, the probability of a false timeout from $N$ consecutive losses is roughly:

$$P_{false} \approx p^{N} \quad \text{[Inference: assumes independent losses; real network losses are often bursty]}$$

Increasing $N$ reduces nuisance trips but lengthens detection. Choose $N$ from the required detection time, not from the desired absence of alarms.

#### Reaction Budget

Detection and reaction must both finish before a hazard develops:

$$T_{detect,max} + T_{react} \le T_{process\ safety}$$

**Worked example:** a SCADA application writes a heartbeat once per second. PLC scan time is 50 ms, the SCADA-to-PLC network adds about 10 ms, and the SCADA scan or write cycle is 20 ms.

$$J = 0.020 + 0.010 + 0.050 = 0.080\ \text{s}$$



$$T_{timeout} \ge 3 \cdot 1.0 + 0.080 = 3.08\ \text{s} \;\Rightarrow\; \text{choose } 3.5\ \text{s}$$



$$T_{detect,max} \approx 3.5 + 0.05 = 3.55\ \text{s}$$

The process can then tolerate a loss of supervision for several seconds before the fallback acts. If it cannot, a faster heartbeat, a dedicated link or an independent hardware layer is needed.

---

### Software Watchdog Fundamentals

#### The Retrigger Principle

A watchdog only works if the kick is **conditional on genuine health**:

```mermaid
flowchart LR
    A["Supervised function runs a cycle"] --> B{"Self-checks passed? flow OK, inputs valid, tasks alive"}
    B -->|Yes| C["Kick: toggle or increment progress signal"]
    B -->|No| D["Withhold kick"]
    C --> E["Watchdog timer restarts"]
    D --> F["Timer keeps running"]
    F --> G["Expires: fault and reaction"]
```

#### Kick Placement Rules

| Rule | Reason |
| --- | --- |
| Kick at **one** location, at the **end** of the supervised cycle | A kick in the middle can survive a hang later in the cycle |
| Gate the kick on **health conditions** | An unconditional kick only proves the line of code executes |
| Never kick from an **interrupt, timer or background task** that runs independently of the supervised logic | It keeps kicking while the real function is dead |
| Never kick **inside a loop** | A runaway loop would keep kicking |
| Kick with a **change** (toggle or counter), not a held level | A stuck-high signal must not look healthy |
| Use an **independent time base** where possible | Common-cause failure of clock and function |
| Do not leave the watchdog **disabled** or in a debug-bypass state in production | A disabled watchdog protects nothing |
| Supervise from a **different task, CPU or device** than the one being supervised | A hung task cannot supervise itself |

#### Window Watchdog

A **window watchdog** requires the kick to arrive after a minimum time $T_{min}$ *and* before a maximum time $T_{max}$:

$$T_{min} \le T_{kick} \le T_{max}$$

A normal watchdog detects "too late". A window watchdog also detects "too early", which indicates a runaway loop, skipped code or a defective kick source that fires faster than the real program could. The window is typically centered on the nominal cycle time with tolerance for legitimate jitter.

#### Program-Flow (Logical) Supervision

Timing checks do not detect code that runs on time but in the wrong order or with sections skipped. Logical supervision uses **checkpoints**: each supervised section advances a progress marker only if the previous section completed. At the end of the cycle the marker must hold the expected final value. This approach (alive, deadline and logical supervision) is borrowed from automotive watchdog-manager practice and applies equally to PLC cycle logic.

| Supervision type | Question answered |
| --- | --- |
| Alive | Does the function report in at the expected rate? |
| Deadline | Does the function finish within its time limit? |
| Logical | Did the sections execute in the expected sequence? |

#### Multi-Task Supervision

When a controller runs several tasks, each task increments its own **progress counter** once per healthy cycle. A supervisor in a separate, trustworthy task (or a separate device) monitors each counter with its own timeout. Without this, a starved low-priority task can stall while the CPU-level watchdog (which is satisfied by the high-priority task) never fires.

#### Scan-Time Monitoring

Monitor the real scan time continuously and keep statistics: last, maximum, and a running average. Raise a warning when the maximum approaches the watchdog threshold, because the trend is usually visible long before the trip. Sources of scan-time growth include added logic, string and array handling, communication load, and online edits.

---

### Heartbeat Patterns

| Pattern | Mechanism | Detects | Does not detect |
| --- | --- | --- | --- |
| Toggle bit | Sender inverts a bit each period | Sender stop, frozen link | Missed individual beats, duplication |
| Rolling counter | Sender increments each period | Stop, missed beats, repeated and reordered values, restarts | Peer that processes nothing but keeps counting |
| Echo (loop-back) | Receiver returns the sender's value | Both directions of the link, peer processing | Slow degradation unless timed |
| Challenge-response | Supervisor sends a value, peer returns a derived answer | Peer logic actually running | Compromised logic that can compute the answer |
| Embedded status | Heartbeat carries mode or health bits | Peer degraded states | Same as counter |
| Timestamp | Sender includes time | Stale data, latency | Clock differences between devices if unsynchronized |
| Protocol keep-alive | Transport-level messages | Connection loss | Application freeze behind a live connection |

#### Toggle Bit

Simple and widely supported. The receiver looks for *any change* within the timeout. Weaknesses: it cannot distinguish a single missed toggle from two, and fast toggling can alias against a slow receiver.

#### Rolling Counter

Preferred in most designs. Rules:

1. The sender increments once per period and **only when it is healthy**, so a stalled sender freezes its counter.
2. The counter wraps without producing the reserved value (see below).
3. A reserved value (for example 0) means "sender just started", so the receiver can detect peer restarts.
4. The receiver computes the **forward step** between samples. Step 1 is normal, a small step greater than 1 indicates missed beats, and a large step indicates a discontinuity (long outage or peer change).
5. Use unsigned or explicit modular arithmetic so wrap-around cannot produce a false jump.

For a 16-bit counter that wraps from 65535 to 1 (value 0 reserved), the forward step is:

$$\Delta = \begin{cases} c_{new} - c_{prev} & c_{new} \ge c_{prev} \\ c_{new} - c_{prev} + 65535 & c_{new} < c_{prev} \end{cases}$$

#### Echo Handshake

```mermaid
sequenceDiagram
    participant A as Initiator PLC
    participant B as Peer PLC or SCADA
    A->>B: Send value N
    Note over B: Peer main logic copies N to its echo output
    B-->>A: Echo N
    Note over A: Compare echo with N, measure round-trip time
    A->>B: Send value N+1 after period
    B-->>A: Echo N+1
    Note over A: No matching echo within max round-trip: link fault
```

The echo must be written by the peer's **application logic**, not by a communication driver or gateway. Otherwise a gateway can echo values on behalf of a dead application and mask the fault.

#### Data Coherence: Heartbeat Travels With the Payload

If a heartbeat and the data it vouches for travel in separate telegrams, the heartbeat can stay alive while the data are stale. Better practice:

- Place the heartbeat **in the same data block or telegram** as the payload.
- Update the payload **first** and the counter **last**, so a changed counter implies fresh data.
- For large or multi-part transfers where a reader could see a half-updated block, use a **sequence-lock** pattern: the reader reads the counter, reads the payload, then reads the counter again, and discards the data if the two counter reads differ or the counter is flagged "update in progress".

#### Security Note

A heartbeat is a liveness indicator, not authentication. On open or shared networks a counter can be predicted, replayed or spoofed. Where that matters, apply industrial network security measures and use protocols with authenticity and integrity protection [Inference: appropriate measures depend on the site's threat model].

---

### Communication-Specific Watchdogs

Many protocols already include timers. Know what they do, what their defaults are, and whether they are enough.

| Technology | Built-in supervision | Notes |
| --- | --- | --- |
| PROFINET IO | Cyclic data with a watchdog derived from the send clock, reduction ratio and a watchdog (data-hold) factor; provider/consumer validity status | Station failure diagnostics available to the program |
| EtherNet/IP (implicit I/O) | Connection timeout = requested packet interval multiplied by a timeout multiplier | Connection status is exposed per connection |
| EtherCAT | Slave-side process-data watchdog; master checks the working counter | Slaves move outputs to a safe state on expiry |
| PROFIBUS DP | Slave response monitoring and watchdog; master clear mode | Behavior is configurable per slave |
| CANopen | Heartbeat producer and consumer, or node guarding | Consumer time configurable per node |
| Modbus TCP / RTU | None natively | Use a dedicated changing register plus client response timeouts |
| OPC UA | Subscription keep-alive and lifetime counts, session timeouts | Server may report keep-alives while the source application is stalled |
| MQTT | Keep-alive interval, broker-side disconnect after an interval multiple, last-will message | Last-will gives other clients an offline notification |
| TCP | OS keep-alive (default intervals are very long) | Too slow for control; use an application heartbeat |
| IO-Link | Master monitors device communication; process-data-valid indication | Port and device events are available |

**Drives and remote devices** commonly have their own *communication-loss timeout* parameter and a configurable reaction (coast stop, ramp stop, quick stop, fault). Set that parameter on the drive itself so that loss of the PLC is handled even if the PLC can no longer act. The PLC-side heartbeat and the device-side timeout complement each other.

Exact parameter names, defaults and reaction options vary by vendor and device, so verify them in the device documentation.

---

### Reaction Design and Fail-Safe Behavior

The reaction is chosen from the hazard and risk analysis, then the timeout is derived from it.

| Severity | Reaction | Typical trigger | Notes |
| --- | --- | --- | --- |
| 0 | Log only | Single missed beat, sub-threshold scan time | Gather statistics |
| 1 | Warning / maintenance alert | Scan time above warn level, heartbeat latency rising | No process change |
| 2 | Degraded mode / fallback | SCADA heartbeat lost | Autonomous operation with fallback setpoints, remote commands ignored |
| 3 | Controlled stop | Critical peer lost, task watchdog expired | Ramp down, stop sequence |
| 4 | Safe state / trip | Main task stalled, external watchdog expired | De-energize or isolate per design |
| 5 | CPU stop or restart | Scan-cycle watchdog expired | Output behavior set by module configuration |

#### Fail-Freeze Versus Fail-Safe

When supervision is lost, "hold the last value" is often the *least* safe option, because the process continues running on a command nobody is updating. Consider each output:

| Output type | Typical loss-of-supervision behavior |
| --- | --- |
| Heaters, burners | De-energize |
| Motors on hazardous machinery | Stop (coast or ramp per hazard) |
| Fill valves | Close |
| Cooling or ventilation | Keep running or go to a defined minimum, since stopping can be the hazard |
| Spring-return valves | Rely on mechanical fail position |
| Setpoints from a remote supervisor | Revert to a local, validated fallback |

Configure each output module's behavior for CPU STOP and for communication loss (substitute value, hold last, or zero) deliberately and verify it by test.

#### Command Validity Timeout

Commands from a supervisor (start requests, setpoints, mode changes) should be valid only while the supervisor is demonstrably alive. If the heartbeat times out, the PLC stops honoring remote commands and uses a local fallback. This prevents a frozen supervisor from continuing to "control" the process through its last written values.

#### Restart and Recovery Policy

- **Do not auto-restart** blindly after a watchdog trip on equipment where an unexpected restart is hazardous.
- Use **hysteresis**: restore the link status only after several consecutive good beats and, optionally, a minimum stable time.
- After a link returns, **re-synchronize**: reload setpoints, reset handshakes and discard commands queued during the outage.
- For hazardous equipment require an **operator acknowledgment** before remote control is re-enabled.
- Record the trip in **retentive memory** (cause code, count, last time) so evidence survives a watchdog-induced restart.
- Beware of **mutual supervision loops** where two devices each restart or stop on the other's loss; define roles and back-off so a brief outage does not cause a restart storm.

#### Startup and Grace Periods

Peers boot at different times, and remote I/O may report default values until its first valid cycle. Apply a **startup grace period** before declaring a link timeout, and clear it again whenever the supervised link is disabled or reconfigured. Keep the grace short enough that a genuinely absent peer is still reported.

---

### Fault Codes and Diagnostics

A compact fault word lets maintenance see the cause immediately:

| Bit mask | Meaning |
| --- | --- |
| 16#0001 | Main task progress watchdog expired |
| 16#0002 | Window watchdog: kicked too early |
| 16#0004 | Window watchdog: kick late or missing |
| 16#0008 | Program-flow error (checkpoint sequence broken) |
| 16#0010 | Scan-time warning threshold exceeded |
| 16#0020 | Communication heartbeat timeout |
| 16#0040 | Peer restart detected |
| 16#0080 | Heartbeat discontinuity (large counter step) |
| 16#0100 | External watchdog relay feedback mismatch |

Recommended diagnostic data:

- Scan time: last, maximum, average, and the time of the maximum.
- Watchdog trip count and heartbeat-loss count (retentive).
- Missed-beat counter and last round-trip time for echo links.
- Time of last trip and last recovery.
- First-out indication when several supervision faults cascade.
- Suppression of consequential process alarms while supervision is lost, so operators see the root cause instead of an alarm flood.

---

### Reference Implementation in IEC 61131-3 Structured Text

The following code is a vendor-neutral sketch. Syntax details (timer behavior, enumerations, conversion functions, task configuration) differ between platforms such as CODESYS-based systems, TIA Portal SCL and Studio 5000, and behavior may vary with scan-time configuration and firmware. Adapt it to the target dialect and test it on the target controller.

#### Software Watchdog (Change-Triggered)

The supervised function toggles `xKickToggle` once per healthy cycle. **Any change** retriggers the watchdog, so a signal stuck at TRUE or FALSE is treated as a missing kick. This block must execute in a *different task* (or on a different device) than the function it supervises.

```iecst
FUNCTION_BLOCK FB_SoftWatchdog
VAR_INPUT
    xEnable      : BOOL := TRUE;
    xKickToggle  : BOOL;                 // toggled by the supervised function on each healthy cycle
    tTimeout     : TIME := T#2s;
    tWarnAt      : TIME := T#1400ms;     // elapsed time that raises a pre-warning
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    xWarning     : BOOL;
    xExpired     : BOOL;                 // latched until reset
    tElapsed     : TIME;
    udiTrips     : UDINT;                // keep in retentive memory where supported
END_VAR
VAR
    tonWd        : TON;
    xPrev        : BOOL;
    xChange      : BOOL;
    rtReset      : R_TRIG;
    rtTrip       : R_TRIG;
END_VAR

rtReset(CLK := xReset);

xChange := (xKickToggle <> xPrev);
xPrev   := xKickToggle;

tonWd(IN := xEnable AND (NOT xChange), PT := tTimeout);
tElapsed := tonWd.ET;

rtTrip(CLK := tonWd.Q);
IF rtTrip.Q THEN
    xExpired := TRUE;
    udiTrips := udiTrips + 1;
END_IF

xWarning := xEnable AND (tonWd.ET >= tWarnAt) AND (NOT xExpired);

// Reset is accepted only while the function is being serviced again
IF rtReset.Q AND (NOT tonWd.Q) THEN
    xExpired := FALSE;
END_IF
```

Notes:

- The timer accumulates only while no change is seen, and any change drops `IN` for one scan, restarting it.
- The latch means an intermittent stall is remembered even if the function recovers.
- The first call after enabling starts a full timeout period, so give the supervised function time to begin toggling.

#### Heartbeat Sender

```iecst
FUNCTION_BLOCK FB_HeartbeatSender
VAR_INPUT
    xHealthy   : BOOL := TRUE;           // local self-checks passed
    tPeriod    : TIME := T#1s;
END_VAR
VAR_OUTPUT
    uiCounter  : UINT;                   // 0 = not yet started or just restarted, then 1..65535
    xToggle    : BOOL;
END_VAR
VAR
    tonPeriod  : TON;
END_VAR

tonPeriod(IN := xHealthy AND (NOT tonPeriod.Q), PT := tPeriod);

IF tonPeriod.Q THEN
    IF uiCounter >= 65535 THEN
        uiCounter := 1;                  // wrap without producing the reserved value 0
    ELSE
        uiCounter := uiCounter + 1;
    END_IF
    xToggle := NOT xToggle;
END_IF
```

When `xHealthy` is FALSE the counter freezes, so the peer detects the problem by absence of change. The block must not be driven by a free-running hardware timer independent of the program logic; it should run inside the supervised function so that a hung function stops producing beats.

#### Heartbeat Monitor

```iecst
FUNCTION_BLOCK FB_HeartbeatMonitor
VAR_INPUT
    uiCounter        : UINT;             // counter received from the peer
    xEnable          : BOOL := TRUE;
    tTimeout         : TIME := T#3500ms;
    tStartupGrace    : TIME := T#10s;
    uiGoodToRecover  : UINT := 3;        // consecutive good beats needed to declare ALIVE
    diMaxStep        : DINT := 5;        // larger forward steps are treated as discontinuities
END_VAR
VAR_OUTPUT
    xAlive           : BOOL;             // healthy link
    xTimedOut        : BOOL;             // link declared lost
    xPeerRestart     : BOOL;             // one-scan pulse: counter returned to reserved value 0
    xDiscontinuity   : BOOL;             // one-scan pulse: counter jumped by more than diMaxStep
    udiLossEvents    : UDINT;
    udiMissedBeats   : UDINT;
END_VAR
VAR
    diNew            : DINT;
    diPrev           : DINT;
    diDelta          : DINT;
    xFirstScan       : BOOL := TRUE;
    xChanged         : BOOL;
    uiGood           : UINT;
    tonLoss          : TON;
    tonGrace         : TON;
    rtTimedOut       : R_TRIG;
END_VAR

xPeerRestart   := FALSE;
xDiscontinuity := FALSE;
xChanged       := FALSE;

IF xEnable THEN
    diNew := UINT_TO_DINT(uiCounter);

    IF xFirstScan THEN
        diPrev     := diNew;
        xFirstScan := FALSE;
    ELSIF diNew <> diPrev THEN
        xChanged := TRUE;

        IF diNew = 0 THEN
            // Peer announced a restart: do not trust its state until beats resume
            xPeerRestart := TRUE;
            xAlive       := FALSE;
            uiGood       := 0;
        ELSE
            diDelta := diNew - diPrev;
            IF diDelta < 0 THEN
                diDelta := diDelta + 65535;      // modular forward step, range 1..65535
            END_IF

            IF diDelta <= diMaxStep THEN
                IF uiGood < 65535 THEN
                    uiGood := uiGood + 1;
                END_IF
                IF diDelta > 1 THEN
                    udiMissedBeats := udiMissedBeats + DINT_TO_UDINT(diDelta - 1);
                END_IF
            ELSE
                xDiscontinuity := TRUE;          // resynchronize on the new value
                uiGood         := 0;
            END_IF
        END_IF

        diPrev := diNew;
    END_IF

    tonGrace(IN := TRUE, PT := tStartupGrace);
    tonLoss (IN := NOT xChanged, PT := tTimeout);

    IF uiGood >= uiGoodToRecover THEN
        xAlive    := TRUE;
        xTimedOut := FALSE;
    END_IF

    IF tonLoss.Q AND (tonGrace.Q OR xAlive) THEN
        xAlive    := FALSE;
        xTimedOut := TRUE;
        uiGood    := 0;
    END_IF
ELSE
    xFirstScan := TRUE;
    xAlive     := FALSE;
    xTimedOut  := FALSE;
    uiGood     := 0;
    tonLoss (IN := FALSE, PT := tTimeout);
    tonGrace(IN := FALSE, PT := tStartupGrace);
END_IF

rtTimedOut(CLK := xTimedOut);
IF rtTimedOut.Q THEN
    udiLossEvents := udiLossEvents + 1;
END_IF
```

Output states:

| `xAlive` | `xTimedOut` | Meaning |
| --- | --- | --- |
| TRUE | FALSE | Link healthy |
| FALSE | TRUE | Link lost |
| FALSE | FALSE | Initializing, recovering or peer just restarted |

Notes:

- Using `DINT` arithmetic with explicit modular correction avoids dependence on how a particular platform treats unsigned overflow.
- A very long outage during which the peer kept counting produces a large step. The monitor flags a discontinuity and resynchronizes on the new value, so the link can recover without manual intervention.
- Recovery requires `uiGoodToRecover` consecutive valid forward steps, which provides hysteresis against flapping links.

#### Echo Initiator

```iecst
FUNCTION_BLOCK FB_EchoInitiator
VAR_INPUT
    xEnable      : BOOL := TRUE;
    uiEchoIn     : UINT;                 // value returned by the peer's application logic
    tPeriod      : TIME := T#1s;
    tMaxRtt      : TIME := T#2s;
END_VAR
VAR_OUTPUT
    uiTxOut      : UINT;                 // value sent to the peer
    xLinkOK      : BOOL;
    tLastRtt     : TIME;
    udiTimeouts  : UDINT;
END_VAR
VAR
    tonSend      : TON;
    tonWait      : TON;
    xAwaiting    : BOOL;
END_VAR

tonSend(IN := xEnable AND (NOT xAwaiting), PT := tPeriod);
tonWait(IN := xEnable AND xAwaiting,       PT := tMaxRtt);

IF NOT xEnable THEN
    xAwaiting := FALSE;
    xLinkOK   := FALSE;
ELSIF xAwaiting AND (uiEchoIn = uiTxOut) THEN
    tLastRtt  := tonWait.ET;             // round-trip time, resolution of one scan
    xAwaiting := FALSE;
    xLinkOK   := TRUE;
ELSIF xAwaiting AND tonWait.Q THEN
    xAwaiting   := FALSE;                // give up on this value; the next one is sent after tPeriod
    xLinkOK     := FALSE;
    udiTimeouts := udiTimeouts + 1;
ELSIF (NOT xAwaiting) AND tonSend.Q THEN
    IF uiTxOut >= 65535 THEN
        uiTxOut := 1;
    ELSE
        uiTxOut := uiTxOut + 1;
    END_IF
    xAwaiting := TRUE;
END_IF
```

The peer's main program contains a single line such as `uiEchoOut := uiEchoFromInitiator;`, placed *after* its own input processing so that the echo depends on the peer's logic actually running.

#### Window Watchdog

```iecst
FUNCTION_BLOCK FB_WindowWatchdog
VAR_INPUT
    xEnable      : BOOL := TRUE;
    xKickToggle  : BOOL;                 // toggled once per supervised cycle
    tMin         : TIME := T#80ms;
    tMax         : TIME := T#150ms;
    xReset       : BOOL;
END_VAR
VAR_OUTPUT
    xFault       : BOOL;
    wCode        : WORD;                 // 16#0001 = too early, 16#0002 = late or missing
END_VAR
VAR
    tonWin       : TON;
    xPrev        : BOOL;
    xChange      : BOOL;
    xArmed       : BOOL;
    rtReset      : R_TRIG;
END_VAR

rtReset(CLK := xReset);

xChange := (xKickToggle <> xPrev);
xPrev   := xKickToggle;

IF NOT xEnable THEN
    xArmed := FALSE;
ELSIF xChange THEN
    // tonWin.ET still holds the time since the previous kick (value from the previous call)
    IF xArmed AND (tonWin.ET < tMin) THEN
        xFault := TRUE;
        wCode  := wCode OR 16#0001;
    END_IF
    xArmed := TRUE;                      // the first kick only arms the window
END_IF

tonWin(IN := xEnable AND xArmed AND (NOT xChange), PT := tMax);

IF tonWin.Q THEN
    xFault := TRUE;
    wCode  := wCode OR 16#0002;
END_IF

IF rtReset.Q AND (NOT tonWin.Q) THEN
    xFault := FALSE;
    wCode  := 16#0000;
END_IF
```

The early-kick comparison has a resolution of one scan of the supervising task, so choose `tMin` and `tMax` with that granularity in mind. Timer elapsed-time behavior can differ slightly between platforms.

#### Program-Flow Checkpoints

```iecst
// ---- Logical supervision inside the supervised program ----
uiFlow := 0;

// Section A: input processing
IF uiFlow = 0 THEN uiFlow := 1; ELSE xFlowError := TRUE; END_IF
// ... input handling code ...

// Section B: control logic
IF uiFlow = 1 THEN uiFlow := 2; ELSE xFlowError := TRUE; END_IF
// ... control code ...

// Section C: output processing
IF uiFlow = 2 THEN uiFlow := 3; ELSE xFlowError := TRUE; END_IF
// ... output code ...

// ---- End of cycle: advance the progress signal only if the whole cycle was valid ----
xCycleComplete := (uiFlow = 3) AND (NOT xFlowError);
IF xCycleComplete AND xInputsValid AND xCommsCriticalOK THEN
    xMainToggle := NOT xMainToggle;      // the kick, consumed by an independent supervisor
END_IF
```

A skipped section leaves `uiFlow` below 3. A section executed out of order sets `xFlowError`. The error flag should be latched and cleared only by a controlled reset.

#### External Watchdog Output

An external watchdog relay or monitoring device expects a **toggling signal**. A held level, high or low, must be treated as a failure by the device. The toggle is generated only while the PLC considers itself healthy:

```iecst
FUNCTION_BLOCK FB_WatchdogOutput
VAR_INPUT
    xHealthy     : BOOL;
    tHalfPeriod  : TIME := T#250ms;
END_VAR
VAR_OUTPUT
    xWdOut       : BOOL;
END_VAR
VAR
    tonHalf      : TON;
END_VAR

tonHalf(IN := xHealthy AND (NOT tonHalf.Q), PT := tHalfPeriod);
IF tonHalf.Q THEN
    xWdOut := NOT xWdOut;
END_IF
```

Where the relay offers a healthy-status contact, wire it back to a PLC input and compare it with the expected state. This verifies that the toggle really reached the external device and that the relay itself is not stuck.

#### Example

Two programs run in separate tasks. A fast, high-priority supervisor task supervises the slower main task, monitors a SCADA heartbeat, publishes the PLC's own heartbeat and drives an external watchdog relay.

```iecst
VAR_GLOBAL
    xMainToggle        : BOOL;           // toggled by PRG_Main on each healthy cycle
    xMainHealthy       : BOOL;
    uiScadaHeartbeat   : UINT;           // written by the SCADA application logic
    uiPlcHeartbeat     : UINT;           // read by SCADA
    rSpScada           : REAL;           // setpoint written by SCADA
    rSpFallback        : REAL := 40.0;   // validated local fallback setpoint
    rSpActive          : REAL;
    xRemoteOK          : BOOL;
    xOperatorAck       : BOOL;           // operator acknowledges restored SCADA link
    xAlarmReset        : BOOL;
    xAlarmScadaLoss    : BOOL;
    xAlarmMainStall    : BOOL;
    xSafeStateReq      : BOOL;
END_VAR
```

```iecst
PROGRAM PRG_Main                         // main task, for example 50 ms cycle
VAR
    xFlowError   : BOOL;
    xInputsValid : BOOL := TRUE;
END_VAR

// ... application logic with program-flow checkpoints as shown above ...

IF xRemoteOK THEN
    rSpActive := rSpScada;
ELSE
    rSpActive := rSpFallback;            // autonomous fallback
END_IF

xMainHealthy := (NOT xFlowError) AND xInputsValid;
IF xMainHealthy THEN
    xMainToggle := NOT xMainToggle;
END_IF
```

```iecst
PROGRAM PRG_Supervisor                   // separate high-priority task, for example 20 ms cycle
VAR
    fbMainWd      : FB_SoftWatchdog;
    fbHbTx        : FB_HeartbeatSender;
    fbHbRx        : FB_HeartbeatMonitor;
    fbWdOut       : FB_WatchdogOutput;
    xRemoteAckd   : BOOL;
    xQ_WdRelay AT %QX1.0 : BOOL;
END_VAR

// ---- Supervise the main task ----
fbMainWd(xKickToggle := xMainToggle, tTimeout := T#500ms, tWarnAt := T#300ms,
         xReset := xAlarmReset);
xAlarmMainStall := fbMainWd.xExpired;
xSafeStateReq   := fbMainWd.xExpired;

// ---- Publish own heartbeat only while the main task is healthy ----
fbHbTx(xHealthy := NOT fbMainWd.xExpired, tPeriod := T#1s);
uiPlcHeartbeat := fbHbTx.uiCounter;

// ---- Supervise the SCADA heartbeat ----
fbHbRx(uiCounter := uiScadaHeartbeat, tTimeout := T#3500ms, tStartupGrace := T#15s);
xAlarmScadaLoss := fbHbRx.xTimedOut;

// ---- Remote commands honored only while the link is alive AND the operator has acknowledged ----
IF NOT fbHbRx.xAlive THEN
    xRemoteAckd := FALSE;
ELSIF xOperatorAck THEN
    xRemoteAckd := TRUE;
END_IF
xRemoteOK := fbHbRx.xAlive AND xRemoteAckd;

// ---- External watchdog relay toggles only while the main task is healthy ----
fbWdOut(xHealthy := NOT fbMainWd.xExpired, tHalfPeriod := T#250ms);
xQ_WdRelay := fbWdOut.xWdOut;
```

Design points illustrated:

- The supervisor runs in a different task, so it keeps running when the main task stalls.
- The PLC heartbeat to SCADA freezes when the main task stalls, so SCADA detects the PLC problem within its own timeout.
- A SCADA failure never leaves the process on stale remote setpoints; the fallback takes over.
- Remote control after recovery needs an explicit operator acknowledgment.
- The external relay provides a hardware reaction path that works even if all software supervision fails. A stuck-high or stuck-low output is detected by the relay, because it expects edges.

A CPU hang is not covered by this software supervision, since the supervisor stops with it. That case is handled by the CPU's hardware or scan-cycle watchdog and the external relay.

**Output**

An illustrative event sequence for the example (times are example figures, not measured data):

| Time | Event | Monitor state | System behavior |
| --- | --- | --- | --- |
| 0 s | PLC starts, grace period (15 s) begins | Initializing (`xAlive` = FALSE, `xTimedOut` = FALSE) | Fallback setpoint 40.0 in use, remote disabled |
| 3 s | Third consecutive good SCADA beat seen | Alive | Remote still disabled until acknowledged |
| 6 s | Operator acknowledges | Alive | Setpoint now follows SCADA |
| 59.8 s | Last beat seen, SCADA application then freezes | Alive (timer running) | No change yet |
| 63.3 s | 3.5 s without a counter change | Timed out, loss count = 1 | Alarm, remote disabled, setpoint reverts to fallback |
| 90 s | SCADA restarts and writes counter 0 | Peer-restart pulse, `xAlive` = FALSE | Remote remains disabled |
| 91 s to 93 s | Counter 1, 2, 3 observed | Recovering, then Alive at 93 s | Link restored, remote still awaits acknowledgment |
| 95 s | Operator acknowledges | Alive | Setpoint follows SCADA again |
| 120.0 s | Main task stalls (toggle stops) | Main watchdog running | No visible effect yet |
| 120.3 s | Pre-warning threshold reached | `xWarning` = TRUE | Maintenance alert |
| 120.5 s | Main watchdog expires | `xAlarmMainStall` = TRUE | PLC heartbeat freezes, relay toggle stops, safe-state request set |
| about 121.5 s | External relay's own timeout elapses (example relay setting) | Relay de-energizes | Hardware reaction independent of PLC software |

---

### HMI and Operator Interface

- Show **link status** with quality (alive, recovering, lost) and the age of the last heartbeat, not only a binary flag.
- Display a **live heartbeat indicator** driven by the counter itself, so a frozen display is visible. Drive it from the PLC's counter, not from an HMI-side timer that keeps animating when data stop.
- Show the **active control source** (remote or fallback) and make fallback operation unmistakable.
- Provide an acknowledgment control for restored links and a reset for latched watchdog faults.
- Use specific alarm text such as "SCADA heartbeat lost: remote setpoints disabled, fallback active" instead of a generic "communication fault".
- Log trips, recoveries, restarts and acknowledgments with timestamps.

---

### Commissioning and Testing

Watchdog logic is only proven by deliberately causing the failures it is meant to catch. Use a test environment or safe machine state.

| Test | Method | Expected result |
| --- | --- | --- |
| Heartbeat stop | Stop the peer's counter or disable its sender | Timeout after the configured time, alarm, fallback active |
| Frozen counter, link alive | Hold the counter constant while communications continue | Timeout (not "healthy") |
| Stuck kick signal | Force the toggle bit TRUE or FALSE | Watchdog expires |
| Cable removal | Disconnect the network cable | Timeout and link-loss alarm, device-side timeout also acts |
| Peer restart | Restart the peer application | Restart pulse, link not trusted until good beats resume |
| Counter wrap | Preset the counter near its maximum | No false discontinuity or loss at wrap |
| Large jump | Advance the counter well beyond the maximum step | Discontinuity flagged, resynchronization, no false loss |
| Scan-time overrun | Add a deliberate, bounded delay in a test build | Warning at the pre-warn level, trip at the limit |
| Task starvation | Delay or suspend one task in a test build | Per-task supervision trips while the CPU watchdog may not |
| Early kick | Kick faster than the window minimum | Window fault (too early) |
| Skipped section | Bypass one checkpoint in a test build | Program-flow fault, no kick |
| Echo path | Disable the peer's echo logic only | Echo timeout even though the link is up |
| Startup | Cycle power on one or both sides | No false trips during the grace period, correct alarms afterward |
| Recovery hysteresis | Restore the link with intermittent beats | No premature ALIVE, requires the configured consecutive beats |
| Output behavior on STOP | Put the CPU into STOP | Outputs follow the configured substitute or hold behavior |
| External relay | Stop the toggle, then hold the output high, then low | Relay trips in every case |
| Relay feedback | Break the feedback wire | Feedback mismatch alarm |
| Operator acknowledgment | Restore the link without acknowledging | Remote commands remain disabled |
| Online change | Perform an online edit under load | No unintended watchdog trip, or trip occurs only as designed |

Measure actual detection times against the calculated $T_{detect,max}$ and document each timeout with its rationale. Retest after any change to scan time, tasks, network topology, firmware or peer software.

---

### Safety Considerations

- A standard-PLC watchdog or heartbeat is **not** a certified safety function. Safety functions require safety-rated hardware, logic and a documented safety analysis.
- Safety CPUs contain independent hardware watchdogs and monitored cycle times, configured through the safety engineering tool. Use those instead of reimplementing them in standard logic.
- Safety communication protocols use a "black channel" approach, in which the safety layer does not trust the underlying transport. Typical measures include sequence numbers, a time expectation (communication watchdog), connection authentication, data integrity checks and echo or loop-back mechanisms (see IEC 61784-3 for the families defined there; verify against the edition in use).
- Functional-safety standards describe watchdog techniques as diagnostic measures for processing units: a watchdog on a separate time base, with and without a time window, and logical monitoring of program sequence, with a combination of temporal and logical monitoring rated for higher diagnostic coverage. Treat the stated coverage levels as standard-dependent and verify the clause and edition (IEC 61508 and related parts).
- **Diagnostic coverage** (the fraction of dangerous failures detected by diagnostics) from any claimed watchdog measure requires analysis and validation. It cannot be assumed from generic standard-PLC code.
- Where a hazard can develop faster than $T_{detect,max} + T_{react}$, software supervision alone is insufficient; use faster dedicated sensing or a hardware protective layer.

---

### Vendor Implementation Notes

The following is general orientation only. Verify names, defaults, behavior and available instructions in the documentation for the specific hardware and firmware revision.

- **Siemens (TIA Portal, S7-1200/1500):** A configurable maximum cycle time is monitored, and exceeding it can call a time-error organization block, with the CPU stopping if the condition persists or no handler is present. A cycle-time restart instruction exists for long-running operations. Distributed I/O and PROFINET devices report station failure and rack failure events that can be handled in diagnostic organization blocks, and PROFINET devices carry configurable update and watchdog (accepted-update-cycle) settings.
- **Rockwell Automation (Studio 5000):** Each task has a watchdog time, and expiry raises a major fault, with the controller's fault handler deciding the reaction. I/O connections use a requested packet interval with a timeout multiplier, and connection and module fault status are exposed in module tags. Task execution times can be read for scan-time monitoring.
- **CODESYS-based controllers:** The task configuration provides a watchdog with a time and a sensitivity (number of tolerated violations), and exceptions can be handled through the runtime's fault mechanisms. Behavior of timers and enumerations is runtime-specific.
- **Beckhoff (TwinCAT, EtherCAT):** TwinCAT reports cycle-time exceedance per task, and EtherCAT supervises the working counter and applies a process-data watchdog in each slave, which moves outputs to a safe state when expired.
- **Drives and remote devices:** Most provide a communication-loss timeout parameter and a selectable stop reaction. Configure these on the device in addition to PLC-side logic.
- **Safety controllers:** Use the certified watchdog, cycle-time and communication-monitoring settings of the safety system, with safety-rated external device monitoring where relays are used.

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Kicking the watchdog from a timer or background task that runs regardless of the supervised function.
- Kicking from several places or inside loops, so a hung branch still kicks.
- Using a **level** kick, so a forced or stuck TRUE bit silences the watchdog.
- Heartbeat generated by a **gateway or driver** on behalf of a dead application.
- Heartbeat and payload in **separate telegrams**, so live heartbeat accompanies stale data.
- Heartbeat period shorter than the receiver's sampling interval, causing aliasing.
- Timeouts set from nominal times without worst-case margin, or set so long that the hazard develops first.
- Disabling the watchdog during debugging and forgetting to restore it.
- "Hold last value" as the reaction on outputs where that is the unsafe choice.
- Auto-recovery after a single good beat, causing flapping and repeated re-engagement.
- Ignoring **peer restarts**, so a restarted peer with lost state is treated as healthy.
- Mutual supervision that triggers restart storms.
- Missing **startup grace**, causing false trips at every boot, or a grace period that is never re-armed after reconfiguration.
- Supervision timers shorter than the legitimate period of the task they supervise.
- Assuming protocol keep-alives (often long, generic) are sufficient for control timing.
- Using wall-clock timestamps for supervision when clocks are unsynchronized or can be adjusted.
- Unbounded loops or heavy string/array processing that push scan time toward the watchdog limit.
- Treating heartbeat as authentication.
- Using standard logic where certified safety supervision is required.

**Best practices**

- Layer supervision: hardware watchdog, scan-cycle watchdog, per-task alive checks, program-flow checks, communication heartbeats and an external relay where the hazard justifies it.
- Prefer **rolling counters** with a reserved restart value and explicit modular arithmetic.
- Let the supervised function produce the heartbeat or kick **only when healthy**, and keep the supervisor on a different task or device.
- Put the heartbeat in the **same telegram** as the data it vouches for, updated last.
- Derive timeouts from measured worst-case timing and the process safety time, and document them with their rationale.
- Configure device-side communication-loss reactions in addition to PLC-side logic.
- Choose reactions from the hazard analysis, set output behavior on STOP deliberately, and use fallback setpoints instead of held ones for remote commands.
- Use **hysteresis, re-synchronization and operator acknowledgment** on recovery.
- Persist trip counts and cause codes in retentive memory.
- Expose heartbeat age, link state and scan-time statistics for diagnostics.
- Test every detection path with injected failures and retest after changes.

---

### Conclusion

**Conclusion**

Watchdog and heartbeat logic turns silent failures (a hung CPU, a stalled task, a frozen peer, a broken link, a gateway serving stale data) into detected, annunciated and handled faults. Reliable implementations kick only on genuine, event-based progress, supervise from an independent task or device, combine timing with program-flow checks, and layer software supervision with hardware and external watchdogs. Heartbeats work best as rolling counters carried in the same telegram as their data, with restart and discontinuity detection, echo verification where both directions matter, and recovery hysteresis. Timeouts must be derived from measured worst-case behavior and the process safety time, and reactions must come from the hazard analysis, favoring fail-safe behavior and validated fallbacks over held values. Where failure could cause serious harm, supervision must be implemented with certified safety components and analyzed against the relevant functional-safety standards.

**Related Topics**

- Scan-cycle monitoring and time-error handling
- Communication loss handling and fieldbus diagnostics
- Fail-safe design and safe-state definition
- Alarm management and first-out annunciation
- Input plausibility and sensor validation
- Actuator feedback monitoring
- Redundant PLC architectures and split-brain prevention
- Safety communication protocols and black-channel principles
- Drive communication-loss parameters and stop categories
- Multitasking, task priorities and real-time scheduling in PLCs
- Retentive diagnostic data and post-mortem analysis
- Industrial network security for control systems
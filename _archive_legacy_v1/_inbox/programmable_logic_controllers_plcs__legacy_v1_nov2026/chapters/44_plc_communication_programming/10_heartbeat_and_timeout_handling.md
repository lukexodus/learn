## Heartbeat and Timeout Handling

### Overview

A **heartbeat** is a periodic, observable signal that one device or program sends to prove it is still running and communicating. A **timeout** is the supervising side's decision that the signal has been missing too long. **Timeout handling** is the logic that detects the loss, classifies it, drives outputs to a defined state, and manages recovery.

PLC communication links fail in ways that a connected link status alone does not reveal:

- A cable is pulled, or a switch port fails. TCP may not report this for minutes.
- The remote PLC is switched to STOP or faulted, but its network stack still answers.
- The remote communication task runs while the application logic has hung or stalled.
- A gateway or protocol converter keeps serving stale values from its cache.
- A network storm or congestion delays traffic beyond what the process tolerates.

Without a heartbeat, the receiver continues to treat stale data as live. For example, a conveyor keeps running on an old speed setpoint, or a valve holds its last commanded position.

**Key Points**

- A heartbeat proves **liveness**, not **correctness**. Data validity still needs its own checks.
- The receiver must detect a **change**, not a particular value. A frozen counter, even at a "good" value, means failure.
- Timeout values come from a calculation that includes the heartbeat period, tolerated misses, network latency, and scan times, not from guesswork.
- Every timeout needs a defined **reaction** (safe state), a **latched fault** with diagnostics, and a **recovery policy**.
- Plain heartbeats are not a certified safety function. Safety-rated links use certified safety protocols with their own sequence numbers, CRCs, and watchdogs.

### Architecture

```mermaid
sequenceDiagram
    participant A as PLC A (Producer and Supervisor)
    participant B as PLC B (Producer and Supervisor)
    A->>B: Heartbeat counter = 41
    B->>A: Heartbeat counter = 87, Echo = 41
    A->>B: Heartbeat counter = 42, Echo = 87
    B->>A: Heartbeat counter = 88, Echo = 42
    Note over A,B: Each side restarts its watchdog timer on every change of the received counter
    Note over B: PLC B stops or the link fails
    A->>B: Heartbeat counter = 43, Echo = 88
    Note over A: No change in received counter. Watchdog elapsed time grows
    Note over A: Elapsed time reaches tTimeout. Fault latched and outputs forced to safe state
```

### Heartbeat Patterns

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Toggle bit** | A BOOL flips state every period | Simple, tiny payload | A bit that sticks at a constant value is detected as failure, but toggling at the same rate as the scan can alias |
| **Incrementing counter** | A 16- or 32-bit integer increments every period | Shows missed updates and rate, simple to diagnose | Must handle rollover |
| **Timestamp** | Producer writes its clock value | Allows latency estimates | Needs time synchronization, and clocks may drift |
| **Echo / acknowledge** | Receiver returns the last received counter | Proves the full round trip and measures round-trip time | Needs a bidirectional channel |
| **Challenge-response** | Producer sends a token, consumer returns a function of it | Detects stale caches and replayed data | More logic, and the function must be agreed on |
| **Heartbeat with status word** | Counter plus a health or mode word | Receiver learns the remote state (RUN, fault, maintenance) | Larger payload |

### Where the Heartbeat Is Generated

Generate the heartbeat **inside the same task and logic path that performs the control function**, not in a background communication thread. If the heartbeat comes from a thread that keeps running while the application is stuck, the receiver sees "alive" while the process is not under control.

For stronger assurance, increment the counter only after the producer passes self-checks, for example scan-time watchdog OK, no critical fault, and input data fresh.

### Timeout Calculation

The timeout must exceed the longest normal gap between heartbeat updates, and must be short enough for the process to react safely.

$$T_{timeout} = N_{miss} \cdot T_{hb} + T_{jitter}$$



$$T_{jitter} = T_{net,max} + T_{scan,remote} + T_{scan,local}$$

where:

- $T_{hb}$ is the heartbeat update period.
- $N_{miss}$ is the number of consecutive heartbeats that may be lost before declaring failure.
- $T_{jitter}$ is the worst-case variation in arrival time.
- $T_{net,max}$ is the worst-case network latency.
- $T_{scan,remote}$ and $T_{scan,local}$ are the scan times of the two PLCs.

The total reaction chain must fit inside the process tolerance:

$$T_{timeout} + T_{scan,local} + T_{reaction} \le T_{safe}$$

where $T_{reaction}$ is the time for outputs and actuators to reach the safe state, and $T_{safe}$ is the maximum time the process can tolerate acting on stale data.

If heartbeat losses are independent with probability $p$ per heartbeat, the chance of a false trip from $N_{miss}$ consecutive losses is approximately:

$$P_{false} \approx p^{N_{miss}}$$

[Inference] Real network losses are often bursty rather than independent, so this figure is optimistic. Validate it by measurement.

**Example**

Given:

- $T_{hb} = 500\ \text{ms}$
- $N_{miss} = 3$
- $T_{net,max} = 100\ \text{ms}$
- $T_{scan,remote} = 50\ \text{ms}$
- $T_{scan,local} = 20\ \text{ms}$

$$T_{jitter} = 100 + 50 + 20 = 170\ \text{ms}$$



$$T_{timeout} = 3 \cdot 500 + 170 = 1670\ \text{ms}$$

Round up to `T#2S`. The worst-case detection time is about $2000 + 20 = 2020\ \text{ms}$. If the process tolerates 3 s of stale data and the actuators need 500 ms to reach the safe state, the design meets the budget: $2020 + 500 = 2520 \le 3000\ \text{ms}$.

### Timing Behavior

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 305" font-family="sans-serif" font-size="12">
<title>Heartbeat Watchdog Timing (svg_diagram)</title>
<text x="40" y="22" font-size="15" font-weight="bold" fill="currentColor">Heartbeat Watchdog Timing (svg_diagram)</text>

<text x="40" y="48" fill="currentColor">Remote counter updates</text>

<g stroke="currentColor" stroke-width="2">

<line x1="60" y1="58" x2="60" y2="88" />

<line x1="140" y1="58" x2="140" y2="88" />

<line x1="220" y1="58" x2="220" y2="88" />

<line x1="300" y1="58" x2="300" y2="88" />

<line x1="380" y1="58" x2="380" y2="88" />

<line x1="680" y1="58" x2="680" y2="88" />

</g>

<g stroke="`#d9534f`" stroke-width="2" stroke-dasharray="4 3">

<line x1="460" y1="58" x2="460" y2="88" />

<line x1="540" y1="58" x2="540" y2="88" />

</g>

<text x="460" y="103" fill="`#d9534f`" text-anchor="middle">lost</text>

<text x="540" y="103" fill="`#d9534f`" text-anchor="middle">lost</text>

<text x="40" y="122" fill="currentColor">Watchdog elapsed time (TON.ET)</text>

<line x1="40" y1="140" x2="720" y2="140" stroke="`#d9534f`" stroke-width="1.5" stroke-dasharray="6 4" />

<text x="724" y="144" fill="`#d9534f`" font-size="11">tTimeout</text>

<path d="M60,200 L140,180 L140,200 L220,180 L220,200 L300,180 L300,200 L380,180 L380,200 L620,140 L680,140 L680,200 L720,190" fill="none" stroke="currentColor" stroke-width="2" />

<text x="40" y="222" fill="currentColor">bAlive</text>

<path d="M40,235 L620,235 L620,258 L680,258 L680,235 L720,235" fill="none" stroke="currentColor" stroke-width="2" />

<rect x="620" y="228" width="60" height="36" fill="`#d9534f`" fill-opacity="0.15" stroke="none" />

<line x1="40" y1="275" x2="720" y2="275" stroke="currentColor" stroke-width="1" />
<text x="380" y="292" text-anchor="middle" fill="currentColor">last heartbeat</text>
<text x="620" y="292" text-anchor="middle" fill="#d9534f">timeout, fault latched</text>
<text x="690" y="292" text-anchor="middle" fill="currentColor">resumes</text>
</svg>

### Implementation: Heartbeat Generator (Structured Text)

This function block increments a counter at a fixed period. The counter wraps explicitly and skips 0, so a value of 0 can mean "never initialized."

```pascal
FUNCTION_BLOCK FB_HeartbeatGenerator
VAR_INPUT
    bEnable : BOOL := TRUE;
    tPeriod : TIME := T#500MS;
END_VAR
VAR_OUTPUT
    uiCounter : UINT := 1;
    bToggle   : BOOL;
END_VAR
VAR
    tonPeriod : TON;
END_VAR

// Self-retriggering period timer: Q is TRUE for one scan, then the timer restarts
tonPeriod(IN := bEnable AND NOT tonPeriod.Q, PT := tPeriod);

IF tonPeriod.Q THEN
    IF uiCounter = 65535 THEN
        uiCounter := 1;              // wrap, skipping 0
    ELSE
        uiCounter := uiCounter + 1;
    END_IF
    bToggle := NOT bToggle;
END_IF
```

Because the timer restarts one scan after Q, the effective period is slightly longer than `tPeriod` (about `tPeriod` plus one or two scan times). The exact behavior varies by runtime.

### Implementation: Heartbeat Monitor (Structured Text)

The monitor restarts its watchdog every time the received value **changes**. It also measures the gap between changes for diagnostics.

```pascal
FUNCTION_BLOCK FB_HeartbeatMonitor
VAR_INPUT
    bEnable       : BOOL := TRUE;
    uiRemoteValue : UINT;                 // Counter received from the remote device
    tTimeout      : TIME := T#2S;
    bReset        : BOOL;                 // Clears the latched fault
END_VAR
VAR_OUTPUT
    bAlive          : BOOL;               // TRUE while heartbeat is healthy and monitor is enabled
    bNewValue       : BOOL;               // One-scan pulse when a change was detected
    bTimeoutLatched : BOOL;
    udiTimeoutCount : UDINT;
    tLastGap        : TIME;               // Most recent gap between changes
    tMaxGap         : TIME;               // Longest observed gap
END_VAR
VAR
    uiLastValue : UINT;
    tonWatchdog : TON;
    rtTimeout   : R_TRIG;
    bFirstScan  : BOOL := TRUE;
END_VAR

IF bFirstScan THEN
    uiLastValue := uiRemoteValue;         // Avoid a false "change" on the first scan
    bFirstScan  := FALSE;
END_IF

bNewValue := (uiRemoteValue <> uiLastValue);

IF bNewValue THEN
    tLastGap := tonWatchdog.ET;           // Elapsed time from the previous scan, before the reset below
    IF tLastGap > tMaxGap THEN
        tMaxGap := tLastGap;
    END_IF
    uiLastValue := uiRemoteValue;
END_IF

// Timer runs while no change is seen. A change drops IN and resets the elapsed time.
tonWatchdog(IN := bEnable AND NOT bNewValue, PT := tTimeout);

rtTimeout(CLK := tonWatchdog.Q);
IF rtTimeout.Q THEN
    bTimeoutLatched := TRUE;
    udiTimeoutCount := udiTimeoutCount + 1;
END_IF

bAlive := bEnable AND NOT tonWatchdog.Q;

IF bReset AND bAlive THEN
    bTimeoutLatched := FALSE;
END_IF
```

Behavioral notes:

- The monitor compares for inequality, so counter rollover, toggle bits, and wrapped values all work without special cases.
- `bAlive` returns TRUE after a single new value. Where flapping links are a concern, add a recovery hold, as in the supervisor below.
- The monitor must be called every scan. If it is placed in a conditionally executed program, its timer will not run correctly.

### Alternative: Missed-Heartbeat Counter

This variant samples the received value once per heartbeat period and counts consecutive samples with no change. It expresses the tolerance directly as "N missed heartbeats."

```pascal
FUNCTION_BLOCK FB_MissCounter
VAR_INPUT
    uiRemoteValue : UINT;
    tSample       : TIME := T#600MS;      // Slightly longer than the heartbeat period
    uiMissLimit   : UINT := 3;
END_VAR
VAR_OUTPUT
    uiMissed : UINT;
    bFault   : BOOL;
END_VAR
VAR
    tonSample    : TON;
    uiPrevSample : UINT;
END_VAR

tonSample(IN := NOT tonSample.Q, PT := tSample);

IF tonSample.Q THEN
    IF uiRemoteValue <> uiPrevSample THEN
        uiMissed := 0;
    ELSIF uiMissed < 65535 THEN
        uiMissed := uiMissed + 1;         // Saturate instead of wrapping
    END_IF
    uiPrevSample := uiRemoteValue;
END_IF

bFault := (uiMissed >= uiMissLimit);
```

Choose `tSample` slightly longer than $T_{hb}$ plus typical jitter. If it is shorter, normal jitter produces false misses.

### Implementation: Echo Round-Trip Check

The producer sends a token and expects it returned by the consumer. This proves the data path in both directions and measures latency.

```pascal
// Producer side: send a new token every period and wait for the echo
IF bSendTick THEN
    uiSentToken := uiSentToken + 1;
    uiTxToken   := uiSentToken;
    tonRtt(IN := FALSE);                  // Reset the round-trip timer
END_IF
tonRtt(IN := (uiRxEcho <> uiSentToken), PT := T#2S);

IF uiRxEcho = uiSentToken THEN
    tRoundTrip := tonRtt.ET;              // Measured round-trip time
    bEchoOk    := TRUE;
ELSIF tonRtt.Q THEN
    bEchoOk    := FALSE;                  // Echo did not arrive in time
END_IF
```

For challenge-response, the consumer returns a function of the token, for example `uiRxEcho := uiTxToken XOR 16#A5A5`, and the producer verifies that function. This detects stale or cached values that a simple echo might hide.

### Implementation: Communication Supervisor State Machine

A supervisor combines an early-warning monitor, a hard-timeout monitor, startup handling, and a recovery hold.

```mermaid
stateDiagram-v2
    [*] --> INIT
    INIT --> CONNECTING
    CONNECTING --> HEALTHY : first heartbeat change seen
    CONNECTING --> FAULT : startup timeout expired
    HEALTHY --> DEGRADED : gap exceeds warning time
    DEGRADED --> HEALTHY : heartbeat resumes
    HEALTHY --> FAULT : gap exceeds timeout
    DEGRADED --> FAULT : gap exceeds timeout
    FAULT --> RECOVERING : heartbeat resumes and recovery permitted
    RECOVERING --> HEALTHY : stable for recovery hold time
    RECOVERING --> FAULT : heartbeat lost again
```

```pascal
TYPE E_CommState :
(
    CS_INIT := 0,
    CS_CONNECTING,
    CS_HEALTHY,
    CS_DEGRADED,
    CS_FAULT,
    CS_RECOVERING
);
END_TYPE

FUNCTION_BLOCK FB_CommSupervisor
VAR_INPUT
    uiRemoteHeartbeat : UINT;
    bAutoRecover      : BOOL := TRUE;     // FALSE requires an operator acknowledge
    bAck              : BOOL;
END_VAR
VAR_OUTPUT
    eState     : E_CommState := CS_INIT;
    bCommOk    : BOOL;                    // TRUE when remote data may be trusted
    bSafeState : BOOL := TRUE;            // TRUE when outputs must be in the safe state
END_VAR
VAR
    fbFault    : FB_HeartbeatMonitor;     // Hard timeout
    fbWarn     : FB_HeartbeatMonitor;     // Early warning
    tonStable  : TON;
    tonStartup : TON;
END_VAR

fbFault(uiRemoteValue := uiRemoteHeartbeat, tTimeout := T#2S);
fbWarn (uiRemoteValue := uiRemoteHeartbeat, tTimeout := T#1S);

tonStable (IN := (eState = CS_RECOVERING) AND fbFault.bAlive, PT := T#5S);
tonStartup(IN := (eState = CS_CONNECTING), PT := T#10S);

CASE eState OF
    CS_INIT:
        eState := CS_CONNECTING;

    CS_CONNECTING:
        IF fbFault.bNewValue THEN
            eState := CS_HEALTHY;
        ELSIF tonStartup.Q THEN
            eState := CS_FAULT;
        END_IF

    CS_HEALTHY:
        IF NOT fbFault.bAlive THEN
            eState := CS_FAULT;
        ELSIF NOT fbWarn.bAlive THEN
            eState := CS_DEGRADED;
        END_IF

    CS_DEGRADED:
        IF NOT fbFault.bAlive THEN
            eState := CS_FAULT;
        ELSIF fbWarn.bAlive THEN
            eState := CS_HEALTHY;
        END_IF

    CS_FAULT:
        IF fbFault.bAlive AND (bAutoRecover OR bAck) THEN
            eState := CS_RECOVERING;
        END_IF

    CS_RECOVERING:
        IF NOT fbFault.bAlive THEN
            eState := CS_FAULT;
        ELSIF tonStable.Q THEN
            eState := CS_HEALTHY;
        END_IF
END_CASE

bCommOk    := (eState = CS_HEALTHY) OR (eState = CS_DEGRADED);
bSafeState := NOT bCommOk;
```

### Applying the Safe State

Use the supervisor outputs to override remote-driven commands. Do not rely on the remote data once `bSafeState` is TRUE.

```pascal
fbSupervisor(uiRemoteHeartbeat := Rx_Heartbeat, bAck := HMI_AckComm);

IF fbSupervisor.bSafeState THEN
    rSpeedSetpoint := rSafeSpeed;         // For example, a ramp to zero or a fixed fallback value
    bPumpRun       := FALSE;
    bValveOpenCmd  := FALSE;
ELSE
    rSpeedSetpoint := Rx_SpeedSetpoint;
    bPumpRun       := Rx_PumpRunCmd;
    bValveOpenCmd  := Rx_ValveOpenCmd;
END_IF

// Alarm and diagnostics
bAlarm_CommLoss    := fbSupervisor.eState = CS_FAULT;
bWarning_CommSlow  := fbSupervisor.eState = CS_DEGRADED;
```

### Choosing the Fail-Safe Reaction

| Strategy | Behavior on timeout | Typical use | Risk |
| --- | --- | --- | --- |
| **De-energize / stop** | Outputs go to OFF or zero | Motors, heaters, pumps | Process interruption |
| **Hold last value** | Outputs keep the last valid command | Slow processes where an abrupt change is worse | The process drifts on stale commands, so use a time limit |
| **Fallback value** | Outputs go to a predefined safe value | Valves that must fail open or closed | Value must be chosen with process engineering |
| **Ramp to safe** | Gradual transition to the safe value | Drives, pressure, temperature | Slower reaction, and the ramp time counts in the timing budget |
| **Local autonomous mode** | The PLC continues with local control logic | Distributed plants with local autonomy | Requires validated local logic and operator visibility |
| **Controlled shutdown sequence** | Runs a defined stop routine | Batch processes, multi-stage machines | More complex, and needs its own verification |

Design rules for the reaction:

- Define the reaction for **every** controlled output, not only the obvious ones.
- Decide the fallback together with process or safety engineering, not in the PLC program alone.
- Keep the state decision in one place (the supervisor) so that logic elsewhere cannot bypass it.
- Latch the fault and require deliberate acknowledgement when automatic restart could endanger people or equipment.

### Protocol-Specific Supervision

Heartbeat mechanisms depend on the protocol and platform. Details below are typical and should be confirmed against the specific product documentation and firmware version.

| Protocol / Mechanism | Built-in supervision | Practical guidance |
| --- | --- | --- |
| **Modbus TCP** | None at the application level | Add a holding-register or input-register heartbeat counter. Set client request timeouts and detect repeated failures. |
| **EtherNet/IP (CIP implicit I/O)** | Connection timeout derived from the Requested Packet Interval (RPI) times a connection timeout multiplier (encoded values give ×4 up to ×512) | Choose RPI for the process, and keep the multiplier low enough for acceptable detection time. |
| **PROFINET IO** | IO device watchdog based on the cycle time and a watchdog (data hold) factor | Set the factor so detection fits the process budget. The IO controller and device each supervise the cycle. |
| **OPC UA** | Subscription keep-alive messages and lifetime count, plus session timeouts | The lifetime count must be at least three times the max keep-alive count per the specification. Monitor subscription status in the client. |
| **MQTT** | Keep Alive interval with broker disconnect at about 1.5 times that interval, plus Last Will and Testament (LWT) | Publish a retained "online" state and use LWT to publish "offline" on unexpected disconnect. |
| **Raw TCP** | TCP keepalive is optional and OS-level | Typical OS defaults, such as 7200 s on Linux, are far too slow for control. Add an application-level heartbeat. |
| **Vendor messaging blocks** (for example message or send/receive instructions) | Per-instruction timeout and error or done bits | Use the block's timeout and status outputs, and still add an application heartbeat for logic-level liveness. |

For safety-rated communication, use the certified safety protocol of the platform, for example a PROFIsafe or CIP Safety implementation. Do not build safety functions from a plain heartbeat.

### Ladder Logic Equivalent

The monitor translates to a few rungs. Names are illustrative.

```plaintext
Rung 1: Detect change
    [ Rx_Heartbeat <> Last_Heartbeat ] ----------------( Hb_Changed )

Rung 2: Save last value
    [ Hb_Changed ] ---------------------------[ MOVE Rx_Heartbeat -> Last_Heartbeat ]

Rung 3: Watchdog timer (on-delay), runs while no change is detected
    [ Monitor_Enable ]--[/ Hb_Changed ]---------[ TON  Wd_Timer  PT=T#2S ]

Rung 4: Latch the fault
    [ Wd_Timer.Q ] -----------------------------( S  Comm_Fault )

Rung 5: Reset the fault only when the heartbeat is alive again
    [ Ack_Pushbutton ]--[/ Wd_Timer.Q ]---------( R  Comm_Fault )

Rung 6: Force outputs to the safe state
    [ Comm_Fault ] -----------------------------[ MOVE Safe_Value -> Output_Command ]
```

### Diagnostics and Observability

Expose the following to the HMI, historian, or alarm system:

- The current supervisor state (`CS_HEALTHY`, `CS_DEGRADED`, `CS_FAULT`, and so on).
- The timeout count (`udiTimeoutCount`) and the timestamp of the last timeout.
- The last and maximum gaps between heartbeats (`tLastGap`, `tMaxGap`).
- The round-trip time from echo checks.
- The remote device's status word, if the heartbeat carries one.

A rising `tMaxGap` with no timeouts is an early warning of network congestion or scan time growth. Trend it so that problems are corrected before they become faults.

### Common Pitfalls

1. **Heartbeat from a task that survives the failure.** A counter driven by a free-running background task reports "alive" while the control logic is stalled. Increment it from the control task.
2. **Checking the value instead of the change.** A receiver that only tests `counter > 0` or `toggle = TRUE` accepts a frozen producer.
3. **Timeout shorter than worst-case jitter.** The system trips under load. Measure real jitter during commissioning.
4. **Timeout longer than the process tolerance.** The system is "stable" but unsafe. Check the full budget.
5. **Ignoring scan time.** A heartbeat sampled at a long scan interval aliases or produces false misses.
6. **Counter rollover bugs.** Using `>` comparisons or subtracting values breaks at the wrap point. Compare for inequality or use modular arithmetic.
7. **First-scan false triggers.** Initialize the last-value register from the first received value, as in the monitor above.
8. **Flapping recovery.** An unstable link toggles the system between fault and healthy. Use a recovery hold time and optionally an operator acknowledge.
9. **Unsupervised stale cache.** A gateway may keep returning the last value with a healthy connection. Check that the heartbeat changes, not only that reads succeed.
10. **No reaction defined for some outputs.** Only the obvious outputs get safe values and the rest keep running on stale data.
11. **Monitor placed in conditionally executed code.** Timers freeze when not called, so the monitor can never time out. Call it every scan.
12. **Single timeout value for all conditions.** Startup, normal run, and recovery often need different limits.

### Commissioning and Test Checklist

- Pull the network cable from the producer and from the consumer. Measure the time to fault.
- Put the remote PLC in STOP mode. Confirm the heartbeat stops and the fault is raised.
- Freeze the remote program with a breakpoint or by disabling the heartbeat rung. Confirm detection.
- Power-cycle the remote device. Confirm the startup path (`CS_CONNECTING`) behaves correctly.
- Add artificial network load or delay. Confirm no false trips at normal worst-case jitter.
- Confirm every output reaches its defined safe state, and record how long it takes.
- Verify recovery: automatic recovery after the hold time, or manual acknowledge when required.
- Confirm alarms, counters, and timestamps appear in the HMI and logs.
- Record the measured detection time and compare it with the calculated budget.

[Inference] Measured detection time typically exceeds the formula result by up to one scan of the local PLC. Verify this on the actual hardware.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Generation | Produce the heartbeat in the control task and only when self-checks pass |
| Detection | Watch for value change, not a specific value |
| Timeout sizing | Calculate from period, tolerated misses, jitter, and scan times, then verify by measurement |
| Reaction | Define a safe state for every output, agreed with process or safety engineering |
| Fault handling | Latch the fault, count occurrences, and record timestamps |
| Recovery | Require a stable hold time, with operator acknowledge where hazards exist |
| Layers | Combine protocol-level supervision with an application-level heartbeat |
| Safety | Use certified safety protocols for safety functions, not a plain heartbeat |
| Diagnostics | Trend the maximum gap and round-trip time |
| Testing | Test cable pull, remote STOP, remote freeze, load, and restart before go-live |

**Conclusion**

Heartbeat and timeout handling turns an unreliable assumption, that the link is fine because nothing has complained, into a measured, time-bounded guarantee. A well-designed implementation has a heartbeat that reflects real control activity, a timeout calculated from the process budget, a supervisor that classifies the link state, defined safe reactions for every output, and a controlled recovery path. Behavior varies across PLC platforms, runtimes, and firmware versions, so verify timer semantics and protocol supervision settings against the vendor documentation and test the result on the real system.

**Related Topics**

- Watchdog timers and scan-cycle supervision (PLC watchdog, task watchdog)
- Fail-safe output design and safe-state definition
- Modbus TCP connection management and request timeouts
- EtherNet/IP connection timeout multiplier and RPI tuning
- PROFINET IO watchdog factor and cycle time configuration
- OPC UA subscriptions, keep-alive, and session management
- MQTT keep alive and Last Will and Testament for device status
- Redundancy and bumpless failover between PLCs
- Network diagnostics, latency, and jitter measurement
- Functional safety communication protocols (PROFIsafe, CIP Safety)
- Alarm management and HMI presentation of communication faults
- Reconnection strategies and exponential backoff
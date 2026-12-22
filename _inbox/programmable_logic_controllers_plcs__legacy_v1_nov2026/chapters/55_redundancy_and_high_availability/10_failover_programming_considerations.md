## Failover Programming Considerations


### Overview

When a redundant PLC pair fails over, the platform moves control from the failed controller to its partner. Whether the process then continues smoothly depends largely on the user program. Redundancy hardware keeps the backup powered and informed, but it cannot know which variables are safe to resume, which one-shot edges were in flight, which commands were half-executed, or which outputs must not move. Those decisions are made by the programmer.

Failover programming is the set of design rules, data structures, and logic patterns that make an application behave correctly through a role change. The goals are:

- **State continuity**: sequences, setpoints, accumulators, and modes resume from the correct values.
- **Output continuity**: outputs do not step, glitch, or reverse during takeover (bumpless transfer).
- **Event integrity**: edges, commands, and messages are neither lost nor executed twice.
- **Controlled recovery**: the new primary verifies its inputs and connections before acting on them.
- **Visibility**: operators and maintenance staff are told that a failover happened and whether redundancy has been restored.

**Terminology refresher**

- **Failover / switchover**: the role change in which the backup controller becomes the controlling (primary) unit, automatically after a fault (failover) or on command (switchover).
- **Hot standby**: the backup is powered, running, and kept synchronized with the primary, so takeover takes milliseconds to a few scans.
- **Synchronized data**: the variables that the platform copies from primary to backup (or computes identically on both). Anything outside this set is lost or reinitialized at failover.
- **Bumpless transfer**: a role change with no observable disturbance on outputs or the process.
- **Idempotent**: an operation that has the same effect whether it is executed once or several times.
- **First scan after takeover**: the first program execution on the new primary. Platforms expose it through a role-change event, an organization block, a status bit, or a redundancy object attribute.
- **Split brain**: both controllers believe they are primary and drive outputs at the same time.
- **I/O watchdog**: a timer in a remote I/O device that drives outputs to a fail-safe or hold state if no controller updates them within a set time.

> Redundancy mechanisms, synchronization points, state names, and diagnostics differ by vendor, product family, and firmware version. Treat all timing figures and platform behaviors here as illustrative, and verify against the manual for your exact controller and firmware.

### Failover From the Programmer's Viewpoint

#### What the Platform Does and What the Program Must Do

| Responsibility | Platform | Application program |
| --- | --- | --- |
| Detect primary failure | Yes (heartbeat, diagnostics) | No |
| Select and promote the backup | Yes | No |
| Copy synchronized data | Yes | Defines what belongs in the synchronized set |
| Re-establish I/O connections | Usually | Handles quality flags and reconnect timing |
| Re-establish peer and HMI connections | Partly or not at all | Retry logic, stale-data handling |
| Preserve one-shot edges | Only if the memory is synchronized | Place edge memory in synchronized memory or compensate |
| Preserve timers | Depends on timer implementation | Use timestamp-based timing where precision matters |
| Initialize control loops | No | Tracking and bumpless initialization |
| Resume sequences safely | No | Idempotent steps and field-feedback verification |
| Avoid duplicate commands | No | Sequence IDs and acknowledgment |
| Raise redundancy alarms | Provides status | Converts status to alarms and operator indication |

#### Failover Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 330" width="720" height="330" role="img">
<title>Failover Timeline Across Scans (svg_diagram)</title>
<rect x="0" y="0" width="720" height="330" fill="#ffffff" stroke="#999999" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Failover Timeline Across Scans (svg_diagram)</text>
<text x="20" y="82" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Primary</text>
<rect x="110" y="60" width="100" height="40" fill="#d6ecff" stroke="#333333" />
<text x="160" y="85" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Scan n-1</text>
<rect x="210" y="60" width="100" height="40" fill="#d6ecff" stroke="#333333" />
<text x="260" y="85" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Scan n</text>
<rect x="310" y="60" width="60" height="40" fill="#f8cecc" stroke="#333333" />
<text x="340" y="85" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Scan n+1</text>
<line x1="370" y1="50" x2="370" y2="110" stroke="#c0392b" stroke-width="3" />
<text x="370" y="46" text-anchor="middle" font-family="sans-serif" font-size="11" font-weight="bold" fill="#c0392b">Fault</text>
<text x="20" y="192" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Backup</text>
<rect x="110" y="170" width="100" height="40" fill="#fff2cc" stroke="#333333" />
<text x="160" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Holds state n-2</text>
<rect x="210" y="170" width="100" height="40" fill="#fff2cc" stroke="#333333" />
<text x="260" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Holds state n-1</text>
<rect x="310" y="170" width="60" height="40" fill="#fff2cc" stroke="#333333" />
<text x="340" y="195" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Holds n</text>
<rect x="370" y="170" width="110" height="40" fill="#ededed" stroke="#333333" />
<text x="425" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Detect and</text>
<text x="425" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">promote</text>
<rect x="480" y="170" width="150" height="40" fill="#e2f0d9" stroke="#333333" />
<text x="555" y="188" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">First scan as primary</text>
<text x="555" y="202" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(re-runs n+1 from state n)</text>
<line x1="210" y1="100" x2="210" y2="170" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="310" y1="100" x2="310" y2="170" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="260" y="140" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#555555">sync of state</text>
<text x="20" y="272" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Outputs</text>
<rect x="110" y="250" width="260" height="34" fill="#d6ecff" stroke="#333333" />
<text x="240" y="271" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Written by primary</text>
<rect x="370" y="250" width="110" height="34" fill="#fce4d6" stroke="#333333" />
<text x="425" y="271" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Held by I/O</text>
<rect x="480" y="250" width="150" height="34" fill="#e2f0d9" stroke="#333333" />
<text x="555" y="271" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Written by new primary</text>
<text x="360" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Backup resumes from the last synchronized state; one scan of work may be repeated</text>
</svg>

The diagram shows the central programming fact: the new primary resumes from the **last synchronized state**, which can be up to one synchronization interval behind the failed controller. Work the old primary performed after the last synchronization point (including partial output writes) may be repeated. The exact synchronization point within the scan depends on the platform.

**Key Points**

- Treat everything not explicitly synchronized as lost at failover.
- Design logic so that re-executing the last scan's actions is harmless (idempotent logic).
- The I/O watchdog must outlast the whole takeover interval, otherwise outputs drop to their fail-safe state before the new primary writes.

#### Application-Level Recovery Time

The platform's takeover time is only part of the total interruption. The application adds its own recovery time:

$$T_{recover} = T_{platform} + T_{verify} + T_{reinit} + T_{settle}$$

where $T_{platform}$ is detection and role change, $T_{verify}$ is the time to confirm that inputs and connections are valid, $T_{reinit}$ is the controller and sequence initialization time, and $T_{settle}$ is the deliberate hold time before normal operation resumes.

**Example**

Illustrative values: $T_{platform} = 100$ ms, verify limited to 2 scans of 50 ms ($T_{verify} = 100$ ms), reinitialization in 1 scan ($T_{reinit} = 50$ ms), and a settle window of 5 s.

$$T_{recover} = 100 + 100 + 50 + 5000 = 5250\ \text{ms}$$

The process-critical interval is the first 250 ms (outputs and control resumed). The 5 s settle time is a controlled "caution window" in which alarms are suppressed and sequence advances are held, and it is not a control outage.

### Deterministic Program Design

Redundant controllers behave best when the program is deterministic: the same inputs and the same state produce the same outputs, independent of which CPU executes it.

| Practice | Reason |
| --- | --- |
| Keep control logic independent of local CPU conditions (scan time, load, uptime) | Different CPUs may have different scan times and uptime values |
| Avoid logic that depends on a local free-running tick counter | The new primary's counter differs, so elapsed-time calculations jump |
| Avoid random or hardware-specific functions in control paths | Results differ between units |
| Use one common time base (synchronized real-time clock) for timestamps | Timestamps remain meaningful after takeover |
| Keep initial values and constants identical in both CPUs | Mismatched configuration causes link-up rejection or divergence |
| Do not branch core control logic on "am I primary?" | The role flag is for side effects and diagnostics, not for control calculations |
| Read each input once per scan into a local copy | Consistent values within the scan, and clean recovery on re-execution |

In lockstep architectures (both CPUs execute the same instruction stream and compare results), non-determinism can cause comparison mismatches and a forced fault. In cross-load architectures (only the primary executes, and state is copied to the backup), non-determinism mostly affects how smooth the transfer is [Inference: the exact effect depends on the platform's synchronization method].

### Role Awareness

#### Reading the Role

Most platforms expose the controller's role (primary, backup, solo, synchronizing) through a system status word, a redundancy object, or a function call. The program should use it for:

- Diagnostics and HMI indication of which unit is controlling.
- Enabling or disabling **side effects** that must come from one unit only.
- Detecting takeover events.

#### Side Effects

If the same code runs in both controllers (or runs on the backup after it is promoted), every side effect must be designed with failover in mind.

| Side effect | Concern | Pattern |
| --- | --- | --- |
| Peer-to-peer messages | Duplicate or missing messages after takeover | Sequence numbers, receiver-side duplicate rejection |
| Writes to third-party devices | Duplicate writes, writes from a backup that is not in control | Write only when primary, write by state not by pulse |
| Recipe download or batch start commands | Executed twice or never | Acknowledged handshake with IDs |
| Counters sent to a database | Double counting | Cumulative values with timestamps rather than increments |
| Pulse outputs to downstream equipment | Pulse lost or doubled | Level-based signaling with confirmation |
| Email, SMS, or printing | Duplicates | Send from the supervisory layer, with the PLC only setting flags |

#### Detecting a Takeover Portably

Platform-specific takeover events are preferable, but a portable technique uses a synchronized variable that records which CPU last acted as primary. Each CPU needs a unique local identity that is not synchronized (for example, a value read from the module's hardware configuration or a local-only tag). When a CPU is primary and finds a different identity in the synchronized "last primary" variable, a takeover occurred.

**Example**

```iecst
FUNCTION_BLOCK FB_TakeoverDetector
VAR_INPUT
    iLocalId   : INT;    // Unique per CPU (for example 1 or 2); must NOT be synchronized
    bIsPrimary : BOOL;   // Platform role flag: TRUE when this CPU is executing as primary
END_VAR
VAR_OUTPUT
    bTakeover        : BOOL;   // One-scan pulse on the first scan as the new primary
    udiTakeoverCount : UDINT;  // Count of observed takeovers
END_VAR
VAR
    iLastPrimaryId : INT;      // Must reside in synchronized memory; 0 = none yet
END_VAR

bTakeover := FALSE;

IF bIsPrimary THEN
    IF (iLastPrimaryId <> 0) AND (iLastPrimaryId <> iLocalId) THEN
        bTakeover := TRUE;
        udiTakeoverCount := udiTakeoverCount + 1;
    END_IF;
    iLastPrimaryId := iLocalId;   // Published to the partner by synchronization
END_IF;
END_FUNCTION_BLOCK
```

Notes on use:

- `iLastPrimaryId` and `udiTakeoverCount` must be in memory that the platform synchronizes, or the new primary sees stale values and the detection fails.
- After a complete power-down of both units, the CPU that becomes primary may see the other CPU's identity in retained memory and report a takeover. Treat that as a restart-like event and let the recovery logic run, which is a safe outcome.
- If the platform provides a native role-change event or first-scan-after-takeover indicator, prefer it. This technique is a fallback.

### Synchronized Data Design

#### What Belongs in the Synchronized Set

| Data class | Synchronize? | Reason |
| --- | --- | --- |
| Sequence step and state variables | Yes | Resume the sequence instead of restarting it |
| Setpoints, modes, operator entries | Yes | Avoid reverting to defaults |
| PID integrator, output, and mode | Yes | Prevent output steps |
| Counters and totalizers | Yes | Limit lost counts |
| Edge-detection memory (previous states) | Yes | Avoid false or missed edges |
| Latched alarms, trips, and interlock states | Yes | Preserve safety-relevant latches |
| Timer start timestamps and deadlines | Yes (with a common time base) | Preserve elapsed time |
| Command sequence IDs and acknowledgments | Yes | Prevent duplicate or lost commands |
| Scratch variables recomputed each scan | No | Rebuilt on the next scan, so synchronization wastes bandwidth |
| Communication buffers and connection handles | No (platform-specific) | Connections are re-established after takeover |
| Per-CPU diagnostics | No | Specific to each unit |
| Large arrays (recipes, history buffers) | Selectively | Synchronize on change or at a slower rate |

#### Data Volume and Scan Impact

Synchronization consumes link bandwidth and scan time. A first-order model for transfer time is:

$$T_{xfer} = \frac{8D}{B} + T_{ovh}$$



$$T_{scan,red} = T_{scan,solo} + T_{xfer}$$

where $D$ is the synchronized data volume in bytes, $B$ is the effective link bandwidth in bits per second, and $T_{ovh}$ is fixed overhead.

**Example**

With $D = 180{,}000$ bytes, $B = 100\ \text{Mbit/s}$, and $T_{ovh} = 2$ ms:

$$T_{xfer} = \frac{8 \times 180000}{100\times10^{6}} + 0.002 = 0.0144 + 0.002 = 16.4\ \text{ms}$$

If $T_{scan,solo} = 30$ ms, the redundant scan is about 46.4 ms. Halving the synchronized data volume saves about 7 ms per scan.

**Key Points**

- Reducing the synchronized data set is often the most effective way to shorten redundant scan time.
- Group synchronized variables into a small number of structures, and keep non-synchronized scratch data separate.
- Changing the layout of synchronized structures can force a full download or prevent link-up in some platforms. Plan data layout early, and reserve spare fields for later changes.

#### Atomic Updates Across Tasks and Communications

The synchronization snapshot is consistent within a scan, but values written asynchronously by communications (HMI writes, message handlers) can be caught half-updated. For multi-word values (a recipe, a setpoint plus a limit), use a commit pattern: write the data, then set a commit flag or increment a version number as the last step, and let the logic consume the data only when the commit flag is set.

### Initialization After Takeover

#### Recovery Sequencing

After a takeover the new primary should not immediately trust everything it sees. Many applications use a short verification and settling sequence:

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Verify: Takeover detected
    Verify --> Reinit: Inputs and connections valid
    Verify --> Fault: Verify timeout
    Reinit --> Settle: Controllers and sequences initialized
    Settle --> Normal: Settle time elapsed
    Settle --> Verify: Another takeover
    Fault --> Verify: Operator reset and inputs valid
```

| State | Actions |
| --- | --- |
| Normal | Standard control |
| Verify | Hold outputs at synchronized values. Check input quality, I/O connection status, and critical communications. |
| Reinit | One-scan pulse: set controllers to tracking, re-arm one-shots, clear transient flags, restart communication handshakes |
| Settle | Deliberate window: hold automatic sequence advances, suppress nuisance communication alarms, limit setpoint ramps |
| Fault | Takeover recovery did not succeed in time: raise an alarm and keep a defined safe or hold state |

**Example**

```iecst
FUNCTION_BLOCK FB_RecoverySequencer
VAR_INPUT
    bTakeover       : BOOL;          // One-scan pulse from the takeover detector
    bInputsGood     : BOOL;          // Critical inputs have good quality
    bIoConnected    : BOOL;          // I/O connections to remote devices are established
    bReset          : BOOL;          // Operator reset after a recovery fault
    tVerifyTimeout  : TIME := T#2s;  // Maximum time to wait for valid inputs
    tSettleTime     : TIME := T#5s;  // Post-recovery caution window
END_VAR
VAR_OUTPUT
    iState          : INT;           // 0 Normal, 10 Verify, 20 Reinit, 30 Settle, 90 Fault
    bRecoveryActive : BOOL;          // TRUE in any state other than Normal
    bInitPulse      : BOOL;          // One-scan pulse: initialize controllers and sequences
    bHoldSequences  : BOOL;          // Block automatic sequence advances
    bSuppressAlarms : BOOL;          // Suppress nuisance alarms during recovery
    bFault          : BOOL;          // Recovery failed
END_VAR
VAR
    fbVerify : TON;
    fbSettle : TON;
END_VAR

bInitPulse := FALSE;

// A new takeover at any time restarts the recovery sequence
IF bTakeover THEN
    iState := 10;
END_IF;

fbVerify(IN := (iState = 10), PT := tVerifyTimeout);
fbSettle(IN := (iState = 30), PT := tSettleTime);

CASE iState OF
    0:  // Normal
        ;

    10: // Verify
        IF bInputsGood AND bIoConnected THEN
            iState := 20;
        ELSIF fbVerify.Q THEN
            iState := 90;
        END_IF;

    20: // Reinit: pulse for exactly one scan
        bInitPulse := TRUE;
        iState := 30;

    30: // Settle
        IF fbSettle.Q THEN
            iState := 0;
        END_IF;

    90: // Fault
        IF bReset AND bInputsGood AND bIoConnected THEN
            iState := 10;
        END_IF;

    ELSE
        iState := 90;   // Illegal state value: treat as a fault
END_CASE;

bRecoveryActive := (iState <> 0);
bHoldSequences  := (iState <> 0);
bSuppressAlarms := (iState = 10) OR (iState = 20) OR (iState = 30);
bFault          := (iState = 90);
END_FUNCTION_BLOCK
```

Notes on use:

- The state variable `iState` and the timers should reside in synchronized memory if you want a second takeover during recovery to behave predictably. As written, a second takeover simply restarts the sequence at Verify.
- Apply `bSuppressAlarms` only to alarms that are expected to be transient during takeover (for example, communication-loss alarms). Never suppress safety alarms or process alarms with a genuine hazard.
- The Verify timeout should be shorter than the process's tolerance for held outputs. If the timeout is reached, the safe state is defined by the application.

#### Spreading Initialization Across Scans

The first scan after takeover often takes longer than normal (connection setup, data refresh). A long first scan risks a scan-time watchdog trip. Distribute heavy initialization across several scans: open one connection per scan, initialize loops in groups, and defer non-critical tasks until the recovery window ends.

### Edge Detection, One-Shots, and Timers

#### Edge Detection

Edge detection compares the current value of a signal to its previous value. The previous value is stored in the instance memory of an edge-detection function block (such as `R_TRIG`) or in a user variable.

| Situation | Effect | Mitigation |
| --- | --- | --- |
| Edge memory is synchronized | The new primary sees the same previous value as the old one | Preferred: place edge memory in synchronized memory |
| Edge memory is not synchronized and starts at FALSE | A signal that is already TRUE appears as a rising edge | Prime the edge detector during recovery (execute it, ignore its output) |
| A real edge occurs during the takeover gap | It may be missed or detected twice | Use level-based logic with feedback for critical actions |
| A one-shot command bit is mid-pulse at failure | The pulse may be lost or duplicated | Use acknowledged commands (see Command Handling) |

**Example: priming an edge detector**

```iecst
// Execute the detector every scan so its memory is current, but ignore its output during recovery
fbEdge(CLK := bStartSignal);
bStartEdge := fbEdge.Q AND NOT bRecoveryActive;
```

This prevents a false edge from the unsynchronized initial state, at the cost of ignoring a genuine edge that occurs during the recovery window. For critical actions, replace edge triggers with state-based requests that remain asserted until the action is confirmed by feedback.

#### Timers

Standard on-delay and off-delay timer blocks keep elapsed time in instance memory. After failover, the elapsed time may restart from the last synchronized value or from zero, depending on the platform and on whether the instance data is synchronized [Inference: behavior varies by vendor].

For timers whose accuracy matters across a failover (soak times, dosing times, minimum run times), use **timestamp-based timing**: store the start time, and compute elapsed time from a common time base.

$$t_{elapsed} = t_{now} - t_{start}$$

Expiry occurs when $t_{elapsed} \ge t_{preset}$. With unsigned millisecond arithmetic, the subtraction handles counter rollover correctly.

**Example**

```iecst
FUNCTION_BLOCK FB_TimestampTimer
VAR_INPUT
    bEnable      : BOOL;
    udiNowMs     : UDINT;    // Common time base, identical after takeover (synchronized clock)
    udiPresetMs  : UDINT;
END_VAR
VAR_OUTPUT
    bDone        : BOOL;
    udiElapsedMs : UDINT;
END_VAR
VAR
    udiStartMs : UDINT;      // Synchronized memory
    bRunning   : BOOL;       // Synchronized memory
END_VAR

IF bEnable THEN
    IF NOT bRunning THEN
        udiStartMs := udiNowMs;
        bRunning   := TRUE;
    END_IF;
    udiElapsedMs := udiNowMs - udiStartMs;      // Unsigned subtraction is rollover-safe
    bDone := (udiElapsedMs >= udiPresetMs);
ELSE
    bRunning     := FALSE;
    udiElapsedMs := 0;
    bDone        := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

The time base must be the same on both controllers. A local free-running tick counter differs between CPUs and breaks this approach. Use a synchronized real-time clock or a platform time value documented to be consistent across failover.

### Control Loop Handling

#### PID and Integrating Controllers

Without special handling, a takeover can step controller outputs for several reasons: the integrator or output was one scan old, the elapsed time between executions was large, or the controller initialized from default values. A bumpless approach has three parts:

1. Synchronize the controller's output, integrator, mode, and setpoint.
2. Clamp the integration time step so that a long gap does not inject a large integral jump.
3. On takeover, initialize the integrator so that the controller output equals the last known output.

For a PI controller with output $u = K_p e + I$, where $I$ is the integral term, the bumpless initialization value is:

$$I_0 = u_{last} - K_p e_0$$

and the integral update with a clamped time step is:

$$I_{k+1} = I_k + \frac{K_p}{T_i}\, e_k\, \Delta t_k, \qquad \Delta t_k = \min(\Delta t_{measured},\ \Delta t_{max})$$

**Example**

```iecst
FUNCTION_BLOCK FB_PI_Bumpless
VAR_INPUT
    rSP, rPV     : REAL;
    rKp          : REAL := 1.0;
    rTi_s        : REAL := 30.0;    // Integral time in seconds
    rOutMin      : REAL := 0.0;
    rOutMax      : REAL := 100.0;
    bAuto        : BOOL;
    rManualOut   : REAL;
    bInit        : BOOL;            // One-scan pulse after takeover
    udiNowMs     : UDINT;           // Common time base in milliseconds
    rDtMaxS      : REAL := 0.5;     // Maximum integration step in seconds
END_VAR
VAR_OUTPUT
    rOut : REAL;                    // Synchronized memory
END_VAR
VAR
    rErr       : REAL;
    rI         : REAL;              // Integral term: synchronized memory
    rDt        : REAL;
    rU         : REAL;
    udiLastMs  : UDINT;             // Synchronized memory
    udiElapsed : UDINT;
END_VAR

rErr       := rSP - rPV;
udiElapsed := udiNowMs - udiLastMs;     // Unsigned arithmetic handles rollover
udiLastMs  := udiNowMs;
rDt        := UDINT_TO_REAL(udiElapsed) / 1000.0;

IF rDt > rDtMaxS THEN
    rDt := rDtMaxS;                     // A long gap must not create a large integral step
END_IF;

IF bInit THEN
    rDt := 0.0;
    rI  := rOut - rKp * rErr;           // Make the controller output equal the last output
END_IF;

IF NOT bAuto THEN
    // Tracking: keep the integrator aligned with the manual output
    rI   := rManualOut - rKp * rErr;
    rOut := LIMIT(rOutMin, rManualOut, rOutMax);
ELSE
    IF rTi_s > 0.0 THEN
        rI := rI + (rKp / rTi_s) * rErr * rDt;
    END_IF;
    rU := rKp * rErr + rI;

    // Output clamp with integrator back-calculation (simple anti-windup)
    IF rU > rOutMax THEN
        rU := rOutMax;
        rI := rOutMax - rKp * rErr;
    ELSIF rU < rOutMin THEN
        rU := rOutMin;
        rI := rOutMin - rKp * rErr;
    END_IF;
    rOut := rU;
END_IF;
END_FUNCTION_BLOCK
```

Notes on use:

- `rOut`, `rI`, and `udiLastMs` must be synchronized for the initialization to start from the correct value. If they are not synchronized, `rOut` may be zero on the new primary, which causes a large step.
- Cascade, ratio, and split-range structures need coordinated initialization (tracking passes down the cascade chain). Initialize inner loops from their last output and outer loops from the inner loop's setpoint.
- Where an analog output is held by a remote I/O device during takeover, bumpless behavior depends on the held value matching what the new primary computes.

#### Totalizers and Integrators

Totalizers lose accuracy over the takeover gap. A bound on the error is:

$$E_{max} \approx \dot{q}_{max}\,(T_{sync} + T_{gap})$$

where $\dot{q}_{max}$ is the maximum flow rate (or other integrated rate), $T_{sync}$ is the synchronization lag (up to one scan), and $T_{gap}$ is the takeover interval during which no integration occurs.

**Example**

For a flow of up to 120 m³/h, a scan of 50 ms, and a takeover gap of 100 ms:

$$\dot{q}_{max} = \frac{120}{3600} = 0.0333\ \text{m}^3/\text{s}$$



$$E_{max} \approx 0.0333 \times (0.05 + 0.10) = 0.0050\ \text{m}^3 = 5\ \text{L}$$

If 5 L per failover is acceptable for the application, no extra measures are needed. If it is not (custody transfer, batching), use a hardware counter, a flow meter pulse totalizer in the instrument, or time-stamped values from the field device that allow the gap to be reconstructed.

### Sequence and State Machine Handling

#### Principles

| Principle | Implementation |
| --- | --- |
| Resume, do not restart | Keep step and state variables in synchronized memory |
| Idempotent step actions | Entry actions can run twice without harm (set an output TRUE, not "toggle") |
| Confirm with the field | Advance on field feedback (limit switch, flow, run status) rather than only on internal flags |
| Hold during recovery | Block automatic step advance while recovery is active |
| Defensive defaults | An illegal state value routes to a safe state |
| Bounded steps | Every step has a timeout, so a step stuck through a takeover is detected |

#### Step Re-entry After Takeover

A sequence step may have been partially executed when the failure occurred. After recovery, the step should **re-verify its precondition and re-issue its action** instead of assuming the action completed.

**Example**

```iecst
// Valve-open step in a sequence: idempotent entry, confirmed by feedback
CASE iStep OF
    20: // Open inlet valve and wait for confirmation
        bInletOpenCmd := TRUE;                       // Level command: safe to repeat
        IF NOT bHoldSequences THEN
            IF bInletOpenFbk THEN                    // Field confirmation
                iStep := 30;
            ELSIF fbStepTimeout.Q THEN
                iStep := 99;                         // Fault: valve did not confirm
            END_IF;
        END_IF;
    // ...
END_CASE;
```

The command is a level (held `TRUE`), not a pulse, so repeating it is harmless. Advancement waits for the feedback, and while `bHoldSequences` is active the step does not advance, which gives the new primary time to verify inputs.

#### Non-Repeatable Actions

Some actions must not be repeated: dosing a charge of material, firing an ignition sequence, or starting a timed chemical addition. For these:

- Keep a "done" flag per action in synchronized memory, set when the action is completed (or confirmed).
- After takeover, check the flag and the field feedback before deciding whether to repeat, skip, or hold for operator decision.
- Where uncertainty cannot be removed, enter a **hold for operator confirmation** state instead of guessing.

### Command Handling and Communications

#### Idempotent Commands From HMI and SCADA

A command issued at the moment of failover may or may not have been processed. Pulse-type commands ("start", "acknowledge") are especially exposed: they may be lost, or executed twice if the supervisory system retries.

| Command type | Failover risk | Pattern |
| --- | --- | --- |
| Setpoint or mode write | Low (writing the same value twice is harmless) | Write the value, not an increment |
| Increment or decrement ("raise 1 degree") | High (doubles on retry) | Replace with absolute values |
| Momentary pulse (start, reset) | Medium to high | Sequence ID with acknowledgment |
| Batch or recipe download | High | Versioned, acknowledged download |
| Operator acknowledgment | Low | Acknowledge by alarm ID |

**Example**

```iecst
FUNCTION_BLOCK FB_CommandOnce
VAR_INPUT
    udiCmdSeq       : UDINT;   // Incremented by the HMI/SCADA for every new command
    iCmdCode        : INT;     // Command type
    bAllowed        : BOOL;    // Local interlocks permit the command
    bRecoveryActive : BOOL;    // TRUE during takeover recovery
END_VAR
VAR_OUTPUT
    bExecute  : BOOL;          // One-scan pulse to the command logic
    iExecCode : INT;
    udiAckSeq : UDINT;         // Echo of the last processed command ID
    iResult   : INT;           // 0 none, 1 accepted, -1 rejected, -2 deferred
END_VAR
VAR
    udiLastSeq : UDINT;        // Synchronized memory
    bInitDone  : BOOL;         // Synchronized memory
END_VAR

bExecute := FALSE;

// First run ever: adopt the current ID so an old command is not replayed
IF NOT bInitDone THEN
    udiLastSeq := udiCmdSeq;
    udiAckSeq  := udiCmdSeq;
    bInitDone  := TRUE;
END_IF;

IF udiCmdSeq <> udiLastSeq THEN
    IF bRecoveryActive THEN
        iResult := -2;                    // Not consumed: stays pending until recovery ends
    ELSE
        udiLastSeq := udiCmdSeq;
        udiAckSeq  := udiCmdSeq;
        IF bAllowed THEN
            bExecute  := TRUE;
            iExecCode := iCmdCode;
            iResult   := 1;
        ELSE
            iResult   := -1;
        END_IF;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Notes on use:

- The supervisory system retries a command with the **same** ID until `udiAckSeq` matches. The PLC executes it once because `udiLastSeq` records it.
- A command deferred during recovery may execute several seconds later. For commands where a late execution is hazardous, add an expiry time and reject commands older than a limit.
- `bInitDone` and `udiLastSeq` must be synchronized. If they are not, a new primary may adopt the current ID and silently drop a pending command.
- Interlocks (`bAllowed`) stay in the PLC so that a retried or late command cannot bypass permissives.

#### Connection Handling After Takeover

Connections to HMIs, peer controllers, third-party devices, and remote I/O are usually **not** carried over to the new primary. Plan for them to be reopened.

| Connection type | Typical behavior after takeover | Programming response |
| --- | --- | --- |
| Remote I/O (cyclic) | Reconnects, possibly with a brief output hold | Check I/O status and quality before acting |
| HMI/SCADA polling | Reconnects through a shared address or driver switch | Use heartbeat monitoring and stale-data flags |
| Peer-to-peer controller messages | Must be re-sent or re-subscribed | Retry with back-off, sequence numbers |
| Client message instructions (read/write blocks) | In-flight transactions are lost | Re-issue with retry logic |
| Server connections (Modbus/TCP, OPC UA) | Clients reconnect to the new primary | Allow connection limit headroom |

**Example: reconnection with back-off**

```iecst
FUNCTION_BLOCK FB_ReconnectBackoff
VAR_INPUT
    bConnected : BOOL;
    bTakeover  : BOOL;                 // One-scan pulse from the takeover detector
    tMinDelay  : TIME := T#200ms;
    tMaxDelay  : TIME := T#10s;
END_VAR
VAR_OUTPUT
    bConnect   : BOOL;                 // One-scan pulse: attempt a connection now
END_VAR
VAR
    fbWait : TON;
    tDelay : TIME := T#200ms;
END_VAR

bConnect := FALSE;

IF bConnected THEN
    tDelay := tMinDelay;
    fbWait(IN := FALSE, PT := tDelay);
ELSE
    IF bTakeover THEN
        bConnect := TRUE;              // Attempt immediately after takeover
        tDelay   := tMinDelay;
    END_IF;

    // Self-resetting timer: Q pulses once per delay period
    fbWait(IN := NOT fbWait.Q, PT := tDelay);
    IF fbWait.Q THEN
        bConnect := TRUE;
        tDelay   := tDelay * 2;        // Exponential back-off
        IF tDelay > tMaxDelay THEN
            tDelay := tMaxDelay;
        END_IF;
    END_IF;
END_IF;
END_FUNCTION_BLOCK
```

Multiplying a `TIME` by a number is defined by IEC 61131-3, but not every platform supports it. If yours does not, hold the delay as an integer number of milliseconds and convert it.

Immediate retry after takeover plus gradual back-off avoids both a long wait and a retry storm against a device that is slow to accept the new connection.

#### Stale Data and Quality Flags

Pair every communicated value with a **quality** or **timestamp/heartbeat** so consumers can distinguish a fresh value from a held one. After takeover, values from peers may be stale until subscriptions are re-established. Consumers should apply a defined policy (hold last good value for a bounded time, then use a safe value and raise an alarm).

### Input and Output Handling

#### Outputs

| Concern | Mitigation |
| --- | --- |
| Output step during takeover | Remote I/O holds last values through the watchdog time. The new primary writes values computed from the synchronized state. |
| Watchdog shorter than takeover time | Increase the watchdog factor or shorten the takeover path. Verify by measurement. |
| Outputs that must go safe on failover | Configure the safe state in the I/O device parameters, not only in the program |
| Pulse or toggle outputs | Convert to level outputs with feedback |
| Forced outputs | Forced values may not transfer or may behave differently on the backup [Inference: platform-specific]. Check the vendor documentation and avoid relying on forces in redundant operation. |

The constraint on output timing is:

$$T_{recover,critical} < T_{wd}$$

where $T_{recover,critical}$ is the interval from the failure to the first valid output write by the new primary, and $T_{wd}$ is the I/O device watchdog time (the connection timeout, often a multiple of the update cycle).

#### Inputs

- **Read inputs once per scan** into local variables, then use only those copies in the logic. This gives a consistent snapshot and makes re-execution after takeover well defined.
- **Check input quality** after takeover. Redundant I/O systems may briefly report bad or substituted values while connections re-establish.
- **Apply discrepancy logic** to redundant input pairs, and treat a mismatch after takeover as a trigger to re-verify instead of immediately selecting one value.
- **Rate-limit changes** during the settle window to avoid acting on a transient reading.

### Scan Time, Tasks, and Watchdogs

Redundancy adds synchronization time to every scan, and the update phase after link-up adds more. Programming consequences:

- Keep the **redundant** scan time (not the solo scan time) within the process requirement and the scan watchdog limit.
- Place fast control loops in a periodic task with a fixed period that exceeds the worst-case redundant scan time with margin.
- Avoid long-running calculations, large array operations, and string handling in the main control task.
- Expect longer scans and extended communication delays during the update (re-synchronization) phase when a failed unit returns. The program must tolerate them.
- Use task priorities so that I/O handling and control run ahead of low-priority tasks, which the platform may delay during synchronization.

**Key Points**

- The first scan after takeover and the scans during re-synchronization are the longest. Test with these conditions and with a fully loaded program.
- A scan-time watchdog set for solo timing may trip in redundant operation. Configure it with the redundant maximum in mind.

### Retentive Memory and Restarts

A failover is not a restart, but restarts happen in redundant systems (replacement of a CPU, power cycling both units, a download). Define what each event does to your data.

| Event | Typical effect (varies by platform) | Programming response |
| --- | --- | --- |
| Takeover | Synchronized data continues. Local data on the new primary is rebuilt from the synchronized set. | Takeover recovery sequence |
| Warm restart of one CPU | The CPU rejoins as backup and receives data from the primary | None for control. Raise a redundancy-restored message. |
| Cold start of both CPUs | Retained data may be restored from each unit's own memory, which may differ | Validate retained data (checksum, version), and fall back to defaults |
| Program download or online change | Data may be reinitialized or preserved, depending on the change | Plan which values survive. Version the data layout. |
| CPU replacement | New unit receives program and state from the partner | Verify compatibility and the post-link-up state |

The `RETAIN` and `PERSISTENT` attributes of IEC 61131-3 describe how a variable survives power loss in a **single** controller. They do not guarantee that the variable is synchronized between the pair. Treat retention and synchronization as two separate properties and check both.

### Alarming and Diagnostics

| Item | Purpose |
| --- | --- |
| Redundancy status (redundant, solo, synchronizing, fault) on every operator display | Prevents silent loss of redundancy |
| Prioritized alarm on loss of redundancy | Triggers repair before a second failure |
| Takeover count and timestamp | Detects repeated or flapping failovers |
| Last takeover cause (where the platform reports it) | Supports diagnosis |
| Time spent in non-redundant operation | Quantifies exposure |
| Synchronization link health and error counters | Detects degradation before failure |
| Recovery state and recovery fault | Shows whether takeover recovery succeeded |
| Redundant scan time versus solo scan time | Detects growth from added data |
| Alarm suppression active flag | Prevents suppression from lingering unnoticed |

Design alarm suppression carefully. A short, bounded suppression window for expected transients is acceptable. Permanent suppression, or suppression that is cleared only by an operator, risks hiding real problems.

### Protecting Against Split Brain in Application Logic

Split brain (two controllers driving outputs) is mainly prevented by the platform and the network design, but the application can add defenses:

- **Do not elect a primary in application code.** Use the platform's role.
- **Gate application side effects on the platform role flag**, so a unit that is not primary does not write to third-party devices.
- **Use device-side arbitration** where possible: remote devices that accept a connection from only one controller enforce exclusivity.
- **Detect dual activity**: a heartbeat counter that both units increment independently, observed by a supervisory system or a third device, reveals two writers. Raise an alarm if two sources claim control.
- **Avoid fail-back loops**: a returning unit joins as backup. Do not program an automatic role transfer back to the original unit without a dwell time.

### Online Changes and Maintenance

| Task | Programming consideration |
| --- | --- |
| Online program edit | Changes apply to one unit and propagate. Check that the platform supports the change type. Some changes force a re-synchronization or stop. |
| Adding or changing synchronized variables | May change the synchronized data layout and cause link-up refusal or reinitialization. Reserve spare fields. |
| Firmware update | Follow the vendor's rolling-update procedure and compatibility rules. A mixed-version pair may not synchronize. |
| Configuration compare | Compare program checksums or version numbers on both units. Raise an alarm on mismatch. |
| Planned switchover | Allow only when the backup is qualified. Interlock the command on synchronization, health, and minimum dwell time. |
| Version tag | Publish a program version number in a synchronized tag and display it on the HMI. |

**Example: interlocking a manual switchover request**

```iecst
bAllowManualSwitch := bSynchronized AND NOT bCriticalFault AND NOT bRecoveryActive AND NOT bDwellActive;
```

where `bDwellActive` is TRUE for a minimum time after the previous role change. This prevents repeated, unnecessary role changes ("ping-pong").

### Testing Failover Behavior

#### Programming-Focused Test Cases

| Test | Method | What to verify |
| --- | --- | --- |
| Takeover at random scan phase | Remove power or force a fault at varied points of the scan | Outputs within band, sequences resume correctly |
| Takeover with sequence at each step | Trigger failover while each step is active | No skipped, repeated, or hung step |
| Takeover during ramp or batch | Trigger in the middle of a ramp or dosing action | Ramp continues, dose total within tolerance |
| Edge and one-shot behavior | Create a transition just before the failure | No false or missed edge |
| Timer continuity | Fail over during a timed step | Timing within allowed deviation |
| PID tracking | Fail over with loops in auto, manual, and cascade | No output step beyond limit |
| Command in flight | Issue a command and fail over immediately | Executes at most once |
| Communication loss | Fail over during messaging | Reconnect, retry, stale-data flags and alarms |
| Recovery fault | Keep an input bad after takeover | Verify timeout, fault state, alarm |
| Repeated takeover | Fail over several times in succession, in both directions | No state drift, no counter errors |
| Takeover during re-synchronization | Fail the primary while the backup is updating | Defined behavior (solo or fault) |
| Full-load test | Run at maximum data load and traffic | Scan time and takeover time within limits |
| Mismatch | Load differing versions | Link-up refused, clear diagnostic |

#### Covering the Scan Phase

A failure that lands in a narrow window of the scan (for example, between the last synchronization and output write) may need many trials to be hit. If the failure time is uniformly distributed over the scan period $T$, the probability of hitting a window of width $w$ at least once in $n$ trials is:

$$P = 1 - \left(1 - \frac{w}{T}\right)^n$$

The number of trials needed for confidence $P$ is:

$$n = \frac{\ln(1 - P)}{\ln(1 - w/T)}$$

**Example**

With a scan period $T = 50$ ms, a critical window $w = 2$ ms, and a target of 95% confidence:

$$n = \frac{\ln(0.05)}{\ln(0.96)} = \frac{-2.996}{-0.0408} \approx 73.4$$

About 74 randomly timed failovers are needed. Use a controllable fault-injection method that can be timed (software-forced stop at a chosen point in a test system, or a scripted power cut with a variable delay), because this many manual trials are impractical. Note that a uniform failure time is an assumption [Inference].

#### Measurement

- Toggle a dedicated digital output every scan and capture it with an oscilloscope or logic analyzer. The gap in the pulse train is the real output interruption.
- Log takeover events, recovery states, and counters with timestamps from a common time source.
- Trend analog outputs and process values at high resolution during tests.
- Test in both directions (A to B and B to A), because asymmetries are common.

### Common Pitfalls

- **Assuming all data is synchronized**: communication buffers, local variables, forced values, and unsynchronized instances are rebuilt or lost.
- **Edge memory outside the synchronized set**: false or missed edges after takeover.
- **Using a local tick counter for timing**: elapsed time jumps on the new primary.
- **Unclamped integration step**: a large gap creates an output spike from the integral term.
- **Non-idempotent actions**: toggles, increments, and pulses repeated or lost after takeover.
- **Advancing sequences on internal flags only**: no field confirmation, so the sequence runs ahead of reality.
- **Watchdog shorter than takeover time**: remote outputs drop to fail-safe before the new primary writes.
- **Suppressing alarms too broadly or too long**: real faults are hidden during recovery.
- **Role-dependent control logic**: results diverge depending on which unit executes.
- **Ignoring the scan time growth**: redundant scan time exceeds the control period or watchdog.
- **Changing synchronized structures casually**: link-up failures and unplanned reinitialization.
- **Treating retention as synchronization**: retained variables are not necessarily copied to the partner.
- **No visible redundancy status**: the system runs solo without anyone noticing.
- **Testing only a clean manual switchover**: power-loss, in-flight commands, and partial failures are never tried.

### Design Checklist

- [ ] Synchronized data set is defined: sequence state, setpoints, loop states, counters, edge memory, latches, timestamps, command IDs.
- [ ] Scratch and communication data are kept out of the synchronized set.
- [ ] Control logic is deterministic and does not depend on local tick counters or CPU role.
- [ ] A takeover event is detected reliably (native event or portable method).
- [ ] A recovery sequence verifies inputs and connections, initializes controllers, and holds sequences during a settle window.
- [ ] PID loops use tracking, bumpless initialization, and a clamped integration step.
- [ ] Edge detection and timers are designed for failover (synchronized memory or timestamp-based).
- [ ] Sequence steps are idempotent, confirmed by field feedback, and bounded by timeouts.
- [ ] Commands carry sequence IDs and are acknowledged, with expiry for hazardous late execution.
- [ ] Reconnection and retry logic exists for every non-synchronized connection, with stale-data handling.
- [ ] I/O watchdogs exceed the worst-case takeover time with margin, and safe states are configured in the I/O devices.
- [ ] Redundant scan time and first-scan-after-takeover duration are within limits.
- [ ] Retention, synchronization, and restart behavior are documented for each critical variable.
- [ ] Redundancy status, takeover count, and recovery faults are alarmed and visible to operators.
- [ ] Online change and rolling update procedures respect platform compatibility rules.
- [ ] Fault-injection tests cover scan-phase variation, both directions, repeated takeover, and in-flight commands.

**Conclusion**

Failover programming turns redundant hardware into a smooth control experience. The platform detects the fault and promotes the backup, but the program decides whether sequences resume, loops stay bumpless, commands execute exactly once, and operators know what happened. The core techniques are consistent: define the synchronized data set deliberately, write idempotent and deterministic logic, detect takeover and run a short verification and initialization sequence, use common-time-base timestamps and clamped integration, confirm actions with field feedback, and make every loss of redundancy visible. Because behavior depends on the specific controller, firmware, and synchronization method, the design must be confirmed by timed fault-injection tests under realistic load, in both directions, and repeated after every change.

**Related Topics**

- Synchronization and switchover behavior in redundant PLC pairs
- Bumpless transfer and controller tracking in cascade and split-range loops
- Redundant I/O architectures and discrepancy handling
- Watchdog and fail-safe output configuration on remote I/O devices
- Redundant HMI and SCADA server failover and command idempotency
- Time synchronization and timestamp-at-source (sequence-of-events) design
- Online program change, rolling firmware upgrade, and change management
- Defensive programming and safe state machine design in IEC 61131-3
- Fault injection and redundancy acceptance testing (FAT/SAT)
- Alarm management for redundant systems (ISA-18.2)
## Synchronization and Switchover Behavior


### Overview

A redundant PLC system keeps two controllers (or two controller chassis) available so that a failure in one does not stop the process. Two behaviors determine whether this works:

- **Synchronization** is the continuous or periodic transfer of the information the backup controller needs to take over: program image, configuration, runtime data, clock, and status.
- **Switchover** is the role change in which the backup controller becomes the controlling (primary) unit, either automatically after a fault or manually on command.

**Terminology refresher**

- **Hot standby redundancy**: the backup is powered, running, and kept current with the primary, so takeover takes milliseconds to a few scans. This contrasts with cold standby, where the backup must be started and loaded manually.
- **Primary / Backup**: the primary executes control and drives outputs. The backup tracks state. Vendors use different names (Master/Reserve, Primary/Secondary, Primary/Standby).
- **Bumpless transfer**: a role change that causes no observable disturbance on outputs or the process.
- **Split brain**: both controllers believe they are primary and drive outputs at the same time.

> Behavior, state names, timing, and available diagnostics differ by vendor, product family, and firmware version. Always verify against the manual for your exact controller and firmware.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" role="img">
<title>Redundant PLC Architecture (svg_diagram)</title>
<rect x="0" y="0" width="640" height="330" fill="#ffffff" stroke="#999999" />
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Redundant PLC Architecture (svg_diagram)</text>
<rect x="50" y="50" width="170" height="75" rx="6" fill="#d6ecff" stroke="#333333" />
<text x="135" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC A: PRIMARY</text>
<text x="135" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Executes logic, drives outputs</text>
<rect x="420" y="50" width="170" height="75" rx="6" fill="#fff2cc" stroke="#333333" />
<text x="505" y="80" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC B: BACKUP</text>
<text x="505" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Tracks state, ready to take over</text>
<line x1="220" y1="75" x2="420" y2="75" stroke="#333333" stroke-width="2" />
<line x1="220" y1="100" x2="420" y2="100" stroke="#333333" stroke-width="2" />
<text x="320" y="68" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Sync Link A (state, heartbeat)</text>
<text x="320" y="116" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Sync Link B (independent path)</text>
<line x1="135" y1="125" x2="135" y2="200" stroke="#333333" stroke-width="2" />
<line x1="505" y1="125" x2="505" y2="200" stroke="#333333" stroke-width="2" />
<line x1="135" y1="200" x2="505" y2="200" stroke="#333333" stroke-width="3" />
<text x="320" y="192" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Redundant I/O Network (ring or dual path)</text>
<line x1="320" y1="200" x2="320" y2="235" stroke="#333333" stroke-width="2" />
<rect x="235" y="235" width="170" height="55" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="320" y="258" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Remote I/O</text>
<text x="320" y="276" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Accepts outputs from active primary only</text>
<text x="320" y="316" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Field devices: sensors, valves, drives</text>
</svg>

### Synchronization

#### What Is Synchronized

| Data class | Purpose | Typical handling |
| --- | --- | --- |
| Program and configuration | Both units run identical logic and hardware configuration | Copied during initial synchronization; compared by checksum or version |
| Runtime data (tags, memory bits, function block instances) | Backup resumes from the same process state | Transferred cyclically or at defined sync points |
| Timers and counters | Preserve elapsed and accumulated values | Included in the synchronized image |
| PID and control algorithm state | Avoid output steps after takeover | Integral term, setpoint, mode, and output are synchronized or re-initialized |
| Sequence state (SFC, state machines) | Continue a batch or sequence, not restart it | Step/state variables must be in synchronized memory |
| Real-time clock | Consistent timestamps and time-based logic | Periodic clock alignment |
| Health and diagnostic status | Decide whether the backup is a valid takeover candidate | Exchanged as heartbeat and status words |
| Communication and connection state | Reduce disruption to HMI, SCADA, and I/O | Often **not** synchronized; connections are re-established after switchover |

#### Synchronization Models

**1. Event-synchronous (lockstep-style) execution**

Both controllers execute the same program on the same input data. They synchronize at defined events such as I/O access, interrupts, and time-of-day changes, and verify consistency along the way. A takeover can complete with essentially no loss of program state. The cost is strict hardware pairing and synchronization overhead on every event. Siemens S7-400H is a widely cited example.

**2. Cyclic data synchronization (cross-load)**

Only the primary executes control logic. At defined points, typically the end of a scan or a task, the primary copies its state data to the backup over a dedicated link. This design is simpler and tolerates different workloads, but the backup's state lags the primary by up to one synchronization interval. Rockwell ControlLogix redundancy (cross-loading) and Schneider Modicon M580 Hot Standby follow variants of this model.

**3. Checkpoint or state-image replication**

The backup is updated from state images at configurable intervals. This is common in software-defined or soft PLC redundancy. The loss window on switchover grows with the checkpoint interval [Inference: the exact window depends on implementation and configuration].

#### Synchronization Cost

Synchronization consumes link bandwidth and scan time. A first-order model:

$$T_{xfer} = \frac{8D}{B} + T_{ovh}$$



$$T_{scan,red} = T_{scan,solo} + T_{xfer}$$

where $D$ is the synchronized data volume in bytes, $B$ is the effective link bandwidth in bits per second, and $T_{ovh}$ is fixed protocol and handshake overhead.

**Example**

Assume $D = 256{,}000$ bytes, $T_{ovh} = 2$ ms, and $T_{scan,solo} = 30$ ms (illustrative values, not vendor specifications).

| Effective link rate | $T_{xfer}$ | $T_{scan,red}$ |
| --- | --- | --- |
| 100 Mbps | $\frac{8 \times 256000}{100 \times 10^{6}} + 2\text{ ms} = 22.48$ ms | $52.48$ ms |
| 1 Gbps | $\frac{8 \times 256000}{1 \times 10^{9}} + 2\text{ ms} = 4.05$ ms | $34.05$ ms |

**Key Points**

- Reducing the synchronized data set is often the most effective way to shorten the redundant scan time.
- Mark only the data needed to resume the process as synchronized: sequence steps, setpoints, integrators, counters, and latched states.
- Keep temporary, local, and purely derived variables out of the synchronized set where the platform allows it.

#### Operating and System States

Redundant controllers move through states during startup, synchronization, and fault handling. The names differ by vendor, but the sequence is conceptually the same:

```mermaid
stateDiagram-v2
    [*] --> Stop
    Stop --> Startup: Power on or mode change to RUN
    Startup --> Solo: No partner or partner not ready
    Startup --> LinkUp: Partner detected and compatible
    LinkUp --> Update: Configuration and program verified
    Update --> Redundant: State transferred and verified
    Redundant --> Solo: Partner failure or sync loss
    Solo --> LinkUp: Partner returns and is compatible
    Redundant --> Stop: Operator stop or critical fault
    Solo --> Stop: Operator stop or critical fault
```

| State | Meaning |
| --- | --- |
| Stop | Controller not executing user logic |
| Startup | Self-test, role arbitration, compatibility checks |
| Solo (single mode) | One controller runs control alone; no failover protection |
| Link-up | Configuration and program are compared or copied to the partner |
| Update | Runtime state is transferred; scan or communication delays may be extended temporarily |
| Redundant | Both units are synchronized; failover protection is active |

**Link-up and update constraints**

During the update phase, the primary may delay low-priority tasks, communications, or interrupts while it transfers state. Some platforms (for example Siemens S7-400H) expose parameters that cap these delays, such as a maximum cycle-time extension, a maximum communication delay, and a minimum I/O retention time. If the update cannot finish within the configured limits, it can abort and the system stays in single mode. Size these limits against the process's tolerance for a paused or delayed scan.

#### Initial Role Arbitration

When both controllers power up together, a deterministic rule must select the primary. Common rules:

- The unit that reaches RUN first becomes primary.
- A configured preferred unit (for example, by position or switch setting) becomes primary.
- The unit with the valid or newer program image becomes primary.

A unit must never become primary without confirming that its partner is not already primary. Otherwise the result is split brain.

### Switchover

#### Triggers

| Category | Trigger | Notes |
| --- | --- | --- |
| Automatic | Primary power loss | Detected by missed heartbeat or power-fail signal |
| Automatic | Primary CPU major fault or watchdog timeout | Fault class and response are configurable on some platforms |
| Automatic | Primary switched to STOP or PROGRAM mode | Often triggers an intentional handover |
| Automatic | Memory, backplane, or chassis fault | Depends on diagnostic coverage |
| Automatic | Loss of I/O network or critical module (when configured) | Switchover is only useful if the backup has a better I/O path |
| Automatic | Sync link loss | Typically does **not** cause switchover; the system drops to non-redundant operation to avoid split brain |
| Manual | Engineer command from the programming or redundancy tool | Usually allowed only when the backup is synchronized and healthy |
| Manual | Command from HMI, push button, or user logic | Should be interlocked (see programming example below) |

#### Switchover Timeline

The takeover interval can be decomposed as:

$$T_{switch} = T_{detect} + T_{decide} + T_{role} + T_{io} + T_{scan}$$

with the detection component given by:

$$T_{detect} = N_{miss} \times T_{hb}$$

where $T_{hb}$ is the heartbeat period, $N_{miss}$ is the number of consecutive missed heartbeats tolerated, $T_{io}$ is the time to re-establish I/O ownership, and $T_{scan}$ is the first scan of the new primary.

The design requirement is:

$$T_{switch} < T_{wd}$$

where $T_{wd}$ is the smallest tolerance in the output path, such as an I/O device watchdog (the time a device keeps outputs before going to a fail-safe state) or the process's tolerable interruption.

```mermaid
sequenceDiagram
    participant P as Primary
    participant B as Backup
    participant IO as Remote I/O
    P->>B: Sync data for scan n
    P->>IO: Outputs for scan n
    Note over P: Fault occurs
    B->>B: Heartbeat missed N times
    B->>B: Validate own health and sync status
    B->>B: Assume PRIMARY role
    B->>IO: Take over I/O connections
    IO-->>B: Connections established
    B->>IO: Outputs from last synchronized state
    Note over B: Runs solo until partner is repaired
```

**Example**

Illustrative values, not vendor specifications:

| Component | Value |
| --- | --- |
| $T_{hb}$ | 5 ms |
| $N_{miss}$ | 3, so $T_{detect} = 15$ ms |
| $T_{decide}$ | 5 ms |
| $T_{role}$ | 10 ms |
| $T_{io}$ | 20 ms |
| $T_{scan}$ | 52.5 ms (redundant scan, 100 Mbps case above) |

$$T_{switch} = 15 + 5 + 10 + 20 + 52.5 = 102.5\ \text{ms}$$

If the I/O device watchdog is $T_{wd} = 4 \times 32\ \text{ms} = 128\ \text{ms}$, the margin is $128 - 102.5 = 25.5$ ms, which is about 20% of the budget. If the watchdog were $3 \times 32 = 96$ ms, the I/O devices could drop to their fail-safe output state before the new primary writes outputs. The fix is a larger watchdog factor, a shorter scan, or faster detection.

#### Output Behavior During Takeover

- **Held outputs**: well-configured remote I/O keeps outputs at their last value for up to the watchdog time. This is the main mechanism for bumpless behavior on data-synchronized systems.
- **Output re-drive**: the new primary writes outputs computed from the last synchronized state. If that state lags by one scan, outputs may briefly reflect a scan-old value [Inference: the exact effect depends on where the sync point sits in the scan].
- **Connection ownership**: the I/O device must accept a connection from the new primary. Platforms differ in whether this is pre-established (backup holds a passive connection) or opened at takeover. Pre-established connections reduce $T_{io}$.
- **Redundant output modules**: for critical outputs, duplicated modules or devices with arbitration hardware avoid glitches.

#### Data Consistency After Switchover

On a data-synchronized platform, the backup's image can be up to one sync interval behind the failed primary. Design logic with this in mind:

| Concern | Effect | Mitigation |
| --- | --- | --- |
| One-shot (edge) bits | A transition detected just before failure may be missed or detected twice | Synchronize the one-shot memory bits; use level-based interlocks for critical actions |
| Counters and totalizers | Up to one scan of increments can be lost | Accept bounded error, or use hardware-latched counts |
| Running timers | The elapsed time may restart from the last synchronized value | Synchronize timer accumulators; allow tolerance in timed sequences |
| PID loops | Output step or integral windup | Synchronize PID state, or initialize with tracking (output = last known good) on takeover |
| Sequence steps | A step may repeat or be skipped | Make step actions idempotent; confirm step completion via field feedback |
| Message instructions and acyclic communications | In-flight transactions are lost | Re-issue after takeover with retry logic |
| Alarm and event buffers | History may be incomplete | Stamp events at source where possible |

**Key Points**

- Treat anything not explicitly synchronized as lost on switchover.
- Make logic idempotent: re-executing the last scan's actions must be harmless.
- Use field feedback (limit switches, status bits) to confirm state, not only internal flags.

### Split-Brain Prevention and Fail-Back

**Split-brain safeguards**

- **Independent sync links**: use at least two physically separate paths, ideally on different cable routes and ports.
- **Tie-breaking**: use a deterministic rule for which unit survives a sync-link failure (for example, the current primary keeps control).
- **Auxiliary arbitration**: some designs use the I/O network, a status line, or a third observer to confirm that the partner is truly down rather than just unreachable.
- **Non-preemption**: after a failed unit returns, it rejoins as backup rather than forcing the role back.

**Fail-back control**

Automatic fail-back to the original primary is rarely desirable because it causes a second, unnecessary role change. If a fault flaps, repeated switchovers can cause **ping-pong** behavior. Use a minimum dwell time after each switchover and block manual switchover until the system is synchronized and healthy.

### Programming for Switchover

Control logic should react to takeover events by initializing controllers, re-arming one-shots, and suppressing nuisance alarms. The names of the takeover indicator and the role flag vary by platform: a first-scan-after-takeover organization block or event, a redundancy-object attribute, or a system status word.

**Example**

```iecst
FUNCTION_BLOCK FB_SwitchoverHandler
VAR_INPUT
    bTakeoverEvent : BOOL;          // Platform event: this CPU just became primary
    bSynchronized  : BOOL;          // Backup is qualified and synchronized
    bCriticalFault : BOOL;          // Aggregated critical fault
    tRecoveryTime  : TIME := T#5s;  // Post-switchover settling window
    tMinDwell      : TIME := T#60s; // Minimum time between role changes
END_VAR
VAR_OUTPUT
    bRecoveryWindow    : BOOL;      // TRUE while settling after takeover
    bAllowManualSwitch : BOOL;      // Interlock for operator-initiated switchover
    bInitControllers   : BOOL;      // One-scan pulse to initialize PID tracking
    udiSwitchovers     : UDINT;     // Count of takeovers observed
END_VAR
VAR
    fbTakeover      : R_TRIG;
    fbRecovery      : TON;
    fbDwell         : TON;
    bRecoveryActive : BOOL;
    bDwellActive    : BOOL;
END_VAR

fbTakeover(CLK := bTakeoverEvent);
bInitControllers := fbTakeover.Q;

IF fbTakeover.Q THEN
    udiSwitchovers  := udiSwitchovers + 1;
    bRecoveryActive := TRUE;
    bDwellActive    := TRUE;
END_IF;

fbRecovery(IN := bRecoveryActive, PT := tRecoveryTime);
IF fbRecovery.Q THEN
    bRecoveryActive := FALSE;
END_IF;

fbDwell(IN := bDwellActive, PT := tMinDwell);
IF fbDwell.Q THEN
    bDwellActive := FALSE;
END_IF;

bRecoveryWindow    := bRecoveryActive;
bAllowManualSwitch := bSynchronized AND NOT bCriticalFault AND NOT bDwellActive;
END_FUNCTION_BLOCK
```

Notes on use:

- The latch variables and timers in this block must reside in memory that is synchronized or retained appropriately for your platform, or the behavior after a switchover will differ from what is shown.
- During `bRecoveryWindow`, typical actions are suppressing communication-loss alarms, holding PID loops in tracking mode, and delaying automatic sequence advances until I/O status is confirmed good.
- `bAllowManualSwitch` should gate any operator or HMI switchover command.

**Output**

An illustrative event log for a primary power loss (timestamps and values are examples only):

```text
12:04:11.400  SYNC    State=Redundant  Primary=CPU_A  Backup=CPU_B  Sync=OK
12:04:11.500  FAULT   CPU_A power lost (t0)
12:04:11.515  DETECT  CPU_B heartbeat missed x3 (t0+15 ms)
12:04:11.520  DECIDE  CPU_B healthy and synchronized -> takeover (t0+20 ms)
12:04:11.530  ROLE    CPU_B = PRIMARY (t0+30 ms)
12:04:11.550  IO      I/O connections established (t0+50 ms)
12:04:11.602  OUTPUT  First scan complete, outputs written (t0+102 ms)
12:04:11.610  APP     TakeoverEvent: recovery window 5 s started, PID tracking init
12:04:16.610  APP     Recovery window ended
12:04:16.610  STATE   System=Solo  Redundancy lost - maintenance required
```

### Maintenance Operations

Hot standby allows many changes without stopping the process. A common rolling-update procedure:

1. Confirm the system is in the Redundant state and healthy.
2. Disqualify or take the backup offline.
3. Apply the change to the backup (firmware update, hardware replacement, program change).
4. Resynchronize the backup: link-up, then update, then Redundant.
5. Perform a controlled manual switchover.
6. Apply the same change to the former primary.
7. Resynchronize and confirm the Redundant state.

Online program changes follow the same principle on some platforms: the change is applied to one unit, validated, and propagated through the synchronization mechanism. Whether a mixed-version pair can operate redundantly during an upgrade depends on the platform and versions. Compatibility rules are strict and are documented by the vendor.

### Platform Comparison

> Terminology and capabilities are version dependent; the table is a conceptual guide, not a specification.

| Platform family | Synchronization approach | Common state or role terms | Notes |
| --- | --- | --- | --- |
| Siemens S7-400H | Event-driven synchronization over dedicated sync modules; both CPUs run the same program | Stop, Startup, Single mode, Link-up, Update, Redundant | Update-phase timing parameters bound communication and cycle delays |
| Siemens S7-1500R/H | Primary/backup pair with synchronization links | RUN-Solo, SYNCUP, RUN-Redundant | Link hardware differs between R and H variants |
| Rockwell ControlLogix redundancy | Redundancy modules and a dedicated link; data cross-loaded from primary to secondary | Primary, Secondary, Synchronized, Disqualified | Redundancy configuration and commands are exposed in a dedicated tool |
| Schneider Modicon M580 Hot Standby | Dedicated Hot Standby link; primary exchanges data with standby each cycle | Primary, Standby, Offline | Command and status registers expose and control redundancy; Ethernet remote I/O is typically used |

### Testing and Validation

A switchover test plan should include at least:

| Test | Method | What to measure |
| --- | --- | --- |
| Primary power loss | Remove power from the primary under load | $T_{switch}$, output glitches, alarms raised |
| Primary CPU fault | Force a major fault or watchdog trip (in a test environment) | Role change, first-scan behavior |
| Single sync link failure | Disconnect one link | System stays redundant on the remaining link; diagnostic raised |
| Dual sync link failure | Disconnect both links | System remains stable with one primary; no split brain |
| Backup failure | Remove the backup | Primary continues; redundancy-lost alarm |
| I/O network break | Break one path in a ring or dual path | Seamless reconfiguration; no output disturbance |
| Simultaneous power-up | Energize both units at once | Deterministic role selection |
| Manual switchover under load | Command from the engineering tool | Bumpless transfer; interlocks enforced |
| Mixed or mismatched config | Load a differing program or firmware version | Link-up rejected; clear diagnostic |
| Repeated switchover | Alternate roles several times | No state drift, no flapping, counters and sequences intact |

**Measurement techniques**

- Toggle a dedicated digital output every scan and capture it with an oscilloscope or logic analyzer. A gap in the pulse train measures the actual output interruption.
- Log timestamped events from both controllers and compare timelines.
- Use analog loopback to verify output continuity.

**Metrics to monitor in production**

- Synchronization status and time spent in non-redundant states (the exposure window).
- Redundant scan time versus solo scan time.
- Switchover count and last switchover reason.
- Sync link error counters and link utilization.

### Availability Impact

For two independent units each with availability $A = \frac{MTBF}{MTBF + MTTR}$, an idealized redundant pair has:

$$A_{sys} = 1 - (1 - A)^2$$

For $A = 0.999$, $A_{sys} = 1 - (0.001)^2 = 0.999999$.

This is an upper bound. Real systems fall short because of imperfect switchover coverage (some faults are not detected or handled correctly), common-cause failures (shared power, shared network, shared software), and exposure time while running non-redundantly after a first failure. Repair time ($MTTR$) matters because the system is vulnerable until the failed unit is repaired and resynchronized.

### Common Pitfalls

- **Oversized synchronized data**: inflates scan time and the transfer time $T_{xfer}$, and may push the update phase past its timing limits.
- **Assuming all data is synchronized**: communication buffers, local variables, and in-flight messages usually are not.
- **Single sync path or shared infrastructure**: one cable, switch, or power feed can defeat the redundancy.
- **Watchdog too tight**: I/O device or actuator watchdogs shorter than $T_{switch}$ cause outputs to drop to fail-safe during takeover.
- **No fail-back policy**: leads to unnecessary role changes or ping-pong.
- **Untested partial failures**: link degradation, intermittent faults, and mixed-version pairs often expose problems that clean power-off tests do not.
- **Ignoring clock alignment**: time-based logic and event sequencing become inconsistent.
- **Treating redundancy as a backup of the program**: redundancy does not replace project backups or change management.
- **Silent loss of redundancy**: a system running solo without an alarm has no failover protection and operators may not know.

### Design Checklist

- [ ] Synchronized data set is minimized and reviewed.
- [ ] Redundant scan time and $T_{switch}$ are calculated and measured.
- [ ] I/O watchdog times exceed worst-case $T_{switch}$ with margin.
- [ ] Two or more independent sync paths are installed.
- [ ] Role arbitration and tie-break rules are documented and tested.
- [ ] Takeover handling logic initializes controllers and re-arms one-shots.
- [ ] Manual switchover is interlocked on synchronization and health.
- [ ] Redundancy-loss alarms are visible and require acknowledgment.
- [ ] Firmware and configuration compatibility rules are documented.
- [ ] Full switchover test matrix is executed at commissioning and after major changes.

**Conclusion**

Synchronization determines what state the backup holds, and switchover determines how quickly and cleanly that state is put to use. Reliable redundancy depends on a minimal and well-chosen synchronized data set, independent synchronization paths, a switchover time budget that fits inside the output path's tolerance, and control logic written to tolerate up to one scan of state lag. Systematic testing, including partial and degraded failures, is what confirms that the design behaves as intended on the specific controller and firmware version in use.

**Related Topics**

- Redundant I/O architectures and discrepancy handling
- Redundant network topologies (ring, parallel redundancy, seamless redundancy)
- Watchdog and fail-safe output configuration on remote I/O devices
- Online program change and rolling firmware upgrade procedures
- Bumpless PID initialization and controller tracking
- Fault-tolerant versus high-availability controller architectures
- Redundancy diagnostics, alarming, and event logging
- Redundancy in safety-instrumented systems (1oo2, 2oo3 voting)
- SCADA and HMI behavior during controller switchover
- Redundancy validation and acceptance testing (FAT/SAT)
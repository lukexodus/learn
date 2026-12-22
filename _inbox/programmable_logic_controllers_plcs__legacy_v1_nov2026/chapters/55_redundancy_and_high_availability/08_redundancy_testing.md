## Redundancy Testing


### Overview

Redundancy testing is the structured process of proving that a redundant PLC-based system detects faults, tolerates them, recovers from them, and reports them as designed. A redundant architecture that has never been exercised under realistic fault conditions is an unverified assumption. Most redundancy failures found in the field trace back to untested paths: a dormant fault in the standby unit, a watchdog shorter than the switchover time, a synchronization link that was never disconnected during commissioning, or alarm logic that stays silent when redundancy is lost.

Testing serves four purposes:

- **Verification**: confirm the implementation meets the specified recovery time, output behavior, and diagnostic requirements.
- **Validation**: confirm the system protects the actual process, with real I/O, real loads, and real operators.
- **Discovery**: expose latent faults, design weaknesses, and hidden single points of failure.
- **Baseline**: record measured switchover times, scan times, and alarm behavior so that later regressions can be detected.

**Terminology refresher**

- **Switchover**: the role change in which the backup controller (or server, or network path) becomes the controlling element, either automatically after a fault or manually on command.
- **Fault injection**: deliberately introducing a failure (removing power, cutting a cable, forcing a fault) to observe system response.
- **Latent (dormant) fault**: a failure in a redundant element that is invisible during normal operation and silently removes redundancy until it is exercised or diagnosed.
- **Proof test**: a periodic functional test designed to reveal undetected dangerous failures, typically in safety instrumented functions.
- **FAT / SAT**: factory acceptance test and site acceptance test, the two main formal test stages for a delivered control system.
- **Bumpless transfer**: a role change that causes no observable disturbance on outputs or the process.
- **Split brain**: both redundant elements believe they are in control and drive outputs at the same time.
- **Recovery Time Objective (RTO)**: the maximum tolerable time for a function to be restored after a fault.

> Test procedures, diagnostic names, and acceptable fault-injection methods differ between vendors, product families, and firmware versions. Always follow the manufacturer's manual and safety instructions for the exact hardware, and perform destructive or hazardous tests only under an approved plan.

### Test Strategy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360" width="700" height="360" role="img">
<title>Redundancy Test Lifecycle (svg_diagram)</title>
<rect x="0" y="0" width="700" height="360" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Redundancy Test Lifecycle (svg_diagram)</text>
<rect x="30" y="55" width="140" height="60" rx="6" fill="#d6ecff" stroke="#333333" />
<text x="100" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Design Review</text>
<text x="100" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Requirements, FMEA</text>
<rect x="200" y="55" width="140" height="60" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="270" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Simulation</text>
<text x="270" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Logic and states</text>
<rect x="370" y="55" width="140" height="60" rx="6" fill="#fff2cc" stroke="#333333" />
<text x="440" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">FAT</text>
<text x="440" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Full fault matrix</text>
<rect x="540" y="55" width="140" height="60" rx="6" fill="#fce4d6" stroke="#333333" />
<text x="610" y="82" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">SAT</text>
<text x="610" y="100" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Site-safe subset</text>
<line x1="170" y1="85" x2="200" y2="85" stroke="#333333" stroke-width="2" />
<line x1="340" y1="85" x2="370" y2="85" stroke="#333333" stroke-width="2" />
<line x1="510" y1="85" x2="540" y2="85" stroke="#333333" stroke-width="2" />
<line x1="610" y1="115" x2="610" y2="160" stroke="#333333" stroke-width="2" />
<rect x="470" y="160" width="210" height="60" rx="6" fill="#f4d9f4" stroke="#333333" />
<text x="575" y="187" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Operation</text>
<text x="575" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Monitoring, periodic tests</text>
<line x1="470" y1="190" x2="400" y2="190" stroke="#333333" stroke-width="2" />
<rect x="190" y="160" width="210" height="60" rx="6" fill="#ededed" stroke="#333333" />
<text x="295" y="187" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Change Management</text>
<text x="295" y="205" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Regression tests</text>
<line x1="190" y1="190" x2="100" y2="190" stroke="#333333" stroke-width="2" />
<line x1="100" y1="190" x2="100" y2="115" stroke="#333333" stroke-width="2" stroke-dasharray="5,4" />
<text x="350" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Re-test after every firmware, configuration, program, or network change</text>
<text x="350" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Failures found at later stages are costlier: test early, repeat after changes</text>
</svg>

#### Test Stages

| Stage | Environment | Typical scope | Fault injection allowed |
| --- | --- | --- | --- |
| Design review | Documents | Requirements trace, FMEA/FMEDA, single-point-of-failure review | None (analytical) |
| Simulation / offline | Simulator, emulated controllers | State machines, takeover logic, alarm logic, command handling | Fully (software faults) |
| FAT | Vendor or integrator facility with real hardware and simulated process | Full fault matrix, timing measurements, destructive tests | Extensive, with real hardware faults |
| SAT | Installed plant | Subset that is safe with the real process, end-to-end I/O and network paths | Limited and controlled |
| Commissioning under load | Plant at production or near-production conditions | Switchover under load, performance, operator procedures | Planned and approved only |
| Periodic / proof testing | Operating plant | Verification of latent functions, spare readiness, alarms | Scheduled and risk-assessed |
| Regression | Any of the above | Re-test after changes | Per change impact |

#### Defining Test Objectives and Acceptance Criteria

Every test needs a measurable pass criterion derived from requirements. Typical criteria:

| Parameter | Example criterion (illustrative) | Source |
| --- | --- | --- |
| Controller switchover time | Less than the I/O device watchdog with at least 20% margin | Process and I/O requirements |
| Output disturbance | No output deviation beyond a defined band | Process tolerance |
| Supervisory failover time | Operators see current data within a defined time | Operational requirement |
| Network recovery time | Within the budget allocated to the network | Time budget |
| Alarm behavior | Redundancy-lost alarm within a defined time, no alarm flood | Alarm philosophy |
| Data integrity | No lost or duplicated commands, no history gaps beyond a limit | Application requirements |
| Re-synchronization | Returns to redundant state automatically or by documented step | Vendor and site procedure |

**Key Points**

- A test without a quantitative or clearly observable pass criterion cannot fail, and therefore proves little.
- Derive criteria from the process tolerance, not from the vendor's best-case figures.
- Test the system as a whole loop: sensor to actuator, including power, network, and supervisory layers.

### Test Planning

#### Risk Assessment Before Testing

Fault injection on a live plant can itself cause an upset. Before any test:

1. Identify the credible worst-case outcome if the test fails (for example, a valve driven to an unsafe position).
2. Confirm that the process is in a safe state or isolated for the test, or that the hazard is acceptably controlled.
3. Obtain required permits, isolations, and management-of-change approvals.
4. Ensure operators are briefed and able to take manual control.
5. Define abort criteria and a rollback procedure.
6. Keep safety-instrumented functions in an approved bypass state only per site procedure, with compensating measures, and restore them afterward.

#### Test Matrix

A fault matrix enumerates every credible single fault, and selected combinations, for each layer. Build it from the FMEA and the single-point-of-failure review.

| ID | Layer | Fault injected | Expected response | Pass criterion |
| --- | --- | --- | --- | --- |
| P-01 | Power | Remove feed A to a redundant supply | Supply alarm, no load disturbance | Zero dropout, alarm within spec |
| P-02 | Power | Trip one redundant power supply | Redundancy module carries load | Bus voltage within limits |
| C-01 | Controller | Remove power from primary | Backup becomes primary | Switchover less than limit |
| C-02 | Controller | Force major fault or watchdog trip on primary (test system) | Role change, first-scan handling executes | Outputs within band |
| C-03 | Controller | Remove backup | Primary continues, redundancy-lost alarm | No process effect |
| C-04 | Controller | Disconnect one synchronization link | System stays redundant on remaining link | Link alarm, no role change |
| C-05 | Controller | Disconnect all synchronization links | One controller remains primary, no split brain | Exactly one primary |
| C-06 | Controller | Power up both controllers simultaneously | Deterministic role selection | Same result over repeated trials |
| C-07 | Controller | Load mismatched firmware or program on backup | Link-up rejected with diagnostic | System does not enter redundant state |
| I-01 | I/O | Open and short one input channel | Diagnostic detects, safe value used | Alarm, selected value correct |
| I-02 | I/O | Fail one of a redundant input pair | Remaining channel used | No disturbance |
| I-03 | I/O | Fail an output module or channel | Redundant stage or safe state | Defined output behavior |
| N-01 | Network | Break one path in a ring | Ring reconfigures | Recovery within budget |
| N-02 | Network | Fail one switch of a dual network | Traffic continues on other path | No data loss beyond spec |
| N-03 | Network | Remove a dual-homed node's primary link | Node uses second link | Connection stays up |
| S-01 | Supervisory | Power off active SCADA server | Standby promoted, clients reconnect | Failover within limit |
| S-02 | Supervisory | Stop SCADA service only | Standby detects software failure | Promotion occurs |
| S-03 | Supervisory | Partition servers from each other | One active server only | No split brain, no duplicate writes |
| F-01 | Field | Offset or fail one of three transmitters | Median selection masks fault | Discrepancy alarm, correct value |
| F-02 | Field | Fail duty pump to run | Standby starts | Flow restored within limit |
| X-01 | Combined | Primary controller fault during network reconfiguration | Behavior per degraded-mode design | System reaches defined state |

#### Test Case Template

Use a consistent template so that results are reproducible and auditable.

| Field | Content |
| --- | --- |
| Test ID and title | Unique reference |
| Requirement reference | Trace to specification clause |
| Objective | What is being proven |
| Preconditions | Operating state, redundancy state, process mode, simulation status |
| Equipment and tools | Test instruments, loggers, software versions |
| Procedure | Numbered steps, including how the fault is injected |
| Expected result | Observable outcome and numeric limits |
| Safety notes | Hazards, isolations, abort criteria |
| Restoration steps | How to return to the baseline state |
| Result and evidence | Pass or fail, measured values, log excerpts |
| Tester and date | Signatures or identifiers |

### Fault Injection Techniques

| Technique | Realism | Risk | Typical use |
| --- | --- | --- | --- |
| Power removal (switch off feed or unit) | High | Medium | Controller and supply loss |
| Cable pull / link disconnect | High | Low to medium | Network, sync link, field wiring faults |
| Port disable or interface shutdown | Medium | Low | Network faults without touching cabling |
| Vendor test commands (manual switchover, force stop, disqualify) | Medium | Low | Role changes and mode changes |
| Software fault forcing (force a watchdog, illegal state, overrun) | Medium | Medium | Test systems only |
| Simulated signals (injected values, forced quality bits) | Medium | Low | Input and sensor logic |
| Network impairment (delay, loss, jitter via a test appliance) | High | Low | Degraded network behavior |
| Resource exhaustion (CPU or memory load) | Medium | Medium | Scan-time and heartbeat tolerance |
| Hardware fault injection (shorted or open test loops) | High | Medium | I/O diagnostics |

Guidelines:

- Prefer physical faults (power, cable) for validation because they reflect real failures. Use software methods to reach states that physical tests cannot reach safely.
- Inject faults one at a time first. Add combinations only after single faults pass.
- Restore each fault and confirm full re-synchronization before starting the next test, otherwise tests contaminate each other.
- Do not use forced values on safety functions unless the approved procedure and safety manual allow it.

### Measurement and Instrumentation

Reliable timing figures need independent measurement. Do not rely only on controller-reported statistics, because they may exclude the portions of the interruption that matter to the process.

| Method | What it measures | Notes |
| --- | --- | --- |
| Toggling output with oscilloscope or logic analyzer | Actual output interruption during switchover | A digital output toggled every scan shows a gap in the pulse train. The gap length is the measured disturbance. |
| Analog loopback to a recorder | Output continuity and glitch size | Measures value deviation, not only timing |
| Network packet capture (mirror port) | Network recovery time, heartbeat behavior | Time-sync captures from several points |
| Controller and server event logs | Role change timeline | Requires synchronized clocks |
| Sequence-of-events (SOE) recording | Millisecond-level ordering of events | Use time-stamped-at-source modules where available |
| Scan time and diagnostic buffers | Redundant scan time, update-phase delays | Compare solo and redundant values |
| Operator station observation | Perceived failover and client reconnect time | Stopwatch or screen recording |
| Process historian trends | Process-level effect | Use high-resolution logging during tests |

**Measuring switchover with a toggling output**

For a scan time $T_{scan}$, a heartbeat output toggles every scan, producing a square wave of period $2T_{scan}$. During switchover, the interval between the last edge from the old primary and the first edge from the new primary gives the interruption:

$$T_{gap} = t_{first\ new} - t_{last\ old}$$

The measured value should be compared to the budget:

$$T_{gap} < T_{wd} - T_{margin}$$

where $T_{wd}$ is the shortest watchdog or tolerance in the output path and $T_{margin}$ is the required safety margin.

**Example**

An engineer toggles `bHeartbeat` each scan with $T_{scan} = 40$ ms. Over 20 test switchovers, the measured gaps are recorded. The device watchdog is 128 ms, and the required margin is 20%, so the limit is $0.8 \times 128 = 102.4$ ms.

| Statistic | Value (ms, illustrative) |
| --- | --- |
| Minimum | 78 |
| Mean | 92 |
| Maximum | 108 |

The maximum of 108 ms exceeds the limit of 102.4 ms. The test fails even though the mean passes. A sound analysis uses the worst case, not the average, and investigates the cause (for example, a slow I/O reconnection) before accepting the design.

#### Statistical Treatment of Repeated Tests

Switchover time varies with scan phase, load, and network conditions. A single successful trial is weak evidence. Use repeated trials and report distribution, not only the mean.

For $n$ trials with samples $x_i$:

$$\bar{x} = \frac{1}{n}\sum_{i=1}^{n} x_i$$



$$s = \sqrt{\frac{1}{n-1}\sum_{i=1}^{n}(x_i - \bar{x})^2}$$

A practical upper estimate for acceptance is the observed maximum, or a limit such as $\bar{x} + 3s$ provided the distribution is roughly normal and the sample is large enough [Inference: switchover times often have long tails or discrete clusters, so a normal assumption may understate the worst case; confirm with the observed maximum].

For a success-rate claim, if $n$ trials all pass with zero failures, a one-sided confidence bound on the failure probability $p$ at confidence $C$ follows from:

$$p_{upper} = 1 - (1 - C)^{1/n}$$

**Example**

With $n = 30$ clean trials and $C = 0.95$:

$$p_{upper} = 1 - 0.05^{1/30} = 1 - e^{\ln(0.05)/30} \approx 0.095$$

Thirty passes only support a claim that the failure probability is below about 9.5% at 95% confidence. Demonstrating a very low failure probability by testing alone requires a very large number of trials, which is why analysis (FMEA, FMEDA) and diagnostics complement testing.

### Controller Redundancy Tests

#### Role Arbitration and Startup

| Test | Procedure | Expected result |
| --- | --- | --- |
| Cold start of both units | Apply power to both simultaneously, repeat several times | Exactly one primary every time, same unit or a documented rule |
| Staggered start | Start one unit, then the second after a delay | First unit becomes primary, second joins as backup |
| Start with partner absent | Power one unit alone | Unit runs in solo mode, raises a redundancy-lost diagnostic |
| Start with mismatched program | Different program or configuration on each unit | Link-up refused or the update path synchronizes per vendor rules |
| Start with mismatched firmware | Different firmware versions | Behavior per vendor compatibility rules, with a clear diagnostic |

#### Synchronization Behavior

| Test | What to observe |
| --- | --- |
| Normal synchronization | Redundant state reached, solo and redundant scan times recorded |
| Update phase under load | Maximum scan extension and communication delay during resynchronization |
| Large data load | Behavior when the synchronized data set is at its maximum |
| Single link failure | System remains redundant on the remaining link, alarm raised |
| All links failed | One primary only, backup does not take outputs |
| Link returns | Automatic re-synchronization, no role change |
| Program download and online change | Change propagates, system returns to redundant state, no process upset |

#### Switchover Tests

```mermaid
flowchart TD
    A[Confirm redundant and healthy state] --> B[Start measurement: oscilloscope, loggers, trends]
    B --> C[Inject fault into primary]
    C --> D[Observe role change]
    D --> E{Outputs within band?}
    E -- No --> F[Record failure, analyze timing and configuration]
    E -- Yes --> G[Check first-scan handling and alarms]
    G --> H[Restore failed unit]
    H --> I[Wait for re-synchronization]
    I --> J{Redundant state restored?}
    J -- No --> F
    J -- Yes --> K[Record result and repeat in other direction]
```

Run switchovers in both directions (A to B and B to A) because asymmetries in hardware, wiring, or configuration are common. For each fault type, verify:

- Switchover time against the budget.
- Output behavior on digital and analog outputs.
- Counters, timers, one-shots, PID outputs, and sequence states after takeover.
- Communication to HMI, SCADA, and peer controllers.
- Event log content, alarm generation, and timestamps.
- That the failed unit rejoins as backup and does not force a second role change.

#### Switchover Fault Types

| Fault | Typical method | Notes |
| --- | --- | --- |
| Power loss | Switch off or remove feed | Closest to real failure, includes power-fail detection path |
| CPU stop | Mode change to STOP through the engineering tool | Tests a controlled role change |
| Watchdog or major fault | Test system only, forced fault | Tests fault handling path |
| Rack or backplane fault | Hardware removal (if supported and safe) | Vendor-specific |
| Memory fault | Not injected on live hardware | Rely on vendor diagnostics and certification |
| Manual switchover | Command from tool or HMI | Verify interlock logic and bumpless behavior |

#### Verification Logic for Takeover Behavior

Control logic that reacts to a takeover should be tested directly. The following example monitors the takeover event and records timing evidence that can be reviewed after a test.

**Example**

```iecst
FUNCTION_BLOCK FB_SwitchoverTestRecorder
VAR_INPUT
    bTakeoverEvent : BOOL;     // Platform event: this CPU just became primary
    bRedundant     : BOOL;     // System is in the redundant state
    udiTimeMs      : UDINT;    // Free-running millisecond counter
    udiHeartbeat   : UDINT;    // Scan counter incremented every scan
END_VAR
VAR_OUTPUT
    udiLastGapScans  : UDINT;  // Scans missed during the last takeover
    udiTakeoverCount : UDINT;
    udiLastRecoveryMs : UDINT; // Time from takeover to redundant state restored
    bRecording       : BOOL;
END_VAR
VAR
    fbTakeover : R_TRIG;
    fbRedundantRise : R_TRIG;
    udiStartMs : UDINT;
END_VAR

fbTakeover(CLK := bTakeoverEvent);
fbRedundantRise(CLK := bRedundant);

IF fbTakeover.Q THEN
    udiTakeoverCount := udiTakeoverCount + 1;
    udiStartMs := udiTimeMs;
    bRecording := TRUE;
END_IF;

// Time until the pair is redundant again
IF bRecording AND fbRedundantRise.Q THEN
    udiLastRecoveryMs := udiTimeMs - udiStartMs;
    bRecording := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

Notes on use:

- This block records only what the program can observe. It does not replace independent measurement of the output gap with an oscilloscope.
- Variables that must survive the switchover (counts, last values) need to be in synchronized or retained memory for your platform, or the record is lost when the role changes. Behavior depends on the controller and firmware.
- The unsigned time subtraction handles counter rollover correctly when both values are unsigned of the same width.

### Input, Output, and Field Redundancy Tests

| Test | Method | Expected result |
| --- | --- | --- |
| Sensor disagreement | Inject an offset on one of two or three transmitters (simulator or calibrator) | Deviation alarm after the configured delay, median or healthy selection correct |
| Sensor stuck-at | Freeze one signal | Rate-of-change or comparison diagnostic detects |
| Wire break and short | Open and short a 4-20 mA loop on a test input | Module diagnostics flag, logic uses safe value |
| Loop current limits | Drive outside the NAMUR-style limits | Quality bit goes bad, value not used |
| Redundant input module failure | Remove one module of a pair | Other module supplies value, maintenance alarm |
| Output fail-safe | Remove controller or network | Outputs move to configured safe or hold state within the watchdog time |
| Output readback | Disconnect an output load | Readback mismatch alarm |
| Duty/standby actuator | Prevent the duty pump or valve from proving | Standby starts after prove time, fail-to-run alarm |
| Voting discrepancy | Fail one input in a 2oo3 group | Voter masks the failure, discrepancy alarm raised |

**Example: verifying a median-select response**

| Step | Input 1 | Input 2 | Input 3 | Expected selected value | Expected alarms |
| --- | --- | --- | --- | --- | --- |
| 1 | 50.0 | 50.1 | 49.9 | 50.0 | None |
| 2 | 50.0 | 50.1 | 58.0 | 50.1 | Discrepancy on input 3 |
| 3 | 50.0 | 50.1 | wire break | 50.05 (average of two) | Degraded |
| 4 | wire break | wire break | 50.0 | 50.0 | Degraded, no redundancy |
| 5 | wire break | wire break | wire break | Safe value | Fault |

Executing each row with a simulator and recording the actual outcome confirms both the selection logic and the alarm behavior.

### Network Redundancy Tests

| Test | Method | Measurement |
| --- | --- | --- |
| Ring break | Disconnect a ring link under traffic | Recovery time from packet capture or from a cyclic data loss counter |
| Ring restoration | Reconnect the link | Check for a second disturbance during reconvergence |
| Switch failure | Power off a switch | Alternate path takes traffic |
| Dual-homed node | Remove one NIC link on a server or PLC | Connection retained or restored within limit |
| PRP / HSR path loss | Remove one LAN | Zero recovery time, duplicate discard counters increase |
| Broadcast and multicast storm tolerance | Inject traffic with a test tool | Redundancy protocol stability |
| Latency and loss | Apply impairments with a network emulator | Heartbeats and I/O connections remain stable within spec |
| Worst-case convergence | Fail the link farthest from the root or manager | Largest recovery time recorded |

**Network recovery budget**

$$T_{net} + T_{ctrl} + T_{app} < T_{wd}$$

where $T_{net}$ is network reconvergence, $T_{ctrl}$ is controller reaction, $T_{app}$ is application recovery, and $T_{wd}$ is the tolerance of the output device or process. If an I/O device uses a connection timeout of $k$ times the cycle time $T_{cyc}$, then:

$$T_{wd} = k \cdot T_{cyc}$$

**Example**

With $T_{cyc} = 8$ ms and $k = 8$, the watchdog is 64 ms. If ring reconvergence measures 45 ms and controller reaction takes 20 ms, the sum of 65 ms already exceeds the budget before application recovery. The fix could be a larger watchdog factor, a faster ring protocol, or a design that avoids the reconvergence event in the output path.

Also verify that a failed network path is **visible**. Break one path and confirm that a diagnostic alarm appears. Without it, the first failure goes unnoticed and the second causes an outage.

### Supervisory (HMI and SCADA) Redundancy Tests

| Test | Method | Verify |
| --- | --- | --- |
| Active server power loss | Remove power | Standby promotes, clients reconnect, measure total time |
| Application crash | Terminate the SCADA process | Detection and promotion on software failure |
| Service hang | Suspend the process | Heartbeat timeout behavior |
| Partition | Disconnect both server-to-server paths | One active server only, no duplicate writes |
| Active server loses PLC network | Disconnect its control-network port | Role handed over or writes fenced |
| Alarm continuity | Hold active and acknowledged alarms, fail over | State preserved, no flood |
| Command in flight | Issue a command and fail over immediately | Executes at most once |
| History continuity | Fail over during logging | No gaps beyond the specified limit, backfill works |
| Resynchronization after long outage | Keep a node offline for hours, then return it | Configuration, alarms, history reconcile |
| Client behavior | Fail over with many clients connected | Reconnect time, re-authentication, session loss |
| Redundancy status display | Observe operator screens during failures | Status visible, alarms raised |

**Example: command-once test**

| Step | Action | Expected |
| --- | --- | --- |
| 1 | Issue a start command with ID 1001 and fail over the server within 100 ms | PLC executes the command no more than once |
| 2 | New active server checks the PLC acknowledgment ID | If ID 1001 is acknowledged, no resend |
| 3 | Repeat 50 times with varied timing | Zero double executions and zero silent losses |

The timing offset between command and fault should be varied across a range, because the dangerous window is narrow and specific.

### Power and Environmental Tests

| Test | Method | Expected result |
| --- | --- | --- |
| Single feed loss | Open one feed breaker (with approval) | Load stays powered, alarm raised |
| Supply failure | Remove a redundant supply | Redundancy module isolates it, alarm |
| UPS transfer | Remove the mains to the UPS | Seamless transfer, runtime measured |
| Brownout | Reduce supply voltage with a programmable source (FAT) | Controllers ride through or fail safe per design |
| Restart after black-out | Remove all power and restore | Controlled startup, no unintended outputs, correct role selection |
| Cabinet temperature | Simulate high temperature signal or block cooling in FAT | Alarm and derating behavior |
| Ground and EMC checks | Inspection and measurement | Within specification |

The **black-out restart** test is often skipped but frequently reveals errors in startup sequencing, output initial states, and role arbitration.

### Software and Logic Tests

Redundant hardware executes identical logic, so a software defect usually fails both units together. Test the logic explicitly.

| Test | Method | Expected |
| --- | --- | --- |
| State machine completeness | Force each state and invalid state values in simulation | Illegal values route to a safe state |
| Timeout handling | Withhold feedback signals | Timeouts trigger faults and defined recovery |
| Initialization paths | Cold start, warm start, switchover first scan | Variables initialized to safe values |
| Retentive and synchronized data | Verify which variables survive each event | Matches the design |
| Communication quality handling | Set bad quality or stale data | Consumers use safe value, raise alarm |
| Edge detection across switchover | Create a transition just before the fault | No missed or double actions |
| Scan overrun | Create load in a test system | Watchdog and degraded behavior as designed |

### Combined and Multiple Fault Tests

Single-fault tolerance is the baseline. Combined fault tests check the behavior defined for degraded operation and expose coupling.

| Scenario | Example | What it reveals |
| --- | --- | --- |
| Fault during repair | Fail the primary while the backup is resynchronizing | Behavior in update phase |
| Fault during network reconvergence | Fail a controller while the ring reconfigures | Timing stack-up |
| Second fault in degraded mode | Run on one controller and then lose a supply | Degraded-mode handling |
| Common-cause simulation | Remove shared power or a shared switch | Hidden dependencies |
| Cascading restart | Fail both servers in sequence | Recovery from total supervision loss |
| PLC and SCADA failover together | Fail the PLC primary and the active server | Compound recovery time |

Not every combination is practical to test physically. Use the FMEA and fault tree results to choose combinations with credible probability or severe consequence, and analyze the rest on paper.

### Maintenance, Spares, and Rolling Update Tests

| Test | Procedure | Pass criterion |
| --- | --- | --- |
| Hot replacement | Replace a failed module or backup controller online | Re-synchronization without process disturbance |
| Spare readiness | Install spares in a test rack with matching firmware | Spare reaches the redundant state |
| Rolling firmware upgrade | Upgrade the backup, switchover, upgrade the former primary | No loss of control, compatibility rules observed |
| Online program change | Apply a change through the redundancy mechanism | Both units hold identical programs, no upset |
| Backup and restore | Restore a unit from a backup image | Configuration and program match, link-up succeeds |
| Procedure rehearsal | Operators and technicians follow the written procedure | Procedure is complete and correct |

### Latent Fault Detection and Proof Testing

Redundancy hides single failures from the process, which is why a failure in the standby element can persist unnoticed. Two control measures apply:

1. **Online diagnostics** that detect and alarm failures in the standby path.
2. **Periodic proof tests** that exercise functions that diagnostics cannot cover.

The effect of the test interval on the average probability of failure on demand for a single channel is approximately:

$$PFD_{avg} \approx \lambda_{DU}\,\frac{T_{proof}}{2}$$

where $\lambda_{DU}$ is the rate of dangerous undetected failures and $T_{proof}$ is the proof test interval.

**Example**

For $\lambda_{DU} = 2 \times 10^{-6}$ per hour:

| $T_{proof}$ | $PFD_{avg}$ |
| --- | --- |
| 1 year (8,760 h) | $8.8 \times 10^{-3}$ |
| 2 years (17,520 h) | $1.8 \times 10^{-2}$ |
| 6 months (4,380 h) | $4.4 \times 10^{-3}$ |

Doubling the interval doubles the unavailability in this simplified model. A proof test that is only 90% effective leaves part of the failures undetected, so the effective residual failure rate must be accounted for in a full IEC 61508 or IEC 61511 calculation. Use the formulas and values in the applicable standard and vendor safety manual for any certified figure.

**Typical proof test content for redundant elements**

- Exercise each redundant output and final element, including bypass paths and standby actuators.
- Trigger a controlled manual switchover and verify normal operation on the former backup.
- Test each power supply of a redundant pair by isolating it individually.
- Verify each alarm, including redundancy-lost and discrepancy alarms, reaches the operator.
- Verify the response of device watchdogs by interrupting the controller connection under controlled conditions.
- Inspect and test the physical condition of cabling, terminals, and batteries.

### Documentation and Evidence

| Record | Content |
| --- | --- |
| Test plan | Scope, risk assessment, schedule, roles |
| Test procedures | Step-by-step instructions with limits |
| Test results | Measured values, screenshots, log files, oscilloscope captures |
| Deviation log | Failed tests, causes, corrective action, re-test result |
| As-tested configuration | Firmware versions, program checksums, network settings, parameters |
| Sign-off | Approval by responsible parties |
| Periodic test records | Dates, results, next due date |

Link each result to the exact configuration under test. A passing result is valid only for the configuration that was tested. Behavior can change with firmware versions, parameter changes, and added traffic.

### Common Pitfalls

- **Testing only the happy path**: controlled manual switchovers succeed, but power-loss and network-fault switchovers are never tried.
- **Single trial acceptance**: one good switchover is accepted without repetition or worst-case analysis.
- **Testing in one direction only**: A to B works, B to A is never checked.
- **Unloaded testing**: switchover tested with a small program and no network traffic, then deployed under full load.
- **Measuring with the system under test**: timing taken only from controller counters instead of independent instruments.
- **Ignoring the standby's health**: no test confirms that the backup is actually capable of taking over.
- **Silent loss of redundancy**: no verification that loss of a redundant element produces an alarm.
- **Contaminated test sequences**: the next test begins before re-synchronization completes.
- **Skipping the black-out restart test**: startup, output initialization, and role arbitration issues remain hidden.
- **No regression testing**: firmware, configuration, or program changes are applied without re-running the relevant fault tests.
- **Overlooking shared dependencies**: tests remove one component at a time but never the shared switch, power feed, time server, or license server.
- **Unsafe fault injection**: a test causes a process upset because abort criteria, isolations, or operator briefing were missing.
- **Stale proof tests**: tests are scheduled in the calculation but skipped in practice.

### Test Readiness Checklist

- [ ] Requirements and acceptance criteria are written with numeric limits.
- [ ] Fault matrix is derived from FMEA/FMEDA and the single-point-of-failure review.
- [ ] Risk assessment, permits, isolations, and abort criteria are approved.
- [ ] Independent measurement equipment is set up and time-synchronized.
- [ ] Firmware, program, and configuration versions are recorded.
- [ ] Baseline performance (solo and redundant scan times, traffic) is captured.
- [ ] Each fault type is tested in both directions and repeated enough times to see the worst case.
- [ ] Alarms, event logs, and operator displays are verified for each fault.
- [ ] Combined fault and black-out restart tests are included.
- [ ] Restoration and re-synchronization are confirmed after every test.
- [ ] Failures are logged, corrected, and re-tested.
- [ ] Proof test intervals and procedures are defined for operation.
- [ ] Regression test scope is defined for future changes.

**Conclusion**

Redundancy testing converts a design intention into verified behavior. A sound program combines a fault matrix derived from failure analysis, quantitative acceptance criteria tied to the process tolerance, independent measurement of switchover and recovery times, repeated trials in both directions, and explicit checks that every lost redundancy is alarmed to operators. Testing must continue after commissioning through proof tests, rehearsed maintenance procedures, and regression tests after each change, because latent faults accumulate and configurations drift. Results are valid only for the specific hardware, firmware, and configuration that was tested.

**Related Topics**

- Synchronization and switchover behavior in redundant PLC pairs
- Redundant HMI and SCADA server failover behavior
- Fault tolerant system design and FMEA/FMEDA analysis
- Factory and site acceptance testing procedures for control systems
- Proof testing and SIL verification for safety instrumented functions
- Network redundancy protocols (RSTP, PRP, HSR) and recovery time measurement
- Sequence-of-events recording and time synchronization (NTP, PTP)
- Watchdog and fail-safe output configuration on remote I/O devices
- Simulation and digital twin environments for control system testing
- Change management and regression testing for control systems
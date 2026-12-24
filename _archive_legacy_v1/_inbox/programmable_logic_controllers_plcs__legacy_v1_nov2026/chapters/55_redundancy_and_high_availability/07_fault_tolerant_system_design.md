## Fault Tolerant System Design


### Overview

A fault tolerant system continues to deliver its required function, possibly at reduced capability, when one or more internal components fail. In PLC-based automation, fault tolerance spans sensors, input/output (I/O) modules, controllers, power supplies, communication networks, supervisory systems, and the application logic itself. The goal is to prevent a single fault from causing a process upset, a safety hazard, or unplanned downtime.

**Terminology refresher**

- **Fault**: an abnormal condition in a component (for example, a short circuit, a stuck contact, or a corrupted memory cell). A fault may be latent until exercised.
- **Error**: the incorrect internal state that results when a fault is activated.
- **Failure**: the externally visible deviation from the required service caused by an error.
- **Reliability**: the probability that a system performs its function without failure for a specified time under stated conditions.
- **Availability**: the fraction of time a system is able to perform its function, $A = \frac{MTBF}{MTBF + MTTR}$.
- **MTBF / MTTR**: mean time between failures, and mean time to repair.
- **Single point of failure (SPOF)**: a component whose failure alone causes loss of the system function.
- **Fault tolerance vs. high availability**: fault tolerance targets continued operation with no interruption through masking (for example, lockstep or voting), whereas high availability accepts a brief, bounded interruption during recovery (for example, a hot standby switchover).
- **Fail-safe**: on failure, the system moves to a state that does not create a hazard. A system can be fail-safe without being fault tolerant.
- **Diagnostic coverage (DC)**: the fraction of dangerous failures that are detected by diagnostics.
- **Common cause failure (CCF)**: a single event or shared weakness that defeats multiple redundant channels at once.

> Terminology, architectures, and diagnostics differ between vendors, product families, and firmware versions. Verify against the documentation for the exact hardware and safety standards that apply to your project.

### Fault Tolerance Principles

Fault tolerant design rests on a small set of principles that are applied at every layer.

| Principle | Description | PLC example |
| --- | --- | --- |
| Redundancy | Extra resources beyond the minimum required | Duplicate power supplies, dual controllers |
| Diversity | Different implementations to avoid shared defects | Different sensor technologies or different software teams |
| Isolation | Faults are confined to a limited region | Galvanic isolation, separate power domains, segmented networks |
| Detection | Faults are discovered quickly | Watchdogs, diagnostics, range checks, heartbeat |
| Masking | The effect of a fault is hidden from the process | Voting, error-correcting memory |
| Recovery | The system returns to normal or safe operation | Switchover, retry, restart, repair |
| Graceful degradation | Reduced function is preferred to total loss | Run with one drive out, fall back to local control |
| Fail-safe defaults | Failure drives outputs to a safe state | De-energize-to-trip outputs, safe-state I/O parameters |

**Key Points**

- Fault tolerance is a systematic property of the whole loop: sensor, input, logic, output, actuator, power, and network. A redundant controller does not help if a single sensor or single power feed can stop the process.
- Every added redundancy element adds complexity, failure modes of its own, and maintenance burden. Redundancy that is never tested often fails when needed.
- Detection is as important as redundancy. An undetected failure of one half of a redundant pair leaves a single point of failure without anyone knowing.

### Fault Tolerance Layers

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420" width="700" height="420" role="img">
<title>Fault Tolerance Layers in a PLC Loop (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" stroke="#999999" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">Fault Tolerance Layers in a PLC Loop (svg_diagram)</text>
<rect x="40" y="45" width="620" height="44" rx="6" fill="#f4d9f4" stroke="#333333" />
<text x="350" y="72" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Supervisory: redundant SCADA/HMI servers, historian store-and-forward</text>
<rect x="40" y="99" width="620" height="44" rx="6" fill="#fff2cc" stroke="#333333" />
<text x="350" y="126" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Network: dual paths, ring (RSTP), PRP/HSR, segmentation</text>
<rect x="40" y="153" width="620" height="44" rx="6" fill="#d6ecff" stroke="#333333" />
<text x="350" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Controller: hot standby pair, watchdog, ECC memory, diagnostics</text>
<rect x="40" y="207" width="620" height="44" rx="6" fill="#e2f0d9" stroke="#333333" />
<text x="350" y="234" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">I/O: redundant modules, channel diagnostics, safe-state parameters</text>
<rect x="40" y="261" width="620" height="44" rx="6" fill="#fce4d6" stroke="#333333" />
<text x="350" y="288" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Field: redundant sensors with voting, dual valves, bypass or manual override</text>
<rect x="40" y="315" width="620" height="44" rx="6" fill="#ededed" stroke="#333333" />
<text x="350" y="342" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Power: dual feeds, redundant supplies with diode/redundancy modules, UPS</text>
<text x="350" y="388" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555555">Each layer needs its own detection and redundancy; weakest layer sets overall tolerance</text>
</svg>

### Fault Models

A design is only as good as the fault model it assumes. Common models:

| Fault model | Behavior | Typical cause | Difficulty to tolerate |
| --- | --- | --- | --- |
| Fail-stop (crash) | Component halts and stays silent | Power loss, hardware death | Low: detected by missing heartbeat |
| Omission | Occasional missed messages or outputs | Network congestion, EMI | Medium |
| Timing | Response arrives too late | Overload, scheduling jitter | Medium |
| Stuck-at | Signal fixed at 0 or 1 | Welded contact, shorted channel | Medium |
| Drift / degradation | Value slowly leaves tolerance | Sensor aging, calibration loss | High: hard to detect without comparison |
| Transient | Brief upset that clears itself | Radiation bit-flip, noise spike | Medium |
| Intermittent | Recurring on-off fault | Loose terminal, cracked solder | High |
| Byzantine (arbitrary) | Component behaves inconsistently or maliciously | Software defects, corrupted data, attack | Very high |

Most industrial designs assume fail-stop and detectable faults, then add diagnostics and voting to catch the harder categories.

### Redundancy Architectures

#### Notation: MooN Voting

An architecture is written $MooN$ ("M out of N"): $N$ channels are present and $M$ of them must agree or remain healthy for the function to be delivered (or, in safety terms, for the action to be taken).

| Architecture | Meaning | Strength | Weakness |
| --- | --- | --- | --- |
| 1oo1 | Single channel | Simple, cheap | Any failure causes loss or hazard |
| 1oo2 | Either of two can trigger or serve | High safety (one channel can trip), tolerates one dangerous failure | More spurious trips |
| 2oo2 | Both must agree | Few spurious trips | Low availability, one failure disables the function |
| 2oo3 | Two of three must agree | Balances safety and availability; masks one failure | Three channels, higher cost |
| 1oo2D | 1oo2 with diagnostics that reconfigure on detected failure | Safety plus improved availability | Dependent on diagnostic quality |

```mermaid
flowchart LR
    S1[Sensor 1] --> V{2oo3 Voter}
    S2[Sensor 2] --> V
    S3[Sensor 3] --> V
    V --> L[Control Logic]
    L --> O[Output]
    V -. discrepancy alarm .-> D[Diagnostics]
```

#### Redundancy Modes

| Mode | Description | Typical recovery |
| --- | --- | --- |
| Cold standby | Spare is unpowered or idle, started manually | Minutes to hours |
| Warm standby | Spare is running but not synchronized to the latest state | Seconds to minutes |
| Hot standby | Spare runs and tracks the primary state continuously | Milliseconds to seconds |
| Active-active | Both elements share the load or run in parallel | Near zero |
| N+1 | One spare covers any of N identical units | Seconds to minutes |
| Lockstep | Two processors execute identically and compare each step | Zero for covered faults; faults are detected immediately [Inference: masking behavior depends on implementation] |

#### Redundancy Applied by Layer

| Layer | Common technique | Detection mechanism |
| --- | --- | --- |
| Power | Two independent feeds, redundant supplies with decoupling modules, UPS | Supply OK contacts, voltage monitoring |
| Sensors | Two or three transmitters on the same measurement point | Comparison and deviation alarm |
| Input modules | Redundant input cards or channels | Channel diagnostics (wire break, short), discrepancy check |
| Controllers | Hot standby pair, or lockstep processor | Heartbeat, state comparison, watchdog |
| Output modules | Redundant output stages, dual valves, series/parallel contacts | Output readback, loop-back |
| Networks | Ring, dual-homed nodes, parallel redundancy (PRP), high-availability seamless redundancy (HSR) | Link supervision, frame counters |
| Supervisory | Active/standby servers, redundant historians | Heartbeat, quorum |
| Actuators | Dual valves, duty/standby pumps | Position feedback, flow confirmation |

### Dependability Mathematics

#### Failure Rate and Reliability

With a constant failure rate $\lambda$ (the flat portion of the "bathtub" curve), the reliability and MTBF are:

$$R(t) = e^{-\lambda t}$$



$$MTBF = \frac{1}{\lambda}$$

#### Redundant Configurations

For independent channels each with reliability $R$:

$$R_{series} = \prod_{i=1}^{n} R_i$$



$$R_{parallel} = 1 - \prod_{i=1}^{n} (1 - R_i)$$

For a 2oo3 voted system with identical channels (ideal voter):

$$R_{2oo3} = 3R^2 - 2R^3$$

**Example**

Assume a channel reliability of $R = 0.95$ over a mission period:

| Configuration | Calculation | Result |
| --- | --- | --- |
| Single (1oo1) | $R$ | $0.9500$ |
| Parallel (1oo2 availability) | $1 - (0.05)^2$ | $0.9975$ |
| Series (2oo2 availability) | $0.95^2$ | $0.9025$ |
| 2oo3 voting | $3(0.9025) - 2(0.857375)$ | $0.99275$ |

The 2oo3 result is below the simple parallel value because it requires two healthy channels, but it avoids spurious operation and masks a single failure. Note that the ideal-voter assumption removes the voter's own failure probability. A real voter adds a series element that limits the result.

#### Availability of Repairable Systems

$$A = \frac{MTBF}{MTBF + MTTR}$$

For two independent repairable units where either one is sufficient:

$$A_{sys} = 1 - (1 - A)^2$$

**Example**

With $MTBF = 50{,}000$ h and $MTTR = 8$ h per unit:

$$A = \frac{50000}{50008} = 0.99984$$



$$A_{sys} = 1 - (0.00016)^2 \approx 0.99999997$$

The expected downtime of the single unit is $(1 - 0.99984) \times 8760 \approx 1.4$ h per year. The ideal pair reduces this to well under a second per year, but this is an upper bound. See the limits below.

#### Imperfect Coverage and Common Cause

Real redundancy does not reach the ideal value because of:

- **Coverage** $C$: the probability that a failure is detected and handled correctly. An uncovered failure is not tolerated. A first-order model for a duplex system is:

$$A_{sys} \approx 1 - (1 - A)^2 - 2(1 - C)(1 - A)$$

- **Common cause**: modeled with the beta factor $\beta$, the fraction of a channel's failures that affect all channels. For a 1oo2 arrangement with dangerous failure rate $\lambda_D$ and proof test interval $T_{proof}$, a widely used simplified form of the average probability of failure on demand is:

$$PFD_{avg} \approx \frac{(1 - \beta)^2 (\lambda_{DD} t_{CE} + \lambda_{DU} t_{CE}')\ \cdot\ \text{(simplified terms)}}{1} + \beta\,\lambda_{DU}\frac{T_{proof}}{2}$$

The full IEC 61508 equations include diagnostic and undetected terms with different channel equivalent downtimes. The dominant takeaway is the common cause term:

$$PFD_{CCF} \approx \beta\,\lambda_{DU}\,\frac{T_{proof}}{2}$$

**Example**

For $\lambda_{DU} = 2 \times 10^{-6}$ per hour, $T_{proof} = 8760$ h (one year), and $\beta = 0.05$:

$$PFD_{CCF} \approx 0.05 \times 2\times10^{-6} \times 4380 = 4.4 \times 10^{-4}$$

Even if the independent-channel contribution is negligible, the common cause term can dominate. Reducing $\beta$ (through diversity, separation, and different environments) usually matters more than adding another identical channel. Use the formulas and parameter values in IEC 61508 and vendor safety manuals for any certified calculation.

#### Safety Integrity Level Targets

For low-demand safety functions, IEC 61508 ties target $PFD_{avg}$ to a Safety Integrity Level (SIL):

| SIL | $PFD_{avg}$ (low demand) | Risk reduction factor |
| --- | --- | --- |
| 1 | $10^{-2}$ to $<10^{-1}$ | 10 to 100 |
| 2 | $10^{-3}$ to $<10^{-2}$ | 100 to 1,000 |
| 3 | $10^{-4}$ to $<10^{-3}$ | 1,000 to 10,000 |
| 4 | $10^{-5}$ to $<10^{-4}$ | 10,000 to 100,000 |

Achieved SIL also depends on architectural constraints (hardware fault tolerance and safe failure fraction) and systematic capability, not only on $PFD_{avg}$.

### Fault Detection Techniques

| Technique | What it detects | Typical implementation |
| --- | --- | --- |
| Watchdog timer | Software hang, runaway scan | Hardware timer reset every scan. Expiry forces safe state or restart. |
| Heartbeat | Loss of a partner or link | Counter exchanged periodically, stale count means failure |
| Cyclic redundancy check (CRC) and parity | Data corruption in messages and memory | Frame and memory checks |
| Error-correcting code (ECC) memory | Single-bit memory errors | Hardware correction and reporting |
| Range and rate-of-change checks | Sensor stuck, noise, or implausible values | Software limits on value and slope |
| Cross-comparison | Drift and disagreement between redundant channels | Deviation alarm, median selection |
| Wire-break and short detection | Open or shorted field wiring | Loop current thresholds (for example, below 3.6 mA or above 21 mA on 4-20 mA loops, per NAMUR NE43 style limits), module channel diagnostics |
| Output readback | Output stage failure | Feedback of actual output state |
| Self-test and program flow monitoring | CPU, RAM, ROM, and execution-order faults | Startup and cyclic tests, logical sequence checks |
| Timeout supervision | Missing responses or stalled sequences | Step and command timers in logic |
| Power monitoring | Brownout, supply loss | Supply-OK signals, voltage supervisors |

#### Diagnostic Coverage

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

where $\lambda_{DD}$ is the rate of dangerous failures detected by diagnostics and $\lambda_{DU}$ is the rate of dangerous failures that go undetected. Higher coverage shortens the time a fault stays hidden and so raises both availability and safety.

#### Latent Faults and Proof Testing

A fault in a redundant element that is not visible in normal operation (for example, a valve that sticks open or closed but is never commanded) is called a latent or dormant fault. It silently removes redundancy. Proof tests exercise such functions on a schedule so that they are revealed and repaired. The average unavailability due to an undetected failure grows approximately as:

$$PFD_{avg} \approx \lambda_{DU}\,\frac{T_{proof}}{2}$$

for a single channel, which is why shorter test intervals or automated partial stroke and diagnostic tests directly improve the result.

### Fault Tolerant Input Handling

#### Redundant Sensor Selection

Typical strategies for two or three transmitters measuring the same variable:

| Redundancy | Selection method | Behavior on one failure |
| --- | --- | --- |
| 2 sensors | Average if healthy and within deviation, otherwise fall back to the healthy one (identified by diagnostics) or to a safe value | Detects disagreement but cannot identify the bad one without diagnostics |
| 3 sensors | Median selection (mid-value select) | Masks one bad sensor automatically, including drift |
| 3 sensors | Average of the closest two | Masks one outlier |

**Example**

```iecst
FUNCTION_BLOCK FB_MedianSelect3
VAR_INPUT
    rIn1, rIn2, rIn3 : REAL;     // Scaled engineering values
    bOk1, bOk2, bOk3 : BOOL;     // Channel diagnostics healthy (no wire break, in range)
    rMaxDeviation    : REAL := 2.0;  // Allowed spread between selected value and healthy inputs
    rSafeValue       : REAL := 0.0;  // Output if no healthy input exists
END_VAR
VAR_OUTPUT
    rValue        : REAL;        // Selected process value
    iHealthyCount : INT;         // Number of usable inputs
    bDegraded     : BOOL;        // Fewer than 3 healthy inputs
    bDiscrepancy  : BOOL;        // Disagreement beyond deviation limit
    bFault        : BOOL;        // No usable inputs: value is the safe value
END_VAR
VAR
    rA, rB   : REAL;
    rMin, rMax, rMid : REAL;
END_VAR

iHealthyCount := BOOL_TO_INT(bOk1) + BOOL_TO_INT(bOk2) + BOOL_TO_INT(bOk3);
bDegraded     := iHealthyCount < 3;
bDiscrepancy  := FALSE;
bFault        := FALSE;

CASE iHealthyCount OF
    3:  // Median of three
        rMin := MIN(rIn1, MIN(rIn2, rIn3));
        rMax := MAX(rIn1, MAX(rIn2, rIn3));
        rMid := rIn1 + rIn2 + rIn3 - rMin - rMax;
        rValue := rMid;
        bDiscrepancy := (rMax - rMin) > rMaxDeviation;

    2:  // Average of the two healthy inputs
        IF bOk1 AND bOk2 THEN rA := rIn1; rB := rIn2;
        ELSIF bOk1 AND bOk3 THEN rA := rIn1; rB := rIn3;
        ELSE rA := rIn2; rB := rIn3;
        END_IF;
        rValue := (rA + rB) / 2.0;
        bDiscrepancy := ABS(rA - rB) > rMaxDeviation;

    1:  // Use the single healthy input
        IF bOk1 THEN rValue := rIn1;
        ELSIF bOk2 THEN rValue := rIn2;
        ELSE rValue := rIn3;
        END_IF;

    ELSE  // No healthy input
        rValue := rSafeValue;
        bFault := TRUE;
END_CASE;
END_FUNCTION_BLOCK
```

Notes on use:

- `BOOL_TO_INT` is available in IEC 61131-3 compliant environments, but name and availability can vary by platform. Verify for your controller.
- Pair this block with latching alarms so that a discrepancy or a degraded condition is acknowledged and repaired, not silently tolerated.
- For safety functions, use certified function blocks from the safety PLC library rather than custom logic.

#### Input Signal Conditioning

- Apply a time filter to reject noise, but keep it much shorter than the process time constant and the fault reaction time.
- Use a rate-of-change limit to catch implausible jumps.
- On communication-fed values, pair the value with a quality or status flag and a timestamp or heartbeat. Treat a stale value as bad quality.

### Fault Tolerant Output Handling

| Technique | Purpose |
| --- | --- |
| Fail-safe state definition | Each output has a defined safe state (de-energized, last value, or a configured value) applied on controller, network, or module failure |
| Output readback / feedback | Confirm that the commanded state occurred (limit switches, status contacts, flow) |
| Duty/standby actuators | Start the standby pump or valve when the primary fails to prove |
| Series and parallel contact arrangements | Series contacts tolerate a welded contact for a de-energize action. Parallel contacts tolerate an open contact for an energize action. |
| Bumpless transfer | Prevent an output step during switchover or mode change |
| Output hold | Remote I/O keeps outputs for a short, bounded watchdog time during a controller switchover |
| Manual or hardware override | Provides control when automation is unavailable |

#### Duty/Standby Pump Example

```iecst
FUNCTION_BLOCK FB_DutyStandby
VAR_INPUT
    bRunRequest   : BOOL;         // Process demand for flow
    bRunFbk1      : BOOL;         // Pump 1 running feedback
    bRunFbk2      : BOOL;         // Pump 2 running feedback
    bAvail1       : BOOL;         // Pump 1 available (no trip, in auto)
    bAvail2       : BOOL;         // Pump 2 available
    bPreferred2   : BOOL;         // Selects preferred duty pump (alternation)
    tProveTime    : TIME := T#5s; // Time to prove feedback after a start command
END_VAR
VAR_OUTPUT
    bCmd1, bCmd2  : BOOL;
    bAlmNoStandby : BOOL;         // Only one pump available
    bAlmNoPump    : BOOL;         // No pump available while demand exists
    bAlmFailToRun : BOOL;         // A commanded pump did not prove
END_VAR
VAR
    fbProve1, fbProve2 : TON;
    bFail1, bFail2     : BOOL;
    bUse2              : BOOL;
END_VAR

// Prove feedback while the pump is commanded
fbProve1(IN := bCmd1 AND NOT bRunFbk1, PT := tProveTime);
fbProve2(IN := bCmd2 AND NOT bRunFbk2, PT := tProveTime);

// Latch failure to run. Reset when the request is removed.
IF fbProve1.Q THEN bFail1 := TRUE; END_IF;
IF fbProve2.Q THEN bFail2 := TRUE; END_IF;
IF NOT bRunRequest THEN bFail1 := FALSE; bFail2 := FALSE; END_IF;

// Select duty pump: preferred if usable, otherwise the other
IF bPreferred2 THEN
    bUse2 := (bAvail2 AND NOT bFail2) OR NOT (bAvail1 AND NOT bFail1);
ELSE
    bUse2 := NOT (bAvail1 AND NOT bFail1) AND (bAvail2 AND NOT bFail2);
END_IF;

bCmd1 := bRunRequest AND NOT bUse2 AND bAvail1 AND NOT bFail1;
bCmd2 := bRunRequest AND bUse2 AND bAvail2 AND NOT bFail2;

bAlmFailToRun := bFail1 OR bFail2;
bAlmNoStandby := (bAvail1 AND NOT bFail1) XOR (bAvail2 AND NOT bFail2);
bAlmNoPump    := bRunRequest AND NOT (bAvail1 AND NOT bFail1) AND NOT (bAvail2 AND NOT bFail2);
END_FUNCTION_BLOCK
```

Notes on use:

- The failure latches reset only when the run request is removed, which forces a deliberate recovery action instead of repeated start attempts on a faulty pump.
- Real applications add alternation timing, anti-short-cycle timers, and operator reset handling.

### Communication and Network Fault Tolerance

| Technique | Behavior | Recovery time |
| --- | --- | --- |
| Spanning tree (RSTP) ring | One link is logically blocked and reopened on failure | Typically tens of milliseconds to seconds, depends on topology and configuration |
| Vendor ring protocols (for example, media redundancy) | Faster ring reconfiguration than RSTP | Typically milliseconds to hundreds of milliseconds, version and size dependent |
| PRP (Parallel Redundancy Protocol) | Frames sent over two independent networks, duplicates discarded by the receiver | Zero recovery time |
| HSR (High-availability Seamless Redundancy) | Frames sent both ways around a ring, duplicates discarded | Zero recovery time |
| Dual NIC with teaming or dual-homed nodes | Two physical interfaces to separate switches | Seconds, or near zero with active-active |
| Link aggregation | Multiple links combined for capacity and resilience | Sub-second |

Design rules:

- The network recovery time plus controller reaction time must be shorter than the I/O device watchdog and the process tolerance.
- Keep the two paths physically and electrically separate: different cable trays, switches, and power feeds.
- Monitor the redundant path. A broken second path that nobody sees converts redundancy into a hidden single point of failure.
- Use quality flags and timeouts on all communicated data, and define what each consumer does when data becomes stale.

### Software and Application Fault Tolerance

Hardware redundancy does not protect against defects in logic that is replicated identically in both controllers. Software-level techniques include:

- **Defensive programming**: validate inputs, clamp outputs, check array indices, guard divisions, and handle every state in a state machine, including illegal ones.
- **Watchdog and timeout supervision**: every sequence step has a maximum time, and expiry leads to a defined recovery or safe state.
- **Safe initialization**: cold start, warm start, and switchover paths initialize critical variables to known safe values.
- **State-machine design**: explicit state variable with a default branch that routes unexpected values to a safe state.
- **Diverse implementation**: for critical functions, independent logic (or an independent device, such as a safety PLC) cross-checks the main controller.
- **Separation of control and protection**: process control logic and safety instrumented functions are implemented in separate systems with independent I/O.
- **Change management**: online changes, version control, and peer review reduce systematic faults introduced during maintenance.

#### Example: Defensive State Machine With Timeout

```iecst
FUNCTION_BLOCK FB_FillSequence
VAR_INPUT
    bStart       : BOOL;
    bLevelHigh   : BOOL;    // Level-high switch
    bLevelOk     : BOOL;    // Level signal healthy
    bAbort       : BOOL;
    bReset       : BOOL;
    tFillTimeout : TIME := T#120s;
END_VAR
VAR_OUTPUT
    bFillValve : BOOL;
    iState     : INT;       // 0 Idle, 10 Filling, 20 Done, 99 Fault
    bFault     : BOOL;
END_VAR
VAR
    fbTimeout : TON;
END_VAR

fbTimeout(IN := (iState = 10), PT := tFillTimeout);

CASE iState OF
    0:  // Idle
        bFillValve := FALSE;
        IF bStart AND bLevelOk THEN iState := 10; END_IF;

    10: // Filling
        bFillValve := TRUE;
        IF bAbort OR NOT bLevelOk OR fbTimeout.Q THEN
            iState := 99;                  // Bad signal, abort or timeout is a fault
        ELSIF bLevelHigh THEN
            iState := 20;
        END_IF;

    20: // Done
        bFillValve := FALSE;
        IF NOT bStart THEN iState := 0; END_IF;

    99: // Fault: latched until reset and the signal is healthy
        bFillValve := FALSE;
        IF bReset AND bLevelOk AND NOT bStart THEN iState := 0; END_IF;

    ELSE // Illegal state value: go to a safe state
        bFillValve := FALSE;
        iState := 99;
END_CASE;

bFault := (iState = 99);
END_FUNCTION_BLOCK
```

This block fails safe on a bad level signal, a timeout, an abort, or a corrupted state value, and requires a deliberate reset to resume. Note that `bFillValve` is written in every branch, so the output is always defined.

### Controller-Level Fault Tolerance

| Architecture | How faults are tolerated |
| --- | --- |
| Hot standby controller pair | A backup controller tracks the primary and takes over when it fails. Synchronization and switchover timing determine the interruption. |
| Lockstep dual-processor | Two processors execute the same instruction stream and compare results every cycle. A mismatch indicates a fault. |
| Triple modular redundancy (TMR) | Three controllers or channels with 2oo3 voting. A single channel failure is masked. Commonly used in high-integrity safety and critical control systems. |
| Safety PLC (1oo2D or similar internal architecture) | Dual channels with diagnostics. A detected fault drives the outputs to a safe state or degrades the architecture. |
| Controller plus independent protection layer | A basic process control system (BPCS) and a separate safety instrumented system (SIS), with independent sensors and final elements. |

**Fault-tolerant versus fail-safe controllers**

A fail-safe controller detects a fault and stops safely. A fault-tolerant controller detects, masks, and continues. Many safety PLCs are fail-safe by design, and plants build continuity by adding redundancy on top. Choose based on whether the process cost of a spurious stop is acceptable.

### Power and Environmental Fault Tolerance

- **Redundant power supplies**: two supplies in parallel through a redundancy (decoupling) module so that one failed supply cannot pull down the bus. Size each to carry the full load alone.
- **Independent feeds**: connect supplies to separate distribution panels, ideally from separate sources, with a UPS on at least critical loads.
- **Supply monitoring**: bring the "power OK" or relay contacts of each supply into the PLC for alarming. A failed half of a redundant pair should raise a maintenance alarm.
- **Brownout and ride-through**: select hold-up time that covers transfers and switching.
- **Grounding, surge protection, and EMC**: reduce transient and common-mode events that cause intermittent faults.
- **Thermal management**: monitor cabinet temperature, provide redundant fans or adequate derating, and alarm on high temperature.
- **Environmental separation**: place redundant elements in different cabinets or rooms when fire, flood, or physical damage is a credible common cause.

### Design Methodology

A systematic approach reduces the chance of overlooking a single point of failure.

```mermaid
flowchart TD
    A[Define required function and consequence of loss] --> B[Set targets: availability, SIL, recovery time]
    B --> C[Identify failure modes with FMEA or FMEDA]
    C --> D[Find single points of failure and common causes]
    D --> E[Select architecture: MooN, redundancy mode, diversity]
    E --> F[Specify detection and diagnostics]
    F --> G[Define fail-safe states and degraded modes]
    G --> H[Model: reliability, availability, PFD]
    H --> I{Targets met?}
    I -- No --> E
    I -- Yes --> J[Implement and document]
    J --> K[Test: fault injection and switchover]
    K --> L[Operate: monitor, maintain, proof test]
    L --> M[Review after incidents and changes]
    M --> C
```

#### Analysis Tools

| Method | Purpose |
| --- | --- |
| FMEA (Failure Mode and Effects Analysis) | Enumerate failure modes of each component and their system effect |
| FMEDA (Failure Modes, Effects, and Diagnostic Analysis) | FMEA extended with failure rates and diagnostic coverage, producing $\lambda_{DD}$, $\lambda_{DU}$, safe failure fraction |
| FTA (Fault Tree Analysis) | Top-down logic from a hazard or loss event to contributing failures |
| RBD (Reliability Block Diagram) | Series/parallel model for computing reliability and availability |
| HAZOP and LOPA | Identify process hazards and determine required risk reduction |
| Markov modeling | Time-dependent models with repair, imperfect coverage, and degraded states |

#### Single Point of Failure Review

For each element in the loop, ask:

1. If this element fails dead, what happens to the process?
2. If it fails with a stuck or wrong value, is that detected, and how quickly?
3. Does a redundant partner share anything with it: power, cable, switch, software, firmware, environment, configuration?
4. Can it be repaired or replaced without a shutdown?
5. When did anyone last test the redundant function?

### Degraded Modes and Graceful Degradation

Define explicit operating modes so a fault leads to a managed state:

| Mode | Condition | Behavior |
| --- | --- | --- |
| Normal | All redundancy healthy | Full performance |
| Degraded | One redundant element lost, system still operating | Alarm raised, restrictions may apply (for example, no start of new batches) |
| Limited | Multiple failures, essential function only | Reduced rate or manual assistance |
| Safe stop | Further failure would be hazardous | Controlled shutdown to safe state |
| Manual / local | Automation unavailable | Hardwired or local control by operators |

Document which mode each fault combination leads to, who is notified, and how long the plant may run in each mode before intervention is required. Time limits are important because the risk of a second failure accumulates the longer the system stays degraded:

$$P_{second} \approx 1 - e^{-\lambda_{partner} \, T_{degraded}}$$

**Example**

For a surviving unit with $\lambda = 2 \times 10^{-5}$ per hour and $T_{degraded} = 72$ h:

$$P_{second} \approx 1 - e^{-0.00144} \approx 0.00144$$

That is roughly a 0.14% chance of losing the remaining unit during a 72-hour repair window. Shortening $MTTR$ through spares on site and clear repair procedures reduces this exposure directly.

### Testing and Validation

| Test | Method | What to verify |
| --- | --- | --- |
| Component loss | Power off or disconnect each element in turn (in a safe test setup) | No process upset, alarm raised, repair path works |
| Wire fault injection | Open and short field loops | Diagnostics detect and select safe value |
| Sensor drift simulation | Offset one of several sensors | Deviation alarm and median selection behavior |
| Communication loss | Remove network links and servers | Timeouts, quality flags, safe or hold behavior |
| Controller switchover | Fail primary under load | Takeover time versus watchdog and process tolerance |
| Watchdog and hang | Force a scan overrun (test system) | Safe state, restart behavior |
| Power faults | Remove one feed, trip one supply | Supply alarm, no brownout of loads |
| Combined faults | Apply two failures in sequence | Behavior matches the degraded-mode design |
| Repair and re-integration | Replace and restore failed items | Resynchronization without disturbance |
| Proof test | Periodic functional test of latent protection functions | Failures revealed before demand |
| Software fault handling | Inject illegal state values and bad data in simulation | Safe default branches execute |

Perform tests in a simulation or on a factory acceptance test (FAT) system whenever possible, and perform a controlled subset on site (SAT) with the process in a safe condition. Record results and repeat the key tests after major changes.

### Monitoring and Maintenance

- **Make loss of redundancy visible**: every redundant pair should provide a "redundancy healthy" indicator on operator displays, with a prioritized alarm when it is lost.
- **Track metrics**: time spent degraded, switchover counts, diagnostic alarms per channel, mean time to repair, spare part availability.
- **Maintain spares**: hold critical spare modules, power supplies, and network devices with matching firmware.
- **Manage firmware and configuration**: keep redundant elements within vendor-approved version combinations and document the upgrade procedure.
- **Preventive maintenance**: replace components with limited life (electrolytic capacitors in power supplies, batteries, fans, relays) before expected end of life.
- **Proof testing schedule**: execute and log tests at the interval assumed in the reliability calculations. A longer real interval invalidates the calculated $PFD_{avg}$.

### Common Pitfalls

- **Redundancy without detection**: the first failure goes unnoticed, and the second causes the outage.
- **Hidden shared dependencies**: both channels share power, a cable tray, a switch, a configuration database, or the same firmware bug.
- **Ignoring common cause**: adding identical channels while $\beta$ dominates the risk.
- **Redundancy only at the controller**: single sensors, single power feed, or single network path still stop the process.
- **Untested failover**: switchover works on paper but has never been exercised under load.
- **Watchdog and timeout mismatches**: device watchdogs shorter than switchover or network recovery times.
- **Voter as a new SPOF**: a single voting element or single comparison block can defeat the architecture.
- **Spurious trips from over-sensitive voting**: 1oo2 trips on any single sensor glitch, which causes process losses that are then bypassed by operators, reducing safety.
- **Bypass and override abuse**: permanent bypasses remove protective layers. Control and log all bypasses with time limits.
- **Identical software faults**: both controllers run the same logic, so a software defect fails both together.
- **Neglecting repair time**: long MTTR undermines the benefit of redundancy.
- **Complexity introduced by redundancy itself**: poorly managed synchronization, configuration drift, and added failure modes can reduce overall reliability.

### Design Checklist

- [ ] Required function, consequence of loss, and recovery time targets are defined.
- [ ] FMEA or FMEDA and a single-point-of-failure review cover sensors, I/O, controller, network, power, and supervisory layers.
- [ ] Redundancy architecture ($MooN$ and mode) is chosen per layer, based on targets and cost.
- [ ] Common cause factors are addressed through separation and diversity.
- [ ] Diagnostics detect failures in each redundant element, with defined coverage.
- [ ] Every output has a defined fail-safe or hold state, and device watchdogs exceed worst-case switchover time.
- [ ] Redundant signals use voting or deviation alarms and quality flags.
- [ ] Redundant networks and power feeds are physically independent and monitored.
- [ ] Software has defensive checks, timeouts, safe initialization, and safe default branches.
- [ ] Degraded modes and maximum degraded time are documented and alarmed.
- [ ] Reliability, availability, and (where applicable) PFD calculations are done with realistic coverage and common cause.
- [ ] Fault injection, switchover, and combined-fault tests are executed and recorded.
- [ ] Spares, procedures, and proof test intervals match the assumptions in the calculations.

**Conclusion**

Fault tolerant system design is the discipline of ensuring that no single failure, and as far as practical no likely combination of failures, can stop the process or create a hazard. It combines redundancy, diversity, isolation, detection, and well-defined fail-safe and degraded behavior across every layer of the control system. Quantitative models of reliability, availability, diagnostic coverage, and common cause give design choices a measurable basis, while fault injection testing, monitoring, and proof testing confirm that the implemented system behaves as modeled on the specific hardware, firmware, and standards in use.

**Related Topics**

- PLC controller redundancy, synchronization, and switchover behavior
- Redundant I/O architectures and discrepancy handling
- Redundant network topologies (RSTP rings, PRP, HSR)
- Redundant HMI and SCADA servers
- Safety instrumented systems and safety PLC architectures (IEC 61508, IEC 61511)
- Safety integrity level (SIL) verification, FMEDA, and proof test planning
- Fault tree analysis and reliability block diagramming
- Watchdog and fail-safe output configuration on remote I/O devices
- Online program change, rolling upgrades, and change management
- Power system design, UPS sizing, and redundant supply architectures
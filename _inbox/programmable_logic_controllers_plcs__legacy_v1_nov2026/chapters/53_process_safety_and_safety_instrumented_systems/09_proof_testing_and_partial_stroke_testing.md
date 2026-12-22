## Proof Testing and Partial Stroke Testing


### Purpose and Scope

A **Safety Instrumented System (SIS)** is an engineered set of sensors, logic solvers (typically safety-rated PLCs), and final elements (valves, motor starters, trips) that performs a **Safety Instrumented Function (SIF)** to bring a process to a safe state when a hazardous condition is detected. Many SIFs are **low demand mode** functions: they sit idle for long periods and are called upon rarely. Dangerous failures in such components can remain hidden (**dangerous undetected failures**, $\lambda_{DU}$) until a real demand occurs or a test reveals them.

**Proof testing** is the periodic, planned test that reveals these hidden dangerous failures so they can be repaired, restoring the SIF to its "as-new" (or as-designed) condition. **Partial Stroke Testing (PST)** is a specialized, online diagnostic technique applied to final element valves that moves the valve partway through its travel to detect a subset of dangerous failures without fully tripping the process.

This content covers the theory, the math, the procedures, the PLC-level implementation, documentation, and common pitfalls. Behavior and numerical results depend on the specific device, SIL verification model, and applicable standards edition; always verify against the manufacturer's safety manual and the site's functional safety management plan.

### Governing Standards and Concepts

- **IEC 61508**: Generic functional safety standard; defines SIL, failure categories, and requirement for proof tests.
- **IEC 61511 (ANSI/ISA-84)**: Process-sector standard; requires proof test procedures, intervals, and records for SIS in the process industry.
- **ISA-TR84.00.03 / ISA-TR84.00.02**: Technical reports on mechanical integrity and SIL verification calculations, including PST effects.
- **IEC 61511 Clause 16 (SIS operation and maintenance)**: Establishes the need for proof testing and for managing the SIS during testing (bypasses, compensating measures).
- **exida / manufacturer data**: Safety manuals provide $\lambda_{DU}$, proof test coverage, and recommended intervals.

**Key Points**

- A SIF's achieved SIL depends on its proof test interval (TI), the coverage of the proof test, and the failure rates of its components.
- Proof testing is a **lifecycle obligation**, not a one-time commissioning activity.
- PST is a **supplement** to, not a replacement for, full proof testing (unless a rigorous analysis justifies extending the full-test interval).

### Failure Categories Relevant to Testing

| Category | Symbol | Description | Revealed by |
| --- | --- | --- | --- |
| Safe detected | $\lambda_{SD}$ | Spurious-trip direction, detected by diagnostics | Diagnostics |
| Safe undetected | $\lambda_{SU}$ | Spurious-trip direction, not detected | Spurious trip |
| Dangerous detected | $\lambda_{DD}$ | Fails to function, detected by diagnostics | Online diagnostics |
| Dangerous undetected | $\lambda_{DU}$ | Fails to function, **not** detected | Proof test or real demand |

Proof testing targets $\lambda_{DU}$. PST converts a portion of $\lambda_{DU}$ into detected failures, effectively reclassifying them.

### Proof Testing Fundamentals

#### Definition and Objectives

A proof test is a periodic test performed to detect dangerous hidden failures in a SIS so that, if necessary, a repair can restore the system to an "as new" condition or as close as practical to this condition.

Objectives:

1. Detect and reveal dangerous undetected failures in sensors, logic solver, and final elements.
2. Verify the SIF performs its complete function end-to-end, including response time where specified.
3. Verify the integrity of safety-critical settings, trip setpoints, and logic.
4. Provide documented evidence for functional safety audits and regulatory compliance.
5. Collect failure data to validate or challenge the design assumptions on failure rates.

#### Proof Test Interval (TI)

The **proof test interval** ($T_I$) is the time between successive proof tests. It is chosen so the calculated **average probability of failure on demand** ($PFD_{avg}$) meets the target SIL.

#### Mathematics of PFD and Proof Testing

For a simple single-channel (1oo1) architecture in low demand mode with perfect proof tests (100% coverage) and negligible repair time, a widely used simplified approximation is:

$$PFD_{avg} \approx \frac{\lambda_{DU} \cdot T_I}{2}$$

Where:

- $\lambda_{DU}$ = dangerous undetected failure rate (failures per hour)
- $T_I$ = proof test interval (hours)

**Example**

A shutdown valve has $\lambda_{DU} = 2.0 \times 10^{-6}$ per hour. Proof test interval is 1 year ($T_I = 8760$ h).

$$PFD_{avg} \approx \frac{2.0 \times 10^{-6} \times 8760}{2} = 8.76 \times 10^{-3}$$

**Output**

$PFD_{avg} \approx 8.76 \times 10^{-3}$, which falls in the SIL 2 range ($10^{-3}$ to $<10^{-2}$) for this single element in isolation. The full SIF (sensor + logic solver + final element) must be summed.

#### SIL Ranges for Low Demand Mode

| SIL | $PFD_{avg}$ range | Risk Reduction Factor (RRF) |
| --- | --- | --- |
| SIL 1 | $\geq 10^{-2}$ to $< 10^{-1}$ | 10 to 100 |
| SIL 2 | $\geq 10^{-3}$ to $< 10^{-2}$ | 100 to 1,000 |
| SIL 3 | $\geq 10^{-4}$ to $< 10^{-3}$ | 1,000 to 10,000 |
| SIL 4 | $\geq 10^{-5}$ to $< 10^{-4}$ | 10,000 to 100,000 |

The Risk Reduction Factor is defined as:

$$RRF = \frac{1}{PFD_{avg}}$$

#### Proof Test Coverage (PTC)

Real proof tests rarely detect every failure mode. **Proof test coverage** ($C_{PT}$) is the fraction of $\lambda_{DU}$ failures that the proof test can detect.

$$\lambda_{DU,\text{detected by PT}} = C_{PT} \cdot \lambda_{DU}$$



$$\lambda_{DU,\text{residual}} = (1 - C_{PT}) \cdot \lambda_{DU}$$

Failures not covered by the proof test accumulate over the **mission time** (or until a more comprehensive overhaul/replacement occurs). A commonly used imperfect-test approximation for a 1oo1 element is:

$$PFD_{avg} \approx C_{PT} \cdot \frac{\lambda_{DU} \cdot T_I}{2} + (1 - C_{PT}) \cdot \frac{\lambda_{DU} \cdot T_M}{2}$$

Where $T_M$ is the mission time (time to full replacement or comprehensive restoration, e.g., 10–15 years).

**Example**

$\lambda_{DU} = 2.0 \times 10^{-6}$ /h, $T_I = 8760$ h, $T_M = 87600$ h (10 years), $C_{PT} = 0.90$.

$$PFD_{avg} \approx 0.90 \cdot \frac{2.0 \times 10^{-6} \times 8760}{2} + 0.10 \cdot \frac{2.0 \times 10^{-6} \times 87600}{2}$$



$$PFD_{avg} \approx 0.90 \times 8.76 \times 10^{-3} + 0.10 \times 8.76 \times 10^{-2} = 7.884 \times 10^{-3} + 8.76 \times 10^{-3}$$

**Output**

$PFD_{avg} \approx 1.66 \times 10^{-2}$, which is SIL 1 territory. The 10% uncovered failures dominate the result, demonstrating why proof test coverage strongly influences achievable SIL. [Inference: exact figures vary with the formulation used by the SIL verification tool; this is a simplified model.]

#### Effect of Test Interval on PFD

The relationship is approximately linear in the simple model: halving $T_I$ halves $PFD_{avg}$ for the covered portion.

```mermaid
flowchart LR
    A[Shorter Test Interval] --> B[Lower PFDavg]
    A --> C[More Test Effort and Cost]
    A --> D[More Exposure to Test Errors]
    E[Longer Test Interval] --> F[Higher PFDavg]
    E --> G[Less Disruption]
    E --> H[Risk of Missing SIL Target]
```

#### Determining the Interval

Typical drivers:

- **SIL verification calculations** (primary technical driver).
- **Plant turnaround/shutdown schedule**, since many proof tests are only practical offline.
- **Manufacturer recommendations** from the safety manual.
- **Operating experience / prior-use data**, with justification.
- **Regulatory or insurer requirements**.

Common practice: align intervals with turnaround cycles (e.g., 12, 24, 36, 48+ months), and use online tests (PST, partial tests) between turnarounds.

### Proof Test Procedure Development

#### Elements of a Good Proof Test Procedure

A written procedure should be developed for **each SIF** (or each distinct device type) and include:

1. **Identification**: SIF tag/ID, SIL target, P&ID references, cause-and-effect reference.
2. **Test purpose and scope**: what failure modes are targeted.
3. **Prerequisites**: permits, notifications, calibrated equipment, trained personnel.
4. **Safety precautions**: process state, lockout/tagout, bypass authorization, compensating measures.
5. **Step-by-step instructions** with acceptance criteria.
6. **Expected results** (trip setpoints, response time, valve travel time, leak limits).
7. **Failure handling**: what to do if a step fails (repair, retest, escalate, management of change).
8. **Restoration to service**: removal of bypasses and forces, verification of normal state.
9. **Sign-off and records**: tester, witness, date, results, deficiencies.
10. **Revision control**.

#### Test Scope: End-to-End vs. Partial

- **End-to-end test**: Stimulate the sensor with a real or simulated process condition, observe logic solver response, and verify the final element reaches its safe state. Preferred because it covers all components and interconnections.
- **Piecewise test**: Test sensor, logic solver, and final element separately (often when process constraints prevent end-to-end). The test must still overlap enough to demonstrate full SIF function.

#### Sensor Proof Testing

Typical checks:

- Verify transmitter calibration against a traceable reference across the range (at least trip point and ideally multiple points).
- Verify trip setpoint actuation (analog comparator in the PLC reacts at the configured value).
- Check for impulse line plugging, process connection integrity, and sensing element condition.
- Verify diagnostics (e.g., HART status, out-of-range detection, 4–20 mA loop fault detection at <3.6 mA or >21 mA per NAMUR NE43).
- For switches: verify contact action and wiring integrity; test with actual process excursion where possible.
- For voting architectures (e.g., 2oo3): test each channel individually and verify the voting logic.

#### Logic Solver Proof Testing

Modern safety PLCs have extensive internal diagnostics, so the logic solver's proof test often consists of:

- Verifying the application program version/checksum against the approved baseline.
- Confirming safety-rated I/O module diagnostics are healthy; performing any manufacturer-specified periodic functional test for I/O channels (e.g., output channel test, input channel test of relay/contact outputs).
- Testing the trip logic, voting, time delays, and permissives via forced simulation under controlled conditions.
- Verifying watchdog, power supply redundancy, and communication diagnostics according to the safety manual.
- Reviewing the diagnostic and event logs.

Safety PLCs have a defined **proof test interval specified in the safety manual** (for example, some devices specify a proof test interval of 10–20 years, while others require shorter intervals). [Unverified: specific intervals vary by manufacturer and model; consult the safety manual.]

#### Final Element Proof Testing

Final elements typically contribute the largest share of the SIF's $PFD_{avg}$. Test items include:

- **Full stroke** from normal to safe position, measuring actual **stroke time** against the required closure time.
- Verification of **position feedback** (limit switches, position transmitters) agreeing with the actual valve position.
- **Solenoid valve** de-energization and venting performance (exhaust path, no blocked vents).
- **Seat leakage test** (e.g., per ANSI/FCI 70-2 leakage class or process-specified criteria) for shutdown valves where tight shutoff is part of the safety function.
- Check for **sticking**, **stiction**, **corrosion**, **fouling**, **actuator spring condition**, and **air supply quality**.
- For motor starters/contactors: verify contactor opens on trip, and verify breaker/relay action.
- For multiple valves in series (1oo2): test each valve individually.

#### Response Time Verification

The SIF must achieve its safe state within the **process safety time** (PST-time, not to be confused with Partial Stroke Test). To avoid ambiguity, this content uses:

- **Process Safety Time (PSTime)**: the time a process can remain in a hazardous state before a hazardous event occurs.
- **Partial Stroke Testing (PST)**: the valve test technique.

$$T_{SIF} = T_{sensor} + T_{logic} + T_{final} \leq T_{PSTime}$$

Where $T_{sensor}$, $T_{logic}$, and $T_{final}$ are the sensor response, logic solver scan/processing, and final element actuation times respectively.

### Proof Test Execution Workflow

```mermaid
flowchart TD
    A[Schedule Proof Test per Maintenance Plan] --> B[Review Procedure and Prior Results]
    B --> C[Obtain Permits and Approvals]
    C --> D[Apply Compensating Measures and Authorized Bypass]
    D --> E[Execute Test Steps]
    E --> F{All Acceptance Criteria Met?}
    F -- Yes --> G[Restore SIS to Service and Remove Bypass]
    F -- No --> H[Record Failure and Repair or Replace]
    H --> I[Retest Affected Components]
    I --> F
    G --> J[Verify Normal Operation and Cancel Compensating Measures]
    J --> K[Document Results and Update Records]
    K --> L[Analyze Failure Data and Review Interval]
```

#### Bypass and Compensating Measures

During testing, SIF protection may be unavailable. Required controls include:

- **Management of bypass**: formal authorization, time limits, logging, and visual indication (e.g., bypass alarm to the operator).
- **Compensating measures**: additional operator surveillance, restricted process operation, secondary protective layers, temporary independent protection, or standby personnel.
- **Minimizing bypass time** and ensuring the bypass cannot be left active inadvertently (e.g., timer-based auto-reset).

#### PLC Implementation of Bypass with Timeout (Structured Text)

The following illustrative Structured Text (IEC 61131-3) shows a maintenance bypass with a time limit, alarm, and logging flag. Safety-rated platforms have their own certified function blocks and restrictions; adapt to the specific safety PLC and its certified libraries.

```iecst
(* Maintenance bypass with timeout - illustrative only *)
FUNCTION_BLOCK FB_SIF_Bypass
VAR_INPUT
    bBypassRequest   : BOOL;   (* Operator/engineering request *)
    bAuthorized      : BOOL;   (* Key switch or authorization from permit system *)
    bReset           : BOOL;   (* Manual reset of bypass fault *)
END_VAR
VAR_OUTPUT
    bBypassActive    : BOOL;   (* Bypass in effect *)
    bBypassAlarm     : BOOL;   (* Alarm to operator while bypassed *)
    bBypassExpired   : BOOL;   (* Timeout reached *)
END_VAR
VAR
    tonBypass        : TON;
    tBypassLimit     : TIME := T#4h;  (* Maximum bypass duration *)
END_VAR

(* Bypass active only while authorized and requested, and not expired *)
tonBypass(IN := bBypassRequest AND bAuthorized, PT := tBypassLimit);

bBypassExpired := tonBypass.Q;
bBypassActive  := bBypassRequest AND bAuthorized AND NOT tonBypass.Q;
bBypassAlarm   := bBypassActive OR bBypassExpired;

(* When expired, the bypass is dropped automatically and SIF protection returns *)
END_FUNCTION_BLOCK
```

**Key Points**

- The bypass drops automatically at timeout, restoring protection.
- Bypass status must be annunciated at the operator interface.
- Bypasses should be restricted to one SIF (or one channel) at a time unless a risk assessment permits otherwise.
- Bypass events must be logged for audit.

### Documentation and Records

IEC 61511 requires records sufficient to demonstrate that the SIS meets its requirements. Typical proof test records include:

| Record Field | Content |
| --- | --- |
| SIF ID and description | Tag, SIL, function |
| Procedure ID and revision | Document reference |
| Date and personnel | Tester, witness, approver |
| Instrument/test equipment | Calibration certificate numbers |
| As-found condition | Readings before any adjustment |
| As-left condition | Readings after adjustment/repair |
| Result | Pass/fail per step |
| Failure details | Mode, cause, corrective action |
| Time to trip / stroke time | Measured values vs. limits |
| Bypass log | Start/end time, authorization |

**Key Points**

- **As-found data** is critical: it shows how the device actually performed since the last test and feeds failure-rate validation.
- Failures found during proof tests should be classified (random hardware, systematic, test-induced) and analyzed.
- Trend data (stroke time increase, calibration drift) supports predictive maintenance and interval optimization.

### Proof Test Quality and Common Pitfalls

- **Incomplete coverage**: Testing only the logic and not the actual valve movement.
- **Simulated-only testing** that bypasses real sensing elements.
- **Forgotten restoration**: Forces, bypasses, or overrides left active after testing.
- **Test-induced failures**: Mis-wiring, wrong settings, valve left in wrong position.
- **Using uncalibrated or unsuitable test equipment**.
- **Ignoring as-found data** (only recording as-left).
- **Not testing all channels** in redundant architectures.
- **Skipping leak tests** where tight shutoff is part of the safety function.
- **Procedure drift**: Procedure not updated after modifications (management of change gap).
- **Not testing the response time** or the full end-to-end path.

### Partial Stroke Testing (PST)

#### Definition

**Partial Stroke Testing** is an online test method in which a shutdown (typically on/off) valve is moved through a limited portion of its travel (commonly 10–20% of stroke, though practice varies) and then returned to its normal position, without causing a process trip. PST confirms that the valve is not stuck and can move, thereby revealing a subset of dangerous undetected failures.

#### Why PST Is Used

- Full-stroke testing usually requires a process shutdown or bypass, which is costly and risky.
- Final elements, especially valves, often dominate $PFD_{avg}$ due to mechanical failure modes (stuck, sticking, seat/stem issues).
- PST can be run on-line, frequently (e.g., monthly, weekly, even daily), increasing diagnostic coverage between full proof tests.

#### What PST Can Detect

Typical dangerous failure modes PST can reveal:

- Stuck or seized valve stem/actuator (stiction, corrosion, scale)
- Blocked or restricted solenoid vent path (depending on method)
- Actuator pressure/spring problems (changes in required breakaway pressure/torque)
- Air supply or pneumatic circuit issues
- Positioner or position feedback faults (depending on the method)

#### What PST Cannot (Reliably) Detect

- Failure to fully close (e.g., obstruction near the seat, damage to the closure element at the end of travel)
- Seat leakage (valve not sealing tightly)
- Valve closure time over the full stroke
- Failures affecting only the final part of the travel
- Some solenoid failure modes if the PST path does not de-energize the safety solenoid (depending on implementation)

This is why **full proof tests remain necessary** and why PST has a defined **PST coverage factor**.

#### PST Coverage Factor

The **PST coverage** ($C_{PST}$) is the fraction of $\lambda_{DU}$ that PST can detect. It is valve, actuator, and application dependent. Published values for typical applications range widely, often cited roughly from about 40% to 70% for many on/off valve assemblies, but they can be lower or higher. [Unverified: values are application- and vendor-specific; use certified safety manual or analysis data and avoid generic assumptions.]

Failures detected by PST are removed from the undetected pool:

$$\lambda_{DU}^{PST,\text{detected}} = C_{PST} \cdot \lambda_{DU}$$



$$\lambda_{DU}^{PST,\text{remaining}} = (1 - C_{PST}) \cdot \lambda_{DU}$$

#### PFD with PST (Simplified Model)

A commonly used simplified approach for a 1oo1 valve with periodic PST at interval $T_{PST}$ and full proof test at interval $T_I$ is:

$$PFD_{avg} \approx C_{PST} \cdot \frac{\lambda_{DU} \cdot T_{PST}}{2} + (1 - C_{PST}) \cdot \frac{\lambda_{DU} \cdot T_I}{2}$$

(This simplification assumes PST detects its portion of failures at each PST and the remainder only at the full proof test, with perfect repair after detection; refined models also include PST effectiveness, test duration, and imperfect full proof test coverage.)

**Example**

$\lambda_{DU} = 2.0 \times 10^{-6}$ /h. Full proof test interval $T_I = 17520$ h (2 years). PST interval $T_{PST} = 730$ h (about monthly). $C_{PST} = 0.60$.

Without PST:

$$PFD_{avg} \approx \frac{2.0 \times 10^{-6} \times 17520}{2} = 1.752 \times 10^{-2}$$

With PST:

$$PFD_{avg} \approx 0.60 \cdot \frac{2.0 \times 10^{-6} \times 730}{2} + 0.40 \cdot \frac{2.0 \times 10^{-6} \times 17520}{2}$$



$$PFD_{avg} \approx 0.60 \times 7.3 \times 10^{-4} + 0.40 \times 1.752 \times 10^{-2} = 4.38 \times 10^{-4} + 7.008 \times 10^{-3}$$

**Output**

$PFD_{avg} \approx 7.45 \times 10^{-3}$ versus $1.752 \times 10^{-2}$ without PST, a reduction of roughly 57%. The result moves this valve element from SIL 1 range into SIL 2 range for the element alone. [Inference: actual benefit depends on the credited $C_{PST}$, which must be justified for the specific valve and application.]

```mermaid
flowchart LR
    A[Total Dangerous Undetected Failures] --> B[Detected by PST - fraction C_PST]
    A --> C[Not Detected by PST - fraction 1 minus C_PST]
    B --> D[Revealed at PST Interval T_PST]
    C --> E[Revealed at Full Proof Test Interval T_I]
```

### PST Implementation Methods

#### 1. PLC/Safety PLC-Initiated PST with Solenoid (Pneumatic Drop-out)

The logic solver briefly de-energizes the solenoid valve (a pulse) so the actuator moves partway; the solenoid is re-energized before the valve reaches the limit. Position is monitored via limit switch or position transmitter.

- **Advantages**: Simple, low hardware cost, can be done with existing instrumentation.
- **Limitations**: Timing-based control can be imprecise; may risk full trip if the pulse is too long; depends on actuator dynamics; accuracy of the stop position is limited; the test cycle itself exercises the safety solenoid, which must be considered in the safety design (hazard of the test itself).

#### 2. Smart Positioner / Digital Valve Controller (DVC)-Based PST

A smart positioner (e.g., a HART or FOUNDATION Fieldbus device with a safety-certified PST function) commands the valve to move a set percentage, records valve signature data (position vs. pressure/time), and returns it. The positioner may be mounted in series with the solenoid.

- **Advantages**: Accurate travel control, diagnostics (breakaway pressure, stroke time, friction signature), automatic scheduling, data logging.
- **Limitations**: Additional device in the pneumatic path that must be certified/safe; the positioner's own failure modes must be addressed in the SIL calculation; the safety function must not be compromised by the positioner (e.g., the positioner must not prevent the actuator venting upon a trip).

#### 3. Mechanical Jammer/Valve Travel Limiter Devices

A mechanical device inserted or activated to physically limit valve travel during the test.

- **Advantages**: Positive limit to travel, minimizing the risk of accidental full closure.
- **Limitations**: Additional mechanical components, installation complexity, need to ensure it fully releases for a real demand.

#### 4. Dedicated PST Controller / Integrated Solenoid-Based Devices

Self-contained devices designed specifically for PST, including pneumatic and electronic elements with certified safety function.

- **Advantages**: Purpose-built; certified safety data; typically include test scheduling and diagnostics.
- **Limitations**: Cost; integration with the PLC and plant asset management.

#### Comparison

| Method | Travel Control | Diagnostic Richness | Hardware Added | Typical Risk Concern |
| --- | --- | --- | --- | --- |
| Solenoid pulse | Low (time-based) | Low | Minimal | Spurious trip if pulse too long |
| Smart positioner | High (position-based) | High | Positioner | Positioner failure impacting safety function |
| Mechanical limiter | Positive stop | Low-Medium | Mechanical device | Failure to release |
| Dedicated PST device | High | Medium-High | PST controller | Added cost, integration |

### PST Setup Parameters

Typical parameters configured:

- **Travel target (% of stroke)**: Commonly 10–20%; must be enough to confirm movement but small enough to avoid process disturbance.
- **Maximum allowable travel / abort limit**: If travel exceeds this, abort and return.
- **Test duration/ramp rate**: Speed of movement.
- **Pass/fail criteria**: Maximum breakaway pressure/time, maximum friction, response time within limits, return to starting position.
- **Test interval**: Weekly, monthly, quarterly, etc.
- **Permissives**: Conditions under which PST may start (process stable, no active alarms, no other SIF bypass, valve in normal position, no demand present).
- **Fail-safe handling**: A trip demand during PST must always take priority and drive the valve to its safe state.

### PST Sequence (Generic)

```mermaid
sequenceDiagram
    participant Op as Operator/Scheduler
    participant PLC as Safety PLC
    participant Pos as Positioner or Solenoid
    participant V as Valve Actuator
    Op->>PLC: Request PST (or scheduled start)
    PLC->>PLC: Check permissives (no demand, process stable, no bypass)
    PLC->>Pos: Start PST command
    Pos->>V: Move toward target (e.g. 10 to 20 percent)
    V-->>Pos: Position feedback
    Pos-->>PLC: Position and pressure data
    PLC->>PLC: Compare to pass criteria
    PLC->>Pos: Return to normal position
    Pos->>V: Restore position
    PLC-->>Op: Report result, log data, raise alarm if failed
```

### PLC Implementation of PST Logic (Structured Text)

The example shows a state-machine-based PST sequence executed in a standard PLC for illustration. In a certified SIS, the equivalent function is typically implemented using certified function blocks, the positioner's embedded PST function, or a dedicated PST device, and the **trip function must always take priority**.

```iecst
(* Illustrative Partial Stroke Test sequencer *)
FUNCTION_BLOCK FB_PST
VAR_INPUT
    bStartPST        : BOOL;     (* Scheduled or manual start *)
    bTripDemand      : BOOL;     (* Active SIF demand - highest priority *)
    bProcessStable   : BOOL;     (* Permissive *)
    bBypassActive    : BOOL;     (* Other SIF bypass present *)
    rValvePos_pct    : REAL;     (* Valve position feedback, 0 = normal open, 100 = closed *)
    rBreakaway_pct   : REAL;     (* Optional: pressure/torque diagnostic, % of nominal *)
END_VAR
VAR_OUTPUT
    rPosCmd_pct      : REAL;     (* Position command to positioner *)
    bPSTActive       : BOOL;
    bPSTPass         : BOOL;
    bPSTFail         : BOOL;
    iState           : INT;
END_VAR
VAR
    rTarget_pct      : REAL := 15.0;  (* PST travel target *)
    rAbort_pct       : REAL := 25.0;  (* Abort travel limit *)
    rTolerance_pct   : REAL := 2.0;
    tTravelLimit     : TIME := T#30s; (* Max time to reach target *)
    tHold            : TIME := T#2s;  (* Dwell at target *)
    tReturnLimit     : TIME := T#30s;
    tonTravel        : TON;
    tonHold          : TON;
    tonReturn        : TON;
    rStart_pct       : REAL;
END_VAR

(* States: 0 Idle, 10 Moving, 20 Hold, 30 Returning, 40 Pass, 50 Fail *)

(* Trip demand overrides everything *)
IF bTripDemand THEN
    bPSTActive := FALSE;
    iState     := 0;
    (* Trip logic outside this block drives valve to safe state *)
    RETURN;
END_IF

CASE iState OF
    0: (* Idle *)
        bPSTActive := FALSE;
        bPSTPass   := FALSE;
        bPSTFail   := FALSE;
        rPosCmd_pct := 0.0;
        IF bStartPST AND bProcessStable AND NOT bBypassActive THEN
            rStart_pct := rValvePos_pct;
            bPSTActive := TRUE;
            iState := 10;
        END_IF

    10: (* Move to target *)
        rPosCmd_pct := rTarget_pct;
        tonTravel(IN := TRUE, PT := tTravelLimit);
        IF rValvePos_pct > rAbort_pct THEN
            iState := 50;  (* Over-travel *)
        ELSIF ABS(rValvePos_pct - rTarget_pct) <= rTolerance_pct THEN
            tonTravel(IN := FALSE);
            iState := 20;
        ELSIF tonTravel.Q THEN
            iState := 50;  (* Failed to reach target in time: possible stuck valve *)
        END_IF

    20: (* Hold *)
        rPosCmd_pct := rTarget_pct;
        tonHold(IN := TRUE, PT := tHold);
        IF tonHold.Q THEN
            tonHold(IN := FALSE);
            iState := 30;
        END_IF

    30: (* Return *)
        rPosCmd_pct := 0.0;
        tonReturn(IN := TRUE, PT := tReturnLimit);
        IF ABS(rValvePos_pct - rStart_pct) <= rTolerance_pct THEN
            tonReturn(IN := FALSE);
            iState := 40;
        ELSIF tonReturn.Q THEN
            iState := 50;  (* Failed to return *)
        END_IF

    40: (* Pass *)
        bPSTPass   := TRUE;
        bPSTActive := FALSE;
        iState := 0;

    50: (* Fail *)
        bPSTFail   := TRUE;
        bPSTActive := FALSE;
        rPosCmd_pct := 0.0;
        iState := 0;
END_CASE
END_FUNCTION_BLOCK
```

**Key Points**

- The trip demand check is first and unconditional, ensuring the PST never blocks a real safety action.
- Timers detect a stuck valve (target not reached in time) and failed return.
- An over-travel abort prevents accidental full closure.
- A failed PST must raise an alarm, trigger a work order, and be handled per the site's SIS procedures (not simply reset).
- This code is illustrative; behavior depends on the positioner, valve dynamics, and platform. Certified safety PLC programming restrictions (for example, limitations on data types and use of standard function blocks) apply.

### Valve Signature and Diagnostics

Smart positioners can capture a **valve signature** during PST: plotting actuator pressure (or drive signal) versus valve position/time.

Useful indicators:

| Indicator | What it suggests |
| --- | --- |
| Rising breakaway pressure over successive tests | Increasing stiction, corrosion, packing friction |
| Increasing time-to-move | Mechanical degradation, supply pressure issues |
| Position overshoot or oscillation | Positioner tuning or air supply issues |
| Failure to return | Spring fatigue, debris, mechanical binding |
| Abnormal pressure profile | Actuator leak, blocked vent |

Trending these indicators supports **predictive maintenance** and can reveal degradation long before a dangerous failure occurs.

### Integrating PST with Full Proof Testing

PST does not eliminate full proof tests. Plans typically combine:

1. **Frequent PST** (online) to catch sticking/seizure.
2. **Periodic full-stroke tests** (online if possible, otherwise at turnaround) to verify full travel, closure time, and seat leakage where applicable.
3. **Seat leak test and inspection** at turnaround.
4. **Complete overhaul/replacement** per mission time.

```mermaid
flowchart TD
    A[Valve in Service] --> B[Frequent PST - Weekly to Monthly]
    B --> C{PST Pass?}
    C -- Yes --> A
    C -- No --> D[Alarm, Work Order, Investigate]
    A --> E[Full Proof Test at Interval T_I]
    E --> F[Full Stroke, Timing, Leak Test, Inspection]
    F --> G{All Criteria Met?}
    G -- Yes --> A
    G -- No --> H[Repair or Replace, Retest]
    H --> A
```

Any extension of the full proof test interval justified by PST credit requires documented analysis, approval within the functional safety management process, and typically conservative treatment of $C_{PST}$.

### Safety and Risk Considerations of PST

- **Spurious trip risk**: Over-travel could cause an unintended process upset. Mitigate with abort limits, mechanical limiters, and permissives.
- **Test-induced failures**: The test itself exercises components and could cause a failure (e.g., solenoid wear, positioner fault). Include in the risk assessment.
- **Demand during test**: Design so that the safety function takes priority at all times; verify by test that a real demand overrides an in-progress PST.
- **Common cause**: If the positioner or PST device shares failure modes with the safety path, account for this in SIL verification.
- **Changes in process conditions**: PST behavior may vary with differential pressure and process fluid; testing at representative conditions improves validity.
- **Operator awareness**: Notify operations before PST; display PST status.
- **Management of change**: Adding PST to an existing SIF is a modification that must go through MOC and revalidation.

### Redundant Architectures and Testing Considerations

For redundant final elements (e.g., 1oo2, 2oo2, 2oo3), the testing strategy must consider:

- **1oo2 (two valves, either closes)**: Test each valve independently so that one remains available while the other is tested, maintaining protection during the test. Spurious trip is less likely during PST because only one valve moves partially.
- **2oo2 (both needed)**: PST on one valve may cause process disturbance since the SIF depends on both; careful design needed.
- **2oo3 for sensors**: One channel can be bypassed (degrading to 1oo2) during testing, providing continued protection.

The effective $PFD_{avg}$ and test staggering strategy should be calculated and documented; staggered testing can improve availability and reduce common-cause effects from simultaneous errors.

### Metrics and Continuous Improvement

Track and review:

- **Proof test pass/fail rate** per device type
- **Actual observed dangerous failure rate** vs. design assumption ($\lambda_{DU}$)
- **Proof test completion on time** (schedule compliance)
- **Average bypass duration** and frequency
- **PST success rate** and trend of diagnostic parameters
- **Repair times** after detected failure (affects mean time to restoration)

If the observed failure rate exceeds design assumptions, the SIL verification must be revisited: shorten the test interval, increase diagnostic coverage, upgrade components, or add redundancy.

$$\hat{\lambda}_{DU} = \frac{\text{Number of dangerous undetected failures found}}{\text{Total accumulated operating hours}}$$

(Use with adequate sample size and appropriate statistical confidence bounds. [Inference: small-sample estimates can be highly uncertain.])

### Worked End-to-End Example

**Scenario**: A high-high pressure SIF on a separator vessel closes an inlet shutdown valve. The SIF is required to achieve SIL 2 ($PFD_{avg} < 10^{-2}$).

**Components and assumed data** (illustrative):

| Component | Architecture | $\lambda_{DU}$ (per hour) |
| --- | --- | --- |
| Pressure transmitter | 1oo1 | $1.0 \times 10^{-7}$ |
| Safety PLC (logic solver) | 1oo1 | $2.0 \times 10^{-8}$ |
| Shutdown valve with solenoid | 1oo1 | $2.0 \times 10^{-6}$ |

**Step 1: Without PST, full proof test every 2 years ($T_I = 17520$ h), assuming 100% proof test coverage.**

$$PFD_{sensor} = \frac{1.0 \times 10^{-7} \times 17520}{2} = 8.76 \times 10^{-4}$$



$$PFD_{logic} = \frac{2.0 \times 10^{-8} \times 17520}{2} = 1.752 \times 10^{-4}$$



$$PFD_{valve} = \frac{2.0 \times 10^{-6} \times 17520}{2} = 1.752 \times 10^{-2}$$



$$PFD_{SIF} \approx 8.76 \times 10^{-4} + 1.752 \times 10^{-4} + 1.752 \times 10^{-2} = 1.857 \times 10^{-2}$$

**Result**: SIL 1 only. The valve dominates.

**Step 2: Add monthly PST ($T_{PST} = 730$ h, $C_{PST} = 0.60$) to the valve.**

$$PFD_{valve} = 0.60 \cdot \frac{2.0 \times 10^{-6} \times 730}{2} + 0.40 \cdot \frac{2.0 \times 10^{-6} \times 17520}{2} = 7.45 \times 10^{-3}$$



$$PFD_{SIF} \approx 8.76 \times 10^{-4} + 1.752 \times 10^{-4} + 7.45 \times 10^{-3} = 8.50 \times 10^{-3}$$

**Output**

$PFD_{SIF} \approx 8.5 \times 10^{-3}$, which is within the SIL 2 range. [Inference: this is a simplified illustration. A formal SIL verification should include architecture-specific formulas, imperfect proof test coverage, mean time to restoration, common cause factors ($\beta$), spurious trip rate, and the contribution of test equipment. The credited $C_{PST}$ must be supported by documented evidence.]

**Conclusion**

Adding PST reduced the dominant valve contribution enough to meet the SIL 2 target without shortening the full proof test interval or forcing a plant shutdown. However, the margin should be evaluated for sensitivity: if $C_{PST}$ drops to 0.3, the valve contribution rises significantly, and the SIL target may be missed.

### Practical Checklist

**Proof Testing**

- Procedure exists for every SIF, version-controlled and approved
- Test intervals match SIL verification assumptions
- End-to-end test performed whenever practical
- As-found and as-left data recorded
- Bypass formally authorized, time-limited, and alarmed
- Compensating measures defined before test
- Calibrated test equipment used
- Final element stroke time and leakage checked
- All forces/overrides removed after test
- Failures analyzed and fed into reliability data
- Competent, trained personnel assigned

**Partial Stroke Testing**

- $C_{PST}$ justified with manufacturer or independent data
- Safety function takes priority over PST at all times (verified by test)
- Permissives and abort limits configured
- PST device failure modes included in SIL verification
- Alarm and work order on PST failure
- Results logged and trended
- Full proof test still performed at defined interval
- MOC completed for addition of PST

### Common Misconceptions

- **"PST replaces proof testing."** It does not; it covers only a fraction of failure modes.
- **"A passed proof test means the SIF is as good as new."** Only if coverage is 100%; imperfect coverage leaves residual risk.
- **"Longer intervals are fine if nothing has failed."** Absence of observed failures does not prove the failure rate is low, particularly in low demand systems with sparse data.
- **"Safety PLC diagnostics make logic solver testing unnecessary."** Diagnostics reduce, but do not always eliminate, the need for periodic checks specified in the safety manual.
- **"Simulating a signal in the PLC is the same as testing the sensor."** It verifies logic and outputs only, not the sensing element or process connection.

### Related Topics

- Safety Integrity Level (SIL) Verification and PFD Calculation Methods
- Diagnostic Coverage and Safe Failure Fraction
- Common Cause Failure and Beta Factor Modeling
- Voting Architectures (1oo2, 2oo3) and Fault Tolerance
- Management of Change and Bypass Management in SIS
- Final Element Design: Solenoids, Actuators, and Fail-Safe Valve Selection
- Spurious Trip Rate and Process Availability Analysis
- Functional Safety Management Plan and Lifecycle Documentation
- Safety Manual Review and Proven-in-Use Justification
- Predictive Maintenance with Smart Valve Diagnostics
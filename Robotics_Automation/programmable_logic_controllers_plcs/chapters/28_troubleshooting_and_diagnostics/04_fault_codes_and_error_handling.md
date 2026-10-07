## Fault Codes and Error Handling


### Overview

A **fault code** is a numeric, alphanumeric, or symbolic identifier that a controller, module, drive, or network device reports when it detects an abnormal condition. **Error handling** is the set of design practices, in the controller's firmware and in the user program, that detect abnormal conditions, decide how the system reacts, report the condition to people, and support recovery.

Fault codes turn "something is wrong" into "this specific thing is wrong, here." Good error handling goes further: it keeps a fault from becoming a hazard, preserves the evidence needed for diagnosis, and returns the system to normal operation in a controlled way.

| Concept | Meaning |
| --- | --- |
| Fault / error | A detected condition that deviates from correct operation |
| Fault code | Identifier assigned to a fault class or specific event |
| Diagnostic event | A logged record with code, time, and location |
| Fault reaction | The automatic response to a fault (stop, hold, go to safe state, continue) |
| Severity | Classification of a fault's consequence (advisory, minor, major, fatal) |
| Fault latching | Holding a fault indication until it is deliberately reset |
| Reset / acknowledge | The action that clears a latched fault or confirms awareness of it |
| Fault handler | Program logic or firmware routine executed in response to a fault |
| Fail-safe | A design in which a fault drives the system to a safe state |

**Key Points**

- Fault code numbering, text, severity, and default reactions are **manufacturer-, family-, and firmware-specific**. The codes shown in this reference are **illustrative only** and must be replaced by the values in the manufacturer's documentation for the exact hardware and firmware.
- A code identifies a **symptom class**, not necessarily the root cause. Use it to locate where to look, then confirm with measurements and online views.
- Error handling should be designed **before** faults occur. Deciding the reaction to a fault during an incident is too late.
- Never clear a fault simply to restart. Record it, understand the cause, and confirm it is safe to restart.

### Classes of Faults

Faults are commonly grouped by where they originate. The classification below is a general model, and platforms name and split the classes differently.

| Class | Origin | Examples |
| --- | --- | --- |
| Hardware | Controller, rack, module, power | Module missing, wrong module type, module failure, backplane fault, supply undervoltage |
| Configuration | Mismatch between project and installed system | Hardware configuration differs from installed modules, invalid parameter, address conflict |
| Program (runtime) | User logic executing incorrectly | Division by zero, array index out of range, invalid data conversion, missing block, stack overflow |
| Timing | Execution exceeds allowed time | Scan-cycle watchdog timeout, task overrun, missed interrupt |
| Memory / storage | Controller memory and media | Battery low, retentive data lost, memory card error, checksum error |
| Communication | Networks and links | Connection timeout, device not found, duplicate address, bus fault, protocol error |
| I/O channel | Individual signals | Wire break, short circuit, overrange, underrange, sensor supply fault |
| Field device | Drives, instruments, valves | Drive overcurrent, overtemperature, position error, transmitter failure |
| Process | Conditions of the controlled process | High level, low pressure, no flow, motor overload, sequence step timeout |
| Safety | Safety functions and safety I/O | Discrepancy fault, safety input cross-fault, e-stop circuit fault |
| Security | Access and integrity | Unauthorized access attempt, protection violation, failed authentication |

Distinguishing **system faults** (the automation equipment is unhealthy) from **process faults** (the process is outside limits) matters, because different teams respond to them and because they need different alarm handling.

### Severity and Reaction

Each fault should have a defined **severity** and a defined **reaction**. Many controllers implement severity internally, and user programs should implement their own for application-level faults.

| Severity | Typical meaning | Typical reaction |
| --- | --- | --- |
| Information | Event recorded, no effect on operation | Log only |
| Advisory / warning | Operation continues, attention needed | Alarm, maintenance request |
| Minor / recoverable | Function impaired, may self-recover | Alarm, degraded mode, retry |
| Major | Function lost, unit must stop | Controlled stop of the affected unit, latch fault |
| Fatal / critical | Controller cannot continue safely | CPU to Stop or faulted state, outputs to defined state |
| Safety-critical | Protection or personnel risk | Safe state through the safety function |

#### Fault Reaction Options

| Reaction | Description | Consideration |
| --- | --- | --- |
| Ignore and log | Record without acting | Only for genuinely harmless events |
| Continue with substitute value | Use last good or default value | Risk of acting on stale data; flag quality |
| Alarm and continue | Notify operators, keep running | Requires operator response |
| Hold last state | Freeze outputs | May be unsafe for processes that drift |
| Controlled shutdown | Sequence to a safe stop | Requires a designed stop sequence |
| Immediate stop / de-energize | Drop outputs at once | Fast, but may stress equipment |
| Fail to defined safe state | Outputs move to configured fail-safe values | Must be defined for each output type |
| Restart / retry | Attempt automatic recovery | Limit retries to avoid repeated stress or hazard |

Fail-safe positions must be chosen from the process safety analysis. For example, a valve may need to fail closed, fail open, or fail in place, depending on the hazard.

### Fault Reporting Chain

```mermaid
flowchart TD
    A["Fault condition occurs"] --> B["Detected by firmware or program"]
    B --> C["Fault reaction applied (stop, hold, safe state, continue)"]
    B --> D["Event written to diagnostic buffer with code, time, location"]
    D --> E["Status indicators (LEDs, display)"]
    D --> F["Mapped to program tags"]
    F --> G["HMI / SCADA alarm and message"]
    G --> H["Operator or technician response"]
    H --> I{"Cause corrected?"}
    I -- "No" --> J["Investigate: buffer, measurements, documentation"]
    J --> H
    I -- "Yes" --> K["Reset / acknowledge"]
    K --> L["Verify normal operation"]
    L --> M["Record and review"]
```

### Where Fault Codes Come From

#### Controller and Module Diagnostics

Controllers keep an internal diagnostic record. Depending on the platform this may include:

- A **diagnostic buffer or event log** with time-stamped entries
- A **major/minor fault status** structure or word
- **Module fault codes** for individual I/O modules and communication modules
- **Channel-level codes** (wire break, short circuit, overrange)
- **Program fault information** identifying the block, task, or instruction that failed

#### Drives and Field Devices

Drives, soft starters, protection relays, and smart instruments report their own codes, often with a **fault history** and a **snapshot of operating values** at the time of the fault (current, voltage, temperature). Read the history before resetting, because a reset can overwrite or lose the information. Device codes reach the PLC through the network as status words or diagnostic messages, and are frequently the most detailed source.

#### Network and Protocol Diagnostics

Communication modules and managed switches report link states, connection errors, and protocol-specific status codes. Industrial protocols define standard error and status codes (for example, Modbus exception codes, CANopen emergency codes and error registers), which are documented in the respective specifications.

#### Application-Defined Codes

The user program should generate its own fault codes for conditions that the firmware cannot know, such as a valve that did not reach its open position within the expected time, or a sequence step that timed out.

### Reading and Interpreting a Fault Code

1. **Record** the exact code, text, time, and location before any reset.
2. **Identify the source**: controller, module, channel, drive, or program.
3. **Look up** the code in the manufacturer's documentation for the exact model and firmware version. The same number may mean different things on different products.
4. **Read the associated information**: location (rack, slot, channel), block, instruction, and any auxiliary data words.
5. **Find the earliest event** in a cascade. Later codes are often consequences.
6. **Decide the class**: hardware, configuration, program, timing, communication, or process.
7. **Test the leading hypothesis** with a measurement or online view.
8. **Correct** the cause, then reset and verify.

**Example: Hypothetical code table (illustrative only)**

| Code (hex) | Class | Description | First checks |
| --- | --- | --- | --- |
| 0x1001 | Hardware | Module missing or not responding | Seating, module power, backplane, module failure |
| 0x1002 | Configuration | Module type differs from configuration | Compare installed catalog number with the hardware configuration |
| 0x2001 | Program | Division by zero | Check divisor source, add a guard in logic |
| 0x2002 | Program | Array index out of range | Check index computation and bounds |
| 0x3001 | Timing | Scan watchdog exceeded | Check task load, loops, communication interrupts |
| 0x4001 | Memory | Battery low | Replace battery per procedure |
| 0x5001 | Communication | Connection timeout to device | Cable, address, device power, network load |
| 0x6001 | I/O channel | Wire break on analog input | Loop current, terminals, transmitter |

These entries are fabricated for teaching. They do **not** correspond to any manufacturer's real codes.

#### Bitmapped Fault Words

Many devices report faults as a **bit field**, where each bit represents a fault condition and several bits can be set at once. Reading a bit test is a standard operation. If a word is $W$ and bit $n$ is tested, then the condition is present when

$$\left\lfloor \frac{W}{2^{n}} \right\rfloor \bmod 2 = 1$$

**Example**

A drive status word has the value `16#0025` (binary `0000 0000 0010 0101`). Bits 0, 2, and 5 are set.

- 16#0025 = 37_{10}
- Bit 0: $\lfloor 37/1 \rfloor \bmod 2 = 1$, set
- Bit 1: $\lfloor 37/2 \rfloor \bmod 2 = 18 \bmod 2 = 0$, clear
- Bit 2: $\lfloor 37/4 \rfloor \bmod 2 = 9 \bmod 2 = 1$, set
- Bit 5: $\lfloor 37/32 \rfloor \bmod 2 = 1$, set

If the drive manual assigns bit 0 to overcurrent, bit 2 to overtemperature, and bit 5 to communication loss, three conditions are active at once. The bit assignments must always come from the device documentation.

**Example: Decoding a fault word in Structured Text**

```st
FUNCTION_BLOCK FB_DecodeFaultWord
VAR_INPUT
    FaultWord : WORD;     // Hypothetical layout, see the device manual for real assignments
END_VAR
VAR_OUTPUT
    Overcurrent   : BOOL; // Bit 0
    Overvoltage   : BOOL; // Bit 1
    OverTemp      : BOOL; // Bit 2
    GroundFault   : BOOL; // Bit 3
    ExternalTrip  : BOOL; // Bit 4
    CommLoss      : BOOL; // Bit 5
    AnyFault      : BOOL;
    FirstFaultBit : INT;  // Lowest set bit, or -1 if none
END_VAR
VAR
    i : INT;
END_VAR

Overcurrent  := (FaultWord AND 16#0001) <> 0;
Overvoltage  := (FaultWord AND 16#0002) <> 0;
OverTemp     := (FaultWord AND 16#0004) <> 0;
GroundFault  := (FaultWord AND 16#0008) <> 0;
ExternalTrip := (FaultWord AND 16#0010) <> 0;
CommLoss     := (FaultWord AND 16#0020) <> 0;

AnyFault := (FaultWord <> 16#0000);

FirstFaultBit := -1;
FOR i := 0 TO 15 DO
    IF FirstFaultBit = -1 THEN
        IF (FaultWord AND SHL(IN := WORD#1, N := i)) <> 0 THEN
            FirstFaultBit := i;
        END_IF;
    END_IF;
END_FOR;
END_FUNCTION_BLOCK
```

**Output**

| FaultWord | Overcurrent | OverTemp | CommLoss | AnyFault | FirstFaultBit |
| --- | --- | --- | --- | --- | --- |
| 16#0000 | FALSE | FALSE | FALSE | FALSE | -1 |
| 16#0001 | TRUE | FALSE | FALSE | TRUE | 0 |
| 16#0025 | TRUE | TRUE | TRUE | TRUE | 0 |

The "first" bit here is the lowest-numbered set bit, which is **not** necessarily the first event in time. Time order comes from the device's event log or from timestamps in the controller.

### Error Handling in the Controller Firmware

Behavior on faults varies significantly between platforms, and the following are common patterns.

- **Fault or organization blocks / fault routines:** Some platforms let the user program define a handler that runs when a specific class of fault occurs (for example a program error or an I/O access error). If no handler exists, the controller may go to Stop or a faulted mode. If a handler exists, the controller may continue, and the program becomes responsible for handling the situation.
- **Major versus minor faults:** Some systems distinguish **major** faults, which stop the controller unless handled, from **minor** faults, which set status bits and allow operation to continue. Minor fault bits must be monitored, or they go unnoticed.
- **Watchdog:** A hardware or firmware timer that stops the controller if the scan does not complete in time, protecting against runaway logic. Set it above the worst-case scan time with a margin:

$$T_{WD} \geq n \times T_{scan,max}$$

[Inference] A margin factor $n$ of roughly 2 to 3 is a common rule of thumb, but the right value depends on the platform, the task structure, and the process.

- **Fault behavior of outputs:** Depending on configuration, outputs may hold their last value, go to zero or off, or go to a user-defined substitute value when the controller stops or an I/O fault occurs. Configure and test this explicitly.
- **Restart behavior:** After power loss or a fault, the controller may restart automatically, wait for a manual restart, or use a warm or cold restart with different effects on retained data. Confirm that automatic restart is safe for the process.

Enabling and configuring these features is part of commissioning, and the defaults are not always appropriate.

### Error Handling in the User Program

#### Design Principles

1. **Detect** abnormal conditions explicitly instead of assuming inputs are valid.
2. **Classify** each condition by severity and assign a reaction.
3. **Contain** the fault, so it affects the smallest possible part of the process.
4. **Report** with a code, a clear text, a timestamp, and the source.
5. **Latch** important faults until a deliberate reset, so momentary events are not missed.
6. **Reset safely**, only after the cause is gone and conditions permit.
7. **Fail safe** by default. A lost signal or invalid value should lead to the safe state, not to the last state.
8. **Test** fault paths as deliberately as the normal paths.

#### Common Detection Techniques

| Technique | Purpose | Example |
| --- | --- | --- |
| Range and plausibility check | Reject impossible values | Level below 0 percent or above 100 percent |
| Rate-of-change check | Detect sensor spikes or freezes | Temperature changing by 50 degrees in one scan |
| Stuck-signal check | Detect frozen values | Analog value exactly unchanged for a long time when noise is expected |
| Feedback timeout | Confirm commanded action happened | Valve commanded open, no open-limit within 10 s |
| Discrepancy check | Compare redundant signals | Two transmitters differ by more than a limit |
| Heartbeat / watchdog signal | Detect a stopped partner | Counter that must change every second |
| Communication timeout | Detect lost devices | No fresh data from a device within its update window |
| Checksum / CRC / parity | Detect corrupted data | Serial protocol frame validation |
| Sequence step timeout | Detect a stuck sequence | Step active longer than the expected duration |
| Bounds check before use | Prevent runtime program faults | Validate array index before indexing |
| Divide guard | Prevent division by zero | Test divisor before dividing |

#### Signal Quality

Where a signal can fail, carry a **quality** indication with the value, so that downstream logic and displays know whether to trust it. Typical quality states are Good, Substituted (held or default), Bad (failed), and Simulated. This avoids silent use of stale data.

**Example: Analog input validation with quality and fail-safe substitution**

```st
FUNCTION_BLOCK FB_AI_Validated
VAR_INPUT
    RawIn        : INT;               // Raw counts from module
    RawLo        : INT := 0;          // Counts at 4 mA (nominal 0)
    RawHi        : INT := 27648;      // Counts at 20 mA (nominal 27648)
    EuLo         : REAL := 0.0;
    EuHi         : REAL := 100.0;
    FaultLoRaw   : INT := -691;       // Approx. 3.6 mA (wire-break threshold)
    FaultHiRaw   : INT := 29376;      // Approx. 21 mA
    MaxStep      : REAL := 20.0;      // Max plausible change per scan (EU)
    SafeValue    : REAL := 0.0;       // Fail-safe substitute
    UseLastGood  : BOOL := FALSE;     // TRUE = hold last good, FALSE = safe value
    Reset        : BOOL;              // Operator or supervisor reset of latched fault
END_VAR
VAR_OUTPUT
    Value        : REAL;
    Quality      : INT;               // 0 = Good, 1 = Substituted, 2 = Bad
    FaultCode    : INT;               // 0 = none, 1 = out of range, 2 = config, 3 = jump
END_VAR
VAR
    Span         : REAL;
    Scaled       : REAL;
    LastGood     : REAL;
    Latched      : BOOL;
    InitDone     : BOOL;
END_VAR

Span := INT_TO_REAL(RawHi) - INT_TO_REAL(RawLo);

IF Span = 0.0 THEN
    FaultCode := 2;
    Latched   := TRUE;
ELSIF (RawIn < FaultLoRaw) OR (RawIn > FaultHiRaw) THEN
    FaultCode := 1;
    Latched   := TRUE;
ELSE
    Scaled := EuLo + (EuHi - EuLo) * (INT_TO_REAL(RawIn) - INT_TO_REAL(RawLo)) / Span;
    IF InitDone AND (ABS(Scaled - LastGood) > MaxStep) THEN
        FaultCode := 3;
        Latched   := TRUE;
    END_IF;
END_IF;

IF Reset AND (FaultCode = 0 OR Latched) THEN
    // Reset takes effect only if the present sample is valid
    IF (Span <> 0.0) AND (RawIn >= FaultLoRaw) AND (RawIn <= FaultHiRaw) THEN
        Latched   := FALSE;
        FaultCode := 0;
        InitDone  := FALSE;    // Re-establish the last-good reference after reset
    END_IF;
END_IF;

IF Latched THEN
    IF UseLastGood THEN
        Value   := LastGood;
        Quality := 1;
    ELSE
        Value   := SafeValue;
        Quality := 2;
    END_IF;
ELSE
    Value    := Scaled;
    LastGood := Scaled;
    InitDone := TRUE;
    Quality  := 0;
    FaultCode := 0;
END_IF;
END_FUNCTION_BLOCK
```

**Output**

| Condition | Value | Quality | FaultCode |
| --- | --- | --- | --- |
| Normal, 12 mA (13824 counts) | 50.0 | 0 (Good) | 0 |
| Wire break (raw below −691), SafeValue = 0 | 0.0 | 2 (Bad) | 1 |
| Jump larger than MaxStep | Safe value or last good | 2 or 1 | 3 |
| Signal restored, Reset pressed | Scaled value | 0 (Good) | 0 |

The latching design forces a deliberate acknowledgment after a fault. Holding the last good value is appropriate only for signals where drift during the outage is acceptable, and the decision belongs to the process safety analysis. On a fresh start the jump check is inactive until the first good sample establishes a reference.

#### Avoiding Runtime Program Faults

Well-known causes of program-level faults, and defenses:

| Cause | Defense |
| --- | --- |
| Division by zero | Test the divisor before dividing |
| Array index out of range | Clamp or validate the index, and raise an application fault if invalid |
| Integer overflow or wrap-around | Use a wider data type, check limits, use saturating arithmetic where available |
| Invalid type conversion | Range-check before converting (for example REAL to INT) |
| Unbounded loops | Use bounded loops with known maximum iterations, and keep scan time in check |
| Uninitialized variables | Initialize explicitly, especially after restart |
| Negative or invalid time values | Validate before using in timers |
| Unhandled string operations | Check lengths before copying or concatenating |

**Example: Safe division and index guard**

```st
FUNCTION SafeDiv : REAL
VAR_INPUT
    Num     : REAL;
    Den     : REAL;
    Default : REAL := 0.0;
END_VAR
VAR_OUTPUT
    Error   : BOOL;
END_VAR

IF ABS(Den) < 1.0E-9 THEN
    Error   := TRUE;
    SafeDiv := Default;
ELSE
    Error   := FALSE;
    SafeDiv := Num / Den;
END_IF;
END_FUNCTION

FUNCTION ClampIndex : INT
VAR_INPUT
    Idx    : INT;
    MaxIdx : INT;
END_VAR
VAR_OUTPUT
    OutOfRange : BOOL;
END_VAR

IF Idx < 0 THEN
    OutOfRange := TRUE;
    ClampIndex := 0;
ELSIF Idx > MaxIdx THEN
    OutOfRange := TRUE;
    ClampIndex := MaxIdx;
ELSE
    OutOfRange := FALSE;
    ClampIndex := Idx;
END_IF;
END_FUNCTION
```

Functions with `VAR_OUTPUT` are permitted in IEC 61131-3, but support and behavior differ by platform, so check the target environment. Clamping hides the bug from the calculation, so the out-of-range flag must be reported as an application fault.

### Fault Latching, Acknowledgment, and Reset

A well-defined lifecycle prevents both lost faults and unsafe restarts.

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> ActiveUnacked: Fault condition true
    ActiveUnacked --> ActiveAcked: Operator acknowledges
    ActiveUnacked --> ClearedUnacked: Condition returns to normal
    ActiveAcked --> Latched: Condition still true, awaiting clear
    ActiveAcked --> Normal: Condition clear and reset permitted
    ClearedUnacked --> Normal: Operator acknowledges
    Latched --> Normal: Condition clear and reset command
```

**Definitions**

- **Acknowledge** means "I have seen this." It silences the audible alert and marks awareness. It does not clear the fault.
- **Reset** means "clear the latched fault state and permit restart." It should require that the underlying condition is no longer present.
- **Auto-reset** is acceptable for minor, self-recovering conditions, and unsafe for anything that can cause equipment motion or process upset on recovery.

**Reset rules**

1. A reset must not restart equipment by itself. Require a **fresh, deliberate start command** after reset.
2. A reset must not succeed while the fault condition is still true.
3. Resetting a **safety** fault follows the validated safety procedure, which may require a separate acknowledgment or a functional check.
4. Limit **automatic retries** (for example, a number of attempts within a time window), then latch the fault for human attention. Repeated automatic restart into a fault can damage equipment.

**Example: Latched fault with reset conditions**

```st
FUNCTION_BLOCK FB_LatchedFault
VAR_INPUT
    Condition     : BOOL;    // Raw fault condition (TRUE = fault present)
    Ack           : BOOL;    // Operator acknowledge
    ResetCmd      : BOOL;    // Reset command
    ResetPermit   : BOOL;    // Extra permissive for reset (e.g., safe state confirmed)
END_VAR
VAR_OUTPUT
    FaultActive   : BOOL;    // Latched fault state
    Unacknowledged: BOOL;
    RestartInhibit: BOOL;    // Prevents restart while fault is latched
END_VAR
VAR
    rtCond  : R_TRIG;
    rtAck   : R_TRIG;
    rtReset : R_TRIG;
END_VAR

rtCond(CLK := Condition);
rtAck(CLK := Ack);
rtReset(CLK := ResetCmd);

IF rtCond.Q THEN
    FaultActive    := TRUE;
    Unacknowledged := TRUE;
END_IF;

IF rtAck.Q THEN
    Unacknowledged := FALSE;
END_IF;

IF rtReset.Q AND NOT Condition AND ResetPermit THEN
    FaultActive    := FALSE;
    Unacknowledged := FALSE;
END_IF;

RestartInhibit := FaultActive;
END_FUNCTION_BLOCK
```

The fault is captured on the rising edge of the condition, so a brief event is still recorded. The reset is edge-triggered, and it takes effect only if the condition is gone and the extra permissive is true. `RestartInhibit` should feed the start permissives, so no start is possible while a fault remains latched.

### Fault Code Design for Your Own Programs

When defining application fault codes, design them as a system.

| Guideline | Rationale |
| --- | --- |
| Use a **structured numbering scheme** (for example by area, device type, and fault) | Predictable, sortable, searchable |
| Keep **one code per distinct condition** | Avoid ambiguous codes |
| Include **source identification** (device tag, area, step) | Locates the fault without guessing |
| Provide **clear text** for each code, in operator language | Reduces reliance on manuals |
| Add **severity and reaction** to the code definition | Consistent handling |
| Document **cause, effect, and corrective action** per code | Speeds up troubleshooting |
| Reserve **ranges** for system, device, process, and safety faults | Simplifies filtering |
| Keep a **single master fault table** under version control | One source of truth for program, HMI, and documentation |
| Avoid reusing retired codes | Preserves history in logs and reports |

**Example: Fault code register**

| Code | Source | Text | Severity | Reaction | Corrective action |
| --- | --- | --- | --- | --- | --- |
| 1001 | Valve XV-520 | Failed to open within 10 s | Major | Stop sequence, latch | Check air supply, solenoid, limit switch |
| 1002 | Valve XV-520 | Failed to close within 10 s | Major | Stop sequence, latch | Check actuator, obstruction, limit switch |
| 2001 | Motor M-301 | Overload trip | Major | Stop motor, latch | Check load, overload relay, motor current |
| 3001 | PT-101 | Signal out of range (wire break) | Minor | Substitute safe value, alarm | Check loop wiring and transmitter |
| 4001 | Line A | Communication loss to drive VFD-2 | Major | Controlled stop | Check network cable and drive power |
| 9001 | System | Battery low | Advisory | Alarm only | Schedule battery replacement |

#### Encoding Source and Fault in One Number

One approach packs the fault into an integer with a source ID and a fault ID:

$$C = 1000 \times S + F$$

where $S$ is the source or device identifier and $F$ the fault number, for $0 \le F < 1000$. Decoding uses integer division and the remainder:

$$S = \left\lfloor \frac{C}{1000} \right\rfloor, \qquad F = C \bmod 1000$$

For $C = 12003$, $S = 12$ and $F = 3$. The scheme must respect the data type's range, since a 16-bit signed integer holds at most 32767.

### Fault Logging and Presentation

#### What Each Fault Record Should Contain

| Field | Purpose |
| --- | --- |
| Timestamp (with time source quality) | Ordering and correlation |
| Fault code | Identification |
| Source (device tag, module, channel, block) | Location |
| Text | Operator-readable description |
| Severity | Prioritization |
| State transitions (occurred, acknowledged, cleared, reset) | Response history |
| Process context (mode, step, key values) | Diagnosis |
| User (for acknowledge and reset) | Accountability |

#### HMI Presentation

- Show **specific, actionable text** with the device tag, not only a number.
- Provide a **help or guidance** view with cause and corrective action.
- Use **priority and color** consistently, and add symbols or text so color is not the only cue.
- Present a **first-out** indication in trip cascades, using the earliest timestamp.
- Separate **system diagnostics** from **process alarms**.
- Avoid alarm floods with suppression by design, grouping, and priorities in line with alarm management guidance (for example ISA-18.2, IEC 62682).
- Keep a searchable **history** for trend analysis.

#### Event Ordering

Trip cascades depend on accurate time. Synchronize clocks (for example with NTP, or PTP where sub-millisecond ordering is needed) across controllers, HMIs, and servers. Where high-resolution sequence-of-events (SOE) recording is required, use I/O modules with hardware time-stamping, because program-level timestamps are limited by the scan time.

### Fault Statistics and Prioritization

Counting faults reveals which ones deserve engineering effort.

| Metric | Use |
| --- | --- |
| Occurrence count per code | Identifies frequent faults |
| Total downtime per code | Identifies costly faults |
| Mean time between occurrences | Shows chronic versus rare faults |
| Time to acknowledge / time to reset | Measures response |
| Repeat faults on the same device | Suggests an unresolved root cause |

A simple ranking multiplies frequency by consequence:

$$P_i = N_i \times \bar{t}_{down,i}$$

where $N_i$ is the number of occurrences of fault $i$ and $\bar{t}_{down,i}$ is the average downtime per occurrence. Faults with the largest $P_i$ are candidates for root cause analysis first. This is a Pareto-style prioritization aid, and weighting for safety or quality impact may be added.

**Example**

| Fault | N (per month) | Avg downtime (min) | P |
| --- | --- | --- | --- |
| Sensor misalignment, gate | 12 | 6 | 72 |
| Drive overtemperature | 3 | 45 | 135 |
| Communication timeout, remote I/O | 8 | 15 | 120 |
| Battery low (advisory) | 1 | 0 | 0 |

Here the drive overtemperature is the largest contributor to lost time, even though it is not the most frequent.

### Testing Error Handling

Fault paths are rarely exercised in normal operation, so they must be tested deliberately, during FAT and commissioning, and again after relevant changes.

**Test approaches**

| Test | Method | Expected result |
| --- | --- | --- |
| Wire break | Disconnect an analog loop wire (with authorization and safe conditions) | Channel fault, bad quality, defined fail-safe value, alarm |
| Sensor failure | Simulate out-of-range with a calibrator | Fault code and reaction as designed |
| Communication loss | Disconnect a network cable or power off a device | Timeout detected, outputs to defined state, alarm, clean recovery |
| Feedback failure | Prevent a valve from reaching its limit (test mode) | Feedback timeout fault and sequence stop |
| Power interruption | Controlled power cycle | Defined restart behavior, no unintended motion |
| Watchdog | Test in a simulator with a deliberately long scan | Controller reaction as configured |
| Reset behavior | Try to reset with the condition still active | Reset refused |
| Restart after reset | Reset a fault | Equipment does not restart without a new start command |
| Alarm delivery | Trigger each critical fault | Correct text, priority, and destination |
| Log integrity | Review the log after tests | Correct order, timestamps, and details |

Use **test modes and simulation** where possible instead of forces on live equipment, and follow the site's override procedures where forcing is unavoidable. Record the results in the test protocol.

### Documentation and Knowledge Base

- Maintain a **fault code manual** for the site: hardware fault code references (linked to the manufacturer manuals), the application fault register, and the corrective actions.
- Keep **troubleshooting guides** organized by symptom and by code.
- Record **root causes and fixes** from actual incidents, so repeated faults are solved faster.
- Version the fault register with the program. A change to the program that adds, removes, or renumbers a fault code must update the HMI text, documentation, and any external systems that consume the codes.

### Cybersecurity and Integrity Aspects

- Controllers may log **security events** such as failed logins, unauthorized connection attempts, mode changes, and downloads. Include these in monitoring, and treat unexpected mode changes or program modifications as potential incidents.
- Protect the ability to **clear logs and reset faults** with access control, since a person who can erase evidence can hide an event.
- Ensure diagnostic and fault data sent to higher-level systems travels over segmented, controlled paths.
- Restrict remote fault-reset capability, especially for faults that require a physical inspection before restart.

Logging capabilities and their configuration differ by product and version, and requirements often follow IEC 62443 or site policy.

### Common Mistakes and Best Practices

| Common mistake | Consequence | Best practice |
| --- | --- | --- |
| Clearing a fault before recording it | Lost evidence | Capture code, time, and location first |
| Treating the code as the diagnosis | Misdirected repair | Use the code to locate, then confirm with measurements |
| Assuming code meanings are universal | Wrong actions | Look up the code for the exact model and firmware |
| Ignoring minor faults and warnings | Small problems grow into failures | Monitor minor fault bits and advisory alarms |
| Auto-resetting hazardous faults | Repeated stress, unexpected restart | Latch, require inspection and a fresh start command |
| No defined output state on fault | Unpredictable or unsafe behavior | Configure and test fail-safe output behavior |
| Using last value silently on signal loss | Decisions on stale data | Carry signal quality and raise a fault |
| No handler for program faults | Controller stops unexpectedly | Validate inputs, guard operations, define fault handling deliberately |
| Vague messages such as "Fault 17" | Slow response | Clear text with device tag and corrective action |
| Untested fault paths | Failure of the protective response when needed | Test fault handling during FAT and commissioning |
| Unsynchronized clocks | Wrong first-out analysis | Time synchronization across devices |
| Duplicate or reused codes | Ambiguous history | Central register, no reuse |
| Alarm floods from cascades | Real cause hidden | First-out, suppression by design, prioritization |
| Fault handling written after programming | Gaps and inconsistencies | Design the fault strategy in the specification |

### Fault Handling Design Checklist

- Fault philosophy defined: classes, severities, reactions, and fail-safe states per output
- Manufacturer fault code documentation collected for every hardware family and firmware version in use
- Controller fault behavior configured and verified (major and minor faults, watchdog, output states, restart mode)
- Module and channel diagnostics enabled in the hardware configuration
- Diagnostic data mapped to tags and displayed with clear text on the HMI
- Application fault register with unique codes, text, severity, reaction, and corrective action
- Signal validation, plausibility checks, and quality flags in the program
- Guards against division by zero, index errors, overflow, and invalid conversion
- Fault latching, acknowledgment, and reset rules defined, with a required fresh start after reset
- Retry limits on automatic recovery
- Time synchronization and, where needed, hardware time-stamping
- Fault logging with timestamp, source, state transitions, and user
- Fault paths tested and recorded during FAT and commissioning
- Fault statistics reviewed and prioritized for root cause analysis
- Access control on fault reset and log clearing

### Conclusion

Fault codes and error handling together determine how quickly a control system explains its own failures and how safely it behaves when they occur. Reading a code well means recording it, locating its source, looking up its meaning for the exact product and firmware, and confirming the cause by measurement. Handling errors well means deciding in advance what each fault means, what the system does about it, how it is reported, and how it is recovered. The dependable patterns are consistent: validate signals and carry their quality, define fail-safe states, latch important faults, require deliberate reset and a fresh start, keep a single register of codes with clear text and corrective actions, synchronize time for reliable event ordering, and test the fault paths as carefully as the normal ones. With these in place, faults become short, well-documented events rather than long, uncertain outages.

**Next Steps**

- Compile a fault code reference for each controller, drive, and network device family on your site, linked to the manufacturer manuals
- Draft an application fault register with codes, text, severity, reaction, and corrective action for one machine
- Add signal validation with quality flags and a latched-fault block to a sample program
- Run a fault-injection test session on a simulator or training rig and record how each fault is reported and recovered

**Related Topics**

- Systematic troubleshooting methodology
- Using status indicators and diagnostic displays
- Force and override functions and their risks
- PLC diagnostic buffers and event logs
- Watchdog timers and scan-time management
- Fail-safe design and safe-state definition
- Alarm management and first-out analysis (ISA-18.2, IEC 62682)
- Analog signal validation and sensor fault detection
- Drive and motor protection faults
- Industrial network diagnostics and protocol error codes
- Sequence-of-events recording and time synchronization
- Building a fault knowledge base
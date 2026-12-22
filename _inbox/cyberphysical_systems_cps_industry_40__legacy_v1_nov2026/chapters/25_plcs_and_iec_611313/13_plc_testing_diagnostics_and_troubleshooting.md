## PLC Testing, Diagnostics, and Troubleshooting


### Introduction and Scope

PLC testing, diagnostics, and troubleshooting cover three related activities across the controller lifecycle:

- **Testing** verifies that control logic, I/O, communications, and safety interfaces behave as specified, before and during commissioning and after every change.
- **Diagnostics** is the built-in and engineered capability of a system to detect, classify, and report abnormal conditions (module faults, wire breaks, communication loss, program errors, process deviations).
- **Troubleshooting** is the structured human activity of locating and correcting the root cause of a malfunction using diagnostics, measurements, and system knowledge.

In Cyber-Physical Systems (CPS) and Industry 4.0 plants, these activities extend beyond the controller. Diagnostic data flows to SCADA, MES, historians, and cloud analytics through OPC UA and MQTT. Controller logic is validated against simulated plants (virtual commissioning), and test automation is integrated into CI/CD pipelines.

Two terms are used throughout:

- **Scan cycle:** The repeating sequence in which a PLC reads inputs into an input image, executes the user program, and writes the output image to field I/O. Program logic sees a consistent input snapshot during one scan.
- **Watchdog:** A timer that faults the controller if the scan (or a task) does not complete within a configured time.

**Key Points**

- Most field faults are not logic errors. They are wiring, power, sensor, actuator, network, or configuration problems. A disciplined process isolates the fault domain first.
- Testing at the earliest feasible level (unit, then integration, then FAT, SAT) is cheaper than finding defects on the plant floor.
- Behavior details (diagnostic buffer size, fault codes, force semantics, online-change limits, trace capabilities) vary by vendor, firmware, and version. Verify them against the documentation for the exact platform in use.

---

### Fault Domains and Failure Taxonomy

Troubleshooting begins by deciding which domain contains the fault. The following model organizes typical causes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" role="img" font-family="Arial, Helvetica, sans-serif">
<title>PLC System Fault Domains (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">PLC System Fault Domains (svg_diagram)</text>
<rect x="20" y="55" width="150" height="120" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="95" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Power and Environment</text>
<text x="95" y="100" text-anchor="middle" font-size="11" fill="#111111">24 V supply, ripple</text>
<text x="95" y="116" text-anchor="middle" font-size="11" fill="#111111">Grounding, EMI</text>
<text x="95" y="132" text-anchor="middle" font-size="11" fill="#111111">Temperature, vibration</text>
<text x="95" y="148" text-anchor="middle" font-size="11" fill="#111111">Moisture, dust</text>
<rect x="195" y="55" width="150" height="120" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="270" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Field Devices</text>
<text x="270" y="100" text-anchor="middle" font-size="11" fill="#111111">Sensors, encoders</text>
<text x="270" y="116" text-anchor="middle" font-size="11" fill="#111111">Valves, contactors</text>
<text x="270" y="132" text-anchor="middle" font-size="11" fill="#111111">Drives, motors</text>
<text x="270" y="148" text-anchor="middle" font-size="11" fill="#111111">Wiring, terminals</text>
<rect x="370" y="55" width="150" height="120" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="445" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">I/O Modules</text>
<text x="445" y="100" text-anchor="middle" font-size="11" fill="#111111">Channel faults</text>
<text x="445" y="116" text-anchor="middle" font-size="11" fill="#111111">Wire break, short</text>
<text x="445" y="132" text-anchor="middle" font-size="11" fill="#111111">Over-range, scaling</text>
<text x="445" y="148" text-anchor="middle" font-size="11" fill="#111111">Module parameters</text>
<rect x="545" y="55" width="150" height="120" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="620" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Network</text>
<text x="620" y="100" text-anchor="middle" font-size="11" fill="#111111">Cabling, switches</text>
<text x="620" y="116" text-anchor="middle" font-size="11" fill="#111111">Addressing, duplicates</text>
<text x="620" y="132" text-anchor="middle" font-size="11" fill="#111111">Latency, packet loss</text>
<text x="620" y="148" text-anchor="middle" font-size="11" fill="#111111">Topology, loops</text>
<rect x="720" y="55" width="160" height="120" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="800" y="78" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Controller</text>
<text x="800" y="100" text-anchor="middle" font-size="11" fill="#111111">Hardware, firmware</text>
<text x="800" y="116" text-anchor="middle" font-size="11" fill="#111111">Memory, scan time</text>
<text x="800" y="132" text-anchor="middle" font-size="11" fill="#111111">Configuration</text>
<text x="800" y="148" text-anchor="middle" font-size="11" fill="#111111">Mode (Run, Stop)</text>
<rect x="195" y="215" width="250" height="100" rx="6" fill="#e6f4f2" stroke="#0f766e" />
<text x="320" y="238" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Program Logic</text>
<text x="320" y="260" text-anchor="middle" font-size="11" fill="#111111">Sequence and interlock errors</text>
<text x="320" y="276" text-anchor="middle" font-size="11" fill="#111111">Race conditions, scan-order effects</text>
<text x="320" y="292" text-anchor="middle" font-size="11" fill="#111111">Type, range, and overflow errors</text>
<rect x="475" y="215" width="250" height="100" rx="6" fill="#e8eefc" stroke="#1d4ed8" />
<text x="600" y="238" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Process and Data Layer</text>
<text x="600" y="260" text-anchor="middle" font-size="11" fill="#111111">Recipes, setpoints, limits</text>
<text x="600" y="276" text-anchor="middle" font-size="11" fill="#111111">HMI, SCADA, MES commands</text>
<text x="600" y="292" text-anchor="middle" font-size="11" fill="#111111">Timestamp and clock errors</text>
<line x1="95" y1="177" x2="260" y2="213" stroke="#374151" stroke-width="1.2" marker-end="url(#arrowDom)" />
<line x1="800" y1="177" x2="640" y2="213" stroke="#374151" stroke-width="1.2" marker-end="url(#arrowDom)" />
<text x="450" y="342" text-anchor="middle" font-size="11" fill="#333333">Symptoms in one domain often originate in another. Isolate by elimination, starting at the field end or the controller end.</text>
</svg>

#### Failure Classes

| Class | Examples | Typical evidence |
| --- | --- | --- |
| Hardware, permanent | Failed output transistor, dead module, burned relay contact | Module LED, diagnostic buffer, no response to forcing |
| Hardware, intermittent | Loose terminal, cracked cable conductor, thermal drift | Faults correlated with vibration or temperature, flickering signals |
| Systematic software | Logic error, missing interlock, wrong scaling | Reproducible on the same input sequence |
| Timing and concurrency | Scan-order dependency, lost edge, task overrun | Occurs only under load or specific timing |
| Configuration | Wrong IP address, wrong module parameter, mismatched firmware | Fault appears after commissioning or replacement |
| Human and procedural | Bypassed sensor left forced, wrong recipe loaded | Change logs, shift records |
| Cybersecurity-related | Unauthorized download, mode change, network flooding | Audit logs, unexpected controller state changes |

---

### Testing Levels and the Verification Lifecycle

```mermaid
flowchart LR
    R["Requirements and functional specification"] --> D["Design and program development"]
    D --> U["Unit tests: function blocks"]
    U --> I["Integration tests: modules and interfaces"]
    I --> V["Virtual commissioning: plant simulation"]
    V --> F["FAT: Factory Acceptance Test"]
    F --> S["SAT: Site Acceptance Test"]
    S --> O["Operation: monitoring and maintenance"]
    O -->|"Change request"| D
    O -->|"Regression tests"| U
```

| Level | Scope | Environment | Typical artifacts |
| --- | --- | --- | --- |
| Unit | One function block or function | Simulator or PC runtime, test harness | Test cases, coverage report |
| Integration | Several blocks, I/O mapping, communication | Simulator or hardware-in-the-loop (HIL) | Interface test sheets |
| Virtual commissioning | Whole control program against a plant model | PLC simulator or soft PLC plus plant model | Scenario results, fault injection logs |
| FAT | Complete system at the supplier site | Real hardware, simulated or real process | Signed FAT protocol, punch list |
| SAT | System installed at the customer site | Real plant | Signed SAT protocol, as-built documents |
| Regression | After any change | Any of the above | Re-run test suite results |

#### Test Case Design

A test case defines a precondition, a stimulus, and an expected result. Common design techniques:

- **Equivalence partitioning:** Divide an input range into classes expected to behave the same, and test one value per class.
- **Boundary value analysis:** Test at and next to each limit, since off-by-one comparisons are common (for example `>` versus `>=`).
- **State coverage and transition coverage:** For state machines, visit every state and fire every transition.
- **Fault injection:** Deliberately simulate stuck sensors, slow actuators, wire breaks, and lost communications.
- **Negative testing:** Verify that illegal commands, out-of-range values, and invalid sequences are rejected safely.

For an analog input scaled linearly from raw counts to engineering units:

$$EU = EU_{min} + \frac{(Raw - Raw_{min})\,(EU_{max} - EU_{min})}{Raw_{max} - Raw_{min}}$$

**Example**: For a 4 to 20 mA transmitter mapped to 0 to 10 bar, with raw counts 5530 to 27648 (a common convention for 4 to 20 mA on 0 to 27648-count modules, but verify against the module manual), boundary and diagnostic tests would include:

| Test point | Raw counts | Expected EU (bar) | Expected diagnostic |
| --- | --- | --- | --- |
| Lower limit | 5530 | 0.0 | none |
| Midpoint | 16589 | approximately 5.0 | none |
| Upper limit | 27648 | 10.0 | none |
| Below range (wire break) | approximately 0 | not trusted | Wire break or under-range fault |
| Over range | above 27648 | not trusted | Over-range fault |

The test confirms that out-of-range counts are flagged and not silently scaled into plausible-looking values.

#### Coverage Metrics

| Metric | Definition |
| --- | --- |
| Statement coverage | Each statement runs at least once |
| Branch (decision) coverage | Each `IF` and `CASE` outcome is taken at least once |
| Condition coverage | Each Boolean sub-condition is evaluated true and false |
| MC/DC | Each condition independently affects the decision outcome (used in high-integrity domains) |
| State and transition coverage | Each state and each transition is exercised |
| Requirement coverage | Each requirement has at least one passing test |

Requirement coverage can be expressed as:

$$C_{req} = \frac{N_{tested}}{N_{total}} \times 100\%$$

Coverage metrics reveal what was not tested. They do not prove that tested behavior is correct.

---

### Unit Testing PLC Code

#### Design for Testability

- Keep function blocks free of direct hardware addresses. Pass I/O in through inputs and outputs, and map physical I/O in one separate layer.
- Make time an injectable dependency where practical. Tests that wait real seconds are slow and fragile.
- Avoid hidden global state. Use explicit inputs, outputs, and instance data.
- Expose internal state (current step, fault code) through outputs for assertion.

#### Frameworks and Tools

| Platform | Typical tools |
| --- | --- |
| CODESYS | CODESYS Test Manager, CODESYS Static Analysis, CODESYS Profiler, simulation mode |
| TwinCAT 3 | TcUnit (open-source), TwinCAT Test Runner, Static Analysis, TwinCAT Scope |
| TIA Portal | PLCSIM, PLCSIM Advanced, TIA Test Suite (edition and version dependent), Openness for scripting |
| Studio 5000 | Logix Emulate or Logix Echo, Logix Designer SDK, L5X export for automated checks |

Product names and availability change between releases. Verify the current tool set for the target version.

#### Example: Test Fixture for a Timer-Based Function Block

The function block under test is a debounce filter that passes a Boolean only after it has been stable for a set time.

**Example**

```pascal
FUNCTION_BLOCK FB_Debounce
VAR_INPUT
    xIn   : BOOL;
    tTime : TIME := T#50MS;
END_VAR
VAR_OUTPUT
    xOut  : BOOL;
END_VAR
VAR
    fbOn  : TON;
    fbOff : TOF;
END_VAR

fbOn(IN := xIn, PT := tTime);
fbOff(IN := xIn, PT := tTime);
xOut := fbOn.Q OR fbOff.Q;
```

A simple scan-counter-driven test harness (framework-independent) assumes a fixed simulated scan time. Replacing real timers with a scan counter makes the test deterministic:

```pascal
FUNCTION_BLOCK FB_DebounceCounted
VAR_INPUT
    xIn      : BOOL;
    iLimit   : INT := 5;       // number of scans the input must be stable
END_VAR
VAR_OUTPUT
    xOut     : BOOL;
END_VAR
VAR
    iCount   : INT;
    xLast    : BOOL;
END_VAR

IF xIn <> xLast THEN
    iCount := 0;
    xLast  := xIn;
ELSIF iCount < iLimit THEN
    iCount := iCount + 1;
END_IF

IF iCount >= iLimit THEN
    xOut := xLast;
END_IF
```

```pascal
PROGRAM PRG_TestDebounce
VAR
    fbDut     : FB_DebounceCounted;
    iScan     : INT;
    iTestStep : INT;
    xPass     : BOOL := TRUE;
    sResult   : STRING(80);
END_VAR

CASE iTestStep OF
    0:  // Stimulus: hold input TRUE for 3 scans (shorter than the limit)
        fbDut(xIn := TRUE, iLimit := 5);
        iScan := iScan + 1;
        IF iScan = 3 THEN
            // Expectation: output still FALSE
            IF fbDut.xOut THEN xPass := FALSE; sResult := 'T1 fail: output too early'; END_IF
            iScan := 0;
            iTestStep := 10;
        END_IF

    10: // Stimulus: glitch low for one scan, then high for 6 scans
        fbDut(xIn := FALSE, iLimit := 5);
        iScan := iScan + 1;
        IF iScan = 1 THEN iTestStep := 20; iScan := 0; END_IF

    20: fbDut(xIn := TRUE, iLimit := 5);
        iScan := iScan + 1;
        IF iScan = 6 THEN
            IF NOT fbDut.xOut THEN xPass := FALSE; sResult := 'T2 fail: output not set'; END_IF
            iTestStep := 99;
        END_IF

    99: ; // Test complete: inspect xPass and sResult
END_CASE
```

Note that the case 0 expectation depends on the exact counting semantics of the block, which the test makes explicit. Test harness structure, assertion libraries, and execution control differ between frameworks.

**Output**

An illustrative result record, not a measurement:

```text
Test run: PRG_TestDebounce
T1  short pulse (3 scans)   PASS
T2  stable high (6 scans)   PASS
Overall: PASS (2 of 2)
```

#### Mutation Testing as a Quality Check

A mutation is a small deliberate change to the code under test, for example changing `>=` to `>`. If no test fails, the test suite is weak at that point. Mutation testing is not built into most PLC toolchains, but it can be done manually or by script on text-exportable formats (PLCopen XML, TcPOU, L5X).

**Key Points**

- Timer-heavy logic should be tested with controllable time. Real-time tests are slow and can be flaky.
- Test the failure paths (timeouts, invalid input, wire break) at least as carefully as the normal path.
- Store tests with the source code under version control, and run them automatically on every change where tooling permits.

---

### Simulation, Emulation, and Virtual Commissioning

| Approach | Description | Fidelity | Typical use |
| --- | --- | --- | --- |
| Logic simulation | Program runs in a simulator with manually toggled I/O | Low | Syntax and basic logic checks |
| Soft PLC with plant model | Real runtime on PC, connected to a software plant model | Medium to high | Virtual commissioning |
| Controller emulation | Emulator replicates the controller firmware behavior | High for logic, limited for timing and hardware | Integration testing, training |
| Hardware-in-the-loop (HIL) | Real controller connected to a real-time simulator that emulates the plant I/O | High | Pre-FAT validation, timing validation |
| Real plant | Actual machine | Highest | SAT and commissioning |

```mermaid
flowchart LR
    subgraph PLCSide["Controller side"]
        P["PLC program: real or emulated"]
    end
    subgraph SimSide["Simulation side"]
        M["Plant model: physics and kinematics"]
        T["Test scenario engine: faults, sequences"]
    end
    P <-->|"I/O signals via OPC UA, Modbus TCP, ADS, or fieldbus"| M
    T --> M
    T --> P
    M --> L["Logging and pass/fail evaluation"]
    P --> L
```

#### Benefits and Limits

**Benefits**

- Logic is exercised before hardware exists, which shortens on-site commissioning.
- Dangerous scenarios (collisions, overpressure, runaway) can be tested without physical risk.
- Fault injection is repeatable.

**Limits**

- Plant model accuracy bounds the value of the results. A passing simulation proves behavior against the model, not against the real plant.
- Simulated timing (communication latency, scan jitter, I/O update modes) differs from real hardware. Timing-sensitive logic must be revalidated on target hardware.
- Emulators may not reproduce all firmware-specific behavior [version dependent].

---

### Built-In Diagnostics

#### Hardware and System Diagnostics

Modern controllers and I/O modules provide layered diagnostics:

| Layer | Diagnostic information | Typical access |
| --- | --- | --- |
| Controller | CPU state (Run, Stop, Fault), scan time, memory use, firmware, battery or capacitor status | Status LEDs, engineering software, web server, OPC UA |
| Module | Channel-level faults (wire break, short circuit, overtemperature, supply loss) | Module LEDs, diagnostic alarms, tags |
| Network | Device presence, link state, topology, error counters | Controller diagnostics, switch SNMP, topology tools |
| Program | Runtime errors (division by zero, array index out of range, type errors), watchdog violations | Fault routines, error organization blocks, system function blocks |
| Event log | Time-stamped sequence of system events | Diagnostic buffer, controller log |

#### Controller Modes and Fault Behavior

When a controller detects a serious fault, it typically transitions to a fault or stop state and applies the configured output behavior (outputs off, hold last value, or a defined substitute value). Handling differs by platform:

| Platform | Typical mechanism |
| --- | --- |
| Siemens (S7-1200 and S7-1500) | Diagnostic buffer, system diagnostics, error handling through organization blocks (for example time-error, programming-error, and diagnostic-interrupt OBs), `GET_ERROR` and `GET_ERR_ID` in SCL |
| Rockwell (Logix) | Controller fault log, program-fault and major-fault handling in fault routines, `GSV` and `SSV` instructions to read and write system values, minor fault indicators |
| CODESYS | Logging in the runtime, exception handlers through library blocks, task monitor, PLC browser |
| TwinCAT 3 | Event logger, system manager error codes, ADS return codes, PLC exception handling |

Exact block numbers, fault codes, and default responses depend on controller family and firmware. Read the documentation for the installed version.

#### Common Fault Codes and Causes

The table lists categories rather than vendor-specific codes:

| Category | Typical causes |
| --- | --- |
| Watchdog or scan-time overrun | Infinite loop, excessively long task, communication-heavy blocks, insufficient CPU |
| Array index out of range | Unvalidated index, off-by-one, uninitialized pointer |
| Division by zero | Missing zero-check on divisor, scaling parameters not yet loaded |
| Arithmetic overflow | Integer width too small, accumulating counters |
| Module missing or wrong type | Hardware replacement with a different part, incorrect hardware configuration |
| Communication loss | Cable fault, address conflict, switch failure, overloaded network |
| Memory or retentive data error | Battery or capacitor failure, corrupted retained data after power loss |

#### Wire-Break and Channel Diagnostics

Wire-break detection often relies on the sensor signal signature. For 4 to 20 mA inputs, a current below a threshold slightly under 4 mA indicates a broken wire or failed transmitter. The loop is considered healthy if:

$$I_{min,valid} \le I_{loop} \le I_{max,valid}$$

where typical values (for example, near 3.6 mA and 21 mA, with NAMUR NE 43 style ranges) are configurable and vendor-specific. The diagnostics must be enabled and tied to program logic, since a diagnostic that only lights a module LED does not stop a process from acting on a bad value.

**Example**

```pascal
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    iRaw       : INT;
    rEuMin     : REAL;
    rEuMax     : REAL;
    iRawMin    : INT := 5530;    // example 4 mA count, verify per module
    iRawMax    : INT := 27648;   // example 20 mA count, verify per module
    iRawUnder  : INT := 4000;    // below this: wire break (example value)
    iRawOver   : INT := 28500;   // above this: over-range (example value)
END_VAR
VAR_OUTPUT
    rValue     : REAL;
    xValid     : BOOL;
    iDiag      : INT;            // 0 OK, 1 wire break, 2 over-range
END_VAR

IF iRaw < iRawUnder THEN
    iDiag := 1;
    xValid := FALSE;
ELSIF iRaw > iRawOver THEN
    iDiag := 2;
    xValid := FALSE;
ELSE
    iDiag := 0;
    xValid := TRUE;
    rValue := rEuMin + (INT_TO_REAL(iRaw - iRawMin) * (rEuMax - rEuMin))
                       / INT_TO_REAL(iRawMax - iRawMin);
END_IF
// On invalid input, rValue holds its last good value. Consumers must check xValid.
```

A downstream function block should treat `xValid = FALSE` as a trigger for a defined fallback, such as holding the last value for a limited time, switching a controller to manual, or tripping to a safe state.

---

### Program-Level Diagnostics Patterns

#### Heartbeat and Communication Supervision

A heartbeat is a counter or toggling bit exchanged between two communicating parties. The receiver declares loss if the value does not change within a timeout.

**Example**

```pascal
FUNCTION_BLOCK FB_HeartbeatMonitor
VAR_INPUT
    iHeartbeatIn : UINT;          // counter received from the partner
    tTimeout     : TIME := T#3S;
END_VAR
VAR_OUTPUT
    xAlive       : BOOL;
END_VAR
VAR
    iLast        : UINT;
    fbWatch      : TON;
END_VAR

fbWatch(IN := (iHeartbeatIn = iLast), PT := tTimeout);
IF iHeartbeatIn <> iLast THEN
    iLast := iHeartbeatIn;
END_IF
xAlive := NOT fbWatch.Q;
```

A toggling Boolean can fail "frozen at TRUE" or "frozen at FALSE" and still look like a valid value, so a free-running counter is preferable. The timeout should exceed the longest expected update interval of the partner, including scan and network jitter.

#### Process-Based Diagnostics (Plausibility Checks)

| Check | Rule | Example |
| --- | --- | --- |
| Command and feedback | Actuator commanded but no feedback within time | Valve opened, limit switch not reached in 3 s |
| Rate of change | Value changes faster than physically possible | Temperature rising 50 K per second |
| Cross-sensor consistency | Redundant sensors disagree | Two level transmitters differ by more than a tolerance |
| Stuck signal | Value does not change though process is moving | Flow meter constant while pump runs at varying speed |
| Energy balance | Input and output do not match within tolerance | Tank inflow minus outflow does not match level change |

The tank mass balance check, for a tank with cross-section $A$, inflow $Q_{in}$, outflow $Q_{out}$, and level $h$:

$$A\,\frac{dh}{dt} = Q_{in} - Q_{out}$$

A persistent residual

$$r(t) = A\,\frac{dh}{dt} - (Q_{in} - Q_{out})$$

that exceeds a threshold $\theta$ for a minimum time suggests a sensor error, a leak, or an unmeasured flow. This residual-based approach is the foundation of model-based fault detection.

**Example**

```pascal
FUNCTION_BLOCK FB_FeedbackSupervision
VAR_INPUT
    xCommand   : BOOL;
    xFeedback  : BOOL;
    tAllowed   : TIME := T#3S;
END_VAR
VAR_OUTPUT
    xFault     : BOOL;
END_VAR
VAR
    fbTimer    : TON;
END_VAR

fbTimer(IN := (xCommand <> xFeedback), PT := tAllowed);
IF fbTimer.Q THEN
    xFault := TRUE;           // latched until reset by calling logic
END_IF
```

Choose the allowed time from the measured worst-case travel time with margin, using:

$$T_{allowed} = T_{nom,max}\,(1 + m) + 2\,T_{scan}$$

where $m$ is a margin fraction.

#### Alarm Design

Effective alarm design prevents alarm floods that mask real faults. Common guidance (aligned with ISA-18.2 and EEMUA 191 concepts) includes:

- Every alarm needs a defined operator action.
- Use first-out logic to identify the initiating fault in a cascade.
- Apply on-delay and deadband to avoid chattering.
- Group and suppress consequential alarms when a root alarm is active.
- Classify alarms by priority and route them accordingly.

A deadband prevents repeated alarm toggling around a setpoint. With setpoint $SP$ and deadband $\Delta$:

$$\text{Alarm ON: } x > SP \qquad\qquad \text{Alarm OFF: } x < SP - \Delta$$

**Example**

```pascal
FUNCTION_BLOCK FB_AlarmHiHyst
VAR_INPUT
    rValue    : REAL;
    rLimit    : REAL;
    rDeadband : REAL;
    tOnDelay  : TIME := T#2S;
END_VAR
VAR_OUTPUT
    xAlarm    : BOOL;
END_VAR
VAR
    fbDelay   : TON;
END_VAR

fbDelay(IN := (rValue > rLimit) OR (xAlarm AND rValue > rLimit - rDeadband),
        PT := tOnDelay);
xAlarm := fbDelay.Q;
```

The delay timer also provides the on-delay behavior. The alarm drops out once the value falls below `rLimit - rDeadband`.

#### First-Out Detection

**Example**

```pascal
FUNCTION_BLOCK FB_FirstOut
VAR_INPUT
    aAlarm   : ARRAY[0..7] OF BOOL;
    xReset   : BOOL;
END_VAR
VAR_OUTPUT
    iFirst   : INT := -1;       // index of first alarm, -1 if none
END_VAR
VAR
    i        : INT;
END_VAR

IF xReset THEN
    iFirst := -1;
END_IF

IF iFirst = -1 THEN
    FOR i := 0 TO 7 DO
        IF aAlarm[i] THEN
            iFirst := i;
            EXIT;
        END_IF
    END_FOR
END_IF
```

If two alarms occur in the same scan, the lowest index is reported. Where true ordering matters, use timestamped event detection at the I/O level (sequence-of-events modules) instead.

**Key Points**

- Diagnostics must feed logic. A fault bit that nobody reads does not protect the process.
- Latch faults until acknowledged, and keep the first-out code.
- Prefer free-running counters over toggle bits for communication supervision.

---

### Online Debugging Tools and Their Risks

| Tool | Purpose | Risk |
| --- | --- | --- |
| Online monitoring | Watch live values in the program editor | Low. Can increase communication load on busy controllers |
| Watch tables or tag monitors | View selected tags grouped by task | Low |
| Forcing | Override an input or output value regardless of the program | High. Remains active until removed, bypasses interlocks |
| Breakpoints and single-cycle mode | Pause execution at a point or run one cycle | High on a live process. Outputs may hold last state |
| Online change (edit in Run) | Modify program while controller runs | Medium to high. Can cause output glitches, state resets, or scan-time spikes |
| Trace and scope | Record signals at scan or faster resolution | Low to medium. Adds CPU load |
| Cross-reference | Find all uses of a tag | Low |

#### Forcing Safely

Forcing overrides data and is a common root cause of accidents and "ghost" faults. Safe practice includes:

- Obtain authorization and perform a risk assessment before forcing outputs on a live machine.
- Use lockout and tagout (LOTO) where energy sources are involved.
- Record every force (what, why, who, when) and remove it as soon as testing ends.
- Use indicator lamps or HMI banners that show whether any force is active, where the platform provides a force status flag.
- Never use a force as a permanent fix.
- Safety-rated I/O generally cannot be forced in normal operation, and safety parameters are typically protected by a separate password or signature [vendor dependent].

#### Online Change Considerations

Online change (also called edit in run or download changes) can retain data while replacing code, but not every change is allowed, and behavior depends on the platform:

- Adding or removing variables in a function block interface can reset instance data, depending on the platform.
- Changing the order or size of data structures can reinitialize retained values.
- Scan time may spike while the new code is activated, possibly triggering a watchdog.
- Always have a rollback plan (an offline project backup), and verify the compare function reports the intended changes only.

#### Trace and Scope Measurement

Controller traces capture variables at a defined sample rate, often tied to a task cycle. Sample rate must satisfy the Nyquist criterion for the signals of interest:

$$f_s \ge 2\,f_{max}$$

In practice a factor of 5 to 10 above the highest frequency of interest is common. If the trace samples once per scan, events shorter than a scan are not visible, and a faster measurement method (oscilloscope, logic analyzer, hardware-triggered capture) is needed.

**Example**: A 40 Hz oscillation in a drive speed signal is to be diagnosed. With a 10 ms task cycle, $f_s = 100\ \text{Hz}$, which exceeds $2 \times 40 = 80\ \text{Hz}$ but is marginal. A 2 ms task or a dedicated high-resolution trace is preferable.

---

### Scan Time and Performance Diagnostics

#### Scan Time Model

$$T_{scan} = T_{in} + T_{logic} + T_{out} + T_{comm} + T_{sys}$$

where $T_{in}$ and $T_{out}$ are I/O update times, $T_{logic}$ is user program execution, $T_{comm}$ is communication servicing, and $T_{sys}$ is operating system overhead. Many platforms reserve a percentage of CPU time for communications, which trades scan time against communication responsiveness [vendor dependent].

#### Symptoms of Scan-Time Problems

| Symptom | Probable cause |
| --- | --- |
| Watchdog fault | A single scan exceeds the watchdog limit |
| Jitter in cyclic outputs | Variable $T_{logic}$ due to branching or loops |
| Slow HMI response | Communication share too low, overloaded network |
| Missed short pulses | Pulse shorter than $T_{scan}$ plus input filter time |
| Increase after a program change | Added logic, online change side effects |

#### Measuring and Managing

- Read the controller's last, minimum, and maximum scan times, and record them at commissioning as a baseline.
- Measure worst-case scan time under peak load, with all HMIs and communications active.
- Avoid unbounded loops (`WHILE` and `REPEAT`) in cyclic tasks, and bound `FOR` loop iteration counts.
- Distribute heavy computation across scans using an incremental processing pattern.

**Example**: Process a large array in slices of 50 elements per scan:

```pascal
VAR CONSTANT
    C_SIZE  : INT := 1000;
    C_SLICE : INT := 50;
END_VAR
VAR
    aData   : ARRAY[0..999] OF REAL;
    iStart  : INT;
    i       : INT;
    rSum    : REAL;
END_VAR

FOR i := iStart TO MIN(iStart + C_SLICE - 1, C_SIZE - 1) DO
    rSum := rSum + aData[i];
END_FOR

iStart := iStart + C_SLICE;
IF iStart >= C_SIZE THEN
    // Slice cycle finished: publish rSum, then reset
    iStart := 0;
    rSum := 0.0;
END_IF
```

The result becomes available every $C_{SIZE}/C_{SLICE} = 20$ scans, so consumers must handle that latency.

#### Multi-Task Utilization

For $n$ periodic tasks with execution time $C_i$ and period $T_i$:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i}$$

A high $U$ raises the risk of overruns and jitter. The Liu and Layland sufficient bound for rate-monotonic scheduling is $U \le n\,(2^{1/n} - 1)$. PLC runtimes use priority-based scheduling with platform-specific behavior, so treat this as an estimate only.

---

### Structured Troubleshooting Methodology

```mermaid
flowchart TD
    A["1. Define the symptom precisely"] --> B["2. Ensure personal and process safety"]
    B --> C["3. Gather evidence: logs, LEDs, alarms, recent changes"]
    C --> D["4. Form hypotheses, ranked by likelihood and test cost"]
    D --> E["5. Test one hypothesis at a time"]
    E --> F{"Cause confirmed?"}
    F -->|"No"| D
    F -->|"Yes"| G["6. Correct the root cause"]
    G --> H["7. Verify with a repeatable test"]
    H --> I["8. Document: cause, fix, prevention"]
    I --> J["9. Remove temporary measures: forces, bypasses"]
```

#### Step Details

1. **Define the symptom.** Distinguish *what is observed* from *what is assumed*. "The conveyor does not start" is a symptom. "The motor is broken" is a hypothesis.
2. **Secure the situation.** Apply LOTO where required. Know the safe state of the machine. Do not bypass safety devices.
3. **Gather evidence before touching anything.** Capture the diagnostic buffer, alarm list, and tag values before any restart, because restarts may clear volatile information.
4. **Form hypotheses.** Rank by probability and by the cost of testing. A loose connector check often precedes a program change.
5. **Test one variable at a time.** Changing several things at once removes the ability to know which one worked.
6. **Fix the root cause.** Replacing a blown fuse without finding why it blew creates a repeat failure.
7. **Verify.** Reproduce the original conditions, and run a regression test for adjacent functions.
8. **Document.** Capture symptom, cause, fix, and preventive action in a maintenance system, and update drawings and code comments.
9. **Clean up.** Remove forces and temporary jumpers, and restore normal modes.

#### Common Search Strategies

| Strategy | When to use |
| --- | --- |
| Half-split | Divide the signal chain in the middle and test whether the signal is good there. Repeat on the faulty half |
| Follow the signal | Trace from the actuator back to the output, then to the logic, then to the permissives |
| Compare with a known-good unit | Identical machine or station available |
| Recent-change analysis | A problem appearing right after maintenance, a download, or a replacement |
| Divide by domain | Decide first whether the fault is in power, I/O, network, or logic |

#### Why Doesn't the Output Turn On? A Standard Checklist

1. Is the controller in Run mode, with no major fault?
2. Does the program logic energize the output in the online view?
3. Is any force or override active on the tag?
4. Is the output module healthy, with no channel fault or supply loss?
5. Is field power (the load supply) present at the module terminals?
6. Is voltage present at the field device terminals?
7. Is the field device (contactor, valve) mechanically and electrically functional?
8. Is the downstream process permissive satisfied (for example, a safety relay released)?

If the program shows the output ON but the module LED is off, the fault is in the module, its configuration, or the output image transfer. If the LED is ON but the load does not operate, the fault is downstream of the module.

#### Why Doesn't the Input Show Activity?

1. Does the sensor's own indicator show activation?
2. Is voltage present at the sensor and at the input terminal?
3. Does the input module LED follow the sensor?
4. Does the tag value follow the LED (if not, check for forces, configuration, address mapping)?
5. Is the signal polarity right (PNP versus NPN, normally open versus normally closed)?
6. Is the input filter time too long for the pulse?

---

### Electrical and Hardware Troubleshooting

#### Essential Measurements

| Measurement | Tool | Typical finding |
| --- | --- | --- |
| Supply voltage | Multimeter | Under-voltage, missing supply |
| Supply ripple and noise | Oscilloscope | Switching noise, brown-outs |
| Loop current | Multimeter in series, or loop calibrator | Wire break, sensor offset |
| Insulation and continuity | Insulation tester, continuity meter (power off) | Damaged cable |
| Signal waveform | Oscilloscope or logic analyzer | Contact bounce, noise coupling |
| Temperature | Thermal camera | Loose or overloaded terminal, overheated component |

#### Digital Input Behavior

A sinking or sourcing input produces a defined on-threshold. For a 24 V DC input, the logic 1 threshold is often specified near 15 V and logic 0 below roughly 5 V, but check the module datasheet. Leakage current from two-wire proximity sensors or long cables can hold an input in an undefined region. An input that reads true when the sensor is off often indicates leakage current, and a bleeder resistor can resolve it:

$$R_{bleed} \le \frac{V_{off,max}}{I_{leak,max}}$$

**Example**: If the input guarantees "off" below 5 V and the sensor leaks up to 1.5 mA, then $R_{bleed} \le 5\ \text{V} / 1.5\ \text{mA} = 3.33\ \text{k}\Omega$. The bleeder should also not exceed the sensor's allowed load current and must dissipate acceptable power:

$$P = \frac{V^2}{R}$$

Verify these values with the sensor and module datasheets before modifying hardware.

#### Grounding, Shielding, and EMI

- Use a single-point or defined shield termination scheme per the system's installation guide.
- Keep power and signal cables separated, and cross them at right angles.
- Check for ground loops when analog readings drift or contain mains-frequency ripple.
- Intermittent faults that correlate with a large motor starting or a drive running often indicate electromagnetic interference. Verify drive cable shielding and filtering.

#### Intermittent Faults

Intermittent faults are the hardest to find. Useful approaches:

- Capture data with a trace triggered on the event, including pre-trigger samples.
- Log events with timestamps and correlate them with environment variables (temperature, vibration, other equipment starting).
- Apply the wiggle test on connectors and cables during monitoring (power-off first where possible).
- Record statistical evidence in a table (time of day, shift, product type) to find patterns.

---

### Network and Fieldbus Diagnostics

#### Layered Approach

| Layer | Question | Tools |
| --- | --- | --- |
| Physical | Is the cable intact, and is the link up at the correct speed and duplex? | Cable tester, switch port LEDs, link status |
| Data link | Are there CRC errors, collisions, or dropped frames? | Switch counters, device diagnostics |
| Network | Do addresses resolve, is there a duplicate IP, is routing correct? | ping, ARP table, IP scanner |
| Transport and application | Is the protocol session established, are the cyclic connections healthy? | Controller diagnostics, protocol analyzer |

#### Frequent Industrial Network Faults

| Symptom | Typical cause |
| --- | --- |
| Device intermittently drops from the network | Damaged cable or connector, power supply issue on the device, switch port fault |
| Duplicate address | Cloned device configuration, DHCP conflict, wrong static IP |
| High jitter on cyclic communication | Network overload, broadcast storm, unmanaged switch under load |
| Device name or identity mismatch | Replacement module not assigned the expected name or address |
| Slow response | Excessive explicit messaging, oversized requested packet interval settings, loops |
| All devices fail at once | Switch power loss, loop in topology, upstream fault |

Specific protocol behavior (device naming, update rates, redundancy) varies by protocol and implementation. Examples are PROFINET device names, EtherNet/IP requested packet intervals, and EtherCAT working counters and topology information. Consult the specific protocol documentation.

#### Tools

- **Protocol analyzers (Wireshark with industrial dissectors):** Capture and decode traffic. Use a mirrored switch port or a network tap. Passive capture is preferred on production networks.
- **Switch diagnostics (SNMP, web interface, LLDP):** Port statistics, topology, and error counters.
- **Controller and device diagnostics:** Connection status and error codes from the fieldbus master.
- **Active scanning tools:** Use with caution on production networks. Aggressive scans can disrupt fragile devices.

For cyclic communication with update interval $T_{upd}$, a connection is typically declared lost after a number of missed updates. The timeout is approximately:

$$T_{timeout} = N_{miss}\,T_{upd}$$

where $N_{miss}$ is a configurable multiplier [protocol dependent]. A short $T_{upd}$ with a small multiplier makes the connection sensitive to network jitter, and a longer timeout delays fault detection.

**Example**: With $T_{upd} = 8\ \text{ms}$ and $N_{miss} = 3$, the connection fails after approximately 24 ms of missing updates.

---

### Logging, Event Recording, and Data for Analytics

#### Event Logging Design

A useful diagnostic log records:

- Timestamp from a synchronized clock
- Source (equipment, module, program unit)
- Event code and human-readable text
- Severity
- Relevant process values at the time of the event
- Sequence number for gap detection

**Example**

```pascal
TYPE ST_DiagEvent :
STRUCT
    dwSeq    : DWORD;
    dtStamp  : DT;
    iSource  : INT;
    iCode    : INT;
    iSeverity: INT;      // 1 info, 2 warning, 3 error, 4 critical
    rValue1  : REAL;
    rValue2  : REAL;
END_STRUCT
END_TYPE
```

```pascal
FUNCTION_BLOCK FB_EventLog
VAR_INPUT
    xTrig     : BOOL;
    stEvent   : ST_DiagEvent;
END_VAR
VAR
    aLog      : ARRAY[0..199] OF ST_DiagEvent;
    iHead     : INT;
    dwSeq     : DWORD;
    fbEdge    : R_TRIG;
END_VAR

fbEdge(CLK := xTrig);
IF fbEdge.Q THEN
    aLog[iHead] := stEvent;
    aLog[iHead].dwSeq := dwSeq;
    dwSeq := dwSeq + 1;
    iHead := (iHead + 1) MOD 200;
END_IF
```

A ring buffer of fixed size preserves deterministic memory use. The sequence number lets a consumer detect overwritten entries.

#### Time Synchronization

Event correlation across machines requires a common time base. Common approaches are NTP (millisecond-scale accuracy on a quiet LAN) and PTP according to IEEE 1588 (sub-microsecond with hardware support). Accuracy depends on network design and hardware. Without synchronization, the sequence of events across devices cannot be reliably reconstructed.

#### Exposing Diagnostics to Higher Layers

- **OPC UA:** Expose diagnostic status, alarm conditions (using the Alarms and Conditions model), and device health through the address space. Vendor and companion specification models (for example the OPC UA for Devices model) standardize structure [verify applicability to the target platform].
- **MQTT:** Publish diagnostic events on change, and use retained messages for the current status of a device. Include a quality indicator and timestamp in the payload.
- **Native vendor interfaces:** Controller web servers, ADS, S7 and CIP-based services provide additional diagnostic access. Secure them according to the platform guidance.

**Example**

```json
{
  "timestamp": "2026-10-04T09:41:07.350Z",
  "equipment": "Line2/Filler",
  "event": "FEEDBACK_TIMEOUT",
  "code": 1042,
  "severity": "error",
  "message": "Valve V12 open feedback not received within 3.0 s",
  "values": { "commandOpen": true, "feedbackOpen": false, "supplyPressureBar": 5.8 },
  "sequence": 100342
}
```

#### Condition Monitoring and Predictive Maintenance

Beyond fault detection, trend data supports predictive maintenance:

| Signal | Possible indicator |
| --- | --- |
| Motor current rising at constant load | Mechanical friction, bearing wear |
| Valve travel time increasing | Wear, stiction, pneumatic supply problem |
| Cycle time drifting upward | Mechanical degradation, process change |
| Increased network retries on one port | Deteriorating cable or connector |
| Vibration spectrum change | Imbalance, misalignment, bearing damage |

A simple statistical alarm uses a moving average $\mu$ and standard deviation $\sigma$ of a signal and flags points outside a band:

$$|x_k - \mu| > k_\sigma\,\sigma$$

where $k_\sigma$ is commonly chosen between 3 and 4 as a starting point [Inference: appropriate values depend on the signal distribution and acceptable false-alarm rate].

An exponentially weighted moving average (EWMA) tracks slow drift:

$$\hat{x}_k = \alpha\,x_k + (1-\alpha)\,\hat{x}_{k-1}, \qquad 0 < \alpha \le 1$$

Machine-learning approaches to anomaly detection exist, but they depend on data quality and representative training data. Simple threshold and trend rules are often the first practical step.

---

### Cybersecurity-Aware Troubleshooting

Unexpected controller behavior can have security causes. Consider these during diagnosis:

- Unexplained mode changes (Run to Stop), downloads, or program changes: review controller audit logs, engineering station logs, and network captures.
- Compare the running program with a trusted baseline using the platform's compare feature or a hash/checksum of the exported project.
- Unexpected traffic from unknown IP addresses to the controller, or large volumes of connection attempts, can indicate scanning or denial-of-service activity.
- Keep diagnostic and engineering access controlled, with role-based access, and disable unused services (web server, FTP, unauthenticated protocols).
- Follow the plant's incident response plan, and preserve evidence before restoring from backup.

These practices align with the principles of IEC 62443. Concrete features depend on platform and version.

---

### Functional Safety and Diagnostics

Safety functions are separate from standard program diagnostics:

- Safety-rated controllers and modules implement their own diagnostics, including cross-checks between redundant channels, discrepancy monitoring, and test pulses on outputs.
- Standards such as IEC 61508 and ISO 13849 define diagnostic coverage ($DC$), which is the fraction of dangerous failures detected by diagnostics:

$$DC = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

where $\lambda_{DD}$ is the rate of dangerous detected failures and $\lambda_{DU}$ the rate of dangerous undetected failures.

- Standard PLC diagnostic logic must not be used to replace or bypass a safety function.
- Safety program modifications and validation follow a controlled procedure, with re-validation after any change [follow the machine and plant safety procedures].
- A fault in a safety circuit leads to a safe state. Resetting a safety fault requires deliberate action by an authorized person after the cause is removed.

**Key Points**

- Never bypass, jumper, or force around a safety device to "get production going". Document and escalate.
- Treat a repeated safety trip as a signal that a real hazard or a failing device exists.
- Safety validation records (checksums, signatures, test reports) must be updated after safety program changes.

---

### Worked Troubleshooting Scenarios

#### Scenario 1: Conveyor Motor Does Not Start

| Step | Observation | Conclusion |
| --- | --- | --- |
| 1 | Online view shows the motor output tag TRUE | Logic wants the motor on |
| 2 | Output module LED is off | Fault between the tag and the terminal |
| 3 | Diagnostic buffer shows an output supply loss | Load supply to the module is missing |
| 4 | Measurement at the load supply terminal shows 0 V | An upstream circuit breaker has tripped |
| 5 | Breaker reset, then trips again at motor start | A real short circuit or overload exists |
| 6 | Insulation test on the motor cable shows low resistance | Damaged cable insulation |

The program was correct. Replacing the cable and finding the cause of the insulation damage resolves the fault. Resetting the breaker repeatedly would have hidden the cause.

#### Scenario 2: Sporadic Station Stops

A packaging station stops about twice per shift with an alarm "clamp feedback timeout". The clamp always works when the operator restarts.

- Event logs show the faults correlate with a large press starting on the same electrical panel, with a 20 ms to 50 ms offset.
- A trace of the clamp feedback input at 1 ms resolution shows a 3 ms dropout at the press start, shorter than the scan time in some cycles.
- A scope measurement shows the 24 V supply sagging to 17 V for 4 ms when the press starts.

Probable root cause: supply sag from shared power distribution or inadequate supply capacity. Corrective actions: dedicated or larger power supply, additional input filter time, and a short debounce in the program for non-safety signals. This case shows why program-only fixes may mask a hardware cause, and why high-resolution measurement helps.

#### Scenario 3: Scan Time Grows After a Program Change

After adding a recipe-handling module, the controller occasionally enters a watchdog fault.

| Check | Result |
| --- | --- |
| Maximum scan time before the change | 14 ms |
| Maximum scan time after | 62 ms, with the watchdog at 60 ms |
| Profiling of blocks | A string-processing function with a 200-iteration loop executes every scan |
| Fix | Execute the loop only on recipe change, and process in slices of 20 iterations per scan |

Increasing the watchdog limit would have hidden the symptom while degrading cycle determinism.

---

### Test Documentation and Acceptance

#### FAT and SAT Documents

A FAT or SAT protocol typically includes:

- Scope and references (specifications, drawings, versions of software and firmware)
- Test equipment and tool list, with calibration status where relevant
- Test cases with steps, expected results, actual results, pass or fail, signature, date
- Deviation and punch list management
- Final acceptance record and a software baseline (checksums or version identifiers)

| Test category | Example checks |
| --- | --- |
| I/O check | Each input and output verified end to end against the I/O list |
| Interlock check | Each interlock triggers and clears as specified |
| Sequence check | Each mode and each step of normal and abnormal sequences |
| Fault check | Timeouts, sensor failures, power loss, communication loss behaviors |
| Safety check | Each safety function validated according to the safety plan |
| Performance check | Cycle time, throughput, scan time, response time |
| Network check | Device presence, redundancy failover, network load |
| Backup and restore | Program and configuration restore verified on spare hardware |

I/O checkout progress can be tracked as:

$$P_{IO} = \frac{N_{verified}}{N_{total}} \times 100\%$$

#### Configuration Management

- Keep an authoritative baseline (project, firmware versions, hardware configuration, parameters) in version control or a controlled repository.
- Prefer text-based exports (PLCopen XML, TcPOU, L5X, vendor exports) for diffs and reviews, since many native project files are binary.
- Verify backups periodically by restoring them to a test controller. An untested backup is not a recovery plan.
- Record controller serial numbers, firmware versions, and license information.

---

### Automation of Tests and CI/CD for PLC Code

```mermaid
flowchart LR
    C["Commit to version control"] --> B["Build: compile project, export text"]
    B --> SA["Static analysis: naming, complexity, unused variables"]
    SA --> UT["Unit tests on soft PLC or simulator"]
    UT --> IT["Integration tests with plant model"]
    IT --> R["Report: coverage, results, artifacts"]
    R --> G{"All gates passed?"}
    G -->|"Yes"| A["Approve for FAT or release"]
    G -->|"No"| X["Reject and notify developer"]
```

| Stage | Typical content |
| --- | --- |
| Static analysis | Naming rules, unused variables, potential division by zero, uninitialized variables, cyclomatic complexity |
| Unit test | Run a test project and collect results through the framework's report output |
| Integration test | Drive the program against a plant model in simulation |
| Reporting | JUnit-style XML, dashboards, coverage summaries |
| Artifact management | Store compiled projects, library versions, and test evidence |

Support for command-line build, scripted test execution, and headless operation depends on the platform. Examples are the CODESYS ScriptEngine, TIA Portal Openness, the Logix Designer SDK, and the TwinCAT Automation Interface. Version restrictions and licensing apply [verify for the target version].

Cyclomatic complexity for a function with $E$ edges, $N$ nodes, and $P$ connected components of its control-flow graph is:

$$M = E - N + 2P$$

Values above roughly 10 per function block are a common signal to refactor [Inference: thresholds are conventions, not standards].

---

### Common Pitfalls and Best Practices

**Key Points**

- **Troubleshooting without evidence capture:** Restarting the controller or clearing alarms before reading logs destroys information.
- **Left-in forces and bypasses:** Maintain a register, display force status, and audit regularly.
- **Fixing the symptom:** Increasing a timeout or watchdog, or adding a filter, may hide a hardware or design fault.
- **Missing diagnostics in logic:** Wire-break and communication faults that only light an LED do not stop the process from acting on bad data.
- **Testing only the happy path:** Failure behavior (timeouts, loss of power, loss of communication, invalid input) causes most serious incidents.
- **No baseline:** Without recorded normal scan time, network statistics, and power measurements, the abnormal cannot be recognized.
- **Unsynchronized clocks:** Cross-device event correlation is unreliable.
- **Untested backups:** Verify restoration on spare hardware.
- **Uncontrolled online changes:** Record, review, and back-port every online change to the master project.
- **Alarm floods:** Rationalize alarms, apply first-out, suppress consequential alarms.
- **Using standard logic for safety:** Safety functions require safety-rated hardware and validated programs.

**Best practices**

- Design for diagnosability: standard fault codes, per-module diagnostics, first-out, and clear operator messages.
- Separate hardware I/O mapping from application logic to simplify testing and replacement.
- Test the failure paths, with fault injection in simulation and on the real system.
- Keep an up-to-date as-built documentation set (drawings, I/O list, network diagram, configuration baseline).
- Record baselines at commissioning (scan times, network load, supply voltages, motor currents).
- Use structured troubleshooting, one change at a time, with documented results.
- Integrate diagnostics with the maintenance management system so recurring faults trigger root cause analysis.

---

### Practice Exercises

1. **Unit tests.** Write a test harness for an alarm function block with deadband and on-delay. Define test cases using equivalence partitioning and boundary values, and identify which branches remain uncovered by your tests.
2. **Analog diagnostics.** Implement an analog input scaling block with wire-break and over-range detection. For a 0 to 27648-count module with a 4 to 20 mA signal, compute raw count values for 4 mA, 12 mA, and 20 mA, and design test points for under-range and over-range.
3. **Timeout calculation.** For a cylinder with a measured worst-case travel time of 0.6 s, a scan time of 15 ms, and a margin of 50 percent, compute $T_{allowed}$ and justify the margin.
4. **Leakage current.** A two-wire sensor leaks 2 mA in the off state. The input guarantees off below 5 V. Compute the maximum bleeder resistance and discuss the power rating check.
5. **Heartbeat design.** Implement a heartbeat supervision between two controllers and test three failure modes: partner counter frozen, partner counter reset to zero, and delayed updates caused by network jitter. Decide on the timeout.
6. **Trace analysis.** A drive oscillates at 25 Hz. Select a trace sample rate and justify it. Explain why a trace taken once per 20 ms task cycle cannot show this oscillation reliably.
7. **Troubleshooting drill.** Using the structured methodology, write a diagnosis plan for "a pump runs but no flow is measured", listing hypotheses across electrical, hydraulic, sensor, and software domains in order of test cost.
8. **Virtual commissioning.** Design three fault-injection scenarios for a conveyor sortation plant model (stuck diverter, lost photo-eye signal, delayed communication), and define expected controller responses and pass/fail criteria.
9. **CI pipeline.** Outline a pipeline for a TwinCAT or CODESYS project that runs static analysis and unit tests on each commit. State which tool-specific interfaces you would use and what must be verified for the installed version.

---

**Conclusion**

PLC testing, diagnostics, and troubleshooting form a closed loop that spans the system lifecycle. Tests built early (unit, integration, virtual commissioning, FAT) prevent defects from reaching the plant. Diagnostics built into the program and hardware convert faults into actionable, time-stamped information, and expose that information to operators and Industry 4.0 systems. A structured troubleshooting method, supported by good evidence, correct measurements, and disciplined change control, reduces downtime and prevents repeat failures. Throughout, safety functions remain separate from standard diagnostic logic, security considerations are part of diagnosis, and platform-specific behavior must be verified against the documentation for the exact software and firmware version in use.

**Related Topics**

- Virtual commissioning and digital twins for PLC programs
- Hardware-in-the-loop (HIL) simulation for controller validation
- IEC 61131-3 programming languages and structured test design
- State machine and sequencer design patterns
- ISA-18.2 and EEMUA 191 alarm management
- OPC UA Alarms and Conditions and OPC UA for Devices
- Predictive maintenance and condition monitoring with machine learning
- Model-based fault detection and diagnosis
- IEC 61508, ISO 13849, and IEC 62061 functional safety validation
- IEC 62443 industrial cybersecurity and incident response
- Industrial network analysis for PROFINET, EtherNet/IP, and EtherCAT
- CI/CD, static analysis, and version control for PLC projects
- Time synchronization with NTP and IEEE 1588 PTP for event correlation
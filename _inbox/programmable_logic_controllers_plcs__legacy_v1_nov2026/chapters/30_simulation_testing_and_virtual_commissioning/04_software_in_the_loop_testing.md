## Software in the Loop Testing


### Overview

**Software in the Loop (SiL) testing** executes the actual PLC program on a software-based runtime (a soft PLC, PLC simulator, or virtual controller) and connects it to a simulated plant or test harness instead of physical I/O. No PLC CPU, field wiring, or machine is needed. Everything runs on an engineering PC, a virtual machine, or a container.

The PLC program is the **device under test (DUT)**. A **test harness** drives its inputs, observes its outputs, and automatically decides pass or fail. The harness can be as small as a few lines of Structured Text that toggle inputs, or as large as a full plant model with automated regression pipelines.

**Key Points**

- SiL tests the **same control code** that will be deployed. Only the execution platform and the I/O source are replaced.
- SiL needs no hardware, so tests are cheap to start, easy to parallelize, and suitable for **automated regression** on every code change.
- SiL detects logic, sequencing, interlock, state-machine, arithmetic, and alarm-handling defects, but not wiring, device parameterization, real scan timing, fieldbus behavior, or real safety function performance.
- Test value depends on test design (coverage, fault injection, traceability) and on the credibility of any plant model used.
- SiL complements, and does not replace, Hardware-in-the-Loop (HiL) testing and on-site commissioning.

### Terminology and Concepts

| Term | Meaning |
| --- | --- |
| Soft PLC | A PLC runtime that executes IEC 61131-3 programs on a general-purpose OS or virtual machine, without dedicated PLC hardware |
| Simulator | A tool that re-implements the PLC instruction behavior. It may differ from the real CPU in timing, memory, and special functions |
| Emulator / virtual controller | A tool that runs the same runtime or firmware logic as the real CPU in a virtual environment. Fidelity is usually higher than that of a simulator. [Inference: vendors use "simulator" and "emulator" inconsistently] |
| I/O image (process image) | The memory area holding input values read at the start of a scan and output values written at the end of a scan |
| Scan cycle | The repeating PLC execution loop: read inputs → execute program → write outputs → housekeeping |
| Plant model | A software model of sensors, actuators, drives, mechanics, or process, which produces input values in response to PLC outputs |
| Test double (stub, mock) | A replacement for a dependency that cannot run in the test environment, for example a hardware-specific function block or a communication block |
| Test oracle | The rule that decides whether an observed behavior is correct, such as an expected value, a time window, or an invariant |
| Regression test | A previously passing test re-run after a change to detect unintended side effects |

#### The X-in-the-Loop Family

| Mode | Control side | Plant side | Typical purpose |
| --- | --- | --- | --- |
| Model-in-the-Loop (MiL) | Control logic as a model (state chart, block diagram) | Simulated | Concept and algorithm validation before coding |
| **Software-in-the-Loop (SiL)** | **Real PLC code on a soft PLC / virtual controller** | **Simulated or scripted** | **Logic verification, regression testing, early debugging** |
| Hardware-in-the-Loop (HiL) | Real PLC CPU and hardware configuration | Simulated, connected through real I/O or a fieldbus emulator | Real scan time, real communication, hardware configuration checks |
| Site / Reality testing | Real PLC | Real machine | Wiring, calibration, tuning, safety validation, acceptance |

### What SiL Can and Cannot Verify

| Aspect | Verified by SiL? | Remarks |
| --- | --- | --- |
| Sequence and state-machine logic | Yes | Primary strength |
| Interlocks and permissives | Yes | Use decision tables to cover combinations |
| Alarm and diagnostic logic | Yes | Fault injection is easy |
| Arithmetic, scaling, data handling | Yes | Boundary tests catch overflow and divide-by-zero |
| Recipe, mode, and product-change logic | Yes | Data-driven tests scale well |
| Timer and counter behavior | Mostly | Only if the time base is handled correctly |
| Absolute scan time and CPU load | No | The host PC does not represent the real CPU. [Inference: relative comparisons may still hint at code-complexity regressions] |
| Fieldbus, network, and diagnostics | Limited | Depends on whether the tool supports virtual network adapters |
| Hardware configuration and device parameters | Limited | Possible in some virtual controllers, not in generic soft PLCs |
| Wiring, addressing on real terminals | No | Requires loop checks on site |
| Technology objects (motion, PID, safety) | Partly | Support depends on tool and version |
| Safety function validation | No | Must be validated on the real safety system |
| Memory limits and retentive behavior | Limited | Real CPU limits differ |

### Architecture of a SiL Test Setup

A SiL setup has five elements:

1. **Control program under test**, built from the same source as the production project.
2. **Virtual execution environment**: soft PLC, simulator, or virtual controller, with a documented way to read and write the I/O image and variables.
3. **Plant model or stimulus generator**: behavioral blocks inside the PLC project, an external simulation tool, or a script.
4. **Test runner**: sequences stimuli, injects faults, evaluates assertions, and records results.
5. **Reporting and artifact storage**: logs, traces, coverage data, and test reports.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 450" width="800" height="450" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="450" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Software in the Loop Test Setup (svg_diagram)</text>
<rect x="12" y="42" width="776" height="396" rx="10" fill="none" stroke="#777777" stroke-width="1.2" stroke-dasharray="7 4" />
<text x="24" y="60" font-size="11" fill="#1a1a1a">Host PC / VM / container (no physical PLC, no field devices)</text>
<rect x="40" y="78" width="220" height="110" rx="6" fill="#fdf3e3" stroke="#a76a12" stroke-width="1.5" />
<text x="150" y="100" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Test Runner</text>
<text x="150" y="122" text-anchor="middle" fill="#1a1a1a">Test cases and sequences</text>
<text x="150" y="142" text-anchor="middle" fill="#1a1a1a">Assertions (pass / fail)</text>
<text x="150" y="162" text-anchor="middle" fill="#1a1a1a">Fault injection</text>
<rect x="540" y="78" width="220" height="110" rx="6" fill="#e8f4ea" stroke="#2f6b3a" stroke-width="1.5" />
<text x="650" y="100" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Plant Model / Stimuli</text>
<text x="650" y="122" text-anchor="middle" fill="#1a1a1a">Sensors and actuators</text>
<text x="650" y="142" text-anchor="middle" fill="#1a1a1a">Process or kinematics</text>
<text x="650" y="162" text-anchor="middle" fill="#1a1a1a">Faults (stuck, dead, drift)</text>
<line x1="260" y1="133" x2="538" y2="133" stroke="#37506b" stroke-width="1.5" marker-end="url(#sil_arr)" />
<text x="399" y="126" text-anchor="middle" font-size="11" fill="#1a1a1a">configure scenario / faults</text>
<rect x="100" y="236" width="600" height="52" rx="6" fill="#f3eefa" stroke="#5a3d82" stroke-width="1.5" />
<text x="400" y="257" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Coupling Layer</text>
<text x="400" y="277" text-anchor="middle" fill="#1a1a1a">Simulator API | OPC UA | Shared memory | Virtual network adapter</text>
<line x1="650" y1="188" x2="650" y2="236" stroke="#37506b" stroke-width="1.5" marker-start="url(#sil_arr)" marker-end="url(#sil_arr)" />
<text x="660" y="216" font-size="11" fill="#1a1a1a">sensors / commands</text>
<line x1="150" y1="188" x2="150" y2="236" stroke="#37506b" stroke-width="1.5" marker-start="url(#sil_arr)" marker-end="url(#sil_arr)" />
<text x="160" y="216" font-size="11" fill="#1a1a1a">stimulate / observe</text>
<rect x="230" y="330" width="340" height="86" rx="6" fill="#fdecec" stroke="#a33a3a" stroke-width="1.5" />
<text x="400" y="354" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Soft PLC / Virtual Controller</text>
<text x="400" y="376" text-anchor="middle" fill="#1a1a1a">PLC program under test (production code)</text>
<text x="400" y="396" text-anchor="middle" fill="#1a1a1a">I/O image, scan cycle, retentive memory</text>
<line x1="400" y1="288" x2="400" y2="330" stroke="#37506b" stroke-width="1.5" marker-start="url(#sil_arr)" marker-end="url(#sil_arr)" />
<text x="410" y="314" font-size="11" fill="#1a1a1a">I/O image exchange</text>
<rect x="40" y="340" width="150" height="66" rx="6" fill="#eef3f8" stroke="#37506b" stroke-width="1.5" />
<text x="115" y="364" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Reports</text>
<text x="115" y="384" text-anchor="middle" fill="#1a1a1a">JUnit XML, traces, coverage</text>
<line x1="40" y1="200" x2="26" y2="200" stroke="#37506b" stroke-width="1" />
<line x1="26" y1="200" x2="26" y2="373" stroke="#37506b" stroke-width="1" />
<line x1="26" y1="373" x2="38" y2="373" stroke="#37506b" stroke-width="1.5" marker-end="url(#sil_arr)" />
<text x="600" y="372" font-size="11" fill="#1a1a1a">Same code is later deployed to the real CPU</text>
<line x1="570" y1="388" x2="760" y2="388" stroke="#555555" stroke-width="1.2" stroke-dasharray="4 3" marker-end="url(#sil_arr)" />
</svg>

### Execution Environments

| Vendor / ecosystem | Typical SiL target | Notes (verify against current documentation) |
| --- | --- | --- |
| Siemens | S7-PLCSIM (integrated simulation in the engineering tool), S7-PLCSIM Advanced (virtual controllers with an external API and virtual network adapter) | Advanced version is designed for coupling to external simulators and automation scripts. Feature support differs by CPU family and version |
| Rockwell Automation | Studio 5000 Logix Emulate, FactoryTalk Logix Echo | Emulation of Logix controllers on a PC, usable with simulation and visualization tools |
| Beckhoff | TwinCAT 3 runtime on a PC (engineering and runtime on the same machine) | PC-based control makes the runtime itself a natural SiL target. ADS provides variable access. TcUnit is an open-source unit-test framework |
| CODESYS-based platforms | Built-in simulation mode, CODESYS Control Win SL, Virtual Control SL, Control for Linux SL | CODESYS Test Manager and static analysis add-ons exist. Many OEM-branded controllers use this runtime |
| B&R | Automation Studio with the Automation Runtime simulation (ArSim) | Simulated target within the engineering environment |
| Schneider Electric | Simulators in EcoStruxure Control Expert and Machine Expert | Capabilities depend on the target controller |
| Omron / Mitsubishi | Simulation functions in Sysmac Studio / GX Works | Typically support logic simulation with variable monitoring |
| Open source | OpenPLC runtime | Useful for learning and for portable IEC 61131-3 logic tests |

**Selection criteria**

- Does the tool execute the **same compiled program** as the target, or an interpreted copy?
- Can an external program read and write variables or the I/O image (API, OPC UA, ADS, shared memory)?
- Can execution be **stepped** (a defined number of scans) or **time-scaled**?
- Does the tool support the used technology objects, communication blocks, and safety programs?
- Can instances be started, downloaded, and stopped headlessly (needed for CI)?
- Licensing: can several virtual instances run in parallel on build agents?

### Coupling, Timing, and Determinism

#### Execution Modes

| Mode | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Free-running (wall-clock) | PLC scans at its own pace. The harness reads and writes asynchronously | Simple, works with almost any tool | Non-deterministic ordering and jitter, tests need tolerances |
| Cycle-stepped (lock-step) | The harness commands $N$ scans and waits for completion | Deterministic and repeatable, exact scan-level assertions | Requires API support for stepping |
| Time-scaled | Simulated time runs faster or slower than wall-clock time | Shortens long tests such as fill times and warm-up | PLC timers and the plant model must share the same scaled clock. Support is tool-dependent |

#### Scan-Limited Observability

A PLC samples inputs once per scan, so a signal pulse is seen only if it lasts long enough. Including coupling latency $T_{comm}$ and a safety factor $k$ (commonly 2 or more, [Inference: choose per risk tolerance]), the minimum pulse width in the test is

$$t_{pulse} \ge k\,\big(T_{scan} + T_{comm}\big)$$

Pulses generated by a harness that are shorter than this may be missed, which produces false failures that are hard to diagnose.

#### Response-Time Bound

A change in an input becomes visible to the program at the next input-image update, and the resulting output is written at the end of that scan. In the worst case the input change occurs just after the image is latched, which gives approximately

$$t_{resp,max} \approx 2\,T_{scan} + T_{comm}$$

Assertions on response time in SiL should use windows derived from this bound, because absolute values on the host PC do not match the real controller.

#### Execution Speed-Up

If one simulated scan of duration $T_{scan}$ is executed in wall-clock time $T_{exec}$ (possible when the host computes faster than real time), the speed-up is

$$S = \frac{T_{scan}}{T_{exec}}$$

Total suite duration for tests with simulated durations $D_i$ is

$$T_{suite} = \frac{1}{S}\sum_{i=1}^{n} D_i$$

For example, 200 tests with an average simulated duration of 30 s take 6000 s at $S = 1$ and 300 s at $S = 20$. Achievable $S$ depends on the tool, program size, and host load. [Unverified: no universal figure applies].

```mermaid
sequenceDiagram
    participant TR as Test runner
    participant CP as Coupling layer
    participant PL as Soft PLC
    participant PM as Plant model
    TR->>CP: Apply stimulus and fault settings
    loop Each stepped scan
        CP->>PL: Write inputs to I/O image
        PL->>PL: Execute one scan (program, timers)
        PL->>CP: Read outputs from I/O image
        CP->>PM: Actuator commands
        PM->>PM: Integrate model by one step
        PM->>CP: Updated sensor values
    end
    TR->>CP: Read outputs and internal variables
    TR->>TR: Evaluate assertions, record verdict
```

#### Timer Handling

Timers (`TON`, `TOF`, `TP`) depend on the runtime clock. In SiL there are three strategies:

1. **Real time**: wait for the real duration. This is accurate but slow.
2. **Scan-count waits**: for logic-only checks, wait a fixed number of scans.
3. **Scaled or virtual time**: speed up the clock for the PLC and the model together.

Mixing a scaled PLC clock with a wall-clock plant model produces wrong timing relationships.

### Designing PLC Code for Testability

Testability is a design property. Code that is easy to test in SiL is also easier to maintain.

| Practice | Benefit |
| --- | --- |
| Separate **I/O mapping** (device layer) from **logic** | Logic can be driven by test variables without touching hardware addresses |
| Wrap each device in a **function block** (valve, motor, cylinder) with a defined interface | Standardized, unit-testable behavior |
| Avoid direct hardware addressing inside logic blocks | Blocks can be instantiated in a test program |
| Minimize **global variables** and hidden state | Tests become isolated and repeatable |
| Isolate vendor-specific calls (communication, technology objects) behind **wrapper blocks** | A stub can replace the wrapper in SiL |
| Provide **explicit reset and initialization** inputs | Tests can reach a known state without a full restart |
| Keep **state machines** explicit (enumerated state, single transition point) | Enables state and transition coverage |
| Expose **diagnostic outputs** (state number, fault code) | Assertions can target internal state precisely |
| Keep simulation artifacts in **separate programs, tasks, or libraries** | They can be excluded from the production build |

Where the language dialect supports interfaces (IEC 61131-3 third edition, available in some environments), a device block can implement an interface so that a real and a simulated implementation are swapped without changing the logic. [Inference: support and syntax vary by vendor.]

### Test Levels

| Level | Scope | Typical DUT | Plant needed? |
| --- | --- | --- | --- |
| Unit | One function or function block | Debounce block, motor starter, scaling function | No, stimuli are direct |
| Component / integration | Several blocks and one state machine | A station sequence with its device blocks | Simple behavioral model |
| System | The whole PLC program and HMI interface | Complete machine or unit controller | Yes, behavioral or process model |
| Acceptance (virtual) | Requirements-level scenarios | Production-scenario scripts, alarm tests | Yes, validated model |

A practical distribution has many fast unit tests, fewer integration tests, and a limited set of expensive system tests.

### Test Design Techniques

| Technique | Description | PLC example |
| --- | --- | --- |
| Equivalence partitioning | One test per input class | Analog value in range, below range, above range |
| Boundary value analysis | Test at and around limits | Level exactly at, just below, and just above a threshold. Timer expiry at $PT$ minus and plus one scan |
| Decision table testing | All combinations of conditions | Start permissive: guard closed × e-stop healthy × mode auto × no fault |
| State-transition testing | Cover states and transitions | Every state and every valid transition of a sequence, plus invalid events in each state |
| Fault injection | Force failures | Sensor stuck, feedback missing, valve stuck, drive fault, communication timeout |
| Sequence and ordering tests | Simultaneous or reversed events | Start and stop in the same scan, two commands from different modes |
| Initialization tests | Start-up and restart | Cold start, warm start, retained data, power-up in each machine state |
| Data-limit tests | Overflow, wrap-around, invalid values | Counter at maximum, division by zero guard, `REAL` NaN or infinity handling, array bounds |
| Mutation testing | Alter the code slightly and check whether tests fail | Change `>=` to `>`, invert a contact, delete an interlock term |
| Property or invariant testing | Rules that must always hold | "Fill valve and drain valve are never open together" checked throughout a randomized scenario |

### Coverage and Test Adequacy

| Metric | Definition |
| --- | --- |
| Statement coverage | Fraction of executable statements executed |
| Branch (decision) coverage | Fraction of decision outcomes (true and false) taken |
| Condition coverage | Each Boolean sub-condition has evaluated to both true and false |
| MC/DC | Each condition is shown to independently affect the decision outcome |
| State / transition coverage | Fraction of states and transitions exercised |
| Requirement coverage | Fraction of requirements with at least one linked, passing test |

Statement coverage is

$$C_{stmt} = \frac{N_{executed}}{N_{total}} \times 100\%$$

Requirement coverage is

$$C_{req} = \frac{N_{req,tested}}{N_{req,total}} \times 100\%$$

For a decision with $n$ independent Boolean conditions, MC/DC needs at least $n+1$ test cases, while exhaustive testing needs $2^n$. For an interlock with 8 conditions, that is 9 cases versus 256.

The mutation score estimates test-suite strength:

$$MS = \frac{N_{killed}}{N_{total} - N_{equivalent}} \times 100\%$$

where $N_{killed}$ is the number of mutants detected by a failing test and $N_{equivalent}$ is the number of mutants that do not change behavior.

High coverage shows that code was executed, not that assertions were meaningful. Coverage tooling availability in PLC environments is vendor-dependent. [Inference: many projects rely on state, requirement, and manual branch tracking instead of automated code coverage.]

### Test Workflow

```mermaid
flowchart TD
    A["Derive test cases from requirements and risks"] --> B["Prepare DUT: build from source control"]
    B --> C["Start virtual controller and download program"]
    C --> D["Bring to known initial state"]
    D --> E["Apply stimuli and fault injections"]
    E --> F["Observe outputs, states, alarms"]
    F --> G{"Assertions satisfied?"}
    G -- "Yes" --> H["Record Pass"]
    G -- "No" --> I["Record Fail with trace data"]
    H --> J{"More test cases?"}
    I --> J
    J -- "Yes" --> D
    J -- "No" --> K["Generate report and coverage summary"]
    K --> L{"All required tests passed?"}
    L -- "No" --> M["Analyze defect: PLC logic, test, or model"]
    M --> B
    L -- "Yes" --> N["Tag baseline and release for HiL or site testing"]
```

### Example 1: Unit and Sequence Test of a Motor Starter in Structured Text

This example places the test harness inside the PLC project. It needs no external tools, only a soft PLC or simulator. Syntax details (such as string handling and timer types) can vary slightly between vendors.

**Specification of the DUT**

- Start latches the contactor on.
- Stop dominates Start.
- A healthy e-stop and a healthy overload relay are both required. Losing either causes a latched fault, and the contactor drops.
- If the run feedback does not arrive within 2 s of the contactor command, a latched fault with code 3 is raised.
- A fault is cleared only by a rising edge on Reset while all protective signals are healthy. Clearing does not restart the motor.

#### Device Under Test

```pascal
FUNCTION_BLOCK FB_MotorControl
VAR_INPUT
    xStart      : BOOL;   // Momentary start command
    xStop       : BOOL;   // Momentary stop command (TRUE = stop requested)
    xEStopOK    : BOOL;   // TRUE = e-stop circuit healthy
    xOverloadOK : BOOL;   // TRUE = overload relay healthy
    xRunFb      : BOOL;   // Contactor auxiliary feedback
    xReset      : BOOL;   // Fault reset
END_VAR
VAR_OUTPUT
    xContactor  : BOOL;
    xFault      : BOOL;
    iFaultCode  : INT;    // 0 none, 1 e-stop, 2 overload, 3 feedback timeout
END_VAR
VAR
    tonFb   : TON;
    rtReset : R_TRIG;
END_VAR

rtReset(CLK := xReset);
tonFb(IN := xContactor AND NOT xRunFb, PT := T#2S);

IF NOT xFault THEN
    IF NOT xEStopOK THEN
        xFault := TRUE;  iFaultCode := 1;
    ELSIF NOT xOverloadOK THEN
        xFault := TRUE;  iFaultCode := 2;
    ELSIF tonFb.Q THEN
        xFault := TRUE;  iFaultCode := 3;
    END_IF;
ELSIF rtReset.Q AND xEStopOK AND xOverloadOK THEN
    xFault := FALSE;  iFaultCode := 0;
END_IF;

IF xFault OR xStop THEN
    xContactor := FALSE;
ELSIF xStart THEN
    xContactor := TRUE;
END_IF;
```

#### Assertion Recorder

```pascal
FUNCTION_BLOCK FB_Recorder
VAR_INPUT
    xCondition : BOOL;           // Expected condition (TRUE = pass)
    sId        : STRING(20);     // Test case identifier
END_VAR
VAR_OUTPUT
    iPass      : INT;
    iFail      : INT;
    sFirstFail : STRING(20);
END_VAR

IF xCondition THEN
    iPass := iPass + 1;
ELSE
    IF iFail = 0 THEN
        sFirstFail := sId;
    END_IF;
    iFail := iFail + 1;
END_IF;
```

Each call of `FB_Recorder` records one assertion.

#### Test Program (Scan-Synchronized Sequencer)

```pascal
PROGRAM PRG_Test_MotorControl
VAR
    fbDut   : FB_MotorControl;
    fbRec   : FB_Recorder;
    tonWait : TON;
    iStep   : INT := 0;
    xDone   : BOOL;

    // Stimulus variables (drive the DUT inputs)
    xStart      : BOOL;
    xStop       : BOOL;
    xReset      : BOOL;
    xEStopOK    : BOOL := TRUE;
    xOverloadOK : BOOL := TRUE;
    xRunFb      : BOOL;
END_VAR

// 1) Execute the DUT with the stimuli set during the previous scan
fbDut(xStart := xStart, xStop := xStop, xEStopOK := xEStopOK,
      xOverloadOK := xOverloadOK, xRunFb := xRunFb, xReset := xReset);

// 2) Test sequencer: one step per scan, so every effect is checked exactly one scan after its cause
CASE iStep OF
    0:  // Allow one scan for initialization
        iStep := 1;

    1:  // TC-01 Idle state
        fbRec(xCondition := NOT fbDut.xContactor AND NOT fbDut.xFault, sId := 'TC-01');
        xStart := TRUE;
        iStep := 2;

    2:  // TC-02 Start energizes the contactor
        fbRec(xCondition := fbDut.xContactor, sId := 'TC-02a');
        xStart := FALSE;
        xRunFb := TRUE;
        iStep := 3;

    3:  // TC-02 Contactor stays latched after Start is released
        fbRec(xCondition := fbDut.xContactor, sId := 'TC-02b');
        xStop := TRUE;
        iStep := 4;

    4:  // TC-03 Stop drops the contactor
        fbRec(xCondition := NOT fbDut.xContactor, sId := 'TC-03');
        xStop := FALSE;
        xRunFb := FALSE;
        xStart := TRUE;
        iStep := 5;

    5:  // TC-04 Prepare: motor running, then trip the e-stop
        fbRec(xCondition := fbDut.xContactor, sId := 'TC-04a');
        xStart := FALSE;
        xRunFb := TRUE;
        xEStopOK := FALSE;
        iStep := 6;

    6:  // TC-04 E-stop causes fault code 1 and drops the contactor
        fbRec(xCondition := NOT fbDut.xContactor AND fbDut.xFault AND (fbDut.iFaultCode = 1), sId := 'TC-04b');
        xEStopOK := TRUE;
        iStep := 7;

    7:  // TC-05 Fault stays latched without Reset
        fbRec(xCondition := fbDut.xFault AND NOT fbDut.xContactor, sId := 'TC-05a');
        xReset := TRUE;
        iStep := 8;

    8:  // TC-05 Reset clears the fault and does not restart the motor
        fbRec(xCondition := NOT fbDut.xFault AND (fbDut.iFaultCode = 0) AND NOT fbDut.xContactor, sId := 'TC-05b');
        xReset := FALSE;
        xRunFb := FALSE;
        xStart := TRUE;
        xStop := TRUE;      // Start and Stop in the same scan
        iStep := 9;

    9:  // TC-06 Stop dominates Start
        fbRec(xCondition := NOT fbDut.xContactor, sId := 'TC-06');
        xStop := FALSE;
        xStart := TRUE;     // Valid start, but feedback will never arrive
        iStep := 10;

    10: // Prepare TC-07
        xStart := FALSE;
        tonWait(IN := FALSE, PT := T#2S200MS);
        iStep := 11;

    11: // TC-07 Missing feedback raises fault code 3 after 2 s
        tonWait(IN := TRUE, PT := T#2S200MS);
        IF tonWait.Q THEN
            fbRec(xCondition := fbDut.xFault AND (fbDut.iFaultCode = 3) AND NOT fbDut.xContactor, sId := 'TC-07');
            tonWait(IN := FALSE, PT := T#2S200MS);
            iStep := 12;
        END_IF;

    12: // Finished
        xDone := TRUE;
END_CASE;
```

**Notes**

- The DUT is called before the sequencer each scan. A stimulus set in step $n$ is therefore processed by the DUT in scan $n+1$ and checked in step $n+1$. This makes each cause-and-effect relationship explicit and deterministic.
- The timeout test uses a real or scaled-time timer of 2.2 s against the 2 s supervision time of the DUT. The margin accounts for the one-scan delay in starting the test timer.
- `FB_MotorControl` is the production block. `FB_Recorder` and `PRG_Test_MotorControl` are test artifacts and must be excluded from the production download.

**Output**

Expected results after the test program reaches `xDone = TRUE` (illustrative; exact scan counts depend on the task cycle):

| Test case | Assertion | Verdict |
| --- | --- | --- |
| TC-01 | Idle: contactor off, no fault | Pass |
| TC-02a, TC-02b | Start energizes and latches the contactor | Pass |
| TC-03 | Stop drops the contactor | Pass |
| TC-04a, TC-04b | E-stop trip gives fault code 1 and drops the contactor | Pass |
| TC-05a, TC-05b | Fault latches until reset, and reset does not restart | Pass |
| TC-06 | Stop dominates Start | Pass |
| TC-07 | Missing feedback gives fault code 3 after about 2 s | Pass |

The recorder shows `iPass = 10` and `iFail = 0`.

### Example 2: External Test Harness with a Plant Model (Python and OPC UA)

This example tests a tank-filling program using a Python plant model and `pytest`. The soft PLC exposes its I/O variables through an OPC UA server. Node identifiers, namespaces, and write permissions depend on the runtime configuration and must be adapted. The harness is free-running, so tests use tolerances.

**Specification of the DUT (summary)**

- A pulse on `start_fill` opens `valve_in` if the tank is not full.
- `valve_in` closes within 0.5 s after `level_high` becomes TRUE.
- `level_hh` (independent high-high sensor) closes `valve_in` and latches `alarm_hh` within 0.5 s, even if `level_high` never switches.

```python
"""test_tank_sil.py - SiL tests for a tank-filling PLC program (free-running coupling)."""
import time
import pytest
from asyncua import ua
from asyncua.sync import Client

URL = "opc.tcp://127.0.0.1:4840"        # Virtual controller endpoint (example)
NODES = {                                # NodeIds are examples; adapt to the runtime
    "start_fill": 'ns=2;s=Test.StartFill',
    "reset_cmd":  'ns=2;s=Test.Reset',
    "level_high": 'ns=2;s=Sim.LevelHigh',
    "level_hh":   'ns=2;s=Sim.LevelHH',
    "valve_in":   'ns=2;s=Cmd.ValveIn',
    "alarm_hh":   'ns=2;s=Alm.HighHigh',
}


class OpcUaSoftPlc:
    """Thin adapter. Replace with a vendor API adapter if stepping or time scaling is needed."""

    def __init__(self, url, nodes):
        self._client = Client(url)
        self._cfg = nodes
        self._nodes = {}

    def __enter__(self):
        self._client.connect()
        self._nodes = {k: self._client.get_node(v) for k, v in self._cfg.items()}
        return self

    def __exit__(self, *exc):
        self._client.disconnect()

    def read(self, name):
        return self._nodes[name].read_value()

    def write_bool(self, name, value):
        self._nodes[name].write_value(ua.Variant(bool(value), ua.VariantType.Boolean))

    def pulse(self, name, width_s=0.3):
        """Pulse must exceed (scan time + communication latency) by a safety factor."""
        self.write_bool(name, True)
        time.sleep(width_s)
        self.write_bool(name, False)


class TankPlant:
    """Behavioral plant model: level in percent, first-order integrator, injectable sensor fault."""
    FILL_RATE = 5.0      # %/s with the inlet valve open
    DRAIN_RATE = 2.0     # %/s with the drain open (unused in these tests)

    def __init__(self, level=10.0):
        self.level = level
        self.high_sensor_dead = False

    def step(self, valve_in, valve_drain, dt):
        self.level += dt * (self.FILL_RATE * valve_in - self.DRAIN_RATE * valve_drain)
        self.level = min(100.0, max(0.0, self.level))

    def sensor_high(self):
        return (self.level >= 80.0) and not self.high_sensor_dead

    def sensor_hh(self):
        return self.level >= 95.0


def advance(plc, plant, seconds, dt=0.02, until=None):
    """Co-simulate plant and PLC in wall-clock time. Returns the simulated seconds elapsed."""
    t = 0.0
    next_tick = time.monotonic()
    while t < seconds:
        plant.step(bool(plc.read("valve_in")), False, dt)
        plc.write_bool("level_high", plant.sensor_high())
        plc.write_bool("level_hh", plant.sensor_hh())
        t += dt
        if until is not None and until():
            return t
        next_tick += dt
        time.sleep(max(0.0, next_tick - time.monotonic()))
    return t


@pytest.fixture(scope="session")
def plc():
    with OpcUaSoftPlc(URL, NODES) as p:
        yield p


@pytest.fixture
def plant(plc):
    plc.pulse("reset_cmd")               # Use the program's normal reset input to reach a known state
    model = TankPlant(level=10.0)
    advance(plc, model, seconds=0.5)     # Let sensor values propagate
    return model


def test_fill_stops_at_high_level(plc, plant):
    plc.pulse("start_fill")
    advance(plc, plant, seconds=30, until=lambda: plant.level >= 80.0)
    assert plant.level >= 80.0, "Tank never reached the high level"
    advance(plc, plant, seconds=0.5)
    assert plc.read("valve_in") is False
    assert plant.level < 83.0            # Overshoot bounded by 0.5 s x 5 %/s plus tolerance


def test_high_high_backup_when_high_sensor_dead(plc, plant):
    plant.high_sensor_dead = True        # Fault injection: normal high sensor never switches
    plc.pulse("start_fill")
    advance(plc, plant, seconds=30, until=lambda: plant.level >= 95.0)
    advance(plc, plant, seconds=0.5)
    assert plc.read("valve_in") is False
    assert plc.read("alarm_hh") is True
    assert plant.level < 98.0
```

**Notes**

- The pulse width (0.3 s) and the co-simulation step (20 ms) must be larger than the PLC scan time plus communication latency. Otherwise inputs can be missed.
- The coupling is wall-clock and unsynchronized. Pass or fail limits therefore include tolerances. For exact scan-level assertions, use a vendor API that supports stepped execution.
- The reset input is part of the normal program interface. Avoid test-only back doors in the production logic.

### Example 3: Continuous Integration Pipeline

A SiL suite is most valuable when it runs automatically for every change. The pipeline below is a generic skeleton. The helper scripts are placeholders for vendor-specific command-line tools or APIs for headless build, download, and runtime control.

```yaml
name: plc-sil-tests
on:
  pull_request:
    paths: ["plc/**", "tests/**"]

jobs:
  sil:
    runs-on: [self-hosted, windows, plc-sil]   # Runner with licensed engineering tools installed
    timeout-minutes: 60
    steps:
      - uses: actions/checkout@v4

      - name: Static analysis and naming checks
        run: powershell -File ci/run_static_analysis.ps1

      - name: Build PLC project headlessly
        run: powershell -File ci/build_plc.ps1 -Project plc/Machine -Out build/

      - name: Start virtual controller and download
        # The script must refuse to continue if the target is not a loopback or virtual address
        run: powershell -File ci/start_virtual_plc.ps1 -Image build/Machine -Target 127.0.0.1

      - name: Run SiL tests
        run: python -m pytest tests/sil --junitxml=reports/sil.xml

      - name: Stop virtual controller
        if: always()
        run: powershell -File ci/stop_virtual_plc.ps1

      - name: Archive results
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: sil-reports
          path: reports/
```

Pipeline design points:

- Run **fast unit tests** on every commit and the **longer system tests** nightly or before merge.
- Fail the build on any failed test, and treat flaky tests as defects to fix.
- Store build output, test report, and tool versions together so that results are reproducible.

### Fault Injection

Every device model and stub should support controlled faults.

| Fault class | Examples | What it verifies |
| --- | --- | --- |
| Sensor | Stuck TRUE, stuck FALSE, delayed, flickering, drifting analog | Plausibility checks, debounce, supervision timers |
| Actuator | Valve does not move, cylinder slow, motor feedback missing | Timeout detection and safe reaction |
| Drive / device | Fault bit set, warning, communication loss | Alarm handling and recovery |
| Communication | Heartbeat lost, stale data, invalid quality | Fallback and degraded modes |
| Operator | Simultaneous commands, mode change mid-sequence, invalid recipe | Robustness of the state machine |
| Power / medium | Air or power loss during motion | Fail-safe positions and restart logic |

Assess each fault for three outcomes: it is **detected** (alarm or fault state), it is **contained** (no hazardous output), and it is **recoverable** (defined reset path).

### Managing the Test Environment

| Topic | Guidance |
| --- | --- |
| Known initial state | Define a reset method (program reset input, warm restart, or fresh download) and use it before every test |
| Test isolation | A test must not depend on the leftover state of another test. Randomizing test order is a good check |
| Version control | Store PLC source, model, mapping, scripts, and expected results in the same repository or in linked tagged repositories |
| Reproducible tooling | Pin tool versions and capture them in build logs. Virtual machine or container images simplify this where licensing allows |
| Parallel execution | Use separate virtual controller instances with unique network ports or addresses |
| Target safety | Make scripts verify that the download target is virtual. Downloading test code to a real PLC on a running plant can be dangerous |
| Network isolation | Keep test networks separate from production networks |
| Data and secrets | Test projects may contain full machine logic. Handle them according to the organization's security policy (for example, the IEC 62443 series) |

### Traceability and Reporting

A useful SiL report contains:

- Test ID, linked requirement ID, and linked risk or hazard where relevant
- Preconditions, stimuli, expected results, and actual results
- Verdict (pass, fail, blocked) and the time and version of the test run
- Trace data around failures (signal recordings of inputs, outputs, and state)
- Coverage summary (requirements, states, transitions, code where supported)
- Known limitations of the SiL environment (unsupported blocks, stubs used)

Standard formats such as JUnit XML allow results to be viewed in common CI tools and test-management systems.

### Standards and Regulatory Context

| Standard / guideline | Relevance to SiL testing |
| --- | --- |
| IEC 61131-3 | PLC programming languages used for both code under test and in-PLC test code |
| IEC 61131-10 (PLCopen XML) | Exchange format that supports tool-independent processing of PLC projects |
| IEC 62541 (OPC UA) | Common method to couple external test tools and models to a virtual controller |
| ISO/IEC/IEEE 29119 | General software testing concepts, processes, and documentation |
| IEC 61508-3 | Software requirements for functional safety, including testing and verification expectations |
| IEC 61511 | Safety instrumented systems in the process industry |
| ISO 13849-1 / IEC 62061 | Machinery safety control systems, including software-related requirements |
| GAMP 5 and related guidance | Validation of automated systems in regulated industries such as pharmaceuticals |
| IEC 62443 series | Industrial cybersecurity relevant to test infrastructure |

SiL results can contribute to verification evidence, but acceptance of tool-based testing as formal evidence depends on the applicable standard, the safety integrity level, tool qualification rules, and the assessor. [Inference: confirm with the project's safety assessor before relying on SiL results for compliance claims.] Standard editions change, so check current versions.

### Best Practices

- **Test the production code**, not a modified copy. Keep test code in separate, removable units.
- **Automate early.** Manual-only virtual testing rarely survives schedule pressure.
- **Prefer deterministic stepping** wherever the tool supports it, and use tolerances where it does not.
- **Check one thing per assertion** and give each test a clear requirement link.
- **Start with unit tests** of reusable blocks, then add integration and system tests.
- **Include negative and fault tests** in the same suite as the normal cases.
- **Use the lowest plant fidelity** that makes the test meaningful.
- **Validate any plant model** against known behavior before trusting system-level verdicts.
- **Track coverage and mutation results** to find weak tests.
- **Document the SiL boundary**: list what was stubbed or not covered, so HiL and site tests can target it.
- **Review test code** like production code, because wrong expected values produce false confidence.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Test pulses shorter than a scan | Missed inputs and false failures | Use $t_{pulse} \ge k\,(T_{scan} + T_{comm})$ |
| Mixed time bases (scaled PLC, wall-clock model) | Wrong timing relationships | Use one shared clock or step-lock execution |
| Testing a modified program | Production code is not what was verified | Build both test and production from the same source, with simulation units excluded by configuration |
| Simulation code downloaded to a real PLC | Unsafe or unexpected behavior in production | Separate artifacts, project comparison before download, target checks in scripts |
| Idealized sensors | Logic passes in SiL but fails with real debounce, noise, or delay | Add delays, hysteresis, and noise where logic depends on them |
| Order-dependent tests | Intermittent failures in CI | Reset to a known state before each test and randomize order periodically |
| Assertions that are too loose | Defects slip through | Check specific values, states, and time windows, and use mutation testing |
| Assertions that copy the code's logic | Same mistake in code and test | Derive expected results from requirements, not from the code |
| Unsupported blocks silently skipped | Hidden coverage gap | List unsupported functions and stub them explicitly, with a note in the report |
| Relying on the host's scan time | Misleading performance conclusions | Measure scan time on the real CPU in HiL or on site |
| Ignoring retentive and start-up behavior | Failures after power cycle or download | Add cold-start and warm-start test cases |

### From SiL to HiL and Site Testing

SiL results define what remains to be verified later.

| Verified in SiL | Carried forward to HiL | Carried forward to site |
| --- | --- | --- |
| Logic, sequences, interlocks | Real scan time and task configuration | Wiring and loop checks |
| Alarm and fault handling | Fieldbus and diagnostic behavior | Device parameters and calibration |
| Recipes and mode logic | Hardware configuration and I/O mapping | Safety function validation |
| Regression baseline | Special functions not supported by the virtual controller | Control loop tuning and performance runs |

The same test scripts can often be reused in HiL by replacing the adapter (virtual API → real I/O or fieldbus emulator), which preserves the investment in test cases.

**Conclusion**

Software in the Loop testing runs the real PLC program on a virtual controller against scripted stimuli or a plant model, which makes logic verification fast, repeatable, and automatable. Its strongest contribution is the early and continuous detection of logic, sequencing, interlock, and fault-handling defects through regression suites tied to requirements. The practical keys to success are designing testable PLC code, choosing a coupling mode that gives the required determinism, applying systematic test design (boundaries, state transitions, decision tables, fault injection), measuring test adequacy, and being explicit about what SiL cannot show: real timing, hardware configuration, wiring, and safety validation. Results from SiL define the baseline that HiL and site commissioning then extend.

**Related Topics**

- Hardware in the Loop testing and fieldbus emulation
- Digital twins and plant model fidelity levels
- Virtual commissioning workflows and delta commissioning
- PLC simulators and virtual controllers: configuration and API usage
- Unit testing frameworks for IEC 61131-3 (TcUnit, CODESYS Test Manager, vendor test suites)
- OPC UA information modeling for test coupling
- Static code analysis and coding standards for PLC projects
- Formal verification and model checking of PLC programs (for example, CERN PLCverif)
- Mutation testing and test-suite quality metrics
- CI/CD pipelines and version control for automation projects
- Test data management, traceability, and validation documentation
- Safety program testing and functional safety verification
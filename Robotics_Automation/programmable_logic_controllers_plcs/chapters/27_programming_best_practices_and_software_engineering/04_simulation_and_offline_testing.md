## Simulation and Offline Testing


**Simulation** in PLC engineering means executing control logic against a software model instead of real machinery, so behavior can be observed without energizing equipment. **Offline testing** means verifying logic without a connection to the production controller or plant, using a PLC emulator, a soft PLC runtime, or a vendor simulator on an engineering workstation. Together they allow defects to be found and fixed before commissioning, when the cost of correction is lowest and the risk to people and equipment is zero.

Simulation and offline testing address a problem specific to industrial control: the code's correctness depends on a physical process (motors that take time to start, tanks that fill, sensors that fail) that is normally unavailable until late in the project. Simulation supplies a substitute for that process.

> Simulator capabilities, fidelity, licensing, and supported instructions differ between vendors and versions. Verify platform-specific details against current vendor documentation.

---

### Objectives

- **Early defect detection:** Find logic, sequencing, and interlock errors before site work.
- **Safe failure testing:** Exercise fault conditions (sensor failure, valve stuck, communication loss) that would be dangerous or destructive to provoke on real equipment.
- **Parallel engineering:** Let software be developed and tested while hardware is still being built or shipped.
- **Regression assurance:** Re-run a fixed set of tests after every change to confirm nothing else broke.
- **Reduced commissioning time:** Arrive on site with logic that has already survived structured testing.
- **Training and demonstration:** Allow operators to rehearse procedures and review HMI behavior before startup.
- **Evidence:** Produce test records that support factory acceptance and validated-system documentation.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Emulator | Software that reproduces the controller's execution environment, often running the actual firmware logic |
| Simulator | Software that executes the program in an approximate environment. Fidelity depends on the product |
| Soft PLC | A PLC runtime that runs on a PC or industrial computer, usable for test or production |
| Plant model | A mathematical or behavioral model of the machine or process that responds to controller outputs |
| Test harness | Code and tools that apply inputs, read outputs, and judge pass or fail automatically |
| Unit test | A test of one small piece of logic, such as a single function block |
| Integration test | A test of several units working together |
| System test | A test of the complete control application against the complete simulated plant |
| Regression test | A repeat of earlier tests to detect newly introduced faults |
| Test case | A defined input sequence, expected result, and pass criteria |
| Stub | A simple stand-in for a component that is not yet available |
| Coverage | The proportion of code (rungs, branches, states) exercised by tests |
| Virtual commissioning | Testing control code against a detailed, often 3D, digital model of the machine |
| Digital twin | A digital representation kept in correspondence with a real asset. Definitions vary between sources |

---

### Levels of Simulation and Testing

```mermaid
flowchart TD
    A["Level 1: Static checks - compile, lint, cross-reference"] --> B["Level 2: Unit tests - function blocks in isolation"]
    B --> C["Level 3: Integration tests - modules with stubbed I/O"]
    C --> D["Level 4: Software-in-the-loop - full program on emulator with plant model"]
    D --> E["Level 5: Hardware-in-the-loop - real controller with simulated I/O"]
    E --> F["Level 6: Virtual commissioning - real or emulated controller with 3D machine model"]
    F --> G["Level 7: Factory acceptance test with real machine"]
    G --> H["Level 8: Site acceptance and commissioning"]
```

| Level | Approach | Fidelity | Effort | Typical finds |
| --- | --- | --- | --- | --- |
| Static checks | Compiler, cross-reference, rule checkers | Low | Low | Syntax, unused tags, naming, multiple writers |
| Unit tests | Function blocks tested alone | Medium | Low to medium | Logic errors, boundary cases |
| Software-in-the-loop (SIL) | Program on emulator or soft PLC with a plant model | Medium to high | Medium | Sequence and interlock errors, state machine faults |
| Hardware-in-the-loop (HIL) | Real controller connected to a simulator that mimics I/O | High | High | Timing, scan behavior, communication, real firmware behavior |
| Virtual commissioning | Control code against a physics-based machine model | High | High | Motion, collision, cycle time, layout issues |

"SIL" in this context means **software-in-the-loop**. It is unrelated to Safety Integrity Level (SIL) in functional safety standards, which is a separate concept. Use the full term where confusion could occur.

---

### Simulation Architecture

```mermaid
flowchart LR
    T["Test harness / scenario runner"] --> P["Plant model"]
    P -- "Simulated inputs: sensors, feedback" --> C["Controller: emulator or soft PLC"]
    C -- "Outputs: motor, valve commands" --> P
    C <--> H["HMI / SCADA under test"]
    T --> C
    T --> R["Test report: pass/fail and logs"]
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260" width="640" height="260" role="img">
<title>Closed-Loop Simulation Architecture (svg_diagram)</title>
<rect x="0" y="0" width="640" height="260" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Closed-Loop Simulation Architecture (svg_diagram)</text>
<rect x="40" y="90" width="190" height="80" rx="8" fill="#fff4e6" stroke="#f08c00" />
<text x="135" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Controller</text>
<text x="135" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Emulator or soft PLC</text>
<rect x="410" y="90" width="190" height="80" rx="8" fill="#e6fcf5" stroke="#0ca678" />
<text x="505" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Plant model</text>
<text x="505" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tanks, motors, conveyors</text>
<line x1="230" y1="115" x2="410" y2="115" stroke="#495057" stroke-width="2" />
<polygon points="410,115 400,110 400,120" fill="#495057" />
<text x="320" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Outputs (commands)</text>
<line x1="410" y1="145" x2="230" y2="145" stroke="#d6336c" stroke-width="2" />
<polygon points="230,145 240,140 240,150" fill="#d6336c" />
<text x="320" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Inputs (sensors, feedback)</text>
<rect x="215" y="200" width="210" height="44" rx="8" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="320" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Test harness and scenario runner</text>
<line x1="320" y1="200" x2="320" y2="175" stroke="#3b5bdb" stroke-width="1.5" stroke-dasharray="5,3" />
</svg>

The closed loop is the essential idea. Outputs from the controller drive the plant model, and the plant model's state is fed back as simulated inputs. Without the model, the program can only be tested by manually toggling inputs.

---

### Simulation Techniques

#### 1. Manual Input Forcing

The simplest method: the engineer toggles inputs and observes outputs using the simulator's watch or force tables.

- **Strengths:** Fast, no model needed, good for first-pass checks.
- **Weaknesses:** Slow, unrepeatable, easy to miss timing-dependent faults, and depends on the tester's memory.

#### 2. Scripted Input Sequences

Inputs and expected outputs are defined in a script, so the test can be run repeatedly and automatically. Many simulators offer sequence tables, script interfaces, or an API for this. Availability differs by product.

#### 3. Behavioral Plant Models Written in PLC Code

The plant model is written in the same PLC environment, often as a separate program or task that reads outputs and writes simulated inputs. This keeps everything in one tool.

**Example: Simulated conveyor with photo-eye and motor feedback**

```iecst
FUNCTION_BLOCK FB_SimConveyor
VAR_INPUT
    MotorRun     : BOOL;      (* Controller output *)
    TravelTime_s : REAL := 3.0; (* Time for a product to reach the end *)
    Enable       : BOOL := TRUE;
    Inject       : BOOL;      (* Test trigger: place a product on the belt *)
END_VAR
VAR_OUTPUT
    RunFbk       : BOOL;      (* Simulated contactor feedback *)
    EyeEnd       : BOOL;      (* Simulated end-of-belt photo-eye *)
END_VAR
VAR
    Tmr_Fbk      : TON;
    Tmr_Travel   : TON;
    Carrying     : BOOL;
    InjectPrev   : BOOL;
END_VAR

(* Feedback follows command after a short delay *)
Tmr_Fbk(IN := MotorRun AND Enable, PT := T#200ms);
RunFbk := Tmr_Fbk.Q;

(* Product placed on rising edge of Inject *)
IF Inject AND NOT InjectPrev THEN
    Carrying := TRUE;
END_IF;
InjectPrev := Inject;

(* Product moves only while motor runs *)
Tmr_Travel(IN := Carrying AND RunFbk,
           PT := REAL_TO_TIME(TravelTime_s * 1000.0));

EyeEnd := Tmr_Travel.Q;

(* Product leaves when the eye clears, modeled as motor stopped after arrival *)
IF Carrying AND Tmr_Travel.Q AND NOT MotorRun THEN
    Carrying := FALSE;
END_IF;
END_FUNCTION_BLOCK
```

This model is intentionally simple. `REAL_TO_TIME` availability and the exact timer and time-conversion behavior vary by IDE and version, so adapt to your platform. A richer model would move the product in discrete distance steps and could simulate jams and slips.

#### 4. Continuous Process Models

For process control (temperature, level, pressure, flow), the plant is modeled with differential equations, then discretized for execution. A common first model is a **first-order lag**:

$$\tau \frac{dy}{dt} + y = K u$$

where $y$ is the process variable, $u$ is the input, $K$ is the process gain, and $\tau$ is the time constant. Discretizing with a scan time $T_s$ using the forward Euler method gives:

$$y_{k+1} = y_k + \frac{T_s}{\tau}\left(K u_k - y_k\right)$$

Forward Euler is stable for this model when $T_s < 2\tau$, and accuracy is better when $T_s \ll \tau$.

**Example: First-order process simulation in Structured Text**

```iecst
FUNCTION_BLOCK FB_SimFirstOrder
VAR_INPUT
    U       : REAL;          (* Controller output, e.g. 0-100 percent *)
    K       : REAL := 1.0;   (* Process gain *)
    Tau_s   : REAL := 20.0;  (* Time constant, seconds *)
    Ts_s    : REAL := 0.1;   (* Execution period, seconds *)
    Y0      : REAL := 20.0;  (* Initial value *)
    Reset   : BOOL;
END_VAR
VAR_OUTPUT
    Y       : REAL;          (* Simulated process variable *)
END_VAR
VAR
    Init    : BOOL;
END_VAR

IF Reset OR NOT Init THEN
    Y := Y0;
    Init := TRUE;
END_IF;

(* Guard against an unstable step size *)
IF Ts_s < 2.0 * Tau_s THEN
    Y := Y + (Ts_s / Tau_s) * (K * U - Y);
END_IF;
END_FUNCTION_BLOCK
```

The block must be called at a fixed period equal to `Ts_s` (for example from a periodic task). If it runs in a variable-time scan, the model's dynamics will change with scan time. Many platforms provide cyclic tasks for this purpose.

#### 5. External Simulation Tools

The controller communicates with an external model over OPC UA, Modbus TCP, vendor drivers, or shared memory. Tools may include numerical environments, physics engines, or dedicated virtual commissioning software. This approach supports rich models but adds interface and synchronization work.

#### 6. Hardware-in-the-Loop

A real controller runs the real program and connects to a simulator that emulates the I/O (through physical I/O simulator hardware or a network-based signal simulator). This validates scan time, communication configuration, firmware behavior, and startup and download procedures that emulators can miss.

---

### Automated Test Design

#### Test Case Structure

A well-formed test states preconditions, stimulus, expected response, and pass criteria.

| Field | Example |
| --- | --- |
| ID | TC-CONV-014 |
| Requirement | REQ-072: Conveyor stops within 500 ms of e-stop input |
| Preconditions | Conveyor running in Auto, no faults |
| Steps | Set `Estop_Healthy` to FALSE |
| Expected | `Conv01_Run_Out` is FALSE within 500 ms, `Conv01_Faulted` latches |
| Pass criteria | Both conditions met, and the conveyor does not restart when `Estop_Healthy` returns TRUE without a reset |

Tests should be traceable to requirements so coverage of the specification can be shown.

#### What to Test

| Category | Examples |
| --- | --- |
| Normal operation | Startup, steady state, shutdown, mode changes |
| Boundary values | Setpoints at limits, analog values at range ends, counters at maximum |
| Fault conditions | Sensor stuck on or off, wire break, motor overload, valve fails to move |
| Sequence timing | Step timeouts, delays, race between two events |
| Restart behavior | Power loss and recovery, controller stop and run, download and restart |
| Mode transitions | Auto to manual, manual to auto with bumpless transfer, maintenance mode |
| Interlocks and permissives | Each interlock individually asserted and released |
| Communications | Loss of network, delayed data, invalid data from a remote device |
| Operator actions | Invalid or out-of-sequence commands from the HMI |
| Safety functions | Fail-safe state on fault, deliberate reset requirement (within the limits of the simulator, see limitations) |

#### Unit Testing Function Blocks

Reusable blocks are ideal for unit tests because they have defined inputs and outputs.

**Example: Testing a scaling function block with a test runner in Structured Text**

```iecst
FUNCTION_BLOCK FB_Scale
VAR_INPUT
    Raw      : INT;
    RawMin   : INT  := 0;
    RawMax   : INT  := 27648;
    EuMin    : REAL := 0.0;
    EuMax    : REAL := 100.0;
END_VAR
VAR_OUTPUT
    Eu       : REAL;
    Fault    : BOOL;
END_VAR

Fault := (RawMax = RawMin);
IF NOT Fault THEN
    Eu := EuMin + (EuMax - EuMin) * INT_TO_REAL(Raw - RawMin)
                                   / INT_TO_REAL(RawMax - RawMin);
END_IF;
END_FUNCTION_BLOCK
```

```iecst
PROGRAM PRG_Test_Scale
VAR
    UUT        : FB_Scale;
    Step       : INT := 0;
    Passed     : INT := 0;
    Failed     : INT := 0;
    Done       : BOOL;
END_VAR

CASE Step OF
    0: (* Lower endpoint *)
        UUT(Raw := 0);
        IF ABS(UUT.Eu - 0.0) < 0.001 THEN Passed := Passed + 1; ELSE Failed := Failed + 1; END_IF;
        Step := 1;
    1: (* Upper endpoint *)
        UUT(Raw := 27648);
        IF ABS(UUT.Eu - 100.0) < 0.001 THEN Passed := Passed + 1; ELSE Failed := Failed + 1; END_IF;
        Step := 2;
    2: (* Midpoint *)
        UUT(Raw := 13824);
        IF ABS(UUT.Eu - 50.0) < 0.001 THEN Passed := Passed + 1; ELSE Failed := Failed + 1; END_IF;
        Step := 3;
    3: (* Invalid configuration must raise fault *)
        UUT(Raw := 100, RawMin := 5, RawMax := 5);
        IF UUT.Fault THEN Passed := Passed + 1; ELSE Failed := Failed + 1; END_IF;
        Step := 4;
    4:
        Done := TRUE;
END_CASE;
END_PROGRAM
```

**Output** (values observed in the watch window after the run)



```
Passed = 4
Failed = 0
Done   = TRUE
```

Some environments provide a native unit test framework (for example a test library or a built-in test runner). Where available, prefer it over hand-written runners because it standardizes reporting.

#### Test Automation with a Scripted Harness

When a simulator exposes an interface such as OPC UA, Modbus TCP, or a vendor API, an external script can apply scenarios and check results. The following is a generic example using a Modbus TCP soft PLC. The library and register map are assumptions and must be adapted to your setup.

```python
import time
from pymodbus.client import ModbusTcpClient

HOST = "127.0.0.1"
PORT = 502

# Assumed coil map for the test (illustrative)
COIL_START_CMD  = 0
COIL_ESTOP_OK   = 1
COIL_RUN_OUT    = 10
COIL_FAULTED    = 11

def read_coil(client, addr):
    return client.read_coils(addr, count=1).bits[0]

def write_coil(client, addr, value):
    client.write_coil(addr, value)

def wait_for(client, addr, expected, timeout_s):
    t0 = time.time()
    while time.time() - t0 < timeout_s:
        if read_coil(client, addr) == expected:
            return time.time() - t0
        time.sleep(0.01)
    return None

def test_estop_stops_within_500ms(client):
    write_coil(client, COIL_ESTOP_OK, True)
    write_coil(client, COIL_START_CMD, True)
    assert wait_for(client, COIL_RUN_OUT, True, 2.0) is not None, "did not start"

    write_coil(client, COIL_ESTOP_OK, False)
    dt = wait_for(client, COIL_RUN_OUT, False, 1.0)
    assert dt is not None and dt <= 0.5, f"stop too slow: {dt}"
    assert read_coil(client, COIL_FAULTED), "fault not latched"

    # Must not restart when e-stop is restored without a reset
    write_coil(client, COIL_ESTOP_OK, True)
    time.sleep(0.5)
    assert not read_coil(client, COIL_RUN_OUT), "unexpected auto restart"

if __name__ == "__main__":
    c = ModbusTcpClient(HOST, port=PORT)
    c.connect()
    test_estop_stops_within_500ms(c)
    print("PASS: TC-CONV-014")
    c.close()
```

**Output**



```
PASS: TC-CONV-014
```

Timing measured over a network from a PC is affected by operating system scheduling and network latency, so it can validate coarse timing (hundreds of milliseconds) but not tight real-time behavior. Use the controller's own diagnostics or oscilloscope-based measurement on hardware for tight timing.

---

### Scan Time and Performance Testing

A simulator running on a PC does not reproduce the real controller's CPU speed. Execution time is a property of the target hardware, so simulated scan time is not a reliable prediction of real scan time [Inference for most platforms; confirm with vendor guidance].

To estimate the worst-case cycle, budget the scan as a sum:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{comm}$$

where $T_{in}$ is input update time, $T_{prog}$ is program execution time, $T_{out}$ is output update time, and $T_{comm}$ is communication and housekeeping overhead. Vendor datasheets typically list instruction execution times, and a final measurement on the target CPU during hardware-in-the-loop or site testing is needed for confirmation.

Reserve headroom. If the cycle must complete within period $T_{max}$, define utilization as:

$$U = \frac{T_{scan}}{T_{max}}$$

and keep $U$ comfortably below 1 under worst-case load. The acceptable margin is a project decision.

---

### Coverage and Completeness

| Coverage type | Meaning |
| --- | --- |
| Requirement coverage | Every requirement has at least one test |
| Rung or statement coverage | Every rung or statement executed at least once |
| Branch coverage | Both outcomes of every decision exercised |
| State coverage | Every state and transition of each state machine visited |
| Fault coverage | Each identified failure mode injected at least once |

High rung coverage does not prove correctness. A test can execute a rung without checking its result. Requirements and fault coverage carry more weight than raw code coverage.

For state machines with $n$ states, a full transition test may need up to $n(n-1)$ transition checks in the worst case, though only the transitions permitted by the design need positive tests. Attempted illegal transitions need negative tests.

---

### Workflow

```mermaid
flowchart TD
    A["Requirements and functional specification"] --> B["Design plant model and test plan"]
    B --> C["Develop control code"]
    C --> D["Static checks and unit tests"]
    D --> E{"Pass?"}
    E -- No --> C
    E -- Yes --> F["Integration and system tests on emulator with plant model"]
    F --> G{"Pass?"}
    G -- No --> C
    G -- Yes --> H["Hardware-in-the-loop on target controller"]
    H --> I{"Pass?"}
    I -- No --> C
    I -- Yes --> J["Freeze and tag release, store test evidence"]
    J --> K["Factory acceptance test"]
    K --> L["Site commissioning: re-run key tests on real equipment"]
```

Guidance:

1. Write the test plan alongside the specification, not after the code.
2. Keep the plant model as simple as the test objective allows. An overly detailed model consumes effort without improving the result.
3. Keep test cases and plant models under version control alongside the program.
4. Run the full regression suite before every release.
5. Store test reports with the release so acceptance records can be produced later.

---

### Virtual Commissioning

**Virtual commissioning** connects the control program to a detailed digital model of the machine or line, often with 3D geometry, kinematics, and sensor and actuator behavior. It is used for complex systems such as robotic cells, automated warehouses, and packaging lines.

- **Benefits:** Verify motion sequences, cycle time, collision avoidance, and material flow before hardware exists. Enables operator training and layout changes early.
- **Costs:** Modeling effort and specialist tools. Model accuracy limits the confidence gained.
- **Modes:** Software-in-the-loop with an emulated controller, or hardware-in-the-loop with the real controller connected to the model.
- **Integration:** Communication is often via OPC UA or a vendor-specific interface, and synchronization between model time and controller time must be managed.

The value of virtual commissioning depends on model validity. A model that does not match real behavior produces misleading confidence. Validate the model against measured data from the real machine where possible.

---

### Simulator Capabilities and Limitations

| Area | Typical simulator behavior | Consequence |
| --- | --- | --- |
| Instruction support | Most standard instructions supported, some specialty or hardware-specific instructions unsupported | Test may skip real behavior |
| Timing | Runs on a PC clock, not the real CPU | Scan time and jitter not representative |
| I/O modules | Simulated as memory, with real module diagnostics often absent | Module faults and wiring conditions not reproduced |
| Communications | Some protocols supported, drivers and real network behavior often limited | Network timing and failure modes may differ |
| Motion and drives | Limited or not simulated | Servo behavior needs separate models or hardware |
| Safety | Safety logic may not run, or may run with limitations | Safety functions still require validation on certified hardware |
| Firmware behavior | Emulated approximation | Rare firmware quirks not exposed |
| Retentive memory and power cycles | Approximated | Restart behavior needs hardware confirmation |

**Key Points**

- Simulation does not replace testing on the real controller. It reduces the number of defects that reach it.
- Safety-related functions must be validated according to the applicable functional safety standard (for example IEC 61511, IEC 62061, or ISO 13849) using the certified components, not only a simulator.
- Record which parts of the system were simulated and which were real, so the test evidence is not over-interpreted.

---

### Simulation Data Management

- **Separate simulation from production code.** Simulated inputs must never remain active in a released program. Common protections are a dedicated `SIM_` prefix, a compile-time or build-configuration switch, and a review checklist item confirming that simulation blocks are disabled.
- **Guard with an explicit simulation flag** so the same program can run against real or simulated I/O.

**Example: I/O selection layer**

```iecst
(* Io_ mapping layer: choose real or simulated source *)
IF SIM_Enable THEN
    Pack_Conv01_RunFbk := Sim_Conv01.RunFbk;
    Pack_Conv01_EyeEnd := Sim_Conv01.EyeEnd;
ELSE
    Pack_Conv01_RunFbk := Io_Pack_Conv01_RunFbk;
    Pack_Conv01_EyeEnd := Io_Pack_Conv01_EyeEnd;
END_IF;
```

Add an alarm when `SIM_Enable` is TRUE on a production controller, and consider blocking the flag from being set outside a defined test mode. A simulation switch left on in production can mask a real field fault.

---

### Reporting and Evidence

A useful test report includes:

- Software version and commit identifier under test
- Simulator or emulator version and configuration
- Test cases executed with pass or fail result
- Failed cases with observed behavior and reference to the defect record
- Requirement traceability matrix
- Coverage summary
- Deviations and approved exceptions
- Date, tester, and reviewer

**Example: Requirement traceability excerpt**

| Requirement | Test case | Level | Result | Version |
| --- | --- | --- | --- | --- |
| REQ-072 e-stop stops conveyor | TC-CONV-014 | System (emulator) | Pass | v2.3.1 |
| REQ-073 no auto restart after e-stop | TC-CONV-015 | System (emulator) | Pass | v2.3.1 |
| REQ-101 tank high level closes inlet | TC-TANK-004 | System (emulator) | Pass | v2.3.1 |
| REQ-102 level sensor wire break alarm | TC-TANK-009 | System (emulator) | Fail, DEF-118 | v2.3.1 |

In regulated environments (for example under GAMP 5 and 21 CFR Part 11), test evidence forms part of the validation record. Whether a specific process satisfies a regulation is a compliance determination made by the organization.

---

### Best Practices

1. **Design for testability.** Modular function blocks with clear inputs and outputs are testable. Large monolithic routines with hidden state are not.
2. **Isolate hardware access.** Keep raw I/O in one mapping layer so simulated signals can replace it without changing logic.
3. **Test failure first.** Fault injection often finds more serious defects than normal-path tests.
4. **Automate regression.** Manual re-testing gets skipped under schedule pressure.
5. **Keep tests deterministic.** Avoid dependence on wall-clock timing where possible by using controllable simulated time or fixed-period tasks.
6. **Use realistic timing.** A simulated valve that moves instantly hides sequencing errors. Model realistic delays.
7. **Model sensor imperfections.** Add noise, offset, dead time, and failure modes to analog models.
8. **Version everything together.** Program, plant model, test cases, and simulator configuration should be released as a set.
9. **Clearly label simulated data.** Prevent confusion between simulated and real values on HMI screens.
10. **Peer review test cases.** Tests can be wrong, and a passing test with a wrong expectation gives false assurance.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Model too idealized | Passing tests hide real-world problems | Add delays, noise, and faults, and validate against real data |
| Assuming simulator scan time equals hardware | Overruns discovered on site | Measure on target hardware |
| Testing only the normal path | Faults found in production | Include fault, restart, and boundary tests |
| Simulation code left active in production | Masked faults, unsafe assumptions | Simulation flag, alarm, and review check |
| Unrecorded test evidence | No proof of testing, weak acceptance | Automated reports stored with each release |
| Tests written after the code by the same author | Tests confirm the author's assumptions | Independent test design and review |
| Ignoring initialization and restart | Startup faults on real machine | Explicit power-cycle and download tests |
| Relying on a simulator for safety validation | Unvalidated safety function | Validate safety on certified hardware per the standard |
| Overinvestment in one detailed model | Schedule overrun | Scale model detail to the test objective |
| Outdated models after design changes | Tests no longer reflect the machine | Update models under change control |

---

### Implementation Checklist

1. Define test objectives, levels, and which risks each level addresses.
2. Select simulation tools that support the target platform's instruction set and communications, and confirm licensing.
3. Isolate hardware I/O in a mapping layer with a simulation switch.
4. Build plant models at the necessary level of fidelity, and validate them where possible.
5. Write the test plan and test cases from requirements, including fault and restart cases.
6. Implement unit tests for reusable function blocks and automated system tests for sequences.
7. Add regression runs to the change process or a CI pipeline where tools allow.
8. Confirm scan time, communications, and safety behavior on target hardware.
9. Capture test reports and traceability with every release.
10. Verify that no simulation logic is active in the released program.
11. Pilot the approach on one machine, then refine and extend it.

**Conclusion**

Simulation and offline testing bring physical-process realism into the software development phase. A layered approach, from static checks and unit tests through software-in-the-loop, hardware-in-the-loop, and virtual commissioning, catches different classes of defect at increasing fidelity and cost. Closed-loop plant models, automated test cases traceable to requirements, and systematic fault injection turn testing from an ad hoc activity into repeatable evidence. Simulators have known limits in timing, I/O behavior, communications, and safety, so results must be confirmed on target hardware and, for safety functions, validated under the applicable standard. When combined with version control and peer review, simulation reduces commissioning risk and shortens the time to a stable, verified machine.

**Related Topics**

- Version control and change management for PLC programs
- Code review and peer review practices
- Virtual commissioning and digital twins
- Plant modeling and system identification
- Unit testing frameworks for IEC 61131-3
- Hardware-in-the-loop test benches
- Factory acceptance testing (FAT) and site acceptance testing (SAT)
- Functional safety verification and validation (IEC 61508, IEC 61511, ISO 13849)
- OPC UA and Modbus interfaces for test automation
- Fault injection and failure mode analysis
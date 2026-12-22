## Regression Testing

### Definition and Purpose

**Regression testing** re-executes previously passing tests after a change to confirm that existing behavior has not been broken. In a PLC project, a regression is any case where behavior that was verified earlier (an interlock, a sequence step, an alarm, a scaling result, a response time) no longer matches its specification after a modification to code, configuration, hardware, firmware, or tooling.

The purpose is threefold:

- **Detect unintended side effects** of a change before the change reaches commissioning or production.
- **Preserve verified behavior** as a living, executable specification of what the machine or process must do.
- **Make change cheap and safe**, so engineers can refactor, add features, migrate platforms, and fix bugs without relying on manual re-checks of the entire plant.

> Behavior of simulators, runtimes, libraries, and vendor tools varies by product and version. Verify details against the vendor documentation for your platform.

### Why PLC Software Is Especially Regression-Prone

| Characteristic | Regression risk it creates |
| --- | --- |
| Shared global memory (tags, data blocks, merker/bit memory) | A change to one routine can overwrite or reinterpret data used by another |
| Cyclic scan execution | Order of evaluation affects results; moving a rung or block can change behavior |
| Retentive memory and persistent state | Results depend on history, not only on current inputs |
| Timers, counters, edge detection | Timing and one-scan pulses are easy to break when logic is reordered |
| Tight coupling to I/O hardware | Scaling, filtering, and diagnostics behavior changes when modules are replaced |
| Reused libraries and templates | One library fix propagates to every consumer, including ones no one tested |
| Online changes and hotfixes | Changes made during commissioning are often undocumented and untested |
| Binary or proprietary project formats | Hard to diff and review, so unintended edits go unnoticed |
| Safety functions | A regression can create a hazard rather than only a production loss |

### Regression Testing Within the PLC Test Landscape

| Test activity | Scope | Typical environment | Relationship to regression testing |
| --- | --- | --- | --- |
| Unit test | One function or function block | Soft PLC or IDE test runner | Forms the fastest, most numerous layer of the regression suite |
| Integration test | Several blocks or a machine module | Virtual PLC with simulated I/O | Detects interface and shared-data regressions |
| System test | Whole control application against a plant model | Virtual commissioning or HIL | Replays full scenarios and sequences |
| Smoke test | Minimal "does it boot and run" checks | Any | The fastest regression tier, run on every change |
| Factory Acceptance Test (FAT) | Customer-witnessed verification | Real hardware, factory | A regression run before FAT reduces witnessed failures |
| Site Acceptance Test (SAT) | Verification on the installed plant | Real plant | Regression evidence reduces on-site rework |
| Retest | Re-run a failed test after a fix | Any | Confirms the fix; regression testing confirms nothing else broke |

### Regression Triggers and Change Taxonomy

| Change type | Examples | Main risk | Minimum regression scope |
| --- | --- | --- | --- |
| Logic edit | New rung, modified ST block | Side effects via shared memory | Unit tests for the block and its callers, plus smoke |
| Interface or data type change | Field added to a user-defined type | Address or offset shifts, HMI and communication mappings break | All dependents plus communication mapping tests |
| Library or version upgrade | New motor-control library release | Behavioral differences in a reused block | Library tests plus every consumer's tests |
| Parameter or recipe change | New setpoint limits | Boundary behavior changes | Range and boundary tests |
| Task or configuration change | Cycle time, task priority | Timing and race conditions | Timing tests plus full suite |
| Firmware, runtime, or compiler upgrade | CPU firmware update | Subtle semantic differences | Full suite plus hardware-in-the-loop |
| Hardware change | I/O module replacement | Scaling, filtering, diagnostics differ | Scaling and fault-injection tests plus hardware-in-the-loop |
| Network or protocol change | Fieldbus topology, OPC UA mapping | Communication loss handling | Communication fault tests |
| Safety logic change | Safety function modification | Hazard introduction | Full suite plus the formal safety change procedure |
| Bug fix | Corrective change | Fix breaks neighbors | Reproducing test written first, then affected area |

### Regression Testing Strategies

**Retest-all.** Run the entire suite after every change. It gives the highest confidence but its cost grows with suite size, so it suits nightly runs and release candidates.

**Selective regression.** Run only the tests that exercise changed or impacted code, chosen through impact analysis (call graph, cross-reference, data usage). It is fast but relies on accurate dependency information.

**Prioritized regression.** Order tests so that those most likely to find defects run first (recent failures, high-risk functions, safety functions, frequently changed code), so a failing run stops early.

**Risk-based regression.** Weight selection by consequence of failure. Safety interlocks, product-quality functions, and equipment-protection logic are always included.

**Tiered suites.** Combine strategies by cadence:

| Tier | Trigger | Content | Target duration |
| --- | --- | --- | --- |
| Smoke | Every commit | Compile, download, boot, critical interlocks, basic I/O | Under 5 minutes |
| Core | Every merge request | Unit tests plus subsystem integration tests for impacted areas | Under 30 minutes |
| Full | Nightly | All system scenarios, timing tests, fault injection | Hours |
| Release | Before FAT or SAT | Full suite plus hardware-in-the-loop, soak runs, baseline comparison against the deployed version | As needed |

**Differential (back-to-back) testing.** Run the old and new versions with identical stimulus and compare outputs. It is especially valuable for platform migration and refactoring where behavior should not change.

### Pipeline Architecture

(svg_diagram) The following figure shows the end-to-end flow of a change-triggered regression run.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260" width="100%" role="img" aria-label="PLC regression testing pipeline (svg_diagram)">
<title>PLC Regression Testing Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="260" fill="#ffffff" stroke="#cccccc" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PLC Regression Testing Pipeline (svg_diagram)</text>
<rect x="20" y="55" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="95" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">1. Change</text>
<text x="95" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">commit or request</text>
<rect x="190" y="55" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="265" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2. Impact analysis</text>
<text x="265" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">and test selection</text>
<rect x="360" y="55" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="435" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">3. Build and</text>
<text x="435" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">static checks</text>
<rect x="530" y="55" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="605" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4. Deploy to</text>
<text x="605" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">virtual PLC or HIL</text>
<rect x="700" y="55" width="150" height="60" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="775" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">5. Execute</text>
<text x="775" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">test suites</text>
<rect x="700" y="165" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="775" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">6. Compare with</text>
<text x="775" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">oracle or baseline</text>
<rect x="530" y="165" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="605" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">7. Report and</text>
<text x="605" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">traceability</text>
<rect x="360" y="165" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="435" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">8. Gate: release</text>
<text x="435" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">or fix and re-run</text>
<rect x="20" y="165" width="320" height="60" rx="6" fill="#fff8e1" stroke="#b28704" stroke-dasharray="5,3" />
<text x="180" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">On failure: triage defect versus</text>
<text x="180" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">approved, reviewed baseline change</text>
<line x1="170" y1="85" x2="188" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="85" x2="358" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="510" y1="85" x2="528" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="680" y1="85" x2="698" y2="85" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="775" y1="115" x2="775" y2="163" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="700" y1="195" x2="682" y2="195" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="530" y1="195" x2="512" y2="195" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="360" y1="195" x2="342" y2="195" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
</svg>

The following flowchart shows how the change type drives the choice of regression scope.

```mermaid
flowchart TD
    A["Change submitted"] --> B{"Change type?"}
    B -->|"Comment or documentation only"| C["Static checks only"]
    B -->|"Logic in one block"| D["Unit tests for block and dependents"]
    B -->|"Shared library or data type"| E["All dependent unit tests plus integration suite"]
    B -->|"Firmware, hardware, or runtime"| F["Full suite plus HIL plus timing tests"]
    B -->|"Safety logic"| G["Full suite plus formal change procedure"]
    D --> H["Smoke suite"]
    E --> H
    F --> H
    G --> H
    H --> J{"All pass?"}
    C --> I["Report"]
    J -->|"Yes"| I
    J -->|"No"| K["Triage: defect or outdated baseline?"]
    K --> L["Fix code or approve baseline change with review"]
    L --> A
```

The next diagram shows the interaction between the test runner, a virtual PLC, and a plant model during a single scan-synchronized test step.

```mermaid
sequenceDiagram
    participant R as Test Runner
    participant P as Virtual PLC
    participant M as Plant Model
    R->>P: Reset to known state
    R->>P: Write stimulus inputs
    loop Each scan cycle
        P->>P: Read inputs, execute logic, write outputs
        P->>M: Outputs
        M->>P: Updated process feedback
    end
    R->>P: Poll scan counter until n scans elapsed
    P-->>R: Outputs and internal states
    R->>R: Compare with expected values or baseline
```

### Test Environments and Tooling

| Platform or tool | Typical role | Notes |
| --- | --- | --- |
| Siemens S7-PLCSIM / PLCSIM Advanced | Virtual S7 controller | The Advanced variant exposes an API so external programs can drive it; automation of build and download is typically done through TIA Portal Openness |
| Siemens SIMIT | Plant and I/O simulation | Used for virtual commissioning |
| Siemens TIA Portal Test Suite | Unit and application testing inside TIA Portal | Availability and features depend on TIA Portal version and licensing |
| Rockwell Studio 5000 Logix Emulate / FactoryTalk Logix Echo | Emulated Logix controller | Product naming and availability vary by release |
| CODESYS Control Win, Test Manager, Scripting Engine | Soft PLC, test automation, Python-based scripting | Test Manager is an add-on package |
| Beckhoff TwinCAT 3 with TcUnit | Soft PLC runtime plus an xUnit-style unit-test framework | TcUnit is open source; a command-line runner exists for CI use |
| B&R ARsim, Mitsubishi GX Works simulator, Omron Sysmac Studio simulator | Vendor simulation | Capabilities vary; check which I/O and network behaviors are modeled |
| OPC UA, ADS, S7 communication libraries | Test runner to PLC connectivity | A runner talks to the soft PLC through a tag interface |
| pytest, Robot Framework | Vendor-neutral test runners | Parametrization, markers, JUnit XML output |
| Simulink, Factory I/O, Emulate3D, FMI/FMU co-simulation | Plant models | Close the loop with the PLC outputs |
| PLCverif | Formal verification of PLC programs | Complements, not replaces, execution-based regression |

**Environment levels.**

1. **Software-in-the-loop (SIL).** The PLC runtime runs on a PC. Fastest and cheapest, easily parallelized, but does not reproduce hardware timing or module behavior.
2. **Hardware-in-the-loop (HIL).** The real CPU runs against simulated I/O and plant models. It reproduces real runtime behavior, firmware, and communication stacks, but is slower and has limited capacity.
3. **Real plant or test rig.** Highest fidelity and used for acceptance, but unsuited to frequent automated regression.

### Designing Regression Test Cases

**Anatomy of a test case.**

| Field | Purpose |
| --- | --- |
| ID and title | Unique, stable identifier |
| Requirement link | Traceability to a functional specification item |
| Preconditions | Initial state (mode, recipe, retentive data, simulated plant state) |
| Stimulus | Inputs written, with timing |
| Expected result | Outputs and internal states with tolerances |
| Timing criteria | Maximum response time or required duration |
| Teardown | Return to a defined state |
| Tags | smoke, core, timing, safety, hardware-in-the-loop |

**Design techniques.**

- **Equivalence classes and boundary values** for analog scaling, setpoint limits, counters, and timer presets.
- **State and transition coverage** for sequences (every state entered, every transition fired, every illegal transition rejected).
- **Decision tables** for interlock and permissive logic, so every combination of conditions is verified.
- **Fault injection** for sensor failures, wire breaks, communication loss, power cycles, and module faults.
- **Negative testing** for invalid commands, out-of-sequence requests, and conflicting inputs.
- **Edge-triggered logic checks** that confirm one-scan pulses fire exactly once.
- **Alarm lifecycle tests** covering raise, acknowledge, return to normal, and re-alarm.

**Example**

A scaling test for a 4–20 mA level transmitter mapped to 0–100 percent:

| Test input | Expected result | Reason |
| --- | --- | --- |
| 4.0 mA | 0.0 percent, no fault | Lower range limit |
| 12.0 mA | 50.0 percent | Midpoint |
| 20.0 mA | 100.0 percent | Upper range limit |
| 3.5 mA | Wire-break or underrange fault, pump inhibited | Below the fault threshold (threshold value is project-specific) |
| 20.8 mA | Overrange diagnostic | Above full scale |

### Scan-Cycle and Time Handling

PLC logic is evaluated once per scan, so a test that reads outputs immediately after writing inputs may read stale results. Reliable tests synchronize to the scan.

**Strategies.**

1. **Scan counter synchronization.** The application increments a free-running counter every cycle. The test records the counter, applies stimulus, and waits until the counter has advanced by a chosen number of scans before asserting.
2. **Single-cycle stepping.** Where the runtime offers it, execute one scan at a time for deterministic unit tests.
3. **Direct invocation.** Unit tests call a function block instance with explicit arguments, bypassing the task scheduler.
4. **Parameterized timers.** Expose timer presets as parameters so tests can shorten a 30-second timeout to a few hundred milliseconds. The default value must still be verified once by a long-running test.
5. **Time scaling or simulated clocks.** Some simulators can scale or step simulated time. Confirm whether timer instructions follow the simulated clock or the host clock on your platform.

**Response-time budget.** A common worst-case estimate for an input-to-output response is:

$$T_{resp,max} \approx T_{in,filter} + 2\,T_{scan} + T_{out,delay}$$

where $T_{in,filter}$ is the input module filter time, $T_{scan}$ is the scan time, and $T_{out,delay}$ is the output module delay. Task structure, communication cycles, and bus update times add terms on real systems. Timing regression tests compare measured response and scan times against a requirement, for example $T_{scan,max} \le 0.5\,T_{watchdog}$ [Inference: the margin is project-specific, not a standard value].

### Unit-Level Tests in Structured Text

**Example**

Function block under test (a motor starter with latch, emergency-stop permissive, and feedback supervision):

```iecst
FUNCTION_BLOCK FB_MotorStarter
VAR_INPUT
    bStartCmd  : BOOL;
    bStopCmd   : BOOL;
    bRunFb     : BOOL;
    bEStop_OK  : BOOL;
    bReset     : BOOL;
    tFbTimeout : TIME := T#2S;
END_VAR
VAR_OUTPUT
    bContactor : BOOL;
    bFault     : BOOL;
END_VAR
VAR
    tonFb    : TON;
    rtStart  : R_TRIG;
    bLatched : BOOL;
END_VAR

rtStart(CLK := bStartCmd);

IF bReset THEN
    bFault := FALSE;
END_IF

IF NOT bEStop_OK OR bStopCmd THEN
    bLatched := FALSE;
ELSIF rtStart.Q AND NOT bFault THEN
    bLatched := TRUE;
END_IF

tonFb(IN := bLatched AND NOT bRunFb, PT := tFbTimeout);
IF tonFb.Q THEN
    bFault   := TRUE;
    bLatched := FALSE;
END_IF

bContactor := bLatched AND bEStop_OK AND NOT bFault;
```

Test suite using the TcUnit xUnit-style framework (syntax is illustrative; confirm against the installed framework version):

```iecst
FUNCTION_BLOCK FB_MotorStarter_Tests EXTENDS TcUnit.FB_TestSuite

// Body: register tests to run
Test_StartLatchesContactor();
Test_EStopDropsContactor();
Test_StartRejectedWhenEStopOpen();
```

```iecst
METHOD PRIVATE Test_StartLatchesContactor
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('Test_StartLatchesContactor');

// Scan 1: rising edge on start command
fbDut(bStartCmd := TRUE,  bStopCmd := FALSE, bRunFb := FALSE,
      bEStop_OK := TRUE,  bReset := FALSE);
// Scan 2: start released; latch must hold
fbDut(bStartCmd := FALSE, bStopCmd := FALSE, bRunFb := FALSE,
      bEStop_OK := TRUE,  bReset := FALSE);

AssertTrue(Condition := fbDut.bContactor,
           Message   := 'Contactor must stay latched after start is released');
TEST_FINISHED();
```

```iecst
METHOD PRIVATE Test_EStopDropsContactor
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('Test_EStopDropsContactor');

fbDut(bStartCmd := TRUE,  bEStop_OK := TRUE,  bRunFb := TRUE);
fbDut(bStartCmd := FALSE, bEStop_OK := TRUE,  bRunFb := TRUE);
fbDut(bStartCmd := FALSE, bEStop_OK := FALSE, bRunFb := TRUE);

AssertFalse(Condition := fbDut.bContactor,
            Message   := 'Contactor must drop when the emergency-stop permissive is lost');
TEST_FINISHED();
```

```iecst
METHOD PRIVATE Test_StartRejectedWhenEStopOpen
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('Test_StartRejectedWhenEStopOpen');

fbDut(bStartCmd := TRUE, bEStop_OK := FALSE);

AssertFalse(Condition := fbDut.bContactor,
            Message   := 'Start must be rejected while the emergency-stop permissive is open');
TEST_FINISHED();
```

These tests avoid wall-clock dependence. The feedback-timeout behavior is covered by the scan-synchronized system tests described in the next section, because it depends on timer progression across real scans.

### Scan-Synchronized System Tests with pytest

A vendor-neutral Python harness can drive a soft PLC through a tag interface such as OPC UA. A logical tag map isolates vendor-specific addressing from the tests, so the same tests can run on a different platform by changing one dictionary.

**Example**

Session abstraction (the `asyncua` synchronous client is used for illustration; verify method signatures for your installed version):

```python
# plc_session.py
import time
from asyncua.sync import Client

TAGS = {  # logical name -> OPC UA NodeId (project- and vendor-specific)
    "ScanCount":    "ns=4;s=|var|Application.Test.ScanCount",
    "TestReset":    "ns=4;s=|var|Application.Test.Reset",
    "StartCmd":     "ns=4;s=|var|Application.GVL.Motor1_Start",
    "StopCmd":      "ns=4;s=|var|Application.GVL.Motor1_Stop",
    "EStop_OK":     "ns=4;s=|var|Application.GVL.EStop_OK",
    "RunFb":        "ns=4;s=|var|Application.GVL.Motor1_RunFb",
    "FbTimeout_ms": "ns=4;s=|var|Application.Test.FbTimeout_ms",
    "Contactor":    "ns=4;s=|var|Application.GVL.Motor1_Contactor",
    "Fault":        "ns=4;s=|var|Application.GVL.Motor1_Fault",
    "LevelSensor_mA": "ns=4;s=|var|Application.Test.LevelSensor_mA",
    "Level_pct":    "ns=4;s=|var|Application.GVL.Level_pct",
    "Level_Fault":  "ns=4;s=|var|Application.GVL.Level_Fault",
    "Pump_Run":     "ns=4;s=|var|Application.GVL.Pump_Run",
}

class PlcSession:
    def __init__(self, url, tags):
        self._client = Client(url, timeout=5)
        self._tags = tags

    def __enter__(self):
        self._client.connect()
        return self

    def __exit__(self, *exc):
        self._client.disconnect()

    def read(self, name):
        return self._client.get_node(self._tags[name]).read_value()

    def write(self, name, value):
        node = self._client.get_node(self._tags[name])
        node.write_value(value, node.read_data_type_as_variant_type())

    def wait_scans(self, n=3, timeout=2.0):
        start = self.read("ScanCount")
        deadline = time.monotonic() + timeout
        while self.read("ScanCount") - start < n:   # counter wrap-around not handled
            if time.monotonic() > deadline:
                raise TimeoutError(f"PLC did not complete {n} scans in {timeout}s")
            time.sleep(0.005)

    def wait_until(self, name, expected, timeout=2.0):
        deadline = time.monotonic() + timeout
        while self.read(name) != expected:
            if time.monotonic() > deadline:
                raise TimeoutError(f"{name} did not become {expected} within {timeout}s")
            time.sleep(0.005)

    def pulse(self, name, scans=3):
        self.write(name, True)
        self.wait_scans(scans)
        self.write(name, False)
        self.wait_scans(2)
```

Fixtures that guarantee an isolated, known starting state:

```python
# conftest.py
import pytest
from plc_session import PlcSession, TAGS

def pytest_configure(config):
    for marker in ("smoke", "core", "timing", "safety"):
        config.addinivalue_line("markers", f"{marker}: regression tier marker")

@pytest.fixture(scope="session")
def _session():
    with PlcSession("opc.tcp://localhost:4840", TAGS) as s:
        yield s

@pytest.fixture
def plc(_session):
    # Test-only PLC routine returns function blocks, inputs, and retentive test data to defaults
    _session.write("TestReset", True)
    _session.wait_scans(3)
    _session.write("TestReset", False)
    _session.wait_scans(2)
    yield _session
```

Tests:

```python
# test_motor_and_level.py
import pytest

@pytest.mark.smoke
@pytest.mark.safety
def test_estop_open_prevents_start(plc):
    plc.write("EStop_OK", False)
    plc.pulse("StartCmd")
    assert plc.read("Contactor") is False

@pytest.mark.smoke
def test_start_latches_contactor(plc):
    plc.write("EStop_OK", True)
    plc.pulse("StartCmd")
    assert plc.read("Contactor") is True

@pytest.mark.core
@pytest.mark.timing
def test_missing_feedback_raises_fault(plc):
    plc.write("EStop_OK", True)
    plc.write("FbTimeout_ms", 300)          # shortened for the test run
    plc.write("RunFb", False)               # contactor feedback never arrives
    plc.pulse("StartCmd")
    plc.wait_until("Fault", True, timeout=2.0)
    assert plc.read("Contactor") is False

@pytest.mark.core
@pytest.mark.parametrize("ma, pct", [(4.0, 0.0), (8.0, 25.0), (12.0, 50.0), (20.0, 100.0)])
def test_level_scaling(plc, ma, pct):
    plc.write("LevelSensor_mA", ma)
    plc.wait_scans(3)
    assert plc.read("Level_pct") == pytest.approx(pct, abs=0.1)

@pytest.mark.core
@pytest.mark.safety
def test_wire_break_raises_fault_and_stops_pump(plc):
    plc.write("LevelSensor_mA", 2.0)
    plc.wait_scans(3)
    assert plc.read("Level_Fault") is True
    assert plc.read("Pump_Run") is False
```

**Output**



```
============================= test session starts =============================
collected 9 items

test_motor_and_level.py::test_estop_open_prevents_start PASSED          [ 11%]
test_motor_and_level.py::test_start_latches_contactor PASSED            [ 22%]
test_motor_and_level.py::test_missing_feedback_raises_fault PASSED      [ 33%]
test_motor_and_level.py::test_level_scaling[4.0-0.0] PASSED             [ 44%]
test_motor_and_level.py::test_level_scaling[8.0-25.0] PASSED            [ 55%]
test_motor_and_level.py::test_level_scaling[12.0-50.0] PASSED           [ 66%]
test_motor_and_level.py::test_level_scaling[20.0-100.0] PASSED          [ 77%]
test_motor_and_level.py::test_wire_break_raises_fault_and_stops_pump PASSED [ 88%]
...
============================== 9 passed in 6.41s ==============================
```

**Test-only code governance.** Reset hooks and injected simulation tags exist only to support testing. Keep them in a separate test project or behind conditional compilation, and add a release gate (static check or build rule) that fails if test hooks are present in a production build.

### Golden-Master and Record/Replay Testing

A **golden master** (characterization) test records the observable behavior of a known-good version (inputs applied, outputs and key internal signals observed with timestamps) and later compares a new version's behavior against that recording. It is useful when the original specification is incomplete, for legacy code, and for migration.

**Approach.**

1. Define a scenario (stimulus script) and the signals to record.
2. Run it against the trusted version and store the trace as the baseline.
3. Re-run the same scenario on the modified version.
4. Compare using tolerances: absolute tolerance for analog signals, edge-time tolerance for discrete signals.
5. Treat any difference as either a defect or an intentional change that requires review and a baseline update.

**Example**

```python
# trace_compare.py
import csv

def load_trace(path):
    with open(path, newline="") as f:
        return [{k: float(v) for k, v in row.items()} for row in csv.DictReader(f)]

def edges(trace, sig):
    out, prev = [], trace[0][sig]
    for row in trace[1:]:
        if row[sig] != prev:
            out.append((row["t_ms"], row[sig]))
            prev = row[sig]
    return out

def compare_discrete(base, cand, sig, tol_ms):
    eb, ec = edges(base, sig), edges(cand, sig)
    if len(eb) != len(ec):
        return [f"{sig}: edge count {len(eb)} (baseline) vs {len(ec)} (candidate)"]
    return [
        f"{sig}: baseline ({tb} ms, {vb}) vs candidate ({tc} ms, {vc})"
        for (tb, vb), (tc, vc) in zip(eb, ec)
        if vb != vc or abs(tb - tc) > tol_ms
    ]

def compare_analog(base, cand, sig, abs_tol):
    if len(base) != len(cand):
        return [f"{sig}: sample count {len(base)} vs {len(cand)}"]
    return [
        f"{sig}: t={b['t_ms']} ms differs by {abs(b[sig] - c[sig]):.3f} (> {abs_tol})"
        for b, c in zip(base, cand)
        if abs(b[sig] - c[sig]) > abs_tol
    ]

def test_fill_sequence_matches_baseline():
    base = load_trace("baselines/fill_sequence_v1.csv")
    cand = load_trace("results/fill_sequence_candidate.csv")
    problems = []
    for sig in ("Inlet_Valve", "Pump_Run", "Alarm_High"):
        problems += compare_discrete(base, cand, sig, tol_ms=50)
    problems += compare_analog(base, cand, "Level_pct", abs_tol=0.5)
    assert not problems, "\n".join(problems)
```

**Baseline governance.** A baseline update is a deliberate act: it requires a reviewed change, a recorded reason, and a link to the requirement or defect that justifies the new behavior. Never regenerate baselines automatically to make a failing run pass.

### Test Selection and Prioritization

**Impact analysis.** For a changed element $c$, the impacted set includes every element that calls $c$ or shares data with it:

$$Impact(c) = \{\,b \mid b \text{ calls } c\,\} \cup \{\,b \mid b \text{ reads or writes data written by } c\,\} \cup \{\,b \mid b \text{ uses a type or library changed with } c\,\}$$

Sources for this information include cross-reference listings, call-tree exports, tag usage reports, and exported project formats analyzed by scripts. Tests are then mapped to code elements through traceability (each test lists the blocks and requirements it covers).

**Selection as a budgeted optimization.** With tests $i$ having risk weight $r_i$ and duration $t_i$, and a time budget $B$:

$$\max \sum_i r_i x_i \quad \text{subject to} \quad \sum_i t_i x_i \le B,\; x_i \in \{0,1\}$$

In practice a greedy ordering by risk-per-minute is usually sufficient, with mandatory tests (safety and smoke) always included.

**Prioritization score.** A simple weighted model:

$$P_i = w_r R_i + w_c C_i + w_f F_i$$

where $R_i$ is the risk of the function covered, $C_i$ is the change proximity (how directly the test touches modified code), and $F_i$ is the recent failure history. The weights are project-chosen.

**Measuring prioritization quality.** The Average Percentage of Faults Detected measures how early an ordering exposes faults:

$$APFD = 1 - \frac{TF_1 + TF_2 + \dots + TF_m}{n\,m} + \frac{1}{2n}$$

where $n$ is the number of tests, $m$ the number of faults, and $TF_i$ the position of the first test that reveals fault $i$. A higher value means faults surface earlier.

### Test Data, Baselines, and Version Control

- **Store everything in version control:** PLC source or exports, test scripts, scenario definitions, baselines, tag maps, and CI configuration.
- **Prefer diffable formats.** Many platforms offer text-based exports (for example, PLCopen XML, vendor-specific XML or text exports, or ST source files). Binary project archives make review and impact analysis difficult, so automate export on commit where the platform allows.
- **Version the baseline with the code.** A baseline is only meaningful relative to the code version that produced it.
- **Tag releases** with the passing regression report so the evidence of what was tested travels with the release.
- **Separate configuration from logic** (parameters, recipes, device lists) so a configuration change can trigger the right tier without a full code review.
- **Keep test data deterministic.** Use fixed seeds for any random stimulus and record them in the report.

### Continuous Integration

A CI server automates the pipeline on every change. A self-hosted runner is typical because the simulator, PLC tooling, and licenses reside on controlled machines.

**Example**

```yaml
# .github/workflows/plc-regression.yml  (tool wrapper scripts are placeholders)
name: plc-regression
on:
  pull_request:
    paths: ["plc/**", "tests/**"]
  schedule:
    - cron: "0 2 * * *"

jobs:
  smoke-and-core:
    runs-on: [self-hosted, plc-sim]
    timeout-minutes: 45
    steps:
      - uses: actions/checkout@v4
      - name: Static checks
        run: python tools/static_check.py plc/
      - name: Build project
        run: tools/build_plc.cmd plc/Project --out build/
      - name: Download to virtual PLC
        run: tools/load_sim.cmd build/Project.bin
      - name: Smoke and core suites
        run: pytest tests -m "smoke or core" --junitxml=reports/core.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: regression-reports
          path: reports/

  nightly-full:
    if: github.event_name == 'schedule'
    runs-on: [self-hosted, plc-sim]
    timeout-minutes: 360
    steps:
      - uses: actions/checkout@v4
      - name: Build, download, and run the full suite
        run: |
          tools/build_plc.cmd plc/Project --out build/
          tools/load_sim.cmd build/Project.bin
          pytest tests --junitxml=reports/full.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: full-reports
          path: reports/
```

**CI practices.**

- Fail the merge on smoke or core failure; treat nightly failures as high-priority triage items.
- Run tests in randomized order periodically to expose hidden order dependencies.
- Quarantine flaky tests visibly (tracked and time-limited), rather than deleting or silently retrying them.
- Archive reports, traces, and logs as build artifacts for audit and debugging.

### Coverage and Suite Quality Metrics

| Metric | Definition | Notes |
| --- | --- | --- |
| Requirement coverage | Share of requirements with at least one passing test | Most meaningful for validated systems |
| Code coverage (statement, branch, condition) | Share of code exercised | Tool support varies by platform; high-integrity safety work may require MC/DC |
| State and transition coverage | Share of sequence states and transitions exercised | Well suited to GRAFCET and SFC-style logic |
| Interlock coverage | Share of interlock conditions tested for both true and false | Often more valuable than raw code coverage |
| Mutation score | Share of injected defects the suite detects | Measures test effectiveness, not only reach |
| Defect Removal Efficiency | Fraction of defects found before release | Calculated after release |
| Flakiness rate | Inconsistent results per number of runs | Should trend toward zero |
| Suite duration and maintenance cost | Time to run and effort to keep current | Governs how often the suite is run |

**Mutation score:**

$$MS = \frac{K}{T - E}$$

where $K$ is the number of mutants killed (detected by a failing test), $T$ the total mutants, and $E$ the equivalent mutants (changes that do not alter behavior). Typical PLC mutations include flipping a contact from normally open to normally closed, replacing AND with OR, changing a comparison operator, altering a timer preset, or deleting a rung. Surviving mutants point to missing tests.

**Defect Removal Efficiency:**

$$DRE = \frac{E_{pre}}{E_{pre} + D_{post}}$$

where $E_{pre}$ is the number of defects found before release and $D_{post}$ the number found after release.

**Flakiness rate:**

$$F = \frac{N_{inconsistent}}{N_{runs}}$$

A high coverage figure with a low mutation score signals tests that execute code without actually asserting behavior.

### Virtual Commissioning and Hardware-in-the-Loop

In **virtual commissioning**, the control program runs against a simulated machine or process model (kinematics, drives, sensors, material flow), allowing sequences to be validated before physical equipment exists. Regression testing turns each validated scenario into a replayable asset.

**Practices.**

- **Keep scenarios as code.** Express each scenario (startup, normal production, jam, emergency stop, recovery, changeover) as a script with expected outcomes, rather than as manual operator actions.
- **Version the plant model alongside the control code.** A model change can cause failures that are not control defects, so record the model version in each report.
- **Calibrate model fidelity.** Disclose what the model omits (for example, mechanical wear, sensor noise, friction variation) so a pass is not over-interpreted.
- **Use standard interfaces** (OPC UA, vendor I/O simulation interfaces, FMI/FMU co-simulation) to decouple runner, model, and PLC.
- **Add HIL for what SIL cannot show:** firmware behavior, module diagnostics, real communication stacks, task timing, watchdog behavior, and network fault handling.

| Aspect | Software-in-the-loop | Hardware-in-the-loop |
| --- | --- | --- |
| Speed and parallelism | High | Limited by hardware count |
| Timing fidelity | Approximate (host dependent) | Close to production |
| Firmware and module behavior | Not represented | Represented |
| Cost per run | Low | Higher |
| Typical use | Every commit and nightly | Release candidates, firmware or hardware changes |

### Migration, Firmware, and Library Upgrade

Platform migrations (for example, from a legacy controller family to a current one), firmware upgrades, and library upgrades are high-risk because behavior may differ in subtle ways even when the code appears equivalent.

**Recommended approach.**

1. **Baseline the legacy behavior** with golden-master traces from real or simulated operation, including startup, shutdown, and fault scenarios.
2. **Run differential tests.** Drive the original and the migrated program with identical stimulus and compare outputs.
3. **Check known semantic differences,** such as data type ranges, rounding and conversion behavior, timer resolution, scan order, retentive-memory handling, first-scan and restart behavior, and math function precision. Consult each vendor's documentation, since these differences are platform specific.
4. **Test the restart paths:** power-cycle, warm restart, cold restart, mode changes, and online-change behavior where permitted.
5. **Run timing tests** because scan times and communication cycles often change.
6. **Document each accepted deviation** with justification and approval.

### Safety, Regulatory, and Validation Considerations

- **Functional safety.** Standards such as IEC 61508 and IEC 61511 require controlled software modification with impact analysis and re-verification of affected safety functions. Regression results are part of that evidence. Consult the applicable standard and the vendor's safety-program change procedure, including any signature or checksum comparison it provides.
- **Simulation is not a substitute for validation on the real system.** Safety function proof tests and site verification remain required by the applicable procedure.
- **Validated industries.** In regulated environments (for example, pharmaceutical manufacturing under GAMP 5 and electronic-record regulations), regression testing sits inside formal change control, with approved test protocols, documented results, and traceability from requirement to test to result.
- **Independence.** For safety-relevant changes, the person verifying should be independent of the person implementing, as required by the project's safety plan.
- **Never force I/O or leave test hooks on production systems.** Test access paths are a security and safety risk and should be removed or disabled in released builds.

### Reporting and Traceability

A useful regression report contains:

- Software version, configuration, firmware, and plant model identifiers
- Environment (SIL or HIL, simulator version, hardware serial or description)
- List of executed tests with result, duration, and tier
- Selection rationale (which changes triggered which tests)
- Failure details (expected versus actual values, signal traces, scan counts)
- Coverage and trend metrics
- Links to requirements and defects
- Approver and date for baseline changes

Machine-readable output (JUnit XML, JSON) feeds dashboards and trend analysis, while a human-readable summary supports review meetings and audits. A **traceability matrix** maps requirement to test to result, which exposes untested requirements and orphaned tests.

### Anti-Patterns and Troubleshooting

| Symptom or anti-pattern | Cause | Remedy |
| --- | --- | --- |
| Intermittent failures | Wall-clock sleeps, no scan synchronization, shared state between tests | Synchronize on the scan counter, reset to a known state, isolate tests |
| Tests break on harmless refactoring | Tests assert on internal variable names or implementation details | Assert on specified outputs and observable behavior; use a logical tag map |
| Suite is too slow to run often | Everything is a system test, long real-time waits | Add a unit layer, shorten timer presets through test parameters, apply tiers |
| Baselines silently updated | Auto-regeneration or weak review | Require reviewed baseline changes with linked rationale |
| Passing tests but production bug | Plant model too ideal, missing fault cases | Add fault injection, refine the model, add HIL runs |
| Order-dependent results | Retentive data or latched state carried between tests | Reset fixture, randomize order periodically |
| Test hooks reach production | No release gate | Conditional compilation plus a build-time check |
| Simulator passes, real controller fails | Simulator semantics or timing differ from hardware | Run HIL for release candidates and firmware changes |
| Tests ignored as "noise" | Chronic flakiness | Quarantine with deadline, fix root cause, track flakiness rate |
| Coverage high, defects escape | Tests execute code without meaningful assertions | Review assertions, measure mutation score |
| Only the HMI is tested | Logic defects hidden behind a working screen | Test control logic directly through tags |

### Worked Scenario

**Change request.** On a packaging line, a jam-detection feature is added to the conveyor function block `FB_Conveyor`. The user-defined type `UDT_ConveyorCfg` gains a new field `JamTimeout`. Twelve conveyor instances use this block.

**Impact analysis result.**

- Changed elements: `FB_Conveyor`, `UDT_ConveyorCfg`
- Dependents: the 12 conveyor instances, the alarm manager (new alarm code), the HMI tag mapping (new field), and the line sequencer (reads conveyor status)

**Selected tests.**

| Test | Tier | Reason |
| --- | --- | --- |
| FB_Conveyor unit tests (existing and new jam cases) | Core | Changed block |
| Conveyor start, stop, and emergency-stop interlocks (all 12 instances, parameterized) | Smoke | Safety-relevant, reused block |
| Alarm raise, acknowledge, and clear for the jam alarm | Core | New alarm code in the alarm manager |
| Tag mapping consistency check between the data type and the HMI export | Core | Data type changed |
| Line sequencer startup and shutdown scenario against the plant model | Core | Reads conveyor status |
| Scan-time budget check | Timing | New logic executes in a cyclic task |
| Full line production, jam, and recovery scenarios | Nightly | Release confidence |

**Output**



```
collected 52 items / 38 deselected / 14 selected

tests/test_conveyor_unit.py::test_jam_detected_after_timeout          PASSED
tests/test_conveyor_unit.py::test_jam_cleared_on_reset                PASSED
tests/test_conveyor_unit.py::test_start_stop_estop[conv01..conv12]    PASSED (12)
tests/test_alarms.py::test_jam_alarm_lifecycle                        FAILED

E   AssertionError: Alarm_Jam_Conv03 did not clear after acknowledge and reset
E   expected: False   actual: True

=================== 1 failed, 13 passed in 41.2s ===================
```

**Triage.** The failing test shows that the new jam alarm latches in the alarm manager and is never cleared because the reset path was not extended to the new alarm code. This is a genuine regression (a defect in the change's integration), not an outdated baseline. After the fix, the failing test and the full core tier re-run and pass, and the nightly full suite confirms the complete scenarios.

### Best Practices Checklist

1. Write the reproducing test before fixing a bug, so each defect becomes a permanent regression asset.
2. Keep the pyramid shape: many fast unit tests, fewer integration tests, few slow system and hardware tests.
3. Synchronize on scan counts, never on arbitrary sleeps.
4. Reset to a known state for every test and avoid dependence on execution order.
5. Test behavior and specified outputs, not internal implementation.
6. Include negative, boundary, and fault-injection cases alongside the happy path.
7. Review and record every baseline change.
8. Keep test-only code out of production builds with an enforced gate.
9. Track suite duration, flakiness, and escaped defects, and act on the trends.
10. Maintain the suite as code, with the same review and version control as the control program.

**Key Points**

- Regression testing re-verifies previously validated PLC behavior after any change to logic, data types, libraries, configuration, firmware, hardware, or tools.
- PLC systems are regression-prone because of shared memory, scan-order sensitivity, retentive state, timing dependence, and reused libraries.
- A tiered strategy (smoke on every commit, core on every merge, full nightly, release with HIL) balances confidence and speed.
- Scan-synchronized tests, isolated fixtures, and a logical tag abstraction layer make tests stable and portable across platforms.
- Golden-master and differential testing give strong protection for refactoring, migration, and upgrades, provided baseline changes are governed.
- Impact analysis and risk-based prioritization keep selective runs fast without leaving critical functions untested.
- Suite quality is measured by requirement, interlock, and state coverage plus mutation score, not by line coverage alone.
- Safety-related and regulated systems require regression evidence inside a formal change-control and validation procedure; simulation does not replace on-site verification.

**Conclusion**

Regression testing turns verified PLC behavior into an executable, repeatable safeguard. By combining unit tests, scan-synchronized system scenarios, golden-master comparisons, and plant-model-driven scenarios, all run through an automated pipeline with disciplined baseline governance, teams can change control software confidently while keeping commissioning time, production risk, and safety exposure under control.

**Next Steps**

- Instrument an existing project with a scan counter and a test-only reset routine, then automate five smoke tests.
- Build a dependency map (call tree and data usage) to enable automated impact analysis.
- Capture golden-master traces for the three most critical sequences.
- Add the nightly full suite and a flakiness dashboard to the CI system.

**Related Topics**

- Unit Testing for IEC 61131-3 Function Blocks
- Software-in-the-Loop and Hardware-in-the-Loop Simulation
- Plant Modeling and Co-Simulation with FMI
- Virtual Commissioning Workflows
- Fault Injection and Robustness Testing
- Mutation Testing for Control Logic
- Formal Verification of PLC Programs
- Version Control and Change Management for PLC Projects
- Functional Safety Verification and Validation (IEC 61508 and IEC 61511)
- Test Automation with OPC UA and Vendor APIs
- Factory and Site Acceptance Testing
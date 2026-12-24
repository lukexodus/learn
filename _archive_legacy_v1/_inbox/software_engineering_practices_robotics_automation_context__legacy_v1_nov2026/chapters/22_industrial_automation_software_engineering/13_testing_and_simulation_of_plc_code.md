## Testing and Simulation of PLC Code


### Overview

A **Programmable Logic Controller (PLC)** executes a **cyclic scan**: read physical inputs into an image table, execute the user program once, write the output image to physical outputs, then handle communications and housekeeping. Programs are written in the languages of **IEC 61131-3**: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Sequential Function Chart (SFC), and the deprecated Instruction List (IL).

Testing PLC code means gaining evidence, before the code touches real machinery, that it implements its specification, handles abnormal conditions safely, and keeps meeting its timing requirements. **Simulation** supplies that evidence when the physical plant (motors, conveyors, tanks, robots) is unavailable, dangerous, or expensive to use. It does this by replacing the plant, the I/O, or the controller hardware with software or test rigs.

This reference covers:

- the test levels used in industrial automation
- designing PLC code for testability
- unit testing with an xUnit-style framework
- closed-loop plant simulation
- fault injection
- timing analysis
- CI integration
- the tooling landscape
- the safety and fidelity limits of simulation

### Why PLC Testing Differs from General Software Testing

| Characteristic | Consequence for testing |
| --- | --- |
| Tight coupling to physical I/O | Logic cannot be exercised without stimulating inputs and observing outputs; I/O must be abstracted or simulated |
| Cyclic, stateful execution | Behavior depends on history across scans (latches, timers, edge detectors, state machines), so tests must be multi-scan |
| Time-dependent logic (TON, TOF, TP) | Real-time timers make tests slow or flaky unless time is controlled |
| Vendor-specific runtimes and toolchains | Test tooling is often tied to an IDE or runtime; portability is limited |
| Consequences of failure are physical | Injury, equipment damage, product loss; fault handling must be tested as rigorously as normal operation |
| Limited debug and observability on production CPUs | Behavior should be verified off-target where possible |
| Long lifecycles and frequent field changes | Automated regression suites matter more than in short-lived software |

### Terminology

| Term | Meaning |
| --- | --- |
| **MIL** (Model-in-the-Loop) | Controller logic exists as a model (for example Simulink or Stateflow) and is simulated together with a plant model |
| **SIL** (Software-in-the-Loop) | The actual PLC program runs on a soft PLC or vendor simulator, connected to a software plant model |
| **PIL** (Processor-in-the-Loop) | The compiled program runs on the target processor or an equivalent, while the plant stays simulated |
| **HIL** (Hardware-in-the-Loop) | The real PLC CPU and I/O modules are wired to a real-time simulator that emulates sensors and actuators electrically |
| **Virtual commissioning** | Validating the control program against a 3D or behavioral model of the machine before it is built |
| **Digital twin** | A synchronized virtual representation of an asset; for PLC testing, a plant model detailed enough to run closed-loop scenarios |
| **FAT / SAT** | Factory Acceptance Test / Site Acceptance Test, formal customer-witnessed tests at the vendor's site and at the installation site |
| **Regression test** | A repeatable test re-run after every change to detect unintended behavior changes |
| **FMI / FMU** | Functional Mock-up Interface and Functional Mock-up Unit, a standard for packaging simulation models for co-simulation |

### Test Levels

Tests are layered from cheap and fast at the bottom to expensive and realistic at the top.

1. **Static analysis and review.** Coding-guideline checks, unused or uninitialized variables, type and range checks, cross-reference analysis. Runs without executing code.
2. **Unit tests.** One Function Block (FB) or Function at a time, with inputs injected and outputs asserted. Runs in a soft PLC or a vendor simulator.
3. **Integration tests.** Several FBs and an I/O mapping layer tested together with simulated I/O.
4. **Closed-loop system tests (SIL).** The complete program is connected to a plant model, and scenarios are run (normal cycle, faults, restarts).
5. **HIL tests.** The real CPU and I/O hardware, with a simulator providing signals. These expose timing, I/O-filtering, and fieldbus behavior that SIL cannot show.
6. **FAT, SAT, and commissioning tests.** Formal acceptance against the functional specification on real or near-real equipment.

**Key Points**

- Most defects should be caught at levels 1–4, where feedback is fast and failure is harmless.
- Each level adds fidelity and cost; do not skip levels, because the later ones cannot cheaply localize defects.
- Simulation reduces risk but does not replace testing on the real system.

### Design for Testability

Testability is largely decided by how the code is structured. Practical rules:

- **Separate I/O mapping from logic.** Direct hardware addresses (for example `%IX0.0`, `%QW10`) should appear only in one thin mapping layer. Logic FBs take inputs and produce outputs through their interfaces, so a test can drive them without hardware.
- **Avoid global variables in logic FBs.** Hidden shared state makes tests order-dependent.
- **Inject time.** A TON timer reads the runtime clock, so tests that wait for real time are slow and non-deterministic. Passing a monotonic time value into the FB as an input makes timeout behavior testable instantly.
- **Expose state read-only.** Exposing an enumerated state as an output makes assertions precise.
- **Use explicit initialization.** Do not rely on implicit retained values unless the retention behavior is the thing being tested.
- **Abstract devices behind interfaces** (IEC 61131-3 Edition 3 object-oriented extensions, supported by several runtimes). A mock implementation replaces the real valve or drive in tests.

Interface-based mock sketch:

```iecst
INTERFACE I_Valve
METHOD Open
METHOD Close
PROPERTY IsOpen : BOOL   // GET only
END_INTERFACE

FUNCTION_BLOCK FB_MockValve IMPLEMENTS I_Valve
VAR
    bOpen        : BOOL;
    nOpenCalls   : UDINT;   // lets a test assert how often Open was commanded
END_VAR
```

The mock records calls so the test can assert both state and interaction counts.

### Example Unit Under Test: Motor Starter

The following FB is the running example for unit testing. It is a small state machine for a direct-on-line motor starter.

**Specification (abridged)**

- R1: A rising edge on `bStart` while stopped and with no stop request energizes the contactor and enters **Starting**.
- R2: If contactor feedback arrives, the state becomes **Running**.
- R3: If feedback does not arrive within `nStartTimeoutMs`, the state becomes **Faulted** and the contactor is de-energized.
- R4: A stop request in Starting or Running returns to **Stopped**.
- R5: An overload always forces **Faulted**, overriding every other condition.
- R6: Loss of feedback while Running faults the drive.
- R7: A reset returns Faulted to Stopped only if the overload is cleared.

```iecst
{attribute 'qualified_only'}
TYPE E_MotorState :
(
    Stopped  := 0,
    Starting := 1,
    Running  := 2,
    Faulted  := 3
) INT;
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_MotorStarter
VAR_INPUT
    bStart          : BOOL;   // start request (edge-detected inside)
    bStop           : BOOL;   // TRUE = stop requested (NC pushbutton inverted at the I/O layer)
    bReset          : BOOL;   // fault reset request
    bFeedback       : BOOL;   // contactor auxiliary contact
    bOverload       : BOOL;   // TRUE = thermal overload tripped
    nNowMs          : UDINT;  // injected monotonic time in milliseconds
    nStartTimeoutMs : UDINT := 3000;
END_VAR
VAR_OUTPUT
    bContactor : BOOL;
    bFault     : BOOL;
    eState     : E_MotorState := E_MotorState.Stopped;
END_VAR
VAR
    rtStart      : R_TRIG;    // standard rising-edge detector: Q is TRUE for one scan on FALSE->TRUE
    nStartedAtMs : UDINT;
END_VAR

rtStart(CLK := bStart);

IF bOverload THEN
    eState := E_MotorState.Faulted;                 // R5: overload always wins
ELSE
    CASE eState OF
        E_MotorState.Stopped:
            IF rtStart.Q AND NOT bStop THEN
                nStartedAtMs := nNowMs;
                eState := E_MotorState.Starting;    // R1
            END_IF

        E_MotorState.Starting:
            IF bStop THEN
                eState := E_MotorState.Stopped;     // R4
            ELSIF bFeedback THEN
                eState := E_MotorState.Running;     // R2
            ELSIF (nNowMs - nStartedAtMs) >= nStartTimeoutMs THEN
                eState := E_MotorState.Faulted;     // R3
            END_IF

        E_MotorState.Running:
            IF bStop THEN
                eState := E_MotorState.Stopped;     // R4
            ELSIF NOT bFeedback THEN
                eState := E_MotorState.Faulted;     // R6
            END_IF

        E_MotorState.Faulted:
            IF bReset THEN
                eState := E_MotorState.Stopped;     // R7 (overload branch above keeps Faulted)
            END_IF
    END_CASE
END_IF

bContactor := (eState = E_MotorState.Starting) OR (eState = E_MotorState.Running);
bFault     := (eState = E_MotorState.Faulted);
```

State diagram:

```mermaid
stateDiagram-v2
    [*] --> Stopped
    Stopped --> Starting : rising edge of start, no stop
    Starting --> Running : feedback received
    Starting --> Stopped : stop requested
    Starting --> Faulted : feedback timeout
    Running --> Stopped : stop requested
    Running --> Faulted : feedback lost
    Faulted --> Stopped : reset and no overload
    Stopped --> Faulted : overload
    Starting --> Faulted : overload
    Running --> Faulted : overload
```

A note on `nNowMs - nStartedAtMs`: with unsigned arithmetic, the subtraction is normally correct across counter wrap-around, but integer overflow semantics can differ between runtimes, so verify on the target platform.

### Unit Testing with an xUnit-Style Framework

xUnit-style frameworks exist for several runtimes. Open-source **TcUnit** targets Beckhoff TwinCAT 3, and CODESYS offers a Test Manager add-on. The pattern is the same everywhere: an instance of the FB under test, stimulus applied over one or more scans, and assertions on outputs.

The example below follows TcUnit conventions. The method and parameter names (`TEST`, `TEST_FINISHED`, `AssertTrue`, `AssertFalse`) reflect commonly documented TcUnit usage, but signatures can vary between framework versions, so check the installed version's documentation.

```iecst
FUNCTION_BLOCK FB_MotorStarter_Test EXTENDS TcUnit.FB_TestSuite

// Body: the framework runner executes this each PLC cycle.
Test_StartRequestEntersStarting();
Test_FeedbackMovesToRunning();
Test_FeedbackTimeoutBoundary();
Test_OverloadOverridesRunning();
Test_ResetBlockedWhileOverloadActive();
```

Each test method declares a **fresh DUT (device under test) instance** as a method-local variable. Method-local instances are re-initialized on each call in typical implementations, so tests do not leak state into each other.

```iecst
METHOD PRIVATE Test_StartRequestEntersStarting
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('R1: rising start edge enters Starting and energises contactor');
fbDut(bStart := FALSE, nNowMs := 0);      // scan 1: establishes the R_TRIG baseline
fbDut(bStart := TRUE,  nNowMs := 10);     // scan 2: rising edge
AssertTrue(Condition := fbDut.eState = E_MotorState.Starting, Message := 'State must be Starting');
AssertTrue(Condition := fbDut.bContactor,                     Message := 'Contactor must be energised');
TEST_FINISHED();
```

```iecst
METHOD PRIVATE Test_FeedbackMovesToRunning
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('R2: feedback during Starting moves to Running');
fbDut(bStart := FALSE, nNowMs := 0);
fbDut(bStart := TRUE,  nNowMs := 10);
fbDut(bStart := TRUE,  bFeedback := TRUE, nNowMs := 60);
AssertTrue(Condition := fbDut.eState = E_MotorState.Running, Message := 'State must be Running');
TEST_FINISHED();
```

```iecst
METHOD PRIVATE Test_FeedbackTimeoutBoundary
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('R3: timeout faults exactly at the configured limit, not before');
fbDut(bStart := FALSE, nNowMs := 0, nStartTimeoutMs := 3000);
fbDut(bStart := TRUE,  nNowMs := 100);                  // Starting entered at t = 100 ms
fbDut(bStart := TRUE,  nNowMs := 3099);                 // 2999 ms elapsed
AssertTrue(Condition := fbDut.eState = E_MotorState.Starting, Message := 'Must still be Starting at 2999 ms');
fbDut(bStart := TRUE,  nNowMs := 3100);                 // 3000 ms elapsed
AssertTrue(Condition := fbDut.eState = E_MotorState.Faulted,  Message := 'Must be Faulted at 3000 ms');
AssertFalse(Condition := fbDut.bContactor,                    Message := 'Contactor must be de-energised');
TEST_FINISHED();
```

```iecst
METHOD PRIVATE Test_OverloadOverridesRunning
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('R5: overload forces Faulted from Running');
fbDut(bStart := FALSE, nNowMs := 0);
fbDut(bStart := TRUE,  nNowMs := 10);
fbDut(bStart := TRUE,  bFeedback := TRUE, nNowMs := 60);          // Running
fbDut(bStart := TRUE,  bFeedback := TRUE, bOverload := TRUE, nNowMs := 70);
AssertTrue(Condition := fbDut.eState = E_MotorState.Faulted, Message := 'Overload must fault the drive');
AssertFalse(Condition := fbDut.bContactor,                   Message := 'Contactor must drop out');
TEST_FINISHED();
```

```iecst
METHOD PRIVATE Test_ResetBlockedWhileOverloadActive
VAR
    fbDut : FB_MotorStarter;
END_VAR

TEST('R7: reset ignored while overload persists, accepted after it clears');
fbDut(bOverload := TRUE, nNowMs := 0);                  // Faulted
fbDut(bOverload := TRUE, bReset := TRUE, nNowMs := 10);
AssertTrue(Condition := fbDut.eState = E_MotorState.Faulted, Message := 'Reset must be blocked');
fbDut(bOverload := FALSE, bReset := TRUE, nNowMs := 20);
AssertTrue(Condition := fbDut.eState = E_MotorState.Stopped, Message := 'Reset must succeed once cleared');
TEST_FINISHED();
```

**Output** (illustrative only, not literal framework output; exact formatting depends on the tool and version)

```text
Test suite 'FB_MotorStarter_Test'
  PASS  R1: rising start edge enters Starting and energises contactor
  PASS  R2: feedback during Starting moves to Running
  PASS  R3: timeout faults exactly at the configured limit, not before
  PASS  R5: overload forces Faulted from Running
  PASS  R7: reset ignored while overload persists, accepted after it clears
Tests: 5   Passed: 5   Failed: 0
```

### Test Case Specification

Tests should trace to requirements. A table is a useful intermediate artifact, and it maps cleanly onto Given/When/Then.

| ID | Requirement | Given | When | Then |
| --- | --- | --- | --- | --- |
| TC-01 | R1 | Stopped, no stop | `bStart` rises | State Starting, contactor on |
| TC-02 | R1 | Stopped, `bStop` TRUE | `bStart` rises | State stays Stopped |
| TC-03 | R2 | Starting | `bFeedback` TRUE | State Running |
| TC-04 | R3 | Starting, 2999 ms elapsed | One more scan with no feedback | Still Starting |
| TC-05 | R3 | Starting, 3000 ms elapsed | One more scan with no feedback | Faulted, contactor off |
| TC-06 | R5 | Running | `bOverload` TRUE | Faulted |
| TC-07 | R6 | Running | `bFeedback` drops | Faulted |
| TC-08 | R7 | Faulted, overload active | `bReset` TRUE | Stays Faulted |
| TC-09 | R7 | Faulted, overload cleared | `bReset` TRUE | Stopped |

### Coverage and Test Design Techniques

**Structural coverage metrics**

$$C_{stmt} = \frac{N_{stmt,executed}}{N_{stmt,total}} \times 100\%, \qquad C_{branch} = \frac{N_{branch,executed}}{N_{branch,total}} \times 100\%$$

- **Statement coverage** shows each statement ran at least once.
- **Branch (decision) coverage** requires each condition outcome (TRUE and FALSE) to occur for every decision.
- **MC/DC (Modified Condition/Decision Coverage)** requires that each condition be shown to independently affect the decision outcome. For a decision with $n$ independent conditions, MC/DC needs a minimum of $n + 1$ test cases, versus $2^n$ for exhaustive combinations.

Example: the start guard `rtStart.Q AND NOT bStop` has $n = 2$ conditions. MC/DC needs 3 cases, while exhaustive testing needs 4. For a guard with $n = 10$, the difference is 11 versus 1024 cases.

Functional-safety standards (for example IEC 61508) recommend increasingly rigorous structural coverage as the integrity level rises. The specific required metric depends on the standard, the safety integrity level, and the applicable edition, so consult the governing document for the project.

**Black-box techniques that suit PLC logic**

- **Boundary value analysis.** Test just below, at, and just above thresholds, as in TC-04 and TC-05 (timeouts, analog limits, counter limits).
- **State-transition testing.** Cover every transition in the state diagram, and also the invalid or ignored inputs per state (for example, `bStart` while Faulted).
- **Decision tables.** Useful for interlock logic where many input combinations map to permit or inhibit outputs.
- **Equivalence partitioning.** For analog inputs, test representative values in each class: valid, below range, above range, wire-break, and out-of-plausible-rate.
- **Sequence and timing tests.** Verify event ordering and elapsed-time requirements across multiple scans.

**Additional techniques**

- **Mutation testing.** Deliberately alter the code (change `>=` to `>`, remove a `NOT`) and confirm that at least one test fails. A mutation that survives reveals a weak test suite. Mutation tooling for IEC 61131-3 is sparse, so this is often done manually on safety-relevant logic.
- **Property-based testing.** For logic modeled or mirrored in Python, a library such as Hypothesis can generate random input sequences and check invariants such as "the contactor is never on while Faulted".
- **Back-to-back testing.** The same stimulus is applied to a reference model (for example, Simulink) and to the generated or hand-written PLC code. Outputs must match within tolerance.

### Simulation Architectures

```mermaid
flowchart LR
    MIL["MIL: logic model + plant model"] --> SIL["SIL: PLC program on soft PLC + plant model"]
    SIL --> PIL["PIL: compiled code on target processor + plant model"]
    PIL --> HIL["HIL: real PLC and I/O + real-time simulator"]
    HIL --> SITE["Commissioning: real machine"]
```

| Approach | What runs | Strengths | Limitations |
| --- | --- | --- | --- |
| MIL | Models only | Earliest feedback, design exploration | Does not test the real code, compiler, or runtime |
| SIL | Real PLC code in a soft PLC or vendor simulator | Fast, scriptable, CI-friendly, no hardware | Scan timing, I/O behavior, and fieldbus differ from the real CPU |
| PIL | Real code on target CPU, simulated plant over a network | Realistic execution and memory behavior | Needs hardware; I/O path still virtual |
| HIL | Real CPU and I/O modules, signals from a simulator | Exercises real I/O, filtering, timing, and fieldbus | Cost, setup effort, limited scalability |

The architecture below shows how a test harness, a PLC runtime, and a plant model interact in a closed-loop simulation. A scheduler synchronizes them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<title>Closed-Loop PLC Simulation Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Closed-Loop PLC Simulation Architecture (svg_diagram)</text>
<rect x="20" y="70" width="180" height="90" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="110" y="100" text-anchor="middle" fill="#111111" font-weight="bold">Test Harness</text>
<text x="110" y="120" text-anchor="middle" fill="#111111">pytest / Test Manager</text>
<text x="110" y="138" text-anchor="middle" fill="#111111">scenarios + assertions</text>
<rect x="300" y="70" width="180" height="90" rx="6" fill="#e6fcf5" stroke="#0b7285" stroke-width="2" />
<text x="390" y="100" text-anchor="middle" fill="#111111" font-weight="bold">PLC Runtime</text>
<text x="390" y="120" text-anchor="middle" fill="#111111">soft PLC or real CPU</text>
<text x="390" y="138" text-anchor="middle" fill="#111111">program under test</text>
<rect x="580" y="70" width="160" height="90" rx="6" fill="#fff4e6" stroke="#d9480f" stroke-width="2" />
<text x="660" y="100" text-anchor="middle" fill="#111111" font-weight="bold">Plant Model</text>
<text x="660" y="120" text-anchor="middle" fill="#111111">tank, conveyor,</text>
<text x="660" y="138" text-anchor="middle" fill="#111111">robot cell</text>
<rect x="300" y="240" width="180" height="60" rx="6" fill="#f3f0ff" stroke="#6741d9" stroke-width="2" />
<text x="390" y="266" text-anchor="middle" fill="#111111" font-weight="bold">Co-simulation Scheduler</text>
<text x="390" y="284" text-anchor="middle" fill="#111111">scan handshake, time step</text>
<line x1="200" y1="95" x2="300" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="250" y="88" text-anchor="middle" font-size="11" fill="#111111">cmds, faults</text>
<line x1="300" y1="135" x2="200" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="250" y="152" text-anchor="middle" font-size="11" fill="#111111">state, scan ctr</text>
<line x1="480" y1="95" x2="580" y2="95" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="530" y="88" text-anchor="middle" font-size="11" fill="#111111">actuator outputs</text>
<line x1="580" y1="135" x2="480" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="530" y="152" text-anchor="middle" font-size="11" fill="#111111">sensor inputs</text>
<polyline points="110,160 110,270 300,270" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="390" y1="240" x2="390" y2="160" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="400" y="205" font-size="11" fill="#111111">tick / handshake</text>
<polyline points="480,270 660,270 660,160" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="560" y="262" text-anchor="middle" font-size="11" fill="#111111">step plant by dt</text>
</svg>

### Plant Modeling

A plant model needs only enough fidelity to expose the control behavior under test. A common starting point is a first-order or integrator model.

**Tank level (integrator).** For a tank with cross-section area $A$, inflow $q_{in}$, and outflow $q_{out}$:

$$\frac{dh}{dt} = \frac{q_{in} - q_{out}}{A}$$

Explicit Euler discretization with time step $\Delta t$:

$$h_{k+1} = h_k + \frac{\Delta t}{A}\left(q_{in,k} - q_{out,k}\right)$$

**First-order lag (for example, a motor speed or a thermal process).** With time constant $\tau$:

$$\frac{dx}{dt} = -\frac{x}{\tau} + \frac{u}{\tau}$$

Explicit Euler is numerically stable for this system only when $\Delta t < 2\tau$. A common rule of thumb [Inference: a heuristic, not a guarantee] is $\Delta t \le \tau / 10$ for acceptable accuracy.

**Co-simulation step size.** The plant step $\Delta t$ should not exceed the PLC scan time $T_{scan}$ in real-time or HIL setups. Otherwise the plant would change between samples the controller never sees.

For richer plants, complex mechanical or robotic models are typically built in a dedicated tool and exported as FMUs through FMI, then stepped by a co-simulation master.

### Closed-Loop SIL Example with Python

This example uses `pytest` to run a plant model in lockstep with a soft PLC over Modbus TCP, which is supported by common soft PLCs such as OpenPLC and CODESYS runtimes. A **scan counter** written by the PLC program synchronizes the two sides, so the test never relies on `sleep` timing alone.

**Controller under test (behavioral spec).** A pump turns ON below 1.0 m and OFF above 2.0 m (hysteresis). If the level reading is implausible (outside 0–3000 mm), the pump must be OFF.

```python
# test_tank_closed_loop.py
from __future__ import annotations

import os
import time
from dataclasses import dataclass
from typing import Protocol

import pytest
from pymodbus.client import ModbusTcpClient


# ---------- Plant model ----------
@dataclass
class TankPlant:
    area_m2: float = 1.0
    q_in_m3s: float = 0.010    # inflow when pump is on
    q_out_m3s: float = 0.004   # constant demand
    level_m: float = 1.5
    max_level_m: float = 3.0

    def step(self, pump_on: bool, dt: float) -> float:
        q_in = self.q_in_m3s if pump_on else 0.0
        self.level_m += dt * (q_in - self.q_out_m3s) / self.area_m2
        self.level_m = max(0.0, min(self.level_m, self.max_level_m))  # physical tank limits
        return self.level_m


# ---------- PLC link abstraction ----------
class PlcLink(Protocol):
    def write_level_mm(self, value: int) -> None: ...
    def read_pump_cmd(self) -> bool: ...
    def read_scan_counter(self) -> int: ...


class ModbusPlcLink:
    """Illustrative register map; adapt addresses to the runtime in use:
       holding register 0 = level_mm (written by test), holding register 1 = scan counter,
       coil 0 = pump command."""

    def __init__(self, host: str, port: int = 502):
        self._c = ModbusTcpClient(host, port=port)
        if not self._c.connect():
            raise ConnectionError(f"Cannot reach soft PLC at {host}:{port}")
        # pymodbus keyword names for the unit/device id differ across major versions;
        # keep any such argument isolated here so the tests stay version-independent.
        self._kw: dict = {}

    def write_level_mm(self, value: int) -> None:
        self._c.write_register(0, value & 0xFFFF, **self._kw)

    def read_pump_cmd(self) -> bool:
        return bool(self._c.read_coils(0, count=1, **self._kw).bits[0])

    def read_scan_counter(self) -> int:
        return self._c.read_holding_registers(1, count=1, **self._kw).registers[0]

    def close(self) -> None:
        self._c.close()


def wait_for_scan(link: PlcLink, last: int, timeout_s: float = 1.0) -> int:
    t0 = time.monotonic()
    while time.monotonic() - t0 < timeout_s:
        now = link.read_scan_counter()
        if now != last:          # inequality tolerates 16-bit counter wrap-around
            return now
        time.sleep(0.002)
    raise TimeoutError("PLC scan counter did not advance (soft PLC stalled or stopped?)")


def exchange(link: PlcLink, counter: int, level_mm: int) -> tuple[bool, int]:
    """Write an input, then wait for two completed scans.
    The first completed scan may have started before the write landed;
    the second is guaranteed to have evaluated the new value."""
    link.write_level_mm(level_mm)
    counter = wait_for_scan(link, counter)
    counter = wait_for_scan(link, counter)
    return link.read_pump_cmd(), counter


@pytest.fixture
def plc():
    link = ModbusPlcLink(os.environ.get("PLC_HOST", "127.0.0.1"))
    yield link
    link.close()


# ---------- Tests ----------
def test_level_stays_within_hysteresis_band(plc):
    plant = TankPlant(level_m=1.5)
    counter = plc.read_scan_counter()
    levels = []
    for _ in range(1200):                      # 1200 s of simulated time at dt = 1 s
        pump_on, counter = exchange(plc, counter, int(plant.level_m * 1000))
        levels.append(plant.step(pump_on, dt=1.0))
    # Allow overshoot of a few steps' worth of travel past the thresholds.
    assert min(levels) >= 0.97
    assert max(levels) <= 2.03


@pytest.mark.parametrize("bad_mm", [-1, 3001, 65535])
def test_implausible_level_forces_pump_off(plc, bad_mm):
    counter = plc.read_scan_counter()
    pump_on, _ = exchange(plc, counter, bad_mm)
    assert pump_on is False
```

**Important caveats**

- **Time compression.** Stepping the plant 1 s per scan makes the simulation run faster than real time. This is valid only for logic without time dependence. Logic that uses runtime timers (TON/TOF) would not see the compressed time, so either inject time (as in the motor starter) or run in real time.
- **Negative values.** Writing `-1` into a 16-bit register is masked to `0xFFFF` (65535) in the helper above. If the PLC interprets the register as signed `INT`, it reads as −1, but if as `UINT` it reads as 65535. Both are implausible, but the test intent should match the declared type.
- **Library versions.** `pymodbus` APIs and keyword arguments change between releases; adapt the thin link class rather than the tests.

### Fault Injection

Normal-operation tests are not enough. Faults should be injected deliberately and the safe response asserted.

| Fault class | Injection method | Expected controller behavior (typical) |
| --- | --- | --- |
| Stuck-at sensor (frozen value) | Hold input constant while plant changes | Rate-of-change or plausibility alarm |
| Wire break / out of range | Drive analog input below 4 mA equivalent or outside engineering range | Fault flag, outputs to safe state |
| Contactor welded / no feedback | Force feedback TRUE or FALSE contrary to command | Feedback-mismatch fault |
| Communication loss | Stop updating a fieldbus or Modbus input | Watchdog trip, fallback values per design |
| Spurious / bouncing input | Toggle a digital input at a high rate | Debounce filtering prevents repeated actions |
| Power cycle / restart | Cold and warm restart the runtime during each state | Defined initial state, correct retentive handling |
| Simultaneous commands | Start and stop asserted together | Documented priority, usually stop wins |
| Timer or counter limits | Run to near-overflow values | No wrap-around misbehavior |

Restart behavior is a frequent source of defects, because retained variables and initial values differ between cold start, warm start, and download.

### Timing and Scan-Cycle Analysis

The scan time decomposes approximately as:

$$T_{scan} = T_{input} + T_{exec} + T_{output} + T_{comm}$$

For a signal that changes just after the input image is sampled, the worst-case latency from input change to output reaction is approximately:

$$T_{resp,worst} \approx T_{filter} + 2\,T_{scan} + T_{out}$$

where $T_{filter}$ is input filter delay and $T_{out}$ is output hardware delay. With fieldbus I/O, the bus cycle time adds terms on both the input and output side. Actual behavior depends on the task configuration, I/O update mode, and runtime, so treat this as an estimate to be confirmed by measurement.

Simulation consequences:

- Soft PLC scan times are not representative of target hardware, so **timing requirements must be verified on target or in HIL**.
- Scan-time jitter can be measured by recording the scan counter against a high-resolution external clock.
- Test the worst-case path (longest branch, all communications active), not only the average.
- Verify that required reaction times (for example, an emergency stop response) are met with margin over $T_{resp,worst}$.

### Record-and-Replay Regression

Capturing real or simulated I/O traces creates a **golden master** regression suite. Each row is one scan, containing inputs and the expected outputs.

```csv
scan,nowMs,bStart,bStop,bFeedback,bOverload,exp_state,exp_contactor
0,0,0,0,0,0,Stopped,0
1,10,1,0,0,0,Starting,1
2,60,1,0,1,0,Running,1
3,110,1,0,1,1,Faulted,0
```

A replay driver feeds the inputs scan by scan and compares outputs. Differences are reviewed deliberately. An intended behavior change updates the trace, while an unintended one reveals a regression. Traces are strongest as regression protection, but they only reflect the scenarios that were captured, so they do not replace requirement-based tests.

### Static Analysis and Formal Verification

**Static analysis** needs no execution:

- IDE-integrated checks (unused or uninitialized variables, type mismatches, unreachable code, naming rules).
- Coding guidelines such as the **PLCopen Coding Guidelines** and the application guidance in **IEC 61131-8**.
- Cross-reference and complexity metrics to find overly large or deeply nested logic.

**Formal verification** proves properties over all reachable states rather than sampled scenarios:

- **Model checking** translates PLC code to a verifiable model and checks properties written in temporal logic. For example, the safety property "the contactor is never energized while Faulted" is written as:

$$\mathbf{G}\,\left(\mathit{eState} = \mathit{Faulted} \rightarrow \lnot\,\mathit{bContactor}\right)$$

where $\mathbf{G}$ means "globally, at every step".

- CERN's open-source **PLCverif** targets this workflow for several PLC languages. Timed-automata tools such as UPPAAL address timing properties.
- Formal methods face state-space explosion on large programs and need an accurate environment model, so they are typically applied to safety-critical modules rather than whole plants.

### Continuous Integration

Automated pipelines run the cheap, deterministic levels on every commit and gate the expensive ones.

```mermaid
flowchart LR
    A["Commit or pull request"] --> B["Static analysis and lint"]
    B --> C["Compile project"]
    C --> D["Unit tests on soft PLC"]
    D --> E["Closed-loop SIL tests with plant model"]
    E --> F{"All pass?"}
    F -- Yes --> G["Publish artifacts and test report"]
    F -- No --> H["Fail build and report"]
    G --> I["Manual HIL and FAT gate"]
```

Practical considerations:

- **Version control for PLC projects.** Prefer text-based exports (for example PLCopen XML or native text formats) so diffs and merges are meaningful. Binary project files make review difficult.
- **Headless execution.** Several vendors provide scripting or automation interfaces to compile and run tests without the GUI (for example, CODESYS Scripting Engine, Siemens Openness, TwinCAT automation interface, and TcUnit-Runner). Availability and licensing depend on version, so verify against vendor documentation.
- **Self-hosted runners.** Vendor runtimes are often Windows-only and licensed per machine, so CI agents are commonly self-hosted.
- **Test reports.** Export results to JUnit-style XML so standard CI dashboards can display trends.
- **Environment isolation.** A CI soft PLC must never be able to connect to production networks.

### Tooling Landscape

Capabilities, licensing, and product naming change between versions; the table is a starting orientation and should be verified against current vendor documentation.

| Tool or platform | Role |
| --- | --- |
| Siemens S7-PLCSIM / S7-PLCSIM Advanced | Simulates S7-1200/1500 CPUs on a PC; the Advanced variant adds an API and virtual network interfaces |
| Siemens SIMIT, NX Mechatronics Concept Designer | Process and mechatronic plant simulation for virtual commissioning |
| Rockwell Studio 5000 Logix Emulate / FactoryTalk Logix Echo | Emulates Logix controllers on a PC [Unverified: current naming and licensing split between these products] |
| CODESYS Control Win / SoftPLC, Test Manager, Static Analysis | Soft PLC runtime plus testing and analysis add-ons for many vendor platforms built on CODESYS |
| Beckhoff TwinCAT 3 with TcUnit | Runs on PC hardware, so SIL and target runtime are the same product; TcUnit adds xUnit-style tests |
| OpenPLC | Open-source soft PLC with Modbus; convenient for teaching and scripted testing |
| Factory I/O and similar 3D simulators | Virtual machines and process models that connect to PLCs through drivers |
| MATLAB/Simulink with PLC Coder | Model-based design, plant models, and code generation for back-to-back testing |
| PLCverif | Formal verification of PLC programs |
| pytest, Robot Framework, asyncua, pymodbus | Test orchestration and protocol libraries for external scripted tests |

### Virtual Commissioning and Digital Twins in Robotics and Automation

In robot cells and automated lines, the PLC typically coordinates conveyors, robots, safety devices, and cell interlocks. Virtual commissioning connects the real PLC program (SIL or PIL) to a behavioral or 3D model of the cell, so sequence logic, collision zones, and handshakes are checked before the hardware exists.

Typical robot-cell scenarios to verify in simulation:

| Scenario | Check |
| --- | --- |
| Robot-in-home handshake | Conveyor release only after the robot confirms home position |
| Zone interlock | Entry to a shared zone is granted to only one device at a time |
| Gripper fault mid-cycle | Cell enters a safe hold, with recovery path defined |
| Part-presence sensor failure | Sequence halts rather than proceeding blind |
| Operator door open | Motion stops or reduces speed per the risk assessment |
| Restart after emergency stop | Sequence resumes from a defined, safe point only after an explicit reset |

Safety-rated functions (safety PLC logic, light curtains, safe torque off) have their own certified test and validation procedures. Standard simulation does not replace those procedures.

### Safety, Security, and Fidelity Limits

**Safety standards context.** IEC 61508 (general functional safety), IEC 61511 (process industry), ISO 13849-1 and IEC 62061 (machinery), and IEC 62381 (FAT, SAT, and SIT in process automation) place requirements on verification, validation, and documentation. The requirements that apply depend on the application, the required integrity level, and the standard edition.

**Common pitfalls**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating SIL results as proof of field behavior | Timing, I/O, and fieldbus defects remain undetected | Add PIL/HIL tests and FAT/SAT |
| Plant model too ideal (no noise, delay, or backlash) | Controller appears robust but fails in reality | Add sensor noise, transport delay, and actuator limits to models |
| Test hooks left in production code | Simulation inputs reachable on the real machine | Use separate test projects or build configurations; review before release |
| Forced I/O left active after testing | Unexpected machine behavior | Checklist to clear all forces; verify before download |
| Real-time timers in unit tests | Slow, flaky tests | Inject time as an input |
| Order-dependent tests | Intermittent failures | Fresh DUT instance per test |
| Untested restart behavior | Wrong state after power loss | Explicit cold/warm start tests |
| Floating-point comparison with exact equality | False failures | Compare with a tolerance |
| Testing only the happy path | Fault handling unproven | Systematic fault-injection suite |
| Soft PLC connected to production network | Unintended commands to real equipment | Network isolation; distinct IP ranges; access control |

**Security.** Soft PLCs and Modbus or OPC UA test endpoints often run without authentication in lab setups. Do not expose them beyond an isolated test network. Industrial security guidance such as IEC 62443 applies to the real system, not only to production hosts.

**Never test unreviewed code on live equipment.** First-time execution on a real machine should follow documented commissioning procedures, with physical safeguards active.

### Test Readiness Checklist

- Requirements are uniquely identified and each has at least one traceable test.
- I/O mapping is isolated from logic FBs.
- Time is injectable for time-dependent logic.
- Boundary values are tested for every threshold, timeout, and counter.
- Every state transition and every ignored input per state is covered.
- Fault-injection cases exist for each sensor, actuator, and communication path.
- Cold and warm restart behavior is verified.
- Structural coverage meets the target agreed for the project's integrity level.
- Unit and closed-loop tests run automatically in CI.
- Timing requirements are verified on target hardware or HIL, not only in a soft PLC.
- Test hooks and forces are removed or disabled before release builds.
- Results are archived with the exact program version and tool versions.

**Conclusion**

Effective PLC testing combines structure, simulation, and discipline. Code designed for testability (separated I/O, injected time, observable state) makes unit tests cheap. Closed-loop simulation with a plant model exercises control behavior and fault handling long before hardware exists. Timing, I/O fidelity, and safety-rated functions still demand verification on the target system. A layered strategy, automated at the lower levels and gated at the higher ones, gives the best balance of speed, coverage, and confidence.

**Related Topics**

- IEC 61131-3 object-oriented extensions and interfaces for mocking
- Soft PLC deployment and container-based test environments
- OPC UA and Modbus TCP for test harness integration
- FMI/FMU co-simulation and master algorithms
- Model-based design and automatic PLC code generation
- Formal verification with model checking (PLCverif, nuXmv, UPPAAL)
- Functional safety lifecycle (IEC 61508, ISO 13849-1) and safety PLC validation
- Virtual commissioning workflows for robot cells and material handling
- HIL test bench design and real-time simulator selection
- Industrial cybersecurity (IEC 62443) for test and production networks
- Version control and diffing strategies for PLC projects (PLCopen XML)
- Condition monitoring and runtime assertions in deployed PLC programs
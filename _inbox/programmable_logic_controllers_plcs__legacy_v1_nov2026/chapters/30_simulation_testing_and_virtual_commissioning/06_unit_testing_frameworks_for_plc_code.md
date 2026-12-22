## Unit Testing Frameworks for PLC Code


### Overview

A **unit testing framework for PLC code** provides the structure needed to run small, automated, repeatable tests on individual IEC 61131-3 program units (functions, function blocks, methods, and classes). It supplies test organization, assertions, execution control, result collection, and reporting, so that each unit's behavior is verified against its specification without the whole machine or plant.

Unit testing frameworks for general-purpose languages follow the **xUnit** pattern (JUnit, NUnit, pytest). PLC frameworks adapt that pattern to cyclic execution, process-image I/O, and vendor-specific runtimes.

**Key Points**

- A *unit* is the smallest separately testable piece of control logic, such as a debounce block, a scaling function, a motor-starter block, or one state machine.
- Most PLC unit tests must execute on a PLC runtime (a soft PLC, a simulator, or a real CPU), because the IEC 61131-3 code cannot run on a PC without one. A few approaches translate the code to run on the host instead.
- Frameworks differ in where tests are written (in IEC code, in a script, or in a GUI table), where they run, and how results reach a CI system.
- Frameworks do not make code testable. Testability comes from design: separated I/O, injected time, explicit state, and small blocks.
- Unit tests complement, and do not replace, system-level Software in the Loop (SiL) tests, Hardware in the Loop (HiL) tests, and on-site commissioning.

### Core Concepts

| xUnit concept | Meaning | PLC-specific note |
| --- | --- | --- |
| Unit under test (UUT / DUT) | The block or method being tested | Often a function block with internal state, which needs a fresh instance per test |
| Test case | One scenario with a stimulus and an expected result | May span several scans when state or timers matter |
| Test suite | A group of related test cases | Commonly one suite per function block |
| Fixture (setup / teardown) | Code establishing and releasing a known initial state | Usually a re-initialization or a new instance |
| Assertion | A check comparing actual with expected | Typed variants (`BOOL`, `INT`, `REAL` with tolerance, `STRING`, `TIME`) |
| Test runner | The engine that discovers and executes tests | May run in the PLC, in the engineering tool, or on a host |
| Test double | A stand-in for a dependency | Stub, fake, spy, or mock replacing hardware-related blocks |
| Test oracle | The rule deciding what is correct | Should derive from requirements, not from the code |
| Regression suite | The set of tests re-run after each change | The main long-term value of unit testing |

### Why PLC Unit Testing Differs from Desktop Unit Testing

| Constraint | Consequence for frameworks |
| --- | --- |
| Cyclic execution | Tests are executed within scans. State machines and timers need several scans to show their behavior |
| Runtime dependency | Code must run on a PLC runtime or simulator, so a download and a start precede the test |
| Process image I/O | Inputs and outputs change only at defined scan points, so test stimuli must be applied accordingly |
| Time-dependent blocks | Standard timers (`TON`, `TOF`, `TP`) depend on the runtime clock, which slows tests unless time is injected or scaled |
| Fixed memory and static allocation | There are no dynamic test instances, and every test double and test instance is declared up front |
| Vendor-specific toolchains | Each ecosystem has its own project format, build tool, and automation interface |
| Limited debugging and logging in the PLC | Results need explicit transport (an ADS read, an OPC UA read, a log output, or a report file) |
| Proprietary function blocks | Hardware access and technology objects cannot be executed outside the real platform |

### Execution Models

| Model | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| **On-target, tests inside the PLC project** | Test code compiles together with the application and runs in a dedicated task. Assertions execute in the runtime and results are read back | No external dependencies on the PLC side, native language, works with soft PLCs and real CPUs | Test code consumes PLC memory and must be excluded from production builds |
| **Host-driven, tests outside the PLC** | A PC program (Python, C#, or a vendor script) sets inputs, steps or waits, and reads outputs through an API (ADS, OPC UA, a simulator API) | Rich scripting, data-driven tests, easy CI integration | Coupling latency, less deterministic timing, tool-specific adapters |
| **Tool-integrated test engine** | The engineering environment includes the test tooling and automates download, execution, and reporting | Low setup effort, integrated reports | Often licensed, vendor-locked, and tied to tool versions |
| **Host-native execution of translated code** | The ST code is translated or interpreted on a PC (for example via a compiler such as MatIEC that produces C) and tested there with a general-purpose framework | Very fast and trivially parallelizable | The translated runtime may differ from the target in timing, data types, and vendor extensions. [Inference: fidelity depends on how closely the translator matches the target dialect] |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 470" width="820" height="470" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="820" height="470" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">PLC Unit Test Framework Architecture (svg_diagram)</text>
<rect x="20" y="50" width="780" height="120" rx="8" fill="#fdf3e3" stroke="#a76a12" stroke-width="1.5" />
<text x="410" y="72" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Engineering Host / CI Agent</text>
<rect x="40" y="86" width="170" height="64" rx="5" fill="#ffffff" stroke="#a76a12" />
<text x="125" y="108" text-anchor="middle" fill="#1a1a1a">Build and download</text>
<text x="125" y="128" text-anchor="middle" fill="#1a1a1a">(headless CLI / API)</text>
<rect x="240" y="86" width="170" height="64" rx="5" fill="#ffffff" stroke="#a76a12" />
<text x="325" y="108" text-anchor="middle" fill="#1a1a1a">Run control</text>
<text x="325" y="128" text-anchor="middle" fill="#1a1a1a">(start, wait, stop)</text>
<rect x="440" y="86" width="170" height="64" rx="5" fill="#ffffff" stroke="#a76a12" />
<text x="525" y="108" text-anchor="middle" fill="#1a1a1a">Result collection</text>
<text x="525" y="128" text-anchor="middle" fill="#1a1a1a">(ADS / OPC UA / log)</text>
<rect x="640" y="86" width="140" height="64" rx="5" fill="#ffffff" stroke="#a76a12" />
<text x="710" y="108" text-anchor="middle" fill="#1a1a1a">Report</text>
<text x="710" y="128" text-anchor="middle" fill="#1a1a1a">(JUnit XML, HTML)</text>
<rect x="20" y="230" width="780" height="210" rx="8" fill="#eef3f8" stroke="#37506b" stroke-width="1.5" />
<text x="410" y="252" text-anchor="middle" font-weight="bold" fill="#1a1a1a">PLC Runtime (soft PLC, simulator, or real CPU)</text>
<rect x="40" y="270" width="200" height="150" rx="5" fill="#fdecec" stroke="#a33a3a" />
<text x="140" y="292" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Test Runner</text>
<text x="140" y="314" text-anchor="middle" fill="#1a1a1a">Discovers suites</text>
<text x="140" y="334" text-anchor="middle" fill="#1a1a1a">Executes tests in order</text>
<text x="140" y="354" text-anchor="middle" fill="#1a1a1a">Counts pass / fail</text>
<text x="140" y="374" text-anchor="middle" fill="#1a1a1a">Signals "finished"</text>
<rect x="290" y="270" width="200" height="150" rx="5" fill="#e8f4ea" stroke="#2f6b3a" />
<text x="390" y="292" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Test Suites</text>
<text x="390" y="314" text-anchor="middle" fill="#1a1a1a">Setup / teardown</text>
<text x="390" y="334" text-anchor="middle" fill="#1a1a1a">Test cases</text>
<text x="390" y="354" text-anchor="middle" fill="#1a1a1a">Assertions</text>
<text x="390" y="374" text-anchor="middle" fill="#1a1a1a">Test doubles</text>
<rect x="540" y="270" width="240" height="150" rx="5" fill="#f3eefa" stroke="#5a3d82" />
<text x="660" y="292" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Units Under Test</text>
<text x="660" y="314" text-anchor="middle" fill="#1a1a1a">Function blocks, methods, functions</text>
<text x="660" y="334" text-anchor="middle" fill="#1a1a1a">(production code, unchanged)</text>
<text x="660" y="354" text-anchor="middle" fill="#1a1a1a">Device and logic layers</text>
<text x="660" y="374" text-anchor="middle" fill="#1a1a1a">State machines</text>
<line x1="240" y1="345" x2="288" y2="345" stroke="#37506b" stroke-width="1.5" marker-end="url(#ut_arr)" />
<line x1="490" y1="345" x2="538" y2="345" stroke="#37506b" stroke-width="1.5" marker-start="url(#ut_arr)" marker-end="url(#ut_arr)" />
<line x1="125" y1="150" x2="125" y2="230" stroke="#37506b" stroke-width="1.5" marker-end="url(#ut_arr)" />
<text x="135" y="195" font-size="11" fill="#1a1a1a">download</text>
<line x1="325" y1="150" x2="325" y2="230" stroke="#37506b" stroke-width="1.5" marker-start="url(#ut_arr)" marker-end="url(#ut_arr)" />
<text x="335" y="195" font-size="11" fill="#1a1a1a">start / done flag</text>
<line x1="525" y1="230" x2="525" y2="150" stroke="#37506b" stroke-width="1.5" marker-end="url(#ut_arr)" />
<text x="535" y="195" font-size="11" fill="#1a1a1a">verdicts, messages</text>
<line x1="610" y1="118" x2="638" y2="118" stroke="#37506b" stroke-width="1.5" marker-end="url(#ut_arr)" />
<text x="410" y="460" text-anchor="middle" font-size="11" fill="#1a1a1a">Test suites and the runner are excluded from the production build; units under test are not modified.</text>
</svg>

```mermaid
sequenceDiagram
    participant CI as CI agent
    participant ENG as Engineering tool / CLI
    participant RT as PLC runtime
    participant TR as Test runner (in PLC)
    CI->>ENG: Build test configuration
    ENG->>RT: Download application with tests
    CI->>RT: Start runtime
    loop Until done flag is set
        TR->>TR: Execute next test case
        TR->>TR: Evaluate assertions, record verdict
    end
    CI->>RT: Read counters and failure messages
    RT-->>CI: Results
    CI->>CI: Convert to JUnit XML, publish report
    CI->>RT: Stop runtime
```

### Framework Landscape

Tool names, features, licenses, and supported versions change. Verify against current vendor documentation and project repositories before selecting.

| Framework / tool | Ecosystem | Type | Test authoring | Notes |
| --- | --- | --- | --- | --- |
| **TcUnit** | Beckhoff TwinCAT 3 | Open-source xUnit-style library | Structured Text, with test suites as function blocks | Most widely used open-source PLC unit test framework. Supports typed assertions and test result output to the TwinCAT error list and to CI via runner tooling |
| **CODESYS Test Manager** | CODESYS V3 platform and OEM runtimes | Commercial add-on (separate license) | GUI test scripts, IEC Unit Test elements, Python ScriptEngine, test tables or test POUs | The Test Manager supports unit, integration, and system-level tests, and can be launched from the command line for CI use |
| **AxUnit** (SIMATIC AX) | Siemens S7-1500 with SIMATIC AX (VS Code based, `apax` toolchain) | Built-in test framework in the AX toolchain | Structured Text with test attributes | Tests can run on the development PC without a PLC. Targets AX projects and libraries rather than classic TIA Portal projects |
| **TIA Portal Test Suite Advanced** | Siemens TIA Portal | Optional TIA package | Rule sets and configured test cases | Contains a style guide checker and an application test, which is closer to block and application testing with simulation than to xUnit-style code tests |
| **PLCSIM Advanced API harness** | Siemens TIA Portal projects | Custom harness | C#, Python, or other languages via the simulator API | Tests drive a virtual controller from a PC. Needs custom infrastructure |
| **Logix Emulate / Echo with SDK-based scripts** | Rockwell Studio 5000 | Custom harness | Python or .NET using vendor automation interfaces | [Unverified: as of this writing, no widely adopted vendor-native xUnit-style framework is established for Logix. Check current Rockwell offerings] |
| **Community and custom ST libraries** | CODESYS, TwinCAT, and others | Hand-built or community frameworks | Structured Text | Quality and maintenance vary. A minimal self-written framework is practical when dependencies must be zero |
| **Host-native translation** | Any ST dialect supported by a translator | Translator plus a PC test framework | C or Python test code | Speed and CI convenience in exchange for fidelity risk |

#### Selection Criteria

| Question | Why it matters |
| --- | --- |
| Which PLC runtime and version will be targeted? | Frameworks are mostly tied to one platform |
| Can tests run headless in CI? | Required for regression automation |
| Is a license cost acceptable on build agents? | Commercial tools may need one license per agent |
| Does the framework support the OOP features in use (methods, interfaces, properties)? | Testability patterns rely on them |
| How are results exported (JUnit XML, HTML, console log)? | Needed for dashboards and traceability |
| Can individual tests be selected and run in isolation? | Speeds up development feedback |
| What is the maintenance status of the project? | Abandoned tools become a risk when the runtime changes |
| Are assertions available for `REAL` with tolerance, arrays, strings, and `TIME`? | Typical PLC data demands them |
| How are tests excluded from the production build? | Prevents test code from reaching the machine |

```mermaid
flowchart TD
    A["Need automated unit tests for PLC code"] --> B{"Platform"}
    B -- "TwinCAT 3" --> C["TcUnit (open source) plus CI runner tooling"]
    B -- "CODESYS-based runtime" --> D{"License budget for Test Manager?"}
    D -- "Yes" --> E["CODESYS Test Manager with IEC Unit Tests and ScriptEngine"]
    D -- "No" --> F["Minimal ST framework or community library plus host reader"]
    B -- "Siemens S7-1500" --> G{"SIMATIC AX adopted?"}
    G -- "Yes" --> H["AxUnit with apax test"]
    G -- "No (classic TIA Portal)" --> I["PLCSIM Advanced API harness plus TIA Test Suite Advanced"]
    B -- "Rockwell Logix" --> J["Emulate/Echo plus SDK scripts or custom ST harness"]
    B -- "Other" --> K["Vendor simulator plus custom harness, or host-native translation"]
```

### Framework Details

#### TcUnit (Beckhoff TwinCAT 3)

TcUnit is an xUnit-style testing framework distributed as a TwinCAT library with source on GitHub. The TcUnit project documentation covers concepts, a user guide, and a programming example. A companion project, TcUnit-Runner, automated test runs for Jenkins-style CI using xUnit/JUnit XML output. The TcUnit-Runner repository has been archived, with a replacement said to be in the works, so check the TcUnit project pages for the current CI tooling. [github](https://github.com/tcunit/TcUnit-Runner)

**Typical structure**

| Element | Role |
| --- | --- |
| Test suite | A function block that extends the framework's test-suite base block. Each test is a method of this block |
| Test method | Starts with a `TEST('name')` call and ends with `TEST_FINISHED()` (or a named variant). Multi-cycle tests keep running until finished is signaled |
| Assertions | Typed methods such as `AssertEquals_BOOL`, `AssertEquals_INT`, `AssertEquals_REAL` (with a delta), `AssertEquals_STRING`, `AssertTrue`, `AssertFalse`, and array variants |
| Runner call | A single `TcUnit.RUN()` call in a dedicated test program, normally placed in a separate task |
| Result output | Failures appear in the TwinCAT error list and log, and a runner tool can convert them to XML for CI |

Because TcUnit tests can be finished in a later cycle, timers and state machines can be tested in their natural multi-scan form.

**Illustrative test suite for the debounce block used later in this item** (verify exact names, parameter lists, and the way suites are instantiated against the TcUnit version in use):

```pascal
FUNCTION_BLOCK FB_Debounce_Test EXTENDS TcUnit.FB_TestSuite

// Body is empty or calls the test methods, depending on the TcUnit version and setup. See the TcUnit documentation.
```

```pascal
METHOD PRIVATE Rises_After_Debounce_Time
VAR
    fbDut : FB_Debounce;
    i     : INT;
END_VAR

TEST('Rises_After_Debounce_Time');

fbDut.tDebounce := T#50MS;
fbDut.tStep     := T#10MS;
fbDut.xIn       := TRUE;

FOR i := 1 TO 4 DO
    fbDut();
END_FOR
AssertEquals_BOOL(Expected := FALSE, Actual := fbDut.xOut, Message := 'Output must stay FALSE before 50 ms');

fbDut();
AssertEquals_BOOL(Expected := TRUE, Actual := fbDut.xOut, Message := 'Output must rise at 50 ms');

TEST_FINISHED();
```

```pascal
PROGRAM PRG_TEST
VAR
    fbDebounceTests : FB_Debounce_Test;
END_VAR

TcUnit.RUN();
```

**Practices specific to TcUnit-style setups**

- Put the test program in its own PLC task, so that test code and the production tasks are separated.
- Keep test code in a separate library or project that is not part of the production build.
- Compile the same library versions that production uses, and pin the TcUnit version.

#### CODESYS Test Manager

The CODESYS Test Manager is described by its documentation as a framework to run automated tests at several test levels, including unit tests. A unit test is built as a test project containing the code under test plus code that tests it, with the test code written as a test table, a test POU, or a multitest POU, and a test script containing the IEC Unit Test element executes it. The Test Manager can also be called from the command line, which allows continuous integration without starting the CODESYS GUI. [helpme-codesys](https://content.helpme-codesys.com/en/CODESYS%20Test%20Manager/_tm_f_test_manager.html)[helpme-codesys](https://content.helpme-codesys.com/en/CODESYS%20Test%20Manager/_tm_f_test_manager.html)

**Ways to test with the Test Manager**

| Method | Description | Best for |
| --- | --- | --- |
| IEC Unit Test element | Runs test POUs written in IEC code (test table or programmatic test POU). Per community guidance, the Test Manager finds function blocks and programs carrying a `test` attribute | White-box tests of blocks and methods |
| Test actions (compare / write variable, login, start) | A GUI-driven sequence that loads a project, starts it, writes variables, and compares results | Black-box checks of a running application, state machine stepping |
| Monitoring actions | Watch values during execution | Recording and observation |
| ScriptEngine execution (Python) | A Python script performs custom steps | Custom logic, data-driven tests, tool automation |
| Reports | Test reports can be exported, for example as HTML | Documentation and traceability |

**Notes**

- The Test Manager needs a special license, which is relevant when planning CI agents and OEM environments such as ctrlX PLC engineering. [boschrexroth](https://developer.community.boschrexroth.com/t5/user/viewprofilepage/user-id/15760)
- Exact element names, attribute syntax, and assertion functions depend on the Test Manager version. Consult the product help for the "IEC Unit Test" editor and the assertion library.
- Because CODESYS is the basis of many OEM runtimes, tests may need a target-specific application configuration. Confirm whether a soft PLC target is available.

#### SIMATIC AX: AxUnit

SIMATIC AX is a Visual Studio Code–based environment for Structured Text development on Siemens PLCs. Siemens' tutorial material for AX libraries covers the AxUnit testing framework, writing test classes, parameterized tests, and debugging of tests. Tests run through the `apax` command-line toolchain (for example `apax test`), which fits CI usage and runs on the development PC without a PLC, according to the available tutorials. [Unverified: exact command options and report formats can change between AX versions] [github](https://github.com/simatic-ax/standardizer-tutorial-lib)

**Illustrative test class** (attribute names, namespaces, and assertion functions must be checked against the AxUnit documentation for the installed version):

```pascal
USING AxUnit.Assert;

{TestFixture}
CLASS TempController_Test
    VAR PRIVATE
        _dut : TempController;
    END_VAR

    {Test}
    METHOD PUBLIC Heater_On_When_Below_Lower_Threshold
        _dut.Setpoint   := REAL#100.0;
        _dut.Hysteresis := REAL#5.0;
        _dut.Actual     := REAL#94.0;
        _dut.Execute();
        Equal(expected := TRUE, actual := _dut.HeaterOn);
    END_METHOD
END_CLASS
```

Community tutorials point out that AX requires explicit typed literals (for example `REAL#94.0`).

AxUnit is available in the AX toolchain, which applies to AX-based projects. Projects built with the classic TIA Portal editors do not use it directly.

#### TIA Portal Test Suite Advanced and PLCSIM Advanced Harnesses

For classic TIA Portal projects, the practical options are:

| Approach | Description | Limitation |
| --- | --- | --- |
| TIA Portal Test Suite Advanced | An optional package that includes a style guide checker and an application test. The application test executes configured test cases against a simulated controller | Oriented toward configured block and application tests rather than xUnit-style code-level tests |
| PLCSIM Advanced API harness | A PC program (for example C# or Python) uses the simulator API to set inputs, run, and read results | Needs custom infrastructure and licensing for simulation |
| In-PLC test harness blocks | Test FBs call the unit and compare results, driven by a test-mode flag | Must be removed or isolated from production builds |
| Library-based units | Use Siemens' library mechanism and the OB-independent design of FCs and FBs | Organization blocks cannot be called directly by user code, so logic should be moved into callable blocks [siemens](https://cache.industry.siemens.com/dl/files/099/109793099/att_1066552/v1/TIAPortal_TestSuiteAdvanced.pdf) |

#### Rockwell and Other Ecosystems

For Rockwell Studio 5000, emulation products and the automation interfaces of the engineering software allow external scripts to download, run, and read tags, which supports a host-driven approach. [Unverified: availability and scripting interfaces depend on product and version.] B&R, Schneider Electric, Omron, and Mitsubishi provide simulation functions in their engineering tools. Vendor-native unit test frameworks are not universal across them, so teams commonly combine the simulator with a custom harness or with test library packages. Check each vendor's current documentation.

### Designing PLC Code for Unit Testing

Frameworks make testing possible. Design makes it practical.

| Practice | Benefit |
| --- | --- |
| Wrap each device (valve, motor, cylinder) in a function block with a defined interface | The block can be tested alone and replaced by a double |
| Separate **I/O mapping** from logic | Logic blocks receive data via inputs and do not use `%I`/`%Q` addresses |
| Keep functions pure where possible | No hidden state, simple input-to-output assertions |
| **Inject time** as an input (`tStep`, `tNow`) | Tests are deterministic and fast (no real-time waiting) |
| Explicit state (enumerated state, one transition point) | Allows state and transition coverage |
| Expose diagnostic outputs (state number, fault code) | Assertions can target internal behavior precisely |
| Provide an **initialization or reset** input or method | Reaches a known state quickly |
| Minimize global variables | Tests stay isolated and repeatable |
| Hide vendor-specific calls behind wrapper blocks or interfaces | Doubles can replace them in test builds |
| Use interfaces and dependency injection (IEC 61131-3 third edition, where supported) | Real and simulated implementations are swappable |
| Keep methods short, with limited branching | Fewer tests are needed per unit |

**Time injection** is the single most useful pattern. Instead of using a `TON` inside a block, the block receives the elapsed time since its last call:

$$t_{acc,k+1} = t_{acc,k} + \Delta t_{step}$$

In production, $\Delta t_{step}$ is the task cycle time (or the measured cycle time). In tests it is any value, so 5 seconds of behavior are verified in a handful of calls.

### Test Patterns

| Pattern | Description | PLC example |
| --- | --- | --- |
| Arrange–Act–Assert (AAA) | Set up inputs, execute the unit, check outputs | Set `xIn`, call the block N times, assert `xOut` |
| Given–When–Then | Behavior-oriented naming | Given idle state, when Start with part present, then state is Running |
| Multi-scan sequence | A test spans several scans, with checks between them | Step through a state machine one transition at a time |
| Parameterized (table-driven) test | One test body, many data rows | Scaling function over a table of raw and expected values |
| Boundary test | Test at and around limits | Threshold minus, at, and plus one engineering unit |
| Negative test | Invalid inputs and illegal events | Out-of-range analog, command in a forbidden state |
| Fault-injection test | Force sensor or actuator failure through a double | Dead feedback, expecting a timeout fault |
| Property or invariant test | A rule that must always hold | "Both valves are never open together" across a randomized input sequence |
| Characterization (golden master) test | Capture current behavior of legacy code as a safety net before refactoring | Record outputs for a recorded input trace, then compare after refactoring |

#### Test Doubles

| Double | Behavior | PLC use |
| --- | --- | --- |
| Stub | Returns fixed values | A sensor block returning a constant analog value |
| Fake | Simplified but working implementation | A cylinder model moving at a constant speed |
| Spy | Records calls and arguments for later checks | A communication block double counting how many telegrams were sent |
| Mock | Pre-programmed with expectations and verifies them | A valve double that expects exactly one close command |

**Parameterized test with a table** (Structured Text, generic pattern):

```pascal
TYPE ST_ScaleCase :
STRUCT
    iRaw      : INT;
    rExpected : REAL;
END_STRUCT
END_TYPE
```

```pascal
VAR
    aCases : ARRAY[1..5] OF ST_ScaleCase := [
        (iRaw := 0,     rExpected := 0.0),
        (iRaw := 6912,  rExpected := 25.0),
        (iRaw := 13824, rExpected := 50.0),
        (iRaw := 20736, rExpected := 75.0),
        (iRaw := 27648, rExpected := 100.0)];
    i : INT;
END_VAR

FOR i := 1 TO 5 DO
    rActual := F_ScaleToPercent(iRaw := aCases[i].iRaw);
    fbCtx.AssertEqualsReal(aCases[i].rExpected, rActual, 0.01, 'Scale row');
END_FOR
```

Array initialization syntax varies between vendors.

### Example: A Minimal, Dependency-Free Test Framework in Structured Text

A small custom framework is useful when no vendor framework is available, when a runtime has no library support, or for teaching. The example below uses the IEC 61131-3 third-edition object-oriented extensions (methods on function blocks), which are supported by CODESYS and TwinCAT, among others. Syntax details such as string handling and method declaration can differ slightly between environments.

**Unit under test: a debounce block with injected time**

```pascal
FUNCTION_BLOCK FB_Debounce
VAR_INPUT
    xIn       : BOOL;
    tDebounce : TIME := T#50MS;    // Required stable time before the output follows
    tStep     : TIME;              // Time since the previous call (injected)
END_VAR
VAR_OUTPUT
    xOut      : BOOL;
END_VAR
VAR
    tAcc      : TIME;
END_VAR

IF xIn <> xOut THEN
    tAcc := tAcc + tStep;
    IF tAcc >= tDebounce THEN
        xOut := xIn;
        tAcc := T#0S;
    END_IF;
ELSE
    tAcc := T#0S;
END_IF;
```

**Assertion collector**

```pascal
FUNCTION_BLOCK FB_TestContext
VAR_OUTPUT
    iAsserts      : INT;
    iFailed       : INT;
    sFirstFailure : STRING(120);
END_VAR
```

```pascal
METHOD AssertTrue
VAR_INPUT
    xCondition : BOOL;
    sMessage   : STRING(100);
END_VAR

iAsserts := iAsserts + 1;
IF NOT xCondition THEN
    iFailed := iFailed + 1;
    IF sFirstFailure = '' THEN
        sFirstFailure := sMessage;
    END_IF;
END_IF;
```

```pascal
METHOD AssertEqualsBool
VAR_INPUT
    xExpected : BOOL;
    xActual   : BOOL;
    sMessage  : STRING(100);
END_VAR

THIS^.AssertTrue(xCondition := (xExpected = xActual), sMessage := sMessage);
```

**Test suite for the debounce block**

```pascal
FUNCTION_BLOCK FB_Debounce_Tests
VAR_INPUT
    xRun : BOOL;                 // Rising edge starts the suite
END_VAR
VAR_OUTPUT
    xDone         : BOOL;
    iAsserts      : INT;
    iFailed       : INT;
    sFirstFailure : STRING(120);
END_VAR
VAR
    fbCtx  : FB_TestContext;
    rtRun  : R_TRIG;
END_VAR

rtRun(CLK := xRun);
IF rtRun.Q THEN
    xDone := FALSE;
    THIS^.T01_Short_Pulse_Is_Ignored();
    THIS^.T02_Rises_At_Debounce_Time();
    THIS^.T03_Falls_At_Debounce_Time();
    THIS^.T04_Glitch_Resets_Accumulation();
    THIS^.T05_Zero_Debounce_Follows_Immediately();
    iAsserts      := fbCtx.iAsserts;
    iFailed       := fbCtx.iFailed;
    sFirstFailure := fbCtx.sFirstFailure;
    xDone := TRUE;
END_IF;
```

```pascal
METHOD T01_Short_Pulse_Is_Ignored
VAR
    fbDut : FB_Debounce;         // Re-initialized on every call because it is a method-local instance
    i     : INT;
END_VAR

fbDut.tDebounce := T#50MS;
fbDut.tStep     := T#10MS;

fbDut.xIn := TRUE;
FOR i := 1 TO 3 DO fbDut(); END_FOR      // 30 ms high
fbDut.xIn := FALSE;
FOR i := 1 TO 10 DO fbDut(); END_FOR

fbCtx.AssertEqualsBool(FALSE, fbDut.xOut, 'T01: 30 ms pulse must not pass');
```

```pascal
METHOD T02_Rises_At_Debounce_Time
VAR
    fbDut : FB_Debounce;
    i     : INT;
END_VAR

fbDut.tDebounce := T#50MS;
fbDut.tStep     := T#10MS;
fbDut.xIn       := TRUE;

FOR i := 1 TO 4 DO fbDut(); END_FOR
fbCtx.AssertEqualsBool(FALSE, fbDut.xOut, 'T02a: not yet at 40 ms');

fbDut();                                  // 50 ms reached
fbCtx.AssertEqualsBool(TRUE, fbDut.xOut, 'T02b: rises at exactly 50 ms');
```

```pascal
METHOD T03_Falls_At_Debounce_Time
VAR
    fbDut : FB_Debounce;
    i     : INT;
END_VAR

fbDut.tDebounce := T#50MS;
fbDut.tStep     := T#10MS;
fbDut.xIn       := TRUE;
FOR i := 1 TO 5 DO fbDut(); END_FOR       // Output is now TRUE

fbDut.xIn := FALSE;
FOR i := 1 TO 4 DO fbDut(); END_FOR
fbCtx.AssertEqualsBool(TRUE, fbDut.xOut, 'T03a: still TRUE at 40 ms low');

fbDut();
fbCtx.AssertEqualsBool(FALSE, fbDut.xOut, 'T03b: falls at 50 ms low');
```

```pascal
METHOD T04_Glitch_Resets_Accumulation
VAR
    fbDut : FB_Debounce;
    i     : INT;
END_VAR

fbDut.tDebounce := T#50MS;
fbDut.tStep     := T#10MS;

fbDut.xIn := TRUE;
FOR i := 1 TO 4 DO fbDut(); END_FOR       // 40 ms accumulated
fbDut.xIn := FALSE;
fbDut();                                  // One glitch scan resets the accumulation
fbDut.xIn := TRUE;
FOR i := 1 TO 4 DO fbDut(); END_FOR       // 40 ms again, never 50 ms in a row

fbCtx.AssertEqualsBool(FALSE, fbDut.xOut, 'T04: glitch must reset the timer');
```

```pascal
METHOD T05_Zero_Debounce_Follows_Immediately
VAR
    fbDut : FB_Debounce;
END_VAR

fbDut.tDebounce := T#0MS;
fbDut.tStep     := T#10MS;
fbDut.xIn       := TRUE;
fbDut();

fbCtx.AssertEqualsBool(TRUE, fbDut.xOut, 'T05: zero debounce follows at once');
```

**Test program (placed in its own task and excluded from production)**

```pascal
PROGRAM PRG_UnitTests
VAR
    fbDebounceTests : FB_Debounce_Tests;
    xStartTests     : BOOL;    // Set by the host script or the engineering tool
END_VAR

fbDebounceTests(xRun := xStartTests);
```

**Notes**

- Because the debounce test steps simulated time ($\Delta t_{step}$ = 10 ms per call) and not real time, the whole suite runs within one scan.
- Locals of type function block in methods are re-initialized on each call in common IEC 61131-3 implementations, which gives every test a fresh instance. [Inference: confirm this behavior for the target compiler, and use an explicit reset method if it does not hold.]
- The host (a CI script) sets `xStartTests`, waits for `xDone`, then reads `iAsserts`, `iFailed`, and `sFirstFailure`.

**Output**

| Test | Assertions | Expected verdict (correct implementation) |
| --- | --- | --- |
| T01 Short pulse is ignored | 1 | Pass |
| T02 Rises at debounce time | 2 | Pass |
| T03 Falls at debounce time | 2 | Pass |
| T04 Glitch resets accumulation | 1 | Pass |
| T05 Zero debounce follows immediately | 1 | Pass |
| **Summary** | `iAsserts = 7`, `iFailed = 0` | Pass |

**Mutation check.** If the comparison `tAcc >= tDebounce` is mutated to `tAcc > tDebounce`, T02b fails (the output rises only on the sixth call, not on the fifth), so the mutant is killed by the boundary test. If T02 had only tested after 10 calls, this mutation would have survived.

### Host-Driven Test Runner Example (Python)

A host script can orchestrate the on-target tests above for CI. The example uses a generic adapter interface. Replace the adapter with the vendor's API (for example ADS for TwinCAT or OPC UA for CODESYS and Siemens), and adapt NodeIds or symbol names.

```python
"""run_plc_unit_tests.py - start in-PLC tests, wait, collect results, write JUnit XML (illustrative)."""
import sys
import time
import xml.etree.ElementTree as ET


class PlcAdapter:
    """Replace with an ADS or OPC UA implementation."""
    def read(self, symbol): raise NotImplementedError
    def write(self, symbol, value): raise NotImplementedError


def run_suite(plc, suite_prefix, timeout_s=30.0):
    plc.write(f"{suite_prefix}.xRun", False)
    time.sleep(0.2)
    plc.write(f"{suite_prefix}.xRun", True)          # rising edge starts the suite

    deadline = time.monotonic() + timeout_s
    while time.monotonic() < deadline:
        if plc.read(f"{suite_prefix}.xDone"):
            return {
                "asserts": int(plc.read(f"{suite_prefix}.iAsserts")),
                "failed": int(plc.read(f"{suite_prefix}.iFailed")),
                "first_failure": str(plc.read(f"{suite_prefix}.sFirstFailure")),
            }
        time.sleep(0.1)
    raise TimeoutError(f"Suite {suite_prefix} did not finish in {timeout_s} s")


def write_junit(path, suite_name, result):
    suite = ET.Element("testsuite", name=suite_name,
                       tests=str(result["asserts"]), failures=str(result["failed"]))
    case = ET.SubElement(suite, "testcase", classname=suite_name, name="aggregate")
    if result["failed"]:
        fail = ET.SubElement(case, "failure", message=result["first_failure"])
        fail.text = f'{result["failed"]} of {result["asserts"]} assertions failed'
    ET.ElementTree(suite).write(path, encoding="utf-8", xml_declaration=True)


if __name__ == "__main__":
    plc = PlcAdapter()                                # Instantiate a real adapter here
    res = run_suite(plc, "PRG_UnitTests.fbDebounceTests")
    write_junit("reports/debounce.xml", "FB_Debounce_Tests", res)
    sys.exit(1 if res["failed"] else 0)
```

A better report lists each test case separately. The aggregate form shown here keeps the example short.

### Continuous Integration

```mermaid
flowchart LR
    A["Commit / pull request"] --> B["Static analysis and naming checks"]
    B --> C["Headless build of test configuration"]
    C --> D["Download to soft PLC or simulator"]
    D --> E["Run unit tests"]
    E --> F["Collect results and convert to JUnit XML"]
    F --> G{"All tests passed?"}
    G -- "No" --> H["Fail build, notify author"]
    G -- "Yes" --> I["Build production configuration without test code"]
    I --> J["Archive artifacts and tag baseline"]
```

| Pipeline design point | Guidance |
| --- | --- |
| Build separation | Test and production build configurations come from the same source. Test code lives in a separate project, library, or task |
| Target safety | Download only to virtual or loopback targets. Scripts should verify the target address and refuse real controllers |
| Speed | Run unit tests on every commit. Reserve longer system and HiL tests for nightly or pre-merge pipelines |
| Parallelism | Use isolated runtime instances (unique ports or addresses), subject to licensing |
| Determinism | Fail the build on flaky tests, and fix the flakiness (usually timing dependencies or shared state) |
| Reporting | Publish JUnit XML and keep tool versions together with results |
| Artifact retention | Store source revision, tool versions, test results, and the built project together |

### Test Adequacy Metrics

| Metric | Definition | Remarks |
| --- | --- | --- |
| Statement coverage | $C_{stmt} = \dfrac{N_{executed}}{N_{total}} \times 100\%$ | Weakest structural criterion |
| Branch coverage | Fraction of decision outcomes taken | Common minimum target |
| MC/DC | Each condition shown to independently change the decision | Needs at least $n+1$ cases for $n$ conditions, versus $2^n$ exhaustive cases |
| State and transition coverage | Fraction of states and transitions exercised | Natural for PLC state machines |
| Requirement coverage | $C_{req} = \dfrac{N_{req,tested}}{N_{req,total}} \times 100\%$ | Needs tagged test cases with requirement IDs |
| Mutation score | $MS = \dfrac{N_{killed}}{N_{total} - N_{equivalent}} \times 100\%$ | Measures how strong the assertions are |

The minimum number of test paths for branch coverage relates to the cyclomatic complexity $V(G)$, which for a single-entry, single-exit unit is

$$V(G) = E - N + 2$$

where $E$ is the number of edges and $N$ the number of nodes of the control flow graph. A simple count is $V(G) = D + 1$ with $D$ the number of binary decision points. A unit with $V(G) = 8$ needs at least 8 independent paths to be fully exercised.

For an interlock with 6 conditions, MC/DC needs at least 7 test cases, while exhaustive testing needs $2^6 = 64$.

High coverage shows that code was executed, not that assertions were meaningful. Automated code-coverage tooling for IEC 61131-3 is limited and vendor-dependent. [Inference: many projects track state, requirement, and manual branch coverage instead of instrumented line coverage.]

**Suite duration** with $n$ tests, each needing $s_i$ scans of cycle time $T_{cyc}$ on the target, is approximately

$$T_{suite} \approx T_{setup} + T_{cyc}\sum_{i=1}^{n} s_i$$

With time injection, $s_i$ is small. With real timers, $s_i T_{cyc}$ approaches the real timer duration, which explains why real timers make suites slow.

### Frameworks in the Test Hierarchy

| Level | Typical scope | Typical tooling | Relative count |
| --- | --- | --- | --- |
| Unit | One function, block, or method | TcUnit, Test Manager IEC Unit Test, AxUnit, custom ST framework | Many, fast |
| Component / integration | A state machine with its device blocks | Same frameworks with simple fakes | Moderate |
| System (SiL) | Entire program and plant model | Simulator plus harness | Few, slower |
| System (HiL) | Real CPU against simulated plant | HiL bench | Fewest, most expensive |
| Site | Real machine | Commissioning procedures | Required for wiring and safety validation |

### Standards and Regulatory Context

| Standard | Relevance |
| --- | --- |
| IEC 61131-3 | Language definition, including the OOP extensions used by most frameworks (methods, interfaces) |
| IEC 61508-3 | Software verification expectations in functional safety, including unit-level testing at higher integrity levels |
| IEC 61511 | Process-industry safety instrumented systems |
| ISO 13849-1 and IEC 62061 | Machinery safety control systems |
| ISO/IEC/IEEE 29119 | General software testing processes and documentation |
| GAMP 5 | Validation of automated systems in regulated industries |
| IEC 62443 series | Industrial cybersecurity, applicable to test infrastructure and CI agents |

Tool qualification and the acceptability of unit test results as formal verification evidence depend on the applicable standard, the integrity level, and the assessor. [Inference: confirm the tool qualification approach with the project's safety assessor before using a framework's results in a compliance argument.]

### Best Practices

- **Test the production code.** Keep test code in separate, removable units, and verify with a project comparison before any production download.
- **Write tests from requirements.** Derive expected values from the specification, not by copying the code's logic.
- **Inject time and I/O.** Avoid real timers and hardware addresses inside units.
- **One behavior per test**, with names that describe the behavior (for example `Rises_After_Debounce_Time`).
- **Cover boundaries and negatives**, not only the normal case.
- **Keep tests independent.** Each test starts from a known state, and test order must not matter.
- **Pin versions** of the framework, the PLC runtime, and the engineering tool, and record them in each report.
- **Automate early**, and make the suite fast enough to run on every commit.
- **Use mutation checks** (even manual ones) to confirm that assertions detect changes.
- **Review test code** like production code. Wrong expected values create false confidence.
- **Document the boundary of the unit tests**: state what is stubbed and what is left to SiL, HiL, and site tests.
- **Protect test infrastructure.** CI agents and test projects contain full machine logic and should follow the organization's security policy.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Test code left in the production build | Unexpected behavior or wasted memory on the machine | Separate projects, tasks, or libraries, and project comparison before download |
| Real-time timers in unit tests | Slow and flaky suites | Time injection or scaled clocks shared by code and test |
| Shared global state between tests | Order-dependent failures | Fresh instances per test, explicit reset |
| Assertions that mirror the implementation | Same mistake in code and test | Derive expectations from requirements and independent calculations |
| Floating-point equality checks | False failures | Use assertions with a tolerance for `REAL` and `LREAL` |
| Untestable monolithic blocks | Few meaningful tests | Refactor into smaller blocks with explicit interfaces |
| Over-reliance on coverage numbers | Weak tests that execute code without checking it | Add mutation testing and requirement coverage |
| Unmaintained community libraries | Breaks with new runtime versions | Check maintenance status, pin versions, and keep a fallback |
| Tests that need hardware | Slow, non-parallel execution | Use doubles for device blocks, and reserve hardware for HiL |
| Treating unit-test success as machine validation | Missed wiring, timing, and safety issues | Follow with SiL, HiL, and site acceptance tests |
| Tool or runtime upgrades without re-running the baseline | Silent behavior changes | Re-run the full regression suite after every tool or firmware change |
| Ignoring vendor documentation differences | Wrong attribute or assertion usage | Verify syntax against the product help for the installed version |

**Conclusion**

Unit testing frameworks for PLC code bring the discipline of xUnit-style testing to cyclic, vendor-specific control software. The landscape is fragmented: TcUnit serves TwinCAT, the CODESYS Test Manager serves the CODESYS ecosystem commercially, AxUnit serves SIMATIC AX projects, classic TIA Portal and Logix projects usually rely on simulator-based harnesses, and small custom frameworks fill the gaps. Whatever the framework, the quality of the result depends on testable design (separated I/O, injected time, explicit state), requirement-derived assertions, fresh state for each test, automated execution in CI, and a clear statement of what unit tests cannot prove. Unit tests form the fast, broad base of the verification pyramid, with SiL, HiL, and on-site commissioning verifying the integrated system, the hardware, and the safety functions.

**Related Topics**

- Software in the Loop testing and virtual controllers
- Hardware in the Loop testing and bench design
- Designing testable function blocks and interfaces in IEC 61131-3
- Test doubles and dependency injection with interfaces in Structured Text
- Test-driven development for PLC programming
- Static code analysis and coding standards for PLC projects
- Mutation testing and test-suite quality metrics
- CI/CD pipelines and version control for automation projects
- JUnit XML reporting and test result dashboards
- Formal verification and model checking of PLC programs
- Tool qualification and unit testing evidence for functional safety
- Test data management and requirement traceability
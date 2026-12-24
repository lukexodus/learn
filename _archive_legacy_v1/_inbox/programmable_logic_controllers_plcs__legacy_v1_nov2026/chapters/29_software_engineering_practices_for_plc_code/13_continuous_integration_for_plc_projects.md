## Continuous Integration for PLC Projects


### Overview

**Continuous Integration (CI)** is the practice of merging every developer's changes into a shared mainline frequently, with each merge automatically triggering a repeatable pipeline of builds, checks, and tests. The pipeline gives fast, objective feedback on whether the change is safe to keep.

In software generally, CI is mature and well tooled. PLC projects face extra obstacles:

- Proprietary, often binary project formats.
- Engineering tools that are GUI-centric and Windows-based.
- Hardware dependency and real-time scan behavior.
- Safety and regulatory obligations.
- Equipment lifecycles measured in decades.

CI for PLC projects adapts the same principles to this context. It automates what can be automated (text exports, static analysis, compilation, unit tests, simulation) and keeps deliberate human gates for anything that touches real equipment.

**Key Points**

- The goal of CI is **fast, repeatable feedback** on every change, not automatic deployment to production machines.
- CI is only as strong as its inputs. Projects need **version control**, ideally with text-based source or exports that can be diffed and reviewed.
- A PLC pipeline typically includes: source validation, static analysis, build or compile check, unit tests, simulation-based integration tests, packaging, and reporting.
- Many vendor tools require a licensed Windows installation, so PLC CI usually runs on **self-hosted runners** rather than generic cloud runners.
- Automatic deployment to a **test bench or simulator** is reasonable. Deployment to **production controllers** should stay behind formal approval and human execution.
- Tool capabilities (command-line access, automation APIs, headless operation, licensing for unattended use) vary by vendor and version, so verify them before designing the pipeline.
- Tests that pass vacuously (zero tests executed) are a serious failure mode, so pipelines should enforce a minimum test count.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Continuous Integration (CI)** | Frequent merging of changes into a shared branch, each verified by an automated pipeline. |
| **Continuous Delivery (CDe)** | Keeping the mainline always in a releasable state, with deployment as a deliberate, usually manual, decision. |
| **Continuous Deployment** | Automatically deploying every passing change to production. Rarely appropriate for PLC-controlled processes. |
| **Pipeline** | An ordered set of automated stages triggered by an event such as a commit or merge request. |
| **Job / Stage** | A single unit of work within a pipeline, and a group of jobs that run at the same point in the pipeline. |
| **Runner / Agent** | The machine that executes pipeline jobs. For PLCs, often a Windows host with the vendor engineering software installed. |
| **Artifact** | A file produced by a job and retained, such as a compiled project, release package, or test report. |
| **Quality Gate** | A pass/fail condition that must be met before a change can proceed, such as zero failing tests or no new lint violations. |
| **Static Analysis** | Examination of source code without executing it, to find defects, rule violations, or style problems. |
| **Unit Test** | An automated test of a small isolated piece of logic, such as one function block, with defined inputs and expected outputs. |
| **Software-in-the-Loop (SIL)** | Running the actual PLC program on a software-simulated controller. |
| **Hardware-in-the-Loop (HIL)** | Running the program on real controller hardware connected to a simulated plant or I/O. |
| **Test Double (stub, mock, fake)** | A substitute for a real dependency, such as simulated I/O or a controllable clock, used to isolate logic under test. |
| **PLCopen XML** | An XML interchange format defined by PLCopen for IEC 61131-3 programs. Vendor support and fidelity vary. |
| **JUnit XML** | A widely supported test-report format that most CI servers can read and display. |
| **Version Control** | A system (commonly Git) that records the history of source files and supports branching, review, and tagging. |
| **Baseline** | A formally approved, versioned snapshot of the project that serves as a reference point for later changes. |
| **Management of Change (MOC) / Change Management** | The controlled process of requesting, assessing, approving, implementing, and recording modifications, which pipelines should support rather than bypass. |

---

### Why PLC CI Differs from Conventional Software CI

| Challenge | Effect on CI | Typical Response |
| --- | --- | --- |
| **Proprietary or binary project files** | Poor diffs, difficult merges, hard to review | Use text-based source or exports (e.g., Structured Text sources, PLCopen XML, vendor text formats), file locking, and modular libraries |
| **GUI-centric engineering tools** | Headless builds can be hard | Use vendor command-line interfaces, scripting engines, or automation APIs where they exist |
| **Licensing** | Tools may need licenses, dongles, or interactive sessions | Dedicated, licensed build machines. Confirm that licensing permits unattended or virtualized use |
| **Hardware dependency** | Tests need I/O, fieldbus, and process behavior | Simulation, virtual controllers, and process models, with HIL benches for higher-level tests |
| **Real-time scan execution** | Behavior depends on cycles and timers | Design logic for testability, inject time, run deterministic scan-based tests |
| **Safety and regulatory scope** | Some code cannot be changed freely | Protected paths, mandatory reviewers, independent verification, and retained evidence |
| **Long lifecycles** | Tool and library versions drift over years | Pin versions, archive build environments, and record them in release manifests |
| **Consequences of failure** | A bad deployment can harm people or equipment | Separate "verified" from "deployed", with human approval for production |

---

### CI Pipeline Architecture

```mermaid
flowchart LR
    A["Commit / Merge Request"] --> B["Validate Source and Export"]
    B --> C["Static Analysis and Lint"]
    C --> D["Build / Compile Check"]
    D --> E["Unit Tests"]
    E --> F["Simulation Integration Tests"]
    F --> G["Package Release Artifact"]
    G --> H["Publish Reports and Metrics"]
    H --> I{"Merge Approved?"}
    I -- "Yes" --> J["Tag Baseline on Mainline"]
    I -- "No" --> K["Rework"]
    J --> L["Deploy to Test Bench (automatic)"]
    L --> M["Production Deployment (manual, approved)"]
```

#### Pipeline Stages in Detail

| Stage | Purpose | Typical Checks | Fails the Pipeline When |
| --- | --- | --- | --- |
| **Validate source** | Confirm that the repository is complete and well formed | Required files present, project exports parse, library versions match the lock list, commit references a change ID | Missing file, malformed export, unpinned library, missing change reference |
| **Static analysis** | Find defects without running code | Naming rules, forbidden constructs, unused variables, complexity thresholds, unreachable code, unsafe type conversions | New rule violation above threshold |
| **Build / compile** | Prove the project compiles for the target | Full compile or "check all objects" for each target controller | Any compile error. Warnings may be gated by policy |
| **Unit tests** | Verify logic in isolation | Function block behavior, boundary conditions, state machines, scaling math | Any failing test, or fewer tests executed than the minimum |
| **Integration tests (simulation)** | Verify interaction between modules, I/O, and a plant model | Start-up sequences, interlocks, alarm handling, communication loss | Any failed scenario |
| **Cross-consistency checks** | Detect mismatches between artifacts | PLC tags versus HMI tag list, alarm database, historian tags | Tag referenced but not defined, or type mismatch |
| **Package** | Create a traceable release candidate | Archive, manifest, checksums, release notes, tool versions | Package incomplete or checksum mismatch |
| **Report** | Make results visible and retained | JUnit XML, lint reports, coverage summary, build logs | Report not produced |
| **Deploy to test bench** | Exercise the package on representative hardware | Download to bench controller, smoke tests | Download or smoke test fails |

Stages should be ordered from cheapest and fastest to most expensive, so developers get early feedback on most problems.

---

### Prerequisites: Making a PLC Project CI-Ready

#### 1. Put Everything Under Version Control

Include the controller program, hardware and network configuration, HMI/SCADA project and tag database, drive and device parameter sets, library references, test code, pipeline definitions, and documentation. Generated build output should be excluded from the repository and kept as pipeline artifacts.

#### 2. Prefer Diffable Source

| Approach | Description | Considerations |
| --- | --- | --- |
| **Native text formats** | Some platforms store sources as text files (for example, certain IEC 61131-3 environments store Structured Text or XML sources). | Best for review and merging. Verify that merge results still open correctly. |
| **Scripted export** | A job exports the project to text (such as PLCopen XML or vendor XML) after each change. | Export fidelity varies. Not all features survive a round trip. |
| **Binary project plus compare tool** | The native binary is stored and a vendor compare tool is used for review. | Hard to automate. Use file locking and small, modular projects. |
| **External source files** | Logic written as external text source and imported during build. | Works well where the vendor supports source import. Keep a single source of truth. |

Treat exported files as **generated artifacts** unless the process explicitly defines them as the source of truth. Otherwise engineers may edit both versions and diverge.

#### 3. Modularize

Small, well-defined function blocks and libraries with clear interfaces are testable, reviewable, and mergeable. Large monolithic programs defeat unit testing and generate merge conflicts.

#### 4. Make Logic Testable by Design

- Keep business logic in function blocks that take inputs and produce outputs, separate from I/O mapping code.
- Avoid direct reads and writes of physical I/O inside logic blocks. Pass values through interfaces or parameters.
- Isolate time. Provide elapsed time as an input, or use a replaceable clock, so tests do not wait for real timers.
- Avoid hidden dependencies on global state. Pass data explicitly or reset it in test setup.
- Use interfaces or abstract function block types (where the platform supports them) so that real devices can be replaced by fakes.

#### 5. Pin the Toolchain

Record the exact engineering software version, runtime or firmware version, compiler options, and library versions. The same source built with different tool versions may give different results, so the toolchain is part of the build input.

---

### Recommended Repository Layout



```
plc-line3/
├── src/
│   ├── POUs/              # programs, function blocks, functions
│   ├── DUTs/              # structures, enumerations
│   ├── GVLs/              # global variable lists
│   └── tasks/             # task and cycle-time configuration
├── hw/                    # hardware and network configuration exports
├── hmi/                   # HMI/SCADA project and tag database
├── libs/
│   └── libraries.lock     # pinned library names and versions
├── tests/
│   ├── unit/              # function block test programs
│   ├── integration/       # simulation scenarios (e.g., pytest)
│   └── models/            # plant or process models for simulation
├── ci/
│   ├── lint.py
│   ├── build.ps1          # wrapper around the vendor CLI or API
│   ├── run_unit_tests.ps1
│   ├── gate_junit.py
│   └── package.py
├── docs/
├── CODEOWNERS             # mandatory reviewers for protected paths
├── .gitignore             # excludes build output
└── .gitlab-ci.yml         # or equivalent pipeline definition
```

Wrapping vendor tools in scripts under `ci/` keeps the pipeline definition vendor-neutral and lets developers run the same steps locally.

---

### Vendor and Tool Landscape

Capabilities below are indicative. Automation interfaces, licensing for unattended use, and supported features change between versions, so confirm each point in current vendor documentation.

| Platform | Commonly Used Automation Hooks | Notes |
| --- | --- | --- |
| **Siemens (TIA Portal)** | TIA Portal Openness (.NET API) for scripting project operations, import/export, and compile. PLCSIM Advanced for simulation. Version Control Interface for external VCS integration. SIMATIC AX for text-based, code-first development. | Openness requires a licensed TIA Portal installation on the runner, and some operations may need an interactive session [Unverified for specific versions]. |
| **Rockwell Automation (Studio 5000 Logix Designer)** | Logix Designer SDK for scripting project operations. L5X/L5K exports for text-based diffing. Emulation products for simulation. | SDK availability, language bindings, and supported operations depend on the version and license. |
| **Beckhoff (TwinCAT 3)** | TwinCAT Automation Interface for scripting the XAE environment. Open-source TcUnit for unit testing, with TcUnit-Runner for command-line execution and xUnit-style reports. | TwinCAT can run a soft controller on a standard PC, which suits CI test benches. |
| **CODESYS-based platforms** | CODESYS scripting engine (Python-based) run from the command line. CODESYS Test Manager for automated tests. Soft PLC runtimes for simulation. | Many OEM devices embed CODESYS, but features exposed to users differ by vendor. |
| **Schneider Electric (EcoStruxure Machine Expert / Control Expert)** | PLCopen XML and native export formats. Vendor simulators. | Automation interfaces vary by product line. |
| **B&R (Automation Studio)** | Text-oriented project structure and command-line build tools. Simulation runtime for target emulation. | Verify headless build support for your version. |
| **PLCnext Technology** | Programming in IEC 61131-3 and higher-level languages (such as C++) with conventional CI tooling for non-IEC parts. | Hybrid projects can mix standard software CI with PLC tooling. |
| **Vendor-neutral** | Open-source IEC 61131-3 compilers (such as matiec) for syntax checking of portable code. Formal verification tools such as PLCverif for specific properties. | Vendor-specific extensions limit portability, so these tools suit the portable subset of code. |
| **Dedicated OT DevOps products** | Commercial platforms for version control, backup, compare, and pipeline orchestration across vendors. | Evaluate device coverage and licensing for your equipment. |

#### CI Servers

Any general CI server can orchestrate PLC pipelines, since the vendor-specific work is delegated to scripts. Common choices include GitLab CI/CD, GitHub Actions, Jenkins, Azure DevOps, and TeamCity. The important selection criteria are support for **self-hosted Windows runners**, artifact retention, access control, and audit logging.

---

### Static Analysis and Linting

Static analysis catches defects cheaply and consistently. Typical rule categories:

- **Naming conventions** for function blocks, variables, and types.
- **Forbidden constructs**, for example `GOTO`, certain implicit type conversions, or direct addressing in logic blocks.
- **Unused or uninitialized variables** and unreachable code.
- **Complexity limits** such as maximum nesting depth or block length.
- **Safety coding rules** that your organization or standards require, for example restricting pointers or dynamic features.
- **Library and version rules**, such as banning deprecated library versions.
- **Traceability rules**, such as requiring a change reference in revision headers.

Many engineering environments include built-in static analysis. These tools can be invoked from the command line in some products. Custom rules can also be enforced with scripts operating on text exports.

**Example**

A lightweight lint script for exported Structured Text source files:

```python
import re
import sys
from pathlib import Path

FB_NAME = re.compile(r"^\s*FUNCTION_BLOCK\s+(\w+)", re.IGNORECASE)
GOTO = re.compile(r"\bGOTO\b", re.IGNORECASE)
TODO = re.compile(r"\bTODO\b(?!\s*\(CR-\d{4}-\d{4}\))", re.IGNORECASE)
FB_RULE = re.compile(r"^FB_[A-Z][A-Za-z0-9]*$")
MAX_LINE = 120


def lint_file(path: Path):
    findings = []
    for lineno, line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        m = FB_NAME.match(line)
        if m and not FB_RULE.match(m.group(1)):
            findings.append((lineno, f"Function block '{m.group(1)}' must match FB_PascalCase"))
        if GOTO.search(line):
            findings.append((lineno, "GOTO is not permitted"))
        if TODO.search(line):
            findings.append((lineno, "TODO must reference a change request, e.g. TODO(CR-2026-0142)"))
        if len(line) > MAX_LINE:
            findings.append((lineno, f"Line exceeds {MAX_LINE} characters"))
    return findings


def main(root: str) -> int:
    total = 0
    for path in sorted(Path(root).rglob("*.st")):
        for lineno, msg in lint_file(path):
            print(f"{path}:{lineno}: {msg}")
            total += 1
    print(f"{total} finding(s)")
    return 1 if total else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "src"))
```

**Output**



```
src/POUs/Tank_Control.st:42: GOTO is not permitted
src/POUs/Pump.st:7: Function block 'pumpCtrl' must match FB_PascalCase
src/POUs/Pump.st:88: TODO must reference a change request, e.g. TODO(CR-2026-0142)
3 finding(s)
```

The nonzero exit code is what makes the job fail and block the merge.

---

### Build and Compile Verification

A compile check is the minimum useful CI stage. It proves the merged result is syntactically and semantically valid for each target.

- Compile **every target controller** and variant, not only a default.
- Treat **warnings as policy decisions**. Many teams fail the build on new warnings so that warning counts do not creep upward.
- Compile from a **clean checkout** on a clean runner to catch missing files and local-machine dependencies.
- Record tool version, library versions, and a checksum of the produced package.
- Where the platform supports it, perform a **full rebuild** rather than an incremental one, so cached objects do not mask errors.

The exact command depends on the vendor. A wrapper script keeps pipeline definitions stable when tool invocation changes:

```powershell
# ci/build.ps1  (illustrative wrapper. The vendor-specific call is a placeholder)
param(
    [Parameter(Mandatory = $true)][string]$ProjectPath,
    [Parameter(Mandatory = $true)][string]$OutputDir
)
$ErrorActionPreference = "Stop"

New-Item -ItemType Directory -Force -Path $OutputDir | Out-Null

# Replace the next line with the vendor CLI or automation API call
# that opens the project, compiles all targets, and returns a nonzero
# exit code on any error.
& "C:\Tools\VendorBuild.exe" --project $ProjectPath --compile-all --log ''$OutputDir\build.log"

if ($LASTEXITCODE -ne 0) {
    Write-Error "Build failed. See build.log"
    exit $LASTEXITCODE
}
Write-Host "Build succeeded"
```

---

### Unit Testing PLC Logic

#### What to Unit Test

- Function blocks with clear input/output relationships, such as scaling, limiting, filtering, and PID wrappers.
- State machines: every transition, plus illegal transitions.
- Alarm logic: thresholds, deadbands, latching, and acknowledgment.
- Interlock and permissive logic: all combinations of conditions.
- Boundary and fault conditions: minimum and maximum values, NaN or out-of-range inputs, bad-quality sensors.
- Mode logic: manual, automatic, and maintenance behavior.

#### Test Design Principles

1. **Arrange, Act, Assert.** Set inputs, execute one or more scans, check outputs.
2. **One behavior per test**, with a descriptive name.
3. **Deterministic**: no dependence on wall-clock time or uncontrolled external state.
4. **Independent**: each test creates or resets its own function block instance.
5. **Fast**: unit tests should run in seconds so that developers run them constantly.
6. **Fault-oriented**: test what the code does when things go wrong, because failures are what the logic exists to handle.

#### Example Function Block Under Test

```iecst
FUNCTION_BLOCK FB_LevelHysteresis
VAR_INPUT
    Level    : REAL;
    LowOn    : REAL;   // pump turns ON at or below this level
    HighOff  : REAL;   // pump turns OFF at or above this level
    SensorOk : BOOL;
END_VAR
VAR_OUTPUT
    PumpCmd  : BOOL;
    Fault    : BOOL;
END_VAR

Fault := (NOT SensorOk) OR (LowOn >= HighOff);

IF Fault THEN
    PumpCmd := FALSE;
ELSIF Level <= LowOn THEN
    PumpCmd := TRUE;
ELSIF Level >= HighOff THEN
    PumpCmd := FALSE;
END_IF
```

#### Example Test Program

This framework-neutral example uses a small assertion function that records results into a global structure. Dedicated frameworks (such as TcUnit for TwinCAT or CODESYS Test Manager) provide richer assertions, reporting, and runners, with syntax that varies by framework.

```iecst
FUNCTION F_Assert : BOOL
VAR_INPUT
    Condition : BOOL;
    TestName  : STRING(80);
END_VAR

GVL_Test.Executed := GVL_Test.Executed + 1;
IF NOT Condition THEN
    GVL_Test.Failures    := GVL_Test.Failures + 1;
    GVL_Test.LastFailure := TestName;
END_IF
F_Assert := Condition;
```

```iecst
PROGRAM PRG_Test_LevelHysteresis
VAR
    sut : FB_LevelHysteresis;
END_VAR

// T01: pump starts when level reaches the low threshold
sut(Level := 20.0, LowOn := 25.0, HighOff := 80.0, SensorOk := TRUE);
F_Assert(sut.PumpCmd = TRUE, 'T01 pump starts at low level');

// T02: hysteresis holds the pump ON inside the band
sut(Level := 50.0, LowOn := 25.0, HighOff := 80.0, SensorOk := TRUE);
F_Assert(sut.PumpCmd = TRUE, 'T02 pump holds ON inside band');

// T03: pump stops at the high threshold
sut(Level := 80.0, LowOn := 25.0, HighOff := 80.0, SensorOk := TRUE);
F_Assert(sut.PumpCmd = FALSE, 'T03 pump stops at high level');

// T04: pump stays OFF inside the band after stopping
sut(Level := 50.0, LowOn := 25.0, HighOff := 80.0, SensorOk := TRUE);
F_Assert(sut.PumpCmd = FALSE, 'T04 pump holds OFF inside band');

// T05: sensor fault forces pump OFF and raises Fault
sut(Level := 10.0, LowOn := 25.0, HighOff := 80.0, SensorOk := FALSE);
F_Assert((sut.PumpCmd = FALSE) AND (sut.Fault = TRUE), 'T05 sensor fault forces OFF');

// T06: invalid thresholds raise Fault
sut(Level := 10.0, LowOn := 90.0, HighOff := 80.0, SensorOk := TRUE);
F_Assert(sut.Fault = TRUE, 'T06 invalid thresholds fault');
```

**Output** (as emitted in JUnit XML by a test runner)

```xml
<testsuite name="PRG_Test_LevelHysteresis" tests="6" failures="0" errors="0" skipped="0">
  <testcase classname="FB_LevelHysteresis" name="T01 pump starts at low level"/>
  <testcase classname="FB_LevelHysteresis" name="T02 pump holds ON inside band"/>
  <testcase classname="FB_LevelHysteresis" name="T03 pump stops at high level"/>
  <testcase classname="FB_LevelHysteresis" name="T04 pump holds OFF inside band"/>
  <testcase classname="FB_LevelHysteresis" name="T05 sensor fault forces OFF"/>
  <testcase classname="FB_LevelHysteresis" name="T06 invalid thresholds fault"/>
</testsuite>
```

#### Testing Time-Dependent Logic

Timers (`TON`, `TOF`, `TP`) make tests slow or flaky if they wait real time. Options:

| Technique | Description | Trade-off |
| --- | --- | --- |
| **Inject elapsed time** | The function block takes a time value or tick counter as an input and implements its own timing. | Requires designing logic this way, and the block no longer uses standard timers directly. |
| **Replaceable clock interface** | Logic depends on a clock abstraction. Tests supply a controllable fake. | Requires interface support and discipline. |
| **Scaled or simulated time** | Some simulators can accelerate or control time. | Availability and accuracy depend on the platform. |
| **Short test time constants** | Parameterize timer presets and use small values in tests. | Does not test the production preset, so cover that in a separate integration test. |

---

### Gating on Test Results

Most CI servers can parse JUnit XML. A gate script adds a critical safeguard: it fails when too few tests ran, which catches a runner that silently executed nothing.

```python
import sys
import xml.etree.ElementTree as ET


def summarize(path: str):
    root = ET.parse(path).getroot()
    suites = [root] if root.tag == "testsuite" else root.findall("testsuite")
    total = failed = errors = skipped = 0
    failing = []
    for suite in suites:
        for case in suite.findall("testcase"):
            total += 1
            name = f"{case.get('classname', '')}::{case.get('name', '')}"
            if case.find("failure") is not None:
                failed += 1
                failing.append(name)
            elif case.find("error") is not None:
                errors += 1
                failing.append(name)
            elif case.find("skipped") is not None:
                skipped += 1
    return total, failed, errors, skipped, failing


def main(path: str, min_tests: int) -> int:
    total, failed, errors, skipped, failing = summarize(path)
    print(f"tests={total} failed={failed} errors={errors} skipped={skipped}")
    for name in failing:
        print(f"  FAILED: {name}")
    if total < min_tests:
        print(f"GATE FAILED: expected at least {min_tests} tests, found {total}")
        return 2
    if failed or errors:
        print("GATE FAILED: failing tests")
        return 1
    print("GATE PASSED")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], int(sys.argv[2])))
```

**Output**



```
tests=6 failed=0 errors=0 skipped=0
GATE PASSED
```

Pass the minimum count in from a tracked configuration file, and raise it as the test suite grows.

---

### Simulation-Based Integration Testing

Unit tests verify blocks in isolation. Integration tests verify that modules, I/O mapping, sequences, and a plant behave correctly together.

#### Test Levels

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-labelledby="pyr">
<title id="pyr">PLC Test Pyramid (svg_diagram)</title>
<rect x="0" y="0" width="900" height="400" fill="#ffffff" stroke="#cfd8e3" />
<text x="450" y="32" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">PLC Test Pyramid (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="14" fill="#111111" text-anchor="middle">
<polygon points="450,60 520,125 380,125" fill="#ffe3e3" stroke="#c92a2a" />
<text x="450" y="108">FAT / SAT</text>
<polygon points="380,125 520,125 590,190 310,190" fill="#fff3bf" stroke="#e67700" />
<text x="450" y="162">HIL on bench hardware</text>
<polygon points="310,190 590,190 660,255 240,255" fill="#d3f9d8" stroke="#2b8a3e" />
<text x="450" y="227">SIL integration with plant model</text>
<polygon points="240,255 660,255 730,320 170,320" fill="#d0ebff" stroke="#1971c2" />
<text x="450" y="292">Unit tests of function blocks</text>
<polygon points="170,320 730,320 800,385 100,385" fill="#e5dbff" stroke="#6741d9" />
<text x="450" y="357">Static analysis, lint, compile check</text>
</g>
<g font-family="Arial, sans-serif" font-size="13" fill="#444444">
<text x="810" y="120">Fewer, slower,</text>
<text x="810" y="138">costlier</text>
<text x="20" y="340">More, faster,</text>
<text x="20" y="358">cheaper</text>
</g>
</svg>

The lower layers run on every commit. The upper layers run less often (for example nightly, per release candidate, or on demand) because they need scarce hardware or take longer.

#### Simulation Options

| Approach | What Runs | Strengths | Limits |
| --- | --- | --- | --- |
| **Soft PLC / virtual controller** | The real compiled program on a PC-based runtime | Same program logic, scriptable, parallelizable | Timing and hardware-specific behavior differ from real controllers |
| **Vendor simulator** | The program on a vendor-provided emulator | Close to the target platform | Licensing, feature coverage, and automation APIs vary |
| **Plant model** | Software model of the process (tank, conveyor, drive) connected to simulated I/O | Enables closed-loop scenarios and fault injection | Model accuracy limits test validity |
| **Digital twin or 3D simulation** | Richer visual or physics-based model | Good for sequence validation and operator review | Setup cost and fidelity management |
| **HIL bench** | Real controller and I/O cards with simulated field signals | Tests real timing, firmware, and fieldbus behavior | Hardware cost, limited parallelism |

Simulation proves consistency with the model, not with the real plant. Treat simulation results as strong evidence of logic correctness, and not as a substitute for commissioning tests.

#### Example: Scenario Test via OPC UA

If the simulated controller exposes variables through OPC UA, test scenarios can be written in a general-purpose test framework. The sketch below uses `pytest` and the `asyncua` library. Node identifiers, namespaces, and the API surface depend on your runtime and library version.

```python
import time
import pytest
from asyncua.sync import Client

ENDPOINT = "opc.tcp://localhost:4840"
NS = "ns=4;s=GVL_Sim."  # placeholder namespace and prefix


@pytest.fixture(scope="module")
def plc():
    client = Client(ENDPOINT)
    client.connect()
    yield client
    client.disconnect()


def node(plc, name):
    return plc.get_node(NS + name)


def wait_for(read, expected, timeout=5.0, poll=0.05):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        if read() == expected:
            return True
        time.sleep(poll)
    return False


def test_pump_starts_when_tank_runs_low(plc):
    node(plc, "TankLevel").set_value(20.0)
    assert wait_for(lambda: node(plc, "PumpRunning").get_value(), True)


def test_pump_stops_when_tank_full(plc):
    node(plc, "TankLevel").set_value(85.0)
    assert wait_for(lambda: node(plc, "PumpRunning").get_value(), False)


def test_sensor_fault_forces_safe_state(plc):
    node(plc, "TankLevelSensorOk").set_value(False)
    assert wait_for(lambda: node(plc, "PumpRunning").get_value(), False)
    assert wait_for(lambda: node(plc, "TankLevelFault").get_value(), True)
```

**Output**



```
============ test session starts ============
collected 3 items

tests/integration/test_tank.py ...          [100%]
============ 3 passed in 1.84s ============
```

Polling with a timeout, instead of fixed sleeps, makes tests robust to scan-time variation. Always reset the simulated state between tests.

#### Fault Injection Scenarios

Good integration suites deliberately inject failures:

- Sensor out of range, stuck-at, or bad quality.
- Communication loss and recovery.
- Power-up and restart behavior, including retained data.
- Emergency stop and safe-state transitions.
- Simultaneous or conflicting commands.
- Operator actions at unexpected times.

---

### Cross-Artifact Consistency Checks

Many real incidents come from mismatches between artifacts rather than logic errors. CI can compare exported artifacts:

- Every HMI or SCADA tag has a matching PLC tag with a compatible data type and scaling.
- Every alarm in the alarm database exists in the PLC and vice versa.
- Historian tags reference existing variables.
- IP addresses and device names in the PLC, HMI, and network configuration do not collide.
- Library versions referenced by the project match the pinned lock file.
- Safety-related variables are not written from non-safety logic.

**Example**

```python
import csv
import sys


def load_tags(path):
    with open(path, newline="", encoding="utf-8") as f:
        return {row["name"]: row["datatype"] for row in csv.DictReader(f)}


def main(plc_csv, hmi_csv):
    plc = load_tags(plc_csv)
    hmi = load_tags(hmi_csv)
    problems = 0
    for name, dtype in sorted(hmi.items()):
        if name not in plc:
            print(f"HMI tag '{name}' has no PLC counterpart")
            problems += 1
        elif plc[name] != dtype:
            print(f"Type mismatch for '{name}': PLC={plc[name]} HMI={dtype}")
            problems += 1
    print(f"{problems} problem(s)")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1], sys.argv[2]))
```

**Output**



```
HMI tag 'T101_LAH_SP' has no PLC counterpart
Type mismatch for 'P201_RunCmd': PLC=BOOL HMI=INT
2 problem(s)
```

---

### Pipeline Definition Examples

#### GitLab CI/CD

```yaml
stages:
  - validate
  - analyze
  - build
  - test
  - package
  - deploy-bench

default:
  tags: [windows, plc-build]      # self-hosted runner with the vendor IDE installed
  interruptible: true

variables:
  GIT_STRATEGY: clone
  GIT_CLEAN_FLAGS: -ffdx          # clean workspace for reproducible builds

validate:source:
  stage: validate
  script:
    - python ci/check_structure.py
    - python ci/check_libraries_lock.py libs/libraries.lock
    - python ci/check_change_reference.py "$CI_COMMIT_MESSAGE"

analyze:lint:
  stage: analyze
  script:
    - python ci/lint.py src
  artifacts:
    when: always
    paths: [reports/lint.txt]

build:compile:
  stage: build
  script:
    - powershell -File ci/build.ps1 -ProjectPath src -OutputDir build
  artifacts:
    paths: [build/]
    expire_in: 30 days

test:unit:
  stage: test
  script:
    - powershell -File ci/run_unit_tests.ps1 -OutputDir reports
    - python ci/gate_junit.py reports/unit.xml 120
  artifacts:
    when: always
    reports:
      junit: reports/unit.xml

test:simulation:
  stage: test
  script:
    - powershell -File ci/start_virtual_plc.ps1 -Package build
    - pytest tests/integration --junitxml=reports/sim.xml
    - python ci/gate_junit.py reports/sim.xml 25
  artifacts:
    when: always
    reports:
      junit: reports/sim.xml

package:release:
  stage: package
  script:
    - python ci/package.py --src build --out release --change-ref "$CHANGE_REF"
  artifacts:
    paths: [release/]
    expire_in: never
  rules:
    - if: '$CI_COMMIT_TAG'

deploy:bench:
  stage: deploy-bench
  script:
    - powershell -File ci/deploy_to_bench.ps1 -Package release
  environment:
    name: test-bench
  rules:
    - if: '$CI_COMMIT_TAG'
  # Production deployment is intentionally NOT defined in this pipeline.
```

Notes: in GitLab, `reports: junit` exposes test results in the merge request view. Syntax and keywords differ in other CI servers, so check current documentation.

#### GitHub Actions (Abbreviated)

```yaml
name: plc-ci
on:
  pull_request:
  push:
    tags: ["v*"]

jobs:
  verify:
    runs-on: [self-hosted, windows, plc-build]
    steps:
      - uses: actions/checkout@v4
      - name: Lint
        run: python ci/lint.py src
      - name: Build
        run: powershell -File ci/build.ps1 -ProjectPath src -OutputDir build
      - name: Unit tests
        run: |
          powershell -File ci/run_unit_tests.ps1 -OutputDir reports
          python ci/gate_junit.py reports/unit.xml 120
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: reports
          path: reports/
```

#### Merge Request Controls

Pipelines enforce discipline only if the repository requires them:

- Protect the mainline branch against direct pushes.
- Require a passing pipeline before merge.
- Require at least one approving reviewer who is not the author.
- Use `CODEOWNERS` to require specific reviewers for sensitive paths.



```
# CODEOWNERS (syntax follows your platform's convention)
/src/POUs/Safety/       @functional-safety-team
/src/GVLs/Interlocks*   @functional-safety-team @process-engineering
/hw/                    @control-engineering-leads
/ci/                    @devops-team
```

---

### Build Infrastructure

#### Runner Design

- **Self-hosted Windows runners** with the vendor engineering software installed and licensed. Generic cloud runners typically lack these tools.
- **Immutable or re-provisionable images.** Build runner images from scripts so they can be recreated, and record the tool versions they contain.
- **Separate runners by toolchain version.** Different projects or product generations may need different, incompatible tool versions.
- **Dedicated build network segment.** Runners should reach the repository and artifact store but not the production control network.
- **Licensing.** Check the vendor's terms for unattended automation, virtual machines, concurrent instances, and dongle or network license servers. Some tools may require an interactive desktop session even for automated runs.
- **Capacity.** Use a queue and limited concurrency for licensed tools and test benches, which are shared resources.

#### Test Bench Management

Physical benches and soft-PLC instances are finite. Pipelines should:

- Lock a bench for the duration of a test run, so concurrent pipelines do not collide.
- Reset the bench to a known state before each run (download a clean baseline, clear retained data, reset simulated I/O).
- Capture bench logs as artifacts.
- Alert when a bench is unavailable instead of silently skipping HIL tests.

```mermaid
flowchart TD
    subgraph DEV["Developer Zone"]
        W["Engineering Workstation"]
    end
    subgraph BUILD["Build Zone"]
        R["CI Runner (vendor IDE, licensed)"]
        S["Soft PLC / Simulator"]
        B["HIL Test Bench"]
        A["Artifact Repository"]
    end
    subgraph SRC["Source Management"]
        G["Git Server and CI Controller"]
    end
    subgraph PROD["Production Control Network"]
        P["Production PLCs"]
    end
    W --> G
    G --> R
    R --> S
    R --> B
    R --> A
    A -. "manual, approved deployment only" .-> P
```

The dashed link marks a deliberate break in automation. Production receives only artifacts that passed the pipeline, delivered through an approved, human-executed procedure.

---

### Release Packaging and Traceability

Each release candidate should be a self-describing, immutable package.

**Example**

```json
{
  "release": "Line3-Control v2.4.1",
  "git_commit": "a3f9c1e",
  "change_request": "CR-2026-0142",
  "built_utc": "2026-11-08T06:00:00Z",
  "pipeline_run": "1829",
  "toolchain": {
    "engineering_tool": "Vendor Studio 2x.y (build 123)",
    "runtime_firmware": "34.011",
    "libraries": [
      {"name": "LibMotion", "version": "3.2.0"},
      {"name": "LibAlarms", "version": "1.8.4"}
    ]
  },
  "tests": {
    "unit": {"executed": 124, "failed": 0},
    "simulation": {"executed": 27, "failed": 0}
  },
  "files": [
    {"name": "Line3_Control.project", "sha256": "<hash>"},
    {"name": "hw_config.xml", "sha256": "<hash>"}
  ]
}
```

Good traceability lets an auditor navigate from a requirement to its change request, commit, test evidence, and deployment record. Linking tests to requirement identifiers (for example, in test names or metadata) allows the pipeline to report which requirements have automated coverage.

Hashes verify that a stored artifact is unchanged. They do not guarantee that two separate builds of identical source produce identical bytes, because many engineering tools embed timestamps or metadata. Behavior varies by tool and version, so verify bit-for-bit reproducibility on your platform before relying on it.

---

### The Boundary Between CI and Deployment

| Target | Automation Level | Rationale |
| --- | --- | --- |
| **Simulator / soft PLC** | Fully automatic | No physical consequence |
| **Development or test bench** | Automatic, with bench locking | Controlled, isolated equipment |
| **Staging / FAT system** | Automatic or one-click, by authorized person | Representative but not live |
| **Production controller** | **Manual, approved, supervised** | Safety, process, and regulatory consequences |

Production deployment should follow the organization's change management process: an approved change request, a pre-deployment backup, an agreed window with operations, post-deployment verification, and an audit record. The pipeline supports this by producing a verified, traceable package and evidence. It does not replace the human decision.

A downloaded program can change controller state (for example, by stopping the controller or resetting retained data), depending on the platform and the nature of the change. Verify this behavior on a bench before any production download.

---

### Safety-Related Code

Safety programs (for example, those executing in safety-rated controllers) are governed by functional safety standards and typically require stricter handling:

- Keep safety code in separate, protected paths with mandatory independent review.
- Treat any change to safety logic as requiring formal verification and, where applicable, re-validation under your functional safety procedures.
- CI can **detect** safety changes (for example, by comparing safety program signatures or checksums with the approved baseline) and **block** the pipeline from proceeding without the required approvals.
- Do not auto-generate or auto-modify safety logic as part of CI.
- Retain test and review evidence as part of the safety lifecycle documentation.

CI strengthens safety assurance by making verification repeatable. It does not by itself demonstrate compliance with a functional safety standard.

---

### Security of the Pipeline

A CI system with write access to engineering artifacts is a valuable target. It can introduce malicious logic into every release.

- **Least privilege.** Runner service accounts should not hold controller write credentials unless deployment to that target is a defined job.
- **Secret management.** Use the CI server's secret store or a vault for passwords and keys, and never commit them.
- **Protected branches and signed commits or tags** where practical, to establish provenance.
- **Pinned dependencies.** Lock library, tool, and script versions, and verify checksums of third-party components.
- **Runner hardening.** Patch operating systems, restrict software installation, control removable media, and monitor runner activity.
- **Segmentation.** Keep build infrastructure off the production control network, with tightly controlled paths between them.
- **Audit logging.** Record who triggered, approved, and modified pipelines and their definitions.
- **Review pipeline changes.** Changes to `ci/` and pipeline definitions deserve the same review rigor as controller logic.

Industrial cybersecurity guidance such as IEC 62443 (including its secure development lifecycle part) and NIST SP 800-82 addresses secure development practices and configuration management that apply to these pipelines.

---

### Regulated Environments

Where CI evidence supports regulated products (for example, GxP-validated manufacturing):

- The CI tooling may itself need to be qualified or validated according to your quality system (frameworks such as GAMP 5 describe risk-based approaches).
- Pipeline definitions, runner images, and tool versions should be under change control.
- Test results, reviews, and approvals become part of the validation record and must be retained, attributable, time-stamped, and protected from alteration.
- Pipeline logs and reports should be retained for the period required by regulation or policy.
- Automated tests supplement formal validation protocols, and whether they can replace manual protocol execution is a decision for your quality unit.

Consult quality and compliance functions to confirm which records and validation activities your regulators and customers expect.

---

### Metrics and Quality Gates

| Metric | Definition | Use |
| --- | --- | --- |
| **Pipeline pass rate** | Passing runs / total runs | Stability of the codebase and the pipeline |
| **Feedback time** | Time from commit to pipeline result | Developer productivity. Slow pipelines get bypassed |
| **Unit test count and pass rate** | Executed and passing tests | Test suite health |
| **POU test coverage** | Fraction of program organization units exercised by tests | Where tests are missing |
| **Lint violation trend** | New and total violations over time | Code quality drift |
| **Lead time for change** | Time from commit to deployment on target | Delivery efficiency |
| **Change failure rate** | Deployed changes requiring rollback or hotfix / total deployed | Quality of verification |
| **Flaky test rate** | Tests with inconsistent results on identical input | Test reliability |
| **Bench utilization** | Fraction of time benches are in use or blocked | Capacity planning |

$$\text{Pipeline pass rate}=\frac{N_{\text{passed}}}{N_{\text{runs}}}\times100\%$$



$$\text{POU coverage}=\frac{N_{\text{POUs exercised by tests}}}{N_{\text{POUs total}}}\times100\%$$



$$\text{Lead time}=t_{\text{deployed}}-t_{\text{committed}}$$

Line- or branch-level coverage measurement is not available on every PLC platform, so POU-level or requirement-level coverage is a practical alternative. Coverage percentage indicates what code was exercised, not whether the assertions were meaningful. Set targets from your own baseline, since no universal benchmark applies.

#### Example Quality Gates

- No compile errors, and no increase in warning count.
- All unit tests pass, and the executed count meets the minimum.
- No new lint violations above the agreed severity.
- All simulation scenarios pass.
- Cross-artifact consistency checks pass.
- Safety-path changes have the required approvals.
- Release package manifest complete and checksums verified.

---

### Handling Flaky Tests

A flaky test passes and fails unpredictably. Flakiness erodes trust and teaches teams to ignore red pipelines.

| Cause | Remedy |
| --- | --- |
| Dependence on real time | Inject time, scale time, or use polling with timeouts |
| Shared state between tests | Reset simulator and function block instances before each test |
| Scan-order or race conditions | Wait for stable outputs over several scans before asserting |
| Resource contention on benches | Lock benches and serialize tests |
| Simulator or runtime instability | Restart the runtime between suites and capture logs |
| Unmodeled randomness in plant model | Seed random generators and record seeds |

Quarantine flaky tests visibly (tracked, time-limited), and fix them promptly instead of re-running pipelines until they pass.

---

### Adoption Roadmap

| Level | Capabilities | Typical Actions |
| --- | --- | --- |
| **0: Manual** | Projects on shared drives or laptops, no history | Move projects into version control and establish naming and release conventions |
| **1: Versioned** | Version control with review, manual builds and checks | Add branch protection, merge requests, and commit-to-change linkage |
| **2: Automated checks** | Pipeline runs lint, structure checks, and compile on every change | Stand up a licensed runner and wrapper scripts |
| **3: Tested** | Unit tests and simulation integration tests gate merges | Refactor for testability, add test frameworks and plant models |
| **4: Delivery-ready** | Traceable release packages, automatic bench deployment, HIL tests, metrics | Add benches, manifests, evidence retention, and approval integration |
| **5: Optimized** | Fault-injection suites, formal verification for critical properties, continuous improvement | Expand coverage, add property checks, and tune feedback time |

Start small. A pipeline that does only checkout, lint, and compile already provides value, and each later stage builds on a working foundation.

---

### Common Pitfalls

- **Zero tests executed treated as success.** Enforce a minimum test count.
- **Binary project merges** that silently overwrite colleagues' work. Use locking, modularization, and text-based sources.
- **Editing generated exports** that are later overwritten, or maintaining two sources of truth.
- **Unpinned toolchains and libraries**, so a build today differs from a build next year.
- **Tests that wait for real timers**, making pipelines slow and flaky.
- **Logic tightly coupled to physical I/O**, which prevents unit testing.
- **Treating simulation as proof of plant behavior** instead of consistency with a model.
- **Pipelines that auto-deploy to production controllers** without approval or backup.
- **Overloaded shared benches** with no locking, producing interference between runs.
- **Ignored red builds.** Fix or quarantine failures quickly.
- **Build runners on the production network**, or runners with persistent controller credentials.
- **Skipping review of pipeline changes**, which lets someone weaken the gates.
- **Overly slow feedback**, which pushes developers to bypass the pipeline.
- **Assuming vendor automation APIs behave identically across versions.** Re-verify after tool upgrades.
- **Failing to archive build environments**, which makes old releases impossible to rebuild.

---

**Conclusion**

Continuous Integration for PLC projects applies proven software engineering feedback loops to industrial automation: every change is merged into a shared mainline and automatically checked by static analysis, compilation, unit tests, and simulation-based scenarios. Success depends on making projects CI-ready (version-controlled, modular, testable, with a pinned toolchain), running pipelines on properly licensed and segmented infrastructure, and producing traceable, immutable release artifacts. The boundary between automatic verification and human-approved deployment to production equipment stays firm, which keeps CI aligned with safety, security, and change management requirements. Vendor automation interfaces, licensing terms, and simulator fidelity vary, so validate each pipeline stage on your own platform and treat simulation results as evidence of logic correctness rather than proof of real-plant behavior.

**Related Topics**

- Change management and audit trails
- Backup and archive strategies
- Version control workflows for PLC projects (Git, PLCopen XML, text-based exports)
- Unit testing frameworks for IEC 61131-3 (TcUnit, CODESYS Test Manager, and others)
- Simulation, digital twins, and plant modeling for control logic testing
- Hardware-in-the-loop test bench design
- Static analysis and coding standards for IEC 61131-3
- Formal verification of PLC programs
- Functional safety lifecycle and software verification
- OT cybersecurity and secure development lifecycle (IEC 62443)
- Computerized system validation (GAMP 5, 21 CFR Part 11, EU Annex 11)
- Library management and semantic versioning for PLC code
- Deployment automation and controlled rollout to production controllers
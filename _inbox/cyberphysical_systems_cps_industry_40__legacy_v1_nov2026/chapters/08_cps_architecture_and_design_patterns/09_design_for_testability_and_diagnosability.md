## Design for Testability and Diagnosability


### Overview

Cyber-Physical Systems (CPS) in Industry 4.0 combine software, electronics, networks, and physical processes. They are hard to test because behavior depends on continuous dynamics, timing, environment, and distributed state, and because failures may be intermittent, load-dependent, or physically hazardous to reproduce. Two related design qualities address this:

- **Testability**: The degree to which a system's design makes it possible to establish test objectives and execute tests that determine whether those objectives are met. It is typically decomposed into **controllability** (ability to drive internal states and inputs to desired values) and **observability** (ability to infer internal states from outputs and probes).
- **Diagnosability**: The degree to which the cause of a detected fault or degradation can be isolated and identified, in the field or in the factory, from observable evidence (signals, logs, diagnostic trouble codes, traces).

Related terms:

| Term | Meaning |
| --- | --- |
| **Design for Test (DFT)** | Hardware and architecture techniques (scan chains, boundary scan, BIST) that make manufacturing and board-level testing feasible |
| **Design for Diagnosability (DFD)** | Architectural provisions for fault detection, isolation, and identification |
| **Built-In Self-Test (BIST)** | Logic or software that tests the system using its own resources |
| **On-Board Diagnostics (OBD) / UDS** | Standardized in-vehicle diagnostic frameworks (ISO 14229, ISO 15031) |
| **Prognostics and Health Management (PHM)** | Estimation of remaining useful life from health indicators |
| **Testability analysis** | Quantitative or qualitative evaluation of test coverage, fault detection, and isolation capability |

**Key Points**

- Testability and diagnosability must be **designed in** at the requirements and architecture stages; retrofitting is expensive and often incomplete.
- CPS testing spans a **test pyramid** from unit tests through model-, software-, processor-, and hardware-in-the-loop to field trials, because the physical plant cannot always be exercised directly.
- Diagnosability requires **observability by design** (telemetry, tracing, health signals), **fault models**, and **isolation logic** that maps symptoms to causes.
- Safety standards (ISO 26262, IEC 61508) require diagnostic coverage and test evidence, so DFT/DFD directly supports certification.
- In Industry 4.0, diagnosability extends to **remote diagnostics**, **digital twins**, and **predictive maintenance**, which introduce security and data-management concerns.

---

### Core Concepts

#### Controllability and Observability

For a linear time-invariant system $\dot{x} = Ax + Bu,\ y = Cx$ with $n$ states, the control-theoretic notions formalize the testability intuition.

Controllability matrix:

$$\mathcal{C} = \begin{bmatrix} B & AB & A^2B & \cdots & A^{n-1}B \end{bmatrix}, \qquad \text{controllable} \iff \operatorname{rank}(\mathcal{C}) = n$$

Observability matrix:

$$\mathcal{O} = \begin{bmatrix} C \\ CA \\ CA^2 \\ \vdots \\ CA^{n-1} \end{bmatrix}, \qquad \text{observable} \iff \operatorname{rank}(\mathcal{O}) = n$$

The same ideas carry over to software and digital hardware: a state that cannot be set by any input sequence is uncontrollable for testing, and a state that never influences any output is unobservable. In discrete systems, testability is often described as the effort needed to set and observe internal nodes.

#### Fault, Error, Failure and Test Objectives

A test aims to reveal an **error** caused by a **fault** before it produces a **failure**. Test objectives are derived from requirements, hazards, and a **fault model** (for example, stuck-at faults in hardware, off-by-one and null-dereference defects in software, sensor drift or bias, actuator saturation, packet loss or delay in the network).

#### Detection, Isolation, Identification

| Stage | Question | Output |
| --- | --- | --- |
| **Fault detection** | Is something wrong? | Binary alarm |
| **Fault isolation** | Which component or subsystem is affected? | Location / candidate set |
| **Fault identification (diagnosis)** | What type and magnitude of fault? | Fault type, size, time |
| **Fault reaction** | What to do now? | Degradation, safe state, alert |
| **Prognosis** | How long until failure? | Remaining useful life estimate |

Together these are often abbreviated FDI (fault detection and isolation) or FDIR (adding recovery).

#### Diagnostic Metrics

Diagnostic Coverage (DC) measures the fraction of dangerous failures detected by diagnostics:

$$DC = \frac{\lambda_{DD}}{\lambda_{D}} = \frac{\lambda_{DD}}{\lambda_{DD} + \lambda_{DU}}$$

where $\lambda_{DD}$ is the dangerous detected failure rate, $\lambda_{DU}$ the dangerous undetected rate, and $\lambda_D$ their sum. Typical safety standards define coverage bands (for example, low about 60%, medium about 90%, high about 99% in IEC 61508-style classifications; consult the current standard for exact values).

Safe Failure Fraction (SFF), related to architecture metrics:

$$SFF = \frac{\lambda_S + \lambda_{DD}}{\lambda_S + \lambda_D}$$

Fault isolation ambiguity can be expressed as the average size of the ambiguity group. A **fault detection rate (FDR)** and **fault isolation rate (FIR)** are:

$$FDR = \frac{N_{detected}}{N_{total}}, \qquad FIR_k = \frac{N_{isolated\ to\ \le k\ candidates}}{N_{detected}}$$

Test coverage in software is measured with structural metrics (statement, branch, MC/DC) and requirements-based coverage; for CPS, additional scenario coverage over the operational design domain is needed.

---

### Design for Testability: Principles

1. **Modularity and clear interfaces**: Components with explicit contracts can be tested in isolation using stubs, mocks, and simulators.
2. **Dependency injection and hardware abstraction**: Replace concrete hardware, clocks, and network with test doubles.
3. **Determinism where possible**: Time-triggered execution and fixed schedules yield reproducible traces; when nondeterminism is unavoidable, record and replay inputs and scheduling events.
4. **Explicit and inspectable state**: Expose state variables through diagnostic interfaces instead of burying them in opaque structures.
5. **Test access points**: Provide hooks for injecting inputs (stimulus) and reading outputs at subsystem boundaries.
6. **Separation of concerns**: Isolate safety monitors, diagnostics, and application logic to avoid diagnostic code perturbing the function.
7. **Configurability**: Parameterize thresholds and scenarios so tests can drive edge conditions without recompiling.
8. **Minimal probe effect**: Instrumentation should not alter timing beyond a known, budgeted amount.
9. **Fault injection support**: Architectural points where faults can be introduced in a controlled way (see below).
10. **Traceability**: Every test links to requirements, hazards, and design elements.

---

### Testability Across the CPS Lifecycle

```mermaid
flowchart LR
    REQ[Requirements + Hazards] --> ARCH[Architecture + Interfaces]
    ARCH --> IMPL[Implementation]
    REQ -.->|acceptance tests| VAL[System Validation]
    ARCH -.->|integration tests| INT[Integration]
    IMPL -.->|unit tests| UNIT[Unit Tests]
    UNIT --> MIL[MIL: Model-in-the-Loop]
    MIL --> SIL[SIL: Software-in-the-Loop]
    SIL --> PIL[PIL: Processor-in-the-Loop]
    PIL --> HIL[HIL: Hardware-in-the-Loop]
    HIL --> FIELD[Vehicle / Plant Trials]
    FIELD --> OPS[Operation: Diagnostics + Telemetry]
    OPS -->|field data| REQ
```

#### X-in-the-Loop Test Levels

| Level | What is real | What is simulated | Main Purpose |
| --- | --- | --- | --- |
| **MIL** | Controller model | Plant model | Early algorithm validation |
| **SIL** | Compiled controller code | Plant model | Verify code against model, back-to-back tests |
| **PIL** | Code on target processor | Plant model | Numerics, timing on real CPU |
| **HIL** | Real ECU/PLC and I/O | Real-time plant simulation | Integration, timing, fault injection, safety functions |
| **Vehicle/plant-in-the-loop, test bench** | Real actuators/mechanics | Partial environment | Component and subsystem validation |
| **Field/pilot line** | Full system | None | Final validation, reliability |
| **Digital twin-in-the-loop** | Physical asset and synchronized model | Model of asset for prediction | Ongoing verification, what-if analysis |

Trade-off: cost and fidelity rise with each step, while reproducibility, safety, and the ability to inject faults are highest in simulation-based levels. Validity of simulation results depends on plant-model fidelity; model validation against measurements is required (results vary with model quality).

#### Test Design Techniques for CPS

| Technique | Description | CPS Use |
| --- | --- | --- |
| **Requirements-based testing** | Tests derived from requirements | Functional conformance |
| **Equivalence partitioning and boundary value analysis** | Partition inputs; test at edges | Sensor ranges, thresholds |
| **Model-based testing (MBT)** | Generate tests from state machines or models | Mode logic, protocols |
| **Combinatorial testing** | Cover parameter interactions (t-way) | Configuration variants |
| **Property-based testing** | Random inputs checked against invariants | Controllers, parsers |
| **Scenario-based testing** | Structured operating scenarios | ADAS, robot cells, AGVs |
| **Search-based / falsification testing** | Optimize inputs to violate a specification | Hybrid systems, ML controllers |
| **Fuzzing** | Malformed inputs to protocol stacks | Robustness and security |
| **Regression testing** | Re-run tests after change | CI pipelines |
| **Mutation testing** | Inject code mutations to assess test-suite strength | Test quality |
| **Statistical and Monte Carlo testing** | Sample uncertainties (noise, tolerances) | Robustness of control |
| **Metamorphic testing** | Check relations between outputs of related inputs | Cases without a precise oracle (perception, simulation) |

#### Signal Temporal Logic (STL) Requirements as Test Oracles

STL provides executable, quantitative requirements over signals. For example, "whenever the temperature exceeds 90 °C, the heater command drops below 10% within 2 s":

$$\varphi = \Box\big( T(t) > 90 \Rightarrow \Diamond_{[0,2]}\, u_{heater}(t) < 10 \big)$$

The **robustness** $\rho(\varphi, x, t)$ gives a signed margin: positive means satisfied with margin, negative means violated. Falsification tools minimize robustness over inputs to find counterexamples. Robustness also acts as a continuous monitoring signal for runtime verification.

---

### Design for Testability in Hardware

#### Standardized Test Access

| Technique | Purpose | Standard / Notes |
| --- | --- | --- |
| **Scan chains** | Convert sequential elements into shift registers for control/observe | Used in ASIC/SoC production test |
| **Boundary scan (JTAG)** | Test interconnects and access device pins | IEEE 1149.1 |
| **Debug and trace ports** (SWD, ETM, ITM, CoreSight, Nexus) | Run control, breakpoints, non-intrusive trace | Vendor-specific extensions; disable or protect in production for security |
| **Embedded instrument access** | Standardized access to on-chip test/monitor instruments | IEEE 1687 (IJTAG) |
| **Memory BIST (MBIST) / Logic BIST (LBIST)** | Self-test of memories and logic at start-up or periodically | Common for functional safety |
| **Analog test buses** | Observe analog nodes | IEEE 1149.4 |
| **Test points and connectors** | Physical probing on PCBs | Design rules for accessibility |
| **In-circuit test (ICT) / flying probe** | Manufacturing verification of assembly | Requires test pad access |
| **End-of-line (EOL) test** | Functional verification and calibration at production end | Stimuli and measurement via diagnostic interface |

#### Safety-Oriented Hardware Diagnostics

- **ECC** on memories, with error counters reported to diagnostics.
- **Lockstep cores** with comparator status.
- **Voltage, clock, and temperature monitors**, with window comparators.
- **Redundant sensors** and cross-checks.
- **Actuator feedback**: measure current, position, or torque to verify commanded action (readback).
- **Loopback paths** for communication controllers and I/O pins to self-test drivers.
- **Startup and periodic tests** scheduled within the fault tolerant time interval (FTTI) and process safety time.

Self-test scheduling constraint for latent-fault detection: the test interval $T_{test}$ must satisfy the safety architecture metrics, for a dual-channel safety function

$$T_{test} \le T_{lifetime\ target} \ \text{(latent fault metric)}, \qquad t_{detect} + t_{react} \le \text{FTTI}$$

(The first constraint depends on the chosen metric and standard.)

---

### Design for Testability in Software

#### Architecture Patterns for Testability

| Pattern | Benefit |
| --- | --- |
| **Layered architecture with hardware abstraction layer (HAL)** | Swap hardware with simulators |
| **Ports and adapters (hexagonal)** | Core logic independent of I/O |
| **Dependency injection** | Substitute clocks, sensors, networks |
| **Virtual clock / time abstraction** | Deterministic, fast tests of timing logic |
| **State machine explicit modeling** | Enumerable states and transitions for model-based testing |
| **Contracts and assertions (Design by Contract)** | Executable specifications, early failure detection |
| **Observer / telemetry hooks** | Non-invasive state exposure |
| **Feature flags and test modes** | Enter diagnostic modes safely (with authentication) |
| **Record and replay** | Reproduce field failures offline |

#### Coding for Testability

- Prefer **pure functions** and side-effect isolation for control algorithms.
- Avoid hidden global state and unbounded dynamic allocation in the real-time path.
- Use **fixed-size, deterministic data structures**.
- Keep functions small with limited cyclomatic complexity to reduce the number of test paths.
- Follow coding standards (MISRA C/C++, CERT C, AUTOSAR C++14/C++ guidelines) to reduce defects and enable static analysis.
- Expose configuration and calibration parameters through documented interfaces.

#### Structural Coverage and MC/DC

Modified Condition/Decision Coverage requires that each condition in a decision independently affects the outcome. For a decision with $n$ conditions, MC/DC can be achieved with as few as $n+1$ tests (versus $2^n$ for exhaustive testing):

$$N_{MC/DC}^{min} = n + 1, \qquad N_{exhaustive} = 2^{n}$$

MC/DC is required at DAL A in DO-178C and is highly recommended for ASIL D in ISO 26262-6. Coverage is a measure of test-suite thoroughness, not correctness.

#### Example: Testable Controller with Injected Clock and Sensor (Python)

```python
from dataclasses import dataclass
from typing import Protocol

class Clock(Protocol):
    def now(self) -> float: ...

class TempSensor(Protocol):
    def read(self) -> float: ...

class FakeClock:
    def __init__(self): self.t = 0.0
    def now(self): return self.t
    def advance(self, dt): self.t += dt

class FakeSensor:
    def __init__(self, values): self.values = list(values); self.i = 0
    def read(self):
        v = self.values[min(self.i, len(self.values) - 1)]
        self.i += 1
        return v

@dataclass
class HeaterController:
    sensor: TempSensor
    clock: Clock
    setpoint: float = 60.0
    hysteresis: float = 2.0
    t_min_valid: float = -20.0
    t_max_valid: float = 150.0
    max_stale_s: float = 1.0
    heater_on: bool = False
    fault: str = ""
    _last_ok: float = 0.0

    def step(self) -> bool:
        temp = self.sensor.read()
        now = self.clock.now()
        if not (self.t_min_valid <= temp <= self.t_max_valid):
            # Diagnostic: implausible value -> safe state after debounce window
            if now - self._last_ok > self.max_stale_s:
                self.fault = "SENSOR_IMPLAUSIBLE"
                self.heater_on = False
            return self.heater_on
        self._last_ok = now
        self.fault = ""
        if temp < self.setpoint - self.hysteresis:
            self.heater_on = True
        elif temp > self.setpoint + self.hysteresis:
            self.heater_on = False
        return self.heater_on

def test_heats_below_setpoint():
    c = HeaterController(FakeSensor([50.0]), FakeClock())
    assert c.step() is True

def test_sensor_fault_goes_safe_after_debounce():
    clk = FakeClock()
    c = HeaterController(FakeSensor([55.0, 999.0, 999.0, 999.0]), clk)
    assert c.step() is True            # valid reading, heater on
    clk.advance(0.5); assert c.step() is True   # within debounce, hold state
    clk.advance(1.0); c.step()                  # debounce expired
    assert c.heater_on is False and c.fault == "SENSOR_IMPLAUSIBLE"

def test_hysteresis_holds_state():
    c = HeaterController(FakeSensor([50.0, 61.0]), FakeClock())
    c.step(); assert c.step() is True   # 61 is inside band, stays on

for t in (test_heats_below_setpoint, test_sensor_fault_goes_safe_after_debounce, test_hysteresis_holds_state):
    t(); print(f"{t.__name__}: PASS")
```

**Output**

```text
test_heats_below_setpoint: PASS
test_sensor_fault_goes_safe_after_debounce: PASS
test_hysteresis_holds_state: PASS
```

Because the clock and sensor are injected, fault timing and debounce behavior are tested deterministically without waiting for real time or heating a physical system.

---

### Design for Diagnosability

#### Diagnostic Architecture

```mermaid
flowchart TB
    subgraph DEV[Device / ECU / PLC]
        SENS[Sensors + Actuators] --> APP[Application]
        APP --> MON[On-board Monitors: range, plausibility, watchdog, model residuals]
        MON --> DEM[Diagnostic Event Manager: debounce, DTC, freeze-frame]
        DEM --> NVM[(Non-volatile Fault Memory + Logs)]
        DEM --> DIAG[Diagnostic Service Server: UDS / OPC UA / vendor]
    end
    subgraph EDGE[Edge / Gateway]
        GW[Diagnostic Gateway + Data Filtering]
    end
    subgraph BACK[Backend / Cloud]
        FLEET[Fleet Analytics + Digital Twin]
        KB[Diagnostic Knowledge Base: fault trees, rules, ML models]
        SVC[Service Tool / Technician App]
    end
    DIAG --> GW
    GW --> FLEET
    FLEET --> KB
    KB --> SVC
    SVC -->|routines, reflash, config| GW
```

#### On-Board Detection Mechanisms

| Mechanism | Detects | Notes |
| --- | --- | --- |
| **Range check** | Out-of-range sensor values | Simple; misses in-range drift |
| **Rate-of-change check** | Implausible dynamics | Tune to plant physics |
| **Plausibility / cross-check** | Sensor disagreement, redundancy mismatch | Needs independent signals |
| **Model-based residual** | Deviations from a plant or observer model | Sensitive; needs a validated model |
| **Timeout / alive counter** | Lost or stale messages | Standard in bus communication |
| **E2E protection (CRC, sequence)** | Corruption, repetition, loss | Network diagnostics |
| **Watchdog and program-flow monitoring** | Software hangs, control-flow errors | Independent watchdog preferred |
| **Actuator readback** | Stuck or open-circuit actuator | Current/position feedback |
| **Statistical / signature-based** (vibration spectra, motor current signature analysis) | Mechanical wear, bearing faults | Predictive maintenance |
| **Machine-learned anomaly detectors** | Unmodeled anomalies | Require training data; explainability and false-alarm control are challenges |

Model-based residual generation with an observer $\dot{\hat{x}} = A\hat{x} + Bu + L(y - C\hat{x})$:

$$r(t) = y(t) - C\hat{x}(t), \qquad \text{alarm if } \lVert r(t) \rVert > \tau$$

Threshold $\tau$ trades false alarms against missed detections; adaptive thresholds and statistical tests (CUSUM, chi-square) are common improvements. Fault signatures in the residual vector enable isolation when different faults affect different residual components (structured residuals).

#### Debouncing and Fault Confirmation

Transient disturbances must not create false faults. Counter-based debouncing increments a counter while a test fails and decrements it while it passes; a fault is confirmed at a threshold $N_{fail}$ and healed at a lower bound. The confirmation delay must fit within the FTTI:

$$N_{fail} \cdot T_{test} + t_{react} \le \text{FTTI}$$

#### Fault Isolation Using a Dependency Model

A diagnostic matrix (D-matrix) maps faults to tests. Rows are fault candidates $F_i$, columns are tests $T_j$, and entry $d_{ij} = 1$ if fault $F_i$ causes test $T_j$ to fail.

| Fault \ Test | T1 Voltage low | T2 Speed mismatch | T3 Comm timeout | T4 Current high |
| --- | --- | --- | --- | --- |
| F1 Supply sag | 1 | 1 | 0 | 0 |
| F2 Encoder fault | 0 | 1 | 0 | 0 |
| F3 Bus disconnect | 0 | 0 | 1 | 0 |
| F4 Motor winding short | 0 | 1 | 0 | 1 |

Observed failing tests form a **syndrome**. Faults with identical columns cannot be distinguished by the current test set (ambiguity group); adding a test (or a probe point) that separates them improves isolability. Test-selection can be optimized as a minimum-cost test set covering all fault pairs (a set-cover style problem). Model-based diagnosis methods include consistency-based diagnosis (De Kleer and Williams style), Bayesian networks, fault trees, and structural analysis of analytical redundancy relations.

#### Example: Syndrome-Based Fault Isolation (Python)

```python
D = {  # fault -> set of tests expected to fail
    "F1_supply_sag":   {"T1", "T2"},
    "F2_encoder":      {"T2"},
    "F3_bus_lost":     {"T3"},
    "F4_motor_short":  {"T2", "T4"},
}

def diagnose(failed_tests):
    """Return candidate faults whose signature matches, ranked by consistency."""
    failed = set(failed_tests)
    results = []
    for fault, sig in D.items():
        missing = len(sig - failed)      # expected but not observed
        extra   = len(failed - sig)      # observed but not explained
        if missing == 0 and extra == 0:
            results.append((0, fault, "exact match"))
        elif missing == 0:
            results.append((extra, fault, f"explains all but {extra} symptom(s)"))
    return sorted(results)

print(diagnose({"T2"}))
print(diagnose({"T2", "T4"}))
print(diagnose({"T1", "T2"}))
print(diagnose({"T3", "T4"}))
```

**Output**

```text
[(0, 'F2_encoder', 'exact match')]
[(0, 'F4_motor_short', 'exact match'), (1, 'F2_encoder', 'explains all but 1 symptom(s)')]
[(0, 'F1_supply_sag', 'exact match'), (1, 'F2_encoder', 'explains all but 1 symptom(s)')]
[]
```

The last case returns no candidates because no single fault explains both symptoms; this signals a multiple-fault situation or an incomplete fault model, which the diagnostic system should report explicitly instead of forcing a wrong answer.

---

### Diagnostic Standards and Protocols

| Standard / Protocol | Domain | Key Elements |
| --- | --- | --- |
| **ISO 14229 (UDS)** | Automotive, adopted in other industries | Services: session control, read/clear DTC, read data by identifier, routine control, security access, ECU reset, download/upload |
| **ISO 15765 (DoCAN)** | Automotive | Transport protocol for diagnostics over CAN |
| **ISO 13400 (DoIP)** | Automotive | Diagnostics over IP/Ethernet |
| **ISO 15031 / SAE J1979 (OBD-II)** | Emissions diagnostics | Standardized DTCs and PIDs |
| **SAE J1939** | Heavy vehicles, machinery | Diagnostic messages (DM1, DM2, and others) |
| **AUTOSAR Diagnostic Event Manager (Dem) and Diagnostic Communication Manager (Dcm)** | Automotive software | Event debouncing, DTC storage, freeze frames |
| **OPC UA Alarms and Conditions, Diagnostics** | Industrial automation | Standard information model for alarms, states, and events |
| **PROFINET diagnostics, IO-Link events, EtherCAT diagnostics, CIP diagnostics** | Fieldbus | Channel-level and device-level diagnostics |
| **NAMUR NE 107** | Process industry | Device status signals: failure, function check, out of specification, maintenance required |
| **MIMOSA OSA-CBM, ISO 13374** | Condition monitoring | Data processing architecture from acquisition to prognosis |
| **ISO 17359, ISO 13379, ISO 13381** | Condition monitoring and prognostics | General guidelines, data interpretation, prognostics |
| **IEEE 1856** | Prognostics and health management | Framework for PHM |
| **Asset Administration Shell** | Industry 4.0 | Standardized submodels, including diagnostic and maintenance information |

A Diagnostic Trouble Code (DTC) record commonly includes: code, status bits (test failed, confirmed, pending, warning indicator requested), occurrence counter, first/last failure timestamps, and a **freeze frame** capturing the environmental data at the time of fault (speed, temperature, supply voltage, mode). Freeze frames give investigators the context needed for root-cause analysis and reproduction.

---

### Observability: Logging, Tracing, and Telemetry

#### Instrumentation Layers

| Layer | Data | Techniques |
| --- | --- | --- |
| **Signals** | Sensor/actuator values, internal variables | Data loggers, calibration tools (XCP, CCP), OPC UA subscriptions |
| **Events** | State changes, alarms, mode transitions | Structured event logs with timestamps and severity |
| **Traces** | Execution flow, scheduling, message timing | Hardware trace (ETM), OS tracing (LTTng, Tracealyzer, ARINC 653 health logs), distributed tracing (OpenTelemetry) |
| **Network** | Frames, packets, latencies | Bus analyzers, TSN monitoring, port mirroring |
| **Health indicators** | Derived features (vibration RMS, temperature trends) | Edge analytics |
| **Configuration and version** | Software/firmware/parameter versions | Inventory via AAS or asset management |

#### Design Rules for Diagnostic Logging

1. **Time-synchronize** all data sources (gPTP/PTP, GNSS) so cross-device events can be correlated.
2. **Use structured, versioned formats** (JSON, Protobuf, MDF4) with schema documentation.
3. **Ring buffers** and triggered capture (pre-trigger and post-trigger windows) balance memory against usefulness.
4. **Budget the overhead**: logging must not break real-time deadlines (probe effect). Estimate

$$U_{total} = U_{app} + U_{diag} \le U_{bound}$$

so that diagnostic tasks are included in schedulability analysis.

5. **Log at the right level**: severity levels, rate limits, and deduplication avoid log floods during cascading faults.

6. **Protect data**: integrity (signing or hash chains), confidentiality where personal or proprietary data exist, and access control for diagnostic sessions.

7. **Retain black-box data** for incident analysis (event data recorder style).

#### Data Bandwidth Estimate

For $S$ signals sampled at $f_s$ with $b$ bytes per sample plus per-record overhead $h$:

$$B = S \cdot f_s \cdot (b + h)$$

Edge-side compression, event-based reporting, and feature extraction (send health indicators, not raw waveforms) reduce backhaul cost.

---

### Fault Injection

Fault injection deliberately introduces faults to verify detection, isolation, and reaction, and to estimate coverage.

| Level | Method | Examples |
| --- | --- | --- |
| **Software-implemented (SWIFI)** | Corrupt memory, registers, or variables; alter return codes | Debugger scripts, compiler-based instrumentation |
| **Model-level** | Insert faults into simulation models | Simulink Fault Injection, Modelica fault models |
| **HIL signal-level** | Open/short circuits, sensor offset, noise, stuck-at on I/O | Fault insertion units (FIUs) in HIL |
| **Network-level** | Drop, delay, corrupt, or replay messages | Bus simulators, network emulators (for example, Linux `tc netem`), TSN test gear |
| **Hardware-level** | Radiation, voltage glitches, laser, EMI | Qualification testing, security evaluation |
| **Chaos-engineering-style** | Kill processes, exhaust resources | Edge and cloud components of CPS |

A statistical estimate of detection coverage from $n$ injected faults with $k$ detected has a binomial confidence interval. A simple normal-approximation interval for coverage $\hat{c} = k/n$ is

$$\hat{c} \pm z_{\alpha/2}\sqrt{\frac{\hat{c}(1-\hat{c})}{n}}$$

which is unreliable near 0 or 1 and for small $n$ (use Wilson or Clopper-Pearson intervals in those cases). Claiming a high coverage such as 99% with confidence requires a large number of injections, or analytical support.

Safety practices: fault injection on live plants should be limited to safe scenarios; hazardous faults are exercised in simulation or on HIL benches with protective measures.

---

### Prognostics and Predictive Maintenance

Beyond diagnosing present faults, Industry 4.0 CPS estimate degradation trends and remaining useful life (RUL).

```mermaid
flowchart LR
    A[Data Acquisition: vibration, current, temperature] --> B[Signal Processing + Feature Extraction]
    B --> C[Health Indicator Construction]
    C --> D[Condition Assessment: normal / degraded / faulty]
    D --> E[Diagnosis: fault type + location]
    E --> F[Prognosis: RUL estimation]
    F --> G[Decision Support: schedule maintenance]
    G --> H[Feedback: update models + thresholds]
```

Approach families:

| Approach | Description | Data Needs |
| --- | --- | --- |
| **Physics-based** | Degradation models (fatigue, wear laws) | Physical parameters |
| **Data-driven** | Regression, survival analysis, neural networks on run-to-failure data | Large labeled datasets |
| **Hybrid** | Physics-informed with data-calibrated parameters | Moderate |
| **Digital twin-based** | Synchronized model updated by field data | Continuous data flow, validated model |

A simple RUL estimate by extrapolating a degradation indicator $h(t)$ that crosses failure threshold $h_{th}$ at time $t_f$:

$$RUL(t) = t_f - t, \qquad t_f = \min\{\tau : h(\tau) \ge h_{th}\}$$

The estimate should be reported with uncertainty (for example, a prediction interval), and metrics such as prognostic horizon and alpha-lambda accuracy are used to evaluate quality. Failure modes not represented in training data will not be predicted (limitation of data-driven methods).

---

### Digital Twins for Testing and Diagnosis

- **Virtual commissioning**: Test PLC code against a plant model before physical installation, reducing on-site risk and time.
- **Twin-in-the-loop diagnosis**: Compare measured behavior with twin predictions; residuals point to faults or model drift.
- **Scenario replay**: Replay recorded field data through the twin to reproduce and analyze incidents.
- **What-if analysis**: Evaluate remedial actions before applying them to the physical asset.
- **Synchronization contract**: Define update rate, fidelity, latency, and parameter identification procedures; an unsynchronized twin can produce false diagnoses.

Interfaces such as FMI (FMUs), OPC UA, and the Asset Administration Shell support exchange between the twin, test benches, and diagnostic tools.

---

### Testing Machine-Learning-Enabled and Autonomous CPS

- **Specification difficulty**: Perception and learned controllers lack complete formal specifications; use scenario coverage, metamorphic relations, and safety envelopes.
- **Operational design domain (ODD)** definition and coverage metrics.
- **Runtime monitoring and out-of-distribution detection** to trigger fallback.
- **Simplex / runtime assurance**: A verified safety controller bounds the learned component, and testing focuses on the switching logic and the safe controller.
- **Data-centric testing**: Dataset coverage, label quality, drift detection.
- **Relevant guidance**: ISO 21448 (SOTIF), ISO/PAS 8800 (AI in road vehicles), UL 4600 (autonomous products), and sector-specific initiatives. [Unverified: exact scope and status of individual documents should be confirmed against current publications.]

---

### Security Considerations

Diagnostic and test interfaces are attractive attack surfaces.

| Risk | Countermeasure |
| --- | --- |
| Open debug ports (JTAG/SWD) allow firmware extraction or modification | Lock or fuse-disable in production; authenticated debug unlock |
| Unauthenticated diagnostic services allow unsafe actions (reflash, actuator tests) | UDS Security Access with strong challenge-response, session control, role-based authorization, certificate-based authentication (for example, authenticated diagnostics in ISO 14229-1 amendments) |
| Remote diagnostics enable unauthorized access | Mutual TLS, VPN, just-in-time access, audit logs |
| Logs leak sensitive data | Data minimization, encryption, anonymization |
| Test modes left enabled in field devices | Build configurations that remove test hooks; production-state checks |
| Fault-triggered safe states used for denial of service | Rate limiting, graduated reactions, anomaly correlation |
| Tampered logs hide attacks | Signed logs, secure time, remote log forwarding |

Diagnostic actions that can move actuators must be blocked unless preconditions (for example, vehicle stationary, machine in maintenance mode) are met, ensuring safety even for authorized users.

---

### Design Methodology

```mermaid
flowchart TD
    A[Define testability + diagnosability requirements: coverage, isolation, MTTR, FTTI] --> B[Fault model + FMEA/FTA/STPA]
    B --> C[Allocate detection mechanisms + test points]
    C --> D[Build D-matrix / dependency model; analyze isolability]
    D --> E{Ambiguity groups acceptable?}
    E -->|No| F[Add tests, sensors, or probes]
    F --> C
    E -->|Yes| G[Design diagnostic interfaces: DTCs, logs, telemetry, security]
    G --> H[Implement with test seams: DI, HAL, virtual time]
    H --> I[Verify: unit, MIL/SIL/PIL/HIL, fault injection]
    I --> J[Measure coverage: structural, requirements, diagnostic]
    J --> K[Deploy with telemetry + update path]
    K --> L[Field feedback: improve thresholds, tests, models]
    L --> B
```

Recommended practices:

1. **Set measurable targets early**: required diagnostic coverage, maximum ambiguity group size, mean time to repair (MTTR), false alarm rate, and reaction time within FTTI.
2. **Derive diagnostics from hazard and failure analyses** (FMEA, FTA, STPA), not only from convenience.
3. **Provide observability budgets**: Reserve CPU, memory, and bandwidth for diagnostics in the resource plan.
4. **Test the tests**: Validate diagnostic thresholds with fault injection and mutation-style checks.
5. **Automate**: CI pipelines run unit, SIL, and nightly HIL regressions with coverage tracking and traceability to requirements.
6. **Keep test and diagnostic code paths identical to production**, or clearly justify differences (test-only builds can hide defects).
7. **Plan for calibration and end-of-line test** as part of the design, including self-identification of hardware variants.
8. **Handle variants and configurations** using product-line test strategies (sampling of the configuration space, feature-model-based selection).
9. **Support field servicing**: readable messages, guided troubleshooting, unambiguous replaceable-unit boundaries (line replaceable units, LRUs).
10. **Close the loop**: Feed field failure data back into the requirements, fault models, and test suites.

---

### Industry 4.0 Application Examples

| Application | Testability / Diagnosability Provisions |
| --- | --- |
| **CNC machine or machining center** | Spindle current and vibration monitoring, axis following-error diagnostics, virtual commissioning of NC/PLC programs, remote service via OPC UA |
| **Robotic work cell** | Joint torque and encoder plausibility, safety function tests (STO, SLS) at defined intervals, digital twin for program validation, event logging for collision analysis |
| **Automated guided vehicles / mobile robots** | Sensor cross-checks (LiDAR, odometry), scenario-based simulation tests, record/replay of navigation logs, OTA diagnostics with fleet analytics |
| **Automotive ECU / software-defined vehicle** | UDS/DoIP diagnostics, AUTOSAR Dem/Dcm, HIL regression, fleet data collection with privacy controls |
| **Process plant (valves, pumps, analyzers)** | NAMUR NE 107 status signals, partial stroke testing for safety valves, asset management via device descriptions (FDT/DTM, EDDL, FDI) |
| **Smart grid / power electronics** | Grid-fault ride-through testing on HIL (power-hardware-in-the-loop), converter diagnostics, protection relay event records |
| **Wind turbines / heavy machinery** | Condition monitoring of gearboxes and bearings, SCADA-based anomaly detection, RUL estimates for maintenance planning |
| **Edge gateways and IIoT nodes** | Health endpoints, distributed tracing, remote logging, secure over-the-air update with rollback |

---

### Common Pitfalls

- **Adding diagnostics late**: Lacking sensors, test points, or spare bandwidth makes isolation infeasible.
- **Observability without controllability**: Ability to see but not stimulate internal states limits test depth.
- **Ignoring the plant model validity**: HIL and SIL results are only as valid as the plant model; unvalidated models produce false confidence.
- **Probe effect**: Instrumentation or logging changes timing, hiding or creating race conditions and deadline misses.
- **Threshold tuning on ideal data**: Detectors calibrated in the lab produce false alarms under real noise, temperature drift, and aging.
- **Missing debounce and healing rules**: Transient conditions flood fault memory or trigger unnecessary safe-state reactions.
- **Single-fault assumption**: Real failures occur as cascades and multiple faults; diagnostic logic must handle unexplained syndromes.
- **Ambiguity groups too large**: Technicians replace multiple parts ("shotgun maintenance") because tests cannot separate causes.
- **Test-only code and modes shipping in production**: Backdoors and debug ports become vulnerabilities.
- **Coverage as a goal**: 100% structural coverage with weak assertions does not prove correctness; pair coverage with meaningful oracles and mutation analysis.
- **Non-reproducible failures**: No record/replay, no time synchronization, and no environment capture make intermittent faults unresolvable.
- **Data overload**: Collecting everything without a plan burdens networks and storage, and obscures the signal.
- **Neglecting maintenance workflows**: Diagnostic messages must be understandable and actionable for the service organization.
- **Unmanaged diagnostic software updates**: Changes to thresholds or tests without regression and safety re-validation can invalidate certification evidence.
- **Overreliance on machine-learning anomaly detection** without explanation, baselines, and human review procedures.

---

**Conclusion**

Design for testability and diagnosability makes CPS verifiable before deployment and maintainable afterward. Testability rests on controllability and observability, modular architectures with test seams, deterministic or replayable execution, and a multi-level test strategy from unit tests through model-, software-, processor-, and hardware-in-the-loop to field validation. Diagnosability adds fault models, on-board monitors, debounced fault confirmation, dependency-model-based isolation, standardized diagnostic protocols (UDS, OPC UA, NAMUR NE 107), structured telemetry, and prognostics for predictive maintenance. Fault injection, coverage metrics, and digital twins provide evidence that these mechanisms work, while security controls ensure that test and diagnostic access does not become an attack path. Effective programs set measurable targets early, derive diagnostics from hazard analysis, reserve resources for observability, and close the loop with field data.

**Related Topics**

- Fault detection, isolation, and recovery (FDIR) algorithms
- Model-based diagnosis and structural analysis of analytical redundancy
- Signal Temporal Logic, falsification, and runtime verification
- Hardware-in-the-loop and power-hardware-in-the-loop test benches
- Virtual commissioning and digital twin synchronization
- ISO 26262 and IEC 61508 diagnostic coverage and verification requirements
- UDS, DoIP, and AUTOSAR Dem/Dcm
- OPC UA alarms, conditions, and diagnostics; NAMUR NE 107
- Condition monitoring and remaining useful life estimation (ISO 13374, ISO 13381)
- Fault injection tools and methodology
- MC/DC coverage and mutation testing
- Testing learned components: SOTIF, scenario-based testing, and runtime assurance
- Secure debug, authenticated diagnostics, and secure logging
- Record/replay and time-synchronized distributed tracing
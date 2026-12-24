## PLC Simulators and Emulators


### Overview

A **PLC simulator** is software that imitates a programmable logic controller well enough to execute control logic without the physical controller. A **PLC emulator** goes further and replicates the controller's hardware and firmware behavior, so the same compiled program or firmware image that runs on the real device can run unchanged on a PC. A **soft PLC** (software PLC) is a full PLC runtime that executes on a general-purpose or industrial PC. It can act as a production controller or as a test target.

Vendors and users apply these terms loosely. A product marketed as a "simulator" may behave much like an emulator, and a "virtual controller" may sit anywhere between the two. Evaluate each product by what it actually reproduces (see the fidelity dimensions below), not by its name.

Simulators and emulators let engineers execute, debug, and test control logic before hardware exists, without risking equipment or product, and repeatedly and automatically. Their results are only as trustworthy as the fidelity of the controller imitation and of the plant model attached to it.

**Key Points**

- Simulation, emulation, and soft PLC runtimes differ in **fidelity**, **cost**, and **setup effort**. Choose the lowest fidelity that answers the question being asked.
- A controller simulator alone is not enough for closed-loop testing. It needs a **plant model** (the simulated process, machine, or field I/O) connected through an I/O interface.
- Simulated scan timing, communication behavior, diagnostics, and retentive memory handling usually **differ from real hardware**. Verify the differences for your platform.
- **Deterministic, lockstep execution** (advancing the controller and model together, scan by scan) makes tests repeatable. Free-running real-time coupling is more realistic but less repeatable.
- Passing a simulation demonstrates consistency with the model. It does not prove correct behavior on the real plant, and it does not replace Factory or Site Acceptance Testing or safety validation.
- Simulators with network connectivity can create hazards, such as address conflicts with real controllers. Isolate simulation networks from production networks.
- Capabilities such as APIs, headless operation, time scaling, supported protocols, and licensing vary by vendor and version, so verify them in current documentation before designing around them.

---

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Simulator** | Software that reproduces the functional behavior of a controller (instruction execution, scan cycle, memory model) without necessarily replicating firmware or hardware. |
| **Emulator** | Software that replicates the controller's hardware and firmware environment closely enough to run the original binary or firmware image. |
| **Soft PLC / Software PLC** | A PLC runtime implemented in software on a PC or embedded computer. It may run as a real controller or as a test target. |
| **Virtual controller / Virtual PLC** | A vendor term for a software instance of a controller, often with an API and network adapters. Fidelity varies by product. |
| **Scan cycle** | The repeating sequence of reading inputs, executing the program, and writing outputs. |
| **Scan time ($T_{scan}$)** | The duration of one complete scan cycle. |
| **Plant model** | A mathematical or physical-behavior model of the process, machine, or field devices that the controller commands. |
| **Software-in-the-Loop (SIL)** | Running the real control program on a software controller connected to a plant model. |
| **Hardware-in-the-Loop (HIL)** | Running the program on a real controller whose I/O connects to a simulator that imitates the plant. |
| **Virtual commissioning** | Testing and debugging control logic against a digital model of the machine or plant (often 3D or physics-based) before physical installation. |
| **Digital twin** | A software representation of an asset or process kept consistent with the real system. Usage of the term varies, and some twins are static models. |
| **Co-simulation** | Running multiple simulation tools together, exchanging data at defined time steps. |
| **FMI / FMU** | The Functional Mock-up Interface standard and its exported model units, used to exchange and co-simulate dynamic models between tools. |
| **I/O mapping** | The association between program variables and physical or simulated input and output points. |
| **Lockstep execution** | A mode in which the controller advances only when the test harness commands it, so the controller and model stay synchronized scan by scan. |
| **Time scaling** | Running simulated time faster or slower than wall-clock time. |
| **Fault injection** | Deliberately introducing failures (sensor faults, communication loss, stuck outputs) into a simulation. |
| **Retentive memory** | Variables whose values are preserved across power cycles or mode changes. |
| **Fidelity** | The degree to which a simulation reproduces the behavior of the real system. |

---

### Fidelity Spectrum

PLC test environments form a spectrum. Moving right increases realism and also cost, setup effort, and scarcity of resources.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="100%" role="img" aria-labelledby="spec1">
<title id="spec1">PLC Test Environment Fidelity Spectrum (svg_diagram)</title>
<rect x="0" y="0" width="900" height="320" fill="#ffffff" stroke="#cfd8e3" />
<text x="450" y="32" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">PLC Test Environment Fidelity Spectrum (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="13" fill="#111111" text-anchor="middle">
<rect x="25" y="70" width="195" height="130" rx="8" fill="#e8f0fe" stroke="#1971c2" />
<text x="122" y="98" font-weight="bold">IDE Built-in Simulation</text>
<text x="122" y="122">Logic execution only</text>
<text x="122" y="142">Simplified timing</text>
<text x="122" y="162">Minimal communications</text>
<text x="122" y="182">Fast, cheap, easy</text>
<rect x="245" y="70" width="195" height="130" rx="8" fill="#d3f9d8" stroke="#2b8a3e" />
<text x="342" y="98" font-weight="bold">Soft PLC Runtime on PC</text>
<text x="342" y="122">Real runtime engine</text>
<text x="342" y="142">Scriptable, parallelizable</text>
<text x="342" y="162">Protocols such as OPC UA</text>
<text x="342" y="182">Not target hardware timing</text>
<rect x="465" y="70" width="195" height="130" rx="8" fill="#fff3bf" stroke="#e67700" />
<text x="562" y="98" font-weight="bold">Firmware-level Emulation</text>
<text x="562" y="122">Near-target behavior</text>
<text x="562" y="142">Virtual network adapters</text>
<text x="562" y="162">APIs and multiple instances</text>
<text x="562" y="182">Licensing and PC load</text>
<rect x="685" y="70" width="195" height="130" rx="8" fill="#ffe3e3" stroke="#c92a2a" />
<text x="782" y="98" font-weight="bold">Hardware-in-the-Loop</text>
<text x="782" y="122">Real controller and I/O</text>
<text x="782" y="142">Real timing and fieldbus</text>
<text x="782" y="162">Scarce benches</text>
<text x="782" y="182">Highest cost and effort</text>
</g>
<line x1="40" y1="245" x2="860" y2="245" stroke="#495057" stroke-width="2" marker-end="url(#sp-arrow)" />
<text x="450" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Increasing fidelity, cost, and setup effort</text>
<text x="450" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#444444">Categories overlap in practice. Product capabilities vary by vendor and version.</text>
</svg>

#### Fidelity Dimensions

Fidelity has several independent dimensions. A product may be strong in some and weak in others.

| Dimension | Question to ask |
| --- | --- |
| **Functional** | Does every instruction and data type behave exactly as on the target, including edge cases such as overflow, rounding, and string handling? |
| **Timing** | Is scan time, timer resolution, and task scheduling representative, or is it dictated by the host PC? |
| **Memory model** | Are retentive variables, power-cycle behavior, and memory limits reproduced? |
| **Mode transitions** | Are STOP, RUN, startup, and restart behaviors reproduced, including initialization routines? |
| **Communications** | Which protocols are supported, and is behavior (timeouts, connection limits, diagnostics) close to real devices? |
| **Hardware diagnostics** | Can module failures, rack faults, and diagnostic events be simulated? |
| **Firmware behavior** | Does the product run the actual firmware or a re-implementation? |
| **Safety functions** | Is the safety program supported, and to what extent? |
| **Motion and special modules** | Are drives, motion control, counters, and technology modules represented? |
| **Security features** | Are access protection, certificates, and secure communication behaviors reproduced? |

#### What Simulators Commonly Do Not Reproduce

The exact gaps depend on product and version, so verify each one in vendor documentation and by testing.

| Typically differs | Consequence |
| --- | --- |
| **Real-time determinism** | A PC with a general-purpose operating system introduces jitter. Scan time may not match the target. |
| **Scan time and CPU load** | A program that fits within the cycle on a PC may not on a small controller. |
| **Fieldbus timing and diagnostics** | Bus cycle effects, device startup order, and wiring faults are mostly absent. |
| **Hardware failures** | Module removal, wire breaks, and power dips need explicit simulation, where supported. |
| **Analog signal behavior** | Noise, drift, calibration offsets, and conversion artifacts are absent unless modeled. |
| **Firmware quirks and errata** | Known behaviors of specific firmware versions may not be reproduced. |
| **Safety certification behavior** | A simulated safety function is not validation of the certified safety system. |
| **Memory and retention** | Battery or flash retention behavior may be approximated. |
| **Security and access control** | Authentication and certificate handling may differ. |

---

### Simulation Architecture

A closed-loop test environment has four parts: the controller (simulated, emulated, or soft), the I/O interface, the plant model, and the test harness that orchestrates scenarios and records results.

```mermaid
flowchart LR
    subgraph HOST["Test Host (PC / VM / CI Runner)"]
        T["Test Harness and Scenarios"]
        P["Simulated / Emulated / Soft PLC"]
        I["I/O Interface (shared memory, API, OPC UA, fieldbus emulation)"]
        M["Plant Model (process, machine, field devices)"]
    end
    T -- "set inputs, faults, step commands" --> I
    I <--> P
    I <--> M
    P -- "outputs" --> I
    M -- "sensor values" --> I
    T -- "read state, assert, log" --> R["Results: logs, JUnit XML, traces"]
    T -.-> H["HMI / SCADA (optional, for operator tests)"]
    H -.-> P
```

#### I/O Interface Options

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| **Direct tag / memory access** | The harness reads and writes controller variables through an API or shared memory. | Fast, precise, easy to automate | Bypasses I/O mapping and communication code, so it does not test them |
| **Simulated I/O image** | The simulator exposes input and output process images that the harness manipulates. | Exercises the real I/O mapping | Product-specific |
| **OPC UA** | The soft or virtual PLC exposes variables through an OPC UA server. | Standard, widely supported by test libraries | Update rate and timing are not deterministic by default |
| **Modbus TCP** | The controller acts as a Modbus server or client. | Simple, open, widespread library support | Limited data model, address mapping must be defined |
| **Native vendor protocols** | For example, EtherNet/IP, PROFINET, or S7 communication on virtual or physical network adapters. | Closest to real HMI and SCADA behavior | Setup complexity, adapter and licensing constraints |
| **Fieldbus emulation** | The simulator emulates remote I/O devices and bus behavior. | Tests device configuration and network layout | Rarely complete, and reproduces little of real bus timing |
| **Co-simulation (FMI)** | A plant model exported as an FMU is stepped alongside the controller. | Standardized model exchange | Requires a master that manages time stepping |
| **Custom drivers / sockets** | Application-specific bridges. | Flexible | Maintenance cost, risk of untested bridge code |

#### Execution and Synchronization Modes

| Mode | Description | Repeatability | Realism | Typical use |
| --- | --- | --- | --- | --- |
| **Free-running real time** | Controller and model each run on their own clocks and exchange data asynchronously. | Low | Higher | Operator training, HMI demonstrations, soak tests |
| **Lockstep (single-step)** | The harness advances the controller by a defined number of scans, then advances the model by the matching time. | High | Lower | Automated regression tests, fault injection, debugging |
| **Scaled time** | Simulated time runs faster or slower than wall-clock time, where supported. | Medium to high | Depends on model | Long sequences and batch cycles |
| **Deterministic replay** | Recorded inputs are replayed to reproduce a past behavior. | Very high | Depends on recording | Regression and incident analysis |

Where the product supports it, lockstep operation lets assertions be made at precise scan counts and makes failures reproducible.

---

### Timing Considerations

#### Real Controller Response Time

On a physical controller with cyclic I/O, the worst-case delay from an input change to the corresponding output change is commonly approximated as

$$T_{resp,max} \approx T_{in} + 2\,T_{scan} + T_{out}$$

where $T_{in}$ is the input module delay (filter and update time), $T_{out}$ is the output module delay, and the factor of two reflects an input change arriving just after the input image was sampled, so it waits almost one scan to be read and then one scan for the output image to be written. Bus update times add further terms on networked I/O. This is a typical approximation, and exact behavior depends on the platform's I/O update model.

A simulator that copies variables in memory typically has negligible $T_{in}$ and $T_{out}$, so simulated responses are faster than real ones. Tests of timing-critical behavior should add explicit delays to the model or be repeated on real hardware.

#### Time Scaling

Define the time scale factor as

$$S = \frac{\Delta t_{sim}}{\Delta t_{wall}}$$

where $\Delta t_{sim}$ is elapsed simulated time and $\Delta t_{wall}$ is elapsed real time. For the simulation to keep up, the wall-clock time to execute one scan and one model step must satisfy

$$T_{exec} \le \frac{T_{scan}}{S}$$

**Example:** with $T_{scan} = 100\ \text{ms}$ and $S = 10$, each scan plus model step must complete in about 10 ms of wall time. If the host cannot keep up, the simulation lags or its timing degrades, so confirm that the product maintains correct timer behavior at the chosen scale factor.

#### Plant Model Time Step

The model's integration step $\Delta t_{model}$ should be small enough to represent the fastest relevant dynamics. A common rule of thumb is

$$\Delta t_{model} \le \frac{\tau_{min}}{10}$$

where $\tau_{min}$ is the smallest time constant (or fastest dynamic of interest) in the model. When the model step is coarser than the scan time, the controller sees sensor values that change in discrete jumps. When it is much finer, computational cost rises without benefit. In lockstep operation, set the model step to an integer fraction of the scan period or to the scan period itself.

---

### Product Landscape

The tables below are indicative and not exhaustive. Product names, feature sets, licensing, and supported controller families change between versions, so confirm each point in current vendor documentation.

#### Vendor Simulators, Emulators, and Soft PLCs

| Vendor / Platform | Typical products or features | Notes |
| --- | --- | --- |
| **Siemens (SIMATIC)** | S7-PLCSIM (integrated simulation for S7-1200/S7-1500 in TIA Portal), S7-PLCSIM Advanced (virtual controllers, multiple instances, external API, network connectivity), SIMIT (signal- and process-level simulation) | PLCSIM Advanced supports controlling the simulation from external programs through an API. Supported protocols, time-scaling, and safety program support depend on version [Unverified for specific versions]. |
| **Rockwell Automation (Logix)** | Studio 5000 Logix Emulate (emulates Logix controllers on a PC with a virtual chassis), FactoryTalk Logix Echo (newer emulation product) | Emulation runs controller firmware logic on a PC. Product naming, version coverage, and licensing change over time, so confirm availability for your controller and software version [Unverified]. |
| **Beckhoff (TwinCAT 3)** | TwinCAT runtime on a PC acts as a soft PLC, with options for coupling to MATLAB/Simulink models | The same runtime can serve as a development target and a production controller. Real-time behavior depends on host configuration. Running in a virtual machine may limit real-time performance. |
| **CODESYS-based platforms** | Simulation mode in the IDE, CODESYS Control Win and Control for Linux soft PLC runtimes, CODESYS Test Manager | Many OEM controllers embed CODESYS. Features exposed by each OEM differ. |
| **Schneider Electric** | Built-in simulators in EcoStruxure Machine Expert and Control Expert | Scope depends on product line. |
| **Mitsubishi Electric** | GX Works3 with its simulator (GX Simulator3) | Scope depends on controller series. |
| **Omron** | Sysmac Studio with its built-in simulator | Includes a simulation environment for supported controllers. Verify motion and communication support. |
| **B&R** | Automation Studio with simulation runtime for target emulation | Verify features for your version. |
| **Open source** | OpenPLC Runtime and Editor, Beremiz, matiec (IEC 61131-3 to C compiler) | Useful for portable logic, education, and CI. Vendor-specific functions and libraries will not exist. |

#### Plant and Machine Simulation Tools

| Tool category | Examples | Typical role |
| --- | --- | --- |
| **3D machine and factory simulation** | Factory I/O, Emulate3D, Visual Components, Siemens Process Simulate, NX Mechatronics Concept Designer | Virtual commissioning, sequence and interlock verification, operator training |
| **Signal and process simulation** | SIMIT and similar platforms | Simulate field devices, drives, and process behavior at signal level |
| **Dynamic modeling** | MATLAB/Simulink, Modelica-based tools, FMI-compliant tools | Process and control-loop dynamics, co-simulation |
| **General-purpose scripting** | Python models coupled via OPC UA, Modbus, or vendor APIs | Lightweight custom models and automated tests |
| **Discrete-event simulation** | AnyLogic and similar | Throughput and logistics studies |

Third-party 3D tools such as Factory I/O advertise drivers for several controller platforms and protocols (for example vendor simulators, Modbus, and OPC). Driver availability depends on tool version [Unverified].

---

### Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| **Platform match** | Does it support the exact controller family, firmware level, and engineering software version used by the project? |
| **Fidelity needed** | Which of the fidelity dimensions matter for the tests planned? |
| **Automation interface** | Is there an API, command line, or scripting interface for headless operation and CI? |
| **Time control** | Does it support lockstep, single-step, and time scaling? |
| **Communications** | Which protocols and virtual adapters are supported, and are they sufficient for HMI and SCADA testing? |
| **Instances** | Can multiple instances run in parallel (for multi-controller systems and parallel pipelines)? |
| **Licensing** | Is unattended, virtualized, or concurrent use permitted? Are licenses node-locked, floating, or dongle-based? |
| **Safety support** | Can the safety program be loaded, and how are its results to be treated? |
| **Model integration** | Does it integrate with the plant simulation tools you plan to use? |
| **Host requirements** | What operating system, CPU, memory, and virtualization restrictions apply? |
| **Longevity** | Will the tool and its licenses remain available for the lifetime of the project and its maintenance? |

---

### Example: A Minimal Scan-Cycle Simulator

The following self-contained Python program illustrates the core of every simulator: a controller executing the classic *read inputs, execute logic, write outputs* cycle, in lockstep with a plant model. It is a teaching sketch and not a vendor tool. All values use integers (hundredths of a percent) to keep the arithmetic exact and the result deterministic.

The plant is a tank. When the pump is on, the level rises by 0.20 % per 100 ms scan. A constant outflow removes 0.05 % per scan. The controller uses hysteresis. The pump starts at or below 25 % and stops at or above 80 %.

**Example**

```python
from dataclasses import dataclass

SCAN_MS = 100        # simulated scan period (documentation only in this sketch)
LOW_ON = 2500        # 25.00 %, in hundredths of a percent
HIGH_OFF = 8000      # 80.00 %


@dataclass
class TankPlant:
    level: int = 2000       # 20.00 %
    inflow: int = 20        # hundredths of % gained per scan with pump on
    outflow: int = 5        # hundredths of % lost per scan

    def step(self, pump_on: bool) -> None:
        self.level += (self.inflow if pump_on else 0) - self.outflow


class PlcProgram:
    def __init__(self) -> None:
        self.pump_cmd = False       # state kept between scans, like a PLC variable

    def execute(self, level: int) -> bool:
        if level <= LOW_ON:
            self.pump_cmd = True
        elif level >= HIGH_OFF:
            self.pump_cmd = False
        return self.pump_cmd


def run(scans: int) -> None:
    plant = TankPlant()
    program = PlcProgram()
    last_cmd = None
    for k in range(scans):
        input_image = plant.level                     # 1. read inputs (snapshot)
        output_image = program.execute(input_image)   # 2. execute logic
        # 3. outputs are now applied to the plant
        if output_image != last_cmd:
            state = "ON" if output_image else "OFF"
            print(f"t={k * SCAN_MS / 1000:6.1f} s  level={input_image / 100:6.2f} %  pump={state}")
            last_cmd = output_image
        plant.step(output_image)                      # 4. plant advances one scan period


if __name__ == "__main__":
    run(1600)
```

**Output**



```
t=   0.0 s  level= 20.00 %  pump=ON
t=  40.0 s  level= 80.00 %  pump=OFF
t= 150.0 s  level= 25.00 %  pump=ON
```

**Explanation**

- Each loop iteration is one scan. The input image is a snapshot, so the logic sees a consistent set of inputs for the whole scan.
- The controller and plant advance together, which is lockstep execution. Rerunning the program always gives the same transitions, which makes assertions reliable.
- With the pump on, the level rises 15 hundredths of a percent per scan net, so it reaches 80.00 % after 400 scans (40.0 s). With the pump off, the level falls 5 hundredths per scan, so it returns to 25.00 % after 1100 further scans (150.0 s total).
- Extending the plant with a `sensor_stuck` flag or an outflow disturbance turns the same loop into a fault-injection test.
- A real simulator adds the many fidelity dimensions this sketch ignores: timers, data types, communications, modes, and diagnostics.

---

### Designing Programs for Simulation

#### Separate I/O Mapping from Logic

Keep the logic that uses signals independent of where those signals come from. A thin I/O layer that maps physical addresses to logic variables allows the same logic to run against real I/O, simulated I/O, or a test harness.

#### Simulation Switches Need Strict Control

Some teams embed simulation values in the program so that signals can be forced from the HMI during commissioning. This is useful but risky, because a simulation flag left active in production can mask a real sensor fault.

**Example**

```iecst
FUNCTION_BLOCK FB_AnalogIn
VAR_INPUT
    RawValue  : INT;             // from the physical I/O mapping
    RawMin    : INT := 0;
    RawMax    : INT := 27648;    // example normalized range, platform specific
    EngMin    : REAL := 0.0;
    EngMax    : REAL := 100.0;
    SimEnable : BOOL;            // MUST be FALSE in production
    SimValue  : REAL;
END_VAR
VAR_OUTPUT
    Value      : REAL;
    BadQuality : BOOL;
    SimActive  : BOOL;           // drive a visible, latched indication
END_VAR
VAR
    raw  : DINT;
    span : DINT;
END_VAR

raw  := INT_TO_DINT(RawValue);
span := INT_TO_DINT(RawMax) - INT_TO_DINT(RawMin);
SimActive := SimEnable;

IF SimEnable THEN
    Value      := SimValue;
    BadQuality := FALSE;
ELSIF span <= 0 THEN
    Value      := EngMin;
    BadQuality := TRUE;                       // invalid configuration
ELSE
    // underrange or overrange beyond a tolerance is treated as bad quality
    BadQuality := (raw < INT_TO_DINT(RawMin) - 500) OR (raw > INT_TO_DINT(RawMax) + 500);
    Value := EngMin + DINT_TO_REAL(raw - INT_TO_DINT(RawMin)) / DINT_TO_REAL(span) * (EngMax - EngMin);
END_IF
```

Guidance for simulation switches:

- Prefer excluding simulation code from production builds where the platform supports build variants or conditional compilation, instead of relying on a runtime flag.
- Where a runtime flag must exist, raise a clearly visible alarm whenever `SimActive` is TRUE, restrict who can set it, and log every change.
- Never allow simulation switches on safety-related signals.
- Syntax, data types, and conditional compilation features vary by platform.

#### Make Time Injectable

Logic that depends on timers is slow to test in real time. Provide elapsed time or tick counts as inputs where practical, use scaled time if the simulator supports it, or use short test constants while covering production timer values in a separate test.

#### Other Design Habits That Help

- Keep logic in function blocks with explicit inputs and outputs.
- Avoid hidden global state, or reset it in test setup.
- Provide a defined initialization routine so tests can bring the controller to a known state.
- Expose key internal states (sequence step, mode) as readable variables for assertions.

---

### Building the Plant Model

#### Model Levels

| Level | Description | Use |
| --- | --- | --- |
| **Signal stubs** | Static or scripted values for each input. | Early logic debugging, unit-like tests |
| **Behavioral model** | Simple rules: a valve opens, then a limit switch changes after a delay. | Sequence and interlock verification |
| **Dynamic process model** | Equations for flow, level, temperature, pressure. | Control-loop tuning, closed-loop scenarios |
| **Physics-based 3D model** | Geometry, kinematics, collisions, sensors in a 3D environment. | Virtual commissioning of machines |
| **Digital twin** | Model calibrated against the actual plant. | Operations support and what-if analysis (fidelity depends on calibration) |

Model only what the tests need. A model with unnecessary detail costs effort and may hide the behavior under test.

#### Elements Worth Modeling

- Actuator delays, travel times, and limit switch behavior.
- Sensor characteristics: range, resolution, noise, and failure modes (stuck, out of range, bad quality).
- Process disturbances and operating-point changes.
- Communication faults between the controller and devices.
- Feedback devices such as proof-of-run and position switches.

#### Validating the Model

A model that is not validated can make a flawed controller appear correct. Compare model outputs with recorded plant data where available, and quantify the error. A common measure is the root mean square error:

$$RMSE = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\left(y_i - \hat{y}_i\right)^2}$$

where $y_i$ are measured values and $\hat{y}_i$ are model predictions. Acceptable error depends on what the tests need to conclude. State the model's validity range and its known limitations alongside any test results.

---

### Test Strategies Using Simulators

```mermaid
flowchart TD
    A["Define test objectives and fidelity needed"] --> B["Select simulator / emulator / soft PLC"]
    B --> C["Prepare isolated test environment"]
    C --> D["Build I/O interface and plant model"]
    D --> E["Validate model against known data"]
    E --> F["Write scenarios: nominal, boundary, fault"]
    F --> G["Run in lockstep or scaled time"]
    G --> H["Collect results and traces"]
    H --> I{"All assertions pass?"}
    I -- "No" --> J["Diagnose: logic defect or model defect?"]
    J --> F
    I -- "Yes" --> K["Record evidence and known simulation limits"]
    K --> L["Proceed to bench, FAT, and SAT activities"]
```

#### Scenario Categories

| Category | Examples |
| --- | --- |
| **Nominal operation** | Normal start-up, production run, shutdown |
| **Boundary conditions** | Minimum and maximum levels, flows, speeds, recipe extremes |
| **Fault injection** | Sensor stuck or out of range, actuator fails to respond, communication loss |
| **Mode transitions** | Manual to automatic, automatic to maintenance, restart after stop |
| **Power-cycle behavior** | Retentive variable values, startup sequence, restart permissives |
| **Concurrency** | Simultaneous commands, operator actions at unexpected times |
| **Interlocks and permissives** | Every combination that should block or permit an action |
| **Alarms** | Triggering, latching, acknowledgment, return to normal |
| **Regression** | Previous test suite re-run after each change |
| **Soak / long-run** | Extended simulation under scaled time to detect drift and counter overflow |

#### Assertions That Work Well

- State assertions at fixed scan counts, in lockstep mode.
- Bounded-time assertions with a timeout (for example, "output becomes TRUE within 50 scans").
- Invariant assertions checked every scan (for example, "two mutually exclusive valves are never open together").
- Sequence assertions on ordered events captured in a log.

#### Example: Invariant Check in a Harness Loop

```python
def check_invariants(state: dict) -> list[str]:
    violations = []
    if state["inlet_valve_open"] and state["drain_valve_open"]:
        violations.append("Inlet and drain valves open together")
    if state["pump_running"] and state["tank_level"] < state["dry_run_level"]:
        violations.append("Pump running below dry-run level")
    return violations
```

A harness calls such a function after every simulated scan and fails the test on the first violation. Because lockstep execution is deterministic, the failure reproduces on rerun.

---

### Integration with Automated Testing

Simulators fit well into automated pipelines:

- **Soft PLC and virtual controller instances** can be started by scripts, loaded with a build artifact, driven by a test framework, and shut down after the run.
- **Test frameworks** (for example `pytest` with an OPC UA or vendor-API client) can run scenarios and emit JUnit XML, which most CI servers display.
- **Parallelism** depends on instance limits and licensing, so check concurrency terms.
- **Environment reset** between tests (restore a known state, clear retentive memory, reset the model) prevents tests from affecting each other.
- **Headless operation** may or may not be supported. Some products need an interactive desktop session, which complicates unattended runs [Unverified for specific products].
- **Pipeline minimums**: fail the run if fewer scenarios executed than expected, so a silent runner failure cannot report success.

---

### Virtual Commissioning

**Virtual commissioning** connects the real control program (on a simulator, emulator, or soft PLC) to a digital model of the machine, so that sequences, interlocks, and operator interfaces can be debugged before installation.

| Aspect | Benefit | Caveat |
| --- | --- | --- |
| **Earlier error discovery** | Logic, interlock, and sequence faults are found before the site visit | Only faults the model can expose are found |
| **Reduced on-site time** | Basic debugging is done in advance | Site conditions and wiring faults are still discovered on site |
| **Safer testing** | Collision or crash scenarios are tested without damage | Model fidelity limits the conclusions |
| **Operator familiarization** | Operators can review sequences and HMI | A simulator is not the same as the real process |
| **Parallel work** | Software can be tested while hardware is built | Interface definitions must be stable |

Treat virtual commissioning as a way to **reduce risk and shift effort earlier**, not as a substitute for physical FAT, SAT, loop checks, or safety validation. Claims about the time or cost saved depend on the project and should be measured locally.

---

### Operator Training and HMI Testing

Simulated controllers can drive HMI or SCADA applications without a plant:

- Operators can rehearse start-up, shutdown, and abnormal situations.
- Alarm configurations can be exercised and rationalized.
- Screens and navigation can be reviewed with operations staff.
- Trend, historian, and report configurations can be tested.

Check that the simulated controller reproduces the communication behavior the HMI relies on, such as tag update rates, connection loss behavior, and diagnostics. If it does not, the HMI may behave differently with real devices.

---

### Safety and Regulated Considerations

- **Safety programs.** Support for safety programs in simulators varies. Even when a safety program can be loaded and run, simulation does not constitute validation of the safety function, the certified hardware, or its diagnostics. Safety verification and validation follow the lifecycle procedures required by applicable functional safety standards (for example IEC 61508, IEC 61511, ISO 13849).
- **Regulated environments.** In validated systems (for example GxP), a simulator or emulator used to generate test evidence may need qualification proportionate to risk, and test records must be controlled. Consult your quality unit on whether simulated testing may support formal validation evidence.
- **Documented limits.** Record which simulator, version, plant model, and settings produced each result, along with the known fidelity limitations, so reviewers can judge the evidence.
- **Traceability.** Link scenarios and results to requirements and change requests.

---

### Network and Security Considerations

Simulators that expose network interfaces can interfere with real systems or be a security risk.

| Risk | Mitigation |
| --- | --- |
| **IP address conflicts** with real controllers | Use an isolated test network or an unrelated address range. Disable bridging to production networks. |
| **Simulated and real devices answering the same protocol requests** | Keep simulation hosts off the production control network. |
| **Accidental download to the wrong target** | Use clearly distinguished device names, address ranges, and visible banners in the engineering tool. |
| **Unpatched or unmanaged test hosts** | Harden and patch test machines. Treat them as part of the controlled infrastructure. |
| **Sensitive logic on uncontrolled PCs** | Apply access control, encryption, and backup policies to hosts storing projects. |
| **Credentials embedded in test projects** | Use test-only credentials and a secret store. |
| **Simulation code or flags reaching production** | Use build variants, review, and release checks. |

Review vendor and industrial security guidance (such as IEC 62443 and NIST SP 800-82) when placing simulation infrastructure.

---

### Infrastructure and Licensing

- **Host sizing.** Emulators and 3D plant simulations can be CPU- and memory-intensive. Capacity-test parallel runs.
- **Virtual machines.** Many tools run in virtual machines, but real-time behavior, hardware dongles, and vendor licensing terms may not allow it. Verify before standardizing on VMs.
- **Licenses.** Check node-locked versus floating terms, concurrent instance limits, and rules for unattended or automated use.
- **Version pinning.** Record simulator, engineering software, firmware-emulation level, and library versions, and archive installers and licensing details so that old projects can be retested later.
- **Environment as code.** Define test hosts through scripts or images so they can be recreated.

---

### Interpreting Results Responsibly

| Observation | Appropriate interpretation |
| --- | --- |
| All scenarios pass in simulation | The logic is consistent with the model and the scenarios tried. This is not proof of correct behavior in the plant. |
| A scenario fails | It may be a logic defect, a model defect, a simulator limitation, or a wrong test expectation. Diagnose before changing logic. |
| Timing results look good | The simulator's timing may be faster or slower than real hardware. Confirm timing-critical behavior on target. |
| A communication test passes | Protocol-level behavior is plausible. Real network load, noise, and device quirks are untested. |
| Coverage of scenarios is high | It reflects the scenarios written, not necessarily the real operating envelope. |

A useful habit is to write a short **simulation limitations statement** with each test report that lists the model's validity range, what the simulator does not reproduce, and what must still be verified on hardware and at the site.

---

### Common Pitfalls

- **Treating simulation success as plant readiness.** Simulators confirm consistency with a model. Hardware, wiring, and process realities still need FAT and SAT.
- **Unvalidated plant models** that make faulty logic look correct.
- **Assuming identical timing**, which hides scan-time and response-time problems.
- **Testing only nominal behavior.** Fault injection is where the value of simulation is greatest.
- **Bypassing I/O mapping** through direct tag writes, so I/O configuration errors go undetected.
- **Simulation flags left enabled in production**, masking real faults.
- **Connecting simulators to production networks**, causing address conflicts or accidental downloads.
- **Ignoring retentive memory and restart behavior**, since many simulators handle them differently from real controllers.
- **Unpinned tool versions**, so a test that passes today cannot be reproduced later.
- **Flaky tests from free-running coupling.** Prefer lockstep or polling with timeouts.
- **Relying on a simulator for safety validation.**
- **Assuming a feature exists across versions.** Re-verify APIs, protocols, and licensing after upgrades.
- **Over-building the model** and spending more on the simulation than on the logic it tests.
- **Missing environment resets** between tests, so state leaks from one scenario to the next.

---

**Conclusion**

PLC simulators and emulators let teams run control logic against software models of the controller and the plant, which enables earlier, safer, and repeatable testing. Choose a tool by the fidelity dimensions that matter for the questions being asked (functional behavior, timing, communications, memory handling, diagnostics), and pair it with a validated plant model and a well-defined I/O interface. Lockstep execution, fault injection, isolated test networks, and strict control of simulation switches make results trustworthy and safe. Simulation supports, and never replaces, bench testing, Factory and Site Acceptance Testing, and the validation required for safety-related and regulated functions. Product capabilities, licensing, and behavior vary by vendor and version, so verify them against current documentation and your own test controllers.

**Related Topics**

- Virtual commissioning and digital twins
- Hardware-in-the-loop test bench design
- Plant and process modeling for control testing (dynamic models, FMI co-simulation)
- Unit testing frameworks for IEC 61131-3 programs
- Continuous integration for PLC projects
- Fault injection and robustness testing of control logic
- Factory and Site Acceptance Testing
- OPC UA and Modbus interfaces for test automation
- Scan cycle, task scheduling, and real-time behavior of PLC runtimes
- Functional safety verification and validation (IEC 61508, IEC 61511, ISO 13849)
- Industrial network segmentation and test-environment security (IEC 62443)
- Operator training simulators and HMI/SCADA testing
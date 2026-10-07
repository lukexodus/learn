## Digital Twin-Based Virtual Commissioning


### Overview

**Virtual Commissioning (VC)** is the practice of testing and validating PLC control software against a simulated model of the machine or plant before the physical equipment exists or is available. A **digital twin** extends this idea: it is a virtual representation of a physical asset that mirrors its geometry, kinematics, behavior, and (in advanced cases) live operating data. When the twin is coupled to the real control program, the PLC "believes" it is controlling real equipment, so logic, interlocks, sequences, and HMI can be debugged in a safe, repeatable, and low-cost environment.

Tool names, licensing, and feature sets evolve quickly. Verify current capabilities against vendor documentation before selecting a toolchain.

**Key Points**

- Virtual commissioning shifts debugging from the plant floor (expensive, risky, schedule-critical) to the office (cheap, safe, parallelizable).
- A digital twin for VC is usually a **behavioral plant model** (I/O, actuators, sensors, physics) coupled to the control code through a simulated or emulated I/O interface.
- Fidelity is a trade-off: higher fidelity gives more realistic results but costs more to build and run.
- VC does **not** eliminate physical commissioning. It reduces it. Timing, electrical, network, and mechanical realities still need validation on site.

### Terminology

| Term | Definition |
| --- | --- |
| **Digital model** | A virtual representation with no automatic data exchange with the physical asset |
| **Digital shadow** | One-way data flow from physical asset to virtual model |
| **Digital twin** | Bidirectional or tightly coupled virtual counterpart used for simulation, analysis, and optimization |
| **Virtual commissioning** | Testing control software against a simulated plant model |
| **Software-in-the-Loop (SIL)** | Control code runs on an emulated/virtual PLC, coupled to a plant model |
| **Hardware-in-the-Loop (HIL)** | Real PLC hardware connects to a simulated plant through real or emulated I/O |
| **Model-in-the-Loop (MIL)** | Control logic and plant both exist as models in a simulation environment |
| **Operator-in-the-Loop** | A human interacts with the simulated HMI or 3D scene during testing |

Note: "SIL" here means Software-in-the-Loop and is unrelated to Safety Integrity Level.

### Loop Configurations

```mermaid
flowchart LR
    subgraph MIL["Model-in-the-Loop"]
        M1["Control model"] <--> M2["Plant model"]
    end
    subgraph SIL["Software-in-the-Loop"]
        S1["Virtual PLC (emulated runtime)"] <-->|"Virtual I/O / API"| S2["Plant model"]
    end
    subgraph HIL["Hardware-in-the-Loop"]
        H1["Real PLC"] <-->|"PROFINET / EtherNet/IP / Fieldbus or I/O simulator"| H2["Real-time plant model"]
    end
    MIL --> SIL --> HIL
```

| Configuration | Controller | Plant | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| MIL | Model of control logic | Simulated | Earliest stage, fast iteration | Not the real code or runtime |
| SIL | Emulated PLC runtime | Simulated | No hardware needed, scalable, automatable | Timing and firmware differences from real CPU |
| HIL | Real PLC hardware | Simulated (real-time) | Real cycle time, real communications, real firmware | Needs hardware and real-time model execution |

### Architecture of a Digital Twin for VC

A VC digital twin typically has four layers:

1. **Mechanical layer**: 3D CAD geometry, kinematic chains, joints, colliders.
2. **Physical/behavioral layer**: motors, cylinders, conveyors, tanks, valves, friction, inertia, fluid or thermal behavior.
3. **Sensor/actuator layer**: virtual sensors (proximity, encoders, level, vision) and actuators mapped to PLC I/O signals.
4. **Interface layer**: connection to the PLC through a signal or protocol bridge.

```mermaid
flowchart TB
    subgraph TWIN["Digital Twin"]
        MECH["Mechanical layer: CAD, kinematics, collision"]
        PHYS["Behavioral layer: drives, pneumatics, process physics"]
        SENS["Sensor and actuator layer: virtual I/O signals"]
        IFACE["Interface layer: coupling adapter"]
        MECH --> PHYS --> SENS --> IFACE
    end
    subgraph CTRL["Control System"]
        PLC["PLC program (real CPU or virtual PLC)"]
        HMI["HMI / SCADA"]
    end
    IFACE <-->|"Inputs / Outputs"| PLC
    PLC <--> HMI
    ENG["Engineer"] --> HMI
    ENG --> TWIN
```

### Coupling Methods

The connection between the PLC and the twin defines what is being tested.

| Method | Description | Typical Use |
| --- | --- | --- |
| **Direct API coupling** | PLC simulator and plant simulator exchange signals through a vendor API or shared memory | SIL with same-vendor tools |
| **OPC UA** | Standard client/server data exchange between a virtual PLC and a simulation tool | Vendor-neutral SIL |
| **OPC DA (legacy)** | Older Windows COM-based exchange | Legacy toolchains |
| **Fieldbus emulation** | Simulator presents virtual devices over PROFINET, EtherNet/IP, or other buses | HIL, tests network configuration |
| **Physical I/O simulator** | Hardware signal generators wired to PLC I/O terminals | HIL with real I/O modules |
| **Shared memory / FMI** | Co-simulation via Functional Mock-up Interface | Coupling physical models built in different tools |
| **MQTT / REST** | Lightweight messaging for higher-level or IT-side twins | Data-driven and monitoring twins |

**Signal mapping** is the core engineering task: every PLC input and output tag must map to a twin signal with matching data type, scaling, and polarity.

```plaintext
PLC tag                Direction   Twin signal              Type    Scaling
Conv1_Motor_Run        PLC -> Twin Conveyor1.MotorEnable    BOOL    n/a
Conv1_Sensor_Entry     Twin -> PLC Conveyor1.EntrySensor    BOOL    n/a
Tank1_Level_Raw        Twin -> PLC Tank1.LevelSensor        INT     0..27648 = 0..100 %
Valve1_Open_Cmd        PLC -> Twin Valve1.OpenCommand       BOOL    n/a
```

### Toolchain Landscape

The list below illustrates common categories. Availability, naming, and feature sets change with releases.

| Category | Examples | Notes |
| --- | --- | --- |
| PLC emulation | Siemens PLCSIM / PLCSIM Advanced, Rockwell Studio 5000 Logix Emulate, CODESYS Control Win/SL, Beckhoff TwinCAT runtime on PC | Runs real or near-real PLC code without hardware |
| Plant simulation and 3D twin | Siemens SIMIT, Siemens NX MCD (Mechatronics Concept Designer), Process Simulate, Emulate3D, Factory I/O, Visual Components, FlexSim, Simumatik, Unity/Unreal-based custom twins | Mechanical and behavioral modeling |
| Physics and co-simulation | MATLAB/Simulink, Modelica-based tools, FMI/FMU co-simulation | Continuous dynamics, process models |
| Communication bridge | OPC UA servers/clients, vendor gateways | Vendor-neutral coupling |
| Test automation | Scripting APIs, PLCSIM Advanced API, Test Suite tools, custom Python/C# harnesses | Automated regression testing |
| Data platforms | Time-series databases, cloud IoT platforms | Operational twins fed by live data |

### Fidelity Levels

| Level | Description | Effort | Typical Purpose |
| --- | --- | --- | --- |
| **L1: Signal-level** | Signals toggle via manual forcing or simple scripts, no physics | Low | Basic logic and interlock checks |
| **L2: Behavioral** | Actuators and sensors respond with timing (for example, cylinder stroke time, conveyor travel time) | Medium | Sequence and timing validation |
| **L3: Kinematic 3D** | Full 3D scene with moving parts, collision, and product flow | Medium-High | Sequence logic, robot and handling cell verification, operator visualization |
| **L4: Physics-based** | Dynamics, friction, fluid/thermal models, drive and control-loop behavior | High | Motion tuning, process control loops, energy analysis |
| **L5: Operational twin** | Continuously synchronized with live plant data | Very High | Predictive analysis, optimization, what-if scenarios |

Choose the **lowest fidelity that answers the question at hand**. Most logic validation requires L2 or L3.

### Virtual Commissioning Workflow

```mermaid
flowchart TD
    A["1. Define scope and objectives"] --> B["2. Collect inputs: I/O list, P&ID, CAD, functional spec"]
    B --> C["3. Build or import the plant model"]
    C --> D["4. Map signals between PLC and twin"]
    D --> E["5. Couple PLC (virtual or real) to the twin"]
    E --> F["6. Develop test cases"]
    F --> G["7. Execute tests: manual and automated"]
    G --> H{"Defects found?"}
    H -->|"Yes"| I["8. Fix logic or model, re-test (regression)"]
    I --> G
    H -->|"No"| J["9. Operator and HMI validation"]
    J --> K["10. Document results and freeze baseline"]
    K --> L["11. Deploy to real hardware and perform physical commissioning"]
```

#### Step Details

1. **Scope**: Decide which functions will be verified (sequences, interlocks, alarms, recipes, safety logic, robot handshakes) and which fidelity level is required.
2. **Inputs**: Gather the I/O list, electrical schematics, P&IDs, mechanical CAD, cause-and-effect matrices, and the functional specification. Model quality depends on input quality.
3. **Model**: Build the twin from CAD and library components (conveyors, cylinders, drives, valves). Assign kinematics, colliders, and behavior.
4. **Signal mapping**: Import the PLC tag table or I/O list, and bind each signal to a model element. Automated import from the I/O list reduces mapping errors.
5. **Coupling**: Connect the emulated or real PLC to the twin and verify that the signals move correctly in both directions.
6. **Test design**: Derive test cases from the functional specification.
7. **Execution**: Run scenarios, including abnormal ones.
8. **Iteration**: Correct defects in the PLC code, and where the twin itself is wrong, in the model.
9. **Operator validation**: Connect the real HMI or a simulated one, and let operators and maintenance staff rehearse.
10. **Baseline**: Archive the tested project version, test evidence, and model version together.
11. **Deployment**: Download to the real PLC and continue with on-site commissioning.

### Test Design

#### Categories of Test Cases

| Category | Examples |
| --- | --- |
| **Nominal sequences** | Normal start-up, production cycle, shutdown |
| **Interlocks and permissives** | Start blocked when guard open, valve cannot open while pump is off |
| **Fault injection** | Sensor stuck high or low, actuator does not move, drive fault, communication loss |
| **Timeouts and watchdogs** | Cylinder fails to reach end position within the monitoring time |
| **Alarm handling** | Alarm raise, acknowledge, reset behavior |
| **Mode changes** | Auto to manual, manual to auto, e-stop recovery |
| **Recovery** | Power-cycle restart, resume from a fault, homing |
| **Boundary conditions** | Minimum and maximum levels, full buffers, empty magazines |
| **Recipe/product changeover** | Parameter sets, format changes |
| **Concurrency** | Multiple stations interacting, blocked or starved flow |

#### Example Test Case Template

```plaintext
Test ID:        TC-CONV-012
Title:          Conveyor stops on downstream blockage
Preconditions:  Line in Auto, Conveyor1 running, buffer sensor clear
Steps:
  1. Set Conveyor2.ExitSensor to TRUE (simulate blocked exit).
  2. Feed three parts onto Conveyor1.
  3. Observe Conveyor1_Motor_Run.
Expected:       Conveyor1_Motor_Run goes FALSE within 2 s after
                Conveyor1.ExitSensor is active; no alarm raised.
Fail criteria:  Motor still running after 3 s, or collision flag set.
Result:         Pass / Fail
Evidence:       Trace file, screenshot
```

#### Automated Testing

Scripted harnesses can drive the twin, inject faults, and check PLC outputs automatically. This enables regression testing after every code change.

**Example: Python test harness sketch (OPC UA, illustrative)**

```python
import time
from opcua import Client  # example library; adapt to your toolchain

client = Client("opc.tcp://localhost:4840")
client.connect()

def wait_for(node, expected, timeout):
    t0 = time.time()
    while time.time() - t0 < timeout:
        if node.get_value() == expected:
            return True
        time.sleep(0.05)
    return False

try:
    exit_sensor = client.get_node("ns=2;s=Twin.Conveyor2.ExitSensor")
    motor_run   = client.get_node("ns=2;s=PLC.Conveyor1_Motor_Run")

    exit_sensor.set_value(True)            # inject blockage
    ok = wait_for(motor_run, False, 3.0)   # expect conveyor to stop
    print("TC-CONV-012:", "PASS" if ok else "FAIL")
finally:
    client.disconnect()
```

Node identifiers, namespaces, and library APIs depend on the specific OPC UA server and installed package versions.

### Modeling Fundamentals

#### Actuator Behavior Model

A simple pneumatic cylinder can be modeled as a first-order delay between command and end-position feedback:

$$t_{stroke} = \frac{L}{v}$$

where $L$ is the stroke length and $v$ is the average piston speed. The end-position sensor becomes TRUE when the elapsed time since command exceeds $t_{stroke}$.

**Example (Structured Text style plant model, illustrative)**

```pascal
// Simple cylinder plant model, executed in the simulation environment
IF Cyl.ExtendCmd AND NOT Cyl.RetractCmd THEN
    Cyl.Position := MIN(Cyl.Position + Cyl.Speed * CycleTime, Cyl.Stroke);
ELSIF Cyl.RetractCmd AND NOT Cyl.ExtendCmd THEN
    Cyl.Position := MAX(Cyl.Position - Cyl.Speed * CycleTime, 0.0);
END_IF;

Cyl.EndExtended  := Cyl.Position >= Cyl.Stroke - 0.5;
Cyl.EndRetracted := Cyl.Position <= 0.5;
```

#### Conveyor and Product Flow

A part traveling on a conveyor reaches a sensor after:

$$t_{travel} = \frac{d}{v_{belt}}$$

with $d$ the distance from the entry point to the sensor and $v_{belt}$ the belt speed. Sensor debouncing, part spacing, and part length affect logic that uses edge detection or tracking.

#### Process Models

For tanks, the level dynamics can be approximated by a mass balance:

$$A \frac{dh}{dt} = Q_{in} - Q_{out}$$

where $A$ is the tank cross-section, $h$ the level, and $Q_{in}$, $Q_{out}$ the volumetric flows. Coupling this with PID loops in the PLC lets the tuning and anti-windup logic be exercised virtually. Model parameters usually need calibration against real plant data before controller gains transfer reliably. [Inference: gains tuned in simulation generally require on-site retuning.]

#### Time Synchronization

The simulation step and the PLC scan need to be coordinated:

| Mode | Behavior | Consequence |
| --- | --- | --- |
| **Free-running** | PLC and twin run independently | Non-deterministic, timing can differ between runs |
| **Lock-step / synchronized** | Twin advances one step per PLC cycle | Deterministic and repeatable, suited for automated tests |
| **Time-scaled** | Simulation faster or slower than real time | Faster test execution, may distort timers |
| **Real-time** | Wall-clock aligned | Required for HIL and timing-critical validation |

Timers in PLC logic (TON, TOF) depend on the PLC clock. When running faster than real time, consider whether the emulator scales PLC time consistently.

### Benefits and Limitations

| Benefits | Limitations |
| --- | --- |
| Early defect detection before hardware delivery | Model building takes time and skill |
| Safer testing of dangerous or destructive scenarios | Model inaccuracies can hide or create false defects |
| Reduced on-site commissioning time and start-up risk | Emulated PLC timing differs from real CPU behavior |
| Repeatable, automatable regression tests | Electrical wiring, EMC, and network issues are not covered |
| Training of operators and maintenance staff before start-up | Licensing and tooling cost |
| Parallel work of mechanical, electrical, and software teams | Model must be maintained as the design changes |
| Supports design changes and what-if analysis | Fidelity beyond L2/L3 can be disproportionate for the value |

Published claims about time savings and cost reduction vary widely by industry and project, and are not guaranteed [Unverified: treat vendor-quoted percentages as indicative only].

### What Virtual Commissioning Does Not Verify

- Field wiring, I/O terminal assignments, and module addressing errors in the actual panel
- Real network behavior: device names, IP conflicts, switch configuration, cable faults
- Real sensor and actuator characteristics (noise, response curves, tolerances)
- Mechanical tolerances, wear, vibration, and lubrication effects
- Actual drive tuning and motor parameters
- Firmware-specific behavior or vendor bugs that the emulator does not reproduce
- Site-specific safety validation, which must always be performed on the real safety system

### Safety Considerations

- Safety logic (F-programs, safety PLC functions) may be exercised in simulation, but **formal safety validation must be repeated on the real system** according to the applicable standards (IEC 61508, IEC 62061, ISO 13849-1).
- Some emulators do not support safety programs or only partially support them; verify tool documentation.
- Keep simulation and production projects clearly separated to avoid downloading a simulation-configured project (for example, with forced values or disabled hardware checks) to a live machine.
- Remove all **forces, simulation flags, and bypasses** before deployment, and record this in the release checklist.

### Digital Twin Maturity Beyond Commissioning

A twin created for VC can be reused across the asset lifecycle.

```mermaid
flowchart LR
    D["Design"] --> V["Virtual commissioning"]
    V --> P["Physical commissioning"]
    P --> O["Operation"]
    O --> M["Maintenance and modification"]
    M --> R["Retrofit / end of life"]
    V -. "reuse model" .-> T["Operator training"]
    O -. "live data" .-> OT["Operational twin: monitoring, optimization"]
    M -. "test changes" .-> V
```

| Lifecycle Stage | Twin Usage |
| --- | --- |
| Design | Concept validation, layout, cycle-time estimation |
| Virtual commissioning | PLC logic, HMI, and sequence testing |
| Training | Operator and maintenance rehearsal |
| Operation | Monitoring, anomaly detection, what-if analysis using live data |
| Modification | Testing PLC changes offline before applying to the running plant |
| Retrofit | Validating a migrated control system against the existing process model |

### Data and Standards Enablers

| Standard / Technology | Role |
| --- | --- |
| **IEC 61131-3** | PLC programming languages; portable logic across simulators |
| **OPC UA** (IEC 62541) | Vendor-neutral data exchange between PLC, simulator, and higher-level systems |
| **FMI / FMU** | Standard for exchanging and co-simulating dynamic models |
| **AutomationML (IEC 62714)** | Exchange of plant engineering data (topology, geometry, kinematics, logic) between tools |
| **PLCopen XML** | Exchange of PLC program structure between engineering tools |
| **Asset Administration Shell (AAS)** | Standardized digital representation of assets in Industry 4.0 contexts [Inference: adoption level varies by sector] |
| **ISO 23247** | Digital twin framework for manufacturing |
| **VDI 3693** | German guideline on virtual commissioning |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Model too detailed for the purpose | Schedule overrun | Define scope and fidelity level up front |
| Model too simple | Defects not revealed | Include timing, tolerances, and fault behavior for critical functions |
| Signal mapping errors | False failures or false passes | Auto-generate mappings from the I/O list, review polarity and scaling |
| Model not updated after design changes | Tests validate an obsolete design | Version-control models together with PLC code |
| Testing only the happy path | Fault handling untested | Include fault injection and recovery cases |
| Ignoring scan time and timers | Timing bugs appear on site | Use lock-step or real-time mode for timing-relevant tests |
| Simulation artifacts left in the PLC project | Unsafe or incorrect production behavior | Release checklist, separate project variants |
| No test evidence archived | Cannot demonstrate what was verified | Store logs, traces, and reports with the baseline |
| Over-trusting the twin | Missed real-world issues | Treat VC as a complement to, not a replacement for, on-site tests |

### Practical Example: Sorting Station

**Scenario**: A sorting station diverts parts by type. An infeed conveyor carries parts past a barcode reader; a pusher cylinder ejects rejects into a chute.

**Twin components**

- Conveyor with belt speed parameter and a part spawner.
- Barcode reader modeled as a sensor that returns a part ID when a part is at the reader position.
- Pusher cylinder with extend/retract timing and end-position sensors.
- Reject chute with a full sensor.

**PLC logic under test (Structured Text, illustrative)**

```pascal
CASE #state OF
    0: // Idle
        IF "Start_PB" AND NOT "Chute_Full" THEN
            "Conv_Run" := TRUE;
            #state := 10;
        END_IF;

    10: // Wait for part at reader
        IF "Reader_PartPresent" THEN
            #partOK := "Reader_Result" = 1;
            #state := 20;
        END_IF;

    20: // Decide
        IF #partOK THEN
            #state := 10;              // pass through
        ELSE
            #trackTimer(IN := TRUE, PT := T#1500MS);   // travel to pusher
            IF #trackTimer.Q THEN
                "Pusher_Extend" := TRUE;
                #state := 30;
            END_IF;
        END_IF;

    30: // Wait for extended, then retract
        IF "Pusher_Extended" THEN
            "Pusher_Extend" := FALSE;
            #trackTimer(IN := FALSE, PT := T#1500MS);
            #state := 10;
        END_IF;
END_CASE;
```

**Tests run in the twin**

| Test | Injection | Expected |
| --- | --- | --- |
| Good part passes | Spawn part with valid ID | Pusher not activated |
| Bad part rejected | Spawn part with invalid ID | Pusher extends when part reaches the pusher position |
| Pusher fails to extend | Disable end-position sensor | Timeout alarm, conveyor stops (requires timeout logic; the sketch above lacks it, so this test reveals a defect) |
| Chute full | Set Chute_Full TRUE | Reject cycle blocked, alarm raised |
| Part spacing tight | Spawn parts 100 ms apart | Tracking still correct |

The third test illustrates the value of VC: the fault case exposes missing timeout supervision before the code ever reaches the plant.

### Best Practices

- Start VC planning during the design phase, and align the I/O list and naming conventions between mechanical, electrical, and control teams.
- Use **libraries of reusable twin components** matched to PLC function blocks or add-on instructions.
- Keep the twin and the PLC code under **version control** and tag them together.
- Automate signal import and regression tests.
- Prioritize testing of **safety-relevant and high-consequence sequences**.
- Involve operators and maintenance staff during virtual runs.
- Document the **scope and fidelity** of each twin so that results are interpreted correctly.
- Plan the transition: a checklist for moving from the virtual to the physical environment.

### Summary

**Conclusion**

Digital twin-based virtual commissioning connects PLC control software to a simulated model of the machine or process so that logic, sequences, interlocks, fault handling, and operator interaction can be verified before hardware is available. Success depends on choosing an appropriate coupling method (SIL, HIL, or MIL), matching model fidelity to the questions being asked, mapping signals accurately, automating regression tests, and being clear about what the simulation cannot prove. Virtual commissioning shortens and de-risks on-site start-up but complements, and does not replace, physical commissioning and formal safety validation.

**Related Topics**

- PLCSIM Advanced and virtual PLC APIs
- Studio 5000 Logix Emulate and third-party emulation
- CODESYS Control SL/Win and soft PLC simulation
- OPC UA for simulation-to-controller coupling
- FMI/FMU co-simulation for process and drive models
- AutomationML and engineering data exchange
- Automated PLC regression testing and CI/CD pipelines
- Hardware-in-the-Loop test benches and I/O simulators
- Operator training simulators
- Operational digital twins and predictive maintenance
- Safety validation of virtually tested programs
- Asset Administration Shell and Industry 4.0 twin architectures
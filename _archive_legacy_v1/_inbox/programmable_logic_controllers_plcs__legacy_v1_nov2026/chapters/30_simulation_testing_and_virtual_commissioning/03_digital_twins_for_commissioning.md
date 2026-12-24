## Digital Twins for Commissioning


### Overview

A **digital twin for commissioning** is a virtual representation of a machine, line, or process plant that is connected to the control system (PLC program, HMI, drives configuration) so the automation software can be tested, debugged, and validated before the physical equipment is available or before it is touched on site.

The twin replaces the real plant for the PLC. The PLC writes its outputs (motor starts, valve commands, drive setpoints) into the twin. The twin computes how the plant would react and returns simulated sensor values, positions, and process variables as PLC inputs.

This practice is commonly called **Virtual Commissioning (VC)**: commissioning the control software against a simulation model instead of real hardware. A digital twin extends this idea by emphasizing a model that is richer, reusable across lifecycle phases, and potentially synchronized with the real asset.

**Key Points**

- The PLC program is the system under test. The twin is the test environment.
- The PLC code should be identical to what will run in production. Only the I/O source changes (real field devices versus simulated ones).
- Value comes from finding logic, sequence, interlock, and timing errors early, when correction is cheap and safe.
- A twin is only as trustworthy as its validated fidelity. An unvalidated model gives false confidence.
- Virtual testing reduces but does not eliminate on-site commissioning. Wiring, device parameterization, calibration, and safety function validation still require the real machine.

### Terminology: Digital Model, Digital Shadow, Digital Twin

| Concept | Data flow | Typical commissioning use |
| --- | --- | --- |
| Digital model | None or manual (no automatic link to the real asset) | Offline logic test with a simulated plant that is built from design data |
| Digital shadow | Real asset → virtual (one-way, automatic) | Calibrating model parameters from recorded PLC or sensor data; replaying field data |
| Digital twin | Real asset ↔ virtual (bidirectional, or at least a maintained synchronization) | Brownfield changes tested on a calibrated model, then deployed to the live PLC |

In the digital twin literature (Grieves and Vickers), a **Digital Twin Prototype (DTP)** describes the asset before it exists, and a **Digital Twin Instance (DTI)** is linked to one specific physical asset. Pre-build virtual commissioning corresponds mostly to a DTP. Commissioning changes on an installed machine corresponds to a DTI. [Inference: terminology is used inconsistently across vendors and publications, so many practitioners call both "digital twin" or simply "virtual commissioning".]

### Why Use a Digital Twin for Commissioning

| Driver | Explanation |
| --- | --- |
| Shorter on-site time | Logic is debugged before arrival, so the on-site phase focuses on hardware-related issues. Published case studies often report substantial reductions in commissioning time. [Unverified: figures such as 20–50% vary widely and depend on project type and baseline] |
| Parallel engineering | Software teams test while mechanical build and installation are still in progress |
| Safety | Dangerous sequences (collisions, over-pressure, runaway motion) are tested without risking people or equipment |
| Cost avoidance | Crashes, product loss, and mechanical damage caused by immature logic are avoided |
| Repeatability | Scenarios can be automated and re-run (regression testing) after each code change |
| Fault coverage | Rare failures (sensor dead, valve stuck, communication loss) can be injected on demand |
| Training | Operators and maintenance staff can train on the HMI and sequences before startup |
| Design feedback | Cycle-time, throughput, or collision issues can reveal mechanical or layout problems early |

### Position in the Project Lifecycle

| Phase | Role of the twin |
| --- | --- |
| Concept and design | Early behavioral models check sequences and feasibility |
| Control software development | Developer-level tests against a plant model (model/software in the loop) |
| Pre-FAT (Factory Acceptance Test) | Full-system virtual tests, often with HMI and the real PLC hardware (hardware in the loop) |
| FAT | Hybrid: partial real hardware with remaining parts simulated |
| Installation and SAT (Site Acceptance Test) | Delta commissioning: only what the twin cannot cover is tested on site |
| Operation and modification | Changes are tested on a calibrated twin before online download |
| Training and troubleshooting | Replaying recorded scenarios and operator training |

### Architecture

A commissioning twin consists of these layers:

1. **Engineering data sources**: CAD/3D mechanics, I/O list, P&ID, electrical schematics, drive and sensor datasheets.
2. **Twin model**: kinematics and collision, sensor and actuator behavior, drive response, process dynamics.
3. **Test scenario engine**: stimulus scripts, fault injection, logging, automated pass/fail evaluation.
4. **Connectivity layer**: the signal exchange between the twin and the control system.
5. **Control system under test**: the PLC program running on a soft PLC or real CPU, plus HMI/SCADA.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 460" width="800" height="460" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="800" height="460" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Digital Twin Commissioning Architecture (svg_diagram)</text>
<rect x="20" y="60" width="190" height="110" rx="6" fill="#eef3f8" stroke="#37506b" stroke-width="1.5" />
<text x="115" y="82" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Engineering Data</text>
<text x="115" y="104" text-anchor="middle" fill="#1a1a1a">CAD / 3D mechanics</text>
<text x="115" y="124" text-anchor="middle" fill="#1a1a1a">I/O list and tag table</text>
<text x="115" y="144" text-anchor="middle" fill="#1a1a1a">P&amp;ID / schematics</text>
<text x="115" y="160" text-anchor="middle" fill="#1a1a1a">Drive and sensor datasheets</text>
<rect x="300" y="60" width="200" height="110" rx="6" fill="#e8f4ea" stroke="#2f6b3a" stroke-width="1.5" />
<text x="400" y="82" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Digital Twin Model</text>
<text x="400" y="106" text-anchor="middle" fill="#1a1a1a">Kinematics and collisions</text>
<text x="400" y="126" text-anchor="middle" fill="#1a1a1a">Sensors and actuators</text>
<text x="400" y="146" text-anchor="middle" fill="#1a1a1a">Drives and process behavior</text>
<rect x="590" y="60" width="190" height="110" rx="6" fill="#fdf3e3" stroke="#a76a12" stroke-width="1.5" />
<text x="685" y="82" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Test Scenario Engine</text>
<text x="685" y="106" text-anchor="middle" fill="#1a1a1a">Test cases and scripts</text>
<text x="685" y="126" text-anchor="middle" fill="#1a1a1a">Fault injection</text>
<text x="685" y="146" text-anchor="middle" fill="#1a1a1a">Logging and reports</text>
<line x1="210" y1="115" x2="298" y2="115" stroke="#37506b" stroke-width="1.5" marker-end="url(#arr)" />
<text x="254" y="108" text-anchor="middle" font-size="10" fill="#1a1a1a">model data</text>
<line x1="590" y1="115" x2="502" y2="115" stroke="#37506b" stroke-width="1.5" marker-end="url(#arr)" />
<text x="546" y="108" text-anchor="middle" font-size="10" fill="#1a1a1a">stimuli</text>
<line x1="400" y1="170" x2="400" y2="228" stroke="#37506b" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="410" y="204" font-size="11" fill="#1a1a1a">I/O image exchange</text>
<rect x="60" y="230" width="680" height="44" rx="6" fill="#f3eefa" stroke="#5a3d82" stroke-width="1.5" />
<text x="400" y="248" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Connectivity Layer</text>
<text x="400" y="265" text-anchor="middle" fill="#1a1a1a">OPC UA | Virtual Ethernet / vendor API | Fieldbus emulation | Shared memory</text>
<line x1="400" y1="274" x2="400" y2="330" stroke="#37506b" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<text x="410" y="306" font-size="11" fill="#1a1a1a">outputs / inputs</text>
<rect x="250" y="332" width="300" height="76" rx="6" fill="#fdecec" stroke="#a33a3a" stroke-width="1.5" />
<text x="400" y="356" text-anchor="middle" font-weight="bold" fill="#1a1a1a">PLC Program Under Test</text>
<text x="400" y="376" text-anchor="middle" fill="#1a1a1a">Soft PLC (SiL) or real CPU (HiL)</text>
<text x="400" y="394" text-anchor="middle" fill="#1a1a1a">Same code as production</text>
<rect x="590" y="332" width="190" height="76" rx="6" fill="#eef3f8" stroke="#37506b" stroke-width="1.5" />
<text x="685" y="356" text-anchor="middle" font-weight="bold" fill="#1a1a1a">HMI / SCADA</text>
<text x="685" y="378" text-anchor="middle" fill="#1a1a1a">Alarms, recipes, screens</text>
<line x1="590" y1="370" x2="552" y2="370" stroke="#37506b" stroke-width="1.5" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="20" y="332" width="190" height="76" rx="6" fill="#ffffff" stroke="#555555" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="115" y="356" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Real Machine (site)</text>
<text x="115" y="378" text-anchor="middle" fill="#1a1a1a">Delta commissioning</text>
<line x1="250" y1="370" x2="212" y2="370" stroke="#555555" stroke-width="1.5" stroke-dasharray="4 3" marker-end="url(#arr)" />
<text x="231" y="362" text-anchor="middle" font-size="10" fill="#1a1a1a">deploy</text>
<text x="400" y="440" text-anchor="middle" font-size="11" fill="#1a1a1a">Twin sensors feed PLC inputs; PLC outputs drive twin actuators; validated code is deployed to the real machine.</text>
</svg>

#### Coupling Modes (X-in-the-Loop)

| Mode | Control side | Plant side | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Model-in-the-Loop (MiL) | Control logic as a model (e.g., state chart) | Simulated | Very early concept checks | Not the real PLC code |
| Software-in-the-Loop (SiL) | Real PLC code on a soft PLC or PLC simulator | Simulated | No hardware needed, fast, scalable, automatable | Timing, fieldbus, and hardware configuration are not authentic |
| Hardware-in-the-Loop (HiL) | Real PLC CPU (and often real HMI) | Simulated, connected via real I/O or a fieldbus emulator | Real scan time, real fieldbus, real hardware configuration | Costs more, needs interface hardware, harder to scale |
| Reality-in-the-Loop / hybrid | Real PLC | Mix of real devices (e.g., real drive or robot) and simulated ones | High confidence for critical parts | Complex setup and safety management |

### Fidelity Levels

Choosing the right fidelity is the most important modeling decision. Higher fidelity increases cost and runtime and is not always needed.

| Level | Description | Typical content | Suitable for |
| --- | --- | --- | --- |
| 0 | Manual I/O forcing | Toggle bits by hand in the PLC tool | Quick sanity checks |
| 1 | Behavioral logic model | Timers and state machines that mimic sensors (e.g., an end sensor after 400 ms) | Sequence and interlock testing |
| 2 | Kinematic 3D model | CAD-based motion, sensors as geometric zones | Layout, handling, collision and sensor placement |
| 3 | Physics-based model | Mass, inertia, friction, contact, gravity | Transport behavior, jams, pick-and-place stability |
| 4 | Process model | Flow, level, pressure, temperature dynamics | Control loop behavior, batch sequences |
| 5 | Full-system twin | 3D plant + process + virtual drives and robot controllers + HMI + network | Complete FAT-level virtual acceptance |

### Tooling Landscape

Product names and capabilities change over time and across versions. Verify against current vendor documentation.

| Category | Examples | Notes |
| --- | --- | --- |
| Soft PLC / PLC simulator | Siemens S7-PLCSIM Advanced, Beckhoff TwinCAT 3 (PC-based runtime), CODESYS Control Win SL / Virtual Control SL, Rockwell Studio 5000 Logix Emulate / FactoryTalk Logix Echo, B&R Automation Studio simulation, Omron Sysmac Studio and Mitsubishi GX Works simulators | Run the real program logic without CPU hardware. Fidelity to real timing and to special functions (motion, safety, technology objects) varies. |
| Plant/3D simulation | Siemens SIMIT, NX Mechatronics Concept Designer, Process Simulate; Rockwell Emulate3D; Factory I/O; Visual Components | Provide kinematics, sensors, and behavior models, usually with built-in PLC couplings |
| Modeling and co-simulation | MATLAB/Simulink, Modelica tools (e.g., OpenModelica), FMI/FMU-based tools, custom Python or C++ models, game engines | Used for process dynamics, custom devices, or large integrations |
| Robot virtual controllers | ABB RobotStudio (virtual controller), KUKA simulation tools, FANUC ROBOGUIDE, RCS modules | Run the real robot firmware logic in simulation so robot programs and PLC handshakes can be tested |
| Connectivity | OPC UA, vendor APIs, virtual network adapters, shared memory, ADS (TwinCAT), Modbus TCP | See the next section |

### Connectivity and Data Exchange

The connectivity layer moves the PLC's **output image** to the twin and the twin's **input image** back to the PLC.

| Method | Description | Remarks |
| --- | --- | --- |
| Vendor soft PLC API / shared memory | The simulator exposes the I/O image or tags via a fast local interface | Low latency, tool-specific |
| Virtual network adapter | The soft PLC appears on a virtual Ethernet adapter and communicates via native protocols (e.g., Profinet-like or S7 communication) | Closer to real communication behavior. Support depends on product and version. |
| OPC UA (IEC 62541) | A platform-independent client/server (and pub/sub) standard that models data as nodes with types and namespaces | Vendor-neutral and good for heterogeneous tools. Latency is usually higher and less deterministic than local shared memory. [Inference: typically in the range of milliseconds to tens of milliseconds, depending on network and server] |
| Modbus TCP | A simple register-based protocol | Easy to implement, limited semantics |
| Fieldbus emulation / I/O hardware simulator | A device that emulates remote I/O or drives toward a real PLC | Used for HiL. Hardware dependent. |
| FMI / FMU co-simulation | Packaged models (Functional Mock-up Units) are exchanged and stepped by a master (FMI 2.0 and 3.0) | Standardized way to include models from different tools |

**Signal-level design rules**

- Treat the **I/O list** as the single source of truth, with consistent tag names between PLC, twin, and HMI.
- Preserve signal polarity and scaling (e.g., NC versus NO sensor contacts, 4–20 mA scaling to engineering units). The twin must reproduce the same raw values the real device would deliver.
- Provide each simulated device with realistic **delays, hysteresis, and noise** where these affect logic.
- Where possible, generate mapping tables from engineering data (e.g., AutomationML or PLCopen XML exports) to reduce manual errors.

### Timing and Synchronization

PLCs execute cyclically (read inputs, execute program, write outputs). The twin runs its own solver with a step $\Delta t_{sim}$. Poor synchronization is a leading cause of misleading virtual test results.

**Sensor detection constraint.** An object moving at speed $v$ through a sensor zone of effective length $L_s$ activates the sensor for

$$t_{det} = \frac{L_s}{v}$$

The effective sampling period of the PLC–twin loop must be small enough to observe this pulse with a safety factor $k$ (commonly 2 to 5 or more, [Inference: depends on risk tolerance]):

$$T_{loop} \le \frac{t_{det}}{k}$$

For step-locked co-simulation, $T_{loop}$ is approximated by the sum of the PLC scan time, communication latency, and simulation step time:

$$T_{loop} \approx T_{scan} + T_{comm} + T_{sim}$$

For example, with $L_s = 0.02\,\text{m}$ and $v = 0.5\,\text{m/s}$, the pulse lasts $t_{det} = 40\,\text{ms}$. With $k = 4$ the loop must be at most $10\,\text{ms}$. If the OPC UA link adds more than that, the twin must either widen the sensor zone, slow the conveyor in simulation, or use a faster coupling.

**Time scaling.** Many simulators allow running faster or slower than wall-clock time. With scaling factor

$$\alpha = \frac{T_{sim\_time}}{T_{wall\_time}}$$

$\alpha > 1$ runs faster than real time. This works only if both the PLC (its timers and cycle behavior) and the plant model use the **same simulated clock**. If the PLC uses wall-clock timers and the model uses simulated time (or vice versa), timing relationships break. Support for time scaling and for single-step (cycle-synchronized) execution depends on the tool and version.

**Execution ordering and one-cycle delay.** In a co-simulation, the PLC reads inputs produced by the twin from the previous step, and the twin reads PLC outputs from the previous scan. This introduces at least one step of latency, comparable to real I/O update delay.

```mermaid
sequenceDiagram
    participant PLC as PLC scan cycle
    participant IO as Coupling layer
    participant TW as Twin solver
    loop Every synchronized step
        PLC->>IO: Write output image (motors, valves)
        IO->>TW: Actuator commands
        TW->>TW: Integrate plant model by dt
        TW->>IO: Sensor states and positions
        IO->>PLC: Update input image
        PLC->>PLC: Execute program for next scan
    end
```

### Building the Twin

#### Required Input Data

| Source | Used for |
| --- | --- |
| I/O list and tag table | Signal mapping, device inventory |
| Electrical schematics | Sensor type (NC/NO, PNP/NPN), interlock wiring, safety circuits |
| P&ID and process data | Valves, pumps, instruments, volumes, flows |
| Mechanical CAD and kinematic data | Stroke, speeds, masses, geometric sensor zones |
| Drive/robot parameters | Ramps, speed limits, response behavior |
| Functional specification | Expected sequences, modes, and alarms to test against |

#### Typical Device Behavior Models

| Device | Minimal behavioral model |
| --- | --- |
| Proximity or photoelectric sensor | Boolean: true when an object intersects the sensing zone, with optional debounce or delay |
| Limit switch / end position | Boolean derived from actuator position thresholds |
| Pneumatic cylinder | Position integrated at constant speed (travel time), end sensors from position |
| Motor with contactor | Speed ramps up or down with a first-order lag, feedback signal after a delay |
| Variable-frequency drive | Speed setpoint with ramp limits, status and fault bits, actual-speed feedback |
| On/off valve | Position feedback after a travel time, optional stuck fault |
| Analog valve | First-order response to the setpoint |
| Tank / vessel | Mass balance: level from inflow minus outflow |
| Pump | Flow as a function of speed and (optionally) the pump curve |
| Temperature zone | First-order thermal model with gain and time constant |

**First-order actuator or process response**, discretized with forward Euler:

$$\tau\,\dot{y}(t) = K\,u(t) - y(t) \quad\Rightarrow\quad y_{k+1} = y_k + \frac{\Delta t}{\tau}\,\big(K\,u_k - y_k\big)$$

where $\tau$ is the time constant, $K$ the gain, $u$ the input, and $y$ the output. This discretization is stable when $\Delta t < 2\tau$. In practice $\Delta t \ll \tau$ is used.

**Mass balance for a tank** with cross-section $A$, inflow $Q_{in}$, and outflow $Q_{out}$:

$$A\,\frac{dh}{dt} = Q_{in} - Q_{out} \quad\Rightarrow\quad h_{k+1} = h_k + \frac{\Delta t}{A}\,\big(Q_{in,k} - Q_{out,k}\big)$$

### Workflow

```mermaid
flowchart TD
    A["Collect engineering data"] --> B["Select twin fidelity level"]
    B --> C["Build and parameterize models"]
    C --> D["Couple twin to PLC (soft PLC or HiL)"]
    D --> E["Validate twin against known behavior"]
    E --> F{"Model credible?"}
    F -- "No" --> C
    F -- "Yes" --> G["Run test scenarios and fault injection"]
    G --> H{"All tests passed?"}
    H -- "No" --> I["Fix PLC logic or model"]
    I --> G
    H -- "Yes" --> J["Freeze baseline and document"]
    J --> K["Deploy to site"]
    K --> L["Delta commissioning: I/O checks, tuning, safety validation"]
    L --> M["Feed as-built data back to twin"]
```

**Step-by-step procedure**

1. **Define scope and acceptance criteria.** Decide which functions, modes, and failure cases are covered, and which are explicitly left to site tests.
2. **Collect and review data.** Check consistency of the I/O list, schematics, and functional specification. Inconsistencies found here are already valuable results.
3. **Select fidelity** for each subsystem (see Fidelity Levels). Use high fidelity only where the control logic depends on it.
4. **Build device and plant models.** Start with behavior models of sensors and actuators, then add kinematics and process models.
5. **Connect to the control system.** Choose the coupling mode (SiL or HiL) and the connectivity method. Verify signal mapping point by point.
6. **Validate the twin.** Compare against known data (see Validating the Twin).
7. **Define test cases** from the functional specification and risk analysis, with traceability to requirements.
8. **Execute and automate tests.** Run manual exploratory tests, then script repeatable scenarios.
9. **Inject faults** (sensor failures, stuck actuators, communication loss, power or air loss).
10. **Fix and regress.** After each PLC code change, re-run the regression suite.
11. **Freeze a baseline.** Archive the PLC project, twin models, I/O mapping, and test results under version control.
12. **Deploy and perform delta commissioning** on site.
13. **Calibrate the twin** with as-built data, so it remains useful for later modifications.

### Example 1: Pneumatic Push Station (PLC-Resident Plant Model)

This example uses IEC 61131-3 Structured Text to test a simple push station in a single PLC project (a SiL scenario with the plant model running as a separate program). Vendor syntax details (e.g., timer data types, how parameters are passed) may vary slightly.

**Scenario:** A double-acting cylinder pushes a part. The controller extends the cylinder when Start is pressed and a part is present, waits for the extended end sensor, then retracts. If an end position is not reached within 1.5 s, the controller enters a fault state.

#### Plant Model (the Twin)

```pascal
FUNCTION_BLOCK FB_CylinderModel
VAR_INPUT
    xExtend           : BOOL;              // Extend solenoid command
    xRetract          : BOOL;              // Retract solenoid command
    rTravelTimeS      : REAL := 0.4;       // Full-stroke travel time in seconds
    rCycleTimeS       : REAL := 0.01;      // Task cycle time in seconds (must match the task)
    xFaultStuck       : BOOL;              // Fault injection: cylinder does not move
    xFaultSensExtDead : BOOL;              // Fault injection: extended sensor never switches
END_VAR
VAR_OUTPUT
    xRetracted : BOOL := TRUE;             // Retracted end sensor
    xExtended  : BOOL;                     // Extended end sensor
    rPosition  : REAL := 0.0;              // Normalized position 0.0 (retracted) to 1.0 (extended)
END_VAR
VAR
    rDelta : REAL;
END_VAR

rDelta := rCycleTimeS / rTravelTimeS;

IF NOT xFaultStuck THEN
    IF xExtend AND NOT xRetract THEN
        rPosition := rPosition + rDelta;
    ELSIF xRetract AND NOT xExtend THEN
        rPosition := rPosition - rDelta;
    END_IF;
END_IF;

// Mechanical end stops
IF rPosition > 1.0 THEN
    rPosition := 1.0;
END_IF;
IF rPosition < 0.0 THEN
    rPosition := 0.0;
END_IF;

// Sensor models with a small threshold band
xRetracted := rPosition <= 0.02;
xExtended  := (rPosition >= 0.98) AND NOT xFaultSensExtDead;
```

#### Controller (the System Under Test)

```pascal
FUNCTION_BLOCK FB_PushStation
VAR_INPUT
    xStart       : BOOL;
    xReset       : BOOL;
    xPartPresent : BOOL;
    xRetracted   : BOOL;
    xExtended    : BOOL;
END_VAR
VAR_OUTPUT
    xExtend  : BOOL;
    xRetract : BOOL := TRUE;
    xFault   : BOOL;
    iState   : INT;      // 0 = Idle, 10 = Extending, 20 = Retracting, 90 = Fault
END_VAR
VAR
    tonExt : TON;
    tonRet : TON;
END_VAR

CASE iState OF
    0:  // Idle
        xExtend  := FALSE;
        xRetract := TRUE;
        IF xStart AND xPartPresent AND xRetracted THEN
            iState := 10;
        END_IF;

    10: // Extending
        xExtend  := TRUE;
        xRetract := FALSE;
        IF xExtended THEN
            iState := 20;
        END_IF;

    20: // Retracting
        xExtend  := FALSE;
        xRetract := TRUE;
        IF xRetracted THEN
            iState := 0;
        END_IF;

    90: // Fault
        xExtend  := FALSE;
        xRetract := TRUE;
        IF xReset THEN
            xFault := FALSE;
            iState := 0;
        END_IF;
END_CASE;

// Movement supervision timers
tonExt(IN := (iState = 10), PT := T#1S500MS);
tonRet(IN := (iState = 20), PT := T#1S500MS);

IF tonExt.Q OR tonRet.Q THEN
    xFault := TRUE;
    iState := 90;
END_IF;
```

#### Wiring Controller and Twin in a Simulation Program

```pascal
PROGRAM PRG_Sim
VAR
    fbStation : FB_PushStation;
    fbCyl     : FB_CylinderModel;

    // Test stimulus variables (set from a watch table or a test script)
    xStart            : BOOL;
    xReset            : BOOL;
    xPart             : BOOL;
    xFaultStuck       : BOOL;
    xFaultSensExtDead : BOOL;
END_VAR

fbStation(
    xStart       := xStart,
    xReset       := xReset,
    xPartPresent := xPart,
    xRetracted   := fbCyl.xRetracted,
    xExtended    := fbCyl.xExtended);

fbCyl(
    xExtend           := fbStation.xExtend,
    xRetract          := fbStation.xRetract,
    xFaultStuck       := xFaultStuck,
    xFaultSensExtDead := xFaultSensExtDead);
```

**Notes**

- The controller FB (`FB_PushStation`) contains no simulation code and can be deployed unchanged. Only `FB_CylinderModel` and `PRG_Sim` are simulation artifacts and must not be part of the production build.
- The model's `rCycleTimeS` must equal the actual task cycle time (or be read from the runtime). A mismatch changes the effective travel time.
- Because the controller executes before the model in `PRG_Sim`, the sensor reaction is delayed by one scan, similar to real I/O update delay.

### Output

**Output** (illustrative expected behavior with a 10 ms task, 0.4 s stroke time, 1.5 s supervision timeout; exact values depend on execution order and threshold handling):

| Test case | Stimulus | Observed twin and PLC behavior | Result |
| --- | --- | --- | --- |
| TC-01 Normal cycle | Part present, Start pulse | `iState` 0 → 10; position rises by 0.025 per scan; after about 40 scans `xExtended` = TRUE → `iState` 20; after about 40 more scans `xRetracted` = TRUE → `iState` 0 | Pass |
| TC-02 No part | Start pulse, `xPart` = FALSE | `iState` remains 0; cylinder does not move | Pass |
| TC-03 Extended sensor dead | `xFaultSensExtDead` = TRUE, Start pulse | Cylinder reaches full stroke but `xExtended` never rises; `tonExt` expires after 1.5 s → `iState` 90, `xFault` = TRUE, cylinder retracts | Pass |
| TC-04 Cylinder stuck | `xFaultStuck` = TRUE, Start pulse | Position stays at 0.0; `tonExt` expires after 1.5 s → fault | Pass |
| TC-05 Fault reset | Clear the fault condition, pulse `xReset` | `xFault` = FALSE, `iState` 0, new cycle possible | Pass |
| TC-06 Start while not retracted | Force position to 0.5, Start pulse | Idle state ignores Start until `xRetracted` = TRUE | Pass |

### Example 2: Process Model for a Level Control Sequence

The following plant model implements the mass-balance equation for a tank so that filling and draining sequences, level alarms, and PID parameters can be tested.

```pascal
FUNCTION_BLOCK FB_TankModel
VAR_INPUT
    rInflowCmdPct : REAL;                // Inlet valve command, 0..100 %
    xDrainOpen    : BOOL;                // Drain valve open
    rAreaM2       : REAL := 2.0;         // Tank cross-section in m2
    rQinMaxM3s    : REAL := 0.004;       // Max inflow in m3/s
    rQoutM3s      : REAL := 0.0015;      // Drain flow in m3/s
    rCycleTimeS   : REAL := 0.1;         // Task cycle time in seconds
END_VAR
VAR_OUTPUT
    rLevelM : REAL := 0.5;               // Level in meters
    xLow    : BOOL;
    xHigh   : BOOL;
END_VAR
VAR
    rQin  : REAL;
    rQout : REAL;
END_VAR

rQin  := LIMIT(0.0, rInflowCmdPct, 100.0) / 100.0 * rQinMaxM3s;
rQout := SEL(xDrainOpen, 0.0, rQoutM3s);

rLevelM := rLevelM + rCycleTimeS / rAreaM2 * (rQin - rQout);
rLevelM := LIMIT(0.0, rLevelM, 3.0);

xLow  := rLevelM < 0.3;
xHigh := rLevelM > 2.7;
```

With these parameters the maximum fill rate is $\frac{0.004}{2.0} = 0.002\,\text{m/s}$, so filling from 0.5 m to 2.7 m takes about 1100 s in real time. Time scaling (e.g., $\alpha = 10$) can reduce this to roughly 110 s of wall-clock time, provided PLC timers and the model share the same scaled clock.

### Example 3: External Twin Coupled via OPC UA (Python)

This script acts as a minimal conveyor twin outside the PLC. It reads the motor command from the PLC, moves a virtual box along the belt, and writes a photoelectric sensor signal back. It uses the open-source `asyncua` library. Node identifiers and namespace indexes depend on the PLC and its OPC UA server configuration, and the PLC must permit writes to the corresponding variables.

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://192.168.0.10:4840"                 # PLC or soft PLC OPC UA endpoint (example)
NODE_MOTOR  = 'ns=3;s="DB_Twin"."xConveyorMotor"'   # PLC output -> twin (example NodeId)
NODE_SENSOR = 'ns=3;s="DB_Twin"."xSensorBox"'       # twin -> PLC input (example NodeId)

DT          = 0.05    # twin step in seconds (must respect OPC UA latency)
BELT_SPEED  = 0.20    # m/s
BOX_LENGTH  = 0.30    # m
SENSOR_X    = 1.00    # m, sensor position along the belt
BELT_LENGTH = 2.00    # m

async def main():
    async with Client(url=URL) as client:
        motor  = client.get_node(NODE_MOTOR)
        sensor = client.get_node(NODE_SENSOR)

        box_front = 0.0                    # position of the box front edge (m)
        loop = asyncio.get_running_loop()
        next_tick = loop.time()

        while True:
            running = await motor.read_value()

            if running:
                box_front += BELT_SPEED * DT

            # Box occupies [box_front - BOX_LENGTH, box_front]
            detected = (box_front - BOX_LENGTH) <= SENSOR_X <= box_front
            await sensor.write_value(ua.Variant(bool(detected), ua.VariantType.Boolean))

            if box_front - BOX_LENGTH > BELT_LENGTH:
                box_front = 0.0            # new box enters the belt

            next_tick += DT
            await asyncio.sleep(max(0.0, next_tick - loop.time()))

asyncio.run(main())
```

**Design considerations**

- With $v = 0.2\,\text{m/s}$ and $L_b = 0.30\,\text{m}$, the sensor stays active for 1.5 s, which is easily observable at a 50 ms twin step. A narrow sensor zone and a fast belt would require a much faster coupling.
- The loop uses a fixed-rate scheduling approach (`next_tick`) to avoid drift. It still runs in wall-clock time and is not synchronized to the PLC scan. For strict cycle synchronization, use a coupling that supports step-locking.
- Never point such a script at a PLC that controls a live plant. Write access to process I/O images during production can cause unsafe behavior.

### Test Strategy

#### Categories of Tests

| Test type | Purpose | Examples |
| --- | --- | --- |
| Functional / sequence | Verify normal operation per specification | Start-up sequences, product changeover, mode switching (auto/manual/setup) |
| Interlock and permissive | Verify that dangerous or invalid actions are blocked | Door open prevents motion, pump dry-run protection |
| Fault injection | Verify detection, alarms, and safe reactions | Dead sensor, stuck valve, drive fault, communication timeout |
| Boundary and timing | Verify behavior at limits | Minimum and maximum speeds, simultaneous events, race conditions |
| Performance | Estimate cycle time and throughput | Pick-and-place rate, buffer behavior |
| Collision and clearance | Verify motion envelopes | Robot and handling axes in the 3D twin |
| HMI / SCADA | Verify screens, alarms, recipes, user rights | Alarm acknowledgment, recipe download |
| Recovery | Verify restart after stop or fault | E-stop recovery, power-on state, reference runs |
| Regression | Re-verify after every code change | Automated full test suite |

#### Test Case Template

| Field | Content |
| --- | --- |
| ID | Unique identifier, e.g., TC-PUSH-003 |
| Requirement reference | Link to the functional specification clause |
| Preconditions | Initial state of the PLC and twin |
| Stimulus / steps | Inputs, fault injections, operator actions |
| Expected result | Measurable outcome (state, signal, time window) |
| Actual result | Logged outcome |
| Verdict | Pass / Fail / Blocked |
| Notes | Defect reference, model limitation |

#### Automation

- Drive the twin through an API (scripting interface, OPC UA, or a test framework) to set stimuli, step simulated time, and read results.
- Evaluate pass/fail automatically using time-window assertions (e.g., "`xFault` must become TRUE between 1.4 s and 1.6 s after Start").
- Integrate the suite into a build pipeline so that every committed PLC change is tested against the twin. [Inference: pipeline integration depends on the PLC vendor's tooling for scripting, headless builds, and project comparison.]

### Validating the Twin

Model credibility must be established before test results are trusted.

- **Verification**: Does the model implement the intended behavior? (Code review, unit tests of model blocks, signal-mapping checks.)
- **Validation**: Does the model represent the real asset sufficiently? (Comparison with measurements or reference data.)

Typical quantitative checks:

$$e_{rel} = \frac{\lvert y_{sim} - y_{real} \rvert}{y_{real}} \times 100\%$$



$$\text{RMSE} = \sqrt{\frac{1}{N}\sum_{i=1}^{N}\big(y_{sim,i} - y_{meas,i}\big)^2}$$

Acceptance thresholds (e.g., relative error of travel times within a few percent) are project-specific and should be agreed in advance. [Inference: no universal threshold applies.]

**Documented model limits** should state what the twin does not represent, for example:

- Wiring and terminal errors, EMC, and sensor noise
- Real network load, jitter, and fieldbus diagnostics
- Hydraulic and pneumatic transients
- Product variability and wear
- Device firmware quirks and manufacturer-specific parameter behavior

### Fault Injection and Safety Considerations

- **Fault injection** should be a built-in feature of every device model (stuck, dead, delayed, inverted, drifting, noisy). Controlled faults verify diagnostics and degraded modes.
- **Safety logic.** A twin can pre-verify safety-related logic (e.g., an emergency stop reaction in the standard and fail-safe programs), but simulated safety signals do not replace validation of safety functions on the real machine according to the applicable standards (e.g., ISO 13849-2 and IEC 62061 for machinery). Support for simulating safety programs depends on the tool and version.
- **Isolation.** Keep the simulation network separate from production networks. Ensure physical outputs are disabled (no connection to real actuators) whenever a PLC runs against a twin.
- **Guard against simulation code in production.** Place simulation blocks in separate programs, tasks, or libraries that are excluded from production builds, and verify by project comparison before download.
- **Cybersecurity.** Twin and test infrastructure often hold complete machine designs and control code. Protect them according to the organization's security policy (e.g., the IEC 62443 series).

### From Virtual to Site: Delta Commissioning

After virtual commissioning, on-site work (delta commissioning) concentrates on what a twin cannot prove:

| Activity | Why it remains on site |
| --- | --- |
| Point-to-point I/O check (loop check) | Wiring, terminals, and addressing can only be verified physically |
| Device parameterization | Drive, sensor, and network parameters on real devices |
| Mechanical adjustment and calibration | Sensor positions, encoder zero points, axis referencing |
| Safety function validation | Required on the real machine and its real safety devices |
| Tuning control loops | Real process gains and dead times differ from the model |
| Performance and endurance runs | Real throughput, thermal behavior, wear |
| Network diagnostics | Real topology, cabling, and device naming |

Transfer practice:

1. Release a tagged baseline of the PLC project from version control.
2. Compare the project to be downloaded with the baseline (project comparison) to confirm that no simulation artifacts are included.
3. Keep a log of site changes and import them back into the master project, so the twin and the real machine stay consistent.

### Closing the Loop: Calibration and Brownfield Use

After startup, the twin can stay valuable:

- **Calibration** with measured data (travel times, process gains, dead times) improves fidelity, which makes later virtual tests more reliable.
- **Change testing**: new product variants, new sequences, or code refactoring are tested virtually before an online change on the running plant.
- **Digital shadow**: recorded PLC data can be replayed into the twin, or used to reproduce a field issue offline.
- **Training**: operators practice start-up, changeover, and fault handling against the twin.
- **Retrofits**: if no model exists, a twin can be built incrementally, starting with the subsystem being changed.

### Metrics and Business Case

**Defect detection percentage** of virtual commissioning:

$$DDP = \frac{N_{virtual}}{N_{virtual} + N_{site}} \times 100\%$$

where $N_{virtual}$ is the number of software defects found in virtual tests and $N_{site}$ the number found during on-site commissioning and later.

**Return on investment:**

$$ROI = \frac{S - C}{C}$$

where $S$ is the total savings (reduced on-site hours, avoided damage, earlier start of production) and $C$ the total twin cost (licenses, modeling effort, validation, hardware).

Other useful KPIs:

- On-site commissioning hours per machine
- Number of software changes made on site
- Number of crashes or product losses during first start
- Time from mechanical completion to first production
- Modeling effort in person-hours versus defects found

[Inference: the economic benefit tends to be largest for complex, repeated, or high-risk systems (many interlocks, robots, large lines, product changeovers), and smaller for very simple, one-off machines where modeling effort dominates.]

### Best Practices

- **Model for the question.** Choose the lowest fidelity that makes the required tests meaningful.
- **Keep the PLC code production-ready.** Do not alter control logic to suit the simulation. Put simulation hooks in separate, removable components.
- **Single source of truth for I/O.** Generate mapping from the I/O list rather than typing signals twice.
- **Reproduce real device behavior at the signal level**: polarity, scaling, delays, and fault states.
- **Match time bases.** Use the same simulated clock for PLC and model, and keep the coupling latency below the sensor-detection constraint.
- **Version everything**: PLC project, model, mapping tables, test scripts, and results.
- **Automate regression tests** early. Manual-only virtual testing rarely survives late-stage change.
- **Define ownership.** Assign responsibilities between controls, mechanical, simulation, and process engineers for model data and validation.
- **Document limitations** and communicate what remains for site testing.
- **Keep the twin alive** after handover so it does not become obsolete.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Overly idealized sensors (instant, noise-free) | Logic passes virtually but fails on site (e.g., debounce, flicker) | Add delays, hysteresis, and noise where relevant |
| Mismatched time bases | False timing results, missed pulses | Step-locked coupling or common scaled clock |
| Simulation code left in production | Unexpected behavior in the live plant | Separate artifacts, project comparison before download |
| Unvalidated model | False confidence | Validation against measurements, documented limits |
| Signal mapping errors | Wasted debugging time | Generate mapping from the I/O list, check point by point |
| Modeling everything in high detail | Budget and schedule overrun | Fidelity levels, risk-based scope |
| Treating simulated safety as validated safety | Non-compliance, hazards | Validate safety functions on the real machine |
| Twin not updated after site changes | Model drifts from reality | Change management and re-baselining |
| Unrealistic fault coverage | Missed diagnostic gaps | Systematic fault catalogue per device type |
| Connecting a twin to a live plant PLC | Unsafe writes to real process | Network separation, disabled physical outputs, access control |

### Standards and Reference Frameworks

| Standard / guideline | Relevance |
| --- | --- |
| IEC 61131-3 | PLC programming languages (ST, LD, FBD, SFC, IL), used for both controller and PLC-resident model code |
| IEC 61131-10 (PLCopen XML) | XML exchange format for PLC programs |
| IEC 62541 (OPC UA) | Platform-independent communication and information modeling standard for data exchange |
| IEC 62714 (AutomationML) | Neutral data format for exchanging engineering data (topology, geometry, kinematics, logic) |
| FMI (Functional Mock-up Interface) 2.0 / 3.0 and SSP | Model exchange and co-simulation standards, and system structure description |
| VDI 3693 | German guideline series on virtual commissioning (terminology, model types, application) |
| ISO 23247 | Digital twin framework for manufacturing |
| IEC 63278 (Asset Administration Shell) | Standardized digital representation of assets in industrial applications |
| ISO 13849-1/-2, IEC 62061 | Safety of machinery control systems and validation of safety functions |
| IEC 62443 series | Industrial automation and control systems cybersecurity |

Standard editions and parts evolve, so confirm current versions before citing them in project documents.

**Conclusion**

Digital twins for commissioning move defect discovery from the plant floor to the engineering office. By coupling the unchanged PLC program to a validated virtual plant (through a soft PLC or hardware-in-the-loop setup), teams can test sequences, interlocks, timing, HMI behavior, and failure responses safely and repeatedly. The practical keys to success are selecting an appropriate fidelity level, maintaining a single source of truth for I/O, synchronizing time bases, validating the model, automating regression tests, and being explicit about what must still be verified on site (wiring, calibration, tuning, and safety functions). When the twin is maintained after startup, it becomes a lasting asset for change management, troubleshooting, and training.

**Related Topics**

- Virtual Commissioning workflows and VDI 3693 model types
- PLC simulators and soft PLC configuration (S7-PLCSIM Advanced, TwinCAT, CODESYS Virtual Control)
- Hardware-in-the-Loop test benches and I/O simulators
- OPC UA information modeling for simulation coupling
- Co-simulation with FMI/FMU and Simulink
- Robot virtual controllers and offline programming
- Process simulation and dynamic modeling for control loop tuning
- Automated PLC testing frameworks and CI/CD for automation projects
- Site Acceptance Testing and delta commissioning checklists
- Asset Administration Shell and digital twin interoperability
- Cybersecurity of simulation and engineering environments
- XR/VR for operator training and virtual walkthroughs
## Virtual Commissioning


### Overview

**Virtual commissioning (VC)** is the practice of validating an automation system's control software, and often its HMI/SCADA and robot programs, against a simulation model of the machine or plant before the physical system is built or energized. The real control program runs in a real, emulated, or soft controller. Sensors, actuators, drives, robots, and material flow are replaced by simulation models connected through the same signal interface the physical equipment would use.

The practical goals are to:

- find logic, sequencing, interlock, and handshake defects while they are cheap to fix and cannot hurt anyone
- let software development proceed in parallel with mechanical and electrical build
- reduce the amount of on-site debugging
- provide a safe environment for operator training and what-if experiments

Virtual commissioning is built from simulation techniques that can be summarized as follows:

| Term | Meaning |
| --- | --- |
| **MIL** (Model-in-the-Loop) | Control logic exists as a model and is simulated together with a plant model |
| **SIL** (Software-in-the-Loop) | The actual control program runs on a soft PLC or vendor emulator, coupled to a software plant model |
| **PIL** (Processor-in-the-Loop) | Compiled code runs on the target processor while the plant remains simulated |
| **HIL** (Hardware-in-the-Loop) | The real controller and I/O hardware are wired to a real-time simulator that emulates sensors and actuators electrically |
| **Digital twin** | A virtual representation of an asset kept consistent with it; in this context, a plant model detailed enough to execute closed-loop scenarios |
| **FMI / FMU** | Functional Mock-up Interface and Functional Mock-up Unit, a standard for packaging simulation models for exchange and co-simulation |
| **Cyclic scan** | A PLC repeatedly reads inputs, executes the program once, and writes outputs; every VC coupling has to respect this cycle |

**Key Points**

- Virtual commissioning is a verification activity for control software. It is not a substitute for real commissioning, safety validation, or acceptance testing.
- It is only as valid as the models behind it. A model that is too idealized produces false confidence.
- The core engineering problems are interface definition, model fidelity selection, time synchronization, and scenario design.
- Terminology and model classification are addressed by the German guideline series VDI 3693 [Unverified: exact part numbering and current edition, so check the current VDI catalog].

### Where Virtual Commissioning Sits in the Lifecycle

```mermaid
flowchart LR
    A["Engineering: mechanical, electrical, process design"] --> B["Control software development"]
    A --> C["Plant model building"]
    B --> D["Virtual commissioning: control + model in the loop"]
    C --> D
    D --> E["Defect fixes in software and design"]
    E --> D
    D --> F["Factory acceptance test"]
    F --> G["Site installation"]
    G --> H["Real commissioning"]
    H --> I["Site acceptance test and handover"]
```

Virtual commissioning overlaps with mechanical and electrical build. The controller program and the model are developed from the same engineering data, such as the I/O list, P&ID or layout, kinematic design, and sequence descriptions, so changes to one must be reflected in the other.

### Typical Use Cases

| Use case | What is validated | Minimum model fidelity |
| --- | --- | --- |
| PLC sequence and interlock checkout | State machines, permissives, alarms, mode changes | Behavioral (signal-level) |
| Material-flow and line behavior | Accumulation, blocking and starving, buffer sizing, throughput | Behavioral with timing and geometry |
| Robot cell logic and handshakes | Cell-to-robot signals, zone interlocks, recovery after faults | Behavioral plus robot virtual controller |
| Robot reachability and cycle time | Paths, collisions, cycle-time estimates | Kinematic 3D model |
| HMI/SCADA checkout | Screens, alarms, recipes, trending, access to tags | Behavioral, with full tag coverage |
| Operator and maintenance training | Procedures, fault diagnosis | Behavioral to physical, depending on realism needed |
| Process control tuning (continuous processes) | Loop response, startup and shutdown sequences | Physical (dynamic equations) |
| Change validation on running plants | Modifications tested on a model before download | Matches the existing plant's behavior |

### Model Classes and Fidelity

Plant models are chosen by what they must reproduce. Higher fidelity is more expensive to build, slower to execute, and harder to keep in sync with the design.

| Model class | Describes | Typical content |
| --- | --- | --- |
| **Behavioral (logic) model** | Signal response of a device | Cylinder extends in 0.4 s when valve energized; sensor changes at end positions; drive reaches speed after ramp |
| **Kinematic model** | Geometry and motion | CAD, axis limits, robot kinematics, collision volumes |
| **Physical (dynamic) model** | Governing equations | Mass, inertia, friction, thermal and fluid dynamics |
| **Material-flow model** | Movement of parts or product | Conveyor speeds, part tracking, buffers, sensors triggered by position |
| **Controller emulation** | The control device | Vendor emulator, soft PLC, or robot virtual controller |
| **Environment/operator model** | Human and external interaction | Operator pushbuttons, upstream and downstream systems |

```mermaid
flowchart TD
    Q1{"What must be validated?"}
    Q1 -->|"Signal logic and sequences"| M1["Behavioral model"]
    Q1 -->|"Geometry, reach, collisions"| M2["Kinematic 3D model"]
    Q1 -->|"Process dynamics, control tuning"| M3["Physical model"]
    Q1 -->|"Throughput, blocking, starving"| M4["Material-flow model"]
    M1 --> R["Select the lowest fidelity that can expose the defects of interest"]
    M2 --> R
    M3 --> R
    M4 --> R
```

A useful discipline is to start with a behavioral model for every device in the I/O list and add kinematic or physical detail only where the test goals require it.

### Reference Architecture

The following diagram shows the elements of a typical SIL-based virtual commissioning setup.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="sans-serif" font-size="13">
<title>Virtual Commissioning Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="780" height="380" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">Virtual Commissioning Reference Architecture (svg_diagram)</text>
<rect x="20" y="42" width="740" height="50" rx="6" fill="#f3f0ff" stroke="#6741d9" stroke-width="2" />
<text x="390" y="64" text-anchor="middle" font-weight="bold" fill="#111111">Engineering Data</text>
<text x="390" y="82" text-anchor="middle" font-size="12" fill="#111111">CAD layout, I/O list, electrical plans, sequence specs, AutomationML exports</text>
<rect x="20" y="140" width="220" height="110" rx="6" fill="#e8f0fe" stroke="#3b5bdb" stroke-width="2" />
<text x="130" y="168" text-anchor="middle" font-weight="bold" fill="#111111">Control System</text>
<text x="130" y="190" text-anchor="middle" font-size="12" fill="#111111">PLC program (soft PLC or emulator)</text>
<text x="130" y="208" text-anchor="middle" font-size="12" fill="#111111">robot virtual controller</text>
<text x="130" y="226" text-anchor="middle" font-size="12" fill="#111111">HMI / SCADA</text>
<rect x="280" y="140" width="220" height="110" rx="6" fill="#e6fcf5" stroke="#0b7285" stroke-width="2" />
<text x="390" y="168" text-anchor="middle" font-weight="bold" fill="#111111">Coupling Layer</text>
<text x="390" y="190" text-anchor="middle" font-size="12" fill="#111111">OPC UA / vendor API / virtual fieldbus</text>
<text x="390" y="208" text-anchor="middle" font-size="12" fill="#111111">signal mapping, scaling</text>
<text x="390" y="226" text-anchor="middle" font-size="12" fill="#111111">time synchronization</text>
<rect x="540" y="140" width="220" height="110" rx="6" fill="#fff4e6" stroke="#d9480f" stroke-width="2" />
<text x="650" y="168" text-anchor="middle" font-weight="bold" fill="#111111">Simulation Models</text>
<text x="650" y="190" text-anchor="middle" font-size="12" fill="#111111">device behavior, 3D kinematics</text>
<text x="650" y="208" text-anchor="middle" font-size="12" fill="#111111">material flow, process physics</text>
<text x="650" y="226" text-anchor="middle" font-size="12" fill="#111111">fault injection hooks</text>
<line x1="240" y1="180" x2="280" y2="180" stroke="#333333" stroke-width="2" marker-end="url(#vcarr)" />
<line x1="280" y1="214" x2="240" y2="214" stroke="#333333" stroke-width="2" marker-end="url(#vcarr)" />
<line x1="500" y1="180" x2="540" y2="180" stroke="#333333" stroke-width="2" marker-end="url(#vcarr)" />
<line x1="540" y1="214" x2="500" y2="214" stroke="#333333" stroke-width="2" marker-end="url(#vcarr)" />
<line x1="130" y1="92" x2="130" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#vcarr)" />
<line x1="650" y1="92" x2="650" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#vcarr)" />
<text x="140" y="120" font-size="11" fill="#111111">I/O list, program</text>
<text x="660" y="120" font-size="11" fill="#111111">models, layout</text>
<rect x="20" y="300" width="740" height="56" rx="6" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="390" y="324" text-anchor="middle" font-weight="bold" fill="#111111">Test Orchestrator</text>
<text x="390" y="342" text-anchor="middle" font-size="12" fill="#111111">scenarios, scheduler, assertions, trace recording, reports</text>
<line x1="390" y1="300" x2="390" y2="250" stroke="#333333" stroke-width="2" marker-end="url(#vcarr)" />
<text x="400" y="280" font-size="11" fill="#111111">run, step, inject, observe</text>
</svg>

### Interface Specification: The Signal Contract

The coupling between controller and model is defined by a **signal list** derived from the I/O list. Each entry should carry:

| Field | Purpose |
| --- | --- |
| Signal name (controller tag) | Single naming authority shared by program, model, and HMI |
| Direction | Controller input (sensor) or controller output (actuator) |
| Data type and engineering unit | BOOL, INT, REAL; scaling, such as 4–20 mA mapped to 0–3000 mm |
| Update rate or priority | Which signals are exchanged every cycle and which are slower |
| Initial or safe value | Value presented when the model is not yet running |
| Device owner in the model | Which model component produces or consumes the signal |

Common coupling mechanisms:

| Mechanism | Notes |
| --- | --- |
| Vendor simulator API (for example, a PC-based PLC simulator exposing a programmatic interface) | Often supports a single-step or lockstep mode; availability depends on product and version |
| OPC UA (IEC 62541) | Vendor-neutral and well suited to tags and structured data; latency and update-rate behavior depend on the server and subscription settings |
| Modbus TCP | Simple and widely supported by soft PLCs; limited data modeling |
| Virtual fieldbus or network adapter | Lets a soft controller present PROFINET or EtherNet/IP-style I/O to the model; product specific |
| Shared memory or in-process API | Lowest latency; typically within a single vendor's tool suite |
| Native PC-based controller interfaces | When the control runtime runs on the PC itself, the model can often be linked through the runtime's own interface |

A mismatch between signal list and program is one of the most common sources of wasted effort. A practical rule is to generate both the controller's I/O mapping layer and the model's interface from one source of truth, and to fail the build when they diverge.

### Time Synchronization

PLC logic is cyclic, and plant models advance in discrete time steps. How the two are coupled determines whether results are repeatable.

| Mode | Behavior | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Lockstep** | The model advances by one step per controller scan, with an explicit handshake | Deterministic and repeatable; can run faster than real time | Needs a controller or emulator with single-step support |
| **Free-running (real time)** | Controller and model run independently against the wall clock | Works with any runtime; behaves like the real machine | Non-deterministic jitter; cannot be accelerated |
| **Co-simulation master** | A master steps several models (for example, FMUs) with a communication step size | Combines models from different tools | Coupling error depends on step size and algorithm |

**Position error from exchange delay.** For a part moving on a conveyor at speed $v$, the position error at the moment the controller reacts is approximately

$$e_{pos} \approx v\,(T_{scan} + T_{io})$$

where $T_{scan}$ is the controller scan time and $T_{io}$ is the coupling latency. For $v = 0.5\ \text{m/s}$, $T_{scan} = 10\ \text{ms}$, and $T_{io} = 0$ (ideal lockstep):

$$e_{pos} \approx 0.5 \times 0.010 = 0.005\ \text{m} = 5\ \text{mm}$$

If the sensor window is narrower than this error, the controller can miss the part entirely. This is a real design constraint in the physical system, and the simulation reproduces it only if the model's step size and exchange delay are realistic.

**Real-time factor.** The ratio of simulated time to wall-clock time is

$$RTF = \frac{t_{sim}}{t_{wall}}$$

A value $RTF > 1$ runs faster than real time. Accelerated simulation is valid only when everything that depends on time is also accelerated. Runtime timers in a controller (such as TON/TOF function blocks) generally follow the controller's own clock, so they do not speed up when only the model is accelerated. Either use a runtime that supports time scaling, inject time into the logic under test, or run in real time [Inference: time-scaling support varies by product].

**Co-simulation step size.** In an FMI co-simulation, the master chooses a communication step $h$. Smaller $h$ reduces coupling error and increases cost. A step larger than the fastest relevant dynamic of the plant can produce wrong or unstable results, so $h$ should be justified against the plant's time constants and the controller's scan time.

### Example: Pick Cell with a Lockstep Harness

The example below validates a simple robot pick cell. An infeed conveyor moves parts toward a pick position, a sensor detects the part, the conveyor must stop, a robot pick is commanded, and the conveyor restarts after the robot reports completion. A timeout must raise a fault if the robot never responds.

#### Control Logic (Structured Text)

```iecst
TYPE E_CellState :
(
    Run     := 0,
    Pick    := 1,
    Faulted := 2
) INT;
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_PickCellSequencer
VAR_INPUT
    bPartAtPick  : BOOL;           // photo-eye at pick position
    bRobotDone   : BOOL;           // robot handshake: pick completed
    tPickTimeout : TIME := T#3S;   // maximum time allowed for a pick
END_VAR
VAR_OUTPUT
    bConveyorRun  : BOOL;
    bRobotPickCmd : BOOL;
    bFault        : BOOL;
    eState        : E_CellState := E_CellState.Run;
END_VAR
VAR
    tonPick : TON;
END_VAR

tonPick(IN := (eState = E_CellState.Pick), PT := tPickTimeout);

CASE eState OF
    E_CellState.Run:
        IF bPartAtPick THEN
            eState := E_CellState.Pick;
        END_IF

    E_CellState.Pick:
        IF bRobotDone THEN
            eState := E_CellState.Run;
        ELSIF tonPick.Q THEN
            eState := E_CellState.Faulted;      // robot never answered
        END_IF

    E_CellState.Faulted:
        ;   // latched; operator reset omitted for brevity
END_CASE

bConveyorRun  := (eState = E_CellState.Run);
bRobotPickCmd := (eState = E_CellState.Pick);
bFault        := (eState = E_CellState.Faulted);
```

#### Plant Model and Test Harness (Python)

The harness is protocol-agnostic. A `ReferenceController` class mirrors the ST logic so the example runs without any PLC runtime. In a real setup, the stand-in is replaced by an adapter implementing the same `exchange` method over OPC UA or a vendor API. In that case, the lockstep handshake depends on the runtime's single-step capability.

```python
# vc_harness.py
from __future__ import annotations

from dataclasses import dataclass, field
from typing import Callable, Protocol

Signals = dict[str, bool]


# ---------- Plant model: infeed conveyor + robot pick station ----------
@dataclass
class CellPlant:
    speed_mps: float = 0.5
    pick_pos_m: float = 1.0
    sensor_window_m: float = 0.01      # photo-eye sees +/- 10 mm around the pick position
    overrun_m: float = 0.05            # a part this far past the pick position is "missed"
    min_gap_m: float = 0.3             # infeed gate: minimum spacing at the start
    pick_time_s: float = 1.2
    spawn_interval_s: float = 3.0
    parts: list[float] = field(default_factory=list)
    picked: int = 0
    missed: int = 0
    _since_spawn: float = field(default=0.0, init=False)
    _pick_timer: float | None = field(default=None, init=False)
    _done: bool = field(default=False, init=False)

    def __post_init__(self) -> None:
        self._since_spawn = self.spawn_interval_s      # first part spawns immediately

    def _part_at_pick(self) -> int | None:
        for i, p in enumerate(self.parts):
            if abs(p - self.pick_pos_m) <= self.sensor_window_m:
                return i
        return None

    def sensors(self) -> Signals:
        return {"PartAtPick": self._part_at_pick() is not None,
                "RobotDone": self._done}

    def step(self, outputs: Signals, dt: float) -> None:
        # Conveyor motion
        if outputs.get("ConveyorRun", False):
            self.parts = [p + self.speed_mps * dt for p in self.parts]

        # Infeed
        self._since_spawn += dt
        if self._since_spawn >= self.spawn_interval_s and all(p > self.min_gap_m for p in self.parts):
            self.parts.append(0.0)
            self._since_spawn = 0.0

        # Robot behavior: starts on command if a part is present, reports done, resets on command drop
        if outputs.get("RobotPickCmd", False):
            if self._pick_timer is None:
                if not self._done and self._part_at_pick() is not None:
                    self._pick_timer = self.pick_time_s
            else:
                self._pick_timer -= dt
                if self._pick_timer <= 0.0:
                    idx = self._part_at_pick()
                    if idx is not None:
                        del self.parts[idx]
                        self.picked += 1
                    self._pick_timer = None
                    self._done = True
        else:
            self._pick_timer = None
            self._done = False

        # Parts that travel past the pick position were missed
        gone = [p for p in self.parts if p > self.pick_pos_m + self.overrun_m]
        self.missed += len(gone)
        self.parts = [p for p in self.parts if p <= self.pick_pos_m + self.overrun_m]


# ---------- Controller link abstraction ----------
class ControllerLink(Protocol):
    def exchange(self, inputs: Signals) -> Signals:
        """Present sensor values, run exactly one controller scan, return actuator values."""
        ...


class ReferenceController:
    """Python stand-in with the same behavior as FB_PickCellSequencer.
    Replace with an adapter to a real soft PLC or emulator for actual virtual commissioning."""

    def __init__(self, scan_ms: int = 10, pick_timeout_ms: int = 3000) -> None:
        self.scan_ms = scan_ms
        self.pick_timeout_ms = pick_timeout_ms
        self.state = "RUN"
        self._pick_elapsed_ms = 0

    def exchange(self, inputs: Signals) -> Signals:
        if self.state == "RUN":
            if inputs["PartAtPick"]:
                self.state = "PICK"
                self._pick_elapsed_ms = 0
        elif self.state == "PICK":
            self._pick_elapsed_ms += self.scan_ms
            if inputs["RobotDone"]:
                self.state = "RUN"
            elif self._pick_elapsed_ms >= self.pick_timeout_ms:
                self.state = "FAULT"
        return {"ConveyorRun": self.state == "RUN",
                "RobotPickCmd": self.state == "PICK",
                "Fault": self.state == "FAULT"}


# ---------- Lockstep scenario runner ----------
InputMutator = Callable[[float, Signals], Signals]


def run_scenario(link: ControllerLink, plant: CellPlant, duration_s: float,
                 dt: float = 0.010, mutate_inputs: InputMutator | None = None):
    """Per tick: advance the plant with the last outputs, sample sensors,
    optionally corrupt them (fault injection), run exactly one controller scan."""
    outputs: Signals = {"ConveyorRun": False, "RobotPickCmd": False, "Fault": False}
    trace = []
    for k in range(int(round(duration_s / dt))):
        t = k * dt
        plant.step(outputs, dt)
        inputs = plant.sensors()
        if mutate_inputs is not None:
            inputs = mutate_inputs(t, inputs)
        outputs = link.exchange(inputs)
        trace.append((t, dict(inputs), dict(outputs)))
    return trace
```

```python
# test_pick_cell.py
from vc_harness import CellPlant, ReferenceController, run_scenario


def test_nominal_cycle_picks_without_misses():
    plant, ctl = CellPlant(), ReferenceController()
    trace = run_scenario(ctl, plant, duration_s=60.0)

    assert plant.missed == 0                      # no part ever passed the pick position
    assert plant.picked >= 15                     # expected ~18 at 3.2 s cycle time
    # Interlock: the conveyor never runs while a pick is commanded
    assert not any(o["ConveyorRun"] and o["RobotPickCmd"] for _, _, o in trace)
    assert not any(o["Fault"] for _, _, o in trace)


def test_robot_never_responds_raises_fault_and_stops_cell():
    def robot_done_stuck_low(t, inputs):
        return {**inputs, "RobotDone": False} if t >= 10.0 else inputs

    plant, ctl = CellPlant(), ReferenceController()
    trace = run_scenario(ctl, plant, duration_s=30.0, mutate_inputs=robot_done_stuck_low)

    final = trace[-1][2]
    assert final["Fault"] is True
    assert final["ConveyorRun"] is False
    assert final["RobotPickCmd"] is False
    assert plant.missed == 0                      # fault handling stopped the line safely
```

**Output** (illustrative only; exact formatting depends on the test runner)

```text
test_pick_cell.py::test_nominal_cycle_picks_without_misses PASSED
test_pick_cell.py::test_robot_never_responds_raises_fault_and_stops_cell PASSED
2 passed
```

**Expected cycle time and throughput**

With conveyor length $L$ from the infeed to the pick position, conveyor speed $v$, and pick duration $t_{pick}$:

$$CT = \frac{L}{v} + t_{pick} = \frac{1.0}{0.5} + 1.2 = 3.2\ \text{s}$$



$$\Theta = \frac{3600}{CT} = \frac{3600}{3.2} = 1125\ \text{parts/hour}$$

Because the conveyor stops while the robot picks, travel and picking are serialized, which is why $CT$ is a sum. A simulation can quantify design changes (a faster conveyor, an accumulation buffer, or overlapping travel with picking) before any hardware is purchased.

### Robot Cells and Robotics Middleware

Robotic cells usually involve more than one controller, with a PLC acting as cell supervisor and one or more robot controllers executing motion.

| Concern | Virtual commissioning approach |
| --- | --- |
| Robot controller behavior | Many robot vendors provide virtual controllers that run the same controller software as the physical robot, so programs and signal I/O can be tested offline [Inference: fidelity and licensing are vendor and version specific] |
| Reachability and collisions | A 3D kinematic model with CAD of the cell, tools, fixtures, and parts |
| Cell-to-robot handshakes | Digital I/O or fieldbus signals mapped between the PLC and the virtual robot controller |
| Open-source robotics stacks | In ROS 2 setups, a physics simulator such as Gazebo can provide the plant, and the ros2_control framework includes mock hardware components that stand in for real drives. A bridge node can exchange values between the PLC (over OPC UA or similar) and ROS 2 topics or interfaces |
| Cycle-time estimation | Offline robot programs plus the 3D model give planning-level estimates; accuracy depends on how well acceleration limits, blending, and payload are modeled |

Typical cell scenarios to verify virtually:

| Scenario | What to check |
| --- | --- |
| Robot-at-home handshake | Conveyor or fixture release only after the robot confirms home |
| Shared zone interlock | Only one device holds access to a shared zone at a time |
| Gripper or part-presence failure | The cell enters a defined hold state and has a recovery path |
| Door or guard opened | Motion stops or reduces per the risk assessment logic |
| Emergency stop recovery | Restart only after explicit reset and from a safe sequence point |
| Mode changes | Transitions between automatic, manual, and teach do not leave stale commands active |

### Fault Injection and Scenario Design

Virtual commissioning is most valuable for situations that are hazardous, destructive, or impractical to provoke on a real machine.

| Fault class | Injection method | Typical expected behavior |
| --- | --- | --- |
| Sensor stuck-at or failed | Freeze or force the model's signal | Plausibility alarm or sequence timeout |
| Actuator failure (cylinder does not move) | Disable the model's actuator response | Timeout fault and safe state |
| Communication loss | Stop updating signals or a fieldbus device | Watchdog trip and defined fallback values |
| Drive or device fault | Raise the model's fault bit | Controlled stop and alarm |
| Unexpected product | Introduce an out-of-spec part in the material-flow model | Reject or hold logic |
| Power loss and restart | Cold and warm restart of the controller at different sequence steps | Defined initial state and correct handling of retentive data |
| Operator misuse | Out-of-order commands, simultaneous start/stop | Documented priority, normally stop wins |
| Timing extremes | Slow actuators, delayed sensors, jitter | Sequences still complete, or fail safely |

A scenario should be written as a repeatable script with stated initial conditions, stimuli, and pass criteria, and each should trace back to a requirement or a hazard. Scenarios that are run once by hand in a 3D viewer give weak evidence compared to scripted, automated ones.

### Workflow

```mermaid
flowchart TD
    A["1. Define scope and goals: what must the simulation prove?"] --> B["2. Freeze the signal contract from the I/O list"]
    B --> C["3. Build or reuse device models from a library"]
    C --> D["4. Connect controller and model, verify the I/O mapping"]
    D --> E["5. Run scripted scenarios: nominal, fault, restart"]
    E --> F{"Defects found?"}
    F -- Yes --> G["6. Fix program or design and re-run regression"]
    G --> E
    F -- No --> H["7. Archive models, program version, results"]
    H --> I["8. Hand over to real commissioning and record model-vs-reality deltas"]
```

**Lockstep exchange sequence**

```mermaid
sequenceDiagram
    participant O as Orchestrator
    participant M as Plant Model
    participant C as Controller
    loop every simulation tick
        O->>M: advance by dt using last actuator values
        M-->>O: new sensor values
        O->>C: write sensor values
        O->>C: run exactly one scan
        C-->>O: actuator values
    end
```

### Model Validation and Credibility

A simulation result is evidence only to the extent that the model is credible for the question being asked.

- **Verification** asks whether the model was built correctly: does it implement the device specifications and interface list?
- **Validation** asks whether the model is a good enough representation of the real system for its intended purpose.

When measurements from similar equipment exist, a simple comparison metric is the relative error

$$\epsilon = \frac{\left| y_{sim} - y_{real} \right|}{\left| y_{real} \right|}$$

applied to quantities such as actuator travel time, cycle time, or settling time. The acceptable $\epsilon$ depends on the decisions the model supports. A model that predicts logic correctness can tolerate a loose timing error, while one used to size a buffer or verify a hard reaction-time requirement cannot.

After real commissioning, differences between predicted and measured behavior should be recorded and fed back into the model library, so later projects start from better parameters.

### Configuration Management and Automation

- **Version-lock everything together:** controller program, I/O list, model files, parameter sets, scenario scripts, and tool and runtime versions. A test result is meaningful only with its exact configuration.
- **Generate rather than hand-copy:** produce I/O mapping code, tag lists, and model interfaces from engineering data where possible. Neutral exchange formats such as AutomationML (IEC 62714) exist for plant engineering data [Unverified: tool support varies widely].
- **Reuse device models:** build a library of validated behavioral models (valves, cylinders, motors, conveyors, sensors) with standard parameters.
- **Automate regression:** run the scripted scenarios on every program change, as far as the vendor tooling and licensing allow. Headless execution depends on each vendor's automation interfaces.
- **Keep traces:** record inputs and outputs per tick so that failures can be replayed and compared after changes.

### Tooling Landscape

Product capabilities, naming, and licensing change frequently, so treat this as orientation and verify against current vendor documentation.

| Category | Examples |
| --- | --- |
| PLC emulators and soft PLCs | Siemens S7-PLCSIM and PLCSIM Advanced; Rockwell emulation products; CODESYS soft PLC runtimes; Beckhoff TwinCAT 3 on PC hardware; OpenPLC |
| Plant and machine simulation | Siemens SIMIT and Tecnomatix Process Simulate; Visual Components; Emulate3D and Demo3D; Factory I/O; Simumatik |
| Robot offline programming and virtual controllers | ABB RobotStudio, KUKA.Sim and OfficeLite, FANUC ROBOGUIDE, and other vendor tools |
| General modeling and co-simulation | MATLAB/Simulink, Modelica-based tools, FMI-compliant tools, and co-simulation masters |
| Open-source robotics | ROS 2 with Gazebo or other physics engines, ros2_control mock hardware |
| Protocols and libraries | OPC UA (for example asyncua, open62541), Modbus TCP (pymodbus), pytest or Robot Framework for orchestration |

### Safety, Security, and Limits

**Safety.** Virtual commissioning can check the logic around safety functions, such as whether a door-open input stops motion in the simulated sequence. It cannot validate the safety-rated hardware, wiring, response times, or stopping distances, and it does not replace the verification and validation required by the applicable standards. Examples include ISO 12100 and ISO 10218 for robots, ISO 13849-1 and IEC 62061 for machinery, and IEC 61508 and IEC 61511 for functional safety and process industries. Safety validation is carried out on the real system, with certified devices and procedures.

**Security.** Soft PLCs and OPC UA or Modbus test servers in lab setups often run without authentication. Keep simulation networks isolated from production networks and give the simulated controllers addressing that cannot be confused with real equipment. IEC 62443 governs security for the real industrial system.

**Common pitfalls**

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Model is too ideal (no delays, noise, friction, or backlash) | The control logic looks robust but fails on site | Add realistic actuator delays, sensor latency, and noise; calibrate against real equipment data |
| Model and program built from different I/O list versions | Signals are wrong or mismatched; time wasted | Generate both from one source and check the match automatically |
| Simulated timing is wrongly assumed to match the target | Timing defects are missed | Verify timing on target hardware or HIL; keep simulation-only timing claims modest |
| Accelerated simulation with real-time controller timers | Timers and model disagree about elapsed time | Use lockstep with injected time, a time-scaling runtime, or run in real time |
| Only happy-path scenarios | Fault handling is untested | Maintain a fault-injection suite tied to the hazard analysis |
| Test hooks or forced values left in production code | Unexpected behavior on the real machine | Separate test builds; review before release; verify forces are cleared |
| Model effort exceeds its value | Cost overruns | Choose the lowest fidelity that meets the goals; reuse libraries |
| Treating a passed simulation as acceptance | Residual defects reach the site | Keep FAT/SAT and real commissioning; use simulation to reduce, not remove, on-site testing |
| Simulated controller linked to real plant network | Commands reach real equipment | Network isolation and access control |
| Model never updated after design changes | Tests pass against an outdated plant | Change-triggered model updates and regression runs |

### Benefits and Realistic Expectations

Commonly cited benefits include earlier defect detection, parallel development, reduced risk during start-up, reusable models for training, and a ready environment for later change validation. The size of the benefit depends strongly on project type, model reuse, team experience, and how much of the logic can be tested at signal level, so any specific time or cost saving should be treated as [Unverified] until measured on comparable projects. The cost side includes model building, tool licenses, interface engineering, and the effort of keeping the model synchronized with design changes.

### Virtual Commissioning Checklist

- The goals of the simulation are written down, along with what it will not prove.
- A single signal list drives both the control program's I/O layer and the model interface.
- The model fidelity is justified for each test goal.
- Coupling mode and time step are defined, with the position or timing error they imply.
- Scenarios are scripted and traceable to requirements and hazards.
- Fault injection covers sensors, actuators, communication, restarts, and operator misuse.
- Cold and warm restart behavior is exercised.
- Timing requirements that depend on real hardware are scheduled for HIL or on-site verification.
- Safety functions are marked for validation on the real system.
- Controller program, model, parameters, and tool versions are archived together with results.
- Test hooks and forced signals are removed from release builds.
- Simulation networks are isolated from production networks.
- Differences between model and real behavior are recorded after commissioning.

**Conclusion**

Virtual commissioning moves a large part of control-software debugging from the plant floor to a protected, repeatable, and automatable environment. Its value comes from a disciplined signal contract, models of just enough fidelity, deterministic coupling between controller and plant, scripted scenarios including faults, and strict configuration management. Its limits are equally important: timing on target hardware, electrical and mechanical reality, and certified safety functions still have to be verified on the real system.

**Related Topics**

- Digital twin architectures and synchronization with operating plants
- FMI/FMU co-simulation and master algorithms (Jacobi and Gauss-Seidel coupling)
- OPC UA information modeling and companion specifications for machine interfaces
- AutomationML and automated generation of simulation models from engineering data
- HIL test bench design and real-time simulator selection
- Robot offline programming, reachability analysis, and cycle-time optimization
- ROS 2 integration with PLC systems (OPC UA bridges, ros2_control)
- Discrete-event simulation for throughput, buffering, and line balancing
- Model validation, calibration, and uncertainty quantification
- Functional safety lifecycle (IEC 61508, ISO 13849-1, ISO 10218) and safety validation
- Industrial cybersecurity (IEC 62443) for test and production networks
- Regression test automation and CI pipelines for PLC and robot programs
- Virtual operator training and augmented-reality commissioning support
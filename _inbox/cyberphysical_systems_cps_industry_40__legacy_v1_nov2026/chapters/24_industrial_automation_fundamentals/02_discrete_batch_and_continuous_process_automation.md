## Discrete, Batch, and Continuous Process Automation


### Overview and Motivation

Industrial production processes fall into three broad categories according to how material and product move through the plant. The category determines what the automation system must do, which control techniques dominate, which standards apply, and how the process is modelled and simulated.

| Category | Core idea | Typical products |
| --- | --- | --- |
| **Discrete** | Countable, individually identifiable items are made, moved, and assembled | Cars, electronics, machined parts, packaged goods |
| **Batch** | A finite quantity of material is processed as a unit, following a recipe, in a defined sequence of steps | Pharmaceuticals, specialty chemicals, food and beverage, paints |
| **Continuous** | Material flows without interruption, and the process runs near a steady operating point | Oil refining, power generation, bulk chemicals, paper, water treatment |

Many real plants are **hybrid**. For example, a beverage plant mixes syrup in batches, processes water continuously, and fills and packs bottles discretely. A Cyber-Physical Systems (CPS) engineer therefore needs all three views.

**Why it matters for CPS and Industry 4.0**

- The automation architecture, safety concept, data model, and digital-twin design all depend on the process type. A discrete twin is largely an event-driven logic and kinematics model. A continuous twin is a set of differential equations. A batch twin combines recipe execution with continuous unit dynamics.
- Industry 4.0 trends such as batch-size-one production, modular process plants, and flexible reconfiguration blur the boundaries and make hybrid thinking essential.
- Choosing the wrong paradigm, for example scanning a recipe-driven reactor as if it were a simple machine sequence, produces systems that are hard to validate, maintain, and audit.

**Key Points**

- The three categories describe the dominant *behaviour*, not a strict plant classification.
- Discrete automation emphasizes **sequencing and timing of events**, continuous automation emphasizes **feedback regulation of variables**, and batch automation emphasizes **procedure and recipe management** layered on top of both.
- Safety, quality records, and equipment flexibility requirements differ sharply among the three.

### The Spectrum of Process Types

(svg_diagram) The diagram below places the three categories on a spectrum and shows where hybrid processes sit.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="800" height="320" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Process Type Spectrum (svg_diagram)</title>
<rect x="0" y="0" width="800" height="320" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold">Process Type Spectrum (svg_diagram)</text>
<line x1="40" y1="52" x2="760" y2="52" stroke="#333333" stroke-width="1.5" marker-end="url(#spArrow)" />
<text x="40" y="46" font-size="12" fill="#444444">Countable items</text>
<text x="760" y="46" text-anchor="end" font-size="12" fill="#444444">Uninterrupted material flow</text>
<rect x="30" y="70" width="230" height="150" rx="8" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="145" y="95" text-anchor="middle" font-weight="bold" font-size="15">Discrete</text>
<text x="145" y="122" text-anchor="middle">Event-driven sequencing</text>
<text x="145" y="142" text-anchor="middle">Cycle time, takt, throughput</text>
<text x="145" y="162" text-anchor="middle">PLCs, robots, motion control</text>
<text x="145" y="182" text-anchor="middle">Machine safety functions</text>
<text x="145" y="202" text-anchor="middle" font-size="11" fill="#555555">Assembly, machining, packaging</text>
<rect x="285" y="70" width="230" height="150" rx="8" fill="#fff4dc" stroke="#b7791f" />
<text x="400" y="95" text-anchor="middle" font-weight="bold" font-size="15">Batch</text>
<text x="400" y="122" text-anchor="middle">Recipes and procedures</text>
<text x="400" y="142" text-anchor="middle">Batch size, cycle time, genealogy</text>
<text x="400" y="162" text-anchor="middle">Batch manager + DCS or PLC</text>
<text x="400" y="182" text-anchor="middle">Flexible equipment allocation</text>
<text x="400" y="202" text-anchor="middle" font-size="11" fill="#555555">Pharma, specialty chemicals, food</text>
<rect x="540" y="70" width="230" height="150" rx="8" fill="#e6f6ec" stroke="#2f855a" />
<text x="655" y="95" text-anchor="middle" font-weight="bold" font-size="15">Continuous</text>
<text x="655" y="122" text-anchor="middle">Feedback regulation</text>
<text x="655" y="142" text-anchor="middle">Stability, disturbance rejection</text>
<text x="655" y="162" text-anchor="middle">DCS, PID, model predictive control</text>
<text x="655" y="182" text-anchor="middle">Process safety systems</text>
<text x="655" y="202" text-anchor="middle" font-size="11" fill="#555555">Refining, power, water, paper</text>
<path d="M145 235 L145 255 L655 255 L655 235" fill="none" stroke="#6b46c1" stroke-width="1.5" />
<rect x="250" y="268" width="300" height="34" rx="6" fill="#f3e8fb" stroke="#6b46c1" />
<text x="400" y="290" text-anchor="middle" font-weight="bold">Hybrid plants combine all three</text>
</svg>

### Comparison of the Three Paradigms

| Aspect | Discrete | Batch | Continuous |
| --- | --- | --- | --- |
| Product flow | Individual units | Finite lots of material | Uninterrupted stream |
| Dominant variables | Binary signals, positions, counts | Phase and step states, quantities, parameters | Analog variables: temperature, pressure, flow, level, composition |
| Time semantics | Event-driven, cyclic scan, motion profiles | Sequential with hold, restart, and abort handling | Continuous time with feedback loops |
| Typical control task | Interlocks, sequences, motion, robotics | Recipe execution, equipment allocation, phase logic | PID regulation, cascade, feedforward, multivariable control |
| Operating mode | Frequent start and stop cycles | Repeated runs with changeovers | Long steady-state runs, startups and shutdowns are rare and risky |
| Key performance indicators | Throughput, cycle time, Overall Equipment Effectiveness (OEE), scrap | Batch cycle time, yield, right-first-time rate, deviations | Product quality variability, energy use, on-stream time, loop performance |
| Primary standards and guides | IEC 61131-3, PackML (ISA-TR88.00.02), ISO 13849, IEC 62061 | ISA-88 / IEC 61512, ISA-95 for operations integration | IEC 61511, ISA-5.1 symbols, ISA-18.2 alarm management |
| Typical control platform | PLC, motion controller, robot controller | DCS or PLC with batch management software | DCS, advanced process control layer |
| Typical flexibility | Reprogramming, tooling change | Recipe changes without reprogramming the control code | Low; grade changes are planned transitions |
| Typical record-keeping | Traceability by serial or lot | Electronic batch records, genealogy, audit trail | Historian trends, laboratory results, compliance reports |

### Discrete Automation

#### Characteristics

Discrete manufacturing produces distinct items. The automation system tracks parts, sequences machine actions, and coordinates motion. The signals are mostly binary (a sensor is on or off, a cylinder is extended or retracted) plus positions and speeds for servo axes.

Typical building blocks:

| Element | Examples |
| --- | --- |
| Sensors | Proximity and photoelectric sensors, limit switches, encoders, vision systems, RFID and barcode readers |
| Actuators | Pneumatic cylinders, servo and stepper axes, motors with drives, grippers, robots |
| Controllers | PLCs, motion controllers, robot controllers, safety controllers |
| Networks | Industrial Ethernet protocols and fieldbuses; deterministic motion buses for synchronized axes |

**Refresher: PLC scan cycle.** A Programmable Logic Controller repeatedly reads its inputs, executes the user program, writes its outputs, and handles communication. The time per repetition is the *scan time*. The IEC 61131-3 standard defines the programming languages: Ladder Diagram, Function Block Diagram, Structured Text, Instruction List, and Sequential Function Chart.

#### Key Metrics

**Cycle time and takt time.** The cycle time $T_c$ is the time one machine needs to produce one unit. The takt time is the pace demanded by the customer:

$$T_{\text{takt}} = \frac{T_{\text{available}}}{D}$$

where $T_{\text{available}}$ is the available production time and $D$ is the demand over that time. A line meets demand only if every station satisfies $T_c \le T_{\text{takt}}$. For example, 450 available minutes and a demand of 900 units give a takt time of 0.5 min, which is 30 s per unit.

**Little's law.** In a stable line, work in process (WIP), throughput $TH$, and flow time $CT$ are related by:

$$\text{WIP} = TH \times CT$$

A line with a throughput of 2 units per minute and an average flow time of 15 minutes holds about 30 units of WIP.

**OEE.** Overall Equipment Effectiveness multiplies three ratios:

$$\text{OEE} = A \times P \times Q$$

where $A$ is availability (run time over planned time), $P$ is performance (actual rate over ideal rate), and $Q$ is quality (good units over total units). Definitions of planned time and downtime vary by company, so OEE values are only comparable under the same rules.

#### Sequencing and State Machines

Discrete control logic is usually organized as a **state machine** (also expressed as Sequential Function Chart or GRAFCET). Each step activates outputs and waits for a transition condition. Good practice includes:

- Separate *sequence logic* from *actuator output logic* and from *fault handling*.
- Monitor every step with a **timeout**, because an expected sensor change that never arrives is the most common machine fault.
- Define a safe, deterministic response to every fault state, and an explicit reset path.

#### PackML

**PackML** (ISA-TR88.00.02, from the OMAC organization) standardizes machine modes and a machine state model for packaging and other discrete machines. It defines a set of states (commonly cited as 17): Idle, Starting, Execute, Completing, Complete, Resetting, Holding, Held, Unholding, Suspending, Suspended, Unsuspending, Stopping, Stopped, Aborting, Aborted, and Clearing. It also defines modes such as Production, Maintenance, and Manual. A common state model lets line-level software command and monitor machines from different vendors uniformly, and it supports consistent OEE calculation from state durations.

#### Example: Pick-and-Place Sequence in Structured Text

This is a standard-logic illustration. Emergency stop and guarding functions must be implemented on safety-rated hardware and logic, not only in this standard program.

```iecst
FUNCTION_BLOCK FB_PickPlace
VAR_INPUT
    Start, Reset, EStopOK              : BOOL;
    PartPresent, ArmAtPick, ArmAtPlace : BOOL;
    GripClosed, GripOpen               : BOOL;
END_VAR
VAR_OUTPUT
    MoveToPlace, CloseGrip, OpenGrip   : BOOL;
    Fault                              : BOOL;
    Step                               : INT;   // 0 idle, 10..40 sequence, 90 fault
END_VAR
VAR
    LastStep : INT := -1;
    tStep    : TON;
END_VAR

// Step timeout supervision: the timer restarts whenever the step changes
tStep(IN := (Step = LastStep) AND (Step <> 0) AND (Step <> 90),
      PT := T#5S);
LastStep := Step;
IF tStep.Q THEN Step := 90; END_IF
IF NOT EStopOK THEN Step := 90; END_IF

// Outputs default to FALSE each scan; each step asserts what it needs
MoveToPlace := FALSE; CloseGrip := FALSE; OpenGrip := FALSE;

CASE Step OF
    0:  // idle at the pick position, gripper open
        IF Start AND PartPresent AND ArmAtPick AND GripOpen THEN Step := 10; END_IF
    10: // close the gripper on the part
        CloseGrip := TRUE;
        IF GripClosed THEN Step := 20; END_IF
    20: // carry the part to the place position
        CloseGrip := TRUE; MoveToPlace := TRUE;
        IF ArmAtPlace THEN Step := 30; END_IF
    30: // release the part
        MoveToPlace := TRUE; OpenGrip := TRUE;
        IF GripOpen THEN Step := 40; END_IF
    40: // return (single-solenoid spring return when MoveToPlace is FALSE)
        IF ArmAtPick THEN Step := 0; END_IF
    90: // fault: all outputs de-energized; reset needs a healthy safety circuit
        IF Reset AND EStopOK THEN Step := 0; END_IF
END_CASE

Fault := (Step = 90);
```

**Explanation.** The sequence advances only on confirmed feedback signals, not on elapsed time. The timeout converts a missing confirmation into a defined fault state. Re-asserting outputs each scan keeps the logic free of latched outputs that could be left energized after a state change.

#### Safety in Discrete Automation

Machine safety is addressed by risk assessment and by safety functions with a required performance level, using standards such as ISO 13849-1 (performance levels) and IEC 62061 (safety integrity levels for machinery). Industrial robots add ISO 10218. Safety functions typically run on dedicated safety controllers or safety-rated I/O, kept independent of standard control.

### Continuous Process Automation

#### Characteristics

Continuous processes transform material in a steady stream. The plant is designed to run for long periods near a design operating point, and the automation system maintains that point against disturbances such as feed composition changes, ambient conditions, and equipment fouling. Instruments produce analog measurements, and valves, variable-speed drives, and heaters adjust flows and energy inputs.

Documentation is organized around the **Piping and Instrumentation Diagram (P&ID)**, which shows equipment, piping, instruments, and control loops with ISA-5.1-style symbols and tag names.

| Element | Examples |
| --- | --- |
| Measurements | Temperature, pressure, flow, level, analyzers (pH, conductivity, gas composition) |
| Final control elements | Control valves with positioners, variable-speed pumps and compressors, heaters |
| Controllers | DCS controllers with large analog I/O counts and integrated engineering |
| Field communication | 4-20 mA with HART, fieldbuses such as PROFIBUS PA and FOUNDATION Fieldbus, and increasingly Ethernet-based field networks |

**Refresher: DCS.** A *Distributed Control System* integrates controllers, I/O, operator stations, engineering tools, and a common database across a plant. It is designed for large numbers of analog loops, redundancy, and online modification, and it is the traditional platform of continuous and batch process industries.

#### Process Dynamics

Controller design starts from a model of how the process responds. Two basic building blocks are the integrating process and the first-order process with dead time.

A tank with inflow $q_{\text{in}}$, outflow $q_{\text{out}}$, and cross-section $A$ follows a mass balance:

$$A\,\frac{dh}{dt} = q_{\text{in}} - q_{\text{out}}$$

This is an **integrating** process: the level has no natural steady state unless the flows balance.

Many self-regulating processes (heated tanks, flow lines, many temperature loops) are approximated by a **first-order plus dead time (FOPDT)** model:

$$G(s) = \frac{K\,e^{-\theta s}}{\tau s + 1}$$

where $K$ is the process gain, $\tau$ the time constant, and $\theta$ the dead time (transport delay plus lags not captured elsewhere). The ratio $\theta/\tau$ is a standard indicator of how difficult a loop is to control: large dead time relative to the time constant limits the achievable bandwidth.

A continuous stirred-tank reactor with a first-order reaction $A \to B$, volume $V$, flow $q$, rate constant $k$, and feed concentration $C_{\text{in}}$ has the concentration balance:

$$V\,\frac{dC}{dt} = q\,(C_{\text{in}} - C) - k\,V\,C$$

with residence time $\tau_{\text{res}} = V/q$. Real reactors add an energy balance, which couples temperature and conversion and makes them nonlinear.

#### Regulatory Control: PID

The **Proportional-Integral-Derivative (PID)** controller is the workhorse of continuous automation. Its ideal form is:

$$u(t) = K_p\,e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}, \qquad e = r - y$$

with setpoint $r$ and process variable $y$. In digital controllers the integral is accumulated each sample, the derivative is filtered (a derivative filter time constant of $T_d/N$ with $N$ often between 5 and 20), and the output is limited to the actuator range.

Practical features that distinguish a field-ready PID from the textbook equation:

| Feature | Purpose |
| --- | --- |
| **Anti-windup** | Stops the integral term from growing while the output is saturated, which otherwise causes large overshoot after saturation ends |
| **Setpoint weighting or setpoint filtering** | Reduces overshoot and valve action on setpoint changes without slowing disturbance rejection |
| **Derivative filtering and measurement-only derivative** | Avoids derivative kick and noise amplification |
| **Bumpless transfer** | Prevents output jumps when switching between manual and automatic or between modes |
| **Output limits and rate limits** | Protect valves and equipment |
| **Gain scheduling** | Compensates for process gain that changes with operating point |

#### Tuning Methods

| Method | Idea |
| --- | --- |
| Ziegler-Nichols reaction curve | From a step test, estimate $K$, $\tau$, $\theta$, then set PID gains by formula. The classic PID rule is $K_p = 1.2\,\tau/(K\theta)$, $T_i = 2\theta$, $T_d = 0.5\theta$. The resulting loops tend to be oscillatory, so the rules are only a starting point |
| Lambda (IMC-based) tuning | Choose a desired closed-loop time constant $\lambda$. For a PI controller on a FOPDT process: $K_c = \dfrac{\tau}{K(\lambda+\theta)}$ and $T_i = \tau$. Larger $\lambda$ gives a slower, more robust loop |
| Relay feedback (auto-tuning) | Induce a controlled oscillation, measure its amplitude and period, then compute gains. Widely implemented in commercial controllers |
| Model-based or optimization-based tuning | Tune against a simulation model with robustness constraints |

#### Control Structures Beyond the Single Loop

| Structure | Use |
| --- | --- |
| **Cascade** | An outer loop sets the setpoint of a faster inner loop (for example temperature controlling a coolant-flow loop), which rejects inner disturbances early. The inner loop should be substantially faster than the outer loop |
| **Feedforward** | Uses a measured disturbance to adjust the output before the error appears. It needs a decent model and is usually combined with feedback |
| **Ratio control** | Keeps one flow in proportion to another (blending, combustion air-to-fuel) |
| **Override or selector control** | Chooses between controllers to respect constraints such as high pressure or high temperature limits |
| **Split-range control** | One controller output drives two actuators over different parts of its range (heating and cooling valves) |
| **Multivariable and Model Predictive Control (MPC)** | Optimizes several manipulated variables against several controlled variables, with constraints and a predicted future |

**Model Predictive Control** solves, at each sample, an optimization over a prediction horizon $N_p$ and control horizon $N_c$:

$$\min_{\Delta u}\ \sum_{k=1}^{N_p} \lVert y_{t+k} - r_{t+k} \rVert_Q^2 + \sum_{k=0}^{N_c-1} \lVert \Delta u_{t+k} \rVert_R^2 \quad \text{subject to } u_{\min} \le u \le u_{\max},\ y_{\min} \le y \le y_{\max}$$

Only the first move is applied, then the problem is solved again with new measurements. MPC typically runs as a supervisory layer above the regulatory PID loops, sending them setpoints, and is common in refining and chemicals.

#### Example: PI Control of a Heated Process with Anti-Windup

This simulation uses a discretized FOPDT model ($K = 2$ °C per percent output, $\tau = 60$ s, $\theta = 10$ s), lambda tuning with $\lambda = 20$ s, output limits of 0 to 100 percent, and conditional-integration anti-windup. A setpoint step of 20 °C is applied at $t = 10$ s.

```python
import numpy as np

# FOPDT process: G(s) = K e^{-theta s} / (tau s + 1), sampled with dt = 1 s
K, tau, theta, dt = 2.0, 60.0, 10.0, 1.0
lam = 20.0                                   # closed-loop time constant (lambda tuning)
Kc = tau / (K * (lam + theta))               # PI gain for a FOPDT process
Ti = tau
u_min, u_max = 0.0, 100.0                    # output limits (percent)

t_end = 600
n = int(t_end / dt)
delay = int(round(theta / dt))
y = np.zeros(n + 1)                          # process variable (deg C above ambient)
u = np.zeros(n + 1)
u_hist = np.zeros(n + 1 + delay)             # delay line for the dead time
sp = np.zeros(n + 1)
sp[int(10 / dt):] = 20.0                     # setpoint step at t = 10 s
integral = 0.0
a = np.exp(-dt / tau)                        # exact discretization of the first-order lag

for k in range(n):
    e = sp[k] - y[k]
    u_unsat = Kc * e + integral
    u[k] = min(max(u_unsat, u_min), u_max)
    # conditional integration (clamping): integrate only when not driving further into saturation
    if (u_unsat == u[k]) or (u_unsat > u_max and e < 0) or (u_unsat < u_min and e > 0):
        integral += Kc * dt / Ti * e
    u_hist[k + delay] = u[k]
    y[k + 1] = a * y[k] + (1 - a) * K * u_hist[k]

t = np.arange(n + 1) * dt
IAE = np.sum(np.abs(sp - y)) * dt
overshoot = max(0.0, (y.max() - 20.0) / 20.0 * 100)
rise90 = t[np.argmax(y >= 0.9 * 20.0)] - 10.0
print(f"Kc={Kc:.3f}  Ti={Ti:.1f} s")
print(f"IAE={IAE:.1f} degC*s  overshoot={overshoot:.1f}%  90% rise time={rise90:.0f} s")
print(f"final PV={y[-1]:.2f}  final output={u[n-1]:.2f}%  peak output={u.max():.1f}%")
```

**Output** (from one run; values depend on the discretization and the settings above)



```
Kc=1.000  Ti=60.0 s
IAE=602.7 degC*s  overshoot=0.1%  90% rise time=52 s
final PV=20.00  final output=10.00%  peak output=23.3%
```

**Explanation.** The integral time equals the process time constant, which cancels the dominant process pole, so the closed loop behaves approximately like a first-order lag with time constant $\lambda$ plus the original dead time. For a setpoint step of size $\Delta r$, the integrated absolute error of such a loop is approximately $\Delta r\,(\lambda + \theta) = 20 \times 30 = 600$ °C·s, close to the simulated 602.7. The final output of 10 percent equals the required steady-state input, $20/K$. The transient peak of 23.3 percent shows that fast tuning demands more actuator effort, and a smaller output range would make the anti-windup logic active.

#### Loop Performance and Alarm Management

Large plants contain thousands of loops, so performance monitoring matters. Common checks include the fraction of time each loop spends in automatic mode, valve saturation, oscillation detection, and variability against a benchmark. Alarm systems follow lifecycle practices such as ISA-18.2 and EEMUA 191, which address alarm rationalization, prioritization, and limits on alarm rates, because an overloaded operator cannot respond to important alarms.

#### Safety in Continuous Processes

Process safety relies on **independent protection layers**: basic process control, alarms with operator response, a **Safety Instrumented System (SIS)**, physical protection such as relief valves, and emergency response. The SIS is designed to IEC 61511 (the process-industry application of IEC 61508), with each safety function assigned a Safety Integrity Level (SIL) based on risk analysis methods such as HAZOP and LOPA. The SIS is kept independent of the basic control system so that a single failure cannot disable both the control and the protection.

### Batch Automation

#### Characteristics

Batch processes make a finite quantity of product by executing a defined sequence of processing steps in equipment, then emptying and cleaning it. The same equipment commonly makes different products by following different recipes. This calls for a clear separation between *what to make* (the recipe) and *how the equipment does it* (the equipment control).

Typical features:

- Multi-product, multi-purpose equipment with sharing and scheduling
- Complex sequences with holds, restarts, aborts, and exception handling
- Strong requirements for traceability and consistent product quality
- Mixed control: sequential logic for steps plus continuous loops (temperature, pressure) inside each step

#### ISA-88 (IEC 61512) Models

The **ISA-88** batch control standard series (published internationally as IEC 61512) provides common models and terminology. Its three core models are:

| Model | Levels (top to bottom) | Purpose |
| --- | --- | --- |
| **Physical model** | Enterprise, Site, Area, Process Cell, Unit, Equipment Module, Control Module | Describes the equipment hierarchy |
| **Procedural control model** | Procedure, Unit Procedure, Operation, Phase | Describes how equipment executes a recipe |
| **Process model** | Process, Process Stage, Process Operation, Process Action | Describes the process independent of equipment |

Key terms:

- A **Unit** is an equipment group that carries out one or more major processing activities (a reactor with its jacket, agitator, and instruments). Only one batch is normally processed in a unit at a time.
- An **Equipment Module** performs a minor activity (a dosing skid). A **Control Module** is the lowest level, such as a valve with its position feedback.
- A **Phase** is the smallest procedural element that accomplishes a process-oriented task and is implemented in the equipment control (for example, "Charge Water" or "Agitate").
- A **Recipe** is the information that defines the manufacturing requirements for a specific product.

**Recipe types**

| Recipe type | Scope |
| --- | --- |
| **General recipe** | Enterprise-level, equipment-independent process requirements |
| **Site recipe** | Site-specific, adapted to local conditions, still equipment-independent |
| **Master recipe** | Equipment-specific; the basis for creating control recipes |
| **Control recipe** | A copy of a master recipe scaled and parameterized for one batch, executed and recorded |

A recipe consists of a header (identification and status), a formula (process inputs, parameters, outputs), equipment requirements, the recipe procedure, and other information. The **formula** carries parameters such as quantities and setpoints. The **procedure** carries the sequence. This separation allows a product change by editing the recipe, without modifying controller code.

**Example: master recipe fragment (JSON representation)**

```json
{
  "recipe": "R-117",
  "type": "master",
  "version": "3.2",
  "formula": {
    "water_kg":        { "value": 400.0, "scale_with_batch_size": true },
    "ingredient_a_kg": { "value": 80.0,  "scale_with_batch_size": true },
    "mix_speed_rpm":   { "value": 120,   "scale_with_batch_size": false },
    "heat_setpoint_C": { "value": 65.0,  "scale_with_batch_size": false },
    "hold_time_min":   { "value": 30,    "scale_with_batch_size": false }
  },
  "equipment_requirements": { "unit_class": "Reactor", "min_volume_L": 800 },
  "procedure": [
    { "unit_procedure": "Prepare", "operations": [
        { "operation": "ChargeWater", "phases": ["ADD_WATER"] }
    ]},
    { "unit_procedure": "Process", "operations": [
        { "operation": "Reaction", "phases": ["ADD_INGREDIENT_A", "HEAT", "HOLD_TEMP", "COOL"] }
    ]},
    { "unit_procedure": "Discharge", "operations": [
        { "operation": "Transfer", "phases": ["TRANSFER_OUT"] }
    ]}
  ]
}
```

This is an illustrative structure, not a standardized schema. Real systems use vendor formats or standardized exchange formats such as the B2MML representation of ISA-95 and equivalents for batch information [Unverified: check the current batch markup schema in use].

#### Equipment Phase State Model

Each phase in the equipment control exposes a **state model** so that the batch procedure can command it consistently. A commonly used model (described in ISA-88 Part 2 and implemented in many systems) includes the states Idle, Running, Complete, Pausing, Paused, Holding, Held, Restarting, Stopping, Stopped, Aborting, and Aborted. Variants exist, and the diagram below shows a reduced version.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Running: Start
    Running --> Complete: Done
    Running --> Holding: Hold
    Holding --> Held: Done
    Held --> Restarting: Restart
    Restarting --> Running: Done
    Running --> Stopping: Stop
    Stopping --> Stopped: Done
    Running --> Aborting: Abort
    Aborting --> Aborted: Done
    Complete --> Idle: Reset
    Stopped --> Idle: Reset
    Aborted --> Idle: Reset
```

*Acting states* (Running, Holding, Restarting, Stopping, Aborting) execute logic and end when the logic completes. *Wait states* (Idle, Complete, Held, Stopped, Aborted) wait for a command. Stop and Abort are normally accepted from several additional states, which the reduced diagram omits.

**Example: phase state machine with command validation**

```python
from enum import Enum, auto

class S(Enum):
    IDLE = auto(); RUNNING = auto(); COMPLETE = auto()
    HOLDING = auto(); HELD = auto(); RESTARTING = auto()
    STOPPING = auto(); STOPPED = auto(); ABORTING = auto(); ABORTED = auto()

class Cmd(Enum):
    START = auto(); HOLD = auto(); RESTART = auto(); STOP = auto()
    ABORT = auto(); RESET = auto()

class Ev(Enum):
    DONE = auto()                       # internal event: acting state finished

T = {
    (S.IDLE, Cmd.START): S.RUNNING,
    (S.RUNNING, Ev.DONE): S.COMPLETE,
    (S.RUNNING, Cmd.HOLD): S.HOLDING,
    (S.HOLDING, Ev.DONE): S.HELD,
    (S.HELD, Cmd.RESTART): S.RESTARTING,
    (S.RESTARTING, Ev.DONE): S.RUNNING,
    (S.COMPLETE, Cmd.RESET): S.IDLE,
    (S.STOPPING, Ev.DONE): S.STOPPED,
    (S.STOPPED, Cmd.RESET): S.IDLE,
    (S.ABORTING, Ev.DONE): S.ABORTED,
    (S.ABORTED, Cmd.RESET): S.IDLE,
}
for s in (S.RUNNING, S.HOLDING, S.HELD, S.RESTARTING):
    T[(s, Cmd.STOP)] = S.STOPPING
for s in (S.IDLE, S.RUNNING, S.COMPLETE, S.HOLDING, S.HELD,
          S.RESTARTING, S.STOPPING, S.STOPPED):
    T[(s, Cmd.ABORT)] = S.ABORTING

class Phase:
    def __init__(self, name, steps):
        self.name, self.state, self.steps, self.i = name, S.IDLE, steps, 0

    def apply(self, trigger):
        nxt = T.get((self.state, trigger))
        if nxt is None:                 # illegal command for the current state
            print(f"  [{self.name}] rejected {trigger.name} in {self.state.name}")
            return False
        print(f"  [{self.name}] {self.state.name} --{trigger.name}--> {nxt.name}")
        self.state = nxt
        return True

    def scan(self):                     # called once per controller scan
        if self.state is S.RUNNING:
            self.i += 1
            if self.i >= self.steps:
                self.apply(Ev.DONE)
        elif self.state in (S.HOLDING, S.RESTARTING, S.STOPPING, S.ABORTING):
            self.apply(Ev.DONE)         # acting states finish after one scan here

p = Phase("ADD_WATER", steps=3)
p.apply(Cmd.START); p.scan()
p.apply(Cmd.HOLD);  p.scan()
p.apply(Cmd.START)                      # illegal while Held
p.apply(Cmd.RESTART); p.scan()
p.scan(); p.scan()
p.apply(Cmd.RESET)
```

**Output**



```
  [ADD_WATER] IDLE --START--> RUNNING
  [ADD_WATER] RUNNING --HOLD--> HOLDING
  [ADD_WATER] HOLDING --DONE--> HELD
  [ADD_WATER] rejected START in HELD
  [ADD_WATER] HELD --RESTART--> RESTARTING
  [ADD_WATER] RESTARTING --DONE--> RUNNING
  [ADD_WATER] RUNNING --DONE--> COMPLETE
  [ADD_WATER] COMPLETE --RESET--> IDLE
```

**Explanation.** A table-driven model makes legal transitions explicit and testable. The rejected `START` in the Held state shows the key benefit: a batch server cannot push equipment into an undefined state, whatever the recipe says. In a real controller the Running logic would execute process actions (open valve, totalize flow, close valve) and the Holding logic would bring the equipment to a safe, resumable condition.

#### Batch Throughput and Scheduling

When units are arranged in series, the batch cycle time is limited by the slowest stage (assuming one unit per stage and sufficient buffering between stages):

$$T_{\text{cycle}} = \max_i T_i, \qquad \text{throughput} = \frac{m_{\text{batch}}}{T_{\text{cycle}}}$$

Worked example. A reactor takes 4 h, a filter 2 h, and a dryer 3 h, and a batch is 500 kg. The reactor is the bottleneck, so a batch leaves every 4 h, giving $500/4 = 125$ kg/h. The filter is busy 50 percent of the time and the dryer 75 percent. Adding a second reactor, staggered, reduces the effective reactor interval to 2 h, so the dryer at 3 h becomes the new bottleneck and throughput rises to $500/3 \approx 167$ kg/h. This is why batch plants are designed around the bottleneck, and why **scheduling** and **equipment arbitration** (deciding which batch uses which unit and when) are central batch-system functions.

#### Batch Execution Architecture

| Function | Typical location |
| --- | --- |
| Recipe management, batch scheduling, procedure execution | Batch management software on a server |
| Equipment arbitration and allocation | Batch management software |
| Phase logic and control module logic | Controllers (DCS or PLC) |
| Operator interaction and exception handling | Operator stations integrated with the batch system |
| Batch history, genealogy, and reports | Batch historian and records system |

The interface between the batch server and the controller is a phase interface: the server sends commands and parameters and receives states and reports. Keeping procedural logic in the batch server and equipment logic in the controller is the central design principle of ISA-88.

#### Batch Records and Regulated Industries

In regulated industries such as pharmaceuticals, batch data support compliance. Electronic batch records capture the recipe version, parameters as executed, operator actions, deviations, and material lots, so the full history of any lot can be reconstructed (genealogy). Electronic records and signatures in the United States fall under 21 CFR Part 11, and data integrity is commonly summarized by the ALCOA+ principles (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, and available). Validation scope and evidence depend on the applicable regulations and company procedures.

#### Modular Process Plants

Industry 4.0 initiatives in the process industries aim at flexible, modular plants made from pre-automated *process equipment assemblies*. The **Module Type Package (MTP)** approach describes each module's interface and services in a vendor-neutral way, typically using OPC UA, so that an orchestration layer can integrate modules with little engineering effort [Unverified: check the current VDI/VDE/NAMUR guideline numbers and the supporting OPC UA specifications]. Modules expose services with state models similar to the phase states above, which makes recipe-style orchestration across vendors possible.

### Hybrid Processes

Most plants mix paradigms. The boundaries between them are where integration problems occur.

| Plant | Continuous part | Batch part | Discrete part |
| --- | --- | --- | --- |
| Beverage production | Water treatment, pasteurization | Syrup preparation and blending | Bottle filling, capping, labeling, palletizing |
| Pharmaceutical tablets | Utilities (purified water, HVAC) | Granulation, coating, blending | Tablet pressing, blister packing |
| Steel and metals | Furnace and casting thermal control | Heat (melt) treatment as batches | Rolling, cutting, handling |
| Food processing | Cooking tunnels, chillers | Dough or sauce batches | Slicing, portioning, packaging |
| Semiconductor fabrication | Gas, chemical, and cleanroom systems | Process steps on lots in tools | Wafer handling and transport |

Design considerations at paradigm boundaries:

- **Buffers decouple paradigms.** A tank between a continuous process and a discrete packaging line absorbs rate mismatches. Its sizing and level control determine how micro-stops propagate.
- **Continuous plants contain batch-like procedures.** Startup, shutdown, grade change, and cleaning in place are sequences with holds and aborts, and they are often implemented with phase and state models.
- **Batch units contain continuous loops.** A reactor phase "HEAT" typically enables a temperature PID loop and waits for a condition.
- **Discrete machines contain continuous control.** Servo axes and temperature zones are regulated by feedback loops.
- **Data models should bridge the gap.** A common equipment hierarchy and consistent identifiers (lot, order, unit) let discrete counts, batch records, and continuous trends be correlated.

### Control System Architectures Compared

| Aspect | PLC-based system | DCS | SCADA |
| --- | --- | --- | --- |
| Origin | Relay-logic replacement for discrete machines | Process control for large continuous plants | Wide-area telemetry and monitoring |
| Strength | Fast discrete logic, motion, compact machines | Integrated engineering, analog loops, redundancy, online change | Remote sites and geographic distribution, central supervision |
| Database | Tag lists per controller, assembled by integrator | Single plant-wide database | Server-side tag database |
| Typical I/O | Digital-heavy | Analog-heavy | Via RTUs or PLCs |
| Typical use | Machines, lines, packaging | Refineries, chemical plants, power | Pipelines, water networks, electrical grids |

The distinction has narrowed. Modern PLC platforms offer process libraries and redundancy, and DCS platforms handle discrete logic and high-speed sequences. A decision should rest on I/O profile, availability requirements, engineering workflow, regulatory demands, and lifecycle support, not only on tradition.

### Safety and Protection Concepts Compared

| Aspect | Discrete (machine safety) | Batch and continuous (process safety) |
| --- | --- | --- |
| Typical hazards | Crushing, cutting, entanglement, robot motion | Fire, explosion, toxic release, overpressure, runaway reaction |
| Risk assessment | Machine risk assessment | HAZOP, LOPA, bow-tie analysis |
| Main standards | ISO 13849-1, IEC 62061, ISO 10218 | IEC 61511, IEC 61508 |
| Safety function implementation | Safety relays, safety PLCs, safe drives (safe torque off) | SIS with certified logic solvers, sensors, and final elements |
| Typical safe state | De-energize motion, stop | Close or open specific valves, shut down feeds and heat, depressurize |
| Rating | Performance level (PL) or SIL | SIL per safety function |

Common principle: safety functions are kept independent from normal control, are proof-tested at defined intervals, and are changed only under management-of-change procedures.

### Modelling and Simulation for CPS

The three paradigms map to different modelling formalisms.

| Process type | Typical model | Tools and methods |
| --- | --- | --- |
| Discrete | Discrete-event simulation of stations, buffers, and resource logic; kinematic and dynamic models of machines and robots | Event-driven simulators, multibody dynamics, PLC emulation |
| Continuous | Ordinary and differential-algebraic equations of unit operations | Equation-based modelling languages, process simulators, FMUs |
| Batch | Hybrid: discrete recipe and state logic coupled to continuous unit dynamics | Hybrid simulation, recipe emulators, scheduling models |

**Refresher: co-simulation.** In co-simulation, separately developed models are coupled by a master algorithm that advances each over a communication step and exchanges inputs and outputs between steps. Functional Mock-up Units (FMUs) packaged under the Functional Mock-up Interface (FMI) are a common way to exchange such models.

**Virtual commissioning.** The real control program (or an emulation of the controller) is connected to a simulated plant so that logic, interlocks, and sequences can be tested before the hardware exists. The simulated plant must reproduce the I/O signals, timing, and failure behaviour the control program depends on.

```mermaid
flowchart LR
    A[Control program: PLC or DCS logic, or soft controller] -->|actuator commands| B[I/O mapping layer]
    B -->|signals with scaling and delays| C[Plant model: discrete-event, continuous, or hybrid]
    C -->|sensor values and status bits| B
    B -->|measurements| A
    D[Test scenarios: nominal, fault injection, recipe variations] --> C
    D --> A
    A --> E[Logged traces and coverage results]
    C --> E
```

Practical issues when combining paradigms in one simulation:

- **State events.** Discrete events (a valve closes, a level switch trips) interact with continuous dynamics. Step-size control must detect such events accurately, or the continuous solver must be restarted at event times.
- **Communication step versus scan time.** The coupling step should respect the controller scan time and the fastest plant dynamics. Too large a step introduces coupling error and artificial delay.
- **Batch recipes in simulation.** Simulating a control recipe lets planners test scheduling, equipment conflicts, and exception handling before production.
- **Validity.** A model that reproduces nominal behaviour but not fault behaviour is inadequate for testing interlocks and safety logic.

### Industry 4.0 Perspectives

| Trend | Effect on the three paradigms |
| --- | --- |
| Standardized semantics (OPC UA companion specifications, asset descriptions) | Interoperable data across machines and process equipment, including state models such as PackML [Unverified: check the OPC Foundation's current list of companion specifications] |
| Edge computing and analytics | Local data processing for quality prediction, soft sensors, and condition monitoring |
| Soft sensors and machine learning | Infer hard-to-measure quality variables in continuous and batch processes from easy measurements, subject to validation |
| Batch-size-one manufacturing | Discrete lines become recipe-driven, resembling batch control with product-specific parameters |
| Modular, reconfigurable plants | Orchestration of equipment modules with service interfaces in process industries |
| Digital twins | Model-based monitoring, what-if analysis, and operator training per process type |
| Convergence of IT and OT | Closer links to scheduling and quality systems, with greater cybersecurity needs |

### Selection Guide

| Situation | Suggested control approach |
| --- | --- |
| Machine with sequenced motions, many binary I/O, tight timing | PLC and motion controller with a state-machine structure; PackML for line integration |
| Plant with hundreds of analog loops, high availability needs | DCS with regulatory PID control and, where justified, MPC |
| Multi-product reactor system with recipes and audit requirements | ISA-88 batch architecture with batch management software and phase logic in controllers |
| Mixed plant with filling and packaging downstream of process | Separate but integrated systems with defined buffers and a shared equipment hierarchy |
| Geographically distributed assets | SCADA with RTUs or remote PLCs |
| Flexible small-lot production | Recipe-driven discrete control with product parameters separated from machine logic |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Hard-coding recipe parameters in controller logic | Every product change needs a program change and revalidation | Separate formula from procedure; use ISA-88-style recipe management |
| Missing step timeouts in discrete sequences | Machine hangs without diagnostics | Supervise every step and define fault states |
| Windup and saturation not handled in PID loops | Large overshoot and slow recovery | Use anti-windup, output limits, and bumpless transfer |
| Tuning every loop aggressively | Valve wear, noise sensitivity, interaction between loops | Tune for robustness, use filtering, check loop interactions |
| Ignoring dead time or integrating behaviour when choosing tuning rules | Oscillation or sluggishness | Identify the process model first and select rules to match |
| Equipment logic and procedure logic mixed in one program | Hard-to-reuse code, difficult validation | Keep phases and modules reusable; keep sequencing in the procedure layer |
| Illegal state transitions allowed in phases | Undefined equipment condition after hold or abort | Implement a formal state model with command validation |
| Safety functions implemented only in standard control | Inadequate integrity, single-point failures | Use independent, rated safety systems and documented proof testing |
| Poor buffer sizing between paradigms | Micro-stops propagate, starvation or overflow | Size buffers from rate and downtime statistics and simulate before commissioning |
| Inconsistent identifiers across systems | Cannot connect batch records, counts, and trends | Define a common equipment hierarchy and lot and order identifiers |
| Simulating only nominal behaviour | Virtual commissioning misses fault and interlock problems | Include fault injection and boundary conditions in test scenarios |

**Conclusion**

Discrete, batch, and continuous automation differ in what must be controlled most carefully. Discrete systems sequence events and motions against tight timing, continuous systems regulate analog variables through feedback and constraint handling, and batch systems execute recipes on shared equipment with strict traceability. The ISA-88 models, the PLC and DCS platforms, PID and MPC theory, and safety standards such as IEC 61511 and ISO 13849 each address one part of this landscape. Real plants combine all three, so the interfaces between paradigms deserve as much design effort as the paradigms themselves. For CPS and Industry 4.0 engineering, the same distinctions drive how plants are modelled, co-simulated, virtually commissioned, and mirrored by digital twins.

**Related Topics**

- IEC 61131-3 programming languages and PLC scan-cycle timing
- PackML modes, states, and OEE calculation
- ISA-88 / IEC 61512 recipe and equipment modelling
- ISA-95 integration of batch and production operations
- PID tuning, auto-tuning, and loop performance assessment
- Cascade, feedforward, ratio, and override control design
- Model predictive control and real-time optimization
- Process modelling of tanks, reactors, and heat exchangers
- Discrete-event simulation of production lines and buffers
- Virtual commissioning and PLC emulation
- IEC 61511 safety instrumented systems and LOPA
- Machine safety with ISO 13849 and IEC 62061
- Module Type Package and modular process plants
- Electronic batch records, data integrity, and 21 CFR Part 11
- Alarm management with ISA-18.2 and EEMUA 191